; 98223  AICmpt::Awake()
L0000  sub      sp, sp, #0x50
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0x75a]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0041
L0009  adrp     x0, ext_00137
L0010  ldr      x0, [x0, #0x120]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00137
L0013  ldr      x0, [x0, #0x128]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00137
L0016  ldr      x0, [x0, #0x130]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00023
L0019  ldr      x0, [x0, #0xb28]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00137
L0022  ldr      x0, [x0, #0x138]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00023
L0025  ldr      x0, [x0, #0x498]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00137
L0028  ldr      x0, [x0, #0x140]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00018
L0031  ldr      x0, [x0, #0xb58]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00137
L0034  ldr      x0, [x0, #0x148]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00137
L0037  ldr      x0, [x0, #0x150]
L0038  bl       ext_00002
L0039  mov      w8, #1
L0040  strb     w8, [x20, #0x75a]
L0041  ldr      x0, [x19, #0x10]
L0042  cbz      x0, L0153
L0043  ldr      x8, [x0]
L0044  ldr      x9, [x8, #0x238]
L0045  ldr      x1, [x8, #0x240]
L0046  blr      x9
L0047  cbz      w0, L0147
L0048  adrp     x8, ext_00137
L0049  ldr      x8, [x8, #0x140]
L0050  mov      w22, w0
L0051  ldr      x0, [x8]
L0052  bl       ext_00030
L0053  cbz      x0, L0153
L0054  adrp     x20, ext_00018
L0055  adrp     x23, ext_00137
L0056  ldr      x20, [x20, #0xb58]
L0057  ldr      x23, [x23, #0x148]
L0058  mov      w1, w22
L0059  mov      x2, xzr
L0060  bl       MonsterConfigMgr::GetAITaskConfig
L0061  ldr      x8, [x20]
L0062  mov      x20, x0
L0063  mov      w1, #1
L0064  mov      x0, x8
L0065  bl       ext_00007
L0066  mov      x21, x0
L0067  ldr      x0, [x23]
L0068  add      x1, sp, #0xc
L0069  str      w22, [sp, #0xc]
L0070  bl       ext_00040
L0071  cbz      x21, L0153
L0072  mov      x22, x0
L0073  cbz      x0, L0079
L0074  ldr      x8, [x21]
L0075  mov      x0, x22
L0076  ldr      x1, [x8, #0x40]
L0077  bl       ext_00019
L0078  cbz      x0, L0155
L0079  ldr      w8, [x21, #0x18]
L0080  cbz      w8, L0154
L0081  adrp     x8, ext_00023
L0082  ldr      x8, [x8, #0x498]
L0083  str      x22, [x21, #0x20]
L0084  adrp     x22, ext_00137
L0085  ldr      x0, [x8]
L0086  ldr      w8, [x0, #0xe0]
L0087  ldr      x22, [x22, #0x150]
L0088  cbnz     w8, L0090
L0089  bl       ext_00016
L0090  ldr      x1, [x22]
L0091  cmp      x20, #0
L0092  cset     w0, ne
L0093  mov      x2, x21
L0094  mov      x3, xzr
L0095  bl       ext_00168
L0096  cbz      x20, L0147
L0097  adrp     x25, ext_00137
L0098  adrp     x24, ext_00137
L0099  ldr      x25, [x25, #0x130]
L0100  ldr      x24, [x24, #0x128]
L0101  ldr      x1, [x19, #0x10]
L0102  adrp     x23, ext_00137
L0103  adrp     x22, ext_00023
L0104  adrp     x21, ext_00137
L0105  ldr      x23, [x23, #0x138]
L0106  ldr      x22, [x22, #0xb28]
L0107  ldr      x21, [x21, #0x120]
L0108  mov      x0, x20
L0109  mov      x2, x19
L0110  bl       AIBaseTask::CreateAIProcesser
L0111  str      x0, [x19, #0x20]
L0112  cbz      x0, L0123
L0113  mov      x20, x0
L0114  bl       AIBaseTask::CheckCondition
L0115  tbz      w0, #0, L0123
L0116  adrp     x8, ext_00169
L0117  ldr      d0, [x8, #0xef8]
L0118  ldr      x8, [x20]
L0119  mov      x0, x20
L0120  str      d0, [x20, #0x38]
L0121  ldp      x9, x1, [x8, #0x1b8]
L0122  blr      x9
L0123  ldr      x0, [x25]
L0124  bl       ext_00004
L0125  ldr      x2, [x24]
L0126  mov      x1, x19
L0127  mov      x3, xzr
L0128  mov      x20, x0
L0129  bl       ext_00170
L0130  ldr      x3, [x23]
L0131  mov      w1, #0xa
L0132  mov      x0, x19
L0133  mov      x2, x20
L0134  bl       ext_00171
L0135  ldr      x0, [x22]
L0136  bl       ext_00004
L0137  ldr      x2, [x21]
L0138  mov      x1, x19
L0139  mov      x3, xzr
L0140  mov      x20, x0
L0141  bl       ext_00024
L0142  mov      w1, #0x2a
L0143  mov      x0, x19
L0144  mov      x2, x20
L0145  mov      x3, xzr
L0146  bl       ActorEntityCmpt::AddEventListener
L0147  ldp      x19, x30, [sp, #0x40]
L0148  ldp      x21, x20, [sp, #0x30]
L0149  ldp      x23, x22, [sp, #0x20]
L0150  ldp      x25, x24, [sp, #0x10]
L0151  add      sp, sp, #0x50
L0152  ret
L0153  bl       ext_00011
L0154  bl       ext_00012
L0155  bl       ext_00020
L0156  mov      x1, xzr
L0157  bl       ext_00021

; 98224  AICmpt::GetProperty(propertyIndex)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x75b]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x75b]
L0012  tbnz     w19, #0x1f, L0022
L0013  ldr      x8, [x20, #0x30]
L0014  cbz      x8, L0035
L0015  ldr      w9, [x8, #0x18]
L0016  cmp      w9, w19
L0017  b.le     L0022
L0018  b.ls     L0036
L0019  add      x8, x8, w19, sxtw #3
L0020  add      x8, x8, #0x20
L0021  b        L0031
L0022  adrp     x19, ext_00001
L0023  ldr      x19, [x19, #0x698]
L0024  ldr      x0, [x19]
L0025  ldr      w8, [x0, #0xe0]
L0026  cbnz     w8, L0029
L0027  bl       ext_00016
L0028  ldr      x0, [x19]
L0029  ldr      x8, [x0, #0xb8]
L0030  add      x8, x8, #0x30
L0031  ldr      x0, [x8]
L0032  ldp      x19, x30, [sp, #0x10]
L0033  ldp      x21, x20, [sp], #0x20
L0034  ret
L0035  bl       ext_00011
L0036  bl       ext_00012

; 98225  AICmpt::SetProperty(propertyIndex, propertyValue)
L0000  str      x30, [sp, #-0x10]!
L0001  tbnz     w1, #0x1f, L0010
L0002  ldr      x8, [x0, #0x30]
L0003  cbz      x8, L0012
L0004  ldr      w9, [x8, #0x18]
L0005  cmp      w9, w1
L0006  b.le     L0010
L0007  b.ls     L0013
L0008  add      x8, x8, w1, sxtw #3
L0009  str      x2, [x8, #0x20]
L0010  ldr      x30, [sp], #0x10
L0011  ret
L0012  bl       ext_00011
L0013  bl       ext_00012

; 98226  AICmpt::OnActorStateChange(oldVal, newVal)
L0000  cmp      w2, #7
L0001  b.ne     L0004
L0002  mov      w8, #1
L0003  strb     w8, [x0, #0x28]
L0004  cmp      w1, #7
L0005  b.ne     L0007
L0006  strb     wzr, [x0, #0x28]
L0007  ret

; 98227  AICmpt::FixedUpdate(deltaTime)
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldrb     w8, [x0, #0x28]
L0002  cbnz     w8, L0023
L0003  ldrb     w8, [x0, #0x38]
L0004  mov      x19, x0
L0005  cbnz     w8, L0023
L0006  ldr      x0, [x19, #0x10]
L0007  cbz      x0, L0036
L0008  ldr      w8, [x0, #0x84]
L0009  cmp      w8, #0xa
L0010  b.eq     L0023
L0011  ldr      x8, [x19, #0x20]
L0012  cbz      x8, L0023
L0013  ldr      w8, [x8, #0x3c]
L0014  cmp      w8, #1
L0015  b.ne     L0023
L0016  mov      x1, xzr
L0017  bl       ActorEntityHelper::IsDied
L0018  tbnz     w0, #0, L0023
L0019  ldr      x8, [x19, #0x10]
L0020  cbz      x8, L0036
L0021  ldrb     w8, [x8, #0x1a1]
L0022  cbz      w8, L0025
L0023  ldp      x19, x30, [sp], #0x10
L0024  ret
L0025  ldr      x0, [x19, #0x20]
L0026  mov      w8, #1
L0027  strb     w8, [x19, #0x39]
L0028  cbz      x0, L0036
L0029  ldr      x8, [x0]
L0030  ldp      x9, x1, [x8, #0x1c8]
L0031  blr      x9
L0032  strb     wzr, [x19, #0x39]
L0033  mov      x0, x19
L0034  ldp      x19, x30, [sp], #0x10
L0035  b        AICmpt::FreeDelayTasks
L0036  bl       ext_00011

; 98228  AICmpt::OnActorAITaskChanged()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x20]
L0002  cbz      x0, L0005
L0003  ldr      x30, [sp], #0x10
L0004  b        AIBaseTask::ChangeAIData
L0005  bl       ext_00011

; 98229  AICmpt::PauseAI()
L0000  mov      w8, #1
L0001  strb     w8, [x0, #0x38]
L0002  ret

; 98230  AICmpt::Resume()
L0000  strb     wzr, [x0, #0x38]
L0001  ret

; 98231  AICmpt::OnDestroy()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x75c]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00137
L0007  ldr      x0, [x0, #0x158]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x75c]
L0011  ldr      x8, [x19, #0x20]
L0012  cbz      x8, L0025
L0013  adrp     x8, ext_00137
L0014  ldr      x8, [x8, #0x158]
L0015  ldr      x0, [x8]
L0016  bl       ext_00030
L0017  ldr      x2, [x19, #0x20]
L0018  cbz      x2, L0031
L0019  ldr      x8, [x2, #0x18]
L0020  cbz      x8, L0029
L0021  ldr      w1, [x8, #0x14]
L0022  cbz      x0, L0031
L0023  bl       AIBaseTaskProcessor::FreeTask
L0024  str      xzr, [x19, #0x20]
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp, #0x10]
L0027  ldr      x20, [sp], #0x20
L0028  b        AICmpt::FreeDelayTasks
L0029  mov      w1, wzr
L0030  cbnz     x0, L0023
L0031  bl       ext_00011

; 98232  AICmpt::FreeTaskSafe(task)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x75d]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00137
L0008  ldr      x0, [x0, #0x158]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00137
L0011  ldr      x0, [x0, #0x178]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0x75d]
L0015  cbz      x19, L0036
L0016  ldrb     w8, [x20, #0x39]
L0017  cbz      w8, L0039
L0018  ldr      x0, [x20, #0x40]
L0019  cbz      x0, L0060
L0020  adrp     x9, ext_00137
L0021  ldr      x9, [x9, #0x178]
L0022  ldr      w10, [x0, #0x1c]
L0023  ldr      x8, [x0, #0x10]
L0024  ldr      x9, [x9]
L0025  add      w10, w10, #1
L0026  str      w10, [x0, #0x1c]
L0027  cbz      x8, L0060
L0028  ldrsw    x10, [x0, #0x18]
L0029  ldr      w11, [x8, #0x18]
L0030  cmp      w10, w11
L0031  b.hs     L0051
L0032  add      w9, w10, #1
L0033  add      x8, x8, x10, lsl #3
L0034  str      w9, [x0, #0x18]
L0035  str      x19, [x8, #0x20]
L0036  ldp      x19, x30, [sp, #0x10]
L0037  ldp      x21, x20, [sp], #0x20
L0038  ret
L0039  adrp     x8, ext_00137
L0040  ldr      x8, [x8, #0x158]
L0041  ldr      x0, [x8]
L0042  bl       ext_00030
L0043  ldr      x8, [x19, #0x18]
L0044  cbz      x8, L0058
L0045  ldr      w1, [x8, #0x14]
L0046  cbz      x0, L0060
L0047  mov      x2, x19
L0048  ldp      x19, x30, [sp, #0x10]
L0049  ldp      x21, x20, [sp], #0x20
L0050  b        AIBaseTaskProcessor::FreeTask
L0051  ldr      x8, [x9, #0x20]
L0052  mov      x1, x19
L0053  ldp      x19, x30, [sp, #0x10]
L0054  ldr      x8, [x8, #0xc0]
L0055  ldr      x2, [x8, #0x70]
L0056  ldp      x21, x20, [sp], #0x20
L0057  b        ext_00075
L0058  mov      w1, wzr
L0059  cbnz     x0, L0047
L0060  bl       ext_00011

; 98233  AICmpt::FreeDelayTasks()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x75e]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0021
L0007  adrp     x0, ext_00137
L0008  ldr      x0, [x0, #0x158]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00137
L0011  ldr      x0, [x0, #0x160]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00137
L0014  ldr      x0, [x0, #0x168]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00137
L0017  ldr      x0, [x0, #0x170]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0x75e]
L0021  ldr      x0, [x19, #0x40]
L0022  cbz      x0, L0051
L0023  adrp     x22, ext_00137
L0024  adrp     x23, ext_00137
L0025  ldr      x22, [x22, #0x170]
L0026  ldr      x23, [x23, #0x158]
L0027  mov      w20, wzr
L0028  ldr      w2, [x0, #0x18]
L0029  cmp      w20, w2
L0030  b.ge     L0052
L0031  ldr      x2, [x22]
L0032  mov      w1, w20
L0033  bl       ext_00039
L0034  ldr      x8, [x23]
L0035  mov      x21, x0
L0036  mov      x0, x8
L0037  bl       ext_00030
L0038  cbz      x21, L0051
L0039  ldr      x8, [x21, #0x18]
L0040  cbz      x8, L0044
L0041  ldr      w1, [x8, #0x14]
L0042  cbnz     x0, L0046
L0043  b        L0051
L0044  mov      w1, wzr
L0045  cbz      x0, L0051
L0046  mov      x2, x21
L0047  bl       AIBaseTaskProcessor::FreeTask
L0048  ldr      x0, [x19, #0x40]
L0049  add      w20, w20, #1
L0050  cbnz     x0, L0028
L0051  bl       ext_00011
L0052  ldr      w8, [x0, #0x1c]
L0053  cmp      w2, #1
L0054  add      w8, w8, #1
L0055  stp      wzr, w8, [x0, #0x18]
L0056  b.lt     L0064
L0057  ldr      x0, [x0, #0x10]
L0058  ldp      x19, x30, [sp, #0x20]
L0059  ldp      x21, x20, [sp, #0x10]
L0060  mov      w1, wzr
L0061  mov      x3, xzr
L0062  ldp      x23, x22, [sp], #0x30
L0063  b        ext_00059
L0064  ldp      x19, x30, [sp, #0x20]
L0065  ldp      x21, x20, [sp, #0x10]
L0066  ldp      x23, x22, [sp], #0x30
L0067  ret

; 98234  AICmpt::ChangeAI(AIID)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0x75f]
L0006  mov      w21, w1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0026
L0009  adrp     x0, ext_00023
L0010  ldr      x0, [x0, #0x498]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00137
L0013  ldr      x0, [x0, #0x140]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00018
L0016  ldr      x0, [x0, #0xb58]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00137
L0019  ldr      x0, [x0, #0x148]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00137
L0022  ldr      x0, [x0, #0x180]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x20, #0x75f]
L0026  cbz      w21, L0095
L0027  adrp     x8, ext_00137
L0028  ldr      x8, [x8, #0x140]
L0029  ldr      x0, [x8]
L0030  bl       ext_00030
L0031  cbz      x0, L0100
L0032  adrp     x20, ext_00018
L0033  adrp     x23, ext_00137
L0034  ldr      x20, [x20, #0xb58]
L0035  ldr      x23, [x23, #0x148]
L0036  mov      w1, w21
L0037  mov      x2, xzr
L0038  bl       MonsterConfigMgr::GetAITaskConfig
L0039  ldr      x8, [x20]
L0040  mov      x20, x0
L0041  mov      w1, #1
L0042  mov      x0, x8
L0043  bl       ext_00007
L0044  mov      x22, x0
L0045  ldr      x0, [x23]
L0046  add      x1, sp, #0xc
L0047  str      w21, [sp, #0xc]
L0048  bl       ext_00040
L0049  cbz      x22, L0100
L0050  mov      x21, x0
L0051  cbz      x0, L0057
L0052  ldr      x8, [x22]
L0053  mov      x0, x21
L0054  ldr      x1, [x8, #0x40]
L0055  bl       ext_00019
L0056  cbz      x0, L0102
L0057  ldr      w8, [x22, #0x18]
L0058  cbz      w8, L0101
L0059  adrp     x8, ext_00023
L0060  ldr      x8, [x8, #0x498]
L0061  str      x21, [x22, #0x20]
L0062  adrp     x21, ext_00137
L0063  ldr      x0, [x8]
L0064  ldr      w8, [x0, #0xe0]
L0065  ldr      x21, [x21, #0x180]
L0066  cbnz     w8, L0068
L0067  bl       ext_00016
L0068  ldr      x1, [x21]
L0069  cmp      x20, #0
L0070  cset     w0, ne
L0071  mov      x2, x22
L0072  mov      x3, xzr
L0073  bl       ext_00168
L0074  cbz      x20, L0095
L0075  ldr      x1, [x19, #0x20]
L0076  cbz      x1, L0079
L0077  mov      x0, x19
L0078  bl       AICmpt::FreeTaskSafe
L0079  ldr      x1, [x19, #0x10]
L0080  mov      x0, x20
L0081  mov      x2, x19
L0082  bl       AIBaseTask::CreateAIProcesser
L0083  str      x0, [x19, #0x20]
L0084  cbz      x0, L0095
L0085  mov      x20, x0
L0086  bl       AIBaseTask::CheckCondition
L0087  tbz      w0, #0, L0095
L0088  adrp     x8, ext_00169
L0089  ldr      d0, [x8, #0xef8]
L0090  ldr      x8, [x20]
L0091  mov      x0, x20
L0092  str      d0, [x20, #0x38]
L0093  ldp      x9, x1, [x8, #0x1b8]
L0094  blr      x9
L0095  ldp      x19, x30, [sp, #0x30]
L0096  ldp      x21, x20, [sp, #0x20]
L0097  ldp      x23, x22, [sp, #0x10]
L0098  add      sp, sp, #0x40
L0099  ret
L0100  bl       ext_00011
L0101  bl       ext_00012
L0102  bl       ext_00020
L0103  mov      x1, xzr
L0104  bl       ext_00021

; 98235  AICmpt::.ctor()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x23, ext_00001
L0005  adrp     x21, ext_00137
L0006  adrp     x20, ext_00137
L0007  ldrb     w8, [x22, #0x760]
L0008  ldr      x23, [x23, #0x750]
L0009  ldr      x21, [x21, #0x188]
L0010  ldr      x20, [x20, #0x190]
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0024
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x750]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00137
L0017  ldr      x0, [x0, #0x190]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00137
L0020  ldr      x0, [x0, #0x188]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x22, #0x760]
L0024  ldr      x0, [x23]
L0025  mov      w1, #4
L0026  bl       ext_00007
L0027  str      x0, [x19, #0x30]
L0028  ldr      x0, [x21]
L0029  bl       ext_00004
L0030  ldr      x1, [x20]
L0031  mov      x20, x0
L0032  bl       ext_00055
L0033  str      x20, [x19, #0x40]
L0034  mov      x0, x19
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  mov      x1, xzr
L0038  ldp      x23, x22, [sp], #0x30
L0039  b        ActorEntityCmpt::.ctor
