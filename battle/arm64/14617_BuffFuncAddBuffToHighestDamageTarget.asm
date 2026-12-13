; 98645  BuffFuncAddBuffToHighestDamageTarget::OnCreate()
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xc9f]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0026
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00023
L0013  ldr      x0, [x0, #0x558]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00023
L0016  ldr      x0, [x0, #0x538]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00023
L0019  ldr      x0, [x0, #0x548]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00191
L0022  ldr      x0, [x0, #0xb60]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x20, #0xc9f]
L0026  ldr      x8, [x19, #0x18]
L0027  cbz      x8, L0229
L0028  ldr      x20, [x8, #0x18]
L0029  cbz      x20, L0229
L0030  adrp     x24, ext_00001
L0031  ldr      x24, [x24, #0x698]
L0032  ldr      x0, [x24]
L0033  ldr      w8, [x0, #0xe0]
L0034  cbnz     w8, L0036
L0035  bl       ext_00016
L0036  ldr      w8, [x20, #0x18]
L0037  cbz      w8, L0243
L0038  add      x0, x20, #0x20
L0039  mov      x1, xzr
L0040  bl       FP::AsInt
L0041  ldr      x8, [x19, #0x18]
L0042  str      w0, [x19, #0x38]
L0043  cbz      x8, L0229
L0044  ldr      x9, [x8, #0x18]
L0045  cbz      x9, L0229
L0046  ldr      w10, [x9, #0x18]
L0047  cmp      w10, #1
L0048  b.ls     L0243
L0049  ldr      x9, [x9, #0x28]
L0050  str      x9, [x19, #0x40]
L0051  ldr      x8, [x8, #0x18]
L0052  cbz      x8, L0229
L0053  ldr      w9, [x8, #0x18]
L0054  cmp      w9, #2
L0055  b.ls     L0243
L0056  adrp     x25, ext_00023
L0057  adrp     x22, ext_00191
L0058  adrp     x23, ext_00023
L0059  ldr      x25, [x25, #0x558]
L0060  ldr      x22, [x22, #0xb60]
L0061  ldr      x23, [x23, #0x548]
L0062  add      x0, x8, #0x30
L0063  mov      x1, xzr
L0064  bl       FP::AsInt
L0065  mov      w26, #4
L0066  mov      w27, #0x40
L0067  str      w0, [x19, #0x48]
L0068  ldr      x8, [x19, #0x18]
L0069  cbz      x8, L0229
L0070  ldr      x20, [x8, #0x18]
L0071  cbz      x20, L0229
L0072  ldr      w8, [x20, #0x18]
L0073  cmp      x26, w8, sxtw
L0074  b.ge     L0154
L0075  ldr      x0, [x24]
L0076  sub      x21, x26, #1
L0077  ldr      w9, [x0, #0xe0]
L0078  cbnz     w9, L0081
L0079  bl       ext_00016
L0080  ldr      w8, [x20, #0x18]
L0081  cmp      x21, x8
L0082  b.hs     L0243
L0083  add      x8, x20, x27
L0084  sub      x0, x8, #8
L0085  mov      x1, xzr
L0086  bl       FP::AsInt
L0087  cmp      w0, #1
L0088  b.lt     L0150
L0089  ldr      x8, [x19, #0x18]
L0090  cbz      x8, L0229
L0091  ldr      x20, [x8, #0x18]
L0092  cbz      x20, L0229
L0093  mov      w21, w0
L0094  ldr      x0, [x24]
L0095  ldr      w8, [x0, #0xe0]
L0096  cbnz     w8, L0098
L0097  bl       ext_00016
L0098  ldr      w8, [x20, #0x18]
L0099  cmp      x26, x8
L0100  b.hs     L0243
L0101  add      x0, x20, x27
L0102  mov      x1, xzr
L0103  bl       FP::AsInt
L0104  ldr      x8, [x19, #0x50]
L0105  cbz      x8, L0229
L0106  ldr      w11, [x8, #0x1c]
L0107  ldr      x9, [x8, #0x10]
L0108  ldr      x10, [x25]
L0109  add      w11, w11, #1
L0110  str      w11, [x8, #0x1c]
L0111  cbz      x9, L0229
L0112  ldrsw    x11, [x8, #0x18]
L0113  ldr      w12, [x9, #0x18]
L0114  mov      w20, w0
L0115  cmp      w11, w12
L0116  b.hs     L0122
L0117  add      w10, w11, #1
L0118  add      x9, x9, x11, lsl #2
L0119  str      w10, [x8, #0x18]
L0120  str      w21, [x9, #0x20]
L0121  b        L0128
L0122  ldr      x9, [x10, #0x20]
L0123  mov      x0, x8
L0124  mov      w1, w21
L0125  ldr      x9, [x9, #0xc0]
L0126  ldr      x2, [x9, #0x70]
L0127  bl       ext_00088
L0128  ldr      x0, [x19, #0x58]
L0129  cbz      x0, L0229
L0130  ldr      w10, [x0, #0x1c]
L0131  ldr      x8, [x0, #0x10]
L0132  ldr      x9, [x25]
L0133  add      w10, w10, #1
L0134  str      w10, [x0, #0x1c]
L0135  cbz      x8, L0229
L0136  ldrsw    x10, [x0, #0x18]
L0137  ldr      w11, [x8, #0x18]
L0138  cmp      w10, w11
L0139  b.hs     L0145
L0140  add      w9, w10, #1
L0141  add      x8, x8, x10, lsl #2
L0142  str      w9, [x0, #0x18]
L0143  str      w20, [x8, #0x20]
L0144  b        L0150
L0145  ldr      x8, [x9, #0x20]
L0146  mov      w1, w20
L0147  ldr      x8, [x8, #0xc0]
L0148  ldr      x2, [x8, #0x70]
L0149  bl       ext_00088
L0150  add      x26, x26, #2
L0151  cmp      x26, #0xa
L0152  add      x27, x27, #0x10
L0153  b.ne     L0068
L0154  mov      x0, x19
L0155  mov      x1, xzr
L0156  bl       BuffBaseFunc::get_Context
L0157  cbz      x0, L0229
L0158  mov      x1, xzr
L0159  bl       BattleContext::get_IsPVPLevel
L0160  tbz      w0, #0, L0230
L0161  ldr      x0, [x19, #0x20]
L0162  cbz      x0, L0229
L0163  mov      x1, xzr
L0164  bl       ActorEntity::get_IsHero
L0165  tbz      w0, #0, L0230
L0166  ldr      w8, [x19, #0x48]
L0167  cmp      w8, #1
L0168  b.ne     L0230
L0169  mov      x0, x19
L0170  mov      x1, xzr
L0171  bl       BuffBaseFunc::get_Context
L0172  cbz      x0, L0229
L0173  ldr      x0, [x0, #0x78]
L0174  cbz      x0, L0186
L0175  ldr      x9, [x0]
L0176  ldr      x8, [x22]
L0177  ldrb     w11, [x9, #0x130]
L0178  ldrb     w10, [x8, #0x130]
L0179  cmp      w11, w10
L0180  b.lo     L0186
L0181  ldr      x9, [x9, #0xc8]
L0182  add      x9, x9, x10, lsl #3
L0183  ldur     x9, [x9, #-8]
L0184  cmp      x9, x8
L0185  b.eq     L0236
L0186  mov      x20, xzr
L0187  mov      x0, x20
L0188  mov      x1, xzr
L0189  mov      x2, xzr
L0190  bl       ActorEntity::op_Equality
L0191  tbnz     w0, #0, L0230
L0192  ldr      x0, [x19, #0x50]
L0193  cbz      x0, L0229
L0194  mov      w21, wzr
L0195  ldr      w8, [x0, #0x18]
L0196  cmp      w21, w8
L0197  b.ge     L0230
L0198  ldr      x2, [x23]
L0199  mov      w1, w21
L0200  bl       ext_00193
L0201  ldr      x8, [x19, #0x58]
L0202  cbz      x8, L0229
L0203  ldr      w9, [x8, #0x18]
L0204  mov      w22, w0
L0205  cmp      w21, w9
L0206  b.ge     L0213
L0207  ldr      x2, [x23]
L0208  mov      x0, x8
L0209  mov      w1, w21
L0210  bl       ext_00193
L0211  mov      w4, w0
L0212  b        L0214
L0213  mov      w4, wzr
L0214  cmp      w22, #1
L0215  b.lt     L0226
L0216  cbz      x20, L0229
L0217  ldr      x0, [x20, #0xa0]
L0218  cbz      x0, L0229
L0219  ldr      x2, [x19, #0x20]
L0220  mov      w1, w22
L0221  mov      w3, wzr
L0222  mov      w5, wzr
L0223  mov      w6, wzr
L0224  mov      x7, xzr
L0225  bl       BuffManger::AddBuff
L0226  ldr      x0, [x19, #0x50]
L0227  add      w21, w21, #1
L0228  cbnz     x0, L0195
L0229  bl       ext_00011
L0230  ldp      x19, x30, [sp, #0x40]
L0231  ldp      x21, x20, [sp, #0x30]
L0232  ldp      x23, x22, [sp, #0x20]
L0233  ldp      x25, x24, [sp, #0x10]
L0234  ldp      x27, x26, [sp], #0x50
L0235  ret
L0236  ldr      x1, [x19, #0x20]
L0237  ldr      w2, [x19, #0x38]
L0238  ldr      x3, [x19, #0x40]
L0239  mov      x4, xzr
L0240  bl       PVPLevelLogic::GetHighestDamageTarget
L0241  mov      x20, x0
L0242  b        L0187
L0243  bl       ext_00012

; 98646  BuffFuncAddBuffToHighestDamageTarget::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x22, ext_00023
L0005  adrp     x21, ext_00194
L0006  ldrb     w8, [x20, #0xca0]
L0007  ldr      x22, [x22, #0x580]
L0008  ldr      x21, [x21, #0x1a0]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00194
L0012  ldr      x0, [x0, #0x1a0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00023
L0015  ldr      x0, [x0, #0x580]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0xca0]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x2, [x21]
L0022  mov      w1, #3
L0023  mov      x20, x0
L0024  bl       ext_00195
L0025  str      x20, [x19, #0x50]
L0026  ldr      x0, [x22]
L0027  bl       ext_00004
L0028  ldr      x2, [x21]
L0029  mov      w1, #3
L0030  mov      x20, x0
L0031  bl       ext_00195
L0032  str      x20, [x19, #0x58]
L0033  mov      x0, x19
L0034  ldp      x19, x30, [sp, #0x20]
L0035  ldp      x21, x20, [sp, #0x10]
L0036  mov      x1, xzr
L0037  ldr      x22, [sp], #0x30
L0038  b        BuffBaseFunc::.ctor
