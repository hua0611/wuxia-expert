// Command-line adapter for the Unity-independent stage checks. This file is
// outside Assets. The actual editor uses UnityEngine.JsonUtility.
using System.Text.Json;

namespace UnityEngine
{
    internal static class JsonUtility
    {
        private static readonly JsonSerializerOptions Options = new JsonSerializerOptions { IncludeFields = true };

        public static T FromJson<T>(string line) => JsonSerializer.Deserialize<T>(line, Options);
    }
}
