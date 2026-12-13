; 97590  SkillFlyBulletMoveMode::Clone(src)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x619]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x768]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x760]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x770]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x21, #0x619]
L0020  cbz      x19, L0126
L0021  adrp     x8, ext_00001
L0022  ldr      x8, [x8, #0x770]
L0023  ldr      x9, [x19]
L0024  ldr      x8, [x8]
L0025  ldrb     w11, [x9, #0x130]
L0026  ldrb     w10, [x8, #0x130]
L0027  cmp      w11, w10
L0028  b.lo     L0126
L0029  ldr      x9, [x9, #0xc8]
L0030  add      x9, x9, x10, lsl #3
L0031  ldur     x9, [x9, #-8]
L0032  cmp      x9, x8
L0033  b.ne     L0126
L0034  ldr      w8, [x19, #0x10]
L0035  str      w8, [x20, #0x10]
L0036  ldr      x8, [x19, #0xd8]
L0037  str      x8, [x20, #0xd8]
L0038  ldr      x8, [x19, #0xe0]
L0039  str      x8, [x20, #0xe0]
L0040  ldr      x8, [x19, #0xe8]
L0041  str      x8, [x20, #0xe8]
L0042  ldr      x8, [x19, #0xf0]
L0043  str      x8, [x20, #0xf0]
L0044  ldr      x8, [x19, #0xf8]
L0045  str      x8, [x20, #0xf8]
L0046  ldr      w8, [x19, #0x14]
L0047  str      w8, [x20, #0x14]
L0048  ldr      x8, [x19, #0x18]
L0049  str      x8, [x20, #0x18]
L0050  ldr      x8, [x19, #0x20]
L0051  str      x8, [x20, #0x20]
L0052  ldrb     w8, [x19, #0x28]
L0053  strb     w8, [x20, #0x28]
L0054  ldr      x8, [x19, #0x30]
L0055  str      x8, [x20, #0x30]
L0056  ldrb     w8, [x19, #0x38]
L0057  strb     w8, [x20, #0x38]
L0058  ldr      x8, [x19, #0x40]
L0059  str      x8, [x20, #0x40]
L0060  ldr      x8, [x19, #0x48]
L0061  str      x8, [x20, #0x48]
L0062  ldr      x8, [x19, #0x50]
L0063  str      x8, [x20, #0x50]
L0064  ldr      x8, [x19, #0x58]
L0065  str      x8, [x20, #0x58]
L0066  ldr      q0, [x19, #0x60]
L0067  str      q0, [x20, #0x60]
L0068  ldr      q0, [x19, #0x70]
L0069  str      q0, [x20, #0x70]
L0070  ldr      q0, [x19, #0x80]
L0071  str      q0, [x20, #0x80]
L0072  ldr      q0, [x19, #0x90]
L0073  str      q0, [x20, #0x90]
L0074  ldr      x8, [x19, #0xa0]
L0075  cbz      x8, L0127
L0076  adrp     x9, ext_00001
L0077  ldr      x9, [x9, #0x768]
L0078  ldr      w1, [x8, #0x18]
L0079  ldr      x0, [x9]
L0080  bl       ext_00007
L0081  str      x0, [x20, #0xa0]
L0082  ldr      x8, [x19, #0xa0]
L0083  cbz      x8, L0126
L0084  adrp     x22, ext_00001
L0085  ldr      x22, [x22, #0x760]
L0086  mov      w23, #4
L0087  ldr      w8, [x8, #0x18]
L0088  sub      x24, x23, #4
L0089  cmp      w24, w8
L0090  b.ge     L0128
L0091  ldr      x0, [x22]
L0092  ldr      x25, [x20, #0xa0]
L0093  bl       ext_00004
L0094  mov      x21, x0
L0095  bl       BezierPosInfo::.ctor
L0096  cbz      x25, L0126
L0097  cbz      x21, L0103
L0098  ldr      x8, [x25]
L0099  mov      x0, x21
L0100  ldr      x1, [x8, #0x40]
L0101  bl       ext_00019
L0102  cbz      x0, L0152
L0103  ldr      w8, [x25, #0x18]
L0104  cmp      w24, w8
L0105  b.hs     L0151
L0106  str      x21, [x25, x23, lsl #3]
L0107  ldr      x8, [x20, #0xa0]
L0108  cbz      x8, L0126
L0109  ldr      w9, [x8, #0x18]
L0110  cmp      w24, w9
L0111  b.hs     L0151
L0112  ldr      x9, [x19, #0xa0]
L0113  cbz      x9, L0126
L0114  ldr      w10, [x9, #0x18]
L0115  cmp      w24, w10
L0116  b.hs     L0151
L0117  ldr      x0, [x8, x23, lsl #3]
L0118  cbz      x0, L0126
L0119  ldr      x8, [x0]
L0120  ldr      x1, [x9, x23, lsl #3]
L0121  ldp      x9, x2, [x8, #0x178]
L0122  blr      x9
L0123  ldr      x8, [x19, #0xa0]
L0124  add      x23, x23, #1
L0125  cbnz     x8, L0087
L0126  bl       ext_00011
L0127  str      xzr, [x20, #0xa0]
L0128  ldr      x8, [x19, #0xb8]
L0129  str      x8, [x20, #0xb8]
L0130  ldrb     w8, [x19, #0xc0]
L0131  strb     w8, [x20, #0xc0]
L0132  ldr      w8, [x19, #0xc4]
L0133  str      w8, [x20, #0xc4]
L0134  ldr      x8, [x19, #0xd0]
L0135  str      x8, [x20, #0xd0]
L0136  ldr      x8, [x19, #0xc8]
L0137  str      x8, [x20, #0xc8]
L0138  ldr      x8, [x19, #0xb0]
L0139  str      x8, [x20, #0xb0]
L0140  ldr      w8, [x19, #0xa8]
L0141  str      w8, [x20, #0xa8]
L0142  ldr      x8, [x19, #0x100]
L0143  str      x8, [x20, #0x100]
L0144  ldr      x8, [x19, #0x108]
L0145  str      x8, [x20, #0x108]
L0146  ldp      x19, x30, [sp, #0x30]
L0147  ldp      x21, x20, [sp, #0x20]
L0148  ldp      x23, x22, [sp, #0x10]
L0149  ldp      x25, x24, [sp], #0x40
L0150  ret
L0151  bl       ext_00012
L0152  bl       ext_00020
L0153  mov      x1, xzr
L0154  bl       ext_00021

; 97591  SkillFlyBulletMoveMode::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x21, ext_00001
L0005  ldrb     w8, [x20, #0x61a]
L0006  ldr      x21, [x21, #0x698]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x778]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0x61a]
L0017  ldr      x0, [x21]
L0018  adrp     x20, ext_00001
L0019  ldr      w8, [x0, #0xe0]
L0020  ldr      x20, [x20, #0x778]
L0021  cbnz     w8, L0023
L0022  bl       ext_00016
L0023  mov      w0, #1
L0024  mov      x1, xzr
L0025  bl       FP::op_Implicit
L0026  str      x0, [x19, #0x18]
L0027  mov      w0, #1
L0028  mov      x1, xzr
L0029  bl       FP::op_Implicit
L0030  str      x0, [x19, #0x20]
L0031  ldr      x8, [x21]
L0032  mov      w0, wzr
L0033  mov      x1, xzr
L0034  ldr      x8, [x8, #0xb8]
L0035  ldr      x8, [x8, #0x30]
L0036  str      x8, [x19, #0x30]
L0037  bl       FP::op_Implicit
L0038  str      x0, [x19, #0x40]
L0039  mov      w0, wzr
L0040  mov      x1, xzr
L0041  bl       FP::op_Implicit
L0042  str      x0, [x19, #0x48]
L0043  mov      w0, wzr
L0044  mov      x1, xzr
L0045  bl       FP::op_Implicit
L0046  str      x0, [x19, #0x50]
L0047  mov      w0, wzr
L0048  mov      x1, xzr
L0049  bl       FP::op_Implicit
L0050  str      x0, [x19, #0x58]
L0051  ldr      x0, [x20]
L0052  ldr      w8, [x0, #0xe0]
L0053  cbnz     w8, L0055
L0054  bl       ext_00016
L0055  adrp     x22, ext_00000
L0056  ldrb     w8, [x22, #0x6ea]
L0057  cbnz     w8, L0063
L0058  adrp     x0, ext_00001
L0059  ldr      x0, [x0, #0x778]
L0060  bl       ext_00002
L0061  mov      w8, #1
L0062  strb     w8, [x22, #0x6ea]
L0063  ldr      x0, [x20]
L0064  ldr      w8, [x0, #0xe0]
L0065  cbz      w8, L0068
L0066  mov      w8, wzr
L0067  b        L0073
L0068  bl       ext_00016
L0069  ldrb     w8, [x22, #0x6ea]
L0070  ldr      x0, [x20]
L0071  cmp      w8, #0
L0072  cset     w8, eq
L0073  ldr      x9, [x0, #0xb8]
L0074  ldr      q0, [x9]
L0075  str      q0, [x19, #0x60]
L0076  cbz      w8, L0082
L0077  mov      x0, x20
L0078  bl       ext_00002
L0079  ldr      x0, [x20]
L0080  mov      w8, #1
L0081  strb     w8, [x22, #0x6ea]
L0082  ldr      w8, [x0, #0xe0]
L0083  cbz      w8, L0086
L0084  mov      w8, wzr
L0085  b        L0091
L0086  bl       ext_00016
L0087  ldrb     w8, [x22, #0x6ea]
L0088  ldr      x0, [x20]
L0089  cmp      w8, #0
L0090  cset     w8, eq
L0091  ldr      x9, [x0, #0xb8]
L0092  ldr      q0, [x9]
L0093  str      q0, [x19, #0x70]
L0094  cbz      w8, L0100
L0095  mov      x0, x20
L0096  bl       ext_00002
L0097  ldr      x0, [x20]
L0098  mov      w8, #1
L0099  strb     w8, [x22, #0x6ea]
L0100  ldr      w8, [x0, #0xe0]
L0101  cbz      w8, L0104
L0102  mov      w8, wzr
L0103  b        L0109
L0104  bl       ext_00016
L0105  ldrb     w8, [x22, #0x6ea]
L0106  ldr      x0, [x20]
L0107  cmp      w8, #0
L0108  cset     w8, eq
L0109  ldr      x9, [x0, #0xb8]
L0110  ldr      q0, [x9]
L0111  str      q0, [x19, #0x80]
L0112  cbz      w8, L0118
L0113  mov      x0, x20
L0114  bl       ext_00002
L0115  ldr      x0, [x20]
L0116  mov      w8, #1
L0117  strb     w8, [x22, #0x6ea]
L0118  ldr      w8, [x0, #0xe0]
L0119  cbnz     w8, L0122
L0120  bl       ext_00016
L0121  ldr      x0, [x20]
L0122  ldr      x8, [x0, #0xb8]
L0123  mov      w0, wzr
L0124  mov      x1, xzr
L0125  ldr      q0, [x8]
L0126  str      q0, [x19, #0x90]
L0127  bl       FP::op_Implicit
L0128  str      x0, [x19, #0xb0]
L0129  mov      w0, wzr
L0130  mov      x1, xzr
L0131  bl       FP::op_Implicit
L0132  str      x0, [x19, #0xb8]
L0133  ldr      x8, [x21]
L0134  mov      w0, #0xb4
L0135  mov      x1, xzr
L0136  ldr      x9, [x8, #0xb8]
L0137  ldr      x9, [x9, #0x18]
L0138  str      x9, [x19, #0xc8]
L0139  ldr      x9, [x8, #0xb8]
L0140  ldr      x9, [x9, #0x18]
L0141  str      x9, [x19, #0xd0]
L0142  ldr      x9, [x8, #0xb8]
L0143  ldr      x9, [x9, #0x30]
L0144  str      x9, [x19, #0xd8]
L0145  ldr      x9, [x8, #0xb8]
L0146  ldr      x9, [x9, #0x30]
L0147  str      x9, [x19, #0xe0]
L0148  ldr      x9, [x8, #0xb8]
L0149  ldr      x9, [x9, #0x18]
L0150  str      x9, [x19, #0xe8]
L0151  ldr      x8, [x8, #0xb8]
L0152  ldr      x8, [x8, #0x18]
L0153  str      x8, [x19, #0xf0]
L0154  bl       FP::op_Implicit
L0155  str      x0, [x19, #0xf8]
L0156  ldr      x8, [x21]
L0157  mov      x0, x19
L0158  mov      x1, xzr
L0159  ldr      x9, [x8, #0xb8]
L0160  ldr      x9, [x9, #0x18]
L0161  str      x9, [x19, #0x100]
L0162  ldr      x8, [x8, #0xb8]
L0163  ldr      x8, [x8, #0x30]
L0164  str      x8, [x19, #0x108]
L0165  ldp      x19, x30, [sp, #0x20]
L0166  ldp      x21, x20, [sp, #0x10]
L0167  ldr      x22, [sp], #0x30
L0168  b        ext_00015
