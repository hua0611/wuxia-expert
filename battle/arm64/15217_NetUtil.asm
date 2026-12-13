; 102456  NetUtil::IsHaveIpV6Address(IPs, outIPs)
L0000  sub      sp, sp, #0x80
L0001  str      x28, [sp, #0x20]
L0002  stp      x27, x26, [sp, #0x30]
L0003  stp      x25, x24, [sp, #0x40]
L0004  stp      x23, x22, [sp, #0x50]
L0005  stp      x21, x20, [sp, #0x60]
L0006  stp      x19, x30, [sp, #0x70]
L0007  adrp     x21, ext_00000
L0008  ldrb     w8, [x21, #0xb88]
L0009  mov      x19, x1
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0020
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0x590]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00184
L0016  ldr      x0, [x0, #0x598]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x21, #0xb88]
L0020  cbz      x20, L0126
L0021  ldr      w8, [x20, #0x18]
L0022  adrp     x22, ext_00184
L0023  ldr      x22, [x22, #0x590]
L0024  cmp      w8, #1
L0025  b.lt     L0056
L0026  mov      w23, wzr
L0027  mov      w21, wzr
L0028  mov      x24, #-1
L0029  mov      w25, #0x17
L0030  cmp      w23, w8
L0031  b.hs     L0125
L0032  add      x8, x20, w23, sxtw #3
L0033  ldr      x0, [x8, #0x20]
L0034  cbz      x0, L0126
L0035  mov      x1, xzr
L0036  bl       ext_00535
L0037  ldr      x8, [x22]
L0038  str      w0, [sp, #0x2c]
L0039  add      x1, sp, #0x2c
L0040  mov      x0, x8
L0041  bl       ext_00040
L0042  ldr      x8, [x22]
L0043  mov      x1, x0
L0044  add      x0, sp, #8
L0045  mov      x2, xzr
L0046  stp      x8, x24, [sp, #8]
L0047  str      w25, [sp, #0x18]
L0048  bl       ext_00536
L0049  ldr      w8, [x20, #0x18]
L0050  and      w9, w0, #1
L0051  add      w23, w23, #1
L0052  add      w21, w21, w9
L0053  cmp      w23, w8
L0054  b.lt     L0030
L0055  b        L0057
L0056  mov      w21, wzr
L0057  cmp      w21, #1
L0058  b.lt     L0116
L0059  adrp     x8, ext_00184
L0060  ldr      x8, [x8, #0x598]
L0061  mov      w1, w21
L0062  ldr      x0, [x8]
L0063  bl       ext_00007
L0064  str      x0, [x19]
L0065  ldr      w8, [x20, #0x18]
L0066  cmp      w8, #1
L0067  b.lt     L0114
L0068  mov      x23, xzr
L0069  mov      w25, wzr
L0070  add      x24, x20, #0x20
L0071  mov      x26, #-1
L0072  mov      w27, #0x17
L0073  cmp      w23, w8
L0074  b.hs     L0125
L0075  ldr      x0, [x24, x23, lsl #3]
L0076  cbz      x0, L0126
L0077  mov      x1, xzr
L0078  bl       ext_00535
L0079  ldr      x8, [x22]
L0080  str      w0, [sp, #0x2c]
L0081  add      x1, sp, #0x2c
L0082  mov      x0, x8
L0083  bl       ext_00040
L0084  ldr      x8, [x22]
L0085  mov      x1, x0
L0086  add      x0, sp, #8
L0087  mov      x2, xzr
L0088  stp      x8, x26, [sp, #8]
L0089  str      w27, [sp, #0x18]
L0090  bl       ext_00536
L0091  tbz      w0, #0, L0110
L0092  ldr      w8, [x20, #0x18]
L0093  cmp      w23, w8
L0094  b.hs     L0125
L0095  ldr      x28, [x19]
L0096  cbz      x28, L0126
L0097  ldr      x21, [x24, x23, lsl #3]
L0098  cbz      x21, L0104
L0099  ldr      x8, [x28]
L0100  mov      x0, x21
L0101  ldr      x1, [x8, #0x40]
L0102  bl       ext_00019
L0103  cbz      x0, L0127
L0104  ldr      w8, [x28, #0x18]
L0105  cmp      w25, w8
L0106  b.hs     L0125
L0107  add      x8, x28, w25, sxtw #3
L0108  add      w25, w25, #1
L0109  str      x21, [x8, #0x20]
L0110  ldr      w8, [x20, #0x18]
L0111  add      x23, x23, #1
L0112  cmp      w23, w8
L0113  b.lt     L0073
L0114  mov      w0, #1
L0115  b        L0117
L0116  mov      w0, wzr
L0117  ldp      x19, x30, [sp, #0x70]
L0118  ldp      x21, x20, [sp, #0x60]
L0119  ldp      x23, x22, [sp, #0x50]
L0120  ldp      x25, x24, [sp, #0x40]
L0121  ldp      x27, x26, [sp, #0x30]
L0122  ldr      x28, [sp, #0x20]
L0123  add      sp, sp, #0x80
L0124  ret
L0125  bl       ext_00012
L0126  bl       ext_00011
L0127  bl       ext_00020
L0128  mov      x1, xzr
L0129  bl       ext_00021

; 102457  NetUtil::GetEndPoint(server, port)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x21, ext_00184
L0005  ldrb     w8, [x22, #0xb89]
L0006  ldr      x21, [x21, #0x5a0]
L0007  mov      w19, w1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00184
L0011  ldr      x0, [x0, #0x5a8]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0x5a0]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x22, #0xb89]
L0018  mov      x0, x20
L0019  mov      x1, xzr
L0020  bl       ext_00537
L0021  ldr      x8, [x21]
L0022  str      x0, [sp, #8]
L0023  mov      x20, x0
L0024  ldr      w9, [x8, #0xe0]
L0025  cbnz     w9, L0028
L0026  mov      x0, x8
L0027  bl       ext_00016
L0028  mov      x0, xzr
L0029  bl       ext_00538
L0030  tbz      w0, #0, L0035
L0031  add      x1, sp, #8
L0032  mov      x0, x20
L0033  bl       NetUtil::IsHaveIpV6Address
L0034  ldr      x20, [sp, #8]
L0035  cbz      x20, L0056
L0036  ldr      x8, [x20, #0x18]
L0037  cbz      x8, L0050
L0038  cbz      w8, L0057
L0039  adrp     x8, ext_00184
L0040  ldr      x8, [x8, #0x5a8]
L0041  ldr      x21, [x20, #0x20]
L0042  ldr      x0, [x8]
L0043  bl       ext_00004
L0044  mov      x1, x21
L0045  mov      w2, w19
L0046  mov      x3, xzr
L0047  mov      x20, x0
L0048  bl       ext_00539
L0049  b        L0051
L0050  mov      x20, xzr
L0051  mov      x0, x20
L0052  ldp      x19, x30, [sp, #0x20]
L0053  ldp      x21, x20, [sp, #0x10]
L0054  ldr      x22, [sp], #0x30
L0055  ret
L0056  bl       ext_00011
L0057  bl       ext_00012
