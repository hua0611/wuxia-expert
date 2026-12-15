using System;

namespace SixFlows.Tour
{
    public static class StudyChecks
    {
        public static int Run()
        {
            int n = 0;
            void Check(bool ok)
            {
                if (!ok) throw new InvalidOperationException("Tour check " + (n+1));
                n++;
            }
            var client = new TourClient();
            Check(!client.CanQuick(15, 15, 0));
            client.Notify(0, 0);
            Check(client.Remaining(0)==3);
            Check(client.CanQuick(15,15,0));
            Check(!client.CanQuick(14,15,0));
            Check(client.Plan(false,true,3,0,45,15,out int count)==BatchChoice.Skip && count==0);
            Check(client.Plan(true,false,3,0,45,15,out count)==BatchChoice.Skip);
            Check(client.Plan(true,true,3,0,44,15,out count)==BatchChoice.Insufficient && count==3);
            Check(client.Plan(true,true,5,0,45,15,out count)==BatchChoice.Ready && count==3);
            Check(TourClient.EstimatedCost(5,15)==75);
            Check(!client.OnQuickResult(5, new[]{32001}, new[]{1}));
            Check(!client.OnQuickResult(0, new[]{32001}, Array.Empty<int>()));
            Check(client.Displayed(32001)==0);
            // The following payloads and time values are synthetic.
            Check(client.OnQuickResult(0, new[]{32001,32001}, new[]{1,2}));
            Check(client.Displayed(32001)==3 && client.LastResult().Length==2);
            Check(client.Remaining(0)==3);
            var reply = new[]{new Award(1,21001,4),new Award(2,21001,3)};
            Check(!client.OnQuickResult(true,0,reply,2));
            Check(!client.OnQuickResult(false,9,reply,2));
            Check(!client.OnQuickResult(false,0,reply,2,false));
            Check(client.Displayed(32001)==3 && client.AssistantSuccesses==0);
            Check(client.OnQuickResult(false,0,reply,2));
            Check(client.Displayed(32001)==0 && client.Displayed(21001)==4);
            Check(client.AssistantSuccesses==1 && client.LastAssistantCount==2);
            reply[0] = default;
            Check(client.Displayed(21001)==4);
            client.Notify(3,0,new[]{new Award(4,0,25),new Award(2,0,9),new Award(4,0,30)});
            Check(client.BaseExp==25 && client.BaseGold==9 && client.BaseHeroExp==0);
            Check(!client.CanQuick(45,15,0));
            Check(client.CanQuick(15,15,1));
            client.Notify(4,2);
            Check(client.Remaining(0)==1);
            int shown=0;
            Check(TourClient.HangIndicator(false,true,1,ref shown)==null);
            Check(TourClient.HangIndicator(true,true,0,ref shown)==false && shown==0);
            Check(TourClient.HangIndicator(true,true,1,ref shown)==true && shown==1);
            Check(TourClient.HangIndicator(true,true,1,ref shown)==false && shown==1);
            Check(TourClient.HangSeconds(100,99,0)==0);
            Check(TourClient.HangSeconds(100,54101,0)==54000);
            Check(TourClient.HangSeconds(100,54101,1)==54001);
            var hang = new[]{new Award(1,1,1,1),new Award(1,2,1,2),new Award(1,3,1,3)};
            var display = TourClient.HangDisplay(hang);
            Check(hang[0].Id==1 && display[0].Id==3 && display[1].Id==2);
            return n;
        }
    }
}
