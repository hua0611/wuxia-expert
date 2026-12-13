; 101049  BattleCacheMetaData::AddPrefabPath(path)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x8a6]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00017
L0008  ldr      x0, [x0, #0xf60]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x8a6]
L0012  mov      x0, x19
L0013  mov      x1, xzr
L0014  bl       ext_00326
L0015  tbz      w0, #0, L0019
L0016  ldp      x19, x30, [sp, #0x10]
L0017  ldp      x21, x20, [sp], #0x20
L0018  ret
L0019  ldr      x0, [x20, #0x10]
L0020  cbz      x0, L0028
L0021  adrp     x8, ext_00017
L0022  ldr      x8, [x8, #0xf60]
L0023  mov      x1, x19
L0024  ldp      x19, x30, [sp, #0x10]
L0025  ldr      x2, [x8]
L0026  ldp      x21, x20, [sp], #0x20
L0027  b        ext_00437
L0028  bl       ext_00011

; 101050  BattleCacheMetaData::AddSound(soundId)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x8a7]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0xc68]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x8a7]
L0012  cmp      w19, #1
L0013  b.lt     L0023
L0014  ldr      x0, [x20, #0x18]
L0015  cbz      x0, L0026
L0016  adrp     x8, ext_00023
L0017  ldr      x8, [x8, #0xc68]
L0018  mov      w1, w19
L0019  ldp      x19, x30, [sp, #0x10]
L0020  ldr      x2, [x8]
L0021  ldp      x21, x20, [sp], #0x20
L0022  b        ext_00083
L0023  ldp      x19, x30, [sp, #0x10]
L0024  ldp      x21, x20, [sp], #0x20
L0025  ret
L0026  bl       ext_00011

; 101051  BattleCacheMetaData::AddIconName(name)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x8a8]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00017
L0008  ldr      x0, [x0, #0xf60]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x8a8]
L0012  mov      x0, x19
L0013  mov      x1, xzr
L0014  bl       ext_00326
L0015  tbz      w0, #0, L0019
L0016  ldp      x19, x30, [sp, #0x10]
L0017  ldp      x21, x20, [sp], #0x20
L0018  ret
L0019  ldr      x0, [x20, #0x20]
L0020  cbz      x0, L0028
L0021  adrp     x8, ext_00017
L0022  ldr      x8, [x8, #0xf60]
L0023  mov      x1, x19
L0024  ldp      x19, x30, [sp, #0x10]
L0025  ldr      x2, [x8]
L0026  ldp      x21, x20, [sp], #0x20
L0027  b        ext_00437
L0028  bl       ext_00011

; 101052  BattleCacheMetaData::.ctor()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  adrp     x22, ext_00017
L0006  adrp     x21, ext_00017
L0007  adrp     x24, ext_00023
L0008  adrp     x23, ext_00023
L0009  ldrb     w8, [x20, #0x8a9]
L0010  ldr      x22, [x22, #0xee0]
L0011  ldr      x21, [x21, #0xee8]
L0012  ldr      x24, [x24, #0x9c0]
L0013  ldr      x23, [x23, #0xb10]
L0014  mov      x19, x0
L0015  tbnz     w8, #0, L0030
L0016  adrp     x0, ext_00017
L0017  ldr      x0, [x0, #0xee8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00023
L0020  ldr      x0, [x0, #0xb10]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00023
L0023  ldr      x0, [x0, #0x9c0]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00017
L0026  ldr      x0, [x0, #0xee0]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x20, #0x8a9]
L0030  ldr      x0, [x22]
L0031  bl       ext_00004
L0032  ldr      x1, [x21]
L0033  mov      x20, x0
L0034  bl       ext_00438
L0035  str      x20, [x19, #0x10]
L0036  ldr      x0, [x24]
L0037  bl       ext_00004
L0038  ldr      x1, [x23]
L0039  mov      x20, x0
L0040  bl       ext_00096
L0041  str      x20, [x19, #0x18]
L0042  ldr      x0, [x22]
L0043  bl       ext_00004
L0044  ldr      x1, [x21]
L0045  mov      x20, x0
L0046  bl       ext_00438
L0047  str      x20, [x19, #0x20]
L0048  mov      x0, x19
L0049  ldp      x19, x30, [sp, #0x30]
L0050  ldp      x21, x20, [sp, #0x20]
L0051  ldp      x23, x22, [sp, #0x10]
L0052  mov      x1, xzr
L0053  ldr      x24, [sp], #0x40
L0054  b        ext_00015
