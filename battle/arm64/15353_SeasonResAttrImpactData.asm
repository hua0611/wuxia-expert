; 102869  SeasonResAttrImpactData::pack(destBuf, cutVer, stack)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xc04]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xc04]
L0012  cbz      x19, L0043
L0013  ldrb     w1, [x20, #0x10]
L0014  mov      x0, x19
L0015  mov      x2, xzr
L0016  bl       ext_00557
L0017  cbnz     w0, L0028
L0018  ldrh     w1, [x20, #0x12]
L0019  mov      x0, x19
L0020  mov      x2, xzr
L0021  bl       ext_00528
L0022  cbnz     w0, L0028
L0023  ldrb     w1, [x20, #0x14]
L0024  mov      x0, x19
L0025  mov      x2, xzr
L0026  bl       ext_00557
L0027  cbz      w0, L0031
L0028  ldp      x19, x30, [sp, #0x10]
L0029  ldp      x21, x20, [sp], #0x20
L0030  ret
L0031  adrp     x8, ext_00001
L0032  ldr      x8, [x8, #0x698]
L0033  ldr      x0, [x8]
L0034  ldr      w8, [x0, #0xe0]
L0035  cbnz     w8, L0037
L0036  bl       ext_00016
L0037  ldr      x1, [x20, #0x18]
L0038  mov      x0, x19
L0039  ldp      x19, x30, [sp, #0x10]
L0040  mov      x2, xzr
L0041  ldp      x21, x20, [sp], #0x20
L0042  b        ext_00563
L0043  bl       ext_00011

; 102870  SeasonResAttrImpactData::unpack(srcBuf, cutVer, stack)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  str      xzr, [sp, #8]
L0003  cbz      x1, L0030
L0004  mov      x20, x1
L0005  mov      x19, x0
L0006  add      x1, x0, #0x10
L0007  mov      x0, x20
L0008  mov      x2, xzr
L0009  bl       ext_00559
L0010  cbnz     w0, L0027
L0011  add      x1, x19, #0x12
L0012  mov      x0, x20
L0013  mov      x2, xzr
L0014  bl       ext_00562
L0015  cbnz     w0, L0027
L0016  add      x1, x19, #0x14
L0017  mov      x0, x20
L0018  mov      x2, xzr
L0019  bl       ext_00559
L0020  cbnz     w0, L0027
L0021  add      x1, sp, #8
L0022  mov      x0, x20
L0023  mov      x2, xzr
L0024  bl       ext_00564
L0025  ldr      x8, [sp, #8]
L0026  str      x8, [x19, #0x18]
L0027  ldp      x19, x30, [sp, #0x10]
L0028  ldr      x20, [sp], #0x20
L0029  ret
L0030  bl       ext_00011

; 102871  SeasonResAttrImpactData::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
