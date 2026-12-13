; 101753  RandomSkillData::Clone()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x19, ext_00484
L0005  adrp     x21, ext_00202
L0006  ldrb     w8, [x22, #0xa0d]
L0007  ldr      x19, [x19, #0xb68]
L0008  ldr      x21, [x21, #0x5e8]
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x5e8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00023
L0015  ldr      x0, [x0, #0x340]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00484
L0018  ldr      x0, [x0, #0xb68]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00202
L0021  ldr      x0, [x0, #0x5f0]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x22, #0xa0d]
L0025  ldr      x0, [x19]
L0026  adrp     x22, ext_00023
L0027  ldr      x22, [x22, #0x340]
L0028  bl       ext_00004
L0029  mov      x1, xzr
L0030  mov      x19, x0
L0031  bl       ext_00485
L0032  ldr      x0, [x21]
L0033  bl       ext_00004
L0034  mov      x21, x0
L0035  mov      x1, xzr
L0036  bl       ext_00486
L0037  cbz      x21, L0101
L0038  mov      x0, x21
L0039  mov      x1, x19
L0040  mov      x2, x20
L0041  mov      x3, xzr
L0042  bl       ext_00487
L0043  cbz      x19, L0104
L0044  ldr      x8, [x19]
L0045  ldr      x9, [x8, #0x2b8]
L0046  ldr      x3, [x8, #0x2c0]
L0047  mov      x0, x19
L0048  mov      x1, xzr
L0049  mov      w2, wzr
L0050  blr      x9
L0051  mov      x0, x21
L0052  mov      x1, x19
L0053  mov      x2, xzr
L0054  bl       ext_00488
L0055  mov      x21, x0
L0056  cbz      x0, L0070
L0057  adrp     x9, ext_00202
L0058  ldr      x9, [x9, #0x5f0]
L0059  ldr      x8, [x21]
L0060  ldr      x1, [x9]
L0061  ldrb     w10, [x8, #0x130]
L0062  ldrb     w9, [x1, #0x130]
L0063  cmp      w10, w9
L0064  b.lo     L0099
L0065  ldr      x8, [x8, #0xc8]
L0066  add      x8, x8, x9, lsl #3
L0067  ldur     x8, [x8, #-8]
L0068  cmp      x8, x1
L0069  b.ne     L0099
L0070  mov      x20, xzr
L0071  ldr      x8, [x19]
L0072  ldr      x1, [x22]
L0073  ldrh     w9, [x8, #0x12e]
L0074  cbz      x9, L0083
L0075  ldr      x10, [x8, #0xb0]
L0076  add      x10, x10, #8
L0077  ldur     x11, [x10, #-8]
L0078  cmp      x11, x1
L0079  b.eq     L0087
L0080  subs     x9, x9, #1
L0081  add      x10, x10, #0x10
L0082  b.ne     L0077
L0083  mov      x0, x19
L0084  mov      w2, wzr
L0085  bl       ext_00042
L0086  b        L0090
L0087  ldrsw    x9, [x10]
L0088  add      x8, x8, x9, lsl #4
L0089  add      x0, x8, #0x138
L0090  ldp      x8, x1, [x0]
L0091  mov      x0, x19
L0092  blr      x8
L0093  cbnz     x20, L0102
L0094  mov      x0, x21
L0095  ldp      x19, x30, [sp, #0x20]
L0096  ldp      x21, x20, [sp, #0x10]
L0097  ldr      x22, [sp], #0x30
L0098  ret
L0099  mov      x0, x21
L0100  bl       ext_00111
L0101  bl       ext_00011
L0102  mov      x0, x20
L0103  bl       ext_00131
L0104  bl       ext_00011
L0105  b        L0109
L0106  b        L0109
L0107  b        L0109
L0108  b        L0109
L0109  mov      x21, x0
L0110  cmp      w1, #1
L0111  b.ne     L0119
L0112  mov      x0, x21
L0113  bl       ext_00129
L0114  ldr      x20, [x0]
L0115  bl       ext_00130
L0116  mov      x21, xzr
L0117  cbnz     x19, L0071
L0118  b        L0093
L0119  mov      x20, xzr
L0120  cbz      x19, L0143
L0121  ldr      x8, [x19]
L0122  ldr      x1, [x22]
L0123  ldrh     w9, [x8, #0x12e]
L0124  cbz      x9, L0133
L0125  ldr      x10, [x8, #0xb0]
L0126  add      x10, x10, #8
L0127  ldur     x11, [x10, #-8]
L0128  cmp      x11, x1
L0129  b.eq     L0137
L0130  subs     x9, x9, #1
L0131  add      x10, x10, #0x10
L0132  b.ne     L0127
L0133  mov      x0, x19
L0134  mov      w2, wzr
L0135  bl       ext_00042
L0136  b        L0140
L0137  ldrsw    x9, [x10]
L0138  add      x8, x8, x9, lsl #4
L0139  add      x0, x8, #0x138
L0140  ldp      x8, x1, [x0]
L0141  mov      x0, x19
L0142  blr      x8
L0143  cbnz     x20, L0146
L0144  mov      x0, x21
L0145  bl       ext_00132
L0146  mov      x0, x20
L0147  bl       ext_00131
L0148  mov      x21, x0
L0149  cbnz     x19, L0121
L0150  b        L0143
L0151  bl       ext_00133

; 101754  RandomSkillData::.ctor()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  adrp     x24, ext_00202
L0006  adrp     x20, ext_00202
L0007  adrp     x22, ext_00202
L0008  adrp     x21, ext_00202
L0009  ldrb     w8, [x23, #0xa0e]
L0010  ldr      x24, [x24, #0x248]
L0011  ldr      x20, [x20, #0x200]
L0012  ldr      x22, [x22, #0x5f8]
L0013  ldr      x21, [x21, #0x600]
L0014  mov      x19, x0
L0015  tbnz     w8, #0, L0030
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0x600]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00202
L0020  ldr      x0, [x0, #0x200]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00202
L0023  ldr      x0, [x0, #0x5f8]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00202
L0026  ldr      x0, [x0, #0x248]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x23, #0xa0e]
L0030  ldr      x0, [x24]
L0031  bl       ext_00004
L0032  ldr      x1, [x20]
L0033  mov      x20, x0
L0034  bl       ext_00055
L0035  str      x20, [x19, #0x18]
L0036  ldr      x0, [x22]
L0037  bl       ext_00004
L0038  ldr      x2, [x21]
L0039  mov      w1, #3
L0040  mov      x20, x0
L0041  bl       ext_00073
L0042  str      x20, [x19, #0x20]
L0043  mov      x0, x19
L0044  ldp      x19, x30, [sp, #0x30]
L0045  ldp      x21, x20, [sp, #0x20]
L0046  ldp      x23, x22, [sp, #0x10]
L0047  mov      x1, xzr
L0048  ldr      x24, [sp], #0x40
L0049  b        ext_00015
