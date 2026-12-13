; 98259  AIConditionProperty::OnCheck(context)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x76f]
L0004  mov      x20, x1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00137
L0008  ldr      x0, [x0, #0x248]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0x76f]
L0015  mov      x0, x20
L0016  mov      x1, xzr
L0017  mov      x2, xzr
L0018  bl       ActorEntity::op_Equality
L0019  tbnz     w0, #0, L0082
L0020  cbz      x20, L0086
L0021  adrp     x8, ext_00137
L0022  ldr      x8, [x8, #0x248]
L0023  mov      x0, x20
L0024  ldr      x1, [x8]
L0025  bl       ext_00051
L0026  cbz      x0, L0082
L0027  ldr      x8, [x19, #0x20]
L0028  cbz      x8, L0086
L0029  ldr      x21, [x8, #0x18]
L0030  cbz      x21, L0086
L0031  adrp     x8, ext_00001
L0032  ldr      x8, [x8, #0x698]
L0033  mov      x20, x0
L0034  ldr      x0, [x8]
L0035  ldr      w8, [x0, #0xe0]
L0036  cbnz     w8, L0038
L0037  bl       ext_00016
L0038  ldr      w8, [x21, #0x18]
L0039  cbz      w8, L0087
L0040  add      x0, x21, #0x20
L0041  mov      x1, xzr
L0042  bl       FP::AsInt
L0043  mov      w1, w0
L0044  mov      x0, x20
L0045  bl       AICmpt::GetProperty
L0046  ldr      x8, [x19, #0x20]
L0047  cbz      x8, L0086
L0048  ldr      x8, [x8, #0x18]
L0049  cbz      x8, L0086
L0050  ldr      w9, [x8, #0x18]
L0051  cmp      w9, #1
L0052  b.ls     L0087
L0053  mov      x20, x0
L0054  add      x0, x8, #0x28
L0055  mov      x1, xzr
L0056  bl       FP::AsInt
L0057  tbnz     w0, #0x1f, L0082
L0058  ldr      x8, [x19, #0x10]
L0059  cbz      x8, L0086
L0060  ldr      w9, [x8, #0x18]
L0061  cmp      w0, w9
L0062  b.ge     L0082
L0063  b.hs     L0087
L0064  ldr      x9, [x19, #0x20]
L0065  cbz      x9, L0086
L0066  ldr      x9, [x9, #0x18]
L0067  cbz      x9, L0086
L0068  ldr      w10, [x9, #0x18]
L0069  cmp      w10, #2
L0070  b.ls     L0087
L0071  add      x8, x8, w0, sxtw #3
L0072  ldr      x8, [x8, #0x20]
L0073  cbz      x8, L0086
L0074  ldr      x2, [x9, #0x30]
L0075  ldr      x4, [x8, #0x18]
L0076  ldr      x0, [x8, #0x40]
L0077  ldr      x3, [x8, #0x28]
L0078  ldp      x19, x30, [sp, #0x10]
L0079  mov      x1, x20
L0080  ldp      x21, x20, [sp], #0x20
L0081  br       x4
L0082  ldp      x19, x30, [sp, #0x10]
L0083  mov      w0, wzr
L0084  ldp      x21, x20, [sp], #0x20
L0085  ret
L0086  bl       ext_00011
L0087  bl       ext_00012

; 98260  AIConditionProperty::.ctor()
L0000  b        AICondition::.ctor
