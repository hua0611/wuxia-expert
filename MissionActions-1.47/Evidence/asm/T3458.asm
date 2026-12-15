; 31576  C4Game.ActCenterGiftPage::ShowTabInfo
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_0000
L0005  ldrb     w8, [x21, #0x7d0]
L0006  mov      w19, w1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0x4d8]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x4f8]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0x500]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0003
L0019  ldr      x0, [x0, #0x28]
L0020  bl       ext_0002
L0021  mov      w8, #1
L0022  strb     w8, [x21, #0x7d0]
L0023  ldr      x0, [x20, #0x118]
L0024  cbz      x0, L0053
L0025  adrp     x23, ext_0001
L0026  adrp     x24, ext_0001
L0027  ldr      x23, [x23, #0x500]
L0028  ldr      x24, [x24, #0x4d8]
L0029  mov      w21, wzr
L0030  ldr      w8, [x0, #0x18]
L0031  cmp      w21, w8
L0032  b.ge     L0054
L0033  ldr      x2, [x23]
L0034  mov      w1, w21
L0035  bl       ext_0004
L0036  cbz      x0, L0053
L0037  mov      x22, x0
L0038  ldr      x0, [x0, #0xb0]
L0039  cbz      x0, L0053
L0040  ldr      x8, [x0]
L0041  ldr      x1, [x24]
L0042  ldr      x8, [x8, #0x40]
L0043  ldr      x9, [x1, #0x40]
L0044  cmp      x8, x9
L0045  b.ne     L0066
L0046  bl       ext_0005
L0047  ldr      w8, [x0]
L0048  cmp      w8, w19
L0049  b.eq     L0059
L0050  ldr      x0, [x20, #0x118]
L0051  add      w21, w21, #1
L0052  cbnz     x0, L0030
L0053  bl       ext_0006
L0054  ldp      x19, x30, [sp, #0x30]
L0055  ldp      x21, x20, [sp, #0x20]
L0056  ldp      x23, x22, [sp, #0x10]
L0057  ldr      x24, [sp], #0x40
L0058  ret
L0059  mov      x0, x20
L0060  mov      x1, x22
L0061  ldp      x19, x30, [sp, #0x30]
L0062  ldp      x21, x20, [sp, #0x20]
L0063  ldp      x23, x22, [sp, #0x10]
L0064  ldr      x24, [sp], #0x40
L0065  b        ActCenterGiftPage::OnTabItemClick@M31577
L0066  bl       ext_0007

; 31581  C4Game.ActCenterGiftPage::CheckPageOpen
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  adrp     x22, ext_0001
L0005  ldrb     w8, [x21, #0x7d4]
L0006  ldr      x22, [x22, #0x178]
L0007  mov      w19, w2
L0008  mov      w20, w1
L0009  tbnz     w8, #0, L0024
L0010  adrp     x0, ext_0002
L0011  ldr      x0, [x0, #0xbb8]
L0012  bl       ext_0003
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0x178]
L0015  bl       ext_0003
L0016  adrp     x0, ext_0004
L0017  ldr      x0, [x0, #0x4f0]
L0018  bl       ext_0003
L0019  adrp     x0, ext_0005
L0020  ldr      x0, [x0, #0xb30]
L0021  bl       ext_0003
L0022  mov      w8, #1
L0023  strb     w8, [x21, #0x7d4]
L0024  ldr      x0, [x22]
L0025  bl       ext_0006
L0026  cbz      x0, L0066
L0027  mov      w1, w20
L0028  mov      w2, wzr
L0029  mov      x3, xzr
L0030  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0031  mov      w8, w0
L0032  mov      w0, wzr
L0033  tbz      w8, #0, L0062
L0034  adrp     x8, ext_0005
L0035  ldr      x8, [x8, #0xb30]
L0036  ldr      x0, [x8]
L0037  bl       ext_0007
L0038  cbz      x0, L0066
L0039  mov      w1, w19
L0040  mov      x2, xzr
L0041  bl       ActivityDataMgr::IsActivtyOpen@M2701
L0042  tbz      w0, #0, L0045
L0043  mov      w0, #1
L0044  b        L0062
L0045  cmp      w19, #0x23
L0046  b.ne     L0061
L0047  adrp     x8, ext_0002
L0048  ldr      x8, [x8, #0xbb8]
L0049  ldr      x0, [x8]
L0050  bl       ext_0008
L0051  cbz      x0, L0066
L0052  ldr      x0, [x0, #0x140]
L0053  cbz      x0, L0062
L0054  adrp     x8, ext_0004
L0055  ldr      x8, [x8, #0x4f0]
L0056  ldr      x1, [x8]
L0057  bl       ext_0009
L0058  cmp      w0, #0
L0059  cset     w0, gt
L0060  b        L0062
L0061  mov      w0, wzr
L0062  ldp      x19, x30, [sp, #0x20]
L0063  ldp      x21, x20, [sp, #0x10]
L0064  ldr      x22, [sp], #0x30
L0065  ret
L0066  bl       ext_0010
