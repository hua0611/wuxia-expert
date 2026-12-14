using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using UnityEngine;

namespace BattleStudy
{
    // The scene's Game tab uses only the numeric wave data embedded in Resources.
    internal sealed class SessionPanel
    {
        ClientLoop loop;
        Dictionary<int,ClientWave[]> levels;
        int[] ids;
        int index, rate=30;
        bool play, immediate;
        float elapsed;
        string error="";
        internal void Pause(){ play=false; elapsed=0; }
        internal void Update(float seconds)
        {
            if(!play)return;
            elapsed+=seconds;
            int n=(int)(elapsed*rate);
            elapsed-=n/(float)rate;
            Advance(n);
        }
        void Advance(int steps)
        {
            for(int i=0;i<steps && loop.State==ClientBattleState.InBattle;i++)
            {
                loop.Step();
                if(loop.State!=ClientBattleState.InBattle){Pause();break;}
                if(immediate && loop.Alive>0) loop.DefeatAll();
            }
        }
        void Load()
        {
            try
            {
                error="";
                if(levels==null)
                {
                    var asset=Resources.Load<TextAsset>("ClientMain");
                    if(asset==null)throw new FileNotFoundException("Resources/ClientMain.bytes");
                    using var bytes=new MemoryStream(asset.bytes,false);
                    levels=ClientWave.Read(bytes);
                    ids=levels.Keys.OrderBy(x=>x).ToArray();
                }
                loop=new ClientLoop(levels,rate);
                loop.Start();
            }
            catch(Exception ex){ error=ex.Message; Debug.LogException(ex); }
        }
        internal void Draw(GUIStyle title,GUIStyle body,GUIStyle gold,GUIStyle button)
        {
            bool Press(string text)=>GUILayout.Button(text,button,GUILayout.MinHeight(32));
            GUILayout.Label("主線波次 · 本機流程驗證",title);
            GUILayout.Label("使用離線身分，沒有登入或發獎。這裡只推演生成與補怪，擊殺由按鈕或測試輸入提供。",body);
            if(error.Length>0)GUILayout.Label(error,gold);
            if(loop==null)
            {
                if(Press(rate+" Hz   切換邏輯幀率")) rate=rate==30?15:30;
                if(Press("啟動本機流程，讀取 574 關"))Load();
                return;
            }
            GUILayout.Label($"畫面 {loop.Screen}     戰鬥狀態 {loop.State}     已結算 {loop.Completed} 次",gold);
            if(loop.Screen==LabScreen.Profile)
            {
                if(Press("使用本機測試身分，前往大廳"))loop.UseLocalProfile();
            }
            else if(loop.Screen==LabScreen.Lobby)
            {
                GUILayout.BeginHorizontal();
                if(Press("上一關"))index=(index+ids.Length-1)%ids.Length;
                if(Press("第一關"))index=0;
                if(Press("免傷怪 103603"))index=Array.IndexOf(ids,103603);
                if(Press("下一關"))index=(index+1)%ids.Length;
                GUILayout.EndHorizontal();
                if(Press($"進入 {ids[index]}   ·   {levels[ids[index]].Length} 筆波次"))loop.Enter(ids[index]);
                if(Press("回到啟動頁")){loop=null;return;}
            }
            else if(loop.State==ClientBattleState.Loading)
            {
                if(Press("開始波次推演"))loop.Begin();
            }
            else if(loop.State==ClientBattleState.InBattle)
            {
                GUILayout.Label($"關卡 {loop.LevelId}     波次 {loop.Opened}/{loop.Total}     第 {loop.Frame} 幀     關卡時鐘 {loop.ClockQ/(double)CombatMath.One:0.00} 秒",title);
                GUILayout.Label($"生成 {loop.Spawned}（含補充 {loop.Replaced}）  在場 {loop.Alive}  擊殺 {loop.Killed}  清場 {loop.Despawned}",body);
                if(loop.WaitingFor!=0)GUILayout.Label($"正在等第 {loop.WaitingFor} 波的死亡事件。",gold);
                GUILayout.BeginHorizontal();
                if(Press(play?"暫停":"連續執行"))play=!play;
                if(Press("推進一幀")){Pause();Advance(1);}
                if(Press("推進 10 秒")){Pause();Advance(rate*10);}
                if(Press("標記在場全數擊殺"))loop.DefeatAll();
                GUILayout.EndHorizontal();
                if(Press("生成後立即擊殺的測試輸入    "+(immediate?"開":"關")))immediate=!immediate;
                if(immediate && Press("快速執行至結算"))
                {
                    Pause();Advance(rate*900);
                }
            }
            else if(loop.State==ClientBattleState.WaitFinStage)
            {
                if(Press("確認本機結果"))loop.SettleLocally();
            }
            else
            {
                GUILayout.Label($"第 {loop.Frame} 幀完成，共 {loop.Killed} 筆擊殺，另有 {loop.Despawned} 個被清除。",body);
                if(Press("返回大廳"))loop.ReturnHome();
            }
            GUILayout.Space(8);
            for(int i=loop.Events.Count-1;i>=0;i--)GUILayout.Label(loop.Events[i],body);
        }
    }
}
