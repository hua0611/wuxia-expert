; 101053  BattleContext::get_Driver()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x19, #0x8aa]
L0005  ldr      x20, [x20, #0xa00]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xa00]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x19, #0x8aa]
L0012  ldr      x8, [x20]
L0013  ldp      x19, x30, [sp, #0x10]
L0014  ldr      x8, [x8, #0xb8]
L0015  ldr      x0, [x8]
L0016  ldr      x20, [sp], #0x20
L0017  ret

; 101054  BattleContext::set_Driver(value)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00001
L0004  ldrb     w8, [x20, #0x8ab]
L0005  ldr      x21, [x21, #0xa00]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0xa00]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0x8ab]
L0013  ldr      x8, [x21]
L0014  ldr      x8, [x8, #0xb8]
L0015  str      x19, [x8]
L0016  ldp      x19, x30, [sp, #0x10]
L0017  ldp      x21, x20, [sp], #0x20
L0018  ret

; 101055  BattleContext::get_deltaTime()
L0000  ldr      x0, [x0, #0x10]
L0001  ret

; 101056  BattleContext::set_deltaTime(value)
L0000  str      x1, [x0, #0x10]
L0001  ret

; 101057  BattleContext::get_fps()
L0000  ldr      w0, [x0, #0x18]
L0001  ret

; 101058  BattleContext::set_fps(value)
L0000  str      w1, [x0, #0x18]
L0001  ret

; 101059  BattleContext::get_IsWin()
L0000  ldrb     w0, [x0, #0xa9]
L0001  ret

; 101060  BattleContext::set_IsWin(value)
L0000  and      w8, w1, #1
L0001  strb     w8, [x0, #0xa9]
L0002  ret

; 101061  BattleContext::get_PlayerMgr()
L0000  ldr      x0, [x0, #0x38]
L0001  ret

; 101062  BattleContext::get_skipFrameMode()
L0000  ldrb     w0, [x0, #0xc0]
L0001  ret

; 101063  BattleContext::set_skipFrameMode(value)
L0000  strb     w1, [x0, #0xc0]
L0001  ret

; 101064  BattleContext::get_skipFrameRatio()
L0000  ldr      x0, [x0, #0xc8]
L0001  ret

; 101065  BattleContext::set_skipFrameRatio(value)
L0000  str      x1, [x0, #0xc8]
L0001  ret

; 101066  BattleContext::get_EntityCount()
L0000  ldr      w0, [x0, #0xd0]
L0001  ret

; 101067  BattleContext::set_EntityCount(value)
L0000  str      w1, [x0, #0xd0]
L0001  ret

; 101068  BattleContext::Init(_fps, _randSeed, _skipFrameMode)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_00000
L0005  adrp     x23, ext_00191
L0006  ldrb     w8, [x24, #0x8ac]
L0007  ldr      x23, [x23, #0xb80]
L0008  mov      w20, w3
L0009  mov      w22, w2
L0010  mov      w21, w1
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0021
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0xb80]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x24, #0x8ac]
L0021  mov      w0, w22
L0022  mov      x1, xzr
L0023  str      w22, [x19, #0xb0]
L0024  bl       TSRandom::New
L0025  str      x0, [x19, #0x30]
L0026  ldr      x0, [x23]
L0027  bl       ext_00030
L0028  cbz      x0, L0069
L0029  adrp     x23, ext_00001
L0030  ldr      x23, [x23, #0x698]
L0031  bl       BattleGlobalCfg::Init
L0032  ldr      x0, [x23]
L0033  ldr      w8, [x0, #0xe0]
L0034  cbnz     w8, L0037
L0035  bl       ext_00016
L0036  ldr      x0, [x23]
L0037  ldr      x8, [x0, #0xb8]
L0038  mov      w0, w21
L0039  mov      x1, xzr
L0040  ldr      x22, [x8, #0x18]
L0041  bl       FP::op_Implicit
L0042  mov      x1, x0
L0043  mov      x0, x22
L0044  mov      x2, xzr
L0045  bl       FP::op_Division
L0046  str      x0, [x19, #0x10]
L0047  strb     wzr, [x19, #0x50]
L0048  str      w21, [x19, #0x18]
L0049  strb     w20, [x19, #0xc0]
L0050  ldr      x0, [x23]
L0051  and      w8, w20, #0xff
L0052  cmp      w8, #2
L0053  mov      w8, #2
L0054  ldr      w9, [x0, #0xe0]
L0055  mov      w10, #4
L0056  csel     w20, w10, w8, eq
L0057  cbnz     w9, L0059
L0058  bl       ext_00016
L0059  mov      w0, w20
L0060  mov      x1, xzr
L0061  bl       FP::op_Implicit
L0062  str      x0, [x19, #0xc8]
L0063  str      wzr, [x19, #0xd0]
L0064  ldp      x19, x30, [sp, #0x30]
L0065  ldp      x21, x20, [sp, #0x20]
L0066  ldp      x23, x22, [sp, #0x10]
L0067  ldr      x24, [sp], #0x40
L0068  ret
L0069  bl       ext_00011

; 101069  BattleContext::AllocNextSkillGID()
L0000  ldr      w8, [x0, #0xac]
L0001  add      w9, w8, #1
L0002  str      w9, [x0, #0xac]
L0003  mov      w0, w8
L0004  ret

; 101070  BattleContext::SaveSnap()
L0000  ldr      x0, [x0, #0xb8]
L0001  cbz      x0, L0004
L0002  mov      x1, xzr
L0003  b        ProfilerSnapManager::SaveSnapToFile
L0004  ret

; 101071  BattleContext::get_IsPVPLevel()
L0000  ldr      x8, [x0, #0x78]
L0001  cbz      x8, L0006
L0002  ldr      w8, [x8, #0x68]
L0003  cmp      w8, #4
L0004  cset     w0, eq
L0005  ret
L0006  mov      w0, wzr
L0007  ret

; 101072  BattleContext::NeedMirrorByActorSide(caster)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      x19, x1
L0003  mov      x20, x0
L0004  mov      x0, x1
L0005  mov      x1, xzr
L0006  mov      x2, xzr
L0007  bl       ActorEntity::op_Equality
L0008  tbnz     w0, #0, L0028
L0009  ldr      x8, [x20, #0x78]
L0010  cbz      x8, L0021
L0011  ldr      w8, [x8, #0x68]
L0012  cmp      w8, #4
L0013  b.ne     L0021
L0014  cbz      x19, L0032
L0015  ldr      x8, [x19, #0x90]
L0016  cbz      x8, L0028
L0017  ldr      w8, [x8, #0x24]
L0018  cmp      w8, #2
L0019  cset     w0, eq
L0020  b        L0029
L0021  ldrb     w8, [x20, #0x50]
L0022  cbz      w8, L0028
L0023  cbz      x19, L0032
L0024  ldr      w8, [x19, #0x150]
L0025  cmp      w8, #4
L0026  cset     w0, gt
L0027  b        L0029
L0028  mov      w0, wzr
L0029  ldp      x19, x30, [sp, #0x10]
L0030  ldr      x20, [sp], #0x20
L0031  ret
L0032  bl       ext_00011

; 101073  BattleContext::NeedMirrorByActorForward(actor)
L0000  sub      sp, sp, #0x40
L0001  stp      x21, x20, [sp, #0x20]
L0002  stp      x19, x30, [sp, #0x30]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x8ad]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x8ad]
L0013  mov      x0, x19
L0014  mov      x1, xzr
L0015  mov      x2, xzr
L0016  bl       ActorEntity::op_Equality
L0017  tbz      w0, #0, L0020
L0018  mov      w0, wzr
L0019  b        L0047
L0020  ldrb     w8, [x20, #0x50]
L0021  cbz      w8, L0028
L0022  cbz      x19, L0052
L0023  ldr      w8, [x19, #0x150]
L0024  cmp      w8, #4
L0025  b.le     L0029
L0026  mov      w0, #1
L0027  b        L0047
L0028  cbz      x19, L0052
L0029  adrp     x20, ext_00001
L0030  ldr      x20, [x20, #0x698]
L0031  add      x8, sp, #8
L0032  mov      x0, x19
L0033  mov      x1, xzr
L0034  bl       ActorEntity::get_Forward
L0035  ldr      x0, [x20]
L0036  ldr      x19, [sp, #8]
L0037  ldr      w8, [x0, #0xe0]
L0038  cbnz     w8, L0040
L0039  bl       ext_00016
L0040  mov      w0, wzr
L0041  mov      x1, xzr
L0042  bl       FP::op_Implicit
L0043  mov      x1, x0
L0044  mov      x0, x19
L0045  mov      x2, xzr
L0046  bl       FP::op_LessThan
L0047  ldp      x19, x30, [sp, #0x30]
L0048  ldp      x21, x20, [sp, #0x20]
L0049  and      w0, w0, #1
L0050  add      sp, sp, #0x40
L0051  ret
L0052  bl       ext_00011

; 101074  BattleContext::GetLogicType()
L0000  ldr      x8, [x0, #0x78]
L0001  cbz      x8, L0004
L0002  ldr      w0, [x8, #0x68]
L0003  ret
L0004  mov      w0, wzr
L0005  ret

; 101075  BattleContext::GetChapterType()
L0000  ldr      x0, [x0, #0x78]
L0001  cbz      x0, L0004
L0002  mov      x1, xzr
L0003  b        BattleLevelLogic::GetChapterType
L0004  mov      w0, #1
L0005  ret

; 101076  BattleContext::IsSeasonChapterType()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  ldr      x0, [x0, #0x78]
L0003  cbz      x0, L0025
L0004  mov      x1, xzr
L0005  bl       BattleLevelLogic::GetChapterType
L0006  sub      w8, w0, #0xd
L0007  cmp      w8, #7
L0008  b.hi     L0025
L0009  adrp     x9, ext_00114
L0010  add      x9, x9, #0x7b8
L0011  adr      x10, L0016
L0012  ldrb     w11, [x9, x8]
L0013  add      x10, x10, x11, lsl #2
L0014  mov      w0, #1
L0015  br       x10
L0016  ldr      x8, [x19, #0x78]
L0017  cbz      x8, L0028
L0018  ldr      x8, [x8, #0x60]
L0019  cbz      x8, L0025
L0020  ldr      w8, [x8, #0x18]
L0021  cmp      w8, #0x10
L0022  b.ne     L0025
L0023  mov      w0, #1
L0024  b        L0026
L0025  mov      w0, wzr
L0026  ldp      x19, x30, [sp], #0x10
L0027  ret
L0028  bl       ext_00011

; 101077  BattleContext::IsSceneHaveWarSoul()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x38]
L0002  cbz      x0, L0006
L0003  mov      x1, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        PlayerManager::IsSceneHaveWarSoul
L0006  bl       ext_00011

; 101078  BattleContext::IsFirstPlayer(roleId)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      x20, x0
L0003  ldr      x0, [x0, #0x38]
L0004  cbz      x0, L0024
L0005  mov      x19, x1
L0006  mov      x1, xzr
L0007  bl       PlayerManager::GetPlayerCnt
L0008  cmp      w0, #2
L0009  b.lt     L0020
L0010  ldr      x0, [x20, #0x38]
L0011  cbz      x0, L0024
L0012  mov      w1, wzr
L0013  mov      x2, xzr
L0014  bl       PlayerManager::GetPlayerByIdx
L0015  cbz      x0, L0020
L0016  ldr      x8, [x0, #0x18]
L0017  cmp      x8, x19
L0018  cset     w0, eq
L0019  b        L0021
L0020  mov      w0, #1
L0021  ldp      x19, x30, [sp, #0x10]
L0022  ldr      x20, [sp], #0x20
L0023  ret
L0024  bl       ext_00011

; 101079  BattleContext::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x22, ext_00191
L0005  adrp     x21, ext_00191
L0006  ldrb     w8, [x20, #0x8ae]
L0007  ldr      x22, [x22, #0xb88]
L0008  ldr      x21, [x21, #0xb90]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xb88]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0xb90]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0x8ae]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  mov      x1, xzr
L0022  mov      x20, x0
L0023  bl       BuffMaxNumMgr::.ctor
L0024  str      x20, [x19, #0x80]
L0025  ldr      x0, [x21]
L0026  bl       ext_00004
L0027  mov      x20, x0
L0028  bl       EntityVisualFactory::.ctor
L0029  mov      w8, #1
L0030  str      x20, [x19, #0xa0]
L0031  str      w8, [x19, #0xac]
L0032  mov      x0, x19
L0033  ldp      x19, x30, [sp, #0x20]
L0034  ldp      x21, x20, [sp, #0x10]
L0035  mov      x1, xzr
L0036  ldr      x22, [sp], #0x30
L0037  b        ext_00015
