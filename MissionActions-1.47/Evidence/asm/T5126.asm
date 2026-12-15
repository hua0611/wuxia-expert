; 44356  C4Game.PVPMainUI::OnClickChallengeBtn
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x19, ext_0000
L0004  adrp     x20, ext_0001
L0005  ldrb     w8, [x19, #0x43f]
L0006  ldr      x20, [x20, #0xf28]
L0007  tbnz     w8, #0, L0025
L0008  adrp     x0, ext_0002
L0009  ldr      x0, [x0, #0xc08]
L0010  bl       ext_0003
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0xf28]
L0013  bl       ext_0003
L0014  adrp     x0, ext_0004
L0015  ldr      x0, [x0, #0x6b0]
L0016  bl       ext_0003
L0017  adrp     x0, ext_0004
L0018  ldr      x0, [x0, #0x6b8]
L0019  bl       ext_0003
L0020  adrp     x0, ext_0002
L0021  ldr      x0, [x0, #0xc18]
L0022  bl       ext_0003
L0023  mov      w8, #1
L0024  strb     w8, [x19, #0x43f]
L0025  ldr      x0, [x20]
L0026  bl       ext_0005
L0027  cbz      x0, L0084
L0028  mov      w1, #1
L0029  mov      w2, #1
L0030  mov      x3, xzr
L0031  bl       PVPDataMgr::CheckCanStartPVP@M9863
L0032  tbz      w0, #0, L0080
L0033  adrp     x22, ext_0004
L0034  ldr      x22, [x22, #0x6b8]
L0035  mov      x0, xzr
L0036  bl       UISys::get_Mgr@M26000
L0037  ldr      x8, [x22]
L0038  mov      x19, x0
L0039  ldr      w9, [x8, #0xe0]
L0040  cbnz     w9, L0044
L0041  mov      x0, x8
L0042  bl       ext_0006
L0043  ldr      x8, [x22]
L0044  ldr      x9, [x8, #0xb8]
L0045  ldr      x20, [x9, #8]
L0046  cbnz     x20, L0068
L0047  adrp     x23, ext_0002
L0048  adrp     x20, ext_0004
L0049  ldr      w9, [x8, #0xe0]
L0050  ldr      x23, [x23, #0xc08]
L0051  ldr      x20, [x20, #0x6b0]
L0052  cbnz     w9, L0056
L0053  mov      x0, x8
L0054  bl       ext_0006
L0055  ldr      x8, [x22]
L0056  ldr      x8, [x8, #0xb8]
L0057  ldr      x0, [x23]
L0058  ldr      x21, [x8]
L0059  bl       ext_0007
L0060  ldr      x2, [x20]
L0061  mov      x1, x21
L0062  mov      x3, xzr
L0063  mov      x20, x0
L0064  bl       ext_0008
L0065  ldr      x8, [x22]
L0066  ldr      x8, [x8, #0xb8]
L0067  str      x20, [x8, #8]
L0068  cbz      x19, L0084
L0069  adrp     x8, ext_0002
L0070  ldr      x8, [x8, #0xc18]
L0071  mov      x0, x19
L0072  mov      x1, x20
L0073  ldp      x19, x30, [sp, #0x20]
L0074  ldr      x4, [x8]
L0075  ldp      x21, x20, [sp, #0x10]
L0076  mov      w3, #1
L0077  mov      w2, wzr
L0078  ldp      x23, x22, [sp], #0x30
L0079  b        ext_0009
L0080  ldp      x19, x30, [sp, #0x20]
L0081  ldp      x21, x20, [sp, #0x10]
L0082  ldp      x23, x22, [sp], #0x30
L0083  ret
L0084  bl       ext_0010

; 44374  C4Game.PVPMainUI::RefreshFreeTimes
L0000  sub      sp, sp, #0x50
L0001  stp      d9, d8, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_0000
L0006  adrp     x20, ext_0001
L0007  ldrb     w8, [x21, #0x44f]
L0008  ldr      x20, [x20, #0xf28]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0028
L0011  adrp     x0, ext_0002
L0012  ldr      x0, [x0]
L0013  bl       ext_0003
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0xf28]
L0016  bl       ext_0003
L0017  adrp     x0, ext_0004
L0018  ldr      x0, [x0, #0xb58]
L0019  bl       ext_0003
L0020  adrp     x0, ext_0005
L0021  ldr      x0, [x0, #0x110]
L0022  bl       ext_0003
L0023  adrp     x0, ext_0006
L0024  ldr      x0, [x0, #0x640]
L0025  bl       ext_0003
L0026  mov      w8, #1
L0027  strb     w8, [x21, #0x44f]
L0028  ldr      x0, [x20]
L0029  bl       ext_0007
L0030  cbz      x0, L0155
L0031  ldr      x8, [x0, #0x38]
L0032  cbz      x8, L0137
L0033  ldr      x0, [x20]
L0034  bl       ext_0007
L0035  cbz      x0, L0155
L0036  ldr      x8, [x0, #0x38]
L0037  cbz      x8, L0155
L0038  adrp     x9, ext_0002
L0039  ldr      x9, [x9]
L0040  ldr      w20, [x8, #0x18]
L0041  ldr      x0, [x9]
L0042  bl       ext_0008
L0043  cbz      x0, L0155
L0044  mov      w1, #0xf
L0045  mov      w2, #1
L0046  mov      x3, xzr
L0047  bl       PVPConfigMgr::GetPVPParam@M9812
L0048  ldr      x0, [x19, #0x1a0]
L0049  cbz      x0, L0155
L0050  mov      x1, xzr
L0051  mov      v8.16b, v0.16b
L0052  bl       ext_0009
L0053  cbz      x0, L0155
L0054  ucvtf    d0, w20
L0055  fcvt     s9, d0
L0056  fcmp     s8, s9
L0057  b.ls     L0142
L0058  mov      w1, #1
L0059  mov      x2, xzr
L0060  bl       ext_0010
L0061  ldr      x0, [x19, #0x190]
L0062  cbz      x0, L0155
L0063  adrp     x20, ext_0006
L0064  adrp     x21, ext_0004
L0065  adrp     x23, ext_0005
L0066  ldr      x20, [x20, #0x640]
L0067  ldr      x21, [x21, #0xb58]
L0068  ldr      x23, [x23, #0x110]
L0069  mov      w1, wzr
L0070  mov      x2, xzr
L0071  bl       ext_0010
L0072  ldr      x0, [x20]
L0073  ldr      x19, [x19, #0x1a0]
L0074  bl       ext_0011
L0075  ldr      x8, [x21]
L0076  mov      x20, x0
L0077  mov      w1, #2
L0078  mov      x0, x8
L0079  bl       ext_0012
L0080  mov      x21, x0
L0081  fsub     s0, s8, s9
L0082  ldr      x0, [x23]
L0083  fcmp     s0, s8
L0084  fcsel    s1, s8, s0, gt
L0085  fcmp     s0, #0.0
L0086  fmov     s0, wzr
L0087  fcsel    s0, s1, s0, pl
L0088  add      x1, sp, #0xc
L0089  str      s0, [sp, #0xc]
L0090  bl       ext_0013
L0091  cbz      x21, L0155
L0092  mov      x22, x0
L0093  cbz      x0, L0099
L0094  ldr      x8, [x21]
L0095  mov      x0, x22
L0096  ldr      x1, [x8, #0x40]
L0097  bl       ext_0014
L0098  cbz      x0, L0157
L0099  ldr      w8, [x21, #0x18]
L0100  cbz      w8, L0156
L0101  str      x22, [x21, #0x20]
L0102  ldr      x0, [x23]
L0103  add      x1, sp, #8
L0104  str      s8, [sp, #8]
L0105  bl       ext_0013
L0106  mov      x22, x0
L0107  cbz      x0, L0113
L0108  ldr      x8, [x21]
L0109  mov      x0, x22
L0110  ldr      x1, [x8, #0x40]
L0111  bl       ext_0014
L0112  cbz      x0, L0157
L0113  ldr      w8, [x21, #0x18]
L0114  cmp      w8, #1
L0115  b.ls     L0156
L0116  str      x22, [x21, #0x28]
L0117  cbz      x20, L0155
L0118  mov      w1, #0x17e9
L0119  movk     w1, #0x141, lsl #16
L0120  mov      x0, x20
L0121  mov      x2, x21
L0122  mov      x3, xzr
L0123  bl       TextConfigMgr::GetText@M19654
L0124  cbz      x19, L0155
L0125  ldr      x8, [x19]
L0126  mov      x1, x0
L0127  mov      x0, x19
L0128  ldr      x9, [x8, #0x5e8]
L0129  ldr      x2, [x8, #0x5f0]
L0130  blr      x9
L0131  ldp      x19, x30, [sp, #0x40]
L0132  ldp      x21, x20, [sp, #0x30]
L0133  ldp      x23, x22, [sp, #0x20]
L0134  ldp      d9, d8, [sp, #0x10]
L0135  add      sp, sp, #0x50
L0136  ret
L0137  ldr      x0, [x19, #0x1a0]
L0138  cbz      x0, L0155
L0139  mov      x1, xzr
L0140  bl       ext_0009
L0141  cbz      x0, L0155
L0142  mov      w1, wzr
L0143  mov      x2, xzr
L0144  bl       ext_0010
L0145  ldr      x0, [x19, #0x190]
L0146  cbz      x0, L0155
L0147  ldp      x19, x30, [sp, #0x40]
L0148  ldp      x21, x20, [sp, #0x30]
L0149  ldp      x23, x22, [sp, #0x20]
L0150  ldp      d9, d8, [sp, #0x10]
L0151  mov      w1, #1
L0152  mov      x2, xzr
L0153  add      sp, sp, #0x50
L0154  b        ext_0010
L0155  bl       ext_0015
L0156  bl       ext_0016
L0157  bl       ext_0017
L0158  mov      x1, xzr
L0159  bl       ext_0018
