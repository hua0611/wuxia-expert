; 48053  C4Game.SuperWelfareNewUI::OnCreate
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x20, ext_0000
L0007  ldrb     w8, [x20, #0xeca]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0072
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0xdb8]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0003
L0014  ldr      x0, [x0, #0x318]
L0015  bl       ext_0002
L0016  adrp     x0, ext_0004
L0017  ldr      x0, [x0, #0x760]
L0018  bl       ext_0002
L0019  adrp     x0, ext_0005
L0020  ldr      x0, [x0, #0xfe8]
L0021  bl       ext_0002
L0022  adrp     x0, ext_0003
L0023  ldr      x0, [x0, #0x528]
L0024  bl       ext_0002
L0025  adrp     x0, ext_0006
L0026  ldr      x0, [x0, #0x938]
L0027  bl       ext_0002
L0028  adrp     x0, ext_0006
L0029  ldr      x0, [x0, #0x940]
L0030  bl       ext_0002
L0031  adrp     x0, ext_0006
L0032  ldr      x0, [x0, #0x948]
L0033  bl       ext_0002
L0034  adrp     x0, ext_0007
L0035  ldr      x0, [x0, #0xf90]
L0036  bl       ext_0002
L0037  adrp     x0, ext_0006
L0038  ldr      x0, [x0, #0x950]
L0039  bl       ext_0002
L0040  adrp     x0, ext_0001
L0041  ldr      x0, [x0, #0xde8]
L0042  bl       ext_0002
L0043  adrp     x0, ext_0008
L0044  ldr      x0, [x0, #0xfc8]
L0045  bl       ext_0002
L0046  adrp     x0, ext_0004
L0047  ldr      x0, [x0, #0xb80]
L0048  bl       ext_0002
L0049  adrp     x0, ext_0009
L0050  ldr      x0, [x0, #0xa40]
L0051  bl       ext_0002
L0052  adrp     x0, ext_0009
L0053  ldr      x0, [x0, #0xa48]
L0054  bl       ext_0002
L0055  adrp     x0, ext_0010
L0056  ldr      x0, [x0, #0x4f8]
L0057  bl       ext_0002
L0058  adrp     x0, ext_0011
L0059  ldr      x0, [x0, #0x890]
L0060  bl       ext_0002
L0061  adrp     x0, ext_0012
L0062  ldr      x0, [x0, #0x510]
L0063  bl       ext_0002
L0064  adrp     x0, ext_0010
L0065  ldr      x0, [x0, #0x500]
L0066  bl       ext_0002
L0067  adrp     x0, ext_0011
L0068  ldr      x0, [x0, #0x8a8]
L0069  bl       ext_0002
L0070  mov      w8, #1
L0071  strb     w8, [x20, #0xeca]
L0072  ldr      x0, [x19, #0x110]
L0073  cbz      x0, L0347
L0074  mov      x1, xzr
L0075  bl       ext_0013
L0076  cbz      x0, L0347
L0077  adrp     x25, ext_0004
L0078  ldr      x25, [x25, #0x760]
L0079  mov      w1, wzr
L0080  mov      x2, xzr
L0081  bl       ext_0014
L0082  ldr      x0, [x25]
L0083  bl       ext_0015
L0084  cbz      x0, L0347
L0085  adrp     x24, ext_0003
L0086  adrp     x23, ext_0007
L0087  ldr      x24, [x24, #0x318]
L0088  ldr      x23, [x23, #0xf90]
L0089  mov      x1, xzr
L0090  bl       LocalizationManager::IsThaAndVn@M19521
L0091  tbnz     w0, #0, L0097
L0092  ldr      x8, [x24]
L0093  ldr      x8, [x8, #0xb8]
L0094  ldr      w8, [x8, #0x2c]
L0095  cmp      w8, #5
L0096  b.ne     L0189
L0097  adrp     x8, ext_0012
L0098  ldr      x8, [x8, #0x510]
L0099  adrp     x9, ext_0011
L0100  ldr      x9, [x9, #0x890]
L0101  mov      x2, xzr
L0102  ldr      x20, [x8]
L0103  ldr      x1, [x9]
L0104  mov      x0, x20
L0105  bl       ext_0016
L0106  mov      x1, x0
L0107  mov      x0, x19
L0108  mov      x2, xzr
L0109  bl       UIWindowBase::FindChild@M22526
L0110  ldr      x8, [x23]
L0111  mov      x21, x0
L0112  ldr      w9, [x8, #0xe0]
L0113  cbnz     w9, L0116
L0114  mov      x0, x8
L0115  bl       ext_0017
L0116  mov      x0, x21
L0117  mov      x1, xzr
L0118  mov      x2, xzr
L0119  bl       ext_0018
L0120  tbz      w0, #0, L0129
L0121  cbz      x21, L0347
L0122  mov      x0, x21
L0123  mov      x1, xzr
L0124  bl       ext_0019
L0125  cbz      x0, L0347
L0126  mov      w1, wzr
L0127  mov      x2, xzr
L0128  bl       ext_0014
L0129  adrp     x8, ext_0011
L0130  ldr      x8, [x8, #0x8a8]
L0131  mov      x0, x20
L0132  mov      x2, xzr
L0133  ldr      x1, [x8]
L0134  bl       ext_0016
L0135  mov      x1, x0
L0136  mov      x0, x19
L0137  mov      x2, xzr
L0138  bl       UIWindowBase::FindChild@M22526
L0139  ldr      x8, [x23]
L0140  mov      x21, x0
L0141  ldr      w9, [x8, #0xe0]
L0142  cbnz     w9, L0145
L0143  mov      x0, x8
L0144  bl       ext_0017
L0145  mov      x0, x21
L0146  mov      x1, xzr
L0147  mov      x2, xzr
L0148  bl       ext_0018
L0149  tbz      w0, #0, L0158
L0150  cbz      x21, L0347
L0151  mov      x0, x21
L0152  mov      x1, xzr
L0153  bl       ext_0019
L0154  cbz      x0, L0347
L0155  mov      w1, wzr
L0156  mov      x2, xzr
L0157  bl       ext_0014
L0158  adrp     x8, ext_0009
L0159  ldr      x8, [x8, #0xa40]
L0160  adrp     x22, ext_0004
L0161  adrp     x21, ext_0009
L0162  mov      x0, x20
L0163  ldr      x1, [x8]
L0164  ldr      x22, [x22, #0xb80]
L0165  ldr      x21, [x21, #0xa48]
L0166  mov      x2, xzr
L0167  bl       ext_0016
L0168  ldr      x2, [x22]
L0169  mov      x1, x0
L0170  mov      x0, x19
L0171  bl       ext_0020
L0172  ldr      x1, [x21]
L0173  mov      x21, x0
L0174  mov      x0, x20
L0175  mov      x2, xzr
L0176  bl       ext_0016
L0177  ldr      x2, [x22]
L0178  mov      x1, x0
L0179  mov      x0, x19
L0180  bl       ext_0020
L0181  mov      x1, x21
L0182  mov      x20, x0
L0183  bl       SuperWelfareNewUI::ResetThaText@M48052
L0184  mov      x1, x20
L0185  bl       SuperWelfareNewUI::ResetThaText@M48052
L0186  ldr      x8, [x24]
L0187  ldr      x8, [x8, #0xb8]
L0188  ldr      w8, [x8, #0x2c]
L0189  adrp     x26, ext_0008
L0190  ldr      x26, [x26, #0xfc8]
L0191  cmp      w8, #4
L0192  b.ne     L0216
L0193  adrp     x8, ext_0010
L0194  ldr      x8, [x8, #0x500]
L0195  ldr      x2, [x26]
L0196  mov      x0, x19
L0197  ldr      x1, [x8]
L0198  bl       ext_0020
L0199  ldr      x8, [x23]
L0200  mov      x20, x0
L0201  ldr      w9, [x8, #0xe0]
L0202  cbnz     w9, L0205
L0203  mov      x0, x8
L0204  bl       ext_0017
L0205  mov      x0, x20
L0206  mov      x1, xzr
L0207  mov      x2, xzr
L0208  bl       ext_0018
L0209  tbz      w0, #0, L0216
L0210  cbz      x20, L0347
L0211  ldr      x8, [x20]
L0212  mov      x0, x20
L0213  ldr      x9, [x8, #0x408]
L0214  ldr      x1, [x8, #0x410]
L0215  blr      x9
L0216  adrp     x8, ext_0001
L0217  ldr      x8, [x8, #0xde8]
L0218  adrp     x24, ext_0001
L0219  adrp     x27, ext_0006
L0220  ldr      x21, [x19, #0x108]
L0221  ldr      x0, [x8]
L0222  ldr      x22, [x19, #0xf0]
L0223  ldr      x24, [x24, #0xdb8]
L0224  ldr      x27, [x27, #0x950]
L0225  bl       ext_0021
L0226  mov      x1, x21
L0227  mov      x2, x22
L0228  mov      x3, x19
L0229  mov      x4, xzr
L0230  mov      x20, x0
L0231  bl       SwitchPageMgr::.ctor@M48282
L0232  str      x20, [x19, #0x120]
L0233  ldr      x0, [x24]
L0234  bl       ext_0021
L0235  ldr      x2, [x27]
L0236  mov      x1, x19
L0237  mov      x3, xzr
L0238  mov      x21, x0
L0239  bl       ext_0022
L0240  cbz      x20, L0347
L0241  adrp     x24, ext_0006
L0242  adrp     x29, ext_0006
L0243  adrp     x22, ext_0005
L0244  adrp     x28, ext_0010
L0245  adrp     x27, ext_0003
L0246  ldr      x24, [x24, #0x948]
L0247  ldr      x29, [x29, #0x938]
L0248  ldr      x22, [x22, #0xfe8]
L0249  ldr      x28, [x28, #0x4f8]
L0250  ldr      x27, [x27, #0x528]
L0251  mov      x0, x20
L0252  mov      x1, x21
L0253  mov      x2, xzr
L0254  bl       SwitchPageMgr::AddSwitchAction@M48283
L0255  mov      w20, #1
L0256  mov      x0, x19
L0257  mov      w1, w20
L0258  bl       SuperWelfareNewUI::CreateTabByType@M48054
L0259  add      w20, w20, #1
L0260  cmp      w20, #0x12
L0261  b.ne     L0256
L0262  mov      x0, x19
L0263  bl       SuperWelfareNewUI::RefreshRedPoint@M48059
L0264  ldr      x0, [x19, #0x130]
L0265  cbz      x0, L0347
L0266  ldr      w8, [x0, #0x18]
L0267  cmp      w8, #1
L0268  b.lt     L0288
L0269  ldr      x2, [x24]
L0270  mov      w1, wzr
L0271  bl       ext_0023
L0272  ldr      w1, [x19, #0x128]
L0273  mov      w20, w0
L0274  cbz      w1, L0282
L0275  ldr      x0, [x19, #0x130]
L0276  cbz      x0, L0347
L0277  ldr      x2, [x29]
L0278  bl       ext_0024
L0279  tbz      w0, #0, L0282
L0280  ldr      w20, [x19, #0x128]
L0281  str      wzr, [x19, #0x128]
L0282  ldr      x0, [x19, #0x120]
L0283  cbz      x0, L0347
L0284  ldr      x8, [x0]
L0285  mov      w1, w20
L0286  ldp      x9, x2, [x8, #0x178]
L0287  blr      x9
L0288  mov      x0, xzr
L0289  bl       AudioSys::get_GameMgr@M1695
L0290  cbz      x0, L0347
L0291  mov      w1, #0x132
L0292  mov      x2, xzr
L0293  bl       AudioMgr::PlayUISoundEffect@M1627
L0294  ldr      x0, [x25]
L0295  bl       ext_0015
L0296  cbz      x0, L0347
L0297  mov      x1, xzr
L0298  bl       LocalizationManager::IsThaAndVn@M19521
L0299  tbnz     w0, #0, L0307
L0300  adrp     x8, ext_0003
L0301  ldr      x8, [x8, #0x318]
L0302  ldr      x8, [x8]
L0303  ldr      x8, [x8, #0xb8]
L0304  ldr      w8, [x8, #0x2c]
L0305  cmp      w8, #5
L0306  b.ne     L0336
L0307  ldr      x1, [x28]
L0308  ldr      x2, [x26]
L0309  mov      x0, x19
L0310  bl       ext_0020
L0311  ldr      x8, [x23]
L0312  mov      x19, x0
L0313  ldr      w9, [x8, #0xe0]
L0314  cbnz     w9, L0317
L0315  mov      x0, x8
L0316  bl       ext_0017
L0317  mov      x0, x19
L0318  mov      x1, xzr
L0319  mov      x2, xzr
L0320  bl       ext_0018
L0321  tbz      w0, #0, L0336
L0322  cbz      x19, L0347
L0323  ldr      x8, [x19]
L0324  mov      x0, x19
L0325  ldr      x9, [x8, #0x408]
L0326  ldr      x1, [x8, #0x410]
L0327  blr      x9
L0328  ldr      x1, [x27]
L0329  mov      x0, x19
L0330  bl       ext_0025
L0331  cbz      x0, L0347
L0332  fmov     s0, #28.00000000
L0333  fmov     s1, #12.00000000
L0334  mov      x1, xzr
L0335  bl       ext_0026
L0336  ldr      x0, [x22]
L0337  bl       ext_0015
L0338  cbz      x0, L0347
L0339  ldp      x29, x30, [sp, #0x50]
L0340  ldp      x20, x19, [sp, #0x40]
L0341  ldp      x22, x21, [sp, #0x30]
L0342  ldp      x24, x23, [sp, #0x20]
L0343  ldp      x26, x25, [sp, #0x10]
L0344  mov      x1, xzr
L0345  ldp      x28, x27, [sp], #0x60
L0346  b        ComingBackDataMgr::RefreshInviteDailyRed@M13137
L0347  bl       ext_0027

; 48054  C4Game.SuperWelfareNewUI::CreateTabByType
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_0000
L0006  ldrb     w8, [x21, #0xecb]
L0007  mov      w19, w1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0084
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0xbb8]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0003
L0014  ldr      x0, [x0, #0x958]
L0015  bl       ext_0002
L0016  adrp     x0, ext_0004
L0017  ldr      x0, [x0, #0x7e8]
L0018  bl       ext_0002
L0019  adrp     x0, ext_0005
L0020  ldr      x0, [x0, #0x640]
L0021  bl       ext_0002
L0022  adrp     x0, ext_0003
L0023  ldr      x0, [x0, #0x960]
L0024  bl       ext_0002
L0025  adrp     x0, ext_0003
L0026  ldr      x0, [x0, #0x968]
L0027  bl       ext_0002
L0028  adrp     x0, ext_0003
L0029  ldr      x0, [x0, #0x970]
L0030  bl       ext_0002
L0031  adrp     x0, ext_0003
L0032  ldr      x0, [x0, #0x978]
L0033  bl       ext_0002
L0034  adrp     x0, ext_0006
L0035  ldr      x0, [x0, #0x580]
L0036  bl       ext_0002
L0037  adrp     x0, ext_0003
L0038  ldr      x0, [x0, #0x980]
L0039  bl       ext_0002
L0040  adrp     x0, ext_0003
L0041  ldr      x0, [x0, #0x988]
L0042  bl       ext_0002
L0043  adrp     x0, ext_0003
L0044  ldr      x0, [x0, #0x990]
L0045  bl       ext_0002
L0046  adrp     x0, ext_0003
L0047  ldr      x0, [x0, #0x998]
L0048  bl       ext_0002
L0049  adrp     x0, ext_0003
L0050  ldr      x0, [x0, #0x570]
L0051  bl       ext_0002
L0052  adrp     x0, ext_0003
L0053  ldr      x0, [x0, #0x9a0]
L0054  bl       ext_0002
L0055  adrp     x0, ext_0003
L0056  ldr      x0, [x0, #0x9a8]
L0057  bl       ext_0002
L0058  adrp     x0, ext_0003
L0059  ldr      x0, [x0, #0x9b0]
L0060  bl       ext_0002
L0061  adrp     x0, ext_0007
L0062  ldr      x0, [x0, #0xb70]
L0063  bl       ext_0002
L0064  adrp     x0, ext_0003
L0065  ldr      x0, [x0, #0x9b8]
L0066  bl       ext_0002
L0067  adrp     x0, ext_0003
L0068  ldr      x0, [x0, #0x9c0]
L0069  bl       ext_0002
L0070  adrp     x0, ext_0003
L0071  ldr      x0, [x0, #0x9c8]
L0072  bl       ext_0002
L0073  adrp     x0, ext_0003
L0074  ldr      x0, [x0, #0x9d0]
L0075  bl       ext_0002
L0076  adrp     x0, ext_0003
L0077  ldr      x0, [x0, #0x9d8]
L0078  bl       ext_0002
L0079  adrp     x0, ext_0003
L0080  ldr      x0, [x0, #0x9e0]
L0081  bl       ext_0002
L0082  mov      w8, #1
L0083  strb     w8, [x21, #0xecb]
L0084  sub      w22, w19, #1
L0085  cmp      w22, #0x10
L0086  b.hi     L0284
L0087  mov      w8, #0xffe7
L0088  movk     w8, #1, lsl #16
L0089  lsr      w8, w8, w22
L0090  tbz      w8, #0, L0284
L0091  adrp     x10, ext_0008
L0092  adrp     x8, ext_0008
L0093  adrp     x9, ext_0008
L0094  add      x10, x10, #0x87c
L0095  add      x8, x8, #0x7f4
L0096  add      x9, x9, #0x838
L0097  ldr      w21, [x10, w22, sxtw #2]
L0098  ldr      w3, [x8, w22, sxtw #2]
L0099  ldr      w2, [x9, w22, sxtw #2]
L0100  mov      w1, w21
L0101  bl       SuperWelfareNewUI::CheckPageOpen@M48055
L0102  tbz      w0, #0, L0284
L0103  adrp     x8, ext_0004
L0104  ldr      x8, [x8, #0x7e8]
L0105  ldr      x0, [x8]
L0106  bl       ext_0009
L0107  cbz      x0, L0449
L0108  mov      w1, w21
L0109  mov      x2, xzr
L0110  bl       FuncOpenCfgMgr::GetFuncOpenCfg@M4938
L0111  cbz      x0, L0284
L0112  adrp     x24, ext_0001
L0113  adrp     x25, ext_0003
L0114  adrp     x26, ext_0003
L0115  ldr      x24, [x24, #0xbb8]
L0116  ldr      x25, [x25, #0x9d8]
L0117  ldr      x26, [x26, #0x9c8]
L0118  mov      x21, x0
L0119  cmp      w19, #0x11
L0120  b.ne     L0152
L0121  ldr      x0, [x20, #0x120]
L0122  cbz      x0, L0449
L0123  adrp     x8, ext_0003
L0124  ldr      x8, [x8, #0x998]
L0125  ldr      x2, [x21, #0x18]
L0126  mov      w1, #0x11
L0127  ldr      x4, [x8]
L0128  mov      x3, xzr
L0129  bl       ext_0010
L0130  ldr      x0, [x20, #0x120]
L0131  cbz      x0, L0449
L0132  adrp     x8, ext_0007
L0133  ldr      x8, [x8, #0xb70]
L0134  ldr      x2, [x20, #0x110]
L0135  mov      w1, w19
L0136  mov      w3, wzr
L0137  ldr      x5, [x8]
L0138  mov      w4, wzr
L0139  bl       ext_0011
L0140  cmp      w19, #0x11
L0141  b.ne     L0171
L0142  ldr      x0, [x20, #0x120]
L0143  cbz      x0, L0449
L0144  adrp     x8, ext_0003
L0145  adrp     x9, ext_0003
L0146  ldr      x8, [x8, #0x9b8]
L0147  ldr      x9, [x9, #0x9d0]
L0148  mov      w1, #0x11
L0149  ldr      x2, [x8]
L0150  ldr      x3, [x9]
L0151  b        L0264
L0152  cmp      w22, #0xf
L0153  b.hi     L0130
L0154  adrp     x9, ext_0008
L0155  adrp     x8, ext_0005
L0156  add      x9, x9, #0x7c4
L0157  adrp     x27, ext_0006
L0158  ldr      x8, [x8, #0x640]
L0159  adr      x10, L0130
L0160  ldrh     w11, [x9, x22, lsl #1]
L0161  add      x10, x10, x11, lsl #2
L0162  ldr      x27, [x27, #0x580]
L0163  br       x10
L0164  ldr      x0, [x20, #0x120]
L0165  cbz      x0, L0449
L0166  adrp     x8, ext_0003
L0167  ldr      x8, [x8, #0x990]
L0168  ldr      x2, [x21, #0x18]
L0169  mov      w1, #1
L0170  b        L0127
L0171  sub      w8, w19, #7
L0172  cmp      w8, #3
L0173  b.hi     L0244
L0174  adrp     x9, ext_0008
L0175  add      x9, x9, #0x7e4
L0176  adr      x10, L0180
L0177  ldrb     w11, [x9, x8]
L0178  add      x10, x10, x11, lsl #2
L0179  br       x10
L0180  ldr      x0, [x24]
L0181  ldr      x21, [x20, #0x120]
L0182  bl       ext_0012
L0183  cbz      x0, L0449
L0184  mov      w1, #1
L0185  mov      x2, xzr
L0186  bl       WelfareDataMgr::GetCollectIcon@M14293
L0187  ldr      x8, [x24]
L0188  mov      x22, x0
L0189  mov      x0, x8
L0190  bl       ext_0012
L0191  cbz      x0, L0449
L0192  mov      w1, #1
L0193  mov      x2, xzr
L0194  bl       WelfareDataMgr::GetCollectSelectedIcon@M14294
L0195  cbz      x21, L0449
L0196  mov      x3, x0
L0197  mov      w1, #7
L0198  b        L0236
L0199  ldr      x0, [x24]
L0200  ldr      x21, [x20, #0x120]
L0201  bl       ext_0012
L0202  cbz      x0, L0449
L0203  mov      w1, #2
L0204  mov      x2, xzr
L0205  bl       WelfareDataMgr::GetCollectIcon@M14293
L0206  ldr      x8, [x24]
L0207  mov      x22, x0
L0208  mov      x0, x8
L0209  bl       ext_0012
L0210  cbz      x0, L0449
L0211  mov      w1, #2
L0212  mov      x2, xzr
L0213  bl       WelfareDataMgr::GetCollectSelectedIcon@M14294
L0214  cbz      x21, L0449
L0215  mov      x3, x0
L0216  mov      w1, #8
L0217  b        L0236
L0218  ldr      x0, [x24]
L0219  ldr      x21, [x20, #0x120]
L0220  bl       ext_0012
L0221  cbz      x0, L0449
L0222  mov      w1, #3
L0223  mov      x2, xzr
L0224  bl       WelfareDataMgr::GetCollectIcon@M14293
L0225  ldr      x8, [x24]
L0226  mov      x22, x0
L0227  mov      x0, x8
L0228  bl       ext_0012
L0229  cbz      x0, L0449
L0230  mov      w1, #3
L0231  mov      x2, xzr
L0232  bl       WelfareDataMgr::GetCollectSelectedIcon@M14294
L0233  cbz      x21, L0449
L0234  mov      x3, x0
L0235  mov      w1, #9
L0236  mov      x0, x21
L0237  b        L0263
L0238  ldr      x0, [x20, #0x120]
L0239  cbz      x0, L0449
L0240  ldr      x2, [x25]
L0241  ldr      x3, [x26]
L0242  mov      w1, #0xa
L0243  b        L0264
L0244  adrp     x8, ext_0003
L0245  ldr      x8, [x8, #0x9c0]
L0246  ldr      x23, [x21, #0x20]
L0247  adrp     x22, ext_0003
L0248  ldr      x21, [x20, #0x120]
L0249  ldr      x1, [x8]
L0250  ldr      x22, [x22, #0x9e0]
L0251  mov      x0, x23
L0252  mov      x2, xzr
L0253  bl       ext_0013
L0254  ldr      x1, [x22]
L0255  mov      x22, x0
L0256  mov      x0, x23
L0257  mov      x2, xzr
L0258  bl       ext_0013
L0259  cbz      x21, L0449
L0260  mov      x3, x0
L0261  mov      x0, x21
L0262  mov      w1, w19
L0263  mov      x2, x22
L0264  mov      x4, xzr
L0265  bl       SwitchPageMgr::SetTabIcon@M48298
L0266  ldr      x0, [x20, #0x130]
L0267  cbz      x0, L0449
L0268  adrp     x9, ext_0003
L0269  ldr      x9, [x9, #0x958]
L0270  ldr      w10, [x0, #0x1c]
L0271  ldr      x8, [x0, #0x10]
L0272  ldr      x9, [x9]
L0273  add      w10, w10, #1
L0274  str      w10, [x0, #0x1c]
L0275  cbz      x8, L0449
L0276  ldrsw    x10, [x0, #0x18]
L0277  ldr      w11, [x8, #0x18]
L0278  cmp      w10, w11
L0279  b.hs     L0290
L0280  add      w9, w10, #1
L0281  add      x8, x8, x10, lsl #2
L0282  str      w9, [x0, #0x18]
L0283  str      w19, [x8, #0x20]
L0284  ldp      x19, x30, [sp, #0x40]
L0285  ldp      x21, x20, [sp, #0x30]
L0286  ldp      x23, x22, [sp, #0x20]
L0287  ldp      x25, x24, [sp, #0x10]
L0288  ldp      x27, x26, [sp], #0x50
L0289  ret
L0290  ldr      x8, [x9, #0x20]
L0291  mov      w1, w19
L0292  ldp      x19, x30, [sp, #0x40]
L0293  ldp      x21, x20, [sp, #0x30]
L0294  ldr      x8, [x8, #0xc0]
L0295  ldp      x23, x22, [sp, #0x20]
L0296  ldp      x25, x24, [sp, #0x10]
L0297  ldr      x2, [x8, #0x70]
L0298  ldp      x27, x26, [sp], #0x50
L0299  b        ext_0014
L0300  ldr      x0, [x20, #0x120]
L0301  cbz      x0, L0449
L0302  adrp     x8, ext_0003
L0303  ldr      x8, [x8, #0x9a8]
L0304  ldr      x2, [x21, #0x18]
L0305  mov      w1, #2
L0306  b        L0127
L0307  ldr      x0, [x20, #0x120]
L0308  cbz      x0, L0449
L0309  ldr      x2, [x25]
L0310  ldr      x3, [x26]
L0311  mov      w1, #3
L0312  mov      x4, xzr
L0313  bl       SwitchPageMgr::SetTabIcon@M48298
L0314  ldr      x22, [x20, #0x120]
L0315  mov      w0, #0x3abf
L0316  movk     w0, #0x141, lsl #16
L0317  mov      x1, xzr
L0318  bl       G::R@M201
L0319  cbz      x22, L0449
L0320  adrp     x8, ext_0003
L0321  ldr      x8, [x8, #0x968]
L0322  mov      x2, x0
L0323  mov      w1, #3
L0324  ldr      x4, [x8]
L0325  b        L0395
L0326  ldr      x0, [x20, #0x120]
L0327  cbz      x0, L0449
L0328  adrp     x8, ext_0003
L0329  ldr      x8, [x8, #0x570]
L0330  ldr      x2, [x21, #0x18]
L0331  mov      w1, #6
L0332  b        L0127
L0333  ldr      x0, [x8]
L0334  ldr      x22, [x20, #0x120]
L0335  bl       ext_0009
L0336  ldr      x8, [x24]
L0337  mov      x23, x0
L0338  mov      x0, x8
L0339  bl       ext_0012
L0340  cbz      x0, L0449
L0341  mov      w1, #1
L0342  mov      x2, xzr
L0343  bl       WelfareDataMgr::GetCollectTitle@M14297
L0344  cbz      x23, L0449
L0345  mov      w1, w0
L0346  mov      x0, x23
L0347  mov      x2, xzr
L0348  bl       TextConfigMgr::GetText@M19652
L0349  cbz      x22, L0449
L0350  ldr      x4, [x27]
L0351  mov      x2, x0
L0352  mov      w1, #7
L0353  b        L0395
L0354  ldr      x0, [x8]
L0355  ldr      x22, [x20, #0x120]
L0356  bl       ext_0009
L0357  ldr      x8, [x24]
L0358  mov      x23, x0
L0359  mov      x0, x8
L0360  bl       ext_0012
L0361  cbz      x0, L0449
L0362  mov      w1, #2
L0363  mov      x2, xzr
L0364  bl       WelfareDataMgr::GetCollectTitle@M14297
L0365  cbz      x23, L0449
L0366  mov      w1, w0
L0367  mov      x0, x23
L0368  mov      x2, xzr
L0369  bl       TextConfigMgr::GetText@M19652
L0370  cbz      x22, L0449
L0371  ldr      x4, [x27]
L0372  mov      x2, x0
L0373  mov      w1, #8
L0374  b        L0395
L0375  ldr      x0, [x8]
L0376  ldr      x22, [x20, #0x120]
L0377  bl       ext_0009
L0378  ldr      x8, [x24]
L0379  mov      x23, x0
L0380  mov      x0, x8
L0381  bl       ext_0012
L0382  cbz      x0, L0449
L0383  mov      w1, #3
L0384  mov      x2, xzr
L0385  bl       WelfareDataMgr::GetCollectTitle@M14297
L0386  cbz      x23, L0449
L0387  mov      w1, w0
L0388  mov      x0, x23
L0389  mov      x2, xzr
L0390  bl       TextConfigMgr::GetText@M19652
L0391  cbz      x22, L0449
L0392  ldr      x4, [x27]
L0393  mov      x2, x0
L0394  mov      w1, #9
L0395  mov      x0, x22
L0396  b        L0128
L0397  ldr      x0, [x20, #0x120]
L0398  cbz      x0, L0449
L0399  adrp     x8, ext_0003
L0400  ldr      x8, [x8, #0x988]
L0401  ldr      x2, [x21, #0x18]
L0402  mov      w1, #0xa
L0403  b        L0127
L0404  ldr      x0, [x20, #0x120]
L0405  cbz      x0, L0449
L0406  adrp     x8, ext_0003
L0407  ldr      x8, [x8, #0x980]
L0408  ldr      x2, [x21, #0x18]
L0409  mov      w1, #0xb
L0410  b        L0127
L0411  ldr      x0, [x20, #0x120]
L0412  cbz      x0, L0449
L0413  adrp     x8, ext_0003
L0414  ldr      x8, [x8, #0x970]
L0415  ldr      x2, [x21, #0x18]
L0416  mov      w1, #0xc
L0417  b        L0127
L0418  ldr      x0, [x20, #0x120]
L0419  cbz      x0, L0449
L0420  adrp     x8, ext_0003
L0421  ldr      x8, [x8, #0x9b0]
L0422  ldr      x2, [x21, #0x18]
L0423  mov      w1, #0xd
L0424  b        L0127
L0425  ldr      x0, [x20, #0x120]
L0426  cbz      x0, L0449
L0427  adrp     x8, ext_0003
L0428  ldr      x8, [x8, #0x9a0]
L0429  ldr      x2, [x21, #0x18]
L0430  mov      w1, #0xe
L0431  b        L0127
L0432  mov      x0, xzr
L0433  bl       ext_0015
L0434  tbz      w0, #0, L0130
L0435  ldr      x0, [x20, #0x120]
L0436  cbz      x0, L0449
L0437  adrp     x8, ext_0003
L0438  ldr      x8, [x8, #0x978]
L0439  ldr      x2, [x21, #0x18]
L0440  mov      w1, #0xf
L0441  b        L0127
L0442  ldr      x0, [x20, #0x120]
L0443  cbz      x0, L0449
L0444  adrp     x8, ext_0003
L0445  ldr      x8, [x8, #0x960]
L0446  ldr      x2, [x21, #0x18]
L0447  mov      w1, #0x10
L0448  b        L0127
L0449  bl       ext_0016

; 48055  C4Game.SuperWelfareNewUI::CheckPageOpen
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_0000
L0004  ldrb     w8, [x22, #0xecc]
L0005  mov      w21, w3
L0006  mov      w19, w2
L0007  mov      w20, w1
L0008  tbnz     w8, #0, L0032
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0x390]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0003
L0013  ldr      x0, [x0, #0xbb8]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0xd48]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0005
L0019  ldr      x0, [x0, #0x178]
L0020  bl       ext_0002
L0021  adrp     x0, ext_0006
L0022  ldr      x0, [x0, #0x3c0]
L0023  bl       ext_0002
L0024  adrp     x0, ext_0007
L0025  ldr      x0, [x0, #0x310]
L0026  bl       ext_0002
L0027  adrp     x0, ext_0008
L0028  ldr      x0, [x0, #0xb30]
L0029  bl       ext_0002
L0030  mov      w8, #1
L0031  strb     w8, [x22, #0xecc]
L0032  adrp     x8, ext_0005
L0033  adrp     x22, ext_0008
L0034  ldr      x8, [x8, #0x178]
L0035  ldr      x22, [x22, #0xb30]
L0036  cmp      w20, #0x31d
L0037  b.ne     L0067
L0038  cmp      w19, #0xde
L0039  b.ne     L0067
L0040  ldr      x0, [x8]
L0041  bl       ext_0009
L0042  cbz      x0, L0177
L0043  mov      w1, #0x31d
L0044  mov      w2, wzr
L0045  mov      x3, xzr
L0046  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0047  mov      w8, wzr
L0048  tbz      w0, #0, L0127
L0049  ldr      x0, [x22]
L0050  bl       ext_0010
L0051  cbz      x0, L0177
L0052  mov      w1, #0xde
L0053  mov      x2, xzr
L0054  bl       ActivityDataMgr::IsActivtyOpen@M2701
L0055  tbz      w0, #0, L0126
L0056  adrp     x8, ext_0004
L0057  ldr      x8, [x8, #0xd48]
L0058  ldr      x0, [x8]
L0059  bl       ext_0009
L0060  cbz      x0, L0177
L0061  mov      w1, #1
L0062  mov      w2, wzr
L0063  mov      x3, xzr
L0064  bl       SecretMarketDataMgr::GetSecretMarketCfgs@M10587
L0065  cbnz     x0, L0095
L0066  b        L0177
L0067  cmp      w20, #0x146
L0068  b.ne     L0099
L0069  cmp      w19, #0x14
L0070  b.ne     L0099
L0071  ldr      x0, [x8]
L0072  bl       ext_0009
L0073  cbz      x0, L0177
L0074  mov      w1, #0x146
L0075  mov      w2, wzr
L0076  mov      x3, xzr
L0077  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0078  mov      w8, wzr
L0079  tbz      w0, #0, L0127
L0080  ldr      x0, [x22]
L0081  bl       ext_0010
L0082  cbz      x0, L0177
L0083  mov      w1, #0x14
L0084  mov      x2, xzr
L0085  bl       ActivityDataMgr::IsActivtyOpen@M2701
L0086  tbz      w0, #0, L0126
L0087  adrp     x8, ext_0001
L0088  ldr      x8, [x8, #0x390]
L0089  ldr      x0, [x8]
L0090  bl       ext_0011
L0091  cbz      x0, L0177
L0092  mov      x1, xzr
L0093  bl       PrivilegeCardDataMgr::GetPrivilegeCardList@M9549
L0094  cbz      x0, L0177
L0095  ldr      w8, [x0, #0x18]
L0096  cmp      w8, #0
L0097  cset     w8, gt
L0098  b        L0127
L0099  cmp      w20, #0x31f
L0100  b.ne     L0132
L0101  cmp      w19, #0xe0
L0102  b.ne     L0132
L0103  ldr      x0, [x8]
L0104  bl       ext_0009
L0105  cbz      x0, L0177
L0106  mov      w1, #0x31f
L0107  mov      w2, wzr
L0108  mov      x3, xzr
L0109  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0110  mov      w8, wzr
L0111  tbz      w0, #0, L0127
L0112  ldr      x0, [x22]
L0113  bl       ext_0010
L0114  cbz      x0, L0177
L0115  mov      w1, #0xe0
L0116  mov      x2, xzr
L0117  bl       ActivityDataMgr::IsActivtyOpen@M2701
L0118  tbz      w0, #0, L0126
L0119  mov      x0, xzr
L0120  bl       ext_0012
L0121  tbz      w0, #0, L0126
L0122  mov      x0, xzr
L0123  bl       ext_0013
L0124  eor      w8, w0, #1
L0125  b        L0127
L0126  mov      w8, wzr
L0127  ldp      x19, x30, [sp, #0x20]
L0128  ldp      x21, x20, [sp, #0x10]
L0129  and      w0, w8, #1
L0130  ldr      x22, [sp], #0x30
L0131  ret
L0132  cmp      w20, #0x2c2
L0133  b.eq     L0146
L0134  cmp      w20, #0x2f1
L0135  b.ne     L0159
L0136  ldr      x0, [x8]
L0137  bl       ext_0009
L0138  cbz      x0, L0177
L0139  ldp      x19, x30, [sp, #0x20]
L0140  ldp      x21, x20, [sp, #0x10]
L0141  mov      w1, #0x2f1
L0142  mov      w2, wzr
L0143  mov      x3, xzr
L0144  ldr      x22, [sp], #0x30
L0145  b        FuncOpenMgr::CheckFuncOpen@M18490
L0146  cmp      w19, #0x56
L0147  b.ne     L0159
L0148  adrp     x8, ext_0003
L0149  ldr      x8, [x8, #0xbb8]
L0150  ldr      x0, [x8]
L0151  bl       ext_0011
L0152  cbz      x0, L0177
L0153  mov      w1, w21
L0154  ldp      x19, x30, [sp, #0x20]
L0155  ldp      x21, x20, [sp, #0x10]
L0156  mov      x2, xzr
L0157  ldr      x22, [sp], #0x30
L0158  b        WelfareDataMgr::IsOpenCollectActivity@M14284
L0159  ldr      x0, [x8]
L0160  bl       ext_0009
L0161  cbz      x0, L0177
L0162  mov      w1, w20
L0163  mov      w2, wzr
L0164  mov      x3, xzr
L0165  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0166  mov      w8, wzr
L0167  tbz      w0, #0, L0127
L0168  ldr      x0, [x22]
L0169  bl       ext_0010
L0170  cbz      x0, L0177
L0171  mov      w1, w19
L0172  ldp      x19, x30, [sp, #0x20]
L0173  ldp      x21, x20, [sp, #0x10]
L0174  mov      x2, xzr
L0175  ldr      x22, [sp], #0x30
L0176  b        ActivityDataMgr::IsActivtyOpen@M2701
L0177  bl       ext_0014

; 48059  C4Game.SuperWelfareNewUI::RefreshRedPoint
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  bl       SuperWelfareNewUI::RefreshGameClubRedPoint@M48060
L0003  mov      x0, x19
L0004  bl       SuperWelfareNewUI::RefreshWxShareRedPoint@M48061
L0005  mov      x0, x19
L0006  bl       SuperWelfareNewUI::RefreshCollectHeroActRedPoint@M48062
L0007  mov      x0, x19
L0008  bl       SuperWelfareNewUI::RefreshCollectCheatRedPoint@M48063
L0009  mov      x0, x19
L0010  bl       SuperWelfareNewUI::RefreshCollectRecastRedPoint@M48064
L0011  mov      x0, x19
L0012  bl       SuperWelfareNewUI::RefreshSevenDaySignInRedPoint@M48065
L0013  mov      x0, x19
L0014  bl       SuperWelfareNewUI::RefreshPrivilegeCardRedPoint@M48066
L0015  mov      x0, x19
L0016  bl       SuperWelfareNewUI::RefreshVIPCardRedPoint@M48067
L0017  mov      x0, x19
L0018  bl       SuperWelfareNewUI::RefreshNewLianXuRedPoint@M48068
L0019  mov      x0, x19
L0020  bl       SuperWelfareNewUI::RrefreshBurgerTicketRedPoint@M48069
L0021  mov      x0, x19
L0022  bl       SuperWelfareNewUI::RefreshCycleChargeRedPoint@M48070
L0023  mov      x0, x19
L0024  bl       SuperWelfareNewUI::RefreshRetriveRedPoint@M48071
L0025  mov      x0, x19
L0026  bl       SuperWelfareNewUI::RefreshSecretMarketPoint@M48072
L0027  mov      x0, x19
L0028  ldp      x19, x30, [sp], #0x10
L0029  b        SuperWelfareNewUI::RefreshComingBackInviteRedPoint@M48073

; 48065  C4Game.SuperWelfareNewUI::RefreshSevenDaySignInRedPoint
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x120]
L0002  cbz      x0, L0009
L0003  mov      w1, #6
L0004  mov      w2, #0x1d
L0005  mov      w3, wzr
L0006  mov      x4, xzr
L0007  ldr      x30, [sp], #0x10
L0008  b        SwitchPageMgr::SetTabNofityType@M48296
L0009  bl       ext_0000
