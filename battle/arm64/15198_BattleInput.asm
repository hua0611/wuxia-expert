; 102307  BattleInput::get_Context()
L0000  ldr      x0, [x0, #0x18]
L0001  ret

; 102308  BattleInput::Init(context)
L0000  ldr      x8, [x0]
L0001  str      x1, [x0, #0x18]
L0002  ldp      x2, x1, [x8, #0x188]
L0003  br       x2

; 102309  BattleInput::OnInit()
L0000  ret

; 102311  BattleInput::BeginFrame(frameId)
L0000  ldr      x8, [x0]
L0001  mov      w9, #1
L0002  strb     w9, [x0, #0x20]
L0003  ldp      x3, x2, [x8, #0x198]
L0004  br       x3

; 102312  BattleInput::CreatePlayerCmdMgr(playerID)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x19, ext_00202
L0005  ldrb     w8, [x22, #0xb43]
L0006  ldr      x19, [x19, #0xd48]
L0007  mov      w21, w1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0xd48]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0xd50]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x22, #0xb43]
L0018  ldr      x0, [x19]
L0019  ldr      x22, [x20, #0x18]
L0020  bl       ext_00004
L0021  mov      w1, w21
L0022  mov      x2, x22
L0023  mov      x19, x0
L0024  bl       BattleCmdMgr::.ctor
L0025  ldr      x0, [x20, #0x10]
L0026  cbz      x0, L0055
L0027  adrp     x9, ext_00202
L0028  ldr      x9, [x9, #0xd50]
L0029  ldr      w10, [x0, #0x1c]
L0030  ldr      x8, [x0, #0x10]
L0031  ldr      x9, [x9]
L0032  add      w10, w10, #1
L0033  str      w10, [x0, #0x1c]
L0034  cbz      x8, L0055
L0035  ldrsw    x10, [x0, #0x18]
L0036  ldr      w11, [x8, #0x18]
L0037  cmp      w10, w11
L0038  b.hs     L0047
L0039  add      w9, w10, #1
L0040  add      x8, x8, x10, lsl #3
L0041  str      w9, [x0, #0x18]
L0042  str      x19, [x8, #0x20]
L0043  ldp      x19, x30, [sp, #0x20]
L0044  ldp      x21, x20, [sp, #0x10]
L0045  ldr      x22, [sp], #0x30
L0046  ret
L0047  ldr      x8, [x9, #0x20]
L0048  mov      x1, x19
L0049  ldp      x19, x30, [sp, #0x20]
L0050  ldp      x21, x20, [sp, #0x10]
L0051  ldr      x8, [x8, #0xc0]
L0052  ldr      x2, [x8, #0x70]
L0053  ldr      x22, [sp], #0x30
L0054  b        ext_00075
L0055  bl       ext_00011

; 102313  BattleInput::RunCmd(frameId)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xb44]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00184
L0009  ldr      x0, [x0, #0x2b8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00184
L0012  ldr      x0, [x0, #0x2c0]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xb44]
L0016  ldr      x0, [x20, #0x10]
L0017  cbz      x0, L0032
L0018  adrp     x22, ext_00184
L0019  ldr      x22, [x22, #0x2c0]
L0020  mov      w21, wzr
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w21, w8
L0023  b.ge     L0033
L0024  ldr      x2, [x22]
L0025  mov      w1, w21
L0026  bl       ext_00039
L0027  cbz      x0, L0032
L0028  bl       BattleCmdMgr::RunFrameCmd
L0029  ldr      x0, [x20, #0x10]
L0030  add      w21, w21, #1
L0031  cbnz     x0, L0021
L0032  bl       ext_00011
L0033  ldr      x8, [x20]
L0034  mov      x0, x20
L0035  mov      w1, w19
L0036  ldp      x19, x30, [sp, #0x20]
L0037  ldp      x3, x2, [x8, #0x1a8]
L0038  ldp      x21, x20, [sp, #0x10]
L0039  ldr      x22, [sp], #0x30
L0040  br       x3

; 102314  BattleInput::AfterRunCmd(frameId)
L0000  ret

; 102315  BattleInput::EndFrame(frameId)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xb45]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00184
L0009  ldr      x0, [x0, #0x2b8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00184
L0012  ldr      x0, [x0, #0x2c0]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xb45]
L0016  ldr      x0, [x20, #0x10]
L0017  cbz      x0, L0032
L0018  adrp     x22, ext_00184
L0019  ldr      x22, [x22, #0x2c0]
L0020  mov      w21, wzr
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w21, w8
L0023  b.ge     L0033
L0024  ldr      x2, [x22]
L0025  mov      w1, w21
L0026  bl       ext_00039
L0027  cbz      x0, L0032
L0028  bl       BattleCmdMgr::EndFrame
L0029  ldr      x0, [x20, #0x10]
L0030  add      w21, w21, #1
L0031  cbnz     x0, L0021
L0032  bl       ext_00011
L0033  ldr      x8, [x20]
L0034  mov      x0, x20
L0035  mov      w1, w19
L0036  ldp      x19, x30, [sp, #0x20]
L0037  ldp      x3, x2, [x8, #0x1b8]
L0038  ldp      x21, x20, [sp, #0x10]
L0039  ldr      x22, [sp], #0x30
L0040  br       x3

; 102316  BattleInput::FindCmdMgr(playerID)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xb46]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00184
L0009  ldr      x0, [x0, #0x2b8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00184
L0012  ldr      x0, [x0, #0x2c0]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xb46]
L0016  ldr      x0, [x20, #0x10]
L0017  cbz      x0, L0034
L0018  adrp     x22, ext_00184
L0019  ldr      x22, [x22, #0x2c0]
L0020  mov      w21, wzr
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w21, w8
L0023  b.ge     L0035
L0024  ldr      x2, [x22]
L0025  mov      w1, w21
L0026  bl       ext_00039
L0027  cbz      x0, L0034
L0028  ldr      w8, [x0, #0x18]
L0029  cmp      x8, x19
L0030  b.eq     L0036
L0031  ldr      x0, [x20, #0x10]
L0032  add      w21, w21, #1
L0033  cbnz     x0, L0021
L0034  bl       ext_00011
L0035  mov      x0, xzr
L0036  ldp      x19, x30, [sp, #0x20]
L0037  ldp      x21, x20, [sp, #0x10]
L0038  ldr      x22, [sp], #0x30
L0039  ret

; 102317  BattleInput::AddCmdData(cmdData, playerID)
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x1
L0002  mov      w1, w2
L0003  bl       BattleInput::FindCmdMgr
L0004  cbz      x0, L0008
L0005  mov      x1, x19
L0006  ldp      x19, x30, [sp], #0x10
L0007  b        BattleCmdMgr::AddCmdData
L0008  ldp      x19, x30, [sp], #0x10
L0009  ret

; 102318  BattleInput::CollectFrameInputSet(set, frameId)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x22, ext_00000
L0006  ldrb     w8, [x22, #0xb47]
L0007  mov      w19, w2
L0008  mov      x20, x1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_00184
L0012  ldr      x0, [x0, #0x2b8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0xf68]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00184
L0018  ldr      x0, [x0, #0x2c0]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00202
L0021  ldr      x0, [x0, #0xf70]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x22, #0xb47]
L0025  ldr      x0, [x21, #0x10]
L0026  cbz      x0, L0079
L0027  adrp     x25, ext_00184
L0028  adrp     x26, ext_00202
L0029  ldr      x25, [x25, #0x2c0]
L0030  ldr      x26, [x26, #0xf70]
L0031  mov      w22, wzr
L0032  ldr      w8, [x0, #0x18]
L0033  cmp      w22, w8
L0034  b.ge     L0071
L0035  ldr      x2, [x25]
L0036  mov      w1, w22
L0037  bl       ext_00039
L0038  cbz      x0, L0079
L0039  cbz      x20, L0079
L0040  ldr      w2, [x0, #0x18]
L0041  mov      x23, x0
L0042  mov      x0, x20
L0043  mov      w1, w19
L0044  mov      x3, xzr
L0045  bl       InputCmdDataSet::BeginFrameInput
L0046  ldr      x23, [x23, #0x20]
L0047  cbz      x23, L0079
L0048  ldr      w8, [x23, #0x18]
L0049  cmp      w8, #1
L0050  b.lt     L0064
L0051  mov      w24, wzr
L0052  ldr      x2, [x26]
L0053  mov      x0, x23
L0054  mov      w1, w24
L0055  bl       ext_00039
L0056  mov      x1, x0
L0057  mov      x0, x20
L0058  mov      x2, xzr
L0059  bl       InputCmdDataSet::AddCmd
L0060  ldr      w8, [x23, #0x18]
L0061  add      w24, w24, #1
L0062  cmp      w24, w8
L0063  b.lt     L0052
L0064  mov      x0, x20
L0065  mov      x1, xzr
L0066  bl       InputCmdDataSet::EndFrameInput
L0067  ldr      x0, [x21, #0x10]
L0068  add      w22, w22, #1
L0069  cbnz     x0, L0032
L0070  b        L0079
L0071  cbz      x20, L0079
L0072  str      w19, [x20, #0x18]
L0073  ldp      x19, x30, [sp, #0x40]
L0074  ldp      x21, x20, [sp, #0x30]
L0075  ldp      x23, x22, [sp, #0x20]
L0076  ldp      x25, x24, [sp, #0x10]
L0077  ldr      x26, [sp], #0x50
L0078  ret
L0079  bl       ext_00011

; 102319  BattleInput::OnEndFrame(frameId)
L0000  ret

; 102320  BattleInput::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00184
L0005  adrp     x20, ext_00184
L0006  ldrb     w8, [x21, #0xb48]
L0007  ldr      x22, [x22, #0x2c8]
L0008  ldr      x20, [x20, #0x2d0]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00184
L0012  ldr      x0, [x0, #0x2d0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00184
L0015  ldr      x0, [x0, #0x2c8]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xb48]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x1, [x20]
L0022  mov      x20, x0
L0023  bl       ext_00055
L0024  str      x20, [x19, #0x10]
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  mov      x1, xzr
L0029  ldr      x22, [sp], #0x30
L0030  b        ext_00015
