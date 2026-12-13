; 101661  GPSkillAddBuffWhoReachLvl::OnInit()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x9c6]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0x558]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0x9c6]
L0015  ldr      x8, [x19, #0x18]
L0016  cbz      x8, L0122
L0017  ldr      x21, [x8, #0x18]
L0018  cbz      x21, L0122
L0019  adrp     x20, ext_00001
L0020  ldr      x20, [x20, #0x698]
L0021  ldr      x0, [x20]
L0022  ldr      w8, [x0, #0xe0]
L0023  cbnz     w8, L0025
L0024  bl       ext_00016
L0025  ldr      w8, [x21, #0x18]
L0026  cbz      w8, L0123
L0027  add      x0, x21, #0x20
L0028  mov      x1, xzr
L0029  bl       FP::AsInt
L0030  ldr      x8, [x19, #0x18]
L0031  str      w0, [x19, #0x20]
L0032  cbz      x8, L0122
L0033  ldr      x8, [x8, #0x18]
L0034  cbz      x8, L0122
L0035  ldr      w9, [x8, #0x18]
L0036  cmp      w9, #1
L0037  b.ls     L0123
L0038  add      x0, x8, #0x28
L0039  mov      x1, xzr
L0040  bl       FP::AsInt
L0041  ldr      x8, [x19, #0x18]
L0042  str      w0, [x19, #0x30]
L0043  cbz      x8, L0122
L0044  ldr      x8, [x8, #0x18]
L0045  cbz      x8, L0122
L0046  ldr      w9, [x8, #0x18]
L0047  cmp      w9, #2
L0048  b.ls     L0123
L0049  adrp     x21, ext_00023
L0050  ldr      x21, [x21, #0x558]
L0051  add      x0, x8, #0x30
L0052  mov      x1, xzr
L0053  bl       FP::AsInt
L0054  cmp      w0, #1
L0055  b.lt     L0078
L0056  mov      w1, w0
L0057  ldr      x0, [x19, #0x28]
L0058  cbz      x0, L0122
L0059  ldr      w10, [x0, #0x1c]
L0060  ldr      x8, [x0, #0x10]
L0061  ldr      x9, [x21]
L0062  add      w10, w10, #1
L0063  str      w10, [x0, #0x1c]
L0064  cbz      x8, L0122
L0065  ldrsw    x10, [x0, #0x18]
L0066  ldr      w11, [x8, #0x18]
L0067  cmp      w10, w11
L0068  b.hs     L0074
L0069  add      w9, w10, #1
L0070  add      x8, x8, x10, lsl #2
L0071  str      w9, [x0, #0x18]
L0072  str      w1, [x8, #0x20]
L0073  b        L0078
L0074  ldr      x8, [x9, #0x20]
L0075  ldr      x8, [x8, #0xc0]
L0076  ldr      x2, [x8, #0x70]
L0077  bl       ext_00088
L0078  ldr      x8, [x19, #0x18]
L0079  cbz      x8, L0122
L0080  ldr      x22, [x8, #0x18]
L0081  cbz      x22, L0122
L0082  ldr      x0, [x20]
L0083  ldr      w8, [x0, #0xe0]
L0084  cbnz     w8, L0086
L0085  bl       ext_00016
L0086  ldr      w8, [x22, #0x18]
L0087  cmp      w8, #3
L0088  b.ls     L0123
L0089  add      x0, x22, #0x38
L0090  mov      x1, xzr
L0091  bl       FP::AsInt
L0092  cmp      w0, #1
L0093  b.lt     L0111
L0094  mov      w1, w0
L0095  ldr      x0, [x19, #0x28]
L0096  cbz      x0, L0122
L0097  ldr      w10, [x0, #0x1c]
L0098  ldr      x8, [x0, #0x10]
L0099  ldr      x9, [x21]
L0100  add      w10, w10, #1
L0101  str      w10, [x0, #0x1c]
L0102  cbz      x8, L0122
L0103  ldrsw    x10, [x0, #0x18]
L0104  ldr      w11, [x8, #0x18]
L0105  cmp      w10, w11
L0106  b.hs     L0115
L0107  add      w9, w10, #1
L0108  add      x8, x8, x10, lsl #2
L0109  str      w9, [x0, #0x18]
L0110  str      w1, [x8, #0x20]
L0111  ldp      x19, x30, [sp, #0x20]
L0112  ldp      x21, x20, [sp, #0x10]
L0113  ldr      x22, [sp], #0x30
L0114  ret
L0115  ldr      x8, [x9, #0x20]
L0116  ldp      x19, x30, [sp, #0x20]
L0117  ldp      x21, x20, [sp, #0x10]
L0118  ldr      x8, [x8, #0xc0]
L0119  ldr      x2, [x8, #0x70]
L0120  ldr      x22, [sp], #0x30
L0121  b        ext_00088
L0122  bl       ext_00011
L0123  bl       ext_00012

; 101662  GPSkillAddBuffWhoReachLvl::OnActorEntityBorn(actorEntity)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x9c7]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00023
L0010  ldr      x0, [x0, #0x538]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00023
L0013  ldr      x0, [x0, #0x548]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x21, #0x9c7]
L0017  cbz      x19, L0066
L0018  ldr      x8, [x19]
L0019  mov      x0, x19
L0020  ldp      x9, x1, [x8, #0x1e8]
L0021  blr      x9
L0022  cmp      w0, #5
L0023  b.ne     L0061
L0024  ldr      w8, [x20, #0x34]
L0025  cmp      w8, #1
L0026  b.lt     L0061
L0027  ldr      w8, [x20, #0x30]
L0028  cmp      w8, #2
L0029  b.ne     L0061
L0030  adrp     x24, ext_00023
L0031  ldr      x0, [x20, #0x28]
L0032  ldr      x24, [x24, #0x548]
L0033  mov      w23, wzr
L0034  cbz      x0, L0066
L0035  mov      w21, wzr
L0036  ldr      w8, [x0, #0x18]
L0037  cmp      w21, w8
L0038  b.ge     L0057
L0039  ldr      x2, [x24]
L0040  ldr      x22, [x19, #0xa0]
L0041  mov      w1, w21
L0042  bl       ext_00193
L0043  cbz      x22, L0066
L0044  mov      w1, w0
L0045  mov      w6, #1
L0046  mov      x0, x22
L0047  mov      x2, x19
L0048  mov      w3, wzr
L0049  mov      w4, wzr
L0050  mov      w5, wzr
L0051  mov      x7, xzr
L0052  bl       BuffManger::AddBuff
L0053  ldr      x0, [x20, #0x28]
L0054  add      w21, w21, #1
L0055  cbnz     x0, L0036
L0056  b        L0066
L0057  ldr      w8, [x20, #0x34]
L0058  add      w23, w23, #1
L0059  cmp      w23, w8
L0060  b.lt     L0034
L0061  ldp      x19, x30, [sp, #0x30]
L0062  ldp      x21, x20, [sp, #0x20]
L0063  ldp      x23, x22, [sp, #0x10]
L0064  ldr      x24, [sp], #0x40
L0065  ret
L0066  bl       ext_00011

; 101663  GPSkillAddBuffWhoReachLvl::OnHeroEntityLvlChange(heroEntity, isBorn)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0x9c8]
L0006  mov      w21, w2
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0x538]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00023
L0014  ldr      x0, [x0, #0x548]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x22, #0x9c8]
L0018  cbz      x20, L0078
L0019  ldr      w8, [x20, #0x29c]
L0020  ldr      w9, [x19, #0x20]
L0021  cmp      w8, w9
L0022  cset     w8, eq
L0023  cset     w9, ge
L0024  tst      w21, #1
L0025  csel     w23, w9, w8, ne
L0026  cmp      w23, #1
L0027  b.ne     L0031
L0028  mov      x0, x19
L0029  mov      x1, x20
L0030  bl       GPSkillAddBuffWhoReachLvl::AddBuff
L0031  tbz      w21, #0, L0069
L0032  ldr      w8, [x19, #0x34]
L0033  cmp      w8, #1
L0034  b.lt     L0069
L0035  ldr      w8, [x19, #0x30]
L0036  cmp      w8, #1
L0037  b.eq     L0069
L0038  adrp     x25, ext_00023
L0039  ldr      x0, [x19, #0x28]
L0040  ldr      x25, [x25, #0x548]
L0041  mov      w24, wzr
L0042  cbz      x0, L0078
L0043  mov      w21, wzr
L0044  ldr      w8, [x0, #0x18]
L0045  cmp      w21, w8
L0046  b.ge     L0065
L0047  ldr      x2, [x25]
L0048  ldr      x22, [x20, #0xa0]
L0049  mov      w1, w21
L0050  bl       ext_00193
L0051  cbz      x22, L0078
L0052  mov      w1, w0
L0053  mov      w6, #1
L0054  mov      x0, x22
L0055  mov      x2, x20
L0056  mov      w3, wzr
L0057  mov      w4, wzr
L0058  mov      w5, wzr
L0059  mov      x7, xzr
L0060  bl       BuffManger::AddBuff
L0061  ldr      x0, [x19, #0x28]
L0062  add      w21, w21, #1
L0063  cbnz     x0, L0044
L0064  b        L0078
L0065  ldr      w8, [x19, #0x34]
L0066  add      w24, w24, #1
L0067  cmp      w24, w8
L0068  b.lt     L0042
L0069  cbz      w23, L0073
L0070  ldr      w8, [x19, #0x34]
L0071  add      w8, w8, #1
L0072  str      w8, [x19, #0x34]
L0073  ldp      x19, x30, [sp, #0x30]
L0074  ldp      x21, x20, [sp, #0x20]
L0075  ldp      x23, x22, [sp, #0x10]
L0076  ldp      x25, x24, [sp], #0x40
L0077  ret
L0078  bl       ext_00011

; 101664  GPSkillAddBuffWhoReachLvl::AddBuff(heroEntity)
L0000  ldrsw    x8, [x0, #0x30]
L0001  cmp      w8, #2
L0002  b.hi     L0014
L0003  adrp     x9, ext_00114
L0004  add      x9, x9, #0x7ec
L0005  ldr      w8, [x9, x8, lsl #2]
L0006  mov      x2, x1
L0007  ldr      x1, [x0, #0x28]
L0008  mov      w5, #1
L0009  mov      w0, w8
L0010  mov      x3, xzr
L0011  mov      w4, wzr
L0012  mov      x6, xzr
L0013  b        BuffFuncHelper::TriggerBuff
L0014  ret

; 101665  GPSkillAddBuffWhoReachLvl::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00023
L0005  adrp     x20, ext_00194
L0006  ldrb     w8, [x21, #0x9c9]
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
L0018  strb     w8, [x21, #0x9c9]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x2, [x20]
L0022  mov      w1, #2
L0023  mov      x20, x0
L0024  bl       ext_00195
L0025  str      x20, [x19, #0x28]
L0026  mov      x0, x19
L0027  ldp      x19, x30, [sp, #0x20]
L0028  ldp      x21, x20, [sp, #0x10]
L0029  mov      x1, xzr
L0030  ldr      x22, [sp], #0x30
L0031  b        ext_00015
