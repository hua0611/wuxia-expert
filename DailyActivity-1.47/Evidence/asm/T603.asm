; 5183  C4Game.MissionAchieveConfigMgr::GetDailyMissionCfg
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0x2c2]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x7b8]
L0010  bl       ext_0002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x2c2]
L0013  str      xzr, [sp, #8]
L0014  ldr      x0, [x20, #0x10]
L0015  cbz      x0, L0030
L0016  adrp     x8, ext_0001
L0017  ldr      x8, [x8, #0x7b8]
L0018  add      x2, sp, #8
L0019  mov      w1, w19
L0020  mov      w3, wzr
L0021  ldr      x4, [x8]
L0022  bl       ext_0003
L0023  ldr      x8, [sp, #8]
L0024  ldp      x19, x30, [sp, #0x20]
L0025  ldp      x21, x20, [sp, #0x10]
L0026  tst      w0, #1
L0027  csel     x0, x8, xzr, ne
L0028  add      sp, sp, #0x30
L0029  ret
L0030  bl       ext_0004

; 5187  C4Game.MissionAchieveConfigMgr::GetDangWei
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0x2c5]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x7d0]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0x7d8]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0x7e0]
L0016  bl       ext_0002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0x2c5]
L0019  ldr      x0, [x20, #0x38]
L0020  cbz      x0, L0059
L0021  adrp     x22, ext_0001
L0022  ldr      x22, [x22, #0x7e0]
L0023  ldr      x1, [x22]
L0024  bl       ext_0003
L0025  cbz      x0, L0059
L0026  ldr      x0, [x20, #0x38]
L0027  cbz      x0, L0055
L0028  adrp     x23, ext_0001
L0029  ldr      x23, [x23, #0x7d8]
L0030  mov      w21, wzr
L0031  ldr      x1, [x22]
L0032  bl       ext_0003
L0033  cbz      x0, L0055
L0034  ldr      w8, [x0, #0x18]
L0035  cmp      w21, w8
L0036  b.ge     L0056
L0037  ldr      x0, [x20, #0x38]
L0038  cbz      x0, L0055
L0039  ldr      x1, [x22]
L0040  bl       ext_0003
L0041  cbz      x0, L0055
L0042  ldr      x2, [x23]
L0043  mov      w1, w21
L0044  bl       ext_0004
L0045  cbz      x0, L0052
L0046  ldr      w8, [x0, #0x14]
L0047  cmp      w8, w19
L0048  b.hi     L0052
L0049  ldr      w8, [x0, #0x18]
L0050  cmp      w8, w19
L0051  b.hs     L0058
L0052  ldr      x0, [x20, #0x38]
L0053  add      w21, w21, #1
L0054  cbnz     x0, L0031
L0055  bl       ext_0005
L0056  mov      w0, wzr
L0057  b        L0059
L0058  ldr      w0, [x0, #0x10]
L0059  ldp      x19, x30, [sp, #0x20]
L0060  ldp      x21, x20, [sp, #0x10]
L0061  ldp      x23, x22, [sp], #0x30
L0062  ret

; 5188  C4Game.MissionAchieveConfigMgr::GetWeeklyMissionActiveAwardConfigList
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0x2c6]
L0005  mov      w20, w1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x7e8]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0x7f0]
L0013  bl       ext_0002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x2c6]
L0016  mov      x0, x19
L0017  mov      w1, w20
L0018  str      xzr, [sp, #8]
L0019  bl       MissionAchieveConfigMgr::GetDangWei@M5187
L0020  ldr      x8, [x19, #0x30]
L0021  cbz      x8, L0042
L0022  adrp     x9, ext_0001
L0023  ldr      x9, [x9, #0x7f0]
L0024  mov      w19, w0
L0025  mov      x0, x8
L0026  ldr      x1, [x9]
L0027  bl       ext_0003
L0028  cbz      x0, L0042
L0029  adrp     x8, ext_0001
L0030  ldr      x8, [x8, #0x7e8]
L0031  add      x2, sp, #8
L0032  mov      w1, w19
L0033  ldr      x3, [x8]
L0034  bl       ext_0004
L0035  ldr      x8, [sp, #8]
L0036  ldp      x19, x30, [sp, #0x20]
L0037  ldp      x21, x20, [sp, #0x10]
L0038  tst      w0, #1
L0039  csel     x0, x8, xzr, ne
L0040  add      sp, sp, #0x30
L0041  ret
L0042  bl       ext_0005

; 5189  C4Game.MissionAchieveConfigMgr::GetWeeklyMissionConfig
L0000  sub      sp, sp, #0x70
L0001  str      x22, [sp, #0x40]
L0002  stp      x21, x20, [sp, #0x50]
L0003  stp      x19, x30, [sp, #0x60]
L0004  adrp     x22, ext_0000
L0005  adrp     x21, ext_0001
L0006  adrp     x19, ext_0001
L0007  ldrb     w8, [x22, #0x2c7]
L0008  ldr      x21, [x21, #0x7f8]
L0009  ldr      x19, [x19, #0x800]
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0038
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x808]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0x810]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0001
L0019  ldr      x0, [x0, #0x818]
L0020  bl       ext_0002
L0021  adrp     x0, ext_0001
L0022  ldr      x0, [x0, #0x820]
L0023  bl       ext_0002
L0024  adrp     x0, ext_0001
L0025  ldr      x0, [x0, #0x828]
L0026  bl       ext_0002
L0027  adrp     x0, ext_0001
L0028  ldr      x0, [x0, #0x800]
L0029  bl       ext_0002
L0030  adrp     x0, ext_0001
L0031  ldr      x0, [x0, #0x7f8]
L0032  bl       ext_0002
L0033  adrp     x0, ext_0001
L0034  ldr      x0, [x0, #0x830]
L0035  bl       ext_0002
L0036  mov      w8, #1
L0037  strb     w8, [x22, #0x2c7]
L0038  ldr      x0, [x21]
L0039  stp      xzr, xzr, [sp, #0x28]
L0040  str      xzr, [sp, #0x20]
L0041  bl       ext_0003
L0042  ldr      x1, [x19]
L0043  mov      x19, x0
L0044  bl       ext_0004
L0045  ldr      x0, [x20, #0x10]
L0046  cbz      x0, L0111
L0047  adrp     x8, ext_0001
L0048  ldr      x8, [x8, #0x830]
L0049  ldr      x1, [x8]
L0050  bl       ext_0005
L0051  cbz      x0, L0111
L0052  adrp     x8, ext_0001
L0053  ldr      x8, [x8, #0x828]
L0054  adrp     x21, ext_0001
L0055  adrp     x22, ext_0001
L0056  adrp     x20, ext_0001
L0057  ldr      x1, [x8]
L0058  ldr      x21, [x21, #0x810]
L0059  ldr      x22, [x22, #0x820]
L0060  ldr      x20, [x20, #0x808]
L0061  add      x8, sp, #8
L0062  bl       ext_0006
L0063  ldur     q0, [sp, #8]
L0064  ldr      x8, [sp, #0x18]
L0065  str      q0, [sp, #0x20]
L0066  str      x8, [sp, #0x30]
L0067  ldr      x1, [x21]
L0068  add      x0, sp, #0x20
L0069  bl       ext_0007
L0070  tbz      w0, #0, L0099
L0071  ldr      x8, [sp, #0x30]
L0072  cbz      x8, L0108
L0073  ldrb     w9, [x8, #0x14]
L0074  cmp      w9, #1
L0075  b.ne     L0067
L0076  cbz      x19, L0110
L0077  ldr      w11, [x19, #0x1c]
L0078  ldr      x9, [x19, #0x10]
L0079  ldr      x10, [x22]
L0080  add      w11, w11, #1
L0081  str      w11, [x19, #0x1c]
L0082  cbz      x9, L0109
L0083  ldrsw    x11, [x19, #0x18]
L0084  ldr      w12, [x9, #0x18]
L0085  cmp      w11, w12
L0086  b.hs     L0092
L0087  add      w10, w11, #1
L0088  add      x9, x9, x11, lsl #3
L0089  str      w10, [x19, #0x18]
L0090  str      x8, [x9, #0x20]
L0091  b        L0067
L0092  ldr      x9, [x10, #0x20]
L0093  ldr      x9, [x9, #0xc0]
L0094  ldr      x2, [x9, #0x70]
L0095  mov      x0, x19
L0096  mov      x1, x8
L0097  bl       ext_0008
L0098  b        L0067
L0099  ldr      x1, [x20]
L0100  add      x0, sp, #0x20
L0101  bl       ext_0009
L0102  mov      x0, x19
L0103  ldp      x19, x30, [sp, #0x60]
L0104  ldp      x21, x20, [sp, #0x50]
L0105  ldr      x22, [sp, #0x40]
L0106  add      sp, sp, #0x70
L0107  ret
L0108  bl       ext_0010
L0109  bl       ext_0010
L0110  bl       ext_0010
L0111  bl       ext_0010
L0112  b        L0115
L0113  b        L0115
L0114  b        L0115
L0115  mov      x20, x0
L0116  cmp      w1, #1
L0117  b.ne     L0130
L0118  mov      x0, x20
L0119  bl       ext_0011
L0120  ldr      x21, [x0]
L0121  bl       ext_0012
L0122  adrp     x8, ext_0001
L0123  ldr      x8, [x8, #0x808]
L0124  add      x0, sp, #0x20
L0125  ldr      x1, [x8]
L0126  bl       ext_0009
L0127  cbz      x21, L0102
L0128  mov      x0, x21
L0129  bl       ext_0013
L0130  mov      x21, xzr
L0131  b        L0133
L0132  mov      x20, x0
L0133  adrp     x8, ext_0001
L0134  ldr      x8, [x8, #0x808]
L0135  ldr      x1, [x8]
L0136  add      x0, sp, #0x20
L0137  bl       ext_0009
L0138  cbnz     x21, L0141
L0139  mov      x0, x20
L0140  bl       ext_0014
L0141  mov      x0, x21
L0142  bl       ext_0013
L0143  bl       ext_0015
