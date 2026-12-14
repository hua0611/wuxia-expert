; 5581  C4Game.DataCenterSys::get_CurPlayerData
L0000  ldr      x0, [x0, #0x48]
L0001  ret

; 5585  C4Game.DataCenterSys::InitOther
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_0000
L0004  adrp     x21, ext_0001
L0005  ldrb     w8, [x20, #0x3c6]
L0006  ldr      x21, [x21, #0xe30]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0038
L0009  adrp     x0, ext_0002
L0010  ldr      x0, [x0, #0xb40]
L0011  bl       ext_0003
L0012  adrp     x0, ext_0002
L0013  ldr      x0, [x0, #0xf20]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0x948]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0001
L0019  ldr      x0, [x0, #0xe30]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0005
L0022  ldr      x0, [x0, #0x5e8]
L0023  bl       ext_0003
L0024  adrp     x0, ext_0006
L0025  ldr      x0, [x0, #0x708]
L0026  bl       ext_0003
L0027  adrp     x0, ext_0002
L0028  ldr      x0, [x0, #0xf28]
L0029  bl       ext_0003
L0030  adrp     x0, ext_0001
L0031  ldr      x0, [x0, #0xff0]
L0032  bl       ext_0003
L0033  adrp     x0, ext_0001
L0034  ldr      x0, [x0, #0x708]
L0035  bl       ext_0003
L0036  mov      w8, #1
L0037  strb     w8, [x20, #0x3c6]
L0038  ldr      x0, [x21]
L0039  bl       ext_0007
L0040  cbz      x0, L0103
L0041  adrp     x22, ext_0001
L0042  adrp     x21, ext_0006
L0043  adrp     x20, ext_0005
L0044  ldr      x22, [x22, #0x708]
L0045  ldr      x21, [x21, #0x708]
L0046  ldr      x20, [x20, #0x5e8]
L0047  mov      x1, xzr
L0048  bl       ClientGm::Init@M36189
L0049  ldr      x0, [x22]
L0050  ldr      w8, [x0, #0xe0]
L0051  cbnz     w8, L0053
L0052  bl       ext_0008
L0053  mov      x0, xzr
L0054  bl       UICommonCfg::Init@M22323
L0055  ldr      x0, [x21]
L0056  bl       ext_0007
L0057  ldr      x0, [x20]
L0058  bl       ext_0007
L0059  cbz      x0, L0103
L0060  adrp     x20, ext_0004
L0061  ldr      x20, [x20, #0x948]
L0062  mov      x1, xzr
L0063  bl       MissionNetMgr::RegCmdHandle@M8836
L0064  ldr      x0, [x20]
L0065  bl       ext_0007
L0066  cbz      x0, L0103
L0067  adrp     x20, ext_0002
L0068  ldr      x20, [x20, #0xf20]
L0069  mov      x1, xzr
L0070  bl       AdDataMgr::Init@M2757
L0071  ldr      x0, [x20]
L0072  bl       ext_0009
L0073  cbz      x0, L0103
L0074  ldr      x8, [x0]
L0075  adrp     x20, ext_0002
L0076  ldp      x9, x1, [x8, #0x1a8]
L0077  ldr      x20, [x20, #0xf28]
L0078  blr      x9
L0079  ldr      x0, [x20]
L0080  bl       ext_0007
L0081  cbz      x0, L0103
L0082  adrp     x20, ext_0002
L0083  adrp     x21, ext_0001
L0084  ldr      x20, [x20, #0xb40]
L0085  ldr      x21, [x21, #0xff0]
L0086  mov      x1, xzr
L0087  bl       RedNodeDataMgr::Init@M10072
L0088  ldr      x0, [x20]
L0089  bl       ext_0010
L0090  mov      x1, xzr
L0091  mov      x20, x0
L0092  bl       ChargeMgr::.ctor@M4032
L0093  str      x20, [x19, #0x20]
L0094  ldr      x0, [x21]
L0095  ldr      w8, [x0, #0xe0]
L0096  cbnz     w8, L0098
L0097  bl       ext_0008
L0098  ldp      x19, x30, [sp, #0x20]
L0099  ldp      x21, x20, [sp, #0x10]
L0100  mov      x0, xzr
L0101  ldr      x22, [sp], #0x30
L0102  b        TimeUtil::InitServerTimeZone@M2620
L0103  bl       ext_0011

; 5600  C4Game.DataCenterSys::HandleNotifySvrTime
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0x3d3]
L0007  ldr      x21, [x21, #0xfd8]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0026
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0xfd8]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0x998]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0004
L0019  ldr      x0, [x0, #0xff0]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0002
L0022  ldr      x0, [x0, #0xe08]
L0023  bl       ext_0003
L0024  mov      w8, #1
L0025  strb     w8, [x23, #0x3d3]
L0026  ldr      x0, [x22]
L0027  adrp     x22, ext_0004
L0028  ldr      x21, [x21]
L0029  ldr      w8, [x0, #0xe0]
L0030  ldr      x22, [x22, #0x998]
L0031  cbnz     w8, L0033
L0032  bl       ext_0005
L0033  mov      x0, x21
L0034  mov      x1, xzr
L0035  bl       ext_0006
L0036  ldr      x8, [x22]
L0037  mov      x21, x0
L0038  ldr      w9, [x8, #0xe0]
L0039  cbnz     w9, L0042
L0040  mov      x0, x8
L0041  bl       ext_0005
L0042  mov      w0, w20
L0043  mov      x1, x19
L0044  mov      x2, x21
L0045  mov      x3, xzr
L0046  bl       DodUtil::CheckHaveError@M2462
L0047  tbz      w0, #0, L0052
L0048  ldp      x19, x30, [sp, #0x20]
L0049  ldp      x21, x20, [sp, #0x10]
L0050  ldp      x23, x22, [sp], #0x30
L0051  ret
L0052  cbz      x19, L0071
L0053  ldr      x8, [x19, #0x18]
L0054  cbz      x8, L0071
L0055  ldr      x8, [x8, #0xc0]
L0056  cbz      x8, L0071
L0057  adrp     x9, ext_0004
L0058  ldr      x9, [x9, #0xff0]
L0059  ldp      w20, w19, [x8, #0x10]
L0060  ldr      x0, [x9]
L0061  ldr      w9, [x0, #0xe0]
L0062  cbnz     w9, L0064
L0063  bl       ext_0005
L0064  mov      x0, x20
L0065  mov      w1, w19
L0066  ldp      x19, x30, [sp, #0x20]
L0067  ldp      x21, x20, [sp, #0x10]
L0068  mov      x2, xzr
L0069  ldp      x23, x22, [sp], #0x30
L0070  b        TimeUtil::SetServerTime@M2621
L0071  bl       ext_0007

; 5607  C4Game.DataCenterSys::InitOnLoginSuccess
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  adrp     x21, ext_0001
L0004  ldrb     w8, [x20, #0x3da]
L0005  ldr      x21, [x21, #0xaf8]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0049
L0008  adrp     x0, ext_0002
L0009  ldr      x0, [x0, #0x338]
L0010  bl       ext_0003
L0011  adrp     x0, ext_0004
L0012  ldr      x0, [x0, #0xe8]
L0013  bl       ext_0003
L0014  adrp     x0, ext_0005
L0015  ldr      x0, [x0, #0x3c8]
L0016  bl       ext_0003
L0017  adrp     x0, ext_0006
L0018  ldr      x0, [x0, #0x4d0]
L0019  bl       ext_0003
L0020  adrp     x0, ext_0007
L0021  ldr      x0, [x0, #0x758]
L0022  bl       ext_0003
L0023  adrp     x0, ext_0007
L0024  ldr      x0, [x0, #0xdf0]
L0025  bl       ext_0003
L0026  adrp     x0, ext_0001
L0027  ldr      x0, [x0, #0xaf8]
L0028  bl       ext_0003
L0029  adrp     x0, ext_0007
L0030  ldr      x0, [x0, #0x178]
L0031  bl       ext_0003
L0032  adrp     x0, ext_0008
L0033  ldr      x0, [x0, #0xf00]
L0034  bl       ext_0003
L0035  adrp     x0, ext_0009
L0036  ldr      x0, [x0, #0x568]
L0037  bl       ext_0003
L0038  adrp     x0, ext_0010
L0039  ldr      x0, [x0, #0xd60]
L0040  bl       ext_0003
L0041  adrp     x0, ext_0011
L0042  ldr      x0, [x0, #0x948]
L0043  bl       ext_0003
L0044  adrp     x0, ext_0005
L0045  ldr      x0, [x0, #0x5e8]
L0046  bl       ext_0003
L0047  mov      w8, #1
L0048  strb     w8, [x20, #0x3da]
L0049  ldr      x0, [x21]
L0050  bl       ext_0012
L0051  cbz      x0, L0140
L0052  adrp     x20, ext_0004
L0053  ldr      x20, [x20, #0xe8]
L0054  mov      x1, xzr
L0055  bl       RedNoteMgr::OnLoginSuccess@M19512
L0056  ldr      x0, [x20]
L0057  bl       ext_0013
L0058  cbz      x0, L0140
L0059  adrp     x20, ext_0007
L0060  ldr      x20, [x20, #0x178]
L0061  mov      x1, xzr
L0062  bl       HeadDataMgr::OnLoginData@M7242
L0063  ldr      x0, [x20]
L0064  bl       ext_0012
L0065  cbz      x0, L0140
L0066  adrp     x20, ext_0002
L0067  ldr      x20, [x20, #0x338]
L0068  mov      x1, xzr
L0069  bl       FuncOpenMgr::ReqFuncOpenData@M18487
L0070  ldr      x0, [x20]
L0071  bl       ext_0013
L0072  cbz      x0, L0140
L0073  adrp     x20, ext_0007
L0074  ldr      x20, [x20, #0x758]
L0075  mov      x1, xzr
L0076  bl       FriendMgr::OnLoginData@M7070
L0077  ldr      x0, [x20]
L0078  bl       ext_0012
L0079  cbz      x0, L0140
L0080  adrp     x20, ext_0010
L0081  ldr      x20, [x20, #0xd60]
L0082  mov      x1, xzr
L0083  bl       ShopDataMgr::OnLoginData@M10729
L0084  ldr      x0, [x20]
L0085  bl       ext_0012
L0086  cbz      x0, L0140
L0087  adrp     x20, ext_0007
L0088  ldr      x20, [x20, #0xdf0]
L0089  mov      x1, xzr
L0090  bl       HeroPictureBookDataMgr::OnLoginData@M7587
L0091  ldr      x0, [x20]
L0092  bl       ext_0012
L0093  cbz      x0, L0140
L0094  adrp     x20, ext_0011
L0095  ldr      x20, [x20, #0x948]
L0096  mov      x1, xzr
L0097  bl       HeroDrawAtlasDataMgr::OnLoginData@M19050
L0098  ldr      x0, [x20]
L0099  bl       ext_0014
L0100  cbz      x0, L0140
L0101  adrp     x20, ext_0005
L0102  ldr      x20, [x20, #0x3c8]
L0103  mov      x1, xzr
L0104  bl       AdDataMgr::OnLoginSuccess@M2758
L0105  ldr      x0, [x20]
L0106  bl       ext_0012
L0107  cbz      x0, L0140
L0108  adrp     x20, ext_0009
L0109  ldr      x20, [x20, #0x568]
L0110  mov      x1, xzr
L0111  bl       HeroSealDataMgr::OnLoginSuccess@M7414
L0112  ldr      x0, [x20]
L0113  bl       ext_0012
L0114  cbz      x0, L0140
L0115  adrp     x20, ext_0008
L0116  ldr      x20, [x20, #0xf00]
L0117  mov      x1, xzr
L0118  bl       MidAutumnFestivalActDataMgr::OnLoginSuccess@M8474
L0119  ldr      x0, [x20]
L0120  bl       ext_0012
L0121  cbz      x0, L0140
L0122  adrp     x20, ext_0006
L0123  adrp     x21, ext_0005
L0124  ldr      x20, [x20, #0x4d0]
L0125  ldr      x21, [x21, #0x5e8]
L0126  mov      x1, xzr
L0127  bl       MoneyShopDataMgr::OnLoginSuccess@M22681
L0128  ldr      x0, [x20]
L0129  bl       ext_0012
L0130  mov      x1, x0
L0131  mov      x0, x19
L0132  bl       DataCenterSys::InitModule@M5584
L0133  ldr      x0, [x21]
L0134  bl       ext_0014
L0135  cbz      x0, L0140
L0136  ldp      x19, x30, [sp, #0x10]
L0137  mov      x1, xzr
L0138  ldp      x21, x20, [sp], #0x20
L0139  b        GameApp::RoleLogin@M18435
L0140  bl       ext_0015
