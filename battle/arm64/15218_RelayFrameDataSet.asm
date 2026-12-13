; 102458  RelayFrameDataSet::get_SvrFps()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xb8a]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xb8a]
L0013  ldr      x0, [x20]
L0014  ldr      w19, [x19, #0x10]
L0015  ldr      w8, [x0, #0xe0]
L0016  cbnz     w8, L0018
L0017  bl       ext_00016
L0018  mov      w0, w19
L0019  ldp      x19, x30, [sp, #0x10]
L0020  mov      x1, xzr
L0021  ldp      x21, x20, [sp], #0x20
L0022  b        FP::op_Implicit

; 102459  RelayFrameDataSet::get_ClientFrameBuffCount()
L0000  ldr      w0, [x0, #0x14]
L0001  ret

; 102460  RelayFrameDataSet::.ctor(clientFps)
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x26, ext_00000
L0006  adrp     x27, ext_00184
L0007  adrp     x21, ext_00184
L0008  adrp     x25, ext_00184
L0009  adrp     x24, ext_00184
L0010  adrp     x23, ext_00184
L0011  adrp     x22, ext_00184
L0012  ldr      x27, [x27, #0x5b0]
L0013  ldrb     w8, [x26, #0xb8b]
L0014  ldr      x21, [x21, #0x5b8]
L0015  ldr      x25, [x25, #0x5c0]
L0016  ldr      x24, [x24, #0x5c8]
L0017  ldr      x23, [x23, #0x5d0]
L0018  ldr      x22, [x22, #0x5d8]
L0019  mov      w19, w1
L0020  mov      x20, x0
L0021  tbnz     w8, #0, L0042
L0022  adrp     x0, ext_00184
L0023  ldr      x0, [x0, #0x5c8]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00184
L0026  ldr      x0, [x0, #0x5b8]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00184
L0029  ldr      x0, [x0, #0x5b0]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00184
L0032  ldr      x0, [x0, #0x5c0]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00184
L0035  ldr      x0, [x0, #0x5d8]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00184
L0038  ldr      x0, [x0, #0x5d0]
L0039  bl       ext_00002
L0040  mov      w8, #1
L0041  strb     w8, [x26, #0xb8b]
L0042  ldr      x0, [x27]
L0043  bl       ext_00004
L0044  ldr      x1, [x21]
L0045  mov      x21, x0
L0046  bl       ext_00055
L0047  str      x21, [x20, #0x28]
L0048  ldr      x0, [x25]
L0049  bl       ext_00004
L0050  ldr      x1, [x24]
L0051  mov      x21, x0
L0052  bl       ext_00055
L0053  str      x21, [x20, #0x30]
L0054  ldr      x0, [x23]
L0055  bl       ext_00004
L0056  ldr      x1, [x22]
L0057  mov      x21, x0
L0058  bl       ext_00540
L0059  mov      x0, x20
L0060  mov      x1, xzr
L0061  str      x21, [x20, #0x38]
L0062  bl       ext_00015
L0063  str      w19, [x20, #0x18]
L0064  ldp      x19, x30, [sp, #0x40]
L0065  ldp      x21, x20, [sp, #0x30]
L0066  ldp      x23, x22, [sp, #0x20]
L0067  ldp      x25, x24, [sp, #0x10]
L0068  ldp      x27, x26, [sp], #0x50
L0069  ret

; 102461  RelayFrameDataSet::Init(playerCnt, allPlayer, svrFps)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      w19, w3
L0003  mov      x20, x0
L0004  bl       RelayFrameDataSet::UpdateListPlayer
L0005  ldr      w8, [x20, #0x18]
L0006  sdiv     w8, w8, w19
L0007  stp      w19, w8, [x20, #0x10]
L0008  ldp      x19, x30, [sp, #0x10]
L0009  ldr      x20, [sp], #0x20
L0010  ret

; 102462  RelayFrameDataSet::UpdateListPlayer(playerCnt, allPlayer)
L0000  sub      sp, sp, #0x50
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x22, ext_00000
L0006  ldrb     w8, [x22, #0xb8c]
L0007  mov      x19, x2
L0008  mov      w20, w1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00184
L0012  ldr      x0, [x0, #0x5e0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00184
L0015  ldr      x0, [x0, #0x5e8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00184
L0018  ldr      x0, [x0, #0x5f0]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x22, #0xb8c]
L0022  str      xzr, [sp, #8]
L0023  ldr      x8, [x21, #0x28]
L0024  cbz      x8, L0087
L0025  ldp      w2, w9, [x8, #0x18]
L0026  add      w9, w9, #1
L0027  cmp      w2, #1
L0028  stp      wzr, w9, [x8, #0x18]
L0029  b.lt     L0034
L0030  ldr      x0, [x8, #0x10]
L0031  mov      w1, wzr
L0032  mov      x3, xzr
L0033  bl       ext_00059
L0034  cmp      w20, #1
L0035  b.lt     L0081
L0036  adrp     x24, ext_00184
L0037  adrp     x25, ext_00184
L0038  ldr      x24, [x24, #0x5e0]
L0039  ldr      x25, [x25, #0x5e8]
L0040  mov      w23, wzr
L0041  ldr      x0, [x24]
L0042  bl       ext_00004
L0043  mov      x1, xzr
L0044  mov      x22, x0
L0045  bl       ext_00015
L0046  str      x22, [sp, #8]
L0047  cbz      x19, L0087
L0048  ldr      w8, [x19, #0x18]
L0049  cmp      w23, w8
L0050  b.hs     L0088
L0051  add      x8, x19, w23, sxtw #3
L0052  ldr      x0, [x8, #0x20]
L0053  cbz      x0, L0087
L0054  add      x1, sp, #8
L0055  bl       CSRelayRoomPlayerInfo::CopyTo
L0056  ldr      x0, [x21, #0x28]
L0057  cbz      x0, L0087
L0058  ldr      w10, [x0, #0x1c]
L0059  ldr      x1, [sp, #8]
L0060  ldr      x8, [x0, #0x10]
L0061  ldr      x9, [x25]
L0062  add      w10, w10, #1
L0063  str      w10, [x0, #0x1c]
L0064  cbz      x8, L0087
L0065  ldrsw    x10, [x0, #0x18]
L0066  ldr      w11, [x8, #0x18]
L0067  cmp      w10, w11
L0068  b.hs     L0074
L0069  add      w9, w10, #1
L0070  add      x8, x8, x10, lsl #3
L0071  str      w9, [x0, #0x18]
L0072  str      x1, [x8, #0x20]
L0073  b        L0078
L0074  ldr      x8, [x9, #0x20]
L0075  ldr      x8, [x8, #0xc0]
L0076  ldr      x2, [x8, #0x70]
L0077  bl       ext_00075
L0078  add      w23, w23, #1
L0079  cmp      w20, w23
L0080  b.ne     L0041
L0081  ldp      x19, x30, [sp, #0x40]
L0082  ldp      x21, x20, [sp, #0x30]
L0083  ldp      x23, x22, [sp, #0x20]
L0084  ldp      x25, x24, [sp, #0x10]
L0085  add      sp, sp, #0x50
L0086  ret
L0087  bl       ext_00011
L0088  bl       ext_00012

; 102463  RelayFrameDataSet::get_RecvedRunSvrFrameId()
L0000  ldr      w8, [x0, #0x1c]
L0001  cbz      w8, L0007
L0002  ldr      w9, [x0, #0x14]
L0003  sub      w8, w8, #1
L0004  udiv     w8, w8, w9
L0005  add      w0, w8, #1
L0006  ret
L0007  mov      w0, wzr
L0008  ret

; 102464  RelayFrameDataSet::get_ClientRunFrameId()
L0000  ldr      w0, [x0, #0x20]
L0001  ret

; 102465  RelayFrameDataSet::get_FrameCountInQueue()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xb8d]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00184
L0007  ldr      x0, [x0, #0x5f8]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xb8d]
L0011  ldr      x8, [x19, #0x38]
L0012  cbz      x8, L0017
L0013  ldr      w0, [x8, #0x20]
L0014  ldp      x19, x30, [sp, #0x10]
L0015  ldr      x20, [sp], #0x20
L0016  ret
L0017  bl       ext_00011

; 102466  RelayFrameDataSet::GetClientFrameIdFromSvrId(svrFrameId)
L0000  ldr      w8, [x0, #0x14]
L0001  sub      w9, w1, #1
L0002  mov      w10, #1
L0003  madd     w0, w8, w9, w10
L0004  ret

; 102467  RelayFrameDataSet::GetClientFrameEndIdFrameSvrId(svrFrameId)
L0000  ldr      w8, [x0, #0x14]
L0001  mul      w0, w8, w1
L0002  ret

; 102468  RelayFrameDataSet::ProcessFrameData(frameData)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  cbz      x1, L0047
L0004  ldr      w8, [x1, #0x10]
L0005  ldr      w9, [x0, #0x14]
L0006  ldr      w10, [x0, #0x1c]
L0007  mov      x19, x1
L0008  sub      w8, w8, #1
L0009  mul      w22, w9, w8
L0010  add      w8, w22, #1
L0011  mov      x20, x0
L0012  cmp      w8, w10
L0013  b.ls     L0043
L0014  mov      x0, x20
L0015  mov      x1, x19
L0016  str      w8, [x19, #0x10]
L0017  bl       RelayFrameDataSet::TryPushToRunQueue
L0018  tbnz     w0, #0, L0022
L0019  mov      x0, x20
L0020  mov      x1, x19
L0021  bl       RelayFrameDataSet::AddToWaitFrame
L0022  strb     wzr, [x19, #0x18]
L0023  ldr      w8, [x20, #0x14]
L0024  sub      w8, w8, #1
L0025  cmp      w8, #1
L0026  b.lt     L0043
L0027  mov      w21, wzr
L0028  add      w22, w22, #2
L0029  add      w8, w22, w21
L0030  mov      x0, x20
L0031  mov      x1, x19
L0032  str      w8, [x19, #0x10]
L0033  bl       RelayFrameDataSet::TryPushToRunQueue
L0034  tbnz     w0, #0, L0038
L0035  mov      x0, x20
L0036  mov      x1, x19
L0037  bl       RelayFrameDataSet::AddToWaitFrame
L0038  ldr      w8, [x20, #0x14]
L0039  add      w21, w21, #1
L0040  sub      w8, w8, #1
L0041  cmp      w21, w8
L0042  b.lt     L0029
L0043  ldp      x19, x30, [sp, #0x20]
L0044  ldp      x21, x20, [sp, #0x10]
L0045  ldr      x22, [sp], #0x30
L0046  ret
L0047  bl       ext_00011

; 102469  RelayFrameDataSet::CanRunNextFrame(frameId)
L0000  ldr      w8, [x0, #0x1c]
L0001  cmp      w8, w1
L0002  cset     w0, hs
L0003  ret

; 102470  RelayFrameDataSet::GetFrameData(frameId)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xb8e]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00184
L0008  ldr      x0, [x0, #0x620]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xb8e]
L0012  ldr      x0, [x20, #0x38]
L0013  cbz      x0, L0022
L0014  adrp     x8, ext_00184
L0015  ldr      x8, [x8, #0x620]
L0016  ldr      x1, [x8]
L0017  bl       ext_00541
L0018  str      w19, [x20, #0x20]
L0019  ldp      x19, x30, [sp, #0x10]
L0020  ldp      x21, x20, [sp], #0x20
L0021  ret
L0022  bl       ext_00011

; 102471  RelayFrameDataSet::EndFrame(frameId)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xb8f]
L0005  mov      w20, w1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_00184
L0009  ldr      x0, [x0, #0x628]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00184
L0012  ldr      x0, [x0, #0x610]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00184
L0015  ldr      x0, [x0, #0x618]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00184
L0018  ldr      x0, [x0, #0x630]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x21, #0xb8f]
L0022  mov      x0, x19
L0023  mov      w1, w20
L0024  bl       RelayFrameDataSet::GetFrameData
L0025  ldr      x8, [x19, #0x38]
L0026  cbz      x8, L0061
L0027  adrp     x9, ext_00184
L0028  ldr      x9, [x9, #0x630]
L0029  mov      x20, x0
L0030  mov      x0, x8
L0031  ldr      x1, [x9]
L0032  bl       ext_00542
L0033  mov      x1, x20
L0034  bl       RelayFrameDataSet::FreeFrameData
L0035  ldr      x0, [x19, #0x30]
L0036  cbz      x0, L0061
L0037  adrp     x21, ext_00184
L0038  adrp     x22, ext_00184
L0039  ldr      x21, [x21, #0x618]
L0040  ldr      x22, [x22, #0x628]
L0041  mov      w20, wzr
L0042  ldr      w8, [x0, #0x18]
L0043  cmp      w20, w8
L0044  b.ge     L0062
L0045  ldr      x2, [x21]
L0046  mov      w1, w20
L0047  bl       ext_00039
L0048  mov      x1, x0
L0049  mov      x0, x19
L0050  bl       RelayFrameDataSet::TryPushToRunQueue
L0051  tbz      w0, #0, L0058
L0052  ldr      x0, [x19, #0x30]
L0053  cbz      x0, L0061
L0054  ldr      x2, [x22]
L0055  mov      w1, w20
L0056  bl       ext_00086
L0057  sub      w20, w20, #1
L0058  ldr      x0, [x19, #0x30]
L0059  add      w20, w20, #1
L0060  cbnz     x0, L0042
L0061  bl       ext_00011
L0062  ldp      x19, x30, [sp, #0x20]
L0063  ldp      x21, x20, [sp, #0x10]
L0064  ldr      x22, [sp], #0x30
L0065  ret

; 102472  RelayFrameDataSet::TryPushToRunQueue(frameData)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xb90]
L0004  mov      x20, x1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00184
L0008  ldr      x0, [x0, #0x600]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xb90]
L0012  cbz      x20, L0037
L0013  ldr      w8, [x19, #0x1c]
L0014  ldr      w9, [x20, #0x10]
L0015  add      w8, w8, #1
L0016  cmp      w8, w9
L0017  b.ne     L0033
L0018  mov      x1, x20
L0019  bl       RelayFrameDataSet::CloneFrameData
L0020  ldr      x8, [x19, #0x38]
L0021  cbz      x8, L0037
L0022  adrp     x9, ext_00184
L0023  ldr      x9, [x9, #0x600]
L0024  mov      x1, x0
L0025  mov      x0, x8
L0026  ldr      x2, [x9]
L0027  bl       ext_00543
L0028  ldr      w8, [x19, #0x1c]
L0029  mov      w0, #1
L0030  add      w8, w8, #1
L0031  str      w8, [x19, #0x1c]
L0032  b        L0034
L0033  mov      w0, wzr
L0034  ldp      x19, x30, [sp, #0x10]
L0035  ldp      x21, x20, [sp], #0x20
L0036  ret
L0037  bl       ext_00011

; 102473  RelayFrameDataSet::AddToWaitFrame(frameData)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xb91]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_00184
L0009  ldr      x0, [x0, #0x608]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00184
L0012  ldr      x0, [x0, #0x610]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00184
L0015  ldr      x0, [x0, #0x618]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xb91]
L0019  ldr      x0, [x19, #0x30]
L0020  cbz      x0, L0073
L0021  adrp     x23, ext_00184
L0022  adrp     x22, ext_00184
L0023  ldr      x23, [x23, #0x618]
L0024  ldr      x22, [x22, #0x608]
L0025  mov      w21, wzr
L0026  ldr      w8, [x0, #0x18]
L0027  cmp      w21, w8
L0028  b.ge     L0042
L0029  ldr      x2, [x23]
L0030  mov      w1, w21
L0031  bl       ext_00039
L0032  cbz      x0, L0073
L0033  cbz      x20, L0073
L0034  ldr      w8, [x0, #0x10]
L0035  ldr      w9, [x20, #0x10]
L0036  cmp      w8, w9
L0037  b.eq     L0061
L0038  ldr      x0, [x19, #0x30]
L0039  add      w21, w21, #1
L0040  cbnz     x0, L0026
L0041  b        L0073
L0042  mov      x1, x20
L0043  bl       RelayFrameDataSet::CloneFrameData
L0044  ldr      x8, [x19, #0x30]
L0045  cbz      x8, L0073
L0046  ldr      w11, [x8, #0x1c]
L0047  ldr      x9, [x8, #0x10]
L0048  ldr      x10, [x22]
L0049  add      w11, w11, #1
L0050  str      w11, [x8, #0x1c]
L0051  cbz      x9, L0073
L0052  ldrsw    x11, [x8, #0x18]
L0053  ldr      w12, [x9, #0x18]
L0054  mov      x1, x0
L0055  cmp      w11, w12
L0056  b.hs     L0065
L0057  add      w10, w11, #1
L0058  add      x9, x9, x11, lsl #3
L0059  str      w10, [x8, #0x18]
L0060  str      x1, [x9, #0x20]
L0061  ldp      x19, x30, [sp, #0x20]
L0062  ldp      x21, x20, [sp, #0x10]
L0063  ldp      x23, x22, [sp], #0x30
L0064  ret
L0065  ldr      x9, [x10, #0x20]
L0066  ldp      x19, x30, [sp, #0x20]
L0067  ldp      x21, x20, [sp, #0x10]
L0068  mov      x0, x8
L0069  ldr      x9, [x9, #0xc0]
L0070  ldr      x2, [x9, #0x70]
L0071  ldp      x23, x22, [sp], #0x30
L0072  b        ext_00075
L0073  bl       ext_00011

; 102474  RelayFrameDataSet::CloneFrameData(frameData)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x20, ext_00184
L0005  ldrb     w8, [x21, #0xb92]
L0006  ldr      x20, [x20, #0x638]
L0007  mov      x19, x1
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0x648]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0x638]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x21, #0xb92]
L0017  ldr      x0, [x20]
L0018  str      xzr, [sp, #8]
L0019  bl       ext_00030
L0020  cbz      x0, L0035
L0021  adrp     x8, ext_00184
L0022  ldr      x8, [x8, #0x648]
L0023  ldr      x1, [x8]
L0024  bl       ext_00544
L0025  str      x0, [sp, #8]
L0026  cbz      x19, L0035
L0027  add      x1, sp, #8
L0028  mov      x0, x19
L0029  bl       CSRelaySyncOneFrameData::CopyTo
L0030  ldr      x0, [sp, #8]
L0031  ldp      x19, x30, [sp, #0x20]
L0032  ldp      x21, x20, [sp, #0x10]
L0033  add      sp, sp, #0x30
L0034  ret
L0035  bl       ext_00011

; 102475  RelayFrameDataSet::FreeFrameData(frameData)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00184
L0004  ldrb     w8, [x20, #0xb93]
L0005  ldr      x21, [x21, #0x638]
L0006  mov      x19, x1
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00184
L0009  ldr      x0, [x0, #0x640]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00184
L0012  ldr      x0, [x0, #0x638]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0xb93]
L0016  ldr      x0, [x21]
L0017  bl       ext_00030
L0018  cbz      x0, L0026
L0019  adrp     x8, ext_00184
L0020  ldr      x8, [x8, #0x640]
L0021  mov      x1, x19
L0022  ldp      x19, x30, [sp, #0x10]
L0023  ldr      x2, [x8]
L0024  ldp      x21, x20, [sp], #0x20
L0025  b        ext_00545
L0026  bl       ext_00011
