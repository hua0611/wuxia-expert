; 99215  EntityDummyPoint::GetDummyPosition(dummyPoint, offset)
L0000  sub      sp, sp, #0x180
L0001  str      x28, [sp, #0x140]
L0002  stp      x23, x22, [sp, #0x150]
L0003  stp      x21, x20, [sp, #0x160]
L0004  stp      x19, x30, [sp, #0x170]
L0005  adrp     x23, ext_00000
L0006  ldrb     w9, [x23, #0xe20]
L0007  mov      x20, x2
L0008  mov      w22, w1
L0009  mov      x21, x0
L0010  mov      x19, x8
L0011  tbnz     w9, #0, L0020
L0012  adrp     x0, ext_00137
L0013  ldr      x0, [x0, #0x488]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x688]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x23, #0xe20]
L0020  add      x8, sp, #0x108
L0021  mov      x0, x21
L0022  mov      w1, w22
L0023  stp      xzr, xzr, [sp, #0x128]
L0024  str      xzr, [sp, #0x120]
L0025  bl       EntityDummyPoint::GetDummyPosition
L0026  ldr      x8, [x21, #0x10]
L0027  cbz      x8, L0092
L0028  ldr      x0, [x8, #0x30]
L0029  cbz      x0, L0092
L0030  adrp     x23, ext_00137
L0031  adrp     x22, ext_00001
L0032  ldr      x23, [x23, #0x488]
L0033  ldr      x22, [x22, #0x688]
L0034  add      x8, sp, #0xc0
L0035  mov      x1, xzr
L0036  add      x21, sp, #0x88
L0037  bl       EntityTransform::get_rotation
L0038  ldp      q0, q1, [sp, #0xc0]
L0039  ldr      x0, [x23]
L0040  stp      q0, q1, [sp, #0xe0]
L0041  ldr      x8, [x20, #0x10]
L0042  ldr      q0, [x20]
L0043  str      x8, [sp, #0xd0]
L0044  str      q0, [sp, #0xc0]
L0045  ldr      w8, [x0, #0xe0]
L0046  cbnz     w8, L0048
L0047  bl       ext_00016
L0048  ldr      x8, [sp, #0xd0]
L0049  ldp      q0, q1, [sp, #0xe0]
L0050  ldr      q2, [sp, #0xc0]
L0051  add      x0, sp, #0x60
L0052  str      x8, [sp, #0x50]
L0053  add      x8, sp, #0x88
L0054  add      x1, sp, #0x40
L0055  mov      x2, xzr
L0056  stp      q0, q1, [sp, #0x60]
L0057  str      q2, [sp, #0x40]
L0058  bl       TSQuaternion::op_Multiply
L0059  ldr      q0, [x21]
L0060  ldr      x8, [sp, #0x98]
L0061  ldr      x0, [x22]
L0062  str      q0, [sp, #0xa0]
L0063  str      x8, [sp, #0xb0]
L0064  ldr      w8, [x0, #0xe0]
L0065  cbnz     w8, L0067
L0066  bl       ext_00016
L0067  ldr      x8, [sp, #0x118]
L0068  ldr      q0, [x21, #0x80]
L0069  ldr      q1, [sp, #0xa0]
L0070  ldr      x9, [sp, #0xb0]
L0071  str      x8, [sp, #0x30]
L0072  add      x8, sp, #0x88
L0073  add      x0, sp, #0x20
L0074  mov      x1, sp
L0075  mov      x2, xzr
L0076  str      q0, [sp, #0x20]
L0077  str      q1, [sp]
L0078  str      x9, [sp, #0x10]
L0079  bl       TSVector::op_Addition
L0080  ldr      x8, [sp, #0x98]
L0081  ldr      q0, [x21]
L0082  ldp      x21, x20, [sp, #0x160]
L0083  ldp      x23, x22, [sp, #0x150]
L0084  str      x8, [x19, #0x10]
L0085  str      q0, [x19]
L0086  ldp      x19, x30, [sp, #0x170]
L0087  ldr      x28, [sp, #0x140]
L0088  str      x8, [sp, #0x130]
L0089  str      q0, [sp, #0x120]
L0090  add      sp, sp, #0x180
L0091  ret
L0092  bl       ext_00011

; 99216  EntityDummyPoint::GetDummyPosition(dummyPoint)
L0000  sub      sp, sp, #0x60
L0001  str      x22, [sp, #0x30]
L0002  stp      x21, x20, [sp, #0x40]
L0003  stp      x19, x30, [sp, #0x50]
L0004  adrp     x22, ext_00000
L0005  ldrb     w9, [x22, #0xe21]
L0006  mov      w21, w1
L0007  mov      x20, x0
L0008  mov      x19, x8
L0009  tbnz     w9, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x22, #0xe21]
L0015  stp      xzr, xzr, [sp, #0x20]
L0016  ldr      x0, [x20, #0x10]
L0017  cbz      x0, L0055
L0018  add      x8, sp, #8
L0019  mov      x1, xzr
L0020  bl       ActorEntity::get_Position
L0021  ldur     q0, [sp, #8]
L0022  ldr      x20, [sp, #0x18]
L0023  cmp      w21, #2
L0024  str      q0, [sp, #0x20]
L0025  b.ne     L0047
L0026  adrp     x21, ext_00001
L0027  ldr      x21, [x21, #0x698]
L0028  ldr      x0, [x21]
L0029  ldr      w8, [x0, #0xe0]
L0030  cbnz     w8, L0033
L0031  bl       ext_00016
L0032  ldr      x0, [x21]
L0033  ldr      x8, [x0, #0xb8]
L0034  mov      w0, #4
L0035  mov      x1, xzr
L0036  ldr      x21, [x8, #0x50]
L0037  bl       FP::op_Implicit
L0038  mov      x1, x0
L0039  mov      x0, x21
L0040  mov      x2, xzr
L0041  bl       FP::op_Multiply
L0042  mov      x1, x0
L0043  mov      x0, x20
L0044  mov      x2, xzr
L0045  bl       FP::op_Subtraction
L0046  mov      x20, x0
L0047  ldr      q0, [sp, #0x20]
L0048  str      x20, [x19, #0x10]
L0049  ldp      x21, x20, [sp, #0x40]
L0050  ldr      x22, [sp, #0x30]
L0051  str      q0, [x19]
L0052  ldp      x19, x30, [sp, #0x50]
L0053  add      sp, sp, #0x60
L0054  ret
L0055  bl       ext_00011

; 99217  EntityDummyPoint::GetDummyPosition(dmPoint, offset, isGlobal, mirrorx)
L0000  sub      sp, sp, #0x140
L0001  str      x28, [sp, #0xf0]
L0002  stp      x25, x24, [sp, #0x100]
L0003  stp      x23, x22, [sp, #0x110]
L0004  stp      x21, x20, [sp, #0x120]
L0005  stp      x19, x30, [sp, #0x130]
L0006  adrp     x24, ext_00000
L0007  adrp     x25, ext_00001
L0008  mov      x19, x8
L0009  ldrb     w8, [x24, #0xe22]
L0010  ldr      x25, [x25, #0x698]
L0011  mov      w23, w4
L0012  mov      w21, w3
L0013  mov      x20, x2
L0014  mov      x22, x0
L0015  tbnz     w8, #0, L0024
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x698]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0x688]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x24, #0xe22]
L0024  ldr      x0, [x25]
L0025  stp      xzr, xzr, [sp, #0xd8]
L0026  str      xzr, [sp, #0xd0]
L0027  ldr      x24, [x20, #8]
L0028  ldr      w8, [x0, #0xe0]
L0029  cbnz     w8, L0031
L0030  bl       ext_00016
L0031  mov      w0, wzr
L0032  mov      x1, xzr
L0033  bl       FP::op_Implicit
L0034  mov      x1, x0
L0035  mov      x0, x24
L0036  mov      x2, xzr
L0037  bl       FP::op_Addition
L0038  str      x0, [x20, #8]
L0039  tbz      w23, #0, L0061
L0040  mov      x0, x22
L0041  mov      x1, xzr
L0042  bl       ActorEntityCmpt::get_Context
L0043  cbz      x0, L0134
L0044  ldr      x1, [x22, #0x10]
L0045  mov      x2, xzr
L0046  bl       BattleContext::NeedMirrorByActorForward
L0047  tbz      w0, #0, L0061
L0048  ldr      x0, [x25]
L0049  ldr      x23, [x20]
L0050  ldr      w8, [x0, #0xe0]
L0051  cbnz     w8, L0053
L0052  bl       ext_00016
L0053  mov      w0, #-1
L0054  mov      x1, xzr
L0055  bl       FP::op_Implicit
L0056  mov      x1, x0
L0057  mov      x0, x23
L0058  mov      x2, xzr
L0059  bl       FP::op_Multiply
L0060  str      x0, [x20]
L0061  ldr      x0, [x22, #0x10]
L0062  cbz      x0, L0134
L0063  adrp     x22, ext_00001
L0064  ldr      x22, [x22, #0x688]
L0065  add      x8, sp, #0x90
L0066  mov      x1, xzr
L0067  tbz      w21, #0, L0094
L0068  bl       ActorEntity::get_Position
L0069  ldr      q0, [sp, #0x90]
L0070  ldr      x8, [sp, #0xa0]
L0071  ldr      x0, [x22]
L0072  str      q0, [sp, #0xb0]
L0073  str      x8, [sp, #0xc0]
L0074  ldr      x8, [x20, #0x10]
L0075  ldr      q0, [x20]
L0076  str      x8, [sp, #0xa0]
L0077  str      q0, [sp, #0x90]
L0078  ldr      w8, [x0, #0xe0]
L0079  cbnz     w8, L0081
L0080  bl       ext_00016
L0081  ldr      q0, [sp, #0xb0]
L0082  ldr      x8, [sp, #0xc0]
L0083  ldr      q1, [sp, #0x90]
L0084  ldr      x9, [sp, #0xa0]
L0085  add      x20, sp, #0x78
L0086  str      q0, [sp, #0x60]
L0087  str      x8, [sp, #0x70]
L0088  str      q1, [sp, #0x40]
L0089  str      x9, [sp, #0x50]
L0090  add      x8, sp, #0x78
L0091  add      x0, sp, #0x60
L0092  add      x1, sp, #0x40
L0093  b        L0119
L0094  bl       ActorEntity::get_Position
L0095  ldr      q0, [sp, #0x90]
L0096  ldr      x8, [sp, #0xa0]
L0097  ldr      x0, [x22]
L0098  str      q0, [sp, #0xb0]
L0099  str      x8, [sp, #0xc0]
L0100  ldr      x8, [x20, #0x10]
L0101  ldr      q0, [x20]
L0102  str      x8, [sp, #0xa0]
L0103  str      q0, [sp, #0x90]
L0104  ldr      w8, [x0, #0xe0]
L0105  cbnz     w8, L0107
L0106  bl       ext_00016
L0107  ldr      x8, [sp, #0xc0]
L0108  ldr      q0, [sp, #0xb0]
L0109  ldr      q1, [sp, #0x90]
L0110  ldr      x9, [sp, #0xa0]
L0111  add      x20, sp, #0x78
L0112  str      x8, [sp, #0x30]
L0113  add      x8, sp, #0x78
L0114  add      x0, sp, #0x20
L0115  mov      x1, sp
L0116  str      q0, [sp, #0x20]
L0117  str      q1, [sp]
L0118  str      x9, [sp, #0x10]
L0119  mov      x2, xzr
L0120  bl       TSVector::op_Addition
L0121  ldr      x8, [x20, #0x10]
L0122  ldr      q0, [x20]
L0123  ldp      x21, x20, [sp, #0x120]
L0124  ldp      x23, x22, [sp, #0x110]
L0125  str      x8, [x19, #0x10]
L0126  str      q0, [x19]
L0127  ldp      x19, x30, [sp, #0x130]
L0128  ldp      x25, x24, [sp, #0x100]
L0129  ldr      x28, [sp, #0xf0]
L0130  str      x8, [sp, #0xe0]
L0131  str      q0, [sp, #0xd0]
L0132  add      sp, sp, #0x140
L0133  ret
L0134  bl       ext_00011

; 99218  EntityDummyPoint::GetDummyPosition(dmPoint, offset, onDummyResp, isGlobal, mirrorx, isNeedDummyPoint)
L0000  sub      sp, sp, #0x120
L0001  str      x28, [sp, #0xc0]
L0002  stp      x27, x26, [sp, #0xd0]
L0003  stp      x25, x24, [sp, #0xe0]
L0004  stp      x23, x22, [sp, #0xf0]
L0005  stp      x21, x20, [sp, #0x100]
L0006  stp      x19, x30, [sp, #0x110]
L0007  adrp     x26, ext_00000
L0008  ldrb     w8, [x26, #0xe23]
L0009  mov      w25, w6
L0010  mov      w24, w5
L0011  mov      w23, w4
L0012  mov      x21, x3
L0013  mov      x22, x2
L0014  mov      w19, w1
L0015  mov      x20, x0
L0016  tbnz     w8, #0, L0043
L0017  adrp     x0, ext_00241
L0018  ldr      x0, [x0, #0x408]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00241
L0021  ldr      x0, [x0, #0x410]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00241
L0024  ldr      x0, [x0, #0x418]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00241
L0027  ldr      x0, [x0, #0x420]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00241
L0030  ldr      x0, [x0, #0x428]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00241
L0033  ldr      x0, [x0, #0x430]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00241
L0036  ldr      x0, [x0, #0x438]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00241
L0039  ldr      x0, [x0, #0x440]
L0040  bl       ext_00002
L0041  mov      w8, #1
L0042  strb     w8, [x26, #0xe23]
L0043  str      xzr, [sp, #0xc8]
L0044  stp      xzr, xzr, [sp, #0x70]
L0045  str      xzr, [sp, #0x68]
L0046  tbz      w25, #0, L0093
L0047  ldr      x0, [x20, #0x20]
L0048  cbz      x0, L0218
L0049  adrp     x8, ext_00241
L0050  ldr      x8, [x8, #0x410]
L0051  adrp     x27, ext_00241
L0052  adrp     x26, ext_00241
L0053  adrp     x24, ext_00241
L0054  ldr      x3, [x8]
L0055  ldr      x27, [x27, #0x428]
L0056  ldr      x26, [x26, #0x420]
L0057  ldr      x24, [x24, #0x430]
L0058  add      x2, sp, #0xc8
L0059  mov      w1, w19
L0060  and      w25, w23, #1
L0061  bl       ext_00280
L0062  tbz      w0, #0, L0131
L0063  ldr      x0, [x27]
L0064  bl       ext_00030
L0065  cbz      x0, L0218
L0066  ldr      x1, [x26]
L0067  bl       ext_00058
L0068  cbz      x0, L0218
L0069  strb     w25, [x0, #0x10]
L0070  str      x21, [x0, #0x18]
L0071  ldr      x8, [x22, #0x10]
L0072  ldr      q0, [x22]
L0073  mov      x1, x0
L0074  str      x8, [x0, #0x30]
L0075  str      q0, [x0, #0x20]
L0076  ldr      x0, [sp, #0xc8]
L0077  cbz      x0, L0218
L0078  ldr      w10, [x0, #0x1c]
L0079  ldr      x8, [x0, #0x10]
L0080  ldr      x9, [x24]
L0081  add      w10, w10, #1
L0082  str      w10, [x0, #0x1c]
L0083  cbz      x8, L0218
L0084  ldrsw    x10, [x0, #0x18]
L0085  ldr      w11, [x8, #0x18]
L0086  cmp      w10, w11
L0087  b.hs     L0171
L0088  add      w9, w10, #1
L0089  add      x8, x8, x10, lsl #3
L0090  str      w9, [x0, #0x18]
L0091  str      x1, [x8, #0x20]
L0092  b        L0188
L0093  ldr      x8, [x22, #0x10]
L0094  ldr      q0, [x22]
L0095  and      w3, w23, #1
L0096  and      w4, w24, #1
L0097  str      x8, [sp, #0x60]
L0098  add      x8, sp, #0x68
L0099  add      x2, sp, #0x50
L0100  mov      x0, x20
L0101  str      q0, [sp, #0x50]
L0102  bl       EntityDummyPoint::GetDummyPosition
L0103  cbz      x21, L0210
L0104  ldur     q0, [sp, #0x68]
L0105  ldr      x8, [sp, #0x78]
L0106  str      q0, [sp, #0x30]
L0107  str      x8, [sp, #0x40]
L0108  ldr      x0, [x20, #0x10]
L0109  cbz      x0, L0218
L0110  add      x8, sp, #0xa0
L0111  mov      x1, xzr
L0112  bl       ActorEntity::get_Forward
L0113  ldr      x8, [sp, #0xb0]
L0114  ldr      q0, [sp, #0xa0]
L0115  ldr      q1, [sp, #0x30]
L0116  ldr      x9, [sp, #0x40]
L0117  str      x8, [sp, #0x20]
L0118  str      q0, [sp, #0x10]
L0119  ldr      x10, [x21, #0x18]
L0120  ldr      x0, [x21, #0x40]
L0121  str      q1, [sp, #0xa0]
L0122  str      x9, [sp, #0xb0]
L0123  str      q0, [sp, #0x80]
L0124  str      x8, [sp, #0x90]
L0125  ldr      x4, [x21, #0x28]
L0126  add      x2, sp, #0xa0
L0127  add      x3, sp, #0x80
L0128  mov      w1, w19
L0129  blr      x10
L0130  b        L0210
L0131  adrp     x8, ext_00241
L0132  ldr      x8, [x8, #0x440]
L0133  adrp     x23, ext_00241
L0134  ldr      x0, [x8]
L0135  ldr      x23, [x23, #0x438]
L0136  bl       ext_00004
L0137  ldr      x1, [x23]
L0138  mov      x23, x0
L0139  bl       ext_00055
L0140  ldr      x0, [x27]
L0141  str      x23, [sp, #0xc8]
L0142  bl       ext_00030
L0143  cbz      x0, L0218
L0144  ldr      x1, [x26]
L0145  bl       ext_00058
L0146  cbz      x0, L0218
L0147  strb     w25, [x0, #0x10]
L0148  str      x21, [x0, #0x18]
L0149  ldr      x8, [x22, #0x10]
L0150  ldr      q0, [x22]
L0151  mov      x1, x0
L0152  str      x8, [x0, #0x30]
L0153  str      q0, [x0, #0x20]
L0154  ldr      x0, [sp, #0xc8]
L0155  cbz      x0, L0218
L0156  ldr      w10, [x0, #0x1c]
L0157  ldr      x8, [x0, #0x10]
L0158  ldr      x9, [x24]
L0159  add      w10, w10, #1
L0160  str      w10, [x0, #0x1c]
L0161  cbz      x8, L0218
L0162  ldrsw    x10, [x0, #0x18]
L0163  ldr      w11, [x8, #0x18]
L0164  cmp      w10, w11
L0165  b.hs     L0176
L0166  add      w9, w10, #1
L0167  add      x8, x8, x10, lsl #3
L0168  str      w9, [x0, #0x18]
L0169  str      x1, [x8, #0x20]
L0170  b        L0180
L0171  ldr      x8, [x9, #0x20]
L0172  ldr      x8, [x8, #0xc0]
L0173  ldr      x2, [x8, #0x70]
L0174  bl       ext_00075
L0175  b        L0188
L0176  ldr      x8, [x9, #0x20]
L0177  ldr      x8, [x8, #0xc0]
L0178  ldr      x2, [x8, #0x70]
L0179  bl       ext_00075
L0180  ldr      x0, [x20, #0x20]
L0181  cbz      x0, L0218
L0182  adrp     x8, ext_00241
L0183  ldr      x8, [x8, #0x408]
L0184  ldr      x2, [sp, #0xc8]
L0185  mov      w1, w19
L0186  ldr      x3, [x8]
L0187  bl       ext_00281
L0188  adrp     x8, ext_00241
L0189  ldr      x8, [x8, #0x418]
L0190  ldr      x21, [x20, #0x10]
L0191  ldr      x0, [x8]
L0192  bl       ext_00004
L0193  mov      x1, xzr
L0194  mov      x22, x0
L0195  bl       ext_00015
L0196  ldr      x0, [x20, #0x10]
L0197  cbz      x0, L0218
L0198  mov      x1, xzr
L0199  bl       ActorEntity::get_ActorID
L0200  cbz      x22, L0218
L0201  stp      w0, w19, [x22, #0x10]
L0202  cbz      x21, L0218
L0203  mov      w1, #0x41c
L0204  mov      w3, #1
L0205  mov      w4, #1
L0206  mov      x0, x21
L0207  mov      x2, x22
L0208  mov      x5, xzr
L0209  bl       Entity::SendVisualEvent
L0210  ldp      x19, x30, [sp, #0x110]
L0211  ldp      x21, x20, [sp, #0x100]
L0212  ldp      x23, x22, [sp, #0xf0]
L0213  ldp      x25, x24, [sp, #0xe0]
L0214  ldp      x27, x26, [sp, #0xd0]
L0215  ldr      x28, [sp, #0xc0]
L0216  add      sp, sp, #0x120
L0217  ret
L0218  bl       ext_00011

; 99219  EntityDummyPoint::OnGetDummyPoint(dataDummyPoint, pos, forward)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  sub      sp, sp, #0x230
L0007  adrp     x23, ext_00000
L0008  ldrb     w8, [x23, #0xe24]
L0009  mov      x19, x3
L0010  mov      x20, x2
L0011  mov      w22, w1
L0012  mov      x21, x0
L0013  tbnz     w8, #0, L0043
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0x410]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00241
L0018  ldr      x0, [x0, #0x448]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00241
L0021  ldr      x0, [x0, #0x428]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00241
L0024  ldr      x0, [x0, #0x450]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00241
L0027  ldr      x0, [x0, #0x458]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00241
L0030  ldr      x0, [x0, #0x460]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00241
L0033  ldr      x0, [x0, #0x468]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00137
L0036  ldr      x0, [x0, #0x488]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00001
L0039  ldr      x0, [x0, #0x688]
L0040  bl       ext_00002
L0041  mov      w8, #1
L0042  strb     w8, [x23, #0xe24]
L0043  str      xzr, [sp, #0x228]
L0044  str      xzr, [sp, #0x220]
L0045  str      xzr, [sp, #0x218]
L0046  str      xzr, [sp, #0x210]
L0047  ldr      x0, [x21, #0x20]
L0048  cbz      x0, L0254
L0049  adrp     x8, ext_00241
L0050  ldr      x8, [x8, #0x410]
L0051  and      w22, w22, #0xff
L0052  add      x2, sp, #0x228
L0053  mov      w1, w22
L0054  ldr      x3, [x8]
L0055  bl       ext_00280
L0056  tbz      w0, #0, L0264
L0057  ldr      x0, [sp, #0x228]
L0058  cbz      x0, L0254
L0059  adrp     x26, ext_00241
L0060  adrp     x27, ext_00001
L0061  adrp     x29, ext_00241
L0062  adrp     x28, ext_00241
L0063  adrp     x25, ext_00241
L0064  ldr      x26, [x26, #0x468]
L0065  ldr      x27, [x27, #0x688]
L0066  ldr      x29, [x29, #0x428]
L0067  ldr      x28, [x28, #0x448]
L0068  ldr      x25, [x25, #0x458]
L0069  mov      w23, wzr
L0070  ldr      w2, [x0, #0x18]
L0071  cmp      w23, w2
L0072  b.ge     L0255
L0073  ldr      x2, [x26]
L0074  mov      w1, w23
L0075  bl       ext_00039
L0076  cbz      x0, L0254
L0077  ldr      x8, [x0, #0x18]
L0078  mov      x24, x0
L0079  cbz      x8, L0251
L0080  ldrb     w8, [x24, #0x10]
L0081  cbz      w8, L0130
L0082  ldr      x8, [x20, #0x10]
L0083  ldr      q0, [x20]
L0084  str      x8, [sp, #0xe0]
L0085  str      q0, [sp, #0xd0]
L0086  ldr      x0, [x21, #0x10]
L0087  cbz      x0, L0254
L0088  add      x8, sp, #0x1f0
L0089  mov      x1, xzr
L0090  bl       ActorEntity::get_Position
L0091  ldr      q0, [sp, #0x1f0]
L0092  ldr      x8, [sp, #0x200]
L0093  ldr      x0, [x27]
L0094  str      q0, [sp, #0xb0]
L0095  str      x8, [sp, #0xc0]
L0096  ldr      w8, [x0, #0xe0]
L0097  cbnz     w8, L0099
L0098  bl       ext_00016
L0099  ldr      x8, [sp, #0xe0]
L0100  ldr      q0, [sp, #0xd0]
L0101  ldr      q1, [sp, #0xb0]
L0102  ldr      x9, [sp, #0xc0]
L0103  str      x8, [sp, #0x1e0]
L0104  add      x8, sp, #0x1f0
L0105  add      x0, sp, #0x1d0
L0106  add      x1, sp, #0x1b0
L0107  mov      x2, xzr
L0108  str      q0, [sp, #0x1d0]
L0109  str      q1, [sp, #0x1b0]
L0110  str      x9, [sp, #0x1c0]
L0111  bl       TSVector::op_Addition
L0112  ldr      q0, [sp, #0x1f0]
L0113  ldr      x8, [sp, #0x200]
L0114  add      x0, sp, #0x190
L0115  add      x1, sp, #0x170
L0116  str      q0, [sp, #0x190]
L0117  str      x8, [sp, #0x1a0]
L0118  ldr      x8, [x24, #0x30]
L0119  ldr      q0, [x24, #0x20]
L0120  mov      x2, xzr
L0121  str      x8, [sp, #0x180]
L0122  add      x8, sp, #0x1f0
L0123  str      q0, [sp, #0x170]
L0124  bl       TSVector::op_Addition
L0125  ldr      q0, [sp, #0x1f0]
L0126  ldr      x8, [sp, #0x200]
L0127  str      q0, [sp, #0x210]
L0128  str      x8, [sp, #0x220]
L0129  b        L0214
L0130  ldr      x8, [x20, #0x10]
L0131  ldr      q0, [x20]
L0132  str      x8, [sp, #0x200]
L0133  str      q0, [sp, #0x1f0]
L0134  ldr      x0, [x21, #0x10]
L0135  cbz      x0, L0254
L0136  add      x8, sp, #0xd0
L0137  mov      x1, xzr
L0138  bl       ActorEntity::get_Position
L0139  ldr      q0, [sp, #0xd0]
L0140  ldr      x8, [sp, #0xe0]
L0141  ldr      x0, [x27]
L0142  str      q0, [sp, #0x150]
L0143  str      x8, [sp, #0x160]
L0144  ldr      w8, [x0, #0xe0]
L0145  cbnz     w8, L0147
L0146  bl       ext_00016
L0147  ldr      x8, [sp, #0x200]
L0148  ldr      q0, [sp, #0x1f0]
L0149  ldr      q1, [sp, #0x150]
L0150  ldr      x9, [sp, #0x160]
L0151  str      x8, [sp, #0x120]
L0152  add      x8, sp, #0xd0
L0153  add      x0, sp, #0x110
L0154  add      x1, sp, #0xf0
L0155  mov      x2, xzr
L0156  str      q0, [sp, #0x110]
L0157  str      q1, [sp, #0xf0]
L0158  str      x9, [sp, #0x100]
L0159  bl       TSVector::op_Addition
L0160  ldr      q0, [sp, #0xd0]
L0161  ldr      x8, [sp, #0xe0]
L0162  str      q0, [sp, #0x130]
L0163  str      x8, [sp, #0x140]
L0164  ldr      x8, [x21, #0x10]
L0165  cbz      x8, L0254
L0166  ldr      x0, [x8, #0x30]
L0167  cbz      x0, L0254
L0168  add      x8, sp, #0xb0
L0169  mov      x1, xzr
L0170  bl       EntityTransform::get_rotation
L0171  ldp      q0, q1, [sp, #0xb0]
L0172  adrp     x9, ext_00137
L0173  stp      q0, q1, [sp, #0xd0]
L0174  ldr      x8, [x24, #0x30]
L0175  ldr      q0, [x24, #0x20]
L0176  ldr      x9, [x9, #0x488]
L0177  str      x8, [sp, #0xc0]
L0178  str      q0, [sp, #0xb0]
L0179  ldr      x0, [x9]
L0180  ldr      w8, [x0, #0xe0]
L0181  cbnz     w8, L0183
L0182  bl       ext_00016
L0183  ldr      x8, [sp, #0xc0]
L0184  ldp      q0, q1, [sp, #0xd0]
L0185  ldr      q2, [sp, #0xb0]
L0186  add      x0, sp, #0x70
L0187  str      x8, [sp, #0x60]
L0188  add      x8, sp, #0x98
L0189  add      x1, sp, #0x50
L0190  mov      x2, xzr
L0191  stp      q0, q1, [sp, #0x70]
L0192  str      q2, [sp, #0x50]
L0193  bl       TSQuaternion::op_Multiply
L0194  add      x27, sp, #0x98
L0195  ldr      x8, [sp, #0xa8]
L0196  ldr      q0, [x27]
L0197  ldr      q1, [sp, #0x130]
L0198  ldr      x9, [sp, #0x140]
L0199  str      x8, [sp, #0x20]
L0200  add      x8, sp, #0x98
L0201  add      x0, sp, #0x30
L0202  add      x1, sp, #0x10
L0203  mov      x2, xzr
L0204  str      q0, [sp, #0x10]
L0205  str      q1, [sp, #0x30]
L0206  str      x9, [sp, #0x40]
L0207  bl       TSVector::op_Addition
L0208  ldr      q0, [x27]
L0209  ldr      x8, [sp, #0xa8]
L0210  adrp     x27, ext_00001
L0211  str      q0, [sp, #0x210]
L0212  str      x8, [sp, #0x220]
L0213  ldr      x27, [x27, #0x688]
L0214  ldr      q0, [sp, #0x210]
L0215  ldr      x9, [sp, #0x220]
L0216  ldr      x8, [x24, #0x18]
L0217  str      q0, [sp, #0x1f0]
L0218  str      x9, [sp, #0x200]
L0219  ldr      x9, [x19, #0x10]
L0220  ldr      q0, [x19]
L0221  str      x9, [sp, #0x160]
L0222  str      q0, [sp, #0x150]
L0223  cbz      x8, L0254
L0224  ldr      q0, [sp, #0x1f0]
L0225  ldr      x10, [sp, #0x200]
L0226  ldr      q1, [sp, #0x150]
L0227  ldr      x11, [sp, #0x160]
L0228  ldr      x9, [x8, #0x18]
L0229  ldr      x0, [x8, #0x40]
L0230  str      q0, [sp, #0xd0]
L0231  str      x10, [sp, #0xe0]
L0232  str      q1, [sp, #0xb0]
L0233  str      x11, [sp, #0xc0]
L0234  ldr      x4, [x8, #0x28]
L0235  add      x2, sp, #0xd0
L0236  add      x3, sp, #0xb0
L0237  mov      w1, w22
L0238  blr      x9
L0239  ldr      x0, [x29]
L0240  bl       ext_00030
L0241  cbz      x0, L0254
L0242  ldr      x2, [x28]
L0243  mov      x1, x24
L0244  bl       ext_00065
L0245  ldr      x0, [sp, #0x228]
L0246  cbz      x0, L0254
L0247  ldr      x2, [x25]
L0248  mov      w1, w23
L0249  bl       ext_00086
L0250  sub      w23, w23, #1
L0251  ldr      x0, [sp, #0x228]
L0252  add      w23, w23, #1
L0253  cbnz     x0, L0070
L0254  bl       ext_00011
L0255  ldr      w8, [x0, #0x1c]
L0256  cmp      w2, #1
L0257  add      w8, w8, #1
L0258  stp      wzr, w8, [x0, #0x18]
L0259  b.lt     L0264
L0260  ldr      x0, [x0, #0x10]
L0261  mov      w1, wzr
L0262  mov      x3, xzr
L0263  bl       ext_00059
L0264  add      sp, sp, #0x230
L0265  ldp      x29, x30, [sp, #0x50]
L0266  ldp      x20, x19, [sp, #0x40]
L0267  ldp      x22, x21, [sp, #0x30]
L0268  ldp      x24, x23, [sp, #0x20]
L0269  ldp      x26, x25, [sp, #0x10]
L0270  ldp      x28, x27, [sp], #0x60
L0271  ret

; 99220  EntityDummyPoint::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00241
L0005  adrp     x20, ext_00241
L0006  ldrb     w8, [x21, #0xe25]
L0007  ldr      x22, [x22, #0x470]
L0008  ldr      x20, [x20, #0x478]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x478]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0x470]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xe25]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x1, [x20]
L0022  mov      x20, x0
L0023  bl       ext_00282
L0024  str      x20, [x19, #0x20]
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  mov      x1, xzr
L0029  ldr      x22, [sp], #0x30
L0030  b        ActorEntityCmpt::.ctor
