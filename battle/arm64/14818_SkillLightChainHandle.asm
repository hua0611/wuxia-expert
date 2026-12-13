; 99941  SkillLightChainHandle::.ctor(elemData)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00241
L0005  ldrb     w8, [x21, #0xfc1]
L0006  ldr      x22, [x22, #0xf98]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00241
L0011  ldr      x0, [x0, #0xf98]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0xfc1]
L0015  ldr      x2, [x22]
L0016  mov      x0, x20
L0017  mov      x1, x19
L0018  ldp      x19, x30, [sp, #0x20]
L0019  ldp      x21, x20, [sp, #0x10]
L0020  ldr      x22, [sp], #0x30
L0021  b        ext_00329

; 99942  SkillLightChainHandle::OnInit()
L0000  str      wzr, [x0, #0x48]
L0001  ret

; 99943  SkillLightChainHandle::CheckElementConfig(errField)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xfc2]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00241
L0007  ldr      x0, [x0, #0xfa0]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0xfa8]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xfc2]
L0014  ldr      x8, [x19, #0x40]
L0015  cbz      x8, L0029
L0016  ldr      x8, [x8, #0x58]
L0017  cbz      x8, L0029
L0018  ldr      x8, [x8, #0x20]
L0019  cbz      x8, L0029
L0020  adrp     x9, ext_00241
L0021  ldr      x9, [x9, #0xfa8]
L0022  ldr      w8, [x8, #0x10]
L0023  ldp      x19, x30, [sp, #0x10]
L0024  ldr      x9, [x9]
L0025  cmp      w8, #0
L0026  csel     x0, xzr, x9, eq
L0027  ldr      x20, [sp], #0x20
L0028  ret
L0029  bl       ext_00011

; 99944  SkillLightChainHandle::OnStart(playData, eventType)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xfc3]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_00023
L0009  ldr      x0, [x0, #0xb28]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0xfb0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0xfa0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00241
L0018  ldr      x0, [x0, #0xfb8]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x21, #0xfc3]
L0022  ldp      x2, x3, [x19, #0x28]
L0023  mov      x0, x19
L0024  mov      x1, x20
L0025  bl       SkillLightChainHandle::CreateBulletInst
L0026  ldr      x8, [x19, #0x40]
L0027  cbz      x8, L0067
L0028  ldr      x8, [x8, #0x58]
L0029  cbz      x8, L0067
L0030  ldr      w9, [x8, #0x28]
L0031  cmp      w9, #1
L0032  b.lt     L0063
L0033  ldr      x9, [x19, #0x18]
L0034  cbz      x9, L0067
L0035  ldr      x9, [x9, #0x10]
L0036  cbz      x9, L0067
L0037  adrp     x10, ext_00023
L0038  ldr      x10, [x10, #0xb28]
L0039  adrp     x22, ext_00241
L0040  ldr      x21, [x9, #0x58]
L0041  ldr      x20, [x8, #0x30]
L0042  ldr      x0, [x10]
L0043  ldr      x22, [x22, #0xfb0]
L0044  bl       ext_00004
L0045  ldr      x2, [x22]
L0046  mov      x1, x19
L0047  mov      x3, xzr
L0048  mov      x22, x0
L0049  bl       ext_00024
L0050  cbz      x21, L0067
L0051  adrp     x8, ext_00241
L0052  ldr      x8, [x8, #0xfb8]
L0053  add      x1, x19, #0x50
L0054  mov      x0, x21
L0055  mov      x3, x20
L0056  ldr      x2, [x8]
L0057  ldp      x19, x30, [sp, #0x20]
L0058  ldp      x21, x20, [sp, #0x10]
L0059  mov      x4, x22
L0060  mov      x5, xzr
L0061  ldr      x22, [sp], #0x30
L0062  b        FTimerMgr::CreateLoopTimer
L0063  ldp      x19, x30, [sp, #0x20]
L0064  ldp      x21, x20, [sp, #0x10]
L0065  ldr      x22, [sp], #0x30
L0066  ret
L0067  bl       ext_00011

; 99945  SkillLightChainHandle::FireForFullSeq()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xfc4]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00241
L0007  ldr      x0, [x0, #0xfa0]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xfc4]
L0011  ldp      x3, x1, [x19, #0x30]
L0012  ldr      x2, [x19, #0x28]
L0013  mov      x0, x19
L0014  bl       SkillLightChainHandle::CreateBulletInst
L0015  ldr      w8, [x19, #0x48]
L0016  ldr      x9, [x19, #0x40]
L0017  add      w8, w8, #1
L0018  str      w8, [x19, #0x48]
L0019  cbz      x9, L0032
L0020  ldr      x9, [x9, #0x58]
L0021  cbz      x9, L0032
L0022  ldr      w9, [x9, #0x28]
L0023  cmp      w8, w9
L0024  b.ge     L0028
L0025  ldp      x19, x30, [sp, #0x10]
L0026  ldr      x20, [sp], #0x20
L0027  ret
L0028  mov      x0, x19
L0029  ldp      x19, x30, [sp, #0x10]
L0030  ldr      x20, [sp], #0x20
L0031  b        SkillLightChainHandle::DestroySeqTimer
L0032  bl       ext_00011

; 99946  SkillLightChainHandle::OnStop()
L0000  b        SkillLightChainHandle::DestroySeqTimer

; 99947  SkillLightChainHandle::OnDestroy()
L0000  b        SkillLightChainHandle::DestroySeqTimer

; 99948  SkillLightChainHandle::DestroySeqTimer()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x18]
L0002  cbz      x8, L0012
L0003  ldr      x8, [x8, #0x10]
L0004  cbz      x8, L0012
L0005  ldr      x8, [x8, #0x58]
L0006  cbz      x8, L0012
L0007  add      x1, x0, #0x50
L0008  mov      x0, x8
L0009  mov      x2, xzr
L0010  ldr      x30, [sp], #0x10
L0011  b        FTimerMgr::DestroyTimer
L0012  bl       ext_00011

; 99949  SkillLightChainHandle::CreateBulletInst(playData, damageAttr, damageRate)
L0000  sub      sp, sp, #0xb0
L0001  stp      x27, x26, [sp, #0x60]
L0002  stp      x25, x24, [sp, #0x70]
L0003  stp      x23, x22, [sp, #0x80]
L0004  stp      x21, x20, [sp, #0x90]
L0005  stp      x19, x30, [sp, #0xa0]
L0006  adrp     x22, ext_00000
L0007  ldrb     w8, [x22, #0xfc5]
L0008  mov      x19, x3
L0009  mov      x20, x2
L0010  mov      x23, x1
L0011  mov      x21, x0
L0012  tbnz     w8, #0, L0024
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0xd68]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00241
L0017  ldr      x0, [x0, #0xfa0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0x688]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x22, #0xfc5]
L0024  ldr      x8, [x21, #0x40]
L0025  cbz      x8, L0088
L0026  ldr      x8, [x8, #0x58]
L0027  cbz      x8, L0088
L0028  ldr      x8, [x8, #0x20]
L0029  cbz      x8, L0088
L0030  ldr      w8, [x8, #0x38]
L0031  cbnz     w8, L0037
L0032  cbz      x23, L0088
L0033  ldr      x0, [x23, #0x20]
L0034  mov      x1, xzr
L0035  bl       ActorEntityHelper::IsDied
L0036  tbnz     w0, #0, L0081
L0037  ldr      x22, [x21, #0x18]
L0038  cbz      x22, L0088
L0039  cbz      x23, L0088
L0040  adrp     x27, ext_00001
L0041  ldr      x27, [x27, #0x688]
L0042  ldr      x24, [x22, #0x10]
L0043  ldr      w25, [x21, #0x20]
L0044  ldr      x26, [x21, #0x40]
L0045  ldr      x0, [x27]
L0046  ldr      x23, [x23, #0x20]
L0047  ldr      w8, [x0, #0xe0]
L0048  cbnz     w8, L0051
L0049  bl       ext_00016
L0050  ldr      x0, [x27]
L0051  ldr      x8, [x0, #0xb8]
L0052  ldr      x9, [x8, #0x48]
L0053  ldur     q0, [x8, #0x38]
L0054  str      x9, [sp, #0x50]
L0055  str      q0, [sp, #0x40]
L0056  ldr      x8, [x21, #0x38]
L0057  cbz      x8, L0088
L0058  adrp     x9, ext_00241
L0059  ldr      x9, [x9, #0xd68]
L0060  ldr      w21, [x8, #0x10]
L0061  ldr      x0, [x9]
L0062  ldr      w9, [x0, #0xe0]
L0063  cbnz     w9, L0065
L0064  bl       ext_00016
L0065  ldr      q0, [sp, #0x40]
L0066  ldr      x8, [sp, #0x50]
L0067  add      x7, sp, #0x20
L0068  mov      x0, x24
L0069  mov      w1, w25
L0070  mov      x2, x26
L0071  mov      x3, x20
L0072  mov      x4, x19
L0073  mov      x5, x22
L0074  mov      x6, x23
L0075  str      q0, [sp, #0x20]
L0076  str      x8, [sp, #0x30]
L0077  str      w21, [sp, #0x10]
L0078  strb     wzr, [sp, #8]
L0079  str      xzr, [sp]
L0080  bl       SkillLightChainHandle::CreateBullet
L0081  ldp      x19, x30, [sp, #0xa0]
L0082  ldp      x21, x20, [sp, #0x90]
L0083  ldp      x23, x22, [sp, #0x80]
L0084  ldp      x25, x24, [sp, #0x70]
L0085  ldp      x27, x26, [sp, #0x60]
L0086  add      sp, sp, #0xb0
L0087  ret
L0088  bl       ext_00011

; 99950  SkillLightChainHandle::CreateBullet(context, skillId, elemData, damageAttr, damageRate, casterActor, target, hitPosition, ignorActor, isMustProfoundMeaning, skillGid)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  sub      sp, sp, #0x240
L0007  adrp     x19, ext_00000
L0008  ldrb     w8, [x19, #0xfc6]
L0009  mov      x21, x7
L0010  mov      x27, x6
L0011  mov      x24, x5
L0012  mov      x23, x4
L0013  mov      x25, x3
L0014  mov      x29, x2
L0015  mov      w26, w1
L0016  mov      x20, x0
L0017  add      x28, sp, #0x138
L0018  tbnz     w8, #0, L0042
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xf60]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0xf68]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00001
L0026  ldr      x0, [x0, #0xf80]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00001
L0029  ldr      x0, [x0, #0x698]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00241
L0032  ldr      x0, [x0, #0x828]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00241
L0035  ldr      x0, [x0, #0xd68]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00001
L0038  ldr      x0, [x0, #0x688]
L0039  bl       ext_00002
L0040  mov      w8, #1
L0041  strb     w8, [x19, #0xfc6]
L0042  movi     v0.2d, #0000000000000000
L0043  str      xzr, [sp, #0x230]
L0044  str      wzr, [sp, #0x1d8]
L0045  stp      q0, q0, [sp, #0x210]
L0046  stp      q0, q0, [sp, #0x1f0]
L0047  str      q0, [sp, #0x1e0]
L0048  stur     wzr, [x28, #0xa3]
L0049  cbz      x20, L0373
L0050  ldr      x0, [x20, #0x70]
L0051  cbz      x0, L0373
L0052  ldr      w5, [sp, #0x2b0]
L0053  add      x8, sp, #0x160
L0054  mov      x1, x24
L0055  mov      w2, w26
L0056  mov      x3, x25
L0057  mov      x4, x23
L0058  mov      x6, xzr
L0059  bl       BulletMgr::CreateBaseParam
L0060  ldp      q1, q0, [sp, #0x160]
L0061  ldr      q2, [sp, #0x180]
L0062  ldr      x8, [sp, #0x190]
L0063  stp      q1, q0, [sp, #0x200]
L0064  str      q2, [sp, #0x220]
L0065  str      x8, [sp, #0x230]
L0066  cbz      x29, L0373
L0067  ldr      x8, [x29, #0x58]
L0068  cbz      x8, L0373
L0069  ldr      x19, [x8, #0x20]
L0070  cbz      x19, L0373
L0071  ldr      w8, [x19, #0x3c]
L0072  ldrb     w9, [sp, #0x2a8]
L0073  cmp      w8, #1
L0074  and      w22, w9, #1
L0075  b.ne     L0127
L0076  ldr      w8, [x19, #0x38]
L0077  cmp      w8, #1
L0078  b.ne     L0127
L0079  str      w22, [sp, #0x34]
L0080  adrp     x22, ext_00241
L0081  ldr      x22, [x22, #0xd68]
L0082  ldr      x25, [x19, #0x48]
L0083  ldr      x0, [x22]
L0084  ldr      w8, [x0, #0xe0]
L0085  cbnz     w8, L0088
L0086  bl       ext_00016
L0087  ldr      x0, [x22]
L0088  ldr      x8, [x0, #0xb8]
L0089  ldr      x26, [x20, #0x40]
L0090  mov      x0, x24
L0091  mov      x1, xzr
L0092  ldr      x23, [x8]
L0093  bl       ActorEntityHelper::GetEnemySide
L0094  cbz      x26, L0373
L0095  mov      x3, x0
L0096  and      x2, x1, #0xffffffff
L0097  mov      x0, x26
L0098  mov      x1, x3
L0099  mov      x3, x23
L0100  mov      x4, xzr
L0101  str      x29, [sp, #0x38]
L0102  bl       ActorEntityMgr::GetAllActorsBySide
L0103  cbz      x23, L0373
L0104  adrp     x8, ext_00001
L0105  ldr      x8, [x8, #0xf80]
L0106  mov      x0, x23
L0107  ldr      x1, [x8]
L0108  bl       ext_00125
L0109  tbnz     w0, #0, L0175
L0110  adrp     x22, ext_00001
L0111  ldr      x22, [x22, #0x688]
L0112  ldr      x0, [x22]
L0113  ldr      w8, [x0, #0xe0]
L0114  cbnz     w8, L0117
L0115  bl       ext_00016
L0116  ldr      x0, [x22]
L0117  ldr      w8, [x19, #0x10]
L0118  cmp      w8, #2
L0119  b.eq     L0183
L0120  cmp      w8, #1
L0121  b.eq     L0186
L0122  cbnz     w8, L0190
L0123  cbz      x24, L0373
L0124  ldr      x9, [x24, #0x30]
L0125  cbnz     x9, L0191
L0126  b        L0373
L0127  add      x8, sp, #0x160
L0128  mov      x0, x29
L0129  mov      x1, xzr
L0130  bl       CreatLightChainBulletParam::CreateParam
L0131  ldr      x8, [sp, #0x160]
L0132  ldur     w9, [x28, #0x61]
L0133  ldr      w10, [sp, #0x19c]
L0134  ldr      q1, [sp, #0x200]
L0135  str      x8, [sp, #0x1e0]
L0136  str      w9, [sp, #0x1d8]
L0137  stur     w10, [x28, #0xa3]
L0138  ldr      q0, [x21]
L0139  ldr      x10, [x21, #0x10]
L0140  ldp      x8, x9, [sp, #0x188]
L0141  ldr      w11, [sp, #0x1d8]
L0142  stur     q0, [x28, #0xb0]
L0143  str      x10, [sp, #0x1f8]
L0144  ldr      x0, [x20, #0x70]
L0145  str      q1, [sp, #0x160]
L0146  ldp      q1, q0, [sp, #0x210]
L0147  ldr      x10, [sp, #0x230]
L0148  str      w11, [sp, #0x138]
L0149  stp      q1, q0, [sp, #0x170]
L0150  str      x10, [sp, #0x190]
L0151  ldp      q1, q0, [sp, #0x1e0]
L0152  ldur     w10, [x28, #0xa3]
L0153  stp      q1, q0, [sp, #0x140]
L0154  stur     w10, [x28, #3]
L0155  cbz      x0, L0373
L0156  ldp      q1, q0, [sp, #0x170]
L0157  ldp      q3, q2, [sp, #0x150]
L0158  ldr      q4, [sp, #0x140]
L0159  ldr      x10, [sp, #0x190]
L0160  stp      x27, x8, [sp, #0x60]
L0161  str      x9, [sp, #0x70]
L0162  ldur     w8, [x28, #3]
L0163  ldr      w9, [sp, #0x138]
L0164  add      x1, sp, #0x80
L0165  add      x2, sp, #0x40
L0166  mov      x3, xzr
L0167  stp      q2, q1, [sp, #0x80]
L0168  str      q0, [sp, #0xa0]
L0169  stp      q4, q3, [sp, #0x40]
L0170  strb     w22, [sp, #0x78]
L0171  str      x10, [sp, #0xb0]
L0172  str      w8, [sp, #0x7c]
L0173  stur     w9, [sp, #0x79]
L0174  bl       BulletMgr::CreateLightChainBullet
L0175  add      sp, sp, #0x240
L0176  ldp      x29, x30, [sp, #0x50]
L0177  ldp      x20, x19, [sp, #0x40]
L0178  ldp      x22, x21, [sp, #0x30]
L0179  ldp      x24, x23, [sp, #0x20]
L0180  ldp      x26, x25, [sp, #0x10]
L0181  ldp      x28, x27, [sp], #0x60
L0182  ret
L0183  add      x9, x21, #0x10
L0184  mov      x8, x21
L0185  b        L0193
L0186  cbz      x27, L0373
L0187  ldr      x9, [x27, #0x30]
L0188  cbnz     x9, L0191
L0189  b        L0373
L0190  ldr      x9, [x0, #0xb8]
L0191  add      x8, x9, #0x38
L0192  add      x9, x9, #0x48
L0193  adrp     x22, ext_00241
L0194  ldr      x22, [x22, #0x828]
L0195  ldr      x8, [x8]
L0196  ldr      x9, [x9]
L0197  adrp     x24, ext_00001
L0198  ldr      x0, [x22]
L0199  str      x8, [sp, #0x28]
L0200  str      x9, [sp, #0x20]
L0201  ldr      w8, [x0, #0xe0]
L0202  ldr      x24, [x24, #0x698]
L0203  cbnz     w8, L0206
L0204  bl       ext_00016
L0205  ldr      x0, [x22]
L0206  ldr      x8, [x0, #0xb8]
L0207  ldr      x0, [x24]
L0208  ldr      w9, [x19, #0x40]
L0209  ldr      x8, [x8]
L0210  str      w9, [sp, #0x30]
L0211  str      x8, [sp, #0x18]
L0212  ldr      w8, [x0, #0xe0]
L0213  cbnz     w8, L0215
L0214  bl       ext_00016
L0215  mov      w0, wzr
L0216  mov      x1, xzr
L0217  bl       FP::op_Implicit
L0218  mov      x1, x0
L0219  mov      x0, x25
L0220  mov      x2, xzr
L0221  bl       FP::op_GreaterThan
L0222  ldr      x8, [x24]
L0223  mov      w26, w0
L0224  ldr      w9, [x8, #0xe0]
L0225  cbnz     w9, L0228
L0226  mov      x0, x8
L0227  bl       ext_00016
L0228  ldr      x24, [sp, #0x2a0]
L0229  tbz      w26, #0, L0235
L0230  mov      x0, x25
L0231  mov      x1, x25
L0232  mov      x2, xzr
L0233  bl       FP::op_Multiply
L0234  b        L0238
L0235  mov      w0, #-1
L0236  mov      x1, xzr
L0237  bl       FP::op_Implicit
L0238  add      x8, sp, #0x160
L0239  add      x9, sp, #0x1e0
L0240  add      x10, sp, #0xc0
L0241  mov      x25, x0
L0242  str      wzr, [sp, #0x14]
L0243  add      x29, x8, #0x39
L0244  orr      x19, x9, #8
L0245  add      x22, x10, #0x39
L0246  adrp     x8, ext_00001
L0247  ldr      x8, [x8, #0xf60]
L0248  mov      x0, x23
L0249  ldr      x1, [x8]
L0250  bl       ext_00122
L0251  tbz      w0, #0, L0175
L0252  ldr      x26, [x23, #0x20]
L0253  mov      x1, x24
L0254  mov      x2, xzr
L0255  mov      x0, x26
L0256  bl       ActorEntity::op_Equality
L0257  tbnz     w0, #0, L0246
L0258  adrp     x8, ext_00001
L0259  ldr      x8, [x8, #0x698]
L0260  ldr      x0, [x8]
L0261  ldr      w8, [x0, #0xe0]
L0262  cbnz     w8, L0264
L0263  bl       ext_00016
L0264  mov      w0, wzr
L0265  mov      x1, xzr
L0266  bl       FP::op_Implicit
L0267  mov      x1, x0
L0268  mov      x0, x25
L0269  mov      x2, xzr
L0270  bl       FP::op_GreaterThan
L0271  tbz      w0, #0, L0314
L0272  cbz      x26, L0373
L0273  ldr      x8, [x26, #0x30]
L0274  cbz      x8, L0373
L0275  ldr      x9, [x8, #0x48]
L0276  ldur     q0, [x8, #0x38]
L0277  adrp     x8, ext_00001
L0278  ldr      x8, [x8, #0x688]
L0279  str      x9, [sp, #0x170]
L0280  str      q0, [sp, #0x160]
L0281  mov      x28, x27
L0282  ldr      x0, [x8]
L0283  ldr      w8, [x0, #0xe0]
L0284  cbnz     w8, L0286
L0285  bl       ext_00016
L0286  ldp      x9, x8, [sp, #0x20]
L0287  ldr      q0, [sp, #0x160]
L0288  add      x0, sp, #0x1c0
L0289  add      x1, sp, #0x1a0
L0290  str      x8, [sp, #0x1c0]
L0291  ldr      x8, [sp, #0x170]
L0292  str      x9, [sp, #0x1d0]
L0293  ldr      x9, [sp, #0x18]
L0294  mov      x2, xzr
L0295  str      q0, [sp, #0x1a0]
L0296  str      x8, [sp, #0x1b0]
L0297  str      x9, [sp, #0x1c8]
L0298  bl       TSVector::DistanceSquare
L0299  adrp     x8, ext_00001
L0300  ldr      x8, [x8, #0x698]
L0301  mov      x27, x0
L0302  ldr      x8, [x8]
L0303  ldr      w9, [x8, #0xe0]
L0304  cbnz     w9, L0307
L0305  mov      x0, x8
L0306  bl       ext_00016
L0307  mov      x0, x27
L0308  mov      x1, x25
L0309  mov      x2, xzr
L0310  bl       FP::op_GreaterThan
L0311  mov      x27, x28
L0312  add      x28, sp, #0x138
L0313  tbnz     w0, #0, L0246
L0314  ldr      x0, [sp, #0x38]
L0315  add      x8, sp, #0x160
L0316  mov      x1, xzr
L0317  bl       CreatLightChainBulletParam::CreateParam
L0318  ldr      x8, [sp, #0x160]
L0319  ldur     w9, [x29, #3]
L0320  ldr      w10, [x29]
L0321  ldr      q1, [sp, #0x200]
L0322  str      x8, [sp, #0x1e0]
L0323  stur     w9, [x28, #0xa3]
L0324  str      w10, [sp, #0x1d8]
L0325  ldr      x9, [x21, #0x10]
L0326  ldr      q0, [x21]
L0327  ldr      x8, [sp, #0x190]
L0328  mov      w10, w10
L0329  str      x9, [x19, #0x10]
L0330  str      q0, [x19]
L0331  ldr      x0, [x20, #0x70]
L0332  str      q1, [sp, #0x160]
L0333  ldp      q1, q0, [sp, #0x210]
L0334  ldr      x9, [sp, #0x230]
L0335  str      w10, [sp, #0x138]
L0336  stp      q1, q0, [sp, #0x170]
L0337  str      x9, [sp, #0x190]
L0338  ldp      q1, q0, [sp, #0x1e0]
L0339  ldur     w9, [x28, #0xa3]
L0340  stp      q1, q0, [sp, #0x140]
L0341  stur     w9, [x28, #3]
L0342  cbz      x0, L0373
L0343  str      x8, [sp, #0xf0]
L0344  ldr      w8, [sp, #0x34]
L0345  ldp      q1, q0, [sp, #0x170]
L0346  ldp      q3, q2, [sp, #0x150]
L0347  ldr      q4, [sp, #0x140]
L0348  ldr      x9, [sp, #0x190]
L0349  strb     w8, [sp, #0xf8]
L0350  ldur     w8, [x28, #3]
L0351  ldr      w10, [sp, #0x138]
L0352  add      x1, sp, #0x100
L0353  add      x2, sp, #0xc0
L0354  mov      x3, xzr
L0355  stp      q2, q1, [sp, #0x100]
L0356  str      q0, [sp, #0x120]
L0357  stp      q4, q3, [sp, #0xc0]
L0358  stp      x27, x26, [sp, #0xe0]
L0359  str      x9, [sp, #0x130]
L0360  stur     w8, [x22, #3]
L0361  str      w10, [x22]
L0362  bl       BulletMgr::CreateLightChainBullet
L0363  ldr      w8, [sp, #0x30]
L0364  cmp      w8, #0
L0365  b.le     L0246
L0366  ldr      w9, [sp, #0x14]
L0367  ldr      w8, [sp, #0x30]
L0368  add      w9, w9, #1
L0369  cmp      w9, w8
L0370  str      w9, [sp, #0x14]
L0371  b.lt     L0246
L0372  b        L0175
L0373  bl       ext_00011

; 99951  SkillLightChainHandle::.cctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00001
L0005  adrp     x19, ext_00001
L0006  adrp     x20, ext_00241
L0007  ldrb     w8, [x21, #0xfc7]
L0008  ldr      x22, [x22, #0xfb0]
L0009  ldr      x19, [x19, #0xfb8]
L0010  ldr      x20, [x20, #0xd68]
L0011  tbnz     w8, #0, L0023
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xfb8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xfb0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00241
L0019  ldr      x0, [x0, #0xd68]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x21, #0xfc7]
L0023  ldr      x0, [x22]
L0024  bl       ext_00004
L0025  ldr      x1, [x19]
L0026  mov      x19, x0
L0027  bl       ext_00134
L0028  ldr      x8, [x20]
L0029  ldr      x8, [x8, #0xb8]
L0030  str      x19, [x8]
L0031  ldp      x19, x30, [sp, #0x20]
L0032  ldp      x21, x20, [sp, #0x10]
L0033  ldr      x22, [sp], #0x30
L0034  ret
