; 98634  BuffFuncAddBuffByWinGrottoCount::OnCreate()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xc97]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xc97]
L0012  ldr      x8, [x19, #0x20]
L0013  cbz      x8, L0064
L0014  ldr      x8, [x8, #0x10]
L0015  cbz      x8, L0064
L0016  ldr      x0, [x8, #0x78]
L0017  cbz      x0, L0064
L0018  mov      x1, xzr
L0019  bl       BattleLevelLogic::GetGrottoStartData
L0020  cbz      x0, L0060
L0021  ldr      w8, [x0, #0x10]
L0022  mov      x20, x0
L0023  cmp      w8, #1
L0024  b.lt     L0060
L0025  ldr      x8, [x19, #0x18]
L0026  cbz      x8, L0064
L0027  ldr      x21, [x8, #0x18]
L0028  cbz      x21, L0064
L0029  adrp     x8, ext_00001
L0030  ldr      x8, [x8, #0x698]
L0031  ldr      x0, [x8]
L0032  ldr      w8, [x0, #0xe0]
L0033  cbnz     w8, L0035
L0034  bl       ext_00016
L0035  ldr      w8, [x21, #0x18]
L0036  cbz      w8, L0065
L0037  add      x0, x21, #0x20
L0038  mov      x1, xzr
L0039  bl       FP::AsInt
L0040  ldr      w8, [x20, #0x10]
L0041  cmp      w8, #1
L0042  b.lt     L0060
L0043  mov      w21, w0
L0044  mov      w22, wzr
L0045  ldr      x2, [x19, #0x20]
L0046  cbz      x2, L0064
L0047  ldr      x0, [x2, #0xa0]
L0048  cbz      x0, L0064
L0049  mov      w1, w21
L0050  mov      w3, wzr
L0051  mov      w4, wzr
L0052  mov      w5, wzr
L0053  mov      w6, wzr
L0054  mov      x7, xzr
L0055  bl       BuffManger::AddBuff
L0056  ldr      w8, [x20, #0x10]
L0057  add      w22, w22, #1
L0058  cmp      w22, w8
L0059  b.lt     L0045
L0060  ldp      x19, x30, [sp, #0x20]
L0061  ldp      x21, x20, [sp, #0x10]
L0062  ldr      x22, [sp], #0x30
L0063  ret
L0064  bl       ext_00011
L0065  bl       ext_00012

; 98635  BuffFuncAddBuffByWinGrottoCount::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
