; 98791  BuffFuncGetBuffPlaySkill::OnCreate()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd01]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xd01]
L0011  ldr      x8, [x19, #0x18]
L0012  cbz      x8, L0047
L0013  ldr      x20, [x8, #0x18]
L0014  cbz      x20, L0047
L0015  adrp     x8, ext_00001
L0016  ldr      x8, [x8, #0x698]
L0017  ldr      x0, [x8]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0021
L0020  bl       ext_00016
L0021  ldr      w8, [x20, #0x18]
L0022  cbz      w8, L0048
L0023  add      x0, x20, #0x20
L0024  mov      x1, xzr
L0025  bl       FP::AsInt
L0026  ldr      x8, [x19, #0x20]
L0027  str      w0, [x19, #0x38]
L0028  cbz      x8, L0047
L0029  mov      w1, w0
L0030  ldr      x0, [x8, #0x228]
L0031  cbz      x0, L0047
L0032  mov      x2, xzr
L0033  bl       SkillCaster::StopAttachSkill
L0034  ldr      x8, [x19, #0x20]
L0035  cbz      x8, L0047
L0036  ldr      x0, [x8, #0x228]
L0037  cbz      x0, L0047
L0038  ldr      w1, [x19, #0x38]
L0039  ldp      x19, x30, [sp, #0x10]
L0040  mov      w3, #1
L0041  mov      x2, xzr
L0042  mov      w4, wzr
L0043  mov      x5, xzr
L0044  mov      x6, xzr
L0045  ldr      x20, [sp], #0x20
L0046  b        SkillCaster::PlaySkill
L0047  bl       ext_00011
L0048  bl       ext_00012

; 98792  BuffFuncGetBuffPlaySkill::.ctor()
L0000  mov      x1, xzr
L0001  b        BuffBaseFunc::.ctor
