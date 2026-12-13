; 99011  TargetActorLevelTriggerAddBuff::OnCreate()
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xda1]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x980]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00023
L0016  ldr      x0, [x0, #0x558]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00241
L0019  ldr      x0, [x0, #0x188]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x20, #0xda1]
L0023  ldr      x8, [x19, #0x18]
L0024  cbz      x8, L0113
L0025  ldr      x24, [x8, #0x18]
L0026  cbz      x24, L0113
L0027  adrp     x20, ext_00001
L0028  ldr      x20, [x20, #0x698]
L0029  ldr      x0, [x20]
L0030  ldr      w8, [x0, #0xe0]
L0031  cbnz     w8, L0033
L0032  bl       ext_00016
L0033  ldr      w8, [x24, #0x18]
L0034  cbz      w8, L0114
L0035  adrp     x23, ext_00023
L0036  adrp     x22, ext_00001
L0037  adrp     x21, ext_00241
L0038  ldr      x23, [x23, #0x558]
L0039  ldr      x22, [x22, #0x980]
L0040  ldr      x21, [x21, #0x188]
L0041  add      x0, x24, #0x20
L0042  mov      x1, xzr
L0043  bl       FP::AsInt
L0044  mov      w24, #1
L0045  mov      w25, #0x28
L0046  str      w0, [x19, #0x38]
L0047  ldr      x8, [x19, #0x18]
L0048  cbz      x8, L0113
L0049  ldr      x26, [x8, #0x18]
L0050  cbz      x26, L0113
L0051  ldr      x0, [x20]
L0052  ldr      w8, [x0, #0xe0]
L0053  cbnz     w8, L0055
L0054  bl       ext_00016
L0055  ldr      w8, [x26, #0x18]
L0056  cmp      x24, x8
L0057  b.hs     L0114
L0058  add      x0, x26, x25
L0059  mov      x1, xzr
L0060  bl       FP::AsInt
L0061  cmp      w0, #1
L0062  b.lt     L0085
L0063  mov      w1, w0
L0064  ldr      x0, [x19, #0x40]
L0065  cbz      x0, L0113
L0066  ldr      w10, [x0, #0x1c]
L0067  ldr      x8, [x0, #0x10]
L0068  ldr      x9, [x23]
L0069  add      w10, w10, #1
L0070  str      w10, [x0, #0x1c]
L0071  cbz      x8, L0113
L0072  ldrsw    x10, [x0, #0x18]
L0073  ldr      w11, [x8, #0x18]
L0074  cmp      w10, w11
L0075  b.hs     L0081
L0076  add      w9, w10, #1
L0077  add      x8, x8, x10, lsl #2
L0078  str      w9, [x0, #0x18]
L0079  str      w1, [x8, #0x20]
L0080  b        L0085
L0081  ldr      x8, [x9, #0x20]
L0082  ldr      x8, [x8, #0xc0]
L0083  ldr      x2, [x8, #0x70]
L0084  bl       ext_00088
L0085  add      x24, x24, #1
L0086  cmp      x24, #5
L0087  add      x25, x25, #8
L0088  b.ne     L0047
L0089  ldr      x8, [x19, #0x20]
L0090  cbz      x8, L0113
L0091  ldr      x8, [x8, #0x90]
L0092  cbz      x8, L0113
L0093  ldr      x0, [x22]
L0094  ldr      x20, [x8, #0x90]
L0095  bl       ext_00004
L0096  ldr      x2, [x21]
L0097  mov      x1, x19
L0098  mov      x3, xzr
L0099  mov      x21, x0
L0100  bl       ext_00028
L0101  cbz      x20, L0113
L0102  mov      x0, x20
L0103  mov      x1, x21
L0104  mov      x2, xzr
L0105  bl       BattleGlobalEvent::AddUpLevelEventListener
L0106  mov      x0, x19
L0107  ldp      x19, x30, [sp, #0x40]
L0108  ldp      x21, x20, [sp, #0x30]
L0109  ldp      x23, x22, [sp, #0x20]
L0110  ldp      x25, x24, [sp, #0x10]
L0111  ldr      x26, [sp], #0x50
L0112  b        TargetActorLevelTriggerAddBuff::CheckAddBuff
L0113  bl       ext_00011
L0114  bl       ext_00012

; 99012  TargetActorLevelTriggerAddBuff::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xda2]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x980]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0x188]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xda2]
L0014  mov      x0, x19
L0015  mov      x1, xzr
L0016  bl       BuffBaseFunc::OnDestroy
L0017  ldr      x8, [x19, #0x20]
L0018  cbz      x8, L0040
L0019  ldr      x8, [x8, #0x90]
L0020  cbz      x8, L0040
L0021  adrp     x9, ext_00001
L0022  ldr      x9, [x9, #0x980]
L0023  adrp     x21, ext_00241
L0024  ldr      x20, [x8, #0x90]
L0025  ldr      x0, [x9]
L0026  ldr      x21, [x21, #0x188]
L0027  bl       ext_00004
L0028  ldr      x2, [x21]
L0029  mov      x1, x19
L0030  mov      x3, xzr
L0031  mov      x21, x0
L0032  bl       ext_00028
L0033  cbz      x20, L0040
L0034  ldp      x19, x30, [sp, #0x10]
L0035  mov      x0, x20
L0036  mov      x1, x21
L0037  mov      x2, xzr
L0038  ldp      x21, x20, [sp], #0x20
L0039  b        BattleGlobalEvent::RemoveUpLevelEventListener
L0040  bl       ext_00011

; 99013  TargetActorLevelTriggerAddBuff::UpLevelAction(actorEntity)
L0000  b        TargetActorLevelTriggerAddBuff::CheckAddBuff

; 99014  TargetActorLevelTriggerAddBuff::CheckAddBuff()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xda3]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0028
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0xe70]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xd60]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xa08]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00023
L0018  ldr      x0, [x0, #0x538]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00191
L0021  ldr      x0, [x0, #0xe68]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0xa10]
L0025  bl       ext_00002
L0026  mov      w8, #1
L0027  strb     w8, [x20, #0xda3]
L0028  ldr      x8, [x19, #0x20]
L0029  cbz      x8, L0181
L0030  ldrb     w9, [x8, #0x89]
L0031  cbz      w9, L0108
L0032  ldr      x9, [x19, #0x40]
L0033  cbz      x9, L0181
L0034  ldr      w9, [x9, #0x18]
L0035  cmp      w9, #1
L0036  b.lt     L0108
L0037  ldr      w9, [x19, #0x38]
L0038  adrp     x23, ext_00191
L0039  ldr      x23, [x23, #0xe68]
L0040  sub      w10, w9, #1
L0041  cmp      w10, #5
L0042  b.hs     L0081
L0043  ldr      x8, [x8, #0x90]
L0044  cbz      x8, L0181
L0045  ldr      x8, [x8, #0x28]
L0046  cbz      x8, L0181
L0047  ldr      x20, [x8, #0x40]
L0048  cbz      x20, L0181
L0049  ldr      w8, [x20, #0x18]
L0050  cmp      w8, #1
L0051  b.lt     L0108
L0052  adrp     x24, ext_00191
L0053  ldr      x24, [x24, #0xe70]
L0054  mov      w21, wzr
L0055  ldr      x0, [x24]
L0056  bl       ext_00030
L0057  ldr      x2, [x23]
L0058  mov      x22, x0
L0059  mov      x0, x20
L0060  mov      w1, w21
L0061  bl       ext_00039
L0062  cbz      x0, L0181
L0063  ldr      x8, [x0]
L0064  ldp      x9, x1, [x8, #0x1a8]
L0065  blr      x9
L0066  cbz      x22, L0181
L0067  mov      w1, w0
L0068  mov      x0, x22
L0069  mov      x2, xzr
L0070  bl       HeroConfigMgr::GetHeroConfig
L0071  cbz      x0, L0076
L0072  ldr      w8, [x0, #0x20]
L0073  ldr      w9, [x19, #0x38]
L0074  cmp      w8, w9
L0075  b.eq     L0113
L0076  ldr      w8, [x20, #0x18]
L0077  add      w21, w21, #1
L0078  cmp      w21, w8
L0079  b.lt     L0055
L0080  b        L0108
L0081  cmp      w9, #6
L0082  b.eq     L0121
L0083  cmp      w9, #7
L0084  b.ne     L0108
L0085  ldr      x8, [x8, #0x90]
L0086  cbz      x8, L0181
L0087  ldr      x8, [x8, #0x28]
L0088  cbz      x8, L0181
L0089  ldr      x21, [x8, #0x40]
L0090  cbz      x21, L0181
L0091  ldr      w8, [x21, #0x18]
L0092  cmp      w8, #1
L0093  b.lt     L0144
L0094  mov      w22, wzr
L0095  mov      w20, wzr
L0096  ldr      x2, [x23]
L0097  mov      x0, x21
L0098  mov      w1, w22
L0099  bl       ext_00039
L0100  cbz      x0, L0181
L0101  ldr      w8, [x21, #0x18]
L0102  ldr      w9, [x0, #0x29c]
L0103  add      w22, w22, #1
L0104  cmp      w22, w8
L0105  add      w20, w9, w20
L0106  b.lt     L0096
L0107  b        L0145
L0108  ldp      x19, x30, [sp, #0x30]
L0109  ldp      x21, x20, [sp, #0x20]
L0110  ldp      x23, x22, [sp, #0x10]
L0111  ldr      x24, [sp], #0x40
L0112  ret
L0113  ldr      x2, [x23]
L0114  mov      x0, x20
L0115  mov      w1, w21
L0116  bl       ext_00039
L0117  cbz      x0, L0181
L0118  ldr      w1, [x0, #0x29c]
L0119  mov      x0, x19
L0120  b        L0176
L0121  ldr      x8, [x8, #0x90]
L0122  cbz      x8, L0181
L0123  ldr      x8, [x8, #0x28]
L0124  cbz      x8, L0181
L0125  ldr      x20, [x8, #0x40]
L0126  cbz      x20, L0181
L0127  ldr      w8, [x20, #0x18]
L0128  cmp      w8, #1
L0129  b.lt     L0173
L0130  mov      w22, wzr
L0131  mov      w21, wzr
L0132  ldr      x2, [x23]
L0133  mov      x0, x20
L0134  mov      w1, w22
L0135  bl       ext_00039
L0136  cbz      x0, L0181
L0137  ldr      w8, [x20, #0x18]
L0138  ldr      w9, [x0, #0x29c]
L0139  add      w22, w22, #1
L0140  cmp      w22, w8
L0141  add      w21, w9, w21
L0142  b.lt     L0132
L0143  b        L0174
L0144  mov      w20, wzr
L0145  ldr      x8, [x19, #0x20]
L0146  cbz      x8, L0181
L0147  ldr      x8, [x8, #0x90]
L0148  cbz      x8, L0181
L0149  ldr      x8, [x8, #0x30]
L0150  cbz      x8, L0181
L0151  ldr      x21, [x8, #0x30]
L0152  cbz      x21, L0181
L0153  ldr      w8, [x21, #0x18]
L0154  cmp      w8, #1
L0155  b.lt     L0170
L0156  adrp     x23, ext_00001
L0157  ldr      x23, [x23, #0xa10]
L0158  mov      w22, wzr
L0159  ldr      x2, [x23]
L0160  mov      x0, x21
L0161  mov      w1, w22
L0162  bl       ext_00039
L0163  cbz      x0, L0181
L0164  ldr      w8, [x21, #0x18]
L0165  ldr      w9, [x0, #0x280]
L0166  add      w22, w22, #1
L0167  cmp      w22, w8
L0168  add      w20, w9, w20
L0169  b.lt     L0159
L0170  mov      x0, x19
L0171  mov      w1, w20
L0172  b        L0176
L0173  mov      w21, wzr
L0174  mov      x0, x19
L0175  mov      w1, w21
L0176  ldp      x19, x30, [sp, #0x30]
L0177  ldp      x21, x20, [sp, #0x20]
L0178  ldp      x23, x22, [sp, #0x10]
L0179  ldr      x24, [sp], #0x40
L0180  b        TargetActorLevelTriggerAddBuff::TryAddBuff
L0181  bl       ext_00011

; 99015  TargetActorLevelTriggerAddBuff::TryAddBuff(needAddBuffStack)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xda4]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00023
L0009  ldr      x0, [x0, #0x538]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0x548]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xda4]
L0016  ldr      x8, [x20, #0x20]
L0017  cbz      x8, L0060
L0018  ldr      x0, [x20, #0x40]
L0019  cbz      x0, L0060
L0020  adrp     x22, ext_00023
L0021  ldr      x22, [x22, #0x548]
L0022  ldr      x21, [x8, #0xa0]
L0023  mov      w1, wzr
L0024  ldr      x2, [x22]
L0025  bl       ext_00193
L0026  cbz      x21, L0060
L0027  mov      w1, w0
L0028  cmp      w0, #1
L0029  b.lt     L0035
L0030  mov      x0, x21
L0031  bl       BuffManger::GetBuffItem
L0032  cbz      x0, L0035
L0033  ldr      w8, [x0, #0x10]
L0034  b        L0036
L0035  mov      w8, wzr
L0036  cmp      w8, w19
L0037  b.eq     L0061
L0038  ldr      x0, [x20, #0x40]
L0039  cbz      x0, L0060
L0040  mov      w21, wzr
L0041  ldr      w8, [x0, #0x18]
L0042  cmp      w21, w8
L0043  b.ge     L0061
L0044  ldr      x2, [x22]
L0045  mov      w1, w21
L0046  bl       ext_00193
L0047  ldr      x2, [x20, #0x20]
L0048  cbz      x2, L0060
L0049  mov      w1, w0
L0050  ldr      x0, [x2, #0xa0]
L0051  cbz      x0, L0060
L0052  mov      w6, #1
L0053  mov      w3, wzr
L0054  mov      w4, w19
L0055  mov      w5, wzr
L0056  bl       BuffManger::AddBuff
L0057  ldr      x0, [x20, #0x40]
L0058  add      w21, w21, #1
L0059  cbnz     x0, L0041
L0060  bl       ext_00011
L0061  ldp      x19, x30, [sp, #0x20]
L0062  ldp      x21, x20, [sp, #0x10]
L0063  ldr      x22, [sp], #0x30
L0064  ret

; 99016  TargetActorLevelTriggerAddBuff::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00023
L0005  adrp     x20, ext_00023
L0006  ldrb     w8, [x21, #0xda5]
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
L0018  strb     w8, [x21, #0xda5]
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
