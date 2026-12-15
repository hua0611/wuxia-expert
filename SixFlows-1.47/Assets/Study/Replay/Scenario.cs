using System;
using System.Collections.Generic;
using SixFlows.State;
using SixFlows.Events;
using SixFlows.Sign;
using SixFlows.Chests;
using SixFlows.Home;
using SixFlows.Social;
using SixFlows.Tour;
using Gift=SixFlows.Sign.Prize;
using Drop=SixFlows.Chests.Prize;

namespace SixFlows.Replay
{
    // All times, personal state, active configurations and replies below are synthetic.
    public sealed class Scenario
    {
        readonly OfflineSession session = new OfflineSession();
        readonly TourCatalog catalog;
        public readonly List<string> Log = new List<string>();
        public int Passed { get; private set; }
        public int Step { get; private set; }
        public const int Length=11;
        public OfflineSession.Snapshot Player => session.Current;
        public Scenario(TourCatalog data) { catalog=data; }
        void Test(bool condition)
        {
            if (!condition) throw new InvalidOperationException($"Step {Step}, check {Passed+1}");
            Passed++;
        }
        static Gift[][] Seven(int first)
        {
            var a=new Gift[7][];
            for(int i=0;i<7;i++) a[i]=new[]{new Gift(1,first+i,1)};
            return a;
        }
        public bool Advance()
        {
            if (Step>=Length) return false;
            Step++;
            var p=Player;
            string line;
            switch(Step)
            {
                case 1:
                    p=session.Switch("A");
                    Test(!p.Bag.HasBag && !p.Tour.HasCounters && !p.SignReady(false,1,100));
                    Test(p.Sign.Cell(true,1)==CellState.Unknown && p.Chests.Count==0);
                    p.Open.UnionWith(new[]{301,334,631,632,936});
                    p.Missions.NotifyDaily(1,new Day(2001,0,2,0));
                    p.Missions.NotifyWeekly(0,new[]{new Week(3004,0)});
                    p.Tour.Notify(0,0);
                    Test(Rules.Behavior(2001,false)!=Rules.Behavior(3004,true));
                    line="Session A opened. Daily 2001 and weekly 3004 have independent progress.";break;
                case 2:
                    var level=catalog[100201];
                    Test(catalog.Count==657 && level.Cost==15 && level.SlotCount==4);
                    Test(level.GetSlot(1).Item==32001 && level.GetSlot(2).Item==32001 && level.GetSlot(1).Time!=level.GetSlot(2).Time);
                    Test(p.Open.Contains(334) && !p.Tour.CanQuick(14,level.Cost,0) && p.Tour.CanQuick(15,level.Cost,0));
                    Test(!p.Tour.OnQuickResult(7,new[]{32001},new[]{2}));
                    Test(p.Tour.OnQuickResult(0,new[]{32001},new[]{1}));
                    Test(Presentation.Resolve(11880,false,0)==Feedback.RewardsAndExperience);
                    Test(p.Tour.Displayed(32001)==1 && !p.Bag.HasBag && p.Tour.Remaining(0)==3);
                    Test(p.Missions.FindDay(2001).Value.Progress==0 && p.Missions.FindWeek(3004).Value.Progress==0);
                    line="Tour 100201 costs 15. The reply displays an item. Bag and counters wait for separate updates.";break;
                case 3:
                    p.Tour.Notify(1,0);
                    var bagRow=new StackValue(11,32001,1);
                    p.Bag.NotifyBag(bagRow); p.Bag.NotifyBag(bagRow);
                    Test(p.Bag.Count(32001)==1 && p.Tour.Remaining(0)==2);
                    p.Missions.NotifyDaily(0,new Day(2001,2,2,0));
                    Test(!p.DailyRed);
                    p.Missions.NotifyDaily(0,new Day(2001,2,2,123));
                    Test(p.DailyRed && p.Chests.Points==0);
                    p.Missions.NotifyWeekly(0,new[]{new Week(3004,1)});
                    Test(p.Missions.FindWeek(3004).Value.Progress==1);
                    line="A daily progress of 2/2 raises no reminder until CompleteTime arrives. Weekly progress is 1/20.";break;
                case 4:
                    p.Missions.NotifyDaily(0,new Day(2001,2,2,123,1));
                    Test(!p.DailyRed && p.Chests.Points==0);
                    var preview=new Drop(900001,1);
                    p.Chests.Apply(40,new Chest(40,false,preview),new Chest(100,false));
                    Test(p.DailyRed && p.Chests.Click(0)==ChestAction.Request && p.Chests.Click(1)==ChestAction.Preview);
                    Test(p.Chests.Reply(true,5,preview).Count==0);
                    var response=p.Chests.Reply(true,0,new Drop(900002,2));
                    Test(Presentation.Resolve(8841,false,0)==Feedback.RewardsAndExperience && Presentation.Resolve(8843,false,0)==Feedback.Rewards);
                    Test(response[0].Id==900002 && p.DailyRed && p.Bag.Count(900002)==0);
                    p.Chests.Apply(40,new Chest(40,true,preview),new Chest(100,false));
                    var value=new StackValue(22,response[0].Id,response[0].Count);
                    p.Bag.NotifyBag(value); p.Bag.NotifyBag(value);
                    Test(p.Bag.Count(900002)==2 && !p.DailyRed);
                    line="Synthetic chest 40. Preview, result, claimed flag and bag are separate. Repeated snapshots leave two items.";break;
                case 5:
                    p.Sign.Configure(false,Seven(900100)); p.Sign.Configure(true,Seven(900200));
                    p.Sign.NormalState(2,1,false);p.Sign.NoviceState(0,Array.Empty<int>());
                    Test(!p.SignReady(false,1,100));
                    p.Events.Replace(new[]{new Activity(1,83,100,200,0),new Activity(2,85,100,200,0),
                        new Activity(311001,311,100,200,10)},Array.Empty<int>());
                    Test(p.SignReady(false,1,100) && p.SignReady(true,1,100));
                    Test(!p.SignReady(true,2,100) && p.Sign.Preview(true,1)[0].Id!=p.Sign.Preview(false,1)[0].Id);
                    Test(p.Sign.Reply(false,1,p.Sign.Preview(false,1)).Length==0);
                    Test(p.Sign.Reply(false,0,p.Sign.Preview(false,1)).Length==1 && p.SignReady(false,1,100));
                    Test(Presentation.Resolve(10673,false,0)==Feedback.Rewards && Presentation.Resolve(10675,false,0)==Feedback.Rewards);
                    p.Sign.NormalState(2,1,true);
                    Test(!p.SignReady(false,1,100) && p.SignReady(true,1,100));
                    p.Sign.NoviceState(1,new[]{1});
                    Test(p.SignReady(true,2,150) && !p.SignReady(true,1,150));
                    line="Two seven-day lists load independently. A normal claim does not advance the newcomer list.";break;
                case 6:
                    Test(!p.Events.IsOpen(311,99) && p.Events.TreasureClickable(p.Open.Contains(936),200));
                    Test(!p.Events.IsOpen(311,201) && p.Events.IsOpen(311,210,true) && !p.Events.IsOpen(311,211,true));
                    p.Events.SetPaused(new[]{85,311});
                    Test(!p.SignReady(true,2,150) && !p.Events.IsOpen(311,150));
                    p.Events.SetPaused(Array.Empty<int>());
                    Test(p.SignReady(true,2,150) && Treasure.CostAt(10)==5);
                    line="Event 311 uses a synthetic window [100,200] plus delay 10. Pause hides the newcomer entry.";break;
                case 7:
                    p.Home.SyncPlot(1,1,3,120);
                    Test(p.Home.SecondsLeft(1,121)==0 && p.Home.ReadyPlots().Length==0);
                    p.Home.SyncPlot(1,1,4,120);
                    Test(p.Home.ReadyPlots().Length==1);
                    p.Home.SyncGround(102,true); p.Home.SyncBait(101,2);
                    Test(!p.Home.CanCast(102,101,false,true) && p.Home.CanCast(102,101,true,true));
                    var fish=new FishingTasks(101,1001);
                    fish.Sync(110001,1,1);fish.Sync(110002,10,10);fish.Sync(110003,5,5);fish.Sync(110004,1,1);
                    Test(fish.Finished && !fish.Received && fish.BoxId==42505 && fish.BoxCount==5 && p.Bag.Count(42505)==0);
                    line="Harvest waits for state 4. The fishing group previews 5 baskets. Completion alone does not grant them.";break;
                case 8:
                    var hub=p.Social;
                    hub.Guild.Update(1,100,new[]{new GuildTask(2001,2,false)},Array.Empty<int>());
                    Test(hub.Guild.CanClaimTask(2001) && hub.Guild.CanClaimBox(1) && !p.DailyRed);
                    hub.Team.Room(2,true,true,false);
                    Test(!hub.Team.BothReady);
                    hub.Team.Room(2,true,true,true);
                    Test(hub.Team.BothReady && p.TeamAction(5100701,30)==TeamClick.MissingItem);
                    p.Bag.NotifyBag(new StackValue(44,11002,6));
                    Test(p.TeamAction(5100701,29)==TeamClick.MissingStamina && p.TeamAction(5100701,30)==TeamClick.Start);
                    Test(!hub.Rank.Receive(457,false,true,new[]{new RankRow(1,99)},null));
                    Test(hub.Rank.Receive(457,true,true,new[]{new RankRow(1,99)},null) && hub.Rank.Count(457)==1);
                    line="Guild 2001 is separate. Team 5100701 checks 6 items and 30 stamina. Board 457 accepts guild data.";break;
                case 9:
                    p.Missions.NotifyDaily(1,new Day(2001,0,2,0));p.Chests.Apply(0);
                    Test(p.Missions.FindWeek(3004).Value.Progress==1 && !p.DailyRed);
                    p.Missions.NotifyWeekly(30,new[]{new Week(3004,1)});
                    Test(p.Missions.WeeklyRed(true,8)==true && Rules.WeekGroup(8,30)==34011);
                    p.Missions.NotifyWeekly(30,new[]{new Week(3004,1)},30);
                    Test(Presentation.Resolve(8863,false,0)==Feedback.RewardsAndExperience && Presentation.Resolve(8861,false,0)==Feedback.Rewards);
                    Test(p.Missions.WeeklyRed(true,8)==false);
                    p.Missions.NotifyWeekly(0,Array.Empty<Week>());
                    Test(!p.Missions.FindWeek(3004).HasValue);
                    line="Replacement day data keeps weekly progress. Level 8 weekly threshold 30 uses 34011. Empty week clears tasks.";break;
                case 10:
                    session.Leave();
                    Test(!session.Deliver(p,s=>s.Bag.NotifyWallet(1,90)));
                    var second=session.Switch("B");
                    Test(!session.Deliver(p,s=>s.Missions.NotifyDaily(1,new Day(2001,2,2,1))));
                    Test(!second.Bag.HasBag && second.Missions.Daily.Count==0 && !second.Tour.HasCounters);
                    Test(!second.Home.IsOpen(102) && second.Social.Rank.Count(457)==0 && !second.Social.Team.BothReady);
                    Test(second.Sign.Cell(true,1)==CellState.Unknown && !second.Events.IsOpen(311,100));
                    line="The local harness switches to B. Delayed events addressed to A cannot change B.";break;
                default:
                    var again=session.Switch("A");
                    Test(!again.Bag.HasBag && !again.DailyRed);
                    Test(session.Deliver(again,s=>s.Bag.NotifyBag(new StackValue(22,900002,2))));
                    Test(again.Bag.Count(900002)==2 && again.Missions.Daily.Count==0);
                    line="A new session needs fresh notifications. Replayed inventory restores the supplied count only.";break;
            }
            Log.Add(Step.ToString("00")+"  "+line);
            return true;
        }
    }
}
