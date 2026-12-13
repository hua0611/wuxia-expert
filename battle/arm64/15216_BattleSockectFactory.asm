; 102454  BattleSockectFactory::CreateBattleSocket()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_00000
L0003  adrp     x20, ext_00184
L0004  ldrb     w8, [x19, #0xb86]
L0005  ldr      x20, [x20, #0x478]
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00184
L0008  ldr      x0, [x0, #0x478]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00184
L0011  ldr      x0, [x0, #0x480]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x19, #0xb86]
L0015  ldr      x8, [x20]
L0016  ldr      x8, [x8, #0xb8]
L0017  ldr      x8, [x8]
L0018  cbz      x8, L0025
L0019  ldr      x2, [x8, #0x18]
L0020  ldr      x0, [x8, #0x40]
L0021  ldr      x1, [x8, #0x28]
L0022  ldp      x19, x30, [sp, #0x10]
L0023  ldr      x20, [sp], #0x20
L0024  br       x2
L0025  adrp     x8, ext_00184
L0026  ldr      x8, [x8, #0x480]
L0027  ldr      x0, [x8]
L0028  bl       ext_00004
L0029  mov      x19, x0
L0030  bl       UdpSocket::.ctor
L0031  mov      x0, x19
L0032  ldp      x19, x30, [sp, #0x10]
L0033  ldr      x20, [sp], #0x20
L0034  ret

; 102455  BattleSockectFactory::SetCreateFunc(createFunc)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00184
L0004  ldrb     w8, [x20, #0xb87]
L0005  ldr      x21, [x21, #0x478]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00184
L0009  ldr      x0, [x0, #0x478]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xb87]
L0013  ldr      x8, [x21]
L0014  ldr      x8, [x8, #0xb8]
L0015  str      x19, [x8]
L0016  ldp      x19, x30, [sp, #0x10]
L0017  ldp      x21, x20, [sp], #0x20
L0018  ret
