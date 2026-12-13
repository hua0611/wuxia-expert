; 102599  BattleStepFrameOnePlayer::.ctor()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x20, ext_00184
L0005  adrp     x22, ext_00184
L0006  ldrb     w8, [x21, #0xbb2]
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
L0018  strb     w8, [x21, #0xbb2]
L0019  mov      x0, x19
L0020  mov      x1, xzr
L0021  bl       ext_00015
L0022  ldr      x0, [x20]
L0023  mov      w1, #0xa
L0024  bl       ext_00007
L0025  str      x0, [x19, #0x18]
L0026  mov      x20, x0
L0027  ldr      x0, [x22]
L0028  bl       ext_00004
L0029  mov      x21, x0
L0030  bl       BattleFrameCmd::.ctor
L0031  cbz      x20, L0053
L0032  mov      w23, #4
L0033  cbz      x21, L0039
L0034  ldr      x8, [x20]
L0035  mov      x0, x21
L0036  ldr      x1, [x8, #0x40]
L0037  bl       ext_00019
L0038  cbz      x0, L0059
L0039  ldr      w8, [x20, #0x18]
L0040  sub      x9, x23, #4
L0041  cmp      x9, x8
L0042  b.hs     L0058
L0043  cmp      x23, #0xd
L0044  str      x21, [x20, x23, lsl #3]
L0045  b.eq     L0054
L0046  ldr      x0, [x22]
L0047  ldr      x20, [x19, #0x18]
L0048  bl       ext_00004
L0049  mov      x21, x0
L0050  bl       BattleFrameCmd::.ctor
L0051  add      x23, x23, #1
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

; 102600  BattleStepFrameOnePlayer::pack(destBuf, cutVer, stack)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0048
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
L0019  tbnz     w8, #0x1f, L0042
L0020  cmp      w8, #0xa
L0021  b.gt     L0044
L0022  cmp      w8, #1
L0023  b.lt     L0046
L0024  mov      x21, xzr
L0025  ldr      x8, [x20, #0x18]
L0026  cbz      x8, L0048
L0027  ldr      w9, [x8, #0x18]
L0028  cmp      w21, w9
L0029  b.hs     L0049
L0030  add      x8, x8, x21, lsl #3
L0031  ldr      x0, [x8, #0x20]
L0032  cbz      x0, L0048
L0033  mov      w2, #1
L0034  mov      x1, x19
L0035  bl       BattleFrameCmd::pack
L0036  cbnz     w0, L0015
L0037  ldr      w8, [x20, #0x14]
L0038  add      x21, x21, #1
L0039  cmp      w21, w8
L0040  b.lt     L0025
L0041  b        L0015
L0042  mov      w0, #-6
L0043  b        L0015
L0044  mov      w0, #-7
L0045  b        L0015
L0046  mov      w0, wzr
L0047  b        L0015
L0048  bl       ext_00011
L0049  bl       ext_00012

; 102601  BattleStepFrameOnePlayer::unpack(srcBuf, cutVer, stack)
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
L0022  tbnz     w8, #0x1f, L0045
L0023  cmp      w8, #0xa
L0024  b.gt     L0047
L0025  cmp      w8, #1
L0026  b.lt     L0049
L0027  mov      x22, xzr
L0028  ldr      x8, [x20, #0x18]
L0029  cbz      x8, L0051
L0030  ldr      w9, [x8, #0x18]
L0031  cmp      w22, w9
L0032  b.hs     L0052
L0033  add      x8, x8, x22, lsl #3
L0034  ldr      x0, [x8, #0x20]
L0035  cbz      x0, L0051
L0036  mov      w2, #1
L0037  mov      x1, x19
L0038  bl       BattleFrameCmd::unpack
L0039  cbnz     w0, L0017
L0040  ldr      w8, [x21]
L0041  add      x22, x22, #1
L0042  cmp      w22, w8
L0043  b.lt     L0028
L0044  b        L0017
L0045  mov      w0, #-6
L0046  b        L0017
L0047  mov      w0, #-7
L0048  b        L0017
L0049  mov      w0, wzr
L0050  b        L0017
L0051  bl       ext_00011
L0052  bl       ext_00012
