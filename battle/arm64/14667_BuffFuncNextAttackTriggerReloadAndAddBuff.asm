; 98853  BuffFuncNextAttackTriggerReloadAndAddBuff::OnCreate()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xd2b]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0021
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0xb28]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00184
L0011  ldr      x0, [x0, #0xf80]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00023
L0017  ldr      x0, [x0, #0x558]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0xd2b]
L0021  ldr      x8, [x19, #0x18]
L0022  cbz      x8, L0139
L0023  ldr      x22, [x8, #0x18]
L0024  cbz      x22, L0139
L0025  adrp     x20, ext_00001
L0026  ldr      x20, [x20, #0x698]
L0027  ldr      x0, [x20]
L0028  ldr      w8, [x0, #0xe0]
L0029  cbnz     w8, L0031
L0030  bl       ext_00016
L0031  ldr      w8, [x22, #0x18]
L0032  cbz      w8, L0140
L0033  adrp     x21, ext_00023
L0034  ldr      x21, [x21, #0x558]
L0035  add      x0, x22, #0x20
L0036  mov      x1, xzr
L0037  bl       FP::AsInt
L0038  cmp      w0, #1
L0039  b.lt     L0062
L0040  mov      w1, w0
L0041  ldr      x0, [x19, #0x38]
L0042  cbz      x0, L0139
L0043  ldr      w10, [x0, #0x1c]
L0044  ldr      x8, [x0, #0x10]
L0045  ldr      x9, [x21]
L0046  add      w10, w10, #1
L0047  str      w10, [x0, #0x1c]
L0048  cbz      x8, L0139
L0049  ldrsw    x10, [x0, #0x18]
L0050  ldr      w11, [x8, #0x18]
L0051  cmp      w10, w11
L0052  b.hs     L0058
L0053  add      w9, w10, #1
L0054  add      x8, x8, x10, lsl #2
L0055  str      w9, [x0, #0x18]
L0056  str      w1, [x8, #0x20]
L0057  b        L0062
L0058  ldr      x8, [x9, #0x20]
L0059  ldr      x8, [x8, #0xc0]
L0060  ldr      x2, [x8, #0x70]
L0061  bl       ext_00088
L0062  ldr      x8, [x19, #0x18]
L0063  cbz      x8, L0139
L0064  ldr      x22, [x8, #0x18]
L0065  cbz      x22, L0139
L0066  ldr      x0, [x20]
L0067  ldr      w8, [x0, #0xe0]
L0068  cbnz     w8, L0070
L0069  bl       ext_00016
L0070  ldr      w8, [x22, #0x18]
L0071  cmp      w8, #1
L0072  b.ls     L0140
L0073  add      x0, x22, #0x28
L0074  mov      x1, xzr
L0075  bl       FP::AsInt
L0076  cmp      w0, #1
L0077  b.lt     L0100
L0078  mov      w1, w0
L0079  ldr      x0, [x19, #0x38]
L0080  cbz      x0, L0139
L0081  ldr      w10, [x0, #0x1c]
L0082  ldr      x8, [x0, #0x10]
L0083  ldr      x9, [x21]
L0084  add      w10, w10, #1
L0085  str      w10, [x0, #0x1c]
L0086  cbz      x8, L0139
L0087  ldrsw    x10, [x0, #0x18]
L0088  ldr      w11, [x8, #0x18]
L0089  cmp      w10, w11
L0090  b.hs     L0096
L0091  add      w9, w10, #1
L0092  add      x8, x8, x10, lsl #2
L0093  str      w9, [x0, #0x18]
L0094  str      w1, [x8, #0x20]
L0095  b        L0100
L0096  ldr      x8, [x9, #0x20]
L0097  ldr      x8, [x8, #0xc0]
L0098  ldr      x2, [x8, #0x70]
L0099  bl       ext_00088
L0100  ldr      x8, [x19, #0x18]
L0101  cbz      x8, L0139
L0102  ldr      x21, [x8, #0x18]
L0103  cbz      x21, L0139
L0104  ldr      x0, [x20]
L0105  ldr      w8, [x0, #0xe0]
L0106  cbnz     w8, L0108
L0107  bl       ext_00016
L0108  ldr      w8, [x21, #0x18]
L0109  cmp      w8, #2
L0110  b.ls     L0140
L0111  add      x0, x21, #0x30
L0112  mov      x1, xzr
L0113  bl       FP::AsInt
L0114  ldr      x8, [x19, #0x20]
L0115  str      w0, [x19, #0x40]
L0116  cbz      x8, L0139
L0117  adrp     x9, ext_00023
L0118  ldr      x9, [x9, #0xb28]
L0119  adrp     x21, ext_00184
L0120  ldr      x20, [x8, #0x200]
L0121  ldr      x0, [x9]
L0122  ldr      x21, [x21, #0xf80]
L0123  bl       ext_00004
L0124  ldr      x2, [x21]
L0125  mov      x1, x19
L0126  mov      x3, xzr
L0127  mov      x21, x0
L0128  bl       ext_00024
L0129  cbz      x20, L0139
L0130  ldr      x3, [x19, #0x20]
L0131  mov      x0, x20
L0132  mov      x2, x21
L0133  ldp      x19, x30, [sp, #0x20]
L0134  ldp      x21, x20, [sp, #0x10]
L0135  mov      w1, #0x10
L0136  mov      x4, xzr
L0137  ldr      x22, [sp], #0x30
L0138  b        ActorEntityEventDispatcher::AddEventListener
L0139  bl       ext_00011
L0140  bl       ext_00012

; 98854  BuffFuncNextAttackTriggerReloadAndAddBuff::OnHeroAttackSuccess()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xd2c]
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
L0017  strb     w8, [x20, #0xd2c]
L0018  ldr      x0, [x19, #0x20]
L0019  cbz      x0, L0079
L0020  adrp     x8, ext_00001
L0021  ldr      x8, [x8, #0xc38]
L0022  ldr      x1, [x8]
L0023  bl       ext_00051
L0024  cbz      x0, L0075
L0025  ldr      x8, [x0, #0x20]
L0026  mov      x20, x0
L0027  cbz      x8, L0079
L0028  ldr      w8, [x8, #0xac]
L0029  ldr      w9, [x19, #0x40]
L0030  ldr      x0, [x19, #0x38]
L0031  cmp      w8, w9
L0032  csel     w21, w9, w8, gt
L0033  cbz      x0, L0079
L0034  adrp     x23, ext_00023
L0035  ldr      x23, [x23, #0x548]
L0036  mov      w22, wzr
L0037  ldr      w8, [x0, #0x18]
L0038  cmp      w22, w8
L0039  b.ge     L0058
L0040  ldr      x2, [x23]
L0041  mov      w1, w22
L0042  bl       ext_00193
L0043  ldr      x2, [x19, #0x20]
L0044  cbz      x2, L0079
L0045  mov      w1, w0
L0046  ldr      x0, [x2, #0xa0]
L0047  cbz      x0, L0079
L0048  mov      w3, wzr
L0049  mov      w4, w21
L0050  mov      w5, w21
L0051  mov      w6, wzr
L0052  mov      x7, xzr
L0053  bl       BuffManger::AddBuff
L0054  ldr      x0, [x19, #0x38]
L0055  add      w22, w22, #1
L0056  cbnz     x0, L0037
L0057  b        L0079
L0058  ldr      x0, [x20, #0x20]
L0059  cbz      x0, L0079
L0060  mov      w1, wzr
L0061  mov      x2, xzr
L0062  bl       HeroSkill::set_MagazinesNum
L0063  ldr      x9, [x19, #0x20]
L0064  cbz      x9, L0079
L0065  ldr      x8, [x19, #0x10]
L0066  cbz      x8, L0079
L0067  ldr      x0, [x9, #0xa0]
L0068  cbz      x0, L0079
L0069  ldr      w1, [x8, #0x14]
L0070  ldp      x19, x30, [sp, #0x20]
L0071  ldp      x21, x20, [sp, #0x10]
L0072  mov      x2, xzr
L0073  ldp      x23, x22, [sp], #0x30
L0074  b        BuffManger::RmvBuff
L0075  ldp      x19, x30, [sp, #0x20]
L0076  ldp      x21, x20, [sp, #0x10]
L0077  ldp      x23, x22, [sp], #0x30
L0078  ret
L0079  bl       ext_00011

; 98855  BuffFuncNextAttackTriggerReloadAndAddBuff::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd2d]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00023
L0007  ldr      x0, [x0, #0xb28]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xf80]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xd2d]
L0014  ldr      x8, [x19, #0x20]
L0015  cbz      x8, L0036
L0016  adrp     x9, ext_00023
L0017  ldr      x9, [x9, #0xb28]
L0018  adrp     x21, ext_00184
L0019  ldr      x20, [x8, #0x200]
L0020  ldr      x0, [x9]
L0021  ldr      x21, [x21, #0xf80]
L0022  bl       ext_00004
L0023  ldr      x2, [x21]
L0024  mov      x1, x19
L0025  mov      x3, xzr
L0026  mov      x21, x0
L0027  bl       ext_00024
L0028  cbz      x20, L0036
L0029  ldp      x19, x30, [sp, #0x10]
L0030  mov      w1, #0x10
L0031  mov      x0, x20
L0032  mov      x2, x21
L0033  mov      x3, xzr
L0034  ldp      x21, x20, [sp], #0x20
L0035  b        ActorEntityEventDispatcher::RemoveEventListener
L0036  bl       ext_00011

; 98856  BuffFuncNextAttackTriggerReloadAndAddBuff::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00023
L0005  adrp     x20, ext_00194
L0006  ldrb     w8, [x21, #0xd2e]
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
L0018  strb     w8, [x21, #0xd2e]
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
