using System;
using System.IO;
using System.Globalization;
using System.Collections.Generic;
using SixFlows.Chests;
using SixFlows.Events;
using SixFlows.Home;
using SixFlows.Social;
using SixFlows.State;
namespace SixFlows.Replay
{
    public static class Comparisons
    {
        // M15305. The assistant callback treats bit 31 as a negative input.
        public static int AssistantSelection(uint count, int remaining)
        {
            int signed=unchecked((int)count);
            return signed<0 ? 0 : Math.Min(signed,remaining);
        }

        // M10039–M10042. Keep values outside the configured 99 rows testable too.
        public static bool RankFlag(int method,uint code)
        {
            switch (method)
            {
                case 9709: return code>=235 && code<=241;
                case 10039: return code==451 || code==452 || code==456 || code==457 || code==460;
                case 10040: return code>=456 && code<=458;
                case 10041: return code==458;
                case 10042: return code==233 || code==401 || code==402 || code==405 || code==407 || code==409 || code==451 || code==457;
                default: throw new ArgumentException("Unknown ranking flag");
            }
        }
        public static bool ShowSignIndicator(bool available, bool received) => available && !received;
        public static int Run(string input)
        {
            var home=new HomeSession();
            var boxes=new DailyChests();
            var schedule=new EventSchedule();
            int n=0;
            var counts=new Dictionary<int,int>();
            using (var sr=new StringReader(input))
            {
                if (sr.ReadLine()?.TrimStart('\uFEFF')!="MethodID\tA\tB\tC\tResult") throw new FormatException("vector header");
                string line;
                while((line=sr.ReadLine())!=null)
                {
                    if (line.Length==0) continue;
                    string[] t=line.Split('\t');
                    if (t.Length!=5) throw new FormatException("vector length");
                    int m=int.Parse(t[0],CultureInfo.InvariantCulture);
                    uint a=uint.Parse(t[1],CultureInfo.InvariantCulture), b=uint.Parse(t[2],CultureInfo.InvariantCulture),
                         c=uint.Parse(t[3],CultureInfo.InvariantCulture);
                    int expected=int.Parse(t[4],CultureInfo.InvariantCulture), actual;
                    switch(m)
                    {
                        case 8789: actual=new Day(2001,0,2,a,(byte)b).Ready?1:0; break;
                        case 42591:
                            boxes.Apply(a,new Chest(b,(byte)c,0,0));
                            actual=boxes.Click(0)==ChestAction.Request ? 1:0;
                            break;
                        case 48046: actual=ShowSignIndicator(a!=0,b!=0)?1:0; break;
                        case 2701:
                            schedule.Replace(new[]{ new Activity(311001,311,b,int.MaxValue,0) },Array.Empty<int>());
                            actual=schedule.IsOpen(311,a)?1:0; break;
                        case 15305: actual=AssistantSelection(b,(int)c); break;
                        case 7982: case 7983:
                            home.FishState=(int)a;
                            actual=(m==7982?home.IsAuto:home.AutoQuit)?1:0; break;
                        case 9709: case 10039: case 10040: case 10041: case 10042:
                            actual=RankFlag(m,a)?1:0; break;
                        default:throw new FormatException("Unexpected method "+m);
                    }
                    if(actual!=expected) throw new InvalidOperationException("ARM64 vs C# M"+m+" row "+(n+2));
                    counts[m]=counts.TryGetValue(m,out int i)?i+1:1;
                    n++;
                }
            }
            if (counts.Count!=12 || n!=2815) throw new InvalidOperationException("Missing CPU cases");
            var board=Rules147.Boards;
            for (int i=0; i<board.GetLength(0); i++)
                if (RankFlag(10042,(uint)board[i,0])!=(board[i,1]!=0) ||
                    (RankFlag(10039,(uint)board[i,0]) || RankFlag(9709,(uint)board[i,0]))!=(board[i,2]!=0) ||
                    RankFlag(10041,(uint)board[i,0])!=(board[i,3]!=0))
                    throw new InvalidOperationException("Rank flags "+board[i,0]);
            return n;
        }
    }
}
