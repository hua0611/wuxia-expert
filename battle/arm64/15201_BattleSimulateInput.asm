; 102348  BattleSimulateInput::BindRelayData(input)
L0000  str      x1, [x0, #0x28]
L0001  ret

; 102349  BattleSimulateInput::CollectInput(frameId)
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_00000
L0006  ldrb     w8, [x21, #0xb5c]
L0007  mov      w19, w1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0024
L0010  adrp     x0, ext_00184
L0011  ldr      x0, [x0, #0x2e0]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0x2e8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00184
L0017  ldr      x0, [x0, #0x2f0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00184
L0020  ldr      x0, [x0, #0x2f8]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x21, #0xb5c]
L0024  ldr      x8, [x20, #0x28]
L0025  cbz      x8, L0072
L0026  ldr      x21, [x8, #0x10]
L0027  cbz      x21, L0078
L0028  ldr      w8, [x21, #0x18]
L0029  cmp      w8, #1
L0030  b.lt     L0072
L0031  adrp     x26, ext_00184
L0032  adrp     x27, ext_00184
L0033  ldr      x26, [x26, #0x2f8]
L0034  ldr      x27, [x27, #0x2f0]
L0035  mov      w22, wzr
L0036  ldr      x2, [x26]
L0037  mov      x0, x21
L0038  mov      w1, w22
L0039  bl       ext_00039
L0040  cbz      x0, L0078
L0041  mov      w1, w19
L0042  mov      x23, x0
L0043  bl       InputCmdDataPlayerSet::PopFrameData
L0044  cbz      x0, L0068
L0045  ldr      x1, [x0, #0x18]
L0046  mov      x24, x0
L0047  cbz      x1, L0051
L0048  ldr      w2, [x23, #0x10]
L0049  mov      x0, x20
L0050  bl       BattleInput::AddCmdData
L0051  ldr      x0, [x24, #0x20]
L0052  cbz      x0, L0078
L0053  mov      w25, wzr
L0054  ldr      w8, [x0, #0x18]
L0055  cmp      w25, w8
L0056  b.ge     L0068
L0057  ldr      x2, [x27]
L0058  mov      w1, w25
L0059  bl       ext_00039
L0060  ldr      w2, [x23, #0x10]
L0061  mov      x1, x0
L0062  mov      x0, x20
L0063  bl       BattleInput::AddCmdData
L0064  ldr      x0, [x24, #0x20]
L0065  add      w25, w25, #1
L0066  cbnz     x0, L0054
L0067  b        L0078
L0068  ldr      w8, [x21, #0x18]
L0069  add      w22, w22, #1
L0070  cmp      w22, w8
L0071  b.lt     L0036
L0072  ldp      x19, x30, [sp, #0x40]
L0073  ldp      x21, x20, [sp, #0x30]
L0074  ldp      x23, x22, [sp, #0x20]
L0075  ldp      x25, x24, [sp, #0x10]
L0076  ldp      x27, x26, [sp], #0x50
L0077  ret
L0078  bl       ext_00011

; 102350  BattleSimulateInput::.ctor()
L0000  b        BattleInput::.ctor
