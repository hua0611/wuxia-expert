; 102746  GamePlaySkillCfg::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x21, ext_00001
L0005  adrp     x20, ext_00137
L0006  ldrb     w8, [x22, #0xbda]
L0007  ldr      x21, [x21, #0x750]
L0008  ldr      x20, [x20, #0x410]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x750]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00137
L0015  ldr      x0, [x0, #0x410]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x22, #0xbda]
L0019  mov      x0, x19
L0020  mov      x1, xzr
L0021  bl       ext_00015
L0022  ldr      x0, [x21]
L0023  mov      w1, #7
L0024  bl       ext_00007
L0025  str      x0, [x19, #0x18]
L0026  ldr      x0, [x20]
L0027  mov      w1, #4
L0028  bl       ext_00007
L0029  str      x0, [x19, #0x20]
L0030  ldp      x19, x30, [sp, #0x20]
L0031  ldp      x21, x20, [sp, #0x10]
L0032  ldr      x22, [sp], #0x30
L0033  ret

; 102747  GamePlaySkillCfg::pack(destBuf, cutVer, stack)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xbdb]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xbdb]
L0013  cbz      x19, L0065
L0014  ldr      w1, [x20, #0x10]
L0015  mov      x0, x19
L0016  mov      x2, xzr
L0017  bl       ext_00558
L0018  cbnz     w0, L0061
L0019  ldr      w1, [x20, #0x14]
L0020  mov      x0, x19
L0021  mov      x2, xzr
L0022  bl       ext_00560
L0023  cbnz     w0, L0061
L0024  adrp     x22, ext_00001
L0025  ldr      x22, [x22, #0x698]
L0026  mov      x21, xzr
L0027  ldr      x23, [x20, #0x18]
L0028  cbz      x23, L0065
L0029  ldr      x0, [x22]
L0030  ldr      w8, [x0, #0xe0]
L0031  cbnz     w8, L0033
L0032  bl       ext_00016
L0033  ldr      w8, [x23, #0x18]
L0034  cmp      x21, x8
L0035  b.hs     L0066
L0036  add      x8, x23, x21, lsl #3
L0037  ldr      x1, [x8, #0x20]
L0038  mov      x0, x19
L0039  mov      x2, xzr
L0040  bl       ext_00563
L0041  cbnz     w0, L0061
L0042  add      x21, x21, #1
L0043  cmp      x21, #7
L0044  b.ne     L0027
L0045  mov      x21, xzr
L0046  ldr      x8, [x20, #0x20]
L0047  cbz      x8, L0065
L0048  ldr      w9, [x8, #0x18]
L0049  cmp      x21, x9
L0050  b.hs     L0066
L0051  add      x8, x8, x21, lsl #2
L0052  ldr      w1, [x8, #0x20]
L0053  mov      x0, x19
L0054  mov      x2, xzr
L0055  bl       ext_00558
L0056  cbnz     w0, L0061
L0057  add      x21, x21, #1
L0058  cmp      x21, #4
L0059  b.ne     L0046
L0060  mov      w0, wzr
L0061  ldp      x19, x30, [sp, #0x20]
L0062  ldp      x21, x20, [sp, #0x10]
L0063  ldp      x23, x22, [sp], #0x30
L0064  ret
L0065  bl       ext_00011
L0066  bl       ext_00012

; 102748  GamePlaySkillCfg::unpack(srcBuf, cutVer, stack)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  str      xzr, [sp, #8]
L0004  cbz      x1, L0055
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  add      x1, x0, #0x10
L0008  mov      x0, x19
L0009  mov      x2, xzr
L0010  bl       ext_00373
L0011  cbnz     w0, L0051
L0012  add      x1, x20, #0x14
L0013  mov      x0, x19
L0014  mov      x2, xzr
L0015  bl       ext_00561
L0016  cbnz     w0, L0051
L0017  mov      x21, xzr
L0018  add      x1, sp, #8
L0019  mov      x0, x19
L0020  mov      x2, xzr
L0021  bl       ext_00564
L0022  ldr      x8, [x20, #0x18]
L0023  cbz      x8, L0055
L0024  ldr      w9, [x8, #0x18]
L0025  cmp      x21, x9
L0026  b.hs     L0056
L0027  ldr      x9, [sp, #8]
L0028  add      x8, x8, x21, lsl #3
L0029  str      x9, [x8, #0x20]
L0030  cbnz     w0, L0051
L0031  add      x21, x21, #1
L0032  cmp      x21, #7
L0033  b.ne     L0018
L0034  mov      x21, xzr
L0035  mov      w22, #0x20
L0036  ldr      x8, [x20, #0x20]
L0037  cbz      x8, L0055
L0038  ldr      w9, [x8, #0x18]
L0039  cmp      x21, x9
L0040  b.hs     L0056
L0041  add      x1, x8, x22
L0042  mov      x0, x19
L0043  mov      x2, xzr
L0044  bl       ext_00373
L0045  cbnz     w0, L0051
L0046  add      x21, x21, #1
L0047  cmp      x21, #4
L0048  add      x22, x22, #4
L0049  b.ne     L0036
L0050  mov      w0, wzr
L0051  ldp      x19, x30, [sp, #0x20]
L0052  ldp      x21, x20, [sp, #0x10]
L0053  ldr      x22, [sp], #0x30
L0054  ret
L0055  bl       ext_00011
L0056  bl       ext_00012
