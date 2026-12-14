using System;
using System.Collections.Generic;
using System.IO;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine.SceneManagement;
using UnityEngine;

namespace BattleStudy.EditorTools
{
    /// <summary>Builds an inert hierarchy from bundles.py. Original scripts are never instantiated.</summary>
    public static class HierarchyImporter
    {
#pragma warning disable 0649
        [Serializable]
        private sealed class Document
        {
            public string id;
            public Node[] nodes;
        }

        [Serializable]
        private sealed class Node
        {
            public string id, parent, name;
            public bool active, rect, unresolvedParent;
            public float[] position, rotation, scale, anchorMin, anchorMax, pivot, sizeDelta, anchoredPosition;
        }
#pragma warning restore 0649

        [MenuItem("Battle Lab/Import Hierarchy")]
        public static void Open()
        {
            string path = EditorUtility.OpenFilePanel("選擇 hierarchy.json", "", "json");
            if (string.IsNullOrEmpty(path)) return;
            try
            {
                if (new FileInfo(path).Length > 64 * 1024 * 1024)
                    throw new InvalidDataException("單次匯入上限為 64 MiB。");
                int count = ImportJson(File.ReadAllText(path));
                Debug.Log($"已加入 {count} 個階層節點，可從 Edit 選單復原。");
            }
            catch (Exception ex)
            {
                EditorUtility.DisplayDialog("無法匯入階層", ex.Message, "關閉");
            }
        }

        private static void Validate(float[] a, int length)
        {
            if (a == null || a.Length != length) throw new InvalidDataException("向量長度不符。");
            foreach (float v in a)
                if (float.IsNaN(v) || float.IsInfinity(v)) throw new InvalidDataException("向量數值無效。");
        }

        private static void Validate(Document doc)
        {
            if (doc == null || string.IsNullOrEmpty(doc.id) || doc.id.Length > 32 ||
                doc.nodes == null || doc.nodes.Length < 1 || doc.nodes.Length > 50000)
                throw new InvalidDataException("需要 bundles.py 匯出的單一階層，最多 50,000 個節點。");
            var map = new Dictionary<string, Node>();
            foreach (Node n in doc.nodes)
            {
                if (n == null || string.IsNullOrEmpty(n.id) || map.ContainsKey(n.id))
                    throw new InvalidDataException("節點編號缺少或重複。");
                map.Add(n.id, n);
                Validate(n.position, 3);
                Validate(n.rotation, 4);
                Validate(n.scale, 3);
                if (n.rect)
                {
                    Validate(n.anchorMin, 2);
                    Validate(n.anchorMax, 2);
                    Validate(n.pivot, 2);
                    Validate(n.sizeDelta, 2);
                    Validate(n.anchoredPosition, 2);
                }
            }
            // Nodes can appear before their parents. Reject cycles before touching the open scene.
            foreach (Node n in doc.nodes)
            {
                Node p = n;
                int depth = 0;
                while (!string.IsNullOrEmpty(p.parent))
                {
                    if (++depth > 256 || !map.TryGetValue(p.parent, out p))
                        throw new InvalidDataException("找不到父節點、階層有迴圈，或深度超過 256。");
                }
            }
        }

        private static Vector2 V2(float[] a) => new Vector2(a[0], a[1]);
        private static Vector3 V3(float[] a) => new Vector3(a[0], a[1], a[2]);

        /// <summary>Add a new root to the current scene, preserving node order from the exporter.</summary>
        public static int ImportJson(string text)
        {
            if (EditorApplication.isPlayingOrWillChangePlaymode)
                throw new InvalidOperationException("請先停止播放模式。");
            var doc = JsonUtility.FromJson<Document>(text);
            Validate(doc);
            GameObject root = CreateRoot(doc, default);
            Undo.RegisterCreatedObjectUndo(root, "匯入階層");
            Selection.activeGameObject = root;
            return doc.nodes.Length;
        }

        internal static int Materialize(string text, bool save)
        {
            if (EditorApplication.isPlayingOrWillChangePlaymode)
                throw new InvalidOperationException("請先停止播放模式。");
            var doc = JsonUtility.FromJson<Document>(text);
            Validate(doc);
            if (!System.Text.RegularExpressions.Regex.IsMatch(doc.id, @"\A[0-9a-f]{12}\z"))
                throw new InvalidDataException("資源編號不正確。");
            var preview = EditorSceneManager.NewPreviewScene();
            try
            {
                var root = CreateRoot(doc, preview);
                int count = root.GetComponentsInChildren<Transform>(true).Length - 1;
                if (count != doc.nodes.Length) throw new InvalidDataException("匯入後節點數不符。");
                if (save)
                {
                    if (!AssetDatabase.IsValidFolder("Assets/Generated"))
                        AssetDatabase.CreateFolder("Assets", "Generated");
                    if (!AssetDatabase.IsValidFolder("Assets/Generated/Trees"))
                        AssetDatabase.CreateFolder("Assets/Generated", "Trees");
                    string path = AssetDatabase.GenerateUniqueAssetPath("Assets/Generated/Trees/" + doc.id + ".prefab");
                    PrefabUtility.SaveAsPrefabAsset(root, path, out bool ok);
                    if (!ok) throw new IOException("無法建立 " + path);
                }
                return count;
            }
            finally { EditorSceneManager.ClosePreviewScene(preview); }
        }

        private static GameObject CreateRoot(Document doc, Scene preview)
        {
            var transforms = new Dictionary<string, Transform>(doc.nodes.Length);
            GameObject root = new GameObject("Hierarchy " + doc.id);
            try
            {
                if (preview.IsValid()) SceneManager.MoveGameObjectToScene(root, preview);
                root.SetActive(false);
                int unresolved = 0;
                foreach (Node n in doc.nodes)
                {
                    var go = n.rect ? new GameObject(n.name, typeof(RectTransform)) : new GameObject(n.name);
                    if (preview.IsValid()) SceneManager.MoveGameObjectToScene(go, preview);
                    go.transform.SetParent(root.transform, false);
                    go.SetActive(n.active);
                    transforms.Add(n.id, go.transform);
                }
                foreach (Node n in doc.nodes)
                {
                    Transform t = transforms[n.id];
                    if (!string.IsNullOrEmpty(n.parent))
                        t.SetParent(transforms[n.parent], false);
                    if (n.unresolvedParent) unresolved++;
                    t.localRotation = new Quaternion(n.rotation[0], n.rotation[1], n.rotation[2], n.rotation[3]);
                    t.localScale = V3(n.scale);
                    t.localPosition = V3(n.position);
                    if (t is RectTransform r)
                    {
                        r.anchorMin = V2(n.anchorMin);
                        r.anchorMax = V2(n.anchorMax);
                        r.pivot = V2(n.pivot);
                        r.sizeDelta = V2(n.sizeDelta);
                        r.anchoredPosition = V2(n.anchoredPosition);
                    }
                }
                root.SetActive(true);
                if (unresolved > 0)
                    Debug.LogWarning($"有 {unresolved} 個節點的父節點未解析，保留在新根節點下。");
                return root;
            }
            catch
            {
                UnityEngine.Object.DestroyImmediate(root);
                throw;
            }
        }
    }
}
