; 97592  SkillBulletData::Clone(src)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x61b]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x780]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x61b]
L0012  cbz      x19, L0219
L0013  adrp     x8, ext_00001
L0014  ldr      x8, [x8, #0x780]
L0015  ldr      x9, [x19]
L0016  ldr      x8, [x8]
L0017  ldrb     w11, [x9, #0x130]
L0018  ldrb     w10, [x8, #0x130]
L0019  cmp      w11, w10
L0020  b.lo     L0219
L0021  ldr      x9, [x9, #0xc8]
L0022  add      x9, x9, x10, lsl #3
L0023  ldur     x9, [x9, #-8]
L0024  cmp      x9, x8
L0025  b.ne     L0219
L0026  ldr      x8, [x19, #0x10]
L0027  ldr      x0, [x20, #0x28]
L0028  str      x8, [x20, #0x10]
L0029  ldrb     w8, [x19, #0x20]
L0030  strb     w8, [x20, #0x20]
L0031  ldrb     w8, [x19, #0x21]
L0032  strb     w8, [x20, #0x21]
L0033  ldrb     w8, [x19, #0x22]
L0034  strb     w8, [x20, #0x22]
L0035  ldrb     w8, [x19, #0x24]
L0036  strb     w8, [x20, #0x24]
L0037  ldrb     w8, [x19, #0x23]
L0038  strb     w8, [x20, #0x23]
L0039  cbz      x0, L0219
L0040  ldr      x8, [x0]
L0041  ldr      x1, [x19, #0x28]
L0042  ldp      x9, x2, [x8, #0x178]
L0043  blr      x9
L0044  ldr      x0, [x20, #0x30]
L0045  cbz      x0, L0219
L0046  ldr      x8, [x0]
L0047  ldr      x1, [x19, #0x30]
L0048  ldp      x9, x2, [x8, #0x178]
L0049  blr      x9
L0050  ldr      x0, [x20, #0x38]
L0051  cbz      x0, L0219
L0052  ldr      x8, [x0]
L0053  ldr      x1, [x19, #0x38]
L0054  ldp      x9, x2, [x8, #0x178]
L0055  blr      x9
L0056  ldr      x0, [x20, #0x40]
L0057  cbz      x0, L0219
L0058  ldr      x8, [x0]
L0059  ldr      x1, [x19, #0x40]
L0060  ldp      x9, x2, [x8, #0x178]
L0061  blr      x9
L0062  ldr      x0, [x20, #0x48]
L0063  cbz      x0, L0219
L0064  ldr      x8, [x0]
L0065  ldr      x1, [x19, #0x48]
L0066  ldp      x9, x2, [x8, #0x178]
L0067  blr      x9
L0068  ldr      x0, [x20, #0x50]
L0069  cbz      x0, L0219
L0070  ldr      x8, [x0]
L0071  ldr      x1, [x19, #0x50]
L0072  ldp      x9, x2, [x8, #0x178]
L0073  blr      x9
L0074  ldr      x0, [x20, #0x58]
L0075  cbz      x0, L0219
L0076  ldr      x8, [x0]
L0077  ldr      x1, [x19, #0x58]
L0078  ldp      x9, x2, [x8, #0x178]
L0079  blr      x9
L0080  ldr      x0, [x20, #0x60]
L0081  cbz      x0, L0219
L0082  ldr      x8, [x0]
L0083  ldr      x1, [x19, #0x60]
L0084  ldp      x9, x2, [x8, #0x178]
L0085  blr      x9
L0086  ldr      x0, [x20, #0x68]
L0087  cbz      x0, L0219
L0088  ldr      x8, [x0]
L0089  ldr      x1, [x19, #0x68]
L0090  ldp      x9, x2, [x8, #0x178]
L0091  blr      x9
L0092  ldr      x0, [x20, #0x70]
L0093  cbz      x0, L0219
L0094  ldr      x8, [x0]
L0095  ldr      x1, [x19, #0x70]
L0096  ldp      x9, x2, [x8, #0x178]
L0097  blr      x9
L0098  ldr      x0, [x20, #0x18]
L0099  cbz      x0, L0219
L0100  ldr      x8, [x0]
L0101  ldr      x1, [x19, #0x18]
L0102  ldp      x9, x2, [x8, #0x178]
L0103  blr      x9
L0104  ldr      x8, [x19, #0xc8]
L0105  ldr      x0, [x20, #0xe8]
L0106  str      x8, [x20, #0xc8]
L0107  ldr      w8, [x19, #0xd0]
L0108  str      w8, [x20, #0xd0]
L0109  ldr      x8, [x19, #0xd8]
L0110  str      x8, [x20, #0xd8]
L0111  ldr      x8, [x19, #0xe0]
L0112  str      x8, [x20, #0xe0]
L0113  ldr      x8, [x19, #0x120]
L0114  str      x8, [x20, #0x120]
L0115  ldrb     w8, [x19, #0xf0]
L0116  strb     w8, [x20, #0xf0]
L0117  cbz      x0, L0219
L0118  ldr      x8, [x0]
L0119  ldr      x1, [x19, #0xe8]
L0120  ldp      x9, x2, [x8, #0x178]
L0121  blr      x9
L0122  ldr      x8, [x19, #0xf8]
L0123  str      x8, [x20, #0xf8]
L0124  ldr      x8, [x19, #0x128]
L0125  str      x8, [x20, #0x128]
L0126  ldr      x8, [x19, #0x130]
L0127  str      x8, [x20, #0x130]
L0128  ldrb     w8, [x19, #0x138]
L0129  strb     w8, [x20, #0x138]
L0130  ldr      x8, [x19, #0x140]
L0131  str      x8, [x20, #0x140]
L0132  ldr      x8, [x19, #0x148]
L0133  str      x8, [x20, #0x148]
L0134  ldr      x8, [x19, #0x150]
L0135  str      x8, [x20, #0x150]
L0136  ldrb     w8, [x19, #0x158]
L0137  strb     w8, [x20, #0x158]
L0138  ldrb     w8, [x19, #0x159]
L0139  strb     w8, [x20, #0x159]
L0140  ldrb     w8, [x19, #0x15a]
L0141  strb     w8, [x20, #0x15a]
L0142  ldr      x8, [x19, #0x160]
L0143  str      x8, [x20, #0x160]
L0144  ldr      x8, [x19, #0x168]
L0145  str      x8, [x20, #0x168]
L0146  ldr      x8, [x19, #0x170]
L0147  str      x8, [x20, #0x170]
L0148  ldr      x8, [x19, #0x180]
L0149  str      x8, [x20, #0x180]
L0150  ldrb     w8, [x19, #0x188]
L0151  strb     w8, [x20, #0x188]
L0152  ldr      x8, [x19, #0x1a8]
L0153  str      x8, [x20, #0x1a8]
L0154  ldr      w8, [x19, #0x18c]
L0155  str      w8, [x20, #0x18c]
L0156  ldr      x8, [x19, #0x190]
L0157  str      x8, [x20, #0x190]
L0158  ldr      x8, [x19, #0x198]
L0159  str      x8, [x20, #0x198]
L0160  ldr      x8, [x19, #0x1a0]
L0161  str      x8, [x20, #0x1a0]
L0162  ldr      x8, [x19, #0x1b0]
L0163  str      x8, [x20, #0x1b0]
L0164  ldr      x8, [x19, #0x1b8]
L0165  str      x8, [x20, #0x1b8]
L0166  ldr      x8, [x19, #0x1c0]
L0167  str      x8, [x20, #0x1c0]
L0168  ldr      x8, [x19, #0x1c8]
L0169  str      x8, [x20, #0x1c8]
L0170  ldr      w8, [x19, #0x1d0]
L0171  str      w8, [x20, #0x1d0]
L0172  ldrb     w8, [x19, #0x78]
L0173  strb     w8, [x20, #0x78]
L0174  ldr      w8, [x19, #0x7c]
L0175  str      w8, [x20, #0x7c]
L0176  ldr      x8, [x19, #0x90]
L0177  ldr      q0, [x19, #0x80]
L0178  str      x8, [x20, #0x90]
L0179  str      q0, [x20, #0x80]
L0180  ldr      x8, [x19, #0x98]
L0181  str      x8, [x20, #0x98]
L0182  ldrb     w8, [x19, #0xa0]
L0183  strb     w8, [x20, #0xa0]
L0184  ldr      x8, [x19, #0xa8]
L0185  str      x8, [x20, #0xa8]
L0186  ldrb     w8, [x19, #0xb0]
L0187  strb     w8, [x20, #0xb0]
L0188  ldr      x8, [x19, #0xb8]
L0189  str      x8, [x20, #0xb8]
L0190  ldr      x8, [x19, #0xc0]
L0191  str      x8, [x20, #0xc0]
L0192  ldr      x8, [x19, #0x110]
L0193  str      x8, [x20, #0x110]
L0194  ldr      x8, [x19, #0x118]
L0195  str      x8, [x20, #0x118]
L0196  ldr      w8, [x19, #0x178]
L0197  str      w8, [x20, #0x178]
L0198  ldr      x8, [x19, #0x100]
L0199  str      x8, [x20, #0x100]
L0200  ldr      w8, [x19, #0x1d4]
L0201  str      w8, [x20, #0x1d4]
L0202  ldr      w8, [x19, #0x1e8]
L0203  str      w8, [x20, #0x1e8]
L0204  ldr      x8, [x19, #0x1f8]
L0205  str      x8, [x20, #0x1f8]
L0206  ldrb     w8, [x19, #0x108]
L0207  strb     w8, [x20, #0x108]
L0208  ldrb     w8, [x19, #0x1d8]
L0209  strb     w8, [x20, #0x1d8]
L0210  ldrb     w8, [x19, #0x1d9]
L0211  strb     w8, [x20, #0x1d9]
L0212  ldr      x8, [x19, #0x1e0]
L0213  str      x8, [x20, #0x1e0]
L0214  ldr      x8, [x19, #0x1f0]
L0215  str      x8, [x20, #0x1f0]
L0216  ldp      x19, x30, [sp, #0x10]
L0217  ldp      x21, x20, [sp], #0x20
L0218  ret
L0219  bl       ext_00011

; 97593  SkillBulletData::.ctor()
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_00000
L0006  adrp     x20, ext_00001
L0007  adrp     x26, ext_00001
L0008  adrp     x25, ext_00001
L0009  adrp     x24, ext_00001
L0010  adrp     x23, ext_00001
L0011  adrp     x22, ext_00001
L0012  ldr      x20, [x20, #0x770]
L0013  ldrb     w8, [x21, #0x61c]
L0014  ldr      x26, [x26, #0x708]
L0015  ldr      x25, [x25, #0x710]
L0016  ldr      x24, [x24, #0x718]
L0017  ldr      x23, [x23, #0x720]
L0018  ldr      x22, [x22, #0x688]
L0019  mov      x19, x0
L0020  tbnz     w8, #0, L0047
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0x698]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0x708]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00001
L0028  ldr      x0, [x0, #0x758]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00001
L0031  ldr      x0, [x0, #0x710]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00001
L0034  ldr      x0, [x0, #0x720]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00001
L0037  ldr      x0, [x0, #0x718]
L0038  bl       ext_00002
L0039  adrp     x0, ext_00001
L0040  ldr      x0, [x0, #0x770]
L0041  bl       ext_00002
L0042  adrp     x0, ext_00001
L0043  ldr      x0, [x0, #0x688]
L0044  bl       ext_00002
L0045  mov      w8, #1
L0046  strb     w8, [x21, #0x61c]
L0047  ldr      x0, [x20]
L0048  adrp     x21, ext_00001
L0049  ldr      x21, [x21, #0x698]
L0050  bl       ext_00004
L0051  mov      x20, x0
L0052  bl       SkillFlyBulletMoveMode::.ctor
L0053  str      x20, [x19, #0x18]
L0054  ldr      x0, [x26]
L0055  bl       ext_00004
L0056  mov      x20, x0
L0057  bl       SkillBulletEffect::.ctor
L0058  str      x20, [x19, #0x28]
L0059  ldr      x0, [x26]
L0060  bl       ext_00004
L0061  mov      x20, x0
L0062  bl       SkillBulletEffect::.ctor
L0063  str      x20, [x19, #0x30]
L0064  ldr      x0, [x26]
L0065  bl       ext_00004
L0066  mov      x20, x0
L0067  bl       SkillBulletEffect::.ctor
L0068  str      x20, [x19, #0x38]
L0069  ldr      x0, [x26]
L0070  bl       ext_00004
L0071  mov      x20, x0
L0072  bl       SkillBulletEffect::.ctor
L0073  str      x20, [x19, #0x40]
L0074  ldr      x0, [x25]
L0075  bl       ext_00004
L0076  mov      x20, x0
L0077  bl       SkillBulletLineEffect::.ctor
L0078  str      x20, [x19, #0x48]
L0079  ldr      x0, [x25]
L0080  bl       ext_00004
L0081  mov      x20, x0
L0082  bl       SkillBulletLineEffect::.ctor
L0083  str      x20, [x19, #0x50]
L0084  ldr      x0, [x24]
L0085  bl       ext_00004
L0086  mov      x20, x0
L0087  bl       SkillBulletStopEffect::.ctor
L0088  str      x20, [x19, #0x58]
L0089  ldr      x0, [x24]
L0090  bl       ext_00004
L0091  mov      x20, x0
L0092  bl       SkillBulletStopEffect::.ctor
L0093  str      x20, [x19, #0x60]
L0094  ldr      x0, [x24]
L0095  bl       ext_00004
L0096  mov      x20, x0
L0097  bl       SkillBulletStopEffect::.ctor
L0098  str      x20, [x19, #0x68]
L0099  ldr      x0, [x23]
L0100  bl       ext_00004
L0101  mov      x20, x0
L0102  bl       SkillBulletPosition::.ctor
L0103  str      x20, [x19, #0x70]
L0104  ldr      x0, [x22]
L0105  ldr      w8, [x0, #0xe0]
L0106  cbnz     w8, L0109
L0107  bl       ext_00016
L0108  ldr      x0, [x22]
L0109  ldr      x8, [x0, #0xb8]
L0110  adrp     x20, ext_00001
L0111  ldr      x9, [x8, #0x48]
L0112  ldur     q0, [x8, #0x38]
L0113  str      x9, [x19, #0x90]
L0114  str      q0, [x19, #0x80]
L0115  ldr      x0, [x21]
L0116  ldr      w8, [x0, #0xe0]
L0117  ldr      x20, [x20, #0x758]
L0118  cbnz     w8, L0121
L0119  bl       ext_00016
L0120  ldr      x0, [x21]
L0121  ldr      x8, [x0, #0xb8]
L0122  mov      x1, xzr
L0123  ldr      x8, [x8, #0x30]
L0124  str      x8, [x19, #0x98]
L0125  ldr      x8, [x0, #0xb8]
L0126  ldr      x8, [x8, #0x30]
L0127  str      x8, [x19, #0xa8]
L0128  ldr      x8, [x0, #0xb8]
L0129  ldr      x8, [x8, #0x30]
L0130  str      x8, [x19, #0xb8]
L0131  ldr      x8, [x0, #0xb8]
L0132  mov      w0, #2
L0133  ldr      x8, [x8, #0x30]
L0134  str      x8, [x19, #0xc0]
L0135  bl       FP::op_Implicit
L0136  ldr      x8, [x21]
L0137  mov      x2, xzr
L0138  ldr      x8, [x8, #0xb8]
L0139  ldr      x1, [x8, #0x50]
L0140  bl       FP::op_Multiply
L0141  str      x0, [x19, #0xc8]
L0142  ldr      x8, [x21]
L0143  ldr      x9, [x8, #0xb8]
L0144  ldr      x9, [x9, #0x50]
L0145  str      x9, [x19, #0xd8]
L0146  ldr      x8, [x8, #0xb8]
L0147  ldr      x8, [x8, #0x18]
L0148  str      x8, [x19, #0xe0]
L0149  ldr      x0, [x20]
L0150  bl       ext_00004
L0151  mov      x20, x0
L0152  bl       SkillBulletGroup::.ctor
L0153  mov      w0, wzr
L0154  mov      x1, xzr
L0155  str      x20, [x19, #0xe8]
L0156  bl       FP::op_Implicit
L0157  str      x0, [x19, #0xf8]
L0158  mov      w0, wzr
L0159  mov      x1, xzr
L0160  bl       FP::op_Implicit
L0161  str      x0, [x19, #0x100]
L0162  mov      w0, wzr
L0163  mov      x1, xzr
L0164  bl       FP::op_Implicit
L0165  str      x0, [x19, #0x110]
L0166  ldr      x8, [x21]
L0167  mov      w0, #0xa
L0168  mov      x1, xzr
L0169  ldr      x9, [x8, #0xb8]
L0170  ldr      x9, [x9, #0x30]
L0171  str      x9, [x19, #0x118]
L0172  ldr      x8, [x8, #0xb8]
L0173  ldr      x8, [x8, #0x30]
L0174  str      x8, [x19, #0x120]
L0175  bl       FP::op_Implicit
L0176  str      x0, [x19, #0x128]
L0177  mov      w0, wzr
L0178  mov      x1, xzr
L0179  bl       FP::op_Implicit
L0180  str      x0, [x19, #0x130]
L0181  mov      w0, wzr
L0182  mov      x1, xzr
L0183  bl       FP::op_Implicit
L0184  str      x0, [x19, #0x140]
L0185  mov      w0, wzr
L0186  mov      x1, xzr
L0187  bl       FP::op_Implicit
L0188  str      x0, [x19, #0x148]
L0189  mov      w0, wzr
L0190  mov      x1, xzr
L0191  bl       FP::op_Implicit
L0192  str      x0, [x19, #0x150]
L0193  mov      w0, wzr
L0194  mov      x1, xzr
L0195  bl       FP::op_Implicit
L0196  str      x0, [x19, #0x160]
L0197  mov      w0, wzr
L0198  mov      x1, xzr
L0199  bl       FP::op_Implicit
L0200  str      x0, [x19, #0x168]
L0201  mov      w0, wzr
L0202  mov      x1, xzr
L0203  bl       FP::op_Implicit
L0204  str      x0, [x19, #0x190]
L0205  mov      w0, wzr
L0206  mov      x1, xzr
L0207  bl       FP::op_Implicit
L0208  str      x0, [x19, #0x198]
L0209  ldr      x8, [x21]
L0210  mov      w0, #-1
L0211  mov      x1, xzr
L0212  ldr      x8, [x8, #0xb8]
L0213  ldr      x8, [x8, #0x50]
L0214  str      x8, [x19, #0x1a0]
L0215  bl       FP::op_Implicit
L0216  str      x0, [x19, #0x1a8]
L0217  mov      w0, wzr
L0218  mov      x1, xzr
L0219  bl       FP::op_Implicit
L0220  str      x0, [x19, #0x1b0]
L0221  ldr      x8, [x21]
L0222  mov      x0, x19
L0223  mov      x1, xzr
L0224  ldr      x9, [x8, #0xb8]
L0225  ldr      x9, [x9, #0x18]
L0226  str      x9, [x19, #0x1b8]
L0227  ldr      x9, [x8, #0xb8]
L0228  ldr      x9, [x9, #0x18]
L0229  str      x9, [x19, #0x1c0]
L0230  ldr      x9, [x8, #0xb8]
L0231  ldr      x9, [x9, #0x30]
L0232  str      x9, [x19, #0x1c8]
L0233  ldr      x9, [x8, #0xb8]
L0234  ldr      x9, [x9, #0x18]
L0235  str      x9, [x19, #0x1e0]
L0236  ldr      x9, [x8, #0xb8]
L0237  ldr      x9, [x9, #0x18]
L0238  str      x9, [x19, #0x1f0]
L0239  ldr      x9, [x8, #0xb8]
L0240  ldr      x9, [x9, #0x30]
L0241  str      x9, [x19, #0x1f8]
L0242  ldr      x8, [x8, #0xb8]
L0243  ldr      x8, [x8, #0x50]
L0244  str      x8, [x19, #0x208]
L0245  ldp      x19, x30, [sp, #0x40]
L0246  ldp      x21, x20, [sp, #0x30]
L0247  ldp      x23, x22, [sp, #0x20]
L0248  ldp      x25, x24, [sp, #0x10]
L0249  ldr      x26, [sp], #0x50
L0250  b        ext_00015
