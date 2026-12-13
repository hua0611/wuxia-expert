; 99616  CreateFocusLaserBulletParam::CreateParam(skillElemFocusLaser)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x21, ext_00001
L0005  mov      x19, x8
L0006  ldrb     w8, [x22, #0xf10]
L0007  ldr      x21, [x21, #0x688]
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x688]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x22, #0xf10]
L0015  ldr      x0, [x21]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0020
L0018  bl       ext_00016
L0019  ldr      x0, [x21]
L0020  ldr      x8, [x0, #0xb8]
L0021  str      x20, [x19]
L0022  ldp      x21, x20, [sp, #0x10]
L0023  ldur     q0, [x8, #0x38]
L0024  ldr      x8, [x8, #0x48]
L0025  stur     q0, [x19, #8]
L0026  stp      x8, xzr, [x19, #0x18]
L0027  ldp      x19, x30, [sp, #0x20]
L0028  ldr      x22, [sp], #0x30
L0029  ret
