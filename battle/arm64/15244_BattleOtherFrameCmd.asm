; 102590  BattleOtherFrameCmd::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00184
L0004  ldrb     w8, [x21, #0xbb0]
L0005  ldr      x20, [x20, #0x358]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00184
L0009  ldr      x0, [x0, #0x358]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xbb0]
L0013  mov      x0, x19
L0014  mov      x1, xzr
L0015  bl       ext_00015
L0016  ldr      x0, [x20]
L0017  bl       ext_00004
L0018  mov      x20, x0
L0019  bl       BattleFrameCmd::.ctor
L0020  str      x20, [x19, #0x18]
L0021  ldp      x19, x30, [sp, #0x10]
L0022  ldp      x21, x20, [sp], #0x20
L0023  ret

; 102591  BattleOtherFrameCmd::pack(destBuf, cutVer, stack)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0020
L0003  mov      x19, x1
L0004  ldr      w1, [x0, #0x10]
L0005  mov      x20, x0
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00558
L0009  cbz      w0, L0013
L0010  ldp      x19, x30, [sp, #0x10]
L0011  ldr      x20, [sp], #0x20
L0012  ret
L0013  ldr      x0, [x20, #0x18]
L0014  cbz      x0, L0020
L0015  mov      x1, x19
L0016  ldp      x19, x30, [sp, #0x10]
L0017  mov      w2, #1
L0018  ldr      x20, [sp], #0x20
L0019  b        BattleFrameCmd::pack
L0020  bl       ext_00011

; 102592  BattleOtherFrameCmd::unpack(srcBuf, cutVer, stack)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0020
L0003  mov      x19, x1
L0004  mov      x20, x0
L0005  add      x1, x0, #0x10
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00373
L0009  cbz      w0, L0013
L0010  ldp      x19, x30, [sp, #0x10]
L0011  ldr      x20, [sp], #0x20
L0012  ret
L0013  ldr      x0, [x20, #0x18]
L0014  cbz      x0, L0020
L0015  mov      x1, x19
L0016  ldp      x19, x30, [sp, #0x10]
L0017  mov      w2, #1
L0018  ldr      x20, [sp], #0x20
L0019  b        BattleFrameCmd::unpack
L0020  bl       ext_00011
