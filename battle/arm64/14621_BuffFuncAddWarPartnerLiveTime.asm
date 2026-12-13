; 98656  BuffFuncAddWarPartnerLiveTime::OnCreate()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xca9]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xca9]
L0011  ldr      x8, [x19, #0x18]
L0012  cbz      x8, L0040
L0013  ldr      x9, [x8, #0x18]
L0014  cbz      x9, L0040
L0015  ldr      w10, [x9, #0x18]
L0016  cbz      w10, L0041
L0017  ldr      x9, [x9, #0x20]
L0018  str      x9, [x19, #0x38]
L0019  ldr      x20, [x8, #0x18]
L0020  cbz      x20, L0040
L0021  adrp     x8, ext_00001
L0022  ldr      x8, [x8, #0x698]
L0023  ldr      x0, [x8]
L0024  ldr      w8, [x0, #0xe0]
L0025  cbnz     w8, L0027
L0026  bl       ext_00016
L0027  ldr      w8, [x20, #0x18]
L0028  cmp      w8, #1
L0029  b.ls     L0041
L0030  add      x0, x20, #0x28
L0031  mov      x1, xzr
L0032  bl       FP::AsInt
L0033  mov      x1, xzr
L0034  bl       FP::op_Implicit
L0035  str      x0, [x19, #0x40]
L0036  mov      x0, x19
L0037  ldp      x19, x30, [sp, #0x10]
L0038  ldr      x20, [sp], #0x20
L0039  b        BuffFuncAddWarPartnerLiveTime::TryAddLiveTime
L0040  bl       ext_00011
L0041  bl       ext_00012

; 98657  BuffFuncAddWarPartnerLiveTime::TryAddLiveTime()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x23, ext_00001
L0005  ldrb     w8, [x20, #0xcaa]
L0006  ldr      x23, [x23, #0x698]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xf10]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xcaa]
L0017  ldr      x0, [x23]
L0018  ldp      x20, x21, [x19, #0x40]
L0019  ldr      w8, [x0, #0xe0]
L0020  cbnz     w8, L0022
L0021  bl       ext_00016
L0022  mov      x0, x21
L0023  mov      x1, x20
L0024  mov      x2, xzr
L0025  bl       FP::op_GreaterThanOrEqual
L0026  tbnz     w0, #0, L0049
L0027  ldr      x8, [x19, #0x20]
L0028  cbz      x8, L0037
L0029  adrp     x9, ext_00001
L0030  ldr      x9, [x9, #0xf10]
L0031  ldr      x10, [x8]
L0032  ldr      x9, [x9]
L0033  ldrb     w12, [x10, #0x130]
L0034  ldrb     w11, [x9, #0x130]
L0035  cmp      w12, w11
L0036  b.hs     L0039
L0037  mov      x20, xzr
L0038  b        L0044
L0039  ldr      x10, [x10, #0xc8]
L0040  add      x10, x10, x11, lsl #3
L0041  ldur     x10, [x10, #-8]
L0042  cmp      x10, x9
L0043  csel     x20, x8, xzr, eq
L0044  mov      x0, x20
L0045  mov      x1, xzr
L0046  mov      x2, xzr
L0047  bl       ActorEntity::op_Equality
L0048  tbz      w0, #0, L0053
L0049  ldp      x19, x30, [sp, #0x20]
L0050  ldp      x21, x20, [sp, #0x10]
L0051  ldp      x23, x22, [sp], #0x30
L0052  ret
L0053  ldr      x0, [x23]
L0054  ldr      x21, [x19, #0x48]
L0055  ldr      x22, [x19, #0x38]
L0056  ldr      w8, [x0, #0xe0]
L0057  cbnz     w8, L0059
L0058  bl       ext_00016
L0059  mov      x0, x21
L0060  mov      x1, x22
L0061  mov      x2, xzr
L0062  bl       FP::op_Addition
L0063  ldr      x1, [x19, #0x40]
L0064  mov      x2, xzr
L0065  bl       FP::op_GreaterThan
L0066  tbz      w0, #0, L0078
L0067  ldr      x0, [x23]
L0068  ldp      x22, x21, [x19, #0x40]
L0069  ldr      w8, [x0, #0xe0]
L0070  cbnz     w8, L0072
L0071  bl       ext_00016
L0072  mov      x0, x22
L0073  mov      x1, x21
L0074  mov      x2, xzr
L0075  bl       FP::op_Subtraction
L0076  mov      x21, x0
L0077  b        L0079
L0078  ldr      x21, [x19, #0x38]
L0079  ldr      x0, [x23]
L0080  ldr      x22, [x19, #0x48]
L0081  ldr      w8, [x0, #0xe0]
L0082  cbnz     w8, L0084
L0083  bl       ext_00016
L0084  mov      x0, x22
L0085  mov      x1, x21
L0086  mov      x2, xzr
L0087  bl       FP::op_Addition
L0088  str      x0, [x19, #0x48]
L0089  cbz      x20, L0097
L0090  mov      x0, x20
L0091  mov      x1, x21
L0092  ldp      x19, x30, [sp, #0x20]
L0093  ldp      x21, x20, [sp, #0x10]
L0094  mov      x2, xzr
L0095  ldp      x23, x22, [sp], #0x30
L0096  b        WarSoulEntity::AddExtraLiveTime
L0097  bl       ext_00011

; 98658  BuffFuncAddWarPartnerLiveTime::OnReplaceAdd(replaceType)
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x2, xzr
L0002  mov      x19, x0
L0003  bl       BuffBaseFunc::OnReplaceAdd
L0004  mov      x0, x19
L0005  ldp      x19, x30, [sp], #0x10
L0006  b        BuffFuncAddWarPartnerLiveTime::TryAddLiveTime

; 98659  BuffFuncAddWarPartnerLiveTime::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xcab]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xcab]
L0013  ldr      x0, [x20]
L0014  ldr      w8, [x0, #0xe0]
L0015  cbnz     w8, L0018
L0016  bl       ext_00016
L0017  ldr      x0, [x20]
L0018  ldr      x8, [x0, #0xb8]
L0019  mov      x0, x19
L0020  mov      x1, xzr
L0021  ldr      x8, [x8, #0x30]
L0022  str      x8, [x19, #0x48]
L0023  ldp      x19, x30, [sp, #0x10]
L0024  ldp      x21, x20, [sp], #0x20
L0025  b        BuffBaseFunc::.ctor
