; 5662  C4Game.DrawCardNetMgr::NotifyChouKaPreviewCfg
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0xaf0]
L0007  ldr      x21, [x21, #0xa10]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0026
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0xa10]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0x8c8]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0005
L0019  ldr      x0, [x0, #0x998]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0002
L0022  ldr      x0, [x0, #0xe08]
L0023  bl       ext_0003
L0024  mov      w8, #1
L0025  strb     w8, [x23, #0xaf0]
L0026  ldr      x0, [x22]
L0027  adrp     x22, ext_0005
L0028  ldr      x21, [x21]
L0029  ldr      w8, [x0, #0xe0]
L0030  ldr      x22, [x22, #0x998]
L0031  cbnz     w8, L0033
L0032  bl       ext_0006
L0033  mov      x0, x21
L0034  mov      x1, xzr
L0035  bl       ext_0007
L0036  ldr      x8, [x22]
L0037  mov      x21, x0
L0038  ldr      w9, [x8, #0xe0]
L0039  cbnz     w9, L0042
L0040  mov      x0, x8
L0041  bl       ext_0006
L0042  mov      w0, w20
L0043  mov      x1, x19
L0044  mov      x2, x21
L0045  mov      x3, xzr
L0046  bl       DodUtil::CheckHaveError@M2462
L0047  tbz      w0, #0, L0052
L0048  ldp      x19, x30, [sp, #0x20]
L0049  ldp      x21, x20, [sp, #0x10]
L0050  ldp      x23, x22, [sp], #0x30
L0051  ret
L0052  cbz      x19, L0066
L0053  ldr      x8, [x19, #0x18]
L0054  cbz      x8, L0066
L0055  adrp     x9, ext_0004
L0056  ldr      x9, [x9, #0x8c8]
L0057  ldr      x19, [x8, #0x558]
L0058  ldr      x0, [x9]
L0059  bl       ext_0008
L0060  cbz      x0, L0066
L0061  mov      x1, x19
L0062  ldp      x19, x30, [sp, #0x20]
L0063  ldp      x21, x20, [sp, #0x10]
L0064  ldp      x23, x22, [sp], #0x30
L0065  b        DrawCardDataMgr::UpdateChouKaBootyPoolCfg@M5639
L0066  bl       ext_0009

; 5664  C4Game.DrawCardNetMgr::NotifyChouKaData
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0xaf2]
L0007  ldr      x21, [x21, #0xa20]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0026
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0xa20]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0x8c8]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0005
L0019  ldr      x0, [x0, #0x998]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0002
L0022  ldr      x0, [x0, #0xe08]
L0023  bl       ext_0003
L0024  mov      w8, #1
L0025  strb     w8, [x23, #0xaf2]
L0026  ldr      x0, [x22]
L0027  adrp     x22, ext_0005
L0028  ldr      x21, [x21]
L0029  ldr      w8, [x0, #0xe0]
L0030  ldr      x22, [x22, #0x998]
L0031  cbnz     w8, L0033
L0032  bl       ext_0006
L0033  mov      x0, x21
L0034  mov      x1, xzr
L0035  bl       ext_0007
L0036  ldr      x8, [x22]
L0037  mov      x21, x0
L0038  ldr      w9, [x8, #0xe0]
L0039  cbnz     w9, L0042
L0040  mov      x0, x8
L0041  bl       ext_0006
L0042  mov      w0, w20
L0043  mov      x1, x19
L0044  mov      x2, x21
L0045  mov      x3, xzr
L0046  bl       DodUtil::CheckHaveError@M2462
L0047  tbz      w0, #0, L0052
L0048  ldp      x19, x30, [sp, #0x20]
L0049  ldp      x21, x20, [sp, #0x10]
L0050  ldp      x23, x22, [sp], #0x30
L0051  ret
L0052  cbz      x19, L0066
L0053  ldr      x8, [x19, #0x18]
L0054  cbz      x8, L0066
L0055  adrp     x9, ext_0004
L0056  ldr      x9, [x9, #0x8c8]
L0057  ldr      x19, [x8, #0x528]
L0058  ldr      x0, [x9]
L0059  bl       ext_0008
L0060  cbz      x0, L0066
L0061  mov      x1, x19
L0062  ldp      x19, x30, [sp, #0x20]
L0063  ldp      x21, x20, [sp, #0x10]
L0064  ldp      x23, x22, [sp], #0x30
L0065  b        DrawCardDataMgr::UpdateChouKaBootyPool@M5641
L0066  bl       ext_0009

; 5665  C4Game.DrawCardNetMgr::NotifyChouKaCntBootyData
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0xaf3]
L0007  ldr      x21, [x21, #0xa28]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0026
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0xa28]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0x8c8]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0005
L0019  ldr      x0, [x0, #0x998]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0002
L0022  ldr      x0, [x0, #0xe08]
L0023  bl       ext_0003
L0024  mov      w8, #1
L0025  strb     w8, [x23, #0xaf3]
L0026  ldr      x0, [x22]
L0027  adrp     x22, ext_0005
L0028  ldr      x21, [x21]
L0029  ldr      w8, [x0, #0xe0]
L0030  ldr      x22, [x22, #0x998]
L0031  cbnz     w8, L0033
L0032  bl       ext_0006
L0033  mov      x0, x21
L0034  mov      x1, xzr
L0035  bl       ext_0007
L0036  ldr      x8, [x22]
L0037  mov      x21, x0
L0038  ldr      w9, [x8, #0xe0]
L0039  cbnz     w9, L0042
L0040  mov      x0, x8
L0041  bl       ext_0006
L0042  mov      w0, w20
L0043  mov      x1, x19
L0044  mov      x2, x21
L0045  mov      x3, xzr
L0046  bl       DodUtil::CheckHaveError@M2462
L0047  tbz      w0, #0, L0052
L0048  ldp      x19, x30, [sp, #0x20]
L0049  ldp      x21, x20, [sp, #0x10]
L0050  ldp      x23, x22, [sp], #0x30
L0051  ret
L0052  cbz      x19, L0066
L0053  ldr      x8, [x19, #0x18]
L0054  cbz      x8, L0066
L0055  adrp     x9, ext_0004
L0056  ldr      x9, [x9, #0x8c8]
L0057  ldr      x19, [x8, #0x570]
L0058  ldr      x0, [x9]
L0059  bl       ext_0008
L0060  cbz      x0, L0066
L0061  mov      x1, x19
L0062  ldp      x19, x30, [sp, #0x20]
L0063  ldp      x21, x20, [sp, #0x10]
L0064  ldp      x23, x22, [sp], #0x30
L0065  b        DrawCardDataMgr::UpdataChoukaCntBootyNotify@M5643
L0066  bl       ext_0009

; 5666  C4Game.DrawCardNetMgr::DrawCardReq
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  adrp     x22, ext_0001
L0005  ldrb     w8, [x21, #0xaf4]
L0006  ldr      x22, [x22, #0xe28]
L0007  mov      w19, w2
L0008  mov      w20, w1
L0009  tbnz     w8, #0, L0027
L0010  adrp     x0, ext_0002
L0011  ldr      x0, [x0, #0x970]
L0012  bl       ext_0003
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0xe28]
L0015  bl       ext_0003
L0016  adrp     x0, ext_0002
L0017  ldr      x0, [x0, #0x978]
L0018  bl       ext_0003
L0019  adrp     x0, ext_0001
L0020  ldr      x0, [x0, #0xe38]
L0021  bl       ext_0003
L0022  adrp     x0, ext_0004
L0023  ldr      x0, [x0, #0xa30]
L0024  bl       ext_0003
L0025  mov      w8, #1
L0026  strb     w8, [x21, #0xaf4]
L0027  ldr      x0, [x22]
L0028  ldr      w8, [x0, #0xe0]
L0029  cbnz     w8, L0031
L0030  bl       ext_0005
L0031  mov      w0, #0x110c
L0032  mov      x1, xzr
L0033  bl       ProtoUtil::BuildCSMsg@M19366
L0034  cbz      x0, L0074
L0035  ldr      x8, [x0, #0x18]
L0036  mov      x21, x0
L0037  cbz      x8, L0074
L0038  ldr      x22, [x8, #0x540]
L0039  cbz      x22, L0074
L0040  adrp     x8, ext_0002
L0041  ldr      x8, [x8, #0x978]
L0042  stp      w20, w19, [x22, #0x10]
L0043  ldr      x0, [x8]
L0044  bl       ext_0006
L0045  cbz      x0, L0074
L0046  adrp     x8, ext_0002
L0047  ldr      x8, [x8, #0x970]
L0048  ldr      x1, [x8]
L0049  bl       ext_0007
L0050  cbz      x0, L0074
L0051  ldr      w8, [x0, #0x5c]
L0052  adrp     x9, ext_0001
L0053  ldr      x9, [x9, #0xe38]
L0054  strb     w8, [x22, #0x18]
L0055  ldr      x0, [x9]
L0056  bl       ext_0006
L0057  cbz      x0, L0074
L0058  mov      w2, #0x110d
L0059  mov      w4, #1
L0060  mov      x1, x21
L0061  mov      x3, xzr
L0062  mov      x5, xzr
L0063  bl       GameClient::SendCSMsg@M19309
L0064  mov      x0, xzr
L0065  bl       UISys::get_Mgr@M26000
L0066  cbz      x0, L0074
L0067  adrp     x8, ext_0004
L0068  ldr      x8, [x8, #0xa30]
L0069  ldp      x19, x30, [sp, #0x20]
L0070  ldp      x21, x20, [sp, #0x10]
L0071  ldr      x1, [x8]
L0072  ldr      x22, [sp], #0x30
L0073  b        ext_0008
L0074  bl       ext_0009

; 5667  C4Game.DrawCardNetMgr::OnDrawCardRes
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_0000
L0005  adrp     x21, ext_0001
L0006  adrp     x22, ext_0002
L0007  ldrb     w8, [x23, #0xaf5]
L0008  ldr      x21, [x21, #0xa38]
L0009  ldr      x22, [x22, #0xe08]
L0010  mov      x19, x2
L0011  mov      w20, w1
L0012  tbnz     w8, #0, L0081
L0013  adrp     x0, ext_0003
L0014  ldr      x0, [x0, #0x318]
L0015  bl       ext_0004
L0016  adrp     x0, ext_0001
L0017  ldr      x0, [x0, #0xa38]
L0018  bl       ext_0004
L0019  adrp     x0, ext_0001
L0020  ldr      x0, [x0, #0xa40]
L0021  bl       ext_0004
L0022  adrp     x0, ext_0005
L0023  ldr      x0, [x0, #0xb80]
L0024  bl       ext_0004
L0025  adrp     x0, ext_0006
L0026  ldr      x0, [x0, #0x910]
L0027  bl       ext_0004
L0028  adrp     x0, ext_0007
L0029  ldr      x0, [x0, #0x998]
L0030  bl       ext_0004
L0031  adrp     x0, ext_0008
L0032  ldr      x0, [x0, #0xab0]
L0033  bl       ext_0004
L0034  adrp     x0, ext_0007
L0035  ldr      x0, [x0, #0x5e0]
L0036  bl       ext_0004
L0037  adrp     x0, ext_0008
L0038  ldr      x0, [x0, #0xab8]
L0039  bl       ext_0004
L0040  adrp     x0, ext_0001
L0041  ldr      x0, [x0, #0xa48]
L0042  bl       ext_0004
L0043  adrp     x0, ext_0007
L0044  ldr      x0, [x0, #0xe28]
L0045  bl       ext_0004
L0046  adrp     x0, ext_0009
L0047  ldr      x0, [x0, #0x590]
L0048  bl       ext_0004
L0049  adrp     x0, ext_0002
L0050  ldr      x0, [x0, #0xe08]
L0051  bl       ext_0004
L0052  adrp     x0, ext_0010
L0053  ldr      x0, [x0, #0x7f0]
L0054  bl       ext_0004
L0055  adrp     x0, ext_0001
L0056  ldr      x0, [x0, #0xa50]
L0057  bl       ext_0004
L0058  adrp     x0, ext_0001
L0059  ldr      x0, [x0, #0xa58]
L0060  bl       ext_0004
L0061  adrp     x0, ext_0010
L0062  ldr      x0, [x0, #0xaa8]
L0063  bl       ext_0004
L0064  adrp     x0, ext_0001
L0065  ldr      x0, [x0, #0xa60]
L0066  bl       ext_0004
L0067  adrp     x0, ext_0010
L0068  ldr      x0, [x0, #0xab0]
L0069  bl       ext_0004
L0070  adrp     x0, ext_0001
L0071  ldr      x0, [x0, #0xa68]
L0072  bl       ext_0004
L0073  adrp     x0, ext_0001
L0074  ldr      x0, [x0, #0xa70]
L0075  bl       ext_0004
L0076  adrp     x0, ext_0001
L0077  ldr      x0, [x0, #0xa78]
L0078  bl       ext_0004
L0079  mov      w8, #1
L0080  strb     w8, [x23, #0xaf5]
L0081  ldr      x0, [x22]
L0082  str      xzr, [sp, #8]
L0083  adrp     x22, ext_0007
L0084  ldr      x21, [x21]
L0085  ldr      w8, [x0, #0xe0]
L0086  ldr      x22, [x22, #0x998]
L0087  cbnz     w8, L0089
L0088  bl       ext_0011
L0089  mov      x0, x21
L0090  mov      x1, xzr
L0091  bl       ext_0012
L0092  ldr      x8, [x22]
L0093  mov      x21, x0
L0094  ldr      w9, [x8, #0xe0]
L0095  cbnz     w9, L0098
L0096  mov      x0, x8
L0097  bl       ext_0011
L0098  mov      w0, w20
L0099  mov      x1, x19
L0100  mov      x2, x21
L0101  mov      x3, xzr
L0102  bl       DodUtil::CheckHaveError@M2462
L0103  tbnz     w0, #0, L0289
L0104  cbz      x19, L0294
L0105  ldr      x8, [x19, #0x18]
L0106  cbz      x8, L0294
L0107  ldr      x19, [x8, #0x548]
L0108  cbz      x19, L0294
L0109  ldr      x8, [x19, #0x10]
L0110  cbz      x8, L0294
L0111  ldr      w8, [x8, #0x10]
L0112  cbz      w8, L0120
L0113  adrp     x8, ext_0006
L0114  ldr      x8, [x8, #0x910]
L0115  ldr      x0, [x8]
L0116  bl       ext_0013
L0117  cbz      x0, L0294
L0118  ldrb     w8, [x0, #0x10]
L0119  cbz      w8, L0164
L0120  adrp     x8, ext_0001
L0121  ldr      x8, [x8, #0xa40]
L0122  adrp     x23, ext_0007
L0123  adrp     x22, ext_0001
L0124  adrp     x21, ext_0009
L0125  ldr      x0, [x8]
L0126  ldr      x23, [x23, #0xe28]
L0127  ldr      x22, [x22, #0xa48]
L0128  ldr      x21, [x21, #0x590]
L0129  bl       ext_0014
L0130  mov      x1, xzr
L0131  mov      x20, x0
L0132  bl       ext_0015
L0133  ldr      x0, [x23]
L0134  str      x20, [sp, #8]
L0135  ldr      w8, [x0, #0xe0]
L0136  cbnz     w8, L0138
L0137  bl       ext_0011
L0138  ldr      x2, [x22]
L0139  add      x1, sp, #8
L0140  mov      x0, x19
L0141  bl       ext_0016
L0142  ldr      x0, [x21]
L0143  bl       ext_0017
L0144  cbz      x0, L0294
L0145  ldr      w1, [x19, #0x1c]
L0146  bl       DrawCardConfigMgr::GetBootyPoolConfig@M5624
L0147  cbz      x0, L0294
L0148  ldrb     w8, [x0, #0x24]
L0149  adrp     x21, ext_0007
L0150  ldr      x21, [x21, #0x5e0]
L0151  mov      x20, x0
L0152  sub      w8, w8, #1
L0153  cmp      w8, #5
L0154  b.hi     L0179
L0155  adrp     x9, ext_0018
L0156  add      x9, x9, #0x764
L0157  adr      x10, L0161
L0158  ldrb     w11, [x9, x8]
L0159  add      x10, x10, x11, lsl #2
L0160  br       x10
L0161  ldr      x1, [sp, #8]
L0162  bl       DrawCardNetMgr::ProcessDrawCardHero@M5673
L0163  b        L0179
L0164  ldrb     w8, [x19, #0x18]
L0165  cbz      w8, L0235
L0166  bl       DrawCardNetMgr::ShowHeroFullTips@M5670
L0167  b        L0289
L0168  ldr      x1, [sp, #8]
L0169  bl       DrawCardNetMgr::ProcessDrawCardFaBao@M5672
L0170  b        L0179
L0171  ldr      x1, [sp, #8]
L0172  bl       DrawCardNetMgr::ProcessDrawCardWarPartner@M5671
L0173  b        L0179
L0174  ldr      x1, [sp, #8]
L0175  bl       DrawCardNetMgr::ProcessDrawCardEnChouLu@M5669
L0176  b        L0179
L0177  ldr      x1, [sp, #8]
L0178  bl       DrawCardNetMgr::ProcessDrawCardAncientTreasure@M5668
L0179  ldr      x0, [x21]
L0180  adrp     x21, ext_0008
L0181  ldr      w8, [x0, #0xe0]
L0182  ldr      x21, [x21, #0xab0]
L0183  cbnz     w8, L0185
L0184  bl       ext_0011
L0185  ldr      x0, [x21]
L0186  bl       ext_0019
L0187  cbz      x0, L0294
L0188  adrp     x10, ext_0008
L0189  ldr      x8, [x0]
L0190  ldr      x10, [x10, #0xab8]
L0191  adrp     x22, ext_0003
L0192  mov      x21, x0
L0193  ldrh     w9, [x8, #0x12e]
L0194  ldr      x1, [x10]
L0195  ldr      x22, [x22, #0x318]
L0196  cbz      x9, L0205
L0197  ldr      x10, [x8, #0xb0]
L0198  add      x10, x10, #8
L0199  ldur     x11, [x10, #-8]
L0200  cmp      x11, x1
L0201  b.eq     L0209
L0202  subs     x9, x9, #1
L0203  add      x10, x10, #0x10
L0204  b.ne     L0199
L0205  mov      w2, #3
L0206  mov      x0, x21
L0207  bl       ext_0020
L0208  b        L0213
L0209  ldr      w9, [x10]
L0210  add      w9, w9, #3
L0211  add      x8, x8, w9, sxtw #4
L0212  add      x0, x8, #0x138
L0213  ldp      x8, x1, [x0]
L0214  mov      x0, x21
L0215  blr      x8
L0216  ldr      x8, [x22]
L0217  ldr      x8, [x8, #0xb8]
L0218  ldr      w8, [x8, #0x2c]
L0219  cmp      w8, #7
L0220  b.ne     L0289
L0221  ldrb     w9, [x20, #0x14]
L0222  sub      w8, w9, #1
L0223  cmp      w8, #2
L0224  b.hi     L0289
L0225  ldr      w8, [x19, #0x20]
L0226  cmp      w9, #2
L0227  b.eq     L0242
L0228  cmp      w9, #1
L0229  b.ne     L0247
L0230  adrp     x9, ext_0001
L0231  adrp     x10, ext_0001
L0232  ldr      x9, [x9, #0xa70]
L0233  ldr      x10, [x10, #0xa78]
L0234  b        L0251
L0235  mov      x0, xzr
L0236  bl       UISys::get_Mgr@M26000
L0237  cbz      x0, L0294
L0238  ldr      x1, [x19, #0x10]
L0239  mov      x2, xzr
L0240  bl       UIManager::ShowTipMsg@M305
L0241  b        L0289
L0242  adrp     x9, ext_0001
L0243  adrp     x10, ext_0001
L0244  ldr      x9, [x9, #0xa68]
L0245  ldr      x10, [x10, #0xa60]
L0246  b        L0251
L0247  adrp     x9, ext_0001
L0248  adrp     x10, ext_0001
L0249  ldr      x9, [x9, #0xa58]
L0250  ldr      x10, [x10, #0xa50]
L0251  cmp      w8, #1
L0252  csel     x8, x10, x9, eq
L0253  ldr      x19, [x8]
L0254  mov      x1, xzr
L0255  mov      x0, x19
L0256  bl       ext_0021
L0257  tbnz     w0, #0, L0289
L0258  adrp     x8, ext_0005
L0259  ldr      x8, [x8, #0xb80]
L0260  ldr      x0, [x8]
L0261  bl       ext_0014
L0262  mov      x1, xzr
L0263  mov      x20, x0
L0264  bl       ext_0022
L0265  cbz      x20, L0294
L0266  adrp     x8, ext_0010
L0267  adrp     x9, ext_0010
L0268  ldr      x8, [x8, #0x7f0]
L0269  ldr      x9, [x9, #0xab0]
L0270  adrp     x21, ext_0010
L0271  mov      x0, x20
L0272  ldr      x1, [x8]
L0273  ldr      x2, [x9]
L0274  ldr      x21, [x21, #0xaa8]
L0275  mov      x3, xzr
L0276  bl       ext_0023
L0277  ldr      x1, [x21]
L0278  mov      x0, x20
L0279  mov      x2, x19
L0280  mov      x3, xzr
L0281  bl       ext_0023
L0282  mov      x0, x20
L0283  mov      x1, xzr
L0284  bl       ext_0024
L0285  mov      x1, x0
L0286  mov      w0, #0x3e8
L0287  mov      x2, xzr
L0288  bl       ext_0025
L0289  ldp      x19, x30, [sp, #0x30]
L0290  ldp      x21, x20, [sp, #0x20]
L0291  ldp      x23, x22, [sp, #0x10]
L0292  add      sp, sp, #0x40
L0293  ret
L0294  bl       ext_0026

; 5672  C4Game.DrawCardNetMgr::ProcessDrawCardFaBao
L0000  sub      sp, sp, #0x70
L0001  stp      x28, x27, [sp, #0x10]
L0002  stp      x26, x25, [sp, #0x20]
L0003  stp      x24, x23, [sp, #0x30]
L0004  stp      x22, x21, [sp, #0x40]
L0005  stp      x20, x19, [sp, #0x50]
L0006  stp      x29, x30, [sp, #0x60]
L0007  adrp     x22, ext_0000
L0008  adrp     x21, ext_0001
L0009  adrp     x20, ext_0001
L0010  ldrb     w8, [x22, #0xafa]
L0011  ldr      x21, [x21, #0xac0]
L0012  b        ext_0002
L0013  mov      x19, x1
L0014  tbnz     w8, #0, L0077
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0xad0]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0001
L0019  ldr      x0, [x0, #0xad8]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0001
L0022  ldr      x0, [x0, #0xae0]
L0023  bl       ext_0003
L0024  adrp     x0, ext_0004
L0025  ldr      x0, [x0, #0x970]
L0026  bl       ext_0003
L0027  adrp     x0, ext_0005
L0028  ldr      x0, [x0, #0x3c0]
L0029  bl       ext_0003
L0030  adrp     x0, ext_0006
L0031  ldr      x0, [x0, #0x910]
L0032  bl       ext_0003
L0033  adrp     x0, ext_0001
L0034  ldr      x0, [x0, #0xac8]
L0035  bl       ext_0003
L0036  adrp     x0, ext_0007
L0037  ldr      x0, [x0, #0xd80]
L0038  bl       ext_0003
L0039  adrp     x0, ext_0001
L0040  ldr      x0, [x0, #0xae8]
L0041  bl       ext_0003
L0042  adrp     x0, ext_0007
L0043  ldr      x0, [x0, #0xd70]
L0044  bl       ext_0003
L0045  adrp     x0, ext_0007
L0046  ldr      x0, [x0, #0xd68]
L0047  bl       ext_0003
L0048  adrp     x0, ext_0001
L0049  ldr      x0, [x0, #0xaf0]
L0050  bl       ext_0003
L0051  adrp     x0, ext_0005
L0052  ldr      x0, [x0, #0xe28]
L0053  bl       ext_0003
L0054  adrp     x0, ext_0008
L0055  ldr      x0, [x0, #0x140]
L0056  bl       ext_0003
L0057  adrp     x0, ext_0004
L0058  ldr      x0, [x0, #0x978]
L0059  bl       ext_0003
L0060  adrp     x0, ext_0001
L0061  ldr      x0, [x0, #0xaf8]
L0062  bl       ext_0003
L0063  adrp     x0, ext_0001
L0064  ldr      x0, [x0, #0xb00]
L0065  bl       ext_0003
L0066  adrp     x0, ext_0001
L0067  ldr      x0, [x0, #0xac0]
L0068  bl       ext_0003
L0069  adrp     x0, ext_0001
L0070  ldr      x0, [x0, #0xb08]
L0071  bl       ext_0003
L0072  adrp     x0, ext_0001
L0073  ldr      x0, [x0, #0xb10]
L0074  bl       ext_0003
L0075  mov      w8, #1
L0076  strb     w8, [x22, #0xafa]
L0077  ldr      x0, [x21]
L0078  str      xzr, [sp, #8]
L0079  bl       ext_0009
L0080  mov      x1, xzr
L0081  mov      x25, x0
L0082  bl       ext_0010
L0083  ldr      x0, [x20]
L0084  bl       ext_0009
L0085  mov      x1, xzr
L0086  mov      x21, x0
L0087  bl       FaBaoDrawCardDisplayParam::.ctor@M34367
L0088  cbz      x25, L0367
L0089  adrp     x20, ext_0007
L0090  ldr      x20, [x20, #0xd68]
L0091  str      x21, [x25, #0x10]
L0092  adrp     x23, ext_0007
L0093  adrp     x24, ext_0001
L0094  ldr      x0, [x20]
L0095  ldr      x23, [x23, #0xd70]
L0096  ldr      x24, [x24, #0xae0]
L0097  bl       ext_0009
L0098  ldr      x1, [x23]
L0099  mov      x21, x0
L0100  bl       ext_0011
L0101  ldr      x0, [x20]
L0102  bl       ext_0009
L0103  ldr      x1, [x23]
L0104  mov      x22, x0
L0105  bl       ext_0011
L0106  ldr      x0, [x20]
L0107  bl       ext_0009
L0108  ldr      x1, [x23]
L0109  mov      x23, x0
L0110  bl       ext_0011
L0111  ldr      x0, [x24]
L0112  bl       ext_0009
L0113  mov      x1, xzr
L0114  mov      x24, x0
L0115  bl       ext_0012
L0116  str      x24, [sp, #8]
L0117  cbz      x19, L0367
L0118  ldr      x8, [x19, #0x28]
L0119  cbz      x8, L0367
L0120  adrp     x9, ext_0005
L0121  ldr      x9, [x9, #0xe28]
L0122  adrp     x20, ext_0001
L0123  ldr      x24, [x8, #0x20]
L0124  ldr      x0, [x9]
L0125  ldr      w9, [x0, #0xe0]
L0126  ldr      x20, [x20, #0xaf0]
L0127  cbnz     w9, L0129
L0128  bl       ext_0013
L0129  ldr      x2, [x20]
L0130  add      x1, sp, #8
L0131  mov      x0, x24
L0132  bl       ext_0014
L0133  ldr      x8, [x19, #0x28]
L0134  cbz      x8, L0291
L0135  str      x25, [sp]
L0136  adrp     x26, ext_0007
L0137  adrp     x27, ext_0008
L0138  adrp     x28, ext_0005
L0139  ldr      x26, [x26, #0xd80]
L0140  ldr      x27, [x27, #0x140]
L0141  ldr      x28, [x28, #0x3c0]
L0142  mov      w20, #4
L0143  ldr      w9, [x8, #0x10]
L0144  sub      x29, x20, #4
L0145  cmp      w29, w9
L0146  b.ge     L0283
L0147  ldr      x8, [x8, #0x18]
L0148  cbz      x8, L0367
L0149  ldr      w9, [x8, #0x18]
L0150  cmp      w29, w9
L0151  b.hs     L0368
L0152  cbz      x21, L0367
L0153  ldr      w10, [x21, #0x1c]
L0154  ldr      x1, [x8, x20, lsl #3]
L0155  ldr      x8, [x21, #0x10]
L0156  ldr      x9, [x26]
L0157  add      w10, w10, #1
L0158  str      w10, [x21, #0x1c]
L0159  cbz      x8, L0367
L0160  ldrsw    x10, [x21, #0x18]
L0161  ldr      w11, [x8, #0x18]
L0162  cmp      w10, w11
L0163  b.hs     L0169
L0164  add      w9, w10, #1
L0165  add      x8, x8, x10, lsl #3
L0166  str      w9, [x21, #0x18]
L0167  str      x1, [x8, #0x20]
L0168  b        L0174
L0169  ldr      x8, [x9, #0x20]
L0170  mov      x0, x21
L0171  ldr      x8, [x8, #0xc0]
L0172  ldr      x2, [x8, #0x70]
L0173  bl       ext_0015
L0174  ldr      x8, [x19, #0x28]
L0175  cbz      x8, L0367
L0176  ldr      x8, [x8, #0x18]
L0177  cbz      x8, L0367
L0178  ldr      w9, [x8, #0x18]
L0179  cmp      w29, w9
L0180  b.hs     L0368
L0181  ldr      x8, [x8, x20, lsl #3]
L0182  cbz      x8, L0367
L0183  ldr      x0, [x27]
L0184  ldr      w25, [x8, #0x10]
L0185  bl       ext_0016
L0186  cbz      x0, L0367
L0187  mov      w1, w25
L0188  mov      x2, xzr
L0189  bl       FaBaoNewConfigMgr::GetFaBaoBaseConfig@M4898
L0190  ldr      x8, [x28]
L0191  mov      x24, x0
L0192  mov      x0, x8
L0193  bl       ext_0017
L0194  cbz      x0, L0367
L0195  mov      w1, w25
L0196  mov      x2, xzr
L0197  bl       FaBaoNewDataMgr::GetFaBaoNewData@M6802
L0198  cbz      x0, L0201
L0199  ldrb     w8, [x0, #0x1c]
L0200  cbnz     w8, L0231
L0201  ldr      x8, [x19, #0x28]
L0202  cbz      x8, L0367
L0203  ldr      x8, [x8, #0x18]
L0204  cbz      x8, L0367
L0205  ldr      w9, [x8, #0x18]
L0206  cmp      w29, w9
L0207  b.hs     L0368
L0208  cbz      x23, L0367
L0209  ldr      w10, [x23, #0x1c]
L0210  ldr      x1, [x8, x20, lsl #3]
L0211  ldr      x8, [x23, #0x10]
L0212  ldr      x9, [x26]
L0213  add      w10, w10, #1
L0214  str      w10, [x23, #0x1c]
L0215  cbz      x8, L0367
L0216  ldrsw    x10, [x23, #0x18]
L0217  ldr      w11, [x8, #0x18]
L0218  cmp      w10, w11
L0219  b.hs     L0226
L0220  add      w9, w10, #1
L0221  add      x8, x8, x10, lsl #3
L0222  str      w9, [x23, #0x18]
L0223  str      x1, [x8, #0x20]
L0224  cbnz     x24, L0232
L0225  b        L0367
L0226  ldr      x8, [x9, #0x20]
L0227  mov      x0, x23
L0228  ldr      x8, [x8, #0xc0]
L0229  ldr      x2, [x8, #0x70]
L0230  bl       ext_0015
L0231  cbz      x24, L0367
L0232  ldr      w8, [x24, #0x20]
L0233  cmp      w8, #5
L0234  b.lo     L0279
L0235  ldr      x8, [x19, #0x28]
L0236  cbz      x8, L0367
L0237  ldr      x8, [x8, #0x18]
L0238  cbz      x8, L0367
L0239  ldr      w9, [x8, #0x18]
L0240  cmp      w29, w9
L0241  b.hs     L0368
L0242  cbz      x23, L0367
L0243  ldr      x1, [x8, x20, lsl #3]
L0244  adrp     x8, ext_0001
L0245  ldr      x8, [x8, #0xae8]
L0246  mov      x0, x23
L0247  ldr      x2, [x8]
L0248  bl       ext_0018
L0249  tbnz     w0, #0, L0279
L0250  ldr      x8, [x19, #0x28]
L0251  cbz      x8, L0367
L0252  ldr      x8, [x8, #0x18]
L0253  cbz      x8, L0367
L0254  ldr      w9, [x8, #0x18]
L0255  cmp      w29, w9
L0256  b.hs     L0368
L0257  cbz      x22, L0367
L0258  ldr      w10, [x22, #0x1c]
L0259  ldr      x1, [x8, x20, lsl #3]
L0260  ldr      x8, [x22, #0x10]
L0261  ldr      x9, [x26]
L0262  add      w10, w10, #1
L0263  str      w10, [x22, #0x1c]
L0264  cbz      x8, L0367
L0265  ldrsw    x10, [x22, #0x18]
L0266  ldr      w11, [x8, #0x18]
L0267  cmp      w10, w11
L0268  b.hs     L0274
L0269  add      w9, w10, #1
L0270  add      x8, x8, x10, lsl #3
L0271  str      w9, [x22, #0x18]
L0272  str      x1, [x8, #0x20]
L0273  b        L0279
L0274  ldr      x8, [x9, #0x20]
L0275  mov      x0, x22
L0276  ldr      x8, [x8, #0xc0]
L0277  ldr      x2, [x8, #0x70]
L0278  bl       ext_0015
L0279  ldr      x8, [x19, #0x28]
L0280  add      x20, x20, #1
L0281  cbnz     x8, L0143
L0282  b        L0367
L0283  ldr      x25, [sp]
L0284  ldr      x8, [x25, #0x10]
L0285  cbz      x8, L0367
L0286  stp      x21, x22, [x8, #0x10]
L0287  ldr      x9, [sp, #8]
L0288  stp      x23, x9, [x8, #0x20]
L0289  ldur     x9, [x19, #0x1c]
L0290  str      x9, [x8, #0x30]
L0291  adrp     x8, ext_0004
L0292  ldr      x8, [x8, #0x978]
L0293  ldr      x0, [x8]
L0294  bl       ext_0016
L0295  cbz      x0, L0367
L0296  adrp     x8, ext_0004
L0297  ldr      x8, [x8, #0x970]
L0298  adrp     x19, ext_0006
L0299  ldr      x1, [x8]
L0300  ldr      x19, [x19, #0x910]
L0301  bl       ext_0019
L0302  ldr      x8, [x19]
L0303  mov      x19, x0
L0304  mov      x0, x8
L0305  bl       ext_0017
L0306  cbz      x0, L0367
L0307  ldrb     w8, [x0, #0x10]
L0308  cbnz     w8, L0359
L0309  cbz      x19, L0367
L0310  ldr      w9, [x19, #0xac]
L0311  ldr      x8, [x25, #0x10]
L0312  cmp      w9, #1
L0313  b.ne     L0334
L0314  cbz      x8, L0359
L0315  adrp     x19, ext_0001
L0316  adrp     x20, ext_0001
L0317  ldr      x19, [x19, #0xad8]
L0318  ldr      x20, [x20, #0xaf8]
L0319  mov      x0, xzr
L0320  bl       UISys::get_Mgr@M26000
L0321  ldr      x8, [x19]
L0322  mov      x19, x0
L0323  mov      x0, x8
L0324  bl       ext_0009
L0325  ldr      x2, [x20]
L0326  mov      x1, x25
L0327  mov      x3, xzr
L0328  mov      x21, x0
L0329  bl       ext_0020
L0330  cbz      x19, L0367
L0331  adrp     x8, ext_0001
L0332  ldr      x8, [x8, #0xb10]
L0333  b        L0353
L0334  cbz      x8, L0359
L0335  adrp     x19, ext_0001
L0336  adrp     x20, ext_0001
L0337  ldr      x19, [x19, #0xad0]
L0338  ldr      x20, [x20, #0xb00]
L0339  mov      x0, xzr
L0340  bl       UISys::get_Mgr@M26000
L0341  ldr      x8, [x19]
L0342  mov      x19, x0
L0343  mov      x0, x8
L0344  bl       ext_0009
L0345  ldr      x2, [x20]
L0346  mov      x1, x25
L0347  mov      x3, xzr
L0348  mov      x21, x0
L0349  bl       ext_0020
L0350  cbz      x19, L0367
L0351  adrp     x8, ext_0001
L0352  ldr      x8, [x8, #0xb08]
L0353  ldr      x4, [x8]
L0354  mov      w2, #1
L0355  mov      x0, x19
L0356  mov      x1, x21
L0357  mov      w3, wzr
L0358  bl       ext_0021
L0359  ldp      x29, x30, [sp, #0x60]
L0360  ldp      x20, x19, [sp, #0x50]
L0361  ldp      x22, x21, [sp, #0x40]
L0362  ldp      x24, x23, [sp, #0x30]
L0363  ldp      x26, x25, [sp, #0x20]
L0364  ldp      x28, x27, [sp, #0x10]
L0365  add      sp, sp, #0x70
L0366  ret
L0367  bl       ext_0022
L0368  bl       ext_0023

; 5673  C4Game.DrawCardNetMgr::ProcessDrawCardHero
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x19, ext_0000
L0007  adrp     x21, ext_0001
L0008  ldrb     w8, [x19, #0xafb]
L0009  ldr      x21, [x21, #0xa88]
L0010  mov      x20, x1
L0011  tbnz     w8, #0, L0077
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0xa90]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0003
L0016  ldr      x0, [x0, #0x3c0]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0003
L0019  ldr      x0, [x0, #0x4e0]
L0020  bl       ext_0002
L0021  adrp     x0, ext_0003
L0022  ldr      x0, [x0, #0x650]
L0023  bl       ext_0002
L0024  adrp     x0, ext_0004
L0025  ldr      x0, [x0, #0x910]
L0026  bl       ext_0002
L0027  adrp     x0, ext_0005
L0028  ldr      x0, [x0, #0xd60]
L0029  bl       ext_0002
L0030  adrp     x0, ext_0001
L0031  ldr      x0, [x0, #0xa98]
L0032  bl       ext_0002
L0033  adrp     x0, ext_0006
L0034  ldr      x0, [x0, #0xa58]
L0035  bl       ext_0002
L0036  adrp     x0, ext_0007
L0037  ldr      x0, [x0, #0x458]
L0038  bl       ext_0002
L0039  adrp     x0, ext_0006
L0040  ldr      x0, [x0, #0xe28]
L0041  bl       ext_0002
L0042  adrp     x0, ext_0006
L0043  ldr      x0, [x0, #0xa70]
L0044  bl       ext_0002
L0045  adrp     x0, ext_0008
L0046  ldr      x0, [x0, #0x978]
L0047  bl       ext_0002
L0048  adrp     x0, ext_0003
L0049  ldr      x0, [x0, #0x590]
L0050  bl       ext_0002
L0051  adrp     x0, ext_0009
L0052  ldr      x0, [x0, #0x118]
L0053  bl       ext_0002
L0054  adrp     x0, ext_0001
L0055  ldr      x0, [x0, #0xaa0]
L0056  bl       ext_0002
L0057  adrp     x0, ext_0001
L0058  ldr      x0, [x0, #0xaa8]
L0059  bl       ext_0002
L0060  adrp     x0, ext_0001
L0061  ldr      x0, [x0, #0xab0]
L0062  bl       ext_0002
L0063  adrp     x0, ext_0001
L0064  ldr      x0, [x0, #0xa88]
L0065  bl       ext_0002
L0066  adrp     x0, ext_0001
L0067  ldr      x0, [x0, #0xab8]
L0068  bl       ext_0002
L0069  adrp     x0, ext_0003
L0070  ldr      x0, [x0, #0x3d8]
L0071  bl       ext_0002
L0072  adrp     x0, ext_0003
L0073  ldr      x0, [x0, #0x508]
L0074  bl       ext_0002
L0075  mov      w8, #1
L0076  strb     w8, [x19, #0xafb]
L0077  ldr      x0, [x21]
L0078  bl       ext_0010
L0079  mov      x1, xzr
L0080  mov      x19, x0
L0081  bl       ext_0011
L0082  cbz      x19, L0402
L0083  stp      xzr, x20, [x19, #0x10]
L0084  cbz      x20, L0402
L0085  ldr      x8, [x20, #0x28]
L0086  cbz      x8, L0285
L0087  ldr      w8, [x8, #0x10]
L0088  cmp      w8, #1
L0089  b.lt     L0285
L0090  adrp     x22, ext_0006
L0091  ldr      x22, [x22, #0xa70]
L0092  adrp     x23, ext_0006
L0093  ldr      x0, [x22]
L0094  ldr      x23, [x23, #0xe28]
L0095  bl       ext_0010
L0096  ldr      x1, [x23]
L0097  mov      x20, x0
L0098  bl       ext_0012
L0099  ldr      x0, [x22]
L0100  bl       ext_0010
L0101  ldr      x1, [x23]
L0102  mov      x21, x0
L0103  bl       ext_0012
L0104  ldr      x0, [x22]
L0105  bl       ext_0010
L0106  ldr      x1, [x23]
L0107  mov      x22, x0
L0108  bl       ext_0012
L0109  ldr      x8, [x19, #0x18]
L0110  cbz      x8, L0402
L0111  ldr      x9, [x8, #0x28]
L0112  cbz      x9, L0402
L0113  ldr      w25, [x9, #0x10]
L0114  cmp      w25, #1
L0115  b.lt     L0267
L0116  adrp     x27, ext_0009
L0117  adrp     x28, ext_0006
L0118  adrp     x29, ext_0007
L0119  ldr      x27, [x27, #0x118]
L0120  ldr      x28, [x28, #0xa58]
L0121  ldr      x29, [x29, #0x458]
L0122  mov      w26, wzr
L0123  ldr      x8, [x8, #0x28]
L0124  cbz      x8, L0402
L0125  ldr      x8, [x8, #0x18]
L0126  cbz      x8, L0402
L0127  ldr      w9, [x8, #0x18]
L0128  cmp      w26, w9
L0129  b.hs     L0403
L0130  add      x8, x8, w26, sxtw #3
L0131  ldr      x8, [x8, #0x20]
L0132  cbz      x8, L0402
L0133  ldrb     w9, [x8, #0x14]
L0134  cbz      w9, L0141
L0135  add      w26, w26, #1
L0136  cmp      w25, w26
L0137  b.eq     L0267
L0138  ldr      x8, [x19, #0x18]
L0139  cbnz     x8, L0123
L0140  b        L0402
L0141  ldr      x0, [x27]
L0142  ldr      w23, [x8, #0x10]
L0143  bl       ext_0013
L0144  cbz      x0, L0402
L0145  mov      w1, w23
L0146  mov      x2, xzr
L0147  bl       HeroConfigMgr::GetHeroBaseConfig@M5040
L0148  cbz      x0, L0135
L0149  cbz      x20, L0402
L0150  ldr      w10, [x20, #0x1c]
L0151  ldr      x8, [x20, #0x10]
L0152  ldr      x9, [x28]
L0153  add      w10, w10, #1
L0154  str      w10, [x20, #0x1c]
L0155  cbz      x8, L0402
L0156  ldrsw    x10, [x20, #0x18]
L0157  ldr      w11, [x8, #0x18]
L0158  mov      x24, x0
L0159  cmp      w10, w11
L0160  b.hs     L0166
L0161  add      w9, w10, #1
L0162  add      x8, x8, x10, lsl #2
L0163  str      w9, [x20, #0x18]
L0164  str      w23, [x8, #0x20]
L0165  b        L0172
L0166  ldr      x8, [x9, #0x20]
L0167  mov      x0, x20
L0168  mov      w1, w23
L0169  ldr      x8, [x8, #0xc0]
L0170  ldr      x2, [x8, #0x70]
L0171  bl       ext_0014
L0172  ldr      w8, [x24, #0x84]
L0173  cmp      w8, #4
L0174  b.lo     L0202
L0175  cbz      x22, L0402
L0176  ldr      x2, [x29]
L0177  mov      x0, x22
L0178  mov      w1, w23
L0179  bl       ext_0015
L0180  tbnz     w0, #0, L0202
L0181  ldr      w10, [x22, #0x1c]
L0182  ldr      x8, [x22, #0x10]
L0183  ldr      x9, [x28]
L0184  add      w10, w10, #1
L0185  str      w10, [x22, #0x1c]
L0186  cbz      x8, L0402
L0187  ldrsw    x10, [x22, #0x18]
L0188  ldr      w11, [x8, #0x18]
L0189  cmp      w10, w11
L0190  b.hs     L0196
L0191  add      w9, w10, #1
L0192  add      x8, x8, x10, lsl #2
L0193  str      w9, [x22, #0x18]
L0194  str      w23, [x8, #0x20]
L0195  b        L0202
L0196  ldr      x8, [x9, #0x20]
L0197  mov      x0, x22
L0198  mov      w1, w23
L0199  ldr      x8, [x8, #0xc0]
L0200  ldr      x2, [x8, #0x70]
L0201  bl       ext_0014
L0202  adrp     x8, ext_0005
L0203  ldr      x8, [x8, #0xd60]
L0204  ldr      x0, [x8]
L0205  bl       ext_0016
L0206  cbz      x0, L0402
L0207  mov      w1, w23
L0208  mov      x2, xzr
L0209  bl       HeroPictureBookDataMgr::GetTuJianDataEntry@M7591
L0210  cbnz     x0, L0135
L0211  cbz      x22, L0402
L0212  ldr      x2, [x29]
L0213  mov      x0, x22
L0214  mov      w1, w23
L0215  bl       ext_0015
L0216  tbnz     w0, #0, L0239
L0217  ldr      w10, [x22, #0x1c]
L0218  ldr      x8, [x22, #0x10]
L0219  ldr      x9, [x28]
L0220  add      w10, w10, #1
L0221  str      w10, [x22, #0x1c]
L0222  cbz      x8, L0402
L0223  ldrsw    x10, [x22, #0x18]
L0224  ldr      w11, [x8, #0x18]
L0225  cmp      w10, w11
L0226  b.hs     L0233
L0227  add      w9, w10, #1
L0228  add      x8, x8, x10, lsl #2
L0229  str      w9, [x22, #0x18]
L0230  str      w23, [x8, #0x20]
L0231  cbnz     x21, L0240
L0232  b        L0402
L0233  ldr      x8, [x9, #0x20]
L0234  mov      x0, x22
L0235  mov      w1, w23
L0236  ldr      x8, [x8, #0xc0]
L0237  ldr      x2, [x8, #0x70]
L0238  bl       ext_0014
L0239  cbz      x21, L0402
L0240  ldr      x2, [x29]
L0241  mov      x0, x21
L0242  mov      w1, w23
L0243  bl       ext_0015
L0244  tbnz     w0, #0, L0135
L0245  ldr      w10, [x21, #0x1c]
L0246  ldr      x8, [x21, #0x10]
L0247  ldr      x9, [x28]
L0248  add      w10, w10, #1
L0249  str      w10, [x21, #0x1c]
L0250  cbz      x8, L0402
L0251  ldrsw    x10, [x21, #0x18]
L0252  ldr      w11, [x8, #0x18]
L0253  cmp      w10, w11
L0254  b.hs     L0260
L0255  add      w9, w10, #1
L0256  add      x8, x8, x10, lsl #2
L0257  str      w9, [x21, #0x18]
L0258  str      w23, [x8, #0x20]
L0259  b        L0135
L0260  ldr      x8, [x9, #0x20]
L0261  mov      x0, x21
L0262  mov      w1, w23
L0263  ldr      x8, [x8, #0xc0]
L0264  ldr      x2, [x8, #0x70]
L0265  bl       ext_0014
L0266  b        L0135
L0267  adrp     x8, ext_0001
L0268  ldr      x8, [x8, #0xa98]
L0269  ldr      x0, [x8]
L0270  bl       ext_0010
L0271  mov      x1, xzr
L0272  mov      x23, x0
L0273  bl       DrawCardDisplayHeroParam::.ctor@M46408
L0274  ldr      x8, [x19, #0x18]
L0275  cbz      x8, L0402
L0276  cbz      x23, L0402
L0277  ldr      x9, [x8, #0x28]
L0278  mov      w10, #1
L0279  stp      x22, x21, [x23, #0x28]
L0280  str      w10, [x23, #0x38]
L0281  stp      x9, x20, [x23, #0x18]
L0282  ldur     x8, [x8, #0x1c]
L0283  stur     x8, [x23, #0x3c]
L0284  str      x23, [x19, #0x10]
L0285  adrp     x8, ext_0003
L0286  ldr      x8, [x8, #0x590]
L0287  ldr      x0, [x8]
L0288  bl       ext_0013
L0289  ldr      x8, [x19, #0x18]
L0290  cbz      x8, L0402
L0291  cbz      x0, L0402
L0292  ldr      w1, [x8, #0x1c]
L0293  adrp     x20, ext_0008
L0294  ldr      x20, [x20, #0x978]
L0295  bl       DrawCardConfigMgr::GetBootyPoolConfig@M5624
L0296  ldr      x8, [x20]
L0297  mov      x20, x0
L0298  mov      x0, x8
L0299  bl       ext_0013
L0300  cbz      x0, L0402
L0301  adrp     x8, ext_0003
L0302  ldr      x8, [x8, #0x650]
L0303  adrp     x21, ext_0004
L0304  ldr      x1, [x8]
L0305  ldr      x21, [x21, #0x910]
L0306  bl       ext_0017
L0307  ldr      x8, [x21]
L0308  mov      x21, x0
L0309  mov      x0, x8
L0310  bl       ext_0016
L0311  cbz      x0, L0402
L0312  ldrb     w8, [x0, #0x10]
L0313  cbz      w8, L0321
L0314  ldp      x29, x30, [sp, #0x50]
L0315  ldp      x20, x19, [sp, #0x40]
L0316  ldp      x22, x21, [sp, #0x30]
L0317  ldp      x24, x23, [sp, #0x20]
L0318  ldp      x26, x25, [sp, #0x10]
L0319  ldp      x28, x27, [sp], #0x60
L0320  ret
L0321  cbz      x20, L0402
L0322  ldr      w8, [x20, #0x18]
L0323  cmp      w8, #2
L0324  b.eq     L0352
L0325  cmp      w8, #1
L0326  b.ne     L0314
L0327  cbz      x21, L0402
L0328  ldr      w9, [x21, #0x18]
L0329  ldr      x8, [x19, #0x10]
L0330  cmp      w9, #1
L0331  b.ne     L0371
L0332  cbz      x8, L0314
L0333  adrp     x20, ext_0003
L0334  adrp     x21, ext_0001
L0335  ldr      x20, [x20, #0x3c0]
L0336  ldr      x21, [x21, #0xaa0]
L0337  mov      x0, xzr
L0338  bl       UISys::get_Mgr@M26000
L0339  ldr      x8, [x20]
L0340  mov      x20, x0
L0341  mov      x0, x8
L0342  bl       ext_0010
L0343  ldr      x2, [x21]
L0344  mov      x1, x19
L0345  mov      x3, xzr
L0346  mov      x21, x0
L0347  bl       ext_0018
L0348  cbz      x20, L0402
L0349  adrp     x8, ext_0003
L0350  ldr      x8, [x8, #0x3d8]
L0351  b        L0390
L0352  adrp     x20, ext_0003
L0353  adrp     x21, ext_0001
L0354  ldr      x20, [x20, #0x4e0]
L0355  ldr      x21, [x21, #0xab0]
L0356  mov      x0, xzr
L0357  bl       UISys::get_Mgr@M26000
L0358  ldr      x8, [x20]
L0359  mov      x20, x0
L0360  mov      x0, x8
L0361  bl       ext_0010
L0362  ldr      x2, [x21]
L0363  mov      x1, x19
L0364  mov      x3, xzr
L0365  mov      x21, x0
L0366  bl       ext_0018
L0367  cbz      x20, L0402
L0368  adrp     x8, ext_0003
L0369  ldr      x8, [x8, #0x508]
L0370  b        L0390
L0371  cbz      x8, L0314
L0372  adrp     x20, ext_0001
L0373  adrp     x21, ext_0001
L0374  ldr      x20, [x20, #0xa90]
L0375  ldr      x21, [x21, #0xaa8]
L0376  mov      x0, xzr
L0377  bl       UISys::get_Mgr@M26000
L0378  ldr      x8, [x20]
L0379  mov      x20, x0
L0380  mov      x0, x8
L0381  bl       ext_0010
L0382  ldr      x2, [x21]
L0383  mov      x1, x19
L0384  mov      x3, xzr
L0385  mov      x21, x0
L0386  bl       ext_0018
L0387  cbz      x20, L0402
L0388  adrp     x8, ext_0001
L0389  ldr      x8, [x8, #0xab8]
L0390  ldr      x4, [x8]
L0391  mov      x0, x20
L0392  mov      x1, x21
L0393  ldp      x29, x30, [sp, #0x50]
L0394  ldp      x20, x19, [sp, #0x40]
L0395  ldp      x22, x21, [sp, #0x30]
L0396  ldp      x24, x23, [sp, #0x20]
L0397  ldp      x26, x25, [sp, #0x10]
L0398  mov      w2, #1
L0399  mov      w3, wzr
L0400  ldp      x28, x27, [sp], #0x60
L0401  b        ext_0019
L0402  bl       ext_0020
L0403  bl       ext_0021
