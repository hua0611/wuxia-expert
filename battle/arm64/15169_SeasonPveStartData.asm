; 102204  SeasonPveStartData::GetWeaponIDInfoList()
L0000  ldr      x1, [x0, #0x10]
L0001  b        SeasonPveStartData::GetIDInfoList

; 102205  SeasonPveStartData::GetCurseIDInfoList()
L0000  ldr      x1, [x0, #0x18]
L0001  b        SeasonPveStartData::GetIDInfoList

; 102206  SeasonPveStartData::GetIDInfoList(itemEntryList)
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x20, ext_00000
L0007  ldrb     w8, [x20, #0xb13]
L0008  mov      x19, x1
L0009  tbnz     w8, #0, L0036
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0xe78]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0xe80]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0xf30]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00202
L0020  ldr      x0, [x0, #0xe88]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00191
L0023  ldr      x0, [x0, #0xf38]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00202
L0026  ldr      x0, [x0, #0xe90]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00202
L0029  ldr      x0, [x0, #0xe98]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00202
L0032  ldr      x0, [x0, #0xea0]
L0033  bl       ext_00002
L0034  mov      w8, #1
L0035  strb     w8, [x20, #0xb13]
L0036  cbz      x19, L0125
L0037  ldr      w8, [x19, #0x18]
L0038  cmp      w8, #1
L0039  b.lt     L0125
L0040  adrp     x8, ext_00202
L0041  ldr      x8, [x8, #0xe98]
L0042  adrp     x20, ext_00202
L0043  ldr      x0, [x8]
L0044  ldr      x20, [x20, #0xe80]
L0045  bl       ext_00004
L0046  ldr      x1, [x20]
L0047  mov      x20, x0
L0048  bl       ext_00055
L0049  ldr      w8, [x19, #0x18]
L0050  cmp      w8, #1
L0051  b.lt     L0126
L0052  adrp     x24, ext_00202
L0053  adrp     x25, ext_00191
L0054  adrp     x26, ext_00202
L0055  adrp     x27, ext_00202
L0056  ldr      x24, [x24, #0xe90]
L0057  ldr      x25, [x25, #0xf38]
L0058  ldr      x26, [x26, #0xea0]
L0059  ldr      x27, [x27, #0xe78]
L0060  mov      w21, wzr
L0061  mov      w28, #1
L0062  ldr      x2, [x24]
L0063  mov      x0, x19
L0064  mov      w1, w21
L0065  bl       ext_00039
L0066  cbz      x20, L0134
L0067  ldr      w8, [x20, #0x18]
L0068  mov      x22, x0
L0069  cmp      w8, #1
L0070  b.lt     L0086
L0071  mov      w23, wzr
L0072  ldr      x2, [x25]
L0073  mov      x0, x20
L0074  mov      w1, w23
L0075  bl       ext_00039
L0076  cbz      x0, L0134
L0077  cbz      x22, L0134
L0078  ldr      w8, [x0, #0x10]
L0079  ldr      w9, [x22, #0x10]
L0080  cmp      w8, w9
L0081  b.eq     L0117
L0082  ldr      w8, [x20, #0x18]
L0083  add      w23, w23, #1
L0084  cmp      w23, w8
L0085  b.lt     L0072
L0086  ldr      x0, [x26]
L0087  bl       ext_00004
L0088  mov      x1, xzr
L0089  mov      x23, x0
L0090  bl       ext_00015
L0091  cbz      x22, L0134
L0092  cbz      x23, L0134
L0093  ldr      w8, [x22, #0x10]
L0094  stp      w8, w28, [x23, #0x10]
L0095  ldr      w10, [x20, #0x1c]
L0096  ldr      x8, [x20, #0x10]
L0097  ldr      x9, [x27]
L0098  add      w10, w10, #1
L0099  str      w10, [x20, #0x1c]
L0100  cbz      x8, L0134
L0101  ldrsw    x10, [x20, #0x18]
L0102  ldr      w11, [x8, #0x18]
L0103  cmp      w10, w11
L0104  b.hs     L0110
L0105  add      w9, w10, #1
L0106  add      x8, x8, x10, lsl #3
L0107  str      w9, [x20, #0x18]
L0108  str      x23, [x8, #0x20]
L0109  b        L0120
L0110  ldr      x8, [x9, #0x20]
L0111  mov      x0, x20
L0112  mov      x1, x23
L0113  ldr      x8, [x8, #0xc0]
L0114  ldr      x2, [x8, #0x70]
L0115  bl       ext_00075
L0116  b        L0120
L0117  ldr      w8, [x0, #0x14]
L0118  add      w8, w8, #1
L0119  str      w8, [x0, #0x14]
L0120  ldr      w8, [x19, #0x18]
L0121  add      w21, w21, #1
L0122  cmp      w21, w8
L0123  b.lt     L0062
L0124  b        L0126
L0125  mov      x20, xzr
L0126  mov      x0, x20
L0127  ldp      x19, x30, [sp, #0x50]
L0128  ldp      x21, x20, [sp, #0x40]
L0129  ldp      x23, x22, [sp, #0x30]
L0130  ldp      x25, x24, [sp, #0x20]
L0131  ldp      x27, x26, [sp, #0x10]
L0132  ldr      x28, [sp], #0x60
L0133  ret
L0134  bl       ext_00011

; 102207  SeasonPveStartData::AddToWeaponIDList(itemId, itemGid)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x19, ext_00000
L0004  adrp     x23, ext_00202
L0005  ldrb     w8, [x19, #0xb14]
L0006  ldr      x23, [x23, #0xea8]
L0007  mov      w20, w2
L0008  mov      w22, w1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0xea8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0xeb0]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x19, #0xb14]
L0019  ldr      x0, [x23]
L0020  bl       ext_00004
L0021  mov      x1, xzr
L0022  mov      x19, x0
L0023  bl       ext_00015
L0024  cbz      x19, L0056
L0025  stp      w22, w20, [x19, #0x10]
L0026  ldr      x0, [x21, #0x10]
L0027  cbz      x0, L0056
L0028  adrp     x9, ext_00202
L0029  ldr      x9, [x9, #0xeb0]
L0030  ldr      w10, [x0, #0x1c]
L0031  ldr      x8, [x0, #0x10]
L0032  ldr      x9, [x9]
L0033  add      w10, w10, #1
L0034  str      w10, [x0, #0x1c]
L0035  cbz      x8, L0056
L0036  ldrsw    x10, [x0, #0x18]
L0037  ldr      w11, [x8, #0x18]
L0038  cmp      w10, w11
L0039  b.hs     L0048
L0040  add      w9, w10, #1
L0041  add      x8, x8, x10, lsl #3
L0042  str      w9, [x0, #0x18]
L0043  str      x19, [x8, #0x20]
L0044  ldp      x19, x30, [sp, #0x20]
L0045  ldp      x21, x20, [sp, #0x10]
L0046  ldp      x23, x22, [sp], #0x30
L0047  ret
L0048  ldr      x8, [x9, #0x20]
L0049  mov      x1, x19
L0050  ldp      x19, x30, [sp, #0x20]
L0051  ldp      x21, x20, [sp, #0x10]
L0052  ldr      x8, [x8, #0xc0]
L0053  ldr      x2, [x8, #0x70]
L0054  ldp      x23, x22, [sp], #0x30
L0055  b        ext_00075
L0056  bl       ext_00011

; 102208  SeasonPveStartData::AddToCurseIDList(itemId, itemGid)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x19, ext_00000
L0004  adrp     x23, ext_00202
L0005  ldrb     w8, [x19, #0xb15]
L0006  ldr      x23, [x23, #0xea8]
L0007  mov      w20, w2
L0008  mov      w22, w1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0xea8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0xeb0]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x19, #0xb15]
L0019  ldr      x0, [x23]
L0020  bl       ext_00004
L0021  mov      x1, xzr
L0022  mov      x19, x0
L0023  bl       ext_00015
L0024  cbz      x19, L0056
L0025  stp      w22, w20, [x19, #0x10]
L0026  ldr      x0, [x21, #0x18]
L0027  cbz      x0, L0056
L0028  adrp     x9, ext_00202
L0029  ldr      x9, [x9, #0xeb0]
L0030  ldr      w10, [x0, #0x1c]
L0031  ldr      x8, [x0, #0x10]
L0032  ldr      x9, [x9]
L0033  add      w10, w10, #1
L0034  str      w10, [x0, #0x1c]
L0035  cbz      x8, L0056
L0036  ldrsw    x10, [x0, #0x18]
L0037  ldr      w11, [x8, #0x18]
L0038  cmp      w10, w11
L0039  b.hs     L0048
L0040  add      w9, w10, #1
L0041  add      x8, x8, x10, lsl #3
L0042  str      w9, [x0, #0x18]
L0043  str      x19, [x8, #0x20]
L0044  ldp      x19, x30, [sp, #0x20]
L0045  ldp      x21, x20, [sp, #0x10]
L0046  ldp      x23, x22, [sp], #0x30
L0047  ret
L0048  ldr      x8, [x9, #0x20]
L0049  mov      x1, x19
L0050  ldp      x19, x30, [sp, #0x20]
L0051  ldp      x21, x20, [sp, #0x10]
L0052  ldr      x8, [x8, #0xc0]
L0053  ldr      x2, [x8, #0x70]
L0054  ldp      x23, x22, [sp], #0x30
L0055  b        ext_00075
L0056  bl       ext_00011

; 102209  SeasonPveStartData::.ctor()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  adrp     x24, ext_00202
L0006  adrp     x23, ext_00202
L0007  adrp     x22, ext_00001
L0008  adrp     x21, ext_00001
L0009  ldrb     w8, [x20, #0xb16]
L0010  ldr      x24, [x24, #0xe68]
L0011  ldr      x23, [x23, #0xe70]
L0012  ldr      x22, [x22, #0xa70]
L0013  ldr      x21, [x21, #0xa78]
L0014  mov      x19, x0
L0015  tbnz     w8, #0, L0030
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0xe70]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xa78]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0xa70]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00202
L0026  ldr      x0, [x0, #0xe68]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x20, #0xb16]
L0030  ldr      x0, [x24]
L0031  bl       ext_00004
L0032  ldr      x1, [x23]
L0033  mov      x20, x0
L0034  bl       ext_00055
L0035  str      x20, [x19, #0x10]
L0036  ldr      x0, [x24]
L0037  bl       ext_00004
L0038  ldr      x1, [x23]
L0039  mov      x20, x0
L0040  bl       ext_00055
L0041  str      x20, [x19, #0x18]
L0042  ldr      x0, [x22]
L0043  bl       ext_00004
L0044  ldr      x2, [x21]
L0045  mov      w1, #6
L0046  mov      x20, x0
L0047  bl       ext_00044
L0048  str      x20, [x19, #0x20]
L0049  ldr      x0, [x22]
L0050  bl       ext_00004
L0051  ldr      x2, [x21]
L0052  mov      w1, #6
L0053  mov      x20, x0
L0054  bl       ext_00044
L0055  str      x20, [x19, #0x28]
L0056  mov      x0, x19
L0057  ldp      x19, x30, [sp, #0x30]
L0058  ldp      x21, x20, [sp, #0x20]
L0059  ldp      x23, x22, [sp, #0x10]
L0060  mov      x1, xzr
L0061  ldr      x24, [sp], #0x40
L0062  b        ext_00015
