; 102782  HuiZhangSkillConfig::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00018
L0004  ldrb     w8, [x21, #0xbe2]
L0005  ldr      x20, [x20, #0xea8]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00018
L0009  ldr      x0, [x0, #0xea8]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xbe2]
L0013  mov      x0, x19
L0014  mov      x1, xzr
L0015  bl       ext_00015
L0016  ldr      x0, [x20]
L0017  mov      w1, #3
L0018  bl       ext_00007
L0019  str      x0, [x19, #0x18]
L0020  ldp      x19, x30, [sp, #0x10]
L0021  ldp      x21, x20, [sp], #0x20
L0022  ret

; 102783  HuiZhangSkillConfig::pack(destBuf, cutVer, stack)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0034
L0003  mov      x19, x1
L0004  ldr      w1, [x0, #0x10]
L0005  mov      x20, x0
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00560
L0009  cbnz     w0, L0031
L0010  mov      x21, xzr
L0011  ldr      x8, [x20, #0x18]
L0012  cbz      x8, L0034
L0013  ldr      w9, [x8, #0x18]
L0014  cmp      x21, x9
L0015  b.hs     L0035
L0016  add      x8, x8, x21, lsl #2
L0017  ldr      w1, [x8, #0x20]
L0018  mov      x0, x19
L0019  mov      x2, xzr
L0020  bl       ext_00560
L0021  cbnz     w0, L0031
L0022  add      x21, x21, #1
L0023  cmp      x21, #3
L0024  b.ne     L0011
L0025  ldr      w1, [x20, #0x20]
L0026  mov      x0, x19
L0027  ldp      x19, x30, [sp, #0x10]
L0028  mov      x2, xzr
L0029  ldp      x21, x20, [sp], #0x20
L0030  b        ext_00560
L0031  ldp      x19, x30, [sp, #0x10]
L0032  ldp      x21, x20, [sp], #0x20
L0033  ret
L0034  bl       ext_00011
L0035  bl       ext_00012

; 102784  HuiZhangSkillConfig::unpack(srcBuf, cutVer, stack)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  cbz      x1, L0038
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  add      x1, x0, #0x10
L0007  mov      x0, x19
L0008  mov      x2, xzr
L0009  bl       ext_00561
L0010  cbnz     w0, L0034
L0011  mov      x21, xzr
L0012  mov      w22, #0x20
L0013  ldr      x8, [x20, #0x18]
L0014  cbz      x8, L0038
L0015  ldr      w9, [x8, #0x18]
L0016  cmp      x21, x9
L0017  b.hs     L0039
L0018  add      x1, x8, x22
L0019  mov      x0, x19
L0020  mov      x2, xzr
L0021  bl       ext_00561
L0022  cbnz     w0, L0034
L0023  add      x21, x21, #1
L0024  cmp      x21, #3
L0025  add      x22, x22, #4
L0026  b.ne     L0013
L0027  add      x1, x20, #0x20
L0028  mov      x0, x19
L0029  ldp      x19, x30, [sp, #0x20]
L0030  ldp      x21, x20, [sp, #0x10]
L0031  mov      x2, xzr
L0032  ldr      x22, [sp], #0x30
L0033  b        ext_00561
L0034  ldp      x19, x30, [sp, #0x20]
L0035  ldp      x21, x20, [sp, #0x10]
L0036  ldr      x22, [sp], #0x30
L0037  ret
L0038  bl       ext_00011
L0039  bl       ext_00012
