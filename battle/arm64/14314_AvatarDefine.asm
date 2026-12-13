; 97547  AvatarDefine::CheckInit()
L0000  sub      sp, sp, #0x70
L0001  str      x26, [sp, #0x20]
L0002  stp      x25, x24, [sp, #0x30]
L0003  stp      x23, x22, [sp, #0x40]
L0004  stp      x21, x20, [sp, #0x50]
L0005  stp      x19, x30, [sp, #0x60]
L0006  adrp     x19, ext_00000
L0007  adrp     x21, ext_00001
L0008  ldrb     w8, [x19, #0x5f9]
L0009  ldr      x21, [x21, #0x640]
L0010  tbnz     w8, #0, L0040
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x640]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x648]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00003
L0018  ldr      x0, [x0, #0xec8]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0x650]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00003
L0024  ldr      x0, [x0, #0xe10]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00003
L0027  ldr      x0, [x0, #0xec0]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00001
L0030  ldr      x0, [x0, #0x658]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00001
L0033  ldr      x0, [x0, #0x660]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00001
L0036  ldr      x0, [x0, #0x668]
L0037  bl       ext_00002
L0038  mov      w8, #1
L0039  strb     w8, [x19, #0x5f9]
L0040  ldr      x8, [x21]
L0041  ldr      x8, [x8, #0xb8]
L0042  ldr      x8, [x8]
L0043  cbnz     x8, L0121
L0044  adrp     x8, ext_00001
L0045  ldr      x8, [x8, #0x658]
L0046  adrp     x19, ext_00001
L0047  adrp     x20, ext_00003
L0048  adrp     x25, ext_00003
L0049  adrp     x26, ext_00001
L0050  ldr      x19, [x19, #0x648]
L0051  ldr      x20, [x20, #0xec0]
L0052  ldr      x25, [x25, #0xec8]
L0053  ldr      x26, [x26, #0x660]
L0054  ldr      x0, [x8]
L0055  adrp     x22, ext_00001
L0056  adrp     x23, ext_00001
L0057  adrp     x24, ext_00003
L0058  ldr      x22, [x22, #0x668]
L0059  ldr      x23, [x23, #0x650]
L0060  ldr      x24, [x24, #0xe10]
L0061  bl       ext_00004
L0062  ldr      x1, [x19]
L0063  mov      x19, x0
L0064  bl       ext_00005
L0065  ldr      x8, [x21]
L0066  ldr      x8, [x8, #0xb8]
L0067  str      x19, [x8]
L0068  ldr      x0, [x20]
L0069  bl       ext_00004
L0070  ldr      x1, [x25]
L0071  mov      x19, x0
L0072  bl       ext_00006
L0073  ldr      x8, [x21]
L0074  mov      w1, #9
L0075  ldr      x8, [x8, #0xb8]
L0076  str      x19, [x8, #8]
L0077  ldr      x0, [x26]
L0078  bl       ext_00007
L0079  ldr      x8, [x21]
L0080  mov      x19, xzr
L0081  mov      x25, #-1
L0082  ldr      x8, [x8, #0xb8]
L0083  str      x0, [x8, #0x10]
L0084  ldr      x8, [x22]
L0085  add      x0, sp, #8
L0086  mov      x1, xzr
L0087  str      w19, [sp, #0x18]
L0088  stp      x8, x25, [sp, #8]
L0089  bl       ext_00008
L0090  ldr      x8, [x21]
L0091  ldr      x8, [x8, #0xb8]
L0092  ldr      x8, [x8]
L0093  cbz      x8, L0128
L0094  ldr      x3, [x23]
L0095  mov      x20, x0
L0096  mov      x0, x8
L0097  mov      x1, x20
L0098  mov      w2, w19
L0099  bl       ext_00009
L0100  ldr      x8, [x21]
L0101  ldr      x8, [x8, #0xb8]
L0102  ldr      x0, [x8, #8]
L0103  cbz      x0, L0128
L0104  ldr      x3, [x24]
L0105  mov      w1, w19
L0106  mov      x2, x20
L0107  bl       ext_00010
L0108  ldr      x8, [x21]
L0109  ldr      x8, [x8, #0xb8]
L0110  ldr      x8, [x8, #0x10]
L0111  cbz      x8, L0128
L0112  ldr      w9, [x8, #0x18]
L0113  cmp      x19, x9
L0114  b.hs     L0129
L0115  add      x8, x8, x19, lsl #2
L0116  add      x9, x19, #1
L0117  cmp      x9, #9
L0118  str      w19, [x8, #0x20]
L0119  mov      x19, x9
L0120  b.ne     L0084
L0121  ldp      x19, x30, [sp, #0x60]
L0122  ldp      x21, x20, [sp, #0x50]
L0123  ldp      x23, x22, [sp, #0x40]
L0124  ldp      x25, x24, [sp, #0x30]
L0125  ldr      x26, [sp, #0x20]
L0126  add      sp, sp, #0x70
L0127  ret
L0128  bl       ext_00011
L0129  bl       ext_00012

; 97548  AvatarDefine::GetDummyPointName(dm_point)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x20, ext_00001
L0005  ldrb     w8, [x21, #0x5fa]
L0006  ldr      x20, [x20, #0x640]
L0007  mov      w19, w0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x640]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00003
L0013  ldr      x0, [x0, #0xe08]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x21, #0x5fa]
L0017  str      xzr, [sp, #8]
L0018  bl       AvatarDefine::CheckInit
L0019  ldr      x8, [x20]
L0020  ldr      x8, [x8, #0xb8]
L0021  ldr      x0, [x8, #8]
L0022  cbz      x0, L0036
L0023  adrp     x8, ext_00003
L0024  ldr      x8, [x8, #0xe08]
L0025  add      x2, sp, #8
L0026  mov      w1, w19
L0027  ldr      x3, [x8]
L0028  bl       ext_00013
L0029  ldr      x8, [sp, #8]
L0030  ldp      x19, x30, [sp, #0x20]
L0031  ldp      x21, x20, [sp, #0x10]
L0032  tst      w0, #1
L0033  csel     x0, x8, xzr, ne
L0034  add      sp, sp, #0x30
L0035  ret
L0036  bl       ext_00011

; 97549  AvatarDefine::GetDummyPointByName(dm_point)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x20, ext_00001
L0005  ldrb     w8, [x21, #0x5fb]
L0006  ldr      x20, [x20, #0x640]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x640]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x670]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x21, #0x5fb]
L0017  str      wzr, [sp, #0xc]
L0018  bl       AvatarDefine::CheckInit
L0019  ldr      x8, [x20]
L0020  ldr      x8, [x8, #0xb8]
L0021  ldr      x0, [x8]
L0022  cbz      x0, L0036
L0023  adrp     x8, ext_00001
L0024  ldr      x8, [x8, #0x670]
L0025  add      x2, sp, #0xc
L0026  mov      x1, x19
L0027  ldr      x3, [x8]
L0028  bl       ext_00014
L0029  ldr      w8, [sp, #0xc]
L0030  ldp      x19, x30, [sp, #0x20]
L0031  ldp      x21, x20, [sp, #0x10]
L0032  tst      w0, #1
L0033  csel     w0, w8, wzr, ne
L0034  add      sp, sp, #0x30
L0035  ret
L0036  bl       ext_00011
