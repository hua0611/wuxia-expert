; 98934  BuffImmunityDesignationStatus::AddToList(immunityId)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xd68]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0x558]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xd68]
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

; 98935  BuffImmunityDesignationStatus::OnCreate()
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xd69]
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
L0031  strb     w8, [x20, #0xd69]
L0032  ldr      x8, [x19, #0x18]
L0033  cbz      x8, L0171
L0034  ldr      x20, [x8, #0x18]
L0035  cbz      x20, L0171
L0036  adrp     x8, ext_00001
L0037  ldr      x8, [x8, #0x698]
L0038  ldr      x0, [x8]
L0039  ldr      w8, [x0, #0xe0]
L0040  cbnz     w8, L0042
L0041  bl       ext_00016
L0042  ldr      w8, [x20, #0x18]
L0043  cbz      w8, L0178
L0044  add      x0, x20, #0x20
L0045  mov      x1, xzr
L0046  bl       FP::AsInt
L0047  mov      w1, w0
L0048  mov      x0, x19
L0049  bl       BuffImmunityDesignationStatus::AddToList
L0050  ldr      x8, [x19, #0x18]
L0051  cbz      x8, L0171
L0052  ldr      x8, [x8, #0x18]
L0053  cbz      x8, L0171
L0054  ldr      w9, [x8, #0x18]
L0055  cmp      w9, #1
L0056  b.ls     L0178
L0057  add      x0, x8, #0x28
L0058  mov      x1, xzr
L0059  bl       FP::AsInt
L0060  mov      w1, w0
L0061  mov      x0, x19
L0062  bl       BuffImmunityDesignationStatus::AddToList
L0063  ldr      x8, [x19, #0x18]
L0064  cbz      x8, L0171
L0065  ldr      x8, [x8, #0x18]
L0066  cbz      x8, L0171
L0067  ldr      w9, [x8, #0x18]
L0068  cmp      w9, #2
L0069  b.ls     L0178
L0070  add      x0, x8, #0x30
L0071  mov      x1, xzr
L0072  bl       FP::AsInt
L0073  mov      w1, w0
L0074  mov      x0, x19
L0075  bl       BuffImmunityDesignationStatus::AddToList
L0076  ldr      x8, [x19, #0x18]
L0077  cbz      x8, L0171
L0078  ldr      x8, [x8, #0x18]
L0079  cbz      x8, L0171
L0080  ldr      w9, [x8, #0x18]
L0081  cmp      w9, #3
L0082  b.ls     L0178
L0083  add      x0, x8, #0x38
L0084  mov      x1, xzr
L0085  bl       FP::AsInt
L0086  mov      w1, w0
L0087  mov      x0, x19
L0088  bl       BuffImmunityDesignationStatus::AddToList
L0089  ldr      x8, [x19, #0x18]
L0090  cbz      x8, L0171
L0091  ldr      x8, [x8, #0x18]
L0092  cbz      x8, L0171
L0093  ldr      w9, [x8, #0x18]
L0094  cmp      w9, #4
L0095  b.ls     L0178
L0096  add      x0, x8, #0x40
L0097  mov      x1, xzr
L0098  bl       FP::AsInt
L0099  mov      w1, w0
L0100  mov      x0, x19
L0101  bl       BuffImmunityDesignationStatus::AddToList
L0102  ldr      x8, [x19, #0x18]
L0103  cbz      x8, L0171
L0104  ldr      x8, [x8, #0x18]
L0105  cbz      x8, L0171
L0106  ldr      w9, [x8, #0x18]
L0107  cmp      w9, #5
L0108  b.ls     L0178
L0109  add      x0, x8, #0x48
L0110  mov      x1, xzr
L0111  bl       FP::AsInt
L0112  mov      w1, w0
L0113  mov      x0, x19
L0114  bl       BuffImmunityDesignationStatus::AddToList
L0115  mov      x0, x19
L0116  bl       BuffImmunityDesignationStatus::RemoveDebuff
L0117  ldr      x0, [x19, #0x38]
L0118  cbz      x0, L0171
L0119  adrp     x23, ext_00023
L0120  adrp     x24, ext_00001
L0121  adrp     x25, ext_00242
L0122  adrp     x26, ext_00023
L0123  adrp     x27, ext_00241
L0124  ldr      x23, [x23, #0x548]
L0125  ldr      x24, [x24, #0x538]
L0126  ldr      x25, [x25, #0x900]
L0127  ldr      x26, [x26, #0xea8]
L0128  ldr      x27, [x27, #0x58]
L0129  mov      w20, wzr
L0130  ldr      w8, [x0, #0x18]
L0131  cmp      w20, w8
L0132  b.ge     L0172
L0133  ldr      x2, [x23]
L0134  mov      w1, w20
L0135  bl       ext_00193
L0136  ldr      x8, [x19, #0x20]
L0137  cbz      x8, L0171
L0138  ldr      x8, [x8, #0xa0]
L0139  cbz      x8, L0171
L0140  mov      w21, w0
L0141  ldr      x0, [x8, #0x88]
L0142  cbz      x0, L0171
L0143  ldr      x2, [x24]
L0144  mov      w1, w21
L0145  bl       ext_00243
L0146  ldr      x8, [x19, #0x20]
L0147  cbz      x8, L0171
L0148  ldr      x8, [x8, #0xa0]
L0149  cbz      x8, L0171
L0150  ldr      x22, [x8, #0x88]
L0151  cbz      x22, L0171
L0152  tbz      w0, #0, L0163
L0153  ldr      x2, [x25]
L0154  mov      x0, x22
L0155  mov      w1, w21
L0156  bl       ext_00244
L0157  ldr      x3, [x26]
L0158  add      w2, w0, #1
L0159  mov      x0, x22
L0160  mov      w1, w21
L0161  bl       ext_00245
L0162  b        L0168
L0163  ldr      x3, [x27]
L0164  mov      w2, #1
L0165  mov      x0, x22
L0166  mov      w1, w21
L0167  bl       ext_00246
L0168  ldr      x0, [x19, #0x38]
L0169  add      w20, w20, #1
L0170  cbnz     x0, L0130
L0171  bl       ext_00011
L0172  ldp      x19, x30, [sp, #0x40]
L0173  ldp      x21, x20, [sp, #0x30]
L0174  ldp      x23, x22, [sp, #0x20]
L0175  ldp      x25, x24, [sp, #0x10]
L0176  ldp      x27, x26, [sp], #0x50
L0177  ret
L0178  bl       ext_00012

; 98936  BuffImmunityDesignationStatus::OnDestroy()
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xd6a]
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
L0025  strb     w8, [x20, #0xd6a]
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
L0048  ldr      x0, [x8, #0x88]
L0049  cbz      x0, L0083
L0050  ldr      x2, [x24]
L0051  mov      w1, w21
L0052  bl       ext_00243
L0053  tbz      w0, #0, L0080
L0054  ldr      x8, [x19, #0x20]
L0055  cbz      x8, L0083
L0056  ldr      x8, [x8, #0xa0]
L0057  cbz      x8, L0083
L0058  ldr      x0, [x8, #0x88]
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
L0069  ldr      x22, [x8, #0x88]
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

; 98937  BuffImmunityDesignationStatus::RemoveDebuff()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xd6b]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0028
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #0x60]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x68]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00023
L0018  ldr      x0, [x0, #0x538]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00023
L0021  ldr      x0, [x0, #0x548]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00241
L0024  ldr      x0, [x0, #0x10]
L0025  bl       ext_00002
L0026  mov      w8, #1
L0027  strb     w8, [x20, #0xd6b]
L0028  ldr      x8, [x19, #0x20]
L0029  cbz      x8, L0097
L0030  ldr      x8, [x8, #0xa0]
L0031  cbz      x8, L0097
L0032  ldr      x0, [x8, #0x20]
L0033  cbz      x0, L0097
L0034  adrp     x8, ext_00241
L0035  ldr      x8, [x8, #0x60]
L0036  adrp     x20, ext_00241
L0037  ldr      x1, [x8]
L0038  ldr      x20, [x20, #0x68]
L0039  bl       ext_00247
L0040  ldr      x1, [x20]
L0041  bl       ext_00248
L0042  cbz      x0, L0097
L0043  ldr      w8, [x0, #0x18]
L0044  mov      x20, x0
L0045  cmp      w8, #1
L0046  b.lt     L0092
L0047  adrp     x24, ext_00241
L0048  adrp     x25, ext_00023
L0049  ldr      x24, [x24, #0x10]
L0050  ldr      x25, [x25, #0x548]
L0051  mov      w21, wzr
L0052  ldr      x8, [x19, #0x38]
L0053  cbz      x8, L0097
L0054  mov      w22, wzr
L0055  ldr      w8, [x8, #0x18]
L0056  cmp      w22, w8
L0057  b.ge     L0088
L0058  ldr      x2, [x24]
L0059  mov      x0, x20
L0060  mov      w1, w21
L0061  bl       ext_00039
L0062  cbz      x0, L0097
L0063  ldr      x8, [x19, #0x38]
L0064  cbz      x8, L0097
L0065  ldr      x2, [x25]
L0066  ldr      w23, [x0, #0x40]
L0067  mov      x0, x8
L0068  mov      w1, w22
L0069  bl       ext_00193
L0070  cmp      x23, w0, sxtw
L0071  b.ne     L0084
L0072  ldr      x8, [x19, #0x20]
L0073  cbz      x8, L0097
L0074  ldr      x2, [x24]
L0075  ldr      x23, [x8, #0xa0]
L0076  mov      x0, x20
L0077  mov      w1, w21
L0078  bl       ext_00039
L0079  cbz      x0, L0097
L0080  cbz      x23, L0097
L0081  ldr      w1, [x0, #0x14]
L0082  mov      x0, x23
L0083  bl       BuffManger::RmvBuff
L0084  ldr      x8, [x19, #0x38]
L0085  add      w22, w22, #1
L0086  cbnz     x8, L0055
L0087  b        L0097
L0088  ldr      w8, [x20, #0x18]
L0089  add      w21, w21, #1
L0090  cmp      w21, w8
L0091  b.lt     L0052
L0092  ldp      x19, x30, [sp, #0x30]
L0093  ldp      x21, x20, [sp, #0x20]
L0094  ldp      x23, x22, [sp, #0x10]
L0095  ldp      x25, x24, [sp], #0x40
L0096  ret
L0097  bl       ext_00011

; 98938  BuffImmunityDesignationStatus::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00023
L0005  adrp     x20, ext_00194
L0006  ldrb     w8, [x21, #0xd6c]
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
L0018  strb     w8, [x21, #0xd6c]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x2, [x20]
L0022  mov      w1, #2
L0023  mov      x20, x0
L0024  bl       ext_00195
L0025  str      x20, [x19, #0x38]
L0026  mov      x0, x19
L0027  ldp      x19, x30, [sp, #0x20]
L0028  ldp      x21, x20, [sp, #0x10]
L0029  mov      x1, xzr
L0030  ldr      x22, [sp], #0x30
L0031  b        BuffBaseFunc::.ctor
