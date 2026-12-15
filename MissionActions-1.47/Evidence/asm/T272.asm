; 2229  C4Game.ChatConfigMgr::GetChannelName
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0x4f9]
L0004  mov      w19, w1
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0x640]
L0008  bl       ext_0002
L0009  adrp     x0, ext_0003
L0010  ldr      x0, [x0, #0xf98]
L0011  bl       ext_0002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0x4f9]
L0014  sub      w8, w19, #1
L0015  cmp      w8, #9
L0016  b.hi     L0031
L0017  adrp     x9, ext_0004
L0018  add      x9, x9, #0x6bc
L0019  adr      x10, L0025
L0020  ldrb     w11, [x9, x8]
L0021  add      x10, x10, x11, lsl #2
L0022  adrp     x8, ext_0001
L0023  ldr      x8, [x8, #0x640]
L0024  br       x10
L0025  ldr      x0, [x8]
L0026  bl       ext_0005
L0027  cbz      x0, L0081
L0028  mov      w1, #0x3e78
L0029  movk     w1, #0x132, lsl #16
L0030  b        L0077
L0031  adrp     x8, ext_0003
L0032  ldr      x8, [x8, #0xf98]
L0033  ldp      x19, x30, [sp, #0x10]
L0034  ldr      x8, [x8]
L0035  ldr      x8, [x8, #0xb8]
L0036  ldr      x0, [x8]
L0037  ldr      x20, [sp], #0x20
L0038  ret
L0039  ldr      x0, [x8]
L0040  bl       ext_0005
L0041  cbz      x0, L0081
L0042  mov      w8, #0x32b2
L0043  movk     w8, #0x141, lsl #16
L0044  add      w1, w8, #0x49a
L0045  b        L0077
L0046  ldr      x0, [x8]
L0047  bl       ext_0005
L0048  cbz      x0, L0081
L0049  mov      w8, #0x3e78
L0050  movk     w8, #0x132, lsl #16
L0051  orr      w1, w8, #1
L0052  b        L0077
L0053  ldr      x0, [x8]
L0054  bl       ext_0005
L0055  cbz      x0, L0081
L0056  mov      w8, #0x32b2
L0057  movk     w8, #0x141, lsl #16
L0058  add      w1, w8, #0x7b9
L0059  b        L0077
L0060  ldr      x0, [x8]
L0061  bl       ext_0005
L0062  cbz      x0, L0081
L0063  mov      w1, #0x17c8
L0064  b        L0069
L0065  ldr      x0, [x8]
L0066  bl       ext_0005
L0067  cbz      x0, L0081
L0068  mov      w1, #0x32b2
L0069  movk     w1, #0x141, lsl #16
L0070  b        L0077
L0071  ldr      x0, [x8]
L0072  bl       ext_0005
L0073  cbz      x0, L0081
L0074  mov      w8, #0x32b2
L0075  movk     w8, #0x141, lsl #16
L0076  add      w1, w8, #0x46c
L0077  ldp      x19, x30, [sp, #0x10]
L0078  mov      x2, xzr
L0079  ldr      x20, [sp], #0x20
L0080  b        TextConfigMgr::GetText@M19652
L0081  bl       ext_0006

; 2230  C4Game.ChatConfigMgr::GetChatParam
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0x4fa]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0xfc0]
L0010  bl       ext_0002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x4fa]
L0013  str      xzr, [sp, #8]
L0014  ldr      x0, [x20, #0x30]
L0015  cbz      x0, L0039
L0016  adrp     x8, ext_0001
L0017  ldr      x8, [x8, #0xfc0]
L0018  add      x2, sp, #8
L0019  mov      w1, w19
L0020  mov      w3, wzr
L0021  ldr      x4, [x8]
L0022  bl       ext_0003
L0023  mov      w8, w0
L0024  mov      w0, wzr
L0025  tbz      w8, #0, L0035
L0026  ldr      x8, [sp, #8]
L0027  cbz      x8, L0039
L0028  ldr      s0, [x8, #0x14]
L0029  mov      w8, #0x7f800000
L0030  fmov     s1, w8
L0031  mov      w9, #-0x80000000
L0032  fcvtzs   w8, s0
L0033  fcmp     s0, s1
L0034  csel     w0, w9, w8, eq
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  add      sp, sp, #0x30
L0038  ret
L0039  bl       ext_0004
