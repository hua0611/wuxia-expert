; 9884  C4Game.PVPNetMgr::NotifyRolePvpActStatus
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0xdd5]
L0007  ldr      x21, [x21, #0x1b8]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0026
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x1b8]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0xf28]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0005
L0019  ldr      x0, [x0, #0x998]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0002
L0022  ldr      x0, [x0, #0xe08]
L0023  bl       ext_0003
L0024  mov      w8, #1
L0025  strb     w8, [x23, #0xdd5]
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
L0047  tbz      w0, #0, L0052
L0048  ldp      x19, x30, [sp, #0x20]
L0049  ldp      x21, x20, [sp, #0x10]
L0050  ldp      x23, x22, [sp], #0x30
L0051  ret
L0052  cbz      x19, L0066
L0053  ldr      x8, [x19, #0x18]
L0054  cbz      x8, L0066
L0055  adrp     x9, ext_0004
L0056  ldr      x9, [x9, #0xf28]
L0057  ldr      x19, [x8, #0xaa8]
L0058  ldr      x0, [x9]
L0059  bl       ext_0008
L0060  cbz      x0, L0066
L0061  mov      x1, x19
L0062  ldp      x19, x30, [sp, #0x20]
L0063  ldp      x21, x20, [sp, #0x10]
L0064  ldp      x23, x22, [sp], #0x30
L0065  b        PVPDataMgr::UpdatePvpActStatus@M9852
L0066  bl       ext_0009

; 9885  C4Game.PVPNetMgr::NotifyRolePVPData
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0xdd6]
L0007  ldr      x21, [x21, #0x1c0]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0026
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x1c0]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0xf28]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0005
L0019  ldr      x0, [x0, #0x998]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0002
L0022  ldr      x0, [x0, #0xe08]
L0023  bl       ext_0003
L0024  mov      w8, #1
L0025  strb     w8, [x23, #0xdd6]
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
L0047  tbz      w0, #0, L0052
L0048  ldp      x19, x30, [sp, #0x20]
L0049  ldp      x21, x20, [sp, #0x10]
L0050  ldp      x23, x22, [sp], #0x30
L0051  ret
L0052  cbz      x19, L0066
L0053  ldr      x8, [x19, #0x18]
L0054  cbz      x8, L0066
L0055  adrp     x9, ext_0004
L0056  ldr      x9, [x9, #0xf28]
L0057  ldr      x19, [x8, #0xa68]
L0058  ldr      x0, [x9]
L0059  bl       ext_0008
L0060  cbz      x0, L0066
L0061  mov      x1, x19
L0062  ldp      x19, x30, [sp, #0x20]
L0063  ldp      x21, x20, [sp, #0x10]
L0064  ldp      x23, x22, [sp], #0x30
L0065  b        PVPDataMgr::UpdateRolePVPData@M9856
L0066  bl       ext_0009

; 9886  C4Game.PVPNetMgr::NotifyPvpRecommendData
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0xdd7]
L0007  ldr      x21, [x21, #0x1c0]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0026
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x1c0]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0xf28]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0005
L0019  ldr      x0, [x0, #0x998]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0002
L0022  ldr      x0, [x0, #0xe08]
L0023  bl       ext_0003
L0024  mov      w8, #1
L0025  strb     w8, [x23, #0xdd7]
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
L0047  tbz      w0, #0, L0052
L0048  ldp      x19, x30, [sp, #0x20]
L0049  ldp      x21, x20, [sp, #0x10]
L0050  ldp      x23, x22, [sp], #0x30
L0051  ret
L0052  cbz      x19, L0066
L0053  ldr      x8, [x19, #0x18]
L0054  cbz      x8, L0066
L0055  adrp     x9, ext_0004
L0056  ldr      x9, [x9, #0xf28]
L0057  ldr      x19, [x8, #0xa80]
L0058  ldr      x0, [x9]
L0059  bl       ext_0008
L0060  cbz      x0, L0066
L0061  mov      x1, x19
L0062  ldp      x19, x30, [sp, #0x20]
L0063  ldp      x21, x20, [sp, #0x10]
L0064  ldp      x23, x22, [sp], #0x30
L0065  b        PVPDataMgr::UpdateRecommendData@M9854
L0066  bl       ext_0009

; 9896  C4Game.PVPNetMgr::StartPvpReq
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_0000
L0005  adrp     x24, ext_0001
L0006  ldrb     w8, [x21, #0xde1]
L0007  ldr      x24, [x24, #0xe28]
L0008  mov      w22, w3
L0009  mov      w20, w2
L0010  mov      x23, x1
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0030
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0x120]
L0015  bl       ext_0002
L0016  adrp     x0, ext_0001
L0017  ldr      x0, [x0, #0xed0]
L0018  bl       ext_0002
L0019  adrp     x0, ext_0003
L0020  ldr      x0, [x0, #0x208]
L0021  bl       ext_0002
L0022  adrp     x0, ext_0001
L0023  ldr      x0, [x0, #0xe28]
L0024  bl       ext_0002
L0025  adrp     x0, ext_0001
L0026  ldr      x0, [x0, #0xe38]
L0027  bl       ext_0002
L0028  mov      w8, #1
L0029  strb     w8, [x21, #0xde1]
L0030  ldr      x0, [x24]
L0031  ldr      w8, [x0, #0xe0]
L0032  cbnz     w8, L0034
L0033  bl       ext_0004
L0034  mov      w0, #0x23f7
L0035  mov      x1, xzr
L0036  bl       ProtoUtil::BuildCSMsg@M19366
L0037  cbz      x0, L0097
L0038  ldr      x8, [x0, #0x18]
L0039  mov      x21, x0
L0040  cbz      x8, L0097
L0041  ldr      x24, [x8, #0xa70]
L0042  cbz      x24, L0097
L0043  adrp     x8, ext_0001
L0044  ldr      x8, [x8, #0x120]
L0045  strb     w22, [x24, #0x10]
L0046  str      x23, [x24, #0x18]
L0047  ldr      x0, [x8]
L0048  bl       ext_0005
L0049  cbz      x0, L0097
L0050  mov      x1, xzr
L0051  bl       BattleSys::get_CameraMgr@M2018
L0052  cbz      x0, L0097
L0053  adrp     x22, ext_0001
L0054  adrp     x23, ext_0001
L0055  adrp     x25, ext_0003
L0056  ldr      x22, [x22, #0xe38]
L0057  ldr      x23, [x23, #0xed0]
L0058  ldr      x25, [x25, #0x208]
L0059  mov      w1, wzr
L0060  mov      x2, xzr
L0061  bl       CameraMgr::GetMapSize@M645
L0062  mov      w9, #0x7f800000
L0063  fmov     s2, w9
L0064  fcvtzs   w8, s0
L0065  mov      w10, #-0x80000000
L0066  fcmp     s0, s2
L0067  fcvtzs   w9, s1
L0068  csel     w8, w10, w8, eq
L0069  fcmp     s1, s2
L0070  csel     w9, w10, w9, eq
L0071  and      w10, w20, #1
L0072  stp      w8, w9, [x24, #0x20]
L0073  str      w10, [x24, #0x28]
L0074  ldr      x0, [x22]
L0075  bl       ext_0006
L0076  ldr      x8, [x23]
L0077  mov      x20, x0
L0078  mov      x0, x8
L0079  bl       ext_0007
L0080  ldr      x2, [x25]
L0081  mov      x1, x19
L0082  mov      x3, xzr
L0083  mov      x22, x0
L0084  bl       CSMsgDelegate::.ctor@M19291
L0085  cbz      x20, L0097
L0086  mov      x0, x20
L0087  mov      x1, x21
L0088  mov      x3, x22
L0089  ldp      x19, x30, [sp, #0x30]
L0090  ldp      x21, x20, [sp, #0x20]
L0091  ldp      x23, x22, [sp, #0x10]
L0092  mov      w2, #0x23f8
L0093  mov      w4, #1
L0094  mov      x5, xzr
L0095  ldp      x25, x24, [sp], #0x40
L0096  b        GameClient::SendCSMsg@M19309
L0097  bl       ext_0008

; 9897  C4Game.PVPNetMgr::StartPvpRes
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0xde2]
L0007  ldr      x21, [x21, #0x210]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0023
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x210]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0x998]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0002
L0019  ldr      x0, [x0, #0xe08]
L0020  bl       ext_0003
L0021  mov      w8, #1
L0022  strb     w8, [x23, #0xde2]
L0023  ldr      x0, [x22]
L0024  adrp     x22, ext_0004
L0025  ldr      x21, [x21]
L0026  ldr      w8, [x0, #0xe0]
L0027  ldr      x22, [x22, #0x998]
L0028  cbnz     w8, L0030
L0029  bl       ext_0005
L0030  mov      x0, x21
L0031  mov      x1, xzr
L0032  bl       ext_0006
L0033  ldr      x8, [x22]
L0034  mov      x21, x0
L0035  ldr      w9, [x8, #0xe0]
L0036  cbnz     w9, L0039
L0037  mov      x0, x8
L0038  bl       ext_0005
L0039  mov      w0, w20
L0040  mov      x1, x19
L0041  mov      x2, x21
L0042  mov      x3, xzr
L0043  bl       DodUtil::CheckHaveError@M2462
L0044  tbnz     w0, #0, L0063
L0045  cbz      x19, L0067
L0046  ldr      x8, [x19, #0x18]
L0047  cbz      x8, L0067
L0048  ldr      x19, [x8, #0xa78]
L0049  cbz      x19, L0067
L0050  ldr      x8, [x19, #0x18]
L0051  cbz      x8, L0067
L0052  ldr      w8, [x8, #0x10]
L0053  cbz      w8, L0063
L0054  mov      x0, xzr
L0055  bl       UISys::get_Mgr@M26000
L0056  cbz      x0, L0067
L0057  ldr      x1, [x19, #0x18]
L0058  ldp      x19, x30, [sp, #0x20]
L0059  ldp      x21, x20, [sp, #0x10]
L0060  mov      x2, xzr
L0061  ldp      x23, x22, [sp], #0x30
L0062  b        UIManager::ShowTipMsg@M305
L0063  ldp      x19, x30, [sp, #0x20]
L0064  ldp      x21, x20, [sp, #0x10]
L0065  ldp      x23, x22, [sp], #0x30
L0066  ret
L0067  bl       ext_0007

; 9898  C4Game.PVPNetMgr::PvpRecommendReq
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  adrp     x22, ext_0001
L0005  ldrb     w8, [x21, #0xde3]
L0006  ldr      x22, [x22, #0xe28]
L0007  mov      w20, w1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0024
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0xed0]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0003
L0014  ldr      x0, [x0, #0x218]
L0015  bl       ext_0002
L0016  adrp     x0, ext_0001
L0017  ldr      x0, [x0, #0xe28]
L0018  bl       ext_0002
L0019  adrp     x0, ext_0001
L0020  ldr      x0, [x0, #0xe38]
L0021  bl       ext_0002
L0022  mov      w8, #1
L0023  strb     w8, [x21, #0xde3]
L0024  ldr      x0, [x22]
L0025  ldr      w8, [x0, #0xe0]
L0026  cbnz     w8, L0028
L0027  bl       ext_0004
L0028  mov      w0, #0x23fa
L0029  mov      x1, xzr
L0030  bl       ProtoUtil::BuildCSMsg@M19366
L0031  cbz      x0, L0066
L0032  ldr      x8, [x0, #0x18]
L0033  mov      x21, x0
L0034  cbz      x8, L0066
L0035  ldr      x8, [x8, #0xa88]
L0036  cbz      x8, L0066
L0037  adrp     x9, ext_0001
L0038  ldr      x9, [x9, #0xe38]
L0039  strb     w20, [x8, #0x10]
L0040  adrp     x20, ext_0001
L0041  adrp     x22, ext_0003
L0042  ldr      x0, [x9]
L0043  ldr      x20, [x20, #0xed0]
L0044  ldr      x22, [x22, #0x218]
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
L0060  mov      w2, #0x23fb
L0061  mov      w4, #1
L0062  mov      x3, x22
L0063  mov      x5, xzr
L0064  ldr      x22, [sp], #0x30
L0065  b        GameClient::SendCSMsg@M19309
L0066  bl       ext_0007

; 9899  C4Game.PVPNetMgr::PvpRecommendRes
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0xde4]
L0007  ldr      x21, [x21, #0x220]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0023
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x220]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0x998]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0002
L0019  ldr      x0, [x0, #0xe08]
L0020  bl       ext_0003
L0021  mov      w8, #1
L0022  strb     w8, [x23, #0xde4]
L0023  ldr      x0, [x22]
L0024  adrp     x22, ext_0004
L0025  ldr      x21, [x21]
L0026  ldr      w8, [x0, #0xe0]
L0027  ldr      x22, [x22, #0x998]
L0028  cbnz     w8, L0030
L0029  bl       ext_0005
L0030  mov      x0, x21
L0031  mov      x1, xzr
L0032  bl       ext_0006
L0033  ldr      x8, [x22]
L0034  mov      x21, x0
L0035  ldr      w9, [x8, #0xe0]
L0036  cbnz     w9, L0039
L0037  mov      x0, x8
L0038  bl       ext_0005
L0039  mov      w0, w20
L0040  mov      x1, x19
L0041  mov      x2, x21
L0042  mov      x3, xzr
L0043  bl       DodUtil::CheckHaveError@M2462
L0044  tbnz     w0, #0, L0063
L0045  cbz      x19, L0067
L0046  ldr      x8, [x19, #0x18]
L0047  cbz      x8, L0067
L0048  ldr      x19, [x8, #0xa90]
L0049  cbz      x19, L0067
L0050  ldr      x8, [x19, #0x18]
L0051  cbz      x8, L0067
L0052  ldr      w8, [x8, #0x10]
L0053  cbz      w8, L0063
L0054  mov      x0, xzr
L0055  bl       UISys::get_Mgr@M26000
L0056  cbz      x0, L0067
L0057  ldr      x1, [x19, #0x18]
L0058  ldp      x19, x30, [sp, #0x20]
L0059  ldp      x21, x20, [sp, #0x10]
L0060  mov      x2, xzr
L0061  ldp      x23, x22, [sp], #0x30
L0062  b        UIManager::ShowTipMsg@M305
L0063  ldp      x19, x30, [sp, #0x20]
L0064  ldp      x21, x20, [sp, #0x10]
L0065  ldp      x23, x22, [sp], #0x30
L0066  ret
L0067  bl       ext_0007

; 9904  C4Game.PVPNetMgr::PvpSaoDangReq
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_0000
L0004  adrp     x23, ext_0001
L0005  ldrb     w8, [x22, #0xde9]
L0006  ldr      x23, [x23, #0xe28]
L0007  mov      w20, w2
L0008  mov      x21, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0xed0]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0003
L0015  ldr      x0, [x0, #0x270]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0001
L0018  ldr      x0, [x0, #0xe28]
L0019  bl       ext_0002
L0020  adrp     x0, ext_0001
L0021  ldr      x0, [x0, #0xe38]
L0022  bl       ext_0002
L0023  mov      w8, #1
L0024  strb     w8, [x22, #0xde9]
L0025  ldr      x0, [x23]
L0026  ldr      w8, [x0, #0xe0]
L0027  cbnz     w8, L0029
L0028  bl       ext_0004
L0029  mov      w0, #0x23ff
L0030  mov      x1, xzr
L0031  bl       ProtoUtil::BuildCSMsg@M19366
L0032  cbz      x0, L0068
L0033  ldr      x8, [x0, #0x18]
L0034  mov      x22, x0
L0035  cbz      x8, L0068
L0036  ldr      x8, [x8, #0xab0]
L0037  cbz      x8, L0068
L0038  adrp     x9, ext_0001
L0039  ldr      x9, [x9, #0xe38]
L0040  str      x21, [x8, #0x18]
L0041  strb     w20, [x8, #0x10]
L0042  adrp     x20, ext_0001
L0043  ldr      x0, [x9]
L0044  adrp     x21, ext_0003
L0045  ldr      x20, [x20, #0xed0]
L0046  ldr      x21, [x21, #0x270]
L0047  bl       ext_0005
L0048  ldr      x8, [x20]
L0049  mov      x20, x0
L0050  mov      x0, x8
L0051  bl       ext_0006
L0052  ldr      x2, [x21]
L0053  mov      x1, x19
L0054  mov      x3, xzr
L0055  mov      x21, x0
L0056  bl       CSMsgDelegate::.ctor@M19291
L0057  cbz      x20, L0068
L0058  mov      x0, x20
L0059  mov      x3, x21
L0060  ldp      x19, x30, [sp, #0x20]
L0061  ldp      x21, x20, [sp, #0x10]
L0062  mov      w2, #0x2400
L0063  mov      w4, #1
L0064  mov      x1, x22
L0065  mov      x5, xzr
L0066  ldp      x23, x22, [sp], #0x30
L0067  b        GameClient::SendCSMsg@M19309
L0068  bl       ext_0007

; 9905  C4Game.PVPNetMgr::PvpSaoDangRes
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_0000
L0005  adrp     x22, ext_0001
L0006  adrp     x23, ext_0002
L0007  ldrb     w8, [x24, #0xdea]
L0008  ldr      x22, [x22, #0x278]
L0009  ldr      x23, [x23, #0xe08]
L0010  mov      x20, x2
L0011  mov      w21, w1
L0012  mov      x19, x0
L0013  tbnz     w8, #0, L0037
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0x278]
L0016  bl       ext_0003
L0017  adrp     x0, ext_0004
L0018  ldr      x0, [x0, #0x760]
L0019  bl       ext_0003
L0020  adrp     x0, ext_0005
L0021  ldr      x0, [x0, #0x998]
L0022  bl       ext_0003
L0023  adrp     x0, ext_0005
L0024  ldr      x0, [x0, #0x9d0]
L0025  bl       ext_0003
L0026  adrp     x0, ext_0005
L0027  ldr      x0, [x0, #0x5e0]
L0028  bl       ext_0003
L0029  adrp     x0, ext_0005
L0030  ldr      x0, [x0, #0x9d8]
L0031  bl       ext_0003
L0032  adrp     x0, ext_0002
L0033  ldr      x0, [x0, #0xe08]
L0034  bl       ext_0003
L0035  mov      w8, #1
L0036  strb     w8, [x24, #0xdea]
L0037  ldr      x0, [x23]
L0038  adrp     x23, ext_0005
L0039  ldr      x22, [x22]
L0040  ldr      w8, [x0, #0xe0]
L0041  ldr      x23, [x23, #0x998]
L0042  cbnz     w8, L0044
L0043  bl       ext_0006
L0044  mov      x0, x22
L0045  mov      x1, xzr
L0046  bl       ext_0007
L0047  ldr      x8, [x23]
L0048  mov      x22, x0
L0049  ldr      w9, [x8, #0xe0]
L0050  cbnz     w9, L0053
L0051  mov      x0, x8
L0052  bl       ext_0006
L0053  mov      w0, w21
L0054  mov      x1, x20
L0055  mov      x2, x22
L0056  mov      x3, xzr
L0057  bl       DodUtil::CheckHaveError@M2462
L0058  tbz      w0, #0, L0064
L0059  ldp      x19, x30, [sp, #0x30]
L0060  ldp      x21, x20, [sp, #0x20]
L0061  ldp      x23, x22, [sp, #0x10]
L0062  ldr      x24, [sp], #0x40
L0063  ret
L0064  cbz      x20, L0143
L0065  ldr      x8, [x20, #0x18]
L0066  cbz      x8, L0143
L0067  ldr      x20, [x8, #0xab8]
L0068  cbz      x20, L0143
L0069  ldr      x8, [x20, #0x18]
L0070  cbz      x8, L0143
L0071  ldr      w8, [x8, #0x10]
L0072  cbz      w8, L0083
L0073  mov      x0, xzr
L0074  bl       UISys::get_Mgr@M26000
L0075  cbz      x0, L0143
L0076  ldr      x1, [x20, #0x18]
L0077  ldp      x19, x30, [sp, #0x30]
L0078  ldp      x21, x20, [sp, #0x20]
L0079  ldp      x23, x22, [sp, #0x10]
L0080  mov      x2, xzr
L0081  ldr      x24, [sp], #0x40
L0082  b        UIManager::ShowTipMsg@M305
L0083  ldrb     w1, [x20, #0x10]
L0084  adrp     x22, ext_0005
L0085  adrp     x21, ext_0005
L0086  ldr      x22, [x22, #0x5e0]
L0087  ldr      x21, [x21, #0x9d0]
L0088  mov      x0, x19
L0089  bl       PVPNetMgr::PvpRecommendReq@M9898
L0090  ldr      x0, [x22]
L0091  ldr      w8, [x0, #0xe0]
L0092  cbnz     w8, L0094
L0093  bl       ext_0006
L0094  ldr      x0, [x21]
L0095  bl       ext_0008
L0096  cbz      x0, L0143
L0097  adrp     x10, ext_0005
L0098  ldr      x8, [x0]
L0099  ldr      x10, [x10, #0x9d8]
L0100  adrp     x21, ext_0004
L0101  ldr      x20, [x20, #0x20]
L0102  ldrh     w9, [x8, #0x12e]
L0103  ldr      x1, [x10]
L0104  ldr      x21, [x21, #0x760]
L0105  mov      x19, x0
L0106  cbz      x9, L0115
L0107  ldr      x10, [x8, #0xb0]
L0108  add      x10, x10, #8
L0109  ldur     x11, [x10, #-8]
L0110  cmp      x11, x1
L0111  b.eq     L0119
L0112  subs     x9, x9, #1
L0113  add      x10, x10, #0x10
L0114  b.ne     L0109
L0115  mov      w2, #0xe
L0116  mov      x0, x19
L0117  bl       ext_0009
L0118  b        L0123
L0119  ldr      w9, [x10]
L0120  add      w9, w9, #0xe
L0121  add      x8, x8, w9, sxtw #4
L0122  add      x0, x8, #0x138
L0123  ldp      x8, x5, [x0]
L0124  mov      w3, #1
L0125  mov      w4, #1
L0126  mov      x0, x19
L0127  mov      x1, x20
L0128  mov      w2, wzr
L0129  blr      x8
L0130  ldr      x0, [x21]
L0131  bl       ext_0010
L0132  cbz      x0, L0143
L0133  ldp      x19, x30, [sp, #0x30]
L0134  ldp      x21, x20, [sp, #0x20]
L0135  ldp      x23, x22, [sp, #0x10]
L0136  mov      w1, #0xd0
L0137  mov      w2, #3
L0138  mov      x3, xzr
L0139  mov      w4, wzr
L0140  mov      x5, xzr
L0141  ldr      x24, [sp], #0x40
L0142  b        PlayerRankNetMgr::PlayerRankReq@M10066
L0143  bl       ext_0011
