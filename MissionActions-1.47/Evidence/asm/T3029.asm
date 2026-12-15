; 28684  C4Game.PVPLoseResultPage::Init
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_0000
L0004  adrp     x21, ext_0001
L0005  ldrb     w8, [x22, #0x90]
L0006  ldr      x21, [x21, #0xe28]
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0021
L0010  adrp     x0, ext_0002
L0011  ldr      x0, [x0, #0x10]
L0012  bl       ext_0003
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0xe28]
L0015  bl       ext_0003
L0016  adrp     x0, ext_0004
L0017  ldr      x0, [x0, #0xd8]
L0018  bl       ext_0003
L0019  mov      w8, #1
L0020  strb     w8, [x22, #0x90]
L0021  ldr      x0, [x21]
L0022  adrp     x23, ext_0002
L0023  adrp     x22, ext_0004
L0024  add      x21, x19, #0xc0
L0025  ldr      w8, [x0, #0xe0]
L0026  ldr      x23, [x23, #0x10]
L0027  ldr      x22, [x22, #0xd8]
L0028  cbnz     w8, L0030
L0029  bl       ext_0005
L0030  ldr      x2, [x23]
L0031  mov      x0, x20
L0032  mov      x1, x21
L0033  bl       ext_0006
L0034  ldr      x0, [x22]
L0035  bl       ext_0007
L0036  cbz      x20, L0075
L0037  ldr      x8, [x20, #0x18]
L0038  cbz      x8, L0075
L0039  cbz      x0, L0075
L0040  ldr      w1, [x8, #0x10]
L0041  mov      x2, xzr
L0042  bl       LevelCfgMgr::GetChapterCfgByLevelId@M2150
L0043  ldr      x8, [x19, #0xc8]
L0044  str      x0, [x19, #0x100]
L0045  cbz      x8, L0075
L0046  mov      x0, x8
L0047  mov      x1, x20
L0048  mov      x2, xzr
L0049  bl       CommResultWinInfoCom::Init@M28518
L0050  ldr      x0, [x19, #0xd0]
L0051  cbz      x0, L0075
L0052  bl       CommResultLoseStrengthWayCom::Init@M28556
L0053  ldr      x0, [x19, #0xd8]
L0054  cbz      x0, L0075
L0055  ldr      x1, [x19, #0xc0]
L0056  bl       CommResultWinRewardCom::Init@M28534
L0057  ldr      x8, [x19, #0x100]
L0058  cbz      x8, L0070
L0059  ldr      w8, [x8, #0x18]
L0060  sub      w8, w8, #0x17
L0061  cmp      w8, #1
L0062  b.hi     L0070
L0063  ldr      x8, [x19, #0xd8]
L0064  cbz      x8, L0075
L0065  ldr      x0, [x8, #0x10]
L0066  cbz      x0, L0075
L0067  mov      w1, wzr
L0068  mov      x2, xzr
L0069  bl       ext_0008
L0070  mov      x0, x19
L0071  ldp      x19, x30, [sp, #0x20]
L0072  ldp      x21, x20, [sp, #0x10]
L0073  ldp      x23, x22, [sp], #0x30
L0074  b        PVPLoseResultPage::ShowOrHideCommonClickTips@M28685
L0075  bl       ext_0009
