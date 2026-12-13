; 102544  FrameCmdReRandomSmallGameWeapon::create()
L0000  ret

; 102545  FrameCmdReRandomSmallGameWeapon::CopyTo(other)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xba4]
L0004  mov      x20, x1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00184
L0008  ldr      x0, [x0, #0x708]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xba4]
L0012  ldr      x21, [x20]
L0013  cbnz     x21, L0023
L0014  adrp     x8, ext_00184
L0015  ldr      x8, [x8, #0x708]
L0016  ldr      x0, [x8]
L0017  bl       ext_00004
L0018  mov      x1, xzr
L0019  mov      x21, x0
L0020  bl       ext_00015
L0021  str      x21, [x20]
L0022  cbz      x21, L0028
L0023  ldr      w8, [x19, #0x10]
L0024  str      w8, [x21, #0x10]
L0025  ldp      x19, x30, [sp, #0x10]
L0026  ldp      x21, x20, [sp], #0x20
L0027  ret
L0028  bl       ext_00011

; 102546  FrameCmdReRandomSmallGameWeapon::pack(destBuf, cutVer, stack)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0008
L0002  mov      x8, x1
L0003  ldr      w1, [x0, #0x10]
L0004  mov      x0, x8
L0005  mov      x2, xzr
L0006  ldr      x30, [sp], #0x10
L0007  b        ext_00558
L0008  bl       ext_00011

; 102547  FrameCmdReRandomSmallGameWeapon::unpack(srcBuf, cutVer, stack)
L0000  cbz      x1, L0006
L0001  mov      x8, x1
L0002  add      x1, x0, #0x10
L0003  mov      x0, x8
L0004  mov      x2, xzr
L0005  b        ext_00373
L0006  str      x30, [sp, #-0x10]!
L0007  bl       ext_00011

; 102548  FrameCmdReRandomSmallGameWeapon::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
