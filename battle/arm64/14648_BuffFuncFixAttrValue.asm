; 98773  BuffFuncFixAttrValue::OnCreate()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xcf2]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0020
L0006  adrp     x0, ext_00023
L0007  ldr      x0, [x0, #0x508]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xa28]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xf30]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x698]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x20, #0xcf2]
L0020  ldr      x8, [x19, #0x18]
L0021  cbz      x8, L0175
L0022  ldr      x20, [x8, #0x18]
L0023  cbz      x20, L0175
L0024  adrp     x8, ext_00001
L0025  ldr      x8, [x8, #0x698]
L0026  ldr      x0, [x8]
L0027  ldr      w8, [x0, #0xe0]
L0028  cbnz     w8, L0030
L0029  bl       ext_00016
L0030  ldr      w8, [x20, #0x18]
L0031  cbz      w8, L0176
L0032  add      x0, x20, #0x20
L0033  mov      x1, xzr
L0034  bl       FP::AsInt
L0035  ldr      x8, [x19, #0x18]
L0036  str      w0, [x19, #0x38]
L0037  cbz      x8, L0175
L0038  ldr      x8, [x8, #0x18]
L0039  cbz      x8, L0175
L0040  ldr      w9, [x8, #0x18]
L0041  cmp      w9, #1
L0042  b.ls     L0176
L0043  ldr      x20, [x8, #0x28]
L0044  mov      w0, #0x2710
L0045  mov      x1, xzr
L0046  bl       FP::op_Implicit
L0047  mov      x1, x0
L0048  mov      x0, x20
L0049  mov      x2, xzr
L0050  bl       FP::op_Division
L0051  ldr      x8, [x19, #0x18]
L0052  str      x0, [x19, #0x40]
L0053  cbz      x8, L0175
L0054  ldr      x8, [x8, #0x18]
L0055  cbz      x8, L0175
L0056  ldr      w9, [x8, #0x18]
L0057  cmp      w9, #2
L0058  b.ls     L0176
L0059  add      x0, x8, #0x30
L0060  mov      x1, xzr
L0061  bl       FP::AsInt
L0062  ldr      x8, [x19, #0x18]
L0063  str      w0, [x19, #0x48]
L0064  cbz      x8, L0175
L0065  ldr      x8, [x8, #0x18]
L0066  cbz      x8, L0175
L0067  ldr      w9, [x8, #0x18]
L0068  cmp      w9, #3
L0069  b.ls     L0176
L0070  ldr      x20, [x8, #0x38]
L0071  mov      w0, #0x2710
L0072  mov      x1, xzr
L0073  bl       FP::op_Implicit
L0074  mov      x1, x0
L0075  mov      x0, x20
L0076  mov      x2, xzr
L0077  bl       FP::op_Division
L0078  ldr      x8, [x19, #0x18]
L0079  str      x0, [x19, #0x50]
L0080  cbz      x8, L0175
L0081  ldr      x8, [x8, #0x18]
L0082  cbz      x8, L0175
L0083  ldr      w9, [x8, #0x18]
L0084  cmp      w9, #4
L0085  b.ls     L0176
L0086  ldr      x20, [x8, #0x40]
L0087  mov      w0, #0x2710
L0088  mov      x1, xzr
L0089  bl       FP::op_Implicit
L0090  mov      x1, x0
L0091  mov      x0, x20
L0092  mov      x2, xzr
L0093  bl       FP::op_Division
L0094  ldr      x8, [x19, #0x18]
L0095  str      x0, [x19, #0x58]
L0096  cbz      x8, L0175
L0097  ldr      x8, [x8, #0x18]
L0098  cbz      x8, L0175
L0099  ldr      w9, [x8, #0x18]
L0100  cmp      w9, #5
L0101  b.ls     L0176
L0102  ldr      x20, [x8, #0x48]
L0103  mov      w0, #0x2710
L0104  mov      x1, xzr
L0105  bl       FP::op_Implicit
L0106  mov      x1, x0
L0107  mov      x0, x20
L0108  mov      x2, xzr
L0109  bl       FP::op_Division
L0110  ldr      x8, [x19, #0x18]
L0111  str      x0, [x19, #0x60]
L0112  cbz      x8, L0175
L0113  ldr      x8, [x8, #0x18]
L0114  cbz      x8, L0175
L0115  ldr      w9, [x8, #0x18]
L0116  cmp      w9, #6
L0117  b.ls     L0176
L0118  add      x0, x8, #0x50
L0119  mov      x1, xzr
L0120  bl       FP::AsInt
L0121  ldr      x8, [x19, #0x18]
L0122  str      w0, [x19, #0x68]
L0123  cbz      x8, L0175
L0124  ldr      x8, [x8, #0x18]
L0125  cbz      x8, L0175
L0126  ldr      w9, [x8, #0x18]
L0127  cmp      w9, #7
L0128  b.ls     L0176
L0129  add      x0, x8, #0x58
L0130  mov      x1, xzr
L0131  bl       FP::AsInt
L0132  ldr      x8, [x19, #0x20]
L0133  str      w0, [x19, #0x74]
L0134  cbz      x8, L0175
L0135  ldr      x0, [x8, #0xa0]
L0136  cbz      x0, L0175
L0137  ldr      w1, [x19, #0x68]
L0138  mov      x2, xzr
L0139  bl       BuffManger::GetBuffStackCount
L0140  ldr      w8, [x19, #0x38]
L0141  str      w0, [x19, #0x70]
L0142  cmp      w8, #0x12
L0143  b.ne     L0172
L0144  ldr      w8, [x19, #0x68]
L0145  cmp      w8, #1
L0146  b.lt     L0172
L0147  ldr      x8, [x19, #0x20]
L0148  cbz      x8, L0175
L0149  adrp     x9, ext_00023
L0150  ldr      x9, [x9, #0x508]
L0151  adrp     x21, ext_00184
L0152  ldr      x20, [x8, #0x200]
L0153  ldr      x0, [x9]
L0154  ldr      x21, [x21, #0xf30]
L0155  bl       ext_00004
L0156  ldr      x2, [x21]
L0157  mov      x1, x19
L0158  mov      x3, xzr
L0159  mov      x21, x0
L0160  bl       ext_00199
L0161  cbz      x20, L0175
L0162  adrp     x8, ext_00184
L0163  ldr      x8, [x8, #0xa28]
L0164  ldr      x3, [x19, #0x20]
L0165  ldp      x19, x30, [sp, #0x10]
L0166  mov      w1, #0x2c
L0167  ldr      x4, [x8]
L0168  mov      x0, x20
L0169  mov      x2, x21
L0170  ldp      x21, x20, [sp], #0x20
L0171  b        ext_00200
L0172  ldp      x19, x30, [sp, #0x10]
L0173  ldp      x21, x20, [sp], #0x20
L0174  ret
L0175  bl       ext_00011
L0176  bl       ext_00012

; 98774  BuffFuncFixAttrValue::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xcf3]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00023
L0007  ldr      x0, [x0, #0x508]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xa38]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xf30]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xcf3]
L0017  ldr      w8, [x19, #0x38]
L0018  cmp      w8, #0x12
L0019  b.ne     L0047
L0020  ldr      w8, [x19, #0x68]
L0021  cmp      w8, #1
L0022  b.lt     L0047
L0023  ldr      x8, [x19, #0x20]
L0024  cbz      x8, L0050
L0025  adrp     x9, ext_00023
L0026  ldr      x9, [x9, #0x508]
L0027  adrp     x21, ext_00184
L0028  ldr      x20, [x8, #0x200]
L0029  ldr      x0, [x9]
L0030  ldr      x21, [x21, #0xf30]
L0031  bl       ext_00004
L0032  ldr      x2, [x21]
L0033  mov      x1, x19
L0034  mov      x3, xzr
L0035  mov      x21, x0
L0036  bl       ext_00199
L0037  cbz      x20, L0050
L0038  adrp     x8, ext_00184
L0039  ldr      x8, [x8, #0xa38]
L0040  ldp      x19, x30, [sp, #0x10]
L0041  mov      w1, #0x2c
L0042  mov      x0, x20
L0043  ldr      x3, [x8]
L0044  mov      x2, x21
L0045  ldp      x21, x20, [sp], #0x20
L0046  b        ext_00201
L0047  ldp      x19, x30, [sp, #0x10]
L0048  ldp      x21, x20, [sp], #0x20
L0049  ret
L0050  bl       ext_00011

; 98775  BuffFuncFixAttrValue::GetFixValue(targetEntity)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x23, ext_00001
L0005  ldrb     w8, [x21, #0xcf4]
L0006  ldr      x23, [x23, #0x698]
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xaa0]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x21, #0xcf4]
L0018  ldr      x0, [x23]
L0019  ldr      x21, [x19, #0x40]
L0020  ldr      w8, [x0, #0xe0]
L0021  cbnz     w8, L0023
L0022  bl       ext_00016
L0023  mov      w0, #1
L0024  mov      x1, xzr
L0025  bl       FP::op_Implicit
L0026  mov      x1, x0
L0027  mov      x0, x21
L0028  mov      x2, xzr
L0029  bl       FP::op_LessThan
L0030  tbz      w0, #0, L0051
L0031  mov      x0, x19
L0032  mov      x1, xzr
L0033  bl       BuffBaseFunc::get_Context
L0034  cbz      x0, L0123
L0035  ldr      x0, [x0, #0x30]
L0036  cbz      x0, L0123
L0037  mov      x1, xzr
L0038  bl       TSRandom::Next01
L0039  ldr      x8, [x23]
L0040  ldr      x21, [x19, #0x40]
L0041  mov      x22, x0
L0042  ldr      w9, [x8, #0xe0]
L0043  cbnz     w9, L0046
L0044  mov      x0, x8
L0045  bl       ext_00016
L0046  mov      x0, x22
L0047  mov      x1, x21
L0048  mov      x2, xzr
L0049  bl       FP::op_GreaterThan
L0050  tbnz     w0, #0, L0112
L0051  mov      x0, x19
L0052  mov      x1, x20
L0053  bl       BuffFuncFixAttrValue::GetLayerCnt
L0054  cmp      w0, #0
L0055  b.le     L0112
L0056  mov      w21, w0
L0057  ldr      x0, [x23]
L0058  ldr      x20, [x19, #0x50]
L0059  ldr      w8, [x0, #0xe0]
L0060  cbnz     w8, L0063
L0061  bl       ext_00016
L0062  ldr      x0, [x23]
L0063  ldr      x8, [x0, #0xb8]
L0064  adrp     x22, ext_00001
L0065  mov      x0, x20
L0066  mov      x2, xzr
L0067  ldr      x1, [x8, #0x30]
L0068  ldr      x22, [x22, #0xaa0]
L0069  bl       FP::op_LessThan
L0070  mov      w8, w0
L0071  ldr      x0, [x23]
L0072  tst      w8, #1
L0073  mov      w8, #-1
L0074  cneg     w20, w8, eq
L0075  ldr      w9, [x0, #0xe0]
L0076  cbnz     w9, L0078
L0077  bl       ext_00016
L0078  mov      w0, w21
L0079  mov      x1, xzr
L0080  bl       FP::op_Implicit
L0081  ldr      x1, [x19, #0x50]
L0082  mov      x2, xzr
L0083  bl       FP::op_Multiply
L0084  mov      x1, xzr
L0085  bl       FP::Abs
L0086  ldr      x8, [x19, #0x58]
L0087  mov      x19, x0
L0088  mov      x1, xzr
L0089  mov      x0, x8
L0090  bl       FP::Abs
L0091  ldr      x8, [x22]
L0092  mov      x21, x0
L0093  ldr      w9, [x8, #0xe0]
L0094  cbnz     w9, L0097
L0095  mov      x0, x8
L0096  bl       ext_00016
L0097  mov      x0, x19
L0098  mov      x1, x21
L0099  mov      x2, xzr
L0100  bl       TSMath::Min
L0101  mov      x19, x0
L0102  mov      w0, w20
L0103  mov      x1, xzr
L0104  bl       FP::op_Implicit
L0105  mov      x1, x0
L0106  mov      x0, x19
L0107  ldp      x19, x30, [sp, #0x20]
L0108  ldp      x21, x20, [sp, #0x10]
L0109  mov      x2, xzr
L0110  ldp      x23, x22, [sp], #0x30
L0111  b        FP::op_Multiply
L0112  ldr      x0, [x23]
L0113  ldr      w8, [x0, #0xe0]
L0114  cbnz     w8, L0117
L0115  bl       ext_00016
L0116  ldr      x0, [x23]
L0117  ldr      x8, [x0, #0xb8]
L0118  ldp      x19, x30, [sp, #0x20]
L0119  ldp      x21, x20, [sp, #0x10]
L0120  ldr      x0, [x8, #0x30]
L0121  ldp      x23, x22, [sp], #0x30
L0122  ret
L0123  bl       ext_00011

; 98776  BuffFuncFixAttrValue::GetLayerCnt(targetEntity)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xcf5]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xa50]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xe20]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xcf5]
L0019  ldr      w8, [x20, #0x38]
L0020  sub      w8, w8, #1
L0021  cmp      w8, #0x12
L0022  b.hi     L0282
L0023  adrp     x9, ext_00114
L0024  adrp     x23, ext_00001
L0025  adrp     x21, ext_00001
L0026  add      x9, x9, #0xcc8
L0027  adrp     x22, ext_00001
L0028  ldr      x23, [x23, #0xe20]
L0029  ldr      x21, [x21, #0x698]
L0030  adr      x10, L0035
L0031  ldrb     w11, [x9, x8]
L0032  add      x10, x10, x11, lsl #2
L0033  ldr      x22, [x22, #0xa50]
L0034  br       x10
L0035  mov      x0, x19
L0036  mov      x1, xzr
L0037  mov      x2, xzr
L0038  bl       ActorEntity::op_Inequality
L0039  tbz      w0, #0, L0282
L0040  cbz      x19, L0282
L0041  ldr      x9, [x19]
L0042  ldr      x8, [x23]
L0043  ldrb     w11, [x9, #0x130]
L0044  ldrb     w10, [x8, #0x130]
L0045  cmp      w11, w10
L0046  b.lo     L0282
L0047  ldr      x9, [x9, #0xc8]
L0048  add      x9, x9, x10, lsl #3
L0049  ldur     x9, [x9, #-8]
L0050  cmp      x9, x8
L0051  csel     x0, x19, xzr, eq
L0052  b.ne     L0282
L0053  cbz      x0, L0287
L0054  ldr      x8, [x0]
L0055  ldr      x9, [x8, #0x258]
L0056  ldr      x1, [x8, #0x260]
L0057  b        L0080
L0058  mov      x0, x19
L0059  mov      x1, xzr
L0060  mov      x2, xzr
L0061  bl       ActorEntity::op_Inequality
L0062  tbz      w0, #0, L0282
L0063  cbz      x19, L0282
L0064  ldr      x9, [x19]
L0065  ldr      x8, [x23]
L0066  ldrb     w11, [x9, #0x130]
L0067  ldrb     w10, [x8, #0x130]
L0068  cmp      w11, w10
L0069  b.lo     L0282
L0070  ldr      x9, [x9, #0xc8]
L0071  add      x9, x9, x10, lsl #3
L0072  ldur     x9, [x9, #-8]
L0073  cmp      x9, x8
L0074  csel     x0, x19, xzr, eq
L0075  b.ne     L0282
L0076  cbz      x0, L0287
L0077  ldr      x8, [x0]
L0078  ldr      x9, [x8, #0x248]
L0079  ldr      x1, [x8, #0x250]
L0080  blr      x9
L0081  b        L0263
L0082  ldr      w1, [x20, #0x68]
L0083  cmp      w1, #1
L0084  b.lt     L0282
L0085  ldr      x8, [x20, #0x20]
L0086  cbz      x8, L0287
L0087  ldr      x0, [x8, #0xa0]
L0088  cbz      x0, L0287
L0089  mov      x2, xzr
L0090  bl       BuffManger::GetBuffItem
L0091  cbz      x0, L0283
L0092  ldr      w0, [x0, #0x10]
L0093  b        L0283
L0094  ldr      x8, [x20, #0x20]
L0095  cbz      x8, L0287
L0096  ldr      x8, [x8, #0x188]
L0097  cbz      x8, L0287
L0098  ldr      x0, [x21]
L0099  ldr      x19, [x8, #0x50]
L0100  ldr      x20, [x20, #0x60]
L0101  ldr      w8, [x0, #0xe0]
L0102  cbnz     w8, L0104
L0103  bl       ext_00016
L0104  mov      x0, x19
L0105  mov      x1, x20
L0106  b        L0261
L0107  mov      x0, x19
L0108  mov      x1, xzr
L0109  mov      x2, xzr
L0110  bl       ActorEntity::op_Inequality
L0111  tbz      w0, #0, L0282
L0112  ldr      x8, [x20, #0x20]
L0113  cbz      x8, L0287
L0114  cbz      x19, L0287
L0115  ldr      x9, [x19, #0x188]
L0116  cbz      x9, L0287
L0117  ldr      x0, [x8, #0xa0]
L0118  cbz      x0, L0287
L0119  ldr      x1, [x9, #0x50]
L0120  mov      x2, xzr
L0121  bl       BuffManger::GetTargetHPJudgePercent
L0122  ldr      x8, [x21]
L0123  ldr      x19, [x20, #0x60]
L0124  mov      x20, x0
L0125  ldr      w9, [x8, #0xe0]
L0126  cbnz     w9, L0129
L0127  mov      x0, x8
L0128  bl       ext_00016
L0129  mov      x0, x20
L0130  mov      x1, x19
L0131  b        L0197
L0132  ldr      x8, [x20, #0x20]
L0133  cbz      x8, L0287
L0134  ldr      x0, [x8, #0xa0]
L0135  cbnz     x0, L0208
L0136  b        L0287
L0137  ldr      x8, [x20, #0x20]
L0138  cbz      x8, L0287
L0139  ldr      x0, [x8, #0xa0]
L0140  cbnz     x0, L0160
L0141  b        L0287
L0142  ldr      x8, [x20, #0x20]
L0143  cbz      x8, L0287
L0144  ldr      x8, [x8, #0x188]
L0145  cbnz     x8, L0222
L0146  b        L0287
L0147  ldr      x8, [x20, #0x20]
L0148  cbz      x8, L0287
L0149  ldr      x8, [x8, #0x188]
L0150  cbnz     x8, L0170
L0151  b        L0287
L0152  mov      x0, x19
L0153  mov      x1, xzr
L0154  mov      x2, xzr
L0155  bl       ActorEntity::op_Inequality
L0156  tbz      w0, #0, L0282
L0157  cbz      x19, L0287
L0158  ldr      x0, [x19, #0xa0]
L0159  cbz      x0, L0287
L0160  mov      w1, #1
L0161  b        L0209
L0162  mov      x0, x19
L0163  mov      x1, xzr
L0164  mov      x2, xzr
L0165  bl       ActorEntity::op_Inequality
L0166  tbz      w0, #0, L0282
L0167  cbz      x19, L0287
L0168  ldr      x8, [x19, #0x188]
L0169  cbz      x8, L0287
L0170  ldr      x0, [x22]
L0171  ldp      x20, x19, [x8, #0x88]
L0172  ldr      w9, [x0, #0xe0]
L0173  cbnz     w9, L0175
L0174  bl       ext_00016
L0175  mov      w0, wzr
L0176  mov      x1, xzr
L0177  bl       Int128::op_Implicit
L0178  mov      x2, x0
L0179  mov      x3, x1
L0180  mov      x0, x20
L0181  mov      x1, x19
L0182  mov      x4, xzr
L0183  bl       Int128::op_LessThanOrEqual
L0184  b        L0263
L0185  ldr      x8, [x20, #0x20]
L0186  cbz      x8, L0287
L0187  ldr      x8, [x8, #0x188]
L0188  cbz      x8, L0287
L0189  ldr      x0, [x21]
L0190  ldr      x19, [x8, #0x50]
L0191  ldr      x20, [x20, #0x60]
L0192  ldr      w8, [x0, #0xe0]
L0193  cbnz     w8, L0195
L0194  bl       ext_00016
L0195  mov      x0, x19
L0196  mov      x1, x20
L0197  mov      x2, xzr
L0198  bl       FP::op_LessThan
L0199  b        L0263
L0200  mov      x0, x19
L0201  mov      x1, xzr
L0202  mov      x2, xzr
L0203  bl       ActorEntity::op_Inequality
L0204  tbz      w0, #0, L0282
L0205  cbz      x19, L0287
L0206  ldr      x0, [x19, #0xa0]
L0207  cbz      x0, L0287
L0208  mov      w1, wzr
L0209  ldp      x19, x30, [sp, #0x20]
L0210  ldp      x21, x20, [sp, #0x10]
L0211  mov      x2, xzr
L0212  ldp      x23, x22, [sp], #0x30
L0213  b        BuffManger::GetBuffCnt
L0214  mov      x0, x19
L0215  mov      x1, xzr
L0216  mov      x2, xzr
L0217  bl       ActorEntity::op_Inequality
L0218  tbz      w0, #0, L0282
L0219  cbz      x19, L0287
L0220  ldr      x8, [x19, #0x188]
L0221  cbz      x8, L0287
L0222  ldr      x0, [x22]
L0223  ldp      x20, x19, [x8, #0x88]
L0224  ldr      w9, [x0, #0xe0]
L0225  cbnz     w9, L0227
L0226  bl       ext_00016
L0227  mov      w0, wzr
L0228  mov      x1, xzr
L0229  bl       Int128::op_Implicit
L0230  mov      x2, x0
L0231  mov      x3, x1
L0232  mov      x0, x20
L0233  mov      x1, x19
L0234  mov      x4, xzr
L0235  bl       Int128::op_GreaterThan
L0236  b        L0263
L0237  mov      x0, x19
L0238  mov      x1, xzr
L0239  mov      x2, xzr
L0240  bl       ActorEntity::op_Inequality
L0241  tbz      w0, #0, L0282
L0242  ldr      x8, [x20, #0x20]
L0243  cbz      x8, L0287
L0244  cbz      x19, L0287
L0245  ldr      x9, [x19, #0x188]
L0246  cbz      x9, L0287
L0247  ldr      x0, [x8, #0xa0]
L0248  cbz      x0, L0287
L0249  ldr      x1, [x9, #0x50]
L0250  mov      x2, xzr
L0251  bl       BuffManger::GetTargetHPJudgePercent
L0252  ldr      x8, [x21]
L0253  ldr      x19, [x20, #0x60]
L0254  mov      x20, x0
L0255  ldr      w9, [x8, #0xe0]
L0256  cbnz     w9, L0259
L0257  mov      x0, x8
L0258  bl       ext_00016
L0259  mov      x0, x20
L0260  mov      x1, x19
L0261  mov      x2, xzr
L0262  bl       FP::op_GreaterThan
L0263  and      w0, w0, #1
L0264  b        L0283
L0265  ldr      w0, [x20, #0x6c]
L0266  b        L0283
L0267  mov      x0, x19
L0268  mov      x1, xzr
L0269  mov      x2, xzr
L0270  bl       ActorEntity::op_Inequality
L0271  tbz      w0, #0, L0282
L0272  ldr      w1, [x20, #0x74]
L0273  sub      w8, w1, #1
L0274  cmp      w8, #0x20
L0275  b.hi     L0282
L0276  cbz      x19, L0287
L0277  ldr      x0, [x19, #0xa0]
L0278  cbz      x0, L0287
L0279  mov      x2, xzr
L0280  bl       BuffManger::IsBuffStateSet
L0281  b        L0263
L0282  mov      w0, wzr
L0283  ldp      x19, x30, [sp, #0x20]
L0284  ldp      x21, x20, [sp, #0x10]
L0285  ldp      x23, x22, [sp], #0x30
L0286  ret
L0287  bl       ext_00011

; 98777  BuffFuncFixAttrValue::ChangeBuffStackNum(buffId)
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      w8, [x0, #0x68]
L0002  cmp      w8, w1
L0003  b.ne     L0023
L0004  ldr      x8, [x0, #0x20]
L0005  mov      x19, x0
L0006  cbz      x8, L0025
L0007  ldr      x0, [x8, #0xa0]
L0008  cbz      x0, L0025
L0009  mov      x2, xzr
L0010  bl       BuffManger::GetBuffItem
L0011  cbz      x0, L0014
L0012  ldr      w8, [x0, #0x10]
L0013  b        L0015
L0014  mov      w8, wzr
L0015  ldr      w9, [x19, #0x70]
L0016  str      w8, [x19, #0x70]
L0017  sub      w9, w8, w9
L0018  cmp      w9, #1
L0019  b.lt     L0023
L0020  ldr      w8, [x19, #0x6c]
L0021  add      w8, w8, w9
L0022  str      w8, [x19, #0x6c]
L0023  ldp      x19, x30, [sp], #0x10
L0024  ret
L0025  bl       ext_00011

; 98778  BuffFuncFixAttrValue::ProcessDamage(target, damageInfo)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0xcf6]
L0006  mov      x19, x2
L0007  mov      x20, x1
L0008  mov      x21, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xa50]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x22, #0xcf6]
L0018  ldr      w8, [x21, #0x48]
L0019  cmp      w8, #1
L0020  b.ne     L0053
L0021  mov      x0, x21
L0022  mov      x1, x20
L0023  bl       BuffFuncFixAttrValue::GetFixValue
L0024  cbz      x19, L0058
L0025  adrp     x24, ext_00001
L0026  ldr      x24, [x24, #0x698]
L0027  mov      x22, x0
L0028  adrp     x23, ext_00001
L0029  ldp      x21, x20, [x19, #0x10]
L0030  ldr      x0, [x24]
L0031  ldr      w8, [x0, #0xe0]
L0032  ldr      x23, [x23, #0xa50]
L0033  cbnz     w8, L0036
L0034  bl       ext_00016
L0035  ldr      x0, [x24]
L0036  ldr      x8, [x0, #0xb8]
L0037  mov      x1, x22
L0038  mov      x2, xzr
L0039  ldr      x0, [x8, #0x18]
L0040  bl       FP::op_Addition
L0041  ldr      x8, [x23]
L0042  mov      x22, x0
L0043  ldr      w9, [x8, #0xe0]
L0044  cbnz     w9, L0047
L0045  mov      x0, x8
L0046  bl       ext_00016
L0047  mov      x0, x21
L0048  mov      x1, x20
L0049  mov      x2, x22
L0050  mov      x3, xzr
L0051  bl       Int128::op_Multiply
L0052  stp      x0, x1, [x19, #0x10]
L0053  ldp      x19, x30, [sp, #0x30]
L0054  ldp      x21, x20, [sp, #0x20]
L0055  ldp      x23, x22, [sp, #0x10]
L0056  ldr      x24, [sp], #0x40
L0057  ret
L0058  bl       ext_00011

; 98779  BuffFuncFixAttrValue::ProcessBeDamage(caster, damageInfo)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0xcf7]
L0006  mov      x19, x2
L0007  mov      x20, x1
L0008  mov      x21, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xa50]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x22, #0xcf7]
L0018  ldr      w8, [x21, #0x48]
L0019  cmp      w8, #8
L0020  b.ne     L0053
L0021  mov      x0, x21
L0022  mov      x1, x20
L0023  bl       BuffFuncFixAttrValue::GetFixValue
L0024  cbz      x19, L0058
L0025  adrp     x24, ext_00001
L0026  ldr      x24, [x24, #0x698]
L0027  mov      x22, x0
L0028  adrp     x23, ext_00001
L0029  ldp      x21, x20, [x19, #0x10]
L0030  ldr      x0, [x24]
L0031  ldr      w8, [x0, #0xe0]
L0032  ldr      x23, [x23, #0xa50]
L0033  cbnz     w8, L0036
L0034  bl       ext_00016
L0035  ldr      x0, [x24]
L0036  ldr      x8, [x0, #0xb8]
L0037  mov      x1, x22
L0038  mov      x2, xzr
L0039  ldr      x0, [x8, #0x18]
L0040  bl       FP::op_Addition
L0041  ldr      x8, [x23]
L0042  mov      x22, x0
L0043  ldr      w9, [x8, #0xe0]
L0044  cbnz     w9, L0047
L0045  mov      x0, x8
L0046  bl       ext_00016
L0047  mov      x0, x21
L0048  mov      x1, x20
L0049  mov      x2, x22
L0050  mov      x3, xzr
L0051  bl       Int128::op_Multiply
L0052  stp      x0, x1, [x19, #0x10]
L0053  ldp      x19, x30, [sp, #0x30]
L0054  ldp      x21, x20, [sp, #0x20]
L0055  ldp      x23, x22, [sp, #0x10]
L0056  ldr      x24, [sp], #0x40
L0057  ret
L0058  bl       ext_00011

; 98780  BuffFuncFixAttrValue::ProcessCritRatio(target, ratio)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xcf8]
L0005  mov      x19, x2
L0006  mov      x20, x1
L0007  mov      x22, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0xcf8]
L0014  ldr      w8, [x22, #0x48]
L0015  cmp      w8, #2
L0016  b.ne     L0034
L0017  adrp     x23, ext_00001
L0018  ldr      x21, [x19]
L0019  ldr      x23, [x23, #0x698]
L0020  mov      x0, x22
L0021  mov      x1, x20
L0022  bl       BuffFuncFixAttrValue::GetFixValue
L0023  ldr      x8, [x23]
L0024  mov      x20, x0
L0025  ldr      w9, [x8, #0xe0]
L0026  cbnz     w9, L0029
L0027  mov      x0, x8
L0028  bl       ext_00016
L0029  mov      x0, x21
L0030  mov      x1, x20
L0031  mov      x2, xzr
L0032  bl       FP::op_Addition
L0033  str      x0, [x19]
L0034  ldp      x19, x30, [sp, #0x20]
L0035  ldp      x21, x20, [sp, #0x10]
L0036  ldp      x23, x22, [sp], #0x30
L0037  ret

; 98781  BuffFuncFixAttrValue::ProcessCritDamage(target, ratio)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xcf9]
L0005  mov      x19, x2
L0006  mov      x20, x1
L0007  mov      x22, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0xcf9]
L0014  ldr      w8, [x22, #0x48]
L0015  cmp      w8, #9
L0016  b.ne     L0034
L0017  adrp     x23, ext_00001
L0018  ldr      x21, [x19]
L0019  ldr      x23, [x23, #0x698]
L0020  mov      x0, x22
L0021  mov      x1, x20
L0022  bl       BuffFuncFixAttrValue::GetFixValue
L0023  ldr      x8, [x23]
L0024  mov      x20, x0
L0025  ldr      w9, [x8, #0xe0]
L0026  cbnz     w9, L0029
L0027  mov      x0, x8
L0028  bl       ext_00016
L0029  mov      x0, x21
L0030  mov      x1, x20
L0031  mov      x2, xzr
L0032  bl       FP::op_Addition
L0033  str      x0, [x19]
L0034  ldp      x19, x30, [sp, #0x20]
L0035  ldp      x21, x20, [sp, #0x10]
L0036  ldp      x23, x22, [sp], #0x30
L0037  ret

; 98782  BuffFuncFixAttrValue::ProcessDamageAdditiveRate(target, ratio)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xcfa]
L0005  mov      x19, x2
L0006  mov      x20, x1
L0007  mov      x22, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0xcfa]
L0014  ldr      w8, [x22, #0x48]
L0015  cmp      w8, #6
L0016  b.ne     L0034
L0017  adrp     x23, ext_00001
L0018  ldr      x21, [x19]
L0019  ldr      x23, [x23, #0x698]
L0020  mov      x0, x22
L0021  mov      x1, x20
L0022  bl       BuffFuncFixAttrValue::GetFixValue
L0023  ldr      x8, [x23]
L0024  mov      x20, x0
L0025  ldr      w9, [x8, #0xe0]
L0026  cbnz     w9, L0029
L0027  mov      x0, x8
L0028  bl       ext_00016
L0029  mov      x0, x21
L0030  mov      x1, x20
L0031  mov      x2, xzr
L0032  bl       FP::op_Addition
L0033  str      x0, [x19]
L0034  ldp      x19, x30, [sp, #0x20]
L0035  ldp      x21, x20, [sp, #0x10]
L0036  ldp      x23, x22, [sp], #0x30
L0037  ret

; 98783  BuffFuncFixAttrValue::ProcessProfoundMeaningRatio(target, ratio)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xcfb]
L0005  mov      x19, x2
L0006  mov      x20, x1
L0007  mov      x22, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0xcfb]
L0014  ldr      w8, [x22, #0x48]
L0015  cmp      w8, #3
L0016  b.ne     L0034
L0017  adrp     x23, ext_00001
L0018  ldr      x21, [x19]
L0019  ldr      x23, [x23, #0x698]
L0020  mov      x0, x22
L0021  mov      x1, x20
L0022  bl       BuffFuncFixAttrValue::GetFixValue
L0023  ldr      x8, [x23]
L0024  mov      x20, x0
L0025  ldr      w9, [x8, #0xe0]
L0026  cbnz     w9, L0029
L0027  mov      x0, x8
L0028  bl       ext_00016
L0029  mov      x0, x21
L0030  mov      x1, x20
L0031  mov      x2, xzr
L0032  bl       FP::op_Addition
L0033  str      x0, [x19]
L0034  ldp      x19, x30, [sp, #0x20]
L0035  ldp      x21, x20, [sp, #0x10]
L0036  ldp      x23, x22, [sp], #0x30
L0037  ret

; 98784  BuffFuncFixAttrValue::ProcessDamageReduceRatio(target, ratio)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xcfc]
L0005  mov      x19, x2
L0006  mov      x20, x1
L0007  mov      x22, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0xcfc]
L0014  ldr      w8, [x22, #0x48]
L0015  cmp      w8, #4
L0016  b.ne     L0034
L0017  adrp     x23, ext_00001
L0018  ldr      x21, [x19]
L0019  ldr      x23, [x23, #0x698]
L0020  mov      x0, x22
L0021  mov      x1, x20
L0022  bl       BuffFuncFixAttrValue::GetFixValue
L0023  ldr      x8, [x23]
L0024  mov      x20, x0
L0025  ldr      w9, [x8, #0xe0]
L0026  cbnz     w9, L0029
L0027  mov      x0, x8
L0028  bl       ext_00016
L0029  mov      x0, x21
L0030  mov      x1, x20
L0031  mov      x2, xzr
L0032  bl       FP::op_Addition
L0033  str      x0, [x19]
L0034  ldp      x19, x30, [sp, #0x20]
L0035  ldp      x21, x20, [sp, #0x10]
L0036  ldp      x23, x22, [sp], #0x30
L0037  ret

; 98785  BuffFuncFixAttrValue::ProcessCollateralDamage(target, ratio)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xcfd]
L0005  mov      x19, x2
L0006  mov      x20, x1
L0007  mov      x22, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0xcfd]
L0014  ldr      w8, [x22, #0x48]
L0015  cmp      w8, #5
L0016  b.ne     L0034
L0017  adrp     x23, ext_00001
L0018  ldr      x21, [x19]
L0019  ldr      x23, [x23, #0x698]
L0020  mov      x0, x22
L0021  mov      x1, x20
L0022  bl       BuffFuncFixAttrValue::GetFixValue
L0023  ldr      x8, [x23]
L0024  mov      x20, x0
L0025  ldr      w9, [x8, #0xe0]
L0026  cbnz     w9, L0029
L0027  mov      x0, x8
L0028  bl       ext_00016
L0029  mov      x0, x21
L0030  mov      x1, x20
L0031  mov      x2, xzr
L0032  bl       FP::op_Addition
L0033  str      x0, [x19]
L0034  ldp      x19, x30, [sp, #0x20]
L0035  ldp      x21, x20, [sp, #0x10]
L0036  ldp      x23, x22, [sp], #0x30
L0037  ret

; 98786  BuffFuncFixAttrValue::ProcessPrecisionDamage(target, damageInfo)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0xcfe]
L0006  mov      x19, x2
L0007  mov      x20, x1
L0008  mov      x21, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xa50]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x22, #0xcfe]
L0018  ldr      w8, [x21, #0x48]
L0019  cmp      w8, #7
L0020  b.ne     L0056
L0021  cbz      x19, L0061
L0022  ldrb     w8, [x19, #0x21]
L0023  cbz      w8, L0056
L0024  adrp     x24, ext_00001
L0025  adrp     x23, ext_00001
L0026  ldr      x24, [x24, #0x698]
L0027  ldr      x23, [x23, #0xa50]
L0028  mov      x0, x21
L0029  mov      x1, x20
L0030  bl       BuffFuncFixAttrValue::GetFixValue
L0031  ldr      x8, [x24]
L0032  ldp      x21, x20, [x19, #0x10]
L0033  mov      x22, x0
L0034  ldr      w9, [x8, #0xe0]
L0035  cbnz     w9, L0039
L0036  mov      x0, x8
L0037  bl       ext_00016
L0038  ldr      x8, [x24]
L0039  ldr      x8, [x8, #0xb8]
L0040  mov      x1, x22
L0041  mov      x2, xzr
L0042  ldr      x0, [x8, #0x18]
L0043  bl       FP::op_Addition
L0044  ldr      x8, [x23]
L0045  mov      x22, x0
L0046  ldr      w9, [x8, #0xe0]
L0047  cbnz     w9, L0050
L0048  mov      x0, x8
L0049  bl       ext_00016
L0050  mov      x0, x21
L0051  mov      x1, x20
L0052  mov      x2, x22
L0053  mov      x3, xzr
L0054  bl       Int128::op_Multiply
L0055  stp      x0, x1, [x19, #0x10]
L0056  ldp      x19, x30, [sp, #0x30]
L0057  ldp      x21, x20, [sp, #0x20]
L0058  ldp      x23, x22, [sp, #0x10]
L0059  ldr      x24, [sp], #0x40
L0060  ret
L0061  bl       ext_00011

; 98787  BuffFuncFixAttrValue::.ctor()
L0000  mov      x1, xzr
L0001  b        BuffBaseFunc::.ctor
