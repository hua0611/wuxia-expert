using System;

namespace SixFlows.Sign
{
    public static class StudyChecks
    {
        public static int Run()
        {
            int n = 0;
            void Test(bool ok)
            {
                n++;
                if (!ok) throw new InvalidOperationException("Sign check " + n);
            }
            var s = new SignSession();
            Test(s.Cell(true, 1) == CellState.Unknown);
            Test(!s.CanClaim(false, 1, true, true));
            Test(s.BubblePrize() == null);
            var p = new Prize(2, 40, 10);
            var hero = new Prize(5, 77, 1);
            var table = new[] {new[]{p, hero}, new[]{p}, new[]{hero}, new[]{p}, new[]{p}, new[]{p}, new[]{p}};
            s.Configure(true, table);
            s.Configure(false, table);
            table[0][0] = hero;
            Test(s.Preview(true, 1)[0].Id == 40);
            Test(s.Preview(false, 1).Length == 2);
            Test(s.FeaturedHero() == 77);
            Test(s.ScreenLabel(false, 7) == 7);
            Test(s.ScreenLabel(true, 8) == 0);
            Test(!s.Red(false, 1, true, true));
            s.NormalState(3, 2, false);
            Test(s.Cell(false, 1) == CellState.Received);
            Test(s.Cell(false, 2) == CellState.Available);
            Test(s.Cell(false, 3) == CellState.Locked);
            Test(s.Select(false, 2, true, true, out int? round) && round == 3);
            Test(!s.CanClaim(false, 2, false, true));
            Test(!s.CanClaim(false, 2, true, false));
            Test(s.Reply(false, 2, new[]{hero}).Length == 0);
            Test(s.Reply(false, 0, new[]{hero})[0].Id == 77);
            Test(s.Red(false, 2, true, true));
            s.NormalState(3, 2, true);
            Test(!s.CanClaim(false, 2, true, true));
            s.NormalState(4, 1, false);
            Test(s.CanClaim(false, 1, true, true));
            s.NoviceState(0, Array.Empty<int>());
            Test(s.BubbleDay() == 2 && s.BubblePrize()?.Id == 40);
            Test(s.Cell(true, 1) == CellState.Available);
            Test(s.Select(true, 1, true, true, out round) && !round.HasValue);
            Test(s.Reply(true, 1, new[]{p}).Length == 0);
            Test(s.Reply(true, 0, null).Length == 0);
            s.NoviceState(0, new[]{2});
            Test(s.BubbleDay() == 3 && s.BubblePrize()?.Kind == 5);
            Test(s.BubbleIcon(id => 11, model => "portrait", id => null) == "portrait");
            Test(s.BubbleIcon(id => 11, model => "portrait", id => "item") == "item");
            Test(s.BubbleIcon(id => null, model => "portrait", id => null) == null);
            s.NoviceState(2, new[]{1,3,3});
            Test(s.Cell(true, 2) == CellState.Available);
            Test(s.Red(true, 2, true, true));
            Test(!s.Red(true, 2, false, true));
            Test(s.Cell(true, 3) == CellState.Received);
            Test(!s.CanClaim(true, 4, true, true));
            Test(s.BubbleDay() == 4);
            s.NoviceState(6, Array.Empty<int>());
            Test(s.BubbleDay() == 0);
            Test(s.CanClaim(true, 7, true, true));
            Test(!s.CanClaim(true, 8, true, true));
            s.Configure(true, new[] {new[]{p, hero}, new[]{p}});
            Test(s.ScreenLabel(true, 2) == 7);
            Test(s.FeaturedHero() == null);
            Test(s.Red(true, 3, true, true) && !s.CanClaim(true, 3, true, true));
            Test(s.Preview(true, 3).Length == 0);
            Test(SignSession.CellText(CellState.Received) == 21041399);
            Test(SignSession.CellText(CellState.Available) == 20110003);
            Test(SignSession.CellText(CellState.Locked) == 21043118);
            s.Clear();
            Test(s.Round == 0 && s.Cell(true, 1) == CellState.Unknown && s.Preview(false,1).Length == 0);
            var timer = new SignCountdown();
            timer.Start(null, 4);
            Test(!timer.Known && timer.TextId == 0);
            timer.Start(102, 100);
            Test(timer.Running && timer.TextId == 20350001);
            timer.Tick(true);
            Test(timer.Remaining == 2);
            timer.Tick();
            Test(timer.Remaining == 1);
            timer.Tick();
            Test(!timer.Running && timer.TextId == 21041498);
            timer.Tick();
            Test(timer.Remaining == 0);
            timer.Start(98, 100);
            Test(!timer.Running && timer.Remaining == -2);
            return n;
        }
    }
}
