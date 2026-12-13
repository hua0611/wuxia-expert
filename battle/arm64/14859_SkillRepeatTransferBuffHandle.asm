; 100188  SkillRepeatTransferBuffHandle::.ctor(elemData)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00336
L0004  adrp     x22, ext_00332
L0005  ldrb     w8, [x21, #0x4b]
L0006  ldr      x22, [x22, #0x398]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00332
L0011  ldr      x0, [x0, #0x398]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0x4b]
L0015  ldr      x2, [x22]
L0016  mov      x0, x20
L0017  mov      x1, x19
L0018  ldp      x19, x30, [sp, #0x20]
L0019  ldp      x21, x20, [sp, #0x10]
L0020  ldr      x22, [sp], #0x30
L0021  b        ext_00335

; 100189  SkillRepeatTransferBuffHandle::OnInit()
L0000  ret

; 100190  SkillRepeatTransferBuffHandle::OnTransferBuff(shootData, skillGid)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00336
L0004  ldrb     w8, [x21, #0x4c]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_00332
L0009  ldr      x0, [x0, #0x178]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00332
L0012  ldr      x0, [x0, #0x180]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00332
L0015  ldr      x0, [x0, #0x3a0]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0x4c]
L0019  cbz      x20, L0066
L0020  ldr      x9, [x19, #0x60]
L0021  cbz      x9, L0066
L0022  ldr      w8, [x20, #0x18]
L0023  ldp      w9, w10, [x9, #0x58]
L0024  adrp     x22, ext_00332
L0025  ldr      x22, [x22, #0x180]
L0026  cmp      w8, w10
L0027  b.ne     L0031
L0028  cmp      w8, w9
L0029  b.eq     L0033
L0030  b        L0045
L0031  cmp      w8, w9
L0032  b.ne     L0068
L0033  mov      x0, x20
L0034  bl       SkillTriggleShootData::get_IsHaveTargetData
L0035  tbz      w0, #0, L0045
L0036  ldr      x0, [x20, #0x10]
L0037  cbz      x0, L0066
L0038  ldr      x2, [x22]
L0039  mov      w1, wzr
L0040  bl       ext_00039
L0041  cbz      x0, L0066
L0042  ldr      x8, [x0, #0x28]
L0043  str      x8, [x19, #0x68]
L0044  b        L0068
L0045  ldr      x0, [x19, #0x68]
L0046  mov      x1, xzr
L0047  mov      x2, xzr
L0048  bl       ActorEntity::op_Equality
L0049  tbnz     w0, #0, L0068
L0050  ldr      x0, [x20, #0x10]
L0051  cbz      x0, L0066
L0052  mov      w21, wzr
L0053  ldr      w8, [x0, #0x18]
L0054  cmp      w21, w8
L0055  b.ge     L0067
L0056  ldr      x2, [x22]
L0057  mov      w1, w21
L0058  bl       ext_00039
L0059  cbz      x0, L0063
L0060  ldr      x1, [x0, #0x28]
L0061  mov      x0, x19
L0062  bl       SkillRepeatTransferBuffHandle::TransferBuff
L0063  ldr      x0, [x20, #0x10]
L0064  add      w21, w21, #1
L0065  cbnz     x0, L0053
L0066  bl       ext_00011
L0067  str      xzr, [x19, #0x68]
L0068  ldp      x19, x30, [sp, #0x20]
L0069  ldp      x21, x20, [sp, #0x10]
L0070  ldr      x22, [sp], #0x30
L0071  ret

; 100191  SkillRepeatTransferBuffHandle::TransferBuff(target)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00336
L0004  ldrb     w8, [x21, #0x4d]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x10]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00332
L0015  ldr      x0, [x0, #0x3a0]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0x4d]
L0019  ldr      x8, [x20, #0x68]
L0020  cbz      x8, L0061
L0021  ldr      x8, [x8, #0xa0]
L0022  cbz      x8, L0061
L0023  ldr      x21, [x8, #0x28]
L0024  cbz      x21, L0061
L0025  ldr      w8, [x21, #0x18]
L0026  cmp      w8, #1
L0027  b.lt     L0057
L0028  adrp     x23, ext_00241
L0029  ldr      x23, [x23, #0x10]
L0030  mov      w22, wzr
L0031  ldr      x2, [x23]
L0032  mov      x0, x21
L0033  mov      w1, w22
L0034  bl       ext_00039
L0035  cbz      x0, L0061
L0036  ldr      x8, [x20, #0x60]
L0037  cbz      x8, L0061
L0038  ldr      w9, [x0, #0x40]
L0039  ldrsw    x8, [x8, #0x60]
L0040  cmp      x9, x8
L0041  b.ne     L0053
L0042  cbz      x19, L0061
L0043  ldr      x8, [x19, #0xa0]
L0044  cbz      x8, L0061
L0045  ldr      w3, [x0, #0x1c]
L0046  ldr      x2, [x0, #0x78]
L0047  ldp      w5, w1, [x0, #0x10]
L0048  mov      x0, x8
L0049  mov      w4, wzr
L0050  mov      w6, wzr
L0051  mov      x7, xzr
L0052  bl       BuffManger::AddBuff
L0053  ldr      w8, [x21, #0x18]
L0054  add      w22, w22, #1
L0055  cmp      w22, w8
L0056  b.lt     L0031
L0057  ldp      x19, x30, [sp, #0x20]
L0058  ldp      x21, x20, [sp, #0x10]
L0059  ldp      x23, x22, [sp], #0x30
L0060  ret
L0061  bl       ext_00011
