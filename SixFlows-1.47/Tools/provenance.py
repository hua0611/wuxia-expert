"""Recheck the supplied 1.47 archive, physical splits, REA metadata and local native image."""
import sys,hashlib,json,argparse,zipfile
from pathlib import Path
root=Path(__file__).resolve().parents[1]
sha=lambda path:hashlib.sha256(path.read_bytes()).hexdigest()
def digest(src):
    h=hashlib.sha256()
    for data in iter(lambda:src.read(4<<20),b''):h.update(data)
    return h.hexdigest()
def bundle(args):
    data=json.loads(args.inventory.read_text(encoding='utf8'))
    with args.archive.open('rb') as f:archive=digest(f)
    if archive!='4cbd071c2d55880a950a036276f1fc64ad14879f116da1e7564e1c0286cca5d2':raise ValueError('XAPK version')
    with zipfile.ZipFile(args.archive) as z:
        parts={}
        for k in z.namelist():
            if k.endswith('.apk'):
                with z.open(k) as src:parts[digest(src)]=z.getinfo(k).file_size
    output={'XAPK':archive}
    for filename,path in [('arm64',args.cache/'arm64.apk'),('base',args.cache/'base.apk'),('init',args.init)]:
        with path.open('rb') as f:key=digest(f)
        if parts.pop(key)!=path.stat().st_size:raise ValueError(filename)
        output[filename]=key
    if parts:raise ValueError('extra splits')
    output['metadata']=sha(args.cache/'meta.dat')
    if output['metadata']!=data['metadata_sha256']:raise ValueError('metadata version')
    with zipfile.ZipFile(args.cache/'arm64.apk') as z, z.open('lib/arm64-v8a/libil2cpp.so') as src:output['IL2CPP']=digest(src)
    f=root/'Evidence/InputHashes.json'
    value=json.dumps(output,sort_keys=True,indent=2)+'\n'
    if args.write:f.write_text(value,encoding='utf8')
    if value!=f.read_text(encoding='utf8'):raise ValueError('input hash mismatch')
    print('1.47 outer archive, all three APKs, metadata and ARM64 image matched')
if __name__=='__main__':
    p=argparse.ArgumentParser()
    for k in ['archive','cache','init','inventory']:p.add_argument('--'+k,required=True,type=Path)
    p.add_argument('--write',action='store_true')
    bundle(p.parse_args())
