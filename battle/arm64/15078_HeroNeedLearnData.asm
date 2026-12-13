; 101575  HeroNeedLearnData::Equals(other)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      x19, x1
L0003  mov      x20, x0
L0004  ldr      x0, [x0]
L0005  ldr      x1, [x1]
L0006  mov      x2, xzr
L0007  bl       ext_00451
L0008  tbz      w0, #0, L0022
L0009  ldr      w8, [x20, #8]
L0010  ldr      w9, [x19, #8]
L0011  cmp      w8, w9
L0012  b.ne     L0022
L0013  ldrb     w8, [x20, #0xc]
L0014  ldrb     w9, [x19, #0xc]
L0015  cmp      w8, w9
L0016  b.ne     L0022
L0017  ldrb     w8, [x20, #0x14]
L0018  ldrb     w9, [x19, #0x14]
L0019  cmp      w8, w9
L0020  cset     w0, eq
L0021  b        L0023
L0022  mov      w0, wzr
L0023  ldp      x19, x30, [sp, #0x10]
L0024  ldr      x20, [sp], #0x20
L0025  ret

; 101576  HeroNeedLearnData::Equals(obj)
L0000  sub      sp, sp, #0x40
L0001  stp      x21, x20, [sp, #0x20]
L0002  stp      x19, x30, [sp, #0x30]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x98f]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0x420]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x98f]
L0013  cbz      x20, L0020
L0014  adrp     x8, ext_00202
L0015  ldr      x8, [x8, #0x420]
L0016  ldr      x9, [x20]
L0017  ldr      x8, [x8]
L0018  cmp      x9, x8
L0019  b.eq     L0022
L0020  mov      w0, wzr
L0021  b        L0031
L0022  mov      x0, x20
L0023  bl       ext_00347
L0024  ldr      q0, [x0]
L0025  ldr      x8, [x0, #0x10]
L0026  mov      x1, sp
L0027  mov      x0, x19
L0028  str      q0, [sp]
L0029  str      x8, [sp, #0x10]
L0030  bl       HeroNeedLearnData::Equals
L0031  ldp      x19, x30, [sp, #0x30]
L0032  ldp      x21, x20, [sp, #0x20]
L0033  and      w0, w0, #1
L0034  add      sp, sp, #0x40
L0035  ret

; 101577  HeroNeedLearnData::GetHashCode()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      x19, x0
L0003  ldr      x0, [x0]
L0004  cbz      x0, L0011
L0005  ldr      x8, [x0]
L0006  ldp      x9, x1, [x8, #0x158]
L0007  blr      x9
L0008  mov      w8, #0x18d
L0009  mul      w8, w0, w8
L0010  b        L0012
L0011  mov      w8, wzr
L0012  ldr      w9, [x19, #8]
L0013  add      x0, x19, #0xc
L0014  mov      x1, xzr
L0015  eor      w20, w9, w8
L0016  bl       ext_00452
L0017  mov      w21, #0x18d
L0018  mul      w8, w20, w21
L0019  eor      w20, w8, w0
L0020  add      x0, x19, #0x14
L0021  mov      x1, xzr
L0022  bl       ext_00452
L0023  ldp      x19, x30, [sp, #0x10]
L0024  mul      w8, w20, w21
L0025  eor      w0, w8, w0
L0026  ldp      x21, x20, [sp], #0x20
L0027  ret
