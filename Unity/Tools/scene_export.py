"""Rebuild the two base player layouts from a matching 1.47 Android base split."""
import argparse
import json
import math
import struct
from collections import Counter
from pathlib import Path
from zipfile import ZipFile

import UnityPy

ROOT = Path(__file__).resolve().parents[1]
SCENES = ROOT / 'Assets' / 'BattleLab' / 'RecoveredScenes'
REF = ROOT / 'Reference' / 'Scenes'
TAG = {'GameObject': 1, 'Transform': 4, 'RectTransform': 224,
       'CanvasRenderer': 222, 'Canvas': 223, 'Camera': 20}
# Only generic hierarchy labels encountered in the two source layouts.
NAMES = set('''ImageBg ImageTitleBg Title Content GoButton ButtonHelp Logo ConfirmUIIos
Background ButtonConfirm ButtonCancel Progress Handle Fill Version GameRelease
LoadingPannel Background1 ConfirmUI Camera UIRoot EventSystem Canvas Button Text'''.split())
NAMES.update(('Fill Area', 'Handle Slide Area'))
LAYERS = set('''Default TransparentFX Water UI Effect Invisible Actor_Atk Collider_Atk_Box UI_Actor
reserve1 reserve2 reserve3 MapBackground Shadow Shadow1 Actor Actor2 Actor3 Default1 Default2'''.split())
LAYERS.update(('Ignore Raycast', ''))
CAMERA = '''m_Enabled m_ClearFlags m_BackGroundColor m_projectionMatrixMode m_GateFitMode m_Iso
m_ShutterSpeed m_Aperture m_FocusDistance m_FocalLength m_BladeCount m_Curvature m_BarrelClipping
m_Anamorphism m_SensorSize m_LensShift m_NormalizedViewPortRect orthographic m_Depth m_CullingMask
m_RenderingPath m_TargetDisplay m_TargetEye m_HDR m_AllowMSAA m_AllowDynamicResolution m_ForceIntoRT
m_OcclusionCulling m_StereoConvergence m_StereoSeparation'''.split()
CAMERA += ['near clip plane', 'far clip plane', 'field of view', 'orthographic size']
CANVAS = '''m_Enabled m_RenderMode m_PlaneDistance m_PixelPerfect m_ReceivesEvents m_OverrideSorting
m_OverridePixelPerfect m_SortingBucketNormalizedSize m_VertexColorAlwaysGammaSpace
m_AdditionalShaderChannelsFlag m_UpdateRectTransformForStandalone m_SortingLayerID
m_SortingOrder m_TargetDisplay'''.split()
TRANSFORM = ['m_LocalRotation', 'm_LocalPosition', 'm_LocalScale']
RECT = ['m_AnchorMin', 'm_AnchorMax', 'm_AnchoredPosition', 'm_SizeDelta', 'm_Pivot']


def read(z, key):
    env = UnityPy.load(z.read('assets/bin/Data/' + key))
    return list(env.objects)


def numeric(value):
    if type(value) is dict:
        return {k: numeric(x) for k, x in value.items()}
    if type(value) in (int, bool, float) and math.isfinite(value):
        return value
    raise ValueError('unexpected nonnumeric field')


def subset(src, fields):
    return {key: numeric(src[key]) for key in fields if key in src}


def settings(z):
    managers = {o.type.name: o for o in read(z, 'globalgamemanagers')}
    # The Player type tree for BuildSettings has a platform-specific tail. Read
    # just the initial scene list and omit the original asset paths entirely.
    data = managers['BuildSettings'].get_raw_data()
    count, = struct.unpack_from('<I', data)
    if count != 2:
        raise ValueError('expected two base scenes')
    pos = 4
    for _ in range(count):
        n, = struct.unpack_from('<I', data, pos)
        pos += 4
        if not data[pos:pos+n].endswith(b'.unity'):
            raise ValueError('not a scene name')
        pos = (pos+n+3) & ~3
    p = managers['PlayerSettings'].read_typetree()
    tags = managers['TagManager'].read_typetree()
    quality = managers['QualitySettings'].read_typetree()
    return {
        'sceneCount': count,
        'unityVersion': '2022.3.62f2c1',
        'player': subset(p, '''defaultScreenOrientation defaultScreenWidth defaultScreenHeight
            allowedAutorotateToPortrait allowedAutorotateToPortraitUpsideDown allowedAutorotateToLandscapeRight
            allowedAutorotateToLandscapeLeft m_ActiveColorSpace m_MTRendering targetPixelDensity
            androidStartInFullscreen androidRenderOutsideSafeArea androidFullscreenMode'''.split()),
        'time': subset(managers['TimeManager'].read_typetree(), [
            'Fixed Timestep', 'Maximum Allowed Timestep', 'm_TimeScale', 'Maximum Particle Timestep']),
        'layers': [n if n in LAYERS else '' for n in tags['layers']],
        'sortingLayers': [{'name': layer['name'] if layer['name'] in LAYERS else 'Layer',
                           'uniqueID': int(layer['uniqueID'])} for layer in tags['m_SortingLayers']],
        'physics': subset(managers['PhysicsManager'].read_typetree(), [
            'm_Gravity', 'm_DefaultSolverIterations', 'm_SimulationMode', 'm_DefaultContactOffset']),
        'physics2D': subset(managers['Physics2DSettings'].read_typetree(), ['m_Gravity', 'm_SimulationMode']),
        'qualityIndex': int(quality['m_CurrentQuality']),
        'quality': [subset(q, '''pixelLightCount shadows shadowResolution shadowProjection shadowCascades
            shadowDistance skinWeights anisotropicTextures antiAliasing vSyncCount lodBias maximumLODLevel
            particleRaycastBudget'''.split()) for q in quality['m_QualitySettings']]
    }


def scalar(v):
    if type(v) is dict:
        return '{' + ', '.join(k + ': ' + scalar(x) for k, x in v.items()) + '}'
    if type(v) is str:
        return json.dumps(v)
    if type(v) is bool:
        return '1' if v else '0'
    return str(numeric(v))


def document(kind, pid, values):
    out = [f'--- !u!{TAG[kind]} &{100000 + pid}', kind + ':']
    for key, v in values.items():
        if isinstance(v, list):
            out.append('  ' + key + ':' + ('' if v else ' []'))
            for item in v:
                prefix = 'component: ' if key == 'm_Component' else ''
                out.append('  - ' + prefix + scalar(item))
        else:
            out.append('  ' + key + ': ' + scalar(v))
    return '\n'.join(out) + '\n'


def scene(z, index):
    raw = read(z, f'level{index}')
    counts = Counter(o.type.name for o in raw)
    items = {o.path_id: (o.type.name, o.read_typetree()) for o in raw if o.type.name in TAG}
    if len(items) != sum(counts[k] for k in TAG):
        raise ValueError('duplicate local object ID')
    transforms = {i: v for i, (k, v) in items.items() if k in ('Transform', 'RectTransform')}
    roots = sorted(i for i, v in transforms.items() if not v['m_Father']['m_PathID'])
    null = {'fileID': 0}

    def ptr(p):
        i = p['m_PathID']
        if p['m_FileID'] or (i and i not in items):
            raise ValueError('unresolved native reference')
        return {'fileID': 100000 + i if i else 0}

    contents = ['%YAML 1.1\n%TAG !u! tag:unity3d.com,2011:\n']
    nodes = []
    for i, (kind, src) in sorted(items.items()):
        value = {'m_ObjectHideFlags': 0, 'm_CorrespondingSourceObject': null,
                 'm_PrefabInstance': null, 'm_PrefabAsset': null}
        if kind == 'GameObject':
            parts = [p['component'] for p in src['m_Component'] if p['component']['m_PathID'] in items]
            ids = [p['m_PathID'] for p in parts]
            ts = [j for j in ids if j in transforms]
            if len(ts) != 1 or any(items[j][1]['m_GameObject']['m_PathID'] != i for j in ids):
                raise ValueError('component ownership mismatch')
            name = src['m_Name'] if src['m_Name'] in NAMES else f'Node_{i}'
            value.update(serializedVersion=6, m_Component=[ptr(p) for p in parts],
                         m_Layer=numeric(src['m_Layer']), m_Name=name, m_TagString='Untagged',
                         m_Icon=null, m_NavMeshLayer=0, m_StaticEditorFlags=0, m_IsActive=numeric(src['m_IsActive']))
            nodes.append({'gameObject': i, 'label': name, 'transform': ts[0],
                          'parentTransform': transforms[ts[0]]['m_Father']['m_PathID'],
                          'keptComponents': [items[j][0] for j in ids],
                          'omittedComponents': len(src['m_Component']) - len(parts)})
        else:
            value['m_GameObject'] = ptr(src['m_GameObject'])
            if kind in ('Transform', 'RectTransform'):
                father = src['m_Father']['m_PathID']
                order = [p['m_PathID'] for p in transforms[father]['m_Children']] if father else roots
                if kind == 'Transform':
                    value['serializedVersion'] = 2
                value.update(subset(src, TRANSFORM))
                value.update(m_ConstrainProportionsScale=0, m_Children=[ptr(p) for p in src['m_Children']],
                             m_Father=ptr(src['m_Father']), m_RootOrder=order.index(i),
                             m_LocalEulerAnglesHint={'x':0,'y':0,'z':0})
                if kind == 'RectTransform':
                    value.update(subset(src, RECT))
            elif kind == 'CanvasRenderer':
                value.update(subset(src, ['m_CullTransparentMesh']))
            elif kind == 'Canvas':
                value.update(serializedVersion=3, m_Camera=ptr(src['m_Camera']))
                value.update(subset(src, CANVAS))
            elif kind == 'Camera':
                value.update(serializedVersion=2, m_TargetTexture=null)
                value.update(subset(src, CAMERA))
                value['m_CullingMask'] = {'serializedVersion': 2, **subset(value['m_CullingMask'], ['m_Bits'])}
                value['m_NormalizedViewPortRect'] = {'serializedVersion': 2, **subset(value['m_NormalizedViewPortRect'], ['x', 'y', 'width', 'height'])}
        contents.append(document(kind, i, value))
    seen = set()
    def visit(i):
        if i in seen:
            raise ValueError('cycle or duplicate child')
        seen.add(i)
        for p in transforms[i]['m_Children']:
            child = p['m_PathID']
            if transforms[child]['m_Father']['m_PathID'] != i:
                raise ValueError('asymmetric hierarchy')
            visit(child)
    for root in roots:
        visit(root)
    if seen != set(transforms) or len(seen) != len(nodes):
        raise ValueError('unreachable node')
    filename = f'BaseLayout{index}.unity'
    (SCENES / filename).write_text(''.join(contents), encoding='utf-8')
    return {'scene': filename, 'sourceObjects': dict(counts), 'keptObjects': len(items),
            'rootTransformIds': roots, 'nodes': nodes}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('base', type=Path, help='Android base APK for the 1.47 profile')
    args = parser.parse_args()
    with ZipFile(args.base) as z:
        if z.read('assets/bin/Data/globalgamemanagers')[48:62] != b'2022.3.62f2c1\x00':
            raise ValueError('different engine build')
        REF.mkdir(parents=True, exist_ok=True)
        SCENES.mkdir(parents=True, exist_ok=True)
        report = settings(z)
        report['scenes'] = [scene(z, i) for i in range(report['sceneCount'])]
        (REF / 'PlayerLayout.json').write_text(json.dumps(report, indent=2, ensure_ascii=False)+'\n',encoding='utf-8')
        for s in report['scenes']:
            print(s['scene'], len(s['nodes']), s['keptObjects'])


if __name__ == '__main__':
    main()
