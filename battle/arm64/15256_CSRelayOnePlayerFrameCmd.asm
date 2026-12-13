; 102627  CSRelayOnePlayerFrameCmd::.ctor()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x20, ext_00184
L0005  adrp     x22, ext_00184
L0006  ldrb     w8, [x21, #0xbb8]
L0007  ldr      x20, [x20, #0x588]
L0008  ldr      x22, [x22, #0x358]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00184
L0012  ldr      x0, [x0, #0x588]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00184
L0015  ldr      x0, [x0, #0x358]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xbb8]
L0019  mov      x0, x19
L0020  mov      x1, xzr
L0021  bl       ext_00015
L0022  ldr      x0, [x20]
L0023  mov      w1, #8
L0024  bl       ext_00007
L0025  str      x0, [x19, #0x18]
L0026  mov      x20, x0
L0027  ldr      x0, [x22]
L0028  bl       ext_00004
L0029  mov      x21, x0
L0030  bl       BattleFrameCmd::.ctor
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
L0043  cmp      x23, #7
L0044  str      x21, [x8, #0x20]
L0045  b.eq     L0054
L0046  ldr      x0, [x22]
L0047  ldr      x20, [x19, #0x18]
L0048  add      x23, x23, #1
L0049  bl       ext_00004
L0050  mov      x21, x0
L0051  bl       BattleFrameCmd::.ctor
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

; 102628  CSRelayOnePlayerFrameCmd::create()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      x19, x0
L0003  mov      x20, xzr
L0004  ldr      x8, [x19, #0x18]
L0005  cbz      x8, L0019
L0006  ldr      w9, [x8, #0x18]
L0007  cmp      w20, w9
L0008  b.hs     L0020
L0009  add      x8, x8, x20, lsl #3
L0010  ldr      x0, [x8, #0x20]
L0011  cbz      x0, L0019
L0012  bl       BattleFrameCmd::create
L0013  add      x20, x20, #1
L0014  cmp      w20, #8
L0015  b.ne     L0004
L0016  ldp      x19, x30, [sp, #0x10]
L0017  ldr      x20, [sp], #0x20
L0018  ret
L0019  bl       ext_00011
L0020  bl       ext_00012

; 102629  CSRelayOnePlayerFrameCmd::CopyTo(other)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xbb9]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00184
L0009  ldr      x0, [x0, #0x4b0]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xbb9]
L0013  ldr      x21, [x19]
L0014  cbnz     x21, L0023
L0015  adrp     x8, ext_00184
L0016  ldr      x8, [x8, #0x4b0]
L0017  ldr      x0, [x8]
L0018  bl       ext_00004
L0019  mov      x21, x0
L0020  bl       CSRelayOnePlayerFrameCmd::.ctor
L0021  str      x21, [x19]
L0022  cbz      x21, L0069
L0023  ldrb     w8, [x20, #0x10]
L0024  strb     w8, [x21, #0x10]
L0025  ldrb     w8, [x20, #0x11]
L0026  strb     w8, [x21, #0x11]
L0027  ldrb     w8, [x20, #0x11]
L0028  cbz      w8, L0065
L0029  mov      w21, #4
L0030  mov      w22, #0x20
L0031  ldr      x9, [x20, #0x18]
L0032  cbz      x9, L0069
L0033  ldr      w10, [x9, #0x18]
L0034  sub      x23, x21, #4
L0035  cmp      x23, x10
L0036  b.hs     L0070
L0037  ldr      x0, [x9, x21, lsl #3]
L0038  ldr      x9, [x19]
L0039  cbz      x0, L0050
L0040  cbz      x9, L0069
L0041  ldr      x8, [x9, #0x18]
L0042  cbz      x8, L0069
L0043  ldr      w9, [x8, #0x18]
L0044  cmp      x23, x9
L0045  b.hs     L0070
L0046  add      x1, x8, x22
L0047  bl       BattleFrameCmd::CopyTo
L0048  ldrb     w8, [x20, #0x11]
L0049  b        L0057
L0050  cbz      x9, L0069
L0051  ldr      x9, [x9, #0x18]
L0052  cbz      x9, L0069
L0053  ldr      w10, [x9, #0x18]
L0054  cmp      x23, x10
L0055  b.hs     L0070
L0056  str      xzr, [x9, x21, lsl #3]
L0057  cmp      x23, #6
L0058  b.hi     L0065
L0059  sub      x9, x21, #3
L0060  and      x10, x8, #0xff
L0061  add      x21, x21, #1
L0062  cmp      x9, x10
L0063  add      x22, x22, #8
L0064  b.lo     L0031
L0065  ldp      x19, x30, [sp, #0x20]
L0066  ldp      x21, x20, [sp, #0x10]
L0067  ldp      x23, x22, [sp], #0x30
L0068  ret
L0069  bl       ext_00011
L0070  bl       ext_00012

; 102630  CSRelayOnePlayerFrameCmd::pack(destBuf, cutVer, stack)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0043
L0003  mov      x19, x1
L0004  ldrb     w1, [x0, #0x10]
L0005  mov      x20, x0
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00557
L0009  cbnz     w0, L0040
L0010  ldrb     w1, [x20, #0x11]
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00557
L0014  cbnz     w0, L0040
L0015  ldrb     w8, [x20, #0x11]
L0016  cmp      w8, #8
L0017  b.hi     L0037
L0018  cbz      w8, L0039
L0019  mov      x21, xzr
L0020  ldr      x8, [x20, #0x18]
L0021  cbz      x8, L0043
L0022  ldr      w9, [x8, #0x18]
L0023  cmp      w21, w9
L0024  b.hs     L0044
L0025  add      x8, x8, x21, lsl #3
L0026  ldr      x0, [x8, #0x20]
L0027  cbz      x0, L0043
L0028  mov      w2, #1
L0029  mov      x1, x19
L0030  bl       BattleFrameCmd::pack
L0031  cbnz     w0, L0040
L0032  ldrb     w8, [x20, #0x11]
L0033  add      x21, x21, #1
L0034  cmp      w21, w8
L0035  b.lo     L0020
L0036  b        L0040
L0037  mov      w0, #-7
L0038  b        L0040
L0039  mov      w0, wzr
L0040  ldp      x19, x30, [sp, #0x10]
L0041  ldp      x21, x20, [sp], #0x20
L0042  ret
L0043  bl       ext_00011
L0044  bl       ext_00012

; 102631  CSRelayOnePlayerFrameCmd::unpack(srcBuf, cutVer, stack)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  cbz      x1, L0046
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  add      x1, x0, #0x10
L0007  mov      x0, x19
L0008  mov      x2, xzr
L0009  bl       ext_00559
L0010  cbnz     w0, L0042
L0011  add      x21, x20, #0x11
L0012  mov      x0, x19
L0013  mov      x1, x21
L0014  mov      x2, xzr
L0015  bl       ext_00559
L0016  cbnz     w0, L0042
L0017  ldrb     w8, [x21]
L0018  cmp      w8, #8
L0019  b.hi     L0039
L0020  cbz      w8, L0041
L0021  mov      x22, xzr
L0022  ldr      x8, [x20, #0x18]
L0023  cbz      x8, L0046
L0024  ldr      w9, [x8, #0x18]
L0025  cmp      w22, w9
L0026  b.hs     L0047
L0027  add      x8, x8, x22, lsl #3
L0028  ldr      x0, [x8, #0x20]
L0029  cbz      x0, L0046
L0030  mov      w2, #1
L0031  mov      x1, x19
L0032  bl       BattleFrameCmd::unpack
L0033  cbnz     w0, L0042
L0034  ldrb     w8, [x21]
L0035  add      x22, x22, #1
L0036  cmp      w22, w8
L0037  b.lo     L0022
L0038  b        L0042
L0039  mov      w0, #-7
L0040  b        L0042
L0041  mov      w0, wzr
L0042  ldp      x19, x30, [sp, #0x20]
L0043  ldp      x21, x20, [sp, #0x10]
L0044  ldr      x22, [sp], #0x30
L0045  ret
L0046  bl       ext_00011
L0047  bl       ext_00012
