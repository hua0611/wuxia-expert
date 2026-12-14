// 新寫的離線驗收。時間同步、回覆、操作事件及未公開的獎勵以測試輸入代替。
// 讀取實際任務、週寶箱和紅點表，透過重開 JSON 快照測試單機流程。
using System;
using System.Collections.Generic;
using System.Linq;
using System.IO;
using System.Text.Json;
using System.Threading.Tasks;
using Activity147;

static class Replay
{
    // 測試用單一角色。進度依外部快照覆寫。週期鍵只用來隔離過期資料。
    public sealed class Save
    {
        public string Day {get;set;} = "";
        public string Week {get;set;} = "";
        public Dictionary<int,int> Progress {get;set;} = new();
        public Dictionary<int,long> Bag {get;set;} = new();
        public HashSet<string> Receipts {get;set;} = new();
        public void Sync(long seconds, int offset, IReadOnlyDictionary<int,int> tracks)
        {
            var keys = MissionClock.PeriodKeys(seconds,offset);
            foreach (int id in Progress.Keys.ToArray())
                if (tracks[id] == 0 ? Day != keys.Day : Week != keys.Week) Progress.Remove(id);
            Day = keys.Day;
            Week = keys.Week;
        }
    }

    // 收據鍵是業務事件（同一週、同一門檻等），重試時沿用。
    // 只解決同一程序的離線競爭。沒有推斷正式服務端的交易方式。
    sealed class LocalStore
    {
        readonly string file;
        static readonly object gate = new object();
        public LocalStore(string fileName) { file = fileName; }
        public Save Read()
        {
            lock (gate) return File.Exists(file) ?
                JsonSerializer.Deserialize<Save>(File.ReadAllText(file)) ?? throw new InvalidDataException() : new Save();
        }
        public bool Change(Func<Save,bool> change)
        {
            lock (gate)
            {
                var data = Read();
                if (!change(data)) return false;
                string temp = file + ".tmp";
                try
                {
                    File.WriteAllText(temp, JsonSerializer.Serialize(data));
                    File.Move(temp, file, true);
                }
                finally { if (File.Exists(temp)) File.Delete(temp); }
                return true;
            }
        }
        public bool ApplyConfirmed(string key, bool success, Func<Save,bool> eligible, params (int Id,int Count)[] items)
            => Change(s => {
                if (!success || !eligible(s) || items.Length==0 || !s.Receipts.Add(key)) return false;
                foreach (var item in items)
                {
                    if (item.Count<=0 || item.Id<=0) throw new InvalidDataException("invalid confirmed item");
                    s.Bag[item.Id] = checked(s.Bag.GetValueOrDefault(item.Id) + item.Count);
                }
                return true;
            });
    }

    static IEnumerable<Dictionary<string,string>> Rows(string root,string path)
    {
        var lines = File.ReadAllLines(Path.Combine(root,path));
        var header=lines[0].Split('\t');
        foreach (var line in lines.Skip(1))
        {
            var fields=line.Split('\t');
            if (fields.Length!=header.Length) throw new InvalidDataException(path);
            yield return header.Zip(fields).ToDictionary(p=>p.First,p=>p.Second);
        }
    }

    public static void Run(string root, Action<string> log)
    {
        var dir = Directory.CreateTempSubdirectory("study-147-");
        try { RunIn(root, Path.Combine(dir.FullName,"sample.json"), log); }
        finally { dir.Delete(true); }
    }

    static void RunIn(string root,string file,Action<string> log)
    {
        int n=0;
        void Check(bool ok,string message)
        {
            if (!ok) throw new InvalidOperationException(message);
            n++;
        }
        var tasks=Rows(root,"Missions/missions.tsv").ToDictionary(r=>int.Parse(r["MissionID"]));
        var periods=tasks.ToDictionary(t=>t.Key,t=>int.Parse(t.Value["MissionType"]));
        var weekly=Rows(root,"Missions/weekly.tsv").ToList();
        var loot=Rows(root,"Missions/rewards.tsv").ToLookup(r=>r["BootyID"]);
        var funcs=Rows(root,"Home/functions.tsv").Where(r=>r["Variant"]=="gat").ToDictionary(r=>int.Parse(r["FuncID"]));
        var red=Rows(root,"Home/red.tsv").Where(r=>r["ParentID"]=="40").Select(r=>r["ChildID"]).ToHashSet();
        Check(red.Contains("41") && red.Contains("45") && funcs[301]["OpenLevel"]=="5","task entry");
        Check(periods.Count(x=>x.Value==0)==10 && periods.Count(x=>x.Value==1)==10,"source");
        Check(tasks[2001]["MissionDesc"]=="快速遊歷2次" && tasks[3004]["Behavior.ID"]=="58","descriptions");
        string[] key={"Behavior.ID","Behavior.Type","Behavior.Param.0","Behavior.Param.1","Behavior.Param.2"};
        // 同一行為可能同時出現在兩個週期。此處只查表，不推斷一次操作能觸發幾種任務。
        int Match(int period, params int[] v) => tasks.Single(r=>periods[r.Key]==period && key.Select(k=>int.Parse(r.Value[k])).SequenceEqual(v)).Key;
        Check(Match(0,23,2,1,0,0)==2003 && Match(0,23,2,3,0,0)==2004,"parameter isolation");

        Check(Match(0,97,0,0,0,0)==2005 && Match(1,97,0,0,0,0)==3002,"period 97");
        Check(Match(0,76,0,0,0,0)==2009 && Match(1,76,0,0,0,0)==3007,"period 76");
        Check(Match(0,46,0,0,0,0)==2007 && Match(1,46,0,0,0,0)==3008,"period 46");
        Check(tasks.All(t=>Match(periods[t.Key],key.Select(k=>int.Parse(t.Value[k])).ToArray())==t.Key),"all mappings");
        HomeReminders NewHome() => new HomeReminders(Rows(root,"Home/red.tsv")
            .Select(r=>(int.Parse(r["ParentID"]),int.Parse(r["ChildID"]))));
        var home=NewHome();
        Check(home.ClickTasks()==null,"no open function");
        home.LoadOpenFunctions(new[]{301});
        Check(home.ClickTasks()==0,"open daily tab");

        var store=new LocalStore(file);
        // 這是自選的非整小時測試偏移，旨在暴露誤用系統時區的問題。
        const int offset=19800;
        static long At(int day,int hour,int min,int sec) =>
            new DateTimeOffset(2026,12,day,hour,min,sec, TimeSpan.FromSeconds(offset)).ToUnixTimeSeconds();
        void Sync(long stamp) => store.Change(s=> { s.Sync(stamp,offset,periods); return true; });
        Sync(At(19,12,0,0));
        // 由測試指定已獲認列的週期、行為和參數。示範逐次累加及封頂。
        // 正式客戶端只會收到進度快照，無法由此還原服務端對操作的認列規則。
        void SimulateCredit(int period, params int[] values)
        {
            int id=Match(period,values);
            int max=int.Parse(tasks[id]["MaxProgress"]);
            store.Change(s=>{
                s.Progress[id]=Math.Min(max,s.Progress.GetValueOrDefault(id)+1);
                return true;
            });
        }
        store.Change(s=>{ s.Progress[Match(1,58,2,0,0,0)]=12; return true; });
        SimulateCredit(0,29,2,0,0,0);
        var afterOne=store.Read();
        Check(afterOne.Progress.Count==2 && afterOne.Progress[2001]==1 && afterOne.Progress[3004]==12,"one daily event");
        SimulateCredit(0,29,2,0,0,0);
        Check(store.Read().Progress[2001]==2,"daily goal");
        SimulateCredit(0,29,2,0,0,0);
        Check(store.Read().Progress[2001]==2,"sample cap");
        store=new LocalStore(file);
        var snapshot=store.Read();
        Check(snapshot.Progress.Count==2 && snapshot.Progress[2001]==2 && snapshot.Progress[3004]==12,"reload progress");
        var view=new MissionView();
        var mission=new MissionView.Day(2001,snapshot.Progress[2001],int.Parse(tasks[2001]["MaxProgress"]),0,0);
        view.UpdateMissionData(1,new[]{mission});
        Check(!view.CheckDailyMissionRedPoint(true),"no notification");
        view.UpdateMissionData(0,new[]{mission with {CompleteTime=123}});
        Check(!view.CheckDailyMissionRedPoint(false) && view.CheckDailyMissionRedPoint(true),"gate 301");
        var points=loot[tasks[2001]["RewardID"]].Single();
        Check(points["ItemCnt"]==tasks[2001]["ActiveDegree"] && points["ItemID"]=="99006","one value");
        string taskKey=snapshot.Day+"/task/2001";
        bool CollectTask()=>store.ApplyConfirmed(taskKey,true,s=>s.Day==snapshot.Day &&
            view.NormalDailyClick()==MissionView.Click.DailyAll,(int.Parse(points["ItemID"]),int.Parse(points["ItemCnt"])));
        Check(CollectTask() && !CollectTask() && store.Read().Bag[99006]==40,"one active grant");
        view.UpdateMissionData(0,new[]{mission with {CompleteTime=123,HaveDrawn=1}});
        Check(!view.CheckDailyMissionRedPoint(true),"claimed task");
        log("2001  進度 2/2 → 收到 CompleteTime → 紅點亮 → 收到已領 → 紅點熄。3004 仍為 12/20。");

        // 每日門檻 37 和道具 900001 僅為合成通知，特意不採用週寶箱門檻。
        var box=new MissionView.Box(37,0);
        view.UpdateMissionActiveData(36,new MissionView.Box?[]{box});
        Check(view.DailyBoxClick(0)==MissionView.Click.Preview,"daily preview");
        string keyDay=snapshot.Day+"/box/37";
        bool ClaimDay(bool success=true) => store.ApplyConfirmed(keyDay, success,
            s=> s.Day==snapshot.Day && view.DailyBoxClick(0)==MissionView.Click.DailyBox,(900001,3));
        Check(!ClaimDay(),"too early");
        view.UpdateMissionActiveData(40,new MissionView.Box?[]{box});
        Check(view.CheckDailyMissionRedPoint(true) && !ClaimDay(false),"wait success");
        int winners=0;
        Parallel.For(0,8,_=> { if(ClaimDay()) System.Threading.Interlocked.Increment(ref winners); });
        Check(winners==1,"duplicate");
        store=new LocalStore(file);
        Check(!ClaimDay() && store.Read().Bag[900001]==3,"replay after reopen");
        view.UpdateMissionActiveData(40,new MissionView.Box?[]{box with {HaveDrawn=1}});
        Check(!view.CheckDailyMissionRedPoint(true),"box red");
        try { store.ApplyConfirmed("bad",true,_=>true,(900001,3),(900002,-1)); throw new Exception("rejected invalid grant"); }
        catch(InvalidDataException) { Check(store.Read().Bag[900001]==3 && !store.Read().Receipts.Contains("bad"),"rollback"); }
        log("每日合成寶箱  8 次並發及重新讀檔後的重試合計只入帳 1 次。無效項目整筆回滾。");

        // 週寶箱讀取已提取數值。用第一個檔位的獎勵模擬一份已確認的回覆。
        var group=weekly.Where(r=>int.Parse(r["MinLevel"])<=8 && int.Parse(r["MaxLevel"])>=8).ToArray();
        var thresholds=group.Select(r=>uint.Parse(r["ActiveDegree"])).ToArray();
        var row=group.Single(r=>r["ActiveDegree"]=="30");
        var items=loot[row["BootyID"]].Select(r=>(int.Parse(r["ItemID"]),int.Parse(r["ItemCnt"]))).ToArray();
        var target=tasks.Where(t=>periods[t.Key]==1).ToDictionary(t=>(uint)t.Key,t=>uint.Parse(t.Value["MaxProgress"]));
        view.UpdateWeeklyMissionData(30,new[]{new MissionView.Week(3004,12,0)},Array.Empty<int>());
        Check(view.CheckWeeklyMissionRedPoint(true,target,thresholds)==true,"week red");
        home.RefreshTasks(view,target,thresholds);
        Check(home.Lit(40) && home.Lit(45) && !home.Lit(41),"home week");
        bool ClaimWeek() => store.ApplyConfirmed(snapshot.Week+"/week/30",true,
            s=>s.Week==snapshot.Week && view.WeeklyBoxClick(30)==MissionView.Click.WeeklyBox,items);
        Check(ClaimWeek() && !ClaimWeek(),"week claim");
        var bag=store.Read().Bag;
        Check(bag[99003]==50 && bag[32111]==30 && bag.Count==4,"tier 1");
        view.UpdateWeeklyMissionData(30,new[]{new MissionView.Week(3004,12,0)},new[]{30});
        Check(view.CheckWeeklyMissionRedPoint(true,target,thresholds)==false,"weekly claimed");
        log("等級 8，週活躍 30  →  34011。模擬確認後金綠玉 50、隨機優秀豪俠碎片 30。");

        // 重建所有畫面，以持久化收據合成新通知。這個合成過程屬於測試，不代表伺服器實作。
        MissionView Reopen(Save saved)
        {
            var page=new MissionView();
            page.UpdateMissionData(1,new[]{mission with {Progress=saved.Progress[2001],CompleteTime=123,
                HaveDrawn=(byte)(saved.Receipts.Contains(taskKey)?1:0)}});
            page.UpdateMissionActiveData((uint)saved.Bag[99006],new MissionView.Box?[]{box with {
                HaveDrawn=(byte)(saved.Receipts.Contains(keyDay)?1:0)}});
            page.UpdateWeeklyMissionData(30,new[]{new MissionView.Week(3004,saved.Progress[3004],0)},
                saved.Receipts.Contains(saved.Week+"/week/30") ? new[]{30} : Array.Empty<int>());
            return page;
        }
        store=new LocalStore(file);
        home=NewHome();
        view=Reopen(store.Read());
        home.LoadOpenFunctions(new[]{301});
        home.RefreshTasks(view,target,thresholds);
        Check(!home.Lit(40) && !home.Lit(41) && !home.Lit(45),"reopen claimed");
        home.Set(42,true);
        Check(home.Lit(40) && !home.Lit(41) && !home.Lit(45),"other child");
        home.Set(42,false);
        var pending=store.Read();
        pending.Receipts.Remove(taskKey);
        home.RefreshTasks(Reopen(pending),target,thresholds);
        Check(home.Lit(41) && home.Lit(40),"pending daily");
        home.RefreshTasks(view,target,thresholds);
        Check(!home.Lit(40),"back to city");
        log("重建首頁  日任 41、週任 45、其他子節點 42 各自更新。已領狀態重讀後任務提醒 40 熄滅。");

        // 新手漏領與一般七日不同，天數與輪次由外部通知決定。
        Check(SignInRules.Novice(2,2,new[]{1,3}).CanReceive && !SignInRules.Seven(2,3,true).CanReceive,"missed");
        bool Sign(int round,int day,int current,bool today) => store.ApplyConfirmed($"sign/round/{round}/{day}",true,
            s=>SignInRules.Seven(day,current,today).CanReceive,(900003,1));
        Check(!Sign(1,4,3,false) && Sign(1,3,3,false) && !Sign(1,3,3,false),"sign retry");
        Sync(At(20,4,59,59));
        Check(store.Read().Progress.Count==2,"before reset");
        Sync(At(20,5,0,0));
        store=new LocalStore(file);
        Check(!ClaimDay(),"previous period");
        var next=store.Read();
        Check(!next.Progress.ContainsKey(2001) && next.Progress[3004]==12 && next.Week==snapshot.Week,"day isolation");
        Check(Sign(1,4,4,false) && !Sign(1,4,4,true),"next notified day");
        Sync(At(21,4,59,59));
        Check(store.Read().Progress.ContainsKey(3004),"week edge");
        Sync(At(21,5,0,0));
        Check(store.Read().Progress.Count==0 && store.Read().Week!=snapshot.Week,"week reset");
        Check(!ClaimWeek(),"previous week");
        Check(Sign(2,1,1,false) && store.Read().Bag[900003]==3,"round from external input");
        log("合成同步  週日 05:00 日進度過期，週進度保留。週一 05:00 週進度過期。七日簽到依新通知換輪。");

        // 假設一般七日簽到已載入且當日尚未簽到，核對功能和活動開關對紅點的影響。
        int now=99;
        var test=new Window{ActivityID=101, ActivityType=83, OpenTime=100, EndTime=200, DelayTime=20};
        var windows=new ActivityWindows(new[]{test},Array.Empty<int>(),()=>now);
        bool Entry()
        {
            home.RefreshSign(windows,7,1,false,0,Array.Empty<int>());
            return home.Lit(29) && home.Lit(152);
        }
        home.LoadOpenFunctions(new[]{631,632});
        Check(!Entry(),"before activity");
        now=100; Check(Entry(),"first second");
        home.LoadOpenFunctions(new[]{632});
        Check(!Entry(),"631 closed");
        home.LoadOpenFunctions(new[]{631,632});
        var newSign=new Window{ActivityID=102,ActivityType=85,OpenTime=100,EndTime=200};
        home.RefreshSign(new ActivityWindows(new[]{test,newSign},new[]{83},()=>now),7,1,false,0,Array.Empty<int>());
        Check(!home.Lit(29) && !home.Lit(152) && home.Lit(30),"temporarily closed vs novice");
        now=200; Check(Entry(),"last second");
        now=201; Check(!Entry() && windows.IsActivtyOpen(83,true),"grace");
        now=221; Check(!Entry() && !windows.IsActivtyOpen(83,true),"after delay");
        log($"跨模組離線驗收通過 {n} 項。這是測試程式的單機存檔和合成資料，未連線。");
    }
}
