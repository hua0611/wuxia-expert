; 102013  LevelMonsterMgr::get_LevelBoss()
L0000  ldr      x0, [x0, #0x38]
L0001  ret

; 102014  LevelMonsterMgr::get_CurWaveNum()
L0000  ldr      w0, [x0, #0x54]
L0001  ret

; 102015  LevelMonsterMgr::get_ShowTotalWaveNum()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xa9e]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00202
L0007  ldr      x0, [x0, #0xb38]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00202
L0010  ldr      x0, [x0, #0xb40]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xa9e]
L0014  ldr      x0, [x19, #0x20]
L0015  cbz      x0, L0030
L0016  ldr      w8, [x0, #0x18]
L0017  subs     w1, w8, #1
L0018  b.lt     L0026
L0019  adrp     x8, ext_00202
L0020  ldr      x8, [x8, #0xb40]
L0021  ldr      x2, [x8]
L0022  bl       ext_00039
L0023  cbz      x0, L0030
L0024  ldr      w0, [x0, #0x14]
L0025  b        L0027
L0026  mov      w0, wzr
L0027  ldp      x19, x30, [sp, #0x10]
L0028  ldr      x20, [sp], #0x20
L0029  ret
L0030  bl       ext_00011

; 102016  LevelMonsterMgr::get_ShowWaveNum()
L0000  ldr      w0, [x0, #0x58]
L0001  ret

; 102017  LevelMonsterMgr::get_m_StopReplenishMonsterCnt()
L0000  ldr      w0, [x0, #0x74]
L0001  ret

; 102018  LevelMonsterMgr::get_CurChapterType()
L0000  ldr      w0, [x0, #0xc8]
L0001  ret

; 102019  LevelMonsterMgr::AddCreateAttr(attrList)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xa9f]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0x68]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xce0]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0xa9f]
L0015  cbz      x19, L0028
L0016  ldr      w8, [x19, #0x18]
L0017  cmp      w8, #1
L0018  b.lt     L0028
L0019  ldr      x0, [x20, #0xe0]
L0020  cbz      x0, L0031
L0021  adrp     x8, ext_00202
L0022  ldr      x8, [x8, #0x68]
L0023  mov      x1, x19
L0024  ldp      x19, x30, [sp, #0x10]
L0025  ldr      x2, [x8]
L0026  ldp      x21, x20, [sp], #0x20
L0027  b        ext_00155
L0028  ldp      x19, x30, [sp, #0x10]
L0029  ldp      x21, x20, [sp], #0x20
L0030  ret
L0031  bl       ext_00011

; 102020  LevelMonsterMgr::AddCreateAttr(attrArray)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xaa0]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0x68]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xaa0]
L0012  cbz      x19, L0024
L0013  ldr      x8, [x19, #0x18]
L0014  cbz      x8, L0024
L0015  ldr      x0, [x20, #0xe0]
L0016  cbz      x0, L0027
L0017  adrp     x8, ext_00202
L0018  ldr      x8, [x8, #0x68]
L0019  mov      x1, x19
L0020  ldp      x19, x30, [sp, #0x10]
L0021  ldr      x2, [x8]
L0022  ldp      x21, x20, [sp], #0x20
L0023  b        ext_00155
L0024  ldp      x19, x30, [sp, #0x10]
L0025  ldp      x21, x20, [sp], #0x20
L0026  ret
L0027  bl       ext_00011

; 102021  LevelMonsterMgr::.ctor(logic)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x28, ext_00000
L0007  adrp     x25, ext_00001
L0008  adrp     x21, ext_00001
L0009  adrp     x27, ext_00202
L0010  adrp     x24, ext_00202
L0011  adrp     x22, ext_00202
L0012  adrp     x23, ext_00202
L0013  adrp     x29, ext_00202
L0014  adrp     x26, ext_00001
L0015  ldr      x25, [x25, #0xea8]
L0016  ldr      x21, [x21, #0xea0]
L0017  ldr      x27, [x27, #0xb48]
L0018  ldr      x24, [x24, #0xb50]
L0019  ldr      x22, [x22, #0xb58]
L0020  ldr      x23, [x23, #0xb60]
L0021  ldr      x29, [x29, #0xb68]
L0022  ldrb     w8, [x28, #0xaa1]
L0023  ldr      x26, [x26, #0xa70]
L0024  mov      x20, x1
L0025  mov      x19, x0
L0026  tbnz     w8, #0, L0089
L0027  adrp     x0, ext_00202
L0028  ldr      x0, [x0, #0xb68]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00202
L0031  ldr      x0, [x0, #0xb70]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00202
L0034  ldr      x0, [x0, #0xb58]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00202
L0037  ldr      x0, [x0, #0xb60]
L0038  bl       ext_00002
L0039  adrp     x0, ext_00001
L0040  ldr      x0, [x0, #0x698]
L0041  bl       ext_00002
L0042  adrp     x0, ext_00001
L0043  ldr      x0, [x0, #0x9b8]
L0044  bl       ext_00002
L0045  adrp     x0, ext_00202
L0046  ldr      x0, [x0, #0xb78]
L0047  bl       ext_00002
L0048  adrp     x0, ext_00202
L0049  ldr      x0, [x0, #0xb80]
L0050  bl       ext_00002
L0051  adrp     x0, ext_00001
L0052  ldr      x0, [x0, #0xe28]
L0053  bl       ext_00002
L0054  adrp     x0, ext_00001
L0055  ldr      x0, [x0, #0xea0]
L0056  bl       ext_00002
L0057  adrp     x0, ext_00202
L0058  ldr      x0, [x0, #0xb88]
L0059  bl       ext_00002
L0060  adrp     x0, ext_00202
L0061  ldr      x0, [x0, #0xb50]
L0062  bl       ext_00002
L0063  adrp     x0, ext_00202
L0064  ldr      x0, [x0, #0x50]
L0065  bl       ext_00002
L0066  adrp     x0, ext_00202
L0067  ldr      x0, [x0, #0x58]
L0068  bl       ext_00002
L0069  adrp     x0, ext_00202
L0070  ldr      x0, [x0, #0xb90]
L0071  bl       ext_00002
L0072  adrp     x0, ext_00001
L0073  ldr      x0, [x0, #0xea8]
L0074  bl       ext_00002
L0075  adrp     x0, ext_00202
L0076  ldr      x0, [x0, #0xb98]
L0077  bl       ext_00002
L0078  adrp     x0, ext_00001
L0079  ldr      x0, [x0, #0xa70]
L0080  bl       ext_00002
L0081  adrp     x0, ext_00202
L0082  ldr      x0, [x0, #0xb48]
L0083  bl       ext_00002
L0084  adrp     x0, ext_00202
L0085  ldr      x0, [x0, #0xba0]
L0086  bl       ext_00002
L0087  mov      w8, #1
L0088  strb     w8, [x28, #0xaa1]
L0089  ldr      x0, [x25]
L0090  bl       ext_00004
L0091  ldr      x1, [x21]
L0092  mov      x21, x0
L0093  bl       ext_00055
L0094  str      x21, [x19, #0x18]
L0095  ldr      x0, [x27]
L0096  bl       ext_00004
L0097  ldr      x1, [x24]
L0098  mov      x21, x0
L0099  bl       ext_00055
L0100  str      x21, [x19, #0x20]
L0101  ldr      x0, [x22]
L0102  bl       ext_00004
L0103  adrp     x8, ext_00202
L0104  ldr      x8, [x8, #0xb70]
L0105  mov      x21, x0
L0106  ldr      x1, [x8]
L0107  bl       ext_00057
L0108  str      x21, [x19, #0x28]
L0109  adrp     x8, ext_00202
L0110  ldr      x8, [x8, #0xb90]
L0111  ldr      x0, [x8]
L0112  bl       ext_00004
L0113  adrp     x8, ext_00202
L0114  ldr      x8, [x8, #0xb80]
L0115  mov      x21, x0
L0116  ldr      x1, [x8]
L0117  bl       ext_00055
L0118  str      x21, [x19, #0x30]
L0119  ldr      x0, [x23]
L0120  bl       ext_00004
L0121  ldr      x1, [x29]
L0122  mov      x21, x0
L0123  bl       ext_00505
L0124  str      x21, [x19, #0x98]
L0125  ldr      x0, [x23]
L0126  bl       ext_00004
L0127  ldr      x1, [x29]
L0128  mov      x21, x0
L0129  bl       ext_00505
L0130  str      x21, [x19, #0xa0]
L0131  ldr      x0, [x23]
L0132  bl       ext_00004
L0133  ldr      x1, [x29]
L0134  mov      x21, x0
L0135  bl       ext_00505
L0136  str      x21, [x19, #0xa8]
L0137  adrp     x8, ext_00202
L0138  ldr      x8, [x8, #0xb98]
L0139  ldr      x0, [x8]
L0140  bl       ext_00004
L0141  adrp     x8, ext_00202
L0142  ldr      x8, [x8, #0xb88]
L0143  mov      x21, x0
L0144  ldr      x1, [x8]
L0145  bl       ext_00055
L0146  str      x21, [x19, #0xb0]
L0147  ldr      x0, [x26]
L0148  bl       ext_00004
L0149  adrp     x8, ext_00001
L0150  ldr      x8, [x8, #0xe28]
L0151  mov      x21, x0
L0152  ldr      x1, [x8]
L0153  mov      x22, x8
L0154  bl       ext_00107
L0155  str      x21, [x19, #0xb8]
L0156  ldr      x0, [x26]
L0157  bl       ext_00004
L0158  ldr      x1, [x22]
L0159  mov      x21, x0
L0160  bl       ext_00107
L0161  str      x21, [x19, #0xc0]
L0162  adrp     x8, ext_00202
L0163  ldr      x8, [x8, #0x58]
L0164  ldr      x0, [x8]
L0165  bl       ext_00004
L0166  adrp     x8, ext_00202
L0167  ldr      x8, [x8, #0x50]
L0168  mov      x21, x0
L0169  ldr      x1, [x8]
L0170  bl       ext_00055
L0171  str      x21, [x19, #0xe0]
L0172  adrp     x21, ext_00001
L0173  ldr      x21, [x21, #0x9b8]
L0174  ldr      x0, [x21]
L0175  bl       ext_00030
L0176  cbz      x0, L0226
L0177  mov      w1, #0xf4
L0178  mov      x2, xzr
L0179  bl       ParamConfigMgr::GetIntParam
L0180  str      w0, [x19, #0xfc]
L0181  ldr      x0, [x21]
L0182  bl       ext_00030
L0183  cbz      x0, L0226
L0184  adrp     x23, ext_00001
L0185  adrp     x21, ext_00202
L0186  adrp     x22, ext_00202
L0187  ldr      x23, [x23, #0x698]
L0188  ldr      x21, [x21, #0xb78]
L0189  ldr      x22, [x22, #0xba0]
L0190  mov      w1, #0xf3
L0191  mov      x2, xzr
L0192  bl       ParamConfigMgr::GetFloatParam
L0193  str      x0, [x19, #0x100]
L0194  ldr      x0, [x23]
L0195  ldr      w8, [x0, #0xe0]
L0196  cbnz     w8, L0199
L0197  bl       ext_00016
L0198  ldr      x0, [x23]
L0199  ldr      x8, [x0, #0xb8]
L0200  mov      x0, x19
L0201  mov      x1, xzr
L0202  ldr      x8, [x8, #8]
L0203  str      x8, [x19, #0x108]
L0204  bl       ext_00015
L0205  str      x20, [x19, #0x10]
L0206  ldr      x0, [x21]
L0207  bl       ext_00004
L0208  mov      x1, xzr
L0209  mov      x21, x0
L0210  bl       LevelWaveCfgMgr::.ctor
L0211  str      x21, [x19, #0xd0]
L0212  ldr      x0, [x22]
L0213  bl       ext_00004
L0214  mov      x1, xzr
L0215  mov      x21, x0
L0216  bl       ext_00015
L0217  stp      x20, x19, [x21, #0x10]
L0218  str      x21, [x19, #0x88]
L0219  ldp      x29, x30, [sp, #0x50]
L0220  ldp      x20, x19, [sp, #0x40]
L0221  ldp      x22, x21, [sp, #0x30]
L0222  ldp      x24, x23, [sp, #0x20]
L0223  ldp      x26, x25, [sp, #0x10]
L0224  ldp      x28, x27, [sp], #0x60
L0225  ret
L0226  bl       ext_00011

; 102022  LevelMonsterMgr::get_KillBossCount()
L0000  ldr      w0, [x0, #0xf8]
L0001  ret

; 102023  LevelMonsterMgr::set_KillBossCount(value)
L0000  str      w1, [x0, #0xf8]
L0001  ret

; 102024  LevelMonsterMgr::Init(levelID)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xaa2]
L0005  mov      w20, w1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0040
L0008  adrp     x0, ext_00023
L0009  ldr      x0, [x0, #0x498]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0xba8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x698]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x9b8]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00202
L0021  ldr      x0, [x0, #0xbb0]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00202
L0024  ldr      x0, [x0, #0xbb8]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00202
L0027  ldr      x0, [x0, #0xbc0]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00018
L0030  ldr      x0, [x0, #0xb58]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00137
L0033  ldr      x0, [x0, #0x148]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00202
L0036  ldr      x0, [x0, #0xbc8]
L0037  bl       ext_00002
L0038  mov      w8, #1
L0039  strb     w8, [x21, #0xaa2]
L0040  ldr      x8, [x19, #0x20]
L0041  str      w20, [x19, #0x78]
L0042  cbz      x8, L0190
L0043  ldp      w2, w9, [x8, #0x18]
L0044  add      w9, w9, #1
L0045  cmp      w2, #1
L0046  stp      wzr, w9, [x8, #0x18]
L0047  b.lt     L0052
L0048  ldr      x0, [x8, #0x10]
L0049  mov      w1, wzr
L0050  mov      x3, xzr
L0051  bl       ext_00059
L0052  ldr      x0, [x19, #0xd0]
L0053  cbz      x0, L0186
L0054  mov      w1, w20
L0055  mov      x2, xzr
L0056  bl       LevelWaveCfgMgr::GetLevelWaves
L0057  cbz      x0, L0151
L0058  ldr      x8, [x19, #0x10]
L0059  cbz      x8, L0190
L0060  ldr      x8, [x8, #0x60]
L0061  mov      x21, x0
L0062  cbz      x8, L0070
L0063  ldrb     w9, [x8, #0x20]
L0064  mov      x0, x19
L0065  str      w9, [x19, #0xc8]
L0066  ldrb     w9, [x8, #0x88]
L0067  strb     w9, [x19, #0xd8]
L0068  ldr      x1, [x8, #0x98]
L0069  bl       LevelMonsterMgr::AddCreateAttr
L0070  ldr      x0, [x19, #0x20]
L0071  cbz      x0, L0190
L0072  adrp     x8, ext_00202
L0073  ldr      x8, [x8, #0xbb0]
L0074  mov      x1, x21
L0075  ldr      x2, [x8]
L0076  bl       ext_00155
L0077  ldr      x0, [x19, #0x98]
L0078  str      wzr, [x19, #0x58]
L0079  strb     wzr, [x19, #0x6c]
L0080  str      wzr, [x19, #0x70]
L0081  str      xzr, [x19, #0x50]
L0082  strb     wzr, [x19, #0x90]
L0083  str      wzr, [x19, #0x68]
L0084  str      wzr, [x19, #0xf8]
L0085  cbz      x0, L0190
L0086  adrp     x20, ext_00202
L0087  ldr      x20, [x20, #0xba8]
L0088  ldr      x1, [x20]
L0089  bl       ext_00506
L0090  ldr      x0, [x19, #0xa0]
L0091  cbz      x0, L0190
L0092  ldr      x1, [x20]
L0093  bl       ext_00506
L0094  ldr      x0, [x19, #0xa8]
L0095  cbz      x0, L0190
L0096  ldr      x1, [x20]
L0097  bl       ext_00506
L0098  ldr      x8, [x19, #0xb0]
L0099  cbz      x8, L0190
L0100  ldp      w2, w9, [x8, #0x18]
L0101  adrp     x21, ext_00001
L0102  ldr      x21, [x21, #0x698]
L0103  add      w9, w9, #1
L0104  cmp      w2, #1
L0105  stp      wzr, w9, [x8, #0x18]
L0106  b.lt     L0111
L0107  ldr      x0, [x8, #0x10]
L0108  mov      w1, wzr
L0109  mov      x3, xzr
L0110  bl       ext_00059
L0111  strb     wzr, [x19, #0x6e]
L0112  ldr      x0, [x21]
L0113  adrp     x20, ext_00001
L0114  ldr      w8, [x0, #0xe0]
L0115  ldr      x20, [x20, #0x9b8]
L0116  cbnz     w8, L0119
L0117  bl       ext_00016
L0118  ldr      x0, [x21]
L0119  ldr      x8, [x0, #0xb8]
L0120  ldr      x8, [x8, #8]
L0121  str      x8, [x19, #0x108]
L0122  ldr      x0, [x20]
L0123  bl       ext_00030
L0124  cbz      x0, L0190
L0125  mov      w1, #0x223
L0126  mov      x2, xzr
L0127  bl       ParamConfigMgr::GetIntParam
L0128  str      w0, [x19, #0x7c]
L0129  ldr      x0, [x20]
L0130  bl       ext_00030
L0131  cbz      x0, L0190
L0132  mov      w1, #0x224
L0133  mov      x2, xzr
L0134  bl       ParamConfigMgr::GetIntParam
L0135  str      w0, [x19, #0x80]
L0136  ldr      x0, [x20]
L0137  bl       ext_00030
L0138  cbz      x0, L0190
L0139  mov      w1, #0x225
L0140  mov      x2, xzr
L0141  bl       ParamConfigMgr::GetIntParam
L0142  str      w0, [x19, #0x84]
L0143  ldr      x0, [x20]
L0144  bl       ext_00030
L0145  cbz      x0, L0190
L0146  mov      w1, #0xf6
L0147  mov      x2, xzr
L0148  bl       ParamConfigMgr::GetIntParam
L0149  str      w0, [x19, #0x74]
L0150  b        L0186
L0151  adrp     x8, ext_00018
L0152  ldr      x8, [x8, #0xb58]
L0153  adrp     x21, ext_00137
L0154  mov      w1, #1
L0155  ldr      x0, [x8]
L0156  ldr      x21, [x21, #0x148]
L0157  bl       ext_00007
L0158  mov      x19, x0
L0159  ldr      x0, [x21]
L0160  add      x1, sp, #0xc
L0161  str      w20, [sp, #0xc]
L0162  bl       ext_00040
L0163  cbz      x19, L0190
L0164  mov      x20, x0
L0165  cbz      x0, L0171
L0166  ldr      x8, [x19]
L0167  mov      x0, x20
L0168  ldr      x1, [x8, #0x40]
L0169  bl       ext_00019
L0170  cbz      x0, L0192
L0171  ldr      w8, [x19, #0x18]
L0172  cbz      w8, L0191
L0173  adrp     x8, ext_00023
L0174  ldr      x8, [x8, #0x498]
L0175  str      x20, [x19, #0x20]
L0176  adrp     x20, ext_00202
L0177  ldr      x0, [x8]
L0178  ldr      w8, [x0, #0xe0]
L0179  ldr      x20, [x20, #0xbc8]
L0180  cbnz     w8, L0182
L0181  bl       ext_00016
L0182  ldr      x0, [x20]
L0183  mov      x1, x19
L0184  mov      x2, xzr
L0185  bl       ext_00334
L0186  ldp      x19, x30, [sp, #0x20]
L0187  ldp      x21, x20, [sp, #0x10]
L0188  add      sp, sp, #0x30
L0189  ret
L0190  bl       ext_00011
L0191  bl       ext_00012
L0192  bl       ext_00020
L0193  mov      x1, xzr
L0194  bl       ext_00021

; 102025  LevelMonsterMgr::GetLevelTotalTime()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xaa3]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00202
L0010  ldr      x0, [x0, #0xb38]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0xb40]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xaa3]
L0017  ldr      x0, [x19, #0xd0]
L0018  cbz      x0, L0034
L0019  ldr      w1, [x19, #0x78]
L0020  mov      x2, xzr
L0021  bl       LevelWaveCfgMgr::GetLevelWaves
L0022  cbz      x0, L0034
L0023  adrp     x8, ext_00202
L0024  ldr      x8, [x8, #0xb40]
L0025  ldr      w9, [x0, #0x18]
L0026  ldr      x2, [x8]
L0027  sub      w1, w9, #1
L0028  bl       ext_00039
L0029  cbz      x0, L0045
L0030  ldr      x0, [x0, #0x20]
L0031  ldp      x19, x30, [sp, #0x10]
L0032  ldr      x20, [sp], #0x20
L0033  ret
L0034  adrp     x8, ext_00001
L0035  ldr      x8, [x8, #0x698]
L0036  ldr      x0, [x8]
L0037  ldr      w8, [x0, #0xe0]
L0038  cbnz     w8, L0040
L0039  bl       ext_00016
L0040  ldp      x19, x30, [sp, #0x10]
L0041  mov      w0, wzr
L0042  mov      x1, xzr
L0043  ldr      x20, [sp], #0x20
L0044  b        FP::op_Implicit
L0045  bl       ext_00011

; 102026  LevelMonsterMgr::GetHeroBaseAtk()
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x20, ext_00000
L0007  ldrb     w8, [x20, #0xaa4]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0027
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00191
L0014  ldr      x0, [x0, #0xea8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x9d8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00191
L0020  ldr      x0, [x0, #0xdd0]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0x9e0]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x20, #0xaa4]
L0027  ldr      x8, [x19, #0x10]
L0028  cbz      x8, L0202
L0029  ldr      x8, [x8, #0x10]
L0030  cbz      x8, L0202
L0031  ldr      x0, [x8, #0x38]
L0032  cbz      x0, L0202
L0033  mov      w1, wzr
L0034  bl       PlayerManager::GetPlayerByIdx
L0035  cbz      x0, L0195
L0036  ldr      x8, [x0, #0x28]
L0037  mov      x21, x0
L0038  cbz      x8, L0202
L0039  adrp     x27, ext_00001
L0040  ldr      x27, [x27, #0x698]
L0041  ldr      x20, [x8, #0x28]
L0042  ldr      x0, [x27]
L0043  ldr      w9, [x0, #0xe0]
L0044  cbnz     w9, L0047
L0045  bl       ext_00016
L0046  ldr      x0, [x27]
L0047  cbz      x20, L0202
L0048  ldr      x8, [x0, #0xb8]
L0049  ldr      w25, [x20, #0x18]
L0050  ldr      x23, [x8, #0x30]
L0051  cmp      w25, #1
L0052  b.lt     L0174
L0053  adrp     x28, ext_00001
L0054  adrp     x29, ext_00191
L0055  ldr      x28, [x28, #0x9e0]
L0056  ldr      x29, [x29, #0xdd0]
L0057  mov      w24, wzr
L0058  mov      x22, x23
L0059  ldr      x2, [x28]
L0060  mov      x0, x20
L0061  mov      w1, w24
L0062  bl       ext_00039
L0063  cbz      x0, L0202
L0064  mov      w25, wzr
L0065  ldr      x8, [x0, #0x30]
L0066  cbz      x8, L0202
L0067  ldr      w8, [x8, #0x18]
L0068  cmp      w25, w8
L0069  b.ge     L0169
L0070  ldr      x2, [x28]
L0071  mov      x0, x20
L0072  mov      w1, w24
L0073  bl       ext_00039
L0074  cbz      x0, L0202
L0075  ldr      x0, [x0, #0x30]
L0076  cbz      x0, L0202
L0077  ldr      x2, [x29]
L0078  mov      w1, w25
L0079  bl       ext_00039
L0080  cbz      x0, L0202
L0081  ldrh     w8, [x0, #0x10]
L0082  cmp      w8, #1
L0083  b.ne     L0116
L0084  ldr      x2, [x28]
L0085  mov      x0, x20
L0086  mov      w1, w24
L0087  bl       ext_00039
L0088  cbz      x0, L0202
L0089  ldr      x0, [x0, #0x30]
L0090  cbz      x0, L0202
L0091  ldr      x2, [x29]
L0092  mov      w1, w25
L0093  bl       ext_00039
L0094  cbz      x0, L0202
L0095  ldr      x8, [x27]
L0096  ldr      x26, [x0, #0x18]
L0097  ldr      w9, [x8, #0xe0]
L0098  cbnz     w9, L0101
L0099  mov      x0, x8
L0100  bl       ext_00016
L0101  mov      x0, x23
L0102  mov      x1, x26
L0103  mov      x2, xzr
L0104  bl       FP::op_Addition
L0105  ldr      x8, [x21, #0x60]
L0106  cbz      x8, L0202
L0107  mov      x23, x0
L0108  ldr      w0, [x8, #0x18]
L0109  mov      x1, xzr
L0110  bl       FP::op_Implicit
L0111  mov      x1, x0
L0112  mov      x0, x23
L0113  mov      x2, xzr
L0114  bl       FP::op_Addition
L0115  mov      x23, x0
L0116  ldr      x2, [x28]
L0117  mov      x0, x20
L0118  mov      w1, w24
L0119  bl       ext_00039
L0120  cbz      x0, L0202
L0121  ldr      x0, [x0, #0x30]
L0122  cbz      x0, L0202
L0123  ldr      x2, [x29]
L0124  mov      w1, w25
L0125  bl       ext_00039
L0126  cbz      x0, L0202
L0127  ldrh     w8, [x0, #0x10]
L0128  cmp      w8, #2
L0129  b.ne     L0162
L0130  ldr      x2, [x28]
L0131  mov      x0, x20
L0132  mov      w1, w24
L0133  bl       ext_00039
L0134  cbz      x0, L0202
L0135  ldr      x0, [x0, #0x30]
L0136  cbz      x0, L0202
L0137  ldr      x2, [x29]
L0138  mov      w1, w25
L0139  bl       ext_00039
L0140  cbz      x0, L0202
L0141  ldr      x8, [x27]
L0142  ldr      x26, [x0, #0x18]
L0143  ldr      w9, [x8, #0xe0]
L0144  cbnz     w9, L0147
L0145  mov      x0, x8
L0146  bl       ext_00016
L0147  mov      x0, x22
L0148  mov      x1, x26
L0149  mov      x2, xzr
L0150  bl       FP::op_Addition
L0151  ldr      x8, [x21, #0x60]
L0152  cbz      x8, L0202
L0153  mov      x22, x0
L0154  ldr      w0, [x8, #0x14]
L0155  mov      x1, xzr
L0156  bl       FP::op_Implicit
L0157  mov      x1, x0
L0158  mov      x0, x22
L0159  mov      x2, xzr
L0160  bl       FP::op_Addition
L0161  mov      x22, x0
L0162  ldr      x2, [x28]
L0163  mov      x0, x20
L0164  mov      w1, w24
L0165  add      w25, w25, #1
L0166  bl       ext_00039
L0167  cbnz     x0, L0065
L0168  b        L0202
L0169  ldr      w25, [x20, #0x18]
L0170  add      w24, w24, #1
L0171  cmp      w24, w25
L0172  b.lt     L0059
L0173  b        L0175
L0174  mov      x22, x23
L0175  ldr      x0, [x27]
L0176  ldr      w8, [x0, #0xe0]
L0177  cbnz     w8, L0179
L0178  bl       ext_00016
L0179  mov      w0, w25
L0180  mov      x1, xzr
L0181  bl       FP::op_Implicit
L0182  mov      x1, x0
L0183  mov      x0, x23
L0184  mov      x2, xzr
L0185  bl       FP::op_Division
L0186  str      x0, [x19, #0xe8]
L0187  ldr      w0, [x20, #0x18]
L0188  mov      x1, xzr
L0189  bl       FP::op_Implicit
L0190  mov      x1, x0
L0191  mov      x0, x22
L0192  mov      x2, xzr
L0193  bl       FP::op_Division
L0194  str      x0, [x19, #0xf0]
L0195  ldp      x29, x30, [sp, #0x50]
L0196  ldp      x20, x19, [sp, #0x40]
L0197  ldp      x22, x21, [sp, #0x30]
L0198  ldp      x24, x23, [sp, #0x20]
L0199  ldp      x26, x25, [sp, #0x10]
L0200  ldp      x28, x27, [sp], #0x60
L0201  ret
L0202  bl       ext_00011

; 102027  LevelMonsterMgr::StartSpawn(startWave)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      w19, w1
L0003  mov      x20, x0
L0004  bl       LevelMonsterMgr::GetHeroBaseAtk
L0005  mov      w1, w19
L0006  ldp      x19, x30, [sp, #0x10]
L0007  mov      x0, x20
L0008  ldr      x20, [sp], #0x20
L0009  b        LevelMonsterMgr::DoStartSpawn

; 102028  LevelMonsterMgr::DoStartSpawn(startWave)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xaa5]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0xb38]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0xaa5]
L0015  ldr      x8, [x20, #0x20]
L0016  cbz      x8, L0036
L0017  ldr      w8, [x8, #0x18]
L0018  cbz      w8, L0033
L0019  adrp     x8, ext_00001
L0020  ldr      x8, [x8, #0x698]
L0021  ldr      x0, [x8]
L0022  ldr      w8, [x0, #0xe0]
L0023  cbnz     w8, L0025
L0024  bl       ext_00016
L0025  mov      w0, wzr
L0026  mov      x1, xzr
L0027  bl       FP::op_Implicit
L0028  sub      w8, w19, #1
L0029  mov      w9, #1
L0030  str      x0, [x20, #0x60]
L0031  str      w8, [x20, #0x50]
L0032  strb     w9, [x20, #0x40]
L0033  ldp      x19, x30, [sp, #0x10]
L0034  ldp      x21, x20, [sp], #0x20
L0035  ret
L0036  bl       ext_00011

; 102029  LevelMonsterMgr::set_isFinish(value)
L0000  and      w8, w1, #1
L0001  strb     w8, [x0, #0x6c]
L0002  ret

; 102030  LevelMonsterMgr::GetRunTime()
L0000  ldr      x0, [x0, #0x60]
L0001  ret

; 102031  LevelMonsterMgr::GetKillMonsterNubmer()
L0000  ldr      w0, [x0, #0x68]
L0001  ret

; 102032  LevelMonsterMgr::PaintedEggshellDropItemID()
L0000  ldr      w0, [x0, #0x7c]
L0001  ret

; 102033  LevelMonsterMgr::FeatherDropItemID()
L0000  ldr      w0, [x0, #0x80]
L0001  ret

; 102034  LevelMonsterMgr::ExtraFeatherDropItemID()
L0000  ldr      w0, [x0, #0x84]
L0001  ret

; 102035  LevelMonsterMgr::SummonSpawn(summonWaveID)
L0000  ret

; 102036  LevelMonsterMgr::CreateWave(cfg)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00202
L0005  ldrb     w8, [x21, #0xaa6]
L0006  ldr      x22, [x22, #0xbe8]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0024
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0xbf0]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0xbe8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xa58]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00202
L0020  ldr      x0, [x0, #0xbf8]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x21, #0xaa6]
L0024  ldr      x0, [x22]
L0025  bl       ext_00030
L0026  cbz      x0, L0099
L0027  adrp     x8, ext_00202
L0028  ldr      x8, [x8, #0xbf0]
L0029  ldr      x1, [x8]
L0030  bl       ext_00058
L0031  cbz      x0, L0099
L0032  ldr      x8, [x20, #0x10]
L0033  str      x20, [x0, #0x18]
L0034  mov      x21, x0
L0035  str      x8, [x0, #0x28]
L0036  ldr      x0, [x20, #0x88]
L0037  cbz      x0, L0099
L0038  mov      x1, x19
L0039  bl       WaveFuncCtr::CreateWaveFunc
L0040  mov      x2, x0
L0041  mov      x0, x21
L0042  mov      x1, x19
L0043  bl       LevelWave::Init
L0044  ldr      x0, [x20, #0x30]
L0045  cbz      x0, L0099
L0046  adrp     x9, ext_00202
L0047  ldr      x9, [x9, #0xbf8]
L0048  ldr      w10, [x0, #0x1c]
L0049  ldr      x8, [x0, #0x10]
L0050  ldr      x9, [x9]
L0051  add      w10, w10, #1
L0052  str      w10, [x0, #0x1c]
L0053  cbz      x8, L0099
L0054  ldrsw    x10, [x0, #0x18]
L0055  ldr      w11, [x8, #0x18]
L0056  cmp      w10, w11
L0057  b.hs     L0064
L0058  add      w9, w10, #1
L0059  add      x8, x8, x10, lsl #3
L0060  str      w9, [x0, #0x18]
L0061  str      x21, [x8, #0x20]
L0062  cbnz     x19, L0070
L0063  b        L0099
L0064  ldr      x8, [x9, #0x20]
L0065  mov      x1, x21
L0066  ldr      x8, [x8, #0xc0]
L0067  ldr      x2, [x8, #0x70]
L0068  bl       ext_00075
L0069  cbz      x19, L0099
L0070  ldr      x0, [x20, #0xb8]
L0071  cbz      x0, L0099
L0072  adrp     x9, ext_00001
L0073  ldr      x9, [x9, #0xa58]
L0074  ldr      w10, [x0, #0x1c]
L0075  ldr      w1, [x19, #0x18]
L0076  ldr      x8, [x0, #0x10]
L0077  ldr      x9, [x9]
L0078  add      w10, w10, #1
L0079  str      w10, [x0, #0x1c]
L0080  cbz      x8, L0099
L0081  ldrsw    x10, [x0, #0x18]
L0082  ldr      w11, [x8, #0x18]
L0083  cmp      w10, w11
L0084  b.hs     L0090
L0085  add      w9, w10, #1
L0086  add      x8, x8, x10, lsl #2
L0087  str      w9, [x0, #0x18]
L0088  str      w1, [x8, #0x20]
L0089  b        L0094
L0090  ldr      x8, [x9, #0x20]
L0091  ldr      x8, [x8, #0xc0]
L0092  ldr      x2, [x8, #0x70]
L0093  bl       ext_00037
L0094  mov      x0, x21
L0095  ldp      x19, x30, [sp, #0x20]
L0096  ldp      x21, x20, [sp, #0x10]
L0097  ldr      x22, [sp], #0x30
L0098  ret
L0099  bl       ext_00011

; 102037  LevelMonsterMgr::OnActorCreate(actor)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xaa7]
L0004  mov      x20, x1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xf00]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xaa7]
L0012  cbz      x20, L0087
L0013  ldr      x8, [x20]
L0014  mov      x0, x20
L0015  ldp      x9, x1, [x8, #0x1e8]
L0016  blr      x9
L0017  cmp      w0, #2
L0018  b.ne     L0038
L0019  ldr      x0, [x19, #0x18]
L0020  cbz      x0, L0087
L0021  adrp     x9, ext_00001
L0022  ldr      x9, [x9, #0xf00]
L0023  ldr      w10, [x0, #0x1c]
L0024  ldr      x8, [x0, #0x10]
L0025  ldr      x9, [x9]
L0026  add      w10, w10, #1
L0027  str      w10, [x0, #0x1c]
L0028  cbz      x8, L0087
L0029  ldrsw    x10, [x0, #0x18]
L0030  ldr      w11, [x8, #0x18]
L0031  cmp      w10, w11
L0032  b.hs     L0041
L0033  add      w9, w10, #1
L0034  add      x8, x8, x10, lsl #3
L0035  str      w9, [x0, #0x18]
L0036  str      x20, [x8, #0x20]
L0037  b        L0046
L0038  ldp      x19, x30, [sp, #0x10]
L0039  ldp      x21, x20, [sp], #0x20
L0040  ret
L0041  ldr      x8, [x9, #0x20]
L0042  mov      x1, x20
L0043  ldr      x8, [x8, #0xc0]
L0044  ldr      x2, [x8, #0x70]
L0045  bl       ext_00075
L0046  ldr      x8, [x20]
L0047  mov      x0, x20
L0048  ldr      x9, [x8, #0x248]
L0049  ldr      x1, [x8, #0x250]
L0050  blr      x9
L0051  tbz      w0, #0, L0053
L0052  str      x20, [x19, #0x38]
L0053  ldrb     w8, [x19, #0x6e]
L0054  cbnz     w8, L0065
L0055  ldr      x0, [x19, #0x10]
L0056  mov      w8, #1
L0057  strb     w8, [x19, #0x6e]
L0058  cbz      x0, L0087
L0059  mov      w1, #0x405
L0060  mov      w3, #1
L0061  mov      w4, #1
L0062  mov      x2, xzr
L0063  mov      x5, xzr
L0064  bl       Entity::SendVisualEvent
L0065  ldr      x1, [x19, #0xe0]
L0066  mov      x0, x20
L0067  mov      x2, xzr
L0068  bl       ActorEntity::AddAttr
L0069  ldr      x8, [x19, #0x10]
L0070  cbz      x8, L0087
L0071  ldr      x0, [x8, #0x58]
L0072  cbz      x0, L0087
L0073  mov      w1, #1
L0074  mov      x2, x20
L0075  mov      x3, xzr
L0076  bl       BattleGlobalEvent::TriggerMonsterCountChangeEvent
L0077  ldr      x0, [x19, #0x10]
L0078  cbz      x0, L0087
L0079  ldp      x19, x30, [sp, #0x10]
L0080  mov      w1, #0x406
L0081  mov      w3, #1
L0082  mov      w4, #1
L0083  mov      x2, xzr
L0084  mov      x5, xzr
L0085  ldp      x21, x20, [sp], #0x20
L0086  b        Entity::SendVisualEvent
L0087  bl       ext_00011

; 102038  LevelMonsterMgr::OnActorDie(actor)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xaa8]
L0004  mov      x20, x1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xee8]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xaa8]
L0012  cbz      x20, L0061
L0013  mov      x0, x20
L0014  mov      x1, xzr
L0015  bl       ActorEntity::get_IsMonster
L0016  tbz      w0, #0, L0058
L0017  ldr      x0, [x19, #0x18]
L0018  cbz      x0, L0061
L0019  adrp     x8, ext_00001
L0020  ldr      x8, [x8, #0xee8]
L0021  mov      x1, x20
L0022  ldr      x2, [x8]
L0023  bl       ext_00115
L0024  ldrb     w8, [x20, #0x161]
L0025  cbnz     w8, L0040
L0026  ldrb     w8, [x20, #0x81]
L0027  cbnz     w8, L0040
L0028  ldr      w8, [x19, #0x68]
L0029  mov      x0, x20
L0030  add      w8, w8, #1
L0031  str      w8, [x19, #0x68]
L0032  ldr      x8, [x20]
L0033  ldr      x9, [x8, #0x248]
L0034  ldr      x1, [x8, #0x250]
L0035  blr      x9
L0036  tbz      w0, #0, L0040
L0037  ldr      w8, [x19, #0xf8]
L0038  add      w8, w8, #1
L0039  str      w8, [x19, #0xf8]
L0040  ldr      x8, [x19, #0x10]
L0041  cbz      x8, L0061
L0042  ldr      x0, [x8, #0x58]
L0043  cbz      x0, L0061
L0044  mov      w1, wzr
L0045  mov      x2, x20
L0046  mov      x3, xzr
L0047  bl       BattleGlobalEvent::TriggerMonsterCountChangeEvent
L0048  ldr      x0, [x19, #0x10]
L0049  cbz      x0, L0061
L0050  ldp      x19, x30, [sp, #0x10]
L0051  mov      w1, #0x406
L0052  mov      w3, #1
L0053  mov      w4, #1
L0054  mov      x2, xzr
L0055  mov      x5, xzr
L0056  ldp      x21, x20, [sp], #0x20
L0057  b        Entity::SendVisualEvent
L0058  ldp      x19, x30, [sp, #0x10]
L0059  ldp      x21, x20, [sp], #0x20
L0060  ret
L0061  bl       ext_00011

; 102039  LevelMonsterMgr::OnActorKill(killer, victim)
L0000  ret

; 102040  LevelMonsterMgr::CehckCurLevelMonsterAllKill(levelid, ignoreWaitDrop)
L0000  sub      sp, sp, #0x50
L0001  str      x22, [sp, #0x20]
L0002  stp      x21, x20, [sp, #0x30]
L0003  stp      x19, x30, [sp, #0x40]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0xaa9]
L0006  mov      w19, w2
L0007  mov      w21, w1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0027
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xf88]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xf90]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xf98]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xfa0]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0xcb0]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x22, #0xaa9]
L0027  stp      xzr, xzr, [sp, #0x10]
L0028  str      xzr, [sp, #8]
L0029  ldr      w8, [x20, #0x78]
L0030  cmp      w8, w21
L0031  b.ne     L0037
L0032  ldrb     w8, [x20, #0x6c]
L0033  cbz      w8, L0037
L0034  ldrb     w8, [x20, #0x6d]
L0035  cbz      w8, L0043
L0036  tbnz     w19, #0, L0043
L0037  mov      w0, wzr
L0038  ldp      x19, x30, [sp, #0x40]
L0039  ldp      x21, x20, [sp, #0x30]
L0040  ldr      x22, [sp, #0x20]
L0041  add      sp, sp, #0x50
L0042  ret
L0043  ldr      x0, [x20, #0x18]
L0044  cbz      x0, L0077
L0045  ldr      w8, [x0, #0x18]
L0046  cbz      w8, L0067
L0047  adrp     x8, ext_00001
L0048  ldr      x8, [x8, #0xfa0]
L0049  adrp     x19, ext_00001
L0050  adrp     x21, ext_00001
L0051  ldr      x1, [x8]
L0052  ldr      x19, [x19, #0xf90]
L0053  ldr      x21, [x21, #0xf88]
L0054  add      x8, sp, #8
L0055  bl       ext_00126
L0056  ldr      x1, [x19]
L0057  add      x0, sp, #8
L0058  bl       ext_00127
L0059  tbz      w0, #0, L0069
L0060  ldr      x0, [sp, #0x18]
L0061  cbz      x0, L0076
L0062  mov      x1, xzr
L0063  bl       ActorEntity::get_IsDied
L0064  tbnz     w0, #0, L0056
L0065  mov      w19, #8
L0066  b        L0070
L0067  mov      w0, #1
L0068  b        L0038
L0069  mov      w19, #9
L0070  ldr      x1, [x21]
L0071  add      x0, sp, #8
L0072  bl       ext_00128
L0073  cmp      w19, #8
L0074  cset     w0, ne
L0075  b        L0038
L0076  bl       ext_00011
L0077  bl       ext_00011
L0078  b        L0080
L0079  b        L0080
L0080  mov      x19, x0
L0081  cmp      w1, #1
L0082  b.ne     L0093
L0083  mov      x0, x19
L0084  bl       ext_00129
L0085  ldr      x20, [x0]
L0086  bl       ext_00130
L0087  ldr      x1, [x21]
L0088  add      x0, sp, #8
L0089  bl       ext_00128
L0090  cbnz     x20, L0095
L0091  mov      w19, wzr
L0092  b        L0073
L0093  mov      x20, xzr
L0094  b        L0098
L0095  mov      x0, x20
L0096  bl       ext_00131
L0097  mov      x19, x0
L0098  ldr      x1, [x21]
L0099  add      x0, sp, #8
L0100  bl       ext_00128
L0101  cbnz     x20, L0104
L0102  mov      x0, x19
L0103  bl       ext_00132
L0104  mov      x0, x20
L0105  bl       ext_00131
L0106  bl       ext_00133

; 102041  LevelMonsterMgr::WaitToCollectDrop(isWait)
L0000  and      w8, w1, #1
L0001  strb     w8, [x0, #0x6d]
L0002  ret

; 102042  LevelMonsterMgr::DestroyAll()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xaaa]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00202
L0007  ldr      x0, [x0, #0xc00]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xec8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0xbc0]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xaaa]
L0017  mov      x0, x19
L0018  strb     wzr, [x19, #0x6c]
L0019  strb     wzr, [x19, #0x40]
L0020  bl       LevelMonsterMgr::FreeFrontWaves
L0021  ldr      x8, [x19, #0x18]
L0022  cbz      x8, L0056
L0023  ldp      w2, w9, [x8, #0x18]
L0024  add      w9, w9, #1
L0025  cmp      w2, #1
L0026  stp      wzr, w9, [x8, #0x18]
L0027  b.lt     L0032
L0028  ldr      x0, [x8, #0x10]
L0029  mov      w1, wzr
L0030  mov      x3, xzr
L0031  bl       ext_00059
L0032  ldr      x8, [x19, #0x20]
L0033  cbz      x8, L0056
L0034  ldp      w2, w9, [x8, #0x18]
L0035  add      w9, w9, #1
L0036  cmp      w2, #1
L0037  stp      wzr, w9, [x8, #0x18]
L0038  b.lt     L0043
L0039  ldr      x0, [x8, #0x10]
L0040  mov      w1, wzr
L0041  mov      x3, xzr
L0042  bl       ext_00059
L0043  ldr      x0, [x19, #0x28]
L0044  cbz      x0, L0056
L0045  adrp     x8, ext_00202
L0046  ldr      x8, [x8, #0xc00]
L0047  ldr      x1, [x8]
L0048  bl       ext_00507
L0049  ldr      x8, [x19, #0x88]
L0050  cbz      x8, L0056
L0051  stp      xzr, xzr, [x8, #0x10]
L0052  str      xzr, [x19, #0x88]
L0053  ldp      x19, x30, [sp, #0x10]
L0054  ldr      x20, [sp], #0x20
L0055  ret
L0056  bl       ext_00011

; 102043  LevelMonsterMgr::FreeFrontWaves()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xaab]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0025
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0xc08]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0xbe8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0xc10]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0xc18]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00202
L0021  ldr      x0, [x0, #0xc20]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x20, #0xaab]
L0025  ldr      x0, [x19, #0x30]
L0026  cbz      x0, L0059
L0027  adrp     x22, ext_00202
L0028  adrp     x23, ext_00202
L0029  adrp     x24, ext_00202
L0030  ldr      x22, [x22, #0xc20]
L0031  ldr      x23, [x23, #0xbe8]
L0032  ldr      x24, [x24, #0xc08]
L0033  mov      w20, wzr
L0034  mov      w25, #0x100
L0035  ldr      w2, [x0, #0x18]
L0036  cmp      w20, w2
L0037  b.ge     L0060
L0038  ldr      x2, [x22]
L0039  mov      w1, w20
L0040  bl       ext_00039
L0041  cbz      x0, L0059
L0042  sturh    w25, [x0, #0x11]
L0043  ldr      w8, [x19, #0xc8]
L0044  mov      x21, x0
L0045  cmp      w8, #3
L0046  b.eq     L0050
L0047  ldr      x0, [x21, #0x38]
L0048  cbz      x0, L0050
L0049  bl       WaveRefresh::AddRemainingDropItem
L0050  ldr      x0, [x23]
L0051  bl       ext_00030
L0052  cbz      x0, L0059
L0053  ldr      x2, [x24]
L0054  mov      x1, x21
L0055  bl       ext_00065
L0056  ldr      x0, [x19, #0x30]
L0057  add      w20, w20, #1
L0058  cbnz     x0, L0035
L0059  bl       ext_00011
L0060  ldr      w8, [x0, #0x1c]
L0061  cmp      w2, #1
L0062  add      w8, w8, #1
L0063  stp      wzr, w8, [x0, #0x18]
L0064  b.lt     L0073
L0065  ldr      x0, [x0, #0x10]
L0066  ldp      x19, x30, [sp, #0x30]
L0067  ldp      x21, x20, [sp, #0x20]
L0068  ldp      x23, x22, [sp, #0x10]
L0069  mov      w1, wzr
L0070  mov      x3, xzr
L0071  ldp      x25, x24, [sp], #0x40
L0072  b        ext_00059
L0073  ldp      x19, x30, [sp, #0x30]
L0074  ldp      x21, x20, [sp, #0x20]
L0075  ldp      x23, x22, [sp, #0x10]
L0076  ldp      x25, x24, [sp], #0x40
L0077  ret

; 102044  LevelMonsterMgr::FreeWave(wave)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00202
L0005  ldrb     w8, [x21, #0xaac]
L0006  ldr      x22, [x22, #0xbe8]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0021
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0xc08]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0xbe8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0xc28]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x21, #0xaac]
L0021  ldr      x0, [x22]
L0022  bl       ext_00030
L0023  cbz      x0, L0039
L0024  adrp     x8, ext_00202
L0025  ldr      x8, [x8, #0xc08]
L0026  mov      x1, x19
L0027  ldr      x2, [x8]
L0028  bl       ext_00065
L0029  ldr      x0, [x20, #0x30]
L0030  cbz      x0, L0039
L0031  adrp     x8, ext_00202
L0032  ldr      x8, [x8, #0xc28]
L0033  mov      x1, x19
L0034  ldp      x19, x30, [sp, #0x20]
L0035  ldp      x21, x20, [sp, #0x10]
L0036  ldr      x2, [x8]
L0037  ldr      x22, [sp], #0x30
L0038  b        ext_00115
L0039  bl       ext_00011

; 102045  LevelMonsterMgr::FreeFrontMonsters()
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x20, ext_00000
L0007  ldrb     w8, [x20, #0xaad]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0042
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xb08]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0xc30]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x698]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00202
L0020  ldr      x0, [x0, #0xb0]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0xa50]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00202
L0026  ldr      x0, [x0, #0xc38]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00001
L0029  ldr      x0, [x0, #0xee8]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00001
L0032  ldr      x0, [x0, #0xcb0]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00001
L0035  ldr      x0, [x0, #0xe50]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00001
L0038  ldr      x0, [x0, #0xcb8]
L0039  bl       ext_00002
L0040  mov      w8, #1
L0041  strb     w8, [x20, #0xaad]
L0042  ldr      x0, [x19, #0x18]
L0043  cbz      x0, L0272
L0044  adrp     x23, ext_00001
L0045  adrp     x24, ext_00001
L0046  adrp     x25, ext_00001
L0047  adrp     x26, ext_00202
L0048  adrp     x28, ext_00001
L0049  adrp     x29, ext_00001
L0050  ldr      x23, [x23, #0xcb8]
L0051  ldr      x24, [x24, #0xb08]
L0052  ldr      x25, [x25, #0xee8]
L0053  ldr      x26, [x26, #0xc30]
L0054  ldr      x28, [x28, #0x698]
L0055  ldr      x29, [x29, #0xe50]
L0056  mov      w20, wzr
L0057  mov      w27, #1
L0058  ldr      w8, [x0, #0x18]
L0059  cmp      w20, w8
L0060  b.ge     L0273
L0061  ldr      x2, [x23]
L0062  mov      w1, w20
L0063  bl       ext_00039
L0064  mov      x1, xzr
L0065  mov      x2, xzr
L0066  mov      x21, x0
L0067  bl       ActorEntity::op_Equality
L0068  tbnz     w0, #0, L0269
L0069  cbz      x21, L0272
L0070  ldrb     w8, [x21, #0x1a0]
L0071  cbnz     w8, L0269
L0072  mov      x0, x21
L0073  mov      x1, xzr
L0074  bl       ActorEntity::get_IsDied
L0075  tbz      w0, #0, L0087
L0076  ldr      x1, [x24]
L0077  mov      x0, x21
L0078  bl       ext_00051
L0079  cbz      x0, L0269
L0080  mov      x1, xzr
L0081  bl       ActorReliveCmpt::get_CanRelive
L0082  tbz      w0, #0, L0269
L0083  mov      x0, x21
L0084  mov      x1, xzr
L0085  strb     w27, [x21, #0x161]
L0086  bl       ActorEntityHelper::ActorDie
L0087  ldr      x8, [x21, #0x50]
L0088  cbz      x8, L0244
L0089  ldr      x8, [x8, #0x80]
L0090  cbz      x8, L0244
L0091  ldr      w8, [x8, #0x90]
L0092  cbnz     w8, L0269
L0093  adrp     x8, ext_00001
L0094  ldr      x8, [x8, #0xa50]
L0095  ldr      x22, [x21, #0x188]
L0096  ldr      x0, [x8]
L0097  ldr      w8, [x0, #0xe0]
L0098  cbnz     w8, L0100
L0099  bl       ext_00016
L0100  mov      w0, wzr
L0101  mov      x1, xzr
L0102  bl       Int128::op_Implicit
L0103  cbz      x22, L0272
L0104  mov      x2, x0
L0105  mov      x3, x1
L0106  mov      x0, x22
L0107  mov      x1, x2
L0108  mov      x2, x3
L0109  mov      x3, xzr
L0110  bl       ActorData::set_HP
L0111  ldr      x0, [x21, #0x188]
L0112  cbz      x0, L0272
L0113  mov      w1, wzr
L0114  mov      x2, xzr
L0115  bl       ActorData::set_HpCount
L0116  ldr      x8, [x21, #0x50]
L0117  cbz      x8, L0272
L0118  ldr      x22, [x8, #0x80]
L0119  cbz      x22, L0272
L0120  str      wzr, [x22, #0x24]
L0121  ldr      x0, [x28]
L0122  ldr      w8, [x0, #0xe0]
L0123  cbnz     w8, L0125
L0124  bl       ext_00016
L0125  mov      w0, wzr
L0126  mov      x1, xzr
L0127  bl       FP::op_Implicit
L0128  str      x0, [x22, #0x30]
L0129  ldr      x8, [x21, #0x50]
L0130  cbz      x8, L0272
L0131  ldr      x8, [x8, #0x80]
L0132  cbz      x8, L0272
L0133  str      wzr, [x8, #0x28]
L0134  ldr      w9, [x19, #0xc8]
L0135  cmp      w9, #3
L0136  b.eq     L0217
L0137  ldr      w9, [x8, #0x40]
L0138  cmp      w9, #1
L0139  b.lt     L0180
L0140  mov      w22, wzr
L0141  ldr      w9, [x8, #0x40]
L0142  cmp      w22, w9
L0143  b.ge     L0180
L0144  ldr      x0, [x8, #0x38]
L0145  cbz      x0, L0272
L0146  ldr      x2, [x29]
L0147  mov      w1, w22
L0148  bl       ext_00039
L0149  cbz      x0, L0272
L0150  ldr      w8, [x0, #0x18]
L0151  ldr      w9, [x19, #0x80]
L0152  cmp      w8, w9
L0153  b.ne     L0159
L0154  ldr      x1, [x0, #0x10]
L0155  ldr      w2, [x0, #0x1c]
L0156  mov      x0, x19
L0157  bl       LevelMonsterMgr::AddCompensatoryFeather
L0158  b        L0174
L0159  ldr      w9, [x19, #0x7c]
L0160  cmp      w8, w9
L0161  b.ne     L0167
L0162  ldr      x1, [x0, #0x10]
L0163  ldr      w2, [x0, #0x1c]
L0164  mov      x0, x19
L0165  bl       LevelMonsterMgr::AddCompensatoryEgg
L0166  b        L0174
L0167  ldr      w9, [x19, #0x84]
L0168  cmp      w8, w9
L0169  b.ne     L0174
L0170  ldr      x1, [x0, #0x10]
L0171  ldr      w2, [x0, #0x1c]
L0172  mov      x0, x19
L0173  bl       LevelMonsterMgr::AddCompensatoryExtraFeather
L0174  ldr      x8, [x21, #0x50]
L0175  cbz      x8, L0272
L0176  ldr      x8, [x8, #0x80]
L0177  add      w22, w22, #1
L0178  cbnz     x8, L0141
L0179  b        L0272
L0180  adrp     x8, ext_00202
L0181  ldr      x8, [x8, #0xb0]
L0182  ldr      x0, [x8]
L0183  bl       ext_00030
L0184  ldr      x8, [x21, #0x50]
L0185  cbz      x8, L0272
L0186  ldr      x8, [x8, #0x80]
L0187  cbz      x8, L0272
L0188  cbz      x0, L0272
L0189  ldr      w1, [x8, #0x20]
L0190  mov      x2, xzr
L0191  bl       DropItemConfigMgr::GetDropCfg
L0192  cbz      x0, L0217
L0193  mov      x1, x0
L0194  ldr      x0, [x19, #0xb0]
L0195  cbz      x0, L0272
L0196  adrp     x9, ext_00202
L0197  ldr      w10, [x0, #0x1c]
L0198  ldr      x8, [x0, #0x10]
L0199  ldr      x9, [x9, #0xc38]
L0200  add      w10, w10, #1
L0201  ldr      x9, [x9]
L0202  str      w10, [x0, #0x1c]
L0203  cbz      x8, L0272
L0204  ldrsw    x10, [x0, #0x18]
L0205  ldr      w11, [x8, #0x18]
L0206  cmp      w10, w11
L0207  b.hs     L0213
L0208  add      w9, w10, #1
L0209  add      x8, x8, x10, lsl #3
L0210  str      w9, [x0, #0x18]
L0211  str      x1, [x8, #0x20]
L0212  b        L0217
L0213  ldr      x8, [x9, #0x20]
L0214  ldr      x8, [x8, #0xc0]
L0215  ldr      x2, [x8, #0x70]
L0216  bl       ext_00075
L0217  ldr      x8, [x21, #0x50]
L0218  cbz      x8, L0272
L0219  ldr      x8, [x8, #0x80]
L0220  cbz      x8, L0272
L0221  ldr      w9, [x8, #0x40]
L0222  str      wzr, [x8, #0x20]
L0223  cmp      w9, #1
L0224  b.lt     L0243
L0225  mov      w22, wzr
L0226  ldr      w9, [x8, #0x40]
L0227  cmp      w22, w9
L0228  b.ge     L0243
L0229  ldr      x0, [x8, #0x38]
L0230  cbz      x0, L0272
L0231  ldr      x2, [x29]
L0232  mov      w1, w22
L0233  bl       ext_00039
L0234  cbz      x0, L0272
L0235  mov      x1, xzr
L0236  bl       MonsterDropData::Reset
L0237  ldr      x8, [x21, #0x50]
L0238  cbz      x8, L0272
L0239  ldr      x8, [x8, #0x80]
L0240  add      w22, w22, #1
L0241  cbnz     x8, L0226
L0242  b        L0272
L0243  str      wzr, [x8, #0x40]
L0244  ldr      x0, [x19, #0x18]
L0245  cbz      x0, L0272
L0246  ldr      x2, [x25]
L0247  mov      x1, x21
L0248  bl       ext_00115
L0249  ldr      x0, [x21, #0xa0]
L0250  cbz      x0, L0272
L0251  ldr      w1, [x19, #0xfc]
L0252  mov      x2, x21
L0253  mov      w3, wzr
L0254  mov      w4, wzr
L0255  mov      w5, wzr
L0256  mov      w6, wzr
L0257  mov      x7, xzr
L0258  sub      w20, w20, #1
L0259  bl       BuffManger::AddBuff
L0260  ldr      x1, [x26]
L0261  mov      x0, x21
L0262  bl       ext_00288
L0263  mov      w1, #0xa
L0264  mov      x0, x21
L0265  mov      x2, xzr
L0266  mov      x3, xzr
L0267  strb     w27, [x21, #0x161]
L0268  bl       ActorEntityEventHelper::SendStateEvent
L0269  ldr      x0, [x19, #0x18]
L0270  add      w20, w20, #1
L0271  cbnz     x0, L0058
L0272  bl       ext_00011
L0273  ldp      x29, x30, [sp, #0x50]
L0274  ldp      x20, x19, [sp, #0x40]
L0275  ldp      x22, x21, [sp, #0x30]
L0276  ldp      x24, x23, [sp, #0x20]
L0277  ldp      x26, x25, [sp, #0x10]
L0278  ldp      x28, x27, [sp], #0x60
L0279  ret

; 102046  LevelMonsterMgr::OnUpdate()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xaae]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0030
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0xba8]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0xbb8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0xc18]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00202
L0020  ldr      x0, [x0, #0xb38]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00202
L0023  ldr      x0, [x0, #0xc20]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00202
L0026  ldr      x0, [x0, #0xb40]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x20, #0xaae]
L0030  ldrb     w8, [x19, #0x40]
L0031  cbz      w8, L0209
L0032  ldr      x0, [x19, #0x20]
L0033  cbz      x0, L0208
L0034  ldr      w1, [x19, #0x50]
L0035  ldr      w9, [x0, #0x18]
L0036  adrp     x23, ext_00001
L0037  ldr      x8, [x19, #0x48]
L0038  ldr      x23, [x23, #0x698]
L0039  cmp      w1, w9
L0040  b.ge     L0105
L0041  cbz      x8, L0049
L0042  ldr      x8, [x8, #0x20]
L0043  cbz      x8, L0049
L0044  ldrb     w8, [x8, #0x50]
L0045  cmp      w8, #2
L0046  b.eq     L0128
L0047  cmp      w8, #4
L0048  b.eq     L0128
L0049  adrp     x8, ext_00202
L0050  ldr      x8, [x8, #0xb40]
L0051  ldr      x2, [x8]
L0052  bl       ext_00039
L0053  ldr      x8, [x19, #0x10]
L0054  cbz      x8, L0208
L0055  ldr      x8, [x8, #0x10]
L0056  cbz      x8, L0208
L0057  mov      x20, x0
L0058  ldr      x0, [x23]
L0059  ldr      x21, [x19, #0x60]
L0060  ldr      x22, [x8, #0x10]
L0061  ldr      w9, [x0, #0xe0]
L0062  cbnz     w9, L0064
L0063  bl       ext_00016
L0064  mov      x0, x21
L0065  mov      x1, x22
L0066  mov      x2, xzr
L0067  bl       FP::op_Addition
L0068  str      x0, [x19, #0x60]
L0069  cbz      x20, L0208
L0070  ldr      x1, [x20, #0x20]
L0071  mov      x2, xzr
L0072  bl       FP::op_GreaterThanOrEqual
L0073  tbz      w0, #0, L0128
L0074  ldrb     w8, [x20, #0x44]
L0075  cmp      w8, #1
L0076  b.ne     L0094
L0077  mov      x0, x19
L0078  bl       LevelMonsterMgr::FreeFrontWaves
L0079  ldr      x8, [x19, #0x10]
L0080  cbz      x8, L0208
L0081  ldr      x8, [x8, #0x10]
L0082  cbz      x8, L0208
L0083  ldr      x0, [x23]
L0084  ldr      x21, [x8, #0x20]
L0085  ldr      x22, [x19, #0x100]
L0086  ldr      w8, [x0, #0xe0]
L0087  cbnz     w8, L0089
L0088  bl       ext_00016
L0089  mov      x0, x21
L0090  mov      x1, x22
L0091  mov      x2, xzr
L0092  bl       FP::op_Addition
L0093  str      x0, [x19, #0x108]
L0094  mov      x0, x19
L0095  mov      x1, x20
L0096  bl       LevelMonsterMgr::CreateWave
L0097  str      x0, [x19, #0x48]
L0098  ldr      w8, [x19, #0x50]
L0099  ldur     d0, [x20, #0x14]
L0100  add      w8, w8, #1
L0101  rev64    v0.2s, v0.2s
L0102  stur     d0, [x19, #0x54]
L0103  str      w8, [x19, #0x50]
L0104  b        L0128
L0105  cbz      x8, L0113
L0106  ldr      x8, [x8, #0x20]
L0107  cbz      x8, L0113
L0108  ldrb     w8, [x8, #0x50]
L0109  cmp      w8, #2
L0110  b.eq     L0128
L0111  cmp      w8, #4
L0112  b.eq     L0128
L0113  ldr      x8, [x19, #0x10]
L0114  cbz      x8, L0208
L0115  ldr      x8, [x8, #0x10]
L0116  cbz      x8, L0208
L0117  ldr      x0, [x23]
L0118  ldr      x20, [x19, #0x60]
L0119  ldr      x21, [x8, #0x10]
L0120  ldr      w9, [x0, #0xe0]
L0121  cbnz     w9, L0123
L0122  bl       ext_00016
L0123  mov      x0, x20
L0124  mov      x1, x21
L0125  mov      x2, xzr
L0126  bl       FP::op_Addition
L0127  str      x0, [x19, #0x60]
L0128  ldr      x8, [x19, #0x10]
L0129  cbz      x8, L0208
L0130  ldr      x8, [x8, #0x10]
L0131  cbz      x8, L0208
L0132  ldr      x0, [x23]
L0133  ldr      x20, [x8, #0x20]
L0134  ldr      x21, [x19, #0x108]
L0135  ldr      w8, [x0, #0xe0]
L0136  cbnz     w8, L0138
L0137  bl       ext_00016
L0138  mov      x0, x20
L0139  mov      x1, x21
L0140  mov      x2, xzr
L0141  bl       FP::op_GreaterThanOrEqual
L0142  tbz      w0, #0, L0178
L0143  ldr      x0, [x23]
L0144  ldr      w8, [x0, #0xe0]
L0145  cbnz     w8, L0148
L0146  bl       ext_00016
L0147  ldr      x0, [x23]
L0148  ldr      x8, [x0, #0xb8]
L0149  ldr      x9, [x8, #8]
L0150  ldr      x8, [x19, #0xb0]
L0151  str      x9, [x19, #0x108]
L0152  cbz      x8, L0208
L0153  ldp      w2, w9, [x8, #0x18]
L0154  add      w9, w9, #1
L0155  cmp      w2, #1
L0156  stp      wzr, w9, [x8, #0x18]
L0157  b.lt     L0162
L0158  ldr      x0, [x8, #0x10]
L0159  mov      w1, wzr
L0160  mov      x3, xzr
L0161  bl       ext_00059
L0162  ldr      x0, [x19, #0x98]
L0163  cbz      x0, L0208
L0164  adrp     x20, ext_00202
L0165  ldr      x20, [x20, #0xba8]
L0166  ldr      x1, [x20]
L0167  bl       ext_00506
L0168  ldr      x0, [x19, #0xa0]
L0169  cbz      x0, L0208
L0170  ldr      x1, [x20]
L0171  bl       ext_00506
L0172  ldr      x0, [x19, #0xa8]
L0173  cbz      x0, L0208
L0174  ldr      x1, [x20]
L0175  bl       ext_00506
L0176  mov      x0, x19
L0177  bl       LevelMonsterMgr::FreeFrontMonsters
L0178  ldr      x0, [x19, #0x30]
L0179  cbz      x0, L0208
L0180  adrp     x22, ext_00202
L0181  ldr      x22, [x22, #0xc20]
L0182  mov      w20, wzr
L0183  ldr      w8, [x0, #0x18]
L0184  cmp      w20, w8
L0185  b.ge     L0209
L0186  ldr      x2, [x22]
L0187  mov      w1, w20
L0188  bl       ext_00039
L0189  cbz      x0, L0208
L0190  ldrb     w8, [x0, #0x12]
L0191  mov      x21, x0
L0192  cbz      w8, L0202
L0193  mov      x0, x19
L0194  mov      x1, x21
L0195  bl       LevelMonsterMgr::FreeWave
L0196  ldr      x8, [x19, #0x48]
L0197  cmp      x21, x8
L0198  b.ne     L0200
L0199  str      xzr, [x19, #0x48]
L0200  sub      w20, w20, #1
L0201  b        L0205
L0202  ldr      x1, [x19, #0x60]
L0203  mov      x0, x21
L0204  bl       LevelWave::OnUpdate
L0205  ldr      x0, [x19, #0x30]
L0206  add      w20, w20, #1
L0207  cbnz     x0, L0183
L0208  bl       ext_00011
L0209  ldp      x19, x30, [sp, #0x20]
L0210  ldp      x21, x20, [sp, #0x10]
L0211  ldp      x23, x22, [sp], #0x30
L0212  ret

; 102047  LevelMonsterMgr::TriggerWaveEvent(time, waveType)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00000
L0004  adrp     x22, ext_00191
L0005  ldrb     w8, [x23, #0xaaf]
L0006  ldr      x22, [x22, #0x9b8]
L0007  mov      w20, w2
L0008  mov      x21, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0xc60]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0x9b8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0xb38]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x23, #0xaaf]
L0022  ldr      w8, [x19, #0x70]
L0023  add      w8, w8, #1
L0024  str      w8, [x19, #0x70]
L0025  ldr      x0, [x22]
L0026  adrp     x22, ext_00202
L0027  ldr      w8, [x0, #0xe0]
L0028  ldr      x22, [x22, #0xc60]
L0029  cbnz     w8, L0031
L0030  bl       ext_00016
L0031  ldr      x1, [x22]
L0032  mov      w0, #0x404
L0033  bl       ext_00258
L0034  cbz      x0, L0056
L0035  ldr      w8, [x19, #0x78]
L0036  mov      x2, x0
L0037  str      w8, [x0, #0x10]
L0038  ldr      w8, [x19, #0x70]
L0039  str      x21, [x0, #0x20]
L0040  str      w20, [x0, #0x28]
L0041  str      w8, [x0, #0x14]
L0042  ldr      x8, [x19, #0x20]
L0043  cbz      x8, L0056
L0044  ldr      w8, [x8, #0x18]
L0045  str      w8, [x2, #0x18]
L0046  ldr      x0, [x19, #0x10]
L0047  cbz      x0, L0056
L0048  ldp      x19, x30, [sp, #0x20]
L0049  ldp      x21, x20, [sp, #0x10]
L0050  mov      w1, #0x404
L0051  mov      w3, #1
L0052  mov      w4, wzr
L0053  mov      x5, xzr
L0054  ldp      x23, x22, [sp], #0x30
L0055  b        Entity::SendVisualEvent
L0056  bl       ext_00011

; 102048  LevelMonsterMgr::TriggerSkillEvent(actror, skill)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xab0]
L0005  mov      w19, w2
L0006  mov      x20, x1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00202
L0010  ldr      x0, [x0, #0xc18]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0xc20]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x22, #0xab0]
L0017  ldr      x0, [x21, #0x30]
L0018  cbz      x0, L0035
L0019  adrp     x23, ext_00202
L0020  ldr      x23, [x23, #0xc20]
L0021  mov      w22, wzr
L0022  ldr      w8, [x0, #0x18]
L0023  cmp      w22, w8
L0024  b.ge     L0036
L0025  ldr      x2, [x23]
L0026  mov      w1, w22
L0027  bl       ext_00039
L0028  cbz      x0, L0035
L0029  mov      x1, x20
L0030  mov      w2, w19
L0031  bl       LevelWave::TriggerSkillEvent
L0032  ldr      x0, [x21, #0x30]
L0033  add      w22, w22, #1
L0034  cbnz     x0, L0022
L0035  bl       ext_00011
L0036  ldp      x19, x30, [sp, #0x20]
L0037  ldp      x21, x20, [sp, #0x10]
L0038  ldp      x23, x22, [sp], #0x30
L0039  ret

; 102049  LevelMonsterMgr::GetCurIntroduceMonsterID()
L0000  ldr      w0, [x0, #0x94]
L0001  ret

; 102050  LevelMonsterMgr::AddCompensatoryFeather(playerID, addNum)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xab1]
L0005  mov      w20, w2
L0006  mov      x19, x1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00202
L0010  ldr      x0, [x0, #0xc40]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0xc48]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x22, #0xab1]
L0017  str      wzr, [sp, #0xc]
L0018  ldr      x0, [x21, #0xa0]
L0019  cbz      x0, L0047
L0020  adrp     x8, ext_00202
L0021  ldr      x8, [x8, #0xc40]
L0022  adrp     x22, ext_00202
L0023  add      x2, sp, #0xc
L0024  mov      x1, x19
L0025  ldr      x3, [x8]
L0026  ldr      x22, [x22, #0xc48]
L0027  bl       ext_00508
L0028  tbz      w0, #0, L0037
L0029  ldr      w8, [sp, #0xc]
L0030  add      w2, w8, w20
L0031  str      w2, [sp, #0xc]
L0032  ldr      x0, [x21, #0xa0]
L0033  cbz      x0, L0047
L0034  ldr      x3, [x22]
L0035  mov      x1, x19
L0036  b        L0042
L0037  ldr      x0, [x21, #0xa0]
L0038  cbz      x0, L0047
L0039  ldr      x3, [x22]
L0040  mov      x1, x19
L0041  mov      w2, w20
L0042  bl       ext_00509
L0043  ldp      x19, x30, [sp, #0x20]
L0044  ldp      x21, x20, [sp, #0x10]
L0045  ldr      x22, [sp], #0x30
L0046  ret
L0047  bl       ext_00011

; 102051  LevelMonsterMgr::AddCompensatoryExtraFeather(playerID, addNum)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xab2]
L0005  mov      w20, w2
L0006  mov      x19, x1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00202
L0010  ldr      x0, [x0, #0xc40]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0xc48]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x22, #0xab2]
L0017  str      wzr, [sp, #0xc]
L0018  ldr      x0, [x21, #0xa8]
L0019  cbz      x0, L0047
L0020  adrp     x8, ext_00202
L0021  ldr      x8, [x8, #0xc40]
L0022  adrp     x22, ext_00202
L0023  add      x2, sp, #0xc
L0024  mov      x1, x19
L0025  ldr      x3, [x8]
L0026  ldr      x22, [x22, #0xc48]
L0027  bl       ext_00508
L0028  tbz      w0, #0, L0037
L0029  ldr      w8, [sp, #0xc]
L0030  add      w2, w8, w20
L0031  str      w2, [sp, #0xc]
L0032  ldr      x0, [x21, #0xa8]
L0033  cbz      x0, L0047
L0034  ldr      x3, [x22]
L0035  mov      x1, x19
L0036  b        L0042
L0037  ldr      x0, [x21, #0xa8]
L0038  cbz      x0, L0047
L0039  ldr      x3, [x22]
L0040  mov      x1, x19
L0041  mov      w2, w20
L0042  bl       ext_00509
L0043  ldp      x19, x30, [sp, #0x20]
L0044  ldp      x21, x20, [sp, #0x10]
L0045  ldr      x22, [sp], #0x30
L0046  ret
L0047  bl       ext_00011

; 102052  LevelMonsterMgr::AddCompensatoryEgg(playerID, addNum)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xab3]
L0005  mov      w20, w2
L0006  mov      x19, x1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00202
L0010  ldr      x0, [x0, #0xc40]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0xc48]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x22, #0xab3]
L0017  str      wzr, [sp, #0xc]
L0018  ldr      x0, [x21, #0x98]
L0019  cbz      x0, L0046
L0020  adrp     x8, ext_00202
L0021  ldr      x8, [x8, #0xc40]
L0022  adrp     x22, ext_00202
L0023  add      x2, sp, #0xc
L0024  mov      x1, x19
L0025  ldr      x3, [x8]
L0026  ldr      x22, [x22, #0xc48]
L0027  bl       ext_00508
L0028  tbz      w0, #0, L0036
L0029  ldr      w8, [sp, #0xc]
L0030  add      w2, w8, w20
L0031  str      w2, [sp, #0xc]
L0032  ldr      x0, [x21, #0x98]
L0033  cbz      x0, L0046
L0034  ldr      x3, [x22]
L0035  b        L0040
L0036  ldr      x0, [x21, #0x98]
L0037  cbz      x0, L0046
L0038  ldr      x3, [x22]
L0039  bic      w2, w20, w20, asr #31
L0040  mov      x1, x19
L0041  bl       ext_00509
L0042  ldp      x19, x30, [sp, #0x20]
L0043  ldp      x21, x20, [sp, #0x10]
L0044  ldr      x22, [sp], #0x30
L0045  ret
L0046  bl       ext_00011

; 102053  LevelMonsterMgr::GetNeedCompensatoryEggByPlayerID(playerID)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xab4]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0xc40]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xab4]
L0013  str      wzr, [sp, #0xc]
L0014  ldr      x0, [x20, #0x98]
L0015  cbz      x0, L0029
L0016  adrp     x8, ext_00202
L0017  ldr      x8, [x8, #0xc40]
L0018  add      x2, sp, #0xc
L0019  mov      x1, x19
L0020  ldr      x3, [x8]
L0021  bl       ext_00508
L0022  ldr      w8, [sp, #0xc]
L0023  ldp      x19, x30, [sp, #0x20]
L0024  ldp      x21, x20, [sp, #0x10]
L0025  tst      w0, #1
L0026  csel     w0, w8, wzr, ne
L0027  add      sp, sp, #0x30
L0028  ret
L0029  bl       ext_00011

; 102054  LevelMonsterMgr::GetNeedCompensatoryFeatherByPlayerID(playerID)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xab5]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0xc40]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xab5]
L0013  str      wzr, [sp, #0xc]
L0014  ldr      x0, [x20, #0xa0]
L0015  cbz      x0, L0029
L0016  adrp     x8, ext_00202
L0017  ldr      x8, [x8, #0xc40]
L0018  add      x2, sp, #0xc
L0019  mov      x1, x19
L0020  ldr      x3, [x8]
L0021  bl       ext_00508
L0022  ldr      w8, [sp, #0xc]
L0023  ldp      x19, x30, [sp, #0x20]
L0024  ldp      x21, x20, [sp, #0x10]
L0025  tst      w0, #1
L0026  csel     w0, w8, wzr, ne
L0027  add      sp, sp, #0x30
L0028  ret
L0029  bl       ext_00011

; 102055  LevelMonsterMgr::GetNeedCompensatoryExtraFeatherByPlayerID(playerID)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xab6]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0xc40]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xab6]
L0013  str      wzr, [sp, #0xc]
L0014  ldr      x0, [x20, #0xa8]
L0015  cbz      x0, L0029
L0016  adrp     x8, ext_00202
L0017  ldr      x8, [x8, #0xc40]
L0018  add      x2, sp, #0xc
L0019  mov      x1, x19
L0020  ldr      x3, [x8]
L0021  bl       ext_00508
L0022  ldr      w8, [sp, #0xc]
L0023  ldp      x19, x30, [sp, #0x20]
L0024  ldp      x21, x20, [sp, #0x10]
L0025  tst      w0, #1
L0026  csel     w0, w8, wzr, ne
L0027  add      sp, sp, #0x30
L0028  ret
L0029  bl       ext_00011

; 102056  LevelMonsterMgr::GetWaveConfigByID(waveID)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xab7]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0xb38]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0xb40]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xab7]
L0016  ldr      x0, [x20, #0x20]
L0017  cbz      x0, L0035
L0018  adrp     x22, ext_00202
L0019  ldr      x22, [x22, #0xb40]
L0020  mov      w21, wzr
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w21, w8
L0023  b.ge     L0035
L0024  ldr      x2, [x22]
L0025  mov      w1, w21
L0026  bl       ext_00039
L0027  cbz      x0, L0048
L0028  ldr      w8, [x0, #0x18]
L0029  cmp      w8, w19
L0030  b.eq     L0040
L0031  ldr      x0, [x20, #0x20]
L0032  add      w21, w21, #1
L0033  cbnz     x0, L0021
L0034  b        L0048
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  mov      x0, xzr
L0038  ldr      x22, [sp], #0x30
L0039  ret
L0040  ldr      x0, [x20, #0x20]
L0041  cbz      x0, L0048
L0042  ldr      x2, [x22]
L0043  mov      w1, w21
L0044  ldp      x19, x30, [sp, #0x20]
L0045  ldp      x21, x20, [sp, #0x10]
L0046  ldr      x22, [sp], #0x30
L0047  b        ext_00039
L0048  bl       ext_00011

; 102057  LevelMonsterMgr::AddFinishWaveRecord(waveID)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xab8]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xa58]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xab8]
L0012  ldr      x0, [x20, #0xc0]
L0013  cbz      x0, L0040
L0014  adrp     x9, ext_00001
L0015  ldr      x9, [x9, #0xa58]
L0016  ldr      w10, [x0, #0x1c]
L0017  ldr      x8, [x0, #0x10]
L0018  ldr      x9, [x9]
L0019  add      w10, w10, #1
L0020  str      w10, [x0, #0x1c]
L0021  cbz      x8, L0040
L0022  ldrsw    x10, [x0, #0x18]
L0023  ldr      w11, [x8, #0x18]
L0024  cmp      w10, w11
L0025  b.hs     L0033
L0026  add      w9, w10, #1
L0027  add      x8, x8, x10, lsl #2
L0028  str      w9, [x0, #0x18]
L0029  str      w19, [x8, #0x20]
L0030  ldp      x19, x30, [sp, #0x10]
L0031  ldp      x21, x20, [sp], #0x20
L0032  ret
L0033  ldr      x8, [x9, #0x20]
L0034  mov      w1, w19
L0035  ldp      x19, x30, [sp, #0x10]
L0036  ldr      x8, [x8, #0xc0]
L0037  ldr      x2, [x8, #0x70]
L0038  ldp      x21, x20, [sp], #0x20
L0039  b        ext_00037
L0040  bl       ext_00011

; 102058  LevelMonsterMgr::isWaveFinish(waveID)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xab9]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0x458]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xab9]
L0012  ldr      x0, [x20, #0xc0]
L0013  cbz      x0, L0021
L0014  adrp     x8, ext_00202
L0015  ldr      x8, [x8, #0x458]
L0016  mov      w1, w19
L0017  ldp      x19, x30, [sp, #0x10]
L0018  ldr      x2, [x8]
L0019  ldp      x21, x20, [sp], #0x20
L0020  b        ext_00237
L0021  bl       ext_00011

; 102059  LevelMonsterMgr::isWaveCreate(waveID)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xaba]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0x458]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xaba]
L0012  ldr      x0, [x20, #0xb8]
L0013  cbz      x0, L0021
L0014  adrp     x8, ext_00202
L0015  ldr      x8, [x8, #0x458]
L0016  mov      w1, w19
L0017  ldp      x19, x30, [sp, #0x10]
L0018  ldr      x2, [x8]
L0019  ldp      x21, x20, [sp], #0x20
L0020  b        ext_00237
L0021  bl       ext_00011
