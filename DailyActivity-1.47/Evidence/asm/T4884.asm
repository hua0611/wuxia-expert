; 42554  C4Game.MissionPage::OnCreate
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0xe41]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #8]
L0008  bl       ext_0002
L0009  adrp     x0, ext_0003
L0010  ldr      x0, [x0, #0xf90]
L0011  bl       ext_0002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xe41]
L0014  ldr      x0, [x19, #0x10]
L0015  cbz      x0, L0056
L0016  adrp     x8, ext_0001
L0017  ldr      x8, [x8, #8]
L0018  adrp     x21, ext_0003
L0019  ldr      x1, [x8]
L0020  ldr      x21, [x21, #0xf90]
L0021  bl       ext_0004
L0022  str      x0, [x19, #0x120]
L0023  mov      x20, x0
L0024  ldr      x0, [x21]
L0025  ldr      w8, [x0, #0xe0]
L0026  cbnz     w8, L0028
L0027  bl       ext_0005
L0028  mov      x0, x20
L0029  mov      x1, xzr
L0030  mov      x2, xzr
L0031  bl       ext_0006
L0032  tbz      w0, #0, L0038
L0033  ldr      x0, [x19, #0x120]
L0034  cbz      x0, L0056
L0035  mov      w1, #1
L0036  mov      x2, xzr
L0037  bl       ext_0007
L0038  ldr      x0, [x19, #0xd8]
L0039  cbz      x0, L0056
L0040  mov      w1, wzr
L0041  mov      x2, xzr
L0042  bl       ext_0008
L0043  ldr      x0, [x19, #0xf8]
L0044  cbz      x0, L0056
L0045  mov      w1, wzr
L0046  mov      x2, xzr
L0047  bl       ext_0008
L0048  mov      x0, x19
L0049  bl       MissionPage::InitContentSize@M42555
L0050  mov      x0, x19
L0051  bl       MissionPage::CreateBoxTip@M42558
L0052  mov      x0, x19
L0053  ldp      x19, x30, [sp, #0x10]
L0054  ldp      x21, x20, [sp], #0x20
L0055  b        MissionPage::Refresh@M42560
L0056  bl       ext_0009

; 42560  C4Game.MissionPage::Refresh
L0000  sub      sp, sp, #0x60
L0001  str      d8, [sp, #0x10]
L0002  str      x26, [sp, #0x18]
L0003  stp      x25, x24, [sp, #0x20]
L0004  stp      x23, x22, [sp, #0x30]
L0005  stp      x21, x20, [sp, #0x40]
L0006  stp      x19, x30, [sp, #0x50]
L0007  adrp     x20, ext_0000
L0008  ldrb     w8, [x20, #0xe46]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0055
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0x4d0]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0003
L0015  ldr      x0, [x0, #0x558]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0003
L0018  ldr      x0, [x0, #0x588]
L0019  bl       ext_0002
L0020  adrp     x0, ext_0001
L0021  ldr      x0, [x0, #0xbd8]
L0022  bl       ext_0002
L0023  adrp     x0, ext_0001
L0024  ldr      x0, [x0, #0xbe0]
L0025  bl       ext_0002
L0026  adrp     x0, ext_0001
L0027  ldr      x0, [x0, #0xbe8]
L0028  bl       ext_0002
L0029  adrp     x0, ext_0001
L0030  ldr      x0, [x0, #0xbf0]
L0031  bl       ext_0002
L0032  adrp     x0, ext_0001
L0033  ldr      x0, [x0, #0xbf8]
L0034  bl       ext_0002
L0035  adrp     x0, ext_0001
L0036  ldr      x0, [x0, #0xc00]
L0037  bl       ext_0002
L0038  adrp     x0, ext_0001
L0039  ldr      x0, [x0, #0xc08]
L0040  bl       ext_0002
L0041  adrp     x0, ext_0001
L0042  ldr      x0, [x0, #0xc10]
L0043  bl       ext_0002
L0044  adrp     x0, ext_0003
L0045  ldr      x0, [x0, #0x580]
L0046  bl       ext_0002
L0047  adrp     x0, ext_0001
L0048  ldr      x0, [x0, #0xc18]
L0049  bl       ext_0002
L0050  adrp     x0, ext_0001
L0051  ldr      x0, [x0, #0xc20]
L0052  bl       ext_0002
L0053  mov      w8, #1
L0054  strb     w8, [x20, #0xe46]
L0055  mov      x0, x19
L0056  str      wzr, [sp, #0xc]
L0057  bl       MissionPage::HandleGetShowDailyDataList@M42562
L0058  ldr      x8, [x19, #0x118]
L0059  cbz      x8, L0128
L0060  adrp     x9, ext_0001
L0061  ldr      x9, [x9, #0xc20]
L0062  ldr      x1, [x19, #0x108]
L0063  ldr      w2, [x8, #0x18]
L0064  ldp      x3, x4, [x19, #0xf0]
L0065  ldr      x5, [x9]
L0066  mov      x0, x19
L0067  bl       ext_0004
L0068  ldr      x0, [x19, #0x108]
L0069  cbz      x0, L0230
L0070  adrp     x8, ext_0005
L0071  adrp     x22, ext_0001
L0072  adrp     x23, ext_0001
L0073  ldr      s8, [x8, #0x99c]
L0074  ldr      x22, [x22, #0xbf8]
L0075  ldr      x23, [x23, #0xc08]
L0076  mov      w20, wzr
L0077  ldr      w8, [x0, #0x18]
L0078  cmp      w20, w8
L0079  b.ge     L0128
L0080  ldr      x2, [x22]
L0081  mov      w1, w20
L0082  bl       ext_0006
L0083  ldr      x8, [x19, #0x118]
L0084  cbz      x8, L0230
L0085  ldr      x2, [x23]
L0086  mov      x21, x0
L0087  mov      x0, x8
L0088  mov      w1, w20
L0089  bl       ext_0006
L0090  cbz      x21, L0230
L0091  mov      x1, x0
L0092  mov      x0, x21
L0093  bl       MissionPageUIItem::SetValue@M42571
L0094  ldr      x0, [x19, #0x108]
L0095  cbz      x0, L0230
L0096  ldr      w8, [x19, #0x12c]
L0097  ldr      w9, [x0, #0x18]
L0098  cmp      w8, w9
L0099  b.ge     L0125
L0100  ldr      x2, [x22]
L0101  mov      w1, w20
L0102  bl       ext_0006
L0103  cbz      x0, L0230
L0104  ldr      x0, [x0, #0x1b0]
L0105  cbz      x0, L0230
L0106  mov      v0.16b, v8.16b
L0107  mov      v1.16b, v8.16b
L0108  mov      x1, xzr
L0109  bl       ScrollViewAnimatorMgr::SetAnimeTime@M25897
L0110  ldr      x0, [x19, #0x108]
L0111  cbz      x0, L0230
L0112  ldr      x2, [x22]
L0113  mov      w1, w20
L0114  bl       ext_0006
L0115  cbz      x0, L0230
L0116  ldr      x0, [x0, #0x1b0]
L0117  cbz      x0, L0230
L0118  mov      w1, w20
L0119  mov      x2, xzr
L0120  bl       ScrollViewAnimatorMgr::PlayAnime@M25892
L0121  ldr      w8, [x19, #0x12c]
L0122  ldr      x0, [x19, #0x108]
L0123  add      w8, w8, #1
L0124  str      w8, [x19, #0x12c]
L0125  add      w20, w20, #1
L0126  cbnz     x0, L0077
L0127  b        L0230
L0128  adrp     x22, ext_0001
L0129  ldr      x22, [x22, #0x4d0]
L0130  ldr      x0, [x22]
L0131  bl       ext_0007
L0132  cbz      x0, L0230
L0133  ldr      x20, [x0, #0x20]
L0134  cbz      x20, L0234
L0135  ldr      x0, [x22]
L0136  ldr      x21, [x19, #0xc8]
L0137  bl       ext_0007
L0138  cbz      x0, L0230
L0139  ldr      w8, [x0, #0x18]
L0140  add      x0, sp, #0xc
L0141  mov      x1, xzr
L0142  str      w8, [sp, #0xc]
L0143  bl       ext_0008
L0144  cbz      x21, L0230
L0145  ldr      x8, [x21]
L0146  adrp     x22, ext_0003
L0147  adrp     x23, ext_0003
L0148  adrp     x24, ext_0001
L0149  ldr      x9, [x8, #0x5e8]
L0150  ldr      x2, [x8, #0x5f0]
L0151  ldr      x22, [x22, #0x580]
L0152  ldr      x23, [x23, #0x588]
L0153  ldr      x24, [x24, #0xc18]
L0154  mov      x1, x0
L0155  mov      x0, x21
L0156  blr      x9
L0157  ldr      x0, [x22]
L0158  bl       ext_0009
L0159  ldr      x1, [x23]
L0160  mov      x21, x0
L0161  bl       ext_0010
L0162  ldr      x1, [x19, #0x110]
L0163  ldr      w2, [x20, #0x18]
L0164  ldp      x3, x4, [x19, #0xd0]
L0165  ldr      x5, [x24]
L0166  mov      x0, x19
L0167  bl       ext_0004
L0168  ldr      x0, [x19, #0x110]
L0169  cbz      x0, L0230
L0170  adrp     x24, ext_0001
L0171  adrp     x25, ext_0001
L0172  adrp     x26, ext_0003
L0173  ldr      x24, [x24, #0xc00]
L0174  ldr      x25, [x25, #0xc10]
L0175  ldr      x26, [x26, #0x558]
L0176  mov      w22, wzr
L0177  ldr      w8, [x0, #0x18]
L0178  cmp      w22, w8
L0179  b.ge     L0231
L0180  ldr      x8, [x19, #0x100]
L0181  cbnz     x8, L0186
L0182  mov      x0, x19
L0183  bl       MissionPage::CreateBoxTip@M42558
L0184  ldr      x0, [x19, #0x110]
L0185  cbz      x0, L0230
L0186  ldr      x2, [x24]
L0187  mov      w1, w22
L0188  bl       ext_0006
L0189  ldr      x2, [x25]
L0190  mov      x23, x0
L0191  mov      x0, x20
L0192  mov      w1, w22
L0193  bl       ext_0006
L0194  cbz      x23, L0230
L0195  ldr      x3, [x19, #0x100]
L0196  mov      x1, x0
L0197  mov      x0, x23
L0198  mov      w2, w22
L0199  bl       MissionPageBoxItem::SetValue@M42592
L0200  ldr      x2, [x25]
L0201  mov      x0, x20
L0202  mov      w1, w22
L0203  bl       ext_0006
L0204  cbz      x0, L0230
L0205  cbz      x21, L0230
L0206  ldr      w10, [x21, #0x1c]
L0207  ldr      w1, [x0, #0x10]
L0208  ldr      x8, [x21, #0x10]
L0209  ldr      x9, [x26]
L0210  add      w10, w10, #1
L0211  str      w10, [x21, #0x1c]
L0212  cbz      x8, L0230
L0213  ldrsw    x10, [x21, #0x18]
L0214  ldr      w11, [x8, #0x18]
L0215  cmp      w10, w11
L0216  b.hs     L0222
L0217  add      w9, w10, #1
L0218  add      x8, x8, x10, lsl #2
L0219  str      w9, [x21, #0x18]
L0220  str      w1, [x8, #0x20]
L0221  b        L0227
L0222  ldr      x8, [x9, #0x20]
L0223  mov      x0, x21
L0224  ldr      x8, [x8, #0xc0]
L0225  ldr      x2, [x8, #0x70]
L0226  bl       ext_0011
L0227  ldr      x0, [x19, #0x110]
L0228  add      w22, w22, #1
L0229  cbnz     x0, L0177
L0230  bl       ext_0012
L0231  mov      x0, x19
L0232  mov      x1, x21
L0233  bl       MissionPage::UpdateSliderProgress@M42561
L0234  ldp      x19, x30, [sp, #0x50]
L0235  ldp      x21, x20, [sp, #0x40]
L0236  ldp      x23, x22, [sp, #0x30]
L0237  ldp      x25, x24, [sp, #0x20]
L0238  ldr      x26, [sp, #0x18]
L0239  ldr      d8, [sp, #0x10]
L0240  add      sp, sp, #0x60
L0241  ret
