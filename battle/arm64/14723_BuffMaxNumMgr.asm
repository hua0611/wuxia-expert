; 99168  BuffMaxNumMgr::OnBuffHolderAdd(buffId, buffMaxNum, buffMgr)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0xe0d]
L0006  mov      x19, x3
L0007  mov      w20, w2
L0008  mov      w21, w1
L0009  mov      x22, x0
L0010  tbnz     w8, #0, L0040
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x2e0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0x2e8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00241
L0018  ldr      x0, [x0, #0x2f0]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00241
L0021  ldr      x0, [x0, #0x2f8]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00241
L0024  ldr      x0, [x0, #0x300]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00241
L0027  ldr      x0, [x0, #0x308]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00241
L0030  ldr      x0, [x0, #0x310]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00241
L0033  ldr      x0, [x0, #0x318]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00241
L0036  ldr      x0, [x0, #0x320]
L0037  bl       ext_00002
L0038  mov      w8, #1
L0039  strb     w8, [x23, #0xe0d]
L0040  cmp      w20, #1
L0041  str      xzr, [sp, #8]
L0042  b.lt     L0143
L0043  cbz      x19, L0143
L0044  ldr      x0, [x22, #0x10]
L0045  cbz      x0, L0142
L0046  adrp     x8, ext_00241
L0047  ldr      x8, [x8, #0x2e8]
L0048  add      x2, sp, #8
L0049  mov      w1, w21
L0050  ldr      x3, [x8]
L0051  bl       ext_00013
L0052  tbz      w0, #0, L0062
L0053  ldr      x0, [sp, #8]
L0054  cbz      x0, L0142
L0055  adrp     x8, ext_00241
L0056  ldr      x8, [x8, #0x2f8]
L0057  mov      x1, x19
L0058  ldr      x2, [x8]
L0059  bl       ext_00072
L0060  tbz      w0, #0, L0081
L0061  b        L0143
L0062  adrp     x8, ext_00241
L0063  ldr      x8, [x8, #0x320]
L0064  adrp     x23, ext_00241
L0065  ldr      x0, [x8]
L0066  ldr      x23, [x23, #0x308]
L0067  bl       ext_00004
L0068  ldr      x2, [x23]
L0069  mov      w1, #2
L0070  mov      x23, x0
L0071  bl       ext_00073
L0072  str      x23, [sp, #8]
L0073  ldr      x0, [x22, #0x10]
L0074  cbz      x0, L0142
L0075  adrp     x8, ext_00241
L0076  ldr      x8, [x8, #0x2e0]
L0077  mov      w1, w21
L0078  mov      x2, x23
L0079  ldr      x3, [x8]
L0080  bl       ext_00090
L0081  ldr      x0, [sp, #8]
L0082  cbz      x0, L0142
L0083  adrp     x9, ext_00241
L0084  ldr      x9, [x9, #0x2f0]
L0085  ldr      w10, [x0, #0x1c]
L0086  ldr      x8, [x0, #0x10]
L0087  ldr      x9, [x9]
L0088  add      w10, w10, #1
L0089  str      w10, [x0, #0x1c]
L0090  cbz      x8, L0142
L0091  ldrsw    x10, [x0, #0x18]
L0092  ldr      w11, [x8, #0x18]
L0093  cmp      w10, w11
L0094  b.hs     L0100
L0095  add      w9, w10, #1
L0096  add      x8, x8, x10, lsl #3
L0097  str      w9, [x0, #0x18]
L0098  str      x19, [x8, #0x20]
L0099  b        L0105
L0100  ldr      x8, [x9, #0x20]
L0101  mov      x1, x19
L0102  ldr      x8, [x8, #0xc0]
L0103  ldr      x2, [x8, #0x70]
L0104  bl       ext_00075
L0105  ldr      x0, [sp, #8]
L0106  cbz      x0, L0142
L0107  adrp     x23, ext_00241
L0108  adrp     x24, ext_00241
L0109  ldr      x23, [x23, #0x318]
L0110  ldr      x24, [x24, #0x300]
L0111  ldr      w8, [x0, #0x18]
L0112  cmp      w8, w20
L0113  b.le     L0143
L0114  ldr      x2, [x23]
L0115  mov      w1, wzr
L0116  bl       ext_00039
L0117  cbz      x0, L0135
L0118  mov      x22, x0
L0119  cmp      x0, x19
L0120  b.eq     L0135
L0121  mov      x0, x22
L0122  mov      w1, w21
L0123  mov      x2, xzr
L0124  bl       BuffManger::RmvBuff
L0125  ldr      x0, [sp, #8]
L0126  cbz      x0, L0142
L0127  ldr      w8, [x0, #0x18]
L0128  cmp      w8, #1
L0129  b.lt     L0140
L0130  ldr      x2, [x23]
L0131  mov      w1, wzr
L0132  bl       ext_00039
L0133  cmp      x0, x22
L0134  b.ne     L0140
L0135  ldr      x0, [sp, #8]
L0136  cbz      x0, L0142
L0137  ldr      x2, [x24]
L0138  mov      w1, wzr
L0139  bl       ext_00086
L0140  ldr      x0, [sp, #8]
L0141  cbnz     x0, L0111
L0142  bl       ext_00011
L0143  ldp      x19, x30, [sp, #0x30]
L0144  ldp      x21, x20, [sp, #0x20]
L0145  ldp      x23, x22, [sp, #0x10]
L0146  ldr      x24, [sp], #0x40
L0147  ret

; 99169  BuffMaxNumMgr::OnBuffHolderRemove(buffId, buffMgr)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xe0e]
L0005  mov      x21, x2
L0006  mov      w19, w1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0x328]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0x2e8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00241
L0016  ldr      x0, [x0, #0x330]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00241
L0019  ldr      x0, [x0, #0x310]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x22, #0xe0e]
L0023  str      xzr, [sp, #8]
L0024  cbz      x21, L0054
L0025  ldr      x0, [x20, #0x10]
L0026  cbz      x0, L0058
L0027  adrp     x8, ext_00241
L0028  ldr      x8, [x8, #0x2e8]
L0029  add      x2, sp, #8
L0030  mov      w1, w19
L0031  ldr      x3, [x8]
L0032  bl       ext_00013
L0033  tbz      w0, #0, L0054
L0034  ldr      x0, [sp, #8]
L0035  cbz      x0, L0058
L0036  adrp     x8, ext_00241
L0037  ldr      x8, [x8, #0x330]
L0038  mov      x1, x21
L0039  ldr      x2, [x8]
L0040  bl       ext_00115
L0041  tbz      w0, #0, L0054
L0042  ldr      x8, [sp, #8]
L0043  cbz      x8, L0058
L0044  ldr      w8, [x8, #0x18]
L0045  cmp      w8, #0
L0046  b.gt     L0054
L0047  ldr      x0, [x20, #0x10]
L0048  cbz      x0, L0058
L0049  adrp     x8, ext_00241
L0050  ldr      x8, [x8, #0x328]
L0051  mov      w1, w19
L0052  ldr      x2, [x8]
L0053  bl       ext_00268
L0054  ldp      x19, x30, [sp, #0x20]
L0055  ldp      x21, x20, [sp, #0x10]
L0056  ldr      x22, [sp], #0x30
L0057  ret
L0058  bl       ext_00011

; 99170  BuffMaxNumMgr::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00241
L0005  adrp     x20, ext_00241
L0006  ldrb     w8, [x21, #0xe0f]
L0007  ldr      x22, [x22, #0x338]
L0008  ldr      x20, [x20, #0x340]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x340]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0x338]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xe0f]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x1, [x20]
L0022  mov      x20, x0
L0023  bl       ext_00006
L0024  str      x20, [x19, #0x10]
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  mov      x1, xzr
L0029  ldr      x22, [sp], #0x30
L0030  b        ext_00015
