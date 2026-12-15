; 42566  C4Game.MissionPageUIItem::OnClickCantGetBtn
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_0000
L0005  ldrb     w8, [x20, #0xe4c]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0031
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0xf28]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0003
L0012  ldr      x0, [x0, #0x948]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0004
L0015  ldr      x0, [x0, #0x4d8]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0005
L0018  ldr      x0, [x0, #0xcd0]
L0019  bl       ext_0002
L0020  adrp     x0, ext_0005
L0021  ldr      x0, [x0, #0xcd8]
L0022  bl       ext_0002
L0023  adrp     x0, ext_0005
L0024  ldr      x0, [x0, #0x5f0]
L0025  bl       ext_0002
L0026  adrp     x0, ext_0006
L0027  ldr      x0, [x0, #0xc70]
L0028  bl       ext_0002
L0029  mov      w8, #1
L0030  strb     w8, [x20, #0xe4c]
L0031  ldr      x8, [x19, #0x1d0]
L0032  cbz      x8, L0145
L0033  adrp     x21, ext_0003
L0034  ldr      x21, [x21, #0x948]
L0035  ldr      x0, [x21]
L0036  bl       ext_0007
L0037  cbz      x0, L0150
L0038  ldr      w8, [x0, #0x38]
L0039  cbz      w8, L0044
L0040  ldr      x8, [x19, #0x1c0]
L0041  cbz      x8, L0150
L0042  ldr      w8, [x8, #0x10]
L0043  cbz      w8, L0079
L0044  ldr      x8, [x19, #0x1d0]
L0045  cbz      x8, L0150
L0046  ldr      w9, [x8, #0x38]
L0047  adrp     x8, ext_0004
L0048  ldr      x8, [x8, #0x4d8]
L0049  mov      w20, wzr
L0050  cmp      w9, #5
L0051  b.eq     L0057
L0052  cmp      w9, #0x64
L0053  b.eq     L0057
L0054  cmp      w9, #0xbe
L0055  b.eq     L0057
L0056  mov      w20, #1
L0057  ldr      x0, [x8]
L0058  bl       ext_0008
L0059  ldr      x8, [x19, #0x1d0]
L0060  cbz      x8, L0150
L0061  cbz      x0, L0150
L0062  ldr      w1, [x8, #0x38]
L0063  mov      x2, xzr
L0064  bl       UIJumpMgr::JumpUI@M11996
L0065  and      w8, w20, w0
L0066  cmp      w8, #1
L0067  b.ne     L0145
L0068  mov      x0, xzr
L0069  bl       UISys::get_Mgr@M26000
L0070  cbz      x0, L0150
L0071  adrp     x8, ext_0005
L0072  ldr      x8, [x8, #0x5f0]
L0073  ldp      x19, x30, [sp, #0x30]
L0074  ldp      x21, x20, [sp, #0x20]
L0075  ldp      x23, x22, [sp, #0x10]
L0076  ldr      x1, [x8]
L0077  ldr      x24, [sp], #0x40
L0078  b        ext_0009
L0079  mov      x0, xzr
L0080  bl       ext_0010
L0081  tbz      w0, #0, L0145
L0082  mov      x0, xzr
L0083  bl       ext_0011
L0084  tbz      w0, #0, L0145
L0085  adrp     x20, ext_0006
L0086  ldr      x20, [x20, #0xc70]
L0087  ldr      x0, [x21]
L0088  ldr      x19, [x20]
L0089  bl       ext_0007
L0090  cbz      x0, L0150
L0091  ldr      x8, [x0, #0x10]
L0092  cbz      x8, L0150
L0093  ldr      w8, [x8, #0x18]
L0094  cmp      w8, #3
L0095  b.lt     L0105
L0096  ldr      x0, [x21]
L0097  bl       ext_0007
L0098  cbz      x0, L0150
L0099  ldr      x8, [x0, #0x10]
L0100  cbz      x8, L0150
L0101  ldr      w9, [x8, #0x18]
L0102  cmp      w9, #2
L0103  b.ls     L0151
L0104  ldr      x19, [x8, #0x30]
L0105  adrp     x23, ext_0005
L0106  ldr      x23, [x23, #0xcd8]
L0107  ldr      x0, [x23]
L0108  ldr      w8, [x0, #0xe0]
L0109  cbnz     w8, L0112
L0110  bl       ext_0012
L0111  ldr      x0, [x23]
L0112  ldr      x8, [x0, #0xb8]
L0113  ldr      x20, [x20]
L0114  ldr      x21, [x8, #8]
L0115  cbnz     x21, L0136
L0116  adrp     x24, ext_0001
L0117  adrp     x21, ext_0005
L0118  ldr      w8, [x0, #0xe0]
L0119  ldr      x24, [x24, #0xf28]
L0120  ldr      x21, [x21, #0xcd0]
L0121  cbnz     w8, L0124
L0122  bl       ext_0012
L0123  ldr      x0, [x23]
L0124  ldr      x8, [x0, #0xb8]
L0125  ldr      x0, [x24]
L0126  ldr      x22, [x8]
L0127  bl       ext_0013
L0128  ldr      x2, [x21]
L0129  mov      x1, x22
L0130  mov      x3, xzr
L0131  mov      x21, x0
L0132  bl       ext_0014
L0133  ldr      x8, [x23]
L0134  ldr      x8, [x8, #0xb8]
L0135  str      x21, [x8, #8]
L0136  mov      x0, x20
L0137  mov      x1, x19
L0138  mov      x2, x21
L0139  ldp      x19, x30, [sp, #0x30]
L0140  ldp      x21, x20, [sp, #0x20]
L0141  ldp      x23, x22, [sp, #0x10]
L0142  mov      x3, xzr
L0143  ldr      x24, [sp], #0x40
L0144  b        ext_0015
L0145  ldp      x19, x30, [sp, #0x30]
L0146  ldp      x21, x20, [sp, #0x20]
L0147  ldp      x23, x22, [sp, #0x10]
L0148  ldr      x24, [sp], #0x40
L0149  ret
L0150  bl       ext_0016
L0151  bl       ext_0017
