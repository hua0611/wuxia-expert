; 98944  DamageLinkBuff::OnCreate()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xd6f]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0030
L0007  adrp     x0, ext_00184
L0008  ldr      x0, [x0, #0xb08]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00184
L0011  ldr      x0, [x0, #0xb10]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0x80]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00241
L0017  ldr      x0, [x0, #0x88]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0x698]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0xf00]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00001
L0026  ldr      x0, [x0, #0xcb0]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x20, #0xd6f]
L0030  ldr      x8, [x19, #0x18]
L0031  cbz      x8, L0184
L0032  ldr      x8, [x8, #0x18]
L0033  cbz      x8, L0184
L0034  ldr      w9, [x8, #0x18]
L0035  cbz      w9, L0185
L0036  adrp     x22, ext_00001
L0037  ldr      x22, [x22, #0x698]
L0038  ldr      x20, [x8, #0x20]
L0039  ldr      x0, [x22]
L0040  ldr      w9, [x0, #0xe0]
L0041  cbnz     w9, L0043
L0042  bl       ext_00016
L0043  mov      w0, #0x2710
L0044  mov      x1, xzr
L0045  bl       FP::op_Implicit
L0046  mov      x1, x0
L0047  mov      x0, x20
L0048  mov      x2, xzr
L0049  bl       FP::op_Division
L0050  ldr      x8, [x19, #0x18]
L0051  str      x0, [x19, #0x40]
L0052  cbz      x8, L0184
L0053  ldr      x8, [x8, #0x18]
L0054  cbz      x8, L0184
L0055  ldr      w9, [x8, #0x18]
L0056  cmp      w9, #1
L0057  b.ls     L0185
L0058  add      x0, x8, #0x28
L0059  mov      x1, xzr
L0060  bl       FP::AsInt
L0061  ldr      x8, [x19, #0x18]
L0062  str      w0, [x19, #0x48]
L0063  cbz      x8, L0184
L0064  ldr      x8, [x8, #0x18]
L0065  cbz      x8, L0184
L0066  ldr      w9, [x8, #0x18]
L0067  cmp      w9, #3
L0068  b.ls     L0185
L0069  add      x0, x8, #0x38
L0070  mov      x1, xzr
L0071  bl       FP::AsInt
L0072  ldr      w1, [x19, #0x30]
L0073  str      w0, [x19, #0x4c]
L0074  cbz      w1, L0076
L0075  cbz      w0, L0146
L0076  mov      x0, x19
L0077  bl       DamageLinkBuff::SelectTargets
L0078  ldr      x8, [x19, #0x20]
L0079  cbz      x8, L0184
L0080  adrp     x9, ext_00184
L0081  ldr      x9, [x9, #0xb08]
L0082  adrp     x21, ext_00241
L0083  ldr      x20, [x8, #0x200]
L0084  ldr      x0, [x9]
L0085  ldr      x21, [x21, #0x88]
L0086  bl       ext_00004
L0087  ldr      x2, [x21]
L0088  mov      x1, x19
L0089  mov      x3, xzr
L0090  mov      x21, x0
L0091  bl       ext_00214
L0092  cbz      x20, L0184
L0093  adrp     x8, ext_00184
L0094  ldr      x8, [x8, #0xb10]
L0095  ldr      x3, [x19, #0x20]
L0096  mov      w1, #0x12
L0097  mov      x0, x20
L0098  ldr      x4, [x8]
L0099  mov      x2, x21
L0100  bl       ext_00215
L0101  ldr      x8, [x19, #0x38]
L0102  cbz      x8, L0184
L0103  ldr      w8, [x8, #0x18]
L0104  cmp      w8, #1
L0105  b.lt     L0142
L0106  adrp     x8, ext_00241
L0107  ldr      x8, [x8, #0x80]
L0108  ldr      x0, [x8]
L0109  bl       ext_00004
L0110  mov      x1, xzr
L0111  mov      x20, x0
L0112  bl       ext_00015
L0113  cbz      x20, L0184
L0114  ldr      x8, [x19, #0x38]
L0115  str      x8, [x20, #0x10]
L0116  ldr      x8, [x19, #0x18]
L0117  cbz      x8, L0184
L0118  ldr      x21, [x8, #0x18]
L0119  cbz      x21, L0184
L0120  ldr      x0, [x22]
L0121  ldr      w8, [x0, #0xe0]
L0122  cbnz     w8, L0124
L0123  bl       ext_00016
L0124  ldr      w8, [x21, #0x18]
L0125  cmp      w8, #2
L0126  b.ls     L0185
L0127  add      x0, x21, #0x30
L0128  mov      x1, xzr
L0129  bl       FP::AsInt
L0130  str      w0, [x20, #0x18]
L0131  ldr      x0, [x19, #0x20]
L0132  cbz      x0, L0184
L0133  mov      x2, x20
L0134  ldp      x19, x30, [sp, #0x20]
L0135  ldp      x21, x20, [sp, #0x10]
L0136  mov      w1, #0x74
L0137  mov      w3, #1
L0138  mov      w4, wzr
L0139  mov      x5, xzr
L0140  ldr      x22, [sp], #0x30
L0141  b        Entity::SendVisualEvent
L0142  ldp      x19, x30, [sp, #0x20]
L0143  ldp      x21, x20, [sp, #0x10]
L0144  ldr      x22, [sp], #0x30
L0145  ret
L0146  ldr      x8, [x19, #0x20]
L0147  cbz      x8, L0184
L0148  ldr      x0, [x8, #0x228]
L0149  cbz      x0, L0184
L0150  mov      x2, xzr
L0151  bl       SkillCaster::FindAttachPlayData
L0152  cbz      x0, L0078
L0153  mov      x20, x0
L0154  ldr      x0, [x0, #0x20]
L0155  mov      x1, xzr
L0156  mov      x2, xzr
L0157  bl       ActorEntity::op_Inequality
L0158  tbz      w0, #0, L0078
L0159  ldr      x0, [x19, #0x38]
L0160  cbz      x0, L0184
L0161  adrp     x9, ext_00001
L0162  ldr      x9, [x9, #0xf00]
L0163  ldr      w10, [x0, #0x1c]
L0164  ldr      x1, [x20, #0x20]
L0165  ldr      x8, [x0, #0x10]
L0166  ldr      x9, [x9]
L0167  add      w10, w10, #1
L0168  str      w10, [x0, #0x1c]
L0169  cbz      x8, L0184
L0170  ldrsw    x10, [x0, #0x18]
L0171  ldr      w11, [x8, #0x18]
L0172  cmp      w10, w11
L0173  b.hs     L0179
L0174  add      w9, w10, #1
L0175  add      x8, x8, x10, lsl #3
L0176  str      w9, [x0, #0x18]
L0177  str      x1, [x8, #0x20]
L0178  b        L0078
L0179  ldr      x8, [x9, #0x20]
L0180  ldr      x8, [x8, #0xc0]
L0181  ldr      x2, [x8, #0x70]
L0182  bl       ext_00075
L0183  b        L0078
L0184  bl       ext_00011
L0185  bl       ext_00012

; 98945  DamageLinkBuff::SelectTargets()
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xd70]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0032
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xf00]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xec0]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xee8]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0xea0]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0xcb0]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0xcb8]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00001
L0028  ldr      x0, [x0, #0xea8]
L0029  bl       ext_00002
L0030  mov      w8, #1
L0031  strb     w8, [x20, #0xd70]
L0032  ldr      w8, [x19, #0x4c]
L0033  adrp     x24, ext_00001
L0034  ldr      x24, [x24, #0xf00]
L0035  cmp      w8, #1
L0036  b.ne     L0067
L0037  ldr      x8, [x19, #0x20]
L0038  cbz      x8, L0241
L0039  ldr      x0, [x8, #0x78]
L0040  mov      x1, xzr
L0041  mov      x2, xzr
L0042  bl       ActorEntity::op_Inequality
L0043  tbz      w0, #0, L0226
L0044  ldr      x8, [x19, #0x20]
L0045  cbz      x8, L0241
L0046  ldr      x1, [x8, #0x78]
L0047  cbz      x1, L0241
L0048  ldrb     w8, [x1, #0x89]
L0049  cbz      w8, L0226
L0050  ldr      x0, [x19, #0x38]
L0051  cbz      x0, L0241
L0052  ldr      w10, [x0, #0x1c]
L0053  ldr      x8, [x0, #0x10]
L0054  ldr      x9, [x24]
L0055  add      w10, w10, #1
L0056  str      w10, [x0, #0x1c]
L0057  cbz      x8, L0241
L0058  ldrsw    x10, [x0, #0x18]
L0059  ldr      w11, [x8, #0x18]
L0060  cmp      w10, w11
L0061  b.hs     L0232
L0062  add      w9, w10, #1
L0063  add      x8, x8, x10, lsl #3
L0064  str      w9, [x0, #0x18]
L0065  str      x1, [x8, #0x20]
L0066  b        L0226
L0067  adrp     x8, ext_00001
L0068  ldr      x8, [x8, #0xea8]
L0069  adrp     x20, ext_00001
L0070  ldr      x0, [x8]
L0071  ldr      x20, [x20, #0xea0]
L0072  bl       ext_00004
L0073  ldr      x1, [x20]
L0074  mov      x20, x0
L0075  bl       ext_00055
L0076  mov      x0, x19
L0077  mov      x1, xzr
L0078  bl       BuffBaseFunc::get_Context
L0079  cbz      x0, L0241
L0080  ldr      x8, [x19, #0x20]
L0081  cbz      x8, L0241
L0082  ldr      x0, [x0, #0x40]
L0083  cbz      x0, L0241
L0084  ldr      w1, [x8, #0x58]
L0085  adrp     x25, ext_00001
L0086  ldr      x25, [x25, #0xcb8]
L0087  mov      w5, #1
L0088  mov      w2, wzr
L0089  mov      w3, wzr
L0090  mov      w4, wzr
L0091  mov      x6, xzr
L0092  bl       ActorEntityMgr::GetAllActorsBySide
L0093  cbz      x0, L0159
L0094  ldr      w8, [x0, #0x18]
L0095  mov      x21, x0
L0096  cmp      w8, #1
L0097  b.lt     L0159
L0098  mov      w22, wzr
L0099  ldr      x2, [x25]
L0100  mov      x0, x21
L0101  mov      w1, w22
L0102  bl       ext_00039
L0103  cbz      x0, L0241
L0104  ldrb     w8, [x0, #0x89]
L0105  mov      x23, x0
L0106  cbz      w8, L0155
L0107  ldr      w8, [x19, #0x4c]
L0108  cmp      w8, #2
L0109  b.ne     L0131
L0110  ldr      x0, [x23, #0x78]
L0111  ldr      x1, [x19, #0x20]
L0112  mov      x2, xzr
L0113  bl       ActorEntity::op_Equality
L0114  tbz      w0, #0, L0155
L0115  ldr      x0, [x19, #0x38]
L0116  cbz      x0, L0241
L0117  ldr      w10, [x0, #0x1c]
L0118  ldr      x8, [x0, #0x10]
L0119  ldr      x9, [x24]
L0120  add      w10, w10, #1
L0121  str      w10, [x0, #0x1c]
L0122  cbz      x8, L0241
L0123  ldrsw    x10, [x0, #0x18]
L0124  ldr      w11, [x8, #0x18]
L0125  cmp      w10, w11
L0126  b.hs     L0150
L0127  add      w9, w10, #1
L0128  add      x8, x8, x10, lsl #3
L0129  str      w9, [x0, #0x18]
L0130  b        L0145
L0131  cbz      x20, L0241
L0132  ldr      w10, [x20, #0x1c]
L0133  ldr      x8, [x20, #0x10]
L0134  ldr      x9, [x24]
L0135  add      w10, w10, #1
L0136  str      w10, [x20, #0x1c]
L0137  cbz      x8, L0241
L0138  ldrsw    x10, [x20, #0x18]
L0139  ldr      w11, [x8, #0x18]
L0140  cmp      w10, w11
L0141  b.hs     L0147
L0142  add      w9, w10, #1
L0143  add      x8, x8, x10, lsl #3
L0144  str      w9, [x20, #0x18]
L0145  str      x23, [x8, #0x20]
L0146  b        L0155
L0147  ldr      x8, [x9, #0x20]
L0148  mov      x0, x20
L0149  b        L0151
L0150  ldr      x8, [x9, #0x20]
L0151  ldr      x8, [x8, #0xc0]
L0152  ldr      x2, [x8, #0x70]
L0153  mov      x1, x23
L0154  bl       ext_00075
L0155  ldr      w8, [x21, #0x18]
L0156  add      w22, w22, #1
L0157  cmp      w22, w8
L0158  b.lt     L0099
L0159  ldr      w8, [x19, #0x4c]
L0160  cbnz     w8, L0226
L0161  ldr      w8, [x19, #0x48]
L0162  cmp      w8, #7
L0163  b.gt     L0226
L0164  cbz      x20, L0241
L0165  adrp     x8, ext_00001
L0166  ldr      x8, [x8, #0xee8]
L0167  ldr      x1, [x19, #0x20]
L0168  mov      x0, x20
L0169  ldr      x2, [x8]
L0170  bl       ext_00115
L0171  ldr      w8, [x19, #0x48]
L0172  cmp      w8, #1
L0173  b.lt     L0226
L0174  adrp     x26, ext_00001
L0175  ldr      x26, [x26, #0xec0]
L0176  mov      w23, wzr
L0177  ldr      w9, [x20, #0x18]
L0178  cmp      w9, #1
L0179  b.lt     L0223
L0180  mov      x0, x19
L0181  mov      x1, xzr
L0182  bl       BuffBaseFunc::get_Context
L0183  cbz      x0, L0241
L0184  ldr      x0, [x0, #0x30]
L0185  cbz      x0, L0241
L0186  ldr      w2, [x20, #0x18]
L0187  mov      w1, wzr
L0188  mov      x3, xzr
L0189  bl       TSRandom::Next
L0190  ldr      x2, [x25]
L0191  ldr      x22, [x19, #0x38]
L0192  mov      w21, w0
L0193  mov      x0, x20
L0194  mov      w1, w21
L0195  bl       ext_00039
L0196  cbz      x22, L0241
L0197  ldr      w10, [x22, #0x1c]
L0198  ldr      x8, [x22, #0x10]
L0199  ldr      x9, [x24]
L0200  add      w10, w10, #1
L0201  str      w10, [x22, #0x1c]
L0202  cbz      x8, L0241
L0203  ldrsw    x10, [x22, #0x18]
L0204  ldr      w11, [x8, #0x18]
L0205  mov      x1, x0
L0206  cmp      w10, w11
L0207  b.hs     L0213
L0208  add      w9, w10, #1
L0209  add      x8, x8, x10, lsl #3
L0210  str      w9, [x22, #0x18]
L0211  str      x1, [x8, #0x20]
L0212  b        L0218
L0213  ldr      x8, [x9, #0x20]
L0214  mov      x0, x22
L0215  ldr      x8, [x8, #0xc0]
L0216  ldr      x2, [x8, #0x70]
L0217  bl       ext_00075
L0218  ldr      x2, [x26]
L0219  mov      x0, x20
L0220  mov      w1, w21
L0221  bl       ext_00086
L0222  ldr      w8, [x19, #0x48]
L0223  add      w23, w23, #1
L0224  cmp      w23, w8
L0225  b.lt     L0177
L0226  ldp      x19, x30, [sp, #0x40]
L0227  ldp      x21, x20, [sp, #0x30]
L0228  ldp      x23, x22, [sp, #0x20]
L0229  ldp      x25, x24, [sp, #0x10]
L0230  ldr      x26, [sp], #0x50
L0231  ret
L0232  ldr      x8, [x9, #0x20]
L0233  ldp      x19, x30, [sp, #0x40]
L0234  ldp      x21, x20, [sp, #0x30]
L0235  ldp      x23, x22, [sp, #0x20]
L0236  ldr      x8, [x8, #0xc0]
L0237  ldp      x25, x24, [sp, #0x10]
L0238  ldr      x2, [x8, #0x70]
L0239  ldr      x26, [sp], #0x50
L0240  b        ext_00075
L0241  bl       ext_00011

; 98946  DamageLinkBuff::OnSkillImpact(caster, damageInfo, skillImpact, skillSource)
L0000  sub      sp, sp, #0x80
L0001  str      x28, [sp, #0x20]
L0002  stp      x27, x26, [sp, #0x30]
L0003  stp      x25, x24, [sp, #0x40]
L0004  stp      x23, x22, [sp, #0x50]
L0005  stp      x21, x20, [sp, #0x60]
L0006  stp      x19, x30, [sp, #0x70]
L0007  adrp     x23, ext_00000
L0008  ldrb     w8, [x23, #0xd71]
L0009  mov      x19, x4
L0010  mov      x20, x3
L0011  mov      x24, x2
L0012  mov      x21, x1
L0013  mov      x22, x0
L0014  tbnz     w8, #0, L0038
L0015  adrp     x0, ext_00184
L0016  ldr      x0, [x0, #0x950]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0xf88]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0xf90]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0xf98]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00001
L0028  ldr      x0, [x0, #0xa50]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00001
L0031  ldr      x0, [x0, #0xfa0]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00001
L0034  ldr      x0, [x0, #0xcb0]
L0035  bl       ext_00002
L0036  mov      w8, #1
L0037  strb     w8, [x23, #0xd71]
L0038  stp      xzr, xzr, [sp, #0x10]
L0039  str      xzr, [sp, #8]
L0040  ldr      x8, [x22, #0x38]
L0041  cbz      x8, L0212
L0042  ldr      w8, [x8, #0x18]
L0043  cmp      w8, #1
L0044  b.lt     L0204
L0045  ldr      x1, [x22, #0x20]
L0046  mov      x0, x21
L0047  mov      x2, xzr
L0048  bl       ActorEntity::op_Equality
L0049  tbnz     w0, #0, L0204
L0050  cbz      x24, L0212
L0051  ldr      w8, [x24, #0x8c]
L0052  cmp      w8, #7
L0053  b.eq     L0204
L0054  adrp     x8, ext_00184
L0055  ldr      x8, [x8, #0x950]
L0056  adrp     x28, ext_00001
L0057  ldr      x0, [x8]
L0058  ldr      x28, [x28, #0xa50]
L0059  bl       ext_00004
L0060  mov      x1, xzr
L0061  mov      x23, x0
L0062  bl       DamageInfo::.ctor
L0063  ldr      x0, [x28]
L0064  ldp      x26, x25, [x24, #0x10]
L0065  ldr      w8, [x0, #0xe0]
L0066  cbnz     w8, L0068
L0067  bl       ext_00016
L0068  mov      w0, wzr
L0069  mov      x1, xzr
L0070  bl       Int128::op_Implicit
L0071  mov      x2, x0
L0072  mov      x3, x1
L0073  mov      x0, x26
L0074  mov      x1, x25
L0075  mov      x4, xzr
L0076  bl       Int128::op_LessThanOrEqual
L0077  tbz      w0, #0, L0087
L0078  ldr      x0, [x28]
L0079  ldr      w8, [x0, #0xe0]
L0080  cbnz     w8, L0082
L0081  bl       ext_00016
L0082  mov      w0, wzr
L0083  mov      x1, xzr
L0084  bl       Int128::op_Implicit
L0085  cbnz     x23, L0099
L0086  b        L0212
L0087  ldr      x0, [x28]
L0088  ldp      x27, x25, [x24, #0x10]
L0089  ldr      x26, [x22, #0x40]
L0090  ldr      w8, [x0, #0xe0]
L0091  cbnz     w8, L0093
L0092  bl       ext_00016
L0093  mov      x0, x27
L0094  mov      x1, x25
L0095  mov      x2, x26
L0096  mov      x3, xzr
L0097  bl       Int128::op_Multiply
L0098  cbz      x23, L0212
L0099  stp      x0, x1, [x23, #0x10]
L0100  ldr      x0, [x28]
L0101  ldp      x26, x25, [x24, #0x58]
L0102  ldr      w8, [x0, #0xe0]
L0103  cbnz     w8, L0105
L0104  bl       ext_00016
L0105  mov      w0, wzr
L0106  mov      x1, xzr
L0107  bl       Int128::op_Implicit
L0108  mov      x2, x0
L0109  mov      x3, x1
L0110  mov      x0, x26
L0111  mov      x1, x25
L0112  mov      x4, xzr
L0113  bl       Int128::op_LessThanOrEqual
L0114  tbz      w0, #0, L0123
L0115  ldr      x0, [x28]
L0116  ldr      w8, [x0, #0xe0]
L0117  cbnz     w8, L0119
L0118  bl       ext_00016
L0119  mov      w0, wzr
L0120  mov      x1, xzr
L0121  bl       Int128::op_Implicit
L0122  b        L0134
L0123  ldr      x0, [x28]
L0124  ldp      x27, x25, [x24, #0x58]
L0125  ldr      x26, [x22, #0x40]
L0126  ldr      w8, [x0, #0xe0]
L0127  cbnz     w8, L0129
L0128  bl       ext_00016
L0129  mov      x0, x27
L0130  mov      x1, x25
L0131  mov      x2, x26
L0132  mov      x3, xzr
L0133  bl       Int128::op_Multiply
L0134  stp      x0, x1, [x23, #0x58]
L0135  ldr      x0, [x28]
L0136  ldp      x26, x25, [x24, #0x68]
L0137  ldr      w8, [x0, #0xe0]
L0138  cbnz     w8, L0140
L0139  bl       ext_00016
L0140  mov      w0, wzr
L0141  mov      x1, xzr
L0142  bl       Int128::op_Implicit
L0143  mov      x2, x0
L0144  mov      x3, x1
L0145  mov      x0, x26
L0146  mov      x1, x25
L0147  mov      x4, xzr
L0148  bl       Int128::op_LessThanOrEqual
L0149  tbz      w0, #0, L0158
L0150  ldr      x0, [x28]
L0151  ldr      w8, [x0, #0xe0]
L0152  cbnz     w8, L0154
L0153  bl       ext_00016
L0154  mov      w0, wzr
L0155  mov      x1, xzr
L0156  bl       Int128::op_Implicit
L0157  b        L0169
L0158  ldr      x0, [x28]
L0159  ldp      x26, x24, [x24, #0x68]
L0160  ldr      x25, [x22, #0x40]
L0161  ldr      w8, [x0, #0xe0]
L0162  cbnz     w8, L0164
L0163  bl       ext_00016
L0164  mov      x0, x26
L0165  mov      x1, x24
L0166  mov      x2, x25
L0167  mov      x3, xzr
L0168  bl       Int128::op_Multiply
L0169  mov      w8, #7
L0170  stp      x0, x1, [x23, #0x68]
L0171  str      w8, [x23, #0x8c]
L0172  ldr      x0, [x22, #0x38]
L0173  cbz      x0, L0212
L0174  adrp     x8, ext_00001
L0175  ldr      x8, [x8, #0xfa0]
L0176  adrp     x25, ext_00001
L0177  adrp     x24, ext_00001
L0178  ldr      x1, [x8]
L0179  ldr      x25, [x25, #0xf90]
L0180  ldr      x24, [x24, #0xf88]
L0181  add      x8, sp, #8
L0182  bl       ext_00126
L0183  ldr      x1, [x25]
L0184  add      x0, sp, #8
L0185  bl       ext_00127
L0186  tbz      w0, #0, L0201
L0187  ldr      x22, [sp, #0x18]
L0188  mov      x0, x22
L0189  mov      x1, xzr
L0190  mov      x2, xzr
L0191  bl       ActorEntity::op_Equality
L0192  tbnz     w0, #0, L0183
L0193  mov      x0, x22
L0194  mov      x1, x21
L0195  mov      x2, x23
L0196  mov      x3, x20
L0197  mov      x4, x19
L0198  mov      x5, xzr
L0199  bl       ActorEntityEventHelper::SendSkillImpacted
L0200  b        L0183
L0201  ldr      x1, [x24]
L0202  add      x0, sp, #8
L0203  bl       ext_00128
L0204  ldp      x19, x30, [sp, #0x70]
L0205  ldp      x21, x20, [sp, #0x60]
L0206  ldp      x23, x22, [sp, #0x50]
L0207  ldp      x25, x24, [sp, #0x40]
L0208  ldp      x27, x26, [sp, #0x30]
L0209  ldr      x28, [sp, #0x20]
L0210  add      sp, sp, #0x80
L0211  ret
L0212  bl       ext_00011
L0213  b        L0215
L0214  b        L0215
L0215  mov      x19, x0
L0216  cmp      w1, #1
L0217  b.ne     L0228
L0218  mov      x0, x19
L0219  bl       ext_00129
L0220  ldr      x20, [x0]
L0221  bl       ext_00130
L0222  ldr      x1, [x24]
L0223  add      x0, sp, #8
L0224  bl       ext_00128
L0225  cbz      x20, L0204
L0226  mov      x0, x20
L0227  bl       ext_00131
L0228  mov      x20, xzr
L0229  b        L0231
L0230  mov      x19, x0
L0231  ldr      x1, [x24]
L0232  add      x0, sp, #8
L0233  bl       ext_00128
L0234  cbnz     x20, L0237
L0235  mov      x0, x19
L0236  bl       ext_00132
L0237  mov      x0, x20
L0238  bl       ext_00131
L0239  bl       ext_00133

; 98947  DamageLinkBuff::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd72]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00184
L0007  ldr      x0, [x0, #0xb08]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xb20]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0x88]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xd72]
L0017  ldr      x8, [x19, #0x20]
L0018  cbz      x8, L0049
L0019  adrp     x9, ext_00184
L0020  ldr      x9, [x9, #0xb08]
L0021  adrp     x21, ext_00241
L0022  ldr      x20, [x8, #0x200]
L0023  ldr      x0, [x9]
L0024  ldr      x21, [x21, #0x88]
L0025  bl       ext_00004
L0026  ldr      x2, [x21]
L0027  mov      x1, x19
L0028  mov      x3, xzr
L0029  mov      x21, x0
L0030  bl       ext_00214
L0031  cbz      x20, L0049
L0032  adrp     x8, ext_00184
L0033  ldr      x8, [x8, #0xb20]
L0034  mov      w1, #0x12
L0035  mov      x0, x20
L0036  mov      x2, x21
L0037  ldr      x3, [x8]
L0038  bl       ext_00216
L0039  ldr      x0, [x19, #0x20]
L0040  cbz      x0, L0049
L0041  ldp      x19, x30, [sp, #0x10]
L0042  mov      w1, #0x75
L0043  mov      w3, #1
L0044  mov      x2, xzr
L0045  mov      w4, wzr
L0046  mov      x5, xzr
L0047  ldp      x21, x20, [sp], #0x20
L0048  b        Entity::SendVisualEvent
L0049  bl       ext_00011

; 98948  DamageLinkBuff::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00001
L0005  adrp     x20, ext_00001
L0006  ldrb     w8, [x21, #0xd73]
L0007  ldr      x22, [x22, #0xea8]
L0008  ldr      x20, [x20, #0xea0]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xea0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xea8]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xd73]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x1, [x20]
L0022  mov      x20, x0
L0023  bl       ext_00055
L0024  str      x20, [x19, #0x38]
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  mov      x1, xzr
L0029  ldr      x22, [sp], #0x30
L0030  b        BuffBaseFunc::.ctor
