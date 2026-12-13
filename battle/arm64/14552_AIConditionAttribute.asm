; 98254  AIConditionAttribute::OnCheck(context)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0x76d]
L0005  mov      x20, x2
L0006  mov      x21, x1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x22, #0x76d]
L0014  ldr      x8, [x19, #0x20]
L0015  cbz      x8, L0105
L0016  ldr      x23, [x8, #0x18]
L0017  cbz      x23, L0105
L0018  adrp     x22, ext_00001
L0019  ldr      x22, [x22, #0x698]
L0020  ldr      x0, [x22]
L0021  ldr      w8, [x0, #0xe0]
L0022  cbnz     w8, L0024
L0023  bl       ext_00016
L0024  ldr      w8, [x23, #0x18]
L0025  cbz      w8, L0106
L0026  add      x0, x23, #0x20
L0027  mov      x1, xzr
L0028  bl       FP::AsInt
L0029  cmp      w0, #2
L0030  b.eq     L0035
L0031  cmp      w0, #1
L0032  mov      x20, xzr
L0033  b.ne     L0035
L0034  mov      x20, x21
L0035  mov      x0, x20
L0036  mov      x1, xzr
L0037  mov      x2, xzr
L0038  bl       ActorEntity::op_Equality
L0039  tbnz     w0, #0, L0100
L0040  cbz      x20, L0105
L0041  ldr      x8, [x20, #0x188]
L0042  cbz      x8, L0105
L0043  ldr      x9, [x19, #0x20]
L0044  cbz      x9, L0105
L0045  ldr      x21, [x9, #0x18]
L0046  cbz      x21, L0105
L0047  ldr      x0, [x22]
L0048  ldr      x20, [x8, #0x28]
L0049  ldr      w9, [x0, #0xe0]
L0050  cbnz     w9, L0052
L0051  bl       ext_00016
L0052  ldr      w8, [x21, #0x18]
L0053  cmp      w8, #1
L0054  b.ls     L0106
L0055  add      x0, x21, #0x28
L0056  mov      x1, xzr
L0057  bl       FP::AsInt
L0058  cbz      x20, L0105
L0059  mov      w1, w0
L0060  mov      x0, x20
L0061  mov      x2, xzr
L0062  bl       ActorAttrData::GetAttr
L0063  ldr      x8, [x19, #0x20]
L0064  cbz      x8, L0105
L0065  ldr      x8, [x8, #0x18]
L0066  cbz      x8, L0105
L0067  ldr      w9, [x8, #0x18]
L0068  cmp      w9, #2
L0069  b.ls     L0106
L0070  mov      x20, x0
L0071  add      x0, x8, #0x30
L0072  mov      x1, xzr
L0073  bl       FP::AsInt
L0074  tbnz     w0, #0x1f, L0100
L0075  ldr      x8, [x19, #0x10]
L0076  cbz      x8, L0105
L0077  ldr      w9, [x8, #0x18]
L0078  cmp      w0, w9
L0079  b.ge     L0100
L0080  b.hs     L0106
L0081  ldr      x9, [x19, #0x20]
L0082  cbz      x9, L0105
L0083  ldr      x9, [x9, #0x18]
L0084  cbz      x9, L0105
L0085  ldr      w10, [x9, #0x18]
L0086  cmp      w10, #3
L0087  b.ls     L0106
L0088  add      x8, x8, w0, sxtw #3
L0089  ldr      x8, [x8, #0x20]
L0090  cbz      x8, L0105
L0091  ldr      x2, [x9, #0x38]
L0092  ldr      x4, [x8, #0x18]
L0093  ldr      x0, [x8, #0x40]
L0094  ldr      x3, [x8, #0x28]
L0095  mov      x1, x20
L0096  ldp      x19, x30, [sp, #0x20]
L0097  ldp      x21, x20, [sp, #0x10]
L0098  ldp      x23, x22, [sp], #0x30
L0099  br       x4
L0100  ldp      x19, x30, [sp, #0x20]
L0101  ldp      x21, x20, [sp, #0x10]
L0102  mov      w0, wzr
L0103  ldp      x23, x22, [sp], #0x30
L0104  ret
L0105  bl       ext_00011
L0106  bl       ext_00012

; 98255  AIConditionAttribute::.ctor()
L0000  b        AICondition::.ctor
