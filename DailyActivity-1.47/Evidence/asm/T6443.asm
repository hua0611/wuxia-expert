; 54818  C4Game.WelfareUIController::ShowSuperWelfareNewUI
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_0000
L0003  adrp     x21, ext_0001
L0004  ldrb     w8, [x19, #0x282]
L0005  ldr      x21, [x21, #0x218]
L0006  mov      w20, w1
L0007  tbnz     w8, #0, L0025
L0008  adrp     x0, ext_0002
L0009  ldr      x0, [x0, #0xff8]
L0010  bl       ext_0003
L0011  adrp     x0, ext_0004
L0012  ldr      x0, [x0, #0x178]
L0013  bl       ext_0003
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0x220]
L0016  bl       ext_0003
L0017  adrp     x0, ext_0001
L0018  ldr      x0, [x0, #0x218]
L0019  bl       ext_0003
L0020  adrp     x0, ext_0005
L0021  ldr      x0, [x0, #8]
L0022  bl       ext_0003
L0023  mov      w8, #1
L0024  strb     w8, [x19, #0x282]
L0025  ldr      x0, [x21]
L0026  bl       ext_0006
L0027  mov      x1, xzr
L0028  mov      x19, x0
L0029  bl       ext_0007
L0030  cbz      x19, L0079
L0031  adrp     x21, ext_0004
L0032  ldr      x21, [x21, #0x178]
L0033  str      w20, [x19, #0x10]
L0034  ldr      x0, [x21]
L0035  bl       ext_0008
L0036  cbz      x0, L0079
L0037  mov      w1, #0x2c2
L0038  mov      w2, #1
L0039  mov      x3, xzr
L0040  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0041  tbnz     w0, #0, L0050
L0042  ldr      x0, [x21]
L0043  bl       ext_0008
L0044  cbz      x0, L0079
L0045  mov      w1, #0x146
L0046  mov      w2, #1
L0047  mov      x3, xzr
L0048  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0049  tbz      w0, #0, L0076
L0050  adrp     x20, ext_0002
L0051  adrp     x21, ext_0001
L0052  ldr      x20, [x20, #0xff8]
L0053  ldr      x21, [x21, #0x220]
L0054  mov      x0, xzr
L0055  bl       UISys::get_Mgr@M26000
L0056  ldr      x8, [x20]
L0057  mov      x20, x0
L0058  mov      x0, x8
L0059  bl       ext_0006
L0060  ldr      x2, [x21]
L0061  mov      x1, x19
L0062  mov      x3, xzr
L0063  mov      x21, x0
L0064  bl       ext_0009
L0065  cbz      x20, L0079
L0066  adrp     x8, ext_0005
L0067  ldr      x8, [x8, #8]
L0068  ldp      x19, x30, [sp, #0x10]
L0069  mov      x0, x20
L0070  mov      x1, x21
L0071  ldr      x4, [x8]
L0072  mov      w2, wzr
L0073  mov      w3, wzr
L0074  ldp      x21, x20, [sp], #0x20
L0075  b        ext_0010
L0076  ldp      x19, x30, [sp, #0x10]
L0077  ldp      x21, x20, [sp], #0x20
L0078  ret
L0079  bl       ext_0011
