using UnityEngine;
using UnityEditor;
namespace SixFlows.Editor
{
    public static class RunChecks
    {
        [MenuItem("Tools/Six Flows/Run all checks")]
        public static void Execute() { Debug.Log(SessionView.Verify()); }
    }
}
