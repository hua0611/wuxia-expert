; 41849  C4Game.MainLvPageSuperWelfareNewBtn::InitRedPoint
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x20, ext_0002
L0006  ldrb     w8, [x22, #0xc61]
L0007  ldr      x21, [x21, #0x840]
L0008  ldr      x20, [x20, #0xaf8]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_0003
L0012  ldr      x0, [x0, #0xfe8]
L0013  bl       ext_0004
L0014  adrp     x0, ext_0002
L0015  ldr      x0, [x0, #0xaf8]
L0016  bl       ext_0004
L0017  adrp     x0, ext_0001
L0018  ldr      x0, [x0, #0x840]
L0019  bl       ext_0004
L0020  mov      w8, #1
L0021  strb     w8, [x22, #0xc61]
L0022  ldr      x1, [x19, #0x168]
L0023  ldr      x3, [x21]
L0024  mov      w2, #1
L0025  mov      x0, x19
L0026  bl       ext_0005
L0027  str      x0, [x19, #0x1b0]
L0028  ldr      x0, [x20]
L0029  bl       ext_0006
L0030  cbz      x0, L0056
L0031  adrp     x20, ext_0003
L0032  ldr      x20, [x20, #0xfe8]
L0033  mov      w1, #0x98
L0034  mov      x2, xzr
L0035  bl       RedNoteMgr::GetRedNoteItem@M19514
L0036  ldr      x8, [x20]
L0037  mov      x20, x0
L0038  mov      x0, x8
L0039  bl       ext_0007
L0040  cbz      x0, L0056
L0041  mov      x1, xzr
L0042  bl       ComingBackDataMgr::RefreshInviteDailyRed@M13137
L0043  ldr      x0, [x19, #0x1b0]
L0044  cbz      x0, L0056
L0045  mov      w2, #3
L0046  mov      x1, x20
L0047  mov      x3, xzr
L0048  bl       RedNoteIcon::Bind@M31153
L0049  mov      x0, x19
L0050  ldp      x19, x30, [sp, #0x20]
L0051  ldp      x21, x20, [sp, #0x10]
L0052  mov      w1, #1
L0053  mov      x2, xzr
L0054  ldr      x22, [sp], #0x30
L0055  b        MainLevelPageBtnBase::SetRedPoint@M41436
L0056  bl       ext_0008

; 41850  C4Game.MainLvPageSuperWelfareNewBtn::OnClick
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  adrp     x19, ext_0001
L0004  ldrb     w8, [x20, #0xc62]
L0005  ldr      x19, [x19, #0x5e0]
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_0002
L0008  ldr      x0, [x0, #0xbb0]
L0009  bl       ext_0003
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0x5e0]
L0012  bl       ext_0003
L0013  adrp     x0, ext_0002
L0014  ldr      x0, [x0, #0xbb8]
L0015  bl       ext_0003
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0xc62]
L0018  ldr      x0, [x19]
L0019  adrp     x19, ext_0002
L0020  ldr      w8, [x0, #0xe0]
L0021  ldr      x19, [x19, #0xbb0]
L0022  cbnz     w8, L0024
L0023  bl       ext_0004
L0024  ldr      x0, [x19]
L0025  bl       ext_0005
L0026  cbz      x0, L0056
L0027  adrp     x10, ext_0002
L0028  ldr      x8, [x0]
L0029  ldr      x10, [x10, #0xbb8]
L0030  mov      x19, x0
L0031  ldrh     w9, [x8, #0x12e]
L0032  ldr      x1, [x10]
L0033  cbz      x9, L0042
L0034  ldr      x10, [x8, #0xb0]
L0035  add      x10, x10, #8
L0036  ldur     x11, [x10, #-8]
L0037  cmp      x11, x1
L0038  b.eq     L0046
L0039  subs     x9, x9, #1
L0040  add      x10, x10, #0x10
L0041  b.ne     L0036
L0042  mov      w2, #0xf
L0043  mov      x0, x19
L0044  bl       ext_0006
L0045  b        L0050
L0046  ldr      w9, [x10]
L0047  add      w9, w9, #0xf
L0048  add      x8, x8, w9, sxtw #4
L0049  add      x0, x8, #0x138
L0050  ldp      x3, x2, [x0]
L0051  mov      x0, x19
L0052  ldp      x19, x30, [sp, #0x10]
L0053  mov      w1, #1
L0054  ldr      x20, [sp], #0x20
L0055  br       x3
L0056  bl       ext_0007

; 41851  C4Game.MainLvPageSuperWelfareNewBtn::OnCreate
L0000  ldr      x8, [x0]
L0001  mov      w1, #0x26e
L0002  ldr      x3, [x8, #0x298]
L0003  ldr      x2, [x8, #0x2a0]
L0004  br       x3

; 41852  C4Game.MainLvPageSuperWelfareNewBtn::CheckFuncOpen
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_0000
L0006  adrp     x20, ext_0001
L0007  ldrb     w8, [x21, #0xc63]
L0008  ldr      x20, [x20, #0x178]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0028
L0011  adrp     x0, ext_0002
L0012  ldr      x0, [x0, #0x390]
L0013  bl       ext_0003
L0014  adrp     x0, ext_0004
L0015  ldr      x0, [x0, #0xbb8]
L0016  bl       ext_0003
L0017  adrp     x0, ext_0001
L0018  ldr      x0, [x0, #0x178]
L0019  bl       ext_0003
L0020  adrp     x0, ext_0005
L0021  ldr      x0, [x0, #0x3c0]
L0022  bl       ext_0003
L0023  adrp     x0, ext_0006
L0024  ldr      x0, [x0, #0xb30]
L0025  bl       ext_0003
L0026  mov      w8, #1
L0027  strb     w8, [x21, #0xc63]
L0028  ldr      x0, [x20]
L0029  bl       ext_0007
L0030  cbz      x0, L0179
L0031  adrp     x21, ext_0006
L0032  ldr      x21, [x21, #0xb30]
L0033  mov      w1, #0x146
L0034  mov      w2, wzr
L0035  mov      x3, xzr
L0036  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0037  mov      w22, wzr
L0038  tbz      w0, #0, L0059
L0039  ldr      x0, [x21]
L0040  bl       ext_0008
L0041  cbz      x0, L0179
L0042  mov      w1, #0x14
L0043  mov      x2, xzr
L0044  bl       ActivityDataMgr::IsActivtyOpen@M2701
L0045  tbz      w0, #0, L0058
L0046  adrp     x8, ext_0002
L0047  ldr      x8, [x8, #0x390]
L0048  ldr      x0, [x8]
L0049  bl       ext_0009
L0050  cbz      x0, L0179
L0051  mov      x1, xzr
L0052  bl       PrivilegeCardDataMgr::GetPrivilegeCardList@M9549
L0053  cbz      x0, L0179
L0054  ldr      w8, [x0, #0x18]
L0055  cmp      w8, #0
L0056  cset     w22, gt
L0057  b        L0059
L0058  mov      w22, wzr
L0059  ldr      x0, [x20]
L0060  bl       ext_0007
L0061  cbz      x0, L0179
L0062  mov      w1, #0x178
L0063  mov      w2, wzr
L0064  mov      x3, xzr
L0065  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0066  mov      w23, wzr
L0067  tbz      w0, #0, L0075
L0068  ldr      x0, [x21]
L0069  bl       ext_0008
L0070  cbz      x0, L0179
L0071  mov      w1, #0x2c
L0072  mov      x2, xzr
L0073  bl       ActivityDataMgr::IsActivtyOpen@M2701
L0074  and      w23, w0, #1
L0075  ldr      x0, [x20]
L0076  bl       ext_0007
L0077  cbz      x0, L0179
L0078  mov      w1, #0x277
L0079  mov      w2, wzr
L0080  mov      x3, xzr
L0081  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0082  mov      w24, wzr
L0083  tbz      w0, #0, L0091
L0084  ldr      x0, [x21]
L0085  bl       ext_0008
L0086  cbz      x0, L0179
L0087  mov      w1, #0x53
L0088  mov      x2, xzr
L0089  bl       ActivityDataMgr::IsActivtyOpen@M2701
L0090  and      w24, w0, #1
L0091  ldr      x0, [x20]
L0092  bl       ext_0007
L0093  cbz      x0, L0179
L0094  mov      w1, #0x278
L0095  mov      w2, wzr
L0096  mov      x3, xzr
L0097  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0098  mov      w25, wzr
L0099  tbz      w0, #0, L0107
L0100  ldr      x0, [x21]
L0101  bl       ext_0008
L0102  cbz      x0, L0179
L0103  mov      w1, #0x55
L0104  mov      x2, xzr
L0105  bl       ActivityDataMgr::IsActivtyOpen@M2701
L0106  and      w25, w0, #1
L0107  ldr      x0, [x20]
L0108  bl       ext_0007
L0109  cbz      x0, L0179
L0110  mov      w1, #0x2c2
L0111  mov      w2, wzr
L0112  mov      x3, xzr
L0113  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0114  mov      w26, wzr
L0115  tbz      w0, #0, L0123
L0116  ldr      x0, [x21]
L0117  bl       ext_0008
L0118  cbz      x0, L0179
L0119  mov      w1, #0x56
L0120  mov      x2, xzr
L0121  bl       ActivityDataMgr::IsActivtyOpen@M2701
L0122  and      w26, w0, #1
L0123  ldr      x0, [x20]
L0124  bl       ext_0007
L0125  cbz      x0, L0179
L0126  mov      w1, #0x2e7
L0127  mov      w2, wzr
L0128  mov      x3, xzr
L0129  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0130  mov      w27, wzr
L0131  tbz      w0, #0, L0139
L0132  ldr      x0, [x21]
L0133  bl       ext_0008
L0134  cbz      x0, L0179
L0135  mov      w1, #0x7c
L0136  mov      x2, xzr
L0137  bl       ActivityDataMgr::IsActivtyOpen@M2701
L0138  and      w27, w0, #1
L0139  ldr      x0, [x20]
L0140  bl       ext_0007
L0141  cbz      x0, L0179
L0142  mov      w1, #0x31d
L0143  mov      w2, wzr
L0144  mov      x3, xzr
L0145  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0146  mov      w8, wzr
L0147  tbz      w0, #0, L0155
L0148  ldr      x0, [x21]
L0149  bl       ext_0008
L0150  cbz      x0, L0179
L0151  mov      w1, #0xde
L0152  mov      x2, xzr
L0153  bl       ActivityDataMgr::IsActivtyOpen@M2701
L0154  and      w8, w0, #1
L0155  ldr      x0, [x19, #0x10]
L0156  cbz      x0, L0179
L0157  orr      w9, w23, w22
L0158  orr      w9, w9, w24
L0159  orr      w9, w9, w25
L0160  orr      w9, w9, w26
L0161  adrp     x19, ext_0004
L0162  orr      w9, w9, w27
L0163  ldr      x19, [x19, #0xbb8]
L0164  orr      w8, w9, w8
L0165  cmp      w8, #0
L0166  cset     w1, ne
L0167  mov      x2, xzr
L0168  bl       ext_0010
L0169  ldr      x0, [x19]
L0170  bl       ext_0009
L0171  cbz      x0, L0179
L0172  ldp      x19, x30, [sp, #0x40]
L0173  ldp      x21, x20, [sp, #0x30]
L0174  ldp      x23, x22, [sp, #0x20]
L0175  ldp      x25, x24, [sp, #0x10]
L0176  mov      x1, xzr
L0177  ldp      x27, x26, [sp], #0x50
L0178  b        WelfareDataMgr::RrefreshBurgerTicketFreeRedPoint@M14459
L0179  bl       ext_0011
