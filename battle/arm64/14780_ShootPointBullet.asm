; 99682  ShootPointBullet::GetTypeId()
L0000  mov      w0, #9
L0001  ret

; 99683  ShootPointBullet::get_name()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_00000
L0003  adrp     x20, ext_00241
L0004  ldrb     w8, [x19, #0xf3b]
L0005  ldr      x20, [x20, #0xb10]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00241
L0008  ldr      x0, [x0, #0xb10]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x19, #0xf3b]
L0012  ldr      x0, [x20]
L0013  ldp      x19, x30, [sp, #0x10]
L0014  ldr      x20, [sp], #0x20
L0015  ret

; 99684  ShootPointBullet::SetDestoryCallBack(action)
L0000  str      x1, [x0, #0xe0]
L0001  ret

; 99685  ShootPointBullet::SetCenter(center)
L0000  sub      sp, sp, #0x80
L0001  stp      x21, x20, [sp, #0x60]
L0002  stp      x19, x30, [sp, #0x70]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xf3c]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #0xb18]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xf3c]
L0013  ldr      x21, [x20, #0x1b0]
L0014  cbz      x21, L0049
L0015  ldr      x8, [x19, #0x10]
L0016  ldr      q0, [x19]
L0017  adrp     x10, ext_00241
L0018  str      x8, [sp, #0x30]
L0019  str      q0, [sp, #0x20]
L0020  ldr      x8, [x21]
L0021  ldr      x10, [x10, #0xb18]
L0022  ldrh     w9, [x8, #0x12e]
L0023  ldr      x1, [x10]
L0024  cbz      x9, L0033
L0025  ldr      x10, [x8, #0xb0]
L0026  add      x10, x10, #8
L0027  ldur     x11, [x10, #-8]
L0028  cmp      x11, x1
L0029  b.eq     L0037
L0030  subs     x9, x9, #1
L0031  add      x10, x10, #0x10
L0032  b.ne     L0027
L0033  mov      x0, x21
L0034  mov      w2, wzr
L0035  bl       ext_00042
L0036  b        L0040
L0037  ldrsw    x9, [x10]
L0038  add      x8, x8, x9, lsl #4
L0039  add      x0, x8, #0x138
L0040  ldr      q0, [sp, #0x20]
L0041  ldr      x8, [sp, #0x30]
L0042  ldr      x9, [x0]
L0043  add      x1, sp, #0x40
L0044  str      q0, [sp, #0x40]
L0045  str      x8, [sp, #0x50]
L0046  ldr      x2, [x0, #8]
L0047  mov      x0, x21
L0048  blr      x9
L0049  ldr      x0, [x20, #0x30]
L0050  ldr      x8, [x19, #0x10]
L0051  ldr      q0, [x19]
L0052  str      x8, [sp, #0x50]
L0053  str      q0, [sp, #0x40]
L0054  cbz      x0, L0066
L0055  ldr      q0, [sp, #0x40]
L0056  ldr      x8, [sp, #0x50]
L0057  mov      x1, sp
L0058  mov      x2, xzr
L0059  str      q0, [sp]
L0060  str      x8, [sp, #0x10]
L0061  bl       EntityTransform::set_position
L0062  ldp      x19, x30, [sp, #0x70]
L0063  ldp      x21, x20, [sp, #0x60]
L0064  add      sp, sp, #0x80
L0065  ret
L0066  bl       ext_00011

; 99686  ShootPointBullet::SetForward(forward)
L0000  sub      sp, sp, #0xc0
L0001  str      x22, [sp, #0x90]
L0002  stp      x21, x20, [sp, #0xa0]
L0003  stp      x19, x30, [sp, #0xb0]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xf3d]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0xb18]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x688]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x21, #0xf3d]
L0017  ldr      x21, [x20, #0x1b0]
L0018  cbz      x21, L0054
L0019  ldr      x8, [x19, #0x10]
L0020  ldr      q0, [x19]
L0021  adrp     x10, ext_00241
L0022  str      x8, [sp, #0x60]
L0023  str      q0, [sp, #0x50]
L0024  ldr      x8, [x21]
L0025  ldr      x10, [x10, #0xb18]
L0026  ldrh     w9, [x8, #0x12e]
L0027  ldr      x1, [x10]
L0028  cbz      x9, L0037
L0029  ldr      x10, [x8, #0xb0]
L0030  add      x10, x10, #8
L0031  ldur     x11, [x10, #-8]
L0032  cmp      x11, x1
L0033  b.eq     L0041
L0034  subs     x9, x9, #1
L0035  add      x10, x10, #0x10
L0036  b.ne     L0031
L0037  mov      w2, #1
L0038  mov      x0, x21
L0039  bl       ext_00042
L0040  b        L0045
L0041  ldr      w9, [x10]
L0042  add      w9, w9, #1
L0043  add      x8, x8, w9, sxtw #4
L0044  add      x0, x8, #0x138
L0045  ldr      q0, [sp, #0x50]
L0046  ldr      x8, [sp, #0x60]
L0047  ldr      x9, [x0]
L0048  add      x1, sp, #0x70
L0049  str      q0, [sp, #0x70]
L0050  str      x8, [sp, #0x80]
L0051  ldr      x2, [x0, #8]
L0052  mov      x0, x21
L0053  blr      x9
L0054  ldr      x8, [x20, #0xd8]
L0055  cbz      x8, L0101
L0056  ldr      x8, [x8, #0x80]
L0057  cbz      x8, L0101
L0058  adrp     x21, ext_00001
L0059  ldr      x21, [x21, #0x688]
L0060  ldrb     w22, [x8, #0x18]
L0061  ldr      x20, [x20, #0x30]
L0062  ldr      x0, [x21]
L0063  ldr      w8, [x0, #0xe0]
L0064  cbz      w8, L0076
L0065  cbz      w22, L0078
L0066  ldr      x8, [x21]
L0067  ldr      x8, [x8, #0xb8]
L0068  ldur     q0, [x8, #0xc8]
L0069  ldr      x8, [x8, #0xd8]
L0070  str      q0, [sp, #0x70]
L0071  str      x8, [sp, #0x80]
L0072  cbz      x20, L0101
L0073  add      x8, sp, #0x70
L0074  add      x1, sp, #0x38
L0075  b        L0089
L0076  bl       ext_00016
L0077  cbnz     w22, L0066
L0078  add      x8, sp, #0x20
L0079  mov      x0, x19
L0080  mov      x1, xzr
L0081  bl       TSVector::get_normalized
L0082  ldr      q0, [sp, #0x20]
L0083  ldr      x8, [sp, #0x30]
L0084  str      q0, [sp, #0x70]
L0085  str      x8, [sp, #0x80]
L0086  cbz      x20, L0101
L0087  add      x8, sp, #0x70
L0088  add      x1, sp, #8
L0089  ldr      x9, [x8, #0x10]
L0090  ldr      q0, [x8]
L0091  mov      x0, x20
L0092  mov      x2, xzr
L0093  str      x9, [x1, #0x10]
L0094  str      q0, [x1]
L0095  bl       EntityTransform::SetForwardNormal
L0096  ldp      x19, x30, [sp, #0xb0]
L0097  ldp      x21, x20, [sp, #0xa0]
L0098  ldr      x22, [sp, #0x90]
L0099  add      sp, sp, #0xc0
L0100  ret
L0101  bl       ext_00011

; 99687  ShootPointBullet::SetScale(deltaTime)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xf3e]
L0006  mov      x20, x1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0xb18]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x21, #0xf3e]
L0017  ldr      x8, [x19, #0x178]
L0018  cbz      x8, L0231
L0019  ldr      w8, [x8, #0x10]
L0020  cbz      w8, L0231
L0021  adrp     x25, ext_00001
L0022  ldr      x25, [x25, #0x698]
L0023  ldr      x21, [x19, #0x170]
L0024  ldr      x0, [x25]
L0025  ldr      w8, [x0, #0xe0]
L0026  cbnz     w8, L0028
L0027  bl       ext_00016
L0028  mov      x0, x21
L0029  mov      x1, x20
L0030  mov      x2, xzr
L0031  bl       FP::op_Addition
L0032  ldr      x8, [x19, #0x178]
L0033  str      x0, [x19, #0x170]
L0034  cbz      x8, L0236
L0035  ldr      x1, [x8, #0x30]
L0036  mov      x2, xzr
L0037  bl       FP::op_LessThan
L0038  tbnz     w0, #0, L0231
L0039  ldr      x8, [x19, #0x178]
L0040  cbz      x8, L0236
L0041  ldr      x0, [x25]
L0042  ldr      x21, [x8, #0x38]
L0043  ldr      w9, [x0, #0xe0]
L0044  cbnz     w9, L0046
L0045  bl       ext_00016
L0046  adrp     x24, ext_00241
L0047  ldr      x24, [x24, #0xb18]
L0048  mov      w0, wzr
L0049  mov      x1, xzr
L0050  bl       FP::op_Implicit
L0051  mov      x1, x0
L0052  mov      x0, x21
L0053  mov      x2, xzr
L0054  bl       FP::op_Equality
L0055  tbnz     w0, #0, L0069
L0056  ldr      x8, [x19, #0x178]
L0057  cbz      x8, L0236
L0058  ldr      x0, [x25]
L0059  ldr      x21, [x19, #0x170]
L0060  ldr      x22, [x8, #0x38]
L0061  ldr      w9, [x0, #0xe0]
L0062  cbnz     w9, L0064
L0063  bl       ext_00016
L0064  mov      x0, x21
L0065  mov      x1, x22
L0066  mov      x2, xzr
L0067  bl       FP::op_LessThan
L0068  tbz      w0, #0, L0115
L0069  ldr      x8, [x19, #0x178]
L0070  cbz      x8, L0236
L0071  ldr      x0, [x25]
L0072  ldr      w9, [x8, #0x10]
L0073  ldr      x21, [x19, #0x168]
L0074  ldr      x22, [x8, #0x28]
L0075  ldr      w8, [x0, #0xe0]
L0076  cmp      w9, #1
L0077  b.ne     L0085
L0078  cbnz     w8, L0080
L0079  bl       ext_00016
L0080  mov      x0, x22
L0081  mov      x1, xzr
L0082  bl       FP::op_UnaryNegation
L0083  mov      x22, x0
L0084  b        L0087
L0085  cbnz     w8, L0087
L0086  bl       ext_00016
L0087  mov      x0, x22
L0088  mov      x1, x20
L0089  mov      x2, xzr
L0090  bl       FP::op_Multiply
L0091  mov      x1, x0
L0092  mov      x0, x21
L0093  mov      x2, xzr
L0094  bl       FP::op_Addition
L0095  ldr      x21, [x19, #0x1b0]
L0096  str      x0, [x19, #0x168]
L0097  cbz      x21, L0231
L0098  ldr      x8, [x21]
L0099  ldr      x1, [x24]
L0100  mov      x20, x0
L0101  ldrh     w9, [x8, #0x12e]
L0102  cbz      x9, L0111
L0103  ldr      x10, [x8, #0xb0]
L0104  add      x10, x10, #8
L0105  ldur     x11, [x10, #-8]
L0106  cmp      x11, x1
L0107  b.eq     L0203
L0108  subs     x9, x9, #1
L0109  add      x10, x10, #0x10
L0110  b.ne     L0105
L0111  mov      w2, #2
L0112  mov      x0, x21
L0113  bl       ext_00042
L0114  b        L0207
L0115  ldr      x8, [x19, #0x178]
L0116  cbz      x8, L0236
L0117  ldr      w9, [x8, #0x10]
L0118  cmp      w9, #3
L0119  b.ne     L0217
L0120  ldr      x0, [x25]
L0121  ldr      x21, [x19, #0x170]
L0122  ldr      x22, [x8, #0x38]
L0123  ldr      x23, [x8, #0x18]
L0124  ldr      w9, [x0, #0xe0]
L0125  cbnz     w9, L0127
L0126  bl       ext_00016
L0127  mov      x0, x22
L0128  mov      x1, x23
L0129  mov      x2, xzr
L0130  bl       FP::op_Addition
L0131  mov      x1, x0
L0132  mov      x0, x21
L0133  mov      x2, xzr
L0134  bl       FP::op_LessThan
L0135  tbnz     w0, #0, L0231
L0136  ldr      x8, [x19, #0x178]
L0137  cbz      x8, L0236
L0138  ldr      x0, [x25]
L0139  ldr      x21, [x19, #0x170]
L0140  ldr      x22, [x8, #0x38]
L0141  ldr      w9, [x0, #0xe0]
L0142  cbnz     w9, L0145
L0143  bl       ext_00016
L0144  ldr      x0, [x25]
L0145  ldr      x8, [x0, #0xb8]
L0146  mov      w0, #2
L0147  mov      x1, xzr
L0148  ldr      x23, [x8, #0x18]
L0149  bl       FP::op_Implicit
L0150  mov      x1, x0
L0151  mov      x0, x23
L0152  mov      x2, xzr
L0153  bl       FP::op_Multiply
L0154  mov      x1, x0
L0155  mov      x0, x22
L0156  mov      x2, xzr
L0157  bl       FP::op_Multiply
L0158  ldr      x8, [x19, #0x178]
L0159  cbz      x8, L0236
L0160  ldr      x1, [x8, #0x18]
L0161  mov      x2, xzr
L0162  bl       FP::op_Addition
L0163  mov      x1, x0
L0164  mov      x0, x21
L0165  mov      x2, xzr
L0166  bl       FP::op_LessThan
L0167  tbz      w0, #0, L0215
L0168  ldr      x8, [x19, #0x178]
L0169  cbz      x8, L0236
L0170  ldr      x0, [x25]
L0171  ldr      x21, [x19, #0x168]
L0172  ldr      x22, [x8, #0x28]
L0173  ldr      w9, [x0, #0xe0]
L0174  cbnz     w9, L0176
L0175  bl       ext_00016
L0176  mov      x0, x22
L0177  mov      x1, xzr
L0178  bl       FP::op_UnaryNegation
L0179  mov      x1, x20
L0180  mov      x2, xzr
L0181  bl       FP::op_Multiply
L0182  mov      x1, x0
L0183  mov      x0, x21
L0184  mov      x2, xzr
L0185  bl       FP::op_Addition
L0186  ldr      x21, [x19, #0x1b0]
L0187  str      x0, [x19, #0x168]
L0188  cbz      x21, L0231
L0189  ldr      x8, [x21]
L0190  ldr      x1, [x24]
L0191  mov      x20, x0
L0192  ldrh     w9, [x8, #0x12e]
L0193  cbz      x9, L0111
L0194  ldr      x10, [x8, #0xb0]
L0195  add      x10, x10, #8
L0196  ldur     x11, [x10, #-8]
L0197  cmp      x11, x1
L0198  b.eq     L0203
L0199  subs     x9, x9, #1
L0200  add      x10, x10, #0x10
L0201  b.ne     L0196
L0202  b        L0111
L0203  ldr      w9, [x10]
L0204  add      w9, w9, #2
L0205  add      x8, x8, w9, sxtw #4
L0206  add      x0, x8, #0x138
L0207  ldp      x3, x2, [x0]
L0208  mov      x0, x21
L0209  mov      x1, x20
L0210  ldp      x19, x30, [sp, #0x30]
L0211  ldp      x21, x20, [sp, #0x20]
L0212  ldp      x23, x22, [sp, #0x10]
L0213  ldp      x25, x24, [sp], #0x40
L0214  br       x3
L0215  ldr      x8, [x19, #0x178]
L0216  cbz      x8, L0236
L0217  ldrb     w8, [x8, #0x40]
L0218  cbz      w8, L0231
L0219  ldr      x0, [x25]
L0220  ldr      w8, [x0, #0xe0]
L0221  cbnz     w8, L0223
L0222  bl       ext_00016
L0223  mov      w0, wzr
L0224  mov      x1, xzr
L0225  bl       FP::op_Implicit
L0226  str      x0, [x19, #0x170]
L0227  mov      w0, #1
L0228  mov      x1, xzr
L0229  bl       FP::op_Implicit
L0230  str      x0, [x19, #0x168]
L0231  ldp      x19, x30, [sp, #0x30]
L0232  ldp      x21, x20, [sp, #0x20]
L0233  ldp      x23, x22, [sp, #0x10]
L0234  ldp      x25, x24, [sp], #0x40
L0235  ret
L0236  bl       ext_00011

; 99688  ShootPointBullet::SetEffectScale()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x22, ext_00001
L0005  ldrb     w8, [x20, #0xf3f]
L0006  ldr      x22, [x22, #0x698]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xf3f]
L0014  ldr      x0, [x22]
L0015  ldr      w8, [x0, #0xe0]
L0016  cbnz     w8, L0019
L0017  bl       ext_00016
L0018  ldr      x0, [x22]
L0019  ldr      x8, [x0, #0xb8]
L0020  ldr      x0, [x19, #0x68]
L0021  mov      x1, xzr
L0022  mov      x2, xzr
L0023  ldr      x20, [x8, #0x18]
L0024  bl       ActorEntity::op_Inequality
L0025  tbz      w0, #0, L0046
L0026  ldr      x8, [x19, #0x68]
L0027  cbz      x8, L0117
L0028  ldr      x8, [x8, #0x188]
L0029  cbz      x8, L0117
L0030  ldr      x0, [x8, #0x40]
L0031  cbz      x0, L0117
L0032  mov      w1, #0x66
L0033  mov      x2, xzr
L0034  bl       BattleGlobalAttrData::GetAttrValue
L0035  ldr      x8, [x22]
L0036  mov      x21, x0
L0037  ldr      w9, [x8, #0xe0]
L0038  cbnz     w9, L0041
L0039  mov      x0, x8
L0040  bl       ext_00016
L0041  mov      x0, x20
L0042  mov      x1, x21
L0043  mov      x2, xzr
L0044  bl       FP::op_Addition
L0045  mov      x20, x0
L0046  ldr      x8, [x19, #0x178]
L0047  cbz      x8, L0062
L0048  ldrb     w9, [x8, #0x41]
L0049  cbz      w9, L0062
L0050  ldr      w8, [x8, #0x10]
L0051  cbz      w8, L0062
L0052  ldr      x0, [x22]
L0053  ldr      x21, [x19, #0x168]
L0054  ldr      w8, [x0, #0xe0]
L0055  cbnz     w8, L0057
L0056  bl       ext_00016
L0057  mov      x0, x20
L0058  mov      x1, x21
L0059  mov      x2, xzr
L0060  bl       FP::op_Addition
L0061  mov      x20, x0
L0062  ldr      x8, [x19, #0xd8]
L0063  cbz      x8, L0117
L0064  ldr      x8, [x8, #0x80]
L0065  cbz      x8, L0117
L0066  ldr      w9, [x8, #0x1c]
L0067  cbz      w9, L0099
L0068  ldr      x0, [x22]
L0069  ldp      x22, x23, [x8, #0x28]
L0070  ldr      x21, [x8, #0x38]
L0071  ldr      x19, [x19, #0x30]
L0072  ldr      w8, [x0, #0xe0]
L0073  cbnz     w8, L0075
L0074  bl       ext_00016
L0075  mov      x0, x22
L0076  mov      x1, x20
L0077  mov      x2, xzr
L0078  bl       FP::op_Multiply
L0079  mov      x22, x0
L0080  mov      x0, x23
L0081  mov      x1, x20
L0082  mov      x2, xzr
L0083  bl       FP::op_Multiply
L0084  mov      x23, x0
L0085  mov      x0, x21
L0086  mov      x1, x20
L0087  mov      x2, xzr
L0088  bl       FP::op_Multiply
L0089  cbz      x19, L0117
L0090  mov      x3, x0
L0091  mov      x0, x19
L0092  ldp      x19, x30, [sp, #0x20]
L0093  ldp      x21, x20, [sp, #0x10]
L0094  mov      x1, x22
L0095  mov      x2, x23
L0096  mov      x4, xzr
L0097  ldp      x23, x22, [sp], #0x30
L0098  b        EntityTransform::SetScale
L0099  ldr      x0, [x22]
L0100  ldr      x21, [x8, #0x20]
L0101  ldr      x19, [x19, #0x30]
L0102  ldr      w8, [x0, #0xe0]
L0103  cbnz     w8, L0105
L0104  bl       ext_00016
L0105  mov      x0, x21
L0106  mov      x1, x20
L0107  mov      x2, xzr
L0108  bl       FP::op_Multiply
L0109  cbz      x19, L0117
L0110  mov      x1, x0
L0111  mov      x0, x19
L0112  ldp      x19, x30, [sp, #0x20]
L0113  ldp      x21, x20, [sp, #0x10]
L0114  mov      x2, xzr
L0115  ldp      x23, x22, [sp], #0x30
L0116  b        EntityTransform::SetScale
L0117  bl       ext_00011

; 99689  ShootPointBullet::BindPosition(initPos, forward)
L0000  sub      sp, sp, #0x70
L0001  str      x22, [sp, #0x40]
L0002  stp      x21, x20, [sp, #0x50]
L0003  stp      x19, x30, [sp, #0x60]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0xf40]
L0006  mov      x20, x2
L0007  mov      x21, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00241
L0011  ldr      x0, [x0, #0xb20]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0xb28]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x22, #0xf40]
L0018  ldr      x8, [x21, #0x10]
L0019  ldr      q0, [x21]
L0020  add      x1, sp, #0x20
L0021  mov      x0, x19
L0022  str      x8, [sp, #0x30]
L0023  str      q0, [sp, #0x20]
L0024  bl       ShootPointBullet::SetCenter
L0025  ldr      x8, [x20, #0x10]
L0026  ldr      q0, [x20]
L0027  mov      x1, sp
L0028  mov      x0, x19
L0029  str      x8, [sp, #0x10]
L0030  str      q0, [sp]
L0031  bl       ShootPointBullet::SetForward
L0032  ldr      x8, [x19, #0xd8]
L0033  cbz      x8, L0057
L0034  ldr      x8, [x8, #0x60]
L0035  cbz      x8, L0057
L0036  ldr      x8, [x8, #0x80]
L0037  str      x8, [x19, #0x178]
L0038  cbz      x8, L0052
L0039  ldr      w8, [x8, #0x10]
L0040  cbz      w8, L0052
L0041  adrp     x8, ext_00241
L0042  ldr      x8, [x8, #0xb28]
L0043  adrp     x20, ext_00241
L0044  ldr      x0, [x8]
L0045  ldr      x20, [x20, #0xb20]
L0046  bl       ext_00004
L0047  ldr      x2, [x20]
L0048  mov      x1, x19
L0049  mov      x20, x0
L0050  bl       ShootPointMoveUpdate::.ctor
L0051  str      x20, [x19, #0xf0]
L0052  ldp      x19, x30, [sp, #0x60]
L0053  ldp      x21, x20, [sp, #0x50]
L0054  ldr      x22, [sp, #0x40]
L0055  add      sp, sp, #0x70
L0056  ret
L0057  bl       ext_00011

; 99690  ShootPointBullet::BindPosition(target)
L0000  stp      x28, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  sub      sp, sp, #0x2b0
L0006  adrp     x21, ext_00000
L0007  ldrb     w8, [x21, #0xf41]
L0008  mov      x20, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0043
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0x498]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x698]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00018
L0018  ldr      x0, [x0, #0xb58]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00241
L0021  ldr      x0, [x0, #0xb30]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00241
L0024  ldr      x0, [x0, #0xb38]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00241
L0027  ldr      x0, [x0, #0xb20]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00241
L0030  ldr      x0, [x0, #0xb28]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00241
L0033  ldr      x0, [x0, #0xb40]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00001
L0036  ldr      x0, [x0, #0x688]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00241
L0039  ldr      x0, [x0, #0xb48]
L0040  bl       ext_00002
L0041  mov      w8, #1
L0042  strb     w8, [x21, #0xf41]
L0043  str      xzr, [sp, #0x2a0]
L0044  str      xzr, [sp, #0x298]
L0045  str      xzr, [sp, #0x290]
L0046  str      xzr, [sp, #0x280]
L0047  str      xzr, [sp, #0x278]
L0048  str      xzr, [sp, #0x270]
L0049  ldr      x8, [x19, #0xd8]
L0050  cbz      x8, L0438
L0051  ldr      x24, [x8, #0x60]
L0052  cbz      x24, L0438
L0053  ldr      w21, [x24, #0x10]
L0054  adrp     x25, ext_00001
L0055  ldr      x25, [x25, #0x688]
L0056  cmp      w21, #5
L0057  b.hi     L0114
L0058  adrp     x8, ext_00114
L0059  add      x8, x8, #0xd1a
L0060  adr      x9, L0064
L0061  ldrb     w10, [x8, x21]
L0062  add      x9, x9, x10, lsl #2
L0063  br       x9
L0064  ldr      x20, [x19, #0x68]
L0065  cbz      x20, L0438
L0066  ldr      x8, [x20, #0x30]
L0067  cbz      x8, L0438
L0068  ldr      x9, [x8, #0x88]
L0069  ldur     q0, [x8, #0x78]
L0070  add      x1, sp, #0x250
L0071  str      x9, [sp, #0x260]
L0072  str      q0, [sp, #0x250]
L0073  b        L0111
L0074  ldr      x0, [x25]
L0075  ldr      w8, [x0, #0xe0]
L0076  cbnz     w8, L0079
L0077  bl       ext_00016
L0078  ldr      x0, [x25]
L0079  ldr      x8, [x0, #0xb8]
L0080  add      x1, sp, #0x210
L0081  mov      x0, x19
L0082  ldr      x9, [x8, #0xd8]
L0083  ldur     q0, [x8, #0xc8]
L0084  str      x9, [sp, #0x220]
L0085  str      q0, [sp, #0x210]
L0086  bl       ShootPointBullet::SetForward
L0087  b        L0149
L0088  ldr      x0, [x25]
L0089  ldr      w8, [x0, #0xe0]
L0090  cbnz     w8, L0093
L0091  bl       ext_00016
L0092  ldr      x0, [x25]
L0093  ldr      x8, [x0, #0xb8]
L0094  add      x1, sp, #0x230
L0095  ldr      x9, [x8, #0xd8]
L0096  ldur     q0, [x8, #0xc8]
L0097  str      x9, [sp, #0x240]
L0098  str      q0, [sp, #0x230]
L0099  b        L0111
L0100  ldr      x0, [x25]
L0101  ldr      w8, [x0, #0xe0]
L0102  cbnz     w8, L0105
L0103  bl       ext_00016
L0104  ldr      x0, [x25]
L0105  ldr      x8, [x0, #0xb8]
L0106  add      x1, sp, #0x1f0
L0107  ldr      x9, [x8, #0xd8]
L0108  ldur     q0, [x8, #0xc8]
L0109  str      x9, [sp, #0x200]
L0110  str      q0, [sp, #0x1f0]
L0111  mov      x0, x19
L0112  bl       ShootPointBullet::SetForward
L0113  b        L0150
L0114  adrp     x8, ext_00018
L0115  ldr      x8, [x8, #0xb58]
L0116  adrp     x22, ext_00241
L0117  mov      w1, #1
L0118  ldr      x0, [x8]
L0119  ldr      x22, [x22, #0xb40]
L0120  bl       ext_00007
L0121  mov      x20, x0
L0122  ldr      x0, [x22]
L0123  add      x1, sp, #0x1d0
L0124  str      w21, [sp, #0x1d0]
L0125  bl       ext_00040
L0126  cbz      x20, L0438
L0127  mov      x21, x0
L0128  cbz      x0, L0134
L0129  ldr      x8, [x20]
L0130  mov      x0, x21
L0131  ldr      x1, [x8, #0x40]
L0132  bl       ext_00019
L0133  cbz      x0, L0440
L0134  ldr      w8, [x20, #0x18]
L0135  cbz      w8, L0439
L0136  adrp     x8, ext_00023
L0137  ldr      x8, [x8, #0x498]
L0138  str      x21, [x20, #0x20]
L0139  adrp     x21, ext_00241
L0140  ldr      x0, [x8]
L0141  ldr      w8, [x0, #0xe0]
L0142  ldr      x21, [x21, #0xb48]
L0143  cbnz     w8, L0145
L0144  bl       ext_00016
L0145  ldr      x0, [x21]
L0146  mov      x1, x20
L0147  mov      x2, xzr
L0148  bl       ext_00315
L0149  mov      x20, xzr
L0150  mov      x0, x20
L0151  mov      x1, xzr
L0152  mov      x2, xzr
L0153  bl       ActorEntity::op_Inequality
L0154  tbz      w0, #0, L0238
L0155  str      x20, [x19, #0xe8]
L0156  adrp     x26, ext_00001
L0157  ldrb     w8, [x24, #0x58]
L0158  ldr      x26, [x26, #0x698]
L0159  cbz      w8, L0248
L0160  ldr      x8, [x19, #0x68]
L0161  cbz      x8, L0438
L0162  ldr      x8, [x8, #0x188]
L0163  cbz      x8, L0438
L0164  ldr      x0, [x8, #0x40]
L0165  cbz      x0, L0438
L0166  mov      w1, #0x66
L0167  mov      x2, xzr
L0168  bl       BattleGlobalAttrData::GetAttrValue
L0169  ldr      x8, [x19, #0x10]
L0170  cbz      x8, L0438
L0171  cbz      x20, L0438
L0172  ldr      x22, [x8, #0x68]
L0173  mov      x21, x0
L0174  add      x8, sp, #0x1b0
L0175  mov      x0, x20
L0176  mov      x1, xzr
L0177  bl       ActorEntity::get_Position
L0178  ldr      q0, [sp, #0x1b0]
L0179  ldr      x8, [sp, #0x1c0]
L0180  str      q0, [sp, #0x1d0]
L0181  str      x8, [sp, #0x1e0]
L0182  ldr      x0, [x19, #0x68]
L0183  cbz      x0, L0438
L0184  add      x8, sp, #0x190
L0185  mov      x1, xzr
L0186  bl       ActorEntity::get_Forward
L0187  ldr      q0, [sp, #0x190]
L0188  ldr      x8, [sp, #0x1a0]
L0189  ldr      x0, [x26]
L0190  str      q0, [sp, #0x1b0]
L0191  str      x8, [sp, #0x1c0]
L0192  ldr      w8, [x0, #0xe0]
L0193  cbnz     w8, L0195
L0194  bl       ext_00016
L0195  mov      w0, #-1
L0196  mov      x1, xzr
L0197  bl       FP::op_Implicit
L0198  ldr      x8, [x25]
L0199  mov      x23, x0
L0200  ldr      w9, [x8, #0xe0]
L0201  cbnz     w9, L0204
L0202  mov      x0, x8
L0203  bl       ext_00016
L0204  ldr      x8, [sp, #0x1c0]
L0205  ldr      q0, [sp, #0x1b0]
L0206  add      x0, sp, #0x160
L0207  mov      x1, x23
L0208  str      x8, [sp, #0x170]
L0209  add      x8, sp, #0x178
L0210  mov      x2, xzr
L0211  str      q0, [sp, #0x160]
L0212  bl       TSVector::op_Multiply
L0213  add      x8, sp, #0x79
L0214  ldur     q0, [x8, #0xff]
L0215  ldr      x8, [sp, #0x188]
L0216  str      q0, [sp, #0x190]
L0217  str      x8, [sp, #0x1a0]
L0218  cbz      x22, L0438
L0219  ldr      x6, [x19, #0x168]
L0220  ldr      w4, [x19, #0x58]
L0221  ldr      x3, [x24, #0x60]
L0222  ldr      q0, [sp, #0x1d0]
L0223  ldr      x8, [sp, #0x1e0]
L0224  ldr      q1, [sp, #0x190]
L0225  ldr      x9, [sp, #0x1a0]
L0226  add      x1, sp, #0x140
L0227  add      x2, sp, #0x120
L0228  mov      x0, x22
L0229  mov      x5, x21
L0230  str      q0, [sp, #0x140]
L0231  str      x8, [sp, #0x150]
L0232  str      q1, [sp, #0x120]
L0233  str      x9, [sp, #0x130]
L0234  bl       SkillShootUtil::CheckHasTargetInShootPoint
L0235  and      w8, w0, #1
L0236  strb     w8, [x19, #0x1c0]
L0237  b        L0249
L0238  mov      x0, x19
L0239  bl       ShootPointBullet::IsHitPointRotate
L0240  tbz      w0, #0, L0431
L0241  add      x8, x19, #0x1d8
L0242  ldr      x9, [x19, #0x1e8]
L0243  ldr      q0, [x8]
L0244  mov      x1, sp
L0245  str      x9, [sp, #0x10]
L0246  str      q0, [sp]
L0247  b        L0344
L0248  cbz      x20, L0438
L0249  ldr      x0, [x20, #0xb0]
L0250  ldr      x8, [x24, #0x28]
L0251  ldur     q0, [x24, #0x18]
L0252  ldr      w1, [x24, #0x14]
L0253  str      x8, [sp, #0x1e0]
L0254  str      q0, [sp, #0x1d0]
L0255  cbz      x0, L0438
L0256  ldr      x8, [sp, #0x1e0]
L0257  ldrb     w4, [x19, #0x1c0]
L0258  ldr      q0, [sp, #0x1d0]
L0259  ldrb     w3, [x24, #0x74]
L0260  str      x8, [sp, #0x110]
L0261  add      x8, sp, #0x1b0
L0262  add      x2, sp, #0x100
L0263  mov      x5, xzr
L0264  str      q0, [sp, #0x100]
L0265  bl       EntityDummyPoint::GetDummyPosition
L0266  ldr      q0, [sp, #0x1b0]
L0267  ldr      x8, [sp, #0x1c0]
L0268  str      q0, [sp, #0x290]
L0269  str      x8, [sp, #0x2a0]
L0270  ldr      x8, [x24, #0x80]
L0271  str      x8, [x19, #0x178]
L0272  ldr      w8, [x24, #0x34]
L0273  cmp      w8, #4
L0274  b.hi     L0431
L0275  adrp     x9, ext_00114
L0276  add      x9, x9, #0xd20
L0277  adrp     x21, ext_00241
L0278  adr      x10, L0283
L0279  ldrb     w11, [x9, x8]
L0280  add      x10, x10, x11, lsl #2
L0281  ldr      x21, [x21, #0xb28]
L0282  br       x10
L0283  ldr      x0, [x19, #0x68]
L0284  cbz      x0, L0438
L0285  add      x8, sp, #0x1d0
L0286  mov      x1, xzr
L0287  bl       ActorEntity::get_Forward
L0288  ldr      q0, [sp, #0x1d0]
L0289  ldr      x8, [sp, #0x1e0]
L0290  str      q0, [sp, #0x270]
L0291  str      x8, [sp, #0x280]
L0292  ldrb     w8, [x19, #0x1c0]
L0293  cbz      w8, L0324
L0294  ldr      q0, [sp, #0x270]
L0295  ldr      x8, [sp, #0x280]
L0296  ldr      x0, [x26]
L0297  str      q0, [sp, #0x1d0]
L0298  str      x8, [sp, #0x1e0]
L0299  ldr      w8, [x0, #0xe0]
L0300  cbnz     w8, L0302
L0301  bl       ext_00016
L0302  mov      w0, #-1
L0303  mov      x1, xzr
L0304  bl       FP::op_Implicit
L0305  ldr      x8, [x25]
L0306  mov      x20, x0
L0307  ldr      w9, [x8, #0xe0]
L0308  cbnz     w9, L0311
L0309  mov      x0, x8
L0310  bl       ext_00016
L0311  ldr      x8, [sp, #0x1e0]
L0312  ldr      q0, [sp, #0x1d0]
L0313  add      x0, sp, #0xe0
L0314  mov      x1, x20
L0315  str      x8, [sp, #0xf0]
L0316  add      x8, sp, #0x1b0
L0317  mov      x2, xzr
L0318  str      q0, [sp, #0xe0]
L0319  bl       TSVector::op_Multiply
L0320  ldr      q0, [sp, #0x1b0]
L0321  ldr      x8, [sp, #0x1c0]
L0322  str      q0, [sp, #0x270]
L0323  str      x8, [sp, #0x280]
L0324  ldr      w8, [x24, #0x38]
L0325  cmp      w8, #1
L0326  b.ne     L0377
L0327  add      x8, sp, #0x270
L0328  mov      x0, x19
L0329  bl       ShootPointBullet::GetAtkDir
L0330  ldr      q0, [sp, #0x270]
L0331  ldr      x8, [sp, #0x280]
L0332  add      x20, sp, #0x1d0
L0333  add      x0, sp, #0xc0
L0334  str      q0, [sp, #0xc0]
L0335  str      x8, [sp, #0xd0]
L0336  ldr      x1, [x24, #0x68]
L0337  add      x8, sp, #0x1d0
L0338  b        L0398
L0339  ldr      q0, [sp, #0x290]
L0340  ldr      x8, [sp, #0x2a0]
L0341  add      x1, sp, #0x20
L0342  str      q0, [sp, #0x20]
L0343  str      x8, [sp, #0x30]
L0344  mov      x0, x19
L0345  bl       ShootPointBullet::Rotate
L0346  b        L0431
L0347  ldr      x0, [x21]
L0348  adrp     x20, ext_00241
L0349  ldr      x20, [x20, #0xb30]
L0350  bl       ext_00004
L0351  ldr      x2, [x20]
L0352  mov      x1, x19
L0353  mov      x20, x0
L0354  bl       ShootPointMoveUpdate::.ctor
L0355  str      x20, [x19, #0xf0]
L0356  ldr      q0, [sp, #0x290]
L0357  ldr      x8, [sp, #0x2a0]
L0358  add      x1, sp, #0x40
L0359  str      q0, [sp, #0x40]
L0360  str      x8, [sp, #0x50]
L0361  b        L0429
L0362  ldr      x0, [x21]
L0363  adrp     x20, ext_00241
L0364  ldr      x20, [x20, #0xb38]
L0365  bl       ext_00004
L0366  ldr      x2, [x20]
L0367  mov      x1, x19
L0368  mov      x20, x0
L0369  bl       ShootPointMoveUpdate::.ctor
L0370  ldr      x8, [x19, #0x10]
L0371  str      x20, [x19, #0xf0]
L0372  cbz      x8, L0438
L0373  ldr      x1, [x8, #0x10]
L0374  mov      x0, x19
L0375  bl       ShootPointBullet::UpdateFollowDummy
L0376  b        L0431
L0377  ldr      x0, [x26]
L0378  ldr      x20, [x24, #0x68]
L0379  ldr      w8, [x0, #0xe0]
L0380  cbnz     w8, L0382
L0381  bl       ext_00016
L0382  mov      w0, wzr
L0383  mov      x1, xzr
L0384  bl       FP::op_Implicit
L0385  mov      x1, x0
L0386  mov      x0, x20
L0387  mov      x2, xzr
L0388  bl       FP::op_Inequality
L0389  tbz      w0, #0, L0404
L0390  ldr      x8, [sp, #0x280]
L0391  ldr      q0, [sp, #0x270]
L0392  ldr      x1, [x24, #0x68]
L0393  add      x20, sp, #0x1d0
L0394  str      x8, [sp, #0xb0]
L0395  add      x8, sp, #0x1d0
L0396  add      x0, sp, #0xa0
L0397  str      q0, [sp, #0xa0]
L0398  mov      x2, xzr
L0399  bl       TSQuaternionUtil::RotateYAxis
L0400  ldr      x8, [x20, #0x10]
L0401  ldr      q0, [x20]
L0402  str      x8, [sp, #0x280]
L0403  str      q0, [sp, #0x270]
L0404  ldr      q0, [sp, #0x270]
L0405  ldr      x8, [sp, #0x280]
L0406  add      x1, sp, #0x80
L0407  mov      x0, x19
L0408  str      q0, [sp, #0x80]
L0409  str      x8, [sp, #0x90]
L0410  bl       ShootPointBullet::SetForward
L0411  ldr      x8, [x19, #0x178]
L0412  cbz      x8, L0424
L0413  ldr      w8, [x8, #0x10]
L0414  cbz      w8, L0424
L0415  ldr      x0, [x21]
L0416  adrp     x20, ext_00241
L0417  ldr      x20, [x20, #0xb20]
L0418  bl       ext_00004
L0419  ldr      x2, [x20]
L0420  mov      x1, x19
L0421  mov      x20, x0
L0422  bl       ShootPointMoveUpdate::.ctor
L0423  str      x20, [x19, #0xf0]
L0424  ldr      q0, [sp, #0x290]
L0425  ldr      x8, [sp, #0x2a0]
L0426  add      x1, sp, #0x60
L0427  str      q0, [sp, #0x60]
L0428  str      x8, [sp, #0x70]
L0429  mov      x0, x19
L0430  bl       ShootPointBullet::SetCenter
L0431  add      sp, sp, #0x2b0
L0432  ldp      x19, x30, [sp, #0x40]
L0433  ldp      x21, x20, [sp, #0x30]
L0434  ldp      x23, x22, [sp, #0x20]
L0435  ldp      x25, x24, [sp, #0x10]
L0436  ldp      x28, x26, [sp], #0x50
L0437  ret
L0438  bl       ext_00011
L0439  bl       ext_00012
L0440  bl       ext_00020
L0441  mov      x1, xzr
L0442  bl       ext_00021

; 99691  ShootPointBullet::UpdateFollowDummy(deltaTime)
L0000  sub      sp, sp, #0x70
L0001  stp      x23, x22, [sp, #0x40]
L0002  stp      x21, x20, [sp, #0x50]
L0003  stp      x19, x30, [sp, #0x60]
L0004  adrp     x20, ext_00000
L0005  adrp     x22, ext_00241
L0006  ldrb     w8, [x20, #0xf42]
L0007  ldr      x22, [x22, #0xb60]
L0008  mov      x21, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0xb68]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0xb70]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00241
L0018  ldr      x0, [x0, #0xb60]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x20, #0xf42]
L0022  ldr      x0, [x22]
L0023  bl       ext_00004
L0024  mov      x1, xzr
L0025  mov      x20, x0
L0026  bl       ext_00015
L0027  cbz      x20, L0081
L0028  stp      x19, x21, [x20, #0x10]
L0029  ldr      x0, [x19, #0xe8]
L0030  mov      x1, xzr
L0031  mov      x2, xzr
L0032  bl       ActorEntity::op_Inequality
L0033  tbz      w0, #0, L0075
L0034  ldr      x9, [x19, #0xd8]
L0035  cbz      x9, L0081
L0036  ldr      x8, [x19, #0xe8]
L0037  cbz      x8, L0081
L0038  ldr      x23, [x9, #0x60]
L0039  cbz      x23, L0081
L0040  adrp     x9, ext_00241
L0041  ldr      x9, [x9, #0xb68]
L0042  ldr      x19, [x8, #0xb0]
L0043  ldr      x8, [x23, #0x28]
L0044  ldur     q0, [x23, #0x18]
L0045  ldr      x0, [x9]
L0046  adrp     x22, ext_00241
L0047  ldr      w21, [x23, #0x14]
L0048  ldr      x22, [x22, #0xb70]
L0049  str      x8, [sp, #0x30]
L0050  str      q0, [sp, #0x20]
L0051  bl       ext_00004
L0052  ldr      x2, [x22]
L0053  mov      x1, x20
L0054  mov      x3, xzr
L0055  mov      x22, x0
L0056  bl       ext_00316
L0057  cbz      x19, L0081
L0058  ldr      w9, [x23, #0x34]
L0059  ldr      q0, [sp, #0x20]
L0060  ldr      x8, [sp, #0x30]
L0061  ldrb     w4, [x23, #0x74]
L0062  cmp      w9, #4
L0063  cset     w6, eq
L0064  mov      x2, sp
L0065  mov      x0, x19
L0066  mov      w1, w21
L0067  mov      x3, x22
L0068  mov      w5, wzr
L0069  mov      x7, xzr
L0070  str      q0, [sp]
L0071  str      x8, [sp, #0x10]
L0072  bl       EntityDummyPoint::GetDummyPosition
L0073  mov      w0, #1
L0074  b        L0076
L0075  mov      w0, wzr
L0076  ldp      x19, x30, [sp, #0x60]
L0077  ldp      x21, x20, [sp, #0x50]
L0078  ldp      x23, x22, [sp, #0x40]
L0079  add      sp, sp, #0x70
L0080  ret
L0081  bl       ext_00011

; 99692  ShootPointBullet::GetAtkDir()
L0000  sub      sp, sp, #0x130
L0001  str      x28, [sp, #0x100]
L0002  stp      x21, x20, [sp, #0x110]
L0003  stp      x19, x30, [sp, #0x120]
L0004  adrp     x21, ext_00000
L0005  ldrb     w9, [x21, #0xf43]
L0006  mov      x20, x0
L0007  mov      x19, x8
L0008  tbnz     w9, #0, L0017
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x9c8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x688]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x21, #0xf43]
L0017  stp      xzr, xzr, [sp, #0xe8]
L0018  stp      xzr, xzr, [sp, #0xd8]
L0019  stp      xzr, xzr, [sp, #0xc8]
L0020  ldr      x8, [x20, #0x68]
L0021  cbz      x8, L0128
L0022  ldr      x0, [x8, #0x228]
L0023  cbz      x0, L0128
L0024  ldr      w1, [x20, #0x4c]
L0025  adrp     x21, ext_00001
L0026  ldr      x21, [x21, #0x688]
L0027  bl       SkillCaster::FindAttachPlayData
L0028  cbz      x0, L0061
L0029  add      x1, sp, #0xc8
L0030  bl       SkillPlayData::TryGetDestPosition
L0031  tbz      w0, #0, L0061
L0032  ldur     q0, [sp, #0xc8]
L0033  ldr      x8, [sp, #0xd8]
L0034  str      q0, [sp, #0xb0]
L0035  str      x8, [sp, #0xc0]
L0036  ldr      x0, [x20, #0x68]
L0037  cbz      x0, L0128
L0038  add      x8, sp, #0x78
L0039  mov      x1, xzr
L0040  bl       ActorEntity::get_Position
L0041  ldur     q0, [sp, #0x78]
L0042  ldr      x8, [sp, #0x88]
L0043  ldr      x0, [x21]
L0044  str      q0, [sp, #0x90]
L0045  str      x8, [sp, #0xa0]
L0046  ldr      w8, [x0, #0xe0]
L0047  cbnz     w8, L0049
L0048  bl       ext_00016
L0049  ldr      x8, [sp, #0xc0]
L0050  ldr      q0, [sp, #0xb0]
L0051  ldr      q1, [sp, #0x90]
L0052  ldr      x9, [sp, #0xa0]
L0053  str      x8, [sp, #0x70]
L0054  add      x8, sp, #0x78
L0055  add      x0, sp, #0x60
L0056  add      x1, sp, #0x40
L0057  str      q0, [sp, #0x60]
L0058  str      q1, [sp, #0x40]
L0059  str      x9, [sp, #0x50]
L0060  b        L0114
L0061  ldr      x0, [x20, #0x68]
L0062  cbz      x0, L0128
L0063  adrp     x9, ext_00001
L0064  ldr      x9, [x9, #0x9c8]
L0065  ldr      x8, [x0]
L0066  ldr      x9, [x9]
L0067  ldrb     w11, [x8, #0x130]
L0068  ldrb     w10, [x9, #0x130]
L0069  cmp      w11, w10
L0070  b.lo     L0076
L0071  ldr      x11, [x8, #0xc8]
L0072  add      x10, x11, x10, lsl #3
L0073  ldur     x10, [x10, #-8]
L0074  cmp      x10, x9
L0075  b.eq     L0082
L0076  add      x8, sp, #0xb0
L0077  mov      x1, xzr
L0078  bl       ActorEntity::get_Forward
L0079  ldr      q0, [sp, #0xb0]
L0080  ldr      x8, [sp, #0xc0]
L0081  b        L0118
L0082  ldr      x9, [x8, #0x288]
L0083  ldr      x1, [x8, #0x290]
L0084  add      x8, sp, #0x90
L0085  blr      x9
L0086  ldr      q0, [sp, #0x90]
L0087  ldr      x8, [sp, #0xa0]
L0088  str      q0, [sp, #0xb0]
L0089  str      x8, [sp, #0xc0]
L0090  ldr      x0, [x20, #0x68]
L0091  cbz      x0, L0128
L0092  add      x8, sp, #0x78
L0093  mov      x1, xzr
L0094  bl       ActorEntity::get_Position
L0095  ldur     q0, [sp, #0x78]
L0096  ldr      x8, [sp, #0x88]
L0097  ldr      x0, [x21]
L0098  str      q0, [sp, #0x90]
L0099  str      x8, [sp, #0xa0]
L0100  ldr      w8, [x0, #0xe0]
L0101  cbnz     w8, L0103
L0102  bl       ext_00016
L0103  ldr      q0, [sp, #0xb0]
L0104  ldr      x8, [sp, #0xc0]
L0105  ldr      q1, [sp, #0x90]
L0106  ldr      x9, [sp, #0xa0]
L0107  str      q0, [sp, #0x20]
L0108  str      x8, [sp, #0x30]
L0109  str      q1, [sp]
L0110  str      x9, [sp, #0x10]
L0111  add      x8, sp, #0x78
L0112  add      x0, sp, #0x20
L0113  mov      x1, sp
L0114  mov      x2, xzr
L0115  bl       TSVector::op_Subtraction
L0116  ldur     q0, [sp, #0x78]
L0117  ldr      x8, [sp, #0x88]
L0118  str      q0, [sp, #0xe0]
L0119  ldr      q0, [sp, #0xe0]
L0120  str      x8, [x19, #0x10]
L0121  ldp      x21, x20, [sp, #0x110]
L0122  ldr      x28, [sp, #0x100]
L0123  str      q0, [x19]
L0124  ldp      x19, x30, [sp, #0x120]
L0125  str      x8, [sp, #0xf0]
L0126  add      sp, sp, #0x130
L0127  ret
L0128  bl       ext_00011

; 99693  ShootPointBullet::Rotate(anchPoint)
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  sub      sp, sp, #0x260
L0007  adrp     x21, ext_00000
L0008  ldrb     w8, [x21, #0xf44]
L0009  mov      x20, x1
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0032
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00241
L0016  ldr      x0, [x0, #0xb50]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00241
L0019  ldr      x0, [x0, #0xb58]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00241
L0022  ldr      x0, [x0, #0xb28]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0xaa0]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00001
L0028  ldr      x0, [x0, #0x688]
L0029  bl       ext_00002
L0030  mov      w8, #1
L0031  strb     w8, [x21, #0xf44]
L0032  str      xzr, [sp, #0x250]
L0033  str      xzr, [sp, #0x248]
L0034  str      xzr, [sp, #0x240]
L0035  str      xzr, [sp, #0x238]
L0036  str      xzr, [sp, #0x230]
L0037  str      xzr, [sp, #0x228]
L0038  str      xzr, [sp, #0x220]
L0039  str      xzr, [sp, #0x218]
L0040  str      xzr, [sp, #0x210]
L0041  str      xzr, [sp, #0x208]
L0042  stp      xzr, xzr, [sp, #0x1f8]
L0043  stp      xzr, xzr, [sp, #0x1e8]
L0044  str      xzr, [sp, #0x1e0]
L0045  stp      xzr, xzr, [sp, #0x1c8]
L0046  str      xzr, [sp, #0x1c0]
L0047  ldr      x8, [x19, #0xd8]
L0048  cbz      x8, L0393
L0049  ldr      x24, [x8, #0x60]
L0050  cbz      x24, L0393
L0051  ldr      x8, [x24, #0x78]
L0052  cbz      x8, L0393
L0053  ldr      x8, [x8, #0x28]
L0054  cbz      x8, L0393
L0055  adrp     x9, ext_00241
L0056  ldr      x9, [x9, #0xb28]
L0057  adrp     x26, ext_00001
L0058  adrp     x25, ext_00001
L0059  ldr      w22, [x8, #0x10]
L0060  ldr      x0, [x9]
L0061  ldr      x26, [x26, #0x698]
L0062  ldr      x25, [x25, #0x688]
L0063  add      x23, sp, #0xa0
L0064  bl       ext_00004
L0065  mov      x21, x0
L0066  cbz      w22, L0155
L0067  adrp     x8, ext_00241
L0068  ldr      x8, [x8, #0xb50]
L0069  mov      x0, x21
L0070  mov      x1, x19
L0071  ldr      x2, [x8]
L0072  bl       ShootPointMoveUpdate::.ctor
L0073  str      x21, [x19, #0xf0]
L0074  ldr      x8, [x24, #0x78]
L0075  cbz      x8, L0393
L0076  ldr      x8, [x8, #0x10]
L0077  mov      w9, #1
L0078  strb     w9, [x19, #0x100]
L0079  str      x8, [x19, #0xf8]
L0080  ldr      x8, [x24, #0x78]
L0081  cbz      x8, L0393
L0082  ldr      x27, [x8, #0x28]
L0083  cbz      x27, L0393
L0084  adrp     x9, ext_00001
L0085  ldr      x9, [x9, #0xaa0]
L0086  ldr      x21, [x8, #0x18]
L0087  ldr      x22, [x27, #0x18]
L0088  ldr      x0, [x9]
L0089  ldr      w8, [x0, #0xe0]
L0090  cbnz     w8, L0092
L0091  bl       ext_00016
L0092  mov      x0, x21
L0093  mov      x1, x22
L0094  mov      x2, xzr
L0095  bl       TSMath::Max
L0096  str      x0, [x19, #0x118]
L0097  ldr      x8, [x24, #0x78]
L0098  cbz      x8, L0393
L0099  ldr      x0, [x8, #0x18]
L0100  ldr      x1, [x27, #0x18]
L0101  mov      x2, xzr
L0102  bl       TSMath::Min
L0103  str      x0, [x19, #0x120]
L0104  ldr      x8, [x24, #0x78]
L0105  cbz      x8, L0393
L0106  ldr      x8, [x8, #0x18]
L0107  str      x8, [x19, #0x110]
L0108  ldr      x8, [x27, #0x20]
L0109  str      x8, [x19, #0x108]
L0110  ldr      x8, [x27, #0x28]
L0111  str      x8, [x19, #0x128]
L0112  ldrb     w8, [x27, #0x30]
L0113  strb     w8, [x19, #0x130]
L0114  ldr      x8, [x27, #0x38]
L0115  cbz      x8, L0393
L0116  ldr      w9, [x8, #0x10]
L0117  str      w9, [x19, #0x134]
L0118  ldr      x8, [x8, #0x18]
L0119  str      x8, [x19, #0x138]
L0120  ldr      x8, [x27, #0x38]
L0121  cbz      x8, L0393
L0122  ldr      x8, [x8, #0x20]
L0123  str      x8, [x19, #0x140]
L0124  ldr      x8, [x24, #0x78]
L0125  cbz      x8, L0393
L0126  ldr      x0, [x26]
L0127  ldr      x21, [x8, #0x18]
L0128  ldr      x22, [x27, #0x18]
L0129  ldr      w8, [x0, #0xe0]
L0130  cbnz     w8, L0132
L0131  bl       ext_00016
L0132  mov      x0, x21
L0133  mov      x1, x22
L0134  mov      x2, xzr
L0135  bl       FP::op_GreaterThan
L0136  and      w8, w0, #1
L0137  tst      w0, #1
L0138  mov      w9, #-1
L0139  strb     w8, [x19, #0x161]
L0140  cneg     w8, w9, eq
L0141  str      w8, [x19, #0x148]
L0142  ldr      w8, [x24, #0x70]
L0143  cmp      w8, #1
L0144  b.ne     L0179
L0145  ldr      x0, [x19, #0x68]
L0146  cbz      x0, L0393
L0147  add      x8, sp, #0x1a0
L0148  mov      x1, xzr
L0149  bl       ActorEntity::get_Forward
L0150  ldr      q0, [x23, #0x100]
L0151  ldr      x8, [sp, #0x1b0]
L0152  str      q0, [x23, #0x120]
L0153  str      x8, [sp, #0x1d0]
L0154  b        L0189
L0155  adrp     x8, ext_00241
L0156  ldr      x8, [x8, #0xb58]
L0157  mov      x0, x21
L0158  mov      x1, x19
L0159  ldr      x2, [x8]
L0160  bl       ShootPointMoveUpdate::.ctor
L0161  str      x21, [x19, #0xf0]
L0162  ldr      x8, [x24, #0x78]
L0163  cbz      x8, L0393
L0164  ldr      x8, [x8, #0x10]
L0165  str      x8, [x19, #0xf8]
L0166  ldr      w8, [x24, #0x70]
L0167  cmp      w8, #1
L0168  b.ne     L0278
L0169  ldr      x0, [x19, #0x68]
L0170  cbz      x0, L0393
L0171  add      x8, sp, #0x1a0
L0172  mov      x1, xzr
L0173  bl       ActorEntity::get_Forward
L0174  ldr      q0, [x23, #0x100]
L0175  ldr      x8, [sp, #0x1b0]
L0176  str      q0, [x23, #0x140]
L0177  str      x8, [sp, #0x1f0]
L0178  b        L0288
L0179  ldr      x0, [x25]
L0180  ldr      w8, [x0, #0xe0]
L0181  cbnz     w8, L0184
L0182  bl       ext_00016
L0183  ldr      x0, [x25]
L0184  ldr      x8, [x0, #0xb8]
L0185  ldr      x9, [x8, #0xd8]
L0186  ldur     q0, [x8, #0xc8]
L0187  str      x9, [sp, #0x1d0]
L0188  str      q0, [x23, #0x120]
L0189  ldr      q0, [x23, #0x120]
L0190  ldr      x8, [sp, #0x1d0]
L0191  str      q0, [x23, #0x170]
L0192  str      x8, [sp, #0x220]
L0193  ldrb     w8, [x19, #0x1c0]
L0194  cbz      w8, L0225
L0195  ldr      q0, [x23, #0x170]
L0196  ldr      x8, [sp, #0x220]
L0197  ldr      x0, [x26]
L0198  str      q0, [x23, #0x100]
L0199  str      x8, [sp, #0x1b0]
L0200  ldr      w8, [x0, #0xe0]
L0201  cbnz     w8, L0203
L0202  bl       ext_00016
L0203  mov      w0, #-1
L0204  mov      x1, xzr
L0205  bl       FP::op_Implicit
L0206  ldr      x8, [x25]
L0207  mov      x21, x0
L0208  ldr      w9, [x8, #0xe0]
L0209  cbnz     w9, L0212
L0210  mov      x0, x8
L0211  bl       ext_00016
L0212  ldr      x8, [sp, #0x1b0]
L0213  ldr      q0, [x23, #0x100]
L0214  add      x0, sp, #0xa0
L0215  mov      x1, x21
L0216  str      x8, [sp, #0xb0]
L0217  add      x8, sp, #0x180
L0218  mov      x2, xzr
L0219  str      q0, [x23]
L0220  bl       TSVector::op_Multiply
L0221  ldr      q0, [x23, #0xe0]
L0222  ldr      x8, [sp, #0x190]
L0223  str      q0, [x23, #0x170]
L0224  str      x8, [sp, #0x220]
L0225  ldr      q0, [x23, #0x170]
L0226  ldr      x8, [sp, #0x220]
L0227  add      x0, sp, #0x80
L0228  mov      x2, xzr
L0229  str      q0, [sp, #0x80]
L0230  str      x8, [sp, #0x90]
L0231  ldr      x1, [x19, #0xf8]
L0232  add      x8, sp, #0x1a0
L0233  bl       TSQuaternionUtil::RotateYAxis
L0234  ldr      x8, [sp, #0x1b0]
L0235  ldr      q0, [x23, #0x100]
L0236  str      x8, [sp, #0x220]
L0237  str      q0, [x23, #0x170]
L0238  ldr      x9, [x20, #0x10]
L0239  ldr      q1, [x20]
L0240  str      q0, [x23, #0xe0]
L0241  str      x8, [sp, #0x190]
L0242  str      x9, [sp, #0x1b0]
L0243  str      q1, [x23, #0x100]
L0244  ldr      x8, [x24, #0x78]
L0245  cbz      x8, L0393
L0246  ldr      x0, [x25]
L0247  ldr      x20, [x8, #0x18]
L0248  ldr      w9, [x0, #0xe0]
L0249  cbnz     w9, L0251
L0250  bl       ext_00016
L0251  ldr      x8, [sp, #0x190]
L0252  ldr      q0, [x23, #0xe0]
L0253  add      x0, sp, #0x60
L0254  mov      x1, x20
L0255  str      x8, [sp, #0x70]
L0256  add      x8, sp, #0x128
L0257  mov      x2, xzr
L0258  add      x21, sp, #0x1f8
L0259  str      q0, [sp, #0x60]
L0260  bl       TSVector::op_Multiply
L0261  add      x8, sp, #0x29
L0262  ldur     q0, [x8, #0xff]
L0263  ldr      x8, [sp, #0x138]
L0264  ldr      q1, [x23, #0x100]
L0265  ldr      x9, [sp, #0x1b0]
L0266  add      x0, sp, #0x40
L0267  str      x8, [sp, #0x30]
L0268  add      x8, sp, #0x128
L0269  add      x1, sp, #0x20
L0270  mov      x2, xzr
L0271  add      x20, sp, #0x128
L0272  str      q0, [sp, #0x20]
L0273  str      q1, [sp, #0x40]
L0274  str      x9, [sp, #0x50]
L0275  bl       TSVector::op_Addition
L0276  add      x1, sp, #8
L0277  b        L0376
L0278  ldr      x0, [x25]
L0279  ldr      w8, [x0, #0xe0]
L0280  cbnz     w8, L0283
L0281  bl       ext_00016
L0282  ldr      x0, [x25]
L0283  ldr      x8, [x0, #0xb8]
L0284  ldr      x9, [x8, #0xd8]
L0285  ldur     q0, [x8, #0xc8]
L0286  str      x9, [sp, #0x1f0]
L0287  str      q0, [x23, #0x140]
L0288  ldr      q0, [x23, #0x140]
L0289  ldr      x8, [sp, #0x1f0]
L0290  str      q0, [x23, #0x1a0]
L0291  str      x8, [sp, #0x250]
L0292  ldrb     w8, [x19, #0x1c0]
L0293  cbz      w8, L0324
L0294  ldr      q0, [x23, #0x1a0]
L0295  ldr      x8, [sp, #0x250]
L0296  ldr      x0, [x26]
L0297  str      q0, [x23, #0x100]
L0298  str      x8, [sp, #0x1b0]
L0299  ldr      w8, [x0, #0xe0]
L0300  cbnz     w8, L0302
L0301  bl       ext_00016
L0302  mov      w0, #-1
L0303  mov      x1, xzr
L0304  bl       FP::op_Implicit
L0305  ldr      x8, [x25]
L0306  mov      x21, x0
L0307  ldr      w9, [x8, #0xe0]
L0308  cbnz     w9, L0311
L0309  mov      x0, x8
L0310  bl       ext_00016
L0311  ldr      x8, [sp, #0x1b0]
L0312  ldr      q0, [x23, #0x100]
L0313  add      x0, sp, #0x160
L0314  mov      x1, x21
L0315  str      x8, [sp, #0x170]
L0316  add      x8, sp, #0x180
L0317  mov      x2, xzr
L0318  str      q0, [x23, #0xc0]
L0319  bl       TSVector::op_Multiply
L0320  ldr      q0, [x23, #0xe0]
L0321  ldr      x8, [sp, #0x190]
L0322  str      q0, [x23, #0x1a0]
L0323  str      x8, [sp, #0x250]
L0324  ldr      q0, [x23, #0x1a0]
L0325  ldr      x8, [sp, #0x250]
L0326  add      x0, sp, #0x140
L0327  mov      x2, xzr
L0328  str      q0, [x23, #0xa0]
L0329  str      x8, [sp, #0x150]
L0330  ldr      x1, [x19, #0xf8]
L0331  add      x8, sp, #0x1a0
L0332  bl       TSQuaternionUtil::RotateYAxis
L0333  ldr      x8, [sp, #0x1b0]
L0334  ldr      q0, [x23, #0x100]
L0335  str      x8, [sp, #0x250]
L0336  str      q0, [x23, #0x1a0]
L0337  ldr      x9, [x20, #0x10]
L0338  ldr      q1, [x20]
L0339  str      q0, [x23, #0xe0]
L0340  str      x8, [sp, #0x190]
L0341  str      x9, [sp, #0x1b0]
L0342  str      q1, [x23, #0x100]
L0343  ldr      x8, [x24, #0x78]
L0344  cbz      x8, L0393
L0345  ldr      x0, [x25]
L0346  ldr      x20, [x8, #0x18]
L0347  ldr      w9, [x0, #0xe0]
L0348  cbnz     w9, L0350
L0349  bl       ext_00016
L0350  ldr      x8, [sp, #0x190]
L0351  ldr      q0, [x23, #0xe0]
L0352  add      x0, sp, #0x110
L0353  mov      x1, x20
L0354  str      x8, [sp, #0x120]
L0355  add      x8, sp, #0x128
L0356  mov      x2, xzr
L0357  add      x21, sp, #0x228
L0358  str      q0, [x23, #0x70]
L0359  bl       TSVector::op_Multiply
L0360  add      x8, sp, #0x29
L0361  ldur     q0, [x8, #0xff]
L0362  ldr      x8, [sp, #0x138]
L0363  ldr      q1, [x23, #0x100]
L0364  ldr      x9, [sp, #0x1b0]
L0365  add      x0, sp, #0xf0
L0366  str      x8, [sp, #0xe0]
L0367  add      x8, sp, #0x128
L0368  add      x1, sp, #0xd0
L0369  mov      x2, xzr
L0370  add      x20, sp, #0x128
L0371  str      q0, [x23, #0x30]
L0372  str      q1, [x23, #0x50]
L0373  str      x9, [sp, #0x100]
L0374  bl       TSVector::op_Addition
L0375  add      x1, sp, #0xb8
L0376  ldr      q0, [x20]
L0377  ldr      x8, [x20, #0x10]
L0378  mov      x0, x19
L0379  str      q0, [x21]
L0380  ldr      q0, [x21]
L0381  str      x8, [x21, #0x10]
L0382  str      x8, [x1, #0x10]
L0383  str      q0, [x1]
L0384  bl       ShootPointBullet::SetCenter
L0385  add      sp, sp, #0x260
L0386  ldp      x19, x30, [sp, #0x50]
L0387  ldp      x21, x20, [sp, #0x40]
L0388  ldp      x23, x22, [sp, #0x30]
L0389  ldp      x25, x24, [sp, #0x20]
L0390  ldp      x27, x26, [sp, #0x10]
L0391  ldr      x28, [sp], #0x60
L0392  ret
L0393  bl       ext_00011

; 99694  ShootPointBullet::SetMemPool(memPool)
L0000  str      x1, [x0, #0x220]
L0001  ret

; 99695  ShootPointBullet::SelfDestroy()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xf45]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00241
L0007  ldr      x0, [x0, #0xb88]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xf45]
L0011  ldr      x0, [x19, #0x220]
L0012  cbz      x0, L0020
L0013  adrp     x8, ext_00241
L0014  ldr      x8, [x8, #0xb88]
L0015  mov      x1, x19
L0016  ldp      x19, x30, [sp, #0x10]
L0017  ldr      x2, [x8]
L0018  ldr      x20, [sp], #0x20
L0019  b        ext_00065
L0020  bl       ext_00011

; 99696  ShootPointBullet::SetDamageRatio(damageRatio)
L0000  str      x1, [x0, #0x190]
L0001  ret

; 99697  ShootPointBullet::Create(baseParam, shootPointParam)
L0000  sub      sp, sp, #0x1d0
L0001  stp      x28, x27, [sp, #0x170]
L0002  stp      x26, x25, [sp, #0x180]
L0003  stp      x24, x23, [sp, #0x190]
L0004  stp      x22, x21, [sp, #0x1a0]
L0005  stp      x20, x19, [sp, #0x1b0]
L0006  stp      x29, x30, [sp, #0x1c0]
L0007  adrp     x21, ext_00000
L0008  ldrb     w8, [x21, #0xf46]
L0009  mov      x20, x2
L0010  mov      x22, x1
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0021
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00241
L0017  ldr      x0, [x0, #0xb18]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x21, #0xf46]
L0021  add      x0, x19, #0x1c8
L0022  mov      w2, #0x58
L0023  mov      x1, x20
L0024  stp      xzr, xzr, [sp, #0x158]
L0025  str      xzr, [sp, #0x150]
L0026  bl       ext_00307
L0027  ldr      x0, [x22, #8]
L0028  ldr      w26, [x22, #0x10]
L0029  ldr      x25, [x20]
L0030  mov      x1, xzr
L0031  bl       ActorEntityHelper::GetEnemySide
L0032  str      x0, [x22, #0x28]
L0033  str      w1, [x22, #0x30]
L0034  cbz      x25, L0374
L0035  ldr      x8, [x25, #0xc0]
L0036  cbz      x8, L0374
L0037  ldr      w8, [x8, #0x34]
L0038  add      x1, sp, #0x110
L0039  mov      x0, x19
L0040  mov      x2, xzr
L0041  str      w8, [x22, #0x34]
L0042  ldrb     w8, [x20, #0x50]
L0043  and      w8, w8, #1
L0044  strb     w8, [x19, #0xd0]
L0045  ldr      x8, [x22, #0x30]
L0046  ldp      q1, q0, [x22, #0x10]
L0047  ldr      q2, [x22]
L0048  str      x8, [sp, #0x140]
L0049  stp      q1, q0, [sp, #0x120]
L0050  str      q2, [sp, #0x110]
L0051  bl       Bullet::BaseCreate
L0052  tbz      w0, #0, L0150
L0053  ldr      x8, [x19, #0x10]
L0054  str      x25, [x19, #0xd8]
L0055  str      xzr, [x19, #0xf0]
L0056  cbz      x8, L0374
L0057  ldr      x8, [x8, #0x20]
L0058  adrp     x21, ext_00001
L0059  ldr      x21, [x21, #0x698]
L0060  str      xzr, [x19, #0xe8]
L0061  str      x8, [x19, #0x180]
L0062  ldr      x0, [x21]
L0063  ldr      w8, [x0, #0xe0]
L0064  cbnz     w8, L0066
L0065  bl       ext_00016
L0066  mov      w0, wzr
L0067  mov      x1, xzr
L0068  bl       FP::op_Implicit
L0069  str      x0, [x19, #0xf8]
L0070  mov      w0, #1
L0071  mov      x1, xzr
L0072  strb     wzr, [x19, #0xb0]
L0073  bl       FP::op_Implicit
L0074  str      x0, [x19, #0x168]
L0075  mov      w0, wzr
L0076  mov      x1, xzr
L0077  bl       FP::op_Implicit
L0078  adrp     x8, ext_00160
L0079  ldr      d0, [x8, #0xb38]
L0080  str      x0, [x19, #0x170]
L0081  strb     wzr, [x19, #0x150]
L0082  str      d0, [x19, #0x148]
L0083  ldr      x8, [x21]
L0084  ldr      x9, [x8, #0xb8]
L0085  ldr      x9, [x9, #0x30]
L0086  strh     wzr, [x19, #0x160]
L0087  strb     wzr, [x19, #0x1c0]
L0088  strb     wzr, [x19, #0x19c]
L0089  str      x9, [x19, #0x158]
L0090  ldr      x9, [x25, #0x80]
L0091  cbz      x9, L0374
L0092  ldr      x8, [x8, #0xb8]
L0093  ldr      x23, [x9, #0x58]
L0094  mov      x2, xzr
L0095  ldr      x1, [x8, #0x58]
L0096  mov      x0, x23
L0097  bl       FP::op_GreaterThan
L0098  tbz      w0, #0, L0100
L0099  str      x23, [x19, #0xa8]
L0100  ldr      w8, [x19, #0x198]
L0101  add      w8, w8, #1
L0102  str      w8, [x19, #0x198]
L0103  ldr      x0, [x21]
L0104  ldr      w8, [x0, #0xe0]
L0105  cbnz     w8, L0108
L0106  bl       ext_00016
L0107  ldr      x0, [x21]
L0108  ldr      x8, [x25, #0x68]
L0109  cbz      x8, L0374
L0110  ldr      x9, [x0, #0xb8]
L0111  ldr      x23, [x8, #0x18]
L0112  mov      x2, xzr
L0113  ldr      x24, [x9, #0x18]
L0114  ldr      x1, [x9, #0x30]
L0115  mov      x0, x24
L0116  bl       FP::op_Inequality
L0117  ldr      x8, [x21]
L0118  tbnz     w0, #0, L0126
L0119  ldr      w9, [x8, #0xe0]
L0120  cbnz     w9, L0124
L0121  mov      x0, x8
L0122  bl       ext_00016
L0123  ldr      x8, [x21]
L0124  ldr      x9, [x8, #0xb8]
L0125  ldr      x24, [x9, #0x18]
L0126  ldr      w9, [x8, #0xe0]
L0127  cbnz     w9, L0130
L0128  mov      x0, x8
L0129  bl       ext_00016
L0130  mov      x0, x23
L0131  mov      x1, x24
L0132  mov      x2, xzr
L0133  bl       FP::op_Multiply
L0134  str      x0, [x19, #0x188]
L0135  ldr      x8, [x25, #0x68]
L0136  cbz      x8, L0374
L0137  ldrb     w8, [x8, #0x14]
L0138  cbz      w8, L0152
L0139  ldr      x8, [x19, #0x68]
L0140  cbz      x8, L0374
L0141  ldr      x8, [x8, #0x188]
L0142  cbz      x8, L0374
L0143  ldr      x0, [x8, #0x28]
L0144  cbz      x0, L0374
L0145  mov      x1, xzr
L0146  bl       ActorAttrData::get_AtkSpeed
L0147  ldr      x8, [x21]
L0148  mov      x23, x0
L0149  b        L0160
L0150  mov      w0, wzr
L0151  b        L0366
L0152  ldr      x8, [x21]
L0153  ldr      w9, [x8, #0xe0]
L0154  cbnz     w9, L0158
L0155  mov      x0, x8
L0156  bl       ext_00016
L0157  ldr      x8, [x21]
L0158  ldr      x9, [x8, #0xb8]
L0159  ldr      x23, [x9, #0x30]
L0160  ldr      w9, [x8, #0xe0]
L0161  cbnz     w9, L0165
L0162  mov      x0, x8
L0163  bl       ext_00016
L0164  ldr      x8, [x21]
L0165  ldr      x8, [x8, #0xb8]
L0166  mov      x0, x23
L0167  mov      x2, xzr
L0168  ldr      x1, [x8, #0x18]
L0169  bl       FP::op_Addition
L0170  ldr      x8, [x19, #0x188]
L0171  mov      x1, x0
L0172  str      x0, [x19, #0x1b8]
L0173  mov      x2, xzr
L0174  mov      x0, x8
L0175  bl       FP::op_Division
L0176  str      x0, [x19, #0x188]
L0177  ldrb     w8, [x25, #0x88]
L0178  cbz      w8, L0192
L0179  ldr      x8, [x19, #0x1a0]
L0180  cbz      x8, L0374
L0181  ldr      x9, [x19, #0x10]
L0182  ldr      x10, [x19, #0x68]
L0183  str      w26, [x8, #0x18]
L0184  str      x9, [x8, #0x10]
L0185  ldr      x9, [x25, #0x70]
L0186  str      x10, [x8, #0x68]
L0187  str      wzr, [x8, #0x78]
L0188  stp      x25, x19, [x8, #0x80]
L0189  str      x9, [x8, #0x20]
L0190  str      x8, [x19, #0x1b0]
L0191  b        L0311
L0192  ldr      x8, [x25, #0x78]
L0193  cbz      x8, L0374
L0194  ldrb     w8, [x8, #0x14]
L0195  cbz      w8, L0198
L0196  add      x8, x19, #0x1b8
L0197  b        L0205
L0198  ldr      x0, [x21]
L0199  ldr      w8, [x0, #0xe0]
L0200  cbnz     w8, L0203
L0201  bl       ext_00016
L0202  ldr      x0, [x21]
L0203  ldr      x8, [x0, #0xb8]
L0204  add      x8, x8, #0x18
L0205  ldr      x23, [x19, #0x1a8]
L0206  str      w26, [sp, #0x5c]
L0207  cbz      x23, L0374
L0208  ldrb     w9, [x19, #0xd0]
L0209  ldr      x24, [x8]
L0210  strb     w9, [x23, #0xf0]
L0211  ldr      x8, [x19, #0x10]
L0212  ldr      x0, [x21]
L0213  ldr      x26, [x20, #0x48]
L0214  ldr      x21, [x19, #0x190]
L0215  str      x8, [sp, #0x40]
L0216  ldr      x8, [x19, #0x80]
L0217  str      x8, [sp, #0x50]
L0218  ldr      x8, [x25, #0xc0]
L0219  str      x8, [sp, #0x48]
L0220  ldp      x28, x27, [x25, #0x70]
L0221  ldr      w8, [x0, #0xe0]
L0222  ldp      x29, x22, [x22, #0x18]
L0223  cbnz     w8, L0225
L0224  bl       ext_00016
L0225  mov      x0, x21
L0226  mov      x1, x22
L0227  mov      x2, xzr
L0228  bl       FP::op_Multiply
L0229  ldr      x9, [x19, #0x68]
L0230  cbz      x9, L0374
L0231  mov      x22, x0
L0232  add      x8, sp, #0x98
L0233  mov      x0, x9
L0234  mov      x1, xzr
L0235  bl       ActorEntity::get_Forward
L0236  ldur     q0, [sp, #0x98]
L0237  ldr      x8, [sp, #0xa8]
L0238  ldp      x1, x5, [sp, #0x40]
L0239  ldr      w2, [sp, #0x5c]
L0240  str      q0, [sp, #0xf0]
L0241  str      x8, [sp, #0x100]
L0242  ldr      w8, [x19, #0x50]
L0243  ldr      x4, [sp, #0x50]
L0244  mov      x0, x23
L0245  mov      x3, x29
L0246  str      w8, [sp, #0x28]
L0247  add      x8, sp, #0xf0
L0248  mov      x6, x28
L0249  mov      x7, x27
L0250  stp      x22, x24, [sp, #8]
L0251  stp      x8, x25, [sp, #0x18]
L0252  str      x26, [sp]
L0253  bl       ShootPointDamageFunc::Init
L0254  ldr      x21, [x19, #0x1a8]
L0255  str      x21, [x19, #0x1b0]
L0256  cbz      x21, L0374
L0257  adrp     x23, ext_00241
L0258  ldr      x8, [x21]
L0259  ldr      x23, [x23, #0xb18]
L0260  ldr      w22, [x25, #0x58]
L0261  ldrh     w9, [x8, #0x12e]
L0262  ldr      x1, [x23]
L0263  cbz      x9, L0272
L0264  ldr      x10, [x8, #0xb0]
L0265  add      x10, x10, #8
L0266  ldur     x11, [x10, #-8]
L0267  cmp      x11, x1
L0268  b.eq     L0276
L0269  subs     x9, x9, #1
L0270  add      x10, x10, #0x10
L0271  b.ne     L0266
L0272  mov      w2, #3
L0273  mov      x0, x21
L0274  bl       ext_00042
L0275  b        L0280
L0276  ldr      w9, [x10]
L0277  add      w9, w9, #3
L0278  add      x8, x8, w9, sxtw #4
L0279  add      x0, x8, #0x138
L0280  ldp      x8, x2, [x0]
L0281  mov      x0, x21
L0282  mov      w1, w22
L0283  blr      x8
L0284  ldr      x21, [x19, #0x1b0]
L0285  cbz      x21, L0374
L0286  ldr      x8, [x21]
L0287  ldr      w22, [x25, #0x5c]
L0288  ldr      x1, [x23]
L0289  ldrh     w9, [x8, #0x12e]
L0290  cbz      x9, L0299
L0291  ldr      x10, [x8, #0xb0]
L0292  add      x10, x10, #8
L0293  ldur     x11, [x10, #-8]
L0294  cmp      x11, x1
L0295  b.eq     L0303
L0296  subs     x9, x9, #1
L0297  add      x10, x10, #0x10
L0298  b.ne     L0293
L0299  mov      w2, #7
L0300  mov      x0, x21
L0301  bl       ext_00042
L0302  b        L0307
L0303  ldr      w9, [x10]
L0304  add      w9, w9, #7
L0305  add      x8, x8, w9, sxtw #4
L0306  add      x0, x8, #0x138
L0307  ldp      x8, x2, [x0]
L0308  mov      x0, x21
L0309  mov      w1, w22
L0310  blr      x8
L0311  ldrb     w8, [x20, #0x40]
L0312  tbz      w8, #0, L0321
L0313  ldr      x8, [x20]
L0314  cbz      x8, L0374
L0315  ldr      x8, [x8, #0x60]
L0316  cbz      x8, L0374
L0317  ldr      w8, [x8, #0x10]
L0318  sub      w8, w8, #3
L0319  cmp      w8, #1
L0320  b.hi     L0324
L0321  mov      x0, x19
L0322  bl       ShootPointBullet::IsHitPointRotate
L0323  tbz      w0, #0, L0328
L0324  ldr      x1, [x20, #8]
L0325  mov      x0, x19
L0326  bl       ShootPointBullet::BindPosition
L0327  b        L0360
L0328  add      x0, sp, #0x98
L0329  mov      w2, #0x58
L0330  mov      x1, x20
L0331  bl       ext_00159
L0332  ldr      x8, [sp, #0xd0]
L0333  ldur     q0, [sp, #0xc0]
L0334  str      x8, [sp, #0x160]
L0335  str      q0, [sp, #0x150]
L0336  ldr      x8, [x25, #0x60]
L0337  cbz      x8, L0374
L0338  ldr      w8, [x8, #0x38]
L0339  cmp      w8, #1
L0340  b.ne     L0344
L0341  add      x8, sp, #0x150
L0342  mov      x0, x19
L0343  bl       ShootPointBullet::GetAtkDir
L0344  add      x0, sp, #0x98
L0345  mov      w2, #0x58
L0346  mov      x1, x20
L0347  bl       ext_00159
L0348  ldur     q0, [sp, #0xa8]
L0349  ldr      x8, [sp, #0xb8]
L0350  ldr      q1, [sp, #0x150]
L0351  ldr      x9, [sp, #0x160]
L0352  add      x1, sp, #0x80
L0353  add      x2, sp, #0x60
L0354  mov      x0, x19
L0355  str      q0, [sp, #0x80]
L0356  str      x8, [sp, #0x90]
L0357  str      q1, [sp, #0x60]
L0358  str      x9, [sp, #0x70]
L0359  bl       ShootPointBullet::BindPosition
L0360  mov      x0, x19
L0361  bl       ShootPointBullet::SetEffectScale
L0362  mov      x0, x19
L0363  mov      x1, xzr
L0364  bl       Entity::CreateVisual
L0365  mov      w0, #1
L0366  ldp      x29, x30, [sp, #0x1c0]
L0367  ldp      x20, x19, [sp, #0x1b0]
L0368  ldp      x22, x21, [sp, #0x1a0]
L0369  ldp      x24, x23, [sp, #0x190]
L0370  ldp      x26, x25, [sp, #0x180]
L0371  ldp      x28, x27, [sp, #0x170]
L0372  add      sp, sp, #0x1d0
L0373  ret
L0374  bl       ext_00011

; 99698  ShootPointBullet::IsHitPointRotate()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0xd8]
L0002  cbz      x8, L0015
L0003  ldr      x8, [x8, #0x60]
L0004  cbz      x8, L0015
L0005  ldr      w9, [x8, #0x10]
L0006  cmp      w9, #2
L0007  b.ne     L0012
L0008  ldr      w8, [x8, #0x34]
L0009  cmp      w8, #3
L0010  cset     w0, eq
L0011  b        L0013
L0012  mov      w0, wzr
L0013  ldr      x30, [sp], #0x10
L0014  ret
L0015  bl       ext_00011

; 99699  ShootPointBullet::Update(nowTime, deltaTime)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0xf47]
L0006  mov      x21, x2
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0xb18]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x22, #0xf47]
L0018  ldr      x22, [x20, #0x1b0]
L0019  cbz      x22, L0139
L0020  adrp     x24, ext_00241
L0021  ldrb     w8, [x20, #0xb0]
L0022  ldr      x24, [x24, #0xb18]
L0023  cbz      w8, L0043
L0024  ldr      x8, [x22]
L0025  ldr      w23, [x20, #0x54]
L0026  ldr      w21, [x20, #0x64]
L0027  ldur     x20, [x20, #0x5c]
L0028  ldrh     w9, [x8, #0x12e]
L0029  ldr      x1, [x24]
L0030  cbz      x9, L0039
L0031  ldr      x10, [x8, #0xb0]
L0032  add      x10, x10, #8
L0033  ldur     x11, [x10, #-8]
L0034  cmp      x11, x1
L0035  b.eq     L0128
L0036  subs     x9, x9, #1
L0037  add      x10, x10, #0x10
L0038  b.ne     L0033
L0039  mov      w2, #5
L0040  mov      x0, x22
L0041  bl       ext_00042
L0042  b        L0132
L0043  ldr      x8, [x20, #0xd8]
L0044  cbz      x8, L0192
L0045  ldr      x25, [x8, #0x68]
L0046  cbz      x25, L0192
L0047  ldr      w8, [x25, #0x10]
L0048  cmp      w8, #1
L0049  b.ne     L0083
L0050  adrp     x8, ext_00001
L0051  ldr      x8, [x8, #0x698]
L0052  ldp      x23, x22, [x20, #0x180]
L0053  ldr      x0, [x8]
L0054  ldr      w8, [x0, #0xe0]
L0055  cbnz     w8, L0057
L0056  bl       ext_00016
L0057  mov      x0, x23
L0058  mov      x1, x22
L0059  mov      x2, xzr
L0060  bl       FP::op_Addition
L0061  mov      x1, x19
L0062  mov      x2, xzr
L0063  bl       FP::op_LessThanOrEqual
L0064  tbz      w0, #0, L0083
L0065  ldr      x21, [x20, #0x1b0]
L0066  cbz      x21, L0192
L0067  ldr      x8, [x21]
L0068  ldr      w23, [x20, #0x54]
L0069  ldr      w22, [x20, #0x64]
L0070  ldur     x20, [x20, #0x5c]
L0071  ldrh     w9, [x8, #0x12e]
L0072  ldr      x1, [x24]
L0073  cbz      x9, L0162
L0074  ldr      x10, [x8, #0xb0]
L0075  add      x10, x10, #8
L0076  ldur     x11, [x10, #-8]
L0077  cmp      x11, x1
L0078  b.eq     L0166
L0079  subs     x9, x9, #1
L0080  add      x10, x10, #0x10
L0081  b.ne     L0076
L0082  b        L0162
L0083  ldrb     w8, [x25, #0x20]
L0084  cbz      w8, L0095
L0085  ldr      x0, [x20, #0x68]
L0086  cbz      x0, L0192
L0087  mov      x1, xzr
L0088  bl       ActorEntity::get_IsDied
L0089  tbnz     w0, #0, L0139
L0090  ldr      x0, [x20, #0x68]
L0091  mov      x1, xzr
L0092  mov      x2, xzr
L0093  bl       ActorEntity::op_Equality
L0094  tbnz     w0, #0, L0139
L0095  ldrb     w8, [x25, #0x21]
L0096  cbz      w8, L0099
L0097  ldrb     w8, [x20, #0x19c]
L0098  cbnz     w8, L0139
L0099  ldr      x8, [x20, #0xf0]
L0100  cbz      x8, L0107
L0101  ldr      x9, [x8, #0x18]
L0102  ldr      x0, [x8, #0x40]
L0103  ldr      x2, [x8, #0x28]
L0104  mov      x1, x21
L0105  blr      x9
L0106  tbz      w0, #0, L0145
L0107  ldr      x21, [x20, #0x1b0]
L0108  cbz      x21, L0192
L0109  ldr      x8, [x21]
L0110  ldr      w23, [x20, #0x54]
L0111  ldr      w22, [x20, #0x64]
L0112  ldur     x20, [x20, #0x5c]
L0113  ldrh     w9, [x8, #0x12e]
L0114  ldr      x1, [x24]
L0115  cbz      x9, L0124
L0116  ldr      x10, [x8, #0xb0]
L0117  add      x10, x10, #8
L0118  ldur     x11, [x10, #-8]
L0119  cmp      x11, x1
L0120  b.eq     L0177
L0121  subs     x9, x9, #1
L0122  add      x10, x10, #0x10
L0123  b.ne     L0118
L0124  mov      w2, #6
L0125  mov      x0, x21
L0126  bl       ext_00042
L0127  b        L0181
L0128  ldr      w9, [x10]
L0129  add      w9, w9, #5
L0130  add      x8, x8, w9, sxtw #4
L0131  add      x0, x8, #0x138
L0132  ldp      x8, x5, [x0]
L0133  mov      x0, x22
L0134  mov      x1, x19
L0135  mov      w2, w23
L0136  mov      x3, x20
L0137  mov      x4, x21
L0138  blr      x8
L0139  ldp      x19, x30, [sp, #0x30]
L0140  ldp      x21, x20, [sp, #0x20]
L0141  ldp      x23, x22, [sp, #0x10]
L0142  mov      w0, wzr
L0143  ldp      x25, x24, [sp], #0x40
L0144  ret
L0145  ldr      x21, [x20, #0x1b0]
L0146  cbz      x21, L0192
L0147  ldr      x8, [x21]
L0148  ldr      w23, [x20, #0x54]
L0149  ldr      w22, [x20, #0x64]
L0150  ldur     x20, [x20, #0x5c]
L0151  ldrh     w9, [x8, #0x12e]
L0152  ldr      x1, [x24]
L0153  cbz      x9, L0162
L0154  ldr      x10, [x8, #0xb0]
L0155  add      x10, x10, #8
L0156  ldur     x11, [x10, #-8]
L0157  cmp      x11, x1
L0158  b.eq     L0166
L0159  subs     x9, x9, #1
L0160  add      x10, x10, #0x10
L0161  b.ne     L0156
L0162  mov      w2, #5
L0163  mov      x0, x21
L0164  bl       ext_00042
L0165  b        L0170
L0166  ldr      w9, [x10]
L0167  add      w9, w9, #5
L0168  add      x8, x8, w9, sxtw #4
L0169  add      x0, x8, #0x138
L0170  ldp      x8, x5, [x0]
L0171  mov      x0, x21
L0172  mov      x1, x19
L0173  mov      w2, w23
L0174  mov      x3, x20
L0175  mov      x4, x22
L0176  b        L0138
L0177  ldr      w9, [x10]
L0178  add      w9, w9, #6
L0179  add      x8, x8, w9, sxtw #4
L0180  add      x0, x8, #0x138
L0181  ldp      x6, x5, [x0]
L0182  mov      x0, x21
L0183  mov      x1, x19
L0184  mov      w2, w23
L0185  mov      x3, x20
L0186  mov      x4, x22
L0187  ldp      x19, x30, [sp, #0x30]
L0188  ldp      x21, x20, [sp, #0x20]
L0189  ldp      x23, x22, [sp, #0x10]
L0190  ldp      x25, x24, [sp], #0x40
L0191  br       x6
L0192  bl       ext_00011

; 99700  ShootPointBullet::OnFinishSkill()
L0000  mov      w8, #1
L0001  strb     w8, [x0, #0x19c]
L0002  ret

; 99701  ShootPointBullet::UpdateWorldStatic(deltaTime)
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  bl       ShootPointBullet::SetScale
L0003  mov      x0, x19
L0004  bl       ShootPointBullet::SetEffectScale
L0005  mov      w0, #1
L0006  ldp      x19, x30, [sp], #0x10
L0007  ret

; 99702  ShootPointBullet::UpdateFollowActor(deltaTime)
L0000  sub      sp, sp, #0xb0
L0001  stp      x21, x20, [sp, #0x90]
L0002  stp      x19, x30, [sp, #0xa0]
L0003  ldr      x21, [x0, #0xe8]
L0004  mov      x19, x0
L0005  mov      x20, x1
L0006  mov      x1, xzr
L0007  mov      x0, x21
L0008  mov      x2, xzr
L0009  bl       ActorEntity::op_Inequality
L0010  tbz      w0, #0, L0056
L0011  ldr      x8, [x19, #0xd8]
L0012  cbz      x8, L0061
L0013  cbz      x21, L0061
L0014  ldr      x8, [x8, #0x60]
L0015  cbz      x8, L0061
L0016  ldr      x0, [x21, #0xb0]
L0017  ldr      x9, [x8, #0x28]
L0018  ldur     q0, [x8, #0x18]
L0019  ldr      w1, [x8, #0x14]
L0020  str      x9, [sp, #0x80]
L0021  str      q0, [sp, #0x70]
L0022  cbz      x0, L0061
L0023  ldrb     w4, [x19, #0x1c0]
L0024  ldr      q0, [sp, #0x70]
L0025  ldr      x9, [sp, #0x80]
L0026  ldrb     w3, [x8, #0x74]
L0027  add      x8, sp, #0x58
L0028  add      x2, sp, #0x40
L0029  mov      x5, xzr
L0030  str      q0, [sp, #0x40]
L0031  str      x9, [sp, #0x50]
L0032  bl       EntityDummyPoint::GetDummyPosition
L0033  ldur     q0, [sp, #0x58]
L0034  ldr      x8, [sp, #0x68]
L0035  add      x1, sp, #0x20
L0036  mov      x0, x19
L0037  str      q0, [sp, #0x20]
L0038  str      x8, [sp, #0x30]
L0039  bl       ShootPointBullet::SetCenter
L0040  ldr      x8, [x21, #0x30]
L0041  cbz      x8, L0061
L0042  ldr      x9, [x8, #0x88]
L0043  ldur     q0, [x8, #0x78]
L0044  mov      x1, sp
L0045  mov      x0, x19
L0046  str      x9, [sp, #0x10]
L0047  str      q0, [sp]
L0048  bl       ShootPointBullet::SetForward
L0049  mov      x0, x19
L0050  mov      x1, x20
L0051  bl       ShootPointBullet::SetScale
L0052  mov      x0, x19
L0053  bl       ShootPointBullet::SetEffectScale
L0054  mov      w0, #1
L0055  b        L0057
L0056  mov      w0, wzr
L0057  ldp      x19, x30, [sp, #0xa0]
L0058  ldp      x21, x20, [sp, #0x90]
L0059  add      sp, sp, #0xb0
L0060  ret
L0061  bl       ext_00011

; 99703  ShootPointBullet::UpdateFollowRotateActor(deltaTime)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0xd8]
L0002  cbz      x8, L0010
L0003  ldr      x8, [x8, #0x60]
L0004  cbz      x8, L0010
L0005  ldr      x8, [x8, #0x78]
L0006  cbz      x8, L0010
L0007  ldr      x2, [x8, #0x18]
L0008  ldr      x30, [sp], #0x10
L0009  b        ShootPointBullet::UpdateRotate
L0010  bl       ext_00011

; 99704  ShootPointBullet::UpdateRotate(deltaTime, distance)
L0000  sub      sp, sp, #0xd0
L0001  stp      x21, x20, [sp, #0xb0]
L0002  stp      x19, x30, [sp, #0xc0]
L0003  stp      xzr, xzr, [sp, #0x98]
L0004  str      xzr, [sp, #0x90]
L0005  mov      x20, x0
L0006  ldr      x0, [x0, #0xe8]
L0007  mov      x19, x2
L0008  mov      x21, x1
L0009  mov      x1, xzr
L0010  mov      x2, xzr
L0011  bl       ActorEntity::op_Inequality
L0012  tbz      w0, #0, L0044
L0013  ldr      x8, [x20, #0xd8]
L0014  cbz      x8, L0064
L0015  ldr      x9, [x20, #0xe8]
L0016  cbz      x9, L0064
L0017  ldr      x8, [x8, #0x60]
L0018  cbz      x8, L0064
L0019  ldr      x0, [x9, #0xb0]
L0020  ldr      x9, [x8, #0x28]
L0021  ldur     q0, [x8, #0x18]
L0022  ldr      w1, [x8, #0x14]
L0023  str      x9, [sp, #0x80]
L0024  str      q0, [sp, #0x70]
L0025  cbz      x0, L0064
L0026  ldrb     w4, [x20, #0x1c0]
L0027  ldr      q0, [sp, #0x70]
L0028  ldr      x9, [sp, #0x80]
L0029  ldrb     w3, [x8, #0x74]
L0030  add      x8, sp, #0x58
L0031  add      x2, sp, #0x40
L0032  mov      x5, xzr
L0033  str      q0, [sp, #0x40]
L0034  str      x9, [sp, #0x50]
L0035  bl       EntityDummyPoint::GetDummyPosition
L0036  ldr      x8, [sp, #0x68]
L0037  ldur     q0, [sp, #0x58]
L0038  add      x1, sp, #0x20
L0039  str      x8, [sp, #0xa0]
L0040  str      q0, [sp, #0x90]
L0041  str      q0, [sp, #0x20]
L0042  str      x8, [sp, #0x30]
L0043  b        L0053
L0044  mov      x0, x20
L0045  bl       ShootPointBullet::IsHitPointRotate
L0046  tbz      w0, #0, L0059
L0047  add      x8, x20, #0x1d8
L0048  ldr      x9, [x20, #0x1e8]
L0049  ldr      q0, [x8]
L0050  mov      x1, sp
L0051  str      x9, [sp, #0x10]
L0052  str      q0, [sp]
L0053  mov      x0, x20
L0054  mov      x2, x21
L0055  mov      x3, x19
L0056  bl       ShootPointBullet::UpdateRotate
L0057  mov      w0, #1
L0058  b        L0060
L0059  mov      w0, wzr
L0060  ldp      x19, x30, [sp, #0xc0]
L0061  ldp      x21, x20, [sp, #0xb0]
L0062  add      sp, sp, #0xd0
L0063  ret
L0064  bl       ext_00011

; 99705  ShootPointBullet::UpdateRotate(anchPoint, deltaTime, distance)
L0000  sub      sp, sp, #0x1e0
L0001  stp      x28, x26, [sp, #0x190]
L0002  stp      x25, x24, [sp, #0x1a0]
L0003  stp      x23, x22, [sp, #0x1b0]
L0004  stp      x21, x20, [sp, #0x1c0]
L0005  stp      x19, x30, [sp, #0x1d0]
L0006  adrp     x23, ext_00000
L0007  ldrb     w8, [x23, #0xf48]
L0008  mov      x21, x3
L0009  mov      x19, x2
L0010  mov      x22, x1
L0011  mov      x20, x0
L0012  tbnz     w8, #0, L0021
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x688]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x23, #0xf48]
L0021  stp      xzr, xzr, [sp, #0x178]
L0022  str      xzr, [sp, #0x170]
L0023  stp      xzr, xzr, [sp, #0x158]
L0024  str      xzr, [sp, #0x150]
L0025  stp      xzr, xzr, [sp, #0x138]
L0026  str      xzr, [sp, #0x130]
L0027  ldr      x8, [x20, #0xd8]
L0028  cbz      x8, L0194
L0029  ldr      x26, [x8, #0x60]
L0030  cbz      x26, L0194
L0031  ldr      x8, [x26, #0x78]
L0032  cbz      x8, L0194
L0033  adrp     x25, ext_00001
L0034  ldr      x25, [x25, #0x698]
L0035  ldr      x23, [x8, #0x20]
L0036  ldr      x0, [x25]
L0037  ldr      w9, [x0, #0xe0]
L0038  cbnz     w9, L0041
L0039  bl       ext_00016
L0040  ldr      x0, [x25]
L0041  ldr      x8, [x0, #0xb8]
L0042  ldr      x1, [x20, #0x1b8]
L0043  adrp     x24, ext_00001
L0044  mov      x2, xzr
L0045  ldr      x0, [x8, #0x18]
L0046  ldr      x24, [x24, #0x688]
L0047  bl       FP::op_Addition
L0048  mov      x1, x0
L0049  mov      x0, x23
L0050  mov      x2, xzr
L0051  bl       FP::op_Multiply
L0052  ldr      x23, [x20, #0xf8]
L0053  mov      x1, x19
L0054  mov      x2, xzr
L0055  bl       FP::op_Multiply
L0056  mov      x1, x0
L0057  mov      x0, x23
L0058  mov      x2, xzr
L0059  bl       FP::op_Subtraction
L0060  str      x0, [x20, #0xf8]
L0061  ldr      w8, [x26, #0x70]
L0062  cmp      w8, #1
L0063  b.ne     L0074
L0064  ldr      x0, [x20, #0x68]
L0065  cbz      x0, L0194
L0066  add      x8, sp, #0x110
L0067  mov      x1, xzr
L0068  bl       ActorEntity::get_Forward
L0069  ldr      q0, [sp, #0x110]
L0070  ldr      x8, [sp, #0x120]
L0071  str      q0, [sp, #0x130]
L0072  str      x8, [sp, #0x140]
L0073  b        L0084
L0074  ldr      x0, [x24]
L0075  ldr      w8, [x0, #0xe0]
L0076  cbnz     w8, L0079
L0077  bl       ext_00016
L0078  ldr      x0, [x24]
L0079  ldr      x8, [x0, #0xb8]
L0080  ldr      x9, [x8, #0xd8]
L0081  ldur     q0, [x8, #0xc8]
L0082  str      x9, [sp, #0x140]
L0083  str      q0, [sp, #0x130]
L0084  ldr      q0, [sp, #0x130]
L0085  ldr      x8, [sp, #0x140]
L0086  str      q0, [sp, #0x170]
L0087  str      x8, [sp, #0x180]
L0088  ldrb     w8, [x20, #0x1c0]
L0089  cbz      w8, L0120
L0090  ldr      q0, [sp, #0x170]
L0091  ldr      x8, [sp, #0x180]
L0092  ldr      x0, [x25]
L0093  str      q0, [sp, #0x110]
L0094  str      x8, [sp, #0x120]
L0095  ldr      w8, [x0, #0xe0]
L0096  cbnz     w8, L0098
L0097  bl       ext_00016
L0098  mov      w0, #-1
L0099  mov      x1, xzr
L0100  bl       FP::op_Implicit
L0101  ldr      x8, [x24]
L0102  mov      x23, x0
L0103  ldr      w9, [x8, #0xe0]
L0104  cbnz     w9, L0107
L0105  mov      x0, x8
L0106  bl       ext_00016
L0107  ldr      x8, [sp, #0x120]
L0108  ldr      q0, [sp, #0x110]
L0109  add      x0, sp, #0xd0
L0110  mov      x1, x23
L0111  str      x8, [sp, #0xe0]
L0112  add      x8, sp, #0xf0
L0113  mov      x2, xzr
L0114  str      q0, [sp, #0xd0]
L0115  bl       TSVector::op_Multiply
L0116  ldr      q0, [sp, #0xf0]
L0117  ldr      x8, [sp, #0x100]
L0118  str      q0, [sp, #0x170]
L0119  str      x8, [sp, #0x180]
L0120  ldr      q0, [sp, #0x170]
L0121  ldr      x8, [sp, #0x180]
L0122  add      x0, sp, #0xb0
L0123  mov      x2, xzr
L0124  str      q0, [sp, #0xb0]
L0125  str      x8, [sp, #0xc0]
L0126  ldr      x1, [x20, #0xf8]
L0127  add      x8, sp, #0x110
L0128  add      x23, sp, #0x98
L0129  bl       TSQuaternionUtil::RotateYAxis
L0130  ldr      x8, [sp, #0x120]
L0131  ldr      q0, [sp, #0x110]
L0132  ldr      x0, [x24]
L0133  str      x8, [sp, #0x180]
L0134  str      q0, [sp, #0x170]
L0135  ldr      x9, [x22, #0x10]
L0136  ldr      q1, [x22]
L0137  str      q0, [sp, #0xf0]
L0138  str      x8, [sp, #0x100]
L0139  str      x9, [sp, #0x120]
L0140  str      q1, [sp, #0x110]
L0141  ldr      w8, [x0, #0xe0]
L0142  cbnz     w8, L0144
L0143  bl       ext_00016
L0144  ldr      x8, [sp, #0x100]
L0145  ldr      q0, [sp, #0xf0]
L0146  add      x0, sp, #0x80
L0147  mov      x1, x21
L0148  str      x8, [sp, #0x90]
L0149  add      x8, sp, #0x98
L0150  mov      x2, xzr
L0151  str      q0, [sp, #0x80]
L0152  bl       TSVector::op_Multiply
L0153  ldr      x8, [sp, #0xa8]
L0154  ldr      q0, [x23]
L0155  ldr      q1, [sp, #0x110]
L0156  ldr      x9, [sp, #0x120]
L0157  str      x8, [sp, #0x50]
L0158  add      x8, sp, #0x98
L0159  add      x0, sp, #0x60
L0160  add      x1, sp, #0x40
L0161  mov      x2, xzr
L0162  str      q0, [sp, #0x40]
L0163  str      q1, [sp, #0x60]
L0164  str      x9, [sp, #0x70]
L0165  bl       TSVector::op_Addition
L0166  ldr      x8, [sp, #0xa8]
L0167  ldr      q0, [x23]
L0168  add      x1, sp, #0x20
L0169  mov      x0, x20
L0170  str      x8, [sp, #0x160]
L0171  str      q0, [sp, #0x150]
L0172  str      q0, [sp, #0x20]
L0173  str      x8, [sp, #0x30]
L0174  bl       ShootPointBullet::SetCenter
L0175  ldr      q0, [sp, #0x170]
L0176  ldr      x8, [sp, #0x180]
L0177  mov      x1, sp
L0178  mov      x0, x20
L0179  str      q0, [sp]
L0180  str      x8, [sp, #0x10]
L0181  bl       ShootPointBullet::SetForward
L0182  mov      x0, x20
L0183  mov      x1, x19
L0184  bl       ShootPointBullet::SetScale
L0185  mov      x0, x20
L0186  bl       ShootPointBullet::SetEffectScale
L0187  ldp      x19, x30, [sp, #0x1d0]
L0188  ldp      x21, x20, [sp, #0x1c0]
L0189  ldp      x23, x22, [sp, #0x1b0]
L0190  ldp      x25, x24, [sp, #0x1a0]
L0191  ldp      x28, x26, [sp, #0x190]
L0192  add      sp, sp, #0x1e0
L0193  ret
L0194  bl       ext_00011

; 99706  ShootPointBullet::UpdateFollowRotateActorEx(deltaTime)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xf49]
L0006  mov      x20, x1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xaa0]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x21, #0xf49]
L0017  adrp     x24, ext_00001
L0018  ldrb     w8, [x19, #0x130]
L0019  ldr      x24, [x24, #0x698]
L0020  cbz      w8, L0064
L0021  ldrb     w8, [x19, #0x160]
L0022  cbnz     w8, L0064
L0023  ldr      x8, [x19, #0xd8]
L0024  cbz      x8, L0269
L0025  ldr      x8, [x8, #0x60]
L0026  cbz      x8, L0269
L0027  ldr      x8, [x8, #0x78]
L0028  cbz      x8, L0269
L0029  ldr      x8, [x8, #0x28]
L0030  cbz      x8, L0269
L0031  ldr      x8, [x8, #0x38]
L0032  cbz      x8, L0269
L0033  ldrb     w8, [x8, #0x14]
L0034  cbz      w8, L0037
L0035  ldr      w8, [x19, #0x14c]
L0036  cbz      w8, L0064
L0037  ldrb     w8, [x19, #0x150]
L0038  cbz      w8, L0227
L0039  ldrb     w8, [x19, #0x100]
L0040  cbnz     w8, L0064
L0041  ldr      w8, [x19, #0x148]
L0042  ldr      x0, [x24]
L0043  mov      w9, #0x138
L0044  mov      w10, #0x140
L0045  cmp      w8, #1
L0046  csel     x9, x10, x9, eq
L0047  ldr      w8, [x0, #0xe0]
L0048  ldr      x21, [x19, x9]
L0049  ldr      x22, [x19, #0x158]
L0050  cbnz     w8, L0052
L0051  bl       ext_00016
L0052  mov      x0, x22
L0053  mov      x1, x21
L0054  mov      x2, xzr
L0055  bl       FP::op_Addition
L0056  ldr      x8, [x19, #0x10]
L0057  cbz      x8, L0269
L0058  ldr      x1, [x8, #0x20]
L0059  mov      x2, xzr
L0060  bl       FP::op_LessThanOrEqual
L0061  tbz      w0, #0, L0064
L0062  mov      w8, #1
L0063  strb     w8, [x19, #0x100]
L0064  ldrb     w8, [x19, #0x100]
L0065  ldr      x21, [x19, #0x110]
L0066  cbz      w8, L0146
L0067  ldr      x0, [x24]
L0068  adrp     x25, ext_00001
L0069  ldr      x22, [x19, #0x108]
L0070  ldr      w23, [x19, #0x148]
L0071  ldr      w8, [x0, #0xe0]
L0072  ldr      x25, [x25, #0xaa0]
L0073  cbnz     w8, L0075
L0074  bl       ext_00016
L0075  mov      w0, w23
L0076  mov      x1, xzr
L0077  bl       FP::op_Implicit
L0078  mov      x1, x0
L0079  mov      x0, x22
L0080  mov      x2, xzr
L0081  bl       FP::op_Multiply
L0082  mov      x1, x20
L0083  mov      x2, xzr
L0084  bl       FP::op_Multiply
L0085  mov      x1, x0
L0086  mov      x0, x21
L0087  mov      x2, xzr
L0088  bl       FP::op_Addition
L0089  ldr      x8, [x25]
L0090  ldp      x21, x22, [x19, #0x118]
L0091  mov      x23, x0
L0092  ldr      w9, [x8, #0xe0]
L0093  cbnz     w9, L0096
L0094  mov      x0, x8
L0095  bl       ext_00016
L0096  mov      x0, x23
L0097  mov      x1, x22
L0098  mov      x2, x21
L0099  mov      x3, xzr
L0100  bl       TSMath::Clamp
L0101  mov      x21, x0
L0102  mov      x0, x19
L0103  mov      x1, x20
L0104  mov      x2, x21
L0105  bl       ShootPointBullet::UpdateRotate
L0106  tbz      w0, #0, L0154
L0107  str      x21, [x19, #0x110]
L0108  ldr      x0, [x24]
L0109  ldr      x21, [x19, #0x108]
L0110  ldr      x22, [x19, #0x128]
L0111  ldr      w23, [x19, #0x148]
L0112  ldr      w8, [x0, #0xe0]
L0113  cbnz     w8, L0115
L0114  bl       ext_00016
L0115  mov      w0, w23
L0116  mov      x1, xzr
L0117  bl       FP::op_Implicit
L0118  mov      x1, x0
L0119  mov      x0, x22
L0120  mov      x2, xzr
L0121  bl       FP::op_Multiply
L0122  mov      x1, x20
L0123  mov      x2, xzr
L0124  bl       FP::op_Multiply
L0125  mov      x1, x0
L0126  mov      x0, x21
L0127  mov      x2, xzr
L0128  bl       FP::op_Addition
L0129  ldr      x8, [x19, #0xd8]
L0130  str      x0, [x19, #0x108]
L0131  cbz      x8, L0269
L0132  ldr      x8, [x8, #0x60]
L0133  cbz      x8, L0269
L0134  ldr      x8, [x8, #0x78]
L0135  cbz      x8, L0269
L0136  ldr      w9, [x19, #0x148]
L0137  ldrb     w11, [x19, #0x161]
L0138  ldr      x10, [x8, #0x28]
L0139  cmp      w9, #1
L0140  cbz      w11, L0156
L0141  b.ne     L0157
L0142  cbz      x10, L0269
L0143  add      x9, x8, #0x18
L0144  add      x8, x10, #0x18
L0145  b        L0160
L0146  mov      x0, x19
L0147  mov      x1, x20
L0148  mov      x2, x21
L0149  ldp      x19, x30, [sp, #0x30]
L0150  ldp      x21, x20, [sp, #0x20]
L0151  ldp      x23, x22, [sp, #0x10]
L0152  ldp      x25, x24, [sp], #0x40
L0153  b        ShootPointBullet::UpdateRotate
L0154  mov      w0, wzr
L0155  b        L0222
L0156  b.ne     L0142
L0157  cbz      x10, L0269
L0158  add      x9, x10, #0x18
L0159  add      x8, x8, #0x18
L0160  ldr      x0, [x24]
L0161  ldr      x20, [x9]
L0162  ldr      x21, [x8]
L0163  ldr      w9, [x0, #0xe0]
L0164  cbnz     w9, L0166
L0165  bl       ext_00016
L0166  mov      x0, x21
L0167  mov      x1, x20
L0168  mov      x2, xzr
L0169  bl       FP::op_LessThan
L0170  tbz      w0, #0, L0181
L0171  ldr      x0, [x24]
L0172  ldr      x22, [x19, #0x110]
L0173  ldr      w8, [x0, #0xe0]
L0174  cbnz     w8, L0176
L0175  bl       ext_00016
L0176  mov      x0, x22
L0177  mov      x1, x20
L0178  mov      x2, xzr
L0179  bl       FP::op_GreaterThanOrEqual
L0180  tbnz     w0, #0, L0200
L0181  ldr      x0, [x24]
L0182  ldr      w8, [x0, #0xe0]
L0183  cbnz     w8, L0185
L0184  bl       ext_00016
L0185  mov      x0, x21
L0186  mov      x1, x20
L0187  mov      x2, xzr
L0188  bl       FP::op_GreaterThan
L0189  tbz      w0, #0, L0221
L0190  ldr      x0, [x24]
L0191  ldr      x21, [x19, #0x110]
L0192  ldr      w8, [x0, #0xe0]
L0193  cbnz     w8, L0195
L0194  bl       ext_00016
L0195  mov      x0, x21
L0196  mov      x1, x20
L0197  mov      x2, xzr
L0198  bl       FP::op_LessThanOrEqual
L0199  tbz      w0, #0, L0221
L0200  ldrb     w8, [x19, #0x130]
L0201  cbz      w8, L0220
L0202  ldr      w10, [x19, #0x148]
L0203  ldr      w9, [x19, #0x14c]
L0204  ldr      w8, [x19, #0x134]
L0205  strb     wzr, [x19, #0x150]
L0206  neg      w10, w10
L0207  add      w11, w9, #1
L0208  str      w10, [x19, #0x148]
L0209  str      w11, [x19, #0x14c]
L0210  cbz      w8, L0221
L0211  mov      w10, #0xaaab
L0212  add      w9, w8, w9
L0213  movk     w10, #0xaaaa, lsl #16
L0214  umull    x9, w9, w10
L0215  lsr      x9, x9, #0x21
L0216  cmp      w9, w8
L0217  cset     w8, hs
L0218  strb     w8, [x19, #0x160]
L0219  b.lo     L0221
L0220  strb     wzr, [x19, #0x100]
L0221  mov      w0, #1
L0222  ldp      x19, x30, [sp, #0x30]
L0223  ldp      x21, x20, [sp, #0x20]
L0224  ldp      x23, x22, [sp, #0x10]
L0225  ldp      x25, x24, [sp], #0x40
L0226  ret
L0227  ldrb     w8, [x19, #0x100]
L0228  cbz      w8, L0039
L0229  ldr      w8, [x19, #0x148]
L0230  cmp      w8, #1
L0231  b.ne     L0248
L0232  ldr      x0, [x24]
L0233  ldr      x21, [x19, #0x140]
L0234  ldr      w8, [x0, #0xe0]
L0235  cbnz     w8, L0237
L0236  bl       ext_00016
L0237  mov      w0, wzr
L0238  mov      x1, xzr
L0239  bl       FP::op_Implicit
L0240  mov      x1, x0
L0241  mov      x0, x21
L0242  mov      x2, xzr
L0243  bl       FP::op_GreaterThan
L0244  tbnz     w0, #0, L0261
L0245  ldr      w8, [x19, #0x148]
L0246  cmp      w8, #1
L0247  b.eq     L0039
L0248  ldr      x0, [x24]
L0249  ldr      x21, [x19, #0x138]
L0250  ldr      w8, [x0, #0xe0]
L0251  cbnz     w8, L0253
L0252  bl       ext_00016
L0253  mov      w0, wzr
L0254  mov      x1, xzr
L0255  bl       FP::op_Implicit
L0256  mov      x1, x0
L0257  mov      x0, x21
L0258  mov      x2, xzr
L0259  bl       FP::op_GreaterThan
L0260  tbz      w0, #0, L0039
L0261  ldr      x8, [x19, #0x10]
L0262  cbz      x8, L0269
L0263  ldr      x8, [x8, #0x20]
L0264  mov      w9, #1
L0265  strb     w9, [x19, #0x150]
L0266  strb     wzr, [x19, #0x100]
L0267  str      x8, [x19, #0x158]
L0268  b        L0039
L0269  bl       ext_00011

; 99707  ShootPointBullet::OnDestroy()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xf4a]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00241
L0007  ldr      x0, [x0, #0xb18]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xf4a]
L0011  ldr      x8, [x19, #0xe0]
L0012  cbz      x8, L0019
L0013  ldr      x9, [x8, #0x18]
L0014  ldr      x0, [x8, #0x40]
L0015  ldr      x2, [x8, #0x28]
L0016  mov      x1, x19
L0017  blr      x9
L0018  str      xzr, [x19, #0xe0]
L0019  ldr      x20, [x19, #0x1b0]
L0020  cbz      x20, L0047
L0021  adrp     x10, ext_00241
L0022  ldr      x8, [x20]
L0023  ldr      x10, [x10, #0xb18]
L0024  ldrh     w9, [x8, #0x12e]
L0025  ldr      x1, [x10]
L0026  cbz      x9, L0035
L0027  ldr      x10, [x8, #0xb0]
L0028  add      x10, x10, #8
L0029  ldur     x11, [x10, #-8]
L0030  cmp      x11, x1
L0031  b.eq     L0039
L0032  subs     x9, x9, #1
L0033  add      x10, x10, #0x10
L0034  b.ne     L0029
L0035  mov      w2, #4
L0036  mov      x0, x20
L0037  bl       ext_00042
L0038  b        L0043
L0039  ldr      w9, [x10]
L0040  add      w9, w9, #4
L0041  add      x8, x8, w9, sxtw #4
L0042  add      x0, x8, #0x138
L0043  ldp      x8, x1, [x0]
L0044  mov      x0, x20
L0045  blr      x8
L0046  str      xzr, [x19, #0x1b0]
L0047  mov      x0, x19
L0048  bl       ShootPointBullet::ProcessDetroyAction
L0049  str      xzr, [x19, #0x178]
L0050  ldp      x19, x30, [sp, #0x10]
L0051  ldr      x20, [sp], #0x20
L0052  ret

; 99708  ShootPointBullet::ProcessDetroyAction()
L0000  sub      sp, sp, #0x110
L0001  stp      x28, x20, [sp, #0xf0]
L0002  stp      x19, x30, [sp, #0x100]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xf4b]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x688]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xf4b]
L0012  stp      xzr, xzr, [sp, #0xd8]
L0013  str      xzr, [sp, #0xd0]
L0014  ldr      x8, [x19, #0x30]
L0015  cbz      x8, L0081
L0016  ldr      x8, [x19, #0x80]
L0017  cbz      x8, L0081
L0018  ldr      x8, [x19, #0x10]
L0019  cbz      x8, L0085
L0020  ldrb     w8, [x8, #0xa8]
L0021  cbnz     w8, L0081
L0022  ldr      x8, [x19, #0xd8]
L0023  cbz      x8, L0085
L0024  ldr      w8, [x8, #0xc8]
L0025  cmp      w8, #1
L0026  b.ne     L0081
L0027  adrp     x20, ext_00001
L0028  ldr      x20, [x20, #0x688]
L0029  ldr      x0, [x20]
L0030  ldr      w8, [x0, #0xe0]
L0031  cbnz     w8, L0034
L0032  bl       ext_00016
L0033  ldr      x0, [x20]
L0034  ldr      x8, [x0, #0xb8]
L0035  add      x0, sp, #0xd0
L0036  mov      x1, xzr
L0037  ldr      x9, [x8, #0xd8]
L0038  ldur     q0, [x8, #0xc8]
L0039  str      x9, [sp, #0xe0]
L0040  str      q0, [sp, #0xd0]
L0041  bl       TSVector::Negate
L0042  ldr      x8, [x20]
L0043  ldr      x0, [x19, #0x80]
L0044  ldr      w1, [x19, #0x4c]
L0045  ldr      w2, [x19, #0x54]
L0046  ldr      x8, [x8, #0xb8]
L0047  ldr      x9, [x8, #0xd8]
L0048  ldur     q0, [x8, #0xc8]
L0049  str      x9, [sp, #0xc0]
L0050  str      q0, [sp, #0xb0]
L0051  ldr      x8, [x19, #0x30]
L0052  cbz      x8, L0085
L0053  ldr      x9, [x8, #0x48]
L0054  ldur     q0, [x8, #0x38]
L0055  ldr      q1, [sp, #0xd0]
L0056  ldr      x8, [sp, #0xe0]
L0057  str      x9, [sp, #0xa0]
L0058  str      q0, [sp, #0x90]
L0059  str      q1, [sp, #0x70]
L0060  str      x8, [sp, #0x80]
L0061  cbz      x0, L0085
L0062  ldr      w7, [x19, #0x50]
L0063  ldr      q0, [sp, #0xb0]
L0064  ldr      x8, [sp, #0xc0]
L0065  ldr      q1, [sp, #0x90]
L0066  ldr      x9, [sp, #0xa0]
L0067  ldr      q2, [sp, #0x70]
L0068  ldr      x10, [sp, #0x80]
L0069  add      x3, sp, #0x50
L0070  add      x4, sp, #0x30
L0071  add      x5, sp, #0x10
L0072  mov      w6, wzr
L0073  str      q0, [sp, #0x50]
L0074  str      x8, [sp, #0x60]
L0075  str      q1, [sp, #0x30]
L0076  str      x9, [sp, #0x40]
L0077  str      q2, [sp, #0x10]
L0078  str      x10, [sp, #0x20]
L0079  str      xzr, [sp]
L0080  bl       SkillRepeatMgr::TriggerHitSceneEvent
L0081  ldp      x19, x30, [sp, #0x100]
L0082  ldp      x28, x20, [sp, #0xf0]
L0083  add      sp, sp, #0x110
L0084  ret
L0085  bl       ext_00011

; 99709  ShootPointBullet::.ctor()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x21, ext_00001
L0005  ldrb     w8, [x20, #0xf4c]
L0006  ldr      x21, [x21, #0x698]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0xa08]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00241
L0016  ldr      x0, [x0, #0xb90]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x20, #0xf4c]
L0020  ldr      x0, [x21]
L0021  adrp     x20, ext_00241
L0022  adrp     x22, ext_00241
L0023  ldr      w8, [x0, #0xe0]
L0024  ldr      x20, [x20, #0xb90]
L0025  ldr      x22, [x22, #0xa08]
L0026  cbnz     w8, L0028
L0027  bl       ext_00016
L0028  mov      w0, wzr
L0029  mov      x1, xzr
L0030  bl       FP::op_Implicit
L0031  str      x0, [x19, #0xf8]
L0032  mov      w23, #1
L0033  mov      w0, wzr
L0034  mov      x1, xzr
L0035  strb     w23, [x19, #0x100]
L0036  bl       FP::op_Implicit
L0037  str      x0, [x19, #0x108]
L0038  mov      w0, wzr
L0039  mov      x1, xzr
L0040  bl       FP::op_Implicit
L0041  str      x0, [x19, #0x110]
L0042  mov      w0, wzr
L0043  mov      x1, xzr
L0044  bl       FP::op_Implicit
L0045  str      x0, [x19, #0x118]
L0046  mov      w0, wzr
L0047  mov      x1, xzr
L0048  bl       FP::op_Implicit
L0049  str      x0, [x19, #0x120]
L0050  mov      w0, wzr
L0051  mov      x1, xzr
L0052  bl       FP::op_Implicit
L0053  str      x0, [x19, #0x128]
L0054  ldr      x8, [x21]
L0055  mov      w0, #1
L0056  mov      x1, xzr
L0057  ldr      x9, [x8, #0xb8]
L0058  ldr      x9, [x9, #0x30]
L0059  str      x9, [x19, #0x138]
L0060  ldr      x9, [x8, #0xb8]
L0061  ldr      x9, [x9, #0x30]
L0062  str      w23, [x19, #0x148]
L0063  str      x9, [x19, #0x140]
L0064  ldr      x8, [x8, #0xb8]
L0065  ldr      x8, [x8, #0x30]
L0066  str      x8, [x19, #0x158]
L0067  bl       FP::op_Implicit
L0068  str      x0, [x19, #0x168]
L0069  mov      w0, wzr
L0070  mov      x1, xzr
L0071  bl       FP::op_Implicit
L0072  str      x0, [x19, #0x170]
L0073  ldr      x8, [x21]
L0074  ldr      x8, [x8, #0xb8]
L0075  ldr      x8, [x8, #0x18]
L0076  str      x8, [x19, #0x190]
L0077  ldr      x0, [x20]
L0078  bl       ext_00004
L0079  mov      x20, x0
L0080  bl       ShootPointShieldFunc::.ctor
L0081  str      x20, [x19, #0x1a0]
L0082  ldr      x0, [x22]
L0083  bl       ext_00004
L0084  mov      x20, x0
L0085  bl       ShootPointDamageFunc::.ctor
L0086  str      x20, [x19, #0x1a8]
L0087  ldr      x8, [x21]
L0088  mov      x0, x19
L0089  mov      x1, xzr
L0090  ldr      x8, [x8, #0xb8]
L0091  ldr      x8, [x8, #0x18]
L0092  str      x8, [x19, #0x1b8]
L0093  ldp      x19, x30, [sp, #0x20]
L0094  ldp      x21, x20, [sp, #0x10]
L0095  ldp      x23, x22, [sp], #0x30
L0096  b        Bullet::.ctor
