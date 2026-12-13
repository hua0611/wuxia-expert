; 102579  BattleFrameCmd::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00184
L0004  ldrb     w8, [x21, #0xbae]
L0005  ldr      x20, [x20, #0x738]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00184
L0009  ldr      x0, [x0, #0x738]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xbae]
L0013  mov      x0, x19
L0014  mov      x1, xzr
L0015  bl       ext_00015
L0016  ldr      x0, [x20]
L0017  bl       ext_00004
L0018  mov      x1, xzr
L0019  mov      x20, x0
L0020  bl       ext_00015
L0021  str      x20, [x19, #0x18]
L0022  ldp      x19, x30, [sp, #0x10]
L0023  ldp      x21, x20, [sp], #0x20
L0024  ret

; 102580  BattleFrameCmd::create()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x18]
L0002  cbz      x8, L0007
L0003  ldrb     w1, [x0, #0x10]
L0004  mov      x0, x8
L0005  ldr      x30, [sp], #0x10
L0006  b        BattleFrameData::create
L0007  bl       ext_00011

; 102581  BattleFrameCmd::CopyTo(other)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xbaf]
L0004  mov      x20, x1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00184
L0008  ldr      x0, [x0, #0x358]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xbaf]
L0012  ldr      x21, [x20]
L0013  cbnz     x21, L0022
L0014  adrp     x8, ext_00184
L0015  ldr      x8, [x8, #0x358]
L0016  ldr      x0, [x8]
L0017  bl       ext_00004
L0018  mov      x21, x0
L0019  bl       BattleFrameCmd::.ctor
L0020  str      x21, [x20]
L0021  cbz      x21, L0035
L0022  ldrb     w8, [x19, #0x10]
L0023  add      x2, x21, #0x18
L0024  strb     w8, [x21, #0x10]
L0025  ldr      x0, [x19, #0x18]
L0026  cbz      x0, L0031
L0027  ldrb     w1, [x19, #0x10]
L0028  ldp      x19, x30, [sp, #0x10]
L0029  ldp      x21, x20, [sp], #0x20
L0030  b        BattleFrameData::CopyTo
L0031  str      xzr, [x2]
L0032  ldp      x19, x30, [sp, #0x10]
L0033  ldp      x21, x20, [sp], #0x20
L0034  ret
L0035  bl       ext_00011

; 102582  BattleFrameCmd::pack(destBuf, cutVer, stack)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0021
L0003  mov      x19, x1
L0004  ldrb     w1, [x0, #0x10]
L0005  mov      x20, x0
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00557
L0009  cbz      w0, L0013
L0010  ldp      x19, x30, [sp, #0x10]
L0011  ldr      x20, [sp], #0x20
L0012  ret
L0013  ldr      x0, [x20, #0x18]
L0014  cbz      x0, L0021
L0015  ldrb     w1, [x20, #0x10]
L0016  mov      x2, x19
L0017  ldp      x19, x30, [sp, #0x10]
L0018  mov      w3, #1
L0019  ldr      x20, [sp], #0x20
L0020  b        BattleFrameData::pack
L0021  bl       ext_00011

; 102583  BattleFrameCmd::unpack(srcBuf, cutVer, stack)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0022
L0003  add      x20, x0, #0x10
L0004  mov      x19, x1
L0005  mov      x21, x0
L0006  mov      x0, x1
L0007  mov      x1, x20
L0008  mov      x2, xzr
L0009  bl       ext_00559
L0010  cbz      w0, L0014
L0011  ldp      x19, x30, [sp, #0x10]
L0012  ldp      x21, x20, [sp], #0x20
L0013  ret
L0014  ldr      x0, [x21, #0x18]
L0015  cbz      x0, L0022
L0016  ldrb     w1, [x20]
L0017  mov      x2, x19
L0018  ldp      x19, x30, [sp, #0x10]
L0019  mov      w3, #1
L0020  ldp      x21, x20, [sp], #0x20
L0021  b        BattleFrameData::unpack
L0022  bl       ext_00011
