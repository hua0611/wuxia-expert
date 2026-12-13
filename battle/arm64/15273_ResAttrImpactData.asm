; 102683  ResAttrImpactData::pack(destBuf, cutVer, stack)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xbc5]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xbc5]
L0012  cbz      x19, L0038
L0013  ldrh     w1, [x20, #0x10]
L0014  mov      x0, x19
L0015  mov      x2, xzr
L0016  bl       ext_00528
L0017  cbnz     w0, L0023
L0018  ldrb     w1, [x20, #0x12]
L0019  mov      x0, x19
L0020  mov      x2, xzr
L0021  bl       ext_00557
L0022  cbz      w0, L0026
L0023  ldp      x19, x30, [sp, #0x10]
L0024  ldp      x21, x20, [sp], #0x20
L0025  ret
L0026  adrp     x8, ext_00001
L0027  ldr      x8, [x8, #0x698]
L0028  ldr      x0, [x8]
L0029  ldr      w8, [x0, #0xe0]
L0030  cbnz     w8, L0032
L0031  bl       ext_00016
L0032  ldr      x1, [x20, #0x18]
L0033  mov      x0, x19
L0034  ldp      x19, x30, [sp, #0x10]
L0035  mov      x2, xzr
L0036  ldp      x21, x20, [sp], #0x20
L0037  b        ext_00563
L0038  bl       ext_00011

; 102684  ResAttrImpactData::unpack(srcBuf, cutVer, stack)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  str      xzr, [sp, #8]
L0003  cbz      x1, L0025
L0004  mov      x20, x1
L0005  mov      x19, x0
L0006  add      x1, x0, #0x10
L0007  mov      x0, x20
L0008  mov      x2, xzr
L0009  bl       ext_00562
L0010  cbnz     w0, L0022
L0011  add      x1, x19, #0x12
L0012  mov      x0, x20
L0013  mov      x2, xzr
L0014  bl       ext_00559
L0015  cbnz     w0, L0022
L0016  add      x1, sp, #8
L0017  mov      x0, x20
L0018  mov      x2, xzr
L0019  bl       ext_00564
L0020  ldr      x8, [sp, #8]
L0021  str      x8, [x19, #0x18]
L0022  ldp      x19, x30, [sp, #0x10]
L0023  ldr      x20, [sp], #0x20
L0024  ret
L0025  bl       ext_00011

; 102685  ResAttrImpactData::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
