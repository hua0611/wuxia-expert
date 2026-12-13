; 100956  EntityVisualEventParam::FreeEventParam(eventId, param)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x21, ext_00191
L0005  ldrb     w8, [x22, #0x882]
L0006  ldr      x21, [x21, #0x9b8]
L0007  mov      x19, x1
L0008  mov      w20, w0
L0009  tbnz     w8, #0, L0021
L0010  adrp     x0, ext_00191
L0011  ldr      x0, [x0, #0x9c0]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00191
L0014  ldr      x0, [x0, #0x9b8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00023
L0017  ldr      x0, [x0, #0x9b0]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x22, #0x882]
L0021  ldr      x0, [x21]
L0022  str      xzr, [sp, #8]
L0023  ldr      w8, [x0, #0xe0]
L0024  cbnz     w8, L0027
L0025  bl       ext_00016
L0026  ldr      x0, [x21]
L0027  ldr      x8, [x0, #0xb8]
L0028  ldr      x0, [x8]
L0029  cbz      x0, L0065
L0030  adrp     x8, ext_00191
L0031  ldr      x8, [x8, #0x9c0]
L0032  add      x2, sp, #8
L0033  mov      w1, w20
L0034  ldr      x3, [x8]
L0035  bl       ext_00013
L0036  tbz      w0, #0, L0061
L0037  ldr      x0, [sp, #8]
L0038  cbz      x0, L0065
L0039  adrp     x9, ext_00023
L0040  ldr      x9, [x9, #0x9b0]
L0041  ldr      w10, [x0, #0x1c]
L0042  ldr      x8, [x0, #0x10]
L0043  ldr      x9, [x9]
L0044  add      w10, w10, #1
L0045  str      w10, [x0, #0x1c]
L0046  cbz      x8, L0065
L0047  ldrsw    x10, [x0, #0x18]
L0048  ldr      w11, [x8, #0x18]
L0049  cmp      w10, w11
L0050  b.hs     L0056
L0051  add      w9, w10, #1
L0052  add      x8, x8, x10, lsl #3
L0053  str      w9, [x0, #0x18]
L0054  str      x19, [x8, #0x20]
L0055  b        L0061
L0056  ldr      x8, [x9, #0x20]
L0057  mov      x1, x19
L0058  ldr      x8, [x8, #0xc0]
L0059  ldr      x2, [x8, #0x70]
L0060  bl       ext_00075
L0061  ldp      x19, x30, [sp, #0x20]
L0062  ldp      x21, x20, [sp, #0x10]
L0063  ldr      x22, [sp], #0x30
L0064  ret
L0065  bl       ext_00011

; 100957  EntityVisualEventParam::BeginDispatchEvent(eventId, param)
L0000  str      w1, [x0, #0x10]
L0001  str      x2, [x0, #0x18]
L0002  ret

; 100958  EntityVisualEventParam::EndDispatchEvent()
L0000  str      wzr, [x0, #0x10]
L0001  str      xzr, [x0, #0x18]
L0002  ret

; 100959  EntityVisualEventParam::GetCurrentParam(eventId)
L0000  ldr      x0, [x0, #0x18]
L0001  ret

; 100960  EntityVisualEventParam::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015

; 100961  EntityVisualEventParam::.cctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00191
L0005  adrp     x19, ext_00191
L0006  adrp     x20, ext_00191
L0007  ldrb     w8, [x21, #0x883]
L0008  ldr      x22, [x22, #0x9c8]
L0009  ldr      x19, [x19, #0x9d0]
L0010  ldr      x20, [x20, #0x9b8]
L0011  tbnz     w8, #0, L0023
L0012  adrp     x0, ext_00191
L0013  ldr      x0, [x0, #0x9d0]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00191
L0016  ldr      x0, [x0, #0x9c8]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00191
L0019  ldr      x0, [x0, #0x9b8]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x21, #0x883]
L0023  ldr      x0, [x22]
L0024  bl       ext_00004
L0025  ldr      x1, [x19]
L0026  mov      x19, x0
L0027  bl       ext_00006
L0028  ldr      x8, [x20]
L0029  ldr      x8, [x8, #0xb8]
L0030  str      x19, [x8]
L0031  ldp      x19, x30, [sp, #0x20]
L0032  ldp      x21, x20, [sp, #0x10]
L0033  ldr      x22, [sp], #0x30
L0034  ret
