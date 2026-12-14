using System;
using System.Linq;
using System.IO;
using BattleStudy;

internal static class Program
{
    private static void Main(string[] args)
    {
        var root = new DirectoryInfo(AppContext.BaseDirectory);
        while(root!=null && !Directory.Exists(Path.Combine(root.FullName,"Assets","BattleLab")))root=root.Parent;
        if(root==null)throw new DirectoryNotFoundException("Unity/Assets/BattleLab");
        if(args.Length!=0)
        {
            if(args.Length!=3 || args[0]!="--encounter")throw new ArgumentException("--encounter LevelID WaveID");
            EncounterChecks.Run(root.Parent.FullName,int.Parse(args[1]),int.Parse(args[2]),Console.WriteLine);
            return;
        }
        BattleChecks.Run(Console.WriteLine);
        var data=new StudyData(name=>File.ReadAllText(Path.Combine(root.FullName,"Assets","BattleLab","Resources","Study",name+".csv")));
        Console.WriteLine(data.Validate());
        var row=data.Heroes[4003].First(r=>r.Star==6 && r.Level==1);
        foreach(var (speed,cut,wait,skill) in new[]{(0,40,39,403111),(0,41,39,403211),(30,54,30,403111),(30,55,30,403211)})
        {
            var trial=new Trial(data,row,30,speed,cut,0);
            for(int i=1;i<wait;i++)trial.Step();
            if(trial.Fired!=0)throw new Exception("Early release");
            trial.Step();
            if(trial.Fired!=1 || trial.ActualSkill!=skill)throw new Exception("Wrong branch");
            Console.WriteLine(trial.Log[0]);
        }
        var blocked=new Trial(data,row,30,0,0,0) {NoTarget=true};
        for(int i=0;i<66;i++)blocked.Step();
        if(blocked.Gauge.Full || blocked.Fired>0)throw new Exception("Blocked");
        blocked.NoTarget=false;
        blocked.Step();
        if(blocked.ActualSkill!=403211)throw new Exception("Deferred release");
        Console.WriteLine("Trial integration passed.");
        var archive=new BattleStudy.EditorTools.StageArchive(Path.Combine(root.Parent.FullName,"data","1.47"));
        Console.WriteLine(archive.Verify());
        if(archive.Find("",false).Sum(hit=>hit.waves.Count)!=105177
           || !archive.Find("1104",false).Any(hit=>hit.waves.Any(w=>w.Monster==136322))
           || archive.Find("",true).Any(hit=>hit.waves.Any(w=>!archive.Monsters[w.Monster].BossCandidate)))
            throw new Exception("Stage search mismatch");
        Console.WriteLine("Stage search passed.");
        string repoRoot=root.Parent.FullName;
        ClientLoopChecks.Run(repoRoot,Console.WriteLine);
        AgentChecks.Run(repoRoot,Console.WriteLine);
        EffectChecks.Run(repoRoot,Console.WriteLine);
        LedgerChecks.Run(repoRoot,Console.WriteLine);
        EncounterChecks.Run(repoRoot,103603,3,Console.WriteLine);
    }
}
