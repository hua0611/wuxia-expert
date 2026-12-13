; 97711  SkillEnergyStorageHandle::get_CurChargeState()
L0000  ldr      w0, [x0, #0x68]
L0001  ret

; 97712  SkillEnergyStorageHandle::set_CurChargeState(value)
L0000  ldr      w8, [x0, #0x68]
L0001  cmp      w8, w1
L0002  b.ne     L0004
L0003  ret
L0004  str      w1, [x0, #0x68]
L0005  b        SkillEnergyStorageHandle::OnChargeStateChange

; 97713  SkillEnergyStorageHandle::.ctor(elemData)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x21, ext_00001
L0005  ldrb     w8, [x22, #0x686]
L0006  ldr      x21, [x21, #0x698]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x918]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x22, #0x686]
L0018  ldr      x0, [x21]
L0019  adrp     x21, ext_00001
L0020  ldr      w8, [x0, #0xe0]
L0021  ldr      x21, [x21, #0x918]
L0022  cbnz     w8, L0024
L0023  bl       ext_00016
L0024  mov      w0, wzr
L0025  mov      x1, xzr
L0026  bl       FP::op_Implicit
L0027  str      x0, [x20, #0x48]
L0028  ldr      x2, [x21]
L0029  mov      x0, x20
L0030  mov      x1, x19
L0031  ldp      x19, x30, [sp, #0x20]
L0032  ldp      x21, x20, [sp, #0x10]
L0033  ldr      x22, [sp], #0x30
L0034  b        ext_00022

; 97714  SkillEnergyStorageHandle::OnStart(playData, eventType)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x687]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0020
L0006  adrp     x0, ext_00023
L0007  ldr      x0, [x0, #0xb28]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x920]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x928]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x930]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x20, #0x687]
L0020  ldr      x9, [x19, #0x40]
L0021  cbz      x9, L0071
L0022  ldr      x8, [x9, #0x68]
L0023  cbz      x8, L0071
L0024  ldr      w10, [x8, #0x10]
L0025  str      w10, [x19, #0x54]
L0026  ldr      x9, [x9, #0x60]
L0027  cbz      x9, L0071
L0028  ldr      w10, [x9, #0x10]
L0029  mov      x0, x19
L0030  mov      x1, xzr
L0031  str      w10, [x19, #0x50]
L0032  ldr      w8, [x8, #0x14]
L0033  str      w8, [x19, #0x5c]
L0034  ldr      w8, [x9, #0x14]
L0035  str      w8, [x19, #0x58]
L0036  bl       SkillElementHandle::get_Context
L0037  cbz      x0, L0071
L0038  adrp     x8, ext_00023
L0039  ldr      x8, [x8, #0xb28]
L0040  ldr      x20, [x0, #0x58]
L0041  adrp     x21, ext_00001
L0042  ldr      x0, [x8]
L0043  ldr      x21, [x21, #0x920]
L0044  bl       ext_00004
L0045  ldr      x2, [x21]
L0046  mov      x1, x19
L0047  mov      x3, xzr
L0048  mov      x21, x0
L0049  bl       ext_00024
L0050  cbz      x20, L0071
L0051  adrp     x8, ext_00001
L0052  ldr      x8, [x8, #0x930]
L0053  add      x1, x19, #0x60
L0054  mov      x0, x20
L0055  mov      x3, x21
L0056  ldr      x2, [x8]
L0057  mov      x4, xzr
L0058  bl       FTimerMgr::CreateLoopFrameTimer
L0059  ldr      w8, [x19, #0x68]
L0060  cmp      w8, #1
L0061  b.ne     L0065
L0062  ldp      x19, x30, [sp, #0x10]
L0063  ldp      x21, x20, [sp], #0x20
L0064  ret
L0065  mov      w8, #1
L0066  str      w8, [x19, #0x68]
L0067  mov      x0, x19
L0068  ldp      x19, x30, [sp, #0x10]
L0069  ldp      x21, x20, [sp], #0x20
L0070  b        SkillEnergyStorageHandle::OnChargeStateChange
L0071  bl       ext_00011

; 97715  SkillEnergyStorageHandle::OnDestroy()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x1, xzr
L0002  mov      x19, x0
L0003  bl       SkillElementHandle::get_Context
L0004  cbz      x0, L0011
L0005  ldr      x0, [x0, #0x58]
L0006  cbz      x0, L0011
L0007  add      x1, x19, #0x60
L0008  mov      x2, xzr
L0009  ldp      x19, x30, [sp], #0x10
L0010  b        FTimerMgr::DestroyTimer
L0011  bl       ext_00011

; 97716  SkillEnergyStorageHandle::GetEnergyStorageTime()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_00000
L0003  ldrb     w8, [x19, #0x688]
L0004  mov      x20, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x928]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x19, #0x688]
L0014  ldr      x8, [x20, #0x40]
L0015  cbz      x8, L0075
L0016  adrp     x21, ext_00001
L0017  ldr      x21, [x21, #0x698]
L0018  ldr      x19, [x8, #0x58]
L0019  ldr      x0, [x21]
L0020  ldr      w9, [x0, #0xe0]
L0021  cbnz     w9, L0024
L0022  bl       ext_00016
L0023  ldr      x0, [x21]
L0024  ldr      x8, [x20, #0x18]
L0025  cbz      x8, L0075
L0026  ldr      x8, [x8, #0x188]
L0027  cbz      x8, L0075
L0028  ldr      x8, [x8, #0x28]
L0029  cbz      x8, L0075
L0030  ldr      x9, [x0, #0xb8]
L0031  ldr      x1, [x8, #0xd8]
L0032  mov      x2, xzr
L0033  ldr      x0, [x9, #0x18]
L0034  bl       FP::op_Subtraction
L0035  mov      x1, x0
L0036  mov      x0, x19
L0037  mov      x2, xzr
L0038  bl       FP::op_Multiply
L0039  ldr      x8, [x21]
L0040  mov      x19, x0
L0041  mov      w0, #3
L0042  mov      x1, xzr
L0043  ldr      x8, [x8, #0xb8]
L0044  ldr      x20, [x8, #0x50]
L0045  bl       FP::op_Implicit
L0046  mov      x1, x0
L0047  mov      x0, x20
L0048  mov      x2, xzr
L0049  bl       FP::op_Multiply
L0050  mov      x1, x0
L0051  mov      x0, x19
L0052  mov      x2, xzr
L0053  bl       FP::op_LessThan
L0054  tbz      w0, #0, L0071
L0055  ldr      x0, [x21]
L0056  ldr      w8, [x0, #0xe0]
L0057  cbnz     w8, L0060
L0058  bl       ext_00016
L0059  ldr      x0, [x21]
L0060  ldr      x8, [x0, #0xb8]
L0061  mov      w0, #3
L0062  mov      x1, xzr
L0063  ldr      x19, [x8, #0x50]
L0064  bl       FP::op_Implicit
L0065  mov      x1, x0
L0066  mov      x0, x19
L0067  ldp      x19, x30, [sp, #0x10]
L0068  mov      x2, xzr
L0069  ldp      x21, x20, [sp], #0x20
L0070  b        FP::op_Multiply
L0071  mov      x0, x19
L0072  ldp      x19, x30, [sp, #0x10]
L0073  ldp      x21, x20, [sp], #0x20
L0074  ret
L0075  bl       ext_00011

; 97717  SkillEnergyStorageHandle::ProcessEnergyStorage()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x689]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0x689]
L0012  ldr      w8, [x19, #0x68]
L0013  cmp      w8, #1
L0014  b.ne     L0077
L0015  ldr      x20, [x19, #0x48]
L0016  mov      x0, x19
L0017  mov      x1, xzr
L0018  bl       SkillElementHandle::get_Context
L0019  cbz      x0, L0081
L0020  adrp     x22, ext_00001
L0021  ldr      x22, [x22, #0x698]
L0022  ldr      x21, [x0, #0x10]
L0023  ldr      x8, [x22]
L0024  ldr      w9, [x8, #0xe0]
L0025  cbnz     w9, L0028
L0026  mov      x0, x8
L0027  bl       ext_00016
L0028  mov      x0, x20
L0029  mov      x1, x21
L0030  mov      x2, xzr
L0031  bl       FP::op_Addition
L0032  ldr      x8, [x19, #0x18]
L0033  str      x0, [x19, #0x48]
L0034  cbz      x8, L0081
L0035  ldr      x9, [x8, #0x228]
L0036  cbz      x9, L0081
L0037  ldr      x8, [x19, #0x38]
L0038  cbz      x8, L0081
L0039  ldr      x0, [x9, #0x38]
L0040  cbz      x0, L0081
L0041  ldr      w1, [x19, #0x20]
L0042  ldr      w2, [x19, #0x58]
L0043  ldr      w3, [x8, #0x10]
L0044  mov      x4, xzr
L0045  bl       SkillRepeatMgr::TriggerEnergyStorageEvent
L0046  mov      x0, x19
L0047  bl       SkillEnergyStorageHandle::GetEnergyStorageTime
L0048  ldr      x8, [x19, #0x18]
L0049  cbz      x8, L0081
L0050  ldr      x9, [x19, #0x48]
L0051  str      x9, [x8, #0x230]
L0052  ldr      x8, [x19, #0x18]
L0053  cbz      x8, L0081
L0054  str      x0, [x8, #0x238]
L0055  mov      x1, x0
L0056  ldr      x0, [x19, #0x48]
L0057  mov      x2, xzr
L0058  bl       FP::op_GreaterThan
L0059  tbz      w0, #0, L0077
L0060  ldr      w8, [x19, #0x68]
L0061  cmp      w8, #2
L0062  b.eq     L0067
L0063  mov      w8, #2
L0064  mov      x0, x19
L0065  str      w8, [x19, #0x68]
L0066  bl       SkillEnergyStorageHandle::OnChargeStateChange
L0067  ldr      x0, [x22]
L0068  ldr      x19, [x19, #0x18]
L0069  ldr      w8, [x0, #0xe0]
L0070  cbnz     w8, L0072
L0071  bl       ext_00016
L0072  cbz      x19, L0081
L0073  ldr      x8, [x22]
L0074  ldr      x8, [x8, #0xb8]
L0075  ldr      x8, [x8, #0x30]
L0076  str      x8, [x19, #0x230]
L0077  ldp      x19, x30, [sp, #0x20]
L0078  ldp      x21, x20, [sp, #0x10]
L0079  ldr      x22, [sp], #0x30
L0080  ret
L0081  bl       ext_00011

; 97718  SkillEnergyStorageHandle::CheckDoubleHitChangeState()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x68a]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x68a]
L0011  ldr      x20, [x19, #0x18]
L0012  cbz      x20, L0068
L0013  ldrb     w8, [x20, #0xea]
L0014  cbz      w8, L0065
L0015  ldr      w8, [x19, #0x6c]
L0016  adrp     x21, ext_00001
L0017  ldr      x21, [x21, #0x698]
L0018  cmp      w8, #2
L0019  b.ne     L0049
L0020  ldr      w8, [x19, #0x68]
L0021  cmp      w8, #2
L0022  b.eq     L0028
L0023  mov      w8, #2
L0024  mov      x0, x19
L0025  str      w8, [x19, #0x68]
L0026  bl       SkillEnergyStorageHandle::OnChargeStateChange
L0027  ldr      x20, [x19, #0x18]
L0028  ldr      x0, [x21]
L0029  ldr      w8, [x0, #0xe0]
L0030  cbnz     w8, L0033
L0031  bl       ext_00016
L0032  ldr      x0, [x21]
L0033  cbz      x20, L0068
L0034  ldr      x8, [x0, #0xb8]
L0035  ldr      x8, [x8, #0x30]
L0036  str      x8, [x20, #0x230]
L0037  ldr      x8, [x19, #0x18]
L0038  cbz      x8, L0068
L0039  ldr      x9, [x0, #0xb8]
L0040  ldr      x0, [x8, #0x100]
L0041  mov      x2, xzr
L0042  ldr      x1, [x9, #0x30]
L0043  bl       FP::op_GreaterThan
L0044  tbz      w0, #0, L0065
L0045  ldr      x8, [x19, #0x18]
L0046  cbz      x8, L0068
L0047  ldr      w9, [x19, #0x54]
L0048  b        L0064
L0049  ldr      x0, [x21]
L0050  ldr      x20, [x20, #0x100]
L0051  ldr      w8, [x0, #0xe0]
L0052  cbnz     w8, L0055
L0053  bl       ext_00016
L0054  ldr      x0, [x21]
L0055  ldr      x8, [x0, #0xb8]
L0056  mov      x0, x20
L0057  mov      x2, xzr
L0058  ldr      x1, [x8, #0x30]
L0059  bl       FP::op_GreaterThan
L0060  tbz      w0, #0, L0065
L0061  ldr      x8, [x19, #0x18]
L0062  cbz      x8, L0068
L0063  ldr      w9, [x19, #0x50]
L0064  str      w9, [x8, #0xf8]
L0065  ldp      x19, x30, [sp, #0x10]
L0066  ldp      x21, x20, [sp], #0x20
L0067  ret
L0068  bl       ext_00011

; 97719  SkillEnergyStorageHandle::HandlePlaySkill(targetEntity)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x68b]
L0004  mov      x20, x1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x68b]
L0012  mov      x0, x19
L0013  bl       SkillEnergyStorageHandle::CheckDoubleHitChangeState
L0014  ldr      w8, [x19, #0x68]
L0015  cmp      w8, #2
L0016  b.eq     L0033
L0017  cmp      w8, #1
L0018  b.ne     L0053
L0019  ldr      x8, [x19, #0x18]
L0020  mov      w9, #1
L0021  str      w9, [x19, #0x6c]
L0022  cbz      x8, L0075
L0023  ldr      x0, [x8, #0x228]
L0024  cbz      x0, L0075
L0025  ldr      w1, [x19, #0x50]
L0026  mov      w3, #1
L0027  mov      x2, x20
L0028  mov      w4, wzr
L0029  mov      x5, xzr
L0030  mov      x6, xzr
L0031  bl       SkillCaster::PlaySkill
L0032  b        L0053
L0033  ldr      x8, [x19, #0x18]
L0034  mov      w9, #2
L0035  str      w9, [x19, #0x6c]
L0036  cbz      x8, L0075
L0037  ldr      x9, [x8, #0x188]
L0038  cbz      x9, L0075
L0039  ldr      x9, [x9, #0x28]
L0040  cbz      x9, L0075
L0041  ldr      x0, [x8, #0x228]
L0042  cbz      x0, L0075
L0043  ldr      w1, [x19, #0x54]
L0044  ldr      x5, [x9, #0xf0]
L0045  mov      w3, #1
L0046  mov      x2, x20
L0047  mov      w4, wzr
L0048  mov      x6, xzr
L0049  bl       SkillCaster::PlaySkill
L0050  ldr      x0, [x19, #0x18]
L0051  ldr      w1, [x19, #0x54]
L0052  bl       ActorEntityEventHelper::SendPlayChargedEnergySkill
L0053  adrp     x8, ext_00001
L0054  ldr      x8, [x8, #0x698]
L0055  ldr      x0, [x8]
L0056  ldr      w8, [x0, #0xe0]
L0057  cbnz     w8, L0059
L0058  bl       ext_00016
L0059  mov      w0, wzr
L0060  mov      x1, xzr
L0061  bl       FP::op_Implicit
L0062  ldr      w8, [x19, #0x68]
L0063  str      x0, [x19, #0x48]
L0064  cmp      w8, #1
L0065  b.ne     L0069
L0066  ldp      x19, x30, [sp, #0x10]
L0067  ldp      x21, x20, [sp], #0x20
L0068  ret
L0069  mov      w8, #1
L0070  str      w8, [x19, #0x68]
L0071  mov      x0, x19
L0072  ldp      x19, x30, [sp, #0x10]
L0073  ldp      x21, x20, [sp], #0x20
L0074  b        SkillEnergyStorageHandle::OnChargeStateChange
L0075  bl       ext_00011

; 97720  SkillEnergyStorageHandle::OnChargeStateChange()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x18]
L0002  cbz      x8, L0027
L0003  ldr      x8, [x8, #0x228]
L0004  cbz      x8, L0027
L0005  ldr      x8, [x8, #0x38]
L0006  cbz      x8, L0016
L0007  ldr      w9, [x0, #0x68]
L0008  cmp      w9, #2
L0009  b.eq     L0018
L0010  cmp      w9, #1
L0011  b.ne     L0016
L0012  ldr      x9, [x0, #0x38]
L0013  cbz      x9, L0027
L0014  ldr      w2, [x0, #0x58]
L0015  b        L0021
L0016  ldr      x30, [sp], #0x10
L0017  ret
L0018  ldr      x9, [x0, #0x38]
L0019  cbz      x9, L0027
L0020  ldr      w2, [x0, #0x5c]
L0021  ldr      w1, [x0, #0x20]
L0022  ldr      w3, [x9, #0x10]
L0023  mov      x0, x8
L0024  mov      x4, xzr
L0025  ldr      x30, [sp], #0x10
L0026  b        SkillRepeatMgr::TriggerEnergyStorageEvent
L0027  bl       ext_00011
