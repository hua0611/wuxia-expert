; 98449  ActorConfigData::get_RuntimeCapusRadius()
L0000  ldr      x0, [x0, #0x18]
L0001  ret

; 98450  ActorConfigData::set_RuntimeCapusRadius(value)
L0000  str      x1, [x0, #0x18]
L0001  ret

; 98451  ActorConfigData::get_BeControlCD()
L0000  ldr      x0, [x0, #0x30]
L0001  ret

; 98452  ActorConfigData::set_CapusRadius(value)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x21, ext_00001
L0005  ldrb     w8, [x22, #0xc48]
L0006  ldr      x21, [x21, #0x698]
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x22, #0xc48]
L0015  str      x20, [x19, #0x38]
L0016  ldr      x0, [x21]
L0017  ldr      x21, [x19, #0x28]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0021
L0020  bl       ext_00016
L0021  mov      x0, x20
L0022  mov      x1, x21
L0023  mov      x2, xzr
L0024  bl       FP::op_Multiply
L0025  str      x0, [x19, #0x18]
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  ldr      x22, [sp], #0x30
L0029  ret

; 98453  ActorConfigData::get_RuntimeCapusHeight()
L0000  ldr      x0, [x0, #0x40]
L0001  ret

; 98454  ActorConfigData::set_RuntimeCapusHeight(value)
L0000  str      x1, [x0, #0x40]
L0001  ret

; 98455  ActorConfigData::set_CapusHeight(value)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x21, ext_00001
L0005  ldrb     w8, [x22, #0xc49]
L0006  ldr      x21, [x21, #0x698]
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x22, #0xc49]
L0015  str      x20, [x19, #0x48]
L0016  ldr      x0, [x21]
L0017  ldr      x21, [x19, #0x28]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0021
L0020  bl       ext_00016
L0021  mov      x0, x20
L0022  mov      x1, x21
L0023  mov      x2, xzr
L0024  bl       FP::op_Multiply
L0025  str      x0, [x19, #0x40]
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  ldr      x22, [sp], #0x30
L0029  ret

; 98456  ActorConfigData::get_AppearAnimaTime()
L0000  ldr      x0, [x0, #0x58]
L0001  ret

; 98457  ActorConfigData::set_AppearAnimaTime(value)
L0000  str      x1, [x0, #0x58]
L0001  ret

; 98458  ActorConfigData::get_RevivalAnimaTime()
L0000  ldr      x0, [x0, #0x60]
L0001  ret

; 98459  ActorConfigData::set_RevivalAnimaTime(value)
L0000  str      x1, [x0, #0x60]
L0001  ret

; 98460  ActorConfigData::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xc4a]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xc4a]
L0013  ldr      x0, [x20]
L0014  ldr      w8, [x0, #0xe0]
L0015  cbnz     w8, L0017
L0016  bl       ext_00016
L0017  mov      w0, #1
L0018  mov      x1, xzr
L0019  bl       FP::op_Implicit
L0020  str      x0, [x19, #0x10]
L0021  ldr      x8, [x20]
L0022  mov      x0, x19
L0023  mov      x1, xzr
L0024  ldr      x9, [x8, #0xb8]
L0025  ldr      x9, [x9, #0x30]
L0026  str      x9, [x19, #0x20]
L0027  ldr      x9, [x8, #0xb8]
L0028  ldr      x9, [x9, #0x18]
L0029  str      x9, [x19, #0x28]
L0030  ldr      x9, [x8, #0xb8]
L0031  ldr      x9, [x9, #0x30]
L0032  str      x9, [x19, #0x30]
L0033  ldr      x9, [x8, #0xb8]
L0034  ldr      x9, [x9, #0x30]
L0035  str      x9, [x19, #0x38]
L0036  ldr      x8, [x8, #0xb8]
L0037  ldr      x8, [x8, #0x30]
L0038  str      x8, [x19, #0x48]
L0039  ldp      x19, x30, [sp, #0x10]
L0040  ldp      x21, x20, [sp], #0x20
L0041  b        ext_00015
