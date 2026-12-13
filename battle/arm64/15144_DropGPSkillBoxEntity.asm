; 101971  DropGPSkillBoxEntity::.ctor(context)
L0000  b        DropItemEntity::.ctor

; 101972  DropGPSkillBoxEntity::SetVisualTime()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xa8e]
L0005  ldr      x20, [x20, #0x9b8]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x9b8]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xa8e]
L0013  ldr      x0, [x20]
L0014  bl       ext_00030
L0015  cbz      x0, L0032
L0016  mov      w1, #0xaa
L0017  mov      x2, xzr
L0018  bl       ParamConfigMgr::GetFloatParam
L0019  str      x0, [x19, #0xa8]
L0020  ldr      x0, [x20]
L0021  bl       ext_00030
L0022  cbz      x0, L0032
L0023  mov      w1, #0x208
L0024  mov      x2, xzr
L0025  bl       ParamConfigMgr::GetFloatParam
L0026  mov      w8, #2
L0027  str      x0, [x19, #0xb8]
L0028  str      w8, [x19, #0x68]
L0029  ldp      x19, x30, [sp, #0x10]
L0030  ldp      x21, x20, [sp], #0x20
L0031  ret
L0032  bl       ext_00011

; 101973  DropGPSkillBoxEntity::OnDestroyStateCallBack()
L0000  ret

; 101974  DropGPSkillBoxEntity::OnDestroy()
L0000  ret
