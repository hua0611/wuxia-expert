; 101086  BattleCoreMgr::IsDebugMode()
L0000  mov      w0, wzr
L0001  ret

; 101087  BattleCoreMgr::CreateContext(fps, randSeed, skipFrameMode)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x23, ext_00001
L0005  ldrb     w8, [x22, #0x8af]
L0006  ldr      x23, [x23, #0xa00]
L0007  mov      w19, w2
L0008  mov      w20, w1
L0009  mov      w21, w0
L0010  tbnz     w8, #0, L0016
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xa00]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x22, #0x8af]
L0016  ldr      x0, [x23]
L0017  bl       ext_00004
L0018  mov      x22, x0
L0019  bl       BattleContext::.ctor
L0020  cbz      x22, L0031
L0021  mov      x0, x22
L0022  mov      w1, w21
L0023  mov      w2, w20
L0024  mov      w3, w19
L0025  bl       BattleContext::Init
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  mov      x0, x22
L0029  ldp      x23, x22, [sp], #0x30
L0030  ret
L0031  bl       ext_00011

; 101088  BattleCoreMgr::CreateBattle(context)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00191
L0004  ldrb     w8, [x20, #0x8b0]
L0005  ldr      x21, [x21, #0xb98]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0xb98]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0x8b0]
L0013  ldr      x0, [x21]
L0014  bl       ext_00004
L0015  mov      x1, x19
L0016  mov      x20, x0
L0017  bl       Battle::.ctor
L0018  cbz      x20, L0030
L0019  mov      x0, x20
L0020  bl       Battle::Create
L0021  tbz      w0, #0, L0025
L0022  cbz      x19, L0030
L0023  str      x20, [x19, #0x28]
L0024  b        L0026
L0025  mov      x20, xzr
L0026  ldp      x19, x30, [sp, #0x10]
L0027  mov      x0, x20
L0028  ldp      x21, x20, [sp], #0x20
L0029  ret
L0030  bl       ext_00011

; 101089  BattleCoreMgr::DestroyBattle(battle)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x8b1]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00191
L0007  ldr      x0, [x0, #0xba0]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xba8]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0x8b1]
L0014  cbz      x19, L0034
L0015  adrp     x20, ext_00191
L0016  ldr      x20, [x20, #0xba0]
L0017  mov      x0, x19
L0018  bl       Battle::Destroy
L0019  ldr      x0, [x20]
L0020  bl       ext_00030
L0021  cbz      x0, L0034
L0022  adrp     x19, ext_00191
L0023  ldr      x19, [x19, #0xba8]
L0024  mov      x1, xzr
L0025  bl       FMemPoolMgr::ClearAllPool
L0026  ldr      x0, [x19]
L0027  ldr      w8, [x0, #0xe0]
L0028  cbnz     w8, L0030
L0029  bl       ext_00016
L0030  ldp      x19, x30, [sp, #0x10]
L0031  mov      x0, xzr
L0032  ldr      x20, [sp], #0x20
L0033  b        SkillRepeatMgr::Clear
L0034  bl       ext_00011

; 101090  BattleCoreMgr::RegDriver(driver)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x929]
L0004  mov      x19, x0
L0005  cbnz     w8, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xa00]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x929]
L0011  adrp     x8, ext_00001
L0012  ldr      x8, [x8, #0xa00]
L0013  ldr      x8, [x8]
L0014  ldr      x8, [x8, #0xb8]
L0015  str      x19, [x8]
L0016  ldp      x19, x30, [sp, #0x10]
L0017  ldr      x20, [sp], #0x20
L0018  ret

; 101091  BattleCoreMgr::GetBattleVersion()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x19, #0x8b2]
L0005  ldr      x20, [x20, #0x9b8]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x9b8]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x19, #0x8b2]
L0012  ldr      x0, [x20]
L0013  bl       ext_00030
L0014  cbz      x0, L0019
L0015  ldp      x19, x30, [sp, #0x10]
L0016  mov      w1, #0x1f4
L0017  ldr      x20, [sp], #0x20
L0018  b        ParamConfigMgr::GetIntParam
L0019  bl       ext_00011
