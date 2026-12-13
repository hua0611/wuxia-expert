; 100962  EntityVisualEventNode::InitFromPool()
L0000  str      wzr, [x0, #0x10]
L0001  str      xzr, [x0, #0x18]
L0002  ret

; 100963  EntityVisualEventNode::Destroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x884]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00191
L0007  ldr      x0, [x0, #0x9b8]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x884]
L0011  ldr      x20, [x19, #0x18]
L0012  cbz      x20, L0024
L0013  adrp     x8, ext_00191
L0014  ldr      x8, [x8, #0x9b8]
L0015  ldr      w21, [x19, #0x10]
L0016  ldr      x0, [x8]
L0017  ldr      w8, [x0, #0xe0]
L0018  cbnz     w8, L0020
L0019  bl       ext_00016
L0020  mov      w0, w21
L0021  mov      x1, x20
L0022  bl       EntityVisualEventParam::FreeEventParam
L0023  str      xzr, [x19, #0x18]
L0024  str      wzr, [x19, #0x10]
L0025  ldp      x19, x30, [sp, #0x10]
L0026  ldp      x21, x20, [sp], #0x20
L0027  ret

; 100964  EntityVisualEventNode::UpdateEventParam(newParam)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x885]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0x9b8]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x885]
L0013  ldr      x21, [x20, #0x18]
L0014  cbz      x21, L0025
L0015  adrp     x8, ext_00191
L0016  ldr      x8, [x8, #0x9b8]
L0017  ldr      w22, [x20, #0x10]
L0018  ldr      x0, [x8]
L0019  ldr      w8, [x0, #0xe0]
L0020  cbnz     w8, L0022
L0021  bl       ext_00016
L0022  mov      w0, w22
L0023  mov      x1, x21
L0024  bl       EntityVisualEventParam::FreeEventParam
L0025  str      x19, [x20, #0x18]
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  ldr      x22, [sp], #0x30
L0029  ret

; 100965  EntityVisualEventNode::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
