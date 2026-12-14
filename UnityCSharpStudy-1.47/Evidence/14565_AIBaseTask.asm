; 98278  AIBaseTask::get_AIType()
L0000  ldr      x8, [x0, #0x18]
L0001  cbz      x8, L0004
L0002  ldr      w0, [x8, #0x14]
L0003  ret
L0004  mov      w0, wzr
L0005  ret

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
