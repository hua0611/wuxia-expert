"""Extract a local 1.47 DTO dictionary from the public metadata tables. No network."""
from argparse import ArgumentParser
from collections import Counter, defaultdict
from hashlib import sha256
from pathlib import Path
import csv
import io
import json
import re

REFERENCE = Path(__file__).resolve().parents[1] / "Reference"
META = REFERENCE / "Metadata"
OUTPUT = REFERENCE / "Client/Contracts"
# The type numbers below are metadata rows, not stable across versions.
HASHES = {
    "types": "adc32292f5d10dc50737bc220faca687a7b68cdf37fc420b627a05641cd242cc",
    "methods": "92ed168831f7491642cca8ce0e416e56d3dd54d96e19bcf33f450adeb574a94b",
    "fields": "69ee2245ad594f36b56b563f897e5cb731c9646309459e1acec90a291b607393",
}
# Reviewed gameplay records from GameProto.dll only. Ranges include both ends.
SECTIONS = {
    "battle": "7262-7267 7270-7299 7301-7307 7314-7315 7324 7528-7530 7532 7537 7599-7602",
    "chapter": "7567-7574 7579-7581 7583-7593 7595-7598 7603-7606 8584-8590 10507 10510-10512",
    "inventory": "7316-7317 7322-7323 7325 8557-8566 8569-8570 8572-8579 9712 10444-10454",
    "achievement": "7333-7338",
    "mission": "7319 7531 7923-7932 8615-8624 8629-8633 10274-10279 10382-10389",
    "draw": "7731-7748 7751-7752 10443",
    "event_draw": "7415-7420 7433 7495-7505 7512-7517 8903-8908 9202-9207 9342-9345 9349-9350 9352-9355 9365-9368 9370 9509 9535-9545 9571 9573-9575",
    "equipment": "7959-7974",
    "guild": "8147-8148 8150 8161-8162 8174-8181 8183 8193-8196 8199-8201 8203 8213-8221 8224-8225 8228-8234 8237-8248 8260-8269 8274-8275",
    "hero": "8321-8371 10508-10509",
    "rank": "9769-9789 10494-10498",
    "shop": "7320 8625-8628 10056-10057 10068-10072 10079-10086 10091-10104",
    "common": "7327 10502",
}
TECH = {
    "serializer": [18087, 18088, 18089, 18090],
    "HTTP": [14226, 16835, 17579],
    "WebSocket": [14256, 14257],
    "TCP": [17472, 17568],
    "UDP": [15219],
}
# No packet framing, identifiers for live operations, PII, session or integrity data.
OMIT = re.compile(
    r"login|auth|account|token|(?<!star)secret|password|uin(?:$|info|list|cnt)|nickname|"
    r"mobile|email|avatar|headimage|nickname|profile|roleid|playerid|"
    r"sec(?:ure|urity)|packagehead|pkg|check|verify|battle(?:g|u)id|seed|"
    r"relay|room|ipaddr|portnum|address|codesign|http|report|device|sdk|"
    r"channelid|guildname|guildnotice|guildid|chat|phone|serialnumber|openid|"
    r"session|payment|recharge|_name_|\.CSGM|\.CSSvr|voucher",
    re.I,
)
NUMBERS = {
    "byte": (0, 255), "sbyte": (-128, 127),
    "short": (-32768, 32767), "ushort": (0, 65535),
    "int": (-(2**31), 2**31-1), "uint": (0, 2**32-1),
    "long": (-(2**63), 2**63-1), "ulong": (0, 2**64-1),
}
SCALARS = {"bool": "boolean", "string": "string", "float": "number", "double": "number"}
NAME = re.compile(r"\bnet\.[A-Za-z_]\w*")
METHOD = re.compile(r" ([a-zA-Z_]\w*)$")


def require(ok, message):
    if not ok:
        raise ValueError(message)


def read_index(stem):
    data = (META / (stem + ".tsv")).read_bytes().replace(b"\r\n", b"\n")
    require(sha256(data).hexdigest() == HASHES[stem], "Unexpected metadata revision: " + stem)
    yield from csv.DictReader(io.StringIO(data.decode("utf-8")), delimiter="\t", quoting=csv.QUOTE_NONE)


def read_domains():
    selected = {}
    for group, spans in SECTIONS.items():
        for span in spans.split():
            bounds = span.split("-")
            for idx in range(int(bounds[0]), int(bounds[-1]) + 1):
                require(idx not in selected, f"Duplicate {idx}")
                selected[idx] = group
    return dict(sorted(selected.items()))


def kind(name):
    if "Notify" in name:
        return "notify"
    for suffix, label in (("Req", "request"), ("Res", "response"), ("Cfg", "config"), ("Config", "config")):
        if name.endswith(suffix):
            return label
    return "record"


def encode(fields, rows):
    stream = io.StringIO()
    writer = csv.writer(stream, delimiter="\t", lineterminator="\n")
    writer.writerow(fields.split())
    writer.writerows(rows)
    return stream.getvalue()


def dump(obj):
    return json.dumps(obj, indent=2, ensure_ascii=False) + "\n"


def field_schema(value, chosen):
    scalar = value.removesuffix("[]")
    if scalar in NUMBERS:
        low, high = NUMBERS[scalar]
        prop = {"type": "integer", "minimum": low, "maximum": high}
    elif scalar in SCALARS:
        prop = {"type": SCALARS[scalar]}
    elif scalar in chosen:
        prop = {"$ref": "#/$defs/" + scalar}
    else:
        return None
    return {"type": "array", "items": prop} if value.endswith("[]") else prop


def collect():
    domains = read_domains()
    catalog = {int(r["TypeID"]): r for r in read_index("types")}
    subjects = {i: t["FullName"] for i, t in catalog.items()
                if t["Assembly"] == "GameProto.dll" and t["FullName"].startswith("net.")}
    ids = {}
    for i in domains:
        name = subjects[i]
        require(catalog[i]["Kind"] == "class" and NAME.fullmatch(name), name)
        require(not OMIT.search(name) and name not in ids, name)
        ids[name] = i

    # Extract methods for index references only. A signature never proves runtime execution.
    codecs = defaultdict(dict)
    links = []
    for r in read_index("methods"):
        t, mid, sig = int(r["TypeID"]), int(r["MethodID"]), r["Signature"]
        if t in subjects:
            for method, typ in (("pack", "PbWriteBuf"), ("unpack", "PbReadBuf")):
                if " " + method + "(" in sig and "ProtoBase." + typ in sig:
                    require(method not in codecs[t], f"Ambiguous {method} on {t}")
                    codecs[t][method] = mid
            continue
        caller = catalog[t]["FullName"]
        if "net." not in sig or catalog[t]["Assembly"] != "GameLogic.dll" or not re.fullmatch(r"C4Game\.\w+", caller):
            continue
        result, sep, params = sig.partition("(")
        if not sep or OMIT.search(caller) or OMIT.search(sig):
            continue
        method = METHOD.search(result)
        if method:
            for part, role in ((result, "return"), (params, "parameter")):
                for dto in sorted(set(NAME.findall(part)) & ids.keys()):
                    links.append([ids[dto], dto, t, caller, mid, method[1], role])

    definitions = {subjects[i]: {"type": "object", "properties": {}, "additionalProperties": False} for i in domains}
    resources = {
        i: ids["net.CS" + row["FullName"][7:]]
        for i, row in catalog.items()
        if row["Assembly"] == "GameProto.dll" and row["FullName"].startswith("ResDef.")
        and "net.CS" + row["FullName"][7:] in ids
    }
    local_fields = defaultdict(dict)
    fields, observed = [], Counter()
    for r in read_index("fields"):
        owner = int(r["TypeID"])
        if owner in resources:
            label = re.fullmatch(r"public ([\w.]+(?:\[\])?) (\w+)", r["Signature"])
            require(label is not None and not OMIT.search(r["Signature"]), "Invalid resource field")
            local_fields[owner][label[2]] = (int(r["FieldID"]), label[1])
        if owner not in domains:
            continue
        observed[owner] += 1
        sig = r["Signature"]
        m = re.fullmatch(r"public ([\w.]+(?:\[\])?) (\w+)", sig)
        if not m or OMIT.search(sig):
            continue
        value, label = m.groups()
        schema = field_schema(value, ids)
        if schema is None:
            continue
        obj = definitions[subjects[owner]]["properties"]
        require(label not in obj, label)
        obj[label] = schema
        fields.append([owner, subjects[owner], int(r["FieldID"]), label, value,
                       ids.get(value.removesuffix("[]"), "-")])

    # Name matches alone do not establish copying, precedence or value equality.
    overlaps = []
    for source, target in sorted(resources.items()):
        left = local_fields[source]
        right = {key: (fid, val) for i, _, fid, key, val, _ in fields if i == target}
        require(len(left) == int(catalog[source]["FieldCount"]), f"Missing resource field {source}")
        for label in sorted(left.keys() | right.keys()):
            aid, atype = left.get(label, ("-", "-"))
            bid, btype = right.get(label, ("-", "-"))
            side = "both" if label in left and label in right else "resource" if label in left else "dto"
            overlaps.append([source, catalog[source]["FullName"], target, subjects[target],
                             label, aid, atype, bid, btype, side])

    types, pairs = [], []
    counts = Counter()
    for i, group in domains.items():
        name = subjects[i]
        n = int(catalog[i]["FieldCount"])
        require(observed[i] == n and set(codecs[i]) == {"pack", "unpack"}, f"Missing evidence for {i}")
        role = kind(name)
        counts[role] += 1
        types.append([i, name, group, role, codecs[i]["pack"], codecs[i]["unpack"],
                      n, len(definitions[name]["properties"])])
        if role == "request" and name[:-3] + "Res" in ids:
            response = name[:-3] + "Res"
            pairs.append([group, i, name, ids[response], response])
    tech = [[feature, i, catalog[i]["Assembly"], catalog[i]["FullName"], catalog[i]["Kind"]]
            for feature, numbers in TECH.items() for i in numbers]

    # Fixed examples make changes to the metadata parser or scope visible.
    require(any(f[0] == 10454 and f[3] == "ItemData" and f[5] == 10453 for f in fields), "Bag nesting")
    require(any(f[0] == 7731 and f[3:5] == ["EnsureCnt", "int"] for f in fields), "Draw state")
    require(any(f[0] == 7960 and f[3:5] == ["CuiLianFailCnt", "int"] for f in fields), "Equipment")
    require(any(link[0] == 10454 and link[4] == 9453 and link[-1] == "parameter" for link in links), "Bag use")
    require(any(p[1] == 7735 and p[3] == 7738 for p in pairs), "Draw pair")
    summary = {
        "version": "1.47", "namespaceTypes": len(subjects),
        "withCodecPair": sum(len(x) == 2 for x in codecs.values()),
        "selected": len(types), "domains": dict(Counter(domains.values())), "shapes": dict(counts),
        "declaredFields": sum(observed.values()), "publishedFields": len(fields),
        "omittedFields": sum(observed.values()) - len(fields),
        "nestedFields": sum(x[5] != "-" for x in fields), "namePairs": len(pairs),
        "clientReferences": len(links), "clientMethods": len({x[4] for x in links}),
        "transportAndCodecTypes": len(tech),
        "resourceTypePairs": len(resources), "resourceFields": dict(Counter(row[-1] for row in overlaps)),
    }
    return {
        "types.tsv": encode("TypeID FullName Domain Shape PackMethodID UnpackMethodID DeclaredFields PublishedFields", types),
        "fields.tsv": encode("TypeID FullName FieldID Field ValueType RelatedTypeID", fields),
        "pairs.tsv": encode("Domain RequestTypeID RequestName ResponseTypeID ResponseName", pairs),
        "links.tsv": encode("TypeID FullName ClientTypeID ClientType MethodID MethodName Position", sorted(links)),
        "resource-diff.tsv": encode(
            "ResourceTypeID ResourceType TypeID FullName Field ResourceFieldID ResourceValueType FieldID ValueType Seen",
            overlaps),
        "transport.tsv": encode("Feature TypeID Assembly FullName Kind", tech),
        "schema.json": dump({"$schema": "https://json-schema.org/draft/2020-12/schema",
                             "title": "1.47 offline gameplay projections",
                             "$comment": "Choose a named definition in $defs. Partial records only. No wire format.",
                             "$defs": definitions}),
        "coverage.json": dump(summary),
    }


def validate_projection(text, subject):
    # Only exported, hash-checked local definitions can provide schema references.
    try:
        from jsonschema import Draft202012Validator
    except ImportError as exc:
        raise SystemExit("These optional checks require jsonschema 4.x.") from exc
    bundle = json.loads(text)
    definitions = bundle["$defs"]
    Draft202012Validator.check_schema(bundle)

    def validator(key):
        require(key in definitions, "Unknown selected type")
        return Draft202012Validator({**bundle, "$ref": "#/$defs/" + key})

    if subject:
        key, filename = subject
        obj = json.loads(Path(filename).read_text(encoding="utf-8-sig"))
        require(validator("net." + key.removeprefix("net.")).is_valid(obj), "Invalid field name or shape")
        print("Local record passed structural checks.")
        return

    def sample(prop):
        if "$ref" in prop:
            return {}
        if prop["type"] == "array":
            return [sample(prop["items"])]
        return {"boolean": False, "string": "", "integer": 0, "number": 0.25}[prop["type"]]

    for key, spec in definitions.items():
        check = validator(key)
        example = {label: sample(t) for label, t in spec["properties"].items()}
        require(check.is_valid(example), "Synthetic record failed " + key)
        require(not check.is_valid({"unknownField": 0}), "Unexpected field allowed " + key)
    bag = validator("net.CSBagData")
    require(bag.is_valid({"ItemData": [{"StackCnt": 1}]}), "Nested item")
    require(not bag.is_valid({"ItemData": [{"StackCnt": -1}]}), "Unsigned item count")
    require(not bag.is_valid({"ItemData": {"StackCnt": 1}}), "Expected item array")
    require(not bag.is_valid({"IsAll": 256}), "Byte range")
    print(f"Passed {len(definitions)} valid and invalid record pairs and four bag checks.")


def main():
    p = ArgumentParser(description=__doc__)
    p.add_argument("--verify-only", action="store_true", help="Recompute from the local metadata and compare")
    p.add_argument("--inspect", metavar="NAME", help="Show one exported type and direct declaration references")
    more = p.add_mutually_exclusive_group()
    more.add_argument("--schema-tests", action="store_true", help="Test JSON Schema using synthetic records")
    more.add_argument("--check-record", nargs=2, metavar=("TYPE", "FILE"), help="Validate one offline JSON record")
    options = p.parse_args()
    rows = collect()
    if not (options.verify_only or options.inspect or options.schema_tests or options.check_record):
        OUTPUT.mkdir(parents=True, exist_ok=True)
        for name, text in rows.items():
            (OUTPUT / name).write_bytes(text.encode("utf-8"))
    for name, text in rows.items():
        require((OUTPUT / name).read_text(encoding="utf-8") == text, "Stale " + name)
    coverage = json.loads(rows["coverage.json"])
    print("Verified {selected} DTOs, {publishedFields} fields, {namePairs} name pairs, "
          "{clientReferences} client references.".format(**coverage))
    if options.schema_tests or options.check_record:
        validate_projection(rows["schema.json"], options.check_record)
    if options.inspect:
        name = "net." + options.inspect.removeprefix("net.")
        if name not in json.loads(rows["schema.json"])["$defs"]:
            p.error("Unknown selected type")
        for key in ["types.tsv", "fields.tsv", "links.tsv"]:
            table = rows[key].splitlines()
            print(table[0])
            for row in table[1:]:
                if row.split("\t")[1] == name:
                    print(row)


if __name__ == "__main__":
    main()
