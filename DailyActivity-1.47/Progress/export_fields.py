"""Extract a small typed subset of the 1.47 member index for offline study."""
import csv
from pathlib import Path
OUT = Path(__file__).resolve().parent
META = OUT.parents[1] / "Unity/Reference/Metadata"
IDS = set(range(7923, 7933)) | set(range(10382, 10390)) | {
    6981, 6982, 6983, 10444, 10445, 10502
}
EXTRA = {3655, 3659, 3660, 5417, 5418, 5419, 5423, 5424, 5425, 43114, 43173}

def rows(name):
    with (META / (name + ".tsv")).open(encoding="utf-8", newline="") as f:
        yield from csv.DictReader(f, delimiter="\t")

def main():
    types = {r['TypeID']:r['FullName'] for r in rows('types')}
    fields = [r for r in rows('fields')
              if int(r['TypeID']) in IDS or int(r['FieldID']) in EXTRA]
    assert {int(r['TypeID']) for r in fields} >= IDS
    assert {int(r['FieldID']) for r in fields} >= EXTRA
    with (OUT/"fields.tsv").open("w", encoding="utf-8", newline="") as f:
        writer = csv.writer(f,delimiter="\t",lineterminator="\n")
        writer.writerow(["FieldID","TypeID","FullName","OffsetHex","Signature"])
        for r in fields:
            writer.writerow([r['FieldID'],r['TypeID'],types[r['TypeID']],r['OffsetHex'],r['Signature']])
    mids = {305,2462,4755,5707,5708,5714,16686,17435,17443,18490,19375,19515}
    methods = [r for r in rows('methods') if int(r["MethodID"]) in mids]
    assert len(methods) == len(mids)
    with (OUT/"calls.tsv").open("w", encoding="utf-8", newline="") as f:
        writer = csv.writer(f,delimiter="\t",lineterminator="\n")
        writer.writerow(["MethodID","TypeID","FullName","Slot","Signature"])
        for r in methods:
            writer.writerow([r["MethodID"],r["TypeID"],types[r["TypeID"]],r["Slot"] or "-",r["Signature"]])
    print(len(fields), "field declarations,",len(methods), "call declarations")

if __name__ == "__main__":
    main()
