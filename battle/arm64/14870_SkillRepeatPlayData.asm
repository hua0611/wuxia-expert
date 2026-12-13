; 100269  SkillRepeatPlayData::get_Context()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0008
L0003  ldr      x8, [x8, #0x18]
L0004  cbz      x8, L0008
L0005  ldr      x0, [x8, #0x10]
L0006  ldr      x30, [sp], #0x10
L0007  ret
L0008  bl       ext_00011

; 100270  SkillRepeatPlayData::TryGetOrCreateShareLimit(durTime)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00336
L0003  ldrb     w8, [x21, #0x78]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00241
L0008  ldr      x0, [x0, #0xa20]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x78]
L0012  ldr      x0, [x20, #0x80]
L0013  cbnz     x0, L0025
L0014  adrp     x8, ext_00241
L0015  ldr      x8, [x8, #0xa20]
L0016  ldr      x0, [x8]
L0017  bl       ext_00004
L0018  mov      x1, xzr
L0019  mov      x21, x0
L0020  bl       SkillShootPointNumLimit::.ctor
L0021  str      x21, [x20, #0x80]
L0022  cbz      x21, L0028
L0023  str      x19, [x21, #0x10]
L0024  ldr      x0, [x20, #0x80]
L0025  ldp      x19, x30, [sp, #0x10]
L0026  ldp      x21, x20, [sp], #0x20
L0027  ret
L0028  bl       ext_00011

; 100271  SkillRepeatPlayData::.ctor(repeatMgr, skillId, skillDispId)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00336
L0005  adrp     x25, ext_00332
L0006  adrp     x24, ext_00332
L0007  ldrb     w8, [x23, #0x79]
L0008  ldr      x25, [x25, #0x458]
L0009  ldr      x24, [x24, #0x460]
L0010  mov      w19, w3
L0011  mov      w21, w2
L0012  mov      x22, x1
L0013  mov      x20, x0
L0014  tbnz     w8, #0, L0023
L0015  adrp     x0, ext_00332
L0016  ldr      x0, [x0, #0x460]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00332
L0019  ldr      x0, [x0, #0x458]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x23, #0x79]
L0023  ldr      x0, [x25]
L0024  bl       ext_00004
L0025  ldr      x1, [x24]
L0026  mov      x23, x0
L0027  bl       ext_00055
L0028  str      x23, [x20, #0x28]
L0029  ldr      x0, [x25]
L0030  bl       ext_00004
L0031  ldr      x1, [x24]
L0032  mov      x23, x0
L0033  bl       ext_00055
L0034  str      x23, [x20, #0x30]
L0035  ldr      x0, [x25]
L0036  bl       ext_00004
L0037  ldr      x1, [x24]
L0038  mov      x23, x0
L0039  bl       ext_00055
L0040  str      x23, [x20, #0x38]
L0041  ldr      x0, [x25]
L0042  bl       ext_00004
L0043  ldr      x1, [x24]
L0044  mov      x23, x0
L0045  bl       ext_00055
L0046  str      x23, [x20, #0x40]
L0047  ldr      x0, [x25]
L0048  bl       ext_00004
L0049  ldr      x1, [x24]
L0050  mov      x23, x0
L0051  bl       ext_00055
L0052  str      x23, [x20, #0x48]
L0053  ldr      x0, [x25]
L0054  bl       ext_00004
L0055  ldr      x1, [x24]
L0056  mov      x23, x0
L0057  bl       ext_00055
L0058  str      x23, [x20, #0x50]
L0059  ldr      x0, [x25]
L0060  bl       ext_00004
L0061  ldr      x1, [x24]
L0062  mov      x23, x0
L0063  bl       ext_00055
L0064  str      x23, [x20, #0x58]
L0065  ldr      x0, [x25]
L0066  bl       ext_00004
L0067  ldr      x1, [x24]
L0068  mov      x23, x0
L0069  bl       ext_00055
L0070  str      x23, [x20, #0x60]
L0071  ldr      x0, [x25]
L0072  bl       ext_00004
L0073  ldr      x1, [x24]
L0074  mov      x23, x0
L0075  bl       ext_00055
L0076  str      x23, [x20, #0x68]
L0077  ldr      x0, [x25]
L0078  bl       ext_00004
L0079  ldr      x1, [x24]
L0080  mov      x23, x0
L0081  bl       ext_00055
L0082  str      x23, [x20, #0x70]
L0083  ldr      x0, [x25]
L0084  bl       ext_00004
L0085  ldr      x1, [x24]
L0086  mov      x23, x0
L0087  bl       ext_00055
L0088  mov      x0, x20
L0089  mov      x1, xzr
L0090  str      x23, [x20, #0x78]
L0091  bl       ext_00015
L0092  str      x22, [x20, #0x10]
L0093  stp      w21, w19, [x20, #0x18]
L0094  str      wzr, [x20, #0x20]
L0095  ldp      x19, x30, [sp, #0x30]
L0096  ldp      x21, x20, [sp, #0x20]
L0097  ldp      x23, x22, [sp, #0x10]
L0098  ldp      x25, x24, [sp], #0x40
L0099  ret

; 100272  SkillRepeatPlayData::SetDamageRate(skillGid, damageRate)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00336
L0004  ldrb     w8, [x22, #0x7a]
L0005  mov      x19, x2
L0006  mov      w20, w1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00332
L0010  ldr      x0, [x0, #0x4b8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00332
L0013  ldr      x0, [x0, #0x4c0]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x22, #0x7a]
L0017  ldr      x0, [x21, #0x28]
L0018  cbz      x0, L0036
L0019  adrp     x23, ext_00332
L0020  ldr      x23, [x23, #0x4c0]
L0021  mov      w22, wzr
L0022  ldr      w8, [x0, #0x18]
L0023  cmp      w22, w8
L0024  b.ge     L0037
L0025  ldr      x2, [x23]
L0026  mov      w1, w22
L0027  bl       ext_00039
L0028  cbz      x0, L0036
L0029  mov      w1, w20
L0030  mov      x2, x19
L0031  mov      x3, xzr
L0032  bl       SkillElementRepeatHandle::SetDamageRate
L0033  ldr      x0, [x21, #0x28]
L0034  add      w22, w22, #1
L0035  cbnz     x0, L0022
L0036  bl       ext_00011
L0037  ldp      x19, x30, [sp, #0x20]
L0038  ldp      x21, x20, [sp, #0x10]
L0039  ldp      x23, x22, [sp], #0x30
L0040  ret

; 100273  SkillRepeatPlayData::Init(skillBaseConfig, damageRate, skillGid)
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x23, ext_00336
L0006  ldrb     w8, [x23, #0x7b]
L0007  mov      w19, w3
L0008  mov      x20, x2
L0009  mov      x21, x1
L0010  mov      x22, x0
L0011  tbnz     w8, #0, L0020
L0012  adrp     x0, ext_00332
L0013  ldr      x0, [x0, #0x4b8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00332
L0016  ldr      x0, [x0, #0x4c0]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x23, #0x7b]
L0020  ldr      x23, [x22, #0x28]
L0021  cbz      x23, L0053
L0022  ldr      w26, [x23, #0x18]
L0023  cmp      w26, #1
L0024  b.lt     L0047
L0025  adrp     x27, ext_00332
L0026  ldr      x27, [x27, #0x4c0]
L0027  mov      w24, wzr
L0028  ldr      x2, [x27]
L0029  mov      x0, x23
L0030  mov      w1, w24
L0031  bl       ext_00039
L0032  mov      x25, x0
L0033  mov      x0, x22
L0034  bl       SkillRepeatPlayData::get_Context
L0035  cbz      x25, L0053
L0036  mov      x1, x0
L0037  mov      x0, x25
L0038  mov      x2, x22
L0039  mov      x3, x21
L0040  mov      x4, x20
L0041  mov      w5, w19
L0042  mov      x6, xzr
L0043  bl       SkillElementRepeatHandle::Init
L0044  add      w24, w24, #1
L0045  cmp      w26, w24
L0046  b.ne     L0028
L0047  ldp      x19, x30, [sp, #0x40]
L0048  ldp      x21, x20, [sp, #0x30]
L0049  ldp      x23, x22, [sp, #0x20]
L0050  ldp      x25, x24, [sp, #0x10]
L0051  ldp      x27, x26, [sp], #0x50
L0052  ret
L0053  bl       ext_00011

; 100274  SkillRepeatPlayData::OnFinishSkill()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  ldrb     w8, [x20, #0x7c]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00332
L0007  ldr      x0, [x0, #0x4b8]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00332
L0010  ldr      x0, [x0, #0x4c0]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0x7c]
L0014  ldr      x0, [x19, #0x28]
L0015  cbz      x0, L0033
L0016  adrp     x21, ext_00332
L0017  ldr      x21, [x21, #0x4c0]
L0018  mov      w20, wzr
L0019  ldr      w8, [x0, #0x18]
L0020  cmp      w20, w8
L0021  b.ge     L0034
L0022  ldr      x2, [x21]
L0023  mov      w1, w20
L0024  bl       ext_00039
L0025  cbz      x0, L0033
L0026  ldr      x8, [x0]
L0027  ldr      x9, [x8, #0x2d8]
L0028  ldr      x1, [x8, #0x2e0]
L0029  blr      x9
L0030  ldr      x0, [x19, #0x28]
L0031  add      w20, w20, #1
L0032  cbnz     x0, L0019
L0033  bl       ext_00011
L0034  ldp      x19, x30, [sp, #0x10]
L0035  ldp      x21, x20, [sp], #0x20
L0036  ret

; 100275  SkillRepeatPlayData::Destroy()
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00336
L0006  ldrb     w8, [x20, #0x7d]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_00332
L0010  ldr      x0, [x0, #0x4b0]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00332
L0013  ldr      x0, [x0, #0x4b8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00332
L0016  ldr      x0, [x0, #0x4c0]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x20, #0x7d]
L0020  ldr      x20, [x19, #0x28]
L0021  str      wzr, [x19, #0x20]
L0022  cbz      x20, L0212
L0023  ldr      w24, [x20, #0x18]
L0024  cmp      w24, #1
L0025  b.lt     L0093
L0026  adrp     x25, ext_00332
L0027  ldr      x22, [x19, #0x10]
L0028  ldr      x25, [x25, #0x4c0]
L0029  adrp     x26, ext_00114
L0030  mov      w21, wzr
L0031  add      x26, x26, #0xd64
L0032  ldr      x2, [x25]
L0033  mov      x0, x20
L0034  mov      w1, w21
L0035  bl       ext_00039
L0036  cbz      x0, L0212
L0037  ldr      x8, [x0]
L0038  mov      x23, x0
L0039  ldp      x9, x1, [x8, #0x188]
L0040  blr      x9
L0041  cmp      w0, #2
L0042  b.ne     L0085
L0043  ldr      x8, [x23]
L0044  mov      x0, x23
L0045  ldp      x9, x1, [x8, #0x198]
L0046  blr      x9
L0047  cbz      x0, L0212
L0048  ldr      w8, [x0, #0x10]
L0049  sub      w8, w8, #1
L0050  cmp      w8, #0xe
L0051  b.hi     L0085
L0052  adr      x9, L0056
L0053  ldrb     w10, [x26, x8]
L0054  add      x9, x9, x10, lsl #2
L0055  br       x9
L0056  cbz      x22, L0212
L0057  mov      x0, x22
L0058  mov      x1, x23
L0059  bl       SkillRepeatMgr::RmvGlobalShootHandle
L0060  b        L0085
L0061  cbz      x22, L0212
L0062  mov      x0, x22
L0063  mov      x1, x23
L0064  bl       SkillRepeatMgr::RmvGlobalKillTargetHandle
L0065  b        L0085
L0066  cbz      x22, L0212
L0067  mov      x0, x22
L0068  mov      x1, x23
L0069  bl       SkillRepeatMgr::RmvGlobalPlaySkillHandle
L0070  b        L0085
L0071  cbz      x22, L0212
L0072  mov      x0, x22
L0073  mov      x1, x23
L0074  bl       SkillRepeatMgr::RmvGlobalEnemyDieHandle
L0075  b        L0085
L0076  cbz      x22, L0212
L0077  mov      x0, x22
L0078  mov      x1, x23
L0079  bl       SkillRepeatMgr::RmvGlobalKilledHandle
L0080  b        L0085
L0081  cbz      x22, L0212
L0082  mov      x0, x22
L0083  mov      x1, x23
L0084  bl       SkillRepeatMgr::RmvGlobalHitteddHandle
L0085  mov      x0, x23
L0086  mov      x1, xzr
L0087  bl       SkillElementRepeatHandle::Destroy
L0088  add      w21, w21, #1
L0089  cmp      w24, w21
L0090  b.ne     L0032
L0091  ldr      x20, [x19, #0x28]
L0092  cbz      x20, L0212
L0093  ldp      w2, w8, [x20, #0x18]
L0094  add      w8, w8, #1
L0095  cmp      w2, #1
L0096  stp      wzr, w8, [x20, #0x18]
L0097  b.lt     L0102
L0098  ldr      x0, [x20, #0x10]
L0099  mov      w1, wzr
L0100  mov      x3, xzr
L0101  bl       ext_00059
L0102  ldr      x8, [x19, #0x30]
L0103  cbz      x8, L0212
L0104  ldp      w2, w9, [x8, #0x18]
L0105  add      w9, w9, #1
L0106  cmp      w2, #1
L0107  stp      wzr, w9, [x8, #0x18]
L0108  b.lt     L0113
L0109  ldr      x0, [x8, #0x10]
L0110  mov      w1, wzr
L0111  mov      x3, xzr
L0112  bl       ext_00059
L0113  ldr      x8, [x19, #0x48]
L0114  cbz      x8, L0212
L0115  ldp      w2, w9, [x8, #0x18]
L0116  add      w9, w9, #1
L0117  cmp      w2, #1
L0118  stp      wzr, w9, [x8, #0x18]
L0119  b.lt     L0124
L0120  ldr      x0, [x8, #0x10]
L0121  mov      w1, wzr
L0122  mov      x3, xzr
L0123  bl       ext_00059
L0124  ldr      x8, [x19, #0x50]
L0125  cbz      x8, L0212
L0126  ldp      w2, w9, [x8, #0x18]
L0127  add      w9, w9, #1
L0128  cmp      w2, #1
L0129  stp      wzr, w9, [x8, #0x18]
L0130  b.lt     L0135
L0131  ldr      x0, [x8, #0x10]
L0132  mov      w1, wzr
L0133  mov      x3, xzr
L0134  bl       ext_00059
L0135  ldr      x8, [x19, #0x38]
L0136  cbz      x8, L0212
L0137  ldp      w2, w9, [x8, #0x18]
L0138  add      w9, w9, #1
L0139  cmp      w2, #1
L0140  stp      wzr, w9, [x8, #0x18]
L0141  b.lt     L0146
L0142  ldr      x0, [x8, #0x10]
L0143  mov      w1, wzr
L0144  mov      x3, xzr
L0145  bl       ext_00059
L0146  ldr      x8, [x19, #0x40]
L0147  cbz      x8, L0212
L0148  ldp      w2, w9, [x8, #0x18]
L0149  add      w9, w9, #1
L0150  cmp      w2, #1
L0151  stp      wzr, w9, [x8, #0x18]
L0152  b.lt     L0157
L0153  ldr      x0, [x8, #0x10]
L0154  mov      w1, wzr
L0155  mov      x3, xzr
L0156  bl       ext_00059
L0157  ldr      x8, [x19, #0x58]
L0158  cbz      x8, L0212
L0159  ldp      w2, w9, [x8, #0x18]
L0160  add      w9, w9, #1
L0161  cmp      w2, #1
L0162  stp      wzr, w9, [x8, #0x18]
L0163  b.lt     L0168
L0164  ldr      x0, [x8, #0x10]
L0165  mov      w1, wzr
L0166  mov      x3, xzr
L0167  bl       ext_00059
L0168  ldr      x8, [x19, #0x60]
L0169  cbz      x8, L0212
L0170  ldp      w2, w9, [x8, #0x18]
L0171  add      w9, w9, #1
L0172  cmp      w2, #1
L0173  stp      wzr, w9, [x8, #0x18]
L0174  b.lt     L0179
L0175  ldr      x0, [x8, #0x10]
L0176  mov      w1, wzr
L0177  mov      x3, xzr
L0178  bl       ext_00059
L0179  ldr      x8, [x19, #0x68]
L0180  cbz      x8, L0212
L0181  ldp      w2, w9, [x8, #0x18]
L0182  add      w9, w9, #1
L0183  cmp      w2, #1
L0184  stp      wzr, w9, [x8, #0x18]
L0185  b.lt     L0190
L0186  ldr      x0, [x8, #0x10]
L0187  mov      w1, wzr
L0188  mov      x3, xzr
L0189  bl       ext_00059
L0190  ldr      x8, [x19, #0x78]
L0191  cbz      x8, L0212
L0192  ldp      w2, w9, [x8, #0x18]
L0193  add      w9, w9, #1
L0194  cmp      w2, #1
L0195  stp      wzr, w9, [x8, #0x18]
L0196  b.lt     L0206
L0197  ldr      x0, [x8, #0x10]
L0198  ldp      x19, x30, [sp, #0x40]
L0199  ldp      x21, x20, [sp, #0x30]
L0200  ldp      x23, x22, [sp, #0x20]
L0201  ldp      x25, x24, [sp, #0x10]
L0202  mov      w1, wzr
L0203  mov      x3, xzr
L0204  ldr      x26, [sp], #0x50
L0205  b        ext_00059
L0206  ldp      x19, x30, [sp, #0x40]
L0207  ldp      x21, x20, [sp, #0x30]
L0208  ldp      x23, x22, [sp, #0x20]
L0209  ldp      x25, x24, [sp, #0x10]
L0210  ldr      x26, [sp], #0x50
L0211  ret
L0212  bl       ext_00011

; 100276  SkillRepeatPlayData::AddElementHandle(handle)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00336
L0005  ldrb     w8, [x21, #0x7e]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0035
L0009  adrp     x0, ext_00023
L0010  ldr      x0, [x0, #0x498]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00332
L0013  ldr      x0, [x0, #0x580]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00332
L0016  ldr      x0, [x0, #0x590]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00332
L0019  ldr      x0, [x0, #0x598]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00332
L0022  ldr      x0, [x0, #0x5a0]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00018
L0025  ldr      x0, [x0, #0xb58]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00137
L0028  ldr      x0, [x0, #0x148]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00241
L0031  ldr      x0, [x0, #0xdc0]
L0032  bl       ext_00002
L0033  mov      w8, #1
L0034  strb     w8, [x21, #0x7e]
L0035  str      xzr, [sp, #8]
L0036  cbz      x19, L0130
L0037  str      xzr, [sp, #8]
L0038  ldr      x8, [x19]
L0039  add      x1, sp, #8
L0040  mov      x0, x19
L0041  ldp      x9, x2, [x8, #0x1b8]
L0042  blr      x9
L0043  mov      x1, xzr
L0044  mov      x22, x0
L0045  bl       ext_00326
L0046  tbz      w0, #0, L0066
L0047  ldr      x0, [x20, #0x28]
L0048  cbz      x0, L0264
L0049  adrp     x21, ext_00332
L0050  ldr      x21, [x21, #0x580]
L0051  ldr      w10, [x0, #0x1c]
L0052  ldr      x8, [x0, #0x10]
L0053  ldr      x9, [x21]
L0054  add      w10, w10, #1
L0055  str      w10, [x0, #0x1c]
L0056  cbz      x8, L0264
L0057  ldrsw    x10, [x0, #0x18]
L0058  ldr      w11, [x8, #0x18]
L0059  cmp      w10, w11
L0060  b.hs     L0135
L0061  add      w9, w10, #1
L0062  add      x8, x8, x10, lsl #3
L0063  str      w9, [x0, #0x18]
L0064  str      x19, [x8, #0x20]
L0065  b        L0140
L0066  adrp     x8, ext_00018
L0067  ldr      x8, [x8, #0xb58]
L0068  mov      w1, #3
L0069  ldr      x0, [x8]
L0070  bl       ext_00007
L0071  mov      x21, x0
L0072  mov      x0, x19
L0073  mov      x1, xzr
L0074  bl       ext_00303
L0075  cbz      x0, L0264
L0076  ldr      x8, [x0]
L0077  ldp      x9, x1, [x8, #0x168]
L0078  blr      x9
L0079  cbz      x21, L0264
L0080  mov      x19, x0
L0081  cbz      x0, L0087
L0082  ldr      x8, [x21]
L0083  mov      x0, x19
L0084  ldr      x1, [x8, #0x40]
L0085  bl       ext_00019
L0086  cbz      x0, L0266
L0087  ldr      w8, [x21, #0x18]
L0088  cbz      w8, L0265
L0089  str      x19, [x21, #0x20]
L0090  cbz      x22, L0097
L0091  ldr      x8, [x21]
L0092  mov      x0, x22
L0093  ldr      x1, [x8, #0x40]
L0094  bl       ext_00019
L0095  cbz      x0, L0266
L0096  ldr      w8, [x21, #0x18]
L0097  cmp      w8, #1
L0098  b.ls     L0265
L0099  adrp     x8, ext_00137
L0100  ldr      x8, [x8, #0x148]
L0101  str      x22, [x21, #0x28]
L0102  ldr      w9, [x20, #0x18]
L0103  mov      x1, sp
L0104  ldr      x0, [x8]
L0105  str      w9, [sp]
L0106  bl       ext_00040
L0107  mov      x19, x0
L0108  cbz      x0, L0114
L0109  ldr      x8, [x21]
L0110  mov      x0, x19
L0111  ldr      x1, [x8, #0x40]
L0112  bl       ext_00019
L0113  cbz      x0, L0266
L0114  ldr      w8, [x21, #0x18]
L0115  cmp      w8, #2
L0116  b.ls     L0265
L0117  adrp     x8, ext_00023
L0118  ldr      x8, [x8, #0x498]
L0119  str      x19, [x21, #0x30]
L0120  adrp     x19, ext_00241
L0121  ldr      x0, [x8]
L0122  ldr      w8, [x0, #0xe0]
L0123  ldr      x19, [x19, #0xdc0]
L0124  cbnz     w8, L0126
L0125  bl       ext_00016
L0126  ldr      x0, [x19]
L0127  mov      x1, x21
L0128  mov      x2, xzr
L0129  bl       ext_00093
L0130  ldp      x19, x30, [sp, #0x30]
L0131  ldp      x21, x20, [sp, #0x20]
L0132  ldp      x23, x22, [sp, #0x10]
L0133  add      sp, sp, #0x40
L0134  ret
L0135  ldr      x8, [x9, #0x20]
L0136  mov      x1, x19
L0137  ldr      x8, [x8, #0xc0]
L0138  ldr      x2, [x8, #0x70]
L0139  bl       ext_00075
L0140  ldr      x8, [x19]
L0141  mov      x0, x19
L0142  ldp      x9, x1, [x8, #0x198]
L0143  blr      x9
L0144  cbz      x0, L0154
L0145  adrp     x8, ext_00332
L0146  ldr      x8, [x8, #0x598]
L0147  ldr      w1, [x0, #0x10]
L0148  mov      x0, sp
L0149  str      xzr, [sp]
L0150  ldr      x2, [x8]
L0151  bl       ext_00192
L0152  ldr      x22, [sp]
L0153  b        L0155
L0154  mov      x22, xzr
L0155  ldr      x8, [x19]
L0156  mov      x0, x19
L0157  lsr      x23, x22, #0x20
L0158  ldp      x9, x1, [x8, #0x188]
L0159  blr      x9
L0160  cmp      w0, #1
L0161  b.ne     L0176
L0162  tst      w22, #0xff
L0163  b.eq     L0130
L0164  sub      w8, w23, #1
L0165  cmp      w8, #0xe
L0166  b.hi     L0130
L0167  adrp     x9, ext_00114
L0168  add      x9, x9, #0xd82
L0169  adr      x10, L0130
L0170  ldrb     w11, [x9, x8]
L0171  add      x10, x10, x11, lsl #2
L0172  br       x10
L0173  ldr      x0, [x20, #0x30]
L0174  cbnz     x0, L0243
L0175  b        L0264
L0176  tst      w22, #0xff
L0177  b.eq     L0130
L0178  sub      w8, w23, #1
L0179  cmp      w8, #0xe
L0180  b.hi     L0130
L0181  adrp     x9, ext_00114
L0182  add      x9, x9, #0xd73
L0183  adr      x10, L0130
L0184  ldrb     w11, [x9, x8]
L0185  add      x10, x10, x11, lsl #2
L0186  br       x10
L0187  ldr      x0, [x20, #0x10]
L0188  cbz      x0, L0264
L0189  mov      x1, x19
L0190  bl       SkillRepeatMgr::AddGlobalShootHandle
L0191  b        L0130
L0192  ldr      x0, [x20, #0x10]
L0193  cbz      x0, L0264
L0194  mov      x1, x19
L0195  bl       SkillRepeatMgr::AddGlobalPlaySkillHandle
L0196  b        L0130
L0197  ldr      x0, [x20, #0x10]
L0198  cbz      x0, L0264
L0199  mov      x1, x19
L0200  bl       SkillRepeatMgr::AddGlobalKillTargetHandle
L0201  b        L0130
L0202  ldr      x0, [x20, #0x10]
L0203  cbz      x0, L0264
L0204  mov      x1, x19
L0205  bl       SkillRepeatMgr::AddGlobalKilledHandle
L0206  b        L0130
L0207  ldr      x0, [x20, #0x10]
L0208  cbz      x0, L0264
L0209  mov      x1, x19
L0210  bl       SkillRepeatMgr::AddGlobalHittedHandle
L0211  b        L0130
L0212  ldr      x0, [x20, #0x10]
L0213  cbz      x0, L0264
L0214  mov      x1, x19
L0215  bl       SkillRepeatMgr::AddGlobalEnemyDieHandle
L0216  b        L0130
L0217  ldr      x0, [x20, #0x38]
L0218  cbnz     x0, L0243
L0219  b        L0264
L0220  ldr      x0, [x20, #0x40]
L0221  cbnz     x0, L0243
L0222  b        L0264
L0223  ldr      x0, [x20, #0x48]
L0224  cbnz     x0, L0243
L0225  b        L0264
L0226  ldr      x0, [x20, #0x58]
L0227  cbnz     x0, L0243
L0228  b        L0264
L0229  ldr      x0, [x20, #0x60]
L0230  cbnz     x0, L0243
L0231  b        L0264
L0232  ldr      x0, [x20, #0x70]
L0233  cbnz     x0, L0243
L0234  b        L0264
L0235  ldr      x0, [x20, #0x68]
L0236  cbnz     x0, L0243
L0237  b        L0264
L0238  ldr      x0, [x20, #0x78]
L0239  cbnz     x0, L0243
L0240  b        L0264
L0241  ldr      x0, [x20, #0x50]
L0242  cbz      x0, L0264
L0243  ldr      w10, [x0, #0x1c]
L0244  ldr      x8, [x0, #0x10]
L0245  ldr      x9, [x21]
L0246  add      w10, w10, #1
L0247  str      w10, [x0, #0x1c]
L0248  cbz      x8, L0264
L0249  ldrsw    x10, [x0, #0x18]
L0250  ldr      w11, [x8, #0x18]
L0251  cmp      w10, w11
L0252  b.hs     L0258
L0253  add      w9, w10, #1
L0254  add      x8, x8, x10, lsl #3
L0255  str      w9, [x0, #0x18]
L0256  str      x19, [x8, #0x20]
L0257  b        L0130
L0258  ldr      x8, [x9, #0x20]
L0259  mov      x1, x19
L0260  ldr      x8, [x8, #0xc0]
L0261  ldr      x2, [x8, #0x70]
L0262  bl       ext_00075
L0263  b        L0130
L0264  bl       ext_00011
L0265  bl       ext_00012
L0266  bl       ext_00020
L0267  mov      x1, xzr
L0268  bl       ext_00021

; 100277  SkillRepeatPlayData::OnShootTarget(caster, shootData, skillGid)
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x23, ext_00336
L0006  ldrb     w8, [x23, #0x7f]
L0007  mov      w19, w3
L0008  mov      x20, x2
L0009  mov      x21, x1
L0010  mov      x22, x0
L0011  tbnz     w8, #0, L0020
L0012  adrp     x0, ext_00332
L0013  ldr      x0, [x0, #0x4b8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00332
L0016  ldr      x0, [x0, #0x4c0]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x23, #0x7f]
L0020  ldr      x23, [x22, #0x30]
L0021  cbz      x23, L0089
L0022  ldr      w27, [x23, #0x18]
L0023  adrp     x26, ext_00332
L0024  ldr      x26, [x26, #0x4c0]
L0025  cmp      w27, #1
L0026  b.lt     L0061
L0027  mov      w24, wzr
L0028  ldr      x2, [x26]
L0029  mov      x0, x23
L0030  mov      w1, w24
L0031  bl       ext_00039
L0032  cbz      x21, L0089
L0033  mov      x25, x0
L0034  cbz      x0, L0089
L0035  ldr      x8, [x25]
L0036  ldr      w1, [x21, #0x1f8]
L0037  mov      x0, x25
L0038  ldp      x9, x2, [x8, #0x1a8]
L0039  blr      x9
L0040  tbz      w0, #0, L0058
L0041  ldr      x8, [x25]
L0042  mov      x0, x25
L0043  ldp      x9, x1, [x8, #0x198]
L0044  blr      x9
L0045  cbz      x0, L0089
L0046  cbz      x20, L0089
L0047  ldr      w8, [x0, #0x14]
L0048  ldr      w9, [x20, #0x18]
L0049  cmp      w8, w9
L0050  b.ne     L0058
L0051  ldr      x8, [x25]
L0052  mov      x0, x25
L0053  mov      x1, x21
L0054  mov      x2, x20
L0055  ldp      x9, x4, [x8, #0x1e8]
L0056  mov      w3, w19
L0057  blr      x9
L0058  add      w24, w24, #1
L0059  cmp      w27, w24
L0060  b.ne     L0028
L0061  ldr      x0, [x22, #0x70]
L0062  cbz      x0, L0089
L0063  mov      w23, wzr
L0064  ldr      w8, [x0, #0x18]
L0065  cmp      w23, w8
L0066  b.ge     L0090
L0067  ldr      x2, [x26]
L0068  mov      w1, w23
L0069  bl       ext_00039
L0070  cbz      x21, L0089
L0071  mov      x24, x0
L0072  cbz      x0, L0089
L0073  ldr      x8, [x24]
L0074  ldr      w1, [x21, #0x1f8]
L0075  mov      x0, x24
L0076  ldp      x9, x2, [x8, #0x1a8]
L0077  blr      x9
L0078  tbz      w0, #0, L0086
L0079  ldr      x8, [x24]
L0080  mov      x0, x24
L0081  mov      x1, x20
L0082  mov      w2, w19
L0083  ldr      x9, [x8, #0x228]
L0084  ldr      x3, [x8, #0x230]
L0085  blr      x9
L0086  ldr      x0, [x22, #0x70]
L0087  add      w23, w23, #1
L0088  cbnz     x0, L0064
L0089  bl       ext_00011
L0090  ldp      x19, x30, [sp, #0x40]
L0091  ldp      x21, x20, [sp, #0x30]
L0092  ldp      x23, x22, [sp, #0x20]
L0093  ldp      x25, x24, [sp, #0x10]
L0094  ldp      x27, x26, [sp], #0x50
L0095  ret

; 100278  SkillRepeatPlayData::OnKillTarget(caster, shootId, target, skillGid)
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x24, ext_00336
L0006  ldrb     w8, [x24, #0x80]
L0007  mov      w19, w4
L0008  mov      x20, x3
L0009  mov      w21, w2
L0010  mov      x22, x1
L0011  mov      x23, x0
L0012  tbnz     w8, #0, L0021
L0013  adrp     x0, ext_00332
L0014  ldr      x0, [x0, #0x4b8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00332
L0017  ldr      x0, [x0, #0x4c0]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x24, #0x80]
L0021  mov      x0, x20
L0022  mov      x1, xzr
L0023  mov      x2, xzr
L0024  bl       ActorEntity::op_Equality
L0025  tbnz     w0, #0, L0066
L0026  ldr      x23, [x23, #0x48]
L0027  cbz      x23, L0072
L0028  ldr      w26, [x23, #0x18]
L0029  cmp      w26, #1
L0030  b.lt     L0066
L0031  adrp     x27, ext_00332
L0032  ldr      x27, [x27, #0x4c0]
L0033  mov      w24, wzr
L0034  ldr      x2, [x27]
L0035  mov      x0, x23
L0036  mov      w1, w24
L0037  bl       ext_00039
L0038  cbz      x22, L0072
L0039  mov      x25, x0
L0040  cbz      x0, L0072
L0041  ldr      x8, [x25]
L0042  ldr      w1, [x22, #0x1f8]
L0043  mov      x0, x25
L0044  ldp      x9, x2, [x8, #0x1a8]
L0045  blr      x9
L0046  tbz      w0, #0, L0063
L0047  ldr      x8, [x25]
L0048  mov      x0, x25
L0049  ldp      x9, x1, [x8, #0x198]
L0050  blr      x9
L0051  cbz      x0, L0072
L0052  ldr      w8, [x0, #0x14]
L0053  tbnz     w8, #0x1f, L0056
L0054  cmp      w8, w21
L0055  b.ne     L0063
L0056  ldr      x8, [x25]
L0057  mov      x0, x25
L0058  mov      x1, x22
L0059  mov      x2, x20
L0060  ldp      x9, x4, [x8, #0x1f8]
L0061  mov      w3, w19
L0062  blr      x9
L0063  add      w24, w24, #1
L0064  cmp      w26, w24
L0065  b.ne     L0034
L0066  ldp      x19, x30, [sp, #0x40]
L0067  ldp      x21, x20, [sp, #0x30]
L0068  ldp      x23, x22, [sp, #0x20]
L0069  ldp      x25, x24, [sp, #0x10]
L0070  ldp      x27, x26, [sp], #0x50
L0071  ret
L0072  bl       ext_00011

; 100279  SkillRepeatPlayData::OnEnemyDie(caster, target, skillGid)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x23, ext_00336
L0006  ldrb     w8, [x23, #0x81]
L0007  mov      w19, w3
L0008  mov      x20, x2
L0009  mov      x21, x1
L0010  mov      x22, x0
L0011  tbnz     w8, #0, L0020
L0012  adrp     x0, ext_00332
L0013  ldr      x0, [x0, #0x4b8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00332
L0016  ldr      x0, [x0, #0x4c0]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x23, #0x81]
L0020  mov      x0, x20
L0021  mov      x1, xzr
L0022  mov      x2, xzr
L0023  bl       ActorEntity::op_Equality
L0024  tbnz     w0, #0, L0057
L0025  ldr      x22, [x22, #0x50]
L0026  cbz      x22, L0063
L0027  ldr      w25, [x22, #0x18]
L0028  cmp      w25, #1
L0029  b.lt     L0057
L0030  adrp     x26, ext_00332
L0031  ldr      x26, [x26, #0x4c0]
L0032  mov      w23, wzr
L0033  ldr      x2, [x26]
L0034  mov      x0, x22
L0035  mov      w1, w23
L0036  bl       ext_00039
L0037  cbz      x21, L0063
L0038  mov      x24, x0
L0039  cbz      x0, L0063
L0040  ldr      x8, [x24]
L0041  ldr      w1, [x21, #0x1f8]
L0042  mov      x0, x24
L0043  ldp      x9, x2, [x8, #0x1a8]
L0044  blr      x9
L0045  tbz      w0, #0, L0054
L0046  ldr      x8, [x24]
L0047  mov      x0, x24
L0048  mov      x1, x21
L0049  mov      x2, x20
L0050  ldr      x9, [x8, #0x208]
L0051  ldr      x4, [x8, #0x210]
L0052  mov      w3, w19
L0053  blr      x9
L0054  add      w23, w23, #1
L0055  cmp      w25, w23
L0056  b.ne     L0033
L0057  ldp      x19, x30, [sp, #0x40]
L0058  ldp      x21, x20, [sp, #0x30]
L0059  ldp      x23, x22, [sp, #0x20]
L0060  ldp      x25, x24, [sp, #0x10]
L0061  ldr      x26, [sp], #0x50
L0062  ret
L0063  bl       ext_00011

; 100280  SkillRepeatPlayData::OnTranslateFinish(caster, transId, skillGid)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x23, ext_00336
L0006  ldrb     w8, [x23, #0x82]
L0007  mov      w19, w3
L0008  mov      w20, w2
L0009  mov      x21, x1
L0010  mov      x22, x0
L0011  tbnz     w8, #0, L0020
L0012  adrp     x0, ext_00332
L0013  ldr      x0, [x0, #0x4b8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00332
L0016  ldr      x0, [x0, #0x4c0]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x23, #0x82]
L0020  ldr      x22, [x22, #0x38]
L0021  cbz      x22, L0066
L0022  ldr      w25, [x22, #0x18]
L0023  cmp      w25, #1
L0024  b.lt     L0060
L0025  adrp     x26, ext_00332
L0026  ldr      x26, [x26, #0x4c0]
L0027  mov      w23, wzr
L0028  ldr      x2, [x26]
L0029  mov      x0, x22
L0030  mov      w1, w23
L0031  bl       ext_00039
L0032  cbz      x21, L0066
L0033  mov      x24, x0
L0034  cbz      x0, L0066
L0035  ldr      x8, [x24]
L0036  ldr      w1, [x21, #0x1f8]
L0037  mov      x0, x24
L0038  ldp      x9, x2, [x8, #0x1a8]
L0039  blr      x9
L0040  tbz      w0, #0, L0057
L0041  ldr      x8, [x24]
L0042  mov      x0, x24
L0043  ldp      x9, x1, [x8, #0x198]
L0044  blr      x9
L0045  cbz      x0, L0066
L0046  ldr      w8, [x0, #0x1c]
L0047  cmp      w8, w20
L0048  b.ne     L0057
L0049  ldr      x8, [x24]
L0050  mov      x0, x24
L0051  mov      x1, x21
L0052  mov      w2, w20
L0053  ldr      x9, [x8, #0x238]
L0054  ldr      x4, [x8, #0x240]
L0055  mov      w3, w19
L0056  blr      x9
L0057  add      w23, w23, #1
L0058  cmp      w25, w23
L0059  b.ne     L0028
L0060  ldp      x19, x30, [sp, #0x40]
L0061  ldp      x21, x20, [sp, #0x30]
L0062  ldp      x23, x22, [sp, #0x20]
L0063  ldp      x25, x24, [sp, #0x10]
L0064  ldr      x26, [sp], #0x50
L0065  ret
L0066  bl       ext_00011

; 100281  SkillRepeatPlayData::OnHitScene(caster, triggerData, skillGid)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x23, ext_00336
L0006  ldrb     w8, [x23, #0x83]
L0007  mov      w19, w3
L0008  mov      x20, x2
L0009  mov      x21, x1
L0010  mov      x22, x0
L0011  tbnz     w8, #0, L0020
L0012  adrp     x0, ext_00332
L0013  ldr      x0, [x0, #0x4b8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00332
L0016  ldr      x0, [x0, #0x4c0]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x23, #0x83]
L0020  ldr      x22, [x22, #0x40]
L0021  cbz      x22, L0068
L0022  ldr      w25, [x22, #0x18]
L0023  cmp      w25, #1
L0024  b.lt     L0062
L0025  adrp     x26, ext_00332
L0026  ldr      x26, [x26, #0x4c0]
L0027  mov      w23, wzr
L0028  ldr      x2, [x26]
L0029  mov      x0, x22
L0030  mov      w1, w23
L0031  bl       ext_00039
L0032  cbz      x21, L0068
L0033  mov      x24, x0
L0034  cbz      x0, L0068
L0035  ldr      x8, [x24]
L0036  ldr      w1, [x21, #0x1f8]
L0037  mov      x0, x24
L0038  ldp      x9, x2, [x8, #0x1a8]
L0039  blr      x9
L0040  tbz      w0, #0, L0059
L0041  ldr      x8, [x24]
L0042  mov      x0, x24
L0043  ldp      x9, x1, [x8, #0x198]
L0044  blr      x9
L0045  cbz      x20, L0068
L0046  cbz      x0, L0068
L0047  ldr      w8, [x20, #0x10]
L0048  ldr      w9, [x0, #0x14]
L0049  cmp      w8, w9
L0050  b.ne     L0059
L0051  ldr      x8, [x24]
L0052  mov      x0, x24
L0053  mov      x1, x21
L0054  mov      x2, x20
L0055  ldr      x9, [x8, #0x248]
L0056  ldr      x4, [x8, #0x250]
L0057  mov      w3, w19
L0058  blr      x9
L0059  add      w23, w23, #1
L0060  cmp      w25, w23
L0061  b.ne     L0028
L0062  ldp      x19, x30, [sp, #0x40]
L0063  ldp      x21, x20, [sp, #0x30]
L0064  ldp      x23, x22, [sp, #0x20]
L0065  ldp      x25, x24, [sp, #0x10]
L0066  ldr      x26, [sp], #0x50
L0067  ret
L0068  bl       ext_00011

; 100282  SkillRepeatPlayData::OnSelfTrigger(caster, eventId, skillGid)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x23, ext_00336
L0006  ldrb     w8, [x23, #0x84]
L0007  mov      w19, w3
L0008  mov      w20, w2
L0009  mov      x21, x1
L0010  mov      x22, x0
L0011  tbnz     w8, #0, L0020
L0012  adrp     x0, ext_00332
L0013  ldr      x0, [x0, #0x4b8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00332
L0016  ldr      x0, [x0, #0x4c0]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x23, #0x84]
L0020  ldr      x22, [x22, #0x58]
L0021  cbz      x22, L0065
L0022  ldr      w25, [x22, #0x18]
L0023  cmp      w25, #1
L0024  b.lt     L0059
L0025  adrp     x26, ext_00332
L0026  ldr      x26, [x26, #0x4c0]
L0027  mov      w23, wzr
L0028  ldr      x2, [x26]
L0029  mov      x0, x22
L0030  mov      w1, w23
L0031  bl       ext_00039
L0032  cbz      x21, L0065
L0033  mov      x24, x0
L0034  cbz      x0, L0065
L0035  ldr      x8, [x24]
L0036  ldr      w1, [x21, #0x1f8]
L0037  mov      x0, x24
L0038  ldp      x9, x2, [x8, #0x1a8]
L0039  blr      x9
L0040  tbz      w0, #0, L0056
L0041  ldr      x8, [x24]
L0042  mov      x0, x24
L0043  ldp      x9, x1, [x8, #0x198]
L0044  blr      x9
L0045  cbz      x0, L0065
L0046  ldr      w8, [x0, #0x18]
L0047  cmp      w8, w20
L0048  b.ne     L0056
L0049  ldr      x8, [x24]
L0050  mov      x0, x24
L0051  mov      x1, x21
L0052  mov      w2, w19
L0053  ldr      x9, [x8, #0x258]
L0054  ldr      x3, [x8, #0x260]
L0055  blr      x9
L0056  add      w23, w23, #1
L0057  cmp      w25, w23
L0058  b.ne     L0028
L0059  ldp      x19, x30, [sp, #0x40]
L0060  ldp      x21, x20, [sp, #0x30]
L0061  ldp      x23, x22, [sp, #0x20]
L0062  ldp      x25, x24, [sp, #0x10]
L0063  ldr      x26, [sp], #0x50
L0064  ret
L0065  bl       ext_00011

; 100283  SkillRepeatPlayData::OnScreenEdgeTrigger(caster, screenEdgeData, skillGid)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x23, ext_00336
L0006  ldrb     w8, [x23, #0x85]
L0007  mov      w19, w3
L0008  mov      x20, x2
L0009  mov      x21, x1
L0010  mov      x22, x0
L0011  tbnz     w8, #0, L0020
L0012  adrp     x0, ext_00332
L0013  ldr      x0, [x0, #0x4b8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00332
L0016  ldr      x0, [x0, #0x4c0]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x23, #0x85]
L0020  ldr      x22, [x22, #0x78]
L0021  cbz      x22, L0060
L0022  ldr      w25, [x22, #0x18]
L0023  cmp      w25, #1
L0024  b.lt     L0054
L0025  adrp     x26, ext_00332
L0026  ldr      x26, [x26, #0x4c0]
L0027  mov      w23, wzr
L0028  ldr      x2, [x26]
L0029  mov      x0, x22
L0030  mov      w1, w23
L0031  bl       ext_00039
L0032  cbz      x0, L0060
L0033  ldr      x8, [x0]
L0034  mov      x24, x0
L0035  ldp      x9, x1, [x8, #0x198]
L0036  blr      x9
L0037  cbz      x0, L0060
L0038  cbz      x20, L0060
L0039  ldr      w8, [x0, #0x14]
L0040  ldr      w9, [x20, #0x10]
L0041  cmp      w8, w9
L0042  b.ne     L0051
L0043  ldr      x8, [x24]
L0044  mov      x0, x24
L0045  mov      x1, x21
L0046  mov      x2, x20
L0047  ldr      x9, [x8, #0x268]
L0048  ldr      x4, [x8, #0x270]
L0049  mov      w3, w19
L0050  blr      x9
L0051  add      w23, w23, #1
L0052  cmp      w25, w23
L0053  b.ne     L0028
L0054  ldp      x19, x30, [sp, #0x40]
L0055  ldp      x21, x20, [sp, #0x30]
L0056  ldp      x23, x22, [sp, #0x20]
L0057  ldp      x25, x24, [sp, #0x10]
L0058  ldr      x26, [sp], #0x50
L0059  ret
L0060  bl       ext_00011

; 100284  SkillRepeatPlayData::OnEnergyStorageTrigger(caster, eventId, skillGid)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x23, ext_00336
L0006  ldrb     w8, [x23, #0x86]
L0007  mov      w19, w3
L0008  mov      w20, w2
L0009  mov      x21, x1
L0010  mov      x22, x0
L0011  tbnz     w8, #0, L0020
L0012  adrp     x0, ext_00332
L0013  ldr      x0, [x0, #0x4b8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00332
L0016  ldr      x0, [x0, #0x4c0]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x23, #0x86]
L0020  ldr      x22, [x22, #0x68]
L0021  cbz      x22, L0065
L0022  ldr      w25, [x22, #0x18]
L0023  cmp      w25, #1
L0024  b.lt     L0059
L0025  adrp     x26, ext_00332
L0026  ldr      x26, [x26, #0x4c0]
L0027  mov      w23, wzr
L0028  ldr      x2, [x26]
L0029  mov      x0, x22
L0030  mov      w1, w23
L0031  bl       ext_00039
L0032  cbz      x21, L0065
L0033  mov      x24, x0
L0034  cbz      x0, L0065
L0035  ldr      x8, [x24]
L0036  ldr      w1, [x21, #0x1f8]
L0037  mov      x0, x24
L0038  ldp      x9, x2, [x8, #0x1a8]
L0039  blr      x9
L0040  tbz      w0, #0, L0056
L0041  ldr      x8, [x24]
L0042  mov      x0, x24
L0043  ldp      x9, x1, [x8, #0x198]
L0044  blr      x9
L0045  cbz      x0, L0065
L0046  ldr      w8, [x0, #0x20]
L0047  cmp      w8, w20
L0048  b.ne     L0056
L0049  ldr      x8, [x24]
L0050  mov      x0, x24
L0051  mov      x1, x21
L0052  mov      w2, w19
L0053  ldr      x9, [x8, #0x288]
L0054  ldr      x3, [x8, #0x290]
L0055  blr      x9
L0056  add      w23, w23, #1
L0057  cmp      w25, w23
L0058  b.ne     L0028
L0059  ldp      x19, x30, [sp, #0x40]
L0060  ldp      x21, x20, [sp, #0x30]
L0061  ldp      x23, x22, [sp, #0x20]
L0062  ldp      x25, x24, [sp, #0x10]
L0063  ldr      x26, [sp], #0x50
L0064  ret
L0065  bl       ext_00011

; 100285  SkillRepeatPlayData::ApplySubSkillChangeBullet(switchLv)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00336
L0004  adrp     x22, ext_00191
L0005  ldrb     w8, [x21, #0x87]
L0006  ldr      x22, [x22, #0x420]
L0007  mov      w19, w1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0021
L0010  adrp     x0, ext_00191
L0011  ldr      x0, [x0, #0x420]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00332
L0014  ldr      x0, [x0, #0x4b8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00332
L0017  ldr      x0, [x0, #0x4c0]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x21, #0x87]
L0021  ldr      x0, [x22]
L0022  bl       ext_00030
L0023  cbz      x0, L0050
L0024  ldr      w1, [x20, #0x1c]
L0025  mov      x2, xzr
L0026  bl       SkillDispConfigMgr::GetSkillDispData
L0027  cbz      x0, L0051
L0028  mov      x21, x0
L0029  ldr      x0, [x20, #0x28]
L0030  cbz      x0, L0050
L0031  adrp     x23, ext_00332
L0032  ldr      x23, [x23, #0x4c0]
L0033  mov      w22, wzr
L0034  ldr      w8, [x0, #0x18]
L0035  cmp      w22, w8
L0036  b.ge     L0051
L0037  ldr      x2, [x23]
L0038  mov      w1, w22
L0039  bl       ext_00039
L0040  cbz      x0, L0050
L0041  ldr      x8, [x0]
L0042  mov      x1, x21
L0043  mov      w2, w19
L0044  ldr      x9, [x8, #0x2b8]
L0045  ldr      x3, [x8, #0x2c0]
L0046  blr      x9
L0047  ldr      x0, [x20, #0x28]
L0048  add      w22, w22, #1
L0049  cbnz     x0, L0034
L0050  bl       ext_00011
L0051  ldp      x19, x30, [sp, #0x20]
L0052  ldp      x21, x20, [sp, #0x10]
L0053  ldp      x23, x22, [sp], #0x30
L0054  ret

; 100286  SkillRepeatPlayData::OnTriggerMustProfoundMeaning(isMustProfoundMeaning)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00336
L0004  ldrb     w8, [x20, #0x88]
L0005  mov      w21, w1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00332
L0009  ldr      x0, [x0, #0x4b8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00332
L0012  ldr      x0, [x0, #0x4c0]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0x88]
L0016  ldr      x0, [x19, #0x28]
L0017  cbz      x0, L0037
L0018  adrp     x22, ext_00332
L0019  ldr      x22, [x22, #0x4c0]
L0020  mov      w20, wzr
L0021  and      w21, w21, #1
L0022  ldr      w8, [x0, #0x18]
L0023  cmp      w20, w8
L0024  b.ge     L0038
L0025  ldr      x2, [x22]
L0026  mov      w1, w20
L0027  bl       ext_00039
L0028  cbz      x0, L0037
L0029  ldr      x8, [x0]
L0030  mov      w1, w21
L0031  ldr      x9, [x8, #0x278]
L0032  ldr      x2, [x8, #0x280]
L0033  blr      x9
L0034  ldr      x0, [x19, #0x28]
L0035  add      w20, w20, #1
L0036  cbnz     x0, L0022
L0037  bl       ext_00011
L0038  ldp      x19, x30, [sp, #0x20]
L0039  ldp      x21, x20, [sp, #0x10]
L0040  ldr      x22, [sp], #0x30
L0041  ret

; 100287  SkillRepeatPlayData::TriggerSkillStartEvent(caster, playData)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00336
L0004  ldrb     w8, [x22, #0x89]
L0005  mov      x19, x2
L0006  mov      x20, x1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00332
L0010  ldr      x0, [x0, #0x4b8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00332
L0013  ldr      x0, [x0, #0x4c0]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x22, #0x89]
L0017  ldr      x0, [x21, #0x28]
L0018  cbz      x0, L0036
L0019  adrp     x23, ext_00332
L0020  ldr      x23, [x23, #0x4c0]
L0021  mov      w22, wzr
L0022  ldr      w8, [x0, #0x18]
L0023  cmp      w22, w8
L0024  b.ge     L0037
L0025  ldr      x2, [x23]
L0026  mov      w1, w22
L0027  bl       ext_00039
L0028  cbz      x0, L0036
L0029  mov      x1, x20
L0030  mov      x2, x19
L0031  mov      x3, xzr
L0032  bl       SkillElementRepeatHandle::Start
L0033  ldr      x0, [x21, #0x28]
L0034  add      w22, w22, #1
L0035  cbnz     x0, L0022
L0036  bl       ext_00011
L0037  ldp      x19, x30, [sp, #0x20]
L0038  ldp      x21, x20, [sp, #0x10]
L0039  ldp      x23, x22, [sp], #0x30
L0040  ret
