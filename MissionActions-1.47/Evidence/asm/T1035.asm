; 10737  C4Game.ShopDataMgr::UpdateChargeData
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_0000
L0004  adrp     x21, ext_0001
L0005  ldrb     w8, [x22, #0x33]
L0006  ldr      x21, [x21, #0xe28]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0027
L0010  adrp     x0, ext_0002
L0011  ldr      x0, [x0, #0x768]
L0012  bl       ext_0003
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0x5e0]
L0015  bl       ext_0003
L0016  adrp     x0, ext_0002
L0017  ldr      x0, [x0, #0x770]
L0018  bl       ext_0003
L0019  adrp     x0, ext_0004
L0020  ldr      x0, [x0, #0x730]
L0021  bl       ext_0003
L0022  adrp     x0, ext_0001
L0023  ldr      x0, [x0, #0xe28]
L0024  bl       ext_0003
L0025  mov      w8, #1
L0026  strb     w8, [x22, #0x33]
L0027  ldr      x0, [x21]
L0028  adrp     x21, ext_0004
L0029  adrp     x22, ext_0001
L0030  add      x20, x20, #0x18
L0031  ldr      w8, [x0, #0xe0]
L0032  ldr      x21, [x21, #0x730]
L0033  ldr      x22, [x22, #0x5e0]
L0034  cbnz     w8, L0036
L0035  bl       ext_0005
L0036  ldr      x2, [x21]
L0037  adrp     x21, ext_0002
L0038  ldr      x21, [x21, #0x768]
L0039  mov      x0, x19
L0040  mov      x1, x20
L0041  bl       ext_0006
L0042  ldr      x0, [x22]
L0043  ldr      w8, [x0, #0xe0]
L0044  cbnz     w8, L0046
L0045  bl       ext_0005
L0046  ldr      x0, [x21]
L0047  bl       ext_0007
L0048  cbz      x0, L0078
L0049  adrp     x10, ext_0002
L0050  ldr      x8, [x0]
L0051  ldr      x10, [x10, #0x770]
L0052  mov      x19, x0
L0053  ldrh     w9, [x8, #0x12e]
L0054  ldr      x1, [x10]
L0055  cbz      x9, L0064
L0056  ldr      x10, [x8, #0xb0]
L0057  add      x10, x10, #8
L0058  ldur     x11, [x10, #-8]
L0059  cmp      x11, x1
L0060  b.eq     L0068
L0061  subs     x9, x9, #1
L0062  add      x10, x10, #0x10
L0063  b.ne     L0058
L0064  mov      w2, #1
L0065  mov      x0, x19
L0066  bl       ext_0008
L0067  b        L0072
L0068  ldr      w9, [x10]
L0069  add      w9, w9, #1
L0070  add      x8, x8, w9, sxtw #4
L0071  add      x0, x8, #0x138
L0072  ldp      x2, x1, [x0]
L0073  mov      x0, x19
L0074  ldp      x19, x30, [sp, #0x20]
L0075  ldp      x21, x20, [sp, #0x10]
L0076  ldr      x22, [sp], #0x30
L0077  br       x2
L0078  bl       ext_0009

; 10745  C4Game.ShopDataMgr::GetChargeDataEntry
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x9, [x0, #0x18]
L0002  cbz      x9, L0024
L0003  ldrsh    w8, [x9, #0x14]
L0004  cmp      w8, #1
L0005  b.lt     L0021
L0006  ldr      x9, [x9, #0x18]
L0007  mov      w10, wzr
L0008  cbz      x9, L0024
L0009  ldr      w11, [x9, #0x18]
L0010  cmp      w10, w11
L0011  b.hs     L0025
L0012  add      x11, x9, w10, sxtw #3
L0013  ldr      x0, [x11, #0x20]
L0014  cbz      x0, L0024
L0015  ldr      w11, [x0, #0x10]
L0016  cmp      w11, w1
L0017  b.eq     L0022
L0018  add      w10, w10, #1
L0019  cmp      w10, w8
L0020  b.lt     L0008
L0021  mov      x0, xzr
L0022  ldr      x30, [sp], #0x10
L0023  ret
L0024  bl       ext_0000
L0025  bl       ext_0001

; 10746  C4Game.ShopDataMgr::IsFirstBuy
L0000  str      x30, [sp, #-0x10]!
L0001  bl       ShopDataMgr::GetChargeDataEntry@M10745
L0002  cbz      x0, L0007
L0003  ldr      w8, [x0, #0x18]
L0004  cmp      w8, #0
L0005  cset     w0, eq
L0006  b        L0008
L0007  mov      w0, #1
L0008  ldr      x30, [sp], #0x10
L0009  ret

; 10747  C4Game.ShopDataMgr::CheckIsYHaveCharge
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x10, [x0, #0x18]
L0002  cbz      x10, L0027
L0003  ldrsh    w8, [x10, #0x14]
L0004  cmp      w8, #1
L0005  b.lt     L0022
L0006  ldr      x10, [x10, #0x18]
L0007  mov      w9, wzr
L0008  mov      w11, w1
L0009  cbz      x10, L0027
L0010  ldr      w12, [x10, #0x18]
L0011  cmp      w9, w12
L0012  b.hs     L0028
L0013  add      x12, x10, w9, sxtw #3
L0014  ldr      x12, [x12, #0x20]
L0015  cbz      x12, L0027
L0016  ldrsw    x12, [x12, #0x10]
L0017  cmp      x12, x11
L0018  b.eq     L0024
L0019  add      w9, w9, #1
L0020  cmp      w9, w8
L0021  b.lt     L0009
L0022  mov      w0, wzr
L0023  b        L0025
L0024  mov      w0, #1
L0025  ldr      x30, [sp], #0x10
L0026  ret
L0027  bl       ext_0000
L0028  bl       ext_0001
