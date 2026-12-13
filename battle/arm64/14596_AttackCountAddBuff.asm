; 98531  AttackCountAddBuff::OnCreate()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xc6d]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0024
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0xb28]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00184
L0011  ldr      x0, [x0, #0x9c0]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0x9c8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x698]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00023
L0020  ldr      x0, [x0, #0x558]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x20, #0xc6d]
L0024  ldr      x8, [x19, #0x18]
L0025  cbz      x8, L0174
L0026  ldr      x21, [x8, #0x18]
L0027  cbz      x21, L0174
L0028  adrp     x20, ext_00001
L0029  ldr      x20, [x20, #0x698]
L0030  ldr      x0, [x20]
L0031  ldr      w8, [x0, #0xe0]
L0032  cbnz     w8, L0034
L0033  bl       ext_00016
L0034  ldr      w8, [x21, #0x18]
L0035  cbz      w8, L0175
L0036  add      x0, x21, #0x20
L0037  mov      x1, xzr
L0038  bl       FP::AsInt
L0039  ldr      x8, [x19, #0x18]
L0040  str      w0, [x19, #0x38]
L0041  cbz      x8, L0174
L0042  ldr      x8, [x8, #0x18]
L0043  cbz      x8, L0174
L0044  ldr      w9, [x8, #0x18]
L0045  cmp      w9, #1
L0046  b.ls     L0175
L0047  adrp     x21, ext_00023
L0048  ldr      x21, [x21, #0x558]
L0049  add      x0, x8, #0x28
L0050  mov      x1, xzr
L0051  bl       FP::AsInt
L0052  cmp      w0, #1
L0053  b.lt     L0076
L0054  mov      w1, w0
L0055  ldr      x0, [x19, #0x40]
L0056  cbz      x0, L0174
L0057  ldr      w10, [x0, #0x1c]
L0058  ldr      x8, [x0, #0x10]
L0059  ldr      x9, [x21]
L0060  add      w10, w10, #1
L0061  str      w10, [x0, #0x1c]
L0062  cbz      x8, L0174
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
L0077  cbz      x8, L0174
L0078  ldr      x22, [x8, #0x18]
L0079  cbz      x22, L0174
L0080  ldr      x0, [x20]
L0081  ldr      w8, [x0, #0xe0]
L0082  cbnz     w8, L0084
L0083  bl       ext_00016
L0084  ldr      w8, [x22, #0x18]
L0085  cmp      w8, #2
L0086  b.ls     L0175
L0087  add      x0, x22, #0x30
L0088  mov      x1, xzr
L0089  bl       FP::AsInt
L0090  cmp      w0, #1
L0091  b.lt     L0114
L0092  mov      w1, w0
L0093  ldr      x0, [x19, #0x40]
L0094  cbz      x0, L0174
L0095  ldr      w10, [x0, #0x1c]
L0096  ldr      x8, [x0, #0x10]
L0097  ldr      x9, [x21]
L0098  add      w10, w10, #1
L0099  str      w10, [x0, #0x1c]
L0100  cbz      x8, L0174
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
L0114  ldr      x8, [x19, #0x18]
L0115  cbz      x8, L0174
L0116  ldr      x21, [x8, #0x18]
L0117  cbz      x21, L0174
L0118  ldr      x0, [x20]
L0119  ldr      w8, [x0, #0xe0]
L0120  cbnz     w8, L0122
L0121  bl       ext_00016
L0122  ldr      w8, [x21, #0x18]
L0123  cmp      w8, #3
L0124  b.ls     L0175
L0125  add      x0, x21, #0x38
L0126  mov      x1, xzr
L0127  bl       FP::AsInt
L0128  str      w0, [x19, #0x48]
L0129  mov      x0, x19
L0130  bl       AttackCountAddBuff::OnHeroAttackSuccess
L0131  ldr      x8, [x19, #0x20]
L0132  cbz      x8, L0174
L0133  adrp     x22, ext_00023
L0134  ldr      x22, [x22, #0xb28]
L0135  adrp     x21, ext_00184
L0136  ldr      x20, [x8, #0x200]
L0137  ldr      x0, [x22]
L0138  ldr      x21, [x21, #0x9c8]
L0139  bl       ext_00004
L0140  ldr      x2, [x21]
L0141  mov      x1, x19
L0142  mov      x3, xzr
L0143  mov      x21, x0
L0144  bl       ext_00024
L0145  cbz      x20, L0174
L0146  ldr      x3, [x19, #0x20]
L0147  mov      w1, #0x10
L0148  mov      x0, x20
L0149  mov      x2, x21
L0150  mov      x4, xzr
L0151  bl       ActorEntityEventDispatcher::AddEventListener
L0152  ldr      x8, [x19, #0x20]
L0153  cbz      x8, L0174
L0154  ldr      x0, [x22]
L0155  adrp     x21, ext_00184
L0156  ldr      x20, [x8, #0x200]
L0157  ldr      x21, [x21, #0x9c0]
L0158  bl       ext_00004
L0159  ldr      x2, [x21]
L0160  mov      x1, x19
L0161  mov      x3, xzr
L0162  mov      x21, x0
L0163  bl       ext_00024
L0164  cbz      x20, L0174
L0165  ldr      x3, [x19, #0x20]
L0166  mov      x0, x20
L0167  mov      x2, x21
L0168  ldp      x19, x30, [sp, #0x20]
L0169  ldp      x21, x20, [sp, #0x10]
L0170  mov      w1, #0x1f
L0171  mov      x4, xzr
L0172  ldr      x22, [sp], #0x30
L0173  b        ActorEntityEventDispatcher::AddEventListener
L0174  bl       ext_00011
L0175  bl       ext_00012

; 98532  AttackCountAddBuff::OnActorReloadEnd()
L0000  b        AttackCountAddBuff::OnHeroAttackSuccess

; 98533  AttackCountAddBuff::OnHeroAttackSuccess()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xc6e]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xc38]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0x538]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00023
L0014  ldr      x0, [x0, #0x548]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0xc6e]
L0018  ldr      x0, [x19, #0x20]
L0019  cbz      x0, L0064
L0020  adrp     x8, ext_00001
L0021  ldr      x8, [x8, #0xc38]
L0022  ldr      x1, [x8]
L0023  bl       ext_00051
L0024  cbz      x0, L0065
L0025  ldr      x8, [x0, #0x20]
L0026  cbz      x8, L0064
L0027  ldr      w8, [x8, #0xac]
L0028  ldr      w9, [x19, #0x38]
L0029  ldr      w10, [x19, #0x48]
L0030  ldr      x0, [x19, #0x40]
L0031  sdiv     w8, w8, w9
L0032  cmp      w8, w10
L0033  csel     w20, w10, w8, gt
L0034  cbz      x0, L0064
L0035  adrp     x22, ext_00023
L0036  ldr      x22, [x22, #0x548]
L0037  mov      w21, wzr
L0038  ldr      w8, [x0, #0x18]
L0039  cmp      w21, w8
L0040  b.ge     L0065
L0041  ldr      x2, [x22]
L0042  mov      w1, w21
L0043  bl       ext_00193
L0044  ldr      x2, [x19, #0x20]
L0045  cbz      x2, L0064
L0046  mov      w1, w0
L0047  ldr      x0, [x2, #0xa0]
L0048  cmp      w20, #0
L0049  b.le     L0058
L0050  cbz      x0, L0064
L0051  mov      w3, wzr
L0052  mov      w4, w20
L0053  mov      w5, wzr
L0054  mov      w6, wzr
L0055  mov      x7, xzr
L0056  bl       BuffManger::AddBuff
L0057  b        L0061
L0058  cbz      x0, L0064
L0059  mov      x2, xzr
L0060  bl       BuffManger::RmvBuff
L0061  ldr      x0, [x19, #0x40]
L0062  add      w21, w21, #1
L0063  cbnz     x0, L0038
L0064  bl       ext_00011
L0065  ldp      x19, x30, [sp, #0x20]
L0066  ldp      x21, x20, [sp, #0x10]
L0067  ldr      x22, [sp], #0x30
L0068  ret

; 98534  AttackCountAddBuff::OnDestroy()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xc6f]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0xb28]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00184
L0011  ldr      x0, [x0, #0x9c0]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0x9c8]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0xc6f]
L0018  ldr      x8, [x19, #0x20]
L0019  cbz      x8, L0059
L0020  adrp     x22, ext_00023
L0021  ldr      x22, [x22, #0xb28]
L0022  adrp     x21, ext_00184
L0023  ldr      x20, [x8, #0x200]
L0024  ldr      x0, [x22]
L0025  ldr      x21, [x21, #0x9c8]
L0026  bl       ext_00004
L0027  ldr      x2, [x21]
L0028  mov      x1, x19
L0029  mov      x3, xzr
L0030  mov      x21, x0
L0031  bl       ext_00024
L0032  cbz      x20, L0059
L0033  mov      w1, #0x10
L0034  mov      x0, x20
L0035  mov      x2, x21
L0036  mov      x3, xzr
L0037  bl       ActorEntityEventDispatcher::RemoveEventListener
L0038  ldr      x8, [x19, #0x20]
L0039  cbz      x8, L0059
L0040  ldr      x0, [x22]
L0041  adrp     x21, ext_00184
L0042  ldr      x20, [x8, #0x200]
L0043  ldr      x21, [x21, #0x9c0]
L0044  bl       ext_00004
L0045  ldr      x2, [x21]
L0046  mov      x1, x19
L0047  mov      x3, xzr
L0048  mov      x21, x0
L0049  bl       ext_00024
L0050  cbz      x20, L0059
L0051  mov      x0, x20
L0052  mov      x2, x21
L0053  ldp      x19, x30, [sp, #0x20]
L0054  ldp      x21, x20, [sp, #0x10]
L0055  mov      w1, #0x1f
L0056  mov      x3, xzr
L0057  ldr      x22, [sp], #0x30
L0058  b        ActorEntityEventDispatcher::RemoveEventListener
L0059  bl       ext_00011

; 98535  AttackCountAddBuff::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00023
L0005  adrp     x20, ext_00194
L0006  ldrb     w8, [x21, #0xc70]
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
L0018  strb     w8, [x21, #0xc70]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x2, [x20]
L0022  mov      w1, #2
L0023  mov      x20, x0
L0024  bl       ext_00195
L0025  str      x20, [x19, #0x40]
L0026  mov      x0, x19
L0027  ldp      x19, x30, [sp, #0x20]
L0028  ldp      x21, x20, [sp, #0x10]
L0029  mov      x1, xzr
L0030  ldr      x22, [sp], #0x30
L0031  b        ext_00015
