using System;
using System.Text;
using SixFlows.Tour;

namespace SixFlows.Replay
{
    public static class StudyRunner
    {
        public static string Run(string levels, string slots, string vectors)
        {
            var text=new StringBuilder();
            int total=0;
            void Check(string topic, Func<int> suite)
            {
                int n=suite();
                if(n<=0) throw new InvalidOperationException(topic);
                total+=n;
                text.AppendLine(topic+"    "+n+" checks passed");
            }
            Check("Chests",Chests.StudyChecks.Run);
            Check("Sign",Sign.StudyChecks.Run);
            Check("Tour",Tour.StudyChecks.Run);
            Check("Events",Events.StudyChecks.Run);
            Check("State",State.StudyChecks.Run);
            Check("Home",Home.StudyChecks.Run);
            Check("Social",Social.StudyChecks.Run);
            text.AppendLine("Module checks passed = "+total);
            var run=new Scenario(new TourCatalog(levels,slots));
            while (run.Advance()) text.AppendLine(run.Log[run.Step-1]);
            if(run.Step!=Scenario.Length) throw new InvalidOperationException("Truncated replay");
            text.AppendLine("Integration checks passed = "+run.Passed);
            text.AppendLine("ARM64 comparison rows passed = "+Comparisons.Run(vectors));
            return text.ToString();
        }
    }
}
