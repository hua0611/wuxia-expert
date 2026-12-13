; 101828  BattleRuntimeCheckSnap::Snap(battle)
L0000  sub      sp, sp, #0xa0
L0001  stp      x28, x27, [sp, #0x40]
L0002  stp      x26, x25, [sp, #0x50]
L0003  stp      x24, x23, [sp, #0x60]
L0004  stp      x22, x21, [sp, #0x70]
L0005  stp      x20, x19, [sp, #0x80]
L0006  stp      x29, x30, [sp, #0x90]
L0007  adrp     x21, ext_00000
L0008  ldrb     w8, [x21, #0xa3b]
L0009  mov      x20, x1
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0044
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0x820]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0x828]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x698]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0xa50]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00202
L0025  ldr      x0, [x0, #0x830]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00202
L0028  ldr      x0, [x0, #0x838]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00202
L0031  ldr      x0, [x0, #0x840]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00202
L0034  ldr      x0, [x0, #0x848]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00001
L0037  ldr      x0, [x0, #0xcb0]
L0038  bl       ext_00002
L0039  adrp     x0, ext_00001
L0040  ldr      x0, [x0, #0xcb8]
L0041  bl       ext_00002
L0042  mov      w8, #1
L0043  strb     w8, [x21, #0xa3b]
L0044  str      xzr, [sp, #0x38]
L0045  cbz      x20, L0316
L0046  ldr      x0, [x20, #0x20]
L0047  cbz      x0, L0316
L0048  ldr      x8, [x0, #0x88]
L0049  cbz      x8, L0316
L0050  ldr      x8, [x8, #0x10]
L0051  adrp     x21, ext_00001
L0052  str      x8, [x19, #0x10]
L0053  ldr      x8, [x0]
L0054  ldr      x9, [x8, #0x338]
L0055  ldr      x1, [x8, #0x340]
L0056  ldr      x21, [x21, #0x698]
L0057  blr      x9
L0058  ldr      x8, [x21]
L0059  str      x0, [sp, #0x38]
L0060  ldr      w9, [x8, #0xe0]
L0061  cbnz     w9, L0064
L0062  mov      x0, x8
L0063  bl       ext_00016
L0064  add      x0, sp, #0x38
L0065  mov      x1, xzr
L0066  bl       FP::AsInt
L0067  str      w0, [x19, #0x18]
L0068  ldr      x0, [x20, #0x20]
L0069  cbz      x0, L0316
L0070  ldr      x8, [x0]
L0071  ldr      x9, [x8, #0x318]
L0072  ldr      x1, [x8, #0x320]
L0073  blr      x9
L0074  str      w0, [x19, #0x1c]
L0075  ldr      x0, [x20, #0x20]
L0076  cbz      x0, L0316
L0077  mov      x1, xzr
L0078  bl       BattleLevelLogic::GetBossRemainHp
L0079  stp      x0, x1, [x19, #0x30]
L0080  ldr      x0, [x20, #0x20]
L0081  cbz      x0, L0316
L0082  ldr      x8, [x0]
L0083  ldr      x9, [x8, #0x288]
L0084  ldr      x1, [x8, #0x290]
L0085  blr      x9
L0086  ldr      x8, [x19, #0x20]
L0087  str      w0, [x19, #0x40]
L0088  cbz      x8, L0316
L0089  ldp      w2, w9, [x8, #0x18]
L0090  add      w9, w9, #1
L0091  cmp      w2, #1
L0092  stp      wzr, w9, [x8, #0x18]
L0093  b.lt     L0098
L0094  ldr      x0, [x8, #0x10]
L0095  mov      w1, wzr
L0096  mov      x3, xzr
L0097  bl       ext_00059
L0098  ldr      x8, [x19, #0x28]
L0099  cbz      x8, L0316
L0100  ldp      w2, w9, [x8, #0x18]
L0101  add      w9, w9, #1
L0102  cmp      w2, #1
L0103  stp      wzr, w9, [x8, #0x18]
L0104  b.lt     L0109
L0105  ldr      x0, [x8, #0x10]
L0106  mov      w1, wzr
L0107  mov      x3, xzr
L0108  bl       ext_00059
L0109  ldr      x8, [x20, #0x10]
L0110  cbz      x8, L0316
L0111  ldr      x21, [x8, #0x38]
L0112  cbz      x21, L0316
L0113  mov      x0, x21
L0114  mov      x1, xzr
L0115  bl       PlayerManager::GetPlayerCnt
L0116  cmp      w0, #1
L0117  b.lt     L0166
L0118  adrp     x25, ext_00202
L0119  adrp     x26, ext_00202
L0120  ldr      x25, [x25, #0x828]
L0121  ldr      x26, [x26, #0x830]
L0122  mov      w22, wzr
L0123  mov      x0, x21
L0124  mov      w1, w22
L0125  mov      x2, xzr
L0126  bl       PlayerManager::GetPlayerByIdx
L0127  ldr      x8, [x25]
L0128  mov      x23, x0
L0129  mov      x0, x8
L0130  bl       ext_00004
L0131  mov      x24, x0
L0132  bl       BattlePlayRuntimeData::.ctor
L0133  ldr      x0, [x19, #0x20]
L0134  cbz      x0, L0316
L0135  ldr      w10, [x0, #0x1c]
L0136  ldr      x8, [x0, #0x10]
L0137  ldr      x9, [x26]
L0138  add      w10, w10, #1
L0139  str      w10, [x0, #0x1c]
L0140  cbz      x8, L0316
L0141  ldrsw    x10, [x0, #0x18]
L0142  ldr      w11, [x8, #0x18]
L0143  cmp      w10, w11
L0144  b.hs     L0151
L0145  add      w9, w10, #1
L0146  add      x8, x8, x10, lsl #3
L0147  str      w9, [x0, #0x18]
L0148  str      x24, [x8, #0x20]
L0149  cbnz     x24, L0157
L0150  b        L0316
L0151  ldr      x8, [x9, #0x20]
L0152  mov      x1, x24
L0153  ldr      x8, [x8, #0xc0]
L0154  ldr      x2, [x8, #0x70]
L0155  bl       ext_00075
L0156  cbz      x24, L0316
L0157  mov      x0, x24
L0158  mov      x1, x23
L0159  bl       BattlePlayRuntimeData::Snap
L0160  mov      x0, x21
L0161  mov      x1, xzr
L0162  add      w22, w22, #1
L0163  bl       PlayerManager::GetPlayerCnt
L0164  cmp      w22, w0
L0165  b.lt     L0123
L0166  ldr      x8, [x20, #0x10]
L0167  cbz      x8, L0316
L0168  ldr      x8, [x8, #0x40]
L0169  cbz      x8, L0316
L0170  ldr      x20, [x8, #0x20]
L0171  cbz      x20, L0316
L0172  ldr      w8, [x20, #0x18]
L0173  cmp      w8, #1
L0174  b.lt     L0308
L0175  adrp     x29, ext_00001
L0176  ldr      x29, [x29, #0xcb8]
L0177  mov      w21, wzr
L0178  ldr      x2, [x29]
L0179  mov      x0, x20
L0180  mov      w1, w21
L0181  bl       ext_00039
L0182  cbz      x0, L0316
L0183  ldr      x8, [x0]
L0184  mov      x23, x0
L0185  ldp      x9, x1, [x8, #0x1e8]
L0186  blr      x9
L0187  cmp      w0, #2
L0188  b.ne     L0304
L0189  mov      x0, x23
L0190  mov      x1, xzr
L0191  bl       ActorEntity::get_IsDied
L0192  tbnz     w0, #0, L0304
L0193  adrp     x8, ext_00202
L0194  ldr      x8, [x8, #0x820]
L0195  ldr      x0, [x8]
L0196  bl       ext_00004
L0197  mov      x1, xzr
L0198  mov      x22, x0
L0199  bl       ext_00015
L0200  mov      x0, x23
L0201  mov      x1, xzr
L0202  bl       ActorEntity::get_ActorID
L0203  cbz      x22, L0316
L0204  str      w0, [x22, #0x10]
L0205  ldr      x8, [x23]
L0206  mov      x0, x23
L0207  ldp      x9, x1, [x8, #0x1a8]
L0208  blr      x9
L0209  str      w0, [x22, #0x14]
L0210  ldr      x0, [x23, #0x188]
L0211  cbz      x0, L0316
L0212  ldr      w26, [x0, #0xa0]
L0213  mov      x1, xzr
L0214  bl       ActorData::get_RealHp
L0215  mov      x24, x0
L0216  ldr      x0, [x23, #0x188]
L0217  cbz      x0, L0316
L0218  mov      x25, x1
L0219  sub      w8, w26, #1
L0220  mov      x1, xzr
L0221  bic      w26, w8, w8, asr #31
L0222  bl       ActorData::get_SingleHpRealMaxHp
L0223  adrp     x8, ext_00001
L0224  ldr      x8, [x8, #0xa50]
L0225  mov      x27, x0
L0226  mov      x28, x1
L0227  ldr      x0, [x8]
L0228  ldr      w8, [x0, #0xe0]
L0229  cbnz     w8, L0231
L0230  bl       ext_00016
L0231  mov      w0, w26
L0232  mov      x1, x27
L0233  mov      x2, x28
L0234  mov      x3, xzr
L0235  bl       Int128::op_Multiply
L0236  mov      x2, x0
L0237  mov      x3, x1
L0238  mov      x0, x24
L0239  mov      x1, x25
L0240  mov      x4, xzr
L0241  bl       Int128::op_Addition
L0242  stp      x0, x1, [x22, #0x18]
L0243  ldr      x8, [x23, #0x10]
L0244  cbz      x8, L0316
L0245  ldr      x0, [x8, #0x78]
L0246  cbz      x0, L0316
L0247  mov      x1, xzr
L0248  bl       BattleLevelLogic::GetBossRemainHp
L0249  ldr      x8, [x23, #0x10]
L0250  cbz      x8, L0316
L0251  ldr      x2, [x8, #0x90]
L0252  mov      x3, xzr
L0253  bl       Int128::op_Multiply
L0254  stp      x0, x1, [x22, #0x28]
L0255  ldr      x8, [x23, #0x10]
L0256  cbz      x8, L0316
L0257  ldr      x8, [x8, #0x90]
L0258  str      x8, [x22, #0x38]
L0259  ldr      x8, [x23, #0x188]
L0260  cbz      x8, L0316
L0261  ldur     q0, [x8, #0x88]
L0262  add      x8, sp, #8
L0263  mov      x0, x23
L0264  mov      x1, xzr
L0265  str      q0, [x22, #0x40]
L0266  bl       ActorEntity::get_Position
L0267  ldr      x8, [sp, #0x18]
L0268  ldur     q0, [sp, #8]
L0269  mov      x0, x23
L0270  str      x8, [sp, #0x30]
L0271  str      q0, [sp, #0x20]
L0272  str      x8, [x22, #0x60]
L0273  str      q0, [x22, #0x50]
L0274  ldr      x8, [x23]
L0275  ldr      x9, [x8, #0x248]
L0276  ldr      x1, [x8, #0x250]
L0277  blr      x9
L0278  and      w8, w0, #1
L0279  strb     w8, [x22, #0x68]
L0280  ldr      x0, [x19, #0x28]
L0281  cbz      x0, L0316
L0282  adrp     x9, ext_00202
L0283  ldr      w10, [x0, #0x1c]
L0284  ldr      x8, [x0, #0x10]
L0285  ldr      x9, [x9, #0x838]
L0286  add      w10, w10, #1
L0287  ldr      x9, [x9]
L0288  str      w10, [x0, #0x1c]
L0289  cbz      x8, L0316
L0290  ldrsw    x10, [x0, #0x18]
L0291  ldr      w11, [x8, #0x18]
L0292  cmp      w10, w11
L0293  b.hs     L0299
L0294  add      w9, w10, #1
L0295  add      x8, x8, x10, lsl #3
L0296  str      w9, [x0, #0x18]
L0297  str      x22, [x8, #0x20]
L0298  b        L0304
L0299  ldr      x8, [x9, #0x20]
L0300  mov      x1, x22
L0301  ldr      x8, [x8, #0xc0]
L0302  ldr      x2, [x8, #0x70]
L0303  bl       ext_00075
L0304  ldr      w8, [x20, #0x18]
L0305  add      w21, w21, #1
L0306  cmp      w21, w8
L0307  b.lt     L0178
L0308  ldp      x29, x30, [sp, #0x90]
L0309  ldp      x20, x19, [sp, #0x80]
L0310  ldp      x22, x21, [sp, #0x70]
L0311  ldp      x24, x23, [sp, #0x60]
L0312  ldp      x26, x25, [sp, #0x50]
L0313  ldp      x28, x27, [sp, #0x40]
L0314  add      sp, sp, #0xa0
L0315  ret
L0316  bl       ext_00011

; 101829  BattleRuntimeCheckSnap::.ctor()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  adrp     x24, ext_00202
L0006  adrp     x20, ext_00202
L0007  adrp     x22, ext_00202
L0008  adrp     x21, ext_00202
L0009  ldrb     w8, [x23, #0xa3c]
L0010  ldr      x24, [x24, #0x850]
L0011  ldr      x20, [x20, #0x858]
L0012  ldr      x22, [x22, #0x860]
L0013  ldr      x21, [x21, #0x868]
L0014  mov      x19, x0
L0015  tbnz     w8, #0, L0030
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0x868]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00202
L0020  ldr      x0, [x0, #0x858]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00202
L0023  ldr      x0, [x0, #0x850]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00202
L0026  ldr      x0, [x0, #0x860]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x23, #0xa3c]
L0030  ldr      x0, [x24]
L0031  bl       ext_00004
L0032  ldr      x1, [x20]
L0033  mov      x20, x0
L0034  bl       ext_00055
L0035  str      x20, [x19, #0x20]
L0036  ldr      x0, [x22]
L0037  bl       ext_00004
L0038  ldr      x1, [x21]
L0039  mov      x20, x0
L0040  bl       ext_00055
L0041  str      x20, [x19, #0x28]
L0042  mov      x0, x19
L0043  ldp      x19, x30, [sp, #0x30]
L0044  ldp      x21, x20, [sp, #0x20]
L0045  ldp      x23, x22, [sp, #0x10]
L0046  mov      x1, xzr
L0047  ldr      x24, [sp], #0x40
L0048  b        ext_00015
