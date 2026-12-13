; 100901  SoulFormationConfigMgr::.ctor()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  adrp     x24, ext_00191
L0006  adrp     x20, ext_00191
L0007  adrp     x21, ext_00191
L0008  adrp     x22, ext_00191
L0009  ldrb     w8, [x23, #0x85d]
L0010  ldr      x24, [x24, #0x658]
L0011  ldr      x20, [x20, #0x660]
L0012  ldr      x21, [x21, #0x668]
L0013  ldr      x22, [x22, #0x670]
L0014  mov      x19, x0
L0015  tbnz     w8, #0, L0039
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0x678]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00191
L0020  ldr      x0, [x0, #0x668]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00191
L0023  ldr      x0, [x0, #0x680]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00191
L0026  ldr      x0, [x0, #0x660]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00191
L0029  ldr      x0, [x0, #0x658]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00191
L0032  ldr      x0, [x0, #0x688]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00191
L0035  ldr      x0, [x0, #0x670]
L0036  bl       ext_00002
L0037  mov      w8, #1
L0038  strb     w8, [x23, #0x85d]
L0039  ldr      x0, [x24]
L0040  bl       ext_00004
L0041  ldr      x1, [x20]
L0042  mov      x20, x0
L0043  bl       ext_00395
L0044  str      x20, [x19, #0x10]
L0045  ldr      x1, [x21]
L0046  mov      x0, x19
L0047  bl       ext_00167
L0048  ldr      x0, [x22]
L0049  ldr      x19, [x19, #0x10]
L0050  ldr      w8, [x0, #0xe0]
L0051  cbnz     w8, L0054
L0052  bl       ext_00016
L0053  ldr      x0, [x22]
L0054  ldr      x8, [x0, #0xb8]
L0055  ldr      x20, [x8, #8]
L0056  cbnz     x20, L0077
L0057  adrp     x23, ext_00191
L0058  adrp     x20, ext_00191
L0059  ldr      w8, [x0, #0xe0]
L0060  ldr      x23, [x23, #0x678]
L0061  ldr      x20, [x20, #0x688]
L0062  cbnz     w8, L0065
L0063  bl       ext_00016
L0064  ldr      x0, [x22]
L0065  ldr      x8, [x0, #0xb8]
L0066  ldr      x0, [x23]
L0067  ldr      x21, [x8]
L0068  bl       ext_00004
L0069  ldr      x2, [x20]
L0070  mov      x1, x21
L0071  mov      x3, xzr
L0072  mov      x20, x0
L0073  bl       ext_00391
L0074  ldr      x8, [x22]
L0075  ldr      x8, [x8, #0xb8]
L0076  str      x20, [x8, #8]
L0077  cbz      x19, L0088
L0078  adrp     x8, ext_00191
L0079  ldr      x8, [x8, #0x680]
L0080  mov      x0, x19
L0081  mov      x1, x20
L0082  ldp      x19, x30, [sp, #0x30]
L0083  ldr      x2, [x8]
L0084  ldp      x21, x20, [sp, #0x20]
L0085  ldp      x23, x22, [sp, #0x10]
L0086  ldr      x24, [sp], #0x40
L0087  b        ext_00401
L0088  bl       ext_00011

; 100902  SoulFormationConfigMgr::GetSoulFormationStarConfig(soulFormationId, star)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  adrp     x22, ext_00137
L0006  ldrb     w8, [x23, #0x85e]
L0007  ldr      x22, [x22, #0x480]
L0008  mov      w19, w2
L0009  mov      w20, w1
L0010  mov      x21, x0
L0011  tbnz     w8, #0, L0020
L0012  adrp     x0, ext_00137
L0013  ldr      x0, [x0, #0x480]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00191
L0016  ldr      x0, [x0, #0x690]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x23, #0x85e]
L0020  ldr      x0, [x22]
L0021  str      xzr, [sp, #8]
L0022  ldr      w8, [x0, #0xe0]
L0023  cbnz     w8, L0025
L0024  bl       ext_00016
L0025  ldr      x0, [x21, #0x10]
L0026  cbz      x0, L0043
L0027  adrp     x8, ext_00191
L0028  ldr      x8, [x8, #0x690]
L0029  mov      w1, w19
L0030  bfi      x1, x20, #0x20, #0x20
L0031  add      x2, sp, #8
L0032  ldr      x4, [x8]
L0033  mov      w3, wzr
L0034  bl       ext_00398
L0035  ldr      x8, [sp, #8]
L0036  ldp      x19, x30, [sp, #0x30]
L0037  ldp      x21, x20, [sp, #0x20]
L0038  ldp      x23, x22, [sp, #0x10]
L0039  tst      w0, #1
L0040  csel     x0, x8, xzr, ne
L0041  add      sp, sp, #0x40
L0042  ret
L0043  bl       ext_00011
