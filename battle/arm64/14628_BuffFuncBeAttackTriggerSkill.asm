; 98677  BuffFuncBeAttackTriggerSkill::OnCreate()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xcb6]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0020
L0006  adrp     x0, ext_00184
L0007  ldr      x0, [x0, #0xb08]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xb10]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xb18]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x698]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x20, #0xcb6]
L0020  ldr      x8, [x19, #0x18]
L0021  cbz      x8, L0086
L0022  ldr      x8, [x8, #0x18]
L0023  cbz      x8, L0086
L0024  ldr      w9, [x8, #0x18]
L0025  cbz      w9, L0087
L0026  adrp     x9, ext_00001
L0027  ldr      x9, [x9, #0x698]
L0028  ldr      x20, [x8, #0x20]
L0029  ldr      x0, [x9]
L0030  ldr      w9, [x0, #0xe0]
L0031  cbnz     w9, L0033
L0032  bl       ext_00016
L0033  mov      w0, #0x2710
L0034  mov      x1, xzr
L0035  bl       FP::op_Implicit
L0036  mov      x1, x0
L0037  mov      x0, x20
L0038  mov      x2, xzr
L0039  bl       FP::op_Division
L0040  ldr      x8, [x19, #0x18]
L0041  str      x0, [x19, #0x38]
L0042  cbz      x8, L0086
L0043  ldr      x8, [x8, #0x18]
L0044  cbz      x8, L0086
L0045  ldr      w9, [x8, #0x18]
L0046  cmp      w9, #1
L0047  b.ls     L0087
L0048  add      x0, x8, #0x28
L0049  mov      x1, xzr
L0050  bl       FP::AsInt
L0051  ldr      x8, [x19, #0x18]
L0052  str      w0, [x19, #0x40]
L0053  cbz      x8, L0086
L0054  ldr      x8, [x8, #0x18]
L0055  cbz      x8, L0086
L0056  ldr      w9, [x8, #0x18]
L0057  cmp      w9, #2
L0058  b.ls     L0087
L0059  ldr      x9, [x8, #0x30]
L0060  ldr      x8, [x19, #0x20]
L0061  str      x9, [x19, #0x48]
L0062  cbz      x8, L0086
L0063  adrp     x9, ext_00184
L0064  ldr      x9, [x9, #0xb08]
L0065  adrp     x21, ext_00184
L0066  ldr      x20, [x8, #0x200]
L0067  ldr      x0, [x9]
L0068  ldr      x21, [x21, #0xb18]
L0069  bl       ext_00004
L0070  ldr      x2, [x21]
L0071  mov      x1, x19
L0072  mov      x3, xzr
L0073  mov      x21, x0
L0074  bl       ext_00214
L0075  cbz      x20, L0086
L0076  adrp     x8, ext_00184
L0077  ldr      x8, [x8, #0xb10]
L0078  ldr      x3, [x19, #0x20]
L0079  ldp      x19, x30, [sp, #0x10]
L0080  mov      w1, #0x12
L0081  ldr      x4, [x8]
L0082  mov      x0, x20
L0083  mov      x2, x21
L0084  ldp      x21, x20, [sp], #0x20
L0085  b        ext_00215
L0086  bl       ext_00011
L0087  bl       ext_00012

; 98678  BuffFuncBeAttackTriggerSkill::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xcb7]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00184
L0007  ldr      x0, [x0, #0xb08]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xb20]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xb18]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xcb7]
L0017  ldr      x8, [x19, #0x20]
L0018  cbz      x8, L0041
L0019  adrp     x9, ext_00184
L0020  ldr      x9, [x9, #0xb08]
L0021  adrp     x21, ext_00184
L0022  ldr      x20, [x8, #0x200]
L0023  ldr      x0, [x9]
L0024  ldr      x21, [x21, #0xb18]
L0025  bl       ext_00004
L0026  ldr      x2, [x21]
L0027  mov      x1, x19
L0028  mov      x3, xzr
L0029  mov      x21, x0
L0030  bl       ext_00214
L0031  cbz      x20, L0041
L0032  adrp     x8, ext_00184
L0033  ldr      x8, [x8, #0xb20]
L0034  ldp      x19, x30, [sp, #0x10]
L0035  mov      w1, #0x12
L0036  mov      x0, x20
L0037  ldr      x3, [x8]
L0038  mov      x2, x21
L0039  ldp      x21, x20, [sp], #0x20
L0040  b        ext_00216
L0041  bl       ext_00011

; 98679  BuffFuncBeAttackTriggerSkill::CanTriggerSkill()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_00000
L0003  ldrb     w8, [x19, #0xcb8]
L0004  mov      x20, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x19, #0xcb8]
L0011  ldr      x19, [x20, #0x38]
L0012  mov      x0, x20
L0013  mov      x1, xzr
L0014  bl       BuffBaseFunc::get_Context
L0015  cbz      x0, L0034
L0016  ldr      x0, [x0, #0x30]
L0017  cbz      x0, L0034
L0018  adrp     x20, ext_00001
L0019  ldr      x20, [x20, #0x698]
L0020  mov      x1, xzr
L0021  bl       TSRandom::Next01
L0022  ldr      x8, [x20]
L0023  mov      x20, x0
L0024  ldr      w9, [x8, #0xe0]
L0025  cbnz     w9, L0028
L0026  mov      x0, x8
L0027  bl       ext_00016
L0028  mov      x0, x19
L0029  ldp      x19, x30, [sp, #0x10]
L0030  mov      x1, x20
L0031  mov      x2, xzr
L0032  ldr      x20, [sp], #0x20
L0033  b        FP::op_GreaterThan
L0034  bl       ext_00011

; 98680  BuffFuncBeAttackTriggerSkill::OnSkillImpact(caster, damage, impactData, source)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xcb9]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xcb9]
L0012  mov      x0, x19
L0013  mov      x1, xzr
L0014  bl       BuffBaseFunc::get_Context
L0015  cbz      x0, L0068
L0016  adrp     x8, ext_00001
L0017  ldr      x8, [x8, #0x698]
L0018  ldr      x20, [x0, #0x20]
L0019  ldp      x21, x22, [x19, #0x48]
L0020  ldr      x8, [x8]
L0021  ldr      w9, [x8, #0xe0]
L0022  cbnz     w9, L0025
L0023  mov      x0, x8
L0024  bl       ext_00016
L0025  mov      x0, x22
L0026  mov      x1, x21
L0027  mov      x2, xzr
L0028  bl       FP::op_Addition
L0029  mov      x1, x0
L0030  mov      x0, x20
L0031  mov      x2, xzr
L0032  bl       FP::op_GreaterThan
L0033  tbz      w0, #0, L0064
L0034  mov      x0, x19
L0035  bl       BuffFuncBeAttackTriggerSkill::CanTriggerSkill
L0036  tbz      w0, #0, L0064
L0037  mov      x0, x19
L0038  mov      x1, xzr
L0039  bl       BuffBaseFunc::get_Context
L0040  cbz      x0, L0068
L0041  ldr      x9, [x0, #0x20]
L0042  ldr      x8, [x19, #0x20]
L0043  str      x9, [x19, #0x50]
L0044  cbz      x8, L0068
L0045  ldr      x0, [x8, #0x228]
L0046  cbz      x0, L0068
L0047  ldr      w1, [x19, #0x40]
L0048  mov      x2, xzr
L0049  bl       SkillCaster::StopAttachSkill
L0050  ldr      x8, [x19, #0x20]
L0051  cbz      x8, L0068
L0052  ldr      x0, [x8, #0x228]
L0053  cbz      x0, L0068
L0054  ldr      w1, [x19, #0x40]
L0055  ldp      x19, x30, [sp, #0x20]
L0056  ldp      x21, x20, [sp, #0x10]
L0057  mov      w3, #1
L0058  mov      x2, xzr
L0059  mov      w4, wzr
L0060  mov      x5, xzr
L0061  mov      x6, xzr
L0062  ldr      x22, [sp], #0x30
L0063  b        SkillCaster::PlaySkill
L0064  ldp      x19, x30, [sp, #0x20]
L0065  ldp      x21, x20, [sp, #0x10]
L0066  ldr      x22, [sp], #0x30
L0067  ret
L0068  bl       ext_00011

; 98681  BuffFuncBeAttackTriggerSkill::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xcba]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xcba]
L0013  ldr      x0, [x20]
L0014  ldr      w8, [x0, #0xe0]
L0015  cbnz     w8, L0018
L0016  bl       ext_00016
L0017  ldr      x0, [x20]
L0018  ldr      x8, [x0, #0xb8]
L0019  mov      x0, x19
L0020  mov      x1, xzr
L0021  ldr      x8, [x8, #0x30]
L0022  str      x8, [x19, #0x50]
L0023  ldp      x19, x30, [sp, #0x10]
L0024  ldp      x21, x20, [sp], #0x20
L0025  b        BuffBaseFunc::.ctor
