; 102947  WarPartnerLinkSkillConfig::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x21, ext_00018
L0005  adrp     x20, ext_00137
L0006  ldrb     w8, [x22, #0xc1c]
L0007  ldr      x21, [x21, #0xea8]
L0008  ldr      x20, [x20, #0x410]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00018
L0012  ldr      x0, [x0, #0xea8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00137
L0015  ldr      x0, [x0, #0x410]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x22, #0xc1c]
L0019  mov      x0, x19
L0020  mov      x1, xzr
L0021  bl       ext_00015
L0022  ldr      x0, [x21]
L0023  mov      w1, #4
L0024  bl       ext_00007
L0025  str      x0, [x19, #0x20]
L0026  ldr      x0, [x20]
L0027  mov      w1, #4
L0028  bl       ext_00007
L0029  str      x0, [x19, #0x28]
L0030  ldp      x19, x30, [sp, #0x20]
L0031  ldp      x21, x20, [sp, #0x10]
L0032  ldr      x22, [sp], #0x30
L0033  ret

; 102948  WarPartnerLinkSkillConfig::pack(destBuf, cutVer, stack)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0053
L0003  mov      x19, x1
L0004  ldr      w1, [x0, #0x10]
L0005  mov      x20, x0
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00560
L0009  cbnz     w0, L0050
L0010  ldr      w1, [x20, #0x14]
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00560
L0014  cbnz     w0, L0050
L0015  ldr      w1, [x20, #0x18]
L0016  mov      x0, x19
L0017  mov      x2, xzr
L0018  bl       ext_00560
L0019  cbnz     w0, L0050
L0020  mov      x21, xzr
L0021  ldr      x8, [x20, #0x20]
L0022  cbz      x8, L0053
L0023  ldr      w9, [x8, #0x18]
L0024  cmp      x21, x9
L0025  b.hs     L0054
L0026  add      x8, x8, x21, lsl #2
L0027  ldr      w1, [x8, #0x20]
L0028  mov      x0, x19
L0029  mov      x2, xzr
L0030  bl       ext_00560
L0031  cbnz     w0, L0050
L0032  add      x21, x21, #1
L0033  cmp      x21, #4
L0034  b.ne     L0021
L0035  mov      x21, xzr
L0036  ldr      x8, [x20, #0x28]
L0037  cbz      x8, L0053
L0038  ldr      w9, [x8, #0x18]
L0039  cmp      x21, x9
L0040  b.hs     L0054
L0041  add      x8, x8, x21, lsl #2
L0042  ldr      w1, [x8, #0x20]
L0043  mov      x0, x19
L0044  mov      x2, xzr
L0045  bl       ext_00558
L0046  cbnz     w0, L0050
L0047  add      x21, x21, #1
L0048  cmp      x21, #4
L0049  b.ne     L0036
L0050  ldp      x19, x30, [sp, #0x10]
L0051  ldp      x21, x20, [sp], #0x20
L0052  ret
L0053  bl       ext_00011
L0054  bl       ext_00012

; 102949  WarPartnerLinkSkillConfig::unpack(srcBuf, cutVer, stack)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  cbz      x1, L0057
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  add      x1, x0, #0x10
L0007  mov      x0, x19
L0008  mov      x2, xzr
L0009  bl       ext_00561
L0010  cbnz     w0, L0053
L0011  add      x1, x20, #0x14
L0012  mov      x0, x19
L0013  mov      x2, xzr
L0014  bl       ext_00561
L0015  cbnz     w0, L0053
L0016  add      x1, x20, #0x18
L0017  mov      x0, x19
L0018  mov      x2, xzr
L0019  bl       ext_00561
L0020  cbnz     w0, L0053
L0021  mov      x21, xzr
L0022  mov      w22, #0x20
L0023  ldr      x8, [x20, #0x20]
L0024  cbz      x8, L0057
L0025  ldr      w9, [x8, #0x18]
L0026  cmp      x21, x9
L0027  b.hs     L0058
L0028  add      x1, x8, x22
L0029  mov      x0, x19
L0030  mov      x2, xzr
L0031  bl       ext_00561
L0032  cbnz     w0, L0053
L0033  add      x21, x21, #1
L0034  cmp      x21, #4
L0035  add      x22, x22, #4
L0036  b.ne     L0023
L0037  mov      x21, xzr
L0038  mov      w22, #0x20
L0039  ldr      x8, [x20, #0x28]
L0040  cbz      x8, L0057
L0041  ldr      w9, [x8, #0x18]
L0042  cmp      x21, x9
L0043  b.hs     L0058
L0044  add      x1, x8, x22
L0045  mov      x0, x19
L0046  mov      x2, xzr
L0047  bl       ext_00373
L0048  cbnz     w0, L0053
L0049  add      x21, x21, #1
L0050  cmp      x21, #4
L0051  add      x22, x22, #4
L0052  b.ne     L0039
L0053  ldp      x19, x30, [sp, #0x20]
L0054  ldp      x21, x20, [sp, #0x10]
L0055  ldr      x22, [sp], #0x30
L0056  ret
L0057  bl       ext_00011
L0058  bl       ext_00012
