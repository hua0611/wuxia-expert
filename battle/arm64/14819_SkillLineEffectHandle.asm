; 99952  SkillLineEffectHandle::.ctor(elemData)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00241
L0005  ldrb     w8, [x21, #0xfc8]
L0006  ldr      x22, [x22, #0xfc0]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00241
L0011  ldr      x0, [x0, #0xfc0]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0xfc8]
L0015  ldr      x2, [x22]
L0016  mov      x0, x20
L0017  mov      x1, x19
L0018  ldp      x19, x30, [sp, #0x20]
L0019  ldp      x21, x20, [sp, #0x10]
L0020  ldr      x22, [sp], #0x30
L0021  b        ext_00331

; 99953  SkillLineEffectHandle::OnInit()
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xfc9]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00241
L0008  ldr      x0, [x0, #0xfc8]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xfc9]
L0012  ldr      x8, [x19, #0x38]
L0013  cbz      x8, L0145
L0014  ldr      x8, [x8, #0xc0]
L0015  cbz      x8, L0145
L0016  ldr      x8, [x8, #0x20]
L0017  cbz      x8, L0024
L0018  ldr      w1, [x19, #0x10]
L0019  ldr      x0, [x8, #0x40]
L0020  ldr      x2, [x19, #0x40]
L0021  ldr      x9, [x8, #0x18]
L0022  ldr      x3, [x8, #0x28]
L0023  blr      x9
L0024  ldp      x19, x30, [sp, #0x20]
L0025  ldp      x21, x20, [sp, #0x10]
L0026  add      sp, sp, #0x30
L0027  ret
L0028  cmp      w1, #1
L0029  mov      x20, x0
L0030  b.ne     L0160
L0031  mov      x0, x20
L0032  bl       ext_00129
L0033  mov      x20, x0
L0034  adrp     x0, ext_00018
L0035  ldr      x0, [x0, #0xe00]
L0036  bl       ext_00025
L0037  ldr      x8, [x20]
L0038  ldr      x1, [x8]
L0039  bl       ext_00261
L0040  tbz      w0, #0, L0150
L0041  ldr      x21, [x20]
L0042  bl       ext_00130
L0043  ldr      w8, [x19, #0x20]
L0044  adrp     x0, ext_00137
L0045  str      w8, [sp, #0xc]
L0046  ldr      x0, [x0, #0x148]
L0047  bl       ext_00025
L0048  add      x1, sp, #0xc
L0049  bl       ext_00040
L0050  mov      x19, x0
L0051  adrp     x0, ext_00241
L0052  ldr      x0, [x0, #0xfd0]
L0053  bl       ext_00025
L0054  mov      x1, x19
L0055  mov      x2, xzr
L0056  bl       ext_00041
L0057  cbz      x21, L0145
L0058  ldr      x8, [x21]
L0059  mov      x20, x0
L0060  mov      x0, x21
L0061  ldp      x9, x1, [x8, #0x168]
L0062  blr      x9
L0063  adrp     x21, ext_00000
L0064  ldrb     w8, [x21, #0x6ec]
L0065  mov      x19, x0
L0066  cbnz     w8, L0072
L0067  adrp     x0, ext_00001
L0068  ldr      x0, [x0, #0xa00]
L0069  bl       ext_00002
L0070  mov      w8, #1
L0071  strb     w8, [x21, #0x6ec]
L0072  adrp     x8, ext_00001
L0073  ldr      x8, [x8, #0xa00]
L0074  ldr      x8, [x8]
L0075  ldr      x8, [x8, #0xb8]
L0076  ldr      x21, [x8]
L0077  cbz      x21, L0145
L0078  adrp     x0, ext_00001
L0079  ldr      x0, [x0, #0x9d0]
L0080  bl       ext_00025
L0081  ldr      x8, [x21]
L0082  mov      x1, x0
L0083  ldrh     w9, [x8, #0x12e]
L0084  cbz      x9, L0093
L0085  ldr      x10, [x8, #0xb0]
L0086  add      x10, x10, #8
L0087  ldur     x11, [x10, #-8]
L0088  cmp      x11, x1
L0089  b.eq     L0097
L0090  subs     x9, x9, #1
L0091  add      x10, x10, #0x10
L0092  b.ne     L0087
L0093  mov      w2, #5
L0094  mov      x0, x21
L0095  bl       ext_00042
L0096  b        L0101
L0097  ldr      w9, [x10]
L0098  add      w9, w9, #5
L0099  add      x8, x8, w9, sxtw #4
L0100  add      x0, x8, #0x138
L0101  ldp      x8, x3, [x0]
L0102  mov      x0, x21
L0103  mov      x1, x20
L0104  mov      x2, x19
L0105  blr      x8
L0106  adrp     x0, ext_00018
L0107  ldr      x0, [x0, #0xb58]
L0108  bl       ext_00025
L0109  mov      w1, #2
L0110  bl       ext_00007
L0111  cbz      x0, L0145
L0112  mov      x21, x0
L0113  cbz      x20, L0119
L0114  ldr      x8, [x21]
L0115  mov      x0, x20
L0116  ldr      x1, [x8, #0x40]
L0117  bl       ext_00019
L0118  cbz      x0, L0147
L0119  ldr      w8, [x21, #0x18]
L0120  cbz      w8, L0146
L0121  str      x20, [x21, #0x20]
L0122  cbz      x19, L0129
L0123  ldr      x8, [x21]
L0124  mov      x0, x19
L0125  ldr      x1, [x8, #0x40]
L0126  bl       ext_00019
L0127  cbz      x0, L0147
L0128  ldr      w8, [x21, #0x18]
L0129  cmp      w8, #1
L0130  b.ls     L0146
L0131  str      x19, [x21, #0x28]
L0132  adrp     x0, ext_00023
L0133  ldr      x0, [x0, #0x498]
L0134  bl       ext_00025
L0135  ldr      w8, [x0, #0xe0]
L0136  cbnz     w8, L0138
L0137  bl       ext_00016
L0138  adrp     x0, ext_00191
L0139  ldr      x0, [x0, #0xa30]
L0140  bl       ext_00025
L0141  mov      x1, x21
L0142  mov      x2, xzr
L0143  bl       ext_00262
L0144  b        L0024
L0145  bl       ext_00011
L0146  bl       ext_00012
L0147  bl       ext_00020
L0148  mov      x1, xzr
L0149  bl       ext_00021
L0150  mov      w0, #8
L0151  bl       ext_00263
L0152  ldr      x8, [x20]
L0153  str      x8, [x0]
L0154  adrp     x1, ext_00174
L0155  add      x1, x1, #8
L0156  mov      x2, xzr
L0157  bl       ext_00264
L0158  mov      x20, x0
L0159  bl       ext_00130
L0160  mov      x0, x20
L0161  bl       ext_00132
L0162  bl       ext_00133
