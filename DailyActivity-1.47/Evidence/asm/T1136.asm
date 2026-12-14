; 11996  C4Game.UIJumpMgr::JumpUI
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_0000
L0004  adrp     x21, ext_0001
L0005  ldrb     w8, [x22, #0x396]
L0006  ldr      x21, [x21, #0x110]
L0007  mov      w20, w1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_0002
L0011  ldr      x0, [x0, #0x2d0]
L0012  bl       ext_0003
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0x110]
L0015  bl       ext_0003
L0016  mov      w8, #1
L0017  strb     w8, [x22, #0x396]
L0018  ldr      x0, [x21]
L0019  str      xzr, [sp, #8]
L0020  bl       ext_0004
L0021  cbz      x0, L0058
L0022  mov      w1, w20
L0023  mov      x2, xzr
L0024  bl       ItemConfigMgr::GetGetGoodsWayConfig@M5125
L0025  cbz      x0, L0054
L0026  mov      x1, x0
L0027  mov      x20, x0
L0028  bl       UIJumpMgr::CheckFuncValid@M11999
L0029  tbz      w0, #0, L0053
L0030  ldr      x20, [x20, #0x28]
L0031  cbz      x20, L0058
L0032  ldr      x8, [x20, #0x18]
L0033  cbz      x8, L0053
L0034  cbz      w8, L0059
L0035  ldr      x0, [x19, #0x10]
L0036  cbz      x0, L0058
L0037  adrp     x8, ext_0002
L0038  ldr      x8, [x8, #0x2d0]
L0039  ldr      w1, [x20, #0x20]
L0040  add      x2, sp, #8
L0041  ldr      x3, [x8]
L0042  bl       ext_0005
L0043  tbz      w0, #0, L0053
L0044  ldr      x8, [sp, #8]
L0045  cbz      x8, L0058
L0046  ldr      x9, [x8, #0x18]
L0047  ldr      x0, [x8, #0x40]
L0048  ldr      x2, [x8, #0x28]
L0049  mov      x1, x20
L0050  blr      x9
L0051  mov      w0, #1
L0052  b        L0054
L0053  mov      w0, wzr
L0054  ldp      x19, x30, [sp, #0x20]
L0055  ldp      x21, x20, [sp, #0x10]
L0056  ldr      x22, [sp], #0x30
L0057  ret
L0058  bl       ext_0006
L0059  bl       ext_0007

; 11997  C4Game.UIJumpMgr::JumpUIWithDelay
L0000  str      d8, [sp, #-0x40]!
L0001  str      x24, [sp, #8]
L0002  stp      x23, x22, [sp, #0x10]
L0003  stp      x21, x20, [sp, #0x20]
L0004  stp      x19, x30, [sp, #0x30]
L0005  adrp     x21, ext_0000
L0006  adrp     x22, ext_0001
L0007  ldrb     w8, [x21, #0x397]
L0008  ldr      x22, [x22, #0x2d8]
L0009  mov      v8.16b, v0.16b
L0010  mov      w20, w1
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0030
L0013  adrp     x0, ext_0002
L0014  ldr      x0, [x0, #0xb28]
L0015  bl       ext_0003
L0016  adrp     x0, ext_0004
L0017  ldr      x0, [x0, #0x968]
L0018  bl       ext_0003
L0019  adrp     x0, ext_0001
L0020  ldr      x0, [x0, #0x2e0]
L0021  bl       ext_0003
L0022  adrp     x0, ext_0001
L0023  ldr      x0, [x0, #0x2d8]
L0024  bl       ext_0003
L0025  adrp     x0, ext_0001
L0026  ldr      x0, [x0, #0x2e8]
L0027  bl       ext_0003
L0028  mov      w8, #1
L0029  strb     w8, [x21, #0x397]
L0030  ldr      x0, [x22]
L0031  bl       ext_0005
L0032  mov      x1, xzr
L0033  mov      x21, x0
L0034  bl       <>c__DisplayClass7_0::.ctor@M12199
L0035  cbz      x21, L0073
L0036  adrp     x22, ext_0004
L0037  adrp     x23, ext_0002
L0038  adrp     x24, ext_0001
L0039  ldr      x22, [x22, #0x968]
L0040  ldr      x23, [x23, #0xb28]
L0041  ldr      x24, [x24, #0x2e0]
L0042  mov      x0, x19
L0043  str      x19, [x21, #0x10]
L0044  str      w20, [x21, #0x18]
L0045  bl       UIJumpMgr::CancelTimer@M11998
L0046  ldr      x0, [x22]
L0047  bl       ext_0006
L0048  ldr      x8, [x23]
L0049  mov      x20, x0
L0050  mov      x0, x8
L0051  bl       ext_0005
L0052  ldr      x2, [x24]
L0053  mov      x1, x21
L0054  mov      x3, xzr
L0055  mov      x22, x0
L0056  bl       ext_0007
L0057  cbz      x20, L0073
L0058  adrp     x8, ext_0001
L0059  ldr      x8, [x8, #0x2e8]
L0060  mov      x0, x20
L0061  mov      v0.16b, v8.16b
L0062  mov      x2, x22
L0063  ldr      x1, [x8]
L0064  mov      x3, xzr
L0065  bl       GameTimerMgr::CreateOnceTimer@M2514
L0066  str      x0, [x19, #0x18]
L0067  ldp      x19, x30, [sp, #0x30]
L0068  ldp      x21, x20, [sp, #0x20]
L0069  ldp      x23, x22, [sp, #0x10]
L0070  ldr      x24, [sp, #8]
L0071  ldr      d8, [sp], #0x40
L0072  ret
L0073  bl       ext_0008

; 11999  C4Game.UIJumpMgr::CheckFuncValid
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0x399]
L0004  mov      x19, x1
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0x178]
L0008  bl       ext_0002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x399]
L0011  cbz      x19, L0026
L0012  ldr      w8, [x19, #0x14]
L0013  cbz      w8, L0024
L0014  adrp     x8, ext_0001
L0015  ldr      x8, [x8, #0x178]
L0016  ldr      x0, [x8]
L0017  bl       ext_0003
L0018  cbz      x0, L0030
L0019  ldr      w1, [x19, #0x14]
L0020  mov      w2, #1
L0021  mov      x3, xzr
L0022  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0023  tbz      w0, #0, L0026
L0024  mov      w0, #1
L0025  b        L0027
L0026  mov      w0, wzr
L0027  ldp      x19, x30, [sp, #0x10]
L0028  ldr      x20, [sp], #0x20
L0029  ret
L0030  bl       ext_0004
