; 100135  SkillRepeatLightChainHandle::.ctor(elemData)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00336
L0004  adrp     x22, ext_00332
L0005  ldrb     w8, [x21, #0x21]
L0006  ldr      x22, [x22, #0x270]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00332
L0011  ldr      x0, [x0, #0x270]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0x21]
L0015  ldr      x2, [x22]
L0016  mov      x0, x20
L0017  mov      x1, x19
L0018  ldp      x19, x30, [sp, #0x20]
L0019  ldp      x21, x20, [sp, #0x10]
L0020  ldr      x22, [sp], #0x30
L0021  b        ext_00335

; 100136  SkillRepeatLightChainHandle::OnTriggerMustProfoundMeaning(isMustProfoundMeaning)
L0000  and      w8, w1, #1
L0001  strb     w8, [x0, #0x68]
L0002  ret

; 100137  SkillRepeatLightChainHandle::CheckElementConfig(errField)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  ldrb     w8, [x20, #0x22]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00332
L0010  ldr      x0, [x0, #0x278]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00332
L0013  ldr      x0, [x0, #0x1a8]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0x22]
L0017  ldr      x8, [x19, #0x60]
L0018  cbz      x8, L0057
L0019  ldr      x9, [x8, #0x48]
L0020  cbz      x9, L0057
L0021  ldr      w10, [x9, #0x10]
L0022  cmp      w10, #4
L0023  b.eq     L0026
L0024  cmp      w10, #1
L0025  b.ne     L0053
L0026  ldr      x10, [x8, #0x60]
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

; 100138  SkillRepeatLightChainHandle::OnHitScene(caster, triggerData, skillGid)
L0000  sub      sp, sp, #0xc0
L0001  str      x28, [sp, #0x60]
L0002  stp      x27, x26, [sp, #0x70]
L0003  stp      x25, x24, [sp, #0x80]
L0004  stp      x23, x22, [sp, #0x90]
L0005  stp      x21, x20, [sp, #0xa0]
L0006  stp      x19, x30, [sp, #0xb0]
L0007  adrp     x22, ext_00336
L0008  ldrb     w8, [x22, #0x23]
L0009  mov      w20, w3
L0010  mov      x19, x1
L0011  mov      x21, x0
L0012  tbnz     w8, #0, L0024
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0xd68]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00332
L0017  ldr      x0, [x0, #0x278]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0x688]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x22, #0x23]
L0024  mov      x0, x19
L0025  mov      x1, xzr
L0026  mov      x2, xzr
L0027  bl       ActorEntity::op_Equality
L0028  tbnz     w0, #0, L0075
L0029  adrp     x28, ext_00001
L0030  adrp     x27, ext_00241
L0031  ldr      x22, [x21, #0x10]
L0032  ldr      w23, [x21, #0x28]
L0033  ldr      x24, [x21, #0x60]
L0034  ldr      x25, [x21, #0x30]
L0035  ldr      x28, [x28, #0x688]
L0036  ldr      x27, [x27, #0xd68]
L0037  mov      x0, x21
L0038  mov      w1, w20
L0039  bl       SkillElementRepeatHandle::GetDamageRate
L0040  ldr      x8, [x28]
L0041  mov      x26, x0
L0042  ldr      w9, [x8, #0xe0]
L0043  cbnz     w9, L0047
L0044  mov      x0, x8
L0045  bl       ext_00016
L0046  ldr      x8, [x28]
L0047  ldr      x8, [x8, #0xb8]
L0048  ldr      x0, [x27]
L0049  ldr      x9, [x8, #0x48]
L0050  ldur     q0, [x8, #0x38]
L0051  str      x9, [sp, #0x50]
L0052  str      q0, [sp, #0x40]
L0053  ldr      w8, [x0, #0xe0]
L0054  ldrb     w21, [x21, #0x68]
L0055  cbnz     w8, L0057
L0056  bl       ext_00016
L0057  ldr      q0, [sp, #0x40]
L0058  ldr      x8, [sp, #0x50]
L0059  cmp      w21, #0
L0060  cset     w9, ne
L0061  add      x7, sp, #0x20
L0062  mov      x0, x22
L0063  mov      w1, w23
L0064  mov      x2, x24
L0065  mov      x3, x25
L0066  mov      x4, x26
L0067  mov      x5, x19
L0068  mov      x6, xzr
L0069  str      q0, [sp, #0x20]
L0070  str      x8, [sp, #0x30]
L0071  str      w20, [sp, #0x10]
L0072  strb     w9, [sp, #8]
L0073  str      xzr, [sp]
L0074  bl       SkillLightChainHandle::CreateBullet
L0075  ldp      x19, x30, [sp, #0xb0]
L0076  ldp      x21, x20, [sp, #0xa0]
L0077  ldp      x23, x22, [sp, #0x90]
L0078  ldp      x25, x24, [sp, #0x80]
L0079  ldp      x27, x26, [sp, #0x70]
L0080  ldr      x28, [sp, #0x60]
L0081  add      sp, sp, #0xc0
L0082  ret

; 100139  SkillRepeatLightChainHandle::OnShootTarget(caster, shootData, skillGid)
L0000  sub      sp, sp, #0xe0
L0001  stp      x28, x27, [sp, #0x80]
L0002  stp      x26, x25, [sp, #0x90]
L0003  stp      x24, x23, [sp, #0xa0]
L0004  stp      x22, x21, [sp, #0xb0]
L0005  stp      x20, x19, [sp, #0xc0]
L0006  stp      x29, x30, [sp, #0xd0]
L0007  adrp     x19, ext_00336
L0008  ldrb     w8, [x19, #0x24]
L0009  mov      x22, x2
L0010  mov      x27, x1
L0011  mov      x21, x0
L0012  str      w3, [sp, #0x3c]
L0013  tbnz     w8, #0, L0031
L0014  adrp     x0, ext_00332
L0015  ldr      x0, [x0, #0x178]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00332
L0018  ldr      x0, [x0, #0x180]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00241
L0021  ldr      x0, [x0, #0xd68]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00332
L0024  ldr      x0, [x0, #0x278]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00001
L0027  ldr      x0, [x0, #0x688]
L0028  bl       ext_00002
L0029  mov      w8, #1
L0030  strb     w8, [x19, #0x24]
L0031  mov      x0, x27
L0032  mov      x1, xzr
L0033  mov      x2, xzr
L0034  bl       ActorEntity::op_Equality
L0035  tbnz     w0, #0, L0124
L0036  cbz      x22, L0132
L0037  ldr      x26, [x22, #0x10]
L0038  cbz      x26, L0132
L0039  ldr      x9, [x21, #0x60]
L0040  ldr      x8, [x21]
L0041  ldr      w19, [x26, #0x18]
L0042  mov      x0, x21
L0043  str      x9, [sp, #0x28]
L0044  ldp      x9, x1, [x8, #0x198]
L0045  blr      x9
L0046  cmp      w19, #1
L0047  b.lt     L0124
L0048  adrp     x22, ext_00332
L0049  ldr      x22, [x22, #0x180]
L0050  mov      x24, x0
L0051  mov      w25, wzr
L0052  str      w19, [sp, #0x24]
L0053  ldr      x2, [x22]
L0054  mov      x0, x26
L0055  mov      w1, w25
L0056  bl       ext_00039
L0057  ldr      x9, [x21, #0x10]
L0058  cbz      x9, L0132
L0059  ldr      x8, [x21, #0x60]
L0060  cbz      x8, L0132
L0061  mov      x23, x0
L0062  ldr      x0, [x9, #0x68]
L0063  cbz      x0, L0132
L0064  ldr      w3, [x21, #0x28]
L0065  ldr      x5, [x8, #0x30]
L0066  mov      x1, x24
L0067  mov      x2, x23
L0068  mov      x4, x27
L0069  mov      x6, xzr
L0070  bl       SkillShootUtil::CanTriggerTarget
L0071  tbz      w0, #0, L0121
L0072  cbz      x23, L0132
L0073  ldr      x8, [x21, #0x10]
L0074  ldr      w1, [sp, #0x3c]
L0075  ldr      x20, [x23, #0x28]
L0076  ldr      w28, [x21, #0x28]
L0077  ldr      x29, [x21, #0x30]
L0078  mov      x0, x21
L0079  str      x8, [sp, #0x30]
L0080  bl       SkillElementRepeatHandle::GetDamageRate
L0081  adrp     x19, ext_00001
L0082  ldr      x19, [x19, #0x688]
L0083  mov      x23, x0
L0084  ldr      x8, [x19]
L0085  ldr      w9, [x8, #0xe0]
L0086  cbnz     w9, L0090
L0087  mov      x0, x8
L0088  bl       ext_00016
L0089  ldr      x8, [x19]
L0090  ldr      x8, [x8, #0xb8]
L0091  ldr      x9, [x8, #0x48]
L0092  ldur     q0, [x8, #0x38]
L0093  adrp     x8, ext_00241
L0094  ldr      x8, [x8, #0xd68]
L0095  str      x9, [sp, #0x70]
L0096  str      q0, [sp, #0x60]
L0097  ldrb     w19, [x21, #0x68]
L0098  ldr      x0, [x8]
L0099  ldr      w8, [x0, #0xe0]
L0100  cbnz     w8, L0102
L0101  bl       ext_00016
L0102  ldr      x8, [sp, #0x70]
L0103  ldr      q0, [sp, #0x60]
L0104  ldp      x2, x0, [sp, #0x28]
L0105  cmp      w19, #0
L0106  str      x8, [sp, #0x50]
L0107  ldr      w8, [sp, #0x3c]
L0108  cset     w9, ne
L0109  add      x7, sp, #0x40
L0110  mov      w1, w28
L0111  mov      x3, x29
L0112  mov      x4, x23
L0113  mov      x5, x27
L0114  mov      x6, x20
L0115  str      q0, [sp, #0x40]
L0116  str      w8, [sp, #0x10]
L0117  strb     w9, [sp, #8]
L0118  str      x20, [sp]
L0119  bl       SkillLightChainHandle::CreateBullet
L0120  ldr      w19, [sp, #0x24]
L0121  add      w25, w25, #1
L0122  cmp      w19, w25
L0123  b.ne     L0053
L0124  ldp      x29, x30, [sp, #0xd0]
L0125  ldp      x20, x19, [sp, #0xc0]
L0126  ldp      x22, x21, [sp, #0xb0]
L0127  ldp      x24, x23, [sp, #0xa0]
L0128  ldp      x26, x25, [sp, #0x90]
L0129  ldp      x28, x27, [sp, #0x80]
L0130  add      sp, sp, #0xe0
L0131  ret
L0132  bl       ext_00011

; 100140  SkillRepeatLightChainHandle::OnTranslateFinish(caster, transId, skillGid)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      x20, x1
L0003  mov      x21, x0
L0004  mov      x0, x1
L0005  mov      x1, xzr
L0006  mov      x2, xzr
L0007  mov      w19, w3
L0008  bl       ActorEntity::op_Equality
L0009  tbz      w0, #0, L0013
L0010  ldp      x19, x30, [sp, #0x10]
L0011  ldp      x21, x20, [sp], #0x20
L0012  ret
L0013  ldr      x8, [x21]
L0014  mov      w2, w19
L0015  ldp      x19, x30, [sp, #0x10]
L0016  mov      x0, x21
L0017  ldr      x4, [x8, #0x258]
L0018  ldr      x3, [x8, #0x260]
L0019  mov      x1, x20
L0020  ldp      x21, x20, [sp], #0x20
L0021  br       x4

; 100141  SkillRepeatLightChainHandle::OnSelfTrigger(caster, skillGid)
L0000  sub      sp, sp, #0xc0
L0001  str      x28, [sp, #0x60]
L0002  stp      x27, x26, [sp, #0x70]
L0003  stp      x25, x24, [sp, #0x80]
L0004  stp      x23, x22, [sp, #0x90]
L0005  stp      x21, x20, [sp, #0xa0]
L0006  stp      x19, x30, [sp, #0xb0]
L0007  adrp     x22, ext_00336
L0008  ldrb     w8, [x22, #0x25]
L0009  mov      w20, w2
L0010  mov      x19, x1
L0011  mov      x21, x0
L0012  tbnz     w8, #0, L0024
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0xd68]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00332
L0017  ldr      x0, [x0, #0x278]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0x688]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x22, #0x25]
L0024  mov      x0, x19
L0025  mov      x1, xzr
L0026  mov      x2, xzr
L0027  bl       ActorEntity::op_Equality
L0028  tbnz     w0, #0, L0082
L0029  ldr      x22, [x21, #0x60]
L0030  cbz      x22, L0090
L0031  ldr      x8, [x22, #0x58]
L0032  cbz      x8, L0090
L0033  ldr      x8, [x8, #0x20]
L0034  cbz      x8, L0090
L0035  ldr      w8, [x8, #0x10]
L0036  cbnz     w8, L0082
L0037  adrp     x28, ext_00001
L0038  adrp     x27, ext_00241
L0039  ldr      x23, [x21, #0x10]
L0040  ldr      w24, [x21, #0x28]
L0041  ldr      x25, [x21, #0x30]
L0042  ldr      x28, [x28, #0x688]
L0043  ldr      x27, [x27, #0xd68]
L0044  mov      x0, x21
L0045  mov      w1, w20
L0046  bl       SkillElementRepeatHandle::GetDamageRate
L0047  ldr      x8, [x28]
L0048  mov      x26, x0
L0049  ldr      w9, [x8, #0xe0]
L0050  cbnz     w9, L0054
L0051  mov      x0, x8
L0052  bl       ext_00016
L0053  ldr      x8, [x28]
L0054  ldr      x8, [x8, #0xb8]
L0055  ldr      x0, [x27]
L0056  ldr      x9, [x8, #0x48]
L0057  ldur     q0, [x8, #0x38]
L0058  str      x9, [sp, #0x50]
L0059  str      q0, [sp, #0x40]
L0060  ldr      w8, [x0, #0xe0]
L0061  ldrb     w21, [x21, #0x68]
L0062  cbnz     w8, L0064
L0063  bl       ext_00016
L0064  ldr      q0, [sp, #0x40]
L0065  ldr      x8, [sp, #0x50]
L0066  cmp      w21, #0
L0067  cset     w9, ne
L0068  add      x7, sp, #0x20
L0069  mov      x0, x23
L0070  mov      w1, w24
L0071  mov      x2, x22
L0072  mov      x3, x25
L0073  mov      x4, x26
L0074  mov      x5, x19
L0075  mov      x6, xzr
L0076  str      q0, [sp, #0x20]
L0077  str      x8, [sp, #0x30]
L0078  str      w20, [sp, #0x10]
L0079  strb     w9, [sp, #8]
L0080  str      xzr, [sp]
L0081  bl       SkillLightChainHandle::CreateBullet
L0082  ldp      x19, x30, [sp, #0xb0]
L0083  ldp      x21, x20, [sp, #0xa0]
L0084  ldp      x23, x22, [sp, #0x90]
L0085  ldp      x25, x24, [sp, #0x80]
L0086  ldp      x27, x26, [sp, #0x70]
L0087  ldr      x28, [sp, #0x60]
L0088  add      sp, sp, #0xc0
L0089  ret
L0090  bl       ext_00011
