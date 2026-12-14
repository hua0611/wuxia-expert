"""Read serialized Unity data from an offline Android package. No application is run."""
import argparse
import collections
import csv
import gc
import hashlib
import io
import json
import math
from pathlib import Path
import re
import shutil
import struct
import tempfile
from zipfile import ZIP_STORED, ZipFile

import UnityPy
from fsspec.implementations.memory import MemoryFileSystem

COUNTS = "GameObject Transform RectTransform Mesh Texture2D Sprite AudioClip AnimationClip Material MonoBehaviour".split()
TYPES = "hierarchy texture sprite mesh audio spine video".split()
HEADER = ["Id", "Source", "Category", "Bytes", "Objects", *COUNTS, "Status", "Label"]
MAX_BYTES = 256 * 1024 * 1024


class View(io.RawIOBase):
    """Seek within a stored split APK without inflating or copying the entire XAPK."""

    def __init__(self, archive, entry):
        self.fp = archive.fp
        self.fp.seek(entry.header_offset)
        head = self.fp.read(30)
        if head[:4] != b"PK\x03\x04" or entry.compress_size != entry.file_size:
            raise ValueError("Invalid stored split")
        self.offset = self.fp.tell() + sum(struct.unpack_from("<HH", head, 26))
        self.length, self.pos = entry.file_size, 0

    def seekable(self):
        return True

    def seek(self, offset, whence=0):
        position = (0, self.pos, self.length)[whence] + offset
        if position < 0:
            raise ValueError("Negative offset")
        self.pos = position
        return position

    def tell(self):
        return self.pos

    def read(self, size=-1):
        amount = max(0, self.length - self.pos)
        if size >= 0:
            amount = min(size, amount)
        self.fp.seek(self.offset + self.pos)
        data = self.fp.read(amount)
        self.pos += len(data)
        return data


def archives(paths):
    for path in paths:
        with ZipFile(path) as archive:
            nested = [i for i in archive.infolist() if i.filename.lower().endswith(".apk")]
            if not nested:
                yield archive
            for item in nested:
                if item.flag_bits & 1:
                    raise ValueError("Encrypted split is not supported")
                if item.compress_type == ZIP_STORED:
                    with ZipFile(View(archive, item)) as split:
                        yield split
                else:
                    with tempfile.TemporaryFile() as fp:
                        with archive.open(item) as stream:
                            shutil.copyfileobj(stream, fp, 1024 * 1024)
                        fp.seek(0)
                        with ZipFile(fp) as split:
                            yield split


def entries(archive):
    """A split serialized player file is one entry, joined in numeric order."""
    parts = collections.defaultdict(dict)
    for item in archive.infolist():
        name = item.filename
        if name.startswith("assets/ab/") and name.endswith(".ab"):
            yield name, [item]
        elif name.startswith("assets/bin/Data/"):
            key = name[len("assets/bin/Data/"):]
            match = re.fullmatch(r"(sharedassets[0-9]+\.assets)\.split([0-9]+)", key)
            if match:
                parts[match[1]][int(match[2])] = item
            elif re.fullmatch(
                r"globalgamemanagers(?:\.assets)?|level[0-9]+|sharedassets[0-9]+\.assets|"
                r"resources\.assets|[a-f0-9]{32}|Resources/unity_builtin_extra|unity default resources",
                key,
            ):
                yield name, [item]
    for name, segments in parts.items():
        if sorted(segments) != list(range(len(segments))):
            raise ValueError("Incomplete sharedassets split")
        yield "assets/bin/Data/" + name, [segments[i] for i in range(len(segments))]


def identity(name):
    uid = hashlib.sha256(name.encode("utf-8")).hexdigest()[:12]
    kind = "base" if name.startswith("assets/bin/Data/") else "bundle"
    label = name.rsplit("/", 1)[-1].removesuffix(".ab")
    label = re.sub(r"^assets_(?:resources_)?", "", label.lower())
    category = label.split("_")[0].split(".")[0] if kind == "bundle" else "base"
    if not re.fullmatch("[a-z]{2,24}", category):
        category = "other"
    label = re.sub("[^a-z0-9_-]", "_", label).strip("_")[:96]
    if re.search(r"key|secret|password|token|clientid|http|sdk|(?:^|_)wx[a-z]{3}(?:_|$)|[a-f0-9]{24}", label):
        label = "entry_" + uid
    return uid, kind, category, label


def load(archive, parts):
    if sum(part.file_size for part in parts) > MAX_BYTES:
        raise ValueError("Oversized entry")
    data = b"".join(archive.read(part) for part in parts)
    # Resolve resources only within this in-memory environment.
    env = UnityPy.Environment(fs=MemoryFileSystem(), path="/")
    env.load_file(data)
    objects = list(env.objects)
    if not objects:
        raise ValueError("No objects")
    return objects


def tsv(path, header, rows):
    with path.open("x", encoding="utf-8", newline="") as stream:
        writer = csv.writer(stream, delimiter="\t", lineterminator="\n")
        writer.writerow(header)
        writer.writerows(rows)


def scan(paths, out):
    catalog, types, seen = [], collections.Counter(), set()
    for archive in archives(paths):
        for name, parts in entries(archive):
            uid, source, category, label = identity(name)
            if uid in seen:
                raise ValueError("Duplicate ID. Use either an XAPK or its split APKs.")
            seen.add(uid)
            size = sum(item.file_size for item in parts)
            try:
                counts = collections.Counter(o.type.name for o in load(archive, parts))
                types.update(counts)
                status = "ok"
            except Exception as err:
                counts = collections.Counter()
                status = type(err).__name__
            catalog.append([uid, source, category, size, sum(counts.values()),
                            *(counts[k] for k in COUNTS), status, label])
            if len(seen) % 100 == 0 or size > 12000000:
                gc.collect()
            if len(seen) % 1000 == 0:
                print(f"Scanned {len(seen)}", flush=True)
    if not seen:
        raise ValueError("No Unity assets found")
    tsv(out / "catalog.tsv", HEADER, sorted(catalog))
    tsv(out / "types.tsv", ["ObjectType", "Count"], types.most_common())
    categories = collections.defaultdict(collections.Counter)
    for row in catalog:
        totals = categories[row[2]]
        totals["Entries"] += 1
        totals["Failed"] += int(row[-2] != "ok")
        totals.update(dict(zip(HEADER[3:-2], row[3:-2])))
    columns = ["Entries", "Failed", *HEADER[3:-2]]
    tsv(out / "categories.tsv", ["Category", *columns],
        ([cat, *(counts[col] for col in columns)] for cat, counts in sorted(categories.items())))
    print(f"Scanned {len(seen)} entries, {sum(types.values())} objects, "
          f"{sum(row[-2]!='ok' for row in catalog)} failed.")


def number(value):
    if not math.isfinite(value):
        raise ValueError("Nonfinite transform")
    return value


def axes(v, names="xyz"):
    return [number(getattr(v, a)) for a in names]


def clean(value):
    return re.sub(r"[\x00-\x1f\x7f/\\]", "_", value)[:180].encode("utf-8", "replace").decode()


def public_label(name):
    # For catalog-linked example geometry, keep plain node labels only.
    if not re.fullmatch(r"[A-Za-z0-9 _()\u3400-\u9fff.\-]{1,76}",name):
        return "Node"
    if re.search(r"(?i)secret|token|(?:^|_)wx[a-z]{3}(?:_|$)|pass(word)?|private|https?|www|sdk|api|key|[a-f0-9]{24}",name):
        return "Node"
    return name


def hierarchy(objects, plain_names=False):
    """Transform IDs are scoped to their serialized file. Never execute component scripts."""
    assets, nodes = {}, []
    for reader in objects:
        group = assets.setdefault(id(reader.assets_file), {})
        group[reader.path_id] = reader
    for index, group in enumerate(assets.values()):
        def key(path_id):
            return f"{index}_{path_id}"

        def local(ref):
            return group.get(ref.m_PathID) if ref.m_FileID == 0 else None

        trans = {pid: r.read() for pid, r in group.items() if r.type.name in {"Transform", "RectTransform"}}
        order = {(pid, ref.m_PathID): i for pid, t in trans.items()
                 for i, ref in enumerate(t.m_Children) if ref.m_FileID == 0}
        for pid, t in trans.items():
            game_reader = local(t.m_GameObject)
            if game_reader is None or game_reader.type.name != "GameObject":
                raise ValueError("Missing GameObject")
            go = game_reader.read()
            parent = t.m_Father
            components = []
            for pair in go.m_Component:
                comp = local(pair.component)
                components.append(comp.type.name if comp else "Unresolved")
            root = parent.m_FileID == 0 and parent.m_PathID == 0
            linked = not root and parent.m_FileID == 0 and parent.m_PathID in trans
            node = dict(id=key(pid), parent=key(parent.m_PathID) if linked else "",
                        unresolvedParent=not (root or linked), name=public_label(go.m_Name) if plain_names else clean(go.m_Name),
                        order=order.get((parent.m_PathID, pid), 0), active=bool(go.m_IsActive),
                        components=components, position=axes(t.m_LocalPosition),
                        rotation=axes(t.m_LocalRotation, "xyzw"), scale=axes(t.m_LocalScale),
                        rect=group[pid].type.name == "RectTransform")
            if node["rect"]:
                for name in ["AnchorMin", "AnchorMax", "Pivot", "SizeDelta", "AnchoredPosition"]:
                    node[name[0].lower() + name[1:]] = axes(getattr(t, "m_" + name), "xy")
            nodes.append(node)
    return sorted(nodes, key=lambda n: (n["parent"], n["order"]))


def write(path, data):
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("xb") as stream:
        stream.write(data)


def safe_stem(name):
    return "a_" + (re.sub(r"[^A-Za-z0-9_-]", "_", name)[:72] or "asset")


def image_bytes(reader):
    image = reader.image
    stream = io.BytesIO()
    image.save(stream, format="PNG")
    return stream.getvalue()


def spine_assets(objects):
    """Only paired .skel + .atlas with local texture pages. Avoid arbitrary TextAsset dumps."""
    text, textures = {}, {}
    for obj in objects:
        if obj.type.name == "TextAsset":
            rec = obj.read()
            if rec.m_Name.endswith((".skel", ".atlas")):
                text[rec.m_Name] = rec.m_Script.encode("utf-8", "surrogateescape")
        elif obj.type.name == "Texture2D":
            tex = obj.read()
            textures[tex.m_Name] = tex
    for name, skel in text.items():
        if not name.endswith(".skel"):
            continue
        stem = name[:-5]
        atlas = text.get(stem + ".atlas")
        if not atlas:
            raise ValueError("No matching atlas")
        lines = atlas.decode("utf-8-sig").splitlines()
        pages = {}
        for n, line in enumerate(lines):
            if not line.strip().lower().endswith(".png") or (n > 0 and lines[n-1].strip()):
                continue
            ref = line.strip()[:-4]
            if ref not in textures:
                raise ValueError("Missing atlas page")
            page = safe_stem(ref) + ".png"
            lines[n] = page
            pages[page] = image_bytes(textures[ref])
        if not pages:
            raise ValueError("No atlas pages")
        prefix = safe_stem(stem)
        yield prefix + ".skel.bytes", skel
        yield prefix + ".atlas.txt", ("\n".join(lines) + "\n").encode("utf-8")
        yield from pages.items()


def obj_mesh(asset):
    """Normalize face indices when the source mesh omits UV or normal data."""
    asset.m_Name = safe_stem(asset.m_Name)
    obj = asset.export()
    if not obj:
        raise ValueError("Empty mesh")
    normals = "\nvn " in obj
    uv = "\nvt " in obj
    if not (normals and uv):
        pattern = r"\1/\1" if uv else (r"\1//\1" if normals else r"\1")
        obj = re.sub(r"(\d+)/\d+/\d+", pattern, obj)
    return obj.encode("ascii")


def file_content(reader, kind):
    asset = reader.read()
    if kind in {"texture", "sprite"}:
        yield "png", image_bytes(asset)
    elif kind == "mesh":
        yield "obj", obj_mesh(asset)
    elif kind == "audio":
        for value in asset.samples.values():
            if value[:4] == b"RIFF" and value[8:12] == b"WAVE":
                yield "wav", value
            elif value[:4] == b"OggS":
                yield "ogg", value
            elif value[4:8] == b"ftyp":
                yield "m4a", value
            else:
                raise ValueError("Unknown audio data")
    elif kind == "video":
        from UnityPy.helpers.ResourceReader import get_resource_data
        ref = asset.m_ExternalResources
        if ref.m_Size > MAX_BYTES:
            raise ValueError("Oversized video")
        data = get_resource_data(ref.m_Source, reader.assets_file, ref.m_Offset, ref.m_Size)
        if data[4:8] != b"ftyp":
            raise ValueError("Unknown video data")
        yield "mp4", data


def export_entry(objects, uid, folder, category, kinds, log, plain_names):
    def report(kind, index, written="", status="ok"):
        log.append([uid, kind, index, written, status])

    if "hierarchy" in kinds:
        try:
            nodes = hierarchy(objects, plain_names)
            if nodes:
                data = json.dumps(dict(id=uid, nodes=nodes), ensure_ascii=False,
                                  separators=(",", ":"), allow_nan=False)
                write(folder / "hierarchy.json", data.encode("utf-8"))
                report("hierarchy", len(nodes), "hierarchy.json")
        except OSError:
            raise
        except Exception as err:
            report("hierarchy", "-", status=type(err).__name__)
    if "spine" in kinds and category in {"model", "effect", "minigame", "ui", "scenes"}:
        try:
            for name, data in spine_assets(objects):
                write(folder / "spine" / name, data)
                report("spine", "-", "spine/" + name)
        except OSError:
            raise
        except Exception as err:
            report("spine", "-", status=type(err).__name__)
    for i, obj in enumerate(objects):
        kind = {"Texture2D": "texture", "Sprite": "sprite", "Mesh": "mesh",
                "AudioClip": "audio", "VideoClip": "video"}.get(obj.type.name)
        if kind not in kinds:
            continue
        try:
            for j, (suffix, data) in enumerate(file_content(obj, kind)):
                filename = f"{kind}/{i}_{obj.path_id}_{j}.{suffix}"
                write(folder / filename, data)
                report(kind, i, filename)
        except OSError as err:
            if err.errno in {17, 28, 30, 13}:
                raise
            report(kind, i, status=type(err).__name__)
        except Exception as err:
            report(kind, i, status=type(err).__name__)


def export(args):
    log, seen = [], set()
    kinds = set(args.kinds.split(","))
    for archive in archives(args.paths):
        for name, parts in entries(archive):
            uid, source, category, label = identity(name)
            if not (args.all or uid in args.id or category in args.category):
                continue
            if uid in seen:
                raise ValueError("Duplicate ID. Use either an XAPK or its split APKs.")
            seen.add(uid)
            try:
                objects = load(archive, parts)
            except Exception as err:
                log.append([uid, "entry", "-", "", type(err).__name__])
                continue
            before = len(log)
            export_entry(objects, uid, args.out / uid, category, kinds, log, args.plain_names)
            if len(log) == before:
                log.append([uid, "entry", "-", "", "no-match"])
            if len(seen) % 30 == 0:
                gc.collect()
            if len(seen) % 250 == 0:
                print(f"Processed {len(seen)}", flush=True)
    tsv(args.out / "export.tsv", ["Id", "Kind", "IndexOrNodes", "File", "Status"], log)
    missing = set(args.id) - seen
    if not seen or missing:
        raise SystemExit("No matches or unknown ID: " + ", ".join(sorted(missing)))
    failed = sum(row[-1] not in {"ok", "no-match"} for row in log)
    print(f"Processed {len(seen)} entries, {sum(row[-1]=='ok' for row in log)} files, {failed} errors.")
    if failed:
        raise SystemExit(2)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=["scan", "export"])
    parser.add_argument("paths", nargs="+", type=Path)
    parser.add_argument("--out", required=True, type=Path, help="New output directory")
    parser.add_argument("--id", action="append", default=[], help="Entry ID from catalog.tsv, repeatable")
    parser.add_argument("--category", action="append", default=[], help="Category from catalog.tsv, repeatable")
    parser.add_argument("--plain-names", action="store_true", help="Use conservative hierarchy labels")
    parser.add_argument("--all", action="store_true")
    parser.add_argument("--kinds", help="Comma separated: " + ",".join(TYPES))
    args = parser.parse_args()
    if args.action == "export":
        if not args.kinds or set(args.kinds.split(",")) - set(TYPES):
            parser.error("Provide --kinds and supported types")
        if args.all == bool(args.id or args.category):
            parser.error("Choose --id / --category OR --all")
    elif args.all or args.plain_names or args.id or args.category or args.kinds:
        parser.error("Selectors are only valid with export")
    args.out.mkdir(parents=True, exist_ok=False)
    if args.action == "scan":
        scan(args.paths, args.out)
    else:
        export(args)


if __name__ == "__main__":
    main()
