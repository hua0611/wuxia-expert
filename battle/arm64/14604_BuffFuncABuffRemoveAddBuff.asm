; 98600  BuffFuncABuffRemoveAddBuff::OnCreate()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xc7e]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0024
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0x508]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00184
L0011  ldr      x0, [x0, #0xa28]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0xa30]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x698]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00023
L0020  ldr      x0, [x0, #0x558]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x20, #0xc7e]
L0024  ldr      x8, [x19, #0x18]
L0025  cbz      x8, L0140
L0026  ldr      x21, [x8, #0x18]
L0027  cbz      x21, L0140
L0028  adrp     x20, ext_00001
L0029  ldr      x20, [x20, #0x698]
L0030  ldr      x0, [x20]
L0031  ldr      w8, [x0, #0xe0]
L0032  cbnz     w8, L0034
L0033  bl       ext_00016
L0034  ldr      w8, [x21, #0x18]
L0035  cbz      w8, L0141
L0036  add      x0, x21, #0x20
L0037  mov      x1, xzr
L0038  bl       FP::AsInt
L0039  ldr      x8, [x19, #0x18]
L0040  str      w0, [x19, #0x38]
L0041  cbz      x8, L0140
L0042  ldr      x8, [x8, #0x18]
L0043  cbz      x8, L0140
L0044  ldr      w9, [x8, #0x18]
L0045  cmp      w9, #1
L0046  b.ls     L0141
L0047  adrp     x21, ext_00023
L0048  ldr      x21, [x21, #0x558]
L0049  add      x0, x8, #0x28
L0050  mov      x1, xzr
L0051  bl       FP::AsInt
L0052  cmp      w0, #1
L0053  b.lt     L0076
L0054  mov      w1, w0
L0055  ldr      x0, [x19, #0x40]
L0056  cbz      x0, L0140
L0057  ldr      w10, [x0, #0x1c]
L0058  ldr      x8, [x0, #0x10]
L0059  ldr      x9, [x21]
L0060  add      w10, w10, #1
L0061  str      w10, [x0, #0x1c]
L0062  cbz      x8, L0140
L0063  ldrsw    x10, [x0, #0x18]
L0064  ldr      w11, [x8, #0x18]
L0065  cmp      w10, w11
L0066  b.hs     L0072
L0067  add      w9, w10, #1
L0068  add      x8, x8, x10, lsl #2
L0069  str      w9, [x0, #0x18]
L0070  str      w1, [x8, #0x20]
L0071  b        L0076
L0072  ldr      x8, [x9, #0x20]
L0073  ldr      x8, [x8, #0xc0]
L0074  ldr      x2, [x8, #0x70]
L0075  bl       ext_00088
L0076  ldr      x8, [x19, #0x18]
L0077  cbz      x8, L0140
L0078  ldr      x22, [x8, #0x18]
L0079  cbz      x22, L0140
L0080  ldr      x0, [x20]
L0081  ldr      w8, [x0, #0xe0]
L0082  cbnz     w8, L0084
L0083  bl       ext_00016
L0084  ldr      w8, [x22, #0x18]
L0085  cmp      w8, #2
L0086  b.ls     L0141
L0087  add      x0, x22, #0x30
L0088  mov      x1, xzr
L0089  bl       FP::AsInt
L0090  cmp      w0, #1
L0091  b.lt     L0114
L0092  mov      w1, w0
L0093  ldr      x0, [x19, #0x40]
L0094  cbz      x0, L0140
L0095  ldr      w10, [x0, #0x1c]
L0096  ldr      x8, [x0, #0x10]
L0097  ldr      x9, [x21]
L0098  add      w10, w10, #1
L0099  str      w10, [x0, #0x1c]
L0100  cbz      x8, L0140
L0101  ldrsw    x10, [x0, #0x18]
L0102  ldr      w11, [x8, #0x18]
L0103  cmp      w10, w11
L0104  b.hs     L0110
L0105  add      w9, w10, #1
L0106  add      x8, x8, x10, lsl #2
L0107  str      w9, [x0, #0x18]
L0108  str      w1, [x8, #0x20]
L0109  b        L0114
L0110  ldr      x8, [x9, #0x20]
L0111  ldr      x8, [x8, #0xc0]
L0112  ldr      x2, [x8, #0x70]
L0113  bl       ext_00088
L0114  ldr      x8, [x19, #0x20]
L0115  cbz      x8, L0140
L0116  adrp     x9, ext_00023
L0117  ldr      x9, [x9, #0x508]
L0118  adrp     x21, ext_00184
L0119  ldr      x20, [x8, #0x200]
L0120  ldr      x0, [x9]
L0121  ldr      x21, [x21, #0xa30]
L0122  bl       ext_00004
L0123  ldr      x2, [x21]
L0124  mov      x1, x19
L0125  mov      x3, xzr
L0126  mov      x21, x0
L0127  bl       ext_00199
L0128  cbz      x20, L0140
L0129  adrp     x8, ext_00184
L0130  ldr      x8, [x8, #0xa28]
L0131  ldr      x3, [x19, #0x20]
L0132  mov      x0, x20
L0133  mov      x2, x21
L0134  ldr      x4, [x8]
L0135  ldp      x19, x30, [sp, #0x20]
L0136  ldp      x21, x20, [sp, #0x10]
L0137  mov      w1, #0x2c
L0138  ldr      x22, [sp], #0x30
L0139  b        ext_00200
L0140  bl       ext_00011
L0141  bl       ext_00012

; 98601  BuffFuncABuffRemoveAddBuff::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xc7f]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00023
L0007  ldr      x0, [x0, #0x508]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xa38]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xa30]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xc7f]
L0017  ldr      x8, [x19, #0x20]
L0018  cbz      x8, L0041
L0019  adrp     x9, ext_00023
L0020  ldr      x9, [x9, #0x508]
L0021  adrp     x21, ext_00184
L0022  ldr      x20, [x8, #0x200]
L0023  ldr      x0, [x9]
L0024  ldr      x21, [x21, #0xa30]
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

; 98602  BuffFuncABuffRemoveAddBuff::ChangeBuffStackNum(buffId)
L0000  sub      sp, sp, #0x60
L0001  stp      x21, x20, [sp, #0x40]
L0002  stp      x19, x30, [sp, #0x50]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xc80]
L0005  mov      w20, w1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0x4c8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x4d0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x4d8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0x4e0]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x21, #0xc80]
L0022  stp      xzr, xzr, [sp, #0x28]
L0023  str      xzr, [sp, #0x20]
L0024  ldr      w8, [x19, #0x38]
L0025  cmp      w8, w20
L0026  b.ne     L0070
L0027  ldr      x8, [x19, #0x20]
L0028  cbz      x8, L0076
L0029  ldr      x0, [x8, #0xa0]
L0030  cbz      x0, L0076
L0031  mov      w1, w20
L0032  mov      x2, xzr
L0033  bl       BuffManger::GetBuffStackCount
L0034  cmp      w0, #0
L0035  b.gt     L0070
L0036  ldr      x0, [x19, #0x40]
L0037  cbz      x0, L0076
L0038  adrp     x8, ext_00202
L0039  ldr      x8, [x8, #0x4e0]
L0040  adrp     x21, ext_00202
L0041  adrp     x20, ext_00202
L0042  ldr      x1, [x8]
L0043  ldr      x21, [x21, #0x4d0]
L0044  ldr      x20, [x20, #0x4c8]
L0045  add      x8, sp, #8
L0046  bl       ext_00203
L0047  ldur     q0, [sp, #8]
L0048  ldr      x8, [sp, #0x18]
L0049  str      q0, [sp, #0x20]
L0050  str      x8, [sp, #0x30]
L0051  ldr      x1, [x21]
L0052  add      x0, sp, #0x20
L0053  bl       ext_00204
L0054  tbz      w0, #0, L0067
L0055  ldr      x2, [x19, #0x20]
L0056  cbz      x2, L0074
L0057  ldr      x0, [x2, #0xa0]
L0058  cbz      x0, L0075
L0059  ldr      w1, [sp, #0x30]
L0060  mov      w6, #1
L0061  mov      w3, wzr
L0062  mov      w4, wzr
L0063  mov      w5, wzr
L0064  mov      x7, xzr
L0065  bl       BuffManger::AddBuff
L0066  b        L0051
L0067  ldr      x1, [x20]
L0068  add      x0, sp, #0x20
L0069  bl       ext_00205
L0070  ldp      x19, x30, [sp, #0x50]
L0071  ldp      x21, x20, [sp, #0x40]
L0072  add      sp, sp, #0x60
L0073  ret
L0074  bl       ext_00011
L0075  bl       ext_00011
L0076  bl       ext_00011
L0077  b        L0080
L0078  b        L0080
L0079  b        L0080
L0080  mov      x19, x0
L0081  cmp      w1, #1
L0082  b.ne     L0095
L0083  mov      x0, x19
L0084  bl       ext_00129
L0085  ldr      x20, [x0]
L0086  bl       ext_00130
L0087  adrp     x8, ext_00202
L0088  ldr      x8, [x8, #0x4c8]
L0089  add      x0, sp, #0x20
L0090  ldr      x1, [x8]
L0091  bl       ext_00205
L0092  cbz      x20, L0070
L0093  mov      x0, x20
L0094  bl       ext_00131
L0095  mov      x20, xzr
L0096  b        L0098
L0097  mov      x19, x0
L0098  adrp     x8, ext_00202
L0099  ldr      x8, [x8, #0x4c8]
L0100  ldr      x1, [x8]
L0101  add      x0, sp, #0x20
L0102  bl       ext_00205
L0103  cbnz     x20, L0106
L0104  mov      x0, x19
L0105  bl       ext_00132
L0106  mov      x0, x20
L0107  bl       ext_00131
L0108  bl       ext_00133

; 98603  BuffFuncABuffRemoveAddBuff::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00023
L0005  adrp     x20, ext_00023
L0006  ldrb     w8, [x21, #0xc81]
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
L0018  strb     w8, [x21, #0xc81]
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
L0030  b        ext_00015
