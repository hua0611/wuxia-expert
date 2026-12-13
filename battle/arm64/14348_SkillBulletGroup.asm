; 97586  SkillBulletGroup::Clone(src)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x615]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x750]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00018
L0016  ldr      x0, [x0, #0xea8]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x758]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x21, #0x615]
L0023  cbz      x19, L0134
L0024  adrp     x8, ext_00001
L0025  ldr      x8, [x8, #0x758]
L0026  ldr      x9, [x19]
L0027  ldr      x8, [x8]
L0028  ldrb     w11, [x9, #0x130]
L0029  ldrb     w10, [x8, #0x130]
L0030  cmp      w11, w10
L0031  b.lo     L0134
L0032  ldr      x9, [x9, #0xc8]
L0033  add      x9, x9, x10, lsl #3
L0034  ldur     x9, [x9, #-8]
L0035  cmp      x9, x8
L0036  b.ne     L0134
L0037  ldr      x8, [x19, #0x10]
L0038  str      x8, [x20, #0x10]
L0039  ldrb     w8, [x19, #0x18]
L0040  strb     w8, [x20, #0x18]
L0041  ldr      x8, [x19, #0x20]
L0042  cbz      x8, L0135
L0043  ldr      x1, [x8, #0x18]
L0044  cbz      x1, L0135
L0045  adrp     x21, ext_00018
L0046  ldr      x21, [x21, #0xea8]
L0047  ldr      x0, [x21]
L0048  bl       ext_00007
L0049  str      x0, [x20, #0x20]
L0050  ldr      x8, [x19, #0x20]
L0051  cbz      x8, L0134
L0052  adrp     x9, ext_00001
L0053  ldr      x9, [x9, #0x750]
L0054  ldr      w1, [x8, #0x18]
L0055  ldr      x0, [x9]
L0056  bl       ext_00007
L0057  str      x0, [x20, #0x28]
L0058  ldr      x8, [x19, #0x20]
L0059  cbz      x8, L0134
L0060  ldr      x0, [x21]
L0061  ldr      w1, [x8, #0x18]
L0062  bl       ext_00007
L0063  ldr      x8, [x20, #0x20]
L0064  str      x0, [x20, #0x30]
L0065  cbz      x8, L0134
L0066  adrp     x21, ext_00001
L0067  ldr      x21, [x21, #0x698]
L0068  mov      w22, #8
L0069  mov      w23, #0x20
L0070  ldr      w9, [x8, #0x18]
L0071  sub      x24, x22, #8
L0072  cmp      x24, w9, sxtw
L0073  b.ge     L0136
L0074  ldr      x10, [x19, #0x20]
L0075  cbz      x10, L0134
L0076  ldr      w11, [x10, #0x18]
L0077  cmp      x24, x11
L0078  b.hs     L0163
L0079  cmp      x24, x9
L0080  b.hs     L0163
L0081  ldr      w9, [x10, x22, lsl #2]
L0082  str      w9, [x8, x22, lsl #2]
L0083  ldr      x8, [x19, #0x28]
L0084  cbz      x8, L0134
L0085  ldr      w9, [x8, #0x18]
L0086  ldr      x25, [x20, #0x28]
L0087  cmp      x24, w9, sxtw
L0088  b.ge     L0097
L0089  cmp      x24, x9
L0090  b.hs     L0163
L0091  cbz      x25, L0134
L0092  ldr      w9, [x25, #0x18]
L0093  cmp      x24, x9
L0094  b.hs     L0163
L0095  add      x8, x8, x23
L0096  b        L0108
L0097  ldr      x0, [x21]
L0098  ldr      w8, [x0, #0xe0]
L0099  cbnz     w8, L0102
L0100  bl       ext_00016
L0101  ldr      x0, [x21]
L0102  cbz      x25, L0134
L0103  ldr      w8, [x25, #0x18]
L0104  cmp      x24, x8
L0105  b.hs     L0163
L0106  ldr      x8, [x0, #0xb8]
L0107  add      x8, x8, #0x18
L0108  ldr      x8, [x8]
L0109  str      x8, [x25, x23]
L0110  ldr      x9, [x19, #0x30]
L0111  cbz      x9, L0134
L0112  ldr      w10, [x9, #0x18]
L0113  ldr      x8, [x20, #0x30]
L0114  cmp      x24, w10, sxtw
L0115  b.ge     L0124
L0116  cmp      x24, x10
L0117  b.hs     L0163
L0118  cbz      x8, L0134
L0119  ldr      w10, [x8, #0x18]
L0120  cmp      x24, x10
L0121  b.hs     L0163
L0122  ldr      w9, [x9, x22, lsl #2]
L0123  b        L0129
L0124  cbz      x8, L0134
L0125  ldr      w9, [x8, #0x18]
L0126  cmp      x24, x9
L0127  b.hs     L0163
L0128  mov      w9, wzr
L0129  str      w9, [x8, x22, lsl #2]
L0130  ldr      x8, [x20, #0x20]
L0131  add      x22, x22, #1
L0132  add      x23, x23, #8
L0133  cbnz     x8, L0070
L0134  bl       ext_00011
L0135  stp      xzr, xzr, [x20, #0x20]
L0136  ldr      w8, [x19, #0x48]
L0137  str      w8, [x20, #0x48]
L0138  ldr      x8, [x19, #0x50]
L0139  str      x8, [x20, #0x50]
L0140  ldr      w8, [x19, #0x58]
L0141  str      w8, [x20, #0x58]
L0142  ldr      x8, [x19, #0x80]
L0143  str      x8, [x20, #0x80]
L0144  ldr      x8, [x19, #0x60]
L0145  str      x8, [x20, #0x60]
L0146  ldr      x8, [x19, #0x68]
L0147  str      x8, [x20, #0x68]
L0148  ldrb     w8, [x19, #0x70]
L0149  strb     w8, [x20, #0x70]
L0150  ldr      w8, [x19, #0x74]
L0151  str      w8, [x20, #0x74]
L0152  ldr      x8, [x19, #0x78]
L0153  str      x8, [x20, #0x78]
L0154  ldr      x8, [x19, #0x38]
L0155  str      x8, [x20, #0x38]
L0156  ldr      x8, [x19, #0x40]
L0157  str      x8, [x20, #0x40]
L0158  ldp      x19, x30, [sp, #0x30]
L0159  ldp      x21, x20, [sp, #0x20]
L0160  ldp      x23, x22, [sp, #0x10]
L0161  ldp      x25, x24, [sp], #0x40
L0162  ret
L0163  bl       ext_00012

; 97587  SkillBulletGroup::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0x616]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x616]
L0013  ldr      x0, [x20]
L0014  ldr      w8, [x0, #0xe0]
L0015  cbnz     w8, L0018
L0016  bl       ext_00016
L0017  ldr      x0, [x20]
L0018  ldr      x8, [x0, #0xb8]
L0019  mov      w21, #1
L0020  mov      x1, xzr
L0021  ldr      x8, [x8, #0x30]
L0022  str      x8, [x19, #0x38]
L0023  ldr      x8, [x0, #0xb8]
L0024  mov      w0, wzr
L0025  ldr      x8, [x8, #0x30]
L0026  str      w21, [x19, #0x48]
L0027  str      x8, [x19, #0x40]
L0028  bl       FP::op_Implicit
L0029  str      x0, [x19, #0x50]
L0030  str      w21, [x19, #0x58]
L0031  ldr      x8, [x20]
L0032  mov      w0, wzr
L0033  mov      x1, xzr
L0034  ldr      x9, [x8, #0xb8]
L0035  ldr      x9, [x9, #0x30]
L0036  str      x9, [x19, #0x60]
L0037  ldr      x8, [x8, #0xb8]
L0038  ldr      x8, [x8, #0x30]
L0039  str      x8, [x19, #0x68]
L0040  bl       FP::op_Implicit
L0041  str      x0, [x19, #0x80]
L0042  mov      x0, x19
L0043  ldp      x19, x30, [sp, #0x10]
L0044  mov      x1, xzr
L0045  ldp      x21, x20, [sp], #0x20
L0046  b        ext_00015
