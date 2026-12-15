using System;
using System.IO;
using System.Globalization;
using System.Collections.Generic;

namespace SixFlows.Tour
{
    // Study adapter. Pass TextAsset.text for each TSV. The slots are previews, not a response.
    public sealed class TourCatalog
    {
        public sealed class Level
        {
            public readonly int Id, Cost, Exp, HeroExp, Gold, SlotCount;
            readonly Slot[] slots = new Slot[5];
            internal Level(string[] cells)
            {
                Id = Value(cells[1]); Cost = Value(cells[5]); Exp = Value(cells[6]);
                HeroExp = Value(cells[7]); Gold = Value(cells[8]); SlotCount = Value(cells[9]);
            }
            public Slot GetSlot(int index) => slots[index];
            internal void Add(string[] cells)
            {
                int index = Value(cells[1]);
                if (index >= slots.Length || slots[index]!=null) throw new FormatException("Slot index");
                slots[index] = new Slot(cells);
            }
            internal void Validate()
            {
                if (Array.FindAll(slots, s=>s!=null).Length!=SlotCount) throw new FormatException("Slot count");
            }
        }

        public sealed class Slot
        {
            public readonly int Time, Group, Item, Count;
            public readonly string Name;
            internal Slot(string[] fields)
            {
                Time=Value(fields[2]); Group=Value(fields[3]); Item=Value(fields[4]);
                Name=fields[5]; Count=Value(fields[6]);
            }
        }

        readonly Dictionary<int,Level> levels = new Dictionary<int,Level>();
        public int Count => levels.Count;
        public Level this[int id] => levels[id];
        public TourCatalog(string levelsText, string slotsText)
        {
            Read(levelsText, "SourceRow LevelID ChapterID LogicType Difficult Cost TourExp TourHeroExp TourGold SlotCount",
                row=>{var level=new Level(row); levels.Add(level.Id,level);});
            Read(slotsText, "LevelID Slot BootyTime BootyID ItemID Name ItemCnt", row=>levels[Value(row[0])].Add(row));
            foreach (var level in levels.Values) level.Validate();
        }

        static int Value(string s) => int.Parse(s, NumberStyles.None, CultureInfo.InvariantCulture);
        static void Read(string input, string columns, Action<string[]> accept)
        {
            using (var reader=new StringReader(input))
            {
                if (reader.ReadLine()?.TrimStart('\uFEFF')!=columns.Replace(' ','\t')) throw new FormatException("TSV header");
                int size=columns.Split(' ').Length;
                string line;
                while ((line=reader.ReadLine())!=null)
                {
                    if (line.Length==0) continue;
                    var cells=line.Split('\t');
                    if (cells.Length!=size) throw new FormatException("TSV row");
                    accept(cells);
                }
            }
        }
    }
}
