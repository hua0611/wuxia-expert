using System;
using System.Collections.Generic;
using System.Linq;
using UnityEngine;
using static BattleStudy.CombatMath;

namespace BattleStudy
{
    // Offline input inspector. Play advances the fixed-step model, independent of rendering fps.
    [DisallowMultipleComponent]
    public sealed class BattleConsole : MonoBehaviour
    {
        readonly SessionPanel session=new SessionPanel();
        StudyData data;
        StudyData.Row hero;
        StudyData.Element[] elements;
        Trial trial;
        int[] heroIds, stars, levels;
        int heroIndex, starIndex, levelIndex, elemIndex, tab, art;
        int fps=30, speed, reduction=41, reloadReduction, attack=10000, armor;
        bool full, pvp, running, stunned, blocked, learned;
        int learnedCount;
        string error="", checkResult="";
        float elapsed;
        HashSet<int> selected=new HashSet<int>();
        Vector2 scroll;
        PlayRules.Health hp;
        GUIStyle title, section, line, accent, control, btn;
        Font nativeFont;
        static readonly Color Jade=new Color(.32f,.87f,.73f);
        static readonly Color Gold=new Color(1f,.77f,.37f);
        public static StudyData ReadData()
        {
            return new StudyData(key=>{
                var file=Resources.Load<TextAsset>("Study/"+key);
                if(file==null)throw new InvalidOperationException("Missing Study/"+key);
                return file.text;
            });
        }

        void Awake()
        {
            try
            {
                data=ReadData();
                heroIds=data.Heroes.Keys.ToArray();
                ChooseHero(4003,6);
                ResetTarget();
                var names=Font.GetOSInstalledFontNames();
                var font=new[]{"Microsoft JhengHei","PingFang TC","Noto Sans CJK TC","Microsoft YaHei","Noto Sans CJK SC","Arial Unicode MS"}
                    .FirstOrDefault(n=>names.Contains(n));
                if(font!=null)nativeFont=Font.CreateDynamicFontFromOSFont(font,18);
            }
            catch(Exception ex){ error=ex.Message; Debug.LogException(ex); }
        }
        void OnDestroy(){ if(nativeFont!=null)Destroy(nativeFont); }
        void ChooseHero(int id,int star=0)
        {
            heroIndex=Array.IndexOf(heroIds,id);
            stars=data.Heroes[id].Select(x=>x.Star).Distinct().OrderBy(x=>x).ToArray();
            starIndex=Math.Max(0,Array.IndexOf(stars,star));
            ChooseStar();
        }
        void ChooseStar()
        {
            levels=data.Heroes[heroIds[heroIndex]].Where(x=>x.Star==stars[starIndex]).Select(x=>x.Level).OrderBy(x=>x).ToArray();
            levelIndex=0;
            SetRow();
        }
        void SetRow()
        {
            hero=data.Heroes[heroIds[heroIndex]].First(x=>x.Star==stars[starIndex] && x.Level==levels[levelIndex]);
            ResetTrial();
        }
        void ResetTrial()
        {
            running=false; elapsed=0; full=false;
            trial=new Trial(data,hero,fps,speed,reduction,reloadReduction);
            Resolve();
        }
        void Resolve(){elements=data.Resolve(hero,full);elemIndex=0;}
        void Advance()
        {
            trial.Stunned=stunned; trial.NoTarget=blocked;
            int previous=trial.Fired;
            trial.Step();
            if(previous!=trial.Fired && trial.Branch!=null)
            {
                full=trial.FullLast;
                Resolve();
            }
        }
        void Update()
        {
            if(tab==4)session.Update(Time.unscaledDeltaTime);
            if(!running)return;
            elapsed+=Time.unscaledDeltaTime;
            while(elapsed>=1f/fps) {elapsed-=1f/fps;Advance();}
        }
        void ResetTarget(){hp=new PlayRules.Health(1000,30,50,3);}
        void DrawStyles()
        {
            GUIStyle Style(GUIStyle src,int size,Color color,bool bold=false)
            {
                var s=new GUIStyle(src){fontSize=size,wordWrap=true,richText=false,fontStyle=bold?FontStyle.Bold:FontStyle.Normal};
                if(nativeFont!=null)s.font=nativeFont;
                s.normal.textColor=color;
                return s;
            }
            title=Style(GUI.skin.label,25,Color.white,true);
            section=Style(GUI.skin.label,17,Jade,true);
            line=Style(GUI.skin.label,15,new Color(.86f,.9f,.94f));
            accent=Style(GUI.skin.label,16,Gold,true);
            btn=Style(GUI.skin.button,15,Color.white);
            control=Style(GUI.skin.toggle,15,Color.white);
        }
        static void RectFill(Rect rect,Color color)
        {
            Color prev=GUI.color;GUI.color=color;GUI.DrawTexture(rect,Texture2D.whiteTexture);GUI.color=prev;
        }
        void Bar(string label,long value,long target,Color color)
        {
            GUILayout.Label(label,line);
            var r=GUILayoutUtility.GetRect(1,9,GUILayout.ExpandWidth(true));
            RectFill(r,new Color(.14f,.22f,.29f));
            r.width*=Mathf.Clamp01((float)value/Math.Max(1,target));RectFill(r,color);
            GUILayout.Space(6);
        }
        bool Button(string text)=>GUILayout.Button(text,btn,GUILayout.MinHeight(32));
        bool Toggle(bool flag,string label)=>GUILayout.Toggle(flag,label,control,GUILayout.MinHeight(27));
        int Cycle(string label,int i,int n)
        {
            GUILayout.BeginHorizontal();
            if(GUILayout.Button("◀",btn,GUILayout.Width(36),GUILayout.Height(28)))i=(i+n-1)%n;
            GUILayout.Label(label,line,GUILayout.ExpandWidth(true));
            if(GUILayout.Button("▶",btn,GUILayout.Width(36),GUILayout.Height(28)))i=(i+1)%n;
            GUILayout.EndHorizontal();
            return i;
        }
        int Slider(string label,int v,int max,string unit="%")
        {
            GUILayout.BeginHorizontal();
            GUILayout.Label(label+"   "+v+unit,line,GUILayout.Width(185));
            GUILayout.BeginVertical();GUILayout.Space(8);
            int next=Mathf.RoundToInt(GUILayout.HorizontalSlider(v,0,max));
            GUILayout.EndVertical();GUILayout.EndHorizontal();
            return next;
        }
        void OnGUI()
        {
            if(title==null)DrawStyles();
            float scale=Mathf.Clamp(Screen.width/820f,.56f,1.4f);
            var saved=GUI.matrix;
            GUI.matrix=Matrix4x4.Scale(new Vector3(scale,scale,1));
            float w=Screen.width/scale, h=Screen.height/scale, inner=Math.Min(w-32,1030);
            RectFill(new Rect(0,0,w,h),new Color(.044f,.086f,.125f));
            GUILayout.BeginArea(new Rect((w-inner)/2,12,inner,h-24));
            GUILayout.Label("BATTLE  LAB     /     戰鬥研究室",title);
            if(error!="")GUILayout.Label(error,accent);
            else
            {
                GUILayout.BeginHorizontal();
                var captions=new[]{"逐幀推演","技能與倍率","受擊與絕學","測試結果","關卡流程"};
                for(int j=0;j<captions.Length;j++)
                {
                    var savedColor=GUI.backgroundColor;
                    if(j==tab)GUI.backgroundColor=Jade;
                    if(Button(captions[j])){tab=j;scroll=Vector2.zero;running=false;session.Pause();}
                    GUI.backgroundColor=savedColor;
                }
                GUILayout.EndHorizontal();
                scroll=GUILayout.BeginScrollView(scroll);
                if(tab<2)
                {
                    GUILayout.Space(8);GUILayout.BeginHorizontal();
                    if(Button("慕楚 6 星"))ChooseHero(4003,6);
                    if(Button("敦敦 3 星"))ChooseHero(1001,3);
                    if(Button("姜玉郎 5 星"))ChooseHero(1012,5);
                    if(Button("秦牧 5 星"))ChooseHero(5012,5);
                    GUILayout.EndHorizontal();
                    int next=Cycle($"俠客 {hero.Name}  /  {hero.Id}    （{heroIndex+1} / {heroIds.Length}）",heroIndex,heroIds.Length);
                    if(next!=heroIndex)ChooseHero(heroIds[next]);
                    GUILayout.BeginHorizontal();
                    next=Cycle($"星等  {hero.Star}",starIndex,stars.Length);
                    if(next!=starIndex){starIndex=next;ChooseStar();}
                    next=Cycle($"局內等級  {hero.Level}",levelIndex,levels.Length);
                    if(next!=levelIndex){levelIndex=next;SetRow();}
                    GUILayout.EndHorizontal();
                    GUILayout.Space(6);
                }
                if(tab==0)Timing();else if(tab==1)Skill();else if(tab==2)Other();else if(tab==3)Checks();else session.Draw(section,line,accent,btn);
                GUILayout.Space(18);
                GUILayout.Label("1.47   /   離線設定與局部分支試算。尚未逐幀比對實機。",line);
                GUILayout.EndScrollView();
            }
            GUILayout.EndArea();GUI.matrix=saved;
        }
        void Timing()
        {
            GUILayout.BeginHorizontal();
            if(Button(fps+" Hz   切換")) {fps=fps==30?15:30;ResetTrial();}
            if(Button(running?"暫停":"連續執行"))running=!running;
            if(Button("前進一幀")){running=false;Advance();}
            if(Button("到下一擊 *"))
            {
                running=false;int current=trial.Fired;
                for(int n=0;n<fps*15 && trial.Fired==current;n++)Advance();
            }
            if(Button("重設")){stunned=blocked=false;ResetTrial();}
            GUILayout.EndHorizontal();
            GUILayout.Label($"第 +{trial.StepId} 幀   /   餘彈 {trial.State.Ammo}   /   {trial.Status}",accent);
            Bar("出手間隔   "+PlayRules.Frames(trial.Interval,fps)+" 幀",trial.Now-trial.State.Last,trial.Interval,Jade);
            if(trial.Branch!=null)
            {
                long need=Charge.Threshold(trial.Branch.Duration,trial.Reduction);
                Bar($"蓄力   {PlayRules.Frames(need,fps,true)} 次回呼    "+(trial.Gauge.Full?"已滿":"累積中"),trial.Gauge.Elapsed,need,Gold);
                GUILayout.Label($"未蓄滿 → {trial.Branch.EarlySkill}      已蓄滿 → {trial.Branch.FullSkill}",line);
            }
            if(trial.Empty)Bar("換彈中",trial.Now-trial.State.Last,trial.Reload,Jade);
            GUILayout.BeginHorizontal();stunned=Toggle(stunned,"暈眩");blocked=Toggle(blocked,"沒有目標");GUILayout.EndHorizontal();
            int a=Slider("攻速加成",speed,200);
            int b=trial.Branch==null ? reduction:Slider("蓄力縮減",reduction,100);
            int c=Slider("換彈縮減",reloadReduction,90);
            if(speed!=a||reduction!=b||reloadReduction!=c){speed=a;reduction=b;reloadReduction=c;ResetTrial();}
            GUILayout.Label("FTimerMgr → ActorEntityMgr → PlayerManager → BulletMgr → 關卡",section);
            foreach(var message in trial.Log)GUILayout.Label(message,line);
            GUILayout.Label("* 最多推進 15 秒。假設上次成功施放後蓄力歸零，每幀先計時，彈匣空時立即開始換彈。調整數值會重設時間。特殊連擊、回程與換彈動畫未納入。",line);
        }
        void Skill()
        {
            if(trial.Branch!=null)
            {
                bool requested=Toggle(full,"預覽已蓄滿分支");
                if(full!=requested){full=requested;Resolve();}
            }
            elemIndex=Cycle($"元素  {elemIndex+1} / {elements.Length}",elemIndex,elements.Length);
            var e=elements[elemIndex];
            GUILayout.Label($"主技能 {hero.Main} → 實際技能 {e.Skill} → 顯示 {e.Display}",section);
            GUILayout.Label(e.Mode,accent);
            if(e.Point!=null)
            {
                GUILayout.Label($"半徑設定 {e.Point[3]}    角度 {e.Point[4]}    延遲 {e.Point[5]} 秒    間隔 {e.Point[6]} 秒",line);
                GUILayout.Label("範圍元素由條件觸發，不能把列數當成命中次數。",line);return;
            }
            var f=e.Fly;
            GUILayout.Label($"命中方式 {f[7]}   /   檢測 {f[6]}   /   發射分組 {f[8]}",line);
            if(f[8]=="DirAuto")GUILayout.Label($"方向數 {f[9]}    角度間隔 {f[10]}°    平行數 {f[11]}",line);
            GUILayout.Label($"初速 {StudyData.Q(f[20])/(double)One:0.###}    半徑 {StudyData.Q(f[19])/(double)One:0.###}    射程 {StudyData.Q(f[22])/(double)One:0.###}",line);
            GUILayout.Label($"延遲移動門檻   +{Flight.FirstEligibleStep(e.LaunchDelay,fps)} 步 / {fps} Hz    從元素建立起算",line);
            if(f[7]=="HitNormal")GUILayout.Label($"普通分支不讀穿透欄的 {f[25]}。",line);
            if(!e.HasBase){GUILayout.Label("IMPACT_NONE 跳過一般算傷。",line);return;}
            pvp=Toggle(pvp,"PVP 參數陣列");
            attack=Slider("假設攻擊",attack,100000,"");
            armor=Slider("假設護甲",armor,100000,"");
            long param=e.Param(pvp);
            if(param==0)GUILayout.Label("Param1 為 0 時，這個分支直接採用攻擊值作為基礎傷害。",line);
            var result=DoCalcWeaponDamage(new Hit{Param1=param,Attack=attack,Armor=armor,Pvp=pvp},()=>One/2);
            GUILayout.Label($"傷害索引 {e.Damage[3]}   /   Param1 ≈ {param/(double)One:0.######}   /   測試傷害 {result.Damage}",accent);
            GUILayout.Label("示範採用固定抽樣 0.5，未套用額外增傷、彈道倍率、Buff 與暴擊。可在 CombatMath.DoCalcWeaponDamage 設中斷點。",line);
        }
        void Other()
        {
            GUILayout.Label("免傷 1104   /   有效受擊計數",section);
            GUILayout.Label($"免傷剩餘 {hp.Charges}   護盾 {hp.Shield}   臨時生命 {hp.Temp}   生命 {hp.HP}",accent);
            GUILayout.BeginHorizontal();
            if(Button("普通命中") && hp.HP>0)hp=PlayRules.Impact(hp,100,false);
            if(Button("來源 4") && hp.HP>0)hp=PlayRules.Impact(hp,100,true);
            if(Button("重置生命"))ResetTarget();
            GUILayout.EndHorizontal();
            GUILayout.Label("每次 100 點示範傷害，假設無其他被動且事件立即生效。",line);
            GUILayout.Space(10);GUILayout.Label("絕學前置條件   /   101770",section);
            var row=data.Arts[art];
            int next=Cycle($"池 {row[0]}  {row[3]}  {row[2]}    權重 {row[4]}    ({art+1}/{data.Arts.Count})",art,data.Arts.Count);
            if(next!=art){art=next;row=data.Arts[art];selected.Clear();learned=false;}
            var groups=row[5].Split(new[]{' '},StringSplitOptions.RemoveEmptyEntries).Select(StudyData.I).ToArray();
            GUILayout.Label(row[6],line);
            foreach(int g in groups)
                if(Toggle(selected.Contains(g),"已學或已選群組 "+g))selected.Add(g);else selected.Remove(g);
            learned=Toggle(learned,"已學過這個綁定編號");
            learnedCount=Slider("已學絕學數",learnedCount,8,"");
            GUILayout.Label(PlayRules.Eligible(groups,learnedCount,learned,selected,new HashSet<int>()) ?
                "通過本層檢查，仍需候選池篩選與抽選。":"未通過本層檢查。",accent);
        }
        void Checks()
        {
            if(Button("執行 C# 測試和資料核對"))
            {
                var log=new List<string>();
                try {BattleChecks.Run(log.Add);log.Add(data.Validate());}
                catch(Exception e){log.Add(e.ToString());Debug.LogException(e);}
                checkResult=string.Join("\n",log);
            }
            GUILayout.Label(checkResult,line);
        }
    }
}
