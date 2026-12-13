; 100183  SkillRepeatSummonNpcHandle::.ctor(elemData)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00336
L0004  adrp     x22, ext_00332
L0005  ldrb     w8, [x21, #0x46]
L0006  ldr      x22, [x22, #0x388]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00332
L0011  ldr      x0, [x0, #0x388]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0x46]
L0015  ldr      x2, [x22]
L0016  mov      x0, x20
L0017  mov      x1, x19
L0018  ldp      x19, x30, [sp, #0x20]
L0019  ldp      x21, x20, [sp, #0x10]
L0020  ldr      x22, [sp], #0x30
L0021  b        ext_00335

; 100184  SkillRepeatSummonNpcHandle::OnShootTarget(caster, shootData, skillGid)
L0000  sub      sp, sp, #0xc0
L0001  str      x26, [sp, #0x70]
L0002  stp      x25, x24, [sp, #0x80]
L0003  stp      x23, x22, [sp, #0x90]
L0004  stp      x21, x20, [sp, #0xa0]
L0005  stp      x19, x30, [sp, #0xb0]
L0006  adrp     x22, ext_00336
L0007  ldrb     w8, [x22, #0x47]
L0008  mov      x21, x2
L0009  mov      x19, x1
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0026
L0012  adrp     x0, ext_00332
L0013  ldr      x0, [x0, #0x178]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00332
L0016  ldr      x0, [x0, #0x180]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00332
L0019  ldr      x0, [x0, #0x390]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0x688]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x22, #0x47]
L0026  stp      xzr, xzr, [sp, #0x58]
L0027  str      xzr, [sp, #0x50]
L0028  cbz      x21, L0088
L0029  mov      x0, x21
L0030  bl       SkillTriggleShootData::get_IsHaveTargetData
L0031  tbz      w0, #0, L0081
L0032  ldr      x21, [x21, #0x10]
L0033  cbz      x21, L0088
L0034  ldr      w8, [x21, #0x18]
L0035  cmp      w8, #1
L0036  b.lt     L0081
L0037  adrp     x25, ext_00332
L0038  adrp     x26, ext_00001
L0039  ldr      x25, [x25, #0x180]
L0040  ldr      x26, [x26, #0x688]
L0041  mov      w22, wzr
L0042  ldr      x2, [x25]
L0043  ldr      x23, [x20, #0x60]
L0044  mov      x0, x21
L0045  mov      w1, w22
L0046  bl       ext_00039
L0047  cbz      x0, L0088
L0048  mov      x8, x0
L0049  ldr      x0, [x26]
L0050  ldr      x24, [x8, #0x28]
L0051  ldr      w9, [x0, #0xe0]
L0052  cbnz     w9, L0055
L0053  bl       ext_00016
L0054  ldr      x0, [x26]
L0055  ldr      x8, [x0, #0xb8]
L0056  add      x3, sp, #0x20
L0057  mov      x0, x23
L0058  mov      x1, x19
L0059  ldr      x9, [x8, #0x48]
L0060  ldur     q0, [x8, #0x38]
L0061  add      x8, sp, #0x38
L0062  mov      x2, x24
L0063  mov      x4, xzr
L0064  str      x9, [sp, #0x30]
L0065  str      q0, [sp, #0x20]
L0066  bl       SkillSummonNpcHandle::GetSummonPosition
L0067  ldr      x8, [sp, #0x48]
L0068  ldur     q0, [sp, #0x38]
L0069  mov      x2, sp
L0070  mov      x0, x20
L0071  mov      x1, x19
L0072  str      x8, [sp, #0x60]
L0073  str      q0, [sp, #0x50]
L0074  str      q0, [sp]
L0075  str      x8, [sp, #0x10]
L0076  bl       SkillRepeatSummonNpcHandle::SummonNpc
L0077  ldr      w8, [x21, #0x18]
L0078  add      w22, w22, #1
L0079  cmp      w22, w8
L0080  b.lt     L0042
L0081  ldp      x19, x30, [sp, #0xb0]
L0082  ldp      x21, x20, [sp, #0xa0]
L0083  ldp      x23, x22, [sp, #0x90]
L0084  ldp      x25, x24, [sp, #0x80]
L0085  ldr      x26, [sp, #0x70]
L0086  add      sp, sp, #0xc0
L0087  ret
L0088  bl       ext_00011

; 100185  SkillRepeatSummonNpcHandle::OnHitScene(caster, triggerData, skillGid)
L0000  sub      sp, sp, #0xa0
L0001  str      x22, [sp, #0x70]
L0002  stp      x21, x20, [sp, #0x80]
L0003  stp      x19, x30, [sp, #0x90]
L0004  adrp     x22, ext_00336
L0005  ldrb     w8, [x22, #0x48]
L0006  mov      x21, x2
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00332
L0011  ldr      x0, [x0, #0x390]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x22, #0x48]
L0015  stp      xzr, xzr, [sp, #0x58]
L0016  str      xzr, [sp, #0x50]
L0017  cbz      x21, L0044
L0018  ldr      x8, [x21, #0x28]
L0019  ldur     q0, [x21, #0x18]
L0020  ldr      x0, [x20, #0x60]
L0021  add      x3, sp, #0x20
L0022  str      x8, [sp, #0x30]
L0023  add      x8, sp, #0x38
L0024  mov      x1, x19
L0025  mov      x2, xzr
L0026  mov      x4, xzr
L0027  str      q0, [sp, #0x20]
L0028  bl       SkillSummonNpcHandle::GetSummonPosition
L0029  ldr      x8, [sp, #0x48]
L0030  ldur     q0, [sp, #0x38]
L0031  mov      x2, sp
L0032  mov      x0, x20
L0033  mov      x1, x19
L0034  str      x8, [sp, #0x60]
L0035  str      q0, [sp, #0x50]
L0036  str      q0, [sp]
L0037  str      x8, [sp, #0x10]
L0038  bl       SkillRepeatSummonNpcHandle::SummonNpc
L0039  ldp      x19, x30, [sp, #0x90]
L0040  ldp      x21, x20, [sp, #0x80]
L0041  ldr      x22, [sp, #0x70]
L0042  add      sp, sp, #0xa0
L0043  ret
L0044  bl       ext_00011

; 100186  SkillRepeatSummonNpcHandle::OnSelfTrigger(caster, skillGid)
L0000  sub      sp, sp, #0xa0
L0001  str      x22, [sp, #0x70]
L0002  stp      x21, x20, [sp, #0x80]
L0003  stp      x19, x30, [sp, #0x90]
L0004  adrp     x21, ext_00336
L0005  adrp     x22, ext_00001
L0006  ldrb     w8, [x21, #0x49]
L0007  ldr      x22, [x22, #0x688]
L0008  mov      x19, x1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00332
L0012  ldr      x0, [x0, #0x390]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x688]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0x49]
L0019  ldr      x0, [x22]
L0020  stp      xzr, xzr, [sp, #0x58]
L0021  str      xzr, [sp, #0x50]
L0022  ldr      x21, [x20, #0x60]
L0023  ldr      w8, [x0, #0xe0]
L0024  cbnz     w8, L0027
L0025  bl       ext_00016
L0026  ldr      x0, [x22]
L0027  ldr      x8, [x0, #0xb8]
L0028  add      x3, sp, #0x20
L0029  mov      x0, x21
L0030  mov      x1, x19
L0031  ldr      x9, [x8, #0x48]
L0032  ldur     q0, [x8, #0x38]
L0033  add      x8, sp, #0x38
L0034  mov      x2, xzr
L0035  mov      x4, xzr
L0036  str      x9, [sp, #0x30]
L0037  str      q0, [sp, #0x20]
L0038  bl       SkillSummonNpcHandle::GetSummonPosition
L0039  ldr      x8, [sp, #0x48]
L0040  ldur     q0, [sp, #0x38]
L0041  mov      x2, sp
L0042  mov      x0, x20
L0043  mov      x1, x19
L0044  str      x8, [sp, #0x60]
L0045  str      q0, [sp, #0x50]
L0046  str      q0, [sp]
L0047  str      x8, [sp, #0x10]
L0048  bl       SkillRepeatSummonNpcHandle::SummonNpc
L0049  ldp      x19, x30, [sp, #0x90]
L0050  ldp      x21, x20, [sp, #0x80]
L0051  ldr      x22, [sp, #0x70]
L0052  add      sp, sp, #0xa0
L0053  ret

; 100187  SkillRepeatSummonNpcHandle::SummonNpc(caster, bornPos)
L0000  sub      sp, sp, #0x50
L0001  str      x22, [sp, #0x20]
L0002  stp      x21, x20, [sp, #0x30]
L0003  stp      x19, x30, [sp, #0x40]
L0004  adrp     x22, ext_00336
L0005  ldrb     w8, [x22, #0x4a]
L0006  mov      x20, x2
L0007  mov      x19, x1
L0008  mov      x21, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00332
L0011  ldr      x0, [x0, #0x390]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x22, #0x4a]
L0015  ldr      x1, [x21, #0x60]
L0016  cbz      x1, L0048
L0017  ldr      w8, [x1, #0x58]
L0018  ldr      x0, [x21, #0x10]
L0019  cbz      w8, L0034
L0020  cbz      x0, L0048
L0021  ldr      x8, [x0, #0x28]
L0022  cbz      x8, L0048
L0023  ldr      x0, [x8, #0x20]
L0024  cbz      x0, L0048
L0025  ldr      x8, [x0]
L0026  ldr      w1, [x1, #0x88]
L0027  ldp      x19, x30, [sp, #0x40]
L0028  ldp      x21, x20, [sp, #0x30]
L0029  ldr      x3, [x8, #0x258]
L0030  ldr      x2, [x8, #0x260]
L0031  ldr      x22, [sp, #0x20]
L0032  add      sp, sp, #0x50
L0033  br       x3
L0034  ldr      x8, [x20, #0x10]
L0035  ldr      q0, [x20]
L0036  ldrb     w3, [x1, #0x68]
L0037  mov      x4, sp
L0038  mov      x2, x19
L0039  mov      x5, xzr
L0040  str      x8, [sp, #0x10]
L0041  str      q0, [sp]
L0042  bl       SkillSummonNpcHandle::SummonNpc
L0043  ldp      x19, x30, [sp, #0x40]
L0044  ldp      x21, x20, [sp, #0x30]
L0045  ldr      x22, [sp, #0x20]
L0046  add      sp, sp, #0x50
L0047  ret
L0048  bl       ext_00011
