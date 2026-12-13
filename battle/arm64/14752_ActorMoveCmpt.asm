; 99476  ActorMoveCmpt::get_SqrTargetDist()
L0000  ldr      x0, [x0, #0x68]
L0001  ret

; 99477  ActorMoveCmpt::get_Laps()
L0000  ldr      w0, [x0, #0x80]
L0001  ret

; 99478  ActorMoveCmpt::Awake()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00000
L0004  adrp     x22, ext_00241
L0005  adrp     x20, ext_00241
L0006  adrp     x21, ext_00241
L0007  ldrb     w8, [x23, #0xea7]
L0008  ldr      x22, [x22, #0x800]
L0009  ldr      x20, [x20, #0x808]
L0010  ldr      x21, [x21, #0x810]
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0024
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0x800]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00241
L0017  ldr      x0, [x0, #0x810]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00241
L0020  ldr      x0, [x0, #0x808]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x23, #0xea7]
L0024  strb     wzr, [x19, #0x84]
L0025  ldr      x0, [x22]
L0026  bl       ext_00004
L0027  ldr      x2, [x20]
L0028  mov      x1, x19
L0029  mov      x3, xzr
L0030  mov      x20, x0
L0031  bl       ext_00028
L0032  ldr      x3, [x21]
L0033  mov      x0, x19
L0034  mov      x2, x20
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  mov      w1, wzr
L0038  ldp      x23, x22, [sp], #0x30
L0039  b        ext_00285

; 99479  ActorMoveCmpt::OnStartMoveToPos(MoveParm)
L0000  str      x30, [sp, #-0x10]!
L0001  str      x1, [x0, #0x50]
L0002  cbz      x1, L0018
L0003  ldr      w8, [x1, #0x18]
L0004  mov      w9, #1
L0005  strb     w9, [x0, #0x48]
L0006  cmp      w8, #1
L0007  str      w8, [x0, #0x4c]
L0008  b.eq     L0013
L0009  cbnz     w8, L0016
L0010  ldr      x1, [x1, #0x10]
L0011  ldr      x30, [sp], #0x10
L0012  b        ActorMoveCmpt::RebuildMovePath
L0013  strb     wzr, [x0, #0x38]
L0014  ldr      x30, [sp], #0x10
L0015  b        ActorMoveCmpt::CreatThreeBezierCurve
L0016  ldr      x30, [sp], #0x10
L0017  ret
L0018  bl       ext_00011

; 99480  ActorMoveCmpt::FixedUpdate(deltaTime)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      x19, x0
L0003  ldr      x0, [x0, #0x10]
L0004  cbz      x0, L0035
L0005  mov      x20, x1
L0006  mov      x1, xzr
L0007  bl       ActorEntity::get_IsDied
L0008  tbnz     w0, #0, L0032
L0009  mov      x0, x19
L0010  mov      x1, xzr
L0011  bl       ActorEntityCmpt::get_Context
L0012  cbz      x0, L0035
L0013  ldrb     w8, [x0, #0xa8]
L0014  cbnz     w8, L0032
L0015  mov      x0, x19
L0016  bl       ActorMoveCmpt::CanMoveToBackOnCurrState
L0017  tbz      w0, #0, L0032
L0018  mov      x0, x19
L0019  bl       ActorMoveCmpt::CanMoveOnCurrState
L0020  tbz      w0, #0, L0032
L0021  ldrb     w8, [x19, #0x48]
L0022  cbz      w8, L0032
L0023  ldr      x0, [x19, #0x10]
L0024  mov      x1, xzr
L0025  bl       ActorEntityHelper::TryMoveState
L0026  tbz      w0, #0, L0032
L0027  mov      x0, x19
L0028  ldp      x19, x30, [sp, #0x10]
L0029  mov      x1, x20
L0030  ldr      x20, [sp], #0x20
L0031  b        ActorMoveCmpt::UpdatePathMoveStep
L0032  ldp      x19, x30, [sp, #0x10]
L0033  ldr      x20, [sp], #0x20
L0034  ret
L0035  bl       ext_00011

; 99481  ActorMoveCmpt::UpdatePathMoveStep(deltaTime)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xea8]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xea8]
L0013  ldr      x21, [x19, #0x10]
L0014  mov      x0, x19
L0015  bl       ActorMoveCmpt::IsMoveFinished
L0016  tbz      w0, #0, L0024
L0017  ldr      x8, [x19, #0x50]
L0018  cbz      x8, L0071
L0019  ldrb     w8, [x8, #0x50]
L0020  cbz      w8, L0061
L0021  mov      w1, #3
L0022  mov      x0, x21
L0023  b        L0063
L0024  cbz      x21, L0071
L0025  ldr      x8, [x21, #0x188]
L0026  cbz      x8, L0071
L0027  ldr      x8, [x8, #0x28]
L0028  cbz      x8, L0071
L0029  adrp     x9, ext_00001
L0030  ldr      x9, [x9, #0x698]
L0031  ldr      x22, [x8, #0x58]
L0032  ldr      x0, [x9]
L0033  ldr      w9, [x0, #0xe0]
L0034  cbnz     w9, L0036
L0035  bl       ext_00016
L0036  mov      w0, #1
L0037  mov      x1, xzr
L0038  bl       FP::op_Implicit
L0039  ldr      x8, [x21, #0x188]
L0040  cbz      x8, L0071
L0041  mov      x21, x0
L0042  ldr      x0, [x8, #0x28]
L0043  cbz      x0, L0071
L0044  mov      x1, xzr
L0045  bl       ActorAttrData::get_MoveSpeedAdditiveRate
L0046  mov      x1, x0
L0047  mov      x0, x21
L0048  mov      x2, xzr
L0049  bl       FP::op_Addition
L0050  mov      x1, x0
L0051  mov      x0, x22
L0052  mov      x2, xzr
L0053  bl       FP::op_Multiply
L0054  mov      x1, x0
L0055  mov      x0, x19
L0056  mov      x2, x20
L0057  ldp      x19, x30, [sp, #0x20]
L0058  ldp      x21, x20, [sp, #0x10]
L0059  ldr      x22, [sp], #0x30
L0060  b        ActorMoveCmpt::MoveByPathList
L0061  ldr      x0, [x19, #0x10]
L0062  mov      w1, #2
L0063  mov      x2, xzr
L0064  mov      x3, xzr
L0065  bl       ActorEntityEventHelper::SendStateEvent
L0066  mov      x0, x19
L0067  ldp      x19, x30, [sp, #0x20]
L0068  ldp      x21, x20, [sp, #0x10]
L0069  ldr      x22, [sp], #0x30
L0070  b        ActorMoveCmpt::ResetMove
L0071  bl       ext_00011

; 99482  ActorMoveCmpt::CreatThreeBezierCurve(MoveParm)
L0000  stp      x28, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  sub      sp, sp, #0x660
L0006  adrp     x21, ext_00000
L0007  ldrb     w8, [x21, #0xea9]
L0008  mov      x19, x1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0xb30]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x688]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x21, #0xea9]
L0022  str      xzr, [sp, #0x610]
L0023  str      xzr, [sp, #0x608]
L0024  str      xzr, [sp, #0x600]
L0025  str      xzr, [sp, #0x5f0]
L0026  str      xzr, [sp, #0x5e8]
L0027  str      xzr, [sp, #0x5e0]
L0028  str      xzr, [sp, #0x5d0]
L0029  str      xzr, [sp, #0x5c8]
L0030  str      xzr, [sp, #0x5c0]
L0031  str      xzr, [sp, #0x5b0]
L0032  str      xzr, [sp, #0x5a8]
L0033  str      xzr, [sp, #0x5a0]
L0034  str      xzr, [sp, #0x590]
L0035  str      xzr, [sp, #0x588]
L0036  str      xzr, [sp, #0x580]
L0037  str      xzr, [sp, #0x570]
L0038  str      xzr, [sp, #0x568]
L0039  str      xzr, [sp, #0x560]
L0040  str      xzr, [sp, #0x550]
L0041  str      xzr, [sp, #0x548]
L0042  str      xzr, [sp, #0x540]
L0043  str      xzr, [sp, #0x530]
L0044  str      xzr, [sp, #0x528]
L0045  str      xzr, [sp, #0x520]
L0046  str      xzr, [sp, #0x510]
L0047  str      xzr, [sp, #0x508]
L0048  str      xzr, [sp, #0x500]
L0049  str      xzr, [sp, #0x4f0]
L0050  str      xzr, [sp, #0x4e8]
L0051  str      xzr, [sp, #0x4e0]
L0052  ldr      x8, [x20, #0x10]
L0053  cbz      x8, L0475
L0054  ldr      x8, [x8, #0x30]
L0055  cbz      x8, L0475
L0056  adrp     x23, ext_00001
L0057  ldr      x23, [x23, #0x688]
L0058  ldr      x9, [x8, #0x48]
L0059  ldur     q0, [x8, #0x38]
L0060  ldr      x0, [x23]
L0061  str      x9, [sp, #0x610]
L0062  str      q0, [sp, #0x600]
L0063  ldr      w8, [x0, #0xe0]
L0064  cbnz     w8, L0067
L0065  bl       ext_00016
L0066  ldr      x0, [x23]
L0067  ldr      x8, [x0, #0xb8]
L0068  ldr      x9, [x8, #0x48]
L0069  ldur     q0, [x8, #0x38]
L0070  str      x9, [sp, #0x5f0]
L0071  str      q0, [sp, #0x5e0]
L0072  cbz      x19, L0475
L0073  adrp     x25, ext_00001
L0074  ldr      x25, [x25, #0x698]
L0075  ldr      x21, [x19, #0x28]
L0076  ldr      x0, [x25]
L0077  ldr      w8, [x0, #0xe0]
L0078  cbnz     w8, L0080
L0079  bl       ext_00016
L0080  adrp     x24, ext_00202
L0081  ldr      x24, [x24, #0xb30]
L0082  mov      w0, wzr
L0083  mov      x1, xzr
L0084  bl       FP::op_Implicit
L0085  ldr      x3, [x19, #0x30]
L0086  mov      x2, x0
L0087  add      x0, sp, #0x5e0
L0088  mov      x1, x21
L0089  mov      x4, xzr
L0090  bl       TSVector::Set
L0091  ldr      x8, [x23]
L0092  mov      w0, wzr
L0093  mov      x1, xzr
L0094  ldr      x8, [x8, #0xb8]
L0095  ldur     q0, [x8, #0x38]
L0096  ldr      x8, [x8, #0x48]
L0097  str      q0, [sp, #0x5c0]
L0098  str      x8, [sp, #0x5d0]
L0099  ldr      x21, [x19, #0x38]
L0100  bl       FP::op_Implicit
L0101  ldr      x3, [x19, #0x40]
L0102  mov      x2, x0
L0103  add      x0, sp, #0x5c0
L0104  mov      x1, x21
L0105  mov      x4, xzr
L0106  bl       TSVector::Set
L0107  ldr      x8, [x20, #0x30]
L0108  ldr      q0, [x20, #0x20]
L0109  mov      w21, #1
L0110  mov      w26, #0x18
L0111  str      x8, [sp, #0x5b0]
L0112  str      q0, [sp, #0x5a0]
L0113  ldr      x0, [x25]
L0114  ldr      w8, [x0, #0xe0]
L0115  cbnz     w8, L0117
L0116  bl       ext_00016
L0117  mov      w0, w21
L0118  mov      x1, xzr
L0119  bl       FP::op_Implicit
L0120  ldr      x1, [x19, #0x48]
L0121  mov      x2, xzr
L0122  bl       FP::op_LessThan
L0123  tbz      w0, #0, L0430
L0124  ldr      x0, [x25]
L0125  ldr      w8, [x0, #0xe0]
L0126  cbnz     w8, L0128
L0127  bl       ext_00016
L0128  mov      w0, w21
L0129  mov      x1, xzr
L0130  bl       FP::op_Implicit
L0131  ldr      x1, [x19, #0x48]
L0132  mov      x2, xzr
L0133  bl       FP::op_Division
L0134  ldr      q0, [sp, #0x600]
L0135  ldr      x9, [sp, #0x610]
L0136  ldr      q1, [sp, #0x5e0]
L0137  ldr      x10, [sp, #0x5f0]
L0138  ldr      x8, [x23]
L0139  str      q0, [sp, #0x4c0]
L0140  str      x9, [sp, #0x4d0]
L0141  str      q1, [sp, #0x4a0]
L0142  str      x10, [sp, #0x4b0]
L0143  str      q0, [sp, #0x480]
L0144  str      x9, [sp, #0x490]
L0145  ldr      w9, [x8, #0xe0]
L0146  mov      x22, x0
L0147  cbnz     w9, L0150
L0148  mov      x0, x8
L0149  bl       ext_00016
L0150  ldr      x8, [sp, #0x4b0]
L0151  ldr      q0, [sp, #0x4a0]
L0152  ldr      q1, [sp, #0x480]
L0153  ldr      x9, [sp, #0x490]
L0154  str      x8, [sp, #0x470]
L0155  add      x8, sp, #0x640
L0156  add      x0, sp, #0x460
L0157  add      x1, sp, #0x440
L0158  mov      x2, xzr
L0159  str      q0, [sp, #0x460]
L0160  str      q1, [sp, #0x440]
L0161  str      x9, [sp, #0x450]
L0162  bl       TSVector::op_Subtraction
L0163  ldr      x8, [sp, #0x650]
L0164  ldr      q0, [sp, #0x640]
L0165  add      x0, sp, #0x420
L0166  mov      x1, x22
L0167  str      x8, [sp, #0x430]
L0168  add      x8, sp, #0x640
L0169  mov      x2, xzr
L0170  str      q0, [sp, #0x420]
L0171  bl       TSVector::op_Multiply
L0172  ldr      x8, [sp, #0x650]
L0173  ldr      q0, [sp, #0x640]
L0174  ldr      q1, [sp, #0x4c0]
L0175  ldr      x9, [sp, #0x4d0]
L0176  str      x8, [sp, #0x3f0]
L0177  add      x8, sp, #0x640
L0178  add      x0, sp, #0x400
L0179  add      x1, sp, #0x3e0
L0180  mov      x2, xzr
L0181  str      q0, [sp, #0x3e0]
L0182  str      q1, [sp, #0x400]
L0183  str      x9, [sp, #0x410]
L0184  bl       TSVector::op_Addition
L0185  ldr      x8, [sp, #0x650]
L0186  ldr      q0, [sp, #0x640]
L0187  ldr      q1, [sp, #0x5e0]
L0188  ldr      x9, [sp, #0x5f0]
L0189  ldr      q2, [sp, #0x5c0]
L0190  ldr      x10, [sp, #0x5d0]
L0191  str      x8, [sp, #0x590]
L0192  add      x8, sp, #0x640
L0193  add      x0, sp, #0x3a0
L0194  add      x1, sp, #0x380
L0195  mov      x2, xzr
L0196  str      q0, [sp, #0x580]
L0197  str      q1, [sp, #0x3c0]
L0198  str      x9, [sp, #0x3d0]
L0199  str      q2, [sp, #0x3a0]
L0200  str      x10, [sp, #0x3b0]
L0201  str      x9, [sp, #0x390]
L0202  str      q1, [sp, #0x380]
L0203  bl       TSVector::op_Subtraction
L0204  ldr      x8, [sp, #0x650]
L0205  ldr      q0, [sp, #0x640]
L0206  add      x0, sp, #0x360
L0207  mov      x1, x22
L0208  str      x8, [sp, #0x370]
L0209  add      x8, sp, #0x640
L0210  mov      x2, xzr
L0211  str      q0, [sp, #0x360]
L0212  bl       TSVector::op_Multiply
L0213  ldr      x8, [sp, #0x650]
L0214  ldr      q0, [sp, #0x640]
L0215  ldr      q1, [sp, #0x3c0]
L0216  ldr      x9, [sp, #0x3d0]
L0217  str      x8, [sp, #0x330]
L0218  add      x8, sp, #0x640
L0219  add      x0, sp, #0x340
L0220  add      x1, sp, #0x320
L0221  mov      x2, xzr
L0222  str      q0, [sp, #0x320]
L0223  str      q1, [sp, #0x340]
L0224  str      x9, [sp, #0x350]
L0225  bl       TSVector::op_Addition
L0226  ldr      x8, [sp, #0x650]
L0227  ldr      q0, [sp, #0x640]
L0228  ldr      q1, [sp, #0x5c0]
L0229  ldr      x9, [sp, #0x5d0]
L0230  ldr      q2, [sp, #0x5a0]
L0231  ldr      x10, [sp, #0x5b0]
L0232  str      x8, [sp, #0x570]
L0233  add      x8, sp, #0x640
L0234  add      x0, sp, #0x2e0
L0235  add      x1, sp, #0x2c0
L0236  mov      x2, xzr
L0237  str      q0, [sp, #0x560]
L0238  str      q1, [sp, #0x300]
L0239  str      x9, [sp, #0x310]
L0240  str      q2, [sp, #0x2e0]
L0241  str      x10, [sp, #0x2f0]
L0242  str      x9, [sp, #0x2d0]
L0243  str      q1, [sp, #0x2c0]
L0244  bl       TSVector::op_Subtraction
L0245  ldr      x8, [sp, #0x650]
L0246  ldr      q0, [sp, #0x640]
L0247  add      x0, sp, #0x2a0
L0248  mov      x1, x22
L0249  str      x8, [sp, #0x2b0]
L0250  add      x8, sp, #0x640
L0251  mov      x2, xzr
L0252  str      q0, [sp, #0x2a0]
L0253  bl       TSVector::op_Multiply
L0254  ldr      x8, [sp, #0x650]
L0255  ldr      q0, [sp, #0x640]
L0256  ldr      q1, [sp, #0x300]
L0257  ldr      x9, [sp, #0x310]
L0258  str      x8, [sp, #0x270]
L0259  add      x8, sp, #0x640
L0260  add      x0, sp, #0x280
L0261  add      x1, sp, #0x260
L0262  mov      x2, xzr
L0263  str      q0, [sp, #0x260]
L0264  str      q1, [sp, #0x280]
L0265  str      x9, [sp, #0x290]
L0266  bl       TSVector::op_Addition
L0267  ldr      x8, [sp, #0x650]
L0268  ldr      q0, [sp, #0x640]
L0269  ldr      q1, [sp, #0x580]
L0270  ldr      x9, [sp, #0x590]
L0271  ldr      q2, [sp, #0x560]
L0272  ldr      x10, [sp, #0x570]
L0273  str      x8, [sp, #0x550]
L0274  add      x8, sp, #0x640
L0275  add      x0, sp, #0x220
L0276  add      x1, sp, #0x200
L0277  mov      x2, xzr
L0278  str      q0, [sp, #0x540]
L0279  str      q1, [sp, #0x240]
L0280  str      x9, [sp, #0x250]
L0281  str      q2, [sp, #0x220]
L0282  str      x10, [sp, #0x230]
L0283  str      x9, [sp, #0x210]
L0284  str      q1, [sp, #0x200]
L0285  bl       TSVector::op_Subtraction
L0286  ldr      x8, [sp, #0x650]
L0287  ldr      q0, [sp, #0x640]
L0288  add      x0, sp, #0x1e0
L0289  mov      x1, x22
L0290  str      x8, [sp, #0x1f0]
L0291  add      x8, sp, #0x640
L0292  mov      x2, xzr
L0293  str      q0, [sp, #0x1e0]
L0294  bl       TSVector::op_Multiply
L0295  ldr      x8, [sp, #0x650]
L0296  ldr      q0, [sp, #0x640]
L0297  ldr      q1, [sp, #0x240]
L0298  ldr      x9, [sp, #0x250]
L0299  str      x8, [sp, #0x1b0]
L0300  add      x8, sp, #0x640
L0301  add      x0, sp, #0x1c0
L0302  add      x1, sp, #0x1a0
L0303  mov      x2, xzr
L0304  str      q0, [sp, #0x1a0]
L0305  str      q1, [sp, #0x1c0]
L0306  str      x9, [sp, #0x1d0]
L0307  bl       TSVector::op_Addition
L0308  ldr      x8, [sp, #0x650]
L0309  ldr      q0, [sp, #0x640]
L0310  ldr      q1, [sp, #0x560]
L0311  ldr      x9, [sp, #0x570]
L0312  ldr      q2, [sp, #0x540]
L0313  ldr      x10, [sp, #0x550]
L0314  str      x8, [sp, #0x530]
L0315  add      x8, sp, #0x640
L0316  add      x0, sp, #0x160
L0317  add      x1, sp, #0x140
L0318  mov      x2, xzr
L0319  str      q0, [sp, #0x520]
L0320  str      q1, [sp, #0x180]
L0321  str      x9, [sp, #0x190]
L0322  str      q2, [sp, #0x160]
L0323  str      x10, [sp, #0x170]
L0324  str      x9, [sp, #0x150]
L0325  str      q1, [sp, #0x140]
L0326  bl       TSVector::op_Subtraction
L0327  ldr      x8, [sp, #0x650]
L0328  ldr      q0, [sp, #0x640]
L0329  add      x0, sp, #0x120
L0330  mov      x1, x22
L0331  str      x8, [sp, #0x130]
L0332  add      x8, sp, #0x640
L0333  mov      x2, xzr
L0334  str      q0, [sp, #0x120]
L0335  bl       TSVector::op_Multiply
L0336  ldr      x8, [sp, #0x650]
L0337  ldr      q0, [sp, #0x640]
L0338  ldr      q1, [sp, #0x180]
L0339  ldr      x9, [sp, #0x190]
L0340  str      x8, [sp, #0xf0]
L0341  add      x8, sp, #0x640
L0342  add      x0, sp, #0x100
L0343  add      x1, sp, #0xe0
L0344  mov      x2, xzr
L0345  str      q0, [sp, #0xe0]
L0346  str      q1, [sp, #0x100]
L0347  str      x9, [sp, #0x110]
L0348  bl       TSVector::op_Addition
L0349  ldr      x8, [sp, #0x650]
L0350  ldr      q0, [sp, #0x640]
L0351  ldr      q1, [sp, #0x520]
L0352  ldr      x9, [sp, #0x530]
L0353  str      x8, [sp, #0x510]
L0354  str      x8, [sp, #0xb0]
L0355  add      x8, sp, #0x640
L0356  add      x0, sp, #0xa0
L0357  add      x1, sp, #0x80
L0358  mov      x2, xzr
L0359  str      q0, [sp, #0x500]
L0360  str      q1, [sp, #0xc0]
L0361  str      x9, [sp, #0xd0]
L0362  str      q0, [sp, #0xa0]
L0363  str      x9, [sp, #0x90]
L0364  str      q1, [sp, #0x80]
L0365  bl       TSVector::op_Subtraction
L0366  ldr      x8, [sp, #0x650]
L0367  ldr      q0, [sp, #0x640]
L0368  add      x0, sp, #0x60
L0369  mov      x1, x22
L0370  str      x8, [sp, #0x70]
L0371  add      x8, sp, #0x640
L0372  mov      x2, xzr
L0373  str      q0, [sp, #0x60]
L0374  bl       TSVector::op_Multiply
L0375  ldr      x8, [sp, #0x650]
L0376  ldr      q0, [sp, #0x640]
L0377  ldr      q1, [sp, #0xc0]
L0378  ldr      x9, [sp, #0xd0]
L0379  str      x8, [sp, #0x30]
L0380  add      x8, sp, #0x640
L0381  add      x0, sp, #0x40
L0382  add      x1, sp, #0x20
L0383  mov      x2, xzr
L0384  str      q0, [sp, #0x20]
L0385  str      q1, [sp, #0x40]
L0386  str      x9, [sp, #0x50]
L0387  bl       TSVector::op_Addition
L0388  ldr      x8, [sp, #0x650]
L0389  ldr      q0, [sp, #0x640]
L0390  str      x8, [sp, #0x4f0]
L0391  str      q0, [sp, #0x4e0]
L0392  ldr      x0, [x20, #0x40]
L0393  str      q0, [sp]
L0394  str      x8, [sp, #0x10]
L0395  cbz      x0, L0475
L0396  ldr      q0, [sp]
L0397  ldr      x8, [sp, #0x10]
L0398  ldr      x10, [x24]
L0399  str      q0, [sp, #0x620]
L0400  str      x8, [sp, #0x630]
L0401  ldr      w9, [x0, #0x1c]
L0402  ldr      x8, [x0, #0x10]
L0403  add      w9, w9, #1
L0404  str      w9, [x0, #0x1c]
L0405  cbz      x8, L0475
L0406  ldrsw    x9, [x0, #0x18]
L0407  ldr      w11, [x8, #0x18]
L0408  cmp      w9, w11
L0409  b.hs     L0419
L0410  add      w10, w9, #1
L0411  str      w10, [x0, #0x18]
L0412  ldr      x10, [sp, #0x630]
L0413  ldr      q0, [sp, #0x620]
L0414  nop
L0415  madd     x8, x9, x26, x8
L0416  str      x10, [x8, #0x30]
L0417  str      q0, [x8, #0x20]
L0418  b        L0428
L0419  ldr      x8, [x10, #0x20]
L0420  ldr      q0, [sp, #0x620]
L0421  ldr      x9, [sp, #0x630]
L0422  add      x1, sp, #0x640
L0423  ldr      x8, [x8, #0xc0]
L0424  ldr      x2, [x8, #0x70]
L0425  str      q0, [sp, #0x640]
L0426  str      x9, [sp, #0x650]
L0427  bl       ext_00289
L0428  add      w21, w21, #1
L0429  b        L0113
L0430  ldr      x0, [x20, #0x40]
L0431  ldr      q0, [sp, #0x5a0]
L0432  ldr      x8, [sp, #0x5b0]
L0433  str      q0, [sp, #0x4c0]
L0434  str      x8, [sp, #0x4d0]
L0435  cbz      x0, L0475
L0436  ldr      q0, [sp, #0x4c0]
L0437  ldr      x8, [sp, #0x4d0]
L0438  ldr      x10, [x24]
L0439  str      q0, [sp, #0x620]
L0440  str      x8, [sp, #0x630]
L0441  ldr      w9, [x0, #0x1c]
L0442  ldr      x8, [x0, #0x10]
L0443  add      w9, w9, #1
L0444  str      w9, [x0, #0x1c]
L0445  cbz      x8, L0475
L0446  ldrsw    x9, [x0, #0x18]
L0447  ldr      w11, [x8, #0x18]
L0448  cmp      w9, w11
L0449  b.hs     L0459
L0450  add      w10, w9, #1
L0451  str      w10, [x0, #0x18]
L0452  ldr      x10, [sp, #0x630]
L0453  ldr      q0, [sp, #0x620]
L0454  mov      w11, #0x18
L0455  madd     x8, x9, x11, x8
L0456  str      x10, [x8, #0x30]
L0457  str      q0, [x8, #0x20]
L0458  b        L0468
L0459  ldr      x8, [x10, #0x20]
L0460  ldr      q0, [sp, #0x620]
L0461  ldr      x9, [sp, #0x630]
L0462  add      x1, sp, #0x640
L0463  ldr      x8, [x8, #0xc0]
L0464  ldr      x2, [x8, #0x70]
L0465  str      q0, [sp, #0x640]
L0466  str      x9, [sp, #0x650]
L0467  bl       ext_00289
L0468  add      sp, sp, #0x660
L0469  ldp      x19, x30, [sp, #0x40]
L0470  ldp      x21, x20, [sp, #0x30]
L0471  ldp      x23, x22, [sp, #0x20]
L0472  ldp      x25, x24, [sp, #0x10]
L0473  ldp      x28, x26, [sp], #0x50
L0474  ret
L0475  bl       ext_00011

; 99483  ActorMoveCmpt::CanMoveOnCurrState()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0008
L0003  ldr      x0, [x8, #0xa0]
L0004  cbz      x0, L0008
L0005  mov      x1, xzr
L0006  ldr      x30, [sp], #0x10
L0007  b        BuffManger::CanMove
L0008  bl       ext_00011

; 99484  ActorMoveCmpt::CanMoveToBackOnCurrState()
L0000  sub      sp, sp, #0x130
L0001  str      x28, [sp, #0xf0]
L0002  stp      x23, x22, [sp, #0x100]
L0003  stp      x21, x20, [sp, #0x110]
L0004  stp      x19, x30, [sp, #0x120]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xeaa]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x9b8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x688]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xeaa]
L0017  stp      xzr, xzr, [sp, #0xd8]
L0018  str      xzr, [sp, #0xd0]
L0019  stp      xzr, xzr, [sp, #0xb8]
L0020  str      xzr, [sp, #0xb0]
L0021  ldr      x8, [x19, #0x10]
L0022  cbz      x8, L0108
L0023  ldr      x8, [x8, #0xa0]
L0024  cbz      x8, L0108
L0025  ldrb     w8, [x8, #0x82]
L0026  cbz      w8, L0101
L0027  mov      x0, x19
L0028  mov      x1, xzr
L0029  bl       ActorEntityCmpt::get_Context
L0030  cbz      x0, L0108
L0031  adrp     x8, ext_00001
L0032  ldr      x8, [x8, #0x9b8]
L0033  ldr      x20, [x0, #0x10]
L0034  ldr      x0, [x8]
L0035  bl       ext_00030
L0036  cbz      x0, L0108
L0037  mov      w1, #0x20c
L0038  mov      x2, xzr
L0039  bl       ParamConfigMgr::GetFloatParam
L0040  ldr      x8, [x19, #0x10]
L0041  cbz      x8, L0108
L0042  ldr      x19, [x8, #0x30]
L0043  cbz      x19, L0108
L0044  adrp     x23, ext_00001
L0045  ldr      x23, [x23, #0x688]
L0046  ldr      x8, [x19, #0x48]
L0047  ldur     q0, [x19, #0x38]
L0048  mov      x21, x0
L0049  ldr      x0, [x23]
L0050  str      x8, [sp, #0xe0]
L0051  str      q0, [sp, #0xd0]
L0052  add      x22, sp, #0x98
L0053  ldr      w8, [x0, #0xe0]
L0054  cbnz     w8, L0057
L0055  bl       ext_00016
L0056  ldr      x0, [x23]
L0057  ldr      x8, [x0, #0xb8]
L0058  add      x0, sp, #0x80
L0059  mov      x1, x21
L0060  mov      x2, xzr
L0061  ldr      x9, [x8, #0xd8]
L0062  ldur     q0, [x8, #0xc8]
L0063  add      x8, sp, #0x98
L0064  str      x9, [sp, #0x90]
L0065  str      q0, [sp, #0x80]
L0066  bl       TSVector::op_Multiply
L0067  ldr      x8, [sp, #0xa8]
L0068  ldr      q0, [x22]
L0069  add      x0, sp, #0x60
L0070  mov      x1, x20
L0071  str      x8, [sp, #0x70]
L0072  add      x8, sp, #0x98
L0073  mov      x2, xzr
L0074  str      q0, [sp, #0x60]
L0075  bl       TSVector::op_Multiply
L0076  ldr      x8, [sp, #0xa8]
L0077  ldr      q0, [x22]
L0078  ldr      q1, [sp, #0xd0]
L0079  ldr      x9, [sp, #0xe0]
L0080  str      x8, [sp, #0xc0]
L0081  str      x8, [sp, #0x30]
L0082  add      x8, sp, #0x98
L0083  add      x0, sp, #0x40
L0084  add      x1, sp, #0x20
L0085  mov      x2, xzr
L0086  str      q0, [sp, #0xb0]
L0087  str      q1, [sp, #0x40]
L0088  str      x9, [sp, #0x50]
L0089  str      q0, [sp, #0x20]
L0090  bl       TSVector::op_Addition
L0091  ldr      q0, [x22]
L0092  ldr      x8, [sp, #0xa8]
L0093  mov      x1, sp
L0094  mov      x0, x19
L0095  mov      x2, xzr
L0096  str      q0, [sp]
L0097  str      x8, [sp, #0x10]
L0098  bl       EntityTransform::set_position
L0099  mov      w0, wzr
L0100  b        L0102
L0101  mov      w0, #1
L0102  ldp      x19, x30, [sp, #0x120]
L0103  ldp      x21, x20, [sp, #0x110]
L0104  ldp      x23, x22, [sp, #0x100]
L0105  ldr      x28, [sp, #0xf0]
L0106  add      sp, sp, #0x130
L0107  ret
L0108  bl       ext_00011

; 99485  ActorMoveCmpt::MoveByPathList(speed, deltaTime)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x23, ext_00001
L0005  ldrb     w8, [x22, #0xeab]
L0006  ldr      x23, [x23, #0x698]
L0007  mov      x20, x2
L0008  mov      x21, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0016
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x22, #0xeab]
L0016  ldr      x0, [x23]
L0017  ldr      w8, [x0, #0xe0]
L0018  cbnz     w8, L0020
L0019  bl       ext_00016
L0020  mov      x0, x21
L0021  mov      x1, x20
L0022  mov      x2, xzr
L0023  bl       FP::op_Multiply
L0024  mov      x1, x0
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  mov      w2, wzr
L0029  ldp      x23, x22, [sp], #0x30
L0030  b        ActorMoveCmpt::MoveByPathList

; 99486  ActorMoveCmpt::MoveByPathList(distance, isInitPos)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  sub      sp, sp, #0x280
L0007  adrp     x21, ext_00000
L0008  ldrb     w8, [x21, #0xeac]
L0009  mov      w19, w2
L0010  mov      x22, x1
L0011  mov      x20, x0
L0012  tbnz     w8, #0, L0033
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00241
L0017  ldr      x0, [x0, #0x820]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00202
L0020  ldr      x0, [x0, #0xb20]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00202
L0023  ldr      x0, [x0, #0xb28]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00001
L0026  ldr      x0, [x0, #0xaa0]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00001
L0029  ldr      x0, [x0, #0x688]
L0030  bl       ext_00002
L0031  mov      w8, #1
L0032  strb     w8, [x21, #0xeac]
L0033  str      xzr, [sp, #0x270]
L0034  str      xzr, [sp, #0x268]
L0035  str      xzr, [sp, #0x260]
L0036  str      xzr, [sp, #0x250]
L0037  str      xzr, [sp, #0x248]
L0038  str      xzr, [sp, #0x240]
L0039  str      xzr, [sp, #0x230]
L0040  str      xzr, [sp, #0x228]
L0041  str      xzr, [sp, #0x220]
L0042  str      xzr, [sp, #0x210]
L0043  str      xzr, [sp, #0x208]
L0044  str      xzr, [sp, #0x200]
L0045  stp      xzr, xzr, [sp, #0x1e8]
L0046  str      xzr, [sp, #0x1e0]
L0047  ldr      x8, [x20, #0x10]
L0048  cbz      x8, L0420
L0049  ldr      x0, [x20, #0x40]
L0050  cbz      x0, L0420
L0051  ldr      w9, [x0, #0x18]
L0052  cmp      w9, #1
L0053  b.lt     L0412
L0054  ldr      x21, [x8, #0x30]
L0055  cbz      x21, L0420
L0056  adrp     x8, ext_00202
L0057  ldr      x8, [x8, #0xb28]
L0058  adrp     x29, ext_00001
L0059  ldr      x29, [x29, #0x688]
L0060  ldr      x9, [x21, #0x48]
L0061  ldur     q0, [x21, #0x38]
L0062  ldr      x2, [x8]
L0063  adrp     x27, ext_00001
L0064  ldr      x27, [x27, #0x698]
L0065  add      x8, sp, #0x1c0
L0066  mov      w1, wzr
L0067  add      x28, sp, #0x188
L0068  str      x9, [sp, #0x270]
L0069  str      q0, [sp, #0x260]
L0070  bl       ext_00290
L0071  ldr      q0, [sp, #0x1c0]
L0072  ldr      x8, [sp, #0x1d0]
L0073  ldr      q1, [sp, #0x260]
L0074  ldr      x9, [sp, #0x270]
L0075  ldr      x0, [x29]
L0076  str      q0, [sp, #0x240]
L0077  str      x8, [sp, #0x250]
L0078  str      q0, [sp, #0x1c0]
L0079  str      x8, [sp, #0x1d0]
L0080  str      q1, [sp, #0x1a0]
L0081  str      x9, [sp, #0x1b0]
L0082  ldr      w8, [x0, #0xe0]
L0083  cbnz     w8, L0085
L0084  bl       ext_00016
L0085  ldr      x8, [sp, #0x1d0]
L0086  ldr      q0, [sp, #0x1c0]
L0087  ldr      q1, [sp, #0x1a0]
L0088  ldr      x9, [sp, #0x1b0]
L0089  str      x8, [sp, #0x180]
L0090  add      x8, sp, #0x188
L0091  add      x0, sp, #0x170
L0092  add      x1, sp, #0x150
L0093  mov      x2, xzr
L0094  str      q0, [sp, #0x170]
L0095  str      q1, [sp, #0x150]
L0096  str      x9, [sp, #0x160]
L0097  bl       TSVector::op_Subtraction
L0098  ldr      q0, [x28]
L0099  ldr      x8, [sp, #0x198]
L0100  add      x0, sp, #0x220
L0101  mov      x1, xzr
L0102  str      q0, [sp, #0x220]
L0103  str      x8, [sp, #0x230]
L0104  bl       TSVector::get_magnitude
L0105  ldr      x8, [x29]
L0106  mov      x24, x0
L0107  ldr      x8, [x8, #0xb8]
L0108  ldr      x9, [x8, #0x48]
L0109  ldur     q0, [x8, #0x38]
L0110  ldr      x8, [x27]
L0111  str      x9, [sp, #0x210]
L0112  str      q0, [sp, #0x200]
L0113  ldr      w9, [x8, #0xe0]
L0114  cbnz     w9, L0118
L0115  mov      x0, x8
L0116  bl       ext_00016
L0117  ldr      x8, [x27]
L0118  ldr      x8, [x8, #0xb8]
L0119  mov      x0, x24
L0120  mov      x2, xzr
L0121  ldr      x1, [x8, #0x68]
L0122  ldr      x23, [x8, #0x30]
L0123  bl       FP::op_LessThanOrEqual
L0124  tbz      w0, #0, L0136
L0125  ldr      x0, [x27]
L0126  ldr      x23, [x20, #0x68]
L0127  ldr      w8, [x0, #0xe0]
L0128  cbnz     w8, L0130
L0129  bl       ext_00016
L0130  mov      x0, x23
L0131  mov      x1, x24
L0132  mov      x2, xzr
L0133  bl       FP::op_Subtraction
L0134  str      x0, [x20, #0x68]
L0135  b        L0311
L0136  ldr      x0, [x27]
L0137  ldr      w8, [x0, #0xe0]
L0138  cbnz     w8, L0140
L0139  bl       ext_00016
L0140  mov      x0, x22
L0141  mov      x1, x24
L0142  mov      x2, xzr
L0143  bl       FP::op_GreaterThanOrEqual
L0144  tbz      w0, #0, L0161
L0145  ldr      x0, [x27]
L0146  ldr      x23, [x20, #0x68]
L0147  ldr      w8, [x0, #0xe0]
L0148  cbnz     w8, L0150
L0149  bl       ext_00016
L0150  mov      x0, x23
L0151  mov      x1, x24
L0152  mov      x2, xzr
L0153  bl       FP::op_Subtraction
L0154  str      x0, [x20, #0x68]
L0155  mov      x0, x22
L0156  mov      x1, x24
L0157  mov      x2, xzr
L0158  bl       FP::op_Subtraction
L0159  mov      x22, x0
L0160  b        L0311
L0161  ldr      q0, [sp, #0x220]
L0162  ldr      x8, [sp, #0x230]
L0163  ldr      x0, [x29]
L0164  str      q0, [sp, #0x1c0]
L0165  str      x8, [sp, #0x1d0]
L0166  ldr      w8, [x0, #0xe0]
L0167  cbnz     w8, L0169
L0168  bl       ext_00016
L0169  ldr      x8, [sp, #0x1d0]
L0170  ldr      q0, [sp, #0x1c0]
L0171  add      x0, sp, #0x130
L0172  mov      x1, x24
L0173  str      x8, [sp, #0x140]
L0174  add      x8, sp, #0x1a0
L0175  mov      x2, xzr
L0176  str      q0, [sp, #0x130]
L0177  bl       TSVector::op_Division
L0178  ldr      q0, [sp, #0x1a0]
L0179  ldr      x8, [sp, #0x1b0]
L0180  ldr      x0, [x27]
L0181  str      q0, [sp, #0x1e0]
L0182  str      x8, [sp, #0x1f0]
L0183  ldr      w8, [x0, #0xe0]
L0184  cbnz     w8, L0187
L0185  bl       ext_00016
L0186  ldr      x0, [x27]
L0187  ldr      x8, [x0, #0xb8]
L0188  mov      x0, x22
L0189  mov      x2, xzr
L0190  ldr      x1, [x8, #0x30]
L0191  bl       FP::op_GreaterThan
L0192  ldr      x24, [x20, #0x10]
L0193  tbz      w0, #0, L0205
L0194  ldr      q0, [sp, #0x1e0]
L0195  ldr      x8, [sp, #0x1f0]
L0196  str      q0, [sp, #0x1c0]
L0197  str      x8, [sp, #0x1d0]
L0198  cbz      x24, L0420
L0199  ldr      q0, [sp, #0x1c0]
L0200  ldr      x8, [sp, #0x1d0]
L0201  add      x1, sp, #0x110
L0202  str      q0, [sp, #0x110]
L0203  str      x8, [sp, #0x120]
L0204  b        L0243
L0205  ldr      x0, [x27]
L0206  ldr      w8, [x0, #0xe0]
L0207  cbnz     w8, L0210
L0208  bl       ext_00016
L0209  ldr      x0, [x27]
L0210  ldr      x8, [x0, #0xb8]
L0211  mov      x1, xzr
L0212  ldr      x0, [x8, #0x18]
L0213  bl       FP::op_UnaryNegation
L0214  ldr      x9, [sp, #0x1f0]
L0215  ldr      q0, [sp, #0x1e0]
L0216  ldr      x8, [x29]
L0217  mov      x25, x0
L0218  str      x9, [sp, #0x1d0]
L0219  str      q0, [sp, #0x1c0]
L0220  ldr      w9, [x8, #0xe0]
L0221  cbnz     w9, L0224
L0222  mov      x0, x8
L0223  bl       ext_00016
L0224  ldr      x8, [sp, #0x1d0]
L0225  ldr      q0, [sp, #0x1c0]
L0226  add      x1, sp, #0xf0
L0227  mov      x0, x25
L0228  str      x8, [sp, #0x100]
L0229  add      x8, sp, #0x188
L0230  mov      x2, xzr
L0231  str      q0, [sp, #0xf0]
L0232  bl       TSVector::op_Multiply
L0233  ldr      q0, [x28]
L0234  ldr      x8, [sp, #0x198]
L0235  str      q0, [sp, #0x1a0]
L0236  str      x8, [sp, #0x1b0]
L0237  cbz      x24, L0420
L0238  ldr      q0, [sp, #0x1a0]
L0239  ldr      x8, [sp, #0x1b0]
L0240  add      x1, sp, #0xd0
L0241  str      q0, [sp, #0xd0]
L0242  str      x8, [sp, #0xe0]
L0243  mov      x0, x24
L0244  mov      x2, xzr
L0245  bl       ActorEntity::set_Forward
L0246  ldr      q0, [sp, #0x1e0]
L0247  ldr      x8, [sp, #0x1f0]
L0248  ldr      x0, [x29]
L0249  str      q0, [sp, #0x1c0]
L0250  str      x8, [sp, #0x1d0]
L0251  ldr      w8, [x0, #0xe0]
L0252  cbnz     w8, L0254
L0253  bl       ext_00016
L0254  ldr      x8, [sp, #0x1d0]
L0255  ldr      q0, [sp, #0x1c0]
L0256  adrp     x25, ext_00001
L0257  ldr      x25, [x25, #0xaa0]
L0258  str      x8, [sp, #0xc0]
L0259  add      x8, sp, #0x1a0
L0260  add      x0, sp, #0xb0
L0261  mov      x1, x22
L0262  mov      x2, xzr
L0263  str      q0, [sp, #0xb0]
L0264  bl       TSVector::op_Multiply
L0265  ldr      q0, [sp, #0x1a0]
L0266  ldr      x8, [sp, #0x1b0]
L0267  add      x0, sp, #0x200
L0268  mov      x1, xzr
L0269  str      q0, [sp, #0x200]
L0270  str      x8, [sp, #0x210]
L0271  bl       TSVector::get_sqrMagnitude
L0272  mov      x24, x0
L0273  add      x0, sp, #0x220
L0274  mov      x1, xzr
L0275  bl       TSVector::get_sqrMagnitude
L0276  ldr      x8, [x27]
L0277  mov      x26, x0
L0278  ldr      w9, [x8, #0xe0]
L0279  cbnz     w9, L0282
L0280  mov      x0, x8
L0281  bl       ext_00016
L0282  mov      x0, x24
L0283  mov      x1, x26
L0284  mov      x2, xzr
L0285  bl       FP::op_GreaterThanOrEqual
L0286  ldr      x8, [x25]
L0287  ldr      x25, [x20, #0x68]
L0288  tst      w0, #1
L0289  mov      w22, w0
L0290  ldr      w9, [x8, #0xe0]
L0291  csel     x24, x26, x24, ne
L0292  cbnz     w9, L0295
L0293  mov      x0, x8
L0294  bl       ext_00016
L0295  mov      x0, x24
L0296  mov      x1, xzr
L0297  bl       TSMath::Sqrt
L0298  ldr      x8, [x27]
L0299  mov      x24, x0
L0300  ldr      w9, [x8, #0xe0]
L0301  cbnz     w9, L0304
L0302  mov      x0, x8
L0303  bl       ext_00016
L0304  mov      x0, x25
L0305  mov      x1, x24
L0306  mov      x2, xzr
L0307  bl       FP::op_Subtraction
L0308  str      x0, [x20, #0x68]
L0309  tbz      w22, #0, L0359
L0310  mov      x22, x23
L0311  ldr      q0, [sp, #0x240]
L0312  ldr      x8, [sp, #0x250]
L0313  str      q0, [sp, #0x260]
L0314  str      x8, [sp, #0x270]
L0315  ldrb     w8, [x20, #0x84]
L0316  cbnz     w8, L0327
L0317  ldr      x0, [x20, #0x10]
L0318  mov      w8, #1
L0319  strb     w8, [x20, #0x84]
L0320  cbz      x0, L0420
L0321  mov      w1, #0x7f
L0322  mov      w3, #1
L0323  mov      x2, xzr
L0324  mov      w4, wzr
L0325  mov      x5, xzr
L0326  bl       Entity::SendVisualEvent
L0327  ldr      x0, [x20, #0x40]
L0328  cbz      x0, L0420
L0329  adrp     x8, ext_00241
L0330  ldr      x8, [x8, #0x820]
L0331  mov      w1, wzr
L0332  ldr      x2, [x8]
L0333  bl       ext_00291
L0334  mov      x23, x22
L0335  tbz      w19, #0, L0389
L0336  ldr      q0, [sp, #0x260]
L0337  ldr      x8, [sp, #0x270]
L0338  str      q0, [sp, #0x1c0]
L0339  str      x8, [sp, #0x1d0]
L0340  ldr      x0, [x20, #0x10]
L0341  cbz      x0, L0420
L0342  add      x8, sp, #0x1a0
L0343  mov      x1, xzr
L0344  bl       ActorEntity::get_Forward
L0345  ldr      q0, [sp, #0x1a0]
L0346  ldr      x8, [sp, #0x1b0]
L0347  ldr      q1, [sp, #0x1c0]
L0348  ldr      x9, [sp, #0x1d0]
L0349  add      x1, sp, #0x30
L0350  add      x2, sp, #0x10
L0351  mov      x0, x21
L0352  mov      x3, xzr
L0353  str      q0, [sp, #0x10]
L0354  str      x8, [sp, #0x20]
L0355  str      q1, [sp, #0x30]
L0356  str      x9, [sp, #0x40]
L0357  bl       EntityTransform::SetInitPos
L0358  b        L0397
L0359  ldr      q0, [sp, #0x260]
L0360  ldr      x8, [sp, #0x270]
L0361  ldr      q1, [sp, #0x200]
L0362  ldr      x9, [sp, #0x210]
L0363  ldr      x0, [x29]
L0364  str      q0, [sp, #0x1c0]
L0365  str      x8, [sp, #0x1d0]
L0366  str      q1, [sp, #0x1a0]
L0367  str      x9, [sp, #0x1b0]
L0368  ldr      w8, [x0, #0xe0]
L0369  cbnz     w8, L0371
L0370  bl       ext_00016
L0371  ldr      x8, [sp, #0x1d0]
L0372  ldr      q0, [sp, #0x1c0]
L0373  ldr      q1, [sp, #0x1a0]
L0374  ldr      x9, [sp, #0x1b0]
L0375  str      x8, [sp, #0xa0]
L0376  add      x8, sp, #0x188
L0377  add      x0, sp, #0x90
L0378  add      x1, sp, #0x70
L0379  mov      x2, xzr
L0380  str      q0, [sp, #0x90]
L0381  str      q1, [sp, #0x70]
L0382  str      x9, [sp, #0x80]
L0383  bl       TSVector::op_Addition
L0384  ldr      q0, [x28]
L0385  ldr      x8, [sp, #0x198]
L0386  str      q0, [sp, #0x260]
L0387  str      x8, [sp, #0x270]
L0388  tbnz     w19, #0, L0336
L0389  ldr      q0, [sp, #0x260]
L0390  ldr      x8, [sp, #0x270]
L0391  add      x1, sp, #0x50
L0392  mov      x0, x21
L0393  mov      x2, xzr
L0394  str      q0, [sp, #0x50]
L0395  str      x8, [sp, #0x60]
L0396  bl       EntityTransform::set_position
L0397  ldr      x0, [x27]
L0398  ldr      w8, [x0, #0xe0]
L0399  cbnz     w8, L0402
L0400  bl       ext_00016
L0401  ldr      x0, [x27]
L0402  ldr      x8, [x0, #0xb8]
L0403  mov      x0, x23
L0404  mov      x2, xzr
L0405  ldr      x1, [x8, #0x68]
L0406  bl       FP::op_GreaterThan
L0407  tbz      w0, #0, L0412
L0408  and      w2, w19, #1
L0409  mov      x0, x20
L0410  mov      x1, x23
L0411  bl       L0000
L0412  add      sp, sp, #0x280
L0413  ldp      x29, x30, [sp, #0x50]
L0414  ldp      x20, x19, [sp, #0x40]
L0415  ldp      x22, x21, [sp, #0x30]
L0416  ldp      x24, x23, [sp, #0x20]
L0417  ldp      x26, x25, [sp, #0x10]
L0418  ldp      x28, x27, [sp], #0x60
L0419  ret
L0420  bl       ext_00011

; 99487  ActorMoveCmpt::SetEndTargetPos(EndPos)
L0000  sub      sp, sp, #0x40
L0001  stp      x21, x20, [sp, #0x20]
L0002  stp      x19, x30, [sp, #0x30]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xead]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xead]
L0013  mov      w8, #1
L0014  mov      x0, x19
L0015  mov      x1, xzr
L0016  strb     w8, [x19, #0x38]
L0017  bl       ActorEntityCmpt::get_Context
L0018  cbz      x0, L0058
L0019  ldrb     w8, [x0, #0x50]
L0020  cbz      w8, L0050
L0021  ldr      x8, [x19, #0x10]
L0022  cbz      x8, L0058
L0023  ldr      x8, [x8, #0x30]
L0024  cbz      x8, L0058
L0025  adrp     x9, ext_00001
L0026  ldr      x9, [x9, #0x698]
L0027  ldr      x20, [x8, #0x38]
L0028  ldr      x0, [x9]
L0029  ldr      w9, [x0, #0xe0]
L0030  cbnz     w9, L0032
L0031  bl       ext_00016
L0032  mov      w0, wzr
L0033  mov      x1, xzr
L0034  bl       FP::op_Implicit
L0035  mov      x21, x0
L0036  mov      w0, #-6
L0037  mov      x1, xzr
L0038  bl       FP::op_Implicit
L0039  mov      x3, x0
L0040  add      x0, sp, #8
L0041  mov      x1, x20
L0042  mov      x2, x21
L0043  mov      x4, xzr
L0044  stp      xzr, xzr, [sp, #0x10]
L0045  str      xzr, [sp, #8]
L0046  bl       TSVector::.ctor
L0047  ldr      x8, [sp, #0x18]
L0048  ldur     q0, [sp, #8]
L0049  b        L0052
L0050  ldr      x8, [x20, #0x10]
L0051  ldr      q0, [x20]
L0052  str      x8, [x19, #0x30]
L0053  str      q0, [x19, #0x20]
L0054  ldp      x19, x30, [sp, #0x30]
L0055  ldp      x21, x20, [sp, #0x20]
L0056  add      sp, sp, #0x40
L0057  ret
L0058  bl       ext_00011

; 99488  ActorMoveCmpt::MoveToGround()
L0000  sub      sp, sp, #0x60
L0001  str      x22, [sp, #0x30]
L0002  stp      x21, x20, [sp, #0x40]
L0003  stp      x19, x30, [sp, #0x50]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xeae]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #0x828]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xeae]
L0013  ldr      x0, [x19, #0x10]
L0014  cbz      x0, L0041
L0015  adrp     x20, ext_00241
L0016  ldr      x20, [x20, #0x828]
L0017  add      x8, sp, #0x18
L0018  mov      x1, xzr
L0019  bl       ActorEntity::get_Position
L0020  ldr      x0, [x20]
L0021  ldr      x21, [sp, #0x28]
L0022  ldr      x22, [sp, #0x18]
L0023  ldr      w8, [x0, #0xe0]
L0024  cbnz     w8, L0026
L0025  bl       ext_00016
L0026  ldr      x0, [x19, #0x10]
L0027  cbz      x0, L0041
L0028  ldr      x8, [x20]
L0029  mov      x1, sp
L0030  mov      x2, xzr
L0031  ldr      x8, [x8, #0xb8]
L0032  ldr      x8, [x8]
L0033  str      x21, [sp, #0x10]
L0034  stp      x22, x8, [sp]
L0035  bl       ActorEntity::set_Position
L0036  ldp      x19, x30, [sp, #0x50]
L0037  ldp      x21, x20, [sp, #0x40]
L0038  ldr      x22, [sp, #0x30]
L0039  add      sp, sp, #0x60
L0040  ret
L0041  bl       ext_00011

; 99489  ActorMoveCmpt::StartTranslateDir(dir, dist)
L0000  sub      sp, sp, #0x100
L0001  str      x24, [sp, #0xc0]
L0002  stp      x23, x22, [sp, #0xd0]
L0003  stp      x21, x20, [sp, #0xe0]
L0004  stp      x19, x30, [sp, #0xf0]
L0005  adrp     x22, ext_00000
L0006  ldrb     w8, [x22, #0xeaf]
L0007  mov      x20, x2
L0008  mov      x21, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x828]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x688]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x22, #0xeaf]
L0019  stp      xzr, xzr, [sp, #0xa8]
L0020  str      xzr, [sp, #0xa0]
L0021  ldr      x8, [x19, #0x10]
L0022  cbz      x8, L0085
L0023  ldr      x8, [x8, #0x30]
L0024  cbz      x8, L0085
L0025  adrp     x9, ext_00001
L0026  ldr      x9, [x9, #0x688]
L0027  ldr      x10, [x21, #0x10]
L0028  ldr      q0, [x21]
L0029  ldp      x23, x22, [x8, #0x38]
L0030  ldr      x0, [x9]
L0031  ldr      x24, [x8, #0x48]
L0032  str      x10, [sp, #0x90]
L0033  str      q0, [sp, #0x80]
L0034  adrp     x21, ext_00241
L0035  ldr      w8, [x0, #0xe0]
L0036  ldr      x21, [x21, #0x828]
L0037  cbnz     w8, L0039
L0038  bl       ext_00016
L0039  ldr      x8, [sp, #0x90]
L0040  ldr      q0, [sp, #0x80]
L0041  add      x0, sp, #0x50
L0042  mov      x1, x20
L0043  str      x8, [sp, #0x60]
L0044  add      x8, sp, #0x68
L0045  mov      x2, xzr
L0046  str      q0, [sp, #0x50]
L0047  bl       TSVector::op_Multiply
L0048  ldr      x8, [sp, #0x78]
L0049  ldur     q0, [sp, #0x68]
L0050  add      x0, sp, #0x38
L0051  add      x1, sp, #0x20
L0052  stp      x8, x23, [sp, #0x30]
L0053  str      x8, [sp, #0xb0]
L0054  add      x8, sp, #0x68
L0055  mov      x2, xzr
L0056  str      q0, [sp, #0xa0]
L0057  str      q0, [sp, #0x20]
L0058  stp      x22, x24, [sp, #0x40]
L0059  bl       TSVector::op_Addition
L0060  ldr      x0, [x21]
L0061  ldr      x20, [sp, #0x78]
L0062  ldr      x22, [sp, #0x68]
L0063  ldr      w8, [x0, #0xe0]
L0064  cbnz     w8, L0067
L0065  bl       ext_00016
L0066  ldr      x0, [x21]
L0067  ldr      x8, [x19, #0x10]
L0068  cbz      x8, L0085
L0069  ldr      x8, [x8, #0x30]
L0070  cbz      x8, L0085
L0071  ldr      x9, [x0, #0xb8]
L0072  add      x1, sp, #8
L0073  mov      x0, x8
L0074  mov      x2, xzr
L0075  ldr      x9, [x9]
L0076  str      x20, [sp, #0x18]
L0077  stp      x22, x9, [sp, #8]
L0078  bl       EntityTransform::set_position
L0079  ldp      x19, x30, [sp, #0xf0]
L0080  ldp      x21, x20, [sp, #0xe0]
L0081  ldp      x23, x22, [sp, #0xd0]
L0082  ldr      x24, [sp, #0xc0]
L0083  add      sp, sp, #0x100
L0084  ret
L0085  bl       ext_00011

; 99490  ActorMoveCmpt::RebuildMovePath(pathPoslist)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xeb0]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00241
L0008  ldr      x0, [x0, #0x818]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0xb18]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0xeb0]
L0015  ldr      x0, [x20, #0x40]
L0016  cbz      x0, L0027
L0017  ldr      w8, [x0, #0x1c]
L0018  adrp     x9, ext_00241
L0019  ldr      x9, [x9, #0x818]
L0020  mov      x1, x19
L0021  add      w8, w8, #1
L0022  stp      wzr, w8, [x0, #0x18]
L0023  ldr      x2, [x9]
L0024  ldp      x19, x30, [sp, #0x10]
L0025  ldp      x21, x20, [sp], #0x20
L0026  b        ext_00292
L0027  bl       ext_00011

; 99491  ActorMoveCmpt::IsMoveFinished()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xeb1]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00202
L0007  ldr      x0, [x0, #0xb20]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xeb1]
L0011  ldr      x8, [x19, #0x40]
L0012  cbz      x8, L0019
L0013  ldr      w8, [x8, #0x18]
L0014  ldp      x19, x30, [sp, #0x10]
L0015  cmp      w8, #1
L0016  cset     w0, lt
L0017  ldr      x20, [sp], #0x20
L0018  ret
L0019  bl       ext_00011

; 99492  ActorMoveCmpt::ReBuildMoveBezie(MoveParm)
L0000  strb     wzr, [x0, #0x38]
L0001  b        ActorMoveCmpt::CreatThreeBezierCurve

; 99493  ActorMoveCmpt::ResetMove()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xeb2]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00202
L0007  ldr      x0, [x0, #0xb18]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xeb2]
L0011  ldr      x8, [x19, #0x40]
L0012  str      xzr, [x19, #0x50]
L0013  strb     wzr, [x19, #0x38]
L0014  strb     wzr, [x19, #0x48]
L0015  cbz      x8, L0022
L0016  ldr      w9, [x8, #0x1c]
L0017  add      w9, w9, #1
L0018  stp      wzr, w9, [x8, #0x18]
L0019  ldp      x19, x30, [sp, #0x10]
L0020  ldr      x20, [sp], #0x20
L0021  ret
L0022  bl       ext_00011

; 99494  ActorMoveCmpt::.ctor()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x22, ext_00202
L0005  adrp     x21, ext_00202
L0006  adrp     x23, ext_00001
L0007  ldrb     w8, [x20, #0xeb3]
L0008  ldr      x22, [x22, #0xb08]
L0009  ldr      x21, [x21, #0xb10]
L0010  ldr      x23, [x23, #0x698]
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0024
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0xb10]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00202
L0020  ldr      x0, [x0, #0xb08]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x20, #0xeb3]
L0024  ldr      x0, [x22]
L0025  bl       ext_00004
L0026  ldr      x1, [x21]
L0027  mov      x20, x0
L0028  bl       ext_00293
L0029  str      x20, [x19, #0x40]
L0030  ldr      x0, [x23]
L0031  ldr      w8, [x0, #0xe0]
L0032  cbnz     w8, L0035
L0033  bl       ext_00016
L0034  ldr      x0, [x23]
L0035  ldr      x8, [x0, #0xb8]
L0036  mov      x1, xzr
L0037  ldr      x8, [x8, #0x30]
L0038  str      x8, [x19, #0x58]
L0039  ldr      x8, [x0, #0xb8]
L0040  mov      w0, #5
L0041  ldr      x20, [x8, #0x50]
L0042  bl       FP::op_Implicit
L0043  mov      x1, x0
L0044  mov      x0, x20
L0045  mov      x2, xzr
L0046  bl       FP::op_Multiply
L0047  str      x0, [x19, #0x60]
L0048  ldr      x0, [x22]
L0049  bl       ext_00004
L0050  ldr      x1, [x21]
L0051  mov      x20, x0
L0052  bl       ext_00293
L0053  str      x20, [x19, #0x70]
L0054  mov      x0, x19
L0055  ldp      x19, x30, [sp, #0x20]
L0056  ldp      x21, x20, [sp, #0x10]
L0057  mov      x1, xzr
L0058  ldp      x23, x22, [sp], #0x30
L0059  b        ActorEntityCmpt::.ctor

; 99495  ActorMoveCmpt::.cctor()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x19, ext_00001
L0004  ldrb     w8, [x20, #0xeb4]
L0005  ldr      x19, [x19, #0x698]
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00241
L0008  ldr      x0, [x0, #0x830]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0xeb4]
L0015  ldr      x0, [x19]
L0016  adrp     x20, ext_00241
L0017  ldr      w8, [x0, #0xe0]
L0018  ldr      x20, [x20, #0x830]
L0019  cbnz     w8, L0022
L0020  bl       ext_00016
L0021  ldr      x0, [x19]
L0022  ldr      x8, [x0, #0xb8]
L0023  ldr      x9, [x20]
L0024  ldr      x8, [x8, #0x48]
L0025  ldr      x9, [x9, #0xb8]
L0026  str      x8, [x9]
L0027  ldp      x19, x30, [sp, #0x10]
L0028  ldr      x20, [sp], #0x20
L0029  ret
