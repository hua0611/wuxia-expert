// Compare independent observations to the existing model without fitting hidden inputs.
using System.Globalization;
using System.Text;
using System.Text.Json;
using BattleStudy;
using Microsoft.VisualBasic.FileIO;
using static BattleStudy.CombatMath;

internal static class Program
{
    private const string Header =
        "origin,caseId,hero,star,level,mode,hz,speedPct,chargeCutPct,reloadCutPct,shot," +
        "observedFrame,observedMs,msTolerance,observedSkill,element,attack,armor,critical," +
        "penetration,poFangBp,critExtraBp,critReduceBp,blockBp,additiveBp,reduceBp," +
        "addRatioBp,damageRatioBp,damageReduceBp,pvpAddBp,pvpReduceBp,observedDamage";
    private static readonly string[] Fields = Header.Split(',');
    private static readonly CultureInfo Invariant = CultureInfo.InvariantCulture;

    private sealed record Error(decimal Observed, decimal Predicted, decimal Tolerance)
    {
        public decimal Delta => Predicted - Observed;
        public bool Within => Math.Abs(Delta) <= Tolerance;
    }

    private sealed record Entry(string CaseId, int Hero, int Star, int Level, string Mode,
        int Hz, int Shot, int PredictedFrame, int PredictedSkill, int? ObservedSkill,
        Error? Frames, Error? Milliseconds, int? Element, bool? Critical, long? Param1Q32,
        Error? Damage, string? DamageExcluded)
    {
        public bool? SkillMatches => ObservedSkill.HasValue ? ObservedSkill == PredictedSkill : null;
    }

    private sealed class Input
    {
        readonly Dictionary<string, string> cells;
        internal Input(string[] values)
        {
            if (values.Length != Fields.Length) throw new FormatException($"Expected {Fields.Length} columns");
            cells = Fields.Zip(values).ToDictionary(p => p.First, p => p.Second);
        }
        internal string this[string key] => cells[key];
        internal int Number(string key, int min, int max, int? empty = null)
        {
            if (this[key] == "" && empty.HasValue) return empty.Value;
            if (!int.TryParse(this[key], NumberStyles.AllowLeadingSign, Invariant, out int x)
                || x < min || x > max)
                throw new FormatException($"{key} expects an integer in [{min}, {max}]");
            return x;
        }
        internal int? Optional(string key, int min, int max) =>
            this[key] == "" ? null : Number(key, min, max);
        internal decimal Amount(string key, decimal max)
        {
            if (!decimal.TryParse(this[key], NumberStyles.None, Invariant, out decimal x) || x < 0 || x > max)
                throw new FormatException($"{key} expects a nonnegative integer no greater than {max}");
            return x;
        }
        internal long Ratio(string key, int min = -10000, int max = 100000, int empty = 0)
            => Divide(Number(key, min, max, empty),10000);
    }

    private static (string Origin, List<Entry> Rows) Read(TextReader source, StudyData data)
    {
        using var csv = new TextFieldParser(source);
        csv.SetDelimiters(",");
        csv.TrimWhiteSpace = true;
        csv.HasFieldsEnclosedInQuotes = true;
        if (!Fields.SequenceEqual(csv.ReadFields() ?? Array.Empty<string>()))
            throw new FormatException("CSV header differs from template.csv");
        var index = data.All.ToDictionary(row => (row.Id, row.Star, row.Level));
        var ids = new HashSet<string>(StringComparer.Ordinal);
        var entries = new List<Entry>();
        string origin = "";
        while (!csv.EndOfData)
        {
            var line = csv.LineNumber;
            try
            {
                var r = new Input(csv.ReadFields() ?? []);
                if (r["origin"] is not ("synthetic" or "observed") || origin != "" && origin != r["origin"])
                    throw new FormatException("Use only synthetic or only observed in one file");
                origin = r["origin"];
                string id = r["caseId"];
                if (id.Length is < 1 or > 48 || !id.All(c => char.IsAsciiLetterOrDigit(c) || c is '-' or '_')
                    || !ids.Add(id)) throw new FormatException("Invalid or duplicate caseId");
                var key = (r.Number("hero", 1, int.MaxValue),r.Number("star", 0, 1000),r.Number("level", 0, 1000));
                if (!index.TryGetValue(key, out var hero)) throw new FormatException("Unknown hero/star/level");
                entries.Add(Compare(r, hero, data));
            }
            catch (Exception e) when (e is FormatException or MalformedLineException or OverflowException)
            {
                throw new FormatException($"CSV line {line}: {e.Message}");
            }
        }
        if (entries.Count == 0) throw new FormatException("No observations");
        return (origin, entries);
    }

    private static Entry Compare(Input r, StudyData.Row hero, StudyData data)
    {
        int hz = r.Number("hz",15,30);
        if (hz is not (15 or 30)) throw new FormatException("hz must be 15 or 30");
        if (r["mode"] is not ("PVE" or "PVP")) throw new FormatException("Unknown mode");
        bool pvp = r["mode"] == "PVP";
        int shot = r.Number("shot",1,100);
        var frame = r.Optional("observedFrame",1,int.MaxValue);
        var ms = r.Optional("observedMs",1,int.MaxValue);
        int tolerance = r.Number("msTolerance",0,10000,0);
        if (ms == null && r["msTolerance"] != "") throw new FormatException("msTolerance requires observedMs");
        var skill = r.Optional("observedSkill",1,int.MaxValue);
        if (frame == null && ms == null && skill == null)
            throw new FormatException("Need observedFrame, observedMs or observedSkill");
        var t = new Trial(data, hero, hz, r.Number("speedPct",-80,500),
                          r.Number("chargeCutPct",0,100), r.Number("reloadCutPct",0,90));
        while (t.Fired < shot && t.StepId < hz * 600) t.Step();
        if (t.Fired != shot) throw new FormatException("No such shot within 600 simulated seconds");
        Error? frameError = frame is int f ? new(f,t.StepId,0) : null;
        Error? timeError = ms is int m ? new(m, 1000m * t.StepId / hz, tolerance) : null;

        int? element = null;
        bool? critical = null;
        long? param = null;
        Error? damage = null;
        string? exclusion = null;
        if (r["observedDamage"] != "")
        {
            decimal observed = r.Amount("observedDamage", 1000000000000000000000000m);
            if (skill is null) throw new FormatException("Damage requires observedSkill");
            element = r.Number("element",1,int.MaxValue);
            critical = r.Number("critical",0,1) == 1;
            var h = new Hit {
                Attack=(long)r.Amount("attack",1000000000000000m),
                Armor=(long)r.Amount("armor",1000000000000000m),
                Pvp=pvp, CritRatio=critical.Value ? One : 0,
                Penetration=r.Number("penetration",0,int.MaxValue,0), PoFang=r.Ratio("poFangBp",0,10000),
                CritMulti=r.Ratio("critExtraBp"), CritReduce=r.Ratio("critReduceBp"),
                Block=r.Ratio("blockBp",0,10000), Additive=r.Ratio("additiveBp"),
                ReduceRate=r.Ratio("reduceBp"), AddRatio=r.Ratio("addRatioBp",0,100000,10000),
                DamageRatio=r.Ratio("damageRatioBp"), DamageReduce=r.Ratio("damageReduceBp"),
                PvpAdd=r.Ratio("pvpAddBp"), PvpReduce=r.Ratio("pvpReduceBp")
            };
            if (!pvp && (h.PvpAdd!=0 || h.PvpReduce!=0)) throw new FormatException("PvP inputs on PVE row");
            if (skill != t.ActualSkill) exclusion = "skill_mismatch";
            else
            {
                var e = data.Resolve(hero,t.FullLast).SingleOrDefault(x => x.Index == element);
                if (e == null) exclusion = "unknown_element";
                else if (e.Point != null) exclusion = "point_effect";
                else if (!e.HasBase) exclusion = "no_base_damage";
                else if (e.Damage[pvp ? 8 : 4] != "1") exclusion = "unmodelled_attr_type";
                else
                {
                    h.Param1 = e.Param(pvp);
                    param = h.Param1;
                    var hit = DoCalcWeaponDamage(h, () => One / 2);
                    if (hit.Critical != critical || hit.Miss) throw new InvalidOperationException("Hit branch mismatch");
                    damage = new Error(observed, (decimal)hit.Damage,0);
                }
            }
        }
        else if (Fields.SkipWhile(k => k != "element").Any(k => r[k] != ""))
            throw new FormatException("Clear all damage inputs when observedDamage is absent");

        return new Entry(r["caseId"], hero.Id, hero.Star, hero.Level, r["mode"], hz, shot,
                         t.StepId, t.ActualSkill, skill, frameError, timeError, element, critical,
                         param, damage, exclusion);
    }

    private static object? Stats(IEnumerable<Error?> rows)
    {
        var xs = rows.OfType<Error>().ToArray();
        return xs.Length == 0 ? null : new {
            n=xs.Length, withinTolerance=xs.Count(e => e.Within),
            meanDelta=xs.Average(e => e.Delta), meanAbsoluteError=xs.Average(e => Math.Abs(e.Delta)),
            maxAbsoluteError=xs.Max(e => Math.Abs(e.Delta))
        };
    }

    private static string Report(string origin, List<Entry> rows)
    {
        var payload = new {
            version="1.47", origin, observationCount=origin=="observed" ? rows.Count : 0,
            delta="predicted - observed", rows,
            timing=rows.GroupBy(x => new {x.Hero,x.Mode,x.Hz}).Select(g => new {
                key=g.Key, frames=Stats(g.Select(x => x.Frames)), milliseconds=Stats(g.Select(x => x.Milliseconds)),
                skillCompared=g.Count(x => x.SkillMatches != null), skillMismatches=g.Count(x => x.SkillMatches == false)
            }),
            damage=rows.Where(x => x.Damage != null)
                .GroupBy(x => new {x.ObservedSkill,x.Element,x.Mode,x.Critical})
                .Select(g => new { key=g.Key, damage=Stats(g.Select(x => x.Damage)) }),
            damageExcluded=rows.Where(x => x.DamageExcluded != null)
                .GroupBy(x => x.DamageExcluded!).ToDictionary(g=>g.Key,g=>g.Count())
        };
        return JsonSerializer.Serialize(payload, new JsonSerializerOptions {
            WriteIndented=true, PropertyNamingPolicy=JsonNamingPolicy.CamelCase
        });
    }

    private static int Main(string[] args)
    {
        try
        {
            var root = new DirectoryInfo(AppContext.BaseDirectory);
            while(root != null && !Directory.Exists(Path.Combine(root.FullName,"Assets","BattleLab"))) root=root.Parent;
            if (root == null) throw new DirectoryNotFoundException("Unity project");
            var data = new StudyData(key => File.ReadAllText(Path.Combine(root.FullName,"Assets","BattleLab","Resources","Study",key+".csv")));
            if (args is ["--self-test"])
            {
                SelfTest(data,Path.Combine(root.FullName,"Reference","Client","Calibration"));
                return 0;
            }
            if (args.Length is < 1 or > 2)
                throw new FormatException("Usage: Calibration --self-test | input.csv [new-output.json]");
            using var source = new StreamReader(args[0], new UTF8Encoding(false,true));
            var (origin, rows) = Read(source,data);
            var json = Report(origin,rows);
            if (args.Length == 1) Console.WriteLine(json);
            else
            {
                using var file = new FileStream(args[1],FileMode.CreateNew,FileAccess.Write);
                using var output = new StreamWriter(file,new UTF8Encoding(false));
                output.WriteLine(json);
            }
            return 0;
        }
        catch (Exception error)
        {
            Console.Error.WriteLine(error.Message);
            return 1;
        }
    }

    private static void SelfTest(StudyData data, string folder)
    {
        string fixture = File.ReadAllText(Path.Combine(folder,"synthetic.csv"));
        var (origin, rows) = Read(new StringReader(fixture),data);
        static void Check(bool ok, string what)
        {
            if (!ok) throw new Exception("Calibration test failed: " + what);
        }
        Check(origin == "synthetic" && rows.Count == 5,"fixture");
        Check(File.ReadAllText(Path.Combine(folder,"template.csv")).TrimEnd() == Header,"template");
        var byId = rows.ToDictionary(row => row.CaseId);
        var early = byId["early"];
        var full = byId["full"];
        Check(early.PredictedSkill==403111 && early.Damage?.Predicted==13799 && early.Frames?.Delta==0,"early");
        Check(full.PredictedSkill==403211 && full.Damage?.Delta == -10 && full.Frames?.Delta == -1,"charged");
        Check(full.Milliseconds?.Delta==-20 && full.Milliseconds.Within,"time tolerance");
        Check(byId["pvp"].Damage?.Predicted == 35998 && byId["pvp"].PredictedFrame == 20,"pvp");
        Check(byId["different"].Damage == null && byId["different"].DamageExcluded=="skill_mismatch","exclusion");
        Check(byId["time"].Milliseconds?.Delta == 10 && byId["time"].Damage==null,"second release");
        using var doc = JsonDocument.Parse(Report(origin,rows));
        var result = doc.RootElement;
        Check(result.GetProperty("observationCount").GetInt32()==0,"evidence label");
        var stats = result.GetProperty("timing")[0];
        Check(stats.GetProperty("skillMismatches").GetInt32()==1,"mismatch count");
        Check(stats.GetProperty("milliseconds").GetProperty("meanAbsoluteError").GetDecimal()==15,"group MAE");
        Check(result.GetProperty("damage").GetArrayLength()==3,"damage groups");
        void Reject(string changed)
        {
            try { Read(new StringReader(changed),data); }
            catch (FormatException) { return; }
            throw new Exception("Invalid data accepted");
        }
        Reject(fixture.Replace("synthetic,full","observed,full"));
        Reject(fixture.Replace("synthetic,full","synthetic,early"));
        Reject(fixture.Replace("PVE,30","PVE,60"));
        Reject(fixture.Replace(",10000,0,0,",",10000,,0,"));
        Reject(fixture.Replace(",13799",",-1"));
        Reject(fixture.Replace(",403111,1,",",,1,"));
        Reject(Header);
        Console.WriteLine("PASS calibration checks: 5 synthetic rows, 7 invalid-input checks, 0 real observations.");
    }
}
