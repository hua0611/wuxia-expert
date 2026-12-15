; 34393  C4Game.FaBaoDrawCardPage::OnClickChangeDrawCountBtn
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0xfca]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0x650]
L0008  bl       ext_0002
L0009  adrp     x0, ext_0003
L0010  ldr      x0, [x0, #0x3c0]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0004
L0013  ldr      x0, [x0, #0x978]
L0014  bl       ext_0002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xfca]
L0017  ldr      x8, [x19, #0x308]
L0018  cbz      x8, L0048
L0019  adrp     x8, ext_0004
L0020  ldr      x8, [x8, #0x978]
L0021  ldr      x0, [x8]
L0022  bl       ext_0005
L0023  cbz      x0, L0074
L0024  adrp     x8, ext_0001
L0025  ldr      x8, [x8, #0x650]
L0026  ldr      x1, [x8]
L0027  bl       ext_0006
L0028  cbz      x0, L0048
L0029  ldr      x8, [x19, #0x308]
L0030  cbz      x8, L0074
L0031  ldr      w1, [x8, #0x10]
L0032  mov      x2, xzr
L0033  mov      x20, x0
L0034  bl       DrawCardSaveData::GetHundredRecordState@M4106
L0035  ldr      x8, [x19, #0x308]
L0036  cbz      x8, L0074
L0037  ldr      w1, [x8, #0x10]
L0038  mvn      w8, w0
L0039  and      w21, w8, #1
L0040  mov      x0, x20
L0041  mov      w2, w21
L0042  mov      x3, xzr
L0043  bl       DrawCardSaveData::SetHundredRecord@M4105
L0044  mov      x0, x20
L0045  mov      x1, xzr
L0046  strb     w21, [x19, #0x310]
L0047  bl       BaseClientData::Save@M4070
L0048  adrp     x20, ext_0003
L0049  ldr      x20, [x20, #0x3c0]
L0050  mov      x0, x19
L0051  bl       FaBaoDrawCardPage::RereshHundredState@M34428
L0052  ldr      x0, [x20]
L0053  bl       ext_0007
L0054  cbz      x0, L0074
L0055  mov      x1, xzr
L0056  bl       FaBaoNewDataMgr::UpdateXunJingLouRed@M6787
L0057  ldr      x0, [x20]
L0058  bl       ext_0007
L0059  cbz      x0, L0074
L0060  mov      x1, xzr
L0061  bl       FaBaoNewDataMgr::UpdateFaBaoUpPoolActRedNode@M6790
L0062  ldr      x0, [x20]
L0063  bl       ext_0007
L0064  cbz      x0, L0074
L0065  mov      x1, xzr
L0066  bl       FaBaoNewDataMgr::UpdateXunJingLouSuperRed@M6788
L0067  ldr      x0, [x20]
L0068  bl       ext_0007
L0069  cbz      x0, L0074
L0070  ldp      x19, x30, [sp, #0x10]
L0071  mov      x1, xzr
L0072  ldp      x21, x20, [sp], #0x20
L0073  b        FaBaoNewDataMgr::UpdateXunJingLouJueRed@M6789
L0074  bl       ext_0008

; 34404  C4Game.FaBaoDrawCardPage::OnClickTenDrawBtn
L0000  ldr      x8, [x0, #0x308]
L0001  cbz      x8, L0010
L0002  ldr      w8, [x8, #0x10]
L0003  cbz      w8, L0010
L0004  ldrb     w3, [x0, #0x310]
L0005  mov      w1, #1
L0006  mov      w0, w8
L0007  mov      x2, xzr
L0008  mov      x4, xzr
L0009  b        DrawCardHelper::DrawCardReq@M46438
L0010  ret

; 34405  C4Game.FaBaoDrawCardPage::OnClickSingleDrawBtn
L0000  ldr      x8, [x0, #0x308]
L0001  cbz      x8, L0009
L0002  ldr      w0, [x8, #0x10]
L0003  cbz      w0, L0009
L0004  mov      w1, wzr
L0005  mov      x2, xzr
L0006  mov      w3, wzr
L0007  mov      x4, xzr
L0008  b        DrawCardHelper::DrawCardReq@M46438
L0009  ret

; 34423  C4Game.FaBaoDrawCardPage::SetMustGetTips
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_0000
L0005  ldrb     w8, [x20, #0xfe0]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0031
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x920]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0003
L0012  ldr      x0, [x0, #0x8c8]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0004
L0015  ldr      x0, [x0, #0xbf0]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0005
L0018  ldr      x0, [x0, #0xc80]
L0019  bl       ext_0002
L0020  adrp     x0, ext_0001
L0021  ldr      x0, [x0, #0x4a8]
L0022  bl       ext_0002
L0023  adrp     x0, ext_0003
L0024  ldr      x0, [x0, #0x838]
L0025  bl       ext_0002
L0026  adrp     x0, ext_0004
L0027  ldr      x0, [x0, #0xf98]
L0028  bl       ext_0002
L0029  mov      w8, #1
L0030  strb     w8, [x20, #0xfe0]
L0031  ldrb     w8, [x19, #0x28]
L0032  cbnz     w8, L0181
L0033  ldr      x8, [x19, #0x308]
L0034  cbz      x8, L0181
L0035  adrp     x8, ext_0003
L0036  ldr      x8, [x8, #0x8c8]
L0037  ldr      x0, [x8]
L0038  bl       ext_0006
L0039  ldr      x8, [x19, #0x308]
L0040  cbz      x8, L0186
L0041  cbz      x0, L0186
L0042  ldr      w1, [x8, #0x10]
L0043  mov      x2, xzr
L0044  bl       DrawCardDataMgr::GetBootyPoolData@M5648
L0045  ldr      x8, [x19, #0x308]
L0046  cbz      x8, L0186
L0047  adrp     x9, ext_0001
L0048  ldr      x9, [x9, #0x920]
L0049  mov      x21, x0
L0050  ldr      x20, [x8, #0x68]
L0051  mov      w1, #1
L0052  ldr      x0, [x9]
L0053  bl       ext_0007
L0054  cbz      x0, L0186
L0055  ldr      w8, [x0, #0x18]
L0056  mov      x1, x0
L0057  cbz      w8, L0187
L0058  mov      w8, #0x2b
L0059  strh     w8, [x1, #0x20]
L0060  cbz      x20, L0186
L0061  mov      x0, x20
L0062  mov      x2, xzr
L0063  bl       ext_0008
L0064  cbz      x0, L0186
L0065  ldr      w8, [x0, #0x18]
L0066  mov      x20, x0
L0067  cmp      w8, #2
L0068  b.ne     L0110
L0069  ldr      x8, [x19, #0x308]
L0070  cbz      x8, L0186
L0071  ldr      x22, [x19, #0x110]
L0072  ldr      x23, [x20, #0x20]
L0073  cbz      x21, L0093
L0074  ldrb     w8, [x8, #0x14]
L0075  cmp      w8, #5
L0076  b.ne     L0093
L0077  adrp     x8, ext_0004
L0078  ldr      x8, [x8, #0xbf0]
L0079  ldr      w9, [x21, #0x24]
L0080  add      x1, sp, #0xc
L0081  ldr      x0, [x8]
L0082  str      w9, [sp, #0xc]
L0083  bl       ext_0009
L0084  mov      x1, x0
L0085  mov      x0, x23
L0086  mov      x2, xzr
L0087  bl       ext_0010
L0088  cbz      x22, L0186
L0089  ldr      x8, [x22]
L0090  mov      x1, x0
L0091  mov      x0, x22
L0092  b        L0097
L0093  cbz      x22, L0186
L0094  ldr      x8, [x22]
L0095  mov      x0, x22
L0096  mov      x1, x23
L0097  ldr      x9, [x8, #0x5e8]
L0098  ldr      x2, [x8, #0x5f0]
L0099  blr      x9
L0100  ldr      w8, [x20, #0x18]
L0101  cmp      w8, #1
L0102  b.ls     L0187
L0103  ldr      x0, [x19, #0x120]
L0104  cbz      x0, L0186
L0105  ldr      x8, [x0]
L0106  ldr      x1, [x20, #0x28]
L0107  ldr      x9, [x8, #0x5e8]
L0108  ldr      x2, [x8, #0x5f0]
L0109  blr      x9
L0110  ldr      x8, [x19, #0x308]
L0111  cbz      x8, L0186
L0112  adrp     x20, ext_0004
L0113  ldr      x20, [x20, #0xf98]
L0114  ldr      x0, [x8, #0x68]
L0115  mov      x2, xzr
L0116  ldr      x9, [x20]
L0117  ldr      x9, [x9, #0xb8]
L0118  ldr      x1, [x9]
L0119  bl       ext_0011
L0120  ldr      x8, [x19, #0x100]
L0121  cbz      x8, L0186
L0122  mvn      w9, w0
L0123  and      w1, w9, #1
L0124  mov      x0, x8
L0125  mov      x2, xzr
L0126  bl       ext_0012
L0127  ldr      x8, [x19, #0x308]
L0128  cbz      x8, L0186
L0129  ldr      x9, [x20]
L0130  ldr      x0, [x8, #0x78]
L0131  mov      x2, xzr
L0132  ldr      x9, [x9, #0xb8]
L0133  ldr      x1, [x9]
L0134  bl       ext_0011
L0135  ldr      x8, [x19, #0x118]
L0136  cbz      x8, L0186
L0137  mov      w20, w0
L0138  mov      x0, x8
L0139  mov      x1, xzr
L0140  bl       ext_0013
L0141  cbz      x0, L0186
L0142  tbz      w20, #0, L0147
L0143  mov      w1, wzr
L0144  mov      x2, xzr
L0145  bl       ext_0012
L0146  b        L0162
L0147  adrp     x20, ext_0003
L0148  ldr      x20, [x20, #0x838]
L0149  mov      w1, #1
L0150  mov      x2, xzr
L0151  bl       ext_0012
L0152  ldr      x0, [x20]
L0153  bl       ext_0014
L0154  ldr      x8, [x19, #0x308]
L0155  cbz      x8, L0186
L0156  cbz      x0, L0186
L0157  ldr      x1, [x19, #0x118]
L0158  ldr      x2, [x8, #0x78]
L0159  mov      w3, #1
L0160  mov      x4, xzr
L0161  bl       UISpriteHelper::SetSprite@M222
L0162  adrp     x8, ext_0005
L0163  ldr      x8, [x8, #0xc80]
L0164  ldr      x19, [x19, #0x108]
L0165  ldr      x0, [x8]
L0166  ldr      w8, [x0, #0xe0]
L0167  cbz      w8, L0176
L0168  cbz      x19, L0178
L0169  adrp     x8, ext_0001
L0170  ldr      x8, [x8, #0x4a8]
L0171  ldr      x9, [x19]
L0172  ldr      x8, [x8]
L0173  cmp      x9, x8
L0174  csel     x0, x19, xzr, eq
L0175  b        L0179
L0176  bl       ext_0015
L0177  cbnz     x19, L0169
L0178  mov      x0, xzr
L0179  mov      x1, xzr
L0180  bl       ext_0016
L0181  ldp      x19, x30, [sp, #0x30]
L0182  ldp      x21, x20, [sp, #0x20]
L0183  ldp      x23, x22, [sp, #0x10]
L0184  add      sp, sp, #0x40
L0185  ret
L0186  bl       ext_0017
L0187  bl       ext_0018
