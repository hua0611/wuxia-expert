"""Unity 2022.3 numeric UI and SkillDisp exports. No image or sound payloads."""

from pathlib import Path
import sys, json, struct, math, collections, gc
from zipfile import ZipFile
import UnityPy

ROOT = Path("data/1.47/combat")


def canonical(v):
    if isinstance(v, dict):
        if v.keys() == {"_serializedValue"}:
            return v["_serializedValue"] / 4294967296
        return {k: canonical(x) for k, x in v.items() if k not in ("m_desc", "m_Desc")}
    if isinstance(v, (tuple, list)):
        return [canonical(x) for x in v]
    if isinstance(v, float):
        return float(format(v, ".8g")) if math.isfinite(v) else str(v)
    return v


def dump(v):
    return json.dumps(v, ensure_ascii=False, separators=(",", ":"), allow_nan=False)


class Parts:
    def __init__(self, name):
        self.dir = ROOT / name
        self.dir.mkdir(parents=True, exist_ok=True)
        self.num = self.total = 0
        self.stream = None

    def add(self, obj):
        s = (dump(obj) + "\n").encode()
        if not self.stream or self.stream.tell() + len(s) > 7000000:
            if self.stream:
                self.stream.close()
            self.num += 1
            self.stream = (self.dir / f"{self.num:03}.jsonl").open("wb")
        self.stream.write(s)
        self.total += 1

    def close(self):
        if self.stream:
            self.stream.close()
        for p in self.dir.glob("*.jsonl"):
            if int(p.stem) > self.num:
                p.unlink()
        print(self.dir, self.total, self.num, flush=True)


def clipdata(v):
    mc = v["m_MuscleClip"]
    clip = mc["m_Clip"]
    clip = clip.get("data", clip)
    streamed = clip["m_StreamedClip"]["data"]
    raw = struct.pack("<%dI" % len(streamed), *streamed)
    times = []
    off = 0
    while off < len(raw):
        t, n = struct.unpack_from("<fI", raw, off)
        off += 8 + 20 * n
        if math.isfinite(t) and -1e10 < t < 1e10:
            times.append(t)
    if off != len(raw):
        raise ValueError("stream length")
    dense = clip["m_DenseClip"]
    keys = []
    for name, arr in v.items():
        if name.endswith("Curves") and isinstance(arr, list):
            for c in arr:
                cu = c.get("curve", {})
                if isinstance(cu, dict):
                    cu = cu.get("m_Curve", [])
                if isinstance(cu, list) and cu:
                    keys.append(
                        [
                            name,
                            c.get("path", ""),
                            c.get("attribute", ""),
                            [t["time"] for t in cu if "time" in t],
                        ]
                    )
    return canonical(
        dict(
            clip=v["m_Name"],
            fps=v["m_SampleRate"],
            start=mc["m_StartTime"],
            stop=mc["m_StopTime"],
            events=[e["time"] for e in v["m_Events"]],
            streamedSeconds=times,
            dense={
                k: dense.get(k) for k in ["m_FrameCount", "m_SampleRate", "m_BeginTime"]
            },
            curves=keys,
        )
    )


def effects(z):
    out = Parts("animations")
    for n in sorted(z.namelist()):
        if not n.startswith(
            (
                "assets/ab/assets_effect_ui_",
                "assets/ab/assets_effect_skill_",
                "assets/ab/assets_resources_effect_",
            )
        ):
            continue
        env = UnityPy.load(z.read(n))
        for o in sorted(env.objects, key=lambda o: o.path_id):
            if o.type.name == "AnimationClip":
                out.add(
                    dict(
                        bundle=n.split("/")[-1],
                        id=str(o.path_id),
                        **clipdata(o.read_typetree()),
                    )
                )
    out.close()


def ui(z):
    out = Parts("ui")
    counts = collections.Counter()
    names = (
        sorted(
            n
            for n in z.namelist()
            if n.startswith("assets/ab/assets_resources_ui_")
            and n.endswith(".prefab.ab")
        )
        + ["assets/ab/assets_animation.ab"]
        + sorted(
            n
            for n in z.namelist()
            if n.startswith("assets/ab/assets_resources_battleground_")
        )
    )
    for j, n in enumerate(names):
        if "_battleground_" in n and out.dir.name == "ui":
            out.close()
            print(counts)
            out = Parts("battleground")
            counts.clear()
        env = UnityPy.load(z.read(n))
        rect = {}
        go = {}
        fonts = {}
        clips = []
        parents = {}
        timing = collections.defaultdict(list)
        for o in env.objects:
            t = o.type.name
            if t not in (
                "GameObject",
                "RectTransform",
                "Transform",
                "MonoBehaviour",
                "AnimationClip",
            ):
                continue
            v = o.read_typetree()
            if t == "GameObject":
                go[o.path_id] = v["m_Name"]
            elif t in ("RectTransform", "Transform"):
                parents[o.path_id] = (
                    v["m_Father"]["m_PathID"],
                    v["m_GameObject"]["m_PathID"],
                )
                if t == "RectTransform" or "_battleground_" in n:
                    rect[o.path_id] = v
            elif t == "AnimationClip":
                clips.append(clipdata(v))
            elif t == "MonoBehaviour":
                times = {
                    k: x
                    for k, x in v.items()
                    if type(x) in (int, float)
                    and any(
                        w in k.lower()
                        for w in ("time", "duration", "delay", "tween", "speed", "ease")
                    )
                }
                if times:
                    timing[v["m_GameObject"]["m_PathID"]].append(times)
                f = v.get("m_FontData", v)
                fd = {
                    k: x
                    for k, x in f.items()
                    if k
                    in (
                        "m_FontSize",
                        "m_fontSize",
                        "m_fontSizeBase",
                        "m_fontSizeMin",
                        "m_fontSizeMax",
                        "m_MinSize",
                        "m_MaxSize",
                        "m_BestFit",
                        "m_Alignment",
                        "m_LineSpacing",
                        "m_enableAutoSizing",
                    )
                }
                if "m_FontSize" in fd or "m_fontSize" in fd:
                    fonts[v["m_GameObject"]["m_PathID"]] = fd

        def path(i):
            a = []
            seen = set()
            while i in parents and i not in seen:
                seen.add(i)
                i, g = parents[i]
                a.append(go.get(g, "?"))
            return "/".join(reversed(a))

        rows = []
        for i, v in sorted(rect.items()):
            p, g = parents[i]
            r = dict(id=str(i), parent=str(p), path=path(i))
            for k in [
                "m_AnchorMin",
                "m_AnchorMax",
                "m_AnchoredPosition",
                "m_SizeDelta",
                "m_Pivot",
                "m_LocalScale",
                "m_LocalRotation",
                "m_LocalPosition",
            ]:
                if k in v:
                    r[k[2:]] = list(v[k].values())
            if g in fonts:
                r["font"] = fonts[g]
            if g in timing:
                r["timing"] = timing[g]
            rows.append(canonical(r))
        counts.update(
            prefabs=int(n.endswith("prefab.ab")),
            rects=len(rows),
            fonts=sum("font" in r for r in rows),
            clips=len(clips),
        )
        out.add(dict(bundle=n.rsplit("/", 1)[1], rects=rows, clips=clips))
        if j % 100 == 0:
            print(j, counts, flush=True)
            gc.collect()
    out.close()
    print(counts)


def skill(z):
    out = Parts("skilldisp")
    counts = collections.Counter()
    env = UnityPy.load(z.read("assets/ab/assets_resources_skilldisp.ab"))
    for o in sorted(env.objects, key=lambda x: x.path_id):
        if o.type.name != "MonoBehaviour":
            continue
        v = o.read_typetree()
        data = {k: a for k, a in v["m_skillDispData"].items() if a}
        counts.update({k: len(v) for k, v in data.items()})
        out.add(
            dict(
                asset=v["m_Name"], idField=v["m_skillDispId"], elements=canonical(data)
            )
        )
    out.close()
    print(counts)
    curves = {}
    for n in sorted(z.namelist()):
        if n.startswith("assets/ab/assets_resources_curve_skill_"):
            env = UnityPy.load(z.read(n))
            for o in env.objects:
                if o.type.name == "MonoBehaviour":
                    v = o.read_typetree()
                    curves[next(iter(env.container))] = canonical(v["m_curve"])
    (ROOT / "shake-curves.json").write_text(
        json.dumps(curves, ensure_ascii=False, indent=2) + "\n"
    )


if __name__ == "__main__":
    with ZipFile(sys.argv[1]) as z:
        for task in sys.argv[2:] or ["skill", "ui", "effects"]:
            {"skill": skill, "ui": ui, "effects": effects}[task](z)
