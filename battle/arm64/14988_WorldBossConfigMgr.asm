; 100944  WorldBossConfigMgr::.ctor()
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x27, ext_00000
L0007  adrp     x28, ext_00191
L0008  adrp     x20, ext_00191
L0009  adrp     x26, ext_00191
L0010  adrp     x25, ext_00191
L0011  adrp     x24, ext_00191
L0012  adrp     x22, ext_00191
L0013  adrp     x21, ext_00191
L0014  adrp     x23, ext_00191
L0015  ldr      x28, [x28, #0x8e8]
L0016  ldr      x20, [x20, #0x8f0]
L0017  ldr      x26, [x26, #0x8f8]
L0018  ldrb     w8, [x27, #0x87a]
L0019  ldr      x25, [x25, #0x900]
L0020  ldr      x24, [x24, #0x908]
L0021  ldr      x22, [x22, #0x910]
L0022  ldr      x21, [x21, #0x918]
L0023  ldr      x23, [x23, #0x920]
L0024  mov      x19, x0
L0025  tbnz     w8, #0, L0079
L0026  adrp     x0, ext_00191
L0027  ldr      x0, [x0, #0x928]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00191
L0030  ldr      x0, [x0, #0x930]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00191
L0033  ldr      x0, [x0, #0x938]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00191
L0036  ldr      x0, [x0, #0x918]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00191
L0039  ldr      x0, [x0, #0x940]
L0040  bl       ext_00002
L0041  adrp     x0, ext_00191
L0042  ldr      x0, [x0, #0x948]
L0043  bl       ext_00002
L0044  adrp     x0, ext_00191
L0045  ldr      x0, [x0, #0x900]
L0046  bl       ext_00002
L0047  adrp     x0, ext_00191
L0048  ldr      x0, [x0, #0x910]
L0049  bl       ext_00002
L0050  adrp     x0, ext_00191
L0051  ldr      x0, [x0, #0x8f8]
L0052  bl       ext_00002
L0053  adrp     x0, ext_00191
L0054  ldr      x0, [x0, #0x908]
L0055  bl       ext_00002
L0056  adrp     x0, ext_00191
L0057  ldr      x0, [x0, #0x950]
L0058  bl       ext_00002
L0059  adrp     x0, ext_00191
L0060  ldr      x0, [x0, #0x8f0]
L0061  bl       ext_00002
L0062  adrp     x0, ext_00191
L0063  ldr      x0, [x0, #0x8e8]
L0064  bl       ext_00002
L0065  adrp     x0, ext_00191
L0066  ldr      x0, [x0, #0x958]
L0067  bl       ext_00002
L0068  adrp     x0, ext_00191
L0069  ldr      x0, [x0, #0x960]
L0070  bl       ext_00002
L0071  adrp     x0, ext_00191
L0072  ldr      x0, [x0, #0x968]
L0073  bl       ext_00002
L0074  adrp     x0, ext_00191
L0075  ldr      x0, [x0, #0x920]
L0076  bl       ext_00002
L0077  mov      w8, #1
L0078  strb     w8, [x27, #0x87a]
L0079  ldr      x0, [x28]
L0080  bl       ext_00004
L0081  ldr      x1, [x20]
L0082  mov      x20, x0
L0083  bl       ext_00379
L0084  str      x20, [x19, #0x10]
L0085  ldr      x0, [x26]
L0086  bl       ext_00004
L0087  ldr      x1, [x25]
L0088  mov      x20, x0
L0089  bl       ext_00429
L0090  str      x20, [x19, #0x18]
L0091  ldr      x0, [x24]
L0092  bl       ext_00004
L0093  ldr      x1, [x22]
L0094  mov      x20, x0
L0095  bl       ext_00394
L0096  str      x20, [x19, #0x20]
L0097  ldr      x1, [x21]
L0098  mov      x0, x19
L0099  bl       ext_00167
L0100  ldr      x0, [x23]
L0101  ldr      x20, [x19, #0x10]
L0102  ldr      w8, [x0, #0xe0]
L0103  cbnz     w8, L0106
L0104  bl       ext_00016
L0105  ldr      x0, [x23]
L0106  ldr      x8, [x0, #0xb8]
L0107  ldr      x21, [x8, #8]
L0108  cbnz     x21, L0129
L0109  adrp     x24, ext_00191
L0110  adrp     x21, ext_00191
L0111  ldr      w8, [x0, #0xe0]
L0112  ldr      x24, [x24, #0x938]
L0113  ldr      x21, [x21, #0x958]
L0114  cbnz     w8, L0117
L0115  bl       ext_00016
L0116  ldr      x0, [x23]
L0117  ldr      x8, [x0, #0xb8]
L0118  ldr      x0, [x24]
L0119  ldr      x22, [x8]
L0120  bl       ext_00004
L0121  ldr      x2, [x21]
L0122  mov      x1, x22
L0123  mov      x3, xzr
L0124  mov      x21, x0
L0125  bl       ext_00380
L0126  ldr      x8, [x23]
L0127  ldr      x8, [x8, #0xb8]
L0128  str      x21, [x8, #8]
L0129  cbz      x20, L0214
L0130  adrp     x8, ext_00191
L0131  ldr      x8, [x8, #0x950]
L0132  mov      x0, x20
L0133  mov      x1, x21
L0134  ldr      x2, [x8]
L0135  bl       ext_00381
L0136  ldr      x0, [x23]
L0137  ldr      x20, [x19, #0x18]
L0138  ldr      w8, [x0, #0xe0]
L0139  cbnz     w8, L0142
L0140  bl       ext_00016
L0141  ldr      x0, [x23]
L0142  ldr      x8, [x0, #0xb8]
L0143  ldr      x21, [x8, #0x10]
L0144  cbnz     x21, L0165
L0145  adrp     x24, ext_00191
L0146  adrp     x21, ext_00191
L0147  ldr      w8, [x0, #0xe0]
L0148  ldr      x24, [x24, #0x930]
L0149  ldr      x21, [x21, #0x960]
L0150  cbnz     w8, L0153
L0151  bl       ext_00016
L0152  ldr      x0, [x23]
L0153  ldr      x8, [x0, #0xb8]
L0154  ldr      x0, [x24]
L0155  ldr      x22, [x8]
L0156  bl       ext_00004
L0157  ldr      x2, [x21]
L0158  mov      x1, x22
L0159  mov      x3, xzr
L0160  mov      x21, x0
L0161  bl       ext_00391
L0162  ldr      x8, [x23]
L0163  ldr      x8, [x8, #0xb8]
L0164  str      x21, [x8, #0x10]
L0165  cbz      x20, L0214
L0166  adrp     x8, ext_00191
L0167  ldr      x8, [x8, #0x948]
L0168  mov      x0, x20
L0169  mov      x1, x21
L0170  ldr      x2, [x8]
L0171  bl       ext_00430
L0172  ldr      x0, [x23]
L0173  ldr      x19, [x19, #0x20]
L0174  ldr      w8, [x0, #0xe0]
L0175  cbnz     w8, L0178
L0176  bl       ext_00016
L0177  ldr      x0, [x23]
L0178  ldr      x8, [x0, #0xb8]
L0179  ldr      x20, [x8, #0x18]
L0180  cbnz     x20, L0201
L0181  adrp     x22, ext_00191
L0182  adrp     x20, ext_00191
L0183  ldr      w8, [x0, #0xe0]
L0184  ldr      x22, [x22, #0x928]
L0185  ldr      x20, [x20, #0x968]
L0186  cbnz     w8, L0189
L0187  bl       ext_00016
L0188  ldr      x0, [x23]
L0189  ldr      x8, [x0, #0xb8]
L0190  ldr      x0, [x22]
L0191  ldr      x21, [x8]
L0192  bl       ext_00004
L0193  ldr      x2, [x20]
L0194  mov      x1, x21
L0195  mov      x3, xzr
L0196  mov      x20, x0
L0197  bl       ext_00380
L0198  ldr      x8, [x23]
L0199  ldr      x8, [x8, #0xb8]
L0200  str      x20, [x8, #0x18]
L0201  cbz      x19, L0214
L0202  adrp     x8, ext_00191
L0203  ldr      x8, [x8, #0x940]
L0204  mov      x0, x19
L0205  mov      x1, x20
L0206  ldp      x19, x30, [sp, #0x50]
L0207  ldr      x2, [x8]
L0208  ldp      x21, x20, [sp, #0x40]
L0209  ldp      x23, x22, [sp, #0x30]
L0210  ldp      x25, x24, [sp, #0x20]
L0211  ldp      x27, x26, [sp, #0x10]
L0212  ldr      x28, [sp], #0x60
L0213  b        ext_00396
L0214  bl       ext_00011

; 100945  WorldBossConfigMgr::GetWorldBossConfig(levelID)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x87b]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0x970]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x87b]
L0013  str      xzr, [sp, #8]
L0014  ldr      x0, [x20, #0x10]
L0015  cbz      x0, L0030
L0016  adrp     x8, ext_00191
L0017  ldr      x8, [x8, #0x970]
L0018  add      x2, sp, #8
L0019  mov      w1, w19
L0020  mov      w3, wzr
L0021  ldr      x4, [x8]
L0022  bl       ext_00382
L0023  ldr      x8, [sp, #8]
L0024  ldp      x19, x30, [sp, #0x20]
L0025  ldp      x21, x20, [sp, #0x10]
L0026  tst      w0, #1
L0027  csel     x0, x8, xzr, ne
L0028  add      sp, sp, #0x30
L0029  ret
L0030  bl       ext_00011

; 100946  WorldBossConfigMgr::GetWorldBossBuffCfgList(processID, upType)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0x87c]
L0005  mov      w19, w2
L0006  mov      w20, w1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0x978]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00137
L0013  ldr      x0, [x0, #0x480]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00191
L0016  ldr      x0, [x0, #0x980]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x22, #0x87c]
L0020  str      xzr, [sp, #8]
L0021  ldr      x0, [x21, #0x18]
L0022  cbz      x0, L0049
L0023  adrp     x8, ext_00191
L0024  ldr      x8, [x8, #0x980]
L0025  adrp     x21, ext_00137
L0026  ldr      x1, [x8]
L0027  ldr      x21, [x21, #0x480]
L0028  bl       ext_00412
L0029  ldr      x8, [x21]
L0030  mov      x21, x0
L0031  ldr      w9, [x8, #0xe0]
L0032  cbnz     w9, L0035
L0033  mov      x0, x8
L0034  bl       ext_00016
L0035  cbz      x21, L0049
L0036  adrp     x8, ext_00191
L0037  ldr      x8, [x8, #0x978]
L0038  and      x1, x19, #0xff
L0039  bfi      x1, x20, #0x20, #0x20
L0040  add      x2, sp, #8
L0041  ldr      x3, [x8]
L0042  mov      x0, x21
L0043  bl       ext_00299
L0044  ldr      x0, [sp, #8]
L0045  ldp      x19, x30, [sp, #0x20]
L0046  ldp      x21, x20, [sp, #0x10]
L0047  ldr      x22, [sp], #0x30
L0048  ret
L0049  bl       ext_00011

; 100947  WorldBossConfigMgr::GetWorldBossBuffCfg(processID, upType, damage)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0x87d]
L0006  mov      w19, w3
L0007  mov      w20, w2
L0008  mov      w21, w1
L0009  mov      x22, x0
L0010  tbnz     w8, #0, L0028
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0x978]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0x988]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00191
L0018  ldr      x0, [x0, #0x990]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00137
L0021  ldr      x0, [x0, #0x480]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00191
L0024  ldr      x0, [x0, #0x980]
L0025  bl       ext_00002
L0026  mov      w8, #1
L0027  strb     w8, [x23, #0x87d]
L0028  str      xzr, [sp, #8]
L0029  ldr      x0, [x22, #0x18]
L0030  cbz      x0, L0084
L0031  adrp     x8, ext_00191
L0032  ldr      x8, [x8, #0x980]
L0033  adrp     x22, ext_00137
L0034  ldr      x1, [x8]
L0035  ldr      x22, [x22, #0x480]
L0036  bl       ext_00412
L0037  ldr      x8, [x22]
L0038  mov      x22, x0
L0039  ldr      w9, [x8, #0xe0]
L0040  cbnz     w9, L0043
L0041  mov      x0, x8
L0042  bl       ext_00016
L0043  cbz      x22, L0084
L0044  adrp     x8, ext_00191
L0045  ldr      x8, [x8, #0x978]
L0046  and      x1, x20, #0xff
L0047  bfi      x1, x21, #0x20, #0x20
L0048  add      x2, sp, #8
L0049  ldr      x3, [x8]
L0050  mov      x0, x22
L0051  bl       ext_00299
L0052  tbz      w0, #0, L0072
L0053  ldr      x0, [sp, #8]
L0054  cbz      x0, L0084
L0055  adrp     x21, ext_00191
L0056  ldr      x21, [x21, #0x990]
L0057  mov      w20, wzr
L0058  ldr      w8, [x0, #0x18]
L0059  cmp      w20, w8
L0060  b.ge     L0072
L0061  ldr      x2, [x21]
L0062  mov      w1, w20
L0063  bl       ext_00039
L0064  cbz      x0, L0084
L0065  ldr      w8, [x0, #0x18]
L0066  cmp      w8, w19
L0067  b.eq     L0074
L0068  ldr      x0, [sp, #8]
L0069  add      w20, w20, #1
L0070  cbnz     x0, L0058
L0071  b        L0084
L0072  mov      x0, xzr
L0073  b        L0079
L0074  ldr      x0, [sp, #8]
L0075  cbz      x0, L0084
L0076  ldr      x2, [x21]
L0077  mov      w1, w20
L0078  bl       ext_00039
L0079  ldp      x19, x30, [sp, #0x30]
L0080  ldp      x21, x20, [sp, #0x20]
L0081  ldp      x23, x22, [sp, #0x10]
L0082  add      sp, sp, #0x40
L0083  ret
L0084  bl       ext_00011

; 100948  WorldBossConfigMgr::GetWorldBossFeatherAwardCfgList(featherID)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x87e]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0x998]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0x9a0]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x87e]
L0016  str      xzr, [sp, #8]
L0017  ldr      x0, [x20, #0x20]
L0018  cbz      x0, L0035
L0019  adrp     x8, ext_00191
L0020  ldr      x8, [x8, #0x9a0]
L0021  ldr      x1, [x8]
L0022  bl       ext_00400
L0023  cbz      x0, L0035
L0024  adrp     x8, ext_00191
L0025  ldr      x8, [x8, #0x998]
L0026  add      x2, sp, #8
L0027  mov      w1, w19
L0028  ldr      x3, [x8]
L0029  bl       ext_00013
L0030  ldr      x0, [sp, #8]
L0031  ldp      x19, x30, [sp, #0x20]
L0032  ldp      x21, x20, [sp, #0x10]
L0033  add      sp, sp, #0x30
L0034  ret
L0035  bl       ext_00011

; 100949  WorldBossConfigMgr::GetWorldBossFeatherAwardCfg(featherID, time)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0x87f]
L0005  mov      w19, w2
L0006  mov      w20, w1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0x998]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00191
L0013  ldr      x0, [x0, #0x9a8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00191
L0016  ldr      x0, [x0, #0x9b0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00191
L0019  ldr      x0, [x0, #0x9a0]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x22, #0x87f]
L0023  str      xzr, [sp, #8]
L0024  ldr      x0, [x21, #0x20]
L0025  cbz      x0, L0068
L0026  adrp     x8, ext_00191
L0027  ldr      x8, [x8, #0x9a0]
L0028  ldr      x1, [x8]
L0029  bl       ext_00400
L0030  cbz      x0, L0068
L0031  adrp     x8, ext_00191
L0032  ldr      x8, [x8, #0x998]
L0033  add      x2, sp, #8
L0034  mov      w1, w20
L0035  ldr      x3, [x8]
L0036  bl       ext_00013
L0037  tbz      w0, #0, L0057
L0038  ldr      x0, [sp, #8]
L0039  cbz      x0, L0068
L0040  adrp     x21, ext_00191
L0041  ldr      x21, [x21, #0x9b0]
L0042  mov      w20, wzr
L0043  ldr      w8, [x0, #0x18]
L0044  cmp      w20, w8
L0045  b.ge     L0057
L0046  ldr      x2, [x21]
L0047  mov      w1, w20
L0048  bl       ext_00039
L0049  cbz      x0, L0068
L0050  ldr      w8, [x0, #0x14]
L0051  cmp      w8, w19
L0052  b.eq     L0059
L0053  ldr      x0, [sp, #8]
L0054  add      w20, w20, #1
L0055  cbnz     x0, L0043
L0056  b        L0068
L0057  mov      x0, xzr
L0058  b        L0064
L0059  ldr      x0, [sp, #8]
L0060  cbz      x0, L0068
L0061  ldr      x2, [x21]
L0062  mov      w1, w20
L0063  bl       ext_00039
L0064  ldp      x19, x30, [sp, #0x20]
L0065  ldp      x21, x20, [sp, #0x10]
L0066  ldr      x22, [sp], #0x30
L0067  ret
L0068  bl       ext_00011
