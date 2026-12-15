using System;
using System.IO;
using System.Reflection;
using SixFlows.Replay;

static string Load(string name) => File.ReadAllText(Path.Combine(AppContext.BaseDirectory,"Data",name+".txt"));
string[] data={Load("Levels"),Load("Slots"),Load("Vectors")};
if(args.Length==0)
    Console.Write(StudyRunner.Run(data[0],data[1],data[2]));
else if(args.Length==2 && args[0]=="--compiled")
{
    // Run the exact same managed study code in the separately built Unity-targeted DLL.
    Assembly target=Assembly.LoadFrom(Path.GetFullPath(args[1]));
    var runner=target.GetType("SixFlows.Replay.StudyRunner",true);
    Console.Write((string)runner.GetMethod("Run").Invoke(null,data));
}
else throw new ArgumentException("Expected no arguments or --compiled <path>");
