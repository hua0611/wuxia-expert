; 50725  C4Game.ActivityPreviewUI::OnClickGetAwardBtn
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0x649]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0xae8]
L0008  bl       ext_0002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x649]
L0011  ldrb     w8, [x19, #0x110]
L0012  cbz      w8, L0023
L0013  adrp     x8, ext_0001
L0014  ldr      x8, [x8, #0xae8]
L0015  ldr      x0, [x8]
L0016  bl       ext_0003
L0017  cbz      x0, L0026
L0018  ldr      w1, [x19, #0x10c]
L0019  ldp      x19, x30, [sp, #0x10]
L0020  mov      x2, xzr
L0021  ldr      x20, [sp], #0x20
L0022  b        WelfareNetMgr::ActivityPreviewGetAwardReq@M14693
L0023  ldp      x19, x30, [sp, #0x10]
L0024  ldr      x20, [sp], #0x20
L0025  ret
L0026  bl       ext_0004

; 50729  C4Game.ActivityPreviewUI::RefreshUI
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_0000
L0004  ldrb     w8, [x20, #0x64d]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0027
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0xe28]
L0009  bl       ext_0002
L0010  adrp     x0, ext_0003
L0011  ldr      x0, [x0, #0x838]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0004
L0014  ldr      x0, [x0, #0xb30]
L0015  bl       ext_0002
L0016  adrp     x0, ext_0005
L0017  ldr      x0, [x0, #0xc90]
L0018  bl       ext_0002
L0019  adrp     x0, ext_0006
L0020  ldr      x0, [x0, #0x478]
L0021  bl       ext_0002
L0022  adrp     x0, ext_0005
L0023  ldr      x0, [x0, #0xc70]
L0024  bl       ext_0002
L0025  mov      w8, #1
L0026  strb     w8, [x20, #0x64d]
L0027  ldr      w8, [x19, #0x108]
L0028  cbz      w8, L0154
L0029  adrp     x8, ext_0004
L0030  ldr      x8, [x8, #0xb30]
L0031  ldr      x0, [x8]
L0032  bl       ext_0007
L0033  cbz      x0, L0182
L0034  ldr      w1, [x19, #0x108]
L0035  mov      x2, xzr
L0036  bl       ActivityDataMgr::GetActivityPreviewCfgByType@M2719
L0037  cbz      x0, L0154
L0038  mov      x20, x0
L0039  ldr      w8, [x0, #0x10]
L0040  ldr      x0, [x19, #0xd0]
L0041  str      w8, [x19, #0x10c]
L0042  cbz      x0, L0182
L0043  ldr      x8, [x0]
L0044  ldr      x1, [x20, #0x30]
L0045  ldr      x9, [x8, #0x5e8]
L0046  ldr      x2, [x8, #0x5f0]
L0047  blr      x9
L0048  ldr      x0, [x20, #0x28]
L0049  cbz      x0, L0182
L0050  adrp     x8, ext_0006
L0051  adrp     x9, ext_0005
L0052  ldr      x8, [x8, #0x478]
L0053  ldr      x9, [x9, #0xc90]
L0054  ldr      x21, [x19, #0xd8]
L0055  mov      x3, xzr
L0056  ldr      x1, [x8]
L0057  ldr      x2, [x9]
L0058  bl       ext_0008
L0059  cbz      x21, L0182
L0060  ldr      x8, [x21]
L0061  mov      x1, x0
L0062  mov      x0, x21
L0063  ldr      x9, [x8, #0x5e8]
L0064  ldr      x2, [x8, #0x5f0]
L0065  blr      x9
L0066  ldr      x8, [x20, #0x38]
L0067  cbz      x8, L0115
L0068  adrp     x22, ext_0005
L0069  adrp     x21, ext_0003
L0070  ldr      x9, [x8, #0x18]
L0071  ldr      x22, [x22, #0xc70]
L0072  ldr      x21, [x21, #0x838]
L0073  cbz      x9, L0092
L0074  cbz      w9, L0183
L0075  ldr      x0, [x8, #0x20]
L0076  ldr      x1, [x22]
L0077  mov      x2, xzr
L0078  bl       ext_0009
L0079  tbz      w0, #0, L0092
L0080  ldr      x0, [x21]
L0081  bl       ext_0007
L0082  ldr      x8, [x20, #0x38]
L0083  cbz      x8, L0182
L0084  ldr      w9, [x8, #0x18]
L0085  cbz      w9, L0183
L0086  cbz      x0, L0182
L0087  ldr      x1, [x19, #0xc8]
L0088  ldr      x2, [x8, #0x20]
L0089  mov      w3, wzr
L0090  mov      x4, xzr
L0091  bl       UISpriteHelper::SetSprite@M222
L0092  ldr      x8, [x20, #0x38]
L0093  cbz      x8, L0115
L0094  ldr      w9, [x8, #0x18]
L0095  cmp      w9, #2
L0096  b.lt     L0115
L0097  ldr      x0, [x8, #0x28]
L0098  ldr      x1, [x22]
L0099  mov      x2, xzr
L0100  bl       ext_0009
L0101  tbz      w0, #0, L0115
L0102  ldr      x0, [x21]
L0103  bl       ext_0007
L0104  ldr      x8, [x20, #0x38]
L0105  cbz      x8, L0182
L0106  ldr      w9, [x8, #0x18]
L0107  cmp      w9, #1
L0108  b.ls     L0183
L0109  cbz      x0, L0182
L0110  ldr      x1, [x19, #0xc0]
L0111  ldr      x2, [x8, #0x28]
L0112  mov      w3, wzr
L0113  mov      x4, xzr
L0114  bl       UISpriteHelper::SetSprite@M222
L0115  ldr      x22, [x20, #0x40]
L0116  cbz      x22, L0140
L0117  ldr      w8, [x22, #0x10]
L0118  cmp      w8, #1
L0119  b.lt     L0140
L0120  adrp     x8, ext_0001
L0121  ldr      x8, [x8, #0xe28]
L0122  ldr      x21, [x19, #0x100]
L0123  ldr      x0, [x8]
L0124  ldr      w8, [x0, #0xe0]
L0125  cbnz     w8, L0127
L0126  bl       ext_0010
L0127  mov      w2, #1
L0128  mov      x0, x22
L0129  mov      w1, wzr
L0130  mov      x3, xzr
L0131  bl       ProtoUtil::GetAwardItemByIdx@M19375
L0132  cbz      x21, L0182
L0133  mov      x1, x0
L0134  mov      w2, #1
L0135  mov      w3, #1
L0136  mov      x0, x21
L0137  mov      w4, wzr
L0138  mov      x5, xzr
L0139  bl       RewardItem::InitItem@M31220
L0140  ldr      w8, [x19, #0x108]
L0141  sub      w8, w8, #1
L0142  cmp      w8, #4
L0143  b.hi     L0176
L0144  adrp     x9, ext_0011
L0145  add      x9, x9, #0xb88
L0146  adr      x10, L0150
L0147  ldrb     w11, [x9, x8]
L0148  add      x10, x10, x11, lsl #2
L0149  br       x10
L0150  ldr      x0, [x19, #0x120]
L0151  cbz      x0, L0182
L0152  mov      w1, #0x10b
L0153  b        L0173
L0154  ldp      x19, x30, [sp, #0x20]
L0155  ldp      x21, x20, [sp, #0x10]
L0156  ldr      x22, [sp], #0x30
L0157  ret
L0158  ldr      x0, [x19, #0x120]
L0159  cbz      x0, L0182
L0160  mov      w1, #0x203
L0161  b        L0173
L0162  ldr      x0, [x19, #0x120]
L0163  cbz      x0, L0182
L0164  mov      w1, #0xae
L0165  b        L0173
L0166  ldr      x0, [x19, #0x120]
L0167  cbz      x0, L0182
L0168  mov      w1, #0xe7
L0169  b        L0173
L0170  ldr      x0, [x19, #0x120]
L0171  cbz      x0, L0182
L0172  mov      w1, #0xc7
L0173  mov      w2, #3
L0174  mov      x3, xzr
L0175  bl       RedNoteIcon::Bind@M31152
L0176  mov      x0, x19
L0177  mov      x1, x20
L0178  ldp      x19, x30, [sp, #0x20]
L0179  ldp      x21, x20, [sp, #0x10]
L0180  ldr      x22, [sp], #0x30
L0181  b        ActivityPreviewUI::ReSetUI@M50732
L0182  bl       ext_0012
L0183  bl       ext_0013

; 50730  C4Game.ActivityPreviewUI::RefreshAwardState
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0x64e]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0xb30]
L0008  bl       ext_0002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x64e]
L0011  ldr      w8, [x19, #0x108]
L0012  cbz      w8, L0065
L0013  ldr      x8, [x19, #0x100]
L0014  cbz      x8, L0065
L0015  adrp     x8, ext_0001
L0016  ldr      x8, [x8, #0xb30]
L0017  ldr      x0, [x8]
L0018  bl       ext_0003
L0019  cbz      x0, L0068
L0020  ldr      w1, [x19, #0x10c]
L0021  mov      x2, xzr
L0022  bl       ActivityDataMgr::isHaveGetPreviewAward@M2721
L0023  ldr      x8, [x19, #0x100]
L0024  mvn      w9, w0
L0025  and      w9, w9, #1
L0026  strb     w9, [x19, #0x110]
L0027  cbz      x8, L0068
L0028  and      w1, w0, #1
L0029  mov      w2, #1
L0030  mov      x0, x8
L0031  mov      x3, xzr
L0032  bl       RewardItem::SetGot@M31259
L0033  ldr      x0, [x19, #0xf0]
L0034  cbz      x0, L0068
L0035  mov      x1, xzr
L0036  bl       ext_0004
L0037  cbz      x0, L0068
L0038  ldrb     w1, [x19, #0x110]
L0039  mov      x2, xzr
L0040  bl       ext_0005
L0041  ldr      x0, [x19, #0xe8]
L0042  cbz      x0, L0068
L0043  mov      x1, xzr
L0044  bl       ext_0004
L0045  cbz      x0, L0068
L0046  ldrb     w1, [x19, #0x110]
L0047  mov      x2, xzr
L0048  bl       ext_0005
L0049  ldrb     w8, [x19, #0x110]
L0050  cbz      w8, L0065
L0051  ldr      x0, [x19, #0x118]
L0052  mov      x1, xzr
L0053  mov      x2, xzr
L0054  bl       UIEffectGo::op_Equality@M22623
L0055  tbz      w0, #0, L0065
L0056  ldr      x2, [x19, #0xe8]
L0057  mov      w1, #0x106
L0058  mov      x0, x19
L0059  mov      x3, xzr
L0060  mov      w4, wzr
L0061  mov      x5, xzr
L0062  mov      x6, xzr
L0063  bl       UIWindowBase::CreateUIEffect@M22547
L0064  str      x0, [x19, #0x118]
L0065  ldp      x19, x30, [sp, #0x10]
L0066  ldr      x20, [sp], #0x20
L0067  ret
L0068  bl       ext_0006

; 50732  C4Game.ActivityPreviewUI::ReSetUI
L0000  stp      d9, d8, [sp, #-0x40]!
L0001  str      x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_0000
L0005  ldrb     w8, [x21, #0x64f]
L0006  mov      x20, x1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0x940]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0003
L0013  ldr      x0, [x0, #0x528]
L0014  bl       ext_0002
L0015  mov      w8, #1
L0016  strb     w8, [x21, #0x64f]
L0017  cbz      x20, L0080
L0018  adrp     x8, ext_0001
L0019  ldr      x8, [x8, #0x940]
L0020  ldr      x0, [x8]
L0021  bl       ext_0004
L0022  cbz      x0, L0085
L0023  ldrb     w1, [x20, #0x51]
L0024  mov      x2, xzr
L0025  bl       ActivityExtraCfgMgr::GetPreviewUIConfigByID@M4626
L0026  cbz      x0, L0068
L0027  mov      x21, x0
L0028  ldr      x0, [x19, #0xd0]
L0029  cbz      x0, L0085
L0030  mov      x1, xzr
L0031  bl       ext_0005
L0032  cbz      x0, L0085
L0033  ldp      s0, s1, [x21, #0x14]
L0034  mov      x1, xzr
L0035  bl       ext_0006
L0036  ldr      x0, [x19, #0xd8]
L0037  cbz      x0, L0085
L0038  mov      x1, xzr
L0039  bl       ext_0005
L0040  cbz      x0, L0085
L0041  ldp      s0, s1, [x21, #0x24]
L0042  mov      x1, xzr
L0043  bl       ext_0006
L0044  ldr      x0, [x19, #0xe8]
L0045  cbz      x0, L0085
L0046  ldp      s9, s8, [x21, #0x1c]
L0047  ldr      x22, [x19, #0xe0]
L0048  mov      x1, xzr
L0049  mov      v0.16b, v9.16b
L0050  mov      v1.16b, v8.16b
L0051  bl       ext_0006
L0052  cbz      x22, L0085
L0053  mov      x0, x22
L0054  mov      v0.16b, v9.16b
L0055  mov      v1.16b, v8.16b
L0056  mov      x1, xzr
L0057  bl       ext_0006
L0058  ldr      x0, [x19, #0xf0]
L0059  cbz      x0, L0085
L0060  adrp     x8, ext_0003
L0061  ldr      x8, [x8, #0x528]
L0062  ldr      x1, [x8]
L0063  bl       ext_0007
L0064  cbz      x0, L0085
L0065  ldp      s0, s1, [x21, #0x2c]
L0066  mov      x1, xzr
L0067  bl       ext_0006
L0068  ldr      w8, [x20, #0x10]
L0069  cmp      w8, #1
L0070  b.ne     L0080
L0071  ldr      x0, [x19, #0xd8]
L0072  cbz      x0, L0085
L0073  ldp      x19, x30, [sp, #0x30]
L0074  ldp      x21, x20, [sp, #0x20]
L0075  ldr      x22, [sp, #0x10]
L0076  mov      w1, #0x1a
L0077  mov      x2, xzr
L0078  ldp      d9, d8, [sp], #0x40
L0079  b        ext_0008
L0080  ldp      x19, x30, [sp, #0x30]
L0081  ldp      x21, x20, [sp, #0x20]
L0082  ldr      x22, [sp, #0x10]
L0083  ldp      d9, d8, [sp], #0x40
L0084  ret
L0085  bl       ext_0009
