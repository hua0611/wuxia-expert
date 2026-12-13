; 102097  WaveRefresh::Create(logic, mgr)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00000
L0004  adrp     x22, ext_00202
L0005  ldrb     w8, [x23, #0xac3]
L0006  ldr      x22, [x22, #0x8e8]
L0007  mov      x21, x2
L0008  mov      x20, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x980]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x8e8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0xc70]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x23, #0xac3]
L0022  str      x20, [x19, #0x50]
L0023  str      x21, [x19, #0x88]
L0024  ldr      x0, [x22]
L0025  bl       ext_00004
L0026  mov      x1, x20
L0027  mov      x21, x0
L0028  bl       LevelBronHelp::.ctor
L0029  ldr      x8, [x19, #0x50]
L0030  str      x21, [x19, #0x78]
L0031  cbz      x8, L0054
L0032  ldr      x8, [x8, #0x10]
L0033  cbz      x8, L0054
L0034  adrp     x9, ext_00001
L0035  ldr      x9, [x9, #0x980]
L0036  adrp     x21, ext_00202
L0037  ldr      x20, [x8, #0x40]
L0038  ldr      x0, [x9]
L0039  ldr      x21, [x21, #0xc70]
L0040  bl       ext_00004
L0041  ldr      x2, [x21]
L0042  mov      x1, x19
L0043  mov      x3, xzr
L0044  mov      x21, x0
L0045  bl       ext_00028
L0046  cbz      x20, L0054
L0047  mov      x0, x20
L0048  mov      x1, x21
L0049  ldp      x19, x30, [sp, #0x20]
L0050  ldp      x21, x20, [sp, #0x10]
L0051  mov      x2, xzr
L0052  ldp      x23, x22, [sp], #0x30
L0053  b        ActorEntityMgr::add_OnActorDieAction
L0054  bl       ext_00011

; 102098  WaveRefresh::InitFromPool()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xac4]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xec8]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xac4]
L0016  ldr      x0, [x20]
L0017  ldr      w8, [x0, #0xe0]
L0018  cbnz     w8, L0020
L0019  bl       ext_00016
L0020  mov      w0, wzr
L0021  mov      x1, xzr
L0022  bl       FP::op_Implicit
L0023  str      x0, [x19, #0x10]
L0024  mov      w0, wzr
L0025  mov      x1, xzr
L0026  bl       FP::op_Implicit
L0027  str      x0, [x19, #0x20]
L0028  mov      w0, wzr
L0029  mov      x1, xzr
L0030  bl       FP::op_Implicit
L0031  str      x0, [x19, #0x38]
L0032  mov      w0, wzr
L0033  mov      x1, xzr
L0034  strb     wzr, [x19, #0x40]
L0035  bl       FP::op_Implicit
L0036  ldr      x8, [x19, #0xa8]
L0037  str      x0, [x19, #0x30]
L0038  strb     wzr, [x19, #0x18]
L0039  cbz      x8, L0087
L0040  ldp      w2, w9, [x8, #0x18]
L0041  add      w9, w9, #1
L0042  cmp      w2, #1
L0043  stp      wzr, w9, [x8, #0x18]
L0044  b.lt     L0049
L0045  ldr      x0, [x8, #0x10]
L0046  mov      w1, wzr
L0047  mov      x3, xzr
L0048  bl       ext_00059
L0049  mov      w0, wzr
L0050  mov      x1, xzr
L0051  bl       FP::op_Implicit
L0052  str      x0, [x19, #0xb0]
L0053  movi     v0.2d, #0000000000000000
L0054  mov      x0, x19
L0055  str      xzr, [x19, #0x80]
L0056  str      wzr, [x19, #0xc0]
L0057  str      wzr, [x19, #0xd8]
L0058  str      d0, [x19, #0xb8]
L0059  str      d0, [x19, #0xd0]
L0060  stp      xzr, xzr, [x19, #0x60]
L0061  bl       WaveRefresh::ResetPlayerDropData
L0062  ldr      x8, [x20]
L0063  mov      w0, #0x14
L0064  mov      x1, xzr
L0065  ldr      x8, [x8, #0xb8]
L0066  ldr      x8, [x8, #0x30]
L0067  str      xzr, [x19, #0x88]
L0068  stp      xzr, xzr, [x19, #0x50]
L0069  str      xzr, [x19, #0x48]
L0070  str      x8, [x19, #0x28]
L0071  stp      xzr, xzr, [x19, #0x70]
L0072  bl       FP::op_Implicit
L0073  str      x0, [x19, #0x90]
L0074  ldr      x8, [x20]
L0075  ldr      x9, [x8, #0xb8]
L0076  ldr      x9, [x9, #0x30]
L0077  str      x9, [x19, #0x98]
L0078  ldr      x8, [x8, #0xb8]
L0079  mov      w9, #0x64
L0080  ldr      x8, [x8, #0x30]
L0081  str      w9, [x19, #0xa0]
L0082  str      xzr, [x19, #0xc8]
L0083  str      x8, [x19, #0x90]
L0084  ldp      x19, x30, [sp, #0x10]
L0085  ldp      x21, x20, [sp], #0x20
L0086  ret
L0087  bl       ext_00011

; 102099  WaveRefresh::Init(curWaveBaseConfig, triggerType)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x22, ext_00000
L0007  ldrb     w8, [x22, #0xac5]
L0008  mov      w20, w2
L0009  mov      x21, x1
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0047
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0xc78]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x698]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00202
L0019  ldr      x0, [x0, #0xc80]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00202
L0022  ldr      x0, [x0, #0xb0]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00191
L0025  ldr      x0, [x0, #0xf00]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00137
L0028  ldr      x0, [x0, #0x140]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00001
L0031  ldr      x0, [x0, #0x9b8]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00202
L0034  ldr      x0, [x0, #0xc88]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00202
L0037  ldr      x0, [x0, #0xbd0]
L0038  bl       ext_00002
L0039  adrp     x0, ext_00202
L0040  ldr      x0, [x0, #0xbd8]
L0041  bl       ext_00002
L0042  adrp     x0, ext_00001
L0043  ldr      x0, [x0, #0xaa0]
L0044  bl       ext_00002
L0045  mov      w8, #1
L0046  strb     w8, [x22, #0xac5]
L0047  str      x21, [x19, #0x48]
L0048  cbz      x21, L0258
L0049  ldr      x8, [x21, #0x88]
L0050  adrp     x9, ext_00001
L0051  adrp     x22, ext_00001
L0052  str      x8, [x19, #0x20]
L0053  ldr      x8, [x21, #0x28]
L0054  str      x8, [x19, #0x38]
L0055  ldrb     w8, [x21, #0x6c]
L0056  cmp      w8, #1
L0057  cset     w8, eq
L0058  strb     w8, [x19, #0x40]
L0059  ldr      x8, [x21, #0x70]
L0060  ldr      x9, [x9, #0x698]
L0061  str      x8, [x19, #0x28]
L0062  ldr      x0, [x9]
L0063  ldr      w21, [x21, #0x7c]
L0064  ldr      w8, [x0, #0xe0]
L0065  ldr      x22, [x22, #0x9b8]
L0066  cbnz     w8, L0068
L0067  bl       ext_00016
L0068  mov      x0, x21
L0069  mov      x1, xzr
L0070  bl       FP::op_Implicit
L0071  str      x0, [x19, #0xb0]
L0072  ldr      x0, [x22]
L0073  bl       ext_00030
L0074  cbz      x0, L0258
L0075  mov      w1, #0x21f
L0076  mov      x2, xzr
L0077  bl       ParamConfigMgr::GetIntParam
L0078  mov      x1, xzr
L0079  str      w0, [x19, #0xa0]
L0080  bl       FP::op_Implicit
L0081  ldr      x8, [x19, #0x48]
L0082  cbz      x8, L0258
L0083  mov      x21, x0
L0084  ldr      w0, [x8, #0x80]
L0085  adrp     x22, ext_00001
L0086  ldr      x22, [x22, #0xaa0]
L0087  mov      x1, xzr
L0088  bl       FP::op_Implicit
L0089  ldr      x8, [x22]
L0090  mov      x22, x0
L0091  ldr      w9, [x8, #0xe0]
L0092  cbnz     w9, L0095
L0093  mov      x0, x8
L0094  bl       ext_00016
L0095  mov      x0, x21
L0096  mov      x1, x22
L0097  mov      x2, xzr
L0098  bl       TSMath::Min
L0099  ldr      w8, [x19, #0xa0]
L0100  str      x0, [x19, #0x90]
L0101  mov      x1, xzr
L0102  mov      w0, w8
L0103  bl       FP::op_Implicit
L0104  ldr      x8, [x19, #0x48]
L0105  cbz      x8, L0258
L0106  mov      x21, x0
L0107  ldr      w0, [x8, #0x78]
L0108  mov      x1, xzr
L0109  bl       FP::op_Implicit
L0110  mov      x1, x0
L0111  mov      x0, x21
L0112  mov      x2, xzr
L0113  bl       TSMath::Min
L0114  ldr      x8, [x19, #0x48]
L0115  str      x0, [x19, #0x98]
L0116  cbz      x8, L0258
L0117  ldr      x9, [x8, #0x30]
L0118  ldr      x8, [x19, #0x50]
L0119  str      x9, [x19, #0xd0]
L0120  cbz      x8, L0258
L0121  ldr      x8, [x8, #0x10]
L0122  cbz      x8, L0258
L0123  ldr      x8, [x8, #0x38]
L0124  cbz      x8, L0258
L0125  ldr      x21, [x8, #0x20]
L0126  cbz      x21, L0258
L0127  ldr      w8, [x21, #0x18]
L0128  cmp      w8, #1
L0129  b.lt     L0198
L0130  adrp     x25, ext_00202
L0131  adrp     x26, ext_00202
L0132  adrp     x27, ext_00202
L0133  adrp     x28, ext_00202
L0134  ldr      x25, [x25, #0xbd8]
L0135  ldr      x26, [x26, #0xc80]
L0136  ldr      x27, [x27, #0xc78]
L0137  ldr      x28, [x28, #0xc88]
L0138  mov      w22, wzr
L0139  ldr      x2, [x25]
L0140  mov      x0, x21
L0141  mov      w1, w22
L0142  bl       ext_00039
L0143  ldr      x8, [x26]
L0144  mov      x24, x0
L0145  mov      x0, x8
L0146  bl       ext_00030
L0147  cbz      x0, L0258
L0148  ldr      x1, [x27]
L0149  bl       ext_00058
L0150  cbz      x24, L0258
L0151  ldr      x8, [x24, #0x60]
L0152  cbz      x8, L0258
L0153  ldr      x9, [x19, #0x48]
L0154  cbz      x9, L0258
L0155  ldr      w9, [x9, #0x38]
L0156  ldrsw    x8, [x8, #0x10]
L0157  ldr      x2, [x25]
L0158  mov      x23, x0
L0159  cmp      x9, #0
L0160  cset     w24, ne
L0161  cmp      x9, x8
L0162  mov      x0, x21
L0163  mov      w1, w22
L0164  cset     w29, le
L0165  bl       ext_00039
L0166  cbz      x0, L0258
L0167  cbz      x23, L0258
L0168  ldr      x8, [x0, #0x18]
L0169  and      w9, w24, w29
L0170  str      w9, [x23, #0x20]
L0171  str      x8, [x23, #0x10]
L0172  ldr      x0, [x19, #0xe0]
L0173  cbz      x0, L0258
L0174  ldr      w10, [x0, #0x1c]
L0175  ldr      x8, [x0, #0x10]
L0176  ldr      x9, [x28]
L0177  add      w10, w10, #1
L0178  str      w10, [x0, #0x1c]
L0179  cbz      x8, L0258
L0180  ldrsw    x10, [x0, #0x18]
L0181  ldr      w11, [x8, #0x18]
L0182  cmp      w10, w11
L0183  b.hs     L0189
L0184  add      w9, w10, #1
L0185  add      x8, x8, x10, lsl #3
L0186  str      w9, [x0, #0x18]
L0187  str      x23, [x8, #0x20]
L0188  b        L0194
L0189  ldr      x8, [x9, #0x20]
L0190  mov      x1, x23
L0191  ldr      x8, [x8, #0xc0]
L0192  ldr      x2, [x8, #0x70]
L0193  bl       ext_00075
L0194  ldr      w8, [x21, #0x18]
L0195  add      w22, w22, #1
L0196  cmp      w22, w8
L0197  b.lt     L0139
L0198  adrp     x8, ext_00137
L0199  ldr      x8, [x8, #0x140]
L0200  str      w20, [x19, #0xd8]
L0201  ldr      x0, [x8]
L0202  bl       ext_00030
L0203  ldr      x8, [x19, #0x48]
L0204  cbz      x8, L0258
L0205  cbz      x0, L0258
L0206  ldr      w1, [x8, #0x64]
L0207  adrp     x20, ext_00191
L0208  ldr      x20, [x20, #0xf00]
L0209  mov      x2, xzr
L0210  bl       MonsterConfigMgr::GetMonsterCfg
L0211  str      x0, [x19, #0x58]
L0212  ldr      x0, [x20]
L0213  bl       ext_00030
L0214  ldr      x8, [x19, #0x48]
L0215  cbz      x8, L0258
L0216  cbz      x0, L0258
L0217  ldr      w1, [x8, #0x68]
L0218  mov      x2, xzr
L0219  bl       LevelCfgMgr::GetBornAreaCfg
L0220  ldr      x8, [x19, #0x78]
L0221  str      x0, [x19, #0x70]
L0222  cbz      x8, L0258
L0223  ldr      x2, [x19, #0xb0]
L0224  mov      x1, x0
L0225  mov      x0, x8
L0226  bl       LevelBronHelp::Init
L0227  ldr      x8, [x19, #0x48]
L0228  cbz      x8, L0258
L0229  ldr      w9, [x8, #0x3c]
L0230  cbz      w9, L0248
L0231  ldr      w8, [x8, #0x40]
L0232  cbz      w8, L0248
L0233  adrp     x8, ext_00202
L0234  ldr      x8, [x8, #0xb0]
L0235  ldr      x0, [x8]
L0236  bl       ext_00030
L0237  ldr      x8, [x19, #0x48]
L0238  cbz      x8, L0258
L0239  cbz      x0, L0258
L0240  ldr      w1, [x8, #0x3c]
L0241  mov      x2, xzr
L0242  bl       DropItemConfigMgr::GetDropCfg
L0243  ldr      x8, [x19, #0x48]
L0244  str      x0, [x19, #0x60]
L0245  cbz      x8, L0258
L0246  ldr      w8, [x8, #0x40]
L0247  str      w8, [x19, #0xc0]
L0248  mov      x0, x19
L0249  bl       WaveRefresh::CompensatoryDropItem
L0250  ldp      x29, x30, [sp, #0x50]
L0251  ldp      x20, x19, [sp, #0x40]
L0252  ldp      x22, x21, [sp, #0x30]
L0253  ldp      x24, x23, [sp, #0x20]
L0254  ldp      x26, x25, [sp, #0x10]
L0255  mov      w0, #1
L0256  ldp      x28, x27, [sp], #0x60
L0257  ret
L0258  bl       ext_00011

; 102100  WaveRefresh::CompensatoryDropGood()
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xac6]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0035
L0009  adrp     x0, ext_00202
L0010  ldr      x0, [x0, #0xce0]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0xc38]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0xbb8]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00202
L0019  ldr      x0, [x0, #0xce8]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00202
L0022  ldr      x0, [x0, #0xcf0]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00202
L0025  ldr      x0, [x0, #0xca0]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00202
L0028  ldr      x0, [x0, #0xca8]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00202
L0031  ldr      x0, [x0, #0xb98]
L0032  bl       ext_00002
L0033  mov      w8, #1
L0034  strb     w8, [x20, #0xac6]
L0035  ldr      x8, [x19, #0x48]
L0036  cbz      x8, L0161
L0037  ldr      w9, [x19, #0xc0]
L0038  ldr      w10, [x8, #0x7c]
L0039  cmp      w10, w9
L0040  b.ls     L0155
L0041  ldr      x8, [x19, #0x88]
L0042  cbz      x8, L0161
L0043  ldr      x11, [x8, #0xb0]
L0044  cbz      x11, L0155
L0045  ldrsw    x21, [x11, #0x18]
L0046  cmp      w21, #1
L0047  b.lt     L0155
L0048  adrp     x24, ext_00202
L0049  adrp     x23, ext_00202
L0050  ldr      x24, [x24, #0xb98]
L0051  ldr      x23, [x23, #0xcf0]
L0052  add      x11, x21, x9
L0053  cmp      x11, x10
L0054  b.le     L0119
L0055  subs     w20, w10, w9
L0056  b.eq     L0106
L0057  adrp     x25, ext_00202
L0058  adrp     x26, ext_00202
L0059  ldr      x25, [x25, #0xca8]
L0060  ldr      x26, [x26, #0xc38]
L0061  mov      w21, wzr
L0062  ldr      x22, [x19, #0xc8]
L0063  cbnz     x22, L0071
L0064  ldr      x0, [x24]
L0065  bl       ext_00004
L0066  ldr      x2, [x23]
L0067  mov      w1, w20
L0068  mov      x22, x0
L0069  bl       ext_00073
L0070  str      x22, [x19, #0xc8]
L0071  ldr      x8, [x19, #0x88]
L0072  cbz      x8, L0161
L0073  ldr      x0, [x8, #0xb0]
L0074  cbz      x0, L0161
L0075  ldr      x2, [x25]
L0076  mov      w1, w21
L0077  bl       ext_00039
L0078  cbz      x22, L0161
L0079  ldr      w10, [x22, #0x1c]
L0080  ldr      x8, [x22, #0x10]
L0081  ldr      x9, [x26]
L0082  add      w10, w10, #1
L0083  str      w10, [x22, #0x1c]
L0084  cbz      x8, L0161
L0085  ldrsw    x10, [x22, #0x18]
L0086  ldr      w11, [x8, #0x18]
L0087  mov      x1, x0
L0088  cmp      w10, w11
L0089  b.hs     L0095
L0090  add      w9, w10, #1
L0091  add      x8, x8, x10, lsl #3
L0092  str      w9, [x22, #0x18]
L0093  str      x1, [x8, #0x20]
L0094  b        L0100
L0095  ldr      x8, [x9, #0x20]
L0096  mov      x0, x22
L0097  ldr      x8, [x8, #0xc0]
L0098  ldr      x2, [x8, #0x70]
L0099  bl       ext_00075
L0100  add      w21, w21, #1
L0101  sxtw     x8, w21
L0102  cmp      x8, x20
L0103  b.lt     L0062
L0104  ldr      x8, [x19, #0x88]
L0105  cbz      x8, L0161
L0106  ldr      x0, [x8, #0xb0]
L0107  cbz      x0, L0161
L0108  adrp     x8, ext_00202
L0109  ldr      x8, [x8, #0xce8]
L0110  mov      w2, w20
L0111  ldp      x19, x30, [sp, #0x40]
L0112  ldp      x21, x20, [sp, #0x30]
L0113  ldr      x3, [x8]
L0114  ldp      x23, x22, [sp, #0x20]
L0115  ldp      x25, x24, [sp, #0x10]
L0116  mov      w1, wzr
L0117  ldr      x26, [sp], #0x50
L0118  b        ext_00120
L0119  ldr      x20, [x19, #0xc8]
L0120  cbnz     x20, L0131
L0121  ldr      x0, [x24]
L0122  bl       ext_00004
L0123  ldr      x2, [x23]
L0124  mov      w1, w21
L0125  mov      x20, x0
L0126  bl       ext_00073
L0127  ldr      x8, [x19, #0x88]
L0128  str      x20, [x19, #0xc8]
L0129  cbz      x8, L0161
L0130  cbz      x20, L0161
L0131  adrp     x9, ext_00202
L0132  ldr      x9, [x9, #0xce0]
L0133  ldr      x1, [x8, #0xb0]
L0134  mov      x0, x20
L0135  ldr      x2, [x9]
L0136  bl       ext_00155
L0137  ldr      x8, [x19, #0x88]
L0138  cbz      x8, L0161
L0139  ldr      x8, [x8, #0xb0]
L0140  cbz      x8, L0161
L0141  ldp      w2, w9, [x8, #0x18]
L0142  add      w9, w9, #1
L0143  cmp      w2, #1
L0144  stp      wzr, w9, [x8, #0x18]
L0145  b.lt     L0155
L0146  ldr      x0, [x8, #0x10]
L0147  ldp      x19, x30, [sp, #0x40]
L0148  ldp      x21, x20, [sp, #0x30]
L0149  ldp      x23, x22, [sp, #0x20]
L0150  ldp      x25, x24, [sp, #0x10]
L0151  mov      w1, wzr
L0152  mov      x3, xzr
L0153  ldr      x26, [sp], #0x50
L0154  b        ext_00059
L0155  ldp      x19, x30, [sp, #0x40]
L0156  ldp      x21, x20, [sp, #0x30]
L0157  ldp      x23, x22, [sp, #0x20]
L0158  ldp      x25, x24, [sp, #0x10]
L0159  ldr      x26, [sp], #0x50
L0160  ret
L0161  bl       ext_00011

; 102101  WaveRefresh::CompensatoryDropItem()
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xac7]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00202
L0010  ldr      x0, [x0, #0xc90]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0xc98]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xac7]
L0017  ldr      x8, [x19, #0x88]
L0018  cbz      x8, L0150
L0019  ldr      w8, [x8, #0xc8]
L0020  adrp     x22, ext_00202
L0021  ldr      x22, [x22, #0xc98]
L0022  cmp      w8, #3
L0023  b.eq     L0032
L0024  ldr      w8, [x19, #0xd8]
L0025  cmp      w8, #2
L0026  b.eq     L0032
L0027  ldr      x8, [x19, #0x58]
L0028  cbz      x8, L0032
L0029  ldrb     w8, [x8, #0x28]
L0030  cmp      w8, #2
L0031  b.ne     L0048
L0032  ldr      x0, [x19, #0xe0]
L0033  cbz      x0, L0150
L0034  mov      w20, wzr
L0035  ldr      w8, [x0, #0x18]
L0036  cmp      w20, w8
L0037  b.ge     L0151
L0038  ldr      x2, [x22]
L0039  mov      w1, w20
L0040  bl       ext_00039
L0041  cbz      x0, L0150
L0042  ldr      x8, [x19, #0xd0]
L0043  add      w20, w20, #1
L0044  str      x8, [x0, #0x18]
L0045  ldr      x0, [x19, #0xe0]
L0046  cbnz     x0, L0035
L0047  b        L0150
L0048  mov      x0, x19
L0049  bl       WaveRefresh::CompensatoryDropGood
L0050  ldr      x0, [x19, #0xe0]
L0051  cbz      x0, L0150
L0052  mov      w20, wzr
L0053  ldr      w8, [x0, #0x18]
L0054  cmp      w20, w8
L0055  b.ge     L0151
L0056  ldr      x2, [x22]
L0057  mov      w1, w20
L0058  bl       ext_00039
L0059  ldr      x8, [x19, #0x48]
L0060  cbz      x8, L0150
L0061  mov      x21, x0
L0062  cbz      x0, L0150
L0063  ldp      w10, w11, [x19, #0xd0]
L0064  ldr      w9, [x21, #0x20]
L0065  ldr      w8, [x8, #0x7c]
L0066  add      w12, w11, w10
L0067  add      w9, w12, w9
L0068  sxtw     x12, w9
L0069  cmp      x12, x8
L0070  b.ge     L0087
L0071  ldr      x0, [x19, #0x88]
L0072  cbz      x0, L0150
L0073  ldr      x1, [x21, #0x10]
L0074  sub      w26, w8, w9
L0075  bl       LevelMonsterMgr::GetNeedCompensatoryEggByPlayerID
L0076  ldp      w23, w24, [x19, #0xd0]
L0077  ldr      w25, [x21, #0x20]
L0078  cmp      w0, #1
L0079  b.lt     L0096
L0080  mov      w8, w0
L0081  ldr      x0, [x19, #0x88]
L0082  subs     w27, w26, w8
L0083  b.ge     L0089
L0084  cbz      x0, L0150
L0085  mov      w27, wzr
L0086  b        L0091
L0087  stp      w10, w11, [x21, #0x18]
L0088  b        L0147
L0089  cbz      x0, L0150
L0090  mov      w26, w8
L0091  ldr      x1, [x21, #0x10]
L0092  neg      w2, w26
L0093  add      w23, w23, w26
L0094  bl       LevelMonsterMgr::AddCompensatoryEgg
L0095  mov      w26, w27
L0096  ldr      x0, [x19, #0x88]
L0097  cbz      x0, L0150
L0098  ldr      x1, [x21, #0x10]
L0099  bl       LevelMonsterMgr::GetNeedCompensatoryFeatherByPlayerID
L0100  cmp      w26, #1
L0101  b.lt     L0122
L0102  cmp      w0, #1
L0103  b.lt     L0122
L0104  subs     w27, w26, w0
L0105  b.ge     L0114
L0106  ldr      x0, [x19, #0x88]
L0107  cbz      x0, L0150
L0108  ldr      x1, [x21, #0x10]
L0109  add      w24, w26, w24
L0110  neg      w2, w24
L0111  bl       LevelMonsterMgr::AddCompensatoryFeather
L0112  mov      w26, wzr
L0113  b        L0122
L0114  ldr      x8, [x19, #0x88]
L0115  cbz      x8, L0150
L0116  ldr      x1, [x21, #0x10]
L0117  add      w24, w0, w24
L0118  neg      w2, w0
L0119  mov      x0, x8
L0120  bl       LevelMonsterMgr::AddCompensatoryFeather
L0121  mov      w26, w27
L0122  ldr      x0, [x19, #0x88]
L0123  cbz      x0, L0150
L0124  ldr      x1, [x21, #0x10]
L0125  bl       LevelMonsterMgr::GetNeedCompensatoryExtraFeatherByPlayerID
L0126  cmp      w26, #1
L0127  b.lt     L0145
L0128  cmp      w0, #1
L0129  b.lt     L0145
L0130  cmp      w26, w0
L0131  b.ge     L0138
L0132  ldr      x0, [x19, #0x88]
L0133  cbz      x0, L0150
L0134  ldr      x1, [x21, #0x10]
L0135  add      w25, w26, w25
L0136  neg      w2, w25
L0137  b        L0144
L0138  ldr      x8, [x19, #0x88]
L0139  cbz      x8, L0150
L0140  ldr      x1, [x21, #0x10]
L0141  add      w25, w0, w25
L0142  neg      w2, w0
L0143  mov      x0, x8
L0144  bl       LevelMonsterMgr::AddCompensatoryExtraFeather
L0145  stp      w23, w24, [x21, #0x18]
L0146  str      w25, [x21, #0x20]
L0147  ldr      x0, [x19, #0xe0]
L0148  add      w20, w20, #1
L0149  cbnz     x0, L0053
L0150  bl       ext_00011
L0151  ldp      x19, x30, [sp, #0x40]
L0152  ldp      x21, x20, [sp, #0x30]
L0153  ldp      x23, x22, [sp, #0x20]
L0154  ldp      x25, x24, [sp, #0x10]
L0155  ldp      x27, x26, [sp], #0x50
L0156  ret

; 102102  WaveRefresh::Start(time)
L0000  ldr      x8, [x0, #0x20]
L0001  mov      w9, #1
L0002  str      x1, [x0, #0x10]
L0003  strb     w9, [x0, #0x18]
L0004  str      x8, [x0, #0x30]
L0005  mov      w0, wzr
L0006  ret

; 102103  WaveRefresh::Finish(time)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xac8]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xcb0]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xac8]
L0016  ldr      x8, [x19, #0x48]
L0017  cbz      x8, L0067
L0018  ldrb     w8, [x8, #0x50]
L0019  cmp      w8, #4
L0020  b.eq     L0057
L0021  adrp     x22, ext_00001
L0022  ldr      x22, [x22, #0x698]
L0023  cmp      w8, #2
L0024  b.eq     L0043
L0025  cmp      w8, #1
L0026  b.ne     L0067
L0027  ldr      x0, [x22]
L0028  ldr      x21, [x19, #0x38]
L0029  ldr      w8, [x0, #0xe0]
L0030  cbnz     w8, L0032
L0031  bl       ext_00016
L0032  mov      w0, wzr
L0033  mov      x1, xzr
L0034  bl       FP::op_Implicit
L0035  mov      x1, x0
L0036  mov      x0, x21
L0037  mov      x2, xzr
L0038  bl       FP::op_Equality
L0039  tbz      w0, #0, L0074
L0040  ldr      x0, [x22]
L0041  ldr      w20, [x19, #0xbc]
L0042  b        L0045
L0043  ldr      x0, [x22]
L0044  ldr      w20, [x19, #0xb8]
L0045  ldr      w8, [x0, #0xe0]
L0046  cbnz     w8, L0048
L0047  bl       ext_00016
L0048  mov      w0, w20
L0049  mov      x1, xzr
L0050  bl       FP::op_Implicit
L0051  ldr      x1, [x19, #0xb0]
L0052  ldp      x19, x30, [sp, #0x20]
L0053  ldp      x21, x20, [sp, #0x10]
L0054  mov      x2, xzr
L0055  ldr      x22, [sp], #0x30
L0056  b        FP::op_GreaterThanOrEqual
L0057  ldr      x0, [x19, #0x50]
L0058  cbz      x0, L0080
L0059  ldr      x8, [x0]
L0060  ldr      x9, [x8, #0x2e8]
L0061  ldr      x1, [x8, #0x2f0]
L0062  blr      x9
L0063  cbz      x0, L0072
L0064  ldr      w8, [x0, #0x18]
L0065  cmp      w8, #1
L0066  b.lt     L0072
L0067  mov      w0, wzr
L0068  ldp      x19, x30, [sp, #0x20]
L0069  ldp      x21, x20, [sp, #0x10]
L0070  ldr      x22, [sp], #0x30
L0071  ret
L0072  mov      w0, #1
L0073  b        L0068
L0074  mov      x0, x19
L0075  mov      x1, x20
L0076  ldp      x19, x30, [sp, #0x20]
L0077  ldp      x21, x20, [sp, #0x10]
L0078  ldr      x22, [sp], #0x30
L0079  b        WaveRefresh::TimeOver
L0080  bl       ext_00011

; 102104  WaveRefresh::TimeOver(time)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xac9]
L0004  mov      x20, x1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xac9]
L0012  ldr      x8, [x19, #0x48]
L0013  cbz      x8, L0030
L0014  adrp     x8, ext_00001
L0015  ldr      x8, [x8, #0x698]
L0016  ldr      x21, [x19, #0x10]
L0017  ldr      x0, [x8]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0021
L0020  bl       ext_00016
L0021  mov      x0, x20
L0022  mov      x1, x21
L0023  mov      x2, xzr
L0024  bl       FP::op_Subtraction
L0025  ldr      x1, [x19, #0x38]
L0026  ldp      x19, x30, [sp, #0x10]
L0027  mov      x2, xzr
L0028  ldp      x21, x20, [sp], #0x20
L0029  b        FP::op_GreaterThanOrEqual
L0030  ldp      x19, x30, [sp, #0x10]
L0031  mov      w0, wzr
L0032  ldp      x21, x20, [sp], #0x20
L0033  ret

; 102105  WaveRefresh::OnUpdate()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xaca]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xcb0]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xaa0]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0xaca]
L0018  ldrb     w8, [x19, #0x18]
L0019  cbz      w8, L0207
L0020  ldr      x8, [x19, #0x58]
L0021  cbz      x8, L0207
L0022  adrp     x22, ext_00001
L0023  ldrb     w8, [x19, #0x40]
L0024  ldr      x22, [x22, #0x698]
L0025  cbnz     w8, L0043
L0026  ldr      x0, [x22]
L0027  ldr      w20, [x19, #0xbc]
L0028  ldr      w8, [x0, #0xe0]
L0029  cbnz     w8, L0031
L0030  bl       ext_00016
L0031  mov      w0, w20
L0032  mov      x1, xzr
L0033  bl       FP::op_Implicit
L0034  ldr      x1, [x19, #0xb0]
L0035  mov      x2, xzr
L0036  bl       FP::op_GreaterThanOrEqual
L0037  tbz      w0, #0, L0043
L0038  mov      x0, x19
L0039  ldp      x19, x30, [sp, #0x20]
L0040  ldp      x21, x20, [sp, #0x10]
L0041  ldr      x22, [sp], #0x30
L0042  b        WaveRefresh::Stop
L0043  ldr      x8, [x19, #0x50]
L0044  cbz      x8, L0219
L0045  ldr      x8, [x8, #0x10]
L0046  cbz      x8, L0219
L0047  ldr      x0, [x22]
L0048  ldr      x20, [x19, #0x30]
L0049  ldr      x21, [x8, #0x10]
L0050  ldr      w9, [x0, #0xe0]
L0051  cbnz     w9, L0053
L0052  bl       ext_00016
L0053  mov      x0, x20
L0054  mov      x1, x21
L0055  mov      x2, xzr
L0056  bl       FP::op_Addition
L0057  ldrb     w8, [x19, #0x40]
L0058  str      x0, [x19, #0x30]
L0059  cbz      w8, L0105
L0060  ldr      x0, [x22]
L0061  ldr      w20, [x19, #0xbc]
L0062  ldr      w8, [x0, #0xe0]
L0063  cbnz     w8, L0065
L0064  bl       ext_00016
L0065  mov      w0, w20
L0066  mov      x1, xzr
L0067  bl       FP::op_Implicit
L0068  ldr      x1, [x19, #0xb0]
L0069  mov      x2, xzr
L0070  bl       FP::op_GreaterThanOrEqual
L0071  tbz      w0, #0, L0105
L0072  ldr      x8, [x19, #0xa8]
L0073  cbz      x8, L0219
L0074  ldr      x0, [x22]
L0075  ldr      w20, [x8, #0x18]
L0076  ldr      w9, [x0, #0xe0]
L0077  cbnz     w9, L0079
L0078  bl       ext_00016
L0079  mov      w0, w20
L0080  mov      x1, xzr
L0081  bl       FP::op_Implicit
L0082  ldr      x1, [x19, #0xb0]
L0083  mov      x2, xzr
L0084  bl       FP::op_LessThan
L0085  tbz      w0, #0, L0105
L0086  ldr      x8, [x19, #0x28]
L0087  ldr      x20, [x19, #0x98]
L0088  str      x8, [x19, #0x20]
L0089  ldr      x0, [x22]
L0090  ldr      w8, [x0, #0xe0]
L0091  cbnz     w8, L0094
L0092  bl       ext_00016
L0093  ldr      x0, [x22]
L0094  ldr      x8, [x0, #0xb8]
L0095  mov      x0, x20
L0096  mov      x2, xzr
L0097  ldr      x1, [x8, #0x30]
L0098  bl       FP::op_GreaterThan
L0099  tst      w0, #1
L0100  mov      w8, #0x90
L0101  mov      w9, #0x98
L0102  csel     x8, x9, x8, ne
L0103  ldr      x8, [x19, x8]
L0104  str      x8, [x19, #0x90]
L0105  ldr      x0, [x22]
L0106  ldr      x20, [x19, #0x30]
L0107  ldr      x21, [x19, #0x20]
L0108  ldr      w8, [x0, #0xe0]
L0109  cbnz     w8, L0111
L0110  bl       ext_00016
L0111  mov      x0, x20
L0112  mov      x1, x21
L0113  mov      x2, xzr
L0114  bl       FP::op_GreaterThanOrEqual
L0115  tbz      w0, #0, L0207
L0116  ldr      x0, [x22]
L0117  ldr      w8, [x0, #0xe0]
L0118  cbnz     w8, L0120
L0119  bl       ext_00016
L0120  ldr      w0, [x19, #0xbc]
L0121  mov      x1, xzr
L0122  bl       FP::op_Implicit
L0123  ldr      x1, [x19, #0xb0]
L0124  mov      x2, xzr
L0125  bl       FP::op_GreaterThanOrEqual
L0126  tbz      w0, #0, L0157
L0127  ldr      x8, [x19, #0x88]
L0128  cbz      x8, L0219
L0129  ldr      x9, [x8, #0x18]
L0130  cbz      x9, L0219
L0131  ldr      w9, [x9, #0x18]
L0132  ldr      w8, [x8, #0x74]
L0133  cmp      w9, w8
L0134  b.ge     L0207
L0135  ldr      x8, [x19, #0xa8]
L0136  cbz      x8, L0219
L0137  ldr      x0, [x22]
L0138  ldr      w20, [x8, #0x18]
L0139  ldr      w9, [x0, #0xe0]
L0140  cbnz     w9, L0142
L0141  bl       ext_00016
L0142  mov      w0, w20
L0143  mov      x1, xzr
L0144  bl       FP::op_Implicit
L0145  ldr      x1, [x19, #0xb0]
L0146  mov      x2, xzr
L0147  bl       FP::op_LessThan
L0148  tbz      w0, #0, L0211
L0149  ldr      x8, [x19, #0xa8]
L0150  cbz      x8, L0219
L0151  ldr      x0, [x22]
L0152  ldr      x20, [x19, #0xb0]
L0153  ldr      w21, [x8, #0x18]
L0154  ldr      w9, [x0, #0xe0]
L0155  cbnz     w9, L0163
L0156  b        L0162
L0157  ldr      x0, [x22]
L0158  ldr      x20, [x19, #0xb0]
L0159  ldr      w21, [x19, #0xbc]
L0160  ldr      w8, [x0, #0xe0]
L0161  cbnz     w8, L0163
L0162  bl       ext_00016
L0163  mov      w0, w21
L0164  mov      x1, xzr
L0165  bl       FP::op_Implicit
L0166  mov      x1, x0
L0167  mov      x0, x20
L0168  mov      x2, xzr
L0169  bl       FP::op_Subtraction
L0170  mov      x20, x0
L0171  adrp     x8, ext_00001
L0172  ldr      x8, [x8, #0xaa0]
L0173  ldr      x21, [x19, #0x90]
L0174  ldr      x0, [x8]
L0175  ldr      w8, [x0, #0xe0]
L0176  cbnz     w8, L0178
L0177  bl       ext_00016
L0178  mov      x0, x21
L0179  mov      x1, x20
L0180  mov      x2, xzr
L0181  bl       TSMath::Min
L0182  mov      x20, x0
L0183  mov      w21, wzr
L0184  ldr      x0, [x22]
L0185  ldr      w8, [x0, #0xe0]
L0186  cbnz     w8, L0188
L0187  bl       ext_00016
L0188  mov      w0, w21
L0189  mov      x1, xzr
L0190  bl       FP::op_Implicit
L0191  mov      x1, x20
L0192  mov      x2, xzr
L0193  bl       FP::op_LessThan
L0194  tbz      w0, #0, L0199
L0195  mov      x0, x19
L0196  bl       WaveRefresh::SpawnMonster
L0197  add      w21, w21, #1
L0198  b        L0184
L0199  ldr      x0, [x22]
L0200  ldr      w8, [x0, #0xe0]
L0201  cbnz     w8, L0203
L0202  bl       ext_00016
L0203  mov      w0, wzr
L0204  mov      x1, xzr
L0205  bl       FP::op_Implicit
L0206  str      x0, [x19, #0x30]
L0207  ldp      x19, x30, [sp, #0x20]
L0208  ldp      x21, x20, [sp, #0x10]
L0209  ldr      x22, [sp], #0x30
L0210  ret
L0211  ldr      x0, [x22]
L0212  ldr      w8, [x0, #0xe0]
L0213  cbnz     w8, L0216
L0214  bl       ext_00016
L0215  ldr      x0, [x22]
L0216  ldr      x8, [x0, #0xb8]
L0217  ldr      x20, [x8, #0x30]
L0218  b        L0171
L0219  bl       ext_00011

; 102106  WaveRefresh::SpawnMonster()
L0000  sub      sp, sp, #0xc0
L0001  stp      x21, x20, [sp, #0xa0]
L0002  stp      x19, x30, [sp, #0xb0]
L0003  adrp     x20, ext_00000
L0004  adrp     x21, ext_00001
L0005  ldrb     w8, [x20, #0xacb]
L0006  ldr      x21, [x21, #0x688]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_00202
L0010  ldr      x0, [x0, #0xcf8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xe88]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xf00]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x688]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x20, #0xacb]
L0023  ldr      x0, [x21]
L0024  stp      xzr, xzr, [sp, #0x88]
L0025  str      xzr, [sp, #0x80]
L0026  ldr      w8, [x0, #0xe0]
L0027  cbnz     w8, L0030
L0028  bl       ext_00016
L0029  ldr      x0, [x21]
L0030  ldr      x8, [x0, #0xb8]
L0031  ldr      x9, [x8, #0x48]
L0032  ldur     q0, [x8, #0x38]
L0033  str      x9, [sp, #0x90]
L0034  str      q0, [sp, #0x80]
L0035  ldr      x0, [x19, #0x78]
L0036  cbz      x0, L0160
L0037  adrp     x20, ext_00001
L0038  ldr      x20, [x20, #0xe88]
L0039  add      x1, sp, #0x80
L0040  mov      w2, wzr
L0041  bl       LevelBronHelp::GetBronVector
L0042  ldr      x0, [x20]
L0043  bl       ext_00030
L0044  cbz      x0, L0160
L0045  adrp     x8, ext_00202
L0046  ldr      x8, [x8, #0xcf8]
L0047  ldr      x1, [x8]
L0048  bl       ext_00058
L0049  ldr      x8, [x19, #0x58]
L0050  cbz      x8, L0160
L0051  mov      x20, x0
L0052  cbz      x0, L0160
L0053  ldr      w8, [x8, #0x10]
L0054  mov      x0, x19
L0055  str      w8, [x20, #0x14]
L0056  bl       WaveRefresh::CheckWhetherDropItem
L0057  tbz      w0, #0, L0066
L0058  ldr      x8, [x19, #0x68]
L0059  cbz      x8, L0160
L0060  ldr      x9, [x8, #0x10]
L0061  str      x9, [x20, #0x20]
L0062  ldr      w9, [x8, #0x18]
L0063  str      w9, [x20, #0x28]
L0064  ldr      x8, [x8, #0x20]
L0065  str      x8, [x20, #0x30]
L0066  ldr      x8, [x19, #0x48]
L0067  cbz      x8, L0160
L0068  ldr      x8, [x8, #0xa0]
L0069  str      x8, [x20, #0x68]
L0070  ldr      x8, [x19, #0x48]
L0071  cbz      x8, L0160
L0072  ldr      x8, [x8, #0x90]
L0073  str      x8, [x20, #0x60]
L0074  ldr      x8, [x19, #0x48]
L0075  cbz      x8, L0160
L0076  ldr      x8, [x8, #0x98]
L0077  mov      x0, x19
L0078  mov      x1, x20
L0079  str      x8, [x20, #0x70]
L0080  bl       WaveRefresh::SetMonsterDropData
L0081  mov      w1, #2
L0082  mov      x0, x20
L0083  mov      x2, xzr
L0084  bl       ActorEntityCreateData::CreateMonsterCreateData
L0085  ldr      x9, [sp, #0x90]
L0086  ldr      q0, [sp, #0x80]
L0087  ldr      x8, [x21]
L0088  mov      x20, x0
L0089  str      x9, [sp, #0x70]
L0090  str      q0, [sp, #0x60]
L0091  ldr      w9, [x8, #0xe0]
L0092  cbnz     w9, L0096
L0093  mov      x0, x8
L0094  bl       ext_00016
L0095  ldr      x8, [x21]
L0096  ldr      x8, [x8, #0xb8]
L0097  ldr      x9, [x8, #0x60]
L0098  ldr      q0, [x8, #0x50]
L0099  str      x9, [sp, #0x50]
L0100  str      q0, [sp, #0x40]
L0101  cbz      x20, L0160
L0102  ldr      q0, [sp, #0x60]
L0103  ldr      x8, [sp, #0x70]
L0104  ldr      q1, [sp, #0x40]
L0105  ldr      x9, [sp, #0x50]
L0106  add      x1, sp, #0x20
L0107  mov      x2, sp
L0108  mov      x0, x20
L0109  mov      x3, xzr
L0110  str      q0, [sp, #0x20]
L0111  str      x8, [sp, #0x30]
L0112  str      q1, [sp]
L0113  str      x9, [sp, #0x10]
L0114  bl       ActorEntityCreateData::SetBornPos
L0115  ldr      x8, [x19, #0x50]
L0116  cbz      x8, L0160
L0117  ldr      x8, [x8, #0x10]
L0118  cbz      x8, L0160
L0119  ldr      x0, [x8, #0x40]
L0120  cbz      x0, L0160
L0121  mov      x1, x20
L0122  mov      x2, xzr
L0123  bl       ActorEntityMgr::CreateActorEntity
L0124  mov      x1, xzr
L0125  mov      x2, xzr
L0126  mov      x20, x0
L0127  bl       ActorEntity::op_Inequality
L0128  tbz      w0, #0, L0156
L0129  ldr      w8, [x19, #0xbc]
L0130  ldr      x0, [x19, #0xa8]
L0131  add      w8, w8, #1
L0132  str      w8, [x19, #0xbc]
L0133  cbz      x0, L0160
L0134  adrp     x9, ext_00001
L0135  ldr      x9, [x9, #0xf00]
L0136  ldr      w10, [x0, #0x1c]
L0137  ldr      x8, [x0, #0x10]
L0138  ldr      x9, [x9]
L0139  add      w10, w10, #1
L0140  str      w10, [x0, #0x1c]
L0141  cbz      x8, L0160
L0142  ldrsw    x10, [x0, #0x18]
L0143  ldr      w11, [x8, #0x18]
L0144  cmp      w10, w11
L0145  b.hs     L0151
L0146  add      w9, w10, #1
L0147  add      x8, x8, x10, lsl #3
L0148  str      w9, [x0, #0x18]
L0149  str      x20, [x8, #0x20]
L0150  b        L0156
L0151  ldr      x8, [x9, #0x20]
L0152  mov      x1, x20
L0153  ldr      x8, [x8, #0xc0]
L0154  ldr      x2, [x8, #0x70]
L0155  bl       ext_00075
L0156  ldp      x19, x30, [sp, #0xb0]
L0157  ldp      x21, x20, [sp, #0xa0]
L0158  add      sp, sp, #0xc0
L0159  ret
L0160  bl       ext_00011

; 102107  WaveRefresh::CheckWhetherDropItem()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xacc]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0xd00]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0xca0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0xca8]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x20, #0xacc]
L0022  ldr      w20, [x19, #0xc0]
L0023  ldr      x8, [x19, #0xc8]
L0024  cbz      w20, L0028
L0025  add      x23, x19, #0xc8
L0026  cbnz     x8, L0033
L0027  b        L0035
L0028  cbz      x8, L0098
L0029  ldr      w9, [x8, #0x18]
L0030  cmp      w9, #1
L0031  b.lt     L0098
L0032  add      x23, x19, #0xc8
L0033  ldrsw    x8, [x8, #0x18]
L0034  add      x20, x8, x20
L0035  adrp     x24, ext_00001
L0036  ldr      x24, [x24, #0x698]
L0037  ldr      x21, [x19, #0xb0]
L0038  ldr      w22, [x19, #0xbc]
L0039  ldr      x0, [x24]
L0040  ldr      w8, [x0, #0xe0]
L0041  cbnz     w8, L0043
L0042  bl       ext_00016
L0043  mov      w0, w22
L0044  mov      x1, xzr
L0045  bl       FP::op_Implicit
L0046  mov      x1, x0
L0047  mov      x0, x21
L0048  mov      x2, xzr
L0049  bl       FP::op_Subtraction
L0050  mov      x21, x0
L0051  mov      w0, wzr
L0052  mov      x1, xzr
L0053  bl       FP::op_Implicit
L0054  mov      x1, x0
L0055  mov      x0, x21
L0056  mov      x2, xzr
L0057  bl       FP::op_LessThanOrEqual
L0058  mov      w8, w0
L0059  mov      w0, wzr
L0060  tbnz     w8, #0, L0113
L0061  ldr      x0, [x24]
L0062  ldr      w8, [x0, #0xe0]
L0063  cbnz     w8, L0065
L0064  bl       ext_00016
L0065  adrp     x25, ext_00202
L0066  adrp     x22, ext_00202
L0067  ldr      x25, [x25, #0xca8]
L0068  ldr      x22, [x22, #0xd00]
L0069  mov      x0, x20
L0070  mov      x1, xzr
L0071  bl       FP::op_Implicit
L0072  mov      x1, x0
L0073  mov      x0, x21
L0074  mov      x2, xzr
L0075  bl       FP::op_LessThanOrEqual
L0076  tbnz     w0, #0, L0091
L0077  ldr      x0, [x24]
L0078  ldr      w8, [x0, #0xe0]
L0079  cbnz     w8, L0081
L0080  bl       ext_00016
L0081  mov      x0, x20
L0082  mov      x1, xzr
L0083  bl       FP::op_Implicit
L0084  mov      x1, x21
L0085  mov      x2, xzr
L0086  bl       FP::op_Division
L0087  mov      x1, x0
L0088  mov      x0, x19
L0089  bl       WaveRefresh::CheckRatio
L0090  tbz      w0, #0, L0098
L0091  ldr      w8, [x19, #0xc0]
L0092  cbz      w8, L0100
L0093  ldr      x9, [x19, #0x60]
L0094  sub      w8, w8, #1
L0095  str      w8, [x19, #0xc0]
L0096  str      x9, [x19, #0x68]
L0097  b        L0112
L0098  mov      w0, wzr
L0099  b        L0113
L0100  ldr      x0, [x23]
L0101  cbz      x0, L0118
L0102  ldr      x2, [x25]
L0103  mov      w1, wzr
L0104  bl       ext_00039
L0105  ldr      x8, [x19, #0xc8]
L0106  str      x0, [x19, #0x68]
L0107  cbz      x8, L0118
L0108  ldr      x2, [x22]
L0109  mov      x0, x8
L0110  mov      w1, wzr
L0111  bl       ext_00086
L0112  mov      w0, #1
L0113  ldp      x19, x30, [sp, #0x30]
L0114  ldp      x21, x20, [sp, #0x20]
L0115  ldp      x23, x22, [sp, #0x10]
L0116  ldp      x25, x24, [sp], #0x40
L0117  ret
L0118  bl       ext_00011

; 102108  WaveRefresh::SetMonsterDropData(param)
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x21, ext_00000
L0007  adrp     x25, ext_00001
L0008  ldrb     w8, [x21, #0xacd]
L0009  ldr      x25, [x25, #0x698]
L0010  mov      x19, x1
L0011  mov      x20, x0
L0012  tbnz     w8, #0, L0024
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0xc90]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00202
L0020  ldr      x0, [x0, #0xc98]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x21, #0xacd]
L0024  ldr      x0, [x25]
L0025  ldr      x21, [x20, #0xb0]
L0026  ldr      w22, [x20, #0xbc]
L0027  ldr      w8, [x0, #0xe0]
L0028  cbnz     w8, L0030
L0029  bl       ext_00016
L0030  mov      w0, w22
L0031  mov      x1, xzr
L0032  bl       FP::op_Implicit
L0033  mov      x1, x0
L0034  mov      x0, x21
L0035  mov      x2, xzr
L0036  bl       FP::op_Subtraction
L0037  mov      x21, x0
L0038  mov      w0, wzr
L0039  mov      x1, xzr
L0040  bl       FP::op_Implicit
L0041  mov      x1, x0
L0042  mov      x0, x21
L0043  mov      x2, xzr
L0044  bl       FP::op_LessThanOrEqual
L0045  tbnz     w0, #0, L0107
L0046  ldr      x0, [x20, #0xe0]
L0047  cbz      x0, L0106
L0048  adrp     x26, ext_00202
L0049  ldr      x26, [x26, #0xc98]
L0050  mov      w22, wzr
L0051  ldr      w8, [x0, #0x18]
L0052  cmp      w22, w8
L0053  b.ge     L0107
L0054  ldr      x2, [x26]
L0055  mov      w1, w22
L0056  bl       ext_00039
L0057  cbz      x0, L0106
L0058  mov      x23, x0
L0059  ldr      x0, [x25]
L0060  ldp      w24, w27, [x23, #0x18]
L0061  ldr      w28, [x23, #0x20]
L0062  ldr      w8, [x0, #0xe0]
L0063  cbnz     w8, L0065
L0064  bl       ext_00016
L0065  add      w8, w27, w24
L0066  add      w0, w8, w28
L0067  mov      x1, xzr
L0068  bl       FP::op_Implicit
L0069  mov      x24, x0
L0070  mov      w0, wzr
L0071  mov      x1, xzr
L0072  bl       FP::op_Implicit
L0073  mov      x1, x0
L0074  mov      x0, x24
L0075  mov      x2, xzr
L0076  bl       FP::op_GreaterThan
L0077  tbz      w0, #0, L0103
L0078  ldr      x0, [x25]
L0079  ldr      w8, [x0, #0xe0]
L0080  cbnz     w8, L0082
L0081  bl       ext_00016
L0082  mov      x0, x21
L0083  mov      x1, x24
L0084  mov      x2, xzr
L0085  bl       FP::op_LessThanOrEqual
L0086  tbnz     w0, #0, L0099
L0087  ldr      x0, [x25]
L0088  ldr      w8, [x0, #0xe0]
L0089  cbnz     w8, L0091
L0090  bl       ext_00016
L0091  mov      x0, x24
L0092  mov      x1, x21
L0093  mov      x2, xzr
L0094  bl       FP::op_Division
L0095  mov      x1, x0
L0096  mov      x0, x20
L0097  bl       WaveRefresh::CheckRatio
L0098  tbz      w0, #0, L0103
L0099  mov      x0, x20
L0100  mov      x1, x23
L0101  mov      x2, x19
L0102  bl       WaveRefresh::GetDropID
L0103  ldr      x0, [x20, #0xe0]
L0104  add      w22, w22, #1
L0105  cbnz     x0, L0051
L0106  bl       ext_00011
L0107  ldp      x19, x30, [sp, #0x50]
L0108  ldp      x21, x20, [sp, #0x40]
L0109  ldp      x23, x22, [sp, #0x30]
L0110  ldp      x25, x24, [sp, #0x20]
L0111  ldp      x27, x26, [sp, #0x10]
L0112  ldr      x28, [sp], #0x60
L0113  ret

; 102109  WaveRefresh::GetDropID(player, param)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xace]
L0005  mov      x20, x2
L0006  mov      x19, x1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x22, #0xace]
L0014  cbz      x19, L0122
L0015  ldr      w8, [x19, #0x18]
L0016  cmp      w8, #1
L0017  b.lt     L0034
L0018  ldr      x8, [x21, #0x88]
L0019  cbz      x8, L0122
L0020  cbz      x20, L0122
L0021  ldr      x1, [x19, #0x10]
L0022  ldr      w2, [x8, #0x7c]
L0023  mov      w3, #1
L0024  mov      x0, x20
L0025  mov      x4, xzr
L0026  bl       MonsterCreateParam::AddDropData
L0027  ldr      w8, [x19, #0x18]
L0028  sub      w8, w8, #1
L0029  str      w8, [x19, #0x18]
L0030  ldp      x19, x30, [sp, #0x20]
L0031  ldp      x21, x20, [sp, #0x10]
L0032  ldp      x23, x22, [sp], #0x30
L0033  ret
L0034  ldp      w3, w8, [x19, #0x1c]
L0035  add      w8, w8, w3
L0036  cmp      w8, #1
L0037  b.le     L0084
L0038  adrp     x8, ext_00001
L0039  ldr      x8, [x8, #0x698]
L0040  ldr      x22, [x21, #0xb0]
L0041  ldr      w23, [x21, #0xbc]
L0042  ldr      x0, [x8]
L0043  ldr      w8, [x0, #0xe0]
L0044  cbnz     w8, L0046
L0045  bl       ext_00016
L0046  mov      w0, w23
L0047  mov      x1, xzr
L0048  bl       FP::op_Implicit
L0049  mov      x1, x0
L0050  mov      x0, x22
L0051  mov      x2, xzr
L0052  bl       FP::op_Subtraction
L0053  mov      x22, x0
L0054  mov      w0, #1
L0055  mov      x1, xzr
L0056  bl       FP::op_Implicit
L0057  mov      x1, x0
L0058  mov      x0, x22
L0059  mov      x2, xzr
L0060  bl       FP::op_Equality
L0061  ldr      w3, [x19, #0x1c]
L0062  tbz      w0, #0, L0084
L0063  cbz      w3, L0109
L0064  ldr      x8, [x21, #0x88]
L0065  cbz      x8, L0122
L0066  cbz      x20, L0122
L0067  ldr      x1, [x19, #0x10]
L0068  ldr      w2, [x8, #0x80]
L0069  ldr      w22, [x19, #0x20]
L0070  mov      x0, x20
L0071  mov      x4, xzr
L0072  bl       MonsterCreateParam::AddDropData
L0073  cbz      w22, L0120
L0074  ldr      x8, [x21, #0x88]
L0075  cbz      x8, L0122
L0076  ldr      x1, [x19, #0x10]
L0077  ldr      w2, [x8, #0x84]
L0078  ldr      w3, [x19, #0x20]
L0079  mov      x0, x20
L0080  mov      x4, xzr
L0081  bl       MonsterCreateParam::AddDropData
L0082  str      wzr, [x19, #0x1c]
L0083  b        L0118
L0084  subs     w8, w3, #1
L0085  b.lt     L0093
L0086  str      w8, [x19, #0x1c]
L0087  ldr      x8, [x21, #0x88]
L0088  cbz      x8, L0122
L0089  cbz      x20, L0122
L0090  ldr      x1, [x19, #0x10]
L0091  ldr      w2, [x8, #0x80]
L0092  b        L0102
L0093  ldr      w8, [x19, #0x20]
L0094  subs     w8, w8, #1
L0095  b.lt     L0030
L0096  str      w8, [x19, #0x20]
L0097  ldr      x8, [x21, #0x88]
L0098  cbz      x8, L0122
L0099  cbz      x20, L0122
L0100  ldr      x1, [x19, #0x10]
L0101  ldr      w2, [x8, #0x84]
L0102  mov      x0, x20
L0103  ldp      x19, x30, [sp, #0x20]
L0104  ldp      x21, x20, [sp, #0x10]
L0105  mov      w3, #1
L0106  mov      x4, xzr
L0107  ldp      x23, x22, [sp], #0x30
L0108  b        MonsterCreateParam::AddDropData
L0109  ldr      x8, [x21, #0x88]
L0110  cbz      x8, L0122
L0111  cbz      x20, L0122
L0112  ldr      x1, [x19, #0x10]
L0113  ldr      w3, [x19, #0x20]
L0114  ldr      w2, [x8, #0x84]
L0115  mov      x0, x20
L0116  mov      x4, xzr
L0117  bl       MonsterCreateParam::AddDropData
L0118  str      wzr, [x19, #0x20]
L0119  b        L0030
L0120  str      wzr, [x19, #0x1c]
L0121  b        L0030
L0122  bl       ext_00011

; 102110  WaveRefresh::CheckRatio(val)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xacf]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xacf]
L0012  ldr      x8, [x20, #0x50]
L0013  cbz      x8, L0036
L0014  ldr      x8, [x8, #0x10]
L0015  cbz      x8, L0036
L0016  adrp     x21, ext_00001
L0017  ldr      x21, [x21, #0x698]
L0018  ldr      x20, [x8, #0x30]
L0019  ldr      x0, [x21]
L0020  ldr      w9, [x0, #0xe0]
L0021  cbnz     w9, L0024
L0022  bl       ext_00016
L0023  ldr      x0, [x21]
L0024  cbz      x20, L0036
L0025  ldr      x8, [x0, #0xb8]
L0026  mov      x0, x20
L0027  mov      x3, xzr
L0028  ldr      x2, [x8, #0x18]
L0029  ldr      x1, [x8, #0x30]
L0030  bl       TSRandom::Next
L0031  mov      x1, x19
L0032  ldp      x19, x30, [sp, #0x10]
L0033  mov      x2, xzr
L0034  ldp      x21, x20, [sp], #0x20
L0035  b        FP::op_LessThan
L0036  bl       ext_00011

; 102111  WaveRefresh::AddRemainingDropItem()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xad0]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0025
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0xc38]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0xca0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0xc90]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0xca8]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00202
L0021  ldr      x0, [x0, #0xc98]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x20, #0xad0]
L0025  ldr      x0, [x19, #0xe0]
L0026  cbz      x0, L0137
L0027  adrp     x24, ext_00202
L0028  adrp     x22, ext_00202
L0029  adrp     x23, ext_00202
L0030  ldr      x24, [x24, #0xc98]
L0031  ldr      x22, [x22, #0xc38]
L0032  ldr      x23, [x23, #0xca8]
L0033  mov      w20, wzr
L0034  ldr      w8, [x0, #0x18]
L0035  cmp      w20, w8
L0036  b.ge     L0060
L0037  ldr      x2, [x24]
L0038  mov      w1, w20
L0039  bl       ext_00039
L0040  cbz      x0, L0137
L0041  ldr      w2, [x0, #0x1c]
L0042  mov      x21, x0
L0043  cmp      w2, #1
L0044  b.lt     L0049
L0045  ldr      x0, [x19, #0x88]
L0046  cbz      x0, L0137
L0047  ldr      x1, [x21, #0x10]
L0048  bl       LevelMonsterMgr::AddCompensatoryFeather
L0049  ldr      w2, [x21, #0x20]
L0050  cmp      w2, #1
L0051  b.lt     L0056
L0052  ldr      x0, [x19, #0x88]
L0053  cbz      x0, L0137
L0054  ldr      x1, [x21, #0x10]
L0055  bl       LevelMonsterMgr::AddCompensatoryExtraFeather
L0056  ldr      x0, [x19, #0xe0]
L0057  add      w20, w20, #1
L0058  cbnz     x0, L0034
L0059  b        L0137
L0060  ldr      w8, [x19, #0xc0]
L0061  cbz      w8, L0092
L0062  mov      w20, #1
L0063  ldr      x9, [x19, #0x88]
L0064  cbz      x9, L0137
L0065  ldr      x0, [x9, #0xb0]
L0066  cbz      x0, L0137
L0067  ldr      w11, [x0, #0x1c]
L0068  ldr      x1, [x19, #0x60]
L0069  ldr      x9, [x0, #0x10]
L0070  ldr      x10, [x22]
L0071  add      w11, w11, #1
L0072  str      w11, [x0, #0x1c]
L0073  cbz      x9, L0137
L0074  ldrsw    x11, [x0, #0x18]
L0075  ldr      w12, [x9, #0x18]
L0076  cmp      w11, w12
L0077  b.hs     L0083
L0078  add      w10, w11, #1
L0079  add      x9, x9, x11, lsl #3
L0080  str      w10, [x0, #0x18]
L0081  str      x1, [x9, #0x20]
L0082  b        L0088
L0083  ldr      x8, [x10, #0x20]
L0084  ldr      x8, [x8, #0xc0]
L0085  ldr      x2, [x8, #0x70]
L0086  bl       ext_00075
L0087  ldr      w8, [x19, #0xc0]
L0088  sxtw     x9, w20
L0089  cmp      x9, w8, uxtw
L0090  add      w20, w20, #1
L0091  b.lt     L0063
L0092  ldr      x0, [x19, #0xc8]
L0093  cbz      x0, L0132
L0094  ldr      w8, [x0, #0x18]
L0095  cmp      w8, #1
L0096  b.lt     L0132
L0097  mov      w20, wzr
L0098  ldr      x8, [x19, #0x88]
L0099  cbz      x8, L0137
L0100  ldr      x2, [x23]
L0101  ldr      x21, [x8, #0xb0]
L0102  mov      w1, w20
L0103  bl       ext_00039
L0104  cbz      x21, L0137
L0105  ldr      w10, [x21, #0x1c]
L0106  ldr      x8, [x21, #0x10]
L0107  ldr      x9, [x22]
L0108  add      w10, w10, #1
L0109  str      w10, [x21, #0x1c]
L0110  cbz      x8, L0137
L0111  ldrsw    x10, [x21, #0x18]
L0112  ldr      w11, [x8, #0x18]
L0113  mov      x1, x0
L0114  cmp      w10, w11
L0115  b.hs     L0121
L0116  add      w9, w10, #1
L0117  add      x8, x8, x10, lsl #3
L0118  str      w9, [x21, #0x18]
L0119  str      x1, [x8, #0x20]
L0120  b        L0126
L0121  ldr      x8, [x9, #0x20]
L0122  mov      x0, x21
L0123  ldr      x8, [x8, #0xc0]
L0124  ldr      x2, [x8, #0x70]
L0125  bl       ext_00075
L0126  ldr      x0, [x19, #0xc8]
L0127  cbz      x0, L0137
L0128  ldr      w8, [x0, #0x18]
L0129  add      w20, w20, #1
L0130  cmp      w20, w8
L0131  b.lt     L0098
L0132  ldp      x19, x30, [sp, #0x30]
L0133  ldp      x21, x20, [sp, #0x20]
L0134  ldp      x23, x22, [sp, #0x10]
L0135  ldr      x24, [sp], #0x40
L0136  ret
L0137  bl       ext_00011

; 102112  WaveRefresh::OnActorDie(actor)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xad1]
L0004  mov      x20, x1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xf30]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xee8]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0xad1]
L0015  ldr      x0, [x19, #0xa8]
L0016  cbz      x0, L0036
L0017  adrp     x8, ext_00001
L0018  ldr      x8, [x8, #0xf30]
L0019  mov      x1, x20
L0020  ldr      x2, [x8]
L0021  bl       ext_00072
L0022  tbz      w0, #0, L0033
L0023  ldr      x0, [x19, #0xa8]
L0024  cbz      x0, L0036
L0025  adrp     x8, ext_00001
L0026  ldr      x8, [x8, #0xee8]
L0027  mov      x1, x20
L0028  ldr      x2, [x8]
L0029  bl       ext_00115
L0030  ldr      w8, [x19, #0xb8]
L0031  add      w8, w8, #1
L0032  str      w8, [x19, #0xb8]
L0033  ldp      x19, x30, [sp, #0x10]
L0034  ldp      x21, x20, [sp], #0x20
L0035  ret
L0036  bl       ext_00011

; 102113  WaveRefresh::ResetPlayerDropData()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xad2]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0025
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0xcd0]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0xc80]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0xcd8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0xc90]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00202
L0021  ldr      x0, [x0, #0xc98]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x20, #0xad2]
L0025  ldr      x8, [x19, #0xe0]
L0026  cbz      x8, L0054
L0027  adrp     x22, ext_00202
L0028  adrp     x23, ext_00202
L0029  adrp     x24, ext_00202
L0030  ldr      x22, [x22, #0xc80]
L0031  ldr      x23, [x23, #0xc98]
L0032  ldr      x24, [x24, #0xcd0]
L0033  mov      w20, wzr
L0034  ldr      w2, [x8, #0x18]
L0035  cmp      w20, w2
L0036  b.ge     L0055
L0037  ldr      x0, [x22]
L0038  bl       ext_00030
L0039  ldr      x8, [x19, #0xe0]
L0040  cbz      x8, L0054
L0041  ldr      x2, [x23]
L0042  mov      x21, x0
L0043  mov      x0, x8
L0044  mov      w1, w20
L0045  bl       ext_00039
L0046  cbz      x21, L0054
L0047  ldr      x2, [x24]
L0048  mov      x1, x0
L0049  mov      x0, x21
L0050  bl       ext_00065
L0051  ldr      x8, [x19, #0xe0]
L0052  add      w20, w20, #1
L0053  cbnz     x8, L0034
L0054  bl       ext_00011
L0055  ldr      w9, [x8, #0x1c]
L0056  cmp      w2, #1
L0057  add      w9, w9, #1
L0058  stp      wzr, w9, [x8, #0x18]
L0059  b.lt     L0068
L0060  ldr      x0, [x8, #0x10]
L0061  ldp      x19, x30, [sp, #0x30]
L0062  ldp      x21, x20, [sp, #0x20]
L0063  ldp      x23, x22, [sp, #0x10]
L0064  mov      w1, wzr
L0065  mov      x3, xzr
L0066  ldr      x24, [sp], #0x40
L0067  b        ext_00059
L0068  ldp      x19, x30, [sp, #0x30]
L0069  ldp      x21, x20, [sp, #0x20]
L0070  ldp      x23, x22, [sp, #0x10]
L0071  ldr      x24, [sp], #0x40
L0072  ret

; 102114  WaveRefresh::Stop()
L0000  sub      sp, sp, #0xe0
L0001  str      x28, [sp, #0x80]
L0002  stp      x27, x26, [sp, #0x90]
L0003  stp      x25, x24, [sp, #0xa0]
L0004  stp      x23, x22, [sp, #0xb0]
L0005  stp      x21, x20, [sp, #0xc0]
L0006  stp      x19, x30, [sp, #0xd0]
L0007  adrp     x20, ext_00000
L0008  ldrb     w8, [x20, #0xad3]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0028
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0xb0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0xc90]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00202
L0021  ldr      x0, [x0, #0xc98]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0x688]
L0025  bl       ext_00002
L0026  mov      w8, #1
L0027  strb     w8, [x20, #0xad3]
L0028  stp      xzr, xzr, [sp, #0x68]
L0029  str      xzr, [sp, #0x60]
L0030  ldr      x8, [x19, #0x88]
L0031  strb     wzr, [x19, #0x18]
L0032  cbz      x8, L0176
L0033  adrp     x9, ext_00202
L0034  ldr      x9, [x9, #0xb0]
L0035  ldr      w20, [x8, #0x7c]
L0036  ldr      x0, [x9]
L0037  bl       ext_00030
L0038  cbz      x0, L0176
L0039  mov      w1, w20
L0040  mov      x2, xzr
L0041  bl       DropItemConfigMgr::GetDropItemCfg
L0042  cbz      x0, L0177
L0043  adrp     x25, ext_00001
L0044  ldr      x25, [x25, #0x688]
L0045  mov      x20, x0
L0046  adrp     x26, ext_00001
L0047  ldr      x21, [x19, #0x78]
L0048  ldr      x0, [x25]
L0049  ldr      w8, [x0, #0xe0]
L0050  ldr      x26, [x26, #0x698]
L0051  cbnz     w8, L0054
L0052  bl       ext_00016
L0053  ldr      x0, [x25]
L0054  ldr      x8, [x0, #0xb8]
L0055  ldr      x0, [x26]
L0056  ldr      x9, [x8, #0x48]
L0057  ldur     q0, [x8, #0x38]
L0058  str      x9, [sp, #0x50]
L0059  str      q0, [sp, #0x40]
L0060  ldr      w8, [x0, #0xe0]
L0061  ldr      w22, [x19, #0xd0]
L0062  cbnz     w8, L0064
L0063  bl       ext_00016
L0064  mov      w0, w22
L0065  mov      x1, xzr
L0066  bl       FP::op_Implicit
L0067  cbz      x21, L0176
L0068  ldr      x8, [x26]
L0069  ldr      q0, [sp, #0x40]
L0070  ldr      x9, [sp, #0x50]
L0071  mov      x2, x0
L0072  ldr      x8, [x8, #0xb8]
L0073  add      x1, sp, #0x20
L0074  mov      w3, #3
L0075  mov      x0, x21
L0076  ldr      x4, [x8, #0x18]
L0077  str      q0, [sp, #0x20]
L0078  str      x9, [sp, #0x30]
L0079  mov      x5, x4
L0080  bl       LevelBronHelp::Init
L0081  ldr      x0, [x19, #0xe0]
L0082  cbz      x0, L0176
L0083  adrp     x27, ext_00202
L0084  ldr      x27, [x27, #0xc98]
L0085  mov      w21, wzr
L0086  ldr      w8, [x0, #0x18]
L0087  cmp      w21, w8
L0088  b.ge     L0177
L0089  ldr      x8, [x19, #0x50]
L0090  cbz      x8, L0176
L0091  ldr      x8, [x8, #0x10]
L0092  cbz      x8, L0176
L0093  ldr      x2, [x27]
L0094  ldr      x22, [x8, #0x38]
L0095  mov      w1, w21
L0096  bl       ext_00039
L0097  cbz      x0, L0176
L0098  cbz      x22, L0176
L0099  ldr      x1, [x0, #0x10]
L0100  mov      x0, x22
L0101  bl       PlayerManager::GetPlayerByRoleID
L0102  cbz      x0, L0173
L0103  mov      x22, x0
L0104  ldr      x0, [x19, #0xe0]
L0105  cbz      x0, L0176
L0106  ldr      x2, [x27]
L0107  mov      w1, w21
L0108  bl       ext_00039
L0109  cbz      x0, L0176
L0110  ldr      w8, [x0, #0x18]
L0111  cmp      w8, #1
L0112  b.lt     L0173
L0113  ldr      x0, [x25]
L0114  ldr      w8, [x0, #0xe0]
L0115  cbnz     w8, L0118
L0116  bl       ext_00016
L0117  ldr      x0, [x25]
L0118  ldr      x8, [x0, #0xb8]
L0119  ldr      x9, [x8, #0x48]
L0120  ldur     q0, [x8, #0x38]
L0121  str      x9, [sp, #0x70]
L0122  str      q0, [sp, #0x60]
L0123  ldr      w8, [x19, #0xd0]
L0124  cmp      w8, #1
L0125  b.lt     L0173
L0126  mov      w28, wzr
L0127  ldr      x0, [x19, #0x78]
L0128  cbz      x0, L0176
L0129  add      x1, sp, #0x60
L0130  mov      w2, wzr
L0131  bl       LevelBronHelp::GetBronVector
L0132  ldr      x0, [x25]
L0133  ldr      x23, [x22, #0x48]
L0134  ldr      w8, [x0, #0xe0]
L0135  cbnz     w8, L0138
L0136  bl       ext_00016
L0137  ldr      x0, [x25]
L0138  ldr      x8, [x0, #0xb8]
L0139  ldr      x0, [x26]
L0140  ldr      x9, [x8, #0x48]
L0141  ldur     q0, [x8, #0x38]
L0142  str      x9, [sp, #0x50]
L0143  str      q0, [sp, #0x40]
L0144  ldr      w8, [x0, #0xe0]
L0145  cbnz     w8, L0148
L0146  bl       ext_00016
L0147  ldr      x0, [x26]
L0148  ldr      x8, [x19, #0xe0]
L0149  cbz      x8, L0176
L0150  ldr      x9, [x0, #0xb8]
L0151  ldr      x2, [x27]
L0152  mov      x0, x8
L0153  mov      w1, w21
L0154  ldr      x24, [x9, #0x30]
L0155  bl       ext_00039
L0156  cbz      x0, L0176
L0157  cbz      x23, L0176
L0158  ldr      q0, [sp, #0x40]
L0159  ldr      x8, [sp, #0x50]
L0160  ldr      x4, [x0, #0x10]
L0161  mov      x2, sp
L0162  mov      x0, x23
L0163  mov      x1, x20
L0164  mov      x3, x24
L0165  mov      x5, xzr
L0166  str      q0, [sp]
L0167  str      x8, [sp, #0x10]
L0168  bl       BattleDropItemMgr::InstanceDropClickItemEntity
L0169  ldr      w8, [x19, #0xd0]
L0170  add      w28, w28, #1
L0171  cmp      w28, w8
L0172  b.lt     L0127
L0173  ldr      x0, [x19, #0xe0]
L0174  add      w21, w21, #1
L0175  cbnz     x0, L0086
L0176  bl       ext_00011
L0177  ldp      x19, x30, [sp, #0xd0]
L0178  ldp      x21, x20, [sp, #0xc0]
L0179  ldp      x23, x22, [sp, #0xb0]
L0180  ldp      x25, x24, [sp, #0xa0]
L0181  ldp      x27, x26, [sp, #0x90]
L0182  ldr      x28, [sp, #0x80]
L0183  add      sp, sp, #0xe0
L0184  ret

; 102115  WaveRefresh::Destroy()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xad4]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0021
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x980]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xec8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0xc70]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0xad4]
L0021  mov      x0, x19
L0022  bl       WaveRefresh::Stop
L0023  ldr      x8, [x19, #0xa8]
L0024  cbz      x8, L0121
L0025  ldp      w2, w9, [x8, #0x18]
L0026  add      w9, w9, #1
L0027  cmp      w2, #1
L0028  stp      wzr, w9, [x8, #0x18]
L0029  b.lt     L0034
L0030  ldr      x0, [x8, #0x10]
L0031  mov      w1, wzr
L0032  mov      x3, xzr
L0033  bl       ext_00059
L0034  ldr      x0, [x19, #0x78]
L0035  cbz      x0, L0121
L0036  bl       LevelBronHelp::Destroy
L0037  ldr      x8, [x19, #0x50]
L0038  str      xzr, [x19, #0x78]
L0039  str      wzr, [x19, #0xbc]
L0040  cbz      x8, L0121
L0041  ldr      x8, [x8, #0x10]
L0042  cbz      x8, L0121
L0043  adrp     x9, ext_00001
L0044  ldr      x9, [x9, #0x980]
L0045  adrp     x21, ext_00202
L0046  ldr      x20, [x8, #0x40]
L0047  ldr      x0, [x9]
L0048  ldr      x21, [x21, #0xc70]
L0049  bl       ext_00004
L0050  ldr      x2, [x21]
L0051  mov      x1, x19
L0052  mov      x3, xzr
L0053  mov      x21, x0
L0054  bl       ext_00028
L0055  cbz      x20, L0121
L0056  adrp     x22, ext_00001
L0057  ldr      x22, [x22, #0x698]
L0058  mov      x0, x20
L0059  mov      x1, x21
L0060  mov      x2, xzr
L0061  bl       ActorEntityMgr::remove_OnActorDieAction
L0062  mov      x0, x19
L0063  str      wzr, [x19, #0xb8]
L0064  bl       WaveRefresh::ResetPlayerDropData
L0065  ldr      x0, [x22]
L0066  ldr      w8, [x0, #0xe0]
L0067  cbnz     w8, L0070
L0068  bl       ext_00016
L0069  ldr      x0, [x22]
L0070  ldr      x8, [x0, #0xb8]
L0071  mov      x1, xzr
L0072  ldr      x8, [x8, #0x30]
L0073  str      x8, [x19, #0x10]
L0074  ldr      x8, [x0, #0xb8]
L0075  mov      w0, wzr
L0076  ldr      x8, [x8, #0x30]
L0077  str      x8, [x19, #0x20]
L0078  bl       FP::op_Implicit
L0079  str      x0, [x19, #0x38]
L0080  mov      w0, wzr
L0081  mov      x1, xzr
L0082  strb     wzr, [x19, #0x40]
L0083  bl       FP::op_Implicit
L0084  str      x0, [x19, #0x30]
L0085  mov      w0, wzr
L0086  mov      x1, xzr
L0087  strb     wzr, [x19, #0x18]
L0088  bl       FP::op_Implicit
L0089  str      x0, [x19, #0xb0]
L0090  str      xzr, [x19, #0xd0]
L0091  str      xzr, [x19, #0x80]
L0092  str      wzr, [x19, #0xc0]
L0093  str      wzr, [x19, #0xd8]
L0094  stp      xzr, xzr, [x19, #0x60]
L0095  ldr      x8, [x22]
L0096  mov      w0, #0x14
L0097  mov      x1, xzr
L0098  ldr      x8, [x8, #0xb8]
L0099  ldr      x8, [x8, #0x30]
L0100  str      xzr, [x19, #0x70]
L0101  str      xzr, [x19, #0x88]
L0102  stp      xzr, xzr, [x19, #0x48]
L0103  str      x8, [x19, #0x28]
L0104  str      xzr, [x19, #0x58]
L0105  bl       FP::op_Implicit
L0106  str      x0, [x19, #0x90]
L0107  ldr      x8, [x22]
L0108  ldr      x9, [x8, #0xb8]
L0109  ldr      x9, [x9, #0x30]
L0110  str      x9, [x19, #0x98]
L0111  ldr      x8, [x8, #0xb8]
L0112  mov      w9, #0x64
L0113  ldr      x8, [x8, #0x30]
L0114  str      w9, [x19, #0xa0]
L0115  str      xzr, [x19, #0xc8]
L0116  str      x8, [x19, #0x90]
L0117  ldp      x19, x30, [sp, #0x20]
L0118  ldp      x21, x20, [sp, #0x10]
L0119  ldr      x22, [sp], #0x30
L0120  ret
L0121  bl       ext_00011

; 102116  WaveRefresh::.ctor()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  adrp     x20, ext_00001
L0006  ldrb     w8, [x21, #0xad5]
L0007  ldr      x20, [x20, #0x698]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0027
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0xd10]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xea0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xea8]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00202
L0023  ldr      x0, [x0, #0xd18]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x21, #0xad5]
L0027  ldr      x0, [x20]
L0028  adrp     x24, ext_00001
L0029  adrp     x23, ext_00001
L0030  adrp     x22, ext_00202
L0031  adrp     x21, ext_00202
L0032  ldr      w8, [x0, #0xe0]
L0033  ldr      x24, [x24, #0xea8]
L0034  ldr      x23, [x23, #0xea0]
L0035  ldr      x22, [x22, #0xd18]
L0036  ldr      x21, [x21, #0xd10]
L0037  cbnz     w8, L0039
L0038  bl       ext_00016
L0039  mov      w0, #0x14
L0040  mov      x1, xzr
L0041  bl       FP::op_Implicit
L0042  str      x0, [x19, #0x90]
L0043  ldr      x8, [x20]
L0044  mov      w9, #0x64
L0045  ldr      x8, [x8, #0xb8]
L0046  ldr      x8, [x8, #0x30]
L0047  str      w9, [x19, #0xa0]
L0048  str      x8, [x19, #0x98]
L0049  ldr      x0, [x24]
L0050  bl       ext_00004
L0051  ldr      x1, [x23]
L0052  mov      x20, x0
L0053  bl       ext_00055
L0054  str      x20, [x19, #0xa8]
L0055  ldr      x0, [x22]
L0056  bl       ext_00004
L0057  ldr      x1, [x21]
L0058  mov      x20, x0
L0059  bl       ext_00055
L0060  str      x20, [x19, #0xe0]
L0061  mov      x0, x19
L0062  ldp      x19, x30, [sp, #0x30]
L0063  ldp      x21, x20, [sp, #0x20]
L0064  ldp      x23, x22, [sp, #0x10]
L0065  mov      x1, xzr
L0066  ldr      x24, [sp], #0x40
L0067  b        ext_00015
