; 98918  BuffFuncSetBuffStackOnExtraAttackNumChange::OnCreate()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd5d]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00023
L0007  ldr      x0, [x0, #0xb28]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0x28]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xd5d]
L0017  ldr      x8, [x19, #0x18]
L0018  cbz      x8, L0078
L0019  ldr      x20, [x8, #0x18]
L0020  cbz      x20, L0078
L0021  adrp     x8, ext_00001
L0022  ldr      x8, [x8, #0x698]
L0023  ldr      x0, [x8]
L0024  ldr      w8, [x0, #0xe0]
L0025  cbnz     w8, L0027
L0026  bl       ext_00016
L0027  ldr      w8, [x20, #0x18]
L0028  cbz      w8, L0079
L0029  add      x0, x20, #0x20
L0030  mov      x1, xzr
L0031  bl       FP::AsInt
L0032  ldr      x8, [x19, #0x18]
L0033  str      w0, [x19, #0x38]
L0034  cbz      x8, L0078
L0035  ldr      x8, [x8, #0x18]
L0036  cbz      x8, L0078
L0037  ldr      w9, [x8, #0x18]
L0038  cmp      w9, #2
L0039  b.ls     L0079
L0040  add      x0, x8, #0x30
L0041  mov      x1, xzr
L0042  bl       FP::AsInt
L0043  ldr      x8, [x19, #0x18]
L0044  str      w0, [x19, #0x3c]
L0045  cbz      x8, L0078
L0046  ldr      x8, [x8, #0x18]
L0047  cbz      x8, L0078
L0048  ldr      w9, [x8, #0x18]
L0049  cmp      w9, #1
L0050  b.ls     L0079
L0051  add      x0, x8, #0x28
L0052  mov      x1, xzr
L0053  bl       FP::AsInt
L0054  ldr      x8, [x19, #0x20]
L0055  str      w0, [x19, #0x40]
L0056  cbz      x8, L0078
L0057  adrp     x9, ext_00023
L0058  ldr      x9, [x9, #0xb28]
L0059  adrp     x21, ext_00241
L0060  ldr      x20, [x8, #0x200]
L0061  ldr      x0, [x9]
L0062  ldr      x21, [x21, #0x28]
L0063  bl       ext_00004
L0064  ldr      x2, [x21]
L0065  mov      x1, x19
L0066  mov      x3, xzr
L0067  mov      x21, x0
L0068  bl       ext_00024
L0069  cbz      x20, L0078
L0070  ldr      x3, [x19, #0x20]
L0071  ldp      x19, x30, [sp, #0x10]
L0072  mov      w1, #0x1f
L0073  mov      x0, x20
L0074  mov      x2, x21
L0075  mov      x4, xzr
L0076  ldp      x21, x20, [sp], #0x20
L0077  b        ActorEntityEventDispatcher::AddEventListener
L0078  bl       ext_00011
L0079  bl       ext_00012

; 98919  BuffFuncSetBuffStackOnExtraAttackNumChange::OnActorReloadEnd()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd5e]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xc38]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xd5e]
L0011  ldr      w8, [x19, #0x38]
L0012  cmp      w8, #1
L0013  b.lt     L0046
L0014  ldr      w8, [x19, #0x3c]
L0015  cmp      w8, #1
L0016  b.lt     L0046
L0017  ldr      w8, [x19, #0x40]
L0018  tbnz     w8, #0x1f, L0046
L0019  ldr      x0, [x19, #0x20]
L0020  cbz      x0, L0053
L0021  adrp     x8, ext_00001
L0022  ldr      x8, [x8, #0xc38]
L0023  ldr      x1, [x8]
L0024  bl       ext_00051
L0025  cbz      x0, L0046
L0026  ldr      x0, [x0, #0x20]
L0027  cbz      x0, L0053
L0028  mov      x1, xzr
L0029  bl       HeroSkill::get_ExtraAttackNum
L0030  ldr      x2, [x19, #0x20]
L0031  cbz      x2, L0053
L0032  ldp      w8, w1, [x19, #0x38]
L0033  ldr      w9, [x19, #0x40]
L0034  sdiv     w8, w0, w8
L0035  ldr      x0, [x2, #0xa0]
L0036  mul      w4, w8, w9
L0037  cmp      w4, #0
L0038  b.le     L0049
L0039  cbz      x0, L0053
L0040  ldp      x19, x30, [sp, #0x10]
L0041  mov      w3, wzr
L0042  mov      w5, wzr
L0043  mov      w6, wzr
L0044  ldr      x20, [sp], #0x20
L0045  b        BuffManger::AddBuff
L0046  ldp      x19, x30, [sp, #0x10]
L0047  ldr      x20, [sp], #0x20
L0048  ret
L0049  cbz      x0, L0053
L0050  ldp      x19, x30, [sp, #0x10]
L0051  ldr      x20, [sp], #0x20
L0052  b        BuffManger::RmvBuff
L0053  bl       ext_00011

; 98920  BuffFuncSetBuffStackOnExtraAttackNumChange::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd5f]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00023
L0007  ldr      x0, [x0, #0xb28]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0x28]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xd5f]
L0014  ldr      x8, [x19, #0x20]
L0015  cbz      x8, L0036
L0016  adrp     x9, ext_00023
L0017  ldr      x9, [x9, #0xb28]
L0018  adrp     x21, ext_00241
L0019  ldr      x20, [x8, #0x200]
L0020  ldr      x0, [x9]
L0021  ldr      x21, [x21, #0x28]
L0022  bl       ext_00004
L0023  ldr      x2, [x21]
L0024  mov      x1, x19
L0025  mov      x3, xzr
L0026  mov      x21, x0
L0027  bl       ext_00024
L0028  cbz      x20, L0036
L0029  ldp      x19, x30, [sp, #0x10]
L0030  mov      w1, #0x1f
L0031  mov      x0, x20
L0032  mov      x2, x21
L0033  mov      x3, xzr
L0034  ldp      x21, x20, [sp], #0x20
L0035  b        ActorEntityEventDispatcher::RemoveEventListener
L0036  bl       ext_00011

; 98921  BuffFuncSetBuffStackOnExtraAttackNumChange::.ctor()
L0000  mov      x1, xzr
L0001  b        BuffBaseFunc::.ctor
