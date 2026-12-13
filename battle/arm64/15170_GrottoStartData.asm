; 102210  GrottoStartData::AddToFabaoList(count, array)
L0000  ldr      x3, [x0, #0x18]
L0001  b        GrottoStartData::AddToList

; 102211  GrottoStartData::AddToBuffList(count, array)
L0000  ldr      x3, [x0, #0x20]
L0001  b        GrottoStartData::AddToList

; 102212  GrottoStartData::AddToHeroBuffList(count, array)
L0000  ldr      x3, [x0, #0x28]
L0001  b        GrottoStartData::AddToList

; 102213  GrottoStartData::AddToList(count, array, list)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0xb17]
L0006  mov      x19, x3
L0007  mov      x20, x2
L0008  mov      w21, w1
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xa58]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x22, #0xb17]
L0015  cmp      w21, #1
L0016  b.lt     L0051
L0017  cbz      x20, L0056
L0018  adrp     x23, ext_00001
L0019  ldr      x23, [x23, #0xa58]
L0020  mov      x22, xzr
L0021  mov      w21, w21
L0022  add      x24, x20, #0x20
L0023  ldr      w8, [x20, #0x18]
L0024  cmp      x22, x8
L0025  b.hs     L0057
L0026  cbz      x19, L0056
L0027  ldr      w10, [x19, #0x1c]
L0028  ldr      w1, [x24, x22, lsl #2]
L0029  ldr      x8, [x19, #0x10]
L0030  ldr      x9, [x23]
L0031  add      w10, w10, #1
L0032  str      w10, [x19, #0x1c]
L0033  cbz      x8, L0056
L0034  ldrsw    x10, [x19, #0x18]
L0035  ldr      w11, [x8, #0x18]
L0036  cmp      w10, w11
L0037  b.hs     L0043
L0038  add      w9, w10, #1
L0039  add      x8, x8, x10, lsl #2
L0040  str      w9, [x19, #0x18]
L0041  str      w1, [x8, #0x20]
L0042  b        L0048
L0043  ldr      x8, [x9, #0x20]
L0044  mov      x0, x19
L0045  ldr      x8, [x8, #0xc0]
L0046  ldr      x2, [x8, #0x70]
L0047  bl       ext_00037
L0048  add      x22, x22, #1
L0049  cmp      x21, x22
L0050  b.ne     L0023
L0051  ldp      x19, x30, [sp, #0x30]
L0052  ldp      x21, x20, [sp, #0x20]
L0053  ldp      x23, x22, [sp, #0x10]
L0054  ldr      x24, [sp], #0x40
L0055  ret
L0056  bl       ext_00011
L0057  bl       ext_00012

; 102214  GrottoStartData::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x22, ext_00001
L0005  adrp     x21, ext_00001
L0006  ldrb     w8, [x20, #0xb18]
L0007  ldr      x22, [x22, #0xa70]
L0008  ldr      x21, [x21, #0xe28]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xe28]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xa70]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0xb18]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x1, [x21]
L0022  mov      x20, x0
L0023  bl       ext_00107
L0024  str      x20, [x19, #0x18]
L0025  ldr      x0, [x22]
L0026  bl       ext_00004
L0027  ldr      x1, [x21]
L0028  mov      x20, x0
L0029  bl       ext_00107
L0030  str      x20, [x19, #0x20]
L0031  ldr      x0, [x22]
L0032  bl       ext_00004
L0033  ldr      x1, [x21]
L0034  mov      x20, x0
L0035  bl       ext_00107
L0036  str      x20, [x19, #0x28]
L0037  mov      x0, x19
L0038  ldp      x19, x30, [sp, #0x20]
L0039  ldp      x21, x20, [sp, #0x10]
L0040  mov      x1, xzr
L0041  ldr      x22, [sp], #0x30
L0042  b        ext_00015
