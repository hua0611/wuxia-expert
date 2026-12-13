; 99001  StatisticsAndTransformation::OnCreate()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xd98]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0021
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0xb28]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0x150]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00241
L0017  ldr      x0, [x0, #0x158]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0xd98]
L0021  ldr      x8, [x19, #0x18]
L0022  cbz      x8, L0104
L0023  ldr      x9, [x8, #0x18]
L0024  cbz      x9, L0104
L0025  ldr      w10, [x9, #0x18]
L0026  cbz      w10, L0105
L0027  ldr      x9, [x9, #0x20]
L0028  str      x9, [x19, #0x38]
L0029  ldr      x20, [x8, #0x18]
L0030  cbz      x20, L0104
L0031  adrp     x8, ext_00001
L0032  ldr      x8, [x8, #0x698]
L0033  ldr      x0, [x8]
L0034  ldr      w8, [x0, #0xe0]
L0035  cbnz     w8, L0037
L0036  bl       ext_00016
L0037  ldr      w8, [x20, #0x18]
L0038  cmp      w8, #1
L0039  b.ls     L0105
L0040  add      x0, x20, #0x28
L0041  mov      x1, xzr
L0042  bl       FP::AsInt
L0043  ldr      x8, [x19, #0x18]
L0044  str      w0, [x19, #0x48]
L0045  cbz      x8, L0104
L0046  ldr      x8, [x8, #0x18]
L0047  cbz      x8, L0104
L0048  ldr      w9, [x8, #0x18]
L0049  cmp      w9, #2
L0050  b.ls     L0105
L0051  add      x0, x8, #0x30
L0052  mov      x1, xzr
L0053  bl       FP::AsInt
L0054  ldr      x8, [x19, #0x18]
L0055  str      w0, [x19, #0x4c]
L0056  cbz      x8, L0104
L0057  ldr      x8, [x8, #0x18]
L0058  cbz      x8, L0104
L0059  ldr      w9, [x8, #0x18]
L0060  cmp      w9, #3
L0061  b.ls     L0105
L0062  ldr      x10, [x8, #0x38]
L0063  ldr      x9, [x19, #0x10]
L0064  ldr      x8, [x19, #0x78]
L0065  str      x10, [x19, #0x50]
L0066  cbz      x9, L0068
L0067  ldr      w9, [x9, #0x14]
L0068  cbz      x8, L0104
L0069  mov      x0, x19
L0070  str      w9, [x8, #0xa4]
L0071  bl       StatisticsAndTransformation::ResetStatisticsValue
L0072  mov      x0, x19
L0073  bl       StatisticsAndTransformation::RegisterEvent
L0074  mov      x0, x19
L0075  mov      x1, xzr
L0076  bl       BuffBaseFunc::get_Context
L0077  cbz      x0, L0104
L0078  adrp     x8, ext_00023
L0079  ldr      x8, [x8, #0xb28]
L0080  ldr      x21, [x0, #0x58]
L0081  adrp     x22, ext_00241
L0082  ldr      x20, [x19, #0x38]
L0083  ldr      x0, [x8]
L0084  ldr      x22, [x22, #0x150]
L0085  bl       ext_00004
L0086  ldr      x2, [x22]
L0087  mov      x1, x19
L0088  mov      x3, xzr
L0089  mov      x22, x0
L0090  bl       ext_00024
L0091  cbz      x21, L0104
L0092  adrp     x8, ext_00241
L0093  ldr      x8, [x8, #0x158]
L0094  add      x1, x19, #0x40
L0095  mov      x0, x21
L0096  mov      x3, x20
L0097  ldr      x2, [x8]
L0098  ldp      x19, x30, [sp, #0x20]
L0099  ldp      x21, x20, [sp, #0x10]
L0100  mov      x4, x22
L0101  mov      x5, xzr
L0102  ldr      x22, [sp], #0x30
L0103  b        FTimerMgr::CreateLoopTimer
L0104  bl       ext_00011
L0105  bl       ext_00012

; 99002  StatisticsAndTransformation::ResetStatisticsValue()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00001
L0004  ldrb     w8, [x20, #0xd99]
L0005  ldr      x21, [x21, #0xa50]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0xa50]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xd99]
L0013  ldr      x0, [x21]
L0014  ldr      w8, [x0, #0xe0]
L0015  cbnz     w8, L0017
L0016  bl       ext_00016
L0017  mov      w0, wzr
L0018  mov      x1, xzr
L0019  bl       Int128::op_Implicit
L0020  stp      x0, x1, [x19, #0x58]
L0021  mov      w0, wzr
L0022  mov      x1, xzr
L0023  bl       Int128::op_Implicit
L0024  stp      x0, x1, [x19, #0x68]
L0025  ldp      x19, x30, [sp, #0x10]
L0026  ldp      x21, x20, [sp], #0x20
L0027  ret

; 99003  StatisticsAndTransformation::RegisterEvent()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd9a]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0026
L0006  adrp     x0, ext_00184
L0007  ldr      x0, [x0, #0xa40]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0x160]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0x168]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00184
L0016  ldr      x0, [x0, #0xa48]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00241
L0019  ldr      x0, [x0, #0x170]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00241
L0022  ldr      x0, [x0, #0x178]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x20, #0xd9a]
L0026  ldr      w8, [x19, #0x48]
L0027  cmp      w8, #2
L0028  b.eq     L0056
L0029  cmp      w8, #1
L0030  b.ne     L0081
L0031  ldr      x8, [x19, #0x20]
L0032  cbz      x8, L0084
L0033  adrp     x9, ext_00184
L0034  ldr      x9, [x9, #0xa40]
L0035  adrp     x21, ext_00241
L0036  ldr      x20, [x8, #0x200]
L0037  ldr      x0, [x9]
L0038  ldr      x21, [x21, #0x170]
L0039  bl       ext_00004
L0040  ldr      x2, [x21]
L0041  mov      x1, x19
L0042  mov      x3, xzr
L0043  mov      x21, x0
L0044  bl       ext_00206
L0045  cbz      x20, L0084
L0046  adrp     x8, ext_00184
L0047  ldr      x8, [x8, #0xa48]
L0048  ldr      x3, [x19, #0x20]
L0049  ldp      x19, x30, [sp, #0x10]
L0050  mov      w1, #6
L0051  ldr      x4, [x8]
L0052  mov      x0, x20
L0053  mov      x2, x21
L0054  ldp      x21, x20, [sp], #0x20
L0055  b        ext_00207
L0056  ldr      x8, [x19, #0x20]
L0057  cbz      x8, L0084
L0058  adrp     x9, ext_00241
L0059  ldr      x9, [x9, #0x160]
L0060  adrp     x21, ext_00241
L0061  ldr      x20, [x8, #0x200]
L0062  ldr      x0, [x9]
L0063  ldr      x21, [x21, #0x178]
L0064  bl       ext_00004
L0065  ldr      x2, [x21]
L0066  mov      x1, x19
L0067  mov      x3, xzr
L0068  mov      x21, x0
L0069  bl       ext_00252
L0070  cbz      x20, L0084
L0071  adrp     x8, ext_00241
L0072  ldr      x8, [x8, #0x168]
L0073  ldr      x3, [x19, #0x20]
L0074  ldp      x19, x30, [sp, #0x10]
L0075  mov      w1, #5
L0076  ldr      x4, [x8]
L0077  mov      x0, x20
L0078  mov      x2, x21
L0079  ldp      x21, x20, [sp], #0x20
L0080  b        ext_00253
L0081  ldp      x19, x30, [sp, #0x10]
L0082  ldp      x21, x20, [sp], #0x20
L0083  ret
L0084  bl       ext_00011

; 99004  StatisticsAndTransformation::UnRegisterEvent()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd9b]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0026
L0006  adrp     x0, ext_00184
L0007  ldr      x0, [x0, #0xa40]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0x160]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0x180]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00184
L0016  ldr      x0, [x0, #0xa58]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00241
L0019  ldr      x0, [x0, #0x170]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00241
L0022  ldr      x0, [x0, #0x178]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x20, #0xd9b]
L0026  ldr      w8, [x19, #0x48]
L0027  cmp      w8, #2
L0028  b.eq     L0055
L0029  cmp      w8, #1
L0030  b.ne     L0079
L0031  ldr      x8, [x19, #0x20]
L0032  cbz      x8, L0082
L0033  adrp     x9, ext_00184
L0034  ldr      x9, [x9, #0xa40]
L0035  adrp     x21, ext_00241
L0036  ldr      x20, [x8, #0x200]
L0037  ldr      x0, [x9]
L0038  ldr      x21, [x21, #0x170]
L0039  bl       ext_00004
L0040  ldr      x2, [x21]
L0041  mov      x1, x19
L0042  mov      x3, xzr
L0043  mov      x21, x0
L0044  bl       ext_00206
L0045  cbz      x20, L0082
L0046  adrp     x8, ext_00184
L0047  ldr      x8, [x8, #0xa58]
L0048  ldp      x19, x30, [sp, #0x10]
L0049  mov      w1, #6
L0050  mov      x0, x20
L0051  ldr      x3, [x8]
L0052  mov      x2, x21
L0053  ldp      x21, x20, [sp], #0x20
L0054  b        ext_00208
L0055  ldr      x8, [x19, #0x20]
L0056  cbz      x8, L0082
L0057  adrp     x9, ext_00241
L0058  ldr      x9, [x9, #0x160]
L0059  adrp     x21, ext_00241
L0060  ldr      x20, [x8, #0x200]
L0061  ldr      x0, [x9]
L0062  ldr      x21, [x21, #0x178]
L0063  bl       ext_00004
L0064  ldr      x2, [x21]
L0065  mov      x1, x19
L0066  mov      x3, xzr
L0067  mov      x21, x0
L0068  bl       ext_00252
L0069  cbz      x20, L0082
L0070  adrp     x8, ext_00241
L0071  ldr      x8, [x8, #0x180]
L0072  ldp      x19, x30, [sp, #0x10]
L0073  mov      w1, #5
L0074  mov      x0, x20
L0075  ldr      x3, [x8]
L0076  mov      x2, x21
L0077  ldp      x21, x20, [sp], #0x20
L0078  b        ext_00254
L0079  ldp      x19, x30, [sp, #0x10]
L0080  ldp      x21, x20, [sp], #0x20
L0081  ret
L0082  bl       ext_00011

; 99005  StatisticsAndTransformation::OnActorHpChanged(changeHpValue)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00000
L0004  adrp     x22, ext_00001
L0005  ldrb     w8, [x23, #0xd9c]
L0006  ldr      x22, [x22, #0xa50]
L0007  mov      x20, x2
L0008  mov      x21, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0016
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xa50]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x23, #0xd9c]
L0016  ldr      x0, [x22]
L0017  ldr      w8, [x0, #0xe0]
L0018  cbnz     w8, L0020
L0019  bl       ext_00016
L0020  mov      w0, wzr
L0021  mov      x1, xzr
L0022  bl       Int128::op_Implicit
L0023  mov      x2, x0
L0024  mov      x3, x1
L0025  mov      x0, x21
L0026  mov      x1, x20
L0027  mov      x4, xzr
L0028  bl       Int128::op_GreaterThanOrEqual
L0029  tbnz     w0, #0, L0046
L0030  ldr      x0, [x22]
L0031  ldp      x23, x22, [x19, #0x58]
L0032  ldr      w8, [x0, #0xe0]
L0033  cbnz     w8, L0035
L0034  bl       ext_00016
L0035  mov      x0, x21
L0036  mov      x1, x20
L0037  mov      x2, xzr
L0038  bl       Int128::op_UnaryNegation
L0039  mov      x2, x0
L0040  mov      x3, x1
L0041  mov      x0, x23
L0042  mov      x1, x22
L0043  mov      x4, xzr
L0044  bl       Int128::op_Addition
L0045  stp      x0, x1, [x19, #0x58]
L0046  ldp      x19, x30, [sp, #0x20]
L0047  ldp      x21, x20, [sp, #0x10]
L0048  ldp      x23, x22, [sp], #0x30
L0049  ret

; 99006  StatisticsAndTransformation::OnActorShiledChanged(oldVal, newVal)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x25, ext_00000
L0005  adrp     x24, ext_00001
L0006  ldrb     w8, [x25, #0xd9d]
L0007  ldr      x24, [x24, #0xa50]
L0008  mov      x21, x4
L0009  mov      x23, x3
L0010  mov      x20, x2
L0011  mov      x22, x1
L0012  mov      x19, x0
L0013  tbnz     w8, #0, L0019
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xa50]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x25, #0xd9d]
L0019  ldr      x0, [x24]
L0020  ldr      w8, [x0, #0xe0]
L0021  cbnz     w8, L0023
L0022  bl       ext_00016
L0023  mov      x0, x23
L0024  mov      x1, x21
L0025  mov      x2, x22
L0026  mov      x3, x20
L0027  mov      x4, xzr
L0028  bl       Int128::op_Subtraction
L0029  mov      x20, x0
L0030  mov      x21, x1
L0031  mov      w0, wzr
L0032  mov      x1, xzr
L0033  bl       Int128::op_Implicit
L0034  mov      x2, x0
L0035  mov      x3, x1
L0036  mov      x0, x20
L0037  mov      x1, x21
L0038  mov      x4, xzr
L0039  bl       Int128::op_GreaterThanOrEqual
L0040  tbnz     w0, #0, L0057
L0041  ldr      x0, [x24]
L0042  ldp      x23, x22, [x19, #0x68]
L0043  ldr      w8, [x0, #0xe0]
L0044  cbnz     w8, L0046
L0045  bl       ext_00016
L0046  mov      x0, x20
L0047  mov      x1, x21
L0048  mov      x2, xzr
L0049  bl       Int128::op_UnaryNegation
L0050  mov      x2, x0
L0051  mov      x3, x1
L0052  mov      x0, x23
L0053  mov      x1, x22
L0054  mov      x4, xzr
L0055  bl       Int128::op_Addition
L0056  stp      x0, x1, [x19, #0x68]
L0057  ldp      x19, x30, [sp, #0x30]
L0058  ldp      x21, x20, [sp, #0x20]
L0059  ldp      x23, x22, [sp, #0x10]
L0060  ldp      x25, x24, [sp], #0x40
L0061  ret

; 99007  StatisticsAndTransformation::Transformation()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xd9e]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0xa50]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xd9e]
L0013  ldr      x0, [x19, #0x20]
L0014  cbz      x0, L0114
L0015  mov      x1, xzr
L0016  bl       ActorEntity::get_IsDied
L0017  tbnz     w0, #0, L0081
L0018  ldr      x8, [x19, #0x20]
L0019  cbz      x8, L0114
L0020  ldrb     w8, [x8, #0x89]
L0021  cbz      w8, L0081
L0022  adrp     x23, ext_00001
L0023  ldr      x23, [x23, #0xa50]
L0024  mov      x0, x19
L0025  bl       StatisticsAndTransformation::GetTargetValue
L0026  mov      x20, x0
L0027  ldr      x0, [x23]
L0028  ldr      x21, [x19, #0x50]
L0029  mov      x22, x1
L0030  ldr      w8, [x0, #0xe0]
L0031  cbnz     w8, L0033
L0032  bl       ext_00016
L0033  mov      x0, x20
L0034  mov      x1, x22
L0035  mov      x2, x21
L0036  mov      x3, xzr
L0037  bl       Int128::op_Multiply
L0038  mov      x21, x0
L0039  mov      x20, x1
L0040  mov      w0, wzr
L0041  mov      x1, xzr
L0042  bl       Int128::op_Implicit
L0043  mov      x2, x0
L0044  mov      x3, x1
L0045  mov      x0, x21
L0046  mov      x1, x20
L0047  mov      x4, xzr
L0048  bl       Int128::op_Inequality
L0049  tbz      w0, #0, L0108
L0050  ldr      w8, [x19, #0x4c]
L0051  cmp      w8, #2
L0052  b.eq     L0086
L0053  cmp      w8, #1
L0054  b.ne     L0108
L0055  ldr      x22, [x19, #0x78]
L0056  cbz      x22, L0114
L0057  mov      w8, #4
L0058  str      w8, [x22, #0x8c]
L0059  ldr      x0, [x23]
L0060  ldr      w8, [x0, #0xe0]
L0061  cbnz     w8, L0063
L0062  bl       ext_00016
L0063  mov      w0, wzr
L0064  mov      x1, xzr
L0065  bl       Int128::op_Implicit
L0066  stp      x0, x1, [x22, #0x68]
L0067  ldr      x22, [x19, #0x78]
L0068  mov      x0, x21
L0069  mov      x1, x20
L0070  mov      x2, xzr
L0071  bl       Int128::op_UnaryNegation
L0072  cbz      x22, L0114
L0073  stp      x0, x1, [x22, #0x10]
L0074  ldr      x0, [x19, #0x20]
L0075  ldp      x2, x3, [x19, #0x78]
L0076  ldr      x4, [x19, #0x88]
L0077  mov      x5, xzr
L0078  mov      x1, x0
L0079  bl       ActorEntityEventHelper::SendSkillImpacted
L0080  b        L0108
L0081  ldp      x19, x30, [sp, #0x30]
L0082  ldp      x21, x20, [sp, #0x20]
L0083  ldp      x23, x22, [sp, #0x10]
L0084  ldr      x24, [sp], #0x40
L0085  ret
L0086  ldr      x8, [x19, #0x20]
L0087  cbz      x8, L0114
L0088  ldr      x22, [x8, #0x188]
L0089  cbz      x22, L0114
L0090  ldr      x0, [x23]
L0091  ldp      x24, x23, [x22, #0x88]
L0092  ldr      w8, [x0, #0xe0]
L0093  cbnz     w8, L0095
L0094  bl       ext_00016
L0095  mov      x0, x24
L0096  mov      x1, x23
L0097  mov      x2, x21
L0098  mov      x3, x20
L0099  mov      x4, xzr
L0100  bl       Int128::op_Addition
L0101  mov      x2, x0
L0102  mov      x3, x1
L0103  mov      x0, x22
L0104  mov      x1, x2
L0105  mov      x2, x3
L0106  mov      x3, xzr
L0107  bl       ActorData::set_Shield
L0108  mov      x0, x19
L0109  ldp      x19, x30, [sp, #0x30]
L0110  ldp      x21, x20, [sp, #0x20]
L0111  ldp      x23, x22, [sp, #0x10]
L0112  ldr      x24, [sp], #0x40
L0113  b        StatisticsAndTransformation::ResetStatisticsValue
L0114  bl       ext_00011

; 99008  StatisticsAndTransformation::GetTargetValue()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd9f]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xa50]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xd9f]
L0011  ldr      w8, [x19, #0x48]
L0012  cmp      w8, #2
L0013  b.eq     L0018
L0014  cmp      w8, #1
L0015  b.ne     L0020
L0016  ldp      x0, x1, [x19, #0x58]
L0017  b        L0029
L0018  ldp      x0, x1, [x19, #0x68]
L0019  b        L0029
L0020  adrp     x8, ext_00001
L0021  ldr      x8, [x8, #0xa50]
L0022  ldr      x0, [x8]
L0023  ldr      w8, [x0, #0xe0]
L0024  cbnz     w8, L0026
L0025  bl       ext_00016
L0026  mov      w0, wzr
L0027  mov      x1, xzr
L0028  bl       Int128::op_Implicit
L0029  ldp      x19, x30, [sp, #0x10]
L0030  ldr      x20, [sp], #0x20
L0031  ret

; 99009  StatisticsAndTransformation::OnDestroy()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x1, xzr
L0002  mov      x19, x0
L0003  bl       BuffBaseFunc::get_Context
L0004  cbz      x0, L0013
L0005  ldr      x0, [x0, #0x58]
L0006  cbz      x0, L0013
L0007  add      x1, x19, #0x40
L0008  mov      x2, xzr
L0009  bl       FTimerMgr::DestroyTimer
L0010  mov      x0, x19
L0011  ldp      x19, x30, [sp], #0x10
L0012  b        StatisticsAndTransformation::UnRegisterEvent
L0013  bl       ext_00011

; 99010  StatisticsAndTransformation::.ctor()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x23, ext_00184
L0005  adrp     x22, ext_00001
L0006  adrp     x21, ext_00184
L0007  ldrb     w8, [x20, #0xda0]
L0008  ldr      x23, [x23, #0x950]
L0009  ldr      x22, [x22, #0x7b0]
L0010  ldr      x21, [x21, #0x988]
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0024
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0x950]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x7b0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00184
L0020  ldr      x0, [x0, #0x988]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x20, #0xda0]
L0024  ldr      x0, [x23]
L0025  bl       ext_00004
L0026  mov      x1, xzr
L0027  mov      x20, x0
L0028  bl       DamageInfo::.ctor
L0029  str      x20, [x19, #0x78]
L0030  ldr      x0, [x22]
L0031  bl       ext_00004
L0032  mov      x1, xzr
L0033  mov      x20, x0
L0034  bl       SkillImpactData::.ctor
L0035  str      x20, [x19, #0x80]
L0036  ldr      x0, [x21]
L0037  bl       ext_00004
L0038  mov      x1, xzr
L0039  mov      x20, x0
L0040  bl       SkillImpactSource::.ctor
L0041  str      x20, [x19, #0x88]
L0042  mov      x0, x19
L0043  ldp      x19, x30, [sp, #0x20]
L0044  ldp      x21, x20, [sp, #0x10]
L0045  mov      x1, xzr
L0046  ldp      x23, x22, [sp], #0x30
L0047  b        BuffBaseFunc::.ctor
