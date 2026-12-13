; 102286  BattleCmdSelectRandomSkill::OnRun(player)
L0000  sub      sp, sp, #0x50
L0001  stp      x23, x22, [sp, #0x20]
L0002  stp      x21, x20, [sp, #0x30]
L0003  stp      x19, x30, [sp, #0x40]
L0004  adrp     x21, ext_00000
L0005  adrp     x22, ext_00018
L0006  ldrb     w8, [x21, #0xb37]
L0007  ldr      x22, [x22, #0xb58]
L0008  mov      x19, x1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0031
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0x498]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00018
L0015  ldr      x0, [x0, #0xbf0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00018
L0018  ldr      x0, [x0, #0xb58]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00137
L0021  ldr      x0, [x0, #0x148]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0x9e8]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00184
L0027  ldr      x0, [x0, #0x268]
L0028  bl       ext_00002
L0029  mov      w8, #1
L0030  strb     w8, [x21, #0xb37]
L0031  ldr      x0, [x22]
L0032  mov      w1, #4
L0033  bl       ext_00007
L0034  cbz      x19, L0136
L0035  adrp     x8, ext_00001
L0036  ldr      x8, [x8, #0x9e8]
L0037  mov      x21, x0
L0038  ldr      x9, [x19, #0x18]
L0039  add      x1, sp, #0x18
L0040  ldr      x0, [x8]
L0041  str      x9, [sp, #0x18]
L0042  bl       ext_00040
L0043  cbz      x21, L0136
L0044  mov      x22, x0
L0045  cbz      x0, L0051
L0046  ldr      x8, [x21]
L0047  mov      x0, x22
L0048  ldr      x1, [x8, #0x40]
L0049  bl       ext_00019
L0050  cbz      x0, L0138
L0051  ldr      w8, [x21, #0x18]
L0052  cbz      w8, L0137
L0053  str      x22, [x21, #0x20]
L0054  ldr      x8, [x20, #0x20]
L0055  cbz      x8, L0136
L0056  adrp     x9, ext_00137
L0057  ldr      x9, [x9, #0x148]
L0058  ldr      w8, [x8, #0x10]
L0059  add      x1, sp, #0x14
L0060  ldr      x0, [x9]
L0061  str      w8, [sp, #0x14]
L0062  bl       ext_00040
L0063  mov      x22, x0
L0064  cbz      x0, L0070
L0065  ldr      x8, [x21]
L0066  mov      x0, x22
L0067  ldr      x1, [x8, #0x40]
L0068  bl       ext_00019
L0069  cbz      x0, L0138
L0070  ldr      w8, [x21, #0x18]
L0071  cmp      w8, #1
L0072  b.ls     L0137
L0073  str      x22, [x21, #0x28]
L0074  ldr      x8, [x20, #0x20]
L0075  cbz      x8, L0136
L0076  adrp     x23, ext_00018
L0077  ldr      x23, [x23, #0xbf0]
L0078  ldr      w8, [x8, #0x14]
L0079  add      x1, sp, #0x10
L0080  ldr      x0, [x23]
L0081  str      w8, [sp, #0x10]
L0082  bl       ext_00040
L0083  mov      x22, x0
L0084  cbz      x0, L0090
L0085  ldr      x8, [x21]
L0086  mov      x0, x22
L0087  ldr      x1, [x8, #0x40]
L0088  bl       ext_00019
L0089  cbz      x0, L0138
L0090  ldr      w8, [x21, #0x18]
L0091  cmp      w8, #2
L0092  b.ls     L0137
L0093  str      x22, [x21, #0x30]
L0094  ldr      x8, [x20, #0x20]
L0095  cbz      x8, L0136
L0096  ldr      w8, [x8, #0x18]
L0097  ldr      x0, [x23]
L0098  add      x1, sp, #0xc
L0099  str      w8, [sp, #0xc]
L0100  bl       ext_00040
L0101  mov      x22, x0
L0102  cbz      x0, L0108
L0103  ldr      x8, [x21]
L0104  mov      x0, x22
L0105  ldr      x1, [x8, #0x40]
L0106  bl       ext_00019
L0107  cbz      x0, L0138
L0108  ldr      w8, [x21, #0x18]
L0109  cmp      w8, #3
L0110  b.ls     L0137
L0111  adrp     x8, ext_00023
L0112  ldr      x8, [x8, #0x498]
L0113  str      x22, [x21, #0x38]
L0114  adrp     x22, ext_00184
L0115  ldr      x0, [x8]
L0116  ldr      w8, [x0, #0xe0]
L0117  ldr      x22, [x22, #0x268]
L0118  cbnz     w8, L0120
L0119  bl       ext_00016
L0120  ldr      x0, [x22]
L0121  mov      x1, x21
L0122  mov      x2, xzr
L0123  bl       ext_00262
L0124  ldr      x8, [x20, #0x20]
L0125  cbz      x8, L0136
L0126  ldp      w1, w2, [x8, #0x10]
L0127  ldr      w3, [x8, #0x18]
L0128  mov      x0, x19
L0129  mov      x4, xzr
L0130  bl       BattlePlayer::CheckAndSelectSkill
L0131  ldp      x19, x30, [sp, #0x40]
L0132  ldp      x21, x20, [sp, #0x30]
L0133  ldp      x23, x22, [sp, #0x20]
L0134  add      sp, sp, #0x50
L0135  ret
L0136  bl       ext_00011
L0137  bl       ext_00012
L0138  bl       ext_00020
L0139  mov      x1, xzr
L0140  bl       ext_00021

; 102287  BattleCmdSelectRandomSkill::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00184
L0004  ldrb     w8, [x20, #0xb38]
L0005  ldr      x21, [x21, #0x270]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00184
L0009  ldr      x0, [x0, #0x270]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xb38]
L0013  ldr      x1, [x21]
L0014  mov      x0, x19
L0015  ldp      x19, x30, [sp, #0x10]
L0016  ldp      x21, x20, [sp], #0x20
L0017  b        ext_00517
