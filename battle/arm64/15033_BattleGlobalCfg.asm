; 101143  BattleGlobalCfg::Init()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00001
L0004  ldrb     w8, [x20, #0x8dd]
L0005  ldr      x21, [x21, #0x9b8]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x9b8]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0x8dd]
L0016  ldr      x0, [x21]
L0017  bl       ext_00030
L0018  cbz      x0, L0042
L0019  adrp     x20, ext_00001
L0020  ldr      x20, [x20, #0x698]
L0021  mov      w1, #0x1fa
L0022  bl       ParamConfigMgr::GetFloatParam
L0023  str      x0, [x19, #0x10]
L0024  ldr      x0, [x20]
L0025  ldr      w8, [x0, #0xe0]
L0026  cbnz     w8, L0029
L0027  bl       ext_00016
L0028  ldr      x0, [x20]
L0029  ldr      x8, [x0, #0xb8]
L0030  mov      w0, #0xa
L0031  mov      x1, xzr
L0032  ldr      x20, [x8, #0x18]
L0033  bl       FP::op_Implicit
L0034  mov      x1, x0
L0035  mov      x0, x20
L0036  mov      x2, xzr
L0037  bl       FP::op_Multiply
L0038  str      x0, [x19, #0x10]
L0039  ldp      x19, x30, [sp, #0x10]
L0040  ldp      x21, x20, [sp], #0x20
L0041  ret
L0042  bl       ext_00011

; 101144  BattleGlobalCfg::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00191
L0004  ldrb     w8, [x20, #0x8de]
L0005  ldr      x21, [x21, #0xce8]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0xce8]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0x8de]
L0013  ldr      x1, [x21]
L0014  mov      x0, x19
L0015  ldp      x19, x30, [sp, #0x10]
L0016  ldp      x21, x20, [sp], #0x20
L0017  b        ext_00167
