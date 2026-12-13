; 98788  BuffFuncGetBuffAddRandomAttr::OnCreate()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xcff]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xcff]
L0012  ldr      x8, [x19, #0x18]
L0013  cbz      x8, L0077
L0014  ldr      x20, [x8, #0x18]
L0015  cbz      x20, L0077
L0016  adrp     x8, ext_00001
L0017  ldr      x8, [x8, #0x698]
L0018  ldr      x0, [x8]
L0019  ldr      w8, [x0, #0xe0]
L0020  cbnz     w8, L0022
L0021  bl       ext_00016
L0022  ldr      w8, [x20, #0x18]
L0023  cbz      w8, L0078
L0024  add      x0, x20, #0x20
L0025  mov      x1, xzr
L0026  bl       FP::AsInt
L0027  ldr      x8, [x19, #0x18]
L0028  cbz      x8, L0077
L0029  ldr      x8, [x8, #0x18]
L0030  cbz      x8, L0077
L0031  ldr      w9, [x8, #0x18]
L0032  cmp      w9, #1
L0033  b.ls     L0078
L0034  mov      w20, w0
L0035  add      x0, x8, #0x28
L0036  mov      x1, xzr
L0037  bl       FP::AsInt
L0038  ldr      x8, [x19, #0x18]
L0039  cbz      x8, L0077
L0040  ldr      x8, [x8, #0x18]
L0041  cbz      x8, L0077
L0042  ldr      w9, [x8, #0x18]
L0043  cmp      w9, #2
L0044  b.ls     L0078
L0045  cmp      w9, #3
L0046  b.eq     L0078
L0047  ldp      x22, x23, [x8, #0x30]
L0048  mov      w21, w0
L0049  mov      x0, x19
L0050  mov      x1, xzr
L0051  bl       BuffBaseFunc::get_Context
L0052  cbz      x0, L0077
L0053  ldr      x0, [x0, #0x30]
L0054  cbz      x0, L0077
L0055  mov      x1, x22
L0056  mov      x2, x23
L0057  mov      x3, xzr
L0058  bl       TSRandom::Next
L0059  ldr      x8, [x19, #0x38]
L0060  cbz      x8, L0077
L0061  mov      x3, x0
L0062  mov      x0, x8
L0063  mov      w1, w20
L0064  mov      w2, w21
L0065  mov      x4, xzr
L0066  bl       ActorAttrImpactMgr::AddAttrImpact
L0067  ldr      x8, [x19, #0x20]
L0068  cbz      x8, L0077
L0069  ldr      x0, [x8, #0x188]
L0070  cbz      x0, L0077
L0071  ldr      x1, [x19, #0x38]
L0072  ldp      x19, x30, [sp, #0x20]
L0073  ldp      x21, x20, [sp, #0x10]
L0074  mov      x2, xzr
L0075  ldp      x23, x22, [sp], #0x30
L0076  b        ActorData::RegAttrImpact
L0077  bl       ext_00011
L0078  bl       ext_00012

; 98789  BuffFuncGetBuffAddRandomAttr::OnDestroy()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x1, xzr
L0002  mov      x19, x0
L0003  bl       BuffBaseFunc::OnDestroy
L0004  ldr      x8, [x19, #0x20]
L0005  cbz      x8, L0012
L0006  ldr      x0, [x8, #0x188]
L0007  cbz      x0, L0012
L0008  ldr      x1, [x19, #0x38]
L0009  mov      x2, xzr
L0010  ldp      x19, x30, [sp], #0x10
L0011  b        ActorData::UnRegAttrImpact
L0012  bl       ext_00011

; 98790  BuffFuncGetBuffAddRandomAttr::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00001
L0005  adrp     x20, ext_00184
L0006  ldrb     w8, [x21, #0xd00]
L0007  ldr      x22, [x22, #0xcc8]
L0008  ldr      x20, [x20, #0xf28]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xcc8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00184
L0015  ldr      x0, [x0, #0xf28]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xd00]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x1, [x20]
L0022  mov      x2, xzr
L0023  mov      x20, x0
L0024  bl       ActorAttrImpactMgr::.ctor
L0025  str      x20, [x19, #0x38]
L0026  mov      x0, x19
L0027  ldp      x19, x30, [sp, #0x20]
L0028  ldp      x21, x20, [sp, #0x10]
L0029  mov      x1, xzr
L0030  ldr      x22, [sp], #0x30
L0031  b        BuffBaseFunc::.ctor
