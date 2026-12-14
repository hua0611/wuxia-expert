; 18487  C4Game.FuncOpenMgr::ReqFuncOpenData
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  adrp     x19, ext_0001
L0004  ldrb     w8, [x20, #0x562]
L0005  ldr      x19, [x19, #0xe28]
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0xe28]
L0009  bl       ext_0002
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0xe38]
L0012  bl       ext_0002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0x562]
L0015  ldr      x0, [x19]
L0016  adrp     x19, ext_0001
L0017  ldr      w8, [x0, #0xe0]
L0018  ldr      x19, [x19, #0xe38]
L0019  cbnz     w8, L0021
L0020  bl       ext_0003
L0021  mov      w0, #0xbc5
L0022  mov      x1, xzr
L0023  bl       ProtoUtil::BuildCSMsg@M19366
L0024  ldr      x8, [x19]
L0025  mov      x19, x0
L0026  mov      x0, x8
L0027  bl       ext_0004
L0028  cbz      x0, L0037
L0029  mov      x1, x19
L0030  ldp      x19, x30, [sp, #0x10]
L0031  mov      w2, #0xbc6
L0032  mov      w4, #1
L0033  mov      x3, xzr
L0034  mov      x5, xzr
L0035  ldr      x20, [sp], #0x20
L0036  b        GameClient::SendCSMsg@M19309
L0037  bl       ext_0005

; 18488  C4Game.FuncOpenMgr::CheckOpenList
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x21, ext_0000
L0007  ldrb     w8, [x21, #0x563]
L0008  mov      x20, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0040
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0xff0]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0003
L0015  ldr      x0, [x0, #0x400]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0004
L0018  ldr      x0, [x0, #0x5e0]
L0019  bl       ext_0002
L0020  adrp     x0, ext_0003
L0021  ldr      x0, [x0, #0x408]
L0022  bl       ext_0002
L0023  adrp     x0, ext_0001
L0024  ldr      x0, [x0, #0xfd0]
L0025  bl       ext_0002
L0026  adrp     x0, ext_0001
L0027  ldr      x0, [x0, #0xff8]
L0028  bl       ext_0002
L0029  adrp     x0, ext_0001
L0030  ldr      x0, [x0, #0xfd8]
L0031  bl       ext_0002
L0032  adrp     x0, ext_0005
L0033  ldr      x0, [x0, #0xa08]
L0034  bl       ext_0002
L0035  adrp     x0, ext_0005
L0036  ldr      x0, [x0, #0xa10]
L0037  bl       ext_0002
L0038  mov      w8, #1
L0039  strb     w8, [x21, #0x563]
L0040  adrp     x26, ext_0004
L0041  adrp     x25, ext_0003
L0042  adrp     x23, ext_0003
L0043  adrp     x24, ext_0001
L0044  adrp     x28, ext_0001
L0045  ldr      x26, [x26, #0x5e0]
L0046  ldrb     w8, [x19, #0x10]
L0047  ldr      x25, [x25, #0x400]
L0048  ldr      x23, [x23, #0x408]
L0049  ldr      x24, [x24, #0xff0]
L0050  ldr      x28, [x28, #0xff8]
L0051  cbz      w8, L0201
L0052  ldr      x8, [x19, #0x20]
L0053  cbz      x8, L0298
L0054  ldp      w2, w9, [x8, #0x18]
L0055  add      w9, w9, #1
L0056  cmp      w2, #1
L0057  stp      wzr, w9, [x8, #0x18]
L0058  b.lt     L0063
L0059  ldr      x0, [x8, #0x10]
L0060  mov      w1, wzr
L0061  mov      x3, xzr
L0062  bl       ext_0006
L0063  cbz      x20, L0298
L0064  ldr      w8, [x20, #0x10]
L0065  adrp     x27, ext_0005
L0066  ldr      x27, [x27, #0xa10]
L0067  cmp      w8, #1
L0068  b.lt     L0122
L0069  mov      x29, xzr
L0070  ldr      x8, [x20, #0x18]
L0071  cbz      x8, L0298
L0072  ldr      w9, [x8, #0x18]
L0073  cmp      x29, x9
L0074  b.hs     L0299
L0075  ldr      x0, [x19, #0x18]
L0076  cbz      x0, L0298
L0077  add      x8, x8, x29, lsl #3
L0078  ldr      x21, [x8, #0x20]
L0079  mov      w22, wzr
L0080  ldr      w8, [x0, #0x18]
L0081  cmp      w22, w8
L0082  b.ge     L0096
L0083  ldr      x2, [x27]
L0084  mov      w1, w22
L0085  bl       ext_0007
L0086  cbz      x0, L0298
L0087  cbz      x21, L0298
L0088  ldr      w8, [x0, #0x10]
L0089  ldr      w9, [x21, #0x10]
L0090  cmp      w9, w8
L0091  b.eq     L0118
L0092  ldr      x0, [x19, #0x18]
L0093  add      w22, w22, #1
L0094  cbnz     x0, L0080
L0095  b        L0298
L0096  ldr      x0, [x19, #0x20]
L0097  cbz      x0, L0298
L0098  ldr      w10, [x0, #0x1c]
L0099  ldr      x8, [x0, #0x10]
L0100  ldr      x9, [x28]
L0101  add      w10, w10, #1
L0102  str      w10, [x0, #0x1c]
L0103  cbz      x8, L0298
L0104  ldrsw    x10, [x0, #0x18]
L0105  ldr      w11, [x8, #0x18]
L0106  cmp      w10, w11
L0107  b.hs     L0113
L0108  add      w9, w10, #1
L0109  add      x8, x8, x10, lsl #3
L0110  str      w9, [x0, #0x18]
L0111  str      x21, [x8, #0x20]
L0112  b        L0118
L0113  ldr      x8, [x9, #0x20]
L0114  mov      x1, x21
L0115  ldr      x8, [x8, #0xc0]
L0116  ldr      x2, [x8, #0x70]
L0117  bl       ext_0008
L0118  ldrsw    x8, [x20, #0x10]
L0119  add      x29, x29, #1
L0120  cmp      x29, x8
L0121  b.lt     L0070
L0122  ldr      x0, [x19, #0x18]
L0123  cbz      x0, L0298
L0124  adrp     x8, ext_0001
L0125  ldr      x8, [x8, #0xfd0]
L0126  ldr      x1, [x19, #0x20]
L0127  ldr      x2, [x8]
L0128  bl       ext_0009
L0129  ldr      x8, [x19, #0x20]
L0130  cbz      x8, L0298
L0131  mov      w21, wzr
L0132  ldr      x0, [x26]
L0133  ldr      w20, [x8, #0x18]
L0134  ldr      w9, [x0, #0xe0]
L0135  cbnz     w9, L0137
L0136  bl       ext_0010
L0137  ldr      x0, [x25]
L0138  bl       ext_0011
L0139  ldr      x22, [x19, #0x20]
L0140  cmp      w21, w20
L0141  mov      x20, x0
L0142  b.ge     L0179
L0143  cbz      x22, L0298
L0144  ldr      x2, [x27]
L0145  mov      x0, x22
L0146  mov      w1, w21
L0147  bl       ext_0007
L0148  cbz      x0, L0298
L0149  cbz      x20, L0298
L0150  ldr      x8, [x20]
L0151  ldr      w22, [x0, #0x10]
L0152  ldr      x1, [x23]
L0153  ldrh     w9, [x8, #0x12e]
L0154  cbz      x9, L0163
L0155  ldr      x10, [x8, #0xb0]
L0156  add      x10, x10, #8
L0157  ldur     x11, [x10, #-8]
L0158  cmp      x11, x1
L0159  b.eq     L0167
L0160  subs     x9, x9, #1
L0161  add      x10, x10, #0x10
L0162  b.ne     L0157
L0163  mov      w2, #1
L0164  mov      x0, x20
L0165  bl       ext_0012
L0166  b        L0171
L0167  ldr      w9, [x10]
L0168  add      w9, w9, #1
L0169  add      x8, x8, w9, sxtw #4
L0170  add      x0, x8, #0x138
L0171  ldp      x8, x2, [x0]
L0172  mov      x0, x20
L0173  mov      w1, w22
L0174  blr      x8
L0175  ldr      x8, [x19, #0x20]
L0176  add      w21, w21, #1
L0177  cbnz     x8, L0132
L0178  b        L0298
L0179  ldr      x0, [x24]
L0180  bl       ext_0013
L0181  mov      x1, x22
L0182  mov      x19, x0
L0183  bl       FuncOpenTypeList::.ctor@M18483
L0184  cbz      x20, L0298
L0185  ldr      x8, [x20]
L0186  ldr      x1, [x23]
L0187  ldrh     w9, [x8, #0x12e]
L0188  cbz      x9, L0197
L0189  ldr      x10, [x8, #0xb0]
L0190  add      x10, x10, #8
L0191  ldur     x11, [x10, #-8]
L0192  cmp      x11, x1
L0193  b.eq     L0271
L0194  subs     x9, x9, #1
L0195  add      x10, x10, #0x10
L0196  b.ne     L0191
L0197  mov      x0, x20
L0198  mov      w2, wzr
L0199  bl       ext_0012
L0200  b        L0274
L0201  cbz      x20, L0298
L0202  ldr      w8, [x20, #0x10]
L0203  cmp      w8, #1
L0204  b.lt     L0238
L0205  mov      x21, xzr
L0206  ldr      x8, [x20, #0x18]
L0207  cbz      x8, L0298
L0208  ldr      w9, [x8, #0x18]
L0209  cmp      x21, x9
L0210  b.hs     L0299
L0211  ldr      x0, [x19, #0x18]
L0212  cbz      x0, L0298
L0213  add      x8, x8, x21, lsl #3
L0214  ldr      w10, [x0, #0x1c]
L0215  ldr      x1, [x8, #0x20]
L0216  ldr      x8, [x0, #0x10]
L0217  ldr      x9, [x28]
L0218  add      w10, w10, #1
L0219  str      w10, [x0, #0x1c]
L0220  cbz      x8, L0298
L0221  ldrsw    x10, [x0, #0x18]
L0222  ldr      w11, [x8, #0x18]
L0223  cmp      w10, w11
L0224  b.hs     L0230
L0225  add      w9, w10, #1
L0226  add      x8, x8, x10, lsl #3
L0227  str      w9, [x0, #0x18]
L0228  str      x1, [x8, #0x20]
L0229  b        L0234
L0230  ldr      x8, [x9, #0x20]
L0231  ldr      x8, [x8, #0xc0]
L0232  ldr      x2, [x8, #0x70]
L0233  bl       ext_0008
L0234  ldrsw    x8, [x20, #0x10]
L0235  add      x21, x21, #1
L0236  cmp      x21, x8
L0237  b.lt     L0206
L0238  mov      w8, #1
L0239  strb     w8, [x19, #0x10]
L0240  ldr      x0, [x26]
L0241  ldr      w8, [x0, #0xe0]
L0242  cbnz     w8, L0244
L0243  bl       ext_0010
L0244  ldr      x0, [x25]
L0245  bl       ext_0011
L0246  ldr      x8, [x24]
L0247  ldr      x21, [x19, #0x18]
L0248  mov      x19, x0
L0249  mov      x0, x8
L0250  bl       ext_0013
L0251  mov      x1, x21
L0252  mov      x20, x0
L0253  bl       FuncOpenTypeList::.ctor@M18483
L0254  cbz      x19, L0298
L0255  ldr      x8, [x19]
L0256  ldr      x1, [x23]
L0257  ldrh     w9, [x8, #0x12e]
L0258  cbz      x9, L0267
L0259  ldr      x10, [x8, #0xb0]
L0260  add      x10, x10, #8
L0261  ldur     x11, [x10, #-8]
L0262  cmp      x11, x1
L0263  b.eq     L0285
L0264  subs     x9, x9, #1
L0265  add      x10, x10, #0x10
L0266  b.ne     L0261
L0267  mov      x0, x19
L0268  mov      w2, wzr
L0269  bl       ext_0012
L0270  b        L0288
L0271  ldrsw    x9, [x10]
L0272  add      x8, x8, x9, lsl #4
L0273  add      x0, x8, #0x138
L0274  ldp      x8, x2, [x0]
L0275  mov      x0, x20
L0276  mov      x1, x19
L0277  blr      x8
L0278  ldp      x29, x30, [sp, #0x50]
L0279  ldp      x20, x19, [sp, #0x40]
L0280  ldp      x22, x21, [sp, #0x30]
L0281  ldp      x24, x23, [sp, #0x20]
L0282  ldp      x26, x25, [sp, #0x10]
L0283  ldp      x28, x27, [sp], #0x60
L0284  b        FuncOpenMgr::RefreshFuncPreviewRedNode@M18495
L0285  ldrsw    x9, [x10]
L0286  add      x8, x8, x9, lsl #4
L0287  add      x0, x8, #0x138
L0288  ldp      x3, x2, [x0]
L0289  mov      x0, x19
L0290  mov      x1, x20
L0291  ldp      x29, x30, [sp, #0x50]
L0292  ldp      x20, x19, [sp, #0x40]
L0293  ldp      x22, x21, [sp, #0x30]
L0294  ldp      x24, x23, [sp, #0x20]
L0295  ldp      x26, x25, [sp, #0x10]
L0296  ldp      x28, x27, [sp], #0x60
L0297  br       x3
L0298  bl       ext_0014
L0299  bl       ext_0015

; 18489  C4Game.FuncOpenMgr::HandleNotifyFuncOpened
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_0000
L0005  adrp     x22, ext_0001
L0006  adrp     x23, ext_0002
L0007  ldrb     w8, [x24, #0x564]
L0008  ldr      x22, [x22]
L0009  ldr      x23, [x23, #0xe08]
L0010  mov      x20, x2
L0011  mov      w21, w1
L0012  mov      x19, x0
L0013  tbnz     w8, #0, L0025
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0]
L0016  bl       ext_0003
L0017  adrp     x0, ext_0004
L0018  ldr      x0, [x0, #0x998]
L0019  bl       ext_0003
L0020  adrp     x0, ext_0002
L0021  ldr      x0, [x0, #0xe08]
L0022  bl       ext_0003
L0023  mov      w8, #1
L0024  strb     w8, [x24, #0x564]
L0025  ldr      x0, [x23]
L0026  adrp     x23, ext_0004
L0027  ldr      x22, [x22]
L0028  ldr      w8, [x0, #0xe0]
L0029  ldr      x23, [x23, #0x998]
L0030  cbnz     w8, L0032
L0031  bl       ext_0005
L0032  mov      x0, x22
L0033  mov      x1, xzr
L0034  bl       ext_0006
L0035  ldr      x8, [x23]
L0036  mov      x22, x0
L0037  ldr      w9, [x8, #0xe0]
L0038  cbnz     w9, L0041
L0039  mov      x0, x8
L0040  bl       ext_0005
L0041  mov      w0, w21
L0042  mov      x1, x20
L0043  mov      x2, x22
L0044  mov      x3, xzr
L0045  bl       DodUtil::CheckHaveError@M2462
L0046  tbz      w0, #0, L0052
L0047  ldp      x19, x30, [sp, #0x30]
L0048  ldp      x21, x20, [sp, #0x20]
L0049  ldp      x23, x22, [sp, #0x10]
L0050  ldr      x24, [sp], #0x40
L0051  ret
L0052  cbz      x20, L0062
L0053  ldr      x8, [x20, #0x18]
L0054  cbz      x8, L0062
L0055  ldr      x1, [x8, #0x9c0]
L0056  mov      x0, x19
L0057  ldp      x19, x30, [sp, #0x30]
L0058  ldp      x21, x20, [sp, #0x20]
L0059  ldp      x23, x22, [sp, #0x10]
L0060  ldr      x24, [sp], #0x40
L0061  b        FuncOpenMgr::CheckOpenList@M18488
L0062  bl       ext_0007

; 18490  C4Game.FuncOpenMgr::CheckFuncOpen
L0000  and      w2, w2, #1
L0001  b        FuncOpenMgr::CheckFuncOpenUint@M18491

; 18491  C4Game.FuncOpenMgr::CheckFuncOpenUint
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x22, ext_0000
L0006  ldrb     w8, [x22, #0x565]
L0007  mov      w20, w2
L0008  mov      w19, w1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0xa08]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0xa10]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0001
L0018  ldr      x0, [x0, #0x7e8]
L0019  bl       ext_0002
L0020  mov      w8, #1
L0021  strb     w8, [x22, #0x565]
L0022  ldr      x0, [x21, #0x18]
L0023  cbz      x0, L0069
L0024  adrp     x25, ext_0001
L0025  adrp     x24, ext_0001
L0026  ldr      x25, [x25, #0xa10]
L0027  ldr      x24, [x24, #0x7e8]
L0028  mov      w23, wzr
L0029  mov      w22, wzr
L0030  mov      w26, w19
L0031  ldr      w8, [x0, #0x18]
L0032  cmp      w22, w8
L0033  b.ge     L0046
L0034  ldr      x2, [x25]
L0035  mov      w1, w22
L0036  bl       ext_0003
L0037  cbz      x0, L0069
L0038  ldrsw    x8, [x0, #0x10]
L0039  ldr      x0, [x21, #0x18]
L0040  add      w22, w22, #1
L0041  cmp      x8, x26
L0042  cset     w8, eq
L0043  orr      w23, w23, w8
L0044  cbnz     x0, L0031
L0045  b        L0069
L0046  tbnz     w23, #0, L0062
L0047  tbz      w20, #0, L0062
L0048  ldr      x0, [x24]
L0049  bl       ext_0004
L0050  cbz      x0, L0069
L0051  mov      w1, w19
L0052  mov      x2, xzr
L0053  bl       FuncOpenCfgMgr::GetFuncOpenCfg@M4938
L0054  cbz      x0, L0062
L0055  mov      x19, x0
L0056  mov      x0, xzr
L0057  bl       UISys::get_Mgr@M26000
L0058  cbz      x0, L0069
L0059  ldr      x1, [x19, #0x58]
L0060  mov      x2, xzr
L0061  bl       UIManager::ShowTipMsg@M311
L0062  and      w0, w23, #1
L0063  ldp      x19, x30, [sp, #0x40]
L0064  ldp      x21, x20, [sp, #0x30]
L0065  ldp      x23, x22, [sp, #0x20]
L0066  ldp      x25, x24, [sp, #0x10]
L0067  ldr      x26, [sp], #0x50
L0068  ret
L0069  bl       ext_0005
