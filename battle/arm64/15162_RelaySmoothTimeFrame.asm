; 102158  RelaySmoothTimeFrame::get_SmoothWindowCount()
L0000  ldr      w0, [x0, #0x3c]
L0001  ret

; 102159  RelaySmoothTimeFrame::BindSource(fps, frameSet)
L0000  sub      sp, sp, #0x90
L0001  stp      d11, d10, [sp, #0x20]
L0002  stp      d9, d8, [sp, #0x30]
L0003  str      x26, [sp, #0x40]
L0004  stp      x25, x24, [sp, #0x50]
L0005  stp      x23, x22, [sp, #0x60]
L0006  stp      x21, x20, [sp, #0x70]
L0007  stp      x19, x30, [sp, #0x80]
L0008  adrp     x21, ext_00000
L0009  ldrb     w8, [x21, #0xaf6]
L0010  mov      x19, x2
L0011  mov      w22, w1
L0012  mov      x20, x0
L0013  tbnz     w8, #0, L0037
L0014  adrp     x0, ext_00023
L0015  ldr      x0, [x0, #0x498]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x698]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00018
L0021  ldr      x0, [x0, #0xbf0]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00023
L0024  ldr      x0, [x0, #0x40]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00018
L0027  ldr      x0, [x0, #0xb58]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00023
L0030  ldr      x0, [x0, #0x110]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00202
L0033  ldr      x0, [x0, #0xdc0]
L0034  bl       ext_00002
L0035  mov      w8, #1
L0036  strb     w8, [x21, #0xaf6]
L0037  scvtf    s0, w22
L0038  fmov     s10, #1.00000000
L0039  fmov     s11, #3.00000000
L0040  fmov     s1, #6.00000000
L0041  fdiv     s0, s10, s0
L0042  fmul     s2, s0, s11
L0043  fmul     s8, s0, s1
L0044  stp      s2, s0, [x20, #0x24]
L0045  str      s8, [x20, #0x1c]
L0046  cbz      x19, L0229
L0047  adrp     x23, ext_00001
L0048  adrp     x26, ext_00023
L0049  ldr      x23, [x23, #0x698]
L0050  ldr      x26, [x26, #0x40]
L0051  mov      x0, x19
L0052  mov      x1, xzr
L0053  bl       RelayFrameDataSet::get_SvrFps
L0054  ldr      x8, [x23]
L0055  mov      x21, x0
L0056  ldr      w9, [x8, #0xe0]
L0057  cbnz     w9, L0060
L0058  mov      x0, x8
L0059  bl       ext_00016
L0060  adrp     x25, ext_00018
L0061  adrp     x24, ext_00018
L0062  ldr      x25, [x25, #0xb58]
L0063  ldr      x24, [x24, #0xbf0]
L0064  mov      x0, x21
L0065  mov      x1, xzr
L0066  bl       FP::op_Explicit
L0067  ldr      x0, [x26]
L0068  mov      v9.16b, v0.16b
L0069  ldr      w8, [x0, #0xe0]
L0070  cbnz     w8, L0072
L0071  bl       ext_00016
L0072  fdiv     s0, s10, s9
L0073  fmul     s1, s0, s11
L0074  mov      v0.16b, v8.16b
L0075  mov      x0, xzr
L0076  bl       ext_00511
L0077  adrp     x8, ext_00500
L0078  str      s0, [x20, #0x1c]
L0079  ldr      s0, [x20, #0x28]
L0080  ldr      s1, [x8, #0xf7c]
L0081  str      x19, [x20, #0x30]
L0082  ldr      w10, [x19, #0x14]
L0083  mov      w9, #0x7f800000
L0084  fdiv     s0, s1, s0
L0085  fmov     s1, w9
L0086  mov      w8, #-0x80000000
L0087  fcvtzs   w9, s0
L0088  fcmp     s0, s1
L0089  csel     w8, w8, w9, eq
L0090  cmp      w10, #0
L0091  add      w8, w10, w8
L0092  cinc     w9, w10, lt
L0093  stp      w8, w10, [x20, #0x10]
L0094  asr      w8, w9, #1
L0095  add      w8, w8, #2
L0096  str      wzr, [x20, #0x50]
L0097  stp      wzr, w10, [x20, #0x38]
L0098  str      w8, [x20, #0x20]
L0099  stp      xzr, xzr, [x20, #0x40]
L0100  ldr      x0, [x25]
L0101  mov      w1, #6
L0102  bl       ext_00007
L0103  mov      x21, x0
L0104  ldr      x0, [x24]
L0105  add      x1, sp, #0x4c
L0106  str      w22, [sp, #0x4c]
L0107  bl       ext_00040
L0108  cbz      x21, L0229
L0109  mov      x22, x0
L0110  cbz      x0, L0116
L0111  ldr      x8, [x21]
L0112  mov      x0, x22
L0113  ldr      x1, [x8, #0x40]
L0114  bl       ext_00019
L0115  cbz      x0, L0226
L0116  ldr      w8, [x21, #0x18]
L0117  cbz      w8, L0225
L0118  adrp     x25, ext_00023
L0119  ldr      x25, [x25, #0x110]
L0120  str      x22, [x21, #0x20]
L0121  ldr      w8, [x20, #0x24]
L0122  add      x1, sp, #0x48
L0123  ldr      x0, [x25]
L0124  str      w8, [sp, #0x48]
L0125  bl       ext_00040
L0126  mov      x22, x0
L0127  cbz      x0, L0133
L0128  ldr      x8, [x21]
L0129  mov      x0, x22
L0130  ldr      x1, [x8, #0x40]
L0131  bl       ext_00019
L0132  cbz      x0, L0226
L0133  ldr      w8, [x21, #0x18]
L0134  cmp      w8, #1
L0135  b.ls     L0225
L0136  str      x22, [x21, #0x28]
L0137  ldr      w8, [x20, #0x1c]
L0138  ldr      x0, [x25]
L0139  add      x1, sp, #0x1c
L0140  str      w8, [sp, #0x1c]
L0141  bl       ext_00040
L0142  mov      x22, x0
L0143  cbz      x0, L0149
L0144  ldr      x8, [x21]
L0145  mov      x0, x22
L0146  ldr      x1, [x8, #0x40]
L0147  bl       ext_00019
L0148  cbz      x0, L0226
L0149  ldr      w8, [x21, #0x18]
L0150  cmp      w8, #2
L0151  b.ls     L0225
L0152  str      x22, [x21, #0x30]
L0153  ldr      w8, [x20, #0x14]
L0154  ldr      x0, [x24]
L0155  add      x1, sp, #0x18
L0156  str      w8, [sp, #0x18]
L0157  bl       ext_00040
L0158  mov      x22, x0
L0159  cbz      x0, L0165
L0160  ldr      x8, [x21]
L0161  mov      x0, x22
L0162  ldr      x1, [x8, #0x40]
L0163  bl       ext_00019
L0164  cbz      x0, L0226
L0165  ldr      w8, [x21, #0x18]
L0166  cmp      w8, #3
L0167  b.ls     L0225
L0168  str      x22, [x21, #0x38]
L0169  ldr      w8, [x20, #0x10]
L0170  ldr      x0, [x24]
L0171  add      x1, sp, #0x14
L0172  str      w8, [sp, #0x14]
L0173  bl       ext_00040
L0174  mov      x20, x0
L0175  cbz      x0, L0181
L0176  ldr      x8, [x21]
L0177  mov      x0, x20
L0178  ldr      x1, [x8, #0x40]
L0179  bl       ext_00019
L0180  cbz      x0, L0226
L0181  ldr      w8, [x21, #0x18]
L0182  cmp      w8, #4
L0183  b.ls     L0225
L0184  mov      x0, x19
L0185  mov      x1, xzr
L0186  str      x20, [x21, #0x40]
L0187  bl       RelayFrameDataSet::get_SvrFps
L0188  ldr      x8, [x23]
L0189  str      x0, [sp, #8]
L0190  add      x1, sp, #8
L0191  mov      x0, x8
L0192  bl       ext_00040
L0193  mov      x19, x0
L0194  cbz      x0, L0200
L0195  ldr      x8, [x21]
L0196  mov      x0, x19
L0197  ldr      x1, [x8, #0x40]
L0198  bl       ext_00019
L0199  cbz      x0, L0226
L0200  ldr      w8, [x21, #0x18]
L0201  cmp      w8, #5
L0202  b.ls     L0225
L0203  adrp     x8, ext_00023
L0204  ldr      x8, [x8, #0x498]
L0205  str      x19, [x21, #0x48]
L0206  adrp     x19, ext_00202
L0207  ldr      x0, [x8]
L0208  ldr      w8, [x0, #0xe0]
L0209  ldr      x19, [x19, #0xdc0]
L0210  cbnz     w8, L0212
L0211  bl       ext_00016
L0212  ldr      x0, [x19]
L0213  mov      x1, x21
L0214  mov      x2, xzr
L0215  bl       ext_00334
L0216  ldp      x19, x30, [sp, #0x80]
L0217  ldp      x21, x20, [sp, #0x70]
L0218  ldp      x23, x22, [sp, #0x60]
L0219  ldp      x25, x24, [sp, #0x50]
L0220  ldr      x26, [sp, #0x40]
L0221  ldp      d9, d8, [sp, #0x30]
L0222  ldp      d11, d10, [sp, #0x20]
L0223  add      sp, sp, #0x90
L0224  ret
L0225  bl       ext_00012
L0226  bl       ext_00020
L0227  mov      x1, xzr
L0228  bl       ext_00021
L0229  bl       ext_00011

; 102160  RelaySmoothTimeFrame::ResetWindow()
L0000  ldr      w8, [x0, #0x14]
L0001  stp      xzr, xzr, [x0, #0x40]
L0002  str      wzr, [x0, #0x50]
L0003  stp      wzr, w8, [x0, #0x38]
L0004  ret

; 102161  RelaySmoothTimeFrame::OnExtendWindow(nowTime)
L0000  ret

; 102162  RelaySmoothTimeFrame::CheckRefreshWindowCount(frameId, nowTime, expandWindow, reduceWindow)
L0000  str      d8, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  mov      x19, x0
L0004  ldr      x0, [x0, #0x30]
L0005  cbz      x0, L0069
L0006  mov      x1, xzr
L0007  mov      x20, x3
L0008  mov      x21, x2
L0009  mov      v8.16b, v0.16b
L0010  bl       RelayFrameDataSet::get_FrameCountInQueue
L0011  strb     wzr, [x21]
L0012  strb     wzr, [x20]
L0013  ldr      w8, [x19, #0x3c]
L0014  cmp      w0, w8
L0015  b.le     L0025
L0016  ldr      w9, [x19, #0x10]
L0017  cmp      w0, w9
L0018  csel     w9, w9, w0, gt
L0019  cmp      w9, w8
L0020  str      w9, [x19, #0x3c]
L0021  b.le     L0065
L0022  mov      w8, #1
L0023  strb     w8, [x21]
L0024  b        L0065
L0025  ldr      w9, [x19, #0x4c]
L0026  cmp      w0, w9
L0027  b.le     L0030
L0028  mov      w9, w0
L0029  str      w0, [x19, #0x4c]
L0030  ldr      w10, [x19, #0x48]
L0031  cmp      w10, #1
L0032  b.lt     L0036
L0033  cmp      w0, w10
L0034  b.lt     L0037
L0035  b        L0039
L0036  str      s8, [x19, #0x44]
L0037  mov      w10, w0
L0038  str      w0, [x19, #0x48]
L0039  ldr      s0, [x19, #0x44]
L0040  ldr      s1, [x19, #0x1c]
L0041  fadd     s0, s0, s1
L0042  fcmp     s0, s8
L0043  b.pl     L0065
L0044  cmp      w9, w8
L0045  ldp      w11, w12, [x19, #0x14]
L0046  csel     w9, w8, w9, gt
L0047  sub      w9, w9, w10
L0048  add      w10, w9, #1
L0049  cmp      w10, w11
L0050  csinc    w9, w11, w9, lt
L0051  sub      w8, w8, w12
L0052  cmp      w8, w9
L0053  b.lt     L0057
L0054  str      w8, [x19, #0x3c]
L0055  mov      w8, #1
L0056  strb     w8, [x20]
L0057  ldr      w8, [x19, #0x50]
L0058  ldr      w9, [x19, #0x20]
L0059  add      w8, w8, #1
L0060  cmp      w8, w9
L0061  str      w8, [x19, #0x50]
L0062  b.lt     L0065
L0063  str      xzr, [x19, #0x48]
L0064  str      wzr, [x19, #0x50]
L0065  ldp      x19, x30, [sp, #0x20]
L0066  ldp      x21, x20, [sp, #0x10]
L0067  ldr      d8, [sp], #0x30
L0068  ret
L0069  bl       ext_00011

; 102163  RelaySmoothTimeFrame::CanRunNextFrame(frameId, unityFrameCount, reduceWindow)
L0000  str      d8, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0xaf7]
L0006  mov      x20, x3
L0007  mov      w22, w2
L0008  mov      w21, w1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0016
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x9d0]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x23, #0xaf7]
L0016  strb     wzr, [sp, #0xc]
L0017  ldr      x0, [x19, #0x30]
L0018  cbz      x0, L0110
L0019  mov      x1, xzr
L0020  bl       RelayFrameDataSet::get_FrameCountInQueue
L0021  ldr      x8, [x19, #0x30]
L0022  cbz      x8, L0110
L0023  mov      w23, w0
L0024  mov      x0, x8
L0025  mov      w1, w21
L0026  mov      x2, xzr
L0027  bl       RelayFrameDataSet::CanRunNextFrame
L0028  strb     wzr, [x20]
L0029  ldr      w8, [x19, #0x38]
L0030  mov      w21, w0
L0031  cmp      w8, w22
L0032  b.ne     L0038
L0033  tbz      w21, #0, L0097
L0034  ldr      w8, [x19, #0x3c]
L0035  cmp      w23, w8
L0036  b.lt     L0097
L0037  b        L0104
L0038  str      w22, [x19, #0x38]
L0039  adrp     x22, ext_00000
L0040  ldrb     w8, [x22, #0x6ec]
L0041  cbnz     w8, L0047
L0042  adrp     x0, ext_00001
L0043  ldr      x0, [x0, #0xa00]
L0044  bl       ext_00002
L0045  mov      w8, #1
L0046  strb     w8, [x22, #0x6ec]
L0047  adrp     x8, ext_00001
L0048  ldr      x8, [x8, #0xa00]
L0049  ldr      x8, [x8]
L0050  ldr      x8, [x8, #0xb8]
L0051  ldr      x22, [x8]
L0052  cbz      x22, L0110
L0053  adrp     x10, ext_00001
L0054  ldr      x8, [x22]
L0055  ldr      x10, [x10, #0x9d0]
L0056  ldrh     w9, [x8, #0x12e]
L0057  ldr      x1, [x10]
L0058  cbz      x9, L0067
L0059  ldr      x10, [x8, #0xb0]
L0060  add      x10, x10, #8
L0061  ldur     x11, [x10, #-8]
L0062  cmp      x11, x1
L0063  b.eq     L0071
L0064  subs     x9, x9, #1
L0065  add      x10, x10, #0x10
L0066  b.ne     L0061
L0067  mov      w2, #3
L0068  mov      x0, x22
L0069  bl       ext_00042
L0070  b        L0075
L0071  ldr      w9, [x10]
L0072  add      w9, w9, #3
L0073  add      x8, x8, w9, sxtw #4
L0074  add      x0, x8, #0x138
L0075  ldp      x8, x1, [x0]
L0076  mov      x0, x22
L0077  blr      x8
L0078  ldr      s1, [x19, #0x40]
L0079  fcmp     s0, s1
L0080  b.lt     L0097
L0081  add      x2, sp, #0xc
L0082  mov      x0, x19
L0083  mov      x3, x20
L0084  mov      v8.16b, v0.16b
L0085  bl       RelaySmoothTimeFrame::CheckRefreshWindowCount
L0086  tbz      w21, #0, L0097
L0087  ldr      s0, [x19, #0x40]
L0088  fmov     s1, #1.00000000
L0089  fcmp     s0, s1
L0090  b.le     L0099
L0091  ldp      s2, s1, [x19, #0x24]
L0092  fadd     s2, s0, s2
L0093  fcmp     s2, s8
L0094  b.pl     L0102
L0095  fadd     s0, s8, s1
L0096  b        L0103
L0097  mov      w0, wzr
L0098  b        L0105
L0099  ldr      s0, [x19, #0x28]
L0100  fadd     s0, s8, s0
L0101  b        L0103
L0102  fadd     s0, s0, s1
L0103  str      s0, [x19, #0x40]
L0104  mov      w0, #1
L0105  ldp      x19, x30, [sp, #0x30]
L0106  ldp      x21, x20, [sp, #0x20]
L0107  ldp      x23, x22, [sp, #0x10]
L0108  ldr      d8, [sp], #0x40
L0109  ret
L0110  bl       ext_00011

; 102164  RelaySmoothTimeFrame::.ctor()
L0000  mov      w8, #1
L0001  mov      w9, #5
L0002  mov      x1, xzr
L0003  str      w8, [x0, #0x18]
L0004  str      w9, [x0, #0x20]
L0005  b        ext_00015
