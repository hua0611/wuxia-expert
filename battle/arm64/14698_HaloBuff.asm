; 98955  HaloBuff::OnCreate()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xd76]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0024
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0xb28]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0xa0]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00023
L0017  ldr      x0, [x0, #0x558]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00241
L0020  ldr      x0, [x0, #0xa8]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x20, #0xd76]
L0024  ldr      x8, [x19, #0x18]
L0025  cbz      x8, L0158
L0026  ldr      x9, [x8, #0x18]
L0027  cbz      x9, L0158
L0028  ldr      w10, [x9, #0x18]
L0029  cbz      w10, L0159
L0030  ldr      x9, [x9, #0x20]
L0031  str      x9, [x19, #0x38]
L0032  ldr      x21, [x8, #0x18]
L0033  cbz      x21, L0158
L0034  adrp     x20, ext_00001
L0035  ldr      x20, [x20, #0x698]
L0036  ldr      x0, [x20]
L0037  ldr      w8, [x0, #0xe0]
L0038  cbnz     w8, L0040
L0039  bl       ext_00016
L0040  ldr      w8, [x21, #0x18]
L0041  cmp      w8, #1
L0042  b.ls     L0159
L0043  add      x0, x21, #0x28
L0044  mov      x1, xzr
L0045  bl       FP::AsInt
L0046  ldr      x8, [x19, #0x18]
L0047  str      w0, [x19, #0x40]
L0048  cbz      x8, L0158
L0049  ldr      x9, [x8, #0x18]
L0050  cbz      x9, L0158
L0051  ldr      w10, [x9, #0x18]
L0052  cmp      w10, #2
L0053  b.ls     L0159
L0054  ldr      x9, [x9, #0x30]
L0055  str      x9, [x19, #0x48]
L0056  ldr      x8, [x8, #0x18]
L0057  cbz      x8, L0158
L0058  ldr      w9, [x8, #0x18]
L0059  cmp      w9, #3
L0060  b.ls     L0159
L0061  adrp     x21, ext_00023
L0062  ldr      x21, [x21, #0x558]
L0063  add      x0, x8, #0x38
L0064  mov      x1, xzr
L0065  bl       FP::AsInt
L0066  cmp      w0, #1
L0067  b.lt     L0090
L0068  mov      w1, w0
L0069  ldr      x0, [x19, #0x50]
L0070  cbz      x0, L0158
L0071  ldr      w10, [x0, #0x1c]
L0072  ldr      x8, [x0, #0x10]
L0073  ldr      x9, [x21]
L0074  add      w10, w10, #1
L0075  str      w10, [x0, #0x1c]
L0076  cbz      x8, L0158
L0077  ldrsw    x10, [x0, #0x18]
L0078  ldr      w11, [x8, #0x18]
L0079  cmp      w10, w11
L0080  b.hs     L0086
L0081  add      w9, w10, #1
L0082  add      x8, x8, x10, lsl #2
L0083  str      w9, [x0, #0x18]
L0084  str      w1, [x8, #0x20]
L0085  b        L0090
L0086  ldr      x8, [x9, #0x20]
L0087  ldr      x8, [x8, #0xc0]
L0088  ldr      x2, [x8, #0x70]
L0089  bl       ext_00088
L0090  ldr      x8, [x19, #0x18]
L0091  cbz      x8, L0158
L0092  ldr      x22, [x8, #0x18]
L0093  cbz      x22, L0158
L0094  ldr      x0, [x20]
L0095  ldr      w8, [x0, #0xe0]
L0096  cbnz     w8, L0098
L0097  bl       ext_00016
L0098  ldr      w8, [x22, #0x18]
L0099  cmp      w8, #4
L0100  b.ls     L0159
L0101  add      x0, x22, #0x40
L0102  mov      x1, xzr
L0103  bl       FP::AsInt
L0104  cmp      w0, #1
L0105  b.lt     L0128
L0106  mov      w1, w0
L0107  ldr      x0, [x19, #0x50]
L0108  cbz      x0, L0158
L0109  ldr      w10, [x0, #0x1c]
L0110  ldr      x8, [x0, #0x10]
L0111  ldr      x9, [x21]
L0112  add      w10, w10, #1
L0113  str      w10, [x0, #0x1c]
L0114  cbz      x8, L0158
L0115  ldrsw    x10, [x0, #0x18]
L0116  ldr      w11, [x8, #0x18]
L0117  cmp      w10, w11
L0118  b.hs     L0124
L0119  add      w9, w10, #1
L0120  add      x8, x8, x10, lsl #2
L0121  str      w9, [x0, #0x18]
L0122  str      w1, [x8, #0x20]
L0123  b        L0128
L0124  ldr      x8, [x9, #0x20]
L0125  ldr      x8, [x8, #0xc0]
L0126  ldr      x2, [x8, #0x70]
L0127  bl       ext_00088
L0128  mov      x0, x19
L0129  mov      x1, xzr
L0130  bl       BuffBaseFunc::get_Context
L0131  cbz      x0, L0158
L0132  adrp     x8, ext_00023
L0133  ldr      x8, [x8, #0xb28]
L0134  ldr      x21, [x0, #0x58]
L0135  adrp     x22, ext_00241
L0136  ldr      x20, [x19, #0x48]
L0137  ldr      x0, [x8]
L0138  ldr      x22, [x22, #0xa0]
L0139  bl       ext_00004
L0140  ldr      x2, [x22]
L0141  mov      x1, x19
L0142  mov      x3, xzr
L0143  mov      x22, x0
L0144  bl       ext_00024
L0145  cbz      x21, L0158
L0146  adrp     x8, ext_00241
L0147  ldr      x8, [x8, #0xa8]
L0148  add      x1, x19, #0x58
L0149  mov      x0, x21
L0150  mov      x3, x20
L0151  ldr      x2, [x8]
L0152  ldp      x19, x30, [sp, #0x20]
L0153  ldp      x21, x20, [sp, #0x10]
L0154  mov      x4, x22
L0155  mov      x5, xzr
L0156  ldr      x22, [sp], #0x30
L0157  b        FTimerMgr::CreateLoopTimer
L0158  bl       ext_00011
L0159  bl       ext_00012

; 98956  HaloBuff::OnCheck()
L0000  sub      sp, sp, #0x80
L0001  str      x24, [sp, #0x40]
L0002  stp      x23, x22, [sp, #0x50]
L0003  stp      x21, x20, [sp, #0x60]
L0004  stp      x19, x30, [sp, #0x70]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xd77]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0029
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xf88]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xf90]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xf98]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0xfa0]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00023
L0022  ldr      x0, [x0, #0x538]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00023
L0025  ldr      x0, [x0, #0x548]
L0026  bl       ext_00002
L0027  mov      w8, #1
L0028  strb     w8, [x20, #0xd77]
L0029  stp      xzr, xzr, [sp, #0x28]
L0030  str      xzr, [sp, #0x20]
L0031  ldr      x8, [x19, #0x20]
L0032  cbz      x8, L0094
L0033  ldrb     w8, [x8, #0x89]
L0034  cbz      w8, L0086
L0035  mov      x0, x19
L0036  bl       HaloBuff::FillTarget
L0037  ldr      x0, [x19, #0x60]
L0038  cbz      x0, L0094
L0039  adrp     x8, ext_00001
L0040  ldr      x8, [x8, #0xfa0]
L0041  adrp     x22, ext_00001
L0042  adrp     x23, ext_00023
L0043  adrp     x21, ext_00001
L0044  ldr      x1, [x8]
L0045  ldr      x22, [x22, #0xf90]
L0046  ldr      x23, [x23, #0x548]
L0047  ldr      x21, [x21, #0xf88]
L0048  add      x8, sp, #8
L0049  bl       ext_00126
L0050  ldur     q0, [sp, #8]
L0051  ldr      x8, [sp, #0x18]
L0052  str      q0, [sp, #0x20]
L0053  str      x8, [sp, #0x30]
L0054  ldr      x1, [x22]
L0055  add      x0, sp, #0x20
L0056  bl       ext_00127
L0057  tbz      w0, #0, L0083
L0058  ldr      x8, [x19, #0x50]
L0059  cbz      x8, L0082
L0060  ldr      x24, [sp, #0x30]
L0061  mov      w20, wzr
L0062  ldr      w9, [x8, #0x18]
L0063  cmp      w20, w9
L0064  b.ge     L0054
L0065  ldr      x2, [x23]
L0066  mov      x0, x8
L0067  mov      w1, w20
L0068  bl       ext_00193
L0069  mov      w1, w0
L0070  cbz      x24, L0092
L0071  ldr      x0, [x24, #0xa0]
L0072  cbz      x0, L0093
L0073  ldr      x2, [x19, #0x20]
L0074  mov      w3, wzr
L0075  mov      w4, wzr
L0076  mov      w5, wzr
L0077  mov      w6, wzr
L0078  bl       BuffManger::AddBuff
L0079  ldr      x8, [x19, #0x50]
L0080  add      w20, w20, #1
L0081  cbnz     x8, L0062
L0082  bl       ext_00011
L0083  ldr      x1, [x21]
L0084  add      x0, sp, #0x20
L0085  bl       ext_00128
L0086  ldp      x19, x30, [sp, #0x70]
L0087  ldp      x21, x20, [sp, #0x60]
L0088  ldp      x23, x22, [sp, #0x50]
L0089  ldr      x24, [sp, #0x40]
L0090  add      sp, sp, #0x80
L0091  ret
L0092  bl       ext_00011
L0093  bl       ext_00011
L0094  bl       ext_00011
L0095  b        L0100
L0096  b        L0100
L0097  b        L0100
L0098  b        L0100
L0099  b        L0100
L0100  mov      x19, x0
L0101  cmp      w1, #1
L0102  b.ne     L0113
L0103  mov      x0, x19
L0104  bl       ext_00129
L0105  ldr      x20, [x0]
L0106  bl       ext_00130
L0107  ldr      x1, [x21]
L0108  add      x0, sp, #0x20
L0109  bl       ext_00128
L0110  cbz      x20, L0086
L0111  mov      x0, x20
L0112  bl       ext_00131
L0113  mov      x20, xzr
L0114  b        L0116
L0115  mov      x19, x0
L0116  ldr      x1, [x21]
L0117  add      x0, sp, #0x20
L0118  bl       ext_00128
L0119  cbnz     x20, L0122
L0120  mov      x0, x19
L0121  bl       ext_00132
L0122  mov      x0, x20
L0123  bl       ext_00131
L0124  bl       ext_00133

; 98957  HaloBuff::FillTarget()
L0000  sub      sp, sp, #0x80
L0001  str      x24, [sp, #0x40]
L0002  stp      x23, x22, [sp, #0x50]
L0003  stp      x21, x20, [sp, #0x60]
L0004  stp      x19, x30, [sp, #0x70]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xd78]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0032
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xf88]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xf90]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xf98]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00137
L0019  ldr      x0, [x0, #0x70]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0xf00]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0xec8]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00001
L0028  ldr      x0, [x0, #0xfa0]
L0029  bl       ext_00002
L0030  mov      w8, #1
L0031  strb     w8, [x20, #0xd78]
L0032  stp      xzr, xzr, [sp, #0x28]
L0033  str      xzr, [sp, #0x20]
L0034  ldr      x8, [x19, #0x60]
L0035  cbz      x8, L0189
L0036  ldp      w2, w9, [x8, #0x18]
L0037  add      w9, w9, #1
L0038  cmp      w2, #1
L0039  stp      wzr, w9, [x8, #0x18]
L0040  b.lt     L0045
L0041  ldr      x0, [x8, #0x10]
L0042  mov      w1, wzr
L0043  mov      x3, xzr
L0044  bl       ext_00059
L0045  ldr      w8, [x19, #0x40]
L0046  sub      w8, w8, #1
L0047  cmp      w8, #3
L0048  b.hi     L0181
L0049  adrp     x9, ext_00114
L0050  add      x9, x9, #0xce4
L0051  adrp     x23, ext_00137
L0052  adr      x10, L0057
L0053  ldrb     w11, [x9, x8]
L0054  add      x10, x10, x11, lsl #2
L0055  ldr      x23, [x23, #0x70]
L0056  br       x10
L0057  mov      x0, x19
L0058  mov      x1, xzr
L0059  bl       BuffBaseFunc::get_Context
L0060  cbz      x0, L0189
L0061  ldr      x21, [x19, #0x20]
L0062  ldr      x20, [x0, #0x40]
L0063  ldr      x22, [x19, #0x38]
L0064  mov      x1, xzr
L0065  mov      x0, x21
L0066  bl       ActorEntityHelper::GetSelfSide
L0067  cbnz     x20, L0164
L0068  b        L0189
L0069  mov      x0, x19
L0070  mov      x1, xzr
L0071  bl       BuffBaseFunc::get_Context
L0072  cbz      x0, L0189
L0073  ldr      x0, [x0, #0x40]
L0074  cbz      x0, L0189
L0075  ldr      x2, [x19, #0x38]
L0076  ldr      x1, [x19, #0x20]
L0077  mov      x3, xzr
L0078  bl       ActorEntityMgr::GetAllTarget
L0079  b        L0171
L0080  mov      x0, x19
L0081  mov      x1, xzr
L0082  bl       BuffBaseFunc::get_Context
L0083  cbz      x0, L0189
L0084  ldr      x21, [x19, #0x20]
L0085  ldr      x20, [x0, #0x40]
L0086  ldr      x22, [x19, #0x38]
L0087  mov      x1, xzr
L0088  mov      x0, x21
L0089  bl       ActorEntityHelper::GetSelfSide
L0090  cbz      x20, L0189
L0091  mov      x3, x0
L0092  and      x4, x1, #0xffffffff
L0093  mov      x0, x20
L0094  mov      x1, x21
L0095  mov      x2, x22
L0096  mov      x5, xzr
L0097  bl       ActorEntityMgr::GetDistanceTarget
L0098  cbz      x0, L0189
L0099  adrp     x8, ext_00001
L0100  ldr      x8, [x8, #0xfa0]
L0101  adrp     x23, ext_00001
L0102  adrp     x24, ext_00001
L0103  adrp     x22, ext_00001
L0104  ldr      x1, [x8]
L0105  ldr      x23, [x23, #0xf90]
L0106  ldr      x24, [x24, #0xf00]
L0107  ldr      x22, [x22, #0xf88]
L0108  add      x8, sp, #8
L0109  bl       ext_00126
L0110  ldur     q0, [sp, #8]
L0111  ldr      x8, [sp, #0x18]
L0112  str      q0, [sp, #0x20]
L0113  str      x8, [sp, #0x30]
L0114  ldr      x1, [x23]
L0115  add      x0, sp, #0x20
L0116  bl       ext_00127
L0117  tbz      w0, #0, L0178
L0118  ldr      x20, [sp, #0x30]
L0119  cbz      x20, L0187
L0120  mov      x0, x20
L0121  mov      x1, xzr
L0122  bl       ActorEntity::get_ActorID
L0123  mov      w21, w0
L0124  ldr      x0, [x19, #0x20]
L0125  cbz      x0, L0188
L0126  mov      x1, xzr
L0127  bl       ActorEntity::get_ActorID
L0128  cmp      w21, w0
L0129  b.eq     L0114
L0130  ldr      x0, [x19, #0x60]
L0131  cbz      x0, L0190
L0132  ldr      w10, [x0, #0x1c]
L0133  ldr      x8, [x0, #0x10]
L0134  ldr      x9, [x24]
L0135  add      w10, w10, #1
L0136  str      w10, [x0, #0x1c]
L0137  cbz      x8, L0191
L0138  ldrsw    x10, [x0, #0x18]
L0139  ldr      w11, [x8, #0x18]
L0140  cmp      w10, w11
L0141  b.hs     L0147
L0142  add      w9, w10, #1
L0143  add      x8, x8, x10, lsl #3
L0144  str      w9, [x0, #0x18]
L0145  str      x20, [x8, #0x20]
L0146  b        L0114
L0147  ldr      x8, [x9, #0x20]
L0148  ldr      x8, [x8, #0xc0]
L0149  ldr      x2, [x8, #0x70]
L0150  mov      x1, x20
L0151  bl       ext_00075
L0152  b        L0114
L0153  mov      x0, x19
L0154  mov      x1, xzr
L0155  bl       BuffBaseFunc::get_Context
L0156  cbz      x0, L0189
L0157  ldr      x21, [x19, #0x20]
L0158  ldr      x20, [x0, #0x40]
L0159  ldr      x22, [x19, #0x38]
L0160  mov      x1, xzr
L0161  mov      x0, x21
L0162  bl       ActorEntityHelper::GetEnemySide
L0163  cbz      x20, L0189
L0164  mov      x3, x0
L0165  and      x4, x1, #0xffffffff
L0166  mov      x0, x20
L0167  mov      x1, x21
L0168  mov      x2, x22
L0169  mov      x5, xzr
L0170  bl       ActorEntityMgr::GetDistanceTarget
L0171  ldr      x8, [x19, #0x60]
L0172  cbz      x8, L0189
L0173  ldr      x2, [x23]
L0174  mov      x1, x0
L0175  mov      x0, x8
L0176  bl       ext_00155
L0177  b        L0181
L0178  ldr      x1, [x22]
L0179  add      x0, sp, #0x20
L0180  bl       ext_00128
L0181  ldp      x19, x30, [sp, #0x70]
L0182  ldp      x21, x20, [sp, #0x60]
L0183  ldp      x23, x22, [sp, #0x50]
L0184  ldr      x24, [sp, #0x40]
L0185  add      sp, sp, #0x80
L0186  ret
L0187  bl       ext_00011
L0188  bl       ext_00011
L0189  bl       ext_00011
L0190  bl       ext_00011
L0191  bl       ext_00011
L0192  b        L0198
L0193  b        L0198
L0194  b        L0198
L0195  b        L0198
L0196  b        L0198
L0197  b        L0198
L0198  mov      x19, x0
L0199  cmp      w1, #1
L0200  b.ne     L0211
L0201  mov      x0, x19
L0202  bl       ext_00129
L0203  ldr      x20, [x0]
L0204  bl       ext_00130
L0205  ldr      x1, [x22]
L0206  add      x0, sp, #0x20
L0207  bl       ext_00128
L0208  cbz      x20, L0181
L0209  mov      x0, x20
L0210  bl       ext_00131
L0211  mov      x20, xzr
L0212  b        L0214
L0213  mov      x19, x0
L0214  ldr      x1, [x22]
L0215  add      x0, sp, #0x20
L0216  bl       ext_00128
L0217  cbnz     x20, L0220
L0218  mov      x0, x19
L0219  bl       ext_00132
L0220  mov      x0, x20
L0221  bl       ext_00131
L0222  bl       ext_00133

; 98958  HaloBuff::OnDestroy()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  ldr      x8, [x19, #0x58]!
L0003  cbz      x8, L0013
L0004  mov      x1, xzr
L0005  bl       BuffBaseFunc::get_Context
L0006  cbz      x0, L0015
L0007  ldr      x0, [x0, #0x58]
L0008  cbz      x0, L0015
L0009  mov      x1, x19
L0010  mov      x2, xzr
L0011  ldp      x19, x30, [sp], #0x10
L0012  b        FTimerMgr::DestroyTimer
L0013  ldp      x19, x30, [sp], #0x10
L0014  ret
L0015  bl       ext_00011

; 98959  HaloBuff::.ctor()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  adrp     x24, ext_00023
L0006  adrp     x20, ext_00194
L0007  adrp     x22, ext_00001
L0008  adrp     x21, ext_00001
L0009  ldrb     w8, [x23, #0xd79]
L0010  ldr      x24, [x24, #0x580]
L0011  ldr      x20, [x20, #0x1a0]
L0012  ldr      x22, [x22, #0xea8]
L0013  ldr      x21, [x21, #0xea0]
L0014  mov      x19, x0
L0015  tbnz     w8, #0, L0030
L0016  adrp     x0, ext_00194
L0017  ldr      x0, [x0, #0x1a0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xea0]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00023
L0023  ldr      x0, [x0, #0x580]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00001
L0026  ldr      x0, [x0, #0xea8]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x23, #0xd79]
L0030  ldr      x0, [x24]
L0031  bl       ext_00004
L0032  ldr      x2, [x20]
L0033  mov      w1, #2
L0034  mov      x20, x0
L0035  bl       ext_00195
L0036  str      x20, [x19, #0x50]
L0037  ldr      x0, [x22]
L0038  bl       ext_00004
L0039  ldr      x1, [x21]
L0040  mov      x20, x0
L0041  bl       ext_00055
L0042  str      x20, [x19, #0x60]
L0043  mov      x0, x19
L0044  ldp      x19, x30, [sp, #0x30]
L0045  ldp      x21, x20, [sp, #0x20]
L0046  ldp      x23, x22, [sp, #0x10]
L0047  mov      x1, xzr
L0048  ldr      x24, [sp], #0x40
L0049  b        BuffBaseFunc::.ctor
