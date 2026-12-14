; 42604  C4Game.WeeklyMissionPage::OnCreate
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0xe5f]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #8]
L0008  bl       ext_0002
L0009  adrp     x0, ext_0003
L0010  ldr      x0, [x0, #0xf90]
L0011  bl       ext_0002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xe5f]
L0014  ldr      x0, [x19, #0x10]
L0015  cbz      x0, L0058
L0016  adrp     x8, ext_0001
L0017  ldr      x8, [x8, #8]
L0018  adrp     x21, ext_0003
L0019  ldr      x1, [x8]
L0020  ldr      x21, [x21, #0xf90]
L0021  bl       ext_0004
L0022  str      x0, [x19, #0x128]
L0023  mov      x20, x0
L0024  ldr      x0, [x21]
L0025  ldr      w8, [x0, #0xe0]
L0026  cbnz     w8, L0028
L0027  bl       ext_0005
L0028  mov      x0, x20
L0029  mov      x1, xzr
L0030  mov      x2, xzr
L0031  bl       ext_0006
L0032  tbz      w0, #0, L0038
L0033  ldr      x0, [x19, #0x128]
L0034  cbz      x0, L0058
L0035  mov      w1, #1
L0036  mov      x2, xzr
L0037  bl       ext_0007
L0038  ldr      x0, [x19, #0xd8]
L0039  cbz      x0, L0058
L0040  mov      w1, wzr
L0041  mov      x2, xzr
L0042  bl       ext_0008
L0043  ldr      x0, [x19, #0x100]
L0044  cbz      x0, L0058
L0045  mov      w1, wzr
L0046  mov      x2, xzr
L0047  bl       ext_0008
L0048  mov      x0, x19
L0049  bl       WeeklyMissionPage::InitContentSize@M42610
L0050  mov      x0, x19
L0051  bl       WeeklyMissionPage::CreateTextCountdown@M42608
L0052  mov      x0, x19
L0053  bl       WeeklyMissionPage::CreateBoxTip@M42609
L0054  mov      x0, x19
L0055  ldp      x19, x30, [sp, #0x10]
L0056  ldp      x21, x20, [sp], #0x20
L0057  b        WeeklyMissionPage::Refresh@M42611
L0058  bl       ext_0009

; 42608  C4Game.WeeklyMissionPage::CreateTextCountdown
L0000  sub      sp, sp, #0x60
L0001  str      d8, [sp, #0x20]
L0002  stp      x23, x22, [sp, #0x30]
L0003  stp      x21, x20, [sp, #0x40]
L0004  stp      x19, x30, [sp, #0x50]
L0005  adrp     x20, ext_0000
L0006  ldrb     w8, [x20, #0xe61]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0026
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0x910]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x6f0]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0x918]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0003
L0019  ldr      x0, [x0, #0xff0]
L0020  bl       ext_0002
L0021  adrp     x0, ext_0004
L0022  ldr      x0, [x0, #0xd70]
L0023  bl       ext_0002
L0024  mov      w8, #1
L0025  strb     w8, [x20, #0xe61]
L0026  str      xzr, [sp, #0x28]
L0027  stp      xzr, xzr, [sp, #0x10]
L0028  ldr      x8, [x19, #0x108]
L0029  cbnz     x8, L0144
L0030  adrp     x8, ext_0003
L0031  ldr      x8, [x8, #0xff0]
L0032  adrp     x23, ext_0001
L0033  ldr      x0, [x8]
L0034  ldr      w8, [x0, #0xe0]
L0035  ldr      x23, [x23, #0x6f0]
L0036  cbnz     w8, L0038
L0037  bl       ext_0005
L0038  mov      w0, wzr
L0039  mov      x1, xzr
L0040  bl       TimeUtil::GetSvrDateTime@M2625
L0041  str      x0, [sp, #0x28]
L0042  mov      x0, xzr
L0043  bl       TimeUtil::GetTodayWeekDay@M2632
L0044  ldr      x8, [x23]
L0045  mov      w20, w0
L0046  ldr      w9, [x8, #0xe0]
L0047  cbnz     w9, L0050
L0048  mov      x0, x8
L0049  bl       ext_0005
L0050  add      x0, sp, #0x28
L0051  mov      x1, xzr
L0052  bl       DateTime::get_Year@M72294
L0053  mov      w21, w0
L0054  add      x0, sp, #0x28
L0055  mov      x1, xzr
L0056  bl       DateTime::get_Month@M72289
L0057  mov      w22, w0
L0058  add      x0, sp, #0x28
L0059  mov      x1, xzr
L0060  bl       DateTime::get_Day@M72280
L0061  mov      w3, w0
L0062  mov      w8, #1
L0063  add      x0, sp, #0x18
L0064  mov      w4, #5
L0065  mov      w1, w21
L0066  mov      w2, w22
L0067  mov      w5, wzr
L0068  mov      w6, wzr
L0069  mov      w7, wzr
L0070  str      xzr, [sp, #8]
L0071  str      w8, [sp]
L0072  bl       DateTime::.ctor@M72253
L0073  cmp      w20, #1
L0074  b.ne     L0086
L0075  ldr      x0, [x23]
L0076  ldr      w8, [x0, #0xe0]
L0077  cbnz     w8, L0079
L0078  bl       ext_0005
L0079  add      x0, sp, #0x28
L0080  mov      x1, xzr
L0081  bl       DateTime::get_Hour@M72284
L0082  cmp      w0, #4
L0083  b.gt     L0086
L0084  ldr      x20, [sp, #0x18]
L0085  b        L0098
L0086  ldr      x0, [x23]
L0087  ldr      w8, [x0, #0xe0]
L0088  cbnz     w8, L0090
L0089  bl       ext_0005
L0090  mov      w8, #8
L0091  sub      w8, w8, w20
L0092  scvtf    d0, w8
L0093  add      x0, sp, #0x18
L0094  mov      x1, xzr
L0095  bl       DateTime::AddDays@M72259
L0096  mov      x20, x0
L0097  str      x0, [sp, #0x18]
L0098  ldr      x0, [x23]
L0099  adrp     x23, ext_0001
L0100  ldr      x21, [sp, #0x28]
L0101  ldr      w8, [x0, #0xe0]
L0102  ldr      x23, [x23, #0x918]
L0103  cbnz     w8, L0105
L0104  bl       ext_0005
L0105  adrp     x22, ext_0001
L0106  ldr      x22, [x22, #0x910]
L0107  mov      x0, x20
L0108  mov      x1, x21
L0109  mov      x2, xzr
L0110  bl       DateTime::op_Subtraction@M72310
L0111  ldr      x8, [x23]
L0112  str      x0, [sp, #0x10]
L0113  ldr      w9, [x8, #0xe0]
L0114  cbnz     w9, L0117
L0115  mov      x0, x8
L0116  bl       ext_0005
L0117  adrp     x20, ext_0004
L0118  ldr      x20, [x20, #0xd70]
L0119  add      x0, sp, #0x10
L0120  mov      x1, xzr
L0121  bl       TimeSpan::get_TotalSeconds@M73241
L0122  ldr      x0, [x22]
L0123  mov      v8.16b, v0.16b
L0124  ldr      w8, [x0, #0xe0]
L0125  cbnz     w8, L0127
L0126  bl       ext_0005
L0127  mov      v0.16b, v8.16b
L0128  mov      x0, xzr
L0129  bl       Convert::ToInt32@M72108
L0130  mov      w1, w0
L0131  ldr      x0, [x19, #0xe0]
L0132  ldr      x2, [x20]
L0133  mov      w8, #0x16ab
L0134  movk     w8, #0x141, lsl #16
L0135  mov      w3, #0x16ab
L0136  add      w4, w8, #0x111
L0137  movk     w3, #0x141, lsl #16
L0138  mov      w5, #0xc
L0139  mov      x6, xzr
L0140  mov      x7, xzr
L0141  str      xzr, [sp]
L0142  bl       TextCountdown::Create@M2612
L0143  str      x0, [x19, #0x108]
L0144  ldp      x19, x30, [sp, #0x50]
L0145  ldp      x21, x20, [sp, #0x40]
L0146  ldp      x23, x22, [sp, #0x30]
L0147  ldr      d8, [sp, #0x20]
L0148  add      sp, sp, #0x60
L0149  ret

; 42611  C4Game.WeeklyMissionPage::Refresh
L0000  sub      sp, sp, #0x60
L0001  str      d8, [sp, #0x10]
L0002  str      x26, [sp, #0x18]
L0003  stp      x25, x24, [sp, #0x20]
L0004  stp      x23, x22, [sp, #0x30]
L0005  stp      x21, x20, [sp, #0x40]
L0006  stp      x19, x30, [sp, #0x50]
L0007  adrp     x20, ext_0000
L0008  adrp     x23, ext_0001
L0009  ldrb     w8, [x20, #0xe64]
L0010  ldr      x23, [x23, #0x508]
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0063
L0013  adrp     x0, ext_0002
L0014  ldr      x0, [x0, #0xd8]
L0015  bl       ext_0003
L0016  adrp     x0, ext_0001
L0017  ldr      x0, [x0, #0x508]
L0018  bl       ext_0003
L0019  adrp     x0, ext_0001
L0020  ldr      x0, [x0, #0x4d0]
L0021  bl       ext_0003
L0022  adrp     x0, ext_0004
L0023  ldr      x0, [x0, #0x558]
L0024  bl       ext_0003
L0025  adrp     x0, ext_0004
L0026  ldr      x0, [x0, #0x588]
L0027  bl       ext_0003
L0028  adrp     x0, ext_0001
L0029  ldr      x0, [x0, #0xd80]
L0030  bl       ext_0003
L0031  adrp     x0, ext_0001
L0032  ldr      x0, [x0, #0xd88]
L0033  bl       ext_0003
L0034  adrp     x0, ext_0001
L0035  ldr      x0, [x0, #0xd90]
L0036  bl       ext_0003
L0037  adrp     x0, ext_0001
L0038  ldr      x0, [x0, #0xd98]
L0039  bl       ext_0003
L0040  adrp     x0, ext_0001
L0041  ldr      x0, [x0, #0xda0]
L0042  bl       ext_0003
L0043  adrp     x0, ext_0001
L0044  ldr      x0, [x0, #0xda8]
L0045  bl       ext_0003
L0046  adrp     x0, ext_0001
L0047  ldr      x0, [x0, #0xdb0]
L0048  bl       ext_0003
L0049  adrp     x0, ext_0001
L0050  ldr      x0, [x0, #0xdb8]
L0051  bl       ext_0003
L0052  adrp     x0, ext_0004
L0053  ldr      x0, [x0, #0x580]
L0054  bl       ext_0003
L0055  adrp     x0, ext_0001
L0056  ldr      x0, [x0, #0xdc0]
L0057  bl       ext_0003
L0058  adrp     x0, ext_0001
L0059  ldr      x0, [x0, #0xdc8]
L0060  bl       ext_0003
L0061  mov      w8, #1
L0062  strb     w8, [x20, #0xe64]
L0063  ldr      x0, [x23]
L0064  str      wzr, [sp, #0xc]
L0065  bl       ext_0005
L0066  cbz      x0, L0251
L0067  mov      x1, xzr
L0068  bl       MissionAchieveConfigMgr::GetWeeklyMissionConfig@M5189
L0069  cbz      x0, L0139
L0070  adrp     x21, ext_0001
L0071  ldr      x21, [x21, #0xdc0]
L0072  mov      x1, x0
L0073  mov      x20, x0
L0074  bl       WeeklyMissionPage::SortByCanGet@M42613
L0075  ldr      x1, [x19, #0x118]
L0076  ldr      w2, [x20, #0x18]
L0077  ldp      x3, x4, [x19, #0xf8]
L0078  ldr      x5, [x21]
L0079  mov      x0, x19
L0080  bl       ext_0006
L0081  ldr      x0, [x19, #0x118]
L0082  cbz      x0, L0251
L0083  adrp     x8, ext_0007
L0084  adrp     x24, ext_0001
L0085  adrp     x25, ext_0001
L0086  ldr      s8, [x8, #0x99c]
L0087  ldr      x24, [x24, #0xda8]
L0088  ldr      x25, [x25, #0xda0]
L0089  mov      w21, wzr
L0090  ldr      w8, [x0, #0x18]
L0091  cmp      w21, w8
L0092  b.ge     L0139
L0093  ldr      x2, [x24]
L0094  mov      w1, w21
L0095  bl       ext_0008
L0096  ldr      x2, [x25]
L0097  mov      x22, x0
L0098  mov      x0, x20
L0099  mov      w1, w21
L0100  bl       ext_0008
L0101  cbz      x22, L0251
L0102  mov      x1, x0
L0103  mov      x0, x22
L0104  bl       WeeklyMissionItem::Init@M42624
L0105  ldr      x0, [x19, #0x118]
L0106  cbz      x0, L0251
L0107  ldr      w8, [x19, #0x130]
L0108  ldr      w9, [x0, #0x18]
L0109  cmp      w8, w9
L0110  b.ge     L0136
L0111  ldr      x2, [x24]
L0112  mov      w1, w21
L0113  bl       ext_0008
L0114  cbz      x0, L0251
L0115  ldr      x0, [x0, #0x198]
L0116  cbz      x0, L0251
L0117  mov      v0.16b, v8.16b
L0118  mov      v1.16b, v8.16b
L0119  mov      x1, xzr
L0120  bl       ScrollViewAnimatorMgr::SetAnimeTime@M25897
L0121  ldr      x0, [x19, #0x118]
L0122  cbz      x0, L0251
L0123  ldr      x2, [x24]
L0124  mov      w1, w21
L0125  bl       ext_0008
L0126  cbz      x0, L0251
L0127  ldr      x0, [x0, #0x198]
L0128  cbz      x0, L0251
L0129  mov      w1, w21
L0130  mov      x2, xzr
L0131  bl       ScrollViewAnimatorMgr::PlayAnime@M25892
L0132  ldr      w8, [x19, #0x130]
L0133  ldr      x0, [x19, #0x118]
L0134  add      w8, w8, #1
L0135  str      w8, [x19, #0x130]
L0136  add      w21, w21, #1
L0137  cbnz     x0, L0090
L0138  b        L0251
L0139  adrp     x8, ext_0002
L0140  ldr      x8, [x8, #0xd8]
L0141  ldr      x0, [x8]
L0142  bl       ext_0009
L0143  cbz      x0, L0251
L0144  ldr      x20, [x0, #0x48]
L0145  ldr      x0, [x23]
L0146  bl       ext_0005
L0147  cbz      x20, L0251
L0148  cbz      x0, L0251
L0149  ldr      w1, [x20, #0x30]
L0150  mov      x2, xzr
L0151  bl       MissionAchieveConfigMgr::GetWeeklyMissionActiveAwardConfigList@M5188
L0152  cbz      x0, L0255
L0153  adrp     x8, ext_0001
L0154  ldr      x8, [x8, #0x4d0]
L0155  mov      x20, x0
L0156  ldr      x21, [x19, #0xc8]
L0157  ldr      x0, [x8]
L0158  bl       ext_0010
L0159  cbz      x0, L0251
L0160  ldr      w8, [x0, #0x48]
L0161  add      x0, sp, #0xc
L0162  mov      x1, xzr
L0163  str      w8, [sp, #0xc]
L0164  bl       ext_0011
L0165  cbz      x21, L0251
L0166  ldr      x8, [x21]
L0167  adrp     x22, ext_0004
L0168  adrp     x23, ext_0004
L0169  adrp     x24, ext_0001
L0170  ldr      x9, [x8, #0x5e8]
L0171  ldr      x2, [x8, #0x5f0]
L0172  ldr      x22, [x22, #0x580]
L0173  ldr      x23, [x23, #0x588]
L0174  ldr      x24, [x24, #0xdc8]
L0175  mov      x1, x0
L0176  mov      x0, x21
L0177  blr      x9
L0178  ldr      x0, [x22]
L0179  bl       ext_0012
L0180  ldr      x1, [x23]
L0181  mov      x21, x0
L0182  bl       ext_0013
L0183  ldr      x1, [x19, #0x120]
L0184  ldr      w2, [x20, #0x18]
L0185  ldp      x3, x4, [x19, #0xd0]
L0186  ldr      x5, [x24]
L0187  mov      x0, x19
L0188  bl       ext_0006
L0189  ldr      x0, [x19, #0x120]
L0190  cbz      x0, L0251
L0191  adrp     x24, ext_0001
L0192  adrp     x25, ext_0001
L0193  adrp     x26, ext_0004
L0194  ldr      x24, [x24, #0xdb8]
L0195  ldr      x25, [x25, #0xdb0]
L0196  ldr      x26, [x26, #0x558]
L0197  mov      w22, wzr
L0198  ldr      w8, [x0, #0x18]
L0199  cmp      w22, w8
L0200  b.ge     L0252
L0201  ldr      x8, [x19, #0x110]
L0202  cbnz     x8, L0207
L0203  mov      x0, x19
L0204  bl       WeeklyMissionPage::CreateBoxTip@M42609
L0205  ldr      x0, [x19, #0x120]
L0206  cbz      x0, L0251
L0207  ldr      x2, [x24]
L0208  mov      w1, w22
L0209  bl       ext_0008
L0210  ldr      x2, [x25]
L0211  mov      x23, x0
L0212  mov      x0, x20
L0213  mov      w1, w22
L0214  bl       ext_0008
L0215  cbz      x23, L0251
L0216  ldr      x3, [x19, #0x110]
L0217  mov      x1, x0
L0218  mov      x0, x23
L0219  mov      w2, w22
L0220  bl       WeeklyMissionPageBoxItem::SetValue@M42631
L0221  ldr      x2, [x25]
L0222  mov      x0, x20
L0223  mov      w1, w22
L0224  bl       ext_0008
L0225  cbz      x0, L0251
L0226  cbz      x21, L0251
L0227  ldr      w10, [x21, #0x1c]
L0228  ldr      w1, [x0, #0x14]
L0229  ldr      x8, [x21, #0x10]
L0230  ldr      x9, [x26]
L0231  add      w10, w10, #1
L0232  str      w10, [x21, #0x1c]
L0233  cbz      x8, L0251
L0234  ldrsw    x10, [x21, #0x18]
L0235  ldr      w11, [x8, #0x18]
L0236  cmp      w10, w11
L0237  b.hs     L0243
L0238  add      w9, w10, #1
L0239  add      x8, x8, x10, lsl #2
L0240  str      w9, [x21, #0x18]
L0241  str      w1, [x8, #0x20]
L0242  b        L0248
L0243  ldr      x8, [x9, #0x20]
L0244  mov      x0, x21
L0245  ldr      x8, [x8, #0xc0]
L0246  ldr      x2, [x8, #0x70]
L0247  bl       ext_0014
L0248  ldr      x0, [x19, #0x120]
L0249  add      w22, w22, #1
L0250  cbnz     x0, L0198
L0251  bl       ext_0015
L0252  mov      x0, x19
L0253  mov      x1, x21
L0254  bl       WeeklyMissionPage::UpdateSliderProgress@M42614
L0255  ldp      x19, x30, [sp, #0x50]
L0256  ldp      x21, x20, [sp, #0x40]
L0257  ldp      x23, x22, [sp, #0x30]
L0258  ldp      x25, x24, [sp, #0x20]
L0259  ldr      x26, [sp, #0x18]
L0260  ldr      d8, [sp, #0x10]
L0261  add      sp, sp, #0x60
L0262  ret
