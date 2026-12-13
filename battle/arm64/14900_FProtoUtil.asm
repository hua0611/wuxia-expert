; 100486  FProtoUtil::Check(errorType)
L0000  cmp      w0, #0
L0001  cset     w0, ne
L0002  ret

; 100487  FProtoUtil::BuildFrameCmdData(cmdType)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  adrp     x21, ext_00184
L0004  ldrb     w8, [x20, #0xec]
L0005  ldr      x21, [x21, #0x358]
L0006  mov      w19, w0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00184
L0009  ldr      x0, [x0, #0x358]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xec]
L0013  ldr      x0, [x21]
L0014  bl       ext_00004
L0015  mov      x1, xzr
L0016  mov      x20, x0
L0017  bl       BattleFrameCmd::.ctor
L0018  cbz      x20, L0029
L0019  ldr      x0, [x20, #0x18]
L0020  strb     w19, [x20, #0x10]
L0021  cbz      x0, L0029
L0022  mov      w1, w19
L0023  mov      x2, xzr
L0024  bl       BattleFrameData::create
L0025  ldp      x19, x30, [sp, #0x10]
L0026  mov      x0, x20
L0027  ldp      x21, x20, [sp], #0x20
L0028  ret
L0029  bl       ext_00011

; 100488  FProtoUtil::CreateRelayPkg(cmd)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  adrp     x21, ext_00184
L0004  ldrb     w8, [x20, #0xed]
L0005  ldr      x21, [x21, #0x540]
L0006  mov      w19, w0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00184
L0009  ldr      x0, [x0, #0x540]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xed]
L0013  ldr      x0, [x21]
L0014  bl       ext_00004
L0015  mov      x1, xzr
L0016  mov      x20, x0
L0017  bl       CSRelayPkg::.ctor
L0018  cbz      x20, L0037
L0019  ldr      x0, [x20, #0x10]
L0020  cbz      x0, L0037
L0021  mov      x1, xzr
L0022  bl       CSRelayPkgHead::create
L0023  ldr      x8, [x20, #0x10]
L0024  cbz      x8, L0037
L0025  mov      w9, #0x42
L0026  strb     w9, [x8, #0x10]
L0027  strb     w19, [x8, #0x11]
L0028  ldr      x0, [x20, #0x18]
L0029  cbz      x0, L0037
L0030  mov      w1, w19
L0031  mov      x2, xzr
L0032  bl       CSRelayPkgBody::create
L0033  ldp      x19, x30, [sp, #0x10]
L0034  mov      x0, x20
L0035  ldp      x21, x20, [sp], #0x20
L0036  ret
L0037  bl       ext_00011

; 100489  FProtoUtil::.cctor()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x19, ext_00336
L0004  adrp     x23, ext_00184
L0005  adrp     x20, ext_00202
L0006  adrp     x22, ext_00184
L0007  adrp     x21, ext_00184
L0008  ldrb     w8, [x19, #0xee]
L0009  ldr      x23, [x23, #0x318]
L0010  ldr      x20, [x20, #0x408]
L0011  ldr      x22, [x22, #0x350]
L0012  ldr      x21, [x21, #0x550]
L0013  tbnz     w8, #0, L0028
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x408]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00184
L0018  ldr      x0, [x0, #0x550]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00184
L0021  ldr      x0, [x0, #0x318]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00184
L0024  ldr      x0, [x0, #0x350]
L0025  bl       ext_00002
L0026  mov      w8, #1
L0027  strb     w8, [x19, #0xee]
L0028  ldr      x0, [x23]
L0029  bl       ext_00004
L0030  mov      x1, xzr
L0031  mov      x19, x0
L0032  bl       ext_00351
L0033  ldr      x8, [x20]
L0034  ldr      x8, [x8, #0xb8]
L0035  str      x19, [x8]
L0036  ldr      x0, [x22]
L0037  bl       ext_00004
L0038  mov      w1, #0x100000
L0039  mov      x2, xzr
L0040  mov      x19, x0
L0041  bl       ext_00352
L0042  ldr      x8, [x20]
L0043  ldr      x8, [x8, #0xb8]
L0044  str      x19, [x8, #8]
L0045  ldr      x0, [x21]
L0046  bl       ext_00004
L0047  mov      x1, xzr
L0048  mov      x19, x0
L0049  bl       ext_00353
L0050  ldr      x8, [x20]
L0051  ldr      x8, [x8, #0xb8]
L0052  str      x19, [x8, #0x10]
L0053  ldp      x19, x30, [sp, #0x20]
L0054  ldp      x21, x20, [sp, #0x10]
L0055  ldp      x23, x22, [sp], #0x30
L0056  ret
