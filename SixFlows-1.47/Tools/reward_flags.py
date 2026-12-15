from pathlib import Path
import csv,sys
root=Path(__file__).resolve().parents[1]
out=root/'Assets/Study/State/Presentation.cs'
with (root/'Evidence/Presentation/Calls.tsv').open(encoding='utf8') as f:
    rows=list(csv.DictReader(f,delimiter='\t'))
lines=['// Generated from Evidence/Presentation/Calls.tsv by Tools/reward_flags.py.',
'namespace SixFlows.State','{','    public static class Presentation','    {',
'        // M16686 slot 14. The other two presentation flags are true throughout this sample.',
'        public static bool? ShowExp(int method)','        {','            switch (method)','            {']
for s in ('1','0'):
    for r in rows:
        if r['ShowHeroGetRewardUI']!='1' or r['ShowGetRewardUI']!='1':raise ValueError(r)
        if r['ShowExp']==s:
            lines.append('                case '+r['Caller']+': // '+r['Method'])
    lines.append('                    return '+('true' if s=='1' else 'false')+';')
lines.extend(['                default: return null;','            }','        }',
'        public static Feedback? Resolve(int method, bool error, int result)',
'        {','            bool? flag=ShowExp(method);',
'            return flag.HasValue ? InventoryMirror.AwardResult(error,result,flag.Value) : (Feedback?)null;',
'        }','    }','}',''])
text='\n'.join(lines)
if '--write' in sys.argv:out.write_text(text,encoding='utf8')
if text!=out.read_text(encoding='utf8'):raise ValueError('presentation flags')
print(len(rows),'UI flags match')
