; 8833  C4Game.MissionDataMgr.<>c::<SortByCanGet>b__18_0
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0xb7f]
L0005  mov      x19, x2
L0006  mov      x20, x1
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0xd90]
L0010  bl       ext_0002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xb7f]
L0013  strb     wzr, [sp, #0xc]
L0014  strb     wzr, [sp, #8]
L0015  cbz      x20, L0068
L0016  ldrb     w8, [x20, #0x20]
L0017  cmp      w8, #1
L0018  cset     w9, eq
L0019  strb     w9, [sp, #0xc]
L0020  cbz      x19, L0068
L0021  ldrb     w21, [x19, #0x20]
L0022  ldr      w10, [x20, #0x1c]
L0023  adrp     x8, ext_0001
L0024  ldr      x8, [x8, #0xd90]
L0025  cmp      w21, #1
L0026  cset     w11, eq
L0027  cmp      w10, #0
L0028  cset     w12, ne
L0029  cmp      w9, w11
L0030  strb     w12, [sp, #8]
L0031  b.eq     L0042
L0032  ldr      x0, [x8]
L0033  ldr      w8, [x0, #0xe0]
L0034  cbnz     w8, L0036
L0035  bl       ext_0003
L0036  cmp      w21, #1
L0037  cset     w1, eq
L0038  add      x0, sp, #0xc
L0039  mov      x2, xzr
L0040  bl       ext_0004
L0041  b        L0064
L0042  ldr      w21, [x19, #0x1c]
L0043  cmp      w21, #0
L0044  cset     w9, ne
L0045  cmp      w10, #0
L0046  cset     w10, ne
L0047  cmp      w10, w9
L0048  b.eq     L0060
L0049  ldr      x0, [x8]
L0050  ldr      w8, [x0, #0xe0]
L0051  cbnz     w8, L0053
L0052  bl       ext_0003
L0053  cmp      w21, #0
L0054  cset     w1, ne
L0055  add      x0, sp, #8
L0056  mov      x2, xzr
L0057  bl       ext_0004
L0058  neg      w0, w0
L0059  b        L0064
L0060  ldr      w1, [x19, #0x10]
L0061  add      x0, x20, #0x10
L0062  mov      x2, xzr
L0063  bl       ext_0005
L0064  ldp      x19, x30, [sp, #0x20]
L0065  ldp      x21, x20, [sp, #0x10]
L0066  add      sp, sp, #0x30
L0067  ret
L0068  bl       ext_0006
