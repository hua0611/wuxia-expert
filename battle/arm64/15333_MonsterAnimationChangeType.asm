; 102821  MonsterAnimationChangeType::pack(destBuf, cutVer, stack)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xbf1]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xbf1]
L0012  cbz      x19, L0058
L0013  ldrb     w1, [x20, #0x10]
L0014  mov      x0, x19
L0015  mov      x2, xzr
L0016  bl       ext_00557
L0017  cbnz     w0, L0049
L0018  ldr      w1, [x20, #0x14]
L0019  mov      x0, x19
L0020  mov      x2, xzr
L0021  bl       ext_00560
L0022  cbnz     w0, L0049
L0023  ldr      w1, [x20, #0x18]
L0024  mov      x0, x19
L0025  mov      x2, xzr
L0026  bl       ext_00560
L0027  cbnz     w0, L0049
L0028  adrp     x8, ext_00001
L0029  ldr      x8, [x8, #0x698]
L0030  ldr      x0, [x8]
L0031  ldr      w8, [x0, #0xe0]
L0032  cbnz     w8, L0034
L0033  bl       ext_00016
L0034  ldr      x1, [x20, #0x20]
L0035  mov      x0, x19
L0036  mov      x2, xzr
L0037  bl       ext_00563
L0038  cbnz     w0, L0049
L0039  ldrb     w1, [x20, #0x28]
L0040  mov      x0, x19
L0041  mov      x2, xzr
L0042  bl       ext_00557
L0043  cbnz     w0, L0049
L0044  ldr      w1, [x20, #0x2c]
L0045  mov      x0, x19
L0046  mov      x2, xzr
L0047  bl       ext_00560
L0048  cbz      w0, L0052
L0049  ldp      x19, x30, [sp, #0x10]
L0050  ldp      x21, x20, [sp], #0x20
L0051  ret
L0052  ldr      w1, [x20, #0x30]
L0053  mov      x0, x19
L0054  ldp      x19, x30, [sp, #0x10]
L0055  mov      x2, xzr
L0056  ldp      x21, x20, [sp], #0x20
L0057  b        ext_00560
L0058  bl       ext_00011

; 102822  MonsterAnimationChangeType::unpack(srcBuf, cutVer, stack)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  str      xzr, [sp, #8]
L0003  cbz      x1, L0045
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  add      x1, x0, #0x10
L0007  mov      x0, x19
L0008  mov      x2, xzr
L0009  bl       ext_00559
L0010  cbnz     w0, L0042
L0011  add      x1, x20, #0x14
L0012  mov      x0, x19
L0013  mov      x2, xzr
L0014  bl       ext_00561
L0015  cbnz     w0, L0042
L0016  add      x1, x20, #0x18
L0017  mov      x0, x19
L0018  mov      x2, xzr
L0019  bl       ext_00561
L0020  cbnz     w0, L0042
L0021  add      x1, sp, #8
L0022  mov      x0, x19
L0023  mov      x2, xzr
L0024  bl       ext_00564
L0025  ldr      x8, [sp, #8]
L0026  str      x8, [x20, #0x20]
L0027  cbnz     w0, L0042
L0028  add      x1, x20, #0x28
L0029  mov      x0, x19
L0030  mov      x2, xzr
L0031  bl       ext_00559
L0032  cbnz     w0, L0042
L0033  add      x1, x20, #0x2c
L0034  mov      x0, x19
L0035  mov      x2, xzr
L0036  bl       ext_00561
L0037  cbnz     w0, L0042
L0038  add      x1, x20, #0x30
L0039  mov      x0, x19
L0040  mov      x2, xzr
L0041  bl       ext_00561
L0042  ldp      x19, x30, [sp, #0x10]
L0043  ldr      x20, [sp], #0x20
L0044  ret
L0045  bl       ext_00011

; 102823  MonsterAnimationChangeType::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
