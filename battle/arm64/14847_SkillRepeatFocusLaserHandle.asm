; 100129  SkillRepeatFocusLaserHandle::.ctor(elemData)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00336
L0004  adrp     x22, ext_00332
L0005  ldrb     w8, [x21, #0x1b]
L0006  ldr      x22, [x22, #0x248]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00332
L0011  ldr      x0, [x0, #0x248]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0x1b]
L0015  ldr      x2, [x22]
L0016  mov      x0, x20
L0017  mov      x1, x19
L0018  ldp      x19, x30, [sp, #0x20]
L0019  ldp      x21, x20, [sp, #0x10]
L0020  ldr      x22, [sp], #0x30
L0021  b        ext_00337

; 100130  SkillRepeatFocusLaserHandle::CheckElementConfig(errField)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  ldrb     w8, [x20, #0x1c]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00332
L0010  ldr      x0, [x0, #0x250]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00332
L0013  ldr      x0, [x0, #0x1a8]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0x1c]
L0017  ldr      x8, [x19, #0x60]
L0018  cbz      x8, L0064
L0019  ldr      x9, [x8, #0x48]
L0020  cbz      x9, L0064
L0021  ldr      w10, [x9, #0x10]
L0022  cmp      w10, #4
L0023  b.eq     L0026
L0024  cmp      w10, #1
L0025  b.ne     L0060
L0026  ldr      x10, [x8, #0x80]
L0027  cbz      x10, L0064
L0028  ldr      w9, [x9, #0x14]
L0029  ldr      w10, [x10, #0x34]
L0030  cmp      w9, w10
L0031  b.eq     L0039
L0032  ldrb     w10, [x8, #0x60]
L0033  cbz      w10, L0060
L0034  ldr      x10, [x8, #0x70]
L0035  cbz      x10, L0064
L0036  ldr      w10, [x10, #0x34]
L0037  cmp      w9, w10
L0038  b.ne     L0060
L0039  ldr      x8, [x8, #0x30]
L0040  cbz      x8, L0064
L0041  adrp     x21, ext_00001
L0042  ldr      x21, [x21, #0x698]
L0043  adrp     x20, ext_00332
L0044  ldr      x19, [x8, #0x10]
L0045  ldr      x0, [x21]
L0046  ldr      w9, [x0, #0xe0]
L0047  ldr      x20, [x20, #0x1a8]
L0048  cbnz     w9, L0051
L0049  bl       ext_00016
L0050  ldr      x0, [x21]
L0051  ldr      x8, [x0, #0xb8]
L0052  mov      x0, x19
L0053  mov      x2, xzr
L0054  ldr      x1, [x8, #0x30]
L0055  bl       FP::op_GreaterThan
L0056  ldr      x8, [x20]
L0057  tst      w0, #1
L0058  csel     x0, xzr, x8, ne
L0059  b        L0061
L0060  mov      x0, xzr
L0061  ldp      x19, x30, [sp, #0x10]
L0062  ldp      x21, x20, [sp], #0x20
L0063  ret
L0064  bl       ext_00011

; 100131  SkillRepeatFocusLaserHandle::OnSelfTrigger(caster, skillGid)
L0000  sub      sp, sp, #0x80
L0001  str      x26, [sp, #0x30]
L0002  stp      x25, x24, [sp, #0x40]
L0003  stp      x23, x22, [sp, #0x50]
L0004  stp      x21, x20, [sp, #0x60]
L0005  stp      x19, x30, [sp, #0x70]
L0006  adrp     x21, ext_00336
L0007  ldrb     w8, [x21, #0x1d]
L0008  mov      w20, w2
L0009  mov      x19, x1
L0010  mov      x22, x0
L0011  tbnz     w8, #0, L0020
L0012  adrp     x0, ext_00332
L0013  ldr      x0, [x0, #0x250]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x688]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x21, #0x1d]
L0020  mov      x0, x19
L0021  mov      x1, xzr
L0022  mov      x2, xzr
L0023  bl       ActorEntity::op_Equality
L0024  tbnz     w0, #0, L0063
L0025  ldr      x21, [x22, #0x60]
L0026  cbz      x21, L0070
L0027  ldr      x8, [x21, #0x58]
L0028  cbz      x8, L0070
L0029  ldr      x8, [x8, #0x38]
L0030  cbz      x8, L0070
L0031  ldr      w8, [x8, #0x10]
L0032  cbnz     w8, L0063
L0033  adrp     x26, ext_00001
L0034  ldr      x23, [x22, #0x10]
L0035  ldr      w24, [x22, #0x28]
L0036  ldr      x25, [x22, #0x30]
L0037  ldr      x26, [x26, #0x688]
L0038  mov      x0, x22
L0039  mov      w1, w20
L0040  bl       SkillElementRepeatHandle::GetDamageRate
L0041  ldr      x8, [x26]
L0042  mov      x22, x0
L0043  ldr      w9, [x8, #0xe0]
L0044  cbnz     w9, L0048
L0045  mov      x0, x8
L0046  bl       ext_00016
L0047  ldr      x8, [x26]
L0048  ldr      x8, [x8, #0xb8]
L0049  add      x7, sp, #0x10
L0050  mov      x0, x23
L0051  mov      w1, w24
L0052  ldr      x9, [x8, #0x48]
L0053  ldur     q0, [x8, #0x38]
L0054  mov      x2, x21
L0055  mov      x3, x25
L0056  mov      x4, x22
L0057  mov      x5, x19
L0058  mov      x6, xzr
L0059  str      x9, [sp, #0x20]
L0060  str      q0, [sp, #0x10]
L0061  str      w20, [sp]
L0062  bl       SkillFocusLaserHandle::CreateBullet
L0063  ldp      x19, x30, [sp, #0x70]
L0064  ldp      x21, x20, [sp, #0x60]
L0065  ldp      x23, x22, [sp, #0x50]
L0066  ldp      x25, x24, [sp, #0x40]
L0067  ldr      x26, [sp, #0x30]
L0068  add      sp, sp, #0x80
L0069  ret
L0070  bl       ext_00011

; 100132  SkillRepeatFocusLaserHandle::OnHitScene(caster, triggerData, skillGid)
L0000  sub      sp, sp, #0x80
L0001  str      x26, [sp, #0x30]
L0002  stp      x25, x24, [sp, #0x40]
L0003  stp      x23, x22, [sp, #0x50]
L0004  stp      x21, x20, [sp, #0x60]
L0005  stp      x19, x30, [sp, #0x70]
L0006  adrp     x22, ext_00336
L0007  ldrb     w8, [x22, #0x1e]
L0008  mov      w20, w3
L0009  mov      x21, x2
L0010  mov      x19, x1
L0011  mov      x26, x0
L0012  tbnz     w8, #0, L0018
L0013  adrp     x0, ext_00332
L0014  ldr      x0, [x0, #0x250]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x22, #0x1e]
L0018  ldr      x22, [x26, #0x60]
L0019  ldr      x23, [x26, #0x10]
L0020  ldr      w24, [x26, #0x28]
L0021  ldr      x25, [x26, #0x30]
L0022  mov      x0, x26
L0023  mov      w1, w20
L0024  bl       SkillElementRepeatHandle::GetDamageRate
L0025  cbz      x21, L0047
L0026  ldr      x8, [x21, #0x28]
L0027  ldur     q0, [x21, #0x18]
L0028  mov      x4, x0
L0029  add      x7, sp, #0x10
L0030  mov      x0, x23
L0031  mov      w1, w24
L0032  mov      x2, x22
L0033  mov      x3, x25
L0034  mov      x5, x19
L0035  mov      x6, xzr
L0036  str      x8, [sp, #0x20]
L0037  str      q0, [sp, #0x10]
L0038  str      w20, [sp]
L0039  bl       SkillFocusLaserHandle::CreateBullet
L0040  ldp      x19, x30, [sp, #0x70]
L0041  ldp      x21, x20, [sp, #0x60]
L0042  ldp      x23, x22, [sp, #0x50]
L0043  ldp      x25, x24, [sp, #0x40]
L0044  ldr      x26, [sp, #0x30]
L0045  add      sp, sp, #0x80
L0046  ret
L0047  bl       ext_00011
