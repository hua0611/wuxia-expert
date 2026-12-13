; 100502  FTimerMgr::OnInit()
L0000  mov      w0, #1
L0001  ret

; 100503  FTimerMgr::OnDestroy()
L0000  add      x1, x0, #0x38
L0001  b        FTimerMgr::DestroyTimer

; 100504  FTimerMgr::CreateLoopTimer(timer, source, interval, timerAction)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_00336
L0005  ldrb     w8, [x24, #0xf2]
L0006  mov      x22, x4
L0007  mov      x23, x3
L0008  mov      x20, x2
L0009  mov      x19, x1
L0010  mov      x21, x0
L0011  tbnz     w8, #0, L0029
L0012  adrp     x0, ext_00023
L0013  ldr      x0, [x0, #0x498]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x698]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00018
L0019  ldr      x0, [x0, #0xb58]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0xaa0]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00332
L0025  ldr      x0, [x0, #0x860]
L0026  bl       ext_00002
L0027  mov      w8, #1
L0028  strb     w8, [x24, #0xf2]
L0029  ldr      x8, [x19]
L0030  cbz      x8, L0033
L0031  ldrb     w8, [x8, #0x30]
L0032  cbz      w8, L0081
L0033  adrp     x25, ext_00001
L0034  ldr      x25, [x25, #0x698]
L0035  adrp     x24, ext_00001
L0036  ldr      x0, [x25]
L0037  ldr      w8, [x0, #0xe0]
L0038  ldr      x24, [x24, #0xaa0]
L0039  cbnz     w8, L0042
L0040  bl       ext_00016
L0041  ldr      x0, [x25]
L0042  ldr      x8, [x24]
L0043  ldr      x9, [x0, #0xb8]
L0044  ldr      w10, [x8, #0xe0]
L0045  ldr      x24, [x9, #0x60]
L0046  cbnz     w10, L0049
L0047  mov      x0, x8
L0048  bl       ext_00016
L0049  mov      x0, x23
L0050  mov      x1, x24
L0051  mov      x2, xzr
L0052  bl       TSMath::Max
L0053  mov      x1, x20
L0054  mov      x2, x22
L0055  mov      x23, x0
L0056  bl       FTimerMgr::AllocTimer
L0057  str      x0, [x19]
L0058  cbz      x0, L0113
L0059  mov      w8, #1
L0060  str      wzr, [x0, #0x4c]
L0061  strb     w8, [x0, #0x32]
L0062  str      x23, [x0, #0x38]
L0063  mov      x0, x21
L0064  mov      x1, xzr
L0065  bl       BattleSystem::get_Context
L0066  cbz      x0, L0113
L0067  ldr      x0, [x0, #0x20]
L0068  mov      x1, x23
L0069  mov      x2, xzr
L0070  bl       FP::op_Addition
L0071  ldr      x8, [x21, #0x18]
L0072  cbz      x8, L0113
L0073  ldr      x1, [x19]
L0074  ldp      x19, x30, [sp, #0x30]
L0075  ldp      x21, x20, [sp, #0x20]
L0076  ldp      x23, x22, [sp, #0x10]
L0077  mov      x2, x0
L0078  mov      x0, x8
L0079  ldp      x25, x24, [sp], #0x40
L0080  b        FTimerList::AddSorted
L0081  adrp     x8, ext_00018
L0082  ldr      x8, [x8, #0xb58]
L0083  mov      w1, #1
L0084  ldr      x0, [x8]
L0085  bl       ext_00007
L0086  cbz      x0, L0113
L0087  mov      x19, x0
L0088  cbz      x20, L0094
L0089  ldr      x8, [x19]
L0090  mov      x0, x20
L0091  ldr      x1, [x8, #0x40]
L0092  bl       ext_00019
L0093  cbz      x0, L0115
L0094  ldr      w8, [x19, #0x18]
L0095  cbz      w8, L0114
L0096  adrp     x8, ext_00023
L0097  ldr      x8, [x8, #0x498]
L0098  str      x20, [x19, #0x20]
L0099  adrp     x20, ext_00332
L0100  ldr      x0, [x8]
L0101  ldr      w8, [x0, #0xe0]
L0102  ldr      x20, [x20, #0x860]
L0103  cbnz     w8, L0105
L0104  bl       ext_00016
L0105  ldr      x0, [x20]
L0106  mov      x1, x19
L0107  ldp      x19, x30, [sp, #0x30]
L0108  ldp      x21, x20, [sp, #0x20]
L0109  ldp      x23, x22, [sp, #0x10]
L0110  mov      x2, xzr
L0111  ldp      x25, x24, [sp], #0x40
L0112  b        ext_00070
L0113  bl       ext_00011
L0114  bl       ext_00012
L0115  bl       ext_00020
L0116  mov      x1, xzr
L0117  bl       ext_00021

; 100505  FTimerMgr::CreateOnceTimer(source, elapse, timerAction)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00336
L0004  ldrb     w8, [x23, #0xf3]
L0005  mov      x21, x3
L0006  mov      x20, x2
L0007  mov      x22, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x23, #0xf3]
L0015  mov      x1, x22
L0016  mov      x2, x21
L0017  bl       FTimerMgr::AllocTimer
L0018  cbz      x0, L0049
L0019  mov      w8, #1
L0020  mov      x21, x0
L0021  str      w8, [x0, #0x4c]
L0022  mov      x0, x19
L0023  mov      x1, xzr
L0024  bl       BattleSystem::get_Context
L0025  cbz      x0, L0049
L0026  adrp     x8, ext_00001
L0027  ldr      x8, [x8, #0x698]
L0028  ldr      x22, [x0, #0x20]
L0029  ldr      x8, [x8]
L0030  ldr      w9, [x8, #0xe0]
L0031  cbnz     w9, L0034
L0032  mov      x0, x8
L0033  bl       ext_00016
L0034  mov      x0, x22
L0035  mov      x1, x20
L0036  mov      x2, xzr
L0037  bl       FP::op_Addition
L0038  ldr      x8, [x19, #0x20]
L0039  cbz      x8, L0049
L0040  mov      x2, x0
L0041  mov      x0, x8
L0042  mov      x1, x21
L0043  bl       FTimerList::AddSorted
L0044  mov      x0, x21
L0045  ldp      x19, x30, [sp, #0x20]
L0046  ldp      x21, x20, [sp, #0x10]
L0047  ldp      x23, x22, [sp], #0x30
L0048  ret
L0049  bl       ext_00011

; 100506  FTimerMgr::CreateLoopFrameTimer(timer, source, timerAction)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00336
L0004  ldrb     w8, [x23, #0xf4]
L0005  mov      x22, x3
L0006  mov      x19, x2
L0007  mov      x21, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0021
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0x498]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00018
L0014  ldr      x0, [x0, #0xb58]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00332
L0017  ldr      x0, [x0, #0x408]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x23, #0xf4]
L0021  ldr      x8, [x21]
L0022  cbz      x8, L0025
L0023  ldrb     w8, [x8, #0x30]
L0024  cbz      w8, L0039
L0025  mov      x1, x19
L0026  mov      x2, x22
L0027  bl       FTimerMgr::AllocTimer
L0028  str      x0, [x21]
L0029  cbz      x0, L0070
L0030  mov      w8, #2
L0031  str      w8, [x0, #0x4c]
L0032  mov      x1, x0
L0033  ldr      x0, [x20, #0x28]
L0034  cbz      x0, L0070
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldp      x23, x22, [sp], #0x30
L0038  b        FTimerList::AddTail
L0039  adrp     x8, ext_00018
L0040  ldr      x8, [x8, #0xb58]
L0041  mov      w1, #1
L0042  ldr      x0, [x8]
L0043  bl       ext_00007
L0044  cbz      x0, L0070
L0045  mov      x20, x0
L0046  cbz      x19, L0052
L0047  ldr      x8, [x20]
L0048  mov      x0, x19
L0049  ldr      x1, [x8, #0x40]
L0050  bl       ext_00019
L0051  cbz      x0, L0072
L0052  ldr      w8, [x20, #0x18]
L0053  cbz      w8, L0071
L0054  adrp     x8, ext_00023
L0055  ldr      x8, [x8, #0x498]
L0056  str      x19, [x20, #0x20]
L0057  adrp     x19, ext_00332
L0058  ldr      x0, [x8]
L0059  ldr      w8, [x0, #0xe0]
L0060  ldr      x19, [x19, #0x408]
L0061  cbnz     w8, L0063
L0062  bl       ext_00016
L0063  ldr      x0, [x19]
L0064  mov      x1, x20
L0065  ldp      x19, x30, [sp, #0x20]
L0066  ldp      x21, x20, [sp, #0x10]
L0067  mov      x2, xzr
L0068  ldp      x23, x22, [sp], #0x30
L0069  b        ext_00070
L0070  bl       ext_00011
L0071  bl       ext_00012
L0072  bl       ext_00020
L0073  mov      x1, xzr
L0074  bl       ext_00021

; 100507  FTimerMgr::CreateOnceFrameTimer(source, timerAction)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      x20, x0
L0003  bl       FTimerMgr::AllocTimer
L0004  cbz      x0, L0016
L0005  mov      w8, #3
L0006  str      w8, [x0, #0x4c]
L0007  mov      x19, x0
L0008  ldr      x0, [x20, #0x30]
L0009  cbz      x0, L0016
L0010  mov      x1, x19
L0011  bl       FTimerList::AddTail
L0012  mov      x0, x19
L0013  ldp      x19, x30, [sp, #0x10]
L0014  ldr      x20, [sp], #0x20
L0015  ret
L0016  bl       ext_00011

; 100508  FTimerMgr::DestroyTimer(timer)
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x1]
L0002  cbz      x8, L0031
L0003  ldrb     w9, [x8, #0x30]
L0004  cbnz     w9, L0031
L0005  mov      w9, #0x101
L0006  strh     w9, [x8, #0x30]
L0007  str      xzr, [x8, #0x28]
L0008  mov      x19, x1
L0009  ldr      x1, [x1]
L0010  cbz      x1, L0024
L0011  ldrb     w8, [x1, #0x48]
L0012  cbnz     w8, L0030
L0013  ldr      w8, [x1, #0x4c]
L0014  cmp      w8, #3
L0015  b.hi     L0028
L0016  adrp     x9, ext_00114
L0017  add      x9, x9, #0xd60
L0018  adr      x10, L0022
L0019  ldrb     w11, [x9, x8]
L0020  add      x10, x10, x11, lsl #2
L0021  br       x10
L0022  ldr      x0, [x0, #0x18]
L0023  cbnz     x0, L0027
L0024  bl       ext_00011
L0025  ldr      x0, [x0, #0x28]
L0026  cbz      x0, L0024
L0027  bl       FTimerList::Remove
L0028  ldr      x1, [x19]
L0029  bl       FTimerMgr::TryFreeTimer
L0030  str      xzr, [x19]
L0031  ldp      x19, x30, [sp], #0x10
L0032  ret
L0033  ldr      x0, [x0, #0x20]
L0034  cbnz     x0, L0027
L0035  b        L0024
L0036  ldr      x0, [x0, #0x30]
L0037  cbnz     x0, L0027
L0038  b        L0024

; 100509  FTimerMgr::FixedUpdate()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x1, [x0, #0x20]
L0002  mov      x19, x0
L0003  bl       FTimerMgr::UpdateTickTimer
L0004  ldr      x1, [x19, #0x18]
L0005  mov      x0, x19
L0006  bl       FTimerMgr::UpdateTickTimer
L0007  ldr      x1, [x19, #0x28]
L0008  bl       FTimerMgr::UpdateFrameTimer
L0009  ldr      x1, [x19, #0x30]
L0010  ldp      x19, x30, [sp], #0x10
L0011  b        FTimerMgr::UpdateOnceFrameTimer

; 100510  FTimerMgr::UpdateTickTimer(list)
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_00336
L0006  ldrb     w8, [x21, #0xf5]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0xf5]
L0015  cbz      x19, L0105
L0016  mov      x22, x19
L0017  ldr      x23, [x22, #0x10]!
L0018  cbz      x23, L0099
L0019  mov      x0, x20
L0020  mov      x1, xzr
L0021  bl       BattleSystem::get_Context
L0022  cbz      x0, L0105
L0023  adrp     x24, ext_00001
L0024  ldr      x20, [x0, #0x20]
L0025  ldr      x24, [x24, #0x698]
L0026  mov      w25, wzr
L0027  mov      w27, #1
L0028  mov      x26, x23
L0029  ldr      x0, [x24]
L0030  ldr      x21, [x26, #0x40]
L0031  ldr      w8, [x0, #0xe0]
L0032  cbnz     w8, L0034
L0033  bl       ext_00016
L0034  mov      x0, x21
L0035  mov      x1, x20
L0036  mov      x2, xzr
L0037  bl       FP::op_LessThanOrEqual
L0038  tbz      w0, #0, L0045
L0039  strb     w27, [x26, #0x48]
L0040  ldr      x26, [x26, #0x10]
L0041  add      w25, w25, #1
L0042  cbnz     x26, L0029
L0043  mov      w8, wzr
L0044  b        L0046
L0045  mov      w8, #1
L0046  cmp      x23, x26
L0047  b.eq     L0099
L0048  cbz      w8, L0058
L0049  ldr      x8, [x26, #0x18]
L0050  cbz      x8, L0105
L0051  str      xzr, [x8, #0x10]
L0052  str      xzr, [x26, #0x18]
L0053  ldr      w8, [x19, #0x20]
L0054  str      x26, [x19, #0x10]
L0055  sub      w8, w8, w25
L0056  str      w8, [x19, #0x20]
L0057  b        L0060
L0058  stp      xzr, xzr, [x22]
L0059  str      wzr, [x22, #0x10]
L0060  mov      w25, #1
L0061  mov      x21, x23
L0062  ldrb     w8, [x23, #0x30]
L0063  ldr      x23, [x23, #0x10]
L0064  str      xzr, [x21, #0x50]
L0065  stp      xzr, xzr, [x21, #0x10]
L0066  cbnz     w8, L0079
L0067  ldr      x8, [x21, #0x28]
L0068  cbz      x8, L0105
L0069  ldr      x9, [x8, #0x18]
L0070  ldr      x0, [x8, #0x40]
L0071  ldr      x1, [x8, #0x28]
L0072  blr      x9
L0073  ldrb     w8, [x21, #0x32]
L0074  cbz      w8, L0077
L0075  ldrb     w8, [x21, #0x30]
L0076  cbz      w8, L0083
L0077  strb     w25, [x21, #0x30]
L0078  str      xzr, [x21, #0x28]
L0079  mov      x1, x21
L0080  bl       FTimerMgr::TryFreeTimer
L0081  cbnz     x23, L0061
L0082  b        L0099
L0083  strb     wzr, [x21, #0x48]
L0084  ldr      x0, [x24]
L0085  ldr      x22, [x21, #0x38]
L0086  ldr      w8, [x0, #0xe0]
L0087  cbnz     w8, L0089
L0088  bl       ext_00016
L0089  mov      x0, x22
L0090  mov      x1, x20
L0091  mov      x2, xzr
L0092  bl       FP::op_Addition
L0093  mov      x2, x0
L0094  mov      x0, x19
L0095  mov      x1, x21
L0096  str      xzr, [x21, #0x50]
L0097  bl       FTimerList::AddSorted
L0098  cbnz     x23, L0061
L0099  ldp      x19, x30, [sp, #0x40]
L0100  ldp      x21, x20, [sp, #0x30]
L0101  ldp      x23, x22, [sp, #0x20]
L0102  ldp      x25, x24, [sp, #0x10]
L0103  ldp      x27, x26, [sp], #0x50
L0104  ret
L0105  bl       ext_00011

; 100511  FTimerMgr::UpdateFrameTimer(list)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  cbz      x1, L0030
L0004  ldr      x20, [x1, #0x10]
L0005  mov      x19, x1
L0006  cbz      x20, L0026
L0007  mov      w21, #1
L0008  ldr      x8, [x20, #0x28]
L0009  strb     w21, [x20, #0x48]
L0010  cbz      x8, L0030
L0011  ldr      x9, [x8, #0x18]
L0012  ldr      x0, [x8, #0x40]
L0013  ldr      x1, [x8, #0x28]
L0014  blr      x9
L0015  ldrb     w8, [x20, #0x30]
L0016  ldr      x22, [x20, #0x10]
L0017  strb     wzr, [x20, #0x48]
L0018  cbz      w8, L0024
L0019  mov      x0, x19
L0020  mov      x1, x20
L0021  bl       FTimerList::Remove
L0022  mov      x1, x20
L0023  bl       FTimerMgr::TryFreeTimer
L0024  mov      x20, x22
L0025  cbnz     x22, L0008
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  ldr      x22, [sp], #0x30
L0029  ret
L0030  bl       ext_00011

; 100512  FTimerMgr::UpdateOnceFrameTimer(list)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0040
L0003  ldr      x8, [x1, #0x10]!
L0004  cbz      x8, L0035
L0005  mov      w9, #1
L0006  strb     w9, [x8, #0x48]
L0007  str      xzr, [x8, #0x50]
L0008  ldr      x8, [x8, #0x10]
L0009  cbnz     x8, L0006
L0010  ldr      x19, [x1]
L0011  stp      xzr, xzr, [x1]
L0012  str      wzr, [x1, #0x10]
L0013  cbz      x19, L0037
L0014  mov      w20, #1
L0015  ldrb     w8, [x19, #0x30]
L0016  cbz      w8, L0020
L0017  ldr      x19, [x19, #0x10]
L0018  cbnz     x19, L0015
L0019  b        L0037
L0020  ldr      x8, [x19, #0x28]
L0021  cbz      x8, L0040
L0022  ldr      x9, [x8, #0x18]
L0023  ldr      x0, [x8, #0x40]
L0024  ldr      x1, [x8, #0x28]
L0025  blr      x9
L0026  ldr      x21, [x19, #0x10]
L0027  mov      x1, x19
L0028  strb     wzr, [x19, #0x48]
L0029  strb     w20, [x19, #0x30]
L0030  str      xzr, [x19, #0x28]
L0031  bl       FTimerMgr::TryFreeTimer
L0032  mov      x19, x21
L0033  cbnz     x19, L0015
L0034  b        L0037
L0035  stp      xzr, xzr, [x1]
L0036  str      wzr, [x1, #0x10]
L0037  ldp      x19, x30, [sp, #0x10]
L0038  ldp      x21, x20, [sp], #0x20
L0039  ret
L0040  bl       ext_00011

; 100513  FTimerMgr::DoDestroy(timer)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0007
L0002  mov      w8, #1
L0003  strb     w8, [x1, #0x30]
L0004  str      xzr, [x1, #0x28]
L0005  ldr      x30, [sp], #0x10
L0006  ret
L0007  bl       ext_00011

; 100514  FTimerMgr::AllocTimer(source, timerAction)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00336
L0004  adrp     x22, ext_00332
L0005  ldrb     w8, [x21, #0xf6]
L0006  ldr      x22, [x22, #0x868]
L0007  mov      x19, x2
L0008  mov      x20, x1
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00332
L0011  ldr      x0, [x0, #0x870]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00332
L0014  ldr      x0, [x0, #0x868]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x21, #0xf6]
L0018  ldr      x0, [x22]
L0019  bl       ext_00030
L0020  cbz      x0, L0031
L0021  adrp     x8, ext_00332
L0022  ldr      x8, [x8, #0x870]
L0023  ldr      x1, [x8]
L0024  bl       ext_00058
L0025  cbz      x0, L0031
L0026  stp      x20, x19, [x0, #0x20]
L0027  ldp      x19, x30, [sp, #0x20]
L0028  ldp      x21, x20, [sp, #0x10]
L0029  ldr      x22, [sp], #0x30
L0030  ret
L0031  bl       ext_00011

; 100515  FTimerMgr::TryFreeTimer(timer)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  ldrb     w8, [x20, #0xf7]
L0004  mov      x19, x1
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00332
L0007  ldr      x0, [x0, #0x878]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00332
L0010  ldr      x0, [x0, #0x868]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xf7]
L0014  cbz      x19, L0032
L0015  ldrb     w8, [x19, #0x31]
L0016  cbz      w8, L0029
L0017  adrp     x8, ext_00332
L0018  ldr      x8, [x8, #0x868]
L0019  ldr      x0, [x8]
L0020  bl       ext_00030
L0021  cbz      x0, L0032
L0022  adrp     x8, ext_00332
L0023  ldr      x8, [x8, #0x878]
L0024  mov      x1, x19
L0025  ldp      x19, x30, [sp, #0x10]
L0026  ldr      x2, [x8]
L0027  ldr      x20, [sp], #0x20
L0028  b        ext_00065
L0029  ldp      x19, x30, [sp, #0x10]
L0030  ldr      x20, [sp], #0x20
L0031  ret
L0032  bl       ext_00011

; 100516  FTimerMgr::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  adrp     x21, ext_00332
L0004  ldrb     w8, [x20, #0xf8]
L0005  ldr      x21, [x21, #0x880]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00332
L0009  ldr      x0, [x0, #0x880]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xf8]
L0013  ldr      x0, [x21]
L0014  bl       ext_00004
L0015  mov      x1, xzr
L0016  mov      x20, x0
L0017  bl       ext_00015
L0018  str      x20, [x19, #0x18]
L0019  ldr      x0, [x21]
L0020  bl       ext_00004
L0021  mov      x1, xzr
L0022  mov      x20, x0
L0023  bl       ext_00015
L0024  str      x20, [x19, #0x20]
L0025  ldr      x0, [x21]
L0026  bl       ext_00004
L0027  mov      x1, xzr
L0028  mov      x20, x0
L0029  bl       ext_00015
L0030  str      x20, [x19, #0x28]
L0031  ldr      x0, [x21]
L0032  bl       ext_00004
L0033  mov      x1, xzr
L0034  mov      x20, x0
L0035  bl       ext_00015
L0036  str      x20, [x19, #0x30]
L0037  mov      x0, x19
L0038  ldp      x19, x30, [sp, #0x10]
L0039  mov      x1, xzr
L0040  ldp      x21, x20, [sp], #0x20
L0041  b        BattleSystem::.ctor
