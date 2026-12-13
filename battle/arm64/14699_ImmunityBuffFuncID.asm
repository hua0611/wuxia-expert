; 98960  ImmunityBuffFuncID::AddToList(immunityId)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xd7a]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0x558]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xd7a]
L0012  cmp      w19, #1
L0013  b.lt     L0032
L0014  ldr      x0, [x20, #0x38]
L0015  cbz      x0, L0042
L0016  adrp     x9, ext_00023
L0017  ldr      x9, [x9, #0x558]
L0018  ldr      w10, [x0, #0x1c]
L0019  ldr      x8, [x0, #0x10]
L0020  ldr      x9, [x9]
L0021  add      w10, w10, #1
L0022  str      w10, [x0, #0x1c]
L0023  cbz      x8, L0042
L0024  ldrsw    x10, [x0, #0x18]
L0025  ldr      w11, [x8, #0x18]
L0026  cmp      w10, w11
L0027  b.hs     L0035
L0028  add      w9, w10, #1
L0029  add      x8, x8, x10, lsl #2
L0030  str      w9, [x0, #0x18]
L0031  str      w19, [x8, #0x20]
L0032  ldp      x19, x30, [sp, #0x10]
L0033  ldp      x21, x20, [sp], #0x20
L0034  ret
L0035  ldr      x8, [x9, #0x20]
L0036  mov      w1, w19
L0037  ldp      x19, x30, [sp, #0x10]
L0038  ldr      x8, [x8, #0xc0]
L0039  ldr      x2, [x8, #0x70]
L0040  ldp      x21, x20, [sp], #0x20
L0041  b        ext_00088
L0042  bl       ext_00011

; 98961  ImmunityBuffFuncID::OnCreate()
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xd7b]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0032
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0x58]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x538]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00242
L0016  ldr      x0, [x0, #0x900]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00023
L0019  ldr      x0, [x0, #0xea8]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0x698]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00023
L0025  ldr      x0, [x0, #0x538]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00023
L0028  ldr      x0, [x0, #0x548]
L0029  bl       ext_00002
L0030  mov      w8, #1
L0031  strb     w8, [x20, #0xd7b]
L0032  ldr      x8, [x19, #0x18]
L0033  cbz      x8, L0106
L0034  ldr      x20, [x8, #0x18]
L0035  cbz      x20, L0106
L0036  adrp     x8, ext_00001
L0037  ldr      x8, [x8, #0x698]
L0038  ldr      x0, [x8]
L0039  ldr      w8, [x0, #0xe0]
L0040  cbnz     w8, L0042
L0041  bl       ext_00016
L0042  ldr      w8, [x20, #0x18]
L0043  cbz      w8, L0113
L0044  add      x0, x20, #0x20
L0045  mov      x1, xzr
L0046  bl       FP::AsInt
L0047  mov      w1, w0
L0048  mov      x0, x19
L0049  bl       ImmunityBuffFuncID::AddToList
L0050  mov      x0, x19
L0051  bl       ImmunityBuffFuncID::RemoveDebuff
L0052  ldr      x0, [x19, #0x38]
L0053  cbz      x0, L0106
L0054  adrp     x23, ext_00023
L0055  adrp     x24, ext_00001
L0056  adrp     x25, ext_00242
L0057  adrp     x26, ext_00023
L0058  adrp     x27, ext_00241
L0059  ldr      x23, [x23, #0x548]
L0060  ldr      x24, [x24, #0x538]
L0061  ldr      x25, [x25, #0x900]
L0062  ldr      x26, [x26, #0xea8]
L0063  ldr      x27, [x27, #0x58]
L0064  mov      w20, wzr
L0065  ldr      w8, [x0, #0x18]
L0066  cmp      w20, w8
L0067  b.ge     L0107
L0068  ldr      x2, [x23]
L0069  mov      w1, w20
L0070  bl       ext_00193
L0071  ldr      x8, [x19, #0x20]
L0072  cbz      x8, L0106
L0073  ldr      x8, [x8, #0xa0]
L0074  cbz      x8, L0106
L0075  mov      w21, w0
L0076  ldr      x0, [x8, #0x90]
L0077  cbz      x0, L0106
L0078  ldr      x2, [x24]
L0079  mov      w1, w21
L0080  bl       ext_00243
L0081  ldr      x8, [x19, #0x20]
L0082  cbz      x8, L0106
L0083  ldr      x8, [x8, #0xa0]
L0084  cbz      x8, L0106
L0085  ldr      x22, [x8, #0x90]
L0086  cbz      x22, L0106
L0087  tbz      w0, #0, L0098
L0088  ldr      x2, [x25]
L0089  mov      x0, x22
L0090  mov      w1, w21
L0091  bl       ext_00244
L0092  ldr      x3, [x26]
L0093  add      w2, w0, #1
L0094  mov      x0, x22
L0095  mov      w1, w21
L0096  bl       ext_00245
L0097  b        L0103
L0098  ldr      x3, [x27]
L0099  mov      w2, #1
L0100  mov      x0, x22
L0101  mov      w1, w21
L0102  bl       ext_00246
L0103  ldr      x0, [x19, #0x38]
L0104  add      w20, w20, #1
L0105  cbnz     x0, L0065
L0106  bl       ext_00011
L0107  ldp      x19, x30, [sp, #0x40]
L0108  ldp      x21, x20, [sp, #0x30]
L0109  ldp      x23, x22, [sp, #0x20]
L0110  ldp      x25, x24, [sp, #0x10]
L0111  ldp      x27, x26, [sp], #0x50
L0112  ret
L0113  bl       ext_00012

; 98962  ImmunityBuffFuncID::OnDestroy()
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xd7c]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0026
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x538]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00242
L0013  ldr      x0, [x0, #0x900]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00023
L0016  ldr      x0, [x0, #0xea8]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00023
L0019  ldr      x0, [x0, #0x538]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00023
L0022  ldr      x0, [x0, #0x548]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x20, #0xd7c]
L0026  ldr      x0, [x19, #0x38]
L0027  cbz      x0, L0083
L0028  adrp     x23, ext_00023
L0029  adrp     x24, ext_00001
L0030  adrp     x25, ext_00242
L0031  adrp     x26, ext_00023
L0032  ldr      x23, [x23, #0x548]
L0033  ldr      x24, [x24, #0x538]
L0034  ldr      x25, [x25, #0x900]
L0035  ldr      x26, [x26, #0xea8]
L0036  mov      w20, wzr
L0037  ldr      w8, [x0, #0x18]
L0038  cmp      w20, w8
L0039  b.ge     L0084
L0040  ldr      x2, [x23]
L0041  mov      w1, w20
L0042  bl       ext_00193
L0043  ldr      x8, [x19, #0x20]
L0044  cbz      x8, L0083
L0045  ldr      x8, [x8, #0xa0]
L0046  cbz      x8, L0083
L0047  mov      w21, w0
L0048  ldr      x0, [x8, #0x90]
L0049  cbz      x0, L0083
L0050  ldr      x2, [x24]
L0051  mov      w1, w21
L0052  bl       ext_00243
L0053  tbz      w0, #0, L0080
L0054  ldr      x8, [x19, #0x20]
L0055  cbz      x8, L0083
L0056  ldr      x8, [x8, #0xa0]
L0057  cbz      x8, L0083
L0058  ldr      x0, [x8, #0x90]
L0059  cbz      x0, L0083
L0060  ldr      x2, [x25]
L0061  mov      w1, w21
L0062  bl       ext_00244
L0063  cmp      w0, #1
L0064  b.lt     L0080
L0065  ldr      x8, [x19, #0x20]
L0066  cbz      x8, L0083
L0067  ldr      x8, [x8, #0xa0]
L0068  cbz      x8, L0083
L0069  ldr      x22, [x8, #0x90]
L0070  cbz      x22, L0083
L0071  ldr      x2, [x25]
L0072  mov      x0, x22
L0073  mov      w1, w21
L0074  bl       ext_00244
L0075  ldr      x3, [x26]
L0076  sub      w2, w0, #1
L0077  mov      x0, x22
L0078  mov      w1, w21
L0079  bl       ext_00245
L0080  ldr      x0, [x19, #0x38]
L0081  add      w20, w20, #1
L0082  cbnz     x0, L0037
L0083  bl       ext_00011
L0084  ldp      x19, x30, [sp, #0x40]
L0085  ldp      x21, x20, [sp, #0x30]
L0086  ldp      x23, x22, [sp, #0x20]
L0087  ldp      x25, x24, [sp, #0x10]
L0088  ldr      x26, [sp], #0x50
L0089  ret

; 98963  ImmunityBuffFuncID::RemoveDebuff()
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x20, ext_00000
L0007  ldrb     w8, [x20, #0xd7d]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0033
L0010  adrp     x0, ext_00241
L0011  ldr      x0, [x0, #8]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00023
L0014  ldr      x0, [x0, #0x538]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00023
L0017  ldr      x0, [x0, #0x548]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00241
L0020  ldr      x0, [x0, #0x10]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00017
L0023  ldr      x0, [x0, #0x958]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00017
L0026  ldr      x0, [x0, #0x980]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00017
L0029  ldr      x0, [x0, #0x960]
L0030  bl       ext_00002
L0031  mov      w8, #1
L0032  strb     w8, [x20, #0xd7d]
L0033  ldr      x8, [x19, #0x20]
L0034  cbz      x8, L0110
L0035  ldr      x8, [x8, #0xa0]
L0036  cbz      x8, L0110
L0037  ldr      x20, [x8, #0x28]
L0038  cbz      x20, L0110
L0039  ldr      w8, [x20, #0x18]
L0040  subs     w21, w8, #1
L0041  b.mi     L0103
L0042  adrp     x25, ext_00241
L0043  adrp     x26, ext_00023
L0044  adrp     x27, ext_00017
L0045  ldr      x8, [x19, #0x38]
L0046  ldr      x25, [x25, #0x10]
L0047  ldr      x26, [x26, #0x548]
L0048  ldr      x27, [x27, #0x980]
L0049  mov      x24, xzr
L0050  cbz      x8, L0110
L0051  mov      w22, wzr
L0052  ldr      w9, [x8, #0x18]
L0053  cmp      w22, w9
L0054  b.ge     L0101
L0055  ldr      x2, [x25]
L0056  mov      x0, x20
L0057  mov      w1, w21
L0058  bl       ext_00039
L0059  cbz      x0, L0110
L0060  ldr      x8, [x0, #0x38]
L0061  cmp      x8, #0
L0062  csel     x24, x24, x8, eq
L0063  cbz      x8, L0074
L0064  cbz      x24, L0110
L0065  ldr      x8, [x24, #0x40]
L0066  cbz      x8, L0110
L0067  ldr      w1, [x8, #0x10]
L0068  ldr      x2, [x27]
L0069  add      x0, sp, #8
L0070  str      xzr, [sp, #8]
L0071  bl       ext_00227
L0072  ldr      x23, [sp, #8]
L0073  b        L0075
L0074  mov      x23, xzr
L0075  ldr      x0, [x19, #0x38]
L0076  cbz      x0, L0110
L0077  ldr      x2, [x26]
L0078  mov      w1, w22
L0079  and      w28, w23, #0xff
L0080  bl       ext_00193
L0081  cbz      w28, L0097
L0082  lsr      x8, x23, #0x20
L0083  cmp      w0, w8
L0084  b.ne     L0097
L0085  ldr      x8, [x19, #0x20]
L0086  cbz      x8, L0110
L0087  ldr      x2, [x25]
L0088  ldr      x23, [x8, #0xa0]
L0089  mov      x0, x20
L0090  mov      w1, w21
L0091  bl       ext_00039
L0092  cbz      x0, L0110
L0093  cbz      x23, L0110
L0094  ldr      w1, [x0, #0x14]
L0095  mov      x0, x23
L0096  bl       BuffManger::RmvBuff
L0097  ldr      x8, [x19, #0x38]
L0098  add      w22, w22, #1
L0099  cbnz     x8, L0052
L0100  b        L0110
L0101  subs     w21, w21, #1
L0102  b.pl     L0050
L0103  ldp      x19, x30, [sp, #0x50]
L0104  ldp      x21, x20, [sp, #0x40]
L0105  ldp      x23, x22, [sp, #0x30]
L0106  ldp      x25, x24, [sp, #0x20]
L0107  ldp      x27, x26, [sp, #0x10]
L0108  ldr      x28, [sp], #0x60
L0109  ret
L0110  bl       ext_00011

; 98964  ImmunityBuffFuncID::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00023
L0005  adrp     x20, ext_00194
L0006  ldrb     w8, [x21, #0xd7e]
L0007  ldr      x22, [x22, #0x580]
L0008  ldr      x20, [x20, #0x1a0]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00194
L0012  ldr      x0, [x0, #0x1a0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00023
L0015  ldr      x0, [x0, #0x580]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xd7e]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x2, [x20]
L0022  mov      w1, #1
L0023  mov      x20, x0
L0024  bl       ext_00195
L0025  str      x20, [x19, #0x38]
L0026  mov      x0, x19
L0027  ldp      x19, x30, [sp, #0x20]
L0028  ldp      x21, x20, [sp, #0x10]
L0029  mov      x1, xzr
L0030  ldr      x22, [sp], #0x30
L0031  b        BuffBaseFunc::.ctor
