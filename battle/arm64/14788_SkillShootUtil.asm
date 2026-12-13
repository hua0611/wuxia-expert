; 99757  SkillShootUtil::get_Context()
L0000  ldr      x0, [x0, #0x10]
L0001  ret

; 99758  SkillShootUtil::.ctor(context)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      x19, x1
L0003  mov      x1, xzr
L0004  mov      x20, x0
L0005  bl       ext_00015
L0006  str      x19, [x20, #0x10]
L0007  ldp      x19, x30, [sp, #0x10]
L0008  ldr      x20, [sp], #0x20
L0009  ret

; 99759  SkillShootUtil::CheckHasTargetInShootPoint(center, forward, param, side, gainVal, scaleCurNum)
L0000  sub      sp, sp, #0x1e0
L0001  stp      x28, x27, [sp, #0x180]
L0002  stp      x26, x25, [sp, #0x190]
L0003  stp      x24, x23, [sp, #0x1a0]
L0004  stp      x22, x21, [sp, #0x1b0]
L0005  stp      x20, x19, [sp, #0x1c0]
L0006  stp      x29, x30, [sp, #0x1d0]
L0007  adrp     x26, ext_00000
L0008  ldrb     w8, [x26, #0xf5a]
L0009  mov      x21, x6
L0010  mov      x24, x5
L0011  mov      w19, w4
L0012  mov      x22, x3
L0013  mov      x20, x2
L0014  mov      x23, x1
L0015  mov      x25, x0
L0016  tbnz     w8, #0, L0028
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x698]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xaa0]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0x688]
L0025  bl       ext_00002
L0026  mov      w8, #1
L0027  strb     w8, [x26, #0xf5a]
L0028  cbz      x22, L0248
L0029  ldr      x28, [x22, #0x18]
L0030  cbz      x28, L0248
L0031  adrp     x8, ext_00001
L0032  ldr      x8, [x8, #0xaa0]
L0033  adrp     x27, ext_00001
L0034  ldr      x26, [x28, #0x10]
L0035  ldr      x0, [x8]
L0036  ldr      w8, [x0, #0xe0]
L0037  ldr      x27, [x27, #0x698]
L0038  cbnz     w8, L0040
L0039  bl       ext_00016
L0040  mov      x0, x26
L0041  mov      x1, xzr
L0042  bl       TSMath::Abs
L0043  ldr      x8, [x27]
L0044  mov      x26, x0
L0045  ldr      w9, [x8, #0xe0]
L0046  cbnz     w9, L0050
L0047  mov      x0, x8
L0048  bl       ext_00016
L0049  ldr      x8, [x27]
L0050  ldr      x8, [x8, #0xb8]
L0051  mov      x0, x26
L0052  mov      x2, xzr
L0053  ldr      x1, [x8, #0x58]
L0054  bl       FP::op_GreaterThan
L0055  tbz      w0, #0, L0100
L0056  adrp     x8, ext_00001
L0057  ldr      x8, [x8, #0x688]
L0058  ldr      x9, [x23, #0x10]
L0059  ldr      q0, [x23]
L0060  ldr      x0, [x8]
L0061  str      x9, [sp, #0x170]
L0062  str      q0, [sp, #0x160]
L0063  ldr      w8, [x0, #0xe0]
L0064  cbnz     w8, L0066
L0065  bl       ext_00016
L0066  add      x8, sp, #0x120
L0067  mov      x0, x20
L0068  mov      x1, xzr
L0069  bl       TSVector::get_normalized
L0070  ldr      q0, [sp, #0x120]
L0071  ldr      x8, [sp, #0x130]
L0072  add      x0, sp, #0x100
L0073  mov      x2, xzr
L0074  str      q0, [sp, #0x140]
L0075  str      x8, [sp, #0x150]
L0076  ldr      x1, [x28, #0x10]
L0077  str      x8, [sp, #0x110]
L0078  add      x8, sp, #0x120
L0079  str      q0, [sp, #0x100]
L0080  bl       TSVector::op_Multiply
L0081  ldr      x8, [sp, #0x130]
L0082  ldr      q0, [sp, #0x120]
L0083  ldr      q1, [sp, #0x160]
L0084  ldr      x9, [sp, #0x170]
L0085  str      x8, [sp, #0xc0]
L0086  add      x8, sp, #0xe8
L0087  add      x0, sp, #0xd0
L0088  add      x1, sp, #0xb0
L0089  mov      x2, xzr
L0090  str      q0, [sp, #0xb0]
L0091  str      q1, [sp, #0xd0]
L0092  str      x9, [sp, #0xe0]
L0093  bl       TSVector::op_Addition
L0094  ldr      x8, [sp, #0xf8]
L0095  ldur     q0, [sp, #0xe8]
L0096  str      x8, [sp, #0x130]
L0097  str      q0, [sp, #0x120]
L0098  str      x8, [x23, #0x10]
L0099  str      q0, [x23]
L0100  ldr      x0, [x27]
L0101  ldr      w8, [x0, #0xe0]
L0102  cbnz     w8, L0105
L0103  bl       ext_00016
L0104  ldr      x0, [x27]
L0105  ldr      x8, [x0, #0xb8]
L0106  mov      x1, x24
L0107  mov      x2, xzr
L0108  ldr      x0, [x8, #0x18]
L0109  bl       FP::op_Addition
L0110  ldr      x8, [x25, #0x10]
L0111  cbz      x8, L0248
L0112  ldr      x9, [x8, #0x40]
L0113  cbz      x9, L0248
L0114  ldr      w8, [x22, #0x10]
L0115  ldr      x24, [x9, #0x40]
L0116  mov      x25, x0
L0117  sub      w9, w8, #2
L0118  cmp      w9, #2
L0119  b.lo     L0153
L0120  cmp      w8, #1
L0121  b.eq     L0196
L0122  cbnz     w8, L0238
L0123  ldr      x8, [x23, #0x10]
L0124  ldr      q0, [x23]
L0125  str      x8, [sp, #0x170]
L0126  str      q0, [sp, #0x160]
L0127  ldr      x8, [x22, #0x20]
L0128  cbz      x8, L0248
L0129  ldr      x0, [x27]
L0130  ldr      x20, [x8, #0x10]
L0131  ldr      w9, [x0, #0xe0]
L0132  cbnz     w9, L0134
L0133  bl       ext_00016
L0134  mov      x0, x20
L0135  mov      x1, x25
L0136  mov      x2, xzr
L0137  bl       FP::op_Multiply
L0138  mov      x1, x21
L0139  mov      x2, xzr
L0140  bl       FP::op_Multiply
L0141  cbz      x24, L0248
L0142  ldr      q0, [sp, #0x160]
L0143  ldr      x8, [sp, #0x170]
L0144  mov      x2, x0
L0145  add      x1, sp, #0x90
L0146  mov      x0, x24
L0147  mov      w3, w19
L0148  mov      x4, xzr
L0149  str      q0, [sp, #0x90]
L0150  str      x8, [sp, #0xa0]
L0151  bl       ActorPhysics::SphereOverlapActor
L0152  b        L0239
L0153  ldr      x22, [x22, #0x28]
L0154  ldr      x8, [x23, #0x10]
L0155  ldr      q0, [x23]
L0156  str      x8, [sp, #0x170]
L0157  str      q0, [sp, #0x160]
L0158  cbz      x22, L0248
L0159  ldr      x0, [x27]
L0160  ldr      x21, [x22, #0x18]
L0161  ldr      w8, [x0, #0xe0]
L0162  cbnz     w8, L0164
L0163  bl       ext_00016
L0164  mov      x0, x21
L0165  mov      x1, x25
L0166  mov      x2, xzr
L0167  bl       FP::op_Multiply
L0168  ldr      x8, [x22, #0x10]
L0169  mov      x21, x0
L0170  mov      x1, x25
L0171  mov      x2, xzr
L0172  mov      x0, x8
L0173  bl       FP::op_Multiply
L0174  ldr      x8, [x20, #0x10]
L0175  ldr      q0, [x20]
L0176  str      x8, [sp, #0x150]
L0177  str      q0, [sp, #0x140]
L0178  cbz      x24, L0248
L0179  ldr      q0, [sp, #0x160]
L0180  ldr      x8, [sp, #0x170]
L0181  ldr      q1, [sp, #0x140]
L0182  ldr      x9, [sp, #0x150]
L0183  mov      x3, x0
L0184  add      x1, sp, #0x30
L0185  add      x4, sp, #0x10
L0186  mov      x0, x24
L0187  mov      x2, x21
L0188  mov      w5, w19
L0189  mov      x6, xzr
L0190  str      q0, [sp, #0x30]
L0191  str      x8, [sp, #0x40]
L0192  str      q1, [sp, #0x10]
L0193  str      x9, [sp, #0x20]
L0194  bl       ActorPhysics::BoxOverlapActor
L0195  b        L0239
L0196  ldr      x8, [x23, #0x10]
L0197  ldr      q0, [x23]
L0198  str      x8, [sp, #0x170]
L0199  str      q0, [sp, #0x160]
L0200  ldr      x8, [x22, #0x20]
L0201  cbz      x8, L0248
L0202  ldr      x0, [x27]
L0203  ldr      x23, [x8, #0x10]
L0204  ldr      w9, [x0, #0xe0]
L0205  cbnz     w9, L0207
L0206  bl       ext_00016
L0207  mov      x0, x23
L0208  mov      x1, x25
L0209  mov      x2, xzr
L0210  bl       FP::op_Multiply
L0211  mov      x1, x21
L0212  mov      x2, xzr
L0213  bl       FP::op_Multiply
L0214  ldr      x8, [x20, #0x10]
L0215  ldr      q0, [x20]
L0216  str      x8, [sp, #0x150]
L0217  str      q0, [sp, #0x140]
L0218  ldr      x8, [x22, #0x20]
L0219  cbz      x8, L0248
L0220  cbz      x24, L0248
L0221  ldr      x4, [x8, #0x18]
L0222  ldr      q0, [sp, #0x160]
L0223  ldr      x8, [sp, #0x170]
L0224  ldr      q1, [sp, #0x140]
L0225  ldr      x9, [sp, #0x150]
L0226  mov      x2, x0
L0227  add      x1, sp, #0x70
L0228  add      x3, sp, #0x50
L0229  mov      x0, x24
L0230  mov      w5, w19
L0231  mov      x6, xzr
L0232  str      q0, [sp, #0x70]
L0233  str      x8, [sp, #0x80]
L0234  str      q1, [sp, #0x50]
L0235  str      x9, [sp, #0x60]
L0236  bl       ActorPhysics::RangeOverlapActor
L0237  b        L0239
L0238  mov      w0, wzr
L0239  ldp      x29, x30, [sp, #0x1d0]
L0240  ldp      x20, x19, [sp, #0x1c0]
L0241  ldp      x22, x21, [sp, #0x1b0]
L0242  ldp      x24, x23, [sp, #0x1a0]
L0243  ldp      x26, x25, [sp, #0x190]
L0244  ldp      x28, x27, [sp, #0x180]
L0245  and      w0, w0, #1
L0246  add      sp, sp, #0x1e0
L0247  ret
L0248  bl       ext_00011

; 99760  SkillShootUtil::CheckShootPointTarget(center, forward, param, targetList, listResult, gainVal, scaleCurNum)
L0000  sub      sp, sp, #0x1e0
L0001  stp      x28, x27, [sp, #0x180]
L0002  stp      x26, x25, [sp, #0x190]
L0003  stp      x24, x23, [sp, #0x1a0]
L0004  stp      x22, x21, [sp, #0x1b0]
L0005  stp      x20, x19, [sp, #0x1c0]
L0006  stp      x29, x30, [sp, #0x1d0]
L0007  adrp     x27, ext_00000
L0008  ldrb     w8, [x27, #0xf5b]
L0009  mov      x22, x7
L0010  mov      x25, x6
L0011  mov      x19, x5
L0012  mov      x20, x4
L0013  mov      x23, x3
L0014  mov      x21, x2
L0015  mov      x24, x1
L0016  mov      x26, x0
L0017  tbnz     w8, #0, L0029
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x698]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0xaa0]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0x688]
L0026  bl       ext_00002
L0027  mov      w8, #1
L0028  strb     w8, [x27, #0xf5b]
L0029  cbz      x23, L0249
L0030  ldr      x29, [x23, #0x18]
L0031  cbz      x29, L0249
L0032  adrp     x8, ext_00001
L0033  ldr      x8, [x8, #0xaa0]
L0034  adrp     x28, ext_00001
L0035  ldr      x27, [x29, #0x10]
L0036  ldr      x0, [x8]
L0037  ldr      w8, [x0, #0xe0]
L0038  ldr      x28, [x28, #0x698]
L0039  cbnz     w8, L0041
L0040  bl       ext_00016
L0041  mov      x0, x27
L0042  mov      x1, xzr
L0043  bl       TSMath::Abs
L0044  ldr      x8, [x28]
L0045  mov      x27, x0
L0046  ldr      w9, [x8, #0xe0]
L0047  cbnz     w9, L0051
L0048  mov      x0, x8
L0049  bl       ext_00016
L0050  ldr      x8, [x28]
L0051  ldr      x8, [x8, #0xb8]
L0052  mov      x0, x27
L0053  mov      x2, xzr
L0054  ldr      x1, [x8, #0x58]
L0055  bl       FP::op_GreaterThan
L0056  tbz      w0, #0, L0101
L0057  adrp     x8, ext_00001
L0058  ldr      x8, [x8, #0x688]
L0059  ldr      x9, [x24, #0x10]
L0060  ldr      q0, [x24]
L0061  ldr      x0, [x8]
L0062  str      x9, [sp, #0x170]
L0063  str      q0, [sp, #0x160]
L0064  ldr      w8, [x0, #0xe0]
L0065  cbnz     w8, L0067
L0066  bl       ext_00016
L0067  add      x8, sp, #0x120
L0068  mov      x0, x21
L0069  mov      x1, xzr
L0070  bl       TSVector::get_normalized
L0071  ldr      q0, [sp, #0x120]
L0072  ldr      x8, [sp, #0x130]
L0073  add      x0, sp, #0x100
L0074  mov      x2, xzr
L0075  str      q0, [sp, #0x140]
L0076  str      x8, [sp, #0x150]
L0077  ldr      x1, [x29, #0x10]
L0078  str      x8, [sp, #0x110]
L0079  add      x8, sp, #0x120
L0080  str      q0, [sp, #0x100]
L0081  bl       TSVector::op_Multiply
L0082  ldr      x8, [sp, #0x130]
L0083  ldr      q0, [sp, #0x120]
L0084  ldr      q1, [sp, #0x160]
L0085  ldr      x9, [sp, #0x170]
L0086  str      x8, [sp, #0xc0]
L0087  add      x8, sp, #0xe8
L0088  add      x0, sp, #0xd0
L0089  add      x1, sp, #0xb0
L0090  mov      x2, xzr
L0091  str      q0, [sp, #0xb0]
L0092  str      q1, [sp, #0xd0]
L0093  str      x9, [sp, #0xe0]
L0094  bl       TSVector::op_Addition
L0095  ldr      x8, [sp, #0xf8]
L0096  ldur     q0, [sp, #0xe8]
L0097  str      x8, [sp, #0x130]
L0098  str      q0, [sp, #0x120]
L0099  str      x8, [x24, #0x10]
L0100  str      q0, [x24]
L0101  ldr      x0, [x28]
L0102  ldr      w8, [x0, #0xe0]
L0103  cbnz     w8, L0106
L0104  bl       ext_00016
L0105  ldr      x0, [x28]
L0106  ldr      x8, [x0, #0xb8]
L0107  mov      x1, x25
L0108  mov      x2, xzr
L0109  ldr      x0, [x8, #0x18]
L0110  bl       FP::op_Addition
L0111  ldr      x8, [x26, #0x10]
L0112  cbz      x8, L0249
L0113  ldr      x9, [x8, #0x40]
L0114  cbz      x9, L0249
L0115  ldr      w8, [x23, #0x10]
L0116  ldr      x25, [x9, #0x40]
L0117  mov      x26, x0
L0118  sub      w9, w8, #2
L0119  cmp      w9, #2
L0120  b.lo     L0155
L0121  cmp      w8, #1
L0122  b.eq     L0199
L0123  cbnz     w8, L0241
L0124  ldr      x8, [x24, #0x10]
L0125  ldr      q0, [x24]
L0126  str      x8, [sp, #0x170]
L0127  str      q0, [sp, #0x160]
L0128  ldr      x8, [x23, #0x20]
L0129  cbz      x8, L0249
L0130  ldr      x0, [x28]
L0131  ldr      x21, [x8, #0x10]
L0132  ldr      w9, [x0, #0xe0]
L0133  cbnz     w9, L0135
L0134  bl       ext_00016
L0135  mov      x0, x21
L0136  mov      x1, x26
L0137  mov      x2, xzr
L0138  bl       FP::op_Multiply
L0139  mov      x1, x22
L0140  mov      x2, xzr
L0141  bl       FP::op_Multiply
L0142  cbz      x25, L0249
L0143  ldr      q0, [sp, #0x160]
L0144  ldr      x8, [sp, #0x170]
L0145  mov      x2, x0
L0146  add      x1, sp, #0x90
L0147  mov      x0, x25
L0148  mov      x3, x20
L0149  mov      x4, x19
L0150  mov      x5, xzr
L0151  str      q0, [sp, #0x90]
L0152  str      x8, [sp, #0xa0]
L0153  bl       ActorPhysics::SphereOverlapActor
L0154  b        L0241
L0155  ldr      x23, [x23, #0x28]
L0156  ldr      x8, [x24, #0x10]
L0157  ldr      q0, [x24]
L0158  str      x8, [sp, #0x170]
L0159  str      q0, [sp, #0x160]
L0160  cbz      x23, L0249
L0161  ldr      x0, [x28]
L0162  ldr      x22, [x23, #0x18]
L0163  ldr      w8, [x0, #0xe0]
L0164  cbnz     w8, L0166
L0165  bl       ext_00016
L0166  mov      x0, x22
L0167  mov      x1, x26
L0168  mov      x2, xzr
L0169  bl       FP::op_Multiply
L0170  ldr      x8, [x23, #0x10]
L0171  mov      x22, x0
L0172  mov      x1, x26
L0173  mov      x2, xzr
L0174  mov      x0, x8
L0175  bl       FP::op_Multiply
L0176  ldr      x8, [x21, #0x10]
L0177  ldr      q0, [x21]
L0178  str      x8, [sp, #0x150]
L0179  str      q0, [sp, #0x140]
L0180  cbz      x25, L0249
L0181  ldr      q0, [sp, #0x160]
L0182  ldr      x8, [sp, #0x170]
L0183  ldr      q1, [sp, #0x140]
L0184  ldr      x9, [sp, #0x150]
L0185  mov      x3, x0
L0186  add      x1, sp, #0x30
L0187  add      x4, sp, #0x10
L0188  mov      x0, x25
L0189  mov      x2, x22
L0190  mov      x5, x20
L0191  mov      x6, x19
L0192  mov      x7, xzr
L0193  str      q0, [sp, #0x30]
L0194  str      x8, [sp, #0x40]
L0195  str      q1, [sp, #0x10]
L0196  str      x9, [sp, #0x20]
L0197  bl       ActorPhysics::BoxOverlapActor
L0198  b        L0241
L0199  ldr      x8, [x24, #0x10]
L0200  ldr      q0, [x24]
L0201  str      x8, [sp, #0x170]
L0202  str      q0, [sp, #0x160]
L0203  ldr      x8, [x23, #0x20]
L0204  cbz      x8, L0249
L0205  ldr      x0, [x28]
L0206  ldr      x24, [x8, #0x10]
L0207  ldr      w9, [x0, #0xe0]
L0208  cbnz     w9, L0210
L0209  bl       ext_00016
L0210  mov      x0, x24
L0211  mov      x1, x26
L0212  mov      x2, xzr
L0213  bl       FP::op_Multiply
L0214  mov      x1, x22
L0215  mov      x2, xzr
L0216  bl       FP::op_Multiply
L0217  ldr      x8, [x21, #0x10]
L0218  ldr      q0, [x21]
L0219  str      x8, [sp, #0x150]
L0220  str      q0, [sp, #0x140]
L0221  ldr      x8, [x23, #0x20]
L0222  cbz      x8, L0249
L0223  cbz      x25, L0249
L0224  ldr      x4, [x8, #0x18]
L0225  ldr      q0, [sp, #0x160]
L0226  ldr      x8, [sp, #0x170]
L0227  ldr      q1, [sp, #0x140]
L0228  ldr      x9, [sp, #0x150]
L0229  mov      x2, x0
L0230  add      x1, sp, #0x70
L0231  add      x3, sp, #0x50
L0232  mov      x0, x25
L0233  mov      x5, x20
L0234  mov      x6, x19
L0235  mov      x7, xzr
L0236  str      q0, [sp, #0x70]
L0237  str      x8, [sp, #0x80]
L0238  str      q1, [sp, #0x50]
L0239  str      x9, [sp, #0x60]
L0240  bl       ActorPhysics::RangeOverlapActor
L0241  ldp      x29, x30, [sp, #0x1d0]
L0242  ldp      x20, x19, [sp, #0x1c0]
L0243  ldp      x22, x21, [sp, #0x1b0]
L0244  ldp      x24, x23, [sp, #0x1a0]
L0245  ldp      x26, x25, [sp, #0x190]
L0246  ldp      x28, x27, [sp, #0x180]
L0247  add      sp, sp, #0x1e0
L0248  ret
L0249  bl       ext_00011

; 99761  SkillShootUtil::CanTriggerTarget(triggleParam, targetData, skillId, recordOwner, extraData)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  cbz      x2, L0044
L0005  ldr      x23, [x2, #0x28]
L0006  mov      x24, x2
L0007  mov      x25, x1
L0008  mov      x22, x0
L0009  mov      x0, x23
L0010  mov      x1, xzr
L0011  mov      x2, xzr
L0012  mov      x21, x5
L0013  mov      x19, x4
L0014  mov      w20, w3
L0015  bl       ActorEntity::op_Equality
L0016  tbz      w0, #0, L0023
L0017  ldp      x19, x30, [sp, #0x30]
L0018  ldp      x21, x20, [sp, #0x20]
L0019  ldp      x23, x22, [sp, #0x10]
L0020  mov      w0, wzr
L0021  ldp      x25, x24, [sp], #0x40
L0022  ret
L0023  cbz      x25, L0044
L0024  ldrb     w8, [x25, #0x24]
L0025  cbz      w8, L0038
L0026  ldrb     w8, [x25, #0x25]
L0027  cbz      w8, L0041
L0028  mov      x0, x22
L0029  mov      x1, x21
L0030  mov      x2, x23
L0031  mov      w3, w20
L0032  mov      x4, x19
L0033  ldp      x19, x30, [sp, #0x30]
L0034  ldp      x21, x20, [sp, #0x20]
L0035  ldp      x23, x22, [sp, #0x10]
L0036  ldp      x25, x24, [sp], #0x40
L0037  b        SkillShootUtil::CheckRepeatTargetInterval
L0038  ldrb     w8, [x24, #0x30]
L0039  cbnz     w8, L0017
L0040  b        L0026
L0041  ldrb     w8, [x24, #0x31]
L0042  cbnz     w8, L0017
L0043  b        L0028
L0044  bl       ext_00011

; 99762  SkillShootUtil::CanTriggerKillTarget(triggleParam, target, extraData)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0028
L0003  ldr      w8, [x1, #0x10]
L0004  mov      w9, #0x28
L0005  cmp      w8, #0xf
L0006  mov      w8, #0x2c
L0007  csel     x8, x8, x9, eq
L0008  ldr      w20, [x1, x8]
L0009  cbz      w20, L0022
L0010  mov      x19, x2
L0011  mov      x0, x2
L0012  mov      x1, xzr
L0013  mov      x2, xzr
L0014  bl       ActorEntity::op_Inequality
L0015  tbz      w0, #0, L0022
L0016  cbz      x19, L0028
L0017  mov      x0, x19
L0018  mov      w1, w20
L0019  mov      x2, xzr
L0020  bl       ActorEntity::CheckSetBuffStateId
L0021  tbz      w0, #0, L0026
L0022  mov      w0, #1
L0023  ldp      x19, x30, [sp, #0x10]
L0024  ldr      x20, [sp], #0x20
L0025  ret
L0026  mov      w0, wzr
L0027  b        L0023
L0028  bl       ext_00011

; 99763  SkillShootUtil::CheckRepeatTargetInterval(extraData, target, skillId, recordOwner)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xf5c]
L0007  mov      x24, x4
L0008  mov      w21, w3
L0009  mov      x23, x2
L0010  mov      x22, x1
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0027
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0xc28]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00241
L0017  ldr      x0, [x0, #0xc30]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0x698]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00137
L0023  ldr      x0, [x0, #0x480]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x20, #0xf5c]
L0027  str      xzr, [sp, #8]
L0028  cbz      x22, L0112
L0029  ldr      w8, [x22, #0x18]
L0030  cbz      w8, L0112
L0031  adrp     x25, ext_00001
L0032  ldr      x25, [x25, #0x698]
L0033  ldr      x20, [x22, #0x10]
L0034  ldr      x0, [x25]
L0035  ldr      w8, [x0, #0xe0]
L0036  cbnz     w8, L0039
L0037  bl       ext_00016
L0038  ldr      x0, [x25]
L0039  ldr      x8, [x0, #0xb8]
L0040  mov      x0, x20
L0041  mov      x2, xzr
L0042  ldr      x1, [x8, #0x30]
L0043  bl       FP::op_LessThanOrEqual
L0044  mov      w8, w0
L0045  mov      w0, #1
L0046  cbz      w21, L0113
L0047  tbnz     w8, #0, L0113
L0048  mov      x0, x24
L0049  mov      x1, xzr
L0050  mov      x2, xzr
L0051  bl       ActorEntity::op_Equality
L0052  tst      w0, #1
L0053  csel     x24, x23, x24, ne
L0054  cbz      x23, L0119
L0055  adrp     x26, ext_00137
L0056  ldr      x26, [x26, #0x480]
L0057  mov      x0, x23
L0058  mov      x1, xzr
L0059  bl       ActorEntity::get_ActorID
L0060  ldr      x8, [x26]
L0061  ldr      w22, [x22, #0x18]
L0062  mov      w23, w0
L0063  ldr      w9, [x8, #0xe0]
L0064  cbnz     w9, L0067
L0065  mov      x0, x8
L0066  bl       ext_00016
L0067  mov      w0, w23
L0068  mov      w1, w21
L0069  mov      w2, w22
L0070  mov      x3, xzr
L0071  bl       ResBinUtil::MakeStringKey
L0072  cbz      x24, L0119
L0073  ldr      x22, [x24, #0x110]
L0074  cbz      x22, L0119
L0075  adrp     x8, ext_00241
L0076  ldr      x8, [x8, #0xc28]
L0077  mov      x21, x0
L0078  add      x2, sp, #8
L0079  mov      x0, x22
L0080  ldr      x3, [x8]
L0081  mov      x1, x21
L0082  bl       ext_00322
L0083  tbz      w0, #0, L0103
L0084  ldr      x8, [x19, #0x10]
L0085  cbz      x8, L0119
L0086  ldr      x0, [x25]
L0087  ldr      x23, [x8, #0x20]
L0088  ldr      x24, [sp, #8]
L0089  ldr      w8, [x0, #0xe0]
L0090  cbnz     w8, L0092
L0091  bl       ext_00016
L0092  mov      x0, x24
L0093  mov      x1, x20
L0094  mov      x2, xzr
L0095  bl       FP::op_Addition
L0096  mov      x1, x0
L0097  mov      x0, x23
L0098  mov      x2, xzr
L0099  bl       FP::op_LessThan
L0100  tbz      w0, #0, L0103
L0101  mov      w0, wzr
L0102  b        L0113
L0103  ldr      x8, [x19, #0x10]
L0104  cbz      x8, L0119
L0105  adrp     x9, ext_00241
L0106  ldr      x9, [x9, #0xc30]
L0107  ldr      x2, [x8, #0x20]
L0108  mov      x0, x22
L0109  mov      x1, x21
L0110  ldr      x3, [x9]
L0111  bl       ext_00323
L0112  mov      w0, #1
L0113  ldp      x19, x30, [sp, #0x40]
L0114  ldp      x21, x20, [sp, #0x30]
L0115  ldp      x23, x22, [sp, #0x20]
L0116  ldp      x25, x24, [sp, #0x10]
L0117  ldr      x26, [sp], #0x50
L0118  ret
L0119  bl       ext_00011

; 99764  SkillShootUtil::GetShootPointTargetList(side, targetType, ignoreActor)
L0000  str      x30, [sp, #-0x10]!
L0001  cmp      w2, #1
L0002  b.eq     L0011
L0003  cbnz     w2, L0022
L0004  ldr      x8, [x0, #0x10]
L0005  cbz      x8, L0025
L0006  ldr      x0, [x8, #0x40]
L0007  cbz      x0, L0025
L0008  mov      x2, xzr
L0009  ldr      x30, [sp], #0x10
L0010  b        ActorEntityMgr::GetAllEnemyActors
L0011  ldr      x8, [x0, #0x10]
L0012  cbz      x8, L0025
L0013  ldr      x0, [x8, #0x40]
L0014  cbz      x0, L0025
L0015  mov      w5, #1
L0016  mov      w2, wzr
L0017  mov      w3, wzr
L0018  mov      w4, wzr
L0019  mov      x6, xzr
L0020  ldr      x30, [sp], #0x10
L0021  b        ActorEntityMgr::GetAllActorsBySide
L0022  mov      x0, xzr
L0023  ldr      x30, [sp], #0x10
L0024  ret
L0025  bl       ext_00011

; 99765  SkillShootUtil::GetAllEnemyFlyBulletList(side, containsBossBullet)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0009
L0003  ldr      x0, [x8, #0x70]
L0004  cbz      x0, L0009
L0005  and      w2, w2, #1
L0006  mov      x3, xzr
L0007  ldr      x30, [sp], #0x10
L0008  b        BulletMgr::GetFlyBulletListBySide
L0009  bl       ext_00011
