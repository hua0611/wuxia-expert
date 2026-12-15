; 9812  C4Game.PVPConfigMgr::GetPVPParam
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_0000
L0004  ldrb     w8, [x22, #0xdad]
L0005  mov      w21, w2
L0006  mov      w19, w1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0x1f8]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0003
L0013  ldr      x0, [x0, #0xa8]
L0014  bl       ext_0002
L0015  mov      w8, #1
L0016  strb     w8, [x22, #0xdad]
L0017  adrp     x22, ext_0001
L0018  ldr      x22, [x22, #0x1f8]
L0019  cmp      w21, #3
L0020  str      xzr, [sp, #8]
L0021  b.eq     L0031
L0022  cmp      w21, #2
L0023  b.ne     L0040
L0024  ldr      x0, [x22]
L0025  ldr      w8, [x0, #0xe0]
L0026  cbnz     w8, L0029
L0027  bl       ext_0004
L0028  ldr      x0, [x22]
L0029  ldr      x8, [x0, #0xb8]
L0030  b        L0038
L0031  ldr      x0, [x22]
L0032  ldr      w8, [x0, #0xe0]
L0033  cbnz     w8, L0036
L0034  bl       ext_0004
L0035  ldr      x0, [x22]
L0036  ldr      x8, [x0, #0xb8]
L0037  add      x8, x8, #4
L0038  ldr      w8, [x8]
L0039  add      w19, w8, w19
L0040  ldr      x0, [x20, #0x20]
L0041  cbz      x0, L0058
L0042  adrp     x8, ext_0003
L0043  ldr      x8, [x8, #0xa8]
L0044  add      x2, sp, #8
L0045  mov      w1, w19
L0046  mov      w3, wzr
L0047  ldr      x4, [x8]
L0048  bl       ext_0005
L0049  fmov     s0, wzr
L0050  tbz      w0, #0, L0054
L0051  ldr      x8, [sp, #8]
L0052  cbz      x8, L0058
L0053  ldr      s0, [x8, #0x14]
L0054  ldp      x19, x30, [sp, #0x20]
L0055  ldp      x21, x20, [sp, #0x10]
L0056  ldr      x22, [sp], #0x30
L0057  ret
L0058  bl       ext_0006

; 9814  C4Game.PVPConfigMgr::GetGongFaSlotUnlockCnt
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_0000
L0004  adrp     x21, ext_0001
L0005  ldrb     w8, [x20, #0xdaf]
L0006  ldr      x21, [x21, #0xd8]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0029
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0xd8]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0003
L0013  ldr      x0, [x0, #0xb0]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0003
L0016  ldr      x0, [x0, #0xb8]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0003
L0019  ldr      x0, [x0, #0xc0]
L0020  bl       ext_0002
L0021  adrp     x0, ext_0003
L0022  ldr      x0, [x0, #0xc8]
L0023  bl       ext_0002
L0024  adrp     x0, ext_0003
L0025  ldr      x0, [x0, #0xd0]
L0026  bl       ext_0002
L0027  mov      w8, #1
L0028  strb     w8, [x20, #0xdaf]
L0029  ldr      x0, [x21]
L0030  bl       ext_0004
L0031  cbz      x0, L0091
L0032  ldr      x22, [x0, #0x48]
L0033  cbz      x22, L0085
L0034  ldr      x0, [x19, #0x10]
L0035  cbz      x0, L0091
L0036  adrp     x8, ext_0003
L0037  ldr      x8, [x8, #0xd0]
L0038  ldr      x1, [x8]
L0039  bl       ext_0005
L0040  cbz      x0, L0091
L0041  adrp     x8, ext_0003
L0042  ldr      x8, [x8, #0xb0]
L0043  adrp     x19, ext_0003
L0044  ldr      x1, [x8]
L0045  ldr      x19, [x19, #0xb8]
L0046  bl       ext_0006
L0047  ldr      x1, [x19]
L0048  bl       ext_0007
L0049  cbz      x0, L0091
L0050  ldr      w8, [x0, #0x18]
L0051  mov      x19, x0
L0052  cmp      w8, #1
L0053  b.lt     L0085
L0054  adrp     x23, ext_0003
L0055  ldr      x23, [x23, #0xc8]
L0056  mov      w21, wzr
L0057  mov      w20, wzr
L0058  ldr      x2, [x23]
L0059  mov      x0, x19
L0060  mov      w1, w21
L0061  bl       ext_0008
L0062  cbz      x0, L0080
L0063  ldr      x2, [x23]
L0064  mov      x0, x19
L0065  mov      w1, w21
L0066  bl       ext_0008
L0067  cbz      x0, L0091
L0068  ldrb     w8, [x0, #0x10]
L0069  cmp      w8, #2
L0070  b.ne     L0080
L0071  ldr      x2, [x23]
L0072  mov      x0, x19
L0073  mov      w1, w21
L0074  bl       ext_0008
L0075  cbz      x0, L0091
L0076  ldrsw    x8, [x0, #0x14]
L0077  ldr      w9, [x22, #0x30]
L0078  cmp      x8, x9
L0079  cinc     w20, w20, le
L0080  ldr      w8, [x19, #0x18]
L0081  add      w21, w21, #1
L0082  cmp      w21, w8
L0083  b.lt     L0058
L0084  b        L0086
L0085  mov      w20, wzr
L0086  mov      w0, w20
L0087  ldp      x19, x30, [sp, #0x20]
L0088  ldp      x21, x20, [sp, #0x10]
L0089  ldp      x23, x22, [sp], #0x30
L0090  ret
L0091  bl       ext_0009

; 9818  C4Game.PVPConfigMgr::GetHeroSlotUnlockCnt
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_0000
L0004  adrp     x21, ext_0001
L0005  ldrb     w8, [x20, #0xdb3]
L0006  ldr      x21, [x21, #0xd8]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0029
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0xd8]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0003
L0013  ldr      x0, [x0, #0xb0]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0003
L0016  ldr      x0, [x0, #0xb8]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0003
L0019  ldr      x0, [x0, #0xc0]
L0020  bl       ext_0002
L0021  adrp     x0, ext_0003
L0022  ldr      x0, [x0, #0xc8]
L0023  bl       ext_0002
L0024  adrp     x0, ext_0003
L0025  ldr      x0, [x0, #0xd0]
L0026  bl       ext_0002
L0027  mov      w8, #1
L0028  strb     w8, [x20, #0xdb3]
L0029  ldr      x0, [x21]
L0030  bl       ext_0004
L0031  cbz      x0, L0097
L0032  ldr      x8, [x19, #0x10]
L0033  cbz      x8, L0097
L0034  adrp     x20, ext_0003
L0035  ldr      x20, [x20, #0xd0]
L0036  ldr      x22, [x0, #0x48]
L0037  mov      x0, x8
L0038  ldr      x1, [x20]
L0039  bl       ext_0005
L0040  cbz      x0, L0091
L0041  ldr      x0, [x19, #0x10]
L0042  cbz      x0, L0097
L0043  ldr      x1, [x20]
L0044  bl       ext_0005
L0045  cbz      x0, L0097
L0046  adrp     x8, ext_0003
L0047  ldr      x8, [x8, #0xb0]
L0048  adrp     x19, ext_0003
L0049  ldr      x1, [x8]
L0050  ldr      x19, [x19, #0xb8]
L0051  bl       ext_0006
L0052  ldr      x1, [x19]
L0053  bl       ext_0007
L0054  cbz      x22, L0091
L0055  mov      x19, x0
L0056  cbz      x0, L0097
L0057  ldr      w8, [x19, #0x18]
L0058  cmp      w8, #1
L0059  b.lt     L0091
L0060  adrp     x23, ext_0003
L0061  ldr      x23, [x23, #0xc8]
L0062  mov      w21, wzr
L0063  mov      w20, wzr
L0064  ldr      x2, [x23]
L0065  mov      x0, x19
L0066  mov      w1, w21
L0067  bl       ext_0008
L0068  cbz      x0, L0086
L0069  ldr      x2, [x23]
L0070  mov      x0, x19
L0071  mov      w1, w21
L0072  bl       ext_0008
L0073  cbz      x0, L0097
L0074  ldrb     w8, [x0, #0x10]
L0075  cmp      w8, #1
L0076  b.ne     L0086
L0077  ldr      x2, [x23]
L0078  mov      x0, x19
L0079  mov      w1, w21
L0080  bl       ext_0008
L0081  cbz      x0, L0097
L0082  ldrsw    x8, [x0, #0x14]
L0083  ldr      w9, [x22, #0x30]
L0084  cmp      x8, x9
L0085  cinc     w20, w20, le
L0086  ldr      w8, [x19, #0x18]
L0087  add      w21, w21, #1
L0088  cmp      w21, w8
L0089  b.lt     L0064
L0090  b        L0092
L0091  mov      w20, wzr
L0092  mov      w0, w20
L0093  ldp      x19, x30, [sp, #0x20]
L0094  ldp      x21, x20, [sp, #0x10]
L0095  ldp      x23, x22, [sp], #0x30
L0096  ret
L0097  bl       ext_0009

; 9820  C4Game.PVPConfigMgr::GetPvpScoreConfig
L0000  sub      sp, sp, #0x50
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x25, ext_0000
L0006  ldrb     w8, [x25, #0xdb5]
L0007  mov      w21, w5
L0008  mov      x19, x4
L0009  mov      x20, x3
L0010  mov      w22, w2
L0011  mov      w23, w1
L0012  mov      x24, x0
L0013  tbnz     w8, #0, L0034
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0x110]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0003
L0018  ldr      x0, [x0, #0xa50]
L0019  bl       ext_0002
L0020  adrp     x0, ext_0001
L0021  ldr      x0, [x0, #0x118]
L0022  bl       ext_0002
L0023  adrp     x0, ext_0001
L0024  ldr      x0, [x0, #0x120]
L0025  bl       ext_0002
L0026  adrp     x0, ext_0004
L0027  ldr      x0, [x0, #0x260]
L0028  bl       ext_0002
L0029  adrp     x0, ext_0001
L0030  ldr      x0, [x0, #0x128]
L0031  bl       ext_0002
L0032  mov      w8, #1
L0033  strb     w8, [x25, #0xdb5]
L0034  str      xzr, [sp, #8]
L0035  ldr      x0, [x24, #0x28]
L0036  cbz      x0, L0147
L0037  adrp     x8, ext_0001
L0038  ldr      x8, [x8, #0x128]
L0039  adrp     x24, ext_0004
L0040  ldr      x1, [x8]
L0041  ldr      x24, [x24, #0x260]
L0042  bl       ext_0005
L0043  ldr      x8, [x24]
L0044  mov      x24, x0
L0045  ldr      w9, [x8, #0xe0]
L0046  cbnz     w9, L0049
L0047  mov      x0, x8
L0048  bl       ext_0006
L0049  mov      w0, w21
L0050  mov      w1, w23
L0051  mov      x2, xzr
L0052  bl       ResBinUtil::Make64Key@M2551
L0053  cbz      x24, L0147
L0054  adrp     x8, ext_0001
L0055  ldr      x8, [x8, #0x110]
L0056  mov      x1, x0
L0057  add      x2, sp, #8
L0058  mov      x0, x24
L0059  ldr      x3, [x8]
L0060  bl       ext_0007
L0061  tbz      w0, #0, L0134
L0062  ldr      x0, [sp, #8]
L0063  cbz      x0, L0147
L0064  adrp     x23, ext_0001
L0065  adrp     x24, ext_0003
L0066  ldr      x23, [x23, #0x120]
L0067  ldr      x24, [x24, #0xa50]
L0068  add      w8, w22, #1
L0069  mov      w21, wzr
L0070  mov      w25, w8
L0071  ldr      w8, [x0, #0x18]
L0072  cmp      w21, w8
L0073  b.ge     L0134
L0074  ldr      x2, [x23]
L0075  mov      w1, w21
L0076  bl       ext_0008
L0077  cbz      x0, L0147
L0078  ldrsw    x8, [x0, #0x14]
L0079  cmp      x8, x25
L0080  b.gt     L0130
L0081  ldr      x0, [sp, #8]
L0082  cbz      x0, L0147
L0083  ldr      x2, [x23]
L0084  mov      w1, w21
L0085  bl       ext_0008
L0086  cbz      x0, L0147
L0087  ldrsw    x8, [x0, #0x18]
L0088  cmp      x8, x25
L0089  b.lt     L0130
L0090  ldr      x0, [sp, #8]
L0091  cbz      x0, L0147
L0092  ldr      x2, [x23]
L0093  mov      w1, w21
L0094  bl       ext_0008
L0095  cbz      x0, L0147
L0096  ldr      x8, [x24]
L0097  ldrsw    x22, [x0, #0x1c]
L0098  ldr      w9, [x8, #0xe0]
L0099  cbnz     w9, L0102
L0100  mov      x0, x8
L0101  bl       ext_0006
L0102  mov      x0, x22
L0103  mov      x1, xzr
L0104  bl       Int128::op_Implicit@M100568
L0105  mov      x2, x20
L0106  mov      x3, x19
L0107  mov      x4, xzr
L0108  bl       Int128::op_LessThanOrEqual@M100563
L0109  tbz      w0, #0, L0130
L0110  ldr      x0, [sp, #8]
L0111  cbz      x0, L0147
L0112  ldr      x2, [x23]
L0113  mov      w1, w21
L0114  bl       ext_0008
L0115  cbz      x0, L0147
L0116  ldr      x8, [x24]
L0117  ldrsw    x22, [x0, #0x20]
L0118  ldr      w9, [x8, #0xe0]
L0119  cbnz     w9, L0122
L0120  mov      x0, x8
L0121  bl       ext_0006
L0122  mov      x0, x22
L0123  mov      x1, xzr
L0124  bl       Int128::op_Implicit@M100568
L0125  mov      x2, x20
L0126  mov      x3, x19
L0127  mov      x4, xzr
L0128  bl       Int128::op_GreaterThanOrEqual@M100562
L0129  tbnz     w0, #0, L0141
L0130  ldr      x0, [sp, #8]
L0131  add      w21, w21, #1
L0132  cbnz     x0, L0071
L0133  b        L0147
L0134  mov      x0, xzr
L0135  ldp      x19, x30, [sp, #0x40]
L0136  ldp      x21, x20, [sp, #0x30]
L0137  ldp      x23, x22, [sp, #0x20]
L0138  ldp      x25, x24, [sp, #0x10]
L0139  add      sp, sp, #0x50
L0140  ret
L0141  ldr      x0, [sp, #8]
L0142  cbz      x0, L0147
L0143  ldr      x2, [x23]
L0144  mov      w1, w21
L0145  bl       ext_0008
L0146  b        L0135
L0147  bl       ext_0009
