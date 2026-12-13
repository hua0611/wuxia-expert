; 98616  BuffFuncAddBuffByFlagCount::OnCreate()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xc8c]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0029
L0006  adrp     x0, ext_00184
L0007  ldr      x0, [x0, #0xa88]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00023
L0010  ldr      x0, [x0, #0x508]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xa90]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00184
L0016  ldr      x0, [x0, #0xa28]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00184
L0019  ldr      x0, [x0, #0xa98]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00184
L0022  ldr      x0, [x0, #0xaa0]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0x698]
L0026  bl       ext_00002
L0027  mov      w8, #1
L0028  strb     w8, [x20, #0xc8c]
L0029  ldr      x8, [x19, #0x18]
L0030  cbz      x8, L0095
L0031  ldr      x20, [x8, #0x18]
L0032  cbz      x20, L0095
L0033  adrp     x8, ext_00001
L0034  ldr      x8, [x8, #0x698]
L0035  ldr      x0, [x8]
L0036  ldr      w8, [x0, #0xe0]
L0037  cbnz     w8, L0039
L0038  bl       ext_00016
L0039  ldr      w8, [x20, #0x18]
L0040  cbz      w8, L0096
L0041  add      x0, x20, #0x20
L0042  mov      x1, xzr
L0043  bl       FP::AsInt
L0044  ldr      x8, [x19, #0x20]
L0045  str      w0, [x19, #0x38]
L0046  cbz      x8, L0095
L0047  adrp     x9, ext_00184
L0048  ldr      x9, [x9, #0xa88]
L0049  adrp     x21, ext_00184
L0050  ldr      x20, [x8, #0x200]
L0051  ldr      x0, [x9]
L0052  ldr      x21, [x21, #0xa98]
L0053  bl       ext_00004
L0054  ldr      x2, [x21]
L0055  mov      x1, x19
L0056  mov      x3, xzr
L0057  mov      x21, x0
L0058  bl       ext_00028
L0059  cbz      x20, L0095
L0060  adrp     x8, ext_00184
L0061  ldr      x8, [x8, #0xa90]
L0062  ldr      x3, [x19, #0x20]
L0063  mov      w1, #0x14
L0064  mov      x0, x20
L0065  ldr      x4, [x8]
L0066  mov      x2, x21
L0067  bl       ext_00211
L0068  ldr      x8, [x19, #0x20]
L0069  cbz      x8, L0095
L0070  adrp     x9, ext_00023
L0071  ldr      x9, [x9, #0x508]
L0072  adrp     x21, ext_00184
L0073  ldr      x20, [x8, #0x200]
L0074  ldr      x0, [x9]
L0075  ldr      x21, [x21, #0xaa0]
L0076  bl       ext_00004
L0077  ldr      x2, [x21]
L0078  mov      x1, x19
L0079  mov      x3, xzr
L0080  mov      x21, x0
L0081  bl       ext_00199
L0082  cbz      x20, L0095
L0083  adrp     x8, ext_00184
L0084  ldr      x8, [x8, #0xa28]
L0085  ldr      x3, [x19, #0x20]
L0086  mov      w1, #0x15
L0087  mov      x0, x20
L0088  ldr      x4, [x8]
L0089  mov      x2, x21
L0090  bl       ext_00200
L0091  mov      x0, x19
L0092  ldp      x19, x30, [sp, #0x10]
L0093  ldp      x21, x20, [sp], #0x20
L0094  b        BuffFuncAddBuffByFlagCount::TriggerAddBuff
L0095  bl       ext_00011
L0096  bl       ext_00012

; 98617  BuffFuncAddBuffByFlagCount::OnBuffAdd(buffItem)
L0000  b        BuffFuncAddBuffByFlagCount::TriggerAddBuff

; 98618  BuffFuncAddBuffByFlagCount::OnBuffRemove(buffId)
L0000  b        BuffFuncAddBuffByFlagCount::TriggerAddBuff

; 98619  BuffFuncAddBuffByFlagCount::TriggerAddBuff()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      x8, [x0, #0x20]
L0003  cbz      x8, L0031
L0004  mov      x19, x0
L0005  ldr      x0, [x8, #0xa0]
L0006  cbz      x0, L0031
L0007  ldr      w1, [x19, #0x38]
L0008  mov      x2, xzr
L0009  bl       BuffManger::GetBuffFlagCount
L0010  ldr      w8, [x19, #0x40]
L0011  cmp      w8, w0
L0012  b.ne     L0016
L0013  ldp      x19, x30, [sp, #0x10]
L0014  ldr      x20, [sp], #0x20
L0015  ret
L0016  mov      w20, w0
L0017  cmp      w0, #0
L0018  b.le     L0027
L0019  mov      x0, x19
L0020  str      w20, [x19, #0x40]
L0021  bl       BuffFuncAddBuffByFlagCount::RemoveLastBuff
L0022  mov      x0, x19
L0023  ldp      x19, x30, [sp, #0x10]
L0024  mov      w1, w20
L0025  ldr      x20, [sp], #0x20
L0026  b        BuffFuncAddBuffByFlagCount::AddNewBuff
L0027  mov      x0, x19
L0028  ldp      x19, x30, [sp, #0x10]
L0029  ldr      x20, [sp], #0x20
L0030  b        BuffFuncAddBuffByFlagCount::RemoveLastBuff
L0031  bl       ext_00011

; 98620  BuffFuncAddBuffByFlagCount::AddNewBuff(flagCount)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xc8d]
L0004  mov      w20, w1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xc8d]
L0012  sub      w8, w20, #1
L0013  cmp      w8, #4
L0014  adrp     x8, ext_00001
L0015  ldr      x8, [x8, #0x698]
L0016  b.hi     L0031
L0017  ldr      x9, [x19, #0x18]
L0018  cbz      x9, L0061
L0019  ldr      x21, [x9, #0x18]
L0020  cbz      x21, L0061
L0021  ldr      x0, [x8]
L0022  ldr      w8, [x0, #0xe0]
L0023  cbnz     w8, L0025
L0024  bl       ext_00016
L0025  ldr      w8, [x21, #0x18]
L0026  cmp      w8, w20
L0027  b.ls     L0062
L0028  add      x8, x21, w20, sxtw #3
L0029  add      x0, x8, #0x20
L0030  b        L0045
L0031  cmp      w20, #6
L0032  b.lt     L0048
L0033  ldr      x9, [x19, #0x18]
L0034  cbz      x9, L0061
L0035  ldr      x20, [x9, #0x18]
L0036  cbz      x20, L0061
L0037  ldr      x0, [x8]
L0038  ldr      w8, [x0, #0xe0]
L0039  cbnz     w8, L0041
L0040  bl       ext_00016
L0041  ldr      w8, [x20, #0x18]
L0042  cmp      w8, #5
L0043  b.ls     L0062
L0044  add      x0, x20, #0x48
L0045  mov      x1, xzr
L0046  bl       FP::AsInt
L0047  str      w0, [x19, #0x3c]
L0048  ldr      x2, [x19, #0x20]
L0049  cbz      x2, L0061
L0050  ldr      x0, [x2, #0xa0]
L0051  cbz      x0, L0061
L0052  ldr      w1, [x19, #0x3c]
L0053  ldp      x19, x30, [sp, #0x10]
L0054  mov      w3, wzr
L0055  mov      w4, wzr
L0056  mov      w5, wzr
L0057  mov      w6, wzr
L0058  mov      x7, xzr
L0059  ldp      x21, x20, [sp], #0x20
L0060  b        BuffManger::AddBuff
L0061  bl       ext_00011
L0062  bl       ext_00012

; 98621  BuffFuncAddBuffByFlagCount::RemoveLastBuff()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      w1, [x0, #0x3c]
L0002  cbz      w1, L0011
L0003  ldr      x8, [x0, #0x20]
L0004  mov      x19, x0
L0005  cbz      x8, L0013
L0006  ldr      x0, [x8, #0xa0]
L0007  cbz      x0, L0013
L0008  mov      x2, xzr
L0009  bl       BuffManger::RmvBuff
L0010  str      wzr, [x19, #0x3c]
L0011  ldp      x19, x30, [sp], #0x10
L0012  ret
L0013  bl       ext_00011

; 98622  BuffFuncAddBuffByFlagCount::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xc8e]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0026
L0006  adrp     x0, ext_00184
L0007  ldr      x0, [x0, #0xa88]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00023
L0010  ldr      x0, [x0, #0x508]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xaa8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00184
L0016  ldr      x0, [x0, #0xa38]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00184
L0019  ldr      x0, [x0, #0xa98]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00184
L0022  ldr      x0, [x0, #0xaa0]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x20, #0xc8e]
L0026  ldr      x8, [x19, #0x20]
L0027  cbz      x8, L0072
L0028  adrp     x9, ext_00184
L0029  ldr      x9, [x9, #0xa88]
L0030  adrp     x21, ext_00184
L0031  ldr      x20, [x8, #0x200]
L0032  ldr      x0, [x9]
L0033  ldr      x21, [x21, #0xa98]
L0034  bl       ext_00004
L0035  ldr      x2, [x21]
L0036  mov      x1, x19
L0037  mov      x3, xzr
L0038  mov      x21, x0
L0039  bl       ext_00028
L0040  cbz      x20, L0072
L0041  adrp     x8, ext_00184
L0042  ldr      x8, [x8, #0xaa8]
L0043  mov      w1, #0x14
L0044  mov      x0, x20
L0045  mov      x2, x21
L0046  ldr      x3, [x8]
L0047  bl       ext_00212
L0048  ldr      x8, [x19, #0x20]
L0049  cbz      x8, L0072
L0050  adrp     x9, ext_00023
L0051  ldr      x9, [x9, #0x508]
L0052  adrp     x21, ext_00184
L0053  ldr      x20, [x8, #0x200]
L0054  ldr      x0, [x9]
L0055  ldr      x21, [x21, #0xaa0]
L0056  bl       ext_00004
L0057  ldr      x2, [x21]
L0058  mov      x1, x19
L0059  mov      x3, xzr
L0060  mov      x21, x0
L0061  bl       ext_00199
L0062  cbz      x20, L0072
L0063  adrp     x8, ext_00184
L0064  ldr      x8, [x8, #0xa38]
L0065  ldp      x19, x30, [sp, #0x10]
L0066  mov      w1, #0x15
L0067  mov      x0, x20
L0068  ldr      x3, [x8]
L0069  mov      x2, x21
L0070  ldp      x21, x20, [sp], #0x20
L0071  b        ext_00201
L0072  bl       ext_00011

; 98623  BuffFuncAddBuffByFlagCount::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
