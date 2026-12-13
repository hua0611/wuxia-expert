; 101124  BattleGlobalAttrData::ClearData()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x8cb]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00191
L0007  ldr      x0, [x0, #0xca0]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x8cb]
L0011  ldr      x0, [x19, #0x10]
L0012  cbz      x0, L0019
L0013  adrp     x8, ext_00191
L0014  ldr      x8, [x8, #0xca0]
L0015  ldp      x19, x30, [sp, #0x10]
L0016  ldr      x1, [x8]
L0017  ldr      x20, [sp], #0x20
L0018  b        ext_00266
L0019  bl       ext_00011

; 101125  BattleGlobalAttrData::SetOwner(actor)
L0000  str      x1, [x0, #0x18]
L0001  ret

; 101126  BattleGlobalAttrData::AddAttrData(cfg)
L0000  sub      sp, sp, #0x50
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_00000
L0006  ldrb     w8, [x21, #0x8cc]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0036
L0010  adrp     x0, ext_00191
L0011  ldr      x0, [x0, #0xca8]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00191
L0014  ldr      x0, [x0, #0xc18]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0xcb0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00191
L0020  ldr      x0, [x0, #0xcb8]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00191
L0023  ldr      x0, [x0, #0xcc0]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00137
L0026  ldr      x0, [x0, #0x3d0]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00137
L0029  ldr      x0, [x0, #0x3d8]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00191
L0032  ldr      x0, [x0, #0xcc8]
L0033  bl       ext_00002
L0034  mov      w8, #1
L0035  strb     w8, [x21, #0x8cc]
L0036  str      xzr, [sp, #8]
L0037  cbz      x19, L0131
L0038  ldr      x8, [x19, #0x18]
L0039  cbz      x8, L0131
L0040  ldr      x0, [x20, #0x10]
L0041  cbz      x0, L0131
L0042  adrp     x9, ext_00191
L0043  ldr      x9, [x9, #0xc18]
L0044  ldrsh    w21, [x8, #0x10]
L0045  add      x2, sp, #8
L0046  ldr      x3, [x9]
L0047  mov      w1, w21
L0048  bl       ext_00013
L0049  tbnz     w0, #0, L0068
L0050  adrp     x8, ext_00191
L0051  ldr      x8, [x8, #0xcc8]
L0052  adrp     x22, ext_00191
L0053  ldr      x0, [x8]
L0054  ldr      x22, [x22, #0xcc0]
L0055  bl       ext_00004
L0056  ldr      x1, [x22]
L0057  mov      x22, x0
L0058  bl       ext_00055
L0059  str      x22, [sp, #8]
L0060  ldr      x0, [x20, #0x10]
L0061  cbz      x0, L0131
L0062  adrp     x8, ext_00191
L0063  ldr      x8, [x8, #0xcb0]
L0064  mov      w1, w21
L0065  mov      x2, x22
L0066  ldr      x3, [x8]
L0067  bl       ext_00010
L0068  ldr      x0, [sp, #8]
L0069  cbz      x0, L0131
L0070  adrp     x24, ext_00137
L0071  adrp     x23, ext_00191
L0072  adrp     x22, ext_00191
L0073  ldr      x24, [x24, #0x3d8]
L0074  ldr      x23, [x23, #0xca8]
L0075  ldr      x22, [x22, #0xcb8]
L0076  mov      w25, wzr
L0077  mov      w20, wzr
L0078  ldr      w8, [x0, #0x18]
L0079  cmp      w20, w8
L0080  b.ge     L0097
L0081  ldr      x2, [x24]
L0082  mov      w1, w20
L0083  bl       ext_00039
L0084  cbz      x0, L0131
L0085  mov      x1, x19
L0086  mov      x21, x0
L0087  bl       BattleGlobalAttrElem::Equals
L0088  tbz      w0, #0, L0093
L0089  mov      x0, x21
L0090  mov      x1, x19
L0091  bl       BattleGlobalAttrElem::CalImpact
L0092  mov      w25, #1
L0093  ldr      x0, [sp, #8]
L0094  add      w20, w20, #1
L0095  cbnz     x0, L0078
L0096  b        L0131
L0097  tbnz     w25, #0, L0125
L0098  ldr      x0, [x23]
L0099  bl       ext_00004
L0100  mov      x1, x19
L0101  mov      x20, x0
L0102  bl       BattleGlobalAttrElem::.ctor
L0103  ldr      x0, [sp, #8]
L0104  cbz      x0, L0131
L0105  ldr      w10, [x0, #0x1c]
L0106  ldr      x8, [x0, #0x10]
L0107  ldr      x9, [x22]
L0108  add      w10, w10, #1
L0109  str      w10, [x0, #0x1c]
L0110  cbz      x8, L0131
L0111  ldrsw    x10, [x0, #0x18]
L0112  ldr      w11, [x8, #0x18]
L0113  cmp      w10, w11
L0114  b.hs     L0120
L0115  add      w9, w10, #1
L0116  add      x8, x8, x10, lsl #3
L0117  str      w9, [x0, #0x18]
L0118  str      x20, [x8, #0x20]
L0119  b        L0125
L0120  ldr      x8, [x9, #0x20]
L0121  mov      x1, x20
L0122  ldr      x8, [x8, #0xc0]
L0123  ldr      x2, [x8, #0x70]
L0124  bl       ext_00075
L0125  ldp      x19, x30, [sp, #0x40]
L0126  ldp      x21, x20, [sp, #0x30]
L0127  ldp      x23, x22, [sp, #0x20]
L0128  ldp      x25, x24, [sp, #0x10]
L0129  add      sp, sp, #0x50
L0130  ret
L0131  bl       ext_00011

; 101127  BattleGlobalAttrData::GetAttrValue(type)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x8cd]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0xc18]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00137
L0015  ldr      x0, [x0, #0x3d0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00137
L0018  ldr      x0, [x0, #0x3d8]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x21, #0x8cd]
L0022  str      xzr, [sp, #8]
L0023  ldr      x0, [x20, #0x10]
L0024  cbz      x0, L0058
L0025  adrp     x8, ext_00191
L0026  ldr      x8, [x8, #0xc18]
L0027  adrp     x20, ext_00001
L0028  add      x2, sp, #8
L0029  mov      w1, w19
L0030  ldr      x3, [x8]
L0031  ldr      x20, [x20, #0x698]
L0032  bl       ext_00013
L0033  tbz      w0, #0, L0046
L0034  ldr      x0, [sp, #8]
L0035  cbz      x0, L0058
L0036  ldr      w8, [x0, #0x18]
L0037  cbz      w8, L0046
L0038  adrp     x8, ext_00137
L0039  ldr      x8, [x8, #0x3d8]
L0040  mov      w1, wzr
L0041  ldr      x2, [x8]
L0042  bl       ext_00039
L0043  cbz      x0, L0058
L0044  add      x8, x0, #0x18
L0045  b        L0053
L0046  ldr      x0, [x20]
L0047  ldr      w8, [x0, #0xe0]
L0048  cbnz     w8, L0051
L0049  bl       ext_00016
L0050  ldr      x0, [x20]
L0051  ldr      x8, [x0, #0xb8]
L0052  add      x8, x8, #0x30
L0053  ldr      x0, [x8]
L0054  ldp      x19, x30, [sp, #0x20]
L0055  ldp      x21, x20, [sp, #0x10]
L0056  add      sp, sp, #0x30
L0057  ret
L0058  bl       ext_00011

; 101128  BattleGlobalAttrData::GetAddBuffTimeByBuffID(buffID)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x8ce]
L0006  mov      w19, w1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xc18]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00137
L0016  ldr      x0, [x0, #0x3d0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00137
L0019  ldr      x0, [x0, #0x3d8]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x21, #0x8ce]
L0023  str      xzr, [sp, #8]
L0024  ldr      x0, [x20, #0x10]
L0025  cbz      x0, L0064
L0026  adrp     x8, ext_00191
L0027  ldr      x8, [x8, #0xc18]
L0028  adrp     x22, ext_00001
L0029  add      x2, sp, #8
L0030  mov      w1, #0x6a
L0031  ldr      x3, [x8]
L0032  ldr      x22, [x22, #0x698]
L0033  bl       ext_00013
L0034  tbz      w0, #0, L0065
L0035  ldr      x0, [sp, #8]
L0036  cbz      x0, L0064
L0037  adrp     x23, ext_00137
L0038  ldr      x23, [x23, #0x3d8]
L0039  mov      w20, wzr
L0040  ldr      w8, [x0, #0x18]
L0041  cmp      w20, w8
L0042  b.ge     L0065
L0043  ldr      x2, [x23]
L0044  mov      w1, w20
L0045  bl       ext_00039
L0046  cbz      x0, L0064
L0047  ldr      x24, [x0, #0x28]
L0048  mov      x21, x0
L0049  cbz      x24, L0064
L0050  ldr      x0, [x22]
L0051  ldr      w8, [x0, #0xe0]
L0052  cbnz     w8, L0054
L0053  bl       ext_00016
L0054  ldr      w8, [x24, #0x18]
L0055  cbz      w8, L0080
L0056  add      x0, x24, #0x20
L0057  mov      x1, xzr
L0058  bl       FP::AsInt
L0059  cmp      w0, w19
L0060  b.eq     L0073
L0061  ldr      x0, [sp, #8]
L0062  add      w20, w20, #1
L0063  cbnz     x0, L0040
L0064  bl       ext_00011
L0065  ldr      x0, [x22]
L0066  ldr      w8, [x0, #0xe0]
L0067  cbnz     w8, L0070
L0068  bl       ext_00016
L0069  ldr      x0, [x22]
L0070  ldr      x8, [x0, #0xb8]
L0071  add      x8, x8, #0x30
L0072  b        L0074
L0073  add      x8, x21, #0x18
L0074  ldr      x0, [x8]
L0075  ldp      x19, x30, [sp, #0x30]
L0076  ldp      x21, x20, [sp, #0x20]
L0077  ldp      x23, x22, [sp, #0x10]
L0078  ldr      x24, [sp], #0x40
L0079  ret
L0080  bl       ext_00012

; 101129  BattleGlobalAttrData::GetRatioByTarget(target)
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x21, ext_00000
L0007  adrp     x26, ext_00001
L0008  ldrb     w8, [x21, #0x8cf]
L0009  ldr      x26, [x26, #0x698]
L0010  mov      x19, x1
L0011  mov      x20, x0
L0012  tbnz     w8, #0, L0027
L0013  adrp     x0, ext_00191
L0014  ldr      x0, [x0, #0xc18]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x698]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00137
L0020  ldr      x0, [x0, #0x3d0]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00137
L0023  ldr      x0, [x0, #0x3d8]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x21, #0x8cf]
L0027  ldr      x0, [x26]
L0028  str      xzr, [sp, #8]
L0029  ldr      w8, [x0, #0xe0]
L0030  cbnz     w8, L0033
L0031  bl       ext_00016
L0032  ldr      x0, [x26]
L0033  ldr      x8, [x20, #0x10]
L0034  cbz      x8, L0227
L0035  adrp     x10, ext_00191
L0036  ldr      x9, [x0, #0xb8]
L0037  ldr      x10, [x10, #0xc18]
L0038  add      x2, sp, #8
L0039  mov      w1, #0x65
L0040  ldr      x20, [x9, #0x30]
L0041  ldr      x3, [x10]
L0042  mov      x0, x8
L0043  bl       ext_00013
L0044  tbz      w0, #0, L0228
L0045  ldr      x0, [sp, #8]
L0046  cbz      x0, L0227
L0047  adrp     x27, ext_00137
L0048  ldr      x27, [x27, #0x3d8]
L0049  mov      w21, wzr
L0050  ldr      w8, [x0, #0x18]
L0051  cmp      w21, w8
L0052  b.ge     L0228
L0053  ldr      x2, [x27]
L0054  mov      w1, w21
L0055  bl       ext_00039
L0056  cbz      x0, L0227
L0057  ldr      x8, [x0, #0x28]
L0058  mov      x22, x0
L0059  cbz      x8, L0227
L0060  ldr      w9, [x8, #0x18]
L0061  cbz      w9, L0236
L0062  ldr      x0, [x26]
L0063  ldr      x23, [x8, #0x20]
L0064  ldr      w9, [x0, #0xe0]
L0065  cbnz     w9, L0067
L0066  bl       ext_00016
L0067  mov      w0, #2
L0068  mov      x1, xzr
L0069  bl       FP::op_Implicit
L0070  mov      x1, x0
L0071  mov      x0, x23
L0072  mov      x2, xzr
L0073  bl       FP::op_GreaterThanOrEqual
L0074  ldr      x8, [x22, #0x28]
L0075  cbz      x8, L0227
L0076  ldr      w9, [x8, #0x18]
L0077  cmp      w9, #1
L0078  b.ls     L0236
L0079  ldr      x24, [x8, #0x28]
L0080  mov      w23, w0
L0081  mov      w0, wzr
L0082  mov      x1, xzr
L0083  bl       FP::op_Implicit
L0084  mov      x1, x0
L0085  mov      x0, x24
L0086  mov      x2, xzr
L0087  bl       FP::op_GreaterThan
L0088  tbz      w0, #0, L0130
L0089  ldr      x8, [x22, #0x28]
L0090  cbz      x8, L0227
L0091  ldr      w9, [x8, #0x18]
L0092  cmp      w9, #1
L0093  b.ls     L0236
L0094  ldr      x0, [x26]
L0095  ldr      x24, [x8, #0x28]
L0096  ldr      w9, [x0, #0xe0]
L0097  cbnz     w9, L0099
L0098  bl       ext_00016
L0099  mov      w0, #1
L0100  mov      x1, xzr
L0101  bl       FP::op_Implicit
L0102  mov      x1, x0
L0103  mov      x0, x24
L0104  mov      x2, xzr
L0105  bl       FP::op_LessThan
L0106  tbz      w0, #0, L0130
L0107  cbz      x19, L0227
L0108  ldr      x8, [x19, #0x10]
L0109  cbz      x8, L0227
L0110  ldr      x0, [x8, #0x30]
L0111  cbz      x0, L0227
L0112  mov      x1, xzr
L0113  bl       TSRandom::Next01
L0114  ldr      x8, [x22, #0x28]
L0115  cbz      x8, L0227
L0116  ldr      w9, [x8, #0x18]
L0117  cmp      w9, #1
L0118  b.ls     L0236
L0119  mov      x24, x0
L0120  ldr      x0, [x26]
L0121  ldr      x25, [x8, #0x28]
L0122  ldr      w9, [x0, #0xe0]
L0123  cbnz     w9, L0125
L0124  bl       ext_00016
L0125  mov      x0, x24
L0126  mov      x1, x25
L0127  mov      x2, xzr
L0128  bl       FP::op_GreaterThan
L0129  tbnz     w0, #0, L0224
L0130  ldr      x8, [x22, #0x28]
L0131  cbz      x8, L0227
L0132  ldr      w9, [x8, #0x18]
L0133  cmp      w9, #2
L0134  b.ls     L0236
L0135  ldr      x0, [x26]
L0136  ldr      x24, [x8, #0x30]
L0137  ldr      w9, [x0, #0xe0]
L0138  cbnz     w9, L0140
L0139  bl       ext_00016
L0140  mov      w0, wzr
L0141  mov      x1, xzr
L0142  bl       FP::op_Implicit
L0143  mov      x1, x0
L0144  mov      x0, x24
L0145  mov      x2, xzr
L0146  bl       FP::op_GreaterThan
L0147  mov      w24, wzr
L0148  tbz      w0, #0, L0169
L0149  cbz      x19, L0227
L0150  ldr      x25, [x22, #0x28]
L0151  cbz      x25, L0227
L0152  ldr      x0, [x26]
L0153  ldr      x24, [x19, #0xa0]
L0154  ldr      w8, [x0, #0xe0]
L0155  cbnz     w8, L0157
L0156  bl       ext_00016
L0157  ldr      w8, [x25, #0x18]
L0158  cmp      w8, #2
L0159  b.ls     L0236
L0160  add      x0, x25, #0x30
L0161  mov      x1, xzr
L0162  bl       FP::AsInt
L0163  cbz      x24, L0227
L0164  mov      w1, w0
L0165  mov      x0, x24
L0166  mov      x2, xzr
L0167  bl       BuffManger::IsBuffStateSet
L0168  mov      w24, w0
L0169  ldr      x8, [x22, #0x28]
L0170  cbz      x8, L0227
L0171  ldr      w9, [x8, #0x18]
L0172  cmp      w9, #3
L0173  b.ls     L0236
L0174  ldr      x0, [x26]
L0175  ldr      x25, [x8, #0x38]
L0176  ldr      w9, [x0, #0xe0]
L0177  cbnz     w9, L0179
L0178  bl       ext_00016
L0179  mov      w0, wzr
L0180  mov      x1, xzr
L0181  bl       FP::op_Implicit
L0182  mov      x1, x0
L0183  mov      x0, x25
L0184  mov      x2, xzr
L0185  bl       FP::op_GreaterThan
L0186  mov      w8, w0
L0187  mov      w0, wzr
L0188  tbz      w8, #0, L0208
L0189  cbz      x19, L0227
L0190  ldr      x28, [x22, #0x28]
L0191  cbz      x28, L0227
L0192  ldr      x0, [x26]
L0193  ldr      x25, [x19, #0xa0]
L0194  ldr      w8, [x0, #0xe0]
L0195  cbnz     w8, L0197
L0196  bl       ext_00016
L0197  ldr      w8, [x28, #0x18]
L0198  cmp      w8, #3
L0199  b.ls     L0236
L0200  add      x0, x28, #0x38
L0201  mov      x1, xzr
L0202  bl       FP::AsInt
L0203  cbz      x25, L0227
L0204  mov      w1, w0
L0205  mov      x0, x25
L0206  mov      x2, xzr
L0207  bl       BuffManger::IsBuffStateSet
L0208  tbz      w23, #0, L0212
L0209  and      w8, w24, w0
L0210  tbnz     w8, #0, L0214
L0211  b        L0224
L0212  orr      w8, w24, w0
L0213  tbz      w8, #0, L0224
L0214  ldr      x0, [x26]
L0215  ldr      x22, [x22, #0x18]
L0216  ldr      w8, [x0, #0xe0]
L0217  cbnz     w8, L0219
L0218  bl       ext_00016
L0219  mov      x0, x20
L0220  mov      x1, x22
L0221  mov      x2, xzr
L0222  bl       FP::op_Addition
L0223  mov      x20, x0
L0224  ldr      x0, [sp, #8]
L0225  add      w21, w21, #1
L0226  cbnz     x0, L0050
L0227  bl       ext_00011
L0228  mov      x0, x20
L0229  ldp      x19, x30, [sp, #0x50]
L0230  ldp      x21, x20, [sp, #0x40]
L0231  ldp      x23, x22, [sp, #0x30]
L0232  ldp      x25, x24, [sp, #0x20]
L0233  ldp      x27, x26, [sp, #0x10]
L0234  ldr      x28, [sp], #0x60
L0235  ret
L0236  bl       ext_00012

; 101130  BattleGlobalAttrData::GetHPPercentByTarget(target)
L0000  sub      sp, sp, #0x60
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x21, ext_00000
L0007  adrp     x26, ext_00001
L0008  ldrb     w8, [x21, #0x8d0]
L0009  ldr      x26, [x26, #0x698]
L0010  mov      x19, x1
L0011  mov      x20, x0
L0012  tbnz     w8, #0, L0027
L0013  adrp     x0, ext_00191
L0014  ldr      x0, [x0, #0xc18]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x698]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00137
L0020  ldr      x0, [x0, #0x3d0]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00137
L0023  ldr      x0, [x0, #0x3d8]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x21, #0x8d0]
L0027  ldr      x0, [x26]
L0028  str      xzr, [sp, #8]
L0029  ldr      w8, [x0, #0xe0]
L0030  cbnz     w8, L0033
L0031  bl       ext_00016
L0032  ldr      x0, [x26]
L0033  ldr      x8, [x20, #0x10]
L0034  cbz      x8, L0153
L0035  adrp     x10, ext_00191
L0036  ldr      x9, [x0, #0xb8]
L0037  ldr      x10, [x10, #0xc18]
L0038  add      x2, sp, #8
L0039  mov      w1, #0x6d
L0040  ldr      x20, [x9, #0x30]
L0041  ldr      x3, [x10]
L0042  mov      x0, x8
L0043  bl       ext_00013
L0044  tbz      w0, #0, L0154
L0045  ldr      x0, [sp, #8]
L0046  cbz      x0, L0153
L0047  adrp     x27, ext_00137
L0048  ldr      x27, [x27, #0x3d8]
L0049  mov      w21, wzr
L0050  ldr      w8, [x0, #0x18]
L0051  cmp      w21, w8
L0052  b.ge     L0154
L0053  ldr      x2, [x27]
L0054  mov      w1, w21
L0055  bl       ext_00039
L0056  cbz      x0, L0153
L0057  ldr      x8, [x0, #0x28]
L0058  mov      x22, x0
L0059  cbz      x8, L0153
L0060  ldr      w9, [x8, #0x18]
L0061  cmp      w9, #2
L0062  b.ls     L0162
L0063  ldr      x0, [x26]
L0064  ldr      x23, [x8, #0x30]
L0065  ldr      w9, [x0, #0xe0]
L0066  cbnz     w9, L0068
L0067  bl       ext_00016
L0068  mov      w0, #1
L0069  mov      x1, xzr
L0070  bl       FP::op_Implicit
L0071  mov      x1, x0
L0072  mov      x0, x23
L0073  mov      x2, xzr
L0074  bl       FP::op_Inequality
L0075  tbz      w0, #0, L0100
L0076  cbz      x19, L0153
L0077  ldr      x8, [x19, #0x10]
L0078  cbz      x8, L0153
L0079  ldr      x0, [x8, #0x30]
L0080  cbz      x0, L0153
L0081  mov      x1, xzr
L0082  bl       TSRandom::Next01
L0083  ldr      x8, [x22, #0x28]
L0084  cbz      x8, L0153
L0085  ldr      w9, [x8, #0x18]
L0086  cmp      w9, #2
L0087  b.ls     L0162
L0088  mov      x23, x0
L0089  ldr      x0, [x26]
L0090  ldr      x24, [x8, #0x30]
L0091  ldr      w9, [x0, #0xe0]
L0092  cbnz     w9, L0094
L0093  bl       ext_00016
L0094  mov      x0, x23
L0095  mov      x1, x24
L0096  mov      x2, xzr
L0097  bl       FP::op_GreaterThan
L0098  tbz      w0, #0, L0101
L0099  b        L0150
L0100  cbz      x19, L0153
L0101  ldr      x8, [x19, #0x188]
L0102  cbz      x8, L0153
L0103  ldr      x9, [x22, #0x28]
L0104  cbz      x9, L0153
L0105  ldr      w10, [x9, #0x18]
L0106  cbz      w10, L0162
L0107  ldr      x0, [x26]
L0108  ldr      x23, [x8, #0x50]
L0109  ldr      x24, [x9, #0x20]
L0110  ldr      w8, [x0, #0xe0]
L0111  cbnz     w8, L0113
L0112  bl       ext_00016
L0113  mov      w0, #1
L0114  mov      x1, xzr
L0115  bl       FP::op_Implicit
L0116  mov      x1, x0
L0117  mov      x0, x24
L0118  mov      x2, xzr
L0119  bl       FP::op_GreaterThan
L0120  ldr      x8, [x22, #0x28]
L0121  cbz      x8, L0153
L0122  ldr      w9, [x8, #0x18]
L0123  cmp      w9, #1
L0124  b.ls     L0162
L0125  mov      w24, w0
L0126  ldr      x0, [x26]
L0127  ldr      x25, [x8, #0x28]
L0128  ldr      w9, [x0, #0xe0]
L0129  cbnz     w9, L0131
L0130  bl       ext_00016
L0131  mov      x0, x23
L0132  mov      x1, x25
L0133  mov      x2, xzr
L0134  tbz      w24, #0, L0138
L0135  bl       FP::op_GreaterThan
L0136  tbnz     w0, #0, L0140
L0137  b        L0150
L0138  bl       FP::op_LessThan
L0139  tbz      w0, #0, L0150
L0140  ldr      x0, [x26]
L0141  ldr      x22, [x22, #0x18]
L0142  ldr      w8, [x0, #0xe0]
L0143  cbnz     w8, L0145
L0144  bl       ext_00016
L0145  mov      x0, x20
L0146  mov      x1, x22
L0147  mov      x2, xzr
L0148  bl       FP::op_Addition
L0149  mov      x20, x0
L0150  ldr      x0, [sp, #8]
L0151  add      w21, w21, #1
L0152  cbnz     x0, L0050
L0153  bl       ext_00011
L0154  mov      x0, x20
L0155  ldp      x19, x30, [sp, #0x50]
L0156  ldp      x21, x20, [sp, #0x40]
L0157  ldp      x23, x22, [sp, #0x30]
L0158  ldp      x25, x24, [sp, #0x20]
L0159  ldp      x27, x26, [sp, #0x10]
L0160  add      sp, sp, #0x60
L0161  ret
L0162  bl       ext_00012

; 101131  BattleGlobalAttrData::GetBuffDotValAdditive(target, buffID)
L0000  sub      sp, sp, #0x60
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x22, ext_00000
L0007  ldrb     w8, [x22, #0x8d1]
L0008  mov      w19, w2
L0009  mov      x20, x1
L0010  mov      x21, x0
L0011  tbnz     w8, #0, L0026
L0012  adrp     x0, ext_00191
L0013  ldr      x0, [x0, #0xc18]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x698]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00137
L0019  ldr      x0, [x0, #0x3d0]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00137
L0022  ldr      x0, [x0, #0x3d8]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x22, #0x8d1]
L0026  str      xzr, [sp, #8]
L0027  ldr      x0, [x21, #0x10]
L0028  cbz      x0, L0143
L0029  adrp     x8, ext_00191
L0030  ldr      x8, [x8, #0xc18]
L0031  adrp     x26, ext_00001
L0032  add      x2, sp, #8
L0033  mov      w1, #0x6e
L0034  ldr      x3, [x8]
L0035  ldr      x26, [x26, #0x698]
L0036  bl       ext_00013
L0037  ldr      x8, [x26]
L0038  mov      w22, w0
L0039  ldr      w9, [x8, #0xe0]
L0040  cbnz     w9, L0044
L0041  mov      x0, x8
L0042  bl       ext_00016
L0043  ldr      x8, [x26]
L0044  ldr      x8, [x8, #0xb8]
L0045  ldr      x21, [x8, #0x30]
L0046  tbz      w22, #0, L0144
L0047  ldr      x0, [sp, #8]
L0048  cbz      x0, L0143
L0049  adrp     x27, ext_00137
L0050  ldr      x27, [x27, #0x3d8]
L0051  mov      w22, wzr
L0052  ldr      w8, [x0, #0x18]
L0053  cmp      w22, w8
L0054  b.ge     L0144
L0055  ldr      x2, [x27]
L0056  mov      w1, w22
L0057  bl       ext_00039
L0058  cbz      x0, L0143
L0059  ldr      x24, [x0, #0x28]
L0060  mov      x23, x0
L0061  cbz      x24, L0143
L0062  ldr      x0, [x26]
L0063  ldr      w8, [x0, #0xe0]
L0064  cbnz     w8, L0066
L0065  bl       ext_00016
L0066  ldr      w8, [x24, #0x18]
L0067  cbz      w8, L0152
L0068  add      x0, x24, #0x20
L0069  mov      x1, xzr
L0070  bl       FP::AsInt
L0071  cmp      w0, w19
L0072  b.ne     L0140
L0073  ldr      x8, [x23, #0x28]
L0074  cbz      x8, L0143
L0075  ldr      w9, [x8, #0x18]
L0076  cmp      w9, #1
L0077  b.ls     L0152
L0078  ldr      x0, [x26]
L0079  ldr      x24, [x8, #0x28]
L0080  ldr      w9, [x0, #0xe0]
L0081  cbnz     w9, L0084
L0082  bl       ext_00016
L0083  ldr      x0, [x26]
L0084  ldr      x8, [x0, #0xb8]
L0085  mov      x0, x24
L0086  mov      x2, xzr
L0087  ldr      x1, [x8, #0x30]
L0088  bl       FP::op_GreaterThan
L0089  tbz      w0, #0, L0130
L0090  ldr      x8, [x23, #0x28]
L0091  cbz      x8, L0143
L0092  ldr      w9, [x8, #0x18]
L0093  cmp      w9, #1
L0094  b.ls     L0152
L0095  ldr      x0, [x26]
L0096  ldr      x24, [x8, #0x28]
L0097  ldr      w9, [x0, #0xe0]
L0098  cbnz     w9, L0101
L0099  bl       ext_00016
L0100  ldr      x0, [x26]
L0101  ldr      x8, [x0, #0xb8]
L0102  mov      x0, x24
L0103  mov      x2, xzr
L0104  ldr      x1, [x8, #0x18]
L0105  bl       FP::op_LessThan
L0106  tbz      w0, #0, L0130
L0107  cbz      x20, L0143
L0108  ldr      x8, [x20, #0x10]
L0109  cbz      x8, L0143
L0110  ldr      x0, [x8, #0x30]
L0111  cbz      x0, L0143
L0112  mov      x1, xzr
L0113  bl       TSRandom::Next01
L0114  ldr      x8, [x23, #0x28]
L0115  cbz      x8, L0143
L0116  ldr      w9, [x8, #0x18]
L0117  cmp      w9, #1
L0118  b.ls     L0152
L0119  mov      x24, x0
L0120  ldr      x0, [x26]
L0121  ldr      x25, [x8, #0x28]
L0122  ldr      w9, [x0, #0xe0]
L0123  cbnz     w9, L0125
L0124  bl       ext_00016
L0125  mov      x0, x24
L0126  mov      x1, x25
L0127  mov      x2, xzr
L0128  bl       FP::op_GreaterThan
L0129  tbnz     w0, #0, L0140
L0130  ldr      x0, [x26]
L0131  ldr      x23, [x23, #0x18]
L0132  ldr      w8, [x0, #0xe0]
L0133  cbnz     w8, L0135
L0134  bl       ext_00016
L0135  mov      x0, x21
L0136  mov      x1, x23
L0137  mov      x2, xzr
L0138  bl       FP::op_Addition
L0139  mov      x21, x0
L0140  ldr      x0, [sp, #8]
L0141  add      w22, w22, #1
L0142  cbnz     x0, L0052
L0143  bl       ext_00011
L0144  mov      x0, x21
L0145  ldp      x19, x30, [sp, #0x50]
L0146  ldp      x21, x20, [sp, #0x40]
L0147  ldp      x23, x22, [sp, #0x30]
L0148  ldp      x25, x24, [sp, #0x20]
L0149  ldp      x27, x26, [sp, #0x10]
L0150  add      sp, sp, #0x60
L0151  ret
L0152  bl       ext_00012

; 101132  BattleGlobalAttrData::GetGlobalAttrElemList(type, useNewList)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0x8d2]
L0005  mov      w19, w2
L0006  mov      w20, w1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xc18]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00191
L0013  ldr      x0, [x0, #0xcd0]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00191
L0016  ldr      x0, [x0, #0xcc0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00191
L0019  ldr      x0, [x0, #0xcc8]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x22, #0x8d2]
L0023  str      xzr, [sp, #8]
L0024  ldr      x0, [x21, #0x10]
L0025  cbz      x0, L0059
L0026  adrp     x8, ext_00191
L0027  ldr      x8, [x8, #0xc18]
L0028  add      x2, sp, #8
L0029  mov      w1, w20
L0030  ldr      x3, [x8]
L0031  bl       ext_00013
L0032  tbz      w0, #0, L0051
L0033  tbz      w19, #0, L0053
L0034  adrp     x8, ext_00191
L0035  ldr      x8, [x8, #0xcc8]
L0036  adrp     x19, ext_00191
L0037  ldr      x0, [x8]
L0038  ldr      x19, [x19, #0xcc0]
L0039  bl       ext_00004
L0040  ldr      x1, [x19]
L0041  mov      x19, x0
L0042  bl       ext_00055
L0043  cbz      x19, L0059
L0044  adrp     x8, ext_00191
L0045  ldr      x8, [x8, #0xcd0]
L0046  ldr      x1, [sp, #8]
L0047  mov      x0, x19
L0048  ldr      x2, [x8]
L0049  bl       ext_00155
L0050  b        L0054
L0051  mov      x19, xzr
L0052  b        L0054
L0053  ldr      x19, [sp, #8]
L0054  mov      x0, x19
L0055  ldp      x19, x30, [sp, #0x20]
L0056  ldp      x21, x20, [sp, #0x10]
L0057  ldr      x22, [sp], #0x30
L0058  ret
L0059  bl       ext_00011

; 101133  BattleGlobalAttrData::GetBuffDescSpeed(buffId)
L0000  sub      sp, sp, #0x50
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_00000
L0006  adrp     x24, ext_00001
L0007  ldrb     w8, [x21, #0x8d3]
L0008  ldr      x24, [x24, #0x698]
L0009  mov      w19, w1
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0026
L0012  adrp     x0, ext_00191
L0013  ldr      x0, [x0, #0xc18]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x698]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00137
L0019  ldr      x0, [x0, #0x3d0]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00137
L0022  ldr      x0, [x0, #0x3d8]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x21, #0x8d3]
L0026  ldr      x0, [x24]
L0027  str      xzr, [sp, #8]
L0028  ldr      w8, [x0, #0xe0]
L0029  cbnz     w8, L0032
L0030  bl       ext_00016
L0031  ldr      x0, [x24]
L0032  ldr      x8, [x20, #0x10]
L0033  cbz      x8, L0078
L0034  adrp     x10, ext_00191
L0035  ldr      x9, [x0, #0xb8]
L0036  ldr      x10, [x10, #0xc18]
L0037  add      x2, sp, #8
L0038  mov      w1, #0x6b
L0039  ldr      x20, [x9, #0x30]
L0040  ldr      x3, [x10]
L0041  mov      x0, x8
L0042  bl       ext_00013
L0043  tbz      w0, #0, L0079
L0044  ldr      x0, [sp, #8]
L0045  cbz      x0, L0078
L0046  adrp     x25, ext_00137
L0047  ldr      x25, [x25, #0x3d8]
L0048  mov      w21, wzr
L0049  ldr      w8, [x0, #0x18]
L0050  cmp      w21, w8
L0051  b.ge     L0079
L0052  ldr      x2, [x25]
L0053  mov      w1, w21
L0054  bl       ext_00039
L0055  cbz      x0, L0078
L0056  ldr      x8, [x0, #0x28]
L0057  mov      x22, x0
L0058  cbz      x8, L0078
L0059  ldr      w9, [x8, #0x18]
L0060  cbz      w9, L0086
L0061  ldr      x0, [x24]
L0062  ldr      x23, [x8, #0x20]
L0063  ldr      w9, [x0, #0xe0]
L0064  cbnz     w9, L0066
L0065  bl       ext_00016
L0066  mov      w0, w19
L0067  mov      x1, xzr
L0068  bl       FP::op_Implicit
L0069  mov      x1, x0
L0070  mov      x0, x23
L0071  mov      x2, xzr
L0072  bl       FP::op_Equality
L0073  tbz      w0, #0, L0075
L0074  ldr      x20, [x22, #0x18]
L0075  ldr      x0, [sp, #8]
L0076  add      w21, w21, #1
L0077  cbnz     x0, L0049
L0078  bl       ext_00011
L0079  mov      x0, x20
L0080  ldp      x19, x30, [sp, #0x40]
L0081  ldp      x21, x20, [sp, #0x30]
L0082  ldp      x23, x22, [sp, #0x20]
L0083  ldp      x25, x24, [sp, #0x10]
L0084  add      sp, sp, #0x50
L0085  ret
L0086  bl       ext_00012

; 101134  BattleGlobalAttrData::GetAddRuleProbability(triggerID, target)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x22, ext_00000
L0006  ldrb     w8, [x22, #0x8d4]
L0007  mov      x19, x2
L0008  mov      w20, w1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xc18]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x698]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00137
L0018  ldr      x0, [x0, #0x3d0]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00137
L0021  ldr      x0, [x0, #0x3d8]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x22, #0x8d4]
L0025  str      xzr, [sp, #8]
L0026  ldr      x0, [x21, #0x10]
L0027  cbz      x0, L0113
L0028  adrp     x8, ext_00191
L0029  ldr      x8, [x8, #0xc18]
L0030  adrp     x24, ext_00001
L0031  add      x2, sp, #8
L0032  mov      w1, #0x67
L0033  ldr      x3, [x8]
L0034  ldr      x24, [x24, #0x698]
L0035  bl       ext_00013
L0036  tbz      w0, #0, L0114
L0037  ldr      x0, [sp, #8]
L0038  cbz      x0, L0113
L0039  adrp     x25, ext_00137
L0040  ldr      x25, [x25, #0x3d8]
L0041  mov      w21, wzr
L0042  ldr      w8, [x0, #0x18]
L0043  cmp      w21, w8
L0044  b.ge     L0114
L0045  ldr      x2, [x25]
L0046  mov      w1, w21
L0047  bl       ext_00039
L0048  cbz      x0, L0113
L0049  ldr      x8, [x0, #0x28]
L0050  mov      x22, x0
L0051  cbz      x8, L0113
L0052  ldr      w9, [x8, #0x18]
L0053  cbz      w9, L0130
L0054  ldr      x0, [x24]
L0055  ldr      x23, [x8, #0x20]
L0056  ldr      w9, [x0, #0xe0]
L0057  cbnz     w9, L0059
L0058  bl       ext_00016
L0059  mov      w0, w20
L0060  mov      x1, xzr
L0061  bl       FP::op_Implicit
L0062  mov      x1, x0
L0063  mov      x0, x23
L0064  mov      x2, xzr
L0065  bl       FP::op_Inequality
L0066  tbnz     w0, #0, L0110
L0067  ldr      x8, [x22, #0x28]
L0068  cbz      x8, L0113
L0069  ldr      w9, [x8, #0x18]
L0070  cmp      w9, #1
L0071  b.ls     L0130
L0072  ldr      x0, [x24]
L0073  ldr      x23, [x8, #0x28]
L0074  ldr      w9, [x0, #0xe0]
L0075  cbnz     w9, L0077
L0076  bl       ext_00016
L0077  mov      w0, wzr
L0078  mov      x1, xzr
L0079  bl       FP::op_Implicit
L0080  mov      x1, x0
L0081  mov      x0, x23
L0082  mov      x2, xzr
L0083  bl       FP::op_GreaterThan
L0084  tbz      w0, #0, L0122
L0085  mov      x0, x19
L0086  mov      x1, xzr
L0087  mov      x2, xzr
L0088  bl       ActorEntity::op_Inequality
L0089  tbz      w0, #0, L0122
L0090  cbz      x19, L0113
L0091  ldr      x26, [x22, #0x28]
L0092  cbz      x26, L0113
L0093  ldr      x0, [x24]
L0094  ldr      x23, [x19, #0xa0]
L0095  ldr      w8, [x0, #0xe0]
L0096  cbnz     w8, L0098
L0097  bl       ext_00016
L0098  ldr      w8, [x26, #0x18]
L0099  cmp      w8, #1
L0100  b.ls     L0130
L0101  add      x0, x26, #0x28
L0102  mov      x1, xzr
L0103  bl       FP::AsInt
L0104  cbz      x23, L0113
L0105  mov      w1, w0
L0106  mov      x0, x23
L0107  mov      x2, xzr
L0108  bl       BuffManger::IsBuffStateSet
L0109  tbnz     w0, #0, L0122
L0110  ldr      x0, [sp, #8]
L0111  add      w21, w21, #1
L0112  cbnz     x0, L0042
L0113  bl       ext_00011
L0114  ldr      x0, [x24]
L0115  ldr      w8, [x0, #0xe0]
L0116  cbnz     w8, L0119
L0117  bl       ext_00016
L0118  ldr      x0, [x24]
L0119  ldr      x8, [x0, #0xb8]
L0120  add      x8, x8, #0x30
L0121  b        L0123
L0122  add      x8, x22, #0x18
L0123  ldr      x0, [x8]
L0124  ldp      x19, x30, [sp, #0x40]
L0125  ldp      x21, x20, [sp, #0x30]
L0126  ldp      x23, x22, [sp, #0x20]
L0127  ldp      x25, x24, [sp, #0x10]
L0128  ldr      x26, [sp], #0x50
L0129  ret
L0130  bl       ext_00012

; 101135  BattleGlobalAttrData::GetDistanceHuntRatio(target)
L0000  sub      sp, sp, #0xc0
L0001  str      x22, [sp, #0x90]
L0002  stp      x21, x20, [sp, #0xa0]
L0003  stp      x19, x30, [sp, #0xb0]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x8d5]
L0006  mov      x20, x1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0026
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xc18]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00137
L0016  ldr      x0, [x0, #0x3d0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00137
L0019  ldr      x0, [x0, #0x3d8]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0x688]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x21, #0x8d5]
L0026  str      xzr, [sp, #0x98]
L0027  ldr      x0, [x19, #0x10]
L0028  cbz      x0, L0126
L0029  adrp     x8, ext_00191
L0030  ldr      x8, [x8, #0xc18]
L0031  adrp     x21, ext_00001
L0032  add      x2, sp, #0x98
L0033  mov      w1, #0x70
L0034  ldr      x3, [x8]
L0035  ldr      x21, [x21, #0x698]
L0036  bl       ext_00013
L0037  tbz      w0, #0, L0112
L0038  ldr      x0, [sp, #0x98]
L0039  cbz      x0, L0126
L0040  ldr      w8, [x0, #0x18]
L0041  cmp      w8, #1
L0042  b.lt     L0112
L0043  adrp     x8, ext_00137
L0044  ldr      x8, [x8, #0x3d8]
L0045  mov      w1, wzr
L0046  ldr      x2, [x8]
L0047  bl       ext_00039
L0048  ldr      x9, [x19, #0x18]
L0049  cbz      x9, L0126
L0050  mov      x19, x0
L0051  add      x8, sp, #0x50
L0052  mov      x0, x9
L0053  mov      x1, xzr
L0054  bl       ActorEntity::get_Position
L0055  ldr      q0, [sp, #0x50]
L0056  ldr      x8, [sp, #0x60]
L0057  str      q0, [sp, #0x70]
L0058  str      x8, [sp, #0x80]
L0059  cbz      x20, L0126
L0060  adrp     x22, ext_00001
L0061  ldr      x22, [x22, #0x688]
L0062  add      x8, sp, #0x38
L0063  mov      x0, x20
L0064  mov      x1, xzr
L0065  bl       ActorEntity::get_Position
L0066  ldur     q0, [sp, #0x38]
L0067  ldr      x8, [sp, #0x48]
L0068  ldr      x0, [x22]
L0069  str      q0, [sp, #0x50]
L0070  str      x8, [sp, #0x60]
L0071  ldr      w8, [x0, #0xe0]
L0072  cbnz     w8, L0074
L0073  bl       ext_00016
L0074  ldr      q0, [sp, #0x70]
L0075  ldr      x8, [sp, #0x80]
L0076  ldr      q1, [sp, #0x50]
L0077  ldr      x9, [sp, #0x60]
L0078  add      x0, sp, #0x20
L0079  mov      x1, sp
L0080  mov      x2, xzr
L0081  str      q0, [sp, #0x20]
L0082  str      x8, [sp, #0x30]
L0083  str      q1, [sp]
L0084  str      x9, [sp, #0x10]
L0085  bl       TSVector::Distance
L0086  cbz      x19, L0126
L0087  mov      x20, x0
L0088  ldr      x0, [x21]
L0089  ldr      x21, [x19, #0x18]
L0090  ldr      w8, [x0, #0xe0]
L0091  cbnz     w8, L0093
L0092  bl       ext_00016
L0093  mov      x0, x20
L0094  mov      x1, x21
L0095  mov      x2, xzr
L0096  bl       FP::op_Multiply
L0097  ldr      x8, [x19, #0x28]
L0098  cbz      x8, L0126
L0099  ldr      w9, [x8, #0x18]
L0100  cbz      w9, L0127
L0101  ldr      x1, [x8, #0x20]
L0102  mov      x2, xzr
L0103  mov      x20, x0
L0104  bl       FP::op_GreaterThan
L0105  tbz      w0, #0, L0120
L0106  ldr      x8, [x19, #0x28]
L0107  cbz      x8, L0126
L0108  ldr      w9, [x8, #0x18]
L0109  cbz      w9, L0127
L0110  add      x8, x8, #0x20
L0111  b        L0119
L0112  ldr      x0, [x21]
L0113  ldr      w8, [x0, #0xe0]
L0114  cbnz     w8, L0117
L0115  bl       ext_00016
L0116  ldr      x0, [x21]
L0117  ldr      x8, [x0, #0xb8]
L0118  add      x8, x8, #0x30
L0119  ldr      x20, [x8]
L0120  mov      x0, x20
L0121  ldp      x19, x30, [sp, #0xb0]
L0122  ldp      x21, x20, [sp, #0xa0]
L0123  ldr      x22, [sp, #0x90]
L0124  add      sp, sp, #0xc0
L0125  ret
L0126  bl       ext_00011
L0127  bl       ext_00012

; 101136  BattleGlobalAttrData::GetNearHuntRatio(target)
L0000  sub      sp, sp, #0xc0
L0001  str      x22, [sp, #0x90]
L0002  stp      x21, x20, [sp, #0xa0]
L0003  stp      x19, x30, [sp, #0xb0]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x8d6]
L0006  mov      x20, x1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0026
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xc18]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00137
L0016  ldr      x0, [x0, #0x3d0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00137
L0019  ldr      x0, [x0, #0x3d8]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0x688]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x21, #0x8d6]
L0026  str      xzr, [sp, #0x98]
L0027  ldr      x0, [x19, #0x10]
L0028  cbz      x0, L0132
L0029  adrp     x8, ext_00191
L0030  ldr      x8, [x8, #0xc18]
L0031  adrp     x22, ext_00001
L0032  add      x2, sp, #0x98
L0033  mov      w1, #0x76
L0034  ldr      x3, [x8]
L0035  ldr      x22, [x22, #0x698]
L0036  bl       ext_00013
L0037  tbz      w0, #0, L0120
L0038  ldr      x0, [sp, #0x98]
L0039  cbz      x0, L0132
L0040  ldr      w8, [x0, #0x18]
L0041  cmp      w8, #1
L0042  b.lt     L0120
L0043  adrp     x8, ext_00137
L0044  ldr      x8, [x8, #0x3d8]
L0045  mov      w1, wzr
L0046  ldr      x2, [x8]
L0047  bl       ext_00039
L0048  ldr      x9, [x19, #0x18]
L0049  cbz      x9, L0132
L0050  mov      x19, x0
L0051  add      x8, sp, #0x50
L0052  mov      x0, x9
L0053  mov      x1, xzr
L0054  bl       ActorEntity::get_Position
L0055  ldr      q0, [sp, #0x50]
L0056  ldr      x8, [sp, #0x60]
L0057  str      q0, [sp, #0x70]
L0058  str      x8, [sp, #0x80]
L0059  cbz      x20, L0132
L0060  adrp     x21, ext_00001
L0061  ldr      x21, [x21, #0x688]
L0062  add      x8, sp, #0x38
L0063  mov      x0, x20
L0064  mov      x1, xzr
L0065  bl       ActorEntity::get_Position
L0066  ldur     q0, [sp, #0x38]
L0067  ldr      x8, [sp, #0x48]
L0068  ldr      x0, [x21]
L0069  str      q0, [sp, #0x50]
L0070  str      x8, [sp, #0x60]
L0071  ldr      w8, [x0, #0xe0]
L0072  cbnz     w8, L0074
L0073  bl       ext_00016
L0074  ldr      q0, [sp, #0x70]
L0075  ldr      x8, [sp, #0x80]
L0076  ldr      q1, [sp, #0x50]
L0077  ldr      x9, [sp, #0x60]
L0078  add      x0, sp, #0x20
L0079  mov      x1, sp
L0080  mov      x2, xzr
L0081  str      q0, [sp, #0x20]
L0082  str      x8, [sp, #0x30]
L0083  str      q1, [sp]
L0084  str      x9, [sp, #0x10]
L0085  bl       TSVector::Distance
L0086  cbz      x19, L0132
L0087  mov      x20, x0
L0088  ldr      x0, [x22]
L0089  ldr      x21, [x19, #0x18]
L0090  ldr      w8, [x0, #0xe0]
L0091  cbnz     w8, L0093
L0092  bl       ext_00016
L0093  mov      x0, x20
L0094  mov      x1, x21
L0095  mov      x2, xzr
L0096  bl       FP::op_Multiply
L0097  ldr      x8, [x19, #0x28]
L0098  cbz      x8, L0132
L0099  ldr      w9, [x8, #0x18]
L0100  cbz      w9, L0133
L0101  ldr      x1, [x8, #0x20]
L0102  mov      x2, xzr
L0103  mov      x20, x0
L0104  bl       FP::op_LessThan
L0105  tbz      w0, #0, L0120
L0106  ldr      x8, [x19, #0x28]
L0107  cbz      x8, L0132
L0108  ldr      w9, [x8, #0x18]
L0109  cbz      w9, L0133
L0110  ldr      x0, [x22]
L0111  ldr      x19, [x8, #0x20]
L0112  ldr      w9, [x0, #0xe0]
L0113  cbnz     w9, L0115
L0114  bl       ext_00016
L0115  mov      x0, x19
L0116  mov      x1, x20
L0117  mov      x2, xzr
L0118  bl       FP::op_Subtraction
L0119  b        L0127
L0120  ldr      x0, [x22]
L0121  ldr      w8, [x0, #0xe0]
L0122  cbnz     w8, L0125
L0123  bl       ext_00016
L0124  ldr      x0, [x22]
L0125  ldr      x8, [x0, #0xb8]
L0126  ldr      x0, [x8, #0x30]
L0127  ldp      x19, x30, [sp, #0xb0]
L0128  ldp      x21, x20, [sp, #0xa0]
L0129  ldr      x22, [sp, #0x90]
L0130  add      sp, sp, #0xc0
L0131  ret
L0132  bl       ext_00011
L0133  bl       ext_00012

; 101137  BattleGlobalAttrData::GetAddSkillAttrRatioVal(damageIndex)
L0000  sub      sp, sp, #0x60
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x21, ext_00000
L0007  adrp     x26, ext_00001
L0008  ldrb     w8, [x21, #0x8d7]
L0009  ldr      x26, [x26, #0x698]
L0010  mov      w19, w1
L0011  mov      x20, x0
L0012  tbnz     w8, #0, L0027
L0013  adrp     x0, ext_00191
L0014  ldr      x0, [x0, #0xc18]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x698]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00137
L0020  ldr      x0, [x0, #0x3d0]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00137
L0023  ldr      x0, [x0, #0x3d8]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x21, #0x8d7]
L0027  ldr      x0, [x26]
L0028  str      xzr, [sp, #8]
L0029  ldr      w8, [x0, #0xe0]
L0030  cbnz     w8, L0032
L0031  bl       ext_00016
L0032  ldr      x0, [x20, #0x10]
L0033  cbz      x0, L0129
L0034  ldr      x8, [x26]
L0035  adrp     x9, ext_00191
L0036  add      x2, sp, #8
L0037  mov      w1, #0x6f
L0038  ldr      x8, [x8, #0xb8]
L0039  ldr      x9, [x9, #0xc18]
L0040  ldr      x21, [x8, #0x30]
L0041  ldr      x3, [x9]
L0042  bl       ext_00013
L0043  tbz      w0, #0, L0130
L0044  ldr      x0, [sp, #8]
L0045  cbz      x0, L0129
L0046  adrp     x27, ext_00137
L0047  ldr      x27, [x27, #0x3d8]
L0048  mov      w22, wzr
L0049  ldr      w8, [x0, #0x18]
L0050  cmp      w22, w8
L0051  b.ge     L0137
L0052  ldr      x2, [x27]
L0053  mov      w1, w22
L0054  bl       ext_00039
L0055  cbz      x0, L0129
L0056  ldr      x8, [x0, #0x28]
L0057  mov      x23, x0
L0058  cbz      x8, L0129
L0059  ldr      w9, [x8, #0x18]
L0060  cbz      w9, L0145
L0061  ldr      x0, [x26]
L0062  ldr      x24, [x8, #0x20]
L0063  ldr      w9, [x0, #0xe0]
L0064  cbnz     w9, L0066
L0065  bl       ext_00016
L0066  mov      w0, w19
L0067  mov      x1, xzr
L0068  bl       FP::op_Implicit
L0069  mov      x1, x0
L0070  mov      x0, x24
L0071  mov      x2, xzr
L0072  bl       FP::op_Inequality
L0073  tbnz     w0, #0, L0126
L0074  ldr      x8, [x23, #0x28]
L0075  cbz      x8, L0129
L0076  ldr      w9, [x8, #0x18]
L0077  cmp      w9, #1
L0078  b.ls     L0145
L0079  ldr      x0, [x26]
L0080  ldr      x24, [x8, #0x28]
L0081  ldr      w9, [x0, #0xe0]
L0082  cbnz     w9, L0084
L0083  bl       ext_00016
L0084  mov      w0, #1
L0085  mov      x1, xzr
L0086  bl       FP::op_Implicit
L0087  mov      x1, x0
L0088  mov      x0, x24
L0089  mov      x2, xzr
L0090  bl       FP::op_LessThan
L0091  tbz      w0, #0, L0116
L0092  ldr      x8, [x20, #0x18]
L0093  cbz      x8, L0129
L0094  ldr      x8, [x8, #0x10]
L0095  cbz      x8, L0129
L0096  ldr      x0, [x8, #0x30]
L0097  cbz      x0, L0129
L0098  mov      x1, xzr
L0099  bl       TSRandom::Next01
L0100  ldr      x8, [x23, #0x28]
L0101  cbz      x8, L0129
L0102  ldr      w9, [x8, #0x18]
L0103  cmp      w9, #1
L0104  b.ls     L0145
L0105  mov      x24, x0
L0106  ldr      x0, [x26]
L0107  ldr      x25, [x8, #0x28]
L0108  ldr      w9, [x0, #0xe0]
L0109  cbnz     w9, L0111
L0110  bl       ext_00016
L0111  mov      x0, x24
L0112  mov      x1, x25
L0113  mov      x2, xzr
L0114  bl       FP::op_GreaterThan
L0115  tbnz     w0, #0, L0126
L0116  ldr      x0, [x26]
L0117  ldr      x23, [x23, #0x18]
L0118  ldr      w8, [x0, #0xe0]
L0119  cbnz     w8, L0121
L0120  bl       ext_00016
L0121  mov      x0, x21
L0122  mov      x1, x23
L0123  mov      x2, xzr
L0124  bl       FP::op_Addition
L0125  mov      x21, x0
L0126  ldr      x0, [sp, #8]
L0127  add      w22, w22, #1
L0128  cbnz     x0, L0049
L0129  bl       ext_00011
L0130  ldr      x0, [x26]
L0131  ldr      w8, [x0, #0xe0]
L0132  cbnz     w8, L0135
L0133  bl       ext_00016
L0134  ldr      x0, [x26]
L0135  ldr      x8, [x0, #0xb8]
L0136  ldr      x21, [x8, #0x30]
L0137  mov      x0, x21
L0138  ldp      x19, x30, [sp, #0x50]
L0139  ldp      x21, x20, [sp, #0x40]
L0140  ldp      x23, x22, [sp, #0x30]
L0141  ldp      x25, x24, [sp, #0x20]
L0142  ldp      x27, x26, [sp, #0x10]
L0143  add      sp, sp, #0x60
L0144  ret
L0145  bl       ext_00012

; 101138  BattleGlobalAttrData::CalcPierceDamageRatio(actorCnt)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x21, ext_00001
L0005  ldrb     w8, [x22, #0x8d8]
L0006  ldr      x21, [x21, #0x698]
L0007  mov      w19, w1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0027
L0010  adrp     x0, ext_00191
L0011  ldr      x0, [x0, #0xc18]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00137
L0017  ldr      x0, [x0, #0x3d0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00137
L0020  ldr      x0, [x0, #0x3d8]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0xaa0]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x22, #0x8d8]
L0027  ldr      x0, [x21]
L0028  str      xzr, [sp, #8]
L0029  ldr      w8, [x0, #0xe0]
L0030  cbnz     w8, L0033
L0031  bl       ext_00016
L0032  ldr      x0, [x21]
L0033  ldr      x8, [x20, #0x10]
L0034  cbz      x8, L0097
L0035  adrp     x10, ext_00191
L0036  ldr      x9, [x0, #0xb8]
L0037  ldr      x10, [x10, #0xc18]
L0038  add      x2, sp, #8
L0039  mov      w1, #0x72
L0040  ldr      x20, [x9, #0x30]
L0041  ldr      x3, [x10]
L0042  mov      x0, x8
L0043  bl       ext_00013
L0044  tbz      w0, #0, L0092
L0045  ldr      x0, [sp, #8]
L0046  cbz      x0, L0097
L0047  ldr      w8, [x0, #0x18]
L0048  cbz      w8, L0092
L0049  adrp     x22, ext_00137
L0050  ldr      x22, [x22, #0x3d8]
L0051  mov      w1, wzr
L0052  ldr      x2, [x22]
L0053  bl       ext_00039
L0054  cbz      x0, L0097
L0055  ldr      x8, [x21]
L0056  ldr      x20, [x0, #0x18]
L0057  ldr      w9, [x8, #0xe0]
L0058  cbnz     w9, L0061
L0059  mov      x0, x8
L0060  bl       ext_00016
L0061  mov      w0, w19
L0062  mov      x1, xzr
L0063  bl       FP::op_Implicit
L0064  mov      x1, x0
L0065  mov      x0, x20
L0066  mov      x2, xzr
L0067  bl       FP::op_Multiply
L0068  ldr      x8, [sp, #8]
L0069  cbz      x8, L0097
L0070  ldr      x2, [x22]
L0071  mov      x19, x0
L0072  mov      x0, x8
L0073  mov      w1, wzr
L0074  bl       ext_00039
L0075  cbz      x0, L0097
L0076  ldr      x8, [x0, #0x28]
L0077  cbz      x8, L0097
L0078  ldr      w9, [x8, #0x18]
L0079  cbz      w9, L0098
L0080  adrp     x9, ext_00001
L0081  ldr      x9, [x9, #0xaa0]
L0082  ldr      x20, [x8, #0x20]
L0083  ldr      x0, [x9]
L0084  ldr      w9, [x0, #0xe0]
L0085  cbnz     w9, L0087
L0086  bl       ext_00016
L0087  mov      x0, x19
L0088  mov      x1, x20
L0089  mov      x2, xzr
L0090  bl       TSMath::Min
L0091  mov      x20, x0
L0092  mov      x0, x20
L0093  ldp      x19, x30, [sp, #0x20]
L0094  ldp      x21, x20, [sp, #0x10]
L0095  ldr      x22, [sp], #0x30
L0096  ret
L0097  bl       ext_00011
L0098  bl       ext_00012

; 101139  BattleGlobalAttrData::GetAddShootTargetNum(shootID)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x8d9]
L0006  mov      w19, w1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xc18]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00137
L0016  ldr      x0, [x0, #0x3d0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00137
L0019  ldr      x0, [x0, #0x3d8]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x21, #0x8d9]
L0023  str      xzr, [sp, #8]
L0024  ldr      x0, [x20, #0x10]
L0025  cbz      x0, L0068
L0026  adrp     x8, ext_00191
L0027  ldr      x8, [x8, #0xc18]
L0028  adrp     x23, ext_00001
L0029  add      x2, sp, #8
L0030  mov      w1, #0x79
L0031  ldr      x3, [x8]
L0032  ldr      x23, [x23, #0x698]
L0033  bl       ext_00013
L0034  tbz      w0, #0, L0069
L0035  ldr      x0, [sp, #8]
L0036  cbz      x0, L0068
L0037  adrp     x24, ext_00137
L0038  ldr      x24, [x24, #0x3d8]
L0039  mov      w20, wzr
L0040  ldr      w8, [x0, #0x18]
L0041  cmp      w20, w8
L0042  b.ge     L0069
L0043  ldr      x2, [x24]
L0044  mov      w1, w20
L0045  bl       ext_00039
L0046  cbz      x0, L0068
L0047  ldr      x8, [x0, #0x28]
L0048  mov      x21, x0
L0049  cbz      x8, L0068
L0050  ldr      w9, [x8, #0x18]
L0051  cbz      w9, L0084
L0052  ldr      x0, [x23]
L0053  ldr      x22, [x8, #0x20]
L0054  ldr      w9, [x0, #0xe0]
L0055  cbnz     w9, L0057
L0056  bl       ext_00016
L0057  mov      w0, w19
L0058  mov      x1, xzr
L0059  bl       FP::op_Implicit
L0060  mov      x1, x0
L0061  mov      x0, x22
L0062  mov      x2, xzr
L0063  bl       FP::op_Equality
L0064  tbnz     w0, #0, L0077
L0065  ldr      x0, [sp, #8]
L0066  add      w20, w20, #1
L0067  cbnz     x0, L0040
L0068  bl       ext_00011
L0069  ldr      x0, [x23]
L0070  ldr      w8, [x0, #0xe0]
L0071  cbnz     w8, L0074
L0072  bl       ext_00016
L0073  ldr      x0, [x23]
L0074  ldr      x8, [x0, #0xb8]
L0075  add      x8, x8, #0x30
L0076  b        L0078
L0077  add      x8, x21, #0x18
L0078  ldr      x0, [x8]
L0079  ldp      x19, x30, [sp, #0x30]
L0080  ldp      x21, x20, [sp, #0x20]
L0081  ldp      x23, x22, [sp, #0x10]
L0082  ldr      x24, [sp], #0x40
L0083  ret
L0084  bl       ext_00012

; 101140  BattleGlobalAttrData::GetAddBuffStackNum(buffID)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x8da]
L0006  mov      w19, w1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xc18]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00137
L0016  ldr      x0, [x0, #0x3d0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00137
L0019  ldr      x0, [x0, #0x3d8]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x21, #0x8da]
L0023  str      xzr, [sp, #8]
L0024  ldr      x0, [x20, #0x10]
L0025  cbz      x0, L0064
L0026  adrp     x8, ext_00191
L0027  ldr      x8, [x8, #0xc18]
L0028  adrp     x22, ext_00001
L0029  add      x2, sp, #8
L0030  mov      w1, #0x7a
L0031  ldr      x3, [x8]
L0032  ldr      x22, [x22, #0x698]
L0033  bl       ext_00013
L0034  tbz      w0, #0, L0065
L0035  ldr      x0, [sp, #8]
L0036  cbz      x0, L0064
L0037  adrp     x23, ext_00137
L0038  ldr      x23, [x23, #0x3d8]
L0039  mov      w20, wzr
L0040  ldr      w8, [x0, #0x18]
L0041  cmp      w20, w8
L0042  b.ge     L0065
L0043  ldr      x2, [x23]
L0044  mov      w1, w20
L0045  bl       ext_00039
L0046  cbz      x0, L0064
L0047  ldr      x24, [x0, #0x28]
L0048  mov      x21, x0
L0049  cbz      x24, L0064
L0050  ldr      x0, [x22]
L0051  ldr      w8, [x0, #0xe0]
L0052  cbnz     w8, L0054
L0053  bl       ext_00016
L0054  ldr      w8, [x24, #0x18]
L0055  cbz      w8, L0080
L0056  add      x0, x24, #0x20
L0057  mov      x1, xzr
L0058  bl       FP::AsInt
L0059  cmp      w0, w19
L0060  b.eq     L0073
L0061  ldr      x0, [sp, #8]
L0062  add      w20, w20, #1
L0063  cbnz     x0, L0040
L0064  bl       ext_00011
L0065  ldr      x0, [x22]
L0066  ldr      w8, [x0, #0xe0]
L0067  cbnz     w8, L0070
L0068  bl       ext_00016
L0069  ldr      x0, [x22]
L0070  ldr      x8, [x0, #0xb8]
L0071  add      x8, x8, #0x30
L0072  b        L0074
L0073  add      x8, x21, #0x18
L0074  ldr      x0, [x8]
L0075  ldp      x19, x30, [sp, #0x30]
L0076  ldp      x21, x20, [sp, #0x20]
L0077  ldp      x23, x22, [sp, #0x10]
L0078  ldr      x24, [sp], #0x40
L0079  ret
L0080  bl       ext_00012

; 101141  BattleGlobalAttrData::GetAddBuffDotDamageRatio(buffType)
L0000  sub      sp, sp, #0x50
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_00000
L0006  adrp     x24, ext_00001
L0007  ldrb     w8, [x21, #0x8db]
L0008  ldr      x24, [x24, #0x698]
L0009  mov      w19, w1
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0026
L0012  adrp     x0, ext_00191
L0013  ldr      x0, [x0, #0xc18]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x698]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00137
L0019  ldr      x0, [x0, #0x3d0]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00137
L0022  ldr      x0, [x0, #0x3d8]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x21, #0x8db]
L0026  ldr      x0, [x24]
L0027  str      xzr, [sp, #8]
L0028  ldr      w8, [x0, #0xe0]
L0029  cbnz     w8, L0032
L0030  bl       ext_00016
L0031  ldr      x0, [x24]
L0032  ldr      x8, [x20, #0x10]
L0033  cbz      x8, L0102
L0034  adrp     x10, ext_00191
L0035  ldr      x9, [x0, #0xb8]
L0036  ldr      x10, [x10, #0xc18]
L0037  add      x2, sp, #8
L0038  mov      w1, #0x78
L0039  ldr      x20, [x9, #0x30]
L0040  ldr      x3, [x10]
L0041  mov      x0, x8
L0042  bl       ext_00013
L0043  tbz      w0, #0, L0104
L0044  ldr      x0, [sp, #8]
L0045  cbz      x0, L0102
L0046  adrp     x25, ext_00137
L0047  ldr      x25, [x25, #0x3d8]
L0048  mov      w21, wzr
L0049  ldr      w8, [x0, #0x18]
L0050  cmp      w21, w8
L0051  b.ge     L0104
L0052  ldr      x2, [x25]
L0053  mov      w1, w21
L0054  bl       ext_00039
L0055  cbz      x0, L0102
L0056  ldr      x8, [x0, #0x28]
L0057  mov      x22, x0
L0058  cbz      x8, L0102
L0059  ldr      w9, [x8, #0x18]
L0060  cbz      w9, L0111
L0061  ldr      x0, [x24]
L0062  ldr      x23, [x8, #0x20]
L0063  ldr      w9, [x0, #0xe0]
L0064  cbnz     w9, L0066
L0065  bl       ext_00016
L0066  mov      w0, #1
L0067  mov      x1, xzr
L0068  bl       FP::op_Implicit
L0069  mov      x1, x0
L0070  mov      x0, x23
L0071  mov      x2, xzr
L0072  bl       FP::op_Equality
L0073  tbz      w0, #0, L0085
L0074  ldr      x0, [x24]
L0075  ldr      x22, [x22, #0x18]
L0076  ldr      w8, [x0, #0xe0]
L0077  cbnz     w8, L0079
L0078  bl       ext_00016
L0079  mov      x0, x20
L0080  mov      x1, x22
L0081  mov      x2, xzr
L0082  bl       FP::op_Addition
L0083  mov      x20, x0
L0084  b        L0099
L0085  ldr      x23, [x22, #0x28]
L0086  cbz      x23, L0102
L0087  ldr      x0, [x24]
L0088  ldr      w8, [x0, #0xe0]
L0089  cbnz     w8, L0091
L0090  bl       ext_00016
L0091  ldr      w8, [x23, #0x18]
L0092  cmp      w8, #1
L0093  b.ls     L0111
L0094  add      x0, x23, #0x28
L0095  mov      x1, xzr
L0096  bl       FP::AsInt
L0097  cmp      w0, w19
L0098  b.eq     L0103
L0099  ldr      x0, [sp, #8]
L0100  add      w21, w21, #1
L0101  cbnz     x0, L0049
L0102  bl       ext_00011
L0103  ldr      x20, [x22, #0x18]
L0104  mov      x0, x20
L0105  ldp      x19, x30, [sp, #0x40]
L0106  ldp      x21, x20, [sp, #0x30]
L0107  ldp      x23, x22, [sp, #0x20]
L0108  ldp      x25, x24, [sp, #0x10]
L0109  add      sp, sp, #0x50
L0110  ret
L0111  bl       ext_00012

; 101142  BattleGlobalAttrData::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00191
L0005  adrp     x20, ext_00191
L0006  ldrb     w8, [x21, #0x8dc]
L0007  ldr      x22, [x22, #0xcd8]
L0008  ldr      x20, [x20, #0xce0]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xce0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0xcd8]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0x8dc]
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
