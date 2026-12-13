; 102632  CSRelaySyncOneFrameData::.ctor()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x20, ext_00184
L0005  adrp     x22, ext_00184
L0006  ldrb     w8, [x21, #0xbba]
L0007  ldr      x20, [x20, #0x750]
L0008  ldr      x22, [x22, #0x4b0]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00184
L0012  ldr      x0, [x0, #0x750]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00184
L0015  ldr      x0, [x0, #0x4b0]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xbba]
L0019  mov      x0, x19
L0020  mov      x1, xzr
L0021  bl       ext_00015
L0022  ldr      x0, [x20]
L0023  mov      w1, #2
L0024  bl       ext_00007
L0025  str      x0, [x19, #0x20]
L0026  mov      x20, x0
L0027  ldr      x0, [x22]
L0028  bl       ext_00004
L0029  mov      x21, x0
L0030  bl       CSRelayOnePlayerFrameCmd::.ctor
L0031  cbz      x20, L0053
L0032  mov      x23, xzr
L0033  cbz      x21, L0039
L0034  ldr      x8, [x20]
L0035  mov      x0, x21
L0036  ldr      x1, [x8, #0x40]
L0037  bl       ext_00019
L0038  cbz      x0, L0059
L0039  ldr      w8, [x20, #0x18]
L0040  cmp      x23, x8
L0041  b.hs     L0058
L0042  add      x8, x20, x23, lsl #3
L0043  cmp      x23, #1
L0044  str      x21, [x8, #0x20]
L0045  b.eq     L0054
L0046  ldr      x0, [x22]
L0047  ldr      x20, [x19, #0x20]
L0048  add      x23, x23, #1
L0049  bl       ext_00004
L0050  mov      x21, x0
L0051  bl       CSRelayOnePlayerFrameCmd::.ctor
L0052  cbnz     x20, L0033
L0053  bl       ext_00011
L0054  ldp      x19, x30, [sp, #0x20]
L0055  ldp      x21, x20, [sp, #0x10]
L0056  ldp      x23, x22, [sp], #0x30
L0057  ret
L0058  bl       ext_00012
L0059  bl       ext_00020
L0060  mov      x1, xzr
L0061  bl       ext_00021

; 102633  CSRelaySyncOneFrameData::create()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      x19, x0
L0003  mov      x20, xzr
L0004  ldr      x8, [x19, #0x20]
L0005  cbz      x8, L0019
L0006  ldr      w9, [x8, #0x18]
L0007  cmp      w20, w9
L0008  b.hs     L0020
L0009  add      x8, x8, x20, lsl #3
L0010  ldr      x0, [x8, #0x20]
L0011  cbz      x0, L0019
L0012  bl       CSRelayOnePlayerFrameCmd::create
L0013  add      x20, x20, #1
L0014  cmp      w20, #2
L0015  b.ne     L0004
L0016  ldp      x19, x30, [sp, #0x10]
L0017  ldr      x20, [sp], #0x20
L0018  ret
L0019  bl       ext_00011
L0020  bl       ext_00012

; 102634  CSRelaySyncOneFrameData::CopyTo(other)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xbbb]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00184
L0009  ldr      x0, [x0, #0x650]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xbbb]
L0013  ldr      x21, [x19]
L0014  cbnz     x21, L0023
L0015  adrp     x8, ext_00184
L0016  ldr      x8, [x8, #0x650]
L0017  ldr      x0, [x8]
L0018  bl       ext_00004
L0019  mov      x21, x0
L0020  bl       CSRelaySyncOneFrameData::.ctor
L0021  str      x21, [x19]
L0022  cbz      x21, L0069
L0023  ldr      x8, [x20, #0x10]
L0024  str      x8, [x21, #0x10]
L0025  ldrb     w8, [x20, #0x18]
L0026  strb     w8, [x21, #0x18]
L0027  ldrb     w8, [x20, #0x18]
L0028  cbz      w8, L0065
L0029  mov      w21, #4
L0030  mov      w22, #0x20
L0031  ldr      x10, [x20, #0x20]
L0032  cbz      x10, L0069
L0033  ldr      w11, [x10, #0x18]
L0034  sub      x9, x21, #4
L0035  cmp      x9, x11
L0036  b.hs     L0070
L0037  ldr      x0, [x10, x21, lsl #3]
L0038  ldr      x10, [x19]
L0039  cbz      x0, L0050
L0040  cbz      x10, L0069
L0041  ldr      x8, [x10, #0x20]
L0042  cbz      x8, L0069
L0043  ldr      w10, [x8, #0x18]
L0044  cmp      x9, x10
L0045  b.hs     L0070
L0046  add      x1, x8, x22
L0047  bl       CSRelayOnePlayerFrameCmd::CopyTo
L0048  ldrb     w8, [x20, #0x18]
L0049  b        L0057
L0050  cbz      x10, L0069
L0051  ldr      x10, [x10, #0x20]
L0052  cbz      x10, L0069
L0053  ldr      w11, [x10, #0x18]
L0054  cmp      x9, x11
L0055  b.hs     L0070
L0056  str      xzr, [x10, x21, lsl #3]
L0057  cmp      x21, #4
L0058  b.ne     L0065
L0059  sub      x9, x21, #3
L0060  and      x10, x8, #0xff
L0061  add      x21, x21, #1
L0062  cmp      x9, x10
L0063  add      x22, x22, #8
L0064  b.lo     L0031
L0065  ldp      x19, x30, [sp, #0x20]
L0066  ldp      x21, x20, [sp, #0x10]
L0067  ldr      x22, [sp], #0x30
L0068  ret
L0069  bl       ext_00011
L0070  bl       ext_00012

; 102635  CSRelaySyncOneFrameData::pack(destBuf, cutVer, stack)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0048
L0003  mov      x19, x1
L0004  ldr      w1, [x0, #0x10]
L0005  mov      x20, x0
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00558
L0009  cbnz     w0, L0045
L0010  ldr      w1, [x20, #0x14]
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00560
L0014  cbnz     w0, L0045
L0015  ldrb     w1, [x20, #0x18]
L0016  mov      x0, x19
L0017  mov      x2, xzr
L0018  bl       ext_00557
L0019  cbnz     w0, L0045
L0020  ldrb     w8, [x20, #0x18]
L0021  cmp      w8, #2
L0022  b.hi     L0042
L0023  cbz      w8, L0044
L0024  mov      x21, xzr
L0025  ldr      x8, [x20, #0x20]
L0026  cbz      x8, L0048
L0027  ldr      w9, [x8, #0x18]
L0028  cmp      w21, w9
L0029  b.hs     L0049
L0030  add      x8, x8, x21, lsl #3
L0031  ldr      x0, [x8, #0x20]
L0032  cbz      x0, L0048
L0033  mov      w2, #1
L0034  mov      x1, x19
L0035  bl       CSRelayOnePlayerFrameCmd::pack
L0036  cbnz     w0, L0045
L0037  ldrb     w8, [x20, #0x18]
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

; 102636  CSRelaySyncOneFrameData::unpack(srcBuf, cutVer, stack)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  cbz      x1, L0051
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  add      x1, x0, #0x10
L0007  mov      x0, x19
L0008  mov      x2, xzr
L0009  bl       ext_00373
L0010  cbnz     w0, L0047
L0011  add      x1, x20, #0x14
L0012  mov      x0, x19
L0013  mov      x2, xzr
L0014  bl       ext_00561
L0015  cbnz     w0, L0047
L0016  add      x21, x20, #0x18
L0017  mov      x0, x19
L0018  mov      x1, x21
L0019  mov      x2, xzr
L0020  bl       ext_00559
L0021  cbnz     w0, L0047
L0022  ldrb     w8, [x21]
L0023  cmp      w8, #2
L0024  b.hi     L0044
L0025  cbz      w8, L0046
L0026  mov      x22, xzr
L0027  ldr      x8, [x20, #0x20]
L0028  cbz      x8, L0051
L0029  ldr      w9, [x8, #0x18]
L0030  cmp      w22, w9
L0031  b.hs     L0052
L0032  add      x8, x8, x22, lsl #3
L0033  ldr      x0, [x8, #0x20]
L0034  cbz      x0, L0051
L0035  mov      w2, #1
L0036  mov      x1, x19
L0037  bl       CSRelayOnePlayerFrameCmd::unpack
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
