; 44203  C4Game.OpponentItem::OnClickSaoDangBtn
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  adrp     x21, ext_0001
L0004  ldrb     w8, [x20, #0x285]
L0005  ldr      x21, [x21, #0xf28]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_0002
L0009  ldr      x0, [x0, #0xf38]
L0010  bl       ext_0003
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0xf28]
L0013  bl       ext_0003
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0x285]
L0016  ldr      x0, [x21]
L0017  bl       ext_0004
L0018  cbz      x0, L0048
L0019  ldr      w2, [x19, #0x110]
L0020  mov      w1, #1
L0021  mov      x3, xzr
L0022  bl       PVPDataMgr::CheckCanStartPVP@M9863
L0023  tbz      w0, #0, L0045
L0024  ldr      x8, [x19, #0x108]
L0025  cbz      x8, L0045
L0026  adrp     x8, ext_0002
L0027  ldr      x8, [x8, #0xf38]
L0028  ldr      x0, [x8]
L0029  bl       ext_0004
L0030  ldr      x8, [x19, #0x108]
L0031  cbz      x8, L0048
L0032  ldr      x8, [x8, #0x20]
L0033  cbz      x8, L0048
L0034  ldr      w9, [x8, #0x18]
L0035  cbz      w9, L0049
L0036  ldr      x8, [x8, #0x20]
L0037  cbz      x8, L0048
L0038  cbz      x0, L0048
L0039  ldr      w2, [x19, #0x110]
L0040  ldr      x1, [x8, #0x18]
L0041  ldp      x19, x30, [sp, #0x10]
L0042  mov      x3, xzr
L0043  ldp      x21, x20, [sp], #0x20
L0044  b        PVPNetMgr::PvpSaoDangReq@M9904
L0045  ldp      x19, x30, [sp, #0x10]
L0046  ldp      x21, x20, [sp], #0x20
L0047  ret
L0048  bl       ext_0005
L0049  bl       ext_0006

; 44204  C4Game.OpponentItem::OnClickFightBtn
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  adrp     x21, ext_0001
L0004  ldrb     w8, [x20, #0x286]
L0005  ldr      x21, [x21, #0xf28]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_0002
L0009  ldr      x0, [x0, #0x620]
L0010  bl       ext_0003
L0011  adrp     x0, ext_0004
L0012  ldr      x0, [x0, #0xf38]
L0013  bl       ext_0003
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0xf28]
L0016  bl       ext_0003
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0x286]
L0019  ldr      x0, [x21]
L0020  bl       ext_0005
L0021  cbz      x0, L0074
L0022  ldr      w2, [x19, #0x110]
L0023  mov      w1, #1
L0024  mov      x3, xzr
L0025  bl       PVPDataMgr::CheckCanStartPVP@M9863
L0026  tbz      w0, #0, L0051
L0027  ldr      x8, [x19, #0x108]
L0028  cbz      x8, L0051
L0029  ldr      w8, [x19, #0x110]
L0030  cmp      w8, #3
L0031  b.ne     L0054
L0032  adrp     x8, ext_0002
L0033  ldr      x8, [x8, #0x620]
L0034  ldr      x0, [x8]
L0035  bl       ext_0005
L0036  ldr      x8, [x19, #0x108]
L0037  cbz      x8, L0074
L0038  ldr      x8, [x8, #0x20]
L0039  cbz      x8, L0074
L0040  ldr      w9, [x8, #0x18]
L0041  cbz      w9, L0075
L0042  ldr      x8, [x8, #0x20]
L0043  cbz      x8, L0074
L0044  cbz      x0, L0074
L0045  ldr      x1, [x8, #0x18]
L0046  ldp      x19, x30, [sp, #0x10]
L0047  mov      w2, wzr
L0048  mov      x3, xzr
L0049  ldp      x21, x20, [sp], #0x20
L0050  b        MultiTeamPvpNetMgr::MultiTeamStartPvpReq@M9774
L0051  ldp      x19, x30, [sp, #0x10]
L0052  ldp      x21, x20, [sp], #0x20
L0053  ret
L0054  adrp     x8, ext_0004
L0055  ldr      x8, [x8, #0xf38]
L0056  ldr      x0, [x8]
L0057  bl       ext_0005
L0058  ldr      x8, [x19, #0x108]
L0059  cbz      x8, L0074
L0060  ldr      x8, [x8, #0x20]
L0061  cbz      x8, L0074
L0062  ldr      w9, [x8, #0x18]
L0063  cbz      w9, L0075
L0064  ldr      x8, [x8, #0x20]
L0065  cbz      x8, L0074
L0066  cbz      x0, L0074
L0067  ldr      w3, [x19, #0x110]
L0068  ldr      x1, [x8, #0x18]
L0069  ldp      x19, x30, [sp, #0x10]
L0070  mov      w2, wzr
L0071  mov      x4, xzr
L0072  ldp      x21, x20, [sp], #0x20
L0073  b        PVPNetMgr::StartPvpReq@M9896
L0074  bl       ext_0006
L0075  bl       ext_0007

; 44207  C4Game.OpponentItem::Init
L0000  sub      sp, sp, #0x70
L0001  stp      x28, x27, [sp, #0x10]
L0002  stp      x26, x25, [sp, #0x20]
L0003  stp      x24, x23, [sp, #0x30]
L0004  stp      x22, x21, [sp, #0x40]
L0005  stp      x20, x19, [sp, #0x50]
L0006  stp      x29, x30, [sp, #0x60]
L0007  adrp     x23, ext_0000
L0008  ldrb     w8, [x23, #0x289]
L0009  mov      w20, w3
L0010  mov      w22, w2
L0011  mov      x21, x1
L0012  mov      x19, x0
L0013  tbnz     w8, #0, L0052
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0xd8]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0003
L0018  ldr      x0, [x0, #0x130]
L0019  bl       ext_0002
L0020  adrp     x0, ext_0004
L0021  ldr      x0, [x0, #0xa50]
L0022  bl       ext_0002
L0023  adrp     x0, ext_0005
L0024  ldr      x0, [x0, #0xbf0]
L0025  bl       ext_0002
L0026  adrp     x0, ext_0005
L0027  ldr      x0, [x0, #0xb58]
L0028  bl       ext_0002
L0029  adrp     x0, ext_0006
L0030  ldr      x0, [x0, #0x1f0]
L0031  bl       ext_0002
L0032  adrp     x0, ext_0006
L0033  ldr      x0, [x0, #0x1f8]
L0034  bl       ext_0002
L0035  adrp     x0, ext_0003
L0036  ldr      x0, [x0, #0x138]
L0037  bl       ext_0002
L0038  adrp     x0, ext_0001
L0039  ldr      x0, [x0, #0x640]
L0040  bl       ext_0002
L0041  adrp     x0, ext_0001
L0042  ldr      x0, [x0, #0x708]
L0043  bl       ext_0002
L0044  adrp     x0, ext_0003
L0045  ldr      x0, [x0, #0x158]
L0046  bl       ext_0002
L0047  adrp     x0, ext_0003
L0048  ldr      x0, [x0, #0x140]
L0049  bl       ext_0002
L0050  mov      w8, #1
L0051  strb     w8, [x23, #0x289]
L0052  ldr      x0, [x19, #0x118]
L0053  str      x21, [x19, #0x108]
L0054  str      w20, [x19, #0x110]
L0055  cbz      x0, L0318
L0056  adrp     x24, ext_0006
L0057  ldr      x24, [x24, #0x1f0]
L0058  mov      x1, xzr
L0059  bl       ext_0007
L0060  ldr      x8, [x24]
L0061  mov      x23, x0
L0062  ldr      w9, [x8, #0xe0]
L0063  cbnz     w9, L0067
L0064  mov      x0, x8
L0065  bl       ext_0008
L0066  ldr      x8, [x24]
L0067  cbz      x23, L0318
L0068  ldr      x8, [x8, #0xb8]
L0069  adrp     x9, ext_0009
L0070  ldr      d3, [x9, #0x2f8]
L0071  scvtf    s0, w22
L0072  ldr      d1, [x8]
L0073  ldr      s2, [x8, #8]
L0074  fmov     s4, wzr
L0075  mov      x0, x23
L0076  fmul     v1.2s, v1.2s, v0.s[0]
L0077  fmul     s2, s2, s0
L0078  fadd     v0.2s, v1.2s, v3.2s
L0079  fadd     s2, s2, s4
L0080  mov      s1, v0.s[1]
L0081  mov      x1, xzr
L0082  bl       ext_0010
L0083  cbz      x21, L0318
L0084  ldr      x8, [x21, #0x20]
L0085  cbz      x8, L0318
L0086  ldr      w9, [x8, #0x18]
L0087  cbz      w9, L0319
L0088  ldr      x1, [x8, #0x20]
L0089  ldr      x0, [x19, #0x100]
L0090  str      x1, [x19, #0x168]
L0091  cbz      x0, L0318
L0092  mov      x2, xzr
L0093  bl       PlayerHeadItem::SetValue@M36570
L0094  ldr      x8, [x19, #0x168]
L0095  cbz      x8, L0318
L0096  ldr      x0, [x19, #0x128]
L0097  cbz      x0, L0318
L0098  ldr      x9, [x0]
L0099  ldr      x1, [x8, #0x28]
L0100  adrp     x22, ext_0003
L0101  ldr      x8, [x9, #0x5e8]
L0102  ldr      x2, [x9, #0x5f0]
L0103  ldr      x22, [x22, #0x130]
L0104  blr      x8
L0105  ldr      x0, [x22]
L0106  bl       ext_0011
L0107  ldr      x8, [x19, #0x168]
L0108  cbz      x8, L0318
L0109  cbz      x0, L0318
L0110  ldr      w1, [x8, #0x88]
L0111  mov      x2, xzr
L0112  bl       OfficerConfigMgr::GetGuanZhiConfig@M9112
L0113  cbz      x0, L0138
L0114  adrp     x8, ext_0003
L0115  ldr      x8, [x8, #0x140]
L0116  mov      x22, x0
L0117  ldr      x1, [x0, #0x18]
L0118  ldr      x23, [x19, #0x130]
L0119  ldr      x0, [x8]
L0120  mov      x2, xzr
L0121  bl       ext_0012
L0122  cbz      x23, L0318
L0123  ldr      x8, [x23]
L0124  adrp     x24, ext_0003
L0125  mov      x1, x0
L0126  mov      x0, x23
L0127  ldr      x9, [x8, #0x5e8]
L0128  ldr      x2, [x8, #0x5f0]
L0129  ldr      x24, [x24, #0x138]
L0130  blr      x9
L0131  ldr      x0, [x24]
L0132  bl       ext_0013
L0133  cbz      x0, L0318
L0134  ldr      x2, [x19, #0x130]
L0135  mov      x1, x22
L0136  mov      x3, xzr
L0137  bl       OfficerSys::SetTextColorNew@M9146
L0138  adrp     x27, ext_0001
L0139  ldr      x27, [x27, #0x640]
L0140  ldr      x22, [x19, #0x138]
L0141  ldr      x0, [x27]
L0142  bl       ext_0013
L0143  ldr      x8, [x19, #0x168]
L0144  cbz      x8, L0318
L0145  cbz      x0, L0318
L0146  adrp     x9, ext_0003
L0147  ldr      x9, [x9, #0x158]
L0148  ldr      x1, [x8, #0x50]
L0149  mov      w3, wzr
L0150  mov      x4, xzr
L0151  ldr      x2, [x9]
L0152  bl       TextConfigMgr::Numdispose@M19669
L0153  cbz      x22, L0318
L0154  ldr      x8, [x22]
L0155  adrp     x29, ext_0005
L0156  adrp     x28, ext_0005
L0157  mov      x1, x0
L0158  ldr      x9, [x8, #0x5e8]
L0159  ldr      x2, [x8, #0x5f0]
L0160  ldr      x29, [x29, #0xb58]
L0161  ldr      x28, [x28, #0xbf0]
L0162  mov      w26, #0x1737
L0163  mov      x0, x22
L0164  movk     w26, #0x141, lsl #16
L0165  blr      x9
L0166  ldr      x0, [x27]
L0167  ldr      w24, [x21, #0x28]
L0168  ldr      x22, [x19, #0x140]
L0169  bl       ext_0013
L0170  ldr      x8, [x29]
L0171  mov      x23, x0
L0172  mov      w1, #1
L0173  mov      x0, x8
L0174  bl       ext_0014
L0175  cmp      w24, #1
L0176  mov      x24, x0
L0177  b.lt     L0195
L0178  adrp     x8, ext_0001
L0179  ldr      x8, [x8, #0x708]
L0180  adrp     x25, ext_0004
L0181  ldr      x0, [x8]
L0182  ldr      w8, [x0, #0xe0]
L0183  ldr      x25, [x25, #0xa50]
L0184  cbnz     w8, L0186
L0185  bl       ext_0008
L0186  mov      x0, x21
L0187  mov      w1, wzr
L0188  mov      x2, xzr
L0189  bl       UICommonCfg::GetSpecParam@M22398
L0190  ldr      x8, [x25]
L0191  stp      x0, x1, [sp]
L0192  mov      x1, sp
L0193  mov      x0, x8
L0194  b        L0198
L0195  ldr      x0, [x28]
L0196  str      wzr, [sp]
L0197  mov      x1, sp
L0198  bl       ext_0015
L0199  cbz      x24, L0318
L0200  mov      x25, x0
L0201  cbz      x0, L0207
L0202  ldr      x8, [x24]
L0203  mov      x0, x25
L0204  ldr      x1, [x8, #0x40]
L0205  bl       ext_0016
L0206  cbz      x0, L0320
L0207  ldr      w8, [x24, #0x18]
L0208  cbz      w8, L0319
L0209  str      x25, [x24, #0x20]
L0210  cbz      x23, L0318
L0211  mov      w1, #0x1737
L0212  movk     w1, #0x141, lsl #16
L0213  mov      x0, x23
L0214  mov      x2, x24
L0215  mov      x3, xzr
L0216  bl       TextConfigMgr::GetText@M19654
L0217  cbz      x22, L0318
L0218  ldr      x8, [x22]
L0219  mov      x1, x0
L0220  mov      x0, x22
L0221  ldr      x9, [x8, #0x5e8]
L0222  ldr      x2, [x8, #0x5f0]
L0223  blr      x9
L0224  ldr      x0, [x27]
L0225  adrp     x24, ext_0006
L0226  ldr      x22, [x19, #0x148]
L0227  ldr      x24, [x24, #0x1f8]
L0228  bl       ext_0013
L0229  ldr      x8, [x29]
L0230  mov      x23, x0
L0231  mov      w1, #1
L0232  mov      x0, x8
L0233  bl       ext_0014
L0234  ldr      x8, [x24]
L0235  mov      x24, x0
L0236  ldr      w9, [x8, #0xe0]
L0237  cbnz     w9, L0240
L0238  mov      x0, x8
L0239  bl       ext_0008
L0240  mov      x0, x21
L0241  mov      w1, w20
L0242  mov      x2, xzr
L0243  bl       PVPDataMgr::CalcAddScore@M9855
L0244  ldr      x8, [x28]
L0245  str      w0, [sp]
L0246  mov      x1, sp
L0247  mov      x0, x8
L0248  bl       ext_0015
L0249  cbz      x24, L0318
L0250  mov      x20, x0
L0251  cbz      x0, L0257
L0252  ldr      x8, [x24]
L0253  mov      x0, x20
L0254  ldr      x1, [x8, #0x40]
L0255  bl       ext_0016
L0256  cbz      x0, L0320
L0257  ldr      w8, [x24, #0x18]
L0258  cbz      w8, L0319
L0259  str      x20, [x24, #0x20]
L0260  cbz      x23, L0318
L0261  add      w1, w26, #0x4e
L0262  mov      x0, x23
L0263  mov      x2, x24
L0264  mov      x3, xzr
L0265  bl       TextConfigMgr::GetText@M19654
L0266  cbz      x22, L0318
L0267  ldr      x8, [x22]
L0268  adrp     x20, ext_0001
L0269  mov      x1, x0
L0270  mov      x0, x22
L0271  ldr      x9, [x8, #0x5e8]
L0272  ldr      x2, [x8, #0x5f0]
L0273  ldr      x20, [x20, #0xd8]
L0274  blr      x9
L0275  ldr      x0, [x20]
L0276  bl       ext_0017
L0277  cbz      x0, L0318
L0278  ldr      x8, [x19, #0x108]
L0279  cbz      x8, L0318
L0280  ldr      x8, [x8, #0x20]
L0281  cbz      x8, L0318
L0282  ldr      w9, [x8, #0x18]
L0283  cbz      w9, L0319
L0284  ldr      x8, [x8, #0x20]
L0285  cbz      x8, L0318
L0286  ldr      x9, [x8, #0x18]
L0287  cmp      x9, #0x3e7
L0288  b.hi     L0302
L0289  ldr      x9, [x0, #0x48]
L0290  cbz      x9, L0318
L0291  ldr      x9, [x9, #0x1c8]
L0292  ldr      x8, [x8, #0x50]
L0293  cmp      x9, x8
L0294  b.ls     L0302
L0295  ldr      x0, [x19, #0x160]
L0296  cbz      x0, L0318
L0297  mov      x1, xzr
L0298  bl       ext_0018
L0299  cbz      x0, L0318
L0300  mov      w1, #1
L0301  b        L0308
L0302  ldr      x0, [x19, #0x160]
L0303  cbz      x0, L0318
L0304  mov      x1, xzr
L0305  bl       ext_0018
L0306  cbz      x0, L0318
L0307  mov      w1, wzr
L0308  mov      x2, xzr
L0309  bl       ext_0019
L0310  ldp      x29, x30, [sp, #0x60]
L0311  ldp      x20, x19, [sp, #0x50]
L0312  ldp      x22, x21, [sp, #0x40]
L0313  ldp      x24, x23, [sp, #0x30]
L0314  ldp      x26, x25, [sp, #0x20]
L0315  ldp      x28, x27, [sp, #0x10]
L0316  add      sp, sp, #0x70
L0317  ret
L0318  bl       ext_0020
L0319  bl       ext_0021
L0320  bl       ext_0022
L0321  mov      x1, xzr
L0322  bl       ext_0023
