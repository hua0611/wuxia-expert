; 99914  SkillClearHandle::.ctor(elemData)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x23, ext_00241
L0005  adrp     x22, ext_00241
L0006  ldrb     w8, [x21, #0xfb7]
L0007  ldr      x23, [x23, #0xf50]
L0008  ldr      x22, [x22, #0xf58]
L0009  mov      x19, x1
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0020
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0xf50]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00241
L0016  ldr      x0, [x0, #0xf58]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x21, #0xfb7]
L0020  ldr      x0, [x23]
L0021  bl       ext_00004
L0022  mov      x1, xzr
L0023  mov      x21, x0
L0024  bl       ext_00015
L0025  str      x21, [x20, #0x48]
L0026  ldr      x2, [x22]
L0027  mov      x0, x20
L0028  mov      x1, x19
L0029  ldp      x19, x30, [sp, #0x20]
L0030  ldp      x21, x20, [sp, #0x10]
L0031  ldp      x23, x22, [sp], #0x30
L0032  b        ext_00022

; 99915  SkillClearHandle::OnInit()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xfb8]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00241
L0007  ldr      x0, [x0, #0xf60]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xfb8]
L0011  ldr      x8, [x19, #0x18]
L0012  cbz      x8, L0021
L0013  ldr      x9, [x19, #0x48]
L0014  cbz      x9, L0021
L0015  ldr      x8, [x8, #0x10]
L0016  ldr      x10, [x19, #0x40]
L0017  stp      x8, x10, [x9, #0x10]
L0018  ldp      x19, x30, [sp, #0x10]
L0019  ldr      x20, [sp], #0x20
L0020  ret
L0021  bl       ext_00011

; 99916  SkillClearHandle::OnStart(playData, eventType)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x48]
L0002  cbz      x8, L0007
L0003  ldr      x1, [x0, #0x18]
L0004  mov      x0, x8
L0005  ldr      x30, [sp], #0x10
L0006  b        SkillClearComm::Trigger
L0007  bl       ext_00011
