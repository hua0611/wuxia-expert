; 98059  MonsterCreateParam::InitFromPool()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00001
L0004  ldrb     w8, [x20, #0x6df]
L0005  ldr      x21, [x21, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xa50]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xe50]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x688]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x20, #0x6df]
L0022  stp      xzr, xzr, [x19, #0x10]
L0023  str      wzr, [x19, #0x28]
L0024  str      xzr, [x19, #0x20]
L0025  ldr      x0, [x21]
L0026  adrp     x20, ext_00001
L0027  ldr      w8, [x0, #0xe0]
L0028  ldr      x20, [x20, #0x688]
L0029  cbnz     w8, L0032
L0030  bl       ext_00016
L0031  ldr      x0, [x21]
L0032  ldr      x8, [x0, #0xb8]
L0033  adrp     x21, ext_00001
L0034  ldr      x8, [x8, #0x30]
L0035  str      x8, [x19, #0x30]
L0036  ldr      x8, [x0, #0xb8]
L0037  ldr      x8, [x8, #0x30]
L0038  str      x8, [x19, #0x48]
L0039  ldr      x8, [x0, #0xb8]
L0040  ldr      x8, [x8, #0x30]
L0041  str      wzr, [x19, #0x58]
L0042  str      x8, [x19, #0x50]
L0043  ldr      x8, [x0, #0xb8]
L0044  ldr      x8, [x8, #0x30]
L0045  str      x8, [x19, #0x60]
L0046  ldr      x8, [x0, #0xb8]
L0047  ldr      x8, [x8, #0x30]
L0048  str      x8, [x19, #0x68]
L0049  ldr      x8, [x0, #0xb8]
L0050  ldr      x8, [x8, #0x30]
L0051  str      x8, [x19, #0x70]
L0052  ldr      x0, [x20]
L0053  ldr      w8, [x0, #0xe0]
L0054  ldr      x21, [x21, #0xa50]
L0055  cbnz     w8, L0058
L0056  bl       ext_00016
L0057  ldr      x0, [x20]
L0058  ldr      x8, [x0, #0xb8]
L0059  ldr      x9, [x8, #0x48]
L0060  ldur     q0, [x8, #0x38]
L0061  str      wzr, [x19, #0x90]
L0062  str      x9, [x19, #0x88]
L0063  stur     q0, [x19, #0x78]
L0064  ldr      x0, [x21]
L0065  ldr      w8, [x0, #0xe0]
L0066  cbnz     w8, L0069
L0067  bl       ext_00016
L0068  ldr      x0, [x21]
L0069  ldr      x8, [x0, #0xb8]
L0070  mov      w0, wzr
L0071  mov      x1, xzr
L0072  ldr      q0, [x8]
L0073  stur     q0, [x19, #0x98]
L0074  bl       Int128::op_Implicit
L0075  ldr      w8, [x19, #0x40]
L0076  stp      x0, x1, [x19, #0xa8]
L0077  cmp      w8, #1
L0078  b.lt     L0093
L0079  adrp     x21, ext_00001
L0080  ldr      x21, [x21, #0xe50]
L0081  mov      w20, wzr
L0082  ldr      x0, [x19, #0x38]
L0083  cbz      x0, L0097
L0084  ldr      x2, [x21]
L0085  mov      w1, w20
L0086  bl       ext_00039
L0087  cbz      x0, L0097
L0088  stp      xzr, xzr, [x0, #0x10]
L0089  ldr      w8, [x19, #0x40]
L0090  add      w20, w20, #1
L0091  cmp      w20, w8
L0092  b.lt     L0082
L0093  str      wzr, [x19, #0x40]
L0094  ldp      x19, x30, [sp, #0x10]
L0095  ldp      x21, x20, [sp], #0x20
L0096  ret
L0097  bl       ext_00011

; 98060  MonsterCreateParam::AddDropData(playerID, itemID, num)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00000
L0004  ldrb     w8, [x23, #0x6e0]
L0005  mov      w19, w3
L0006  mov      w20, w2
L0007  mov      x21, x1
L0008  mov      x22, x0
L0009  tbnz     w8, #0, L0030
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xe58]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xe60]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xe68]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xe50]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0xe70]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00001
L0026  ldr      x0, [x0, #0xe78]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x23, #0x6e0]
L0030  ldr      w8, [x22, #0x40]
L0031  ldr      x23, [x22, #0x38]
L0032  add      w8, w8, #1
L0033  str      w8, [x22, #0x40]
L0034  cbnz     x23, L0046
L0035  adrp     x8, ext_00001
L0036  ldr      x8, [x8, #0xe70]
L0037  adrp     x23, ext_00001
L0038  ldr      x0, [x8]
L0039  ldr      x23, [x23, #0xe60]
L0040  bl       ext_00004
L0041  ldr      x1, [x23]
L0042  mov      x23, x0
L0043  bl       ext_00055
L0044  str      x23, [x22, #0x38]
L0045  cbz      x23, L0100
L0046  ldr      w9, [x23, #0x18]
L0047  ldr      w8, [x22, #0x40]
L0048  cmp      w9, w8
L0049  b.ge     L0079
L0050  adrp     x8, ext_00001
L0051  ldr      x8, [x8, #0xe78]
L0052  ldr      x0, [x8]
L0053  bl       ext_00004
L0054  mov      x1, xzr
L0055  mov      x23, x0
L0056  bl       ext_00015
L0057  cbz      x23, L0100
L0058  str      x21, [x23, #0x10]
L0059  stp      w20, w19, [x23, #0x18]
L0060  ldr      x0, [x22, #0x38]
L0061  cbz      x0, L0100
L0062  adrp     x9, ext_00001
L0063  ldr      x9, [x9, #0xe58]
L0064  ldr      w10, [x0, #0x1c]
L0065  ldr      x8, [x0, #0x10]
L0066  ldr      x9, [x9]
L0067  add      w10, w10, #1
L0068  str      w10, [x0, #0x1c]
L0069  cbz      x8, L0100
L0070  ldrsw    x10, [x0, #0x18]
L0071  ldr      w11, [x8, #0x18]
L0072  cmp      w10, w11
L0073  b.hs     L0092
L0074  add      w9, w10, #1
L0075  add      x8, x8, x10, lsl #3
L0076  str      w9, [x0, #0x18]
L0077  str      x23, [x8, #0x20]
L0078  b        L0088
L0079  adrp     x9, ext_00001
L0080  ldr      x9, [x9, #0xe50]
L0081  sub      w1, w8, #1
L0082  mov      x0, x23
L0083  ldr      x2, [x9]
L0084  bl       ext_00039
L0085  cbz      x0, L0100
L0086  str      x21, [x0, #0x10]
L0087  stp      w20, w19, [x0, #0x18]
L0088  ldp      x19, x30, [sp, #0x20]
L0089  ldp      x21, x20, [sp, #0x10]
L0090  ldp      x23, x22, [sp], #0x30
L0091  ret
L0092  ldr      x8, [x9, #0x20]
L0093  ldp      x19, x30, [sp, #0x20]
L0094  ldp      x21, x20, [sp, #0x10]
L0095  mov      x1, x23
L0096  ldr      x8, [x8, #0xc0]
L0097  ldr      x2, [x8, #0x70]
L0098  ldp      x23, x22, [sp], #0x30
L0099  b        ext_00075
L0100  bl       ext_00011

; 98061  MonsterCreateParam::Destroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00001
L0004  ldrb     w8, [x20, #0x6e1]
L0005  ldr      x21, [x21, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xa50]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xe50]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x688]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x20, #0x6e1]
L0022  stp      xzr, xzr, [x19, #0x10]
L0023  str      wzr, [x19, #0x28]
L0024  str      xzr, [x19, #0x20]
L0025  ldr      x0, [x21]
L0026  adrp     x20, ext_00001
L0027  ldr      w8, [x0, #0xe0]
L0028  ldr      x20, [x20, #0x688]
L0029  cbnz     w8, L0032
L0030  bl       ext_00016
L0031  ldr      x0, [x21]
L0032  ldr      x8, [x0, #0xb8]
L0033  adrp     x21, ext_00001
L0034  ldr      x8, [x8, #0x30]
L0035  str      x8, [x19, #0x30]
L0036  ldr      x8, [x0, #0xb8]
L0037  ldr      x8, [x8, #0x30]
L0038  str      x8, [x19, #0x48]
L0039  ldr      x8, [x0, #0xb8]
L0040  ldr      x8, [x8, #0x30]
L0041  str      wzr, [x19, #0x58]
L0042  str      x8, [x19, #0x50]
L0043  ldr      x8, [x0, #0xb8]
L0044  ldr      x8, [x8, #0x30]
L0045  str      x8, [x19, #0x60]
L0046  ldr      x8, [x0, #0xb8]
L0047  ldr      x8, [x8, #0x30]
L0048  str      x8, [x19, #0x68]
L0049  ldr      x8, [x0, #0xb8]
L0050  ldr      x8, [x8, #0x30]
L0051  str      x8, [x19, #0x70]
L0052  ldr      x0, [x20]
L0053  ldr      w8, [x0, #0xe0]
L0054  ldr      x21, [x21, #0xa50]
L0055  cbnz     w8, L0058
L0056  bl       ext_00016
L0057  ldr      x0, [x20]
L0058  ldr      x8, [x0, #0xb8]
L0059  ldr      x9, [x8, #0x48]
L0060  ldur     q0, [x8, #0x38]
L0061  str      wzr, [x19, #0x90]
L0062  str      x9, [x19, #0x88]
L0063  stur     q0, [x19, #0x78]
L0064  ldr      x0, [x21]
L0065  ldr      w8, [x0, #0xe0]
L0066  cbnz     w8, L0069
L0067  bl       ext_00016
L0068  ldr      x0, [x21]
L0069  ldr      x8, [x0, #0xb8]
L0070  mov      w0, wzr
L0071  mov      x1, xzr
L0072  ldr      q0, [x8]
L0073  stur     q0, [x19, #0x98]
L0074  bl       Int128::op_Implicit
L0075  ldr      w8, [x19, #0x40]
L0076  stp      x0, x1, [x19, #0xa8]
L0077  cmp      w8, #1
L0078  b.lt     L0093
L0079  adrp     x21, ext_00001
L0080  ldr      x21, [x21, #0xe50]
L0081  mov      w20, wzr
L0082  ldr      x0, [x19, #0x38]
L0083  cbz      x0, L0097
L0084  ldr      x2, [x21]
L0085  mov      w1, w20
L0086  bl       ext_00039
L0087  cbz      x0, L0097
L0088  stp      xzr, xzr, [x0, #0x10]
L0089  ldr      w8, [x19, #0x40]
L0090  add      w20, w20, #1
L0091  cmp      w20, w8
L0092  b.lt     L0082
L0093  str      wzr, [x19, #0x40]
L0094  ldp      x19, x30, [sp, #0x10]
L0095  ldp      x21, x20, [sp], #0x20
L0096  ret
L0097  bl       ext_00011

; 98062  MonsterCreateParam::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
