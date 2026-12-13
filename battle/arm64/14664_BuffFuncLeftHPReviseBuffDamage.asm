; 98840  BuffFuncLeftHPReviseBuffDamage::OnCreate()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd23]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xd23]
L0011  ldr      x8, [x19, #0x18]
L0012  cbz      x8, L0112
L0013  ldr      x20, [x8, #0x18]
L0014  cbz      x20, L0112
L0015  adrp     x8, ext_00001
L0016  ldr      x8, [x8, #0x698]
L0017  ldr      x0, [x8]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0021
L0020  bl       ext_00016
L0021  ldr      w8, [x20, #0x18]
L0022  cbz      w8, L0113
L0023  add      x0, x20, #0x20
L0024  mov      x1, xzr
L0025  bl       FP::AsInt
L0026  ldr      x8, [x19, #0x18]
L0027  str      w0, [x19, #0x38]
L0028  cbz      x8, L0112
L0029  ldr      x8, [x8, #0x18]
L0030  cbz      x8, L0112
L0031  ldr      w9, [x8, #0x18]
L0032  cmp      w9, #1
L0033  b.ls     L0113
L0034  add      x0, x8, #0x28
L0035  mov      x1, xzr
L0036  bl       FP::AsInt
L0037  ldr      x8, [x19, #0x18]
L0038  str      w0, [x19, #0x3c]
L0039  cbz      x8, L0112
L0040  ldr      x8, [x8, #0x18]
L0041  cbz      x8, L0112
L0042  ldr      w9, [x8, #0x18]
L0043  cmp      w9, #2
L0044  b.ls     L0113
L0045  add      x0, x8, #0x30
L0046  mov      x1, xzr
L0047  bl       FP::AsInt
L0048  ldr      x8, [x19, #0x18]
L0049  str      w0, [x19, #0x40]
L0050  cbz      x8, L0112
L0051  ldr      x8, [x8, #0x18]
L0052  cbz      x8, L0112
L0053  ldr      w9, [x8, #0x18]
L0054  cmp      w9, #3
L0055  b.ls     L0113
L0056  ldr      x20, [x8, #0x38]
L0057  mov      w0, #0x2710
L0058  mov      x1, xzr
L0059  bl       FP::op_Implicit
L0060  mov      x1, x0
L0061  mov      x0, x20
L0062  mov      x2, xzr
L0063  bl       FP::op_Division
L0064  ldr      x8, [x19, #0x18]
L0065  str      x0, [x19, #0x48]
L0066  cbz      x8, L0112
L0067  ldr      x8, [x8, #0x18]
L0068  cbz      x8, L0112
L0069  ldr      w9, [x8, #0x18]
L0070  cmp      w9, #4
L0071  b.ls     L0113
L0072  ldr      x20, [x8, #0x40]
L0073  mov      w0, #0x2710
L0074  mov      x1, xzr
L0075  bl       FP::op_Implicit
L0076  mov      x1, x0
L0077  mov      x0, x20
L0078  mov      x2, xzr
L0079  bl       FP::op_Division
L0080  ldr      x8, [x19, #0x18]
L0081  str      x0, [x19, #0x50]
L0082  cbz      x8, L0112
L0083  ldr      x8, [x8, #0x18]
L0084  cbz      x8, L0112
L0085  ldr      w9, [x8, #0x18]
L0086  cmp      w9, #5
L0087  b.ls     L0113
L0088  ldr      x0, [x8, #0x48]
L0089  mov      x1, xzr
L0090  bl       FP::op_Explicit
L0091  ldr      x8, [x19, #0x18]
L0092  str      w0, [x19, #0x58]
L0093  cbz      x8, L0112
L0094  ldr      x8, [x8, #0x18]
L0095  cbz      x8, L0112
L0096  ldr      w9, [x8, #0x18]
L0097  cmp      w9, #6
L0098  b.ls     L0113
L0099  ldr      x20, [x8, #0x50]
L0100  mov      w0, wzr
L0101  mov      x1, xzr
L0102  bl       FP::op_Implicit
L0103  mov      x1, x0
L0104  mov      x0, x20
L0105  mov      x2, xzr
L0106  bl       FP::op_GreaterThan
L0107  and      w8, w0, #1
L0108  strb     w8, [x19, #0x5c]
L0109  ldp      x19, x30, [sp, #0x10]
L0110  ldr      x20, [sp], #0x20
L0111  ret
L0112  bl       ext_00011
L0113  bl       ext_00012

; 98841  BuffFuncLeftHPReviseBuffDamage::ProcessBuffDotCasterLeftHpReviseDamage(damageInfo, impactType, buffID)
L0000  ldr      w8, [x0, #0x38]
L0001  cmp      w8, #1
L0002  b.ne     L0004
L0003  b        BuffFuncLeftHPReviseBuffDamage::CommonHandle
L0004  ret

; 98842  BuffFuncLeftHPReviseBuffDamage::ProcessBuffDotOwnerLeftHpReviseDamage(damageInfo, impactType, buffID)
L0000  ldr      w8, [x0, #0x38]
L0001  cmp      w8, #2
L0002  b.ne     L0004
L0003  b        BuffFuncLeftHPReviseBuffDamage::CommonHandle
L0004  ret

; 98843  BuffFuncLeftHPReviseBuffDamage::CommonHandle(damageInfo, impactType, buffID)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00000
L0004  ldrb     w8, [x23, #0xd24]
L0005  mov      w22, w3
L0006  mov      w21, w2
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00184
L0011  ldr      x0, [x0, #0x9a0]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x23, #0xd24]
L0015  ldrb     w8, [x20, #0x5c]
L0016  cbz      w8, L0031
L0017  adrp     x8, ext_00184
L0018  ldr      x8, [x8, #0x9a0]
L0019  ldr      x0, [x8]
L0020  bl       ext_00030
L0021  cbz      x0, L0066
L0022  mov      w1, w22
L0023  mov      x2, xzr
L0024  bl       BuffConfigMgr::GetBuffConfig
L0025  cbz      x0, L0031
L0026  ldr      x8, [x0, #0x10]
L0027  cbz      x8, L0031
L0028  ldrb     w8, [x8, #0x16]
L0029  cmp      w8, #3
L0030  b.eq     L0035
L0031  ldr      w8, [x20, #0x58]
L0032  cbz      w8, L0039
L0033  cmp      w8, w22
L0034  b.eq     L0039
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldp      x23, x22, [sp], #0x30
L0038  ret
L0039  cmp      w21, #4
L0040  b.eq     L0056
L0041  cmp      w21, #9
L0042  b.eq     L0049
L0043  cmp      w21, #6
L0044  b.ne     L0035
L0045  ldr      w8, [x20, #0x3c]
L0046  cmp      w8, #1
L0047  b.ne     L0035
L0048  b        L0059
L0049  ldr      w8, [x20, #0x3c]
L0050  cmp      w8, #3
L0051  b.ne     L0035
L0052  mov      w2, #1
L0053  mov      x0, x20
L0054  mov      x1, x19
L0055  b        L0062
L0056  ldr      w8, [x20, #0x3c]
L0057  cmp      w8, #2
L0058  b.ne     L0035
L0059  mov      x0, x20
L0060  mov      x1, x19
L0061  mov      w2, wzr
L0062  ldp      x19, x30, [sp, #0x20]
L0063  ldp      x21, x20, [sp, #0x10]
L0064  ldp      x23, x22, [sp], #0x30
L0065  b        BuffFuncLeftHPReviseBuffDamage::ReviseDamage
L0066  bl       ext_00011

; 98844  BuffFuncLeftHPReviseBuffDamage::ReviseDamage(damageInfo, isShield)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x22, ext_00000
L0006  ldrb     w8, [x22, #0xd25]
L0007  mov      w21, w2
L0008  mov      x19, x1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xa50]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x22, #0xd25]
L0019  ldr      x8, [x20, #0x20]
L0020  cbz      x8, L0104
L0021  ldr      x8, [x8, #0x188]
L0022  cbz      x8, L0104
L0023  ldr      w9, [x20, #0x40]
L0024  adrp     x24, ext_00001
L0025  ldr      x22, [x8, #0x50]
L0026  ldr      x24, [x24, #0x698]
L0027  cmp      w9, #2
L0028  b.eq     L0039
L0029  cmp      w9, #1
L0030  b.ne     L0102
L0031  ldr      x0, [x24]
L0032  ldr      x23, [x20, #0x48]
L0033  ldr      w8, [x0, #0xe0]
L0034  cbnz     w8, L0036
L0035  bl       ext_00016
L0036  mov      x0, x22
L0037  mov      x1, x23
L0038  b        L0050
L0039  ldr      x0, [x24]
L0040  ldr      w8, [x0, #0xe0]
L0041  cbnz     w8, L0043
L0042  bl       ext_00016
L0043  mov      w0, #1
L0044  mov      x1, xzr
L0045  bl       FP::op_Implicit
L0046  mov      x1, x22
L0047  mov      x2, xzr
L0048  bl       FP::op_Subtraction
L0049  ldr      x1, [x20, #0x48]
L0050  mov      x2, xzr
L0051  bl       FP::op_Division
L0052  mov      x1, xzr
L0053  bl       FP::op_Explicit
L0054  mov      x23, x0
L0055  cbz      x19, L0104
L0056  adrp     x26, ext_00001
L0057  ldr      x26, [x26, #0xa50]
L0058  tbz      w21, #0, L0061
L0059  ldr      x21, [x19, #0x68]!
L0060  b        L0062
L0061  ldr      x21, [x19, #0x10]!
L0062  mov      x25, x19
L0063  ldr      x22, [x25, #8]!
L0064  ldr      x0, [x24]
L0065  ldr      w8, [x0, #0xe0]
L0066  cbnz     w8, L0069
L0067  bl       ext_00016
L0068  ldr      x0, [x24]
L0069  ldr      x8, [x0, #0xb8]
L0070  ldr      x20, [x20, #0x50]
L0071  mov      w0, w23
L0072  mov      x1, xzr
L0073  ldr      x24, [x8, #0x18]
L0074  bl       FP::op_Implicit
L0075  mov      x1, x0
L0076  mov      x0, x20
L0077  mov      x2, xzr
L0078  bl       FP::op_Multiply
L0079  mov      x1, x0
L0080  mov      x0, x24
L0081  mov      x2, xzr
L0082  bl       FP::op_Addition
L0083  ldr      x8, [x26]
L0084  mov      x20, x0
L0085  ldr      w9, [x8, #0xe0]
L0086  cbnz     w9, L0089
L0087  mov      x0, x8
L0088  bl       ext_00016
L0089  mov      x0, x21
L0090  mov      x1, x22
L0091  mov      x2, x20
L0092  mov      x3, xzr
L0093  bl       Int128::op_Multiply
L0094  str      x0, [x19]
L0095  str      x1, [x25]
L0096  ldp      x19, x30, [sp, #0x40]
L0097  ldp      x21, x20, [sp, #0x30]
L0098  ldp      x23, x22, [sp, #0x20]
L0099  ldp      x25, x24, [sp, #0x10]
L0100  ldr      x26, [sp], #0x50
L0101  ret
L0102  mov      w23, wzr
L0103  cbnz     x19, L0056
L0104  bl       ext_00011

; 98845  BuffFuncLeftHPReviseBuffDamage::.ctor()
L0000  mov      x1, xzr
L0001  b        BuffBaseFunc::.ctor
