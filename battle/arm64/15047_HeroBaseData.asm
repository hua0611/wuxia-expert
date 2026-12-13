; 101459  HeroBaseData::.ctor()
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x20, ext_00000
L0007  adrp     x22, ext_00023
L0008  adrp     x21, ext_00023
L0009  adrp     x28, ext_00001
L0010  adrp     x27, ext_00001
L0011  adrp     x26, ext_00001
L0012  adrp     x25, ext_00001
L0013  adrp     x24, ext_00001
L0014  adrp     x23, ext_00001
L0015  ldr      x22, [x22, #0x580]
L0016  ldr      x21, [x21, #0x588]
L0017  ldr      x28, [x28, #0xa70]
L0018  ldrb     w8, [x20, #0x970]
L0019  ldr      x27, [x27, #0xe28]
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
L0051  strb     w8, [x20, #0x970]
L0052  ldr      x0, [x22]
L0053  bl       ext_00004
L0054  ldr      x1, [x21]
L0055  mov      x20, x0
L0056  bl       ext_00095
L0057  str      x20, [x19, #0x38]
L0058  ldr      x0, [x28]
L0059  bl       ext_00004
L0060  ldr      x1, [x27]
L0061  mov      x20, x0
L0062  bl       ext_00107
L0063  str      x20, [x19, #0x48]
L0064  ldr      x0, [x22]
L0065  bl       ext_00004
L0066  ldr      x1, [x21]
L0067  mov      x20, x0
L0068  bl       ext_00095
L0069  str      x20, [x19, #0x58]
L0070  ldr      x0, [x26]
L0071  bl       ext_00004
L0072  ldr      x1, [x25]
L0073  mov      x20, x0
L0074  bl       ext_00055
L0075  str      x20, [x19, #0x60]
L0076  ldr      x0, [x24]
L0077  bl       ext_00004
L0078  ldr      x1, [x23]
L0079  mov      x20, x0
L0080  bl       ext_00055
L0081  str      x20, [x19, #0x68]
L0082  ldr      x0, [x22]
L0083  bl       ext_00004
L0084  ldr      x1, [x21]
L0085  mov      x20, x0
L0086  bl       ext_00095
L0087  str      x20, [x19, #0x78]
L0088  ldr      x0, [x22]
L0089  bl       ext_00004
L0090  ldr      x1, [x21]
L0091  mov      x20, x0
L0092  bl       ext_00095
L0093  str      x20, [x19, #0x80]
L0094  ldr      x0, [x22]
L0095  bl       ext_00004
L0096  ldr      x1, [x21]
L0097  mov      x20, x0
L0098  bl       ext_00095
L0099  str      x20, [x19, #0x88]
L0100  mov      x0, x19
L0101  ldp      x19, x30, [sp, #0x50]
L0102  ldp      x21, x20, [sp, #0x40]
L0103  ldp      x23, x22, [sp, #0x30]
L0104  ldp      x25, x24, [sp, #0x20]
L0105  ldp      x27, x26, [sp, #0x10]
L0106  mov      x1, xzr
L0107  ldr      x28, [sp], #0x60
L0108  b        ext_00015
