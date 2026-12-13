; 98371  AISkillAttackTask::OnInit()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0x7aa]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00137
L0012  ldr      x0, [x0, #0x410]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0x7aa]
L0016  ldr      x8, [x19, #0x18]
L0017  cbz      x8, L0089
L0018  ldr      x8, [x8, #0x20]
L0019  cbz      x8, L0089
L0020  ldr      w9, [x8, #0x18]
L0021  cbz      w9, L0095
L0022  adrp     x22, ext_00001
L0023  ldr      x22, [x22, #0x698]
L0024  ldr      x20, [x8, #0x20]
L0025  ldr      x0, [x22]
L0026  ldr      w9, [x0, #0xe0]
L0027  cbnz     w9, L0029
L0028  bl       ext_00016
L0029  mov      x0, x20
L0030  mov      x1, xzr
L0031  bl       FP::op_Explicit
L0032  ldr      x8, [x19, #0x18]
L0033  cmp      w0, #1
L0034  cset     w9, eq
L0035  strb     w9, [x19, #0x40]
L0036  cbz      x8, L0089
L0037  ldr      x8, [x8, #0x20]
L0038  cbz      x8, L0089
L0039  ldr      w9, [x8, #0x18]
L0040  cmp      w9, #1
L0041  b.ls     L0095
L0042  ldr      x0, [x8, #0x28]
L0043  adrp     x20, ext_00137
L0044  ldr      x20, [x20, #0x410]
L0045  mov      x1, xzr
L0046  bl       FP::op_Explicit
L0047  mov      x1, x0
L0048  str      w1, [x19, #0x44]
L0049  ldr      x0, [x20]
L0050  bl       ext_00007
L0051  ldr      w8, [x19, #0x44]
L0052  str      x0, [x19, #0x48]
L0053  cbz      w8, L0090
L0054  ldr      x8, [x19, #0x18]
L0055  cbz      x8, L0089
L0056  mov      x20, x0
L0057  mov      x24, xzr
L0058  mov      w23, #1
L0059  ldr      x8, [x8, #0x20]
L0060  cbz      x8, L0089
L0061  ldr      w10, [x8, #0x18]
L0062  add      w9, w23, #1
L0063  cmp      w9, w10
L0064  b.hs     L0095
L0065  ldr      x0, [x22]
L0066  add      x8, x8, w9, sxtw #3
L0067  ldr      x21, [x8, #0x20]
L0068  ldr      w9, [x0, #0xe0]
L0069  cbnz     w9, L0071
L0070  bl       ext_00016
L0071  mov      x0, x21
L0072  mov      x1, xzr
L0073  bl       FP::op_Explicit
L0074  cbz      x20, L0089
L0075  ldr      w8, [x20, #0x18]
L0076  sub      w9, w23, #1
L0077  cmp      w9, w8
L0078  b.hs     L0095
L0079  add      x8, x20, x24, lsl #2
L0080  str      w0, [x8, #0x20]
L0081  ldr      w8, [x19, #0x44]
L0082  sxtw     x24, w23
L0083  cmp      x24, x8
L0084  b.ge     L0090
L0085  ldr      x8, [x19, #0x18]
L0086  ldr      x20, [x19, #0x48]
L0087  add      w23, w23, #1
L0088  cbnz     x8, L0059
L0089  bl       ext_00011
L0090  ldp      x19, x30, [sp, #0x30]
L0091  ldp      x21, x20, [sp, #0x20]
L0092  ldp      x23, x22, [sp, #0x10]
L0093  ldr      x24, [sp], #0x40
L0094  ret
L0095  bl       ext_00012

; 98372  AISkillAttackTask::OnEnter()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x19, ext_00000
L0004  ldrb     w8, [x19, #0x7ab]
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x19, #0x7ab]
L0012  str      xzr, [sp, #8]
L0013  ldr      x0, [x20, #0x20]
L0014  cbz      x0, L0081
L0015  ldr      x19, [x0, #0x228]
L0016  cbz      x19, L0077
L0017  ldrb     w8, [x20, #0x40]
L0018  cbz      w8, L0056
L0019  ldr      x8, [x0, #0x10]
L0020  cbz      x8, L0081
L0021  adrp     x9, ext_00001
L0022  ldr      x9, [x9, #0x698]
L0023  ldr      x21, [x8, #0x30]
L0024  ldr      x0, [x9]
L0025  ldr      w9, [x0, #0xe0]
L0026  cbnz     w9, L0028
L0027  bl       ext_00016
L0028  mov      w0, wzr
L0029  mov      x1, xzr
L0030  bl       FP::op_Implicit
L0031  ldr      w8, [x20, #0x44]
L0032  mov      x22, x0
L0033  mov      x1, xzr
L0034  mov      x0, x8
L0035  bl       FP::op_Implicit
L0036  cbz      x21, L0081
L0037  mov      x2, x0
L0038  mov      x0, x21
L0039  mov      x1, x22
L0040  mov      x3, xzr
L0041  bl       TSRandom::Next
L0042  str      x0, [sp, #8]
L0043  add      x0, sp, #8
L0044  mov      x1, xzr
L0045  bl       FP::AsInt
L0046  ldr      x9, [x20, #0x48]
L0047  cbz      x9, L0081
L0048  ldr      w10, [x9, #0x18]
L0049  mov      w8, w0
L0050  cmp      w0, w10
L0051  b.hs     L0082
L0052  ldr      x0, [x20, #0x20]
L0053  cbz      x0, L0081
L0054  add      x8, x9, w8, sxtw #2
L0055  b        L0060
L0056  ldr      x8, [x20, #0x48]
L0057  cbz      x8, L0081
L0058  ldr      w9, [x8, #0x18]
L0059  cbz      w9, L0082
L0060  ldr      x9, [x0]
L0061  add      x8, x8, #0x20
L0062  ldr      w8, [x8]
L0063  ldr      x10, [x9, #0x228]
L0064  ldr      x2, [x9, #0x230]
L0065  sub      w1, w8, #1
L0066  blr      x10
L0067  cbz      w0, L0077
L0068  mov      w1, w0
L0069  mov      w3, #1
L0070  mov      x0, x19
L0071  mov      x2, xzr
L0072  mov      w4, wzr
L0073  mov      x5, xzr
L0074  mov      x6, xzr
L0075  str      xzr, [sp, #8]
L0076  bl       SkillCaster::PlaySkill
L0077  ldp      x19, x30, [sp, #0x20]
L0078  ldp      x21, x20, [sp, #0x10]
L0079  ldr      x22, [sp], #0x30
L0080  ret
L0081  bl       ext_00011
L0082  bl       ext_00012

; 98373  AISkillAttackTask::OnUpdate()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x20]
L0002  cbz      x8, L0017
L0003  ldr      w8, [x8, #0x84]
L0004  cmp      w8, #3
L0005  b.ne     L0008
L0006  ldp      x19, x30, [sp], #0x10
L0007  ret
L0008  ldr      x8, [x0]
L0009  str      wzr, [x0, #0x3c]
L0010  mov      x19, x0
L0011  ldp      x9, x1, [x8, #0x1d8]
L0012  blr      x9
L0013  ldr      x0, [x19, #0x20]
L0014  mov      x1, xzr
L0015  ldp      x19, x30, [sp], #0x10
L0016  b        ActorEntityEventHelper::SendActorAITaskExit
L0017  bl       ext_00011

; 98374  AISkillAttackTask::.ctor()
L0000  b        AIBaseTask::.ctor
