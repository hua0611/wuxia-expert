"""Create deterministic Unity metadata, or verify the scene and references."""
from pathlib import Path
import hashlib,sys,re
root=Path(__file__).resolve().parents[1]
fixed={'Study/Replay.unity':'ef8e73a8ad3347199cf31af68fca5304','Study/SessionView.cs':'a50dd2cb47584407bbf8c4fb66f746db'}
paths=[p for p in (root/'Assets').rglob('*') if p.suffix!='.meta']
ids=set()
for p in paths:
    key=p.relative_to(root/'Assets').as_posix()
    guid=fixed.get(key,hashlib.sha256(('SixFlows.147/'+key).encode()).hexdigest()[:32])
    if guid in ids:raise ValueError('reused '+guid)
    ids.add(guid)
    meta=Path(str(p)+'.meta')
    kind={'.cs':'MonoImporter','.txt':'TextScriptImporter'}.get(p.suffix,'DefaultImporter')
    data='fileFormatVersion: 2\nguid: '+guid+'\n'
    if p.is_dir():data+='folderAsset: yes\n'
    data+=kind+':\n  externalObjects: {}\n'
    if p.suffix=='.cs':data+='  serializedVersion: 2\n  defaultReferences: []\n  executionOrder: 0\n  icon: {instanceID: 0}\n'
    data+='  userData:\n  assetBundleName:\n  assetBundleVariant:\n'
    if '--write' in sys.argv:meta.write_text(data,encoding='utf8')
    if 'guid: '+guid not in meta.read_text(encoding='utf8'):raise ValueError(key)
build=(root/'ProjectSettings/EditorBuildSettings.asset').read_text()
scene=(root/'Assets/Study/Replay.unity').read_text()
if fixed['Study/Replay.unity'] not in build or 'Assets/Study/Replay.unity' not in build or fixed['Study/SessionView.cs'] not in scene:raise ValueError('scene binding')
if 'FrameExperiment' in scene:raise ValueError('old script')
for f in ['Tour/Levels','Tour/Slots','Native/Vectors']:
    if (root/'Evidence'/(f+'.tsv')).read_bytes()!=(root/'Assets/Resources'/(Path(f).name+'.txt')).read_bytes():raise ValueError(f)
print('Scene, resources and',len(ids),'unique GUIDs checked')
