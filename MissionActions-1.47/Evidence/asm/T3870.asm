; 34677  C4Game.FaBaoMiJiUI::ShowPage
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_0000
L0003  ldrb     w8, [x21, #0x81]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0x3c0]
L0009  bl       ext_0002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x81]
L0012  ldr      x8, [x20, #0x1a8]
L0013  cbz      x8, L0038
L0014  and      w8, w19, #0xfffffffe
L0015  cmp      w8, #2
L0016  b.ne     L0030
L0017  adrp     x8, ext_0001
L0018  ldr      x8, [x8, #0x3c0]
L0019  ldr      x0, [x8]
L0020  bl       ext_0003
L0021  ldr      x8, [x20, #0x1a8]
L0022  cbz      x8, L0041
L0023  cbz      x0, L0041
L0024  ldr      w1, [x8, #0x10]
L0025  mov      x2, xzr
L0026  bl       FaBaoNewDataMgr::GetFaBaoNewData@M6802
L0027  cbz      x0, L0038
L0028  ldrb     w8, [x0, #0x1c]
L0029  cbz      w8, L0038
L0030  ldr      x0, [x20, #0x190]
L0031  cbz      x0, L0041
L0032  ldr      x8, [x0]
L0033  mov      w1, w19
L0034  ldp      x19, x30, [sp, #0x10]
L0035  ldp      x3, x2, [x8, #0x178]
L0036  ldp      x21, x20, [sp], #0x20
L0037  br       x3
L0038  ldp      x19, x30, [sp, #0x10]
L0039  ldp      x21, x20, [sp], #0x20
L0040  ret
L0041  bl       ext_0004

; 34684  C4Game.FaBaoMiJiUI::Init
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  ldrb     w8, [x23, #0x87]
L0005  mov      w21, w3
L0006  mov      w22, w2
L0007  mov      w19, w1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0021
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0xea0]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0003
L0014  ldr      x0, [x0, #0x140]
L0015  bl       ext_0002
L0016  adrp     x0, ext_0004
L0017  ldr      x0, [x0, #0x7d0]
L0018  bl       ext_0002
L0019  mov      w8, #1
L0020  strb     w8, [x23, #0x87]
L0021  ldr      x0, [x20, #0xe8]
L0022  cbz      x0, L0181
L0023  mov      x1, xzr
L0024  bl       ext_0005
L0025  cbz      x0, L0181
L0026  mov      w1, #1
L0027  mov      x2, xzr
L0028  bl       ext_0006
L0029  ldr      x0, [x20, #0x100]
L0030  cbz      x0, L0181
L0031  mov      x1, xzr
L0032  bl       ext_0005
L0033  cbz      x0, L0181
L0034  mov      w1, wzr
L0035  mov      x2, xzr
L0036  bl       ext_0006
L0037  ldr      x0, [x20, #0x160]
L0038  cbz      x0, L0181
L0039  mov      x1, xzr
L0040  bl       ext_0005
L0041  cbz      x0, L0181
L0042  adrp     x23, ext_0003
L0043  ldr      x23, [x23, #0x140]
L0044  mov      w1, #1
L0045  mov      x2, xzr
L0046  bl       ext_0006
L0047  tbz      w22, #0, L0050
L0048  mov      w0, wzr
L0049  b        L0069
L0050  mov      x0, xzr
L0051  bl       UISys::get_Mgr@M26000
L0052  cbz      x0, L0181
L0053  adrp     x8, ext_0004
L0054  ldr      x8, [x8, #0x7d0]
L0055  ldr      x1, [x8]
L0056  bl       ext_0007
L0057  cbz      x0, L0063
L0058  ldr      w8, [x0, #0xe0]
L0059  cmp      w8, #1
L0060  b.ne     L0063
L0061  bl       FaBaoMainUI::GetCurShowProfession@M34589
L0062  b        L0069
L0063  ldr      x0, [x23]
L0064  bl       ext_0008
L0065  cbz      x0, L0181
L0066  mov      w1, w19
L0067  mov      x2, xzr
L0068  bl       FaBaoNewConfigMgr::GetFaBaoProfessionByFaBaoID@M4920
L0069  str      w0, [x20, #0x1b0]
L0070  ldr      x0, [x23]
L0071  bl       ext_0008
L0072  cbz      x0, L0181
L0073  mov      w1, w19
L0074  mov      x2, xzr
L0075  bl       FaBaoNewConfigMgr::GetFaBaoBaseConfig@M4898
L0076  cbz      x0, L0086
L0077  ldr      w8, [x0, #0x24]
L0078  cmp      w8, #5
L0079  b.ne     L0086
L0080  ldr      x0, [x23]
L0081  bl       ext_0008
L0082  cbz      x0, L0181
L0083  mov      w2, #5
L0084  mov      w1, wzr
L0085  b        L0091
L0086  ldr      x0, [x23]
L0087  bl       ext_0008
L0088  cbz      x0, L0181
L0089  ldr      w1, [x20, #0x1b0]
L0090  mov      w2, wzr
L0091  mov      x3, xzr
L0092  bl       FaBaoNewConfigMgr::GetFaBaoBaseConfigListByProfession@M4903
L0093  mov      x22, x0
L0094  cbz      x0, L0138
L0095  ldr      w8, [x22, #0x18]
L0096  cmp      w8, #1
L0097  b.lt     L0138
L0098  ldr      x0, [x23]
L0099  bl       ext_0008
L0100  cbz      x0, L0181
L0101  mov      x1, x22
L0102  mov      x2, xzr
L0103  bl       FaBaoNewConfigMgr::SortFaBao@M4900
L0104  str      x0, [x20, #0x1b8]
L0105  tbz      w21, #0, L0142
L0106  ldr      x0, [x20, #0x118]
L0107  mov      w8, #1
L0108  strb     w8, [x20, #0x188]
L0109  cbz      x0, L0181
L0110  mov      x1, xzr
L0111  bl       ext_0005
L0112  cbz      x0, L0181
L0113  mov      w1, wzr
L0114  mov      x2, xzr
L0115  bl       ext_0006
L0116  ldr      x0, [x20, #0x120]
L0117  cbz      x0, L0181
L0118  mov      x1, xzr
L0119  bl       ext_0005
L0120  cbz      x0, L0181
L0121  mov      w1, wzr
L0122  mov      x2, xzr
L0123  bl       ext_0006
L0124  ldr      x0, [x20, #0x148]
L0125  cbz      x0, L0181
L0126  mov      x1, xzr
L0127  bl       ext_0005
L0128  cbz      x0, L0181
L0129  mov      w1, wzr
L0130  mov      x2, xzr
L0131  bl       ext_0006
L0132  ldr      x8, [x20, #0xe0]
L0133  cbz      x8, L0181
L0134  ldr      x0, [x8, #0x10]
L0135  cbz      x0, L0181
L0136  mov      w1, wzr
L0137  b        L0171
L0138  ldp      x19, x30, [sp, #0x20]
L0139  ldp      x21, x20, [sp, #0x10]
L0140  ldp      x23, x22, [sp], #0x30
L0141  ret
L0142  ldr      x0, [x20, #0x118]
L0143  cbz      x0, L0181
L0144  mov      x1, xzr
L0145  bl       ext_0005
L0146  cbz      x0, L0181
L0147  mov      w1, #1
L0148  mov      x2, xzr
L0149  bl       ext_0006
L0150  ldr      x0, [x20, #0x120]
L0151  cbz      x0, L0181
L0152  mov      x1, xzr
L0153  bl       ext_0005
L0154  cbz      x0, L0181
L0155  mov      w1, #1
L0156  mov      x2, xzr
L0157  bl       ext_0006
L0158  ldr      x0, [x20, #0x148]
L0159  cbz      x0, L0181
L0160  mov      x1, xzr
L0161  bl       ext_0005
L0162  cbz      x0, L0181
L0163  mov      w1, #1
L0164  mov      x2, xzr
L0165  bl       ext_0006
L0166  ldr      x8, [x20, #0xe0]
L0167  cbz      x8, L0181
L0168  ldr      x0, [x8, #0x10]
L0169  cbz      x0, L0181
L0170  mov      w1, #1
L0171  mov      x2, xzr
L0172  bl       ext_0006
L0173  mov      x0, x20
L0174  mov      w1, w19
L0175  bl       FaBaoMiJiUI::SetNowSelectCfg@M34685
L0176  mov      x0, x20
L0177  ldp      x19, x30, [sp, #0x20]
L0178  ldp      x21, x20, [sp, #0x10]
L0179  ldp      x23, x22, [sp], #0x30
L0180  b        FaBaoMiJiUI::ChangeShowFabao@M34678
L0181  bl       ext_0009
