using System;
using Atlas147;

int total = 0;
void Test(string topic, Func<int> suite)
{
    int n = suite();
    if (n <= 0) throw new InvalidOperationException(topic);
    Console.WriteLine($"{topic} {n} passed");
    total += n;
}
Test("Community", CommunityChecks.Run);
Test("Growth", GrowthChecks.Run);
Test("Home", HomeChecks.Run);
Test("Inventory", InventoryChecks.Run);
Test("Modes", ModesChecks.Run);
Console.WriteLine($"Offline synthetic checks passed = {total}");
