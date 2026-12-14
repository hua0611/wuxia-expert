; 41547  C4Game.MainLvPageComingBackBtn::CheckFuncOpen
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  adrp     x21, ext_0001
L0004  ldrb     w8, [x20, #0xb9d]
L0005  ldr      x21, [x21, #0x178]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_0002
L0009  ldr      x0, [x0, #0xfe8]
L0010  bl       ext_0003
L0011  adrp     x0, ext_0002
L0012  ldr      x0, [x0, #0xff0]
L0013  bl       ext_0003
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0x178]
L0016  bl       ext_0003
L0017  adrp     x0, ext_0004
L0018  ldr      x0, [x0, #0xb30]
L0019  bl       ext_0003
L0020  mov      w8, #1
L0021  strb     w8, [x20, #0xb9d]
L0022  ldr      x0, [x21]
L0023  bl       ext_0005
L0024  cbz      x0, L0089
L0025  ldr      w1, [x19, #0xfc]
L0026  mov      w2, wzr
L0027  mov      x3, xzr
L0028  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0029  mov      w20, wzr
L0030  tbz      w0, #0, L0049
L0031  adrp     x20, ext_0004
L0032  ldr      x20, [x20, #0xb30]
L0033  ldr      x0, [x20]
L0034  bl       ext_0006
L0035  cbz      x0, L0089
L0036  mov      w1, #0x123
L0037  mov      x2, xzr
L0038  bl       ActivityDataMgr::IsActivtyOpen@M2701
L0039  tbz      w0, #0, L0042
L0040  mov      w20, #1
L0041  b        L0049
L0042  ldr      x0, [x20]
L0043  bl       ext_0006
L0044  cbz      x0, L0089
L0045  mov      w1, #0x12c
L0046  mov      x2, xzr
L0047  bl       ActivityDataMgr::IsActivtyOpen@M2701
L0048  mov      w20, w0
L0049  ldr      x0, [x19, #0x10]
L0050  cbz      x0, L0089
L0051  and      w1, w20, #1
L0052  mov      x2, xzr
L0053  bl       ext_0007
L0054  tbz      w20, #0, L0086
L0055  adrp     x19, ext_0002
L0056  ldr      x19, [x19, #0xfe8]
L0057  ldr      x0, [x19]
L0058  bl       ext_0008
L0059  cbz      x0, L0089
L0060  adrp     x20, ext_0002
L0061  ldr      x20, [x20, #0xff0]
L0062  mov      x1, xzr
L0063  bl       ComingBackDataMgr::CheckDailyMissionRedPoint@M13111
L0064  ldr      x0, [x20]
L0065  bl       ext_0005
L0066  cbz      x0, L0089
L0067  mov      x1, xzr
L0068  bl       SelectZhanLingDataMgr::UpdateRedNote@M11644
L0069  ldr      x0, [x19]
L0070  bl       ext_0008
L0071  cbz      x0, L0089
L0072  mov      x1, xzr
L0073  bl       ComingBackDataMgr::RefreshShopRedNote@M13092
L0074  ldr      x0, [x19]
L0075  bl       ext_0008
L0076  cbz      x0, L0089
L0077  mov      x1, xzr
L0078  bl       ComingBackDataMgr::RefreshLimitGiftRedNote@M13085
L0079  ldr      x0, [x19]
L0080  bl       ext_0008
L0081  cbz      x0, L0089
L0082  ldp      x19, x30, [sp, #0x10]
L0083  mov      x1, xzr
L0084  ldp      x21, x20, [sp], #0x20
L0085  b        ComingBackDataMgr::RefreshOnlineRewardActRed@M13124
L0086  ldp      x19, x30, [sp, #0x10]
L0087  ldp      x21, x20, [sp], #0x20
L0088  ret
L0089  bl       ext_0009
