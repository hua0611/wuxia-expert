; 42427  C4Game.MissionUIController::RegUIMessage
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  adrp     x20, ext_0001
L0005  ldrb     w8, [x21, #0xdf2]
L0006  ldr      x20, [x20, #0x930]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0026
L0009  adrp     x0, ext_0002
L0010  ldr      x0, [x0, #0x690]
L0011  bl       ext_0003
L0012  adrp     x0, ext_0002
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0x5e0]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0001
L0019  ldr      x0, [x0, #0x930]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0002
L0022  ldr      x0, [x0, #0x6a0]
L0023  bl       ext_0003
L0024  mov      w8, #1
L0025  strb     w8, [x21, #0xdf2]
L0026  ldr      x0, [x20]
L0027  adrp     x23, ext_0002
L0028  adrp     x21, ext_0002
L0029  adrp     x22, ext_0004
L0030  ldr      w8, [x0, #0xe0]
L0031  ldr      x23, [x23, #0x690]
L0032  ldr      x21, [x21, #0x6a0]
L0033  ldr      x22, [x22, #0x5e0]
L0034  cbnz     w8, L0037
L0035  bl       ext_0005
L0036  ldr      x0, [x20]
L0037  ldr      x8, [x0, #0xb8]
L0038  ldr      x0, [x23]
L0039  adrp     x23, ext_0002
L0040  ldr      w20, [x8]
L0041  ldr      x23, [x23, #0x698]
L0042  bl       ext_0006
L0043  ldr      x2, [x21]
L0044  mov      x1, x19
L0045  mov      x3, xzr
L0046  mov      x21, x0
L0047  bl       ext_0007
L0048  ldr      x0, [x22]
L0049  ldr      w8, [x0, #0xe0]
L0050  cbnz     w8, L0052
L0051  bl       ext_0005
L0052  ldr      x2, [x23]
L0053  mov      w0, w20
L0054  mov      x1, x21
L0055  ldp      x19, x30, [sp, #0x20]
L0056  ldp      x21, x20, [sp, #0x10]
L0057  ldp      x23, x22, [sp], #0x30
L0058  b        ext_0008

; 42428  C4Game.MissionUIController::ShowUI
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_0000
L0004  adrp     x21, ext_0001
L0005  ldrb     w8, [x20, #0xdf3]
L0006  ldr      x21, [x21, #0x6a8]
L0007  mov      w19, w1
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0x6b0]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x6b8]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0x6a8]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0001
L0019  ldr      x0, [x0, #0x6c0]
L0020  bl       ext_0002
L0021  mov      w8, #1
L0022  strb     w8, [x20, #0xdf3]
L0023  ldr      x0, [x21]
L0024  bl       ext_0003
L0025  mov      x1, xzr
L0026  mov      x20, x0
L0027  bl       ext_0004
L0028  cbz      x20, L0057
L0029  adrp     x21, ext_0001
L0030  adrp     x22, ext_0001
L0031  ldr      x21, [x21, #0x6b0]
L0032  ldr      x22, [x22, #0x6b8]
L0033  mov      x0, xzr
L0034  str      w19, [x20, #0x10]
L0035  bl       UISys::get_Mgr@M26000
L0036  ldr      x8, [x21]
L0037  mov      x19, x0
L0038  mov      x0, x8
L0039  bl       ext_0003
L0040  ldr      x2, [x22]
L0041  mov      x1, x20
L0042  mov      x3, xzr
L0043  mov      x21, x0
L0044  bl       ext_0005
L0045  cbz      x19, L0057
L0046  adrp     x8, ext_0001
L0047  ldr      x8, [x8, #0x6c0]
L0048  mov      x0, x19
L0049  mov      x1, x21
L0050  ldp      x19, x30, [sp, #0x20]
L0051  ldr      x4, [x8]
L0052  ldp      x21, x20, [sp, #0x10]
L0053  mov      w3, #1
L0054  mov      w2, wzr
L0055  ldr      x22, [sp], #0x30
L0056  b        ext_0006
L0057  bl       ext_0007
