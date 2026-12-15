; 34690  C4Game.FaBaoMiJiUpLvPage::OnClickUpLevelBtn
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_0000
L0006  ldrb     w8, [x20, #0x8b]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0x100]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x3c0]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0003
L0016  ldr      x0, [x0, #0xc98]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0004
L0019  ldr      x0, [x0, #0x4e8]
L0020  bl       ext_0002
L0021  mov      w8, #1
L0022  strb     w8, [x20, #0x8b]
L0023  ldr      x8, [x19, #0x158]
L0024  cbz      x8, L0120
L0025  ldrb     w8, [x8, #0x1c]
L0026  cmp      w8, #1
L0027  b.ne     L0120
L0028  ldr      x8, [x19, #0x180]
L0029  cbz      x8, L0086
L0030  adrp     x25, ext_0001
L0031  adrp     x24, ext_0001
L0032  adrp     x23, ext_0003
L0033  adrp     x22, ext_0004
L0034  ldr      x25, [x25, #0x3c0]
L0035  ldr      x24, [x24, #0x100]
L0036  ldr      x23, [x23, #0xc98]
L0037  ldr      x22, [x22, #0x4e8]
L0038  mov      w26, #4
L0039  ldr      x9, [x8, #0x28]
L0040  cbz      x9, L0086
L0041  ldr      w10, [x9, #0x18]
L0042  sub      x21, x26, #4
L0043  cmp      w21, w10
L0044  b.ge     L0087
L0045  cmp      w21, w10
L0046  b.hs     L0138
L0047  ldr      x8, [x9, x26, lsl #3]
L0048  cbz      x8, L0086
L0049  ldr      w20, [x8, #0x10]
L0050  cbz      w20, L0065
L0051  ldr      x0, [x24]
L0052  ldr      w21, [x8, #0x14]
L0053  ldr      w9, [x0, #0xe0]
L0054  cbnz     w9, L0056
L0055  bl       ext_0005
L0056  mov      w2, #1
L0057  mov      w0, w20
L0058  mov      w1, w21
L0059  mov      x3, xzr
L0060  mov      x4, xzr
L0061  bl       ActorHelper::CheckItemEnough@M7
L0062  tbz      w0, #0, L0126
L0063  ldr      x8, [x19, #0x180]
L0064  b        L0084
L0065  ldr      x0, [x25]
L0066  bl       ext_0006
L0067  cbz      x0, L0086
L0068  ldr      w1, [x19, #0x148]
L0069  mov      x2, xzr
L0070  bl       FaBaoNewDataMgr::GetCostSum@M6834
L0071  ldr      x8, [x19, #0x180]
L0072  cbz      x8, L0086
L0073  ldr      x9, [x8, #0x28]
L0074  cbz      x9, L0086
L0075  ldr      w10, [x9, #0x18]
L0076  cmp      w21, w10
L0077  b.hs     L0138
L0078  ldr      x9, [x9, x26, lsl #3]
L0079  cbz      x9, L0086
L0080  ldr      w9, [x9, #0x14]
L0081  sxtw     x10, w0
L0082  cmp      x10, x9
L0083  b.lt     L0126
L0084  add      x26, x26, #1
L0085  cbnz     x8, L0039
L0086  bl       ext_0007
L0087  ldr      w20, [x8, #0x20]
L0088  cbz      w20, L0101
L0089  ldr      x0, [x24]
L0090  ldr      w21, [x8, #0x24]
L0091  ldr      w9, [x0, #0xe0]
L0092  cbnz     w9, L0094
L0093  bl       ext_0005
L0094  mov      w2, #1
L0095  mov      w0, w20
L0096  mov      w1, w21
L0097  mov      x3, xzr
L0098  mov      x4, xzr
L0099  bl       ActorHelper::CheckCurrencyEnough@M10
L0100  tbz      w0, #0, L0120
L0101  ldr      x0, [x23]
L0102  bl       ext_0006
L0103  cbz      x0, L0086
L0104  ldr      w2, [x19, #0x170]
L0105  ldr      w1, [x19, #0x148]
L0106  mov      x3, xzr
L0107  bl       FaBaoNewNetMgr::FaBaoNewLvUpReq@M6850
L0108  mov      x0, xzr
L0109  bl       UISys::get_Mgr@M26000
L0110  cbz      x0, L0086
L0111  ldr      x1, [x22]
L0112  bl       ext_0008
L0113  cbz      x0, L0120
L0114  ldp      x19, x30, [sp, #0x40]
L0115  ldp      x21, x20, [sp, #0x30]
L0116  ldp      x23, x22, [sp, #0x20]
L0117  ldp      x25, x24, [sp, #0x10]
L0118  ldr      x26, [sp], #0x50
L0119  b        FaBaoMiJiUI::PlayEffect@M34674
L0120  ldp      x19, x30, [sp, #0x40]
L0121  ldp      x21, x20, [sp, #0x30]
L0122  ldp      x23, x22, [sp, #0x20]
L0123  ldp      x25, x24, [sp, #0x10]
L0124  ldr      x26, [sp], #0x50
L0125  ret
L0126  mov      x0, xzr
L0127  bl       UISys::get_Mgr@M26000
L0128  cbz      x0, L0086
L0129  ldp      x19, x30, [sp, #0x40]
L0130  ldp      x21, x20, [sp, #0x30]
L0131  ldp      x23, x22, [sp, #0x20]
L0132  ldp      x25, x24, [sp, #0x10]
L0133  mov      w1, #0x3d24
L0134  movk     w1, #0x141, lsl #16
L0135  mov      x2, xzr
L0136  ldr      x26, [sp], #0x50
L0137  b        UIManager::ShowTipMsg@M307
L0138  bl       ext_0009

; 34697  C4Game.FaBaoMiJiUpLvPage::RefreshPageByUIParams
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0x90]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0x3c0]
L0008  bl       ext_0002
L0009  adrp     x0, ext_0003
L0010  ldr      x0, [x0, #0x2b0]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0004
L0013  ldr      x0, [x0, #0x140]
L0014  bl       ext_0002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0x90]
L0017  mov      x0, x19
L0018  mov      x1, xzr
L0019  bl       ChildPageBase::get_ShareData1@M48272
L0020  cbz      x0, L0054
L0021  adrp     x9, ext_0003
L0022  ldr      x9, [x9, #0x2b0]
L0023  ldr      x8, [x0]
L0024  ldr      x1, [x9]
L0025  ldrb     w10, [x8, #0x130]
L0026  ldrb     w9, [x1, #0x130]
L0027  cmp      w10, w9
L0028  b.lo     L0058
L0029  ldr      x8, [x8, #0xc8]
L0030  add      x8, x8, x9, lsl #3
L0031  ldur     x8, [x8, #-8]
L0032  cmp      x8, x1
L0033  b.ne     L0058
L0034  ldr      w8, [x0, #0x10]
L0035  adrp     x9, ext_0004
L0036  ldr      x9, [x9, #0x140]
L0037  str      w8, [x19, #0x148]
L0038  ldr      x0, [x9]
L0039  bl       ext_0005
L0040  cbz      x0, L0059
L0041  ldr      w1, [x19, #0x148]
L0042  adrp     x20, ext_0001
L0043  ldr      x20, [x20, #0x3c0]
L0044  mov      x2, xzr
L0045  bl       FaBaoNewConfigMgr::GetFaBaoBaseConfig@M4898
L0046  str      x0, [x19, #0x150]
L0047  ldr      x0, [x20]
L0048  bl       ext_0006
L0049  cbz      x0, L0059
L0050  ldr      w1, [x19, #0x148]
L0051  mov      x2, xzr
L0052  bl       FaBaoNewDataMgr::GetFaBaoNewData@M6802
L0053  str      x0, [x19, #0x158]
L0054  mov      x0, x19
L0055  ldp      x19, x30, [sp, #0x10]
L0056  ldr      x20, [sp], #0x20
L0057  b        FaBaoMiJiUpLvPage::RefreshPage@M34698
L0058  bl       ext_0007
L0059  bl       ext_0008

; 34698  C4Game.FaBaoMiJiUpLvPage::RefreshPage
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0x91]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0x140]
L0008  bl       ext_0002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x91]
L0011  ldr      x8, [x19, #0x150]
L0012  cbz      x8, L0054
L0013  ldr      x0, [x19, #0x138]
L0014  cbz      x0, L0078
L0015  ldr      w1, [x19, #0x148]
L0016  adrp     x21, ext_0001
L0017  ldr      x21, [x21, #0x140]
L0018  mov      w2, wzr
L0019  mov      w3, wzr
L0020  bl       FaBaoHeadItem::Init@M34530
L0021  ldr      x8, [x19, #0x158]
L0022  cbz      x8, L0025
L0023  ldrh     w20, [x8, #0x16]
L0024  b        L0026
L0025  mov      w20, wzr
L0026  ldr      x0, [x21]
L0027  bl       ext_0003
L0028  ldr      x8, [x19, #0x150]
L0029  cbz      x8, L0078
L0030  cbz      x0, L0078
L0031  ldr      w2, [x19, #0x148]
L0032  ldr      w1, [x8, #0x24]
L0033  mov      w3, w20
L0034  mov      x4, xzr
L0035  bl       FaBaoNewConfigMgr::GetFaBaoUpgradeConfig@M4905
L0036  str      x0, [x19, #0x180]
L0037  cbz      x0, L0054
L0038  ldr      x8, [x19, #0x158]
L0039  cbz      x8, L0057
L0040  ldrb     w8, [x8, #0x1c]
L0041  cbz      w8, L0057
L0042  ldr      x0, [x19, #0x110]
L0043  cbz      x0, L0078
L0044  mov      x1, xzr
L0045  bl       ext_0004
L0046  cbz      x0, L0078
L0047  mov      w1, #1
L0048  mov      x2, xzr
L0049  bl       ext_0005
L0050  ldr      x0, [x19, #0x120]
L0051  cbz      x0, L0078
L0052  mov      w1, wzr
L0053  b        L0068
L0054  ldp      x19, x30, [sp, #0x10]
L0055  ldp      x21, x20, [sp], #0x20
L0056  ret
L0057  ldr      x0, [x19, #0x110]
L0058  cbz      x0, L0078
L0059  mov      x1, xzr
L0060  bl       ext_0004
L0061  cbz      x0, L0078
L0062  mov      w1, wzr
L0063  mov      x2, xzr
L0064  bl       ext_0005
L0065  ldr      x0, [x19, #0x120]
L0066  cbz      x0, L0078
L0067  mov      w1, #1
L0068  mov      x2, xzr
L0069  bl       ext_0005
L0070  mov      x0, x19
L0071  bl       FaBaoMiJiUpLvPage::RefreshSkilllDesc@M34704
L0072  mov      x0, x19
L0073  bl       FaBaoMiJiUpLvPage::RefreshAttrList@M34703
L0074  mov      x0, x19
L0075  ldp      x19, x30, [sp, #0x10]
L0076  ldp      x21, x20, [sp], #0x20
L0077  b        FaBaoMiJiUpLvPage::RefreshLevelUpArea@M34700
L0078  bl       ext_0006

; 34700  C4Game.FaBaoMiJiUpLvPage::RefreshLevelUpArea
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0x93]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0x140]
L0008  bl       ext_0002
L0009  adrp     x0, ext_0003
L0010  ldr      x0, [x0, #0x640]
L0011  bl       ext_0002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0x93]
L0014  adrp     x8, ext_0001
L0015  ldr      x9, [x19, #0x158]
L0016  ldr      x8, [x8, #0x140]
L0017  cbz      x9, L0020
L0018  ldrh     w21, [x9, #0x14]
L0019  b        L0021
L0020  mov      w21, #1
L0021  ldr      x0, [x8]
L0022  bl       ext_0004
L0023  ldr      x9, [x19, #0x150]
L0024  cbz      x9, L0084
L0025  ldr      x8, [x19, #0x180]
L0026  cbz      x8, L0084
L0027  cbz      x0, L0084
L0028  ldr      w8, [x8, #0x18]
L0029  ldr      w1, [x9, #0x24]
L0030  ldr      w2, [x19, #0x148]
L0031  mov      x4, xzr
L0032  add      w3, w8, #1
L0033  bl       FaBaoNewConfigMgr::GetFaBaoUpgradeConfig@M4905
L0034  mov      x20, x0
L0035  cbz      x0, L0040
L0036  ldr      w8, [x20, #0x1c]
L0037  cmp      x21, x8
L0038  cset     w8, lo
L0039  b        L0041
L0040  mov      w8, wzr
L0041  ldr      x0, [x19, #0x128]
L0042  cmp      x20, #0
L0043  cset     w9, eq
L0044  cbz      x0, L0084
L0045  orr      w21, w8, w9
L0046  mov      w1, w21
L0047  mov      x2, xzr
L0048  bl       ext_0005
L0049  ldr      x0, [x19, #0xf0]
L0050  cbz      x0, L0084
L0051  cmp      w21, #0
L0052  cset     w1, eq
L0053  mov      x2, xzr
L0054  bl       ext_0005
L0055  cbz      w21, L0078
L0056  adrp     x8, ext_0003
L0057  ldr      x8, [x8, #0x640]
L0058  ldr      x19, [x19, #0x130]
L0059  ldr      x0, [x8]
L0060  bl       ext_0004
L0061  cbz      x0, L0084
L0062  mov      w8, #0x1720
L0063  movk     w8, #0x141, lsl #16
L0064  orr      w9, w8, #1
L0065  cmp      x20, #0
L0066  csel     w1, w8, w9, eq
L0067  mov      x2, xzr
L0068  bl       TextConfigMgr::GetText@M19652
L0069  cbz      x19, L0084
L0070  ldr      x8, [x19]
L0071  mov      x1, x0
L0072  mov      x0, x19
L0073  ldp      x19, x30, [sp, #0x10]
L0074  ldr      x3, [x8, #0x5e8]
L0075  ldr      x2, [x8, #0x5f0]
L0076  ldp      x21, x20, [sp], #0x20
L0077  br       x3
L0078  mov      x0, x19
L0079  bl       FaBaoMiJiUpLvPage::RefreshCostMaterial@M34702
L0080  mov      x0, x19
L0081  ldp      x19, x30, [sp, #0x10]
L0082  ldp      x21, x20, [sp], #0x20
L0083  b        FaBaoMiJiUpLvPage::RefreshCostCoin@M34701
L0084  bl       ext_0006

; 34701  C4Game.FaBaoMiJiUpLvPage::RefreshCostCoin
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_0000
L0005  ldrb     w8, [x20, #0x94]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0xd8]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0003
L0012  ldr      x0, [x0, #0x830]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0003
L0015  ldr      x0, [x0, #0x838]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0003
L0018  ldr      x0, [x0, #0x840]
L0019  bl       ext_0002
L0020  mov      w8, #1
L0021  strb     w8, [x20, #0x94]
L0022  ldr      x8, [x19, #0x180]
L0023  cbz      x8, L0082
L0024  adrp     x9, ext_0003
L0025  ldr      x9, [x9, #0x840]
L0026  ldr      w8, [x8, #0x20]
L0027  ldr      x1, [x19, #0x168]
L0028  ldr      x3, [x19, #0x108]
L0029  ldr      x5, [x9]
L0030  cmp      w8, #0
L0031  cset     w2, ne
L0032  mov      x0, x19
L0033  mov      x4, xzr
L0034  bl       ext_0004
L0035  ldr      x8, [x19, #0x168]
L0036  cbz      x8, L0082
L0037  adrp     x23, ext_0001
L0038  adrp     x24, ext_0003
L0039  ldr      x23, [x23, #0xd8]
L0040  ldr      x24, [x24, #0x838]
L0041  mov      w20, wzr
L0042  ldr      w8, [x8, #0x18]
L0043  cmp      w20, w8
L0044  b.ge     L0083
L0045  ldr      x8, [x19, #0x180]
L0046  cbz      x8, L0082
L0047  ldr      x0, [x23]
L0048  ldr      w21, [x8, #0x20]
L0049  bl       ext_0005
L0050  cbz      x0, L0082
L0051  ldr      x0, [x0, #0x48]
L0052  cbz      x0, L0082
L0053  mov      w1, w21
L0054  mov      x2, xzr
L0055  bl       PlayerData::GetMoney@M9474
L0056  ldr      x8, [x19, #0x168]
L0057  cbz      x8, L0082
L0058  ldr      x2, [x24]
L0059  mov      w22, w0
L0060  mov      x0, x8
L0061  mov      w1, w20
L0062  bl       ext_0006
L0063  ldr      x8, [x19, #0x180]
L0064  cbz      x8, L0082
L0065  cbz      x0, L0082
L0066  ldr      w3, [x8, #0x24]
L0067  mov      w1, w21
L0068  mov      w2, w22
L0069  mov      x4, xzr
L0070  bl       CostItem::RefreshData@M30291
L0071  ldr      x0, [x19, #0x168]
L0072  cbz      x0, L0082
L0073  ldr      x2, [x24]
L0074  mov      w1, w20
L0075  bl       ext_0006
L0076  cbz      x0, L0082
L0077  mov      x1, xzr
L0078  bl       CostItem::AddOutline@M30284
L0079  ldr      x8, [x19, #0x168]
L0080  add      w20, w20, #1
L0081  cbnz     x8, L0042
L0082  bl       ext_0007
L0083  ldp      x19, x30, [sp, #0x30]
L0084  ldp      x21, x20, [sp, #0x20]
L0085  ldp      x23, x22, [sp, #0x10]
L0086  ldr      x24, [sp], #0x40
L0087  ret

; 34702  C4Game.FaBaoMiJiUpLvPage::RefreshCostMaterial
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_0000
L0004  ldrb     w8, [x20, #0x95]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0x6b8]
L0009  bl       ext_0002
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0x6c0]
L0012  bl       ext_0002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0x95]
L0015  ldr      x8, [x19, #0x180]
L0016  cbz      x8, L0094
L0017  str      wzr, [x19, #0x170]
L0018  ldr      x8, [x8, #0x28]
L0019  cbz      x8, L0088
L0020  adrp     x9, ext_0001
L0021  ldr      x9, [x9, #0x6c0]
L0022  ldr      x1, [x19, #0x160]
L0023  ldp      x3, x4, [x19, #0xf8]
L0024  ldr      w2, [x8, #0x18]
L0025  ldr      x5, [x9]
L0026  mov      x0, x19
L0027  bl       ext_0003
L0028  ldr      x8, [x19, #0x180]
L0029  cbz      x8, L0088
L0030  adrp     x21, ext_0001
L0031  ldr      x21, [x21, #0x6b8]
L0032  mov      w22, #4
L0033  ldr      x8, [x8, #0x28]
L0034  cbz      x8, L0088
L0035  ldr      w9, [x8, #0x18]
L0036  sub      x20, x22, #4
L0037  cmp      w20, w9
L0038  b.ge     L0089
L0039  cmp      w20, w9
L0040  b.hs     L0098
L0041  ldr      x8, [x8, x22, lsl #3]
L0042  cbz      x8, L0088
L0043  ldr      w9, [x8, #0x10]
L0044  cbz      w9, L0062
L0045  ldr      x0, [x19, #0x160]
L0046  cbz      x0, L0088
L0047  ldr      x2, [x21]
L0048  mov      w1, w20
L0049  bl       ext_0004
L0050  ldr      x8, [x19, #0x180]
L0051  cbz      x8, L0088
L0052  ldr      x8, [x8, #0x28]
L0053  cbz      x8, L0088
L0054  ldr      w9, [x8, #0x18]
L0055  cmp      w20, w9
L0056  b.hs     L0098
L0057  cbz      x0, L0088
L0058  ldr      x1, [x8, x22, lsl #3]
L0059  mov      x2, xzr
L0060  bl       FaBaoMiJiLevelUpCostItem::Init@M34709
L0061  b        L0085
L0062  ldr      w8, [x8, #0x14]
L0063  ldr      x0, [x19, #0x160]
L0064  str      w8, [x19, #0x170]
L0065  cbz      x0, L0088
L0066  ldr      x2, [x21]
L0067  mov      w1, w20
L0068  bl       ext_0004
L0069  cbz      x0, L0088
L0070  ldr      w8, [x19, #0x170]
L0071  mov      x2, xzr
L0072  cmp      w8, #0
L0073  cset     w1, ne
L0074  bl       UIWindowBase::Show@M22530
L0075  ldr      x0, [x19, #0x160]
L0076  cbz      x0, L0088
L0077  ldr      x2, [x21]
L0078  mov      w1, w20
L0079  bl       ext_0004
L0080  cbz      x0, L0088
L0081  ldr      w2, [x19, #0x170]
L0082  ldr      w1, [x19, #0x148]
L0083  mov      x3, xzr
L0084  bl       FaBaoMiJiLevelUpCostItem::InitJueSelect@M34710
L0085  ldr      x8, [x19, #0x180]
L0086  add      x22, x22, #1
L0087  cbnz     x8, L0033
L0088  bl       ext_0005
L0089  mov      x0, x19
L0090  ldp      x19, x30, [sp, #0x20]
L0091  ldp      x21, x20, [sp, #0x10]
L0092  ldr      x22, [sp], #0x30
L0093  b        FaBaoMiJiUpLvPage::RefreshRed@M34699
L0094  ldp      x19, x30, [sp, #0x20]
L0095  ldp      x21, x20, [sp, #0x10]
L0096  ldr      x22, [sp], #0x30
L0097  ret
L0098  bl       ext_0006
