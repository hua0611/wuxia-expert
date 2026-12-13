; 102299  BattleCmdWarSoulEnter::OnRun(player)
L0000  sub      sp, sp, #0x100
L0001  str      x28, [sp, #0xa0]
L0002  stp      x27, x26, [sp, #0xb0]
L0003  stp      x25, x24, [sp, #0xc0]
L0004  stp      x23, x22, [sp, #0xd0]
L0005  stp      x21, x20, [sp, #0xe0]
L0006  stp      x19, x30, [sp, #0xf0]
L0007  adrp     x20, ext_00000
L0008  ldrb     w8, [x20, #0xb3f]
L0009  mov      x19, x1
L0010  mov      x22, x0
L0011  tbnz     w8, #0, L0029
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0x968]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00191
L0019  ldr      x0, [x0, #0xf00]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00202
L0022  ldr      x0, [x0, #0x8e8]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0x688]
L0026  bl       ext_00002
L0027  mov      w8, #1
L0028  strb     w8, [x20, #0xb3f]
L0029  stp      xzr, xzr, [sp, #0x88]
L0030  str      xzr, [sp, #0x80]
L0031  ldr      x8, [x22, #0x20]
L0032  cbz      x8, L0220
L0033  adrp     x9, ext_00202
L0034  ldr      x9, [x9, #0x968]
L0035  ldr      w20, [x8, #0x10]
L0036  ldr      x0, [x9]
L0037  bl       ext_00030
L0038  cbz      x0, L0220
L0039  mov      w1, w20
L0040  mov      x2, xzr
L0041  bl       WarSoulConfigMgr::GetWarSoulBaseConfig
L0042  cbz      x0, L0212
L0043  adrp     x25, ext_00001
L0044  ldr      x25, [x25, #0x688]
L0045  mov      x21, x0
L0046  ldr      x0, [x25]
L0047  ldr      w8, [x0, #0xe0]
L0048  cbnz     w8, L0051
L0049  bl       ext_00016
L0050  ldr      x0, [x25]
L0051  ldr      x8, [x0, #0xb8]
L0052  adrp     x26, ext_00001
L0053  adrp     x28, ext_00191
L0054  adrp     x27, ext_00202
L0055  ldr      x9, [x8, #0x48]
L0056  ldur     q0, [x8, #0x38]
L0057  str      x9, [sp, #0x90]
L0058  str      q0, [sp, #0x80]
L0059  ldrb     w8, [x21, #0x40]
L0060  ldr      x26, [x26, #0x698]
L0061  ldr      x28, [x28, #0xf00]
L0062  ldr      x27, [x27, #0x8e8]
L0063  cbz      w8, L0136
L0064  ldr      x8, [x22, #0x20]
L0065  cbz      x8, L0220
L0066  ldr      x0, [x26]
L0067  ldr      x23, [x8, #0x18]
L0068  ldr      w9, [x0, #0xe0]
L0069  cbnz     w9, L0071
L0070  bl       ext_00016
L0071  mov      x0, x23
L0072  mov      x1, xzr
L0073  bl       FP::FromRaw
L0074  ldr      x8, [x22, #0x20]
L0075  cbz      x8, L0220
L0076  ldr      x9, [x26]
L0077  mov      x23, x0
L0078  ldr      x0, [x8, #0x20]
L0079  mov      x1, xzr
L0080  ldr      x9, [x9, #0xb8]
L0081  ldr      x24, [x9, #0x30]
L0082  bl       FP::FromRaw
L0083  ldr      x8, [x25]
L0084  mov      x25, x0
L0085  ldr      w9, [x8, #0xe0]
L0086  cbnz     w9, L0089
L0087  mov      x0, x8
L0088  bl       ext_00016
L0089  add      x0, sp, #0x80
L0090  mov      x1, x23
L0091  mov      x2, x24
L0092  mov      x3, x25
L0093  mov      x4, xzr
L0094  bl       TSVector::.ctor
L0095  ldr      x0, [x28]
L0096  bl       ext_00030
L0097  cbz      x0, L0220
L0098  ldr      w1, [x21, #0x48]
L0099  mov      x2, xzr
L0100  bl       LevelCfgMgr::GetBornAreaCfg
L0101  cbz      x0, L0212
L0102  ldr      x8, [x22, #0x10]
L0103  cbz      x8, L0220
L0104  mov      x23, x0
L0105  ldr      x0, [x27]
L0106  ldr      x24, [x8, #0x78]
L0107  bl       ext_00004
L0108  mov      x1, x24
L0109  mov      x22, x0
L0110  bl       LevelBronHelp::.ctor
L0111  ldr      x0, [x26]
L0112  ldr      w8, [x0, #0xe0]
L0113  cbnz     w8, L0115
L0114  bl       ext_00016
L0115  mov      w0, #1
L0116  mov      x1, xzr
L0117  bl       FP::op_Implicit
L0118  cbz      x22, L0220
L0119  mov      x2, x0
L0120  mov      x0, x22
L0121  mov      x1, x23
L0122  bl       LevelBronHelp::Init
L0123  ldr      x8, [sp, #0x90]
L0124  ldr      q0, [sp, #0x80]
L0125  add      x1, sp, #0x40
L0126  mov      x0, x22
L0127  str      x8, [sp, #0x50]
L0128  add      x8, sp, #0x60
L0129  str      q0, [sp, #0x40]
L0130  bl       LevelBronHelp::GetClampPos
L0131  ldr      q0, [sp, #0x60]
L0132  ldr      x8, [sp, #0x70]
L0133  str      q0, [sp, #0x80]
L0134  str      x8, [sp, #0x90]
L0135  b        L0168
L0136  ldr      x0, [x28]
L0137  bl       ext_00030
L0138  cbz      x0, L0220
L0139  ldr      w1, [x21, #0x44]
L0140  mov      x2, xzr
L0141  bl       LevelCfgMgr::GetBornAreaCfg
L0142  cbz      x0, L0212
L0143  ldr      x8, [x22, #0x10]
L0144  cbz      x8, L0220
L0145  mov      x23, x0
L0146  ldr      x0, [x27]
L0147  ldr      x24, [x8, #0x78]
L0148  bl       ext_00004
L0149  mov      x1, x24
L0150  mov      x22, x0
L0151  bl       LevelBronHelp::.ctor
L0152  ldr      x0, [x26]
L0153  ldr      w8, [x0, #0xe0]
L0154  cbnz     w8, L0156
L0155  bl       ext_00016
L0156  mov      w0, #1
L0157  mov      x1, xzr
L0158  bl       FP::op_Implicit
L0159  cbz      x22, L0220
L0160  mov      x2, x0
L0161  mov      x0, x22
L0162  mov      x1, x23
L0163  bl       LevelBronHelp::Init
L0164  add      x1, sp, #0x80
L0165  mov      x0, x22
L0166  mov      w2, wzr
L0167  bl       LevelBronHelp::GetBronVector
L0168  ldr      x0, [x26]
L0169  ldr      x22, [x21, #0x28]
L0170  ldr      w8, [x0, #0xe0]
L0171  cbnz     w8, L0173
L0172  bl       ext_00016
L0173  mov      w0, wzr
L0174  mov      x1, xzr
L0175  bl       FP::op_Implicit
L0176  mov      x1, x0
L0177  mov      x0, x22
L0178  mov      x2, xzr
L0179  bl       FP::op_GreaterThan
L0180  cbz      x19, L0220
L0181  mov      w8, w0
L0182  ldr      x0, [x19, #0x38]
L0183  tbz      w8, #0, L0199
L0184  ldr      q0, [sp, #0x80]
L0185  ldr      x8, [sp, #0x90]
L0186  ldr      x1, [x21, #0x28]
L0187  str      q0, [sp, #0x60]
L0188  str      x8, [sp, #0x70]
L0189  cbz      x0, L0220
L0190  ldr      q0, [sp, #0x60]
L0191  ldr      x8, [sp, #0x70]
L0192  add      x3, sp, #0x20
L0193  mov      w2, w20
L0194  mov      x4, xzr
L0195  str      q0, [sp, #0x20]
L0196  str      x8, [sp, #0x30]
L0197  bl       BattleWarSoulMgr::DelayCreateWarSoul
L0198  b        L0212
L0199  ldr      q0, [sp, #0x80]
L0200  ldr      x8, [sp, #0x90]
L0201  str      q0, [sp, #0x60]
L0202  str      x8, [sp, #0x70]
L0203  cbz      x0, L0220
L0204  ldr      q0, [sp, #0x60]
L0205  ldr      x8, [sp, #0x70]
L0206  mov      x2, sp
L0207  mov      w1, w20
L0208  mov      x3, xzr
L0209  str      q0, [sp]
L0210  str      x8, [sp, #0x10]
L0211  bl       BattleWarSoulMgr::CreateWarSoul
L0212  ldp      x19, x30, [sp, #0xf0]
L0213  ldp      x21, x20, [sp, #0xe0]
L0214  ldp      x23, x22, [sp, #0xd0]
L0215  ldp      x25, x24, [sp, #0xc0]
L0216  ldp      x27, x26, [sp, #0xb0]
L0217  ldr      x28, [sp, #0xa0]
L0218  add      sp, sp, #0x100
L0219  ret
L0220  bl       ext_00011

; 102300  BattleCmdWarSoulEnter::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00184
L0004  ldrb     w8, [x20, #0xb40]
L0005  ldr      x21, [x21, #0x298]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00184
L0009  ldr      x0, [x0, #0x298]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xb40]
L0013  ldr      x1, [x21]
L0014  mov      x0, x19
L0015  ldp      x19, x30, [sp, #0x10]
L0016  ldp      x21, x20, [sp], #0x20
L0017  b        ext_00517
