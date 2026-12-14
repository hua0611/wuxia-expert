using System;

static class Program
{
    static void Main()
    {
        Console.OutputEncoding = System.Text.Encoding.UTF8;
        AppCheck.Run(Console.WriteLine);
        MathCheck.Run(Console.WriteLine);
        LoopCheck.Run(Console.WriteLine);
        TimersCheck.Run(Console.WriteLine);
        AiCheck.Run(Console.WriteLine);
        WavesCheck.Run(Console.WriteLine);
        Console.WriteLine("所有離線檢查通過");
    }
}
