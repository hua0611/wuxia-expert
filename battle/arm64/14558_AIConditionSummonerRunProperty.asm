; 98263  AIConditionSummonerRunProperty::OnCheck(context)
L0000  sub      sp, sp, #0x70
L0001  stp      x28, x27, [sp, #0x10]
L0002  stp      x26, x25, [sp, #0x20]
L0003  stp      x24, x23, [sp, #0x30]
L0004  stp      x22, x21, [sp, #0x40]
L0005  stp      x20, x19, [sp, #0x50]
L0006  stp      x29, x30, [sp, #0x60]
L0007  adrp     x21, ext_00000
L0008  ldrb     w8, [x21, #0x771]
L0009  mov      x19, x1
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0026
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xa50]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0xcb0]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0xcb8]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x21, #0x771]
L0026  ldr      x8, [x20, #0x20]
L0027  cbz      x8, L0258
L0028  ldr      x21, [x8, #0x18]
L0029  cbz      x21, L0258
L0030  adrp     x29, ext_00001
L0031  ldr      x29, [x29, #0x698]
L0032  ldr      x0, [x29]
L0033  ldr      w8, [x0, #0xe0]
L0034  cbnz     w8, L0036
L0035  bl       ext_00016
L0036  ldr      w8, [x21, #0x18]
L0037  cbz      w8, L0259
L0038  add      x0, x21, #0x20
L0039  mov      x1, xzr
L0040  bl       FP::AsInt
L0041  ldr      x8, [x20, #0x20]
L0042  cbz      x8, L0258
L0043  ldr      x8, [x8, #0x18]
L0044  cbz      x8, L0258
L0045  ldr      w9, [x8, #0x18]
L0046  cmp      w9, #1
L0047  b.ls     L0259
L0048  mov      w22, w0
L0049  add      x0, x8, #0x28
L0050  mov      x1, xzr
L0051  bl       FP::AsInt
L0052  cbz      x19, L0258
L0053  ldr      x8, [x19, #0x10]
L0054  cbz      x8, L0258
L0055  mov      w21, w0
L0056  ldr      x0, [x8, #0x40]
L0057  cbz      x0, L0258
L0058  mov      w1, w22
L0059  bl       ActorEntityMgr::GetActorListByConfigId
L0060  cbz      x0, L0258
L0061  ldr      w8, [x0, #0x18]
L0062  mov      x22, x0
L0063  mov      w0, wzr
L0064  cmp      w8, w21
L0065  b.lt     L0248
L0066  cmp      w8, #1
L0067  b.lt     L0248
L0068  stp      w21, wzr, [sp, #8]
L0069  adrp     x21, ext_00001
L0070  ldr      x21, [x21, #0xcb8]
L0071  mov      w23, wzr
L0072  ldr      x2, [x21]
L0073  mov      x0, x22
L0074  mov      w1, w23
L0075  bl       ext_00039
L0076  ldr      x8, [x19, #0x10]
L0077  cbz      x8, L0258
L0078  mov      x27, x0
L0079  cbz      x0, L0258
L0080  ldr      x9, [x20, #0x20]
L0081  cbz      x9, L0258
L0082  ldr      x9, [x9, #0x18]
L0083  cbz      x9, L0258
L0084  ldr      w10, [x9, #0x18]
L0085  cmp      w10, #5
L0086  b.ls     L0259
L0087  ldr      x0, [x29]
L0088  ldr      x24, [x8, #0x20]
L0089  ldr      x25, [x27, #0xb8]
L0090  ldr      x26, [x9, #0x48]
L0091  ldr      w8, [x0, #0xe0]
L0092  cbnz     w8, L0094
L0093  bl       ext_00016
L0094  mov      x0, x25
L0095  mov      x1, x26
L0096  mov      x2, xzr
L0097  bl       FP::op_Addition
L0098  mov      x1, x0
L0099  mov      x0, x24
L0100  mov      x2, xzr
L0101  bl       FP::op_LessThan
L0102  tbnz     w0, #0, L0243
L0103  ldr      x8, [x20, #0x20]
L0104  cbz      x8, L0258
L0105  ldr      x24, [x8, #0x18]
L0106  cbz      x24, L0258
L0107  ldr      x0, [x29]
L0108  ldr      w8, [x0, #0xe0]
L0109  cbnz     w8, L0111
L0110  bl       ext_00016
L0111  ldr      w8, [x24, #0x18]
L0112  cmp      w8, #2
L0113  b.ls     L0259
L0114  add      x0, x24, #0x30
L0115  mov      x1, xzr
L0116  bl       FP::AsInt
L0117  adrp     x8, ext_00001
L0118  ldr      x9, [x29]
L0119  ldr      x8, [x8, #0xa50]
L0120  mov      w28, w0
L0121  ldr      x9, [x9, #0xb8]
L0122  ldr      x8, [x8]
L0123  ldr      x26, [x9, #0x30]
L0124  ldr      w10, [x8, #0xe0]
L0125  cbnz     w10, L0128
L0126  mov      x0, x8
L0127  bl       ext_00016
L0128  mov      w0, wzr
L0129  mov      x1, xzr
L0130  bl       Int128::op_Implicit
L0131  mov      x24, x0
L0132  cmp      w28, #3
L0133  mov      x25, x1
L0134  b.eq     L0150
L0135  cmp      w28, #2
L0136  b.eq     L0146
L0137  cmp      w28, #1
L0138  b.ne     L0153
L0139  ldr      x0, [x27, #0x188]
L0140  cbz      x0, L0258
L0141  mov      x1, xzr
L0142  bl       ActorData::get_RealHp
L0143  mov      x24, x0
L0144  mov      x25, x1
L0145  b        L0153
L0146  ldr      x8, [x27, #0x188]
L0147  cbz      x8, L0258
L0148  ldr      x26, [x8, #0x50]
L0149  b        L0153
L0150  ldr      x8, [x27, #0x188]
L0151  cbz      x8, L0258
L0152  ldr      x26, [x8, #0xa8]
L0153  ldr      x8, [x20, #0x20]
L0154  cbz      x8, L0258
L0155  ldr      x27, [x8, #0x18]
L0156  cbz      x27, L0258
L0157  ldr      x0, [x29]
L0158  ldr      w8, [x0, #0xe0]
L0159  cbnz     w8, L0161
L0160  bl       ext_00016
L0161  ldr      w8, [x27, #0x18]
L0162  cmp      w8, #3
L0163  b.ls     L0259
L0164  add      x0, x27, #0x38
L0165  mov      x1, xzr
L0166  bl       FP::AsInt
L0167  tbnz     w0, #0x1f, L0243
L0168  ldr      x8, [x20, #0x10]
L0169  cbz      x8, L0258
L0170  ldr      w9, [x8, #0x18]
L0171  cmp      w0, w9
L0172  b.ge     L0243
L0173  cmp      w28, #1
L0174  b.ne     L0219
L0175  ldr      x9, [x20, #0x18]
L0176  cbz      x9, L0258
L0177  ldr      w8, [x9, #0x18]
L0178  cmp      w0, w8
L0179  b.hs     L0259
L0180  ldr      x8, [x20, #0x20]
L0181  cbz      x8, L0258
L0182  ldr      x26, [x8, #0x18]
L0183  cbz      x26, L0258
L0184  ldr      x8, [x29]
L0185  add      x9, x9, w0, sxtw #3
L0186  ldr      x27, [x9, #0x20]
L0187  ldr      w10, [x8, #0xe0]
L0188  cbnz     w10, L0191
L0189  mov      x0, x8
L0190  bl       ext_00016
L0191  ldr      w8, [x26, #0x18]
L0192  cmp      w8, #4
L0193  b.ls     L0259
L0194  add      x0, x26, #0x40
L0195  mov      x1, xzr
L0196  bl       FP::AsLong
L0197  adrp     x8, ext_00001
L0198  ldr      x8, [x8, #0xa50]
L0199  mov      x26, x0
L0200  ldr      x8, [x8]
L0201  ldr      w9, [x8, #0xe0]
L0202  cbnz     w9, L0205
L0203  mov      x0, x8
L0204  bl       ext_00016
L0205  mov      x0, x26
L0206  mov      x1, xzr
L0207  bl       Int128::op_Implicit
L0208  cbz      x27, L0258
L0209  mov      x3, x0
L0210  ldr      x8, [x27, #0x18]
L0211  ldr      x0, [x27, #0x40]
L0212  ldr      x5, [x27, #0x28]
L0213  mov      x4, x1
L0214  mov      x1, x24
L0215  mov      x2, x25
L0216  blr      x8
L0217  tbnz     w0, #0, L0238
L0218  b        L0243
L0219  cmp      w0, w9
L0220  b.hs     L0259
L0221  ldr      x9, [x20, #0x20]
L0222  cbz      x9, L0258
L0223  ldr      x9, [x9, #0x18]
L0224  cbz      x9, L0258
L0225  ldr      w10, [x9, #0x18]
L0226  cmp      w10, #4
L0227  b.ls     L0259
L0228  add      x8, x8, w0, sxtw #3
L0229  ldr      x8, [x8, #0x20]
L0230  cbz      x8, L0258
L0231  ldr      x2, [x9, #0x40]
L0232  ldr      x9, [x8, #0x18]
L0233  ldr      x0, [x8, #0x40]
L0234  ldr      x3, [x8, #0x28]
L0235  mov      x1, x26
L0236  blr      x9
L0237  tbz      w0, #0, L0243
L0238  ldp      w8, w9, [sp, #8]
L0239  add      w9, w9, #1
L0240  cmp      w9, w8
L0241  str      w9, [sp, #0xc]
L0242  b.ge     L0256
L0243  ldr      w8, [x22, #0x18]
L0244  add      w23, w23, #1
L0245  cmp      w23, w8
L0246  b.lt     L0072
L0247  mov      w0, wzr
L0248  ldp      x29, x30, [sp, #0x60]
L0249  ldp      x20, x19, [sp, #0x50]
L0250  ldp      x22, x21, [sp, #0x40]
L0251  ldp      x24, x23, [sp, #0x30]
L0252  ldp      x26, x25, [sp, #0x20]
L0253  ldp      x28, x27, [sp, #0x10]
L0254  add      sp, sp, #0x70
L0255  ret
L0256  mov      w0, #1
L0257  b        L0248
L0258  bl       ext_00011
L0259  bl       ext_00012

; 98264  AIConditionSummonerRunProperty::.ctor()
L0000  b        AICondition::.ctor
