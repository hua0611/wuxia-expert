; 41635  C4Game.MainLvPageHeroWelfareMainBtn::CheckFuncOpen
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_0000
L0004  adrp     x21, ext_0001
L0005  ldrb     w8, [x20, #0xbd0]
L0006  ldr      x21, [x21, #0x178]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_0002
L0010  ldr      x0, [x0, #0xbb8]
L0011  bl       ext_0003
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x178]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0xb30]
L0017  bl       ext_0003
L0018  mov      w8, #1
L0019  strb     w8, [x20, #0xbd0]
L0020  ldr      x0, [x21]
L0021  bl       ext_0005
L0022  cbz      x0, L0101
L0023  ldr      w1, [x19, #0xfc]
L0024  adrp     x22, ext_0004
L0025  ldr      x22, [x22, #0xb30]
L0026  mov      w2, wzr
L0027  mov      x3, xzr
L0028  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0029  mov      w20, wzr
L0030  tbz      w0, #0, L0038
L0031  ldr      x0, [x22]
L0032  bl       ext_0006
L0033  cbz      x0, L0101
L0034  mov      w1, #0x3e
L0035  mov      x2, xzr
L0036  bl       ActivityDataMgr::IsActivtyOpen@M2701
L0037  and      w20, w0, #1
L0038  ldr      x0, [x21]
L0039  bl       ext_0005
L0040  cbz      x0, L0101
L0041  mov      w1, #0x25c
L0042  mov      w2, wzr
L0043  mov      x3, xzr
L0044  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0045  mov      w23, wzr
L0046  tbz      w0, #0, L0054
L0047  ldr      x0, [x22]
L0048  bl       ext_0006
L0049  cbz      x0, L0101
L0050  mov      w1, #0x25
L0051  mov      x2, xzr
L0052  bl       ActivityDataMgr::IsActivtyOpen@M2701
L0053  and      w23, w0, #1
L0054  ldr      x0, [x21]
L0055  bl       ext_0005
L0056  cbz      x0, L0101
L0057  mov      w1, #0x133
L0058  mov      w2, wzr
L0059  mov      x3, xzr
L0060  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0061  mov      w8, wzr
L0062  tbz      w0, #0, L0081
L0063  ldr      x0, [x22]
L0064  bl       ext_0006
L0065  cbz      x0, L0101
L0066  mov      w1, #0xa
L0067  mov      x2, xzr
L0068  bl       ActivityDataMgr::IsActivtyOpen@M2701
L0069  tbz      w0, #0, L0080
L0070  adrp     x8, ext_0002
L0071  ldr      x8, [x8, #0xbb8]
L0072  ldr      x0, [x8]
L0073  bl       ext_0007
L0074  cbz      x0, L0101
L0075  mov      x1, xzr
L0076  bl       WelfareDataMgr::IsSignInEnd@M14208
L0077  mvn      w8, w0
L0078  and      w8, w8, #1
L0079  b        L0081
L0080  mov      w8, wzr
L0081  ldr      x0, [x19, #0x10]
L0082  cbz      x0, L0101
L0083  orr      w9, w23, w20
L0084  orr      w20, w9, w8
L0085  mov      w1, w20
L0086  mov      x2, xzr
L0087  bl       ext_0008
L0088  cbz      w20, L0097
L0089  ldr      x8, [x19]
L0090  mov      x0, x19
L0091  ldp      x19, x30, [sp, #0x20]
L0092  ldp      x21, x20, [sp, #0x10]
L0093  ldr      x2, [x8, #0x358]
L0094  ldr      x1, [x8, #0x360]
L0095  ldp      x23, x22, [sp], #0x30
L0096  br       x2
L0097  ldp      x19, x30, [sp, #0x20]
L0098  ldp      x21, x20, [sp, #0x10]
L0099  ldp      x23, x22, [sp], #0x30
L0100  ret
L0101  bl       ext_0009

; 41636  C4Game.MainLvPageHeroWelfareMainBtn::RefreshRedPoint
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_0000
L0003  adrp     x20, ext_0001
L0004  ldrb     w8, [x21, #0xbd1]
L0005  ldr      x20, [x20, #0xbb8]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0xbb8]
L0010  bl       ext_0002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xbd1]
L0013  ldr      x0, [x20]
L0014  ldr      x19, [x19, #0x110]
L0015  bl       ext_0003
L0016  cbz      x0, L0036
L0017  mov      x1, xzr
L0018  bl       WelfareDataMgr::CheckHeroRecruitRed@M14269
L0019  tbz      w0, #0, L0023
L0020  mov      w0, #1
L0021  cbnz     x19, L0030
L0022  b        L0036
L0023  ldr      x0, [x20]
L0024  bl       ext_0003
L0025  cbz      x0, L0036
L0026  mov      w1, wzr
L0027  mov      x2, xzr
L0028  bl       WelfareDataMgr::IsCanSignIn@M14209
L0029  cbz      x19, L0036
L0030  and      w1, w0, #1
L0031  mov      x0, x19
L0032  ldp      x19, x30, [sp, #0x10]
L0033  mov      x2, xzr
L0034  ldp      x21, x20, [sp], #0x20
L0035  b        ext_0004
L0036  bl       ext_0005
