; 98865  BuffFuncPreReloadAddBuff::OnCreate()
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x20, ext_00000
L0007  ldrb     w8, [x20, #0xd35]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0027
L0010  adrp     x0, ext_00184
L0011  ldr      x0, [x0, #0xfd0]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0xfd8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00184
L0017  ldr      x0, [x0, #0xfe0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0x698]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00023
L0023  ldr      x0, [x0, #0x558]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x20, #0xd35]
L0027  ldr      x8, [x19, #0x18]
L0028  cbz      x8, L0141
L0029  ldr      x8, [x8, #0x18]
L0030  cbz      x8, L0141
L0031  ldr      w9, [x8, #0x18]
L0032  cbz      w9, L0142
L0033  adrp     x21, ext_00001
L0034  ldr      x21, [x21, #0x698]
L0035  ldr      x20, [x8, #0x20]
L0036  ldr      x0, [x21]
L0037  ldr      w9, [x0, #0xe0]
L0038  cbnz     w9, L0040
L0039  bl       ext_00016
L0040  adrp     x25, ext_00023
L0041  adrp     x24, ext_00184
L0042  adrp     x23, ext_00184
L0043  adrp     x22, ext_00184
L0044  ldr      x25, [x25, #0x558]
L0045  ldr      x24, [x24, #0xfd0]
L0046  ldr      x23, [x23, #0xfe0]
L0047  ldr      x22, [x22, #0xfd8]
L0048  mov      w0, #0x2710
L0049  mov      x1, xzr
L0050  bl       FP::op_Implicit
L0051  mov      x1, x0
L0052  mov      x0, x20
L0053  mov      x2, xzr
L0054  bl       FP::op_Division
L0055  mov      w26, #1
L0056  mov      w27, #0x28
L0057  str      x0, [x19, #0x38]
L0058  ldr      x8, [x19, #0x18]
L0059  cbz      x8, L0141
L0060  ldr      x8, [x8, #0x18]
L0061  cbz      x8, L0141
L0062  ldr      w9, [x8, #0x18]
L0063  cmp      x26, x9
L0064  b.hs     L0142
L0065  ldr      x0, [x21]
L0066  ldr      x20, [x8, x27]
L0067  ldr      w9, [x0, #0xe0]
L0068  cbnz     w9, L0071
L0069  bl       ext_00016
L0070  ldr      x0, [x21]
L0071  ldr      x8, [x0, #0xb8]
L0072  mov      x0, x20
L0073  mov      x2, xzr
L0074  ldr      x1, [x8, #0x30]
L0075  bl       FP::op_GreaterThan
L0076  tbz      w0, #0, L0114
L0077  ldr      x8, [x19, #0x18]
L0078  cbz      x8, L0141
L0079  ldr      x28, [x8, #0x18]
L0080  cbz      x28, L0141
L0081  ldr      x0, [x21]
L0082  ldr      x20, [x19, #0x40]
L0083  ldr      w8, [x0, #0xe0]
L0084  cbnz     w8, L0086
L0085  bl       ext_00016
L0086  ldr      w8, [x28, #0x18]
L0087  cmp      x26, x8
L0088  b.hs     L0142
L0089  add      x0, x28, x27
L0090  mov      x1, xzr
L0091  bl       FP::AsInt
L0092  cbz      x20, L0141
L0093  ldr      w10, [x20, #0x1c]
L0094  ldr      x8, [x20, #0x10]
L0095  ldr      x9, [x25]
L0096  add      w10, w10, #1
L0097  str      w10, [x20, #0x1c]
L0098  cbz      x8, L0141
L0099  ldrsw    x10, [x20, #0x18]
L0100  ldr      w11, [x8, #0x18]
L0101  mov      w1, w0
L0102  cmp      w10, w11
L0103  b.hs     L0109
L0104  add      w9, w10, #1
L0105  add      x8, x8, x10, lsl #2
L0106  str      w9, [x20, #0x18]
L0107  str      w1, [x8, #0x20]
L0108  b        L0114
L0109  ldr      x8, [x9, #0x20]
L0110  mov      x0, x20
L0111  ldr      x8, [x8, #0xc0]
L0112  ldr      x2, [x8, #0x70]
L0113  bl       ext_00088
L0114  add      x26, x26, #1
L0115  cmp      x26, #4
L0116  add      x27, x27, #8
L0117  b.ne     L0058
L0118  ldr      x8, [x19, #0x20]
L0119  cbz      x8, L0141
L0120  ldr      x0, [x24]
L0121  ldr      x20, [x8, #0x200]
L0122  bl       ext_00004
L0123  ldr      x2, [x23]
L0124  mov      x1, x19
L0125  mov      x3, xzr
L0126  mov      x21, x0
L0127  bl       ext_00238
L0128  cbz      x20, L0141
L0129  ldr      x3, [x19, #0x20]
L0130  ldr      x4, [x22]
L0131  mov      x0, x20
L0132  mov      x2, x21
L0133  ldp      x19, x30, [sp, #0x50]
L0134  ldp      x21, x20, [sp, #0x40]
L0135  ldp      x23, x22, [sp, #0x30]
L0136  ldp      x25, x24, [sp, #0x20]
L0137  ldp      x27, x26, [sp, #0x10]
L0138  mov      w1, #1
L0139  ldr      x28, [sp], #0x60
L0140  b        ext_00239
L0141  bl       ext_00011
L0142  bl       ext_00012

; 98866  BuffFuncPreReloadAddBuff::OnChangeActorStateEvent(actorEvent, data)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xd36]
L0005  mov      w20, w1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00023
L0009  ldr      x0, [x0, #0x538]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0x548]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xd36]
L0016  cmp      w20, #0xf
L0017  b.ne     L0050
L0018  ldr      x0, [x19, #0x20]
L0019  ldr      x1, [x19, #0x38]
L0020  mov      x2, xzr
L0021  bl       BuffFuncHelper::CanTrigger
L0022  tbz      w0, #0, L0050
L0023  ldr      x0, [x19, #0x40]
L0024  cbz      x0, L0049
L0025  adrp     x22, ext_00023
L0026  ldr      x22, [x22, #0x548]
L0027  mov      w20, wzr
L0028  ldr      w8, [x0, #0x18]
L0029  cmp      w20, w8
L0030  b.ge     L0050
L0031  ldr      x8, [x19, #0x20]
L0032  cbz      x8, L0049
L0033  ldr      x2, [x22]
L0034  ldr      x21, [x8, #0xa0]
L0035  mov      w1, w20
L0036  bl       ext_00193
L0037  cbz      x21, L0049
L0038  ldr      x2, [x19, #0x20]
L0039  mov      w1, w0
L0040  mov      x0, x21
L0041  mov      w3, wzr
L0042  mov      w4, wzr
L0043  mov      w5, wzr
L0044  mov      w6, wzr
L0045  bl       BuffManger::AddBuff
L0046  ldr      x0, [x19, #0x40]
L0047  add      w20, w20, #1
L0048  cbnz     x0, L0028
L0049  bl       ext_00011
L0050  ldp      x19, x30, [sp, #0x20]
L0051  ldp      x21, x20, [sp, #0x10]
L0052  ldr      x22, [sp], #0x30
L0053  ret

; 98867  BuffFuncPreReloadAddBuff::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd37]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00184
L0007  ldr      x0, [x0, #0xfd0]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xfe8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xfe0]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xd37]
L0017  mov      x0, x19
L0018  mov      x1, xzr
L0019  bl       BuffBaseFunc::OnDestroy
L0020  ldr      x8, [x19, #0x20]
L0021  cbz      x8, L0044
L0022  adrp     x9, ext_00184
L0023  ldr      x9, [x9, #0xfd0]
L0024  adrp     x21, ext_00184
L0025  ldr      x20, [x8, #0x200]
L0026  ldr      x0, [x9]
L0027  ldr      x21, [x21, #0xfe0]
L0028  bl       ext_00004
L0029  ldr      x2, [x21]
L0030  mov      x1, x19
L0031  mov      x3, xzr
L0032  mov      x21, x0
L0033  bl       ext_00238
L0034  cbz      x20, L0044
L0035  adrp     x8, ext_00184
L0036  ldr      x8, [x8, #0xfe8]
L0037  ldp      x19, x30, [sp, #0x10]
L0038  mov      w1, #1
L0039  mov      x0, x20
L0040  ldr      x3, [x8]
L0041  mov      x2, x21
L0042  ldp      x21, x20, [sp], #0x20
L0043  b        ext_00240
L0044  bl       ext_00011

; 98868  BuffFuncPreReloadAddBuff::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00023
L0005  adrp     x20, ext_00023
L0006  ldrb     w8, [x21, #0xd38]
L0007  ldr      x22, [x22, #0x580]
L0008  ldr      x20, [x20, #0x588]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0x588]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00023
L0015  ldr      x0, [x0, #0x580]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xd38]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x1, [x20]
L0022  mov      x20, x0
L0023  bl       ext_00095
L0024  str      x20, [x19, #0x40]
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  mov      x1, xzr
L0029  ldr      x22, [sp], #0x30
L0030  b        BuffBaseFunc::.ctor
