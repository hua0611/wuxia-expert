; 99723  ShootPointDamageFunc::get_Context()
L0000  ldr      x0, [x0, #0x10]
L0001  ret

; 99724  ShootPointDamageFunc::SetIsMustProfoundMeaning(isMustProfoundMeaning)
L0000  and      w8, w1, #1
L0001  strb     w8, [x0, #0xf0]
L0002  ret

; 99725  ShootPointDamageFunc::Init(context, skillId, damageAttr, repeatMgr, impactData, testParam, countParam, shareLimit, damageRatio, rate, forward, elemData, skillGid)
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x27, ext_00000
L0006  ldrb     w8, [x27, #0xf4e]
L0007  mov      x21, x7
L0008  mov      x26, x6
L0009  mov      x25, x5
L0010  mov      x23, x4
L0011  mov      x24, x3
L0012  mov      w22, w2
L0013  mov      x20, x1
L0014  mov      x19, x0
L0015  tbnz     w8, #0, L0027
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x698]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xec8]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0x688]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x27, #0xf4e]
L0027  ldr      x8, [x19, #0x18]
L0028  str      x20, [x19, #0x10]
L0029  cbz      x8, L0126
L0030  ldp      w2, w9, [x8, #0x18]
L0031  add      w9, w9, #1
L0032  cmp      w2, #1
L0033  stp      wzr, w9, [x8, #0x18]
L0034  b.lt     L0039
L0035  ldr      x0, [x8, #0x10]
L0036  mov      w1, wzr
L0037  mov      x3, xzr
L0038  bl       ext_00059
L0039  stp      x26, x25, [x19, #0x28]
L0040  cbz      x21, L0126
L0041  ldr      x8, [x19, #0x38]
L0042  cbz      x8, L0126
L0043  ldr      x9, [x21, #0x28]
L0044  ldr      x10, [sp, #0x70]
L0045  ldr      w11, [sp, #0x78]
L0046  str      x9, [x8, #0x10]
L0047  str      x10, [x19, #0xe8]
L0048  stp      w22, w11, [x19, #0xc0]
L0049  str      x24, [x19, #0xc8]
L0050  str      x23, [x19, #0xb8]
L0051  ldr      x8, [x21, #0x20]
L0052  str      x8, [x19, #0x58]
L0053  ldr      w8, [x21, #0x10]
L0054  str      w8, [x19, #0x60]
L0055  ldr      w9, [x21, #0x30]
L0056  ldr      x8, [x19, #0x30]
L0057  str      w9, [x19, #0x70]
L0058  cbz      x8, L0126
L0059  ldr      w8, [x8, #0x1c]
L0060  adrp     x25, ext_00001
L0061  ldr      x25, [x25, #0x688]
L0062  adrp     x23, ext_00001
L0063  str      w8, [x19, #0x68]
L0064  ldr      x24, [sp, #0x68]
L0065  ldr      x0, [x25]
L0066  ldr      w8, [x0, #0xe0]
L0067  ldr      x23, [x23, #0x698]
L0068  cbnz     w8, L0071
L0069  bl       ext_00016
L0070  ldr      x0, [x25]
L0071  ldr      x8, [x0, #0xb8]
L0072  ldr      x9, [x8, #0x48]
L0073  ldur     q0, [x8, #0x38]
L0074  str      x9, [x19, #0x88]
L0075  stur     q0, [x19, #0x78]
L0076  ldr      x8, [x24, #0x10]
L0077  ldr      q0, [x24]
L0078  str      x8, [x19, #0xa0]
L0079  str      q0, [x19, #0x90]
L0080  ldr      x0, [x23]
L0081  ldr      w8, [x0, #0xe0]
L0082  cbnz     w8, L0085
L0083  bl       ext_00016
L0084  ldr      x0, [x23]
L0085  ldr      x8, [x0, #0xb8]
L0086  ldr      x9, [x8, #0x18]
L0087  ldr      x8, [x19, #0xd0]
L0088  str      x9, [x19, #0xa8]
L0089  cbz      x8, L0126
L0090  stp      w22, wzr, [x8, #0x10]
L0091  ldr      x1, [sp, #0x60]
L0092  ldr      x0, [x21, #0x18]
L0093  mov      x2, xzr
L0094  bl       FP::op_Division
L0095  cbz      x20, L0126
L0096  mov      x1, x0
L0097  ldr      x0, [x20, #0x20]
L0098  ldp      x22, x21, [sp, #0x50]
L0099  mov      x2, xzr
L0100  bl       FP::op_Addition
L0101  ldr      x8, [x19, #0xb8]
L0102  str      x0, [x19, #0x50]
L0103  str      wzr, [x19, #0x64]
L0104  str      wzr, [x19, #0x6c]
L0105  str      x22, [x19, #0x40]
L0106  str      x21, [x19, #0xd8]
L0107  cbz      x8, L0126
L0108  ldr      x8, [x8, #0x18]
L0109  cbz      x8, L0126
L0110  ldr      w9, [x8, #0x58]
L0111  stp      w9, wzr, [x19, #0xe0]
L0112  ldr      x8, [x8, #0x188]
L0113  cbz      x8, L0126
L0114  ldr      x0, [x8, #0x40]
L0115  cbz      x0, L0126
L0116  mov      w1, #0x66
L0117  mov      x2, xzr
L0118  bl       BattleGlobalAttrData::GetAttrValue
L0119  str      x0, [x19, #0xb0]
L0120  ldp      x19, x30, [sp, #0x40]
L0121  ldp      x21, x20, [sp, #0x30]
L0122  ldp      x23, x22, [sp, #0x20]
L0123  ldp      x25, x24, [sp, #0x10]
L0124  ldp      x27, x26, [sp], #0x50
L0125  ret
L0126  bl       ext_00011

; 99726  ShootPointDamageFunc::Destroy()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  ldr      x0, [x0, #0x38]
L0003  stp      xzr, xzr, [x19, #0xb8]
L0004  cbz      x0, L0014
L0005  bl       SkillShootPointNumLimit::Destroy
L0006  ldr      x8, [x19, #0x108]
L0007  str      xzr, [x19, #0x40]
L0008  str      xzr, [x19, #0xf8]
L0009  str      wzr, [x19, #0xe0]
L0010  cbz      x8, L0014
L0011  stp      xzr, xzr, [x8, #0x18]
L0012  ldp      x19, x30, [sp], #0x10
L0013  ret
L0014  bl       ext_00011

; 99727  ShootPointDamageFunc::CheckFirstFireOnFree(nowTime, shootId, side)
L0000  ldr      w8, [x0, #0x64]
L0001  cmp      w8, #0
L0002  b.le     L0004
L0003  ret
L0004  and      x4, x4, #0xffffffff
L0005  b        ShootPointDamageFunc::Fire

; 99728  ShootPointDamageFunc::TryFire(nowTime, shootId, side)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x25, ext_00000
L0005  adrp     x24, ext_00001
L0006  ldrb     w8, [x25, #0xf4f]
L0007  ldr      x24, [x24, #0x698]
L0008  mov      x21, x4
L0009  mov      x19, x3
L0010  mov      w20, w2
L0011  mov      x22, x1
L0012  mov      x23, x0
L0013  tbnz     w8, #0, L0019
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x698]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x25, #0xf4f]
L0019  ldr      x0, [x24]
L0020  ldr      x24, [x23, #0x50]
L0021  ldr      w8, [x0, #0xe0]
L0022  cbnz     w8, L0024
L0023  bl       ext_00016
L0024  mov      x0, x22
L0025  mov      x1, x24
L0026  mov      x2, xzr
L0027  bl       FP::op_LessThan
L0028  tbz      w0, #0, L0035
L0029  ldp      x19, x30, [sp, #0x30]
L0030  ldp      x21, x20, [sp, #0x20]
L0031  ldp      x23, x22, [sp, #0x10]
L0032  mov      w0, #1
L0033  ldp      x25, x24, [sp], #0x40
L0034  ret
L0035  and      x4, x21, #0xffffffff
L0036  mov      x0, x23
L0037  mov      x1, x22
L0038  mov      w2, w20
L0039  mov      x3, x19
L0040  ldp      x19, x30, [sp, #0x30]
L0041  ldp      x21, x20, [sp, #0x20]
L0042  ldp      x23, x22, [sp, #0x10]
L0043  ldp      x25, x24, [sp], #0x40
L0044  b        ShootPointDamageFunc::Fire

; 99729  ShootPointDamageFunc::Fire(nowTime, shootId, side)
L0000  sub      sp, sp, #0x50
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x25, ext_00000
L0006  adrp     x24, ext_00001
L0007  ldrb     w8, [x25, #0xf50]
L0008  ldr      x24, [x24, #0x698]
L0009  mov      x22, x4
L0010  mov      x21, x3
L0011  mov      w20, w2
L0012  mov      x23, x1
L0013  mov      x19, x0
L0014  tbnz     w8, #0, L0020
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x698]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x25, #0xf50]
L0020  ldr      x0, [x24]
L0021  str      wzr, [sp, #8]
L0022  str      xzr, [sp]
L0023  ldr      x24, [x19, #0x58]
L0024  ldr      w8, [x0, #0xe0]
L0025  cbnz     w8, L0027
L0026  bl       ext_00016
L0027  mov      x0, x23
L0028  mov      x1, x24
L0029  mov      x2, xzr
L0030  bl       FP::op_Addition
L0031  ldr      w8, [x19, #0x64]
L0032  ldr      w9, [x19, #0x48]
L0033  str      x0, [x19, #0x50]
L0034  add      w8, w8, #1
L0035  str      w8, [x19, #0x64]
L0036  cbz      w9, L0047
L0037  ldr      w1, [x19, #0xe0]
L0038  mov      x0, sp
L0039  mov      w2, wzr
L0040  mov      x3, xzr
L0041  bl       ActorEntitySideFilter::.ctor
L0042  ldr      x2, [sp]
L0043  ldr      w3, [sp, #8]
L0044  mov      x0, x19
L0045  mov      w1, w20
L0046  b        L0051
L0047  and      x3, x22, #0xffffffff
L0048  mov      x0, x19
L0049  mov      w1, w20
L0050  mov      x2, x21
L0051  bl       ShootPointDamageFunc::TriggerFire
L0052  ldr      w8, [x19, #0x60]
L0053  cmp      w8, #1
L0054  b.lt     L0058
L0055  ldr      w9, [x19, #0x64]
L0056  cmp      w9, w8
L0057  b.ge     L0070
L0058  ldr      x8, [x19, #0x30]
L0059  cbz      x8, L0077
L0060  ldr      w8, [x8, #0x18]
L0061  cmp      w8, #1
L0062  b.ne     L0068
L0063  ldr      w8, [x19, #0x68]
L0064  cbz      w8, L0068
L0065  ldr      w9, [x19, #0x6c]
L0066  cmp      w9, w8
L0067  b.hs     L0070
L0068  mov      w0, #1
L0069  b        L0071
L0070  mov      w0, wzr
L0071  ldp      x19, x30, [sp, #0x40]
L0072  ldp      x21, x20, [sp, #0x30]
L0073  ldp      x23, x22, [sp, #0x20]
L0074  ldp      x25, x24, [sp, #0x10]
L0075  add      sp, sp, #0x50
L0076  ret
L0077  bl       ext_00011

; 99730  ShootPointDamageFunc::ClearListDamage()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xf51]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0025
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #0xbc0]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0xbc8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0xbd8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00241
L0018  ldr      x0, [x0, #0xbe0]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00241
L0021  ldr      x0, [x0, #0xbe8]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x20, #0xf51]
L0025  ldr      x8, [x19, #0x110]
L0026  cbz      x8, L0054
L0027  adrp     x22, ext_00241
L0028  adrp     x23, ext_00241
L0029  adrp     x24, ext_00241
L0030  ldr      x22, [x22, #0xbc8]
L0031  ldr      x23, [x23, #0xbe8]
L0032  b        ext_00317
L0033  mov      w20, wzr
L0034  ldr      w2, [x8, #0x18]
L0035  cmp      w20, w2
L0036  b.ge     L0055
L0037  ldr      x0, [x22]
L0038  bl       ext_00030
L0039  ldr      x8, [x19, #0x110]
L0040  cbz      x8, L0054
L0041  ldr      x2, [x23]
L0042  mov      x21, x0
L0043  mov      x0, x8
L0044  mov      w1, w20
L0045  bl       ext_00039
L0046  cbz      x21, L0054
L0047  ldr      x2, [x24]
L0048  mov      x1, x0
L0049  mov      x0, x21
L0050  bl       ext_00065
L0051  ldr      x8, [x19, #0x110]
L0052  add      w20, w20, #1
L0053  cbnz     x8, L0034
L0054  bl       ext_00011
L0055  ldr      w9, [x8, #0x1c]
L0056  cmp      w2, #1
L0057  add      w9, w9, #1
L0058  stp      wzr, w9, [x8, #0x18]
L0059  b.lt     L0068
L0060  ldr      x0, [x8, #0x10]
L0061  ldp      x19, x30, [sp, #0x30]
L0062  ldp      x21, x20, [sp, #0x20]
L0063  ldp      x23, x22, [sp, #0x10]
L0064  mov      w1, wzr
L0065  mov      x3, xzr
L0066  ldr      x24, [sp], #0x40
L0067  b        ext_00059
L0068  ldp      x19, x30, [sp, #0x30]
L0069  ldp      x21, x20, [sp, #0x20]
L0070  ldp      x23, x22, [sp, #0x10]
L0071  ldr      x24, [sp], #0x40
L0072  ret

; 99731  ShootPointDamageFunc::SetIgnoreDamageActor(actorEntity)
L0000  str      x1, [x0, #0xf8]
L0001  ret

; 99732  ShootPointDamageFunc::TriggerFire(shootId, side)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  sub      sp, sp, #0x370
L0007  adrp     x20, ext_00000
L0008  ldrb     w8, [x20, #0xf52]
L0009  mov      w25, w1
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0077
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0x9f8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00241
L0016  ldr      x0, [x0, #0xbb8]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00241
L0019  ldr      x0, [x0, #0xbc0]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0x698]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00241
L0025  ldr      x0, [x0, #0xbc8]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00001
L0028  ldr      x0, [x0, #0x9c8]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00137
L0031  ldr      x0, [x0, #0x70]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00241
L0034  ldr      x0, [x0, #0xbd0]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00001
L0037  ldr      x0, [x0, #0xf00]
L0038  bl       ext_00002
L0039  adrp     x0, ext_00241
L0040  ldr      x0, [x0, #0xbd8]
L0041  bl       ext_00002
L0042  adrp     x0, ext_00001
L0043  ldr      x0, [x0, #0xec8]
L0044  bl       ext_00002
L0045  adrp     x0, ext_00001
L0046  ldr      x0, [x0, #0xee8]
L0047  bl       ext_00002
L0048  adrp     x0, ext_00001
L0049  ldr      x0, [x0, #0xf18]
L0050  bl       ext_00002
L0051  adrp     x0, ext_00241
L0052  ldr      x0, [x0, #0xbe0]
L0053  bl       ext_00002
L0054  adrp     x0, ext_00001
L0055  ldr      x0, [x0, #0xcb0]
L0056  bl       ext_00002
L0057  adrp     x0, ext_00001
L0058  ldr      x0, [x0, #0xcb8]
L0059  bl       ext_00002
L0060  adrp     x0, ext_00241
L0061  ldr      x0, [x0, #0xbe8]
L0062  bl       ext_00002
L0063  adrp     x0, ext_00001
L0064  ldr      x0, [x0, #0xea8]
L0065  bl       ext_00002
L0066  adrp     x0, ext_00001
L0067  ldr      x0, [x0, #0xe20]
L0068  bl       ext_00002
L0069  adrp     x0, ext_00001
L0070  ldr      x0, [x0, #0x688]
L0071  bl       ext_00002
L0072  adrp     x0, ext_00001
L0073  ldr      x0, [x0, #0xf08]
L0074  bl       ext_00002
L0075  mov      w8, #1
L0076  strb     w8, [x20, #0xf52]
L0077  str      xzr, [sp, #0x360]
L0078  str      xzr, [sp, #0x358]
L0079  str      xzr, [sp, #0x350]
L0080  str      xzr, [sp, #0x348]
L0081  str      xzr, [sp, #0x340]
L0082  str      xzr, [sp, #0x338]
L0083  str      xzr, [sp, #0x330]
L0084  str      xzr, [sp, #0x320]
L0085  str      xzr, [sp, #0x318]
L0086  str      xzr, [sp, #0x310]
L0087  str      xzr, [sp, #0x300]
L0088  str      xzr, [sp, #0x2f8]
L0089  str      xzr, [sp, #0x2f0]
L0090  str      xzr, [sp, #0x2e0]
L0091  str      xzr, [sp, #0x2d8]
L0092  str      xzr, [sp, #0x2d0]
L0093  ldr      x8, [x19, #0x18]
L0094  cbz      x8, L1105
L0095  ldp      w2, w9, [x8, #0x18]
L0096  ldr      x24, [x19, #0x28]
L0097  add      w9, w9, #1
L0098  cmp      w2, #1
L0099  stp      wzr, w9, [x8, #0x18]
L0100  b.lt     L0105
L0101  ldr      x0, [x8, #0x10]
L0102  mov      w1, wzr
L0103  mov      x3, xzr
L0104  bl       ext_00059
L0105  ldr      w9, [x19, #0x48]
L0106  ldr      x8, [x19, #0x10]
L0107  cmp      w9, #0
L0108  cset     w2, ne
L0109  cbz      x8, L1105
L0110  ldr      x0, [x8, #0x68]
L0111  cbz      x0, L1105
L0112  ldr      w1, [x19, #0xe0]
L0113  bl       SkillShootUtil::GetShootPointTargetList
L0114  ldr      x28, [x19, #0xb8]
L0115  cbz      x28, L1105
L0116  ldr      x29, [x19, #0x20]
L0117  cbz      x29, L1105
L0118  ldr      x20, [x28, #0x18]
L0119  mov      x26, x0
L0120  mov      x0, x29
L0121  mov      w1, w25
L0122  mov      x2, xzr
L0123  bl       SkillTriggleShootData::Reset
L0124  ldr      x27, [x19, #0x30]
L0125  cbz      x27, L1105
L0126  ldr      w9, [x27, #0x10]
L0127  ldr      w8, [x19, #0xe0]
L0128  str      w9, [sp, #0x5c]
L0129  ldr      w9, [x27, #0x14]
L0130  cmp      w8, #2
L0131  str      w9, [sp, #0x74]
L0132  b.ne     L0154
L0133  ldr      w8, [x19, #0x48]
L0134  cbnz     w8, L0154
L0135  ldr      x8, [x19, #0x10]
L0136  cbz      x8, L1105
L0137  ldr      x8, [x8, #0x40]
L0138  cbz      x8, L1105
L0139  ldr      x0, [x8, #0x48]
L0140  mov      x1, xzr
L0141  mov      x2, xzr
L0142  bl       ActorEntity::op_Inequality
L0143  tbz      w0, #0, L0154
L0144  ldr      x22, [x19, #0x100]
L0145  cbnz     x22, L1030
L0146  adrp     x8, ext_00001
L0147  adrp     x21, ext_00001
L0148  ldr      x8, [x8, #0xea8]
L0149  ldr      x21, [x21, #0xf18]
L0150  cbz      x26, L1021
L0151  ldr      w9, [x26, #0x18]
L0152  add      w23, w9, #1
L0153  b        L1022
L0154  ldr      x8, [x19, #0x10]
L0155  cbz      x8, L1105
L0156  ldr      x9, [x19, #0x88]
L0157  ldur     q0, [x19, #0x78]
L0158  ldr      x0, [x8, #0x68]
L0159  str      x9, [sp, #0x2c0]
L0160  str      q0, [sp, #0x2b0]
L0161  ldr      x8, [x19, #0xa0]
L0162  ldr      q0, [x19, #0x90]
L0163  str      x8, [sp, #0x2a0]
L0164  str      q0, [sp, #0x290]
L0165  cbz      x0, L1105
L0166  ldp      x7, x6, [x19, #0xa8]
L0167  ldr      x5, [x19, #0x18]
L0168  ldr      q0, [sp, #0x2b0]
L0169  ldr      x8, [sp, #0x2c0]
L0170  ldr      q1, [sp, #0x290]
L0171  ldr      x9, [sp, #0x2a0]
L0172  add      x1, sp, #0x230
L0173  add      x2, sp, #0x210
L0174  mov      x3, x24
L0175  mov      x4, x26
L0176  str      q0, [sp, #0x230]
L0177  str      x8, [sp, #0x240]
L0178  str      q1, [sp, #0x210]
L0179  str      x9, [sp, #0x220]
L0180  bl       SkillShootUtil::CheckShootPointTarget
L0181  ldr      x0, [x19, #0xf8]
L0182  mov      x1, xzr
L0183  bl       ActorEntityHelper::IsDied
L0184  tbnz     w0, #0, L0192
L0185  ldr      x0, [x19, #0x18]
L0186  cbz      x0, L1105
L0187  adrp     x8, ext_00001
L0188  ldr      x8, [x8, #0xee8]
L0189  ldr      x1, [x19, #0xf8]
L0190  ldr      x2, [x8]
L0191  bl       ext_00115
L0192  ldr      x9, [x19, #0x30]
L0193  cbz      x9, L1105
L0194  ldr      x8, [x19, #0xc8]
L0195  cbz      x8, L1105
L0196  ldrsw    x9, [x9, #0x74]
L0197  ldr      w10, [x8, #0x18]
L0198  cmp      w9, w10
L0199  b.hs     L1106
L0200  adrp     x26, ext_00001
L0201  ldr      x26, [x26, #0x698]
L0202  add      x8, x8, x9, lsl #3
L0203  ldr      x8, [x8, #0x20]
L0204  ldr      x0, [x26]
L0205  str      x8, [sp, #0x50]
L0206  ldr      w9, [x0, #0xe0]
L0207  cbnz     w9, L0210
L0208  bl       ext_00016
L0209  ldr      x0, [x26]
L0210  cbz      x20, L1105
L0211  ldr      x8, [x20, #0x188]
L0212  cbz      x8, L1105
L0213  ldr      x8, [x8, #0x40]
L0214  cbz      x8, L1105
L0215  ldr      x9, [x0, #0xb8]
L0216  ldr      w1, [x27, #0x74]
L0217  mov      x0, x8
L0218  mov      x2, xzr
L0219  ldr      x22, [x9, #0x18]
L0220  bl       BattleGlobalAttrData::GetAddSkillAttrRatioVal
L0221  mov      x1, x0
L0222  mov      x0, x22
L0223  mov      x2, xzr
L0224  bl       FP::op_Addition
L0225  ldp      x24, x8, [x19, #0x108]
L0226  str      x0, [sp, #0x48]
L0227  mov      x0, x19
L0228  str      x8, [sp, #0x60]
L0229  bl       ShootPointDamageFunc::ClearListDamage
L0230  ldr      x8, [x19, #0x88]
L0231  ldur     q0, [x19, #0x78]
L0232  str      x8, [sp, #0x360]
L0233  str      q0, [sp, #0x350]
L0234  ldr      x8, [x19, #0x18]
L0235  cbz      x8, L1105
L0236  ldr      x9, [x20, #0x188]
L0237  cbz      x9, L1105
L0238  ldr      x0, [x9, #0x40]
L0239  cbz      x0, L1105
L0240  ldr      w21, [x8, #0x18]
L0241  ldr      w22, [x19, #0x70]
L0242  mov      w1, w25
L0243  mov      x2, xzr
L0244  bl       BattleGlobalAttrData::GetAddShootTargetNum
L0245  str      x0, [sp, #0x348]
L0246  add      x0, sp, #0x348
L0247  mov      x1, xzr
L0248  bl       FP::AsInt
L0249  add      w8, w0, w22
L0250  cmp      w8, w21
L0251  b.ge     L0255
L0252  ldr      w9, [x19, #0x70]
L0253  cmp      w9, #1
L0254  csel     w21, w21, w8, lt
L0255  ldr      x8, [x19, #0x10]
L0256  str      x29, [sp, #0x68]
L0257  cbz      x8, L1105
L0258  str      x28, [sp, #0x30]
L0259  str      x27, [sp, #0x40]
L0260  adrp     x27, ext_00001
L0261  adrp     x28, ext_00241
L0262  ldr      x27, [x27, #0xcb8]
L0263  ldr      x28, [x28, #0xbc8]
L0264  ldr      x8, [x8, #0x20]
L0265  ldr      w9, [x19, #0x48]
L0266  cmp      w21, #1
L0267  str      x8, [sp, #0x78]
L0268  add      x8, x19, #0x78
L0269  str      x8, [sp, #0x38]
L0270  cbz      w9, L0624
L0271  b.lt     L0945
L0272  mov      w29, wzr
L0273  str      x20, [sp, #0x18]
L0274  ldr      x0, [x19, #0x18]
L0275  cbz      x0, L1105
L0276  ldr      x2, [x27]
L0277  mov      w1, w29
L0278  bl       ext_00039
L0279  mov      x1, xzr
L0280  mov      x25, x0
L0281  bl       ActorEntityHelper::IsDied
L0282  tbnz     w0, #0, L0614
L0283  ldr      x0, [x19, #0x38]
L0284  cbz      x0, L1105
L0285  ldr      x1, [sp, #0x78]
L0286  mov      x2, x25
L0287  bl       SkillShootPointNumLimit::CheckHitRecord
L0288  tbz      w0, #0, L0614
L0289  ldr      x0, [x19, #0x40]
L0290  cbz      x0, L0295
L0291  ldr      x1, [sp, #0x78]
L0292  mov      x2, x25
L0293  bl       SkillShootPointNumLimit::CheckHitRecord
L0294  tbz      w0, #0, L0614
L0295  ldr      w8, [x19, #0x48]
L0296  sub      w8, w8, #1
L0297  cmp      w8, #3
L0298  b.hi     L0614
L0299  adrp     x11, ext_00114
L0300  add      x11, x11, #0xd25
L0301  adr      x9, L0306
L0302  ldrb     w10, [x11, x8]
L0303  add      x9, x9, x10, lsl #2
L0304  mov      x0, x20
L0305  br       x9
L0306  mov      x0, x25
L0307  mov      x1, xzr
L0308  mov      x2, xzr
L0309  bl       ActorEntity::op_Equality
L0310  tbnz     w0, #0, L0614
L0311  cbz      x25, L1105
L0312  mov      x0, x25
L0313  mov      x1, xzr
L0314  bl       ActorEntity::get_IsMonster
L0315  tbnz     w0, #0, L0614
L0316  mov      x0, x20
L0317  mov      x1, xzr
L0318  mov      x2, xzr
L0319  bl       ActorEntity::op_Equality
L0320  tbnz     w0, #0, L0614
L0321  mov      x0, x20
L0322  mov      x1, xzr
L0323  bl       ActorEntity::get_IsMonster
L0324  tbnz     w0, #0, L0614
L0325  mov      x0, x25
L0326  mov      x1, xzr
L0327  bl       ActorEntity::get_ActorID
L0328  mov      w22, w0
L0329  mov      x0, x20
L0330  mov      x1, xzr
L0331  bl       ActorEntity::get_ActorID
L0332  cmp      w22, w0
L0333  b.eq     L0614
L0334  ldr      x8, [x25, #0x90]
L0335  cbz      x8, L0342
L0336  ldr      x9, [x20, #0x90]
L0337  cbz      x9, L0342
L0338  ldr      x8, [x8, #0x18]
L0339  ldr      x9, [x9, #0x18]
L0340  cmp      x8, x9
L0341  b.ne     L0614
L0342  ldr      w8, [x19, #0xe4]
L0343  cbz      w8, L0378
L0344  adrp     x10, ext_00001
L0345  ldr      x9, [x25]
L0346  ldr      x10, [x10, #0x9c8]
L0347  ldr      x11, [x10]
L0348  ldrb     w10, [x9, #0x130]
L0349  ldrb     w12, [x11, #0x130]
L0350  cmp      w10, w12
L0351  b.lo     L0357
L0352  ldr      x13, [x9, #0xc8]
L0353  add      x12, x13, x12, lsl #3
L0354  ldur     x12, [x12, #-8]
L0355  cmp      x12, x11
L0356  b.eq     L0618
L0357  adrp     x11, ext_00001
L0358  ldr      x11, [x11, #0xf08]
L0359  ldr      x11, [x11]
L0360  ldrb     w12, [x11, #0x130]
L0361  cmp      w10, w12
L0362  b.lo     L0368
L0363  ldr      x9, [x9, #0xc8]
L0364  add      x9, x9, x12, lsl #3
L0365  ldur     x9, [x9, #-8]
L0366  cmp      x9, x11
L0367  b.eq     L0620
L0368  mov      w9, wzr
L0369  b        L0621
L0370  cbz      x25, L1105
L0371  ldr      x8, [x25]
L0372  mov      x0, x25
L0373  ldr      x9, [x8, #0x2d8]
L0374  ldr      x1, [x8, #0x2e0]
L0375  blr      x9
L0376  mov      x25, x0
L0377  cbz      x0, L1105
L0378  add      x8, sp, #0x290
L0379  mov      x0, x25
L0380  mov      x1, xzr
L0381  bl       ActorEntity::get_Position
L0382  adrp     x22, ext_00001
L0383  ldr      q0, [sp, #0x290]
L0384  ldr      x8, [sp, #0x2a0]
L0385  ldr      q1, [sp, #0x350]
L0386  ldr      x9, [sp, #0x360]
L0387  ldr      x22, [x22, #0x688]
L0388  str      q0, [sp, #0x2b0]
L0389  str      x8, [sp, #0x2c0]
L0390  str      q1, [sp, #0x290]
L0391  ldr      x0, [x22]
L0392  str      x9, [sp, #0x2a0]
L0393  ldr      w8, [x0, #0xe0]
L0394  cbnz     w8, L0396
L0395  bl       ext_00016
L0396  ldr      x8, [sp, #0x2c0]
L0397  ldr      q0, [sp, #0x2b0]
L0398  ldr      q1, [sp, #0x290]
L0399  ldr      x9, [sp, #0x2a0]
L0400  str      x8, [sp, #0xd0]
L0401  add      x8, sp, #0x1f0
L0402  add      x0, sp, #0xc0
L0403  add      x1, sp, #0xa0
L0404  mov      x2, xzr
L0405  str      q0, [sp, #0xc0]
L0406  str      q1, [sp, #0xa0]
L0407  str      x9, [sp, #0xb0]
L0408  bl       TSVector::op_Subtraction
L0409  ldr      q0, [sp, #0x1f0]
L0410  ldr      x8, [sp, #0x200]
L0411  ldr      x0, [x26]
L0412  str      q0, [sp, #0x2f0]
L0413  str      x8, [sp, #0x300]
L0414  ldr      w8, [x0, #0xe0]
L0415  cbnz     w8, L0417
L0416  bl       ext_00016
L0417  mov      w0, wzr
L0418  mov      x1, xzr
L0419  bl       FP::op_Implicit
L0420  str      x0, [sp, #0x2f8]
L0421  add      x0, sp, #0x2f0
L0422  mov      x1, xzr
L0423  bl       TSVector::get_sqrMagnitude
L0424  ldr      x8, [x26]
L0425  mov      x2, xzr
L0426  ldr      x8, [x8, #0xb8]
L0427  ldr      x1, [x8, #0x78]
L0428  bl       FP::op_LessThanOrEqual
L0429  tbz      w0, #0, L0440
L0430  ldr      x0, [x22]
L0431  ldr      w8, [x0, #0xe0]
L0432  cbnz     w8, L0435
L0433  bl       ext_00016
L0434  ldr      x0, [x22]
L0435  ldr      x8, [x0, #0xb8]
L0436  ldr      x9, [x8, #0xd8]
L0437  ldur     q0, [x8, #0xc8]
L0438  str      x9, [sp, #0x300]
L0439  str      q0, [sp, #0x2f0]
L0440  ldr      w8, [sp, #0x74]
L0441  cmp      w8, #3
L0442  b.ne     L0446
L0443  mov      w22, wzr
L0444  mov      w23, wzr
L0445  b        L0562
L0446  cbz      x24, L1105
L0447  stp      x20, x25, [x24, #0x18]
L0448  ldr      w8, [sp, #0x5c]
L0449  str      w8, [x24, #0x28]
L0450  ldr      w8, [x19, #0xc0]
L0451  str      w8, [x24, #0x10]
L0452  ldr      x0, [x28]
L0453  bl       ext_00030
L0454  cbz      x0, L1105
L0455  adrp     x8, ext_00241
L0456  ldr      x8, [x8, #0xbb8]
L0457  ldr      x1, [x8]
L0458  bl       ext_00058
L0459  cbz      x0, L1105
L0460  str      x25, [x0, #0x18]
L0461  adrp     x8, ext_00241
L0462  ldr      x27, [x0, #0x10]
L0463  ldr      x8, [x8, #0x9f8]
L0464  mov      x22, x0
L0465  ldr      x0, [x8]
L0466  bl       ext_00004
L0467  mov      x23, x0
L0468  bl       DamageParam::.ctor
L0469  ldr      x8, [x19, #0xe8]
L0470  cbz      x8, L1105
L0471  ldr      x8, [x8, #0x48]
L0472  cbz      x8, L1105
L0473  cbz      x23, L1105
L0474  ldrb     w8, [x8, #0x26]
L0475  strb     w8, [x23, #0x10]
L0476  ldr      x8, [x19, #0x10]
L0477  cbz      x8, L1105
L0478  ldr      x0, [x26]
L0479  mov      w20, w21
L0480  mov      x21, x28
L0481  ldr      x26, [x8, #0x60]
L0482  ldr      w8, [x0, #0xe0]
L0483  ldr      x28, [x19, #0xd8]
L0484  cbnz     w8, L0486
L0485  bl       ext_00016
L0486  ldr      x1, [sp, #0x48]
L0487  mov      x0, x28
L0488  mov      x2, xzr
L0489  bl       FP::op_Multiply
L0490  cbz      x26, L1105
L0491  ldrb     w5, [x19, #0xf0]
L0492  ldr      x4, [sp, #0x50]
L0493  mov      x3, x0
L0494  mov      x0, x26
L0495  mov      x1, x24
L0496  mov      x2, x27
L0497  mov      x6, x23
L0498  bl       SkillDamageHelper::CalWeaponDamage
L0499  ldr      q0, [sp, #0x2f0]
L0500  ldr      x8, [sp, #0x300]
L0501  str      q0, [sp, #0x2b0]
L0502  str      x8, [sp, #0x2c0]
L0503  cbz      x27, L1105
L0504  ldr      x8, [sp, #0x2c0]
L0505  ldr      q0, [sp, #0x2b0]
L0506  adrp     x26, ext_00001
L0507  str      x8, [x27, #0x40]
L0508  str      q0, [x27, #0x30]
L0509  ldr      x26, [x26, #0x698]
L0510  ldr      x0, [sp, #0x60]
L0511  cbz      x0, L1105
L0512  ldr      w10, [x0, #0x1c]
L0513  adrp     x9, ext_00241
L0514  ldr      x8, [x0, #0x10]
L0515  ldr      x9, [x9, #0xbd0]
L0516  add      w10, w10, #1
L0517  adrp     x27, ext_00001
L0518  mov      x28, x21
L0519  ldr      x9, [x9]
L0520  str      w10, [x0, #0x1c]
L0521  mov      w21, w20
L0522  ldr      x20, [sp, #0x18]
L0523  ldr      x27, [x27, #0xcb8]
L0524  cbz      x8, L1105
L0525  ldrsw    x10, [x0, #0x18]
L0526  ldr      w11, [x8, #0x18]
L0527  cmp      w10, w11
L0528  b.hs     L0549
L0529  add      w9, w10, #1
L0530  add      x8, x8, x10, lsl #3
L0531  str      w9, [x0, #0x18]
L0532  str      x22, [x8, #0x20]
L0533  b        L0554
L0534  adrp     x8, ext_00001
L0535  ldr      x8, [x8, #0xe20]
L0536  ldr      x8, [x8]
L0537  cbz      x25, L0579
L0538  ldr      x10, [x25]
L0539  ldrb     w9, [x8, #0x130]
L0540  ldrb     w11, [x10, #0x130]
L0541  cmp      w11, w9
L0542  b.lo     L0580
L0543  ldr      x10, [x10, #0xc8]
L0544  add      x10, x10, x9, lsl #3
L0545  ldur     x10, [x10, #-8]
L0546  cmp      x10, x8
L0547  csel     x22, x25, xzr, eq
L0548  b        L0581
L0549  ldr      x8, [x9, #0x20]
L0550  mov      x1, x22
L0551  ldr      x8, [x8, #0xc0]
L0552  ldr      x2, [x8, #0x70]
L0553  bl       ext_00075
L0554  ldr      x8, [x22, #0x10]
L0555  cbz      x8, L1105
L0556  ldrb     w9, [x8, #0x26]
L0557  ldrb     w8, [x8, #0x27]
L0558  cmp      w9, #0
L0559  cset     w23, ne
L0560  cmp      w8, #0
L0561  cset     w22, ne
L0562  mov      x0, x19
L0563  mov      x1, x25
L0564  bl       ShootPointDamageFunc::CheckImpactShootBuffCondition
L0565  tbz      w0, #0, L0614
L0566  ldr      q0, [sp, #0x2f0]
L0567  ldr      x8, [sp, #0x300]
L0568  ldr      x0, [sp, #0x68]
L0569  add      x4, sp, #0x80
L0570  str      q0, [sp, #0x80]
L0571  str      x8, [sp, #0x90]
L0572  ldr      x5, [x19, #0xd8]
L0573  mov      x1, x25
L0574  mov      w2, w23
L0575  mov      w3, w22
L0576  mov      x6, xzr
L0577  bl       SkillTriggleShootData::AddTarget
L0578  b        L0614
L0579  ldrb     w9, [x8, #0x130]
L0580  mov      x22, xzr
L0581  ldr      x10, [x20]
L0582  ldrb     w11, [x10, #0x130]
L0583  cmp      w11, w9
L0584  b.hs     L0587
L0585  mov      x23, xzr
L0586  b        L0592
L0587  ldr      x10, [x10, #0xc8]
L0588  add      x9, x10, w9, uxtw #3
L0589  ldur     x9, [x9, #-8]
L0590  cmp      x9, x8
L0591  csel     x23, x20, xzr, eq
L0592  mov      x0, x22
L0593  mov      x1, xzr
L0594  mov      x2, xzr
L0595  bl       ActorEntity::op_Inequality
L0596  tbz      w0, #0, L0614
L0597  mov      x0, x23
L0598  mov      x1, xzr
L0599  mov      x2, xzr
L0600  bl       ActorEntity::op_Inequality
L0601  tbz      w0, #0, L0614
L0602  cbz      x22, L1105
L0603  mov      x0, x22
L0604  mov      x1, xzr
L0605  bl       ActorEntity::get_ActorID
L0606  cbz      x23, L1105
L0607  mov      w22, w0
L0608  mov      x0, x23
L0609  mov      x1, xzr
L0610  bl       ActorEntity::get_ActorID
L0611  cmp      w22, w0
L0612  mov      x0, x25
L0613  b.ne     L0376
L0614  add      w29, w29, #1
L0615  cmp      w21, w29
L0616  b.ne     L0274
L0617  b        L0945
L0618  ldr      w9, [x25, #0x29c]
L0619  b        L0621
L0620  ldr      w9, [x25, #0x280]
L0621  cmp      w9, w8
L0622  b.ge     L0378
L0623  b        L0614
L0624  b.lt     L0945
L0625  ldr      w8, [sp, #0x74]
L0626  mov      w25, wzr
L0627  sub      w8, w8, #7
L0628  str      w8, [sp, #0x24]
L0629  ldr      x0, [x19, #0x18]
L0630  cbz      x0, L1105
L0631  ldr      x2, [x27]
L0632  mov      w1, w25
L0633  bl       ext_00039
L0634  mov      x1, xzr
L0635  mov      x29, x0
L0636  bl       ActorEntityHelper::IsDied
L0637  tbnz     w0, #0, L0942
L0638  ldr      x0, [x19, #0x38]
L0639  cbz      x0, L1105
L0640  ldr      x1, [sp, #0x78]
L0641  mov      x2, x29
L0642  bl       SkillShootPointNumLimit::CheckHitRecord
L0643  tbz      w0, #0, L0942
L0644  ldr      x0, [x19, #0x40]
L0645  cbz      x0, L0650
L0646  ldr      x1, [sp, #0x78]
L0647  mov      x2, x29
L0648  bl       SkillShootPointNumLimit::CheckHitRecord
L0649  tbz      w0, #0, L0942
L0650  add      x8, sp, #0x2b0
L0651  mov      x0, x20
L0652  mov      x1, xzr
L0653  bl       ActorEntity::get_Position
L0654  ldr      q0, [sp, #0x2b0]
L0655  ldr      x8, [sp, #0x2c0]
L0656  adrp     x22, ext_00001
L0657  str      q0, [sp, #0x330]
L0658  str      x8, [sp, #0x340]
L0659  ldr      x8, [x19, #0x30]
L0660  ldr      x22, [x22, #0x688]
L0661  cbz      x8, L1105
L0662  ldr      w8, [x8, #0x38]
L0663  add      x23, sp, #0x1d8
L0664  cmp      w8, #1
L0665  b.ne     L0699
L0666  cbz      x29, L1105
L0667  add      x8, sp, #0x290
L0668  mov      x0, x29
L0669  mov      x1, xzr
L0670  bl       ActorEntity::get_Position
L0671  ldr      q0, [sp, #0x290]
L0672  ldr      x8, [sp, #0x2a0]
L0673  ldr      q1, [sp, #0x350]
L0674  ldr      x9, [sp, #0x360]
L0675  ldr      x0, [x22]
L0676  str      q0, [sp, #0x2b0]
L0677  str      x8, [sp, #0x2c0]
L0678  str      q1, [sp, #0x290]
L0679  str      x9, [sp, #0x2a0]
L0680  ldr      w8, [x0, #0xe0]
L0681  cbnz     w8, L0683
L0682  bl       ext_00016
L0683  ldr      x8, [sp, #0x2c0]
L0684  ldr      q0, [sp, #0x2b0]
L0685  ldr      q1, [sp, #0x290]
L0686  ldr      x9, [sp, #0x2a0]
L0687  str      x8, [sp, #0x170]
L0688  add      x8, sp, #0x1f0
L0689  add      x0, sp, #0x160
L0690  add      x1, sp, #0x140
L0691  mov      x2, xzr
L0692  str      q0, [sp, #0x160]
L0693  str      q1, [sp, #0x140]
L0694  str      x9, [sp, #0x150]
L0695  bl       TSVector::op_Subtraction
L0696  ldr      q0, [sp, #0x1f0]
L0697  ldr      x8, [sp, #0x200]
L0698  b        L0746
L0699  ldr      q0, [sp, #0x330]
L0700  ldr      x8, [sp, #0x340]
L0701  ldr      q1, [sp, #0x350]
L0702  ldr      x9, [sp, #0x360]
L0703  ldr      x0, [x22]
L0704  str      q0, [sp, #0x2b0]
L0705  str      x8, [sp, #0x2c0]
L0706  str      q1, [sp, #0x290]
L0707  str      x9, [sp, #0x2a0]
L0708  ldr      w8, [x0, #0xe0]
L0709  cbnz     w8, L0711
L0710  bl       ext_00016
L0711  ldr      x8, [sp, #0x2c0]
L0712  ldr      q0, [sp, #0x2b0]
L0713  ldr      q1, [sp, #0x290]
L0714  ldr      x9, [sp, #0x2a0]
L0715  str      x8, [sp, #0x1d0]
L0716  add      x8, sp, #0x1d8
L0717  add      x0, sp, #0x1c0
L0718  add      x1, sp, #0x1a0
L0719  mov      x2, xzr
L0720  str      q0, [sp, #0x1c0]
L0721  str      q1, [sp, #0x1a0]
L0722  str      x9, [sp, #0x1b0]
L0723  bl       TSVector::op_Subtraction
L0724  ldr      q0, [x23]
L0725  ldr      x8, [sp, #0x1e8]
L0726  ldr      x0, [x26]
L0727  str      q0, [sp, #0x1f0]
L0728  str      x8, [sp, #0x200]
L0729  ldr      w8, [x0, #0xe0]
L0730  cbnz     w8, L0732
L0731  bl       ext_00016
L0732  mov      w0, #-1
L0733  mov      x1, xzr
L0734  bl       FP::op_Implicit
L0735  ldr      x8, [sp, #0x200]
L0736  ldr      q0, [sp, #0x1f0]
L0737  mov      x1, x0
L0738  add      x0, sp, #0x180
L0739  str      x8, [sp, #0x190]
L0740  add      x8, sp, #0x1d8
L0741  mov      x2, xzr
L0742  str      q0, [sp, #0x180]
L0743  bl       TSVector::op_Multiply
L0744  ldr      q0, [x23]
L0745  ldr      x8, [sp, #0x1e8]
L0746  str      q0, [sp, #0x2d0]
L0747  ldr      q0, [sp, #0x2d0]
L0748  ldr      x0, [x26]
L0749  str      x8, [sp, #0x2e0]
L0750  str      x8, [sp, #0x320]
L0751  str      q0, [sp, #0x310]
L0752  ldr      w8, [x0, #0xe0]
L0753  cbnz     w8, L0755
L0754  bl       ext_00016
L0755  mov      w0, wzr
L0756  mov      x1, xzr
L0757  bl       FP::op_Implicit
L0758  ldr      x8, [x22]
L0759  str      x0, [sp, #0x318]
L0760  ldr      w9, [x8, #0xe0]
L0761  cbnz     w9, L0764
L0762  mov      x0, x8
L0763  bl       ext_00016
L0764  add      x0, sp, #0x310
L0765  mov      x1, xzr
L0766  bl       TSVector::get_sqrMagnitude
L0767  ldr      x8, [x26]
L0768  mov      x2, xzr
L0769  ldr      x8, [x8, #0xb8]
L0770  ldr      x1, [x8, #0x78]
L0771  bl       FP::op_LessThanOrEqual
L0772  tbz      w0, #0, L0783
L0773  ldr      x0, [x22]
L0774  ldr      w8, [x0, #0xe0]
L0775  cbnz     w8, L0778
L0776  bl       ext_00016
L0777  ldr      x0, [x22]
L0778  ldr      x8, [x0, #0xb8]
L0779  ldr      x9, [x8, #0xd8]
L0780  ldur     q0, [x8, #0xc8]
L0781  str      x9, [sp, #0x320]
L0782  str      q0, [sp, #0x310]
L0783  ldr      w8, [sp, #0x74]
L0784  cmp      w8, #3
L0785  b.ne     L0789
L0786  mov      w22, wzr
L0787  mov      w23, wzr
L0788  b        L0926
L0789  cbz      x24, L1105
L0790  stp      x20, x29, [x24, #0x18]
L0791  ldr      w8, [sp, #0x5c]
L0792  str      w8, [x24, #0x28]
L0793  ldr      w8, [x19, #0xc0]
L0794  str      w8, [x24, #0x10]
L0795  ldr      x0, [x28]
L0796  bl       ext_00030
L0797  cbz      x0, L1105
L0798  adrp     x8, ext_00241
L0799  ldr      x8, [x8, #0xbb8]
L0800  ldr      x1, [x8]
L0801  bl       ext_00058
L0802  cbz      x0, L1105
L0803  str      x29, [x0, #0x18]
L0804  str      x0, [sp, #0x28]
L0805  adrp     x8, ext_00241
L0806  ldr      x22, [x0, #0x10]
L0807  ldr      x8, [x8, #0x9f8]
L0808  ldr      x0, [x8]
L0809  bl       ext_00004
L0810  mov      x23, x0
L0811  bl       DamageParam::.ctor
L0812  ldr      x8, [x19, #0xe8]
L0813  cbz      x8, L1105
L0814  ldr      x8, [x8, #0x48]
L0815  cbz      x8, L1105
L0816  cbz      x23, L1105
L0817  ldrb     w8, [x8, #0x26]
L0818  strb     w8, [x23, #0x10]
L0819  ldr      x8, [x19, #0x10]
L0820  cbz      x8, L1105
L0821  ldr      x0, [x26]
L0822  mov      w27, w21
L0823  mov      x21, x28
L0824  ldr      x26, [x8, #0x60]
L0825  ldr      w8, [x0, #0xe0]
L0826  ldr      x28, [x19, #0xd8]
L0827  cbnz     w8, L0829
L0828  bl       ext_00016
L0829  ldr      x1, [sp, #0x48]
L0830  mov      x0, x28
L0831  mov      x2, xzr
L0832  bl       FP::op_Multiply
L0833  cbz      x26, L1105
L0834  ldrb     w5, [x19, #0xf0]
L0835  ldr      x4, [sp, #0x50]
L0836  mov      x3, x0
L0837  mov      x0, x26
L0838  mov      x1, x24
L0839  mov      x2, x22
L0840  mov      x6, x23
L0841  bl       SkillDamageHelper::CalWeaponDamage
L0842  ldr      q0, [sp, #0x310]
L0843  ldr      x8, [sp, #0x320]
L0844  str      q0, [sp, #0x2b0]
L0845  str      x8, [sp, #0x2c0]
L0846  cbz      x22, L1105
L0847  ldr      x8, [sp, #0x2c0]
L0848  ldr      q0, [sp, #0x2b0]
L0849  mov      x28, x21
L0850  ldr      w9, [sp, #0x24]
L0851  str      x8, [x22, #0x40]
L0852  str      q0, [x22, #0x30]
L0853  adrp     x26, ext_00001
L0854  mov      w21, w27
L0855  adrp     x27, ext_00001
L0856  ldr      x26, [x26, #0x698]
L0857  ldr      x27, [x27, #0xcb8]
L0858  cmp      w9, #1
L0859  b.hi     L0893
L0860  cbz      x29, L1105
L0861  add      x8, sp, #0x290
L0862  mov      x0, x29
L0863  mov      x1, xzr
L0864  bl       ActorEntity::get_Position
L0865  ldr      q0, [sp, #0x290]
L0866  ldr      x8, [sp, #0x2a0]
L0867  ldr      x9, [sp, #0x38]
L0868  str      q0, [sp, #0x2b0]
L0869  str      x8, [sp, #0x2c0]
L0870  ldr      x8, [x9, #0x10]
L0871  ldr      q0, [x9]
L0872  adrp     x9, ext_00001
L0873  ldr      x9, [x9, #0x688]
L0874  str      x8, [sp, #0x2a0]
L0875  str      q0, [sp, #0x290]
L0876  ldr      x0, [x9]
L0877  ldr      w8, [x0, #0xe0]
L0878  cbnz     w8, L0880
L0879  bl       ext_00016
L0880  ldr      q0, [sp, #0x2b0]
L0881  ldr      x8, [sp, #0x2c0]
L0882  ldr      q1, [sp, #0x290]
L0883  ldr      x9, [sp, #0x2a0]
L0884  add      x0, sp, #0x120
L0885  add      x1, sp, #0x100
L0886  mov      x2, xzr
L0887  str      q0, [sp, #0x120]
L0888  str      x8, [sp, #0x130]
L0889  str      q1, [sp, #0x100]
L0890  str      x9, [sp, #0x110]
L0891  bl       TSVector::Distance
L0892  str      x0, [x22, #0x48]
L0893  ldr      x0, [sp, #0x60]
L0894  cbz      x0, L1105
L0895  adrp     x9, ext_00241
L0896  ldr      w10, [x0, #0x1c]
L0897  ldr      x8, [x0, #0x10]
L0898  ldr      x9, [x9, #0xbd0]
L0899  ldr      x22, [sp, #0x28]
L0900  add      w10, w10, #1
L0901  ldr      x9, [x9]
L0902  str      w10, [x0, #0x1c]
L0903  cbz      x8, L1105
L0904  ldrsw    x10, [x0, #0x18]
L0905  ldr      w11, [x8, #0x18]
L0906  cmp      w10, w11
L0907  b.hs     L0913
L0908  add      w9, w10, #1
L0909  add      x8, x8, x10, lsl #3
L0910  str      w9, [x0, #0x18]
L0911  str      x22, [x8, #0x20]
L0912  b        L0918
L0913  ldr      x8, [x9, #0x20]
L0914  mov      x1, x22
L0915  ldr      x8, [x8, #0xc0]
L0916  ldr      x2, [x8, #0x70]
L0917  bl       ext_00075
L0918  ldr      x8, [x22, #0x10]
L0919  cbz      x8, L1105
L0920  ldrb     w9, [x8, #0x26]
L0921  ldrb     w8, [x8, #0x27]
L0922  cmp      w9, #0
L0923  cset     w23, ne
L0924  cmp      w8, #0
L0925  cset     w22, ne
L0926  mov      x0, x19
L0927  mov      x1, x29
L0928  bl       ShootPointDamageFunc::CheckImpactShootBuffCondition
L0929  tbz      w0, #0, L0942
L0930  ldr      q0, [sp, #0x310]
L0931  ldr      x8, [sp, #0x320]
L0932  ldr      x0, [sp, #0x68]
L0933  add      x4, sp, #0xe0
L0934  str      q0, [sp, #0xe0]
L0935  str      x8, [sp, #0xf0]
L0936  ldr      x5, [x19, #0xd8]
L0937  mov      x1, x29
L0938  mov      w2, w23
L0939  mov      w3, w22
L0940  mov      x6, xzr
L0941  bl       SkillTriggleShootData::AddTarget
L0942  add      w25, w25, #1
L0943  cmp      w21, w25
L0944  b.ne     L0629
L0945  ldr      x21, [sp, #0x68]
L0946  mov      x1, xzr
L0947  mov      x0, x21
L0948  bl       SkillTriggleShootData::get_IsHaveTargetData
L0949  tbz      w0, #0, L0965
L0950  ldp      x0, x9, [sp, #0x30]
L0951  mov      x2, x21
L0952  mov      x4, xzr
L0953  ldr      x8, [x9, #0x10]
L0954  ldr      q0, [x9]
L0955  mov      w9, #1
L0956  str      x8, [x21, #0x30]
L0957  str      q0, [x21, #0x20]
L0958  ldr      x8, [x19, #0xa0]
L0959  ldr      q0, [x19, #0x90]
L0960  strb     w9, [x21, #0x50]
L0961  str      x8, [x21, #0x48]
L0962  stur     q0, [x21, #0x38]
L0963  ldp      w1, w3, [x19, #0xc0]
L0964  bl       SkillRepeatMgr::TriggerShootEvent
L0965  ldr      x27, [sp, #0x40]
L0966  ldr      x24, [sp, #0x60]
L0967  cbz      x24, L1105
L0968  ldr      w21, [x24, #0x18]
L0969  cmp      w21, #0
L0970  b.le     L1010
L0971  adrp     x25, ext_00241
L0972  adrp     x26, ext_00241
L0973  ldr      x25, [x25, #0xbe8]
L0974  ldr      x26, [x26, #0xbc0]
L0975  mov      w22, wzr
L0976  ldr      w8, [x19, #0x6c]
L0977  mov      x0, x24
L0978  mov      w1, w22
L0979  add      w8, w8, #1
L0980  str      w8, [x19, #0x6c]
L0981  ldr      x2, [x25]
L0982  bl       ext_00039
L0983  cbz      x0, L1105
L0984  mov      x23, x0
L0985  ldp      x2, x0, [x0, #0x10]
L0986  ldr      x4, [x19, #0xd0]
L0987  mov      x1, x20
L0988  mov      x3, x27
L0989  mov      x5, xzr
L0990  bl       ActorEntityEventHelper::SendSkillImpacted
L0991  ldr      x0, [x28]
L0992  bl       ext_00030
L0993  cbz      x0, L1105
L0994  ldr      x2, [x26]
L0995  mov      x1, x23
L0996  bl       ext_00065
L0997  add      w22, w22, #1
L0998  cmp      w21, w22
L0999  b.ne     L0976
L1000  ldp      w2, w8, [x24, #0x18]
L1001  add      w8, w8, #1
L1002  cmp      w2, #1
L1003  stp      wzr, w8, [x24, #0x18]
L1004  b.lt     L1013
L1005  ldr      x0, [x24, #0x10]
L1006  mov      w1, wzr
L1007  mov      x3, xzr
L1008  bl       ext_00059
L1009  b        L1013
L1010  ldr      w8, [x24, #0x1c]
L1011  add      w8, w8, #1
L1012  stp      wzr, w8, [x24, #0x18]
L1013  add      sp, sp, #0x370
L1014  ldp      x29, x30, [sp, #0x50]
L1015  ldp      x20, x19, [sp, #0x40]
L1016  ldp      x22, x21, [sp, #0x30]
L1017  ldp      x24, x23, [sp, #0x20]
L1018  ldp      x26, x25, [sp, #0x10]
L1019  ldp      x28, x27, [sp], #0x60
L1020  ret
L1021  mov      w23, #1
L1022  ldr      x0, [x8]
L1023  bl       ext_00004
L1024  ldr      x2, [x21]
L1025  mov      w1, w23
L1026  mov      x22, x0
L1027  bl       ext_00073
L1028  str      x22, [x19, #0x100]
L1029  cbz      x22, L1105
L1030  ldp      w2, w8, [x22, #0x18]
L1031  add      w8, w8, #1
L1032  cmp      w2, #1
L1033  stp      wzr, w8, [x22, #0x18]
L1034  b.lt     L1039
L1035  ldr      x0, [x22, #0x10]
L1036  mov      w1, wzr
L1037  mov      x3, xzr
L1038  bl       ext_00059
L1039  cbz      x26, L1050
L1040  ldr      w8, [x26, #0x18]
L1041  cmp      w8, #1
L1042  b.lt     L1050
L1043  ldr      x0, [x19, #0x100]
L1044  cbz      x0, L1105
L1045  adrp     x8, ext_00137
L1046  ldr      x8, [x8, #0x70]
L1047  mov      x1, x26
L1048  ldr      x2, [x8]
L1049  bl       ext_00155
L1050  ldr      x8, [x19, #0x10]
L1051  cbz      x8, L1105
L1052  ldr      x8, [x8, #0x40]
L1053  cbz      x8, L1105
L1054  ldr      x0, [x19, #0x100]
L1055  cbz      x0, L1105
L1056  adrp     x9, ext_00001
L1057  ldr      x9, [x9, #0xf00]
L1058  ldr      w10, [x0, #0x1c]
L1059  ldr      x1, [x8, #0x48]
L1060  ldr      x8, [x0, #0x10]
L1061  ldr      x9, [x9]
L1062  add      w10, w10, #1
L1063  str      w10, [x0, #0x1c]
L1064  cbz      x8, L1105
L1065  ldrsw    x10, [x0, #0x18]
L1066  ldr      w11, [x8, #0x18]
L1067  cmp      w10, w11
L1068  b.hs     L1074
L1069  add      w9, w10, #1
L1070  add      x8, x8, x10, lsl #3
L1071  str      w9, [x0, #0x18]
L1072  str      x1, [x8, #0x20]
L1073  b        L1078
L1074  ldr      x8, [x9, #0x20]
L1075  ldr      x8, [x8, #0xc0]
L1076  ldr      x2, [x8, #0x70]
L1077  bl       ext_00075
L1078  ldr      x8, [x19, #0x10]
L1079  cbz      x8, L1105
L1080  ldr      x9, [x19, #0x88]
L1081  ldur     q0, [x19, #0x78]
L1082  ldr      x0, [x8, #0x68]
L1083  str      x9, [sp, #0x2c0]
L1084  str      q0, [sp, #0x2b0]
L1085  ldr      x8, [x19, #0xa0]
L1086  ldr      q0, [x19, #0x90]
L1087  str      x8, [sp, #0x2a0]
L1088  str      q0, [sp, #0x290]
L1089  cbz      x0, L1105
L1090  ldr      q0, [sp, #0x2b0]
L1091  ldr      x8, [sp, #0x2c0]
L1092  ldr      q1, [sp, #0x290]
L1093  ldr      x9, [sp, #0x2a0]
L1094  ldp      x7, x6, [x19, #0xa8]
L1095  ldr      x5, [x19, #0x18]
L1096  ldr      x4, [x19, #0x100]
L1097  str      q0, [sp, #0x270]
L1098  str      x8, [sp, #0x280]
L1099  str      q1, [sp, #0x250]
L1100  str      x9, [sp, #0x260]
L1101  add      x1, sp, #0x270
L1102  add      x2, sp, #0x250
L1103  mov      x3, x24
L1104  b        L0180
L1105  bl       ext_00011
L1106  bl       ext_00012

; 99733  ShootPointDamageFunc::CheckImpactShootBuffCondition(target)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      x8, [x0, #0x30]
L0003  cbz      x8, L0036
L0004  ldrb     w9, [x8, #0x28]
L0005  cbz      w9, L0018
L0006  ldr      w8, [x8, #0x2c]
L0007  cmp      w8, #1
L0008  b.lt     L0018
L0009  mov      x19, x0
L0010  mov      x20, x1
L0011  mov      x0, x1
L0012  mov      x1, xzr
L0013  mov      x2, xzr
L0014  bl       ActorEntity::op_Equality
L0015  tbz      w0, #0, L0020
L0016  mov      w0, wzr
L0017  b        L0033
L0018  mov      w0, #1
L0019  b        L0033
L0020  cbz      x20, L0036
L0021  ldr      x8, [x19, #0x30]
L0022  cbz      x8, L0036
L0023  ldr      x0, [x20, #0xa0]
L0024  cbz      x0, L0036
L0025  ldr      w1, [x8, #0x2c]
L0026  mov      x2, xzr
L0027  bl       BuffManger::GetBuffStackCount
L0028  ldr      x8, [x19, #0x30]
L0029  cbz      x8, L0036
L0030  ldr      w8, [x8, #0x30]
L0031  cmp      w0, w8
L0032  cset     w0, ge
L0033  ldp      x19, x30, [sp, #0x10]
L0034  ldr      x20, [sp], #0x20
L0035  ret
L0036  bl       ext_00011

; 99734  ShootPointDamageFunc::SetPosition(pos)
L0000  ldr      x8, [x1, #0x10]
L0001  ldr      q0, [x1]
L0002  str      x8, [x0, #0x88]
L0003  stur     q0, [x0, #0x78]
L0004  ret

; 99735  ShootPointDamageFunc::SetForward(forward)
L0000  ldr      x8, [x1, #0x10]
L0001  ldr      q0, [x1]
L0002  str      x8, [x0, #0xa0]
L0003  str      q0, [x0, #0x90]
L0004  ret

; 99736  ShootPointDamageFunc::SetTargetType(type)
L0000  str      w1, [x0, #0x48]
L0001  ret

; 99737  ShootPointDamageFunc::SetScale(scaleNum)
L0000  str      x1, [x0, #0xa8]
L0001  ret

; 99738  ShootPointDamageFunc::SetMateLevel(level)
L0000  str      w1, [x0, #0xe4]
L0001  ret

; 99739  ShootPointDamageFunc::.ctor()
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x24, ext_00000
L0006  adrp     x22, ext_00001
L0007  adrp     x20, ext_00001
L0008  adrp     x25, ext_00241
L0009  adrp     x23, ext_00241
L0010  adrp     x21, ext_00001
L0011  ldrb     w8, [x24, #0xf53]
L0012  ldr      x22, [x22, #0xea8]
L0013  ldr      x20, [x20, #0xea0]
L0014  ldr      x25, [x25, #0xaf8]
L0015  ldr      x23, [x23, #0xa20]
L0016  ldr      x21, [x21, #0x698]
L0017  mov      x19, x0
L0018  tbnz     w8, #0, L0048
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0x698]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00241
L0023  ldr      x0, [x0, #0xa00]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00241
L0026  ldr      x0, [x0, #0xb00]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00001
L0029  ldr      x0, [x0, #0xea0]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00001
L0032  ldr      x0, [x0, #0xea8]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00241
L0035  ldr      x0, [x0, #0xb08]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00184
L0038  ldr      x0, [x0, #0x988]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00241
L0041  ldr      x0, [x0, #0xa20]
L0042  bl       ext_00002
L0043  adrp     x0, ext_00241
L0044  ldr      x0, [x0, #0xaf8]
L0045  bl       ext_00002
L0046  mov      w8, #1
L0047  strb     w8, [x24, #0xf53]
L0048  adrp     x27, ext_00184
L0049  ldr      x27, [x27, #0x988]
L0050  ldr      x0, [x22]
L0051  adrp     x26, ext_00241
L0052  adrp     x24, ext_00241
L0053  adrp     x22, ext_00241
L0054  ldr      x26, [x26, #0xa00]
L0055  ldr      x24, [x24, #0xb08]
L0056  ldr      x22, [x22, #0xb00]
L0057  bl       ext_00004
L0058  ldr      x1, [x20]
L0059  mov      x20, x0
L0060  bl       ext_00055
L0061  str      x20, [x19, #0x18]
L0062  ldr      x0, [x25]
L0063  bl       ext_00004
L0064  mov      x1, xzr
L0065  mov      x20, x0
L0066  bl       SkillTriggleShootData::.ctor
L0067  str      x20, [x19, #0x20]
L0068  ldr      x0, [x23]
L0069  bl       ext_00004
L0070  mov      x20, x0
L0071  bl       SkillShootPointNumLimit::.ctor
L0072  str      x20, [x19, #0x38]
L0073  ldr      x0, [x21]
L0074  ldr      w8, [x0, #0xe0]
L0075  cbnz     w8, L0078
L0076  bl       ext_00016
L0077  ldr      x0, [x21]
L0078  ldr      x8, [x0, #0xb8]
L0079  ldr      x8, [x8, #0x30]
L0080  str      x8, [x19, #0x58]
L0081  ldr      x0, [x27]
L0082  bl       ext_00004
L0083  mov      x1, xzr
L0084  mov      x20, x0
L0085  bl       SkillImpactSource::.ctor
L0086  str      x20, [x19, #0xd0]
L0087  ldr      x0, [x26]
L0088  bl       ext_00004
L0089  mov      x1, xzr
L0090  mov      x20, x0
L0091  bl       ext_00015
L0092  str      x20, [x19, #0x108]
L0093  ldr      x0, [x24]
L0094  bl       ext_00004
L0095  ldr      x1, [x22]
L0096  mov      x20, x0
L0097  bl       ext_00055
L0098  str      x20, [x19, #0x110]
L0099  mov      x0, x19
L0100  ldp      x19, x30, [sp, #0x40]
L0101  ldp      x21, x20, [sp, #0x30]
L0102  ldp      x23, x22, [sp, #0x20]
L0103  ldp      x25, x24, [sp, #0x10]
L0104  mov      x1, xzr
L0105  ldp      x27, x26, [sp], #0x50
L0106  b        ext_00015
