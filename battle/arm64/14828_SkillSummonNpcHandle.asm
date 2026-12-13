; 100008  SkillSummonNpcHandle::.ctor(elemData)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00332
L0005  ldrb     w8, [x21, #0xfe7]
L0006  ldr      x22, [x22, #0xc8]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00332
L0011  ldr      x0, [x0, #0xc8]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0xfe7]
L0015  ldr      x2, [x22]
L0016  mov      x0, x20
L0017  mov      x1, x19
L0018  ldp      x19, x30, [sp, #0x20]
L0019  ldp      x21, x20, [sp, #0x10]
L0020  ldr      x22, [sp], #0x30
L0021  b        ext_00329

; 100009  SkillSummonNpcHandle::OnStart(playData, eventType)
L0000  sub      sp, sp, #0x90
L0001  str      x24, [sp, #0x50]
L0002  stp      x23, x22, [sp, #0x60]
L0003  stp      x21, x20, [sp, #0x70]
L0004  stp      x19, x30, [sp, #0x80]
L0005  adrp     x19, ext_00000
L0006  ldrb     w8, [x19, #0xfe8]
L0007  mov      x20, x1
L0008  mov      x21, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00332
L0011  ldr      x0, [x0, #0xd0]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x688]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x19, #0xfe8]
L0018  stp      xzr, xzr, [sp, #0x40]
L0019  str      xzr, [sp, #0x38]
L0020  ldr      x19, [x21, #0x40]
L0021  cbz      x19, L0077
L0022  ldr      w8, [x19, #0x58]
L0023  cbz      w8, L0038
L0024  ldr      x8, [x21, #0x18]
L0025  cbz      x8, L0077
L0026  ldr      x8, [x8, #0x10]
L0027  cbz      x8, L0077
L0028  ldr      x8, [x8, #0x28]
L0029  cbz      x8, L0077
L0030  ldr      x0, [x8, #0x20]
L0031  cbz      x0, L0077
L0032  ldr      x8, [x0]
L0033  ldr      w1, [x19, #0x88]
L0034  ldr      x9, [x8, #0x258]
L0035  ldr      x2, [x8, #0x260]
L0036  blr      x9
L0037  b        L0071
L0038  cbz      x20, L0077
L0039  adrp     x24, ext_00001
L0040  ldr      x24, [x24, #0x688]
L0041  ldr      x22, [x20, #0x70]
L0042  ldr      x23, [x20, #0x20]
L0043  ldr      x0, [x24]
L0044  ldr      w8, [x0, #0xe0]
L0045  cbnz     w8, L0048
L0046  bl       ext_00016
L0047  ldr      x0, [x24]
L0048  ldr      x8, [x0, #0xb8]
L0049  add      x3, sp, #0x20
L0050  mov      x0, x19
L0051  mov      x1, x22
L0052  ldr      x9, [x8, #0x48]
L0053  ldur     q0, [x8, #0x38]
L0054  add      x8, sp, #0x38
L0055  mov      x2, x23
L0056  str      x9, [sp, #0x30]
L0057  str      q0, [sp, #0x20]
L0058  bl       SkillSummonNpcHandle::GetSummonPosition
L0059  ldr      x8, [x21, #0x18]
L0060  cbz      x8, L0077
L0061  ldr      x0, [x8, #0x10]
L0062  ldr      x2, [x20, #0x70]
L0063  ldur     q0, [sp, #0x38]
L0064  ldr      x8, [sp, #0x48]
L0065  ldrb     w3, [x19, #0x68]
L0066  mov      x4, sp
L0067  mov      x1, x19
L0068  str      q0, [sp]
L0069  str      x8, [sp, #0x10]
L0070  bl       SkillSummonNpcHandle::SummonNpc
L0071  ldp      x19, x30, [sp, #0x80]
L0072  ldp      x21, x20, [sp, #0x70]
L0073  ldp      x23, x22, [sp, #0x60]
L0074  ldr      x24, [sp, #0x50]
L0075  add      sp, sp, #0x90
L0076  ret
L0077  bl       ext_00011

; 100010  SkillSummonNpcHandle::OnDestroy()
L0000  ret

; 100011  SkillSummonNpcHandle::GetSummonPosition(elemData, caster, target, hitPosition)
L0000  sub      sp, sp, #0x80
L0001  stp      x25, x24, [sp, #0x40]
L0002  stp      x23, x22, [sp, #0x50]
L0003  stp      x21, x20, [sp, #0x60]
L0004  stp      x19, x30, [sp, #0x70]
L0005  adrp     x25, ext_00000
L0006  adrp     x24, ext_00001
L0007  mov      x19, x8
L0008  ldrb     w8, [x25, #0xfe9]
L0009  ldr      x24, [x24, #0x688]
L0010  mov      x22, x3
L0011  mov      x20, x2
L0012  mov      x21, x1
L0013  mov      x23, x0
L0014  tbnz     w8, #0, L0020
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x688]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x25, #0xfe9]
L0020  ldr      x0, [x24]
L0021  stp      xzr, xzr, [sp, #0x28]
L0022  str      xzr, [sp, #0x20]
L0023  ldr      w8, [x0, #0xe0]
L0024  cbnz     w8, L0027
L0025  bl       ext_00016
L0026  ldr      x0, [x24]
L0027  ldr      x8, [x0, #0xb8]
L0028  ldr      x9, [x8, #0x48]
L0029  ldur     q0, [x8, #0x38]
L0030  str      x9, [sp, #0x30]
L0031  str      q0, [sp, #0x20]
L0032  cbz      x23, L0078
L0033  ldr      w8, [x23, #0x5c]
L0034  cmp      w8, #3
L0035  b.hi     L0068
L0036  adrp     x9, ext_00114
L0037  add      x9, x9, #0xd3c
L0038  adr      x10, L0042
L0039  ldrb     w11, [x9, x8]
L0040  add      x10, x10, x11, lsl #2
L0041  br       x10
L0042  cbz      x21, L0078
L0043  add      x8, sp, #8
L0044  mov      x0, x21
L0045  b        L0062
L0046  ldr      x8, [x22, #0x10]
L0047  ldr      q0, [x22]
L0048  b        L0051
L0049  ldr      x8, [x23, #0xc8]
L0050  ldur     q0, [x23, #0xb8]
L0051  str      x8, [sp, #0x30]
L0052  str      q0, [sp, #0x20]
L0053  b        L0068
L0054  mov      x0, x20
L0055  mov      x1, xzr
L0056  mov      x2, xzr
L0057  bl       ActorEntity::op_Inequality
L0058  tbz      w0, #0, L0068
L0059  cbz      x20, L0078
L0060  add      x8, sp, #8
L0061  mov      x0, x20
L0062  mov      x1, xzr
L0063  bl       ActorEntity::get_Position
L0064  ldur     q0, [sp, #8]
L0065  ldr      x8, [sp, #0x18]
L0066  str      q0, [sp, #0x20]
L0067  str      x8, [sp, #0x30]
L0068  ldr      x8, [sp, #0x30]
L0069  ldr      q0, [sp, #0x20]
L0070  ldp      x21, x20, [sp, #0x60]
L0071  ldp      x23, x22, [sp, #0x50]
L0072  str      x8, [x19, #0x10]
L0073  str      q0, [x19]
L0074  ldp      x19, x30, [sp, #0x70]
L0075  ldp      x25, x24, [sp, #0x40]
L0076  add      sp, sp, #0x80
L0077  ret
L0078  bl       ext_00011

; 100012  SkillSummonNpcHandle::SummonNpc(context, elemData, caster, isDieBySummoner, bornPos)
L0000  sub      sp, sp, #0x1b0
L0001  stp      x28, x27, [sp, #0x150]
L0002  stp      x26, x25, [sp, #0x160]
L0003  stp      x24, x23, [sp, #0x170]
L0004  stp      x22, x21, [sp, #0x180]
L0005  stp      x20, x19, [sp, #0x190]
L0006  stp      x29, x30, [sp, #0x1a0]
L0007  adrp     x22, ext_00000
L0008  ldrb     w8, [x22, #0xfea]
L0009  mov      x19, x4
L0010  mov      w25, w3
L0011  mov      x20, x2
L0012  mov      x21, x1
L0013  str      x0, [sp, #8]
L0014  tbnz     w8, #0, L0035
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0xcf8]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x698]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0xe88]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0xa50]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00001
L0028  ldr      x0, [x0, #0xaa0]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00001
L0031  ldr      x0, [x0, #0x688]
L0032  bl       ext_00002
L0033  mov      w8, #1
L0034  strb     w8, [x22, #0xfea]
L0035  ldr      x8, [sp, #8]
L0036  cbz      x8, L0371
L0037  cbz      x21, L0371
L0038  ldr      w8, [x21, #0x64]
L0039  cmp      w8, #1
L0040  b.lt     L0363
L0041  adrp     x24, ext_00001
L0042  adrp     x29, ext_00001
L0043  ldr      x24, [x24, #0x698]
L0044  ldr      x29, [x29, #0xa50]
L0045  ldr      x8, [sp, #8]
L0046  mov      w22, wzr
L0047  ldr      x23, [x8, #0x40]
L0048  add      x8, x21, #0xa0
L0049  str      x8, [sp, #0x18]
L0050  and      w8, w25, #1
L0051  str      w8, [sp, #0x14]
L0052  cbz      x20, L0371
L0053  ldr      w0, [x21, #0x60]
L0054  ldr      w1, [x20, #0x58]
L0055  ldr      x2, [x20, #0x90]
L0056  ldr      w4, [sp, #0x14]
L0057  mov      x3, x20
L0058  mov      x5, xzr
L0059  bl       ActorEntityCreateData::CreateMonsterCreateData
L0060  ldr      x8, [x24]
L0061  ldr      x26, [x21, #0x90]
L0062  mov      x25, x0
L0063  ldr      w9, [x8, #0xe0]
L0064  cbnz     w9, L0068
L0065  mov      x0, x8
L0066  bl       ext_00016
L0067  ldr      x8, [x24]
L0068  ldr      x8, [x8, #0xb8]
L0069  mov      x0, x26
L0070  mov      x2, xzr
L0071  ldr      x1, [x8, #0x30]
L0072  bl       FP::op_GreaterThan
L0073  tbnz     w0, #0, L0086
L0074  ldr      x0, [x24]
L0075  ldr      x26, [x21, #0x98]
L0076  ldr      w8, [x0, #0xe0]
L0077  cbnz     w8, L0080
L0078  bl       ext_00016
L0079  ldr      x0, [x24]
L0080  ldr      x8, [x0, #0xb8]
L0081  mov      x0, x26
L0082  mov      x2, xzr
L0083  ldr      x1, [x8, #0x30]
L0084  bl       FP::op_GreaterThan
L0085  tbz      w0, #0, L0097
L0086  adrp     x8, ext_00001
L0087  ldr      x8, [x8, #0xe88]
L0088  ldr      x0, [x8]
L0089  bl       ext_00030
L0090  cbz      x0, L0371
L0091  adrp     x8, ext_00202
L0092  ldr      x8, [x8, #0xcf8]
L0093  ldr      x1, [x8]
L0094  bl       ext_00058
L0095  cbz      x25, L0371
L0096  str      x0, [x25, #0x80]
L0097  ldr      x0, [x24]
L0098  ldr      x26, [x21, #0x90]
L0099  ldr      w8, [x0, #0xe0]
L0100  cbnz     w8, L0103
L0101  bl       ext_00016
L0102  ldr      x0, [x24]
L0103  ldr      x8, [x0, #0xb8]
L0104  mov      x0, x26
L0105  mov      x2, xzr
L0106  ldr      x1, [x8, #0x30]
L0107  bl       FP::op_GreaterThan
L0108  tbz      w0, #0, L0135
L0109  cbz      x25, L0371
L0110  ldr      x0, [x29]
L0111  ldr      x28, [x25, #0x80]
L0112  ldr      w8, [x0, #0xe0]
L0113  cbnz     w8, L0115
L0114  bl       ext_00016
L0115  mov      w0, #1
L0116  mov      x1, xzr
L0117  bl       Int128::op_Implicit
L0118  mov      x26, x0
L0119  ldr      x0, [x20, #0x188]
L0120  cbz      x0, L0371
L0121  mov      x27, x1
L0122  mov      x1, xzr
L0123  bl       ActorData::get_SingleHpRealMaxHp
L0124  ldr      x2, [x21, #0x90]
L0125  mov      x3, xzr
L0126  bl       Int128::op_Multiply
L0127  mov      x2, x0
L0128  mov      x3, x1
L0129  mov      x0, x26
L0130  mov      x1, x27
L0131  mov      x4, xzr
L0132  bl       Int128::Max
L0133  cbz      x28, L0371
L0134  stp      x0, x1, [x28, #0x98]
L0135  ldr      x0, [x24]
L0136  ldr      x26, [x21, #0x98]
L0137  ldr      w8, [x0, #0xe0]
L0138  cbnz     w8, L0141
L0139  bl       ext_00016
L0140  ldr      x0, [x24]
L0141  ldr      x8, [x0, #0xb8]
L0142  mov      x0, x26
L0143  mov      x2, xzr
L0144  ldr      x1, [x8, #0x30]
L0145  bl       FP::op_GreaterThan
L0146  tbz      w0, #0, L0175
L0147  ldr      x8, [x20, #0x188]
L0148  cbz      x8, L0371
L0149  ldr      x8, [x8, #0x28]
L0150  cbz      x8, L0371
L0151  ldr      x0, [x29]
L0152  ldp      x28, x26, [x8, #0x10]
L0153  ldr      x27, [x21, #0x98]
L0154  ldr      w8, [x0, #0xe0]
L0155  cbnz     w8, L0157
L0156  bl       ext_00016
L0157  mov      x0, x28
L0158  mov      x1, x26
L0159  mov      x2, x27
L0160  mov      x3, xzr
L0161  bl       Int128::op_Multiply
L0162  cbz      x25, L0371
L0163  ldr      x28, [x25, #0x80]
L0164  mov      x26, x0
L0165  mov      x27, x1
L0166  mov      w0, #1
L0167  mov      x1, xzr
L0168  bl       Int128::op_Implicit
L0169  mov      x2, x26
L0170  mov      x3, x27
L0171  mov      x4, xzr
L0172  bl       Int128::Max
L0173  cbz      x28, L0371
L0174  stp      x0, x1, [x28, #0xa8]
L0175  ldr      x0, [x24]
L0176  ldr      x26, [x21, #0x80]
L0177  ldr      w8, [x0, #0xe0]
L0178  cbnz     w8, L0180
L0179  bl       ext_00016
L0180  mov      w0, wzr
L0181  mov      x1, xzr
L0182  bl       FP::op_Implicit
L0183  mov      x1, x0
L0184  mov      x0, x26
L0185  mov      x2, xzr
L0186  bl       FP::op_GreaterThan
L0187  tbz      w0, #0, L0212
L0188  ldr      x8, [sp, #8]
L0189  ldr      x0, [x8, #0x30]
L0190  cbz      x0, L0371
L0191  ldr      x1, [x21, #0x80]
L0192  mov      x2, xzr
L0193  bl       TSRandom::RandomInsideCircle
L0194  mov      x27, x0
L0195  ldr      x0, [x24]
L0196  ldr      x28, [x19]
L0197  mov      x26, x1
L0198  ldr      w8, [x0, #0xe0]
L0199  cbnz     w8, L0201
L0200  bl       ext_00016
L0201  mov      x0, x28
L0202  mov      x1, x27
L0203  mov      x2, xzr
L0204  bl       FP::op_Addition
L0205  ldr      x8, [x19, #0x10]
L0206  str      x0, [x19]
L0207  mov      x1, x26
L0208  mov      x2, xzr
L0209  mov      x0, x8
L0210  bl       FP::op_Addition
L0211  b        L0280
L0212  adrp     x29, ext_00001
L0213  ldr      x29, [x29, #0xaa0]
L0214  ldr      x26, [x19]
L0215  ldp      x28, x27, [x21, #0x70]
L0216  ldr      x0, [x29]
L0217  ldr      w8, [x0, #0xe0]
L0218  cbnz     w8, L0221
L0219  bl       ext_00016
L0220  ldr      x0, [x29]
L0221  ldr      x8, [x24]
L0222  ldr      x9, [x0, #0xb8]
L0223  ldr      w10, [x8, #0xe0]
L0224  ldr      x29, [x9]
L0225  cbnz     w10, L0228
L0226  mov      x0, x8
L0227  bl       ext_00016
L0228  mov      x0, x28
L0229  mov      x1, x29
L0230  mov      x2, xzr
L0231  bl       FP::op_Multiply
L0232  mov      x28, x0
L0233  mov      w0, #0xb4
L0234  mov      x1, xzr
L0235  bl       FP::op_Implicit
L0236  mov      x1, x0
L0237  mov      x0, x28
L0238  mov      x2, xzr
L0239  bl       FP::op_Division
L0240  mov      x1, xzr
L0241  bl       TSMath::Cos
L0242  mov      x1, x0
L0243  mov      x0, x27
L0244  mov      x2, xzr
L0245  bl       FP::op_Multiply
L0246  mov      x1, x0
L0247  mov      x0, x26
L0248  mov      x2, xzr
L0249  bl       FP::op_Addition
L0250  str      x0, [x19]
L0251  adrp     x8, ext_00001
L0252  ldr      x8, [x8, #0xaa0]
L0253  ldp      x0, x27, [x21, #0x70]
L0254  ldr      x26, [x19, #0x10]
L0255  mov      x2, xzr
L0256  ldr      x8, [x8]
L0257  ldr      x8, [x8, #0xb8]
L0258  ldr      x1, [x8]
L0259  bl       FP::op_Multiply
L0260  mov      x28, x0
L0261  mov      w0, #0xb4
L0262  mov      x1, xzr
L0263  bl       FP::op_Implicit
L0264  mov      x1, x0
L0265  mov      x0, x28
L0266  mov      x2, xzr
L0267  bl       FP::op_Division
L0268  mov      x1, xzr
L0269  bl       TSMath::Sin
L0270  mov      x1, x0
L0271  mov      x0, x27
L0272  mov      x2, xzr
L0273  bl       FP::op_Multiply
L0274  mov      x1, x0
L0275  mov      x0, x26
L0276  mov      x2, xzr
L0277  bl       FP::op_Addition
L0278  adrp     x29, ext_00001
L0279  ldr      x29, [x29, #0xa50]
L0280  ldr      q0, [x19]
L0281  ldr      x9, [sp, #0x18]
L0282  mov      x8, x0
L0283  str      x0, [x19, #0x10]
L0284  str      q0, [sp, #0x130]
L0285  str      x8, [sp, #0x140]
L0286  ldr      x8, [x9, #0x10]
L0287  ldr      q0, [x9]
L0288  adrp     x9, ext_00001
L0289  ldr      x9, [x9, #0x688]
L0290  str      x8, [sp, #0x120]
L0291  str      q0, [sp, #0x110]
L0292  ldr      x0, [x9]
L0293  ldr      w8, [x0, #0xe0]
L0294  cbnz     w8, L0296
L0295  bl       ext_00016
L0296  ldr      x8, [sp, #0x140]
L0297  ldr      q0, [sp, #0x130]
L0298  ldr      q1, [sp, #0x110]
L0299  ldr      x9, [sp, #0x120]
L0300  str      x8, [sp, #0xc0]
L0301  add      x8, sp, #0xd0
L0302  add      x0, sp, #0xb0
L0303  add      x1, sp, #0x90
L0304  mov      x2, xzr
L0305  str      q0, [sp, #0xb0]
L0306  str      q1, [sp, #0x90]
L0307  str      x9, [sp, #0xa0]
L0308  bl       TSVector::op_Addition
L0309  ldr      x8, [sp, #0xe0]
L0310  ldr      q0, [sp, #0xd0]
L0311  mov      x0, x20
L0312  mov      x1, xzr
L0313  str      x8, [sp, #0x100]
L0314  str      q0, [sp, #0xf0]
L0315  str      x8, [x19, #0x10]
L0316  str      q0, [x19]
L0317  ldr      q0, [sp, #0xf0]
L0318  str      x8, [sp, #0xe0]
L0319  add      x8, sp, #0x58
L0320  str      q0, [sp, #0xd0]
L0321  bl       ActorEntity::get_Forward
L0322  ldur     q0, [sp, #0x58]
L0323  ldr      x8, [sp, #0x68]
L0324  str      q0, [sp, #0x70]
L0325  str      x8, [sp, #0x80]
L0326  cbz      x25, L0371
L0327  ldr      q0, [sp, #0xd0]
L0328  ldr      x8, [sp, #0xe0]
L0329  ldr      q1, [sp, #0x70]
L0330  ldr      x9, [sp, #0x80]
L0331  add      x1, sp, #0x40
L0332  add      x2, sp, #0x20
L0333  mov      x0, x25
L0334  mov      x3, xzr
L0335  str      q0, [sp, #0x40]
L0336  str      x8, [sp, #0x50]
L0337  str      q1, [sp, #0x20]
L0338  str      x9, [sp, #0x30]
L0339  bl       ActorEntityCreateData::SetBornPos
L0340  cbz      x23, L0371
L0341  mov      x0, x23
L0342  mov      x1, x25
L0343  mov      x2, xzr
L0344  bl       ActorEntityMgr::CreateActorEntity
L0345  mov      x1, xzr
L0346  mov      x2, xzr
L0347  mov      x25, x0
L0348  bl       ActorEntity::op_Inequality
L0349  tbz      w0, #0, L0359
L0350  mov      w1, #0xb
L0351  mov      x0, x25
L0352  mov      x2, xzr
L0353  mov      x3, xzr
L0354  bl       ActorEntityEventHelper::SendStateEvent
L0355  cbz      x25, L0371
L0356  mov      x0, x25
L0357  mov      x1, xzr
L0358  bl       Entity::FlushVisualEvent
L0359  ldr      w8, [x21, #0x64]
L0360  add      w22, w22, #1
L0361  cmp      w22, w8
L0362  b.lt     L0052
L0363  ldp      x29, x30, [sp, #0x1a0]
L0364  ldp      x20, x19, [sp, #0x190]
L0365  ldp      x22, x21, [sp, #0x180]
L0366  ldp      x24, x23, [sp, #0x170]
L0367  ldp      x26, x25, [sp, #0x160]
L0368  ldp      x28, x27, [sp, #0x150]
L0369  add      sp, sp, #0x1b0
L0370  ret
L0371  bl       ext_00011
