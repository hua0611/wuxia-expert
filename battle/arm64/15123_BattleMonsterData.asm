; 101821  BattleMonsterData::get_BossLostHp()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x23, ext_00001
L0005  ldrb     w8, [x20, #0xa36]
L0006  ldr      x23, [x23, #0xa50]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xa50]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xa36]
L0014  ldr      x0, [x23]
L0015  ldp      x22, x21, [x19, #0x28]
L0016  ldp      x20, x19, [x19, #0x18]
L0017  ldr      w8, [x0, #0xe0]
L0018  cbnz     w8, L0020
L0019  bl       ext_00016
L0020  mov      x0, x22
L0021  mov      x1, x21
L0022  mov      x2, x20
L0023  mov      x3, x19
L0024  mov      x4, xzr
L0025  bl       Int128::op_Subtraction
L0026  mov      x19, x0
L0027  mov      x20, x1
L0028  mov      w0, wzr
L0029  mov      x1, xzr
L0030  bl       Int128::op_Implicit
L0031  mov      x2, x0
L0032  mov      x3, x1
L0033  mov      x0, x19
L0034  mov      x1, x20
L0035  mov      x4, xzr
L0036  bl       Int128::op_GreaterThan
L0037  tbnz     w0, #0, L0047
L0038  ldr      x0, [x23]
L0039  ldr      w8, [x0, #0xe0]
L0040  cbnz     w8, L0042
L0041  bl       ext_00016
L0042  mov      w0, wzr
L0043  mov      x1, xzr
L0044  bl       Int128::op_Implicit
L0045  mov      x19, x0
L0046  mov      x20, x1
L0047  mov      x0, x19
L0048  mov      x1, x20
L0049  ldp      x19, x30, [sp, #0x20]
L0050  ldp      x21, x20, [sp, #0x10]
L0051  ldp      x23, x22, [sp], #0x30
L0052  ret

; 101822  BattleMonsterData::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
