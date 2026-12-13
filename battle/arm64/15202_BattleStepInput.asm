; 102351  BattleStepInput::CollectInput(frameId)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  ldrb     w8, [x0, #0x30]
L0004  cbz      w8, L0042
L0005  ldr      x8, [x0, #0x28]
L0006  mov      x19, x0
L0007  cbz      x8, L0041
L0008  mov      w20, wzr
L0009  ldrb     w9, [x8, #0x14]
L0010  cmp      w20, w9
L0011  b.hs     L0042
L0012  ldr      x8, [x8, #0x18]
L0013  cbz      x8, L0041
L0014  ldr      w9, [x8, #0x18]
L0015  cmp      w20, w9
L0016  b.hs     L0046
L0017  add      x8, x8, w20, sxtw #3
L0018  ldr      x21, [x8, #0x20]
L0019  cbz      x21, L0041
L0020  ldr      w8, [x21, #0x14]
L0021  cmp      w8, #1
L0022  b.lt     L0038
L0023  mov      x22, xzr
L0024  ldr      x8, [x21, #0x18]
L0025  cbz      x8, L0041
L0026  ldr      w9, [x8, #0x18]
L0027  cmp      x22, x9
L0028  b.hs     L0046
L0029  add      x8, x8, x22, lsl #3
L0030  ldr      x1, [x8, #0x20]
L0031  ldr      w2, [x21, #0x10]
L0032  mov      x0, x19
L0033  bl       BattleInput::AddCmdData
L0034  ldrsw    x8, [x21, #0x14]
L0035  add      x22, x22, #1
L0036  cmp      x22, x8
L0037  b.lt     L0024
L0038  ldr      x8, [x19, #0x28]
L0039  add      w20, w20, #1
L0040  cbnz     x8, L0009
L0041  bl       ext_00011
L0042  ldp      x19, x30, [sp, #0x20]
L0043  ldp      x21, x20, [sp, #0x10]
L0044  ldr      x22, [sp], #0x30
L0045  ret
L0046  bl       ext_00012

; 102352  BattleStepInput::OnEndFrame(frameId)
L0000  strb     wzr, [x0, #0x30]
L0001  ret

; 102353  BattleStepInput::SetFrameInputData(readBuff)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xb5d]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00184
L0009  ldr      x0, [x0, #0x318]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xb5d]
L0013  strb     wzr, [x19, #0x30]
L0014  cbz      x20, L0036
L0015  adrp     x8, ext_00184
L0016  ldr      x8, [x8, #0x318]
L0017  ldr      x21, [x19, #0x28]
L0018  ldr      x0, [x8]
L0019  bl       ext_00004
L0020  mov      x1, xzr
L0021  mov      x22, x0
L0022  bl       ext_00351
L0023  cbz      x21, L0041
L0024  mov      x0, x21
L0025  mov      x1, x20
L0026  mov      w2, wzr
L0027  mov      x3, x22
L0028  mov      x4, xzr
L0029  bl       BattleStepFrameInputData::unpack
L0030  mov      w8, w0
L0031  mov      w0, wzr
L0032  cbnz     w8, L0037
L0033  mov      w0, #1
L0034  strb     w0, [x19, #0x30]
L0035  b        L0037
L0036  mov      w0, #1
L0037  ldp      x19, x30, [sp, #0x20]
L0038  ldp      x21, x20, [sp, #0x10]
L0039  ldr      x22, [sp], #0x30
L0040  ret
L0041  bl       ext_00011

; 102354  BattleStepInput::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00184
L0004  ldrb     w8, [x20, #0xb5e]
L0005  ldr      x21, [x21, #0x320]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00184
L0009  ldr      x0, [x0, #0x320]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xb5e]
L0013  ldr      x0, [x21]
L0014  bl       ext_00004
L0015  mov      x1, xzr
L0016  mov      x20, x0
L0017  bl       BattleStepFrameInputData::.ctor
L0018  str      x20, [x19, #0x28]
L0019  mov      x0, x19
L0020  ldp      x19, x30, [sp, #0x10]
L0021  ldp      x21, x20, [sp], #0x20
L0022  b        BattleInput::.ctor
