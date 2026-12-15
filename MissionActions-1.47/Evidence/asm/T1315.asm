; 15335  C4Game.XingYiAssistantDataMgr.Task_SevenDaySignInReceive::OnRefreshCanOpen
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_0000
L0003  adrp     x20, ext_0001
L0004  ldrb     w8, [x21, #0xd9f]
L0005  ldr      x20, [x20, #0x178]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x178]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0003
L0012  ldr      x0, [x0, #0xb30]
L0013  bl       ext_0002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xd9f]
L0016  mov      x0, x19
L0017  mov      x1, xzr
L0018  bl       TaskBase::OnRefreshCanOpen@M15205
L0019  ldr      x0, [x20]
L0020  bl       ext_0004
L0021  cbz      x0, L0046
L0022  mov      w1, #0x277
L0023  mov      w2, wzr
L0024  mov      x3, xzr
L0025  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0026  tbz      w0, #0, L0036
L0027  adrp     x8, ext_0003
L0028  ldr      x8, [x8, #0xb30]
L0029  ldr      x0, [x8]
L0030  bl       ext_0005
L0031  cbz      x0, L0046
L0032  mov      w1, #0x53
L0033  mov      x2, xzr
L0034  bl       ActivityDataMgr::IsActivtyOpen@M2701
L0035  tbnz     w0, #0, L0043
L0036  ldrb     w8, [x19, #0x60]
L0037  cbz      w8, L0043
L0038  mov      x0, x19
L0039  mov      x1, xzr
L0040  strb     wzr, [x19, #0x60]
L0041  bl       TaskBase::get_SystemNotOpenText@M15187
L0042  str      x0, [x19, #0x78]
L0043  ldp      x19, x30, [sp, #0x10]
L0044  ldp      x21, x20, [sp], #0x20
L0045  ret
L0046  bl       ext_0006

; 15336  C4Game.XingYiAssistantDataMgr.Task_SevenDaySignInReceive::TaskIsCompleted
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_0000
L0003  adrp     x20, ext_0001
L0004  ldrb     w8, [x19, #0xda0]
L0005  ldr      x20, [x20, #0x518]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0x518]
L0009  bl       ext_0002
L0010  mov      w8, #1
L0011  strb     w8, [x19, #0xda0]
L0012  ldr      x0, [x20]
L0013  bl       ext_0003
L0014  cbz      x0, L0019
L0015  ldp      x19, x30, [sp, #0x10]
L0016  mov      x1, xzr
L0017  ldr      x20, [sp], #0x20
L0018  b        SevenDaySignInDataMgr::get_SevenDayTodayBootyIsReceived@M10654
L0019  bl       ext_0004

; 15338  C4Game.XingYiAssistantDataMgr.Task_SevenDaySignInReceive::OnSevenDaySignInGetBootyRes
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_0000
L0005  adrp     x22, ext_0001
L0006  adrp     x23, ext_0002
L0007  ldrb     w8, [x24, #0xda2]
L0008  ldr      x22, [x22, #0x470]
L0009  ldr      x23, [x23, #0xe08]
L0010  mov      x20, x2
L0011  mov      w21, w1
L0012  mov      x19, x0
L0013  tbnz     w8, #0, L0028
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0x470]
L0016  bl       ext_0003
L0017  adrp     x0, ext_0004
L0018  ldr      x0, [x0, #0x998]
L0019  bl       ext_0003
L0020  adrp     x0, ext_0002
L0021  ldr      x0, [x0, #0xbf0]
L0022  bl       ext_0003
L0023  adrp     x0, ext_0002
L0024  ldr      x0, [x0, #0xe08]
L0025  bl       ext_0003
L0026  mov      w8, #1
L0027  strb     w8, [x24, #0xda2]
L0028  ldr      x0, [x23]
L0029  adrp     x23, ext_0004
L0030  ldr      x22, [x22]
L0031  ldr      w8, [x0, #0xe0]
L0032  ldr      x23, [x23, #0x998]
L0033  cbnz     w8, L0035
L0034  bl       ext_0005
L0035  mov      x0, x22
L0036  mov      x1, xzr
L0037  bl       ext_0006
L0038  ldr      x8, [x23]
L0039  mov      x22, x0
L0040  ldr      w9, [x8, #0xe0]
L0041  cbnz     w9, L0044
L0042  mov      x0, x8
L0043  bl       ext_0005
L0044  mov      w0, w21
L0045  mov      x1, x20
L0046  mov      x2, x22
L0047  mov      x3, xzr
L0048  bl       DodUtil::CheckHaveError@M2462
L0049  tbz      w0, #0, L0054
L0050  mov      x0, x19
L0051  mov      x1, xzr
L0052  bl       TaskBase::SetNetErrorResult@M15214
L0053  b        L0066
L0054  cbz      x20, L0118
L0055  ldr      x8, [x20, #0x18]
L0056  cbz      x8, L0118
L0057  ldr      x22, [x8, #0x1e30]
L0058  cbz      x22, L0118
L0059  ldr      x1, [x22, #0x10]
L0060  cbz      x1, L0063
L0061  ldr      w8, [x1, #0x10]
L0062  cbz      w8, L0073
L0063  mov      x0, x19
L0064  mov      x2, xzr
L0065  bl       TaskBase::SetFailureResult@M15217
L0066  mov      x0, x19
L0067  ldp      x19, x30, [sp, #0x30]
L0068  ldp      x21, x20, [sp, #0x20]
L0069  ldp      x23, x22, [sp, #0x10]
L0070  mov      x1, xzr
L0071  ldr      x24, [sp], #0x40
L0072  b        TaskBase::EndExecute@M15221
L0073  adrp     x23, ext_0002
L0074  ldr      x23, [x23, #0xbf0]
L0075  mov      w1, #1
L0076  mov      x0, x19
L0077  mov      x2, xzr
L0078  bl       TaskBase::AddSuccessCnt@M15210
L0079  mov      x0, x19
L0080  mov      x1, xzr
L0081  bl       TaskBase::get_ExecuteText@M15190
L0082  mov      x20, x0
L0083  mov      x0, x19
L0084  mov      x1, xzr
L0085  bl       TaskBase::get_SuccessCnt@M15211
L0086  ldr      x8, [x23]
L0087  str      w0, [sp, #0xc]
L0088  add      x1, sp, #0xc
L0089  mov      x0, x8
L0090  bl       ext_0007
L0091  mov      x21, x0
L0092  ldr      w8, [x19, #0xac]
L0093  ldr      x0, [x23]
L0094  add      x1, sp, #8
L0095  str      w8, [sp, #8]
L0096  bl       ext_0007
L0097  mov      x2, x0
L0098  mov      x0, x20
L0099  mov      x1, x21
L0100  mov      x3, xzr
L0101  bl       ext_0008
L0102  mov      x1, x0
L0103  mov      x0, x19
L0104  mov      x2, xzr
L0105  bl       TaskBase::SetSuccessResult@M15215
L0106  ldr      x1, [x22, #0x18]
L0107  mov      x0, x19
L0108  mov      x2, xzr
L0109  bl       TaskBase::UpdateReward@M15209
L0110  mov      x0, x19
L0111  mov      x1, xzr
L0112  bl       TaskBase::EndExecute@M15221
L0113  ldp      x19, x30, [sp, #0x30]
L0114  ldp      x21, x20, [sp, #0x20]
L0115  ldp      x23, x22, [sp, #0x10]
L0116  ldr      x24, [sp], #0x40
L0117  ret
L0118  bl       ext_0009
