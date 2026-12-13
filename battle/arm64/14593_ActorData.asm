; 98462  ActorData::get_GlobalAttrData()
L0000  ldr      x0, [x0, #0x40]
L0001  ret

; 98463  ActorData::RegAttrImpact(impactMgr)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xc4b]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_00023
L0009  ldr      x0, [x0, #0xb28]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00184
L0012  ldr      x0, [x0, #0x938]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00184
L0015  ldr      x0, [x0, #0x940]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xc4b]
L0019  ldr      x0, [x20, #0x20]
L0020  cbz      x0, L0062
L0021  adrp     x9, ext_00184
L0022  ldr      x9, [x9, #0x940]
L0023  ldr      w10, [x0, #0x1c]
L0024  ldr      x8, [x0, #0x10]
L0025  ldr      x9, [x9]
L0026  add      w10, w10, #1
L0027  str      w10, [x0, #0x1c]
L0028  cbz      x8, L0062
L0029  ldrsw    x10, [x0, #0x18]
L0030  ldr      w11, [x8, #0x18]
L0031  adrp     x22, ext_00023
L0032  adrp     x21, ext_00184
L0033  ldr      x22, [x22, #0xb28]
L0034  ldr      x21, [x21, #0x938]
L0035  cmp      w10, w11
L0036  b.hs     L0042
L0037  add      w9, w10, #1
L0038  add      x8, x8, x10, lsl #3
L0039  str      w9, [x0, #0x18]
L0040  str      x19, [x8, #0x20]
L0041  b        L0047
L0042  ldr      x8, [x9, #0x20]
L0043  mov      x1, x19
L0044  ldr      x8, [x8, #0xc0]
L0045  ldr      x2, [x8, #0x70]
L0046  bl       ext_00075
L0047  ldr      x0, [x22]
L0048  bl       ext_00004
L0049  ldr      x2, [x21]
L0050  mov      x1, x20
L0051  mov      x3, xzr
L0052  mov      x21, x0
L0053  bl       ext_00024
L0054  cbz      x19, L0062
L0055  mov      w8, #1
L0056  str      x21, [x19, #0x10]
L0057  strb     w8, [x20, #0x38]
L0058  ldp      x19, x30, [sp, #0x20]
L0059  ldp      x21, x20, [sp, #0x10]
L0060  ldr      x22, [sp], #0x30
L0061  ret
L0062  bl       ext_00011

; 98464  ActorData::UnRegAttrImpact(impactMgr)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xc4c]
L0004  mov      x20, x1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00184
L0008  ldr      x0, [x0, #0x948]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xc4c]
L0012  ldr      x0, [x19, #0x20]
L0013  cbz      x0, L0024
L0014  adrp     x8, ext_00184
L0015  ldr      x8, [x8, #0x948]
L0016  mov      x1, x20
L0017  ldr      x2, [x8]
L0018  bl       ext_00115
L0019  mov      w8, #1
L0020  strb     w8, [x19, #0x38]
L0021  ldp      x19, x30, [sp, #0x10]
L0022  ldp      x21, x20, [sp], #0x20
L0023  ret
L0024  bl       ext_00011

; 98465  ActorData::get_AttrData()
L0000  ldr      x0, [x0, #0x28]
L0001  ret

; 98466  ActorData::get_HpPercent()
L0000  ldr      x0, [x0, #0x50]
L0001  ret

; 98467  ActorData::set_TempHp(value)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  adrp     x24, ext_00001
L0006  ldrb     w8, [x22, #0xc4d]
L0007  ldr      x24, [x24, #0xa50]
L0008  mov      x20, x2
L0009  mov      x21, x1
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0017
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xa50]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x22, #0xc4d]
L0017  ldr      x0, [x24]
L0018  ldp      x23, x22, [x19, #0x58]
L0019  ldr      w8, [x0, #0xe0]
L0020  cbnz     w8, L0022
L0021  bl       ext_00016
L0022  mov      x0, x23
L0023  mov      x1, x22
L0024  mov      x2, x21
L0025  mov      x3, x20
L0026  mov      x4, xzr
L0027  bl       Int128::op_Inequality
L0028  tbz      w0, #0, L0065
L0029  ldr      x0, [x24]
L0030  ldp      x23, x22, [x19, #0x58]
L0031  ldr      w8, [x0, #0xe0]
L0032  cbnz     w8, L0034
L0033  bl       ext_00016
L0034  mov      x0, x21
L0035  mov      x1, x20
L0036  mov      x2, x23
L0037  mov      x3, x22
L0038  mov      x4, xzr
L0039  bl       Int128::op_Subtraction
L0040  mov      x22, x0
L0041  mov      x0, x19
L0042  mov      x23, x1
L0043  stp      x21, x20, [x19, #0x58]
L0044  bl       ActorData::RefreshHpPercent
L0045  ldp      x20, x21, [x19, #0x68]
L0046  mov      w0, wzr
L0047  mov      x1, xzr
L0048  bl       Int128::op_Implicit
L0049  mov      x2, x0
L0050  mov      x3, x1
L0051  mov      x0, x20
L0052  mov      x1, x21
L0053  mov      x4, xzr
L0054  bl       Int128::op_GreaterThan
L0055  tbz      w0, #0, L0065
L0056  ldr      x0, [x19, #0x10]
L0057  mov      x1, x22
L0058  mov      x2, x23
L0059  ldp      x19, x30, [sp, #0x30]
L0060  ldp      x21, x20, [sp, #0x20]
L0061  ldp      x23, x22, [sp, #0x10]
L0062  mov      x3, xzr
L0063  ldr      x24, [sp], #0x40
L0064  b        ActorEntityEventHelper::SendActorHpChangedEvent
L0065  ldp      x19, x30, [sp, #0x30]
L0066  ldp      x21, x20, [sp, #0x20]
L0067  ldp      x23, x22, [sp, #0x10]
L0068  ldr      x24, [sp], #0x40
L0069  ret

; 98468  ActorData::get_TempHp()
L0000  ldp      x8, x1, [x0, #0x58]
L0001  mov      x0, x8
L0002  ret

; 98469  ActorData::set_MaxTempHp(value)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x22, ext_00000
L0006  adrp     x26, ext_00001
L0007  ldrb     w8, [x22, #0xc4e]
L0008  ldr      x26, [x26, #0xa50]
L0009  mov      x20, x2
L0010  mov      x21, x1
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0018
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xa50]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x22, #0xc4e]
L0018  stp      x21, x20, [x19, #0x68]
L0019  ldr      x0, [x26]
L0020  ldr      w8, [x0, #0xe0]
L0021  cbnz     w8, L0023
L0022  bl       ext_00016
L0023  mov      w0, wzr
L0024  mov      x1, xzr
L0025  bl       Int128::op_Implicit
L0026  mov      x2, x0
L0027  mov      x3, x1
L0028  mov      x0, x21
L0029  mov      x1, x20
L0030  mov      x4, xzr
L0031  bl       Int128::op_LessThan
L0032  mov      w22, wzr
L0033  tbz      w0, #0, L0236
L0034  ldr      x8, [x19, #0x28]
L0035  cbz      x8, L0288
L0036  ldr      w20, [x8, #0x30]
L0037  cmp      w20, #1
L0038  b.le     L0152
L0039  ldr      x0, [x26]
L0040  ldp      x22, x21, [x8, #0x20]
L0041  ldr      w9, [x0, #0xe0]
L0042  cbnz     w9, L0044
L0043  bl       ext_00016
L0044  mov      x0, x22
L0045  mov      x1, x21
L0046  mov      w2, w20
L0047  mov      x3, xzr
L0048  bl       Int128::op_Multiply
L0049  ldp      x2, x3, [x19, #0x68]
L0050  mov      x4, xzr
L0051  bl       Int128::op_Addition
L0052  ldr      w9, [x19, #0xa0]
L0053  ldr      x8, [x19, #0x28]
L0054  cmp      w9, #1
L0055  csinc    w24, w9, wzr, gt
L0056  cbz      x8, L0288
L0057  mov      x20, x0
L0058  ldr      x0, [x26]
L0059  ldp      x23, x22, [x8, #0x20]
L0060  mov      x21, x1
L0061  ldr      w9, [x0, #0xe0]
L0062  cbnz     w9, L0064
L0063  bl       ext_00016
L0064  sub      w0, w24, #1
L0065  mov      x1, x23
L0066  mov      x2, x22
L0067  mov      x3, xzr
L0068  bl       Int128::op_Multiply
L0069  mov      x22, x0
L0070  mov      x0, x19
L0071  mov      x23, x1
L0072  bl       ActorData::get_RealHp
L0073  mov      x2, x0
L0074  mov      x3, x1
L0075  mov      x0, x22
L0076  mov      x1, x23
L0077  mov      x4, xzr
L0078  bl       Int128::op_Addition
L0079  ldr      x8, [x19, #0x28]
L0080  cbz      x8, L0288
L0081  ldp      x22, x25, [x8, #0x20]
L0082  mov      x23, x0
L0083  mov      x24, x1
L0084  mov      w0, wzr
L0085  mov      x1, xzr
L0086  bl       Int128::op_Implicit
L0087  mov      x2, x0
L0088  mov      x3, x1
L0089  mov      x0, x22
L0090  mov      x1, x25
L0091  mov      x4, xzr
L0092  bl       Int128::op_GreaterThan
L0093  mov      w22, wzr
L0094  tbz      w0, #0, L0236
L0095  ldr      x0, [x26]
L0096  ldr      w8, [x0, #0xe0]
L0097  cbnz     w8, L0099
L0098  bl       ext_00016
L0099  mov      x0, x23
L0100  mov      x1, x24
L0101  mov      x2, x20
L0102  mov      x3, x21
L0103  mov      x4, xzr
L0104  bl       Int128::op_GreaterThan
L0105  tbz      w0, #0, L0235
L0106  ldr      x8, [x19, #0x28]
L0107  cbz      x8, L0288
L0108  ldr      x0, [x26]
L0109  ldp      x23, x22, [x8, #0x20]
L0110  ldr      w9, [x0, #0xe0]
L0111  cbnz     w9, L0113
L0112  bl       ext_00016
L0113  mov      x0, x20
L0114  mov      x1, x21
L0115  mov      x2, x23
L0116  mov      x3, x22
L0117  mov      x4, xzr
L0118  bl       Int128::op_Division
L0119  mov      x2, xzr
L0120  bl       Int128::op_Explicit
L0121  ldr      x8, [x19, #0x28]
L0122  cbz      x8, L0288
L0123  ldp      x2, x3, [x8, #0x20]
L0124  mov      w22, w0
L0125  mov      x0, x20
L0126  mov      x1, x21
L0127  mov      x4, xzr
L0128  bl       Int128::op_Modulus
L0129  mov      x20, x0
L0130  mov      x21, x1
L0131  mov      w0, wzr
L0132  mov      x1, xzr
L0133  bl       Int128::op_Implicit
L0134  mov      x2, x0
L0135  mov      x3, x1
L0136  mov      x0, x20
L0137  mov      x1, x21
L0138  mov      x4, xzr
L0139  bl       Int128::op_LessThanOrEqual
L0140  tbz      w0, #0, L0224
L0141  ldr      w8, [x19, #0xa0]
L0142  cmp      w8, w22
L0143  b.eq     L0147
L0144  mov      x0, x19
L0145  str      w22, [x19, #0xa0]
L0146  bl       ActorData::RefreshHpPercent
L0147  ldr      x8, [x19, #0x28]
L0148  cbz      x8, L0288
L0149  ldp      x1, x2, [x8, #0x20]
L0150  mov      x0, x19
L0151  b        L0234
L0152  ldr      x0, [x26]
L0153  ldp      x21, x20, [x19, #0x68]
L0154  ldp      x23, x22, [x8, #0x20]
L0155  ldr      w9, [x0, #0xe0]
L0156  cbnz     w9, L0158
L0157  bl       ext_00016
L0158  mov      x0, x23
L0159  mov      x1, x22
L0160  mov      x2, xzr
L0161  bl       Int128::op_UnaryNegation
L0162  mov      x2, x0
L0163  mov      x3, x1
L0164  mov      x0, x21
L0165  mov      x1, x20
L0166  mov      x4, xzr
L0167  bl       Int128::op_LessThan
L0168  tbz      w0, #0, L0181
L0169  ldr      x8, [x19, #0x28]
L0170  cbz      x8, L0288
L0171  ldr      x0, [x26]
L0172  ldp      x21, x20, [x8, #0x20]
L0173  ldr      w9, [x0, #0xe0]
L0174  cbnz     w9, L0176
L0175  bl       ext_00016
L0176  mov      x0, x21
L0177  mov      x1, x20
L0178  mov      x2, xzr
L0179  bl       Int128::op_UnaryNegation
L0180  stp      x0, x1, [x19, #0x68]
L0181  ldp      x20, x21, [x19, #0x78]
L0182  mov      x0, x19
L0183  bl       ActorData::get_RealMaxHp
L0184  mov      x22, x0
L0185  ldr      x0, [x26]
L0186  mov      x23, x1
L0187  ldr      w8, [x0, #0xe0]
L0188  cbnz     w8, L0190
L0189  bl       ext_00016
L0190  mov      x0, x20
L0191  mov      x1, x21
L0192  mov      x2, x22
L0193  mov      x3, x23
L0194  mov      x4, xzr
L0195  bl       Int128::op_GreaterThan
L0196  tbz      w0, #0, L0205
L0197  mov      x0, x19
L0198  bl       ActorData::get_RealMaxHp
L0199  mov      x2, x0
L0200  mov      x3, x1
L0201  mov      x0, x19
L0202  mov      x1, x2
L0203  mov      x2, x3
L0204  bl       ActorData::set_HP
L0205  mov      x0, x19
L0206  bl       ActorData::get_RealMaxHp
L0207  mov      x20, x0
L0208  ldr      x0, [x26]
L0209  mov      x21, x1
L0210  ldr      w8, [x0, #0xe0]
L0211  cbnz     w8, L0213
L0212  bl       ext_00016
L0213  mov      w0, wzr
L0214  mov      x1, xzr
L0215  bl       Int128::op_Implicit
L0216  mov      x2, x0
L0217  mov      x3, x1
L0218  mov      x0, x20
L0219  mov      x1, x21
L0220  mov      x4, xzr
L0221  bl       Int128::op_LessThanOrEqual
L0222  mov      w22, w0
L0223  b        L0236
L0224  ldr      w9, [x19, #0xa0]
L0225  add      w8, w22, #1
L0226  cmp      w9, w8
L0227  b.eq     L0231
L0228  mov      x0, x19
L0229  str      w8, [x19, #0xa0]
L0230  bl       ActorData::RefreshHpPercent
L0231  mov      x0, x19
L0232  mov      x1, x20
L0233  mov      x2, x21
L0234  bl       ActorData::set_HP
L0235  mov      w22, wzr
L0236  mov      x0, x19
L0237  bl       ActorData::RefreshHpPercent
L0238  ldp      x20, x21, [x19, #0x88]
L0239  mov      x0, x19
L0240  bl       ActorData::get_RealMaxShield
L0241  mov      x23, x0
L0242  ldr      x0, [x26]
L0243  mov      x24, x1
L0244  ldr      w8, [x0, #0xe0]
L0245  cbnz     w8, L0247
L0246  bl       ext_00016
L0247  mov      x0, x20
L0248  mov      x1, x21
L0249  mov      x2, x23
L0250  mov      x3, x24
L0251  mov      x4, xzr
L0252  bl       Int128::op_GreaterThan
L0253  tbz      w0, #0, L0262
L0254  mov      x0, x19
L0255  bl       ActorData::get_RealMaxShield
L0256  mov      x2, x0
L0257  mov      x3, x1
L0258  mov      x0, x19
L0259  mov      x1, x2
L0260  mov      x2, x3
L0261  bl       ActorData::set_Shield
L0262  mov      x0, x19
L0263  mov      x1, xzr
L0264  bl       ActorEntityCmpt::get_Context
L0265  cbz      x0, L0288
L0266  ldr      x0, [x0, #0x78]
L0267  cbz      x0, L0288
L0268  ldr      x2, [x19, #0x10]
L0269  mov      w1, #0x79
L0270  mov      w3, #1
L0271  mov      w4, wzr
L0272  mov      x5, xzr
L0273  bl       Entity::SendVisualEvent
L0274  tbz      w22, #0, L0282
L0275  mov      x0, x19
L0276  ldp      x19, x30, [sp, #0x40]
L0277  ldp      x21, x20, [sp, #0x30]
L0278  ldp      x23, x22, [sp, #0x20]
L0279  ldp      x25, x24, [sp, #0x10]
L0280  ldr      x26, [sp], #0x50
L0281  b        ActorData::TriggerDieByMaxHpDrained
L0282  ldp      x19, x30, [sp, #0x40]
L0283  ldp      x21, x20, [sp, #0x30]
L0284  ldp      x23, x22, [sp, #0x20]
L0285  ldp      x25, x24, [sp, #0x10]
L0286  ldr      x26, [sp], #0x50
L0287  ret
L0288  bl       ext_00011

; 98470  ActorData::get_MaxTempHp()
L0000  ldp      x8, x1, [x0, #0x68]
L0001  mov      x0, x8
L0002  ret

; 98471  ActorData::FixMaxHpForLockHp()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  adrp     x25, ext_00001
L0006  ldrb     w8, [x20, #0xc4f]
L0007  ldr      x25, [x25, #0xa50]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xa50]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0xc4f]
L0015  ldr      x0, [x25]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0019
L0018  bl       ext_00016
L0019  mov      w0, #1
L0020  mov      x1, xzr
L0021  bl       Int128::op_Implicit
L0022  ldr      x8, [x19, #0x28]
L0023  cbz      x8, L0073
L0024  ldr      w8, [x8, #0x30]
L0025  mov      x20, x0
L0026  mov      x21, x1
L0027  cmp      w8, #1
L0028  b.gt     L0066
L0029  mov      x0, x19
L0030  bl       ActorData::get_RecoverMaxHp
L0031  mov      x22, x0
L0032  ldr      x0, [x25]
L0033  mov      x23, x1
L0034  ldr      w8, [x0, #0xe0]
L0035  cbnz     w8, L0037
L0036  bl       ext_00016
L0037  mov      x0, x22
L0038  mov      x1, x23
L0039  mov      x2, x20
L0040  mov      x3, x21
L0041  mov      x4, xzr
L0042  bl       Int128::op_LessThan
L0043  tbz      w0, #0, L0066
L0044  ldp      x22, x23, [x19, #0x68]
L0045  mov      x0, x19
L0046  bl       ActorData::get_RecoverMaxHp
L0047  mov      x24, x0
L0048  ldr      x0, [x25]
L0049  mov      x25, x1
L0050  ldr      w8, [x0, #0xe0]
L0051  cbnz     w8, L0053
L0052  bl       ext_00016
L0053  mov      x0, x20
L0054  mov      x1, x21
L0055  mov      x2, x24
L0056  mov      x3, x25
L0057  mov      x4, xzr
L0058  bl       Int128::op_Subtraction
L0059  mov      x2, x0
L0060  mov      x3, x1
L0061  mov      x0, x22
L0062  mov      x1, x23
L0063  mov      x4, xzr
L0064  bl       Int128::op_Addition
L0065  stp      x0, x1, [x19, #0x68]
L0066  mov      x0, x20
L0067  mov      x1, x21
L0068  ldp      x19, x30, [sp, #0x30]
L0069  ldp      x21, x20, [sp, #0x20]
L0070  ldp      x23, x22, [sp, #0x10]
L0071  ldp      x25, x24, [sp], #0x40
L0072  ret
L0073  bl       ext_00011

; 98472  ActorData::TriggerDieByMaxHpDrained()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xc50]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xa50]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xc50]
L0011  ldr      x0, [x19, #0x10]
L0012  mov      x1, xzr
L0013  mov      x2, xzr
L0014  bl       ActorEntity::op_Equality
L0015  tbnz     w0, #0, L0053
L0016  mov      x0, x19
L0017  mov      x1, xzr
L0018  bl       ActorEntityCmpt::get_Context
L0019  cbz      x0, L0053
L0020  mov      x0, x19
L0021  mov      x1, xzr
L0022  bl       ActorEntityCmpt::get_Context
L0023  cbz      x0, L0056
L0024  ldrb     w8, [x0, #0xa8]
L0025  cbnz     w8, L0053
L0026  adrp     x21, ext_00001
L0027  ldr      x21, [x21, #0xa50]
L0028  mov      x0, x19
L0029  bl       ActorData::get_RealHp
L0030  mov      x20, x0
L0031  ldr      x0, [x21]
L0032  mov      x21, x1
L0033  ldr      w8, [x0, #0xe0]
L0034  cbnz     w8, L0036
L0035  bl       ext_00016
L0036  mov      w0, wzr
L0037  mov      x1, xzr
L0038  bl       Int128::op_Implicit
L0039  mov      x2, x0
L0040  mov      x3, x1
L0041  mov      x0, x20
L0042  mov      x1, x21
L0043  mov      x4, xzr
L0044  bl       Int128::op_LessThanOrEqual
L0045  tbz      w0, #0, L0053
L0046  ldr      x0, [x19, #0x10]
L0047  cbz      x0, L0056
L0048  ldp      x19, x30, [sp, #0x10]
L0049  mov      w1, #1
L0050  mov      x2, xzr
L0051  ldp      x21, x20, [sp], #0x20
L0052  b        ActorEntity::TriggerDie
L0053  ldp      x19, x30, [sp, #0x10]
L0054  ldp      x21, x20, [sp], #0x20
L0055  ret
L0056  bl       ext_00011

; 98473  ActorData::get_CurHpBarHp()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xc51]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xa50]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xc51]
L0012  ldr      x8, [x19, #0x28]
L0013  cbz      x8, L0053
L0014  ldr      w8, [x8, #0x30]
L0015  cmp      w8, #1
L0016  b.le     L0048
L0017  ldr      w8, [x19, #0xa0]
L0018  adrp     x21, ext_00001
L0019  ldr      x21, [x21, #0xa50]
L0020  mov      x0, x19
L0021  cmp      w8, #1
L0022  csinc    w22, w8, wzr, gt
L0023  bl       ActorData::get_SingleHpRealMaxHp
L0024  mov      x20, x0
L0025  ldr      x0, [x21]
L0026  mov      x21, x1
L0027  ldr      w8, [x0, #0xe0]
L0028  cbnz     w8, L0030
L0029  bl       ext_00016
L0030  sub      w0, w22, #1
L0031  mov      x1, x20
L0032  mov      x2, x21
L0033  mov      x3, xzr
L0034  bl       Int128::op_Multiply
L0035  mov      x20, x0
L0036  mov      x0, x19
L0037  mov      x21, x1
L0038  bl       ActorData::get_RealHp
L0039  mov      x2, x0
L0040  mov      x3, x1
L0041  mov      x0, x20
L0042  mov      x1, x21
L0043  ldp      x19, x30, [sp, #0x20]
L0044  ldp      x21, x20, [sp, #0x10]
L0045  mov      x4, xzr
L0046  ldr      x22, [sp], #0x30
L0047  b        Int128::op_Addition
L0048  mov      x0, x19
L0049  ldp      x19, x30, [sp, #0x20]
L0050  ldp      x21, x20, [sp, #0x10]
L0051  ldr      x22, [sp], #0x30
L0052  b        ActorData::get_RealHp
L0053  bl       ext_00011

; 98474  ActorData::get_RealHp()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x22, ext_00001
L0005  ldrb     w8, [x20, #0xc52]
L0006  ldr      x22, [x22, #0xa50]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xa50]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xc52]
L0014  ldr      x0, [x22]
L0015  ldp      x21, x20, [x19, #0x58]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0019
L0018  bl       ext_00016
L0019  mov      w0, wzr
L0020  mov      x1, xzr
L0021  bl       Int128::op_Implicit
L0022  mov      x2, x0
L0023  mov      x3, x1
L0024  mov      x0, x21
L0025  mov      x1, x20
L0026  mov      x4, xzr
L0027  bl       Int128::op_GreaterThan
L0028  ldp      x21, x20, [x19, #0x78]
L0029  tbz      w0, #0, L0044
L0030  ldr      x0, [x22]
L0031  ldp      x22, x19, [x19, #0x58]
L0032  ldr      w8, [x0, #0xe0]
L0033  cbnz     w8, L0035
L0034  bl       ext_00016
L0035  mov      x0, x21
L0036  mov      x1, x20
L0037  mov      x3, x19
L0038  ldp      x19, x30, [sp, #0x20]
L0039  ldp      x21, x20, [sp, #0x10]
L0040  mov      x2, x22
L0041  mov      x4, xzr
L0042  ldr      x22, [sp], #0x30
L0043  b        Int128::op_Addition
L0044  mov      x0, x21
L0045  mov      x1, x20
L0046  ldp      x19, x30, [sp, #0x20]
L0047  ldp      x21, x20, [sp, #0x10]
L0048  ldr      x22, [sp], #0x30
L0049  ret

; 98475  ActorData::get_CurMaxHpCount()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x30]
L0002  cbz      x8, L0013
L0003  ldr      w19, [x8, #0x30]
L0004  cmp      w19, #2
L0005  b.lt     L0010
L0006  bl       ActorData::get_ReduceHpCount
L0007  sub      w0, w19, w0
L0008  cmp      w0, #0
L0009  b.gt     L0011
L0010  mov      w0, #1
L0011  ldp      x19, x30, [sp], #0x10
L0012  ret
L0013  bl       ext_00011

; 98476  ActorData::get_ReduceHpCount()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xc53]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xa50]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xc53]
L0012  ldr      x8, [x19, #0x28]
L0013  cbz      x8, L0081
L0014  ldr      w8, [x8, #0x30]
L0015  cmp      w8, #2
L0016  b.lt     L0052
L0017  adrp     x22, ext_00001
L0018  ldr      x22, [x22, #0xa50]
L0019  ldp      x21, x20, [x19, #0x68]
L0020  ldr      x0, [x22]
L0021  ldr      w8, [x0, #0xe0]
L0022  cbnz     w8, L0024
L0023  bl       ext_00016
L0024  mov      w0, wzr
L0025  mov      x1, xzr
L0026  bl       Int128::op_Implicit
L0027  mov      x2, x0
L0028  mov      x3, x1
L0029  mov      x0, x21
L0030  mov      x1, x20
L0031  mov      x4, xzr
L0032  bl       Int128::op_GreaterThanOrEqual
L0033  tbnz     w0, #0, L0052
L0034  mov      x0, x19
L0035  bl       ActorData::get_SingleHpRealMaxHp
L0036  mov      x20, x0
L0037  ldr      x0, [x22]
L0038  mov      x21, x1
L0039  ldr      w8, [x0, #0xe0]
L0040  cbnz     w8, L0042
L0041  bl       ext_00016
L0042  mov      w0, wzr
L0043  mov      x1, xzr
L0044  bl       Int128::op_Implicit
L0045  mov      x2, x0
L0046  mov      x3, x1
L0047  mov      x0, x20
L0048  mov      x1, x21
L0049  mov      x4, xzr
L0050  bl       Int128::op_LessThanOrEqual
L0051  tbz      w0, #0, L0057
L0052  ldp      x19, x30, [sp, #0x20]
L0053  ldp      x21, x20, [sp, #0x10]
L0054  mov      w0, wzr
L0055  ldr      x22, [sp], #0x30
L0056  ret
L0057  ldr      x0, [x22]
L0058  ldp      x21, x20, [x19, #0x68]
L0059  ldr      w8, [x0, #0xe0]
L0060  cbnz     w8, L0062
L0061  bl       ext_00016
L0062  mov      x0, x21
L0063  mov      x1, x20
L0064  mov      x2, xzr
L0065  bl       Int128::op_UnaryNegation
L0066  mov      x20, x0
L0067  mov      x0, x19
L0068  mov      x21, x1
L0069  bl       ActorData::get_SingleHpRealMaxHp
L0070  mov      x2, x0
L0071  mov      x3, x1
L0072  mov      x0, x20
L0073  mov      x1, x21
L0074  mov      x4, xzr
L0075  bl       Int128::op_Division
L0076  ldp      x19, x30, [sp, #0x20]
L0077  ldp      x21, x20, [sp, #0x10]
L0078  mov      x2, xzr
L0079  ldr      x22, [sp], #0x30
L0080  b        Int128::op_Explicit
L0081  bl       ext_00011

; 98477  ActorData::set_HP(value)
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x22, ext_00000
L0007  adrp     x28, ext_00001
L0008  ldrb     w8, [x22, #0xc54]
L0009  ldr      x28, [x28, #0xa50]
L0010  mov      x21, x2
L0011  mov      x20, x1
L0012  mov      x19, x0
L0013  tbnz     w8, #0, L0022
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xc58]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xa50]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x22, #0xc54]
L0022  ldr      x0, [x28]
L0023  strb     wzr, [sp, #0xc]
L0024  ldp      x23, x22, [x19, #0x78]
L0025  ldr      w8, [x0, #0xe0]
L0026  cbnz     w8, L0028
L0027  bl       ext_00016
L0028  mov      x0, x23
L0029  mov      x1, x22
L0030  mov      x2, x20
L0031  mov      x3, x21
L0032  mov      x4, xzr
L0033  bl       Int128::op_Inequality
L0034  tbz      w0, #0, L0063
L0035  ldr      x0, [x28]
L0036  ldr      w8, [x0, #0xe0]
L0037  cbnz     w8, L0039
L0038  bl       ext_00016
L0039  mov      w0, wzr
L0040  mov      x1, xzr
L0041  bl       Int128::op_Implicit
L0042  mov      x2, x0
L0043  mov      x3, x1
L0044  mov      x0, x20
L0045  mov      x1, x21
L0046  mov      x4, xzr
L0047  bl       Int128::op_LessThanOrEqual
L0048  ldr      x8, [x19, #0x10]
L0049  cbz      x8, L0475
L0050  adrp     x22, ext_00001
L0051  ldr      x22, [x22, #0xc58]
L0052  tbz      w0, #0, L0077
L0053  ldr      x1, [x22]
L0054  mov      x0, x8
L0055  bl       ext_00051
L0056  strb     wzr, [sp, #0xc]
L0057  cbz      x0, L0093
L0058  add      x1, sp, #0xc
L0059  mov      x2, xzr
L0060  bl       BuffManger::LiveAndDieTogetherCanLockHp
L0061  tbnz     w0, #0, L0089
L0062  b        L0093
L0063  mov      x0, x19
L0064  bl       ActorData::RefreshHpPercent
L0065  ldr      x20, [x19, #0x48]
L0066  cbz      x20, L0475
L0067  strb     wzr, [x20, #0x20]
L0068  ldr      x0, [x28]
L0069  ldr      w8, [x0, #0xe0]
L0070  cbnz     w8, L0072
L0071  bl       ext_00016
L0072  mov      w0, wzr
L0073  mov      x1, xzr
L0074  bl       Int128::op_Implicit
L0075  stp      x0, x1, [x20, #0x10]
L0076  b        L0447
L0077  mov      x0, x8
L0078  mov      x1, xzr
L0079  bl       ActorEntity::get_IsHero
L0080  tbz      w0, #0, L0093
L0081  ldr      x0, [x19, #0x10]
L0082  cbz      x0, L0475
L0083  ldr      x1, [x22]
L0084  bl       ext_00051
L0085  cbz      x0, L0093
L0086  mov      x1, xzr
L0087  bl       BuffManger::IsDieTogetherState
L0088  tbz      w0, #0, L0093
L0089  mov      x0, x19
L0090  bl       ActorData::FixMaxHpForLockHp
L0091  mov      x20, x0
L0092  mov      x21, x1
L0093  ldr      x0, [x28]
L0094  ldp      x23, x22, [x19, #0x78]
L0095  ldr      w8, [x0, #0xe0]
L0096  cbnz     w8, L0098
L0097  bl       ext_00016
L0098  mov      x0, x20
L0099  mov      x1, x21
L0100  mov      x2, x23
L0101  mov      x3, x22
L0102  mov      x4, xzr
L0103  bl       Int128::op_Subtraction
L0104  mov      x22, x0
L0105  mov      x23, x1
L0106  mov      w0, wzr
L0107  mov      x1, xzr
L0108  bl       Int128::op_Implicit
L0109  mov      x2, x0
L0110  mov      x3, x1
L0111  mov      x0, x22
L0112  mov      x1, x23
L0113  mov      x4, xzr
L0114  bl       Int128::op_GreaterThan
L0115  mov      w24, w0
L0116  tbz      w0, #0, L0136
L0117  ldr      x0, [x28]
L0118  ldr      x22, [x19, #0x10]
L0119  ldp      x25, x23, [x19, #0x78]
L0120  ldr      w8, [x0, #0xe0]
L0121  cbnz     w8, L0123
L0122  bl       ext_00016
L0123  mov      x0, x20
L0124  mov      x1, x21
L0125  mov      x2, x25
L0126  mov      x3, x23
L0127  mov      x4, xzr
L0128  bl       Int128::op_Subtraction
L0129  mov      x2, x0
L0130  mov      x3, x1
L0131  mov      x0, x22
L0132  mov      x1, x2
L0133  mov      x2, x3
L0134  mov      x3, xzr
L0135  bl       ActorEntityEventHelper::SendActorHpAddEvent
L0136  ldr      x25, [x19, #0x48]
L0137  mov      x0, x19
L0138  bl       ActorData::get_SingleHpRealMaxHp
L0139  mov      x22, x0
L0140  ldr      x0, [x28]
L0141  mov      x23, x1
L0142  ldr      w8, [x0, #0xe0]
L0143  cbnz     w8, L0145
L0144  bl       ext_00016
L0145  mov      x0, x20
L0146  mov      x1, x21
L0147  mov      x2, x22
L0148  mov      x3, x23
L0149  mov      x4, xzr
L0150  bl       Int128::op_GreaterThan
L0151  cbz      x25, L0475
L0152  and      w8, w0, #1
L0153  strb     w8, [x25, #0x20]
L0154  ldp      x2, x3, [x19, #0x78]
L0155  mov      x0, x20
L0156  mov      x1, x21
L0157  mov      x4, xzr
L0158  bl       Int128::op_Subtraction
L0159  mov      x22, x0
L0160  mov      x23, x1
L0161  tbz      w24, #0, L0325
L0162  mov      x0, x19
L0163  bl       ActorData::get_RecoverMaxHp
L0164  mov      x24, x0
L0165  ldr      x0, [x28]
L0166  mov      x25, x1
L0167  ldr      w8, [x0, #0xe0]
L0168  cbnz     w8, L0170
L0169  bl       ext_00016
L0170  mov      x0, x20
L0171  mov      x1, x21
L0172  mov      x2, x24
L0173  mov      x3, x25
L0174  mov      x4, xzr
L0175  bl       Int128::op_GreaterThan
L0176  tbz      w0, #0, L0357
L0177  ldr      x8, [x19, #0x28]
L0178  cbz      x8, L0475
L0179  ldr      x0, [x28]
L0180  ldp      x25, x24, [x8, #0x20]
L0181  ldr      w9, [x0, #0xe0]
L0182  cbnz     w9, L0184
L0183  bl       ext_00016
L0184  mov      w0, wzr
L0185  mov      x1, xzr
L0186  bl       Int128::op_Implicit
L0187  mov      x2, x0
L0188  mov      x3, x1
L0189  mov      x0, x25
L0190  mov      x1, x24
L0191  mov      x4, xzr
L0192  bl       Int128::op_GreaterThan
L0193  tbz      w0, #0, L0251
L0194  ldr      x8, [x19, #0x28]
L0195  cbz      x8, L0475
L0196  ldr      w8, [x8, #0x30]
L0197  cmp      w8, #2
L0198  b.lt     L0251
L0199  ldr      w24, [x19, #0xa0]
L0200  mov      x0, x19
L0201  bl       ActorData::get_ReduceHpCount
L0202  ldr      x8, [x19, #0x28]
L0203  cbz      x8, L0475
L0204  ldr      w9, [x8, #0x30]
L0205  add      w10, w0, w24
L0206  cmp      w9, #1
L0207  csinc    w9, w9, wzr, gt
L0208  cmp      w10, w9
L0209  b.ge     L0251
L0210  ldr      x0, [x28]
L0211  ldp      x25, x24, [x8, #0x20]
L0212  ldr      w9, [x0, #0xe0]
L0213  cbnz     w9, L0215
L0214  bl       ext_00016
L0215  mov      x0, x20
L0216  mov      x1, x21
L0217  mov      x2, x25
L0218  mov      x3, x24
L0219  mov      x4, xzr
L0220  bl       Int128::op_Division
L0221  mov      x2, xzr
L0222  bl       Int128::op_Explicit
L0223  ldr      x8, [x19, #0x28]
L0224  cbz      x8, L0475
L0225  ldr      w9, [x8, #0x30]
L0226  ldr      w10, [x19, #0xa0]
L0227  cmp      w9, #1
L0228  add      w11, w10, w0
L0229  csinc    w9, w9, wzr, gt
L0230  cmp      w11, w9
L0231  csel     w9, w9, w11, gt
L0232  cmp      w10, w9
L0233  b.eq     L0239
L0234  mov      x0, x19
L0235  str      w9, [x19, #0xa0]
L0236  bl       ActorData::RefreshHpPercent
L0237  ldr      x8, [x19, #0x28]
L0238  cbz      x8, L0475
L0239  ldr      x0, [x28]
L0240  ldp      x25, x24, [x8, #0x20]
L0241  ldr      w9, [x0, #0xe0]
L0242  cbnz     w9, L0244
L0243  bl       ext_00016
L0244  mov      x0, x20
L0245  mov      x1, x21
L0246  mov      x2, x25
L0247  mov      x3, x24
L0248  mov      x4, xzr
L0249  bl       Int128::op_Modulus
L0250  b        L0355
L0251  ldr      x0, [x28]
L0252  ldp      x25, x24, [x19, #0x68]
L0253  ldr      w8, [x0, #0xe0]
L0254  cbnz     w8, L0256
L0255  bl       ext_00016
L0256  mov      w0, wzr
L0257  mov      x1, xzr
L0258  bl       Int128::op_Implicit
L0259  mov      x2, x0
L0260  mov      x3, x1
L0261  mov      x0, x25
L0262  mov      x1, x24
L0263  mov      x4, xzr
L0264  bl       Int128::op_GreaterThan
L0265  tbz      w0, #0, L0325
L0266  ldr      x0, [x28]
L0267  ldp      x27, x26, [x19, #0x58]
L0268  ldp      x25, x24, [x19, #0x68]
L0269  ldr      w8, [x0, #0xe0]
L0270  cbnz     w8, L0272
L0271  bl       ext_00016
L0272  mov      x0, x27
L0273  mov      x1, x26
L0274  mov      x2, x25
L0275  mov      x3, x24
L0276  mov      x4, xzr
L0277  bl       Int128::op_LessThan
L0278  tbz      w0, #0, L0325
L0279  mov      x0, x19
L0280  bl       ActorData::get_RecoverMaxHp
L0281  mov      x24, x0
L0282  ldr      x0, [x28]
L0283  mov      x25, x1
L0284  ldr      w8, [x0, #0xe0]
L0285  cbnz     w8, L0287
L0286  bl       ext_00016
L0287  mov      x0, x20
L0288  mov      x1, x21
L0289  mov      x2, x24
L0290  mov      x3, x25
L0291  mov      x4, xzr
L0292  bl       Int128::op_Subtraction
L0293  mov      x2, x0
L0294  ldp      x0, x8, [x19, #0x58]
L0295  mov      x3, x1
L0296  mov      x4, xzr
L0297  mov      x1, x8
L0298  bl       Int128::op_Addition
L0299  mov      x2, x0
L0300  mov      x3, x1
L0301  mov      x0, x19
L0302  mov      x1, x2
L0303  mov      x2, x3
L0304  bl       ActorData::set_TempHp
L0305  ldp      x20, x21, [x19, #0x58]
L0306  mov      w0, wzr
L0307  mov      x1, xzr
L0308  bl       Int128::op_Implicit
L0309  ldp      x4, x5, [x19, #0x68]
L0310  mov      x2, x0
L0311  mov      x3, x1
L0312  mov      x0, x20
L0313  mov      x1, x21
L0314  mov      x6, xzr
L0315  bl       Int128::Clamp
L0316  mov      x2, x0
L0317  mov      x3, x1
L0318  mov      x0, x19
L0319  mov      x1, x2
L0320  mov      x2, x3
L0321  bl       ActorData::set_TempHp
L0322  mov      x0, x19
L0323  bl       ActorData::get_RecoverMaxHp
L0324  b        L0355
L0325  ldr      x0, [x28]
L0326  ldr      w8, [x0, #0xe0]
L0327  cbnz     w8, L0329
L0328  bl       ext_00016
L0329  mov      w0, wzr
L0330  mov      x1, xzr
L0331  bl       Int128::op_Implicit
L0332  mov      x24, x0
L0333  mov      x0, x19
L0334  mov      x25, x1
L0335  bl       ActorData::get_RecoverMaxHp
L0336  mov      x26, x0
L0337  mov      x27, x1
L0338  mov      w0, wzr
L0339  mov      x1, xzr
L0340  bl       Int128::op_Implicit
L0341  mov      x2, x0
L0342  mov      x3, x1
L0343  mov      x0, x26
L0344  mov      x1, x27
L0345  mov      x4, xzr
L0346  bl       Int128::Max
L0347  mov      x4, x0
L0348  mov      x5, x1
L0349  mov      x0, x20
L0350  mov      x1, x21
L0351  mov      x2, x24
L0352  mov      x3, x25
L0353  mov      x6, xzr
L0354  bl       Int128::Clamp
L0355  mov      x20, x0
L0356  mov      x21, x1
L0357  mov      x0, x19
L0358  stp      x20, x21, [x19, #0x78]
L0359  bl       ActorData::RefreshHpPercent
L0360  ldr      x0, [x19, #0x10]
L0361  cbz      x0, L0475
L0362  ldr      x8, [x0]
L0363  ldp      x9, x1, [x8, #0x1e8]
L0364  blr      x9
L0365  ldr      x8, [x19, #0x10]
L0366  cbz      x8, L0475
L0367  cmp      w0, #1
L0368  b.ne     L0389
L0369  ldr      x9, [x8, #0x90]
L0370  cbz      x9, L0475
L0371  ldr      x10, [x8]
L0372  ldr      x20, [x9, #0x28]
L0373  mov      x0, x8
L0374  ldp      x9, x1, [x10, #0x1a8]
L0375  blr      x9
L0376  cbz      x20, L0475
L0377  mov      w1, w0
L0378  mov      x0, x20
L0379  mov      x2, xzr
L0380  bl       BattleHeroMgr::GetHeroRunData
L0381  cbz      x0, L0439
L0382  ldur     q0, [x19, #0x78]
L0383  str      q0, [x0, #0x30]
L0384  ldr      x8, [x19, #0x28]
L0385  cbz      x8, L0475
L0386  ldr      q0, [x8, #0x20]
L0387  str      q0, [x0, #0x90]
L0388  b        L0439
L0389  ldr      x9, [x8]
L0390  mov      x0, x8
L0391  ldp      x10, x1, [x9, #0x1e8]
L0392  blr      x10
L0393  ldr      x8, [x19, #0x10]
L0394  cbz      x8, L0475
L0395  cmp      w0, #5
L0396  b.ne     L0417
L0397  ldr      x9, [x8, #0x90]
L0398  cbz      x9, L0475
L0399  ldr      x10, [x8]
L0400  ldr      x20, [x9, #0x30]
L0401  mov      x0, x8
L0402  ldp      x9, x1, [x10, #0x1a8]
L0403  blr      x9
L0404  cbz      x20, L0475
L0405  mov      w1, w0
L0406  mov      x0, x20
L0407  mov      x2, xzr
L0408  bl       BattleWarPartnerMgr::GetWarPartnerRunData
L0409  cbz      x0, L0439
L0410  ldur     q0, [x19, #0x78]
L0411  stur     q0, [x0, #0x18]
L0412  ldr      x8, [x19, #0x28]
L0413  cbz      x8, L0475
L0414  ldr      q0, [x8, #0x20]
L0415  stur     q0, [x0, #0x28]
L0416  b        L0439
L0417  ldr      x9, [x8]
L0418  mov      x0, x8
L0419  ldp      x10, x1, [x9, #0x1e8]
L0420  blr      x10
L0421  cmp      w0, #6
L0422  b.ne     L0439
L0423  ldr      x0, [x19, #0x10]
L0424  cbz      x0, L0475
L0425  ldr      x8, [x0, #0x90]
L0426  cbz      x8, L0475
L0427  ldr      x9, [x0]
L0428  ldr      x20, [x8, #0x40]
L0429  ldp      x8, x1, [x9, #0x1a8]
L0430  blr      x8
L0431  cbz      x20, L0475
L0432  mov      w1, w0
L0433  mov      x0, x20
L0434  mov      x2, xzr
L0435  bl       BattleDoorMgr::GetDoorRunData
L0436  cbz      x0, L0439
L0437  ldur     q0, [x19, #0x78]
L0438  stur     q0, [x0, #0x38]
L0439  ldr      x8, [x19, #0x48]
L0440  cbz      x8, L0475
L0441  stp      x22, x23, [x8, #0x10]
L0442  ldr      x0, [x19, #0x10]
L0443  mov      x1, x22
L0444  mov      x2, x23
L0445  mov      x3, xzr
L0446  bl       ActorEntityEventHelper::SendActorHpChangedEvent
L0447  ldr      x0, [x19, #0x10]
L0448  cbz      x0, L0475
L0449  ldrb     w8, [x0, #0x82]
L0450  cbz      w8, L0468
L0451  ldr      x2, [x19, #0x48]
L0452  mov      w1, #0x78
L0453  mov      w3, #1
L0454  mov      w4, wzr
L0455  mov      x5, xzr
L0456  bl       Entity::SendVisualEvent
L0457  mov      x0, x19
L0458  mov      x1, xzr
L0459  bl       ActorEntityCmpt::get_Context
L0460  cbz      x0, L0475
L0461  ldr      x8, [x0, #0x78]
L0462  cbz      x8, L0475
L0463  ldr      x0, [x8, #0x58]
L0464  cbz      x0, L0475
L0465  ldr      x1, [x19, #0x10]
L0466  mov      x2, xzr
L0467  bl       BattleGlobalEvent::TriggerHpChangeEvent
L0468  ldp      x19, x30, [sp, #0x50]
L0469  ldp      x21, x20, [sp, #0x40]
L0470  ldp      x23, x22, [sp, #0x30]
L0471  ldp      x25, x24, [sp, #0x20]
L0472  ldp      x27, x26, [sp, #0x10]
L0473  ldr      x28, [sp], #0x60
L0474  ret
L0475  bl       ext_00011

; 98478  ActorData::get_HP()
L0000  ldp      x8, x1, [x0, #0x78]
L0001  mov      x0, x8
L0002  ret

; 98479  ActorData::get_ShieldPercent()
L0000  ldr      x0, [x0, #0x98]
L0001  ret

; 98480  ActorData::RefreshShieldPercent()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  adrp     x23, ext_00001
L0006  ldrb     w8, [x20, #0xc55]
L0007  ldr      x23, [x23, #0xa50]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0021
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xa50]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xaa0]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0xc55]
L0021  adrp     x24, ext_00001
L0022  ldp      x20, x21, [x19, #0x88]
L0023  ldr      x24, [x24, #0x698]
L0024  mov      x0, x19
L0025  bl       ActorData::get_RealMaxShield
L0026  mov      x22, x0
L0027  ldr      x0, [x23]
L0028  mov      x23, x1
L0029  ldr      w8, [x0, #0xe0]
L0030  cbnz     w8, L0032
L0031  bl       ext_00016
L0032  adrp     x25, ext_00001
L0033  ldr      x25, [x25, #0xaa0]
L0034  mov      x0, x20
L0035  mov      x1, x21
L0036  mov      x2, x22
L0037  mov      x3, x23
L0038  mov      x4, xzr
L0039  bl       Int128::GetPercent
L0040  ldr      x8, [x24]
L0041  mov      x20, x0
L0042  ldr      w9, [x8, #0xe0]
L0043  cbnz     w9, L0047
L0044  mov      x0, x8
L0045  bl       ext_00016
L0046  ldr      x8, [x24]
L0047  ldr      x8, [x8, #0xb8]
L0048  ldr      x0, [x25]
L0049  ldr      x21, [x8, #0x30]
L0050  ldr      w9, [x0, #0xe0]
L0051  ldr      x22, [x8, #0x18]
L0052  cbnz     w9, L0054
L0053  bl       ext_00016
L0054  mov      x0, x20
L0055  mov      x1, x21
L0056  mov      x2, x22
L0057  mov      x3, xzr
L0058  bl       TSMath::Clamp
L0059  str      x0, [x19, #0x98]
L0060  ldp      x19, x30, [sp, #0x30]
L0061  ldp      x21, x20, [sp, #0x20]
L0062  ldp      x23, x22, [sp, #0x10]
L0063  ldp      x25, x24, [sp], #0x40
L0064  ret

; 98481  ActorData::get_MaxShield()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_00000
L0003  ldrb     w8, [x19, #0xc56]
L0004  mov      x20, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xa50]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x19, #0xc56]
L0011  mov      x0, x20
L0012  bl       ActorData::get_RealMaxHp
L0013  ldr      x8, [x20, #0x28]
L0014  cbz      x8, L0031
L0015  adrp     x9, ext_00001
L0016  ldr      x9, [x9, #0xa50]
L0017  mov      x19, x0
L0018  ldr      x21, [x8, #0xe0]
L0019  mov      x20, x1
L0020  ldr      x0, [x9]
L0021  ldr      w9, [x0, #0xe0]
L0022  cbnz     w9, L0024
L0023  bl       ext_00016
L0024  mov      x0, x19
L0025  ldp      x19, x30, [sp, #0x10]
L0026  mov      x1, x20
L0027  mov      x2, x21
L0028  mov      x3, xzr
L0029  ldp      x21, x20, [sp], #0x20
L0030  b        Int128::op_Multiply
L0031  bl       ext_00011

; 98482  ActorData::get_RealMaxShield()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_00000
L0003  ldrb     w8, [x19, #0xc57]
L0004  mov      x20, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xa50]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x19, #0xc57]
L0011  mov      x0, x20
L0012  bl       ActorData::get_SingleHpRealMaxHp
L0013  ldr      x8, [x20, #0x28]
L0014  cbz      x8, L0031
L0015  adrp     x9, ext_00001
L0016  ldr      x9, [x9, #0xa50]
L0017  mov      x19, x0
L0018  ldr      x21, [x8, #0xe0]
L0019  mov      x20, x1
L0020  ldr      x0, [x9]
L0021  ldr      w9, [x0, #0xe0]
L0022  cbnz     w9, L0024
L0023  bl       ext_00016
L0024  mov      x0, x19
L0025  ldp      x19, x30, [sp, #0x10]
L0026  mov      x1, x20
L0027  mov      x2, x21
L0028  mov      x3, xzr
L0029  ldp      x21, x20, [sp], #0x20
L0030  b        Int128::op_Multiply
L0031  bl       ext_00011

; 98483  ActorData::set_Shield(value)
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  adrp     x26, ext_00001
L0007  ldrb     w8, [x20, #0xc58]
L0008  ldr      x26, [x26, #0xa50]
L0009  mov      x23, x2
L0010  mov      x22, x1
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0021
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xc58]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xa50]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0xc58]
L0021  mov      x0, x19
L0022  bl       ActorData::get_SingleHpRealMaxHp
L0023  mov      x20, x0
L0024  ldr      x0, [x26]
L0025  mov      x21, x1
L0026  ldr      w8, [x0, #0xe0]
L0027  cbnz     w8, L0029
L0028  bl       ext_00016
L0029  mov      w0, wzr
L0030  mov      x1, xzr
L0031  bl       Int128::op_Implicit
L0032  mov      x2, x0
L0033  mov      x3, x1
L0034  mov      x0, x20
L0035  mov      x1, x21
L0036  mov      x4, xzr
L0037  bl       Int128::op_Inequality
L0038  tbz      w0, #0, L0117
L0039  ldr      x0, [x19, #0x10]
L0040  cbz      x0, L0286
L0041  mov      x1, xzr
L0042  bl       ActorEntity::get_IsHero
L0043  tbz      w0, #0, L0063
L0044  ldr      x0, [x19, #0x10]
L0045  cbz      x0, L0286
L0046  adrp     x8, ext_00001
L0047  ldr      x8, [x8, #0xc58]
L0048  ldr      x1, [x8]
L0049  bl       ext_00051
L0050  cbz      x0, L0063
L0051  mov      x1, xzr
L0052  bl       BuffManger::IsDieTogetherState
L0053  tbz      w0, #0, L0063
L0054  ldr      x0, [x26]
L0055  ldr      w8, [x0, #0xe0]
L0056  cbnz     w8, L0058
L0057  bl       ext_00016
L0058  mov      w0, wzr
L0059  mov      x1, xzr
L0060  bl       Int128::op_Implicit
L0061  mov      x22, x0
L0062  mov      x23, x1
L0063  ldp      x20, x21, [x19, #0x88]
L0064  ldr      x27, [x19, #0x48]
L0065  mov      x0, x19
L0066  bl       ActorData::get_RealMaxShield
L0067  mov      x24, x0
L0068  ldr      x0, [x26]
L0069  mov      x25, x1
L0070  ldr      w8, [x0, #0xe0]
L0071  cbnz     w8, L0073
L0072  bl       ext_00016
L0073  mov      x0, x22
L0074  mov      x1, x23
L0075  mov      x2, x24
L0076  mov      x3, x25
L0077  mov      x4, xzr
L0078  bl       Int128::op_GreaterThan
L0079  cbz      x27, L0286
L0080  and      w8, w0, #1
L0081  mov      x0, x19
L0082  strb     w8, [x27, #0x20]
L0083  bl       ActorData::get_RealMaxShield
L0084  mov      x2, x0
L0085  mov      x3, x1
L0086  mov      x0, x22
L0087  mov      x1, x23
L0088  mov      x4, xzr
L0089  bl       Int128::op_LessThan
L0090  tbnz     w0, #0, L0102
L0091  ldr      x0, [x26]
L0092  ldr      w8, [x0, #0xe0]
L0093  cbnz     w8, L0095
L0094  bl       ext_00016
L0095  mov      x0, x22
L0096  mov      x1, x23
L0097  mov      x2, x20
L0098  mov      x3, x21
L0099  mov      x4, xzr
L0100  bl       Int128::op_LessThan
L0101  tbz      w0, #0, L0126
L0102  ldr      x0, [x26]
L0103  ldr      w8, [x0, #0xe0]
L0104  cbnz     w8, L0106
L0105  bl       ext_00016
L0106  mov      w0, wzr
L0107  mov      x1, xzr
L0108  bl       Int128::op_Implicit
L0109  mov      x2, x0
L0110  mov      x3, x1
L0111  mov      x0, x22
L0112  mov      x1, x23
L0113  mov      x4, xzr
L0114  bl       Int128::op_GreaterThanOrEqual
L0115  tbz      w0, #0, L0147
L0116  b        L0156
L0117  ldr      x0, [x26]
L0118  ldr      w8, [x0, #0xe0]
L0119  cbnz     w8, L0121
L0120  bl       ext_00016
L0121  mov      w0, wzr
L0122  mov      x1, xzr
L0123  bl       Int128::op_Implicit
L0124  stp      x0, x1, [x19, #0x88]
L0125  b        L0263
L0126  mov      x0, x19
L0127  bl       ActorData::get_RealMaxShield
L0128  mov      x22, x0
L0129  ldr      x0, [x26]
L0130  mov      x23, x1
L0131  ldr      w8, [x0, #0xe0]
L0132  cbnz     w8, L0134
L0133  bl       ext_00016
L0134  mov      w0, wzr
L0135  mov      x1, xzr
L0136  bl       Int128::op_Implicit
L0137  mov      x2, x0
L0138  mov      x3, x1
L0139  mov      x0, x22
L0140  mov      x1, x23
L0141  mov      x4, xzr
L0142  bl       Int128::op_GreaterThan
L0143  tbz      w0, #0, L0147
L0144  mov      x0, x19
L0145  bl       ActorData::get_RealMaxShield
L0146  b        L0154
L0147  ldr      x0, [x26]
L0148  ldr      w8, [x0, #0xe0]
L0149  cbnz     w8, L0151
L0150  bl       ext_00016
L0151  mov      w0, wzr
L0152  mov      x1, xzr
L0153  bl       Int128::op_Implicit
L0154  mov      x22, x0
L0155  mov      x23, x1
L0156  stp      x22, x23, [x19, #0x88]
L0157  ldr      x0, [x26]
L0158  ldr      w8, [x0, #0xe0]
L0159  cbnz     w8, L0161
L0160  bl       ext_00016
L0161  mov      x0, x20
L0162  mov      x1, x21
L0163  mov      x2, x22
L0164  mov      x3, x23
L0165  mov      x4, xzr
L0166  bl       Int128::op_Inequality
L0167  tbz      w0, #0, L0263
L0168  ldr      x0, [x19, #0x10]
L0169  ldp      x3, x4, [x19, #0x88]
L0170  mov      x1, x20
L0171  mov      x2, x21
L0172  mov      x5, xzr
L0173  bl       ActorEntityEventHelper::SendShieldChg
L0174  ldr      x0, [x26]
L0175  ldp      x23, x22, [x19, #0x88]
L0176  ldr      w8, [x0, #0xe0]
L0177  cbnz     w8, L0179
L0178  bl       ext_00016
L0179  mov      x0, x23
L0180  mov      x1, x22
L0181  mov      x2, x20
L0182  mov      x3, x21
L0183  mov      x4, xzr
L0184  bl       Int128::op_Subtraction
L0185  ldr      x8, [x19, #0x48]
L0186  cbz      x8, L0286
L0187  mov      x20, x0
L0188  mov      x21, x1
L0189  stp      x0, x1, [x8, #0x10]
L0190  mov      w0, wzr
L0191  mov      x1, xzr
L0192  bl       Int128::op_Implicit
L0193  mov      x2, x0
L0194  mov      x3, x1
L0195  mov      x0, x20
L0196  mov      x1, x21
L0197  mov      x4, xzr
L0198  bl       Int128::op_GreaterThan
L0199  tbz      w0, #0, L0208
L0200  ldr      x0, [x19, #0x10]
L0201  cbz      x0, L0286
L0202  ldr      x8, [x0]
L0203  mov      x1, x20
L0204  mov      x2, x21
L0205  ldr      x9, [x8, #0x388]
L0206  ldr      x3, [x8, #0x390]
L0207  blr      x9
L0208  ldr      x0, [x19, #0x10]
L0209  cbz      x0, L0286
L0210  ldr      x8, [x0]
L0211  ldp      x9, x1, [x8, #0x1e8]
L0212  blr      x9
L0213  ldr      x8, [x19, #0x10]
L0214  cbz      x8, L0286
L0215  cmp      w0, #1
L0216  b.ne     L0233
L0217  ldr      x9, [x8, #0x90]
L0218  cbz      x9, L0286
L0219  ldr      x10, [x8]
L0220  ldr      x20, [x9, #0x28]
L0221  mov      x0, x8
L0222  ldp      x9, x1, [x10, #0x1a8]
L0223  blr      x9
L0224  cbz      x20, L0286
L0225  mov      w1, w0
L0226  mov      x0, x20
L0227  mov      x2, xzr
L0228  bl       BattleHeroMgr::GetHeroRunData
L0229  cbz      x0, L0255
L0230  ldur     q0, [x19, #0x88]
L0231  str      q0, [x0, #0x40]
L0232  b        L0255
L0233  ldr      x9, [x8]
L0234  mov      x0, x8
L0235  ldp      x10, x1, [x9, #0x1e8]
L0236  blr      x10
L0237  cmp      w0, #5
L0238  b.ne     L0255
L0239  ldr      x0, [x19, #0x10]
L0240  cbz      x0, L0286
L0241  ldr      x8, [x0, #0x90]
L0242  cbz      x8, L0286
L0243  ldr      x9, [x0]
L0244  ldr      x20, [x8, #0x30]
L0245  ldp      x8, x1, [x9, #0x1a8]
L0246  blr      x8
L0247  cbz      x20, L0286
L0248  mov      w1, w0
L0249  mov      x0, x20
L0250  mov      x2, xzr
L0251  bl       BattleWarPartnerMgr::GetWarPartnerRunData
L0252  cbz      x0, L0255
L0253  ldur     q0, [x19, #0x88]
L0254  str      q0, [x0, #0x50]
L0255  ldr      x0, [x19, #0x10]
L0256  cbz      x0, L0286
L0257  ldr      x2, [x19, #0x48]
L0258  mov      w1, #0x7a
L0259  mov      w3, #1
L0260  mov      w4, wzr
L0261  mov      x5, xzr
L0262  bl       Entity::SendVisualEvent
L0263  ldr      x8, [x19, #0x10]
L0264  cbz      x8, L0286
L0265  ldrb     w8, [x8, #0x82]
L0266  cbz      w8, L0279
L0267  mov      x0, x19
L0268  mov      x1, xzr
L0269  bl       ActorEntityCmpt::get_Context
L0270  cbz      x0, L0286
L0271  ldr      x8, [x0, #0x78]
L0272  cbz      x8, L0286
L0273  ldr      x0, [x8, #0x58]
L0274  cbz      x0, L0286
L0275  ldp      x2, x3, [x19, #0x88]
L0276  ldr      x1, [x19, #0x10]
L0277  mov      x4, xzr
L0278  bl       BattleGlobalEvent::TriggerShieldChangeEvent
L0279  mov      x0, x19
L0280  ldp      x19, x30, [sp, #0x40]
L0281  ldp      x21, x20, [sp, #0x30]
L0282  ldp      x23, x22, [sp, #0x20]
L0283  ldp      x25, x24, [sp, #0x10]
L0284  ldp      x27, x26, [sp], #0x50
L0285  b        ActorData::RefreshShieldPercent
L0286  bl       ext_00011

; 98484  ActorData::get_Shield()
L0000  ldp      x8, x1, [x0, #0x88]
L0001  mov      x0, x8
L0002  ret

; 98485  ActorData::set_HpCount(value)
L0000  ldr      w8, [x0, #0xa0]
L0001  cmp      w8, w1
L0002  b.ne     L0004
L0003  ret
L0004  str      w1, [x0, #0xa0]
L0005  b        ActorData::RefreshHpPercent

; 98486  ActorData::get_HpCount()
L0000  ldr      w0, [x0, #0xa0]
L0001  ret

; 98487  ActorData::get_MaxHpCount()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x28]
L0002  cbz      x8, L0008
L0003  ldr      w8, [x8, #0x30]
L0004  cmp      w8, #1
L0005  csinc    w0, w8, wzr, gt
L0006  ldr      x30, [sp], #0x10
L0007  ret
L0008  bl       ext_00011

; 98488  ActorData::get_MaxHp()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x28]
L0002  cbz      x8, L0006
L0003  ldp      x0, x1, [x8, #0x20]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 98489  ActorData::get_RealMaxHp()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xc59]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xa50]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xc59]
L0012  ldr      x8, [x19, #0x28]
L0013  cbz      x8, L0031
L0014  adrp     x9, ext_00001
L0015  ldr      x9, [x9, #0xa50]
L0016  ldp      x22, x21, [x8, #0x20]
L0017  ldp      x20, x19, [x19, #0x68]
L0018  ldr      x0, [x9]
L0019  ldr      w8, [x0, #0xe0]
L0020  cbnz     w8, L0022
L0021  bl       ext_00016
L0022  mov      x1, x21
L0023  mov      x2, x20
L0024  mov      x3, x19
L0025  ldp      x19, x30, [sp, #0x20]
L0026  ldp      x21, x20, [sp, #0x10]
L0027  mov      x0, x22
L0028  mov      x4, xzr
L0029  ldr      x22, [sp], #0x30
L0030  b        Int128::op_Addition
L0031  bl       ext_00011

; 98490  ActorData::get_SingleHpRealMaxHp()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x28]
L0002  cbz      x8, L0011
L0003  ldr      w9, [x8, #0x30]
L0004  cmp      w9, #2
L0005  b.lt     L0008
L0006  ldp      x0, x1, [x8, #0x20]
L0007  b        L0009
L0008  bl       ActorData::get_RealMaxHp
L0009  ldr      x30, [sp], #0x10
L0010  ret
L0011  bl       ext_00011

; 98491  ActorData::get_RecoverMaxHp()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x22, ext_00001
L0005  ldrb     w8, [x20, #0xc5a]
L0006  ldr      x22, [x22, #0xa50]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xa50]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xc5a]
L0014  ldr      x0, [x22]
L0015  ldp      x21, x20, [x19, #0x68]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0019
L0018  bl       ext_00016
L0019  mov      w0, wzr
L0020  mov      x1, xzr
L0021  bl       Int128::op_Implicit
L0022  mov      x2, x0
L0023  mov      x3, x1
L0024  mov      x0, x21
L0025  mov      x1, x20
L0026  mov      x4, xzr
L0027  bl       Int128::op_GreaterThanOrEqual
L0028  ldr      x8, [x19, #0x28]
L0029  tbz      w0, #0, L0032
L0030  cbnz     x8, L0036
L0031  b        L0054
L0032  cbz      x8, L0054
L0033  ldr      w9, [x8, #0x30]
L0034  cmp      w9, #1
L0035  b.le     L0038
L0036  ldp      x0, x1, [x8, #0x20]
L0037  b        L0050
L0038  ldr      x0, [x22]
L0039  ldp      x22, x21, [x8, #0x20]
L0040  ldp      x20, x19, [x19, #0x68]
L0041  ldr      w8, [x0, #0xe0]
L0042  cbnz     w8, L0044
L0043  bl       ext_00016
L0044  mov      x0, x22
L0045  mov      x1, x21
L0046  mov      x2, x20
L0047  mov      x3, x19
L0048  mov      x4, xzr
L0049  bl       Int128::op_Addition
L0050  ldp      x19, x30, [sp, #0x20]
L0051  ldp      x21, x20, [sp, #0x10]
L0052  ldr      x22, [sp], #0x30
L0053  ret
L0054  bl       ext_00011

; 98492  ActorData::set_CurMagazinesNum(value)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x28]
L0002  cbz      x8, L0009
L0003  ldr      w8, [x8, #0x1c0]
L0004  cmp      w8, w1
L0005  csel     w8, w8, w1, lt
L0006  str      w8, [x0, #0xa4]
L0007  ldr      x30, [sp], #0x10
L0008  ret
L0009  bl       ext_00011

; 98493  ActorData::get_SurvivalTime()
L0000  ldr      x0, [x0, #0xa8]
L0001  ret

; 98494  ActorData::RefreshAttr()
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xc5b]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xcc8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xa50]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xc5b]
L0017  ldrb     w8, [x19, #0x38]
L0018  cbz      w8, L0156
L0019  ldr      x22, [x19, #0x28]
L0020  strb     wzr, [x19, #0x38]
L0021  cbz      x22, L0172
L0022  ldr      x1, [x19, #0x30]
L0023  adrp     x23, ext_00001
L0024  ldp      x20, x21, [x22, #0x20]
L0025  ldr      x23, [x23, #0xcc8]
L0026  mov      x0, x22
L0027  bl       ActorAttrData::Set
L0028  ldr      x0, [x23]
L0029  ldr      x24, [x19, #0x20]
L0030  add      x23, x19, #0xb0
L0031  ldr      w8, [x0, #0xe0]
L0032  cbnz     w8, L0034
L0033  bl       ext_00016
L0034  mov      x0, x24
L0035  mov      x1, x23
L0036  bl       ActorAttrImpactMgr::MergeAttrImpactList
L0037  ldr      x0, [x23]
L0038  cbz      x0, L0172
L0039  adrp     x26, ext_00001
L0040  ldr      x26, [x26, #0xa50]
L0041  mov      x1, x22
L0042  bl       ActorAttrImpactMgr::RefreshFinalAttr
L0043  ldr      x0, [x26]
L0044  ldp      x23, x22, [x22, #0x20]
L0045  ldr      w8, [x0, #0xe0]
L0046  cbnz     w8, L0048
L0047  bl       ext_00016
L0048  mov      x0, x23
L0049  mov      x1, x22
L0050  mov      x2, x20
L0051  mov      x3, x21
L0052  mov      x4, xzr
L0053  bl       Int128::op_Inequality
L0054  tbz      w0, #0, L0156
L0055  ldr      x8, [x19, #0x28]
L0056  cbz      x8, L0172
L0057  ldr      w9, [x8, #0x30]
L0058  cmp      w9, #1
L0059  b.gt     L0094
L0060  ldr      x0, [x26]
L0061  ldp      x23, x22, [x19, #0x68]
L0062  ldp      x25, x24, [x8, #0x20]
L0063  ldr      w9, [x0, #0xe0]
L0064  cbnz     w9, L0066
L0065  bl       ext_00016
L0066  mov      x0, x25
L0067  mov      x1, x24
L0068  mov      x2, xzr
L0069  bl       Int128::op_UnaryNegation
L0070  mov      x2, x0
L0071  mov      x3, x1
L0072  mov      x0, x23
L0073  mov      x1, x22
L0074  mov      x4, xzr
L0075  bl       Int128::op_LessThan
L0076  tbz      w0, #0, L0094
L0077  ldr      x8, [x19, #0x28]
L0078  cbz      x8, L0172
L0079  ldr      x0, [x26]
L0080  ldp      x23, x22, [x8, #0x20]
L0081  ldr      w9, [x0, #0xe0]
L0082  cbnz     w9, L0084
L0083  bl       ext_00016
L0084  mov      x0, x23
L0085  mov      x1, x22
L0086  mov      x2, xzr
L0087  bl       Int128::op_UnaryNegation
L0088  mov      x2, x0
L0089  mov      x3, x1
L0090  mov      x0, x19
L0091  mov      x1, x2
L0092  mov      x2, x3
L0093  bl       ActorData::set_MaxTempHp
L0094  ldr      x8, [x19, #0x28]
L0095  cbz      x8, L0172
L0096  ldr      x0, [x26]
L0097  ldp      x23, x22, [x8, #0x20]
L0098  ldr      w9, [x0, #0xe0]
L0099  cbnz     w9, L0101
L0100  bl       ext_00016
L0101  mov      x0, x23
L0102  mov      x1, x22
L0103  mov      x2, x20
L0104  mov      x3, x21
L0105  mov      x4, xzr
L0106  bl       Int128::op_Subtraction
L0107  mov      x20, x0
L0108  mov      x21, x1
L0109  mov      w0, wzr
L0110  mov      x1, xzr
L0111  bl       Int128::op_Implicit
L0112  mov      x2, x0
L0113  mov      x3, x1
L0114  mov      x0, x20
L0115  mov      x1, x21
L0116  mov      x4, xzr
L0117  bl       Int128::op_LessThan
L0118  tbz      w0, #0, L0162
L0119  ldr      x8, [x19, #0x28]
L0120  cbz      x8, L0172
L0121  ldr      x0, [x26]
L0122  ldp      x23, x22, [x19, #0x78]
L0123  ldp      x21, x20, [x8, #0x20]
L0124  ldr      w9, [x0, #0xe0]
L0125  cbnz     w9, L0127
L0126  bl       ext_00016
L0127  mov      x0, x23
L0128  mov      x1, x22
L0129  mov      x2, x21
L0130  mov      x3, x20
L0131  mov      x4, xzr
L0132  bl       Int128::op_GreaterThan
L0133  tbz      w0, #0, L0156
L0134  ldr      x8, [x19, #0x28]
L0135  cbz      x8, L0172
L0136  ldr      x0, [x26]
L0137  ldp      x23, x22, [x19, #0x78]
L0138  ldp      x21, x20, [x8, #0x20]
L0139  ldr      w9, [x0, #0xe0]
L0140  cbnz     w9, L0142
L0141  bl       ext_00016
L0142  mov      x0, x23
L0143  mov      x1, x22
L0144  mov      x2, x21
L0145  mov      x3, x20
L0146  mov      x4, xzr
L0147  bl       Int128::op_Subtraction
L0148  ldr      x20, [x19, #0x10]
L0149  mov      x2, xzr
L0150  bl       Int128::op_UnaryNegation
L0151  mov      x2, x0
L0152  mov      x3, x1
L0153  mov      x0, x19
L0154  mov      x1, x20
L0155  b        L0166
L0156  ldp      x19, x30, [sp, #0x40]
L0157  ldp      x21, x20, [sp, #0x30]
L0158  ldp      x23, x22, [sp, #0x20]
L0159  ldp      x25, x24, [sp, #0x10]
L0160  ldr      x26, [sp], #0x50
L0161  ret
L0162  ldr      x1, [x19, #0x10]
L0163  mov      x0, x19
L0164  mov      x2, x20
L0165  mov      x3, x21
L0166  ldp      x19, x30, [sp, #0x40]
L0167  ldp      x21, x20, [sp, #0x30]
L0168  ldp      x23, x22, [sp, #0x20]
L0169  ldp      x25, x24, [sp, #0x10]
L0170  ldr      x26, [sp], #0x50
L0171  b        ActorData::DirectAddHp
L0172  bl       ext_00011

; 98495  ActorData::DirectAddHp(actor, num)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x23, ext_00000
L0006  ldrb     w8, [x23, #0xc5c]
L0007  mov      x21, x3
L0008  mov      x22, x2
L0009  mov      x19, x1
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0023
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0x950]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xa50]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x7b0]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x23, #0xc5c]
L0023  ldr      x8, [x20, #0xb8]
L0024  cbnz     x8, L0037
L0025  adrp     x8, ext_00184
L0026  ldr      x8, [x8, #0x950]
L0027  ldr      x0, [x8]
L0028  bl       ext_00004
L0029  mov      x1, xzr
L0030  mov      x23, x0
L0031  bl       DamageInfo::.ctor
L0032  str      x23, [x20, #0xb8]
L0033  cbz      x23, L0107
L0034  mov      x0, x23
L0035  mov      x1, xzr
L0036  bl       DamageInfo::Reset
L0037  adrp     x24, ext_00001
L0038  ldr      x8, [x20, #0xc0]
L0039  ldr      x24, [x24, #0xa50]
L0040  cbnz     x8, L0049
L0041  adrp     x8, ext_00001
L0042  ldr      x8, [x8, #0x7b0]
L0043  ldr      x0, [x8]
L0044  bl       ext_00004
L0045  mov      x1, xzr
L0046  mov      x23, x0
L0047  bl       SkillImpactData::.ctor
L0048  str      x23, [x20, #0xc0]
L0049  ldr      x0, [x24]
L0050  ldr      w8, [x0, #0xe0]
L0051  cbnz     w8, L0053
L0052  bl       ext_00016
L0053  mov      w0, wzr
L0054  mov      x1, xzr
L0055  bl       Int128::op_Implicit
L0056  mov      x2, x0
L0057  mov      x3, x1
L0058  mov      x0, x22
L0059  mov      x1, x21
L0060  mov      x4, xzr
L0061  bl       Int128::op_GreaterThan
L0062  ldr      x8, [x20, #0xc0]
L0063  cbz      x8, L0107
L0064  tst      w0, #1
L0065  mov      w9, #3
L0066  cinc     w9, w9, ne
L0067  str      w9, [x8, #0x14]
L0068  cbz      x19, L0107
L0069  ldr      x8, [x19, #0x188]
L0070  cbz      x8, L0107
L0071  ldr      x9, [x8, #0x28]
L0072  cbz      x9, L0107
L0073  ldr      x0, [x24]
L0074  ldp      x26, x25, [x9, #0x20]
L0075  ldp      x24, x23, [x8, #0x78]
L0076  ldr      w9, [x0, #0xe0]
L0077  cbnz     w9, L0079
L0078  bl       ext_00016
L0079  mov      x0, x26
L0080  mov      x1, x25
L0081  mov      x2, x24
L0082  mov      x3, x23
L0083  mov      x4, xzr
L0084  bl       Int128::op_Subtraction
L0085  mov      x2, x0
L0086  mov      x3, x1
L0087  mov      x0, x22
L0088  mov      x1, x21
L0089  mov      x4, xzr
L0090  bl       Int128::Min
L0091  ldr      x21, [x20, #0xb8]
L0092  mov      x2, xzr
L0093  bl       Int128::op_UnaryNegation
L0094  cbz      x21, L0107
L0095  stp      x0, x1, [x21, #0x10]
L0096  ldp      x2, x3, [x20, #0xb8]
L0097  mov      x0, x19
L0098  mov      x1, x19
L0099  ldp      x19, x30, [sp, #0x40]
L0100  ldp      x21, x20, [sp, #0x30]
L0101  ldp      x23, x22, [sp, #0x20]
L0102  ldp      x25, x24, [sp, #0x10]
L0103  mov      x4, xzr
L0104  mov      x5, xzr
L0105  ldr      x26, [sp], #0x50
L0106  b        ActorEntityEventHelper::SendSkillImpacted
L0107  bl       ext_00011

; 98496  ActorData::RefreshHpPercent()
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x20, ext_00000
L0007  ldrb     w8, [x20, #0xc5d]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0021
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xa50]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xaa0]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0xc5d]
L0021  ldr      x0, [x19, #0x10]
L0022  cbz      x0, L0214
L0023  adrp     x28, ext_00001
L0024  adrp     x27, ext_00001
L0025  ldr      x28, [x28, #0xa50]
L0026  ldr      x27, [x27, #0x698]
L0027  mov      x1, xzr
L0028  bl       ActorEntity::get_IsHero
L0029  tbnz     w0, #0, L0035
L0030  ldr      x0, [x19, #0x10]
L0031  cbz      x0, L0214
L0032  mov      x1, xzr
L0033  bl       ActorEntity::get_IsWarPartner
L0034  tbz      w0, #0, L0082
L0035  mov      x0, x19
L0036  bl       ActorData::get_RealHp
L0037  mov      x20, x0
L0038  mov      x0, x19
L0039  mov      x21, x1
L0040  bl       ActorData::get_SingleHpRealMaxHp
L0041  mov      x22, x0
L0042  ldr      x0, [x28]
L0043  mov      x23, x1
L0044  ldr      w8, [x0, #0xe0]
L0045  cbnz     w8, L0047
L0046  bl       ext_00016
L0047  mov      x0, x20
L0048  mov      x1, x21
L0049  mov      x2, x22
L0050  mov      x3, x23
L0051  mov      x4, xzr
L0052  bl       Int128::GetPercent
L0053  mov      x20, x0
L0054  str      x20, [x19, #0x50]
L0055  ldr      x0, [x27]
L0056  adrp     x21, ext_00001
L0057  ldr      w8, [x0, #0xe0]
L0058  ldr      x21, [x21, #0xaa0]
L0059  cbnz     w8, L0062
L0060  bl       ext_00016
L0061  ldr      x0, [x27]
L0062  ldr      x8, [x0, #0xb8]
L0063  ldr      x0, [x21]
L0064  ldr      x21, [x8, #0x30]
L0065  ldr      w9, [x0, #0xe0]
L0066  ldr      x22, [x8, #0x18]
L0067  cbnz     w9, L0069
L0068  bl       ext_00016
L0069  mov      x0, x20
L0070  mov      x1, x21
L0071  mov      x2, x22
L0072  mov      x3, xzr
L0073  bl       TSMath::Clamp
L0074  str      x0, [x19, #0x50]
L0075  ldp      x19, x30, [sp, #0x50]
L0076  ldp      x21, x20, [sp, #0x40]
L0077  ldp      x23, x22, [sp, #0x30]
L0078  ldp      x25, x24, [sp, #0x20]
L0079  ldp      x27, x26, [sp, #0x10]
L0080  ldr      x28, [sp], #0x60
L0081  ret
L0082  mov      x0, x19
L0083  bl       ActorData::get_SingleHpRealMaxHp
L0084  mov      x20, x0
L0085  ldr      x0, [x28]
L0086  mov      x21, x1
L0087  ldr      w8, [x0, #0xe0]
L0088  cbnz     w8, L0090
L0089  bl       ext_00016
L0090  mov      w0, wzr
L0091  mov      x1, xzr
L0092  bl       Int128::op_Implicit
L0093  mov      x2, x0
L0094  mov      x3, x1
L0095  mov      x0, x20
L0096  mov      x1, x21
L0097  mov      x4, xzr
L0098  bl       Int128::op_Equality
L0099  tbz      w0, #0, L0108
L0100  ldr      x0, [x27]
L0101  ldr      w8, [x0, #0xe0]
L0102  cbnz     w8, L0105
L0103  bl       ext_00016
L0104  ldr      x0, [x27]
L0105  ldr      x8, [x0, #0xb8]
L0106  ldr      x20, [x8, #0x18]
L0107  b        L0054
L0108  mov      x0, x19
L0109  bl       ActorData::get_RealHp
L0110  mov      x20, x0
L0111  mov      x0, x19
L0112  mov      x21, x1
L0113  bl       ActorData::get_SingleHpRealMaxHp
L0114  mov      x22, x0
L0115  ldr      x0, [x28]
L0116  mov      x23, x1
L0117  ldr      w8, [x0, #0xe0]
L0118  cbnz     w8, L0120
L0119  bl       ext_00016
L0120  mov      x0, x20
L0121  mov      x1, x21
L0122  mov      x2, x22
L0123  mov      x3, x23
L0124  mov      x4, xzr
L0125  bl       Int128::GetPercent
L0126  mov      x20, x0
L0127  mov      x0, x19
L0128  bl       ActorData::get_CurMaxHpCount
L0129  ldr      x8, [x19, #0x28]
L0130  cbz      x8, L0214
L0131  mov      w21, w0
L0132  ldr      x0, [x27]
L0133  ldr      w22, [x8, #0x30]
L0134  ldr      w9, [x0, #0xe0]
L0135  cbnz     w9, L0137
L0136  bl       ext_00016
L0137  cmp      w22, #2
L0138  b.ge     L0166
L0139  sub      w0, w21, #1
L0140  mov      x1, xzr
L0141  bl       FP::op_Implicit
L0142  mov      x22, x0
L0143  mov      x0, x19
L0144  bl       ActorData::get_RealMaxHp
L0145  mov      x23, x0
L0146  mov      x0, x19
L0147  mov      x24, x1
L0148  bl       ActorData::get_SingleHpRealMaxHp
L0149  mov      x25, x0
L0150  ldr      x0, [x28]
L0151  mov      x26, x1
L0152  ldr      w8, [x0, #0xe0]
L0153  cbnz     w8, L0155
L0154  bl       ext_00016
L0155  mov      x0, x23
L0156  mov      x1, x24
L0157  mov      x2, x25
L0158  mov      x3, x26
L0159  mov      x4, xzr
L0160  bl       Int128::GetPercent
L0161  mov      x1, x0
L0162  mov      x0, x22
L0163  mov      x2, xzr
L0164  bl       FP::op_Addition
L0165  b        L0169
L0166  mov      w0, w21
L0167  mov      x1, xzr
L0168  bl       FP::op_Implicit
L0169  mov      x22, x0
L0170  cmp      w21, #0
L0171  b.le     L0206
L0172  ldr      x0, [x28]
L0173  ldr      w23, [x19, #0xa0]
L0174  ldr      w8, [x0, #0xe0]
L0175  cbnz     w8, L0177
L0176  bl       ext_00016
L0177  sub      w0, w23, #1
L0178  mov      x1, xzr
L0179  bl       Int128::op_Implicit
L0180  mov      x23, x0
L0181  mov      x24, x1
L0182  mov      w0, w21
L0183  mov      x1, xzr
L0184  bl       Int128::op_Implicit
L0185  mov      x2, x0
L0186  mov      x3, x1
L0187  mov      x0, x23
L0188  mov      x1, x24
L0189  mov      x4, xzr
L0190  bl       Int128::GetPercent
L0191  ldr      x8, [x27]
L0192  mov      x21, x0
L0193  ldr      w9, [x8, #0xe0]
L0194  cbnz     w9, L0197
L0195  mov      x0, x8
L0196  bl       ext_00016
L0197  mov      x0, x20
L0198  mov      x1, x22
L0199  mov      x2, xzr
L0200  bl       FP::op_Division
L0201  mov      x1, x0
L0202  mov      x0, x21
L0203  mov      x2, xzr
L0204  bl       FP::op_Addition
L0205  b        L0053
L0206  ldr      x0, [x27]
L0207  ldr      w8, [x0, #0xe0]
L0208  cbnz     w8, L0210
L0209  bl       ext_00016
L0210  mov      w0, wzr
L0211  mov      x1, xzr
L0212  bl       FP::op_Implicit
L0213  b        L0053
L0214  bl       ext_00011

; 98497  ActorData::MarkBaseImpactDirty()
L0000  mov      w8, #1
L0001  strb     w8, [x0, #0x38]
L0002  b        ActorData::RefreshAttr

; 98498  ActorData::Start()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x40]
L0002  cbz      x8, L0007
L0003  ldr      x9, [x0, #0x10]
L0004  str      x9, [x8, #0x18]
L0005  ldr      x30, [sp], #0x10
L0006  ret
L0007  bl       ext_00011

; 98499  ActorData::FixedUpdate(deltaTime)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xc5e]
L0004  mov      x20, x1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xc5e]
L0012  ldr      x0, [x19, #0x10]
L0013  cbz      x0, L0043
L0014  ldr      x8, [x0]
L0015  ldr      x9, [x8, #0x248]
L0016  ldr      x1, [x8, #0x250]
L0017  blr      x9
L0018  tbz      w0, #0, L0040
L0019  ldr      x0, [x19, #0x10]
L0020  cbz      x0, L0043
L0021  mov      x1, xzr
L0022  bl       ActorEntity::get_IsDied
L0023  tbnz     w0, #0, L0040
L0024  ldr      x8, [x19, #0x10]
L0025  cbz      x8, L0043
L0026  ldrb     w8, [x8, #0x1a0]
L0027  cbnz     w8, L0040
L0028  adrp     x8, ext_00001
L0029  ldr      x8, [x8, #0x698]
L0030  ldr      x21, [x19, #0xa8]
L0031  ldr      x0, [x8]
L0032  ldr      w8, [x0, #0xe0]
L0033  cbnz     w8, L0035
L0034  bl       ext_00016
L0035  mov      x0, x21
L0036  mov      x1, x20
L0037  mov      x2, xzr
L0038  bl       FP::op_Addition
L0039  str      x0, [x19, #0xa8]
L0040  ldp      x19, x30, [sp, #0x10]
L0041  ldp      x21, x20, [sp], #0x20
L0042  ret
L0043  bl       ext_00011

; 98500  ActorData::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xc5f]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xc5f]
L0013  ldr      x1, [x19, #0x20]
L0014  bl       ActorData::ClearImpactList
L0015  ldr      x0, [x20]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0020
L0018  bl       ext_00016
L0019  ldr      x0, [x20]
L0020  ldr      x8, [x0, #0xb8]
L0021  ldr      x8, [x8, #0x30]
L0022  str      x8, [x19, #0xa8]
L0023  ldp      x19, x30, [sp, #0x10]
L0024  ldp      x21, x20, [sp], #0x20
L0025  ret

; 98501  ActorData::ClearImpactList(listImpact)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xc60]
L0004  mov      x19, x1
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00184
L0007  ldr      x0, [x0, #0x958]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0x920]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0x928]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xc60]
L0017  cbz      x19, L0048
L0018  ldr      w2, [x19, #0x18]
L0019  cmp      w2, #1
L0020  b.lt     L0034
L0021  adrp     x21, ext_00184
L0022  ldr      x21, [x21, #0x928]
L0023  mov      w20, wzr
L0024  ldr      x2, [x21]
L0025  mov      x0, x19
L0026  mov      w1, w20
L0027  bl       ext_00039
L0028  cbz      x0, L0048
L0029  str      xzr, [x0, #0x10]
L0030  ldr      w2, [x19, #0x18]
L0031  add      w20, w20, #1
L0032  cmp      w20, w2
L0033  b.lt     L0024
L0034  ldr      w8, [x19, #0x1c]
L0035  cmp      w2, #1
L0036  add      w8, w8, #1
L0037  stp      wzr, w8, [x19, #0x18]
L0038  b.lt     L0045
L0039  ldr      x0, [x19, #0x10]
L0040  ldp      x19, x30, [sp, #0x10]
L0041  mov      w1, wzr
L0042  mov      x3, xzr
L0043  ldp      x21, x20, [sp], #0x20
L0044  b        ext_00059
L0045  ldp      x19, x30, [sp, #0x10]
L0046  ldp      x21, x20, [sp], #0x20
L0047  ret
L0048  bl       ext_00011

; 98502  ActorData::.ctor()
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x25, ext_00000
L0006  adrp     x26, ext_00184
L0007  adrp     x20, ext_00184
L0008  adrp     x24, ext_00184
L0009  adrp     x23, ext_00184
L0010  adrp     x22, ext_00184
L0011  adrp     x21, ext_00001
L0012  ldr      x26, [x26, #0x960]
L0013  ldrb     w8, [x25, #0xc61]
L0014  ldr      x20, [x20, #0x968]
L0015  ldr      x24, [x24, #0x970]
L0016  ldr      x23, [x23, #0x978]
L0017  ldr      x22, [x22, #0x980]
L0018  ldr      x21, [x21, #0x698]
L0019  mov      x19, x0
L0020  tbnz     w8, #0, L0041
L0021  adrp     x0, ext_00184
L0022  ldr      x0, [x0, #0x970]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00184
L0025  ldr      x0, [x0, #0x978]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00001
L0028  ldr      x0, [x0, #0x698]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00184
L0031  ldr      x0, [x0, #0x980]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00184
L0034  ldr      x0, [x0, #0x968]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00184
L0037  ldr      x0, [x0, #0x960]
L0038  bl       ext_00002
L0039  mov      w8, #1
L0040  strb     w8, [x25, #0xc61]
L0041  ldr      x0, [x26]
L0042  bl       ext_00004
L0043  ldr      x1, [x20]
L0044  mov      x20, x0
L0045  bl       ext_00055
L0046  str      x20, [x19, #0x20]
L0047  ldr      x0, [x24]
L0048  bl       ext_00004
L0049  mov      x20, x0
L0050  bl       ActorAttrData::.ctor
L0051  str      x20, [x19, #0x28]
L0052  ldr      x0, [x24]
L0053  bl       ext_00004
L0054  mov      x20, x0
L0055  bl       ActorAttrData::.ctor
L0056  mov      w8, #1
L0057  str      x20, [x19, #0x30]
L0058  strb     w8, [x19, #0x38]
L0059  ldr      x0, [x23]
L0060  bl       ext_00004
L0061  mov      x1, xzr
L0062  mov      x20, x0
L0063  bl       BattleGlobalAttrData::.ctor
L0064  str      x20, [x19, #0x40]
L0065  ldr      x0, [x22]
L0066  bl       ext_00004
L0067  mov      x1, xzr
L0068  mov      x20, x0
L0069  bl       ext_00015
L0070  str      x20, [x19, #0x48]
L0071  ldr      x0, [x21]
L0072  ldr      w8, [x0, #0xe0]
L0073  cbnz     w8, L0076
L0074  bl       ext_00016
L0075  ldr      x0, [x21]
L0076  ldr      x8, [x0, #0xb8]
L0077  mov      x0, x19
L0078  mov      x1, xzr
L0079  ldr      x8, [x8, #0x30]
L0080  str      x8, [x19, #0xa8]
L0081  ldp      x19, x30, [sp, #0x40]
L0082  ldp      x21, x20, [sp, #0x30]
L0083  ldp      x23, x22, [sp, #0x20]
L0084  ldp      x25, x24, [sp, #0x10]
L0085  ldr      x26, [sp], #0x50
L0086  b        ActorEntityCmpt::.ctor
