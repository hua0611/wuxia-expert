; 98996  SomeDamageBecomeDot::OnCreate()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd93]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xd93]
L0011  ldr      x8, [x19, #0x18]
L0012  cbz      x8, L0097
L0013  ldr      x20, [x8, #0x18]
L0014  cbz      x20, L0097
L0015  adrp     x21, ext_00001
L0016  ldr      x21, [x21, #0x698]
L0017  ldr      x0, [x21]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0021
L0020  bl       ext_00016
L0021  ldr      w8, [x20, #0x18]
L0022  cbz      w8, L0098
L0023  add      x0, x20, #0x20
L0024  mov      x1, xzr
L0025  bl       FP::AsInt
L0026  ldr      x8, [x19, #0x18]
L0027  str      w0, [x19, #0x38]
L0028  cbz      x8, L0097
L0029  ldr      x8, [x8, #0x18]
L0030  cbz      x8, L0097
L0031  ldr      w9, [x8, #0x18]
L0032  cmp      w9, #1
L0033  b.ls     L0098
L0034  ldr      x20, [x8, #0x28]
L0035  mov      w0, #0x2710
L0036  mov      x1, xzr
L0037  bl       FP::op_Implicit
L0038  mov      x1, x0
L0039  mov      x0, x20
L0040  mov      x2, xzr
L0041  bl       FP::op_Division
L0042  ldr      x8, [x19, #0x18]
L0043  str      x0, [x19, #0x40]
L0044  cbz      x8, L0097
L0045  ldr      x8, [x8, #0x18]
L0046  cbz      x8, L0097
L0047  ldr      w9, [x8, #0x18]
L0048  cmp      w9, #2
L0049  b.ls     L0098
L0050  add      x0, x8, #0x30
L0051  mov      x1, xzr
L0052  bl       FP::AsInt
L0053  ldr      x8, [x19, #0x18]
L0054  str      w0, [x19, #0x48]
L0055  cbz      x8, L0097
L0056  ldr      x9, [x8, #0x18]
L0057  cbz      x9, L0097
L0058  ldr      w10, [x9, #0x18]
L0059  cmp      w10, #3
L0060  b.ls     L0098
L0061  ldr      x9, [x9, #0x38]
L0062  str      x9, [x19, #0x50]
L0063  ldr      x9, [x8, #0x18]
L0064  cbz      x9, L0097
L0065  ldr      w10, [x9, #0x18]
L0066  cmp      w10, #4
L0067  b.ls     L0098
L0068  ldr      x9, [x9, #0x40]
L0069  str      x9, [x19, #0x58]
L0070  ldr      x8, [x8, #0x18]
L0071  cbz      x8, L0097
L0072  ldr      w9, [x8, #0x18]
L0073  cmp      w9, #5
L0074  b.ls     L0098
L0075  ldr      x9, [x21]
L0076  ldr      x0, [x8, #0x48]
L0077  mov      x2, xzr
L0078  ldr      x9, [x9, #0xb8]
L0079  ldr      x1, [x9, #0x30]
L0080  bl       FP::op_GreaterThan
L0081  ldr      x8, [x19, #0x18]
L0082  and      w9, w0, #1
L0083  strb     w9, [x19, #0x60]
L0084  cbz      x8, L0097
L0085  ldr      x8, [x8, #0x18]
L0086  cbz      x8, L0097
L0087  ldr      w9, [x8, #0x18]
L0088  cmp      w9, #6
L0089  b.ls     L0098
L0090  add      x0, x8, #0x50
L0091  mov      x1, xzr
L0092  bl       FP::AsInt
L0093  str      w0, [x19, #0x64]
L0094  ldp      x19, x30, [sp, #0x10]
L0095  ldp      x21, x20, [sp], #0x20
L0096  ret
L0097  bl       ext_00011
L0098  bl       ext_00012

; 98997  SomeDamageBecomeDot::ProcessBeDamage(target, damageInfo)
L0000  sub      sp, sp, #0x60
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x21, ext_00000
L0007  ldrb     w8, [x21, #0xd94]
L0008  mov      x20, x2
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0034
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0xb28]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0x100]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x698]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xa50]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00241
L0024  ldr      x0, [x0, #0x108]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00241
L0027  ldr      x0, [x0, #0x110]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00241
L0030  ldr      x0, [x0, #0x118]
L0031  bl       ext_00002
L0032  mov      w8, #1
L0033  strb     w8, [x21, #0xd94]
L0034  str      xzr, [sp, #8]
L0035  ldr      w8, [x19, #0x38]
L0036  cmp      w8, #3
L0037  b.eq     L0044
L0038  cmp      w8, #2
L0039  b.ne     L0048
L0040  cbz      x20, L0194
L0041  ldrb     w8, [x20, #0x20]
L0042  cbnz     w8, L0049
L0043  b        L0187
L0044  cbz      x20, L0194
L0045  ldrb     w8, [x20, #0x21]
L0046  cbnz     w8, L0049
L0047  b        L0187
L0048  cbz      x20, L0194
L0049  adrp     x25, ext_00001
L0050  ldr      x25, [x25, #0xa50]
L0051  ldp      x23, x21, [x20, #0x10]
L0052  ldr      x22, [x19, #0x40]
L0053  ldr      x0, [x25]
L0054  ldr      w8, [x0, #0xe0]
L0055  cbnz     w8, L0057
L0056  bl       ext_00016
L0057  mov      x0, x23
L0058  mov      x1, x21
L0059  mov      x2, x22
L0060  mov      x3, xzr
L0061  bl       Int128::op_Multiply
L0062  mov      x21, x0
L0063  mov      x22, x1
L0064  mov      w0, wzr
L0065  mov      x1, xzr
L0066  bl       Int128::op_Implicit
L0067  mov      x2, x0
L0068  mov      x3, x1
L0069  mov      x0, x21
L0070  mov      x1, x22
L0071  mov      x4, xzr
L0072  bl       Int128::op_LessThanOrEqual
L0073  tbnz     w0, #0, L0187
L0074  ldr      x0, [x25]
L0075  adrp     x27, ext_00241
L0076  adrp     x26, ext_00001
L0077  ldp      x24, x23, [x20, #0x10]
L0078  ldr      w8, [x0, #0xe0]
L0079  ldr      x27, [x27, #0x100]
L0080  ldr      x26, [x26, #0x698]
L0081  cbnz     w8, L0083
L0082  bl       ext_00016
L0083  mov      x0, x24
L0084  mov      x1, x23
L0085  mov      x2, x21
L0086  mov      x3, x22
L0087  mov      x4, xzr
L0088  bl       Int128::op_Subtraction
L0089  stp      x0, x1, [x20, #0x10]
L0090  ldr      x0, [x27]
L0091  bl       ext_00004
L0092  mov      x1, xzr
L0093  mov      x20, x0
L0094  bl       ext_00015
L0095  ldr      x0, [x26]
L0096  ldp      x24, x23, [x19, #0x50]
L0097  ldr      w8, [x0, #0xe0]
L0098  cbnz     w8, L0100
L0099  bl       ext_00016
L0100  mov      x0, x24
L0101  mov      x1, x23
L0102  mov      x2, xzr
L0103  bl       FP::op_Division
L0104  str      x0, [sp, #8]
L0105  add      x0, sp, #8
L0106  mov      x1, xzr
L0107  bl       FP::AsInt
L0108  cbz      x20, L0194
L0109  str      w0, [x20, #0x10]
L0110  ldrb     w8, [x19, #0x60]
L0111  mov      w23, w0
L0112  cbz      w8, L0115
L0113  add      w23, w23, #1
L0114  str      w23, [x20, #0x10]
L0115  cmp      w23, #1
L0116  b.lt     L0187
L0117  ldr      x0, [x25]
L0118  ldr      w8, [x0, #0xe0]
L0119  cbnz     w8, L0121
L0120  bl       ext_00016
L0121  mov      x0, x21
L0122  mov      x1, x22
L0123  mov      w2, w23
L0124  mov      x3, xzr
L0125  bl       Int128::op_Division
L0126  stp      x0, x1, [x20, #0x18]
L0127  ldr      x0, [x19, #0x70]
L0128  cbz      x0, L0194
L0129  adrp     x9, ext_00241
L0130  ldr      x9, [x9, #0x108]
L0131  ldr      w10, [x0, #0x1c]
L0132  ldr      x8, [x0, #0x10]
L0133  ldr      x9, [x9]
L0134  add      w10, w10, #1
L0135  str      w10, [x0, #0x1c]
L0136  cbz      x8, L0194
L0137  ldrsw    x10, [x0, #0x18]
L0138  ldr      w11, [x8, #0x18]
L0139  cmp      w10, w11
L0140  b.hs     L0146
L0141  add      w9, w10, #1
L0142  add      x8, x8, x10, lsl #3
L0143  str      w9, [x0, #0x18]
L0144  str      x20, [x8, #0x20]
L0145  b        L0151
L0146  ldr      x8, [x9, #0x20]
L0147  mov      x1, x20
L0148  ldr      x8, [x8, #0xc0]
L0149  ldr      x2, [x8, #0x70]
L0150  bl       ext_00075
L0151  mov      x20, x19
L0152  ldr      x0, [x20, #0x68]!
L0153  mov      x1, xzr
L0154  bl       FTimer::IsNull
L0155  tbz      w0, #0, L0187
L0156  mov      x0, x19
L0157  mov      x1, xzr
L0158  bl       BuffBaseFunc::get_Context
L0159  cbz      x0, L0194
L0160  adrp     x8, ext_00023
L0161  ldr      x8, [x8, #0xb28]
L0162  ldr      x22, [x0, #0x58]
L0163  adrp     x23, ext_00241
L0164  ldr      x21, [x19, #0x58]
L0165  ldr      x0, [x8]
L0166  ldr      x23, [x23, #0x110]
L0167  bl       ext_00004
L0168  ldr      x2, [x23]
L0169  mov      x1, x19
L0170  mov      x3, xzr
L0171  mov      x23, x0
L0172  bl       ext_00024
L0173  cbz      x22, L0194
L0174  adrp     x8, ext_00241
L0175  ldr      x8, [x8, #0x118]
L0176  mov      x0, x22
L0177  mov      x1, x20
L0178  mov      x3, x21
L0179  ldr      x2, [x8]
L0180  mov      x4, x23
L0181  mov      x5, xzr
L0182  bl       FTimerMgr::CreateLoopTimer
L0183  ldrb     w8, [x19, #0x60]
L0184  cbz      w8, L0187
L0185  mov      x0, x19
L0186  bl       SomeDamageBecomeDot::TriggerDot
L0187  ldp      x19, x30, [sp, #0x50]
L0188  ldp      x21, x20, [sp, #0x40]
L0189  ldp      x23, x22, [sp, #0x30]
L0190  ldp      x25, x24, [sp, #0x20]
L0191  ldp      x27, x26, [sp, #0x10]
L0192  add      sp, sp, #0x60
L0193  ret
L0194  bl       ext_00011

; 98998  SomeDamageBecomeDot::TriggerDot()
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x20, ext_00000
L0007  adrp     x26, ext_00001
L0008  ldrb     w8, [x20, #0xd95]
L0009  ldr      x26, [x26, #0xa50]
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0029
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xde0]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xa50]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00241
L0019  ldr      x0, [x0, #0x120]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00241
L0022  ldr      x0, [x0, #0x128]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00241
L0025  ldr      x0, [x0, #0x130]
L0026  bl       ext_00002
L0027  mov      w8, #1
L0028  strb     w8, [x20, #0xd95]
L0029  ldr      x0, [x26]
L0030  ldr      w8, [x0, #0xe0]
L0031  cbnz     w8, L0033
L0032  bl       ext_00016
L0033  mov      w0, wzr
L0034  mov      x1, xzr
L0035  bl       Int128::op_Implicit
L0036  mov      x20, x0
L0037  ldr      x0, [x19, #0x70]
L0038  cbz      x0, L0154
L0039  ldr      w8, [x0, #0x18]
L0040  mov      x21, x1
L0041  subs     w22, w8, #1
L0042  b.mi     L0080
L0043  adrp     x27, ext_00241
L0044  adrp     x28, ext_00241
L0045  ldr      x27, [x27, #0x130]
L0046  ldr      x28, [x28, #0x120]
L0047  ldr      x2, [x27]
L0048  mov      w1, w22
L0049  bl       ext_00039
L0050  cbz      x0, L0154
L0051  mov      x23, x0
L0052  ldr      x0, [x26]
L0053  ldp      x25, x24, [x23, #0x18]
L0054  ldr      w8, [x0, #0xe0]
L0055  cbnz     w8, L0057
L0056  bl       ext_00016
L0057  mov      x0, x20
L0058  mov      x1, x21
L0059  mov      x2, x25
L0060  mov      x3, x24
L0061  mov      x4, xzr
L0062  bl       Int128::op_Addition
L0063  ldr      w8, [x23, #0x10]
L0064  mov      x20, x0
L0065  mov      x21, x1
L0066  sub      w8, w8, #1
L0067  cmp      w8, #0
L0068  str      w8, [x23, #0x10]
L0069  b.gt     L0075
L0070  ldr      x0, [x19, #0x70]
L0071  cbz      x0, L0154
L0072  ldr      x2, [x28]
L0073  mov      w1, w22
L0074  bl       ext_00086
L0075  subs     w22, w22, #1
L0076  b.mi     L0080
L0077  ldr      x0, [x19, #0x70]
L0078  cbnz     x0, L0047
L0079  b        L0154
L0080  ldr      x0, [x26]
L0081  ldr      w8, [x0, #0xe0]
L0082  cbnz     w8, L0084
L0083  bl       ext_00016
L0084  mov      w0, wzr
L0085  mov      x1, xzr
L0086  bl       Int128::op_Implicit
L0087  mov      x2, x0
L0088  mov      x3, x1
L0089  mov      x0, x20
L0090  mov      x1, x21
L0091  mov      x4, xzr
L0092  bl       Int128::op_LessThanOrEqual
L0093  tbz      w0, #0, L0101
L0094  ldp      x19, x30, [sp, #0x50]
L0095  ldp      x21, x20, [sp, #0x40]
L0096  ldp      x23, x22, [sp, #0x30]
L0097  ldp      x25, x24, [sp, #0x20]
L0098  ldp      x27, x26, [sp, #0x10]
L0099  ldr      x28, [sp], #0x60
L0100  ret
L0101  mov      x0, x19
L0102  mov      x1, xzr
L0103  bl       BuffBaseFunc::get_Context
L0104  cbz      x0, L0154
L0105  ldr      x8, [x0, #0x60]
L0106  cbz      x8, L0154
L0107  ldr      x22, [x8, #0x18]
L0108  cbz      x22, L0154
L0109  mov      x0, x22
L0110  mov      x1, xzr
L0111  bl       DamageInfo::ResetAll
L0112  mov      w8, #4
L0113  stp      x20, x21, [x22, #0x10]
L0114  str      w8, [x22, #0x8c]
L0115  ldr      w8, [x19, #0x64]
L0116  str      w8, [x22, #0x90]
L0117  ldr      x8, [x19, #0x10]
L0118  cbz      x8, L0120
L0119  ldr      w8, [x8, #0x14]
L0120  str      w8, [x22, #0xa4]
L0121  ldr      x20, [x19, #0x20]
L0122  cbz      x20, L0154
L0123  ldr      x21, [x20, #0x200]
L0124  mov      x0, x19
L0125  mov      x1, xzr
L0126  bl       BuffBaseFunc::get_Context
L0127  cbz      x0, L0154
L0128  ldr      x8, [x0, #0x60]
L0129  cbz      x8, L0154
L0130  ldr      x23, [x8, #0x20]
L0131  mov      x0, x19
L0132  mov      x1, xzr
L0133  bl       BuffBaseFunc::get_Context
L0134  cbz      x0, L0154
L0135  ldr      x8, [x0, #0x60]
L0136  cbz      x8, L0154
L0137  cbz      x21, L0154
L0138  adrp     x9, ext_00001
L0139  ldr      x9, [x9, #0xde0]
L0140  ldr      x5, [x8, #0x28]
L0141  mov      x0, x21
L0142  mov      x2, x20
L0143  ldr      x6, [x9]
L0144  mov      x3, x22
L0145  mov      x4, x23
L0146  ldp      x19, x30, [sp, #0x50]
L0147  ldp      x21, x20, [sp, #0x40]
L0148  ldp      x23, x22, [sp, #0x30]
L0149  ldp      x25, x24, [sp, #0x20]
L0150  ldp      x27, x26, [sp, #0x10]
L0151  mov      w1, #0x12
L0152  ldr      x28, [sp], #0x60
L0153  b        ext_00100
L0154  bl       ext_00011

; 98999  SomeDamageBecomeDot::OnDestroy()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd96]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00241
L0007  ldr      x0, [x0, #0x138]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xd96]
L0011  mov      x0, x19
L0012  mov      x1, xzr
L0013  bl       BuffBaseFunc::OnDestroy
L0014  mov      x0, x19
L0015  mov      x1, xzr
L0016  bl       BuffBaseFunc::get_Context
L0017  cbz      x0, L0039
L0018  ldr      x0, [x0, #0x58]
L0019  cbz      x0, L0039
L0020  add      x1, x19, #0x68
L0021  mov      x2, xzr
L0022  bl       FTimerMgr::DestroyTimer
L0023  ldr      x8, [x19, #0x70]
L0024  cbz      x8, L0039
L0025  ldp      w2, w9, [x8, #0x18]
L0026  add      w9, w9, #1
L0027  cmp      w2, #1
L0028  stp      wzr, w9, [x8, #0x18]
L0029  b.lt     L0036
L0030  ldr      x0, [x8, #0x10]
L0031  ldp      x19, x30, [sp, #0x10]
L0032  mov      w1, wzr
L0033  mov      x3, xzr
L0034  ldr      x20, [sp], #0x20
L0035  b        ext_00059
L0036  ldp      x19, x30, [sp, #0x10]
L0037  ldr      x20, [sp], #0x20
L0038  ret
L0039  bl       ext_00011

; 99000  SomeDamageBecomeDot::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00241
L0005  adrp     x20, ext_00241
L0006  ldrb     w8, [x21, #0xd97]
L0007  ldr      x22, [x22, #0x140]
L0008  ldr      x20, [x20, #0x148]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x148]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0x140]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xd97]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x1, [x20]
L0022  mov      x20, x0
L0023  bl       ext_00055
L0024  str      x20, [x19, #0x70]
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  mov      x1, xzr
L0029  ldr      x22, [sp], #0x30
L0030  b        BuffBaseFunc::.ctor
