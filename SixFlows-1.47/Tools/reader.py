"""Build the standalone reader. The replay entries come from Checks/results.txt."""
from pathlib import Path
import json,sys
root=Path(__file__).resolve().parents[1]
dirs={'Replay':'整合回放','Chests':'每日寶箱','Sign':'兩套簽到','Tour':'快速遊歷','Events':'限時活動','State':'角色與任務','Home':'家園與釣魚','Social':'幫會與組隊','Presentation':'獎勵介面','Native':'指令比對'}
files={}
def add(name,paths):
    files[name]={p.relative_to(root).as_posix():p.read_text(encoding='utf8') for p in paths if p.is_file()}
for folder,title in dirs.items():
    study=root/'Assets/Study'/folder
    ev=root/'Evidence'/folder
    items=[ev/'README.md']+sorted(study.glob('*.cs'),key=lambda p:('Checks' in p.name,p.stat().st_size>13000,p.name))+sorted(ev.glob('*.tsv'))
    if folder=='Replay':items=[root/'README.md',root/'Checks/results.txt',root/'Checks/compile.txt',root/'Assets/Study/SessionView.cs']+items
    add(title,items)
add('方法與分支',[root/'Evidence/Methods.tsv',root/'Evidence/Branches.tsv'])
out=Path(sys.argv[1]) if len(sys.argv)>1 else root/'Reader.html'
data=json.dumps(files,ensure_ascii=False,separators=(',',':')).replace('<','\\u003c')
out.write_text((root/'Tools/template.html').read_text(encoding='utf8').replace('/*files*/{}',data),encoding='utf8')
print('Reader',len(files),'topics',sum(map(len,files.values())),'files')
