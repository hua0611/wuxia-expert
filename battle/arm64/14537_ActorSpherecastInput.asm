; 98195  ActorSpherecastInput::Set(start, radius, dir, distance, isSimpleWorld)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  sub      sp, sp, #0x250
L0007  adrp     x25, ext_00000
L0008  ldrb     w8, [x25, #0x74b]
L0009  mov      w24, w5
L0010  mov      x21, x4
L0011  mov      x22, x3
L0012  mov      x20, x2
L0013  mov      x23, x1
L0014  mov      x19, x0
L0015  and      w26, w5, #1
L0016  tbnz     w8, #0, L0025
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x698]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0x688]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x25, #0x74b]
L0025  adrp     x8, ext_00001
L0026  adrp     x28, ext_00001
L0027  ldr      x8, [x8, #0x688]
L0028  ldr      x28, [x28, #0x698]
L0029  add      x27, sp, #0x158
L0030  str      xzr, [sp, #0x240]
L0031  str      xzr, [sp, #0x238]
L0032  str      xzr, [sp, #0x230]
L0033  str      xzr, [sp, #0x220]
L0034  str      xzr, [sp, #0x218]
L0035  str      xzr, [sp, #0x210]
L0036  tbz      w24, #0, L0141
L0037  ldr      x9, [x23, #0x10]
L0038  ldr      q0, [x23]
L0039  ldr      x0, [x8]
L0040  str      x9, [sp, #0x200]
L0041  str      q0, [sp, #0x1f0]
L0042  ldr      w8, [x0, #0xe0]
L0043  cbnz     w8, L0045
L0044  bl       ext_00016
L0045  add      x8, sp, #0x1d0
L0046  mov      x0, x22
L0047  mov      x1, xzr
L0048  bl       TSVector::get_normalized
L0049  ldr      x8, [sp, #0x1e0]
L0050  ldr      q0, [sp, #0x1d0]
L0051  add      x0, sp, #0xd0
L0052  mov      x1, x21
L0053  str      x8, [sp, #0xe0]
L0054  add      x8, sp, #0x1d0
L0055  mov      x2, xzr
L0056  str      q0, [sp, #0xd0]
L0057  bl       TSVector::op_Multiply
L0058  ldr      x8, [sp, #0x1e0]
L0059  ldr      q0, [sp, #0x1d0]
L0060  ldr      q1, [sp, #0x1f0]
L0061  ldr      x9, [sp, #0x200]
L0062  str      x8, [sp, #0xa0]
L0063  add      x8, sp, #0x1d0
L0064  add      x0, sp, #0xb0
L0065  add      x1, sp, #0x90
L0066  mov      x2, xzr
L0067  str      q0, [sp, #0x90]
L0068  str      q1, [sp, #0xb0]
L0069  str      x9, [sp, #0xc0]
L0070  bl       TSVector::op_Addition
L0071  ldr      x8, [sp, #0x1e0]
L0072  ldr      q0, [sp, #0x1d0]
L0073  add      x0, sp, #0x70
L0074  add      x1, sp, #0x50
L0075  str      x8, [sp, #0x220]
L0076  str      q0, [sp, #0x210]
L0077  ldr      x9, [x23, #0x10]
L0078  ldr      q1, [x23]
L0079  str      x8, [sp, #0x60]
L0080  add      x8, sp, #0x158
L0081  mov      x2, xzr
L0082  str      q0, [sp, #0x50]
L0083  str      x9, [sp, #0x80]
L0084  str      q1, [sp, #0x70]
L0085  bl       TSVector::op_Addition
L0086  ldr      q0, [x27]
L0087  ldr      x8, [sp, #0x168]
L0088  ldr      x0, [x28]
L0089  str      q0, [sp, #0x1d0]
L0090  str      x8, [sp, #0x1e0]
L0091  ldr      w8, [x0, #0xe0]
L0092  cbnz     w8, L0095
L0093  bl       ext_00016
L0094  ldr      x0, [x28]
L0095  ldr      x8, [x0, #0xb8]
L0096  ldr      q0, [sp, #0x1d0]
L0097  ldr      x9, [sp, #0x1e0]
L0098  add      x0, sp, #0x30
L0099  ldr      x1, [x8, #0x28]
L0100  add      x8, sp, #0x158
L0101  mov      x2, xzr
L0102  str      q0, [sp, #0x30]
L0103  str      x9, [sp, #0x40]
L0104  bl       TSVector::op_Multiply
L0105  ldr      q0, [x27]
L0106  ldr      x8, [sp, #0x168]
L0107  mov      w0, #2
L0108  mov      x1, xzr
L0109  str      q0, [sp, #0x230]
L0110  str      x8, [sp, #0x240]
L0111  bl       FP::op_Implicit
L0112  mov      x1, x0
L0113  mov      x0, x20
L0114  mov      x2, xzr
L0115  bl       FP::op_Multiply
L0116  mov      x23, x0
L0117  mov      w0, #2
L0118  mov      x1, xzr
L0119  bl       FP::op_Implicit
L0120  mov      x1, x0
L0121  mov      x0, x20
L0122  mov      x2, xzr
L0123  bl       FP::op_Multiply
L0124  mov      x1, x0
L0125  mov      x0, x21
L0126  mov      x2, xzr
L0127  bl       FP::op_Addition
L0128  ldr      q0, [x22]
L0129  ldr      x8, [x22, #0x10]
L0130  ldr      x9, [sp, #0x238]
L0131  mov      x3, x0
L0132  add      x1, sp, #0x230
L0133  add      x4, sp, #0x10
L0134  mov      x0, x19
L0135  mov      x2, x23
L0136  str      q0, [sp, #0x10]
L0137  str      x8, [sp, #0x20]
L0138  str      x9, [x19, #0xa8]
L0139  bl       AABBBoxVer::Set
L0140  b        L0248
L0141  ldr      x9, [x23, #0x10]
L0142  ldr      q0, [x23]
L0143  ldr      x0, [x8]
L0144  str      x9, [sp, #0x200]
L0145  str      q0, [sp, #0x1f0]
L0146  ldr      w8, [x0, #0xe0]
L0147  cbnz     w8, L0149
L0148  bl       ext_00016
L0149  add      x8, sp, #0x1d0
L0150  mov      x0, x22
L0151  mov      x1, xzr
L0152  bl       TSVector::get_normalized
L0153  ldr      x8, [sp, #0x1e0]
L0154  ldr      q0, [sp, #0x1d0]
L0155  add      x0, sp, #0x1b0
L0156  mov      x1, x21
L0157  str      x8, [sp, #0x1c0]
L0158  add      x8, sp, #0x1d0
L0159  mov      x2, xzr
L0160  str      q0, [sp, #0x1b0]
L0161  bl       TSVector::op_Multiply
L0162  ldr      x8, [sp, #0x1e0]
L0163  ldr      q0, [sp, #0x1d0]
L0164  ldr      q1, [sp, #0x1f0]
L0165  ldr      x9, [sp, #0x200]
L0166  str      x8, [sp, #0x180]
L0167  add      x8, sp, #0x1d0
L0168  add      x0, sp, #0x190
L0169  add      x1, sp, #0x170
L0170  mov      x2, xzr
L0171  str      q0, [sp, #0x170]
L0172  str      q1, [sp, #0x190]
L0173  str      x9, [sp, #0x1a0]
L0174  bl       TSVector::op_Addition
L0175  ldr      x8, [x23, #0x10]
L0176  ldp      x24, x9, [sp, #0x1d0]
L0177  ldr      q0, [x23]
L0178  ldr      x25, [sp, #0x1e0]
L0179  str      x8, [sp, #0x150]
L0180  add      x8, sp, #0x158
L0181  add      x0, sp, #0x140
L0182  add      x1, sp, #0x128
L0183  mov      x2, xzr
L0184  str      q0, [sp, #0x140]
L0185  stp      x24, x9, [sp, #0x128]
L0186  str      x25, [sp, #0x138]
L0187  bl       TSVector::op_Addition
L0188  ldr      q0, [x27]
L0189  ldr      x8, [sp, #0x168]
L0190  ldr      x0, [x28]
L0191  str      q0, [sp, #0x1d0]
L0192  str      x8, [sp, #0x1e0]
L0193  ldr      w8, [x0, #0xe0]
L0194  cbnz     w8, L0197
L0195  bl       ext_00016
L0196  ldr      x0, [x28]
L0197  ldr      x8, [x0, #0xb8]
L0198  ldr      q0, [sp, #0x1d0]
L0199  ldr      x9, [sp, #0x1e0]
L0200  add      x0, sp, #0x110
L0201  ldr      x1, [x8, #0x28]
L0202  add      x8, sp, #0x158
L0203  mov      x2, xzr
L0204  str      q0, [sp, #0x110]
L0205  str      x9, [sp, #0x120]
L0206  bl       TSVector::op_Multiply
L0207  ldr      q0, [x27]
L0208  ldr      x8, [sp, #0x168]
L0209  mov      w0, #2
L0210  mov      x1, xzr
L0211  str      q0, [sp, #0x230]
L0212  str      x8, [sp, #0x240]
L0213  bl       FP::op_Implicit
L0214  mov      x1, x0
L0215  mov      x0, x20
L0216  mov      x2, xzr
L0217  bl       FP::op_Multiply
L0218  ldr      q0, [x22]
L0219  ldr      x8, [x22, #0x10]
L0220  ldr      x9, [sp, #0x238]
L0221  mov      x2, x0
L0222  add      x1, sp, #0x230
L0223  add      x4, sp, #0xf0
L0224  mov      x0, x19
L0225  mov      x3, x21
L0226  str      q0, [sp, #0xf0]
L0227  str      x8, [sp, #0x100]
L0228  str      x9, [x19, #0xa8]
L0229  bl       AABBBoxVer::Set
L0230  ldr      x1, [x23]
L0231  ldr      x2, [x23, #0x10]
L0232  add      x0, sp, #0x158
L0233  mov      x3, xzr
L0234  stp      xzr, xzr, [sp, #0x158]
L0235  bl       TSVector2::.ctor
L0236  ldr      q0, [x27]
L0237  add      x0, sp, #0x158
L0238  mov      x1, x24
L0239  mov      x2, x25
L0240  mov      x3, xzr
L0241  str      x20, [x19, #0xc0]
L0242  str      q0, [x19, #0xb0]
L0243  stp      xzr, xzr, [sp, #0x158]
L0244  bl       TSVector2::.ctor
L0245  ldr      q0, [x27]
L0246  str      x20, [x19, #0xd8]
L0247  stur     q0, [x19, #0xc8]
L0248  strb     w26, [x19, #0xe0]
L0249  add      sp, sp, #0x250
L0250  ldp      x29, x30, [sp, #0x50]
L0251  ldp      x20, x19, [sp, #0x40]
L0252  ldp      x22, x21, [sp, #0x30]
L0253  ldp      x24, x23, [sp, #0x20]
L0254  ldp      x26, x25, [sp, #0x10]
L0255  ldp      x28, x27, [sp], #0x60
L0256  ret
