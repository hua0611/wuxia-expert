; 98931  BuffFuncTriggerShootEventOnDie::OnCreate()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd66]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xd66]
L0011  ldr      x8, [x19, #0x18]
L0012  cbz      x8, L0041
L0013  ldr      x20, [x8, #0x18]
L0014  cbz      x20, L0041
L0015  adrp     x8, ext_00001
L0016  ldr      x8, [x8, #0x698]
L0017  ldr      x0, [x8]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0021
L0020  bl       ext_00016
L0021  ldr      w8, [x20, #0x18]
L0022  cbz      w8, L0042
L0023  add      x0, x20, #0x20
L0024  mov      x1, xzr
L0025  bl       FP::AsInt
L0026  ldr      x8, [x19, #0x18]
L0027  str      w0, [x19, #0x38]
L0028  cbz      x8, L0041
L0029  ldr      x8, [x8, #0x18]
L0030  cbz      x8, L0041
L0031  ldr      w9, [x8, #0x18]
L0032  cmp      w9, #1
L0033  b.ls     L0042
L0034  add      x0, x8, #0x28
L0035  mov      x1, xzr
L0036  bl       FP::AsInt
L0037  str      w0, [x19, #0x3c]
L0038  ldp      x19, x30, [sp, #0x10]
L0039  ldr      x20, [sp], #0x20
L0040  ret
L0041  bl       ext_00011
L0042  bl       ext_00012

; 98932  BuffFuncTriggerShootEventOnDie::OnDied()
L0000  sub      sp, sp, #0x80
L0001  stp      x23, x22, [sp, #0x50]
L0002  stp      x21, x20, [sp, #0x60]
L0003  stp      x19, x30, [sp, #0x70]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xd67]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #0x40]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x48]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0x50]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0xd67]
L0019  ldr      w8, [x19, #0x38]
L0020  cbz      w8, L0077
L0021  ldr      x0, [x19, #0x28]
L0022  mov      x1, xzr
L0023  bl       ActorEntityHelper::IsDied
L0024  tbnz     w0, #0, L0077
L0025  adrp     x23, ext_00241
L0026  ldr      x23, [x23, #0x50]
L0027  ldr      x0, [x23]
L0028  bl       ext_00030
L0029  cbz      x0, L0082
L0030  adrp     x8, ext_00241
L0031  ldr      x8, [x8, #0x40]
L0032  ldr      x1, [x8]
L0033  bl       ext_00058
L0034  ldr      x21, [x19, #0x20]
L0035  cbz      x21, L0082
L0036  ldr      w22, [x19, #0x3c]
L0037  mov      x20, x0
L0038  add      x8, sp, #0x18
L0039  mov      x0, x21
L0040  mov      x1, xzr
L0041  bl       ActorEntity::get_Forward
L0042  ldur     q0, [sp, #0x18]
L0043  ldr      x8, [sp, #0x28]
L0044  str      q0, [sp, #0x30]
L0045  str      x8, [sp, #0x40]
L0046  cbz      x20, L0082
L0047  ldr      q0, [sp, #0x30]
L0048  ldr      x8, [sp, #0x40]
L0049  mov      x3, sp
L0050  mov      x0, x20
L0051  mov      x1, x21
L0052  mov      w2, w22
L0053  mov      x4, xzr
L0054  mov      x5, xzr
L0055  str      q0, [sp]
L0056  str      x8, [sp, #0x10]
L0057  bl       SkillTriggleShootData::Set
L0058  ldr      x8, [x19, #0x28]
L0059  cbz      x8, L0082
L0060  ldr      x8, [x8, #0x228]
L0061  cbz      x8, L0082
L0062  ldr      x0, [x8, #0x38]
L0063  cbz      x0, L0082
L0064  ldr      w1, [x19, #0x38]
L0065  mov      x2, x20
L0066  mov      w3, wzr
L0067  mov      x4, xzr
L0068  bl       SkillRepeatMgr::TriggerShootEvent
L0069  ldr      x0, [x23]
L0070  bl       ext_00030
L0071  cbz      x0, L0082
L0072  adrp     x8, ext_00241
L0073  ldr      x8, [x8, #0x48]
L0074  mov      x1, x20
L0075  ldr      x2, [x8]
L0076  bl       ext_00065
L0077  ldp      x19, x30, [sp, #0x70]
L0078  ldp      x21, x20, [sp, #0x60]
L0079  ldp      x23, x22, [sp, #0x50]
L0080  add      sp, sp, #0x80
L0081  ret
L0082  bl       ext_00011

; 98933  BuffFuncTriggerShootEventOnDie::.ctor()
L0000  mov      x1, xzr
L0001  b        BuffBaseFunc::.ctor
