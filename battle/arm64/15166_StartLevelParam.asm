; 102198  StartLevelParam::GetPlayerCnt()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xb0f]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xa90]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xb0f]
L0011  ldr      x8, [x19, #0x90]
L0012  cbz      x8, L0017
L0013  ldr      w0, [x8, #0x18]
L0014  ldp      x19, x30, [sp, #0x10]
L0015  ldr      x20, [sp], #0x20
L0016  ret
L0017  bl       ext_00011

; 102199  StartLevelParam::GetPlayerParam(idx)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xb10]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xa98]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xb10]
L0012  ldr      x0, [x20, #0x90]
L0013  cbz      x0, L0021
L0014  adrp     x8, ext_00001
L0015  ldr      x8, [x8, #0xa98]
L0016  mov      w1, w19
L0017  ldp      x19, x30, [sp, #0x10]
L0018  ldr      x2, [x8]
L0019  ldp      x21, x20, [sp], #0x20
L0020  b        ext_00039
L0021  bl       ext_00011

; 102200  StartLevelParam::AddPlayerCreateParam(playerParam)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xb11]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0xe30]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xb11]
L0012  ldr      x0, [x20, #0x90]
L0013  cbz      x0, L0040
L0014  adrp     x9, ext_00202
L0015  ldr      x9, [x9, #0xe30]
L0016  ldr      w10, [x0, #0x1c]
L0017  ldr      x8, [x0, #0x10]
L0018  ldr      x9, [x9]
L0019  add      w10, w10, #1
L0020  str      w10, [x0, #0x1c]
L0021  cbz      x8, L0040
L0022  ldrsw    x10, [x0, #0x18]
L0023  ldr      w11, [x8, #0x18]
L0024  cmp      w10, w11
L0025  b.hs     L0033
L0026  add      w9, w10, #1
L0027  add      x8, x8, x10, lsl #3
L0028  str      w9, [x0, #0x18]
L0029  str      x19, [x8, #0x20]
L0030  ldp      x19, x30, [sp, #0x10]
L0031  ldp      x21, x20, [sp], #0x20
L0032  ret
L0033  ldr      x8, [x9, #0x20]
L0034  mov      x1, x19
L0035  ldp      x19, x30, [sp, #0x10]
L0036  ldr      x8, [x8, #0xc0]
L0037  ldr      x2, [x8, #0x70]
L0038  ldp      x21, x20, [sp], #0x20
L0039  b        ext_00075
L0040  bl       ext_00011

; 102201  StartLevelParam::.ctor()
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x20, ext_00000
L0007  adrp     x28, ext_00202
L0008  adrp     x27, ext_00202
L0009  adrp     x26, ext_00202
L0010  adrp     x25, ext_00202
L0011  adrp     x24, ext_00202
L0012  adrp     x23, ext_00202
L0013  adrp     x22, ext_00023
L0014  adrp     x21, ext_00023
L0015  ldr      x28, [x28, #0xe38]
L0016  ldr      x27, [x27, #0xe40]
L0017  ldr      x26, [x26, #0xe48]
L0018  ldrb     w8, [x20, #0xb12]
L0019  ldr      x25, [x25, #0xe50]
L0020  ldr      x24, [x24, #0xe58]
L0021  ldr      x23, [x23, #0xe60]
L0022  ldr      x22, [x22, #0x580]
L0023  ldr      x21, [x21, #0x588]
L0024  mov      x19, x0
L0025  tbnz     w8, #0, L0052
L0026  adrp     x0, ext_00202
L0027  ldr      x0, [x0, #0xe58]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00023
L0030  ldr      x0, [x0, #0x588]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00202
L0033  ldr      x0, [x0, #0xe40]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00202
L0036  ldr      x0, [x0, #0xe50]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00023
L0039  ldr      x0, [x0, #0x580]
L0040  bl       ext_00002
L0041  adrp     x0, ext_00202
L0042  ldr      x0, [x0, #0xe38]
L0043  bl       ext_00002
L0044  adrp     x0, ext_00202
L0045  ldr      x0, [x0, #0xe48]
L0046  bl       ext_00002
L0047  adrp     x0, ext_00202
L0048  ldr      x0, [x0, #0xe60]
L0049  bl       ext_00002
L0050  mov      w8, #1
L0051  strb     w8, [x20, #0xb12]
L0052  ldr      x0, [x28]
L0053  bl       ext_00004
L0054  ldr      x1, [x27]
L0055  mov      x20, x0
L0056  bl       ext_00055
L0057  str      x20, [x19, #0x90]
L0058  ldr      x0, [x28]
L0059  bl       ext_00004
L0060  ldr      x1, [x27]
L0061  mov      x20, x0
L0062  bl       ext_00055
L0063  str      x20, [x19, #0x98]
L0064  ldr      x0, [x26]
L0065  bl       ext_00004
L0066  ldr      x2, [x25]
L0067  mov      w1, #2
L0068  mov      x20, x0
L0069  bl       ext_00073
L0070  str      x20, [x19, #0xa0]
L0071  ldr      x0, [x24]
L0072  bl       ext_00004
L0073  mov      x20, x0
L0074  bl       GrottoStartData::.ctor
L0075  str      x20, [x19, #0xb8]
L0076  ldr      x0, [x23]
L0077  bl       ext_00004
L0078  mov      x20, x0
L0079  bl       SeasonPveStartData::.ctor
L0080  str      x20, [x19, #0xc8]
L0081  ldr      x0, [x22]
L0082  bl       ext_00004
L0083  ldr      x1, [x21]
L0084  mov      x20, x0
L0085  bl       ext_00095
L0086  str      x20, [x19, #0xd0]
L0087  ldr      x0, [x22]
L0088  bl       ext_00004
L0089  ldr      x1, [x21]
L0090  mov      x20, x0
L0091  bl       ext_00095
L0092  str      x20, [x19, #0xd8]
L0093  mov      x0, x19
L0094  ldp      x19, x30, [sp, #0x50]
L0095  ldp      x21, x20, [sp, #0x40]
L0096  ldp      x23, x22, [sp, #0x30]
L0097  ldp      x25, x24, [sp, #0x20]
L0098  ldp      x27, x26, [sp, #0x10]
L0099  mov      x1, xzr
L0100  ldr      x28, [sp], #0x60
L0101  b        ext_00015
