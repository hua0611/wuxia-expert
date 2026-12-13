; 99809  SkillPlayData::get_Context()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x70]
L0002  cbz      x8, L0006
L0003  ldr      x0, [x8, #0x10]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 99810  SkillPlayData::set_Status(value)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      w8, [x0, #0x2c]
L0002  cmp      w8, w1
L0003  b.eq     L0013
L0004  cmp      w1, #2
L0005  str      w1, [x0, #0x2c]
L0006  b.ne     L0013
L0007  ldr      x8, [x0, #0x70]
L0008  cbz      x8, L0015
L0009  ldr      x8, [x8, #0x10]
L0010  cbz      x8, L0015
L0011  ldr      x8, [x8, #0x20]
L0012  str      x8, [x0, #0x50]
L0013  ldr      x30, [sp], #0x10
L0014  ret
L0015  bl       ext_00011

; 99811  SkillPlayData::get_Status()
L0000  ldr      w0, [x0, #0x2c]
L0001  ret

; 99812  SkillPlayData::get_IsFrontStatus()
L0000  ldr      w8, [x0, #0x2c]
L0001  cmp      w8, #1
L0002  cset     w0, eq
L0003  ret

; 99813  SkillPlayData::get_IsRunningStatus()
L0000  ldr      w8, [x0, #0x2c]
L0001  sub      w8, w8, #1
L0002  cmp      w8, #2
L0003  cset     w0, lo
L0004  ret

; 99814  SkillPlayData::get_CasterActor()
L0000  ldr      x0, [x0, #0x70]
L0001  ret

; 99815  SkillPlayData::set_CasterActor(value)
L0000  str      x30, [sp, #-0x10]!
L0001  str      x1, [x0, #0x70]
L0002  cbz      x1, L0007
L0003  ldr      x8, [x1, #0x228]
L0004  str      x8, [x0, #0x78]
L0005  ldr      x30, [sp], #0x10
L0006  ret
L0007  bl       ext_00011

; 99816  SkillPlayData::InitFromPool()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xf77]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0xe08]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x688]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xf77]
L0017  adrp     x8, ext_00001
L0018  ldr      x8, [x8, #0x698]
L0019  ldr      w9, [x19, #0x2c]
L0020  mov      w10, #1
L0021  strb     wzr, [x19, #0x30]
L0022  str      xzr, [x19, #0x10]
L0023  str      w10, [x19, #0x1c]
L0024  stp      xzr, xzr, [x19, #0x38]
L0025  cbz      w9, L0027
L0026  str      wzr, [x19, #0x2c]
L0027  ldr      x0, [x8]
L0028  ldr      w8, [x0, #0xe0]
L0029  cbnz     w8, L0031
L0030  bl       ext_00016
L0031  mov      w0, wzr
L0032  mov      x1, xzr
L0033  bl       FP::op_Implicit
L0034  str      x0, [x19, #0x48]
L0035  mov      w0, wzr
L0036  mov      x1, xzr
L0037  bl       FP::op_Implicit
L0038  ldr      x8, [x19, #0x60]
L0039  str      x0, [x19, #0x50]
L0040  cbz      x8, L0084
L0041  ldp      w2, w9, [x8, #0x18]
L0042  adrp     x20, ext_00001
L0043  ldr      x20, [x20, #0x688]
L0044  add      w9, w9, #1
L0045  cmp      w2, #1
L0046  stp      wzr, w9, [x8, #0x18]
L0047  b.lt     L0052
L0048  ldr      x0, [x8, #0x10]
L0049  mov      w1, wzr
L0050  mov      x3, xzr
L0051  bl       ext_00059
L0052  str      wzr, [x19, #0x68]
L0053  stp      xzr, xzr, [x19, #0x70]
L0054  strb     wzr, [x19, #0x80]
L0055  ldr      x0, [x20]
L0056  ldr      w8, [x0, #0xe0]
L0057  cbnz     w8, L0060
L0058  bl       ext_00016
L0059  ldr      x0, [x20]
L0060  ldr      x8, [x0, #0xb8]
L0061  ldur     q0, [x8, #0x38]
L0062  ldr      x8, [x8, #0x48]
L0063  strb     wzr, [x19, #0xa0]
L0064  str      xzr, [x19, #0x58]
L0065  str      xzr, [x19, #0x20]
L0066  str      x8, [x19, #0x98]
L0067  stur     q0, [x19, #0x88]
L0068  ldr      x8, [x0, #0xb8]
L0069  ldr      x9, [x8, #0x48]
L0070  ldur     q0, [x8, #0x38]
L0071  ldr      x8, [x19, #0xc0]
L0072  str      wzr, [x19, #0x18]
L0073  str      x9, [x19, #0xb8]
L0074  stur     q0, [x19, #0xa8]
L0075  str      xzr, [x19, #0x28]
L0076  cbz      x8, L0084
L0077  movi     v0.2d, #0000000000000000
L0078  stp      xzr, xzr, [x8, #0x10]
L0079  stur     q0, [x8, #0x28]
L0080  stur     q0, [x8, #0x38]
L0081  ldp      x19, x30, [sp, #0x10]
L0082  ldr      x20, [sp], #0x20
L0083  ret
L0084  bl       ext_00011

; 99817  SkillPlayData::Destroy()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xf78]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0024
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00241
L0011  ldr      x0, [x0, #0xe08]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0x4b0]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00241
L0017  ldr      x0, [x0, #0x4b8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0x688]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x20, #0xf78]
L0024  mov      x22, x19
L0025  ldr      x0, [x22, #0x70]!
L0026  mov      x1, xzr
L0027  mov      x2, xzr
L0028  bl       ActorEntity::op_Inequality
L0029  tbz      w0, #0, L0039
L0030  ldr      x8, [x22]
L0031  cbz      x8, L0130
L0032  ldr      x8, [x8, #0x228]
L0033  cbz      x8, L0130
L0034  ldr      x9, [x8, #0x28]
L0035  cbz      x9, L0039
L0036  cmp      x9, x19
L0037  b.ne     L0039
L0038  str      xzr, [x8, #0x28]
L0039  ldr      x20, [x19, #0x60]
L0040  cbz      x20, L0130
L0041  ldr      w2, [x20, #0x18]
L0042  cmp      w2, #1
L0043  b.lt     L0058
L0044  adrp     x23, ext_00241
L0045  ldr      x23, [x23, #0x4b8]
L0046  mov      w21, wzr
L0047  ldr      x2, [x23]
L0048  mov      x0, x20
L0049  mov      w1, w21
L0050  bl       ext_00039
L0051  cbz      x0, L0054
L0052  mov      x1, xzr
L0053  bl       SkillElementHandle::Destroy
L0054  ldr      w2, [x20, #0x18]
L0055  add      w21, w21, #1
L0056  cmp      w21, w2
L0057  b.lt     L0047
L0058  ldr      w8, [x20, #0x1c]
L0059  cmp      w2, #1
L0060  add      w8, w8, #1
L0061  stp      wzr, w8, [x20, #0x18]
L0062  b.lt     L0067
L0063  ldr      x0, [x20, #0x10]
L0064  mov      w1, wzr
L0065  mov      x3, xzr
L0066  bl       ext_00059
L0067  mov      x0, x19
L0068  bl       SkillPlayData::DestroyVisualObject
L0069  stp      xzr, xzr, [x22]
L0070  ldr      x8, [x19, #0xc0]
L0071  cbz      x8, L0130
L0072  adrp     x10, ext_00325
L0073  adrp     x9, ext_00001
L0074  ldr      q1, [x10, #0xd50]
L0075  ldr      x9, [x9, #0x698]
L0076  movi     v0.2d, #0000000000000000
L0077  stp      xzr, xzr, [x8, #0x10]
L0078  stur     q0, [x8, #0x28]
L0079  stur     q0, [x8, #0x38]
L0080  stp      xzr, xzr, [x19, #0x20]
L0081  str      q1, [x19, #0x10]
L0082  stp      xzr, xzr, [x19, #0x38]
L0083  ldr      x0, [x9]
L0084  ldr      w8, [x0, #0xe0]
L0085  cbnz     w8, L0087
L0086  bl       ext_00016
L0087  mov      w0, wzr
L0088  mov      x1, xzr
L0089  bl       FP::op_Implicit
L0090  str      x0, [x19, #0x48]
L0091  mov      w0, wzr
L0092  mov      x1, xzr
L0093  bl       FP::op_Implicit
L0094  ldr      x8, [x19, #0x60]
L0095  stp      x0, xzr, [x19, #0x50]
L0096  cbz      x8, L0130
L0097  ldp      w2, w9, [x8, #0x18]
L0098  adrp     x20, ext_00001
L0099  ldr      x20, [x20, #0x688]
L0100  add      w9, w9, #1
L0101  cmp      w2, #1
L0102  stp      wzr, w9, [x8, #0x18]
L0103  b.lt     L0108
L0104  ldr      x0, [x8, #0x10]
L0105  mov      w1, wzr
L0106  mov      x3, xzr
L0107  bl       ext_00059
L0108  str      wzr, [x19, #0x68]
L0109  strb     wzr, [x19, #0x80]
L0110  ldr      x0, [x20]
L0111  ldr      w8, [x0, #0xe0]
L0112  cbnz     w8, L0115
L0113  bl       ext_00016
L0114  ldr      x0, [x20]
L0115  ldr      x8, [x0, #0xb8]
L0116  ldr      x9, [x8, #0x48]
L0117  ldur     q0, [x8, #0x38]
L0118  strb     wzr, [x19, #0xa0]
L0119  str      x9, [x19, #0x98]
L0120  stur     q0, [x19, #0x88]
L0121  ldr      x8, [x0, #0xb8]
L0122  ldr      x9, [x8, #0x48]
L0123  ldur     q0, [x8, #0x38]
L0124  str      x9, [x19, #0xb8]
L0125  stur     q0, [x19, #0xa8]
L0126  ldp      x19, x30, [sp, #0x20]
L0127  ldp      x21, x20, [sp, #0x10]
L0128  ldp      x23, x22, [sp], #0x30
L0129  ret
L0130  bl       ext_00011

; 99818  SkillPlayData::CreateVisualObject()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xf79]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00241
L0007  ldr      x0, [x0, #0xce8]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0x9b8]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xf79]
L0014  ldrb     w8, [x19, #0x30]
L0015  cbz      w8, L0019
L0016  ldp      x19, x30, [sp, #0x10]
L0017  ldr      x20, [sp], #0x20
L0018  ret
L0019  adrp     x8, ext_00191
L0020  ldr      x8, [x8, #0x9b8]
L0021  adrp     x20, ext_00241
L0022  ldr      x0, [x8]
L0023  ldr      w8, [x0, #0xe0]
L0024  ldr      x20, [x20, #0xce8]
L0025  cbnz     w8, L0027
L0026  bl       ext_00016
L0027  ldr      x1, [x20]
L0028  mov      w0, #0x6e
L0029  bl       ext_00258
L0030  cbz      x0, L0051
L0031  ldr      x8, [x19, #0x10]
L0032  mov      x2, x0
L0033  mov      w9, #1
L0034  str      x8, [x0, #0x10]
L0035  ldr      w8, [x19, #0x18]
L0036  str      w8, [x0, #0x18]
L0037  ldr      x8, [x19, #0x38]
L0038  stp      x8, x19, [x0, #0x20]
L0039  ldr      x8, [x19, #0x78]
L0040  strb     w9, [x19, #0x30]
L0041  cbz      x8, L0051
L0042  ldr      x0, [x8, #0x10]
L0043  cbz      x0, L0051
L0044  ldp      x19, x30, [sp, #0x10]
L0045  mov      w1, #0x6e
L0046  mov      w4, #1
L0047  mov      w3, wzr
L0048  mov      x5, xzr
L0049  ldr      x20, [sp], #0x20
L0050  b        Entity::SendVisualEvent
L0051  bl       ext_00011

; 99819  SkillPlayData::DestroyVisualObject()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xf7a]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00241
L0007  ldr      x0, [x0, #0xe10]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0x9b8]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xf7a]
L0014  ldrb     w8, [x19, #0x30]
L0015  cbz      w8, L0046
L0016  ldr      x0, [x19, #0x70]
L0017  mov      x1, xzr
L0018  mov      x2, xzr
L0019  bl       ActorEntity::op_Inequality
L0020  tbz      w0, #0, L0046
L0021  adrp     x8, ext_00191
L0022  ldr      x8, [x8, #0x9b8]
L0023  strb     wzr, [x19, #0x30]
L0024  adrp     x20, ext_00241
L0025  ldr      x0, [x8]
L0026  ldr      w8, [x0, #0xe0]
L0027  ldr      x20, [x20, #0xe10]
L0028  cbnz     w8, L0030
L0029  bl       ext_00016
L0030  ldr      x1, [x20]
L0031  mov      w0, #0x6f
L0032  bl       ext_00258
L0033  cbz      x0, L0049
L0034  ldr      x8, [x19, #0x10]
L0035  mov      x2, x0
L0036  str      x8, [x0, #0x10]
L0037  ldr      x0, [x19, #0x70]
L0038  cbz      x0, L0049
L0039  ldp      x19, x30, [sp, #0x10]
L0040  mov      w1, #0x6f
L0041  mov      w4, #1
L0042  mov      w3, wzr
L0043  mov      x5, xzr
L0044  ldr      x20, [sp], #0x20
L0045  b        Entity::SendVisualEvent
L0046  ldp      x19, x30, [sp, #0x10]
L0047  ldr      x20, [sp], #0x20
L0048  ret
L0049  bl       ext_00011

; 99820  SkillPlayData::AddElementHandle(handle)
L0000  sub      sp, sp, #0x40
L0001  str      x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xf7b]
L0006  mov      x21, x1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0026
L0009  adrp     x0, ext_00023
L0010  ldr      x0, [x0, #0x498]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0xdb8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00018
L0016  ldr      x0, [x0, #0xb58]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00137
L0019  ldr      x0, [x0, #0x148]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00241
L0022  ldr      x0, [x0, #0xdc0]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x20, #0xf7b]
L0026  str      xzr, [sp, #0x18]
L0027  cbz      x21, L0133
L0028  ldr      x8, [x21]
L0029  add      x1, sp, #0x18
L0030  mov      x0, x21
L0031  ldp      x9, x2, [x8, #0x1c8]
L0032  blr      x9
L0033  mov      x1, xzr
L0034  mov      x22, x0
L0035  bl       ext_00326
L0036  tbz      w0, #0, L0056
L0037  ldr      x0, [x19, #0x60]
L0038  cbz      x0, L0133
L0039  adrp     x9, ext_00241
L0040  ldr      x9, [x9, #0xdb8]
L0041  ldr      w10, [x0, #0x1c]
L0042  ldr      x8, [x0, #0x10]
L0043  ldr      x9, [x9]
L0044  add      w10, w10, #1
L0045  str      w10, [x0, #0x1c]
L0046  cbz      x8, L0133
L0047  ldrsw    x10, [x0, #0x18]
L0048  ldr      w11, [x8, #0x18]
L0049  cmp      w10, w11
L0050  b.hs     L0122
L0051  add      w9, w10, #1
L0052  add      x8, x8, x10, lsl #3
L0053  str      w9, [x0, #0x18]
L0054  str      x21, [x8, #0x20]
L0055  b        L0127
L0056  adrp     x8, ext_00018
L0057  ldr      x8, [x8, #0xb58]
L0058  mov      w1, #3
L0059  ldr      x0, [x8]
L0060  bl       ext_00007
L0061  mov      x20, x0
L0062  mov      x0, x21
L0063  mov      x1, xzr
L0064  bl       ext_00303
L0065  cbz      x0, L0133
L0066  ldr      x8, [x0]
L0067  ldp      x9, x1, [x8, #0x168]
L0068  blr      x9
L0069  cbz      x20, L0133
L0070  mov      x21, x0
L0071  cbz      x0, L0077
L0072  ldr      x8, [x20]
L0073  mov      x0, x21
L0074  ldr      x1, [x8, #0x40]
L0075  bl       ext_00019
L0076  cbz      x0, L0135
L0077  ldr      w8, [x20, #0x18]
L0078  cbz      w8, L0134
L0079  str      x21, [x20, #0x20]
L0080  cbz      x22, L0087
L0081  ldr      x8, [x20]
L0082  mov      x0, x22
L0083  ldr      x1, [x8, #0x40]
L0084  bl       ext_00019
L0085  cbz      x0, L0135
L0086  ldr      w8, [x20, #0x18]
L0087  cmp      w8, #1
L0088  b.ls     L0134
L0089  adrp     x8, ext_00137
L0090  ldr      x8, [x8, #0x148]
L0091  str      x22, [x20, #0x28]
L0092  ldr      w9, [x19, #0x14]
L0093  add      x1, sp, #0xc
L0094  ldr      x0, [x8]
L0095  str      w9, [sp, #0xc]
L0096  bl       ext_00040
L0097  mov      x19, x0
L0098  cbz      x0, L0104
L0099  ldr      x8, [x20]
L0100  mov      x0, x19
L0101  ldr      x1, [x8, #0x40]
L0102  bl       ext_00019
L0103  cbz      x0, L0135
L0104  ldr      w8, [x20, #0x18]
L0105  cmp      w8, #2
L0106  b.ls     L0134
L0107  adrp     x8, ext_00023
L0108  ldr      x8, [x8, #0x498]
L0109  str      x19, [x20, #0x30]
L0110  adrp     x19, ext_00241
L0111  ldr      x0, [x8]
L0112  ldr      w8, [x0, #0xe0]
L0113  ldr      x19, [x19, #0xdc0]
L0114  cbnz     w8, L0116
L0115  bl       ext_00016
L0116  ldr      x0, [x19]
L0117  mov      x1, x20
L0118  mov      x2, xzr
L0119  bl       ext_00262
L0120  mov      w0, wzr
L0121  b        L0128
L0122  ldr      x8, [x9, #0x20]
L0123  mov      x1, x21
L0124  ldr      x8, [x8, #0xc0]
L0125  ldr      x2, [x8, #0x70]
L0126  bl       ext_00075
L0127  mov      w0, #1
L0128  ldp      x19, x30, [sp, #0x30]
L0129  ldp      x21, x20, [sp, #0x20]
L0130  ldr      x22, [sp, #0x10]
L0131  add      sp, sp, #0x40
L0132  ret
L0133  bl       ext_00011
L0134  bl       ext_00012
L0135  bl       ext_00020
L0136  mov      x1, xzr
L0137  bl       ext_00021

; 99821  SkillPlayData::TriggerSelfEvent(eventId)
L0000  sub      sp, sp, #0x40
L0001  stp      x21, x20, [sp, #0x20]
L0002  stp      x19, x30, [sp, #0x30]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xf7c]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #0xe18]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0xe20]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0xe28]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00241
L0018  ldr      x0, [x0, #0xe30]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x21, #0xf7c]
L0022  stp      xzr, xzr, [sp, #0x10]
L0023  str      xzr, [sp, #8]
L0024  ldr      x0, [x20, #0x60]
L0025  cbz      x0, L0054
L0026  adrp     x8, ext_00241
L0027  ldr      x8, [x8, #0xe30]
L0028  adrp     x21, ext_00241
L0029  adrp     x20, ext_00241
L0030  ldr      x1, [x8]
L0031  ldr      x21, [x21, #0xe20]
L0032  ldr      x20, [x20, #0xe18]
L0033  add      x8, sp, #8
L0034  bl       ext_00126
L0035  ldr      x1, [x21]
L0036  add      x0, sp, #8
L0037  bl       ext_00127
L0038  tbz      w0, #0, L0046
L0039  ldr      x0, [sp, #0x18]
L0040  cbz      x0, L0053
L0041  ldr      x8, [x0]
L0042  ldp      x9, x2, [x8, #0x188]
L0043  mov      w1, w19
L0044  blr      x9
L0045  b        L0035
L0046  ldr      x1, [x20]
L0047  add      x0, sp, #8
L0048  bl       ext_00128
L0049  ldp      x19, x30, [sp, #0x30]
L0050  ldp      x21, x20, [sp, #0x20]
L0051  add      sp, sp, #0x40
L0052  ret
L0053  bl       ext_00011
L0054  bl       ext_00011
L0055  b        L0057
L0056  b        L0057
L0057  mov      x19, x0
L0058  cmp      w1, #1
L0059  b.ne     L0072
L0060  mov      x0, x19
L0061  bl       ext_00129
L0062  ldr      x20, [x0]
L0063  bl       ext_00130
L0064  adrp     x8, ext_00241
L0065  ldr      x8, [x8, #0xe18]
L0066  add      x0, sp, #8
L0067  ldr      x1, [x8]
L0068  bl       ext_00128
L0069  cbz      x20, L0049
L0070  mov      x0, x20
L0071  bl       ext_00131
L0072  mov      x20, xzr
L0073  b        L0075
L0074  mov      x19, x0
L0075  adrp     x8, ext_00241
L0076  ldr      x8, [x8, #0xe18]
L0077  ldr      x1, [x8]
L0078  add      x0, sp, #8
L0079  bl       ext_00128
L0080  cbnz     x20, L0083
L0081  mov      x0, x19
L0082  bl       ext_00132
L0083  mov      x0, x20
L0084  bl       ext_00131
L0085  bl       ext_00133

; 99822  SkillPlayData::SetDestPosition(pos)
L0000  mov      w8, #1
L0001  strb     w8, [x0, #0xa0]
L0002  ldr      x8, [x1, #0x10]
L0003  ldr      q0, [x1]
L0004  str      x8, [x0, #0xb8]
L0005  stur     q0, [x0, #0xa8]
L0006  ret

; 99823  SkillPlayData::TryGetDestPosition(pos)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xf7d]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x688]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xf7d]
L0012  ldrb     w8, [x20, #0xa0]
L0013  cbz      w8, L0017
L0014  add      x8, x20, #0xa8
L0015  mov      w0, #1
L0016  b        L0028
L0017  adrp     x20, ext_00001
L0018  ldr      x20, [x20, #0x688]
L0019  ldr      x8, [x20]
L0020  ldr      w9, [x8, #0xe0]
L0021  cbnz     w9, L0025
L0022  mov      x0, x8
L0023  bl       ext_00016
L0024  ldr      x8, [x20]
L0025  ldr      x8, [x8, #0xb8]
L0026  mov      w0, wzr
L0027  add      x8, x8, #0x38
L0028  ldr      x9, [x8, #0x10]
L0029  ldr      q0, [x8]
L0030  str      x9, [x19, #0x10]
L0031  str      q0, [x19]
L0032  ldp      x19, x30, [sp, #0x10]
L0033  ldp      x21, x20, [sp], #0x20
L0034  ret

; 99824  SkillPlayData::SetLockTarget(target)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      x20, x1
L0003  mov      x19, x0
L0004  str      x1, [x0, #0x20]
L0005  mov      x0, x1
L0006  mov      x1, xzr
L0007  mov      x2, xzr
L0008  bl       ActorEntity::op_Inequality
L0009  tbz      w0, #0, L0020
L0010  mov      w8, #1
L0011  strb     w8, [x19, #0x80]
L0012  cbz      x20, L0024
L0013  ldr      x8, [x20, #0x30]
L0014  cbz      x8, L0024
L0015  ldr      x9, [x8, #0x48]
L0016  ldur     q0, [x8, #0x38]
L0017  str      x9, [x19, #0x98]
L0018  stur     q0, [x19, #0x88]
L0019  b        L0021
L0020  strb     wzr, [x19, #0x80]
L0021  ldp      x19, x30, [sp, #0x10]
L0022  ldr      x20, [sp], #0x20
L0023  ret
L0024  bl       ext_00011

; 99825  SkillPlayData::.ctor()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00000
L0004  adrp     x22, ext_00241
L0005  adrp     x20, ext_00241
L0006  adrp     x21, ext_00001
L0007  ldrb     w8, [x23, #0xf7e]
L0008  ldr      x22, [x22, #0xe38]
L0009  ldr      x20, [x20, #0xe40]
L0010  ldr      x21, [x21, #0x688]
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0027
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0xe40]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00241
L0017  ldr      x0, [x0, #0xe38]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00241
L0020  ldr      x0, [x0, #0xe48]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0x688]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x23, #0xf7e]
L0027  ldr      x0, [x22]
L0028  adrp     x22, ext_00241
L0029  ldr      x22, [x22, #0xe48]
L0030  bl       ext_00004
L0031  ldr      x1, [x20]
L0032  mov      x20, x0
L0033  bl       ext_00055
L0034  str      x20, [x19, #0x60]
L0035  ldr      x0, [x21]
L0036  ldr      w8, [x0, #0xe0]
L0037  cbnz     w8, L0040
L0038  bl       ext_00016
L0039  ldr      x0, [x21]
L0040  ldr      x8, [x0, #0xb8]
L0041  ldr      x9, [x8, #0x48]
L0042  ldur     q0, [x8, #0x38]
L0043  str      x9, [x19, #0x98]
L0044  stur     q0, [x19, #0x88]
L0045  ldr      x8, [x0, #0xb8]
L0046  ldr      x9, [x8, #0x48]
L0047  ldur     q0, [x8, #0x38]
L0048  str      x9, [x19, #0xb8]
L0049  stur     q0, [x19, #0xa8]
L0050  ldr      x0, [x22]
L0051  bl       ext_00004
L0052  mov      x1, xzr
L0053  mov      x20, x0
L0054  bl       ext_00015
L0055  str      x20, [x19, #0xc0]
L0056  mov      x0, x19
L0057  ldp      x19, x30, [sp, #0x20]
L0058  ldp      x21, x20, [sp, #0x10]
L0059  mov      x1, xzr
L0060  ldp      x23, x22, [sp], #0x30
L0061  b        ext_00015
