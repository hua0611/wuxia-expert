; 100681  BattleCfgMgr::DestroyBattleCfg()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0x7d8]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0025
L0008  adrp     x0, ext_00137
L0009  ldr      x0, [x0, #0x568]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00137
L0012  ldr      x0, [x0, #0x570]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00137
L0015  ldr      x0, [x0, #0x578]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00137
L0018  ldr      x0, [x0, #0x580]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00137
L0021  ldr      x0, [x0, #0x588]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x20, #0x7d8]
L0025  ldr      x0, [x19, #0x10]
L0026  cbz      x0, L0096
L0027  adrp     x22, ext_00137
L0028  adrp     x23, ext_00137
L0029  adrp     x24, ext_00137
L0030  ldr      x22, [x22, #0x580]
L0031  ldr      x23, [x23, #0x568]
L0032  ldr      x24, [x24, #0x588]
L0033  mov      w20, wzr
L0034  ldr      w2, [x0, #0x18]
L0035  cmp      w20, w2
L0036  b.ge     L0097
L0037  ldr      x2, [x22]
L0038  mov      w1, w20
L0039  bl       ext_00039
L0040  cbz      x0, L0096
L0041  ldr      x8, [x0]
L0042  ldr      x1, [x23]
L0043  mov      x21, x0
L0044  ldrh     w9, [x8, #0x12e]
L0045  cbz      x9, L0054
L0046  ldr      x10, [x8, #0xb0]
L0047  add      x10, x10, #8
L0048  ldur     x11, [x10, #-8]
L0049  cmp      x11, x1
L0050  b.eq     L0058
L0051  subs     x9, x9, #1
L0052  add      x10, x10, #0x10
L0053  b.ne     L0048
L0054  mov      x0, x21
L0055  mov      w2, wzr
L0056  bl       ext_00042
L0057  b        L0061
L0058  ldrsw    x9, [x10]
L0059  add      x8, x8, x9, lsl #4
L0060  add      x0, x8, #0x138
L0061  ldp      x8, x1, [x0]
L0062  mov      x0, x21
L0063  blr      x8
L0064  ldr      x8, [x21]
L0065  ldr      x1, [x23]
L0066  ldrh     w9, [x8, #0x12e]
L0067  cbz      x9, L0076
L0068  ldr      x10, [x8, #0xb0]
L0069  add      x10, x10, #8
L0070  ldur     x11, [x10, #-8]
L0071  cmp      x11, x1
L0072  b.eq     L0080
L0073  subs     x9, x9, #1
L0074  add      x10, x10, #0x10
L0075  b.ne     L0070
L0076  mov      w2, #1
L0077  mov      x0, x21
L0078  bl       ext_00042
L0079  b        L0084
L0080  ldr      w9, [x10]
L0081  add      w9, w9, #1
L0082  add      x8, x8, w9, sxtw #4
L0083  add      x0, x8, #0x138
L0084  ldp      x8, x1, [x0]
L0085  mov      x0, x21
L0086  blr      x8
L0087  ldr      x0, [x19, #0x10]
L0088  cbz      x0, L0096
L0089  ldr      x3, [x24]
L0090  mov      w1, w20
L0091  mov      x2, xzr
L0092  bl       ext_00085
L0093  ldr      x0, [x19, #0x10]
L0094  add      w20, w20, #1
L0095  cbnz     x0, L0034
L0096  bl       ext_00011
L0097  ldr      w8, [x0, #0x1c]
L0098  cmp      w2, #1
L0099  add      w8, w8, #1
L0100  stp      wzr, w8, [x0, #0x18]
L0101  b.lt     L0110
L0102  ldr      x0, [x0, #0x10]
L0103  ldp      x19, x30, [sp, #0x30]
L0104  ldp      x21, x20, [sp, #0x20]
L0105  ldp      x23, x22, [sp, #0x10]
L0106  mov      w1, wzr
L0107  mov      x3, xzr
L0108  ldr      x24, [sp], #0x40
L0109  b        ext_00059
L0110  ldp      x19, x30, [sp, #0x30]
L0111  ldp      x21, x20, [sp, #0x20]
L0112  ldp      x23, x22, [sp, #0x10]
L0113  ldr      x24, [sp], #0x40
L0114  ret

; 100682  BattleCfgMgr::.ctor()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x23, ext_00137
L0005  adrp     x20, ext_00137
L0006  adrp     x21, ext_00137
L0007  ldrb     w8, [x22, #0x7d9]
L0008  ldr      x23, [x23, #0x590]
L0009  ldr      x20, [x20, #0x598]
L0010  ldr      x21, [x21, #0x5a0]
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0024
L0013  adrp     x0, ext_00137
L0014  ldr      x0, [x0, #0x5a0]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00137
L0017  ldr      x0, [x0, #0x598]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00137
L0020  ldr      x0, [x0, #0x590]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x22, #0x7d9]
L0024  ldr      x0, [x23]
L0025  bl       ext_00004
L0026  ldr      x1, [x20]
L0027  mov      x20, x0
L0028  bl       ext_00055
L0029  str      x20, [x19, #0x10]
L0030  ldr      x1, [x21]
L0031  mov      x0, x19
L0032  ldp      x19, x30, [sp, #0x20]
L0033  ldp      x21, x20, [sp, #0x10]
L0034  ldp      x23, x22, [sp], #0x30
L0035  b        ext_00167
