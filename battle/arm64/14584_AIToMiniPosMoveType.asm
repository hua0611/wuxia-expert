; 98383  AIToMiniPosMoveType::OnInit()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x7b4]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0020
L0006  adrp     x0, ext_00137
L0007  ldr      x0, [x0, #0x440]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00023
L0010  ldr      x0, [x0, #0xb28]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x688]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x20, #0x7b4]
L0020  ldr      x0, [x19, #0x40]
L0021  cbz      x0, L0069
L0022  adrp     x21, ext_00001
L0023  adrp     x20, ext_00001
L0024  ldr      x21, [x21, #0x698]
L0025  ldr      x20, [x20, #0x688]
L0026  mov      x1, xzr
L0027  bl       MoveCmptParam::ResetParam
L0028  ldr      x0, [x21]
L0029  ldr      w8, [x0, #0xe0]
L0030  cbnz     w8, L0032
L0031  bl       ext_00016
L0032  mov      w0, #-1
L0033  mov      x1, xzr
L0034  bl       FP::op_Implicit
L0035  stp      xzr, x0, [x19, #0x48]
L0036  ldr      x0, [x20]
L0037  ldr      w8, [x0, #0xe0]
L0038  cbnz     w8, L0041
L0039  bl       ext_00016
L0040  ldr      x0, [x20]
L0041  ldr      x9, [x0, #0xb8]
L0042  ldr      x8, [x19, #0x20]
L0043  ldr      x10, [x9, #0x48]
L0044  ldur     q0, [x9, #0x38]
L0045  str      x10, [x19, #0x68]
L0046  stur     q0, [x19, #0x58]
L0047  cbz      x8, L0069
L0048  adrp     x9, ext_00023
L0049  ldr      x9, [x9, #0xb28]
L0050  adrp     x21, ext_00137
L0051  ldr      x20, [x8, #0x200]
L0052  ldr      x0, [x9]
L0053  ldr      x21, [x21, #0x440]
L0054  bl       ext_00004
L0055  ldr      x2, [x21]
L0056  mov      x1, x19
L0057  mov      x3, xzr
L0058  mov      x21, x0
L0059  bl       ext_00024
L0060  cbz      x20, L0069
L0061  ldr      x3, [x19, #0x20]
L0062  ldp      x19, x30, [sp, #0x10]
L0063  mov      w1, #0x27
L0064  mov      x0, x20
L0065  mov      x2, x21
L0066  mov      x4, xzr
L0067  ldp      x21, x20, [sp], #0x20
L0068  b        ActorEntityEventDispatcher::AddEventListener
L0069  bl       ext_00011

; 98384  AIToMiniPosMoveType::OnHeroRelive()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0x7b5]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x688]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x7b5]
L0016  ldr      x0, [x20]
L0017  adrp     x20, ext_00001
L0018  ldr      w8, [x0, #0xe0]
L0019  ldr      x20, [x20, #0x688]
L0020  cbnz     w8, L0022
L0021  bl       ext_00016
L0022  mov      w0, #-1
L0023  mov      x1, xzr
L0024  bl       FP::op_Implicit
L0025  stp      xzr, x0, [x19, #0x48]
L0026  ldr      x0, [x20]
L0027  ldr      w8, [x0, #0xe0]
L0028  cbnz     w8, L0031
L0029  bl       ext_00016
L0030  ldr      x0, [x20]
L0031  ldr      x8, [x0, #0xb8]
L0032  mov      x0, x19
L0033  ldr      x9, [x8, #0x48]
L0034  ldur     q0, [x8, #0x38]
L0035  ldr      x8, [x19]
L0036  str      wzr, [x19, #0x3c]
L0037  str      x9, [x19, #0x68]
L0038  stur     q0, [x19, #0x58]
L0039  ldp      x9, x1, [x8, #0x1d8]
L0040  blr      x9
L0041  ldr      x0, [x19, #0x20]
L0042  ldp      x19, x30, [sp, #0x10]
L0043  mov      x1, xzr
L0044  ldp      x21, x20, [sp], #0x20
L0045  b        ActorEntityEventHelper::SendActorAITaskExit

; 98385  AIToMiniPosMoveType::OnEnter()
L0000  str      x28, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  sub      sp, sp, #0x200
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0x7b6]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_00018
L0010  ldr      x0, [x0, #0xd90]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x688]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x20, #0x7b6]
L0020  stp      xzr, xzr, [sp, #0x1e8]
L0021  str      xzr, [sp, #0x1e0]
L0022  stp      xzr, xzr, [sp, #0x1c8]
L0023  str      xzr, [sp, #0x1c0]
L0024  ldr      x0, [x19, #0x48]
L0025  adrp     x22, ext_00001
L0026  ldr      x22, [x22, #0x688]
L0027  mov      x1, xzr
L0028  mov      x2, xzr
L0029  bl       ActorEntity::op_Inequality
L0030  tbz      w0, #0, L0036
L0031  ldr      x0, [x19, #0x48]
L0032  cbz      x0, L0345
L0033  mov      x1, xzr
L0034  bl       ActorEntity::get_IsDied
L0035  tbnz     w0, #0, L0041
L0036  ldr      x0, [x19, #0x48]
L0037  mov      x1, xzr
L0038  mov      x2, xzr
L0039  bl       ActorEntity::op_Equality
L0040  tbz      w0, #0, L0052
L0041  ldr      x0, [x22]
L0042  ldr      w8, [x0, #0xe0]
L0043  cbnz     w8, L0046
L0044  bl       ext_00016
L0045  ldr      x0, [x22]
L0046  ldr      x8, [x0, #0xb8]
L0047  ldr      x9, [x8, #0x48]
L0048  ldur     q0, [x8, #0x38]
L0049  str      x9, [x19, #0x68]
L0050  stur     q0, [x19, #0x58]
L0051  b        L0053
L0052  ldr      x0, [x22]
L0053  ldr      x8, [x19, #0x68]
L0054  ldur     q0, [x19, #0x58]
L0055  str      x8, [sp, #0x1b0]
L0056  str      q0, [sp, #0x1a0]
L0057  ldr      w8, [x0, #0xe0]
L0058  cbnz     w8, L0061
L0059  bl       ext_00016
L0060  ldr      x0, [x22]
L0061  ldr      x8, [x0, #0xb8]
L0062  ldr      q0, [sp, #0x1a0]
L0063  add      x0, sp, #0x180
L0064  add      x1, sp, #0x160
L0065  ldr      x9, [x8, #0x48]
L0066  ldur     q1, [x8, #0x38]
L0067  ldr      x8, [sp, #0x1b0]
L0068  mov      x2, xzr
L0069  str      q0, [sp, #0x180]
L0070  str      x9, [sp, #0x170]
L0071  str      q1, [sp, #0x160]
L0072  str      x8, [sp, #0x190]
L0073  bl       TSVector::op_Equality
L0074  tbz      w0, #0, L0083
L0075  add      x8, sp, #0x1e0
L0076  mov      x0, x19
L0077  bl       AIToMiniPosMoveType::GetMinPos
L0078  ldr      x0, [x19, #0x48]
L0079  mov      x1, xzr
L0080  mov      x2, xzr
L0081  bl       ActorEntity::op_Equality
L0082  tbz      w0, #0, L0097
L0083  ldr      x8, [x19]
L0084  str      wzr, [x19, #0x3c]
L0085  mov      x0, x19
L0086  ldp      x9, x1, [x8, #0x1d8]
L0087  blr      x9
L0088  ldr      x0, [x19, #0x20]
L0089  mov      x1, xzr
L0090  bl       ActorEntityEventHelper::SendActorAITaskExit
L0091  add      sp, sp, #0x200
L0092  ldp      x19, x30, [sp, #0x30]
L0093  ldp      x21, x20, [sp, #0x20]
L0094  ldp      x23, x22, [sp, #0x10]
L0095  ldr      x28, [sp], #0x40
L0096  ret
L0097  ldr      x0, [x19, #0x40]
L0098  cbz      x0, L0345
L0099  mov      x1, xzr
L0100  bl       MoveCmptParam::ClearPath
L0101  ldr      x8, [sp, #0x1f0]
L0102  ldr      q0, [sp, #0x1e0]
L0103  str      x8, [sp, #0x1b0]
L0104  str      q0, [sp, #0x1a0]
L0105  ldr      x0, [x19, #0x20]
L0106  cbz      x0, L0345
L0107  add      x8, sp, #0x120
L0108  mov      x1, xzr
L0109  bl       ActorEntity::get_Position
L0110  ldr      q0, [sp, #0x120]
L0111  ldr      x8, [sp, #0x130]
L0112  ldr      x0, [x22]
L0113  str      q0, [sp, #0x140]
L0114  str      x8, [sp, #0x150]
L0115  ldr      w8, [x0, #0xe0]
L0116  cbnz     w8, L0118
L0117  bl       ext_00016
L0118  ldr      q0, [sp, #0x1a0]
L0119  ldr      x8, [sp, #0x1b0]
L0120  ldr      q1, [sp, #0x140]
L0121  ldr      x9, [sp, #0x150]
L0122  add      x0, sp, #0x100
L0123  add      x1, sp, #0xe0
L0124  mov      x2, xzr
L0125  str      q0, [sp, #0x100]
L0126  str      x8, [sp, #0x110]
L0127  str      q1, [sp, #0xe0]
L0128  str      x9, [sp, #0xf0]
L0129  bl       TSVector::Distance
L0130  ldr      x8, [x19, #0x18]
L0131  cbz      x8, L0345
L0132  ldr      x8, [x8, #0x20]
L0133  cbz      x8, L0345
L0134  ldr      w9, [x8, #0x18]
L0135  cbz      w9, L0346
L0136  adrp     x23, ext_00001
L0137  ldr      x23, [x23, #0x698]
L0138  mov      x20, x0
L0139  ldr      x21, [x8, #0x20]
L0140  ldr      x0, [x23]
L0141  ldr      w9, [x0, #0xe0]
L0142  cbnz     w9, L0144
L0143  bl       ext_00016
L0144  mov      x0, x20
L0145  mov      x1, x21
L0146  mov      x2, xzr
L0147  bl       FP::op_GreaterThan
L0148  tbz      w0, #0, L0215
L0149  ldr      x8, [x19, #0x18]
L0150  cbz      x8, L0345
L0151  ldr      x8, [x8, #0x20]
L0152  cbz      x8, L0345
L0153  ldr      w9, [x8, #0x18]
L0154  cmp      w9, #1
L0155  b.ls     L0346
L0156  ldr      x0, [x23]
L0157  ldr      x21, [x8, #0x28]
L0158  ldr      w9, [x0, #0xe0]
L0159  cbnz     w9, L0161
L0160  bl       ext_00016
L0161  mov      x0, x20
L0162  mov      x1, x21
L0163  mov      x2, xzr
L0164  bl       FP::op_GreaterThan
L0165  ldr      x8, [x19, #0x18]
L0166  tbz      w0, #0, L0175
L0167  cbz      x8, L0345
L0168  ldr      x9, [x8, #0x20]
L0169  cbz      x9, L0345
L0170  ldr      w10, [x9, #0x18]
L0171  cmp      w10, #1
L0172  b.ls     L0346
L0173  ldr      x20, [x9, #0x28]
L0174  b        L0176
L0175  cbz      x8, L0345
L0176  ldr      x8, [x8, #0x20]
L0177  cbz      x8, L0345
L0178  ldr      w9, [x8, #0x18]
L0179  cbz      w9, L0346
L0180  ldr      x0, [x23]
L0181  ldr      x21, [x8, #0x20]
L0182  ldr      w9, [x0, #0xe0]
L0183  cbnz     w9, L0185
L0184  bl       ext_00016
L0185  mov      x0, x21
L0186  mov      x1, x20
L0187  mov      x2, xzr
L0188  bl       FP::op_Equality
L0189  tbz      w0, #0, L0198
L0190  ldr      x8, [x19, #0x18]
L0191  cbz      x8, L0345
L0192  ldr      x8, [x8, #0x20]
L0193  cbz      x8, L0345
L0194  ldr      w9, [x8, #0x18]
L0195  cbz      w9, L0346
L0196  ldr      x20, [x8, #0x20]
L0197  b        L0215
L0198  ldr      x8, [x19, #0x20]
L0199  cbz      x8, L0345
L0200  ldr      x8, [x8, #0x10]
L0201  cbz      x8, L0345
L0202  ldr      x9, [x19, #0x18]
L0203  cbz      x9, L0345
L0204  ldr      x9, [x9, #0x20]
L0205  cbz      x9, L0345
L0206  ldr      w10, [x9, #0x18]
L0207  cbz      w10, L0346
L0208  ldr      x0, [x8, #0x30]
L0209  cbz      x0, L0345
L0210  ldr      x1, [x9, #0x20]
L0211  mov      x2, x20
L0212  mov      x3, xzr
L0213  bl       TSRandom::Next
L0214  mov      x20, x0
L0215  ldr      x8, [x19, #0x40]
L0216  str      x20, [x19, #0x50]
L0217  cbz      x8, L0345
L0218  mov      w9, #1
L0219  str      wzr, [x8, #0x18]
L0220  strb     w9, [x8, #0x50]
L0221  ldr      q0, [sp, #0x1e0]
L0222  ldr      x8, [sp, #0x1f0]
L0223  str      q0, [sp, #0x1a0]
L0224  str      x8, [sp, #0x1b0]
L0225  str      q0, [sp, #0x140]
L0226  str      x8, [sp, #0x150]
L0227  ldr      x0, [x19, #0x20]
L0228  cbz      x0, L0345
L0229  add      x8, sp, #0xc0
L0230  mov      x1, xzr
L0231  add      x20, x19, #0x58
L0232  bl       ActorEntity::get_Position
L0233  ldr      q0, [sp, #0xc0]
L0234  ldr      x8, [sp, #0xd0]
L0235  ldr      x0, [x22]
L0236  str      q0, [sp, #0x120]
L0237  str      x8, [sp, #0x130]
L0238  ldr      w8, [x0, #0xe0]
L0239  cbnz     w8, L0241
L0240  bl       ext_00016
L0241  ldr      x8, [sp, #0x150]
L0242  ldr      q0, [sp, #0x140]
L0243  ldr      q1, [sp, #0x120]
L0244  ldr      x9, [sp, #0x130]
L0245  str      x8, [sp, #0xb0]
L0246  add      x8, sp, #0xc0
L0247  add      x0, sp, #0xa0
L0248  add      x1, sp, #0x80
L0249  mov      x2, xzr
L0250  str      q0, [sp, #0xa0]
L0251  str      q1, [sp, #0x80]
L0252  str      x9, [sp, #0x90]
L0253  bl       TSVector::op_Subtraction
L0254  ldr      x8, [sp, #0xd0]
L0255  ldr      q0, [sp, #0xc0]
L0256  add      x0, sp, #0x1c0
L0257  mov      x1, xzr
L0258  str      x8, [sp, #0x1d0]
L0259  add      x8, sp, #0xc0
L0260  str      q0, [sp, #0x1c0]
L0261  bl       TSVector::get_normalized
L0262  ldr      q0, [sp, #0xc0]
L0263  ldr      x8, [sp, #0xd0]
L0264  add      x0, sp, #0x60
L0265  mov      x2, xzr
L0266  str      q0, [sp, #0x60]
L0267  str      x8, [sp, #0x70]
L0268  ldr      x1, [x19, #0x50]
L0269  add      x8, sp, #0xc0
L0270  bl       TSVector::op_Multiply
L0271  ldr      x8, [sp, #0xd0]
L0272  ldr      q0, [sp, #0xc0]
L0273  ldr      q1, [sp, #0x1a0]
L0274  ldr      x9, [sp, #0x1b0]
L0275  str      x8, [sp, #0x30]
L0276  add      x8, sp, #0xc0
L0277  add      x0, sp, #0x40
L0278  add      x1, sp, #0x20
L0279  mov      x2, xzr
L0280  str      q0, [sp, #0x20]
L0281  str      q1, [sp, #0x40]
L0282  str      x9, [sp, #0x50]
L0283  bl       TSVector::op_Subtraction
L0284  ldr      x8, [sp, #0xd0]
L0285  ldr      q0, [sp, #0xc0]
L0286  str      x8, [sp, #0x1f0]
L0287  str      q0, [sp, #0x1e0]
L0288  str      x8, [x20, #0x10]
L0289  str      q0, [x20]
L0290  ldr      x0, [x19, #0x40]
L0291  ldr      q0, [sp, #0x1e0]
L0292  str      x8, [sp, #0xd0]
L0293  str      q0, [sp, #0xc0]
L0294  cbz      x0, L0345
L0295  ldr      q0, [sp, #0xc0]
L0296  ldr      x8, [sp, #0xd0]
L0297  mov      x1, sp
L0298  mov      x2, xzr
L0299  str      q0, [sp]
L0300  str      x8, [sp, #0x10]
L0301  bl       MoveCmptParam::AddPath
L0302  ldr      x0, [x19, #0x20]
L0303  ldr      x1, [x19, #0x40]
L0304  mov      x2, xzr
L0305  bl       ActorEntityEventHelper::SendCtrlMoveToPos
L0306  ldr      x8, [x19, #0x20]
L0307  cbz      x8, L0345
L0308  strb     wzr, [x8, #0x48]
L0309  ldr      x8, [x19, #0x18]
L0310  cbz      x8, L0345
L0311  ldr      x8, [x8, #0x20]
L0312  cbz      x8, L0345
L0313  ldr      w9, [x8, #0x18]
L0314  cmp      w9, #2
L0315  b.ls     L0346
L0316  ldr      x0, [x23]
L0317  ldr      x20, [x8, #0x30]
L0318  ldr      w9, [x0, #0xe0]
L0319  cbnz     w9, L0322
L0320  bl       ext_00016
L0321  ldr      x0, [x23]
L0322  ldr      x8, [x0, #0xb8]
L0323  mov      x0, x20
L0324  mov      x2, xzr
L0325  ldr      x1, [x8, #0x30]
L0326  bl       FP::op_GreaterThan
L0327  tbz      w0, #0, L0091
L0328  adrp     x8, ext_00018
L0329  ldr      x8, [x8, #0xd90]
L0330  ldr      x19, [x19, #0x20]
L0331  add      x1, sp, #0x1a0
L0332  ldr      x0, [x8]
L0333  mov      w8, #1
L0334  strb     w8, [sp, #0x1a0]
L0335  bl       ext_00040
L0336  cbz      x19, L0345
L0337  mov      x2, x0
L0338  mov      w1, #0x41a
L0339  mov      w3, #1
L0340  mov      x0, x19
L0341  mov      w4, wzr
L0342  mov      x5, xzr
L0343  bl       Entity::SendVisualEvent
L0344  b        L0091
L0345  bl       ext_00011
L0346  bl       ext_00012

; 98386  AIToMiniPosMoveType::OnUpdate()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x7b7]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00137
L0007  ldr      x0, [x0, #0x300]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x7b7]
L0011  ldr      x0, [x19, #0x20]
L0012  cbz      x0, L0048
L0013  ldr      w8, [x0, #0x84]
L0014  cmp      w8, #1
L0015  b.eq     L0018
L0016  cmp      w8, #4
L0017  b.ne     L0036
L0018  adrp     x8, ext_00137
L0019  ldr      x8, [x8, #0x300]
L0020  ldr      x1, [x8]
L0021  bl       ext_00051
L0022  cbz      x0, L0048
L0023  mov      x1, xzr
L0024  bl       ActorMoveCmpt::IsMoveFinished
L0025  tbz      w0, #0, L0049
L0026  ldr      x8, [x19]
L0027  str      wzr, [x19, #0x3c]
L0028  mov      x0, x19
L0029  ldp      x9, x1, [x8, #0x1d8]
L0030  blr      x9
L0031  ldr      x0, [x19, #0x20]
L0032  ldp      x19, x30, [sp, #0x10]
L0033  mov      x1, xzr
L0034  ldr      x20, [sp], #0x20
L0035  b        ActorEntityEventHelper::SendActorAITaskExit
L0036  ldr      x0, [x19, #0x48]
L0037  mov      x1, xzr
L0038  mov      x2, xzr
L0039  bl       ActorEntity::op_Inequality
L0040  tbz      w0, #0, L0049
L0041  ldr      x0, [x19, #0x48]
L0042  cbz      x0, L0048
L0043  mov      x1, xzr
L0044  bl       ActorEntity::get_IsDied
L0045  tbz      w0, #0, L0049
L0046  ldr      x0, [x19, #0x20]
L0047  cbnz     x0, L0018
L0048  bl       ext_00011
L0049  ldp      x19, x30, [sp, #0x10]
L0050  ldr      x20, [sp], #0x20
L0051  ret

; 98387  AIToMiniPosMoveType::OnExit()
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x20, ext_00001
L0005  ldrb     w8, [x21, #0x7b8]
L0006  ldr      x20, [x20, #0x688]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_00018
L0010  ldr      x0, [x0, #0xd90]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x688]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x21, #0x7b8]
L0020  str      xzr, [x19, #0x48]
L0021  ldr      x0, [x20]
L0022  ldr      w8, [x0, #0xe0]
L0023  cbnz     w8, L0026
L0024  bl       ext_00016
L0025  ldr      x0, [x20]
L0026  ldr      x9, [x0, #0xb8]
L0027  ldr      x8, [x19, #0x18]
L0028  ldr      x10, [x9, #0x48]
L0029  ldur     q0, [x9, #0x38]
L0030  str      x10, [x19, #0x68]
L0031  stur     q0, [x19, #0x58]
L0032  cbz      x8, L0071
L0033  ldr      x8, [x8, #0x20]
L0034  cbz      x8, L0071
L0035  ldr      w9, [x8, #0x18]
L0036  cmp      w9, #2
L0037  b.ls     L0072
L0038  adrp     x21, ext_00001
L0039  ldr      x21, [x21, #0x698]
L0040  ldr      x20, [x8, #0x30]
L0041  ldr      x0, [x21]
L0042  ldr      w9, [x0, #0xe0]
L0043  cbnz     w9, L0046
L0044  bl       ext_00016
L0045  ldr      x0, [x21]
L0046  ldr      x8, [x0, #0xb8]
L0047  mov      x0, x20
L0048  mov      x2, xzr
L0049  ldr      x1, [x8, #0x30]
L0050  bl       FP::op_GreaterThan
L0051  tbz      w0, #0, L0067
L0052  adrp     x8, ext_00018
L0053  ldr      x8, [x8, #0xd90]
L0054  ldr      x19, [x19, #0x20]
L0055  add      x1, sp, #0xc
L0056  strb     wzr, [sp, #0xc]
L0057  ldr      x0, [x8]
L0058  bl       ext_00040
L0059  cbz      x19, L0071
L0060  mov      x2, x0
L0061  mov      w1, #0x41a
L0062  mov      w3, #1
L0063  mov      x0, x19
L0064  mov      w4, wzr
L0065  mov      x5, xzr
L0066  bl       Entity::SendVisualEvent
L0067  ldp      x19, x30, [sp, #0x20]
L0068  ldp      x21, x20, [sp, #0x10]
L0069  add      sp, sp, #0x30
L0070  ret
L0071  bl       ext_00011
L0072  bl       ext_00012

; 98388  AIToMiniPosMoveType::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x7b9]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00137
L0007  ldr      x0, [x0, #0x440]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00023
L0010  ldr      x0, [x0, #0xb28]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0x7b9]
L0014  ldr      x8, [x19, #0x20]
L0015  cbz      x8, L0036
L0016  adrp     x9, ext_00023
L0017  ldr      x9, [x9, #0xb28]
L0018  adrp     x21, ext_00137
L0019  ldr      x20, [x8, #0x200]
L0020  ldr      x0, [x9]
L0021  ldr      x21, [x21, #0x440]
L0022  bl       ext_00004
L0023  ldr      x2, [x21]
L0024  mov      x1, x19
L0025  mov      x3, xzr
L0026  mov      x21, x0
L0027  bl       ext_00024
L0028  cbz      x20, L0036
L0029  ldp      x19, x30, [sp, #0x10]
L0030  mov      w1, #0x27
L0031  mov      x0, x20
L0032  mov      x2, x21
L0033  mov      x3, xzr
L0034  ldp      x21, x20, [sp], #0x20
L0035  b        ActorEntityEventDispatcher::RemoveEventListener
L0036  bl       ext_00011

; 98389  AIToMiniPosMoveType::GetMinPos()
L0000  sub      sp, sp, #0x1d0
L0001  stp      x28, x27, [sp, #0x170]
L0002  stp      x26, x25, [sp, #0x180]
L0003  stp      x24, x23, [sp, #0x190]
L0004  stp      x22, x21, [sp, #0x1a0]
L0005  stp      x20, x19, [sp, #0x1b0]
L0006  stp      x29, x30, [sp, #0x1c0]
L0007  adrp     x19, ext_00000
L0008  ldrb     w9, [x19, #0x7ba]
L0009  mov      x20, x0
L0010  mov      x21, x8
L0011  tbnz     w9, #0, L0038
L0012  adrp     x0, ext_00137
L0013  ldr      x0, [x0, #0x420]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00137
L0016  ldr      x0, [x0, #0x428]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00137
L0019  ldr      x0, [x0, #0x430]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0x698]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00137
L0025  ldr      x0, [x0, #0x438]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00001
L0028  ldr      x0, [x0, #0xa08]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00001
L0031  ldr      x0, [x0, #0xa10]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00001
L0034  ldr      x0, [x0, #0x688]
L0035  bl       ext_00002
L0036  mov      w8, #1
L0037  strb     w8, [x19, #0x7ba]
L0038  stp      xzr, xzr, [sp, #0x158]
L0039  str      xzr, [sp, #0x150]
L0040  stp      xzr, xzr, [sp, #0x138]
L0041  str      xzr, [sp, #0x130]
L0042  ldr      x8, [x20, #0x20]
L0043  cbz      x8, L0383
L0044  ldr      x8, [x8, #0x10]
L0045  cbz      x8, L0383
L0046  ldr      x0, [x8, #0x38]
L0047  cbz      x0, L0383
L0048  adrp     x29, ext_00001
L0049  adrp     x19, ext_00001
L0050  ldr      x29, [x29, #0x688]
L0051  ldr      x19, [x19, #0x698]
L0052  mov      x1, xzr
L0053  bl       PlayerManager::GetPlayerCnt
L0054  ldr      x8, [x29]
L0055  str      w0, [sp, #0x18]
L0056  ldr      w9, [x8, #0xe0]
L0057  cbnz     w9, L0061
L0058  mov      x0, x8
L0059  bl       ext_00016
L0060  ldr      x8, [x29]
L0061  ldr      x8, [x8, #0xb8]
L0062  ldr      x0, [x19]
L0063  str      x21, [sp, #0x10]
L0064  ldr      x9, [x8, #0x48]
L0065  ldur     q0, [x8, #0x38]
L0066  str      x9, [sp, #0x160]
L0067  str      q0, [sp, #0x150]
L0068  ldr      w8, [x0, #0xe0]
L0069  cbnz     w8, L0072
L0070  bl       ext_00016
L0071  ldr      x0, [x19]
L0072  ldr      w8, [sp, #0x18]
L0073  cmp      w8, #1
L0074  b.lt     L0370
L0075  ldr      x8, [x0, #0xb8]
L0076  adrp     x22, ext_00137
L0077  mov      w25, wzr
L0078  add      x21, sp, #0xd8
L0079  ldr      x23, [x8, #8]
L0080  ldr      x22, [x22, #0x428]
L0081  ldr      x8, [x20, #0x20]
L0082  cbz      x8, L0383
L0083  ldr      x8, [x8, #0x10]
L0084  cbz      x8, L0383
L0085  ldr      x0, [x8, #0x38]
L0086  cbz      x0, L0383
L0087  mov      w1, w25
L0088  mov      x2, xzr
L0089  bl       PlayerManager::GetPlayerByIdx
L0090  cbz      x0, L0383
L0091  ldr      x8, [x0, #0x28]
L0092  mov      x24, x0
L0093  str      w25, [sp, #0x1c]
L0094  cbz      x8, L0383
L0095  ldr      x0, [x29]
L0096  ldr      x25, [x8, #0x40]
L0097  ldr      w9, [x0, #0xe0]
L0098  cbnz     w9, L0100
L0099  bl       ext_00016
L0100  cbz      x25, L0383
L0101  adrp     x8, ext_00137
L0102  ldr      x8, [x8, #0x438]
L0103  mov      x0, x25
L0104  ldr      x1, [x8]
L0105  add      x8, sp, #0x110
L0106  bl       ext_00126
L0107  ldr      q0, [sp, #0x110]
L0108  ldr      x8, [sp, #0x120]
L0109  str      q0, [sp, #0x130]
L0110  str      x8, [sp, #0x140]
L0111  ldr      x1, [x22]
L0112  add      x0, sp, #0x130
L0113  bl       ext_00127
L0114  tbz      w0, #0, L0176
L0115  ldr      x25, [sp, #0x140]
L0116  cbz      x25, L0332
L0117  mov      x0, x25
L0118  mov      x1, xzr
L0119  bl       ActorEntity::get_IsDied
L0120  tbnz     w0, #0, L0111
L0121  ldr      x8, [x25, #0x30]
L0122  cbz      x8, L0334
L0123  ldr      x9, [x8, #0x48]
L0124  ldur     q0, [x8, #0x38]
L0125  str      x9, [sp, #0x120]
L0126  str      q0, [sp, #0x110]
L0127  ldr      x0, [x20, #0x20]
L0128  cbz      x0, L0336
L0129  add      x8, sp, #0xd8
L0130  mov      x1, xzr
L0131  bl       ActorEntity::get_Position
L0132  ldr      q0, [x21]
L0133  ldr      x8, [sp, #0xe8]
L0134  ldr      x0, [x29]
L0135  str      q0, [sp, #0xf0]
L0136  str      x8, [sp, #0x100]
L0137  ldr      w8, [x0, #0xe0]
L0138  cbnz     w8, L0140
L0139  bl       ext_00016
L0140  ldr      q0, [sp, #0x110]
L0141  ldr      x8, [sp, #0x120]
L0142  ldr      q1, [sp, #0xf0]
L0143  ldr      x9, [sp, #0x100]
L0144  str      q0, [sp, #0xc0]
L0145  str      x8, [sp, #0xd0]
L0146  str      q1, [sp, #0xa0]
L0147  str      x9, [sp, #0xb0]
L0148  add      x0, sp, #0xc0
L0149  add      x1, sp, #0xa0
L0150  mov      x2, xzr
L0151  bl       TSVector::DistanceSquare
L0152  mov      x26, x0
L0153  ldr      x0, [x19]
L0154  ldr      w8, [x0, #0xe0]
L0155  cbnz     w8, L0157
L0156  bl       ext_00016
L0157  mov      x0, x26
L0158  mov      x1, x23
L0159  mov      x2, xzr
L0160  bl       FP::op_LessThan
L0161  tbz      w0, #0, L0111
L0162  ldr      x0, [x20, #0x20]
L0163  str      x25, [x20, #0x48]
L0164  cbz      x0, L0338
L0165  mov      x1, x25
L0166  mov      x2, xzr
L0167  bl       ActorEntity::set_Target
L0168  ldr      x8, [x25, #0x30]
L0169  cbz      x8, L0340
L0170  ldr      x9, [x8, #0x48]
L0171  ldur     q0, [x8, #0x38]
L0172  mov      x23, x26
L0173  str      x9, [sp, #0x160]
L0174  str      q0, [sp, #0x150]
L0175  b        L0111
L0176  adrp     x8, ext_00137
L0177  ldr      x8, [x8, #0x420]
L0178  add      x0, sp, #0x130
L0179  ldr      x1, [x8]
L0180  bl       ext_00128
L0181  ldr      x8, [x24, #0x30]
L0182  cbz      x8, L0383
L0183  ldr      x25, [x8, #0x30]
L0184  cbz      x25, L0383
L0185  ldr      w8, [x25, #0x18]
L0186  cmp      w8, #1
L0187  b.lt     L0259
L0188  mov      w26, wzr
L0189  adrp     x8, ext_00001
L0190  ldr      x8, [x8, #0xa10]
L0191  mov      x0, x25
L0192  mov      w1, w26
L0193  ldr      x2, [x8]
L0194  bl       ext_00039
L0195  cbz      x0, L0383
L0196  mov      x1, xzr
L0197  mov      x27, x0
L0198  bl       ActorEntity::get_IsDied
L0199  tbnz     w0, #0, L0255
L0200  ldr      x8, [x27, #0x30]
L0201  cbz      x8, L0383
L0202  ldr      x9, [x8, #0x48]
L0203  ldur     q0, [x8, #0x38]
L0204  str      x9, [sp, #0x120]
L0205  str      q0, [sp, #0x110]
L0206  ldr      x0, [x20, #0x20]
L0207  cbz      x0, L0383
L0208  add      x8, sp, #0xd8
L0209  mov      x1, xzr
L0210  bl       ActorEntity::get_Position
L0211  ldr      q0, [x21]
L0212  ldr      x8, [sp, #0xe8]
L0213  ldr      x0, [x29]
L0214  str      q0, [sp, #0xf0]
L0215  str      x8, [sp, #0x100]
L0216  ldr      w8, [x0, #0xe0]
L0217  cbnz     w8, L0219
L0218  bl       ext_00016
L0219  ldr      q0, [sp, #0x110]
L0220  ldr      x8, [sp, #0x120]
L0221  ldr      q1, [sp, #0xf0]
L0222  ldr      x9, [sp, #0x100]
L0223  add      x0, sp, #0x80
L0224  add      x1, sp, #0x60
L0225  mov      x2, xzr
L0226  str      q0, [sp, #0x80]
L0227  str      x8, [sp, #0x90]
L0228  str      q1, [sp, #0x60]
L0229  str      x9, [sp, #0x70]
L0230  bl       TSVector::DistanceSquare
L0231  ldr      x8, [x19]
L0232  mov      x28, x0
L0233  ldr      w9, [x8, #0xe0]
L0234  cbnz     w9, L0237
L0235  mov      x0, x8
L0236  bl       ext_00016
L0237  mov      x0, x28
L0238  mov      x1, x23
L0239  mov      x2, xzr
L0240  bl       FP::op_LessThan
L0241  tbz      w0, #0, L0255
L0242  ldr      x0, [x20, #0x20]
L0243  str      x27, [x20, #0x48]
L0244  cbz      x0, L0383
L0245  mov      x1, x27
L0246  mov      x2, xzr
L0247  bl       ActorEntity::set_Target
L0248  ldr      x8, [x27, #0x30]
L0249  cbz      x8, L0383
L0250  ldr      x9, [x8, #0x48]
L0251  ldur     q0, [x8, #0x38]
L0252  mov      x23, x28
L0253  str      x9, [sp, #0x160]
L0254  str      q0, [sp, #0x150]
L0255  ldr      w8, [x25, #0x18]
L0256  add      w26, w26, #1
L0257  cmp      w26, w8
L0258  b.lt     L0189
L0259  ldr      x8, [x24, #0x40]
L0260  cbz      x8, L0383
L0261  ldr      x24, [x8, #0x20]
L0262  mov      x1, xzr
L0263  mov      x2, xzr
L0264  mov      x0, x24
L0265  bl       ActorEntity::op_Inequality
L0266  tbz      w0, #0, L0327
L0267  cbz      x24, L0383
L0268  mov      x0, x24
L0269  mov      x1, xzr
L0270  bl       ActorEntity::get_IsDied
L0271  tbnz     w0, #0, L0327
L0272  ldr      x8, [x24, #0x30]
L0273  cbz      x8, L0383
L0274  ldr      x9, [x8, #0x48]
L0275  ldur     q0, [x8, #0x38]
L0276  str      x9, [sp, #0x120]
L0277  str      q0, [sp, #0x110]
L0278  ldr      x0, [x20, #0x20]
L0279  cbz      x0, L0383
L0280  add      x8, sp, #0xd8
L0281  mov      x1, xzr
L0282  bl       ActorEntity::get_Position
L0283  ldr      q0, [x21]
L0284  ldr      x8, [sp, #0xe8]
L0285  ldr      x0, [x29]
L0286  str      q0, [sp, #0xf0]
L0287  str      x8, [sp, #0x100]
L0288  ldr      w8, [x0, #0xe0]
L0289  cbnz     w8, L0291
L0290  bl       ext_00016
L0291  ldr      q0, [sp, #0x110]
L0292  ldr      x8, [sp, #0x120]
L0293  ldr      q1, [sp, #0xf0]
L0294  ldr      x9, [sp, #0x100]
L0295  add      x0, sp, #0x40
L0296  add      x1, sp, #0x20
L0297  mov      x2, xzr
L0298  str      q0, [sp, #0x40]
L0299  str      x8, [sp, #0x50]
L0300  str      q1, [sp, #0x20]
L0301  str      x9, [sp, #0x30]
L0302  bl       TSVector::DistanceSquare
L0303  ldr      x8, [x19]
L0304  mov      x25, x0
L0305  ldr      w9, [x8, #0xe0]
L0306  cbnz     w9, L0309
L0307  mov      x0, x8
L0308  bl       ext_00016
L0309  mov      x0, x25
L0310  mov      x1, x23
L0311  mov      x2, xzr
L0312  bl       FP::op_LessThan
L0313  tbz      w0, #0, L0327
L0314  ldr      x0, [x20, #0x20]
L0315  str      x24, [x20, #0x48]
L0316  cbz      x0, L0383
L0317  mov      x1, x24
L0318  mov      x2, xzr
L0319  bl       ActorEntity::set_Target
L0320  ldr      x8, [x24, #0x30]
L0321  cbz      x8, L0383
L0322  ldr      x9, [x8, #0x48]
L0323  ldur     q0, [x8, #0x38]
L0324  mov      x23, x25
L0325  str      x9, [sp, #0x160]
L0326  str      q0, [sp, #0x150]
L0327  ldp      w8, w25, [sp, #0x18]
L0328  add      w25, w25, #1
L0329  cmp      w25, w8
L0330  b.ne     L0081
L0331  b        L0370
L0332  bl       ext_00011
L0333  b        L0384
L0334  bl       ext_00011
L0335  b        L0384
L0336  bl       ext_00011
L0337  b        L0384
L0338  bl       ext_00011
L0339  b        L0384
L0340  bl       ext_00011
L0341  b        L0384
L0342  b        L0354
L0343  b        L0354
L0344  b        L0354
L0345  b        L0354
L0346  b        L0354
L0347  b        L0354
L0348  b        L0354
L0349  b        L0354
L0350  b        L0354
L0351  b        L0354
L0352  b        L0354
L0353  b        L0354
L0354  mov      x8, x1
L0355  mov      x25, x0
L0356  cmp      w8, #1
L0357  b.ne     L0384
L0358  mov      x0, x25
L0359  bl       ext_00129
L0360  ldr      x26, [x0]
L0361  bl       ext_00130
L0362  adrp     x8, ext_00137
L0363  ldr      x8, [x8, #0x420]
L0364  add      x0, sp, #0x130
L0365  ldr      x1, [x8]
L0366  bl       ext_00128
L0367  cbz      x26, L0181
L0368  mov      x0, x26
L0369  bl       ext_00131
L0370  ldr      x8, [sp, #0x160]
L0371  ldr      q0, [sp, #0x150]
L0372  ldr      x9, [sp, #0x10]
L0373  ldp      x29, x30, [sp, #0x1c0]
L0374  ldp      x20, x19, [sp, #0x1b0]
L0375  ldp      x22, x21, [sp, #0x1a0]
L0376  ldp      x24, x23, [sp, #0x190]
L0377  ldp      x26, x25, [sp, #0x180]
L0378  ldp      x28, x27, [sp, #0x170]
L0379  str      x8, [x9, #0x10]
L0380  str      q0, [x9]
L0381  add      sp, sp, #0x1d0
L0382  ret
L0383  bl       ext_00011
L0384  mov      x26, xzr
L0385  b        L0387
L0386  mov      x25, x0
L0387  adrp     x8, ext_00137
L0388  ldr      x8, [x8, #0x420]
L0389  ldr      x1, [x8]
L0390  add      x0, sp, #0x130
L0391  bl       ext_00128
L0392  cbnz     x26, L0395
L0393  mov      x0, x25
L0394  bl       ext_00132
L0395  mov      x0, x26
L0396  bl       ext_00131
L0397  bl       ext_00133

; 98390  AIToMiniPosMoveType::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x22, ext_00137
L0005  adrp     x21, ext_00001
L0006  ldrb     w8, [x20, #0x7bb]
L0007  ldr      x22, [x22, #0x308]
L0008  ldr      x21, [x21, #0x698]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00137
L0015  ldr      x0, [x0, #0x308]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0x7bb]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  mov      x1, xzr
L0022  mov      x20, x0
L0023  bl       MoveCmptParam::.ctor
L0024  str      x20, [x19, #0x40]
L0025  ldr      x0, [x21]
L0026  ldr      w8, [x0, #0xe0]
L0027  cbnz     w8, L0029
L0028  bl       ext_00016
L0029  mov      w0, #-1
L0030  mov      x1, xzr
L0031  bl       FP::op_Implicit
L0032  str      x0, [x19, #0x50]
L0033  mov      x0, x19
L0034  ldp      x19, x30, [sp, #0x20]
L0035  ldp      x21, x20, [sp, #0x10]
L0036  ldr      x22, [sp], #0x30
L0037  b        AIBaseTask::.ctor
