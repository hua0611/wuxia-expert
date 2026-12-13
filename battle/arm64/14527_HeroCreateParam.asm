; 98052  HeroCreateParam::.ctor()
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x28, ext_00000
L0007  adrp     x27, ext_00001
L0008  adrp     x20, ext_00001
L0009  adrp     x22, ext_00023
L0010  adrp     x21, ext_00023
L0011  adrp     x26, ext_00001
L0012  adrp     x25, ext_00001
L0013  adrp     x24, ext_00001
L0014  adrp     x23, ext_00001
L0015  ldr      x27, [x27, #0xa70]
L0016  ldr      x20, [x20, #0xe28]
L0017  ldr      x22, [x22, #0x580]
L0018  ldrb     w8, [x28, #0x6de]
L0019  ldr      x21, [x21, #0x588]
L0020  ldr      x26, [x26, #0xe30]
L0021  ldr      x25, [x25, #0xe38]
L0022  ldr      x24, [x24, #0xe40]
L0023  ldr      x23, [x23, #0xe48]
L0024  mov      x19, x0
L0025  tbnz     w8, #0, L0052
L0026  adrp     x0, ext_00023
L0027  ldr      x0, [x0, #0x588]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00001
L0030  ldr      x0, [x0, #0xe48]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00001
L0033  ldr      x0, [x0, #0xe28]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00001
L0036  ldr      x0, [x0, #0xe38]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00023
L0039  ldr      x0, [x0, #0x580]
L0040  bl       ext_00002
L0041  adrp     x0, ext_00001
L0042  ldr      x0, [x0, #0xe40]
L0043  bl       ext_00002
L0044  adrp     x0, ext_00001
L0045  ldr      x0, [x0, #0xa70]
L0046  bl       ext_00002
L0047  adrp     x0, ext_00001
L0048  ldr      x0, [x0, #0xe30]
L0049  bl       ext_00002
L0050  mov      w8, #1
L0051  strb     w8, [x28, #0x6de]
L0052  mov      w8, #1
L0053  str      w8, [x19, #0x2c]
L0054  ldr      x0, [x27]
L0055  bl       ext_00004
L0056  ldr      x1, [x20]
L0057  mov      x20, x0
L0058  bl       ext_00107
L0059  str      x20, [x19, #0x40]
L0060  ldr      x0, [x22]
L0061  bl       ext_00004
L0062  ldr      x1, [x21]
L0063  mov      x20, x0
L0064  bl       ext_00095
L0065  str      x20, [x19, #0x48]
L0066  ldr      x0, [x22]
L0067  bl       ext_00004
L0068  ldr      x1, [x21]
L0069  mov      x20, x0
L0070  bl       ext_00095
L0071  str      x20, [x19, #0x58]
L0072  ldr      x0, [x26]
L0073  bl       ext_00004
L0074  ldr      x1, [x25]
L0075  mov      x20, x0
L0076  bl       ext_00055
L0077  str      x20, [x19, #0x60]
L0078  ldr      x0, [x24]
L0079  bl       ext_00004
L0080  ldr      x1, [x23]
L0081  mov      x20, x0
L0082  bl       ext_00055
L0083  str      x20, [x19, #0x68]
L0084  ldr      x0, [x22]
L0085  bl       ext_00004
L0086  ldr      x1, [x21]
L0087  mov      x20, x0
L0088  bl       ext_00095
L0089  str      x20, [x19, #0x78]
L0090  ldr      x0, [x22]
L0091  bl       ext_00004
L0092  ldr      x1, [x21]
L0093  mov      x20, x0
L0094  bl       ext_00095
L0095  str      x20, [x19, #0x80]
L0096  mov      x0, x19
L0097  ldp      x19, x30, [sp, #0x50]
L0098  ldp      x21, x20, [sp, #0x40]
L0099  ldp      x23, x22, [sp, #0x30]
L0100  ldp      x25, x24, [sp, #0x20]
L0101  ldp      x27, x26, [sp, #0x10]
L0102  mov      x1, xzr
L0103  ldr      x28, [sp], #0x60
L0104  b        ext_00015
