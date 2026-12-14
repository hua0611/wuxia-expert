; 48039  C4Game.DaySignInItem::OnClickReceiveBtn
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0xec0]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0x518]
L0008  bl       ext_0002
L0009  adrp     x0, ext_0003
L0010  ldr      x0, [x0, #0xd00]
L0011  bl       ext_0002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xec0]
L0014  adrp     x20, ext_0003
L0015  ldrb     w8, [x19, #0x150]
L0016  ldr      x20, [x20, #0xd00]
L0017  cbz      w8, L0026
L0018  ldr      x0, [x20]
L0019  bl       ext_0004
L0020  cbz      x0, L0047
L0021  ldr      w1, [x19, #0x144]
L0022  ldp      x19, x30, [sp, #0x10]
L0023  mov      x2, xzr
L0024  ldp      x21, x20, [sp], #0x20
L0025  b        SevenDaySignInNetMgr::NoviceSevenDaySignInGetBootyReq@M10674
L0026  adrp     x8, ext_0001
L0027  ldr      x8, [x8, #0x518]
L0028  ldr      x0, [x8]
L0029  bl       ext_0005
L0030  ldr      x8, [x20]
L0031  mov      x21, x0
L0032  mov      x0, x8
L0033  bl       ext_0004
L0034  cbz      x21, L0047
L0035  mov      x20, x0
L0036  mov      x0, x21
L0037  mov      x1, xzr
L0038  bl       SevenDaySignInDataMgr::get_SevenDayCurrSignRound@M10655
L0039  cbz      x20, L0047
L0040  ldr      w2, [x19, #0x144]
L0041  ldp      x19, x30, [sp, #0x10]
L0042  mov      w1, w0
L0043  mov      x0, x20
L0044  mov      x3, xzr
L0045  ldp      x21, x20, [sp], #0x20
L0046  b        SevenDaySignInNetMgr::SevenDaySignInGetBootyReq@M10672
L0047  bl       ext_0006

; 48042  C4Game.DaySignInItem::RefreshNoviceSevenDaySignInDta
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  adrp     x22, ext_0001
L0005  adrp     x20, ext_0002
L0006  ldrb     w8, [x21, #0xec3]
L0007  ldr      x22, [x22, #0x518]
L0008  ldr      x20, [x20, #0xd8]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0028
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0x518]
L0013  bl       ext_0003
L0014  adrp     x0, ext_0002
L0015  ldr      x0, [x0, #0xd8]
L0016  bl       ext_0003
L0017  adrp     x0, ext_0004
L0018  ldr      x0, [x0, #0xaf8]
L0019  bl       ext_0003
L0020  adrp     x0, ext_0002
L0021  ldr      x0, [x0, #0xff0]
L0022  bl       ext_0003
L0023  adrp     x0, ext_0004
L0024  ldr      x0, [x0, #0xb38]
L0025  bl       ext_0003
L0026  mov      w8, #1
L0027  strb     w8, [x21, #0xec3]
L0028  ldr      x0, [x22]
L0029  bl       ext_0005
L0030  ldr      x8, [x20]
L0031  mov      x20, x0
L0032  mov      x0, x8
L0033  bl       ext_0005
L0034  cbz      x0, L0094
L0035  ldr      x8, [x0, #0x48]
L0036  cbz      x8, L0094
L0037  adrp     x9, ext_0002
L0038  ldr      x9, [x9, #0xff0]
L0039  ldr      w21, [x8, #0x24]
L0040  ldr      x0, [x9]
L0041  ldr      w9, [x0, #0xe0]
L0042  cbnz     w9, L0044
L0043  bl       ext_0006
L0044  mov      x0, xzr
L0045  bl       TimeUtil::GetServerSeconds@M2622
L0046  mov      w1, w0
L0047  mov      w0, w21
L0048  mov      w2, wzr
L0049  mov      x3, xzr
L0050  bl       TimeUtil::GetSpanDay@M2640
L0051  cbz      x20, L0094
L0052  ldr      w1, [x19, #0x144]
L0053  adrp     x22, ext_0004
L0054  ldr      x22, [x22, #0xaf8]
L0055  mov      w21, w0
L0056  mov      x0, x20
L0057  mov      x2, xzr
L0058  bl       SevenDaySignInDataMgr::GetNoviceSevenDaySignInDayIsReceive@M10663
L0059  and      w8, w0, #1
L0060  strb     w8, [x19, #0x141]
L0061  tbz      w0, #0, L0064
L0062  mov      w8, wzr
L0063  b        L0068
L0064  ldr      w8, [x19, #0x144]
L0065  add      w9, w21, #1
L0066  cmp      w9, w8
L0067  cset     w8, ge
L0068  strb     w8, [x19, #0x140]
L0069  ldr      x0, [x22]
L0070  bl       ext_0007
L0071  cbz      x0, L0094
L0072  mov      w1, #0x1e
L0073  mov      x2, xzr
L0074  bl       RedNoteMgr::GetRedNoteItem@M19514
L0075  cbz      x0, L0094
L0076  adrp     x8, ext_0004
L0077  ldr      x8, [x8, #0xb38]
L0078  ldrsw    x1, [x19, #0x144]
L0079  mov      x3, xzr
L0080  ldr      x2, [x8]
L0081  bl       RedNoteBaseItem::GetDynamicChild@M19481
L0082  ldr      x8, [x19, #0x158]
L0083  cbz      x8, L0094
L0084  mov      x1, x0
L0085  mov      w2, #3
L0086  mov      x0, x8
L0087  mov      x3, xzr
L0088  bl       RedNoteIcon::Bind@M31153
L0089  mov      x0, x19
L0090  ldp      x19, x30, [sp, #0x20]
L0091  ldp      x21, x20, [sp, #0x10]
L0092  ldr      x22, [sp], #0x30
L0093  b        DaySignInItem::RefreshInfo@M48046
L0094  bl       ext_0008

; 48043  C4Game.DaySignInItem::InitNoviceSevenDaySignInDta
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      w8, #1
L0003  strb     w8, [x0, #0x150]
L0004  cbz      x2, L0016
L0005  mov      w20, w1
L0006  mov      x19, x0
L0007  add      x1, x0, #0x148
L0008  mov      x0, x2
L0009  mov      x2, xzr
L0010  bl       ext_0000
L0011  str      w20, [x19, #0x144]
L0012  mov      x0, x19
L0013  ldp      x19, x30, [sp, #0x10]
L0014  ldr      x20, [sp], #0x20
L0015  b        DaySignInItem::RefreshNoviceSevenDaySignInDta@M48042
L0016  bl       ext_0001

; 48044  C4Game.DaySignInItem::RefreshSevenDaySignInDta
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_0000
L0004  adrp     x21, ext_0001
L0005  ldrb     w8, [x20, #0xec4]
L0006  ldr      x21, [x21, #0x518]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0x518]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0003
L0013  ldr      x0, [x0, #0xaf8]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0003
L0016  ldr      x0, [x0, #0xb38]
L0017  bl       ext_0002
L0018  mov      w8, #1
L0019  strb     w8, [x20, #0xec4]
L0020  ldr      x0, [x21]
L0021  bl       ext_0004
L0022  cbz      x0, L0084
L0023  ldr      w21, [x19, #0x144]
L0024  mov      x1, xzr
L0025  mov      x20, x0
L0026  bl       SevenDaySignInDataMgr::get_SevenDayCurrSignDayIdx@M10653
L0027  cmp      w21, w0
L0028  b.ge     L0031
L0029  mov      w8, #1
L0030  b        L0043
L0031  mov      x0, x20
L0032  mov      x1, xzr
L0033  bl       SevenDaySignInDataMgr::get_SevenDayTodayBootyIsReceived@M10654
L0034  tbz      w0, #0, L0042
L0035  ldr      w21, [x19, #0x144]
L0036  mov      x0, x20
L0037  mov      x1, xzr
L0038  bl       SevenDaySignInDataMgr::get_SevenDayCurrSignDayIdx@M10653
L0039  cmp      w21, w0
L0040  cset     w8, eq
L0041  b        L0043
L0042  mov      w8, wzr
L0043  adrp     x21, ext_0003
L0044  ldr      x21, [x21, #0xaf8]
L0045  mov      x0, x20
L0046  mov      x1, xzr
L0047  strb     w8, [x19, #0x141]
L0048  bl       SevenDaySignInDataMgr::get_SevenDayTodayBootyIsReceived@M10654
L0049  tbz      w0, #0, L0052
L0050  mov      w8, wzr
L0051  b        L0058
L0052  ldr      w22, [x19, #0x144]
L0053  mov      x0, x20
L0054  mov      x1, xzr
L0055  bl       SevenDaySignInDataMgr::get_SevenDayCurrSignDayIdx@M10653
L0056  cmp      w22, w0
L0057  cset     w8, eq
L0058  strb     w8, [x19, #0x140]
L0059  ldr      x0, [x21]
L0060  bl       ext_0005
L0061  cbz      x0, L0084
L0062  mov      w1, #0x1d
L0063  mov      x2, xzr
L0064  bl       RedNoteMgr::GetRedNoteItem@M19514
L0065  cbz      x0, L0084
L0066  adrp     x8, ext_0003
L0067  ldr      x8, [x8, #0xb38]
L0068  ldrsw    x1, [x19, #0x144]
L0069  mov      x3, xzr
L0070  ldr      x2, [x8]
L0071  bl       RedNoteBaseItem::GetDynamicChild@M19481
L0072  ldr      x8, [x19, #0x158]
L0073  cbz      x8, L0084
L0074  mov      x1, x0
L0075  mov      w2, #3
L0076  mov      x0, x8
L0077  mov      x3, xzr
L0078  bl       RedNoteIcon::Bind@M31153
L0079  mov      x0, x19
L0080  ldp      x19, x30, [sp, #0x20]
L0081  ldp      x21, x20, [sp, #0x10]
L0082  ldr      x22, [sp], #0x30
L0083  b        DaySignInItem::RefreshInfo@M48046
L0084  bl       ext_0006

; 48045  C4Game.DaySignInItem::InitSevenDaySignInDta
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  strb     wzr, [x0, #0x150]
L0003  cbz      x2, L0015
L0004  mov      w20, w1
L0005  mov      x19, x0
L0006  add      x1, x0, #0x148
L0007  mov      x0, x2
L0008  mov      x2, xzr
L0009  bl       ext_0000
L0010  str      w20, [x19, #0x144]
L0011  mov      x0, x19
L0012  ldp      x19, x30, [sp, #0x10]
L0013  ldr      x20, [sp], #0x20
L0014  b        DaySignInItem::RefreshSevenDaySignInDta@M48044
L0015  bl       ext_0001

; 48046  C4Game.DaySignInItem::RefreshInfo
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_0000
L0004  ldrb     w8, [x20, #0xec5]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0027
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0xe28]
L0009  bl       ext_0002
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0x640]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0x708]
L0015  bl       ext_0002
L0016  adrp     x0, ext_0003
L0017  ldr      x0, [x0, #0x88]
L0018  bl       ext_0002
L0019  adrp     x0, ext_0004
L0020  ldr      x0, [x0, #0x8d8]
L0021  bl       ext_0002
L0022  adrp     x0, ext_0005
L0023  ldr      x0, [x0, #0xc70]
L0024  bl       ext_0002
L0025  mov      w8, #1
L0026  strb     w8, [x20, #0xec5]
L0027  ldr      x20, [x19, #0x138]
L0028  cbz      x20, L0049
L0029  ldr      x21, [x19, #0x148]
L0030  cbz      x21, L0049
L0031  adrp     x8, ext_0001
L0032  ldr      x8, [x8, #0xe28]
L0033  ldr      x0, [x8]
L0034  ldr      w8, [x0, #0xe0]
L0035  cbnz     w8, L0037
L0036  bl       ext_0006
L0037  mov      w2, #1
L0038  mov      x0, x21
L0039  mov      w1, wzr
L0040  mov      x3, xzr
L0041  bl       ProtoUtil::GetAwardItemByIdx@M19375
L0042  mov      x1, x0
L0043  mov      w2, #1
L0044  mov      w3, #1
L0045  mov      x0, x20
L0046  mov      w4, wzr
L0047  mov      x5, xzr
L0048  bl       RewardItemNew::InitItem@M31326
L0049  ldr      x20, [x19, #0x100]
L0050  add      x0, x19, #0x144
L0051  mov      x1, xzr
L0052  bl       ext_0007
L0053  cbz      x20, L0150
L0054  ldr      x8, [x20]
L0055  mov      x1, x0
L0056  mov      x0, x20
L0057  ldr      x9, [x8, #0x5e8]
L0058  ldr      x2, [x8, #0x5f0]
L0059  blr      x9
L0060  ldrb     w8, [x19, #0x140]
L0061  ldr      x0, [x19, #0x108]
L0062  cbz      w8, L0068
L0063  ldrb     w8, [x19, #0x141]
L0064  cmp      w8, #0
L0065  cset     w1, eq
L0066  cbnz     x0, L0070
L0067  b        L0150
L0068  mov      w1, wzr
L0069  cbz      x0, L0150
L0070  mov      x2, xzr
L0071  bl       ext_0008
L0072  ldr      x0, [x19, #0x128]
L0073  cbz      x0, L0150
L0074  mov      x1, xzr
L0075  bl       ext_0009
L0076  ldrb     w8, [x19, #0x140]
L0077  cbz      w8, L0083
L0078  ldrb     w8, [x19, #0x141]
L0079  cmp      w8, #0
L0080  cset     w1, eq
L0081  cbnz     x0, L0085
L0082  b        L0150
L0083  mov      w1, wzr
L0084  cbz      x0, L0150
L0085  mov      x2, xzr
L0086  bl       ext_0008
L0087  ldr      x0, [x19, #0x120]
L0088  cbz      x0, L0150
L0089  ldrb     w1, [x19, #0x141]
L0090  adrp     x20, ext_0003
L0091  adrp     x21, ext_0001
L0092  ldr      x20, [x20, #0x88]
L0093  ldr      x21, [x21, #0x640]
L0094  mov      x2, xzr
L0095  bl       ext_0008
L0096  ldrb     w8, [x19, #0x141]
L0097  ldr      x20, [x20]
L0098  cbz      w8, L0107
L0099  ldr      x0, [x21]
L0100  bl       ext_0010
L0101  cbz      x0, L0150
L0102  mov      w1, #0x10f7
L0103  movk     w1, #0x141, lsl #16
L0104  mov      x2, xzr
L0105  bl       TextConfigMgr::GetText@M19652
L0106  b        L0119
L0107  ldr      x0, [x21]
L0108  ldrb     w22, [x19, #0x140]
L0109  bl       ext_0010
L0110  cbz      x0, L0150
L0111  cbz      w22, L0146
L0112  adrp     x20, ext_0004
L0113  ldr      x20, [x20, #0x8d8]
L0114  mov      w1, #0xdab3
L0115  movk     w1, #0x132, lsl #16
L0116  mov      x2, xzr
L0117  bl       TextConfigMgr::GetText@M19652
L0118  ldr      x20, [x20]
L0119  mov      x1, x0
L0120  ldr      x0, [x19, #0x118]
L0121  cbz      x0, L0150
L0122  ldr      x8, [x0]
L0123  adrp     x21, ext_0001
L0124  ldr      x9, [x8, #0x5e8]
L0125  ldr      x2, [x8, #0x5f0]
L0126  ldr      x21, [x21, #0x708]
L0127  blr      x9
L0128  ldr      x0, [x21]
L0129  ldr      x19, [x19, #0x118]
L0130  ldr      w8, [x0, #0xe0]
L0131  cbnz     w8, L0133
L0132  bl       ext_0006
L0133  mov      x0, x20
L0134  mov      w1, wzr
L0135  mov      x2, xzr
L0136  bl       UICommonCfg::ParseColor@M22333
L0137  cbz      x19, L0150
L0138  ldr      x8, [x19]
L0139  mov      x0, x19
L0140  ldp      x19, x30, [sp, #0x20]
L0141  ldp      x21, x20, [sp, #0x10]
L0142  ldr      x2, [x8, #0x2a8]
L0143  ldr      x1, [x8, #0x2b0]
L0144  ldr      x22, [sp], #0x30
L0145  br       x2
L0146  mov      w8, #0x10f7
L0147  movk     w8, #0x141, lsl #16
L0148  add      w1, w8, #0x6b7
L0149  b        L0104
L0150  bl       ext_0011
