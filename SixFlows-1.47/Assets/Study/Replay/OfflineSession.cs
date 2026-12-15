using System;
using System.Collections.Generic;
using SixFlows.State;
using SixFlows.Chests;
using SixFlows.Events;
using SixFlows.Sign;
using SixFlows.Home;
using SixFlows.Social;
using SixFlows.Tour;
namespace SixFlows.Replay
{
    // Adapter for this experiment. The key is an arbitrary local label, never an account identifier.
    public sealed class OfflineSession
    {
        public sealed class Snapshot
        {
            public readonly string Label;
            public readonly HashSet<int> Open = new HashSet<int>();
            public readonly MissionBook Missions = new MissionBook();
            public readonly InventoryMirror Bag = new InventoryMirror();
            public readonly DailyChests Chests = new DailyChests();
            public readonly SignSession Sign = new SignSession();
            public readonly TourClient Tour = new TourClient();
            public readonly EventSchedule Events = new EventSchedule();
            public readonly HomeSession Home = new HomeSession();
            public readonly SocialClient Social = new SocialClient();
            public bool DailyRed => Chests.Red(Open.Contains(301),Missions.HasReadyDay);
            public bool SignReady(bool novice,int day,uint now)
                => Sign.CanClaim(novice,day,Open.Contains(novice?632:631),Events.IsOpen(novice?85:83,now));
            public TeamClick TeamAction(int level, int stamina)
                => Social.Team.Click(level,item=>checked((int)Bag.Count((uint)item)),stamina);
            public Snapshot(string label) { Label=label; }
        }
        public Snapshot Current { get; private set; }
        public Snapshot Switch(string label) => Current=new Snapshot(label);
        public void Leave() { Current=null; }
        // Local isolation of delayed fixture events. No assertion about production sequencing.
        public bool Deliver(Snapshot receiver,Action<Snapshot> body)
        {
            if (Current==null || !ReferenceEquals(Current,receiver)) return false;
            body(Current);
            return true;
        }
    }
}
