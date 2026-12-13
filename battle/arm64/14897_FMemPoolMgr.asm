; 100477  FMemPoolMgr::RegMemPool(pool)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00336
L0003  ldrb     w8, [x21, #0xe9]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00332
L0008  ldr      x0, [x0, #0x828]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xe9]
L0012  ldr      x0, [x20, #0x10]
L0013  cbz      x0, L0040
L0014  adrp     x9, ext_00332
L0015  ldr      x9, [x9, #0x828]
L0016  ldr      w10, [x0, #0x1c]
L0017  ldr      x8, [x0, #0x10]
L0018  ldr      x9, [x9]
L0019  add      w10, w10, #1
L0020  str      w10, [x0, #0x1c]
L0021  cbz      x8, L0040
L0022  ldrsw    x10, [x0, #0x18]
L0023  ldr      w11, [x8, #0x18]
L0024  cmp      w10, w11
L0025  b.hs     L0033
L0026  add      w9, w10, #1
L0027  add      x8, x8, x10, lsl #3
L0028  str      w9, [x0, #0x18]
L0029  str      x19, [x8, #0x20]
L0030  ldp      x19, x30, [sp, #0x10]
L0031  ldp      x21, x20, [sp], #0x20
L0032  ret
L0033  ldr      x8, [x9, #0x20]
L0034  mov      x1, x19
L0035  ldp      x19, x30, [sp, #0x10]
L0036  ldr      x8, [x8, #0xc0]
L0037  ldr      x2, [x8, #0x70]
L0038  ldp      x21, x20, [sp], #0x20
L0039  b        ext_00075
L0040  bl       ext_00011

; 100478  FMemPoolMgr::ClearAllPool()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00336
L0004  ldrb     w8, [x20, #0xea]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00332
L0008  ldr      x0, [x0, #0x830]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00332
L0011  ldr      x0, [x0, #0x838]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00332
L0014  ldr      x0, [x0, #0x840]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0xea]
L0018  ldr      x0, [x19, #0x10]
L0019  cbz      x0, L0058
L0020  adrp     x22, ext_00332
L0021  adrp     x23, ext_00332
L0022  ldr      x22, [x22, #0x840]
L0023  ldr      x23, [x23, #0x830]
L0024  mov      w20, wzr
L0025  ldr      w8, [x0, #0x18]
L0026  cmp      w20, w8
L0027  b.ge     L0059
L0028  ldr      x2, [x22]
L0029  mov      w1, w20
L0030  bl       ext_00039
L0031  cbz      x0, L0058
L0032  ldr      x8, [x0]
L0033  ldr      x1, [x23]
L0034  mov      x21, x0
L0035  ldrh     w9, [x8, #0x12e]
L0036  cbz      x9, L0045
L0037  ldr      x10, [x8, #0xb0]
L0038  add      x10, x10, #8
L0039  ldur     x11, [x10, #-8]
L0040  cmp      x11, x1
L0041  b.eq     L0049
L0042  subs     x9, x9, #1
L0043  add      x10, x10, #0x10
L0044  b.ne     L0039
L0045  mov      x0, x21
L0046  mov      w2, wzr
L0047  bl       ext_00042
L0048  b        L0052
L0049  ldrsw    x9, [x10]
L0050  add      x8, x8, x9, lsl #4
L0051  add      x0, x8, #0x138
L0052  ldp      x8, x1, [x0]
L0053  mov      x0, x21
L0054  blr      x8
L0055  ldr      x0, [x19, #0x10]
L0056  add      w20, w20, #1
L0057  cbnz     x0, L0025
L0058  bl       ext_00011
L0059  ldp      x19, x30, [sp, #0x20]
L0060  ldp      x21, x20, [sp, #0x10]
L0061  ldp      x23, x22, [sp], #0x30
L0062  ret

; 100479  FMemPoolMgr::.ctor()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00336
L0004  adrp     x23, ext_00332
L0005  adrp     x20, ext_00332
L0006  adrp     x21, ext_00332
L0007  ldrb     w8, [x22, #0xeb]
L0008  ldr      x23, [x23, #0x848]
L0009  ldr      x20, [x20, #0x850]
L0010  ldr      x21, [x21, #0x858]
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0024
L0013  adrp     x0, ext_00332
L0014  ldr      x0, [x0, #0x858]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00332
L0017  ldr      x0, [x0, #0x850]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00332
L0020  ldr      x0, [x0, #0x848]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x22, #0xeb]
L0024  ldr      x0, [x23]
L0025  bl       ext_00004
L0026  ldr      x1, [x20]
L0027  mov      x20, x0
L0028  bl       ext_00055
L0029  str      x20, [x19, #0x10]
L0030  ldr      x1, [x21]
L0031  mov      x0, x19
L0032  ldp      x19, x30, [sp, #0x20]
L0033  ldp      x21, x20, [sp, #0x10]
L0034  ldp      x23, x22, [sp], #0x30
L0035  b        ext_00167
