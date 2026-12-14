using System;
using System.IO;
using System.Text;
using Activity147;

class Program
{
    static void Main()
    {
        Console.OutputEncoding = Encoding.UTF8;
        string path = Path.GetFullPath(Path.Combine(AppContext.BaseDirectory, "../../../.."));
        if (!File.Exists(Path.Combine(path,"Missions","missions.tsv"))) throw new DirectoryNotFoundException("Missions/");
        ProgressChecks.Run(Console.WriteLine);
        ClockChecks.Run(Console.WriteLine);
        SignInChecks.Run(Console.WriteLine);
        ActivityChecks.Run(Console.WriteLine);
        Replay.Run(path, Console.WriteLine);
    }
}
