; 98304  AIFollowMasterPlaySkillTask::OnInit()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x18]
L0002  cbz      x8, L0021
L0003  ldr      x8, [x8, #0x20]
L0004  cbz      x8, L0021
L0005  ldr      w9, [x8, #0x18]
L0006  cbz      w9, L0022
L0007  ldr      x9, [x8, #0x20]
L0008  ldr      x8, [x0, #0x20]
L0009  str      wzr, [x0, #0x50]
L0010  stp      x9, xzr, [x0, #0x40]
L0011  cbz      x8, L0021
L0012  ldr      x8, [x8, #0x10]
L0013  cbz      x8, L0021
L0014  ldr      x8, [x8, #0x58]
L0015  cbz      x8, L0021
L0016  add      x1, x0, #0x58
L0017  mov      x0, x8
L0018  mov      x2, xzr
L0019  ldr      x30, [sp], #0x10
L0020  b        FTimerMgr::DestroyTimer
L0021  bl       ext_00011
L0022  bl       ext_00012

; 98305  AIFollowMasterPlaySkillTask::OnEnter()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x785]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00137
L0007  ldr      x0, [x0, #0x310]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00137
L0010  ldr      x0, [x0, #0x318]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00137
L0013  ldr      x0, [x0, #0x320]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0x785]
L0017  ldr      x8, [x19, #0x20]
L0018  cbz      x8, L0053
L0019  ldr      x0, [x8, #0x78]
L0020  mov      x1, xzr
L0021  mov      x2, xzr
L0022  str      x0, [x19, #0x48]
L0023  bl       ActorEntity::op_Inequality
L0024  tbz      w0, #0, L0050
L0025  ldr      x8, [x19, #0x48]
L0026  cbz      x8, L0053
L0027  adrp     x9, ext_00137
L0028  ldr      x9, [x9, #0x318]
L0029  adrp     x21, ext_00137
L0030  ldr      x20, [x8, #0x200]
L0031  ldr      x0, [x9]
L0032  ldr      x21, [x21, #0x310]
L0033  bl       ext_00004
L0034  ldr      x2, [x21]
L0035  mov      x1, x19
L0036  mov      x3, xzr
L0037  mov      x21, x0
L0038  bl       ext_00177
L0039  cbz      x20, L0053
L0040  adrp     x8, ext_00137
L0041  ldr      x8, [x8, #0x320]
L0042  mov      x3, x19
L0043  ldp      x19, x30, [sp, #0x10]
L0044  mov      w1, #0xe
L0045  ldr      x4, [x8]
L0046  mov      x0, x20
L0047  mov      x2, x21
L0048  ldp      x21, x20, [sp], #0x20
L0049  b        ext_00178
L0050  ldp      x19, x30, [sp, #0x10]
L0051  ldp      x21, x20, [sp], #0x20
L0052  ret
L0053  bl       ext_00011

; 98306  AIFollowMasterPlaySkillTask::OnPlaySkill(id)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x786]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xe20]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0x786]
L0012  ldr      x0, [x19, #0x48]
L0013  mov      x1, xzr
L0014  bl       ActorEntityHelper::IsDied
L0015  tbnz     w0, #0, L0032
L0016  ldr      x8, [x19, #0x48]
L0017  cbz      x8, L0032
L0018  adrp     x9, ext_00001
L0019  ldr      x9, [x9, #0xe20]
L0020  ldr      x10, [x8]
L0021  ldr      x9, [x9]
L0022  ldrb     w12, [x10, #0x130]
L0023  ldrb     w11, [x9, #0x130]
L0024  cmp      w12, w11
L0025  b.lo     L0032
L0026  ldr      x10, [x10, #0xc8]
L0027  add      x10, x10, x11, lsl #3
L0028  ldur     x10, [x10, #-8]
L0029  cmp      x10, x9
L0030  csel     x8, x8, xzr, eq
L0031  b.eq     L0036
L0032  ldp      x19, x30, [sp, #0x20]
L0033  ldp      x21, x20, [sp, #0x10]
L0034  ldp      x23, x22, [sp], #0x30
L0035  ret
L0036  cbz      x8, L0077
L0037  ldr      x8, [x8, #0x248]
L0038  cbz      x8, L0077
L0039  ldr      x20, [x8, #0x30]
L0040  cbz      x20, L0077
L0041  ldr      x8, [x20, #0x18]
L0042  cmp      w8, #1
L0043  b.lt     L0032
L0044  mov      x21, xzr
L0045  and      x8, x8, #0xffffffff
L0046  add      x22, x20, #0x20
L0047  cmp      x21, w8, uxtw
L0048  b.hs     L0078
L0049  ldr      x8, [x19, #0x48]
L0050  cbz      x8, L0077
L0051  ldr      x0, [x8, #0x228]
L0052  cbz      x0, L0077
L0053  ldr      w23, [x22, x21, lsl #2]
L0054  mov      x1, xzr
L0055  bl       SkillCaster::get_CurrSkillId
L0056  cbz      w0, L0065
L0057  ldr      x8, [x19, #0x48]
L0058  cbz      x8, L0077
L0059  ldr      x0, [x8, #0x228]
L0060  cbz      x0, L0077
L0061  mov      x1, xzr
L0062  bl       SkillCaster::get_CurrSkillId
L0063  cmp      w0, w23
L0064  b.eq     L0070
L0065  ldr      w8, [x20, #0x18]
L0066  add      x21, x21, #1
L0067  cmp      x21, w8, sxtw
L0068  b.lt     L0047
L0069  b        L0032
L0070  tbnz     w21, #0x1f, L0032
L0071  str      w21, [x19, #0x50]
L0072  mov      x0, x19
L0073  ldp      x19, x30, [sp, #0x20]
L0074  ldp      x21, x20, [sp, #0x10]
L0075  ldp      x23, x22, [sp], #0x30
L0076  b        AIFollowMasterPlaySkillTask::TriggerPlaySkill
L0077  bl       ext_00011
L0078  bl       ext_00012

; 98307  AIFollowMasterPlaySkillTask::TriggerPlaySkill()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x21, ext_00001
L0005  ldrb     w8, [x20, #0x787]
L0006  ldr      x21, [x21, #0x698]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_00137
L0010  ldr      x0, [x0, #0x328]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00023
L0013  ldr      x0, [x0, #0xb28]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x698]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00137
L0019  ldr      x0, [x0, #0x330]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x20, #0x787]
L0023  ldr      x0, [x21]
L0024  ldr      x20, [x19, #0x40]
L0025  ldr      w8, [x0, #0xe0]
L0026  cbnz     w8, L0029
L0027  bl       ext_00016
L0028  ldr      x0, [x21]
L0029  ldr      x8, [x0, #0xb8]
L0030  mov      x0, x20
L0031  mov      x2, xzr
L0032  ldr      x1, [x8, #0x30]
L0033  bl       FP::op_LessThanOrEqual
L0034  tbz      w0, #0, L0040
L0035  mov      x0, x19
L0036  ldp      x19, x30, [sp, #0x20]
L0037  ldp      x21, x20, [sp, #0x10]
L0038  ldp      x23, x22, [sp], #0x30
L0039  b        AIFollowMasterPlaySkillTask::PlaySkill
L0040  ldr      x0, [x19, #0x20]
L0041  mov      x1, xzr
L0042  mov      x2, xzr
L0043  bl       ActorEntity::op_Equality
L0044  tbnz     w0, #0, L0082
L0045  ldr      x8, [x19, #0x20]
L0046  cbz      x8, L0086
L0047  ldr      x8, [x8, #0x10]
L0048  cbz      x8, L0082
L0049  ldr      x0, [x8, #0x58]
L0050  cbz      x0, L0086
L0051  add      x20, x19, #0x58
L0052  mov      x1, x20
L0053  mov      x2, xzr
L0054  bl       FTimerMgr::DestroyTimer
L0055  ldr      x8, [x19, #0x20]
L0056  cbz      x8, L0086
L0057  ldr      x8, [x8, #0x10]
L0058  cbz      x8, L0086
L0059  adrp     x9, ext_00023
L0060  ldr      x9, [x9, #0xb28]
L0061  adrp     x23, ext_00137
L0062  ldr      x22, [x8, #0x58]
L0063  ldr      x21, [x19, #0x40]
L0064  ldr      x0, [x9]
L0065  ldr      x23, [x23, #0x328]
L0066  bl       ext_00004
L0067  ldr      x2, [x23]
L0068  mov      x1, x19
L0069  mov      x3, xzr
L0070  mov      x23, x0
L0071  bl       ext_00024
L0072  cbz      x22, L0086
L0073  adrp     x8, ext_00137
L0074  ldr      x8, [x8, #0x330]
L0075  mov      x0, x22
L0076  mov      x2, x21
L0077  mov      x3, x23
L0078  ldr      x1, [x8]
L0079  mov      x4, xzr
L0080  bl       FTimerMgr::CreateOnceTimer
L0081  str      x0, [x20]
L0082  ldp      x19, x30, [sp, #0x20]
L0083  ldp      x21, x20, [sp, #0x10]
L0084  ldp      x23, x22, [sp], #0x30
L0085  ret
L0086  bl       ext_00011

; 98308  AIFollowMasterPlaySkillTask::PlaySkill()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  ldr      x0, [x0, #0x20]
L0003  mov      x1, xzr
L0004  mov      x2, xzr
L0005  bl       ActorEntity::op_Equality
L0006  tbnz     w0, #0, L0028
L0007  ldr      x0, [x19, #0x20]
L0008  cbz      x0, L0030
L0009  ldr      x8, [x0, #0x228]
L0010  cbz      x8, L0028
L0011  ldr      x8, [x0]
L0012  ldr      w1, [x19, #0x50]
L0013  ldr      x9, [x8, #0x228]
L0014  ldr      x2, [x8, #0x230]
L0015  blr      x9
L0016  ldr      x8, [x19, #0x20]
L0017  cbz      x8, L0030
L0018  mov      w1, w0
L0019  ldr      x0, [x8, #0x228]
L0020  cbz      x0, L0030
L0021  mov      w3, #1
L0022  mov      x2, xzr
L0023  mov      w4, wzr
L0024  mov      x5, xzr
L0025  mov      x6, xzr
L0026  ldp      x19, x30, [sp], #0x10
L0027  b        SkillCaster::PlaySkill
L0028  ldp      x19, x30, [sp], #0x10
L0029  ret
L0030  bl       ext_00011

; 98309  AIFollowMasterPlaySkillTask::OnExit()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x788]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00137
L0007  ldr      x0, [x0, #0x310]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00137
L0010  ldr      x0, [x0, #0x318]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00137
L0013  ldr      x0, [x0, #0x338]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0x788]
L0017  ldr      x0, [x19, #0x48]
L0018  mov      x1, xzr
L0019  mov      x2, xzr
L0020  bl       ActorEntity::op_Inequality
L0021  tbz      w0, #0, L0044
L0022  ldr      x8, [x19, #0x48]
L0023  cbz      x8, L0055
L0024  adrp     x9, ext_00137
L0025  ldr      x9, [x9, #0x318]
L0026  adrp     x21, ext_00137
L0027  ldr      x20, [x8, #0x200]
L0028  ldr      x0, [x9]
L0029  ldr      x21, [x21, #0x310]
L0030  bl       ext_00004
L0031  ldr      x2, [x21]
L0032  mov      x1, x19
L0033  mov      x3, xzr
L0034  mov      x21, x0
L0035  bl       ext_00177
L0036  cbz      x20, L0055
L0037  adrp     x8, ext_00137
L0038  ldr      x8, [x8, #0x338]
L0039  mov      w1, #0xe
L0040  mov      x0, x20
L0041  mov      x2, x21
L0042  ldr      x3, [x8]
L0043  bl       ext_00179
L0044  ldr      x8, [x19, #0x20]
L0045  cbz      x8, L0055
L0046  ldr      x8, [x8, #0x10]
L0047  cbz      x8, L0055
L0048  ldr      x0, [x8, #0x58]
L0049  cbz      x0, L0055
L0050  add      x1, x19, #0x58
L0051  ldp      x19, x30, [sp, #0x10]
L0052  mov      x2, xzr
L0053  ldp      x21, x20, [sp], #0x20
L0054  b        FTimerMgr::DestroyTimer
L0055  bl       ext_00011

; 98310  AIFollowMasterPlaySkillTask::.ctor()
L0000  b        AIBaseTask::.ctor
