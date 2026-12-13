; 102737  FenceTalentUpgradeConfig::.ctor()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00000
L0004  adrp     x21, ext_00137
L0005  adrp     x20, ext_00184
L0006  adrp     x22, ext_00202
L0007  ldrb     w8, [x23, #0xbd7]
L0008  ldr      x21, [x21, #0x410]
L0009  ldr      x20, [x20, #0x7d0]
L0010  ldr      x22, [x22, #0x60]
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0024
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0x7d0]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0x60]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00137
L0020  ldr      x0, [x0, #0x410]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x23, #0xbd7]
L0024  mov      x0, x19
L0025  mov      x1, xzr
L0026  bl       ext_00015
L0027  ldr      x0, [x21]
L0028  mov      w1, #2
L0029  bl       ext_00007
L0030  str      x0, [x19, #0x18]
L0031  ldr      x0, [x20]
L0032  mov      w1, #2
L0033  bl       ext_00007
L0034  str      x0, [x19, #0x20]
L0035  mov      x20, x0
L0036  ldr      x0, [x22]
L0037  bl       ext_00004
L0038  mov      x1, xzr
L0039  mov      x21, x0
L0040  bl       ext_00015
L0041  cbz      x20, L0064
L0042  mov      x23, xzr
L0043  cbz      x21, L0049
L0044  ldr      x8, [x20]
L0045  mov      x0, x21
L0046  ldr      x1, [x8, #0x40]
L0047  bl       ext_00019
L0048  cbz      x0, L0070
L0049  ldr      w8, [x20, #0x18]
L0050  cmp      x23, x8
L0051  b.hs     L0069
L0052  add      x8, x20, x23, lsl #3
L0053  cmp      x23, #1
L0054  str      x21, [x8, #0x20]
L0055  b.eq     L0065
L0056  ldr      x0, [x22]
L0057  ldr      x20, [x19, #0x20]
L0058  add      x23, x23, #1
L0059  bl       ext_00004
L0060  mov      x1, xzr
L0061  mov      x21, x0
L0062  bl       ext_00015
L0063  cbnz     x20, L0043
L0064  bl       ext_00011
L0065  ldp      x19, x30, [sp, #0x20]
L0066  ldp      x21, x20, [sp, #0x10]
L0067  ldp      x23, x22, [sp], #0x30
L0068  ret
L0069  bl       ext_00012
L0070  bl       ext_00020
L0071  mov      x1, xzr
L0072  bl       ext_00021

; 102738  FenceTalentUpgradeConfig::pack(destBuf, cutVer, stack)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0050
L0003  mov      x19, x1
L0004  ldr      w1, [x0, #0x10]
L0005  mov      x20, x0
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00558
L0009  cbnz     w0, L0047
L0010  ldr      w1, [x20, #0x14]
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00560
L0014  cbnz     w0, L0047
L0015  mov      x21, xzr
L0016  ldr      x8, [x20, #0x18]
L0017  cbz      x8, L0050
L0018  ldr      w9, [x8, #0x18]
L0019  cmp      x21, x9
L0020  b.hs     L0051
L0021  add      x8, x8, x21, lsl #2
L0022  ldr      w1, [x8, #0x20]
L0023  mov      x0, x19
L0024  mov      x2, xzr
L0025  bl       ext_00558
L0026  cbnz     w0, L0047
L0027  add      x21, x21, #1
L0028  cmp      x21, #2
L0029  b.ne     L0016
L0030  mov      x21, xzr
L0031  ldr      x8, [x20, #0x20]
L0032  cbz      x8, L0050
L0033  ldr      w9, [x8, #0x18]
L0034  cmp      w21, w9
L0035  b.hs     L0051
L0036  add      x8, x8, x21, lsl #3
L0037  ldr      x0, [x8, #0x20]
L0038  cbz      x0, L0050
L0039  mov      w2, #1
L0040  mov      x1, x19
L0041  bl       ResAttrImpactData::pack
L0042  cbnz     w0, L0047
L0043  add      x21, x21, #1
L0044  cmp      w21, #2
L0045  b.ne     L0031
L0046  mov      w0, wzr
L0047  ldp      x19, x30, [sp, #0x10]
L0048  ldp      x21, x20, [sp], #0x20
L0049  ret
L0050  bl       ext_00011
L0051  bl       ext_00012

; 102739  FenceTalentUpgradeConfig::unpack(srcBuf, cutVer, stack)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  cbz      x1, L0053
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  add      x1, x0, #0x10
L0007  mov      x0, x19
L0008  mov      x2, xzr
L0009  bl       ext_00373
L0010  cbnz     w0, L0049
L0011  add      x1, x20, #0x14
L0012  mov      x0, x19
L0013  mov      x2, xzr
L0014  bl       ext_00561
L0015  cbnz     w0, L0049
L0016  mov      x21, xzr
L0017  mov      w22, #0x20
L0018  ldr      x8, [x20, #0x18]
L0019  cbz      x8, L0053
L0020  ldr      w9, [x8, #0x18]
L0021  cmp      x21, x9
L0022  b.hs     L0054
L0023  add      x1, x8, x22
L0024  mov      x0, x19
L0025  mov      x2, xzr
L0026  bl       ext_00373
L0027  cbnz     w0, L0049
L0028  add      x21, x21, #1
L0029  cmp      x21, #2
L0030  add      x22, x22, #4
L0031  b.ne     L0018
L0032  mov      x21, xzr
L0033  ldr      x8, [x20, #0x20]
L0034  cbz      x8, L0053
L0035  ldr      w9, [x8, #0x18]
L0036  cmp      w21, w9
L0037  b.hs     L0054
L0038  add      x8, x8, x21, lsl #3
L0039  ldr      x0, [x8, #0x20]
L0040  cbz      x0, L0053
L0041  mov      w2, #1
L0042  mov      x1, x19
L0043  bl       ResAttrImpactData::unpack
L0044  cbnz     w0, L0049
L0045  add      x21, x21, #1
L0046  cmp      w21, #2
L0047  b.ne     L0033
L0048  mov      w0, wzr
L0049  ldp      x19, x30, [sp, #0x20]
L0050  ldp      x21, x20, [sp, #0x10]
L0051  ldr      x22, [sp], #0x30
L0052  ret
L0053  bl       ext_00011
L0054  bl       ext_00012
