"""Read the provided Android build offline. No APK installation or code loading."""

from pathlib import Path
from zipfile import ZipFile
import hashlib, json, sys, struct, shutil, tempfile
import UnityPy
from read_tables import parse

EXPECTED = "4cbd071c2d55880a950a036276f1fc64ad14879f116da1e7564e1c0286cca5d2"
PREFIX = "assets/ab/assets_resources_config_resbin_"
TABLES = """HeroBaseConfig HeroProfessionConfig HeroGradingConfig HeroZhenRongConfig HeroStarGrowUpConfig SkillLvUpConfig GamePlayGongFaCfg AttrDataConfig EquipBaseConfig EquipExtraAttrConfig EquipGrowConfig EquipPosLevelConfig EquipPosCuiLianConfig CurrencyTypeConfig LevelUpConsumedConfig ChapterConfig ChapterAttrRestraintCfg LevelBaseConfig MonsterCfg MonsterGuideConfig SkillBaseConfg fp_MonsterCfg fp_SkillBaseConfg""".split()


def texts(z, k):
    filename = (
        PREFIX + k.lower() + (".ab" if k == "fp_LevelWaveConfig" else ".bytes.ab")
    )
    env = UnityPy.load(z.read(filename))
    for obj in env.objects:
        if obj.type.name == "TextAsset":
            a = obj.read()
            yield a.m_Name, a.m_Script.encode("utf8", "surrogateescape")


def decode(z, directory):
    for k in TABLES:
        [(label, raw)] = texts(z, k if k.startswith("fp_") else "gat_" + k)
        rows = list(parse(k, raw))
        print(k, len(rows), flush=True)
        (directory / (k + ".json")).write_text(
            json.dumps(rows, ensure_ascii=False), encoding="utf8"
        )
    levels = json.loads((directory / "LevelBaseConfig.json").read_text(encoding="utf8"))
    ids = {l["LevelID"] for l in levels if 1001 <= l["ChapterID"] <= 1180}
    seen = set()
    with (directory / "waves.jsonl").open("w", encoding="utf8") as f:
        for label, raw in texts(z, "fp_LevelWaveConfig"):
            if not label.startswith("LevelWaveConfig") or int(label[15:]) not in ids:
                continue
            for row in parse("fp_LevelWaveConfig", raw):
                if row["LevelID"] != int(label[15:]):
                    raise ValueError(label)
                seen.add(row["LevelID"])
                f.write(json.dumps(row) + "\n")
    if seen != ids:
        raise ValueError(ids - seen)


def run(path, directory):
    directory.mkdir(parents=True, exist_ok=True)
    with path.open("rb") as src:
        if hashlib.file_digest(src, "sha256").hexdigest() != EXPECTED:
            raise ValueError(
                "Only the verified 1.47 XAPK is supported. Check the SHA-256."
            )
    with ZipFile(path) as z, z.open(
        "init_pack.apk"
    ) as pack, tempfile.TemporaryFile() as tmp:
        shutil.copyfileobj(pack, tmp, 2**20)
        with ZipFile(tmp) as inner:
            decode(inner, directory)


if __name__ == "__main__":
    run(Path(sys.argv[1]), Path(".cache"))
