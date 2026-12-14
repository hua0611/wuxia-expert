"""Create missing deterministic meta files in the tracked BattleLab subtree only."""
from pathlib import Path
import hashlib,re
ROOT=Path(__file__).resolve().parents[1]
def guid(path):
    return hashlib.sha256(('battle-lab-147/'+path).encode()).hexdigest()[:32]
def generate():
    for path in sorted([ROOT/'Assets/BattleLab',*(ROOT/'Assets/BattleLab').rglob('*')]):
        if path.name.endswith('.meta') or path.name.startswith('.'):continue
        meta=Path(str(path)+'.meta')
        if meta.exists():continue
        data='fileFormatVersion: 2\nguid: '+guid(path.relative_to(ROOT).as_posix())+'\n'
        if path.is_dir():data+='folderAsset: yes\n'
        if path.suffix=='.cs':data+='MonoImporter:\n  externalObjects: {}\n  serializedVersion: 2\n  defaultReferences: []\n  executionOrder: 0\n  icon: {instanceID: 0}\n'
        else:data+=('TextScriptImporter' if path.suffix in ('.csv','.txt','.json','.bytes') else 'DefaultImporter')+':\n  externalObjects: {}\n'
        meta.write_text(data+'  userData:\n  assetBundleName:\n  assetBundleVariant:\n',encoding='utf8')
if __name__=='__main__':generate()
