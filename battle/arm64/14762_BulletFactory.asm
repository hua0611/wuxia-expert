; 99543  BulletFactory::CreateFlyBulletObejct(context)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00241
L0004  ldrb     w8, [x21, #0xed3]
L0005  ldr      x20, [x20, #0x8a0]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #0x8a8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x8a0]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xed3]
L0016  ldr      x0, [x20]
L0017  bl       ext_00030
L0018  cbz      x0, L0037
L0019  adrp     x8, ext_00241
L0020  ldr      x8, [x8, #0x8a8]
L0021  ldr      x1, [x8]
L0022  bl       ext_00058
L0023  ldr      x8, [x20]
L0024  mov      x20, x0
L0025  mov      x0, x8
L0026  bl       ext_00030
L0027  cbz      x20, L0037
L0028  str      x0, [x20, #0x438]
L0029  mov      x0, x20
L0030  mov      x1, x19
L0031  mov      x2, xzr
L0032  bl       Entity::InitEntity
L0033  ldp      x19, x30, [sp, #0x10]
L0034  mov      x0, x20
L0035  ldp      x21, x20, [sp], #0x20
L0036  ret
L0037  bl       ext_00011

; 99544  BulletFactory::CreateShootPointBulletObject(context)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00241
L0004  ldrb     w8, [x21, #0xed4]
L0005  ldr      x20, [x20, #0x8b0]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #0x8b8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x8b0]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xed4]
L0016  ldr      x0, [x20]
L0017  bl       ext_00030
L0018  cbz      x0, L0037
L0019  adrp     x8, ext_00241
L0020  ldr      x8, [x8, #0x8b8]
L0021  ldr      x1, [x8]
L0022  bl       ext_00058
L0023  ldr      x8, [x20]
L0024  mov      x20, x0
L0025  mov      x0, x8
L0026  bl       ext_00030
L0027  cbz      x20, L0037
L0028  str      x0, [x20, #0x220]
L0029  mov      x0, x20
L0030  mov      x1, x19
L0031  mov      x2, xzr
L0032  bl       Entity::InitEntity
L0033  ldp      x19, x30, [sp, #0x10]
L0034  mov      x0, x20
L0035  ldp      x21, x20, [sp], #0x20
L0036  ret
L0037  bl       ext_00011

; 99545  BulletFactory::CreateRayBulletObject(context)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00241
L0004  ldrb     w8, [x21, #0xed5]
L0005  ldr      x20, [x20, #0x8c0]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #0x8c8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x8c0]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xed5]
L0016  ldr      x0, [x20]
L0017  bl       ext_00030
L0018  cbz      x0, L0037
L0019  adrp     x8, ext_00241
L0020  ldr      x8, [x8, #0x8c8]
L0021  ldr      x1, [x8]
L0022  bl       ext_00058
L0023  ldr      x8, [x20]
L0024  mov      x20, x0
L0025  mov      x0, x8
L0026  bl       ext_00030
L0027  cbz      x20, L0037
L0028  str      x0, [x20, #0x168]
L0029  mov      x0, x20
L0030  mov      x1, x19
L0031  mov      x2, xzr
L0032  bl       Entity::InitEntity
L0033  ldp      x19, x30, [sp, #0x10]
L0034  mov      x0, x20
L0035  ldp      x21, x20, [sp], #0x20
L0036  ret
L0037  bl       ext_00011

; 99546  BulletFactory::CreateFocusLaserBulletObejct(context)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00241
L0004  ldrb     w8, [x21, #0xed6]
L0005  ldr      x20, [x20, #0x8d0]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #0x8d8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x8d0]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xed6]
L0016  ldr      x0, [x20]
L0017  bl       ext_00030
L0018  cbz      x0, L0037
L0019  adrp     x8, ext_00241
L0020  ldr      x8, [x8, #0x8d8]
L0021  ldr      x1, [x8]
L0022  bl       ext_00058
L0023  ldr      x8, [x20]
L0024  mov      x20, x0
L0025  mov      x0, x8
L0026  bl       ext_00030
L0027  cbz      x20, L0037
L0028  str      x0, [x20, #0x168]
L0029  mov      x0, x20
L0030  mov      x1, x19
L0031  mov      x2, xzr
L0032  bl       Entity::InitEntity
L0033  ldp      x19, x30, [sp, #0x10]
L0034  mov      x0, x20
L0035  ldp      x21, x20, [sp], #0x20
L0036  ret
L0037  bl       ext_00011

; 99547  BulletFactory::CreateLightChainBullet(context)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00241
L0004  ldrb     w8, [x21, #0xed7]
L0005  ldr      x20, [x20, #0x8e0]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #0x8e8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x8e0]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xed7]
L0016  ldr      x0, [x20]
L0017  bl       ext_00030
L0018  cbz      x0, L0037
L0019  adrp     x8, ext_00241
L0020  ldr      x8, [x8, #0x8e8]
L0021  ldr      x1, [x8]
L0022  bl       ext_00058
L0023  ldr      x8, [x20]
L0024  mov      x20, x0
L0025  mov      x0, x8
L0026  bl       ext_00030
L0027  cbz      x20, L0037
L0028  str      x0, [x20, #0x170]
L0029  mov      x0, x20
L0030  mov      x1, x19
L0031  mov      x2, xzr
L0032  bl       Entity::InitEntity
L0033  ldp      x19, x30, [sp, #0x10]
L0034  mov      x0, x20
L0035  ldp      x21, x20, [sp], #0x20
L0036  ret
L0037  bl       ext_00011
