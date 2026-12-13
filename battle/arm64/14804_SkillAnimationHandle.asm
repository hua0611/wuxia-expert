; 99855  SkillAnimationHandle::.ctor(elemData)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  adrp     x24, ext_00001
L0006  adrp     x22, ext_00001
L0007  ldrb     w8, [x21, #0xf94]
L0008  ldr      x24, [x24, #0x6f0]
L0009  ldr      x22, [x22, #0x698]
L0010  mov      x19, x1
L0011  mov      x20, x0
L0012  tbnz     w8, #0, L0024
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00241
L0017  ldr      x0, [x0, #0xdb0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0x6f0]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x21, #0xf94]
L0024  ldr      x0, [x24]
L0025  adrp     x23, ext_00241
L0026  ldr      x23, [x23, #0xdb0]
L0027  bl       ext_00004
L0028  mov      x1, xzr
L0029  mov      x21, x0
L0030  bl       SkillTriggleParam::.ctor
L0031  str      x21, [x20, #0x48]
L0032  ldr      x0, [x24]
L0033  bl       ext_00004
L0034  mov      x1, xzr
L0035  mov      x21, x0
L0036  bl       SkillTriggleParam::.ctor
L0037  str      x21, [x20, #0x50]
L0038  ldr      x0, [x22]
L0039  ldr      w8, [x0, #0xe0]
L0040  cbnz     w8, L0043
L0041  bl       ext_00016
L0042  ldr      x0, [x22]
L0043  ldr      x8, [x0, #0xb8]
L0044  mov      x1, x19
L0045  ldr      x8, [x8, #0x18]
L0046  str      x8, [x20, #0x68]
L0047  ldr      x8, [x0, #0xb8]
L0048  ldr      x8, [x8, #0x30]
L0049  str      x8, [x20, #0x70]
L0050  ldr      x8, [x0, #0xb8]
L0051  mov      x0, x20
L0052  ldr      x8, [x8, #0x30]
L0053  str      x8, [x20, #0x78]
L0054  ldr      x2, [x23]
L0055  ldp      x19, x30, [sp, #0x30]
L0056  ldp      x21, x20, [sp, #0x20]
L0057  ldp      x23, x22, [sp, #0x10]
L0058  ldr      x24, [sp], #0x40
L0059  b        ext_00022

; 99856  SkillAnimationHandle::OnInit()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xf95]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0xe58]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0xe60]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0xf95]
L0019  ldr      x8, [x19, #0x40]
L0020  cbz      x8, L0164
L0021  ldr      x20, [x19, #0x48]
L0022  cbz      x20, L0164
L0023  adrp     x23, ext_00001
L0024  ldr      w8, [x8, #0x58]
L0025  ldr      x23, [x23, #0x698]
L0026  mov      w9, #1
L0027  str      w9, [x20, #0x10]
L0028  cbz      w8, L0042
L0029  ldr      x0, [x23]
L0030  ldr      w8, [x0, #0xe0]
L0031  cbnz     w8, L0033
L0032  bl       ext_00016
L0033  mov      w0, wzr
L0034  mov      x1, xzr
L0035  bl       FP::op_Implicit
L0036  str      x0, [x20, #0x18]
L0037  ldr      x8, [x19, #0x40]
L0038  cbz      x8, L0164
L0039  ldr      x8, [x8, #0x40]
L0040  str      x8, [x19, #0x50]
L0041  b        L0159
L0042  adrp     x8, ext_00241
L0043  ldr      x8, [x8, #0xe58]
L0044  mov      x0, x19
L0045  ldr      x1, [x8]
L0046  bl       ext_00327
L0047  cbz      x0, L0164
L0048  ldr      w8, [x0, #0x10]
L0049  ldr      x21, [x19, #0x48]
L0050  mov      x20, x0
L0051  cmp      w8, #1
L0052  b.ne     L0056
L0053  cbz      x21, L0164
L0054  ldr      x0, [x20, #0x18]
L0055  b        L0064
L0056  ldr      x0, [x23]
L0057  ldr      w8, [x0, #0xe0]
L0058  cbnz     w8, L0060
L0059  bl       ext_00016
L0060  mov      w0, wzr
L0061  mov      x1, xzr
L0062  bl       FP::op_Implicit
L0063  cbz      x21, L0164
L0064  str      x0, [x21, #0x18]
L0065  mov      x0, x19
L0066  bl       SkillAnimationHandle::GetCurAttackIntervalTime
L0067  mov      x24, x19
L0068  str      x0, [x24, #0x70]!
L0069  ldur     x8, [x24, #-0x30]
L0070  cbz      x8, L0164
L0071  ldr      x8, [x8, #0x68]
L0072  cbz      x8, L0164
L0073  mov      x21, x0
L0074  ldr      x0, [x23]
L0075  ldr      x22, [x8, #0x10]
L0076  ldr      w9, [x0, #0xe0]
L0077  cbnz     w9, L0079
L0078  bl       ext_00016
L0079  mov      x0, x22
L0080  mov      x1, x21
L0081  mov      x2, xzr
L0082  bl       FP::op_Division
L0083  str      x0, [x19, #0x68]
L0084  ldr      x8, [x23]
L0085  mov      x2, xzr
L0086  ldr      x8, [x8, #0xb8]
L0087  ldr      x1, [x8, #0x18]
L0088  bl       FP::op_LessThan
L0089  tbz      w0, #0, L0103
L0090  ldr      x0, [x23]
L0091  ldr      w8, [x0, #0xe0]
L0092  cbnz     w8, L0095
L0093  bl       ext_00016
L0094  ldr      x0, [x23]
L0095  ldr      x8, [x0, #0xb8]
L0096  ldr      x9, [x8, #0x18]
L0097  ldr      x8, [x19, #0x40]
L0098  str      x9, [x19, #0x68]
L0099  cbz      x8, L0164
L0100  ldr      x8, [x8, #0x68]
L0101  cbz      x8, L0164
L0102  add      x24, x8, #0x10
L0103  ldr      x21, [x24]
L0104  mov      x0, x19
L0105  mov      x1, xzr
L0106  str      x21, [x19, #0x78]
L0107  bl       SkillElementHandle::get_Context
L0108  cbz      x0, L0164
L0109  ldr      x8, [x23]
L0110  ldr      x22, [x0, #0x10]
L0111  ldr      w9, [x8, #0xe0]
L0112  cbnz     w9, L0115
L0113  mov      x0, x8
L0114  bl       ext_00016
L0115  mov      x0, x21
L0116  mov      x1, x22
L0117  mov      x2, xzr
L0118  bl       FP::op_Subtraction
L0119  ldr      x21, [x19, #0x50]
L0120  str      x0, [x19, #0x78]
L0121  cbz      x21, L0164
L0122  mov      w8, #1
L0123  str      w8, [x21, #0x10]
L0124  ldr      x8, [x19, #0x48]
L0125  cbz      x8, L0164
L0126  ldr      x0, [x8, #0x18]
L0127  ldr      x1, [x19, #0x78]
L0128  mov      x2, xzr
L0129  bl       FP::op_Addition
L0130  str      x0, [x21, #0x18]
L0131  ldr      x8, [x19, #0x40]
L0132  cbz      x8, L0164
L0133  ldrb     w8, [x8, #0x5d]
L0134  cbnz     w8, L0159
L0135  ldr      x0, [x23]
L0136  ldr      x20, [x20, #0x18]
L0137  ldr      w8, [x0, #0xe0]
L0138  cbnz     w8, L0140
L0139  bl       ext_00016
L0140  mov      w0, wzr
L0141  mov      x1, xzr
L0142  bl       FP::op_Implicit
L0143  mov      x1, x0
L0144  mov      x0, x20
L0145  mov      x2, xzr
L0146  bl       FP::op_GreaterThan
L0147  tbz      w0, #0, L0159
L0148  ldr      x8, [x19, #0x18]
L0149  cbz      x8, L0164
L0150  ldr      x0, [x8, #0x198]
L0151  cbz      x0, L0164
L0152  ldp      x19, x30, [sp, #0x30]
L0153  ldp      x21, x20, [sp, #0x20]
L0154  ldp      x23, x22, [sp, #0x10]
L0155  mov      w1, wzr
L0156  mov      x2, xzr
L0157  ldr      x24, [sp], #0x40
L0158  b        ActorVisualRuntime::set_SkillAnimIndex
L0159  ldp      x19, x30, [sp, #0x30]
L0160  ldp      x21, x20, [sp, #0x20]
L0161  ldp      x23, x22, [sp, #0x10]
L0162  ldr      x24, [sp], #0x40
L0163  ret
L0164  bl       ext_00011

; 99857  SkillAnimationHandle::GetCurAttackIntervalTime()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x19, ext_00000
L0005  ldrb     w8, [x19, #0xf96]
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xc40]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0xe60]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xaa0]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x19, #0xf96]
L0022  adrp     x24, ext_00001
L0023  ldr      x0, [x20, #0x60]
L0024  ldr      x24, [x24, #0x698]
L0025  cbnz     x0, L0036
L0026  adrp     x8, ext_00001
L0027  ldr      x8, [x8, #0xc40]
L0028  ldr      x0, [x8]
L0029  bl       ext_00030
L0030  cbz      x0, L0147
L0031  ldr      w1, [x20, #0x20]
L0032  mov      x2, xzr
L0033  bl       SkillConfigMgr::GetSkillBaseConfig
L0034  str      x0, [x20, #0x60]
L0035  cbz      x0, L0134
L0036  ldr      x8, [x20, #0x40]
L0037  cbz      x8, L0147
L0038  ldrb     w8, [x8, #0x64]
L0039  ldr      x19, [x0, #0x38]
L0040  cbz      w8, L0141
L0041  ldr      x8, [x20, #0x18]
L0042  cbz      x8, L0147
L0043  ldr      x0, [x24]
L0044  ldrb     w22, [x8, #0xe8]
L0045  ldr      w9, [x0, #0xe0]
L0046  cbnz     w9, L0049
L0047  bl       ext_00016
L0048  ldr      x0, [x24]
L0049  ldr      x8, [x0, #0xb8]
L0050  ldr      x21, [x8, #0x18]
L0051  cbz      w22, L0067
L0052  ldr      x8, [x20, #0x18]
L0053  cbz      x8, L0147
L0054  ldr      x8, [x8, #0x188]
L0055  cbz      x8, L0147
L0056  ldr      x8, [x8, #0x28]
L0057  cbz      x8, L0147
L0058  ldr      x1, [x8, #0xe8]
L0059  mov      x0, x21
L0060  mov      x2, xzr
L0061  bl       FP::op_Addition
L0062  mov      x1, x0
L0063  mov      x0, x21
L0064  mov      x2, xzr
L0065  bl       FP::op_Division
L0066  b        L0126
L0067  ldr      x9, [x20, #0x18]
L0068  cbz      x9, L0147
L0069  ldr      x9, [x9, #0x188]
L0070  cbz      x9, L0147
L0071  ldr      x0, [x9, #0x28]
L0072  cbz      x0, L0147
L0073  adrp     x23, ext_00001
L0074  ldr      x22, [x8, #0x58]
L0075  ldr      x23, [x23, #0xaa0]
L0076  mov      x1, xzr
L0077  bl       ActorAttrData::get_AtkSpeed
L0078  mov      x1, x0
L0079  mov      x0, x21
L0080  mov      x2, xzr
L0081  bl       FP::op_Addition
L0082  ldr      x8, [x23]
L0083  mov      x23, x0
L0084  ldr      w9, [x8, #0xe0]
L0085  cbnz     w9, L0088
L0086  mov      x0, x8
L0087  bl       ext_00016
L0088  mov      x0, x22
L0089  mov      x1, x23
L0090  mov      x2, xzr
L0091  bl       TSMath::Max
L0092  mov      x1, x0
L0093  mov      x0, x21
L0094  mov      x2, xzr
L0095  bl       FP::op_Division
L0096  ldr      x8, [x20, #0x18]
L0097  cbz      x8, L0147
L0098  ldr      x8, [x8, #0x188]
L0099  cbz      x8, L0147
L0100  ldr      x8, [x8, #0x28]
L0101  cbz      x8, L0147
L0102  ldr      x9, [x24]
L0103  mov      x20, x0
L0104  ldr      w0, [x8, #0xb0]
L0105  mov      x1, xzr
L0106  ldr      x9, [x9, #0xb8]
L0107  ldr      x21, [x9, #0x18]
L0108  ldr      x22, [x9, #0x58]
L0109  bl       FP::op_Implicit
L0110  mov      x1, x0
L0111  mov      x0, x21
L0112  mov      x2, xzr
L0113  bl       FP::op_Addition
L0114  mov      x1, x0
L0115  mov      x0, x22
L0116  mov      x2, xzr
L0117  bl       TSMath::Max
L0118  mov      x1, x0
L0119  mov      x0, x21
L0120  mov      x2, xzr
L0121  bl       FP::op_Division
L0122  mov      x1, x0
L0123  mov      x0, x20
L0124  mov      x2, xzr
L0125  bl       FP::op_Multiply
L0126  mov      x1, x0
L0127  mov      x0, x19
L0128  ldp      x19, x30, [sp, #0x30]
L0129  ldp      x21, x20, [sp, #0x20]
L0130  ldp      x23, x22, [sp, #0x10]
L0131  mov      x2, xzr
L0132  ldr      x24, [sp], #0x40
L0133  b        FP::op_Multiply
L0134  ldr      x0, [x24]
L0135  ldr      w8, [x0, #0xe0]
L0136  cbnz     w8, L0139
L0137  bl       ext_00016
L0138  ldr      x0, [x24]
L0139  ldr      x8, [x0, #0xb8]
L0140  ldr      x19, [x8, #0x18]
L0141  mov      x0, x19
L0142  ldp      x19, x30, [sp, #0x30]
L0143  ldp      x21, x20, [sp, #0x20]
L0144  ldp      x23, x22, [sp, #0x10]
L0145  ldr      x24, [sp], #0x40
L0146  ret
L0147  bl       ext_00011

; 99858  SkillAnimationHandle::InitStartAnimInfo()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xf97]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0020
L0006  adrp     x0, ext_00241
L0007  ldr      x0, [x0, #0xe68]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0xe70]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0xe78]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00241
L0016  ldr      x0, [x0, #0xe60]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x20, #0xf97]
L0020  ldr      x8, [x19, #0x80]
L0021  cbz      x8, L0025
L0022  ldp      x19, x30, [sp, #0x10]
L0023  ldr      x20, [sp], #0x20
L0024  ret
L0025  adrp     x8, ext_00241
L0026  ldr      x8, [x8, #0xe78]
L0027  adrp     x20, ext_00241
L0028  ldr      x0, [x8]
L0029  ldr      x20, [x20, #0xe70]
L0030  bl       ext_00004
L0031  ldr      x2, [x20]
L0032  mov      w1, #3
L0033  mov      x20, x0
L0034  bl       ext_00073
L0035  ldr      x8, [x19, #0x40]
L0036  str      x20, [x19, #0x80]
L0037  cbz      x8, L0172
L0038  ldr      x0, [x8, #0x70]
L0039  cbz      x0, L0172
L0040  adrp     x20, ext_00241
L0041  ldrb     w8, [x0, #0x18]
L0042  ldr      x20, [x20, #0xe68]
L0043  cbz      w8, L0071
L0044  mov      x1, xzr
L0045  bl       Skill1AnimTriggerInfo::get_HaveTriggerId
L0046  tbnz     w0, #0, L0071
L0047  ldr      x8, [x19, #0x40]
L0048  cbz      x8, L0172
L0049  ldr      x0, [x19, #0x80]
L0050  cbz      x0, L0172
L0051  ldr      w10, [x0, #0x1c]
L0052  ldr      x1, [x8, #0x70]
L0053  ldr      x8, [x0, #0x10]
L0054  ldr      x9, [x20]
L0055  add      w10, w10, #1
L0056  str      w10, [x0, #0x1c]
L0057  cbz      x8, L0172
L0058  ldrsw    x10, [x0, #0x18]
L0059  ldr      w11, [x8, #0x18]
L0060  cmp      w10, w11
L0061  b.hs     L0067
L0062  add      w9, w10, #1
L0063  add      x8, x8, x10, lsl #3
L0064  str      w9, [x0, #0x18]
L0065  str      x1, [x8, #0x20]
L0066  b        L0071
L0067  ldr      x8, [x9, #0x20]
L0068  ldr      x8, [x8, #0xc0]
L0069  ldr      x2, [x8, #0x70]
L0070  bl       ext_00075
L0071  ldr      x8, [x19, #0x40]
L0072  cbz      x8, L0172
L0073  ldr      x0, [x8, #0x78]
L0074  cbz      x0, L0172
L0075  ldrb     w8, [x0, #0x18]
L0076  cbz      w8, L0104
L0077  mov      x1, xzr
L0078  bl       Skill2AnimTriggerInfo::get_HaveTriggerId
L0079  tbnz     w0, #0, L0104
L0080  ldr      x8, [x19, #0x40]
L0081  cbz      x8, L0172
L0082  ldr      x0, [x19, #0x80]
L0083  cbz      x0, L0172
L0084  ldr      w10, [x0, #0x1c]
L0085  ldr      x1, [x8, #0x78]
L0086  ldr      x8, [x0, #0x10]
L0087  ldr      x9, [x20]
L0088  add      w10, w10, #1
L0089  str      w10, [x0, #0x1c]
L0090  cbz      x8, L0172
L0091  ldrsw    x10, [x0, #0x18]
L0092  ldr      w11, [x8, #0x18]
L0093  cmp      w10, w11
L0094  b.hs     L0100
L0095  add      w9, w10, #1
L0096  add      x8, x8, x10, lsl #3
L0097  str      w9, [x0, #0x18]
L0098  str      x1, [x8, #0x20]
L0099  b        L0104
L0100  ldr      x8, [x9, #0x20]
L0101  ldr      x8, [x8, #0xc0]
L0102  ldr      x2, [x8, #0x70]
L0103  bl       ext_00075
L0104  ldr      x8, [x19, #0x40]
L0105  cbz      x8, L0172
L0106  ldr      x0, [x8, #0x80]
L0107  cbz      x0, L0172
L0108  ldrb     w8, [x0, #0x18]
L0109  cbz      w8, L0137
L0110  mov      x1, xzr
L0111  bl       Skill3AnimTriggerInfo::get_HaveTriggerId
L0112  tbnz     w0, #0, L0137
L0113  ldr      x8, [x19, #0x40]
L0114  cbz      x8, L0172
L0115  ldr      x0, [x19, #0x80]
L0116  cbz      x0, L0172
L0117  ldr      w10, [x0, #0x1c]
L0118  ldr      x1, [x8, #0x80]
L0119  ldr      x8, [x0, #0x10]
L0120  ldr      x9, [x20]
L0121  add      w10, w10, #1
L0122  str      w10, [x0, #0x1c]
L0123  cbz      x8, L0172
L0124  ldrsw    x10, [x0, #0x18]
L0125  ldr      w11, [x8, #0x18]
L0126  cmp      w10, w11
L0127  b.hs     L0133
L0128  add      w9, w10, #1
L0129  add      x8, x8, x10, lsl #3
L0130  str      w9, [x0, #0x18]
L0131  str      x1, [x8, #0x20]
L0132  b        L0137
L0133  ldr      x8, [x9, #0x20]
L0134  ldr      x8, [x8, #0xc0]
L0135  ldr      x2, [x8, #0x70]
L0136  bl       ext_00075
L0137  ldr      x8, [x19, #0x40]
L0138  cbz      x8, L0172
L0139  ldr      x0, [x8, #0x88]
L0140  cbz      x0, L0172
L0141  ldrb     w8, [x0, #0x18]
L0142  cbz      w8, L0022
L0143  mov      x1, xzr
L0144  bl       SkillXuliAnimTriggerInfo::get_HaveTriggerId
L0145  tbnz     w0, #0, L0022
L0146  ldr      x8, [x19, #0x40]
L0147  cbz      x8, L0172
L0148  ldr      x0, [x19, #0x80]
L0149  cbz      x0, L0172
L0150  ldr      w10, [x0, #0x1c]
L0151  ldr      x1, [x8, #0x88]
L0152  ldr      x8, [x0, #0x10]
L0153  ldr      x9, [x20]
L0154  add      w10, w10, #1
L0155  str      w10, [x0, #0x1c]
L0156  cbz      x8, L0172
L0157  ldrsw    x10, [x0, #0x18]
L0158  ldr      w11, [x8, #0x18]
L0159  cmp      w10, w11
L0160  b.hs     L0166
L0161  add      w9, w10, #1
L0162  add      x8, x8, x10, lsl #3
L0163  str      w9, [x0, #0x18]
L0164  str      x1, [x8, #0x20]
L0165  b        L0022
L0166  ldr      x8, [x9, #0x20]
L0167  ldp      x19, x30, [sp, #0x10]
L0168  ldr      x8, [x8, #0xc0]
L0169  ldr      x2, [x8, #0x70]
L0170  ldr      x20, [sp], #0x20
L0171  b        ext_00075
L0172  bl       ext_00011

; 99859  SkillAnimationHandle::GetStartRandomSkillAnimName()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xf98]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0026
L0006  adrp     x0, ext_00241
L0007  ldr      x0, [x0, #0xe80]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0xe88]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x6a0]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x6a8]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x6b8]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0x6c8]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x20, #0xf98]
L0026  mov      x0, x19
L0027  mov      x1, xzr
L0028  bl       SkillElementHandle::get_Context
L0029  cbz      x0, L0105
L0030  ldr      x8, [x19, #0x80]
L0031  cbz      x8, L0105
L0032  ldr      x0, [x0, #0x30]
L0033  cbz      x0, L0105
L0034  ldr      w2, [x8, #0x18]
L0035  mov      w1, wzr
L0036  mov      x3, xzr
L0037  bl       TSRandom::Next
L0038  ldr      x8, [x19, #0x80]
L0039  cbz      x8, L0105
L0040  adrp     x9, ext_00241
L0041  ldr      x9, [x9, #0xe88]
L0042  mov      w1, w0
L0043  mov      x0, x8
L0044  ldr      x2, [x9]
L0045  bl       ext_00039
L0046  cbz      x0, L0088
L0047  adrp     x8, ext_00001
L0048  ldr      x8, [x8, #0x6a0]
L0049  ldr      x9, [x0]
L0050  ldr      x10, [x8]
L0051  ldrb     w8, [x9, #0x130]
L0052  ldrb     w11, [x10, #0x130]
L0053  cmp      w8, w11
L0054  b.lo     L0060
L0055  ldr      x12, [x9, #0xc8]
L0056  add      x11, x12, x11, lsl #3
L0057  ldur     x11, [x11, #-8]
L0058  cmp      x11, x10
L0059  b.eq     L0090
L0060  adrp     x10, ext_00001
L0061  ldr      x10, [x10, #0x6a8]
L0062  ldr      x10, [x10]
L0063  ldrb     w11, [x10, #0x130]
L0064  cmp      w8, w11
L0065  b.lo     L0071
L0066  ldr      x12, [x9, #0xc8]
L0067  add      x11, x12, x11, lsl #3
L0068  ldur     x11, [x11, #-8]
L0069  cmp      x11, x10
L0070  b.eq     L0090
L0071  adrp     x10, ext_00001
L0072  ldr      x10, [x10, #0x6b8]
L0073  ldr      x10, [x10]
L0074  ldrb     w11, [x10, #0x130]
L0075  cmp      w8, w11
L0076  b.lo     L0082
L0077  ldr      x12, [x9, #0xc8]
L0078  add      x11, x12, x11, lsl #3
L0079  ldur     x11, [x11, #-8]
L0080  cmp      x11, x10
L0081  b.eq     L0090
L0082  adrp     x10, ext_00001
L0083  ldr      x10, [x10, #0x6c8]
L0084  ldr      x10, [x10]
L0085  ldrb     w11, [x10, #0x130]
L0086  cmp      w8, w11
L0087  b.hs     L0092
L0088  mov      x8, xzr
L0089  b        L0101
L0090  ldr      x8, [x0, #0x10]
L0091  b        L0101
L0092  ldr      x9, [x9, #0xc8]
L0093  mov      x8, xzr
L0094  add      x9, x9, x11, lsl #3
L0095  ldur     x9, [x9, #-8]
L0096  cmp      x9, x10
L0097  csel     x9, x0, xzr, eq
L0098  b.ne     L0101
L0099  cbz      x9, L0105
L0100  ldr      x8, [x9, #0x10]
L0101  ldp      x19, x30, [sp, #0x10]
L0102  mov      x0, x8
L0103  ldr      x20, [sp], #0x20
L0104  ret
L0105  bl       ext_00011

; 99860  SkillAnimationHandle::GetStartTriggleParam()
L0000  ldr      x0, [x0, #0x48]
L0001  ret

; 99861  SkillAnimationHandle::GetStopTriggleParam()
L0000  ldr      x0, [x0, #0x50]
L0001  ret

; 99862  SkillAnimationHandle::OnStart(playData, eventType)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xf99]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0xe80]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0xe60]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xf99]
L0017  ldr      x8, [x19, #0x40]
L0018  cbz      x8, L0064
L0019  ldr      w8, [x8, #0x58]
L0020  cbnz     w8, L0061
L0021  adrp     x8, ext_00001
L0022  ldr      x8, [x8, #0x698]
L0023  ldr      x20, [x19, #0x78]
L0024  ldr      x0, [x8]
L0025  ldr      w8, [x0, #0xe0]
L0026  cbnz     w8, L0028
L0027  bl       ext_00016
L0028  mov      w0, wzr
L0029  mov      x1, xzr
L0030  bl       FP::op_Implicit
L0031  mov      x1, x0
L0032  mov      x0, x20
L0033  mov      x2, xzr
L0034  bl       FP::op_LessThanOrEqual
L0035  tbnz     w0, #0, L0061
L0036  mov      x0, x19
L0037  bl       SkillAnimationHandle::InitStartAnimInfo
L0038  ldr      x8, [x19, #0x80]
L0039  cbz      x8, L0064
L0040  ldr      w8, [x8, #0x18]
L0041  cmp      w8, #1
L0042  b.lt     L0061
L0043  mov      x0, x19
L0044  bl       SkillAnimationHandle::GetStartRandomSkillAnimName
L0045  ldr      x8, [x19, #0x18]
L0046  str      x0, [x19, #0x58]
L0047  cbz      x8, L0064
L0048  ldr      x8, [x8, #0x198]
L0049  cbz      x8, L0064
L0050  ldr      x9, [x19, #0x68]
L0051  str      x9, [x8, #0x18]
L0052  ldr      x8, [x19, #0x18]
L0053  cbz      x8, L0064
L0054  ldr      x0, [x8, #0x198]
L0055  cbz      x0, L0064
L0056  ldr      x1, [x19, #0x58]
L0057  ldp      x19, x30, [sp, #0x10]
L0058  mov      x2, xzr
L0059  ldr      x20, [sp], #0x20
L0060  b        ActorVisualRuntime::set_SkillAnimName
L0061  ldp      x19, x30, [sp, #0x10]
L0062  ldr      x20, [sp], #0x20
L0063  ret
L0064  bl       ext_00011

; 99863  SkillAnimationHandle::OnStop()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xf9a]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0xe60]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xf9a]
L0014  ldr      x8, [x19, #0x40]
L0015  cbz      x8, L0055
L0016  ldr      w8, [x8, #0x58]
L0017  cbnz     w8, L0052
L0018  adrp     x8, ext_00001
L0019  ldr      x8, [x8, #0x698]
L0020  ldr      x20, [x19, #0x78]
L0021  ldr      x0, [x8]
L0022  ldr      w8, [x0, #0xe0]
L0023  cbnz     w8, L0025
L0024  bl       ext_00016
L0025  mov      w0, wzr
L0026  mov      x1, xzr
L0027  bl       FP::op_Implicit
L0028  mov      x1, x0
L0029  mov      x0, x20
L0030  mov      x2, xzr
L0031  bl       FP::op_LessThanOrEqual
L0032  tbnz     w0, #0, L0052
L0033  ldr      x8, [x19, #0x18]
L0034  cbz      x8, L0055
L0035  ldr      x8, [x8, #0x198]
L0036  cbz      x8, L0055
L0037  ldr      x0, [x8, #0x20]
L0038  cbz      x0, L0052
L0039  ldr      x1, [x19, #0x58]
L0040  mov      x2, xzr
L0041  bl       ext_00328
L0042  tbz      w0, #0, L0052
L0043  ldr      x8, [x19, #0x18]
L0044  cbz      x8, L0055
L0045  ldr      x0, [x8, #0x198]
L0046  cbz      x0, L0055
L0047  ldp      x19, x30, [sp, #0x10]
L0048  mov      x1, xzr
L0049  mov      x2, xzr
L0050  ldr      x20, [sp], #0x20
L0051  b        ActorVisualRuntime::set_SkillAnimName
L0052  ldp      x19, x30, [sp, #0x10]
L0053  ldr      x20, [sp], #0x20
L0054  ret
L0055  bl       ext_00011

; 99864  SkillAnimationHandle::InitRepeatAnimInfo()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xf9b]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0020
L0006  adrp     x0, ext_00241
L0007  ldr      x0, [x0, #0xe68]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0xe70]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0xe78]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00241
L0016  ldr      x0, [x0, #0xe60]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x20, #0xf9b]
L0020  ldr      x8, [x19, #0x98]
L0021  cbz      x8, L0025
L0022  ldp      x19, x30, [sp, #0x10]
L0023  ldr      x20, [sp], #0x20
L0024  ret
L0025  adrp     x8, ext_00241
L0026  ldr      x8, [x8, #0xe78]
L0027  adrp     x20, ext_00241
L0028  ldr      x0, [x8]
L0029  ldr      x20, [x20, #0xe70]
L0030  bl       ext_00004
L0031  ldr      x2, [x20]
L0032  mov      w1, #4
L0033  mov      x20, x0
L0034  bl       ext_00073
L0035  ldr      x8, [x19, #0x40]
L0036  str      x20, [x19, #0x98]
L0037  cbz      x8, L0172
L0038  ldr      x0, [x8, #0x70]
L0039  cbz      x0, L0172
L0040  adrp     x20, ext_00241
L0041  ldrb     w8, [x0, #0x18]
L0042  ldr      x20, [x20, #0xe68]
L0043  cbz      w8, L0071
L0044  mov      x1, xzr
L0045  bl       Skill1AnimTriggerInfo::get_HaveTriggerId
L0046  tbz      w0, #0, L0071
L0047  ldr      x8, [x19, #0x40]
L0048  cbz      x8, L0172
L0049  ldr      x0, [x19, #0x98]
L0050  cbz      x0, L0172
L0051  ldr      w10, [x0, #0x1c]
L0052  ldr      x1, [x8, #0x70]
L0053  ldr      x8, [x0, #0x10]
L0054  ldr      x9, [x20]
L0055  add      w10, w10, #1
L0056  str      w10, [x0, #0x1c]
L0057  cbz      x8, L0172
L0058  ldrsw    x10, [x0, #0x18]
L0059  ldr      w11, [x8, #0x18]
L0060  cmp      w10, w11
L0061  b.hs     L0067
L0062  add      w9, w10, #1
L0063  add      x8, x8, x10, lsl #3
L0064  str      w9, [x0, #0x18]
L0065  str      x1, [x8, #0x20]
L0066  b        L0071
L0067  ldr      x8, [x9, #0x20]
L0068  ldr      x8, [x8, #0xc0]
L0069  ldr      x2, [x8, #0x70]
L0070  bl       ext_00075
L0071  ldr      x8, [x19, #0x40]
L0072  cbz      x8, L0172
L0073  ldr      x0, [x8, #0x78]
L0074  cbz      x0, L0172
L0075  ldrb     w8, [x0, #0x18]
L0076  cbz      w8, L0104
L0077  mov      x1, xzr
L0078  bl       Skill2AnimTriggerInfo::get_HaveTriggerId
L0079  tbz      w0, #0, L0104
L0080  ldr      x8, [x19, #0x40]
L0081  cbz      x8, L0172
L0082  ldr      x0, [x19, #0x98]
L0083  cbz      x0, L0172
L0084  ldr      w10, [x0, #0x1c]
L0085  ldr      x1, [x8, #0x78]
L0086  ldr      x8, [x0, #0x10]
L0087  ldr      x9, [x20]
L0088  add      w10, w10, #1
L0089  str      w10, [x0, #0x1c]
L0090  cbz      x8, L0172
L0091  ldrsw    x10, [x0, #0x18]
L0092  ldr      w11, [x8, #0x18]
L0093  cmp      w10, w11
L0094  b.hs     L0100
L0095  add      w9, w10, #1
L0096  add      x8, x8, x10, lsl #3
L0097  str      w9, [x0, #0x18]
L0098  str      x1, [x8, #0x20]
L0099  b        L0104
L0100  ldr      x8, [x9, #0x20]
L0101  ldr      x8, [x8, #0xc0]
L0102  ldr      x2, [x8, #0x70]
L0103  bl       ext_00075
L0104  ldr      x8, [x19, #0x40]
L0105  cbz      x8, L0172
L0106  ldr      x0, [x8, #0x80]
L0107  cbz      x0, L0172
L0108  ldrb     w8, [x0, #0x18]
L0109  cbz      w8, L0137
L0110  mov      x1, xzr
L0111  bl       Skill3AnimTriggerInfo::get_HaveTriggerId
L0112  tbz      w0, #0, L0137
L0113  ldr      x8, [x19, #0x40]
L0114  cbz      x8, L0172
L0115  ldr      x0, [x19, #0x98]
L0116  cbz      x0, L0172
L0117  ldr      w10, [x0, #0x1c]
L0118  ldr      x1, [x8, #0x80]
L0119  ldr      x8, [x0, #0x10]
L0120  ldr      x9, [x20]
L0121  add      w10, w10, #1
L0122  str      w10, [x0, #0x1c]
L0123  cbz      x8, L0172
L0124  ldrsw    x10, [x0, #0x18]
L0125  ldr      w11, [x8, #0x18]
L0126  cmp      w10, w11
L0127  b.hs     L0133
L0128  add      w9, w10, #1
L0129  add      x8, x8, x10, lsl #3
L0130  str      w9, [x0, #0x18]
L0131  str      x1, [x8, #0x20]
L0132  b        L0137
L0133  ldr      x8, [x9, #0x20]
L0134  ldr      x8, [x8, #0xc0]
L0135  ldr      x2, [x8, #0x70]
L0136  bl       ext_00075
L0137  ldr      x8, [x19, #0x40]
L0138  cbz      x8, L0172
L0139  ldr      x0, [x8, #0x88]
L0140  cbz      x0, L0172
L0141  ldrb     w8, [x0, #0x18]
L0142  cbz      w8, L0022
L0143  mov      x1, xzr
L0144  bl       SkillXuliAnimTriggerInfo::get_HaveTriggerId
L0145  tbz      w0, #0, L0022
L0146  ldr      x8, [x19, #0x40]
L0147  cbz      x8, L0172
L0148  ldr      x0, [x19, #0x98]
L0149  cbz      x0, L0172
L0150  ldr      w10, [x0, #0x1c]
L0151  ldr      x1, [x8, #0x88]
L0152  ldr      x8, [x0, #0x10]
L0153  ldr      x9, [x20]
L0154  add      w10, w10, #1
L0155  str      w10, [x0, #0x1c]
L0156  cbz      x8, L0172
L0157  ldrsw    x10, [x0, #0x18]
L0158  ldr      w11, [x8, #0x18]
L0159  cmp      w10, w11
L0160  b.hs     L0166
L0161  add      w9, w10, #1
L0162  add      x8, x8, x10, lsl #3
L0163  str      w9, [x0, #0x18]
L0164  str      x1, [x8, #0x20]
L0165  b        L0022
L0166  ldr      x8, [x9, #0x20]
L0167  ldp      x19, x30, [sp, #0x10]
L0168  ldr      x8, [x8, #0xc0]
L0169  ldr      x2, [x8, #0x70]
L0170  ldr      x20, [sp], #0x20
L0171  b        ext_00075
L0172  bl       ext_00011

; 99865  SkillAnimationHandle::GetRepeatSkillAnimName(triggerId)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x22, ext_00000
L0007  adrp     x23, ext_00018
L0008  adrp     x21, ext_00018
L0009  ldrb     w8, [x22, #0xf9c]
L0010  ldr      x23, [x23, #0xf18]
L0011  ldr      x21, [x21, #0xf20]
L0012  mov      w20, w1
L0013  mov      x19, x0
L0014  tbnz     w8, #0, L0050
L0015  adrp     x0, ext_00018
L0016  ldr      x0, [x0, #0xeb8]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00018
L0019  ldr      x0, [x0, #0xf20]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00241
L0022  ldr      x0, [x0, #0xe80]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00018
L0025  ldr      x0, [x0, #0xee8]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00018
L0028  ldr      x0, [x0, #0xef0]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00241
L0031  ldr      x0, [x0, #0xe88]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00018
L0034  ldr      x0, [x0, #0xf18]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00001
L0037  ldr      x0, [x0, #0x6a0]
L0038  bl       ext_00002
L0039  adrp     x0, ext_00001
L0040  ldr      x0, [x0, #0x6a8]
L0041  bl       ext_00002
L0042  adrp     x0, ext_00001
L0043  ldr      x0, [x0, #0x6b8]
L0044  bl       ext_00002
L0045  adrp     x0, ext_00001
L0046  ldr      x0, [x0, #0x6c8]
L0047  bl       ext_00002
L0048  mov      w8, #1
L0049  strb     w8, [x22, #0xf9c]
L0050  ldr      x0, [x23]
L0051  bl       ext_00004
L0052  ldr      x1, [x21]
L0053  mov      x21, x0
L0054  bl       ext_00055
L0055  ldr      x0, [x19, #0x98]
L0056  cbz      x0, L0233
L0057  adrp     x25, ext_00241
L0058  adrp     x26, ext_00001
L0059  adrp     x27, ext_00001
L0060  adrp     x28, ext_00001
L0061  adrp     x29, ext_00001
L0062  adrp     x24, ext_00018
L0063  ldr      x25, [x25, #0xe88]
L0064  ldr      x26, [x26, #0x6c8]
L0065  ldr      x27, [x27, #0x6a0]
L0066  ldr      x28, [x28, #0x6a8]
L0067  ldr      x29, [x29, #0x6b8]
L0068  ldr      x24, [x24, #0xeb8]
L0069  mov      w22, wzr
L0070  ldr      w8, [x0, #0x18]
L0071  cmp      w22, w8
L0072  b.ge     L0234
L0073  ldr      x2, [x25]
L0074  mov      w1, w22
L0075  bl       ext_00039
L0076  cbz      x0, L0230
L0077  ldr      x9, [x0]
L0078  ldr      x8, [x26]
L0079  mov      x23, x0
L0080  ldrb     w11, [x9, #0x130]
L0081  ldrb     w10, [x8, #0x130]
L0082  cmp      w11, w10
L0083  b.lo     L0116
L0084  ldr      x9, [x9, #0xc8]
L0085  add      x9, x9, x10, lsl #3
L0086  ldur     x9, [x9, #-8]
L0087  cmp      x9, x8
L0088  b.ne     L0116
L0089  mov      x0, x23
L0090  mov      w1, w20
L0091  mov      x2, xzr
L0092  bl       SkillXuliAnimTriggerInfo::ContainsTriggerId
L0093  tbz      w0, #0, L0116
L0094  cbz      x21, L0233
L0095  ldr      w10, [x21, #0x1c]
L0096  ldr      x1, [x23, #0x10]
L0097  ldr      x8, [x21, #0x10]
L0098  ldr      x9, [x24]
L0099  add      w10, w10, #1
L0100  str      w10, [x21, #0x1c]
L0101  cbz      x8, L0233
L0102  ldrsw    x10, [x21, #0x18]
L0103  ldr      w11, [x8, #0x18]
L0104  cmp      w10, w11
L0105  b.hs     L0111
L0106  add      w9, w10, #1
L0107  add      x8, x8, x10, lsl #3
L0108  str      w9, [x21, #0x18]
L0109  str      x1, [x8, #0x20]
L0110  b        L0116
L0111  ldr      x8, [x9, #0x20]
L0112  mov      x0, x21
L0113  ldr      x8, [x8, #0xc0]
L0114  ldr      x2, [x8, #0x70]
L0115  bl       ext_00075
L0116  ldr      x9, [x23]
L0117  ldr      x8, [x27]
L0118  ldrb     w11, [x9, #0x130]
L0119  ldrb     w10, [x8, #0x130]
L0120  cmp      w11, w10
L0121  b.lo     L0154
L0122  ldr      x9, [x9, #0xc8]
L0123  add      x9, x9, x10, lsl #3
L0124  ldur     x9, [x9, #-8]
L0125  cmp      x9, x8
L0126  b.ne     L0154
L0127  mov      x0, x23
L0128  mov      w1, w20
L0129  mov      x2, xzr
L0130  bl       Skill1AnimTriggerInfo::ContainsTriggerId
L0131  tbz      w0, #0, L0154
L0132  cbz      x21, L0233
L0133  ldr      w10, [x21, #0x1c]
L0134  ldr      x1, [x23, #0x10]
L0135  ldr      x8, [x21, #0x10]
L0136  ldr      x9, [x24]
L0137  add      w10, w10, #1
L0138  str      w10, [x21, #0x1c]
L0139  cbz      x8, L0233
L0140  ldrsw    x10, [x21, #0x18]
L0141  ldr      w11, [x8, #0x18]
L0142  cmp      w10, w11
L0143  b.hs     L0149
L0144  add      w9, w10, #1
L0145  add      x8, x8, x10, lsl #3
L0146  str      w9, [x21, #0x18]
L0147  str      x1, [x8, #0x20]
L0148  b        L0154
L0149  ldr      x8, [x9, #0x20]
L0150  mov      x0, x21
L0151  ldr      x8, [x8, #0xc0]
L0152  ldr      x2, [x8, #0x70]
L0153  bl       ext_00075
L0154  ldr      x9, [x23]
L0155  ldr      x8, [x28]
L0156  ldrb     w11, [x9, #0x130]
L0157  ldrb     w10, [x8, #0x130]
L0158  cmp      w11, w10
L0159  b.lo     L0192
L0160  ldr      x9, [x9, #0xc8]
L0161  add      x9, x9, x10, lsl #3
L0162  ldur     x9, [x9, #-8]
L0163  cmp      x9, x8
L0164  b.ne     L0192
L0165  mov      x0, x23
L0166  mov      w1, w20
L0167  mov      x2, xzr
L0168  bl       Skill2AnimTriggerInfo::ContainsTriggerId
L0169  tbz      w0, #0, L0192
L0170  cbz      x21, L0233
L0171  ldr      w10, [x21, #0x1c]
L0172  ldr      x1, [x23, #0x10]
L0173  ldr      x8, [x21, #0x10]
L0174  ldr      x9, [x24]
L0175  add      w10, w10, #1
L0176  str      w10, [x21, #0x1c]
L0177  cbz      x8, L0233
L0178  ldrsw    x10, [x21, #0x18]
L0179  ldr      w11, [x8, #0x18]
L0180  cmp      w10, w11
L0181  b.hs     L0187
L0182  add      w9, w10, #1
L0183  add      x8, x8, x10, lsl #3
L0184  str      w9, [x21, #0x18]
L0185  str      x1, [x8, #0x20]
L0186  b        L0192
L0187  ldr      x8, [x9, #0x20]
L0188  mov      x0, x21
L0189  ldr      x8, [x8, #0xc0]
L0190  ldr      x2, [x8, #0x70]
L0191  bl       ext_00075
L0192  ldr      x9, [x23]
L0193  ldr      x8, [x29]
L0194  ldrb     w11, [x9, #0x130]
L0195  ldrb     w10, [x8, #0x130]
L0196  cmp      w11, w10
L0197  b.lo     L0230
L0198  ldr      x9, [x9, #0xc8]
L0199  add      x9, x9, x10, lsl #3
L0200  ldur     x9, [x9, #-8]
L0201  cmp      x9, x8
L0202  b.ne     L0230
L0203  mov      x0, x23
L0204  mov      w1, w20
L0205  mov      x2, xzr
L0206  bl       Skill3AnimTriggerInfo::ContainsTriggerId
L0207  tbz      w0, #0, L0230
L0208  cbz      x21, L0233
L0209  ldr      w10, [x21, #0x1c]
L0210  ldr      x1, [x23, #0x10]
L0211  ldr      x8, [x21, #0x10]
L0212  ldr      x9, [x24]
L0213  add      w10, w10, #1
L0214  str      w10, [x21, #0x1c]
L0215  cbz      x8, L0233
L0216  ldrsw    x10, [x21, #0x18]
L0217  ldr      w11, [x8, #0x18]
L0218  cmp      w10, w11
L0219  b.hs     L0225
L0220  add      w9, w10, #1
L0221  add      x8, x8, x10, lsl #3
L0222  str      w9, [x21, #0x18]
L0223  str      x1, [x8, #0x20]
L0224  b        L0230
L0225  ldr      x8, [x9, #0x20]
L0226  mov      x0, x21
L0227  ldr      x8, [x8, #0xc0]
L0228  ldr      x2, [x8, #0x70]
L0229  bl       ext_00075
L0230  ldr      x0, [x19, #0x98]
L0231  add      w22, w22, #1
L0232  cbnz     x0, L0070
L0233  bl       ext_00011
L0234  cbz      x21, L0233
L0235  ldr      w8, [x21, #0x18]
L0236  cmp      w8, #1
L0237  b.lt     L0260
L0238  mov      x0, x19
L0239  mov      x1, xzr
L0240  bl       SkillElementHandle::get_Context
L0241  cbz      x0, L0233
L0242  ldr      x0, [x0, #0x30]
L0243  cbz      x0, L0233
L0244  ldr      w2, [x21, #0x18]
L0245  mov      w1, wzr
L0246  mov      x3, xzr
L0247  bl       TSRandom::Next
L0248  adrp     x8, ext_00018
L0249  ldr      x8, [x8, #0xef0]
L0250  mov      w1, w0
L0251  mov      x0, x21
L0252  ldp      x29, x30, [sp, #0x50]
L0253  ldr      x2, [x8]
L0254  ldp      x20, x19, [sp, #0x40]
L0255  ldp      x22, x21, [sp, #0x30]
L0256  ldp      x24, x23, [sp, #0x20]
L0257  ldp      x26, x25, [sp, #0x10]
L0258  ldp      x28, x27, [sp], #0x60
L0259  b        ext_00039
L0260  ldp      x29, x30, [sp, #0x50]
L0261  ldp      x20, x19, [sp, #0x40]
L0262  ldp      x22, x21, [sp, #0x30]
L0263  ldp      x24, x23, [sp, #0x20]
L0264  ldp      x26, x25, [sp, #0x10]
L0265  mov      x0, xzr
L0266  ldp      x28, x27, [sp], #0x60
L0267  ret

; 99866  SkillAnimationHandle::TriggerSelfEvent(eventId)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x21, ext_00001
L0005  ldrb     w8, [x22, #0xf9d]
L0006  ldr      x21, [x21, #0x698]
L0007  mov      w20, w1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0027
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0xb28]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00241
L0017  ldr      x0, [x0, #0xe80]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00241
L0020  ldr      x0, [x0, #0xe90]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00241
L0023  ldr      x0, [x0, #0xe98]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x22, #0xf9d]
L0027  ldr      x0, [x21]
L0028  ldr      x21, [x19, #0x78]
L0029  ldr      w8, [x0, #0xe0]
L0030  cbnz     w8, L0032
L0031  bl       ext_00016
L0032  mov      w0, wzr
L0033  mov      x1, xzr
L0034  bl       FP::op_Implicit
L0035  mov      x1, x0
L0036  mov      x0, x21
L0037  mov      x2, xzr
L0038  bl       FP::op_LessThanOrEqual
L0039  tbnz     w0, #0, L0102
L0040  mov      x0, x19
L0041  bl       SkillAnimationHandle::InitRepeatAnimInfo
L0042  ldr      x8, [x19, #0x98]
L0043  cbz      x8, L0106
L0044  ldr      w8, [x8, #0x18]
L0045  cmp      w8, #1
L0046  b.lt     L0102
L0047  mov      x0, x19
L0048  mov      w1, w20
L0049  bl       SkillAnimationHandle::GetRepeatSkillAnimName
L0050  str      x0, [x19, #0x88]
L0051  cbz      x0, L0102
L0052  ldr      x8, [x19, #0x18]
L0053  cbz      x8, L0106
L0054  ldr      x8, [x8, #0x198]
L0055  cbz      x8, L0106
L0056  ldr      x9, [x19, #0x68]
L0057  str      x9, [x8, #0x18]
L0058  ldr      x8, [x19, #0x18]
L0059  cbz      x8, L0106
L0060  ldr      x0, [x8, #0x198]
L0061  cbz      x0, L0106
L0062  ldr      x1, [x19, #0x88]
L0063  mov      x2, xzr
L0064  bl       ActorVisualRuntime::set_SkillAnimName
L0065  mov      x0, x19
L0066  mov      x1, xzr
L0067  bl       SkillElementHandle::get_Context
L0068  cbz      x0, L0106
L0069  ldr      x0, [x0, #0x58]
L0070  cbz      x0, L0106
L0071  add      x20, x19, #0x90
L0072  mov      x1, x20
L0073  mov      x2, xzr
L0074  bl       FTimerMgr::DestroyTimer
L0075  mov      x0, x19
L0076  mov      x1, xzr
L0077  bl       SkillElementHandle::get_Context
L0078  cbz      x0, L0106
L0079  adrp     x8, ext_00023
L0080  ldr      x8, [x8, #0xb28]
L0081  ldr      x22, [x0, #0x58]
L0082  adrp     x23, ext_00241
L0083  ldr      x21, [x19, #0x78]
L0084  ldr      x0, [x8]
L0085  ldr      x23, [x23, #0xe90]
L0086  bl       ext_00004
L0087  ldr      x2, [x23]
L0088  mov      x1, x19
L0089  mov      x3, xzr
L0090  mov      x23, x0
L0091  bl       ext_00024
L0092  cbz      x22, L0106
L0093  adrp     x8, ext_00241
L0094  ldr      x8, [x8, #0xe98]
L0095  mov      x0, x22
L0096  mov      x2, x21
L0097  mov      x3, x23
L0098  ldr      x1, [x8]
L0099  mov      x4, xzr
L0100  bl       FTimerMgr::CreateOnceTimer
L0101  str      x0, [x20]
L0102  ldp      x19, x30, [sp, #0x20]
L0103  ldp      x21, x20, [sp, #0x10]
L0104  ldp      x23, x22, [sp], #0x30
L0105  ret
L0106  bl       ext_00011

; 99867  SkillAnimationHandle::StopRepeatAnim()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x18]
L0002  cbz      x8, L0022
L0003  ldr      x8, [x8, #0x198]
L0004  cbz      x8, L0022
L0005  mov      x19, x0
L0006  ldr      x0, [x8, #0x20]
L0007  cbz      x0, L0020
L0008  ldr      x1, [x19, #0x88]
L0009  mov      x2, xzr
L0010  bl       ext_00328
L0011  tbz      w0, #0, L0020
L0012  ldr      x8, [x19, #0x18]
L0013  cbz      x8, L0022
L0014  ldr      x0, [x8, #0x198]
L0015  cbz      x0, L0022
L0016  mov      x1, xzr
L0017  mov      x2, xzr
L0018  ldp      x19, x30, [sp], #0x10
L0019  b        ActorVisualRuntime::set_SkillAnimName
L0020  ldp      x19, x30, [sp], #0x10
L0021  ret
L0022  bl       ext_00011

; 99868  SkillAnimationHandle::OnDestroy()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x1, xzr
L0002  mov      x19, x0
L0003  bl       SkillElementHandle::get_Context
L0004  cbz      x0, L0011
L0005  ldr      x0, [x0, #0x58]
L0006  cbz      x0, L0011
L0007  add      x1, x19, #0x90
L0008  mov      x2, xzr
L0009  ldp      x19, x30, [sp], #0x10
L0010  b        FTimerMgr::DestroyTimer
L0011  bl       ext_00011
