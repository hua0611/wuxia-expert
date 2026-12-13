; 98725  BuffFuncByStackCountTriggerDot::OnCreate()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xccf]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0020
L0006  adrp     x0, ext_00023
L0007  ldr      x0, [x0, #0x508]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xa28]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xc40]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x698]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x20, #0xccf]
L0020  ldr      x8, [x19, #0x18]
L0021  cbz      x8, L0094
L0022  ldr      x20, [x8, #0x18]
L0023  cbz      x20, L0094
L0024  adrp     x8, ext_00001
L0025  ldr      x8, [x8, #0x698]
L0026  ldr      x0, [x8]
L0027  ldr      w8, [x0, #0xe0]
L0028  cbnz     w8, L0030
L0029  bl       ext_00016
L0030  ldr      w8, [x20, #0x18]
L0031  cbz      w8, L0095
L0032  add      x0, x20, #0x20
L0033  mov      x1, xzr
L0034  bl       FP::AsInt
L0035  ldr      x8, [x19, #0x18]
L0036  str      w0, [x19, #0x38]
L0037  cbz      x8, L0094
L0038  ldr      x8, [x8, #0x18]
L0039  cbz      x8, L0094
L0040  ldr      w9, [x8, #0x18]
L0041  cmp      w9, #1
L0042  b.ls     L0095
L0043  add      x0, x8, #0x28
L0044  mov      x1, xzr
L0045  bl       FP::AsInt
L0046  ldr      x8, [x19, #0x18]
L0047  str      w0, [x19, #0x3c]
L0048  cbz      x8, L0094
L0049  ldr      x8, [x8, #0x18]
L0050  cbz      x8, L0094
L0051  ldr      w9, [x8, #0x18]
L0052  cmp      w9, #2
L0053  b.ls     L0095
L0054  add      x0, x8, #0x30
L0055  mov      x1, xzr
L0056  bl       FP::AsInt
L0057  ldr      x8, [x19, #0x18]
L0058  str      w0, [x19, #0x40]
L0059  cbz      x8, L0094
L0060  ldr      x8, [x8, #0x18]
L0061  cbz      x8, L0094
L0062  ldr      w9, [x8, #0x18]
L0063  cmp      w9, #3
L0064  b.ls     L0095
L0065  add      x0, x8, #0x38
L0066  mov      x1, xzr
L0067  bl       FP::AsInt
L0068  ldr      x8, [x19, #0x20]
L0069  str      w0, [x19, #0x44]
L0070  cbz      x8, L0094
L0071  adrp     x9, ext_00023
L0072  ldr      x9, [x9, #0x508]
L0073  adrp     x21, ext_00184
L0074  ldr      x20, [x8, #0x200]
L0075  ldr      x0, [x9]
L0076  ldr      x21, [x21, #0xc40]
L0077  bl       ext_00004
L0078  ldr      x2, [x21]
L0079  mov      x1, x19
L0080  mov      x3, xzr
L0081  mov      x21, x0
L0082  bl       ext_00199
L0083  cbz      x20, L0094
L0084  adrp     x8, ext_00184
L0085  ldr      x8, [x8, #0xa28]
L0086  ldr      x3, [x19, #0x20]
L0087  ldp      x19, x30, [sp, #0x10]
L0088  mov      w1, #0x2c
L0089  ldr      x4, [x8]
L0090  mov      x0, x20
L0091  mov      x2, x21
L0092  ldp      x21, x20, [sp], #0x20
L0093  b        ext_00200
L0094  bl       ext_00011
L0095  bl       ext_00012

; 98726  BuffFuncByStackCountTriggerDot::ChangeBuffStackNum(buffId)
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      w8, [x0, #0x38]
L0002  cmp      w8, w1
L0003  b.ne     L0016
L0004  ldr      x8, [x0, #0x20]
L0005  mov      x19, x0
L0006  cbz      x8, L0040
L0007  ldr      x0, [x8, #0xa0]
L0008  cbz      x0, L0040
L0009  mov      x2, xzr
L0010  bl       BuffManger::GetBuffItem
L0011  cbz      x0, L0016
L0012  ldr      w8, [x0, #0x10]
L0013  ldr      w9, [x19, #0x3c]
L0014  cmp      w8, w9
L0015  b.ge     L0018
L0016  ldp      x19, x30, [sp], #0x10
L0017  ret
L0018  ldr      w1, [x19, #0x44]
L0019  mov      x2, xzr
L0020  bl       BufferItem::TriggerAllRemainDot
L0021  ldr      x8, [x19, #0x20]
L0022  cbz      x8, L0040
L0023  ldr      x0, [x8, #0xa0]
L0024  cbz      x0, L0040
L0025  ldr      w1, [x19, #0x38]
L0026  mov      x2, xzr
L0027  bl       BuffManger::RmvBuff
L0028  ldr      x2, [x19, #0x20]
L0029  cbz      x2, L0040
L0030  ldr      x0, [x2, #0xa0]
L0031  cbz      x0, L0040
L0032  ldr      w1, [x19, #0x40]
L0033  mov      w3, wzr
L0034  mov      w4, wzr
L0035  mov      w5, wzr
L0036  mov      w6, wzr
L0037  mov      x7, xzr
L0038  ldp      x19, x30, [sp], #0x10
L0039  b        BuffManger::AddBuff
L0040  bl       ext_00011

; 98727  BuffFuncByStackCountTriggerDot::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xcd0]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00023
L0007  ldr      x0, [x0, #0x508]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xa38]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xc40]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xcd0]
L0017  ldr      x8, [x19, #0x20]
L0018  cbz      x8, L0041
L0019  adrp     x9, ext_00023
L0020  ldr      x9, [x9, #0x508]
L0021  adrp     x21, ext_00184
L0022  ldr      x20, [x8, #0x200]
L0023  ldr      x0, [x9]
L0024  ldr      x21, [x21, #0xc40]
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

; 98728  BuffFuncByStackCountTriggerDot::.ctor()
L0000  mov      x1, xzr
L0001  b        BuffBaseFunc::.ctor
