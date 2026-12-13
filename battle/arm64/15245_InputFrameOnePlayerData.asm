; 102593  InputFrameOnePlayerData::.ctor()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  adrp     x20, ext_00184
L0006  adrp     x22, ext_00184
L0007  ldrb     w8, [x21, #0xbb1]
L0008  ldr      x20, [x20, #0x3d0]
L0009  ldr      x22, [x22, #0x3d8]
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0023
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0x3d0]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00184
L0016  ldr      x0, [x0, #0x3d8]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00184
L0019  ldr      x0, [x0, #0x3e0]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x21, #0xbb1]
L0023  mov      x0, x19
L0024  mov      x1, xzr
L0025  bl       ext_00015
L0026  ldr      x0, [x20]
L0027  mov      w1, #0x3e8
L0028  bl       ext_00007
L0029  str      x0, [x19, #0x18]
L0030  mov      x20, x0
L0031  ldr      x0, [x22]
L0032  bl       ext_00004
L0033  mov      x21, x0
L0034  bl       BattleOtherFrameCmd::.ctor
L0035  cbz      x20, L0059
L0036  adrp     x23, ext_00184
L0037  ldr      x23, [x23, #0x3e0]
L0038  mov      w24, #4
L0039  cbz      x21, L0045
L0040  ldr      x8, [x20]
L0041  mov      x0, x21
L0042  ldr      x1, [x8, #0x40]
L0043  bl       ext_00019
L0044  cbz      x0, L0072
L0045  ldr      w8, [x20, #0x18]
L0046  sub      x9, x24, #4
L0047  cmp      x9, x8
L0048  b.hs     L0071
L0049  cmp      x24, #0x3eb
L0050  str      x21, [x20, x24, lsl #3]
L0051  b.eq     L0060
L0052  ldr      x0, [x22]
L0053  ldr      x20, [x19, #0x18]
L0054  bl       ext_00004
L0055  mov      x21, x0
L0056  bl       BattleOtherFrameCmd::.ctor
L0057  add      x24, x24, #1
L0058  cbnz     x20, L0039
L0059  bl       ext_00011
L0060  ldr      x0, [x23]
L0061  bl       ext_00004
L0062  mov      x1, xzr
L0063  mov      x20, x0
L0064  bl       ext_00015
L0065  str      x20, [x19, #0x20]
L0066  ldp      x19, x30, [sp, #0x30]
L0067  ldp      x21, x20, [sp, #0x20]
L0068  ldp      x23, x22, [sp, #0x10]
L0069  ldr      x24, [sp], #0x40
L0070  ret
L0071  bl       ext_00012
L0072  bl       ext_00020
L0073  mov      x1, xzr
L0074  bl       ext_00021

; 102594  InputFrameOnePlayerData::pack(destBuf, cutVer, stack)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0052
L0003  mov      x19, x1
L0004  ldr      w1, [x0, #0x10]
L0005  mov      x20, x0
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00558
L0009  cbnz     w0, L0015
L0010  ldr      w1, [x20, #0x14]
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00560
L0014  cbz      w0, L0018
L0015  ldp      x19, x30, [sp, #0x10]
L0016  ldp      x21, x20, [sp], #0x20
L0017  ret
L0018  ldr      w8, [x20, #0x14]
L0019  tbnz     w8, #0x1f, L0048
L0020  cmp      w8, #0x3e8
L0021  b.gt     L0050
L0022  cmp      w8, #1
L0023  b.lt     L0041
L0024  mov      x21, xzr
L0025  ldr      x8, [x20, #0x18]
L0026  cbz      x8, L0052
L0027  ldr      w9, [x8, #0x18]
L0028  cmp      w21, w9
L0029  b.hs     L0053
L0030  add      x8, x8, x21, lsl #3
L0031  ldr      x0, [x8, #0x20]
L0032  cbz      x0, L0052
L0033  mov      w2, #1
L0034  mov      x1, x19
L0035  bl       BattleOtherFrameCmd::pack
L0036  cbnz     w0, L0015
L0037  ldr      w8, [x20, #0x14]
L0038  add      x21, x21, #1
L0039  cmp      w21, w8
L0040  b.lt     L0025
L0041  ldr      x0, [x20, #0x20]
L0042  cbz      x0, L0052
L0043  mov      x1, x19
L0044  ldp      x19, x30, [sp, #0x10]
L0045  mov      w2, #1
L0046  ldp      x21, x20, [sp], #0x20
L0047  b        InputPersistentFrameHead::pack
L0048  mov      w0, #-6
L0049  b        L0015
L0050  mov      w0, #-7
L0051  b        L0015
L0052  bl       ext_00011
L0053  bl       ext_00012

; 102595  InputFrameOnePlayerData::unpack(srcBuf, cutVer, stack)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  cbz      x1, L0056
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  add      x1, x0, #0x10
L0007  mov      x0, x19
L0008  mov      x2, xzr
L0009  bl       ext_00373
L0010  cbnz     w0, L0017
L0011  add      x21, x20, #0x14
L0012  mov      x0, x19
L0013  mov      x1, x21
L0014  mov      x2, xzr
L0015  bl       ext_00561
L0016  cbz      w0, L0021
L0017  ldp      x19, x30, [sp, #0x20]
L0018  ldp      x21, x20, [sp, #0x10]
L0019  ldr      x22, [sp], #0x30
L0020  ret
L0021  ldr      w8, [x21]
L0022  tbnz     w8, #0x1f, L0052
L0023  cmp      w8, #0x3e8
L0024  b.gt     L0054
L0025  cmp      w8, #1
L0026  b.lt     L0044
L0027  mov      x22, xzr
L0028  ldr      x8, [x20, #0x18]
L0029  cbz      x8, L0056
L0030  ldr      w9, [x8, #0x18]
L0031  cmp      w22, w9
L0032  b.hs     L0057
L0033  add      x8, x8, x22, lsl #3
L0034  ldr      x0, [x8, #0x20]
L0035  cbz      x0, L0056
L0036  mov      w2, #1
L0037  mov      x1, x19
L0038  bl       BattleOtherFrameCmd::unpack
L0039  cbnz     w0, L0017
L0040  ldr      w8, [x21]
L0041  add      x22, x22, #1
L0042  cmp      w22, w8
L0043  b.lt     L0028
L0044  ldr      x0, [x20, #0x20]
L0045  cbz      x0, L0056
L0046  mov      x1, x19
L0047  ldp      x19, x30, [sp, #0x20]
L0048  ldp      x21, x20, [sp, #0x10]
L0049  mov      w2, #1
L0050  ldr      x22, [sp], #0x30
L0051  b        InputPersistentFrameHead::unpack
L0052  mov      w0, #-6
L0053  b        L0017
L0054  mov      w0, #-7
L0055  b        L0017
L0056  bl       ext_00011
L0057  bl       ext_00012
