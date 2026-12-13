; 101331  MapInfo::Init(cfg)
L0000  str      x1, [x0, #0x10]
L0001  ret

; 101332  MapInfo::GetBattleZoneCenterPos()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  mov      x19, x8
L0005  ldrb     w8, [x21, #0x941]
L0006  ldr      x20, [x20, #0x688]
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x688]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x941]
L0013  ldr      x0, [x20]
L0014  ldr      w8, [x0, #0xe0]
L0015  cbnz     w8, L0018
L0016  bl       ext_00016
L0017  ldr      x0, [x20]
L0018  ldr      x8, [x0, #0xb8]
L0019  ldr      x9, [x8, #0x48]
L0020  ldur     q0, [x8, #0x38]
L0021  str      x9, [x19, #0x10]
L0022  str      q0, [x19]
L0023  ldp      x19, x30, [sp, #0x10]
L0024  ldp      x21, x20, [sp], #0x20
L0025  ret

; 101333  MapInfo::GridIdxToWorldPos(gridIdx)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w9, [x22, #0x942]
L0005  mov      w20, w1
L0006  mov      x21, x0
L0007  mov      x19, x8
L0008  tbnz     w9, #0, L0017
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x688]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x22, #0x942]
L0017  cmp      w20, #9
L0018  b.hi     L0061
L0019  ldr      x8, [x21, #0x10]
L0020  cbz      x8, L0077
L0021  ldr      x8, [x8, #0x18]
L0022  cbz      x8, L0077
L0023  ldr      w9, [x8, #0x18]
L0024  cmp      w9, w20
L0025  b.ls     L0078
L0026  sxtw     x23, w20
L0027  add      x8, x8, x23, lsl #3
L0028  ldr      x8, [x8, #0x20]
L0029  cbz      x8, L0077
L0030  adrp     x9, ext_00001
L0031  ldr      x9, [x9, #0x698]
L0032  ldr      x22, [x8, #0x10]
L0033  ldr      x0, [x9]
L0034  ldr      w9, [x0, #0xe0]
L0035  cbnz     w9, L0037
L0036  bl       ext_00016
L0037  mov      w0, wzr
L0038  mov      x1, xzr
L0039  bl       FP::op_Implicit
L0040  ldr      x8, [x21, #0x10]
L0041  cbz      x8, L0077
L0042  ldr      x8, [x8, #0x18]
L0043  cbz      x8, L0077
L0044  ldr      w9, [x8, #0x18]
L0045  cmp      w9, w20
L0046  b.ls     L0078
L0047  add      x8, x8, x23, lsl #3
L0048  ldr      x8, [x8, #0x20]
L0049  cbz      x8, L0077
L0050  ldr      x3, [x8, #0x18]
L0051  stp      xzr, xzr, [x19]
L0052  str      xzr, [x19, #0x10]
L0053  mov      x2, x0
L0054  mov      x0, x19
L0055  ldp      x19, x30, [sp, #0x20]
L0056  ldp      x21, x20, [sp, #0x10]
L0057  mov      x1, x22
L0058  mov      x4, xzr
L0059  ldp      x23, x22, [sp], #0x30
L0060  b        TSVector::.ctor
L0061  adrp     x20, ext_00001
L0062  ldr      x20, [x20, #0x688]
L0063  ldr      x0, [x20]
L0064  ldr      w8, [x0, #0xe0]
L0065  cbnz     w8, L0068
L0066  bl       ext_00016
L0067  ldr      x0, [x20]
L0068  ldr      x8, [x0, #0xb8]
L0069  ldr      x9, [x8, #0x48]
L0070  ldur     q0, [x8, #0x38]
L0071  str      x9, [x19, #0x10]
L0072  str      q0, [x19]
L0073  ldp      x19, x30, [sp, #0x20]
L0074  ldp      x21, x20, [sp, #0x10]
L0075  ldp      x23, x22, [sp], #0x30
L0076  ret
L0077  bl       ext_00011
L0078  bl       ext_00012

; 101334  MapInfo::GetDoorBornPos()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w9, [x21, #0x943]
L0004  mov      x20, x0
L0005  mov      x19, x8
L0006  tbnz     w9, #0, L0015
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x688]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0x943]
L0015  ldr      x8, [x20, #0x10]
L0016  cbz      x8, L0039
L0017  adrp     x9, ext_00001
L0018  ldr      x9, [x9, #0x698]
L0019  ldr      x21, [x8, #0x20]
L0020  ldr      x0, [x9]
L0021  ldr      w9, [x0, #0xe0]
L0022  cbnz     w9, L0024
L0023  bl       ext_00016
L0024  mov      w0, wzr
L0025  mov      x1, xzr
L0026  bl       FP::op_Implicit
L0027  ldr      x8, [x20, #0x10]
L0028  cbz      x8, L0054
L0029  ldr      x3, [x8, #0x28]
L0030  stp      xzr, xzr, [x19]
L0031  str      xzr, [x19, #0x10]
L0032  mov      x2, x0
L0033  mov      x0, x19
L0034  ldp      x19, x30, [sp, #0x10]
L0035  mov      x1, x21
L0036  mov      x4, xzr
L0037  ldp      x21, x20, [sp], #0x20
L0038  b        TSVector::.ctor
L0039  adrp     x20, ext_00001
L0040  ldr      x20, [x20, #0x688]
L0041  ldr      x0, [x20]
L0042  ldr      w8, [x0, #0xe0]
L0043  cbnz     w8, L0046
L0044  bl       ext_00016
L0045  ldr      x0, [x20]
L0046  ldr      x8, [x0, #0xb8]
L0047  ldr      x9, [x8, #0x48]
L0048  ldur     q0, [x8, #0x38]
L0049  str      x9, [x19, #0x10]
L0050  str      q0, [x19]
L0051  ldp      x19, x30, [sp, #0x10]
L0052  ldp      x21, x20, [sp], #0x20
L0053  ret
L0054  bl       ext_00011

; 101335  MapInfo::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
