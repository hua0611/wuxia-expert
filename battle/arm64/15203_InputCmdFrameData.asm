; 102355  InputCmdFrameData::.ctor(frameId)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x23, ext_00184
L0005  adrp     x21, ext_00184
L0006  ldrb     w8, [x22, #0xb5f]
L0007  ldr      x23, [x23, #0x328]
L0008  ldr      x21, [x21, #0x330]
L0009  mov      w19, w1
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0020
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0x330]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00184
L0016  ldr      x0, [x0, #0x328]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x22, #0xb5f]
L0020  ldr      x0, [x23]
L0021  bl       ext_00004
L0022  ldr      x1, [x21]
L0023  mov      x21, x0
L0024  bl       ext_00055
L0025  mov      x0, x20
L0026  mov      x1, xzr
L0027  str      x21, [x20, #0x20]
L0028  bl       ext_00015
L0029  str      w19, [x20, #0x10]
L0030  ldp      x19, x30, [sp, #0x20]
L0031  ldp      x21, x20, [sp, #0x10]
L0032  ldp      x23, x22, [sp], #0x30
L0033  ret

; 102356  InputCmdFrameData::AddCmd(cmdData)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xb60]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00184
L0008  ldr      x0, [x0, #0x338]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xb60]
L0012  cbz      x19, L0046
L0013  ldrb     w8, [x19, #0x10]
L0014  cmp      w8, #9
L0015  b.ne     L0018
L0016  str      x19, [x20, #0x18]
L0017  b        L0036
L0018  ldr      x0, [x20, #0x20]
L0019  cbz      x0, L0046
L0020  adrp     x9, ext_00184
L0021  ldr      x9, [x9, #0x338]
L0022  ldr      w10, [x0, #0x1c]
L0023  ldr      x8, [x0, #0x10]
L0024  ldr      x9, [x9]
L0025  add      w10, w10, #1
L0026  str      w10, [x0, #0x1c]
L0027  cbz      x8, L0046
L0028  ldrsw    x10, [x0, #0x18]
L0029  ldr      w11, [x8, #0x18]
L0030  cmp      w10, w11
L0031  b.hs     L0039
L0032  add      w9, w10, #1
L0033  add      x8, x8, x10, lsl #3
L0034  str      w9, [x0, #0x18]
L0035  str      x19, [x8, #0x20]
L0036  ldp      x19, x30, [sp, #0x10]
L0037  ldp      x21, x20, [sp], #0x20
L0038  ret
L0039  ldr      x8, [x9, #0x20]
L0040  mov      x1, x19
L0041  ldp      x19, x30, [sp, #0x10]
L0042  ldr      x8, [x8, #0xc0]
L0043  ldr      x2, [x8, #0x70]
L0044  ldp      x21, x20, [sp], #0x20
L0045  b        ext_00075
L0046  bl       ext_00011
