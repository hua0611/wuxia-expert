; 99637  LightChainNode::InitFromPool()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xf1e]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x688]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xf1e]
L0016  str      wzr, [x19, #0x10]
L0017  ldr      x0, [x20]
L0018  adrp     x21, ext_00001
L0019  ldr      w8, [x0, #0xe0]
L0020  ldr      x21, [x21, #0x688]
L0021  cbnz     w8, L0024
L0022  bl       ext_00016
L0023  ldr      x0, [x20]
L0024  ldr      x8, [x0, #0xb8]
L0025  ldr      x8, [x8, #0x30]
L0026  str      x8, [x19, #0x18]
L0027  ldr      x0, [x21]
L0028  ldr      w8, [x0, #0xe0]
L0029  cbnz     w8, L0032
L0030  bl       ext_00016
L0031  ldr      x0, [x21]
L0032  ldr      x8, [x0, #0xb8]
L0033  ldr      x9, [x8, #0x48]
L0034  ldur     q0, [x8, #0x38]
L0035  str      x9, [x19, #0x30]
L0036  str      q0, [x19, #0x20]
L0037  ldr      x8, [x0, #0xb8]
L0038  ldur     q0, [x8, #0x38]
L0039  ldr      x8, [x8, #0x48]
L0040  stur     q0, [x19, #0x38]
L0041  stp      x8, xzr, [x19, #0x48]
L0042  ldp      x19, x30, [sp, #0x10]
L0043  ldp      x21, x20, [sp], #0x20
L0044  ret

; 99638  LightChainNode::Destroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xf1f]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x688]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xf1f]
L0016  str      wzr, [x19, #0x10]
L0017  ldr      x0, [x20]
L0018  adrp     x21, ext_00001
L0019  ldr      w8, [x0, #0xe0]
L0020  ldr      x21, [x21, #0x688]
L0021  cbnz     w8, L0024
L0022  bl       ext_00016
L0023  ldr      x0, [x20]
L0024  ldr      x8, [x0, #0xb8]
L0025  ldr      x8, [x8, #0x30]
L0026  str      x8, [x19, #0x18]
L0027  ldr      x0, [x21]
L0028  ldr      w8, [x0, #0xe0]
L0029  cbnz     w8, L0032
L0030  bl       ext_00016
L0031  ldr      x0, [x21]
L0032  ldr      x8, [x0, #0xb8]
L0033  ldr      x9, [x8, #0x48]
L0034  ldur     q0, [x8, #0x38]
L0035  str      x9, [x19, #0x30]
L0036  str      q0, [x19, #0x20]
L0037  ldr      x8, [x0, #0xb8]
L0038  ldur     q0, [x8, #0x38]
L0039  ldr      x8, [x8, #0x48]
L0040  stur     q0, [x19, #0x38]
L0041  stp      x8, xzr, [x19, #0x48]
L0042  ldp      x19, x30, [sp, #0x10]
L0043  ldp      x21, x20, [sp], #0x20
L0044  ret

; 99639  LightChainNode::Init(nodeId, nowTime, target)
L0000  str      w1, [x0, #0x10]
L0001  str      x3, [x0, #0x50]
L0002  str      x2, [x0, #0x18]
L0003  ret

; 99640  LightChainNode::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
