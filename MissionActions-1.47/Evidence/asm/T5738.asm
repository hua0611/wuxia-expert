; 49149  C4Game.MainTourUI::OnClickAdBtn
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x19, ext_0000
L0004  adrp     x20, ext_0001
L0005  ldrb     w8, [x19, #0x18a]
L0006  ldr      x20, [x20, #0x948]
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_0002
L0009  ldr      x0, [x0, #0xb80]
L0010  bl       ext_0003
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0x948]
L0013  bl       ext_0003
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0x9e0]
L0016  bl       ext_0003
L0017  mov      w8, #1
L0018  strb     w8, [x19, #0x18a]
L0019  ldr      x0, [x20]
L0020  str      wzr, [sp, #0xc]
L0021  bl       ext_0004
L0022  cbz      x0, L0079
L0023  mov      w1, #3
L0024  mov      x2, xzr
L0025  mov      w21, #3
L0026  bl       AdDataMgr::GetAdCanWatchNum@M2790
L0027  cmp      w0, #0
L0028  b.le     L0062
L0029  adrp     x8, ext_0002
L0030  ldr      x8, [x8, #0xb80]
L0031  ldr      x0, [x8]
L0032  bl       ext_0005
L0033  mov      x1, xzr
L0034  mov      x19, x0
L0035  bl       ext_0006
L0036  add      x0, sp, #0xc
L0037  mov      x1, xzr
L0038  str      w21, [sp, #0xc]
L0039  bl       ext_0007
L0040  cbz      x19, L0079
L0041  adrp     x8, ext_0001
L0042  ldr      x8, [x8, #0x9e0]
L0043  mov      x2, x0
L0044  mov      x0, x19
L0045  mov      x3, xzr
L0046  ldr      x1, [x8]
L0047  bl       ext_0008
L0048  mov      x0, x19
L0049  mov      x1, xzr
L0050  bl       ext_0009
L0051  ldr      x8, [x20]
L0052  mov      x19, x0
L0053  mov      x0, x8
L0054  bl       ext_0004
L0055  cbz      x0, L0079
L0056  mov      w1, #3
L0057  mov      x2, x19
L0058  mov      w3, wzr
L0059  mov      x4, xzr
L0060  bl       AdDataMgr::ShowAd@M2767
L0061  b        L0075
L0062  mov      x0, xzr
L0063  bl       ext_0010
L0064  mov      w19, w0
L0065  mov      x0, xzr
L0066  bl       UISys::get_Mgr@M26000
L0067  cbz      x0, L0079
L0068  tbz      w19, #0, L0071
L0069  mov      w1, #0x3be6
L0070  b        L0072
L0071  mov      w1, #0x1606
L0072  movk     w1, #0x141, lsl #16
L0073  mov      x2, xzr
L0074  bl       UIManager::ShowTipMsg@M307
L0075  ldp      x19, x30, [sp, #0x20]
L0076  ldp      x21, x20, [sp, #0x10]
L0077  add      sp, sp, #0x30
L0078  ret
L0079  bl       ext_0011

; 49151  C4Game.MainTourUI::OnClickTourBtn
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0x18b]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0029
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0xd8]
L0008  bl       ext_0002
L0009  adrp     x0, ext_0003
L0010  ldr      x0, [x0, #0x148]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0004
L0013  ldr      x0, [x0, #0xc68]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0005
L0016  ldr      x0, [x0, #0xd78]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0001
L0019  ldr      x0, [x0, #0x5e0]
L0020  bl       ext_0002
L0021  adrp     x0, ext_0005
L0022  ldr      x0, [x0, #0xd80]
L0023  bl       ext_0002
L0024  adrp     x0, ext_0001
L0025  ldr      x0, [x0, #0x108]
L0026  bl       ext_0002
L0027  mov      w8, #1
L0028  strb     w8, [x20, #0x18b]
L0029  ldrb     w8, [x19, #0x224]
L0030  cbz      w8, L0099
L0031  adrp     x8, ext_0001
L0032  ldr      x8, [x8, #0xd8]
L0033  ldr      x0, [x8]
L0034  bl       ext_0006
L0035  cbz      x0, L0140
L0036  ldr      x20, [x0, #0x48]
L0037  cbz      x20, L0114
L0038  mov      w1, #1
L0039  mov      x0, x20
L0040  mov      x2, xzr
L0041  bl       PlayerData::GetMoney@M9474
L0042  ldrsw    x8, [x19, #0x204]
L0043  mov      w9, w0
L0044  cmp      x9, x8
L0045  b.ge     L0117
L0046  adrp     x8, ext_0003
L0047  ldr      x8, [x8, #0x148]
L0048  ldr      x0, [x8]
L0049  bl       ext_0007
L0050  cbz      x0, L0140
L0051  adrp     x19, ext_0001
L0052  ldr      x19, [x19, #0x108]
L0053  mov      w1, #6
L0054  mov      x2, xzr
L0055  bl       VIPDataMgr::GetVIPIntAddition@M12326
L0056  ldr      x8, [x19]
L0057  mov      w19, w0
L0058  mov      x0, x8
L0059  bl       ext_0008
L0060  cbz      x0, L0140
L0061  mov      w1, #0x6b
L0062  mov      x2, xzr
L0063  bl       ParamConfigMgr::GetIntParam@M5216
L0064  ldr      w8, [x20, #0x1b0]
L0065  add      w9, w0, w19
L0066  sub      w8, w9, w8
L0067  cmp      w8, #1
L0068  b.lt     L0126
L0069  adrp     x8, ext_0001
L0070  ldr      x8, [x8, #0x5e0]
L0071  adrp     x19, ext_0005
L0072  ldr      x0, [x8]
L0073  ldr      w8, [x0, #0xe0]
L0074  ldr      x19, [x19, #0xd78]
L0075  cbnz     w8, L0077
L0076  bl       ext_0009
L0077  ldr      x0, [x19]
L0078  bl       ext_0010
L0079  cbz      x0, L0140
L0080  adrp     x10, ext_0005
L0081  ldr      x8, [x0]
L0082  ldr      x10, [x10, #0xd80]
L0083  mov      x19, x0
L0084  ldrh     w9, [x8, #0x12e]
L0085  ldr      x1, [x10]
L0086  cbz      x9, L0095
L0087  ldr      x10, [x8, #0xb0]
L0088  add      x10, x10, #8
L0089  ldur     x11, [x10, #-8]
L0090  cmp      x11, x1
L0091  b.eq     L0132
L0092  subs     x9, x9, #1
L0093  add      x10, x10, #0x10
L0094  b.ne     L0089
L0095  mov      x0, x19
L0096  mov      w2, wzr
L0097  bl       ext_0011
L0098  b        L0135
L0099  mov      x0, xzr
L0100  bl       UISys::get_Mgr@M26000
L0101  mov      w8, #0xf81
L0102  movk     w8, #0x141, lsl #16
L0103  mov      x19, x0
L0104  add      w0, w8, #0x6ce
L0105  mov      x1, xzr
L0106  bl       G::R@M201
L0107  cbz      x19, L0140
L0108  mov      x1, x0
L0109  mov      x0, x19
L0110  ldp      x19, x30, [sp, #0x10]
L0111  mov      x2, xzr
L0112  ldr      x20, [sp], #0x20
L0113  b        UIManager::ShowTipMsg@M311
L0114  ldp      x19, x30, [sp, #0x10]
L0115  ldr      x20, [sp], #0x20
L0116  ret
L0117  adrp     x8, ext_0004
L0118  ldr      x8, [x8, #0xc68]
L0119  ldr      x0, [x8]
L0120  bl       ext_0007
L0121  cbz      x0, L0140
L0122  ldp      x19, x30, [sp, #0x10]
L0123  mov      x1, xzr
L0124  ldr      x20, [sp], #0x20
L0125  b        TourNetMgr::DrawQuickTourBootyReq@M11879
L0126  mov      x0, xzr
L0127  bl       UISys::get_Mgr@M26000
L0128  mov      x19, x0
L0129  mov      w0, #0xf81
L0130  movk     w0, #0x141, lsl #16
L0131  b        L0105
L0132  ldrsw    x9, [x10]
L0133  add      x8, x8, x9, lsl #4
L0134  add      x0, x8, #0x138
L0135  ldp      x2, x1, [x0]
L0136  mov      x0, x19
L0137  ldp      x19, x30, [sp, #0x10]
L0138  ldr      x20, [sp], #0x20
L0139  br       x2
L0140  bl       ext_0012

; 49152  C4Game.MainTourUI::OnClickReceiveBtn
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0x18c]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0xc68]
L0008  bl       ext_0002
L0009  adrp     x0, ext_0003
L0010  ldr      x0, [x0, #0x4e0]
L0011  bl       ext_0002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0x18c]
L0014  ldr      x8, [x19, #0x1f8]
L0015  cbz      x8, L0041
L0016  ldr      w8, [x8, #0x18]
L0017  cbz      w8, L0027
L0018  adrp     x8, ext_0001
L0019  ldr      x8, [x8, #0xc68]
L0020  ldr      x0, [x8]
L0021  bl       ext_0004
L0022  cbz      x0, L0041
L0023  ldp      x19, x30, [sp, #0x10]
L0024  mov      x1, xzr
L0025  ldr      x20, [sp], #0x20
L0026  b        TourNetMgr::DrawHangTourBootyReq@M11881
L0027  mov      x0, xzr
L0028  bl       UISys::get_Mgr@M26000
L0029  mov      x19, x0
L0030  mov      w0, #0xf82
L0031  movk     w0, #0x141, lsl #16
L0032  mov      x1, xzr
L0033  bl       G::R@M201
L0034  cbz      x19, L0041
L0035  mov      x1, x0
L0036  mov      x0, x19
L0037  ldp      x19, x30, [sp, #0x10]
L0038  mov      x2, xzr
L0039  ldr      x20, [sp], #0x20
L0040  b        UIManager::ShowTipMsg@M311
L0041  bl       ext_0005

; 49158  C4Game.MainTourUI::OnCreate
L0000  sub      sp, sp, #0x70
L0001  stp      x28, x27, [sp, #0x10]
L0002  stp      x26, x25, [sp, #0x20]
L0003  stp      x24, x23, [sp, #0x30]
L0004  stp      x22, x21, [sp, #0x40]
L0005  stp      x20, x19, [sp, #0x50]
L0006  stp      x29, x30, [sp, #0x60]
L0007  adrp     x22, ext_0000
L0008  adrp     x21, ext_0001
L0009  adrp     x20, ext_0002
L0010  ldrb     w8, [x22, #0x18e]
L0011  ldr      x21, [x21, #0x840]
L0012  ldr      x20, [x20, #0xaf8]
L0013  mov      x19, x0
L0014  tbnz     w8, #0, L0068
L0015  adrp     x0, ext_0003
L0016  ldr      x0, [x0, #0x318]
L0017  bl       ext_0004
L0018  adrp     x0, ext_0005
L0019  ldr      x0, [x0, #0xd8]
L0020  bl       ext_0004
L0021  adrp     x0, ext_0001
L0022  ldr      x0, [x0, #0x148]
L0023  bl       ext_0004
L0024  adrp     x0, ext_0006
L0025  ldr      x0, [x0, #0xcc8]
L0026  bl       ext_0004
L0027  adrp     x0, ext_0002
L0028  ldr      x0, [x0, #0xaf8]
L0029  bl       ext_0004
L0030  adrp     x0, ext_0001
L0031  ldr      x0, [x0, #0xb60]
L0032  bl       ext_0004
L0033  adrp     x0, ext_0007
L0034  ldr      x0, [x0, #0xbf0]
L0035  bl       ext_0004
L0036  adrp     x0, ext_0007
L0037  ldr      x0, [x0, #0xb58]
L0038  bl       ext_0004
L0039  adrp     x0, ext_0003
L0040  ldr      x0, [x0, #0x110]
L0041  bl       ext_0004
L0042  adrp     x0, ext_0005
L0043  ldr      x0, [x0, #0x110]
L0044  bl       ext_0004
L0045  adrp     x0, ext_0001
L0046  ldr      x0, [x0, #0x838]
L0047  bl       ext_0004
L0048  adrp     x0, ext_0005
L0049  ldr      x0, [x0, #0x108]
L0050  bl       ext_0004
L0051  adrp     x0, ext_0005
L0052  ldr      x0, [x0, #0x640]
L0053  bl       ext_0004
L0054  adrp     x0, ext_0002
L0055  ldr      x0, [x0, #0xd8]
L0056  bl       ext_0004
L0057  adrp     x0, ext_0001
L0058  ldr      x0, [x0, #0x840]
L0059  bl       ext_0004
L0060  adrp     x0, ext_0001
L0061  ldr      x0, [x0, #0x158]
L0062  bl       ext_0004
L0063  adrp     x0, ext_0008
L0064  ldr      x0, [x0, #0xae0]
L0065  bl       ext_0004
L0066  mov      w8, #1
L0067  strb     w8, [x22, #0x18e]
L0068  ldr      x1, [x19, #0x1c0]
L0069  ldr      x3, [x21]
L0070  mov      w2, #1
L0071  mov      x0, x19
L0072  bl       ext_0009
L0073  str      x0, [x19, #0x218]
L0074  ldr      x0, [x20]
L0075  bl       ext_0010
L0076  cbz      x0, L0516
L0077  mov      w1, #0x50
L0078  mov      x2, xzr
L0079  bl       RedNoteMgr::GetRedNoteItem@M19514
L0080  ldr      x8, [x19, #0x218]
L0081  cbz      x8, L0516
L0082  adrp     x20, ext_0005
L0083  ldr      x20, [x20, #0xd8]
L0084  mov      x1, x0
L0085  mov      x0, x8
L0086  mov      w2, wzr
L0087  mov      x3, xzr
L0088  bl       RedNoteIcon::Bind@M31153
L0089  ldr      x0, [x20]
L0090  bl       ext_0011
L0091  cbz      x0, L0516
L0092  ldr      x0, [x0, #0x48]
L0093  cbz      x0, L0508
L0094  adrp     x20, ext_0002
L0095  ldr      x20, [x20, #0xd8]
L0096  mov      w1, #1
L0097  mov      w2, #1
L0098  mov      x3, xzr
L0099  bl       PlayerData::GetMaxClearanceLevelID@M9477
L0100  ldr      x8, [x20]
L0101  mov      w20, w0
L0102  mov      x0, x8
L0103  bl       ext_0012
L0104  cbz      x0, L0516
L0105  mov      w1, w20
L0106  mov      x2, xzr
L0107  bl       LevelCfgMgr::GetLevelBaseCfg@M2152
L0108  cbz      x0, L0508
L0109  adrp     x21, ext_0005
L0110  ldr      x21, [x21, #0x108]
L0111  mov      x20, x0
L0112  mov      x0, x19
L0113  bl       MainTourUI::RefreshModel@M49159
L0114  ldr      w8, [x20, #0xb8]
L0115  str      w8, [x19, #0x204]
L0116  ldr      x0, [x21]
L0117  bl       ext_0012
L0118  cbz      x0, L0516
L0119  adrp     x21, ext_0007
L0120  adrp     x22, ext_0008
L0121  ldr      x21, [x21, #0xbf0]
L0122  ldr      x22, [x22, #0xae0]
L0123  mov      w1, #0x6e
L0124  mov      x2, xzr
L0125  bl       ParamConfigMgr::GetIntParam@M5216
L0126  str      w0, [x19, #0x1ec]
L0127  ldr      w8, [x19, #0x204]
L0128  ldr      x0, [x21]
L0129  ldr      x20, [x19, #0x1b0]
L0130  add      x1, sp, #0xc
L0131  str      w8, [sp, #0xc]
L0132  bl       ext_0013
L0133  ldr      x8, [x22]
L0134  mov      x1, x0
L0135  mov      x2, xzr
L0136  mov      x0, x8
L0137  bl       ext_0014
L0138  cbz      x20, L0516
L0139  ldr      x8, [x20]
L0140  adrp     x21, ext_0001
L0141  adrp     x22, ext_0001
L0142  mov      x1, x0
L0143  ldr      x9, [x8, #0x5e8]
L0144  ldr      x2, [x8, #0x5f0]
L0145  ldr      x21, [x21, #0x148]
L0146  ldr      x22, [x22, #0xb60]
L0147  mov      x0, x20
L0148  blr      x9
L0149  mov      x0, x19
L0150  bl       MainTourUI::RefreshQuickTourCnt@M49163
L0151  ldr      x0, [x21]
L0152  bl       ext_0010
L0153  ldr      x0, [x22]
L0154  bl       ext_0010
L0155  cbz      x0, L0516
L0156  adrp     x21, ext_0003
L0157  ldr      x21, [x21, #0x110]
L0158  mov      w1, #3
L0159  mov      x2, xzr
L0160  bl       PrivilegeDataMgr::GetPrivilegeUIntVal@M9531
L0161  ldr      w8, [x19, #0x1ec]
L0162  mov      w9, #0x45610000
L0163  ldr      x20, [x19, #0x100]
L0164  fmov     s1, w9
L0165  add      w8, w8, w0
L0166  str      w8, [x19, #0x1ec]
L0167  ldr      x0, [x21]
L0168  scvtf    s0, w8
L0169  fdiv     s0, s0, s1
L0170  add      x1, sp, #8
L0171  str      s0, [sp, #8]
L0172  bl       ext_0013
L0173  mov      x1, x0
L0174  mov      w0, #0x1590
L0175  movk     w0, #0x141, lsl #16
L0176  mov      x2, xzr
L0177  bl       G::R@M202
L0178  cbz      x20, L0516
L0179  ldr      x8, [x20]
L0180  adrp     x21, ext_0005
L0181  mov      x1, x0
L0182  mov      x0, x20
L0183  ldr      x9, [x8, #0x5e8]
L0184  ldr      x2, [x8, #0x5f0]
L0185  ldr      x21, [x21, #0x110]
L0186  blr      x9
L0187  ldr      x0, [x21]
L0188  bl       ext_0012
L0189  cbz      x0, L0516
L0190  mov      w1, #4
L0191  mov      x2, xzr
L0192  mov      x20, x0
L0193  bl       ItemConfigMgr::GetCurrencyTypeCfg@M5129
L0194  ldr      x8, [x19, #0x110]
L0195  cbz      x8, L0516
L0196  adrp     x26, ext_0005
L0197  ldr      x26, [x26, #0x640]
L0198  mov      w22, #0x329b
L0199  mov      x21, x0
L0200  movk     w22, #0x141, lsl #16
L0201  cbz      x0, L0432
L0202  adrp     x27, ext_0001
L0203  ldr      x27, [x27, #0x838]
L0204  mov      w1, #1
L0205  mov      x0, x8
L0206  mov      x2, xzr
L0207  bl       ext_0015
L0208  ldr      x0, [x27]
L0209  bl       ext_0012
L0210  cbz      x0, L0516
L0211  ldr      x2, [x21, #0x28]
L0212  ldr      x1, [x19, #0x118]
L0213  adrp     x29, ext_0006
L0214  ldr      x29, [x29, #0xcc8]
L0215  mov      w3, wzr
L0216  mov      x4, xzr
L0217  bl       UISpriteHelper::SetSprite@M222
L0218  ldr      x0, [x29]
L0219  bl       ext_0010
L0220  cbz      x0, L0516
L0221  adrp     x28, ext_0007
L0222  ldr      x28, [x28, #0xb58]
L0223  mov      w1, #4
L0224  mov      x2, xzr
L0225  bl       TourDataMgr::GetBaseTourBootyValueByAwardItemType@M11870
L0226  ldr      x8, [x26]
L0227  ldr      x21, [x19, #0x120]
L0228  mov      w24, w0
L0229  mov      x0, x8
L0230  bl       ext_0012
L0231  ldr      x8, [x28]
L0232  mov      x22, x0
L0233  mov      w1, #1
L0234  mov      x0, x8
L0235  bl       ext_0016
L0236  ldr      x8, [x26]
L0237  mov      x23, x0
L0238  mov      x0, x8
L0239  bl       ext_0012
L0240  cbz      x0, L0516
L0241  adrp     x25, ext_0001
L0242  ldr      x25, [x25, #0x158]
L0243  mov      w1, w24
L0244  mov      x3, xzr
L0245  ldr      x2, [x25]
L0246  bl       TextConfigMgr::Numdispose@M19666
L0247  cbz      x23, L0516
L0248  mov      x24, x0
L0249  cbz      x0, L0255
L0250  ldr      x8, [x23]
L0251  mov      x0, x24
L0252  ldr      x1, [x8, #0x40]
L0253  bl       ext_0017
L0254  cbz      x0, L0518
L0255  ldr      w8, [x23, #0x18]
L0256  cbz      w8, L0517
L0257  str      x24, [x23, #0x20]
L0258  cbz      x22, L0516
L0259  mov      w1, #0x329b
L0260  movk     w1, #0x141, lsl #16
L0261  mov      x0, x22
L0262  mov      x2, x23
L0263  mov      x3, xzr
L0264  bl       TextConfigMgr::GetText@M19654
L0265  cbz      x21, L0516
L0266  ldr      x8, [x21]
L0267  mov      x1, x0
L0268  mov      x0, x21
L0269  ldr      x9, [x8, #0x5e8]
L0270  ldr      x2, [x8, #0x5f0]
L0271  blr      x9
L0272  mov      w1, #2
L0273  mov      x0, x20
L0274  mov      x2, xzr
L0275  bl       ItemConfigMgr::GetCurrencyTypeCfg@M5129
L0276  ldr      x8, [x19, #0x128]
L0277  cbz      x8, L0516
L0278  cmp      x0, #0
L0279  mov      x21, x0
L0280  cset     w1, ne
L0281  mov      x0, x8
L0282  mov      x2, xzr
L0283  bl       ext_0015
L0284  ldr      x0, [x27]
L0285  bl       ext_0012
L0286  cbz      x21, L0516
L0287  cbz      x0, L0516
L0288  ldr      x1, [x19, #0x130]
L0289  ldr      x2, [x21, #0x28]
L0290  mov      w3, wzr
L0291  mov      x4, xzr
L0292  bl       UISpriteHelper::SetSprite@M222
L0293  ldr      x0, [x29]
L0294  bl       ext_0010
L0295  cbz      x0, L0516
L0296  mov      w1, #2
L0297  mov      x2, xzr
L0298  bl       TourDataMgr::GetBaseTourBootyValueByAwardItemType@M11870
L0299  ldr      x8, [x26]
L0300  ldr      x21, [x19, #0x138]
L0301  mov      w24, w0
L0302  mov      x0, x8
L0303  bl       ext_0012
L0304  ldr      x8, [x28]
L0305  mov      x22, x0
L0306  mov      w1, #1
L0307  mov      x0, x8
L0308  bl       ext_0016
L0309  ldr      x8, [x26]
L0310  mov      x23, x0
L0311  mov      x0, x8
L0312  bl       ext_0012
L0313  cbz      x0, L0516
L0314  ldr      x2, [x25]
L0315  mov      w1, w24
L0316  mov      x3, xzr
L0317  bl       TextConfigMgr::Numdispose@M19666
L0318  cbz      x23, L0516
L0319  mov      x24, x0
L0320  cbz      x0, L0326
L0321  ldr      x8, [x23]
L0322  mov      x0, x24
L0323  ldr      x1, [x8, #0x40]
L0324  bl       ext_0017
L0325  cbz      x0, L0518
L0326  ldr      w8, [x23, #0x18]
L0327  cbz      w8, L0517
L0328  str      x24, [x23, #0x20]
L0329  cbz      x22, L0516
L0330  mov      w1, #0x329b
L0331  movk     w1, #0x141, lsl #16
L0332  mov      x0, x22
L0333  mov      x2, x23
L0334  mov      x3, xzr
L0335  bl       TextConfigMgr::GetText@M19654
L0336  cbz      x21, L0516
L0337  ldr      x8, [x21]
L0338  mov      x1, x0
L0339  mov      x0, x21
L0340  ldr      x9, [x8, #0x5e8]
L0341  ldr      x2, [x8, #0x5f0]
L0342  blr      x9
L0343  mov      w1, #0xa
L0344  mov      x0, x20
L0345  mov      x2, xzr
L0346  bl       ItemConfigMgr::GetCurrencyTypeCfg@M5129
L0347  ldr      x8, [x19, #0x140]
L0348  cbz      x8, L0516
L0349  cmp      x0, #0
L0350  mov      x21, x0
L0351  cset     w1, ne
L0352  mov      x0, x8
L0353  mov      x2, xzr
L0354  bl       ext_0015
L0355  ldr      x0, [x27]
L0356  bl       ext_0012
L0357  cbz      x21, L0516
L0358  cbz      x0, L0516
L0359  ldr      x1, [x19, #0x148]
L0360  ldr      x2, [x21, #0x28]
L0361  mov      w3, wzr
L0362  mov      x4, xzr
L0363  bl       UISpriteHelper::SetSprite@M222
L0364  ldr      x0, [x29]
L0365  bl       ext_0010
L0366  cbz      x0, L0516
L0367  mov      w1, #0xf
L0368  mov      x2, xzr
L0369  bl       TourDataMgr::GetBaseTourBootyValueByAwardItemType@M11870
L0370  ldr      x8, [x26]
L0371  ldr      x21, [x19, #0x150]
L0372  mov      w24, w0
L0373  mov      x0, x8
L0374  bl       ext_0012
L0375  ldr      x8, [x28]
L0376  mov      x22, x0
L0377  mov      w1, #1
L0378  mov      x0, x8
L0379  bl       ext_0016
L0380  ldr      x8, [x26]
L0381  mov      x23, x0
L0382  mov      x0, x8
L0383  bl       ext_0012
L0384  cbz      x0, L0516
L0385  ldr      x2, [x25]
L0386  mov      w1, w24
L0387  mov      x3, xzr
L0388  bl       TextConfigMgr::Numdispose@M19666
L0389  cbz      x23, L0516
L0390  mov      x24, x0
L0391  cbz      x0, L0397
L0392  ldr      x8, [x23]
L0393  mov      x0, x24
L0394  ldr      x1, [x8, #0x40]
L0395  bl       ext_0017
L0396  cbz      x0, L0518
L0397  ldr      w8, [x23, #0x18]
L0398  cbz      w8, L0517
L0399  str      x24, [x23, #0x20]
L0400  cbz      x22, L0516
L0401  mov      w1, #0x329b
L0402  movk     w1, #0x141, lsl #16
L0403  mov      x0, x22
L0404  mov      x2, x23
L0405  mov      x3, xzr
L0406  bl       TextConfigMgr::GetText@M19654
L0407  cbz      x21, L0516
L0408  ldr      x8, [x21]
L0409  mov      x1, x0
L0410  mov      x0, x21
L0411  ldr      x9, [x8, #0x5e8]
L0412  ldr      x2, [x8, #0x5f0]
L0413  blr      x9
L0414  mov      w1, #1
L0415  mov      x0, x20
L0416  mov      x2, xzr
L0417  bl       ItemConfigMgr::GetCurrencyTypeCfg@M5129
L0418  ldr      x8, [x27]
L0419  mov      x20, x0
L0420  mov      x0, x8
L0421  bl       ext_0012
L0422  mov      w22, #0x329b
L0423  movk     w22, #0x141, lsl #16
L0424  cbz      x20, L0516
L0425  cbz      x0, L0516
L0426  ldr      x1, [x19, #0x1a8]
L0427  ldr      x2, [x20, #0x28]
L0428  mov      w3, wzr
L0429  mov      x4, xzr
L0430  bl       UISpriteHelper::SetSprite@M222
L0431  b        L0436
L0432  mov      x0, x8
L0433  mov      w1, wzr
L0434  mov      x2, xzr
L0435  bl       ext_0015
L0436  adrp     x8, ext_0003
L0437  ldr      x8, [x8, #0x318]
L0438  ldr      x8, [x8]
L0439  ldr      x8, [x8, #0xb8]
L0440  ldr      w8, [x8, #0x2c]
L0441  cmp      w8, #6
L0442  b.ne     L0473
L0443  ldr      x0, [x19, #0x120]
L0444  cbz      x0, L0516
L0445  mov      w1, #0x12
L0446  mov      x2, xzr
L0447  bl       ext_0018
L0448  ldr      x0, [x19, #0x120]
L0449  cbz      x0, L0516
L0450  mov      w1, #0x12
L0451  mov      x2, xzr
L0452  bl       ext_0019
L0453  ldr      x0, [x19, #0x138]
L0454  cbz      x0, L0516
L0455  mov      w1, #0x12
L0456  mov      x2, xzr
L0457  bl       ext_0018
L0458  ldr      x0, [x19, #0x138]
L0459  cbz      x0, L0516
L0460  mov      w1, #0x12
L0461  mov      x2, xzr
L0462  bl       ext_0019
L0463  ldr      x0, [x19, #0x150]
L0464  cbz      x0, L0516
L0465  mov      w1, #0x12
L0466  mov      x2, xzr
L0467  bl       ext_0018
L0468  ldr      x0, [x19, #0x150]
L0469  cbz      x0, L0516
L0470  mov      w1, #0x12
L0471  mov      x2, xzr
L0472  bl       ext_0019
L0473  mov      x0, x19
L0474  bl       MainTourUI::RefreshTourInfo@M49164
L0475  mov      x0, x19
L0476  bl       MainTourUI::RefreshAD@M49161
L0477  mov      x0, x19
L0478  bl       MainTourUI::InitMoveBgInfo@M49167
L0479  ldr      x0, [x19, #0x1d0]
L0480  cbz      x0, L0516
L0481  mov      x1, xzr
L0482  bl       ext_0020
L0483  cbz      x0, L0516
L0484  mov      w1, wzr
L0485  mov      x2, xzr
L0486  bl       ext_0015
L0487  mov      x0, xzr
L0488  bl       ext_0021
L0489  ldr      x8, [x26]
L0490  ldr      x19, [x19, #0x1e0]
L0491  mov      w20, w0
L0492  mov      x0, x8
L0493  bl       ext_0012
L0494  cbz      x0, L0516
L0495  tbz      w20, #0, L0498
L0496  add      w1, w22, #0x94d
L0497  b        L0499
L0498  add      w1, w22, #0x113
L0499  mov      x2, xzr
L0500  bl       TextConfigMgr::GetText@M19652
L0501  cbz      x19, L0516
L0502  ldr      x8, [x19]
L0503  mov      x1, x0
L0504  mov      x0, x19
L0505  ldr      x9, [x8, #0x5e8]
L0506  ldr      x2, [x8, #0x5f0]
L0507  blr      x9
L0508  ldp      x29, x30, [sp, #0x60]
L0509  ldp      x20, x19, [sp, #0x50]
L0510  ldp      x22, x21, [sp, #0x40]
L0511  ldp      x24, x23, [sp, #0x30]
L0512  ldp      x26, x25, [sp, #0x20]
L0513  ldp      x28, x27, [sp, #0x10]
L0514  add      sp, sp, #0x70
L0515  ret
L0516  bl       ext_0022
L0517  bl       ext_0023
L0518  bl       ext_0024
L0519  mov      x1, xzr
L0520  bl       ext_0025

; 49163  C4Game.MainTourUI::RefreshQuickTourCnt
L0000  sub      sp, sp, #0x80
L0001  stp      d11, d10, [sp, #0x10]
L0002  stp      d9, d8, [sp, #0x20]
L0003  stp      x27, x26, [sp, #0x30]
L0004  stp      x25, x24, [sp, #0x40]
L0005  stp      x23, x22, [sp, #0x50]
L0006  stp      x21, x20, [sp, #0x60]
L0007  stp      x19, x30, [sp, #0x70]
L0008  adrp     x20, ext_0000
L0009  adrp     x21, ext_0001
L0010  ldrb     w8, [x20, #0x193]
L0011  ldr      x21, [x21, #0x108]
L0012  mov      x19, x0
L0013  tbnz     w8, #0, L0055
L0014  adrp     x0, ext_0002
L0015  ldr      x0, [x0, #0xd98]
L0016  bl       ext_0003
L0017  adrp     x0, ext_0004
L0018  ldr      x0, [x0, #0xcc8]
L0019  bl       ext_0003
L0020  adrp     x0, ext_0005
L0021  ldr      x0, [x0, #0xb60]
L0022  bl       ext_0003
L0023  adrp     x0, ext_0006
L0024  ldr      x0, [x0, #0xbf0]
L0025  bl       ext_0003
L0026  adrp     x0, ext_0007
L0027  ldr      x0, [x0, #0x40]
L0028  bl       ext_0003
L0029  adrp     x0, ext_0006
L0030  ldr      x0, [x0, #0xf90]
L0031  bl       ext_0003
L0032  adrp     x0, ext_0005
L0033  ldr      x0, [x0, #0x838]
L0034  bl       ext_0003
L0035  adrp     x0, ext_0001
L0036  ldr      x0, [x0, #0x108]
L0037  bl       ext_0003
L0038  adrp     x0, ext_0001
L0039  ldr      x0, [x0, #0x640]
L0040  bl       ext_0003
L0041  adrp     x0, ext_0001
L0042  ldr      x0, [x0, #0x708]
L0043  bl       ext_0003
L0044  adrp     x0, ext_0001
L0045  ldr      x0, [x0, #0x738]
L0046  bl       ext_0003
L0047  adrp     x0, ext_0008
L0048  ldr      x0, [x0, #0xaf0]
L0049  bl       ext_0003
L0050  adrp     x0, ext_0001
L0051  ldr      x0, [x0, #0x710]
L0052  bl       ext_0003
L0053  mov      w8, #1
L0054  strb     w8, [x20, #0x193]
L0055  ldr      x0, [x21]
L0056  bl       ext_0009
L0057  cbz      x0, L0217
L0058  adrp     x20, ext_0005
L0059  ldr      x20, [x20, #0xb60]
L0060  mov      w1, #0xea
L0061  mov      x2, xzr
L0062  bl       ParamConfigMgr::GetIntParam@M5216
L0063  ldr      x8, [x20]
L0064  mov      w21, w0
L0065  mov      x0, x8
L0066  bl       ext_0010
L0067  cbz      x0, L0217
L0068  adrp     x20, ext_0004
L0069  ldr      x20, [x20, #0xcc8]
L0070  mov      w1, #9
L0071  mov      x2, xzr
L0072  bl       PrivilegeDataMgr::GetPrivilegeUIntVal@M9531
L0073  ldr      x8, [x20]
L0074  mov      w22, w0
L0075  mov      x0, x8
L0076  bl       ext_0010
L0077  cbz      x0, L0217
L0078  adrp     x8, ext_0007
L0079  ldr      x8, [x8, #0x40]
L0080  mov      x20, x0
L0081  adrp     x23, ext_0001
L0082  ldr      w25, [x20, #0x1c]
L0083  ldr      x0, [x8]
L0084  add      w24, w22, w21
L0085  ldr      w8, [x0, #0xe0]
L0086  ldr      x23, [x23, #0x640]
L0087  cbnz     w8, L0089
L0088  bl       ext_0011
L0089  sub      w1, w24, w25
L0090  mov      w0, wzr
L0091  mov      x2, xzr
L0092  bl       ext_0012
L0093  ldr      x8, [x23]
L0094  ldr      w25, [x20, #0x20]
L0095  ldr      x21, [x19, #0x198]
L0096  mov      w22, w0
L0097  mov      x0, x8
L0098  bl       ext_0009
L0099  cbz      x0, L0217
L0100  adrp     x26, ext_0006
L0101  adrp     x27, ext_0008
L0102  ldr      x26, [x26, #0xbf0]
L0103  ldr      x27, [x27, #0xaf0]
L0104  mov      w1, #0x1665
L0105  bic      w8, w25, w25, asr #31
L0106  movk     w1, #0x141, lsl #16
L0107  mov      x2, xzr
L0108  add      w23, w8, w22
L0109  bl       TextConfigMgr::GetText@M19652
L0110  mov      x22, x0
L0111  ldr      x0, [x26]
L0112  add      x1, sp, #0xc
L0113  str      w23, [sp, #0xc]
L0114  bl       ext_0013
L0115  mov      x23, x0
L0116  ldr      x0, [x26]
L0117  add      x1, sp, #8
L0118  str      w24, [sp, #8]
L0119  bl       ext_0013
L0120  ldr      x8, [x27]
L0121  mov      x2, x0
L0122  mov      x1, x23
L0123  mov      x3, xzr
L0124  mov      x0, x8
L0125  bl       ext_0014
L0126  mov      x1, x0
L0127  mov      x0, x22
L0128  mov      x2, xzr
L0129  bl       ext_0015
L0130  cbz      x21, L0217
L0131  ldr      x8, [x21]
L0132  mov      x1, x0
L0133  mov      x0, x21
L0134  ldr      x9, [x8, #0x5e8]
L0135  ldr      x2, [x8, #0x5f0]
L0136  blr      x9
L0137  ldp      w8, w9, [x20, #0x1c]
L0138  ldr      x0, [x19, #0x190]
L0139  sub      w8, w24, w8
L0140  add      w8, w8, w9
L0141  cmp      w8, #0
L0142  cset     w8, gt
L0143  strb     w8, [x19, #0x224]
L0144  cbz      x0, L0217
L0145  mov      x1, xzr
L0146  bl       ext_0016
L0147  cbz      x0, L0217
L0148  adrp     x8, ext_0002
L0149  ldr      x8, [x8, #0xd98]
L0150  adrp     x20, ext_0006
L0151  ldr      x1, [x8]
L0152  ldr      x20, [x20, #0xf90]
L0153  bl       ext_0017
L0154  ldr      x8, [x20]
L0155  mov      x20, x0
L0156  ldr      w9, [x8, #0xe0]
L0157  cbnz     w9, L0160
L0158  mov      x0, x8
L0159  bl       ext_0011
L0160  mov      x0, x20
L0161  mov      x1, xzr
L0162  mov      x2, xzr
L0163  bl       ext_0018
L0164  tbz      w0, #0, L0176
L0165  adrp     x8, ext_0005
L0166  ldr      x8, [x8, #0x838]
L0167  ldr      x0, [x8]
L0168  bl       ext_0009
L0169  cbz      x0, L0217
L0170  ldrb     w8, [x19, #0x224]
L0171  mov      x1, x20
L0172  mov      x3, xzr
L0173  cmp      w8, #0
L0174  cset     w2, eq
L0175  bl       UISpriteHelper::SetGray@M230
L0176  adrp     x8, ext_0001
L0177  adrp     x10, ext_0001
L0178  ldr      x8, [x8, #0x738]
L0179  ldrb     w9, [x19, #0x224]
L0180  ldr      x10, [x10, #0x708]
L0181  cmp      w9, #0
L0182  ldr      x0, [x10]
L0183  adrp     x10, ext_0001
L0184  ldr      x10, [x10, #0x710]
L0185  ldr      w9, [x0, #0xe0]
L0186  csel     x8, x8, x10, eq
L0187  ldr      x20, [x8]
L0188  cbnz     w9, L0190
L0189  bl       ext_0011
L0190  mov      x0, x20
L0191  mov      w1, wzr
L0192  mov      x2, xzr
L0193  bl       UICommonCfg::ParseColor@M22333
L0194  ldr      x0, [x19, #0x198]
L0195  cbz      x0, L0217
L0196  mov      x1, xzr
L0197  mov      v8.16b, v0.16b
L0198  mov      v9.16b, v1.16b
L0199  mov      v10.16b, v2.16b
L0200  mov      v11.16b, v3.16b
L0201  bl       ext_0019
L0202  mov      v0.16b, v8.16b
L0203  mov      v1.16b, v9.16b
L0204  mov      v2.16b, v10.16b
L0205  mov      v3.16b, v11.16b
L0206  mov      x1, xzr
L0207  bl       ext_0020
L0208  ldp      x19, x30, [sp, #0x70]
L0209  ldp      x21, x20, [sp, #0x60]
L0210  ldp      x23, x22, [sp, #0x50]
L0211  ldp      x25, x24, [sp, #0x40]
L0212  ldp      x27, x26, [sp, #0x30]
L0213  ldp      d9, d8, [sp, #0x20]
L0214  ldp      d11, d10, [sp, #0x10]
L0215  add      sp, sp, #0x80
L0216  ret
L0217  bl       ext_0021

; 49164  C4Game.MainTourUI::RefreshTourInfo
L0000  sub      sp, sp, #0x50
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_0000
L0006  adrp     x23, ext_0001
L0007  ldrb     w8, [x20, #0x194]
L0008  ldr      x23, [x23, #0xcc8]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0046
L0011  adrp     x0, ext_0002
L0012  ldr      x0, [x0, #0xb28]
L0013  bl       ext_0003
L0014  adrp     x0, ext_0004
L0015  ldr      x0, [x0, #0x968]
L0016  bl       ext_0003
L0017  adrp     x0, ext_0001
L0018  ldr      x0, [x0, #0xcc8]
L0019  bl       ext_0003
L0020  adrp     x0, ext_0005
L0021  ldr      x0, [x0, #0x508]
L0022  bl       ext_0003
L0023  adrp     x0, ext_0005
L0024  ldr      x0, [x0, #0x510]
L0025  bl       ext_0003
L0026  adrp     x0, ext_0002
L0027  ldr      x0, [x0, #0x40]
L0028  bl       ext_0003
L0029  adrp     x0, ext_0004
L0030  ldr      x0, [x0, #0xe28]
L0031  bl       ext_0003
L0032  adrp     x0, ext_0004
L0033  ldr      x0, [x0, #0xff0]
L0034  bl       ext_0003
L0035  adrp     x0, ext_0005
L0036  ldr      x0, [x0, #0x518]
L0037  bl       ext_0003
L0038  adrp     x0, ext_0006
L0039  ldr      x0, [x0, #0xe58]
L0040  bl       ext_0003
L0041  adrp     x0, ext_0005
L0042  ldr      x0, [x0, #0x520]
L0043  bl       ext_0003
L0044  mov      w8, #1
L0045  strb     w8, [x20, #0x194]
L0046  ldr      x0, [x23]
L0047  str      xzr, [sp, #8]
L0048  bl       ext_0007
L0049  cbz      x0, L0265
L0050  ldr      w22, [x0, #0x18]
L0051  ldr      x0, [x23]
L0052  bl       ext_0007
L0053  cbz      x0, L0265
L0054  ldr      x20, [x0, #0x10]
L0055  str      x20, [sp, #8]
L0056  cbz      x20, L0259
L0057  adrp     x24, ext_0004
L0058  adrp     x25, ext_0002
L0059  ldr      x24, [x24, #0xff0]
L0060  ldr      x25, [x25, #0x40]
L0061  add      x1, sp, #8
L0062  bl       MainTourUI::SortAward@M49165
L0063  ldr      x0, [x24]
L0064  ldr      w8, [x0, #0xe0]
L0065  cbnz     w8, L0067
L0066  bl       ext_0008
L0067  mov      x0, xzr
L0068  bl       TimeUtil::GetServerSeconds@M2622
L0069  ldr      x8, [x25]
L0070  mov      w21, w0
L0071  ldr      w9, [x8, #0xe0]
L0072  cbnz     w9, L0075
L0073  mov      x0, x8
L0074  bl       ext_0008
L0075  sub      w1, w21, w22
L0076  mov      w0, wzr
L0077  mov      x2, xzr
L0078  bl       ext_0009
L0079  ldr      w8, [x19, #0x220]
L0080  str      w0, [x19, #0x1e8]
L0081  cbz      w8, L0088
L0082  mov      x0, xzr
L0083  bl       AudioSys::get_GameMgr@M1695
L0084  cbz      x0, L0265
L0085  ldr      w1, [x19, #0x220]
L0086  mov      x2, xzr
L0087  bl       AudioMgr::StopAudioClip@M1633
L0088  ldr      x0, [x19, #0x1f0]
L0089  mov      x1, xzr
L0090  bl       GameTimer::IsNull@M2504
L0091  tbz      w0, #0, L0128
L0092  ldr      w8, [x19, #0x1e8]
L0093  ldr      w9, [x19, #0x1ec]
L0094  cmp      w8, w9
L0095  b.ge     L0128
L0096  adrp     x8, ext_0004
L0097  ldr      x8, [x8, #0x968]
L0098  adrp     x21, ext_0002
L0099  adrp     x22, ext_0005
L0100  ldr      x0, [x8]
L0101  ldr      x21, [x21, #0xb28]
L0102  ldr      x22, [x22, #0x510]
L0103  bl       ext_0010
L0104  ldr      x8, [x21]
L0105  mov      x21, x0
L0106  mov      x0, x8
L0107  bl       ext_0011
L0108  ldr      x2, [x22]
L0109  mov      x1, x19
L0110  mov      x3, xzr
L0111  mov      x22, x0
L0112  bl       ext_0012
L0113  cbz      x21, L0265
L0114  adrp     x8, ext_0005
L0115  ldr      x8, [x8, #0x520]
L0116  add      x1, x19, #0x1f0
L0117  fmov     s0, #1.00000000
L0118  mov      x0, x21
L0119  ldr      x2, [x8]
L0120  mov      x3, x22
L0121  mov      x4, xzr
L0122  bl       GameTimerMgr::CreateLoopTimer@M2512
L0123  mov      x0, xzr
L0124  bl       AudioSys::get_GameMgr@M1695
L0125  cbz      x0, L0265
L0126  mov      w1, #0xfa
L0127  b        L0132
L0128  mov      x0, xzr
L0129  bl       AudioSys::get_GameMgr@M1695
L0130  cbz      x0, L0265
L0131  mov      w1, #0xfb
L0132  mov      x2, xzr
L0133  bl       AudioMgr::PlayUISoundEffect@M1627
L0134  str      w0, [x19, #0x220]
L0135  ldr      x0, [x25]
L0136  ldr      w21, [x19, #0x1e8]
L0137  ldr      w22, [x19, #0x1ec]
L0138  ldr      w8, [x0, #0xe0]
L0139  cbnz     w8, L0141
L0140  bl       ext_0008
L0141  adrp     x25, ext_0006
L0142  ldr      x25, [x25, #0xe58]
L0143  mov      w0, w21
L0144  mov      w1, w22
L0145  mov      x2, xzr
L0146  bl       ext_0013
L0147  str      w0, [x19, #0x1e8]
L0148  mov      w22, w0
L0149  ldr      x0, [x24]
L0150  ldr      x21, [x19, #0x108]
L0151  ldr      w8, [x0, #0xe0]
L0152  cbnz     w8, L0154
L0153  bl       ext_0008
L0154  ldr      x1, [x25]
L0155  scvtf    d0, w22
L0156  mov      w0, #0xd
L0157  mov      x2, xzr
L0158  bl       TimeUtil::GetFormatTime@M2645
L0159  mov      x1, x0
L0160  mov      w0, #0xf85
L0161  movk     w0, #0x141, lsl #16
L0162  mov      x2, xzr
L0163  bl       G::R@M202
L0164  cbz      x21, L0265
L0165  ldr      x8, [x21]
L0166  mov      x1, x0
L0167  mov      x0, x21
L0168  ldr      x9, [x8, #0x5e8]
L0169  ldr      x2, [x8, #0x5f0]
L0170  blr      x9
L0171  ldr      x0, [x19, #0x160]
L0172  cbz      x0, L0265
L0173  adrp     x24, ext_0005
L0174  ldr      x21, [x19, #0x1f8]
L0175  ldr      w22, [x20, #0x10]
L0176  ldr      x24, [x24, #0x518]
L0177  mov      x1, xzr
L0178  bl       ext_0014
L0179  ldr      x4, [x19, #0x168]
L0180  ldr      x5, [x24]
L0181  mov      x3, x0
L0182  mov      x0, x19
L0183  mov      x1, x21
L0184  mov      w2, w22
L0185  bl       ext_0015
L0186  ldr      w8, [x20, #0x10]
L0187  cmp      w8, #1
L0188  b.lt     L0217
L0189  adrp     x24, ext_0004
L0190  adrp     x25, ext_0005
L0191  ldr      x24, [x24, #0xe28]
L0192  ldr      x25, [x25, #0x508]
L0193  mov      w21, wzr
L0194  ldr      x0, [x24]
L0195  ldr      w8, [x0, #0xe0]
L0196  cbnz     w8, L0198
L0197  bl       ext_0008
L0198  mov      w2, #1
L0199  mov      x0, x20
L0200  mov      w1, w21
L0201  mov      x3, xzr
L0202  bl       ProtoUtil::GetAwardItemByIdx@M19375
L0203  ldr      x8, [x19, #0x1f8]
L0204  cbz      x8, L0265
L0205  ldr      x2, [x25]
L0206  mov      x22, x0
L0207  mov      x0, x8
L0208  mov      w1, w21
L0209  bl       ext_0016
L0210  cbz      x0, L0265
L0211  mov      x1, x22
L0212  bl       MainTourItemBooty::InitItem@M49173
L0213  ldr      w8, [x20, #0x10]
L0214  add      w21, w21, #1
L0215  cmp      w21, w8
L0216  b.lt     L0194
L0217  ldr      w8, [x19, #0x1e8]
L0218  ldr      w9, [x19, #0x1ec]
L0219  mov      x0, x19
L0220  cmp      w8, w9
L0221  cset     w8, lt
L0222  strb     w8, [x19, #0x210]
L0223  bl       MainTourUI::RefreshModelAnim@M49160
L0224  ldr      x0, [x19, #0x1a0]
L0225  cbz      x0, L0265
L0226  mov      x1, xzr
L0227  bl       ext_0017
L0228  ldr      x8, [x23]
L0229  mov      x21, x0
L0230  mov      x0, x8
L0231  bl       ext_0007
L0232  cbz      x0, L0265
L0233  mov      x1, xzr
L0234  bl       TourDataMgr::IsShowFastTourRedDot@M11872
L0235  cbz      x21, L0265
L0236  and      w1, w0, #1
L0237  mov      x0, x21
L0238  mov      x2, xzr
L0239  bl       ext_0018
L0240  ldr      x0, [x19, #0x1c0]
L0241  cbz      x0, L0265
L0242  mov      x1, xzr
L0243  bl       ext_0017
L0244  cbz      x0, L0265
L0245  ldr      w8, [x20, #0x10]
L0246  mov      x2, xzr
L0247  cmp      w8, #0
L0248  cset     w1, ne
L0249  bl       ext_0018
L0250  ldr      x0, [x19, #0x170]
L0251  cbz      x0, L0265
L0252  ldr      w8, [x20, #0x10]
L0253  mov      x2, xzr
L0254  cmp      w8, #0
L0255  cset     w1, eq
L0256  bl       ext_0018
L0257  mov      x0, x19
L0258  bl       MainTourUI::RefreshQuickTourCnt@M49163
L0259  ldp      x19, x30, [sp, #0x40]
L0260  ldp      x21, x20, [sp, #0x30]
L0261  ldp      x23, x22, [sp, #0x20]
L0262  ldp      x25, x24, [sp, #0x10]
L0263  add      sp, sp, #0x50
L0264  ret
L0265  bl       ext_0019
