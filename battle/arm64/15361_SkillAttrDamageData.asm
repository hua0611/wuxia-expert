; 102884  SkillAttrDamageData::pack(destBuf, cutVer, stack)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xc0a]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xc0a]
L0012  cbz      x19, L0051
L0013  ldr      w1, [x20, #0x10]
L0014  mov      x0, x19
L0015  mov      x2, xzr
L0016  bl       ext_00560
L0017  cbnz     w0, L0038
L0018  adrp     x21, ext_00001
L0019  ldr      x21, [x21, #0x698]
L0020  ldr      x0, [x21]
L0021  ldr      w8, [x0, #0xe0]
L0022  cbnz     w8, L0024
L0023  bl       ext_00016
L0024  ldr      x1, [x20, #0x18]
L0025  mov      x0, x19
L0026  mov      x2, xzr
L0027  bl       ext_00563
L0028  cbnz     w0, L0038
L0029  ldr      x0, [x21]
L0030  ldr      w8, [x0, #0xe0]
L0031  cbnz     w8, L0033
L0032  bl       ext_00016
L0033  ldr      x1, [x20, #0x20]
L0034  mov      x0, x19
L0035  mov      x2, xzr
L0036  bl       ext_00563
L0037  cbz      w0, L0041
L0038  ldp      x19, x30, [sp, #0x10]
L0039  ldp      x21, x20, [sp], #0x20
L0040  ret
L0041  ldr      x0, [x21]
L0042  ldr      w8, [x0, #0xe0]
L0043  cbnz     w8, L0045
L0044  bl       ext_00016
L0045  ldr      x1, [x20, #0x28]
L0046  mov      x0, x19
L0047  ldp      x19, x30, [sp, #0x10]
L0048  mov      x2, xzr
L0049  ldp      x21, x20, [sp], #0x20
L0050  b        ext_00563
L0051  bl       ext_00011

; 102885  SkillAttrDamageData::unpack(srcBuf, cutVer, stack)
L0000  sub      sp, sp, #0x30
L0001  stp      x20, xzr, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  stp      xzr, xzr, [sp]
L0004  cbz      x1, L0036
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  add      x1, x0, #0x10
L0008  mov      x0, x20
L0009  mov      x2, xzr
L0010  bl       ext_00561
L0011  cbnz     w0, L0032
L0012  add      x1, sp, #0x18
L0013  mov      x0, x20
L0014  mov      x2, xzr
L0015  bl       ext_00564
L0016  ldr      x8, [sp, #0x18]
L0017  str      x8, [x19, #0x18]
L0018  cbnz     w0, L0032
L0019  add      x1, sp, #8
L0020  mov      x0, x20
L0021  mov      x2, xzr
L0022  bl       ext_00564
L0023  ldr      x8, [sp, #8]
L0024  str      x8, [x19, #0x20]
L0025  cbnz     w0, L0032
L0026  mov      x1, sp
L0027  mov      x0, x20
L0028  mov      x2, xzr
L0029  bl       ext_00564
L0030  ldr      x8, [sp]
L0031  str      x8, [x19, #0x28]
L0032  ldp      x19, x30, [sp, #0x20]
L0033  ldr      x20, [sp, #0x10]
L0034  add      sp, sp, #0x30
L0035  ret
L0036  bl       ext_00011

; 102886  SkillAttrDamageData::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
