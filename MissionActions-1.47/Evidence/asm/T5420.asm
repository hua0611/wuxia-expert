; 46711  C4Game.ShopGroupCommonUIItem::SetFirstExtra
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  ldrb     w8, [x23, #0xa53]
L0005  mov      x19, x3
L0006  mov      w21, w2
L0007  mov      x22, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0x708]
L0012  bl       ext_0002
L0013  mov      w8, #1
L0014  strb     w8, [x23, #0xa53]
L0015  mov      x0, x22
L0016  mov      x1, xzr
L0017  bl       ext_0003
L0018  ldr      x8, [x20, #0x130]
L0019  cbz      x8, L0067
L0020  mov      w23, w0
L0021  mov      x0, x8
L0022  mov      x1, xzr
L0023  bl       ext_0004
L0024  cbz      x0, L0067
L0025  eor      w8, w23, #1
L0026  and      w1, w8, #1
L0027  mov      x2, xzr
L0028  bl       ext_0005
L0029  tbz      w23, #0, L0034
L0030  ldp      x19, x30, [sp, #0x20]
L0031  ldp      x21, x20, [sp, #0x10]
L0032  ldp      x23, x22, [sp], #0x30
L0033  ret
L0034  ldr      x0, [x20, #0x148]
L0035  cbz      x0, L0067
L0036  ldr      x8, [x0]
L0037  adrp     x23, ext_0001
L0038  mov      x1, x22
L0039  ldr      x9, [x8, #0x5e8]
L0040  ldr      x2, [x8, #0x5f0]
L0041  ldr      x23, [x23, #0x708]
L0042  blr      x9
L0043  ldr      x0, [x23]
L0044  ldr      x22, [x20, #0x150]
L0045  ldr      w8, [x0, #0xe0]
L0046  cbnz     w8, L0048
L0047  bl       ext_0006
L0048  mov      w0, w21
L0049  mov      w1, wzr
L0050  mov      x2, xzr
L0051  bl       UICommonCfg::GetCurrencyIconName@M22330
L0052  mov      x1, x0
L0053  mov      x0, x22
L0054  mov      w2, wzr
L0055  mov      x3, xzr
L0056  bl       UICommonCfg::SetSprite@M22325
L0057  ldr      x0, [x20, #0x138]
L0058  cbz      x0, L0067
L0059  ldr      x8, [x0]
L0060  mov      x1, x19
L0061  ldp      x19, x30, [sp, #0x20]
L0062  ldp      x21, x20, [sp, #0x10]
L0063  ldr      x3, [x8, #0x5e8]
L0064  ldr      x2, [x8, #0x5f0]
L0065  ldp      x23, x22, [sp], #0x30
L0066  br       x3
L0067  bl       ext_0007
