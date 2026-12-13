; 99954  SkillRotateHandle::.ctor(elemData)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00241
L0005  ldrb     w8, [x21, #0xfca]
L0006  ldr      x22, [x22, #0xfd8]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00241
L0011  ldr      x0, [x0, #0xfd8]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0xfca]
L0015  ldr      x2, [x22]
L0016  mov      x0, x20
L0017  mov      x1, x19
L0018  ldp      x19, x30, [sp, #0x20]
L0019  ldp      x21, x20, [sp, #0x10]
L0020  ldr      x22, [sp], #0x30
L0021  b        ext_00022

; 99955  SkillRotateHandle::OnStart(playData, eventType)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xfcb]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00241
L0007  ldr      x0, [x0, #0xfe0]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xfcb]
L0011  ldr      x8, [x19, #0x40]
L0012  cbz      x8, L0029
L0013  ldr      w9, [x8, #0x58]
L0014  cmp      w9, #1
L0015  b.eq     L0021
L0016  cbnz     w9, L0026
L0017  mov      x0, x19
L0018  ldp      x19, x30, [sp, #0x10]
L0019  ldr      x20, [sp], #0x20
L0020  b        SkillRotateHandle::CreateAimTargetRotate
L0021  ldr      x1, [x8, #0x60]
L0022  mov      x0, x19
L0023  ldp      x19, x30, [sp, #0x10]
L0024  ldr      x20, [sp], #0x20
L0025  b        SkillRotateHandle::CreateCurveRotate
L0026  ldp      x19, x30, [sp, #0x10]
L0027  ldr      x20, [sp], #0x20
L0028  ret
L0029  bl       ext_00011

; 99956  SkillRotateHandle::CreateCurveRotate(curveData)
L0000  sub      sp, sp, #0x60
L0001  stp      x21, x20, [sp, #0x40]
L0002  stp      x19, x30, [sp, #0x50]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xfcc]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_00023
L0009  ldr      x0, [x0, #0xb28]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0xff8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00332
L0018  ldr      x0, [x0]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x21, #0xfcc]
L0022  cbz      x20, L0086
L0023  ldr      x0, [x20, #0x18]
L0024  mov      x1, xzr
L0025  bl       ext_00326
L0026  tbnz     w0, #0, L0082
L0027  adrp     x21, ext_00001
L0028  ldr      x21, [x21, #0x698]
L0029  ldr      x20, [x20, #0x20]
L0030  ldr      x0, [x21]
L0031  ldr      w8, [x0, #0xe0]
L0032  cbnz     w8, L0035
L0033  bl       ext_00016
L0034  ldr      x0, [x21]
L0035  ldr      x8, [x0, #0xb8]
L0036  mov      x0, x20
L0037  mov      x2, xzr
L0038  ldr      x1, [x8, #0x58]
L0039  bl       FP::op_LessThanOrEqual
L0040  tbnz     w0, #0, L0082
L0041  ldr      x0, [x19, #0x18]
L0042  str      x20, [x19, #0x48]
L0043  cbz      x0, L0086
L0044  ldr      x8, [x0, #0x10]
L0045  cbz      x8, L0086
L0046  ldr      x8, [x8, #0x20]
L0047  mov      x1, xzr
L0048  str      x8, [x19, #0x50]
L0049  add      x8, sp, #8
L0050  bl       ActorEntity::get_Forward
L0051  ldr      x9, [sp, #0x18]
L0052  ldur     q0, [sp, #8]
L0053  str      x9, [sp, #0x30]
L0054  str      q0, [sp, #0x20]
L0055  ldr      x8, [x19, #0x18]
L0056  str      x9, [x19, #0x70]
L0057  str      q0, [x19, #0x60]
L0058  cbz      x8, L0086
L0059  ldr      x8, [x8, #0x10]
L0060  cbz      x8, L0086
L0061  adrp     x9, ext_00023
L0062  ldr      x9, [x9, #0xb28]
L0063  adrp     x21, ext_00241
L0064  ldr      x20, [x8, #0x58]
L0065  ldr      x0, [x9]
L0066  ldr      x21, [x21, #0xff8]
L0067  bl       ext_00004
L0068  ldr      x2, [x21]
L0069  mov      x1, x19
L0070  mov      x3, xzr
L0071  mov      x21, x0
L0072  bl       ext_00024
L0073  cbz      x20, L0086
L0074  adrp     x8, ext_00332
L0075  ldr      x8, [x8]
L0076  add      x1, x19, #0x58
L0077  mov      x0, x20
L0078  mov      x3, x21
L0079  ldr      x2, [x8]
L0080  mov      x4, xzr
L0081  bl       FTimerMgr::CreateLoopFrameTimer
L0082  ldp      x19, x30, [sp, #0x50]
L0083  ldp      x21, x20, [sp, #0x40]
L0084  add      sp, sp, #0x60
L0085  ret
L0086  bl       ext_00011

; 99957  SkillRotateHandle::CreateAimTargetRotate()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xfcd]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0027
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0xb28]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0xfe8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00241
L0017  ldr      x0, [x0, #0xfe0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xaa0]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00241
L0023  ldr      x0, [x0, #0xff0]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x20, #0xfcd]
L0027  ldr      x8, [x19, #0x38]
L0028  cbz      x8, L0090
L0029  ldr      x0, [x8, #0x20]
L0030  mov      x1, xzr
L0031  mov      x2, xzr
L0032  bl       ActorEntity::op_Inequality
L0033  tbz      w0, #0, L0086
L0034  ldr      x8, [x19, #0x40]
L0035  cbz      x8, L0090
L0036  adrp     x22, ext_00001
L0037  ldr      x22, [x22, #0xaa0]
L0038  adrp     x21, ext_00001
L0039  ldr      x20, [x8, #0x68]
L0040  ldr      x0, [x22]
L0041  ldr      w9, [x0, #0xe0]
L0042  ldr      x21, [x21, #0x698]
L0043  cbnz     w9, L0046
L0044  bl       ext_00016
L0045  ldr      x0, [x22]
L0046  ldr      x8, [x21]
L0047  ldr      x9, [x0, #0xb8]
L0048  ldr      w10, [x8, #0xe0]
L0049  ldr      x21, [x9, #0x18]
L0050  cbnz     w10, L0053
L0051  mov      x0, x8
L0052  bl       ext_00016
L0053  mov      x0, x20
L0054  mov      x1, x21
L0055  mov      x2, xzr
L0056  bl       FP::op_Multiply
L0057  ldr      x8, [x19, #0x18]
L0058  str      x0, [x19, #0x78]
L0059  cbz      x8, L0090
L0060  ldr      x8, [x8, #0x10]
L0061  cbz      x8, L0090
L0062  adrp     x9, ext_00023
L0063  ldr      x9, [x9, #0xb28]
L0064  adrp     x21, ext_00241
L0065  ldr      x20, [x8, #0x58]
L0066  ldr      x0, [x9]
L0067  ldr      x21, [x21, #0xfe8]
L0068  bl       ext_00004
L0069  ldr      x2, [x21]
L0070  mov      x1, x19
L0071  mov      x3, xzr
L0072  mov      x21, x0
L0073  bl       ext_00024
L0074  cbz      x20, L0090
L0075  adrp     x8, ext_00241
L0076  ldr      x8, [x8, #0xff0]
L0077  add      x1, x19, #0x58
L0078  mov      x0, x20
L0079  mov      x3, x21
L0080  ldr      x2, [x8]
L0081  ldp      x19, x30, [sp, #0x20]
L0082  ldp      x21, x20, [sp, #0x10]
L0083  mov      x4, xzr
L0084  ldr      x22, [sp], #0x30
L0085  b        FTimerMgr::CreateLoopFrameTimer
L0086  ldp      x19, x30, [sp, #0x20]
L0087  ldp      x21, x20, [sp, #0x10]
L0088  ldr      x22, [sp], #0x30
L0089  ret
L0090  bl       ext_00011

; 99958  SkillRotateHandle::OnStop()
L0000  b        SkillRotateHandle::StopRotate

; 99959  SkillRotateHandle::OnDestroy()
L0000  b        SkillRotateHandle::StopRotate

; 99960  SkillRotateHandle::StopRotate()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x18]
L0002  cbz      x8, L0012
L0003  ldr      x8, [x8, #0x10]
L0004  cbz      x8, L0012
L0005  ldr      x8, [x8, #0x58]
L0006  cbz      x8, L0012
L0007  add      x1, x0, #0x58
L0008  mov      x0, x8
L0009  mov      x2, xzr
L0010  ldr      x30, [sp], #0x10
L0011  b        FTimerMgr::DestroyTimer
L0012  bl       ext_00011

; 99961  SkillRotateHandle::StepCurveRotate()
L0000  sub      sp, sp, #0x90
L0001  stp      x21, x20, [sp, #0x70]
L0002  stp      x19, x30, [sp, #0x80]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xfce]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xfce]
L0012  ldr      x8, [x19, #0x18]
L0013  cbz      x8, L0061
L0014  ldr      x8, [x8, #0x10]
L0015  cbz      x8, L0061
L0016  adrp     x9, ext_00001
L0017  ldr      x9, [x9, #0x698]
L0018  ldr      x20, [x8, #0x20]
L0019  ldr      x21, [x19, #0x50]
L0020  ldr      x0, [x9]
L0021  ldr      w8, [x0, #0xe0]
L0022  cbnz     w8, L0024
L0023  bl       ext_00016
L0024  mov      x0, x20
L0025  mov      x1, x21
L0026  mov      x2, xzr
L0027  bl       FP::op_Subtraction
L0028  ldr      x1, [x19, #0x48]
L0029  mov      x2, xzr
L0030  bl       FP::op_Division
L0031  ldr      q0, [x19, #0x60]
L0032  ldr      x8, [x19, #0x70]
L0033  ldr      x19, [x19, #0x18]
L0034  mov      w0, wzr
L0035  mov      x1, xzr
L0036  str      q0, [sp, #0x20]
L0037  str      x8, [sp, #0x30]
L0038  bl       FP::op_Implicit
L0039  mov      x1, x0
L0040  add      x8, sp, #0x38
L0041  add      x0, sp, #0x20
L0042  mov      x2, xzr
L0043  bl       TSQuaternionUtil::RotateYAxis
L0044  ldur     q0, [sp, #0x38]
L0045  ldr      x8, [sp, #0x48]
L0046  str      q0, [sp, #0x50]
L0047  str      x8, [sp, #0x60]
L0048  cbz      x19, L0061
L0049  ldr      q0, [sp, #0x50]
L0050  ldr      x8, [sp, #0x60]
L0051  mov      x1, sp
L0052  mov      x0, x19
L0053  mov      x2, xzr
L0054  str      q0, [sp]
L0055  str      x8, [sp, #0x10]
L0056  bl       ActorEntity::set_Forward
L0057  ldp      x19, x30, [sp, #0x80]
L0058  ldp      x21, x20, [sp, #0x70]
L0059  add      sp, sp, #0x90
L0060  ret
L0061  bl       ext_00011

; 99962  SkillRotateHandle::StepAimRotate()
L0000  sub      sp, sp, #0x170
L0001  str      x28, [sp, #0x130]
L0002  stp      x23, x22, [sp, #0x140]
L0003  stp      x21, x20, [sp, #0x150]
L0004  stp      x19, x30, [sp, #0x160]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xfcf]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x688]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xfcf]
L0017  stp      xzr, xzr, [sp, #0x118]
L0018  str      xzr, [sp, #0x110]
L0019  ldr      x8, [x19, #0x38]
L0020  cbz      x8, L0173
L0021  ldr      x20, [x8, #0x20]
L0022  mov      x1, xzr
L0023  mov      x2, xzr
L0024  mov      x0, x20
L0025  bl       ActorEntity::op_Inequality
L0026  tbz      w0, #0, L0167
L0027  cbz      x20, L0173
L0028  add      x8, sp, #0xd0
L0029  mov      x0, x20
L0030  mov      x1, xzr
L0031  bl       ActorEntity::get_Position
L0032  ldr      q0, [sp, #0xd0]
L0033  ldr      x8, [sp, #0xe0]
L0034  str      q0, [sp, #0xf0]
L0035  str      x8, [sp, #0x100]
L0036  ldr      x0, [x19, #0x18]
L0037  cbz      x0, L0173
L0038  adrp     x23, ext_00001
L0039  adrp     x21, ext_00001
L0040  ldr      x23, [x23, #0x688]
L0041  ldr      x21, [x21, #0x698]
L0042  add      x8, sp, #0xb8
L0043  mov      x1, xzr
L0044  add      x22, sp, #0xb8
L0045  bl       ActorEntity::get_Position
L0046  ldr      q0, [x22]
L0047  ldr      x8, [sp, #0xc8]
L0048  ldr      x0, [x23]
L0049  str      q0, [sp, #0xd0]
L0050  str      x8, [sp, #0xe0]
L0051  ldr      w8, [x0, #0xe0]
L0052  cbnz     w8, L0054
L0053  bl       ext_00016
L0054  ldr      x8, [sp, #0x100]
L0055  ldr      q0, [sp, #0xf0]
L0056  ldr      q1, [sp, #0xd0]
L0057  ldr      x9, [sp, #0xe0]
L0058  str      x8, [sp, #0xb0]
L0059  add      x8, sp, #0xb8
L0060  add      x0, sp, #0xa0
L0061  add      x1, sp, #0x80
L0062  mov      x2, xzr
L0063  str      q0, [sp, #0xa0]
L0064  str      q1, [sp, #0x80]
L0065  str      x9, [sp, #0x90]
L0066  bl       TSVector::op_Subtraction
L0067  ldr      q0, [x22]
L0068  ldr      x8, [sp, #0xc8]
L0069  add      x0, sp, #0x110
L0070  mov      x1, xzr
L0071  str      q0, [sp, #0x110]
L0072  str      x8, [sp, #0x120]
L0073  bl       TSVector::get_sqrMagnitude
L0074  ldr      x8, [x21]
L0075  mov      x20, x0
L0076  ldr      w9, [x8, #0xe0]
L0077  cbnz     w9, L0081
L0078  mov      x0, x8
L0079  bl       ext_00016
L0080  ldr      x8, [x21]
L0081  ldr      x8, [x8, #0xb8]
L0082  mov      x0, x20
L0083  mov      x2, xzr
L0084  ldr      x1, [x8, #0x58]
L0085  bl       FP::op_GreaterThan
L0086  tbz      w0, #0, L0167
L0087  ldr      x0, [x21]
L0088  ldr      x20, [x19, #0x78]
L0089  ldr      w8, [x0, #0xe0]
L0090  cbnz     w8, L0092
L0091  bl       ext_00016
L0092  mov      w0, wzr
L0093  mov      x1, xzr
L0094  bl       FP::op_Implicit
L0095  mov      x1, x0
L0096  mov      x0, x20
L0097  mov      x2, xzr
L0098  bl       FP::op_LessThan
L0099  ldr      x20, [x19, #0x18]
L0100  tbz      w0, #0, L0112
L0101  ldr      q0, [sp, #0x110]
L0102  ldr      x8, [sp, #0x120]
L0103  str      q0, [sp, #0xf0]
L0104  str      x8, [sp, #0x100]
L0105  cbz      x20, L0173
L0106  ldr      q0, [sp, #0xf0]
L0107  ldr      x8, [sp, #0x100]
L0108  add      x1, sp, #0x60
L0109  str      q0, [sp, #0x60]
L0110  str      x8, [sp, #0x70]
L0111  b        L0164
L0112  cbz      x20, L0173
L0113  add      x8, sp, #0xd0
L0114  mov      x0, x20
L0115  mov      x1, xzr
L0116  bl       ActorEntity::get_Forward
L0117  ldr      q0, [sp, #0xd0]
L0118  ldr      x8, [sp, #0xe0]
L0119  ldr      q1, [sp, #0x110]
L0120  ldr      x9, [sp, #0x120]
L0121  str      q0, [sp, #0xf0]
L0122  str      x8, [sp, #0x100]
L0123  str      q1, [sp, #0xd0]
L0124  str      x9, [sp, #0xe0]
L0125  ldr      x8, [x19, #0x18]
L0126  cbz      x8, L0173
L0127  ldr      x8, [x8, #0x10]
L0128  cbz      x8, L0173
L0129  ldr      x0, [x21]
L0130  ldr      x19, [x19, #0x78]
L0131  ldr      x21, [x8, #0x10]
L0132  ldr      w9, [x0, #0xe0]
L0133  cbnz     w9, L0135
L0134  bl       ext_00016
L0135  mov      x0, x19
L0136  mov      x1, x21
L0137  mov      x2, xzr
L0138  bl       FP::op_Multiply
L0139  ldr      x8, [x23]
L0140  mov      x19, x0
L0141  ldr      w9, [x8, #0xe0]
L0142  cbnz     w9, L0145
L0143  mov      x0, x8
L0144  bl       ext_00016
L0145  ldr      x8, [sp, #0x100]
L0146  ldr      q0, [sp, #0xf0]
L0147  ldr      q1, [sp, #0xd0]
L0148  ldr      x9, [sp, #0xe0]
L0149  str      x8, [sp, #0x50]
L0150  add      x8, sp, #0xb8
L0151  add      x0, sp, #0x40
L0152  add      x1, sp, #0x20
L0153  mov      x2, x19
L0154  mov      x3, xzr
L0155  str      q0, [sp, #0x40]
L0156  str      q1, [sp, #0x20]
L0157  str      x9, [sp, #0x30]
L0158  bl       TSVector::RotateTowards
L0159  ldr      q0, [x22]
L0160  ldr      x8, [sp, #0xc8]
L0161  mov      x1, sp
L0162  str      q0, [sp]
L0163  str      x8, [sp, #0x10]
L0164  mov      x0, x20
L0165  mov      x2, xzr
L0166  bl       ActorEntity::set_Forward
L0167  ldp      x19, x30, [sp, #0x160]
L0168  ldp      x21, x20, [sp, #0x150]
L0169  ldp      x23, x22, [sp, #0x140]
L0170  ldr      x28, [sp, #0x130]
L0171  add      sp, sp, #0x170
L0172  ret
L0173  bl       ext_00011
