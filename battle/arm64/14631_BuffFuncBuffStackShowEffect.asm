; 98710  BuffFuncBuffStackShowEffect::OnCreate()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xcc3]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0021
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0x508]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00184
L0011  ldr      x0, [x0, #0xa28]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0xc08]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00018
L0017  ldr      x0, [x0, #0xbf0]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0xcc3]
L0021  ldr      x8, [x19, #0x20]
L0022  cbz      x8, L0066
L0023  adrp     x9, ext_00023
L0024  ldr      x9, [x9, #0x508]
L0025  adrp     x21, ext_00184
L0026  ldr      x20, [x8, #0x200]
L0027  ldr      x0, [x9]
L0028  ldr      x21, [x21, #0xc08]
L0029  bl       ext_00004
L0030  ldr      x2, [x21]
L0031  mov      x1, x19
L0032  mov      x3, xzr
L0033  mov      x21, x0
L0034  bl       ext_00199
L0035  cbz      x20, L0066
L0036  adrp     x8, ext_00184
L0037  ldr      x8, [x8, #0xa28]
L0038  ldr      x3, [x19, #0x20]
L0039  adrp     x22, ext_00018
L0040  mov      w1, #0x2c
L0041  ldr      x4, [x8]
L0042  ldr      x22, [x22, #0xbf0]
L0043  mov      x0, x20
L0044  mov      x2, x21
L0045  bl       ext_00200
L0046  ldr      x20, [x19, #0x20]
L0047  mov      x0, x19
L0048  bl       BuffFuncBuffStackShowEffect::GetVisualId
L0049  ldr      x8, [x22]
L0050  str      w0, [sp, #0xc]
L0051  add      x1, sp, #0xc
L0052  mov      x0, x8
L0053  bl       ext_00040
L0054  cbz      x20, L0066
L0055  mov      x2, x0
L0056  mov      w1, #0x76
L0057  mov      w3, #1
L0058  mov      x0, x20
L0059  mov      w4, wzr
L0060  mov      x5, xzr
L0061  bl       Entity::SendVisualEvent
L0062  ldp      x19, x30, [sp, #0x20]
L0063  ldp      x21, x20, [sp, #0x10]
L0064  ldr      x22, [sp], #0x30
L0065  ret
L0066  bl       ext_00011

; 98711  BuffFuncBuffStackShowEffect::GetVisualId()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xcc4]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xcc4]
L0011  ldr      x8, [x19, #0x10]
L0012  cbz      x8, L0038
L0013  ldr      w8, [x8, #0x10]
L0014  subs     w20, w8, #1
L0015  b.mi     L0038
L0016  ldr      x8, [x19, #0x18]
L0017  cbz      x8, L0042
L0018  ldr      x19, [x8, #0x18]
L0019  cbz      x19, L0042
L0020  ldr      w8, [x19, #0x18]
L0021  cmp      w20, w8
L0022  b.ge     L0038
L0023  adrp     x9, ext_00001
L0024  ldr      x9, [x9, #0x698]
L0025  ldr      x0, [x9]
L0026  ldr      w9, [x0, #0xe0]
L0027  cbnz     w9, L0030
L0028  bl       ext_00016
L0029  ldr      w8, [x19, #0x18]
L0030  cmp      w20, w8
L0031  b.hs     L0043
L0032  add      x8, x19, w20, sxtw #3
L0033  ldp      x19, x30, [sp, #0x10]
L0034  add      x0, x8, #0x20
L0035  mov      x1, xzr
L0036  ldr      x20, [sp], #0x20
L0037  b        FP::AsInt
L0038  ldp      x19, x30, [sp, #0x10]
L0039  mov      w0, wzr
L0040  ldr      x20, [sp], #0x20
L0041  ret
L0042  bl       ext_00011
L0043  bl       ext_00012

; 98712  BuffFuncBuffStackShowEffect::ChangeBuffStackNum(buffId)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xcc5]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00018
L0009  ldr      x0, [x0, #0xbf0]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xcc5]
L0013  ldr      x8, [x20, #0x10]
L0014  cbz      x8, L0036
L0015  ldr      w8, [x8, #0x14]
L0016  cmp      w8, w19
L0017  b.ne     L0036
L0018  adrp     x21, ext_00018
L0019  ldr      x19, [x20, #0x20]
L0020  ldr      x21, [x21, #0xbf0]
L0021  mov      x0, x20
L0022  bl       BuffFuncBuffStackShowEffect::GetVisualId
L0023  ldr      x8, [x21]
L0024  str      w0, [sp, #0xc]
L0025  add      x1, sp, #0xc
L0026  mov      x0, x8
L0027  bl       ext_00040
L0028  cbz      x19, L0040
L0029  mov      x2, x0
L0030  mov      w1, #0x76
L0031  mov      w3, #1
L0032  mov      x0, x19
L0033  mov      w4, wzr
L0034  mov      x5, xzr
L0035  bl       Entity::SendVisualEvent
L0036  ldp      x19, x30, [sp, #0x20]
L0037  ldp      x21, x20, [sp, #0x10]
L0038  add      sp, sp, #0x30
L0039  ret
L0040  bl       ext_00011

; 98713  BuffFuncBuffStackShowEffect::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xcc6]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00023
L0007  ldr      x0, [x0, #0x508]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xa38]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xc08]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xcc6]
L0017  ldr      x8, [x19, #0x20]
L0018  cbz      x8, L0041
L0019  adrp     x9, ext_00023
L0020  ldr      x9, [x9, #0x508]
L0021  adrp     x21, ext_00184
L0022  ldr      x20, [x8, #0x200]
L0023  ldr      x0, [x9]
L0024  ldr      x21, [x21, #0xc08]
L0025  bl       ext_00004
L0026  ldr      x2, [x21]
L0027  mov      x1, x19
L0028  mov      x3, xzr
L0029  mov      x21, x0
L0030  bl       ext_00199
L0031  cbz      x20, L0041
L0032  adrp     x8, ext_00184
L0033  ldr      x8, [x8, #0xa38]
L0034  ldp      x19, x30, [sp, #0x10]
L0035  mov      w1, #0x2c
L0036  mov      x0, x20
L0037  ldr      x3, [x8]
L0038  mov      x2, x21
L0039  ldp      x21, x20, [sp], #0x20
L0040  b        ext_00201
L0041  bl       ext_00011

; 98714  BuffFuncBuffStackShowEffect::.ctor()
L0000  mov      x1, xzr
L0001  b        BuffBaseFunc::.ctor
