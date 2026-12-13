; 100018  SkillTranslateHandle::.ctor(elemData)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00332
L0005  ldrb     w8, [x21, #0xfeb]
L0006  ldr      x22, [x22, #0xd8]
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00332
L0014  ldr      x0, [x0, #0xd8]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x21, #0xfeb]
L0018  ldr      x2, [x22]
L0019  mov      x0, x19
L0020  mov      x1, x20
L0021  bl       ext_00022
L0022  cbz      x20, L0069
L0023  ldr      x8, [x20, #0x58]
L0024  cbz      x8, L0069
L0025  ldr      w9, [x8, #0x14]
L0026  str      w9, [x19, #0x58]
L0027  ldr      x21, [x8, #0x50]
L0028  str      x21, [x19, #0x88]
L0029  ldr      x8, [x20, #0x58]
L0030  cbz      x8, L0069
L0031  ldrb     w9, [x8, #0x18]
L0032  adrp     x20, ext_00001
L0033  strb     w9, [x19, #0x98]
L0034  ldr      x8, [x8, #0x20]
L0035  ldr      x20, [x20, #0x698]
L0036  str      x8, [x19, #0xa0]
L0037  ldr      x0, [x20]
L0038  ldr      w8, [x0, #0xe0]
L0039  cbnz     w8, L0041
L0040  bl       ext_00016
L0041  mov      w0, wzr
L0042  mov      x1, xzr
L0043  bl       FP::op_Implicit
L0044  mov      x1, x0
L0045  mov      x0, x21
L0046  mov      x2, xzr
L0047  bl       FP::op_LessThanOrEqual
L0048  tbz      w0, #0, L0057
L0049  ldr      x0, [x20]
L0050  ldr      w8, [x0, #0xe0]
L0051  cbnz     w8, L0053
L0052  bl       ext_00016
L0053  mov      w0, #1
L0054  mov      x1, xzr
L0055  bl       FP::op_Implicit
L0056  str      x0, [x19, #0x88]
L0057  ldr      x0, [x20]
L0058  ldr      w8, [x0, #0xe0]
L0059  cbnz     w8, L0061
L0060  bl       ext_00016
L0061  mov      w0, wzr
L0062  mov      x1, xzr
L0063  bl       FP::op_Implicit
L0064  str      x0, [x19, #0x90]
L0065  ldp      x19, x30, [sp, #0x20]
L0066  ldp      x21, x20, [sp, #0x10]
L0067  ldr      x22, [sp], #0x30
L0068  ret
L0069  bl       ext_00011

; 100019  SkillTranslateHandle::OnDestroy()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      w1, wzr
L0002  mov      x19, x0
L0003  bl       SkillTranslateHandle::StopTranslate
L0004  str      xzr, [x19, #0x48]
L0005  ldp      x19, x30, [sp], #0x10
L0006  ret

; 100020  SkillTranslateHandle::OnStop()
L0000  mov      w1, wzr
L0001  b        SkillTranslateHandle::StopTranslate

; 100021  SkillTranslateHandle::CheckElementConfig(errField)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xfec]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00332
L0012  ldr      x0, [x0, #0xe0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00332
L0015  ldr      x0, [x0, #0xe8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00332
L0018  ldr      x0, [x0, #0xf0]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x21, #0xfec]
L0022  ldr      x8, [x20, #0x40]
L0023  cbz      x8, L0074
L0024  ldr      x21, [x8, #0x58]
L0025  cbz      x21, L0074
L0026  ldr      w8, [x21, #0x14]
L0027  cmp      w8, #5
L0028  b.eq     L0030
L0029  cbnz     w8, L0069
L0030  adrp     x22, ext_00001
L0031  ldr      x22, [x22, #0x698]
L0032  ldr      x20, [x21, #0x40]
L0033  ldr      x0, [x22]
L0034  ldr      w8, [x0, #0xe0]
L0035  cbnz     w8, L0037
L0036  bl       ext_00016
L0037  mov      w0, wzr
L0038  mov      x1, xzr
L0039  bl       FP::op_Implicit
L0040  mov      x1, x0
L0041  mov      x0, x20
L0042  mov      x2, xzr
L0043  bl       FP::op_LessThanOrEqual
L0044  mov      w8, w0
L0045  mov      x0, xzr
L0046  tbz      w8, #0, L0070
L0047  ldr      x0, [x22]
L0048  ldr      x20, [x21, #0x48]
L0049  ldr      w8, [x0, #0xe0]
L0050  cbnz     w8, L0053
L0051  bl       ext_00016
L0052  ldr      x0, [x22]
L0053  ldr      x8, [x0, #0xb8]
L0054  mov      x0, x20
L0055  mov      x2, xzr
L0056  ldr      x1, [x8, #0x30]
L0057  bl       FP::op_LessThanOrEqual
L0058  mov      w8, w0
L0059  mov      x0, xzr
L0060  tbz      w8, #0, L0070
L0061  adrp     x8, ext_00332
L0062  ldr      x8, [x8, #0xf0]
L0063  adrp     x9, ext_00332
L0064  ldr      x8, [x8]
L0065  ldr      x9, [x9, #0xe8]
L0066  str      x8, [x19]
L0067  ldr      x0, [x9]
L0068  b        L0070
L0069  mov      x0, xzr
L0070  ldp      x19, x30, [sp, #0x20]
L0071  ldp      x21, x20, [sp, #0x10]
L0072  ldr      x22, [sp], #0x30
L0073  ret
L0074  bl       ext_00011

; 100022  SkillTranslateHandle::CheckPosCanWalk(pos)
L0000  mov      w0, #1
L0001  ret

; 100023  SkillTranslateHandle::OnStart(playData, eventType)
L0000  sub      sp, sp, #0xd0
L0001  stp      x28, x27, [sp, #0x70]
L0002  stp      x26, x25, [sp, #0x80]
L0003  stp      x24, x23, [sp, #0x90]
L0004  stp      x22, x21, [sp, #0xa0]
L0005  stp      x20, x19, [sp, #0xb0]
L0006  stp      x29, x30, [sp, #0xc0]
L0007  adrp     x20, ext_00000
L0008  ldrb     w8, [x20, #0xfed]
L0009  mov      x21, x1
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0053
L0012  adrp     x0, ext_00023
L0013  ldr      x0, [x0, #0xb28]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00023
L0016  ldr      x0, [x0, #0x498]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x698]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00241
L0022  ldr      x0, [x0, #0x828]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00018
L0025  ldr      x0, [x0, #0xb58]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00332
L0028  ldr      x0, [x0, #0xe0]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00332
L0031  ldr      x0, [x0, #0xf8]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00332
L0034  ldr      x0, [x0, #0x100]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00001
L0037  ldr      x0, [x0, #0x688]
L0038  bl       ext_00002
L0039  adrp     x0, ext_00137
L0040  ldr      x0, [x0, #0x148]
L0041  bl       ext_00002
L0042  adrp     x0, ext_00332
L0043  ldr      x0, [x0, #0x108]
L0044  bl       ext_00002
L0045  adrp     x0, ext_00332
L0046  ldr      x0, [x0, #0x110]
L0047  bl       ext_00002
L0048  adrp     x0, ext_00332
L0049  ldr      x0, [x0, #0x118]
L0050  bl       ext_00002
L0051  mov      w8, #1
L0052  strb     w8, [x20, #0xfed]
L0053  stp      xzr, xzr, [sp, #0x60]
L0054  stp      xzr, xzr, [sp, #0x50]
L0055  stp      xzr, xzr, [sp, #0x40]
L0056  ldr      x0, [x19, #0x18]
L0057  cbz      x0, L0484
L0058  ldr      x8, [x0, #0xa8]
L0059  str      x8, [x19, #0x48]
L0060  cbz      x8, L0476
L0061  ldr      x8, [x19, #0x40]
L0062  cbz      x8, L0484
L0063  ldr      x9, [x8, #0x58]
L0064  cbz      x9, L0484
L0065  ldrb     w9, [x9, #0x28]
L0066  cbz      w9, L0073
L0067  ldr      x8, [x0]
L0068  ldp      x9, x1, [x8, #0x1f8]
L0069  blr      x9
L0070  tbz      w0, #0, L0476
L0071  ldr      x8, [x19, #0x40]
L0072  cbz      x8, L0484
L0073  ldr      w9, [x19, #0x58]
L0074  cmp      w9, #6
L0075  b.hi     L0476
L0076  adrp     x29, ext_00001
L0077  adrp     x24, ext_00023
L0078  adrp     x23, ext_00332
L0079  adrp     x22, ext_00332
L0080  adrp     x28, ext_00001
L0081  adrp     x27, ext_00241
L0082  adrp     x26, ext_00332
L0083  ldr      x29, [x29, #0x688]
L0084  ldr      x24, [x24, #0xb28]
L0085  ldr      x23, [x23, #0x100]
L0086  ldr      x22, [x22, #0x108]
L0087  ldr      x28, [x28, #0x698]
L0088  ldr      x27, [x27, #0x828]
L0089  ldr      x26, [x26, #0xf8]
L0090  ldr      x20, [x8, #0x58]
L0091  adrp     x8, ext_00114
L0092  add      x8, x8, #0xd40
L0093  adrp     x25, ext_00332
L0094  adr      x10, L0099
L0095  ldrh     w11, [x8, x9, lsl #1]
L0096  add      x10, x10, x11, lsl #2
L0097  ldr      x25, [x25, #0x118]
L0098  br       x10
L0099  cbz      x20, L0484
L0100  ldr      x8, [x20, #0x40]
L0101  str      x8, [x19, #0x78]
L0102  ldr      x8, [x20, #0x48]
L0103  str      x8, [x19, #0x80]
L0104  ldr      x0, [x29]
L0105  ldr      w8, [x0, #0xe0]
L0106  cbnz     w8, L0109
L0107  bl       ext_00016
L0108  ldr      x0, [x29]
L0109  ldr      x9, [x0, #0xb8]
L0110  ldr      x8, [x19, #0x18]
L0111  ldr      x10, [x9, #0x60]
L0112  ldr      q0, [x9, #0x50]
L0113  b        L0413
L0114  ldr      x0, [x19, #0x18]
L0115  cbz      x0, L0484
L0116  add      x8, sp, #0x20
L0117  mov      x1, xzr
L0118  bl       ActorEntity::get_Position
L0119  ldr      q0, [sp, #0x20]
L0120  ldr      x8, [sp, #0x30]
L0121  mov      x0, x19
L0122  str      q0, [sp, #0x40]
L0123  str      x8, [sp, #0x50]
L0124  ldr      x8, [x19]
L0125  ldp      x9, x1, [x8, #0x1a8]
L0126  blr      x9
L0127  cbz      x0, L0484
L0128  ldr      w8, [x0, #0x10]
L0129  mov      x21, x0
L0130  cmp      w8, #1
L0131  b.ne     L0476
L0132  ldr      x8, [x19]
L0133  mov      x0, x19
L0134  ldp      x9, x1, [x8, #0x198]
L0135  blr      x9
L0136  cbz      x0, L0484
L0137  ldr      w8, [x0, #0x10]
L0138  cmp      w8, #1
L0139  b.ne     L0476
L0140  ldr      x8, [x28]
L0141  ldr      x22, [x0, #0x18]
L0142  ldr      x21, [x21, #0x18]
L0143  ldr      w9, [x8, #0xe0]
L0144  cbnz     w9, L0147
L0145  mov      x0, x8
L0146  bl       ext_00016
L0147  mov      x0, x21
L0148  mov      x1, x22
L0149  mov      x2, xzr
L0150  bl       FP::op_Subtraction
L0151  ldr      x8, [x28]
L0152  mov      x2, xzr
L0153  mov      x21, x0
L0154  ldr      x8, [x8, #0xb8]
L0155  ldr      x1, [x8, #0x60]
L0156  bl       FP::op_LessThanOrEqual
L0157  tbnz     w0, #0, L0476
L0158  cbz      x20, L0484
L0159  ldr      x0, [x28]
L0160  ldr      x20, [x20, #0x30]
L0161  ldr      w8, [x0, #0xe0]
L0162  cbnz     w8, L0164
L0163  bl       ext_00016
L0164  mov      x0, x21
L0165  mov      x1, x20
L0166  mov      x2, xzr
L0167  bl       FP::op_Multiply
L0168  mov      x22, x0
L0169  mov      w0, #2
L0170  mov      x1, xzr
L0171  bl       FP::op_Implicit
L0172  mov      x1, x0
L0173  mov      x0, x22
L0174  mov      x2, xzr
L0175  bl       FP::op_Division
L0176  mov      x8, x0
L0177  ldr      x0, [x19, #0x18]
L0178  str      x8, [x19, #0xc0]
L0179  str      x20, [x19, #0xa8]
L0180  cbz      x0, L0484
L0181  ldr      x8, [x0, #0x10]
L0182  cbz      x8, L0484
L0183  ldr      x8, [x8, #0x20]
L0184  mov      x1, xzr
L0185  str      x8, [x19, #0xb0]
L0186  mov      x8, sp
L0187  bl       ActorEntity::get_Position
L0188  ldr      x8, [sp, #0x10]
L0189  ldr      q0, [sp]
L0190  str      x8, [sp, #0x30]
L0191  str      q0, [sp, #0x20]
L0192  str      x8, [x19, #0xf0]
L0193  str      q0, [x19, #0xe0]
L0194  ldr      x0, [x27]
L0195  ldr      w8, [x0, #0xe0]
L0196  cbnz     w8, L0199
L0197  bl       ext_00016
L0198  ldr      x0, [x27]
L0199  ldr      x8, [x0, #0xb8]
L0200  ldr      x8, [x8]
L0201  str      x8, [x19, #0xe8]
L0202  ldr      x8, [sp, #0x50]
L0203  ldr      q0, [sp, #0x40]
L0204  str      x8, [x19, #0xd8]
L0205  stur     q0, [x19, #0xc8]
L0206  ldr      x8, [x0, #0xb8]
L0207  ldr      x9, [x8]
L0208  ldr      x8, [x19, #0x18]
L0209  str      x9, [x19, #0xd0]
L0210  ldr      x9, [x19, #0xd8]
L0211  ldur     q0, [x19, #0xc8]
L0212  str      x9, [sp, #0x10]
L0213  str      q0, [sp]
L0214  cbz      x8, L0484
L0215  ldr      x9, [sp, #0x10]
L0216  ldr      q0, [sp]
L0217  b        L0358
L0218  cbz      x21, L0484
L0219  add      x1, sp, #0x58
L0220  mov      x0, x21
L0221  mov      x2, xzr
L0222  bl       SkillPlayData::TryGetDestPosition
L0223  tbz      w0, #0, L0440
L0224  ldr      x8, [x19]
L0225  mov      x0, x19
L0226  ldp      x9, x1, [x8, #0x1a8]
L0227  blr      x9
L0228  cbz      x0, L0484
L0229  ldr      w8, [x0, #0x10]
L0230  mov      x21, x0
L0231  cmp      w8, #1
L0232  b.ne     L0476
L0233  ldr      x8, [x19]
L0234  mov      x0, x19
L0235  ldp      x9, x1, [x8, #0x198]
L0236  blr      x9
L0237  cbz      x0, L0484
L0238  ldr      w8, [x0, #0x10]
L0239  cmp      w8, #1
L0240  b.ne     L0476
L0241  ldr      x8, [x28]
L0242  ldr      x22, [x0, #0x18]
L0243  ldr      x21, [x21, #0x18]
L0244  ldr      w9, [x8, #0xe0]
L0245  cbnz     w9, L0248
L0246  mov      x0, x8
L0247  bl       ext_00016
L0248  mov      x0, x21
L0249  mov      x1, x22
L0250  mov      x2, xzr
L0251  bl       FP::op_Subtraction
L0252  ldr      x8, [x28]
L0253  mov      x2, xzr
L0254  mov      x21, x0
L0255  ldr      x8, [x8, #0xb8]
L0256  ldr      x1, [x8, #0x60]
L0257  bl       FP::op_LessThanOrEqual
L0258  tbnz     w0, #0, L0476
L0259  cbz      x20, L0484
L0260  ldr      x0, [x28]
L0261  ldr      x22, [x20, #0x30]
L0262  ldr      w8, [x0, #0xe0]
L0263  cbnz     w8, L0265
L0264  bl       ext_00016
L0265  mov      x0, x21
L0266  mov      x1, x22
L0267  mov      x2, xzr
L0268  bl       FP::op_Multiply
L0269  mov      x23, x0
L0270  mov      w0, #2
L0271  mov      x1, xzr
L0272  bl       FP::op_Implicit
L0273  mov      x1, x0
L0274  mov      x0, x23
L0275  mov      x2, xzr
L0276  bl       FP::op_Division
L0277  mov      x8, x0
L0278  ldr      x0, [x19, #0x18]
L0279  str      x8, [x19, #0xc0]
L0280  str      x22, [x19, #0xa8]
L0281  cbz      x0, L0484
L0282  ldr      x8, [x0, #0x10]
L0283  cbz      x8, L0484
L0284  ldr      x8, [x8, #0x20]
L0285  mov      x1, xzr
L0286  str      x8, [x19, #0xb0]
L0287  mov      x8, sp
L0288  bl       ActorEntity::get_Position
L0289  ldr      x8, [sp, #0x10]
L0290  ldr      q0, [sp]
L0291  str      x8, [sp, #0x30]
L0292  str      q0, [sp, #0x20]
L0293  str      x8, [x19, #0xf0]
L0294  str      q0, [x19, #0xe0]
L0295  ldr      x0, [x27]
L0296  ldr      w8, [x0, #0xe0]
L0297  cbnz     w8, L0300
L0298  bl       ext_00016
L0299  ldr      x0, [x27]
L0300  ldr      x8, [x0, #0xb8]
L0301  mov      x2, xzr
L0302  add      x29, x19, #0xc8
L0303  ldr      x8, [x8]
L0304  str      x8, [x19, #0xe8]
L0305  ldr      x8, [sp, #0x68]
L0306  ldur     q0, [sp, #0x58]
L0307  str      x8, [x19, #0xd8]
L0308  stur     q0, [x19, #0xc8]
L0309  ldr      x8, [x28]
L0310  ldr      x0, [x20, #0x38]
L0311  ldr      x8, [x8, #0xb8]
L0312  ldr      x1, [x8, #0x30]
L0313  bl       FP::op_GreaterThan
L0314  tbz      w0, #0, L0342
L0315  ldr      x8, [x19, #0x18]
L0316  cbz      x8, L0484
L0317  ldr      x8, [x8, #0x10]
L0318  cbz      x8, L0484
L0319  ldr      x0, [x8, #0x30]
L0320  cbz      x0, L0484
L0321  ldr      x1, [x20, #0x38]
L0322  mov      x2, xzr
L0323  bl       TSRandom::RandomInsideCircle
L0324  mov      x22, x0
L0325  ldr      x0, [x28]
L0326  ldr      x23, [x29]
L0327  mov      x20, x1
L0328  ldr      w8, [x0, #0xe0]
L0329  cbnz     w8, L0331
L0330  bl       ext_00016
L0331  mov      x0, x23
L0332  mov      x1, x22
L0333  mov      x2, xzr
L0334  bl       FP::op_Addition
L0335  ldr      x8, [x19, #0xd8]
L0336  str      x0, [x19, #0xc8]
L0337  mov      x1, x20
L0338  mov      x2, xzr
L0339  mov      x0, x8
L0340  bl       FP::op_Addition
L0341  str      x0, [x19, #0xd8]
L0342  ldr      x0, [x27]
L0343  ldr      w8, [x0, #0xe0]
L0344  cbnz     w8, L0347
L0345  bl       ext_00016
L0346  ldr      x0, [x27]
L0347  ldr      x8, [x0, #0xb8]
L0348  ldr      x9, [x8]
L0349  ldr      x8, [x19, #0x18]
L0350  str      x9, [x19, #0xd0]
L0351  ldr      x9, [x29, #0x10]
L0352  ldr      q0, [x29]
L0353  str      x9, [sp, #0x30]
L0354  str      q0, [sp, #0x20]
L0355  cbz      x8, L0484
L0356  ldr      x9, [sp, #0x30]
L0357  ldr      q0, [sp, #0x20]
L0358  mov      x0, x19
L0359  str      x9, [x8, #0x1f0]
L0360  str      q0, [x8, #0x1e0]
L0361  bl       SkillElementHandle::GetRepeatTrigger
L0362  cbz      x0, L0371
L0363  ldr      x8, [x19, #0x40]
L0364  cbz      x8, L0484
L0365  ldr      x8, [x8, #0x58]
L0366  cbz      x8, L0484
L0367  ldr      w1, [x19, #0x20]
L0368  ldr      w2, [x8, #0x58]
L0369  mov      x3, xzr
L0370  bl       SkillRepeatMgr::TriggerTranslateStartEvent
L0371  ldr      x8, [x19, #0x18]
L0372  strb     wzr, [x19, #0xf8]
L0373  str      x21, [x19, #0xb8]
L0374  cbz      x8, L0484
L0375  ldr      x8, [x8, #0x10]
L0376  cbz      x8, L0484
L0377  ldr      x0, [x24]
L0378  ldr      x20, [x8, #0x58]
L0379  bl       ext_00004
L0380  ldr      x2, [x26]
L0381  mov      x1, x19
L0382  mov      x3, xzr
L0383  mov      x21, x0
L0384  bl       ext_00024
L0385  cbz      x20, L0484
L0386  ldr      x2, [x25]
L0387  add      x1, x19, #0x50
L0388  mov      x0, x20
L0389  mov      x3, x21
L0390  mov      x4, xzr
L0391  bl       FTimerMgr::CreateLoopFrameTimer
L0392  ldr      x8, [x19, #0x18]
L0393  cbz      x8, L0484
L0394  ldr      x8, [x8, #0xa0]
L0395  cbz      x8, L0484
L0396  mov      w9, #1
L0397  strb     w9, [x8, #0x80]
L0398  b        L0476
L0399  cbz      x20, L0484
L0400  ldr      x8, [x20, #0x40]
L0401  str      x8, [x19, #0x78]
L0402  ldr      x8, [x20, #0x48]
L0403  str      x8, [x19, #0x80]
L0404  ldr      x0, [x29]
L0405  ldr      w8, [x0, #0xe0]
L0406  cbnz     w8, L0409
L0407  bl       ext_00016
L0408  ldr      x0, [x29]
L0409  ldr      x9, [x0, #0xb8]
L0410  ldr      x8, [x19, #0x18]
L0411  ldr      x10, [x9, #0x78]
L0412  ldur     q0, [x9, #0x68]
L0413  str      x10, [x19, #0x70]
L0414  str      q0, [x19, #0x60]
L0415  cbz      x8, L0484
L0416  ldr      x8, [x8, #0x10]
L0417  cbz      x8, L0484
L0418  ldr      x0, [x24]
L0419  ldr      x20, [x8, #0x58]
L0420  bl       ext_00004
L0421  ldr      x2, [x23]
L0422  mov      x1, x19
L0423  mov      x3, xzr
L0424  mov      x21, x0
L0425  bl       ext_00024
L0426  cbz      x20, L0484
L0427  ldr      x2, [x22]
L0428  add      x1, x19, #0x50
L0429  mov      x0, x20
L0430  mov      x3, x21
L0431  mov      x4, xzr
L0432  bl       FTimerMgr::CreateLoopFrameTimer
L0433  b        L0476
L0434  cbz      x21, L0484
L0435  ldr      x0, [x19, #0x18]
L0436  ldr      w2, [x21, #0x10]
L0437  mov      x1, x20
L0438  bl       SkillTranslateHandle::OnStartFlashForward
L0439  b        L0476
L0440  adrp     x8, ext_00018
L0441  ldr      x8, [x8, #0xb58]
L0442  adrp     x21, ext_00137
L0443  mov      w1, #1
L0444  ldr      x0, [x8]
L0445  ldr      x21, [x21, #0x148]
L0446  bl       ext_00007
L0447  mov      x20, x0
L0448  ldr      w8, [x19, #0x20]
L0449  ldr      x0, [x21]
L0450  add      x1, sp, #0x20
L0451  str      w8, [sp, #0x20]
L0452  bl       ext_00040
L0453  cbz      x20, L0484
L0454  mov      x19, x0
L0455  cbz      x0, L0461
L0456  ldr      x8, [x20]
L0457  mov      x0, x19
L0458  ldr      x1, [x8, #0x40]
L0459  bl       ext_00019
L0460  cbz      x0, L0486
L0461  ldr      w8, [x20, #0x18]
L0462  cbz      w8, L0485
L0463  adrp     x8, ext_00023
L0464  ldr      x8, [x8, #0x498]
L0465  str      x19, [x20, #0x20]
L0466  adrp     x19, ext_00332
L0467  ldr      x0, [x8]
L0468  ldr      w8, [x0, #0xe0]
L0469  ldr      x19, [x19, #0x110]
L0470  cbnz     w8, L0472
L0471  bl       ext_00016
L0472  ldr      x0, [x19]
L0473  mov      x1, x20
L0474  mov      x2, xzr
L0475  bl       ext_00334
L0476  ldp      x29, x30, [sp, #0xc0]
L0477  ldp      x20, x19, [sp, #0xb0]
L0478  ldp      x22, x21, [sp, #0xa0]
L0479  ldp      x24, x23, [sp, #0x90]
L0480  ldp      x26, x25, [sp, #0x80]
L0481  ldp      x28, x27, [sp, #0x70]
L0482  add      sp, sp, #0xd0
L0483  ret
L0484  bl       ext_00011
L0485  bl       ext_00012
L0486  bl       ext_00020
L0487  mov      x1, xzr
L0488  bl       ext_00021

; 100024  SkillTranslateHandle::OnStartFlashForward(CasterActor, transParma, skillGid)
L0000  sub      sp, sp, #0x70
L0001  stp      x25, x24, [sp, #0x30]
L0002  stp      x23, x22, [sp, #0x40]
L0003  stp      x21, x20, [sp, #0x50]
L0004  stp      x19, x30, [sp, #0x60]
L0005  adrp     x22, ext_00000
L0006  ldrb     w8, [x22, #0xfee]
L0007  mov      w19, w2
L0008  mov      x20, x1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0016
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x22, #0xfee]
L0016  cbz      x21, L0064
L0017  add      x8, sp, #0x18
L0018  mov      x0, x21
L0019  mov      x1, xzr
L0020  bl       ActorEntity::get_Position
L0021  cbz      x20, L0064
L0022  adrp     x8, ext_00001
L0023  ldr      x8, [x8, #0x698]
L0024  ldp      x22, x25, [sp, #0x18]
L0025  ldr      x23, [sp, #0x28]
L0026  ldr      x24, [x20, #0x68]
L0027  ldr      x0, [x8]
L0028  ldr      w8, [x0, #0xe0]
L0029  cbnz     w8, L0031
L0030  bl       ext_00016
L0031  mov      x0, x23
L0032  mov      x1, x24
L0033  mov      x2, xzr
L0034  bl       FP::op_Subtraction
L0035  ldr      x1, [x20, #0x60]
L0036  mov      x23, x0
L0037  mov      x0, x22
L0038  mov      x2, xzr
L0039  bl       FP::op_Subtraction
L0040  stp      x0, x25, [sp]
L0041  mov      x1, sp
L0042  mov      x0, x21
L0043  mov      x2, xzr
L0044  str      x23, [sp, #0x10]
L0045  bl       ActorEntity::set_Position
L0046  ldr      x0, [x21, #0x228]
L0047  cbz      x0, L0064
L0048  ldr      x21, [x0, #0x38]
L0049  cbz      x21, L0058
L0050  mov      x1, xzr
L0051  bl       SkillCaster::get_CurrSkillId
L0052  ldr      w2, [x20, #0x58]
L0053  mov      w1, w0
L0054  mov      x0, x21
L0055  mov      w3, w19
L0056  mov      x4, xzr
L0057  bl       SkillRepeatMgr::TriggerTranslateFinEvent
L0058  ldp      x19, x30, [sp, #0x60]
L0059  ldp      x21, x20, [sp, #0x50]
L0060  ldp      x23, x22, [sp, #0x40]
L0061  ldp      x25, x24, [sp, #0x30]
L0062  add      sp, sp, #0x70
L0063  ret
L0064  bl       ext_00011

; 100025  SkillTranslateHandle::StopTranslate(fromMoveFinish)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xfef]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00332
L0007  ldr      x0, [x0, #0xe0]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xfef]
L0011  mov      x20, x19
L0012  ldr      x0, [x20, #0x50]!
L0013  mov      x1, xzr
L0014  bl       FTimer::IsNull
L0015  tbnz     w0, #0, L0054
L0016  ldr      x8, [x19, #0x18]
L0017  cbz      x8, L0057
L0018  ldr      x8, [x8, #0x10]
L0019  cbz      x8, L0057
L0020  ldr      x0, [x8, #0x58]
L0021  cbz      x0, L0057
L0022  mov      x1, x20
L0023  mov      x2, xzr
L0024  bl       FTimerMgr::DestroyTimer
L0025  ldr      x0, [x19, #0x48]
L0026  cbz      x0, L0029
L0027  mov      x1, xzr
L0028  bl       ActorMoveCmpt::MoveToGround
L0029  ldr      w8, [x19, #0x58]
L0030  orr      w8, w8, #2
L0031  cmp      w8, #3
L0032  b.ne     L0038
L0033  ldr      x8, [x19, #0x18]
L0034  cbz      x8, L0057
L0035  ldr      x8, [x8, #0xa0]
L0036  cbz      x8, L0057
L0037  strb     wzr, [x8, #0x80]
L0038  mov      x0, x19
L0039  bl       SkillElementHandle::GetRepeatTrigger
L0040  cbz      x0, L0054
L0041  ldr      x8, [x19, #0x40]
L0042  cbz      x8, L0057
L0043  ldr      x8, [x8, #0x58]
L0044  cbz      x8, L0057
L0045  ldr      x9, [x19, #0x38]
L0046  cbz      x9, L0057
L0047  ldr      w1, [x19, #0x20]
L0048  ldr      w2, [x8, #0x58]
L0049  ldr      w3, [x9, #0x10]
L0050  ldp      x19, x30, [sp, #0x10]
L0051  mov      x4, xzr
L0052  ldr      x20, [sp], #0x20
L0053  b        SkillRepeatMgr::TriggerTranslateFinEvent
L0054  ldp      x19, x30, [sp, #0x10]
L0055  ldr      x20, [sp], #0x20
L0056  ret
L0057  bl       ext_00011

; 100026  SkillTranslateHandle::NeedCheckColliderWhenJump()
L0000  mov      w0, wzr
L0001  ret

; 100027  SkillTranslateHandle::UpdateJumpTranslate()
L0000  sub      sp, sp, #0x1c0
L0001  stp      x28, x26, [sp, #0x170]
L0002  stp      x25, x24, [sp, #0x180]
L0003  stp      x23, x22, [sp, #0x190]
L0004  stp      x21, x20, [sp, #0x1a0]
L0005  stp      x19, x30, [sp, #0x1b0]
L0006  adrp     x19, ext_00000
L0007  ldrb     w8, [x19, #0xff0]
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0021
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0x828]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x688]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x19, #0xff0]
L0021  stp      xzr, xzr, [sp, #0x158]
L0022  str      xzr, [sp, #0x150]
L0023  ldr      x8, [x20, #0x18]
L0024  cbz      x8, L0208
L0025  ldr      x8, [x8, #0x10]
L0026  cbz      x8, L0208
L0027  adrp     x23, ext_00001
L0028  ldr      x23, [x23, #0x698]
L0029  ldr      x19, [x8, #0x20]
L0030  ldr      x21, [x20, #0xb0]
L0031  ldr      x0, [x23]
L0032  ldr      w8, [x0, #0xe0]
L0033  cbnz     w8, L0035
L0034  bl       ext_00016
L0035  mov      x0, x19
L0036  mov      x1, x21
L0037  mov      x2, xzr
L0038  add      x24, sp, #0x90
L0039  bl       FP::op_Subtraction
L0040  ldr      x1, [x20, #0xb8]
L0041  mov      x2, xzr
L0042  mov      x21, x0
L0043  bl       FP::op_Division
L0044  ldr      x19, [x20, #0x18]
L0045  mov      x22, x0
L0046  mov      w0, #1
L0047  mov      x1, xzr
L0048  bl       FP::op_Implicit
L0049  mov      x1, x0
L0050  mov      x0, x22
L0051  mov      x2, xzr
L0052  bl       FP::op_GreaterThanOrEqual
L0053  tbz      w0, #0, L0071
L0054  ldr      x8, [x20, #0xd8]
L0055  ldur     q0, [x20, #0xc8]
L0056  str      x8, [sp, #0x140]
L0057  str      q0, [x24, #0xa0]
L0058  cbz      x19, L0208
L0059  ldr      q0, [x24, #0xa0]
L0060  ldr      x8, [sp, #0x140]
L0061  add      x1, sp, #0x110
L0062  mov      x0, x19
L0063  mov      x2, xzr
L0064  str      q0, [x24, #0x80]
L0065  str      x8, [sp, #0x120]
L0066  bl       ActorEntity::set_Position
L0067  mov      x0, x20
L0068  mov      w1, wzr
L0069  bl       SkillTranslateHandle::StopTranslate
L0070  b        L0201
L0071  ldr      x8, [x20, #0xd8]
L0072  ldur     q0, [x20, #0xc8]
L0073  adrp     x9, ext_00001
L0074  ldr      x9, [x9, #0x688]
L0075  str      x8, [sp, #0x140]
L0076  str      q0, [x24, #0xa0]
L0077  ldr      x8, [x20, #0xf0]
L0078  ldr      q0, [x20, #0xe0]
L0079  ldr      x0, [x9]
L0080  add      x25, x20, #0xe0
L0081  str      x8, [sp, #0x100]
L0082  str      q0, [x24, #0x60]
L0083  ldr      w8, [x0, #0xe0]
L0084  cbnz     w8, L0086
L0085  bl       ext_00016
L0086  ldr      x8, [sp, #0x140]
L0087  ldr      q0, [x24, #0xa0]
L0088  ldr      q1, [x24, #0x60]
L0089  ldr      x9, [sp, #0x100]
L0090  str      x8, [sp, #0xc0]
L0091  add      x8, sp, #0xd0
L0092  add      x0, sp, #0xb0
L0093  add      x1, sp, #0x90
L0094  mov      x2, xzr
L0095  str      q0, [x24, #0x20]
L0096  str      q1, [x24]
L0097  str      x9, [sp, #0xa0]
L0098  bl       TSVector::op_Subtraction
L0099  ldr      x8, [sp, #0xe0]
L0100  ldr      q0, [x24, #0x40]
L0101  add      x0, sp, #0x60
L0102  mov      x1, x22
L0103  str      x8, [sp, #0x160]
L0104  str      q0, [x24, #0xc0]
L0105  ldr      x9, [x25, #0x10]
L0106  ldr      q1, [x25]
L0107  str      x8, [sp, #0x70]
L0108  add      x8, sp, #0x78
L0109  mov      x2, xzr
L0110  str      q0, [sp, #0x60]
L0111  str      x9, [sp, #0xe0]
L0112  str      q1, [x24, #0x40]
L0113  bl       TSVector::op_Multiply
L0114  ldr      x8, [sp, #0x88]
L0115  ldur     q0, [sp, #0x78]
L0116  ldr      q1, [x24, #0x40]
L0117  ldr      x9, [sp, #0xe0]
L0118  str      x8, [sp, #0x30]
L0119  add      x8, sp, #0x78
L0120  add      x0, sp, #0x40
L0121  add      x1, sp, #0x20
L0122  mov      x2, xzr
L0123  str      q0, [sp, #0x20]
L0124  str      q1, [sp, #0x40]
L0125  str      x9, [sp, #0x50]
L0126  bl       TSVector::op_Addition
L0127  ldr      x0, [x23]
L0128  ldr      x24, [sp, #0x88]
L0129  ldr      x25, [sp, #0x78]
L0130  ldr      x22, [x20, #0xc0]
L0131  ldr      w8, [x0, #0xe0]
L0132  cbnz     w8, L0134
L0133  bl       ext_00016
L0134  adrp     x26, ext_00241
L0135  ldr      x26, [x26, #0x828]
L0136  mov      x0, x22
L0137  mov      x1, x21
L0138  mov      x2, xzr
L0139  bl       FP::op_Multiply
L0140  ldr      x8, [x20, #0xa8]
L0141  mov      x20, x0
L0142  mov      x1, x21
L0143  mov      x2, xzr
L0144  mov      x0, x8
L0145  bl       FP::op_Multiply
L0146  mov      x1, x21
L0147  mov      x2, xzr
L0148  bl       FP::op_Multiply
L0149  mov      x21, x0
L0150  mov      w0, #2
L0151  mov      x1, xzr
L0152  bl       FP::op_Implicit
L0153  mov      x1, x0
L0154  mov      x0, x21
L0155  mov      x2, xzr
L0156  bl       FP::op_Division
L0157  mov      x1, x0
L0158  mov      x0, x20
L0159  mov      x2, xzr
L0160  bl       FP::op_Subtraction
L0161  mov      x20, x0
L0162  mov      w0, wzr
L0163  mov      x1, xzr
L0164  bl       FP::op_Implicit
L0165  mov      x1, x0
L0166  mov      x0, x20
L0167  mov      x2, xzr
L0168  bl       FP::op_LessThan
L0169  tbz      w0, #0, L0178
L0170  ldr      x0, [x23]
L0171  ldr      w8, [x0, #0xe0]
L0172  cbnz     w8, L0174
L0173  bl       ext_00016
L0174  mov      w0, wzr
L0175  mov      x1, xzr
L0176  bl       FP::op_Implicit
L0177  mov      x20, x0
L0178  ldr      x0, [x26]
L0179  ldr      w8, [x0, #0xe0]
L0180  cbnz     w8, L0183
L0181  bl       ext_00016
L0182  ldr      x0, [x26]
L0183  ldr      x8, [x23]
L0184  ldr      x9, [x0, #0xb8]
L0185  ldr      w10, [x8, #0xe0]
L0186  ldr      x21, [x9]
L0187  cbnz     w10, L0190
L0188  mov      x0, x8
L0189  bl       ext_00016
L0190  mov      x0, x20
L0191  mov      x1, x21
L0192  mov      x2, xzr
L0193  bl       FP::op_Addition
L0194  cbz      x19, L0208
L0195  stp      x25, x0, [sp, #8]
L0196  add      x1, sp, #8
L0197  mov      x0, x19
L0198  mov      x2, xzr
L0199  str      x24, [sp, #0x18]
L0200  bl       ActorEntity::set_Position
L0201  ldp      x19, x30, [sp, #0x1b0]
L0202  ldp      x21, x20, [sp, #0x1a0]
L0203  ldp      x23, x22, [sp, #0x190]
L0204  ldp      x25, x24, [sp, #0x180]
L0205  ldp      x28, x26, [sp, #0x170]
L0206  add      sp, sp, #0x1c0
L0207  ret
L0208  bl       ext_00011

; 100028  SkillTranslateHandle::UpdateNormalTranslate()
L0000  sub      sp, sp, #0x80
L0001  stp      x25, x24, [sp, #0x40]
L0002  stp      x23, x22, [sp, #0x50]
L0003  stp      x21, x20, [sp, #0x60]
L0004  stp      x19, x30, [sp, #0x70]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xff1]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xff1]
L0014  ldr      x8, [x19, #0x18]
L0015  cbz      x8, L0166
L0016  ldr      x8, [x8, #0x10]
L0017  cbz      x8, L0166
L0018  adrp     x25, ext_00001
L0019  ldr      x25, [x25, #0x698]
L0020  ldr      x21, [x19, #0x48]
L0021  ldr      x20, [x8, #0x10]
L0022  ldr      x22, [x19, #0x78]
L0023  ldr      x0, [x25]
L0024  ldr      w8, [x0, #0xe0]
L0025  cbnz     w8, L0027
L0026  bl       ext_00016
L0027  mov      x0, x22
L0028  mov      x1, x20
L0029  mov      x2, xzr
L0030  bl       FP::op_Multiply
L0031  ldp      x8, x1, [x19, #0x88]
L0032  mov      x22, x0
L0033  mov      x2, xzr
L0034  mov      x0, x8
L0035  bl       FP::op_Subtraction
L0036  mov      x23, x0
L0037  mov      x0, x22
L0038  mov      x1, x23
L0039  mov      x2, xzr
L0040  bl       FP::op_GreaterThan
L0041  ldrb     w8, [x19, #0x98]
L0042  tst      w0, #1
L0043  csel     x22, x23, x22, ne
L0044  cbz      w8, L0104
L0045  ldr      x0, [x25]
L0046  ldr      x23, [x19, #0x60]
L0047  ldr      w8, [x0, #0xe0]
L0048  cbnz     w8, L0050
L0049  bl       ext_00016
L0050  mov      w0, wzr
L0051  mov      x1, xzr
L0052  bl       FP::op_Implicit
L0053  mov      x1, x0
L0054  mov      x0, x23
L0055  mov      x2, xzr
L0056  bl       FP::op_LessThan
L0057  tbz      w0, #0, L0075
L0058  ldr      x0, [x19, #0x18]
L0059  cbz      x0, L0166
L0060  add      x8, sp, #0x20
L0061  mov      x1, xzr
L0062  bl       ActorEntity::get_Position
L0063  ldr      x0, [x25]
L0064  ldr      x23, [sp, #0x20]
L0065  ldr      x24, [x19, #0xa0]
L0066  ldr      w8, [x0, #0xe0]
L0067  cbnz     w8, L0069
L0068  bl       ext_00016
L0069  mov      x0, x23
L0070  mov      x1, x24
L0071  mov      x2, xzr
L0072  bl       FP::op_LessThanOrEqual
L0073  tbz      w0, #0, L0104
L0074  b        L0118
L0075  ldr      x0, [x25]
L0076  ldr      x23, [x19, #0x60]
L0077  ldr      w8, [x0, #0xe0]
L0078  cbnz     w8, L0080
L0079  bl       ext_00016
L0080  mov      w0, wzr
L0081  mov      x1, xzr
L0082  bl       FP::op_Implicit
L0083  mov      x1, x0
L0084  mov      x0, x23
L0085  mov      x2, xzr
L0086  bl       FP::op_GreaterThan
L0087  tbz      w0, #0, L0104
L0088  ldr      x0, [x19, #0x18]
L0089  cbz      x0, L0166
L0090  add      x8, sp, #0x20
L0091  mov      x1, xzr
L0092  bl       ActorEntity::get_Position
L0093  ldr      x0, [x25]
L0094  ldr      x23, [sp, #0x20]
L0095  ldr      x24, [x19, #0xa0]
L0096  ldr      w8, [x0, #0xe0]
L0097  cbnz     w8, L0099
L0098  bl       ext_00016
L0099  mov      x0, x23
L0100  mov      x1, x24
L0101  mov      x2, xzr
L0102  bl       FP::op_GreaterThanOrEqual
L0103  tbnz     w0, #0, L0118
L0104  ldr      x8, [x19, #0x70]
L0105  ldr      q0, [x19, #0x60]
L0106  str      x8, [sp, #0x30]
L0107  str      q0, [sp, #0x20]
L0108  cbz      x21, L0166
L0109  ldr      q0, [sp, #0x20]
L0110  ldr      x8, [sp, #0x30]
L0111  mov      x1, sp
L0112  mov      x0, x21
L0113  mov      x2, x22
L0114  mov      x3, xzr
L0115  str      q0, [sp]
L0116  str      x8, [sp, #0x10]
L0117  bl       ActorMoveCmpt::StartTranslateDir
L0118  ldr      x0, [x25]
L0119  ldr      x21, [x19, #0x90]
L0120  ldr      w8, [x0, #0xe0]
L0121  cbnz     w8, L0123
L0122  bl       ext_00016
L0123  mov      x0, x21
L0124  mov      x1, x22
L0125  mov      x2, xzr
L0126  bl       FP::op_Addition
L0127  ldr      x1, [x19, #0x88]
L0128  mov      x2, xzr
L0129  str      x0, [x19, #0x90]
L0130  bl       FP::op_GreaterThanOrEqual
L0131  tbz      w0, #0, L0146
L0132  ldr      x0, [x19, #0x48]
L0133  cbz      x0, L0166
L0134  mov      x1, xzr
L0135  bl       ActorMoveCmpt::MoveToGround
L0136  ldr      x8, [x19, #0x18]
L0137  cbz      x8, L0166
L0138  ldr      x8, [x8, #0x10]
L0139  cbz      x8, L0166
L0140  ldr      x0, [x8, #0x58]
L0141  cbz      x0, L0166
L0142  add      x1, x19, #0x50
L0143  mov      x2, xzr
L0144  bl       FTimerMgr::DestroyTimer
L0145  b        L0160
L0146  ldr      x0, [x25]
L0147  ldp      x21, x22, [x19, #0x78]
L0148  ldr      w8, [x0, #0xe0]
L0149  cbnz     w8, L0151
L0150  bl       ext_00016
L0151  mov      x0, x22
L0152  mov      x1, x20
L0153  mov      x2, xzr
L0154  bl       FP::op_Multiply
L0155  mov      x1, x0
L0156  mov      x0, x21
L0157  mov      x2, xzr
L0158  bl       FP::op_Addition
L0159  str      x0, [x19, #0x78]
L0160  ldp      x19, x30, [sp, #0x70]
L0161  ldp      x21, x20, [sp, #0x60]
L0162  ldp      x23, x22, [sp, #0x50]
L0163  ldp      x25, x24, [sp, #0x40]
L0164  add      sp, sp, #0x80
L0165  ret
L0166  bl       ext_00011
