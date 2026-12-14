; 14573  C4Game.WelfareNetMgr::SignInDataRes
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0xb95]
L0007  ldr      x21, [x21, #0x2a8]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0026
L0012  adrp     x0, ext_0003
L0013  ldr      x0, [x0, #0xbb8]
L0014  bl       ext_0004
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0x2a8]
L0017  bl       ext_0004
L0018  adrp     x0, ext_0005
L0019  ldr      x0, [x0, #0x998]
L0020  bl       ext_0004
L0021  adrp     x0, ext_0002
L0022  ldr      x0, [x0, #0xe08]
L0023  bl       ext_0004
L0024  mov      w8, #1
L0025  strb     w8, [x23, #0xb95]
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
L0047  tbnz     w0, #0, L0064
L0048  cbz      x19, L0068
L0049  ldr      x8, [x19, #0x18]
L0050  cbz      x8, L0068
L0051  ldr      x19, [x8, #0x888]
L0052  cbz      x19, L0064
L0053  adrp     x8, ext_0003
L0054  ldr      x8, [x8, #0xbb8]
L0055  ldr      x0, [x8]
L0056  bl       ext_0008
L0057  cbz      x0, L0068
L0058  mov      x1, x19
L0059  ldp      x19, x30, [sp, #0x20]
L0060  ldp      x21, x20, [sp, #0x10]
L0061  mov      x2, xzr
L0062  ldp      x23, x22, [sp], #0x30
L0063  b        WelfareDataMgr::UpdateSignInData@M14207
L0064  ldp      x19, x30, [sp, #0x20]
L0065  ldp      x21, x20, [sp, #0x10]
L0066  ldp      x23, x22, [sp], #0x30
L0067  ret
L0068  bl       ext_0009

; 14574  C4Game.WelfareNetMgr::SignInDailyReq
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  adrp     x22, ext_0001
L0005  ldrb     w8, [x21, #0xb96]
L0006  ldr      x22, [x22, #0xe28]
L0007  mov      w20, w1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0024
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0xed0]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0xe28]
L0015  bl       ext_0002
L0016  adrp     x0, ext_0001
L0017  ldr      x0, [x0, #0xe38]
L0018  bl       ext_0002
L0019  adrp     x0, ext_0003
L0020  ldr      x0, [x0, #0x2b0]
L0021  bl       ext_0002
L0022  mov      w8, #1
L0023  strb     w8, [x21, #0xb96]
L0024  ldr      x0, [x22]
L0025  ldr      w8, [x0, #0xe0]
L0026  cbnz     w8, L0028
L0027  bl       ext_0004
L0028  mov      w0, #0x2a11
L0029  mov      x1, xzr
L0030  bl       ProtoUtil::BuildCSMsg@M19366
L0031  cbz      x0, L0067
L0032  ldr      x8, [x0, #0x18]
L0033  mov      x21, x0
L0034  cbz      x8, L0067
L0035  ldr      x8, [x8, #0x890]
L0036  cbz      x8, L0067
L0037  adrp     x9, ext_0001
L0038  ldr      x9, [x9, #0xe38]
L0039  str      w20, [x8, #0x10]
L0040  str      w20, [x19, #0x10]
L0041  adrp     x20, ext_0001
L0042  ldr      x0, [x9]
L0043  adrp     x22, ext_0003
L0044  ldr      x20, [x20, #0xed0]
L0045  ldr      x22, [x22, #0x2b0]
L0046  bl       ext_0005
L0047  ldr      x8, [x20]
L0048  mov      x20, x0
L0049  mov      x0, x8
L0050  bl       ext_0006
L0051  ldr      x2, [x22]
L0052  mov      x1, x19
L0053  mov      x3, xzr
L0054  mov      x22, x0
L0055  bl       CSMsgDelegate::.ctor@M19291
L0056  cbz      x20, L0067
L0057  mov      x0, x20
L0058  mov      x1, x21
L0059  ldp      x19, x30, [sp, #0x20]
L0060  ldp      x21, x20, [sp, #0x10]
L0061  mov      w2, #0x2a12
L0062  mov      w4, #1
L0063  mov      x3, x22
L0064  mov      x5, xzr
L0065  ldr      x22, [sp], #0x30
L0066  b        GameClient::SendCSMsg@M19309
L0067  bl       ext_0007

; 14575  C4Game.WelfareNetMgr::SignInDailyRes
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0xb97]
L0007  ldr      x21, [x21, #0x2b8]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0032
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x2b8]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0x998]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0004
L0019  ldr      x0, [x0, #0x9d0]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0004
L0022  ldr      x0, [x0, #0x5e0]
L0023  bl       ext_0003
L0024  adrp     x0, ext_0004
L0025  ldr      x0, [x0, #0x9d8]
L0026  bl       ext_0003
L0027  adrp     x0, ext_0002
L0028  ldr      x0, [x0, #0xe08]
L0029  bl       ext_0003
L0030  mov      w8, #1
L0031  strb     w8, [x23, #0xb97]
L0032  ldr      x0, [x22]
L0033  adrp     x22, ext_0004
L0034  ldr      x21, [x21]
L0035  ldr      w8, [x0, #0xe0]
L0036  ldr      x22, [x22, #0x998]
L0037  cbnz     w8, L0039
L0038  bl       ext_0005
L0039  mov      x0, x21
L0040  mov      x1, xzr
L0041  bl       ext_0006
L0042  ldr      x8, [x22]
L0043  mov      x21, x0
L0044  ldr      w9, [x8, #0xe0]
L0045  cbnz     w9, L0048
L0046  mov      x0, x8
L0047  bl       ext_0005
L0048  mov      w0, w20
L0049  mov      x1, x19
L0050  mov      x2, x21
L0051  mov      x3, xzr
L0052  bl       DodUtil::CheckHaveError@M2462
L0053  tbz      w0, #0, L0058
L0054  ldp      x19, x30, [sp, #0x20]
L0055  ldp      x21, x20, [sp, #0x10]
L0056  ldp      x23, x22, [sp], #0x30
L0057  ret
L0058  cbz      x19, L0121
L0059  ldr      x8, [x19, #0x18]
L0060  cbz      x8, L0121
L0061  ldr      x20, [x8, #0x898]
L0062  cbz      x20, L0121
L0063  ldr      x8, [x20, #0x18]
L0064  cbz      x8, L0121
L0065  ldr      w8, [x8, #0x10]
L0066  cbz      w8, L0076
L0067  mov      x0, xzr
L0068  bl       UISys::get_Mgr@M26000
L0069  cbz      x0, L0121
L0070  ldr      x1, [x20, #0x18]
L0071  ldp      x19, x30, [sp, #0x20]
L0072  ldp      x21, x20, [sp, #0x10]
L0073  mov      x2, xzr
L0074  ldp      x23, x22, [sp], #0x30
L0075  b        UIManager::ShowTipMsg@M305
L0076  adrp     x8, ext_0004
L0077  ldr      x8, [x8, #0x5e0]
L0078  adrp     x19, ext_0004
L0079  ldr      x0, [x8]
L0080  ldr      w8, [x0, #0xe0]
L0081  ldr      x19, [x19, #0x9d0]
L0082  cbnz     w8, L0084
L0083  bl       ext_0005
L0084  ldr      x0, [x19]
L0085  bl       ext_0007
L0086  cbz      x0, L0121
L0087  adrp     x10, ext_0004
L0088  ldr      x8, [x0]
L0089  ldr      x10, [x10, #0x9d8]
L0090  ldr      x20, [x20, #0x20]
L0091  mov      x19, x0
L0092  ldrh     w9, [x8, #0x12e]
L0093  ldr      x1, [x10]
L0094  cbz      x9, L0103
L0095  ldr      x10, [x8, #0xb0]
L0096  add      x10, x10, #8
L0097  ldur     x11, [x10, #-8]
L0098  cmp      x11, x1
L0099  b.eq     L0107
L0100  subs     x9, x9, #1
L0101  add      x10, x10, #0x10
L0102  b.ne     L0097
L0103  mov      w2, #0xe
L0104  mov      x0, x19
L0105  bl       ext_0008
L0106  b        L0111
L0107  ldr      w9, [x10]
L0108  add      w9, w9, #0xe
L0109  add      x8, x8, w9, sxtw #4
L0110  add      x0, x8, #0x138
L0111  ldp      x6, x5, [x0]
L0112  mov      x0, x19
L0113  mov      x1, x20
L0114  ldp      x19, x30, [sp, #0x20]
L0115  ldp      x21, x20, [sp, #0x10]
L0116  mov      w3, #1
L0117  mov      w4, #1
L0118  mov      w2, wzr
L0119  ldp      x23, x22, [sp], #0x30
L0120  br       x6
L0121  bl       ext_0009

; 14576  C4Game.WelfareNetMgr::SignInTotalReq
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  adrp     x22, ext_0001
L0005  ldrb     w8, [x21, #0xb98]
L0006  ldr      x22, [x22, #0xe28]
L0007  mov      w20, w1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0024
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0xed0]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0xe28]
L0015  bl       ext_0002
L0016  adrp     x0, ext_0001
L0017  ldr      x0, [x0, #0xe38]
L0018  bl       ext_0002
L0019  adrp     x0, ext_0003
L0020  ldr      x0, [x0, #0x2c0]
L0021  bl       ext_0002
L0022  mov      w8, #1
L0023  strb     w8, [x21, #0xb98]
L0024  ldr      x0, [x22]
L0025  ldr      w8, [x0, #0xe0]
L0026  cbnz     w8, L0028
L0027  bl       ext_0004
L0028  mov      w0, #0x2a15
L0029  mov      x1, xzr
L0030  bl       ProtoUtil::BuildCSMsg@M19366
L0031  cbz      x0, L0066
L0032  ldr      x8, [x0, #0x18]
L0033  mov      x21, x0
L0034  cbz      x8, L0066
L0035  ldr      x8, [x8, #0x8a0]
L0036  cbz      x8, L0066
L0037  adrp     x9, ext_0001
L0038  ldr      x9, [x9, #0xe38]
L0039  str      w20, [x8, #0x10]
L0040  adrp     x20, ext_0001
L0041  adrp     x22, ext_0003
L0042  ldr      x0, [x9]
L0043  ldr      x20, [x20, #0xed0]
L0044  ldr      x22, [x22, #0x2c0]
L0045  bl       ext_0005
L0046  ldr      x8, [x20]
L0047  mov      x20, x0
L0048  mov      x0, x8
L0049  bl       ext_0006
L0050  ldr      x2, [x22]
L0051  mov      x1, x19
L0052  mov      x3, xzr
L0053  mov      x22, x0
L0054  bl       CSMsgDelegate::.ctor@M19291
L0055  cbz      x20, L0066
L0056  mov      x0, x20
L0057  mov      x1, x21
L0058  ldp      x19, x30, [sp, #0x20]
L0059  ldp      x21, x20, [sp, #0x10]
L0060  mov      w2, #0x2a16
L0061  mov      w4, #1
L0062  mov      x3, x22
L0063  mov      x5, xzr
L0064  ldr      x22, [sp], #0x30
L0065  b        GameClient::SendCSMsg@M19309
L0066  bl       ext_0007

; 14577  C4Game.WelfareNetMgr::SignInTotalRes
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0xb99]
L0007  ldr      x21, [x21, #0x2c8]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0032
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x2c8]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0x998]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0004
L0019  ldr      x0, [x0, #0x9d0]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0004
L0022  ldr      x0, [x0, #0x5e0]
L0023  bl       ext_0003
L0024  adrp     x0, ext_0004
L0025  ldr      x0, [x0, #0x9d8]
L0026  bl       ext_0003
L0027  adrp     x0, ext_0002
L0028  ldr      x0, [x0, #0xe08]
L0029  bl       ext_0003
L0030  mov      w8, #1
L0031  strb     w8, [x23, #0xb99]
L0032  ldr      x0, [x22]
L0033  adrp     x22, ext_0004
L0034  ldr      x21, [x21]
L0035  ldr      w8, [x0, #0xe0]
L0036  ldr      x22, [x22, #0x998]
L0037  cbnz     w8, L0039
L0038  bl       ext_0005
L0039  mov      x0, x21
L0040  mov      x1, xzr
L0041  bl       ext_0006
L0042  ldr      x8, [x22]
L0043  mov      x21, x0
L0044  ldr      w9, [x8, #0xe0]
L0045  cbnz     w9, L0048
L0046  mov      x0, x8
L0047  bl       ext_0005
L0048  mov      w0, w20
L0049  mov      x1, x19
L0050  mov      x2, x21
L0051  mov      x3, xzr
L0052  bl       DodUtil::CheckHaveError@M2462
L0053  tbz      w0, #0, L0058
L0054  ldp      x19, x30, [sp, #0x20]
L0055  ldp      x21, x20, [sp, #0x10]
L0056  ldp      x23, x22, [sp], #0x30
L0057  ret
L0058  cbz      x19, L0121
L0059  ldr      x8, [x19, #0x18]
L0060  cbz      x8, L0121
L0061  ldr      x20, [x8, #0x8a8]
L0062  cbz      x20, L0121
L0063  ldr      x8, [x20, #0x18]
L0064  cbz      x8, L0121
L0065  ldr      w8, [x8, #0x10]
L0066  cbz      w8, L0076
L0067  mov      x0, xzr
L0068  bl       UISys::get_Mgr@M26000
L0069  cbz      x0, L0121
L0070  ldr      x1, [x20, #0x18]
L0071  ldp      x19, x30, [sp, #0x20]
L0072  ldp      x21, x20, [sp, #0x10]
L0073  mov      x2, xzr
L0074  ldp      x23, x22, [sp], #0x30
L0075  b        UIManager::ShowTipMsg@M305
L0076  adrp     x8, ext_0004
L0077  ldr      x8, [x8, #0x5e0]
L0078  adrp     x19, ext_0004
L0079  ldr      x0, [x8]
L0080  ldr      w8, [x0, #0xe0]
L0081  ldr      x19, [x19, #0x9d0]
L0082  cbnz     w8, L0084
L0083  bl       ext_0005
L0084  ldr      x0, [x19]
L0085  bl       ext_0007
L0086  cbz      x0, L0121
L0087  adrp     x10, ext_0004
L0088  ldr      x8, [x0]
L0089  ldr      x10, [x10, #0x9d8]
L0090  ldr      x20, [x20, #0x20]
L0091  mov      x19, x0
L0092  ldrh     w9, [x8, #0x12e]
L0093  ldr      x1, [x10]
L0094  cbz      x9, L0103
L0095  ldr      x10, [x8, #0xb0]
L0096  add      x10, x10, #8
L0097  ldur     x11, [x10, #-8]
L0098  cmp      x11, x1
L0099  b.eq     L0107
L0100  subs     x9, x9, #1
L0101  add      x10, x10, #0x10
L0102  b.ne     L0097
L0103  mov      w2, #0xe
L0104  mov      x0, x19
L0105  bl       ext_0008
L0106  b        L0111
L0107  ldr      w9, [x10]
L0108  add      w9, w9, #0xe
L0109  add      x8, x8, w9, sxtw #4
L0110  add      x0, x8, #0x138
L0111  ldp      x6, x5, [x0]
L0112  mov      x0, x19
L0113  mov      x1, x20
L0114  ldp      x19, x30, [sp, #0x20]
L0115  ldp      x21, x20, [sp, #0x10]
L0116  mov      w3, #1
L0117  mov      w4, #1
L0118  mov      w2, wzr
L0119  ldp      x23, x22, [sp], #0x30
L0120  br       x6
L0121  bl       ext_0009

; 14691  C4Game.WelfareNetMgr::NotifyActivityPreviewCfg
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0xc0b]
L0007  ldr      x21, [x21, #0x618]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0026
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x618]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0x998]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0005
L0019  ldr      x0, [x0, #0xb30]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0002
L0022  ldr      x0, [x0, #0xe08]
L0023  bl       ext_0003
L0024  mov      w8, #1
L0025  strb     w8, [x23, #0xc0b]
L0026  ldr      x0, [x22]
L0027  adrp     x22, ext_0004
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
L0047  tbz      w0, #0, L0052
L0048  ldp      x19, x30, [sp, #0x20]
L0049  ldp      x21, x20, [sp, #0x10]
L0050  ldp      x23, x22, [sp], #0x30
L0051  ret
L0052  cbz      x19, L0067
L0053  ldr      x8, [x19, #0x18]
L0054  cbz      x8, L0067
L0055  adrp     x9, ext_0005
L0056  ldr      x9, [x9, #0xb30]
L0057  ldr      x19, [x8, #0x2838]
L0058  ldr      x0, [x9]
L0059  bl       ext_0008
L0060  cbz      x0, L0067
L0061  mov      x1, x19
L0062  ldp      x19, x30, [sp, #0x20]
L0063  ldp      x21, x20, [sp, #0x10]
L0064  mov      x2, xzr
L0065  ldp      x23, x22, [sp], #0x30
L0066  b        ActivityDataMgr::UpdataActivityPreviewConfig@M2715
L0067  bl       ext_0009

; 14692  C4Game.WelfareNetMgr::NotifyActivityPreviewData
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0xc0c]
L0007  ldr      x21, [x21, #0x620]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0026
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x620]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0x998]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0005
L0019  ldr      x0, [x0, #0xb30]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0002
L0022  ldr      x0, [x0, #0xe08]
L0023  bl       ext_0003
L0024  mov      w8, #1
L0025  strb     w8, [x23, #0xc0c]
L0026  ldr      x0, [x22]
L0027  adrp     x22, ext_0004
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
L0047  tbz      w0, #0, L0052
L0048  ldp      x19, x30, [sp, #0x20]
L0049  ldp      x21, x20, [sp, #0x10]
L0050  ldp      x23, x22, [sp], #0x30
L0051  ret
L0052  cbz      x19, L0067
L0053  ldr      x8, [x19, #0x18]
L0054  cbz      x8, L0067
L0055  adrp     x9, ext_0005
L0056  ldr      x9, [x9, #0xb30]
L0057  ldr      x19, [x8, #0x2850]
L0058  ldr      x0, [x9]
L0059  bl       ext_0008
L0060  cbz      x0, L0067
L0061  mov      x1, x19
L0062  ldp      x19, x30, [sp, #0x20]
L0063  ldp      x21, x20, [sp, #0x10]
L0064  mov      x2, xzr
L0065  ldp      x23, x22, [sp], #0x30
L0066  b        ActivityDataMgr::UpdataActivityPreviewData@M2716
L0067  bl       ext_0009

; 14693  C4Game.WelfareNetMgr::ActivityPreviewGetAwardReq
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  adrp     x22, ext_0001
L0005  ldrb     w8, [x21, #0xc0d]
L0006  ldr      x22, [x22, #0xe28]
L0007  mov      w20, w1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0024
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0xed0]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0xe28]
L0015  bl       ext_0002
L0016  adrp     x0, ext_0001
L0017  ldr      x0, [x0, #0xe38]
L0018  bl       ext_0002
L0019  adrp     x0, ext_0003
L0020  ldr      x0, [x0, #0x628]
L0021  bl       ext_0002
L0022  mov      w8, #1
L0023  strb     w8, [x21, #0xc0d]
L0024  ldr      x0, [x22]
L0025  ldr      w8, [x0, #0xe0]
L0026  cbnz     w8, L0028
L0027  bl       ext_0004
L0028  mov      w0, #0x297c
L0029  mov      x1, xzr
L0030  bl       ProtoUtil::BuildCSMsg@M19366
L0031  cbz      x0, L0066
L0032  ldr      x8, [x0, #0x18]
L0033  mov      x21, x0
L0034  cbz      x8, L0066
L0035  ldr      x8, [x8, #0x2840]
L0036  cbz      x8, L0066
L0037  adrp     x9, ext_0001
L0038  ldr      x9, [x9, #0xe38]
L0039  str      w20, [x8, #0x10]
L0040  adrp     x20, ext_0001
L0041  adrp     x22, ext_0003
L0042  ldr      x0, [x9]
L0043  ldr      x20, [x20, #0xed0]
L0044  ldr      x22, [x22, #0x628]
L0045  bl       ext_0005
L0046  ldr      x8, [x20]
L0047  mov      x20, x0
L0048  mov      x0, x8
L0049  bl       ext_0006
L0050  ldr      x2, [x22]
L0051  mov      x1, x19
L0052  mov      x3, xzr
L0053  mov      x22, x0
L0054  bl       CSMsgDelegate::.ctor@M19291
L0055  cbz      x20, L0066
L0056  mov      x0, x20
L0057  mov      x1, x21
L0058  ldp      x19, x30, [sp, #0x20]
L0059  ldp      x21, x20, [sp, #0x10]
L0060  mov      w2, #0x297d
L0061  mov      w4, #1
L0062  mov      x3, x22
L0063  mov      x5, xzr
L0064  ldr      x22, [sp], #0x30
L0065  b        GameClient::SendCSMsg@M19309
L0066  bl       ext_0007

; 14694  C4Game.WelfareNetMgr::ActivityPreviewGetAwardRes
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0xc0e]
L0007  ldr      x21, [x21, #0x630]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0044
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x630]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0xfd0]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0005
L0019  ldr      x0, [x0, #0x998]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0006
L0022  ldr      x0, [x0, #0xc58]
L0023  bl       ext_0003
L0024  adrp     x0, ext_0005
L0025  ldr      x0, [x0, #0x9d0]
L0026  bl       ext_0003
L0027  adrp     x0, ext_0005
L0028  ldr      x0, [x0, #0x5e0]
L0029  bl       ext_0003
L0030  adrp     x0, ext_0006
L0031  ldr      x0, [x0, #0xc60]
L0032  bl       ext_0003
L0033  adrp     x0, ext_0005
L0034  ldr      x0, [x0, #0x9d8]
L0035  bl       ext_0003
L0036  adrp     x0, ext_0007
L0037  ldr      x0, [x0, #0x978]
L0038  bl       ext_0003
L0039  adrp     x0, ext_0002
L0040  ldr      x0, [x0, #0xe08]
L0041  bl       ext_0003
L0042  mov      w8, #1
L0043  strb     w8, [x23, #0xc0e]
L0044  ldr      x0, [x22]
L0045  adrp     x22, ext_0005
L0046  ldr      x21, [x21]
L0047  ldr      w8, [x0, #0xe0]
L0048  ldr      x22, [x22, #0x998]
L0049  cbnz     w8, L0051
L0050  bl       ext_0008
L0051  mov      x0, x21
L0052  mov      x1, xzr
L0053  bl       ext_0009
L0054  ldr      x8, [x22]
L0055  mov      x21, x0
L0056  ldr      w9, [x8, #0xe0]
L0057  cbnz     w9, L0060
L0058  mov      x0, x8
L0059  bl       ext_0008
L0060  mov      w0, w20
L0061  mov      x1, x19
L0062  mov      x2, x21
L0063  mov      x3, xzr
L0064  bl       DodUtil::CheckHaveError@M2462
L0065  tbz      w0, #0, L0070
L0066  ldp      x19, x30, [sp, #0x20]
L0067  ldp      x21, x20, [sp, #0x10]
L0068  ldp      x23, x22, [sp], #0x30
L0069  ret
L0070  cbz      x19, L0181
L0071  ldr      x8, [x19, #0x18]
L0072  cbz      x8, L0181
L0073  ldr      x20, [x8, #0x2848]
L0074  cbz      x20, L0181
L0075  ldr      x8, [x20, #0x10]
L0076  cbz      x8, L0181
L0077  ldr      w8, [x8, #0x10]
L0078  cbz      w8, L0088
L0079  mov      x0, xzr
L0080  bl       UISys::get_Mgr@M26000
L0081  cbz      x0, L0181
L0082  ldr      x1, [x20, #0x10]
L0083  ldp      x19, x30, [sp, #0x20]
L0084  ldp      x21, x20, [sp, #0x10]
L0085  mov      x2, xzr
L0086  ldp      x23, x22, [sp], #0x30
L0087  b        UIManager::ShowTipMsg@M305
L0088  adrp     x21, ext_0005
L0089  ldr      x21, [x21, #0x5e0]
L0090  adrp     x19, ext_0005
L0091  ldr      x0, [x21]
L0092  ldr      w8, [x0, #0xe0]
L0093  ldr      x19, [x19, #0x9d0]
L0094  cbnz     w8, L0096
L0095  bl       ext_0008
L0096  ldr      x0, [x19]
L0097  bl       ext_0010
L0098  cbz      x0, L0181
L0099  adrp     x10, ext_0005
L0100  ldr      x8, [x0]
L0101  ldr      x10, [x10, #0x9d8]
L0102  adrp     x22, ext_0007
L0103  ldr      x20, [x20, #0x18]
L0104  ldrh     w9, [x8, #0x12e]
L0105  ldr      x1, [x10]
L0106  ldr      x22, [x22, #0x978]
L0107  mov      x19, x0
L0108  cbz      x9, L0117
L0109  ldr      x10, [x8, #0xb0]
L0110  add      x10, x10, #8
L0111  ldur     x11, [x10, #-8]
L0112  cmp      x11, x1
L0113  b.eq     L0121
L0114  subs     x9, x9, #1
L0115  add      x10, x10, #0x10
L0116  b.ne     L0111
L0117  mov      w2, #0xe
L0118  mov      x0, x19
L0119  bl       ext_0011
L0120  b        L0125
L0121  ldr      w9, [x10]
L0122  add      w9, w9, #0xe
L0123  add      x8, x8, w9, sxtw #4
L0124  add      x0, x8, #0x138
L0125  ldp      x8, x5, [x0]
L0126  mov      w3, #1
L0127  mov      w4, #1
L0128  mov      x0, x19
L0129  mov      x1, x20
L0130  mov      w2, wzr
L0131  blr      x8
L0132  ldr      x0, [x22]
L0133  bl       ext_0012
L0134  cbz      x0, L0181
L0135  adrp     x8, ext_0004
L0136  ldr      x8, [x8, #0xfd0]
L0137  ldr      x1, [x8]
L0138  bl       ext_0013
L0139  cbz      x0, L0143
L0140  mov      x1, xzr
L0141  str      wzr, [x0, #0x28]
L0142  bl       BaseClientData::Save@M4070
L0143  ldr      x0, [x21]
L0144  adrp     x19, ext_0006
L0145  ldr      w8, [x0, #0xe0]
L0146  ldr      x19, [x19, #0xc58]
L0147  cbnz     w8, L0149
L0148  bl       ext_0008
L0149  ldr      x0, [x19]
L0150  bl       ext_0010
L0151  cbz      x0, L0181
L0152  adrp     x10, ext_0006
L0153  ldr      x8, [x0]
L0154  ldr      x10, [x10, #0xc60]
L0155  mov      x19, x0
L0156  ldrh     w9, [x8, #0x12e]
L0157  ldr      x1, [x10]
L0158  cbz      x9, L0167
L0159  ldr      x10, [x8, #0xb0]
L0160  add      x10, x10, #8
L0161  ldur     x11, [x10, #-8]
L0162  cmp      x11, x1
L0163  b.eq     L0171
L0164  subs     x9, x9, #1
L0165  add      x10, x10, #0x10
L0166  b.ne     L0161
L0167  mov      w2, #6
L0168  mov      x0, x19
L0169  bl       ext_0011
L0170  b        L0175
L0171  ldr      w9, [x10]
L0172  add      w9, w9, #6
L0173  add      x8, x8, w9, sxtw #4
L0174  add      x0, x8, #0x138
L0175  ldp      x2, x1, [x0]
L0176  mov      x0, x19
L0177  ldp      x19, x30, [sp, #0x20]
L0178  ldp      x21, x20, [sp, #0x10]
L0179  ldp      x23, x22, [sp], #0x30
L0180  br       x2
L0181  bl       ext_0014

; 14733  C4Game.WelfareNetMgr::NotifyActTaskGroupCfg
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0xc35]
L0007  ldr      x21, [x21, #0x748]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0026
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x748]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0x998]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0005
L0019  ldr      x0, [x0, #0xb30]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0002
L0022  ldr      x0, [x0, #0xe08]
L0023  bl       ext_0003
L0024  mov      w8, #1
L0025  strb     w8, [x23, #0xc35]
L0026  ldr      x0, [x22]
L0027  adrp     x22, ext_0004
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
L0047  tbnz     w0, #0, L0064
L0048  cbz      x19, L0068
L0049  ldr      x8, [x19, #0x18]
L0050  cbz      x8, L0068
L0051  ldr      x19, [x8, #0x3b20]
L0052  cbz      x19, L0064
L0053  adrp     x8, ext_0005
L0054  ldr      x8, [x8, #0xb30]
L0055  ldr      x0, [x8]
L0056  bl       ext_0008
L0057  cbz      x0, L0068
L0058  mov      x1, x19
L0059  ldp      x19, x30, [sp, #0x20]
L0060  ldp      x21, x20, [sp, #0x10]
L0061  mov      x2, xzr
L0062  ldp      x23, x22, [sp], #0x30
L0063  b        ActivityDataMgr::UpdateActTaskGroupCfg@M2727
L0064  ldp      x19, x30, [sp, #0x20]
L0065  ldp      x21, x20, [sp, #0x10]
L0066  ldp      x23, x22, [sp], #0x30
L0067  ret
L0068  bl       ext_0009

; 14734  C4Game.WelfareNetMgr::ActTaskGroupAwardReq
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_0000
L0004  adrp     x23, ext_0001
L0005  ldrb     w8, [x22, #0xc36]
L0006  ldr      x23, [x23, #0xe28]
L0007  mov      w20, w2
L0008  mov      w21, w1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0xed0]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0xe28]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0001
L0018  ldr      x0, [x0, #0xe38]
L0019  bl       ext_0002
L0020  adrp     x0, ext_0003
L0021  ldr      x0, [x0, #0x750]
L0022  bl       ext_0002
L0023  mov      w8, #1
L0024  strb     w8, [x22, #0xc36]
L0025  ldr      x0, [x23]
L0026  ldr      w8, [x0, #0xe0]
L0027  cbnz     w8, L0029
L0028  bl       ext_0004
L0029  mov      w0, #0x2abf
L0030  mov      x1, xzr
L0031  bl       ProtoUtil::BuildCSMsg@M19366
L0032  cbz      x0, L0067
L0033  ldr      x8, [x0, #0x18]
L0034  mov      x22, x0
L0035  cbz      x8, L0067
L0036  ldr      x8, [x8, #0x3b10]
L0037  cbz      x8, L0067
L0038  adrp     x9, ext_0001
L0039  ldr      x9, [x9, #0xe38]
L0040  stp      w21, w20, [x8, #0x10]
L0041  adrp     x20, ext_0001
L0042  adrp     x21, ext_0003
L0043  ldr      x0, [x9]
L0044  ldr      x20, [x20, #0xed0]
L0045  ldr      x21, [x21, #0x750]
L0046  bl       ext_0005
L0047  ldr      x8, [x20]
L0048  mov      x20, x0
L0049  mov      x0, x8
L0050  bl       ext_0006
L0051  ldr      x2, [x21]
L0052  mov      x1, x19
L0053  mov      x3, xzr
L0054  mov      x21, x0
L0055  bl       CSMsgDelegate::.ctor@M19291
L0056  cbz      x20, L0067
L0057  mov      x0, x20
L0058  mov      x3, x21
L0059  ldp      x19, x30, [sp, #0x20]
L0060  ldp      x21, x20, [sp, #0x10]
L0061  mov      w2, #0x2ac0
L0062  mov      w4, #1
L0063  mov      x1, x22
L0064  mov      x5, xzr
L0065  ldp      x23, x22, [sp], #0x30
L0066  b        GameClient::SendCSMsg@M19309
L0067  bl       ext_0007

; 14735  C4Game.WelfareNetMgr::ActTaskGroupAwardRes
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0xc37]
L0007  ldr      x21, [x21, #0x758]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0032
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x758]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0x998]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0004
L0019  ldr      x0, [x0, #0x9d0]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0004
L0022  ldr      x0, [x0, #0x5e0]
L0023  bl       ext_0003
L0024  adrp     x0, ext_0004
L0025  ldr      x0, [x0, #0x9d8]
L0026  bl       ext_0003
L0027  adrp     x0, ext_0002
L0028  ldr      x0, [x0, #0xe08]
L0029  bl       ext_0003
L0030  mov      w8, #1
L0031  strb     w8, [x23, #0xc37]
L0032  ldr      x0, [x22]
L0033  adrp     x22, ext_0004
L0034  ldr      x21, [x21]
L0035  ldr      w8, [x0, #0xe0]
L0036  ldr      x22, [x22, #0x998]
L0037  cbnz     w8, L0039
L0038  bl       ext_0005
L0039  mov      x0, x21
L0040  mov      x1, xzr
L0041  bl       ext_0006
L0042  ldr      x8, [x22]
L0043  mov      x21, x0
L0044  ldr      w9, [x8, #0xe0]
L0045  cbnz     w9, L0048
L0046  mov      x0, x8
L0047  bl       ext_0005
L0048  mov      w0, w20
L0049  mov      x1, x19
L0050  mov      x2, x21
L0051  mov      x3, xzr
L0052  bl       DodUtil::CheckHaveError@M2462
L0053  tbnz     w0, #0, L0072
L0054  cbz      x19, L0121
L0055  ldr      x8, [x19, #0x18]
L0056  cbz      x8, L0121
L0057  ldr      x20, [x8, #0x3b18]
L0058  cbz      x20, L0072
L0059  ldr      x8, [x20, #0x10]
L0060  cbz      x8, L0121
L0061  ldr      w8, [x8, #0x10]
L0062  cbz      w8, L0076
L0063  mov      x0, xzr
L0064  bl       UISys::get_Mgr@M26000
L0065  cbz      x0, L0121
L0066  ldr      x1, [x20, #0x10]
L0067  ldp      x19, x30, [sp, #0x20]
L0068  ldp      x21, x20, [sp, #0x10]
L0069  mov      x2, xzr
L0070  ldp      x23, x22, [sp], #0x30
L0071  b        UIManager::ShowTipMsg@M305
L0072  ldp      x19, x30, [sp, #0x20]
L0073  ldp      x21, x20, [sp, #0x10]
L0074  ldp      x23, x22, [sp], #0x30
L0075  ret
L0076  adrp     x8, ext_0004
L0077  ldr      x8, [x8, #0x5e0]
L0078  adrp     x19, ext_0004
L0079  ldr      x0, [x8]
L0080  ldr      w8, [x0, #0xe0]
L0081  ldr      x19, [x19, #0x9d0]
L0082  cbnz     w8, L0084
L0083  bl       ext_0005
L0084  ldr      x0, [x19]
L0085  bl       ext_0007
L0086  cbz      x0, L0121
L0087  adrp     x10, ext_0004
L0088  ldr      x8, [x0]
L0089  ldr      x10, [x10, #0x9d8]
L0090  ldr      x20, [x20, #0x18]
L0091  mov      x19, x0
L0092  ldrh     w9, [x8, #0x12e]
L0093  ldr      x1, [x10]
L0094  cbz      x9, L0103
L0095  ldr      x10, [x8, #0xb0]
L0096  add      x10, x10, #8
L0097  ldur     x11, [x10, #-8]
L0098  cmp      x11, x1
L0099  b.eq     L0107
L0100  subs     x9, x9, #1
L0101  add      x10, x10, #0x10
L0102  b.ne     L0097
L0103  mov      w2, #0xe
L0104  mov      x0, x19
L0105  bl       ext_0008
L0106  b        L0111
L0107  ldr      w9, [x10]
L0108  add      w9, w9, #0xe
L0109  add      x8, x8, w9, sxtw #4
L0110  add      x0, x8, #0x138
L0111  ldp      x6, x5, [x0]
L0112  mov      x0, x19
L0113  mov      x1, x20
L0114  ldp      x19, x30, [sp, #0x20]
L0115  ldp      x21, x20, [sp, #0x10]
L0116  mov      w3, #1
L0117  mov      w4, #1
L0118  mov      w2, wzr
L0119  ldp      x23, x22, [sp], #0x30
L0120  br       x6
L0121  bl       ext_0009
