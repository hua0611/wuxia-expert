; 98767  BuffFuncDie::OnCreate()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xcee]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0030
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0x508]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0xb28]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0xa28]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00184
L0017  ldr      x0, [x0, #0xc90]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00184
L0020  ldr      x0, [x0, #0xc98]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0x698]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00184
L0026  ldr      x0, [x0, #0xca0]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x20, #0xcee]
L0030  ldr      x8, [x19, #0x20]
L0031  cbz      x8, L0116
L0032  adrp     x9, ext_00023
L0033  ldr      x9, [x9, #0x508]
L0034  adrp     x21, ext_00184
L0035  ldr      x20, [x8, #0x200]
L0036  ldr      x0, [x9]
L0037  ldr      x21, [x21, #0xc98]
L0038  bl       ext_00004
L0039  ldr      x2, [x21]
L0040  mov      x1, x19
L0041  mov      x3, xzr
L0042  mov      x21, x0
L0043  bl       ext_00199
L0044  cbz      x20, L0116
L0045  adrp     x8, ext_00184
L0046  ldr      x8, [x8, #0xa28]
L0047  ldr      x3, [x19, #0x20]
L0048  mov      w1, #0x2c
L0049  mov      x0, x20
L0050  ldr      x4, [x8]
L0051  mov      x2, x21
L0052  bl       ext_00200
L0053  ldr      x8, [x19, #0x18]
L0054  cbz      x8, L0116
L0055  ldr      x8, [x8, #0x18]
L0056  cbz      x8, L0116
L0057  ldr      w9, [x8, #0x18]
L0058  cbz      w9, L0117
L0059  adrp     x21, ext_00001
L0060  ldr      x21, [x21, #0x698]
L0061  ldr      x20, [x8, #0x20]
L0062  ldr      x0, [x21]
L0063  ldr      w9, [x0, #0xe0]
L0064  cbnz     w9, L0066
L0065  bl       ext_00016
L0066  mov      w0, #0x2710
L0067  mov      x1, xzr
L0068  bl       FP::op_Implicit
L0069  mov      x1, x0
L0070  mov      x0, x20
L0071  mov      x2, xzr
L0072  bl       FP::op_Division
L0073  str      x0, [x19, #0x38]
L0074  ldr      x8, [x21]
L0075  mov      x2, xzr
L0076  ldr      x8, [x8, #0xb8]
L0077  ldr      x1, [x8, #0x58]
L0078  bl       FP::op_LessThanOrEqual
L0079  tbz      w0, #0, L0085
L0080  mov      x0, x19
L0081  ldp      x19, x30, [sp, #0x20]
L0082  ldp      x21, x20, [sp, #0x10]
L0083  ldr      x22, [sp], #0x30
L0084  b        BuffFuncDie::ActorDie
L0085  mov      x0, x19
L0086  mov      x1, xzr
L0087  bl       BuffBaseFunc::get_Context
L0088  cbz      x0, L0116
L0089  adrp     x8, ext_00023
L0090  ldr      x8, [x8, #0xb28]
L0091  ldr      x21, [x0, #0x58]
L0092  adrp     x22, ext_00184
L0093  ldr      x20, [x19, #0x38]
L0094  ldr      x0, [x8]
L0095  ldr      x22, [x22, #0xc90]
L0096  bl       ext_00004
L0097  ldr      x2, [x22]
L0098  mov      x1, x19
L0099  mov      x3, xzr
L0100  mov      x22, x0
L0101  bl       ext_00024
L0102  cbz      x21, L0116
L0103  adrp     x8, ext_00184
L0104  ldr      x8, [x8, #0xca0]
L0105  mov      x0, x21
L0106  mov      x2, x20
L0107  mov      x3, x22
L0108  ldr      x1, [x8]
L0109  mov      x4, xzr
L0110  bl       FTimerMgr::CreateOnceTimer
L0111  str      x0, [x19, #0x40]
L0112  ldp      x19, x30, [sp, #0x20]
L0113  ldp      x21, x20, [sp, #0x10]
L0114  ldr      x22, [sp], #0x30
L0115  ret
L0116  bl       ext_00011
L0117  bl       ext_00012

; 98768  BuffFuncDie::ActorDie()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xcef]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00184
L0007  ldr      x0, [x0, #0xca8]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xcef]
L0011  ldr      x0, [x19, #0x20]
L0012  cbz      x0, L0043
L0013  mov      w1, #1
L0014  mov      x2, xzr
L0015  bl       ActorEntity::TriggerDie
L0016  ldr      x9, [x19, #0x20]
L0017  cbz      x9, L0043
L0018  ldr      x8, [x19, #0x10]
L0019  cbz      x8, L0043
L0020  ldr      x0, [x9, #0xa0]
L0021  cbz      x0, L0043
L0022  ldr      w1, [x8, #0x14]
L0023  mov      x2, xzr
L0024  bl       BuffManger::RmvBuff
L0025  ldr      x2, [x19, #0x20]
L0026  cbz      x2, L0043
L0027  ldr      x0, [x2, #0x200]
L0028  cbz      x0, L0043
L0029  adrp     x20, ext_00184
L0030  ldr      x20, [x20, #0xca8]
L0031  mov      w1, #0x1b
L0032  ldr      x3, [x20]
L0033  bl       ext_00097
L0034  ldr      x2, [x19, #0x20]
L0035  cbz      x2, L0043
L0036  ldr      x0, [x2, #0x200]
L0037  cbz      x0, L0043
L0038  ldr      x3, [x20]
L0039  ldp      x19, x30, [sp, #0x10]
L0040  mov      w1, #0x2e
L0041  ldr      x20, [sp], #0x20
L0042  b        ext_00097
L0043  bl       ext_00011

; 98769  BuffFuncDie::OnChangeBuffStackNum(buffId)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0017
L0003  ldr      w8, [x8, #0x14]
L0004  cmp      w8, w1
L0005  b.ne     L0008
L0006  ldr      x8, [x0, #0x40]
L0007  cbz      x8, L0010
L0008  ldr      x30, [sp], #0x10
L0009  ret
L0010  ldr      x8, [x0, #0x20]
L0011  cbz      x8, L0017
L0012  ldr      x0, [x8, #0xa0]
L0013  cbz      x0, L0017
L0014  mov      x2, xzr
L0015  ldr      x30, [sp], #0x10
L0016  b        BuffManger::RmvBuff
L0017  bl       ext_00011

; 98770  BuffFuncDie::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xcf0]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00023
L0007  ldr      x0, [x0, #0x508]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xa38]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xc98]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xcf0]
L0017  mov      x0, x19
L0018  mov      x1, xzr
L0019  bl       BuffBaseFunc::get_Context
L0020  cbz      x0, L0050
L0021  ldr      x0, [x0, #0x58]
L0022  cbz      x0, L0050
L0023  add      x1, x19, #0x40
L0024  mov      x2, xzr
L0025  bl       FTimerMgr::DestroyTimer
L0026  ldr      x8, [x19, #0x20]
L0027  cbz      x8, L0050
L0028  adrp     x9, ext_00023
L0029  ldr      x9, [x9, #0x508]
L0030  adrp     x21, ext_00184
L0031  ldr      x20, [x8, #0x200]
L0032  ldr      x0, [x9]
L0033  ldr      x21, [x21, #0xc98]
L0034  bl       ext_00004
L0035  ldr      x2, [x21]
L0036  mov      x1, x19
L0037  mov      x3, xzr
L0038  mov      x21, x0
L0039  bl       ext_00199
L0040  cbz      x20, L0050
L0041  adrp     x8, ext_00184
L0042  ldr      x8, [x8, #0xa38]
L0043  ldp      x19, x30, [sp, #0x10]
L0044  mov      w1, #0x2c
L0045  mov      x0, x20
L0046  ldr      x3, [x8]
L0047  mov      x2, x21
L0048  ldp      x21, x20, [sp], #0x20
L0049  b        ext_00201
L0050  bl       ext_00011

; 98771  BuffFuncDie::.ctor()
L0000  mov      x1, xzr
L0001  b        BuffBaseFunc::.ctor
