; 14578  C4Game.WelfareNetMgr::NotifyCarnivalTaskData
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0xb9a]
L0007  ldr      x21, [x21, #0x2d0]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0035
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x2d0]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0x350]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0005
L0019  ldr      x0, [x0, #0x998]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0006
L0022  ldr      x0, [x0, #0xbb0]
L0023  bl       ext_0003
L0024  adrp     x0, ext_0005
L0025  ldr      x0, [x0, #0x5e0]
L0026  bl       ext_0003
L0027  adrp     x0, ext_0006
L0028  ldr      x0, [x0, #0xbb8]
L0029  bl       ext_0003
L0030  adrp     x0, ext_0002
L0031  ldr      x0, [x0, #0xe08]
L0032  bl       ext_0003
L0033  mov      w8, #1
L0034  strb     w8, [x23, #0xb9a]
L0035  ldr      x0, [x22]
L0036  adrp     x22, ext_0005
L0037  ldr      x21, [x21]
L0038  ldr      w8, [x0, #0xe0]
L0039  ldr      x22, [x22, #0x998]
L0040  cbnz     w8, L0042
L0041  bl       ext_0007
L0042  mov      x0, x21
L0043  mov      x1, xzr
L0044  bl       ext_0008
L0045  ldr      x8, [x22]
L0046  mov      x21, x0
L0047  ldr      w9, [x8, #0xe0]
L0048  cbnz     w9, L0051
L0049  mov      x0, x8
L0050  bl       ext_0007
L0051  mov      w0, w20
L0052  mov      x1, x19
L0053  mov      x2, x21
L0054  mov      x3, xzr
L0055  bl       DodUtil::CheckHaveError@M2462
L0056  tbz      w0, #0, L0061
L0057  ldp      x19, x30, [sp, #0x20]
L0058  ldp      x21, x20, [sp, #0x10]
L0059  ldp      x23, x22, [sp], #0x30
L0060  ret
L0061  cbz      x19, L0174
L0062  ldr      x8, [x19, #0x18]
L0063  cbz      x8, L0174
L0064  adrp     x20, ext_0004
L0065  ldr      x20, [x20, #0x350]
L0066  ldr      x19, [x8, #0x1518]
L0067  ldr      x0, [x20]
L0068  bl       ext_0009
L0069  cbz      x19, L0174
L0070  cbz      x0, L0174
L0071  ldr      w8, [x19, #0x14]
L0072  cmp      w8, #2
L0073  str      w8, [x0, #0x9c]
L0074  b.eq     L0102
L0075  cmp      w8, #1
L0076  b.ne     L0134
L0077  ldr      x8, [x19, #0x18]
L0078  cbz      x8, L0174
L0079  ldr      w9, [x8, #0x18]
L0080  cbz      w9, L0175
L0081  ldr      x8, [x8, #0x20]
L0082  cbz      x8, L0174
L0083  ldr      w8, [x8, #0x10]
L0084  mov      w9, #0x520a
L0085  cmp      w8, w9
L0086  b.eq     L0123
L0087  mov      w9, #0x5209
L0088  cmp      w8, w9
L0089  b.ne     L0134
L0090  ldr      x0, [x20]
L0091  bl       ext_0009
L0092  ldr      x8, [x19, #0x18]
L0093  cbz      x8, L0174
L0094  ldr      w9, [x8, #0x18]
L0095  cbz      w9, L0175
L0096  cbz      x0, L0174
L0097  ldr      x1, [x8, #0x20]
L0098  ldrb     w2, [x19, #0x10]
L0099  mov      x3, xzr
L0100  bl       SevenDayHappyDataMgr::UpdateTaskData@M14031
L0101  b        L0134
L0102  ldr      x0, [x20]
L0103  bl       ext_0009
L0104  ldr      x8, [x19, #0x18]
L0105  cbz      x8, L0174
L0106  ldr      w9, [x8, #0x18]
L0107  cbz      w9, L0175
L0108  cbz      x0, L0174
L0109  ldr      x1, [x8, #0x20]
L0110  ldrb     w2, [x19, #0x10]
L0111  mov      x3, xzr
L0112  bl       SevenDayHappyDataMgr::UpdateTaskData@M14031
L0113  ldr      x0, [x20]
L0114  bl       ext_0009
L0115  ldr      x8, [x19, #0x18]
L0116  cbz      x8, L0174
L0117  ldr      w9, [x8, #0x18]
L0118  cmp      w9, #1
L0119  b.ls     L0175
L0120  cbz      x0, L0174
L0121  ldr      x1, [x8, #0x28]
L0122  b        L0131
L0123  ldr      x0, [x20]
L0124  bl       ext_0009
L0125  ldr      x8, [x19, #0x18]
L0126  cbz      x8, L0174
L0127  ldr      w9, [x8, #0x18]
L0128  cbz      w9, L0175
L0129  cbz      x0, L0174
L0130  ldr      x1, [x8, #0x20]
L0131  ldrb     w2, [x19, #0x10]
L0132  mov      x3, xzr
L0133  bl       SevenDayHappyDataMgr::UpdateTaskDataSec@M14054
L0134  adrp     x8, ext_0005
L0135  ldr      x8, [x8, #0x5e0]
L0136  adrp     x19, ext_0006
L0137  ldr      x0, [x8]
L0138  ldr      w8, [x0, #0xe0]
L0139  ldr      x19, [x19, #0xbb0]
L0140  cbnz     w8, L0142
L0141  bl       ext_0007
L0142  ldr      x0, [x19]
L0143  bl       ext_0010
L0144  cbz      x0, L0174
L0145  adrp     x10, ext_0006
L0146  ldr      x8, [x0]
L0147  ldr      x10, [x10, #0xbb8]
L0148  mov      x19, x0
L0149  ldrh     w9, [x8, #0x12e]
L0150  ldr      x1, [x10]
L0151  cbz      x9, L0160
L0152  ldr      x10, [x8, #0xb0]
L0153  add      x10, x10, #8
L0154  ldur     x11, [x10, #-8]
L0155  cmp      x11, x1
L0156  b.eq     L0164
L0157  subs     x9, x9, #1
L0158  add      x10, x10, #0x10
L0159  b.ne     L0154
L0160  mov      w2, #0x14
L0161  mov      x0, x19
L0162  bl       ext_0011
L0163  b        L0168
L0164  ldr      w9, [x10]
L0165  add      w9, w9, #0x14
L0166  add      x8, x8, w9, sxtw #4
L0167  add      x0, x8, #0x138
L0168  ldp      x2, x1, [x0]
L0169  mov      x0, x19
L0170  ldp      x19, x30, [sp, #0x20]
L0171  ldp      x21, x20, [sp, #0x10]
L0172  ldp      x23, x22, [sp], #0x30
L0173  br       x2
L0174  bl       ext_0012
L0175  bl       ext_0013

; 14580  C4Game.WelfareNetMgr::NotifyCarnivalSubTaskCfg
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0xb9c]
L0007  ldr      x21, [x21, #0x2e0]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0035
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x2e0]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0x350]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0005
L0019  ldr      x0, [x0, #0x998]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0006
L0022  ldr      x0, [x0, #0xbb0]
L0023  bl       ext_0003
L0024  adrp     x0, ext_0005
L0025  ldr      x0, [x0, #0x5e0]
L0026  bl       ext_0003
L0027  adrp     x0, ext_0006
L0028  ldr      x0, [x0, #0xbb8]
L0029  bl       ext_0003
L0030  adrp     x0, ext_0002
L0031  ldr      x0, [x0, #0xe08]
L0032  bl       ext_0003
L0033  mov      w8, #1
L0034  strb     w8, [x23, #0xb9c]
L0035  ldr      x0, [x22]
L0036  adrp     x22, ext_0005
L0037  ldr      x21, [x21]
L0038  ldr      w8, [x0, #0xe0]
L0039  ldr      x22, [x22, #0x998]
L0040  cbnz     w8, L0042
L0041  bl       ext_0007
L0042  mov      x0, x21
L0043  mov      x1, xzr
L0044  bl       ext_0008
L0045  ldr      x8, [x22]
L0046  mov      x21, x0
L0047  ldr      w9, [x8, #0xe0]
L0048  cbnz     w9, L0051
L0049  mov      x0, x8
L0050  bl       ext_0007
L0051  mov      w0, w20
L0052  mov      x1, x19
L0053  mov      x2, x21
L0054  mov      x3, xzr
L0055  bl       DodUtil::CheckHaveError@M2462
L0056  tbnz     w0, #0, L0104
L0057  cbz      x19, L0148
L0058  ldr      x8, [x19, #0x18]
L0059  cbz      x8, L0148
L0060  ldr      x19, [x8, #0x1520]
L0061  cbz      x19, L0148
L0062  adrp     x8, ext_0004
L0063  ldr      x8, [x8, #0x350]
L0064  ldr      w9, [x19, #0x10]
L0065  adrp     x22, ext_0005
L0066  adrp     x21, ext_0006
L0067  adrp     x20, ext_0006
L0068  ldr      x22, [x22, #0x5e0]
L0069  ldr      x21, [x21, #0xbb0]
L0070  ldr      x20, [x20, #0xbb8]
L0071  mov      w10, #0x520a
L0072  cmp      w9, w10
L0073  b.eq     L0108
L0074  mov      w10, #0x5209
L0075  cmp      w9, w10
L0076  b.ne     L0104
L0077  ldr      x0, [x8]
L0078  bl       ext_0009
L0079  cbz      x0, L0148
L0080  mov      x1, x19
L0081  mov      x2, xzr
L0082  bl       SevenDayHappyDataMgr::UpdateSubTaskCfg@M14033
L0083  ldr      x0, [x22]
L0084  ldr      w8, [x0, #0xe0]
L0085  cbnz     w8, L0087
L0086  bl       ext_0007
L0087  ldr      x0, [x21]
L0088  bl       ext_0010
L0089  cbz      x0, L0148
L0090  ldr      x8, [x0]
L0091  ldr      x1, [x20]
L0092  mov      x19, x0
L0093  ldrh     w9, [x8, #0x12e]
L0094  cbz      x9, L0134
L0095  ldr      x10, [x8, #0xb0]
L0096  add      x10, x10, #8
L0097  ldur     x11, [x10, #-8]
L0098  cmp      x11, x1
L0099  b.eq     L0138
L0100  subs     x9, x9, #1
L0101  add      x10, x10, #0x10
L0102  b.ne     L0097
L0103  b        L0134
L0104  ldp      x19, x30, [sp, #0x20]
L0105  ldp      x21, x20, [sp, #0x10]
L0106  ldp      x23, x22, [sp], #0x30
L0107  ret
L0108  ldr      x0, [x8]
L0109  bl       ext_0009
L0110  cbz      x0, L0148
L0111  mov      x1, x19
L0112  mov      x2, xzr
L0113  bl       SevenDayHappyDataMgr::UpdateSubTaskCfgSec@M14056
L0114  ldr      x0, [x22]
L0115  ldr      w8, [x0, #0xe0]
L0116  cbnz     w8, L0118
L0117  bl       ext_0007
L0118  ldr      x0, [x21]
L0119  bl       ext_0010
L0120  cbz      x0, L0148
L0121  ldr      x8, [x0]
L0122  ldr      x1, [x20]
L0123  mov      x19, x0
L0124  ldrh     w9, [x8, #0x12e]
L0125  cbz      x9, L0134
L0126  ldr      x10, [x8, #0xb0]
L0127  add      x10, x10, #8
L0128  ldur     x11, [x10, #-8]
L0129  cmp      x11, x1
L0130  b.eq     L0138
L0131  subs     x9, x9, #1
L0132  add      x10, x10, #0x10
L0133  b.ne     L0128
L0134  mov      w2, #0x16
L0135  mov      x0, x19
L0136  bl       ext_0011
L0137  b        L0142
L0138  ldr      w9, [x10]
L0139  add      w9, w9, #0x16
L0140  add      x8, x8, w9, sxtw #4
L0141  add      x0, x8, #0x138
L0142  ldp      x2, x1, [x0]
L0143  mov      x0, x19
L0144  ldp      x19, x30, [sp, #0x20]
L0145  ldp      x21, x20, [sp, #0x10]
L0146  ldp      x23, x22, [sp], #0x30
L0147  br       x2
L0148  bl       ext_0012

; 14581  C4Game.WelfareNetMgr::NotifyCarnivalTaskCfg
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0xb9d]
L0007  ldr      x21, [x21, #0x2e8]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0035
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x2e8]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0x350]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0005
L0019  ldr      x0, [x0, #0x998]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0006
L0022  ldr      x0, [x0, #0xbb0]
L0023  bl       ext_0003
L0024  adrp     x0, ext_0005
L0025  ldr      x0, [x0, #0x5e0]
L0026  bl       ext_0003
L0027  adrp     x0, ext_0006
L0028  ldr      x0, [x0, #0xbb8]
L0029  bl       ext_0003
L0030  adrp     x0, ext_0002
L0031  ldr      x0, [x0, #0xe08]
L0032  bl       ext_0003
L0033  mov      w8, #1
L0034  strb     w8, [x23, #0xb9d]
L0035  ldr      x0, [x22]
L0036  adrp     x22, ext_0005
L0037  ldr      x21, [x21]
L0038  ldr      w8, [x0, #0xe0]
L0039  ldr      x22, [x22, #0x998]
L0040  cbnz     w8, L0042
L0041  bl       ext_0007
L0042  mov      x0, x21
L0043  mov      x1, xzr
L0044  bl       ext_0008
L0045  ldr      x8, [x22]
L0046  mov      x21, x0
L0047  ldr      w9, [x8, #0xe0]
L0048  cbnz     w9, L0051
L0049  mov      x0, x8
L0050  bl       ext_0007
L0051  mov      w0, w20
L0052  mov      x1, x19
L0053  mov      x2, x21
L0054  mov      x3, xzr
L0055  bl       DodUtil::CheckHaveError@M2462
L0056  tbnz     w0, #0, L0104
L0057  cbz      x19, L0148
L0058  ldr      x8, [x19, #0x18]
L0059  cbz      x8, L0148
L0060  ldr      x19, [x8, #0x1528]
L0061  cbz      x19, L0148
L0062  adrp     x8, ext_0004
L0063  ldr      x8, [x8, #0x350]
L0064  ldr      w9, [x19, #0x10]
L0065  adrp     x22, ext_0005
L0066  adrp     x21, ext_0006
L0067  adrp     x20, ext_0006
L0068  ldr      x22, [x22, #0x5e0]
L0069  ldr      x21, [x21, #0xbb0]
L0070  ldr      x20, [x20, #0xbb8]
L0071  mov      w10, #0x520a
L0072  cmp      w9, w10
L0073  b.eq     L0108
L0074  mov      w10, #0x5209
L0075  cmp      w9, w10
L0076  b.ne     L0104
L0077  ldr      x0, [x8]
L0078  bl       ext_0009
L0079  cbz      x0, L0148
L0080  mov      x1, x19
L0081  mov      x2, xzr
L0082  bl       SevenDayHappyDataMgr::UpdateTaskCfg@M14034
L0083  ldr      x0, [x22]
L0084  ldr      w8, [x0, #0xe0]
L0085  cbnz     w8, L0087
L0086  bl       ext_0007
L0087  ldr      x0, [x21]
L0088  bl       ext_0010
L0089  cbz      x0, L0148
L0090  ldr      x8, [x0]
L0091  ldr      x1, [x20]
L0092  mov      x19, x0
L0093  ldrh     w9, [x8, #0x12e]
L0094  cbz      x9, L0134
L0095  ldr      x10, [x8, #0xb0]
L0096  add      x10, x10, #8
L0097  ldur     x11, [x10, #-8]
L0098  cmp      x11, x1
L0099  b.eq     L0138
L0100  subs     x9, x9, #1
L0101  add      x10, x10, #0x10
L0102  b.ne     L0097
L0103  b        L0134
L0104  ldp      x19, x30, [sp, #0x20]
L0105  ldp      x21, x20, [sp, #0x10]
L0106  ldp      x23, x22, [sp], #0x30
L0107  ret
L0108  ldr      x0, [x8]
L0109  bl       ext_0009
L0110  cbz      x0, L0148
L0111  mov      x1, x19
L0112  mov      x2, xzr
L0113  bl       SevenDayHappyDataMgr::UpdateTaskCfgSec@M14057
L0114  ldr      x0, [x22]
L0115  ldr      w8, [x0, #0xe0]
L0116  cbnz     w8, L0118
L0117  bl       ext_0007
L0118  ldr      x0, [x21]
L0119  bl       ext_0010
L0120  cbz      x0, L0148
L0121  ldr      x8, [x0]
L0122  ldr      x1, [x20]
L0123  mov      x19, x0
L0124  ldrh     w9, [x8, #0x12e]
L0125  cbz      x9, L0134
L0126  ldr      x10, [x8, #0xb0]
L0127  add      x10, x10, #8
L0128  ldur     x11, [x10, #-8]
L0129  cmp      x11, x1
L0130  b.eq     L0138
L0131  subs     x9, x9, #1
L0132  add      x10, x10, #0x10
L0133  b.ne     L0128
L0134  mov      w2, #0x15
L0135  mov      x0, x19
L0136  bl       ext_0011
L0137  b        L0142
L0138  ldr      w9, [x10]
L0139  add      w9, w9, #0x15
L0140  add      x8, x8, w9, sxtw #4
L0141  add      x0, x8, #0x138
L0142  ldp      x2, x1, [x0]
L0143  mov      x0, x19
L0144  ldp      x19, x30, [sp, #0x20]
L0145  ldp      x21, x20, [sp, #0x10]
L0146  ldp      x23, x22, [sp], #0x30
L0147  br       x2
L0148  bl       ext_0012

; 14582  C4Game.WelfareNetMgr::NotifyCarnivalTaskCntAwardCfg
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0xb9e]
L0007  ldr      x21, [x21, #0x2f0]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0035
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x2f0]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0x350]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0005
L0019  ldr      x0, [x0, #0x998]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0006
L0022  ldr      x0, [x0, #0xbb0]
L0023  bl       ext_0003
L0024  adrp     x0, ext_0005
L0025  ldr      x0, [x0, #0x5e0]
L0026  bl       ext_0003
L0027  adrp     x0, ext_0006
L0028  ldr      x0, [x0, #0xbb8]
L0029  bl       ext_0003
L0030  adrp     x0, ext_0002
L0031  ldr      x0, [x0, #0xe08]
L0032  bl       ext_0003
L0033  mov      w8, #1
L0034  strb     w8, [x23, #0xb9e]
L0035  ldr      x0, [x22]
L0036  adrp     x22, ext_0005
L0037  ldr      x21, [x21]
L0038  ldr      w8, [x0, #0xe0]
L0039  ldr      x22, [x22, #0x998]
L0040  cbnz     w8, L0042
L0041  bl       ext_0007
L0042  mov      x0, x21
L0043  mov      x1, xzr
L0044  bl       ext_0008
L0045  ldr      x8, [x22]
L0046  mov      x21, x0
L0047  ldr      w9, [x8, #0xe0]
L0048  cbnz     w9, L0051
L0049  mov      x0, x8
L0050  bl       ext_0007
L0051  mov      w0, w20
L0052  mov      x1, x19
L0053  mov      x2, x21
L0054  mov      x3, xzr
L0055  bl       DodUtil::CheckHaveError@M2462
L0056  tbnz     w0, #0, L0104
L0057  cbz      x19, L0148
L0058  ldr      x8, [x19, #0x18]
L0059  cbz      x8, L0148
L0060  ldr      x19, [x8, #0x1530]
L0061  cbz      x19, L0148
L0062  adrp     x8, ext_0004
L0063  ldr      x8, [x8, #0x350]
L0064  ldr      w9, [x19, #0x10]
L0065  adrp     x22, ext_0005
L0066  adrp     x21, ext_0006
L0067  adrp     x20, ext_0006
L0068  ldr      x22, [x22, #0x5e0]
L0069  ldr      x21, [x21, #0xbb0]
L0070  ldr      x20, [x20, #0xbb8]
L0071  mov      w10, #0x520a
L0072  cmp      w9, w10
L0073  b.eq     L0108
L0074  mov      w10, #0x5209
L0075  cmp      w9, w10
L0076  b.ne     L0104
L0077  ldr      x0, [x8]
L0078  bl       ext_0009
L0079  cbz      x0, L0148
L0080  mov      x1, x19
L0081  mov      x2, xzr
L0082  bl       SevenDayHappyDataMgr::UpdateTaskAwardCfg@M14036
L0083  ldr      x0, [x22]
L0084  ldr      w8, [x0, #0xe0]
L0085  cbnz     w8, L0087
L0086  bl       ext_0007
L0087  ldr      x0, [x21]
L0088  bl       ext_0010
L0089  cbz      x0, L0148
L0090  ldr      x8, [x0]
L0091  ldr      x1, [x20]
L0092  mov      x19, x0
L0093  ldrh     w9, [x8, #0x12e]
L0094  cbz      x9, L0134
L0095  ldr      x10, [x8, #0xb0]
L0096  add      x10, x10, #8
L0097  ldur     x11, [x10, #-8]
L0098  cmp      x11, x1
L0099  b.eq     L0138
L0100  subs     x9, x9, #1
L0101  add      x10, x10, #0x10
L0102  b.ne     L0097
L0103  b        L0134
L0104  ldp      x19, x30, [sp, #0x20]
L0105  ldp      x21, x20, [sp, #0x10]
L0106  ldp      x23, x22, [sp], #0x30
L0107  ret
L0108  ldr      x0, [x8]
L0109  bl       ext_0009
L0110  cbz      x0, L0148
L0111  mov      x1, x19
L0112  mov      x2, xzr
L0113  bl       SevenDayHappyDataMgr::UpdateTaskAwardCfgSec@M14059
L0114  ldr      x0, [x22]
L0115  ldr      w8, [x0, #0xe0]
L0116  cbnz     w8, L0118
L0117  bl       ext_0007
L0118  ldr      x0, [x21]
L0119  bl       ext_0010
L0120  cbz      x0, L0148
L0121  ldr      x8, [x0]
L0122  ldr      x1, [x20]
L0123  mov      x19, x0
L0124  ldrh     w9, [x8, #0x12e]
L0125  cbz      x9, L0134
L0126  ldr      x10, [x8, #0xb0]
L0127  add      x10, x10, #8
L0128  ldur     x11, [x10, #-8]
L0129  cmp      x11, x1
L0130  b.eq     L0138
L0131  subs     x9, x9, #1
L0132  add      x10, x10, #0x10
L0133  b.ne     L0128
L0134  mov      w2, #0x17
L0135  mov      x0, x19
L0136  bl       ext_0011
L0137  b        L0142
L0138  ldr      w9, [x10]
L0139  add      w9, w9, #0x17
L0140  add      x8, x8, w9, sxtw #4
L0141  add      x0, x8, #0x138
L0142  ldp      x2, x1, [x0]
L0143  mov      x0, x19
L0144  ldp      x19, x30, [sp, #0x20]
L0145  ldp      x21, x20, [sp, #0x10]
L0146  ldp      x23, x22, [sp], #0x30
L0147  br       x2
L0148  bl       ext_0012

; 14587  C4Game.WelfareNetMgr::ResDrawnCarnivalTaskAward
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0xba3]
L0007  ldr      x21, [x21, #0x318]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0032
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x318]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0x998]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0004
L0019  ldr      x0, [x0, #0x9d0]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0004
L0022  ldr      x0, [x0, #0x5e0]
L0023  bl       ext_0003
L0024  adrp     x0, ext_0004
L0025  ldr      x0, [x0, #0x9d8]
L0026  bl       ext_0003
L0027  adrp     x0, ext_0002
L0028  ldr      x0, [x0, #0xe08]
L0029  bl       ext_0003
L0030  mov      w8, #1
L0031  strb     w8, [x23, #0xba3]
L0032  ldr      x0, [x22]
L0033  adrp     x22, ext_0004
L0034  ldr      x21, [x21]
L0035  ldr      w8, [x0, #0xe0]
L0036  ldr      x22, [x22, #0x998]
L0037  cbnz     w8, L0039
L0038  bl       ext_0005
L0039  mov      x0, x21
L0040  mov      x1, xzr
L0041  bl       ext_0006
L0042  ldr      x8, [x22]
L0043  mov      x21, x0
L0044  ldr      w9, [x8, #0xe0]
L0045  cbnz     w9, L0048
L0046  mov      x0, x8
L0047  bl       ext_0005
L0048  mov      w0, w20
L0049  mov      x1, x19
L0050  mov      x2, x21
L0051  mov      x3, xzr
L0052  bl       DodUtil::CheckHaveError@M2462
L0053  tbz      w0, #0, L0058
L0054  ldp      x19, x30, [sp, #0x20]
L0055  ldp      x21, x20, [sp, #0x10]
L0056  ldp      x23, x22, [sp], #0x30
L0057  ret
L0058  cbz      x19, L0121
L0059  ldr      x8, [x19, #0x18]
L0060  cbz      x8, L0121
L0061  ldr      x20, [x8, #0x1548]
L0062  cbz      x20, L0121
L0063  ldr      x8, [x20, #0x10]
L0064  cbz      x8, L0121
L0065  ldr      w8, [x8, #0x10]
L0066  cbz      w8, L0076
L0067  mov      x0, xzr
L0068  bl       UISys::get_Mgr@M26000
L0069  cbz      x0, L0121
L0070  ldr      x1, [x20, #0x10]
L0071  ldp      x19, x30, [sp, #0x20]
L0072  ldp      x21, x20, [sp, #0x10]
L0073  mov      x2, xzr
L0074  ldp      x23, x22, [sp], #0x30
L0075  b        UIManager::ShowTipMsg@M305
L0076  adrp     x8, ext_0004
L0077  ldr      x8, [x8, #0x5e0]
L0078  adrp     x19, ext_0004
L0079  ldr      x0, [x8]
L0080  ldr      w8, [x0, #0xe0]
L0081  ldr      x19, [x19, #0x9d0]
L0082  cbnz     w8, L0084
L0083  bl       ext_0005
L0084  ldr      x0, [x19]
L0085  bl       ext_0007
L0086  cbz      x0, L0121
L0087  adrp     x10, ext_0004
L0088  ldr      x8, [x0]
L0089  ldr      x10, [x10, #0x9d8]
L0090  ldr      x20, [x20, #0x18]
L0091  mov      x19, x0
L0092  ldrh     w9, [x8, #0x12e]
L0093  ldr      x1, [x10]
L0094  cbz      x9, L0103
L0095  ldr      x10, [x8, #0xb0]
L0096  add      x10, x10, #8
L0097  ldur     x11, [x10, #-8]
L0098  cmp      x11, x1
L0099  b.eq     L0107
L0100  subs     x9, x9, #1
L0101  add      x10, x10, #0x10
L0102  b.ne     L0097
L0103  mov      w2, #0xe
L0104  mov      x0, x19
L0105  bl       ext_0008
L0106  b        L0111
L0107  ldr      w9, [x10]
L0108  add      w9, w9, #0xe
L0109  add      x8, x8, w9, sxtw #4
L0110  add      x0, x8, #0x138
L0111  ldp      x6, x5, [x0]
L0112  mov      x0, x19
L0113  mov      x1, x20
L0114  ldp      x19, x30, [sp, #0x20]
L0115  ldp      x21, x20, [sp, #0x10]
L0116  mov      w3, #1
L0117  mov      w4, #1
L0118  mov      w2, wzr
L0119  ldp      x23, x22, [sp], #0x30
L0120  br       x6
L0121  bl       ext_0009

; 14589  C4Game.WelfareNetMgr::ResDrawnCarnivalTaskCntAward
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0xba5]
L0007  ldr      x21, [x21, #0x328]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0032
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x328]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0x998]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0004
L0019  ldr      x0, [x0, #0x9d0]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0004
L0022  ldr      x0, [x0, #0x5e0]
L0023  bl       ext_0003
L0024  adrp     x0, ext_0004
L0025  ldr      x0, [x0, #0x9d8]
L0026  bl       ext_0003
L0027  adrp     x0, ext_0002
L0028  ldr      x0, [x0, #0xe08]
L0029  bl       ext_0003
L0030  mov      w8, #1
L0031  strb     w8, [x23, #0xba5]
L0032  ldr      x0, [x22]
L0033  adrp     x22, ext_0004
L0034  ldr      x21, [x21]
L0035  ldr      w8, [x0, #0xe0]
L0036  ldr      x22, [x22, #0x998]
L0037  cbnz     w8, L0039
L0038  bl       ext_0005
L0039  mov      x0, x21
L0040  mov      x1, xzr
L0041  bl       ext_0006
L0042  ldr      x8, [x22]
L0043  mov      x21, x0
L0044  ldr      w9, [x8, #0xe0]
L0045  cbnz     w9, L0048
L0046  mov      x0, x8
L0047  bl       ext_0005
L0048  mov      w0, w20
L0049  mov      x1, x19
L0050  mov      x2, x21
L0051  mov      x3, xzr
L0052  bl       DodUtil::CheckHaveError@M2462
L0053  tbz      w0, #0, L0058
L0054  ldp      x19, x30, [sp, #0x20]
L0055  ldp      x21, x20, [sp, #0x10]
L0056  ldp      x23, x22, [sp], #0x30
L0057  ret
L0058  cbz      x19, L0121
L0059  ldr      x8, [x19, #0x18]
L0060  cbz      x8, L0121
L0061  ldr      x20, [x8, #0x1558]
L0062  cbz      x20, L0121
L0063  ldr      x8, [x20, #0x10]
L0064  cbz      x8, L0121
L0065  ldr      w8, [x8, #0x10]
L0066  cbz      w8, L0076
L0067  mov      x0, xzr
L0068  bl       UISys::get_Mgr@M26000
L0069  cbz      x0, L0121
L0070  ldr      x1, [x20, #0x10]
L0071  ldp      x19, x30, [sp, #0x20]
L0072  ldp      x21, x20, [sp, #0x10]
L0073  mov      x2, xzr
L0074  ldp      x23, x22, [sp], #0x30
L0075  b        UIManager::ShowTipMsg@M305
L0076  adrp     x8, ext_0004
L0077  ldr      x8, [x8, #0x5e0]
L0078  adrp     x19, ext_0004
L0079  ldr      x0, [x8]
L0080  ldr      w8, [x0, #0xe0]
L0081  ldr      x19, [x19, #0x9d0]
L0082  cbnz     w8, L0084
L0083  bl       ext_0005
L0084  ldr      x0, [x19]
L0085  bl       ext_0007
L0086  cbz      x0, L0121
L0087  adrp     x10, ext_0004
L0088  ldr      x8, [x0]
L0089  ldr      x10, [x10, #0x9d8]
L0090  ldr      x20, [x20, #0x18]
L0091  mov      x19, x0
L0092  ldrh     w9, [x8, #0x12e]
L0093  ldr      x1, [x10]
L0094  cbz      x9, L0103
L0095  ldr      x10, [x8, #0xb0]
L0096  add      x10, x10, #8
L0097  ldur     x11, [x10, #-8]
L0098  cmp      x11, x1
L0099  b.eq     L0107
L0100  subs     x9, x9, #1
L0101  add      x10, x10, #0x10
L0102  b.ne     L0097
L0103  mov      w2, #0xe
L0104  mov      x0, x19
L0105  bl       ext_0008
L0106  b        L0111
L0107  ldr      w9, [x10]
L0108  add      w9, w9, #0xe
L0109  add      x8, x8, w9, sxtw #4
L0110  add      x0, x8, #0x138
L0111  ldp      x6, x5, [x0]
L0112  mov      x0, x19
L0113  mov      x1, x20
L0114  ldp      x19, x30, [sp, #0x20]
L0115  ldp      x21, x20, [sp, #0x10]
L0116  mov      w3, #1
L0117  mov      w4, #1
L0118  mov      w2, wzr
L0119  ldp      x23, x22, [sp], #0x30
L0120  br       x6
L0121  bl       ext_0009
