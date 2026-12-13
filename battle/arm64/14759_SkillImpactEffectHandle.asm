; 99515  SkillImpactEffectHandle::.ctor(ownActor)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00001
L0005  ldrb     w8, [x21, #0xec3]
L0006  ldr      x22, [x22, #0x698]
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0xec3]
L0015  ldr      x0, [x22]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0019
L0018  bl       ext_00016
L0019  mov      w0, wzr
L0020  mov      x1, xzr
L0021  bl       FP::op_Implicit
L0022  str      x0, [x19, #0x18]
L0023  mov      w0, wzr
L0024  mov      x1, xzr
L0025  bl       FP::op_Implicit
L0026  str      x0, [x19, #0x20]
L0027  mov      w0, wzr
L0028  mov      x1, xzr
L0029  bl       FP::op_Implicit
L0030  str      x0, [x19, #0x28]
L0031  mov      x0, x19
L0032  mov      x1, xzr
L0033  bl       ext_00015
L0034  str      x20, [x19, #0x78]
L0035  cbz      x20, L0042
L0036  ldr      x8, [x20, #0x10]
L0037  str      x8, [x19, #0x80]
L0038  ldp      x19, x30, [sp, #0x20]
L0039  ldp      x21, x20, [sp, #0x10]
L0040  ldr      x22, [sp], #0x30
L0041  ret
L0042  bl       ext_00011

; 99516  SkillImpactEffectHandle::ProcessImpactEffect(caster, damage, impactData, source)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0xec4]
L0006  mov      x19, x3
L0007  mov      x20, x2
L0008  mov      x21, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xa50]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x22, #0xec4]
L0015  cbz      x20, L0068
L0016  ldrb     w8, [x20, #0x27]
L0017  cbz      w8, L0023
L0018  ldp      x19, x30, [sp, #0x30]
L0019  ldp      x21, x20, [sp, #0x20]
L0020  ldp      x23, x22, [sp, #0x10]
L0021  ldr      x24, [sp], #0x40
L0022  ret
L0023  cbz      x19, L0068
L0024  adrp     x8, ext_00001
L0025  ldr      x8, [x8, #0xa50]
L0026  ldr      w24, [x19, #0x14]
L0027  ldp      x23, x22, [x20, #0x10]
L0028  ldr      x0, [x8]
L0029  ldr      w8, [x0, #0xe0]
L0030  cbnz     w8, L0032
L0031  bl       ext_00016
L0032  mov      w0, wzr
L0033  mov      x1, xzr
L0034  bl       Int128::op_Implicit
L0035  mov      x2, x0
L0036  mov      x3, x1
L0037  mov      x0, x23
L0038  mov      x1, x22
L0039  mov      x4, xzr
L0040  bl       Int128::op_GreaterThan
L0041  tbz      w0, #0, L0056
L0042  cmp      w24, #7
L0043  b.eq     L0060
L0044  cmp      w24, #2
L0045  b.ne     L0018
L0046  ldrb     w8, [x21, #0x10]
L0047  cbz      w8, L0018
L0048  mov      x0, x21
L0049  mov      x1, x20
L0050  mov      x2, x19
L0051  ldp      x19, x30, [sp, #0x30]
L0052  ldp      x21, x20, [sp, #0x20]
L0053  ldp      x23, x22, [sp, #0x10]
L0054  ldr      x24, [sp], #0x40
L0055  b        SkillImpactEffectHandle::OnHitBackOffEffect
L0056  cmp      w24, #8
L0057  b.ne     L0018
L0058  ldrb     w8, [x21, #0x10]
L0059  cbz      w8, L0018
L0060  mov      x0, x21
L0061  mov      x1, x20
L0062  mov      x2, x19
L0063  ldp      x19, x30, [sp, #0x30]
L0064  ldp      x21, x20, [sp, #0x20]
L0065  ldp      x23, x22, [sp, #0x10]
L0066  ldr      x24, [sp], #0x40
L0067  b        SkillImpactEffectHandle::OnImpactHitMove
L0068  bl       ext_00011

; 99517  SkillImpactEffectHandle::OnHitBackOffEffect(damage, impactData, caster, source)
L0000  sub      sp, sp, #0x90
L0001  str      x26, [sp, #0x40]
L0002  stp      x25, x24, [sp, #0x50]
L0003  stp      x23, x22, [sp, #0x60]
L0004  stp      x21, x20, [sp, #0x70]
L0005  stp      x19, x30, [sp, #0x80]
L0006  adrp     x22, ext_00000
L0007  ldrb     w8, [x22, #0xec5]
L0008  mov      x20, x2
L0009  mov      x21, x1
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0017
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x22, #0xec5]
L0017  ldrb     w8, [x19, #0x10]
L0018  cbz      w8, L0131
L0019  cbz      x20, L0138
L0020  adrp     x26, ext_00001
L0021  ldr      x26, [x26, #0x698]
L0022  ldr      x23, [x20, #0x40]
L0023  ldr      x22, [x20, #0x50]
L0024  ldr      x0, [x26]
L0025  ldr      w8, [x0, #0xe0]
L0026  cbnz     w8, L0029
L0027  bl       ext_00016
L0028  ldr      x0, [x26]
L0029  ldr      x8, [x0, #0xb8]
L0030  mov      x0, x23
L0031  mov      x2, xzr
L0032  ldr      x24, [x8, #0x30]
L0033  mov      x1, x24
L0034  bl       FP::op_GreaterThan
L0035  ldr      x8, [x26]
L0036  mov      w25, w0
L0037  ldr      w9, [x8, #0xe0]
L0038  cbnz     w9, L0041
L0039  mov      x0, x8
L0040  bl       ext_00016
L0041  mov      w0, #1
L0042  mov      x1, xzr
L0043  bl       FP::op_Implicit
L0044  mov      x1, x24
L0045  mov      x2, xzr
L0046  bl       FP::op_Addition
L0047  mov      x1, x0
L0048  tbz      w25, #0, L0054
L0049  mov      x0, x23
L0050  mov      x2, xzr
L0051  bl       FP::op_Multiply
L0052  mov      x23, x0
L0053  b        L0058
L0054  mov      x0, x22
L0055  mov      x2, xzr
L0056  bl       FP::op_Multiply
L0057  mov      x22, x0
L0058  ldr      x0, [x26]
L0059  ldr      x24, [x19, #0x18]
L0060  ldr      w8, [x0, #0xe0]
L0061  cbnz     w8, L0063
L0062  bl       ext_00016
L0063  mov      w0, wzr
L0064  mov      x1, xzr
L0065  bl       FP::op_Implicit
L0066  mov      x1, x0
L0067  mov      x0, x24
L0068  mov      x2, xzr
L0069  bl       FP::op_Equality
L0070  tbz      w0, #0, L0097
L0071  ldr      x0, [x26]
L0072  ldr      x24, [x19, #0x20]
L0073  ldr      w8, [x0, #0xe0]
L0074  cbnz     w8, L0076
L0075  bl       ext_00016
L0076  mov      w0, wzr
L0077  mov      x1, xzr
L0078  bl       FP::op_Implicit
L0079  mov      x1, x0
L0080  mov      x0, x24
L0081  mov      x2, xzr
L0082  bl       FP::op_Equality
L0083  tbz      w0, #0, L0097
L0084  ldr      x8, [x19, #0x80]
L0085  cbz      x8, L0138
L0086  ldr      x8, [x8, #0x20]
L0087  str      x8, [x19, #0x20]
L0088  ldr      x8, [x20, #0x48]
L0089  str      x8, [x19, #0x18]
L0090  cbz      x21, L0138
L0091  ldr      x8, [x21, #0x40]
L0092  ldr      q0, [x21, #0x30]
L0093  add      x1, sp, #0x20
L0094  str      x8, [sp, #0x30]
L0095  str      q0, [sp, #0x20]
L0096  b        L0125
L0097  ldr      x8, [x19, #0x80]
L0098  cbz      x8, L0138
L0099  ldr      x0, [x26]
L0100  ldr      x24, [x8, #0x20]
L0101  ldr      x25, [x19, #0x20]
L0102  ldr      w8, [x0, #0xe0]
L0103  cbnz     w8, L0105
L0104  bl       ext_00016
L0105  mov      x0, x24
L0106  mov      x1, x25
L0107  mov      x2, xzr
L0108  bl       FP::op_Subtraction
L0109  ldr      x1, [x19, #0x18]
L0110  mov      x2, xzr
L0111  bl       FP::op_GreaterThanOrEqual
L0112  tbz      w0, #0, L0131
L0113  ldr      x8, [x19, #0x80]
L0114  cbz      x8, L0138
L0115  ldr      x8, [x8, #0x20]
L0116  str      x8, [x19, #0x20]
L0117  ldr      x8, [x20, #0x48]
L0118  str      x8, [x19, #0x18]
L0119  cbz      x21, L0138
L0120  ldr      x8, [x21, #0x40]
L0121  ldr      q0, [x21, #0x30]
L0122  mov      x1, sp
L0123  str      x8, [sp, #0x10]
L0124  str      q0, [sp]
L0125  ldp      x5, x4, [x20, #0x58]
L0126  mov      x0, x19
L0127  mov      x2, x23
L0128  mov      x3, x22
L0129  mov      w6, wzr
L0130  bl       SkillImpactEffectHandle::StartDisplayBackOffEffect
L0131  ldp      x19, x30, [sp, #0x80]
L0132  ldp      x21, x20, [sp, #0x70]
L0133  ldp      x23, x22, [sp, #0x60]
L0134  ldp      x25, x24, [sp, #0x50]
L0135  ldr      x26, [sp, #0x40]
L0136  add      sp, sp, #0x90
L0137  ret
L0138  bl       ext_00011

; 99518  SkillImpactEffectHandle::OnImpactHitMove(damage, impactData)
L0000  sub      sp, sp, #0xc0
L0001  stp      x23, x22, [sp, #0x90]
L0002  stp      x21, x20, [sp, #0xa0]
L0003  stp      x19, x30, [sp, #0xb0]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0xec6]
L0006  mov      x20, x2
L0007  mov      x21, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x688]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x22, #0xec6]
L0018  cbz      x20, L0112
L0019  ldrb     w8, [x20, #0x70]
L0020  ldr      x23, [x20, #0x68]
L0021  cbz      w8, L0028
L0022  ldr      x0, [x19, #0x78]
L0023  cbz      x0, L0112
L0024  ldr      x8, [x0]
L0025  ldp      x9, x1, [x8, #0x1f8]
L0026  blr      x9
L0027  tbz      w0, #0, L0107
L0028  cbz      x23, L0112
L0029  adrp     x22, ext_00001
L0030  ldrb     w8, [x23, #0x14]
L0031  ldr      x22, [x22, #0x698]
L0032  cbz      w8, L0051
L0033  ldr      x0, [x22]
L0034  ldr      w8, [x0, #0xe0]
L0035  cbnz     w8, L0037
L0036  bl       ext_00016
L0037  mov      w0, wzr
L0038  mov      x1, xzr
L0039  bl       FP::op_Implicit
L0040  ldrb     w8, [x23, #0x14]
L0041  mov      x20, x0
L0042  cbz      w8, L0052
L0043  ldr      x8, [x19, #0x80]
L0044  cbz      x8, L0112
L0045  ldr      x0, [x8, #0x58]
L0046  cbz      x0, L0112
L0047  add      x1, x19, #0x30
L0048  mov      x2, xzr
L0049  bl       FTimerMgr::DestroyTimer
L0050  b        L0052
L0051  ldr      x20, [x20, #0x60]
L0052  ldr      w8, [x23, #0x10]
L0053  cmp      w8, #1
L0054  b.eq     L0095
L0055  cbnz     w8, L0107
L0056  cbz      x21, L0112
L0057  ldr      q0, [x21, #0x30]
L0058  ldp      x8, x21, [x21, #0x40]
L0059  ldr      x0, [x22]
L0060  adrp     x22, ext_00001
L0061  str      q0, [sp, #0x70]
L0062  str      x8, [sp, #0x80]
L0063  ldr      w8, [x0, #0xe0]
L0064  ldr      x22, [x22, #0x688]
L0065  cbnz     w8, L0067
L0066  bl       ext_00016
L0067  mov      w0, #-1
L0068  mov      x1, xzr
L0069  bl       FP::op_Implicit
L0070  ldr      x8, [x22]
L0071  mov      x22, x0
L0072  ldr      w9, [x8, #0xe0]
L0073  cbnz     w9, L0076
L0074  mov      x0, x8
L0075  bl       ext_00016
L0076  ldr      x8, [sp, #0x80]
L0077  ldr      q0, [sp, #0x70]
L0078  add      x0, sp, #0x40
L0079  mov      x1, x22
L0080  str      x8, [sp, #0x50]
L0081  add      x8, sp, #0x58
L0082  mov      x2, xzr
L0083  str      q0, [sp, #0x40]
L0084  bl       TSVector::op_Multiply
L0085  ldur     q0, [sp, #0x58]
L0086  ldr      x8, [sp, #0x68]
L0087  add      x1, sp, #0x20
L0088  mov      w6, #1
L0089  str      q0, [sp, #0x20]
L0090  str      x8, [sp, #0x30]
L0091  ldp      x3, x5, [x23, #0x20]
L0092  mov      x0, x19
L0093  mov      x2, x21
L0094  b        L0105
L0095  cbz      x21, L0112
L0096  ldr      x8, [x21, #0x40]
L0097  ldr      q0, [x21, #0x30]
L0098  mov      x1, sp
L0099  mov      w6, #1
L0100  str      x8, [sp, #0x10]
L0101  str      q0, [sp]
L0102  ldp      x2, x3, [x23, #0x18]
L0103  ldr      x5, [x23, #0x28]
L0104  mov      x0, x19
L0105  mov      x4, x20
L0106  bl       SkillImpactEffectHandle::StartDisplayBackOffEffect
L0107  ldp      x19, x30, [sp, #0xb0]
L0108  ldp      x21, x20, [sp, #0xa0]
L0109  ldp      x23, x22, [sp, #0x90]
L0110  add      sp, sp, #0xc0
L0111  ret
L0112  bl       ext_00011

; 99519  SkillImpactEffectHandle::StartDisplayBackOffEffect(backDir, dist, durTime, minInterval, accelTime, forceMove)
L0000  sub      sp, sp, #0xa0
L0001  str      x28, [sp, #0x40]
L0002  stp      x27, x26, [sp, #0x50]
L0003  stp      x25, x24, [sp, #0x60]
L0004  stp      x23, x22, [sp, #0x70]
L0005  stp      x21, x20, [sp, #0x80]
L0006  stp      x19, x30, [sp, #0x90]
L0007  adrp     x23, ext_00000
L0008  ldrb     w8, [x23, #0xec7]
L0009  mov      w20, w6
L0010  mov      x24, x5
L0011  mov      x26, x4
L0012  mov      x22, x3
L0013  mov      x21, x2
L0014  mov      x25, x1
L0015  mov      x19, x0
L0016  tbnz     w8, #0, L0037
L0017  adrp     x0, ext_00023
L0018  ldr      x0, [x0, #0xb28]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0x698]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00241
L0024  ldr      x0, [x0, #0x878]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00001
L0027  ldr      x0, [x0, #0xaa0]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00001
L0030  ldr      x0, [x0, #0x688]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00241
L0033  ldr      x0, [x0, #0x880]
L0034  bl       ext_00002
L0035  mov      w8, #1
L0036  strb     w8, [x23, #0xec7]
L0037  ldr      x8, [x19, #0x80]
L0038  cbz      x8, L0293
L0039  adrp     x28, ext_00001
L0040  ldr      x28, [x28, #0x698]
L0041  ldr      x27, [x19, #0x28]
L0042  ldr      x23, [x8, #0x20]
L0043  ldr      x0, [x28]
L0044  ldr      w9, [x0, #0xe0]
L0045  cbnz     w9, L0047
L0046  bl       ext_00016
L0047  mov      x0, x27
L0048  mov      x1, x26
L0049  mov      x2, xzr
L0050  bl       FP::op_Addition
L0051  mov      x1, x23
L0052  mov      x2, xzr
L0053  bl       FP::op_GreaterThan
L0054  tbnz     w0, #0, L0285
L0055  ldr      x8, [x19, #0x78]
L0056  cbz      x8, L0293
L0057  ldr      x0, [x8, #0xa0]
L0058  cbz      x0, L0293
L0059  mov      x1, xzr
L0060  bl       BuffManger::CanBeBackOff
L0061  tbnz     w0, #0, L0063
L0062  tbz      w20, #0, L0285
L0063  mov      x20, x19
L0064  ldr      x0, [x20, #0x30]!
L0065  mov      x1, xzr
L0066  bl       FTimer::IsNull
L0067  tbz      w0, #0, L0285
L0068  adrp     x8, ext_00001
L0069  ldr      x8, [x8, #0x688]
L0070  str      x23, [x19, #0x28]
L0071  ldr      x0, [x8]
L0072  ldr      w8, [x0, #0xe0]
L0073  cbnz     w8, L0075
L0074  bl       ext_00016
L0075  add      x8, sp, #8
L0076  mov      x0, x25
L0077  mov      x1, xzr
L0078  bl       TSVector::get_normalized
L0079  ldr      x8, [sp, #0x18]
L0080  ldur     q0, [sp, #8]
L0081  str      x8, [sp, #0x30]
L0082  str      q0, [sp, #0x20]
L0083  str      x8, [x19, #0x48]
L0084  stur     q0, [x19, #0x38]
L0085  ldr      x0, [x28]
L0086  ldr      w8, [x0, #0xe0]
L0087  cbnz     w8, L0089
L0088  bl       ext_00016
L0089  mov      x0, x23
L0090  mov      x1, x22
L0091  mov      x2, xzr
L0092  bl       FP::op_Addition
L0093  str      x0, [x19, #0x50]
L0094  ldr      x8, [x28]
L0095  mov      x0, x24
L0096  mov      x2, xzr
L0097  ldr      x8, [x8, #0xb8]
L0098  ldr      x1, [x8, #0x30]
L0099  bl       FP::op_GreaterThan
L0100  tbz      w0, #0, L0195
L0101  adrp     x8, ext_00001
L0102  ldr      x8, [x8, #0xaa0]
L0103  ldr      x0, [x8]
L0104  ldr      w8, [x0, #0xe0]
L0105  cbnz     w8, L0107
L0106  bl       ext_00016
L0107  mov      x0, x24
L0108  mov      x1, x22
L0109  mov      x2, xzr
L0110  bl       TSMath::Min
L0111  ldr      x8, [x19, #0x80]
L0112  cbz      x8, L0293
L0113  mov      x24, x0
L0114  ldr      x0, [x28]
L0115  ldr      x25, [x8, #0x10]
L0116  ldr      w9, [x0, #0xe0]
L0117  cbnz     w9, L0119
L0118  bl       ext_00016
L0119  mov      x0, x24
L0120  mov      x1, x25
L0121  mov      x2, xzr
L0122  bl       FP::op_Division
L0123  mov      x1, xzr
L0124  bl       TSMath::Round
L0125  ldr      x8, [x19, #0x80]
L0126  cbz      x8, L0293
L0127  ldr      x1, [x8, #0x10]
L0128  mov      x2, xzr
L0129  mov      x25, x0
L0130  bl       FP::op_Multiply
L0131  ldr      x8, [x19, #0x80]
L0132  cbz      x8, L0293
L0133  ldr      x1, [x8, #0x10]
L0134  mov      x24, x0
L0135  mov      x0, x22
L0136  mov      x2, xzr
L0137  bl       FP::op_Division
L0138  mov      x1, xzr
L0139  bl       TSMath::Round
L0140  mov      x1, x25
L0141  mov      x2, xzr
L0142  bl       FP::op_Subtraction
L0143  ldr      x8, [x19, #0x80]
L0144  cbz      x8, L0293
L0145  ldr      x1, [x8, #0x10]
L0146  mov      x2, xzr
L0147  bl       FP::op_Multiply
L0148  mov      x22, x0
L0149  mov      x0, x23
L0150  mov      x1, x24
L0151  mov      x2, xzr
L0152  bl       FP::op_Addition
L0153  str      x0, [x19, #0x70]
L0154  mov      w0, #2
L0155  mov      x1, xzr
L0156  bl       FP::op_Implicit
L0157  mov      x1, x21
L0158  mov      x2, xzr
L0159  bl       FP::op_Multiply
L0160  mov      x21, x0
L0161  mov      x0, x24
L0162  mov      x1, x24
L0163  mov      x2, xzr
L0164  bl       FP::op_Multiply
L0165  mov      x23, x0
L0166  mov      x0, x24
L0167  mov      x1, x22
L0168  mov      x2, xzr
L0169  bl       FP::op_Multiply
L0170  mov      x1, x0
L0171  mov      x0, x23
L0172  mov      x2, xzr
L0173  bl       FP::op_Addition
L0174  mov      x1, x0
L0175  mov      x0, x21
L0176  mov      x2, xzr
L0177  bl       FP::op_Division
L0178  str      x0, [x19, #0x60]
L0179  ldr      x8, [x28]
L0180  mov      x0, x22
L0181  mov      x2, xzr
L0182  ldr      x8, [x8, #0xb8]
L0183  ldr      x1, [x8, #0x30]
L0184  bl       FP::op_Equality
L0185  tbz      w0, #0, L0217
L0186  ldr      x8, [x28]
L0187  ldr      w9, [x8, #0xe0]
L0188  cbnz     w9, L0192
L0189  mov      x0, x8
L0190  bl       ext_00016
L0191  ldr      x8, [x28]
L0192  ldr      x9, [x8, #0xb8]
L0193  ldr      x21, [x9, #0x30]
L0194  b        L0231
L0195  ldr      x0, [x28]
L0196  ldr      w8, [x0, #0xe0]
L0197  cbnz     w8, L0200
L0198  bl       ext_00016
L0199  ldr      x0, [x28]
L0200  ldr      x8, [x0, #0xb8]
L0201  mov      x0, x22
L0202  mov      x2, xzr
L0203  ldr      x1, [x8, #0x68]
L0204  bl       FP::op_GreaterThan
L0205  ldr      x8, [x28]
L0206  mov      w23, w0
L0207  ldr      w9, [x8, #0xe0]
L0208  cbnz     w9, L0211
L0209  mov      x0, x8
L0210  bl       ext_00016
L0211  tbz      w23, #0, L0244
L0212  mov      x0, x21
L0213  mov      x1, x22
L0214  mov      x2, xzr
L0215  bl       FP::op_Division
L0216  b        L0247
L0217  ldr      x0, [x28]
L0218  ldr      x21, [x19, #0x60]
L0219  ldr      w8, [x0, #0xe0]
L0220  cbnz     w8, L0222
L0221  bl       ext_00016
L0222  mov      x0, x21
L0223  mov      x1, x24
L0224  mov      x2, xzr
L0225  bl       FP::op_Multiply
L0226  mov      x1, x22
L0227  mov      x2, xzr
L0228  bl       FP::op_Division
L0229  ldr      x8, [x28]
L0230  mov      x21, x0
L0231  ldr      w9, [x8, #0xe0]
L0232  cbnz     w9, L0235
L0233  mov      x0, x8
L0234  bl       ext_00016
L0235  mov      x0, x21
L0236  mov      x1, xzr
L0237  bl       FP::op_UnaryNegation
L0238  str      x0, [x19, #0x68]
L0239  ldr      x8, [x28]
L0240  ldr      x8, [x8, #0xb8]
L0241  ldr      x8, [x8, #0x30]
L0242  str      x8, [x19, #0x58]
L0243  b        L0262
L0244  ldr      x8, [x28]
L0245  ldr      x8, [x8, #0xb8]
L0246  ldr      x0, [x8, #0x30]
L0247  str      x0, [x19, #0x58]
L0248  ldr      x0, [x28]
L0249  ldr      w8, [x0, #0xe0]
L0250  cbnz     w8, L0253
L0251  bl       ext_00016
L0252  ldr      x0, [x28]
L0253  ldr      x8, [x0, #0xb8]
L0254  ldr      x8, [x8, #0x30]
L0255  str      x8, [x19, #0x60]
L0256  ldr      x8, [x0, #0xb8]
L0257  ldr      x8, [x8, #0x30]
L0258  str      x8, [x19, #0x68]
L0259  ldr      x8, [x0, #0xb8]
L0260  ldr      x8, [x8, #0x30]
L0261  str      x8, [x19, #0x70]
L0262  ldr      x8, [x19, #0x80]
L0263  cbz      x8, L0293
L0264  adrp     x9, ext_00023
L0265  ldr      x9, [x9, #0xb28]
L0266  adrp     x22, ext_00241
L0267  ldr      x21, [x8, #0x58]
L0268  ldr      x0, [x9]
L0269  ldr      x22, [x22, #0x878]
L0270  bl       ext_00004
L0271  ldr      x2, [x22]
L0272  mov      x1, x19
L0273  mov      x3, xzr
L0274  mov      x22, x0
L0275  bl       ext_00024
L0276  cbz      x21, L0293
L0277  adrp     x8, ext_00241
L0278  ldr      x8, [x8, #0x880]
L0279  mov      x0, x21
L0280  mov      x1, x20
L0281  mov      x3, x22
L0282  ldr      x2, [x8]
L0283  mov      x4, xzr
L0284  bl       FTimerMgr::CreateLoopFrameTimer
L0285  ldp      x19, x30, [sp, #0x90]
L0286  ldp      x21, x20, [sp, #0x80]
L0287  ldp      x23, x22, [sp, #0x70]
L0288  ldp      x25, x24, [sp, #0x60]
L0289  ldp      x27, x26, [sp, #0x50]
L0290  ldr      x28, [sp, #0x40]
L0291  add      sp, sp, #0xa0
L0292  ret
L0293  bl       ext_00011

; 99520  SkillImpactEffectHandle::DisplayBackOff()
L0000  sub      sp, sp, #0x50
L0001  stp      x23, x22, [sp, #0x20]
L0002  stp      x21, x20, [sp, #0x30]
L0003  stp      x19, x30, [sp, #0x40]
L0004  adrp     x20, ext_00000
L0005  adrp     x23, ext_00001
L0006  ldrb     w8, [x20, #0xec8]
L0007  ldr      x23, [x23, #0x698]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0xec8]
L0015  ldr      x0, [x23]
L0016  ldr      x20, [x19, #0x60]
L0017  ldr      w8, [x0, #0xe0]
L0018  cbnz     w8, L0021
L0019  bl       ext_00016
L0020  ldr      x0, [x23]
L0021  ldr      x8, [x0, #0xb8]
L0022  mov      x0, x20
L0023  mov      x2, xzr
L0024  ldr      x1, [x8, #0x30]
L0025  bl       FP::op_GreaterThan
L0026  tbz      w0, #0, L0046
L0027  ldr      x8, [x19, #0x80]
L0028  cbz      x8, L0125
L0029  ldr      x0, [x23]
L0030  ldr      x20, [x8, #0x20]
L0031  ldr      x21, [x19, #0x70]
L0032  ldr      w8, [x0, #0xe0]
L0033  cbnz     w8, L0035
L0034  bl       ext_00016
L0035  mov      x0, x20
L0036  mov      x1, x21
L0037  mov      x2, xzr
L0038  bl       FP::op_LessThan
L0039  ldr      x20, [x19, #0x58]
L0040  tbz      w0, #0, L0048
L0041  ldr      x8, [x19, #0x80]
L0042  cbz      x8, L0125
L0043  ldr      x0, [x23]
L0044  ldr      x21, [x19, #0x60]
L0045  b        L0052
L0046  ldr      x20, [x19, #0x58]
L0047  b        L0066
L0048  ldr      x8, [x19, #0x80]
L0049  cbz      x8, L0125
L0050  ldr      x0, [x23]
L0051  ldr      x21, [x19, #0x68]
L0052  ldr      w9, [x0, #0xe0]
L0053  ldr      x22, [x8, #0x10]
L0054  cbnz     w9, L0056
L0055  bl       ext_00016
L0056  mov      x0, x21
L0057  mov      x1, x22
L0058  mov      x2, xzr
L0059  bl       FP::op_Multiply
L0060  mov      x1, x0
L0061  mov      x0, x20
L0062  mov      x2, xzr
L0063  bl       FP::op_Addition
L0064  mov      x20, x0
L0065  str      x0, [x19, #0x58]
L0066  ldr      x0, [x23]
L0067  ldr      w8, [x0, #0xe0]
L0068  cbnz     w8, L0070
L0069  bl       ext_00016
L0070  mov      w0, wzr
L0071  mov      x1, xzr
L0072  bl       FP::op_Implicit
L0073  mov      x1, x0
L0074  mov      x0, x20
L0075  mov      x2, xzr
L0076  bl       FP::op_GreaterThan
L0077  tbz      w0, #0, L0119
L0078  ldr      x8, [x19, #0x80]
L0079  cbz      x8, L0125
L0080  ldr      x0, [x23]
L0081  ldr      x20, [x19, #0x58]
L0082  ldr      x21, [x8, #0x10]
L0083  ldr      w9, [x0, #0xe0]
L0084  cbnz     w9, L0086
L0085  bl       ext_00016
L0086  mov      x0, x20
L0087  mov      x1, x21
L0088  mov      x2, xzr
L0089  bl       FP::op_Multiply
L0090  ldr      x8, [x19, #0x78]
L0091  cbz      x8, L0125
L0092  mov      x2, x0
L0093  ldr      x0, [x8, #0xa8]
L0094  cbz      x0, L0119
L0095  ldr      x8, [x19, #0x48]
L0096  ldur     q0, [x19, #0x38]
L0097  mov      x1, sp
L0098  str      x8, [sp, #0x10]
L0099  str      q0, [sp]
L0100  bl       ActorMoveCmpt::StartTranslateDir
L0101  ldr      x8, [x19, #0x80]
L0102  cbz      x8, L0125
L0103  ldr      x0, [x23]
L0104  ldr      x20, [x8, #0x20]
L0105  ldr      x21, [x19, #0x50]
L0106  ldr      w8, [x0, #0xe0]
L0107  cbnz     w8, L0109
L0108  bl       ext_00016
L0109  mov      x0, x20
L0110  mov      x1, x21
L0111  mov      x2, xzr
L0112  bl       FP::op_LessThan
L0113  tbz      w0, #0, L0119
L0114  ldp      x19, x30, [sp, #0x40]
L0115  ldp      x21, x20, [sp, #0x30]
L0116  ldp      x23, x22, [sp, #0x20]
L0117  add      sp, sp, #0x50
L0118  ret
L0119  mov      x0, x19
L0120  ldp      x19, x30, [sp, #0x40]
L0121  ldp      x21, x20, [sp, #0x30]
L0122  ldp      x23, x22, [sp, #0x20]
L0123  add      sp, sp, #0x50
L0124  b        SkillImpactEffectHandle::DestoryBackOffTimer
L0125  bl       ext_00011

; 99521  SkillImpactEffectHandle::DestoryBackOffTimer()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x80]
L0002  cbz      x8, L0010
L0003  ldr      x8, [x8, #0x58]
L0004  cbz      x8, L0010
L0005  add      x1, x0, #0x30
L0006  mov      x0, x8
L0007  mov      x2, xzr
L0008  ldr      x30, [sp], #0x10
L0009  b        FTimerMgr::DestroyTimer
L0010  bl       ext_00011
