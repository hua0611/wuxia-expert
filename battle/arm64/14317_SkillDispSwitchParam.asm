; 97551  SkillDispSwitchParam::Clone(src)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x5fc]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x678]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x5fc]
L0012  cbz      x19, L0033
L0013  adrp     x8, ext_00001
L0014  ldr      x8, [x8, #0x678]
L0015  ldr      x9, [x19]
L0016  ldr      x8, [x8]
L0017  ldrb     w11, [x9, #0x130]
L0018  ldrb     w10, [x8, #0x130]
L0019  cmp      w11, w10
L0020  b.lo     L0033
L0021  ldr      x9, [x9, #0xc8]
L0022  add      x9, x9, x10, lsl #3
L0023  ldur     x9, [x9, #-8]
L0024  cmp      x9, x8
L0025  b.ne     L0033
L0026  ldr      q0, [x19, #0x10]
L0027  str      q0, [x20, #0x10]
L0028  ldr      w8, [x19, #0x20]
L0029  str      w8, [x20, #0x20]
L0030  ldp      x19, x30, [sp, #0x10]
L0031  ldp      x21, x20, [sp], #0x20
L0032  ret
L0033  bl       ext_00011

; 97552  SkillDispSwitchParam::CheckSwitchEnough(level)
L0000  ldp      w8, w9, [x0, #0x14]
L0001  mov      w10, #1
L0002  sub      w8, w8, #1
L0003  lsl      w10, w10, w8
L0004  tst      w10, w1
L0005  cset     w8, ne
L0006  cmp      w9, #0
L0007  cset     w11, eq
L0008  and      w8, w11, w8
L0009  cbz      w9, L0017
L0010  and      w10, w10, w1
L0011  cbz      w10, L0017
L0012  sub      w8, w9, #1
L0013  mov      w9, #1
L0014  lsl      w8, w9, w8
L0015  tst      w8, w1
L0016  cset     w8, ne
L0017  ldr      w10, [x0, #0x1c]
L0018  cmp      w10, #0
L0019  cset     w9, eq
L0020  and      w9, w8, w9
L0021  cbz      w10, L0028
L0022  cbz      w8, L0028
L0023  sub      w8, w10, #1
L0024  mov      w9, #1
L0025  lsl      w8, w9, w8
L0026  tst      w8, w1
L0027  cset     w9, ne
L0028  ldr      w10, [x0, #0x20]
L0029  cmp      w10, #0
L0030  cset     w8, eq
L0031  and      w8, w9, w8
L0032  cbz      w10, L0039
L0033  cbz      w9, L0039
L0034  sub      w8, w10, #1
L0035  mov      w9, #1
L0036  lsl      w8, w9, w8
L0037  tst      w8, w1
L0038  cset     w8, ne
L0039  ldr      w9, [x0, #0x10]
L0040  cbz      w9, L0046
L0041  cmp      w9, #1
L0042  cset     w9, eq
L0043  eor      w8, w8, #1
L0044  and      w0, w9, w8
L0045  ret
L0046  mov      w0, w8
L0047  ret

; 97553  SkillDispSwitchParam::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
