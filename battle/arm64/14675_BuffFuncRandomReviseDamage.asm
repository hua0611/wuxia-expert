; 98880  BuffFuncRandomReviseDamage::OnCreate()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd3f]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xd3f]
L0011  ldr      x8, [x19, #0x18]
L0012  cbz      x8, L0159
L0013  ldr      x8, [x8, #0x18]
L0014  cbz      x8, L0159
L0015  ldr      w9, [x8, #0x18]
L0016  cbz      w9, L0160
L0017  adrp     x9, ext_00001
L0018  ldr      x9, [x9, #0x698]
L0019  ldr      x20, [x8, #0x20]
L0020  ldr      x0, [x9]
L0021  ldr      w9, [x0, #0xe0]
L0022  cbnz     w9, L0024
L0023  bl       ext_00016
L0024  mov      w0, #0x2710
L0025  mov      x1, xzr
L0026  bl       FP::op_Implicit
L0027  mov      x1, x0
L0028  mov      x0, x20
L0029  mov      x2, xzr
L0030  bl       FP::op_Division
L0031  ldr      x8, [x19, #0x18]
L0032  str      x0, [x19, #0x38]
L0033  cbz      x8, L0159
L0034  ldr      x8, [x8, #0x18]
L0035  cbz      x8, L0159
L0036  ldr      w9, [x8, #0x18]
L0037  cmp      w9, #1
L0038  b.ls     L0160
L0039  add      x0, x8, #0x28
L0040  mov      x1, xzr
L0041  bl       FP::AsInt
L0042  ldr      x8, [x19, #0x18]
L0043  str      w0, [x19, #0x40]
L0044  cbz      x8, L0159
L0045  ldr      x8, [x8, #0x18]
L0046  cbz      x8, L0159
L0047  ldr      w9, [x8, #0x18]
L0048  cmp      w9, #2
L0049  b.ls     L0160
L0050  ldr      x20, [x8, #0x30]
L0051  mov      w0, #0x2710
L0052  mov      x1, xzr
L0053  bl       FP::op_Implicit
L0054  mov      x1, x0
L0055  mov      x0, x20
L0056  mov      x2, xzr
L0057  bl       FP::op_Division
L0058  ldr      x8, [x19, #0x18]
L0059  str      x0, [x19, #0x48]
L0060  cbz      x8, L0159
L0061  ldr      x8, [x8, #0x18]
L0062  cbz      x8, L0159
L0063  ldr      w9, [x8, #0x18]
L0064  cmp      w9, #3
L0065  b.ls     L0160
L0066  add      x0, x8, #0x38
L0067  mov      x1, xzr
L0068  bl       FP::AsInt
L0069  ldr      x8, [x19, #0x18]
L0070  str      w0, [x19, #0x50]
L0071  cbz      x8, L0159
L0072  ldr      x8, [x8, #0x18]
L0073  cbz      x8, L0159
L0074  ldr      w9, [x8, #0x18]
L0075  cmp      w9, #4
L0076  b.ls     L0160
L0077  ldr      x20, [x8, #0x40]
L0078  mov      w0, #0x2710
L0079  mov      x1, xzr
L0080  bl       FP::op_Implicit
L0081  mov      x1, x0
L0082  mov      x0, x20
L0083  mov      x2, xzr
L0084  bl       FP::op_Division
L0085  ldr      x8, [x19, #0x18]
L0086  str      x0, [x19, #0x58]
L0087  cbz      x8, L0159
L0088  ldr      x8, [x8, #0x18]
L0089  cbz      x8, L0159
L0090  ldr      w9, [x8, #0x18]
L0091  cmp      w9, #5
L0092  b.ls     L0160
L0093  ldr      x20, [x8, #0x48]
L0094  mov      w0, #0x2710
L0095  mov      x1, xzr
L0096  bl       FP::op_Implicit
L0097  mov      x1, x0
L0098  mov      x0, x20
L0099  mov      x2, xzr
L0100  bl       FP::op_Division
L0101  ldr      x8, [x19, #0x18]
L0102  str      x0, [x19, #0x60]
L0103  cbz      x8, L0159
L0104  ldr      x8, [x8, #0x18]
L0105  cbz      x8, L0159
L0106  ldr      w9, [x8, #0x18]
L0107  cmp      w9, #6
L0108  b.ls     L0160
L0109  add      x0, x8, #0x50
L0110  mov      x1, xzr
L0111  bl       FP::AsInt
L0112  ldr      x8, [x19, #0x18]
L0113  str      w0, [x19, #0x6c]
L0114  cbz      x8, L0159
L0115  ldr      x8, [x8, #0x18]
L0116  cbz      x8, L0159
L0117  ldr      w9, [x8, #0x18]
L0118  cmp      w9, #7
L0119  b.ls     L0160
L0120  add      x0, x8, #0x58
L0121  mov      x1, xzr
L0122  bl       FP::AsInt
L0123  ldr      x8, [x19, #0x18]
L0124  str      w0, [x19, #0x70]
L0125  cbz      x8, L0159
L0126  ldr      x8, [x8, #0x18]
L0127  cbz      x8, L0159
L0128  ldr      w9, [x8, #0x18]
L0129  cmp      w9, #8
L0130  b.ls     L0160
L0131  ldr      x20, [x8, #0x60]
L0132  mov      w0, #0x2710
L0133  mov      x1, xzr
L0134  bl       FP::op_Implicit
L0135  mov      x1, x0
L0136  mov      x0, x20
L0137  mov      x2, xzr
L0138  bl       FP::op_Division
L0139  ldr      x8, [x19, #0x18]
L0140  str      x0, [x19, #0x78]
L0141  cbz      x8, L0159
L0142  ldr      x8, [x8, #0x18]
L0143  cbz      x8, L0159
L0144  ldr      w9, [x8, #0x18]
L0145  cmp      w9, #9
L0146  b.ls     L0160
L0147  ldr      x20, [x8, #0x68]
L0148  mov      w0, #0x2710
L0149  mov      x1, xzr
L0150  bl       FP::op_Implicit
L0151  mov      x1, x0
L0152  mov      x0, x20
L0153  mov      x2, xzr
L0154  bl       FP::op_Division
L0155  str      x0, [x19, #0x80]
L0156  ldp      x19, x30, [sp, #0x10]
L0157  ldr      x20, [sp], #0x20
L0158  ret
L0159  bl       ext_00011
L0160  bl       ext_00012

; 98881  BuffFuncRandomReviseDamage::GetReviseDamageRate()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      w20, [x0, #0x40]
L0003  ldr      w21, [x0, #0x50]
L0004  mov      x1, xzr
L0005  mov      x19, x0
L0006  bl       BuffBaseFunc::get_Context
L0007  cbz      x0, L0027
L0008  ldr      x0, [x0, #0x30]
L0009  cbz      x0, L0027
L0010  add      w2, w21, w20
L0011  mov      w1, wzr
L0012  mov      x3, xzr
L0013  bl       TSRandom::Next
L0014  ldr      w8, [x19, #0x40]
L0015  cmp      w0, w8
L0016  b.ge     L0020
L0017  strb     wzr, [x19, #0x68]
L0018  add      x8, x19, #0x38
L0019  b        L0023
L0020  mov      w8, #1
L0021  strb     w8, [x19, #0x68]
L0022  add      x8, x19, #0x48
L0023  ldr      x0, [x8]
L0024  ldp      x19, x30, [sp, #0x10]
L0025  ldp      x21, x20, [sp], #0x20
L0026  ret
L0027  bl       ext_00011

; 98882  BuffFuncRandomReviseDamage::GetExtraRate()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xd40]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xd40]
L0012  ldr      w1, [x19, #0x70]
L0013  adrp     x23, ext_00001
L0014  ldr      x20, [x19, #0x60]
L0015  ldr      x23, [x23, #0x698]
L0016  cmp      w1, #1
L0017  b.lt     L0047
L0018  ldr      x8, [x19, #0x20]
L0019  cbz      x8, L0075
L0020  ldr      x8, [x8, #0x188]
L0021  cbz      x8, L0075
L0022  ldr      x0, [x8, #0x28]
L0023  cbz      x0, L0075
L0024  mov      x2, xzr
L0025  bl       ActorAttrData::GetAttr
L0026  ldr      x8, [x23]
L0027  ldr      x21, [x19, #0x78]
L0028  mov      x22, x0
L0029  ldr      w9, [x8, #0xe0]
L0030  cbnz     w9, L0033
L0031  mov      x0, x8
L0032  bl       ext_00016
L0033  mov      x0, x22
L0034  mov      x1, x21
L0035  mov      x2, xzr
L0036  bl       FP::op_Multiply
L0037  mov      x1, x0
L0038  mov      x0, x20
L0039  mov      x2, xzr
L0040  bl       FP::op_Addition
L0041  ldr      x1, [x19, #0x80]
L0042  mov      x2, xzr
L0043  mov      x20, x0
L0044  bl       FP::op_GreaterThan
L0045  tbz      w0, #0, L0047
L0046  ldr      x20, [x19, #0x80]
L0047  ldr      x0, [x23]
L0048  ldr      x21, [x19, #0x58]
L0049  ldr      w8, [x0, #0xe0]
L0050  cbnz     w8, L0052
L0051  bl       ext_00016
L0052  mov      x0, x21
L0053  mov      x1, x20
L0054  mov      x2, xzr
L0055  bl       FP::op_Equality
L0056  tbz      w0, #0, L0062
L0057  ldr      x0, [x19, #0x58]
L0058  ldp      x19, x30, [sp, #0x20]
L0059  ldp      x21, x20, [sp, #0x10]
L0060  ldp      x23, x22, [sp], #0x30
L0061  ret
L0062  mov      x0, x19
L0063  mov      x1, xzr
L0064  bl       BuffBaseFunc::get_Context
L0065  cbz      x0, L0075
L0066  ldr      x0, [x0, #0x30]
L0067  cbz      x0, L0075
L0068  ldr      x1, [x19, #0x58]
L0069  mov      x2, x20
L0070  ldp      x19, x30, [sp, #0x20]
L0071  ldp      x21, x20, [sp, #0x10]
L0072  mov      x3, xzr
L0073  ldp      x23, x22, [sp], #0x30
L0074  b        TSRandom::Next
L0075  bl       ext_00011

; 98883  BuffFuncRandomReviseDamage::ProcessDamage(target, damageInfo)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xd41]
L0006  mov      x19, x2
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xc40]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xa50]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x21, #0xd41]
L0020  ldr      w8, [x20, #0x6c]
L0021  cmp      w8, #3
L0022  b.eq     L0035
L0023  cmp      w8, #2
L0024  b.eq     L0031
L0025  cmp      w8, #1
L0026  b.ne     L0055
L0027  cbz      x19, L0108
L0028  ldrb     w8, [x19, #0x20]
L0029  cbnz     w8, L0055
L0030  b        L0100
L0031  cbz      x19, L0108
L0032  ldrb     w8, [x19, #0x21]
L0033  cbnz     w8, L0055
L0034  b        L0100
L0035  cbz      x19, L0108
L0036  ldr      w8, [x19, #0xa0]
L0037  cbz      w8, L0100
L0038  adrp     x8, ext_00001
L0039  ldr      x8, [x8, #0xc40]
L0040  ldr      x0, [x8]
L0041  bl       ext_00030
L0042  cbz      x0, L0108
L0043  ldr      w1, [x19, #0xa0]
L0044  mov      x2, xzr
L0045  bl       SkillConfigMgr::GetSkillBaseConfig
L0046  cbz      x0, L0100
L0047  ldr      x8, [x0, #0x18]
L0048  cbz      x8, L0108
L0049  ldr      w9, [x8, #0x18]
L0050  cmp      w9, #1
L0051  b.ls     L0109
L0052  ldrb     w8, [x8, #0x21]
L0053  cmp      w8, #4
L0054  b.ne     L0100
L0055  adrp     x24, ext_00001
L0056  ldr      x24, [x24, #0x698]
L0057  mov      x0, x20
L0058  bl       BuffFuncRandomReviseDamage::GetReviseDamageRate
L0059  ldr      x8, [x24]
L0060  mov      x21, x0
L0061  ldr      w9, [x8, #0xe0]
L0062  cbnz     w9, L0066
L0063  mov      x0, x8
L0064  bl       ext_00016
L0065  ldr      x8, [x24]
L0066  ldrb     w9, [x20, #0x68]
L0067  cbz      w9, L0105
L0068  mov      x0, x20
L0069  bl       BuffFuncRandomReviseDamage::GetExtraRate
L0070  mov      x20, x0
L0071  cbz      x19, L0108
L0072  ldr      x0, [x24]
L0073  adrp     x25, ext_00001
L0074  ldp      x23, x22, [x19, #0x10]
L0075  ldr      w8, [x0, #0xe0]
L0076  ldr      x25, [x25, #0xa50]
L0077  cbnz     w8, L0080
L0078  bl       ext_00016
L0079  ldr      x0, [x24]
L0080  ldr      x8, [x0, #0xb8]
L0081  mov      x1, x21
L0082  mov      x2, xzr
L0083  ldr      x0, [x8, #0x18]
L0084  bl       FP::op_Addition
L0085  ldr      x8, [x25]
L0086  mov      x21, x0
L0087  ldr      w9, [x8, #0xe0]
L0088  cbnz     w9, L0091
L0089  mov      x0, x8
L0090  bl       ext_00016
L0091  mov      x0, x23
L0092  mov      x1, x22
L0093  mov      x2, x21
L0094  mov      x3, xzr
L0095  bl       Int128::op_Multiply
L0096  mov      x2, x20
L0097  mov      x3, xzr
L0098  bl       Int128::op_Multiply
L0099  stp      x0, x1, [x19, #0x10]
L0100  ldp      x19, x30, [sp, #0x30]
L0101  ldp      x21, x20, [sp, #0x20]
L0102  ldp      x23, x22, [sp, #0x10]
L0103  ldp      x25, x24, [sp], #0x40
L0104  ret
L0105  ldr      x8, [x8, #0xb8]
L0106  ldr      x20, [x8, #0x18]
L0107  cbnz     x19, L0072
L0108  bl       ext_00011
L0109  bl       ext_00012

; 98884  BuffFuncRandomReviseDamage::.ctor()
L0000  mov      x1, xzr
L0001  b        BuffBaseFunc::.ctor
