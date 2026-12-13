; 98719  BuffFuncBuffStateReviseDamage::OnCreate()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xcc9]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00191
L0007  ldr      x0, [x0, #0xd00]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xc30]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xcc9]
L0017  ldr      x8, [x19, #0x18]
L0018  cbz      x8, L0129
L0019  ldr      x20, [x8, #0x18]
L0020  cbz      x20, L0129
L0021  adrp     x8, ext_00001
L0022  ldr      x8, [x8, #0x698]
L0023  ldr      x0, [x8]
L0024  ldr      w8, [x0, #0xe0]
L0025  cbnz     w8, L0027
L0026  bl       ext_00016
L0027  ldr      w8, [x20, #0x18]
L0028  cbz      w8, L0130
L0029  add      x0, x20, #0x20
L0030  mov      x1, xzr
L0031  bl       FP::AsInt
L0032  ldr      x8, [x19, #0x18]
L0033  str      w0, [x19, #0x38]
L0034  cbz      x8, L0129
L0035  ldr      x8, [x8, #0x18]
L0036  cbz      x8, L0129
L0037  ldr      w9, [x8, #0x18]
L0038  cmp      w9, #1
L0039  b.ls     L0130
L0040  add      x0, x8, #0x28
L0041  mov      x1, xzr
L0042  bl       FP::AsInt
L0043  ldr      x8, [x19, #0x18]
L0044  str      w0, [x19, #0x3c]
L0045  cbz      x8, L0129
L0046  ldr      x8, [x8, #0x18]
L0047  cbz      x8, L0129
L0048  ldr      w9, [x8, #0x18]
L0049  cmp      w9, #2
L0050  b.ls     L0130
L0051  add      x0, x8, #0x30
L0052  mov      x1, xzr
L0053  bl       FP::AsInt
L0054  ldr      x8, [x19, #0x18]
L0055  str      w0, [x19, #0x40]
L0056  cbz      x8, L0129
L0057  ldr      x8, [x8, #0x18]
L0058  cbz      x8, L0129
L0059  ldr      w9, [x8, #0x18]
L0060  cmp      w9, #3
L0061  b.ls     L0130
L0062  add      x0, x8, #0x38
L0063  mov      x1, xzr
L0064  bl       FP::AsInt
L0065  ldr      x8, [x19, #0x18]
L0066  str      w0, [x19, #0x44]
L0067  cbz      x8, L0129
L0068  ldr      x8, [x8, #0x18]
L0069  cbz      x8, L0129
L0070  ldr      w9, [x8, #0x18]
L0071  cmp      w9, #4
L0072  b.ls     L0130
L0073  add      x0, x8, #0x40
L0074  mov      x1, xzr
L0075  bl       FP::AsInt
L0076  ldr      x8, [x19, #0x18]
L0077  str      w0, [x19, #0x48]
L0078  cbz      x8, L0129
L0079  ldr      x8, [x8, #0x18]
L0080  cbz      x8, L0129
L0081  ldr      w9, [x8, #0x18]
L0082  cmp      w9, #5
L0083  b.ls     L0130
L0084  add      x0, x8, #0x48
L0085  mov      x1, xzr
L0086  bl       FP::AsInt
L0087  ldr      x8, [x19, #0x18]
L0088  str      w0, [x19, #0x4c]
L0089  cbz      x8, L0129
L0090  ldr      x8, [x8, #0x18]
L0091  cbz      x8, L0129
L0092  ldr      w9, [x8, #0x18]
L0093  cmp      w9, #6
L0094  b.ls     L0130
L0095  add      x0, x8, #0x50
L0096  mov      x1, xzr
L0097  bl       FP::AsInt
L0098  ldr      w8, [x19, #0x4c]
L0099  str      w0, [x19, #0x50]
L0100  cbz      w8, L0126
L0101  mov      x0, x19
L0102  mov      x1, xzr
L0103  bl       BuffBaseFunc::get_Context
L0104  cbz      x0, L0129
L0105  ldr      x8, [x0, #0x78]
L0106  cbz      x8, L0129
L0107  adrp     x9, ext_00191
L0108  ldr      x9, [x9, #0xd00]
L0109  adrp     x21, ext_00184
L0110  ldr      x20, [x8, #0x58]
L0111  ldr      x0, [x9]
L0112  ldr      x21, [x21, #0xc30]
L0113  bl       ext_00004
L0114  ldr      x2, [x21]
L0115  mov      x1, x19
L0116  mov      x3, xzr
L0117  mov      x21, x0
L0118  bl       ext_00224
L0119  cbz      x20, L0129
L0120  ldp      x19, x30, [sp, #0x10]
L0121  mov      x0, x20
L0122  mov      x1, x21
L0123  mov      x2, xzr
L0124  ldp      x21, x20, [sp], #0x20
L0125  b        BattleGlobalEvent::AddBuffStackAddEventListener
L0126  ldp      x19, x30, [sp, #0x10]
L0127  ldp      x21, x20, [sp], #0x20
L0128  ret
L0129  bl       ext_00011
L0130  bl       ext_00012

; 98720  BuffFuncBuffStateReviseDamage::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xcca]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00191
L0007  ldr      x0, [x0, #0xd00]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xc30]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xc38]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xcca]
L0017  ldr      w8, [x19, #0x4c]
L0018  cbz      w8, L0042
L0019  mov      x0, x19
L0020  mov      x1, xzr
L0021  bl       BuffBaseFunc::get_Context
L0022  cbz      x0, L0050
L0023  ldr      x8, [x0, #0x78]
L0024  cbz      x8, L0050
L0025  adrp     x9, ext_00191
L0026  ldr      x9, [x9, #0xd00]
L0027  adrp     x21, ext_00184
L0028  ldr      x20, [x8, #0x58]
L0029  ldr      x0, [x9]
L0030  ldr      x21, [x21, #0xc30]
L0031  bl       ext_00004
L0032  ldr      x2, [x21]
L0033  mov      x1, x19
L0034  mov      x3, xzr
L0035  mov      x21, x0
L0036  bl       ext_00224
L0037  cbz      x20, L0050
L0038  mov      x0, x20
L0039  mov      x1, x21
L0040  mov      x2, xzr
L0041  bl       BattleGlobalEvent::RemoveBuffStackAddEventListener
L0042  ldr      x0, [x19, #0x58]
L0043  cbz      x0, L0050
L0044  adrp     x8, ext_00184
L0045  ldr      x8, [x8, #0xc38]
L0046  ldp      x19, x30, [sp, #0x10]
L0047  ldr      x1, [x8]
L0048  ldp      x21, x20, [sp], #0x20
L0049  b        ext_00225
L0050  bl       ext_00011

; 98721  BuffFuncBuffStateReviseDamage::ProcessDamage(target, damageInfo)
L0000  sub      sp, sp, #0x50
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x22, ext_00000
L0006  ldrb     w8, [x22, #0xccb]
L0007  mov      x21, x2
L0008  mov      x20, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0028
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xa50]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00023
L0015  ldr      x0, [x0, #0x40]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00017
L0018  ldr      x0, [x0, #0x958]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00017
L0021  ldr      x0, [x0, #0x980]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00017
L0024  ldr      x0, [x0, #0x960]
L0025  bl       ext_00002
L0026  mov      w8, #1
L0027  strb     w8, [x22, #0xccb]
L0028  mov      x0, x20
L0029  mov      x1, xzr
L0030  mov      x2, xzr
L0031  bl       ActorEntity::op_Inequality
L0032  tbz      w0, #0, L0116
L0033  cbz      x20, L0122
L0034  ldr      x0, [x20, #0xa0]
L0035  cbz      x0, L0122
L0036  ldr      w1, [x19, #0x38]
L0037  mov      x2, xzr
L0038  bl       BuffManger::GetBuffItem
L0039  mov      x22, x0
L0040  mov      x0, x20
L0041  mov      x1, xzr
L0042  bl       ActorEntity::get_ActorID
L0043  mov      w1, w0
L0044  mov      x0, x19
L0045  bl       BuffFuncBuffStateReviseDamage::GetAddStackRevise
L0046  mov      w23, w0
L0047  cbz      x22, L0062
L0048  adrp     x8, ext_00023
L0049  ldr      x8, [x8, #0x40]
L0050  ldp      w10, w24, [x19, #0x3c]
L0051  ldr      x0, [x8]
L0052  ldr      w8, [x22, #0x10]
L0053  ldr      w9, [x0, #0xe0]
L0054  mul      w25, w10, w8
L0055  cbnz     w9, L0057
L0056  bl       ext_00016
L0057  mov      w0, w25
L0058  mov      w1, w24
L0059  mov      x2, xzr
L0060  bl       ext_00226
L0061  add      w23, w0, w23
L0062  cbz      w23, L0086
L0063  cbz      x21, L0122
L0064  adrp     x8, ext_00001
L0065  ldr      x8, [x8, #0xa50]
L0066  ldp      x25, x24, [x21, #0x10]
L0067  ldr      x0, [x8]
L0068  ldr      w8, [x0, #0xe0]
L0069  cbnz     w8, L0071
L0070  bl       ext_00016
L0071  mov      x0, x25
L0072  mov      x1, x24
L0073  mov      w2, w23
L0074  mov      x3, xzr
L0075  bl       Int128::op_Multiply
L0076  mov      w2, #0x2710
L0077  mov      x3, xzr
L0078  bl       Int128::op_Division
L0079  mov      x2, x0
L0080  ldp      x0, x8, [x21, #0x10]
L0081  mov      x3, x1
L0082  mov      x4, xzr
L0083  mov      x1, x8
L0084  bl       Int128::op_Addition
L0085  stp      x0, x1, [x21, #0x10]
L0086  ldr      w8, [x19, #0x44]
L0087  cmp      w8, #1
L0088  b.lt     L0116
L0089  ldr      w8, [x19, #0x48]
L0090  cmp      w8, #1
L0091  b.lt     L0106
L0092  cbz      x22, L0116
L0093  adrp     x8, ext_00017
L0094  ldr      x8, [x8, #0x980]
L0095  ldr      w1, [x22, #0x10]
L0096  add      x0, sp, #8
L0097  str      xzr, [sp, #8]
L0098  ldr      x2, [x8]
L0099  bl       ext_00227
L0100  ldrb     w8, [sp, #8]
L0101  cbz      w8, L0116
L0102  ldr      w8, [sp, #0xc]
L0103  ldr      w9, [x19, #0x48]
L0104  cmp      w9, w8
L0105  b.gt     L0116
L0106  ldr      x0, [x20, #0xa0]
L0107  cbz      x0, L0122
L0108  ldr      x2, [x19, #0x20]
L0109  ldr      w1, [x19, #0x44]
L0110  mov      w3, wzr
L0111  mov      w4, wzr
L0112  mov      w5, wzr
L0113  mov      w6, wzr
L0114  mov      x7, xzr
L0115  bl       BuffManger::AddBuff
L0116  ldp      x19, x30, [sp, #0x40]
L0117  ldp      x21, x20, [sp, #0x30]
L0118  ldp      x23, x22, [sp, #0x20]
L0119  ldp      x25, x24, [sp, #0x10]
L0120  add      sp, sp, #0x50
L0121  ret
L0122  bl       ext_00011

; 98722  BuffFuncBuffStateReviseDamage::OnBuffStackAdd(target, buffID, addStackNum)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0xccc]
L0006  mov      w19, w3
L0007  mov      w22, w2
L0008  mov      x21, x1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x450]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x478]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x23, #0xccc]
L0019  mov      x0, x21
L0020  mov      x1, xzr
L0021  mov      x2, xzr
L0022  str      wzr, [sp, #0xc]
L0023  bl       ActorEntity::op_Equality
L0024  tbnz     w0, #0, L0054
L0025  cmp      w19, #1
L0026  b.lt     L0054
L0027  ldr      w8, [x20, #0x38]
L0028  cmp      w8, w22
L0029  b.ne     L0054
L0030  cbz      x21, L0059
L0031  mov      x0, x21
L0032  mov      x1, xzr
L0033  bl       ActorEntity::get_ActorID
L0034  str      wzr, [sp, #0xc]
L0035  ldr      x8, [x20, #0x58]
L0036  cbz      x8, L0059
L0037  adrp     x9, ext_00202
L0038  ldr      x9, [x9, #0x450]
L0039  mov      w21, w0
L0040  add      x2, sp, #0xc
L0041  mov      x0, x8
L0042  ldr      x3, [x9]
L0043  mov      w1, w21
L0044  bl       ext_00228
L0045  ldr      x0, [x20, #0x58]
L0046  cbz      x0, L0059
L0047  adrp     x8, ext_00202
L0048  ldr      x8, [x8, #0x478]
L0049  ldr      w9, [sp, #0xc]
L0050  mov      w1, w21
L0051  ldr      x3, [x8]
L0052  add      w2, w9, w19
L0053  bl       ext_00229
L0054  ldp      x19, x30, [sp, #0x30]
L0055  ldp      x21, x20, [sp, #0x20]
L0056  ldp      x23, x22, [sp, #0x10]
L0057  add      sp, sp, #0x40
L0058  ret
L0059  bl       ext_00011

; 98723  BuffFuncBuffStateReviseDamage::GetAddStackRevise(actorID)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xccd]
L0005  mov      w20, w1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0x450]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0x40]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xccd]
L0016  str      wzr, [sp, #0xc]
L0017  ldr      x0, [x19, #0x58]
L0018  cbz      x0, L0047
L0019  adrp     x8, ext_00202
L0020  ldr      x8, [x8, #0x450]
L0021  add      x2, sp, #0xc
L0022  mov      w1, w20
L0023  ldr      x3, [x8]
L0024  bl       ext_00228
L0025  tbz      w0, #0, L0042
L0026  ldr      w8, [sp, #0xc]
L0027  cmp      w8, #1
L0028  b.lt     L0042
L0029  adrp     x9, ext_00023
L0030  ldr      x9, [x9, #0x40]
L0031  ldp      w10, w19, [x19, #0x4c]
L0032  ldr      x0, [x9]
L0033  mul      w20, w10, w8
L0034  ldr      w9, [x0, #0xe0]
L0035  cbnz     w9, L0037
L0036  bl       ext_00016
L0037  mov      w0, w20
L0038  mov      w1, w19
L0039  mov      x2, xzr
L0040  bl       ext_00226
L0041  b        L0043
L0042  mov      w0, wzr
L0043  ldp      x19, x30, [sp, #0x20]
L0044  ldp      x21, x20, [sp, #0x10]
L0045  add      sp, sp, #0x30
L0046  ret
L0047  bl       ext_00011

; 98724  BuffFuncBuffStateReviseDamage::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00202
L0005  adrp     x20, ext_00202
L0006  ldrb     w8, [x21, #0xcce]
L0007  ldr      x22, [x22, #0x2b0]
L0008  ldr      x20, [x20, #0x2b8]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x2b8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x2b0]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xcce]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x1, [x20]
L0022  mov      x20, x0
L0023  bl       ext_00230
L0024  str      x20, [x19, #0x58]
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  mov      x1, xzr
L0029  ldr      x22, [sp], #0x30
L0030  b        BuffBaseFunc::.ctor
