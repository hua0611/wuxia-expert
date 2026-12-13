; 102288  BattleCmdSmallGameMoveWeapon::OnRun(player)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xb39]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0x558]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00194
L0011  ldr      x0, [x0, #0x1a0]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00023
L0014  ldr      x0, [x0, #0x580]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0xb39]
L0018  ldr      x8, [x19, #0x10]
L0019  cbz      x8, L0089
L0020  ldr      x8, [x19, #0x20]
L0021  cbz      x8, L0072
L0022  adrp     x9, ext_00023
L0023  ldr      x9, [x9, #0x580]
L0024  adrp     x20, ext_00194
L0025  ldr      w21, [x8, #0x18]
L0026  ldr      x0, [x9]
L0027  ldr      x20, [x20, #0x1a0]
L0028  bl       ext_00004
L0029  ldr      x2, [x20]
L0030  mov      w1, w21
L0031  mov      x20, x0
L0032  bl       ext_00195
L0033  ldr      x8, [x19, #0x20]
L0034  cbz      x8, L0072
L0035  adrp     x22, ext_00023
L0036  ldr      x22, [x22, #0x558]
L0037  mov      x21, xzr
L0038  ldrsw    x9, [x8, #0x18]
L0039  cmp      x21, x9
L0040  b.ge     L0073
L0041  ldr      x9, [x8, #0x20]
L0042  cbz      x9, L0072
L0043  ldr      w10, [x9, #0x18]
L0044  cmp      x21, x10
L0045  b.hs     L0093
L0046  cbz      x20, L0072
L0047  add      x9, x9, x21, lsl #2
L0048  ldr      w11, [x20, #0x1c]
L0049  ldr      w1, [x9, #0x20]
L0050  ldr      x9, [x20, #0x10]
L0051  ldr      x10, [x22]
L0052  add      w11, w11, #1
L0053  str      w11, [x20, #0x1c]
L0054  cbz      x9, L0072
L0055  ldrsw    x11, [x20, #0x18]
L0056  ldr      w12, [x9, #0x18]
L0057  cmp      w11, w12
L0058  b.hs     L0064
L0059  add      w10, w11, #1
L0060  add      x9, x9, x11, lsl #2
L0061  str      w10, [x20, #0x18]
L0062  str      w1, [x9, #0x20]
L0063  b        L0070
L0064  ldr      x8, [x10, #0x20]
L0065  mov      x0, x20
L0066  ldr      x8, [x8, #0xc0]
L0067  ldr      x2, [x8, #0x70]
L0068  bl       ext_00088
L0069  ldr      x8, [x19, #0x20]
L0070  add      x21, x21, #1
L0071  cbnz     x8, L0038
L0072  bl       ext_00011
L0073  ldr      x9, [x19, #0x10]
L0074  cbz      x9, L0072
L0075  ldr      x0, [x9, #0x78]
L0076  cbz      x0, L0072
L0077  ldr      x9, [x0]
L0078  ldrb     w10, [x8, #0x14]
L0079  ldr      w1, [x8, #0x10]
L0080  mov      x3, x20
L0081  ldr      x5, [x9, #0x358]
L0082  ldr      x4, [x9, #0x360]
L0083  ldp      x19, x30, [sp, #0x20]
L0084  ldp      x21, x20, [sp, #0x10]
L0085  cmp      w10, #1
L0086  cset     w2, eq
L0087  ldr      x22, [sp], #0x30
L0088  br       x5
L0089  ldp      x19, x30, [sp, #0x20]
L0090  ldp      x21, x20, [sp, #0x10]
L0091  ldr      x22, [sp], #0x30
L0092  ret
L0093  bl       ext_00012

; 102289  BattleCmdSmallGameMoveWeapon::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00184
L0004  ldrb     w8, [x20, #0xb3a]
L0005  ldr      x21, [x21, #0x278]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00184
L0009  ldr      x0, [x0, #0x278]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xb3a]
L0013  ldr      x1, [x21]
L0014  mov      x0, x19
L0015  ldp      x19, x30, [sp, #0x10]
L0016  ldp      x21, x20, [sp], #0x20
L0017  b        ext_00517
