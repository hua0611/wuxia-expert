; 98610  BuffFuncActorMoveAddBuff::OnCreate()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xc87]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0033
L0007  adrp     x0, ext_00137
L0008  ldr      x0, [x0, #0x130]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0xb28]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0xa60]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00184
L0017  ldr      x0, [x0, #0xa68]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00184
L0020  ldr      x0, [x0, #0xa70]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0x698]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00023
L0026  ldr      x0, [x0, #0x558]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00184
L0029  ldr      x0, [x0, #0xa78]
L0030  bl       ext_00002
L0031  mov      w8, #1
L0032  strb     w8, [x20, #0xc87]
L0033  ldr      x8, [x19, #0x18]
L0034  cbz      x8, L0243
L0035  ldr      x9, [x8, #0x18]
L0036  cbz      x9, L0243
L0037  ldr      w10, [x9, #0x18]
L0038  cbz      w10, L0244
L0039  ldr      x9, [x9, #0x20]
L0040  str      x9, [x19, #0x38]
L0041  ldr      x20, [x8, #0x18]
L0042  cbz      x20, L0243
L0043  adrp     x21, ext_00001
L0044  ldr      x21, [x21, #0x698]
L0045  ldr      x0, [x21]
L0046  ldr      w8, [x0, #0xe0]
L0047  cbnz     w8, L0049
L0048  bl       ext_00016
L0049  ldr      w8, [x20, #0x18]
L0050  cmp      w8, #1
L0051  b.ls     L0244
L0052  add      x0, x20, #0x28
L0053  mov      x1, xzr
L0054  bl       FP::AsInt
L0055  ldr      x8, [x19, #0x18]
L0056  str      w0, [x19, #0x40]
L0057  cbz      x8, L0243
L0058  ldr      x8, [x8, #0x18]
L0059  cbz      x8, L0243
L0060  ldr      w9, [x8, #0x18]
L0061  cmp      w9, #2
L0062  b.ls     L0244
L0063  ldr      x20, [x8, #0x30]
L0064  mov      w0, #0x2710
L0065  mov      x1, xzr
L0066  bl       FP::op_Implicit
L0067  mov      x1, x0
L0068  mov      x0, x20
L0069  mov      x2, xzr
L0070  bl       FP::op_Division
L0071  ldr      x8, [x19, #0x18]
L0072  str      x0, [x19, #0x48]
L0073  cbz      x8, L0243
L0074  ldr      x8, [x8, #0x18]
L0075  cbz      x8, L0243
L0076  ldr      w9, [x8, #0x18]
L0077  cmp      w9, #3
L0078  b.ls     L0244
L0079  adrp     x20, ext_00023
L0080  ldr      x20, [x20, #0x558]
L0081  add      x0, x8, #0x38
L0082  mov      x1, xzr
L0083  bl       FP::AsInt
L0084  cmp      w0, #1
L0085  b.lt     L0108
L0086  mov      w1, w0
L0087  ldr      x0, [x19, #0x50]
L0088  cbz      x0, L0243
L0089  ldr      w10, [x0, #0x1c]
L0090  ldr      x8, [x0, #0x10]
L0091  ldr      x9, [x20]
L0092  add      w10, w10, #1
L0093  str      w10, [x0, #0x1c]
L0094  cbz      x8, L0243
L0095  ldrsw    x10, [x0, #0x18]
L0096  ldr      w11, [x8, #0x18]
L0097  cmp      w10, w11
L0098  b.hs     L0104
L0099  add      w9, w10, #1
L0100  add      x8, x8, x10, lsl #2
L0101  str      w9, [x0, #0x18]
L0102  str      w1, [x8, #0x20]
L0103  b        L0108
L0104  ldr      x8, [x9, #0x20]
L0105  ldr      x8, [x8, #0xc0]
L0106  ldr      x2, [x8, #0x70]
L0107  bl       ext_00088
L0108  ldr      x8, [x19, #0x18]
L0109  cbz      x8, L0243
L0110  ldr      x22, [x8, #0x18]
L0111  cbz      x22, L0243
L0112  ldr      x0, [x21]
L0113  ldr      w8, [x0, #0xe0]
L0114  cbnz     w8, L0116
L0115  bl       ext_00016
L0116  ldr      w8, [x22, #0x18]
L0117  cmp      w8, #4
L0118  b.ls     L0244
L0119  add      x0, x22, #0x40
L0120  mov      x1, xzr
L0121  bl       FP::AsInt
L0122  cmp      w0, #1
L0123  b.lt     L0146
L0124  mov      w1, w0
L0125  ldr      x0, [x19, #0x50]
L0126  cbz      x0, L0243
L0127  ldr      w10, [x0, #0x1c]
L0128  ldr      x8, [x0, #0x10]
L0129  ldr      x9, [x20]
L0130  add      w10, w10, #1
L0131  str      w10, [x0, #0x1c]
L0132  cbz      x8, L0243
L0133  ldrsw    x10, [x0, #0x18]
L0134  ldr      w11, [x8, #0x18]
L0135  cmp      w10, w11
L0136  b.hs     L0142
L0137  add      w9, w10, #1
L0138  add      x8, x8, x10, lsl #2
L0139  str      w9, [x0, #0x18]
L0140  str      w1, [x8, #0x20]
L0141  b        L0146
L0142  ldr      x8, [x9, #0x20]
L0143  ldr      x8, [x8, #0xc0]
L0144  ldr      x2, [x8, #0x70]
L0145  bl       ext_00088
L0146  ldr      x8, [x19, #0x18]
L0147  cbz      x8, L0243
L0148  ldr      x22, [x8, #0x18]
L0149  cbz      x22, L0243
L0150  ldr      x0, [x21]
L0151  ldr      w8, [x0, #0xe0]
L0152  cbnz     w8, L0154
L0153  bl       ext_00016
L0154  ldr      w8, [x22, #0x18]
L0155  cmp      w8, #5
L0156  b.ls     L0244
L0157  add      x0, x22, #0x48
L0158  mov      x1, xzr
L0159  bl       FP::AsInt
L0160  cmp      w0, #1
L0161  b.lt     L0184
L0162  mov      w1, w0
L0163  ldr      x0, [x19, #0x50]
L0164  cbz      x0, L0243
L0165  ldr      w10, [x0, #0x1c]
L0166  ldr      x8, [x0, #0x10]
L0167  ldr      x9, [x20]
L0168  add      w10, w10, #1
L0169  str      w10, [x0, #0x1c]
L0170  cbz      x8, L0243
L0171  ldrsw    x10, [x0, #0x18]
L0172  ldr      w11, [x8, #0x18]
L0173  cmp      w10, w11
L0174  b.hs     L0180
L0175  add      w9, w10, #1
L0176  add      x8, x8, x10, lsl #2
L0177  str      w9, [x0, #0x18]
L0178  str      w1, [x8, #0x20]
L0179  b        L0184
L0180  ldr      x8, [x9, #0x20]
L0181  ldr      x8, [x8, #0xc0]
L0182  ldr      x2, [x8, #0x70]
L0183  bl       ext_00088
L0184  ldr      x0, [x21]
L0185  ldr      w8, [x0, #0xe0]
L0186  cbnz     w8, L0189
L0187  bl       ext_00016
L0188  ldr      x0, [x21]
L0189  ldr      x8, [x0, #0xb8]
L0190  ldr      x9, [x8, #8]
L0191  ldr      x8, [x19, #0x20]
L0192  str      x9, [x19, #0x58]
L0193  cbz      x8, L0243
L0194  adrp     x9, ext_00137
L0195  ldr      x9, [x9, #0x130]
L0196  adrp     x21, ext_00184
L0197  ldr      x20, [x8, #0x200]
L0198  ldr      x0, [x9]
L0199  ldr      x21, [x21, #0xa68]
L0200  bl       ext_00004
L0201  ldr      x2, [x21]
L0202  mov      x1, x19
L0203  mov      x3, xzr
L0204  mov      x21, x0
L0205  bl       ext_00170
L0206  cbz      x20, L0243
L0207  adrp     x8, ext_00184
L0208  ldr      x8, [x8, #0xa60]
L0209  ldr      x3, [x19, #0x20]
L0210  mov      w1, #0xa
L0211  mov      x0, x20
L0212  ldr      x4, [x8]
L0213  mov      x2, x21
L0214  bl       ext_00209
L0215  ldr      x8, [x19, #0x20]
L0216  cbz      x8, L0243
L0217  ldr      x8, [x8, #0x10]
L0218  cbz      x8, L0243
L0219  adrp     x9, ext_00023
L0220  ldr      x9, [x9, #0xb28]
L0221  adrp     x21, ext_00184
L0222  ldr      x20, [x8, #0x58]
L0223  ldr      x0, [x9]
L0224  ldr      x21, [x21, #0xa70]
L0225  bl       ext_00004
L0226  ldr      x2, [x21]
L0227  mov      x1, x19
L0228  mov      x3, xzr
L0229  mov      x21, x0
L0230  bl       ext_00024
L0231  cbz      x20, L0243
L0232  adrp     x8, ext_00184
L0233  ldr      x8, [x8, #0xa78]
L0234  add      x1, x19, #0x60
L0235  mov      x0, x20
L0236  mov      x3, x21
L0237  ldr      x2, [x8]
L0238  ldp      x19, x30, [sp, #0x20]
L0239  ldp      x21, x20, [sp, #0x10]
L0240  mov      x4, xzr
L0241  ldr      x22, [sp], #0x30
L0242  b        FTimerMgr::CreateLoopFrameTimer
L0243  bl       ext_00011
L0244  bl       ext_00012

; 98611  BuffFuncActorMoveAddBuff::OnUpdate()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xc88]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xc88]
L0011  ldr      x8, [x19, #0x20]
L0012  cbz      x8, L0042
L0013  ldr      x8, [x8, #0x10]
L0014  cbz      x8, L0042
L0015  adrp     x9, ext_00001
L0016  ldr      x9, [x9, #0x698]
L0017  ldr      x20, [x8, #0x20]
L0018  ldr      x21, [x19, #0x58]
L0019  ldr      x0, [x9]
L0020  ldr      w8, [x0, #0xe0]
L0021  cbnz     w8, L0023
L0022  bl       ext_00016
L0023  mov      x0, x20
L0024  mov      x1, x21
L0025  mov      x2, xzr
L0026  bl       FP::op_Subtraction
L0027  ldr      x1, [x19, #0x38]
L0028  mov      x2, xzr
L0029  bl       FP::op_GreaterThanOrEqual
L0030  tbz      w0, #0, L0039
L0031  mov      x0, x19
L0032  bl       BuffFuncActorMoveAddBuff::TryTriggerBuff
L0033  ldr      x8, [x19, #0x20]
L0034  cbz      x8, L0042
L0035  ldr      x8, [x8, #0x10]
L0036  cbz      x8, L0042
L0037  ldr      x8, [x8, #0x20]
L0038  str      x8, [x19, #0x58]
L0039  ldp      x19, x30, [sp, #0x10]
L0040  ldp      x21, x20, [sp], #0x20
L0041  ret
L0042  bl       ext_00011

; 98612  BuffFuncActorMoveAddBuff::OnActorStateChange(oldVal, newVal)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xc89]
L0004  mov      w20, w2
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xc89]
L0012  cmp      w20, #2
L0013  b.ne     L0020
L0014  ldr      x8, [x19, #0x20]
L0015  cbz      x8, L0034
L0016  ldr      x8, [x8, #0x10]
L0017  cbz      x8, L0034
L0018  add      x8, x8, #0x20
L0019  b        L0029
L0020  adrp     x20, ext_00001
L0021  ldr      x20, [x20, #0x698]
L0022  ldr      x0, [x20]
L0023  ldr      w8, [x0, #0xe0]
L0024  cbnz     w8, L0027
L0025  bl       ext_00016
L0026  ldr      x0, [x20]
L0027  ldr      x8, [x0, #0xb8]
L0028  add      x8, x8, #8
L0029  ldr      x8, [x8]
L0030  str      x8, [x19, #0x58]
L0031  ldp      x19, x30, [sp, #0x10]
L0032  ldp      x21, x20, [sp], #0x20
L0033  ret
L0034  bl       ext_00011

; 98613  BuffFuncActorMoveAddBuff::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xc8a]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00137
L0007  ldr      x0, [x0, #0x130]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xa80]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xa68]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xc8a]
L0017  ldr      x8, [x19, #0x20]
L0018  cbz      x8, L0050
L0019  adrp     x9, ext_00137
L0020  ldr      x9, [x9, #0x130]
L0021  adrp     x21, ext_00184
L0022  ldr      x20, [x8, #0x200]
L0023  ldr      x0, [x9]
L0024  ldr      x21, [x21, #0xa68]
L0025  bl       ext_00004
L0026  ldr      x2, [x21]
L0027  mov      x1, x19
L0028  mov      x3, xzr
L0029  mov      x21, x0
L0030  bl       ext_00170
L0031  cbz      x20, L0050
L0032  adrp     x8, ext_00184
L0033  ldr      x8, [x8, #0xa80]
L0034  mov      w1, #0xa
L0035  mov      x0, x20
L0036  mov      x2, x21
L0037  ldr      x3, [x8]
L0038  bl       ext_00210
L0039  ldr      x8, [x19, #0x20]
L0040  cbz      x8, L0050
L0041  ldr      x8, [x8, #0x10]
L0042  cbz      x8, L0050
L0043  ldr      x0, [x8, #0x58]
L0044  cbz      x0, L0050
L0045  add      x1, x19, #0x60
L0046  ldp      x19, x30, [sp, #0x10]
L0047  mov      x2, xzr
L0048  ldp      x21, x20, [sp], #0x20
L0049  b        FTimerMgr::DestroyTimer
L0050  bl       ext_00011

; 98614  BuffFuncActorMoveAddBuff::TryTriggerBuff()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  ldr      x0, [x0, #0x20]
L0003  ldr      x1, [x19, #0x48]
L0004  mov      x2, xzr
L0005  bl       BuffFuncHelper::CanTrigger
L0006  tbz      w0, #0, L0016
L0007  ldr      w0, [x19, #0x40]
L0008  ldr      x1, [x19, #0x50]
L0009  ldr      x2, [x19, #0x20]
L0010  mov      x3, xzr
L0011  mov      w4, wzr
L0012  mov      w5, wzr
L0013  mov      x6, xzr
L0014  ldp      x19, x30, [sp], #0x10
L0015  b        BuffFuncHelper::TriggerBuff
L0016  ldp      x19, x30, [sp], #0x10
L0017  ret

; 98615  BuffFuncActorMoveAddBuff::.ctor()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x23, ext_00023
L0005  adrp     x20, ext_00194
L0006  adrp     x21, ext_00001
L0007  ldrb     w8, [x22, #0xc8b]
L0008  ldr      x23, [x23, #0x580]
L0009  ldr      x20, [x20, #0x1a0]
L0010  ldr      x21, [x21, #0x698]
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0024
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00194
L0017  ldr      x0, [x0, #0x1a0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00023
L0020  ldr      x0, [x0, #0x580]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x22, #0xc8b]
L0024  ldr      x0, [x23]
L0025  bl       ext_00004
L0026  ldr      x2, [x20]
L0027  mov      w1, #3
L0028  mov      x20, x0
L0029  bl       ext_00195
L0030  str      x20, [x19, #0x50]
L0031  ldr      x0, [x21]
L0032  ldr      w8, [x0, #0xe0]
L0033  cbnz     w8, L0036
L0034  bl       ext_00016
L0035  ldr      x0, [x21]
L0036  ldr      x8, [x0, #0xb8]
L0037  mov      x0, x19
L0038  mov      x1, xzr
L0039  ldr      x8, [x8, #8]
L0040  str      x8, [x19, #0x58]
L0041  ldp      x19, x30, [sp, #0x20]
L0042  ldp      x21, x20, [sp, #0x10]
L0043  ldp      x23, x22, [sp], #0x30
L0044  b        ext_00015
