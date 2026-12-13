; 98988  ShareSpecialEffectByTarget::OnCreate()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd8e]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xd8e]
L0011  ldr      x8, [x19, #0x18]
L0012  cbz      x8, L0125
L0013  ldr      x21, [x8, #0x18]
L0014  cbz      x21, L0125
L0015  adrp     x20, ext_00001
L0016  ldr      x20, [x20, #0x698]
L0017  ldr      x0, [x20]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0021
L0020  bl       ext_00016
L0021  ldr      w8, [x21, #0x18]
L0022  cbz      w8, L0126
L0023  add      x0, x21, #0x20
L0024  mov      x1, xzr
L0025  bl       FP::AsInt
L0026  ldr      x8, [x19, #0x18]
L0027  str      w0, [x19, #0x38]
L0028  cbz      x8, L0125
L0029  ldr      x8, [x8, #0x18]
L0030  cbz      x8, L0125
L0031  ldr      w9, [x8, #0x18]
L0032  cmp      w9, #1
L0033  b.ls     L0126
L0034  add      x0, x8, #0x28
L0035  mov      x1, xzr
L0036  bl       FP::AsInt
L0037  ldr      x8, [x19, #0x18]
L0038  str      w0, [x19, #0x3c]
L0039  cbz      x8, L0125
L0040  ldr      x9, [x8, #0x18]
L0041  cbz      x9, L0125
L0042  ldr      w10, [x9, #0x18]
L0043  cmp      w10, #2
L0044  b.ls     L0126
L0045  ldr      x9, [x9, #0x30]
L0046  str      x9, [x19, #0x40]
L0047  ldr      x9, [x8, #0x18]
L0048  cbz      x9, L0125
L0049  ldr      w10, [x9, #0x18]
L0050  cmp      w10, #3
L0051  b.ls     L0126
L0052  ldr      x9, [x9, #0x38]
L0053  str      x9, [x19, #0x48]
L0054  ldr      x9, [x8, #0x18]
L0055  cbz      x9, L0125
L0056  ldr      w10, [x9, #0x18]
L0057  cmp      w10, #4
L0058  b.ls     L0126
L0059  ldr      x9, [x9, #0x40]
L0060  str      x9, [x19, #0x50]
L0061  ldr      x8, [x8, #0x18]
L0062  cbz      x8, L0125
L0063  ldr      w9, [x8, #0x18]
L0064  cmp      w9, #5
L0065  b.ls     L0126
L0066  add      x0, x8, #0x48
L0067  mov      x1, xzr
L0068  bl       FP::AsInt
L0069  ldr      x8, [x19, #0x18]
L0070  str      w0, [x19, #0x58]
L0071  cbz      x8, L0125
L0072  ldr      x8, [x8, #0x18]
L0073  cbz      x8, L0125
L0074  ldr      w9, [x8, #0x18]
L0075  cmp      w9, #6
L0076  b.ls     L0126
L0077  add      x0, x8, #0x50
L0078  mov      x1, xzr
L0079  bl       FP::AsInt
L0080  mov      x1, xzr
L0081  bl       FP::op_Implicit
L0082  ldr      x8, [x19, #0x18]
L0083  str      x0, [x19, #0x60]
L0084  cbz      x8, L0125
L0085  ldr      x8, [x8, #0x18]
L0086  cbz      x8, L0125
L0087  ldr      w9, [x8, #0x18]
L0088  cmp      w9, #7
L0089  b.ls     L0126
L0090  add      x0, x8, #0x58
L0091  mov      x1, xzr
L0092  bl       FP::AsInt
L0093  mov      x1, xzr
L0094  bl       FP::op_Implicit
L0095  ldr      x8, [x19, #0x18]
L0096  str      x0, [x19, #0x68]
L0097  cbz      x8, L0125
L0098  ldr      x9, [x8, #0x18]
L0099  cbz      x9, L0125
L0100  ldr      w10, [x9, #0x18]
L0101  cmp      w10, #8
L0102  b.ls     L0126
L0103  ldr      x9, [x9, #0x60]
L0104  str      x9, [x19, #0x78]
L0105  ldr      x8, [x8, #0x18]
L0106  cbz      x8, L0125
L0107  ldr      w9, [x8, #0x18]
L0108  cmp      w9, #9
L0109  b.ls     L0126
L0110  ldr      x9, [x20]
L0111  ldr      x0, [x8, #0x68]
L0112  mov      x2, xzr
L0113  ldr      x9, [x9, #0xb8]
L0114  ldr      x1, [x9, #0x30]
L0115  bl       FP::op_GreaterThan
L0116  ldr      x8, [x19, #0x20]
L0117  and      w9, w0, #1
L0118  strb     w9, [x19, #0x80]
L0119  cbz      x8, L0125
L0120  mov      w9, #1
L0121  strb     w9, [x8, #0x130]
L0122  ldp      x19, x30, [sp, #0x10]
L0123  ldp      x21, x20, [sp], #0x20
L0124  ret
L0125  bl       ext_00011
L0126  bl       ext_00012

; 98989  ShareSpecialEffectByTarget::ShowLinkEffect(targetEntity)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  adrp     x24, ext_00001
L0006  ldrb     w8, [x21, #0xd8f]
L0007  ldr      x24, [x24, #0x698]
L0008  mov      x20, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0037
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0xb28]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0x80]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x698]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xf00]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0xf18]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00001
L0027  ldr      x0, [x0, #0xea8]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00241
L0030  ldr      x0, [x0, #0xf0]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00241
L0033  ldr      x0, [x0, #0x98]
L0034  bl       ext_00002
L0035  mov      w8, #1
L0036  strb     w8, [x21, #0xd8f]
L0037  ldr      x0, [x24]
L0038  ldr      x21, [x19, #0x70]
L0039  ldr      w8, [x0, #0xe0]
L0040  cbnz     w8, L0043
L0041  bl       ext_00016
L0042  ldr      x0, [x24]
L0043  ldr      x8, [x0, #0xb8]
L0044  mov      x0, x21
L0045  mov      x2, xzr
L0046  ldr      x1, [x8, #0x30]
L0047  bl       FP::op_Equality
L0048  tbnz     w0, #0, L0069
L0049  mov      x0, x19
L0050  mov      x1, xzr
L0051  bl       BuffBaseFunc::get_Context
L0052  cbz      x0, L0179
L0053  ldr      x8, [x24]
L0054  ldr      x21, [x0, #0x20]
L0055  ldp      x22, x23, [x19, #0x68]
L0056  ldr      w9, [x8, #0xe0]
L0057  cbnz     w9, L0060
L0058  mov      x0, x8
L0059  bl       ext_00016
L0060  mov      x0, x23
L0061  mov      x1, x22
L0062  mov      x2, xzr
L0063  bl       FP::op_Addition
L0064  mov      x1, x0
L0065  mov      x0, x21
L0066  mov      x2, xzr
L0067  bl       FP::op_GreaterThanOrEqual
L0068  tbz      w0, #0, L0174
L0069  ldr      x0, [x24]
L0070  ldr      x21, [x19, #0x60]
L0071  ldr      w8, [x0, #0xe0]
L0072  cbnz     w8, L0075
L0073  bl       ext_00016
L0074  ldr      x0, [x24]
L0075  ldr      x8, [x0, #0xb8]
L0076  mov      x0, x21
L0077  mov      x2, xzr
L0078  ldr      x1, [x8, #0x58]
L0079  bl       FP::op_GreaterThanOrEqual
L0080  tbz      w0, #0, L0174
L0081  adrp     x21, ext_00241
L0082  adrp     x22, ext_00001
L0083  adrp     x23, ext_00001
L0084  ldr      x21, [x21, #0x80]
L0085  ldr      x22, [x22, #0xea8]
L0086  ldr      x23, [x23, #0xf18]
L0087  mov      x0, x19
L0088  bl       ShareSpecialEffectByTarget::DestroyEffect
L0089  ldr      x0, [x21]
L0090  bl       ext_00004
L0091  mov      x1, xzr
L0092  mov      x21, x0
L0093  bl       ext_00015
L0094  ldr      x0, [x22]
L0095  bl       ext_00004
L0096  ldr      x2, [x23]
L0097  mov      w1, #1
L0098  mov      x22, x0
L0099  bl       ext_00073
L0100  cbz      x22, L0179
L0101  adrp     x9, ext_00001
L0102  ldr      x9, [x9, #0xf00]
L0103  ldr      w10, [x22, #0x1c]
L0104  ldr      x8, [x22, #0x10]
L0105  ldr      x9, [x9]
L0106  add      w10, w10, #1
L0107  str      w10, [x22, #0x1c]
L0108  cbz      x8, L0179
L0109  ldrsw    x10, [x22, #0x18]
L0110  ldr      w11, [x8, #0x18]
L0111  cmp      w10, w11
L0112  b.hs     L0119
L0113  add      w9, w10, #1
L0114  add      x8, x8, x10, lsl #3
L0115  str      w9, [x22, #0x18]
L0116  str      x20, [x8, #0x20]
L0117  cbnz     x21, L0126
L0118  b        L0179
L0119  ldr      x8, [x9, #0x20]
L0120  mov      x0, x22
L0121  mov      x1, x20
L0122  ldr      x8, [x8, #0xc0]
L0123  ldr      x2, [x8, #0x70]
L0124  bl       ext_00075
L0125  cbz      x21, L0179
L0126  str      x22, [x21, #0x10]
L0127  ldr      w8, [x19, #0x58]
L0128  str      w8, [x21, #0x18]
L0129  ldr      x0, [x19, #0x20]
L0130  cbz      x0, L0179
L0131  mov      w1, #0x74
L0132  mov      w3, #1
L0133  mov      x2, x21
L0134  mov      w4, wzr
L0135  mov      x5, xzr
L0136  bl       Entity::SendVisualEvent
L0137  mov      x0, x19
L0138  mov      x1, xzr
L0139  bl       BuffBaseFunc::get_Context
L0140  cbz      x0, L0179
L0141  ldr      x0, [x0, #0x58]
L0142  cbz      x0, L0179
L0143  add      x20, x19, #0x88
L0144  mov      x1, x20
L0145  mov      x2, xzr
L0146  bl       FTimerMgr::DestroyTimer
L0147  mov      x0, x19
L0148  mov      x1, xzr
L0149  bl       BuffBaseFunc::get_Context
L0150  cbz      x0, L0179
L0151  adrp     x8, ext_00023
L0152  ldr      x8, [x8, #0xb28]
L0153  ldr      x22, [x0, #0x58]
L0154  adrp     x23, ext_00241
L0155  ldr      x21, [x19, #0x60]
L0156  ldr      x0, [x8]
L0157  ldr      x23, [x23, #0xf0]
L0158  bl       ext_00004
L0159  ldr      x2, [x23]
L0160  mov      x1, x19
L0161  mov      x3, xzr
L0162  mov      x23, x0
L0163  bl       ext_00024
L0164  cbz      x22, L0179
L0165  adrp     x8, ext_00241
L0166  ldr      x8, [x8, #0x98]
L0167  mov      x0, x22
L0168  mov      x2, x21
L0169  mov      x3, x23
L0170  ldr      x1, [x8]
L0171  mov      x4, xzr
L0172  bl       FTimerMgr::CreateOnceTimer
L0173  str      x0, [x20]
L0174  ldp      x19, x30, [sp, #0x30]
L0175  ldp      x21, x20, [sp, #0x20]
L0176  ldp      x23, x22, [sp, #0x10]
L0177  ldr      x24, [sp], #0x40
L0178  ret
L0179  bl       ext_00011

; 98990  ShareSpecialEffectByTarget::DestroyEffect()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x20]
L0002  cbz      x0, L0010
L0003  mov      w1, #0x75
L0004  mov      w3, #1
L0005  mov      x2, xzr
L0006  mov      w4, wzr
L0007  mov      x5, xzr
L0008  ldr      x30, [sp], #0x10
L0009  b        Entity::SendVisualEvent
L0010  bl       ext_00011

; 98991  ShareSpecialEffectByTarget::ProcessShareSpecialEffect(damageInfo, triggerActor, damageActor)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x23, ext_00000
L0007  ldrb     w8, [x23, #0xd90]
L0008  mov      x22, x3
L0009  mov      x19, x2
L0010  mov      x21, x1
L0011  mov      x20, x0
L0012  tbnz     w8, #0, L0024
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xde0]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x698]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xa50]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x23, #0xd90]
L0024  mov      x0, x20
L0025  mov      x1, x19
L0026  bl       ShareSpecialEffectByTarget::CheckCanShareSpecialEffect
L0027  tbz      w0, #0, L0256
L0028  ldr      w8, [x20, #0x38]
L0029  adrp     x28, ext_00001
L0030  adrp     x29, ext_00001
L0031  ldr      x28, [x28, #0xa50]
L0032  ldr      x29, [x29, #0xde0]
L0033  cmp      w8, #3
L0034  b.eq     L0152
L0035  cmp      w8, #2
L0036  b.eq     L0086
L0037  cmp      w8, #1
L0038  b.ne     L0256
L0039  cbz      x21, L0395
L0040  ldr      x0, [x28]
L0041  ldp      x24, x23, [x21, #0x10]
L0042  ldr      w8, [x0, #0xe0]
L0043  cbnz     w8, L0045
L0044  bl       ext_00016
L0045  mov      w0, wzr
L0046  mov      x1, xzr
L0047  bl       Int128::op_Implicit
L0048  mov      x2, x0
L0049  mov      x3, x1
L0050  mov      x0, x24
L0051  mov      x1, x23
L0052  mov      x4, xzr
L0053  bl       Int128::op_GreaterThan
L0054  tbz      w0, #0, L0256
L0055  cbz      x19, L0395
L0056  ldr      x0, [x19, #0x188]
L0057  cbz      x0, L0395
L0058  mov      x1, xzr
L0059  bl       ActorData::get_RealHp
L0060  ldr      x8, [x19, #0x188]
L0061  cbz      x8, L0395
L0062  mov      x23, x0
L0063  ldr      x0, [x28]
L0064  ldp      x26, x25, [x8, #0x88]
L0065  mov      x24, x1
L0066  ldr      w9, [x0, #0xe0]
L0067  cbnz     w9, L0069
L0068  bl       ext_00016
L0069  mov      x0, x23
L0070  mov      x1, x24
L0071  mov      x2, x26
L0072  mov      x3, x25
L0073  mov      x4, xzr
L0074  bl       Int128::op_Addition
L0075  mov      x23, x0
L0076  ldp      x0, x8, [x21, #0x10]
L0077  mov      x24, x1
L0078  mov      x2, x23
L0079  mov      x3, x24
L0080  mov      x1, x8
L0081  mov      x4, xzr
L0082  bl       Int128::op_GreaterThan
L0083  tbz      w0, #0, L0233
L0084  stp      x23, x24, [x21, #0x10]
L0085  b        L0234
L0086  cbz      x21, L0395
L0087  ldr      x0, [x28]
L0088  ldp      x23, x22, [x21, #0x10]
L0089  ldr      w8, [x0, #0xe0]
L0090  cbnz     w8, L0092
L0091  bl       ext_00016
L0092  mov      w0, wzr
L0093  mov      x1, xzr
L0094  bl       Int128::op_Implicit
L0095  mov      x2, x0
L0096  mov      x3, x1
L0097  mov      x0, x23
L0098  mov      x1, x22
L0099  mov      x4, xzr
L0100  bl       Int128::op_LessThan
L0101  tbz      w0, #0, L0256
L0102  ldr      x0, [x28]
L0103  ldp      x24, x22, [x21, #0x10]
L0104  ldr      x23, [x20, #0x40]
L0105  ldr      w8, [x0, #0xe0]
L0106  cbnz     w8, L0108
L0107  bl       ext_00016
L0108  mov      x0, x24
L0109  mov      x1, x22
L0110  mov      x2, x23
L0111  mov      x3, xzr
L0112  bl       Int128::op_Multiply
L0113  mov      x22, x0
L0114  mov      x23, x1
L0115  mov      w0, wzr
L0116  mov      x1, xzr
L0117  bl       Int128::op_Implicit
L0118  mov      x2, x0
L0119  mov      x3, x1
L0120  mov      x0, x22
L0121  mov      x1, x23
L0122  mov      x4, xzr
L0123  bl       Int128::op_GreaterThanOrEqual
L0124  tbnz     w0, #0, L0256
L0125  ldrb     w8, [x20, #0x80]
L0126  cbnz     w8, L0139
L0127  ldr      x0, [x28]
L0128  ldp      x25, x24, [x21, #0x10]
L0129  ldr      w8, [x0, #0xe0]
L0130  cbnz     w8, L0132
L0131  bl       ext_00016
L0132  mov      x0, x25
L0133  mov      x1, x24
L0134  mov      x2, x22
L0135  mov      x3, x23
L0136  mov      x4, xzr
L0137  bl       Int128::op_Subtraction
L0138  stp      x0, x1, [x21, #0x10]
L0139  mov      x0, x20
L0140  mov      x1, xzr
L0141  bl       BuffBaseFunc::get_Context
L0142  cbz      x0, L0395
L0143  ldr      x8, [x0, #0x60]
L0144  cbz      x8, L0395
L0145  ldr      x24, [x8, #0x18]
L0146  cbz      x24, L0395
L0147  mov      x0, x24
L0148  mov      x1, xzr
L0149  bl       DamageInfo::ResetAll
L0150  stp      x22, x23, [x24, #0x10]
L0151  b        L0217
L0152  cbz      x21, L0395
L0153  ldr      x0, [x28]
L0154  ldp      x23, x22, [x21, #0x68]
L0155  ldr      w8, [x0, #0xe0]
L0156  cbnz     w8, L0158
L0157  bl       ext_00016
L0158  mov      w0, wzr
L0159  mov      x1, xzr
L0160  bl       Int128::op_Implicit
L0161  mov      x2, x0
L0162  mov      x3, x1
L0163  mov      x0, x23
L0164  mov      x1, x22
L0165  mov      x4, xzr
L0166  bl       Int128::op_LessThan
L0167  tbz      w0, #0, L0256
L0168  ldr      x0, [x28]
L0169  ldp      x24, x22, [x21, #0x68]
L0170  ldr      x23, [x20, #0x40]
L0171  ldr      w8, [x0, #0xe0]
L0172  cbnz     w8, L0174
L0173  bl       ext_00016
L0174  mov      x0, x24
L0175  mov      x1, x22
L0176  mov      x2, x23
L0177  mov      x3, xzr
L0178  bl       Int128::op_Multiply
L0179  mov      x22, x0
L0180  mov      x23, x1
L0181  mov      w0, wzr
L0182  mov      x1, xzr
L0183  bl       Int128::op_Implicit
L0184  mov      x2, x0
L0185  mov      x3, x1
L0186  mov      x0, x22
L0187  mov      x1, x23
L0188  mov      x4, xzr
L0189  bl       Int128::op_GreaterThanOrEqual
L0190  tbnz     w0, #0, L0256
L0191  ldrb     w8, [x20, #0x80]
L0192  cbnz     w8, L0205
L0193  ldr      x0, [x28]
L0194  ldp      x25, x24, [x21, #0x68]
L0195  ldr      w8, [x0, #0xe0]
L0196  cbnz     w8, L0198
L0197  bl       ext_00016
L0198  mov      x0, x25
L0199  mov      x1, x24
L0200  mov      x2, x22
L0201  mov      x3, x23
L0202  mov      x4, xzr
L0203  bl       Int128::op_Subtraction
L0204  stp      x0, x1, [x21, #0x68]
L0205  mov      x0, x20
L0206  mov      x1, xzr
L0207  bl       BuffBaseFunc::get_Context
L0208  cbz      x0, L0395
L0209  ldr      x8, [x0, #0x60]
L0210  cbz      x8, L0395
L0211  ldr      x24, [x8, #0x18]
L0212  cbz      x24, L0395
L0213  mov      x0, x24
L0214  mov      x1, xzr
L0215  bl       DamageInfo::ResetAll
L0216  stp      x22, x23, [x24, #0x68]
L0217  ldur     x8, [x21, #0x8c]
L0218  stur     x8, [x24, #0x8c]
L0219  ldr      x8, [x20, #0x10]
L0220  cbz      x8, L0222
L0221  ldr      w8, [x8, #0x14]
L0222  str      w8, [x24, #0xa4]
L0223  ldr      x8, [x20, #0x20]
L0224  cbz      x8, L0395
L0225  ldr      x0, [x8, #0x200]
L0226  cbz      x0, L0395
L0227  ldp      x4, x5, [x20, #0x90]
L0228  ldr      x6, [x29]
L0229  mov      w1, #0x12
L0230  mov      x2, x19
L0231  mov      x3, x24
L0232  b        L0385
L0233  ldp      x23, x24, [x21, #0x10]
L0234  ldr      x0, [x28]
L0235  ldr      x25, [x20, #0x40]
L0236  ldr      w8, [x0, #0xe0]
L0237  cbnz     w8, L0239
L0238  bl       ext_00016
L0239  mov      x0, x23
L0240  mov      x1, x24
L0241  mov      x2, x25
L0242  mov      x3, xzr
L0243  bl       Int128::op_Multiply
L0244  mov      x23, x0
L0245  mov      x24, x1
L0246  mov      w0, wzr
L0247  mov      x1, xzr
L0248  bl       Int128::op_Implicit
L0249  mov      x2, x0
L0250  mov      x3, x1
L0251  mov      x0, x23
L0252  mov      x1, x24
L0253  mov      x4, xzr
L0254  bl       Int128::op_LessThanOrEqual
L0255  tbz      w0, #0, L0263
L0256  ldp      x29, x30, [sp, #0x50]
L0257  ldp      x20, x19, [sp, #0x40]
L0258  ldp      x22, x21, [sp, #0x30]
L0259  ldp      x24, x23, [sp, #0x20]
L0260  ldp      x26, x25, [sp, #0x10]
L0261  ldp      x28, x27, [sp], #0x60
L0262  ret
L0263  ldr      x0, [x28]
L0264  adrp     x27, ext_00001
L0265  ldp      x26, x25, [x21, #0x10]
L0266  ldr      w8, [x0, #0xe0]
L0267  ldr      x27, [x27, #0x698]
L0268  cbnz     w8, L0270
L0269  bl       ext_00016
L0270  mov      x0, x26
L0271  mov      x1, x25
L0272  mov      x2, x23
L0273  mov      x3, x24
L0274  mov      x4, xzr
L0275  bl       Int128::op_Subtraction
L0276  stp      x0, x1, [x21, #0x10]
L0277  ldr      x0, [x27]
L0278  ldr      x25, [x20, #0x78]
L0279  ldr      w8, [x0, #0xe0]
L0280  cbnz     w8, L0283
L0281  bl       ext_00016
L0282  ldr      x0, [x27]
L0283  ldr      x8, [x0, #0xb8]
L0284  mov      x0, x25
L0285  mov      x2, xzr
L0286  ldr      x1, [x8, #0x30]
L0287  bl       FP::op_GreaterThan
L0288  tbz      w0, #0, L0356
L0289  ldr      x8, [x20, #0x20]
L0290  cbz      x8, L0395
L0291  ldr      x0, [x8, #0x188]
L0292  cbz      x0, L0395
L0293  mov      x1, xzr
L0294  bl       ActorData::get_SingleHpRealMaxHp
L0295  mov      x25, x0
L0296  ldr      x0, [x28]
L0297  ldr      x26, [x20, #0x78]
L0298  mov      x27, x1
L0299  ldr      w8, [x0, #0xe0]
L0300  cbnz     w8, L0302
L0301  bl       ext_00016
L0302  mov      x0, x25
L0303  mov      x1, x27
L0304  mov      x2, x26
L0305  mov      x3, xzr
L0306  bl       Int128::op_Multiply
L0307  ldr      x8, [x20, #0x20]
L0308  cbz      x8, L0395
L0309  mov      x25, x0
L0310  ldr      x0, [x8, #0x188]
L0311  cbz      x0, L0395
L0312  mov      x26, x1
L0313  mov      x1, xzr
L0314  bl       ActorData::get_RealHp
L0315  mov      x2, x25
L0316  mov      x3, x26
L0317  mov      x4, xzr
L0318  bl       Int128::op_GreaterThanOrEqual
L0319  tbz      w0, #0, L0356
L0320  ldr      x8, [x20, #0x20]
L0321  cbz      x8, L0395
L0322  ldr      x0, [x8, #0x188]
L0323  cbz      x0, L0395
L0324  mov      x1, xzr
L0325  bl       ActorData::get_RealHp
L0326  mov      x27, x0
L0327  ldr      x0, [x28]
L0328  mov      x28, x1
L0329  ldr      w8, [x0, #0xe0]
L0330  cbnz     w8, L0332
L0331  bl       ext_00016
L0332  mov      x0, x27
L0333  mov      x1, x28
L0334  mov      x2, x25
L0335  mov      x3, x26
L0336  mov      x4, xzr
L0337  bl       Int128::op_Subtraction
L0338  ldr      x8, [x20, #0x20]
L0339  cbz      x8, L0395
L0340  ldr      x8, [x8, #0x188]
L0341  cbz      x8, L0395
L0342  ldp      x2, x3, [x8, #0x88]
L0343  mov      x4, xzr
L0344  bl       Int128::op_Addition
L0345  mov      x25, x0
L0346  mov      x26, x1
L0347  mov      x0, x23
L0348  mov      x1, x24
L0349  mov      x2, x25
L0350  mov      x3, x26
L0351  mov      x4, xzr
L0352  bl       Int128::op_GreaterThan
L0353  tst      w0, #1
L0354  csel     x24, x26, x24, ne
L0355  csel     x23, x25, x23, ne
L0356  mov      x0, x20
L0357  mov      x1, xzr
L0358  bl       BuffBaseFunc::get_Context
L0359  cbz      x0, L0395
L0360  ldr      x8, [x0, #0x60]
L0361  cbz      x8, L0395
L0362  ldr      x25, [x8, #0x18]
L0363  cbz      x25, L0395
L0364  mov      x0, x25
L0365  mov      x1, xzr
L0366  bl       DamageInfo::ResetAll
L0367  mov      w8, #4
L0368  stp      x23, x24, [x25, #0x10]
L0369  str      w8, [x25, #0x8c]
L0370  ldr      w8, [x21, #0x90]
L0371  str      w8, [x25, #0x90]
L0372  ldr      x8, [x20, #0x10]
L0373  cbz      x8, L0375
L0374  ldr      w8, [x8, #0x14]
L0375  str      w8, [x25, #0xa4]
L0376  ldr      x8, [x20, #0x20]
L0377  cbz      x8, L0395
L0378  ldr      x0, [x8, #0x200]
L0379  cbz      x0, L0395
L0380  ldp      x4, x5, [x20, #0x90]
L0381  ldr      x6, [x29]
L0382  mov      w1, #0x12
L0383  mov      x2, x22
L0384  mov      x3, x25
L0385  bl       ext_00100
L0386  mov      x0, x20
L0387  mov      x1, x19
L0388  ldp      x29, x30, [sp, #0x50]
L0389  ldp      x20, x19, [sp, #0x40]
L0390  ldp      x22, x21, [sp, #0x30]
L0391  ldp      x24, x23, [sp, #0x20]
L0392  ldp      x26, x25, [sp, #0x10]
L0393  ldp      x28, x27, [sp], #0x60
L0394  b        ShareSpecialEffectByTarget::ShowLinkEffect
L0395  bl       ext_00011

; 98992  ShareSpecialEffectByTarget::CheckCanShareSpecialEffect(triggerActor)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xd91]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xe70]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xd91]
L0016  cbz      x19, L0119
L0017  mov      x0, x19
L0018  mov      x1, xzr
L0019  bl       ActorEntity::get_ActorID
L0020  ldr      x8, [x20, #0x20]
L0021  cbz      x8, L0119
L0022  mov      w21, w0
L0023  mov      x0, x8
L0024  mov      x1, xzr
L0025  bl       ActorEntity::get_ActorID
L0026  cmp      w21, w0
L0027  b.eq     L0114
L0028  ldr      x8, [x20, #0x20]
L0029  cbz      x8, L0119
L0030  ldrb     w9, [x8, #0x89]
L0031  cbz      w9, L0114
L0032  ldr      x8, [x8, #0x188]
L0033  cbz      x8, L0119
L0034  adrp     x9, ext_00001
L0035  ldr      x9, [x9, #0x698]
L0036  ldr      x21, [x8, #0x50]
L0037  ldr      x22, [x20, #0x50]
L0038  ldr      x0, [x9]
L0039  ldr      w8, [x0, #0xe0]
L0040  cbnz     w8, L0042
L0041  bl       ext_00016
L0042  mov      x0, x21
L0043  mov      x1, x22
L0044  mov      x2, xzr
L0045  bl       FP::op_LessThanOrEqual
L0046  tbnz     w0, #0, L0114
L0047  mov      x0, x20
L0048  mov      x1, xzr
L0049  bl       BuffBaseFunc::get_Context
L0050  cbz      x0, L0119
L0051  ldr      x0, [x0, #0x60]
L0052  cbz      x0, L0119
L0053  ldr      x1, [x20, #0x48]
L0054  mov      x2, xzr
L0055  bl       SkillDamageHelper::TestRate
L0056  tbz      w0, #0, L0114
L0057  ldr      w8, [x20, #0x3c]
L0058  sub      w8, w8, #1
L0059  cmp      w8, #7
L0060  b.hi     L0114
L0061  adrp     x9, ext_00114
L0062  add      x9, x9, #0xcf0
L0063  adr      x10, L0067
L0064  ldrb     w11, [x9, x8]
L0065  add      x10, x10, x11, lsl #2
L0066  br       x10
L0067  adrp     x8, ext_00191
L0068  ldr      x8, [x8, #0xe70]
L0069  ldr      x0, [x8]
L0070  bl       ext_00030
L0071  ldr      x8, [x19]
L0072  mov      x21, x0
L0073  mov      x0, x19
L0074  ldp      x9, x1, [x8, #0x1a8]
L0075  blr      x9
L0076  cbz      x21, L0119
L0077  mov      w1, w0
L0078  mov      x0, x21
L0079  mov      x2, xzr
L0080  bl       HeroConfigMgr::GetHeroConfig
L0081  cbz      x0, L0115
L0082  ldr      w8, [x0, #0x20]
L0083  ldr      w9, [x20, #0x3c]
L0084  cmp      w8, w9
L0085  b.eq     L0112
L0086  b        L0114
L0087  mov      x0, x19
L0088  mov      x1, xzr
L0089  bl       ActorEntity::get_IsInBattleHero
L0090  tbnz     w0, #0, L0112
L0091  b        L0114
L0092  mov      x0, x19
L0093  mov      x1, xzr
L0094  bl       ActorEntity::get_IsInBattleHero
L0095  tbnz     w0, #0, L0112
L0096  mov      x0, x19
L0097  mov      x1, xzr
L0098  bl       ActorEntity::get_IsWarPartner
L0099  tbnz     w0, #0, L0112
L0100  b        L0114
L0101  mov      x0, x19
L0102  mov      x1, xzr
L0103  bl       ActorEntity::get_IsInBattleHero
L0104  tbz      w0, #0, L0114
L0105  ldr      x8, [x20, #0x10]
L0106  cbz      x8, L0119
L0107  ldr      x0, [x19, #0xa0]
L0108  cbz      x0, L0119
L0109  ldr      w1, [x8, #0x14]
L0110  bl       BuffManger::CheckHasBuffID
L0111  tbz      w0, #0, L0114
L0112  mov      w0, #1
L0113  b        L0115
L0114  mov      w0, wzr
L0115  ldp      x19, x30, [sp, #0x20]
L0116  ldp      x21, x20, [sp, #0x10]
L0117  ldr      x22, [sp], #0x30
L0118  ret
L0119  bl       ext_00011

; 98993  ShareSpecialEffectByTarget::OnDestroy()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x1, xzr
L0002  mov      x19, x0
L0003  bl       BuffBaseFunc::OnDestroy
L0004  mov      x0, x19
L0005  mov      x1, xzr
L0006  bl       BuffBaseFunc::get_Context
L0007  cbz      x0, L0019
L0008  ldr      x0, [x0, #0x58]
L0009  cbz      x0, L0019
L0010  add      x1, x19, #0x88
L0011  mov      x2, xzr
L0012  bl       FTimerMgr::DestroyTimer
L0013  ldr      x8, [x19, #0x20]
L0014  cbz      x8, L0019
L0015  strb     wzr, [x8, #0x130]
L0016  mov      x0, x19
L0017  ldp      x19, x30, [sp], #0x10
L0018  b        ShareSpecialEffectByTarget::DestroyEffect
L0019  bl       ext_00011

; 98994  ShareSpecialEffectByTarget::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x20, ext_00001
L0005  ldrb     w8, [x21, #0xd92]
L0006  ldr      x20, [x20, #0x698]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x7b0]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00184
L0016  ldr      x0, [x0, #0x988]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x21, #0xd92]
L0020  ldr      x0, [x20]
L0021  adrp     x22, ext_00001
L0022  adrp     x21, ext_00184
L0023  ldr      w8, [x0, #0xe0]
L0024  ldr      x22, [x22, #0x7b0]
L0025  ldr      x21, [x21, #0x988]
L0026  cbnz     w8, L0029
L0027  bl       ext_00016
L0028  ldr      x0, [x20]
L0029  ldr      x8, [x0, #0xb8]
L0030  ldr      x8, [x8, #0x30]
L0031  str      x8, [x19, #0x70]
L0032  ldr      x0, [x22]
L0033  bl       ext_00004
L0034  mov      x1, xzr
L0035  mov      x20, x0
L0036  bl       SkillImpactData::.ctor
L0037  str      x20, [x19, #0x90]
L0038  ldr      x0, [x21]
L0039  bl       ext_00004
L0040  mov      x1, xzr
L0041  mov      x20, x0
L0042  bl       SkillImpactSource::.ctor
L0043  str      x20, [x19, #0x98]
L0044  mov      x0, x19
L0045  ldp      x19, x30, [sp, #0x20]
L0046  ldp      x21, x20, [sp, #0x10]
L0047  mov      x1, xzr
L0048  ldr      x22, [sp], #0x30
L0049  b        BuffBaseFunc::.ctor
