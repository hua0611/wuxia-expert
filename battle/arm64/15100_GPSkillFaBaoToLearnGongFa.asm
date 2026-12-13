; 101689  GPSkillFaBaoToLearnGongFa::OnInit()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0x9db]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x558]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x560]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0x568]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x20, #0x9db]
L0022  ldr      x8, [x19, #0x18]
L0023  cbz      x8, L0164
L0024  ldr      x20, [x8, #0x18]
L0025  cbz      x20, L0164
L0026  adrp     x8, ext_00001
L0027  ldr      x8, [x8, #0x698]
L0028  ldr      x0, [x8]
L0029  ldr      w8, [x0, #0xe0]
L0030  cbnz     w8, L0032
L0031  bl       ext_00016
L0032  ldr      w8, [x20, #0x18]
L0033  cbz      w8, L0165
L0034  add      x0, x20, #0x20
L0035  mov      x1, xzr
L0036  bl       FP::AsInt
L0037  ldr      x8, [x19, #0x18]
L0038  str      w0, [x19, #0x20]
L0039  cbz      x8, L0164
L0040  ldr      x8, [x8, #0x18]
L0041  cbz      x8, L0164
L0042  ldr      w9, [x8, #0x18]
L0043  cmp      w9, #1
L0044  b.ls     L0165
L0045  add      x0, x8, #0x28
L0046  mov      x1, xzr
L0047  bl       FP::AsInt
L0048  ldr      x8, [x19, #0x10]
L0049  str      w0, [x19, #0x24]
L0050  cbz      x8, L0164
L0051  ldr      x8, [x8, #0xd8]
L0052  cbz      x8, L0164
L0053  ldr      x20, [x8, #0xa8]
L0054  cbz      x20, L0164
L0055  ldr      w8, [x20, #0x18]
L0056  adrp     x25, ext_00202
L0057  adrp     x24, ext_00202
L0058  ldr      x25, [x25, #0x568]
L0059  ldr      x24, [x24, #0x558]
L0060  cmp      w8, #1
L0061  b.lt     L0077
L0062  mov      w21, wzr
L0063  ldr      x2, [x25]
L0064  mov      x0, x20
L0065  mov      w1, w21
L0066  bl       ext_00039
L0067  cbz      x0, L0164
L0068  ldr      w8, [x0, #0x10]
L0069  ldrsw    x9, [x19, #0x24]
L0070  mov      x22, x0
L0071  cmp      x8, x9
L0072  b.eq     L0079
L0073  ldr      w8, [x20, #0x18]
L0074  add      w21, w21, #1
L0075  cmp      w21, w8
L0076  b.lt     L0063
L0077  mov      w21, wzr
L0078  b        L0101
L0079  ldr      x0, [x24]
L0080  bl       ext_00030
L0081  cbz      x0, L0164
L0082  ldp      w1, w2, [x22, #0x10]
L0083  mov      x3, xzr
L0084  bl       FaBaoNewConfigMgr::GetFaBaoStarUpConfig
L0085  mov      x21, x0
L0086  cbz      x0, L0100
L0087  ldr      x8, [x19, #0x10]
L0088  cbz      x8, L0164
L0089  ldr      x8, [x8, #0x10]
L0090  cbz      x8, L0164
L0091  ldr      x0, [x8, #0x10]
L0092  cbz      x0, L0164
L0093  mov      x1, xzr
L0094  bl       BattleContext::get_IsPVPLevel
L0095  tst      w0, #1
L0096  mov      w8, #0x14
L0097  mov      w9, #0x18
L0098  csel     x8, x9, x8, ne
L0099  ldr      w21, [x21, x8]
L0100  ldr      w8, [x20, #0x18]
L0101  cmp      w8, #1
L0102  b.lt     L0159
L0103  mov      w22, wzr
L0104  ldr      x2, [x25]
L0105  mov      x0, x20
L0106  mov      w1, w22
L0107  bl       ext_00039
L0108  cbz      x0, L0164
L0109  ldr      w8, [x0, #0x10]
L0110  ldrsw    x9, [x19, #0x20]
L0111  mov      x23, x0
L0112  cmp      x8, x9
L0113  b.eq     L0119
L0114  ldr      w8, [x20, #0x18]
L0115  add      w22, w22, #1
L0116  cmp      w22, w8
L0117  b.lt     L0104
L0118  b        L0159
L0119  ldr      x0, [x24]
L0120  bl       ext_00030
L0121  cbz      x0, L0164
L0122  ldp      w1, w2, [x23, #0x10]
L0123  mov      x3, xzr
L0124  bl       FaBaoNewConfigMgr::GetFaBaoStarUpConfig
L0125  cbz      x0, L0159
L0126  ldr      x8, [x19, #0x10]
L0127  cbz      x8, L0164
L0128  ldr      x8, [x8, #0x10]
L0129  cbz      x8, L0164
L0130  mov      x20, x0
L0131  ldr      x0, [x8, #0x10]
L0132  cbz      x0, L0164
L0133  mov      x1, xzr
L0134  bl       BattleContext::get_IsPVPLevel
L0135  ldr      x9, [x19, #0x10]
L0136  tst      w0, #1
L0137  mov      w8, #0x14
L0138  mov      w10, #0x18
L0139  csel     x8, x10, x8, ne
L0140  cbz      x9, L0164
L0141  ldr      x0, [x9, #0x58]
L0142  cbz      x0, L0164
L0143  ldr      w20, [x20, x8]
L0144  mov      w1, w20
L0145  bl       GamePlaySkillCtrl::ExtraLearnGongFa
L0146  cbz      w21, L0159
L0147  cbz      w20, L0159
L0148  ldr      x8, [x19, #0x10]
L0149  cbz      x8, L0164
L0150  ldr      x0, [x8, #0x58]
L0151  cbz      x0, L0164
L0152  mov      w1, w21
L0153  mov      w2, w20
L0154  ldp      x19, x30, [sp, #0x30]
L0155  ldp      x21, x20, [sp, #0x20]
L0156  ldp      x23, x22, [sp, #0x10]
L0157  ldp      x25, x24, [sp], #0x40
L0158  b        GamePlaySkillCtrl::AddGongFaLinkDicData
L0159  ldp      x19, x30, [sp, #0x30]
L0160  ldp      x21, x20, [sp, #0x20]
L0161  ldp      x23, x22, [sp, #0x10]
L0162  ldp      x25, x24, [sp], #0x40
L0163  ret
L0164  bl       ext_00011
L0165  bl       ext_00012

; 101690  GPSkillFaBaoToLearnGongFa::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
