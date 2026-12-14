; 42620  C4Game.WeeklyMissionItem::OnClickGetBtn
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0xe6c]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0x5e8]
L0008  bl       ext_0002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xe6c]
L0011  ldr      x8, [x19, #0x178]
L0012  cbz      x8, L0030
L0013  ldr      x9, [x19, #0x188]
L0014  cbz      x9, L0033
L0015  ldrsw    x10, [x8, #0x14]
L0016  ldr      w9, [x9, #0x28]
L0017  cmp      x10, x9
L0018  b.lt     L0030
L0019  ldrb     w8, [x8, #0x18]
L0020  cbnz     w8, L0030
L0021  adrp     x8, ext_0001
L0022  ldr      x8, [x8, #0x5e8]
L0023  ldr      x0, [x8]
L0024  bl       ext_0003
L0025  cbz      x0, L0033
L0026  ldp      x19, x30, [sp, #0x10]
L0027  mov      x1, xzr
L0028  ldr      x20, [sp], #0x20
L0029  b        MissionNetMgr::DrawnWeekMissionAllAwardReq@M8860
L0030  ldp      x19, x30, [sp, #0x10]
L0031  ldr      x20, [sp], #0x20
L0032  ret
L0033  bl       ext_0004

; 42626  C4Game.WeeklyMissionItem::RefreshStatus
L0000  stp      d9, d8, [sp, #-0x40]!
L0001  str      x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_0000
L0005  ldrb     w8, [x20, #0xe71]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x640]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0003
L0012  ldr      x0, [x0, #0x840]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0004
L0015  ldr      x0, [x0, #0xaf0]
L0016  bl       ext_0002
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0xe71]
L0019  ldr      x8, [x19, #0x178]
L0020  cbz      x8, L0031
L0021  ldr      x9, [x19, #0x188]
L0022  cbz      x9, L0145
L0023  ldrsw    x10, [x8, #0x14]
L0024  ldr      w9, [x9, #0x28]
L0025  ldrb     w8, [x8, #0x18]
L0026  cmp      x10, x9
L0027  cset     w22, ge
L0028  cmp      w8, #0
L0029  cset     w21, ne
L0030  b        L0033
L0031  mov      w22, wzr
L0032  mov      w21, wzr
L0033  ldr      x0, [x19, #0x130]
L0034  cbz      x0, L0145
L0035  mov      x1, xzr
L0036  bl       ext_0005
L0037  cbz      x0, L0145
L0038  cmp      w21, #0
L0039  cset     w8, eq
L0040  and      w20, w22, w8
L0041  mov      w1, w20
L0042  mov      x2, xzr
L0043  bl       ext_0006
L0044  ldr      x0, [x19, #0x148]
L0045  cbz      x0, L0145
L0046  mov      x1, xzr
L0047  bl       ext_0005
L0048  cbz      x0, L0145
L0049  cmp      w22, #0
L0050  cset     w1, eq
L0051  mov      x2, xzr
L0052  bl       ext_0006
L0053  ldr      x0, [x19, #0x158]
L0054  cbz      x0, L0145
L0055  mov      x1, xzr
L0056  bl       ext_0005
L0057  cbz      x0, L0145
L0058  mov      w1, w21
L0059  mov      x2, xzr
L0060  bl       ext_0006
L0061  ldr      x0, [x19, #0x118]
L0062  cbz      x0, L0145
L0063  mov      x1, xzr
L0064  bl       ext_0005
L0065  cbz      x0, L0145
L0066  cmp      w21, #0
L0067  cset     w1, eq
L0068  mov      x2, xzr
L0069  bl       ext_0006
L0070  ldr      x0, [x19, #0x190]
L0071  cbnz     w21, L0083
L0072  eor      w8, w22, #1
L0073  tbnz     w8, #0, L0083
L0074  cbnz     x0, L0084
L0075  adrp     x8, ext_0003
L0076  ldr      x8, [x8, #0x840]
L0077  ldr      x1, [x19, #0x140]
L0078  mov      w2, #1
L0079  mov      x0, x19
L0080  ldr      x3, [x8]
L0081  bl       ext_0007
L0082  str      x0, [x19, #0x190]
L0083  cbz      x0, L0087
L0084  mov      w1, w20
L0085  mov      x2, xzr
L0086  bl       RedNoteIcon::ShowRedNode@M31157
L0087  ldr      x8, [x19, #0x178]
L0088  cbz      x8, L0092
L0089  ldr      s0, [x8, #0x14]
L0090  scvtf    s0, s0
L0091  b        L0093
L0092  fmov     s0, wzr
L0093  ldr      x8, [x19, #0x188]
L0094  cbz      x8, L0145
L0095  adrp     x21, ext_0001
L0096  ldr      s1, [x8, #0x28]
L0097  ldr      x21, [x21, #0x640]
L0098  fmov     s2, #1.00000000
L0099  ldr      x20, [x19, #0x128]
L0100  ucvtf    d1, d1
L0101  ldr      x0, [x21]
L0102  fcvt     s1, d1
L0103  fmax     s8, s1, s2
L0104  fcmp     s0, s8
L0105  fcsel    s9, s0, s8, mi
L0106  bl       ext_0008
L0107  cbz      x0, L0145
L0108  mov      v0.16b, v9.16b
L0109  mov      x1, xzr
L0110  bl       TextConfigMgr::Numdispose@M19668
L0111  ldr      x8, [x21]
L0112  mov      x21, x0
L0113  mov      x0, x8
L0114  bl       ext_0008
L0115  cbz      x0, L0145
L0116  adrp     x22, ext_0004
L0117  ldr      x22, [x22, #0xaf0]
L0118  mov      v0.16b, v8.16b
L0119  mov      x1, xzr
L0120  bl       TextConfigMgr::Numdispose@M19668
L0121  ldr      x8, [x22]
L0122  mov      x2, x0
L0123  mov      x1, x21
L0124  mov      x3, xzr
L0125  mov      x0, x8
L0126  bl       ext_0009
L0127  cbz      x20, L0145
L0128  ldr      x8, [x20]
L0129  mov      x1, x0
L0130  mov      x0, x20
L0131  ldr      x9, [x8, #0x5e8]
L0132  ldr      x2, [x8, #0x5f0]
L0133  blr      x9
L0134  ldr      x0, [x19, #0x120]
L0135  cbz      x0, L0145
L0136  ldr      x8, [x0]
L0137  ldp      x19, x30, [sp, #0x30]
L0138  ldp      x21, x20, [sp, #0x20]
L0139  ldr      x22, [sp, #0x10]
L0140  ldr      x2, [x8, #0x428]
L0141  ldr      x1, [x8, #0x430]
L0142  fdiv     s0, s9, s8
L0143  ldp      d9, d8, [sp], #0x40
L0144  br       x2
L0145  bl       ext_0010
