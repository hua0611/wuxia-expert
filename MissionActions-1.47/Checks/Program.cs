using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;
using Actions147;

class Program
{
    static IEnumerable<Dictionary<string,string>> Table(string file)
    {
        var lines=File.ReadAllLines(Path.Combine(AppContext.BaseDirectory,"Routes",file+".tsv"));
        var header=lines.First().Split('\t');
        foreach(var line in lines.Skip(1))
        {
            var cols=line.Split('\t');
            if (cols.Length!=header.Length) throw new InvalidDataException(file);
            yield return header.Zip(cols).ToDictionary(p=>p.First,p=>p.Second);
        }
    }

    static int CheckRoutes()
    {
        var routes=Table("missions").ToDictionary(t=>int.Parse(t["MissionID"]));
        var callbacks=Table("handlers").ToDictionary(t=>int.Parse(t["Key"]),t=>int.Parse(t["HandlerID"]));
        int n=0;
        void Check(bool ok)
        {
            if(!ok) throw new InvalidOperationException($"route {n+1}");
            n++;
        }
        // M11999、M11996 只判斷途徑是否可派發。這裡不會呼叫遊戲處理器。
        int? Route(int id, params int[] open)
        {
            var row=routes[id];
            int f=int.Parse(row["WayFunc"]);
            if(f!=0 && !open.Contains(f)) return null;
            return callbacks[int.Parse(row["Key"])];
        }
        Check(routes.Count==11 && callbacks.Count==8);
        Check(Route(2001,334)==12012 && Route(3004,334)==12012);
        Check(Route(2002)==null && Route(2002,701)==12029);
        Check(Route(2005)==12038 && Route(3002)==12038);
        Check(Route(2006)==12031);
        Check(Route(2007)==null && Route(2007,304)==12011 && Route(3008,304)==12011);
        Check(Route(2011,9)==12044);
        Check(Route(3001,9)==12020 && Route(3001,6)==null);
        Check(Route(3010)==12032 && routes[3010]["Arg1"]=="1");
        Check(GiftDisplay.GiftTab(int.Parse(routes[3010]["Arg1"]),new HashSet<int>{357},new HashSet<int>{8})==1);
        Check(routes[2001]["BehaviorID"]!=routes[3004]["BehaviorID"]);
        Check(routes[2007]["BehaviorID"]==routes[3008]["BehaviorID"] && routes[2007]["MissionType"]!=routes[3008]["MissionType"]);
        Check(routes[3001]["P1"]=="2" && routes[3001]["Arg1"]=="0");
        return n;
    }

    static void Main()
    {
        Console.OutputEncoding=Encoding.UTF8;
        int total=0;
        foreach(var (title,run) in new (string,Func<int>)[]{
            ("11 筆任務跳轉",CheckRoutes),("快速遊歷及體力",TravelChecks.Run),
            ("聊天與友情值",SocialChecks.Run),("四時演武",ArenaChecks.Run),
            ("秘笈研習與尋經",BooksChecks.Run),("禮包與首購顯示",CheckoutChecks.Run),
            ("活躍度與簽到顯示",RewardsChecks.Run),("限時活動",TimedChecks.Run)})
        {
            int count=run();
            if(count<=0) throw new InvalidOperationException(title);
            Console.WriteLine($"{title}　{count} 項通過");
            total+=count;
        }
        Console.WriteLine($"共通過 {total} 項離線檢查。沒有登入、聊天、付款或實際發獎。");
    }
}
