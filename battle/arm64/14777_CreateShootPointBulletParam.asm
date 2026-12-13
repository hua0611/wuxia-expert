; 99678  CreateShootPointBulletParam::CreateParam(elemData, bindEntity, shareLimit, isMustProfoundMeaning)
L0000  and      w9, w3, #1
L0001  movi     v0.2d, #0000000000000000
L0002  mov      w10, #1
L0003  stp      x0, x1, [x8]
L0004  stur     wzr, [x8, #0x41]
L0005  str      wzr, [x8, #0x44]
L0006  str      x2, [x8, #0x48]
L0007  stur     wzr, [x8, #0x51]
L0008  stp      q0, q0, [x8, #0x10]
L0009  str      q0, [x8, #0x30]
L0010  strb     w10, [x8, #0x40]
L0011  strb     w9, [x8, #0x50]
L0012  str      wzr, [x8, #0x54]
L0013  ret

; 99679  CreateShootPointBulletParam::CreateParam(elemData, initPos, initForward, shareLimit, isMustProfoundMeaning)
L0000  str      xzr, [sp, #-0x20]!
L0001  ldr      x9, [x1, #0x10]
L0002  ldr      q0, [x1]
L0003  str      x9, [sp, #0x18]
L0004  stur     q0, [sp, #8]
L0005  ldp      q1, q0, [sp], #0x20
L0006  str      x0, [x8]
L0007  stur     q0, [x8, #0x18]
L0008  stur     q1, [x8, #8]
L0009  ldr      q0, [x2]
L0010  ldr      x10, [x2, #0x10]
L0011  and      w9, w4, #1
L0012  strb     wzr, [x8, #0x40]
L0013  stur     wzr, [x8, #0x41]
L0014  str      wzr, [x8, #0x44]
L0015  str      x3, [x8, #0x48]
L0016  strb     w9, [x8, #0x50]
L0017  stur     wzr, [x8, #0x51]
L0018  str      x10, [x8, #0x38]
L0019  stur     q0, [x8, #0x28]
L0020  str      wzr, [x8, #0x54]
L0021  ret
