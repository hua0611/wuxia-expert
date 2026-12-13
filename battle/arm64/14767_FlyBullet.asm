; 99579  FlyBullet::GetTypeId()
L0000  mov      w0, #6
L0001  ret

; 99580  FlyBullet::get_name()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_00000
L0003  adrp     x20, ext_00241
L0004  ldrb     w8, [x19, #0xef2]
L0005  ldr      x20, [x20, #0x9c0]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00241
L0008  ldr      x0, [x0, #0x9c0]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x19, #0xef2]
L0012  ldr      x0, [x20]
L0013  ldp      x19, x30, [sp, #0x10]
L0014  ldr      x20, [sp], #0x20
L0015  ret

; 99581  FlyBullet::SetPosition(pos)
L0000  sub      sp, sp, #0x50
L0001  str      x30, [sp, #0x40]
L0002  ldrb     w8, [x0, #0x361]
L0003  cbz      w8, L0014
L0004  ldr      x8, [x0, #0x368]
L0005  ldr      x9, [x1, #0x10]
L0006  ldr      q0, [x1]
L0007  str      x9, [sp, #0x30]
L0008  str      q0, [sp, #0x20]
L0009  cbz      x8, L0030
L0010  ldr      x9, [sp, #0x30]
L0011  ldr      q0, [sp, #0x20]
L0012  str      x9, [x8, #0x88]
L0013  stur     q0, [x8, #0x78]
L0014  ldr      x0, [x0, #0x30]
L0015  ldr      x8, [x1, #0x10]
L0016  ldr      q0, [x1]
L0017  str      x8, [sp, #0x30]
L0018  str      q0, [sp, #0x20]
L0019  cbz      x0, L0030
L0020  ldr      q0, [sp, #0x20]
L0021  ldr      x8, [sp, #0x30]
L0022  mov      x1, sp
L0023  mov      x2, xzr
L0024  str      q0, [sp]
L0025  str      x8, [sp, #0x10]
L0026  bl       EntityTransform::set_position
L0027  ldr      x30, [sp, #0x40]
L0028  add      sp, sp, #0x50
L0029  ret
L0030  bl       ext_00011

; 99582  FlyBullet::SetForward(forward)
L0000  sub      sp, sp, #0x70
L0001  stp      x21, x20, [sp, #0x50]
L0002  stp      x19, x30, [sp, #0x60]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xef3]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x688]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xef3]
L0013  ldrb     w8, [x20, #0x361]
L0014  cbz      w8, L0025
L0015  ldr      x8, [x20, #0x368]
L0016  ldr      x9, [x19, #0x10]
L0017  ldr      q0, [x19]
L0018  str      x9, [sp, #0x40]
L0019  str      q0, [sp, #0x30]
L0020  cbz      x8, L0053
L0021  ldr      x9, [sp, #0x40]
L0022  ldr      q0, [sp, #0x30]
L0023  str      x9, [x8, #0xa0]
L0024  str      q0, [x8, #0x90]
L0025  adrp     x8, ext_00001
L0026  ldr      x8, [x8, #0x688]
L0027  ldr      x20, [x20, #0x30]
L0028  ldr      x0, [x8]
L0029  ldr      w8, [x0, #0xe0]
L0030  cbnz     w8, L0032
L0031  bl       ext_00016
L0032  add      x8, sp, #0x18
L0033  mov      x0, x19
L0034  mov      x1, xzr
L0035  bl       TSVector::get_normalized
L0036  ldur     q0, [sp, #0x18]
L0037  ldr      x8, [sp, #0x28]
L0038  str      q0, [sp, #0x30]
L0039  str      x8, [sp, #0x40]
L0040  cbz      x20, L0053
L0041  ldr      q0, [sp, #0x30]
L0042  ldr      x8, [sp, #0x40]
L0043  mov      x1, sp
L0044  mov      x0, x20
L0045  mov      x2, xzr
L0046  str      q0, [sp]
L0047  str      x8, [sp, #0x10]
L0048  bl       EntityTransform::SetForwardNormal
L0049  ldp      x19, x30, [sp, #0x60]
L0050  ldp      x21, x20, [sp, #0x50]
L0051  add      sp, sp, #0x70
L0052  ret
L0053  bl       ext_00011

; 99583  FlyBullet::SetMemPool(memPool)
L0000  str      x1, [x0, #0x438]
L0001  ret

; 99584  FlyBullet::SelfDestroy()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xef4]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00241
L0007  ldr      x0, [x0, #0x9c8]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xef4]
L0011  ldr      x0, [x19, #0x438]
L0012  cbz      x0, L0020
L0013  adrp     x8, ext_00241
L0014  ldr      x8, [x8, #0x9c8]
L0015  mov      x1, x19
L0016  ldp      x19, x30, [sp, #0x10]
L0017  ldr      x2, [x8]
L0018  ldr      x20, [sp], #0x20
L0019  b        ext_00065
L0020  bl       ext_00011

; 99585  FlyBullet::SetBulletReduceSpeed()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xef5]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xef5]
L0011  ldr      x8, [x19, #0xd8]
L0012  cbz      x8, L0046
L0013  adrp     x21, ext_00001
L0014  ldr      x21, [x21, #0x698]
L0015  ldr      x20, [x8, #0x198]
L0016  ldr      x0, [x21]
L0017  ldr      w9, [x0, #0xe0]
L0018  cbnz     w9, L0020
L0019  bl       ext_00016
L0020  mov      w0, wzr
L0021  mov      x1, xzr
L0022  bl       FP::op_Implicit
L0023  mov      x1, x0
L0024  mov      x0, x20
L0025  mov      x2, xzr
L0026  bl       FP::op_GreaterThan
L0027  tbz      w0, #0, L0043
L0028  ldr      x8, [x19, #0xd8]
L0029  cbz      x8, L0046
L0030  ldr      x0, [x21]
L0031  ldr      x20, [x19, #0x4c8]
L0032  ldr      x21, [x8, #0x190]
L0033  ldr      w9, [x0, #0xe0]
L0034  cbnz     w9, L0036
L0035  bl       ext_00016
L0036  mov      x0, x20
L0037  mov      x1, x21
L0038  mov      x2, xzr
L0039  bl       FP::op_Addition
L0040  mov      w8, #0x101
L0041  str      x0, [x19, #0x4c8]
L0042  strh     w8, [x19, #0x4d0]
L0043  ldp      x19, x30, [sp, #0x10]
L0044  ldp      x21, x20, [sp], #0x20
L0045  ret
L0046  bl       ext_00011

; 99586  FlyBullet::SetBulletSpeed(orcSpeed)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xef6]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xef6]
L0013  ldr      x9, [x20, #0xd8]
L0014  cbz      x9, L0065
L0015  ldr      w8, [x9, #0x174]
L0016  cmp      w8, #1
L0017  b.ne     L0065
L0018  adrp     x8, ext_00001
L0019  ldrb     w10, [x20, #0x4d0]
L0020  ldr      x8, [x8, #0x698]
L0021  cbz      w10, L0043
L0022  strb     wzr, [x20, #0x4d0]
L0023  ldr      x0, [x8]
L0024  ldr      x21, [x9, #0x190]
L0025  ldr      w8, [x0, #0xe0]
L0026  cbnz     w8, L0028
L0027  bl       ext_00016
L0028  mov      x0, x19
L0029  mov      x1, x21
L0030  mov      x2, xzr
L0031  bl       FP::op_Subtraction
L0032  ldr      x8, [x20, #0xd8]
L0033  cbz      x8, L0070
L0034  ldr      x1, [x8, #0x1a0]
L0035  mov      x2, xzr
L0036  mov      x19, x0
L0037  bl       FP::op_GreaterThan
L0038  tbnz     w0, #0, L0065
L0039  ldr      x8, [x20, #0xd8]
L0040  cbz      x8, L0070
L0041  ldr      x19, [x8, #0x1a0]
L0042  b        L0065
L0043  ldrb     w9, [x20, #0x4d1]
L0044  cbz      w9, L0065
L0045  ldr      x9, [x20, #0x10]
L0046  cbz      x9, L0070
L0047  ldr      x0, [x8]
L0048  ldr      x21, [x9, #0x20]
L0049  ldr      x22, [x20, #0x4c0]
L0050  ldr      w8, [x0, #0xe0]
L0051  cbnz     w8, L0053
L0052  bl       ext_00016
L0053  mov      x0, x21
L0054  mov      x1, x22
L0055  mov      x2, xzr
L0056  bl       FP::op_Subtraction
L0057  ldr      x8, [x20, #0xd8]
L0058  cbz      x8, L0070
L0059  ldr      x1, [x8, #0x198]
L0060  mov      x2, xzr
L0061  bl       FP::op_GreaterThanOrEqual
L0062  tbz      w0, #0, L0065
L0063  ldr      x19, [x20, #0x4d8]
L0064  strb     wzr, [x20, #0x4d1]
L0065  mov      x0, x19
L0066  ldp      x19, x30, [sp, #0x20]
L0067  ldp      x21, x20, [sp, #0x10]
L0068  ldr      x22, [sp], #0x30
L0069  ret
L0070  bl       ext_00011

; 99587  FlyBullet::Create(baseParam, flyBulletParam)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  sub      sp, sp, #0x770
L0007  adrp     x21, ext_00000
L0008  ldrb     w8, [x21, #0xef7]
L0009  mov      x20, x2
L0010  mov      x22, x1
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0066
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x750]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x698]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0x9b8]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0x9c8]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00202
L0026  ldr      x0, [x0, #0xb30]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00137
L0029  ldr      x0, [x0, #0x78]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00001
L0032  ldr      x0, [x0, #0xf00]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00202
L0035  ldr      x0, [x0, #0xb18]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00241
L0038  ldr      x0, [x0, #0x960]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00202
L0041  ldr      x0, [x0, #0xb28]
L0042  bl       ext_00002
L0043  adrp     x0, ext_00202
L0044  ldr      x0, [x0, #0xb08]
L0045  bl       ext_00002
L0046  adrp     x0, ext_00241
L0047  ldr      x0, [x0, #0x828]
L0048  bl       ext_00002
L0049  adrp     x0, ext_00001
L0050  ldr      x0, [x0, #0xaa0]
L0051  bl       ext_00002
L0052  adrp     x0, ext_00137
L0053  ldr      x0, [x0, #0x488]
L0054  bl       ext_00002
L0055  adrp     x0, ext_00001
L0056  ldr      x0, [x0, #0x778]
L0057  bl       ext_00002
L0058  adrp     x0, ext_00001
L0059  ldr      x0, [x0, #0x688]
L0060  bl       ext_00002
L0061  adrp     x0, ext_00001
L0062  ldr      x0, [x0, #0xf08]
L0063  bl       ext_00002
L0064  mov      w8, #1
L0065  strb     w8, [x21, #0xef7]
L0066  movi     v0.2d, #0000000000000000
L0067  str      xzr, [sp, #0x758]
L0068  str      xzr, [sp, #0x750]
L0069  str      xzr, [sp, #0x740]
L0070  str      xzr, [sp, #0x738]
L0071  str      xzr, [sp, #0x730]
L0072  str      xzr, [sp, #0x720]
L0073  str      xzr, [sp, #0x718]
L0074  str      xzr, [sp, #0x710]
L0075  str      xzr, [sp, #0x700]
L0076  str      xzr, [sp, #0x6f8]
L0077  str      xzr, [sp, #0x6f0]
L0078  str      xzr, [sp, #0x6e0]
L0079  str      xzr, [sp, #0x6d8]
L0080  str      xzr, [sp, #0x6d0]
L0081  str      xzr, [sp, #0x6a0]
L0082  str      xzr, [sp, #0x698]
L0083  str      xzr, [sp, #0x690]
L0084  str      xzr, [sp, #0x688]
L0085  str      xzr, [sp, #0x680]
L0086  str      xzr, [sp, #0x678]
L0087  str      xzr, [sp, #0x670]
L0088  str      xzr, [sp, #0x668]
L0089  str      q0, [sp, #0x6c0]
L0090  str      q0, [sp, #0x6b0]
L0091  ldr      x9, [x22, #0x30]
L0092  ldp      q2, q0, [x22, #0x10]
L0093  ldr      q1, [x22]
L0094  add      x8, x19, #0x1f8
L0095  add      x0, x19, #0x230
L0096  mov      w2, #0x90
L0097  mov      x1, x20
L0098  str      x9, [x8, #0x30]
L0099  stp      q2, q0, [x8, #0x10]
L0100  str      q1, [x8]
L0101  bl       ext_00307
L0102  ldrb     w8, [x20, #0x88]
L0103  ldr      w25, [x22, #0x10]
L0104  ldr      x26, [x22, #8]
L0105  ldr      x24, [x20]
L0106  and      w8, w8, #1
L0107  strb     w8, [x19, #0x440]
L0108  ldr      x0, [x22, #8]
L0109  mov      x1, xzr
L0110  bl       ActorEntityHelper::GetEnemySide
L0111  str      x0, [x22, #0x28]
L0112  str      w1, [x22, #0x30]
L0113  cbz      x24, L2194
L0114  ldr      x8, [x24, #0x68]
L0115  cbz      x8, L2194
L0116  ldr      w8, [x8, #0x34]
L0117  str      w8, [x22, #0x34]
L0118  cbz      x26, L2194
L0119  ldr      x0, [x26, #0x30]
L0120  cbz      x0, L2194
L0121  add      x8, sp, #0x510
L0122  mov      x1, xzr
L0123  bl       EntityTransform::get_rotation
L0124  ldr      q0, [sp, #0x520]
L0125  ldr      q1, [sp, #0x510]
L0126  str      q0, [sp, #0x5b0]
L0127  str      q1, [sp, #0x5a0]
L0128  stp      q1, q0, [x19, #0xe0]
L0129  ldr      x8, [x24, #0x70]
L0130  cbz      x8, L2194
L0131  ldr      x8, [x8, #0x18]
L0132  add      x1, sp, #0x630
L0133  mov      x0, x19
L0134  str      x8, [x19, #0x448]
L0135  ldr      x8, [x22, #0x30]
L0136  ldp      q1, q0, [x22, #0x10]
L0137  ldr      q2, [x22]
L0138  str      x8, [sp, #0x660]
L0139  str      q0, [sp, #0x650]
L0140  str      q1, [sp, #0x640]
L0141  str      q2, [sp, #0x630]
L0142  bl       Bullet::BaseCreate
L0143  tbz      w0, #0, L0244
L0144  ldr      x8, [x24, #0x58]
L0145  cbz      x8, L2194
L0146  ldrb     w9, [x8, #0x13]
L0147  ldr      x8, [x19, #0x4e8]
L0148  strb     w9, [x19, #0x120]
L0149  cbz      x8, L2194
L0150  adrp     x29, ext_00001
L0151  ldr      x29, [x29, #0x698]
L0152  mov      w9, #1
L0153  str      w9, [x8, #0x8c]
L0154  str      x24, [x19, #0xd0]
L0155  str      wzr, [x19, #0x2d0]
L0156  ldr      x0, [x29]
L0157  adrp     x27, ext_00001
L0158  ldr      w8, [x0, #0xe0]
L0159  ldr      x27, [x27, #0x688]
L0160  cbnz     w8, L0162
L0161  bl       ext_00016
L0162  adrp     x23, ext_00001
L0163  ldr      x23, [x23, #0x778]
L0164  mov      w0, wzr
L0165  mov      x1, xzr
L0166  bl       FP::op_Implicit
L0167  mov      w8, #0x100
L0168  str      x0, [x19, #0x350]
L0169  strh     w8, [x19, #0x300]
L0170  ldr      x8, [x29]
L0171  ldr      x9, [x8, #0xb8]
L0172  ldr      x9, [x9, #0x30]
L0173  str      x9, [x19, #0x4c0]
L0174  ldr      x9, [x8, #0xb8]
L0175  ldr      x9, [x9, #0x30]
L0176  strh     wzr, [x19, #0x4d0]
L0177  str      x9, [x19, #0x4c8]
L0178  ldr      x9, [x8, #0xb8]
L0179  ldr      x9, [x9, #0x18]
L0180  str      x9, [x19, #0x2c8]
L0181  ldr      x0, [x27]
L0182  ldr      w9, [x0, #0xe0]
L0183  cbnz     w9, L0187
L0184  bl       ext_00016
L0185  ldr      x0, [x27]
L0186  ldr      x8, [x29]
L0187  ldr      x9, [x0, #0xb8]
L0188  mov      w0, wzr
L0189  mov      x1, xzr
L0190  ldr      x10, [x9, #0x48]
L0191  ldur     q0, [x9, #0x38]
L0192  add      x9, x19, #0x1a8
L0193  str      x10, [x9, #0x10]
L0194  str      q0, [x9]
L0195  ldr      x9, [x8, #0xb8]
L0196  ldr      x9, [x9, #0x30]
L0197  str      x9, [x19, #0x1c0]
L0198  ldr      x8, [x8, #0xb8]
L0199  ldr      x8, [x8, #0x30]
L0200  str      x8, [x19, #0x2e0]
L0201  bl       FP::op_Implicit
L0202  str      x0, [x19, #0x308]
L0203  mov      w0, wzr
L0204  mov      x1, xzr
L0205  bl       FP::op_Implicit
L0206  str      x0, [x19, #0x310]
L0207  ldr      x8, [x29]
L0208  add      x10, x19, #0x328
L0209  ldr      x9, [x8, #0xb8]
L0210  ldr      x9, [x9, #0x30]
L0211  str      x9, [x19, #0x318]
L0212  ldr      x9, [x27]
L0213  ldr      x9, [x9, #0xb8]
L0214  ldur     q0, [x9, #0x38]
L0215  ldr      x9, [x9, #0x48]
L0216  str      q0, [x10]
L0217  str      x9, [x10, #0x10]
L0218  ldr      x9, [x8, #0xb8]
L0219  ldr      x9, [x9, #0x30]
L0220  str      x9, [x19, #0x348]
L0221  ldr      x8, [x8, #0xb8]
L0222  ldr      x8, [x8, #0x30]
L0223  strh     wzr, [x19, #0x360]
L0224  str      xzr, [x19, #0x370]
L0225  str      x8, [x19, #0x358]
L0226  ldr      x0, [x23]
L0227  ldr      w8, [x0, #0xe0]
L0228  cbnz     w8, L0230
L0229  bl       ext_00016
L0230  adrp     x22, ext_00000
L0231  ldrb     w8, [x22, #0x6ea]
L0232  cbnz     w8, L0238
L0233  adrp     x0, ext_00001
L0234  ldr      x0, [x0, #0x778]
L0235  bl       ext_00002
L0236  mov      w8, #1
L0237  strb     w8, [x22, #0x6ea]
L0238  ldr      x0, [x23]
L0239  add      x21, x19, #0x378
L0240  ldr      w8, [x0, #0xe0]
L0241  cbz      w8, L0246
L0242  mov      w8, #1
L0243  b        L0249
L0244  mov      w0, wzr
L0245  b        L2186
L0246  bl       ext_00016
L0247  ldr      x0, [x23]
L0248  ldrb     w8, [x22, #0x6ea]
L0249  ldr      x9, [x0, #0xb8]
L0250  ldr      q0, [x9]
L0251  str      q0, [x21]
L0252  cbnz     w8, L0258
L0253  mov      x0, x23
L0254  bl       ext_00002
L0255  ldr      x0, [x23]
L0256  mov      w8, #1
L0257  strb     w8, [x22, #0x6ea]
L0258  ldr      w8, [x0, #0xe0]
L0259  cbnz     w8, L0262
L0260  bl       ext_00016
L0261  ldr      x0, [x23]
L0262  ldr      x8, [x0, #0xb8]
L0263  add      x23, x19, #0x3f8
L0264  ldr      q0, [x8]
L0265  stp      wzr, wzr, [x21, #0x24]
L0266  str      q0, [x21, #0x10]
L0267  ldr      x8, [x27]
L0268  ldr      x9, [x8, #0xb8]
L0269  ldr      x10, [x9, #0x48]
L0270  ldur     q0, [x9, #0x38]
L0271  str      x10, [x19, #0x3f0]
L0272  str      q0, [x19, #0x3e0]
L0273  ldr      x9, [x8, #0xb8]
L0274  ldr      x10, [x9, #0x48]
L0275  ldur     q0, [x9, #0x38]
L0276  str      x10, [x23, #0x10]
L0277  str      q0, [x23]
L0278  ldr      x8, [x8, #0xb8]
L0279  ldr      x9, [x8, #0x48]
L0280  ldur     q0, [x8, #0x38]
L0281  str      x9, [x19, #0x420]
L0282  str      q0, [x19, #0x410]
L0283  ldr      x8, [x29]
L0284  ldr      x9, [x8, #0xb8]
L0285  ldr      x9, [x9, #0x30]
L0286  str      x9, [x19, #0x428]
L0287  ldr      x8, [x8, #0xb8]
L0288  ldr      x9, [x8, #0x30]
L0289  ldr      x8, [x19, #0x3d8]
L0290  str      x9, [x19, #0x430]
L0291  cbz      x8, L2194
L0292  ldr      w9, [x8, #0x1c]
L0293  mov      w10, #1
L0294  mov      w0, wzr
L0295  mov      x1, xzr
L0296  add      w9, w9, #1
L0297  stp      wzr, w9, [x8, #0x18]
L0298  str      xzr, [x19, #0x3b8]
L0299  str      xzr, [x19, #0x3c8]
L0300  str      w10, [x19, #0x3d0]
L0301  bl       FP::op_Implicit
L0302  mov      w8, #0x100
L0303  str      x0, [x19, #0x3c0]
L0304  strb     wzr, [x19, #0x2ea]
L0305  strh     w8, [x19, #0x2e8]
L0306  strb     wzr, [x19, #0x470]
L0307  ldr      x8, [x24, #0x60]
L0308  cbz      x8, L2194
L0309  ldrb     w9, [x8, #0x78]
L0310  strb     w9, [x19, #0x2d4]
L0311  ldr      x8, [x8, #0x98]
L0312  str      x8, [x19, #0x2d8]
L0313  ldr      x8, [x24, #0x60]
L0314  cbz      x8, L2194
L0315  ldr      w9, [x8, #0x7c]
L0316  mov      x2, xzr
L0317  str      w9, [x19, #0x508]
L0318  ldr      x9, [x8, #0x18]
L0319  str      xzr, [x19, #0x340]
L0320  str      x9, [x19, #0x320]
L0321  ldr      x0, [x8, #0xf8]
L0322  ldr      x1, [x20, #0x68]
L0323  bl       FP::op_Multiply
L0324  str      x0, [x19, #0x108]
L0325  ldr      x8, [x24, #0x60]
L0326  cbz      x8, L2194
L0327  ldr      x8, [x8, #0x100]
L0328  ldr      x0, [x19, #0x2a0]
L0329  mov      x1, xzr
L0330  mov      x2, xzr
L0331  str      x8, [x19, #0x110]
L0332  bl       ActorEntity::op_Inequality
L0333  tbz      w0, #0, L0361
L0334  ldr      x0, [x19, #0xb8]
L0335  cbz      x0, L2194
L0336  adrp     x9, ext_00001
L0337  ldr      x9, [x9, #0xf00]
L0338  ldr      w10, [x0, #0x1c]
L0339  ldr      x1, [x19, #0x2a0]
L0340  ldr      x8, [x0, #0x10]
L0341  ldr      x9, [x9]
L0342  add      w10, w10, #1
L0343  str      w10, [x0, #0x1c]
L0344  cbz      x8, L2194
L0345  ldrsw    x10, [x0, #0x18]
L0346  ldr      w11, [x8, #0x18]
L0347  cmp      w10, w11
L0348  b.hs     L0354
L0349  add      w9, w10, #1
L0350  add      x8, x8, x10, lsl #3
L0351  str      w9, [x0, #0x18]
L0352  str      x1, [x8, #0x20]
L0353  b        L0358
L0354  ldr      x8, [x9, #0x20]
L0355  ldr      x8, [x8, #0xc0]
L0356  ldr      x2, [x8, #0x70]
L0357  bl       ext_00075
L0358  ldr      w8, [x19, #0x2d0]
L0359  add      w8, w8, #1
L0360  str      w8, [x19, #0x2d0]
L0361  ldr      x22, [x24, #0x60]
L0362  str      w25, [sp, #0x64]
L0363  cbz      x22, L2194
L0364  adrp     x28, ext_00001
L0365  ldrb     w8, [x22, #0xa0]
L0366  ldr      x28, [x28, #0x9c8]
L0367  cbz      w8, L0433
L0368  ldr      x9, [x26]
L0369  ldr      x8, [x28]
L0370  ldrb     w11, [x9, #0x130]
L0371  ldrb     w10, [x8, #0x130]
L0372  cmp      w11, w10
L0373  b.lo     L0433
L0374  ldr      x9, [x9, #0xc8]
L0375  add      x9, x9, x10, lsl #3
L0376  ldur     x9, [x9, #-8]
L0377  cmp      x9, x8
L0378  b.ne     L0433
L0379  ldr      x0, [x26, #0x248]
L0380  cbz      x0, L2194
L0381  mov      x1, xzr
L0382  bl       HeroAttackCmpt::get_MainSkillID
L0383  ldr      x8, [x26, #0x248]
L0384  cbz      x8, L2194
L0385  ldr      w22, [sp, #0x64]
L0386  adrp     x21, ext_00137
L0387  ldr      x21, [x21, #0x78]
L0388  cmp      w22, w0
L0389  b.ne     L0393
L0390  ldr      x8, [x8, #0x20]
L0391  cbnz     x8, L0402
L0392  b        L2194
L0393  mov      x0, x8
L0394  mov      x1, xzr
L0395  bl       HeroAttackCmpt::get_SecondSkillID
L0396  cmp      w22, w0
L0397  b.ne     L0424
L0398  ldr      x8, [x26, #0x248]
L0399  cbz      x8, L2194
L0400  ldr      x8, [x8, #0x28]
L0401  cbz      x8, L2194
L0402  ldr      x0, [x8, #0x70]
L0403  cbz      x0, L2194
L0404  ldr      w10, [x0, #0x1c]
L0405  ldr      x8, [x0, #0x10]
L0406  ldr      x9, [x21]
L0407  add      w10, w10, #1
L0408  str      w10, [x0, #0x1c]
L0409  cbz      x8, L2194
L0410  ldrsw    x10, [x0, #0x18]
L0411  ldr      w11, [x8, #0x18]
L0412  cmp      w10, w11
L0413  b.hs     L0419
L0414  add      w9, w10, #1
L0415  add      x8, x8, x10, lsl #3
L0416  str      w9, [x0, #0x18]
L0417  str      x19, [x8, #0x20]
L0418  b        L0424
L0419  ldr      x8, [x9, #0x20]
L0420  mov      x1, x19
L0421  ldr      x8, [x8, #0xc0]
L0422  ldr      x2, [x8, #0x70]
L0423  bl       ext_00075
L0424  ldr      x0, [x29]
L0425  ldr      w8, [x0, #0xe0]
L0426  cbnz     w8, L0428
L0427  bl       ext_00016
L0428  mov      w0, #0x3e7
L0429  mov      x1, xzr
L0430  bl       FP::op_Implicit
L0431  str      x0, [x19, #0x2d8]
L0432  ldr      x22, [x24, #0x60]
L0433  str      x22, [x19, #0xd8]
L0434  ldr      x8, [x20, #0x70]
L0435  str      x23, [sp, #0x58]
L0436  str      x8, [x19, #0x118]
L0437  ldr      x8, [x24, #0x68]
L0438  cbz      x8, L2194
L0439  ldr      x0, [x29]
L0440  ldr      x23, [x8, #0x78]
L0441  ldr      x25, [x19, #0x218]
L0442  ldr      w8, [x0, #0xe0]
L0443  cbnz     w8, L0445
L0444  bl       ext_00016
L0445  mov      x0, x23
L0446  mov      x1, x25
L0447  mov      x2, xzr
L0448  bl       FP::op_Multiply
L0449  str      x0, [x19, #0x2c0]
L0450  mov      w0, wzr
L0451  mov      x1, xzr
L0452  str      xzr, [x19, #0x100]
L0453  strb     wzr, [x19, #0x148]
L0454  bl       FP::op_Implicit
L0455  str      x0, [x19, #0x150]
L0456  str      xzr, [x19, #0x2f8]
L0457  ldr      x8, [x24, #0x68]
L0458  cbz      x8, L2194
L0459  ldr      x9, [x8, #0x20]
L0460  ldr      x10, [x19, #0x118]
L0461  ldr      x8, [x19, #0x10]
L0462  str      x9, [x19, #0x138]
L0463  str      x10, [x19, #0x128]
L0464  cbz      x8, L2194
L0465  ldr      x9, [x8, #0x20]
L0466  ldr      x8, [x19, #0xd8]
L0467  str      x9, [x19, #0x130]
L0468  cbz      x8, L2194
L0469  ldr      x8, [x8, #0x130]
L0470  add      x0, sp, #0x5a0
L0471  mov      w2, #0x90
L0472  mov      x1, x20
L0473  add      x23, sp, #0x510
L0474  str      x8, [x19, #0x318]
L0475  bl       ext_00159
L0476  ldur     q0, [x23, #0x98]
L0477  ldr      x8, [sp, #0x5b8]
L0478  add      x21, x19, #0x158
L0479  add      x0, sp, #0x510
L0480  mov      w2, #0x90
L0481  mov      x1, x20
L0482  str      q0, [x21]
L0483  str      x8, [x21, #0x10]
L0484  bl       ext_00159
L0485  ldr      x8, [sp, #0x528]
L0486  ldur     q0, [x23, #8]
L0487  str      x8, [x19, #0x500]
L0488  str      q0, [x19, #0x4f0]
L0489  ldr      x8, [x24, #0x60]
L0490  cbz      x8, L2194
L0491  ldr      x8, [x8, #0x70]
L0492  str      x21, [sp, #0x50]
L0493  cbz      x8, L2194
L0494  adrp     x13, ext_00001
L0495  ldrb     w8, [x8, #0x58]
L0496  ldr      x13, [x13, #0xf08]
L0497  cbz      w8, L0650
L0498  ldr      x8, [x26]
L0499  ldr      x10, [x28]
L0500  add      x21, x19, #0x4f0
L0501  ldrb     w9, [x8, #0x130]
L0502  ldrb     w11, [x10, #0x130]
L0503  cmp      w9, w11
L0504  b.lo     L0510
L0505  ldr      x12, [x8, #0xc8]
L0506  add      x11, x12, x11, lsl #3
L0507  ldur     x11, [x11, #-8]
L0508  cmp      x11, x10
L0509  b.eq     L0554
L0510  ldr      x10, [x13]
L0511  ldrb     w11, [x10, #0x130]
L0512  cmp      w9, w11
L0513  b.lo     L0519
L0514  ldr      x9, [x8, #0xc8]
L0515  add      x9, x9, x11, lsl #3
L0516  ldur     x9, [x9, #-8]
L0517  cmp      x9, x10
L0518  b.eq     L0601
L0519  ldr      x0, [x20, #0x58]
L0520  mov      x1, xzr
L0521  mov      x2, xzr
L0522  bl       ActorEntity::op_Inequality
L0523  tbz      w0, #0, L0650
L0524  ldr      x0, [x20, #0x58]
L0525  cbz      x0, L2194
L0526  add      x8, sp, #0x5a0
L0527  mov      x1, xzr
L0528  bl       ActorEntity::get_Position
L0529  ldr      q0, [sp, #0x5a0]
L0530  ldr      x8, [sp, #0x5b0]
L0531  ldr      x0, [x27]
L0532  str      q0, [sp, #0x6f0]
L0533  str      x8, [sp, #0x700]
L0534  str      q0, [sp, #0x5a0]
L0535  str      x8, [sp, #0x5b0]
L0536  ldr      x8, [x21, #0x10]
L0537  ldr      q0, [x21]
L0538  str      x8, [sp, #0x520]
L0539  str      q0, [sp, #0x510]
L0540  ldr      w8, [x0, #0xe0]
L0541  cbnz     w8, L0543
L0542  bl       ext_00016
L0543  ldr      q0, [sp, #0x5a0]
L0544  ldr      x8, [sp, #0x5b0]
L0545  ldr      q1, [sp, #0x510]
L0546  ldr      x9, [sp, #0x520]
L0547  add      x0, sp, #0x3d0
L0548  add      x1, sp, #0x3b0
L0549  str      q0, [sp, #0x3d0]
L0550  str      x8, [sp, #0x3e0]
L0551  str      q1, [sp, #0x3b0]
L0552  str      x9, [sp, #0x3c0]
L0553  b        L0647
L0554  ldr      x9, [x8, #0x288]
L0555  ldr      x1, [x8, #0x290]
L0556  add      x8, sp, #0x510
L0557  mov      x0, x26
L0558  blr      x9
L0559  ldr      q0, [sp, #0x510]
L0560  ldr      x8, [sp, #0x520]
L0561  str      q0, [sp, #0x5a0]
L0562  str      x8, [sp, #0x5b0]
L0563  ldr      x8, [x19, #0xd8]
L0564  cbz      x8, L2194
L0565  ldr      x8, [x8, #0x70]
L0566  cbz      x8, L2194
L0567  ldr      x9, [x8, #0x50]
L0568  ldr      q0, [x8, #0x40]
L0569  ldr      x0, [x27]
L0570  str      x9, [sp, #0x520]
L0571  str      q0, [sp, #0x510]
L0572  ldr      w8, [x0, #0xe0]
L0573  cbnz     w8, L0575
L0574  bl       ext_00016
L0575  ldr      x8, [sp, #0x5b0]
L0576  ldr      q0, [sp, #0x5a0]
L0577  ldr      q1, [sp, #0x510]
L0578  ldr      x9, [sp, #0x520]
L0579  str      x8, [sp, #0x4e0]
L0580  add      x8, sp, #0x4f0
L0581  add      x0, sp, #0x4d0
L0582  add      x1, sp, #0x4b0
L0583  mov      x2, xzr
L0584  str      q0, [sp, #0x4d0]
L0585  str      q1, [sp, #0x4b0]
L0586  str      x9, [sp, #0x4c0]
L0587  bl       TSVector::op_Addition
L0588  ldr      x8, [sp, #0x500]
L0589  ldr      q0, [sp, #0x4f0]
L0590  add      x0, sp, #0x490
L0591  add      x1, sp, #0x470
L0592  str      x8, [sp, #0x740]
L0593  str      q0, [sp, #0x730]
L0594  str      q0, [sp, #0x490]
L0595  str      x8, [sp, #0x4a0]
L0596  ldr      q0, [x21]
L0597  ldr      x8, [x21, #0x10]
L0598  str      q0, [sp, #0x470]
L0599  str      x8, [sp, #0x480]
L0600  b        L0647
L0601  ldr      x9, [x8, #0x288]
L0602  ldr      x1, [x8, #0x290]
L0603  add      x8, sp, #0x510
L0604  mov      x0, x26
L0605  blr      x9
L0606  ldr      q0, [sp, #0x510]
L0607  ldr      x8, [sp, #0x520]
L0608  str      q0, [sp, #0x5a0]
L0609  str      x8, [sp, #0x5b0]
L0610  ldr      x8, [x19, #0xd8]
L0611  cbz      x8, L2194
L0612  ldr      x8, [x8, #0x70]
L0613  cbz      x8, L2194
L0614  ldr      x9, [x8, #0x50]
L0615  ldr      q0, [x8, #0x40]
L0616  ldr      x0, [x27]
L0617  str      x9, [sp, #0x520]
L0618  str      q0, [sp, #0x510]
L0619  ldr      w8, [x0, #0xe0]
L0620  cbnz     w8, L0622
L0621  bl       ext_00016
L0622  ldr      x8, [sp, #0x5b0]
L0623  ldr      q0, [sp, #0x5a0]
L0624  ldr      q1, [sp, #0x510]
L0625  ldr      x9, [sp, #0x520]
L0626  str      x8, [sp, #0x460]
L0627  add      x8, sp, #0x4f0
L0628  add      x0, sp, #0x450
L0629  add      x1, sp, #0x430
L0630  mov      x2, xzr
L0631  str      q0, [sp, #0x450]
L0632  str      q1, [sp, #0x430]
L0633  str      x9, [sp, #0x440]
L0634  bl       TSVector::op_Addition
L0635  ldr      x8, [sp, #0x500]
L0636  ldr      q0, [sp, #0x4f0]
L0637  add      x0, sp, #0x410
L0638  add      x1, sp, #0x3f0
L0639  str      x8, [sp, #0x720]
L0640  str      q0, [sp, #0x710]
L0641  str      q0, [sp, #0x410]
L0642  str      x8, [sp, #0x420]
L0643  ldr      q0, [x21]
L0644  ldr      x8, [x21, #0x10]
L0645  str      q0, [sp, #0x3f0]
L0646  str      x8, [sp, #0x400]
L0647  mov      x2, xzr
L0648  bl       TSVector::Distance
L0649  str      x0, [x19, #0x108]
L0650  ldr      x0, [x29]
L0651  ldr      x23, [x19, #0x160]
L0652  str      x26, [sp, #0x70]
L0653  ldr      w8, [x0, #0xe0]
L0654  cbnz     w8, L0657
L0655  bl       ext_00016
L0656  ldr      x0, [x29]
L0657  ldr      x8, [x0, #0xb8]
L0658  adrp     x28, ext_00241
L0659  mov      x0, x23
L0660  mov      x2, xzr
L0661  ldr      x1, [x8, #0x50]
L0662  ldr      x28, [x28, #0x828]
L0663  bl       FP::op_LessThanOrEqual
L0664  tbz      w0, #0, L0673
L0665  ldr      x0, [x28]
L0666  ldr      w8, [x0, #0xe0]
L0667  cbnz     w8, L0670
L0668  bl       ext_00016
L0669  ldr      x0, [x28]
L0670  ldr      x8, [x0, #0xb8]
L0671  ldr      x8, [x8, #8]
L0672  str      x8, [x19, #0x160]
L0673  cbz      x22, L2194
L0674  ldrb     w8, [x22, #0x158]
L0675  cbz      w8, L0679
L0676  ldr      x8, [x20, #0x58]
L0677  str      x8, [x19, #0x70]
L0678  b        L0680
L0679  str      xzr, [x19, #0x70]
L0680  ldr      x0, [x29]
L0681  ldp      x21, x23, [x20, #8]
L0682  ldr      x26, [x20, #0x18]
L0683  ldr      w8, [x0, #0xe0]
L0684  cbnz     w8, L0687
L0685  bl       ext_00016
L0686  ldr      x0, [x29]
L0687  ldr      x8, [x0, #0xb8]
L0688  mov      x0, x23
L0689  mov      x2, xzr
L0690  mov      x27, x29
L0691  ldr      x1, [x8, #0x50]
L0692  bl       FP::op_LessThan
L0693  tbz      w0, #0, L0701
L0694  ldr      x0, [x28]
L0695  ldr      w8, [x0, #0xe0]
L0696  cbnz     w8, L0699
L0697  bl       ext_00016
L0698  ldr      x0, [x28]
L0699  ldr      x8, [x0, #0xb8]
L0700  ldr      x23, [x8, #8]
L0701  add      x1, sp, #0x398
L0702  mov      x0, x19
L0703  add      x29, sp, #0x510
L0704  stp      x21, x23, [x19, #0x170]
L0705  str      x26, [x19, #0x180]
L0706  stp      x21, x23, [x19, #0x1e0]
L0707  str      x26, [x19, #0x1f0]
L0708  str      x21, [sp, #0x398]
L0709  str      x26, [sp, #0x3a8]
L0710  str      x23, [sp, #0x48]
L0711  str      x23, [sp, #0x3a0]
L0712  bl       FlyBullet::SetPosition
L0713  ldr      x0, [x27]
L0714  ldr      w8, [x0, #0xe0]
L0715  cbnz     w8, L0717
L0716  bl       ext_00016
L0717  mov      w0, wzr
L0718  mov      x1, xzr
L0719  add      x25, sp, #0x2c8
L0720  bl       FP::op_Implicit
L0721  str      x0, [x19, #0x1d8]
L0722  adrp     x8, ext_00001
L0723  ldr      x8, [x8, #0x688]
L0724  ldr      x28, [sp, #0x70]
L0725  add      x23, x20, #0x20
L0726  ldr      x0, [x8]
L0727  ldr      w8, [x0, #0xe0]
L0728  cbnz     w8, L0730
L0729  bl       ext_00016
L0730  add      x8, sp, #0x5a0
L0731  mov      x0, x23
L0732  mov      x1, xzr
L0733  bl       TSVector::get_normalized
L0734  ldur     q0, [x29, #0x98]
L0735  ldr      x8, [sp, #0x5a0]
L0736  add      x1, sp, #0x380
L0737  mov      x0, x19
L0738  str      q0, [sp, #0x750]
L0739  str      x8, [sp, #0x78]
L0740  str      x8, [sp, #0x380]
L0741  stur     q0, [x25, #0xc0]
L0742  bl       FlyBullet::SetForward
L0743  ldr      x8, [x28, #0x188]
L0744  add      x25, sp, #0x2c8
L0745  cbz      x8, L2194
L0746  ldr      x0, [x8, #0x40]
L0747  cbz      x0, L2194
L0748  ldr      x8, [x27]
L0749  mov      w1, #0x66
L0750  mov      x2, xzr
L0751  mov      x29, x27
L0752  ldr      x8, [x8, #0xb8]
L0753  ldr      x23, [x8, #0x18]
L0754  bl       BattleGlobalAttrData::GetAttrValue
L0755  mov      x1, x0
L0756  mov      x0, x23
L0757  mov      x2, xzr
L0758  bl       FP::op_Addition
L0759  ldr      x8, [x22, #0x28]
L0760  cbz      x8, L2194
L0761  mov      x1, x0
L0762  ldr      x0, [x8, #0x20]
L0763  mov      x2, xzr
L0764  bl       FP::op_Multiply
L0765  ldr      x8, [x24, #0x60]
L0766  cbz      x8, L2194
L0767  ldr      x8, [x8, #0x70]
L0768  cbz      x8, L2194
L0769  ldrb     w8, [x8, #0x59]
L0770  mov      x23, x0
L0771  cbz      w8, L0812
L0772  ldr      x0, [x29]
L0773  ldr      w8, [x0, #0xe0]
L0774  cbnz     w8, L0776
L0775  bl       ext_00016
L0776  mov      w0, wzr
L0777  mov      x1, xzr
L0778  bl       FP::op_Implicit
L0779  mov      x1, x0
L0780  ldr      x0, [sp, #0x78]
L0781  mov      x2, xzr
L0782  bl       FP::op_LessThan
L0783  tbz      w0, #0, L0812
L0784  ldr      x0, [x29]
L0785  ldr      x28, [x19, #0x30]
L0786  ldr      w8, [x0, #0xe0]
L0787  cbnz     w8, L0789
L0788  bl       ext_00016
L0789  mov      w0, #-1
L0790  mov      x1, xzr
L0791  bl       FP::op_Implicit
L0792  mov      x1, x0
L0793  mov      x0, x23
L0794  mov      x2, xzr
L0795  bl       FP::op_Multiply
L0796  mov      x1, x0
L0797  add      x0, sp, #0x5a0
L0798  mov      x2, x23
L0799  mov      x3, x23
L0800  mov      x4, xzr
L0801  str      xzr, [sp, #0x5b0]
L0802  str      xzr, [sp, #0x5a8]
L0803  str      xzr, [sp, #0x5a0]
L0804  bl       TSVector::.ctor
L0805  cbz      x28, L2194
L0806  ldr      q0, [sp, #0x5a0]
L0807  ldr      x8, [sp, #0x5b0]
L0808  add      x1, sp, #0x360
L0809  str      q0, [sp, #0x360]
L0810  str      x8, [sp, #0x370]
L0811  b        L0828
L0812  ldr      x28, [x19, #0x30]
L0813  add      x0, sp, #0x5a0
L0814  mov      x1, x23
L0815  mov      x2, x23
L0816  mov      x3, x23
L0817  mov      x4, xzr
L0818  str      xzr, [sp, #0x5b0]
L0819  str      xzr, [sp, #0x5a8]
L0820  str      xzr, [sp, #0x5a0]
L0821  bl       TSVector::.ctor
L0822  cbz      x28, L2194
L0823  ldr      q0, [sp, #0x5a0]
L0824  ldr      x8, [sp, #0x5b0]
L0825  add      x1, sp, #0x340
L0826  str      q0, [sp, #0x340]
L0827  str      x8, [sp, #0x350]
L0828  mov      x0, x28
L0829  mov      x2, xzr
L0830  bl       EntityTransform::set_Scale
L0831  adrp     x8, ext_00001
L0832  ldr      q0, [sp, #0x750]
L0833  ldr      x8, [x8, #0x688]
L0834  ldr      x28, [x22, #0x128]
L0835  str      q0, [sp, #0x4f0]
L0836  ldr      x0, [x8]
L0837  ldr      w8, [x0, #0xe0]
L0838  cbnz     w8, L0840
L0839  bl       ext_00016
L0840  ldr      x8, [sp, #0x78]
L0841  ldr      q0, [sp, #0x4f0]
L0842  add      x0, sp, #0x328
L0843  mov      x1, x28
L0844  str      x8, [sp, #0x328]
L0845  add      x8, sp, #0x510
L0846  mov      x2, xzr
L0847  stur     q0, [x25, #0x68]
L0848  bl       TSVector::op_Multiply
L0849  ldr      x8, [sp, #0x520]
L0850  ldr      q0, [sp, #0x510]
L0851  add      x9, x19, #0x188
L0852  str      x8, [sp, #0x5b0]
L0853  str      q0, [sp, #0x5a0]
L0854  str      x8, [x9, #0x10]
L0855  str      q0, [x9]
L0856  ldr      x8, [x19, #0x320]
L0857  strb     wzr, [x19, #0x1a0]
L0858  cbz      x8, L2194
L0859  ldr      w8, [x8, #0x10]
L0860  str      x9, [sp, #0x68]
L0861  cmp      w8, #5
L0862  b.eq     L0870
L0863  cmp      w8, #1
L0864  b.ne     L0877
L0865  ldr      x8, [sp, #0x78]
L0866  str      x8, [x19, #0x328]
L0867  ldr      q0, [sp, #0x750]
L0868  str      q0, [x19, #0x330]
L0869  b        L0877
L0870  ldr      x8, [x19, #0x10]
L0871  str      x28, [x19, #0x348]
L0872  str      x28, [x19, #0x350]
L0873  cbz      x8, L2194
L0874  ldr      x8, [x8, #0x20]
L0875  strb     wzr, [x19, #0x360]
L0876  str      x8, [x19, #0x358]
L0877  strb     wzr, [x19, #0x1c8]
L0878  ldr      x0, [x29]
L0879  ldr      w8, [x0, #0xe0]
L0880  cbnz     w8, L0882
L0881  bl       ext_00016
L0882  mov      w0, wzr
L0883  mov      x1, xzr
L0884  bl       FP::op_Implicit
L0885  str      x0, [x19, #0x1d0]
L0886  ldrb     w8, [x22, #0x138]
L0887  cbz      w8, L1188
L0888  ldr      x0, [x29]
L0889  ldr      x25, [x22, #0x140]
L0890  ldr      w8, [x0, #0xe0]
L0891  cbnz     w8, L0894
L0892  bl       ext_00016
L0893  ldr      x0, [x29]
L0894  ldr      x8, [x0, #0xb8]
L0895  mov      x0, x25
L0896  mov      x2, xzr
L0897  ldr      x1, [x8, #0x68]
L0898  bl       FP::op_GreaterThan
L0899  tbz      w0, #0, L1188
L0900  ldrb     w8, [x20, #0x38]
L0901  tbnz     w8, #0, L0914
L0902  ldr      x0, [x29]
L0903  ldr      x25, [x22, #0x150]
L0904  ldr      w8, [x0, #0xe0]
L0905  cbnz     w8, L0908
L0906  bl       ext_00016
L0907  ldr      x0, [x29]
L0908  ldr      x8, [x0, #0xb8]
L0909  mov      x0, x25
L0910  mov      x2, xzr
L0911  ldr      x1, [x8, #0x68]
L0912  bl       FP::op_GreaterThan
L0913  tbz      w0, #0, L1188
L0914  add      x0, sp, #0x5a0
L0915  mov      w2, #0x90
L0916  mov      x1, x20
L0917  bl       ext_00159
L0918  adrp     x9, ext_00001
L0919  ldr      x8, [sp, #0x5f0]
L0920  ldr      q0, [sp, #0x5e0]
L0921  ldr      x9, [x9, #0x688]
L0922  str      x8, [sp, #0x520]
L0923  str      q0, [sp, #0x510]
L0924  ldr      x0, [x9]
L0925  ldr      w8, [x0, #0xe0]
L0926  cbnz     w8, L0928
L0927  bl       ext_00016
L0928  ldr      x8, [sp, #0x520]
L0929  ldr      q0, [sp, #0x510]
L0930  add      x0, sp, #0x310
L0931  add      x1, sp, #0x2f8
L0932  str      x8, [sp, #0x320]
L0933  ldr      x8, [sp, #0x48]
L0934  mov      x2, xzr
L0935  str      x21, [sp, #0x2f8]
L0936  str      q0, [sp, #0x310]
L0937  str      x8, [sp, #0x300]
L0938  add      x8, sp, #0x4f0
L0939  str      x26, [sp, #0x308]
L0940  bl       TSVector::op_Subtraction
L0941  ldr      q0, [sp, #0x4f0]
L0942  ldr      x8, [sp, #0x500]
L0943  ldr      x0, [x29]
L0944  str      q0, [sp, #0x6d0]
L0945  str      x8, [sp, #0x6e0]
L0946  ldr      w8, [x0, #0xe0]
L0947  cbnz     w8, L0949
L0948  bl       ext_00016
L0949  mov      w0, wzr
L0950  mov      x1, xzr
L0951  bl       FP::op_Implicit
L0952  str      x0, [sp, #0x6d8]
L0953  add      x0, sp, #0x6d0
L0954  mov      x1, xzr
L0955  bl       TSVector::get_magnitude
L0956  ldr      x8, [x29]
L0957  mov      x23, x0
L0958  mov      x2, xzr
L0959  ldr      x9, [x8, #0xb8]
L0960  ldr      x8, [x22, #0x150]
L0961  ldr      x1, [x9, #0x68]
L0962  mov      x0, x8
L0963  bl       FP::op_GreaterThan
L0964  tbz      w0, #0, L0966
L0965  ldr      x23, [x22, #0x150]
L0966  ldr      x0, [x29]
L0967  ldr      w8, [x0, #0xe0]
L0968  cbnz     w8, L0971
L0969  bl       ext_00016
L0970  ldr      x0, [x29]
L0971  ldr      x8, [x0, #0xb8]
L0972  mov      x0, x23
L0973  mov      x2, xzr
L0974  ldr      x1, [x8, #0x58]
L0975  bl       FP::op_GreaterThan
L0976  tbz      w0, #0, L1188
L0977  ldr      x25, [x22, #0x140]
L0978  str      x25, [x19, #0x1d0]
L0979  ldr      x0, [x29]
L0980  ldr      w8, [x0, #0xe0]
L0981  cbnz     w8, L0984
L0982  bl       ext_00016
L0983  ldr      x0, [x29]
L0984  ldr      x8, [x0, #0xb8]
L0985  mov      x0, x25
L0986  mov      x2, xzr
L0987  ldr      x1, [x8, #0x58]
L0988  bl       FP::op_GreaterThan
L0989  tbz      w0, #0, L1188
L0990  ldr      x0, [x29]
L0991  ldr      x25, [x19, #0x318]
L0992  ldr      w8, [x0, #0xe0]
L0993  cbnz     w8, L0996
L0994  bl       ext_00016
L0995  ldr      x0, [x29]
L0996  ldr      x8, [x0, #0xb8]
L0997  mov      x0, x25
L0998  mov      x2, xzr
L0999  ldr      x1, [x8, #0x58]
L1000  bl       FP::op_GreaterThan
L1001  ldr      x8, [x29]
L1002  mov      w25, w0
L1003  ldr      w9, [x8, #0xe0]
L1004  cbnz     w9, L1007
L1005  mov      x0, x8
L1006  bl       ext_00016
L1007  tbz      w25, #0, L1053
L1008  adrp     x21, ext_00001
L1009  ldr      x21, [x21, #0xaa0]
L1010  mov      w0, #2
L1011  mov      x1, xzr
L1012  bl       FP::op_Implicit
L1013  ldr      x1, [x19, #0x318]
L1014  mov      x2, xzr
L1015  bl       FP::op_Multiply
L1016  mov      x1, x23
L1017  mov      x2, xzr
L1018  bl       FP::op_Multiply
L1019  mov      x25, x0
L1020  mov      x0, x28
L1021  mov      x1, x28
L1022  mov      x2, xzr
L1023  bl       FP::op_Multiply
L1024  mov      x1, x0
L1025  mov      x0, x25
L1026  mov      x2, xzr
L1027  bl       FP::op_Addition
L1028  ldr      x8, [x21]
L1029  mov      x25, x0
L1030  ldr      w9, [x8, #0xe0]
L1031  cbnz     w9, L1034
L1032  mov      x0, x8
L1033  bl       ext_00016
L1034  mov      x0, x25
L1035  mov      x1, xzr
L1036  bl       TSMath::Sqrt
L1037  mov      x25, x0
L1038  mov      w0, #2
L1039  mov      x1, xzr
L1040  bl       FP::op_Implicit
L1041  mov      x1, x0
L1042  mov      x0, x23
L1043  mov      x2, xzr
L1044  bl       FP::op_Multiply
L1045  mov      x23, x0
L1046  mov      x0, x28
L1047  mov      x1, x25
L1048  mov      x2, xzr
L1049  bl       FP::op_Addition
L1050  mov      x1, x0
L1051  mov      x0, x23
L1052  b        L1055
L1053  mov      x0, x23
L1054  mov      x1, x28
L1055  mov      x2, xzr
L1056  bl       FP::op_Division
L1057  mov      x23, x0
L1058  ldr      x0, [x29]
L1059  ldr      w8, [x0, #0xe0]
L1060  cbnz     w8, L1063
L1061  bl       ext_00016
L1062  ldr      x0, [x29]
L1063  ldr      x8, [x0, #0xb8]
L1064  mov      x0, x23
L1065  mov      x2, xzr
L1066  ldr      x1, [x8, #0x50]
L1067  bl       FP::op_GreaterThan
L1068  tbz      w0, #0, L1188
L1069  mov      w8, #1
L1070  strb     w8, [x19, #0x1c8]
L1071  ldr      x8, [x24, #0x58]
L1072  cbz      x8, L2194
L1073  ldrb     w8, [x8, #0x13]
L1074  add      x21, sp, #0x2c8
L1075  cbnz     w8, L1088
L1076  ldr      x0, [x29]
L1077  ldr      w8, [x0, #0xe0]
L1078  cbnz     w8, L1081
L1079  bl       ext_00016
L1080  ldr      x0, [x29]
L1081  ldr      x8, [x0, #0xb8]
L1082  ldr      x9, [sp, #0x48]
L1083  mov      x2, xzr
L1084  ldr      x1, [x8, #0x60]
L1085  mov      x0, x9
L1086  bl       FP::op_LessThanOrEqual
L1087  tbz      w0, #0, L1160
L1088  adrp     x8, ext_00001
L1089  ldr      x8, [x8, #0x9b8]
L1090  ldr      x0, [x8]
L1091  bl       ext_00030
L1092  cbz      x0, L2194
L1093  mov      w1, #0x1fe
L1094  mov      x2, xzr
L1095  bl       ParamConfigMgr::GetFloatParam
L1096  ldr      x8, [x29]
L1097  ldr      x25, [x19, #0x1d0]
L1098  mov      x27, x0
L1099  ldr      w9, [x8, #0xe0]
L1100  cbnz     w9, L1103
L1101  mov      x0, x8
L1102  bl       ext_00016
L1103  mov      x0, x25
L1104  mov      x1, x23
L1105  mov      x2, xzr
L1106  bl       FP::op_Multiply
L1107  mov      x1, x23
L1108  mov      x2, xzr
L1109  bl       FP::op_Multiply
L1110  mov      x25, x0
L1111  mov      w0, #2
L1112  mov      x1, xzr
L1113  bl       FP::op_Implicit
L1114  mov      x1, x0
L1115  mov      x0, x25
L1116  mov      x2, xzr
L1117  bl       FP::op_Division
L1118  mov      x1, x27
L1119  mov      x2, xzr
L1120  bl       FP::op_GreaterThan
L1121  tbz      w0, #0, L1145
L1122  ldr      x0, [x29]
L1123  ldr      w8, [x0, #0xe0]
L1124  cbnz     w8, L1126
L1125  bl       ext_00016
L1126  mov      w0, #2
L1127  mov      x1, xzr
L1128  bl       FP::op_Implicit
L1129  mov      x1, x0
L1130  mov      x0, x27
L1131  mov      x2, xzr
L1132  bl       FP::op_Multiply
L1133  mov      x25, x0
L1134  mov      x0, x23
L1135  mov      x1, x23
L1136  mov      x2, xzr
L1137  bl       FP::op_Multiply
L1138  mov      x1, x0
L1139  mov      x0, x25
L1140  mov      x2, xzr
L1141  bl       FP::op_Division
L1142  mov      x25, x0
L1143  str      x0, [x19, #0x1d0]
L1144  b        L1146
L1145  ldr      x25, [x19, #0x1d0]
L1146  ldr      x0, [x29]
L1147  ldr      w8, [x0, #0xe0]
L1148  cbnz     w8, L1150
L1149  bl       ext_00016
L1150  mov      x0, x23
L1151  mov      x1, x25
L1152  mov      x2, xzr
L1153  bl       FP::op_Multiply
L1154  ldr      x8, [x29]
L1155  mov      x2, xzr
L1156  ldr      x8, [x8, #0xb8]
L1157  ldr      x1, [x8, #0x28]
L1158  bl       FP::op_Multiply
L1159  add      x21, sp, #0x2c8
L1160  adrp     x8, ext_00001
L1161  ldr      q0, [sp, #0x750]
L1162  ldr      x8, [x8, #0x688]
L1163  str      q0, [sp, #0x510]
L1164  ldr      x0, [x8]
L1165  ldr      w8, [x0, #0xe0]
L1166  cbnz     w8, L1168
L1167  bl       ext_00016
L1168  ldr      x8, [sp, #0x78]
L1169  ldr      q0, [sp, #0x510]
L1170  add      x1, sp, #0x2e0
L1171  mov      x0, x28
L1172  str      x8, [sp, #0x2e0]
L1173  add      x8, sp, #0x5a0
L1174  mov      x2, xzr
L1175  stur     q0, [x21, #0x20]
L1176  bl       TSVector::op_Multiply
L1177  ldr      x0, [x29]
L1178  ldr      x21, [sp, #0x5b0]
L1179  ldr      x23, [sp, #0x5a0]
L1180  ldr      w8, [x0, #0xe0]
L1181  cbnz     w8, L1183
L1182  bl       ext_00016
L1183  mov      w0, wzr
L1184  mov      x1, xzr
L1185  bl       FP::op_Implicit
L1186  stp      x23, x0, [x19, #0x188]
L1187  str      x21, [x19, #0x198]
L1188  ldr      x0, [x29]
L1189  ldr      x21, [x24, #0x70]
L1190  ldr      w8, [x0, #0xe0]
L1191  cbnz     w8, L1193
L1192  bl       ext_00016
L1193  mov      w0, #1
L1194  mov      x1, xzr
L1195  bl       FP::op_Implicit
L1196  str      x0, [x19, #0x450]
L1197  mov      w0, wzr
L1198  mov      x1, xzr
L1199  bl       FP::op_Implicit
L1200  str      x0, [x19, #0x458]
L1201  adrp     x27, ext_00001
L1202  adrp     x23, ext_00001
L1203  ldr      x28, [sp, #0x70]
L1204  ldr      x27, [x27, #0x688]
L1205  ldr      x23, [x23, #0x778]
L1206  cbz      x21, L2194
L1207  ldrb     w8, [x21, #0x24]
L1208  cbz      w8, L1239
L1209  mov      w8, #1
L1210  strb     w8, [x19, #0x361]
L1211  ldr      x8, [x21, #0x38]
L1212  str      x8, [x19, #0x460]
L1213  ldr      x8, [x21, #0x30]
L1214  cbz      x8, L2194
L1215  ldr      x0, [x29]
L1216  ldrb     w23, [x8, #0x14]
L1217  add      x25, sp, #0x2c8
L1218  ldr      w9, [x0, #0xe0]
L1219  cbnz     w9, L1222
L1220  bl       ext_00016
L1221  ldr      x0, [x29]
L1222  ldr      x8, [x0, #0xb8]
L1223  ldr      x27, [x8, #0x18]
L1224  cbz      w23, L1241
L1225  ldr      x8, [x28, #0x188]
L1226  cbz      x8, L2194
L1227  adrp     x23, ext_00001
L1228  ldr      x0, [x8, #0x28]
L1229  ldr      x23, [x23, #0x778]
L1230  cbz      x0, L2194
L1231  mov      x1, xzr
L1232  bl       ActorAttrData::get_AtkSpeed
L1233  mov      x1, x0
L1234  mov      x0, x27
L1235  mov      x2, xzr
L1236  bl       FP::op_Addition
L1237  mov      x27, x0
L1238  b        L1243
L1239  strb     wzr, [x19, #0x361]
L1240  b        L1293
L1241  adrp     x23, ext_00001
L1242  ldr      x23, [x23, #0x778]
L1243  ldr      x0, [x19, #0x368]
L1244  cbz      x0, L2194
L1245  ldrb     w8, [x19, #0x440]
L1246  ldr      x10, [sp, #0x78]
L1247  ldr      w2, [sp, #0x64]
L1248  strb     w8, [x0, #0xf0]
L1249  ldr      w9, [x19, #0x50]
L1250  ldr      x1, [x19, #0x10]
L1251  ldp      x4, x3, [x19, #0x80]
L1252  ldr      x5, [x24, #0x68]
L1253  ldp      x6, x7, [x21, #0x28]
L1254  ldr      x8, [x19, #0x2c0]
L1255  ldr      q0, [sp, #0x750]
L1256  str      w9, [sp, #0x28]
L1257  add      x9, sp, #0x2c8
L1258  str      x10, [sp, #0x2c8]
L1259  stur     q0, [x25, #8]
L1260  str      xzr, [sp, #0x30]
L1261  stp      x8, x27, [sp, #8]
L1262  stp      x9, x24, [sp, #0x18]
L1263  str      xzr, [sp]
L1264  bl       ShootPointDamageFunc::Init
L1265  ldr      x0, [x29]
L1266  ldr      w8, [x0, #0xe0]
L1267  cbnz     w8, L1270
L1268  bl       ext_00016
L1269  ldr      x0, [x29]
L1270  adrp     x27, ext_00001
L1271  ldr      x27, [x27, #0x688]
L1272  ldr      x8, [x0, #0xb8]
L1273  mov      x0, x19
L1274  ldr      x1, [x8, #0x18]
L1275  bl       FlyBullet::SetScale
L1276  ldr      x8, [x19, #0x368]
L1277  cbz      x8, L2194
L1278  ldr      x8, [x8, #0x38]
L1279  mov      x1, xzr
L1280  mov      x2, xzr
L1281  str      x8, [x19, #0x370]
L1282  ldr      x0, [x20, #0x70]
L1283  bl       ActorEntity::op_Inequality
L1284  tbz      w0, #0, L1293
L1285  ldr      x8, [x19, #0x10]
L1286  cbz      x8, L2194
L1287  ldr      x0, [x19, #0x370]
L1288  cbz      x0, L2194
L1289  ldr      x2, [x20, #0x70]
L1290  ldr      x1, [x8, #0x20]
L1291  mov      x3, xzr
L1292  bl       SkillShootPointNumLimit::CheckHitRecord
L1293  ldrb     w8, [x22, #0x108]
L1294  ldr      x25, [x22, #0x110]
L1295  cbz      w8, L1319
L1296  ldr      x0, [x29]
L1297  ldr      w8, [x0, #0xe0]
L1298  cbnz     w8, L1301
L1299  bl       ext_00016
L1300  ldr      x0, [x29]
L1301  ldr      x8, [x28, #0x188]
L1302  cbz      x8, L2194
L1303  ldr      x8, [x8, #0x28]
L1304  cbz      x8, L2194
L1305  ldr      x9, [x0, #0xb8]
L1306  mov      x0, x8
L1307  mov      x1, xzr
L1308  ldr      x26, [x9, #0x18]
L1309  bl       ActorAttrData::get_AtkSpeed
L1310  mov      x1, x0
L1311  mov      x0, x26
L1312  mov      x2, xzr
L1313  bl       FP::op_Addition
L1314  mov      x1, x0
L1315  mov      x0, x25
L1316  mov      x2, xzr
L1317  bl       FP::op_Division
L1318  mov      x25, x0
L1319  ldr      x0, [x29]
L1320  ldr      w8, [x0, #0xe0]
L1321  cbnz     w8, L1324
L1322  bl       ext_00016
L1323  ldr      x0, [x29]
L1324  ldr      x8, [x0, #0xb8]
L1325  mov      x0, x25
L1326  mov      x2, xzr
L1327  ldr      x1, [x8, #0x58]
L1328  bl       FP::op_LessThanOrEqual
L1329  ldr      x8, [x19, #0x10]
L1330  and      w9, w0, #1
L1331  strb     w9, [x19, #0x2eb]
L1332  cbz      x8, L2194
L1333  ldr      x0, [x8, #0x20]
L1334  mov      x1, x25
L1335  mov      x2, xzr
L1336  bl       FP::op_Addition
L1337  ldrb     w8, [x19, #0x2eb]
L1338  str      x0, [x19, #0x2f0]
L1339  cbz      w8, L1342
L1340  mov      x0, x19
L1341  bl       FlyBullet::OnStartFly
L1342  str      wzr, [x19, #0x398]
L1343  ldr      x0, [x29]
L1344  add      x25, x19, #0x3a8
L1345  ldr      w8, [x0, #0xe0]
L1346  cbnz     w8, L1349
L1347  bl       ext_00016
L1348  ldr      x0, [x29]
L1349  ldr      x8, [x23]
L1350  ldr      x9, [x0, #0xb8]
L1351  ldr      w10, [x8, #0xe0]
L1352  ldr      x26, [x9, #0x30]
L1353  cbnz     w10, L1356
L1354  mov      x0, x8
L1355  bl       ext_00016
L1356  mov      x0, x25
L1357  mov      x1, x26
L1358  mov      x2, x26
L1359  mov      x3, xzr
L1360  bl       TSVector2::Set
L1361  ldr      x8, [x20]
L1362  cbz      x8, L2194
L1363  ldr      x8, [x8, #0x60]
L1364  cbz      x8, L2194
L1365  ldr      w8, [x8, #0x1d4]
L1366  cbz      w8, L1386
L1367  str      w8, [x19, #0x398]
L1368  ldr      x8, [x20]
L1369  cbz      x8, L2194
L1370  ldr      x8, [x8, #0x60]
L1371  cbz      x8, L2194
L1372  ldr      w8, [x8, #0x1e8]
L1373  str      wzr, [x19, #0x3a0]
L1374  str      w8, [x19, #0x39c]
L1375  ldr      x0, [x23]
L1376  ldr      x24, [x20, #8]
L1377  ldr      x26, [x20, #0x18]
L1378  ldr      w8, [x0, #0xe0]
L1379  cbnz     w8, L1381
L1380  bl       ext_00016
L1381  mov      x0, x25
L1382  mov      x1, x24
L1383  mov      x2, x26
L1384  mov      x3, xzr
L1385  bl       TSVector2::Set
L1386  ldr      x8, [x19, #0x320]
L1387  cbz      x8, L2194
L1388  ldr      w8, [x8, #0x10]
L1389  cmp      w8, #2
L1390  b.ne     L2150
L1391  ldr      x8, [x19, #0x1f0]
L1392  ldr      q0, [x19, #0x1e0]
L1393  adrp     x21, ext_00137
L1394  ldr      x21, [x21, #0x488]
L1395  add      x26, x19, #0x410
L1396  str      x8, [x26, #0x10]
L1397  add      x8, sp, #0x5a0
L1398  mov      x0, x28
L1399  mov      x1, xzr
L1400  str      q0, [x26]
L1401  bl       ActorEntity::get_Forward
L1402  ldr      q0, [sp, #0x5a0]
L1403  ldr      x8, [sp, #0x5b0]
L1404  ldr      x0, [x27]
L1405  str      q0, [sp, #0x510]
L1406  str      x8, [sp, #0x520]
L1407  ldr      w8, [x0, #0xe0]
L1408  cbnz     w8, L1411
L1409  bl       ext_00016
L1410  ldr      x0, [x27]
L1411  ldr      x8, [x0, #0xb8]
L1412  ldr      x0, [x21]
L1413  ldr      x9, [x8, #0x90]
L1414  ldr      q0, [x8, #0x80]
L1415  str      x9, [sp, #0x500]
L1416  str      q0, [sp, #0x4f0]
L1417  ldr      w8, [x0, #0xe0]
L1418  cbnz     w8, L1420
L1419  bl       ext_00016
L1420  ldr      x8, [sp, #0x520]
L1421  ldr      q0, [sp, #0x510]
L1422  ldr      q1, [sp, #0x4f0]
L1423  ldr      x9, [sp, #0x500]
L1424  str      x8, [sp, #0x2c0]
L1425  add      x8, sp, #0x5a0
L1426  add      x0, sp, #0x2b0
L1427  add      x1, sp, #0x290
L1428  mov      x2, xzr
L1429  add      x24, x19, #0x3e0
L1430  str      q0, [sp, #0x2b0]
L1431  str      q1, [sp, #0x290]
L1432  str      x9, [sp, #0x2a0]
L1433  bl       TSQuaternion::LookRotation
L1434  ldr      q0, [sp, #0x5a0]
L1435  ldr      q1, [sp, #0x5b0]
L1436  add      x8, sp, #0x5a0
L1437  mov      x0, x28
L1438  mov      x1, xzr
L1439  str      q0, [sp, #0x6b0]
L1440  str      q1, [sp, #0x6c0]
L1441  bl       ActorEntity::get_Forward
L1442  ldr      x0, [x29]
L1443  ldr      x25, [sp, #0x5a0]
L1444  ldr      w8, [x0, #0xe0]
L1445  cbnz     w8, L1447
L1446  bl       ext_00016
L1447  mov      w0, wzr
L1448  mov      x1, xzr
L1449  bl       FP::op_Implicit
L1450  mov      x1, x0
L1451  mov      x0, x25
L1452  mov      x2, xzr
L1453  bl       FP::op_GreaterThanOrEqual
L1454  ldr      x21, [sp, #0x58]
L1455  ldr      q0, [sp, #0x6c0]
L1456  ldr      q1, [sp, #0x6b0]
L1457  tst      w0, #1
L1458  mov      w8, #-1
L1459  cneg     w2, w8, eq
L1460  add      x1, sp, #0x270
L1461  mov      x0, x19
L1462  mov      x3, x24
L1463  mov      x4, x21
L1464  stp      q1, q0, [sp, #0x270]
L1465  bl       FlyBullet::GetBezierPosByType
L1466  ldr      x8, [x26, #0x10]
L1467  ldr      q0, [x26]
L1468  ldr      x9, [sp, #0x50]
L1469  str      x8, [x9, #0x10]
L1470  str      q0, [x9]
L1471  ldr      x8, [x19, #0x320]
L1472  cbz      x8, L2194
L1473  ldr      x8, [x8, #0xb8]
L1474  ldr      x9, [x19, #0x2f0]
L1475  ldr      x0, [x19, #0x3d8]
L1476  str      x8, [x19, #0x428]
L1477  str      x9, [x19, #0x430]
L1478  ldr      x8, [x26, #0x10]
L1479  ldr      q0, [x26]
L1480  str      x8, [x19, #0x180]
L1481  str      q0, [x19, #0x170]
L1482  ldr      x8, [x26, #0x10]
L1483  ldr      q0, [x26]
L1484  str      x8, [sp, #0x500]
L1485  str      q0, [sp, #0x4f0]
L1486  cbz      x0, L2194
L1487  ldr      q0, [sp, #0x4f0]
L1488  ldr      x8, [sp, #0x500]
L1489  adrp     x23, ext_00202
L1490  ldr      x23, [x23, #0xb30]
L1491  str      q0, [sp, #0x510]
L1492  str      x8, [sp, #0x520]
L1493  ldr      w9, [x0, #0x1c]
L1494  ldr      x8, [x0, #0x10]
L1495  ldr      x10, [x23]
L1496  add      w9, w9, #1
L1497  str      w9, [x0, #0x1c]
L1498  cbz      x8, L2194
L1499  ldrsw    x9, [x0, #0x18]
L1500  ldr      w11, [x8, #0x18]
L1501  cmp      w9, w11
L1502  b.hs     L1512
L1503  add      w10, w9, #1
L1504  str      w10, [x0, #0x18]
L1505  ldr      x10, [sp, #0x520]
L1506  ldr      q0, [sp, #0x510]
L1507  mov      w11, #0x18
L1508  madd     x8, x9, x11, x8
L1509  str      x10, [x8, #0x30]
L1510  str      q0, [x8, #0x20]
L1511  b        L1521
L1512  ldr      x8, [x10, #0x20]
L1513  ldr      q0, [sp, #0x510]
L1514  ldr      x9, [sp, #0x520]
L1515  add      x1, sp, #0x5a0
L1516  ldr      x8, [x8, #0xc0]
L1517  ldr      x2, [x8, #0x70]
L1518  str      q0, [sp, #0x5a0]
L1519  str      x9, [sp, #0x5b0]
L1520  bl       ext_00289
L1521  ldr      x0, [x19, #0x3d8]
L1522  ldr      x8, [x24, #0x10]
L1523  ldr      q0, [x24]
L1524  str      x8, [sp, #0x260]
L1525  str      q0, [sp, #0x250]
L1526  cbz      x0, L2194
L1527  ldr      q0, [sp, #0x250]
L1528  ldr      x8, [sp, #0x260]
L1529  ldr      x10, [x23]
L1530  str      q0, [sp, #0x510]
L1531  str      x8, [sp, #0x520]
L1532  ldr      w9, [x0, #0x1c]
L1533  ldr      x8, [x0, #0x10]
L1534  add      w9, w9, #1
L1535  str      w9, [x0, #0x1c]
L1536  cbz      x8, L2194
L1537  ldrsw    x9, [x0, #0x18]
L1538  ldr      w11, [x8, #0x18]
L1539  cmp      w9, w11
L1540  b.hs     L1550
L1541  add      w10, w9, #1
L1542  str      w10, [x0, #0x18]
L1543  ldr      x10, [sp, #0x520]
L1544  ldr      q0, [sp, #0x510]
L1545  mov      w11, #0x18
L1546  madd     x8, x9, x11, x8
L1547  str      x10, [x8, #0x30]
L1548  str      q0, [x8, #0x20]
L1549  b        L1559
L1550  ldr      x8, [x10, #0x20]
L1551  ldr      q0, [sp, #0x510]
L1552  ldr      x9, [sp, #0x520]
L1553  add      x1, sp, #0x5a0
L1554  ldr      x8, [x8, #0xc0]
L1555  ldr      x2, [x8, #0x70]
L1556  str      q0, [sp, #0x5a0]
L1557  str      x9, [sp, #0x5b0]
L1558  bl       ext_00289
L1559  ldr      x0, [x19, #0x3d8]
L1560  ldr      x8, [x21, #0x10]
L1561  ldr      q0, [x21]
L1562  str      x8, [sp, #0x240]
L1563  str      q0, [sp, #0x230]
L1564  cbz      x0, L2194
L1565  ldr      q0, [sp, #0x230]
L1566  ldr      x8, [sp, #0x240]
L1567  ldr      x10, [x23]
L1568  str      q0, [sp, #0x510]
L1569  str      x8, [sp, #0x520]
L1570  ldr      w9, [x0, #0x1c]
L1571  ldr      x8, [x0, #0x10]
L1572  add      w9, w9, #1
L1573  str      w9, [x0, #0x1c]
L1574  cbz      x8, L2194
L1575  ldrsw    x9, [x0, #0x18]
L1576  ldr      w11, [x8, #0x18]
L1577  cmp      w9, w11
L1578  b.hs     L1588
L1579  add      w10, w9, #1
L1580  str      w10, [x0, #0x18]
L1581  ldr      x10, [sp, #0x520]
L1582  ldr      q0, [sp, #0x510]
L1583  mov      w11, #0x18
L1584  madd     x8, x9, x11, x8
L1585  str      x10, [x8, #0x30]
L1586  str      q0, [x8, #0x20]
L1587  b        L1597
L1588  ldr      x8, [x10, #0x20]
L1589  ldr      q0, [sp, #0x510]
L1590  ldr      x9, [sp, #0x520]
L1591  add      x1, sp, #0x5a0
L1592  ldr      x8, [x8, #0xc0]
L1593  ldr      x2, [x8, #0x70]
L1594  str      q0, [sp, #0x5a0]
L1595  str      x9, [sp, #0x5b0]
L1596  bl       ext_00289
L1597  ldr      x0, [x27]
L1598  ldr      w8, [x0, #0xe0]
L1599  cbnz     w8, L1602
L1600  bl       ext_00016
L1601  ldr      x0, [x27]
L1602  ldr      x8, [x0, #0xb8]
L1603  ldr      x9, [x8, #0x48]
L1604  ldur     q0, [x8, #0x38]
L1605  str      x9, [sp, #0x6a0]
L1606  str      q0, [sp, #0x690]
L1607  ldr      x8, [x19, #0x320]
L1608  cbz      x8, L2194
L1609  ldrb     w8, [x8, #0x28]
L1610  cbz      w8, L1952
L1611  ldr      x0, [x19, #0x68]
L1612  cbz      x0, L1952
L1613  adrp     x9, ext_00001
L1614  ldr      x8, [x0]
L1615  ldr      x9, [x9, #0x9c8]
L1616  ldr      x10, [x9]
L1617  ldrb     w9, [x8, #0x130]
L1618  ldrb     w11, [x10, #0x130]
L1619  cmp      w9, w11
L1620  b.lo     L1626
L1621  ldr      x12, [x8, #0xc8]
L1622  add      x11, x12, x11, lsl #3
L1623  ldur     x11, [x11, #-8]
L1624  cmp      x11, x10
L1625  b.eq     L1670
L1626  adrp     x10, ext_00001
L1627  ldr      x10, [x10, #0xf08]
L1628  ldr      x10, [x10]
L1629  ldrb     w11, [x10, #0x130]
L1630  cmp      w9, w11
L1631  b.lo     L1952
L1632  ldr      x9, [x8, #0xc8]
L1633  add      x9, x9, x11, lsl #3
L1634  ldur     x9, [x9, #-8]
L1635  cmp      x9, x10
L1636  b.ne     L1952
L1637  ldr      x9, [x8, #0x288]
L1638  ldr      x1, [x8, #0x290]
L1639  add      x8, sp, #0x510
L1640  blr      x9
L1641  ldr      q0, [sp, #0x510]
L1642  ldr      x8, [sp, #0x520]
L1643  str      q0, [sp, #0x5a0]
L1644  str      x8, [sp, #0x5b0]
L1645  ldr      x8, [x19, #0xd8]
L1646  cbz      x8, L2194
L1647  ldr      x8, [x8, #0x70]
L1648  cbz      x8, L2194
L1649  ldr      x9, [x8, #0x50]
L1650  ldr      q0, [x8, #0x40]
L1651  ldr      x0, [x27]
L1652  str      x9, [sp, #0x520]
L1653  str      q0, [sp, #0x510]
L1654  ldr      w8, [x0, #0xe0]
L1655  cbnz     w8, L1657
L1656  bl       ext_00016
L1657  ldr      x8, [sp, #0x5b0]
L1658  ldr      q0, [sp, #0x5a0]
L1659  ldr      q1, [sp, #0x510]
L1660  ldr      x9, [sp, #0x520]
L1661  add      x21, sp, #0x4f0
L1662  str      x8, [sp, #0x1e0]
L1663  add      x8, sp, #0x4f0
L1664  add      x0, sp, #0x1d0
L1665  add      x1, sp, #0x1b0
L1666  str      q0, [sp, #0x1d0]
L1667  str      q1, [sp, #0x1b0]
L1668  str      x9, [sp, #0x1c0]
L1669  b        L1702
L1670  ldr      x9, [x8, #0x288]
L1671  ldr      x1, [x8, #0x290]
L1672  add      x8, sp, #0x510
L1673  blr      x9
L1674  ldr      q0, [sp, #0x510]
L1675  ldr      x8, [sp, #0x520]
L1676  str      q0, [sp, #0x5a0]
L1677  str      x8, [sp, #0x5b0]
L1678  ldr      x8, [x19, #0xd8]
L1679  cbz      x8, L2194
L1680  ldr      x8, [x8, #0x70]
L1681  cbz      x8, L2194
L1682  ldr      x9, [x8, #0x50]
L1683  ldr      q0, [x8, #0x40]
L1684  ldr      x0, [x27]
L1685  str      x9, [sp, #0x520]
L1686  str      q0, [sp, #0x510]
L1687  ldr      w8, [x0, #0xe0]
L1688  cbnz     w8, L1690
L1689  bl       ext_00016
L1690  ldr      q0, [sp, #0x5a0]
L1691  ldr      x8, [sp, #0x5b0]
L1692  ldr      q1, [sp, #0x510]
L1693  ldr      x9, [sp, #0x520]
L1694  add      x21, sp, #0x4f0
L1695  str      q0, [sp, #0x210]
L1696  str      x8, [sp, #0x220]
L1697  str      q1, [sp, #0x1f0]
L1698  str      x9, [sp, #0x200]
L1699  add      x8, sp, #0x4f0
L1700  add      x0, sp, #0x210
L1701  add      x1, sp, #0x1f0
L1702  mov      x2, xzr
L1703  bl       TSVector::op_Addition
L1704  ldr      x8, [x21, #0x10]
L1705  ldr      q0, [x21]
L1706  str      x8, [sp, #0x6a0]
L1707  str      q0, [sp, #0x690]
L1708  ldr      x8, [x19, #0x320]
L1709  cbz      x8, L2194
L1710  ldr      x9, [x8, #0xa0]
L1711  cbz      x9, L1824
L1712  mov      w21, wzr
L1713  mov      w22, #0x18
L1714  ldr      w10, [x9, #0x18]
L1715  cmp      w21, w10
L1716  b.ge     L1824
L1717  b.hs     L2195
L1718  add      x8, x9, w21, sxtw #3
L1719  ldr      x24, [x8, #0x20]
L1720  add      x8, sp, #0x5a0
L1721  mov      x0, x28
L1722  mov      x1, xzr
L1723  bl       ActorEntity::get_Position
L1724  ldr      x8, [sp, #0x5b0]
L1725  ldr      q0, [sp, #0x5a0]
L1726  ldr      q1, [sp, #0x690]
L1727  ldr      x9, [sp, #0x6a0]
L1728  str      x8, [sp, #0x520]
L1729  add      x8, sp, #0x5a0
L1730  mov      x0, x28
L1731  mov      x1, xzr
L1732  str      q0, [sp, #0x510]
L1733  str      q1, [sp, #0x4f0]
L1734  str      x9, [sp, #0x500]
L1735  bl       ActorEntity::get_Position
L1736  ldr      q0, [sp, #0x5a0]
L1737  ldr      x8, [sp, #0x5b0]
L1738  ldr      x0, [x27]
L1739  str      q0, [sp, #0x250]
L1740  str      x8, [sp, #0x260]
L1741  ldr      w8, [x0, #0xe0]
L1742  cbnz     w8, L1744
L1743  bl       ext_00016
L1744  ldr      x8, [sp, #0x500]
L1745  ldr      q0, [sp, #0x4f0]
L1746  ldr      q1, [sp, #0x250]
L1747  ldr      x9, [sp, #0x260]
L1748  str      x8, [sp, #0x1a0]
L1749  add      x8, sp, #0x5a0
L1750  add      x0, sp, #0x190
L1751  add      x1, sp, #0x170
L1752  mov      x2, xzr
L1753  str      q0, [sp, #0x190]
L1754  str      q1, [sp, #0x170]
L1755  str      x9, [sp, #0x180]
L1756  bl       TSVector::op_Subtraction
L1757  ldr      q0, [sp, #0x5a0]
L1758  ldr      x8, [sp, #0x5b0]
L1759  str      q0, [sp, #0x230]
L1760  str      x8, [sp, #0x240]
L1761  cbz      x24, L2194
L1762  ldr      x8, [sp, #0x240]
L1763  ldr      q0, [sp, #0x230]
L1764  ldr      x1, [x24, #0x10]
L1765  add      x0, sp, #0x150
L1766  str      x8, [sp, #0x160]
L1767  add      x8, sp, #0x5a0
L1768  mov      x2, xzr
L1769  str      q0, [sp, #0x150]
L1770  bl       TSVector::op_Multiply
L1771  ldr      x8, [sp, #0x5b0]
L1772  ldr      q0, [sp, #0x5a0]
L1773  ldr      q1, [sp, #0x510]
L1774  ldr      x9, [sp, #0x520]
L1775  str      x8, [sp, #0x120]
L1776  add      x8, sp, #0x5a0
L1777  add      x0, sp, #0x130
L1778  add      x1, sp, #0x110
L1779  mov      x2, xzr
L1780  str      q0, [sp, #0x110]
L1781  str      q1, [sp, #0x130]
L1782  str      x9, [sp, #0x140]
L1783  bl       TSVector::op_Addition
L1784  ldr      q0, [sp, #0x5a0]
L1785  str      q0, [sp, #0x680]
L1786  ldr      x0, [x19, #0x3d8]
L1787  ldr      x8, [x24, #0x18]
L1788  str      q0, [sp, #0x100]
L1789  cbz      x0, L2194
L1790  ldr      q0, [sp, #0x100]
L1791  ldr      x10, [x23]
L1792  str      q0, [sp, #0x760]
L1793  ldr      w11, [x0, #0x1c]
L1794  ldr      x9, [x0, #0x10]
L1795  add      w11, w11, #1
L1796  str      w11, [x0, #0x1c]
L1797  cbz      x9, L2194
L1798  ldrsw    x11, [x0, #0x18]
L1799  ldr      w12, [x9, #0x18]
L1800  cmp      w11, w12
L1801  b.hs     L1810
L1802  add      w10, w11, #1
L1803  str      w10, [x0, #0x18]
L1804  ldr      q0, [sp, #0x760]
L1805  nop
L1806  madd     x9, x11, x22, x9
L1807  str      x8, [x9, #0x30]
L1808  str      q0, [x9, #0x20]
L1809  b        L1818
L1810  ldr      x9, [x10, #0x20]
L1811  ldr      q0, [sp, #0x760]
L1812  add      x1, sp, #0x5a0
L1813  ldr      x9, [x9, #0xc0]
L1814  ldr      x2, [x9, #0x70]
L1815  str      q0, [sp, #0x5a0]
L1816  str      x8, [sp, #0x5b0]
L1817  bl       ext_00289
L1818  ldr      x8, [x19, #0x320]
L1819  cbz      x8, L2194
L1820  ldr      x9, [x8, #0xa0]
L1821  add      w21, w21, #1
L1822  cbnz     x9, L1714
L1823  b        L2194
L1824  ldr      x0, [x29]
L1825  ldr      x22, [x8, #0x30]
L1826  ldr      w9, [x0, #0xe0]
L1827  cbnz     w9, L1830
L1828  bl       ext_00016
L1829  ldr      x0, [x29]
L1830  ldr      x8, [x0, #0xb8]
L1831  mov      x0, x22
L1832  mov      x2, xzr
L1833  ldr      x1, [x8, #0x30]
L1834  bl       FP::op_LessThanOrEqual
L1835  tbz      w0, #0, L1859
L1836  ldr      x0, [x19, #0x3d8]
L1837  ldr      q0, [sp, #0x690]
L1838  ldr      x8, [sp, #0x6a0]
L1839  str      q0, [sp, #0x4f0]
L1840  str      x8, [sp, #0x500]
L1841  cbz      x0, L2194
L1842  ldr      q0, [sp, #0x4f0]
L1843  ldr      x8, [sp, #0x500]
L1844  ldr      x10, [x23]
L1845  str      q0, [sp, #0x510]
L1846  str      x8, [sp, #0x520]
L1847  ldr      w9, [x0, #0x1c]
L1848  ldr      x8, [x0, #0x10]
L1849  add      w9, w9, #1
L1850  str      w9, [x0, #0x1c]
L1851  cbz      x8, L2194
L1852  ldrsw    x9, [x0, #0x18]
L1853  ldr      w11, [x8, #0x18]
L1854  cmp      w9, w11
L1855  b.hs     L1936
L1856  add      w10, w9, #1
L1857  str      w10, [x0, #0x18]
L1858  b        L1929
L1859  ldr      x9, [x19, #0x10]
L1860  cbz      x9, L2194
L1861  ldr      x8, [x19, #0x320]
L1862  cbz      x8, L2194
L1863  ldr      x0, [x9, #0x30]
L1864  cbz      x0, L2194
L1865  ldr      x1, [x8, #0x30]
L1866  mov      x2, xzr
L1867  bl       TSRandom::RandomInsideCircle
L1868  ldr      q0, [sp, #0x690]
L1869  ldr      x8, [sp, #0x6a0]
L1870  mov      x24, x0
L1871  ldr      x0, [x29]
L1872  ldr      x22, [x19, #0x3d8]
L1873  str      q0, [sp, #0x4f0]
L1874  str      x8, [sp, #0x500]
L1875  ldr      w8, [x0, #0xe0]
L1876  mov      x25, x1
L1877  cbnz     w8, L1879
L1878  bl       ext_00016
L1879  mov      w0, wzr
L1880  mov      x1, xzr
L1881  bl       FP::op_Implicit
L1882  mov      x2, x0
L1883  add      x0, sp, #0x250
L1884  mov      x1, x24
L1885  mov      x3, x25
L1886  mov      x4, xzr
L1887  str      xzr, [sp, #0x260]
L1888  str      xzr, [sp, #0x258]
L1889  str      xzr, [sp, #0x250]
L1890  bl       TSVector::.ctor
L1891  ldr      x0, [x27]
L1892  ldr      w8, [x0, #0xe0]
L1893  cbnz     w8, L1895
L1894  bl       ext_00016
L1895  ldr      x8, [sp, #0x500]
L1896  ldr      q0, [sp, #0x4f0]
L1897  ldr      q1, [sp, #0x250]
L1898  ldr      x9, [sp, #0x260]
L1899  str      x8, [sp, #0xf0]
L1900  add      x8, sp, #0x5a0
L1901  add      x0, sp, #0xe0
L1902  add      x1, sp, #0xc0
L1903  mov      x2, xzr
L1904  str      q0, [sp, #0xe0]
L1905  str      q1, [sp, #0xc0]
L1906  str      x9, [sp, #0xd0]
L1907  bl       TSVector::op_Addition
L1908  ldr      q0, [sp, #0x5a0]
L1909  ldr      x8, [sp, #0x5b0]
L1910  str      q0, [sp, #0x230]
L1911  str      x8, [sp, #0x240]
L1912  cbz      x22, L2194
L1913  ldr      q0, [sp, #0x230]
L1914  ldr      x8, [sp, #0x240]
L1915  ldr      x10, [x23]
L1916  str      q0, [sp, #0x510]
L1917  str      x8, [sp, #0x520]
L1918  ldr      w9, [x22, #0x1c]
L1919  ldr      x8, [x22, #0x10]
L1920  add      w9, w9, #1
L1921  str      w9, [x22, #0x1c]
L1922  cbz      x8, L2194
L1923  ldrsw    x9, [x22, #0x18]
L1924  ldr      w11, [x8, #0x18]
L1925  cmp      w9, w11
L1926  b.hs     L1942
L1927  add      w10, w9, #1
L1928  str      w10, [x22, #0x18]
L1929  ldr      x10, [sp, #0x520]
L1930  ldr      q0, [sp, #0x510]
L1931  mov      w11, #0x18
L1932  madd     x8, x9, x11, x8
L1933  str      x10, [x8, #0x30]
L1934  str      q0, [x8, #0x20]
L1935  b        L1952
L1936  ldr      x8, [x10, #0x20]
L1937  ldr      q0, [sp, #0x510]
L1938  ldr      x9, [sp, #0x520]
L1939  add      x1, sp, #0x5a0
L1940  ldr      x8, [x8, #0xc0]
L1941  b        L1948
L1942  ldr      x8, [x10, #0x20]
L1943  ldr      q0, [sp, #0x510]
L1944  ldr      x9, [sp, #0x520]
L1945  add      x1, sp, #0x5a0
L1946  ldr      x8, [x8, #0xc0]
L1947  mov      x0, x22
L1948  ldr      x2, [x8, #0x70]
L1949  str      q0, [sp, #0x5a0]
L1950  str      x9, [sp, #0x5b0]
L1951  bl       ext_00289
L1952  ldr      x8, [x19, #0x320]
L1953  cbz      x8, L2194
L1954  ldrb     w8, [x8, #0x38]
L1955  cbz      w8, L2150
L1956  ldr      x22, [x19, #0x3b8]
L1957  cbz      x22, L1962
L1958  ldr      w8, [x22, #0x1c]
L1959  add      w8, w8, #1
L1960  stp      wzr, w8, [x22, #0x18]
L1961  b        L1973
L1962  adrp     x8, ext_00202
L1963  ldr      x8, [x8, #0xb08]
L1964  adrp     x21, ext_00241
L1965  ldr      x0, [x8]
L1966  ldr      x21, [x21, #0x960]
L1967  bl       ext_00004
L1968  ldr      x2, [x21]
L1969  mov      w1, #0x33
L1970  mov      x22, x0
L1971  bl       ext_00308
L1972  str      x22, [x19, #0x3b8]
L1973  ldr      x8, [x19, #0x3c8]
L1974  cbz      x8, L1978
L1975  ldr      w8, [x8, #0x18]
L1976  cmp      w8, #0x32
L1977  b.gt     L1985
L1978  adrp     x8, ext_00001
L1979  ldr      x8, [x8, #0x750]
L1980  mov      w1, #0x33
L1981  ldr      x0, [x8]
L1982  bl       ext_00007
L1983  ldr      x22, [x19, #0x3b8]
L1984  str      x0, [x19, #0x3c8]
L1985  ldr      x8, [x26, #0x10]
L1986  ldr      q0, [x26]
L1987  str      x8, [sp, #0x500]
L1988  str      q0, [sp, #0x4f0]
L1989  cbz      x22, L2194
L1990  ldr      q0, [sp, #0x4f0]
L1991  ldr      x8, [sp, #0x500]
L1992  ldr      x10, [x23]
L1993  str      q0, [sp, #0x510]
L1994  str      x8, [sp, #0x520]
L1995  ldr      w9, [x22, #0x1c]
L1996  ldr      x8, [x22, #0x10]
L1997  add      w9, w9, #1
L1998  str      w9, [x22, #0x1c]
L1999  cbz      x8, L2194
L2000  ldrsw    x9, [x22, #0x18]
L2001  ldr      w11, [x8, #0x18]
L2002  cmp      w9, w11
L2003  b.hs     L2013
L2004  add      w10, w9, #1
L2005  str      w10, [x22, #0x18]
L2006  ldr      x10, [sp, #0x520]
L2007  ldr      q0, [sp, #0x510]
L2008  mov      w11, #0x18
L2009  madd     x8, x9, x11, x8
L2010  str      x10, [x8, #0x30]
L2011  str      q0, [x8, #0x20]
L2012  b        L2023
L2013  ldr      x8, [x10, #0x20]
L2014  ldr      q0, [sp, #0x510]
L2015  ldr      x9, [sp, #0x520]
L2016  add      x1, sp, #0x5a0
L2017  ldr      x8, [x8, #0xc0]
L2018  mov      x0, x22
L2019  ldr      x2, [x8, #0x70]
L2020  str      q0, [sp, #0x5a0]
L2021  str      x9, [sp, #0x5b0]
L2022  bl       ext_00289
L2023  ldr      x0, [x29]
L2024  ldr      x22, [x19, #0x3c8]
L2025  ldr      w8, [x0, #0xe0]
L2026  cbnz     w8, L2029
L2027  bl       ext_00016
L2028  ldr      x0, [x29]
L2029  cbz      x22, L2194
L2030  ldr      w8, [x22, #0x18]
L2031  cbz      w8, L2195
L2032  ldr      x8, [x0, #0xb8]
L2033  adrp     x25, ext_00202
L2034  mov      w0, wzr
L2035  mov      x1, xzr
L2036  ldr      x8, [x8, #0x30]
L2037  ldr      x25, [x25, #0xb28]
L2038  add      x21, sp, #0x668
L2039  str      x8, [x22, #0x20]
L2040  bl       FP::op_Implicit
L2041  mov      x22, xzr
L2042  mov      w26, #0x18
L2043  str      x0, [x19, #0x3c0]
L2044  ldr      x0, [x29]
L2045  ldr      w8, [x0, #0xe0]
L2046  cbnz     w8, L2048
L2047  bl       ext_00016
L2048  add      w0, w22, #1
L2049  mov      x1, xzr
L2050  bl       FP::op_Implicit
L2051  mov      x24, x0
L2052  mov      w0, #0x32
L2053  mov      x1, xzr
L2054  bl       FP::op_Implicit
L2055  mov      x1, x0
L2056  mov      x0, x24
L2057  mov      x2, xzr
L2058  bl       FP::op_Division
L2059  mov      x1, x0
L2060  add      x8, sp, #0x668
L2061  mov      x0, x19
L2062  bl       FlyBullet::CalcBezierPos
L2063  ldr      x8, [sp, #0x678]
L2064  ldr      q0, [x21]
L2065  str      x8, [sp, #0x500]
L2066  str      q0, [sp, #0x4f0]
L2067  ldr      x0, [x19, #0x3b8]
L2068  cbz      x0, L2194
L2069  ldr      x2, [x25]
L2070  add      x8, sp, #0x5a0
L2071  mov      w1, w22
L2072  bl       ext_00290
L2073  ldr      q0, [sp, #0x5a0]
L2074  ldr      x8, [sp, #0x5b0]
L2075  ldr      x0, [x27]
L2076  str      q0, [sp, #0x250]
L2077  str      x8, [sp, #0x260]
L2078  ldr      w8, [x0, #0xe0]
L2079  cbnz     w8, L2081
L2080  bl       ext_00016
L2081  ldr      q0, [sp, #0x4f0]
L2082  ldr      x8, [sp, #0x500]
L2083  ldr      q1, [sp, #0x250]
L2084  ldr      x9, [sp, #0x260]
L2085  add      x0, sp, #0xa0
L2086  add      x1, sp, #0x80
L2087  mov      x2, xzr
L2088  str      q0, [sp, #0xa0]
L2089  str      x8, [sp, #0xb0]
L2090  str      q1, [sp, #0x80]
L2091  str      x9, [sp, #0x90]
L2092  bl       TSVector::Distance
L2093  ldr      x8, [x19, #0x3c0]
L2094  mov      x1, x0
L2095  mov      x2, xzr
L2096  mov      x0, x8
L2097  bl       FP::op_Addition
L2098  ldr      x8, [x19, #0x3c8]
L2099  str      x0, [x19, #0x3c0]
L2100  cbz      x8, L2194
L2101  ldr      w9, [x8, #0x18]
L2102  add      x10, x22, #1
L2103  cmp      x10, x9
L2104  b.hs     L2195
L2105  add      x8, x8, x22, lsl #3
L2106  str      x0, [x8, #0x28]
L2107  ldr      x0, [x19, #0x3b8]
L2108  ldr      q0, [x21]
L2109  ldr      x8, [sp, #0x678]
L2110  str      q0, [sp, #0x230]
L2111  str      x8, [sp, #0x240]
L2112  cbz      x0, L2194
L2113  ldr      q0, [sp, #0x230]
L2114  ldr      x8, [sp, #0x240]
L2115  ldr      x10, [x23]
L2116  str      q0, [sp, #0x510]
L2117  str      x8, [sp, #0x520]
L2118  ldr      w9, [x0, #0x1c]
L2119  ldr      x8, [x0, #0x10]
L2120  add      w9, w9, #1
L2121  str      w9, [x0, #0x1c]
L2122  cbz      x8, L2194
L2123  ldrsw    x9, [x0, #0x18]
L2124  ldr      w11, [x8, #0x18]
L2125  cmp      w9, w11
L2126  b.hs     L2136
L2127  add      w10, w9, #1
L2128  str      w10, [x0, #0x18]
L2129  ldr      x10, [sp, #0x520]
L2130  ldr      q0, [sp, #0x510]
L2131  nop
L2132  madd     x8, x9, x26, x8
L2133  str      x10, [x8, #0x30]
L2134  str      q0, [x8, #0x20]
L2135  b        L2145
L2136  ldr      x8, [x10, #0x20]
L2137  ldr      q0, [sp, #0x510]
L2138  ldr      x9, [sp, #0x520]
L2139  add      x1, sp, #0x5a0
L2140  ldr      x8, [x8, #0xc0]
L2141  ldr      x2, [x8, #0x70]
L2142  str      q0, [sp, #0x5a0]
L2143  str      x9, [sp, #0x5b0]
L2144  bl       ext_00289
L2145  add      x22, x22, #1
L2146  cmp      x22, #0x32
L2147  b.ne     L2044
L2148  mov      w8, #1
L2149  str      w8, [x19, #0x3d0]
L2150  ldr      x8, [x20, #0x80]
L2151  str      x8, [x19, #0x140]
L2152  ldr      x0, [x27]
L2153  ldr      w8, [x0, #0xe0]
L2154  cbnz     w8, L2156
L2155  bl       ext_00016
L2156  ldr      x0, [sp, #0x68]
L2157  mov      x1, xzr
L2158  bl       TSVector::get_magnitude
L2159  str      x0, [x19, #0x4d8]
L2160  ldr      x8, [x28, #0x188]
L2161  cbz      x8, L2194
L2162  ldr      x20, [x8, #0x40]
L2163  cbz      x20, L2174
L2164  mov      w1, #0x74
L2165  mov      x0, x20
L2166  mov      x2, xzr
L2167  bl       BattleGlobalAttrData::GetAttrValue
L2168  str      x0, [x19, #0x310]
L2169  mov      w1, #0x75
L2170  mov      x0, x20
L2171  mov      x2, xzr
L2172  bl       BattleGlobalAttrData::GetAttrValue
L2173  str      x0, [x19, #0x308]
L2174  ldr      x0, [x29]
L2175  ldr      w8, [x0, #0xe0]
L2176  cbnz     w8, L2179
L2177  bl       ext_00016
L2178  ldr      x0, [x29]
L2179  ldr      x8, [x0, #0xb8]
L2180  mov      x0, x19
L2181  mov      x1, xzr
L2182  ldr      x8, [x8, #0x30]
L2183  str      x8, [x19, #0x468]
L2184  bl       Entity::CreateVisual
L2185  mov      w0, #1
L2186  add      sp, sp, #0x770
L2187  ldp      x29, x30, [sp, #0x50]
L2188  ldp      x20, x19, [sp, #0x40]
L2189  ldp      x22, x21, [sp, #0x30]
L2190  ldp      x24, x23, [sp, #0x20]
L2191  ldp      x26, x25, [sp, #0x10]
L2192  ldp      x28, x27, [sp], #0x60
L2193  ret
L2194  bl       ext_00011
L2195  bl       ext_00012

; 99588  FlyBullet::GetConstantSpeedBezierPos(progress)
L0000  sub      sp, sp, #0xf0
L0001  stp      x28, x27, [sp, #0x90]
L0002  stp      x26, x25, [sp, #0xa0]
L0003  stp      x24, x23, [sp, #0xb0]
L0004  stp      x22, x21, [sp, #0xc0]
L0005  stp      x20, x19, [sp, #0xd0]
L0006  stp      x29, x30, [sp, #0xe0]
L0007  adrp     x22, ext_00000
L0008  adrp     x29, ext_00001
L0009  mov      x19, x8
L0010  ldrb     w8, [x22, #0xef8]
L0011  ldr      x29, [x29, #0x698]
L0012  mov      x21, x1
L0013  mov      x20, x0
L0014  tbnz     w8, #0, L0029
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x698]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00202
L0019  ldr      x0, [x0, #0xb20]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00202
L0022  ldr      x0, [x0, #0xb28]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0x688]
L0026  bl       ext_00002
L0027  mov      w8, #1
L0028  strb     w8, [x22, #0xef8]
L0029  ldr      x0, [x29]
L0030  ldr      x22, [x20, #0x3c0]
L0031  ldr      w8, [x0, #0xe0]
L0032  cbnz     w8, L0034
L0033  bl       ext_00016
L0034  mov      x0, x22
L0035  mov      x1, x21
L0036  mov      x2, xzr
L0037  bl       FP::op_Multiply
L0038  ldr      x9, [x20, #0x3b8]
L0039  cbz      x9, L0174
L0040  ldr      w8, [x20, #0x3d0]
L0041  ldrsw    x23, [x9, #0x18]
L0042  adrp     x27, ext_00202
L0043  ldr      x27, [x27, #0xb28]
L0044  cmp      w8, #1
L0045  csinc    w8, w8, wzr, gt
L0046  cmp      w8, w23
L0047  b.ge     L0073
L0048  adrp     x28, ext_00001
L0049  ldr      x28, [x28, #0x688]
L0050  mov      x22, x0
L0051  mov      w21, w8
L0052  ldr      x8, [x20, #0x3c8]
L0053  cbz      x8, L0174
L0054  ldr      w9, [x8, #0x18]
L0055  cmp      x21, x9
L0056  b.hs     L0175
L0057  ldr      x0, [x29]
L0058  add      x8, x8, x21, lsl #3
L0059  ldr      x24, [x8, #0x20]
L0060  ldr      w9, [x0, #0xe0]
L0061  cbnz     w9, L0063
L0062  bl       ext_00016
L0063  mov      x0, x24
L0064  mov      x1, x22
L0065  mov      x2, xzr
L0066  bl       FP::op_GreaterThanOrEqual
L0067  tbnz     w0, #0, L0081
L0068  add      x21, x21, #1
L0069  cmp      x21, x23
L0070  b.lt     L0052
L0071  ldr      x9, [x20, #0x3b8]
L0072  cbz      x9, L0174
L0073  ldr      x2, [x27]
L0074  sub      w1, w23, #1
L0075  add      x8, sp, #0x70
L0076  mov      x0, x9
L0077  bl       ext_00290
L0078  ldr      x8, [sp, #0x80]
L0079  ldr      q0, [sp, #0x70]
L0080  b        L0164
L0081  ldr      x8, [x20, #0x3c8]
L0082  cbz      x8, L0174
L0083  ldr      w9, [x8, #0x18]
L0084  sub      x23, x21, #1
L0085  cmp      w23, w9
L0086  b.hs     L0175
L0087  ldr      x0, [x29]
L0088  add      x8, x8, w23, sxtw #3
L0089  ldr      x25, [x8, #0x20]
L0090  ldr      w9, [x0, #0xe0]
L0091  cbnz     w9, L0093
L0092  bl       ext_00016
L0093  mov      x0, x24
L0094  mov      x1, x25
L0095  mov      x2, xzr
L0096  bl       FP::op_Subtraction
L0097  ldr      x8, [x29]
L0098  mov      x2, xzr
L0099  mov      x24, x0
L0100  ldr      x8, [x8, #0xb8]
L0101  ldr      x1, [x8, #0x78]
L0102  bl       FP::op_GreaterThan
L0103  ldr      x8, [x29]
L0104  mov      w26, w0
L0105  ldr      w9, [x8, #0xe0]
L0106  cbz      w9, L0117
L0107  tbz      w26, #0, L0120
L0108  mov      x0, x22
L0109  mov      x1, x25
L0110  mov      x2, xzr
L0111  bl       FP::op_Subtraction
L0112  mov      x1, x24
L0113  mov      x2, xzr
L0114  bl       FP::op_Division
L0115  mov      x22, x0
L0116  b        L0123
L0117  mov      x0, x8
L0118  bl       ext_00016
L0119  tbnz     w26, #0, L0108
L0120  ldr      x8, [x29]
L0121  ldr      x8, [x8, #0xb8]
L0122  ldr      x22, [x8, #0x30]
L0123  ldr      x0, [x20, #0x3b8]
L0124  str      w21, [x20, #0x3d0]
L0125  cbz      x0, L0174
L0126  ldr      x2, [x27]
L0127  add      x8, sp, #0x50
L0128  mov      w1, w23
L0129  bl       ext_00290
L0130  ldr      q0, [sp, #0x50]
L0131  ldr      x8, [sp, #0x60]
L0132  str      q0, [sp, #0x70]
L0133  str      x8, [sp, #0x80]
L0134  ldr      x0, [x20, #0x3b8]
L0135  cbz      x0, L0174
L0136  ldr      x2, [x27]
L0137  add      x8, sp, #0x38
L0138  mov      w1, w21
L0139  bl       ext_00290
L0140  ldur     q0, [sp, #0x38]
L0141  ldr      x8, [sp, #0x48]
L0142  ldr      x0, [x28]
L0143  str      q0, [sp, #0x50]
L0144  str      x8, [sp, #0x60]
L0145  ldr      w8, [x0, #0xe0]
L0146  cbnz     w8, L0148
L0147  bl       ext_00016
L0148  ldr      x8, [sp, #0x80]
L0149  ldr      q0, [sp, #0x70]
L0150  ldr      q1, [sp, #0x50]
L0151  ldr      x9, [sp, #0x60]
L0152  str      x8, [sp, #0x30]
L0153  add      x8, sp, #0x38
L0154  add      x0, sp, #0x20
L0155  mov      x1, sp
L0156  mov      x2, x22
L0157  mov      x3, xzr
L0158  str      q0, [sp, #0x20]
L0159  str      q1, [sp]
L0160  str      x9, [sp, #0x10]
L0161  bl       TSVector::Lerp
L0162  ldr      x8, [sp, #0x48]
L0163  ldur     q0, [sp, #0x38]
L0164  str      x8, [x19, #0x10]
L0165  str      q0, [x19]
L0166  ldp      x29, x30, [sp, #0xe0]
L0167  ldp      x20, x19, [sp, #0xd0]
L0168  ldp      x22, x21, [sp, #0xc0]
L0169  ldp      x24, x23, [sp, #0xb0]
L0170  ldp      x26, x25, [sp, #0xa0]
L0171  ldp      x28, x27, [sp, #0x90]
L0172  add      sp, sp, #0xf0
L0173  ret
L0174  bl       ext_00011
L0175  bl       ext_00012

; 99589  FlyBullet::OnStartFly()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x320]
L0002  cbz      x8, L0010
L0003  ldr      w8, [x8, #0x10]
L0004  cmp      w8, #1
L0005  b.ne     L0008
L0006  ldr      x30, [sp], #0x10
L0007  b        FlyBullet::StartRandomChangeDir
L0008  ldr      x30, [sp], #0x10
L0009  ret
L0010  bl       ext_00011

; 99590  FlyBullet::StopRandomChangeDir()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0010
L0003  ldr      x8, [x8, #0x58]
L0004  cbz      x8, L0010
L0005  add      x1, x0, #0x340
L0006  mov      x0, x8
L0007  mov      x2, xzr
L0008  ldr      x30, [sp], #0x10
L0009  b        FTimerMgr::DestroyTimer
L0010  bl       ext_00011

; 99591  FlyBullet::StartRandomChangeDir()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xef9]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0021
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0xb28]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0x9d8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00241
L0017  ldr      x0, [x0, #0x9e0]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0xef9]
L0021  mov      x0, x19
L0022  bl       FlyBullet::StopRandomChangeDir
L0023  ldr      x9, [x19, #0x10]
L0024  cbz      x9, L0084
L0025  ldr      x8, [x19, #0x320]
L0026  cbz      x8, L0084
L0027  ldr      x0, [x9, #0x30]
L0028  cbz      x0, L0084
L0029  ldp      x1, x2, [x8, #0xe8]
L0030  adrp     x21, ext_00001
L0031  ldr      x21, [x21, #0x698]
L0032  mov      x3, xzr
L0033  bl       TSRandom::Next
L0034  ldr      x8, [x21]
L0035  mov      x20, x0
L0036  ldr      w9, [x8, #0xe0]
L0037  cbnz     w9, L0040
L0038  mov      x0, x8
L0039  bl       ext_00016
L0040  mov      w0, wzr
L0041  mov      x1, xzr
L0042  bl       FP::op_Implicit
L0043  mov      x1, x0
L0044  mov      x0, x20
L0045  mov      x2, xzr
L0046  bl       FP::op_LessThanOrEqual
L0047  tbz      w0, #0, L0056
L0048  ldr      x0, [x21]
L0049  ldr      w8, [x0, #0xe0]
L0050  cbnz     w8, L0052
L0051  bl       ext_00016
L0052  mov      w0, wzr
L0053  mov      x1, xzr
L0054  bl       FP::op_Implicit
L0055  mov      x20, x0
L0056  ldr      x8, [x19, #0x10]
L0057  cbz      x8, L0084
L0058  adrp     x9, ext_00023
L0059  ldr      x9, [x9, #0xb28]
L0060  adrp     x22, ext_00241
L0061  ldr      x21, [x8, #0x58]
L0062  ldr      x0, [x9]
L0063  ldr      x22, [x22, #0x9d8]
L0064  bl       ext_00004
L0065  ldr      x2, [x22]
L0066  mov      x1, x19
L0067  mov      x3, xzr
L0068  mov      x22, x0
L0069  bl       ext_00024
L0070  cbz      x21, L0084
L0071  adrp     x8, ext_00241
L0072  ldr      x8, [x8, #0x9e0]
L0073  mov      x0, x21
L0074  mov      x2, x20
L0075  mov      x3, x22
L0076  ldr      x1, [x8]
L0077  mov      x4, xzr
L0078  bl       FTimerMgr::CreateOnceTimer
L0079  str      x0, [x19, #0x340]
L0080  ldp      x19, x30, [sp, #0x20]
L0081  ldp      x21, x20, [sp, #0x10]
L0082  ldr      x22, [sp], #0x30
L0083  ret
L0084  bl       ext_00011

; 99592  FlyBullet::RotateToRandomDir(currDir, deltaTime)
L0000  sub      sp, sp, #0x140
L0001  str      x28, [sp, #0xf0]
L0002  stp      x25, x24, [sp, #0x100]
L0003  stp      x23, x22, [sp, #0x110]
L0004  stp      x21, x20, [sp, #0x120]
L0005  stp      x19, x30, [sp, #0x130]
L0006  adrp     x23, ext_00000
L0007  adrp     x24, ext_00001
L0008  mov      x19, x8
L0009  ldrb     w8, [x23, #0xefa]
L0010  ldr      x24, [x24, #0x698]
L0011  mov      x21, x2
L0012  mov      x22, x1
L0013  mov      x20, x0
L0014  tbnz     w8, #0, L0023
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x698]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x688]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x23, #0xefa]
L0023  stp      xzr, xzr, [sp, #0xd8]
L0024  str      xzr, [sp, #0xd0]
L0025  ldr      x8, [x22, #0x10]
L0026  ldr      q0, [x22]
L0027  add      x23, x20, #0x1a8
L0028  ldr      x0, [x24]
L0029  str      x8, [sp, #0xc0]
L0030  str      q0, [sp, #0xb0]
L0031  ldr      x8, [x23, #0x10]
L0032  ldr      q0, [x23]
L0033  adrp     x25, ext_00001
L0034  str      x8, [sp, #0xa0]
L0035  str      q0, [sp, #0x90]
L0036  ldr      w8, [x0, #0xe0]
L0037  ldr      x22, [x20, #0x1c0]
L0038  ldr      x25, [x25, #0x688]
L0039  cbnz     w8, L0041
L0040  bl       ext_00016
L0041  mov      x0, x21
L0042  mov      x1, x22
L0043  mov      x2, xzr
L0044  bl       FP::op_Multiply
L0045  ldr      x8, [x25]
L0046  mov      x21, x0
L0047  ldr      w9, [x8, #0xe0]
L0048  cbnz     w9, L0051
L0049  mov      x0, x8
L0050  bl       ext_00016
L0051  ldr      x8, [sp, #0xc0]
L0052  ldr      q0, [sp, #0xb0]
L0053  ldr      q1, [sp, #0x90]
L0054  ldr      x9, [sp, #0xa0]
L0055  str      x8, [sp, #0x70]
L0056  add      x8, sp, #0x78
L0057  add      x0, sp, #0x60
L0058  add      x1, sp, #0x40
L0059  mov      x2, x21
L0060  mov      x3, xzr
L0061  str      q0, [sp, #0x60]
L0062  str      q1, [sp, #0x40]
L0063  str      x9, [sp, #0x50]
L0064  bl       TSVector::RotateTowards
L0065  ldr      x8, [sp, #0x88]
L0066  ldur     q0, [sp, #0x78]
L0067  add      x0, sp, #0x20
L0068  mov      x1, sp
L0069  str      x8, [sp, #0xe0]
L0070  str      q0, [sp, #0xd0]
L0071  str      q0, [sp, #0x20]
L0072  str      x8, [sp, #0x30]
L0073  ldr      q0, [x23]
L0074  ldr      x8, [x23, #0x10]
L0075  mov      x2, xzr
L0076  str      q0, [sp]
L0077  str      x8, [sp, #0x10]
L0078  bl       TSVector::Dot
L0079  mov      x21, x0
L0080  mov      w0, #0x5f
L0081  mov      x1, xzr
L0082  bl       FP::op_Implicit
L0083  ldr      x8, [x24]
L0084  mov      x2, xzr
L0085  ldr      x8, [x8, #0xb8]
L0086  ldr      x1, [x8, #0x58]
L0087  bl       FP::op_Multiply
L0088  mov      x1, x0
L0089  mov      x0, x21
L0090  mov      x2, xzr
L0091  bl       FP::op_GreaterThanOrEqual
L0092  tbz      w0, #0, L0095
L0093  strb     wzr, [x20, #0x1a0]
L0094  b        L0096
L0095  add      x23, sp, #0xd0
L0096  ldr      x8, [x23, #0x10]
L0097  ldr      q0, [x23]
L0098  ldp      x21, x20, [sp, #0x120]
L0099  ldp      x23, x22, [sp, #0x110]
L0100  str      x8, [x19, #0x10]
L0101  str      q0, [x19]
L0102  ldp      x19, x30, [sp, #0x130]
L0103  ldp      x25, x24, [sp, #0x100]
L0104  ldr      x28, [sp, #0xf0]
L0105  add      sp, sp, #0x140
L0106  ret

; 99593  FlyBullet::ChangeRandomDir()
L0000  sub      sp, sp, #0x80
L0001  str      x22, [sp, #0x50]
L0002  stp      x21, x20, [sp, #0x60]
L0003  stp      x19, x30, [sp, #0x70]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xefb]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xaa0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x688]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0xefb]
L0019  stp      xzr, xzr, [sp, #0x38]
L0020  str      xzr, [sp, #0x30]
L0021  ldr      x9, [x19, #0x10]
L0022  cbz      x9, L0112
L0023  ldr      x8, [x19, #0x320]
L0024  cbz      x8, L0112
L0025  ldr      x0, [x9, #0x30]
L0026  cbz      x0, L0112
L0027  ldp      x1, x2, [x8, #0xd8]
L0028  adrp     x21, ext_00001
L0029  adrp     x22, ext_00001
L0030  ldr      x21, [x21, #0x688]
L0031  ldr      x22, [x22, #0x698]
L0032  mov      x3, xzr
L0033  bl       TSRandom::Next
L0034  mov      x20, x0
L0035  ldr      x0, [x21]
L0036  add      x21, x19, #0x188
L0037  ldr      w8, [x0, #0xe0]
L0038  cbnz     w8, L0040
L0039  bl       ext_00016
L0040  mov      x0, x21
L0041  mov      x1, xzr
L0042  bl       TSVector::get_magnitude
L0043  ldr      x8, [x22]
L0044  mov      x21, x0
L0045  ldr      w9, [x8, #0xe0]
L0046  cbnz     w9, L0050
L0047  mov      x0, x8
L0048  bl       ext_00016
L0049  ldr      x8, [x22]
L0050  ldr      x8, [x8, #0xb8]
L0051  mov      x0, x21
L0052  mov      x2, xzr
L0053  ldr      x1, [x8, #0x70]
L0054  bl       FP::op_LessThanOrEqual
L0055  tbz      w0, #0, L0058
L0056  strb     wzr, [x19, #0x1a0]
L0057  b        L0107
L0058  add      x8, x19, #0x328
L0059  ldr      x9, [x8, #0x10]
L0060  ldr      q0, [x8]
L0061  add      x8, sp, #0x18
L0062  mov      x0, sp
L0063  mov      x1, x20
L0064  mov      x2, xzr
L0065  str      x9, [sp, #0x10]
L0066  str      q0, [sp]
L0067  bl       TSQuaternionUtil::RotateYAxis
L0068  ldur     q0, [sp, #0x18]
L0069  ldr      x8, [sp, #0x28]
L0070  mov      w9, #1
L0071  str      q0, [sp, #0x30]
L0072  str      x8, [sp, #0x40]
L0073  ldr      x8, [x19, #0xd0]
L0074  strb     w9, [x19, #0x1a0]
L0075  cbz      x8, L0112
L0076  ldr      x8, [x8, #0x60]
L0077  cbz      x8, L0112
L0078  ldr      x8, [x8, #0x18]
L0079  cbz      x8, L0112
L0080  adrp     x21, ext_00001
L0081  ldr      x21, [x21, #0xaa0]
L0082  ldr      x20, [x8, #0xf8]
L0083  ldr      x0, [x21]
L0084  ldr      w9, [x0, #0xe0]
L0085  cbnz     w9, L0088
L0086  bl       ext_00016
L0087  ldr      x0, [x21]
L0088  ldr      x8, [x22]
L0089  ldr      x9, [x0, #0xb8]
L0090  ldr      w10, [x8, #0xe0]
L0091  ldr      x21, [x9, #0x18]
L0092  cbnz     w10, L0095
L0093  mov      x0, x8
L0094  bl       ext_00016
L0095  mov      x0, x20
L0096  mov      x1, x21
L0097  mov      x2, xzr
L0098  bl       FP::op_Multiply
L0099  str      x0, [x19, #0x1c0]
L0100  ldr      q0, [sp, #0x30]
L0101  ldr      x8, [sp, #0x40]
L0102  add      x9, x19, #0x1a8
L0103  mov      x0, x19
L0104  str      q0, [x9]
L0105  str      x8, [x9, #0x10]
L0106  bl       FlyBullet::StartRandomChangeDir
L0107  ldp      x19, x30, [sp, #0x70]
L0108  ldp      x21, x20, [sp, #0x60]
L0109  ldr      x22, [sp, #0x50]
L0110  add      sp, sp, #0x80
L0111  ret
L0112  bl       ext_00011

; 99594  FlyBullet::FlyToTargetDis()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00001
L0004  ldrb     w8, [x20, #0xefc]
L0005  ldr      x21, [x21, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xefc]
L0013  ldr      x0, [x21]
L0014  ldr      x20, [x19, #0x108]
L0015  ldr      w8, [x0, #0xe0]
L0016  cbnz     w8, L0019
L0017  bl       ext_00016
L0018  ldr      x0, [x21]
L0019  ldr      x8, [x0, #0xb8]
L0020  mov      x0, x20
L0021  mov      x2, xzr
L0022  ldr      x1, [x8, #0x68]
L0023  bl       FP::op_GreaterThan
L0024  tbz      w0, #0, L0037
L0025  ldr      x0, [x21]
L0026  ldr      x20, [x19, #0x1d8]
L0027  ldr      x19, [x19, #0x108]
L0028  ldr      w8, [x0, #0xe0]
L0029  cbnz     w8, L0031
L0030  bl       ext_00016
L0031  mov      x1, x19
L0032  ldp      x19, x30, [sp, #0x10]
L0033  mov      x0, x20
L0034  mov      x2, xzr
L0035  ldp      x21, x20, [sp], #0x20
L0036  b        FP::op_GreaterThanOrEqual
L0037  ldp      x19, x30, [sp, #0x10]
L0038  mov      w0, wzr
L0039  ldp      x21, x20, [sp], #0x20
L0040  ret

; 99595  FlyBullet::ReturnOnReached()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xefd]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xefd]
L0012  ldr      x21, [x19, #0xd8]
L0013  mov      w8, #1
L0014  strb     w8, [x19, #0x148]
L0015  cbz      x21, L0050
L0016  adrp     x22, ext_00001
L0017  ldr      x22, [x22, #0x698]
L0018  ldr      x20, [x21, #0x120]
L0019  ldr      x0, [x22]
L0020  ldr      w8, [x0, #0xe0]
L0021  cbnz     w8, L0024
L0022  bl       ext_00016
L0023  ldr      x0, [x22]
L0024  ldr      x8, [x0, #0xb8]
L0025  mov      x0, x20
L0026  mov      x2, xzr
L0027  ldr      x1, [x8, #0x60]
L0028  bl       FP::op_LessThanOrEqual
L0029  tbz      w0, #0, L0032
L0030  mov      w0, wzr
L0031  b        L0046
L0032  ldr      x8, [x19, #0x10]
L0033  cbz      x8, L0050
L0034  ldr      x0, [x22]
L0035  ldr      x20, [x8, #0x20]
L0036  ldr      x21, [x21, #0x120]
L0037  ldr      w8, [x0, #0xe0]
L0038  cbnz     w8, L0040
L0039  bl       ext_00016
L0040  mov      x0, x20
L0041  mov      x1, x21
L0042  mov      x2, xzr
L0043  bl       FP::op_Addition
L0044  str      x0, [x19, #0x150]
L0045  mov      w0, #1
L0046  ldp      x19, x30, [sp, #0x20]
L0047  ldp      x21, x20, [sp, #0x10]
L0048  ldr      x22, [sp], #0x30
L0049  ret
L0050  bl       ext_00011

; 99596  FlyBullet::ReturnOnReboundEnd()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xefe]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xefe]
L0012  ldr      x21, [x19, #0xd8]
L0013  mov      w8, #1
L0014  strb     w8, [x19, #0x148]
L0015  cbz      x21, L0050
L0016  adrp     x22, ext_00001
L0017  ldr      x22, [x22, #0x698]
L0018  ldr      x20, [x21, #0x1f8]
L0019  ldr      x0, [x22]
L0020  ldr      w8, [x0, #0xe0]
L0021  cbnz     w8, L0024
L0022  bl       ext_00016
L0023  ldr      x0, [x22]
L0024  ldr      x8, [x0, #0xb8]
L0025  mov      x0, x20
L0026  mov      x2, xzr
L0027  ldr      x1, [x8, #0x60]
L0028  bl       FP::op_LessThanOrEqual
L0029  tbz      w0, #0, L0032
L0030  mov      w0, wzr
L0031  b        L0046
L0032  ldr      x8, [x19, #0x10]
L0033  cbz      x8, L0050
L0034  ldr      x0, [x22]
L0035  ldr      x20, [x8, #0x20]
L0036  ldr      x21, [x21, #0x1f8]
L0037  ldr      w8, [x0, #0xe0]
L0038  cbnz     w8, L0040
L0039  bl       ext_00016
L0040  mov      x0, x20
L0041  mov      x1, x21
L0042  mov      x2, xzr
L0043  bl       FP::op_Addition
L0044  str      x0, [x19, #0x150]
L0045  mov      w0, #1
L0046  ldp      x19, x30, [sp, #0x20]
L0047  ldp      x21, x20, [sp, #0x10]
L0048  ldr      x22, [sp], #0x30
L0049  ret
L0050  bl       ext_00011

; 99597  FlyBullet::MarkWaitDestroy()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  mov      w9, #1
L0003  strb     w9, [x0, #0x148]
L0004  cbz      x8, L0009
L0005  ldr      x8, [x8, #0x20]
L0006  str      x8, [x0, #0x150]
L0007  ldr      x30, [sp], #0x10
L0008  ret
L0009  bl       ext_00011

; 99598  FlyBullet::ChangeFlyForward(flyDir)
L0000  sub      sp, sp, #0x30
L0001  str      x30, [sp, #0x20]
L0002  ldrb     w8, [x0, #0x2ea]
L0003  cbz      w8, L0015
L0004  ldr      x8, [x0, #0xd8]
L0005  cbz      x8, L0018
L0006  ldrb     w8, [x8, #0xf0]
L0007  cbz      w8, L0015
L0008  strb     wzr, [x0, #0x2ea]
L0009  ldr      x8, [x1, #0x10]
L0010  ldr      q0, [x1]
L0011  mov      x1, sp
L0012  str      x8, [sp, #0x10]
L0013  str      q0, [sp]
L0014  bl       FlyBullet::SetForward
L0015  ldr      x30, [sp, #0x20]
L0016  add      sp, sp, #0x30
L0017  ret
L0018  bl       ext_00011

; 99599  FlyBullet::ProcessFlyOutRange(currFlyDir)
L0000  sub      sp, sp, #0x30
L0001  str      x30, [sp, #0x20]
L0002  ldr      x8, [x0, #0xd8]
L0003  cbz      x8, L0016
L0004  ldr      w8, [x8, #0x178]
L0005  cmp      w8, #1
L0006  b.ne     L0013
L0007  ldr      x8, [x1, #0x10]
L0008  ldr      q0, [x1]
L0009  mov      x1, sp
L0010  str      x8, [sp, #0x10]
L0011  str      q0, [sp]
L0012  bl       FlyBullet::TriggerHitSceneEvent
L0013  ldr      x30, [sp, #0x20]
L0014  add      sp, sp, #0x30
L0015  ret
L0016  bl       ext_00011

; 99600  FlyBullet::TriggerHitSceneEvent(currFlyDir, eventID)
L0000  sub      sp, sp, #0x120
L0001  stp      x28, x22, [sp, #0xf0]
L0002  stp      x21, x20, [sp, #0x100]
L0003  stp      x19, x30, [sp, #0x110]
L0004  adrp     x22, ext_00000
L0005  adrp     x21, ext_00001
L0006  ldrb     w8, [x22, #0xeff]
L0007  ldr      x21, [x21, #0x688]
L0008  mov      x20, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0016
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x688]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x22, #0xeff]
L0016  ldr      x8, [x20, #0x10]
L0017  ldr      q0, [x20]
L0018  ldr      x0, [x21]
L0019  str      x8, [sp, #0xe0]
L0020  str      q0, [sp, #0xd0]
L0021  ldr      w8, [x0, #0xe0]
L0022  cbnz     w8, L0024
L0023  bl       ext_00016
L0024  add      x0, sp, #0xd0
L0025  mov      x1, xzr
L0026  bl       TSVector::Negate
L0027  ldr      x8, [x20, #0x10]
L0028  ldr      q0, [x20]
L0029  ldr      x0, [x19, #0x80]
L0030  ldr      w1, [x19, #0x4c]
L0031  ldr      w2, [x19, #0x54]
L0032  str      x8, [sp, #0xc0]
L0033  str      q0, [sp, #0xb0]
L0034  ldr      x8, [x19, #0x30]
L0035  cbz      x8, L0069
L0036  ldr      x9, [x8, #0x48]
L0037  ldur     q0, [x8, #0x38]
L0038  ldr      q1, [sp, #0xd0]
L0039  ldr      x8, [sp, #0xe0]
L0040  str      x9, [sp, #0xa0]
L0041  str      q0, [sp, #0x90]
L0042  str      q1, [sp, #0x70]
L0043  str      x8, [sp, #0x80]
L0044  cbz      x0, L0069
L0045  ldr      w7, [x19, #0x50]
L0046  ldr      q0, [sp, #0xb0]
L0047  ldr      x8, [sp, #0xc0]
L0048  ldr      q1, [sp, #0x90]
L0049  ldr      x9, [sp, #0xa0]
L0050  ldr      q2, [sp, #0x70]
L0051  ldr      x10, [sp, #0x80]
L0052  add      x3, sp, #0x50
L0053  add      x4, sp, #0x30
L0054  add      x5, sp, #0x10
L0055  mov      w6, wzr
L0056  str      q0, [sp, #0x50]
L0057  str      x8, [sp, #0x60]
L0058  str      q1, [sp, #0x30]
L0059  str      x9, [sp, #0x40]
L0060  str      q2, [sp, #0x10]
L0061  str      x10, [sp, #0x20]
L0062  str      xzr, [sp]
L0063  bl       SkillRepeatMgr::TriggerHitSceneEvent
L0064  ldp      x19, x30, [sp, #0x110]
L0065  ldp      x21, x20, [sp, #0x100]
L0066  ldp      x28, x22, [sp, #0xf0]
L0067  add      sp, sp, #0x120
L0068  ret
L0069  bl       ext_00011

; 99601  FlyBullet::Update(nowTime, deltaTime)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  sub      sp, sp, #1, lsl #12
L0007  sub      sp, sp, #0x20
L0008  adrp     x20, ext_00000
L0009  ldrb     w8, [x20, #0xf00]
L0010  mov      x29, x2
L0011  mov      x22, x1
L0012  mov      x19, x0
L0013  tbnz     w8, #0, L0052
L0014  adrp     x0, ext_00023
L0015  ldr      x0, [x0, #0x498]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00241
L0018  ldr      x0, [x0, #0x9e8]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00184
L0021  ldr      x0, [x0, #0x860]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0x698]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00001
L0027  ldr      x0, [x0, #0xec8]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00241
L0030  ldr      x0, [x0, #0x828]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00018
L0033  ldr      x0, [x0, #0xb58]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00001
L0036  ldr      x0, [x0, #0xaa0]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00001
L0039  ldr      x0, [x0, #0x778]
L0040  bl       ext_00002
L0041  adrp     x0, ext_00001
L0042  ldr      x0, [x0, #0x688]
L0043  bl       ext_00002
L0044  adrp     x0, ext_00137
L0045  ldr      x0, [x0, #0x148]
L0046  bl       ext_00002
L0047  adrp     x0, ext_00241
L0048  ldr      x0, [x0, #0x9f0]
L0049  bl       ext_00002
L0050  mov      w8, #1
L0051  strb     w8, [x20, #0xf00]
L0052  str      xzr, [sp, #0xff0]
L0053  str      xzr, [sp, #0xfe8]
L0054  str      xzr, [sp, #0xfe0]
L0055  str      xzr, [sp, #0xfd0]
L0056  str      xzr, [sp, #0xfc8]
L0057  str      xzr, [sp, #0xfc0]
L0058  str      xzr, [sp, #0xfb0]
L0059  str      xzr, [sp, #0xfa8]
L0060  str      xzr, [sp, #0xfa0]
L0061  str      xzr, [sp, #0xf90]
L0062  str      xzr, [sp, #0xf88]
L0063  str      xzr, [sp, #0xf80]
L0064  str      xzr, [sp, #0xf78]
L0065  str      xzr, [sp, #0xf70]
L0066  str      xzr, [sp, #0xf68]
L0067  strb     wzr, [sp, #0xf64]
L0068  str      xzr, [sp, #0xf50]
L0069  str      xzr, [sp, #0xf48]
L0070  str      xzr, [sp, #0xf40]
L0071  str      xzr, [sp, #0xf38]
L0072  str      xzr, [sp, #0xf30]
L0073  str      xzr, [sp, #0xf28]
L0074  strb     wzr, [sp, #0xf24]
L0075  str      xzr, [sp, #0xf18]
L0076  str      xzr, [sp, #0xf10]
L0077  str      xzr, [sp, #0xf08]
L0078  strb     wzr, [sp, #0xf04]
L0079  str      xzr, [sp, #0xef0]
L0080  str      xzr, [sp, #0xee8]
L0081  str      xzr, [sp, #0xee0]
L0082  str      xzr, [sp, #0xed0]
L0083  str      xzr, [sp, #0xec8]
L0084  str      xzr, [sp, #0xec0]
L0085  strb     wzr, [sp, #0xebc]
L0086  str      xzr, [sp, #0xeb0]
L0087  str      xzr, [sp, #0xea8]
L0088  str      xzr, [sp, #0xea0]
L0089  str      xzr, [sp, #0xe90]
L0090  str      xzr, [sp, #0xe88]
L0091  str      xzr, [sp, #0xe80]
L0092  strb     wzr, [sp, #0xe7c]
L0093  strb     wzr, [sp, #0xe78]
L0094  strb     wzr, [sp, #0xe74]
L0095  strb     wzr, [sp, #0xe70]
L0096  str      xzr, [sp, #0xe60]
L0097  str      xzr, [sp, #0xe58]
L0098  str      xzr, [sp, #0xe50]
L0099  str      xzr, [sp, #0xe48]
L0100  str      xzr, [sp, #0xe40]
L0101  str      xzr, [sp, #0xe38]
L0102  str      xzr, [sp, #0xe30]
L0103  str      xzr, [sp, #0xe28]
L0104  adrp     x20, ext_00001
L0105  adrp     x28, ext_00001
L0106  ldrb     w8, [x19, #0x148]
L0107  ldr      x20, [x20, #0x698]
L0108  ldr      x28, [x28, #0x688]
L0109  cbz      w8, L0215
L0110  ldr      x0, [x20]
L0111  ldr      x21, [x19, #0x150]
L0112  ldr      w8, [x0, #0xe0]
L0113  cbnz     w8, L0115
L0114  bl       ext_00016
L0115  mov      x0, x22
L0116  mov      x1, x21
L0117  mov      x2, xzr
L0118  bl       FP::op_GreaterThan
L0119  tbnz     w0, #0, L0358
L0120  ldrb     w8, [x19, #0x470]
L0121  cbz      w8, L0194
L0122  ldr      x8, [x19, #0x10]
L0123  cbz      x8, L2714
L0124  ldr      x0, [x20]
L0125  ldr      x21, [x8, #0x20]
L0126  ldr      x23, [x19, #0x2f0]
L0127  ldr      w8, [x0, #0xe0]
L0128  cbnz     w8, L0130
L0129  bl       ext_00016
L0130  mov      x0, x21
L0131  mov      x1, x23
L0132  mov      x2, xzr
L0133  bl       FP::op_Subtraction
L0134  ldr      x8, [x19, #0xd0]
L0135  cbz      x8, L2714
L0136  ldr      x8, [x8, #0x60]
L0137  cbz      x8, L2714
L0138  ldr      x1, [x8, #0x1e0]
L0139  mov      x2, xzr
L0140  bl       FP::op_GreaterThanOrEqual
L0141  tbz      w0, #0, L0194
L0142  ldr      x8, [x19, #0xd0]
L0143  cbz      x8, L2714
L0144  ldr      x8, [x8, #0x60]
L0145  cbz      x8, L2714
L0146  ldr      x9, [x19, #0x4a0]
L0147  ldr      q0, [x19, #0x490]
L0148  ldr      x21, [x19, #0x80]
L0149  ldr      w23, [x19, #0x4c]
L0150  ldrb     w24, [x8, #0x1d8]
L0151  add      x8, x19, #0x4a8
L0152  str      x9, [sp, #0x1010]
L0153  str      q0, [sp, #0x1000]
L0154  ldr      x9, [x8, #0x10]
L0155  ldr      q0, [x8]
L0156  ldr      x0, [x28]
L0157  add      x25, x19, #0x478
L0158  str      x9, [sp, #0xe20]
L0159  str      q0, [sp, #0xe10]
L0160  ldr      w8, [x0, #0xe0]
L0161  cbnz     w8, L0163
L0162  bl       ext_00016
L0163  add      x8, sp, #0xdd0
L0164  mov      x0, x25
L0165  mov      x1, xzr
L0166  bl       TSVector::get_normalized
L0167  ldr      q0, [sp, #0xdd0]
L0168  ldr      x8, [sp, #0xde0]
L0169  str      q0, [sp, #0xdf0]
L0170  str      x8, [sp, #0xe00]
L0171  cbz      x21, L2714
L0172  ldr      w6, [x19, #0x50]
L0173  ldr      q0, [sp, #0x1000]
L0174  ldr      x8, [sp, #0x1010]
L0175  ldr      q1, [sp, #0xe10]
L0176  ldr      x9, [sp, #0xe20]
L0177  ldr      q2, [sp, #0xdf0]
L0178  ldr      x10, [sp, #0xe00]
L0179  add      x3, sp, #0xdb0
L0180  add      x4, sp, #0xd90
L0181  add      x5, sp, #0xd70
L0182  mov      x0, x21
L0183  mov      w1, w23
L0184  mov      w2, w24
L0185  mov      x7, xzr
L0186  str      q0, [sp, #0xdb0]
L0187  str      x8, [sp, #0xdc0]
L0188  str      q1, [sp, #0xd90]
L0189  str      x9, [sp, #0xda0]
L0190  str      q2, [sp, #0xd70]
L0191  str      x10, [sp, #0xd80]
L0192  bl       SkillRepeatMgr::TriggerScreenEdgeEvent
L0193  strb     wzr, [x19, #0x470]
L0194  ldrb     w8, [x19, #0x361]
L0195  cbz      w8, L0213
L0196  ldr      x21, [x19, #0x368]
L0197  mov      x0, x19
L0198  mov      x1, x29
L0199  bl       FlyBullet::SetScale
L0200  cbz      x21, L2714
L0201  ldr      w4, [x19, #0x64]
L0202  ldur     x3, [x19, #0x5c]
L0203  ldr      w2, [x19, #0x54]
L0204  mov      x0, x21
L0205  mov      x1, x22
L0206  mov      x5, xzr
L0207  bl       ShootPointDamageFunc::TryFire
L0208  tbnz     w0, #0, L0213
L0209  mov      x0, x21
L0210  mov      x1, xzr
L0211  bl       ShootPointDamageFunc::Destroy
L0212  strb     wzr, [x19, #0x361]
L0213  mov      w21, #1
L0214  b        L0359
L0215  ldrb     w8, [x19, #0x2eb]
L0216  cbz      w8, L0306
L0217  ldr      x0, [x20]
L0218  ldr      x21, [x19, #0x110]
L0219  ldr      w8, [x0, #0xe0]
L0220  cbnz     w8, L0223
L0221  bl       ext_00016
L0222  ldr      x0, [x20]
L0223  ldr      x8, [x0, #0xb8]
L0224  mov      x0, x21
L0225  mov      x2, xzr
L0226  ldr      x1, [x8, #0x30]
L0227  bl       FP::op_Inequality
L0228  tbz      w0, #0, L0244
L0229  ldr      x0, [x20]
L0230  ldr      x21, [x19, #0x110]
L0231  ldr      x23, [x19, #0x2f0]
L0232  ldr      w8, [x0, #0xe0]
L0233  cbnz     w8, L0235
L0234  bl       ext_00016
L0235  mov      x0, x21
L0236  mov      x1, x23
L0237  mov      x2, xzr
L0238  bl       FP::op_Addition
L0239  mov      x1, x0
L0240  mov      x0, x22
L0241  mov      x2, xzr
L0242  bl       FP::op_GreaterThan
L0243  tbnz     w0, #0, L0358
L0244  ldrb     w8, [x19, #0x2d4]
L0245  cbnz     w8, L0320
L0246  adrp     x23, ext_00241
L0247  ldr      x23, [x23, #0x9e8]
L0248  ldr      x21, [x19, #0x2f0]
L0249  ldr      x0, [x23]
L0250  ldr      w8, [x0, #0xe0]
L0251  cbnz     w8, L0254
L0252  bl       ext_00016
L0253  ldr      x0, [x23]
L0254  ldr      x8, [x20]
L0255  ldr      x9, [x0, #0xb8]
L0256  ldr      w10, [x8, #0xe0]
L0257  ldr      x23, [x9]
L0258  cbnz     w10, L0261
L0259  mov      x0, x8
L0260  bl       ext_00016
L0261  mov      x0, x21
L0262  mov      x1, x23
L0263  mov      x2, xzr
L0264  bl       FP::op_Addition
L0265  mov      x1, x22
L0266  mov      x2, xzr
L0267  bl       FP::op_LessThan
L0268  tbz      w0, #0, L0320
L0269  adrp     x8, ext_00018
L0270  ldr      x8, [x8, #0xb58]
L0271  adrp     x21, ext_00137
L0272  mov      w1, #1
L0273  ldr      x0, [x8]
L0274  ldr      x21, [x21, #0x148]
L0275  bl       ext_00007
L0276  mov      x20, x0
L0277  ldr      w8, [x19, #0x4c]
L0278  ldr      x0, [x21]
L0279  add      x1, sp, #1, lsl #12
L0280  str      w8, [sp, #0x1000]
L0281  bl       ext_00040
L0282  cbz      x20, L2714
L0283  mov      x19, x0
L0284  cbz      x0, L0290
L0285  ldr      x8, [x20]
L0286  mov      x0, x19
L0287  ldr      x1, [x8, #0x40]
L0288  bl       ext_00019
L0289  cbz      x0, L2716
L0290  ldr      w8, [x20, #0x18]
L0291  cbz      w8, L2715
L0292  adrp     x8, ext_00023
L0293  ldr      x8, [x8, #0x498]
L0294  str      x19, [x20, #0x20]
L0295  adrp     x19, ext_00241
L0296  ldr      x0, [x8]
L0297  ldr      w8, [x0, #0xe0]
L0298  ldr      x19, [x19, #0x9f0]
L0299  cbnz     w8, L0301
L0300  bl       ext_00016
L0301  ldr      x0, [x19]
L0302  mov      x1, x20
L0303  mov      x2, xzr
L0304  bl       ext_00093
L0305  b        L0358
L0306  ldr      x0, [x20]
L0307  ldr      x21, [x19, #0x2f0]
L0308  ldr      w8, [x0, #0xe0]
L0309  cbnz     w8, L0311
L0310  bl       ext_00016
L0311  mov      x0, x22
L0312  mov      x1, x21
L0313  mov      x2, xzr
L0314  bl       FP::op_LessThan
L0315  mov      w21, #1
L0316  tbnz     w0, #0, L0359
L0317  mov      x0, x19
L0318  strb     w21, [x19, #0x2eb]
L0319  bl       FlyBullet::OnStartFly
L0320  ldr      x8, [x19, #0x30]
L0321  cbz      x8, L2714
L0322  ldr      x9, [x8, #0x48]
L0323  ldur     q0, [x8, #0x38]
L0324  ldrb     w21, [x19, #0x2e8]
L0325  add      x27, x19, #0x188
L0326  str      x9, [sp, #0xff0]
L0327  str      q0, [sp, #0xfe0]
L0328  ldr      x8, [x27, #0x10]
L0329  ldr      q0, [x27]
L0330  ldr      x0, [x28]
L0331  ldr      x26, [x19, #0xd8]
L0332  str      x8, [sp, #0xfd0]
L0333  str      q0, [sp, #0xfc0]
L0334  ldr      w8, [x0, #0xe0]
L0335  cbnz     w8, L0337
L0336  bl       ext_00016
L0337  add      x8, sp, #1, lsl #12
L0338  add      x0, sp, #0xfc0
L0339  mov      x1, xzr
L0340  bl       TSVector::get_normalized
L0341  ldr      x8, [sp, #0x1010]
L0342  ldr      q0, [sp, #0x1000]
L0343  ldr      x9, [x28]
L0344  add      x0, sp, #0xd50
L0345  str      x8, [sp, #0xfb0]
L0346  str      q0, [sp, #0xfa0]
L0347  str      q0, [sp, #0xd50]
L0348  str      x8, [sp, #0xd60]
L0349  ldr      x8, [x9, #0xb8]
L0350  add      x1, sp, #0xd30
L0351  mov      x2, xzr
L0352  ldr      x9, [x8, #0x48]
L0353  ldur     q0, [x8, #0x38]
L0354  str      x9, [sp, #0xd40]
L0355  str      q0, [sp, #0xd30]
L0356  bl       TSVector::op_Equality
L0357  tbz      w0, #0, L0369
L0358  mov      w21, wzr
L0359  and      w0, w21, #1
L0360  add      sp, sp, #1, lsl #12
L0361  add      sp, sp, #0x20
L0362  ldp      x29, x30, [sp, #0x50]
L0363  ldp      x20, x19, [sp, #0x40]
L0364  ldp      x22, x21, [sp, #0x30]
L0365  ldp      x24, x23, [sp, #0x20]
L0366  ldp      x26, x25, [sp, #0x10]
L0367  ldp      x28, x27, [sp], #0x60
L0368  ret
L0369  ldr      x8, [x19, #0x10]
L0370  cbz      x8, L2714
L0371  ldr      x0, [x20]
L0372  ldr      x23, [x8, #0x20]
L0373  ldr      x24, [x19, #0x2f0]
L0374  str      w21, [sp, #0x38]
L0375  ldr      w8, [x0, #0xe0]
L0376  cbnz     w8, L0378
L0377  bl       ext_00016
L0378  mov      x0, x23
L0379  mov      x1, x24
L0380  mov      x2, xzr
L0381  bl       FP::op_Subtraction
L0382  ldr      x8, [x19, #0x30]
L0383  cbz      x8, L2714
L0384  ldr      x9, [x8, #0x48]
L0385  ldur     q0, [x8, #0x38]
L0386  str      x9, [sp, #0xf90]
L0387  str      q0, [sp, #0xf80]
L0388  ldr      x8, [x19, #0x320]
L0389  cbz      x8, L2714
L0390  ldr      w8, [x8, #0x10]
L0391  mov      x25, x0
L0392  cmp      w8, #5
L0393  b.ne     L0398
L0394  ldrb     w8, [x19, #0x360]
L0395  eor      w8, w8, #1
L0396  str      w8, [sp, #0x34]
L0397  b        L0399
L0398  str      wzr, [sp, #0x34]
L0399  ldrb     w8, [x19, #0x470]
L0400  cbz      w8, L0475
L0401  ldr      x8, [x19, #0xd0]
L0402  cbz      x8, L2714
L0403  ldr      x8, [x8, #0x60]
L0404  cbz      x8, L2714
L0405  ldr      x0, [x20]
L0406  ldr      x24, [x8, #0x1e0]
L0407  ldr      w9, [x0, #0xe0]
L0408  cbnz     w9, L0410
L0409  bl       ext_00016
L0410  mov      x0, x25
L0411  mov      x1, x24
L0412  mov      x2, xzr
L0413  bl       FP::op_GreaterThanOrEqual
L0414  tbz      w0, #0, L0475
L0415  ldr      x8, [x19, #0xd0]
L0416  cbz      x8, L2714
L0417  ldr      x8, [x8, #0x60]
L0418  cbz      x8, L2714
L0419  ldr      x9, [x19, #0x4a0]
L0420  ldr      q0, [x19, #0x490]
L0421  mov      x20, x26
L0422  mov      x21, x25
L0423  ldr      x24, [x19, #0x80]
L0424  ldr      w25, [x19, #0x4c]
L0425  ldrb     w26, [x8, #0x1d8]
L0426  add      x8, x19, #0x4a8
L0427  str      x9, [sp, #0x1010]
L0428  str      q0, [sp, #0x1000]
L0429  ldr      x9, [x8, #0x10]
L0430  ldr      q0, [x8]
L0431  ldr      x0, [x28]
L0432  mov      x23, x27
L0433  str      x9, [sp, #0xe20]
L0434  str      q0, [sp, #0xe10]
L0435  ldr      w8, [x0, #0xe0]
L0436  add      x27, x19, #0x478
L0437  cbnz     w8, L0439
L0438  bl       ext_00016
L0439  add      x8, sp, #0xdd0
L0440  mov      x0, x27
L0441  mov      x1, xzr
L0442  bl       TSVector::get_normalized
L0443  ldr      q0, [sp, #0xdd0]
L0444  ldr      x8, [sp, #0xde0]
L0445  str      q0, [sp, #0xdf0]
L0446  str      x8, [sp, #0xe00]
L0447  cbz      x24, L2714
L0448  ldr      w6, [x19, #0x50]
L0449  ldr      q0, [sp, #0x1000]
L0450  ldr      x8, [sp, #0x1010]
L0451  ldr      q1, [sp, #0xe10]
L0452  ldr      x9, [sp, #0xe20]
L0453  ldr      q2, [sp, #0xdf0]
L0454  ldr      x10, [sp, #0xe00]
L0455  add      x3, sp, #0xd10
L0456  add      x4, sp, #0xcf0
L0457  add      x5, sp, #0xcd0
L0458  mov      x0, x24
L0459  mov      w1, w25
L0460  mov      w2, w26
L0461  mov      x7, xzr
L0462  str      q0, [sp, #0xd10]
L0463  str      x8, [sp, #0xd20]
L0464  str      q1, [sp, #0xcf0]
L0465  str      x9, [sp, #0xd00]
L0466  str      q2, [sp, #0xcd0]
L0467  str      x10, [sp, #0xce0]
L0468  bl       SkillRepeatMgr::TriggerScreenEdgeEvent
L0469  strb     wzr, [x19, #0x470]
L0470  mov      x26, x20
L0471  adrp     x20, ext_00001
L0472  ldr      x20, [x20, #0x698]
L0473  mov      x27, x23
L0474  mov      x25, x21
L0475  ldr      x8, [x19, #0x320]
L0476  cbz      x8, L2714
L0477  ldr      w8, [x8, #0x10]
L0478  adrp     x21, ext_00001
L0479  ldr      x21, [x21, #0xaa0]
L0480  add      x23, sp, #0x278
L0481  cmp      w8, #4
L0482  b.eq     L0517
L0483  cmp      w8, #2
L0484  str      x25, [sp, #0x28]
L0485  b.ne     L0756
L0486  ldr      x8, [x19, #0x10]
L0487  cbz      x8, L2714
L0488  ldr      x0, [x20]
L0489  ldr      x24, [x8, #0x20]
L0490  ldr      x25, [x19, #0x430]
L0491  ldr      w8, [x0, #0xe0]
L0492  cbnz     w8, L0494
L0493  bl       ext_00016
L0494  mov      x0, x24
L0495  mov      x1, x25
L0496  mov      x2, xzr
L0497  bl       FP::op_Subtraction
L0498  ldr      x1, [x19, #0x428]
L0499  mov      x2, xzr
L0500  bl       FP::op_Division
L0501  ldr      x8, [x20]
L0502  mov      x2, xzr
L0503  mov      x24, x0
L0504  ldr      x8, [x8, #0xb8]
L0505  ldr      x1, [x8, #0x18]
L0506  bl       FP::op_LessThanOrEqual
L0507  ldr      x8, [x19, #0x320]
L0508  cbz      x8, L2714
L0509  tbz      w0, #0, L0959
L0510  ldrb     w8, [x8, #0x38]
L0511  cbz      w8, L1027
L0512  add      x8, sp, #0xf68
L0513  mov      x0, x19
L0514  mov      x1, x24
L0515  bl       FlyBullet::GetConstantSpeedBezierPos
L0516  b        L1031
L0517  ldr      x8, [x19, #0xd0]
L0518  cbz      x8, L2714
L0519  ldr      x8, [x8, #0x60]
L0520  cbz      x8, L2714
L0521  ldr      x0, [x20]
L0522  ldr      x24, [x8, #0x128]
L0523  ldr      w9, [x0, #0xe0]
L0524  cbnz     w9, L0526
L0525  bl       ext_00016
L0526  mov      w0, wzr
L0527  mov      x1, xzr
L0528  bl       FP::op_Implicit
L0529  mov      x1, x0
L0530  mov      x0, x25
L0531  mov      x2, xzr
L0532  bl       FP::op_Equality
L0533  tbnz     w0, #0, L0213
L0534  ldr      x0, [x20]
L0535  ldr      w8, [x0, #0xe0]
L0536  cbnz     w8, L0538
L0537  bl       ext_00016
L0538  mov      x0, x24
L0539  mov      x1, x25
L0540  mov      x2, xzr
L0541  bl       FP::op_Multiply
L0542  ldr      x8, [x19, #0x320]
L0543  str      x0, [x19, #0x1d8]
L0544  cbz      x8, L2714
L0545  ldr      x1, [x8, #0xd0]
L0546  mov      x0, x25
L0547  mov      x2, xzr
L0548  str      x25, [sp, #0x28]
L0549  bl       FP::op_Multiply
L0550  ldr      x8, [x21]
L0551  mov      x25, x0
L0552  ldr      w9, [x8, #0xe0]
L0553  cbnz     w9, L0557
L0554  mov      x0, x8
L0555  bl       ext_00016
L0556  ldr      x8, [x21]
L0557  stp      x26, x29, [sp, #0x10]
L0558  ldr      x8, [x8, #0xb8]
L0559  mov      x0, x25
L0560  mov      x2, xzr
L0561  str      x27, [sp, #0x20]
L0562  ldr      x1, [x8]
L0563  bl       FP::op_Multiply
L0564  mov      x25, x0
L0565  mov      w0, #2
L0566  mov      x1, xzr
L0567  bl       FP::op_Implicit
L0568  mov      x1, x0
L0569  mov      x0, x25
L0570  mov      x2, xzr
L0571  bl       FP::op_Multiply
L0572  mov      x1, xzr
L0573  bl       TSMath::Sin
L0574  ldr      x8, [x19, #0x320]
L0575  cbz      x8, L2714
L0576  ldr      x1, [x8, #0xc8]
L0577  mov      x2, xzr
L0578  bl       FP::op_Multiply
L0579  ldr      x8, [sp, #0xfb0]
L0580  mov      x26, x0
L0581  mov      x1, xzr
L0582  mov      x0, x8
L0583  bl       FP::op_UnaryNegation
L0584  mov      x27, x0
L0585  mov      w0, wzr
L0586  mov      x1, xzr
L0587  bl       FP::op_Implicit
L0588  ldr      x8, [x28]
L0589  ldr      x28, [sp, #0xfa0]
L0590  ldr      w25, [sp, #0x38]
L0591  mov      x29, x0
L0592  ldr      w9, [x8, #0xe0]
L0593  cbnz     w9, L0596
L0594  mov      x0, x8
L0595  bl       ext_00016
L0596  cmp      w25, #0
L0597  add      x0, sp, #0xf08
L0598  mov      x1, x27
L0599  mov      x2, x29
L0600  mov      x3, x28
L0601  mov      x4, xzr
L0602  cset     w25, ne
L0603  bl       TSVector::.ctor
L0604  ldr      x8, [x19, #0x1f0]
L0605  ldr      q0, [x19, #0x1e0]
L0606  ldr      q1, [sp, #0xfa0]
L0607  ldr      x9, [sp, #0xfb0]
L0608  ldr      x1, [sp, #0x28]
L0609  str      x8, [sp, #0xe20]
L0610  add      x8, sp, #1, lsl #12
L0611  add      x0, sp, #0xbb0
L0612  mov      x2, xzr
L0613  str      q0, [sp, #0xe10]
L0614  str      q1, [sp, #0xbb0]
L0615  str      x9, [sp, #0xbc0]
L0616  bl       TSVector::op_Multiply
L0617  ldr      x8, [sp, #0x1010]
L0618  ldr      q0, [sp, #0x1000]
L0619  add      x0, sp, #0xb90
L0620  mov      x1, x24
L0621  str      x8, [sp, #0xba0]
L0622  add      x8, sp, #1, lsl #12
L0623  mov      x2, xzr
L0624  str      q0, [sp, #0xb90]
L0625  bl       TSVector::op_Multiply
L0626  ldr      x8, [sp, #0x1010]
L0627  ldr      q0, [sp, #0x1000]
L0628  ldr      q1, [sp, #0xe10]
L0629  ldr      x9, [sp, #0xe20]
L0630  str      x8, [sp, #0xb60]
L0631  add      x8, sp, #1, lsl #12
L0632  add      x0, sp, #0xb70
L0633  add      x1, sp, #0xb50
L0634  mov      x2, xzr
L0635  str      q0, [sp, #0xb50]
L0636  str      q1, [sp, #0xb70]
L0637  str      x9, [sp, #0xb80]
L0638  bl       TSVector::op_Addition
L0639  ldr      x8, [sp, #0x1010]
L0640  ldr      q0, [sp, #0x1000]
L0641  ldr      q1, [x23, #0xc90]
L0642  ldr      x9, [sp, #0xf18]
L0643  str      x8, [sp, #0xe00]
L0644  add      x8, sp, #1, lsl #12
L0645  add      x0, sp, #0xb30
L0646  mov      x1, x26
L0647  mov      x2, xzr
L0648  str      q0, [sp, #0xdf0]
L0649  str      q1, [sp, #0xb30]
L0650  str      x9, [sp, #0xb40]
L0651  bl       TSVector::op_Multiply
L0652  ldr      x8, [sp, #0x1010]
L0653  ldr      q0, [sp, #0x1000]
L0654  ldr      q1, [sp, #0xdf0]
L0655  ldr      x9, [sp, #0xe00]
L0656  str      x8, [sp, #0xb00]
L0657  add      x8, sp, #1, lsl #12
L0658  add      x0, sp, #0xb10
L0659  add      x1, sp, #0xaf0
L0660  mov      x2, xzr
L0661  str      q0, [sp, #0xaf0]
L0662  str      q1, [sp, #0xb10]
L0663  str      x9, [sp, #0xb20]
L0664  bl       TSVector::op_Addition
L0665  ldr      q0, [sp, #0x1000]
L0666  ldr      x8, [sp, #0x1010]
L0667  add      x24, x19, #0x158
L0668  add      x2, sp, #1, lsl #12
L0669  str      q0, [sp, #0xfe0]
L0670  str      x8, [sp, #0xff0]
L0671  ldr      x8, [x24, #0x10]
L0672  ldr      q0, [x24]
L0673  add      x3, sp, #0xf04
L0674  add      x4, sp, #0xfe0
L0675  str      x8, [sp, #0xae0]
L0676  str      q0, [sp, #0xad0]
L0677  ldr      x8, [x19]
L0678  ldr      q0, [sp, #0xad0]
L0679  ldr      x9, [sp, #0xae0]
L0680  add      x5, sp, #0xfa0
L0681  ldr      x10, [x8, #0x218]
L0682  str      q0, [sp, #0x1000]
L0683  str      x9, [sp, #0x1010]
L0684  ldr      x7, [x8, #0x220]
L0685  mov      x0, x19
L0686  mov      x1, x22
L0687  mov      w6, w25
L0688  blr      x10
L0689  tbz      w0, #0, L0358
L0690  ldr      x8, [sp, #0xff0]
L0691  ldr      q0, [sp, #0xfe0]
L0692  add      x1, sp, #0xab0
L0693  mov      x0, x19
L0694  str      x8, [x24, #0x10]
L0695  str      q0, [x24]
L0696  ldr      q0, [sp, #0xfe0]
L0697  ldr      x8, [sp, #0xff0]
L0698  str      q0, [sp, #0xab0]
L0699  str      x8, [sp, #0xac0]
L0700  bl       FlyBullet::SetPosition
L0701  mov      w8, #1
L0702  strb     w8, [x19, #0x2ea]
L0703  adrp     x28, ext_00001
L0704  ldr      q0, [sp, #0xfe0]
L0705  ldr      x8, [sp, #0xff0]
L0706  ldr      q1, [sp, #0xf80]
L0707  ldr      x9, [sp, #0xf90]
L0708  ldr      x28, [x28, #0x688]
L0709  str      q0, [sp, #0x1000]
L0710  str      x8, [sp, #0x1010]
L0711  str      q1, [sp, #0xe10]
L0712  ldr      x0, [x28]
L0713  str      x9, [sp, #0xe20]
L0714  ldr      w8, [x0, #0xe0]
L0715  cbnz     w8, L0717
L0716  bl       ext_00016
L0717  ldr      x8, [sp, #0x1010]
L0718  ldr      q0, [sp, #0x1000]
L0719  ldr      q1, [sp, #0xe10]
L0720  ldr      x9, [sp, #0xe20]
L0721  str      x8, [sp, #0xaa0]
L0722  add      x8, sp, #0xdf0
L0723  add      x0, sp, #0xa90
L0724  add      x1, sp, #0xa70
L0725  mov      x2, xzr
L0726  str      q0, [sp, #0xa90]
L0727  str      q1, [sp, #0xa70]
L0728  str      x9, [sp, #0xa80]
L0729  bl       TSVector::op_Subtraction
L0730  ldr      x8, [sp, #0xe00]
L0731  ldr      q0, [sp, #0xdf0]
L0732  add      x0, sp, #0xee0
L0733  mov      x1, xzr
L0734  str      x8, [sp, #0xef0]
L0735  add      x8, sp, #0xdf0
L0736  str      q0, [sp, #0xee0]
L0737  bl       TSVector::get_normalized
L0738  ldr      q0, [sp, #0xdf0]
L0739  ldr      x8, [sp, #0xe00]
L0740  add      x1, sp, #0xa50
L0741  mov      x0, x19
L0742  str      q0, [sp, #0xa50]
L0743  str      x8, [sp, #0xa60]
L0744  bl       FlyBullet::ChangeFlyForward
L0745  mov      x0, x19
L0746  bl       FlyBullet::FlyToTargetDis
L0747  ldp      x29, x27, [sp, #0x18]
L0748  ldr      x26, [sp, #0x10]
L0749  tbz      w0, #0, L1109
L0750  ldr      q0, [sp, #0xfa0]
L0751  ldr      x8, [sp, #0xfb0]
L0752  add      x1, sp, #0xa30
L0753  str      q0, [sp, #0xa30]
L0754  str      x8, [sp, #0xa40]
L0755  b        L0956
L0756  ldr      w8, [sp, #0x34]
L0757  cbz      w8, L1111
L0758  mov      x0, x19
L0759  bl       FlyBullet::CheckAddSpeed
L0760  ldr      x8, [sp, #0xfb0]
L0761  ldr      q0, [sp, #0xfa0]
L0762  ldr      x0, [x28]
L0763  str      x8, [sp, #0xe20]
L0764  str      q0, [sp, #0xe10]
L0765  ldr      w8, [x0, #0xe0]
L0766  ldr      x24, [x19, #0x348]
L0767  cbnz     w8, L0769
L0768  bl       ext_00016
L0769  ldr      x8, [sp, #0xe20]
L0770  ldr      q0, [sp, #0xe10]
L0771  add      x0, sp, #0xa10
L0772  mov      x1, x24
L0773  str      x8, [sp, #0xa20]
L0774  add      x8, sp, #1, lsl #12
L0775  mov      x2, xzr
L0776  str      q0, [sp, #0xa10]
L0777  bl       TSVector::op_Multiply
L0778  ldr      x8, [sp, #0x1010]
L0779  ldr      q0, [sp, #0x1000]
L0780  add      x0, sp, #0x9f0
L0781  mov      x1, x29
L0782  str      x8, [sp, #0xfd0]
L0783  str      x8, [sp, #0xa00]
L0784  add      x8, sp, #1, lsl #12
L0785  mov      x2, xzr
L0786  str      q0, [sp, #0xfc0]
L0787  str      q0, [sp, #0x9f0]
L0788  bl       TSVector::op_Multiply
L0789  ldr      x8, [sp, #0x1010]
L0790  ldr      q0, [sp, #0x1000]
L0791  ldr      q1, [sp, #0xfe0]
L0792  ldr      x9, [sp, #0xff0]
L0793  str      x8, [sp, #0xed0]
L0794  str      x8, [sp, #0x9c0]
L0795  add      x8, sp, #1, lsl #12
L0796  add      x0, sp, #0x9d0
L0797  add      x1, sp, #0x9b0
L0798  mov      x2, xzr
L0799  str      q0, [sp, #0xec0]
L0800  str      q1, [sp, #0x9d0]
L0801  str      x9, [sp, #0x9e0]
L0802  str      q0, [sp, #0x9b0]
L0803  bl       TSVector::op_Addition
L0804  ldr      q0, [sp, #0x1000]
L0805  ldr      x8, [sp, #0x1010]
L0806  add      x0, sp, #0xec0
L0807  mov      x1, xzr
L0808  str      q0, [sp, #0xfe0]
L0809  str      x8, [sp, #0xff0]
L0810  ldr      x24, [x19, #0x1d8]
L0811  bl       TSVector::get_magnitude
L0812  ldr      x8, [x20]
L0813  mov      x25, x0
L0814  ldr      w9, [x8, #0xe0]
L0815  cbnz     w9, L0818
L0816  mov      x0, x8
L0817  bl       ext_00016
L0818  ldr      w8, [sp, #0x38]
L0819  mov      x0, x24
L0820  mov      x1, x25
L0821  mov      x2, xzr
L0822  cmp      w8, #0
L0823  cset     w26, ne
L0824  bl       FP::op_Addition
L0825  str      x0, [x19, #0x1d8]
L0826  add      x21, x19, #0x158
L0827  ldr      x8, [x21, #0x10]
L0828  ldr      q0, [x21]
L0829  add      x2, sp, #1, lsl #12
L0830  add      x3, sp, #0xebc
L0831  str      x8, [sp, #0x9a0]
L0832  str      q0, [sp, #0x990]
L0833  ldr      x8, [x19]
L0834  ldr      q0, [sp, #0x990]
L0835  ldr      x9, [sp, #0x9a0]
L0836  add      x4, sp, #0xfe0
L0837  ldr      x10, [x8, #0x218]
L0838  str      q0, [sp, #0x1000]
L0839  str      x9, [sp, #0x1010]
L0840  ldr      x7, [x8, #0x220]
L0841  add      x5, sp, #0xfa0
L0842  mov      x0, x19
L0843  mov      x1, x22
L0844  mov      w6, w26
L0845  blr      x10
L0846  tbz      w0, #0, L0358
L0847  ldr      x8, [sp, #0xff0]
L0848  ldr      q0, [sp, #0xfe0]
L0849  add      x1, sp, #0x970
L0850  mov      x0, x19
L0851  str      x8, [x21, #0x10]
L0852  str      q0, [x21]
L0853  ldr      q0, [sp, #0xfe0]
L0854  ldr      x8, [sp, #0xff0]
L0855  str      q0, [sp, #0x970]
L0856  str      x8, [sp, #0x980]
L0857  bl       FlyBullet::SetPosition
L0858  mov      w8, #1
L0859  strb     w8, [x19, #0x2ea]
L0860  ldr      q0, [sp, #0xfe0]
L0861  ldr      x8, [sp, #0xff0]
L0862  ldr      q1, [sp, #0xf80]
L0863  ldr      x9, [sp, #0xf90]
L0864  ldr      x0, [x28]
L0865  str      q0, [sp, #0x1000]
L0866  str      x8, [sp, #0x1010]
L0867  str      q1, [sp, #0xe10]
L0868  str      x9, [sp, #0xe20]
L0869  ldr      w8, [x0, #0xe0]
L0870  cbnz     w8, L0872
L0871  bl       ext_00016
L0872  ldr      x8, [sp, #0x1010]
L0873  ldr      q0, [sp, #0x1000]
L0874  ldr      q1, [sp, #0xe10]
L0875  ldr      x9, [sp, #0xe20]
L0876  str      x8, [sp, #0x960]
L0877  add      x8, sp, #0xdf0
L0878  add      x0, sp, #0x950
L0879  add      x1, sp, #0x930
L0880  mov      x2, xzr
L0881  str      q0, [sp, #0x950]
L0882  str      q1, [sp, #0x930]
L0883  str      x9, [sp, #0x940]
L0884  bl       TSVector::op_Subtraction
L0885  ldr      x8, [sp, #0xe00]
L0886  ldr      q0, [sp, #0xdf0]
L0887  add      x0, sp, #0xee0
L0888  mov      x1, xzr
L0889  str      x8, [sp, #0xef0]
L0890  add      x8, sp, #0xdf0
L0891  str      q0, [sp, #0xee0]
L0892  bl       TSVector::get_normalized
L0893  ldr      q0, [sp, #0xdf0]
L0894  ldr      x8, [sp, #0xe00]
L0895  add      x1, sp, #0x910
L0896  mov      x0, x19
L0897  str      q0, [sp, #0x910]
L0898  str      x8, [sp, #0x920]
L0899  bl       FlyBullet::ChangeFlyForward
L0900  adrp     x21, ext_00001
L0901  ldr      x8, [x19, #0x320]
L0902  ldr      x21, [x21, #0xaa0]
L0903  cbz      x8, L2714
L0904  ldr      x0, [x20]
L0905  ldr      x24, [x19, #0x2f0]
L0906  ldr      x25, [x8, #0x108]
L0907  ldr      w9, [x0, #0xe0]
L0908  cbnz     w9, L0910
L0909  bl       ext_00016
L0910  mov      x0, x24
L0911  mov      x1, x25
L0912  mov      x2, xzr
L0913  bl       FP::op_Addition
L0914  mov      x1, x0
L0915  mov      x0, x22
L0916  mov      x2, xzr
L0917  bl       FP::op_GreaterThan
L0918  tbz      w0, #0, L0948
L0919  ldr      x8, [x19, #0x320]
L0920  cbz      x8, L2714
L0921  ldr      x0, [x20]
L0922  ldr      x24, [x8, #0x108]
L0923  ldr      w9, [x0, #0xe0]
L0924  cbnz     w9, L0927
L0925  bl       ext_00016
L0926  ldr      x0, [x20]
L0927  ldr      x8, [x0, #0xb8]
L0928  mov      x0, x24
L0929  mov      x2, xzr
L0930  ldr      x1, [x8, #0x30]
L0931  bl       FP::op_GreaterThan
L0932  tbz      w0, #0, L0948
L0933  ldr      x0, [x21]
L0934  ldr      x24, [x19, #0x318]
L0935  ldr      w8, [x0, #0xe0]
L0936  cbnz     w8, L0938
L0937  bl       ext_00016
L0938  mov      x0, x24
L0939  mov      x1, xzr
L0940  bl       TSMath::Abs
L0941  str      x0, [x19, #0x318]
L0942  ldr      q0, [sp, #0xfc0]
L0943  ldr      x8, [sp, #0xfd0]
L0944  mov      w9, #1
L0945  str      q0, [x27]
L0946  str      x8, [x27, #0x10]
L0947  strb     w9, [x19, #0x360]
L0948  mov      x0, x19
L0949  bl       FlyBullet::FlyToTargetDis
L0950  tbz      w0, #0, L1296
L0951  ldr      q0, [sp, #0xfa0]
L0952  ldr      x8, [sp, #0xfb0]
L0953  add      x1, sp, #0x8f0
L0954  str      q0, [sp, #0x8f0]
L0955  str      x8, [sp, #0x900]
L0956  mov      x0, x19
L0957  bl       FlyBullet::ProcessFlyOutRange
L0958  b        L0358
L0959  ldr      w9, [x8, #0x14]
L0960  cmp      w9, #2
L0961  b.eq     L0964
L0962  ldrb     w8, [x8, #0x28]
L0963  cbz      w8, L1109
L0964  ldr      x0, [x20]
L0965  ldr      w8, [x0, #0xe0]
L0966  cbnz     w8, L0969
L0967  bl       ext_00016
L0968  ldr      x0, [x20]
L0969  ldr      x8, [x0, #0xb8]
L0970  ldr      w9, [sp, #0x38]
L0971  mov      x0, x19
L0972  ldr      x1, [x8, #0x18]
L0973  cmp      w9, #0
L0974  add      x8, sp, #0xf28
L0975  cset     w20, ne
L0976  bl       FlyBullet::CalcBezierPos
L0977  ldr      q0, [x23, #0xcb0]
L0978  ldr      x8, [sp, #0xf38]
L0979  add      x1, sp, #0xc10
L0980  mov      x0, x19
L0981  str      q0, [sp, #0xc10]
L0982  str      x8, [sp, #0xc20]
L0983  bl       FlyBullet::SetPosition
L0984  ldr      x8, [sp, #0xff0]
L0985  ldr      q0, [sp, #0xfe0]
L0986  add      x21, x19, #0x158
L0987  add      x2, sp, #1, lsl #12
L0988  str      x8, [x21, #0x10]
L0989  str      q0, [x21]
L0990  ldr      x8, [sp, #0xf38]
L0991  ldr      q0, [x23, #0xcb0]
L0992  add      x3, sp, #0xf24
L0993  add      x4, sp, #0xfe0
L0994  str      x8, [sp, #0xff0]
L0995  str      q0, [sp, #0xfe0]
L0996  ldr      x8, [x21, #0x10]
L0997  ldr      q0, [x21]
L0998  add      x5, sp, #0xfa0
L0999  mov      x0, x19
L1000  str      x8, [sp, #0xc00]
L1001  str      q0, [sp, #0xbf0]
L1002  ldr      x8, [x19]
L1003  ldr      q0, [sp, #0xbf0]
L1004  ldr      x9, [sp, #0xc00]
L1005  mov      x1, x22
L1006  ldr      x10, [x8, #0x218]
L1007  str      q0, [sp, #0x1000]
L1008  str      x9, [sp, #0x1010]
L1009  ldr      x7, [x8, #0x220]
L1010  mov      w6, w20
L1011  blr      x10
L1012  ldr      q0, [sp, #0xfe0]
L1013  ldr      x8, [sp, #0xff0]
L1014  add      x1, sp, #0xbd0
L1015  str      q0, [x21]
L1016  str      x8, [x21, #0x10]
L1017  ldr      q0, [sp, #0xfa0]
L1018  ldr      x8, [sp, #0xfb0]
L1019  str      q0, [sp, #0xbd0]
L1020  str      x8, [sp, #0xbe0]
L1021  mov      x0, x19
L1022  bl       FlyBullet::ProcessFlyOutRange
L1023  mov      x0, x19
L1024  bl       FlyBullet::ReturnOnReached
L1025  mov      w21, w0
L1026  b        L0359
L1027  add      x8, sp, #0xf68
L1028  mov      x0, x19
L1029  mov      x1, x24
L1030  bl       FlyBullet::CalcBezierPos
L1031  ldr      x8, [x19, #0x320]
L1032  cbz      x8, L2714
L1033  ldr      w9, [x8, #0x14]
L1034  cmp      w9, #2
L1035  b.eq     L1038
L1036  ldrb     w8, [x8, #0xc0]
L1037  cbz      w8, L1578
L1038  ldr      q0, [x23, #0xcf0]
L1039  ldr      x8, [sp, #0xf78]
L1040  str      q0, [sp, #0x1000]
L1041  str      x8, [sp, #0x1010]
L1042  ldr      x8, [x19, #0x30]
L1043  cbz      x8, L2714
L1044  ldr      x9, [x8, #0x48]
L1045  ldur     q0, [x8, #0x38]
L1046  ldr      x0, [x28]
L1047  str      x9, [sp, #0xe20]
L1048  str      q0, [sp, #0xe10]
L1049  ldr      w8, [x0, #0xe0]
L1050  cbnz     w8, L1052
L1051  bl       ext_00016
L1052  ldr      x8, [sp, #0x1010]
L1053  ldr      q0, [sp, #0x1000]
L1054  ldr      q1, [sp, #0xe10]
L1055  ldr      x9, [sp, #0xe20]
L1056  str      x8, [sp, #0xcc0]
L1057  add      x8, sp, #0xdf0
L1058  add      x0, sp, #0xcb0
L1059  add      x1, sp, #0xc90
L1060  mov      x2, xzr
L1061  str      q0, [sp, #0xcb0]
L1062  str      q1, [sp, #0xc90]
L1063  str      x9, [sp, #0xca0]
L1064  bl       TSVector::op_Subtraction
L1065  ldr      x8, [sp, #0xe00]
L1066  ldr      q0, [sp, #0xdf0]
L1067  add      x1, sp, #0xc70
L1068  mov      x0, x19
L1069  str      x8, [sp, #0xf50]
L1070  str      q0, [sp, #0xf40]
L1071  str      q0, [sp, #0xc70]
L1072  str      x8, [sp, #0xc80]
L1073  bl       FlyBullet::SetForward
L1074  mov      w24, wzr
L1075  add      x25, x19, #0x158
L1076  ldr      x8, [x25, #0x10]
L1077  ldr      q0, [x25]
L1078  add      x2, sp, #1, lsl #12
L1079  add      x3, sp, #0xf64
L1080  str      x8, [sp, #0xc60]
L1081  str      q0, [sp, #0xc50]
L1082  ldr      x9, [x19]
L1083  add      x4, sp, #0xfe0
L1084  add      x5, sp, #0xfa0
L1085  mov      x0, x19
L1086  ldr      x10, [x9, #0x218]
L1087  str      x8, [sp, #0x1010]
L1088  ldr      w8, [sp, #0x38]
L1089  str      q0, [sp, #0x1000]
L1090  ldr      x7, [x9, #0x220]
L1091  mov      x1, x22
L1092  cmp      w8, #0
L1093  cset     w6, ne
L1094  blr      x10
L1095  ldr      q0, [sp, #0xfe0]
L1096  ldr      x8, [sp, #0xff0]
L1097  add      x1, sp, #0xc30
L1098  mov      x0, x19
L1099  str      q0, [x25]
L1100  str      x8, [x25, #0x10]
L1101  ldr      x8, [sp, #0xf78]
L1102  ldr      q0, [x23, #0xcf0]
L1103  str      x8, [sp, #0xff0]
L1104  str      q0, [sp, #0xfe0]
L1105  str      q0, [sp, #0xc30]
L1106  str      x8, [sp, #0xc40]
L1107  bl       FlyBullet::SetPosition
L1108  tbz      w24, #0, L0213
L1109  ldr      w8, [sp, #0x34]
L1110  cbnz     w8, L1934
L1111  ldr      w8, [sp, #0x38]
L1112  cbz      w8, L1192
L1113  ldr      x25, [x19, #0x68]
L1114  mov      x1, xzr
L1115  mov      x0, x25
L1116  bl       ActorEntityHelper::IsDied
L1117  tbnz     w0, #0, L0358
L1118  ldr      x0, [x20]
L1119  ldr      x24, [x19, #0x2e0]
L1120  ldr      x26, [x19, #0x2d8]
L1121  ldr      w8, [x0, #0xe0]
L1122  cbnz     w8, L1124
L1123  bl       ext_00016
L1124  mov      x0, x24
L1125  mov      x1, x26
L1126  mov      x2, xzr
L1127  bl       FP::op_Addition
L1128  ldr      x8, [x19, #0x10]
L1129  cbz      x8, L2714
L1130  ldr      x1, [x8, #0x20]
L1131  mov      x2, xzr
L1132  bl       FP::op_GreaterThan
L1133  tbnz     w0, #0, L1934
L1134  ldrb     w8, [x19, #0x2e9]
L1135  cbz      w8, L1176
L1136  mov      w1, #0x425
L1137  mov      w3, #1
L1138  mov      x0, x19
L1139  mov      x2, xzr
L1140  mov      w4, wzr
L1141  mov      x5, xzr
L1142  strb     wzr, [x19, #0x2e9]
L1143  bl       Entity::SendVisualEvent
L1144  ldr      x8, [x19, #0xd8]
L1145  cbz      x8, L2714
L1146  ldrb     w9, [x8, #0xb0]
L1147  cbz      w9, L1176
L1148  ldr      x24, [x8, #0xb8]
L1149  str      x24, [x19, #0x4d8]
L1150  str      x24, [x19, #0x348]
L1151  ldr      x8, [x8, #0xc0]
L1152  str      x8, [x19, #0x318]
L1153  ldr      q0, [sp, #0xfa0]
L1154  ldr      x8, [sp, #0xfb0]
L1155  ldr      x0, [x28]
L1156  str      q0, [sp, #0x1000]
L1157  str      x8, [sp, #0x1010]
L1158  ldr      w8, [x0, #0xe0]
L1159  cbnz     w8, L1161
L1160  bl       ext_00016
L1161  ldr      x8, [sp, #0x1010]
L1162  ldr      q0, [sp, #0x1000]
L1163  add      x0, sp, #0x8d0
L1164  mov      x1, x24
L1165  str      x8, [sp, #0x8e0]
L1166  add      x8, sp, #0xdf0
L1167  mov      x2, xzr
L1168  str      q0, [sp, #0x8d0]
L1169  bl       TSVector::op_Multiply
L1170  ldr      x8, [sp, #0xe00]
L1171  ldr      q0, [sp, #0xdf0]
L1172  str      x8, [sp, #0xe20]
L1173  str      q0, [sp, #0xe10]
L1174  str      x8, [x27, #0x10]
L1175  str      q0, [x27]
L1176  ldr      q0, [sp, #0xfe0]
L1177  ldr      x8, [sp, #0xff0]
L1178  str      q0, [sp, #0xea0]
L1179  str      x8, [sp, #0xeb0]
L1180  ldr      x8, [x19, #0xd0]
L1181  cbz      x8, L2714
L1182  ldr      x8, [x8, #0x60]
L1183  cbz      x8, L2714
L1184  ldr      x9, [x19, #0xd8]
L1185  cbz      x9, L2714
L1186  ldrb     w9, [x9, #0xb0]
L1187  cbz      w9, L1665
L1188  mov      x0, x19
L1189  bl       FlyBullet::CheckAddSpeed
L1190  add      x8, x19, #0x348
L1191  b        L1666
L1192  ldr      x0, [x28]
L1193  ldr      w8, [x0, #0xe0]
L1194  cbnz     w8, L1196
L1195  bl       ext_00016
L1196  add      x0, sp, #0xfc0
L1197  mov      x1, xzr
L1198  bl       TSVector::get_magnitude
L1199  mov      x1, x0
L1200  mov      x0, x19
L1201  bl       FlyBullet::SetBulletSpeed
L1202  ldrb     w8, [x19, #0x1a0]
L1203  mov      x23, x0
L1204  cbz      w8, L1239
L1205  ldr      x8, [sp, #0xfb0]
L1206  ldr      q0, [sp, #0xfa0]
L1207  add      x1, sp, #0x670
L1208  mov      x0, x19
L1209  str      x8, [sp, #0x680]
L1210  add      x8, sp, #1, lsl #12
L1211  mov      x2, x29
L1212  str      q0, [sp, #0x670]
L1213  bl       FlyBullet::RotateToRandomDir
L1214  ldr      q0, [sp, #0x1000]
L1215  ldr      x8, [sp, #0x1010]
L1216  ldr      x0, [x28]
L1217  str      q0, [sp, #0xfa0]
L1218  str      x8, [sp, #0xfb0]
L1219  str      q0, [sp, #0xe10]
L1220  str      x8, [sp, #0xe20]
L1221  ldr      w8, [x0, #0xe0]
L1222  cbnz     w8, L1224
L1223  bl       ext_00016
L1224  ldr      x8, [sp, #0xe20]
L1225  ldr      q0, [sp, #0xe10]
L1226  add      x0, sp, #0x650
L1227  mov      x1, x23
L1228  str      x8, [sp, #0x660]
L1229  add      x8, sp, #0xdf0
L1230  mov      x2, xzr
L1231  str      q0, [sp, #0x650]
L1232  bl       TSVector::op_Multiply
L1233  ldr      q0, [sp, #0xdf0]
L1234  ldr      x8, [sp, #0xe00]
L1235  mov      w9, #1
L1236  str      q0, [sp, #0xfc0]
L1237  str      x8, [sp, #0xfd0]
L1238  strb     w9, [x19, #0x2ea]
L1239  ldr      x0, [x19, #0x70]
L1240  mov      x1, xzr
L1241  bl       ActorEntityHelper::IsDied
L1242  tbz      w0, #0, L1329
L1243  cbz      x26, L2714
L1244  ldrb     w8, [x26, #0x159]
L1245  cbz      w8, L1274
L1246  adrp     x8, ext_00184
L1247  ldr      x8, [x8, #0x860]
L1248  mov      x21, x20
L1249  mov      x20, x26
L1250  ldr      x25, [x19, #0x68]
L1251  ldr      x0, [x8]
L1252  ldr      w26, [x19, #0x4c]
L1253  ldr      w8, [x0, #0xe0]
L1254  cbnz     w8, L1256
L1255  bl       ext_00016
L1256  add      x2, sp, #0xe74
L1257  add      x3, sp, #0xe70
L1258  mov      x0, x25
L1259  mov      w1, w26
L1260  mov      x4, xzr
L1261  bl       EntitySelectTargetHelper::FindTarget
L1262  mov      x1, xzr
L1263  mov      x2, xzr
L1264  mov      x25, x0
L1265  bl       ActorEntity::op_Inequality
L1266  mov      x26, x20
L1267  mov      x20, x21
L1268  tbz      w0, #0, L1274
L1269  mov      x0, x25
L1270  mov      x1, xzr
L1271  str      x25, [x19, #0x70]
L1272  bl       ActorEntityHelper::IsDied
L1273  tbz      w0, #0, L1329
L1274  ldr      q0, [sp, #0xfa0]
L1275  ldr      x8, [sp, #0xfb0]
L1276  ldr      x0, [x28]
L1277  str      q0, [sp, #0x1000]
L1278  str      x8, [sp, #0x1010]
L1279  ldr      w8, [x0, #0xe0]
L1280  cbnz     w8, L1282
L1281  bl       ext_00016
L1282  ldr      x8, [sp, #0x1010]
L1283  ldr      q0, [sp, #0x1000]
L1284  add      x0, sp, #0x5a0
L1285  mov      x1, x23
L1286  str      x8, [sp, #0x5b0]
L1287  add      x8, sp, #0xe10
L1288  mov      x2, xzr
L1289  str      q0, [sp, #0x5a0]
L1290  bl       TSVector::op_Multiply
L1291  ldr      q0, [sp, #0xe10]
L1292  ldr      x8, [sp, #0xe20]
L1293  str      q0, [sp, #0xfc0]
L1294  str      x8, [sp, #0xfd0]
L1295  b        L1426
L1296  ldr      x0, [x20]
L1297  ldr      x24, [x19, #0x350]
L1298  ldr      x25, [x19, #0x348]
L1299  ldr      w8, [x0, #0xe0]
L1300  cbnz     w8, L1302
L1301  bl       ext_00016
L1302  mov      x0, x24
L1303  mov      x1, x25
L1304  mov      x2, xzr
L1305  bl       FP::op_Multiply
L1306  mov      x24, x0
L1307  mov      w0, wzr
L1308  mov      x1, xzr
L1309  bl       FP::op_Implicit
L1310  mov      x1, x0
L1311  mov      x0, x24
L1312  mov      x2, xzr
L1313  bl       FP::op_LessThan
L1314  tbz      w0, #0, L1326
L1315  ldr      x8, [x19, #0xb8]
L1316  cbz      x8, L2714
L1317  ldp      w2, w9, [x8, #0x18]
L1318  add      w9, w9, #1
L1319  cmp      w2, #1
L1320  stp      wzr, w9, [x8, #0x18]
L1321  b.lt     L1326
L1322  ldr      x0, [x8, #0x10]
L1323  mov      w1, wzr
L1324  mov      x3, xzr
L1325  bl       ext_00059
L1326  ldr      x8, [x19, #0x348]
L1327  str      x8, [x19, #0x350]
L1328  b        L1934
L1329  ldr      x0, [x19, #0x70]
L1330  cbz      x0, L2714
L1331  add      x8, sp, #1, lsl #12
L1332  mov      x1, xzr
L1333  str      x23, [sp, #0x38]
L1334  mov      x24, x20
L1335  bl       ActorEntity::get_Position
L1336  ldr      q0, [sp, #0x1000]
L1337  ldr      x8, [sp, #0x1010]
L1338  ldr      q1, [sp, #0xfe0]
L1339  ldr      x9, [sp, #0xff0]
L1340  ldr      x0, [x28]
L1341  str      q0, [sp, #0xe50]
L1342  str      x8, [sp, #0xe60]
L1343  str      q0, [sp, #0x1000]
L1344  str      x8, [sp, #0x1010]
L1345  str      q1, [sp, #0xe10]
L1346  str      x9, [sp, #0xe20]
L1347  ldr      w8, [x0, #0xe0]
L1348  cbnz     w8, L1350
L1349  bl       ext_00016
L1350  ldr      x8, [sp, #0x1010]
L1351  ldr      q0, [sp, #0x1000]
L1352  ldr      q1, [sp, #0xe10]
L1353  ldr      x9, [sp, #0xe20]
L1354  str      x8, [sp, #0x640]
L1355  add      x8, sp, #0xdf0
L1356  add      x0, sp, #0x630
L1357  add      x1, sp, #0x610
L1358  mov      x2, xzr
L1359  mov      x20, x26
L1360  str      x27, [sp, #0x20]
L1361  str      q0, [sp, #0x630]
L1362  str      q1, [sp, #0x610]
L1363  str      x9, [sp, #0x620]
L1364  bl       TSVector::op_Subtraction
L1365  ldr      x0, [x24]
L1366  ldr      x21, [sp, #0xe00]
L1367  ldr      x23, [sp, #0xdf0]
L1368  ldr      w8, [x0, #0xe0]
L1369  cbnz     w8, L1371
L1370  bl       ext_00016
L1371  mov      w0, wzr
L1372  mov      x1, xzr
L1373  bl       FP::op_Implicit
L1374  ldr      x27, [sp, #0xfb0]
L1375  ldr      x28, [sp, #0xfa0]
L1376  mov      x25, x0
L1377  mov      w0, wzr
L1378  mov      x1, xzr
L1379  bl       FP::op_Implicit
L1380  cbz      x20, L2714
L1381  mov      x26, x0
L1382  ldr      x0, [x20, #0x160]
L1383  mov      x1, x29
L1384  mov      x2, xzr
L1385  bl       FP::op_Multiply
L1386  mov      x2, x0
L1387  add      x8, sp, #0xdf0
L1388  add      x0, sp, #0x5f8
L1389  add      x1, sp, #0x5e0
L1390  mov      x3, xzr
L1391  str      x28, [sp, #0x5f8]
L1392  str      x27, [sp, #0x608]
L1393  str      x26, [sp, #0x600]
L1394  str      x23, [sp, #0x5e0]
L1395  str      x21, [sp, #0x5f0]
L1396  str      x25, [sp, #0x5e8]
L1397  bl       TSVector::RotateTowards
L1398  ldr      q0, [sp, #0xdf0]
L1399  ldr      x8, [sp, #0xe00]
L1400  mov      w0, wzr
L1401  mov      x1, xzr
L1402  str      q0, [sp, #0xfa0]
L1403  str      x8, [sp, #0xfb0]
L1404  bl       FP::op_Implicit
L1405  str      x0, [sp, #0xfa8]
L1406  ldr      x8, [sp, #0xfb0]
L1407  ldr      x23, [sp, #0x38]
L1408  ldr      q0, [sp, #0xfa0]
L1409  add      x0, sp, #0x5c0
L1410  str      x8, [sp, #0x5d0]
L1411  add      x8, sp, #0xdf0
L1412  mov      x1, x23
L1413  mov      x2, xzr
L1414  str      q0, [sp, #0x5c0]
L1415  bl       TSVector::op_Multiply
L1416  ldr      q0, [sp, #0xdf0]
L1417  ldr      x8, [sp, #0xe00]
L1418  mov      w9, #1
L1419  adrp     x28, ext_00001
L1420  str      q0, [sp, #0xfc0]
L1421  str      x8, [sp, #0xfd0]
L1422  strb     w9, [x19, #0x2ea]
L1423  ldr      x28, [x28, #0x688]
L1424  ldr      x27, [sp, #0x20]
L1425  mov      x20, x24
L1426  ldr      q0, [sp, #0xfe0]
L1427  ldr      x8, [sp, #0xff0]
L1428  ldr      q1, [sp, #0xfc0]
L1429  ldr      x9, [sp, #0xfd0]
L1430  ldr      x0, [x28]
L1431  str      q0, [sp, #0xe10]
L1432  str      x8, [sp, #0xe20]
L1433  str      q1, [sp, #0xdf0]
L1434  str      x9, [sp, #0xe00]
L1435  ldr      w8, [x0, #0xe0]
L1436  cbnz     w8, L1438
L1437  bl       ext_00016
L1438  ldr      x8, [sp, #0xe00]
L1439  ldr      q0, [sp, #0xdf0]
L1440  add      x0, sp, #0x580
L1441  mov      x1, x29
L1442  str      x8, [sp, #0x590]
L1443  add      x8, sp, #1, lsl #12
L1444  mov      x2, xzr
L1445  str      q0, [sp, #0x580]
L1446  bl       TSVector::op_Multiply
L1447  ldr      x8, [sp, #0x1010]
L1448  ldr      q0, [sp, #0x1000]
L1449  ldr      q1, [sp, #0xe10]
L1450  ldr      x9, [sp, #0xe20]
L1451  str      x8, [sp, #0x550]
L1452  add      x8, sp, #1, lsl #12
L1453  add      x0, sp, #0x560
L1454  add      x1, sp, #0x540
L1455  mov      x2, xzr
L1456  str      q0, [sp, #0x540]
L1457  str      q1, [sp, #0x560]
L1458  str      x9, [sp, #0x570]
L1459  bl       TSVector::op_Addition
L1460  ldr      q0, [sp, #0x1000]
L1461  ldr      x8, [sp, #0x1010]
L1462  add      x21, x19, #0x158
L1463  add      x2, sp, #1, lsl #12
L1464  str      q0, [sp, #0xfe0]
L1465  str      x8, [sp, #0xff0]
L1466  ldr      x8, [x21, #0x10]
L1467  ldr      q0, [x21]
L1468  add      x3, sp, #0xe78
L1469  add      x4, sp, #0xfe0
L1470  str      x8, [sp, #0x530]
L1471  str      q0, [sp, #0x520]
L1472  ldr      x8, [x19]
L1473  ldr      q0, [sp, #0x520]
L1474  ldr      x9, [sp, #0x530]
L1475  add      x5, sp, #0xfa0
L1476  ldr      x10, [x8, #0x218]
L1477  str      q0, [sp, #0x1000]
L1478  str      x9, [sp, #0x1010]
L1479  ldr      x7, [x8, #0x220]
L1480  mov      x0, x19
L1481  mov      x1, x22
L1482  mov      w6, wzr
L1483  blr      x10
L1484  tbz      w0, #0, L1575
L1485  ldrb     w8, [sp, #0xe78]
L1486  cbz      w8, L1523
L1487  ldr      x8, [sp, #0xfb0]
L1488  ldr      q0, [sp, #0xfa0]
L1489  add      x9, x19, #0x328
L1490  str      x8, [x9, #0x10]
L1491  str      q0, [x9]
L1492  strb     wzr, [x19, #0x1a0]
L1493  ldr      q0, [sp, #0xfa0]
L1494  ldr      x8, [sp, #0xfb0]
L1495  ldr      x0, [x28]
L1496  str      q0, [sp, #0x1000]
L1497  str      x8, [sp, #0x1010]
L1498  ldr      w8, [x0, #0xe0]
L1499  cbnz     w8, L1501
L1500  bl       ext_00016
L1501  mov      x0, x27
L1502  mov      x1, xzr
L1503  bl       TSVector::get_magnitude
L1504  ldr      x8, [sp, #0x1010]
L1505  ldr      q0, [sp, #0x1000]
L1506  mov      x1, x0
L1507  add      x0, sp, #0x500
L1508  str      x8, [sp, #0x510]
L1509  add      x8, sp, #0xe10
L1510  mov      x2, xzr
L1511  str      q0, [sp, #0x500]
L1512  bl       TSVector::op_Multiply
L1513  ldr      q0, [sp, #0xe10]
L1514  ldr      x8, [sp, #0xe20]
L1515  ldr      q1, [sp, #0xfe0]
L1516  ldr      x9, [sp, #0xff0]
L1517  mov      w10, #1
L1518  str      q0, [sp, #0xfc0]
L1519  str      x8, [sp, #0xfd0]
L1520  str      x9, [x19, #0x180]
L1521  str      q1, [x19, #0x170]
L1522  strb     w10, [x19, #0x2ea]
L1523  ldr      x8, [sp, #0xff0]
L1524  ldr      q0, [sp, #0xfe0]
L1525  add      x1, sp, #0x4e0
L1526  mov      x0, x19
L1527  str      x8, [x21, #0x10]
L1528  str      q0, [x21]
L1529  ldr      q0, [sp, #0xfe0]
L1530  ldr      x8, [sp, #0xff0]
L1531  mov      x24, x23
L1532  str      q0, [sp, #0x4e0]
L1533  str      x8, [sp, #0x4f0]
L1534  bl       FlyBullet::SetPosition
L1535  ldr      q0, [sp, #0xfa0]
L1536  ldr      x8, [sp, #0xfb0]
L1537  add      x1, sp, #0x4c0
L1538  mov      x0, x19
L1539  str      q0, [sp, #0x4c0]
L1540  str      x8, [sp, #0x4d0]
L1541  bl       FlyBullet::ChangeFlyForward
L1542  ldr      x8, [sp, #0xfb0]
L1543  ldr      q0, [sp, #0xfa0]
L1544  ldr      x0, [x28]
L1545  str      x8, [sp, #0x1010]
L1546  str      q0, [sp, #0x1000]
L1547  ldr      w8, [x0, #0xe0]
L1548  ldr      x25, [x19, #0x318]
L1549  cbnz     w8, L1551
L1550  bl       ext_00016
L1551  ldr      x8, [sp, #0x1010]
L1552  ldr      q0, [sp, #0x1000]
L1553  add      x0, sp, #0x4a0
L1554  mov      x1, x25
L1555  str      x8, [sp, #0x4b0]
L1556  add      x8, sp, #0xe10
L1557  mov      x2, xzr
L1558  str      q0, [sp, #0x4a0]
L1559  bl       TSVector::op_Multiply
L1560  ldrb     w8, [x19, #0x1c8]
L1561  ldr      x21, [sp, #0xe20]
L1562  ldr      x23, [sp, #0xe10]
L1563  cbz      w8, L1580
L1564  ldr      x0, [x20]
L1565  ldr      w8, [x0, #0xe0]
L1566  cbnz     w8, L1568
L1567  bl       ext_00016
L1568  mov      w0, wzr
L1569  mov      x1, xzr
L1570  bl       FP::op_Implicit
L1571  mov      x25, x0
L1572  mov      w8, #1
L1573  strb     w8, [x19, #0x2ea]
L1574  b        L1581
L1575  ldrb     w8, [x19, #0x2d4]
L1576  cbnz     w8, L1638
L1577  b        L1023
L1578  mov      w24, #1
L1579  b        L1075
L1580  ldr      x25, [sp, #0xe18]
L1581  ldr      q0, [sp, #0xfc0]
L1582  ldr      x8, [sp, #0xfd0]
L1583  ldr      x0, [x28]
L1584  str      q0, [sp, #0x1000]
L1585  str      x8, [sp, #0x1010]
L1586  ldr      w8, [x0, #0xe0]
L1587  cbnz     w8, L1589
L1588  bl       ext_00016
L1589  add      x8, sp, #0xe10
L1590  add      x0, sp, #0x488
L1591  mov      x1, x29
L1592  mov      x2, xzr
L1593  str      x23, [sp, #0x488]
L1594  str      x21, [sp, #0x498]
L1595  str      x25, [sp, #0x490]
L1596  bl       TSVector::op_Multiply
L1597  ldr      x8, [sp, #0xe20]
L1598  ldr      q0, [sp, #0xe10]
L1599  ldr      q1, [sp, #0x1000]
L1600  ldr      x9, [sp, #0x1010]
L1601  str      x8, [sp, #0x460]
L1602  add      x8, sp, #0xdf0
L1603  add      x0, sp, #0x470
L1604  add      x1, sp, #0x450
L1605  mov      x2, xzr
L1606  str      q0, [sp, #0x450]
L1607  str      q1, [sp, #0x470]
L1608  str      x9, [sp, #0x480]
L1609  bl       TSVector::op_Addition
L1610  ldr      x8, [sp, #0xe00]
L1611  ldr      q0, [sp, #0xdf0]
L1612  str      x8, [sp, #0xe20]
L1613  str      q0, [sp, #0xe10]
L1614  str      x8, [x27, #0x10]
L1615  str      q0, [x27]
L1616  ldr      x0, [x20]
L1617  ldr      x25, [x19, #0x1d8]
L1618  ldr      w8, [x0, #0xe0]
L1619  cbnz     w8, L1621
L1620  bl       ext_00016
L1621  mov      x0, x24
L1622  mov      x1, x29
L1623  mov      x2, xzr
L1624  bl       FP::op_Multiply
L1625  mov      x1, x0
L1626  mov      x0, x25
L1627  mov      x2, xzr
L1628  bl       FP::op_Addition
L1629  str      x0, [x19, #0x1d8]
L1630  mov      x0, x19
L1631  bl       FlyBullet::FlyToTargetDis
L1632  adrp     x21, ext_00001
L1633  ldr      x21, [x21, #0xaa0]
L1634  add      x23, sp, #0x278
L1635  tbz      w0, #0, L1934
L1636  ldrb     w8, [x19, #0x2d4]
L1637  cbz      w8, L2277
L1638  ldr      x8, [x19, #0x10]
L1639  mov      w9, #1
L1640  strb     w9, [x19, #0x2e8]
L1641  strb     w9, [x19, #0x2ea]
L1642  cbz      x8, L2714
L1643  ldr      x9, [x8, #0x20]
L1644  ldr      x8, [x19, #0xb8]
L1645  str      x9, [x19, #0x2e0]
L1646  cbz      x8, L2714
L1647  ldp      w2, w9, [x8, #0x18]
L1648  add      w9, w9, #1
L1649  cmp      w2, #1
L1650  stp      wzr, w9, [x8, #0x18]
L1651  b.lt     L1656
L1652  ldr      x0, [x8, #0x10]
L1653  mov      w1, wzr
L1654  mov      x3, xzr
L1655  bl       ext_00059
L1656  mov      w1, #0x424
L1657  mov      w3, #1
L1658  mov      x0, x19
L1659  mov      x2, xzr
L1660  mov      w4, wzr
L1661  mov      x5, xzr
L1662  mov      w21, #1
L1663  bl       Entity::SendVisualEvent
L1664  b        L0359
L1665  add      x8, x8, #0x128
L1666  ldr      x0, [x20]
L1667  ldr      x24, [x8]
L1668  ldr      w9, [x0, #0xe0]
L1669  cbnz     w9, L1671
L1670  bl       ext_00016
L1671  mov      x0, x24
L1672  mov      x1, x29
L1673  mov      x2, xzr
L1674  bl       FP::op_Multiply
L1675  ldr      x8, [x19, #0xd0]
L1676  cbz      x8, L2714
L1677  ldr      x8, [x8, #0x60]
L1678  cbz      x8, L2714
L1679  ldr      x9, [x8, #0x90]
L1680  ldr      q0, [x8, #0x80]
L1681  adrp     x21, ext_00241
L1682  mov      x24, x0
L1683  str      x9, [sp, #0xe90]
L1684  str      q0, [sp, #0xe80]
L1685  ldr      w8, [x19, #0x508]
L1686  ldr      x21, [x21, #0x828]
L1687  cmp      w8, #2
L1688  b.eq     L1773
L1689  cmp      w8, #1
L1690  b.ne     L0358
L1691  cbz      x25, L2714
L1692  ldr      x8, [x25, #0x30]
L1693  cbz      x8, L2714
L1694  ldur     q0, [x8, #0x38]
L1695  ldr      x8, [x8, #0x48]
L1696  ldr      q1, [sp, #0xe80]
L1697  ldr      x9, [sp, #0xe90]
L1698  ldr      x0, [x28]
L1699  str      x8, [sp, #0x1010]
L1700  str      q0, [sp, #0x1000]
L1701  str      q1, [sp, #0xe10]
L1702  str      x9, [sp, #0xe20]
L1703  ldr      w8, [x0, #0xe0]
L1704  cbnz     w8, L1706
L1705  bl       ext_00016
L1706  ldr      x8, [sp, #0x1010]
L1707  ldr      q0, [sp, #0x1000]
L1708  ldr      q1, [sp, #0xe10]
L1709  ldr      x9, [sp, #0xe20]
L1710  str      x8, [sp, #0x8c0]
L1711  add      x8, sp, #0xdd0
L1712  add      x0, sp, #0x8b0
L1713  add      x1, sp, #0x890
L1714  mov      x2, xzr
L1715  str      q0, [sp, #0x8b0]
L1716  str      q1, [sp, #0x890]
L1717  str      x9, [sp, #0x8a0]
L1718  bl       TSVector::op_Addition
L1719  ldr      q0, [sp, #0xdd0]
L1720  ldr      x8, [sp, #0xde0]
L1721  ldr      q1, [sp, #0xfe0]
L1722  ldr      x9, [sp, #0xff0]
L1723  ldr      x0, [x21]
L1724  str      q0, [sp, #0xdf0]
L1725  str      x8, [sp, #0xe00]
L1726  str      q1, [sp, #0xdd0]
L1727  str      x9, [sp, #0xde0]
L1728  ldr      w8, [x0, #0xe0]
L1729  cbnz     w8, L1731
L1730  bl       ext_00016
L1731  ldr      x8, [sp, #0xe00]
L1732  ldr      q0, [sp, #0xdf0]
L1733  ldr      q1, [sp, #0xdd0]
L1734  ldr      x9, [sp, #0xde0]
L1735  str      x8, [sp, #0x860]
L1736  add      x8, sp, #0x870
L1737  add      x0, sp, #0x850
L1738  add      x1, sp, #0x830
L1739  str      q0, [sp, #0x850]
L1740  str      q1, [sp, #0x830]
L1741  str      x9, [sp, #0x840]
L1742  bl       MoveUtil::GetXZForward
L1743  ldr      q0, [sp, #0x870]
L1744  ldr      x8, [sp, #0x880]
L1745  add      x0, sp, #0xea0
L1746  mov      x1, xzr
L1747  str      q0, [sp, #0xea0]
L1748  str      x8, [sp, #0xeb0]
L1749  bl       TSVector::get_magnitude
L1750  ldr      x8, [x25, #0x190]
L1751  cbz      x8, L2714
L1752  mov      x25, x0
L1753  ldr      x0, [x20]
L1754  ldr      x26, [x8, #0x18]
L1755  ldr      w9, [x0, #0xe0]
L1756  cbnz     w9, L1758
L1757  bl       ext_00016
L1758  mov      x0, x26
L1759  mov      x1, x24
L1760  mov      x2, xzr
L1761  bl       FP::op_Addition
L1762  mov      x1, x0
L1763  mov      x0, x25
L1764  mov      x2, xzr
L1765  bl       FP::op_LessThanOrEqual
L1766  tbz      w0, #0, L1846
L1767  ldr      q0, [sp, #0xfa0]
L1768  ldr      x8, [sp, #0xfb0]
L1769  add      x1, sp, #0x810
L1770  str      q0, [sp, #0x810]
L1771  str      x8, [sp, #0x820]
L1772  b        L0956
L1773  ldr      q0, [x19, #0x4f0]
L1774  ldr      x8, [x19, #0x500]
L1775  ldr      q1, [sp, #0xe80]
L1776  ldr      x9, [sp, #0xe90]
L1777  ldr      x0, [x28]
L1778  str      x8, [sp, #0x1010]
L1779  str      q0, [sp, #0x1000]
L1780  str      q1, [sp, #0xe10]
L1781  str      x9, [sp, #0xe20]
L1782  ldr      w8, [x0, #0xe0]
L1783  cbnz     w8, L1785
L1784  bl       ext_00016
L1785  ldr      x8, [sp, #0x1010]
L1786  ldr      q0, [sp, #0x1000]
L1787  ldr      q1, [sp, #0xe10]
L1788  ldr      x9, [sp, #0xe20]
L1789  str      x8, [sp, #0x800]
L1790  add      x8, sp, #0xdd0
L1791  add      x0, sp, #0x7f0
L1792  add      x1, sp, #0x7d0
L1793  mov      x2, xzr
L1794  str      q0, [sp, #0x7f0]
L1795  str      q1, [sp, #0x7d0]
L1796  str      x9, [sp, #0x7e0]
L1797  bl       TSVector::op_Addition
L1798  ldr      q0, [sp, #0xdd0]
L1799  ldr      x8, [sp, #0xde0]
L1800  ldr      q1, [sp, #0xfe0]
L1801  ldr      x9, [sp, #0xff0]
L1802  ldr      x0, [x21]
L1803  str      q0, [sp, #0xdf0]
L1804  str      x8, [sp, #0xe00]
L1805  str      q1, [sp, #0xdd0]
L1806  str      x9, [sp, #0xde0]
L1807  ldr      w8, [x0, #0xe0]
L1808  cbnz     w8, L1810
L1809  bl       ext_00016
L1810  ldr      x8, [sp, #0xe00]
L1811  ldr      q0, [sp, #0xdf0]
L1812  ldr      q1, [sp, #0xdd0]
L1813  ldr      x9, [sp, #0xde0]
L1814  str      x8, [sp, #0x7c0]
L1815  add      x8, sp, #0x870
L1816  add      x0, sp, #0x7b0
L1817  add      x1, sp, #0x790
L1818  str      q0, [sp, #0x7b0]
L1819  str      q1, [sp, #0x790]
L1820  str      x9, [sp, #0x7a0]
L1821  bl       MoveUtil::GetXZForward
L1822  ldr      q0, [sp, #0x870]
L1823  ldr      x8, [sp, #0x880]
L1824  add      x0, sp, #0xea0
L1825  mov      x1, xzr
L1826  str      q0, [sp, #0xea0]
L1827  str      x8, [sp, #0xeb0]
L1828  bl       TSVector::get_magnitude
L1829  ldr      x8, [x20]
L1830  mov      x25, x0
L1831  ldr      w9, [x8, #0xe0]
L1832  cbnz     w9, L1835
L1833  mov      x0, x8
L1834  bl       ext_00016
L1835  mov      x0, x25
L1836  mov      x1, x24
L1837  mov      x2, xzr
L1838  bl       FP::op_LessThanOrEqual
L1839  tbz      w0, #0, L1846
L1840  ldr      q0, [sp, #0xfa0]
L1841  ldr      x8, [sp, #0xfb0]
L1842  add      x1, sp, #0x770
L1843  str      q0, [sp, #0x770]
L1844  str      x8, [sp, #0x780]
L1845  b        L0956
L1846  ldr      x0, [x28]
L1847  ldr      w8, [x0, #0xe0]
L1848  cbnz     w8, L1850
L1849  bl       ext_00016
L1850  add      x0, sp, #0xea0
L1851  mov      x1, xzr
L1852  bl       TSVector::get_magnitude
L1853  ldr      x8, [sp, #0xeb0]
L1854  ldr      q0, [sp, #0xea0]
L1855  mov      x1, x0
L1856  add      x0, sp, #0x750
L1857  str      x8, [sp, #0x760]
L1858  add      x8, sp, #1, lsl #12
L1859  mov      x2, xzr
L1860  str      q0, [sp, #0x750]
L1861  bl       TSVector::op_Division
L1862  ldr      x8, [sp, #0x1010]
L1863  ldr      q0, [sp, #0x1000]
L1864  ldr      q1, [sp, #0xfe0]
L1865  ldr      x9, [sp, #0xff0]
L1866  str      x8, [sp, #0xfb0]
L1867  str      x8, [sp, #0x740]
L1868  add      x8, sp, #1, lsl #12
L1869  add      x0, sp, #0x730
L1870  mov      x1, x24
L1871  mov      x2, xzr
L1872  str      q0, [sp, #0xfa0]
L1873  str      q1, [sp, #0xe10]
L1874  str      x9, [sp, #0xe20]
L1875  str      q0, [sp, #0x730]
L1876  bl       TSVector::op_Multiply
L1877  ldr      x8, [sp, #0x1010]
L1878  ldr      q0, [sp, #0x1000]
L1879  ldr      q1, [sp, #0xe10]
L1880  ldr      x9, [sp, #0xe20]
L1881  str      x8, [sp, #0x700]
L1882  add      x8, sp, #1, lsl #12
L1883  add      x0, sp, #0x710
L1884  add      x1, sp, #0x6f0
L1885  mov      x2, xzr
L1886  str      q0, [sp, #0x6f0]
L1887  str      q1, [sp, #0x710]
L1888  str      x9, [sp, #0x720]
L1889  bl       TSVector::op_Addition
L1890  ldr      q0, [sp, #0x1000]
L1891  ldr      x8, [sp, #0x1010]
L1892  add      x21, x19, #0x158
L1893  add      x2, sp, #1, lsl #12
L1894  str      q0, [sp, #0xfe0]
L1895  str      x8, [sp, #0xff0]
L1896  ldr      x8, [x21, #0x10]
L1897  ldr      q0, [x21]
L1898  add      x3, sp, #0xe7c
L1899  add      x4, sp, #0xfe0
L1900  str      x8, [sp, #0x6e0]
L1901  str      q0, [sp, #0x6d0]
L1902  ldr      x8, [x19]
L1903  ldr      q0, [sp, #0x6d0]
L1904  ldr      x9, [sp, #0x6e0]
L1905  add      x5, sp, #0xfa0
L1906  ldr      x10, [x8, #0x218]
L1907  str      q0, [sp, #0x1000]
L1908  str      x9, [sp, #0x1010]
L1909  ldr      x7, [x8, #0x220]
L1910  mov      w6, #1
L1911  mov      x0, x19
L1912  mov      x1, x22
L1913  blr      x10
L1914  ldr      q0, [sp, #0xfe0]
L1915  ldr      x8, [sp, #0xff0]
L1916  add      x1, sp, #0x6b0
L1917  mov      x0, x19
L1918  str      q0, [x21]
L1919  str      x8, [x21, #0x10]
L1920  ldr      q0, [sp, #0xfe0]
L1921  ldr      x8, [sp, #0xff0]
L1922  str      q0, [sp, #0x6b0]
L1923  str      x8, [sp, #0x6c0]
L1924  bl       FlyBullet::SetPosition
L1925  ldr      q0, [sp, #0xfa0]
L1926  ldr      x8, [sp, #0xfb0]
L1927  add      x1, sp, #0x690
L1928  mov      x0, x19
L1929  str      q0, [sp, #0x690]
L1930  str      x8, [sp, #0x6a0]
L1931  bl       FlyBullet::ChangeFlyForward
L1932  adrp     x21, ext_00001
L1933  ldr      x21, [x21, #0xaa0]
L1934  ldr      x8, [x19, #0xd8]
L1935  cbz      x8, L2714
L1936  ldrb     w9, [x8, #0x200]
L1937  cbz      w9, L1995
L1938  ldr      x0, [x20]
L1939  ldr      x24, [x8, #0x208]
L1940  ldr      w9, [x0, #0xe0]
L1941  cbnz     w9, L1944
L1942  bl       ext_00016
L1943  ldr      x0, [x20]
L1944  ldr      x8, [x0, #0xb8]
L1945  mov      x0, x24
L1946  mov      x2, xzr
L1947  ldr      x1, [x8, #0x30]
L1948  bl       FP::op_GreaterThan
L1949  tbz      w0, #0, L1995
L1950  ldr      x8, [x19, #0xd8]
L1951  cbz      x8, L2714
L1952  ldr      x0, [x20]
L1953  ldr      x24, [x8, #0x208]
L1954  ldr      x25, [x19, #0x468]
L1955  ldr      w8, [x0, #0xe0]
L1956  cbnz     w8, L1958
L1957  bl       ext_00016
L1958  mov      x0, x24
L1959  mov      x1, x25
L1960  mov      x2, xzr
L1961  bl       FP::op_GreaterThan
L1962  tbz      w0, #0, L1974
L1963  ldr      x0, [x20]
L1964  ldr      x24, [x19, #0x468]
L1965  ldr      w8, [x0, #0xe0]
L1966  cbnz     w8, L1968
L1967  bl       ext_00016
L1968  mov      x0, x24
L1969  mov      x1, x29
L1970  mov      x2, xzr
L1971  bl       FP::op_Addition
L1972  str      x0, [x19, #0x468]
L1973  b        L1995
L1974  ldr      x0, [x20]
L1975  ldr      w8, [x0, #0xe0]
L1976  cbnz     w8, L1979
L1977  bl       ext_00016
L1978  ldr      x0, [x20]
L1979  ldr      x8, [x0, #0xb8]
L1980  ldr      x8, [x8, #0x30]
L1981  str      x8, [x19, #0x468]
L1982  ldr      q0, [sp, #0xfa0]
L1983  ldr      x8, [sp, #0xfb0]
L1984  str      q0, [sp, #0x1000]
L1985  str      x8, [sp, #0x1010]
L1986  ldr      x8, [x19, #0xd8]
L1987  cbz      x8, L2714
L1988  ldr      q0, [sp, #0x1000]
L1989  ldr      x8, [sp, #0x1010]
L1990  add      x1, sp, #0x410
L1991  mov      x0, x19
L1992  str      q0, [sp, #0x410]
L1993  str      x8, [sp, #0x420]
L1994  bl       FlyBullet::TriggerHitSceneEvent
L1995  ldrb     w8, [x19, #0x361]
L1996  cbz      w8, L2014
L1997  ldr      x24, [x19, #0x368]
L1998  mov      x0, x19
L1999  mov      x1, x29
L2000  bl       FlyBullet::SetScale
L2001  cbz      x24, L2714
L2002  ldr      w4, [x19, #0x64]
L2003  ldur     x3, [x19, #0x5c]
L2004  ldr      w2, [x19, #0x54]
L2005  mov      x0, x24
L2006  mov      x1, x22
L2007  mov      x5, xzr
L2008  bl       ShootPointDamageFunc::TryFire
L2009  tbnz     w0, #0, L2014
L2010  mov      x0, x24
L2011  mov      x1, xzr
L2012  bl       ShootPointDamageFunc::Destroy
L2013  strb     wzr, [x19, #0x361]
L2014  ldr      w8, [x19, #0x398]
L2015  cbz      w8, L0213
L2016  adrp     x26, ext_00001
L2017  ldr      x26, [x26, #0x778]
L2018  ldr      x22, [sp, #0xff0]
L2019  ldr      x24, [sp, #0xfe0]
L2020  add      x25, x19, #0x378
L2021  ldr      x0, [x26]
L2022  ldr      w8, [x0, #0xe0]
L2023  cbnz     w8, L2025
L2024  bl       ext_00016
L2025  mov      x0, x25
L2026  mov      x1, x24
L2027  mov      x2, x22
L2028  mov      x3, xzr
L2029  bl       TSVector2::Set
L2030  ldr      x0, [x19, #0x68]
L2031  cbz      x0, L2714
L2032  add      x8, sp, #1, lsl #12
L2033  mov      x1, xzr
L2034  bl       ActorEntity::get_Position
L2035  ldr      x0, [x19, #0x68]
L2036  cbz      x0, L2714
L2037  ldr      x22, [sp, #0x1000]
L2038  add      x8, sp, #1, lsl #12
L2039  mov      x1, xzr
L2040  add      x24, x19, #0x388
L2041  bl       ActorEntity::get_Position
L2042  ldr      x2, [sp, #0x1010]
L2043  mov      x0, x24
L2044  mov      x1, x22
L2045  mov      x3, xzr
L2046  bl       TSVector2::Set
L2047  ldr      w8, [x19, #0x398]
L2048  cmp      w8, #2
L2049  b.eq     L2062
L2050  cmp      w8, #1
L2051  b.ne     L0213
L2052  ldr      x8, [x19, #0x10]
L2053  cbz      x8, L2714
L2054  ldr      x0, [x8, #0x78]
L2055  cbz      x0, L2714
L2056  ldr      x2, [x19, #0x380]
L2057  ldr      x1, [x19, #0x378]
L2058  mov      x3, xzr
L2059  bl       BattleLevelLogic::IsBulletInView
L2060  tbnz     w0, #0, L0213
L2061  b        L0358
L2062  ldr      q0, [sp, #0xfe0]
L2063  ldr      x8, [sp, #0xff0]
L2064  ldr      q1, [sp, #0xfc0]
L2065  ldr      x9, [sp, #0xfd0]
L2066  ldr      x0, [x28]
L2067  str      q0, [sp, #0x1000]
L2068  str      x8, [sp, #0x1010]
L2069  str      q1, [sp, #0xe10]
L2070  str      x9, [sp, #0xe20]
L2071  ldr      w8, [x0, #0xe0]
L2072  cbnz     w8, L2074
L2073  bl       ext_00016
L2074  ldr      x8, [sp, #0xe20]
L2075  ldr      q0, [sp, #0xe10]
L2076  add      x0, sp, #0x3f0
L2077  mov      x1, x29
L2078  str      x8, [sp, #0x400]
L2079  add      x8, sp, #0xdf0
L2080  mov      x2, xzr
L2081  str      q0, [sp, #0x3f0]
L2082  bl       TSVector::op_Multiply
L2083  ldr      x8, [sp, #0xe00]
L2084  ldr      q0, [sp, #0xdf0]
L2085  ldr      q1, [sp, #0x1000]
L2086  ldr      x9, [sp, #0x1010]
L2087  str      x8, [sp, #0x3c0]
L2088  add      x8, sp, #0xdf0
L2089  add      x0, sp, #0x3d0
L2090  add      x1, sp, #0x3b0
L2091  mov      x2, xzr
L2092  str      q0, [sp, #0x3b0]
L2093  str      q1, [sp, #0x3d0]
L2094  str      x9, [sp, #0x3e0]
L2095  bl       TSVector::op_Addition
L2096  ldr      x0, [x26]
L2097  ldr      x22, [sp, #0xe00]
L2098  ldr      x24, [sp, #0xdf0]
L2099  ldr      w8, [x0, #0xe0]
L2100  cbnz     w8, L2102
L2101  bl       ext_00016
L2102  add      x0, sp, #0xe40
L2103  mov      x1, x24
L2104  mov      x2, x22
L2105  mov      x3, xzr
L2106  bl       TSVector2::.ctor
L2107  ldr      x8, [x19, #0x10]
L2108  cbz      x8, L2714
L2109  ldr      x0, [x8, #0x78]
L2110  cbz      x0, L2714
L2111  ldr      x2, [sp, #0xe48]
L2112  ldr      x1, [sp, #0xe40]
L2113  mov      x3, xzr
L2114  bl       BattleLevelLogic::IsBulletInView
L2115  tbnz     w0, #0, L0213
L2116  ldr      w8, [x19, #0x3a0]
L2117  ldr      w9, [x19, #0x39c]
L2118  add      w8, w8, #1
L2119  cmp      w8, w9
L2120  str      w8, [x19, #0x3a0]
L2121  b.le     L2125
L2122  mov      x0, x19
L2123  bl       FlyBullet::ReturnOnReboundEnd
L2124  b        L1025
L2125  ldr      x0, [x19, #0x68]
L2126  cbz      x0, L2714
L2127  add      x8, sp, #1, lsl #12
L2128  mov      x1, xzr
L2129  bl       ActorEntity::get_Forward
L2130  ldr      x0, [x20]
L2131  ldr      x22, [sp, #0x1000]
L2132  ldr      w8, [x0, #0xe0]
L2133  cbnz     w8, L2135
L2134  bl       ext_00016
L2135  mov      w0, wzr
L2136  mov      x1, xzr
L2137  bl       FP::op_Implicit
L2138  mov      x1, x0
L2139  mov      x0, x22
L2140  mov      x2, xzr
L2141  bl       FP::op_Inequality
L2142  tbz      w0, #0, L2215
L2143  ldr      x0, [x19, #0x68]
L2144  cbz      x0, L2714
L2145  add      x8, sp, #1, lsl #12
L2146  mov      x1, xzr
L2147  bl       ActorEntity::get_Forward
L2148  ldr      x0, [x21]
L2149  ldr      x22, [sp, #0x1010]
L2150  ldr      w8, [x0, #0xe0]
L2151  cbnz     w8, L2153
L2152  bl       ext_00016
L2153  mov      x0, x22
L2154  mov      x1, xzr
L2155  bl       TSMath::Abs
L2156  ldr      x9, [x19, #0x68]
L2157  cbz      x9, L2714
L2158  mov      x22, x0
L2159  add      x8, sp, #1, lsl #12
L2160  mov      x0, x9
L2161  mov      x1, xzr
L2162  bl       ActorEntity::get_Forward
L2163  ldr      x0, [sp, #0x1000]
L2164  mov      x1, xzr
L2165  bl       TSMath::Abs
L2166  ldr      x8, [x20]
L2167  mov      x24, x0
L2168  ldr      w9, [x8, #0xe0]
L2169  cbnz     w9, L2172
L2170  mov      x0, x8
L2171  bl       ext_00016
L2172  mov      x0, x22
L2173  mov      x1, x24
L2174  mov      x2, xzr
L2175  bl       FP::op_Subtraction
L2176  mov      x1, xzr
L2177  bl       TSMath::Abs
L2178  ldr      x8, [x20]
L2179  mov      x2, xzr
L2180  ldr      x8, [x8, #0xb8]
L2181  ldr      x1, [x8, #0x68]
L2182  bl       FP::op_LessThanOrEqual
L2183  tbz      w0, #0, L2215
L2184  ldr      q0, [sp, #0xfa0]
L2185  ldr      x8, [sp, #0xfb0]
L2186  ldr      x0, [x20]
L2187  str      q0, [sp, #0x1000]
L2188  str      x8, [sp, #0x1010]
L2189  ldr      w8, [x0, #0xe0]
L2190  cbnz     w8, L2192
L2191  bl       ext_00016
L2192  mov      w0, #-1
L2193  mov      x1, xzr
L2194  bl       FP::op_Implicit
L2195  ldr      x8, [x28]
L2196  mov      x22, x0
L2197  ldr      w9, [x8, #0xe0]
L2198  cbnz     w9, L2201
L2199  mov      x0, x8
L2200  bl       ext_00016
L2201  ldr      x8, [sp, #0x1010]
L2202  ldr      q0, [sp, #0x1000]
L2203  add      x0, sp, #0x390
L2204  mov      x1, x22
L2205  str      x8, [sp, #0x3a0]
L2206  add      x8, sp, #0xe10
L2207  mov      x2, xzr
L2208  str      q0, [sp, #0x390]
L2209  bl       TSVector::op_Multiply
L2210  ldr      q0, [sp, #0xe10]
L2211  ldr      x8, [sp, #0xe20]
L2212  str      q0, [sp, #0xfa0]
L2213  str      x8, [sp, #0xfb0]
L2214  b        L2429
L2215  ldr      x8, [x19, #0x10]
L2216  cbz      x8, L2714
L2217  ldr      x0, [x8, #0x78]
L2218  cbz      x0, L2714
L2219  ldr      x4, [sp, #0xe48]
L2220  ldr      x3, [sp, #0xe40]
L2221  ldr      x2, [x19, #0x380]
L2222  ldr      x1, [x19, #0x378]
L2223  add      x5, sp, #0xe28
L2224  mov      x6, xzr
L2225  bl       BattleLevelLogic::GetIntersectionPoint
L2226  ldr      x8, [sp, #0xe38]
L2227  ldr      q0, [x23, #0xbb0]
L2228  ldr      x0, [x28]
L2229  str      x8, [sp, #0x1010]
L2230  str      q0, [sp, #0x1000]
L2231  ldr      w8, [x0, #0xe0]
L2232  cbnz     w8, L2235
L2233  bl       ext_00016
L2234  ldr      x0, [x28]
L2235  ldr      x8, [x0, #0xb8]
L2236  ldr      q0, [sp, #0x1000]
L2237  add      x0, sp, #0x370
L2238  add      x1, sp, #0x350
L2239  ldr      x9, [x8, #0x48]
L2240  ldur     q1, [x8, #0x38]
L2241  ldr      x8, [sp, #0x1010]
L2242  mov      x2, xzr
L2243  str      q0, [sp, #0x370]
L2244  str      x9, [sp, #0x360]
L2245  str      q1, [sp, #0x350]
L2246  str      x8, [sp, #0x380]
L2247  bl       TSVector::op_Equality
L2248  tbz      w0, #0, L2283
L2249  ldr      q0, [sp, #0xfa0]
L2250  ldr      x8, [sp, #0xfb0]
L2251  ldr      x0, [x20]
L2252  str      q0, [sp, #0x1000]
L2253  str      x8, [sp, #0x1010]
L2254  ldr      w8, [x0, #0xe0]
L2255  cbnz     w8, L2257
L2256  bl       ext_00016
L2257  mov      w0, #-1
L2258  mov      x1, xzr
L2259  bl       FP::op_Implicit
L2260  ldr      x8, [x28]
L2261  mov      x22, x0
L2262  ldr      w9, [x8, #0xe0]
L2263  cbnz     w9, L2266
L2264  mov      x0, x8
L2265  bl       ext_00016
L2266  ldr      x8, [sp, #0x1010]
L2267  ldr      q0, [sp, #0x1000]
L2268  add      x0, sp, #0x330
L2269  mov      x1, x22
L2270  str      x8, [sp, #0x340]
L2271  add      x8, sp, #0xe10
L2272  mov      x2, xzr
L2273  add      x21, sp, #0xe10
L2274  str      q0, [sp, #0x330]
L2275  bl       TSVector::op_Multiply
L2276  b        L2317
L2277  ldr      q0, [sp, #0xfa0]
L2278  ldr      x8, [sp, #0xfb0]
L2279  add      x1, sp, #0x430
L2280  str      q0, [sp, #0x430]
L2281  str      x8, [sp, #0x440]
L2282  b        L1021
L2283  ldr      q0, [sp, #0xfa0]
L2284  ldr      x8, [sp, #0xfb0]
L2285  ldr      x0, [x28]
L2286  str      q0, [sp, #0x1000]
L2287  str      x8, [sp, #0x1010]
L2288  ldr      w8, [x0, #0xe0]
L2289  cbnz     w8, L2291
L2290  bl       ext_00016
L2291  add      x8, sp, #0xe10
L2292  add      x0, sp, #0xe28
L2293  mov      x1, xzr
L2294  bl       TSVector::get_normalized
L2295  ldr      x8, [sp, #0xe20]
L2296  ldr      q0, [sp, #0xe10]
L2297  ldr      q1, [sp, #0x1000]
L2298  ldr      x9, [sp, #0x1010]
L2299  str      x8, [sp, #0x300]
L2300  add      x8, sp, #0xe10
L2301  add      x0, sp, #0x310
L2302  add      x1, sp, #0x2f0
L2303  mov      x2, xzr
L2304  str      q0, [sp, #0x2f0]
L2305  str      q1, [sp, #0x310]
L2306  str      x9, [sp, #0x320]
L2307  bl       TSVector::Reflect
L2308  ldr      x8, [sp, #0xe20]
L2309  ldr      q0, [sp, #0xe10]
L2310  add      x0, sp, #0xee0
L2311  mov      x1, xzr
L2312  str      x8, [sp, #0xef0]
L2313  add      x8, sp, #0xe10
L2314  str      q0, [sp, #0xee0]
L2315  add      x21, sp, #0xe10
L2316  bl       TSVector::get_normalized
L2317  ldr      x8, [x21, #0x10]
L2318  ldr      q0, [x21]
L2319  str      x8, [sp, #0xfb0]
L2320  str      q0, [sp, #0xfa0]
L2321  ldr      x8, [x19, #0xd0]
L2322  cbz      x8, L2714
L2323  ldr      x8, [x8, #0x60]
L2324  cbz      x8, L2714
L2325  ldrb     w9, [x8, #0x1d9]
L2326  cbz      w9, L2341
L2327  ldr      x0, [x20]
L2328  ldr      x22, [x8, #0x1e0]
L2329  ldr      w9, [x0, #0xe0]
L2330  cbnz     w9, L2333
L2331  bl       ext_00016
L2332  ldr      x0, [x20]
L2333  ldr      x8, [x0, #0xb8]
L2334  mov      x0, x22
L2335  mov      x2, xzr
L2336  ldr      x1, [x8, #0x30]
L2337  bl       FP::op_Inequality
L2338  tbz      w0, #0, L2341
L2339  ldrb     w8, [x19, #0x470]
L2340  cbz      w8, L2547
L2341  ldr      x9, [x19, #0xd0]
L2342  cbz      x9, L2714
L2343  ldr      x8, [x9, #0x60]
L2344  add      x25, sp, #0x278
L2345  cbz      x8, L2714
L2346  ldr      x21, [x9, #0x70]
L2347  ldr      q0, [sp, #0xfa0]
L2348  ldr      x9, [sp, #0xfb0]
L2349  ldr      x22, [x19, #0x80]
L2350  ldr      w23, [x19, #0x4c]
L2351  ldrb     w24, [x8, #0x1d8]
L2352  str      q0, [sp, #0x1000]
L2353  str      x9, [sp, #0x1010]
L2354  ldr      x8, [x19, #0x30]
L2355  cbz      x8, L2714
L2356  ldr      x9, [x8, #0x48]
L2357  ldur     q0, [x8, #0x38]
L2358  ldr      x0, [x28]
L2359  str      x9, [sp, #0xe20]
L2360  str      q0, [sp, #0xe10]
L2361  ldr      w8, [x0, #0xe0]
L2362  cbnz     w8, L2364
L2363  bl       ext_00016
L2364  add      x8, sp, #0xdd0
L2365  add      x0, sp, #0xfc0
L2366  mov      x1, xzr
L2367  bl       TSVector::get_normalized
L2368  ldr      q0, [sp, #0xdd0]
L2369  ldr      x8, [sp, #0xde0]
L2370  str      q0, [sp, #0xdf0]
L2371  str      x8, [sp, #0xe00]
L2372  cbz      x21, L2714
L2373  ldr      x8, [sp, #0xe00]
L2374  ldr      q0, [sp, #0xdf0]
L2375  ldr      x1, [x21, #0x18]
L2376  add      x0, sp, #0x1a0
L2377  str      x8, [sp, #0x1b0]
L2378  add      x8, sp, #0xdd0
L2379  mov      x2, xzr
L2380  str      q0, [sp, #0x1a0]
L2381  bl       TSVector::op_Multiply
L2382  ldr      x8, [sp, #0xde0]
L2383  ldr      q0, [sp, #0xdd0]
L2384  ldr      q1, [sp, #0xe10]
L2385  ldr      x9, [sp, #0xe20]
L2386  str      x8, [sp, #0x170]
L2387  add      x8, sp, #0x870
L2388  add      x0, sp, #0x180
L2389  add      x1, sp, #0x160
L2390  mov      x2, xzr
L2391  str      q0, [sp, #0x160]
L2392  str      q1, [sp, #0x180]
L2393  str      x9, [sp, #0x190]
L2394  bl       TSVector::op_Subtraction
L2395  ldr      x8, [sp, #0x880]
L2396  ldr      q0, [sp, #0x870]
L2397  add      x0, sp, #0xe28
L2398  mov      x1, xzr
L2399  str      x8, [sp, #0xde0]
L2400  add      x8, sp, #0x278
L2401  str      q0, [sp, #0xdd0]
L2402  bl       TSVector::get_normalized
L2403  ldr      q0, [x25]
L2404  ldr      x8, [sp, #0x288]
L2405  str      q0, [sp, #0x870]
L2406  str      x8, [sp, #0x880]
L2407  cbz      x22, L2714
L2408  ldr      w6, [x19, #0x50]
L2409  ldr      q0, [sp, #0x1000]
L2410  ldr      x8, [sp, #0x1010]
L2411  ldr      q1, [sp, #0xdd0]
L2412  ldr      x9, [sp, #0xde0]
L2413  ldr      q2, [sp, #0x870]
L2414  ldr      x10, [sp, #0x880]
L2415  add      x3, sp, #0x140
L2416  add      x4, sp, #0x120
L2417  add      x5, sp, #0x100
L2418  mov      x0, x22
L2419  mov      w1, w23
L2420  mov      w2, w24
L2421  mov      x7, xzr
L2422  str      q0, [sp, #0x140]
L2423  str      x8, [sp, #0x150]
L2424  str      q1, [sp, #0x120]
L2425  str      x9, [sp, #0x130]
L2426  str      q2, [sp, #0x100]
L2427  str      x10, [sp, #0x110]
L2428  bl       SkillRepeatMgr::TriggerScreenEdgeEvent
L2429  ldr      q0, [sp, #0xfa0]
L2430  ldr      x8, [sp, #0xfb0]
L2431  ldr      x0, [x28]
L2432  str      q0, [sp, #0x1000]
L2433  str      x8, [sp, #0x1010]
L2434  ldr      w8, [x0, #0xe0]
L2435  cbnz     w8, L2437
L2436  bl       ext_00016
L2437  add      x0, sp, #0xfc0
L2438  mov      x1, xzr
L2439  bl       TSVector::get_magnitude
L2440  ldr      x8, [sp, #0x1010]
L2441  ldr      q0, [sp, #0x1000]
L2442  mov      x1, x0
L2443  add      x0, sp, #0xe0
L2444  str      x8, [sp, #0xf0]
L2445  add      x8, sp, #0xe10
L2446  mov      x2, xzr
L2447  str      q0, [sp, #0xe0]
L2448  bl       TSVector::op_Multiply
L2449  ldr      x8, [sp, #0xe20]
L2450  ldr      q0, [sp, #0xe10]
L2451  add      x0, sp, #0xc0
L2452  mov      x1, x29
L2453  str      x8, [sp, #0xfd0]
L2454  str      q0, [sp, #0xfc0]
L2455  str      x8, [x27, #0x10]
L2456  str      q0, [x27]
L2457  ldr      x8, [sp, #0xff0]
L2458  ldr      q0, [sp, #0xfe0]
L2459  ldr      x9, [sp, #0xfd0]
L2460  ldr      q1, [sp, #0xfc0]
L2461  str      x8, [sp, #0xe20]
L2462  add      x8, sp, #0xdf0
L2463  mov      x2, xzr
L2464  str      q0, [sp, #0xe10]
L2465  str      x9, [sp, #0xd0]
L2466  str      q1, [sp, #0xc0]
L2467  bl       TSVector::op_Multiply
L2468  ldr      x8, [sp, #0xe00]
L2469  ldr      q0, [sp, #0xdf0]
L2470  ldr      q1, [sp, #0xe10]
L2471  ldr      x9, [sp, #0xe20]
L2472  str      x8, [sp, #0x90]
L2473  add      x8, sp, #0xdf0
L2474  add      x0, sp, #0xa0
L2475  add      x1, sp, #0x80
L2476  mov      x2, xzr
L2477  str      q0, [sp, #0x80]
L2478  str      q1, [sp, #0xa0]
L2479  str      x9, [sp, #0xb0]
L2480  bl       TSVector::op_Addition
L2481  ldr      q0, [sp, #0xdf0]
L2482  ldr      x8, [sp, #0xe00]
L2483  ldr      x0, [x26]
L2484  add      x22, x19, #0x3a8
L2485  str      q0, [sp, #0xfe0]
L2486  str      x8, [sp, #0xff0]
L2487  ldr      x23, [x19, #0x158]
L2488  ldr      w8, [x0, #0xe0]
L2489  ldr      x21, [x19, #0x168]
L2490  add      x24, x19, #0x158
L2491  cbnz     w8, L2493
L2492  bl       ext_00016
L2493  mov      x0, x22
L2494  mov      x1, x23
L2495  mov      x2, x21
L2496  mov      x3, xzr
L2497  bl       TSVector2::Set
L2498  ldr      x8, [sp, #0xff0]
L2499  ldr      q0, [sp, #0xfe0]
L2500  add      x1, sp, #0x60
L2501  mov      x0, x19
L2502  str      x8, [x24, #0x10]
L2503  str      q0, [x24]
L2504  ldr      q0, [sp, #0xfe0]
L2505  ldr      x8, [sp, #0xff0]
L2506  str      q0, [sp, #0x60]
L2507  str      x8, [sp, #0x70]
L2508  bl       FlyBullet::SetPosition
L2509  ldr      x8, [sp, #0xff0]
L2510  ldr      q0, [sp, #0xfe0]
L2511  mov      w9, #1
L2512  strb     w9, [x19, #0x2ea]
L2513  str      x8, [x19, #0x180]
L2514  str      q0, [x19, #0x170]
L2515  ldr      q0, [sp, #0xfa0]
L2516  ldr      x8, [sp, #0xfb0]
L2517  add      x1, sp, #0x40
L2518  mov      x0, x19
L2519  str      q0, [sp, #0x40]
L2520  str      x8, [sp, #0x50]
L2521  bl       FlyBullet::ChangeFlyForward
L2522  ldr      x8, [x19, #0xb8]
L2523  cbz      x8, L2714
L2524  ldp      w2, w9, [x8, #0x18]
L2525  add      w9, w9, #1
L2526  cmp      w2, #1
L2527  stp      wzr, w9, [x8, #0x18]
L2528  b.lt     L2533
L2529  ldr      x0, [x8, #0x10]
L2530  mov      w1, wzr
L2531  mov      x3, xzr
L2532  bl       ext_00059
L2533  ldr      x8, [x19, #0xd8]
L2534  cbz      x8, L2714
L2535  ldr      x0, [x20]
L2536  ldr      x20, [x19, #0x2c8]
L2537  ldr      x21, [x8, #0x1f0]
L2538  ldr      w9, [x0, #0xe0]
L2539  cbnz     w9, L2541
L2540  bl       ext_00016
L2541  mov      x0, x20
L2542  mov      x1, x21
L2543  mov      x2, xzr
L2544  bl       FP::op_Multiply
L2545  str      x0, [x19, #0x2c8]
L2546  b        L0213
L2547  ldr      x8, [x19, #0xd0]
L2548  add      x25, sp, #0x278
L2549  cbz      x8, L2714
L2550  ldr      x8, [x8, #0x60]
L2551  cbz      x8, L2714
L2552  ldr      x0, [x20]
L2553  ldr      x22, [x8, #0x1e0]
L2554  ldr      w9, [x0, #0xe0]
L2555  cbnz     w9, L2557
L2556  bl       ext_00016
L2557  ldr      x0, [sp, #0x28]
L2558  mov      x1, x22
L2559  mov      x2, xzr
L2560  bl       FP::op_GreaterThanOrEqual
L2561  tbz      w0, #0, L2651
L2562  ldr      x9, [x19, #0xd0]
L2563  cbz      x9, L2714
L2564  ldr      x8, [x9, #0x60]
L2565  cbz      x8, L2714
L2566  ldr      x21, [x9, #0x70]
L2567  ldr      q0, [sp, #0xfa0]
L2568  ldr      x9, [sp, #0xfb0]
L2569  ldr      x22, [x19, #0x80]
L2570  ldr      w23, [x19, #0x4c]
L2571  ldrb     w24, [x8, #0x1d8]
L2572  str      q0, [sp, #0x1000]
L2573  str      x9, [sp, #0x1010]
L2574  ldr      x8, [x19, #0x30]
L2575  cbz      x8, L2714
L2576  ldr      x9, [x8, #0x48]
L2577  ldur     q0, [x8, #0x38]
L2578  ldr      x0, [x28]
L2579  str      x9, [sp, #0xe20]
L2580  str      q0, [sp, #0xe10]
L2581  ldr      w8, [x0, #0xe0]
L2582  cbnz     w8, L2584
L2583  bl       ext_00016
L2584  add      x8, sp, #0xdd0
L2585  add      x0, sp, #0xfc0
L2586  mov      x1, xzr
L2587  bl       TSVector::get_normalized
L2588  ldr      q0, [sp, #0xdd0]
L2589  ldr      x8, [sp, #0xde0]
L2590  str      q0, [sp, #0xdf0]
L2591  str      x8, [sp, #0xe00]
L2592  cbz      x21, L2714
L2593  ldr      x8, [sp, #0xe00]
L2594  ldr      q0, [sp, #0xdf0]
L2595  ldr      x1, [x21, #0x18]
L2596  add      x0, sp, #0x2d0
L2597  str      x8, [sp, #0x2e0]
L2598  add      x8, sp, #0xdd0
L2599  mov      x2, xzr
L2600  str      q0, [sp, #0x2d0]
L2601  bl       TSVector::op_Multiply
L2602  ldr      x8, [sp, #0xde0]
L2603  ldr      q0, [sp, #0xdd0]
L2604  ldr      q1, [sp, #0xe10]
L2605  ldr      x9, [sp, #0xe20]
L2606  str      x8, [sp, #0x2a0]
L2607  add      x8, sp, #0x870
L2608  add      x0, sp, #0x2b0
L2609  add      x1, sp, #0x290
L2610  mov      x2, xzr
L2611  str      q0, [sp, #0x290]
L2612  str      q1, [sp, #0x2b0]
L2613  str      x9, [sp, #0x2c0]
L2614  bl       TSVector::op_Subtraction
L2615  ldr      x8, [sp, #0x880]
L2616  ldr      q0, [sp, #0x870]
L2617  add      x0, sp, #0xe28
L2618  mov      x1, xzr
L2619  str      x8, [sp, #0xde0]
L2620  add      x8, sp, #0x278
L2621  str      q0, [sp, #0xdd0]
L2622  bl       TSVector::get_normalized
L2623  ldr      q0, [x25]
L2624  ldr      x8, [sp, #0x288]
L2625  str      q0, [sp, #0x870]
L2626  str      x8, [sp, #0x880]
L2627  cbz      x22, L2714
L2628  ldr      w6, [x19, #0x50]
L2629  ldr      q0, [sp, #0x1000]
L2630  ldr      x8, [sp, #0x1010]
L2631  ldr      q1, [sp, #0xdd0]
L2632  ldr      x9, [sp, #0xde0]
L2633  ldr      q2, [sp, #0x870]
L2634  ldr      x10, [sp, #0x880]
L2635  add      x3, sp, #0x260
L2636  add      x4, sp, #0x240
L2637  add      x5, sp, #0x220
L2638  mov      x0, x22
L2639  mov      w1, w23
L2640  mov      w2, w24
L2641  mov      x7, xzr
L2642  str      q0, [sp, #0x260]
L2643  str      x8, [sp, #0x270]
L2644  str      q1, [sp, #0x240]
L2645  str      x9, [sp, #0x250]
L2646  str      q2, [sp, #0x220]
L2647  str      x10, [sp, #0x230]
L2648  bl       SkillRepeatMgr::TriggerScreenEdgeEvent
L2649  strb     wzr, [x19, #0x470]
L2650  b        L2429
L2651  mov      w9, #1
L2652  strb     w9, [x19, #0x470]
L2653  ldr      x8, [x19, #0x30]
L2654  ldr      x9, [sp, #0xfb0]
L2655  ldr      q0, [sp, #0xfa0]
L2656  str      x9, [x19, #0x4a0]
L2657  str      q0, [x19, #0x490]
L2658  cbz      x8, L2714
L2659  ldr      x9, [x8, #0x48]
L2660  ldur     q0, [x8, #0x38]
L2661  ldr      x0, [x28]
L2662  str      x9, [sp, #0x1010]
L2663  str      q0, [sp, #0x1000]
L2664  ldr      w8, [x0, #0xe0]
L2665  cbnz     w8, L2667
L2666  bl       ext_00016
L2667  add      x8, sp, #0xdf0
L2668  add      x0, sp, #0xfc0
L2669  mov      x1, xzr
L2670  bl       TSVector::get_normalized
L2671  ldr      q0, [sp, #0xdf0]
L2672  ldr      x8, [sp, #0xe00]
L2673  str      q0, [sp, #0xe10]
L2674  str      x8, [sp, #0xe20]
L2675  ldr      x8, [x19, #0xd0]
L2676  cbz      x8, L2714
L2677  ldr      x8, [x8, #0x70]
L2678  cbz      x8, L2714
L2679  ldr      q0, [sp, #0xe10]
L2680  ldr      x9, [sp, #0xe20]
L2681  ldr      x1, [x8, #0x18]
L2682  add      x8, sp, #0xdf0
L2683  add      x0, sp, #0x200
L2684  mov      x2, xzr
L2685  str      q0, [sp, #0x200]
L2686  str      x9, [sp, #0x210]
L2687  bl       TSVector::op_Multiply
L2688  ldr      x8, [sp, #0xe00]
L2689  ldr      q0, [sp, #0xdf0]
L2690  ldr      q1, [sp, #0x1000]
L2691  ldr      x9, [sp, #0x1010]
L2692  str      x8, [sp, #0x1d0]
L2693  add      x8, sp, #0xdd0
L2694  add      x0, sp, #0x1e0
L2695  add      x1, sp, #0x1c0
L2696  mov      x2, xzr
L2697  str      q0, [sp, #0x1c0]
L2698  str      q1, [sp, #0x1e0]
L2699  str      x9, [sp, #0x1f0]
L2700  bl       TSVector::op_Subtraction
L2701  ldr      x8, [sp, #0xde0]
L2702  ldr      q0, [sp, #0xdd0]
L2703  add      x9, x19, #0x4a8
L2704  str      x8, [sp, #0xe00]
L2705  str      q0, [sp, #0xdf0]
L2706  str      x8, [x9, #0x10]
L2707  str      q0, [x9]
L2708  ldr      x8, [sp, #0xe38]
L2709  ldr      q0, [x25, #0xbb0]
L2710  add      x9, x19, #0x478
L2711  str      x8, [x9, #0x10]
L2712  str      q0, [x9]
L2713  b        L2429
L2714  bl       ext_00011
L2715  bl       ext_00012
L2716  bl       ext_00020
L2717  mov      x1, xzr
L2718  bl       ext_00021

; 99602  FlyBullet::CheckAddSpeed()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xf01]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xf01]
L0012  ldr      x8, [x19, #0x10]
L0013  cbz      x8, L0053
L0014  ldr      x9, [x19, #0x320]
L0015  cbz      x9, L0053
L0016  adrp     x23, ext_00001
L0017  ldr      x23, [x23, #0x698]
L0018  ldr      x20, [x8, #0x20]
L0019  ldr      x21, [x19, #0x358]
L0020  ldr      x22, [x9, #0x100]
L0021  ldr      x0, [x23]
L0022  ldr      w8, [x0, #0xe0]
L0023  cbnz     w8, L0025
L0024  bl       ext_00016
L0025  mov      x0, x21
L0026  mov      x1, x22
L0027  mov      x2, xzr
L0028  bl       FP::op_Addition
L0029  mov      x1, x0
L0030  mov      x0, x20
L0031  mov      x2, xzr
L0032  bl       FP::op_GreaterThanOrEqual
L0033  tbz      w0, #0, L0049
L0034  ldr      x8, [x19, #0x10]
L0035  cbz      x8, L0053
L0036  ldr      x8, [x8, #0x20]
L0037  ldr      x20, [x19, #0x348]
L0038  ldr      x21, [x19, #0x318]
L0039  str      x8, [x19, #0x358]
L0040  ldr      x0, [x23]
L0041  ldr      w8, [x0, #0xe0]
L0042  cbnz     w8, L0044
L0043  bl       ext_00016
L0044  mov      x0, x20
L0045  mov      x1, x21
L0046  mov      x2, xzr
L0047  bl       FP::op_Addition
L0048  str      x0, [x19, #0x348]
L0049  ldp      x19, x30, [sp, #0x20]
L0050  ldp      x21, x20, [sp, #0x10]
L0051  ldp      x23, x22, [sp], #0x30
L0052  ret
L0053  bl       ext_00011

; 99603  FlyBullet::CheckCanClearListInHitActor(allActor)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xf02]
L0006  mov      x20, x1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0026
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xf00]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xec8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xf30]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0xcb0]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0xcb8]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x21, #0xf02]
L0026  ldr      x8, [x19, #0xd8]
L0027  cbz      x8, L0109
L0028  ldr      w9, [x8, #0x174]
L0029  cmp      w9, #2
L0030  b.ne     L0096
L0031  ldrb     w8, [x8, #0x188]
L0032  cbz      w8, L0096
L0033  ldr      x21, [x19, #0xb8]
L0034  cbz      x21, L0109
L0035  cbz      x20, L0109
L0036  ldr      w9, [x21, #0x18]
L0037  ldr      w8, [x20, #0x18]
L0038  cmp      w9, w8
L0039  b.lt     L0096
L0040  cmp      w8, #1
L0041  b.lt     L0063
L0042  adrp     x23, ext_00001
L0043  adrp     x24, ext_00001
L0044  ldr      x23, [x23, #0xcb8]
L0045  ldr      x24, [x24, #0xf30]
L0046  mov      w22, wzr
L0047  ldr      x2, [x23]
L0048  mov      x0, x20
L0049  mov      w1, w22
L0050  bl       ext_00039
L0051  cbz      x21, L0109
L0052  ldr      x2, [x24]
L0053  mov      x1, x0
L0054  mov      x0, x21
L0055  bl       ext_00072
L0056  tbz      w0, #0, L0096
L0057  ldr      w8, [x20, #0x18]
L0058  ldr      x21, [x19, #0xb8]
L0059  add      w22, w22, #1
L0060  cmp      w22, w8
L0061  b.lt     L0047
L0062  cbz      x21, L0109
L0063  ldp      w2, w8, [x21, #0x18]
L0064  add      w8, w8, #1
L0065  cmp      w2, #1
L0066  stp      wzr, w8, [x21, #0x18]
L0067  b.lt     L0072
L0068  ldr      x0, [x21, #0x10]
L0069  mov      w1, wzr
L0070  mov      x3, xzr
L0071  bl       ext_00059
L0072  ldr      x0, [x19, #0x2a0]
L0073  mov      x1, xzr
L0074  mov      x2, xzr
L0075  bl       ActorEntity::op_Inequality
L0076  tbz      w0, #0, L0096
L0077  ldr      x0, [x19, #0xb8]
L0078  cbz      x0, L0109
L0079  adrp     x9, ext_00001
L0080  ldr      x9, [x9, #0xf00]
L0081  ldr      w10, [x0, #0x1c]
L0082  ldr      x1, [x19, #0x2a0]
L0083  ldr      x8, [x0, #0x10]
L0084  ldr      x9, [x9]
L0085  add      w10, w10, #1
L0086  str      w10, [x0, #0x1c]
L0087  cbz      x8, L0109
L0088  ldrsw    x10, [x0, #0x18]
L0089  ldr      w11, [x8, #0x18]
L0090  cmp      w10, w11
L0091  b.hs     L0101
L0092  add      w9, w10, #1
L0093  add      x8, x8, x10, lsl #3
L0094  str      w9, [x0, #0x18]
L0095  str      x1, [x8, #0x20]
L0096  ldp      x19, x30, [sp, #0x30]
L0097  ldp      x21, x20, [sp, #0x20]
L0098  ldp      x23, x22, [sp, #0x10]
L0099  ldr      x24, [sp], #0x40
L0100  ret
L0101  ldr      x8, [x9, #0x20]
L0102  ldp      x19, x30, [sp, #0x30]
L0103  ldp      x21, x20, [sp, #0x20]
L0104  ldp      x23, x22, [sp, #0x10]
L0105  ldr      x8, [x8, #0xc0]
L0106  ldr      x2, [x8, #0x70]
L0107  ldr      x24, [sp], #0x40
L0108  b        ext_00075
L0109  bl       ext_00011

; 99604  FlyBullet::FindNextNearEnemyActor(centerActor, maxDist)
L0000  sub      sp, sp, #0x130
L0001  stp      x28, x27, [sp, #0xd0]
L0002  stp      x26, x25, [sp, #0xe0]
L0003  stp      x24, x23, [sp, #0xf0]
L0004  stp      x22, x21, [sp, #0x100]
L0005  stp      x20, x19, [sp, #0x110]
L0006  stp      x29, x30, [sp, #0x120]
L0007  adrp     x22, ext_00000
L0008  adrp     x25, ext_00001
L0009  ldrb     w8, [x22, #0xf03]
L0010  ldr      x25, [x25, #0x698]
L0011  mov      x19, x2
L0012  mov      x20, x1
L0013  mov      x21, x0
L0014  tbnz     w8, #0, L0032
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x698]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0xf30]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0xcb0]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0xcb8]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00001
L0028  ldr      x0, [x0, #0x688]
L0029  bl       ext_00002
L0030  mov      w8, #1
L0031  strb     w8, [x22, #0xf03]
L0032  ldr      x0, [x25]
L0033  stp      xzr, xzr, [sp, #0xb8]
L0034  str      xzr, [sp, #0xb0]
L0035  ldr      w8, [x0, #0xe0]
L0036  cbnz     w8, L0038
L0037  bl       ext_00016
L0038  mov      x0, x19
L0039  mov      x1, x19
L0040  mov      x2, xzr
L0041  bl       FP::op_Multiply
L0042  ldr      x8, [x21, #0x10]
L0043  str      x0, [sp, #0x20]
L0044  cbz      x8, L0222
L0045  cbz      x20, L0222
L0046  ldr      x0, [x8, #0x40]
L0047  cbz      x0, L0222
L0048  ldr      w1, [x20, #0x58]
L0049  mov      w5, #1
L0050  mov      w2, wzr
L0051  mov      w3, wzr
L0052  mov      w4, wzr
L0053  mov      x6, xzr
L0054  bl       ActorEntityMgr::GetAllActorsBySide
L0055  cbz      x0, L0214
L0056  ldr      w8, [x0, #0x18]
L0057  mov      x23, x0
L0058  cmp      w8, #1
L0059  b.lt     L0203
L0060  mov      x0, x21
L0061  mov      x1, x23
L0062  bl       FlyBullet::CheckCanClearListInHitActor
L0063  ldr      x0, [x25]
L0064  ldr      w22, [x23, #0x18]
L0065  ldr      w8, [x0, #0xe0]
L0066  cbnz     w8, L0068
L0067  bl       ext_00016
L0068  mov      w0, #-1
L0069  mov      x1, xzr
L0070  bl       FP::op_Implicit
L0071  str      x0, [sp, #0x18]
L0072  mov      w0, #-1
L0073  mov      x1, xzr
L0074  bl       FP::op_Implicit
L0075  str      x0, [sp, #0x10]
L0076  add      x8, sp, #0x90
L0077  mov      x0, x20
L0078  mov      x1, xzr
L0079  bl       ActorEntity::get_Position
L0080  ldr      q0, [sp, #0x90]
L0081  ldr      x8, [sp, #0xa0]
L0082  cmp      w22, #1
L0083  str      q0, [sp, #0xb0]
L0084  str      x8, [sp, #0xc0]
L0085  b.lt     L0205
L0086  str      xzr, [sp, #0x28]
L0087  adrp     x26, ext_00001
L0088  ldr      x26, [x26, #0xcb8]
L0089  mov      x27, xzr
L0090  mov      w28, wzr
L0091  ldr      x2, [x26]
L0092  mov      x0, x23
L0093  mov      w1, w28
L0094  bl       ext_00039
L0095  mov      x1, x20
L0096  mov      x2, xzr
L0097  mov      x29, x0
L0098  bl       ActorEntity::op_Equality
L0099  tbnz     w0, #0, L0199
L0100  cbz      x29, L0222
L0101  mov      x0, x29
L0102  mov      x1, xzr
L0103  bl       ActorEntity::get_IsDied
L0104  tbnz     w0, #0, L0199
L0105  add      x8, sp, #0x70
L0106  mov      x0, x29
L0107  mov      x1, xzr
L0108  bl       ActorEntity::get_Position
L0109  adrp     x10, ext_00001
L0110  ldr      q0, [sp, #0x70]
L0111  ldr      x8, [sp, #0x80]
L0112  ldr      q1, [sp, #0xb0]
L0113  ldr      x9, [sp, #0xc0]
L0114  ldr      x10, [x10, #0x688]
L0115  str      q0, [sp, #0x90]
L0116  str      x8, [sp, #0xa0]
L0117  str      q1, [sp, #0x70]
L0118  ldr      x0, [x10]
L0119  str      x9, [sp, #0x80]
L0120  ldr      w8, [x0, #0xe0]
L0121  cbnz     w8, L0123
L0122  bl       ext_00016
L0123  ldr      q0, [sp, #0x90]
L0124  ldr      x8, [sp, #0xa0]
L0125  ldr      q1, [sp, #0x70]
L0126  ldr      x9, [sp, #0x80]
L0127  add      x0, sp, #0x50
L0128  add      x1, sp, #0x30
L0129  mov      x2, xzr
L0130  str      q0, [sp, #0x50]
L0131  str      x8, [sp, #0x60]
L0132  str      q1, [sp, #0x30]
L0133  str      x9, [sp, #0x40]
L0134  bl       TSVector::DistanceSquare
L0135  ldr      x8, [x25]
L0136  mov      x24, x0
L0137  ldr      w9, [x8, #0xe0]
L0138  cbnz     w9, L0141
L0139  mov      x0, x8
L0140  bl       ext_00016
L0141  mov      w0, wzr
L0142  mov      x1, xzr
L0143  bl       FP::op_Implicit
L0144  mov      x1, x0
L0145  mov      x0, x19
L0146  mov      x2, xzr
L0147  bl       FP::op_GreaterThan
L0148  tbz      w0, #0, L0158
L0149  ldr      x0, [x25]
L0150  ldr      w8, [x0, #0xe0]
L0151  cbnz     w8, L0153
L0152  bl       ext_00016
L0153  ldr      x1, [sp, #0x20]
L0154  mov      x0, x24
L0155  mov      x2, xzr
L0156  bl       FP::op_GreaterThan
L0157  tbnz     w0, #0, L0199
L0158  ldr      x0, [x21, #0xb8]
L0159  cbz      x0, L0222
L0160  adrp     x8, ext_00001
L0161  ldr      x8, [x8, #0xf30]
L0162  mov      x1, x29
L0163  ldr      x2, [x8]
L0164  bl       ext_00072
L0165  tbz      w0, #0, L0183
L0166  ldr      x0, [sp, #0x28]
L0167  mov      x1, xzr
L0168  mov      x2, xzr
L0169  bl       ActorEntity::op_Equality
L0170  tbnz     w0, #0, L0180
L0171  ldr      x0, [x25]
L0172  ldr      w8, [x0, #0xe0]
L0173  cbnz     w8, L0175
L0174  bl       ext_00016
L0175  ldr      x1, [sp, #0x10]
L0176  mov      x0, x24
L0177  mov      x2, xzr
L0178  bl       FP::op_LessThan
L0179  tbz      w0, #0, L0199
L0180  str      x24, [sp, #0x10]
L0181  str      x29, [sp, #0x28]
L0182  b        L0199
L0183  mov      x0, x27
L0184  mov      x1, xzr
L0185  mov      x2, xzr
L0186  bl       ActorEntity::op_Equality
L0187  tbnz     w0, #0, L0197
L0188  ldr      x0, [x25]
L0189  ldr      w8, [x0, #0xe0]
L0190  cbnz     w8, L0192
L0191  bl       ext_00016
L0192  ldr      x1, [sp, #0x18]
L0193  mov      x0, x24
L0194  mov      x2, xzr
L0195  bl       FP::op_LessThan
L0196  tbz      w0, #0, L0199
L0197  mov      x27, x29
L0198  str      x24, [sp, #0x18]
L0199  add      w28, w28, #1
L0200  cmp      w22, w28
L0201  b.ne     L0091
L0202  b        L0207
L0203  mov      x0, xzr
L0204  b        L0214
L0205  str      xzr, [sp, #0x28]
L0206  mov      x27, xzr
L0207  mov      x0, x27
L0208  mov      x1, xzr
L0209  mov      x2, xzr
L0210  bl       ActorEntity::op_Inequality
L0211  ldr      x8, [sp, #0x28]
L0212  tst      w0, #1
L0213  csel     x0, x27, x8, ne
L0214  ldp      x29, x30, [sp, #0x120]
L0215  ldp      x20, x19, [sp, #0x110]
L0216  ldp      x22, x21, [sp, #0x100]
L0217  ldp      x24, x23, [sp, #0xf0]
L0218  ldp      x26, x25, [sp, #0xe0]
L0219  ldp      x28, x27, [sp, #0xd0]
L0220  add      sp, sp, #0x130
L0221  ret
L0222  bl       ext_00011

; 99605  FlyBullet::ProcessHitActor(nowTime, flyDir, actor, currPos, currPosChanged, isFlyBacking, bulletRadius)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  sub      sp, sp, #0x2b0
L0007  adrp     x27, ext_00000
L0008  ldrb     w8, [x27, #0xf04]
L0009  mov      x23, x7
L0010  mov      w25, w6
L0011  mov      x21, x5
L0012  mov      x22, x4
L0013  mov      x24, x3
L0014  mov      x20, x2
L0015  mov      x26, x1
L0016  mov      x19, x0
L0017  tbnz     w8, #0, L0041
L0018  adrp     x0, ext_00241
L0019  ldr      x0, [x0, #0x40]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00241
L0022  ldr      x0, [x0, #0x48]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0x698]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00241
L0028  ldr      x0, [x0, #0x50]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00241
L0031  ldr      x0, [x0, #0x828]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00001
L0034  ldr      x0, [x0, #0xaa0]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00001
L0037  ldr      x0, [x0, #0x688]
L0038  bl       ext_00002
L0039  mov      w8, #1
L0040  strb     w8, [x27, #0xf04]
L0041  str      xzr, [sp, #0x280]
L0042  str      xzr, [sp, #0x278]
L0043  str      xzr, [sp, #0x270]
L0044  str      xzr, [sp, #0x260]
L0045  str      xzr, [sp, #0x258]
L0046  str      xzr, [sp, #0x250]
L0047  str      xzr, [sp, #0x240]
L0048  str      xzr, [sp, #0x238]
L0049  str      xzr, [sp, #0x230]
L0050  str      xzr, [sp, #0x220]
L0051  str      xzr, [sp, #0x218]
L0052  str      xzr, [sp, #0x210]
L0053  strb     wzr, [x21]
L0054  ldr      x0, [x19, #0x118]
L0055  mov      x1, x24
L0056  mov      x2, xzr
L0057  bl       ActorEntity::op_Equality
L0058  tbz      w0, #0, L0061
L0059  str      xzr, [x19, #0x118]
L0060  b        L0207
L0061  ldr      x0, [x19, #0x128]
L0062  adrp     x29, ext_00001
L0063  ldr      x29, [x29, #0x698]
L0064  mov      x1, x24
L0065  mov      x2, xzr
L0066  bl       ActorEntity::op_Equality
L0067  tbz      w0, #0, L0081
L0068  ldr      x0, [x29]
L0069  ldp      x27, x28, [x19, #0x130]
L0070  ldr      w8, [x0, #0xe0]
L0071  cbnz     w8, L0073
L0072  bl       ext_00016
L0073  mov      x0, x28
L0074  mov      x1, x27
L0075  mov      x2, xzr
L0076  bl       FP::op_Addition
L0077  mov      x1, x26
L0078  mov      x2, xzr
L0079  bl       FP::op_GreaterThan
L0080  tbnz     w0, #0, L0207
L0081  ldrb     w8, [x19, #0x361]
L0082  stp      x24, x26, [x19, #0x128]
L0083  cbz      w8, L0092
L0084  ldr      x8, [x19, #0x10]
L0085  cbz      x8, L0661
L0086  ldr      x0, [x19, #0x370]
L0087  cbz      x0, L0661
L0088  ldr      x1, [x8, #0x20]
L0089  mov      x2, x24
L0090  mov      x3, xzr
L0091  bl       SkillShootPointNumLimit::CheckHitRecord
L0092  ldr      x8, [x20, #0x10]
L0093  ldr      q0, [x20]
L0094  add      x1, sp, #0x290
L0095  mov      x0, x19
L0096  str      x8, [sp, #0x200]
L0097  str      q0, [sp, #0x1f0]
L0098  ldr      x9, [x19]
L0099  mov      x2, x24
L0100  mov      x3, x23
L0101  ldr      x10, [x9, #0x208]
L0102  str      q0, [sp, #0x290]
L0103  str      x8, [sp, #0x2a0]
L0104  ldr      x4, [x9, #0x210]
L0105  blr      x10
L0106  ldr      w8, [x19, #0x104]
L0107  ldr      x9, [x19, #0x10]
L0108  add      w8, w8, #1
L0109  str      w8, [x19, #0x104]
L0110  cbz      x9, L0661
L0111  adrp     x27, ext_00001
L0112  ldr      x9, [x9, #0x20]
L0113  ldr      x28, [x19, #0xd8]
L0114  ldr      x27, [x27, #0xaa0]
L0115  str      x9, [x19, #0x4c0]
L0116  tbz      w25, #0, L0132
L0117  cbz      x28, L0661
L0118  ldr      w8, [x28, #0x174]
L0119  cmp      w8, #2
L0120  b.ne     L0171
L0121  ldr      x8, [x19, #0xd0]
L0122  cbz      x8, L0661
L0123  ldr      x8, [x8, #0x60]
L0124  cbz      x8, L0661
L0125  ldr      w9, [x8, #0x1d0]
L0126  cbz      w9, L0184
L0127  ldr      w10, [x19, #0x104]
L0128  sub      w10, w10, #1
L0129  cmp      w10, w9
L0130  b.lt     L0175
L0131  b        L0207
L0132  cbz      x28, L0661
L0133  ldr      w9, [x28, #0x174]
L0134  cmp      w9, #3
L0135  b.hi     L0118
L0136  adrp     x10, ext_00114
L0137  add      x10, x10, #0xd12
L0138  adrp     x26, ext_00001
L0139  adr      x11, L0145
L0140  ldrb     w12, [x10, x9]
L0141  add      x11, x11, x12, lsl #2
L0142  ldr      x26, [x26, #0x688]
L0143  mov      w0, wzr
L0144  br       x11
L0145  ldr      w20, [x28, #0x18c]
L0146  cmn      w20, #1
L0147  b.eq     L0343
L0148  ldr      x0, [x29]
L0149  ldr      w8, [x0, #0xe0]
L0150  cbnz     w8, L0152
L0151  bl       ext_00016
L0152  mov      w0, w20
L0153  mov      x1, xzr
L0154  bl       FP::op_Implicit
L0155  ldr      x8, [x29]
L0156  mov      x2, xzr
L0157  ldr      x8, [x8, #0xb8]
L0158  ldr      x1, [x8, #0x18]
L0159  bl       FP::op_Multiply
L0160  ldr      x1, [x19, #0x310]
L0161  ldr      w20, [x19, #0x104]
L0162  mov      x2, xzr
L0163  bl       FP::op_Addition
L0164  mov      x1, xzr
L0165  bl       FP::ToInt
L0166  cmp      w20, w0
L0167  b.gt     L0343
L0168  mov      x0, x19
L0169  bl       FlyBullet::SetBulletReduceSpeed
L0170  b        L0118
L0171  ldr      x8, [x19, #0xd0]
L0172  cbz      x8, L0661
L0173  ldr      x8, [x8, #0x60]
L0174  cbz      x8, L0661
L0175  ldr      x0, [x29]
L0176  ldr      x20, [x19, #0x2c0]
L0177  ldr      x21, [x8, #0x1c0]
L0178  ldr      w9, [x0, #0xe0]
L0179  cbnz     w9, L0181
L0180  bl       ext_00016
L0181  mov      x0, x20
L0182  mov      x1, x21
L0183  b        L0204
L0184  ldr      x0, [x29]
L0185  ldr      x20, [x19, #0x2c0]
L0186  ldr      x21, [x8, #0x1c0]
L0187  ldr      w9, [x0, #0xe0]
L0188  cbnz     w9, L0191
L0189  bl       ext_00016
L0190  ldr      x0, [x29]
L0191  ldr      x8, [x27]
L0192  ldr      x9, [x0, #0xb8]
L0193  ldr      w10, [x8, #0xe0]
L0194  ldr      x22, [x9, #0x18]
L0195  cbnz     w10, L0198
L0196  mov      x0, x8
L0197  bl       ext_00016
L0198  mov      x0, x21
L0199  mov      x1, x22
L0200  mov      x2, xzr
L0201  bl       TSMath::Max
L0202  mov      x1, x0
L0203  mov      x0, x20
L0204  mov      x2, xzr
L0205  bl       FP::op_Multiply
L0206  str      x0, [x19, #0x2c0]
L0207  mov      w0, #1
L0208  add      sp, sp, #0x2b0
L0209  ldp      x29, x30, [sp, #0x50]
L0210  ldp      x20, x19, [sp, #0x40]
L0211  ldp      x22, x21, [sp, #0x30]
L0212  ldp      x24, x23, [sp, #0x20]
L0213  ldp      x26, x25, [sp, #0x10]
L0214  ldp      x28, x27, [sp], #0x60
L0215  ret
L0216  ldr      x0, [x29]
L0217  ldr      w25, [x19, #0x2d0]
L0218  ldr      w8, [x0, #0xe0]
L0219  cbnz     w8, L0221
L0220  bl       ext_00016
L0221  mov      w0, w25
L0222  mov      x1, xzr
L0223  bl       FP::op_Implicit
L0224  ldr      w8, [x28, #0x180]
L0225  mov      x25, x0
L0226  mov      x1, xzr
L0227  mov      w0, w8
L0228  bl       FP::op_Implicit
L0229  ldr      x1, [x19, #0x308]
L0230  mov      x2, xzr
L0231  bl       FP::op_Addition
L0232  mov      x1, x0
L0233  mov      x0, x25
L0234  mov      x2, xzr
L0235  bl       FP::op_GreaterThanOrEqual
L0236  tbnz     w0, #0, L0343
L0237  ldr      w8, [x19, #0x2d0]
L0238  mov      x0, x19
L0239  mov      x1, x24
L0240  add      w8, w8, #1
L0241  str      w8, [x19, #0x2d0]
L0242  ldr      x2, [x28, #0x1a8]
L0243  bl       FlyBullet::FindNextNearEnemyActor
L0244  mov      x1, xzr
L0245  mov      x2, xzr
L0246  mov      x25, x0
L0247  bl       ActorEntity::op_Equality
L0248  tbz      w0, #0, L0511
L0249  adrp     x22, ext_00241
L0250  ldr      x22, [x22, #0x50]
L0251  ldr      x0, [x22]
L0252  bl       ext_00030
L0253  cbz      x0, L0661
L0254  adrp     x8, ext_00241
L0255  ldr      x8, [x8, #0x40]
L0256  ldr      x1, [x8]
L0257  bl       ext_00058
L0258  ldr      x8, [x20, #0x10]
L0259  ldr      q0, [x20]
L0260  ldr      w2, [x28, #0x184]
L0261  str      x8, [sp, #0x2a0]
L0262  str      q0, [sp, #0x290]
L0263  cbz      x0, L0661
L0264  ldr      q0, [sp, #0x290]
L0265  ldr      x8, [sp, #0x2a0]
L0266  add      x3, sp, #0x1d0
L0267  mov      x1, x24
L0268  mov      x4, xzr
L0269  mov      x5, xzr
L0270  mov      x21, x0
L0271  str      q0, [sp, #0x1d0]
L0272  str      x8, [sp, #0x1e0]
L0273  bl       SkillTriggleShootData::Set
L0274  ldr      x8, [x19, #0x30]
L0275  cbz      x8, L0661
L0276  ldr      x9, [x8, #0x48]
L0277  ldur     q0, [x8, #0x38]
L0278  ldr      x0, [x26]
L0279  str      x9, [sp, #0x1c0]
L0280  str      q0, [sp, #0x1b0]
L0281  ldr      w8, [x0, #0xe0]
L0282  cbnz     w8, L0284
L0283  bl       ext_00016
L0284  add      x8, sp, #0x190
L0285  mov      x0, x20
L0286  mov      x1, xzr
L0287  bl       TSVector::get_normalized
L0288  ldr      x8, [sp, #0x1a0]
L0289  ldr      q0, [sp, #0x190]
L0290  add      x0, sp, #0x170
L0291  mov      x1, x23
L0292  str      x8, [sp, #0x180]
L0293  add      x8, sp, #0x190
L0294  mov      x2, xzr
L0295  str      q0, [sp, #0x170]
L0296  bl       TSVector::op_Multiply
L0297  ldr      x8, [sp, #0x1a0]
L0298  ldr      q0, [sp, #0x190]
L0299  ldr      q1, [sp, #0x1b0]
L0300  ldr      x9, [sp, #0x1c0]
L0301  str      x8, [sp, #0x130]
L0302  add      x8, sp, #0x158
L0303  add      x0, sp, #0x140
L0304  add      x1, sp, #0x120
L0305  mov      x2, xzr
L0306  str      q0, [sp, #0x120]
L0307  str      q1, [sp, #0x140]
L0308  str      x9, [sp, #0x150]
L0309  bl       TSVector::op_Addition
L0310  add      x9, sp, #0x158
L0311  ldr      x8, [sp, #0x168]
L0312  ldr      q0, [x9]
L0313  str      x8, [sp, #0x1a0]
L0314  str      q0, [sp, #0x190]
L0315  str      x8, [x21, #0x30]
L0316  str      q0, [x21, #0x20]
L0317  ldr      x8, [x19, #0x30]
L0318  cbz      x8, L0661
L0319  ldr      x9, [x8, #0x88]
L0320  ldur     q0, [x8, #0x78]
L0321  mov      w8, #1
L0322  strb     w8, [x21, #0x50]
L0323  str      x9, [x21, #0x48]
L0324  stur     q0, [x21, #0x38]
L0325  ldr      x0, [x19, #0x80]
L0326  cbz      x0, L0661
L0327  ldp      w1, w3, [x19, #0x4c]
L0328  mov      x2, x21
L0329  mov      x4, xzr
L0330  bl       SkillRepeatMgr::TriggerShootEvent
L0331  ldr      x0, [x22]
L0332  bl       ext_00030
L0333  cbz      x0, L0661
L0334  adrp     x8, ext_00241
L0335  ldr      x8, [x8, #0x48]
L0336  mov      x1, x21
L0337  ldr      x2, [x8]
L0338  bl       ext_00065
L0339  b        L0343
L0340  ldr      w9, [x28, #0x17c]
L0341  cmp      w8, w9
L0342  b.le     L0345
L0343  mov      w0, wzr
L0344  b        L0208
L0345  cbz      x24, L0661
L0346  ldr      x8, [x24, #0x190]
L0347  cbz      x8, L0661
L0348  ldr      x25, [x8, #0x18]
L0349  add      x8, sp, #0x290
L0350  mov      x0, x24
L0351  mov      x1, xzr
L0352  bl       ActorEntity::get_Position
L0353  ldr      x0, [x29]
L0354  ldr      x8, [sp, #0x298]
L0355  ldr      x23, [sp, #0x290]
L0356  ldr      x22, [sp, #0x2a0]
L0357  ldr      x24, [x19, #0x168]
L0358  str      x8, [sp, #8]
L0359  ldr      w8, [x0, #0xe0]
L0360  cbnz     w8, L0362
L0361  bl       ext_00016
L0362  mov      x0, x24
L0363  mov      x1, x22
L0364  mov      x2, xzr
L0365  bl       FP::op_Subtraction
L0366  ldr      x8, [x19, #0x158]
L0367  mov      x24, x0
L0368  mov      x1, x23
L0369  mov      x2, xzr
L0370  mov      x0, x8
L0371  bl       FP::op_Subtraction
L0372  mov      x1, x0
L0373  mov      x0, x24
L0374  mov      x2, xzr
L0375  bl       FP::op_Division
L0376  ldr      x8, [x27]
L0377  mov      x24, x0
L0378  ldr      w9, [x8, #0xe0]
L0379  cbnz     w9, L0382
L0380  mov      x0, x8
L0381  bl       ext_00016
L0382  mov      x0, x24
L0383  mov      x1, xzr
L0384  bl       TSMath::Atan
L0385  ldr      x8, [x27]
L0386  mov      x2, xzr
L0387  ldr      x8, [x8, #0xb8]
L0388  ldr      x1, [x8, #0x20]
L0389  bl       FP::op_Multiply
L0390  ldr      x8, [x27]
L0391  mov      x2, xzr
L0392  mov      x24, x0
L0393  ldr      x8, [x8, #0xb8]
L0394  ldr      x1, [x8]
L0395  bl       FP::op_Multiply
L0396  mov      x26, x0
L0397  mov      w0, #0xb4
L0398  mov      x1, xzr
L0399  bl       FP::op_Implicit
L0400  mov      x1, x0
L0401  mov      x0, x26
L0402  mov      x2, xzr
L0403  bl       FP::op_Division
L0404  mov      x1, xzr
L0405  bl       TSMath::Cos
L0406  mov      x1, x0
L0407  mov      x0, x25
L0408  mov      x2, xzr
L0409  bl       FP::op_Multiply
L0410  mov      x1, x0
L0411  mov      x0, x23
L0412  mov      x2, xzr
L0413  bl       FP::op_Addition
L0414  ldr      x8, [x27]
L0415  mov      x26, x0
L0416  mov      x0, x24
L0417  mov      x2, xzr
L0418  ldr      x8, [x8, #0xb8]
L0419  ldr      x1, [x8]
L0420  bl       FP::op_Multiply
L0421  mov      x24, x0
L0422  mov      w0, #0xb4
L0423  mov      x1, xzr
L0424  bl       FP::op_Implicit
L0425  mov      x1, x0
L0426  mov      x0, x24
L0427  mov      x2, xzr
L0428  bl       FP::op_Division
L0429  mov      x1, xzr
L0430  bl       TSMath::Sin
L0431  mov      x1, x0
L0432  mov      x0, x25
L0433  mov      x2, xzr
L0434  bl       FP::op_Multiply
L0435  mov      x1, x0
L0436  mov      x0, x22
L0437  mov      x2, xzr
L0438  bl       FP::op_Addition
L0439  mov      x24, x0
L0440  mov      w0, wzr
L0441  mov      x1, xzr
L0442  bl       FP::op_Implicit
L0443  mov      x2, x0
L0444  add      x0, sp, #0x290
L0445  mov      x1, x26
L0446  mov      x3, x24
L0447  mov      x4, xzr
L0448  str      xzr, [sp, #0x2a0]
L0449  str      xzr, [sp, #0x298]
L0450  str      xzr, [sp, #0x290]
L0451  bl       TSVector::.ctor
L0452  adrp     x8, ext_00001
L0453  ldr      x8, [x8, #0x688]
L0454  ldr      x0, [x8]
L0455  ldr      w8, [x0, #0xe0]
L0456  cbnz     w8, L0458
L0457  bl       ext_00016
L0458  ldr      x8, [sp, #0x2a0]
L0459  ldr      q0, [sp, #0x290]
L0460  ldr      x9, [sp, #8]
L0461  add      x0, sp, #0x68
L0462  str      x8, [sp, #0x60]
L0463  add      x8, sp, #0x1b0
L0464  add      x1, sp, #0x50
L0465  mov      x2, xzr
L0466  str      x22, [sp, #0x78]
L0467  stp      x23, x9, [sp, #0x68]
L0468  str      q0, [sp, #0x50]
L0469  bl       TSVector::op_Subtraction
L0470  ldr      x8, [sp, #0x1c0]
L0471  ldr      q0, [sp, #0x1b0]
L0472  add      x0, sp, #0x210
L0473  mov      x1, xzr
L0474  str      x8, [sp, #0x220]
L0475  add      x8, sp, #0x1b0
L0476  str      q0, [sp, #0x210]
L0477  bl       TSVector::get_normalized
L0478  ldr      x8, [sp, #0x1c0]
L0479  ldr      q0, [sp, #0x1b0]
L0480  add      x0, sp, #0x30
L0481  add      x1, sp, #0x10
L0482  str      x8, [sp, #0x240]
L0483  str      q0, [sp, #0x230]
L0484  ldr      x9, [x20, #0x10]
L0485  ldr      q1, [x20]
L0486  str      x8, [sp, #0x20]
L0487  add      x8, sp, #0x1b0
L0488  mov      x2, xzr
L0489  str      q0, [sp, #0x10]
L0490  str      x9, [sp, #0x40]
L0491  str      q1, [sp, #0x30]
L0492  bl       TSVector::Reflect
L0493  ldr      x8, [sp, #0x1c0]
L0494  ldr      q0, [sp, #0x1b0]
L0495  add      x0, sp, #0x210
L0496  mov      x1, xzr
L0497  str      x8, [sp, #0x220]
L0498  add      x8, sp, #0x190
L0499  str      q0, [sp, #0x210]
L0500  bl       TSVector::get_normalized
L0501  ldr      x8, [sp, #0x1a0]
L0502  ldr      q0, [sp, #0x190]
L0503  mov      w9, #1
L0504  str      x8, [sp, #0x1c0]
L0505  str      q0, [sp, #0x1b0]
L0506  str      x8, [x20, #0x10]
L0507  str      q0, [x20]
L0508  strb     w9, [x21]
L0509  strb     w9, [x19, #0x2ea]
L0510  b        L0118
L0511  ldr      x8, [x19, #0x30]
L0512  cbz      x8, L0661
L0513  ldr      x9, [x8, #0x48]
L0514  ldur     q0, [x8, #0x38]
L0515  ldr      x0, [x26]
L0516  str      x9, [sp, #0x2a0]
L0517  str      q0, [sp, #0x290]
L0518  ldr      w8, [x0, #0xe0]
L0519  cbnz     w8, L0521
L0520  bl       ext_00016
L0521  add      x8, sp, #0x1b0
L0522  mov      x0, x20
L0523  mov      x1, xzr
L0524  bl       TSVector::get_normalized
L0525  ldr      x8, [sp, #0x1c0]
L0526  ldr      q0, [sp, #0x1b0]
L0527  add      x0, sp, #0x100
L0528  mov      x1, x23
L0529  str      x8, [sp, #0x110]
L0530  add      x8, sp, #0x1b0
L0531  mov      x2, xzr
L0532  str      q0, [sp, #0x100]
L0533  bl       TSVector::op_Multiply
L0534  ldr      x8, [sp, #0x1c0]
L0535  ldr      q0, [sp, #0x1b0]
L0536  ldr      q1, [sp, #0x290]
L0537  ldr      x9, [sp, #0x2a0]
L0538  str      x8, [sp, #0xd0]
L0539  add      x8, sp, #0x1b0
L0540  add      x0, sp, #0xe0
L0541  add      x1, sp, #0xc0
L0542  mov      x2, xzr
L0543  str      q0, [sp, #0xc0]
L0544  str      q1, [sp, #0xe0]
L0545  str      x9, [sp, #0xf0]
L0546  bl       TSVector::op_Addition
L0547  ldr      q0, [sp, #0x1b0]
L0548  ldr      x8, [sp, #0x1c0]
L0549  str      q0, [sp, #0x270]
L0550  str      x8, [sp, #0x280]
L0551  cbz      x25, L0661
L0552  add      x8, sp, #0x190
L0553  mov      x0, x25
L0554  mov      x1, xzr
L0555  bl       ActorEntity::get_Position
L0556  ldr      q0, [sp, #0x190]
L0557  ldr      x8, [sp, #0x1a0]
L0558  str      q0, [sp, #0x1b0]
L0559  str      x8, [sp, #0x1c0]
L0560  ldr      x8, [x19, #0x30]
L0561  cbz      x8, L0661
L0562  adrp     x9, ext_00241
L0563  ldr      x9, [x9, #0x828]
L0564  ldr      x10, [x8, #0x48]
L0565  ldur     q0, [x8, #0x38]
L0566  ldr      x0, [x9]
L0567  str      x10, [sp, #0x1a0]
L0568  str      q0, [sp, #0x190]
L0569  ldr      w8, [x0, #0xe0]
L0570  cbnz     w8, L0572
L0571  bl       ext_00016
L0572  ldr      x8, [sp, #0x1c0]
L0573  ldr      q0, [sp, #0x1b0]
L0574  ldr      q1, [sp, #0x190]
L0575  ldr      x9, [sp, #0x1a0]
L0576  str      x8, [sp, #0xb0]
L0577  add      x8, sp, #0x158
L0578  add      x0, sp, #0xa0
L0579  add      x1, sp, #0x80
L0580  str      q0, [sp, #0xa0]
L0581  str      q1, [sp, #0x80]
L0582  str      x9, [sp, #0x90]
L0583  bl       MoveUtil::GetXZForward
L0584  add      x8, sp, #0x158
L0585  ldr      q0, [x8]
L0586  ldr      x8, [sp, #0x168]
L0587  str      q0, [sp, #0x250]
L0588  str      x8, [sp, #0x260]
L0589  ldr      x8, [x25, #0x190]
L0590  cbz      x8, L0661
L0591  ldr      x9, [x19, #0xd0]
L0592  cbz      x9, L0661
L0593  ldr      x9, [x9, #0x70]
L0594  cbz      x9, L0661
L0595  ldr      w10, [x9, #0x10]
L0596  ldr      x23, [x8, #0x18]
L0597  cmp      w10, #2
L0598  b.ne     L0609
L0599  ldr      x0, [x29]
L0600  ldr      x24, [x9, #0x18]
L0601  ldr      w8, [x0, #0xe0]
L0602  cbnz     w8, L0604
L0603  bl       ext_00016
L0604  mov      x0, x23
L0605  mov      x1, x24
L0606  mov      x2, xzr
L0607  bl       FP::op_Addition
L0608  mov      x23, x0
L0609  ldr      x0, [x26]
L0610  ldr      w8, [x0, #0xe0]
L0611  cbnz     w8, L0613
L0612  bl       ext_00016
L0613  add      x0, sp, #0x250
L0614  mov      x1, xzr
L0615  bl       TSVector::get_sqrMagnitude
L0616  ldr      x8, [x29]
L0617  mov      x24, x0
L0618  ldr      w9, [x8, #0xe0]
L0619  cbnz     w9, L0622
L0620  mov      x0, x8
L0621  bl       ext_00016
L0622  mov      x0, x23
L0623  mov      x1, x23
L0624  mov      x2, xzr
L0625  bl       FP::op_Multiply
L0626  mov      x1, x0
L0627  mov      x0, x24
L0628  mov      x2, xzr
L0629  bl       FP::op_GreaterThan
L0630  tbz      w0, #0, L0646
L0631  ldr      x0, [x26]
L0632  ldr      w8, [x0, #0xe0]
L0633  cbnz     w8, L0635
L0634  bl       ext_00016
L0635  add      x8, sp, #0x1b0
L0636  add      x0, sp, #0x250
L0637  mov      x1, xzr
L0638  bl       TSVector::get_normalized
L0639  ldr      x8, [sp, #0x1c0]
L0640  ldr      q0, [sp, #0x1b0]
L0641  str      x8, [sp, #0x2a0]
L0642  str      q0, [sp, #0x290]
L0643  str      x8, [x20, #0x10]
L0644  str      q0, [x20]
L0645  b        L0647
L0646  str      x25, [x19, #0x2f8]
L0647  ldr      x8, [sp, #0x280]
L0648  ldr      q0, [sp, #0x270]
L0649  str      x8, [x22, #0x10]
L0650  str      q0, [x22]
L0651  ldr      x8, [sp, #0x280]
L0652  ldr      q0, [sp, #0x270]
L0653  str      x8, [x19, #0x180]
L0654  str      q0, [x19, #0x170]
L0655  ldrb     w8, [x28, #0x158]
L0656  cbz      w8, L0658
L0657  str      x25, [x19, #0x70]
L0658  mov      w8, #1
L0659  strb     w8, [x21]
L0660  b        L0118
L0661  bl       ext_00011

; 99606  FlyBullet::OnHitTarget(flyDir, actor, bulletRadius)
L0000  sub      sp, sp, #0x1f0
L0001  stp      x28, x27, [sp, #0x190]
L0002  stp      x26, x25, [sp, #0x1a0]
L0003  stp      x24, x23, [sp, #0x1b0]
L0004  stp      x22, x21, [sp, #0x1c0]
L0005  stp      x20, x19, [sp, #0x1d0]
L0006  stp      x29, x30, [sp, #0x1e0]
L0007  adrp     x21, ext_00000
L0008  ldrb     w8, [x21, #0xf05]
L0009  mov      x29, x3
L0010  mov      x19, x2
L0011  mov      x23, x1
L0012  mov      x20, x0
L0013  tbnz     w8, #0, L0034
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0x9f8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00241
L0018  ldr      x0, [x0, #0x40]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00241
L0021  ldr      x0, [x0, #0x48]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0x698]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00241
L0027  ldr      x0, [x0, #0x50]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00001
L0030  ldr      x0, [x0, #0x688]
L0031  bl       ext_00002
L0032  mov      w8, #1
L0033  strb     w8, [x21, #0xf05]
L0034  stp      xzr, xzr, [sp, #0x178]
L0035  str      xzr, [sp, #0x170]
L0036  cbz      x19, L0383
L0037  mov      x0, x19
L0038  mov      x1, xzr
L0039  bl       ActorEntity::get_IsDied
L0040  tbnz     w0, #0, L0375
L0041  ldr      x8, [x20, #0x10]
L0042  cbz      x8, L0383
L0043  ldr      x0, [x20, #0x140]
L0044  cbz      x0, L0050
L0045  ldr      x1, [x8, #0x20]
L0046  mov      x2, x19
L0047  mov      x3, xzr
L0048  bl       SkillShootPointNumLimit::CheckHitRecord
L0049  tbz      w0, #0, L0375
L0050  ldr      x8, [x20, #0xd0]
L0051  cbz      x8, L0383
L0052  ldr      x21, [x8, #0x68]
L0053  cbz      x21, L0383
L0054  ldr      w8, [x21, #0x14]
L0055  adrp     x24, ext_00001
L0056  ldr      x24, [x24, #0x698]
L0057  cmp      w8, #3
L0058  b.ne     L0066
L0059  ldr      x0, [x20, #0x510]
L0060  cbz      x0, L0383
L0061  mov      x1, xzr
L0062  bl       DamageInfo::Reset
L0063  ldr      x22, [x20, #0x510]
L0064  cbnz     x22, L0201
L0065  b        L0383
L0066  ldr      x25, [x20, #0x4e0]
L0067  cbz      x25, L0383
L0068  ldr      x8, [x20, #0x68]
L0069  ldr      x22, [x20, #0x4e8]
L0070  stp      x8, x19, [x25, #0x18]
L0071  ldr      w9, [x21, #0x10]
L0072  str      w9, [x25, #0x28]
L0073  ldr      w9, [x20, #0x4c]
L0074  str      w9, [x25, #0x10]
L0075  ldr      x9, [x20, #0x88]
L0076  cbz      x9, L0383
L0077  ldrsw    x10, [x21, #0x74]
L0078  ldr      w11, [x9, #0x18]
L0079  cmp      w10, w11
L0080  b.hs     L0384
L0081  ldr      x0, [x24]
L0082  add      x9, x9, x10, lsl #3
L0083  ldr      x27, [x9, #0x20]
L0084  ldr      w10, [x0, #0xe0]
L0085  cbnz     w10, L0089
L0086  bl       ext_00016
L0087  ldr      x0, [x24]
L0088  ldr      x8, [x20, #0x68]
L0089  cbz      x8, L0383
L0090  ldr      x8, [x8, #0x188]
L0091  cbz      x8, L0383
L0092  ldr      x8, [x8, #0x40]
L0093  cbz      x8, L0383
L0094  ldr      x9, [x0, #0xb8]
L0095  ldr      w1, [x21, #0x74]
L0096  mov      x0, x8
L0097  mov      x2, xzr
L0098  ldr      x26, [x9, #0x18]
L0099  bl       BattleGlobalAttrData::GetAddSkillAttrRatioVal
L0100  mov      x1, x0
L0101  mov      x0, x26
L0102  mov      x2, xzr
L0103  bl       FP::op_Addition
L0104  ldr      x8, [x20, #0x68]
L0105  cbz      x8, L0383
L0106  ldr      x8, [x8, #0x188]
L0107  str      x29, [sp, #0x18]
L0108  cbz      x8, L0383
L0109  ldr      x9, [x24]
L0110  mov      x28, x0
L0111  ldr      x0, [x8, #0x40]
L0112  str      x27, [sp, #0x10]
L0113  ldr      x9, [x9, #0xb8]
L0114  ldr      x29, [x9, #0x18]
L0115  cbz      x0, L0135
L0116  ldr      x8, [x20, #0xd8]
L0117  cbz      x8, L0383
L0118  ldr      w8, [x8, #0x174]
L0119  cmp      w8, #1
L0120  b.ne     L0135
L0121  ldr      w1, [x20, #0x104]
L0122  mov      x2, xzr
L0123  bl       BattleGlobalAttrData::CalcPierceDamageRatio
L0124  ldr      x8, [x24]
L0125  mov      x27, x0
L0126  ldr      w9, [x8, #0xe0]
L0127  cbnz     w9, L0130
L0128  mov      x0, x8
L0129  bl       ext_00016
L0130  mov      x0, x29
L0131  mov      x1, x27
L0132  mov      x2, xzr
L0133  bl       FP::op_Addition
L0134  mov      x29, x0
L0135  adrp     x8, ext_00241
L0136  ldr      x8, [x8, #0x9f8]
L0137  ldr      x0, [x8]
L0138  bl       ext_00004
L0139  mov      x1, xzr
L0140  mov      x27, x0
L0141  bl       DamageParam::.ctor
L0142  ldr      x8, [x20, #0xd0]
L0143  cbz      x8, L0383
L0144  ldr      x8, [x8, #0x48]
L0145  cbz      x8, L0383
L0146  cbz      x27, L0383
L0147  ldrb     w8, [x8, #0x26]
L0148  strb     w8, [x27, #0x10]
L0149  ldr      x8, [x20, #0x2c8]
L0150  str      x8, [x27, #0x18]
L0151  ldr      x0, [x24]
L0152  ldr      w24, [x20, #0x104]
L0153  ldr      x26, [x20, #0x2c0]
L0154  ldr      w8, [x0, #0xe0]
L0155  cbnz     w8, L0157
L0156  bl       ext_00016
L0157  mov      x0, x26
L0158  mov      x1, x28
L0159  mov      x2, xzr
L0160  bl       FP::op_Multiply
L0161  mov      x1, x29
L0162  mov      x2, xzr
L0163  bl       FP::op_Multiply
L0164  mov      x28, x0
L0165  cbz      w24, L0170
L0166  adrp     x24, ext_00001
L0167  ldr      x24, [x24, #0x698]
L0168  ldr      x29, [sp, #0x18]
L0169  b        L0188
L0170  ldr      x8, [x20, #0xd0]
L0171  ldr      x29, [sp, #0x18]
L0172  cbz      x8, L0383
L0173  adrp     x24, ext_00001
L0174  ldr      x8, [x8, #0x60]
L0175  ldr      x24, [x24, #0x698]
L0176  cbz      x8, L0383
L0177  ldr      x9, [x24]
L0178  ldr      x1, [x8, #0x1c8]
L0179  mov      x2, xzr
L0180  ldr      x9, [x9, #0xb8]
L0181  ldr      x0, [x9, #0x18]
L0182  bl       FP::op_Addition
L0183  mov      x1, x0
L0184  mov      x0, x28
L0185  mov      x2, xzr
L0186  bl       FP::op_Multiply
L0187  mov      x28, x0
L0188  ldr      x8, [x20, #0x10]
L0189  cbz      x8, L0383
L0190  ldr      x0, [x8, #0x60]
L0191  cbz      x0, L0383
L0192  ldrb     w5, [x20, #0x440]
L0193  ldr      x4, [sp, #0x10]
L0194  mov      x1, x25
L0195  mov      x2, x22
L0196  mov      x3, x28
L0197  mov      x6, x27
L0198  mov      x7, xzr
L0199  bl       SkillDamageHelper::CalWeaponDamage
L0200  cbz      x22, L0383
L0201  ldr      x8, [x20, #0x2c0]
L0202  adrp     x27, ext_00241
L0203  ldr      x27, [x27, #0x50]
L0204  str      x8, [x22, #0x78]
L0205  ldr      x0, [x27]
L0206  bl       ext_00030
L0207  cbz      x0, L0383
L0208  adrp     x8, ext_00241
L0209  ldr      x8, [x8, #0x40]
L0210  ldr      x1, [x8]
L0211  bl       ext_00058
L0212  ldr      x8, [x23, #0x10]
L0213  ldr      q0, [x23]
L0214  ldr      w2, [x20, #0x54]
L0215  str      x8, [sp, #0x160]
L0216  str      q0, [sp, #0x150]
L0217  cbz      x0, L0383
L0218  ldr      q0, [sp, #0x150]
L0219  ldr      x8, [sp, #0x160]
L0220  add      x3, sp, #0x130
L0221  mov      x1, x19
L0222  mov      x4, x22
L0223  mov      x5, xzr
L0224  mov      x25, x0
L0225  str      q0, [sp, #0x130]
L0226  str      x8, [sp, #0x140]
L0227  bl       SkillTriggleShootData::Set
L0228  ldr      x8, [x20, #0x30]
L0229  cbz      x8, L0383
L0230  adrp     x28, ext_00001
L0231  ldr      x28, [x28, #0x688]
L0232  ldr      x9, [x8, #0x48]
L0233  ldur     q0, [x8, #0x38]
L0234  add      x26, sp, #0xb8
L0235  ldr      x0, [x28]
L0236  str      x9, [sp, #0x120]
L0237  str      q0, [sp, #0x110]
L0238  ldr      w8, [x0, #0xe0]
L0239  cbnz     w8, L0241
L0240  bl       ext_00016
L0241  add      x8, sp, #0xf0
L0242  mov      x0, x23
L0243  mov      x1, xzr
L0244  bl       TSVector::get_normalized
L0245  ldr      x8, [sp, #0x100]
L0246  ldr      q0, [sp, #0xf0]
L0247  add      x0, sp, #0xd0
L0248  mov      x1, x29
L0249  str      x8, [sp, #0xe0]
L0250  add      x8, sp, #0xf0
L0251  mov      x2, xzr
L0252  str      q0, [sp, #0xd0]
L0253  bl       TSVector::op_Multiply
L0254  ldr      x8, [sp, #0x100]
L0255  ldr      q0, [sp, #0xf0]
L0256  ldr      q1, [sp, #0x110]
L0257  ldr      x9, [sp, #0x120]
L0258  str      x8, [sp, #0x90]
L0259  add      x8, sp, #0xb8
L0260  add      x0, sp, #0xa0
L0261  add      x1, sp, #0x80
L0262  mov      x2, xzr
L0263  str      q0, [sp, #0x80]
L0264  str      q1, [sp, #0xa0]
L0265  str      x9, [sp, #0xb0]
L0266  bl       TSVector::op_Addition
L0267  ldr      x8, [sp, #0xc8]
L0268  ldr      q0, [x26]
L0269  str      x8, [sp, #0x100]
L0270  str      q0, [sp, #0xf0]
L0271  str      x8, [x25, #0x30]
L0272  str      q0, [x25, #0x20]
L0273  ldr      x8, [x20, #0x30]
L0274  cbz      x8, L0383
L0275  ldr      x9, [x8, #0x88]
L0276  ldur     q0, [x8, #0x78]
L0277  mov      w8, #1
L0278  strb     w8, [x25, #0x50]
L0279  str      x9, [x25, #0x48]
L0280  stur     q0, [x25, #0x38]
L0281  ldr      x0, [x20, #0x80]
L0282  cbz      x0, L0383
L0283  ldp      w1, w3, [x20, #0x4c]
L0284  mov      x2, x25
L0285  mov      x4, xzr
L0286  bl       SkillRepeatMgr::TriggerShootEvent
L0287  ldr      x0, [x27]
L0288  bl       ext_00030
L0289  cbz      x0, L0383
L0290  adrp     x8, ext_00241
L0291  ldr      x8, [x8, #0x48]
L0292  mov      x1, x25
L0293  ldr      x2, [x8]
L0294  bl       ext_00065
L0295  ldr      w8, [x21, #0x38]
L0296  cmp      w8, #1
L0297  b.ne     L0303
L0298  ldr      x8, [x23, #0x10]
L0299  ldr      q0, [x23]
L0300  str      x8, [sp, #0x180]
L0301  str      q0, [sp, #0x170]
L0302  b        L0360
L0303  ldr      x8, [x20, #0x68]
L0304  cbz      x8, L0383
L0305  ldr      x8, [x8, #0x30]
L0306  cbz      x8, L0383
L0307  ldr      x9, [x8, #0x48]
L0308  ldur     q0, [x8, #0x38]
L0309  add      x8, sp, #0xf0
L0310  mov      x0, x19
L0311  mov      x1, xzr
L0312  str      x9, [sp, #0x160]
L0313  str      q0, [sp, #0x150]
L0314  bl       ActorEntity::get_Position
L0315  ldr      q0, [sp, #0xf0]
L0316  ldr      x8, [sp, #0x100]
L0317  ldr      x0, [x28]
L0318  str      q0, [sp, #0x110]
L0319  str      x8, [sp, #0x120]
L0320  ldr      w8, [x0, #0xe0]
L0321  cbnz     w8, L0323
L0322  bl       ext_00016
L0323  ldr      x8, [sp, #0x160]
L0324  ldr      q0, [sp, #0x150]
L0325  ldr      q1, [sp, #0x110]
L0326  ldr      x9, [sp, #0x120]
L0327  str      x8, [sp, #0x70]
L0328  add      x8, sp, #0xb8
L0329  add      x0, sp, #0x60
L0330  add      x1, sp, #0x40
L0331  mov      x2, xzr
L0332  str      q0, [sp, #0x60]
L0333  str      q1, [sp, #0x40]
L0334  str      x9, [sp, #0x50]
L0335  bl       TSVector::op_Subtraction
L0336  ldr      q0, [x26]
L0337  ldr      x8, [sp, #0xc8]
L0338  ldr      x0, [x24]
L0339  str      q0, [sp, #0xf0]
L0340  str      x8, [sp, #0x100]
L0341  ldr      w8, [x0, #0xe0]
L0342  cbnz     w8, L0344
L0343  bl       ext_00016
L0344  mov      w0, #-1
L0345  mov      x1, xzr
L0346  bl       FP::op_Implicit
L0347  ldr      x8, [sp, #0x100]
L0348  ldr      q0, [sp, #0xf0]
L0349  mov      x1, x0
L0350  add      x0, sp, #0x20
L0351  str      x8, [sp, #0x30]
L0352  add      x8, sp, #0xb8
L0353  mov      x2, xzr
L0354  str      q0, [sp, #0x20]
L0355  bl       TSVector::op_Multiply
L0356  ldr      q0, [x26]
L0357  ldr      x8, [sp, #0xc8]
L0358  str      q0, [sp, #0x170]
L0359  str      x8, [sp, #0x180]
L0360  ldr      x8, [sp, #0x180]
L0361  ldr      q0, [sp, #0x170]
L0362  str      x8, [x22, #0x40]
L0363  str      q0, [x22, #0x30]
L0364  ldrb     w8, [x20, #0x2d4]
L0365  cbz      w8, L0367
L0366  ldrb     w8, [x20, #0x2e8]
L0367  strb     w8, [x22, #0xac]
L0368  ldr      x1, [x20, #0x68]
L0369  ldr      x4, [x20, #0x90]
L0370  mov      x0, x19
L0371  mov      x2, x22
L0372  mov      x3, x21
L0373  mov      x5, xzr
L0374  bl       ActorEntityEventHelper::SendSkillImpacted
L0375  ldp      x29, x30, [sp, #0x1e0]
L0376  ldp      x20, x19, [sp, #0x1d0]
L0377  ldp      x22, x21, [sp, #0x1c0]
L0378  ldp      x24, x23, [sp, #0x1b0]
L0379  ldp      x26, x25, [sp, #0x1a0]
L0380  ldp      x28, x27, [sp, #0x190]
L0381  add      sp, sp, #0x1f0
L0382  ret
L0383  bl       ext_00011
L0384  bl       ext_00012

; 99607  FlyBullet::CheckBulletHit(nowTime, prevPos, hasReflect, currPos, currFlyDir, isFlyBacking)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  sub      sp, sp, #0x210
L0007  adrp     x21, ext_00000
L0008  ldrb     w8, [x21, #0xf06]
L0009  mov      w24, w6
L0010  mov      x20, x4
L0011  mov      x19, x3
L0012  mov      x25, x2
L0013  mov      x22, x1
L0014  mov      x23, x0
L0015  str      x5, [sp, #0x18]
L0016  tbnz     w8, #0, L0034
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x698]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xec8]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0xcb0]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00001
L0027  ldr      x0, [x0, #0xcb8]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00001
L0030  ldr      x0, [x0, #0x688]
L0031  bl       ext_00002
L0032  mov      w8, #1
L0033  strb     w8, [x21, #0xf06]
L0034  stp      xzr, xzr, [sp, #0x1f8]
L0035  str      xzr, [sp, #0x1f0]
L0036  stp      xzr, xzr, [sp, #0x1d8]
L0037  str      xzr, [sp, #0x1d0]
L0038  strb     wzr, [sp, #0x1cc]
L0039  strb     wzr, [x19]
L0040  ldr      x8, [x23, #0xd0]
L0041  cbz      x8, L0268
L0042  ldr      x29, [x8, #0x70]
L0043  cbz      x29, L0268
L0044  ldr      w28, [x29, #0x10]
L0045  cbz      w28, L0096
L0046  ldr      x8, [x20, #0x10]
L0047  ldr      q0, [x20]
L0048  adrp     x26, ext_00001
L0049  ldr      x26, [x26, #0x688]
L0050  str      x8, [sp, #0x1c0]
L0051  str      q0, [sp, #0x1b0]
L0052  ldr      x8, [x25, #0x10]
L0053  ldr      q0, [x25]
L0054  ldr      x0, [x26]
L0055  adrp     x21, ext_00001
L0056  str      x8, [sp, #0x1a0]
L0057  str      q0, [sp, #0x190]
L0058  ldr      w8, [x0, #0xe0]
L0059  ldr      x21, [x21, #0x698]
L0060  cbnz     w8, L0062
L0061  bl       ext_00016
L0062  ldr      x8, [sp, #0x1c0]
L0063  ldr      q0, [sp, #0x1b0]
L0064  ldr      q1, [sp, #0x190]
L0065  ldr      x9, [sp, #0x1a0]
L0066  str      x8, [sp, #0x170]
L0067  add      x8, sp, #0x178
L0068  add      x0, sp, #0x160
L0069  add      x1, sp, #0x140
L0070  mov      x2, xzr
L0071  str      q0, [sp, #0x160]
L0072  str      q1, [sp, #0x140]
L0073  str      x9, [sp, #0x150]
L0074  bl       TSVector::op_Subtraction
L0075  add      x8, sp, #0x79
L0076  ldur     q0, [x8, #0xff]
L0077  ldr      x8, [sp, #0x188]
L0078  add      x0, sp, #0x1f0
L0079  mov      x1, xzr
L0080  str      q0, [sp, #0x1f0]
L0081  str      x8, [sp, #0x200]
L0082  bl       TSVector::get_magnitude
L0083  ldr      x8, [x21]
L0084  mov      x27, x0
L0085  ldr      w9, [x8, #0xe0]
L0086  cbnz     w9, L0090
L0087  mov      x0, x8
L0088  bl       ext_00016
L0089  ldr      x8, [x21]
L0090  ldr      x8, [x8, #0xb8]
L0091  mov      x0, x27
L0092  mov      x2, xzr
L0093  ldr      x1, [x8, #0x68]
L0094  bl       FP::op_LessThanOrEqual
L0095  tbz      w0, #0, L0105
L0096  mov      w0, #1
L0097  add      sp, sp, #0x210
L0098  ldp      x29, x30, [sp, #0x50]
L0099  ldp      x20, x19, [sp, #0x40]
L0100  ldp      x22, x21, [sp, #0x30]
L0101  ldp      x24, x23, [sp, #0x20]
L0102  ldp      x26, x25, [sp, #0x10]
L0103  ldp      x28, x27, [sp], #0x60
L0104  ret
L0105  ldr      q0, [sp, #0x1f0]
L0106  ldr      x8, [sp, #0x200]
L0107  ldr      x0, [x26]
L0108  str      q0, [sp, #0x1b0]
L0109  str      x8, [sp, #0x1c0]
L0110  ldr      w8, [x0, #0xe0]
L0111  cbnz     w8, L0113
L0112  bl       ext_00016
L0113  ldr      x8, [sp, #0x1c0]
L0114  ldr      q0, [sp, #0x1b0]
L0115  add      x0, sp, #0x120
L0116  mov      x1, x27
L0117  str      x8, [sp, #0x130]
L0118  add      x8, sp, #0x190
L0119  mov      x2, xzr
L0120  str      q0, [sp, #0x120]
L0121  bl       TSVector::op_Division
L0122  ldr      q0, [sp, #0x190]
L0123  ldr      x8, [sp, #0x1a0]
L0124  str      q0, [sp, #0x1d0]
L0125  str      x8, [sp, #0x1e0]
L0126  ldr      x8, [x23, #0xd0]
L0127  cbz      x8, L0268
L0128  ldr      x26, [x29, #0x18]
L0129  ldr      x21, [x8, #0x60]
L0130  strb     wzr, [sp, #0x1cc]
L0131  ldr      x0, [x23, #0x2f8]
L0132  mov      x1, xzr
L0133  mov      x2, xzr
L0134  bl       ActorEntity::op_Inequality
L0135  tbz      w0, #0, L0139
L0136  ldr      x3, [x23, #0x2f8]
L0137  str      xzr, [x23, #0x2f8]
L0138  b        L0209
L0139  cbz      x21, L0268
L0140  ldrb     w8, [x21, #0x15a]
L0141  cbz      w8, L0160
L0142  cmp      w28, #1
L0143  b.ne     L0192
L0144  ldr      x8, [x25, #0x10]
L0145  ldr      q0, [x25]
L0146  ldr      q1, [sp, #0x1d0]
L0147  ldr      x9, [sp, #0x1e0]
L0148  str      x8, [sp, #0x110]
L0149  str      q0, [sp, #0x100]
L0150  str      q1, [sp, #0xe0]
L0151  str      x9, [sp, #0xf0]
L0152  ldr      x4, [x23, #0x70]
L0153  add      x1, sp, #0x100
L0154  add      x2, sp, #0xe0
L0155  mov      x0, x23
L0156  mov      x3, x27
L0157  bl       Bullet::CheckRaycastTarget
L0158  tbnz     w0, #0, L0208
L0159  b        L0218
L0160  ldr      x8, [x23, #0x518]
L0161  cbz      x8, L0268
L0162  ldp      w2, w9, [x8, #0x18]
L0163  add      w9, w9, #1
L0164  cmp      w2, #1
L0165  stp      wzr, w9, [x8, #0x18]
L0166  b.lt     L0171
L0167  ldr      x0, [x8, #0x10]
L0168  mov      w1, wzr
L0169  mov      x3, xzr
L0170  bl       ext_00059
L0171  cmp      w28, #1
L0172  add      x28, x23, #0x518
L0173  b.ne     L0223
L0174  ldr      x8, [x25, #0x10]
L0175  ldr      q0, [x25]
L0176  ldr      q1, [sp, #0x1d0]
L0177  ldr      x9, [sp, #0x1e0]
L0178  str      x8, [sp, #0x90]
L0179  str      q0, [sp, #0x80]
L0180  str      q1, [sp, #0x60]
L0181  str      x9, [sp, #0x70]
L0182  ldr      w5, [x29, #0x20]
L0183  ldr      x6, [x23, #0x68]
L0184  add      x1, sp, #0x80
L0185  add      x2, sp, #0x60
L0186  mov      x0, x23
L0187  mov      x3, x27
L0188  mov      x4, x28
L0189  bl       Bullet::CheckRaycastActor
L0190  tbz      w0, #0, L0218
L0191  b        L0241
L0192  ldr      x8, [x25, #0x10]
L0193  ldr      q0, [x25]
L0194  ldr      q1, [sp, #0x1d0]
L0195  ldr      x9, [sp, #0x1e0]
L0196  str      x8, [sp, #0xd0]
L0197  str      q0, [sp, #0xc0]
L0198  str      q1, [sp, #0xa0]
L0199  str      x9, [sp, #0xb0]
L0200  ldr      x5, [x23, #0x70]
L0201  add      x1, sp, #0xc0
L0202  add      x3, sp, #0xa0
L0203  mov      x0, x23
L0204  mov      x2, x26
L0205  mov      x4, x27
L0206  bl       Bullet::CheckSphereCastTarget
L0207  tbz      w0, #0, L0218
L0208  ldr      x3, [x23, #0x70]
L0209  ldr      x2, [sp, #0x18]
L0210  and      w6, w24, #1
L0211  add      x5, sp, #0x1cc
L0212  mov      x0, x23
L0213  mov      x1, x22
L0214  mov      x4, x20
L0215  mov      x7, x26
L0216  bl       FlyBullet::ProcessHitActor
L0217  tbz      w0, #0, L0270
L0218  ldrb     w8, [sp, #0x1cc]
L0219  mov      w0, #1
L0220  cbz      w8, L0097
L0221  strb     w0, [x19]
L0222  b        L0097
L0223  ldr      x8, [x25, #0x10]
L0224  ldr      q0, [x25]
L0225  ldr      q1, [sp, #0x1d0]
L0226  ldr      x9, [sp, #0x1e0]
L0227  str      x8, [sp, #0x50]
L0228  str      q0, [sp, #0x40]
L0229  str      q1, [sp, #0x20]
L0230  str      x9, [sp, #0x30]
L0231  ldr      w6, [x29, #0x20]
L0232  ldr      x7, [x23, #0x68]
L0233  add      x1, sp, #0x40
L0234  add      x3, sp, #0x20
L0235  mov      x0, x23
L0236  mov      x2, x26
L0237  mov      x4, x27
L0238  mov      x5, x28
L0239  bl       Bullet::CheckSphereCastActor
L0240  tbz      w0, #0, L0218
L0241  ldr      x0, [x28]
L0242  cbz      x0, L0268
L0243  ldr      w8, [x0, #0x18]
L0244  subs     w27, w8, #1
L0245  b.lt     L0270
L0246  adrp     x29, ext_00001
L0247  ldr      x29, [x29, #0xcb8]
L0248  mov      w25, wzr
L0249  mov      w21, wzr
L0250  ldr      x2, [x29]
L0251  mov      w1, w25
L0252  bl       ext_00039
L0253  ldr      x2, [sp, #0x18]
L0254  mov      x3, x0
L0255  and      w6, w24, #1
L0256  add      x5, sp, #0x1cc
L0257  mov      x0, x23
L0258  mov      x1, x22
L0259  mov      x4, x20
L0260  mov      x7, x26
L0261  bl       FlyBullet::ProcessHitActor
L0262  cmp      w27, w25
L0263  orr      w21, w21, w0
L0264  b.eq     L0269
L0265  ldr      x0, [x28]
L0266  add      w25, w25, #1
L0267  cbnz     x0, L0250
L0268  bl       ext_00011
L0269  tbnz     w21, #0, L0218
L0270  mov      w0, wzr
L0271  b        L0097

; 99608  FlyBullet::TriggerFlyBack()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0xd0]
L0002  cbz      x8, L0013
L0003  ldr      x8, [x8, #0x60]
L0004  cbz      x8, L0013
L0005  ldr      x9, [x8, #0xa8]
L0006  ldr      x8, [x0, #0x10]
L0007  str      x9, [x0, #0x2d8]
L0008  cbz      x8, L0013
L0009  ldr      x8, [x8, #0x20]
L0010  str      x8, [x0, #0x2e0]
L0011  ldr      x30, [sp], #0x10
L0012  ret
L0013  bl       ext_00011

; 99609  FlyBullet::OnDestroy()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xf07]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xf07]
L0011  mov      x0, x19
L0012  bl       FlyBullet::StopRandomChangeDir
L0013  ldrb     w8, [x19, #0x361]
L0014  cbz      w8, L0020
L0015  ldr      x0, [x19, #0x368]
L0016  cbz      x0, L0043
L0017  mov      x1, xzr
L0018  bl       ShootPointDamageFunc::Destroy
L0019  strb     wzr, [x19, #0x361]
L0020  adrp     x8, ext_00001
L0021  ldr      x8, [x8, #0x698]
L0022  str      xzr, [x19, #0x140]
L0023  str      xzr, [x19, #0x460]
L0024  ldr      x0, [x8]
L0025  ldr      w8, [x0, #0xe0]
L0026  cbnz     w8, L0028
L0027  bl       ext_00016
L0028  mov      w0, wzr
L0029  mov      x1, xzr
L0030  bl       FP::op_Implicit
L0031  str      x0, [x19, #0x308]
L0032  mov      w0, wzr
L0033  mov      x1, xzr
L0034  bl       FP::op_Implicit
L0035  ldr      x8, [x19, #0x4e0]
L0036  str      x0, [x19, #0x310]
L0037  cbz      x8, L0043
L0038  ldp      x19, x30, [sp, #0x10]
L0039  mov      x0, x8
L0040  mov      x1, xzr
L0041  ldr      x20, [sp], #0x20
L0042  b        HitInfo::Reset
L0043  bl       ext_00011

; 99610  FlyBullet::CalcBezierPos(t)
L0000  sub      sp, sp, #0x1d0
L0001  stp      x28, x27, [sp, #0x170]
L0002  stp      x26, x25, [sp, #0x180]
L0003  stp      x24, x23, [sp, #0x190]
L0004  stp      x22, x21, [sp, #0x1a0]
L0005  stp      x20, x19, [sp, #0x1b0]
L0006  stp      x29, x30, [sp, #0x1c0]
L0007  adrp     x21, ext_00000
L0008  ldrb     w9, [x21, #0xf08]
L0009  mov      x20, x1
L0010  mov      x22, x0
L0011  mov      x19, x8
L0012  tbnz     w9, #0, L0030
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0xb30]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0xb20]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00202
L0020  ldr      x0, [x0, #0xb28]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00241
L0023  ldr      x0, [x0, #0x9d0]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00001
L0026  ldr      x0, [x0, #0x688]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x21, #0xf08]
L0030  adrp     x24, ext_00001
L0031  ldr      x8, [x22, #0x3d8]
L0032  ldr      x24, [x24, #0x688]
L0033  cbz      x8, L0210
L0034  ldr      w25, [x8, #0x18]
L0035  cbz      w25, L0210
L0036  ldr      x21, [x22, #0x520]
L0037  cbz      x21, L0228
L0038  ldr      w8, [x21, #0x18]
L0039  cmp      w8, w25
L0040  b.ge     L0086
L0041  adrp     x23, ext_00202
L0042  ldr      x23, [x23, #0xb30]
L0043  mov      w26, #0x18
L0044  ldr      x0, [x24]
L0045  ldr      w9, [x0, #0xe0]
L0046  cbnz     w9, L0050
L0047  bl       ext_00016
L0048  ldr      x0, [x24]
L0049  ldr      w8, [x21, #0x18]
L0050  ldr      x9, [x0, #0xb8]
L0051  ldr      x10, [x9, #0x48]
L0052  ldur     q0, [x9, #0x38]
L0053  str      x10, [sp, #0x140]
L0054  str      q0, [sp, #0x130]
L0055  ldr      w11, [x21, #0x1c]
L0056  ldr      x9, [x21, #0x10]
L0057  ldr      x10, [x23]
L0058  add      w11, w11, #1
L0059  str      w11, [x21, #0x1c]
L0060  cbz      x9, L0228
L0061  ldr      w11, [x9, #0x18]
L0062  cmp      w8, w11
L0063  b.hs     L0073
L0064  add      w10, w8, #1
L0065  str      w10, [x21, #0x18]
L0066  ldr      x10, [sp, #0x140]
L0067  ldr      q0, [sp, #0x130]
L0068  nop
L0069  smaddl   x8, w8, w26, x9
L0070  str      x10, [x8, #0x30]
L0071  str      q0, [x8, #0x20]
L0072  b        L0083
L0073  ldr      x8, [x10, #0x20]
L0074  ldr      q0, [sp, #0x130]
L0075  ldr      x9, [sp, #0x140]
L0076  add      x1, sp, #0x150
L0077  ldr      x8, [x8, #0xc0]
L0078  mov      x0, x21
L0079  ldr      x2, [x8, #0x70]
L0080  str      q0, [sp, #0x150]
L0081  str      x9, [sp, #0x160]
L0082  bl       ext_00289
L0083  ldr      w8, [x21, #0x18]
L0084  cmp      w8, w25
L0085  b.lt     L0044
L0086  adrp     x26, ext_00202
L0087  ldr      x26, [x26, #0xb28]
L0088  cmp      w25, #1
L0089  b.lt     L0201
L0090  adrp     x27, ext_00241
L0091  ldr      x27, [x27, #0x9d0]
L0092  mov      w23, wzr
L0093  ldr      x0, [x22, #0x3d8]
L0094  cbz      x0, L0228
L0095  ldr      x2, [x26]
L0096  add      x8, sp, #0x150
L0097  mov      w1, w23
L0098  bl       ext_00290
L0099  ldr      x8, [sp, #0x160]
L0100  ldr      q0, [sp, #0x150]
L0101  ldr      x3, [x27]
L0102  add      x2, sp, #0x150
L0103  mov      x0, x21
L0104  mov      w1, w23
L0105  str      x8, [sp, #0x120]
L0106  str      q0, [sp, #0x110]
L0107  str      q0, [sp, #0x150]
L0108  str      x8, [sp, #0x160]
L0109  bl       ext_00309
L0110  add      w23, w23, #1
L0111  cmp      w25, w23
L0112  b.ne     L0093
L0113  cmp      w25, #2
L0114  b.lt     L0201
L0115  mov      w22, wzr
L0116  mov      w28, w25
L0117  sub      w25, w25, #1
L0118  ldr      x2, [x26]
L0119  add      x8, sp, #0x150
L0120  mov      x0, x21
L0121  mov      w1, w22
L0122  bl       ext_00290
L0123  ldr      x8, [sp, #0x160]
L0124  ldr      q0, [sp, #0x150]
L0125  ldr      x2, [x26]
L0126  add      w23, w22, #1
L0127  str      x8, [sp, #0x140]
L0128  add      x8, sp, #0x150
L0129  mov      x0, x21
L0130  mov      w1, w23
L0131  str      q0, [sp, #0x130]
L0132  bl       ext_00290
L0133  ldr      x8, [sp, #0x160]
L0134  ldr      q0, [sp, #0x150]
L0135  ldr      x2, [x26]
L0136  mov      x0, x21
L0137  str      x8, [sp, #0x100]
L0138  add      x8, sp, #0x150
L0139  mov      w1, w22
L0140  str      q0, [sp, #0xf0]
L0141  bl       ext_00290
L0142  ldr      q0, [sp, #0x150]
L0143  ldr      x8, [sp, #0x160]
L0144  ldr      x0, [x24]
L0145  str      q0, [sp, #0xd0]
L0146  str      x8, [sp, #0xe0]
L0147  ldr      w8, [x0, #0xe0]
L0148  cbnz     w8, L0150
L0149  bl       ext_00016
L0150  ldr      x8, [sp, #0x100]
L0151  ldr      q0, [sp, #0xf0]
L0152  ldr      q1, [sp, #0xd0]
L0153  ldr      x9, [sp, #0xe0]
L0154  str      x8, [sp, #0xc0]
L0155  add      x8, sp, #0x150
L0156  add      x0, sp, #0xb0
L0157  add      x1, sp, #0x90
L0158  mov      x2, xzr
L0159  str      q0, [sp, #0xb0]
L0160  str      q1, [sp, #0x90]
L0161  str      x9, [sp, #0xa0]
L0162  bl       TSVector::op_Subtraction
L0163  ldr      x8, [sp, #0x160]
L0164  ldr      q0, [sp, #0x150]
L0165  add      x0, sp, #0x70
L0166  mov      x1, x20
L0167  str      x8, [sp, #0x80]
L0168  add      x8, sp, #0x150
L0169  mov      x2, xzr
L0170  str      q0, [sp, #0x70]
L0171  bl       TSVector::op_Multiply
L0172  ldr      x8, [sp, #0x160]
L0173  ldr      q0, [sp, #0x150]
L0174  ldr      q1, [sp, #0x130]
L0175  ldr      x9, [sp, #0x140]
L0176  str      x8, [sp, #0x40]
L0177  add      x8, sp, #0x150
L0178  add      x0, sp, #0x50
L0179  add      x1, sp, #0x30
L0180  mov      x2, xzr
L0181  str      q0, [sp, #0x30]
L0182  str      q1, [sp, #0x50]
L0183  str      x9, [sp, #0x60]
L0184  bl       TSVector::op_Addition
L0185  ldr      x8, [sp, #0x160]
L0186  ldr      q0, [sp, #0x150]
L0187  ldr      x3, [x27]
L0188  add      x2, sp, #0x150
L0189  mov      x0, x21
L0190  mov      w1, w22
L0191  str      x8, [sp, #0x20]
L0192  str      q0, [sp, #0x10]
L0193  str      q0, [sp, #0x150]
L0194  str      x8, [sp, #0x160]
L0195  bl       ext_00309
L0196  cmp      w23, w25
L0197  mov      w22, w23
L0198  b.ne     L0118
L0199  cmp      w28, #3
L0200  b.ge     L0115
L0201  ldr      x2, [x26]
L0202  add      x8, sp, #0x150
L0203  mov      x0, x21
L0204  mov      w1, wzr
L0205  bl       ext_00290
L0206  ldr      x8, [sp, #0x160]
L0207  ldr      q0, [sp, #0x150]
L0208  str      x8, [x19, #0x10]
L0209  b        L0219
L0210  ldr      x0, [x24]
L0211  ldr      w8, [x0, #0xe0]
L0212  cbnz     w8, L0215
L0213  bl       ext_00016
L0214  ldr      x0, [x24]
L0215  ldr      x8, [x0, #0xb8]
L0216  ldr      x9, [x8, #0x48]
L0217  ldur     q0, [x8, #0x38]
L0218  str      x9, [x19, #0x10]
L0219  str      q0, [x19]
L0220  ldp      x29, x30, [sp, #0x1c0]
L0221  ldp      x20, x19, [sp, #0x1b0]
L0222  ldp      x22, x21, [sp, #0x1a0]
L0223  ldp      x24, x23, [sp, #0x190]
L0224  ldp      x26, x25, [sp, #0x180]
L0225  ldp      x28, x27, [sp, #0x170]
L0226  add      sp, sp, #0x1d0
L0227  ret
L0228  bl       ext_00011

; 99611  FlyBullet::RefreshBezierPos(firstPos, secondPos)
L0000  sub      sp, sp, #0x140
L0001  stp      x28, x27, [sp, #0xe0]
L0002  stp      x26, x25, [sp, #0xf0]
L0003  stp      x24, x23, [sp, #0x100]
L0004  stp      x22, x21, [sp, #0x110]
L0005  stp      x20, x19, [sp, #0x120]
L0006  stp      x29, x30, [sp, #0x130]
L0007  adrp     x22, ext_00000
L0008  ldrb     w8, [x22, #0xf09]
L0009  mov      x19, x2
L0010  mov      x20, x1
L0011  mov      x21, x0
L0012  tbnz     w8, #0, L0027
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x9c8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0x688]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0xf08]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x22, #0xf09]
L0027  ldr      x8, [x21, #0x320]
L0028  cbz      x8, L0228
L0029  ldr      w8, [x8, #0x14]
L0030  cmp      w8, #2
L0031  b.ne     L0220
L0032  ldr      x0, [x21, #0x68]
L0033  mov      x1, xzr
L0034  mov      x2, xzr
L0035  bl       ActorEntity::op_Inequality
L0036  tbz      w0, #0, L0220
L0037  ldr      x0, [x21, #0x68]
L0038  cbz      x0, L0220
L0039  adrp     x9, ext_00001
L0040  ldr      x9, [x9, #0x9c8]
L0041  ldr      x8, [x0]
L0042  adrp     x27, ext_00001
L0043  ldr      x10, [x9]
L0044  ldrb     w9, [x8, #0x130]
L0045  ldrb     w11, [x10, #0x130]
L0046  ldr      x27, [x27, #0x688]
L0047  cmp      w9, w11
L0048  b.lo     L0054
L0049  ldr      x12, [x8, #0xc8]
L0050  add      x11, x12, x11, lsl #3
L0051  ldur     x11, [x11, #-8]
L0052  cmp      x11, x10
L0053  b.eq     L0101
L0054  adrp     x10, ext_00001
L0055  ldr      x10, [x10, #0xf08]
L0056  ldr      x10, [x10]
L0057  ldrb     w11, [x10, #0x130]
L0058  cmp      w9, w11
L0059  b.lo     L0220
L0060  ldr      x8, [x8, #0xc8]
L0061  add      x8, x8, x11, lsl #3
L0062  ldur     x8, [x8, #-8]
L0063  cmp      x8, x10
L0064  csel     x0, x0, xzr, eq
L0065  b.ne     L0220
L0066  cbz      x0, L0228
L0067  ldr      x8, [x0]
L0068  ldr      x9, [x8, #0x288]
L0069  ldr      x1, [x8, #0x290]
L0070  add      x8, sp, #0xa0
L0071  blr      x9
L0072  ldr      q0, [sp, #0xa0]
L0073  ldr      x8, [sp, #0xb0]
L0074  str      q0, [sp, #0xc0]
L0075  str      x8, [sp, #0xd0]
L0076  ldr      x8, [x21, #0xd8]
L0077  cbz      x8, L0228
L0078  ldr      x8, [x8, #0x70]
L0079  cbz      x8, L0228
L0080  ldr      x9, [x8, #0x50]
L0081  ldr      q0, [x8, #0x40]
L0082  ldr      x0, [x27]
L0083  str      x9, [sp, #0xb0]
L0084  str      q0, [sp, #0xa0]
L0085  ldr      w8, [x0, #0xe0]
L0086  cbnz     w8, L0088
L0087  bl       ext_00016
L0088  ldr      x8, [sp, #0xd0]
L0089  ldr      q0, [sp, #0xc0]
L0090  ldr      q1, [sp, #0xa0]
L0091  ldr      x9, [sp, #0xb0]
L0092  add      x22, sp, #0x88
L0093  str      x8, [sp, #0x40]
L0094  add      x8, sp, #0x88
L0095  add      x0, sp, #0x30
L0096  add      x1, sp, #0x10
L0097  str      q0, [sp, #0x30]
L0098  str      q1, [sp, #0x10]
L0099  str      x9, [sp, #0x20]
L0100  b        L0133
L0101  ldr      x9, [x8, #0x288]
L0102  ldr      x1, [x8, #0x290]
L0103  add      x8, sp, #0xa0
L0104  blr      x9
L0105  ldr      q0, [sp, #0xa0]
L0106  ldr      x8, [sp, #0xb0]
L0107  str      q0, [sp, #0xc0]
L0108  str      x8, [sp, #0xd0]
L0109  ldr      x8, [x21, #0xd8]
L0110  cbz      x8, L0228
L0111  ldr      x8, [x8, #0x70]
L0112  cbz      x8, L0228
L0113  ldr      x9, [x8, #0x50]
L0114  ldr      q0, [x8, #0x40]
L0115  ldr      x0, [x27]
L0116  str      x9, [sp, #0xb0]
L0117  str      q0, [sp, #0xa0]
L0118  ldr      w8, [x0, #0xe0]
L0119  cbnz     w8, L0121
L0120  bl       ext_00016
L0121  ldr      q0, [sp, #0xc0]
L0122  ldr      x8, [sp, #0xd0]
L0123  ldr      q1, [sp, #0xa0]
L0124  ldr      x9, [sp, #0xb0]
L0125  add      x22, sp, #0x88
L0126  str      q0, [sp, #0x70]
L0127  str      x8, [sp, #0x80]
L0128  str      q1, [sp, #0x50]
L0129  str      x9, [sp, #0x60]
L0130  add      x8, sp, #0x88
L0131  add      x0, sp, #0x70
L0132  add      x1, sp, #0x50
L0133  mov      x2, xzr
L0134  bl       TSVector::op_Addition
L0135  adrp     x28, ext_00001
L0136  ldr      x28, [x28, #0x698]
L0137  ldr      x23, [x22]
L0138  ldr      x22, [x22, #0x10]
L0139  ldr      x24, [x21, #0x410]
L0140  ldr      x0, [x28]
L0141  ldr      w8, [x0, #0xe0]
L0142  cbnz     w8, L0144
L0143  bl       ext_00016
L0144  mov      x0, x24
L0145  mov      x1, x23
L0146  mov      x2, xzr
L0147  bl       FP::op_Addition
L0148  mov      x24, x0
L0149  mov      w0, #2
L0150  mov      x1, xzr
L0151  bl       FP::op_Implicit
L0152  mov      x1, x0
L0153  mov      x0, x24
L0154  mov      x2, xzr
L0155  bl       FP::op_Division
L0156  ldr      x8, [x21, #0x320]
L0157  cbz      x8, L0228
L0158  ldr      x9, [x28]
L0159  mov      x24, x0
L0160  ldr      x0, [x8, #0x20]
L0161  mov      x2, xzr
L0162  ldr      x9, [x9, #0xb8]
L0163  ldr      x1, [x9, #0x30]
L0164  bl       FP::op_Equality
L0165  tbz      w0, #0, L0176
L0166  ldr      x0, [x28]
L0167  ldr      w8, [x0, #0xe0]
L0168  cbnz     w8, L0171
L0169  bl       ext_00016
L0170  ldr      x0, [x28]
L0171  ldr      x8, [x21, #0x320]
L0172  cbz      x8, L0228
L0173  ldr      x9, [x0, #0xb8]
L0174  add      x9, x9, #0x18
L0175  b        L0179
L0176  ldr      x8, [x21, #0x320]
L0177  cbz      x8, L0228
L0178  add      x9, x8, #0x20
L0179  ldr      x0, [x28]
L0180  ldr      x26, [x9]
L0181  ldr      x25, [x8, #0x18]
L0182  ldr      x21, [x21, #0x420]
L0183  ldr      w8, [x0, #0xe0]
L0184  cbnz     w8, L0186
L0185  bl       ext_00016
L0186  mov      x0, x22
L0187  mov      x1, x21
L0188  mov      x2, xzr
L0189  bl       FP::op_Subtraction
L0190  mov      x1, x26
L0191  mov      x2, xzr
L0192  bl       FP::op_Division
L0193  mov      x1, x0
L0194  mov      x0, x25
L0195  mov      x2, xzr
L0196  bl       FP::op_Addition
L0197  ldr      x9, [x28]
L0198  ldr      x8, [x27]
L0199  mov      x21, x0
L0200  ldr      x9, [x9, #0xb8]
L0201  ldr      w10, [x8, #0xe0]
L0202  ldr      x25, [x9, #0x30]
L0203  cbnz     w10, L0206
L0204  mov      x0, x8
L0205  bl       ext_00016
L0206  mov      x0, x20
L0207  mov      x1, x24
L0208  mov      x2, x25
L0209  mov      x3, x21
L0210  mov      x4, xzr
L0211  bl       TSVector::Set
L0212  ldr      x8, [x28]
L0213  mov      x0, x19
L0214  mov      x1, x23
L0215  mov      x3, x22
L0216  ldr      x8, [x8, #0xb8]
L0217  mov      x4, xzr
L0218  ldr      x2, [x8, #0x30]
L0219  bl       TSVector::Set
L0220  ldp      x29, x30, [sp, #0x130]
L0221  ldp      x20, x19, [sp, #0x120]
L0222  ldp      x22, x21, [sp, #0x110]
L0223  ldp      x24, x23, [sp, #0x100]
L0224  ldp      x26, x25, [sp, #0xf0]
L0225  ldp      x28, x27, [sp, #0xe0]
L0226  add      sp, sp, #0x140
L0227  ret
L0228  bl       ext_00011

; 99612  FlyBullet::GetBezierPosByType(rotate, xForward, firstPos, secondPos)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  sub      sp, sp, #0x1b0
L0007  adrp     x24, ext_00000
L0008  ldrb     w8, [x24, #0xf0a]
L0009  mov      x19, x4
L0010  mov      x20, x3
L0011  mov      w23, w2
L0012  mov      x22, x1
L0013  mov      x21, x0
L0014  tbnz     w8, #0, L0026
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x698]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00137
L0019  ldr      x0, [x0, #0x488]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0x688]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x24, #0xf0a]
L0026  ldr      x8, [x21, #0x320]
L0027  cbz      x8, L0275
L0028  ldr      w9, [x8, #0x14]
L0029  cmp      w9, #2
L0030  b.eq     L0065
L0031  adrp     x28, ext_00001
L0032  adrp     x27, ext_00001
L0033  ldr      x28, [x28, #0x698]
L0034  ldr      x27, [x27, #0x688]
L0035  cbnz     w9, L0076
L0036  ldr      x0, [x28]
L0037  ldr      x24, [x8, #0x40]
L0038  ldr      w9, [x0, #0xe0]
L0039  cbnz     w9, L0044
L0040  bl       ext_00016
L0041  ldr      x8, [x21, #0x320]
L0042  cbz      x8, L0275
L0043  ldr      x0, [x28]
L0044  ldr      x9, [x0, #0xb8]
L0045  ldr      x0, [x27]
L0046  ldr      x26, [x8, #0x48]
L0047  ldr      x25, [x9, #0x30]
L0048  ldr      w9, [x0, #0xe0]
L0049  cbnz     w9, L0051
L0050  bl       ext_00016
L0051  mov      x0, x20
L0052  mov      x1, x24
L0053  mov      x2, x25
L0054  mov      x3, x26
L0055  mov      x4, xzr
L0056  bl       TSVector::Set
L0057  ldr      x8, [x21, #0x320]
L0058  cbz      x8, L0275
L0059  ldr      x9, [x28]
L0060  ldp      x1, x3, [x8, #0x50]
L0061  mov      x0, x19
L0062  ldr      x9, [x9, #0xb8]
L0063  ldr      x2, [x9, #0x30]
L0064  b        L0137
L0065  mov      x0, x21
L0066  mov      x1, x20
L0067  mov      x2, x19
L0068  add      sp, sp, #0x1b0
L0069  ldp      x29, x30, [sp, #0x50]
L0070  ldp      x20, x19, [sp, #0x40]
L0071  ldp      x22, x21, [sp, #0x30]
L0072  ldp      x24, x23, [sp, #0x20]
L0073  ldp      x26, x25, [sp, #0x10]
L0074  ldp      x28, x27, [sp], #0x60
L0075  b        FlyBullet::RefreshBezierPos
L0076  ldr      x9, [x21, #0x10]
L0077  cbz      x9, L0275
L0078  ldr      x0, [x9, #0x30]
L0079  cbz      x0, L0275
L0080  ldp      x1, x2, [x8, #0x60]
L0081  mov      x3, xzr
L0082  bl       TSRandom::Next
L0083  ldr      x9, [x21, #0x10]
L0084  cbz      x9, L0275
L0085  ldr      x8, [x21, #0x320]
L0086  cbz      x8, L0275
L0087  mov      x24, x0
L0088  ldr      x0, [x9, #0x30]
L0089  cbz      x0, L0275
L0090  ldp      x1, x2, [x8, #0x70]
L0091  mov      x3, xzr
L0092  bl       TSRandom::Next
L0093  ldr      x8, [x28]
L0094  mov      x25, x0
L0095  ldr      w9, [x8, #0xe0]
L0096  cbnz     w9, L0100
L0097  mov      x0, x8
L0098  bl       ext_00016
L0099  ldr      x8, [x28]
L0100  ldr      x0, [x27]
L0101  ldr      x8, [x8, #0xb8]
L0102  ldr      w9, [x0, #0xe0]
L0103  ldr      x26, [x8, #0x30]
L0104  cbnz     w9, L0106
L0105  bl       ext_00016
L0106  mov      x0, x20
L0107  mov      x1, x24
L0108  mov      x2, x26
L0109  mov      x3, x25
L0110  mov      x4, xzr
L0111  bl       TSVector::Set
L0112  ldr      x9, [x21, #0x10]
L0113  cbz      x9, L0275
L0114  ldr      x8, [x21, #0x320]
L0115  cbz      x8, L0275
L0116  ldr      x0, [x9, #0x30]
L0117  cbz      x0, L0275
L0118  ldp      x1, x2, [x8, #0x80]
L0119  mov      x3, xzr
L0120  bl       TSRandom::Next
L0121  ldr      x9, [x21, #0x10]
L0122  cbz      x9, L0275
L0123  ldr      x8, [x21, #0x320]
L0124  cbz      x8, L0275
L0125  mov      x24, x0
L0126  ldr      x0, [x9, #0x30]
L0127  cbz      x0, L0275
L0128  ldp      x1, x2, [x8, #0x90]
L0129  mov      x3, xzr
L0130  bl       TSRandom::Next
L0131  ldr      x8, [x28]
L0132  mov      x3, x0
L0133  mov      x0, x19
L0134  mov      x1, x24
L0135  ldr      x8, [x8, #0xb8]
L0136  ldr      x2, [x8, #0x30]
L0137  mov      x4, xzr
L0138  bl       TSVector::Set
L0139  ldr      x8, [x21, #0x320]
L0140  cbz      x8, L0275
L0141  ldr      w8, [x8, #0xc4]
L0142  add      x24, sp, #0xd8
L0143  cmp      w8, #2
L0144  b.eq     L0194
L0145  cmp      w8, #1
L0146  b.ne     L0216
L0147  ldp      q1, q0, [x22]
L0148  adrp     x8, ext_00137
L0149  ldr      x8, [x8, #0x488]
L0150  stp      q1, q0, [sp, #0x190]
L0151  ldr      x9, [x20, #0x10]
L0152  ldr      q0, [x20]
L0153  ldr      x0, [x8]
L0154  str      x9, [sp, #0x180]
L0155  str      q0, [sp, #0x170]
L0156  ldr      w8, [x0, #0xe0]
L0157  cbnz     w8, L0159
L0158  bl       ext_00016
L0159  ldr      x8, [sp, #0x180]
L0160  ldp      q0, q1, [sp, #0x190]
L0161  ldr      q2, [sp, #0x170]
L0162  add      x0, sp, #0x110
L0163  str      x8, [sp, #0x100]
L0164  add      x8, sp, #0x130
L0165  add      x1, sp, #0xf0
L0166  mov      x2, xzr
L0167  stp      q0, q1, [sp, #0x110]
L0168  str      q2, [sp, #0xf0]
L0169  bl       TSQuaternion::op_Multiply
L0170  ldr      x8, [sp, #0x140]
L0171  ldr      q0, [sp, #0x130]
L0172  add      x0, sp, #0xb0
L0173  add      x1, sp, #0x90
L0174  str      x8, [sp, #0x160]
L0175  str      q0, [sp, #0x150]
L0176  str      x8, [x20, #0x10]
L0177  str      q0, [x20]
L0178  ldp      q1, q0, [x22]
L0179  mov      x2, xzr
L0180  stp      q1, q0, [sp, #0xb0]
L0181  ldr      x8, [x19, #0x10]
L0182  ldr      q0, [x19]
L0183  str      x8, [sp, #0xa0]
L0184  add      x8, sp, #0xd8
L0185  str      q0, [sp, #0x90]
L0186  bl       TSQuaternion::op_Multiply
L0187  ldr      x8, [sp, #0xe8]
L0188  ldr      q0, [x24]
L0189  str      x8, [sp, #0x140]
L0190  str      q0, [sp, #0x130]
L0191  str      x8, [x19, #0x10]
L0192  str      q0, [x19]
L0193  b        L0216
L0194  ldr      x0, [x28]
L0195  ldr      x22, [x20]
L0196  ldr      w8, [x0, #0xe0]
L0197  cbnz     w8, L0199
L0198  bl       ext_00016
L0199  mov      w0, w23
L0200  mov      x1, xzr
L0201  bl       FP::op_Implicit
L0202  mov      x1, x0
L0203  mov      x0, x22
L0204  mov      x2, xzr
L0205  bl       FP::op_Multiply
L0206  str      x0, [x20]
L0207  ldr      x22, [x19]
L0208  mov      w0, w23
L0209  mov      x1, xzr
L0210  bl       FP::op_Implicit
L0211  mov      x1, x0
L0212  mov      x0, x22
L0213  mov      x2, xzr
L0214  bl       FP::op_Multiply
L0215  str      x0, [x19]
L0216  ldr      x8, [x21, #0x420]
L0217  ldr      q0, [x21, #0x410]
L0218  ldr      x0, [x27]
L0219  add      x21, x21, #0x410
L0220  str      x8, [sp, #0x1a0]
L0221  str      q0, [sp, #0x190]
L0222  ldr      x8, [x20, #0x10]
L0223  ldr      q0, [x20]
L0224  str      x8, [sp, #0x180]
L0225  str      q0, [sp, #0x170]
L0226  ldr      w8, [x0, #0xe0]
L0227  cbnz     w8, L0229
L0228  bl       ext_00016
L0229  ldr      x8, [sp, #0x1a0]
L0230  ldr      q0, [sp, #0x190]
L0231  ldr      q1, [sp, #0x170]
L0232  ldr      x9, [sp, #0x180]
L0233  str      x8, [sp, #0x80]
L0234  add      x8, sp, #0x130
L0235  add      x0, sp, #0x70
L0236  add      x1, sp, #0x50
L0237  mov      x2, xzr
L0238  str      q0, [sp, #0x70]
L0239  str      q1, [sp, #0x50]
L0240  str      x9, [sp, #0x60]
L0241  bl       TSVector::op_Addition
L0242  ldr      x8, [sp, #0x140]
L0243  ldr      q0, [sp, #0x130]
L0244  add      x0, sp, #0x30
L0245  add      x1, sp, #0x10
L0246  str      x8, [sp, #0x160]
L0247  str      q0, [sp, #0x150]
L0248  str      x8, [x20, #0x10]
L0249  str      q0, [x20]
L0250  ldr      x8, [x21, #0x10]
L0251  ldr      q0, [x21]
L0252  mov      x2, xzr
L0253  str      x8, [sp, #0x40]
L0254  str      q0, [sp, #0x30]
L0255  ldr      x8, [x19, #0x10]
L0256  ldr      q0, [x19]
L0257  str      x8, [sp, #0x20]
L0258  add      x8, sp, #0xd8
L0259  str      q0, [sp, #0x10]
L0260  bl       TSVector::op_Addition
L0261  ldr      x8, [sp, #0xe8]
L0262  ldr      q0, [x24]
L0263  str      x8, [sp, #0x140]
L0264  str      q0, [sp, #0x130]
L0265  str      x8, [x19, #0x10]
L0266  str      q0, [x19]
L0267  add      sp, sp, #0x1b0
L0268  ldp      x29, x30, [sp, #0x50]
L0269  ldp      x20, x19, [sp, #0x40]
L0270  ldp      x22, x21, [sp, #0x30]
L0271  ldp      x24, x23, [sp, #0x20]
L0272  ldp      x26, x25, [sp, #0x10]
L0273  ldp      x28, x27, [sp], #0x60
L0274  ret
L0275  bl       ext_00011

; 99613  FlyBullet::SetScale(deltaTime)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xf0b]
L0006  mov      x20, x1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0xf0b]
L0014  ldr      x8, [x19, #0x460]
L0015  cbz      x8, L0036
L0016  ldr      w8, [x8, #0x10]
L0017  cbz      w8, L0036
L0018  adrp     x24, ext_00001
L0019  ldr      x24, [x24, #0x698]
L0020  ldr      x21, [x19, #0x458]
L0021  ldr      x0, [x24]
L0022  ldr      w8, [x0, #0xe0]
L0023  cbnz     w8, L0025
L0024  bl       ext_00016
L0025  mov      x0, x21
L0026  mov      x1, x20
L0027  mov      x2, xzr
L0028  bl       FP::op_Addition
L0029  ldr      x8, [x19, #0x460]
L0030  str      x0, [x19, #0x458]
L0031  cbz      x8, L0187
L0032  ldr      x1, [x8, #0x30]
L0033  mov      x2, xzr
L0034  bl       FP::op_LessThan
L0035  tbz      w0, #0, L0041
L0036  ldp      x19, x30, [sp, #0x30]
L0037  ldp      x21, x20, [sp, #0x20]
L0038  ldp      x23, x22, [sp, #0x10]
L0039  ldr      x24, [sp], #0x40
L0040  ret
L0041  ldr      x8, [x19, #0x460]
L0042  cbz      x8, L0187
L0043  ldr      x0, [x24]
L0044  ldr      x21, [x8, #0x38]
L0045  ldr      w9, [x0, #0xe0]
L0046  cbnz     w9, L0048
L0047  bl       ext_00016
L0048  mov      w0, wzr
L0049  mov      x1, xzr
L0050  bl       FP::op_Implicit
L0051  mov      x1, x0
L0052  mov      x0, x21
L0053  mov      x2, xzr
L0054  bl       FP::op_Equality
L0055  tbnz     w0, #0, L0069
L0056  ldr      x8, [x19, #0x460]
L0057  cbz      x8, L0187
L0058  ldr      x0, [x24]
L0059  ldr      x21, [x19, #0x458]
L0060  ldr      x22, [x8, #0x38]
L0061  ldr      w9, [x0, #0xe0]
L0062  cbnz     w9, L0064
L0063  bl       ext_00016
L0064  mov      x0, x21
L0065  mov      x1, x22
L0066  mov      x2, xzr
L0067  bl       FP::op_LessThan
L0068  tbz      w0, #0, L0105
L0069  ldr      x8, [x19, #0x460]
L0070  cbz      x8, L0187
L0071  ldr      x0, [x24]
L0072  ldr      w9, [x8, #0x10]
L0073  ldr      x21, [x19, #0x450]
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
L0095  ldr      x8, [x19, #0x368]
L0096  str      x0, [x19, #0x450]
L0097  cbz      x8, L0099
L0098  str      x0, [x8, #0xa8]
L0099  mov      x0, x19
L0100  ldp      x19, x30, [sp, #0x30]
L0101  ldp      x21, x20, [sp, #0x20]
L0102  ldp      x23, x22, [sp, #0x10]
L0103  ldr      x24, [sp], #0x40
L0104  b        FlyBullet::SetEffectScale
L0105  ldr      x8, [x19, #0x460]
L0106  cbz      x8, L0187
L0107  ldr      w9, [x8, #0x10]
L0108  cmp      w9, #3
L0109  b.ne     L0172
L0110  ldr      x0, [x24]
L0111  ldr      x21, [x19, #0x458]
L0112  ldr      x22, [x8, #0x38]
L0113  ldr      x23, [x8, #0x18]
L0114  ldr      w9, [x0, #0xe0]
L0115  cbnz     w9, L0117
L0116  bl       ext_00016
L0117  mov      x0, x22
L0118  mov      x1, x23
L0119  mov      x2, xzr
L0120  bl       FP::op_Addition
L0121  mov      x1, x0
L0122  mov      x0, x21
L0123  mov      x2, xzr
L0124  bl       FP::op_LessThan
L0125  tbnz     w0, #0, L0036
L0126  ldr      x8, [x19, #0x460]
L0127  cbz      x8, L0187
L0128  ldr      x0, [x24]
L0129  ldr      x21, [x19, #0x458]
L0130  ldr      x22, [x8, #0x38]
L0131  ldr      w9, [x0, #0xe0]
L0132  cbnz     w9, L0135
L0133  bl       ext_00016
L0134  ldr      x0, [x24]
L0135  ldr      x8, [x0, #0xb8]
L0136  mov      w0, #2
L0137  mov      x1, xzr
L0138  ldr      x23, [x8, #0x18]
L0139  bl       FP::op_Implicit
L0140  mov      x1, x0
L0141  mov      x0, x23
L0142  mov      x2, xzr
L0143  bl       FP::op_Multiply
L0144  mov      x1, x0
L0145  mov      x0, x22
L0146  mov      x2, xzr
L0147  bl       FP::op_Multiply
L0148  ldr      x8, [x19, #0x460]
L0149  cbz      x8, L0187
L0150  ldr      x1, [x8, #0x18]
L0151  mov      x2, xzr
L0152  bl       FP::op_Addition
L0153  mov      x1, x0
L0154  mov      x0, x21
L0155  mov      x2, xzr
L0156  bl       FP::op_LessThan
L0157  tbz      w0, #0, L0170
L0158  ldr      x8, [x19, #0x460]
L0159  cbz      x8, L0187
L0160  ldr      x0, [x24]
L0161  ldr      x21, [x19, #0x450]
L0162  ldr      x22, [x8, #0x28]
L0163  ldr      w9, [x0, #0xe0]
L0164  cbnz     w9, L0166
L0165  bl       ext_00016
L0166  mov      x0, x22
L0167  mov      x1, xzr
L0168  bl       FP::op_UnaryNegation
L0169  b        L0088
L0170  ldr      x8, [x19, #0x460]
L0171  cbz      x8, L0187
L0172  ldrb     w8, [x8, #0x40]
L0173  cbz      w8, L0036
L0174  ldr      x0, [x24]
L0175  ldr      w8, [x0, #0xe0]
L0176  cbnz     w8, L0178
L0177  bl       ext_00016
L0178  mov      w0, wzr
L0179  mov      x1, xzr
L0180  bl       FP::op_Implicit
L0181  str      x0, [x19, #0x458]
L0182  mov      w0, #1
L0183  mov      x1, xzr
L0184  bl       FP::op_Implicit
L0185  str      x0, [x19, #0x450]
L0186  b        L0036
L0187  bl       ext_00011

; 99614  FlyBullet::SetEffectScale()
L0000  sub      sp, sp, #0x80
L0001  str      x22, [sp, #0x50]
L0002  stp      x21, x20, [sp, #0x60]
L0003  stp      x19, x30, [sp, #0x70]
L0004  adrp     x20, ext_00000
L0005  adrp     x22, ext_00001
L0006  ldrb     w8, [x20, #0xf0c]
L0007  ldr      x22, [x22, #0x698]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0xf0c]
L0015  ldr      x0, [x22]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0020
L0018  bl       ext_00016
L0019  ldr      x0, [x22]
L0020  ldr      x8, [x0, #0xb8]
L0021  ldr      x0, [x19, #0x68]
L0022  mov      x1, xzr
L0023  mov      x2, xzr
L0024  ldr      x20, [x8, #0x18]
L0025  bl       ActorEntity::op_Inequality
L0026  tbz      w0, #0, L0047
L0027  ldr      x8, [x19, #0x68]
L0028  cbz      x8, L0146
L0029  ldr      x8, [x8, #0x188]
L0030  cbz      x8, L0146
L0031  ldr      x0, [x8, #0x40]
L0032  cbz      x0, L0146
L0033  mov      w1, #0x66
L0034  mov      x2, xzr
L0035  bl       BattleGlobalAttrData::GetAttrValue
L0036  ldr      x8, [x22]
L0037  mov      x21, x0
L0038  ldr      w9, [x8, #0xe0]
L0039  cbnz     w9, L0042
L0040  mov      x0, x8
L0041  bl       ext_00016
L0042  mov      x0, x20
L0043  mov      x1, x21
L0044  mov      x2, xzr
L0045  bl       FP::op_Addition
L0046  mov      x20, x0
L0047  ldr      x8, [x19, #0xd8]
L0048  cbz      x8, L0146
L0049  ldr      x8, [x8, #0x28]
L0050  cbz      x8, L0146
L0051  ldr      x0, [x22]
L0052  ldr      x21, [x8, #0x20]
L0053  ldr      w9, [x0, #0xe0]
L0054  cbnz     w9, L0056
L0055  bl       ext_00016
L0056  mov      x0, x21
L0057  mov      x1, x20
L0058  mov      x2, xzr
L0059  bl       FP::op_Multiply
L0060  ldr      x8, [x19, #0x460]
L0061  mov      x20, x0
L0062  cbz      x8, L0077
L0063  ldrb     w9, [x8, #0x41]
L0064  cbz      w9, L0077
L0065  ldr      w8, [x8, #0x10]
L0066  cbz      w8, L0077
L0067  ldr      x0, [x22]
L0068  ldr      x21, [x19, #0x450]
L0069  ldr      w8, [x0, #0xe0]
L0070  cbnz     w8, L0072
L0071  bl       ext_00016
L0072  mov      x0, x20
L0073  mov      x1, x21
L0074  mov      x2, xzr
L0075  bl       FP::op_Addition
L0076  mov      x20, x0
L0077  ldr      x8, [x19, #0xd8]
L0078  cbz      x8, L0146
L0079  ldr      x8, [x8, #0x70]
L0080  cbz      x8, L0146
L0081  ldrb     w8, [x8, #0x59]
L0082  cbz      w8, L0123
L0083  ldr      x0, [x22]
L0084  ldr      x21, [x19, #0x250]
L0085  ldr      w8, [x0, #0xe0]
L0086  cbnz     w8, L0088
L0087  bl       ext_00016
L0088  mov      w0, wzr
L0089  mov      x1, xzr
L0090  bl       FP::op_Implicit
L0091  mov      x1, x0
L0092  mov      x0, x21
L0093  mov      x2, xzr
L0094  bl       FP::op_LessThan
L0095  tbz      w0, #0, L0123
L0096  ldr      x0, [x22]
L0097  ldr      x19, [x19, #0x30]
L0098  ldr      w8, [x0, #0xe0]
L0099  cbnz     w8, L0101
L0100  bl       ext_00016
L0101  mov      w0, #-1
L0102  mov      x1, xzr
L0103  bl       FP::op_Implicit
L0104  mov      x1, x0
L0105  mov      x0, x20
L0106  mov      x2, xzr
L0107  bl       FP::op_Multiply
L0108  mov      x1, x0
L0109  add      x0, sp, #0x38
L0110  mov      x2, x20
L0111  mov      x3, x20
L0112  mov      x4, xzr
L0113  stp      xzr, xzr, [sp, #0x40]
L0114  str      xzr, [sp, #0x38]
L0115  bl       TSVector::.ctor
L0116  cbz      x19, L0146
L0117  ldur     q0, [sp, #0x38]
L0118  ldr      x8, [sp, #0x48]
L0119  add      x1, sp, #0x20
L0120  str      q0, [sp, #0x20]
L0121  str      x8, [sp, #0x30]
L0122  b        L0138
L0123  ldr      x19, [x19, #0x30]
L0124  add      x0, sp, #0x38
L0125  mov      x1, x20
L0126  mov      x2, x20
L0127  mov      x3, x20
L0128  mov      x4, xzr
L0129  stp      xzr, xzr, [sp, #0x40]
L0130  str      xzr, [sp, #0x38]
L0131  bl       TSVector::.ctor
L0132  cbz      x19, L0146
L0133  ldur     q0, [sp, #0x38]
L0134  ldr      x8, [sp, #0x48]
L0135  mov      x1, sp
L0136  str      q0, [sp]
L0137  str      x8, [sp, #0x10]
L0138  mov      x0, x19
L0139  mov      x2, xzr
L0140  bl       EntityTransform::set_Scale
L0141  ldp      x19, x30, [sp, #0x70]
L0142  ldp      x21, x20, [sp, #0x60]
L0143  ldr      x22, [sp, #0x50]
L0144  add      sp, sp, #0x80
L0145  ret
L0146  bl       ext_00011

; 99615  FlyBullet::.ctor()
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x20, ext_00000
L0007  adrp     x23, ext_00001
L0008  ldrb     w8, [x20, #0xf0d]
L0009  ldr      x23, [x23, #0x698]
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0041
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0x950]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x698]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00241
L0019  ldr      x0, [x0, #0xa00]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00202
L0022  ldr      x0, [x0, #0xb10]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0xea0]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00202
L0028  ldr      x0, [x0, #0xb08]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00001
L0031  ldr      x0, [x0, #0xea8]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00241
L0034  ldr      x0, [x0, #0xa08]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00001
L0037  ldr      x0, [x0, #0x688]
L0038  bl       ext_00002
L0039  mov      w8, #1
L0040  strb     w8, [x20, #0xf0d]
L0041  adrp     x20, ext_00241
L0042  ldr      x20, [x20, #0xa08]
L0043  ldr      x0, [x23]
L0044  adrp     x24, ext_00202
L0045  adrp     x22, ext_00202
L0046  adrp     x28, ext_00241
L0047  adrp     x27, ext_00184
L0048  adrp     x26, ext_00001
L0049  adrp     x25, ext_00001
L0050  adrp     x21, ext_00001
L0051  ldr      x24, [x24, #0xb08]
L0052  ldr      x22, [x22, #0xb10]
L0053  ldr      x28, [x28, #0xa00]
L0054  ldr      w8, [x0, #0xe0]
L0055  ldr      x27, [x27, #0x950]
L0056  ldr      x26, [x26, #0xea8]
L0057  ldr      x25, [x25, #0xea0]
L0058  ldr      x21, [x21, #0x688]
L0059  cbnz     w8, L0062
L0060  bl       ext_00016
L0061  ldr      x0, [x23]
L0062  ldr      x8, [x0, #0xb8]
L0063  mov      w9, #1
L0064  mov      w0, wzr
L0065  mov      x1, xzr
L0066  ldr      x8, [x8, #0x18]
L0067  strb     w9, [x19, #0x2e9]
L0068  str      x8, [x19, #0x2c8]
L0069  bl       FP::op_Implicit
L0070  str      x0, [x19, #0x308]
L0071  mov      w0, wzr
L0072  mov      x1, xzr
L0073  bl       FP::op_Implicit
L0074  str      x0, [x19, #0x310]
L0075  ldr      x0, [x20]
L0076  bl       ext_00004
L0077  mov      x1, xzr
L0078  mov      x20, x0
L0079  bl       ShootPointDamageFunc::.ctor
L0080  str      x20, [x19, #0x368]
L0081  ldr      x0, [x24]
L0082  bl       ext_00004
L0083  ldr      x1, [x22]
L0084  mov      x20, x0
L0085  bl       ext_00293
L0086  mov      w0, #1
L0087  mov      x1, xzr
L0088  str      x20, [x19, #0x3d8]
L0089  bl       FP::op_Implicit
L0090  str      x0, [x19, #0x450]
L0091  mov      w0, wzr
L0092  mov      x1, xzr
L0093  bl       FP::op_Implicit
L0094  str      x0, [x19, #0x458]
L0095  ldr      x8, [x23]
L0096  ldr      x9, [x8, #0xb8]
L0097  ldr      x9, [x9, #0x30]
L0098  str      x9, [x19, #0x4c0]
L0099  ldr      x8, [x8, #0xb8]
L0100  ldr      x8, [x8, #0x30]
L0101  str      x8, [x19, #0x4c8]
L0102  ldr      x0, [x28]
L0103  bl       ext_00004
L0104  mov      x1, xzr
L0105  mov      x20, x0
L0106  bl       HitInfo::.ctor
L0107  str      x20, [x19, #0x4e0]
L0108  ldr      x0, [x27]
L0109  bl       ext_00004
L0110  mov      x1, xzr
L0111  mov      x20, x0
L0112  bl       DamageInfo::.ctor
L0113  str      x20, [x19, #0x4e8]
L0114  ldr      x0, [x27]
L0115  bl       ext_00004
L0116  mov      x1, xzr
L0117  mov      x20, x0
L0118  bl       DamageInfo::.ctor
L0119  str      x20, [x19, #0x510]
L0120  ldr      x0, [x26]
L0121  bl       ext_00004
L0122  ldr      x1, [x25]
L0123  mov      x20, x0
L0124  bl       ext_00055
L0125  str      x20, [x19, #0x518]
L0126  ldr      x0, [x24]
L0127  bl       ext_00004
L0128  ldr      x1, [x22]
L0129  mov      x20, x0
L0130  bl       ext_00293
L0131  str      x20, [x19, #0x520]
L0132  ldr      x0, [x21]
L0133  ldr      w8, [x0, #0xe0]
L0134  cbnz     w8, L0137
L0135  bl       ext_00016
L0136  ldr      x0, [x21]
L0137  ldr      x8, [x0, #0xb8]
L0138  mov      x0, x19
L0139  ldr      x9, [x8, #0x48]
L0140  ldur     q0, [x8, #0x38]
L0141  add      x8, x19, #0x528
L0142  str      x9, [x8, #0x10]
L0143  str      q0, [x8]
L0144  ldp      x19, x30, [sp, #0x50]
L0145  ldp      x21, x20, [sp, #0x40]
L0146  ldp      x23, x22, [sp, #0x30]
L0147  ldp      x25, x24, [sp, #0x20]
L0148  ldp      x27, x26, [sp, #0x10]
L0149  ldr      x28, [sp], #0x60
L0150  b        Bullet::.ctor
