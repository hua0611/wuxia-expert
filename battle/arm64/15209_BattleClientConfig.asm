; 102379  BattleClientConfig::.ctor()
L0000  adrp     x9, ext_00255
L0001  ldr      d1, [x9, #0x228]
L0002  mov      w8, #0xcccd
L0003  movk     w8, #0x3e4c, lsl #16
L0004  movi     v0.2s, #0x40, lsl #24
L0005  mov      w9, #3
L0006  mov      x1, xzr
L0007  str      w8, [x0, #0x10]
L0008  stur     d0, [x0, #0x1c]
L0009  stur     d1, [x0, #0x14]
L0010  str      w9, [x0, #0x24]
L0011  b        ext_00015
