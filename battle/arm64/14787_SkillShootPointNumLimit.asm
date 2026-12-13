; 99753  SkillShootPointNumLimit::Init(hitDuration)
L0000  str      x1, [x0, #0x10]
L0001  ret

; 99754  SkillShootPointNumLimit::Destroy()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xf57]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00241
L0007  ldr      x0, [x0, #0xbb0]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xf57]
L0011  ldr      x0, [x19, #0x18]
L0012  cbz      x0, L0019
L0013  adrp     x8, ext_00241
L0014  ldr      x8, [x8, #0xbb0]
L0015  ldp      x19, x30, [sp, #0x10]
L0016  ldr      x1, [x8]
L0017  ldr      x20, [sp], #0x20
L0018  b        ext_00318
L0019  bl       ext_00011

; 99755  SkillShootPointNumLimit::CheckHitRecord(nowTime, actor)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0xf58]
L0006  mov      x20, x2
L0007  mov      x19, x1
L0008  mov      x21, x0
L0009  tbnz     w8, #0, L0021
L0010  adrp     x0, ext_00241
L0011  ldr      x0, [x0, #0xbf0]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0xbf8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x698]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x22, #0xf58]
L0021  str      xzr, [sp, #8]
L0022  cbz      x20, L0074
L0023  mov      x0, x20
L0024  mov      x1, xzr
L0025  bl       ActorEntity::get_ActorID
L0026  ldr      x8, [x21, #0x18]
L0027  cbz      x8, L0074
L0028  adrp     x9, ext_00241
L0029  ldr      x9, [x9, #0xbf0]
L0030  adrp     x24, ext_00001
L0031  adrp     x23, ext_00241
L0032  mov      w20, w0
L0033  ldr      x3, [x9]
L0034  ldr      x24, [x24, #0x698]
L0035  ldr      x23, [x23, #0xbf8]
L0036  add      x2, sp, #8
L0037  mov      x0, x8
L0038  mov      w1, w20
L0039  bl       ext_00319
L0040  tbz      w0, #0, L0051
L0041  ldr      x0, [x24]
L0042  ldr      x22, [sp, #8]
L0043  ldr      w8, [x0, #0xe0]
L0044  cbnz     w8, L0046
L0045  bl       ext_00016
L0046  mov      x0, x22
L0047  mov      x1, x19
L0048  mov      x2, xzr
L0049  bl       FP::op_LessThanOrEqual
L0050  tbz      w0, #0, L0068
L0051  ldr      x0, [x24]
L0052  ldp      x22, x21, [x21, #0x10]
L0053  ldr      w8, [x0, #0xe0]
L0054  cbnz     w8, L0056
L0055  bl       ext_00016
L0056  mov      x0, x22
L0057  mov      x1, x19
L0058  mov      x2, xzr
L0059  bl       FP::op_Addition
L0060  cbz      x21, L0074
L0061  ldr      x3, [x23]
L0062  mov      x2, x0
L0063  mov      x0, x21
L0064  mov      w1, w20
L0065  bl       ext_00320
L0066  mov      w0, #1
L0067  b        L0069
L0068  mov      w0, wzr
L0069  ldp      x19, x30, [sp, #0x30]
L0070  ldp      x21, x20, [sp, #0x20]
L0071  ldp      x23, x22, [sp, #0x10]
L0072  ldr      x24, [sp], #0x40
L0073  ret
L0074  bl       ext_00011

; 99756  SkillShootPointNumLimit::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00241
L0005  adrp     x20, ext_00241
L0006  ldrb     w8, [x21, #0xf59]
L0007  ldr      x22, [x22, #0xc00]
L0008  ldr      x20, [x20, #0xc08]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0xc08]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0xc00]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xf59]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x1, [x20]
L0022  mov      x20, x0
L0023  bl       ext_00321
L0024  str      x20, [x19, #0x18]
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  mov      x1, xzr
L0029  ldr      x22, [sp], #0x30
L0030  b        ext_00015
