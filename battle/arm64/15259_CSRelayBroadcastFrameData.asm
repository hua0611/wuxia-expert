; 102641  CSRelayBroadcastFrameData::.ctor()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00000
L0004  adrp     x20, ext_00184
L0005  adrp     x21, ext_00184
L0006  adrp     x22, ext_00184
L0007  ldrb     w8, [x23, #0xbbd]
L0008  ldr      x20, [x20, #0x548]
L0009  ldr      x21, [x21, #0x758]
L0010  ldr      x22, [x22, #0x650]
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0024
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0x548]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00184
L0017  ldr      x0, [x0, #0x758]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00184
L0020  ldr      x0, [x0, #0x650]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x23, #0xbbd]
L0024  mov      x0, x19
L0025  mov      x1, xzr
L0026  bl       ext_00015
L0027  ldr      x0, [x20]
L0028  bl       ext_00004
L0029  mov      x1, xzr
L0030  mov      x20, x0
L0031  bl       ext_00015
L0032  str      x20, [x19, #0x10]
L0033  ldr      x0, [x21]
L0034  mov      w1, #0xa
L0035  bl       ext_00007
L0036  str      x0, [x19, #0x20]
L0037  mov      x20, x0
L0038  ldr      x0, [x22]
L0039  bl       ext_00004
L0040  mov      x21, x0
L0041  bl       CSRelaySyncOneFrameData::.ctor
L0042  cbz      x20, L0064
L0043  mov      w23, #4
L0044  cbz      x21, L0050
L0045  ldr      x8, [x20]
L0046  mov      x0, x21
L0047  ldr      x1, [x8, #0x40]
L0048  bl       ext_00019
L0049  cbz      x0, L0070
L0050  ldr      w8, [x20, #0x18]
L0051  sub      x9, x23, #4
L0052  cmp      x9, x8
L0053  b.hs     L0069
L0054  cmp      x23, #0xd
L0055  str      x21, [x20, x23, lsl #3]
L0056  b.eq     L0065
L0057  ldr      x0, [x22]
L0058  ldr      x20, [x19, #0x20]
L0059  bl       ext_00004
L0060  mov      x21, x0
L0061  bl       CSRelaySyncOneFrameData::.ctor
L0062  add      x23, x23, #1
L0063  cbnz     x20, L0044
L0064  bl       ext_00011
L0065  ldp      x19, x30, [sp, #0x20]
L0066  ldp      x21, x20, [sp, #0x10]
L0067  ldp      x23, x22, [sp], #0x30
L0068  ret
L0069  bl       ext_00012
L0070  bl       ext_00020
L0071  mov      x1, xzr
L0072  bl       ext_00021

; 102642  CSRelayBroadcastFrameData::create()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      x19, x0
L0003  mov      w20, #4
L0004  ldr      x8, [x19, #0x20]
L0005  cbz      x8, L0019
L0006  ldr      w9, [x8, #0x18]
L0007  sub      x10, x20, #4
L0008  cmp      w10, w9
L0009  b.hs     L0020
L0010  ldr      x0, [x8, x20, lsl #3]
L0011  cbz      x0, L0019
L0012  bl       CSRelaySyncOneFrameData::create
L0013  add      x20, x20, #1
L0014  cmp      w20, #0xe
L0015  b.ne     L0004
L0016  ldp      x19, x30, [sp, #0x10]
L0017  ldr      x20, [sp], #0x20
L0018  ret
L0019  bl       ext_00011
L0020  bl       ext_00012

; 102643  CSRelayBroadcastFrameData::pack(destBuf, cutVer, stack)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      x19, x0
L0003  ldr      x0, [x0, #0x10]
L0004  cbz      x0, L0048
L0005  mov      w2, #1
L0006  mov      x20, x1
L0007  bl       CSRelayRoomInfo::pack
L0008  cbnz     w0, L0045
L0009  cbz      x20, L0048
L0010  ldr      w1, [x19, #0x18]
L0011  mov      x0, x20
L0012  mov      x2, xzr
L0013  bl       ext_00558
L0014  cbnz     w0, L0045
L0015  ldrb     w1, [x19, #0x1c]
L0016  mov      x0, x20
L0017  mov      x2, xzr
L0018  bl       ext_00557
L0019  cbnz     w0, L0045
L0020  ldrb     w8, [x19, #0x1c]
L0021  cmp      w8, #0xa
L0022  b.hi     L0042
L0023  cbz      w8, L0044
L0024  mov      x21, xzr
L0025  ldr      x8, [x19, #0x20]
L0026  cbz      x8, L0048
L0027  ldr      w9, [x8, #0x18]
L0028  cmp      w21, w9
L0029  b.hs     L0049
L0030  add      x8, x8, x21, lsl #3
L0031  ldr      x0, [x8, #0x20]
L0032  cbz      x0, L0048
L0033  mov      w2, #1
L0034  mov      x1, x20
L0035  bl       CSRelaySyncOneFrameData::pack
L0036  cbnz     w0, L0045
L0037  ldrb     w8, [x19, #0x1c]
L0038  add      x21, x21, #1
L0039  cmp      w21, w8
L0040  b.lo     L0025
L0041  b        L0045
L0042  mov      w0, #-7
L0043  b        L0045
L0044  mov      w0, wzr
L0045  ldp      x19, x30, [sp, #0x10]
L0046  ldp      x21, x20, [sp], #0x20
L0047  ret
L0048  bl       ext_00011
L0049  bl       ext_00012

; 102644  CSRelayBroadcastFrameData::unpack(srcBuf, cutVer, stack)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  mov      x19, x0
L0004  ldr      x0, [x0, #0x10]
L0005  cbz      x0, L0051
L0006  mov      w2, #1
L0007  mov      x20, x1
L0008  bl       CSRelayRoomInfo::unpack
L0009  cbnz     w0, L0047
L0010  cbz      x20, L0051
L0011  add      x1, x19, #0x18
L0012  mov      x0, x20
L0013  mov      x2, xzr
L0014  bl       ext_00373
L0015  cbnz     w0, L0047
L0016  add      x21, x19, #0x1c
L0017  mov      x0, x20
L0018  mov      x1, x21
L0019  mov      x2, xzr
L0020  bl       ext_00559
L0021  cbnz     w0, L0047
L0022  ldrb     w8, [x21]
L0023  cmp      w8, #0xa
L0024  b.hi     L0044
L0025  cbz      w8, L0046
L0026  mov      x22, xzr
L0027  ldr      x8, [x19, #0x20]
L0028  cbz      x8, L0051
L0029  ldr      w9, [x8, #0x18]
L0030  cmp      w22, w9
L0031  b.hs     L0052
L0032  add      x8, x8, x22, lsl #3
L0033  ldr      x0, [x8, #0x20]
L0034  cbz      x0, L0051
L0035  mov      w2, #1
L0036  mov      x1, x20
L0037  bl       CSRelaySyncOneFrameData::unpack
L0038  cbnz     w0, L0047
L0039  ldrb     w8, [x21]
L0040  add      x22, x22, #1
L0041  cmp      w22, w8
L0042  b.lo     L0027
L0043  b        L0047
L0044  mov      w0, #-7
L0045  b        L0047
L0046  mov      w0, wzr
L0047  ldp      x19, x30, [sp, #0x20]
L0048  ldp      x21, x20, [sp, #0x10]
L0049  ldr      x22, [sp], #0x30
L0050  ret
L0051  bl       ext_00011
L0052  bl       ext_00012
