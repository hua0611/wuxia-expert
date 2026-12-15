; 44190  C4Game.PVPChooseOpponentUI::OnClickRefreshBtn
L0000  str      d8, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  adrp     x20, ext_0001
L0005  ldrb     w8, [x21, #0x279]
L0006  ldr      x20, [x20, #0xff0]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0032
L0009  adrp     x0, ext_0002
L0010  ldr      x0, [x0]
L0011  bl       ext_0003
L0012  adrp     x0, ext_0004
L0013  ldr      x0, [x0, #0xf38]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0005
L0016  ldr      x0, [x0, #0xb58]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0006
L0019  ldr      x0, [x0, #0x110]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0007
L0022  ldr      x0, [x0, #0x838]
L0023  bl       ext_0003
L0024  adrp     x0, ext_0001
L0025  ldr      x0, [x0, #0xff0]
L0026  bl       ext_0003
L0027  adrp     x0, ext_0008
L0028  ldr      x0, [x0, #0x198]
L0029  bl       ext_0003
L0030  mov      w8, #1
L0031  strb     w8, [x21, #0x279]
L0032  ldr      x0, [x20]
L0033  adrp     x20, ext_0002
L0034  ldr      w8, [x0, #0xe0]
L0035  ldr      x20, [x20]
L0036  cbnz     w8, L0038
L0037  bl       ext_0009
L0038  mov      x0, xzr
L0039  bl       TimeUtil::GetServerSeconds@M2622
L0040  ldr      x8, [x20]
L0041  mov      w20, w0
L0042  mov      x0, x8
L0043  bl       ext_0010
L0044  cbz      x0, L0122
L0045  ldr      w2, [x19, #0x138]
L0046  mov      w1, #1
L0047  mov      x3, xzr
L0048  bl       PVPConfigMgr::GetPVPParam@M9812
L0049  ldr      w8, [x19, #0xf0]
L0050  mov      v8.16b, v0.16b
L0051  sub      w8, w20, w8
L0052  scvtf    s0, w8
L0053  fcmp     s8, s0
L0054  b.le     L0093
L0055  adrp     x19, ext_0005
L0056  adrp     x21, ext_0006
L0057  ldr      x19, [x19, #0xb58]
L0058  ldr      x21, [x21, #0x110]
L0059  mov      x0, xzr
L0060  bl       UISys::get_Mgr@M26000
L0061  ldr      x8, [x19]
L0062  mov      x19, x0
L0063  mov      w1, #1
L0064  mov      x0, x8
L0065  bl       ext_0011
L0066  mov      x20, x0
L0067  ldr      x0, [x21]
L0068  add      x1, sp, #0xc
L0069  str      s8, [sp, #0xc]
L0070  bl       ext_0012
L0071  cbz      x20, L0122
L0072  mov      x21, x0
L0073  cbz      x0, L0079
L0074  ldr      x8, [x20]
L0075  mov      x0, x21
L0076  ldr      x1, [x8, #0x40]
L0077  bl       ext_0013
L0078  cbz      x0, L0124
L0079  ldr      w8, [x20, #0x18]
L0080  cbz      w8, L0123
L0081  str      x21, [x20, #0x20]
L0082  cbz      x19, L0122
L0083  mov      w1, #0x17e2
L0084  movk     w1, #0x141, lsl #16
L0085  mov      x0, x19
L0086  mov      x2, x20
L0087  mov      x3, xzr
L0088  bl       UIManager::ShowTipMsg@M308
L0089  ldp      x19, x30, [sp, #0x20]
L0090  ldp      x21, x20, [sp, #0x10]
L0091  ldr      d8, [sp], #0x30
L0092  ret
L0093  adrp     x8, ext_0004
L0094  ldr      x8, [x8, #0xf38]
L0095  str      w20, [x19, #0xf0]
L0096  ldr      x0, [x8]
L0097  bl       ext_0014
L0098  cbz      x0, L0122
L0099  ldr      w1, [x19, #0x138]
L0100  adrp     x20, ext_0007
L0101  ldr      x20, [x20, #0x838]
L0102  mov      x2, xzr
L0103  bl       PVPNetMgr::PvpRecommendReq@M9898
L0104  ldr      x0, [x20]
L0105  bl       ext_0015
L0106  cbz      x0, L0122
L0107  adrp     x8, ext_0008
L0108  ldr      x8, [x8, #0x198]
L0109  ldr      x1, [x19, #0x188]
L0110  mov      w3, #1
L0111  mov      x4, xzr
L0112  ldr      x2, [x8]
L0113  bl       UISpriteHelper::SetSprite@M222
L0114  ldr      x0, [x19, #0x180]
L0115  cbz      x0, L0122
L0116  ldp      x19, x30, [sp, #0x20]
L0117  ldp      x21, x20, [sp, #0x10]
L0118  mov      w1, wzr
L0119  mov      x2, xzr
L0120  ldr      d8, [sp], #0x30
L0121  b        ext_0016
L0122  bl       ext_0017
L0123  bl       ext_0018
L0124  bl       ext_0019
L0125  mov      x1, xzr
L0126  bl       ext_0020

; 44194  C4Game.PVPChooseOpponentUI::Init
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_0000
L0004  adrp     x21, ext_0001
L0005  ldrb     w8, [x22, #0x27d]
L0006  ldr      x21, [x21, #0xf38]
L0007  mov      w20, w1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0036
L0010  adrp     x0, ext_0002
L0011  ldr      x0, [x0, #0x198]
L0012  bl       ext_0003
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0xf70]
L0015  bl       ext_0003
L0016  adrp     x0, ext_0001
L0017  ldr      x0, [x0, #0xf38]
L0018  bl       ext_0003
L0019  adrp     x0, ext_0004
L0020  ldr      x0, [x0, #0x130]
L0021  bl       ext_0003
L0022  adrp     x0, ext_0004
L0023  ldr      x0, [x0, #0x138]
L0024  bl       ext_0003
L0025  adrp     x0, ext_0004
L0026  ldr      x0, [x0, #0x150]
L0027  bl       ext_0003
L0028  adrp     x0, ext_0004
L0029  ldr      x0, [x0, #0x640]
L0030  bl       ext_0003
L0031  adrp     x0, ext_0005
L0032  ldr      x0, [x0, #0xd18]
L0033  bl       ext_0003
L0034  mov      w8, #1
L0035  strb     w8, [x22, #0x27d]
L0036  str      w20, [x19, #0x138]
L0037  ldr      x0, [x21]
L0038  bl       ext_0006
L0039  cbz      x0, L0221
L0040  ldr      w1, [x19, #0x138]
L0041  adrp     x20, ext_0005
L0042  ldr      x20, [x20, #0xd18]
L0043  mov      x2, xzr
L0044  bl       PVPNetMgr::PvpRecommendReq@M9898
L0045  ldr      x1, [x19, #0x168]
L0046  ldr      x3, [x20]
L0047  mov      w2, #1
L0048  mov      x0, x19
L0049  bl       ext_0007
L0050  ldr      w8, [x19, #0x138]
L0051  str      x0, [x19, #0xe8]
L0052  cmp      w8, #1
L0053  b.eq     L0064
L0054  cmp      w8, #3
L0055  b.ne     L0066
L0056  adrp     x8, ext_0001
L0057  ldr      x8, [x8, #0xf70]
L0058  ldr      x0, [x8]
L0059  bl       ext_0006
L0060  cbz      x0, L0221
L0061  mov      x1, xzr
L0062  bl       MultiTeamPvpDataMgr::GetCurRankIDType@M9707
L0063  b        L0065
L0064  mov      w0, #0xd0
L0065  str      w0, [x19, #0x13c]
L0066  adrp     x8, ext_0002
L0067  ldr      x8, [x8, #0x198]
L0068  ldr      x0, [x8]
L0069  bl       ext_0008
L0070  cbz      x0, L0221
L0071  ldr      w1, [x19, #0x13c]
L0072  mov      x2, xzr
L0073  bl       PlayerRankDataMgr::GetCurTypeSelfInfo@M10051
L0074  ldr      x8, [x19, #0xe8]
L0075  cbz      x0, L0083
L0076  cbz      x8, L0221
L0077  ldrh     w2, [x0, #0x10]
L0078  ldr      x1, [x0, #0x18]
L0079  mov      x0, x8
L0080  mov      x3, xzr
L0081  bl       PVPHeroModelItem::Init@M44398
L0082  b        L0087
L0083  cbz      x8, L0221
L0084  mov      x0, x8
L0085  mov      x1, xzr
L0086  bl       PVPHeroModelItem::Init@M44399
L0087  ldr      w8, [x19, #0x138]
L0088  cmp      w8, #3
L0089  b.ne     L0094
L0090  ldr      x0, [x19, #0xe8]
L0091  cbz      x0, L0221
L0092  mov      x1, xzr
L0093  bl       PVPHeroModelItem::ShowMultiTeamDuanWei@M44397
L0094  ldr      x0, [x19, #0xe8]
L0095  cbz      x0, L0221
L0096  adrp     x20, ext_0004
L0097  adrp     x21, ext_0004
L0098  ldr      x20, [x20, #0x150]
L0099  ldr      x21, [x21, #0x138]
L0100  mov      w1, wzr
L0101  mov      x2, xzr
L0102  bl       PVPHeroModelItem::SetLikeBtnState@M44401
L0103  ldr      x0, [x20]
L0104  bl       ext_0009
L0105  ldr      x1, [x21]
L0106  mov      x20, x0
L0107  bl       ext_0010
L0108  ldr      x2, [x19, #0x158]
L0109  ldr      x3, [x19, #0x118]
L0110  mov      w1, #0x233
L0111  mov      x0, x19
L0112  mov      w4, wzr
L0113  mov      x5, xzr
L0114  mov      x6, xzr
L0115  str      x20, [x19, #0xf8]
L0116  bl       UIWindowBase::CreateUIEffect@M22547
L0117  ldr      x2, [x19, #0x158]
L0118  ldr      x3, [x19, #0x118]
L0119  mov      x21, x0
L0120  mov      w1, #0x234
L0121  mov      x0, x19
L0122  mov      w4, wzr
L0123  mov      x5, xzr
L0124  mov      x6, xzr
L0125  bl       UIWindowBase::CreateUIEffect@M22547
L0126  ldr      x8, [x19, #0xf8]
L0127  cbz      x8, L0221
L0128  adrp     x22, ext_0004
L0129  ldr      x22, [x22, #0x130]
L0130  ldr      w11, [x8, #0x1c]
L0131  ldr      x9, [x8, #0x10]
L0132  ldr      x10, [x22]
L0133  add      w11, w11, #1
L0134  str      w11, [x8, #0x1c]
L0135  cbz      x9, L0221
L0136  ldrsw    x11, [x8, #0x18]
L0137  ldr      w12, [x9, #0x18]
L0138  mov      x20, x0
L0139  cmp      w11, w12
L0140  b.hs     L0146
L0141  add      w10, w11, #1
L0142  add      x9, x9, x11, lsl #3
L0143  str      w10, [x8, #0x18]
L0144  str      x21, [x9, #0x20]
L0145  b        L0152
L0146  ldr      x9, [x10, #0x20]
L0147  mov      x0, x8
L0148  mov      x1, x21
L0149  ldr      x9, [x9, #0xc0]
L0150  ldr      x2, [x9, #0x70]
L0151  bl       ext_0011
L0152  ldr      x0, [x19, #0xf8]
L0153  cbz      x0, L0221
L0154  ldr      w10, [x0, #0x1c]
L0155  ldr      x8, [x0, #0x10]
L0156  ldr      x9, [x22]
L0157  add      w10, w10, #1
L0158  str      w10, [x0, #0x1c]
L0159  cbz      x8, L0221
L0160  ldrsw    x10, [x0, #0x18]
L0161  ldr      w11, [x8, #0x18]
L0162  adrp     x21, ext_0004
L0163  ldr      x21, [x21, #0x640]
L0164  cmp      w10, w11
L0165  b.hs     L0171
L0166  add      w9, w10, #1
L0167  add      x8, x8, x10, lsl #3
L0168  str      w9, [x0, #0x18]
L0169  str      x20, [x8, #0x20]
L0170  b        L0176
L0171  ldr      x8, [x9, #0x20]
L0172  mov      x1, x20
L0173  ldr      x8, [x8, #0xc0]
L0174  ldr      x2, [x8, #0x70]
L0175  bl       ext_0011
L0176  ldr      x2, [x19, #0x158]
L0177  ldr      x3, [x19, #0x118]
L0178  mov      w1, #0x171
L0179  mov      x0, x19
L0180  mov      w4, wzr
L0181  mov      x5, xzr
L0182  mov      x6, xzr
L0183  bl       UIWindowBase::CreateUIEffect@M22547
L0184  ldr      x2, [x19, #0x140]
L0185  ldr      x3, [x19, #0x120]
L0186  str      x0, [x19, #0x100]
L0187  mov      w1, #0x172
L0188  mov      x0, x19
L0189  mov      w4, wzr
L0190  mov      x5, xzr
L0191  mov      x6, xzr
L0192  bl       UIWindowBase::CreateUIEffect@M22547
L0193  ldr      x2, [x19, #0x148]
L0194  ldr      x3, [x19, #0x128]
L0195  str      x0, [x19, #0x108]
L0196  mov      w1, #0x173
L0197  mov      x0, x19
L0198  mov      w4, wzr
L0199  mov      x5, xzr
L0200  mov      x6, xzr
L0201  bl       UIWindowBase::CreateUIEffect@M22547
L0202  str      x0, [x19, #0x110]
L0203  ldr      x0, [x21]
L0204  ldr      x19, [x19, #0x190]
L0205  bl       ext_0012
L0206  cbz      x0, L0221
L0207  mov      w1, #0x184c
L0208  movk     w1, #0x141, lsl #16
L0209  mov      x2, xzr
L0210  bl       TextConfigMgr::GetText@M19652
L0211  cbz      x19, L0221
L0212  ldr      x8, [x19]
L0213  mov      x1, x0
L0214  mov      x0, x19
L0215  ldp      x19, x30, [sp, #0x20]
L0216  ldr      x3, [x8, #0x5e8]
L0217  ldr      x2, [x8, #0x5f0]
L0218  ldp      x21, x20, [sp, #0x10]
L0219  ldr      x22, [sp], #0x30
L0220  br       x3
L0221  bl       ext_0013

; 44198  C4Game.PVPChooseOpponentUI::UpdateOpponent
L0000  str      d8, [sp, #-0x70]!
L0001  stp      x28, x27, [sp, #0x10]
L0002  stp      x26, x25, [sp, #0x20]
L0003  stp      x24, x23, [sp, #0x30]
L0004  stp      x22, x21, [sp, #0x40]
L0005  stp      x20, x19, [sp, #0x50]
L0006  stp      x29, x30, [sp, #0x60]
L0007  adrp     x20, ext_0000
L0008  ldrb     w8, [x20, #0x281]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0049
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0xb28]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0003
L0015  ldr      x0, [x0, #0x968]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0004
L0018  ldr      x0, [x0, #0xf28]
L0019  bl       ext_0002
L0020  adrp     x0, ext_0005
L0021  ldr      x0, [x0, #0x808]
L0022  bl       ext_0002
L0023  adrp     x0, ext_0006
L0024  ldr      x0, [x0, #0x1c0]
L0025  bl       ext_0002
L0026  adrp     x0, ext_0007
L0027  ldr      x0, [x0, #0x1e0]
L0028  bl       ext_0002
L0029  adrp     x0, ext_0007
L0030  ldr      x0, [x0, #0x1e8]
L0031  bl       ext_0002
L0032  adrp     x0, ext_0006
L0033  ldr      x0, [x0, #0x1f0]
L0034  bl       ext_0002
L0035  adrp     x0, ext_0007
L0036  ldr      x0, [x0, #0x200]
L0037  bl       ext_0002
L0038  adrp     x0, ext_0007
L0039  ldr      x0, [x0, #0x208]
L0040  bl       ext_0002
L0041  adrp     x0, ext_0007
L0042  ldr      x0, [x0, #0x210]
L0043  bl       ext_0002
L0044  adrp     x0, ext_0007
L0045  ldr      x0, [x0, #0x218]
L0046  bl       ext_0002
L0047  mov      w8, #1
L0048  strb     w8, [x20, #0x281]
L0049  mov      x0, x19
L0050  bl       PVPChooseOpponentUI::RemoveTimer@M44196
L0051  adrp     x8, ext_0004
L0052  ldr      x20, [x19, #0xe0]
L0053  ldr      x8, [x8, #0xf28]
L0054  ldr      x0, [x8]
L0055  bl       ext_0008
L0056  cbz      x0, L0179
L0057  ldr      x8, [x0, #0x10]
L0058  cbz      x8, L0179
L0059  adrp     x9, ext_0007
L0060  ldr      x9, [x9, #0x210]
L0061  ldr      w2, [x8, #0x18]
L0062  ldp      x3, x4, [x19, #0x170]
L0063  mov      x0, x19
L0064  ldr      x5, [x9]
L0065  mov      x1, x20
L0066  bl       ext_0009
L0067  ldr      x8, [x19, #0xe0]
L0068  cbz      x8, L0179
L0069  adrp     x26, ext_0007
L0070  adrp     x29, ext_0001
L0071  adrp     x9, ext_0010
L0072  adrp     x24, ext_0007
L0073  adrp     x25, ext_0007
L0074  adrp     x27, ext_0005
L0075  ldr      x26, [x26, #0x1e8]
L0076  ldr      x29, [x29, #0xb28]
L0077  ldr      s8, [x9, #0xf90]
L0078  ldr      x24, [x24, #0x200]
L0079  ldr      x25, [x25, #0x218]
L0080  ldr      x27, [x27, #0x808]
L0081  mov      w20, wzr
L0082  ldr      w8, [x8, #0x18]
L0083  cmp      w20, w8
L0084  b.ge     L0180
L0085  adrp     x8, ext_0007
L0086  ldr      x8, [x8, #0x208]
L0087  ldr      x0, [x8]
L0088  bl       ext_0011
L0089  mov      x1, xzr
L0090  mov      x21, x0
L0091  bl       ext_0012
L0092  cbz      x21, L0179
L0093  str      x19, [x21, #0x18]
L0094  str      w20, [x21, #0x10]
L0095  ldr      x0, [x19, #0xe0]
L0096  cbz      x0, L0179
L0097  ldr      x2, [x26]
L0098  mov      w1, w20
L0099  bl       ext_0013
L0100  adrp     x8, ext_0004
L0101  ldr      x8, [x8, #0xf28]
L0102  mov      x22, x0
L0103  ldr      x8, [x8]
L0104  mov      x0, x8
L0105  bl       ext_0008
L0106  cbz      x0, L0179
L0107  ldr      x0, [x0, #0x10]
L0108  cbz      x0, L0179
L0109  adrp     x8, ext_0006
L0110  ldr      x8, [x8, #0x1f0]
L0111  mov      w1, w20
L0112  ldr      x2, [x8]
L0113  bl       ext_0013
L0114  cbz      x22, L0179
L0115  ldr      w3, [x19, #0x138]
L0116  mov      x1, x0
L0117  mov      x0, x22
L0118  mov      w2, w20
L0119  bl       OpponentItem::Init@M44207
L0120  ldr      x0, [x19, #0xe0]
L0121  cbz      x0, L0179
L0122  ldr      x2, [x26]
L0123  mov      w1, w20
L0124  bl       ext_0013
L0125  cbz      x0, L0179
L0126  ldr      x0, [x0, #0x10]
L0127  cbz      x0, L0179
L0128  mov      w1, wzr
L0129  mov      x2, xzr
L0130  bl       ext_0014
L0131  adrp     x8, ext_0003
L0132  ldr      x8, [x8, #0x968]
L0133  ldr      x0, [x8]
L0134  bl       ext_0015
L0135  ldr      x8, [x29]
L0136  ldr      w28, [x21, #0x10]
L0137  mov      x22, x0
L0138  mov      x0, x8
L0139  bl       ext_0011
L0140  ldr      x2, [x24]
L0141  mov      x1, x21
L0142  mov      x3, xzr
L0143  mov      x23, x0
L0144  bl       ext_0016
L0145  cbz      x22, L0179
L0146  ldr      x1, [x25]
L0147  scvtf    s0, w28
L0148  fmul     s0, s0, s8
L0149  mov      x0, x22
L0150  mov      x2, x23
L0151  mov      x3, xzr
L0152  bl       GameTimerMgr::CreateOnceTimer@M2514
L0153  ldr      x8, [x19, #0x130]
L0154  cbz      x8, L0179
L0155  ldr      w11, [x8, #0x1c]
L0156  ldr      x9, [x8, #0x10]
L0157  ldr      x10, [x27]
L0158  add      w11, w11, #1
L0159  str      w11, [x8, #0x1c]
L0160  cbz      x9, L0179
L0161  ldrsw    x11, [x8, #0x18]
L0162  ldr      w12, [x9, #0x18]
L0163  mov      x1, x0
L0164  cmp      w11, w12
L0165  b.hs     L0171
L0166  add      w10, w11, #1
L0167  add      x9, x9, x11, lsl #3
L0168  str      w10, [x8, #0x18]
L0169  str      x1, [x9, #0x20]
L0170  b        L0176
L0171  ldr      x9, [x10, #0x20]
L0172  mov      x0, x8
L0173  ldr      x9, [x9, #0xc0]
L0174  ldr      x2, [x9, #0x70]
L0175  bl       ext_0017
L0176  ldr      x8, [x19, #0xe0]
L0177  add      w20, w20, #1
L0178  cbnz     x8, L0082
L0179  bl       ext_0018
L0180  ldp      x29, x30, [sp, #0x60]
L0181  ldp      x20, x19, [sp, #0x50]
L0182  ldp      x22, x21, [sp, #0x40]
L0183  ldp      x24, x23, [sp, #0x30]
L0184  ldp      x26, x25, [sp, #0x20]
L0185  ldp      x28, x27, [sp, #0x10]
L0186  ldr      d8, [sp], #0x70
L0187  ret
