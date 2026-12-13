; 102305  BattleGmMgr::OnInit()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00184
L0004  ldrb     w8, [x20, #0xb41]
L0005  ldr      x21, [x21, #0x2a0]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00184
L0009  ldr      x0, [x0, #0x2a0]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xb41]
L0013  ldr      x0, [x21]
L0014  bl       ext_00004
L0015  mov      x1, xzr
L0016  mov      x20, x0
L0017  bl       ext_00015
L0018  str      x20, [x19, #0x28]
L0019  cbz      x20, L0024
L0020  ldp      x19, x30, [sp, #0x10]
L0021  mov      w0, #1
L0022  ldp      x21, x20, [sp], #0x20
L0023  ret
L0024  bl       ext_00011

; 102306  BattleGmMgr::.ctor()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  adrp     x24, ext_00184
L0006  adrp     x20, ext_00184
L0007  adrp     x22, ext_00018
L0008  adrp     x21, ext_00018
L0009  ldrb     w8, [x23, #0xb42]
L0010  ldr      x24, [x24, #0x2a8]
L0011  ldr      x20, [x20, #0x2b0]
L0012  ldr      x22, [x22, #0xf18]
L0013  ldr      x21, [x21, #0xf20]
L0014  mov      x19, x0
L0015  tbnz     w8, #0, L0030
L0016  adrp     x0, ext_00184
L0017  ldr      x0, [x0, #0x2b0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00184
L0020  ldr      x0, [x0, #0x2a8]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00018
L0023  ldr      x0, [x0, #0xf20]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00018
L0026  ldr      x0, [x0, #0xf18]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x23, #0xb42]
L0030  ldr      x0, [x24]
L0031  bl       ext_00004
L0032  ldr      x1, [x20]
L0033  mov      x20, x0
L0034  bl       ext_00056
L0035  str      x20, [x19, #0x18]
L0036  ldr      x0, [x22]
L0037  bl       ext_00004
L0038  ldr      x1, [x21]
L0039  mov      x20, x0
L0040  bl       ext_00055
L0041  str      x20, [x19, #0x20]
L0042  mov      x0, x19
L0043  ldp      x19, x30, [sp, #0x30]
L0044  ldp      x21, x20, [sp, #0x20]
L0045  ldp      x23, x22, [sp, #0x10]
L0046  mov      x1, xzr
L0047  ldr      x24, [sp], #0x40
L0048  b        BattleSystem::.ctor
