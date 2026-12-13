; 98912  BuffFuncReviseTargetDotEffect::OnCreate()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd58]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xd58]
L0011  ldr      x8, [x19, #0x18]
L0012  cbz      x8, L0254
L0013  ldr      x20, [x8, #0x18]
L0014  cbz      x20, L0254
L0015  adrp     x8, ext_00001
L0016  ldr      x8, [x8, #0x698]
L0017  ldr      x0, [x8]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0021
L0020  bl       ext_00016
L0021  ldr      w8, [x20, #0x18]
L0022  cbz      w8, L0255
L0023  add      x0, x20, #0x20
L0024  mov      x1, xzr
L0025  bl       FP::AsInt
L0026  ldr      x8, [x19, #0x18]
L0027  str      w0, [x19, #0x38]
L0028  cbz      x8, L0254
L0029  ldr      x8, [x8, #0x18]
L0030  cbz      x8, L0254
L0031  ldr      w9, [x8, #0x18]
L0032  cmp      w9, #1
L0033  b.ls     L0255
L0034  add      x0, x8, #0x28
L0035  mov      x1, xzr
L0036  bl       FP::AsInt
L0037  ldr      x8, [x19, #0x18]
L0038  str      w0, [x19, #0x3c]
L0039  cbz      x8, L0254
L0040  ldr      x8, [x8, #0x18]
L0041  cbz      x8, L0254
L0042  ldr      w9, [x8, #0x18]
L0043  cmp      w9, #2
L0044  b.ls     L0255
L0045  ldr      x20, [x8, #0x30]
L0046  mov      w0, #0x2710
L0047  mov      x1, xzr
L0048  bl       FP::op_Implicit
L0049  mov      x1, x0
L0050  mov      x0, x20
L0051  mov      x2, xzr
L0052  bl       FP::op_Division
L0053  ldr      x8, [x19, #0x18]
L0054  str      x0, [x19, #0x40]
L0055  cbz      x8, L0254
L0056  ldr      x8, [x8, #0x18]
L0057  cbz      x8, L0254
L0058  ldr      w9, [x8, #0x18]
L0059  cmp      w9, #3
L0060  b.ls     L0255
L0061  ldr      x0, [x8, #0x38]
L0062  mov      x1, xzr
L0063  bl       FP::op_Explicit
L0064  ldr      x8, [x19, #0x18]
L0065  str      w0, [x19, #0x48]
L0066  cbz      x8, L0254
L0067  ldr      x8, [x8, #0x18]
L0068  cbz      x8, L0254
L0069  ldr      w9, [x8, #0x18]
L0070  cmp      w9, #4
L0071  b.ls     L0255
L0072  ldr      x20, [x8, #0x40]
L0073  mov      w0, wzr
L0074  mov      x1, xzr
L0075  bl       FP::op_Implicit
L0076  mov      x1, x0
L0077  mov      x0, x20
L0078  mov      x2, xzr
L0079  bl       FP::op_GreaterThan
L0080  ldr      x8, [x19, #0x18]
L0081  and      w9, w0, #1
L0082  strb     w9, [x19, #0x50]
L0083  cbz      x8, L0254
L0084  ldr      x8, [x8, #0x18]
L0085  cbz      x8, L0254
L0086  ldr      w9, [x8, #0x18]
L0087  cmp      w9, #5
L0088  b.ls     L0255
L0089  ldr      x0, [x8, #0x48]
L0090  mov      x1, xzr
L0091  bl       FP::op_Explicit
L0092  ldr      x8, [x19, #0x18]
L0093  str      w0, [x19, #0x4c]
L0094  cbz      x8, L0254
L0095  ldr      x8, [x8, #0x18]
L0096  cbz      x8, L0254
L0097  ldr      w9, [x8, #0x18]
L0098  cmp      w9, #6
L0099  b.ls     L0255
L0100  add      x0, x8, #0x50
L0101  mov      x1, xzr
L0102  bl       FP::AsInt
L0103  ldr      x8, [x19, #0x18]
L0104  str      w0, [x19, #0x54]
L0105  cbz      x8, L0254
L0106  ldr      x8, [x8, #0x18]
L0107  cbz      x8, L0254
L0108  ldr      w9, [x8, #0x18]
L0109  cmp      w9, #7
L0110  b.ls     L0255
L0111  ldr      x20, [x8, #0x58]
L0112  mov      w0, #0x2710
L0113  mov      x1, xzr
L0114  bl       FP::op_Implicit
L0115  mov      x1, x0
L0116  mov      x0, x20
L0117  mov      x2, xzr
L0118  bl       FP::op_Division
L0119  ldr      x8, [x19, #0x18]
L0120  str      x0, [x19, #0x58]
L0121  cbz      x8, L0254
L0122  ldr      x8, [x8, #0x18]
L0123  cbz      x8, L0254
L0124  ldr      w9, [x8, #0x18]
L0125  cmp      w9, #8
L0126  b.ls     L0255
L0127  ldr      x20, [x8, #0x60]
L0128  mov      w0, #0x2710
L0129  mov      x1, xzr
L0130  bl       FP::op_Implicit
L0131  mov      x1, x0
L0132  mov      x0, x20
L0133  mov      x2, xzr
L0134  bl       FP::op_Division
L0135  ldr      x8, [x19, #0x18]
L0136  str      x0, [x19, #0x60]
L0137  cbz      x8, L0254
L0138  ldr      x8, [x8, #0x18]
L0139  cbz      x8, L0254
L0140  ldr      w9, [x8, #0x18]
L0141  cmp      w9, #9
L0142  b.ls     L0255
L0143  ldr      x20, [x8, #0x68]
L0144  mov      w0, #0x2710
L0145  mov      x1, xzr
L0146  bl       FP::op_Implicit
L0147  mov      x1, x0
L0148  mov      x0, x20
L0149  mov      x2, xzr
L0150  bl       FP::op_Division
L0151  ldr      x8, [x19, #0x18]
L0152  str      x0, [x19, #0x68]
L0153  cbz      x8, L0254
L0154  ldr      x8, [x8, #0x18]
L0155  cbz      x8, L0254
L0156  ldr      w9, [x8, #0x18]
L0157  cmp      w9, #0xa
L0158  b.ls     L0255
L0159  add      x0, x8, #0x70
L0160  mov      x1, xzr
L0161  bl       FP::AsInt
L0162  ldr      x8, [x19, #0x18]
L0163  cmp      w0, #1
L0164  cset     w9, eq
L0165  strb     w9, [x19, #0x70]
L0166  cbz      x8, L0254
L0167  ldr      x8, [x8, #0x18]
L0168  cbz      x8, L0254
L0169  ldr      w9, [x8, #0x18]
L0170  cmp      w9, #0xb
L0171  b.ls     L0255
L0172  ldr      x20, [x8, #0x78]
L0173  mov      w0, #0x2710
L0174  mov      x1, xzr
L0175  bl       FP::op_Implicit
L0176  mov      x1, x0
L0177  mov      x0, x20
L0178  mov      x2, xzr
L0179  bl       FP::op_Division
L0180  ldr      x8, [x19, #0x18]
L0181  str      x0, [x19, #0x78]
L0182  cbz      x8, L0254
L0183  ldr      x8, [x8, #0x18]
L0184  cbz      x8, L0254
L0185  ldr      w9, [x8, #0x18]
L0186  cmp      w9, #0xc
L0187  b.ls     L0255
L0188  add      x0, x8, #0x80
L0189  mov      x1, xzr
L0190  bl       FP::AsInt
L0191  ldr      x8, [x19, #0x18]
L0192  str      w0, [x19, #0x80]
L0193  cbz      x8, L0254
L0194  ldr      x8, [x8, #0x18]
L0195  cbz      x8, L0254
L0196  ldr      w9, [x8, #0x18]
L0197  cmp      w9, #0xd
L0198  b.ls     L0255
L0199  ldr      x20, [x8, #0x88]
L0200  mov      w0, #0x2710
L0201  mov      x1, xzr
L0202  bl       FP::op_Implicit
L0203  mov      x1, x0
L0204  mov      x0, x20
L0205  mov      x2, xzr
L0206  bl       FP::op_Division
L0207  ldr      x8, [x19, #0x18]
L0208  str      x0, [x19, #0x88]
L0209  cbz      x8, L0254
L0210  ldr      x8, [x8, #0x18]
L0211  cbz      x8, L0254
L0212  ldr      w9, [x8, #0x18]
L0213  cmp      w9, #0xe
L0214  b.ls     L0255
L0215  ldr      x20, [x8, #0x90]
L0216  mov      w0, #0x2710
L0217  mov      x1, xzr
L0218  bl       FP::op_Implicit
L0219  mov      x1, x0
L0220  mov      x0, x20
L0221  mov      x2, xzr
L0222  bl       FP::op_Division
L0223  ldr      x8, [x19, #0x18]
L0224  str      x0, [x19, #0x90]
L0225  cbz      x8, L0254
L0226  ldr      x8, [x8, #0x18]
L0227  cbz      x8, L0254
L0228  ldr      w9, [x8, #0x18]
L0229  cmp      w9, #0xf
L0230  b.ls     L0255
L0231  ldr      x20, [x8, #0x98]
L0232  mov      w0, #0x2710
L0233  mov      x1, xzr
L0234  bl       FP::op_Implicit
L0235  mov      x1, x0
L0236  mov      x0, x20
L0237  mov      x2, xzr
L0238  bl       FP::op_Division
L0239  ldr      x8, [x19, #0x18]
L0240  str      x0, [x19, #0x98]
L0241  cbz      x8, L0254
L0242  ldr      x8, [x8, #0x18]
L0243  cbz      x8, L0254
L0244  ldr      w9, [x8, #0x18]
L0245  cmp      w9, #0x10
L0246  b.ls     L0255
L0247  add      x0, x8, #0xa0
L0248  mov      x1, xzr
L0249  bl       FP::AsInt
L0250  str      w0, [x19, #0xa0]
L0251  ldp      x19, x30, [sp, #0x10]
L0252  ldr      x20, [sp], #0x20
L0253  ret
L0254  bl       ext_00011
L0255  bl       ext_00012

; 98913  BuffFuncReviseTargetDotEffect::ProcessBuffDotCaster(damageInfo, impactType, buffID)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00000
L0004  ldrb     w8, [x23, #0xd59]
L0005  mov      w19, w3
L0006  mov      w20, w2
L0007  mov      x21, x1
L0008  mov      x22, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00184
L0011  ldr      x0, [x0, #0x9a0]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x23, #0xd59]
L0015  ldr      w8, [x22, #0x38]
L0016  cmp      w8, #1
L0017  b.ne     L0034
L0018  ldrb     w8, [x22, #0x50]
L0019  cbz      w8, L0038
L0020  adrp     x8, ext_00184
L0021  ldr      x8, [x8, #0x9a0]
L0022  ldr      x0, [x8]
L0023  bl       ext_00030
L0024  cbz      x0, L0046
L0025  mov      w1, w19
L0026  mov      x2, xzr
L0027  bl       BuffConfigMgr::GetBuffConfig
L0028  cbz      x0, L0038
L0029  ldr      x8, [x0, #0x10]
L0030  cbz      x8, L0038
L0031  ldrb     w8, [x8, #0x16]
L0032  cmp      w8, #3
L0033  b.ne     L0038
L0034  ldp      x19, x30, [sp, #0x20]
L0035  ldp      x21, x20, [sp, #0x10]
L0036  ldp      x23, x22, [sp], #0x30
L0037  ret
L0038  mov      x1, x21
L0039  mov      w2, w20
L0040  mov      w3, w19
L0041  ldp      x19, x30, [sp, #0x20]
L0042  ldp      x21, x20, [sp, #0x10]
L0043  mov      x0, x22
L0044  ldp      x23, x22, [sp], #0x30
L0045  b        BuffFuncReviseTargetDotEffect::ProcessReviseBuffDotEffect
L0046  bl       ext_00011

; 98914  BuffFuncReviseTargetDotEffect::ProcessBuffDotOwner(damageInfo, impactType, buffID)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00000
L0004  ldrb     w8, [x23, #0xd5a]
L0005  mov      w19, w3
L0006  mov      w20, w2
L0007  mov      x21, x1
L0008  mov      x22, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00184
L0011  ldr      x0, [x0, #0x9a0]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x23, #0xd5a]
L0015  ldr      w8, [x22, #0x38]
L0016  cmp      w8, #2
L0017  b.ne     L0034
L0018  ldrb     w8, [x22, #0x50]
L0019  cbz      w8, L0038
L0020  adrp     x8, ext_00184
L0021  ldr      x8, [x8, #0x9a0]
L0022  ldr      x0, [x8]
L0023  bl       ext_00030
L0024  cbz      x0, L0046
L0025  mov      w1, w19
L0026  mov      x2, xzr
L0027  bl       BuffConfigMgr::GetBuffConfig
L0028  cbz      x0, L0038
L0029  ldr      x8, [x0, #0x10]
L0030  cbz      x8, L0038
L0031  ldrb     w8, [x8, #0x16]
L0032  cmp      w8, #3
L0033  b.ne     L0038
L0034  ldp      x19, x30, [sp, #0x20]
L0035  ldp      x21, x20, [sp, #0x10]
L0036  ldp      x23, x22, [sp], #0x30
L0037  ret
L0038  mov      x1, x21
L0039  mov      w2, w20
L0040  mov      w3, w19
L0041  ldp      x19, x30, [sp, #0x20]
L0042  ldp      x21, x20, [sp, #0x10]
L0043  mov      x0, x22
L0044  ldp      x23, x22, [sp], #0x30
L0045  b        BuffFuncReviseTargetDotEffect::ProcessReviseBuffDotEffect
L0046  bl       ext_00011

; 98915  BuffFuncReviseTargetDotEffect::ProcessReviseBuffDotEffect(damageInfo, impactType, buffID)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0xd5b]
L0006  mov      w22, w3
L0007  mov      w21, w2
L0008  mov      x19, x1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xaa0]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x23, #0xd5b]
L0019  ldr      w8, [x20, #0x48]
L0020  cbz      w8, L0026
L0021  cmp      w8, w22
L0022  b.eq     L0026
L0023  ldr      w8, [x20, #0x4c]
L0024  cmp      w8, w22
L0025  b.ne     L0110
L0026  ldrb     w8, [x20, #0x70]
L0027  cbz      w8, L0082
L0028  ldr      w1, [x20, #0x80]
L0029  ldr      x22, [x20, #0x78]
L0030  cmp      w1, #1
L0031  b.lt     L0072
L0032  ldr      x8, [x20, #0x20]
L0033  cbz      x8, L0115
L0034  ldr      x8, [x8, #0x188]
L0035  cbz      x8, L0115
L0036  ldr      x0, [x8, #0x28]
L0037  cbz      x0, L0115
L0038  adrp     x23, ext_00001
L0039  adrp     x25, ext_00001
L0040  ldr      x23, [x23, #0x698]
L0041  ldr      x25, [x25, #0xaa0]
L0042  mov      x2, xzr
L0043  bl       ActorAttrData::GetAttr
L0044  ldr      x8, [x23]
L0045  ldr      x23, [x20, #0x88]
L0046  mov      x24, x0
L0047  ldr      w9, [x8, #0xe0]
L0048  cbnz     w9, L0051
L0049  mov      x0, x8
L0050  bl       ext_00016
L0051  mov      x0, x24
L0052  mov      x1, x23
L0053  mov      x2, xzr
L0054  bl       FP::op_Multiply
L0055  mov      x1, x0
L0056  mov      x0, x22
L0057  mov      x2, xzr
L0058  bl       FP::op_Addition
L0059  ldr      x8, [x25]
L0060  ldp      x23, x22, [x20, #0x90]
L0061  mov      x24, x0
L0062  ldr      w9, [x8, #0xe0]
L0063  cbnz     w9, L0066
L0064  mov      x0, x8
L0065  bl       ext_00016
L0066  mov      x0, x24
L0067  mov      x1, x23
L0068  mov      x2, x22
L0069  mov      x3, xzr
L0070  bl       TSMath::Clamp
L0071  mov      x22, x0
L0072  ldr      x0, [x20, #0x20]
L0073  mov      x1, x22
L0074  mov      x2, xzr
L0075  bl       BuffFuncHelper::CanTrigger
L0076  tbz      w0, #0, L0110
L0077  ldr      w8, [x20, #0xa0]
L0078  cmp      w8, #1
L0079  b.lt     L0082
L0080  cbz      x19, L0115
L0081  str      w8, [x19, #0x90]
L0082  cmp      w21, #4
L0083  b.eq     L0099
L0084  cmp      w21, #9
L0085  b.eq     L0092
L0086  cmp      w21, #6
L0087  b.ne     L0110
L0088  ldr      w8, [x20, #0x3c]
L0089  cmp      w8, #1
L0090  b.eq     L0102
L0091  b        L0110
L0092  ldr      w8, [x20, #0x3c]
L0093  cmp      w8, #3
L0094  b.ne     L0110
L0095  mov      w2, #1
L0096  mov      x0, x20
L0097  mov      x1, x19
L0098  b        L0105
L0099  ldr      w8, [x20, #0x3c]
L0100  cmp      w8, #2
L0101  b.ne     L0110
L0102  mov      x0, x20
L0103  mov      x1, x19
L0104  mov      w2, wzr
L0105  ldp      x19, x30, [sp, #0x30]
L0106  ldp      x21, x20, [sp, #0x20]
L0107  ldp      x23, x22, [sp, #0x10]
L0108  ldp      x25, x24, [sp], #0x40
L0109  b        BuffFuncReviseTargetDotEffect::ReviseDamage
L0110  ldp      x19, x30, [sp, #0x30]
L0111  ldp      x21, x20, [sp, #0x20]
L0112  ldp      x23, x22, [sp, #0x10]
L0113  ldp      x25, x24, [sp], #0x40
L0114  ret
L0115  bl       ext_00011

; 98916  BuffFuncReviseTargetDotEffect::ReviseDamage(damageInfo, isShield)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xd5c]
L0007  mov      w21, w2
L0008  mov      x19, x1
L0009  mov      x22, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xa50]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xaa0]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x20, #0xd5c]
L0022  ldr      w1, [x22, #0x54]
L0023  adrp     x25, ext_00001
L0024  ldr      x20, [x22, #0x40]
L0025  ldr      x25, [x25, #0x698]
L0026  cmp      w1, #1
L0027  b.lt     L0066
L0028  ldr      x8, [x22, #0x20]
L0029  cbz      x8, L0104
L0030  ldr      x8, [x8, #0x188]
L0031  cbz      x8, L0104
L0032  ldr      x0, [x8, #0x28]
L0033  cbz      x0, L0104
L0034  adrp     x26, ext_00001
L0035  ldr      x26, [x26, #0xaa0]
L0036  mov      x2, xzr
L0037  bl       ActorAttrData::GetAttr
L0038  ldr      x8, [x25]
L0039  ldr      x23, [x22, #0x58]
L0040  mov      x24, x0
L0041  ldr      w9, [x8, #0xe0]
L0042  cbnz     w9, L0045
L0043  mov      x0, x8
L0044  bl       ext_00016
L0045  mov      x0, x24
L0046  mov      x1, x23
L0047  mov      x2, xzr
L0048  bl       FP::op_Multiply
L0049  mov      x1, x0
L0050  mov      x0, x20
L0051  mov      x2, xzr
L0052  bl       FP::op_Addition
L0053  ldr      x8, [x26]
L0054  ldp      x23, x20, [x22, #0x60]
L0055  mov      x22, x0
L0056  ldr      w9, [x8, #0xe0]
L0057  cbnz     w9, L0060
L0058  mov      x0, x8
L0059  bl       ext_00016
L0060  mov      x0, x22
L0061  mov      x1, x23
L0062  mov      x2, x20
L0063  mov      x3, xzr
L0064  bl       TSMath::Clamp
L0065  mov      x20, x0
L0066  cbz      x19, L0104
L0067  adrp     x24, ext_00001
L0068  ldr      x24, [x24, #0xa50]
L0069  tbz      w21, #0, L0072
L0070  ldr      x21, [x19, #0x68]!
L0071  b        L0073
L0072  ldr      x21, [x19, #0x10]!
L0073  mov      x23, x19
L0074  ldr      x22, [x23, #8]!
L0075  ldr      x0, [x25]
L0076  ldr      w8, [x0, #0xe0]
L0077  cbnz     w8, L0080
L0078  bl       ext_00016
L0079  ldr      x0, [x25]
L0080  ldr      x8, [x0, #0xb8]
L0081  mov      x1, x20
L0082  mov      x2, xzr
L0083  ldr      x0, [x8, #0x18]
L0084  bl       FP::op_Addition
L0085  ldr      x8, [x24]
L0086  mov      x20, x0
L0087  ldr      w9, [x8, #0xe0]
L0088  cbnz     w9, L0091
L0089  mov      x0, x8
L0090  bl       ext_00016
L0091  mov      x0, x21
L0092  mov      x1, x22
L0093  mov      x2, x20
L0094  mov      x3, xzr
L0095  bl       Int128::op_Multiply
L0096  str      x0, [x19]
L0097  str      x1, [x23]
L0098  ldp      x19, x30, [sp, #0x40]
L0099  ldp      x21, x20, [sp, #0x30]
L0100  ldp      x23, x22, [sp, #0x20]
L0101  ldp      x25, x24, [sp, #0x10]
L0102  ldr      x26, [sp], #0x50
L0103  ret
L0104  bl       ext_00011

; 98917  BuffFuncReviseTargetDotEffect::.ctor()
L0000  mov      x1, xzr
L0001  b        BuffBaseFunc::.ctor
