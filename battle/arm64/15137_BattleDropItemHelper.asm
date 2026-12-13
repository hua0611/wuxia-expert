; 101917  BattleDropItemHelper::GetRandomDropItemParam(logic, libID, itemCnt, getWeight)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x26, ext_00000
L0007  adrp     x27, ext_00202
L0008  adrp     x20, ext_00202
L0009  adrp     x25, ext_00202
L0010  ldrb     w8, [x26, #0xa6c]
L0011  ldr      x27, [x27, #0x9c0]
L0012  ldr      x20, [x20, #0x9c8]
L0013  ldr      x25, [x25, #0xb0]
L0014  mov      x19, x4
L0015  mov      w21, w3
L0016  mov      w24, w2
L0017  mov      x23, x1
L0018  mov      x22, x0
L0019  tbnz     w8, #0, L0061
L0020  adrp     x0, ext_00202
L0021  ldr      x0, [x0, #0xb0]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00202
L0024  ldr      x0, [x0, #0x9d0]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00202
L0027  ldr      x0, [x0, #0x9d8]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00202
L0030  ldr      x0, [x0, #0x9e0]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00202
L0033  ldr      x0, [x0, #0x9e8]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00202
L0036  ldr      x0, [x0, #0x9c8]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00202
L0039  ldr      x0, [x0, #0x9f0]
L0040  bl       ext_00002
L0041  adrp     x0, ext_00202
L0042  ldr      x0, [x0, #0x9f8]
L0043  bl       ext_00002
L0044  adrp     x0, ext_00202
L0045  ldr      x0, [x0, #0x9c0]
L0046  bl       ext_00002
L0047  adrp     x0, ext_00202
L0048  ldr      x0, [x0, #0xa00]
L0049  bl       ext_00002
L0050  adrp     x0, ext_00137
L0051  ldr      x0, [x0, #0x458]
L0052  bl       ext_00002
L0053  adrp     x0, ext_00202
L0054  ldr      x0, [x0, #0xa08]
L0055  bl       ext_00002
L0056  adrp     x0, ext_00202
L0057  ldr      x0, [x0, #0xa10]
L0058  bl       ext_00002
L0059  mov      w8, #1
L0060  strb     w8, [x26, #0xa6c]
L0061  ldr      x0, [x27]
L0062  bl       ext_00004
L0063  ldr      x1, [x20]
L0064  mov      x20, x0
L0065  bl       ext_00055
L0066  ldr      x0, [x25]
L0067  bl       ext_00030
L0068  cbz      x0, L0234
L0069  mov      w1, w24
L0070  mov      x2, xzr
L0071  bl       DropItemConfigMgr::GetDropItemLibCfgs
L0072  ldr      x8, [x22, #0x10]
L0073  cbz      x8, L0234
L0074  ldp      w2, w9, [x8, #0x18]
L0075  mov      x25, x0
L0076  add      w9, w9, #1
L0077  cmp      w2, #1
L0078  stp      wzr, w9, [x8, #0x18]
L0079  b.lt     L0084
L0080  ldr      x0, [x8, #0x10]
L0081  mov      w1, wzr
L0082  mov      x3, xzr
L0083  bl       ext_00059
L0084  mov      x24, x22
L0085  ldr      x8, [x24, #0x18]!
L0086  cbz      x8, L0234
L0087  ldp      w2, w9, [x8, #0x18]
L0088  add      w9, w9, #1
L0089  cmp      w2, #1
L0090  stp      wzr, w9, [x8, #0x18]
L0091  b.lt     L0096
L0092  ldr      x0, [x8, #0x10]
L0093  mov      w1, wzr
L0094  mov      x3, xzr
L0095  bl       ext_00059
L0096  cbz      x25, L0234
L0097  ldr      w8, [x25, #0x18]
L0098  cmp      w8, #1
L0099  b.lt     L0165
L0100  adrp     x28, ext_00202
L0101  adrp     x29, ext_00202
L0102  ldr      x28, [x28, #0x9f8]
L0103  ldr      x29, [x29, #0x9e0]
L0104  mov      w26, wzr
L0105  ldr      x2, [x28]
L0106  mov      x0, x25
L0107  mov      w1, w26
L0108  bl       ext_00039
L0109  cbz      x0, L0234
L0110  ldrb     w8, [x0, #0x18]
L0111  mov      x1, x0
L0112  cmp      w8, #1
L0113  b.eq     L0131
L0114  cmp      w8, #2
L0115  b.ne     L0161
L0116  cbz      x20, L0234
L0117  ldr      w10, [x20, #0x1c]
L0118  ldr      x8, [x20, #0x10]
L0119  ldr      x9, [x29]
L0120  add      w10, w10, #1
L0121  str      w10, [x20, #0x1c]
L0122  cbz      x8, L0234
L0123  ldrsw    x10, [x20, #0x18]
L0124  ldr      w11, [x8, #0x18]
L0125  cmp      w10, w11
L0126  b.hs     L0153
L0127  add      w9, w10, #1
L0128  add      x8, x8, x10, lsl #3
L0129  str      w9, [x20, #0x18]
L0130  b        L0151
L0131  ldr      x2, [x28]
L0132  ldr      x27, [x22, #0x10]
L0133  mov      x0, x25
L0134  mov      w1, w26
L0135  bl       ext_00039
L0136  cbz      x27, L0234
L0137  ldr      w10, [x27, #0x1c]
L0138  ldr      x8, [x27, #0x10]
L0139  ldr      x9, [x29]
L0140  add      w10, w10, #1
L0141  str      w10, [x27, #0x1c]
L0142  cbz      x8, L0234
L0143  ldrsw    x10, [x27, #0x18]
L0144  ldr      w11, [x8, #0x18]
L0145  mov      x1, x0
L0146  cmp      w10, w11
L0147  b.hs     L0156
L0148  add      w9, w10, #1
L0149  add      x8, x8, x10, lsl #3
L0150  str      w9, [x27, #0x18]
L0151  str      x1, [x8, #0x20]
L0152  b        L0161
L0153  ldr      x8, [x9, #0x20]
L0154  mov      x0, x20
L0155  b        L0158
L0156  ldr      x8, [x9, #0x20]
L0157  mov      x0, x27
L0158  ldr      x8, [x8, #0xc0]
L0159  ldr      x2, [x8, #0x70]
L0160  bl       ext_00075
L0161  ldr      w8, [x25, #0x18]
L0162  add      w26, w26, #1
L0163  cmp      w26, w8
L0164  b.lt     L0105
L0165  cbz      x20, L0234
L0166  cbz      x23, L0234
L0167  adrp     x27, ext_00202
L0168  ldr      x27, [x27, #0xa10]
L0169  ldr      w8, [x20, #0x18]
L0170  ldr      x23, [x23, #0x10]
L0171  ldr      x22, [x22, #0x10]
L0172  ldr      x0, [x27]
L0173  sub      w21, w21, w8
L0174  ldr      w9, [x0, #0xe0]
L0175  cbnz     w9, L0178
L0176  bl       ext_00016
L0177  ldr      x0, [x27]
L0178  ldr      x8, [x0, #0xb8]
L0179  adrp     x28, ext_00137
L0180  bic      w21, w21, w21, asr #31
L0181  ldr      x25, [x8, #8]
L0182  ldr      x28, [x28, #0x458]
L0183  cbnz     x25, L0204
L0184  adrp     x29, ext_00202
L0185  adrp     x25, ext_00202
L0186  ldr      w8, [x0, #0xe0]
L0187  ldr      x29, [x29, #0x9d0]
L0188  ldr      x25, [x25, #0xa08]
L0189  cbnz     w8, L0192
L0190  bl       ext_00016
L0191  ldr      x0, [x27]
L0192  ldr      x8, [x0, #0xb8]
L0193  ldr      x0, [x29]
L0194  ldr      x26, [x8]
L0195  bl       ext_00004
L0196  ldr      x2, [x25]
L0197  mov      x1, x26
L0198  mov      x3, xzr
L0199  mov      x25, x0
L0200  bl       ext_00491
L0201  ldr      x8, [x27]
L0202  ldr      x8, [x8, #0xb8]
L0203  str      x25, [x8, #8]
L0204  ldr      x0, [x28]
L0205  adrp     x26, ext_00202
L0206  ldr      w8, [x0, #0xe0]
L0207  ldr      x26, [x26, #0xa00]
L0208  cbnz     w8, L0210
L0209  bl       ext_00016
L0210  ldr      x7, [x26]
L0211  mov      w6, #1
L0212  mov      x0, x23
L0213  mov      x1, x22
L0214  mov      w2, w21
L0215  mov      x3, x19
L0216  mov      x4, x25
L0217  mov      x5, x24
L0218  bl       ext_00492
L0219  tbz      w0, #0, L0226
L0220  adrp     x8, ext_00202
L0221  ldr      x8, [x8, #0x9d8]
L0222  ldr      x1, [x24]
L0223  mov      x0, x20
L0224  ldr      x2, [x8]
L0225  bl       ext_00155
L0226  mov      x0, x20
L0227  ldp      x29, x30, [sp, #0x50]
L0228  ldp      x20, x19, [sp, #0x40]
L0229  ldp      x22, x21, [sp, #0x30]
L0230  ldp      x24, x23, [sp, #0x20]
L0231  ldp      x26, x25, [sp, #0x10]
L0232  ldp      x28, x27, [sp], #0x60
L0233  ret
L0234  bl       ext_00011

; 101918  BattleDropItemHelper::CreateDropItemEntityByType(context, funcType)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xa6d]
L0004  mov      w20, w2
L0005  mov      x19, x1
L0006  tbnz     w8, #0, L0024
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0xa18]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0xa20]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0x750]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0xa28]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00202
L0020  ldr      x0, [x0, #0xa30]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x21, #0xa6d]
L0024  sub      w8, w20, #1
L0025  cmp      w8, #3
L0026  b.hi     L0036
L0027  adrp     x9, ext_00114
L0028  add      x9, x9, #0x825
L0029  adr      x10, L0033
L0030  ldrb     w11, [x9, x8]
L0031  add      x10, x10, x11, lsl #2
L0032  br       x10
L0033  adrp     x8, ext_00202
L0034  ldr      x8, [x8, #0xa28]
L0035  b        L0044
L0036  adrp     x8, ext_00202
L0037  ldr      x8, [x8, #0xa30]
L0038  b        L0044
L0039  adrp     x8, ext_00202
L0040  ldr      x8, [x8, #0xa20]
L0041  b        L0052
L0042  adrp     x8, ext_00202
L0043  ldr      x8, [x8, #0x750]
L0044  ldr      x0, [x8]
L0045  bl       ext_00004
L0046  mov      x1, x19
L0047  mov      x20, x0
L0048  bl       DropItemEntity::.ctor
L0049  b        L0057
L0050  adrp     x8, ext_00202
L0051  ldr      x8, [x8, #0xa18]
L0052  ldr      x0, [x8]
L0053  bl       ext_00004
L0054  mov      x1, x19
L0055  mov      x20, x0
L0056  bl       DropBootyItemEntity::.ctor
L0057  ldp      x19, x30, [sp, #0x10]
L0058  mov      x0, x20
L0059  ldp      x21, x20, [sp], #0x20
L0060  ret

; 101919  BattleDropItemHelper::RandomBooty(context, level, bootyId)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x21, ext_00000
L0007  adrp     x24, ext_00202
L0008  ldrb     w8, [x21, #0xa6e]
L0009  ldr      x24, [x24, #0xa38]
L0010  mov      w22, w3
L0011  mov      w20, w2
L0012  mov      x19, x1
L0013  mov      x23, x0
L0014  tbnz     w8, #0, L0062
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0xa40]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x698]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00202
L0022  ldr      x0, [x0, #0xb0]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00202
L0025  ldr      x0, [x0, #0xa48]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00202
L0028  ldr      x0, [x0, #0xa50]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00202
L0031  ldr      x0, [x0, #0xa58]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00202
L0034  ldr      x0, [x0, #0x410]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00202
L0037  ldr      x0, [x0, #0x338]
L0038  bl       ext_00002
L0039  adrp     x0, ext_00202
L0040  ldr      x0, [x0, #0x418]
L0041  bl       ext_00002
L0042  adrp     x0, ext_00202
L0043  ldr      x0, [x0, #0x7a0]
L0044  bl       ext_00002
L0045  adrp     x0, ext_00202
L0046  ldr      x0, [x0, #0x330]
L0047  bl       ext_00002
L0048  adrp     x0, ext_00202
L0049  ldr      x0, [x0, #0xa60]
L0050  bl       ext_00002
L0051  adrp     x0, ext_00202
L0052  ldr      x0, [x0, #0xa38]
L0053  bl       ext_00002
L0054  adrp     x0, ext_00202
L0055  ldr      x0, [x0, #0xa68]
L0056  bl       ext_00002
L0057  adrp     x0, ext_00202
L0058  ldr      x0, [x0, #0xa70]
L0059  bl       ext_00002
L0060  mov      w8, #1
L0061  strb     w8, [x21, #0xa6e]
L0062  ldr      x0, [x24]
L0063  bl       ext_00004
L0064  mov      x1, xzr
L0065  mov      x21, x0
L0066  bl       ext_00015
L0067  cbz      x21, L0252
L0068  adrp     x8, ext_00202
L0069  ldr      x8, [x8, #0x330]
L0070  str      w20, [x21, #0x10]
L0071  adrp     x20, ext_00202
L0072  adrp     x27, ext_00202
L0073  ldr      x0, [x8]
L0074  ldr      x20, [x20, #0x338]
L0075  ldr      x27, [x27, #0xb0]
L0076  bl       ext_00004
L0077  ldr      x1, [x20]
L0078  mov      x20, x0
L0079  bl       ext_00055
L0080  ldr      x0, [x27]
L0081  bl       ext_00030
L0082  cbz      x0, L0252
L0083  mov      w1, w22
L0084  mov      x2, xzr
L0085  bl       DropItemConfigMgr::GetBootyConfigByBootyID
L0086  cbz      x0, L0244
L0087  ldr      w8, [x0, #0x18]
L0088  mov      x22, x0
L0089  cmp      w8, #1
L0090  b.lt     L0244
L0091  adrp     x28, ext_00202
L0092  ldr      x28, [x28, #0x7a0]
L0093  mov      x0, x22
L0094  mov      w1, wzr
L0095  ldr      x2, [x28]
L0096  bl       ext_00039
L0097  cbz      x0, L0252
L0098  adrp     x8, ext_00202
L0099  ldr      x8, [x8, #0xa70]
L0100  ldrb     w25, [x0, #0x14]
L0101  ldr      x0, [x8]
L0102  bl       ext_00004
L0103  mov      x1, xzr
L0104  mov      x24, x0
L0105  bl       ext_00015
L0106  cmp      w25, #1
L0107  b.ne     L0192
L0108  ldr      w8, [x22, #0x18]
L0109  cmp      w8, #1
L0110  b.lt     L0244
L0111  adrp     x29, ext_00001
L0112  ldr      x29, [x29, #0x698]
L0113  mov      w23, wzr
L0114  ldr      x2, [x28]
L0115  mov      x0, x22
L0116  mov      w1, w23
L0117  bl       ext_00039
L0118  cbz      x0, L0252
L0119  ldrh     w8, [x0, #0x1e]
L0120  mov      x24, x0
L0121  cbz      w8, L0125
L0122  ldr      w9, [x21, #0x10]
L0123  cmp      w9, w8
L0124  b.lt     L0187
L0125  ldrh     w8, [x24, #0x20]
L0126  cbz      w8, L0130
L0127  ldr      w9, [x21, #0x10]
L0128  cmp      w9, w8
L0129  b.gt     L0187
L0130  cbz      x19, L0252
L0131  ldr      x0, [x29]
L0132  ldr      x25, [x19, #0x30]
L0133  ldr      w8, [x0, #0xe0]
L0134  cbnz     w8, L0136
L0135  bl       ext_00016
L0136  mov      w0, wzr
L0137  mov      x1, xzr
L0138  bl       FP::op_Implicit
L0139  ldr      x8, [x27]
L0140  mov      x26, x0
L0141  mov      x0, x8
L0142  bl       ext_00030
L0143  cbz      x0, L0252
L0144  ldr      w0, [x0, #0x28]
L0145  mov      x1, xzr
L0146  bl       FP::op_Implicit
L0147  cbz      x25, L0252
L0148  mov      x2, x0
L0149  mov      x0, x25
L0150  mov      x1, x26
L0151  mov      x3, xzr
L0152  bl       TSRandom::Next
L0153  ldrh     w8, [x24, #0x1c]
L0154  mov      x25, x0
L0155  mov      x1, xzr
L0156  mov      w0, w8
L0157  bl       FP::op_Implicit
L0158  mov      x1, x0
L0159  mov      x0, x25
L0160  mov      x2, xzr
L0161  bl       FP::op_LessThan
L0162  tbz      w0, #0, L0187
L0163  cbz      x20, L0252
L0164  adrp     x9, ext_00202
L0165  ldr      w10, [x20, #0x1c]
L0166  ldr      x8, [x20, #0x10]
L0167  ldr      x9, [x9, #0x410]
L0168  add      w10, w10, #1
L0169  ldr      x9, [x9]
L0170  str      w10, [x20, #0x1c]
L0171  cbz      x8, L0252
L0172  ldrsw    x10, [x20, #0x18]
L0173  ldr      w11, [x8, #0x18]
L0174  cmp      w10, w11
L0175  b.hs     L0181
L0176  add      w9, w10, #1
L0177  add      x8, x8, x10, lsl #3
L0178  str      w9, [x20, #0x18]
L0179  str      x24, [x8, #0x20]
L0180  b        L0187
L0181  ldr      x8, [x9, #0x20]
L0182  mov      x0, x20
L0183  mov      x1, x24
L0184  ldr      x8, [x8, #0xc0]
L0185  ldr      x2, [x8, #0x70]
L0186  bl       ext_00075
L0187  ldr      w8, [x22, #0x18]
L0188  add      w23, w23, #1
L0189  cmp      w23, w8
L0190  b.lt     L0114
L0191  b        L0244
L0192  and      w8, w25, #0xfe
L0193  cmp      w8, #2
L0194  b.ne     L0244
L0195  cbz      x24, L0252
L0196  cmp      w25, #2
L0197  cset     w8, eq
L0198  strb     w8, [x24, #0x10]
L0199  ldr      x2, [x28]
L0200  mov      x0, x22
L0201  mov      w1, wzr
L0202  bl       ext_00039
L0203  cbz      x0, L0252
L0204  adrp     x8, ext_00202
L0205  ldr      x8, [x8, #0xa50]
L0206  adrp     x26, ext_00202
L0207  ldr      x26, [x26, #0xa60]
L0208  ldr      w25, [x0, #0x18]
L0209  ldr      x0, [x8]
L0210  adrp     x27, ext_00202
L0211  adrp     x28, ext_00202
L0212  adrp     x29, ext_00202
L0213  ldr      x27, [x27, #0xa48]
L0214  ldr      x28, [x28, #0xa68]
L0215  ldr      x29, [x29, #0xa40]
L0216  bl       ext_00004
L0217  ldr      x2, [x26]
L0218  mov      x1, x21
L0219  mov      x3, xzr
L0220  mov      x26, x0
L0221  bl       ext_00490
L0222  ldr      x0, [x27]
L0223  bl       ext_00004
L0224  ldr      x2, [x28]
L0225  mov      x1, x24
L0226  mov      x3, xzr
L0227  mov      x21, x0
L0228  bl       ext_00491
L0229  ldr      x6, [x29]
L0230  mov      x0, x23
L0231  mov      x1, x19
L0232  mov      x2, x22
L0233  mov      w3, w25
L0234  mov      x4, x26
L0235  mov      x5, x21
L0236  bl       ext_00504
L0237  cbz      x20, L0252
L0238  adrp     x8, ext_00202
L0239  ldr      x8, [x8, #0xa58]
L0240  mov      x1, x0
L0241  mov      x0, x20
L0242  ldr      x2, [x8]
L0243  bl       ext_00155
L0244  mov      x0, x20
L0245  ldp      x29, x30, [sp, #0x50]
L0246  ldp      x20, x19, [sp, #0x40]
L0247  ldp      x22, x21, [sp, #0x30]
L0248  ldp      x24, x23, [sp, #0x20]
L0249  ldp      x26, x25, [sp, #0x10]
L0250  ldp      x28, x27, [sp], #0x60
L0251  ret
L0252  bl       ext_00011

; 101920  BattleDropItemHelper::CheckBootyItem(context, level, bootyList)
L0000  sub      sp, sp, #0x70
L0001  stp      x28, x27, [sp, #0x10]
L0002  stp      x26, x25, [sp, #0x20]
L0003  stp      x24, x23, [sp, #0x30]
L0004  stp      x22, x21, [sp, #0x40]
L0005  stp      x20, x19, [sp, #0x50]
L0006  stp      x29, x30, [sp, #0x60]
L0007  adrp     x23, ext_00000
L0008  ldrb     w8, [x23, #0xa6f]
L0009  mov      x19, x3
L0010  mov      w20, w2
L0011  mov      x21, x1
L0012  mov      x22, x0
L0013  tbnz     w8, #0, L0031
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0xa78]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0xa58]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00202
L0021  ldr      x0, [x0, #0xa80]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00202
L0024  ldr      x0, [x0, #0x418]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00202
L0027  ldr      x0, [x0, #0x7a0]
L0028  bl       ext_00002
L0029  mov      w8, #1
L0030  strb     w8, [x23, #0xa6f]
L0031  str      xzr, [sp, #8]
L0032  ldr      x0, [x19]
L0033  cbz      x0, L0107
L0034  ldr      w8, [x0, #0x18]
L0035  subs     w23, w8, #1
L0036  b.mi     L0107
L0037  adrp     x28, ext_00202
L0038  adrp     x26, ext_00202
L0039  adrp     x29, ext_00202
L0040  ldr      x28, [x28, #0x7a0]
L0041  ldr      x26, [x26, #0xa78]
L0042  ldr      x29, [x29, #0xa58]
L0043  cbz      x0, L0115
L0044  ldr      x2, [x28]
L0045  mov      w1, w23
L0046  bl       ext_00039
L0047  ldr      x8, [x26]
L0048  mov      x24, x0
L0049  mov      x0, x8
L0050  bl       ext_00030
L0051  cbz      x24, L0115
L0052  cbz      x0, L0115
L0053  ldr      w1, [x24, #0x24]
L0054  mov      x2, xzr
L0055  bl       ItemConfigMgr::GetGoodsConfig
L0056  cbz      x0, L0104
L0057  ldr      x8, [x0, #0x20]
L0058  mov      x25, x0
L0059  cbz      x8, L0115
L0060  ldrb     w9, [x8, #0x10]
L0061  cmp      w9, #2
L0062  b.ne     L0104
L0063  ldr      w9, [x24, #0x28]
L0064  cmp      w9, #1
L0065  b.lt     L0095
L0066  mov      w27, wzr
L0067  ldr      x8, [x8, #0x18]
L0068  cbz      x8, L0115
L0069  ldr      w9, [x8, #0x18]
L0070  cbz      w9, L0116
L0071  ldr      w3, [x8, #0x20]
L0072  mov      x0, x22
L0073  mov      x1, x21
L0074  mov      w2, w20
L0075  bl       BattleDropItemHelper::RandomBooty
L0076  mov      x26, x0
L0077  str      x0, [sp, #8]
L0078  add      x3, sp, #8
L0079  mov      x0, x22
L0080  mov      x1, x21
L0081  mov      w2, w20
L0082  bl       L0000
L0083  ldr      x0, [x19]
L0084  cbz      x0, L0115
L0085  ldr      x2, [x29]
L0086  mov      x1, x26
L0087  bl       ext_00155
L0088  ldr      w8, [x24, #0x28]
L0089  add      w27, w27, #1
L0090  cmp      w27, w8
L0091  b.ge     L0095
L0092  ldr      x8, [x25, #0x20]
L0093  cbnz     x8, L0067
L0094  b        L0115
L0095  ldr      x0, [x19]
L0096  cbz      x0, L0115
L0097  adrp     x8, ext_00202
L0098  ldr      x8, [x8, #0xa80]
L0099  mov      w1, w23
L0100  ldr      x2, [x8]
L0101  bl       ext_00086
L0102  adrp     x26, ext_00202
L0103  ldr      x26, [x26, #0xa78]
L0104  ldr      x0, [x19]
L0105  subs     w23, w23, #1
L0106  b.pl     L0043
L0107  ldp      x29, x30, [sp, #0x60]
L0108  ldp      x20, x19, [sp, #0x50]
L0109  ldp      x22, x21, [sp, #0x40]
L0110  ldp      x24, x23, [sp, #0x30]
L0111  ldp      x26, x25, [sp, #0x20]
L0112  ldp      x28, x27, [sp, #0x10]
L0113  add      sp, sp, #0x70
L0114  ret
L0115  bl       ext_00011
L0116  bl       ext_00012

; 101923  BattleDropItemHelper::.ctor()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  adrp     x25, ext_00202
L0006  adrp     x24, ext_00202
L0007  adrp     x23, ext_00001
L0008  adrp     x22, ext_00001
L0009  adrp     x21, ext_00202
L0010  ldrb     w8, [x20, #0xa70]
L0011  ldr      x25, [x25, #0x9c0]
L0012  ldr      x24, [x24, #0x9c8]
L0013  ldr      x23, [x23, #0xa70]
L0014  ldr      x22, [x22, #0xe28]
L0015  ldr      x21, [x21, #0xa88]
L0016  mov      x19, x0
L0017  tbnz     w8, #0, L0035
L0018  adrp     x0, ext_00202
L0019  ldr      x0, [x0, #0xa88]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0xe28]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00202
L0025  ldr      x0, [x0, #0x9c8]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00202
L0028  ldr      x0, [x0, #0x9c0]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00001
L0031  ldr      x0, [x0, #0xa70]
L0032  bl       ext_00002
L0033  mov      w8, #1
L0034  strb     w8, [x20, #0xa70]
L0035  ldr      x0, [x25]
L0036  bl       ext_00004
L0037  ldr      x1, [x24]
L0038  mov      x20, x0
L0039  bl       ext_00055
L0040  str      x20, [x19, #0x10]
L0041  ldr      x0, [x25]
L0042  bl       ext_00004
L0043  ldr      x1, [x24]
L0044  mov      x20, x0
L0045  bl       ext_00055
L0046  str      x20, [x19, #0x18]
L0047  ldr      x0, [x23]
L0048  bl       ext_00004
L0049  ldr      x1, [x22]
L0050  mov      x20, x0
L0051  bl       ext_00107
L0052  str      x20, [x19, #0x20]
L0053  ldr      x1, [x21]
L0054  mov      x0, x19
L0055  ldp      x19, x30, [sp, #0x30]
L0056  ldp      x21, x20, [sp, #0x20]
L0057  ldp      x23, x22, [sp, #0x10]
L0058  ldp      x25, x24, [sp], #0x40
L0059  b        ext_00167
