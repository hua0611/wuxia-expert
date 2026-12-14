; 12885  C4Game.AnniversaryActNetMgr::NotifyAnniversaryActExchangeCfg
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0x6e9]
L0007  ldr      x21, [x21, #0xa60]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0026
L0012  adrp     x0, ext_0003
L0013  ldr      x0, [x0, #0xfa8]
L0014  bl       ext_0004
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0xa60]
L0017  bl       ext_0004
L0018  adrp     x0, ext_0005
L0019  ldr      x0, [x0, #0x998]
L0020  bl       ext_0004
L0021  adrp     x0, ext_0002
L0022  ldr      x0, [x0, #0xe08]
L0023  bl       ext_0004
L0024  mov      w8, #1
L0025  strb     w8, [x23, #0x6e9]
L0026  ldr      x0, [x22]
L0027  adrp     x22, ext_0005
L0028  ldr      x21, [x21]
L0029  ldr      w8, [x0, #0xe0]
L0030  ldr      x22, [x22, #0x998]
L0031  cbnz     w8, L0033
L0032  bl       ext_0006
L0033  mov      x0, x21
L0034  mov      x1, xzr
L0035  bl       ext_0007
L0036  ldr      x8, [x22]
L0037  mov      x21, x0
L0038  ldr      w9, [x8, #0xe0]
L0039  cbnz     w9, L0042
L0040  mov      x0, x8
L0041  bl       ext_0006
L0042  mov      w0, w20
L0043  mov      x1, x19
L0044  mov      x2, x21
L0045  mov      x3, xzr
L0046  bl       DodUtil::CheckHaveError@M2462
L0047  tbnz     w0, #0, L0066
L0048  cbz      x19, L0070
L0049  ldr      x8, [x19, #0x18]
L0050  cbz      x8, L0070
L0051  ldr      x19, [x8, #0x3b38]
L0052  cbz      x19, L0070
L0053  ldr      w8, [x19, #0x14]
L0054  cmp      w8, #0x10e
L0055  b.ne     L0066
L0056  adrp     x8, ext_0003
L0057  ldr      x8, [x8, #0xfa8]
L0058  ldr      x0, [x8]
L0059  bl       ext_0008
L0060  cbz      x0, L0070
L0061  mov      x1, x19
L0062  ldp      x19, x30, [sp, #0x20]
L0063  ldp      x21, x20, [sp, #0x10]
L0064  ldp      x23, x22, [sp], #0x30
L0065  b        AnniversaryActDataMgr::UpdataAnniversaryActExchangeCfg@M12769
L0066  ldp      x19, x30, [sp, #0x20]
L0067  ldp      x21, x20, [sp, #0x10]
L0068  ldp      x23, x22, [sp], #0x30
L0069  ret
L0070  bl       ext_0009

; 12886  C4Game.AnniversaryActNetMgr::NotifyAnniversaryActExchangeData
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0x6ea]
L0007  ldr      x21, [x21, #0xa68]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0026
L0012  adrp     x0, ext_0003
L0013  ldr      x0, [x0, #0xfa8]
L0014  bl       ext_0004
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0xa68]
L0017  bl       ext_0004
L0018  adrp     x0, ext_0005
L0019  ldr      x0, [x0, #0x998]
L0020  bl       ext_0004
L0021  adrp     x0, ext_0002
L0022  ldr      x0, [x0, #0xe08]
L0023  bl       ext_0004
L0024  mov      w8, #1
L0025  strb     w8, [x23, #0x6ea]
L0026  ldr      x0, [x22]
L0027  adrp     x22, ext_0005
L0028  ldr      x21, [x21]
L0029  ldr      w8, [x0, #0xe0]
L0030  ldr      x22, [x22, #0x998]
L0031  cbnz     w8, L0033
L0032  bl       ext_0006
L0033  mov      x0, x21
L0034  mov      x1, xzr
L0035  bl       ext_0007
L0036  ldr      x8, [x22]
L0037  mov      x21, x0
L0038  ldr      w9, [x8, #0xe0]
L0039  cbnz     w9, L0042
L0040  mov      x0, x8
L0041  bl       ext_0006
L0042  mov      w0, w20
L0043  mov      x1, x19
L0044  mov      x2, x21
L0045  mov      x3, xzr
L0046  bl       DodUtil::CheckHaveError@M2462
L0047  tbnz     w0, #0, L0066
L0048  cbz      x19, L0070
L0049  ldr      x8, [x19, #0x18]
L0050  cbz      x8, L0070
L0051  ldr      x19, [x8, #0x3b30]
L0052  cbz      x19, L0070
L0053  ldr      w8, [x19, #0x14]
L0054  cmp      w8, #0x10e
L0055  b.ne     L0066
L0056  adrp     x8, ext_0003
L0057  ldr      x8, [x8, #0xfa8]
L0058  ldr      x0, [x8]
L0059  bl       ext_0008
L0060  cbz      x0, L0070
L0061  mov      x1, x19
L0062  ldp      x19, x30, [sp, #0x20]
L0063  ldp      x21, x20, [sp, #0x10]
L0064  ldp      x23, x22, [sp], #0x30
L0065  b        AnniversaryActDataMgr::UpdataAnniversaryActExchangeData@M12770
L0066  ldp      x19, x30, [sp, #0x20]
L0067  ldp      x21, x20, [sp, #0x10]
L0068  ldp      x23, x22, [sp], #0x30
L0069  ret
L0070  bl       ext_0009

; 12888  C4Game.AnniversaryActNetMgr::AnniversaryActExchangeReq
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_0000
L0005  adrp     x24, ext_0001
L0006  ldrb     w8, [x23, #0x6ec]
L0007  ldr      x24, [x24, #0xe28]
L0008  mov      w20, w3
L0009  mov      w21, w2
L0010  mov      w22, w1
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0027
L0013  adrp     x0, ext_0002
L0014  ldr      x0, [x0, #0xa78]
L0015  bl       ext_0003
L0016  adrp     x0, ext_0001
L0017  ldr      x0, [x0, #0xed0]
L0018  bl       ext_0003
L0019  adrp     x0, ext_0001
L0020  ldr      x0, [x0, #0xe28]
L0021  bl       ext_0003
L0022  adrp     x0, ext_0001
L0023  ldr      x0, [x0, #0xe38]
L0024  bl       ext_0003
L0025  mov      w8, #1
L0026  strb     w8, [x23, #0x6ec]
L0027  ldr      x0, [x24]
L0028  ldr      w8, [x0, #0xe0]
L0029  cbnz     w8, L0031
L0030  bl       ext_0004
L0031  mov      w0, #0x2ac3
L0032  mov      x1, xzr
L0033  bl       ProtoUtil::BuildCSMsg@M19366
L0034  cbz      x0, L0071
L0035  ldr      x8, [x0, #0x18]
L0036  mov      x23, x0
L0037  cbz      x8, L0071
L0038  ldr      x8, [x8, #0x3b40]
L0039  cbz      x8, L0071
L0040  adrp     x9, ext_0001
L0041  ldr      x9, [x9, #0xe38]
L0042  stp      w22, w21, [x8, #0x10]
L0043  str      w20, [x8, #0x18]
L0044  adrp     x20, ext_0001
L0045  ldr      x0, [x9]
L0046  adrp     x21, ext_0002
L0047  ldr      x20, [x20, #0xed0]
L0048  ldr      x21, [x21, #0xa78]
L0049  bl       ext_0005
L0050  ldr      x8, [x20]
L0051  mov      x20, x0
L0052  mov      x0, x8
L0053  bl       ext_0006
L0054  ldr      x2, [x21]
L0055  mov      x1, x19
L0056  mov      x3, xzr
L0057  mov      x21, x0
L0058  bl       CSMsgDelegate::.ctor@M19291
L0059  cbz      x20, L0071
L0060  mov      x0, x20
L0061  mov      x1, x23
L0062  mov      x3, x21
L0063  ldp      x19, x30, [sp, #0x30]
L0064  ldp      x21, x20, [sp, #0x20]
L0065  ldp      x23, x22, [sp, #0x10]
L0066  mov      w2, #0x2ac4
L0067  mov      w4, #1
L0068  mov      x5, xzr
L0069  ldr      x24, [sp], #0x40
L0070  b        GameClient::SendCSMsg@M19309
L0071  bl       ext_0007

; 12889  C4Game.AnniversaryActNetMgr::AnniversaryActExchangeRes
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0x6ed]
L0007  ldr      x21, [x21, #0xa80]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0038
L0012  adrp     x0, ext_0003
L0013  ldr      x0, [x0, #0xfa8]
L0014  bl       ext_0004
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0xa80]
L0017  bl       ext_0004
L0018  adrp     x0, ext_0005
L0019  ldr      x0, [x0, #0x998]
L0020  bl       ext_0004
L0021  adrp     x0, ext_0005
L0022  ldr      x0, [x0, #0x9d0]
L0023  bl       ext_0004
L0024  adrp     x0, ext_0005
L0025  ldr      x0, [x0, #0x5e0]
L0026  bl       ext_0004
L0027  adrp     x0, ext_0005
L0028  ldr      x0, [x0, #0x9d8]
L0029  bl       ext_0004
L0030  adrp     x0, ext_0002
L0031  ldr      x0, [x0, #0xe08]
L0032  bl       ext_0004
L0033  adrp     x0, ext_0001
L0034  ldr      x0, [x0, #0xa88]
L0035  bl       ext_0004
L0036  mov      w8, #1
L0037  strb     w8, [x23, #0x6ed]
L0038  ldr      x0, [x22]
L0039  adrp     x22, ext_0005
L0040  ldr      x21, [x21]
L0041  ldr      w8, [x0, #0xe0]
L0042  ldr      x22, [x22, #0x998]
L0043  cbnz     w8, L0045
L0044  bl       ext_0006
L0045  mov      x0, x21
L0046  mov      x1, xzr
L0047  bl       ext_0007
L0048  ldr      x8, [x22]
L0049  mov      x21, x0
L0050  ldr      w9, [x8, #0xe0]
L0051  cbnz     w9, L0054
L0052  mov      x0, x8
L0053  bl       ext_0006
L0054  mov      w0, w20
L0055  mov      x1, x19
L0056  mov      x2, x21
L0057  mov      x3, xzr
L0058  bl       DodUtil::CheckHaveError@M2462
L0059  tbz      w0, #0, L0064
L0060  ldp      x19, x30, [sp, #0x20]
L0061  ldp      x21, x20, [sp, #0x10]
L0062  ldp      x23, x22, [sp], #0x30
L0063  ret
L0064  cbz      x19, L0154
L0065  ldr      x8, [x19, #0x18]
L0066  cbz      x8, L0154
L0067  ldr      x20, [x8, #0x3b48]
L0068  cbz      x20, L0154
L0069  ldr      x8, [x20, #0x10]
L0070  cbz      x8, L0154
L0071  ldr      w8, [x8, #0x10]
L0072  cbz      w8, L0082
L0073  mov      x0, xzr
L0074  bl       UISys::get_Mgr@M26000
L0075  cbz      x0, L0154
L0076  ldr      x1, [x20, #0x10]
L0077  ldp      x19, x30, [sp, #0x20]
L0078  ldp      x21, x20, [sp, #0x10]
L0079  mov      x2, xzr
L0080  ldp      x23, x22, [sp], #0x30
L0081  b        UIManager::ShowTipMsg@M305
L0082  adrp     x21, ext_0003
L0083  ldr      x21, [x21, #0xfa8]
L0084  ldr      x0, [x21]
L0085  bl       ext_0008
L0086  cbz      x0, L0154
L0087  mov      w1, #7
L0088  bl       AnniversaryActDataMgr::GetAnniversaryActParamCfg@M12799
L0089  cbz      x0, L0109
L0090  mov      x19, x0
L0091  ldr      x0, [x21]
L0092  bl       ext_0008
L0093  cbz      x0, L0154
L0094  ldr      w1, [x19, #0x28]
L0095  bl       AnniversaryActDataMgr::PlayExcahngUISound@M12812
L0096  mov      x0, xzr
L0097  bl       UISys::get_Mgr@M26000
L0098  cbz      x0, L0154
L0099  adrp     x8, ext_0001
L0100  ldr      x8, [x8, #0xa88]
L0101  ldr      x1, [x8]
L0102  bl       ext_0009
L0103  cbz      x0, L0109
L0104  ldrb     w8, [x0, #0x28]
L0105  cbnz     w8, L0109
L0106  ldr      x1, [x19, #0x20]
L0107  mov      x2, xzr
L0108  bl       AnniversaryActExchangeUI::SetSoundTips@M50823
L0109  adrp     x8, ext_0005
L0110  ldr      x8, [x8, #0x5e0]
L0111  adrp     x19, ext_0005
L0112  ldr      x0, [x8]
L0113  ldr      w8, [x0, #0xe0]
L0114  ldr      x19, [x19, #0x9d0]
L0115  cbnz     w8, L0117
L0116  bl       ext_0006
L0117  ldr      x0, [x19]
L0118  bl       ext_0010
L0119  cbz      x0, L0154
L0120  adrp     x10, ext_0005
L0121  ldr      x8, [x0]
L0122  ldr      x10, [x10, #0x9d8]
L0123  ldr      x20, [x20, #0x18]
L0124  mov      x19, x0
L0125  ldrh     w9, [x8, #0x12e]
L0126  ldr      x1, [x10]
L0127  cbz      x9, L0136
L0128  ldr      x10, [x8, #0xb0]
L0129  add      x10, x10, #8
L0130  ldur     x11, [x10, #-8]
L0131  cmp      x11, x1
L0132  b.eq     L0140
L0133  subs     x9, x9, #1
L0134  add      x10, x10, #0x10
L0135  b.ne     L0130
L0136  mov      w2, #0xe
L0137  mov      x0, x19
L0138  bl       ext_0011
L0139  b        L0144
L0140  ldr      w9, [x10]
L0141  add      w9, w9, #0xe
L0142  add      x8, x8, w9, sxtw #4
L0143  add      x0, x8, #0x138
L0144  ldp      x6, x5, [x0]
L0145  mov      x0, x19
L0146  mov      x1, x20
L0147  ldp      x19, x30, [sp, #0x20]
L0148  ldp      x21, x20, [sp, #0x10]
L0149  mov      w3, #1
L0150  mov      w4, #1
L0151  mov      w2, wzr
L0152  ldp      x23, x22, [sp], #0x30
L0153  br       x6
L0154  bl       ext_0012

; 12890  C4Game.AnniversaryActNetMgr::NotifyAnniversaryActTaskCfg
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0x6ee]
L0007  ldr      x21, [x21, #0xa90]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0026
L0012  adrp     x0, ext_0003
L0013  ldr      x0, [x0, #0xfa8]
L0014  bl       ext_0004
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0xa90]
L0017  bl       ext_0004
L0018  adrp     x0, ext_0005
L0019  ldr      x0, [x0, #0x998]
L0020  bl       ext_0004
L0021  adrp     x0, ext_0002
L0022  ldr      x0, [x0, #0xe08]
L0023  bl       ext_0004
L0024  mov      w8, #1
L0025  strb     w8, [x23, #0x6ee]
L0026  ldr      x0, [x22]
L0027  adrp     x22, ext_0005
L0028  ldr      x21, [x21]
L0029  ldr      w8, [x0, #0xe0]
L0030  ldr      x22, [x22, #0x998]
L0031  cbnz     w8, L0033
L0032  bl       ext_0006
L0033  mov      x0, x21
L0034  mov      x1, xzr
L0035  bl       ext_0007
L0036  ldr      x8, [x22]
L0037  mov      x21, x0
L0038  ldr      w9, [x8, #0xe0]
L0039  cbnz     w9, L0042
L0040  mov      x0, x8
L0041  bl       ext_0006
L0042  mov      w0, w20
L0043  mov      x1, x19
L0044  mov      x2, x21
L0045  mov      x3, xzr
L0046  bl       DodUtil::CheckHaveError@M2462
L0047  tbnz     w0, #0, L0066
L0048  cbz      x19, L0070
L0049  ldr      x8, [x19, #0x18]
L0050  cbz      x8, L0070
L0051  ldr      x19, [x8, #0x2780]
L0052  cbz      x19, L0070
L0053  ldr      w8, [x19, #0x14]
L0054  cmp      w8, #0x10b
L0055  b.ne     L0066
L0056  adrp     x8, ext_0003
L0057  ldr      x8, [x8, #0xfa8]
L0058  ldr      x0, [x8]
L0059  bl       ext_0008
L0060  cbz      x0, L0070
L0061  mov      x1, x19
L0062  ldp      x19, x30, [sp, #0x20]
L0063  ldp      x21, x20, [sp, #0x10]
L0064  ldp      x23, x22, [sp], #0x30
L0065  b        AnniversaryActDataMgr::UpdataAnniversaryActTaskCfg@M12779
L0066  ldp      x19, x30, [sp, #0x20]
L0067  ldp      x21, x20, [sp, #0x10]
L0068  ldp      x23, x22, [sp], #0x30
L0069  ret
L0070  bl       ext_0009

; 12891  C4Game.AnniversaryActNetMgr::NotifyAnniversaryActTaskData
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0x6ef]
L0007  ldr      x21, [x21, #0x880]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0026
L0012  adrp     x0, ext_0003
L0013  ldr      x0, [x0, #0xfa8]
L0014  bl       ext_0004
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0x880]
L0017  bl       ext_0004
L0018  adrp     x0, ext_0005
L0019  ldr      x0, [x0, #0x998]
L0020  bl       ext_0004
L0021  adrp     x0, ext_0002
L0022  ldr      x0, [x0, #0xe08]
L0023  bl       ext_0004
L0024  mov      w8, #1
L0025  strb     w8, [x23, #0x6ef]
L0026  ldr      x0, [x22]
L0027  adrp     x22, ext_0005
L0028  ldr      x21, [x21]
L0029  ldr      w8, [x0, #0xe0]
L0030  ldr      x22, [x22, #0x998]
L0031  cbnz     w8, L0033
L0032  bl       ext_0006
L0033  mov      x0, x21
L0034  mov      x1, xzr
L0035  bl       ext_0007
L0036  ldr      x8, [x22]
L0037  mov      x21, x0
L0038  ldr      w9, [x8, #0xe0]
L0039  cbnz     w9, L0042
L0040  mov      x0, x8
L0041  bl       ext_0006
L0042  mov      w0, w20
L0043  mov      x1, x19
L0044  mov      x2, x21
L0045  mov      x3, xzr
L0046  bl       DodUtil::CheckHaveError@M2462
L0047  tbnz     w0, #0, L0066
L0048  cbz      x19, L0070
L0049  ldr      x8, [x19, #0x18]
L0050  cbz      x8, L0070
L0051  ldr      x19, [x8, #0x2770]
L0052  cbz      x19, L0070
L0053  ldr      w8, [x19, #0x14]
L0054  cmp      w8, #0x10b
L0055  b.ne     L0066
L0056  adrp     x8, ext_0003
L0057  ldr      x8, [x8, #0xfa8]
L0058  ldr      x0, [x8]
L0059  bl       ext_0008
L0060  cbz      x0, L0070
L0061  mov      x1, x19
L0062  ldp      x19, x30, [sp, #0x20]
L0063  ldp      x21, x20, [sp, #0x10]
L0064  ldp      x23, x22, [sp], #0x30
L0065  b        AnniversaryActDataMgr::UpdataAnniversaryActTaskData@M12780
L0066  ldp      x19, x30, [sp, #0x20]
L0067  ldp      x21, x20, [sp, #0x10]
L0068  ldp      x23, x22, [sp], #0x30
L0069  ret
L0070  bl       ext_0009

; 12892  C4Game.AnniversaryActNetMgr::NotifyAnniversaryActFlipTaskCfg
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0x6f0]
L0007  ldr      x21, [x21, #0xa90]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0026
L0012  adrp     x0, ext_0003
L0013  ldr      x0, [x0, #0xfa8]
L0014  bl       ext_0004
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0xa90]
L0017  bl       ext_0004
L0018  adrp     x0, ext_0005
L0019  ldr      x0, [x0, #0x998]
L0020  bl       ext_0004
L0021  adrp     x0, ext_0002
L0022  ldr      x0, [x0, #0xe08]
L0023  bl       ext_0004
L0024  mov      w8, #1
L0025  strb     w8, [x23, #0x6f0]
L0026  ldr      x0, [x22]
L0027  adrp     x22, ext_0005
L0028  ldr      x21, [x21]
L0029  ldr      w8, [x0, #0xe0]
L0030  ldr      x22, [x22, #0x998]
L0031  cbnz     w8, L0033
L0032  bl       ext_0006
L0033  mov      x0, x21
L0034  mov      x1, xzr
L0035  bl       ext_0007
L0036  ldr      x8, [x22]
L0037  mov      x21, x0
L0038  ldr      w9, [x8, #0xe0]
L0039  cbnz     w9, L0042
L0040  mov      x0, x8
L0041  bl       ext_0006
L0042  mov      w0, w20
L0043  mov      x1, x19
L0044  mov      x2, x21
L0045  mov      x3, xzr
L0046  bl       DodUtil::CheckHaveError@M2462
L0047  tbnz     w0, #0, L0066
L0048  cbz      x19, L0070
L0049  ldr      x8, [x19, #0x18]
L0050  cbz      x8, L0070
L0051  ldr      x19, [x8, #0x2780]
L0052  cbz      x19, L0070
L0053  ldr      w8, [x19, #0x14]
L0054  cmp      w8, #0x10c
L0055  b.ne     L0066
L0056  adrp     x8, ext_0003
L0057  ldr      x8, [x8, #0xfa8]
L0058  ldr      x0, [x8]
L0059  bl       ext_0008
L0060  cbz      x0, L0070
L0061  mov      x1, x19
L0062  ldp      x19, x30, [sp, #0x20]
L0063  ldp      x21, x20, [sp, #0x10]
L0064  ldp      x23, x22, [sp], #0x30
L0065  b        AnniversaryActDataMgr::UpdataAnniversaryActFlipTaskCfg@M12785
L0066  ldp      x19, x30, [sp, #0x20]
L0067  ldp      x21, x20, [sp, #0x10]
L0068  ldp      x23, x22, [sp], #0x30
L0069  ret
L0070  bl       ext_0009

; 12893  C4Game.AnniversaryActNetMgr::NotifyAnniversaryActFlipTaskData
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0x6f1]
L0007  ldr      x21, [x21, #0x880]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0026
L0012  adrp     x0, ext_0003
L0013  ldr      x0, [x0, #0xfa8]
L0014  bl       ext_0004
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0x880]
L0017  bl       ext_0004
L0018  adrp     x0, ext_0005
L0019  ldr      x0, [x0, #0x998]
L0020  bl       ext_0004
L0021  adrp     x0, ext_0002
L0022  ldr      x0, [x0, #0xe08]
L0023  bl       ext_0004
L0024  mov      w8, #1
L0025  strb     w8, [x23, #0x6f1]
L0026  ldr      x0, [x22]
L0027  adrp     x22, ext_0005
L0028  ldr      x21, [x21]
L0029  ldr      w8, [x0, #0xe0]
L0030  ldr      x22, [x22, #0x998]
L0031  cbnz     w8, L0033
L0032  bl       ext_0006
L0033  mov      x0, x21
L0034  mov      x1, xzr
L0035  bl       ext_0007
L0036  ldr      x8, [x22]
L0037  mov      x21, x0
L0038  ldr      w9, [x8, #0xe0]
L0039  cbnz     w9, L0042
L0040  mov      x0, x8
L0041  bl       ext_0006
L0042  mov      w0, w20
L0043  mov      x1, x19
L0044  mov      x2, x21
L0045  mov      x3, xzr
L0046  bl       DodUtil::CheckHaveError@M2462
L0047  tbnz     w0, #0, L0066
L0048  cbz      x19, L0070
L0049  ldr      x8, [x19, #0x18]
L0050  cbz      x8, L0070
L0051  ldr      x19, [x8, #0x2770]
L0052  cbz      x19, L0070
L0053  ldr      w8, [x19, #0x14]
L0054  cmp      w8, #0x10c
L0055  b.ne     L0066
L0056  adrp     x8, ext_0003
L0057  ldr      x8, [x8, #0xfa8]
L0058  ldr      x0, [x8]
L0059  bl       ext_0008
L0060  cbz      x0, L0070
L0061  mov      x1, x19
L0062  ldp      x19, x30, [sp, #0x20]
L0063  ldp      x21, x20, [sp, #0x10]
L0064  ldp      x23, x22, [sp], #0x30
L0065  b        AnniversaryActDataMgr::UpdataAnniversaryActFlipTaskData@M12786
L0066  ldp      x19, x30, [sp, #0x20]
L0067  ldp      x21, x20, [sp, #0x10]
L0068  ldp      x23, x22, [sp], #0x30
L0069  ret
L0070  bl       ext_0009
