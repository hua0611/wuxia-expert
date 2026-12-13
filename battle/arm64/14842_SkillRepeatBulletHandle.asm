; 100080  SkillRepeatBulletHandle::CheckElementConfig(errField)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  ldrb     w8, [x20, #2]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00332
L0010  ldr      x0, [x0, #0x1a0]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00332
L0013  ldr      x0, [x0, #0x1a8]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #2]
L0017  ldr      x8, [x19, #0x60]
L0018  cbz      x8, L0060
L0019  ldr      x9, [x8, #0x48]
L0020  cbz      x9, L0060
L0021  ldr      w10, [x9, #0x10]
L0022  cmp      w10, #4
L0023  b.hi     L0056
L0024  mov      w11, #1
L0025  lsl      w10, w11, w10
L0026  mov      w11, #0x1a
L0027  tst      w10, w11
L0028  b.eq     L0056
L0029  ldr      x10, [x8, #0x68]
L0030  cbz      x10, L0060
L0031  ldr      w9, [x9, #0x14]
L0032  ldr      w10, [x10, #0x34]
L0033  cmp      w9, w10
L0034  b.ne     L0056
L0035  ldr      x8, [x8, #0x30]
L0036  cbz      x8, L0060
L0037  adrp     x21, ext_00001
L0038  ldr      x21, [x21, #0x698]
L0039  adrp     x20, ext_00332
L0040  ldr      x19, [x8, #0x10]
L0041  ldr      x0, [x21]
L0042  ldr      w9, [x0, #0xe0]
L0043  ldr      x20, [x20, #0x1a8]
L0044  cbnz     w9, L0047
L0045  bl       ext_00016
L0046  ldr      x0, [x21]
L0047  ldr      x8, [x0, #0xb8]
L0048  mov      x0, x19
L0049  mov      x2, xzr
L0050  ldr      x1, [x8, #0x30]
L0051  bl       FP::op_GreaterThan
L0052  ldr      x8, [x20]
L0053  tst      w0, #1
L0054  csel     x0, xzr, x8, ne
L0055  b        L0057
L0056  mov      x0, xzr
L0057  ldp      x19, x30, [sp, #0x10]
L0058  ldp      x21, x20, [sp], #0x20
L0059  ret
L0060  bl       ext_00011

; 100081  SkillRepeatBulletHandle::OnTriggerMustProfoundMeaning(isMustProfoundMeaning)
L0000  and      w8, w1, #1
L0001  strb     w8, [x0, #0x78]
L0002  ret

; 100082  SkillRepeatBulletHandle::.ctor(elemData)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00336
L0004  adrp     x22, ext_00001
L0005  ldrb     w8, [x21, #3]
L0006  ldr      x22, [x22, #0x698]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0021
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x7a8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00332
L0017  ldr      x0, [x0, #0x1b0]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x21, #3]
L0021  ldr      x0, [x22]
L0022  adrp     x21, ext_00001
L0023  adrp     x23, ext_00332
L0024  ldr      w8, [x0, #0xe0]
L0025  ldr      x21, [x21, #0x7a8]
L0026  ldr      x23, [x23, #0x1b0]
L0027  cbnz     w8, L0029
L0028  bl       ext_00016
L0029  mov      w0, wzr
L0030  mov      x1, xzr
L0031  bl       FP::op_Implicit
L0032  str      x0, [x20, #0x68]
L0033  ldr      x0, [x21]
L0034  bl       ext_00004
L0035  mov      x1, xzr
L0036  mov      x21, x0
L0037  bl       SkillElemBullet::.ctor
L0038  str      x21, [x20, #0x70]
L0039  ldr      x2, [x23]
L0040  mov      x0, x20
L0041  mov      x1, x19
L0042  bl       ext_00335
L0043  cbz      x19, L0075
L0044  ldr      x8, [x19, #0x60]
L0045  cbz      x8, L0075
L0046  ldr      x8, [x8, #0x70]
L0047  cbz      x8, L0075
L0048  ldr      x21, [x8, #0x88]
L0049  mov      w0, wzr
L0050  mov      x1, xzr
L0051  str      x21, [x20, #0x68]
L0052  bl       FP::op_Implicit
L0053  mov      x1, x0
L0054  mov      x0, x21
L0055  mov      x2, xzr
L0056  bl       FP::op_LessThanOrEqual
L0057  tbz      w0, #0, L0066
L0058  ldr      x0, [x22]
L0059  ldr      w8, [x0, #0xe0]
L0060  cbnz     w8, L0062
L0061  bl       ext_00016
L0062  mov      w0, #0x64
L0063  mov      x1, xzr
L0064  bl       FP::op_Implicit
L0065  str      x0, [x20, #0x68]
L0066  ldr      x0, [x20, #0x70]
L0067  cbz      x0, L0075
L0068  ldr      x8, [x0]
L0069  mov      x1, x19
L0070  ldp      x19, x30, [sp, #0x20]
L0071  ldp      x21, x20, [sp, #0x10]
L0072  ldp      x3, x2, [x8, #0x178]
L0073  ldp      x23, x22, [sp], #0x30
L0074  br       x3
L0075  bl       ext_00011

; 100083  SkillRepeatBulletHandle::FindNearEnemyDir(battleSide, centerPos, maxDistance, ignorActor, forward, type)
L0000  sub      sp, sp, #0x140
L0001  str      x28, [sp, #0xe0]
L0002  stp      x27, x26, [sp, #0xf0]
L0003  stp      x25, x24, [sp, #0x100]
L0004  stp      x23, x22, [sp, #0x110]
L0005  stp      x21, x20, [sp, #0x120]
L0006  stp      x19, x30, [sp, #0x130]
L0007  adrp     x27, ext_00336
L0008  ldrb     w8, [x27, #4]
L0009  mov      w20, w7
L0010  mov      x19, x6
L0011  mov      x22, x5
L0012  mov      x23, x4
L0013  mov      x21, x3
L0014  mov      x25, x2
L0015  mov      x24, x1
L0016  mov      x26, x0
L0017  tbnz     w8, #0, L0026
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x698]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0x688]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x27, #4]
L0026  ldr      x8, [x26, #0x10]
L0027  cbz      x8, L0111
L0028  ldr      x0, [x8, #0x40]
L0029  ldr      x8, [x21, #0x10]
L0030  ldr      q0, [x21]
L0031  str      x8, [sp, #0xd0]
L0032  str      q0, [sp, #0xc0]
L0033  cbz      x0, L0111
L0034  ldr      q0, [sp, #0xc0]
L0035  ldr      x8, [sp, #0xd0]
L0036  and      x3, x25, #0xffffffff
L0037  add      x1, sp, #0xa0
L0038  mov      w5, #1
L0039  mov      x2, x24
L0040  mov      x4, x23
L0041  mov      x6, x22
L0042  mov      w7, w20
L0043  str      q0, [sp, #0xa0]
L0044  str      x8, [sp, #0xb0]
L0045  str      xzr, [sp]
L0046  bl       ActorEntityMgr::FindNearActorBySide
L0047  mov      x1, xzr
L0048  mov      x2, xzr
L0049  mov      x20, x0
L0050  bl       ActorEntity::op_Inequality
L0051  mov      w8, w0
L0052  mov      x0, xzr
L0053  tbz      w8, #0, L0103
L0054  cbz      x20, L0111
L0055  adrp     x23, ext_00001
L0056  adrp     x22, ext_00001
L0057  ldr      x23, [x23, #0x688]
L0058  ldr      x22, [x22, #0x698]
L0059  add      x8, sp, #0x80
L0060  mov      x0, x20
L0061  mov      x1, xzr
L0062  bl       ActorEntity::get_Position
L0063  ldr      q0, [sp, #0x80]
L0064  ldr      x8, [sp, #0x90]
L0065  ldr      x0, [x23]
L0066  str      q0, [sp, #0xc0]
L0067  str      x8, [sp, #0xd0]
L0068  ldr      x8, [x21, #0x10]
L0069  ldr      q0, [x21]
L0070  str      x8, [sp, #0x90]
L0071  str      q0, [sp, #0x80]
L0072  ldr      w8, [x0, #0xe0]
L0073  cbnz     w8, L0075
L0074  bl       ext_00016
L0075  ldr      x8, [sp, #0xd0]
L0076  ldr      q0, [sp, #0xc0]
L0077  ldr      q1, [sp, #0x80]
L0078  ldr      x9, [sp, #0x90]
L0079  str      x8, [sp, #0x40]
L0080  add      x8, sp, #0x48
L0081  add      x0, sp, #0x30
L0082  add      x1, sp, #0x10
L0083  mov      x2, xzr
L0084  str      q0, [sp, #0x30]
L0085  str      q1, [sp, #0x10]
L0086  str      x9, [sp, #0x20]
L0087  bl       TSVector::op_Subtraction
L0088  ldr      x8, [sp, #0x58]
L0089  ldur     q0, [sp, #0x48]
L0090  str      x8, [sp, #0x70]
L0091  str      q0, [sp, #0x60]
L0092  str      x8, [x19, #0x10]
L0093  str      q0, [x19]
L0094  ldr      x0, [x22]
L0095  ldr      w8, [x0, #0xe0]
L0096  cbnz     w8, L0098
L0097  bl       ext_00016
L0098  mov      w0, wzr
L0099  mov      x1, xzr
L0100  bl       FP::op_Implicit
L0101  str      x0, [x19, #8]
L0102  mov      x0, x20
L0103  ldp      x19, x30, [sp, #0x130]
L0104  ldp      x21, x20, [sp, #0x120]
L0105  ldp      x23, x22, [sp, #0x110]
L0106  ldp      x25, x24, [sp, #0x100]
L0107  ldp      x27, x26, [sp, #0xf0]
L0108  ldr      x28, [sp, #0xe0]
L0109  add      sp, sp, #0x140
L0110  ret
L0111  bl       ext_00011

; 100084  SkillRepeatBulletHandle::OnHitScene(caster, triggerData, skillGid)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  sub      sp, sp, #0x610
L0007  mrs      x24, tpidr_el0
L0008  ldr      x8, [x24, #0x28]
L0009  adrp     x20, ext_00336
L0010  mov      w27, w3
L0011  mov      x23, x2
L0012  str      x8, [sp, #0x608]
L0013  ldrb     w8, [x20, #5]
L0014  mov      x21, x1
L0015  mov      x19, x0
L0016  add      x25, sp, #0x5f0
L0017  add      x26, sp, #0x4b8
L0018  tbnz     w8, #0, L0051
L0019  adrp     x0, ext_00023
L0020  ldr      x0, [x0, #0x498]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0x698]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00001
L0026  ldr      x0, [x0, #0x9c8]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00241
L0029  ldr      x0, [x0, #0x828]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00018
L0032  ldr      x0, [x0, #0xb58]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00241
L0035  ldr      x0, [x0, #0xb40]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00001
L0038  ldr      x0, [x0, #0x688]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00137
L0041  ldr      x0, [x0, #0x148]
L0042  bl       ext_00002
L0043  adrp     x0, ext_00001
L0044  ldr      x0, [x0, #0xf08]
L0045  bl       ext_00002
L0046  adrp     x0, ext_00332
L0047  ldr      x0, [x0, #0x1b8]
L0048  bl       ext_00002
L0049  mov      w8, #1
L0050  strb     w8, [x20, #5]
L0051  movi     v0.2d, #0000000000000000
L0052  mov      x0, x21
L0053  mov      x1, xzr
L0054  mov      x2, xzr
L0055  str      xzr, [sp, #0x5e0]
L0056  str      xzr, [sp, #0x5d8]
L0057  str      xzr, [sp, #0x5d0]
L0058  str      xzr, [sp, #0x5c0]
L0059  str      xzr, [sp, #0x5b8]
L0060  str      xzr, [sp, #0x5b0]
L0061  str      xzr, [sp, #0x5a0]
L0062  str      wzr, [sp, #0x568]
L0063  stur     wzr, [x26, #0xb3]
L0064  str      xzr, [sp, #0x550]
L0065  str      xzr, [sp, #0x560]
L0066  str      xzr, [sp, #0x558]
L0067  str      xzr, [sp, #0x5f8]
L0068  str      xzr, [sp, #0x5f0]
L0069  stur     xzr, [x25, #0xf]
L0070  str      xzr, [sp, #0x540]
L0071  str      xzr, [sp, #0x538]
L0072  str      xzr, [sp, #0x530]
L0073  str      xzr, [sp, #0x520]
L0074  str      xzr, [sp, #0x518]
L0075  str      xzr, [sp, #0x510]
L0076  str      xzr, [sp, #0x500]
L0077  str      xzr, [sp, #0x4f8]
L0078  str      q0, [sp, #0x570]
L0079  str      q0, [sp, #0x590]
L0080  str      q0, [sp, #0x580]
L0081  str      xzr, [sp, #0x4f0]
L0082  bl       ActorEntity::op_Equality
L0083  tbnz     w0, #0, L0714
L0084  ldr      x8, [x19, #0x70]
L0085  cbz      x8, L0726
L0086  ldr      x8, [x8, #0x60]
L0087  cbz      x8, L0726
L0088  ldr      x28, [x8, #0x70]
L0089  cbz      x28, L0726
L0090  adrp     x29, ext_00001
L0091  ldr      w8, [x28, #0x10]
L0092  ldr      x29, [x29, #0x688]
L0093  cbz      w8, L0172
L0094  cmp      w8, #3
L0095  b.eq     L0138
L0096  cmp      w8, #2
L0097  b.ne     L0229
L0098  cbz      x23, L0726
L0099  ldr      x8, [x23, #0x28]
L0100  ldur     q0, [x23, #0x18]
L0101  ldr      x0, [x29]
L0102  str      x8, [sp, #0xe0]
L0103  str      q0, [sp, #0xd0]
L0104  ldr      x8, [x23, #0x40]
L0105  ldr      q0, [x23, #0x30]
L0106  str      x8, [sp, #0x4e0]
L0107  str      q0, [sp, #0x4d0]
L0108  ldr      w8, [x0, #0xe0]
L0109  ldr      x22, [x28, #0x30]
L0110  cbnz     w8, L0112
L0111  bl       ext_00016
L0112  ldr      x8, [sp, #0x4e0]
L0113  ldr      q0, [sp, #0x4d0]
L0114  add      x0, sp, #0x4a0
L0115  mov      x1, x22
L0116  str      x8, [sp, #0x4b0]
L0117  add      x8, sp, #0x4b8
L0118  mov      x2, xzr
L0119  str      q0, [sp, #0x4a0]
L0120  bl       TSVector::op_Multiply
L0121  ldr      x8, [sp, #0x4c8]
L0122  ldr      q0, [x26]
L0123  ldr      q1, [sp, #0xd0]
L0124  ldr      x9, [sp, #0xe0]
L0125  str      x8, [sp, #0x470]
L0126  add      x8, sp, #0x4b8
L0127  add      x0, sp, #0x480
L0128  add      x1, sp, #0x460
L0129  mov      x2, xzr
L0130  add      x20, sp, #0x4b8
L0131  str      q0, [sp, #0x460]
L0132  str      q1, [sp, #0x480]
L0133  str      x9, [sp, #0x490]
L0134  bl       TSVector::op_Addition
L0135  mov      w8, #1
L0136  str      w8, [sp, #0x1c]
L0137  b        L0166
L0138  cbz      x23, L0726
L0139  ldr      x8, [x23, #0x28]
L0140  ldur     q0, [x23, #0x18]
L0141  ldr      x0, [x29]
L0142  str      x8, [sp, #0xe0]
L0143  str      q0, [sp, #0xd0]
L0144  ldr      x8, [x28, #0x28]
L0145  ldur     q0, [x28, #0x18]
L0146  str      x8, [sp, #0x4e0]
L0147  str      q0, [sp, #0x4d0]
L0148  ldr      w8, [x0, #0xe0]
L0149  cbnz     w8, L0151
L0150  bl       ext_00016
L0151  ldr      x8, [sp, #0xe0]
L0152  ldr      q0, [sp, #0xd0]
L0153  ldr      q1, [sp, #0x4d0]
L0154  ldr      x9, [sp, #0x4e0]
L0155  str      x8, [sp, #0x430]
L0156  add      x8, sp, #0x4b8
L0157  add      x0, sp, #0x420
L0158  add      x1, sp, #0x400
L0159  mov      x2, xzr
L0160  add      x20, sp, #0x4b8
L0161  str      q0, [sp, #0x420]
L0162  str      q1, [sp, #0x400]
L0163  str      x9, [sp, #0x410]
L0164  bl       TSVector::op_Addition
L0165  str      wzr, [sp, #0x1c]
L0166  ldr      x8, [x20, #0x10]
L0167  ldr      q0, [x20]
L0168  str      wzr, [sp, #0x20]
L0169  str      x8, [sp, #0x5e0]
L0170  str      q0, [sp, #0x5d0]
L0171  b        L0197
L0172  cbz      x21, L0726
L0173  ldr      x0, [x21, #0xb0]
L0174  ldr      x8, [x28, #0x28]
L0175  ldur     q0, [x28, #0x18]
L0176  ldr      w1, [x28, #0x14]
L0177  str      x8, [sp, #0xe0]
L0178  str      q0, [sp, #0xd0]
L0179  cbz      x0, L0726
L0180  ldr      x8, [sp, #0xe0]
L0181  ldr      q0, [sp, #0xd0]
L0182  ldrb     w3, [x28, #0x80]
L0183  add      x2, sp, #0x440
L0184  str      x8, [sp, #0x450]
L0185  add      x8, sp, #0x4d0
L0186  mov      w4, wzr
L0187  mov      x5, xzr
L0188  str      q0, [sp, #0x440]
L0189  bl       EntityDummyPoint::GetDummyPosition
L0190  ldr      q0, [sp, #0x4d0]
L0191  ldr      x8, [sp, #0x4e0]
L0192  str      q0, [sp, #0x5d0]
L0193  str      x8, [sp, #0x5e0]
L0194  cbz      x23, L0726
L0195  mov      w8, #1
L0196  stp      wzr, w8, [sp, #0x1c]
L0197  ldr      x8, [x23, #0x40]
L0198  ldr      q0, [x23, #0x30]
L0199  ldr      x0, [x29]
L0200  str      w27, [sp, #0x24]
L0201  str      x8, [sp, #0x5c0]
L0202  str      q0, [sp, #0x5b0]
L0203  ldr      w8, [x0, #0xe0]
L0204  cbnz     w8, L0207
L0205  bl       ext_00016
L0206  ldr      x0, [x29]
L0207  ldr      x9, [x0, #0xb8]
L0208  ldr      w8, [x28, #0x38]
L0209  mov      w27, wzr
L0210  mov      x22, xzr
L0211  ldr      x10, [x9, #0x38]
L0212  cmp      w8, #6
L0213  str      x10, [sp, #0x38]
L0214  ldp      x10, x9, [x9, #0x40]
L0215  stp      x10, x9, [sp, #0x28]
L0216  b.hi     L0572
L0217  adrp     x9, ext_00114
L0218  adrp     x29, ext_00001
L0219  add      x9, x9, #0xd52
L0220  adrp     x20, ext_00001
L0221  ldr      x29, [x29, #0xf08]
L0222  adr      x10, L0227
L0223  ldrh     w11, [x9, x8, lsl #1]
L0224  add      x10, x10, x11, lsl #2
L0225  ldr      x20, [x20, #0x9c8]
L0226  br       x10
L0227  cbnz     x21, L0331
L0228  b        L0726
L0229  adrp     x8, ext_00018
L0230  ldr      x8, [x8, #0xb58]
L0231  adrp     x21, ext_00241
L0232  mov      w1, #2
L0233  ldr      x0, [x8]
L0234  ldr      x21, [x21, #0xb40]
L0235  bl       ext_00007
L0236  mov      x20, x0
L0237  ldr      w8, [x28, #0x10]
L0238  ldr      x0, [x21]
L0239  add      x1, sp, #0xd0
L0240  str      w8, [sp, #0xd0]
L0241  bl       ext_00040
L0242  cbz      x20, L0726
L0243  mov      x21, x0
L0244  cbz      x0, L0250
L0245  ldr      x8, [x20]
L0246  mov      x0, x21
L0247  ldr      x1, [x8, #0x40]
L0248  bl       ext_00019
L0249  cbz      x0, L0729
L0250  ldr      w8, [x20, #0x18]
L0251  cbz      w8, L0728
L0252  adrp     x8, ext_00137
L0253  ldr      x8, [x8, #0x148]
L0254  str      x21, [x20, #0x20]
L0255  ldr      w9, [x19, #0x28]
L0256  add      x1, sp, #0x4d0
L0257  ldr      x0, [x8]
L0258  str      w9, [sp, #0x4d0]
L0259  bl       ext_00040
L0260  mov      x19, x0
L0261  cbz      x0, L0267
L0262  ldr      x8, [x20]
L0263  mov      x0, x19
L0264  ldr      x1, [x8, #0x40]
L0265  bl       ext_00019
L0266  cbz      x0, L0729
L0267  ldr      w8, [x20, #0x18]
L0268  cmp      w8, #1
L0269  b.ls     L0728
L0270  adrp     x8, ext_00023
L0271  ldr      x8, [x8, #0x498]
L0272  str      x19, [x20, #0x28]
L0273  adrp     x19, ext_00332
L0274  ldr      x0, [x8]
L0275  ldr      w8, [x0, #0xe0]
L0276  ldr      x19, [x19, #0x1b8]
L0277  cbnz     w8, L0279
L0278  bl       ext_00016
L0279  ldr      x0, [x19]
L0280  mov      x1, x20
L0281  mov      x2, xzr
L0282  bl       ext_00070
L0283  b        L0714
L0284  ldr      x8, [x23, #0x58]
L0285  ldur     q0, [x23, #0x48]
L0286  add      x9, x23, #0x30
L0287  str      x8, [sp, #0xe0]
L0288  str      q0, [sp, #0xd0]
L0289  ldr      x8, [x9, #0x10]
L0290  ldr      q0, [x9]
L0291  str      x8, [sp, #0x4e0]
L0292  str      q0, [sp, #0x4d0]
L0293  ldr      w8, [x0, #0xe0]
L0294  cbnz     w8, L0296
L0295  bl       ext_00016
L0296  ldr      x8, [sp, #0xe0]
L0297  ldr      q0, [sp, #0xd0]
L0298  ldr      q1, [sp, #0x4d0]
L0299  ldr      x9, [sp, #0x4e0]
L0300  str      x8, [sp, #0x2f0]
L0301  add      x8, sp, #0x4b8
L0302  add      x0, sp, #0x2e0
L0303  add      x1, sp, #0x2c0
L0304  mov      x2, xzr
L0305  str      q0, [sp, #0x2e0]
L0306  str      q1, [sp, #0x2c0]
L0307  str      x9, [sp, #0x2d0]
L0308  bl       TSVector::Reflect
L0309  b        L0566
L0310  cbz      x21, L0726
L0311  ldr      x8, [x21]
L0312  ldr      x10, [x20]
L0313  ldrb     w9, [x8, #0x130]
L0314  ldrb     w11, [x10, #0x130]
L0315  cmp      w9, w11
L0316  b.lo     L0322
L0317  ldr      x12, [x8, #0xc8]
L0318  add      x11, x12, x11, lsl #3
L0319  ldur     x11, [x11, #-8]
L0320  cmp      x11, x10
L0321  b.eq     L0436
L0322  ldr      x10, [x29]
L0323  ldrb     w11, [x10, #0x130]
L0324  cmp      w9, w11
L0325  b.lo     L0331
L0326  ldr      x9, [x8, #0xc8]
L0327  add      x9, x9, x11, lsl #3
L0328  ldur     x9, [x9, #-8]
L0329  cmp      x9, x10
L0330  b.eq     L0519
L0331  add      x8, sp, #0xd0
L0332  mov      x0, x21
L0333  mov      x1, xzr
L0334  bl       ActorEntity::get_Forward
L0335  mov      x22, xzr
L0336  ldr      q0, [sp, #0xd0]
L0337  ldr      x8, [sp, #0xe0]
L0338  b        L0569
L0339  adrp     x20, ext_00241
L0340  ldr      x20, [x20, #0x828]
L0341  ldr      x9, [x23, #0x18]
L0342  ldr      x10, [x23, #0x28]
L0343  ldr      x8, [x20]
L0344  str      x9, [sp, #0x38]
L0345  str      x10, [sp, #0x30]
L0346  ldr      w9, [x8, #0xe0]
L0347  cbnz     w9, L0354
L0348  mov      x0, x8
L0349  bl       ext_00016
L0350  adrp     x9, ext_00001
L0351  ldr      x8, [x20]
L0352  ldr      x9, [x9, #0x688]
L0353  ldr      x0, [x9]
L0354  ldr      x8, [x8, #0xb8]
L0355  ldur     q0, [x23, #0x18]
L0356  ldr      x9, [x23, #0x28]
L0357  ldr      q1, [sp, #0x5d0]
L0358  ldr      x10, [sp, #0x5e0]
L0359  ldr      x8, [x8]
L0360  str      x9, [sp, #0xe0]
L0361  str      q0, [sp, #0xd0]
L0362  str      q1, [sp, #0x4d0]
L0363  str      x10, [sp, #0x4e0]
L0364  str      x8, [sp, #0x28]
L0365  ldr      w8, [x0, #0xe0]
L0366  cbnz     w8, L0368
L0367  bl       ext_00016
L0368  ldr      x8, [sp, #0xe0]
L0369  ldr      q0, [sp, #0xd0]
L0370  ldr      q1, [sp, #0x4d0]
L0371  ldr      x9, [sp, #0x4e0]
L0372  str      x8, [sp, #0x210]
L0373  add      x8, sp, #0x4b8
L0374  add      x0, sp, #0x200
L0375  add      x1, sp, #0x1e0
L0376  mov      x2, xzr
L0377  str      q0, [sp, #0x200]
L0378  str      q1, [sp, #0x1e0]
L0379  str      x9, [sp, #0x1f0]
L0380  bl       TSVector::op_Subtraction
L0381  ldr      q0, [x26]
L0382  ldr      x8, [sp, #0x4c8]
L0383  mov      x22, xzr
L0384  mov      w27, #1
L0385  b        L0570
L0386  mov      x0, x21
L0387  mov      x1, xzr
L0388  bl       ActorEntityHelper::GetEnemySide
L0389  ldr      q0, [sp, #0x5d0]
L0390  ldr      x8, [sp, #0x5e0]
L0391  mov      x5, x0
L0392  and      x2, x1, #0xffffffff
L0393  str      q0, [sp, #0x2a0]
L0394  str      x8, [sp, #0x2b0]
L0395  ldr      x4, [x19, #0x68]
L0396  add      x3, sp, #0x2a0
L0397  add      x6, sp, #0x5b0
L0398  mov      x0, x19
L0399  mov      x1, x5
L0400  mov      x5, xzr
L0401  mov      w7, wzr
L0402  bl       SkillRepeatBulletHandle::FindNearEnemyDir
L0403  mov      x1, xzr
L0404  mov      x2, xzr
L0405  mov      x22, x0
L0406  bl       ActorEntity::op_Equality
L0407  tbz      w0, #0, L0434
L0408  cbz      x21, L0726
L0409  ldr      x8, [x21]
L0410  ldr      x10, [x29]
L0411  ldrb     w9, [x8, #0x130]
L0412  ldrb     w11, [x10, #0x130]
L0413  cmp      w9, w11
L0414  b.lo     L0420
L0415  ldr      x12, [x8, #0xc8]
L0416  add      x11, x12, x11, lsl #3
L0417  ldur     x11, [x11, #-8]
L0418  cmp      x11, x10
L0419  b.eq     L0482
L0420  ldr      x10, [x20]
L0421  ldrb     w11, [x10, #0x130]
L0422  cmp      w9, w11
L0423  b.lo     L0429
L0424  ldr      x8, [x8, #0xc8]
L0425  add      x8, x8, x11, lsl #3
L0426  ldur     x8, [x8, #-8]
L0427  cmp      x8, x10
L0428  b.eq     L0482
L0429  add      x8, sp, #0xd0
L0430  mov      x0, x21
L0431  mov      x1, xzr
L0432  bl       ActorEntity::get_Forward
L0433  b        L0336
L0434  mov      w27, wzr
L0435  b        L0572
L0436  ldr      x9, [x8, #0x288]
L0437  ldr      x1, [x8, #0x290]
L0438  add      x8, sp, #0x4d0
L0439  mov      x0, x21
L0440  blr      x9
L0441  ldr      q0, [sp, #0x4d0]
L0442  ldr      x8, [sp, #0x4e0]
L0443  adrp     x9, ext_00001
L0444  str      q0, [sp, #0xd0]
L0445  str      x8, [sp, #0xe0]
L0446  ldr      x8, [x28, #0x50]
L0447  ldr      q0, [x28, #0x40]
L0448  ldr      x9, [x9, #0x688]
L0449  str      x8, [sp, #0x4e0]
L0450  str      q0, [sp, #0x4d0]
L0451  ldr      x0, [x9]
L0452  ldr      w8, [x0, #0xe0]
L0453  cbnz     w8, L0455
L0454  bl       ext_00016
L0455  ldr      x8, [sp, #0xe0]
L0456  ldr      q0, [sp, #0xd0]
L0457  ldr      q1, [sp, #0x4d0]
L0458  ldr      x9, [sp, #0x4e0]
L0459  str      x8, [sp, #0x3f0]
L0460  add      x8, sp, #0x4b8
L0461  add      x0, sp, #0x3e0
L0462  add      x1, sp, #0x3c0
L0463  mov      x2, xzr
L0464  str      q0, [sp, #0x3e0]
L0465  str      q1, [sp, #0x3c0]
L0466  str      x9, [sp, #0x3d0]
L0467  bl       TSVector::op_Addition
L0468  ldr      x8, [sp, #0x4c8]
L0469  ldr      q0, [x26]
L0470  ldr      q1, [sp, #0x5d0]
L0471  ldr      x9, [sp, #0x5e0]
L0472  str      x8, [sp, #0x540]
L0473  str      x8, [sp, #0x3b0]
L0474  add      x8, sp, #0x4b8
L0475  add      x0, sp, #0x3a0
L0476  add      x1, sp, #0x380
L0477  str      q0, [sp, #0x530]
L0478  str      q0, [sp, #0x3a0]
L0479  str      q1, [sp, #0x380]
L0480  str      x9, [sp, #0x390]
L0481  b        L0564
L0482  adrp     x20, ext_00001
L0483  ldr      x20, [x20, #0x688]
L0484  ldr      x0, [x20]
L0485  ldr      w8, [x0, #0xe0]
L0486  cbnz     w8, L0489
L0487  bl       ext_00016
L0488  ldr      x0, [x20]
L0489  ldr      x8, [x0, #0xb8]
L0490  add      x0, sp, #0x280
L0491  add      x1, sp, #0x260
L0492  mov      x2, xzr
L0493  ldr      x9, [x8, #0x48]
L0494  ldur     q0, [x8, #0x38]
L0495  str      x9, [sp, #0x290]
L0496  str      q0, [sp, #0x280]
L0497  ldr      x8, [x28, #0x50]
L0498  ldr      q0, [x28, #0x40]
L0499  str      x8, [sp, #0x270]
L0500  add      x8, sp, #0xd0
L0501  str      q0, [sp, #0x260]
L0502  bl       TSVector::op_Addition
L0503  ldr      x8, [sp, #0xe0]
L0504  ldr      q0, [sp, #0xd0]
L0505  ldr      q1, [sp, #0x5d0]
L0506  ldr      x9, [sp, #0x5e0]
L0507  str      x8, [sp, #0x500]
L0508  str      x8, [sp, #0x250]
L0509  add      x8, sp, #0xd0
L0510  add      x0, sp, #0x240
L0511  add      x1, sp, #0x220
L0512  mov      x2, xzr
L0513  str      q0, [sp, #0x4f0]
L0514  str      q0, [sp, #0x240]
L0515  str      q1, [sp, #0x220]
L0516  str      x9, [sp, #0x230]
L0517  bl       TSVector::op_Subtraction
L0518  b        L0336
L0519  ldr      x9, [x8, #0x288]
L0520  ldr      x1, [x8, #0x290]
L0521  add      x8, sp, #0x4d0
L0522  mov      x0, x21
L0523  blr      x9
L0524  ldr      q0, [sp, #0x4d0]
L0525  ldr      x8, [sp, #0x4e0]
L0526  adrp     x9, ext_00001
L0527  str      q0, [sp, #0xd0]
L0528  str      x8, [sp, #0xe0]
L0529  ldr      x8, [x28, #0x50]
L0530  ldr      q0, [x28, #0x40]
L0531  ldr      x9, [x9, #0x688]
L0532  str      x8, [sp, #0x4e0]
L0533  str      q0, [sp, #0x4d0]
L0534  ldr      x0, [x9]
L0535  ldr      w8, [x0, #0xe0]
L0536  cbnz     w8, L0538
L0537  bl       ext_00016
L0538  ldr      x8, [sp, #0xe0]
L0539  ldr      q0, [sp, #0xd0]
L0540  ldr      q1, [sp, #0x4d0]
L0541  ldr      x9, [sp, #0x4e0]
L0542  str      x8, [sp, #0x370]
L0543  add      x8, sp, #0x4b8
L0544  add      x0, sp, #0x360
L0545  add      x1, sp, #0x340
L0546  mov      x2, xzr
L0547  str      q0, [sp, #0x360]
L0548  str      q1, [sp, #0x340]
L0549  str      x9, [sp, #0x350]
L0550  bl       TSVector::op_Addition
L0551  ldr      x8, [sp, #0x4c8]
L0552  ldr      q0, [x26]
L0553  ldr      q1, [sp, #0x5d0]
L0554  ldr      x9, [sp, #0x5e0]
L0555  str      x8, [sp, #0x520]
L0556  str      q0, [sp, #0x510]
L0557  str      q0, [sp, #0x320]
L0558  str      x8, [sp, #0x330]
L0559  str      q1, [sp, #0x300]
L0560  str      x9, [sp, #0x310]
L0561  add      x8, sp, #0x4b8
L0562  add      x0, sp, #0x320
L0563  add      x1, sp, #0x300
L0564  mov      x2, xzr
L0565  bl       TSVector::op_Subtraction
L0566  ldr      q0, [x26]
L0567  ldr      x8, [sp, #0x4c8]
L0568  mov      x22, xzr
L0569  mov      w27, wzr
L0570  str      q0, [sp, #0x5b0]
L0571  str      x8, [sp, #0x5c0]
L0572  adrp     x9, ext_00001
L0573  ldr      x9, [x9, #0x688]
L0574  ldr      w8, [sp, #0x1c]
L0575  cbz      w8, L0643
L0576  ldr      x8, [x19, #0x70]
L0577  cbz      x8, L0726
L0578  ldr      x20, [x8, #0x70]
L0579  cbz      x20, L0726
L0580  ldr      w8, [x20, #0x10]
L0581  cmp      w8, #2
L0582  b.ne     L0643
L0583  ldr      q0, [sp, #0x5d0]
L0584  ldr      x8, [sp, #0x5e0]
L0585  ldr      x0, [x9]
L0586  adrp     x23, ext_00001
L0587  str      q0, [sp, #0xd0]
L0588  str      x8, [sp, #0xe0]
L0589  ldr      w8, [x0, #0xe0]
L0590  ldr      x23, [x23, #0x698]
L0591  cbnz     w8, L0593
L0592  bl       ext_00016
L0593  add      x8, sp, #0x4d0
L0594  add      x0, sp, #0x5b0
L0595  mov      x1, xzr
L0596  bl       TSVector::get_normalized
L0597  ldr      q0, [sp, #0x4d0]
L0598  ldr      x8, [sp, #0x4e0]
L0599  add      x0, sp, #0x1c0
L0600  mov      x2, xzr
L0601  str      q0, [sp, #0x1c0]
L0602  str      x8, [sp, #0x1d0]
L0603  ldr      x1, [x20, #0x18]
L0604  add      x8, sp, #0x4b8
L0605  bl       TSVector::op_Multiply
L0606  ldr      q0, [x26]
L0607  ldr      x8, [sp, #0x4c8]
L0608  ldr      x0, [x23]
L0609  str      q0, [sp, #0x4d0]
L0610  str      x8, [sp, #0x4e0]
L0611  ldr      w8, [x0, #0xe0]
L0612  cbnz     w8, L0614
L0613  bl       ext_00016
L0614  mov      w0, #2
L0615  mov      x1, xzr
L0616  bl       FP::op_Implicit
L0617  ldr      x8, [sp, #0x4e0]
L0618  ldr      q0, [sp, #0x4d0]
L0619  mov      x1, x0
L0620  add      x0, sp, #0x1a0
L0621  str      x8, [sp, #0x1b0]
L0622  add      x8, sp, #0x4b8
L0623  mov      x2, xzr
L0624  str      q0, [sp, #0x1a0]
L0625  bl       TSVector::op_Multiply
L0626  ldr      x8, [sp, #0x4c8]
L0627  ldr      q0, [x26]
L0628  ldr      q1, [sp, #0xd0]
L0629  ldr      x9, [sp, #0xe0]
L0630  str      x8, [sp, #0x170]
L0631  add      x8, sp, #0x4b8
L0632  add      x0, sp, #0x180
L0633  add      x1, sp, #0x160
L0634  mov      x2, xzr
L0635  str      q0, [sp, #0x160]
L0636  str      q1, [sp, #0x180]
L0637  str      x9, [sp, #0x190]
L0638  bl       TSVector::op_Addition
L0639  ldr      q0, [x26]
L0640  ldr      x8, [sp, #0x4c8]
L0641  str      q0, [sp, #0x5d0]
L0642  str      x8, [sp, #0x5e0]
L0643  add      x8, sp, #0xd0
L0644  mov      x0, x19
L0645  add      x20, sp, #0xd0
L0646  bl       SkillRepeatBulletHandle::CreateFlyParam
L0647  ldr      q0, [sp, #0x130]
L0648  ldr      x8, [sp, #0xd0]
L0649  ldur     w9, [x20, #0x39]
L0650  ldr      x10, [sp, #0x5e0]
L0651  str      q0, [sp, #0x550]
L0652  ldur     q0, [x20, #0x79]
L0653  ldr      w11, [sp, #0x10c]
L0654  str      x10, [sp, #0x588]
L0655  str      x8, [sp, #0x570]
L0656  str      q0, [sp, #0x5f0]
L0657  ldr      q0, [sp, #0x5d0]
L0658  str      w9, [sp, #0x568]
L0659  ldr      x8, [sp, #0x158]
L0660  ldr      x9, [sp, #0x140]
L0661  ldr      x10, [sp, #0x5c0]
L0662  stur     q0, [x26, #0xc0]
L0663  ldr      q0, [sp, #0x5b0]
L0664  stur     w11, [x26, #0xb3]
L0665  str      x9, [sp, #0x560]
L0666  stur     x8, [x25, #0xf]
L0667  str      x10, [sp, #0x5a0]
L0668  str      q0, [sp, #0x590]
L0669  ldr      x8, [x19, #0x70]
L0670  ldr      x20, [sp, #0x128]
L0671  cbz      x8, L0726
L0672  ldr      x8, [x8, #0x60]
L0673  cbz      x8, L0726
L0674  ldrb     w8, [x8, #0x158]
L0675  cbz      w8, L0682
L0676  mov      x0, x22
L0677  mov      x1, xzr
L0678  mov      x2, xzr
L0679  bl       ActorEntity::op_Inequality
L0680  tst      w0, #1
L0681  csel     x20, x22, x20, ne
L0682  ldr      x11, [sp, #0x28]
L0683  ldr      q0, [sp, #0x580]
L0684  ldr      q1, [sp, #0x570]
L0685  ldp      w12, w3, [sp, #0x20]
L0686  str      x11, [sp, #0x88]
L0687  ldr      x11, [sp, #0x38]
L0688  stp      q1, q0, [sp, #0x40]
L0689  ldr      q0, [sp, #0x550]
L0690  ldr      q2, [sp, #0x590]
L0691  str      x11, [sp, #0x80]
L0692  ldr      x11, [sp, #0x30]
L0693  ldr      x8, [sp, #0x5a0]
L0694  ldr      w9, [sp, #0x568]
L0695  ldur     w10, [x26, #0xb3]
L0696  stp      x11, x20, [sp, #0x90]
L0697  ldr      x11, [sp, #0x560]
L0698  strb     w12, [sp, #0xb8]
L0699  ldur     x12, [x25, #0xf]
L0700  str      q0, [sp, #0xa0]
L0701  ldr      q0, [sp, #0x5f0]
L0702  add      x2, sp, #0x40
L0703  mov      x0, x19
L0704  mov      x1, x21
L0705  strb     w27, [sp, #0x78]
L0706  str      q2, [sp, #0x60]
L0707  str      x8, [sp, #0x70]
L0708  stur     w9, [sp, #0x79]
L0709  str      w10, [sp, #0x7c]
L0710  str      x11, [sp, #0xb0]
L0711  str      x12, [sp, #0xc8]
L0712  stur     q0, [sp, #0xb9]
L0713  bl       SkillRepeatBulletHandle::CreateBulletInst
L0714  ldr      x8, [x24, #0x28]
L0715  ldr      x9, [sp, #0x608]
L0716  cmp      x8, x9
L0717  b.ne     L0727
L0718  add      sp, sp, #0x610
L0719  ldp      x29, x30, [sp, #0x50]
L0720  ldp      x20, x19, [sp, #0x40]
L0721  ldp      x22, x21, [sp, #0x30]
L0722  ldp      x24, x23, [sp, #0x20]
L0723  ldp      x26, x25, [sp, #0x10]
L0724  ldp      x28, x27, [sp], #0x60
L0725  ret
L0726  bl       ext_00011
L0727  bl       ext_00158
L0728  bl       ext_00012
L0729  bl       ext_00020
L0730  mov      x1, xzr
L0731  bl       ext_00021

; 100085  SkillRepeatBulletHandle::OnShootTarget(caster, shootData, skillGid)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  sub      sp, sp, #0x6f0
L0007  mrs      x8, tpidr_el0
L0008  str      x8, [sp, #0x38]
L0009  ldr      x8, [x8, #0x28]
L0010  adrp     x24, ext_00336
L0011  adrp     x20, ext_00332
L0012  mov      w23, w3
L0013  str      x8, [sp, #0x6e8]
L0014  ldrb     w8, [x24, #6]
L0015  ldr      x20, [x20, #0x1d8]
L0016  mov      x22, x2
L0017  mov      x21, x1
L0018  mov      x19, x0
L0019  tbnz     w8, #0, L0052
L0020  adrp     x0, ext_00241
L0021  ldr      x0, [x0, #0xb68]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00332
L0024  ldr      x0, [x0, #0x178]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00332
L0027  ldr      x0, [x0, #0x180]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00241
L0030  ldr      x0, [x0, #0x828]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00332
L0033  ldr      x0, [x0, #0x1a0]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00332
L0036  ldr      x0, [x0, #0x1d8]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00332
L0039  ldr      x0, [x0, #0x1e0]
L0040  bl       ext_00002
L0041  adrp     x0, ext_00332
L0042  ldr      x0, [x0, #0x1e8]
L0043  bl       ext_00002
L0044  adrp     x0, ext_00332
L0045  ldr      x0, [x0, #0x1f0]
L0046  bl       ext_00002
L0047  adrp     x0, ext_00332
L0048  ldr      x0, [x0, #0x1f8]
L0049  bl       ext_00002
L0050  mov      w8, #1
L0051  strb     w8, [x24, #6]
L0052  ldr      x0, [x20]
L0053  movi     v0.2d, #0000000000000000
L0054  add      x8, sp, #0x660
L0055  str      xzr, [sp, #0x650]
L0056  str      xzr, [sp, #0x648]
L0057  str      xzr, [sp, #0x640]
L0058  str      xzr, [sp, #0x630]
L0059  str      xzr, [sp, #0x628]
L0060  str      xzr, [sp, #0x620]
L0061  str      xzr, [sp, #0x610]
L0062  str      xzr, [sp, #0x608]
L0063  str      xzr, [sp, #0x600]
L0064  str      xzr, [sp, #0x5f0]
L0065  str      xzr, [sp, #0x6c0]
L0066  str      xzr, [sp, #0x6d0]
L0067  str      xzr, [sp, #0x6c8]
L0068  stur     xzr, [x8, #0x77]
L0069  str      xzr, [sp, #0x5a0]
L0070  str      xzr, [sp, #0x5b0]
L0071  str      xzr, [sp, #0x5a8]
L0072  str      xzr, [sp, #0x6a8]
L0073  str      xzr, [sp, #0x6a0]
L0074  stur     xzr, [x8, #0x4f]
L0075  str      xzr, [sp, #0x590]
L0076  str      xzr, [sp, #0x688]
L0077  str      xzr, [sp, #0x680]
L0078  stur     xzr, [x8, #0x2f]
L0079  str      xzr, [sp, #0x510]
L0080  str      xzr, [sp, #0x508]
L0081  str      xzr, [sp, #0x500]
L0082  str      xzr, [sp, #0x4f0]
L0083  str      xzr, [sp, #0x4e8]
L0084  str      xzr, [sp, #0x4e0]
L0085  str      xzr, [sp, #0x4d0]
L0086  str      q0, [sp, #0x5c0]
L0087  str      q0, [sp, #0x5e0]
L0088  str      q0, [sp, #0x5d0]
L0089  str      q0, [sp, #0x520]
L0090  str      q0, [sp, #0x540]
L0091  str      q0, [sp, #0x530]
L0092  str      q0, [sp, #0x560]
L0093  str      q0, [sp, #0x550]
L0094  str      q0, [sp, #0x580]
L0095  str      q0, [sp, #0x570]
L0096  str      q0, [sp, #0x480]
L0097  str      q0, [sp, #0x4a0]
L0098  str      q0, [sp, #0x490]
L0099  str      q0, [sp, #0x4c0]
L0100  str      q0, [sp, #0x4b0]
L0101  str      xzr, [sp, #0x668]
L0102  str      xzr, [sp, #0x660]
L0103  add      x25, sp, #0x660
L0104  stur     xzr, [x8, #0xf]
L0105  bl       ext_00004
L0106  mov      x1, xzr
L0107  mov      x20, x0
L0108  bl       ext_00015
L0109  cbz      x20, L0806
L0110  mov      x0, x21
L0111  mov      x1, xzr
L0112  mov      x2, xzr
L0113  stp      x19, x21, [x20, #0x18]
L0114  str      w23, [x20, #0x28]
L0115  str      x22, [x20, #0x30]
L0116  bl       ActorEntity::op_Equality
L0117  tbz      w0, #0, L0131
L0118  ldr      x8, [sp, #0x38]
L0119  ldr      x8, [x8, #0x28]
L0120  ldr      x9, [sp, #0x6e8]
L0121  cmp      x8, x9
L0122  b.ne     L0807
L0123  add      sp, sp, #0x6f0
L0124  ldp      x29, x30, [sp, #0x50]
L0125  ldp      x20, x19, [sp, #0x40]
L0126  ldp      x22, x21, [sp, #0x30]
L0127  ldp      x24, x23, [sp, #0x20]
L0128  ldp      x26, x25, [sp, #0x10]
L0129  ldp      x28, x27, [sp], #0x60
L0130  ret
L0131  ldr      x8, [x19, #0x70]
L0132  cbz      x8, L0806
L0133  ldr      x8, [x8, #0x60]
L0134  cbz      x8, L0806
L0135  ldr      x8, [x8, #0x70]
L0136  str      x8, [x20, #0x10]
L0137  cbz      x8, L0806
L0138  ldr      x9, [x19]
L0139  ldr      w28, [x8, #0x38]
L0140  mov      x0, x19
L0141  ldp      x8, x1, [x9, #0x198]
L0142  blr      x8
L0143  ldr      x8, [x20, #0x10]
L0144  str      x0, [x20, #0x38]
L0145  cbz      x8, L0806
L0146  adrp     x27, ext_00241
L0147  ldr      w8, [x8, #0x10]
L0148  ldr      x27, [x27, #0xb68]
L0149  cbz      w8, L0508
L0150  cmp      w8, #2
L0151  b.eq     L0380
L0152  cmp      w8, #1
L0153  b.ne     L0118
L0154  ldr      x8, [x20, #0x30]
L0155  cbz      x8, L0806
L0156  ldr      x21, [x8, #0x10]
L0157  cbz      x21, L0806
L0158  ldr      w8, [x21, #0x18]
L0159  cmp      w8, #1
L0160  b.lt     L0118
L0161  adrp     x29, ext_00332
L0162  ldr      x29, [x29, #0x1e8]
L0163  mov      w22, wzr
L0164  ldr      x0, [x29]
L0165  bl       ext_00004
L0166  mov      x1, xzr
L0167  mov      x24, x0
L0168  bl       ext_00015
L0169  cbz      x24, L0806
L0170  str      x20, [x24, #0x38]
L0171  adrp     x8, ext_00332
L0172  ldr      x8, [x8, #0x180]
L0173  mov      x0, x21
L0174  mov      w1, w22
L0175  ldr      x2, [x8]
L0176  bl       ext_00039
L0177  ldr      x10, [x19, #0x10]
L0178  cbz      x10, L0806
L0179  ldr      x8, [x24, #0x38]
L0180  cbz      x8, L0806
L0181  ldr      x9, [x19, #0x60]
L0182  cbz      x9, L0806
L0183  mov      x25, x0
L0184  ldr      x0, [x10, #0x68]
L0185  cbz      x0, L0806
L0186  ldr      x1, [x8, #0x38]
L0187  ldr      w3, [x19, #0x28]
L0188  ldr      x4, [x8, #0x20]
L0189  ldr      x5, [x9, #0x30]
L0190  mov      x2, x25
L0191  mov      x6, xzr
L0192  bl       SkillShootUtil::CanTriggerTarget
L0193  tbz      w0, #0, L0375
L0194  cbz      x25, L0806
L0195  ldr      x8, [x25, #0x28]
L0196  cmp      w28, #8
L0197  stp      xzr, x8, [x24, #0x28]
L0198  ldr      x9, [x25, #0x20]
L0199  ldr      q0, [x25, #0x10]
L0200  str      x9, [x24, #0x20]
L0201  str      q0, [x24, #0x10]
L0202  b.eq     L0282
L0203  cmp      w28, #6
L0204  add      x25, x24, #0x10
L0205  b.ne     L0326
L0206  cbz      x8, L0806
L0207  ldr      x9, [x24, #0x38]
L0208  cbz      x9, L0806
L0209  ldr      x9, [x9, #0x10]
L0210  cbz      x9, L0806
L0211  ldr      x0, [x8, #0xb0]
L0212  ldr      x8, [x9, #0x28]
L0213  ldur     q0, [x9, #0x18]
L0214  ldr      w1, [x9, #0x14]
L0215  str      x8, [sp, #0x260]
L0216  str      q0, [sp, #0x250]
L0217  cbz      x0, L0806
L0218  ldr      x8, [sp, #0x260]
L0219  ldr      q0, [sp, #0x250]
L0220  ldrb     w3, [x9, #0x80]
L0221  add      x2, sp, #0x440
L0222  str      x8, [sp, #0x450]
L0223  add      x8, sp, #0x460
L0224  mov      w4, wzr
L0225  mov      x5, xzr
L0226  str      q0, [sp, #0x440]
L0227  bl       EntityDummyPoint::GetDummyPosition
L0228  ldr      q0, [sp, #0x460]
L0229  ldr      x8, [sp, #0x470]
L0230  str      q0, [sp, #0x640]
L0231  str      x8, [sp, #0x650]
L0232  ldr      x8, [x24, #0x38]
L0233  cbz      x8, L0806
L0234  ldr      x0, [x8, #0x20]
L0235  mov      x1, xzr
L0236  bl       ActorEntityHelper::GetEnemySide
L0237  ldr      q0, [sp, #0x640]
L0238  ldr      x8, [sp, #0x650]
L0239  ldr      x2, [sp, #0x30]
L0240  mov      x6, x0
L0241  str      q0, [sp, #0x420]
L0242  str      x8, [sp, #0x430]
L0243  ldr      x4, [x19, #0x68]
L0244  ldr      x5, [x24, #0x30]
L0245  bfxil    x2, x1, #0, #0x20
L0246  add      x3, sp, #0x420
L0247  mov      x0, x19
L0248  mov      x1, x6
L0249  mov      x6, x25
L0250  mov      w7, wzr
L0251  str      x2, [sp, #0x30]
L0252  bl       SkillRepeatBulletHandle::FindNearEnemyDir
L0253  mov      x1, xzr
L0254  mov      x2, xzr
L0255  str      x0, [x24, #0x28]
L0256  bl       ActorEntity::op_Equality
L0257  tbnz     w0, #0, L0375
L0258  ldr      q0, [sp, #0x640]
L0259  ldr      x8, [sp, #0x650]
L0260  str      q0, [sp, #0x250]
L0261  str      x8, [sp, #0x260]
L0262  ldr      x8, [x25, #0x10]
L0263  ldr      q0, [x25]
L0264  str      x8, [sp, #0x470]
L0265  str      q0, [sp, #0x460]
L0266  ldr      x8, [x24, #0x38]
L0267  cbz      x8, L0806
L0268  ldr      x5, [x8, #0x20]
L0269  ldr      w6, [x8, #0x28]
L0270  ldr      q0, [sp, #0x250]
L0271  ldr      x8, [sp, #0x260]
L0272  ldr      q1, [sp, #0x460]
L0273  ldr      x9, [sp, #0x470]
L0274  ldp      x3, x4, [x24, #0x28]
L0275  str      q0, [sp, #0x400]
L0276  str      x8, [sp, #0x410]
L0277  str      q1, [sp, #0x3e0]
L0278  str      x9, [sp, #0x3f0]
L0279  add      x1, sp, #0x400
L0280  add      x2, sp, #0x3e0
L0281  b        L0373
L0282  ldr      x8, [x24, #0x38]
L0283  cbz      x8, L0806
L0284  ldr      x9, [x8, #0x20]
L0285  cbz      x9, L0806
L0286  ldr      x8, [x8, #0x10]
L0287  cbz      x8, L0806
L0288  ldr      x25, [x9, #0xb0]
L0289  ldr      x9, [x8, #0x28]
L0290  ldur     q0, [x8, #0x18]
L0291  ldr      x0, [x27]
L0292  ldr      w26, [x8, #0x14]
L0293  mov      x23, x27
L0294  str      x9, [sp, #0x260]
L0295  str      q0, [sp, #0x250]
L0296  bl       ext_00004
L0297  adrp     x8, ext_00332
L0298  ldr      x8, [x8, #0x1e0]
L0299  mov      x1, x24
L0300  mov      x3, xzr
L0301  mov      x27, x0
L0302  ldr      x2, [x8]
L0303  bl       ext_00316
L0304  ldr      x8, [x24, #0x38]
L0305  cbz      x8, L0806
L0306  ldr      x8, [x8, #0x10]
L0307  cbz      x8, L0806
L0308  cbz      x25, L0806
L0309  ldr      w10, [x8, #0x38]
L0310  ldr      q0, [sp, #0x250]
L0311  ldr      x9, [sp, #0x260]
L0312  ldrb     w4, [x8, #0x80]
L0313  cmp      w10, #8
L0314  cset     w6, eq
L0315  add      x2, sp, #0x3c0
L0316  mov      x0, x25
L0317  mov      w1, w26
L0318  mov      x3, x27
L0319  mov      w5, wzr
L0320  mov      x7, xzr
L0321  str      q0, [sp, #0x3c0]
L0322  str      x9, [sp, #0x3d0]
L0323  bl       EntityDummyPoint::GetDummyPosition
L0324  mov      x27, x23
L0325  b        L0375
L0326  cbz      x8, L0806
L0327  ldr      x9, [x24, #0x38]
L0328  cbz      x9, L0806
L0329  ldr      x9, [x9, #0x10]
L0330  cbz      x9, L0806
L0331  ldr      x0, [x8, #0xb0]
L0332  ldr      x8, [x9, #0x28]
L0333  ldur     q0, [x9, #0x18]
L0334  ldr      w1, [x9, #0x14]
L0335  str      x8, [sp, #0x260]
L0336  str      q0, [sp, #0x250]
L0337  cbz      x0, L0806
L0338  ldr      x8, [sp, #0x260]
L0339  ldr      q0, [sp, #0x250]
L0340  ldrb     w3, [x9, #0x80]
L0341  add      x2, sp, #0x3a0
L0342  str      x8, [sp, #0x3b0]
L0343  add      x8, sp, #0x460
L0344  mov      w4, wzr
L0345  mov      x5, xzr
L0346  str      q0, [sp, #0x3a0]
L0347  bl       EntityDummyPoint::GetDummyPosition
L0348  ldr      q0, [sp, #0x460]
L0349  ldr      x8, [sp, #0x470]
L0350  str      q0, [sp, #0x620]
L0351  str      x8, [sp, #0x630]
L0352  str      q0, [sp, #0x460]
L0353  str      x8, [sp, #0x470]
L0354  ldr      x8, [x25, #0x10]
L0355  ldr      q0, [x25]
L0356  str      x8, [sp, #0x390]
L0357  str      q0, [sp, #0x380]
L0358  ldr      x8, [x24, #0x38]
L0359  cbz      x8, L0806
L0360  ldp      x3, x4, [x24, #0x28]
L0361  ldr      x5, [x8, #0x20]
L0362  ldr      w6, [x8, #0x28]
L0363  ldr      q0, [sp, #0x460]
L0364  ldr      x8, [sp, #0x470]
L0365  ldr      q1, [sp, #0x380]
L0366  ldr      x9, [sp, #0x390]
L0367  add      x1, sp, #0x360
L0368  add      x2, sp, #0x340
L0369  str      q0, [sp, #0x360]
L0370  str      x8, [sp, #0x370]
L0371  str      q1, [sp, #0x340]
L0372  str      x9, [sp, #0x350]
L0373  mov      x0, x19
L0374  bl       SkillRepeatBulletHandle::CreateTargetBullet
L0375  ldr      w8, [x21, #0x18]
L0376  add      w22, w22, #1
L0377  cmp      w22, w8
L0378  b.lt     L0164
L0379  b        L0118
L0380  ldr      x8, [x20, #0x30]
L0381  cbz      x8, L0806
L0382  ldr      x21, [x8, #0x10]
L0383  cbz      x21, L0806
L0384  ldr      w8, [x21, #0x18]
L0385  cmp      w8, #1
L0386  b.lt     L0118
L0387  add      x8, sp, #0x250
L0388  add      x9, sp, #0x480
L0389  add      x8, x8, #0x79
L0390  str      x8, [sp, #0x30]
L0391  orr      x8, x9, #8
L0392  add      x10, sp, #0x40
L0393  str      x8, [sp, #0x28]
L0394  add      x8, x9, #0x20
L0395  mov      w22, wzr
L0396  str      x8, [sp, #0x20]
L0397  add      x8, x10, #0x79
L0398  str      x8, [sp, #0x18]
L0399  adrp     x8, ext_00332
L0400  ldr      x8, [x8, #0x180]
L0401  mov      x0, x21
L0402  mov      w1, w22
L0403  ldr      x2, [x8]
L0404  bl       ext_00039
L0405  ldr      x9, [x19, #0x10]
L0406  cbz      x9, L0806
L0407  ldr      x8, [x19, #0x60]
L0408  cbz      x8, L0806
L0409  mov      x24, x0
L0410  ldr      x0, [x9, #0x68]
L0411  cbz      x0, L0806
L0412  ldr      x1, [x20, #0x38]
L0413  ldr      w3, [x19, #0x28]
L0414  ldr      x4, [x20, #0x20]
L0415  ldr      x5, [x8, #0x30]
L0416  mov      x2, x24
L0417  mov      x6, xzr
L0418  bl       SkillShootUtil::CanTriggerTarget
L0419  tbz      w0, #0, L0503
L0420  cbz      x24, L0806
L0421  ldr      x8, [x20, #0x30]
L0422  cbz      x8, L0806
L0423  ldr      x9, [x8, #0x48]
L0424  ldur     q0, [x8, #0x38]
L0425  ldr      x24, [x24, #0x28]
L0426  cmp      w28, #6
L0427  str      x9, [sp, #0x510]
L0428  str      q0, [sp, #0x500]
L0429  ldr      x9, [x8, #0x30]
L0430  ldr      q0, [x8, #0x20]
L0431  str      x9, [sp, #0x4f0]
L0432  str      q0, [sp, #0x4e0]
L0433  b.ne     L0455
L0434  ldr      x0, [x20, #0x20]
L0435  mov      x1, xzr
L0436  bl       ActorEntityHelper::GetEnemySide
L0437  ldr      q0, [sp, #0x4e0]
L0438  ldr      x8, [sp, #0x4f0]
L0439  ldr      x2, [sp, #0x10]
L0440  mov      x5, x0
L0441  str      q0, [sp, #0xd0]
L0442  str      x8, [sp, #0xe0]
L0443  ldr      x4, [x19, #0x68]
L0444  bfxil    x2, x1, #0, #0x20
L0445  add      x3, sp, #0xd0
L0446  add      x6, sp, #0x500
L0447  mov      x0, x19
L0448  mov      x1, x5
L0449  mov      x5, x24
L0450  mov      w7, wzr
L0451  str      x2, [sp, #0x10]
L0452  bl       SkillRepeatBulletHandle::FindNearEnemyDir
L0453  mov      x25, x0
L0454  b        L0456
L0455  mov      x25, xzr
L0456  ldr      x8, [x19, #0x60]
L0457  cbz      x8, L0806
L0458  ldr      x8, [x8, #0x60]
L0459  cbz      x8, L0806
L0460  ldr      x29, [x8, #0x1c0]
L0461  add      x8, sp, #0x250
L0462  mov      x0, x19
L0463  bl       SkillRepeatBulletHandle::CreateFlyParam
L0464  add      x0, sp, #0x480
L0465  add      x1, sp, #0x250
L0466  mov      w2, #0x58
L0467  bl       ext_00159
L0468  ldr      x9, [sp, #0x30]
L0469  add      x27, sp, #0x660
L0470  ldr      q1, [sp, #0x4e0]
L0471  ldr      q2, [sp, #0x500]
L0472  ldur     x8, [x9, #0xf]
L0473  ldr      q0, [x9]
L0474  ldr      x9, [sp, #0x4f0]
L0475  ldr      x10, [sp, #0x510]
L0476  ldr      x23, [sp, #0x2b8]
L0477  str      q0, [sp, #0x660]
L0478  stur     x8, [x27, #0xf]
L0479  ldr      x8, [sp, #0x28]
L0480  add      x0, sp, #0x40
L0481  add      x1, sp, #0x480
L0482  mov      w2, #0x58
L0483  str      x9, [x8, #0x10]
L0484  str      q1, [x8]
L0485  ldr      x8, [sp, #0x20]
L0486  str      x10, [x8, #0x10]
L0487  str      q2, [x8]
L0488  ldr      x26, [x20, #0x20]
L0489  bl       ext_00159
L0490  ldr      w3, [x20, #0x28]
L0491  ldr      q0, [sp, #0x660]
L0492  ldur     x8, [x27, #0xf]
L0493  ldr      x9, [sp, #0x18]
L0494  add      x2, sp, #0x40
L0495  mov      x0, x19
L0496  mov      x1, x26
L0497  stp      x25, x29, [sp, #0x98]
L0498  stp      x23, x24, [sp, #0xa8]
L0499  strb     wzr, [sp, #0xb8]
L0500  stur     x8, [x9, #0xf]
L0501  str      q0, [x9]
L0502  bl       SkillRepeatBulletHandle::CreateBulletInst
L0503  ldr      w8, [x21, #0x18]
L0504  add      w22, w22, #1
L0505  cmp      w22, w8
L0506  b.lt     L0399
L0507  b        L0118
L0508  adrp     x8, ext_00332
L0509  ldr      x8, [x8, #0x1f8]
L0510  ldr      x0, [x8]
L0511  bl       ext_00004
L0512  mov      x1, xzr
L0513  mov      x21, x0
L0514  bl       ext_00015
L0515  cbz      x21, L0806
L0516  str      x20, [x21, #0x28]
L0517  ldr      x9, [x20, #0x20]
L0518  cbz      x9, L0806
L0519  ldr      x8, [x20, #0x10]
L0520  cbz      x8, L0806
L0521  ldr      x0, [x9, #0xb0]
L0522  ldr      x9, [x8, #0x28]
L0523  ldur     q0, [x8, #0x18]
L0524  ldr      w1, [x8, #0x14]
L0525  str      x9, [sp, #0x260]
L0526  str      q0, [sp, #0x250]
L0527  cbz      x0, L0806
L0528  ldr      q0, [sp, #0x250]
L0529  ldr      x9, [sp, #0x260]
L0530  ldrb     w3, [x8, #0x80]
L0531  add      x8, sp, #0x380
L0532  add      x2, sp, #0x320
L0533  mov      w4, wzr
L0534  mov      x5, xzr
L0535  str      q0, [sp, #0x320]
L0536  str      x9, [sp, #0x330]
L0537  bl       EntityDummyPoint::GetDummyPosition
L0538  ldr      x8, [sp, #0x390]
L0539  ldr      q0, [sp, #0x380]
L0540  cmp      w28, #8
L0541  str      x8, [sp, #0x470]
L0542  str      q0, [sp, #0x460]
L0543  str      x8, [x21, #0x20]
L0544  str      q0, [x21, #0x10]
L0545  b.eq     L0715
L0546  add      x20, sp, #0x238
L0547  cmp      w28, #7
L0548  add      x24, x21, #0x10
L0549  b.ne     L0757
L0550  ldr      x8, [x21, #0x28]
L0551  cbz      x8, L0806
L0552  ldr      x8, [x8, #0x30]
L0553  cbz      x8, L0806
L0554  ldr      x20, [x8, #0x10]
L0555  cbz      x20, L0806
L0556  ldr      w8, [x20, #0x18]
L0557  cmp      w8, #1
L0558  b.lt     L0118
L0559  add      x8, sp, #0x250
L0560  add      x12, x8, #0x39
L0561  add      x9, sp, #0x5c0
L0562  add      x10, sp, #0x6c0
L0563  add      x11, sp, #0x1a0
L0564  str      x12, [sp, #0x30]
L0565  add      x12, x8, #0x60
L0566  add      x8, x8, #0x79
L0567  mov      w22, wzr
L0568  stp      x8, x12, [sp, #0x20]
L0569  orr      x8, x9, #8
L0570  add      x27, x9, #0x20
L0571  orr      x26, x10, #7
L0572  add      x25, x11, #0x39
L0573  add      x29, x11, #0x60
L0574  add      x28, x11, #0x79
L0575  str      x8, [sp, #0x18]
L0576  adrp     x8, ext_00332
L0577  ldr      x8, [x8, #0x180]
L0578  mov      x0, x20
L0579  mov      w1, w22
L0580  ldr      x2, [x8]
L0581  bl       ext_00039
L0582  ldr      x10, [x19, #0x10]
L0583  cbz      x10, L0806
L0584  ldr      x8, [x21, #0x28]
L0585  cbz      x8, L0806
L0586  ldr      x9, [x19, #0x60]
L0587  cbz      x9, L0806
L0588  mov      x23, x0
L0589  ldr      x0, [x10, #0x68]
L0590  cbz      x0, L0806
L0591  ldr      x1, [x8, #0x38]
L0592  ldr      w3, [x19, #0x28]
L0593  ldr      x4, [x8, #0x20]
L0594  ldr      x5, [x9, #0x30]
L0595  mov      x2, x23
L0596  mov      x6, xzr
L0597  bl       SkillShootUtil::CanTriggerTarget
L0598  tbz      w0, #0, L0710
L0599  cbz      x23, L0806
L0600  ldr      x0, [x23, #0x28]
L0601  cbz      x0, L0806
L0602  add      x8, sp, #0x250
L0603  mov      x1, xzr
L0604  bl       ActorEntity::get_Position
L0605  ldr      q0, [sp, #0x250]
L0606  ldr      x8, [sp, #0x260]
L0607  adrp     x9, ext_00241
L0608  str      q0, [sp, #0x460]
L0609  str      x8, [sp, #0x470]
L0610  ldr      x8, [x24, #0x10]
L0611  ldr      q0, [x24]
L0612  ldr      x9, [x9, #0x828]
L0613  str      x8, [sp, #0x390]
L0614  str      q0, [sp, #0x380]
L0615  ldr      x0, [x9]
L0616  ldr      w8, [x0, #0xe0]
L0617  cbnz     w8, L0619
L0618  bl       ext_00016
L0619  ldr      x8, [sp, #0x470]
L0620  ldr      q0, [sp, #0x460]
L0621  ldr      q1, [sp, #0x380]
L0622  ldr      x9, [sp, #0x390]
L0623  str      x8, [sp, #0x310]
L0624  add      x8, sp, #0x250
L0625  add      x0, sp, #0x300
L0626  add      x1, sp, #0x2e0
L0627  mov      x2, xzr
L0628  str      q0, [sp, #0x300]
L0629  str      q1, [sp, #0x2e0]
L0630  str      x9, [sp, #0x2f0]
L0631  bl       MoveUtil::GetXZForward
L0632  ldr      x8, [sp, #0x260]
L0633  ldr      q0, [sp, #0x250]
L0634  mov      x0, x19
L0635  str      x8, [sp, #0x610]
L0636  add      x8, sp, #0x250
L0637  str      q0, [sp, #0x600]
L0638  bl       SkillRepeatBulletHandle::CreateFlyParam
L0639  ldp      x10, x9, [sp, #0x28]
L0640  ldr      x8, [sp, #0x250]
L0641  ldr      x11, [sp, #0x20]
L0642  ldr      q0, [x9]
L0643  ldur     q1, [x9, #0xf]
L0644  ldr      x9, [x10, #0x10]
L0645  str      x8, [sp, #0x5c0]
L0646  str      q0, [sp, #0x6c0]
L0647  ldr      q0, [x10]
L0648  add      x10, sp, #0x660
L0649  stur     q1, [x10, #0x6f]
L0650  ldr      q1, [x11]
L0651  ldur     x8, [x11, #0xf]
L0652  str      q0, [sp, #0x5a0]
L0653  str      x9, [sp, #0x5b0]
L0654  str      q1, [sp, #0x6a0]
L0655  stur     x8, [x10, #0x4f]
L0656  ldr      x8, [x24, #0x10]
L0657  ldr      q0, [x24]
L0658  ldr      x9, [sp, #0x610]
L0659  ldr      q1, [sp, #0x600]
L0660  ldr      x10, [sp, #0x18]
L0661  str      x8, [x10, #0x10]
L0662  str      q0, [x10]
L0663  str      x9, [x27, #0x10]
L0664  str      q1, [x27]
L0665  ldr      x23, [x23, #0x28]
L0666  mov      x8, x27
L0667  cbz      x23, L0806
L0668  add      x8, sp, #0x238
L0669  mov      x0, x23
L0670  mov      x1, xzr
L0671  bl       ActorEntity::get_Position
L0672  add      x9, sp, #0x238
L0673  ldr      x8, [sp, #0x248]
L0674  ldr      q0, [x9]
L0675  str      x8, [sp, #0x260]
L0676  str      q0, [sp, #0x250]
L0677  str      x8, [x26, #0x10]
L0678  str      q0, [x26]
L0679  ldr      x8, [x21, #0x28]
L0680  cbz      x8, L0806
L0681  ldr      q0, [sp, #0x5c0]
L0682  ldr      q1, [sp, #0x5e0]
L0683  ldr      q2, [sp, #0x5d0]
L0684  ldr      x9, [sp, #0x5f0]
L0685  add      x10, sp, #0x660
L0686  ldr      x1, [x8, #0x20]
L0687  stp      q0, q2, [sp, #0x1a0]
L0688  ldr      q0, [sp, #0x6c0]
L0689  str      q1, [sp, #0x1c0]
L0690  ldur     q1, [x10, #0x6f]
L0691  str      x9, [sp, #0x1d0]
L0692  mov      w11, #1
L0693  ldr      w3, [x8, #0x28]
L0694  strb     w11, [sp, #0x1d8]
L0695  stur     q1, [x25, #0xf]
L0696  ldr      q1, [sp, #0x5a0]
L0697  ldr      x8, [sp, #0x5b0]
L0698  str      q0, [x25]
L0699  ldr      q0, [sp, #0x6a0]
L0700  ldur     x9, [x10, #0x4f]
L0701  add      x2, sp, #0x1a0
L0702  mov      x0, x19
L0703  str      x23, [sp, #0x1f8]
L0704  str      x8, [x29, #0x10]
L0705  str      q1, [x29]
L0706  strb     w11, [sp, #0x218]
L0707  stur     x9, [x28, #0xf]
L0708  str      q0, [x28]
L0709  bl       SkillRepeatBulletHandle::CreateBulletInst
L0710  ldr      w8, [x20, #0x18]
L0711  add      w22, w22, #1
L0712  cmp      w22, w8
L0713  b.lt     L0576
L0714  b        L0118
L0715  ldr      x8, [x21, #0x28]
L0716  cbz      x8, L0806
L0717  ldr      x9, [x8, #0x20]
L0718  cbz      x9, L0806
L0719  ldr      x8, [x8, #0x10]
L0720  cbz      x8, L0806
L0721  ldr      x19, [x9, #0xb0]
L0722  ldr      x9, [x8, #0x28]
L0723  ldur     q0, [x8, #0x18]
L0724  ldr      x0, [x27]
L0725  adrp     x22, ext_00332
L0726  ldr      w20, [x8, #0x14]
L0727  ldr      x22, [x22, #0x1f0]
L0728  str      x9, [sp, #0x260]
L0729  str      q0, [sp, #0x250]
L0730  bl       ext_00004
L0731  ldr      x2, [x22]
L0732  mov      x1, x21
L0733  mov      x3, xzr
L0734  mov      x22, x0
L0735  bl       ext_00316
L0736  ldr      x8, [x21, #0x28]
L0737  cbz      x8, L0806
L0738  ldr      x8, [x8, #0x10]
L0739  cbz      x8, L0806
L0740  cbz      x19, L0806
L0741  ldr      w10, [x8, #0x38]
L0742  ldr      q0, [sp, #0x250]
L0743  ldr      x9, [sp, #0x260]
L0744  ldrb     w4, [x8, #0x80]
L0745  cmp      w10, #8
L0746  cset     w6, eq
L0747  add      x2, sp, #0x180
L0748  mov      x0, x19
L0749  mov      w1, w20
L0750  mov      x3, x22
L0751  mov      w5, wzr
L0752  mov      x7, xzr
L0753  str      q0, [sp, #0x180]
L0754  str      x9, [sp, #0x190]
L0755  bl       EntityDummyPoint::GetDummyPosition
L0756  b        L0118
L0757  add      x8, sp, #0x250
L0758  mov      x0, x19
L0759  bl       SkillRepeatBulletHandle::CreateFlyParam
L0760  add      x0, sp, #0x520
L0761  add      x1, sp, #0x250
L0762  mov      w2, #0x78
L0763  bl       ext_00159
L0764  ldur     q0, [x20, #0x91]
L0765  ldr      x8, [sp, #0x2d8]
L0766  str      q0, [sp, #0x680]
L0767  stur     x8, [x25, #0x2f]
L0768  ldr      x8, [x24, #0x10]
L0769  ldr      q0, [x24]
L0770  str      x8, [sp, #0x538]
L0771  add      x8, sp, #0x429
L0772  stur     q0, [x8, #0xff]
L0773  ldr      x8, [x21, #0x28]
L0774  cbz      x8, L0806
L0775  ldr      x0, [x8, #0x20]
L0776  cbz      x0, L0806
L0777  add      x8, sp, #0x460
L0778  mov      x1, xzr
L0779  bl       ActorEntity::get_Forward
L0780  ldr      x8, [sp, #0x470]
L0781  ldr      q0, [sp, #0x460]
L0782  str      x8, [sp, #0x260]
L0783  str      q0, [sp, #0x250]
L0784  str      q0, [sp, #0x540]
L0785  str      x8, [sp, #0x550]
L0786  ldr      x21, [x21, #0x28]
L0787  cbz      x21, L0806
L0788  ldr      x20, [x21, #0x20]
L0789  add      x0, sp, #0xf0
L0790  add      x1, sp, #0x520
L0791  mov      w2, #0x78
L0792  bl       ext_00159
L0793  ldur     x8, [x25, #0x2f]
L0794  ldr      w3, [x21, #0x28]
L0795  ldr      q0, [sp, #0x680]
L0796  mov      w9, #1
L0797  str      x8, [sp, #0x178]
L0798  add      x8, sp, #0x6a
L0799  add      x2, sp, #0xf0
L0800  mov      x0, x19
L0801  mov      x1, x20
L0802  strb     w9, [sp, #0x168]
L0803  stur     q0, [x8, #0xff]
L0804  bl       SkillRepeatBulletHandle::CreateBulletInst
L0805  b        L0118
L0806  bl       ext_00011
L0807  bl       ext_00158

; 100086  SkillRepeatBulletHandle::CreateTargetBullet(startPos, fireForward, bulletTarget, targetActor, caster, skillGid)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  sub      sp, sp, #0x1b0
L0007  mrs      x26, tpidr_el0
L0008  ldr      x8, [x26, #0x28]
L0009  add      x27, sp, #0xa0
L0010  movi     v0.2d, #0000000000000000
L0011  str      x8, [sp, #0x1a8]
L0012  str      xzr, [sp, #0x180]
L0013  stp      q0, q0, [sp, #0x160]
L0014  stp      q0, q0, [sp, #0x140]
L0015  str      q0, [sp, #0x130]
L0016  stp      xzr, xzr, [sp, #0x190]
L0017  stur     xzr, [x27, #0xff]
L0018  ldr      x8, [x0, #0x70]
L0019  cbz      x8, L0077
L0020  ldr      x8, [x8, #0x60]
L0021  cbz      x8, L0077
L0022  ldr      x28, [x8, #0x1c0]
L0023  add      x8, sp, #0xa0
L0024  mov      w19, w6
L0025  mov      x20, x5
L0026  mov      x22, x4
L0027  mov      x23, x3
L0028  mov      x24, x2
L0029  mov      x21, x0
L0030  mov      x25, x1
L0031  bl       SkillRepeatBulletHandle::CreateFlyParam
L0032  add      x0, sp, #0x130
L0033  add      x1, sp, #0xa0
L0034  mov      w2, #0x58
L0035  bl       ext_00159
L0036  ldur     q0, [x27, #0x79]
L0037  ldr      x8, [sp, #0x128]
L0038  ldr      x29, [sp, #0x108]
L0039  add      x0, sp, #0x10
L0040  str      q0, [sp, #0x190]
L0041  stur     x8, [x27, #0xff]
L0042  ldr      x8, [x25, #0x10]
L0043  ldr      q0, [x25]
L0044  add      x1, sp, #0x130
L0045  mov      w2, #0x58
L0046  str      x8, [sp, #0x148]
L0047  stur     q0, [x27, #0x98]
L0048  ldr      x8, [x24, #0x10]
L0049  ldr      q0, [x24]
L0050  str      x8, [sp, #0x160]
L0051  str      q0, [sp, #0x150]
L0052  bl       ext_00159
L0053  ldr      q0, [sp, #0x190]
L0054  ldur     x8, [x27, #0xff]
L0055  add      x2, sp, #0x10
L0056  mov      x0, x21
L0057  mov      x1, x20
L0058  mov      w3, w19
L0059  stp      x23, x28, [sp, #0x68]
L0060  stp      x29, x22, [sp, #0x78]
L0061  strb     wzr, [sp, #0x88]
L0062  stur     q0, [sp, #0x89]
L0063  str      x8, [sp, #0x98]
L0064  bl       SkillRepeatBulletHandle::CreateBulletInst
L0065  ldr      x8, [x26, #0x28]
L0066  ldr      x9, [sp, #0x1a8]
L0067  cmp      x8, x9
L0068  b.ne     L0078
L0069  add      sp, sp, #0x1b0
L0070  ldp      x29, x30, [sp, #0x50]
L0071  ldp      x20, x19, [sp, #0x40]
L0072  ldp      x22, x21, [sp, #0x30]
L0073  ldp      x24, x23, [sp, #0x20]
L0074  ldp      x26, x25, [sp, #0x10]
L0075  ldp      x28, x27, [sp], #0x60
L0076  ret
L0077  bl       ext_00011
L0078  bl       ext_00158

; 100087  SkillRepeatBulletHandle::CreateFlyParam()
L0000  sub      sp, sp, #0x150
L0001  str      x28, [sp, #0x120]
L0002  stp      x21, x20, [sp, #0x130]
L0003  stp      x19, x30, [sp, #0x140]
L0004  mov      x19, x0
L0005  add      x0, sp, #0x90
L0006  mov      w2, #0x90
L0007  mov      w1, wzr
L0008  mov      x20, x8
L0009  bl       ext_00157
L0010  ldr      x21, [x19, #0x70]
L0011  mov      x0, x19
L0012  bl       SkillRepeatBulletHandle::GetShareBulletFireLimit
L0013  mov      x1, x0
L0014  mov      x8, sp
L0015  mov      x0, x21
L0016  mov      x2, xzr
L0017  bl       CreatFlyBulletParam::CreateParam
L0018  add      x0, sp, #0x90
L0019  mov      x1, sp
L0020  mov      w2, #0x90
L0021  bl       ext_00159
L0022  add      x1, sp, #0x90
L0023  mov      w2, #0x90
L0024  mov      x0, x20
L0025  bl       ext_00159
L0026  ldp      x19, x30, [sp, #0x140]
L0027  ldp      x21, x20, [sp, #0x130]
L0028  ldr      x28, [sp, #0x120]
L0029  add      sp, sp, #0x150
L0030  ret

; 100088  SkillRepeatBulletHandle::OnTranslateFinish(caster, transId, skillGid)
L0000  ldr      x8, [x0]
L0001  mov      w2, w3
L0002  ldr      x4, [x8, #0x258]
L0003  ldr      x3, [x8, #0x260]
L0004  br       x4

; 100089  SkillRepeatBulletHandle::OnSelfTrigger(caster, skillGid)
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  sub      sp, sp, #0x430
L0007  mrs      x25, tpidr_el0
L0008  ldr      x8, [x25, #0x28]
L0009  adrp     x22, ext_00336
L0010  mov      w19, w2
L0011  mov      x20, x1
L0012  str      x8, [sp, #0x428]
L0013  ldrb     w8, [x22, #7]
L0014  mov      x21, x0
L0015  add      x26, sp, #0x3a0
L0016  tbnz     w8, #0, L0034
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x698]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0x9c8]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00332
L0024  ldr      x0, [x0, #0x1a0]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00001
L0027  ldr      x0, [x0, #0x688]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00001
L0030  ldr      x0, [x0, #0xf08]
L0031  bl       ext_00002
L0032  mov      w8, #1
L0033  strb     w8, [x22, #7]
L0034  movi     v0.2d, #0000000000000000
L0035  mov      x0, x20
L0036  mov      x1, xzr
L0037  mov      x2, xzr
L0038  str      xzr, [sp, #0x408]
L0039  str      xzr, [sp, #0x400]
L0040  str      xzr, [sp, #0x3f8]
L0041  str      xzr, [sp, #0x3f0]
L0042  str      xzr, [sp, #0x380]
L0043  str      xzr, [sp, #0x390]
L0044  str      xzr, [sp, #0x388]
L0045  str      xzr, [sp, #0x418]
L0046  str      xzr, [sp, #0x410]
L0047  stur     xzr, [x26, #0x7f]
L0048  str      xzr, [sp, #0x370]
L0049  str      xzr, [sp, #0x368]
L0050  str      xzr, [sp, #0x360]
L0051  str      xzr, [sp, #0x350]
L0052  str      xzr, [sp, #0x348]
L0053  str      xzr, [sp, #0x340]
L0054  str      xzr, [sp, #0x330]
L0055  str      xzr, [sp, #0x328]
L0056  str      xzr, [sp, #0x320]
L0057  str      xzr, [sp, #0x310]
L0058  str      xzr, [sp, #0x308]
L0059  str      xzr, [sp, #0x300]
L0060  str      xzr, [sp, #0x2f0]
L0061  str      xzr, [sp, #0x2e8]
L0062  stp      q0, q0, [sp, #0x3a0]
L0063  stp      q0, q0, [sp, #0x3c0]
L0064  str      q0, [sp, #0x3e0]
L0065  str      xzr, [sp, #0x2e0]
L0066  bl       ActorEntity::op_Equality
L0067  tbnz     w0, #0, L0386
L0068  ldr      x8, [x21, #0x70]
L0069  cbz      x8, L0398
L0070  ldr      x8, [x8, #0x60]
L0071  cbz      x8, L0398
L0072  ldr      x22, [x8, #0x70]
L0073  adrp     x27, ext_00001
L0074  ldr      x27, [x27, #0x688]
L0075  add      x8, sp, #0x3f8
L0076  mov      x1, x20
L0077  mov      x2, x22
L0078  add      x24, sp, #0x218
L0079  bl       SkillRepeatBulletHandle::GetStartPos
L0080  add      x8, sp, #0x250
L0081  mov      x0, x21
L0082  bl       SkillRepeatBulletHandle::CreateFlyParam
L0083  add      x0, sp, #0x3a0
L0084  add      x1, sp, #0x250
L0085  mov      w2, #0x58
L0086  bl       ext_00159
L0087  ldr      q0, [sp, #0x2b0]
L0088  ldr      x8, [sp, #0x2d8]
L0089  ldr      x9, [sp, #0x2c0]
L0090  ldur     q1, [x24, #0xb1]
L0091  ldur     q2, [x26, #0x58]
L0092  ldr      x10, [sp, #0x408]
L0093  ldr      x0, [x27]
L0094  str      q0, [sp, #0x380]
L0095  str      x9, [sp, #0x390]
L0096  str      q1, [sp, #0x410]
L0097  stur     x8, [x26, #0x7f]
L0098  stur     q2, [x26, #8]
L0099  str      x10, [sp, #0x3b8]
L0100  ldr      w8, [x0, #0xe0]
L0101  ldr      x23, [sp, #0x2a8]
L0102  cbnz     w8, L0105
L0103  bl       ext_00016
L0104  ldr      x0, [x27]
L0105  ldr      x8, [x0, #0xb8]
L0106  ldr      x9, [x8, #0xd8]
L0107  ldur     q0, [x8, #0xc8]
L0108  str      x9, [sp, #0x370]
L0109  str      q0, [sp, #0x360]
L0110  cbz      x22, L0398
L0111  ldr      w8, [x22, #0x38]
L0112  cmp      w8, #6
L0113  b.eq     L0151
L0114  cmp      w8, #1
L0115  b.eq     L0119
L0116  cbnz     w8, L0274
L0117  cbnz     x20, L0144
L0118  b        L0398
L0119  cbz      x20, L0398
L0120  adrp     x9, ext_00001
L0121  ldr      x9, [x9, #0x9c8]
L0122  ldr      x8, [x20]
L0123  ldr      x10, [x9]
L0124  ldrb     w9, [x8, #0x130]
L0125  ldrb     w11, [x10, #0x130]
L0126  cmp      w9, w11
L0127  b.lo     L0133
L0128  ldr      x12, [x8, #0xc8]
L0129  add      x11, x12, x11, lsl #3
L0130  ldur     x11, [x11, #-8]
L0131  cmp      x11, x10
L0132  b.eq     L0181
L0133  adrp     x10, ext_00001
L0134  ldr      x10, [x10, #0xf08]
L0135  ldr      x10, [x10]
L0136  ldrb     w11, [x10, #0x130]
L0137  cmp      w9, w11
L0138  b.lo     L0144
L0139  ldr      x9, [x8, #0xc8]
L0140  add      x9, x9, x11, lsl #3
L0141  ldur     x9, [x9, #-8]
L0142  cmp      x9, x10
L0143  b.eq     L0225
L0144  add      x8, sp, #0x250
L0145  mov      x0, x20
L0146  mov      x1, xzr
L0147  bl       ActorEntity::get_Forward
L0148  ldr      q0, [sp, #0x250]
L0149  ldr      x8, [sp, #0x260]
L0150  b        L0272
L0151  cbz      x20, L0398
L0152  add      x8, sp, #0x250
L0153  mov      x0, x20
L0154  mov      x1, xzr
L0155  bl       ActorEntity::get_Forward
L0156  ldr      q0, [sp, #0x250]
L0157  ldr      x8, [sp, #0x260]
L0158  mov      x0, x20
L0159  mov      x1, xzr
L0160  str      q0, [sp, #0x300]
L0161  str      x8, [sp, #0x310]
L0162  bl       ActorEntityHelper::GetEnemySide
L0163  ldur     q0, [x26, #0x58]
L0164  ldr      x8, [sp, #0x408]
L0165  mov      x5, x0
L0166  and      x2, x1, #0xffffffff
L0167  str      q0, [sp, #0x100]
L0168  str      x8, [sp, #0x110]
L0169  ldr      x4, [x21, #0x68]
L0170  add      x3, sp, #0x100
L0171  add      x6, sp, #0x300
L0172  mov      x0, x21
L0173  mov      x1, x5
L0174  mov      x5, xzr
L0175  mov      w7, wzr
L0176  bl       SkillRepeatBulletHandle::FindNearEnemyDir
L0177  ldr      q0, [sp, #0x300]
L0178  ldr      x8, [sp, #0x310]
L0179  mov      x23, x0
L0180  b        L0272
L0181  ldr      x9, [x8, #0x288]
L0182  ldr      x1, [x8, #0x290]
L0183  add      x8, sp, #0x230
L0184  mov      x0, x20
L0185  blr      x9
L0186  ldr      q0, [sp, #0x230]
L0187  ldr      x8, [sp, #0x240]
L0188  ldr      x0, [x27]
L0189  str      q0, [sp, #0x250]
L0190  str      x8, [sp, #0x260]
L0191  ldr      x8, [x22, #0x50]
L0192  ldr      q0, [x22, #0x40]
L0193  str      x8, [sp, #0x240]
L0194  str      q0, [sp, #0x230]
L0195  ldr      w8, [x0, #0xe0]
L0196  cbnz     w8, L0198
L0197  bl       ext_00016
L0198  ldr      x8, [sp, #0x260]
L0199  ldr      q0, [sp, #0x250]
L0200  ldr      q1, [sp, #0x230]
L0201  ldr      x9, [sp, #0x240]
L0202  str      x8, [sp, #0x210]
L0203  add      x8, sp, #0x218
L0204  add      x0, sp, #0x200
L0205  add      x1, sp, #0x1e0
L0206  mov      x2, xzr
L0207  str      q0, [sp, #0x200]
L0208  str      q1, [sp, #0x1e0]
L0209  str      x9, [sp, #0x1f0]
L0210  bl       TSVector::op_Addition
L0211  ldr      x8, [sp, #0x228]
L0212  ldr      q0, [x24]
L0213  ldur     q1, [x26, #0x58]
L0214  ldr      x9, [sp, #0x408]
L0215  str      x8, [sp, #0x350]
L0216  str      x8, [sp, #0x1d0]
L0217  add      x8, sp, #0x218
L0218  add      x0, sp, #0x1c0
L0219  add      x1, sp, #0x1a0
L0220  str      q0, [sp, #0x340]
L0221  str      q0, [sp, #0x1c0]
L0222  str      q1, [sp, #0x1a0]
L0223  str      x9, [sp, #0x1b0]
L0224  b        L0268
L0225  ldr      x9, [x8, #0x288]
L0226  ldr      x1, [x8, #0x290]
L0227  add      x8, sp, #0x230
L0228  mov      x0, x20
L0229  blr      x9
L0230  ldr      q0, [sp, #0x230]
L0231  ldr      x8, [sp, #0x240]
L0232  ldr      x0, [x27]
L0233  str      q0, [sp, #0x250]
L0234  str      x8, [sp, #0x260]
L0235  ldr      x8, [x22, #0x50]
L0236  ldr      q0, [x22, #0x40]
L0237  str      x8, [sp, #0x240]
L0238  str      q0, [sp, #0x230]
L0239  ldr      w8, [x0, #0xe0]
L0240  cbnz     w8, L0242
L0241  bl       ext_00016
L0242  ldr      x8, [sp, #0x260]
L0243  ldr      q0, [sp, #0x250]
L0244  ldr      q1, [sp, #0x230]
L0245  ldr      x9, [sp, #0x240]
L0246  str      x8, [sp, #0x190]
L0247  add      x8, sp, #0x218
L0248  add      x0, sp, #0x180
L0249  add      x1, sp, #0x160
L0250  mov      x2, xzr
L0251  str      q0, [sp, #0x180]
L0252  str      q1, [sp, #0x160]
L0253  str      x9, [sp, #0x170]
L0254  bl       TSVector::op_Addition
L0255  ldr      x8, [sp, #0x228]
L0256  ldr      q0, [x24]
L0257  ldur     q1, [x26, #0x58]
L0258  ldr      x9, [sp, #0x408]
L0259  str      x8, [sp, #0x330]
L0260  str      q0, [sp, #0x320]
L0261  str      q0, [sp, #0x140]
L0262  str      x8, [sp, #0x150]
L0263  str      q1, [sp, #0x120]
L0264  str      x9, [sp, #0x130]
L0265  add      x8, sp, #0x218
L0266  add      x0, sp, #0x140
L0267  add      x1, sp, #0x120
L0268  mov      x2, xzr
L0269  bl       TSVector::op_Subtraction
L0270  ldr      q0, [x24]
L0271  ldr      x8, [sp, #0x228]
L0272  str      q0, [sp, #0x360]
L0273  str      x8, [sp, #0x370]
L0274  adrp     x27, ext_00001
L0275  ldr      x27, [x27, #0x698]
L0276  ldr      x24, [x22, #0x70]
L0277  ldr      x0, [x27]
L0278  ldr      w8, [x0, #0xe0]
L0279  cbnz     w8, L0282
L0280  bl       ext_00016
L0281  ldr      x0, [x27]
L0282  ldr      x8, [x0, #0xb8]
L0283  mov      x0, x24
L0284  mov      x2, xzr
L0285  ldr      x1, [x8, #0x30]
L0286  bl       FP::op_Inequality
L0287  tbz      w0, #0, L0301
L0288  ldr      q0, [sp, #0x360]
L0289  ldr      x8, [sp, #0x370]
L0290  add      x0, sp, #0xe0
L0291  mov      x2, xzr
L0292  str      q0, [sp, #0xe0]
L0293  str      x8, [sp, #0xf0]
L0294  ldr      x1, [x22, #0x70]
L0295  add      x8, sp, #0x250
L0296  bl       TSQuaternionUtil::RotateYAxis
L0297  ldr      q0, [sp, #0x250]
L0298  ldr      x8, [sp, #0x260]
L0299  str      q0, [sp, #0x360]
L0300  str      x8, [sp, #0x370]
L0301  ldr      w8, [x22, #0x10]
L0302  cmp      w8, #3
L0303  b.eq     L0317
L0304  ldr      q0, [sp, #0x360]
L0305  ldr      x8, [sp, #0x370]
L0306  str      q0, [sp, #0x250]
L0307  str      x8, [sp, #0x260]
L0308  cbz      x20, L0398
L0309  ldr      q0, [sp, #0x250]
L0310  ldr      x8, [sp, #0x260]
L0311  add      x1, sp, #0xc0
L0312  mov      x0, x20
L0313  mov      x2, xzr
L0314  str      q0, [sp, #0xc0]
L0315  str      x8, [sp, #0xd0]
L0316  bl       ActorEntity::set_Forward
L0317  ldr      q0, [sp, #0x360]
L0318  ldr      x8, [sp, #0x370]
L0319  str      q0, [sp, #0x3c0]
L0320  str      x8, [sp, #0x3d0]
L0321  ldr      x8, [x21, #0x60]
L0322  cbz      x8, L0398
L0323  ldr      x8, [x8, #0x60]
L0324  cbz      x8, L0398
L0325  ldrb     w8, [x8, #0x158]
L0326  cbz      w8, L0366
L0327  ldr      x0, [x27]
L0328  ldr      x24, [x22, #0x78]
L0329  ldr      w8, [x0, #0xe0]
L0330  cbnz     w8, L0333
L0331  bl       ext_00016
L0332  ldr      x0, [x27]
L0333  ldr      x8, [x0, #0xb8]
L0334  mov      x0, x24
L0335  mov      x2, xzr
L0336  ldr      x1, [x8, #0x30]
L0337  bl       FP::op_GreaterThan
L0338  tbz      w0, #0, L0366
L0339  cbz      x20, L0398
L0340  add      x8, sp, #0x250
L0341  mov      x0, x20
L0342  mov      x1, xzr
L0343  bl       ActorEntity::get_Forward
L0344  ldr      q0, [sp, #0x250]
L0345  ldr      x8, [sp, #0x260]
L0346  mov      x0, x20
L0347  mov      x1, xzr
L0348  str      q0, [sp, #0x2e0]
L0349  str      x8, [sp, #0x2f0]
L0350  bl       ActorEntityHelper::GetEnemySide
L0351  ldur     q0, [x26, #0x58]
L0352  ldr      x8, [sp, #0x408]
L0353  mov      x5, x0
L0354  and      x2, x1, #0xffffffff
L0355  str      q0, [sp, #0xa0]
L0356  str      x8, [sp, #0xb0]
L0357  ldr      x4, [x22, #0x78]
L0358  add      x3, sp, #0xa0
L0359  add      x6, sp, #0x2e0
L0360  mov      x0, x21
L0361  mov      x1, x5
L0362  mov      x5, xzr
L0363  mov      w7, wzr
L0364  bl       SkillRepeatBulletHandle::FindNearEnemyDir
L0365  mov      x23, x0
L0366  add      x0, sp, #0x10
L0367  add      x1, sp, #0x3a0
L0368  mov      w2, #0x58
L0369  bl       ext_00159
L0370  ldr      q0, [sp, #0x380]
L0371  ldr      x8, [sp, #0x390]
L0372  ldr      q1, [sp, #0x410]
L0373  ldur     x10, [x26, #0x7f]
L0374  mov      w9, #1
L0375  add      x2, sp, #0x10
L0376  mov      x0, x21
L0377  mov      x1, x20
L0378  mov      w3, w19
L0379  str      x23, [sp, #0x68]
L0380  strb     w9, [sp, #0x88]
L0381  str      q0, [sp, #0x70]
L0382  str      x8, [sp, #0x80]
L0383  stur     q1, [sp, #0x89]
L0384  str      x10, [sp, #0x98]
L0385  bl       SkillRepeatBulletHandle::CreateBulletInst
L0386  ldr      x8, [x25, #0x28]
L0387  ldr      x9, [sp, #0x428]
L0388  cmp      x8, x9
L0389  b.ne     L0399
L0390  add      sp, sp, #0x430
L0391  ldp      x19, x30, [sp, #0x50]
L0392  ldp      x21, x20, [sp, #0x40]
L0393  ldp      x23, x22, [sp, #0x30]
L0394  ldp      x25, x24, [sp, #0x20]
L0395  ldp      x27, x26, [sp, #0x10]
L0396  ldr      x28, [sp], #0x60
L0397  ret
L0398  bl       ext_00011
L0399  bl       ext_00158

; 100090  SkillRepeatBulletHandle::OnScreenEdgeTrigger(caster, screenEdgeData, skillGid)
L0000  sub      sp, sp, #0x190
L0001  stp      x28, x24, [sp, #0x150]
L0002  stp      x23, x22, [sp, #0x160]
L0003  stp      x21, x20, [sp, #0x170]
L0004  stp      x19, x30, [sp, #0x180]
L0005  adrp     x24, ext_00336
L0006  ldrb     w8, [x24, #8]
L0007  mov      w22, w3
L0008  mov      x20, x2
L0009  mov      x21, x1
L0010  mov      x19, x0
L0011  add      x23, sp, #0xb8
L0012  tbnz     w8, #0, L0036
L0013  adrp     x0, ext_00023
L0014  ldr      x0, [x0, #0x498]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00018
L0017  ldr      x0, [x0, #0xb58]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00241
L0020  ldr      x0, [x0, #0xb40]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00332
L0023  ldr      x0, [x0, #0x1a0]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00001
L0026  ldr      x0, [x0, #0x688]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00137
L0029  ldr      x0, [x0, #0x148]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00332
L0032  ldr      x0, [x0, #0x1b8]
L0033  bl       ext_00002
L0034  mov      w8, #1
L0035  strb     w8, [x24, #8]
L0036  movi     v0.2d, #0000000000000000
L0037  mov      x0, x21
L0038  mov      x1, xzr
L0039  mov      x2, xzr
L0040  stp      xzr, xzr, [sp, #0x118]
L0041  str      xzr, [sp, #0x110]
L0042  stur     q0, [x23, #0x88]
L0043  stur     q0, [x23, #0x78]
L0044  str      x20, [sp, #0x128]
L0045  stp      x19, x21, [sp, #0x138]
L0046  str      w22, [sp, #0x14c]
L0047  bl       ActorEntity::op_Equality
L0048  tbnz     w0, #0, L0196
L0049  ldr      x8, [x19, #0x60]
L0050  cbz      x8, L0202
L0051  ldr      x8, [x8, #0x60]
L0052  cbz      x8, L0202
L0053  ldr      x22, [x8, #0x70]
L0054  strb     wzr, [sp, #0x148]
L0055  str      x22, [sp, #0x130]
L0056  cbz      x22, L0202
L0057  ldr      w8, [x22, #0x10]
L0058  cbz      w8, L0110
L0059  cmp      w8, #2
L0060  b.ne     L0142
L0061  cbz      x20, L0202
L0062  ldr      x8, [x20, #0x28]
L0063  ldur     q0, [x20, #0x18]
L0064  adrp     x9, ext_00001
L0065  ldr      x9, [x9, #0x688]
L0066  str      x8, [sp, #0x100]
L0067  str      q0, [sp, #0xf0]
L0068  ldr      x8, [x20, #0x40]
L0069  ldr      q0, [x20, #0x30]
L0070  ldr      x0, [x9]
L0071  str      x8, [sp, #0xe0]
L0072  str      q0, [sp, #0xd0]
L0073  ldr      w8, [x0, #0xe0]
L0074  ldr      x20, [x22, #0x30]
L0075  cbnz     w8, L0077
L0076  bl       ext_00016
L0077  ldr      x8, [sp, #0xe0]
L0078  ldr      q0, [sp, #0xd0]
L0079  add      x0, sp, #0xa0
L0080  mov      x1, x20
L0081  str      x8, [sp, #0xb0]
L0082  add      x8, sp, #0xb8
L0083  mov      x2, xzr
L0084  str      q0, [sp, #0xa0]
L0085  bl       TSVector::op_Multiply
L0086  ldr      x8, [sp, #0xc8]
L0087  ldr      q0, [x23]
L0088  ldr      q1, [sp, #0xf0]
L0089  ldr      x9, [sp, #0x100]
L0090  str      x8, [sp, #0x70]
L0091  add      x8, sp, #0xb8
L0092  add      x0, sp, #0x80
L0093  add      x1, sp, #0x60
L0094  mov      x2, xzr
L0095  str      q0, [sp, #0x60]
L0096  str      q1, [sp, #0x80]
L0097  str      x9, [sp, #0x90]
L0098  bl       TSVector::op_Addition
L0099  ldr      x8, [sp, #0xc8]
L0100  ldr      q0, [x23]
L0101  add      x1, sp, #0x40
L0102  add      x3, sp, #0x128
L0103  mov      w2, #1
L0104  mov      x0, x19
L0105  str      x8, [sp, #0x120]
L0106  str      q0, [sp, #0x110]
L0107  str      q0, [sp, #0x40]
L0108  str      x8, [sp, #0x50]
L0109  b        L0140
L0110  cbz      x21, L0202
L0111  ldr      x0, [x21, #0xb0]
L0112  ldr      x8, [x22, #0x28]
L0113  ldur     q0, [x22, #0x18]
L0114  ldr      w1, [x22, #0x14]
L0115  str      x8, [sp, #0x100]
L0116  str      q0, [sp, #0xf0]
L0117  cbz      x0, L0202
L0118  ldr      x8, [sp, #0x100]
L0119  ldr      q0, [sp, #0xf0]
L0120  ldrb     w3, [x22, #0x80]
L0121  add      x2, sp, #0x20
L0122  str      x8, [sp, #0x30]
L0123  add      x8, sp, #0xd0
L0124  mov      w4, wzr
L0125  mov      x5, xzr
L0126  str      q0, [sp, #0x20]
L0127  bl       EntityDummyPoint::GetDummyPosition
L0128  ldr      x8, [sp, #0xe0]
L0129  ldr      q0, [sp, #0xd0]
L0130  mov      w9, #1
L0131  mov      x1, sp
L0132  add      x3, sp, #0x128
L0133  mov      x0, x19
L0134  mov      w2, wzr
L0135  strb     w9, [sp, #0x148]
L0136  str      x8, [sp, #0x120]
L0137  str      q0, [sp, #0x110]
L0138  str      q0, [sp]
L0139  str      x8, [sp, #0x10]
L0140  bl       SkillRepeatBulletHandle::<OnScreenEdgeTrigger>g__CreateBulletForStartPos|13_0
L0141  b        L0196
L0142  adrp     x8, ext_00018
L0143  ldr      x8, [x8, #0xb58]
L0144  adrp     x21, ext_00241
L0145  mov      w1, #2
L0146  ldr      x0, [x8]
L0147  ldr      x21, [x21, #0xb40]
L0148  bl       ext_00007
L0149  mov      x20, x0
L0150  ldr      w8, [x22, #0x10]
L0151  ldr      x0, [x21]
L0152  add      x1, sp, #0xf0
L0153  str      w8, [sp, #0xf0]
L0154  bl       ext_00040
L0155  cbz      x20, L0202
L0156  mov      x21, x0
L0157  cbz      x0, L0163
L0158  ldr      x8, [x20]
L0159  mov      x0, x21
L0160  ldr      x1, [x8, #0x40]
L0161  bl       ext_00019
L0162  cbz      x0, L0204
L0163  ldr      w8, [x20, #0x18]
L0164  cbz      w8, L0203
L0165  adrp     x8, ext_00137
L0166  ldr      x8, [x8, #0x148]
L0167  str      x21, [x20, #0x20]
L0168  ldr      w9, [x19, #0x28]
L0169  add      x1, sp, #0xd0
L0170  ldr      x0, [x8]
L0171  str      w9, [sp, #0xd0]
L0172  bl       ext_00040
L0173  mov      x19, x0
L0174  cbz      x0, L0180
L0175  ldr      x8, [x20]
L0176  mov      x0, x19
L0177  ldr      x1, [x8, #0x40]
L0178  bl       ext_00019
L0179  cbz      x0, L0204
L0180  ldr      w8, [x20, #0x18]
L0181  cmp      w8, #1
L0182  b.ls     L0203
L0183  adrp     x8, ext_00023
L0184  ldr      x8, [x8, #0x498]
L0185  str      x19, [x20, #0x28]
L0186  adrp     x19, ext_00332
L0187  ldr      x0, [x8]
L0188  ldr      w8, [x0, #0xe0]
L0189  ldr      x19, [x19, #0x1b8]
L0190  cbnz     w8, L0192
L0191  bl       ext_00016
L0192  ldr      x0, [x19]
L0193  mov      x1, x20
L0194  mov      x2, xzr
L0195  bl       ext_00070
L0196  ldp      x19, x30, [sp, #0x180]
L0197  ldp      x21, x20, [sp, #0x170]
L0198  ldp      x23, x22, [sp, #0x160]
L0199  ldp      x28, x24, [sp, #0x150]
L0200  add      sp, sp, #0x190
L0201  ret
L0202  bl       ext_00011
L0203  bl       ext_00012
L0204  bl       ext_00020
L0205  mov      x1, xzr
L0206  bl       ext_00021

; 100091  SkillRepeatBulletHandle::CreateBulletInst(casterActor, flyParam, skillGid)
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  sub      sp, sp, #0x220
L0007  adrp     x23, ext_00336
L0008  ldrb     w8, [x23, #9]
L0009  mov      w21, w3
L0010  mov      x20, x2
L0011  mov      x22, x1
L0012  mov      x19, x0
L0013  tbnz     w8, #0, L0040
L0014  adrp     x0, ext_00023
L0015  ldr      x0, [x0, #0xb28]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00023
L0018  ldr      x0, [x0, #0x498]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00018
L0021  ldr      x0, [x0, #0xb58]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00332
L0024  ldr      x0, [x0, #0x1c0]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00332
L0027  ldr      x0, [x0, #0x1c8]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00137
L0030  ldr      x0, [x0, #0x148]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00332
L0033  ldr      x0, [x0, #0x1d0]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00194
L0036  ldr      x0, [x0, #0x568]
L0037  bl       ext_00002
L0038  mov      w8, #1
L0039  strb     w8, [x23, #9]
L0040  movi     v0.2d, #0000000000000000
L0041  str      xzr, [sp, #0x210]
L0042  stp      q0, q0, [sp, #0x1f0]
L0043  str      q0, [sp, #0x1e0]
L0044  ldr      x8, [x19, #0x10]
L0045  cbz      x8, L0228
L0046  ldr      x25, [x8, #0x70]
L0047  ldr      w23, [x19, #0x28]
L0048  ldr      x24, [x19, #0x30]
L0049  mov      x0, x19
L0050  mov      w1, w21
L0051  bl       SkillElementRepeatHandle::GetDamageRate
L0052  cbz      x25, L0228
L0053  mov      x4, x0
L0054  add      x8, sp, #0x1a8
L0055  mov      x0, x25
L0056  mov      x1, x22
L0057  mov      w2, w23
L0058  mov      x3, x24
L0059  mov      w5, w21
L0060  mov      x6, xzr
L0061  add      x26, sp, #0x1a8
L0062  bl       BulletMgr::CreateBaseParam
L0063  ldr      x8, [sp, #0x1d8]
L0064  ldp      q1, q0, [x26, #0x10]
L0065  ldr      q2, [x26]
L0066  add      x0, x19, #0xc0
L0067  mov      w2, #0x90
L0068  mov      x1, x20
L0069  str      x8, [sp, #0x210]
L0070  stp      q1, q0, [sp, #0x1f0]
L0071  str      q2, [sp, #0x1e0]
L0072  str      x8, [x19, #0xb8]
L0073  stur     q0, [x19, #0xa8]
L0074  stur     q1, [x19, #0x98]
L0075  stur     q2, [x19, #0x88]
L0076  bl       ext_00307
L0077  str      wzr, [x19, #0x7c]
L0078  ldrb     w9, [x19, #0x78]
L0079  ldr      x8, [x20]
L0080  strb     w9, [x20, #0x88]
L0081  cbz      x8, L0228
L0082  ldr      x8, [x8, #0x60]
L0083  cbz      x8, L0228
L0084  ldr      x9, [x8, #0xe8]
L0085  cbz      x9, L0228
L0086  adrp     x27, ext_00018
L0087  adrp     x26, ext_00137
L0088  ldr      x27, [x27, #0xb58]
L0089  ldr      x26, [x26, #0x148]
L0090  ldr      w10, [x9, #0x48]
L0091  adrp     x23, ext_00023
L0092  adrp     x22, ext_00332
L0093  adrp     x25, ext_00023
L0094  adrp     x24, ext_00194
L0095  ldr      x23, [x23, #0x498]
L0096  ldr      x22, [x22, #0x1d0]
L0097  ldr      x25, [x25, #0xb28]
L0098  ldr      x24, [x24, #0x568]
L0099  cmp      w10, #1
L0100  b.le     L0141
L0101  ldrb     w9, [x9, #0x70]
L0102  cbz      w9, L0141
L0103  mov      x21, x19
L0104  ldr      x0, [x21, #0x80]!
L0105  mov      x1, xzr
L0106  bl       FTimer::IsNull
L0107  tbz      w0, #0, L0175
L0108  ldp      q1, q0, [sp, #0x1e0]
L0109  ldr      q2, [sp, #0x200]
L0110  ldr      x8, [sp, #0x210]
L0111  add      x0, sp, #0xe0
L0112  mov      w2, #0x90
L0113  mov      x1, x20
L0114  stp      q1, q0, [sp, #0x170]
L0115  str      q2, [sp, #0x190]
L0116  str      x8, [sp, #0x1a0]
L0117  bl       ext_00159
L0118  ldr      w3, [x19, #0x7c]
L0119  add      x0, sp, #0x170
L0120  add      x1, sp, #0xe0
L0121  mov      x2, xzr
L0122  mov      x4, xzr
L0123  bl       SkillBulletHandle::CreateBullet
L0124  cmp      w0, #1
L0125  b.lt     L0220
L0126  ldr      w9, [x19, #0x7c]
L0127  ldr      x8, [x19, #0x10]
L0128  add      w9, w9, #1
L0129  str      w9, [x19, #0x7c]
L0130  cbz      x8, L0228
L0131  ldr      x9, [x20]
L0132  cbz      x9, L0228
L0133  ldr      x9, [x9, #0x60]
L0134  cbz      x9, L0228
L0135  adrp     x23, ext_00332
L0136  ldr      x22, [x8, #0x58]
L0137  ldr      x20, [x9, #0xd8]
L0138  ldr      x0, [x25]
L0139  ldr      x23, [x23, #0x1c0]
L0140  b        L0160
L0141  ldr      w8, [x8, #0xd0]
L0142  cmp      w8, #1
L0143  b.lt     L0204
L0144  mov      x21, x19
L0145  ldr      x0, [x21, #0x80]!
L0146  mov      x1, xzr
L0147  bl       FTimer::IsNull
L0148  tbz      w0, #0, L0175
L0149  ldr      x8, [x19, #0x10]
L0150  cbz      x8, L0228
L0151  ldr      x9, [x20]
L0152  cbz      x9, L0228
L0153  ldr      x9, [x9, #0x60]
L0154  cbz      x9, L0228
L0155  adrp     x23, ext_00332
L0156  ldr      x22, [x8, #0x58]
L0157  ldr      x20, [x9, #0xd8]
L0158  ldr      x0, [x25]
L0159  ldr      x23, [x23, #0x1c8]
L0160  bl       ext_00004
L0161  ldr      x2, [x23]
L0162  mov      x1, x19
L0163  mov      x3, xzr
L0164  mov      x23, x0
L0165  bl       ext_00024
L0166  cbz      x22, L0228
L0167  ldr      x2, [x24]
L0168  mov      x0, x22
L0169  mov      x1, x21
L0170  mov      x3, x20
L0171  mov      x4, x23
L0172  mov      x5, xzr
L0173  bl       FTimerMgr::CreateLoopTimer
L0174  b        L0220
L0175  ldr      x0, [x27]
L0176  mov      w1, #1
L0177  bl       ext_00007
L0178  mov      x20, x0
L0179  ldr      w8, [x19, #0x28]
L0180  ldr      x0, [x26]
L0181  add      x1, sp, #0x1a8
L0182  str      w8, [sp, #0x1a8]
L0183  bl       ext_00040
L0184  cbz      x20, L0228
L0185  mov      x19, x0
L0186  cbz      x0, L0192
L0187  ldr      x8, [x20]
L0188  mov      x0, x19
L0189  ldr      x1, [x8, #0x40]
L0190  bl       ext_00019
L0191  cbz      x0, L0230
L0192  ldr      w8, [x20, #0x18]
L0193  cbz      w8, L0229
L0194  str      x19, [x20, #0x20]
L0195  ldr      x0, [x23]
L0196  ldr      w8, [x0, #0xe0]
L0197  cbnz     w8, L0199
L0198  bl       ext_00016
L0199  ldr      x0, [x22]
L0200  mov      x1, x20
L0201  mov      x2, xzr
L0202  bl       ext_00262
L0203  b        L0220
L0204  ldp      q1, q0, [sp, #0x1e0]
L0205  ldr      q2, [sp, #0x200]
L0206  ldr      x8, [sp, #0x210]
L0207  add      x0, sp, #0x10
L0208  mov      w2, #0x90
L0209  mov      x1, x20
L0210  stp      q1, q0, [sp, #0xa0]
L0211  str      q2, [sp, #0xc0]
L0212  str      x8, [sp, #0xd0]
L0213  bl       ext_00159
L0214  add      x0, sp, #0xa0
L0215  add      x1, sp, #0x10
L0216  mov      x2, xzr
L0217  mov      w3, wzr
L0218  mov      x4, xzr
L0219  bl       SkillBulletHandle::CreateBullet
L0220  add      sp, sp, #0x220
L0221  ldp      x19, x30, [sp, #0x50]
L0222  ldp      x21, x20, [sp, #0x40]
L0223  ldp      x23, x22, [sp, #0x30]
L0224  ldp      x25, x24, [sp, #0x20]
L0225  ldp      x27, x26, [sp, #0x10]
L0226  ldr      x28, [sp], #0x60
L0227  ret
L0228  bl       ext_00011
L0229  bl       ext_00012
L0230  bl       ext_00020
L0231  mov      x1, xzr
L0232  bl       ext_00021

; 100092  SkillRepeatBulletHandle::FireForFullSeq()
L0000  sub      sp, sp, #0x170
L0001  str      x28, [sp, #0x140]
L0002  stp      x21, x20, [sp, #0x150]
L0003  stp      x19, x30, [sp, #0x160]
L0004  ldr      x9, [x0, #0x90]
L0005  cbz      x9, L0071
L0006  ldr      x8, [x0, #0x70]
L0007  mov      x19, x0
L0008  cbz      x8, L0071
L0009  ldr      x8, [x8, #0x60]
L0010  cbz      x8, L0071
L0011  ldr      x8, [x8, #0x70]
L0012  cbz      x8, L0071
L0013  ldr      x0, [x9, #0xb0]
L0014  ldr      x9, [x8, #0x28]
L0015  ldur     q0, [x8, #0x18]
L0016  ldr      w1, [x8, #0x14]
L0017  str      x9, [sp, #0x130]
L0018  str      q0, [sp, #0x120]
L0019  cbz      x0, L0071
L0020  ldr      q0, [sp, #0x120]
L0021  ldr      x9, [sp, #0x130]
L0022  ldrb     w3, [x8, #0x80]
L0023  add      x8, sp, #0xe8
L0024  add      x2, sp, #0xd0
L0025  mov      w4, wzr
L0026  mov      x5, xzr
L0027  add      x20, x19, #0xc0
L0028  add      x21, x19, #0x88
L0029  str      q0, [sp, #0xd0]
L0030  str      x9, [sp, #0xe0]
L0031  bl       EntityDummyPoint::GetDummyPosition
L0032  ldr      x8, [sp, #0xf8]
L0033  ldur     q0, [sp, #0xe8]
L0034  mov      x0, sp
L0035  mov      w2, #0x90
L0036  str      x8, [sp, #0x110]
L0037  str      q0, [sp, #0x100]
L0038  str      x8, [x19, #0xd8]
L0039  stur     q0, [x19, #0xc8]
L0040  ldr      x8, [x21, #0x30]
L0041  ldp      q1, q0, [x21, #0x10]
L0042  ldr      q2, [x21]
L0043  mov      x1, x20
L0044  str      x8, [sp, #0xc0]
L0045  stp      q1, q0, [sp, #0xa0]
L0046  str      q2, [sp, #0x90]
L0047  bl       ext_00159
L0048  add      x0, sp, #0x90
L0049  mov      x1, sp
L0050  mov      x2, xzr
L0051  mov      w3, wzr
L0052  mov      x4, xzr
L0053  bl       SkillBulletHandle::CreateBullet
L0054  ldr      w8, [x19, #0x7c]
L0055  ldr      x9, [x19, #0xc0]
L0056  add      w8, w8, #1
L0057  str      w8, [x19, #0x7c]
L0058  cbz      x9, L0071
L0059  ldr      x9, [x9, #0x60]
L0060  cbz      x9, L0071
L0061  ldr      w9, [x9, #0xd0]
L0062  cmp      w8, w9
L0063  b.le     L0066
L0064  mov      x0, x19
L0065  bl       SkillRepeatBulletHandle::DestroySeqTimer
L0066  ldp      x19, x30, [sp, #0x160]
L0067  ldp      x21, x20, [sp, #0x150]
L0068  ldr      x28, [sp, #0x140]
L0069  add      sp, sp, #0x170
L0070  ret
L0071  bl       ext_00011

; 100093  SkillRepeatBulletHandle::FireForDirSeq()
L0000  sub      sp, sp, #0x160
L0001  str      x28, [sp, #0x140]
L0002  stp      x19, x30, [sp, #0x150]
L0003  ldr      x8, [x0, #0x70]
L0004  cbz      x8, L0066
L0005  ldr      x8, [x8, #0x60]
L0006  cbz      x8, L0066
L0007  ldr      x8, [x8, #0x70]
L0008  cbz      x8, L0066
L0009  ldr      w9, [x8, #0x10]
L0010  mov      x19, x0
L0011  cmp      w9, #2
L0012  b.eq     L0038
L0013  ldr      x9, [x19, #0x90]
L0014  cbz      x9, L0066
L0015  ldr      x0, [x9, #0xb0]
L0016  ldr      x9, [x8, #0x28]
L0017  ldur     q0, [x8, #0x18]
L0018  ldr      w1, [x8, #0x14]
L0019  str      x9, [sp, #0x130]
L0020  str      q0, [sp, #0x120]
L0021  cbz      x0, L0066
L0022  ldr      q0, [sp, #0x120]
L0023  ldr      x9, [sp, #0x130]
L0024  ldrb     w3, [x8, #0x80]
L0025  add      x8, sp, #0xe8
L0026  add      x2, sp, #0xd0
L0027  mov      w4, wzr
L0028  mov      x5, xzr
L0029  str      q0, [sp, #0xd0]
L0030  str      x9, [sp, #0xe0]
L0031  bl       EntityDummyPoint::GetDummyPosition
L0032  ldr      x8, [sp, #0xf8]
L0033  ldur     q0, [sp, #0xe8]
L0034  str      x8, [sp, #0x110]
L0035  str      q0, [sp, #0x100]
L0036  str      x8, [x19, #0xd8]
L0037  stur     q0, [x19, #0xc8]
L0038  ldr      x8, [x19, #0xb8]
L0039  ldur     q0, [x19, #0xa8]
L0040  ldur     q1, [x19, #0x98]
L0041  ldur     q2, [x19, #0x88]
L0042  add      x1, x19, #0xc0
L0043  mov      x0, sp
L0044  mov      w2, #0x90
L0045  str      x8, [sp, #0xc0]
L0046  stp      q1, q0, [sp, #0xa0]
L0047  str      q2, [sp, #0x90]
L0048  bl       ext_00159
L0049  ldr      w3, [x19, #0x7c]
L0050  add      x0, sp, #0x90
L0051  mov      x1, sp
L0052  mov      x2, xzr
L0053  mov      x4, xzr
L0054  bl       SkillBulletHandle::CreateBullet
L0055  ldr      w8, [x19, #0x7c]
L0056  cmp      w0, #0
L0057  add      w8, w8, #1
L0058  str      w8, [x19, #0x7c]
L0059  b.gt     L0062
L0060  mov      x0, x19
L0061  bl       SkillRepeatBulletHandle::DestroySeqTimer
L0062  ldp      x19, x30, [sp, #0x150]
L0063  ldr      x28, [sp, #0x140]
L0064  add      sp, sp, #0x160
L0065  ret
L0066  bl       ext_00011

; 100094  SkillRepeatBulletHandle::GetStartPos(caster, posData)
L0000  sub      sp, sp, #0x60
L0001  stp      x19, x30, [sp, #0x50]
L0002  cbz      x2, L0035
L0003  mov      x19, x8
L0004  ldr      w8, [x2, #0x10]
L0005  cmp      w8, #3
L0006  b.ne     L0010
L0007  ldr      x8, [x2, #0x28]
L0008  ldur     q0, [x2, #0x18]
L0009  b        L0030
L0010  cbz      x1, L0035
L0011  ldr      x0, [x1, #0xb0]
L0012  ldr      x8, [x2, #0x28]
L0013  ldur     q0, [x2, #0x18]
L0014  ldr      w1, [x2, #0x14]
L0015  str      x8, [sp, #0x40]
L0016  str      q0, [sp, #0x30]
L0017  cbz      x0, L0035
L0018  ldr      x8, [sp, #0x40]
L0019  ldr      q0, [sp, #0x30]
L0020  ldrb     w3, [x2, #0x80]
L0021  mov      x2, sp
L0022  str      x8, [sp, #0x10]
L0023  add      x8, sp, #0x18
L0024  mov      w4, wzr
L0025  mov      x5, xzr
L0026  str      q0, [sp]
L0027  bl       EntityDummyPoint::GetDummyPosition
L0028  ldr      x8, [sp, #0x28]
L0029  ldur     q0, [sp, #0x18]
L0030  str      x8, [x19, #0x10]
L0031  str      q0, [x19]
L0032  ldp      x19, x30, [sp, #0x50]
L0033  add      sp, sp, #0x60
L0034  ret
L0035  bl       ext_00011

; 100095  SkillRepeatBulletHandle::DestroySeqTimer()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0010
L0003  ldr      x8, [x8, #0x58]
L0004  cbz      x8, L0010
L0005  add      x1, x0, #0x80
L0006  mov      x0, x8
L0007  mov      x2, xzr
L0008  ldr      x30, [sp], #0x10
L0009  b        FTimerMgr::DestroyTimer
L0010  bl       ext_00011

; 100096  SkillRepeatBulletHandle::OnDestroy()
L0000  b        SkillRepeatBulletHandle::DestroySeqTimer

; 100097  SkillRepeatBulletHandle::GetShareBulletFireLimit()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  ldrb     w8, [x20, #0xa]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xa]
L0011  ldr      x8, [x19, #0x70]
L0012  cbz      x8, L0044
L0013  ldr      x8, [x8, #0x68]
L0014  cbz      x8, L0044
L0015  adrp     x21, ext_00001
L0016  ldr      x21, [x21, #0x698]
L0017  ldr      x20, [x8, #0x88]
L0018  ldr      x0, [x21]
L0019  ldr      w9, [x0, #0xe0]
L0020  cbnz     w9, L0023
L0021  bl       ext_00016
L0022  ldr      x0, [x21]
L0023  ldr      x8, [x0, #0xb8]
L0024  mov      x0, x20
L0025  mov      x2, xzr
L0026  ldr      x1, [x8, #0x68]
L0027  bl       FP::op_GreaterThanOrEqual
L0028  tbz      w0, #0, L0040
L0029  ldr      x8, [x19, #0x70]
L0030  cbz      x8, L0044
L0031  ldr      x8, [x8, #0x68]
L0032  cbz      x8, L0044
L0033  ldr      x0, [x19, #0x18]
L0034  cbz      x0, L0044
L0035  ldr      x1, [x8, #0x88]
L0036  ldp      x19, x30, [sp, #0x10]
L0037  mov      x2, xzr
L0038  ldp      x21, x20, [sp], #0x20
L0039  b        SkillRepeatPlayData::TryGetOrCreateShareLimit
L0040  ldp      x19, x30, [sp, #0x10]
L0041  mov      x0, xzr
L0042  ldp      x21, x20, [sp], #0x20
L0043  ret
L0044  bl       ext_00011

; 100098  SkillRepeatBulletHandle::CheckSwitchSubElemBullet(subSkillDisp, switchLevel)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00336
L0004  ldrb     w8, [x22, #0xb]
L0005  mov      w19, w2
L0006  mov      x20, x1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00332
L0010  ldr      x0, [x0, #0x1a0]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x22, #0xb]
L0014  cbz      x20, L0054
L0015  ldr      x8, [x20, #0x88]
L0016  cbz      x8, L0055
L0017  ldr      x0, [x21, #0x70]
L0018  cbz      x0, L0054
L0019  ldr      x8, [x0]
L0020  ldr      x1, [x21, #0x60]
L0021  ldp      x9, x2, [x8, #0x178]
L0022  blr      x9
L0023  ldr      x8, [x20, #0x88]
L0024  cbz      x8, L0054
L0025  mov      w22, #4
L0026  ldr      w9, [x8, #0x18]
L0027  sub      x23, x22, #4
L0028  cmp      w23, w9
L0029  b.ge     L0055
L0030  cmp      w23, w9
L0031  b.hs     L0059
L0032  ldr      x9, [x8, x22, lsl #3]
L0033  cbz      x9, L0054
L0034  ldrb     w10, [x9, #0x10]
L0035  cbz      w10, L0044
L0036  ldr      x0, [x9, #0x18]
L0037  cbz      x0, L0054
L0038  mov      w1, w19
L0039  mov      x2, xzr
L0040  bl       SkillDispSwitchParam::CheckSwitchEnough
L0041  tbz      w0, #0, L0051
L0042  ldr      x8, [x20, #0x88]
L0043  cbz      x8, L0054
L0044  ldr      w9, [x8, #0x18]
L0045  cmp      w23, w9
L0046  b.hs     L0059
L0047  ldr      x1, [x8, x22, lsl #3]
L0048  ldr      x0, [x21, #0x70]
L0049  mov      x2, xzr
L0050  bl       SkillBulletMerge::ChangeBullet
L0051  ldr      x8, [x20, #0x88]
L0052  add      x22, x22, #1
L0053  cbnz     x8, L0026
L0054  bl       ext_00011
L0055  ldp      x19, x30, [sp, #0x20]
L0056  ldp      x21, x20, [sp, #0x10]
L0057  ldp      x23, x22, [sp], #0x30
L0058  ret
L0059  bl       ext_00012

; 100099  SkillRepeatBulletHandle::<OnScreenEdgeTrigger>g__CreateBulletForStartPos|13_0(startPos, needOffset, )
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  sub      sp, sp, #0x420
L0007  mrs      x24, tpidr_el0
L0008  ldr      x8, [x24, #0x28]
L0009  adrp     x23, ext_00336
L0010  mov      x20, x3
L0011  mov      w22, w2
L0012  str      x8, [sp, #0x418]
L0013  ldrb     w8, [x23, #0xc]
L0014  mov      x21, x1
L0015  mov      x19, x0
L0016  add      x25, sp, #0x378
L0017  tbnz     w8, #0, L0038
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x698]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0x9c8]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00241
L0025  ldr      x0, [x0, #0x828]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00332
L0028  ldr      x0, [x0, #0x1a0]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00001
L0031  ldr      x0, [x0, #0x688]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00001
L0034  ldr      x0, [x0, #0xf08]
L0035  bl       ext_00002
L0036  mov      w8, #1
L0037  strb     w8, [x23, #0xc]
L0038  movi     v0.2d, #0000000000000000
L0039  str      xzr, [sp, #0x3f0]
L0040  str      xzr, [sp, #0x3e8]
L0041  str      xzr, [sp, #0x3e0]
L0042  str      xzr, [sp, #0x3d0]
L0043  str      xzr, [sp, #0x3c8]
L0044  str      xzr, [sp, #0x3c0]
L0045  str      xzr, [sp, #0x3b0]
L0046  str      wzr, [sp, #0x378]
L0047  stur     wzr, [x25, #3]
L0048  str      xzr, [sp, #0x360]
L0049  str      xzr, [sp, #0x370]
L0050  str      xzr, [sp, #0x368]
L0051  str      xzr, [sp, #0x408]
L0052  str      xzr, [sp, #0x400]
L0053  stur     xzr, [x25, #0x97]
L0054  str      xzr, [sp, #0x350]
L0055  str      xzr, [sp, #0x348]
L0056  stp      q0, q0, [sp, #0x380]
L0057  str      q0, [sp, #0x3a0]
L0058  str      xzr, [sp, #0x340]
L0059  ldr      x8, [x20]
L0060  cbz      x8, L0430
L0061  adrp     x26, ext_00001
L0062  ldr      x26, [x26, #0x688]
L0063  ldr      x9, [x8, #0x40]
L0064  ldr      q0, [x8, #0x30]
L0065  ldr      x0, [x26]
L0066  str      x9, [sp, #0x3f0]
L0067  str      q0, [sp, #0x3e0]
L0068  ldr      w8, [x0, #0xe0]
L0069  cbnz     w8, L0072
L0070  bl       ext_00016
L0071  ldr      x0, [x26]
L0072  ldr      x8, [x20, #8]
L0073  cbz      x8, L0430
L0074  ldr      x9, [x0, #0xb8]
L0075  ldr      w8, [x8, #0x38]
L0076  ldp      x27, x10, [x9, #0x38]
L0077  ldr      x28, [x9, #0x48]
L0078  cmp      w8, #6
L0079  str      x24, [sp, #0x20]
L0080  b.eq     L0164
L0081  cmp      w8, #5
L0082  b.eq     L0117
L0083  cmp      w8, #3
L0084  str      x10, [sp, #0x28]
L0085  b.ne     L0224
L0086  ldr      x8, [x20]
L0087  cbz      x8, L0430
L0088  ldr      x9, [x8, #0x58]
L0089  ldur     q0, [x8, #0x48]
L0090  str      x9, [sp, #0xd0]
L0091  str      q0, [sp, #0xc0]
L0092  ldr      x9, [x8, #0x40]
L0093  ldr      q0, [x8, #0x30]
L0094  str      x9, [sp, #0x330]
L0095  str      q0, [sp, #0x320]
L0096  ldr      w8, [x0, #0xe0]
L0097  cbnz     w8, L0099
L0098  bl       ext_00016
L0099  ldr      x8, [sp, #0xd0]
L0100  ldr      q0, [sp, #0xc0]
L0101  ldr      q1, [sp, #0x320]
L0102  ldr      x9, [sp, #0x330]
L0103  str      x8, [sp, #0x2f0]
L0104  add      x8, sp, #0x300
L0105  add      x0, sp, #0x2e0
L0106  add      x1, sp, #0x2c0
L0107  mov      x2, xzr
L0108  mov      x24, x26
L0109  str      q0, [sp, #0x2e0]
L0110  str      q1, [sp, #0x2c0]
L0111  str      x9, [sp, #0x2d0]
L0112  bl       TSVector::Reflect
L0113  ldr      q0, [sp, #0x300]
L0114  ldr      x8, [sp, #0x310]
L0115  mov      x23, xzr
L0116  b        L0274
L0117  ldr      x8, [x20]
L0118  cbz      x8, L0430
L0119  adrp     x23, ext_00241
L0120  ldr      x23, [x23, #0x828]
L0121  ldr      x27, [x8, #0x18]
L0122  ldr      x28, [x8, #0x28]
L0123  ldr      x0, [x23]
L0124  ldr      w9, [x0, #0xe0]
L0125  cbnz     w9, L0130
L0126  bl       ext_00016
L0127  ldr      x8, [x20]
L0128  cbz      x8, L0430
L0129  ldr      x0, [x23]
L0130  ldr      x9, [x0, #0xb8]
L0131  ldr      x10, [x8, #0x28]
L0132  ldur     q0, [x8, #0x18]
L0133  ldr      x0, [x26]
L0134  ldr      x8, [x9]
L0135  str      x10, [sp, #0xd0]
L0136  str      q0, [sp, #0xc0]
L0137  ldr      q0, [x21]
L0138  str      x8, [sp, #0x28]
L0139  ldr      x8, [x21, #0x10]
L0140  str      q0, [sp, #0x320]
L0141  str      x8, [sp, #0x330]
L0142  ldr      w8, [x0, #0xe0]
L0143  cbnz     w8, L0145
L0144  bl       ext_00016
L0145  ldr      x8, [sp, #0xd0]
L0146  ldr      q0, [sp, #0xc0]
L0147  ldr      q1, [sp, #0x320]
L0148  ldr      x9, [sp, #0x330]
L0149  str      x8, [sp, #0x210]
L0150  add      x8, sp, #0x300
L0151  add      x0, sp, #0x200
L0152  add      x1, sp, #0x1e0
L0153  mov      x2, xzr
L0154  mov      x24, x26
L0155  str      q0, [sp, #0x200]
L0156  str      q1, [sp, #0x1e0]
L0157  str      x9, [sp, #0x1f0]
L0158  bl       TSVector::op_Subtraction
L0159  ldr      q0, [sp, #0x300]
L0160  ldr      x8, [sp, #0x310]
L0161  mov      x23, xzr
L0162  mov      w29, #1
L0163  b        L0275
L0164  ldr      x8, [x21, #0x10]
L0165  ldr      q0, [x21]
L0166  mov      x1, xzr
L0167  str      x10, [sp, #0x28]
L0168  str      x8, [sp, #0x3d0]
L0169  str      q0, [sp, #0x3c0]
L0170  ldr      x0, [x20, #0x18]
L0171  bl       ActorEntityHelper::GetEnemySide
L0172  ldr      q0, [sp, #0x3c0]
L0173  ldr      x8, [sp, #0x3d0]
L0174  mov      x5, x0
L0175  and      x2, x1, #0xffffffff
L0176  str      q0, [sp, #0x2a0]
L0177  str      x8, [sp, #0x2b0]
L0178  ldr      x4, [x19, #0x68]
L0179  add      x3, sp, #0x2a0
L0180  add      x6, sp, #0x3e0
L0181  mov      x0, x19
L0182  mov      x1, x5
L0183  mov      x5, xzr
L0184  mov      w7, wzr
L0185  bl       SkillRepeatBulletHandle::FindNearEnemyDir
L0186  mov      x1, xzr
L0187  mov      x2, xzr
L0188  mov      x23, x0
L0189  bl       ActorEntity::op_Equality
L0190  tbz      w0, #0, L0228
L0191  ldr      x0, [x20, #0x18]
L0192  cbz      x0, L0430
L0193  adrp     x9, ext_00001
L0194  ldr      x9, [x9, #0xf08]
L0195  ldr      x8, [x0]
L0196  ldr      x10, [x9]
L0197  ldrb     w9, [x8, #0x130]
L0198  ldrb     w11, [x10, #0x130]
L0199  cmp      w9, w11
L0200  b.lo     L0206
L0201  ldr      x12, [x8, #0xc8]
L0202  add      x11, x12, x11, lsl #3
L0203  ldur     x11, [x11, #-8]
L0204  cmp      x11, x10
L0205  b.eq     L0231
L0206  adrp     x10, ext_00001
L0207  ldr      x10, [x10, #0x9c8]
L0208  ldr      x10, [x10]
L0209  ldrb     w11, [x10, #0x130]
L0210  cmp      w9, w11
L0211  b.lo     L0217
L0212  ldr      x8, [x8, #0xc8]
L0213  add      x8, x8, x11, lsl #3
L0214  ldur     x8, [x8, #-8]
L0215  cmp      x8, x10
L0216  b.eq     L0231
L0217  add      x8, sp, #0xc0
L0218  mov      x1, xzr
L0219  mov      x24, x26
L0220  bl       ActorEntity::get_Forward
L0221  ldr      q0, [sp, #0xc0]
L0222  ldr      x8, [sp, #0xd0]
L0223  b        L0274
L0224  mov      x24, x26
L0225  mov      x23, xzr
L0226  mov      w29, wzr
L0227  b        L0277
L0228  mov      w29, wzr
L0229  mov      x24, x26
L0230  b        L0277
L0231  ldr      x0, [x26]
L0232  ldr      w8, [x0, #0xe0]
L0233  cbnz     w8, L0236
L0234  bl       ext_00016
L0235  ldr      x0, [x26]
L0236  ldr      x8, [x0, #0xb8]
L0237  ldr      x9, [x8, #0x48]
L0238  ldur     q0, [x8, #0x38]
L0239  str      x9, [sp, #0xd0]
L0240  str      q0, [sp, #0xc0]
L0241  ldr      x8, [x20, #8]
L0242  cbz      x8, L0430
L0243  ldr      x9, [x8, #0x50]
L0244  ldr      q0, [x8, #0x40]
L0245  ldr      x8, [sp, #0xd0]
L0246  ldr      q1, [sp, #0xc0]
L0247  add      x0, sp, #0x280
L0248  add      x1, sp, #0x260
L0249  str      x8, [sp, #0x290]
L0250  add      x8, sp, #0x320
L0251  mov      x2, xzr
L0252  mov      x24, x26
L0253  str      x9, [sp, #0x270]
L0254  str      q0, [sp, #0x260]
L0255  str      q1, [sp, #0x280]
L0256  bl       TSVector::op_Addition
L0257  ldr      x8, [sp, #0x330]
L0258  ldr      q0, [sp, #0x320]
L0259  add      x0, sp, #0x240
L0260  add      x1, sp, #0x220
L0261  str      x8, [sp, #0x350]
L0262  str      q0, [sp, #0x340]
L0263  str      q0, [sp, #0x240]
L0264  str      x8, [sp, #0x250]
L0265  ldr      x8, [x21, #0x10]
L0266  ldr      q0, [x21]
L0267  mov      x2, xzr
L0268  str      x8, [sp, #0x230]
L0269  add      x8, sp, #0x320
L0270  str      q0, [sp, #0x220]
L0271  bl       TSVector::op_Subtraction
L0272  ldr      q0, [sp, #0x320]
L0273  ldr      x8, [sp, #0x330]
L0274  mov      w29, wzr
L0275  str      q0, [sp, #0x3e0]
L0276  str      x8, [sp, #0x3f0]
L0277  add      x26, sp, #0xc0
L0278  tbz      w22, #0, L0350
L0279  ldr      x8, [x19, #0x60]
L0280  cbz      x8, L0430
L0281  ldr      x22, [x8, #0x70]
L0282  cbz      x22, L0430
L0283  ldr      w8, [x22, #0x10]
L0284  cmp      w8, #2
L0285  b.ne     L0350
L0286  ldr      x8, [x21, #0x10]
L0287  ldr      q0, [x21]
L0288  ldr      x0, [x24]
L0289  str      x28, [sp, #0x18]
L0290  str      x8, [sp, #0xd0]
L0291  str      q0, [sp, #0xc0]
L0292  adrp     x28, ext_00001
L0293  ldr      w8, [x0, #0xe0]
L0294  ldr      x28, [x28, #0x698]
L0295  cbnz     w8, L0297
L0296  bl       ext_00016
L0297  add      x8, sp, #0x320
L0298  add      x0, sp, #0x3e0
L0299  mov      x1, xzr
L0300  bl       TSVector::get_normalized
L0301  ldr      q0, [sp, #0x320]
L0302  ldr      x8, [sp, #0x330]
L0303  add      x0, sp, #0x1c0
L0304  mov      x2, xzr
L0305  str      q0, [sp, #0x1c0]
L0306  str      x8, [sp, #0x1d0]
L0307  ldr      x1, [x22, #0x18]
L0308  add      x8, sp, #0x300
L0309  bl       TSVector::op_Multiply
L0310  ldr      q0, [sp, #0x300]
L0311  ldr      x8, [sp, #0x310]
L0312  ldr      x0, [x28]
L0313  str      q0, [sp, #0x320]
L0314  str      x8, [sp, #0x330]
L0315  ldr      w8, [x0, #0xe0]
L0316  cbnz     w8, L0318
L0317  bl       ext_00016
L0318  mov      w0, #2
L0319  mov      x1, xzr
L0320  bl       FP::op_Implicit
L0321  ldr      x8, [sp, #0x330]
L0322  ldr      q0, [sp, #0x320]
L0323  mov      x1, x0
L0324  add      x0, sp, #0x1a0
L0325  str      x8, [sp, #0x1b0]
L0326  add      x8, sp, #0x300
L0327  mov      x2, xzr
L0328  str      q0, [sp, #0x1a0]
L0329  bl       TSVector::op_Multiply
L0330  ldr      x8, [sp, #0x310]
L0331  ldr      q0, [sp, #0x300]
L0332  ldr      q1, [sp, #0xc0]
L0333  ldr      x9, [sp, #0xd0]
L0334  str      x8, [sp, #0x160]
L0335  add      x8, sp, #0x188
L0336  add      x0, sp, #0x170
L0337  add      x1, sp, #0x150
L0338  mov      x2, xzr
L0339  str      q0, [sp, #0x150]
L0340  str      q1, [sp, #0x170]
L0341  str      x9, [sp, #0x180]
L0342  bl       TSVector::op_Addition
L0343  ldr      x8, [sp, #0x198]
L0344  ldur     q0, [x26, #0xc8]
L0345  ldr      x28, [sp, #0x18]
L0346  str      x8, [sp, #0x310]
L0347  str      q0, [sp, #0x300]
L0348  str      x8, [x21, #0x10]
L0349  str      q0, [x21]
L0350  add      x8, sp, #0xc0
L0351  mov      x0, x19
L0352  bl       SkillRepeatBulletHandle::CreateFlyParam
L0353  ldr      x8, [sp, #0xc0]
L0354  ldur     w9, [x26, #0x39]
L0355  ldr      w10, [sp, #0xfc]
L0356  ldr      q0, [sp, #0x120]
L0357  ldur     q1, [x26, #0x79]
L0358  str      x8, [sp, #0x380]
L0359  ldr      x8, [sp, #0x148]
L0360  ldr      x11, [sp, #0x130]
L0361  str      w9, [sp, #0x378]
L0362  stur     w10, [x25, #3]
L0363  str      q0, [sp, #0x360]
L0364  str      x11, [sp, #0x370]
L0365  str      q1, [sp, #0x400]
L0366  stur     x8, [x25, #0x97]
L0367  ldr      q0, [x21]
L0368  ldr      x8, [x21, #0x10]
L0369  ldr      q1, [sp, #0x3e0]
L0370  ldr      x9, [sp, #0x3f0]
L0371  stur     q0, [x25, #0x10]
L0372  str      x8, [sp, #0x398]
L0373  str      q1, [sp, #0x3a0]
L0374  str      x9, [sp, #0x3b0]
L0375  ldr      x8, [x19, #0x60]
L0376  ldr      x21, [sp, #0x118]
L0377  cbz      x8, L0430
L0378  ldr      x8, [x8, #0x60]
L0379  cbz      x8, L0430
L0380  ldrb     w8, [x8, #0x158]
L0381  ldrb     w22, [x20, #0x20]
L0382  cbz      w8, L0389
L0383  mov      x0, x23
L0384  mov      x1, xzr
L0385  mov      x2, xzr
L0386  bl       ActorEntity::op_Inequality
L0387  tst      w0, #1
L0388  csel     x21, x23, x21, ne
L0389  ldp      q0, q1, [sp, #0x380]
L0390  ldr      x1, [x20, #0x18]
L0391  ldr      x8, [sp, #0x3b0]
L0392  ldur     w9, [x25, #3]
L0393  stp      q0, q1, [sp, #0x30]
L0394  ldr      q0, [sp, #0x3a0]
L0395  str      x8, [sp, #0x60]
L0396  ldr      w8, [sp, #0x378]
L0397  ldur     x10, [x25, #0x97]
L0398  str      q0, [sp, #0x50]
L0399  ldr      q0, [sp, #0x360]
L0400  ldr      w3, [x20, #0x24]
L0401  stur     w8, [sp, #0x69]
L0402  ldr      x8, [sp, #0x370]
L0403  str      q0, [sp, #0x90]
L0404  ldr      q0, [sp, #0x400]
L0405  str      w9, [sp, #0x6c]
L0406  ldr      x9, [sp, #0x28]
L0407  add      x2, sp, #0x30
L0408  mov      x0, x19
L0409  strb     w29, [sp, #0x68]
L0410  stp      x27, x9, [sp, #0x70]
L0411  stp      x28, x21, [sp, #0x80]
L0412  str      x8, [sp, #0xa0]
L0413  strb     w22, [sp, #0xa8]
L0414  str      x10, [sp, #0xb8]
L0415  stur     q0, [sp, #0xa9]
L0416  bl       SkillRepeatBulletHandle::CreateBulletInst
L0417  ldr      x8, [sp, #0x20]
L0418  ldr      x8, [x8, #0x28]
L0419  ldr      x9, [sp, #0x418]
L0420  cmp      x8, x9
L0421  b.ne     L0431
L0422  add      sp, sp, #0x420
L0423  ldp      x29, x30, [sp, #0x50]
L0424  ldp      x20, x19, [sp, #0x40]
L0425  ldp      x22, x21, [sp, #0x30]
L0426  ldp      x24, x23, [sp, #0x20]
L0427  ldp      x26, x25, [sp, #0x10]
L0428  ldp      x28, x27, [sp], #0x60
L0429  ret
L0430  bl       ext_00011
L0431  bl       ext_00158
