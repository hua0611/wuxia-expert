using System;
using System.Linq;
namespace SixFlows.Social
{
    public static class StudyChecks
    {
        public static int Run()
        {
            int checks = 0;
            void Check(bool ok,string name) { if (!ok) throw new InvalidOperationException("Social " + name); checks++; }
            var hub = new SocialClient();
            var g = hub.Guild;
            g.ApplyGuild(99,900);
            g.ApplyRole(true,1,new[]{new GuildTask(2001,1,false,0,8)},new[]{2});
            Check(!g.CanClaimTask(2001) && !g.CanClaimBox(1),"low");
            Check(g.TaskPreview(2001)==820111 && g.BoxPreview(1)==820211,"preview");
            g.ApplyRole(false,1,new[]{new GuildTask(2001,2,false,17,2),new GuildTask(2003,200,false)},new[]{3,3});
            Check(g.Find(2001).Value.MaxProgress==8 && g.Find(2001).Value.CompletedAt==17,"delta");
            Check(g.CanClaimTask(2001) && g.CanClaimTask(2003),"qualified");
            g.ApplyGuild(400,0);
            Check(g.CanClaimBox(1) && !g.CanClaimBox(2) && !g.CanClaimBox(3),"claimed");
            g.ApplyRole(false,1,new[]{new GuildTask(2001,2,true)},new[]{1});
            Check(!g.CanClaimTask(2001) && !g.CanClaimBox(1) && g.CanClaimTask(2003),"update");
            g.Update(5,799,Array.Empty<GuildTask>(),Array.Empty<int>());
            Check(g.Find(2003)==null && g.BoxPreview(5)==820255,"replace");
            Check(!g.CanClaimBox(5) && g.CanClaimBox(4) && !g.CanClaimBox(6),"boundary");
            Check(!g.CanShowWar(true) && g.NotifyWar(6,100,130),"war");
            Check(g.CanShowWar(true) && !g.CanShowWar(false),"function");
            Check(!g.NotifyWar(6,101,144) && g.StageEnd==144,"same stage");
            Check(GuildState.StageCandidates(3,0).SequenceEqual(new[]{3,4}),"overlap");
            Check(GuildState.StageCandidates(3,72000).Single()==6,"battle");
            Check(GuildState.StageCandidates(3,79200).Single()==7,"end");
            var t=hub.Team;
            Check(TeamState.IsPassed(0,id=>null) && !TeamState.IsPassed(100403,id=>null),"empty");
            Check(!TeamState.IsPassed(100403,id=>new PassRecord(id,0)),"no clear");
            Check(TeamState.IsPassed(5100701,id=>new PassRecord(5000701,1)),"multiple");
            Check(TeamState.IsPassed(100403,id=>new PassRecord(100404,0)),"higher");
            Check(!TeamState.Unlocked(5000201,id=>new PassRecord(100403,1)),"partial");
            Check(TeamState.Unlocked(5000201,id=>new PassRecord(id,1)),"both");
            Check(!TeamState.Unlocked(8999,id=>new PassRecord(id,1)),"unknown");
            Check(!TeamState.CanUrge(105,100) && TeamState.CanUrge(106,100),"urge");
            Check(t.Click(5000101,id=>6,30)==TeamClick.NotInRoom,"not in room");
            t.Room(2,true,true,false);
            Check(!t.BothReady && t.ReadyReminder,"reminder");
            Check(t.Click(5300101,id=>2,0)==TeamClick.Wait,"wait");
            Check(t.Click(5100701,id=>id==11002?5:0,30)==TeamClick.MissingItem,"items");
            Check(t.Click(5100701,id=>6,29)==TeamClick.MissingStamina,"energy");
            Check(t.Click(5100701,id=>6,30)==TeamClick.Start,"normal");
            t.Room(2,true,true,true);
            Check(t.BothReady && t.Click(5300101,id=>id==11004?2:0,0)==TeamClick.Start,"special");
            t.Room(2,false,false,true);
            Check(t.Click(5300101,id=>0,0)==TeamClick.ToggleReady && !t.MineReady,"request");
            Check(t.Click(5100701,id=>0,0)==TeamClick.Urge,"helper");
            t.Room(1,true,true,false,false);
            Check(t.ReadyReminder && t.Click(5000101,id=>1,10)==TeamClick.ConfirmSolo,"solo");
            var r=hub.Rank;
            var rows=new[]{new RankRow(3,33),new RankRow(2,55)};
            Check(r.Receive(457,true,true,rows,null) && r.Count(457)==2,"receive guild");
            Check(!r.Receive(457,false,true,rows,null),"wrong mode");
            Check(!r.Receive(457,true,false,Array.Empty<RankRow>(),null) && r.Count(457)==2,"error");
            Check(r.Receive(457,true,true,Array.Empty<RankRow>(),null,true) && r.Count(457)==0,"guild shared");
            Check(r.Receive(201,false,true,rows,rows[0]) && r.Page(201)[0].Place==3,"unchanged order");
            Check(r.Count(201,true)==0 && r.Self(201).Score==33,"local");
            Check(r.Receive(201,false,true,new[]{rows[1]},rows[1],true) && r.Count(201)==2 && r.Count(201,true)==1 && r.Self(201).Place==2,"cross");
            Check(r.Receive(458,false,true,rows,rows[0]) && r.Count(458,true)==2,"forced local");
            Check(r.Receive(240,false,true,rows,null) && r.Count(240)==0,"forced cross");
            var many=Enumerable.Range(1,53).Select(n=>new RankRow(n,54-n)).ToArray();
            Check(r.Receive(240,false,true,many,null,true) && r.Count(240)==50 && r.Page(240)[49].Place==50,"max");
            r.Clear();
            Check(r.Count(201)==0 && r.Self(201)==null,"logout");
            return checks;
        }
    }
}
