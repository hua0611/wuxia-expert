; 98278  AIBaseTask::get_AIType()
L0000  ldr      x8, [x0, #0x18]
L0001  cbz      x8, L0004
L0002  ldr      w0, [x8, #0x14]
L0003  ret
L0004  mov      w0, wzr
L0005  ret

; 98279  AIBaseTask::InitFromPool()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  str      wzr, [x0, #0x3c]
L0003  bl       AIBaseTask::FreeTask
L0004  ldr      x8, [x19, #0x30]
L0005  str      wzr, [x19, #0x38]
L0006  cbz      x8, L0018
L0007  mov      x9, xzr
L0008  ldr      w10, [x8, #0x18]
L0009  cmp      x9, w10, sxtw
L0010  b.ge     L0019
L0011  cmp      x9, x10
L0012  b.hs     L0023
L0013  add      x8, x8, x9, lsl #3
L0014  str      xzr, [x8, #0x20]
L0015  ldr      x8, [x19, #0x30]
L0016  add      x9, x9, #1
L0017  cbnz     x8, L0008
L0018  bl       ext_00011
L0019  stp      xzr, xzr, [x19, #0x18]
L0020  str      xzr, [x19, #0x28]
L0021  ldp      x19, x30, [sp], #0x10
L0022  ret
L0023  bl       ext_00012

; 98280  AIBaseTask::FreeTask()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0x77b]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_00137
L0009  ldr      x0, [x0, #0x158]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00137
L0012  ldr      x0, [x0, #0x160]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00137
L0015  ldr      x0, [x0, #0x168]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00137
L0018  ldr      x0, [x0, #0x170]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x20, #0x77b]
L0022  ldr      x8, [x19, #0x10]
L0023  cbz      x8, L0060
L0024  adrp     x23, ext_00137
L0025  adrp     x24, ext_00137
L0026  ldr      x23, [x23, #0x158]
L0027  ldr      x24, [x24, #0x170]
L0028  mov      w20, wzr
L0029  ldr      w2, [x8, #0x18]
L0030  cmp      w20, w2
L0031  b.ge     L0061
L0032  ldr      x0, [x23]
L0033  bl       ext_00030
L0034  ldr      x8, [x19, #0x10]
L0035  cbz      x8, L0060
L0036  ldr      x2, [x24]
L0037  mov      x21, x0
L0038  mov      x0, x8
L0039  mov      w1, w20
L0040  bl       ext_00039
L0041  cbz      x0, L0060
L0042  ldr      x8, [x0, #0x18]
L0043  cbz      x8, L0046
L0044  ldr      w22, [x8, #0x14]
L0045  b        L0047
L0046  mov      w22, wzr
L0047  ldr      x0, [x19, #0x10]
L0048  cbz      x0, L0060
L0049  ldr      x2, [x24]
L0050  mov      w1, w20
L0051  bl       ext_00039
L0052  cbz      x21, L0060
L0053  mov      x2, x0
L0054  mov      x0, x21
L0055  mov      w1, w22
L0056  bl       AIBaseTaskProcessor::FreeTask
L0057  ldr      x8, [x19, #0x10]
L0058  add      w20, w20, #1
L0059  cbnz     x8, L0029
L0060  bl       ext_00011
L0061  ldr      w9, [x8, #0x1c]
L0062  cmp      w2, #1
L0063  add      w9, w9, #1
L0064  stp      wzr, w9, [x8, #0x18]
L0065  b.lt     L0074
L0066  ldr      x0, [x8, #0x10]
L0067  ldp      x19, x30, [sp, #0x30]
L0068  ldp      x21, x20, [sp, #0x20]
L0069  ldp      x23, x22, [sp, #0x10]
L0070  mov      w1, wzr
L0071  mov      x3, xzr
L0072  ldr      x24, [sp], #0x40
L0073  b        ext_00059
L0074  ldp      x19, x30, [sp, #0x30]
L0075  ldp      x21, x20, [sp, #0x20]
L0076  ldp      x23, x22, [sp, #0x10]
L0077  ldr      x24, [sp], #0x40
L0078  ret

; 98281  AIBaseTask::Destroy()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  bl       AIBaseTask::FreeTask
L0003  ldr      x8, [x19]
L0004  mov      x0, x19
L0005  ldp      x9, x1, [x8, #0x1e8]
L0006  blr      x9
L0007  str      xzr, [x19, #0x38]
L0008  stp      xzr, xzr, [x19, #0x20]
L0009  str      xzr, [x19, #0x18]
L0010  ldp      x19, x30, [sp], #0x10
L0011  ret

; 98282  AIBaseTask::Init(cfg, ownActor, ai)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0x77c]
L0006  mov      x22, x3
L0007  mov      x20, x2
L0008  mov      x21, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00137
L0012  ldr      x0, [x0, #0x140]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00137
L0015  ldr      x0, [x0, #0x178]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x23, #0x77c]
L0019  stp      x21, x20, [x19, #0x18]
L0020  str      x22, [x19, #0x28]
L0021  cbz      x21, L0072
L0022  ldr      x8, [x21, #0x18]
L0023  cbz      x8, L0072
L0024  adrp     x24, ext_00137
L0025  adrp     x25, ext_00137
L0026  ldr      x24, [x24, #0x140]
L0027  ldr      x25, [x25, #0x178]
L0028  mov      w23, wzr
L0029  ldr      w9, [x8, #0x18]
L0030  cmp      w23, w9
L0031  b.ge     L0073
L0032  b.hs     L0083
L0033  add      x8, x8, w23, sxtw #2
L0034  ldr      w22, [x8, #0x20]
L0035  cbz      w22, L0073
L0036  ldr      x0, [x24]
L0037  bl       ext_00030
L0038  cbz      x0, L0072
L0039  mov      w1, w22
L0040  mov      x2, xzr
L0041  bl       MonsterConfigMgr::GetAITaskConfig
L0042  cbz      x0, L0073
L0043  ldr      x2, [x19, #0x28]
L0044  mov      x1, x20
L0045  bl       AIBaseTask::CreateAIProcesser
L0046  cbz      x0, L0069
L0047  mov      x1, x0
L0048  ldr      x0, [x19, #0x10]
L0049  cbz      x0, L0072
L0050  ldr      w10, [x0, #0x1c]
L0051  ldr      x8, [x0, #0x10]
L0052  ldr      x9, [x25]
L0053  add      w10, w10, #1
L0054  str      w10, [x0, #0x1c]
L0055  cbz      x8, L0072
L0056  ldrsw    x10, [x0, #0x18]
L0057  ldr      w11, [x8, #0x18]
L0058  cmp      w10, w11
L0059  b.hs     L0065
L0060  add      w9, w10, #1
L0061  add      x8, x8, x10, lsl #3
L0062  str      w9, [x0, #0x18]
L0063  str      x1, [x8, #0x20]
L0064  b        L0069
L0065  ldr      x8, [x9, #0x20]
L0066  ldr      x8, [x8, #0xc0]
L0067  ldr      x2, [x8, #0x70]
L0068  bl       ext_00075
L0069  ldr      x8, [x21, #0x18]
L0070  add      w23, w23, #1
L0071  cbnz     x8, L0029
L0072  bl       ext_00011
L0073  mov      x0, x19
L0074  bl       AIBaseTask::InitConditions
L0075  ldr      x8, [x19]
L0076  mov      x0, x19
L0077  ldp      x19, x30, [sp, #0x30]
L0078  ldp      x21, x20, [sp, #0x20]
L0079  ldp      x2, x1, [x8, #0x1a8]
L0080  ldp      x23, x22, [sp, #0x10]
L0081  ldp      x25, x24, [sp], #0x40
L0082  br       x2
L0083  bl       ext_00012

; 98283  AIBaseTask::InitConditions()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  ldr      x8, [x0, #0x18]
L0005  cbz      x8, L0044
L0006  mov      x19, x0
L0007  mov      w21, #4
L0008  ldr      x8, [x8, #0x28]
L0009  cbz      x8, L0044
L0010  ldr      w9, [x8, #0x18]
L0011  sub      x22, x21, #4
L0012  cmp      w22, w9
L0013  b.ge     L0045
L0014  cmp      w22, w9
L0015  b.hs     L0050
L0016  ldr      x23, [x8, x21, lsl #3]
L0017  cbz      x23, L0044
L0018  ldr      w0, [x23, #0x10]
L0019  ldr      x24, [x19, #0x30]
L0020  bl       AIConditionFactory::Create
L0021  cbz      x24, L0044
L0022  mov      x20, x0
L0023  cbz      x0, L0029
L0024  ldr      x8, [x24]
L0025  mov      x0, x20
L0026  ldr      x1, [x8, #0x40]
L0027  bl       ext_00019
L0028  cbz      x0, L0051
L0029  ldr      w8, [x24, #0x18]
L0030  cmp      w22, w8
L0031  b.hs     L0050
L0032  str      x20, [x24, x21, lsl #3]
L0033  ldr      x8, [x19, #0x30]
L0034  cbz      x8, L0044
L0035  ldr      w9, [x8, #0x18]
L0036  cmp      w22, w9
L0037  b.hs     L0050
L0038  ldr      x8, [x8, x21, lsl #3]
L0039  cbz      x8, L0044
L0040  str      x23, [x8, #0x20]
L0041  ldr      x8, [x19, #0x18]
L0042  add      x21, x21, #1
L0043  cbnz     x8, L0008
L0044  bl       ext_00011
L0045  ldp      x19, x30, [sp, #0x30]
L0046  ldp      x21, x20, [sp, #0x20]
L0047  ldp      x23, x22, [sp, #0x10]
L0048  ldr      x24, [sp], #0x40
L0049  ret
L0050  bl       ext_00012
L0051  bl       ext_00020
L0052  mov      x1, xzr
L0053  bl       ext_00021

; 98284  AIBaseTask::CheckCondition()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x77d]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0x77d]
L0012  ldr      x8, [x19, #0x20]
L0013  cbz      x8, L0072
L0014  ldr      x0, [x8, #0x158]
L0015  mov      x1, xzr
L0016  mov      x2, xzr
L0017  bl       ActorEntity::op_Equality
L0018  tbnz     w0, #0, L0026
L0019  ldr      x8, [x19, #0x20]
L0020  cbz      x8, L0072
L0021  ldr      x0, [x8, #0x158]
L0022  cbz      x0, L0072
L0023  mov      x1, xzr
L0024  bl       ActorEntity::get_IsDied
L0025  tbz      w0, #0, L0049
L0026  ldr      x20, [x19, #0x20]
L0027  cbz      x20, L0072
L0028  ldr      x8, [x20, #0x10]
L0029  cbz      x8, L0072
L0030  adrp     x9, ext_00001
L0031  ldr      x9, [x9, #0x698]
L0032  ldr      x21, [x8, #0x40]
L0033  ldr      x0, [x9]
L0034  ldr      w9, [x0, #0xe0]
L0035  cbnz     w9, L0037
L0036  bl       ext_00016
L0037  mov      w0, #0x3e8
L0038  mov      x1, xzr
L0039  bl       FP::op_Implicit
L0040  cbz      x21, L0072
L0041  mov      x2, x0
L0042  mov      x0, x21
L0043  mov      x1, x20
L0044  bl       ActorEntityMgr::GetNearestTarget
L0045  mov      x1, x0
L0046  mov      x0, x20
L0047  mov      x2, xzr
L0048  bl       ActorEntity::set_Target
L0049  ldr      x20, [x19, #0x20]
L0050  cbz      x20, L0072
L0051  ldr      x8, [x19, #0x30]
L0052  cbz      x8, L0072
L0053  ldr      x21, [x20, #0x158]
L0054  mov      x22, xzr
L0055  ldr      w9, [x8, #0x18]
L0056  cmp      w22, w9
L0057  b.ge     L0073
L0058  cmp      w22, w9
L0059  b.hs     L0080
L0060  add      x8, x8, x22, lsl #3
L0061  ldr      x0, [x8, #0x20]
L0062  cbz      x0, L0076
L0063  ldr      x8, [x0]
L0064  mov      x1, x20
L0065  mov      x2, x21
L0066  ldp      x9, x3, [x8, #0x178]
L0067  blr      x9
L0068  tbz      w0, #0, L0075
L0069  ldr      x8, [x19, #0x30]
L0070  add      x22, x22, #1
L0071  cbnz     x8, L0055
L0072  bl       ext_00011
L0073  mov      w0, #1
L0074  b        L0076
L0075  mov      w0, wzr
L0076  ldp      x19, x30, [sp, #0x20]
L0077  ldp      x21, x20, [sp, #0x10]
L0078  ldr      x22, [sp], #0x30
L0079  ret
L0080  bl       ext_00012

; 98285  AIBaseTask::Enter(parentId)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      w20, w1
L0003  mov      x19, x0
L0004  bl       AIBaseTask::CheckCondition
L0005  tbz      w0, #0, L0014
L0006  ldr      x8, [x19]
L0007  mov      w9, #1
L0008  stp      w20, w9, [x19, #0x38]
L0009  mov      x0, x19
L0010  ldp      x2, x1, [x8, #0x1b8]
L0011  ldp      x19, x30, [sp, #0x10]
L0012  ldr      x20, [sp], #0x20
L0013  br       x2
L0014  ldp      x19, x30, [sp, #0x10]
L0015  ldr      x20, [sp], #0x20
L0016  ret

; 98286  AIBaseTask::IsRunningStatus()
L0000  ldr      w8, [x0, #0x3c]
L0001  cmp      w8, #1
L0002  cset     w0, eq
L0003  ret

; 98287  AIBaseTask::Update()
L0000  ldr      x8, [x0]
L0001  ldp      x2, x1, [x8, #0x1c8]
L0002  br       x2

; 98288  AIBaseTask::Exit()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x0]
L0002  str      wzr, [x0, #0x3c]
L0003  mov      x19, x0
L0004  ldp      x9, x1, [x8, #0x1d8]
L0005  blr      x9
L0006  ldr      x0, [x19, #0x20]
L0007  mov      x1, xzr
L0008  ldp      x19, x30, [sp], #0x10
L0009  b        ActorEntityEventHelper::SendActorAITaskExit

; 98289  AIBaseTask::ChangeAIData()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x77e]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00137
L0007  ldr      x0, [x0, #0x168]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00137
L0010  ldr      x0, [x0, #0x170]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0x77e]
L0014  ldr      x8, [x19]
L0015  mov      x0, x19
L0016  ldp      x9, x1, [x8, #0x198]
L0017  blr      x9
L0018  ldr      x0, [x19, #0x10]
L0019  cbz      x0, L0034
L0020  adrp     x21, ext_00137
L0021  ldr      x21, [x21, #0x170]
L0022  mov      w20, wzr
L0023  ldr      w8, [x0, #0x18]
L0024  cmp      w20, w8
L0025  b.ge     L0035
L0026  ldr      x2, [x21]
L0027  mov      w1, w20
L0028  bl       ext_00039
L0029  cbz      x0, L0034
L0030  bl       L0000
L0031  ldr      x0, [x19, #0x10]
L0032  add      w20, w20, #1
L0033  cbnz     x0, L0023
L0034  bl       ext_00011
L0035  ldp      x19, x30, [sp, #0x10]
L0036  ldp      x21, x20, [sp], #0x20
L0037  ret

; 98290  AIBaseTask::OnChangeAIData()
L0000  ret

; 98291  AIBaseTask::OnInit()
L0000  ret

; 98292  AIBaseTask::OnEnter()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x0]
L0002  str      wzr, [x0, #0x3c]
L0003  mov      x19, x0
L0004  ldp      x9, x1, [x8, #0x1d8]
L0005  blr      x9
L0006  ldr      x0, [x19, #0x20]
L0007  mov      x1, xzr
L0008  ldp      x19, x30, [sp], #0x10
L0009  b        ActorEntityEventHelper::SendActorAITaskExit

; 98293  AIBaseTask::OnUpdate()
L0000  ret

; 98294  AIBaseTask::OnExit()
L0000  ret

; 98295  AIBaseTask::OnDestroy()
L0000  ret

; 98296  AIBaseTask::CreateAIProcesser(aiCfg)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x77f]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0074
L0006  adrp     x0, ext_00137
L0007  ldr      x0, [x0, #0x258]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00137
L0010  ldr      x0, [x0, #0x260]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00137
L0013  ldr      x0, [x0, #0x268]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00137
L0016  ldr      x0, [x0, #0x270]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00137
L0019  ldr      x0, [x0, #0x278]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00137
L0022  ldr      x0, [x0, #0x280]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00137
L0025  ldr      x0, [x0, #0x288]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00137
L0028  ldr      x0, [x0, #0x290]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00137
L0031  ldr      x0, [x0, #0x298]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00137
L0034  ldr      x0, [x0, #0x2a0]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00137
L0037  ldr      x0, [x0, #0x2a8]
L0038  bl       ext_00002
L0039  adrp     x0, ext_00137
L0040  ldr      x0, [x0, #0x2b0]
L0041  bl       ext_00002
L0042  adrp     x0, ext_00137
L0043  ldr      x0, [x0, #0x2b8]
L0044  bl       ext_00002
L0045  adrp     x0, ext_00137
L0046  ldr      x0, [x0, #0x2c0]
L0047  bl       ext_00002
L0048  adrp     x0, ext_00137
L0049  ldr      x0, [x0, #0x2c8]
L0050  bl       ext_00002
L0051  adrp     x0, ext_00137
L0052  ldr      x0, [x0, #0x2d0]
L0053  bl       ext_00002
L0054  adrp     x0, ext_00137
L0055  ldr      x0, [x0, #0x2d8]
L0056  bl       ext_00002
L0057  adrp     x0, ext_00137
L0058  ldr      x0, [x0, #0x2e0]
L0059  bl       ext_00002
L0060  adrp     x0, ext_00137
L0061  ldr      x0, [x0, #0x2e8]
L0062  bl       ext_00002
L0063  adrp     x0, ext_00137
L0064  ldr      x0, [x0, #0x2f0]
L0065  bl       ext_00002
L0066  adrp     x0, ext_00137
L0067  ldr      x0, [x0, #0x2f8]
L0068  bl       ext_00002
L0069  adrp     x0, ext_00137
L0070  ldr      x0, [x0, #0x158]
L0071  bl       ext_00002
L0072  mov      w8, #1
L0073  strb     w8, [x20, #0x77f]
L0074  cbz      x19, L0238
L0075  ldr      w9, [x19, #0x14]
L0076  adrp     x8, ext_00137
L0077  ldr      x8, [x8, #0x158]
L0078  cmp      w9, #0x65
L0079  b.le     L0095
L0080  sub      w10, w9, #0xc9
L0081  cmp      w10, #7
L0082  b.hi     L0110
L0083  adrp     x9, ext_00114
L0084  add      x9, x9, #0x795
L0085  adr      x11, L0089
L0086  ldrb     w12, [x9, x10]
L0087  add      x11, x11, x12, lsl #2
L0088  br       x11
L0089  ldr      x0, [x8]
L0090  bl       ext_00030
L0091  cbz      x0, L0238
L0092  adrp     x8, ext_00137
L0093  ldr      x8, [x8, #0x290]
L0094  b        L0233
L0095  sub      w10, w9, #1
L0096  cmp      w10, #9
L0097  b.hi     L0120
L0098  adrp     x9, ext_00114
L0099  add      x9, x9, #0x78b
L0100  adr      x11, L0104
L0101  ldrb     w12, [x9, x10]
L0102  add      x11, x11, x12, lsl #2
L0103  br       x11
L0104  ldr      x0, [x8]
L0105  bl       ext_00030
L0106  cbz      x0, L0238
L0107  adrp     x8, ext_00137
L0108  ldr      x8, [x8, #0x258]
L0109  b        L0233
L0110  cmp      w9, #0x66
L0111  b.eq     L0140
L0112  cmp      w9, #0x67
L0113  b.ne     L0176
L0114  ldr      x0, [x8]
L0115  bl       ext_00030
L0116  cbz      x0, L0238
L0117  adrp     x8, ext_00137
L0118  ldr      x8, [x8, #0x2c0]
L0119  b        L0233
L0120  cmp      w9, #0x65
L0121  b.ne     L0176
L0122  ldr      x0, [x8]
L0123  bl       ext_00030
L0124  cbz      x0, L0238
L0125  adrp     x8, ext_00137
L0126  ldr      x8, [x8, #0x2c8]
L0127  b        L0233
L0128  ldr      x0, [x8]
L0129  bl       ext_00030
L0130  cbz      x0, L0238
L0131  adrp     x8, ext_00137
L0132  ldr      x8, [x8, #0x2e8]
L0133  b        L0233
L0134  ldr      x0, [x8]
L0135  bl       ext_00030
L0136  cbz      x0, L0238
L0137  adrp     x8, ext_00137
L0138  ldr      x8, [x8, #0x270]
L0139  b        L0233
L0140  ldr      x0, [x8]
L0141  bl       ext_00030
L0142  cbz      x0, L0238
L0143  adrp     x8, ext_00137
L0144  ldr      x8, [x8, #0x2b8]
L0145  b        L0233
L0146  ldr      x0, [x8]
L0147  bl       ext_00030
L0148  cbz      x0, L0238
L0149  adrp     x8, ext_00137
L0150  ldr      x8, [x8, #0x2f0]
L0151  b        L0233
L0152  ldr      x0, [x8]
L0153  bl       ext_00030
L0154  cbz      x0, L0238
L0155  adrp     x8, ext_00137
L0156  ldr      x8, [x8, #0x2e0]
L0157  b        L0233
L0158  ldr      x0, [x8]
L0159  bl       ext_00030
L0160  cbz      x0, L0238
L0161  adrp     x8, ext_00137
L0162  ldr      x8, [x8, #0x2d0]
L0163  b        L0233
L0164  ldr      x0, [x8]
L0165  bl       ext_00030
L0166  cbz      x0, L0238
L0167  adrp     x8, ext_00137
L0168  ldr      x8, [x8, #0x268]
L0169  b        L0233
L0170  ldr      x0, [x8]
L0171  bl       ext_00030
L0172  cbz      x0, L0238
L0173  adrp     x8, ext_00137
L0174  ldr      x8, [x8, #0x278]
L0175  b        L0233
L0176  ldp      x19, x30, [sp, #0x10]
L0177  mov      x0, xzr
L0178  ldr      x20, [sp], #0x20
L0179  ret
L0180  ldr      x0, [x8]
L0181  bl       ext_00030
L0182  cbz      x0, L0238
L0183  adrp     x8, ext_00137
L0184  ldr      x8, [x8, #0x2f8]
L0185  b        L0233
L0186  ldr      x0, [x8]
L0187  bl       ext_00030
L0188  cbz      x0, L0238
L0189  adrp     x8, ext_00137
L0190  ldr      x8, [x8, #0x2a8]
L0191  b        L0233
L0192  ldr      x0, [x8]
L0193  bl       ext_00030
L0194  cbz      x0, L0238
L0195  adrp     x8, ext_00137
L0196  ldr      x8, [x8, #0x280]
L0197  b        L0233
L0198  ldr      x0, [x8]
L0199  bl       ext_00030
L0200  cbz      x0, L0238
L0201  adrp     x8, ext_00137
L0202  ldr      x8, [x8, #0x288]
L0203  b        L0233
L0204  ldr      x0, [x8]
L0205  bl       ext_00030
L0206  cbz      x0, L0238
L0207  adrp     x8, ext_00137
L0208  ldr      x8, [x8, #0x2a0]
L0209  b        L0233
L0210  ldr      x0, [x8]
L0211  bl       ext_00030
L0212  cbz      x0, L0238
L0213  adrp     x8, ext_00137
L0214  ldr      x8, [x8, #0x2b0]
L0215  b        L0233
L0216  ldr      x0, [x8]
L0217  bl       ext_00030
L0218  cbz      x0, L0238
L0219  adrp     x8, ext_00137
L0220  ldr      x8, [x8, #0x2d8]
L0221  b        L0233
L0222  ldr      x0, [x8]
L0223  bl       ext_00030
L0224  cbz      x0, L0238
L0225  adrp     x8, ext_00137
L0226  ldr      x8, [x8, #0x298]
L0227  b        L0233
L0228  ldr      x0, [x8]
L0229  bl       ext_00030
L0230  cbz      x0, L0238
L0231  adrp     x8, ext_00137
L0232  ldr      x8, [x8, #0x260]
L0233  ldr      w1, [x19, #0x14]
L0234  ldr      x2, [x8]
L0235  ldp      x19, x30, [sp, #0x10]
L0236  ldr      x20, [sp], #0x20
L0237  b        ext_00175
L0238  bl       ext_00011

; 98297  AIBaseTask::CreateAIProcesser(aiCfg, ownActor, ai)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  mov      x19, x2
L0004  mov      x20, x1
L0005  mov      x22, x0
L0006  bl       AIBaseTask::CreateAIProcesser
L0007  mov      x21, x0
L0008  cbz      x0, L0014
L0009  mov      x0, x21
L0010  mov      x1, x22
L0011  mov      x2, x20
L0012  mov      x3, x19
L0013  bl       AIBaseTask::Init
L0014  mov      x0, x21
L0015  ldp      x19, x30, [sp, #0x20]
L0016  ldp      x21, x20, [sp, #0x10]
L0017  ldr      x22, [sp], #0x30
L0018  ret

; 98298  AIBaseTask::.ctor()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x23, ext_00137
L0005  adrp     x20, ext_00137
L0006  adrp     x21, ext_00137
L0007  ldrb     w8, [x22, #0x780]
L0008  ldr      x23, [x23, #0x188]
L0009  ldr      x20, [x20, #0x190]
L0010  ldr      x21, [x21, #0x250]
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0024
L0013  adrp     x0, ext_00137
L0014  ldr      x0, [x0, #0x250]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00137
L0017  ldr      x0, [x0, #0x190]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00137
L0020  ldr      x0, [x0, #0x188]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x22, #0x780]
L0024  ldr      x0, [x23]
L0025  bl       ext_00004
L0026  ldr      x1, [x20]
L0027  mov      x20, x0
L0028  bl       ext_00055
L0029  str      x20, [x19, #0x10]
L0030  ldr      x0, [x21]
L0031  mov      w1, #2
L0032  bl       ext_00007
L0033  str      x0, [x19, #0x30]
L0034  mov      x0, x19
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  mov      x1, xzr
L0038  ldp      x23, x22, [sp], #0x30
L0039  b        ext_00015
