; 101830  BattleSkillEditorLogic::.ctor(context)
L0000  mov      x2, xzr
L0001  b        BattleLevelLogic::.ctor

; 101831  BattleSkillEditorLogic::GetMonsterMgr()
L0000  ldr      x0, [x0, #0xa8]
L0001  ret

; 101832  BattleSkillEditorLogic::OnStart()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00202
L0004  ldrb     w8, [x20, #0xa3d]
L0005  ldr      x21, [x21, #0x78]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x78]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0xa3d]
L0016  ldr      x0, [x21]
L0017  bl       ext_00004
L0018  mov      x1, x19
L0019  mov      x2, xzr
L0020  mov      x20, x0
L0021  bl       LevelMonsterMgr::.ctor
L0022  ldr      x8, [x19, #0x48]
L0023  str      x20, [x19, #0xa8]
L0024  cbz      x8, L0060
L0025  cbz      x20, L0060
L0026  ldr      w1, [x8, #0x18]
L0027  mov      x0, x20
L0028  mov      x2, xzr
L0029  bl       LevelMonsterMgr::Init
L0030  ldr      x8, [x19, #0x48]
L0031  cbz      x8, L0060
L0032  adrp     x9, ext_00001
L0033  ldr      x9, [x9, #0x698]
L0034  ldr      w20, [x8, #0x60]
L0035  ldr      x0, [x9]
L0036  ldr      w9, [x0, #0xe0]
L0037  cbnz     w9, L0039
L0038  bl       ext_00016
L0039  mov      w0, w20
L0040  mov      x1, xzr
L0041  bl       FP::op_Implicit
L0042  ldr      x8, [x19, #0x48]
L0043  str      x0, [x19, #0x70]
L0044  cbz      x8, L0060
L0045  ldr      w0, [x8, #0x64]
L0046  mov      x1, xzr
L0047  bl       FP::op_Implicit
L0048  ldr      x8, [x19, #0x48]
L0049  str      x0, [x19, #0x78]
L0050  cbz      x8, L0060
L0051  ldr      x8, [x8, #0xe0]
L0052  cbz      x8, L0056
L0053  mov      w0, #1
L0054  str      x8, [x19, #0xa0]
L0055  b        L0057
L0056  mov      w0, wzr
L0057  ldp      x19, x30, [sp, #0x10]
L0058  ldp      x21, x20, [sp], #0x20
L0059  ret
L0060  bl       ext_00011

; 101833  BattleSkillEditorLogic::SummonWave(waveID)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0xa8]
L0002  cbz      x0, L0006
L0003  mov      x2, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        LevelMonsterMgr::SummonSpawn
L0006  bl       ext_00011

; 101834  BattleSkillEditorLogic::OnDestroy()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0xa8]
L0002  cbz      x0, L0006
L0003  mov      x1, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        LevelMonsterMgr::DestroyAll
L0006  bl       ext_00011

; 101835  BattleSkillEditorLogic::OnUpdate()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0xa8]
L0002  cbz      x0, L0006
L0003  mov      x1, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        LevelMonsterMgr::OnUpdate
L0006  bl       ext_00011
