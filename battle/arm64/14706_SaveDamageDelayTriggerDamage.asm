; 98983  SaveDamageDelayTriggerDamage::OnCreate()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd8a]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xd8a]
L0011  ldr      x8, [x19, #0x18]
L0012  cbz      x8, L0069
L0013  ldr      x8, [x8, #0x18]
L0014  cbz      x8, L0069
L0015  ldr      w9, [x8, #0x18]
L0016  cbz      w9, L0070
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
L0033  cbz      x8, L0069
L0034  ldr      x8, [x8, #0x18]
L0035  cbz      x8, L0069
L0036  ldr      w9, [x8, #0x18]
L0037  cmp      w9, #1
L0038  b.ls     L0070
L0039  ldr      x20, [x8, #0x28]
L0040  mov      w0, #0x2710
L0041  mov      x1, xzr
L0042  bl       FP::op_Implicit
L0043  mov      x1, x0
L0044  mov      x0, x20
L0045  mov      x2, xzr
L0046  bl       FP::op_Division
L0047  ldr      x8, [x19, #0x18]
L0048  str      x0, [x19, #0x40]
L0049  cbz      x8, L0069
L0050  ldr      x9, [x8, #0x18]
L0051  cbz      x9, L0069
L0052  ldr      w10, [x9, #0x18]
L0053  cmp      w10, #2
L0054  b.ls     L0070
L0055  ldr      x9, [x9, #0x30]
L0056  str      x9, [x19, #0x48]
L0057  ldr      x8, [x8, #0x18]
L0058  cbz      x8, L0069
L0059  ldr      w9, [x8, #0x18]
L0060  cmp      w9, #3
L0061  b.ls     L0070
L0062  add      x0, x8, #0x38
L0063  mov      x1, xzr
L0064  bl       FP::AsInt
L0065  str      w0, [x19, #0x50]
L0066  ldp      x19, x30, [sp, #0x10]
L0067  ldr      x20, [sp], #0x20
L0068  ret
L0069  bl       ext_00011
L0070  bl       ext_00012

; 98984  SaveDamageDelayTriggerDamage::ProcessSaveDamage(damageInfo)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xd8b]
L0006  mov      x20, x1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0026
L0009  adrp     x0, ext_00023
L0010  ldr      x0, [x0, #0xb28]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xa50]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00241
L0019  ldr      x0, [x0, #0xe0]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00241
L0022  ldr      x0, [x0, #0xe8]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x21, #0xd8b]
L0026  mov      x0, x19
L0027  mov      x1, xzr
L0028  bl       BuffBaseFunc::get_Context
L0029  cbz      x0, L0154
L0030  ldr      x0, [x0, #0x30]
L0031  cbz      x0, L0154
L0032  adrp     x24, ext_00001
L0033  ldr      x24, [x24, #0x698]
L0034  mov      x1, xzr
L0035  bl       TSRandom::Next01
L0036  ldr      x8, [x24]
L0037  ldr      x22, [x19, #0x38]
L0038  mov      x21, x0
L0039  ldr      w9, [x8, #0xe0]
L0040  cbnz     w9, L0043
L0041  mov      x0, x8
L0042  bl       ext_00016
L0043  mov      x0, x22
L0044  mov      x1, x21
L0045  mov      x2, xzr
L0046  bl       FP::op_GreaterThanOrEqual
L0047  tbz      w0, #0, L0148
L0048  cbz      x20, L0154
L0049  adrp     x8, ext_00001
L0050  ldr      x8, [x8, #0xa50]
L0051  ldp      x23, x21, [x20, #0x10]
L0052  ldr      x22, [x19, #0x40]
L0053  ldr      x0, [x8]
L0054  ldr      w8, [x0, #0xe0]
L0055  cbnz     w8, L0057
L0056  bl       ext_00016
L0057  mov      x0, x23
L0058  mov      x1, x21
L0059  mov      x2, x22
L0060  mov      x3, xzr
L0061  bl       Int128::op_Multiply
L0062  mov      x21, x0
L0063  ldp      x0, x8, [x19, #0x58]
L0064  mov      x22, x1
L0065  mov      x2, x21
L0066  mov      x3, x22
L0067  mov      x1, x8
L0068  mov      x4, xzr
L0069  bl       Int128::op_Addition
L0070  stp      x0, x1, [x19, #0x58]
L0071  ldp      x0, x1, [x20, #0x10]
L0072  mov      x2, x21
L0073  mov      x3, x22
L0074  mov      x4, xzr
L0075  bl       Int128::op_Subtraction
L0076  stp      x0, x1, [x20, #0x10]
L0077  mov      x0, x19
L0078  mov      x1, xzr
L0079  bl       BuffBaseFunc::get_Context
L0080  cbz      x0, L0154
L0081  ldr      x8, [x24]
L0082  ldr      x20, [x0, #0x20]
L0083  ldr      x21, [x19, #0x68]
L0084  ldr      w9, [x8, #0xe0]
L0085  cbnz     w9, L0088
L0086  mov      x0, x8
L0087  bl       ext_00016
L0088  mov      x0, x20
L0089  mov      x1, x21
L0090  mov      x2, xzr
L0091  bl       FP::op_GreaterThan
L0092  tbz      w0, #0, L0146
L0093  mov      x0, x19
L0094  mov      x1, xzr
L0095  bl       BuffBaseFunc::get_Context
L0096  cbz      x0, L0154
L0097  ldr      x8, [x24]
L0098  ldr      x20, [x0, #0x20]
L0099  ldr      x21, [x19, #0x48]
L0100  ldr      w9, [x8, #0xe0]
L0101  cbnz     w9, L0104
L0102  mov      x0, x8
L0103  bl       ext_00016
L0104  mov      x0, x20
L0105  mov      x1, x21
L0106  mov      x2, xzr
L0107  bl       FP::op_Addition
L0108  str      x0, [x19, #0x68]
L0109  mov      x0, x19
L0110  mov      x1, xzr
L0111  bl       BuffBaseFunc::get_Context
L0112  cbz      x0, L0154
L0113  ldr      x0, [x0, #0x58]
L0114  cbz      x0, L0154
L0115  add      x20, x19, #0x70
L0116  mov      x1, x20
L0117  mov      x2, xzr
L0118  bl       FTimerMgr::DestroyTimer
L0119  mov      x0, x19
L0120  mov      x1, xzr
L0121  bl       BuffBaseFunc::get_Context
L0122  cbz      x0, L0154
L0123  adrp     x8, ext_00023
L0124  ldr      x8, [x8, #0xb28]
L0125  ldr      x22, [x0, #0x58]
L0126  adrp     x23, ext_00241
L0127  ldr      x21, [x19, #0x48]
L0128  ldr      x0, [x8]
L0129  ldr      x23, [x23, #0xe0]
L0130  bl       ext_00004
L0131  ldr      x2, [x23]
L0132  mov      x1, x19
L0133  mov      x3, xzr
L0134  mov      x23, x0
L0135  bl       ext_00024
L0136  cbz      x22, L0154
L0137  adrp     x8, ext_00241
L0138  ldr      x8, [x8, #0xe8]
L0139  mov      x0, x22
L0140  mov      x2, x21
L0141  mov      x3, x23
L0142  ldr      x1, [x8]
L0143  mov      x4, xzr
L0144  bl       FTimerMgr::CreateOnceTimer
L0145  str      x0, [x20]
L0146  mov      w0, #1
L0147  b        L0149
L0148  mov      w0, wzr
L0149  ldp      x19, x30, [sp, #0x30]
L0150  ldp      x21, x20, [sp, #0x20]
L0151  ldp      x23, x22, [sp, #0x10]
L0152  ldr      x24, [sp], #0x40
L0153  ret
L0154  bl       ext_00011

; 98985  SaveDamageDelayTriggerDamage::TriggerRemainDamage()
L0000  sub      sp, sp, #0x30
L0001  str      x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xd8c]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xa50]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xd8c]
L0012  ldr      x8, [x19, #0x20]
L0013  cbz      x8, L0052
L0014  ldrb     w8, [x8, #0x89]
L0015  cbz      w8, L0048
L0016  ldr      x8, [x19, #0x88]
L0017  ldur     q0, [x19, #0x58]
L0018  str      q0, [sp]
L0019  cbz      x8, L0052
L0020  ldr      q0, [sp]
L0021  str      q0, [x8, #0x10]
L0022  ldr      x2, [x19, #0x88]
L0023  cbz      x2, L0052
L0024  mov      w8, #4
L0025  str      w8, [x2, #0x8c]
L0026  ldr      w8, [x19, #0x50]
L0027  mov      x5, xzr
L0028  str      w8, [x2, #0x90]
L0029  ldp      x0, x1, [x19, #0x20]
L0030  ldp      x3, x4, [x19, #0x78]
L0031  bl       ActorEntityEventHelper::SendSkillImpacted
L0032  mov      x0, x19
L0033  mov      x1, xzr
L0034  bl       BuffBaseFunc::get_Context
L0035  cbz      x0, L0052
L0036  ldr      x8, [x0, #0x20]
L0037  adrp     x9, ext_00001
L0038  ldr      x9, [x9, #0xa50]
L0039  str      x8, [x19, #0x68]
L0040  ldr      x0, [x9]
L0041  ldr      w8, [x0, #0xe0]
L0042  cbnz     w8, L0044
L0043  bl       ext_00016
L0044  mov      w0, wzr
L0045  mov      x1, xzr
L0046  bl       Int128::op_Implicit
L0047  stp      x0, x1, [x19, #0x58]
L0048  ldp      x19, x30, [sp, #0x20]
L0049  ldr      x20, [sp, #0x10]
L0050  add      sp, sp, #0x30
L0051  ret
L0052  bl       ext_00011

; 98986  SaveDamageDelayTriggerDamage::OnDestroy()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x1, xzr
L0002  mov      x19, x0
L0003  bl       BuffBaseFunc::OnDestroy
L0004  mov      x0, x19
L0005  mov      x1, xzr
L0006  bl       BuffBaseFunc::get_Context
L0007  cbz      x0, L0014
L0008  ldr      x0, [x0, #0x58]
L0009  cbz      x0, L0014
L0010  add      x1, x19, #0x70
L0011  mov      x2, xzr
L0012  ldp      x19, x30, [sp], #0x10
L0013  b        FTimerMgr::DestroyTimer
L0014  bl       ext_00011

; 98987  SaveDamageDelayTriggerDamage::.ctor()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x20, ext_00001
L0005  ldrb     w8, [x21, #0xd8d]
L0006  ldr      x20, [x20, #0xa50]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0026
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0x950]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xa50]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x7b0]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00184
L0022  ldr      x0, [x0, #0x988]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x21, #0xd8d]
L0026  ldr      x0, [x20]
L0027  adrp     x23, ext_00001
L0028  ldr      w8, [x0, #0xe0]
L0029  ldr      x23, [x23, #0x698]
L0030  cbnz     w8, L0032
L0031  bl       ext_00016
L0032  adrp     x20, ext_00001
L0033  adrp     x22, ext_00184
L0034  adrp     x21, ext_00184
L0035  ldr      x20, [x20, #0x7b0]
L0036  ldr      x22, [x22, #0x988]
L0037  ldr      x21, [x21, #0x950]
L0038  mov      w0, wzr
L0039  mov      x1, xzr
L0040  bl       Int128::op_Implicit
L0041  stp      x0, x1, [x19, #0x58]
L0042  ldr      x0, [x23]
L0043  ldr      w8, [x0, #0xe0]
L0044  cbnz     w8, L0047
L0045  bl       ext_00016
L0046  ldr      x0, [x23]
L0047  ldr      x8, [x0, #0xb8]
L0048  ldr      x8, [x8, #0x30]
L0049  str      x8, [x19, #0x68]
L0050  ldr      x0, [x20]
L0051  bl       ext_00004
L0052  mov      x1, xzr
L0053  mov      x20, x0
L0054  bl       SkillImpactData::.ctor
L0055  str      x20, [x19, #0x78]
L0056  ldr      x0, [x22]
L0057  bl       ext_00004
L0058  mov      x1, xzr
L0059  mov      x20, x0
L0060  bl       SkillImpactSource::.ctor
L0061  str      x20, [x19, #0x80]
L0062  ldr      x0, [x21]
L0063  bl       ext_00004
L0064  mov      x1, xzr
L0065  mov      x20, x0
L0066  bl       DamageInfo::.ctor
L0067  str      x20, [x19, #0x88]
L0068  mov      x0, x19
L0069  ldp      x19, x30, [sp, #0x20]
L0070  ldp      x21, x20, [sp, #0x10]
L0071  mov      x1, xzr
L0072  ldp      x23, x22, [sp], #0x30
L0073  b        BuffBaseFunc::.ctor
