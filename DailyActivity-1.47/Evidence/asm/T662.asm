; 5699  C4Game.DYShareDataMgr::NotifyDYShareTaskData
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_0000
L0006  ldrb     w8, [x21, #0xb02]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0039
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0x7c0]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0003
L0014  ldr      x0, [x0, #0x4d0]
L0015  bl       ext_0002
L0016  adrp     x0, ext_0004
L0017  ldr      x0, [x0, #0xc10]
L0018  bl       ext_0002
L0019  adrp     x0, ext_0001
L0020  ldr      x0, [x0, #0x5c0]
L0021  bl       ext_0002
L0022  adrp     x0, ext_0003
L0023  ldr      x0, [x0, #0x848]
L0024  bl       ext_0002
L0025  adrp     x0, ext_0005
L0026  ldr      x0, [x0, #0x5e0]
L0027  bl       ext_0002
L0028  adrp     x0, ext_0003
L0029  ldr      x0, [x0, #0x850]
L0030  bl       ext_0002
L0031  adrp     x0, ext_0001
L0032  ldr      x0, [x0, #0x7d0]
L0033  bl       ext_0002
L0034  adrp     x0, ext_0005
L0035  ldr      x0, [x0, #0xe28]
L0036  bl       ext_0002
L0037  mov      w8, #1
L0038  strb     w8, [x21, #0xb02]
L0039  str      xzr, [sp, #8]
L0040  cbz      x19, L0137
L0041  ldr      x0, [x20, #0x30]
L0042  cbz      x0, L0143
L0043  adrp     x8, ext_0001
L0044  ldr      x8, [x8, #0x5c0]
L0045  ldr      x1, [x8]
L0046  bl       ext_0006
L0047  ldr      w8, [x19, #0x10]
L0048  str      w8, [x20, #0x38]
L0049  ldr      w8, [x19, #0x1c]
L0050  cmp      w8, #1
L0051  b.lt     L0093
L0052  adrp     x23, ext_0001
L0053  adrp     x24, ext_0005
L0054  adrp     x25, ext_0001
L0055  adrp     x26, ext_0004
L0056  ldr      x23, [x23, #0x7c0]
L0057  ldr      x24, [x24, #0xe28]
L0058  ldr      x25, [x25, #0x7d0]
L0059  ldr      x26, [x26, #0xc10]
L0060  mov      x22, xzr
L0061  ldr      x0, [x23]
L0062  bl       ext_0007
L0063  mov      x1, xzr
L0064  mov      x21, x0
L0065  bl       ext_0008
L0066  str      x21, [sp, #8]
L0067  ldr      x8, [x19, #0x20]
L0068  cbz      x8, L0143
L0069  ldr      w9, [x8, #0x18]
L0070  cmp      x22, x9
L0071  b.hs     L0144
L0072  ldr      x0, [x24]
L0073  add      x8, x8, x22, lsl #3
L0074  ldr      x21, [x8, #0x20]
L0075  ldr      w9, [x0, #0xe0]
L0076  cbnz     w9, L0078
L0077  bl       ext_0009
L0078  ldr      x2, [x25]
L0079  add      x1, sp, #8
L0080  mov      x0, x21
L0081  bl       ext_0010
L0082  ldr      x2, [sp, #8]
L0083  cbz      x2, L0143
L0084  ldr      x0, [x20, #0x30]
L0085  cbz      x0, L0143
L0086  ldr      w1, [x2, #0x10]
L0087  ldr      x3, [x26]
L0088  bl       ext_0011
L0089  ldrsw    x8, [x19, #0x1c]
L0090  add      x22, x22, #1
L0091  cmp      x22, x8
L0092  b.lt     L0061
L0093  adrp     x8, ext_0003
L0094  ldr      x8, [x8, #0x4d0]
L0095  ldr      x0, [x8]
L0096  bl       ext_0012
L0097  cbz      x0, L0143
L0098  adrp     x20, ext_0005
L0099  adrp     x19, ext_0003
L0100  ldr      x20, [x20, #0x5e0]
L0101  ldr      x19, [x19, #0x848]
L0102  mov      x1, xzr
L0103  bl       MissionDataMgr::CheckDailyMissionRedPoint@M8796
L0104  ldr      x0, [x20]
L0105  ldr      w8, [x0, #0xe0]
L0106  cbnz     w8, L0108
L0107  bl       ext_0009
L0108  ldr      x0, [x19]
L0109  bl       ext_0013
L0110  cbz      x0, L0143
L0111  adrp     x10, ext_0003
L0112  ldr      x8, [x0]
L0113  ldr      x10, [x10, #0x850]
L0114  mov      x19, x0
L0115  ldrh     w9, [x8, #0x12e]
L0116  ldr      x1, [x10]
L0117  cbz      x9, L0126
L0118  ldr      x10, [x8, #0xb0]
L0119  add      x10, x10, #8
L0120  ldur     x11, [x10, #-8]
L0121  cmp      x11, x1
L0122  b.eq     L0130
L0123  subs     x9, x9, #1
L0124  add      x10, x10, #0x10
L0125  b.ne     L0120
L0126  mov      w2, #1
L0127  mov      x0, x19
L0128  bl       ext_0014
L0129  b        L0134
L0130  ldr      w9, [x10]
L0131  add      w9, w9, #1
L0132  add      x8, x8, w9, sxtw #4
L0133  add      x0, x8, #0x138
L0134  ldp      x8, x1, [x0]
L0135  mov      x0, x19
L0136  blr      x8
L0137  ldp      x19, x30, [sp, #0x40]
L0138  ldp      x21, x20, [sp, #0x30]
L0139  ldp      x23, x22, [sp, #0x20]
L0140  ldp      x25, x24, [sp, #0x10]
L0141  ldr      x26, [sp], #0x50
L0142  ret
L0143  bl       ext_0015
L0144  bl       ext_0016

; 5707  C4Game.DYShareDataMgr::GetDailyShareTaskEntry
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_0000
L0004  ldrb     w8, [x20, #0xb0a]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0021
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0xc20]
L0009  bl       ext_0002
L0010  adrp     x0, ext_0003
L0011  ldr      x0, [x0, #0x7d8]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0004
L0014  ldr      x0, [x0, #0x68]
L0015  bl       ext_0002
L0016  adrp     x0, ext_0004
L0017  ldr      x0, [x0, #0x78]
L0018  bl       ext_0002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0xb0a]
L0021  str      xzr, [sp, #8]
L0022  ldr      x0, [x19, #0x28]
L0023  cbz      x0, L0042
L0024  ldr      w8, [x0, #0x18]
L0025  cmp      w8, #1
L0026  b.lt     L0042
L0027  adrp     x21, ext_0004
L0028  ldr      x21, [x21, #0x78]
L0029  mov      w1, wzr
L0030  ldr      x2, [x21]
L0031  bl       ext_0005
L0032  cbz      x0, L0080
L0033  ldr      x8, [x19, #0x28]
L0034  cbz      x8, L0080
L0035  ldr      x2, [x21]
L0036  ldr      w20, [x0, #0x10]
L0037  mov      x0, x8
L0038  mov      w1, wzr
L0039  bl       ext_0005
L0040  cbnz     x0, L0043
L0041  b        L0080
L0042  mov      w20, wzr
L0043  ldr      x0, [x19, #0x30]
L0044  cbz      x0, L0080
L0045  adrp     x8, ext_0003
L0046  ldr      x8, [x8, #0x7d8]
L0047  add      x2, sp, #8
L0048  mov      w1, w20
L0049  ldr      x3, [x8]
L0050  bl       ext_0006
L0051  tbz      w0, #0, L0074
L0052  adrp     x8, ext_0001
L0053  ldr      x8, [x8, #0xc20]
L0054  ldr      x0, [x8]
L0055  bl       ext_0007
L0056  mov      x1, xzr
L0057  mov      x19, x0
L0058  bl       ext_0008
L0059  cbz      x19, L0080
L0060  str      wzr, [x19, #0x10]
L0061  ldr      x8, [sp, #8]
L0062  cbz      x8, L0080
L0063  ldr      w9, [x8, #0x14]
L0064  str      w9, [x19, #0x14]
L0065  ldr      w9, [x8, #0x20]
L0066  cmp      w9, #0
L0067  cset     w9, ne
L0068  strb     w9, [x19, #0x20]
L0069  ldr      d0, [x8, #0x18]
L0070  str      wzr, [x19, #0x24]
L0071  rev64    v0.2s, v0.2s
L0072  str      d0, [x19, #0x18]
L0073  b        L0075
L0074  mov      x19, xzr
L0075  mov      x0, x19
L0076  ldp      x19, x30, [sp, #0x20]
L0077  ldp      x21, x20, [sp, #0x10]
L0078  add      sp, sp, #0x30
L0079  ret
L0080  bl       ext_0009
