; 98321  AIGuardCircle::GetPhysics()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x70]
L0002  cbnz     x8, L0011
L0003  ldr      x8, [x0, #0x20]
L0004  cbz      x8, L0014
L0005  ldr      x8, [x8, #0x10]
L0006  cbz      x8, L0014
L0007  ldr      x8, [x8, #0x40]
L0008  cbz      x8, L0014
L0009  ldr      x8, [x8, #0x40]
L0010  str      x8, [x0, #0x70]
L0011  mov      x0, x8
L0012  ldr      x30, [sp], #0x10
L0013  ret
L0014  bl       ext_00011

; 98322  AIGuardCircle::OnInit()
L0000  b        AIGuardCircle::InitData

; 98323  AIGuardCircle::OnChangeAIData()
L0000  b        AIGuardCircle::InitData

; 98324  AIGuardCircle::InitData()
L0000  sub      sp, sp, #0x60
L0001  stp      x25, x24, [sp, #0x20]
L0002  stp      x23, x22, [sp, #0x30]
L0003  stp      x21, x20, [sp, #0x40]
L0004  stp      x19, x30, [sp, #0x50]
L0005  adrp     x20, ext_00000
L0006  adrp     x24, ext_00001
L0007  ldrb     w8, [x20, #0x78f]
L0008  ldr      x24, [x24, #0x698]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00137
L0015  ldr      x0, [x0, #0x3d0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00137
L0018  ldr      x0, [x0, #0x3d8]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x20, #0x78f]
L0022  ldr      x0, [x24]
L0023  ldr      w8, [x0, #0xe0]
L0024  cbnz     w8, L0026
L0025  bl       ext_00016
L0026  mov      w0, wzr
L0027  mov      x1, xzr
L0028  bl       FP::op_Implicit
L0029  ldr      x8, [x19, #0x18]
L0030  str      x0, [x19, #0x48]
L0031  cbz      x8, L0131
L0032  ldr      x8, [x8, #0x20]
L0033  cbz      x8, L0131
L0034  ldr      w9, [x8, #0x18]
L0035  cbz      w9, L0132
L0036  ldr      x20, [x8, #0x20]
L0037  mov      w0, wzr
L0038  mov      x1, xzr
L0039  bl       FP::op_Implicit
L0040  ldr      x8, [x19, #0x18]
L0041  cbz      x8, L0131
L0042  ldr      x8, [x8, #0x20]
L0043  cbz      x8, L0131
L0044  ldr      w9, [x8, #0x18]
L0045  cmp      w9, #1
L0046  b.ls     L0132
L0047  ldr      x3, [x8, #0x28]
L0048  mov      x2, x0
L0049  add      x0, sp, #8
L0050  mov      x1, x20
L0051  mov      x4, xzr
L0052  stp      xzr, xzr, [sp, #0x10]
L0053  str      xzr, [sp, #8]
L0054  bl       TSVector::.ctor
L0055  ldur     q0, [sp, #8]
L0056  ldr      x9, [sp, #0x18]
L0057  ldr      x8, [x19, #0x18]
L0058  str      q0, [x19, #0x50]
L0059  str      x9, [x19, #0x60]
L0060  cbz      x8, L0131
L0061  ldr      x8, [x8, #0x20]
L0062  cbz      x8, L0131
L0063  ldr      w9, [x8, #0x18]
L0064  cmp      w9, #2
L0065  b.ls     L0132
L0066  ldr      x8, [x8, #0x30]
L0067  ldr      x0, [x19, #0x20]
L0068  mov      x1, xzr
L0069  mov      x2, xzr
L0070  str      x8, [x19, #0x68]
L0071  bl       ActorEntity::op_Inequality
L0072  tbz      w0, #0, L0125
L0073  ldr      x8, [x19, #0x20]
L0074  cbz      x8, L0131
L0075  ldr      x8, [x8, #0x188]
L0076  cbz      x8, L0125
L0077  ldr      x0, [x8, #0x40]
L0078  cbz      x0, L0131
L0079  mov      w1, #0x71
L0080  mov      w2, wzr
L0081  mov      x3, xzr
L0082  bl       BattleGlobalAttrData::GetGlobalAttrElemList
L0083  cbz      x0, L0125
L0084  ldr      w8, [x0, #0x18]
L0085  mov      x20, x0
L0086  cmp      w8, #1
L0087  b.lt     L0125
L0088  adrp     x25, ext_00137
L0089  ldr      x25, [x25, #0x3d8]
L0090  mov      w21, wzr
L0091  ldr      x2, [x25]
L0092  mov      x0, x20
L0093  mov      w1, w21
L0094  bl       ext_00039
L0095  cbz      x0, L0131
L0096  ldr      x8, [x0, #0x28]
L0097  mov      x22, x0
L0098  cbz      x8, L0131
L0099  ldr      w9, [x8, #0x18]
L0100  cbz      w9, L0132
L0101  ldr      x0, [x24]
L0102  ldr      x23, [x8, #0x20]
L0103  ldr      w9, [x0, #0xe0]
L0104  cbnz     w9, L0106
L0105  bl       ext_00016
L0106  mov      w0, #1
L0107  mov      x1, xzr
L0108  bl       FP::op_Implicit
L0109  mov      x1, x0
L0110  mov      x0, x23
L0111  mov      x2, xzr
L0112  bl       FP::op_Equality
L0113  tbz      w0, #0, L0121
L0114  ldr      x8, [x22, #0x28]
L0115  cbz      x8, L0131
L0116  ldr      w9, [x8, #0x18]
L0117  cmp      w9, #1
L0118  b.ls     L0132
L0119  ldr      x8, [x8, #0x28]
L0120  str      x8, [x19, #0x68]
L0121  ldr      w8, [x20, #0x18]
L0122  add      w21, w21, #1
L0123  cmp      w21, w8
L0124  b.lt     L0091
L0125  ldp      x19, x30, [sp, #0x50]
L0126  ldp      x21, x20, [sp, #0x40]
L0127  ldp      x23, x22, [sp, #0x30]
L0128  ldp      x25, x24, [sp, #0x20]
L0129  add      sp, sp, #0x60
L0130  ret
L0131  bl       ext_00011
L0132  bl       ext_00012

; 98325  AIGuardCircle::OnUpdate()
L0000  sub      sp, sp, #0x100
L0001  str      x22, [sp, #0xd0]
L0002  stp      x21, x20, [sp, #0xe0]
L0003  stp      x19, x30, [sp, #0xf0]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0x790]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x688]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0x790]
L0016  ldr      x8, [x19, #0x20]
L0017  cbz      x8, L0119
L0018  ldr      x8, [x8, #0x10]
L0019  cbz      x8, L0119
L0020  adrp     x22, ext_00001
L0021  ldr      x22, [x22, #0x698]
L0022  ldr      x20, [x8, #0x20]
L0023  ldr      x21, [x19, #0x48]
L0024  ldr      x0, [x22]
L0025  ldr      w8, [x0, #0xe0]
L0026  cbnz     w8, L0028
L0027  bl       ext_00016
L0028  mov      w0, wzr
L0029  mov      x1, xzr
L0030  bl       FP::op_Implicit
L0031  mov      x1, x0
L0032  mov      x0, x21
L0033  mov      x2, xzr
L0034  bl       FP::op_Equality
L0035  tbnz     w0, #0, L0049
L0036  ldr      x0, [x22]
L0037  ldr      x21, [x19, #0x48]
L0038  ldr      w8, [x0, #0xe0]
L0039  cbnz     w8, L0041
L0040  bl       ext_00016
L0041  mov      x0, x20
L0042  mov      x1, x21
L0043  mov      x2, xzr
L0044  bl       FP::op_Subtraction
L0045  ldr      x1, [x19, #0x40]
L0046  mov      x2, xzr
L0047  bl       FP::op_GreaterThan
L0048  tbz      w0, #0, L0106
L0049  mov      x0, x19
L0050  str      x20, [x19, #0x48]
L0051  bl       AIGuardCircle::GetPhysics
L0052  cbz      x0, L0100
L0053  ldr      x8, [x19, #0x60]
L0054  ldr      q0, [x19, #0x50]
L0055  str      x8, [sp, #0xc0]
L0056  str      q0, [sp, #0xb0]
L0057  ldr      x8, [x19, #0x20]
L0058  cbz      x8, L0119
L0059  ldr      x8, [x8, #0x30]
L0060  cbz      x8, L0119
L0061  adrp     x9, ext_00001
L0062  ldr      x9, [x9, #0x688]
L0063  ldr      x10, [x8, #0x48]
L0064  ldur     q0, [x8, #0x38]
L0065  mov      x20, x0
L0066  ldr      x0, [x9]
L0067  str      x10, [sp, #0xa0]
L0068  str      q0, [sp, #0x90]
L0069  ldr      w8, [x0, #0xe0]
L0070  cbnz     w8, L0072
L0071  bl       ext_00016
L0072  ldr      x8, [sp, #0xc0]
L0073  ldr      q0, [sp, #0xb0]
L0074  ldr      q1, [sp, #0x90]
L0075  ldr      x9, [sp, #0xa0]
L0076  str      x8, [sp, #0x50]
L0077  add      x8, sp, #0x58
L0078  add      x0, sp, #0x40
L0079  add      x1, sp, #0x20
L0080  mov      x2, xzr
L0081  str      q0, [sp, #0x40]
L0082  str      q1, [sp, #0x20]
L0083  str      x9, [sp, #0x30]
L0084  bl       TSVector::op_Addition
L0085  ldur     q0, [sp, #0x58]
L0086  ldr      x8, [sp, #0x68]
L0087  str      q0, [sp, #0x70]
L0088  str      x8, [sp, #0x80]
L0089  ldr      x8, [x19, #0x20]
L0090  cbz      x8, L0119
L0091  ldr      x2, [x19, #0x68]
L0092  ldr      q0, [sp, #0x70]
L0093  ldr      x9, [sp, #0x80]
L0094  ldr      w3, [x8, #0x58]
L0095  mov      x1, sp
L0096  mov      x0, x20
L0097  str      q0, [sp]
L0098  str      x9, [sp, #0x10]
L0099  bl       ActorPhysics::SphereOverlapActor
L0100  ldr      x8, [x19, #0x20]
L0101  cbz      x8, L0119
L0102  and      w1, w0, #1
L0103  mov      x0, x8
L0104  mov      x2, xzr
L0105  bl       ActorEntity::set_IsAICanAttackState
L0106  ldr      x8, [x19]
L0107  str      wzr, [x19, #0x3c]
L0108  mov      x0, x19
L0109  ldp      x9, x1, [x8, #0x1d8]
L0110  blr      x9
L0111  ldr      x0, [x19, #0x20]
L0112  mov      x1, xzr
L0113  bl       ActorEntityEventHelper::SendActorAITaskExit
L0114  ldp      x19, x30, [sp, #0xf0]
L0115  ldp      x21, x20, [sp, #0xe0]
L0116  ldr      x22, [sp, #0xd0]
L0117  add      sp, sp, #0x100
L0118  ret
L0119  bl       ext_00011

; 98326  AIGuardCircle::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0x791]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x791]
L0013  ldr      x0, [x20]
L0014  ldr      w8, [x0, #0xe0]
L0015  cbnz     w8, L0018
L0016  bl       ext_00016
L0017  ldr      x0, [x20]
L0018  ldr      x8, [x0, #0xb8]
L0019  mov      w0, wzr
L0020  mov      x1, xzr
L0021  ldr      x8, [x8, #0x50]
L0022  str      x8, [x19, #0x40]
L0023  bl       FP::op_Implicit
L0024  str      x0, [x19, #0x48]
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp, #0x10]
L0027  ldp      x21, x20, [sp], #0x20
L0028  b        AIBaseTask::.ctor
