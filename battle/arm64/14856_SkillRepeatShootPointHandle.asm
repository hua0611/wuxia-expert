; 100171  SkillRepeatShootPointHandle::.ctor(elemData)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00336
L0005  adrp     x24, ext_00332
L0006  adrp     x22, ext_00332
L0007  adrp     x21, ext_00332
L0008  ldrb     w8, [x23, #0x3c]
L0009  ldr      x24, [x24, #0x310]
L0010  ldr      x22, [x22, #0x318]
L0011  ldr      x21, [x21, #0x320]
L0012  mov      x20, x1
L0013  mov      x19, x0
L0014  tbnz     w8, #0, L0026
L0015  adrp     x0, ext_00332
L0016  ldr      x0, [x0, #0x320]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00332
L0019  ldr      x0, [x0, #0x318]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00332
L0022  ldr      x0, [x0, #0x310]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x23, #0x3c]
L0026  ldr      x2, [x24]
L0027  mov      x0, x19
L0028  mov      x1, x20
L0029  bl       ext_00335
L0030  ldr      x0, [x22]
L0031  bl       ext_00004
L0032  ldr      x1, [x21]
L0033  mov      x20, x0
L0034  bl       ext_00055
L0035  str      x20, [x19, #0x68]
L0036  ldp      x19, x30, [sp, #0x30]
L0037  ldp      x21, x20, [sp, #0x20]
L0038  ldp      x23, x22, [sp, #0x10]
L0039  ldr      x24, [sp], #0x40
L0040  ret

; 100172  SkillRepeatShootPointHandle::OnTriggerMustProfoundMeaning(isMustProfoundMeaning)
L0000  and      w8, w1, #1
L0001  strb     w8, [x0, #0x70]
L0002  ret

; 100173  SkillRepeatShootPointHandle::CheckElementConfig(errField)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  ldrb     w8, [x20, #0x3d]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00332
L0010  ldr      x0, [x0, #0x328]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00332
L0013  ldr      x0, [x0, #0x1a8]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0x3d]
L0017  ldr      x8, [x19, #0x60]
L0018  cbz      x8, L0057
L0019  ldr      x9, [x8, #0x48]
L0020  cbz      x9, L0057
L0021  ldr      w10, [x9, #0x10]
L0022  cmp      w10, #4
L0023  b.eq     L0026
L0024  cmp      w10, #1
L0025  b.ne     L0053
L0026  ldr      x10, [x8, #0xc0]
L0027  cbz      x10, L0057
L0028  ldr      w9, [x9, #0x14]
L0029  ldr      w10, [x10, #0x34]
L0030  cmp      w9, w10
L0031  b.ne     L0053
L0032  ldr      x8, [x8, #0x30]
L0033  cbz      x8, L0057
L0034  adrp     x21, ext_00001
L0035  ldr      x21, [x21, #0x698]
L0036  adrp     x20, ext_00332
L0037  ldr      x19, [x8, #0x10]
L0038  ldr      x0, [x21]
L0039  ldr      w9, [x0, #0xe0]
L0040  ldr      x20, [x20, #0x1a8]
L0041  cbnz     w9, L0044
L0042  bl       ext_00016
L0043  ldr      x0, [x21]
L0044  ldr      x8, [x0, #0xb8]
L0045  mov      x0, x19
L0046  mov      x2, xzr
L0047  ldr      x1, [x8, #0x30]
L0048  bl       FP::op_GreaterThan
L0049  ldr      x8, [x20]
L0050  tst      w0, #1
L0051  csel     x0, xzr, x8, ne
L0052  b        L0054
L0053  mov      x0, xzr
L0054  ldp      x19, x30, [sp, #0x10]
L0055  ldp      x21, x20, [sp], #0x20
L0056  ret
L0057  bl       ext_00011

; 100174  SkillRepeatShootPointHandle::OnHitScene(caster, triggerData, skillGid)
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  sub      sp, sp, #0x1b0
L0007  adrp     x20, ext_00336
L0008  ldrb     w8, [x20, #0x3e]
L0009  mov      w24, w3
L0010  mov      x22, x2
L0011  mov      x21, x1
L0012  mov      x19, x0
L0013  tbnz     w8, #0, L0049
L0014  adrp     x0, ext_00332
L0015  ldr      x0, [x0, #0x330]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00023
L0018  ldr      x0, [x0, #0x498]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00184
L0021  ldr      x0, [x0, #0x860]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0x698]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00332
L0027  ldr      x0, [x0, #0x338]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00018
L0030  ldr      x0, [x0, #0xb58]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00241
L0033  ldr      x0, [x0, #0xb40]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00332
L0036  ldr      x0, [x0, #0x340]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00332
L0039  ldr      x0, [x0, #0x328]
L0040  bl       ext_00002
L0041  adrp     x0, ext_00001
L0042  ldr      x0, [x0, #0x688]
L0043  bl       ext_00002
L0044  adrp     x0, ext_00332
L0045  ldr      x0, [x0, #0x348]
L0046  bl       ext_00002
L0047  mov      w8, #1
L0048  strb     w8, [x20, #0x3e]
L0049  movi     v0.2d, #0000000000000000
L0050  str      xzr, [sp, #0x1a0]
L0051  strb     wzr, [sp, #0x1bc]
L0052  strb     wzr, [sp, #0x1b8]
L0053  stp      xzr, xzr, [sp, #0x158]
L0054  stp      q0, q0, [sp, #0x180]
L0055  str      q0, [sp, #0x170]
L0056  str      xzr, [sp, #0x150]
L0057  ldr      x20, [x19, #0x60]
L0058  cbz      x20, L0323
L0059  ldr      x8, [x20, #0x60]
L0060  cbz      x8, L0323
L0061  ldr      w8, [x8, #0x10]
L0062  cmp      w8, #5
L0063  b.hi     L0269
L0064  mov      w9, #1
L0065  lsl      w8, w9, w8
L0066  mov      w9, #0x34
L0067  tst      w8, w9
L0068  b.eq     L0269
L0069  ldr      x8, [x19, #0x10]
L0070  cbz      x8, L0323
L0071  ldr      x23, [x8, #0x70]
L0072  ldr      w25, [x19, #0x28]
L0073  ldr      x26, [x19, #0x30]
L0074  mov      x0, x19
L0075  mov      w1, w24
L0076  bl       SkillElementRepeatHandle::GetDamageRate
L0077  cbz      x23, L0323
L0078  mov      x4, x0
L0079  add      x8, sp, #0x110
L0080  mov      x0, x23
L0081  mov      x1, x21
L0082  mov      w2, w25
L0083  mov      x3, x26
L0084  mov      w5, w24
L0085  mov      x6, xzr
L0086  bl       BulletMgr::CreateBaseParam
L0087  ldp      q1, q0, [sp, #0x110]
L0088  ldr      q2, [sp, #0x130]
L0089  ldr      x8, [sp, #0x140]
L0090  stp      q1, q0, [sp, #0x170]
L0091  str      q2, [sp, #0x190]
L0092  str      x8, [sp, #0x1a0]
L0093  ldr      x8, [x20, #0x60]
L0094  cbz      x8, L0323
L0095  ldr      w8, [x8, #0x10]
L0096  adrp     x26, ext_00332
L0097  adrp     x25, ext_00332
L0098  adrp     x24, ext_00332
L0099  ldr      x26, [x26, #0x330]
L0100  ldr      x25, [x25, #0x340]
L0101  ldr      x24, [x24, #0x338]
L0102  cmp      w8, #5
L0103  b.ne     L0182
L0104  adrp     x8, ext_00184
L0105  ldr      x8, [x8, #0x860]
L0106  ldr      w22, [x19, #0x28]
L0107  ldr      x0, [x8]
L0108  ldr      w8, [x0, #0xe0]
L0109  cbnz     w8, L0111
L0110  bl       ext_00016
L0111  add      x2, sp, #0x1bc
L0112  add      x3, sp, #0x1b8
L0113  mov      x0, x21
L0114  mov      w1, w22
L0115  mov      x4, xzr
L0116  bl       EntitySelectTargetHelper::FindTarget
L0117  mov      x1, xzr
L0118  mov      x2, xzr
L0119  mov      x21, x0
L0120  bl       ActorEntity::op_Inequality
L0121  tbz      w0, #0, L0315
L0122  adrp     x27, ext_00001
L0123  ldp      q1, q0, [sp, #0x180]
L0124  ldr      q2, [sp, #0x170]
L0125  ldr      x27, [x27, #0x698]
L0126  ldr      x8, [sp, #0x1a0]
L0127  mov      x0, x19
L0128  stp      q2, q1, [sp, #0x110]
L0129  str      q0, [sp, #0x130]
L0130  str      x8, [sp, #0x140]
L0131  bl       SkillRepeatShootPointHandle::GetShareShootPointLimit
L0132  ldr      x8, [x27]
L0133  mov      x22, x0
L0134  ldr      w9, [x8, #0xe0]
L0135  cbnz     w9, L0139
L0136  mov      x0, x8
L0137  bl       ext_00016
L0138  ldr      x8, [x27]
L0139  ldr      x8, [x8, #0xb8]
L0140  ldrb     w6, [x19, #0x70]
L0141  ldp      q0, q2, [sp, #0x110]
L0142  ldr      q1, [sp, #0x130]
L0143  ldr      x9, [sp, #0x140]
L0144  ldr      x5, [x8, #0x18]
L0145  add      x1, sp, #0xd0
L0146  mov      x0, x23
L0147  mov      x2, x20
L0148  mov      x3, x21
L0149  mov      x4, x22
L0150  mov      x7, xzr
L0151  stp      q0, q2, [sp, #0xd0]
L0152  str      q1, [sp, #0xf0]
L0153  str      x9, [sp, #0x100]
L0154  bl       BulletMgr::CreateShootPointBullet
L0155  cbz      x0, L0315
L0156  mov      x20, x0
L0157  ldr      x0, [x26]
L0158  bl       ext_00004
L0159  ldr      x2, [x25]
L0160  mov      x1, x19
L0161  mov      x3, xzr
L0162  mov      x21, x0
L0163  bl       ext_00028
L0164  str      x21, [x20, #0xe0]
L0165  ldr      x0, [x19, #0x68]
L0166  cbz      x0, L0323
L0167  ldr      w10, [x0, #0x1c]
L0168  ldr      x8, [x0, #0x10]
L0169  ldr      x9, [x24]
L0170  add      w10, w10, #1
L0171  str      w10, [x0, #0x1c]
L0172  cbz      x8, L0323
L0173  ldrsw    x10, [x0, #0x18]
L0174  ldr      w11, [x8, #0x18]
L0175  cmp      w10, w11
L0176  b.hs     L0310
L0177  add      w9, w10, #1
L0178  add      x8, x8, x10, lsl #3
L0179  str      w9, [x0, #0x18]
L0180  str      x20, [x8, #0x20]
L0181  b        L0315
L0182  cbz      x22, L0323
L0183  ldr      x8, [x22, #0x28]
L0184  ldur     q0, [x22, #0x18]
L0185  str      x8, [sp, #0x160]
L0186  str      q0, [sp, #0x150]
L0187  ldr      x8, [x19, #0x10]
L0188  cbz      x8, L0323
L0189  ldp      q0, q1, [sp, #0x170]
L0190  ldr      x21, [x8, #0x70]
L0191  adrp     x22, ext_00001
L0192  str      q0, [sp, #0x110]
L0193  ldr      q0, [sp, #0x190]
L0194  ldr      x22, [x22, #0x688]
L0195  ldr      x8, [sp, #0x1a0]
L0196  ldr      x9, [sp, #0x160]
L0197  stp      q1, q0, [sp, #0x120]
L0198  ldr      q0, [sp, #0x150]
L0199  ldr      x0, [x22]
L0200  str      x8, [sp, #0x140]
L0201  str      x9, [sp, #0xc0]
L0202  str      q0, [sp, #0xb0]
L0203  ldr      w8, [x0, #0xe0]
L0204  cbnz     w8, L0207
L0205  bl       ext_00016
L0206  ldr      x0, [x22]
L0207  ldr      x8, [x0, #0xb8]
L0208  mov      x0, x19
L0209  ldr      x9, [x8, #0xd8]
L0210  ldur     q0, [x8, #0xc8]
L0211  str      x9, [sp, #0xa0]
L0212  str      q0, [sp, #0x90]
L0213  bl       SkillRepeatShootPointHandle::GetShareShootPointLimit
L0214  ldr      x8, [x26]
L0215  ldrb     w27, [x19, #0x70]
L0216  mov      x22, x0
L0217  mov      x0, x8
L0218  bl       ext_00004
L0219  ldr      x2, [x25]
L0220  mov      x1, x19
L0221  mov      x3, xzr
L0222  mov      x23, x0
L0223  bl       ext_00028
L0224  cbz      x21, L0323
L0225  ldp      q1, q0, [sp, #0x110]
L0226  ldr      x8, [sp, #0x140]
L0227  ldr      q2, [sp, #0x130]
L0228  ldr      x9, [sp, #0xc0]
L0229  stp      q1, q0, [sp, #0x50]
L0230  ldr      q0, [sp, #0xb0]
L0231  str      x8, [sp, #0x80]
L0232  ldr      x8, [sp, #0xa0]
L0233  cmp      w27, #0
L0234  str      q0, [sp, #0x30]
L0235  ldr      q0, [sp, #0x90]
L0236  cset     w6, ne
L0237  add      x1, sp, #0x50
L0238  add      x3, sp, #0x30
L0239  add      x4, sp, #0x10
L0240  mov      x0, x21
L0241  mov      x2, x20
L0242  mov      x5, x22
L0243  mov      x7, x23
L0244  str      q2, [sp, #0x70]
L0245  str      x9, [sp, #0x40]
L0246  str      q0, [sp, #0x10]
L0247  str      x8, [sp, #0x20]
L0248  str      xzr, [sp]
L0249  bl       BulletMgr::CreateShootPointBullet
L0250  cbz      x0, L0315
L0251  mov      x1, x0
L0252  ldr      x0, [x19, #0x68]
L0253  cbz      x0, L0323
L0254  ldr      w10, [x0, #0x1c]
L0255  ldr      x8, [x0, #0x10]
L0256  ldr      x9, [x24]
L0257  add      w10, w10, #1
L0258  str      w10, [x0, #0x1c]
L0259  cbz      x8, L0323
L0260  ldrsw    x10, [x0, #0x18]
L0261  ldr      w11, [x8, #0x18]
L0262  cmp      w10, w11
L0263  b.hs     L0308
L0264  add      w9, w10, #1
L0265  add      x8, x8, x10, lsl #3
L0266  str      w9, [x0, #0x18]
L0267  str      x1, [x8, #0x20]
L0268  b        L0315
L0269  adrp     x8, ext_00018
L0270  ldr      x8, [x8, #0xb58]
L0271  mov      w1, #1
L0272  ldr      x0, [x8]
L0273  bl       ext_00007
L0274  ldr      x8, [x20, #0x60]
L0275  cbz      x8, L0323
L0276  adrp     x9, ext_00241
L0277  ldr      x9, [x9, #0xb40]
L0278  mov      x19, x0
L0279  ldr      w8, [x8, #0x10]
L0280  add      x1, sp, #0x110
L0281  ldr      x0, [x9]
L0282  str      w8, [sp, #0x110]
L0283  bl       ext_00040
L0284  cbz      x19, L0323
L0285  mov      x20, x0
L0286  cbz      x0, L0292
L0287  ldr      x8, [x19]
L0288  mov      x0, x20
L0289  ldr      x1, [x8, #0x40]
L0290  bl       ext_00019
L0291  cbz      x0, L0325
L0292  ldr      w8, [x19, #0x18]
L0293  cbz      w8, L0324
L0294  adrp     x8, ext_00023
L0295  ldr      x8, [x8, #0x498]
L0296  str      x20, [x19, #0x20]
L0297  adrp     x20, ext_00332
L0298  ldr      x0, [x8]
L0299  ldr      w8, [x0, #0xe0]
L0300  ldr      x20, [x20, #0x348]
L0301  cbnz     w8, L0303
L0302  bl       ext_00016
L0303  ldr      x0, [x20]
L0304  mov      x1, x19
L0305  mov      x2, xzr
L0306  bl       ext_00093
L0307  b        L0315
L0308  ldr      x8, [x9, #0x20]
L0309  b        L0312
L0310  ldr      x8, [x9, #0x20]
L0311  mov      x1, x20
L0312  ldr      x8, [x8, #0xc0]
L0313  ldr      x2, [x8, #0x70]
L0314  bl       ext_00075
L0315  add      sp, sp, #0x1b0
L0316  ldp      x19, x30, [sp, #0x50]
L0317  ldp      x21, x20, [sp, #0x40]
L0318  ldp      x23, x22, [sp, #0x30]
L0319  ldp      x25, x24, [sp, #0x20]
L0320  ldp      x27, x26, [sp, #0x10]
L0321  ldr      x28, [sp], #0x60
L0322  ret
L0323  bl       ext_00011
L0324  bl       ext_00012
L0325  bl       ext_00020
L0326  mov      x1, xzr
L0327  bl       ext_00021

; 100175  SkillRepeatShootPointHandle::OnShootTarget(caster, shootData, skillGid)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  sub      sp, sp, #0x3e0
L0007  adrp     x20, ext_00336
L0008  ldrb     w8, [x20, #0x3f]
L0009  mov      w23, w3
L0010  mov      x25, x2
L0011  mov      x22, x1
L0012  mov      x19, x0
L0013  tbnz     w8, #0, L0049
L0014  adrp     x0, ext_00332
L0015  ldr      x0, [x0, #0x330]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00184
L0018  ldr      x0, [x0, #0x860]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0x698]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0x9c8]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00332
L0027  ldr      x0, [x0, #0x338]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00332
L0030  ldr      x0, [x0, #0x178]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00332
L0033  ldr      x0, [x0, #0x180]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00332
L0036  ldr      x0, [x0, #0x340]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00332
L0039  ldr      x0, [x0, #0x328]
L0040  bl       ext_00002
L0041  adrp     x0, ext_00001
L0042  ldr      x0, [x0, #0x688]
L0043  bl       ext_00002
L0044  adrp     x0, ext_00001
L0045  ldr      x0, [x0, #0xf08]
L0046  bl       ext_00002
L0047  mov      w8, #1
L0048  strb     w8, [x20, #0x3f]
L0049  movi     v0.2d, #0000000000000000
L0050  str      xzr, [sp, #0x3d0]
L0051  strb     wzr, [sp, #0x39c]
L0052  strb     wzr, [sp, #0x398]
L0053  stp      q0, q0, [sp, #0x3b0]
L0054  str      q0, [sp, #0x3a0]
L0055  str      xzr, [sp, #0x388]
L0056  str      xzr, [sp, #0x380]
L0057  ldr      x20, [x19, #0x60]
L0058  cbz      x20, L0548
L0059  ldr      x8, [x20, #0x60]
L0060  cbz      x8, L0674
L0061  ldr      w8, [x8, #0x10]
L0062  cmp      w8, #5
L0063  b.hi     L0548
L0064  ldr      x8, [x19, #0x10]
L0065  cbz      x8, L0674
L0066  ldr      x21, [x8, #0x70]
L0067  ldr      w24, [x19, #0x28]
L0068  ldr      x26, [x19, #0x30]
L0069  mov      x0, x19
L0070  mov      w1, w23
L0071  bl       SkillElementRepeatHandle::GetDamageRate
L0072  cbz      x21, L0674
L0073  mov      x4, x0
L0074  add      x8, sp, #0x340
L0075  mov      x0, x21
L0076  mov      x1, x22
L0077  mov      w2, w24
L0078  mov      x3, x26
L0079  mov      w5, w23
L0080  mov      x6, xzr
L0081  bl       BulletMgr::CreateBaseParam
L0082  ldp      q1, q0, [sp, #0x340]
L0083  ldr      q2, [sp, #0x360]
L0084  ldr      x8, [sp, #0x370]
L0085  stp      q1, q0, [sp, #0x3a0]
L0086  str      q2, [sp, #0x3c0]
L0087  str      x8, [sp, #0x3d0]
L0088  cbz      x25, L0674
L0089  ldr      x23, [x25, #0x10]
L0090  cbz      x23, L0548
L0091  ldr      x8, [x19]
L0092  ldr      w29, [x23, #0x18]
L0093  mov      x0, x19
L0094  ldp      x9, x1, [x8, #0x198]
L0095  blr      x9
L0096  ldr      x8, [x20, #0x60]
L0097  cbz      x8, L0674
L0098  ldr      w9, [x8, #0x10]
L0099  adrp     x26, ext_00001
L0100  ldr      x26, [x26, #0x688]
L0101  mov      x24, x0
L0102  cmp      w9, #4
L0103  b.eq     L0194
L0104  cmp      w9, #2
L0105  b.ne     L0215
L0106  cmp      w29, #1
L0107  b.lt     L0548
L0108  ldrb     w8, [x25, #0x50]
L0109  cbz      w8, L0548
L0110  ldr      x8, [x25, #0x30]
L0111  ldr      q0, [x25, #0x20]
L0112  ldr      x0, [x26]
L0113  str      x8, [sp, #0x350]
L0114  str      q0, [sp, #0x340]
L0115  ldr      w8, [x0, #0xe0]
L0116  cbnz     w8, L0119
L0117  bl       ext_00016
L0118  ldr      x0, [x26]
L0119  ldr      x8, [x0, #0xb8]
L0120  ldr      q0, [sp, #0x340]
L0121  add      x0, sp, #0x320
L0122  add      x1, sp, #0x300
L0123  ldr      x9, [x8, #0x48]
L0124  ldur     q1, [x8, #0x38]
L0125  ldr      x8, [sp, #0x350]
L0126  mov      x2, xzr
L0127  str      q0, [sp, #0x320]
L0128  str      x9, [sp, #0x310]
L0129  str      q1, [sp, #0x300]
L0130  str      x8, [sp, #0x330]
L0131  bl       TSVector::op_Inequality
L0132  tbz      w0, #0, L0548
L0133  ldp      q1, q0, [sp, #0x3b0]
L0134  ldr      q2, [sp, #0x3a0]
L0135  ldr      x9, [sp, #0x3d0]
L0136  add      x8, x25, #0x20
L0137  str      q0, [sp, #0x360]
L0138  stp      q2, q1, [sp, #0x340]
L0139  str      x9, [sp, #0x370]
L0140  ldr      x9, [x8, #0x10]
L0141  ldr      q0, [x8]
L0142  ldr      x0, [x26]
L0143  str      x9, [sp, #0x2f0]
L0144  str      q0, [sp, #0x2e0]
L0145  ldr      w8, [x0, #0xe0]
L0146  cbnz     w8, L0149
L0147  bl       ext_00016
L0148  ldr      x0, [x26]
L0149  ldr      x8, [x0, #0xb8]
L0150  mov      x0, x19
L0151  ldr      x9, [x8, #0x78]
L0152  ldur     q0, [x8, #0x68]
L0153  str      x9, [sp, #0x2d0]
L0154  str      q0, [sp, #0x2c0]
L0155  bl       SkillRepeatShootPointHandle::GetShareShootPointLimit
L0156  adrp     x8, ext_00332
L0157  ldrb     w22, [x19, #0x70]
L0158  ldr      x8, [x8, #0x330]
L0159  mov      x23, x0
L0160  ldr      x8, [x8]
L0161  mov      x0, x8
L0162  bl       ext_00004
L0163  adrp     x8, ext_00332
L0164  ldr      x8, [x8, #0x340]
L0165  mov      x1, x19
L0166  mov      x3, xzr
L0167  mov      x24, x0
L0168  ldr      x2, [x8]
L0169  bl       ext_00028
L0170  ldp      q1, q0, [sp, #0x340]
L0171  ldr      q2, [sp, #0x360]
L0172  ldr      x8, [sp, #0x370]
L0173  ldr      x9, [sp, #0x2f0]
L0174  stp      q1, q0, [sp, #0x280]
L0175  ldr      q0, [sp, #0x2e0]
L0176  ldr      x10, [sp, #0x2d0]
L0177  add      x1, sp, #0x280
L0178  add      x3, sp, #0x260
L0179  str      q0, [sp, #0x260]
L0180  ldr      q0, [sp, #0x2c0]
L0181  add      x4, sp, #0x240
L0182  str      q2, [sp, #0x2a0]
L0183  str      x8, [sp, #0x2b0]
L0184  str      x9, [sp, #0x270]
L0185  str      q0, [sp, #0x240]
L0186  str      x10, [sp, #0x250]
L0187  mov      x0, x21
L0188  mov      x2, x20
L0189  mov      x5, x23
L0190  mov      w6, w22
L0191  mov      x7, x24
L0192  str      xzr, [sp]
L0193  b        L0434
L0194  mov      x0, x22
L0195  mov      x1, xzr
L0196  mov      x2, xzr
L0197  bl       ActorEntity::op_Inequality
L0198  tbz      w0, #0, L0213
L0199  cbz      x22, L0213
L0200  adrp     x9, ext_00001
L0201  ldr      x9, [x9, #0x9c8]
L0202  ldr      x8, [x22]
L0203  ldr      x9, [x9]
L0204  ldrb     w11, [x8, #0x130]
L0205  ldrb     w10, [x9, #0x130]
L0206  cmp      w11, w10
L0207  b.lo     L0213
L0208  ldr      x11, [x8, #0xc8]
L0209  add      x10, x11, x10, lsl #3
L0210  ldur     x10, [x10, #-8]
L0211  cmp      x10, x9
L0212  b.eq     L0556
L0213  ldr      x8, [x20, #0x60]
L0214  cbz      x8, L0674
L0215  ldr      w8, [x8, #0x10]
L0216  cmp      w8, #4
L0217  b.ne     L0237
L0218  mov      x0, x22
L0219  mov      x1, xzr
L0220  mov      x2, xzr
L0221  bl       ActorEntity::op_Inequality
L0222  tbz      w0, #0, L0237
L0223  cbz      x22, L0237
L0224  adrp     x9, ext_00001
L0225  ldr      x9, [x9, #0xf08]
L0226  ldr      x8, [x22]
L0227  ldr      x9, [x9]
L0228  ldrb     w11, [x8, #0x130]
L0229  ldrb     w10, [x9, #0x130]
L0230  cmp      w11, w10
L0231  b.lo     L0237
L0232  ldr      x11, [x8, #0xc8]
L0233  add      x10, x11, x10, lsl #3
L0234  ldur     x10, [x10, #-8]
L0235  cmp      x10, x9
L0236  b.eq     L0615
L0237  ldr      x8, [x20, #0x60]
L0238  cbz      x8, L0674
L0239  ldr      w9, [x8, #0x10]
L0240  adrp     x25, ext_00001
L0241  ldr      x25, [x25, #0x698]
L0242  cmp      w9, #3
L0243  b.eq     L0328
L0244  cmp      w9, #5
L0245  b.ne     L0456
L0246  adrp     x8, ext_00184
L0247  ldr      x8, [x8, #0x860]
L0248  ldr      w23, [x19, #0x28]
L0249  ldr      x0, [x8]
L0250  ldr      w8, [x0, #0xe0]
L0251  cbnz     w8, L0253
L0252  bl       ext_00016
L0253  add      x2, sp, #0x39c
L0254  add      x3, sp, #0x398
L0255  mov      x0, x22
L0256  mov      w1, w23
L0257  mov      x4, xzr
L0258  bl       EntitySelectTargetHelper::FindTarget
L0259  mov      x1, xzr
L0260  mov      x2, xzr
L0261  mov      x22, x0
L0262  bl       ActorEntity::op_Inequality
L0263  tbz      w0, #0, L0548
L0264  ldp      q1, q0, [sp, #0x3a0]
L0265  ldr      q2, [sp, #0x3c0]
L0266  ldr      x8, [sp, #0x3d0]
L0267  mov      x0, x19
L0268  stp      q1, q0, [sp, #0x340]
L0269  str      q2, [sp, #0x360]
L0270  str      x8, [sp, #0x370]
L0271  bl       SkillRepeatShootPointHandle::GetShareShootPointLimit
L0272  ldr      x8, [x25]
L0273  mov      x23, x0
L0274  ldr      w9, [x8, #0xe0]
L0275  cbnz     w9, L0279
L0276  mov      x0, x8
L0277  bl       ext_00016
L0278  ldr      x8, [x25]
L0279  ldr      x8, [x8, #0xb8]
L0280  ldrb     w6, [x19, #0x70]
L0281  ldp      q0, q2, [sp, #0x340]
L0282  ldr      q1, [sp, #0x360]
L0283  ldr      x9, [sp, #0x370]
L0284  ldr      x5, [x8, #0x18]
L0285  add      x1, sp, #0x100
L0286  mov      x0, x21
L0287  mov      x2, x20
L0288  mov      x3, x22
L0289  mov      x4, x23
L0290  mov      x7, xzr
L0291  stp      q0, q2, [sp, #0x100]
L0292  str      q1, [sp, #0x120]
L0293  str      x9, [sp, #0x130]
L0294  bl       BulletMgr::CreateShootPointBullet
L0295  cbz      x0, L0548
L0296  adrp     x8, ext_00332
L0297  ldr      x8, [x8, #0x330]
L0298  mov      x20, x0
L0299  ldr      x0, [x8]
L0300  bl       ext_00004
L0301  adrp     x8, ext_00332
L0302  ldr      x8, [x8, #0x340]
L0303  mov      x1, x19
L0304  mov      x3, xzr
L0305  mov      x21, x0
L0306  ldr      x2, [x8]
L0307  bl       ext_00028
L0308  str      x21, [x20, #0xe0]
L0309  ldr      x0, [x19, #0x68]
L0310  cbz      x0, L0674
L0311  adrp     x9, ext_00332
L0312  ldr      w10, [x0, #0x1c]
L0313  ldr      x8, [x0, #0x10]
L0314  ldr      x9, [x9, #0x338]
L0315  add      w10, w10, #1
L0316  ldr      x9, [x9]
L0317  str      w10, [x0, #0x1c]
L0318  cbz      x8, L0674
L0319  ldrsw    x10, [x0, #0x18]
L0320  ldr      w11, [x8, #0x18]
L0321  cmp      w10, w11
L0322  b.hs     L0543
L0323  add      w9, w10, #1
L0324  add      x8, x8, x10, lsl #3
L0325  str      w9, [x0, #0x18]
L0326  str      x20, [x8, #0x20]
L0327  b        L0548
L0328  ldr      x9, [x8, #0x50]
L0329  ldr      q0, [x8, #0x40]
L0330  ldr      x0, [x26]
L0331  str      x9, [sp, #0x350]
L0332  str      q0, [sp, #0x340]
L0333  ldr      x9, [x8, #0x28]
L0334  ldur     q0, [x8, #0x18]
L0335  str      x9, [sp, #0x2f0]
L0336  str      q0, [sp, #0x2e0]
L0337  ldr      w8, [x0, #0xe0]
L0338  cbnz     w8, L0340
L0339  bl       ext_00016
L0340  ldr      x8, [sp, #0x350]
L0341  ldr      q0, [sp, #0x340]
L0342  ldr      q1, [sp, #0x2e0]
L0343  ldr      x9, [sp, #0x2f0]
L0344  str      x8, [sp, #0xf0]
L0345  add      x8, sp, #0x2c0
L0346  add      x0, sp, #0xe0
L0347  add      x1, sp, #0xc0
L0348  mov      x2, xzr
L0349  str      q0, [sp, #0xe0]
L0350  str      q1, [sp, #0xc0]
L0351  str      x9, [sp, #0xd0]
L0352  bl       TSVector::op_Addition
L0353  add      x8, sp, #0x1c9
L0354  ldur     q0, [x8, #0xff]
L0355  ldr      x23, [sp, #0x2c0]
L0356  str      q0, [sp, #0x380]
L0357  ldr      x8, [x20, #0x60]
L0358  cbz      x8, L0674
L0359  ldrb     w8, [x8, #0x30]
L0360  cbz      w8, L0379
L0361  ldr      x0, [x19, #0x10]
L0362  cbz      x0, L0674
L0363  mov      x1, x22
L0364  mov      x2, xzr
L0365  bl       BattleContext::NeedMirrorByActorSide
L0366  tbz      w0, #0, L0379
L0367  ldr      x0, [x25]
L0368  ldr      w8, [x0, #0xe0]
L0369  cbnz     w8, L0371
L0370  bl       ext_00016
L0371  mov      w0, #-1
L0372  mov      x1, xzr
L0373  bl       FP::op_Implicit
L0374  mov      x1, x0
L0375  mov      x0, x23
L0376  mov      x2, xzr
L0377  bl       FP::op_Multiply
L0378  mov      x23, x0
L0379  ldp      q0, q2, [sp, #0x3a0]
L0380  ldr      q1, [sp, #0x3c0]
L0381  ldr      x8, [sp, #0x3d0]
L0382  ldr      q3, [sp, #0x380]
L0383  ldr      x0, [x26]
L0384  stp      q0, q2, [sp, #0x340]
L0385  str      q1, [sp, #0x360]
L0386  str      x8, [sp, #0x370]
L0387  str      q3, [sp, #0x2c0]
L0388  ldr      w8, [x0, #0xe0]
L0389  cbnz     w8, L0392
L0390  bl       ext_00016
L0391  ldr      x0, [x26]
L0392  ldr      x8, [x0, #0xb8]
L0393  mov      x0, x19
L0394  ldr      x9, [x8, #0x78]
L0395  ldur     q0, [x8, #0x68]
L0396  str      x9, [sp, #0x2f0]
L0397  str      q0, [sp, #0x2e0]
L0398  bl       SkillRepeatShootPointHandle::GetShareShootPointLimit
L0399  adrp     x8, ext_00332
L0400  ldrb     w22, [x19, #0x70]
L0401  ldr      x8, [x8, #0x330]
L0402  mov      x24, x0
L0403  ldr      x8, [x8]
L0404  mov      x0, x8
L0405  bl       ext_00004
L0406  adrp     x8, ext_00332
L0407  ldr      x8, [x8, #0x340]
L0408  mov      x1, x19
L0409  mov      x3, xzr
L0410  mov      x25, x0
L0411  ldr      x2, [x8]
L0412  bl       ext_00028
L0413  ldp      q0, q2, [sp, #0x340]
L0414  ldr      q1, [sp, #0x360]
L0415  ldr      x8, [sp, #0x370]
L0416  ldr      q3, [sp, #0x2c0]
L0417  ldr      q4, [sp, #0x2e0]
L0418  ldr      x9, [sp, #0x2f0]
L0419  stp      q0, q2, [sp, #0x80]
L0420  str      q1, [sp, #0xa0]
L0421  str      x8, [sp, #0xb0]
L0422  stur     q3, [sp, #0x70]
L0423  str      q4, [sp, #0x50]
L0424  stp      x9, x23, [sp, #0x60]
L0425  add      x1, sp, #0x80
L0426  add      x3, sp, #0x68
L0427  add      x4, sp, #0x50
L0428  str      xzr, [sp]
L0429  mov      x0, x21
L0430  mov      x2, x20
L0431  mov      x5, x24
L0432  mov      w6, w22
L0433  mov      x7, x25
L0434  bl       BulletMgr::CreateShootPointBullet
L0435  cbz      x0, L0548
L0436  mov      x1, x0
L0437  ldr      x0, [x19, #0x68]
L0438  cbz      x0, L0674
L0439  adrp     x9, ext_00332
L0440  ldr      w10, [x0, #0x1c]
L0441  ldr      x8, [x0, #0x10]
L0442  ldr      x9, [x9, #0x338]
L0443  add      w10, w10, #1
L0444  ldr      x9, [x9]
L0445  str      w10, [x0, #0x1c]
L0446  cbz      x8, L0674
L0447  ldrsw    x10, [x0, #0x18]
L0448  ldr      w11, [x8, #0x18]
L0449  cmp      w10, w11
L0450  b.hs     L0541
L0451  add      w9, w10, #1
L0452  add      x8, x8, x10, lsl #3
L0453  str      w9, [x0, #0x18]
L0454  str      x1, [x8, #0x20]
L0455  b        L0548
L0456  cmp      w29, #1
L0457  b.lt     L0548
L0458  adrp     x28, ext_00332
L0459  ldr      x28, [x28, #0x180]
L0460  mov      w25, wzr
L0461  ldr      x2, [x28]
L0462  mov      x0, x23
L0463  mov      w1, w25
L0464  bl       ext_00039
L0465  cbz      x0, L0537
L0466  ldr      x9, [x19, #0x10]
L0467  cbz      x9, L0674
L0468  ldr      x8, [x19, #0x60]
L0469  cbz      x8, L0674
L0470  mov      x26, x0
L0471  ldr      x0, [x9, #0x68]
L0472  cbz      x0, L0674
L0473  ldr      w3, [x19, #0x28]
L0474  ldr      x5, [x8, #0x30]
L0475  mov      x1, x24
L0476  mov      x2, x26
L0477  mov      x4, x22
L0478  mov      x6, xzr
L0479  bl       SkillShootUtil::CanTriggerTarget
L0480  tbz      w0, #0, L0537
L0481  ldr      x27, [x26, #0x28]
L0482  mov      x0, x19
L0483  bl       SkillRepeatShootPointHandle::GetShareShootPointLimit
L0484  ldr      x5, [x26, #0x38]
L0485  ldrb     w6, [x19, #0x70]
L0486  ldr      x8, [sp, #0x3d0]
L0487  ldp      q1, q0, [sp, #0x3b0]
L0488  ldr      q2, [sp, #0x3a0]
L0489  mov      x4, x0
L0490  add      x1, sp, #0x10
L0491  mov      x0, x21
L0492  mov      x2, x20
L0493  mov      x3, x27
L0494  mov      x7, xzr
L0495  str      x8, [sp, #0x40]
L0496  stp      q1, q0, [sp, #0x20]
L0497  str      q2, [sp, #0x10]
L0498  bl       BulletMgr::CreateShootPointBullet
L0499  cbz      x0, L0537
L0500  adrp     x8, ext_00332
L0501  ldr      x8, [x8, #0x330]
L0502  mov      x26, x0
L0503  ldr      x0, [x8]
L0504  bl       ext_00004
L0505  adrp     x8, ext_00332
L0506  ldr      x8, [x8, #0x340]
L0507  mov      x1, x19
L0508  mov      x3, xzr
L0509  mov      x27, x0
L0510  ldr      x2, [x8]
L0511  bl       ext_00028
L0512  str      x27, [x26, #0xe0]
L0513  ldr      x0, [x19, #0x68]
L0514  cbz      x0, L0674
L0515  adrp     x9, ext_00332
L0516  ldr      w10, [x0, #0x1c]
L0517  ldr      x8, [x0, #0x10]
L0518  ldr      x9, [x9, #0x338]
L0519  add      w10, w10, #1
L0520  ldr      x9, [x9]
L0521  str      w10, [x0, #0x1c]
L0522  cbz      x8, L0674
L0523  ldrsw    x10, [x0, #0x18]
L0524  ldr      w11, [x8, #0x18]
L0525  cmp      w10, w11
L0526  b.hs     L0532
L0527  add      w9, w10, #1
L0528  add      x8, x8, x10, lsl #3
L0529  str      w9, [x0, #0x18]
L0530  str      x26, [x8, #0x20]
L0531  b        L0537
L0532  ldr      x8, [x9, #0x20]
L0533  mov      x1, x26
L0534  ldr      x8, [x8, #0xc0]
L0535  ldr      x2, [x8, #0x70]
L0536  bl       ext_00075
L0537  add      w25, w25, #1
L0538  cmp      w29, w25
L0539  b.ne     L0461
L0540  b        L0548
L0541  ldr      x8, [x9, #0x20]
L0542  b        L0545
L0543  ldr      x8, [x9, #0x20]
L0544  mov      x1, x20
L0545  ldr      x8, [x8, #0xc0]
L0546  ldr      x2, [x8, #0x70]
L0547  bl       ext_00075
L0548  add      sp, sp, #0x3e0
L0549  ldp      x29, x30, [sp, #0x50]
L0550  ldp      x20, x19, [sp, #0x40]
L0551  ldp      x22, x21, [sp, #0x30]
L0552  ldp      x24, x23, [sp, #0x20]
L0553  ldp      x26, x25, [sp, #0x10]
L0554  ldp      x28, x27, [sp], #0x60
L0555  ret
L0556  ldp      q1, q0, [sp, #0x3a0]
L0557  ldr      q2, [sp, #0x3c0]
L0558  ldr      x9, [sp, #0x3d0]
L0559  mov      x0, x22
L0560  stp      q1, q0, [sp, #0x340]
L0561  str      q2, [sp, #0x360]
L0562  str      x9, [sp, #0x370]
L0563  ldr      x9, [x8, #0x288]
L0564  ldr      x1, [x8, #0x290]
L0565  add      x8, sp, #0x2c0
L0566  blr      x9
L0567  ldr      q0, [sp, #0x2c0]
L0568  ldr      x8, [sp, #0x2d0]
L0569  ldr      x0, [x26]
L0570  str      q0, [sp, #0x2e0]
L0571  str      x8, [sp, #0x2f0]
L0572  ldr      w8, [x0, #0xe0]
L0573  cbnz     w8, L0576
L0574  bl       ext_00016
L0575  ldr      x0, [x26]
L0576  ldr      x8, [x0, #0xb8]
L0577  mov      x0, x19
L0578  ldr      x9, [x8, #0x78]
L0579  ldur     q0, [x8, #0x68]
L0580  str      x9, [sp, #0x2d0]
L0581  str      q0, [sp, #0x2c0]
L0582  bl       SkillRepeatShootPointHandle::GetShareShootPointLimit
L0583  adrp     x8, ext_00332
L0584  ldrb     w22, [x19, #0x70]
L0585  ldr      x8, [x8, #0x330]
L0586  mov      x23, x0
L0587  ldr      x8, [x8]
L0588  mov      x0, x8
L0589  bl       ext_00004
L0590  adrp     x8, ext_00332
L0591  ldr      x8, [x8, #0x340]
L0592  mov      x1, x19
L0593  mov      x3, xzr
L0594  mov      x24, x0
L0595  ldr      x2, [x8]
L0596  bl       ext_00028
L0597  ldp      q1, q0, [sp, #0x340]
L0598  ldr      q2, [sp, #0x360]
L0599  ldr      x8, [sp, #0x370]
L0600  ldr      x9, [sp, #0x2f0]
L0601  stp      q1, q0, [sp, #0x200]
L0602  ldr      q0, [sp, #0x2e0]
L0603  ldr      x10, [sp, #0x2d0]
L0604  str      q2, [sp, #0x220]
L0605  str      x8, [sp, #0x230]
L0606  str      q0, [sp, #0x1e0]
L0607  ldr      q0, [sp, #0x2c0]
L0608  str      x9, [sp, #0x1f0]
L0609  str      x10, [sp, #0x1d0]
L0610  add      x1, sp, #0x200
L0611  str      q0, [sp, #0x1c0]
L0612  add      x3, sp, #0x1e0
L0613  add      x4, sp, #0x1c0
L0614  b        L0187
L0615  ldp      q1, q0, [sp, #0x3a0]
L0616  ldr      q2, [sp, #0x3c0]
L0617  ldr      x9, [sp, #0x3d0]
L0618  mov      x0, x22
L0619  stp      q1, q0, [sp, #0x340]
L0620  str      q2, [sp, #0x360]
L0621  str      x9, [sp, #0x370]
L0622  ldr      x9, [x8, #0x288]
L0623  ldr      x1, [x8, #0x290]
L0624  add      x8, sp, #0x2c0
L0625  blr      x9
L0626  ldr      q0, [sp, #0x2c0]
L0627  ldr      x8, [sp, #0x2d0]
L0628  ldr      x0, [x26]
L0629  str      q0, [sp, #0x2e0]
L0630  str      x8, [sp, #0x2f0]
L0631  ldr      w8, [x0, #0xe0]
L0632  cbnz     w8, L0635
L0633  bl       ext_00016
L0634  ldr      x0, [x26]
L0635  ldr      x8, [x0, #0xb8]
L0636  mov      x0, x19
L0637  ldr      x9, [x8, #0x78]
L0638  ldur     q0, [x8, #0x68]
L0639  str      x9, [sp, #0x2d0]
L0640  str      q0, [sp, #0x2c0]
L0641  bl       SkillRepeatShootPointHandle::GetShareShootPointLimit
L0642  adrp     x8, ext_00332
L0643  ldrb     w22, [x19, #0x70]
L0644  ldr      x8, [x8, #0x330]
L0645  mov      x23, x0
L0646  ldr      x8, [x8]
L0647  mov      x0, x8
L0648  bl       ext_00004
L0649  adrp     x8, ext_00332
L0650  ldr      x8, [x8, #0x340]
L0651  mov      x1, x19
L0652  mov      x3, xzr
L0653  mov      x24, x0
L0654  ldr      x2, [x8]
L0655  bl       ext_00028
L0656  ldp      q1, q0, [sp, #0x340]
L0657  ldr      q2, [sp, #0x360]
L0658  ldr      x8, [sp, #0x370]
L0659  ldr      x9, [sp, #0x2f0]
L0660  stp      q1, q0, [sp, #0x180]
L0661  ldr      q0, [sp, #0x2e0]
L0662  ldr      x10, [sp, #0x2d0]
L0663  str      q2, [sp, #0x1a0]
L0664  str      x8, [sp, #0x1b0]
L0665  str      q0, [sp, #0x160]
L0666  ldr      q0, [sp, #0x2c0]
L0667  str      x9, [sp, #0x170]
L0668  str      x10, [sp, #0x150]
L0669  add      x1, sp, #0x180
L0670  str      q0, [sp, #0x140]
L0671  add      x3, sp, #0x160
L0672  add      x4, sp, #0x140
L0673  b        L0187
L0674  bl       ext_00011

; 100176  SkillRepeatShootPointHandle::OnTranslateFinish(caster, transId, skillGid)
L0000  ldr      x8, [x0]
L0001  mov      w2, w3
L0002  ldr      x4, [x8, #0x258]
L0003  ldr      x3, [x8, #0x260]
L0004  br       x4

; 100177  SkillRepeatShootPointHandle::OnSelfTrigger(caster, skillGid)
L0000  sub      sp, sp, #0x110
L0001  str      x28, [sp, #0xc0]
L0002  stp      x25, x24, [sp, #0xd0]
L0003  stp      x23, x22, [sp, #0xe0]
L0004  stp      x21, x20, [sp, #0xf0]
L0005  stp      x19, x30, [sp, #0x100]
L0006  adrp     x20, ext_00336
L0007  ldrb     w8, [x20, #0x40]
L0008  mov      w23, w2
L0009  mov      x21, x1
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0032
L0012  adrp     x0, ext_00332
L0013  ldr      x0, [x0, #0x330]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00184
L0016  ldr      x0, [x0, #0x860]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x698]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00332
L0022  ldr      x0, [x0, #0x338]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00332
L0025  ldr      x0, [x0, #0x340]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00332
L0028  ldr      x0, [x0, #0x328]
L0029  bl       ext_00002
L0030  mov      w8, #1
L0031  strb     w8, [x20, #0x40]
L0032  movi     v0.2d, #0000000000000000
L0033  str      xzr, [sp, #0xb0]
L0034  strb     wzr, [sp, #0xcc]
L0035  stp      q0, q0, [sp, #0x90]
L0036  str      q0, [sp, #0x80]
L0037  strb     wzr, [sp, #0xc8]
L0038  ldr      x20, [x19, #0x60]
L0039  cbz      x20, L0175
L0040  ldr      x8, [x20, #0x60]
L0041  cbz      x8, L0175
L0042  ldr      w8, [x8, #0x10]
L0043  cmp      w8, #5
L0044  b.hi     L0168
L0045  mov      w9, #1
L0046  lsl      w8, w9, w8
L0047  mov      w9, #0x39
L0048  tst      w8, w9
L0049  b.eq     L0168
L0050  ldr      x8, [x19, #0x10]
L0051  cbz      x8, L0175
L0052  ldr      x22, [x8, #0x70]
L0053  ldr      w24, [x19, #0x28]
L0054  ldr      x25, [x19, #0x30]
L0055  mov      x0, x19
L0056  mov      w1, w23
L0057  bl       SkillElementRepeatHandle::GetDamageRate
L0058  cbz      x22, L0175
L0059  mov      x4, x0
L0060  add      x8, sp, #0x40
L0061  mov      x0, x22
L0062  mov      x1, x21
L0063  mov      w2, w24
L0064  mov      x3, x25
L0065  mov      w5, w23
L0066  mov      x6, xzr
L0067  bl       BulletMgr::CreateBaseParam
L0068  ldp      q1, q0, [sp, #0x40]
L0069  ldr      q2, [sp, #0x60]
L0070  ldr      x8, [sp, #0x70]
L0071  stp      q1, q0, [sp, #0x80]
L0072  str      q2, [sp, #0xa0]
L0073  str      x8, [sp, #0xb0]
L0074  ldr      x8, [x19, #0x60]
L0075  cbz      x8, L0175
L0076  ldr      x8, [x8, #0x60]
L0077  cbz      x8, L0175
L0078  ldr      w8, [x8, #0x10]
L0079  adrp     x24, ext_00001
L0080  ldr      x24, [x24, #0x698]
L0081  cmp      w8, #5
L0082  b.ne     L0098
L0083  adrp     x8, ext_00184
L0084  ldr      x8, [x8, #0x860]
L0085  ldr      w23, [x19, #0x28]
L0086  ldr      x0, [x8]
L0087  ldr      w8, [x0, #0xe0]
L0088  cbnz     w8, L0090
L0089  bl       ext_00016
L0090  add      x2, sp, #0xcc
L0091  add      x3, sp, #0xc8
L0092  mov      x0, x21
L0093  mov      w1, w23
L0094  mov      x4, xzr
L0095  bl       EntitySelectTargetHelper::FindTarget
L0096  mov      x21, x0
L0097  b        L0099
L0098  mov      x21, xzr
L0099  ldp      q1, q0, [sp, #0x80]
L0100  ldr      q2, [sp, #0xa0]
L0101  ldr      x8, [sp, #0xb0]
L0102  mov      x0, x19
L0103  stp      q1, q0, [sp, #0x40]
L0104  str      q2, [sp, #0x60]
L0105  str      x8, [sp, #0x70]
L0106  bl       SkillRepeatShootPointHandle::GetShareShootPointLimit
L0107  ldr      x8, [x24]
L0108  mov      x23, x0
L0109  ldr      w9, [x8, #0xe0]
L0110  cbnz     w9, L0114
L0111  mov      x0, x8
L0112  bl       ext_00016
L0113  ldr      x8, [x24]
L0114  ldr      x8, [x8, #0xb8]
L0115  ldrb     w6, [x19, #0x70]
L0116  ldp      q0, q2, [sp, #0x40]
L0117  ldr      q1, [sp, #0x60]
L0118  ldr      x9, [sp, #0x70]
L0119  ldr      x5, [x8, #0x18]
L0120  mov      x1, sp
L0121  mov      x0, x22
L0122  mov      x2, x20
L0123  mov      x3, x21
L0124  mov      x4, x23
L0125  mov      x7, xzr
L0126  stp      q0, q2, [sp]
L0127  str      q1, [sp, #0x20]
L0128  str      x9, [sp, #0x30]
L0129  bl       BulletMgr::CreateShootPointBullet
L0130  cbz      x0, L0168
L0131  adrp     x8, ext_00332
L0132  ldr      x8, [x8, #0x330]
L0133  mov      x20, x0
L0134  adrp     x21, ext_00332
L0135  ldr      x0, [x8]
L0136  ldr      x21, [x21, #0x340]
L0137  bl       ext_00004
L0138  ldr      x2, [x21]
L0139  mov      x1, x19
L0140  mov      x3, xzr
L0141  mov      x21, x0
L0142  bl       ext_00028
L0143  str      x21, [x20, #0xe0]
L0144  ldr      x0, [x19, #0x68]
L0145  cbz      x0, L0175
L0146  adrp     x9, ext_00332
L0147  ldr      x9, [x9, #0x338]
L0148  ldr      w10, [x0, #0x1c]
L0149  ldr      x8, [x0, #0x10]
L0150  ldr      x9, [x9]
L0151  add      w10, w10, #1
L0152  str      w10, [x0, #0x1c]
L0153  cbz      x8, L0175
L0154  ldrsw    x10, [x0, #0x18]
L0155  ldr      w11, [x8, #0x18]
L0156  cmp      w10, w11
L0157  b.hs     L0163
L0158  add      w9, w10, #1
L0159  add      x8, x8, x10, lsl #3
L0160  str      w9, [x0, #0x18]
L0161  str      x20, [x8, #0x20]
L0162  b        L0168
L0163  ldr      x8, [x9, #0x20]
L0164  mov      x1, x20
L0165  ldr      x8, [x8, #0xc0]
L0166  ldr      x2, [x8, #0x70]
L0167  bl       ext_00075
L0168  ldp      x19, x30, [sp, #0x100]
L0169  ldp      x21, x20, [sp, #0xf0]
L0170  ldp      x23, x22, [sp, #0xe0]
L0171  ldp      x25, x24, [sp, #0xd0]
L0172  ldr      x28, [sp, #0xc0]
L0173  add      sp, sp, #0x110
L0174  ret
L0175  bl       ext_00011

; 100178  SkillRepeatShootPointHandle::GetShareShootPointLimit()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  ldrb     w8, [x20, #0x41]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00332
L0010  ldr      x0, [x0, #0x328]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0x41]
L0014  ldr      x8, [x19, #0x60]
L0015  cbz      x8, L0047
L0016  ldr      x8, [x8, #0xc0]
L0017  cbz      x8, L0047
L0018  adrp     x21, ext_00001
L0019  ldr      x21, [x21, #0x698]
L0020  ldr      x20, [x8, #0x88]
L0021  ldr      x0, [x21]
L0022  ldr      w9, [x0, #0xe0]
L0023  cbnz     w9, L0026
L0024  bl       ext_00016
L0025  ldr      x0, [x21]
L0026  ldr      x8, [x0, #0xb8]
L0027  mov      x0, x20
L0028  mov      x2, xzr
L0029  ldr      x1, [x8, #0x68]
L0030  bl       FP::op_GreaterThanOrEqual
L0031  tbz      w0, #0, L0043
L0032  ldr      x8, [x19, #0x60]
L0033  cbz      x8, L0047
L0034  ldr      x8, [x8, #0xc0]
L0035  cbz      x8, L0047
L0036  ldr      x0, [x19, #0x18]
L0037  cbz      x0, L0047
L0038  ldr      x1, [x8, #0x88]
L0039  ldp      x19, x30, [sp, #0x10]
L0040  mov      x2, xzr
L0041  ldp      x21, x20, [sp], #0x20
L0042  b        SkillRepeatPlayData::TryGetOrCreateShareLimit
L0043  ldp      x19, x30, [sp, #0x10]
L0044  mov      x0, xzr
L0045  ldp      x21, x20, [sp], #0x20
L0046  ret
L0047  bl       ext_00011

; 100179  SkillRepeatShootPointHandle::OnFinishSkill()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  ldrb     w8, [x20, #0x42]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00332
L0007  ldr      x0, [x0, #0x350]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00332
L0010  ldr      x0, [x0, #0x358]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0x42]
L0014  ldr      x0, [x19, #0x68]
L0015  cbz      x0, L0031
L0016  adrp     x21, ext_00332
L0017  ldr      x21, [x21, #0x358]
L0018  mov      w20, wzr
L0019  ldr      w8, [x0, #0x18]
L0020  cmp      w20, w8
L0021  b.ge     L0032
L0022  ldr      x2, [x21]
L0023  mov      w1, w20
L0024  bl       ext_00039
L0025  cbz      x0, L0031
L0026  mov      x1, xzr
L0027  bl       ShootPointBullet::OnFinishSkill
L0028  ldr      x0, [x19, #0x68]
L0029  add      w20, w20, #1
L0030  cbnz     x0, L0019
L0031  bl       ext_00011
L0032  ldp      x19, x30, [sp, #0x10]
L0033  ldp      x21, x20, [sp], #0x20
L0034  ret

; 100180  SkillRepeatShootPointHandle::OnBulletDestory(shootPointBullet)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00336
L0003  ldrb     w8, [x21, #0x43]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00332
L0008  ldr      x0, [x0, #0x360]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00332
L0011  ldr      x0, [x0, #0x368]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0x43]
L0015  ldr      x0, [x20, #0x68]
L0016  cbz      x0, L0035
L0017  adrp     x8, ext_00332
L0018  ldr      x8, [x8, #0x360]
L0019  mov      x1, x19
L0020  ldr      x2, [x8]
L0021  bl       ext_00072
L0022  tbz      w0, #0, L0032
L0023  ldr      x0, [x20, #0x68]
L0024  cbz      x0, L0035
L0025  adrp     x8, ext_00332
L0026  ldr      x8, [x8, #0x368]
L0027  mov      x1, x19
L0028  ldp      x19, x30, [sp, #0x10]
L0029  ldr      x2, [x8]
L0030  ldp      x21, x20, [sp], #0x20
L0031  b        ext_00115
L0032  ldp      x19, x30, [sp, #0x10]
L0033  ldp      x21, x20, [sp], #0x20
L0034  ret
L0035  bl       ext_00011
