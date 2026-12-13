; 101560  BattlePlayerAttrData::get_ExtraFeatherDropNum()
L0000  ldr      w0, [x0, #0x10]
L0001  ret

; 101561  BattlePlayerAttrData::get_ExtraHp()
L0000  ldr      w0, [x0, #0x14]
L0001  ret

; 101562  BattlePlayerAttrData::get_ExtraAtk()
L0000  ldr      w0, [x0, #0x18]
L0001  ret

; 101563  BattlePlayerAttrData::Init(param, ownPlayer)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0x985]
L0006  mov      x20, x2
L0007  mov      x21, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00191
L0014  ldr      x0, [x0, #0xdd0]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x22, #0x985]
L0018  str      xzr, [sp, #8]
L0019  cbz      x21, L0066
L0020  ldr      w8, [x21, #0xc0]
L0021  cmp      w8, #1
L0022  b.lt     L0061
L0023  adrp     x24, ext_00191
L0024  adrp     x23, ext_00001
L0025  ldr      x24, [x24, #0xdd0]
L0026  ldr      x23, [x23, #0x698]
L0027  mov      w22, wzr
L0028  ldr      x0, [x21, #0xc8]
L0029  cbz      x0, L0066
L0030  ldr      x2, [x24]
L0031  mov      w1, w22
L0032  bl       ext_00039
L0033  mov      x1, x0
L0034  mov      x0, x19
L0035  bl       BattlePlayerAttrData::SetAttr
L0036  ldr      w8, [x21, #0xc0]
L0037  add      w22, w22, #1
L0038  cmp      w22, w8
L0039  b.lt     L0028
L0040  ldr      x1, [x21, #0xb8]
L0041  mov      x0, x19
L0042  bl       BattlePlayerAttrData::AddTalentAttr
L0043  cbz      x20, L0066
L0044  ldr      x0, [x20, #0x28]
L0045  cbz      x0, L0061
L0046  ldr      w20, [x19, #0x10]
L0047  mov      w1, #0x37
L0048  mov      x2, xzr
L0049  bl       BattleHeroMgr::GetSpecialAttrValue
L0050  ldr      x8, [x23]
L0051  str      x0, [sp, #8]
L0052  ldr      w9, [x8, #0xe0]
L0053  cbnz     w9, L0056
L0054  mov      x0, x8
L0055  bl       ext_00016
L0056  add      x0, sp, #8
L0057  mov      x1, xzr
L0058  bl       FP::AsInt
L0059  add      w8, w0, w20
L0060  str      w8, [x19, #0x10]
L0061  ldp      x19, x30, [sp, #0x30]
L0062  ldp      x21, x20, [sp, #0x20]
L0063  ldp      x23, x22, [sp, #0x10]
L0064  ldr      x24, [sp], #0x40
L0065  ret
L0066  bl       ext_00011

; 101564  BattlePlayerAttrData::SetAttr(data)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x986]
L0004  mov      x20, x1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x986]
L0012  cbz      x20, L0054
L0013  ldrh     w9, [x20, #0x10]
L0014  adrp     x8, ext_00001
L0015  ldr      x8, [x8, #0x698]
L0016  cmp      w9, #1
L0017  b.eq     L0042
L0018  cmp      w9, #2
L0019  b.eq     L0032
L0020  cmp      w9, #0x37
L0021  b.ne     L0051
L0022  ldr      x0, [x8]
L0023  add      x20, x20, #0x18
L0024  ldr      w8, [x0, #0xe0]
L0025  cbnz     w8, L0027
L0026  bl       ext_00016
L0027  mov      x0, x20
L0028  mov      x1, xzr
L0029  bl       FP::AsInt
L0030  str      w0, [x19, #0x10]
L0031  b        L0051
L0032  ldr      x0, [x8]
L0033  add      x20, x20, #0x18
L0034  ldr      w8, [x0, #0xe0]
L0035  cbnz     w8, L0037
L0036  bl       ext_00016
L0037  mov      x0, x20
L0038  mov      x1, xzr
L0039  bl       FP::AsInt
L0040  str      w0, [x19, #0x14]
L0041  b        L0051
L0042  ldr      x0, [x8]
L0043  add      x20, x20, #0x18
L0044  ldr      w8, [x0, #0xe0]
L0045  cbnz     w8, L0047
L0046  bl       ext_00016
L0047  mov      x0, x20
L0048  mov      x1, xzr
L0049  bl       FP::AsInt
L0050  str      w0, [x19, #0x18]
L0051  ldp      x19, x30, [sp, #0x10]
L0052  ldp      x21, x20, [sp], #0x20
L0053  ret
L0054  bl       ext_00011

; 101565  BattlePlayerAttrData::AddTalentAttr(talentData)
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x22, ext_00000
L0007  adrp     x21, ext_00191
L0008  ldrb     w8, [x22, #0x987]
L0009  ldr      x21, [x21, #0xe70]
L0010  mov      x20, x1
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0033
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0xe70]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00202
L0020  ldr      x0, [x0, #0x3d8]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00137
L0023  ldr      x0, [x0, #0xe50]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00202
L0026  ldr      x0, [x0, #0x3e0]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00137
L0029  ldr      x0, [x0, #0xe58]
L0030  bl       ext_00002
L0031  mov      w8, #1
L0032  strb     w8, [x22, #0x987]
L0033  ldr      x0, [x21]
L0034  bl       ext_00030
L0035  cbz      x20, L0166
L0036  cbz      x0, L0166
L0037  ldr      w1, [x20, #0x10]
L0038  mov      x2, xzr
L0039  bl       HeroConfigMgr::GetNormalTalentConfigListByIndex
L0040  ldr      x8, [x21]
L0041  mov      x21, x0
L0042  mov      x0, x8
L0043  bl       ext_00030
L0044  cbz      x0, L0166
L0045  mov      x1, x20
L0046  mov      x2, xzr
L0047  bl       HeroConfigMgr::GetSpecialTalentConfigs
L0048  cbz      x21, L0166
L0049  ldr      w8, [x21, #0x18]
L0050  adrp     x24, ext_00001
L0051  ldr      x24, [x24, #0x698]
L0052  mov      x20, x0
L0053  cmp      w8, #1
L0054  b.lt     L0096
L0055  adrp     x25, ext_00137
L0056  ldr      x25, [x25, #0xe58]
L0057  mov      w22, wzr
L0058  ldr      x2, [x25]
L0059  mov      x0, x21
L0060  mov      w1, w22
L0061  bl       ext_00039
L0062  cbz      x0, L0166
L0063  ldr      x26, [x0, #0x18]
L0064  cbz      x26, L0166
L0065  ldr      w8, [x26, #0x18]
L0066  cmp      w8, #1
L0067  b.lt     L0092
L0068  mov      w27, wzr
L0069  cmp      w27, w8
L0070  b.hs     L0167
L0071  add      x8, x26, w27, sxtw #3
L0072  ldr      x8, [x8, #0x20]
L0073  cbz      x8, L0166
L0074  ldrh     w9, [x8, #0x10]
L0075  cmp      w9, #0x37
L0076  b.ne     L0088
L0077  ldr      x0, [x24]
L0078  ldr      w28, [x19, #0x10]
L0079  add      x23, x8, #0x18
L0080  ldr      w9, [x0, #0xe0]
L0081  cbnz     w9, L0083
L0082  bl       ext_00016
L0083  mov      x0, x23
L0084  mov      x1, xzr
L0085  bl       FP::AsInt
L0086  add      w8, w0, w28
L0087  str      w8, [x19, #0x10]
L0088  ldr      w8, [x26, #0x18]
L0089  add      w27, w27, #1
L0090  cmp      w27, w8
L0091  b.lt     L0069
L0092  ldr      w8, [x21, #0x18]
L0093  add      w22, w22, #1
L0094  cmp      w22, w8
L0095  b.lt     L0058
L0096  cbz      x20, L0159
L0097  ldr      w8, [x20, #0x18]
L0098  cmp      w8, #1
L0099  b.lt     L0159
L0100  adrp     x23, ext_00202
L0101  ldr      x23, [x23, #0x3e0]
L0102  mov      w21, wzr
L0103  ldr      x2, [x23]
L0104  mov      x0, x20
L0105  mov      w1, w21
L0106  bl       ext_00039
L0107  cbz      x0, L0166
L0108  ldr      x8, [x0, #0x18]
L0109  cbz      x8, L0155
L0110  ldr      x2, [x23]
L0111  mov      x0, x20
L0112  mov      w1, w21
L0113  bl       ext_00039
L0114  cbz      x0, L0166
L0115  mov      x25, xzr
L0116  ldr      x8, [x0, #0x18]
L0117  cbz      x8, L0166
L0118  ldr      w8, [x8, #0x18]
L0119  cmp      w25, w8
L0120  b.ge     L0155
L0121  ldr      x2, [x23]
L0122  mov      x0, x20
L0123  mov      w1, w21
L0124  bl       ext_00039
L0125  cbz      x0, L0166
L0126  ldr      x8, [x0, #0x18]
L0127  cbz      x8, L0166
L0128  ldr      w9, [x8, #0x18]
L0129  cmp      w25, w9
L0130  b.hs     L0167
L0131  add      x8, x8, x25, lsl #3
L0132  ldr      x8, [x8, #0x20]
L0133  cbz      x8, L0166
L0134  ldrh     w9, [x8, #0x10]
L0135  cmp      w9, #0x37
L0136  b.ne     L0148
L0137  ldr      x0, [x24]
L0138  ldr      w26, [x19, #0x10]
L0139  add      x22, x8, #0x18
L0140  ldr      w9, [x0, #0xe0]
L0141  cbnz     w9, L0143
L0142  bl       ext_00016
L0143  mov      x0, x22
L0144  mov      x1, xzr
L0145  bl       FP::AsInt
L0146  add      w8, w0, w26
L0147  str      w8, [x19, #0x10]
L0148  ldr      x2, [x23]
L0149  mov      x0, x20
L0150  mov      w1, w21
L0151  bl       ext_00039
L0152  add      x25, x25, #1
L0153  cbnz     x0, L0116
L0154  b        L0166
L0155  ldr      w8, [x20, #0x18]
L0156  add      w21, w21, #1
L0157  cmp      w21, w8
L0158  b.lt     L0103
L0159  ldp      x19, x30, [sp, #0x50]
L0160  ldp      x21, x20, [sp, #0x40]
L0161  ldp      x23, x22, [sp, #0x30]
L0162  ldp      x25, x24, [sp, #0x20]
L0163  ldp      x27, x26, [sp, #0x10]
L0164  ldr      x28, [sp], #0x60
L0165  ret
L0166  bl       ext_00011
L0167  bl       ext_00012

; 101566  BattlePlayerAttrData::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
