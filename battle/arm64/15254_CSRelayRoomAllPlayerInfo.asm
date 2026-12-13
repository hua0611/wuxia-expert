; 102620  CSRelayRoomAllPlayerInfo::.ctor()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x20, ext_00184
L0005  adrp     x22, ext_00184
L0006  ldrb     w8, [x21, #0xbb6]
L0007  ldr      x20, [x20, #0x740]
L0008  ldr      x22, [x22, #0x5e0]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00184
L0012  ldr      x0, [x0, #0x740]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00184
L0015  ldr      x0, [x0, #0x5e0]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xbb6]
L0019  mov      x0, x19
L0020  mov      x1, xzr
L0021  bl       ext_00015
L0022  ldr      x0, [x20]
L0023  mov      w1, #2
L0024  bl       ext_00007
L0025  str      x0, [x19, #0x18]
L0026  mov      x20, x0
L0027  ldr      x0, [x22]
L0028  bl       ext_00004
L0029  mov      x1, xzr
L0030  mov      x21, x0
L0031  bl       ext_00015
L0032  cbz      x20, L0055
L0033  mov      x23, xzr
L0034  cbz      x21, L0040
L0035  ldr      x8, [x20]
L0036  mov      x0, x21
L0037  ldr      x1, [x8, #0x40]
L0038  bl       ext_00019
L0039  cbz      x0, L0061
L0040  ldr      w8, [x20, #0x18]
L0041  cmp      x23, x8
L0042  b.hs     L0060
L0043  add      x8, x20, x23, lsl #3
L0044  cmp      x23, #1
L0045  str      x21, [x8, #0x20]
L0046  b.eq     L0056
L0047  ldr      x0, [x22]
L0048  ldr      x20, [x19, #0x18]
L0049  add      x23, x23, #1
L0050  bl       ext_00004
L0051  mov      x1, xzr
L0052  mov      x21, x0
L0053  bl       ext_00015
L0054  cbnz     x20, L0034
L0055  bl       ext_00011
L0056  ldp      x19, x30, [sp, #0x20]
L0057  ldp      x21, x20, [sp, #0x10]
L0058  ldp      x23, x22, [sp], #0x30
L0059  ret
L0060  bl       ext_00012
L0061  bl       ext_00020
L0062  mov      x1, xzr
L0063  bl       ext_00021

; 102621  CSRelayRoomAllPlayerInfo::pack(destBuf, cutVer, stack)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0037
L0003  mov      x19, x1
L0004  ldrb     w1, [x0, #0x10]
L0005  mov      x20, x0
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00557
L0009  cbnz     w0, L0034
L0010  ldrb     w8, [x20, #0x10]
L0011  cmp      w8, #2
L0012  b.hi     L0033
L0013  cbz      w8, L0031
L0014  mov      x21, xzr
L0015  ldr      x8, [x20, #0x18]
L0016  cbz      x8, L0037
L0017  ldr      w9, [x8, #0x18]
L0018  cmp      w21, w9
L0019  b.hs     L0038
L0020  add      x8, x8, x21, lsl #3
L0021  ldr      x0, [x8, #0x20]
L0022  cbz      x0, L0037
L0023  mov      w2, #1
L0024  mov      x1, x19
L0025  bl       CSRelayRoomPlayerInfo::pack
L0026  cbnz     w0, L0034
L0027  ldrb     w8, [x20, #0x10]
L0028  add      x21, x21, #1
L0029  cmp      w21, w8
L0030  b.lo     L0015
L0031  mov      w0, wzr
L0032  b        L0034
L0033  mov      w0, #-7
L0034  ldp      x19, x30, [sp, #0x10]
L0035  ldp      x21, x20, [sp], #0x20
L0036  ret
L0037  bl       ext_00011
L0038  bl       ext_00012

; 102622  CSRelayRoomAllPlayerInfo::unpack(srcBuf, cutVer, stack)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  cbz      x1, L0040
L0004  add      x21, x0, #0x10
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  mov      x0, x1
L0008  mov      x1, x21
L0009  mov      x2, xzr
L0010  bl       ext_00559
L0011  cbnz     w0, L0036
L0012  ldrb     w8, [x21]
L0013  cmp      w8, #2
L0014  b.hi     L0035
L0015  cbz      w8, L0033
L0016  mov      x22, xzr
L0017  ldr      x8, [x20, #0x18]
L0018  cbz      x8, L0040
L0019  ldr      w9, [x8, #0x18]
L0020  cmp      w22, w9
L0021  b.hs     L0041
L0022  add      x8, x8, x22, lsl #3
L0023  ldr      x0, [x8, #0x20]
L0024  cbz      x0, L0040
L0025  mov      w2, #1
L0026  mov      x1, x19
L0027  bl       CSRelayRoomPlayerInfo::unpack
L0028  cbnz     w0, L0036
L0029  ldrb     w8, [x21]
L0030  add      x22, x22, #1
L0031  cmp      w22, w8
L0032  b.lo     L0017
L0033  mov      w0, wzr
L0034  b        L0036
L0035  mov      w0, #-7
L0036  ldp      x19, x30, [sp, #0x20]
L0037  ldp      x21, x20, [sp, #0x10]
L0038  ldr      x22, [sp], #0x30
L0039  ret
L0040  bl       ext_00011
L0041  bl       ext_00012
