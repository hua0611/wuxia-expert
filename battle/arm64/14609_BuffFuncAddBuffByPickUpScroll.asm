; 98631  BuffFuncAddBuffByPickUpScroll::OnCreate()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xc94]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0020
L0006  adrp     x0, ext_00023
L0007  ldr      x0, [x0, #0xb28]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xab8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00023
L0016  ldr      x0, [x0, #0x558]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x20, #0xc94]
L0020  ldr      x8, [x19, #0x18]
L0021  cbz      x8, L0155
L0022  ldr      x20, [x8, #0x18]
L0023  cbz      x20, L0155
L0024  adrp     x8, ext_00001
L0025  ldr      x8, [x8, #0x698]
L0026  ldr      x0, [x8]
L0027  ldr      w8, [x0, #0xe0]
L0028  cbnz     w8, L0030
L0029  bl       ext_00016
L0030  ldr      w8, [x20, #0x18]
L0031  cbz      w8, L0156
L0032  add      x0, x20, #0x20
L0033  mov      x1, xzr
L0034  bl       FP::AsInt
L0035  ldr      x8, [x19, #0x18]
L0036  str      w0, [x19, #0x38]
L0037  cbz      x8, L0155
L0038  ldr      x8, [x8, #0x18]
L0039  cbz      x8, L0155
L0040  ldr      w9, [x8, #0x18]
L0041  cmp      w9, #1
L0042  b.ls     L0156
L0043  add      x0, x8, #0x28
L0044  mov      x1, xzr
L0045  bl       FP::AsInt
L0046  ldr      x8, [x19, #0x18]
L0047  str      w0, [x19, #0x3c]
L0048  cbz      x8, L0155
L0049  ldr      x8, [x8, #0x18]
L0050  cbz      x8, L0155
L0051  ldr      w9, [x8, #0x18]
L0052  cmp      w9, #1
L0053  b.ls     L0156
L0054  adrp     x20, ext_00023
L0055  ldr      x20, [x20, #0x558]
L0056  add      x0, x8, #0x28
L0057  mov      x1, xzr
L0058  bl       FP::AsInt
L0059  ldr      w1, [x19, #0x38]
L0060  str      w0, [x19, #0x40]
L0061  cmp      w1, #1
L0062  b.lt     L0084
L0063  ldr      x0, [x19, #0x48]
L0064  cbz      x0, L0155
L0065  ldr      w10, [x0, #0x1c]
L0066  ldr      x8, [x0, #0x10]
L0067  ldr      x9, [x20]
L0068  add      w10, w10, #1
L0069  str      w10, [x0, #0x1c]
L0070  cbz      x8, L0155
L0071  ldrsw    x10, [x0, #0x18]
L0072  ldr      w11, [x8, #0x18]
L0073  cmp      w10, w11
L0074  b.hs     L0080
L0075  add      w9, w10, #1
L0076  add      x8, x8, x10, lsl #2
L0077  str      w9, [x0, #0x18]
L0078  str      w1, [x8, #0x20]
L0079  b        L0084
L0080  ldr      x8, [x9, #0x20]
L0081  ldr      x8, [x8, #0xc0]
L0082  ldr      x2, [x8, #0x70]
L0083  bl       ext_00088
L0084  ldr      w1, [x19, #0x3c]
L0085  cmp      w1, #1
L0086  b.lt     L0108
L0087  ldr      x0, [x19, #0x48]
L0088  cbz      x0, L0155
L0089  ldr      w10, [x0, #0x1c]
L0090  ldr      x8, [x0, #0x10]
L0091  ldr      x9, [x20]
L0092  add      w10, w10, #1
L0093  str      w10, [x0, #0x1c]
L0094  cbz      x8, L0155
L0095  ldrsw    x10, [x0, #0x18]
L0096  ldr      w11, [x8, #0x18]
L0097  cmp      w10, w11
L0098  b.hs     L0104
L0099  add      w9, w10, #1
L0100  add      x8, x8, x10, lsl #2
L0101  str      w9, [x0, #0x18]
L0102  str      w1, [x8, #0x20]
L0103  b        L0108
L0104  ldr      x8, [x9, #0x20]
L0105  ldr      x8, [x8, #0xc0]
L0106  ldr      x2, [x8, #0x70]
L0107  bl       ext_00088
L0108  ldr      w1, [x19, #0x40]
L0109  cmp      w1, #1
L0110  b.lt     L0132
L0111  ldr      x0, [x19, #0x48]
L0112  cbz      x0, L0155
L0113  ldr      w10, [x0, #0x1c]
L0114  ldr      x8, [x0, #0x10]
L0115  ldr      x9, [x20]
L0116  add      w10, w10, #1
L0117  str      w10, [x0, #0x1c]
L0118  cbz      x8, L0155
L0119  ldrsw    x10, [x0, #0x18]
L0120  ldr      w11, [x8, #0x18]
L0121  cmp      w10, w11
L0122  b.hs     L0128
L0123  add      w9, w10, #1
L0124  add      x8, x8, x10, lsl #2
L0125  str      w9, [x0, #0x18]
L0126  str      w1, [x8, #0x20]
L0127  b        L0132
L0128  ldr      x8, [x9, #0x20]
L0129  ldr      x8, [x8, #0xc0]
L0130  ldr      x2, [x8, #0x70]
L0131  bl       ext_00088
L0132  ldr      x8, [x19, #0x20]
L0133  cbz      x8, L0155
L0134  adrp     x9, ext_00023
L0135  ldr      x9, [x9, #0xb28]
L0136  adrp     x21, ext_00184
L0137  ldr      x20, [x8, #0x200]
L0138  ldr      x0, [x9]
L0139  ldr      x21, [x21, #0xab8]
L0140  bl       ext_00004
L0141  ldr      x2, [x21]
L0142  mov      x1, x19
L0143  mov      x3, xzr
L0144  mov      x21, x0
L0145  bl       ext_00024
L0146  cbz      x20, L0155
L0147  ldr      x3, [x19, #0x20]
L0148  ldp      x19, x30, [sp, #0x10]
L0149  mov      w1, #0x2d
L0150  mov      x0, x20
L0151  mov      x2, x21
L0152  mov      x4, xzr
L0153  ldp      x21, x20, [sp], #0x20
L0154  b        ActorEntityEventDispatcher::AddEventListener
L0155  bl       ext_00011
L0156  bl       ext_00012

; 98632  BuffFuncAddBuffByPickUpScroll::OnPickUpScroll()
L0000  sub      sp, sp, #0x60
L0001  stp      x21, x20, [sp, #0x40]
L0002  stp      x19, x30, [sp, #0x50]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xc95]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0021
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0x4c8]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0x4d0]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0x4d8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0x4e0]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0xc95]
L0021  stp      xzr, xzr, [sp, #0x28]
L0022  str      xzr, [sp, #0x20]
L0023  ldr      x0, [x19, #0x48]
L0024  cbz      x0, L0063
L0025  adrp     x8, ext_00202
L0026  ldr      x8, [x8, #0x4e0]
L0027  adrp     x21, ext_00202
L0028  adrp     x20, ext_00202
L0029  ldr      x1, [x8]
L0030  ldr      x21, [x21, #0x4d0]
L0031  ldr      x20, [x20, #0x4c8]
L0032  add      x8, sp, #8
L0033  bl       ext_00203
L0034  ldur     q0, [sp, #8]
L0035  ldr      x8, [sp, #0x18]
L0036  str      q0, [sp, #0x20]
L0037  str      x8, [sp, #0x30]
L0038  ldr      x1, [x21]
L0039  add      x0, sp, #0x20
L0040  bl       ext_00204
L0041  tbz      w0, #0, L0054
L0042  ldr      x2, [x19, #0x20]
L0043  cbz      x2, L0061
L0044  ldr      x0, [x2, #0xa0]
L0045  cbz      x0, L0062
L0046  ldr      w1, [sp, #0x30]
L0047  mov      w3, wzr
L0048  mov      w4, wzr
L0049  mov      w5, wzr
L0050  mov      w6, wzr
L0051  mov      x7, xzr
L0052  bl       BuffManger::AddBuff
L0053  b        L0038
L0054  ldr      x1, [x20]
L0055  add      x0, sp, #0x20
L0056  bl       ext_00205
L0057  ldp      x19, x30, [sp, #0x50]
L0058  ldp      x21, x20, [sp, #0x40]
L0059  add      sp, sp, #0x60
L0060  ret
L0061  bl       ext_00011
L0062  bl       ext_00011
L0063  bl       ext_00011
L0064  b        L0067
L0065  b        L0067
L0066  b        L0067
L0067  mov      x19, x0
L0068  cmp      w1, #1
L0069  b.ne     L0082
L0070  mov      x0, x19
L0071  bl       ext_00129
L0072  ldr      x20, [x0]
L0073  bl       ext_00130
L0074  adrp     x8, ext_00202
L0075  ldr      x8, [x8, #0x4c8]
L0076  add      x0, sp, #0x20
L0077  ldr      x1, [x8]
L0078  bl       ext_00205
L0079  cbz      x20, L0057
L0080  mov      x0, x20
L0081  bl       ext_00131
L0082  mov      x20, xzr
L0083  b        L0085
L0084  mov      x19, x0
L0085  adrp     x8, ext_00202
L0086  ldr      x8, [x8, #0x4c8]
L0087  ldr      x1, [x8]
L0088  add      x0, sp, #0x20
L0089  bl       ext_00205
L0090  cbnz     x20, L0093
L0091  mov      x0, x19
L0092  bl       ext_00132
L0093  mov      x0, x20
L0094  bl       ext_00131
L0095  bl       ext_00133

; 98633  BuffFuncAddBuffByPickUpScroll::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00023
L0005  adrp     x20, ext_00023
L0006  ldrb     w8, [x21, #0xc96]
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
L0018  strb     w8, [x21, #0xc96]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x1, [x20]
L0022  mov      x20, x0
L0023  bl       ext_00095
L0024  str      x20, [x19, #0x48]
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  mov      x1, xzr
L0029  ldr      x22, [sp], #0x30
L0030  b        ext_00015
