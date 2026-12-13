; 100874  SkillDispConfigMgr::GetSkillDispData(skillDispId)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x849]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0x428]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0x430]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x849]
L0016  str      xzr, [sp, #8]
L0017  ldr      x0, [x20, #0x10]
L0018  cbz      x0, L0043
L0019  adrp     x8, ext_00191
L0020  ldr      x8, [x8, #0x428]
L0021  add      x2, sp, #8
L0022  mov      w1, w19
L0023  ldr      x3, [x8]
L0024  bl       ext_00013
L0025  tbnz     w0, #0, L0038
L0026  mov      w1, w19
L0027  bl       SkillDispConfigMgr::LoadSkillDispData
L0028  str      x0, [sp, #8]
L0029  cbz      x0, L0038
L0030  mov      x2, x0
L0031  ldr      x0, [x20, #0x10]
L0032  cbz      x0, L0043
L0033  adrp     x8, ext_00191
L0034  ldr      x8, [x8, #0x430]
L0035  mov      w1, w19
L0036  ldr      x3, [x8]
L0037  bl       ext_00010
L0038  ldr      x0, [sp, #8]
L0039  ldp      x19, x30, [sp, #0x20]
L0040  ldp      x21, x20, [sp, #0x10]
L0041  add      sp, sp, #0x30
L0042  ret
L0043  bl       ext_00011

; 100875  SkillDispConfigMgr::LoadSkillDispData(skillDispId)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x21, ext_00018
L0005  adrp     x20, ext_00191
L0006  ldrb     w8, [x22, #0x84a]
L0007  ldr      x21, [x21, #0xbf0]
L0008  ldr      x20, [x20, #0x438]
L0009  mov      w19, w1
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x9d0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00018
L0015  ldr      x0, [x0, #0xbf0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00191
L0018  ldr      x0, [x0, #0x438]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x22, #0x84a]
L0022  ldr      x0, [x21]
L0023  add      x1, sp, #0xc
L0024  str      w19, [sp, #0xc]
L0025  bl       ext_00040
L0026  ldr      x8, [x20]
L0027  mov      x1, x0
L0028  mov      x2, xzr
L0029  mov      x0, x8
L0030  bl       ext_00041
L0031  adrp     x20, ext_00000
L0032  ldrb     w8, [x20, #0x6ec]
L0033  mov      x19, x0
L0034  cbnz     w8, L0040
L0035  adrp     x0, ext_00001
L0036  ldr      x0, [x0, #0xa00]
L0037  bl       ext_00002
L0038  mov      w8, #1
L0039  strb     w8, [x20, #0x6ec]
L0040  adrp     x8, ext_00001
L0041  ldr      x8, [x8, #0xa00]
L0042  ldr      x8, [x8]
L0043  ldr      x8, [x8, #0xb8]
L0044  ldr      x20, [x8]
L0045  cbz      x20, L0076
L0046  adrp     x10, ext_00001
L0047  ldr      x8, [x20]
L0048  ldr      x10, [x10, #0x9d0]
L0049  ldrh     w9, [x8, #0x12e]
L0050  ldr      x1, [x10]
L0051  cbz      x9, L0060
L0052  ldr      x10, [x8, #0xb0]
L0053  add      x10, x10, #8
L0054  ldur     x11, [x10, #-8]
L0055  cmp      x11, x1
L0056  b.eq     L0064
L0057  subs     x9, x9, #1
L0058  add      x10, x10, #0x10
L0059  b.ne     L0054
L0060  mov      w2, #1
L0061  mov      x0, x20
L0062  bl       ext_00042
L0063  b        L0068
L0064  ldr      w9, [x10]
L0065  add      w9, w9, #1
L0066  add      x8, x8, w9, sxtw #4
L0067  add      x0, x8, #0x138
L0068  ldp      x8, x2, [x0]
L0069  mov      x0, x20
L0070  mov      x1, x19
L0071  blr      x8
L0072  ldp      x19, x30, [sp, #0x20]
L0073  ldp      x21, x20, [sp, #0x10]
L0074  ldr      x22, [sp], #0x30
L0075  ret
L0076  bl       ext_00011

; 100876  SkillDispConfigMgr::.ctor()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x23, ext_00191
L0005  adrp     x20, ext_00191
L0006  adrp     x21, ext_00191
L0007  ldrb     w8, [x22, #0x84b]
L0008  ldr      x23, [x23, #0x440]
L0009  ldr      x20, [x20, #0x448]
L0010  ldr      x21, [x21, #0x450]
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0024
L0013  adrp     x0, ext_00191
L0014  ldr      x0, [x0, #0x448]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0x440]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00191
L0020  ldr      x0, [x0, #0x450]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x22, #0x84b]
L0024  ldr      x0, [x23]
L0025  bl       ext_00004
L0026  ldr      x1, [x20]
L0027  mov      x20, x0
L0028  bl       ext_00006
L0029  str      x20, [x19, #0x10]
L0030  ldr      x1, [x21]
L0031  mov      x0, x19
L0032  ldp      x19, x30, [sp, #0x20]
L0033  ldp      x21, x20, [sp, #0x10]
L0034  ldp      x23, x22, [sp], #0x30
L0035  b        ext_00167
