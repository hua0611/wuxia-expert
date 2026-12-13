; 102549  FrameCmdSmallGameMoveWeapon::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00018
L0004  ldrb     w8, [x21, #0xba5]
L0005  ldr      x20, [x20, #0xea8]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00018
L0009  ldr      x0, [x0, #0xea8]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xba5]
L0013  mov      x0, x19
L0014  mov      x1, xzr
L0015  bl       ext_00015
L0016  ldr      x0, [x20]
L0017  mov      w1, #0x19
L0018  bl       ext_00007
L0019  str      x0, [x19, #0x20]
L0020  ldp      x19, x30, [sp, #0x10]
L0021  ldp      x21, x20, [sp], #0x20
L0022  ret

; 102550  FrameCmdSmallGameMoveWeapon::create()
L0000  ret

; 102551  FrameCmdSmallGameMoveWeapon::CopyTo(other)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xba6]
L0004  mov      x20, x1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00184
L0008  ldr      x0, [x0, #0x710]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xba6]
L0012  ldr      x21, [x20]
L0013  cbnz     x21, L0022
L0014  adrp     x8, ext_00184
L0015  ldr      x8, [x8, #0x710]
L0016  ldr      x0, [x8]
L0017  bl       ext_00004
L0018  mov      x21, x0
L0019  bl       FrameCmdSmallGameMoveWeapon::.ctor
L0020  str      x21, [x20]
L0021  cbz      x21, L0056
L0022  ldr      w8, [x19, #0x10]
L0023  str      w8, [x21, #0x10]
L0024  ldrb     w8, [x19, #0x14]
L0025  strb     w8, [x21, #0x14]
L0026  ldr      w8, [x19, #0x18]
L0027  str      w8, [x21, #0x18]
L0028  ldr      w8, [x19, #0x18]
L0029  cmp      w8, #1
L0030  b.lt     L0052
L0031  ldr      x12, [x19, #0x20]
L0032  cbz      x12, L0056
L0033  ldr      x9, [x21, #0x20]
L0034  ldr      w10, [x12, #0x18]
L0035  mov      x8, xzr
L0036  add      x12, x12, #0x20
L0037  add      x11, x9, #0x20
L0038  cmp      x8, x10
L0039  b.hs     L0055
L0040  cbz      x9, L0056
L0041  ldr      w13, [x9, #0x18]
L0042  cmp      x8, x13
L0043  b.hs     L0055
L0044  ldr      w13, [x12, x8, lsl #2]
L0045  cmp      x8, #0x17
L0046  str      w13, [x11, x8, lsl #2]
L0047  b.hi     L0052
L0048  ldrsw    x13, [x19, #0x18]
L0049  add      x8, x8, #1
L0050  cmp      x8, x13
L0051  b.lt     L0038
L0052  ldp      x19, x30, [sp, #0x10]
L0053  ldp      x21, x20, [sp], #0x20
L0054  ret
L0055  bl       ext_00012
L0056  bl       ext_00011

; 102552  FrameCmdSmallGameMoveWeapon::pack(destBuf, cutVer, stack)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0052
L0003  mov      x19, x1
L0004  ldr      w1, [x0, #0x10]
L0005  mov      x20, x0
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00558
L0009  cbnz     w0, L0020
L0010  ldrb     w1, [x20, #0x14]
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00557
L0014  cbnz     w0, L0020
L0015  ldr      w1, [x20, #0x18]
L0016  mov      x0, x19
L0017  mov      x2, xzr
L0018  bl       ext_00560
L0019  cbz      w0, L0023
L0020  ldp      x19, x30, [sp, #0x10]
L0021  ldp      x21, x20, [sp], #0x20
L0022  ret
L0023  ldr      w8, [x20, #0x18]
L0024  tbnz     w8, #0x1f, L0046
L0025  cmp      w8, #0x19
L0026  b.gt     L0048
L0027  cmp      w8, #1
L0028  b.lt     L0050
L0029  mov      x21, xzr
L0030  ldr      x8, [x20, #0x20]
L0031  cbz      x8, L0052
L0032  ldr      w9, [x8, #0x18]
L0033  cmp      x21, x9
L0034  b.hs     L0053
L0035  add      x8, x8, x21, lsl #2
L0036  ldr      w1, [x8, #0x20]
L0037  mov      x0, x19
L0038  mov      x2, xzr
L0039  bl       ext_00560
L0040  cbnz     w0, L0020
L0041  ldrsw    x8, [x20, #0x18]
L0042  add      x21, x21, #1
L0043  cmp      x21, x8
L0044  b.lt     L0030
L0045  b        L0020
L0046  mov      w0, #-6
L0047  b        L0020
L0048  mov      w0, #-7
L0049  b        L0020
L0050  mov      w0, wzr
L0051  b        L0020
L0052  bl       ext_00011
L0053  bl       ext_00012

; 102553  FrameCmdSmallGameMoveWeapon::unpack(srcBuf, cutVer, stack)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  cbz      x1, L0056
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  add      x1, x0, #0x10
L0007  mov      x0, x19
L0008  mov      x2, xzr
L0009  bl       ext_00373
L0010  cbnz     w0, L0022
L0011  add      x1, x20, #0x14
L0012  mov      x0, x19
L0013  mov      x2, xzr
L0014  bl       ext_00559
L0015  cbnz     w0, L0022
L0016  add      x21, x20, #0x18
L0017  mov      x0, x19
L0018  mov      x1, x21
L0019  mov      x2, xzr
L0020  bl       ext_00561
L0021  cbz      w0, L0026
L0022  ldp      x19, x30, [sp, #0x20]
L0023  ldp      x21, x20, [sp, #0x10]
L0024  ldp      x23, x22, [sp], #0x30
L0025  ret
L0026  ldr      w8, [x21]
L0027  tbnz     w8, #0x1f, L0050
L0028  cmp      w8, #0x19
L0029  b.gt     L0052
L0030  cmp      w8, #1
L0031  b.lt     L0054
L0032  mov      x22, xzr
L0033  mov      w23, #0x20
L0034  ldr      x8, [x20, #0x20]
L0035  cbz      x8, L0056
L0036  ldr      w9, [x8, #0x18]
L0037  cmp      x22, x9
L0038  b.hs     L0057
L0039  add      x1, x8, x23
L0040  mov      x0, x19
L0041  mov      x2, xzr
L0042  bl       ext_00561
L0043  cbnz     w0, L0022
L0044  ldrsw    x8, [x21]
L0045  add      x22, x22, #1
L0046  add      x23, x23, #4
L0047  cmp      x22, x8
L0048  b.lt     L0034
L0049  b        L0022
L0050  mov      w0, #-6
L0051  b        L0022
L0052  mov      w0, #-7
L0053  b        L0022
L0054  mov      w0, wzr
L0055  b        L0022
L0056  bl       ext_00011
L0057  bl       ext_00012
