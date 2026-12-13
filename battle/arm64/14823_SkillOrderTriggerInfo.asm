; 99994  SkillOrderTriggerInfo::GetNext()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x9, [x0, #0x18]
L0002  cbz      x9, L0031
L0003  ldr      w8, [x0, #0x10]
L0004  ldr      w10, [x9, #0x18]
L0005  cmp      w8, w10
L0006  b.hs     L0032
L0007  sxtw     x10, w8
L0008  add      x9, x9, x10, lsl #3
L0009  ldr      x9, [x9, #0x20]
L0010  cbz      x9, L0031
L0011  ldr      w10, [x9, #0x1c]
L0012  ldr      w9, [x0, #0x20]
L0013  cmp      w10, #1
L0014  csinc    w10, w10, wzr, gt
L0015  cmp      w9, w10
L0016  b.lt     L0021
L0017  mov      w9, wzr
L0018  add      w8, w8, #1
L0019  str      w8, [x0, #0x10]
L0020  str      wzr, [x0, #0x20]
L0021  ldr      w10, [x0, #0x14]
L0022  add      w9, w9, #1
L0023  str      w9, [x0, #0x20]
L0024  cmp      w8, w10
L0025  b.lt     L0028
L0026  mov      w8, wzr
L0027  str      wzr, [x0, #0x10]
L0028  mov      w0, w8
L0029  ldr      x30, [sp], #0x10
L0030  ret
L0031  bl       ext_00011
L0032  bl       ext_00012

; 99995  SkillOrderTriggerInfo::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
