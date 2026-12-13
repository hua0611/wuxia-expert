; 102321  BattleRelayInput::BindSource(client, source)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xb49]
L0005  mov      x21, x2
L0006  mov      x20, x1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x22, #0xb49]
L0014  str      xzr, [sp, #8]
L0015  stp      x20, x21, [x19, #0x60]
L0016  cbz      x20, L0040
L0017  adrp     x8, ext_00001
L0018  ldr      x8, [x8, #0x698]
L0019  ldr      x20, [x20, #0x80]
L0020  ldr      x0, [x8]
L0021  ldr      w8, [x0, #0xe0]
L0022  cbnz     w8, L0024
L0023  bl       ext_00016
L0024  mov      w0, #0xa
L0025  mov      x1, xzr
L0026  bl       FP::op_Implicit
L0027  mov      x1, x0
L0028  mov      x0, x20
L0029  mov      x2, xzr
L0030  bl       FP::op_Multiply
L0031  str      x0, [sp, #8]
L0032  add      x0, sp, #8
L0033  mov      x1, xzr
L0034  bl       FP::AsInt
L0035  str      w0, [x19, #0x70]
L0036  ldp      x19, x30, [sp, #0x20]
L0037  ldp      x21, x20, [sp, #0x10]
L0038  ldr      x22, [sp], #0x30
L0039  ret
L0040  bl       ext_00011

; 102322  BattleRelayInput::CollectInput(frameId)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xb4a]
L0006  mov      w20, w1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0026
L0009  adrp     x0, ext_00023
L0010  ldr      x0, [x0, #0x498]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00018
L0016  ldr      x0, [x0, #0xbf0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00018
L0019  ldr      x0, [x0, #0xb58]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00184
L0022  ldr      x0, [x0, #0x2d8]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x21, #0xb4a]
L0026  ldr      x0, [x19, #0x68]
L0027  cbz      x0, L0149
L0028  mov      w1, w20
L0029  mov      x2, xzr
L0030  bl       RelayFrameDataSet::GetFrameData
L0031  cbz      x0, L0149
L0032  ldr      w8, [x19, #0x70]
L0033  ldr      w21, [x0, #0x14]
L0034  mov      x20, x0
L0035  cmp      w8, w21
L0036  b.eq     L0110
L0037  adrp     x8, ext_00001
L0038  ldr      x8, [x8, #0x698]
L0039  str      w21, [x19, #0x70]
L0040  ldr      x22, [x19, #0x60]
L0041  ldr      x0, [x8]
L0042  ldr      w8, [x0, #0xe0]
L0043  cbnz     w8, L0045
L0044  bl       ext_00016
L0045  mov      w0, w21
L0046  mov      x1, xzr
L0047  bl       FP::op_Implicit
L0048  mov      x21, x0
L0049  mov      w0, #0xa
L0050  mov      x1, xzr
L0051  bl       FP::op_Implicit
L0052  mov      x1, x0
L0053  mov      x0, x21
L0054  mov      x2, xzr
L0055  bl       FP::op_Division
L0056  cbz      x22, L0149
L0057  str      x0, [x22, #0x80]
L0058  ldr      x8, [x19, #0x18]
L0059  cbz      x8, L0149
L0060  adrp     x22, ext_00018
L0061  ldr      x22, [x22, #0xbf0]
L0062  ldr      x21, [x8, #0x78]
L0063  ldr      w8, [x19, #0x70]
L0064  add      x1, sp, #0xc
L0065  ldr      x0, [x22]
L0066  str      w8, [sp, #0xc]
L0067  bl       ext_00040
L0068  cbz      x21, L0149
L0069  adrp     x23, ext_00018
L0070  ldr      x23, [x23, #0xb58]
L0071  mov      x2, x0
L0072  mov      w1, #5
L0073  mov      w3, #1
L0074  mov      x0, x21
L0075  mov      w4, wzr
L0076  mov      x5, xzr
L0077  bl       Entity::SendVisualEvent
L0078  ldr      x0, [x23]
L0079  mov      w1, #1
L0080  bl       ext_00007
L0081  mov      x21, x0
L0082  ldr      w8, [x19, #0x70]
L0083  ldr      x0, [x22]
L0084  add      x1, sp, #8
L0085  str      w8, [sp, #8]
L0086  bl       ext_00040
L0087  cbz      x21, L0149
L0088  mov      x22, x0
L0089  cbz      x0, L0095
L0090  ldr      x8, [x21]
L0091  mov      x0, x22
L0092  ldr      x1, [x8, #0x40]
L0093  bl       ext_00019
L0094  cbz      x0, L0151
L0095  ldr      w8, [x21, #0x18]
L0096  cbz      w8, L0150
L0097  adrp     x8, ext_00023
L0098  ldr      x8, [x8, #0x498]
L0099  str      x22, [x21, #0x20]
L0100  adrp     x22, ext_00184
L0101  ldr      x0, [x8]
L0102  ldr      w8, [x0, #0xe0]
L0103  ldr      x22, [x22, #0x2d8]
L0104  cbnz     w8, L0106
L0105  bl       ext_00016
L0106  ldr      x0, [x22]
L0107  mov      x1, x21
L0108  mov      x2, xzr
L0109  bl       ext_00262
L0110  ldrb     w8, [x20, #0x18]
L0111  cbz      w8, L0142
L0112  mov      w21, wzr
L0113  ldr      x8, [x20, #0x20]
L0114  cbz      x8, L0149
L0115  ldr      w9, [x8, #0x18]
L0116  cmp      w21, w9
L0117  b.hs     L0150
L0118  add      x8, x8, w21, sxtw #3
L0119  ldr      x22, [x8, #0x20]
L0120  cbz      x22, L0149
L0121  ldrb     w8, [x22, #0x11]
L0122  cbz      w8, L0138
L0123  mov      x23, xzr
L0124  ldr      x8, [x22, #0x18]
L0125  cbz      x8, L0149
L0126  ldr      w9, [x8, #0x18]
L0127  cmp      x23, x9
L0128  b.hs     L0150
L0129  add      x8, x8, x23, lsl #3
L0130  ldr      x1, [x8, #0x20]
L0131  ldrb     w2, [x22, #0x10]
L0132  mov      x0, x19
L0133  bl       BattleInput::AddCmdData
L0134  ldrb     w8, [x22, #0x11]
L0135  add      x23, x23, #1
L0136  cmp      x23, x8
L0137  b.lo     L0124
L0138  ldrb     w8, [x20, #0x18]
L0139  add      w21, w21, #1
L0140  cmp      w21, w8
L0141  b.lo     L0113
L0142  mov      x0, x19
L0143  bl       BattleRuntimeInput::CollectInput
L0144  ldp      x19, x30, [sp, #0x30]
L0145  ldp      x21, x20, [sp, #0x20]
L0146  ldp      x23, x22, [sp, #0x10]
L0147  add      sp, sp, #0x40
L0148  ret
L0149  bl       ext_00011
L0150  bl       ext_00012
L0151  bl       ext_00020
L0152  mov      x1, xzr
L0153  bl       ext_00021

; 102323  BattleRelayInput::AfterRunCmd(frameId)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x68]
L0002  cbz      x0, L0006
L0003  mov      x2, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        RelayFrameDataSet::EndFrame
L0006  bl       ext_00011

; 102324  BattleRelayInput::AddInputCmd(cmdData, playerID)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x60]
L0002  cbz      x0, L0006
L0003  mov      x2, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        BattleClient::SendFrameCmdData
L0006  bl       ext_00011

; 102325  BattleRelayInput::LateUpdate()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x18]
L0002  cbz      x8, L0015
L0003  ldr      x8, [x8, #0x28]
L0004  cbz      x8, L0015
L0005  ldrb     w8, [x8, #0x3c]
L0006  cbz      w8, L0013
L0007  ldr      x0, [x0, #0x60]
L0008  cbz      x0, L0015
L0009  mov      w1, #1
L0010  mov      x2, xzr
L0011  ldr      x30, [sp], #0x10
L0012  b        BattleClient::Close
L0013  ldr      x30, [sp], #0x10
L0014  ret
L0015  bl       ext_00011

; 102326  BattleRelayInput::.ctor()
L0000  b        BattleRuntimeInput::.ctor
