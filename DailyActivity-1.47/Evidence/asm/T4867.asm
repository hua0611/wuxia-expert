; 42422  C4Game.MissionAchieveUI::CreateSwitch
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  adrp     x20, ext_0001
L0005  ldrb     w8, [x21, #0xdee]
L0006  ldr      x20, [x20, #0xde8]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0047
L0009  adrp     x0, ext_0002
L0010  ldr      x0, [x0, #0x318]
L0011  bl       ext_0003
L0012  adrp     x0, ext_0004
L0013  ldr      x0, [x0, #0x178]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0005
L0016  ldr      x0, [x0, #0x628]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0005
L0019  ldr      x0, [x0, #0x630]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0005
L0022  ldr      x0, [x0, #0x638]
L0023  bl       ext_0003
L0024  adrp     x0, ext_0005
L0025  ldr      x0, [x0, #0x640]
L0026  bl       ext_0003
L0027  adrp     x0, ext_0005
L0028  ldr      x0, [x0, #0x648]
L0029  bl       ext_0003
L0030  adrp     x0, ext_0005
L0031  ldr      x0, [x0, #0x650]
L0032  bl       ext_0003
L0033  adrp     x0, ext_0005
L0034  ldr      x0, [x0, #0x658]
L0035  bl       ext_0003
L0036  adrp     x0, ext_0005
L0037  ldr      x0, [x0, #0x660]
L0038  bl       ext_0003
L0039  adrp     x0, ext_0001
L0040  ldr      x0, [x0, #0xde0]
L0041  bl       ext_0003
L0042  adrp     x0, ext_0001
L0043  ldr      x0, [x0, #0xde8]
L0044  bl       ext_0003
L0045  mov      w8, #1
L0046  strb     w8, [x21, #0xdee]
L0047  ldr      x0, [x20]
L0048  ldr      x21, [x19, #0xf0]
L0049  ldr      x22, [x19, #0x100]
L0050  bl       ext_0006
L0051  mov      x1, x21
L0052  mov      x2, x22
L0053  mov      x3, x19
L0054  mov      x4, xzr
L0055  mov      x20, x0
L0056  bl       SwitchPageMgr::.ctor@M48282
L0057  str      x20, [x19, #0x108]
L0058  cbz      x20, L0285
L0059  adrp     x8, ext_0005
L0060  ldr      x8, [x8, #0x658]
L0061  mov      w2, #0xdab1
L0062  mov      w21, #0xdab1
L0063  movk     w2, #0x132, lsl #16
L0064  ldr      x3, [x8]
L0065  mov      x0, x20
L0066  mov      w1, wzr
L0067  movk     w21, #0x132, lsl #16
L0068  bl       ext_0007
L0069  ldr      x0, [x19, #0x110]
L0070  cbz      x0, L0285
L0071  adrp     x20, ext_0005
L0072  ldr      x20, [x20, #0x628]
L0073  ldr      w10, [x0, #0x1c]
L0074  ldr      x8, [x0, #0x10]
L0075  ldr      x9, [x20]
L0076  add      w10, w10, #1
L0077  str      w10, [x0, #0x1c]
L0078  cbz      x8, L0285
L0079  ldrsw    x10, [x0, #0x18]
L0080  ldr      w11, [x8, #0x18]
L0081  cmp      w10, w11
L0082  b.hs     L0088
L0083  add      w9, w10, #1
L0084  add      x8, x8, x10, lsl #2
L0085  str      w9, [x0, #0x18]
L0086  str      wzr, [x8, #0x20]
L0087  b        L0093
L0088  ldr      x8, [x9, #0x20]
L0089  mov      w1, wzr
L0090  ldr      x8, [x8, #0xc0]
L0091  ldr      x2, [x8, #0x70]
L0092  bl       ext_0008
L0093  ldr      x0, [x19, #0x108]
L0094  cbz      x0, L0285
L0095  adrp     x8, ext_0005
L0096  ldr      x8, [x8, #0x660]
L0097  mov      w2, #0x1803
L0098  mov      w1, #4
L0099  movk     w2, #0x141, lsl #16
L0100  ldr      x3, [x8]
L0101  bl       ext_0007
L0102  ldr      x0, [x19, #0x110]
L0103  cbz      x0, L0285
L0104  ldr      w10, [x0, #0x1c]
L0105  ldr      x8, [x0, #0x10]
L0106  ldr      x9, [x20]
L0107  add      w10, w10, #1
L0108  str      w10, [x0, #0x1c]
L0109  cbz      x8, L0285
L0110  ldrsw    x10, [x0, #0x18]
L0111  ldr      w11, [x8, #0x18]
L0112  adrp     x22, ext_0004
L0113  ldr      x22, [x22, #0x178]
L0114  cmp      w10, w11
L0115  b.hs     L0122
L0116  add      w9, w10, #1
L0117  add      x8, x8, x10, lsl #2
L0118  mov      w10, #4
L0119  str      w9, [x0, #0x18]
L0120  str      w10, [x8, #0x20]
L0121  b        L0127
L0122  ldr      x8, [x9, #0x20]
L0123  mov      w1, #4
L0124  ldr      x8, [x8, #0xc0]
L0125  ldr      x2, [x8, #0x70]
L0126  bl       ext_0008
L0127  ldr      x0, [x22]
L0128  bl       ext_0009
L0129  cbz      x0, L0285
L0130  mov      w1, #0x14d
L0131  mov      w2, wzr
L0132  mov      x3, xzr
L0133  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0134  tbz      w0, #0, L0167
L0135  ldr      x0, [x19, #0x108]
L0136  cbz      x0, L0285
L0137  adrp     x8, ext_0005
L0138  ldr      x8, [x8, #0x650]
L0139  mov      w2, #0xa711
L0140  mov      w1, #1
L0141  movk     w2, #0x138, lsl #16
L0142  ldr      x3, [x8]
L0143  bl       ext_0007
L0144  ldr      x0, [x19, #0x110]
L0145  cbz      x0, L0285
L0146  ldr      w10, [x0, #0x1c]
L0147  ldr      x8, [x0, #0x10]
L0148  ldr      x9, [x20]
L0149  add      w10, w10, #1
L0150  str      w10, [x0, #0x1c]
L0151  cbz      x8, L0285
L0152  ldrsw    x10, [x0, #0x18]
L0153  ldr      w11, [x8, #0x18]
L0154  cmp      w10, w11
L0155  b.hs     L0162
L0156  add      w9, w10, #1
L0157  add      x8, x8, x10, lsl #2
L0158  mov      w10, #1
L0159  str      w9, [x0, #0x18]
L0160  str      w10, [x8, #0x20]
L0161  b        L0167
L0162  ldr      x8, [x9, #0x20]
L0163  mov      w1, #1
L0164  ldr      x8, [x8, #0xc0]
L0165  ldr      x2, [x8, #0x70]
L0166  bl       ext_0008
L0167  ldr      x0, [x22]
L0168  bl       ext_0009
L0169  cbz      x0, L0285
L0170  mov      w1, #0x156
L0171  mov      w2, wzr
L0172  mov      x3, xzr
L0173  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0174  tbz      w0, #0, L0207
L0175  ldr      x0, [x19, #0x108]
L0176  cbz      x0, L0285
L0177  adrp     x8, ext_0005
L0178  ldr      x8, [x8, #0x648]
L0179  mov      w2, #0x7bd1
L0180  mov      w1, #2
L0181  movk     w2, #0x13a, lsl #16
L0182  ldr      x3, [x8]
L0183  bl       ext_0007
L0184  ldr      x0, [x19, #0x110]
L0185  cbz      x0, L0285
L0186  ldr      w10, [x0, #0x1c]
L0187  ldr      x8, [x0, #0x10]
L0188  ldr      x9, [x20]
L0189  add      w10, w10, #1
L0190  str      w10, [x0, #0x1c]
L0191  cbz      x8, L0285
L0192  ldrsw    x10, [x0, #0x18]
L0193  ldr      w11, [x8, #0x18]
L0194  cmp      w10, w11
L0195  b.hs     L0202
L0196  add      w9, w10, #1
L0197  add      x8, x8, x10, lsl #2
L0198  mov      w10, #2
L0199  str      w9, [x0, #0x18]
L0200  str      w10, [x8, #0x20]
L0201  b        L0207
L0202  ldr      x8, [x9, #0x20]
L0203  mov      w1, #2
L0204  ldr      x8, [x8, #0xc0]
L0205  ldr      x2, [x8, #0x70]
L0206  bl       ext_0008
L0207  ldr      x0, [x22]
L0208  bl       ext_0009
L0209  cbz      x0, L0285
L0210  mov      w1, #0x161
L0211  mov      w2, wzr
L0212  mov      x3, xzr
L0213  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0214  tbz      w0, #0, L0246
L0215  ldr      x0, [x19, #0x108]
L0216  cbz      x0, L0285
L0217  adrp     x8, ext_0005
L0218  ldr      x8, [x8, #0x640]
L0219  add      w2, w21, #1
L0220  mov      w1, #3
L0221  ldr      x3, [x8]
L0222  bl       ext_0007
L0223  ldr      x0, [x19, #0x110]
L0224  cbz      x0, L0285
L0225  ldr      w10, [x0, #0x1c]
L0226  ldr      x8, [x0, #0x10]
L0227  ldr      x9, [x20]
L0228  add      w10, w10, #1
L0229  str      w10, [x0, #0x1c]
L0230  cbz      x8, L0285
L0231  ldrsw    x10, [x0, #0x18]
L0232  ldr      w11, [x8, #0x18]
L0233  cmp      w10, w11
L0234  b.hs     L0241
L0235  add      w9, w10, #1
L0236  add      x8, x8, x10, lsl #2
L0237  mov      w10, #3
L0238  str      w9, [x0, #0x18]
L0239  str      w10, [x8, #0x20]
L0240  b        L0246
L0241  ldr      x8, [x9, #0x20]
L0242  mov      w1, #3
L0243  ldr      x8, [x8, #0xc0]
L0244  ldr      x2, [x8, #0x70]
L0245  bl       ext_0008
L0246  ldr      x0, [x19, #0x110]
L0247  cbz      x0, L0285
L0248  ldr      w8, [x0, #0x18]
L0249  cmp      w8, #1
L0250  b.lt     L0267
L0251  adrp     x8, ext_0005
L0252  ldr      x8, [x8, #0x638]
L0253  ldr      x20, [x19, #0x108]
L0254  mov      w1, wzr
L0255  ldr      x2, [x8]
L0256  bl       ext_0010
L0257  cbz      x20, L0285
L0258  adrp     x8, ext_0001
L0259  ldr      x8, [x8, #0xde0]
L0260  ldr      x2, [x19, #0xf8]
L0261  mov      w1, w0
L0262  mov      w3, #1
L0263  ldr      x5, [x8]
L0264  mov      w4, #1
L0265  mov      x0, x20
L0266  bl       ext_0011
L0267  mov      x0, x19
L0268  bl       MissionAchieveUI::CheckRedNode@M42424
L0269  ldr      x0, [x19, #0x108]
L0270  cbz      x0, L0285
L0271  adrp     x8, ext_0002
L0272  ldr      x8, [x8, #0x318]
L0273  ldp      x19, x30, [sp, #0x20]
L0274  ldp      x21, x20, [sp, #0x10]
L0275  mov      w9, #0x1c
L0276  ldr      x8, [x8]
L0277  mov      x2, xzr
L0278  ldr      x8, [x8, #0xb8]
L0279  ldr      w8, [x8, #0x2c]
L0280  cmp      w8, #5
L0281  mov      w8, #0x18
L0282  csel     w1, w8, w9, eq
L0283  ldr      x22, [sp], #0x30
L0284  b        SwitchPageMgr::SetTabFontSize@M48299
L0285  bl       ext_0012

; 42423  C4Game.MissionAchieveUI::CheckIsOpen
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_0000
L0003  ldrb     w8, [x21, #0xdef]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0x678]
L0009  bl       ext_0002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xdef]
L0012  ldr      x0, [x20, #0x110]
L0013  cbz      x0, L0021
L0014  adrp     x8, ext_0001
L0015  ldr      x8, [x8, #0x678]
L0016  mov      w1, w19
L0017  ldp      x19, x30, [sp, #0x10]
L0018  ldr      x2, [x8]
L0019  ldp      x21, x20, [sp], #0x20
L0020  b        ext_0003
L0021  bl       ext_0004

; 42424  C4Game.MissionAchieveUI::CheckRedNode
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  ldr      x0, [x0, #0x108]
L0003  cbz      x0, L0038
L0004  mov      w2, #0x29
L0005  mov      w1, wzr
L0006  mov      w3, wzr
L0007  mov      x4, xzr
L0008  bl       SwitchPageMgr::SetTabNofityType@M48296
L0009  ldr      x0, [x19, #0x108]
L0010  cbz      x0, L0040
L0011  mov      w1, #3
L0012  mov      w2, #0x2c
L0013  mov      w3, wzr
L0014  mov      x4, xzr
L0015  bl       SwitchPageMgr::SetTabNofityType@M48296
L0016  ldr      x0, [x19, #0x108]
L0017  cbz      x0, L0040
L0018  mov      w1, #2
L0019  mov      w2, #0x2b
L0020  mov      w3, wzr
L0021  mov      x4, xzr
L0022  bl       SwitchPageMgr::SetTabNofityType@M48296
L0023  ldr      x0, [x19, #0x108]
L0024  cbz      x0, L0040
L0025  mov      w1, #1
L0026  mov      w2, #0x2a
L0027  mov      w3, wzr
L0028  mov      x4, xzr
L0029  bl       SwitchPageMgr::SetTabNofityType@M48296
L0030  ldr      x0, [x19, #0x108]
L0031  cbz      x0, L0040
L0032  mov      w1, #4
L0033  mov      w2, #0x2d
L0034  mov      w3, wzr
L0035  mov      x4, xzr
L0036  ldp      x19, x30, [sp], #0x10
L0037  b        SwitchPageMgr::SetTabNofityType@M48296
L0038  ldp      x19, x30, [sp], #0x10
L0039  ret
L0040  bl       ext_0000

; 42425  C4Game.MissionAchieveUI::Init
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_0000
L0003  ldrb     w8, [x21, #0xdf0]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0x630]
L0009  bl       ext_0002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xdf0]
L0012  ldr      x8, [x20, #0x108]
L0013  cbz      x8, L0034
L0014  ldr      x8, [x20, #0x110]
L0015  cbz      x8, L0039
L0016  ldr      w8, [x8, #0x18]
L0017  cmp      w8, #1
L0018  b.lt     L0031
L0019  mov      x0, x20
L0020  mov      w1, w19
L0021  bl       MissionAchieveUI::CheckIsOpen@M42423
L0022  tbz      w0, #0, L0031
L0023  ldr      x0, [x20, #0x108]
L0024  cbz      x0, L0039
L0025  ldr      x8, [x0]
L0026  mov      w1, w19
L0027  ldp      x19, x30, [sp, #0x10]
L0028  ldp      x3, x2, [x8, #0x178]
L0029  ldp      x21, x20, [sp], #0x20
L0030  br       x3
L0031  ldp      x19, x30, [sp, #0x10]
L0032  ldp      x21, x20, [sp], #0x20
L0033  ret
L0034  ldp      x19, x30, [sp, #0x10]
L0035  mov      x0, x20
L0036  mov      x1, xzr
L0037  ldp      x21, x20, [sp], #0x20
L0038  b        UIWindow::Close@M22613
L0039  bl       ext_0003
