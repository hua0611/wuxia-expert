; 102240  BattleCmdLearnAllRandomSkill::OnRun(player)
L0000  sub      sp, sp, #0x40
L0001  str      x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  adrp     x22, ext_00018
L0006  ldrb     w8, [x21, #0xb28]
L0007  ldr      x22, [x22, #0xb58]
L0008  mov      x20, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0028
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0x498]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00018
L0015  ldr      x0, [x0, #0xb58]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00137
L0018  ldr      x0, [x0, #0x148]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0x9e8]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00202
L0024  ldr      x0, [x0, #0xf48]
L0025  bl       ext_00002
L0026  mov      w8, #1
L0027  strb     w8, [x21, #0xb28]
L0028  ldr      x0, [x22]
L0029  mov      w1, #2
L0030  bl       ext_00007
L0031  cbz      x20, L0102
L0032  adrp     x8, ext_00001
L0033  ldr      x8, [x8, #0x9e8]
L0034  mov      x21, x0
L0035  ldr      x9, [x20, #0x18]
L0036  add      x1, sp, #0x18
L0037  ldr      x0, [x8]
L0038  str      x9, [sp, #0x18]
L0039  bl       ext_00040
L0040  cbz      x21, L0102
L0041  mov      x22, x0
L0042  cbz      x0, L0048
L0043  ldr      x8, [x21]
L0044  mov      x0, x22
L0045  ldr      x1, [x8, #0x40]
L0046  bl       ext_00019
L0047  cbz      x0, L0104
L0048  ldr      w8, [x21, #0x18]
L0049  cbz      w8, L0103
L0050  str      x22, [x21, #0x20]
L0051  ldr      x8, [x19, #0x20]
L0052  cbz      x8, L0102
L0053  adrp     x9, ext_00137
L0054  ldr      x9, [x9, #0x148]
L0055  ldr      w8, [x8, #0x10]
L0056  add      x1, sp, #0xc
L0057  ldr      x0, [x9]
L0058  str      w8, [sp, #0xc]
L0059  bl       ext_00040
L0060  mov      x22, x0
L0061  cbz      x0, L0067
L0062  ldr      x8, [x21]
L0063  mov      x0, x22
L0064  ldr      x1, [x8, #0x40]
L0065  bl       ext_00019
L0066  cbz      x0, L0104
L0067  ldr      w8, [x21, #0x18]
L0068  cmp      w8, #1
L0069  b.ls     L0103
L0070  adrp     x8, ext_00023
L0071  ldr      x8, [x8, #0x498]
L0072  str      x22, [x21, #0x28]
L0073  adrp     x22, ext_00202
L0074  ldr      x0, [x8]
L0075  ldr      w8, [x0, #0xe0]
L0076  ldr      x22, [x22, #0xf48]
L0077  cbnz     w8, L0079
L0078  bl       ext_00016
L0079  ldr      x0, [x22]
L0080  mov      x1, x21
L0081  mov      x2, xzr
L0082  bl       ext_00262
L0083  ldr      x8, [x19, #0x20]
L0084  cbz      x8, L0102
L0085  ldr      w1, [x8, #0x10]
L0086  mov      x0, x20
L0087  mov      x2, xzr
L0088  bl       BattlePlayer::CheckAndLearnAllSkill
L0089  ldr      x8, [x19, #0x10]
L0090  cbz      x8, L0102
L0091  ldr      x0, [x8, #0x78]
L0092  cbz      x0, L0097
L0093  ldr      x8, [x0]
L0094  ldr      x9, [x8, #0x248]
L0095  ldr      x1, [x8, #0x250]
L0096  blr      x9
L0097  ldp      x19, x30, [sp, #0x30]
L0098  ldp      x21, x20, [sp, #0x20]
L0099  ldr      x22, [sp, #0x10]
L0100  add      sp, sp, #0x40
L0101  ret
L0102  bl       ext_00011
L0103  bl       ext_00012
L0104  bl       ext_00020
L0105  mov      x1, xzr
L0106  bl       ext_00021

; 102241  BattleCmdLearnAllRandomSkill::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00202
L0004  ldrb     w8, [x20, #0xb29]
L0005  ldr      x21, [x21, #0xf50]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0xf50]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xb29]
L0013  ldr      x1, [x21]
L0014  mov      x0, x19
L0015  ldp      x19, x30, [sp, #0x10]
L0016  ldp      x21, x20, [sp], #0x20
L0017  b        ext_00517
