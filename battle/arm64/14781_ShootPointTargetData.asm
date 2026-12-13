; 99712  ShootPointTargetData::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00184
L0004  ldrb     w8, [x20, #0xf4d]
L0005  ldr      x21, [x21, #0x950]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00184
L0009  ldr      x0, [x0, #0x950]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xf4d]
L0013  ldr      x0, [x21]
L0014  bl       ext_00004
L0015  mov      x20, x0
L0016  bl       DamageInfo::.ctor
L0017  mov      x0, x19
L0018  mov      x1, xzr
L0019  str      x20, [x19, #0x10]
L0020  bl       ext_00015
L0021  ldr      x8, [x19, #0x10]
L0022  cbz      x8, L0028
L0023  mov      w9, #3
L0024  str      w9, [x8, #0x8c]
L0025  ldp      x19, x30, [sp, #0x10]
L0026  ldp      x21, x20, [sp], #0x20
L0027  ret
L0028  bl       ext_00011

; 99713  ShootPointTargetData::InitFromPool()
L0000  str      x30, [sp, #-0x10]!
L0001  mov      x8, x0
L0002  ldr      x0, [x0, #0x10]
L0003  str      xzr, [x8, #0x18]
L0004  cbz      x0, L0007
L0005  ldr      x30, [sp], #0x10
L0006  b        DamageInfo::Reset
L0007  bl       ext_00011

; 99714  ShootPointTargetData::Destroy()
L0000  str      x30, [sp, #-0x10]!
L0001  mov      x8, x0
L0002  ldr      x0, [x0, #0x10]
L0003  str      xzr, [x8, #0x18]
L0004  cbz      x0, L0007
L0005  ldr      x30, [sp], #0x10
L0006  b        DamageInfo::Reset
L0007  bl       ext_00011
