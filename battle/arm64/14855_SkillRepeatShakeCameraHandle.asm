; 100169  SkillRepeatShakeCameraHandle::.ctor(elemData)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00336
L0004  adrp     x22, ext_00332
L0005  ldrb     w8, [x21, #0x3a]
L0006  ldr      x22, [x22, #0x300]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00332
L0011  ldr      x0, [x0, #0x300]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0x3a]
L0015  ldr      x2, [x22]
L0016  mov      x0, x20
L0017  mov      x1, x19
L0018  ldp      x19, x30, [sp, #0x20]
L0019  ldp      x21, x20, [sp, #0x10]
L0020  ldr      x22, [sp], #0x30
L0021  b        ext_00337

; 100170  SkillRepeatShakeCameraHandle::OnInit()
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00336
L0004  ldrb     w8, [x20, #0x3b]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00332
L0008  ldr      x0, [x0, #0x308]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0x3b]
L0012  ldr      x8, [x19, #0x20]
L0013  cbz      x8, L0146
L0014  ldr      x8, [x8, #0x20]
L0015  cbz      x8, L0146
L0016  ldr      x8, [x8, #0x18]
L0017  cbz      x8, L0025
L0018  ldr      w1, [x19, #0x40]
L0019  ldr      x0, [x8, #0x40]
L0020  ldr      x3, [x19, #0x60]
L0021  ldr      w2, [x19, #0x28]
L0022  ldr      x9, [x8, #0x18]
L0023  ldr      x4, [x8, #0x28]
L0024  blr      x9
L0025  ldp      x19, x30, [sp, #0x20]
L0026  ldp      x21, x20, [sp, #0x10]
L0027  add      sp, sp, #0x30
L0028  ret
L0029  cmp      w1, #1
L0030  mov      x20, x0
L0031  b.ne     L0161
L0032  mov      x0, x20
L0033  bl       ext_00129
L0034  mov      x20, x0
L0035  adrp     x0, ext_00018
L0036  ldr      x0, [x0, #0xe00]
L0037  bl       ext_00025
L0038  ldr      x8, [x20]
L0039  ldr      x1, [x8]
L0040  bl       ext_00261
L0041  tbz      w0, #0, L0151
L0042  ldr      x21, [x20]
L0043  bl       ext_00130
L0044  ldr      w8, [x19, #0x28]
L0045  adrp     x0, ext_00137
L0046  str      w8, [sp, #0xc]
L0047  ldr      x0, [x0, #0x148]
L0048  bl       ext_00025
L0049  add      x1, sp, #0xc
L0050  bl       ext_00040
L0051  mov      x19, x0
L0052  adrp     x0, ext_00332
L0053  ldr      x0, [x0, #0x240]
L0054  bl       ext_00025
L0055  mov      x1, x19
L0056  mov      x2, xzr
L0057  bl       ext_00041
L0058  cbz      x21, L0146
L0059  ldr      x8, [x21]
L0060  mov      x20, x0
L0061  mov      x0, x21
L0062  ldp      x9, x1, [x8, #0x168]
L0063  blr      x9
L0064  adrp     x21, ext_00000
L0065  ldrb     w8, [x21, #0x6ec]
L0066  mov      x19, x0
L0067  cbnz     w8, L0073
L0068  adrp     x0, ext_00001
L0069  ldr      x0, [x0, #0xa00]
L0070  bl       ext_00002
L0071  mov      w8, #1
L0072  strb     w8, [x21, #0x6ec]
L0073  adrp     x8, ext_00001
L0074  ldr      x8, [x8, #0xa00]
L0075  ldr      x8, [x8]
L0076  ldr      x8, [x8, #0xb8]
L0077  ldr      x21, [x8]
L0078  cbz      x21, L0146
L0079  adrp     x0, ext_00001
L0080  ldr      x0, [x0, #0x9d0]
L0081  bl       ext_00025
L0082  ldr      x8, [x21]
L0083  mov      x1, x0
L0084  ldrh     w9, [x8, #0x12e]
L0085  cbz      x9, L0094
L0086  ldr      x10, [x8, #0xb0]
L0087  add      x10, x10, #8
L0088  ldur     x11, [x10, #-8]
L0089  cmp      x11, x1
L0090  b.eq     L0098
L0091  subs     x9, x9, #1
L0092  add      x10, x10, #0x10
L0093  b.ne     L0088
L0094  mov      w2, #5
L0095  mov      x0, x21
L0096  bl       ext_00042
L0097  b        L0102
L0098  ldr      w9, [x10]
L0099  add      w9, w9, #5
L0100  add      x8, x8, w9, sxtw #4
L0101  add      x0, x8, #0x138
L0102  ldp      x8, x3, [x0]
L0103  mov      x0, x21
L0104  mov      x1, x20
L0105  mov      x2, x19
L0106  blr      x8
L0107  adrp     x0, ext_00018
L0108  ldr      x0, [x0, #0xb58]
L0109  bl       ext_00025
L0110  mov      w1, #2
L0111  bl       ext_00007
L0112  cbz      x0, L0146
L0113  mov      x21, x0
L0114  cbz      x20, L0120
L0115  ldr      x8, [x21]
L0116  mov      x0, x20
L0117  ldr      x1, [x8, #0x40]
L0118  bl       ext_00019
L0119  cbz      x0, L0148
L0120  ldr      w8, [x21, #0x18]
L0121  cbz      w8, L0147
L0122  str      x20, [x21, #0x20]
L0123  cbz      x19, L0130
L0124  ldr      x8, [x21]
L0125  mov      x0, x19
L0126  ldr      x1, [x8, #0x40]
L0127  bl       ext_00019
L0128  cbz      x0, L0148
L0129  ldr      w8, [x21, #0x18]
L0130  cmp      w8, #1
L0131  b.ls     L0147
L0132  str      x19, [x21, #0x28]
L0133  adrp     x0, ext_00023
L0134  ldr      x0, [x0, #0x498]
L0135  bl       ext_00025
L0136  ldr      w8, [x0, #0xe0]
L0137  cbnz     w8, L0139
L0138  bl       ext_00016
L0139  adrp     x0, ext_00191
L0140  ldr      x0, [x0, #0xa30]
L0141  bl       ext_00025
L0142  mov      x1, x21
L0143  mov      x2, xzr
L0144  bl       ext_00262
L0145  b        L0025
L0146  bl       ext_00011
L0147  bl       ext_00012
L0148  bl       ext_00020
L0149  mov      x1, xzr
L0150  bl       ext_00021
L0151  mov      w0, #8
L0152  bl       ext_00263
L0153  ldr      x8, [x20]
L0154  str      x8, [x0]
L0155  adrp     x1, ext_00174
L0156  add      x1, x1, #8
L0157  mov      x2, xzr
L0158  bl       ext_00264
L0159  mov      x20, x0
L0160  bl       ext_00130
L0161  mov      x0, x20
L0162  bl       ext_00132
L0163  bl       ext_00133
