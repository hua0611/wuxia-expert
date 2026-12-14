; 41985  C4Game.NoviceSevenDaySignInBtn::RegisterEvent
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_0000
L0005  adrp     x20, ext_0001
L0006  ldrb     w8, [x21, #0xcba]
L0007  ldr      x20, [x20, #0x948]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0033
L0010  adrp     x0, ext_0002
L0011  ldr      x0, [x0, #0x110]
L0012  bl       ext_0003
L0013  adrp     x0, ext_0004
L0014  ldr      x0, [x0, #0xb28]
L0015  bl       ext_0003
L0016  adrp     x0, ext_0002
L0017  ldr      x0, [x0, #0x108]
L0018  bl       ext_0003
L0019  adrp     x0, ext_0001
L0020  ldr      x0, [x0, #0x948]
L0021  bl       ext_0003
L0022  adrp     x0, ext_0005
L0023  ldr      x0, [x0, #0x508]
L0024  bl       ext_0003
L0025  adrp     x0, ext_0005
L0026  ldr      x0, [x0, #0x510]
L0027  bl       ext_0003
L0028  adrp     x0, ext_0001
L0029  ldr      x0, [x0, #0x9f8]
L0030  bl       ext_0003
L0031  mov      w8, #1
L0032  strb     w8, [x21, #0xcba]
L0033  adrp     x23, ext_0004
L0034  adrp     x21, ext_0005
L0035  adrp     x22, ext_0002
L0036  ldr      x23, [x23, #0xb28]
L0037  ldr      x21, [x21, #0x508]
L0038  ldr      x22, [x22, #0x108]
L0039  mov      x0, x19
L0040  mov      x1, xzr
L0041  bl       UIWindowBase::RegisterEvent@M22535
L0042  ldr      x0, [x20]
L0043  ldr      w8, [x0, #0xe0]
L0044  cbnz     w8, L0047
L0045  bl       ext_0006
L0046  ldr      x0, [x20]
L0047  ldr      x8, [x0, #0xb8]
L0048  ldr      x0, [x23]
L0049  adrp     x25, ext_0002
L0050  adrp     x24, ext_0005
L0051  adrp     x23, ext_0001
L0052  ldr      w20, [x8, #0x124]
L0053  ldr      x25, [x25, #0x110]
L0054  ldr      x24, [x24, #0x510]
L0055  ldr      x23, [x23, #0x9f8]
L0056  bl       ext_0007
L0057  ldr      x2, [x21]
L0058  mov      x1, x19
L0059  mov      x3, xzr
L0060  mov      x21, x0
L0061  bl       ext_0008
L0062  mov      x0, x19
L0063  mov      w1, w20
L0064  mov      x2, x21
L0065  mov      x3, xzr
L0066  bl       UIBase::AddUIEvent@M22504
L0067  ldr      x0, [x22]
L0068  ldr      w8, [x0, #0xe0]
L0069  cbnz     w8, L0072
L0070  bl       ext_0006
L0071  ldr      x0, [x22]
L0072  ldr      x8, [x0, #0xb8]
L0073  ldr      x0, [x25]
L0074  ldr      w20, [x8]
L0075  bl       ext_0007
L0076  ldr      x2, [x24]
L0077  mov      x1, x19
L0078  mov      x3, xzr
L0079  mov      x21, x0
L0080  bl       ext_0009
L0081  ldr      x3, [x23]
L0082  mov      x0, x19
L0083  mov      w1, w20
L0084  mov      x2, x21
L0085  ldp      x19, x30, [sp, #0x30]
L0086  ldp      x21, x20, [sp, #0x20]
L0087  ldp      x23, x22, [sp, #0x10]
L0088  ldp      x25, x24, [sp], #0x40
L0089  b        ext_0010

; 41986  C4Game.NoviceSevenDaySignInBtn::OnCreate
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_0000
L0003  adrp     x20, ext_0001
L0004  ldrb     w8, [x21, #0xcbb]
L0005  ldr      x20, [x20, #0x318]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x318]
L0010  bl       ext_0002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xcbb]
L0013  ldr      x8, [x19]
L0014  mov      w1, #0x278
L0015  mov      x0, x19
L0016  ldr      x9, [x8, #0x298]
L0017  ldr      x2, [x8, #0x2a0]
L0018  blr      x9
L0019  ldr      x8, [x20]
L0020  ldr      x8, [x8, #0xb8]
L0021  ldr      w8, [x8, #0x2c]
L0022  cmp      w8, #7
L0023  b.ne     L0031
L0024  ldr      x0, [x19, #0x170]
L0025  cbz      x0, L0034
L0026  ldp      x19, x30, [sp, #0x10]
L0027  mov      w1, #0x12
L0028  mov      x2, xzr
L0029  ldp      x21, x20, [sp], #0x20
L0030  b        ext_0003
L0031  ldp      x19, x30, [sp, #0x10]
L0032  ldp      x21, x20, [sp], #0x20
L0033  ret
L0034  bl       ext_0004

; 41987  C4Game.NoviceSevenDaySignInBtn::ShowBubble
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x20, ext_0000
L0007  adrp     x26, ext_0001
L0008  ldrb     w8, [x20, #0xcbc]
L0009  ldr      x26, [x26, #0x518]
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0047
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x518]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0003
L0016  ldr      x0, [x0, #0xd8]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0001
L0019  ldr      x0, [x0, #0x520]
L0020  bl       ext_0002
L0021  adrp     x0, ext_0001
L0022  ldr      x0, [x0, #0x528]
L0023  bl       ext_0002
L0024  adrp     x0, ext_0001
L0025  ldr      x0, [x0, #0x530]
L0026  bl       ext_0002
L0027  adrp     x0, ext_0003
L0028  ldr      x0, [x0, #0xe28]
L0029  bl       ext_0002
L0030  adrp     x0, ext_0003
L0031  ldr      x0, [x0, #0x110]
L0032  bl       ext_0002
L0033  adrp     x0, ext_0003
L0034  ldr      x0, [x0, #0x158]
L0035  bl       ext_0002
L0036  adrp     x0, ext_0003
L0037  ldr      x0, [x0, #0x118]
L0038  bl       ext_0002
L0039  adrp     x0, ext_0003
L0040  ldr      x0, [x0, #0xff0]
L0041  bl       ext_0002
L0042  adrp     x0, ext_0004
L0043  ldr      x0, [x0, #0xc70]
L0044  bl       ext_0002
L0045  mov      w8, #1
L0046  strb     w8, [x20, #0xcbc]
L0047  ldr      x0, [x26]
L0048  bl       ext_0005
L0049  cbz      x0, L0197
L0050  ldr      x20, [x0, #0x20]
L0051  cbz      x20, L0157
L0052  ldr      w8, [x20, #0x18]
L0053  cmp      w8, #1
L0054  b.lt     L0157
L0055  adrp     x27, ext_0003
L0056  adrp     x28, ext_0003
L0057  adrp     x25, ext_0001
L0058  adrp     x24, ext_0001
L0059  ldr      x27, [x27, #0xd8]
L0060  ldr      x28, [x28, #0xff0]
L0061  ldr      x25, [x25, #0x530]
L0062  ldr      x24, [x24, #0x520]
L0063  mov      w21, wzr
L0064  ldr      x0, [x26]
L0065  bl       ext_0005
L0066  ldr      x8, [x27]
L0067  mov      x22, x0
L0068  mov      x0, x8
L0069  bl       ext_0005
L0070  cbz      x0, L0197
L0071  ldr      x8, [x0, #0x48]
L0072  cbz      x8, L0197
L0073  ldr      x0, [x28]
L0074  ldr      w23, [x8, #0x24]
L0075  ldr      w9, [x0, #0xe0]
L0076  cbnz     w9, L0078
L0077  bl       ext_0006
L0078  mov      x0, xzr
L0079  bl       TimeUtil::GetServerSeconds@M2622
L0080  mov      w1, w0
L0081  mov      w0, w23
L0082  mov      w2, wzr
L0083  mov      x3, xzr
L0084  bl       TimeUtil::GetSpanDay@M2640
L0085  cbz      x22, L0197
L0086  add      w23, w21, #1
L0087  add      w29, w0, #1
L0088  mov      x0, x22
L0089  mov      w1, w23
L0090  mov      x2, xzr
L0091  bl       SevenDaySignInDataMgr::GetNoviceSevenDaySignInDayIsReceive@M10663
L0092  cmp      w29, w21
L0093  b.gt     L0095
L0094  tbz      w0, #0, L0100
L0095  ldr      w8, [x20, #0x18]
L0096  mov      w21, w23
L0097  cmp      w23, w8
L0098  b.lt     L0064
L0099  b        L0164
L0100  cbz      w21, L0164
L0101  ldr      w8, [x20, #0x18]
L0102  cmp      w21, w8
L0103  b.ge     L0164
L0104  ldr      x2, [x25]
L0105  mov      x0, x20
L0106  mov      w1, w21
L0107  bl       ext_0007
L0108  cbz      x0, L0197
L0109  ldr      x20, [x0, #0x18]
L0110  ldr      x0, [x24]
L0111  bl       ext_0008
L0112  mov      x1, xzr
L0113  bl       ext_0009
L0114  cbz      x20, L0157
L0115  adrp     x8, ext_0003
L0116  ldr      x8, [x8, #0xe28]
L0117  ldr      x0, [x8]
L0118  ldr      w8, [x0, #0xe0]
L0119  cbnz     w8, L0121
L0120  bl       ext_0006
L0121  mov      w2, #1
L0122  mov      x0, x20
L0123  mov      w1, wzr
L0124  mov      x3, xzr
L0125  bl       ProtoUtil::GetAwardItemByIdx@M19375
L0126  cbz      x0, L0197
L0127  adrp     x9, ext_0004
L0128  ldr      w8, [x0, #0x10]
L0129  ldr      x9, [x9, #0xc70]
L0130  mov      x20, x0
L0131  cmp      w8, #5
L0132  ldr      x21, [x9]
L0133  b.ne     L0174
L0134  adrp     x8, ext_0003
L0135  ldr      x8, [x8, #0x118]
L0136  ldr      x0, [x8]
L0137  bl       ext_0010
L0138  cbz      x0, L0197
L0139  ldr      w1, [x20, #0x14]
L0140  mov      x2, xzr
L0141  bl       HeroConfigMgr::GetHeroBaseConfig@M5040
L0142  cbz      x0, L0174
L0143  adrp     x8, ext_0003
L0144  ldr      x8, [x8, #0x158]
L0145  mov      x22, x0
L0146  ldr      x0, [x8]
L0147  bl       ext_0010
L0148  cbz      x0, L0197
L0149  ldr      w1, [x22, #0x30]
L0150  mov      x2, xzr
L0151  bl       ModelConfigMgr::GetModelCfg@M5199
L0152  adrp     x8, ext_0003
L0153  ldr      x8, [x8, #0x110]
L0154  cbz      x0, L0176
L0155  ldr      x21, [x0, #0x28]
L0156  b        L0176
L0157  ldp      x29, x30, [sp, #0x50]
L0158  ldp      x20, x19, [sp, #0x40]
L0159  ldp      x22, x21, [sp, #0x30]
L0160  ldp      x24, x23, [sp, #0x20]
L0161  ldp      x26, x25, [sp, #0x10]
L0162  ldp      x28, x27, [sp], #0x60
L0163  ret
L0164  mov      x0, x19
L0165  ldp      x29, x30, [sp, #0x50]
L0166  ldp      x20, x19, [sp, #0x40]
L0167  ldp      x22, x21, [sp, #0x30]
L0168  ldp      x24, x23, [sp, #0x20]
L0169  ldp      x26, x25, [sp, #0x10]
L0170  mov      w1, wzr
L0171  mov      x2, xzr
L0172  ldp      x28, x27, [sp], #0x60
L0173  b        MainLevelPageBtnBase::SetIsShowBubble@M41426
L0174  adrp     x8, ext_0003
L0175  ldr      x8, [x8, #0x110]
L0176  ldr      x0, [x8]
L0177  bl       ext_0010
L0178  cbz      x0, L0197
L0179  ldr      w1, [x20, #0x14]
L0180  mov      x2, xzr
L0181  bl       ItemConfigMgr::GetGoodsConfig@M5122
L0182  cbz      x0, L0184
L0183  ldr      x21, [x0, #0x20]
L0184  ldr      x8, [x19]
L0185  ldr      w2, [x20, #0x18]
L0186  mov      x0, x19
L0187  mov      x1, x21
L0188  ldr      x4, [x8, #0x2d8]
L0189  ldr      x3, [x8, #0x2e0]
L0190  ldp      x29, x30, [sp, #0x50]
L0191  ldp      x20, x19, [sp, #0x40]
L0192  ldp      x22, x21, [sp, #0x30]
L0193  ldp      x24, x23, [sp, #0x20]
L0194  ldp      x26, x25, [sp, #0x10]
L0195  ldp      x28, x27, [sp], #0x60
L0196  br       x4
L0197  bl       ext_0011

; 41988  C4Game.NoviceSevenDaySignInBtn::InitRedPoint
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_0000
L0003  adrp     x20, ext_0001
L0004  ldrb     w8, [x21, #0xcbd]
L0005  ldr      x20, [x20, #0x840]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x840]
L0010  bl       ext_0002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xcbd]
L0013  ldr      x1, [x19, #0x168]
L0014  ldr      x3, [x20]
L0015  mov      w2, #1
L0016  mov      x0, x19
L0017  bl       ext_0003
L0018  ldr      x8, [x19, #0x168]
L0019  str      x0, [x19, #0x1b0]
L0020  cbz      x8, L0036
L0021  mov      x0, x8
L0022  mov      x1, xzr
L0023  bl       ext_0004
L0024  cbz      x0, L0036
L0025  mov      w1, #1
L0026  mov      x2, xzr
L0027  bl       ext_0005
L0028  ldr      x0, [x19, #0x1b0]
L0029  cbz      x0, L0036
L0030  ldp      x19, x30, [sp, #0x10]
L0031  mov      w1, #0x1e
L0032  mov      w2, #3
L0033  mov      x3, xzr
L0034  ldp      x21, x20, [sp], #0x20
L0035  b        RedNoteIcon::Bind@M31152
L0036  bl       ext_0006

; 41989  C4Game.NoviceSevenDaySignInBtn::CheckFuncOpen
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  adrp     x21, ext_0001
L0004  ldrb     w8, [x20, #0xcbe]
L0005  ldr      x21, [x21, #0x178]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x178]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0003
L0012  ldr      x0, [x0, #0xb30]
L0013  bl       ext_0002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0xcbe]
L0016  ldr      x0, [x21]
L0017  bl       ext_0004
L0018  cbz      x0, L0042
L0019  ldr      w1, [x19, #0xfc]
L0020  mov      w2, wzr
L0021  mov      x3, xzr
L0022  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0023  mov      w8, w0
L0024  mov      w0, wzr
L0025  tbz      w8, #0, L0034
L0026  adrp     x8, ext_0003
L0027  ldr      x8, [x8, #0xb30]
L0028  ldr      x0, [x8]
L0029  bl       ext_0005
L0030  cbz      x0, L0042
L0031  mov      w1, #0x55
L0032  mov      x2, xzr
L0033  bl       ActivityDataMgr::IsActivtyOpen@M2701
L0034  ldr      x8, [x19, #0x10]
L0035  cbz      x8, L0042
L0036  ldp      x19, x30, [sp, #0x10]
L0037  and      w1, w0, #1
L0038  mov      x0, x8
L0039  mov      x2, xzr
L0040  ldp      x21, x20, [sp], #0x20
L0041  b        ext_0006
L0042  bl       ext_0007

; 41990  C4Game.NoviceSevenDaySignInBtn::OnClick
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  adrp     x19, ext_0000
L0002  ldrb     w8, [x19, #0xcbf]
L0003  tbnz     w8, #0, L0009
L0004  adrp     x0, ext_0001
L0005  ldr      x0, [x0, #0x538]
L0006  bl       ext_0002
L0007  mov      w8, #1
L0008  strb     w8, [x19, #0xcbf]
L0009  mov      x0, xzr
L0010  bl       UISys::get_Mgr@M26000
L0011  cbz      x0, L0020
L0012  adrp     x8, ext_0001
L0013  ldr      x8, [x8, #0x538]
L0014  mov      w3, #1
L0015  mov      x1, xzr
L0016  mov      w2, wzr
L0017  ldr      x4, [x8]
L0018  ldp      x19, x30, [sp], #0x10
L0019  b        ext_0003
L0020  bl       ext_0004

; 41992  C4Game.NoviceSevenDaySignInBtn::<RegisterEvent>b__1_0
L0000  b        NoviceSevenDaySignInBtn::ShowBubble@M41987
