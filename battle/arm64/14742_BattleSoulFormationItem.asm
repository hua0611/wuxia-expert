; 99379  BattleSoulFormationItem::get_Curstate()
L0000  ldr      w0, [x0, #0x50]
L0001  ret

; 99380  BattleSoulFormationItem::Init()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xe67]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xe67]
L0013  mov      w8, #1
L0014  str      w8, [x19, #0x50]
L0015  ldr      x0, [x20]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0020
L0018  bl       ext_00016
L0019  ldr      x0, [x20]
L0020  ldr      x8, [x0, #0xb8]
L0021  mov      x0, x19
L0022  ldr      x8, [x8, #0x30]
L0023  str      x8, [x19, #0x38]
L0024  bl       BattleSoulFormationItem::ResetData
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp, #0x10]
L0027  ldp      x21, x20, [sp], #0x20
L0028  b        BattleSoulFormationItem::RegisterEvent

; 99381  BattleSoulFormationItem::ResetData()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xe68]
L0005  ldr      x20, [x20, #0xa50]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0x620]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xa50]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xe68]
L0016  str      wzr, [x19, #0x60]
L0017  ldr      x0, [x20]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0022
L0020  bl       ext_00016
L0021  ldr      x0, [x20]
L0022  ldr      x8, [x0, #0xb8]
L0023  ldr      x0, [x19, #0x78]
L0024  ldr      q0, [x8]
L0025  stur     q0, [x19, #0x68]
L0026  cbz      x0, L0033
L0027  adrp     x8, ext_00202
L0028  ldr      x8, [x8, #0x620]
L0029  ldp      x19, x30, [sp, #0x10]
L0030  ldr      x1, [x8]
L0031  ldp      x21, x20, [sp], #0x20
L0032  b        ext_00287
L0033  bl       ext_00011

; 99382  BattleSoulFormationItem::RegisterEvent()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xe69]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00023
L0007  ldr      x0, [x0, #0x508]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xa28]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0x688]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xe69]
L0017  ldr      x8, [x19, #0x48]
L0018  cbz      x8, L0050
L0019  adrp     x9, ext_00023
L0020  ldr      x9, [x9, #0x508]
L0021  adrp     x21, ext_00241
L0022  ldr      x20, [x8, #0x200]
L0023  ldr      x0, [x9]
L0024  ldr      x21, [x21, #0x688]
L0025  bl       ext_00004
L0026  ldr      x2, [x21]
L0027  mov      x1, x19
L0028  mov      x3, xzr
L0029  mov      x21, x0
L0030  bl       ext_00199
L0031  cbz      x20, L0050
L0032  adrp     x8, ext_00184
L0033  ldr      x8, [x8, #0xa28]
L0034  ldr      x3, [x19, #0x48]
L0035  mov      w1, #0x15
L0036  mov      x0, x20
L0037  ldr      x4, [x8]
L0038  mov      x2, x21
L0039  bl       ext_00200
L0040  ldrb     w1, [x19, #0x1c]
L0041  mov      x0, x19
L0042  bl       BattleSoulFormationItem::RegisterTriggerEvent
L0043  ldrb     w1, [x19, #0x1d]
L0044  mov      x0, x19
L0045  bl       BattleSoulFormationItem::RegisterTriggerEvent
L0046  mov      x0, x19
L0047  ldp      x19, x30, [sp, #0x10]
L0048  ldp      x21, x20, [sp], #0x20
L0049  b        BattleSoulFormationItem::StartPeriodProbabilityTimer
L0050  bl       ext_00011

; 99383  BattleSoulFormationItem::RegisterTriggerEvent(triggerType)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xe6a]
L0004  mov      w20, w1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0033
L0007  adrp     x0, ext_00184
L0008  ldr      x0, [x0, #0xa40]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00184
L0011  ldr      x0, [x0, #0xb28]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00023
L0014  ldr      x0, [x0, #0xb28]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00184
L0017  ldr      x0, [x0, #0xb30]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00184
L0020  ldr      x0, [x0, #0xa48]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00241
L0023  ldr      x0, [x0, #0x690]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00241
L0026  ldr      x0, [x0, #0x698]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00241
L0029  ldr      x0, [x0, #0x6a0]
L0030  bl       ext_00002
L0031  mov      w8, #1
L0032  strb     w8, [x21, #0xe6a]
L0033  and      w8, w20, #0xff
L0034  cmp      w8, #3
L0035  b.eq     L0088
L0036  cmp      w8, #2
L0037  b.eq     L0063
L0038  cmp      w8, #1
L0039  b.ne     L0113
L0040  ldr      x8, [x19, #0x48]
L0041  cbz      x8, L0116
L0042  adrp     x9, ext_00023
L0043  ldr      x9, [x9, #0xb28]
L0044  adrp     x21, ext_00241
L0045  ldr      x20, [x8, #0x200]
L0046  ldr      x0, [x9]
L0047  ldr      x21, [x21, #0x6a0]
L0048  bl       ext_00004
L0049  ldr      x2, [x21]
L0050  mov      x1, x19
L0051  mov      x3, xzr
L0052  mov      x21, x0
L0053  bl       ext_00024
L0054  cbz      x20, L0116
L0055  ldr      x3, [x19, #0x48]
L0056  ldp      x19, x30, [sp, #0x10]
L0057  mov      w1, #0x10
L0058  mov      x0, x20
L0059  mov      x2, x21
L0060  mov      x4, xzr
L0061  ldp      x21, x20, [sp], #0x20
L0062  b        ActorEntityEventDispatcher::AddEventListener
L0063  ldr      x8, [x19, #0x48]
L0064  cbz      x8, L0116
L0065  adrp     x9, ext_00184
L0066  ldr      x9, [x9, #0xa40]
L0067  adrp     x21, ext_00241
L0068  ldr      x20, [x8, #0x200]
L0069  ldr      x0, [x9]
L0070  ldr      x21, [x21, #0x690]
L0071  bl       ext_00004
L0072  ldr      x2, [x21]
L0073  mov      x1, x19
L0074  mov      x3, xzr
L0075  mov      x21, x0
L0076  bl       ext_00206
L0077  cbz      x20, L0116
L0078  adrp     x8, ext_00184
L0079  ldr      x8, [x8, #0xa48]
L0080  ldr      x3, [x19, #0x48]
L0081  ldp      x19, x30, [sp, #0x10]
L0082  mov      w1, #6
L0083  ldr      x4, [x8]
L0084  mov      x0, x20
L0085  mov      x2, x21
L0086  ldp      x21, x20, [sp], #0x20
L0087  b        ext_00207
L0088  ldr      x8, [x19, #0x48]
L0089  cbz      x8, L0116
L0090  adrp     x9, ext_00184
L0091  ldr      x9, [x9, #0xb28]
L0092  adrp     x21, ext_00241
L0093  ldr      x20, [x8, #0x200]
L0094  ldr      x0, [x9]
L0095  ldr      x21, [x21, #0x698]
L0096  bl       ext_00004
L0097  ldr      x2, [x21]
L0098  mov      x1, x19
L0099  mov      x3, xzr
L0100  mov      x21, x0
L0101  bl       ext_00029
L0102  cbz      x20, L0116
L0103  adrp     x8, ext_00184
L0104  ldr      x8, [x8, #0xb30]
L0105  ldr      x3, [x19, #0x48]
L0106  ldp      x19, x30, [sp, #0x10]
L0107  mov      w1, #0x16
L0108  ldr      x4, [x8]
L0109  mov      x0, x20
L0110  mov      x2, x21
L0111  ldp      x21, x20, [sp], #0x20
L0112  b        ext_00217
L0113  ldp      x19, x30, [sp, #0x10]
L0114  ldp      x21, x20, [sp], #0x20
L0115  ret
L0116  bl       ext_00011

; 99384  BattleSoulFormationItem::GetTriggerParam(triggerType)
L0000  ldrb     w8, [x0, #0x1c]
L0001  cmp      w8, w1, uxtb
L0002  b.ne     L0005
L0003  add      x8, x0, #0x20
L0004  b        L0009
L0005  ldrb     w8, [x0, #0x1d]
L0006  cmp      w8, w1, uxtb
L0007  b.ne     L0011
L0008  add      x8, x0, #0x28
L0009  ldr      x0, [x8]
L0010  ret
L0011  mov      x0, xzr
L0012  ret

; 99385  BattleSoulFormationItem::OnBuffRemove(buffId)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xe6b]
L0004  mov      w20, w1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xa80]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xa88]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x21, #0xe6b]
L0018  ldr      x0, [x19, #0x40]
L0019  cbz      x0, L0046
L0020  ldr      w8, [x0, #0x18]
L0021  cmp      w8, #1
L0022  b.lt     L0043
L0023  adrp     x8, ext_00001
L0024  ldr      x8, [x8, #0xa88]
L0025  mov      w1, wzr
L0026  ldr      x2, [x8]
L0027  bl       ext_00038
L0028  mov      w8, w0
L0029  cmp      x8, w20, sxtw
L0030  b.ne     L0043
L0031  adrp     x20, ext_00001
L0032  ldr      x20, [x20, #0x698]
L0033  mov      w8, #3
L0034  str      w8, [x19, #0x50]
L0035  ldr      x0, [x20]
L0036  ldr      w8, [x0, #0xe0]
L0037  cbnz     w8, L0040
L0038  bl       ext_00016
L0039  ldr      x0, [x20]
L0040  ldr      x8, [x0, #0xb8]
L0041  ldr      x8, [x8, #0x30]
L0042  str      x8, [x19, #0x38]
L0043  ldp      x19, x30, [sp, #0x10]
L0044  ldp      x21, x20, [sp], #0x20
L0045  ret
L0046  bl       ext_00011

; 99386  BattleSoulFormationItem::CDCheck(deltaTime)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xe6c]
L0004  mov      x20, x1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xe6c]
L0012  ldr      w8, [x19, #0x50]
L0013  cmp      w8, #3
L0014  b.ne     L0039
L0015  adrp     x8, ext_00001
L0016  ldr      x8, [x8, #0x698]
L0017  ldr      x21, [x19, #0x38]
L0018  ldr      x0, [x8]
L0019  ldr      w8, [x0, #0xe0]
L0020  cbnz     w8, L0022
L0021  bl       ext_00016
L0022  mov      x0, x21
L0023  mov      x1, x20
L0024  mov      x2, xzr
L0025  bl       FP::op_Addition
L0026  ldr      x1, [x19, #0x30]
L0027  mov      x2, xzr
L0028  str      x0, [x19, #0x38]
L0029  bl       FP::op_GreaterThanOrEqual
L0030  tbz      w0, #0, L0039
L0031  mov      w8, #1
L0032  mov      x0, x19
L0033  str      w8, [x19, #0x50]
L0034  bl       BattleSoulFormationItem::ResetData
L0035  mov      x0, x19
L0036  ldp      x19, x30, [sp, #0x10]
L0037  ldp      x21, x20, [sp], #0x20
L0038  b        BattleSoulFormationItem::StartPeriodProbabilityTimer
L0039  ldp      x19, x30, [sp, #0x10]
L0040  ldp      x21, x20, [sp], #0x20
L0041  ret

; 99387  BattleSoulFormationItem::TriggerBuff()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xe6d]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xa80]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xa88]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xe6d]
L0014  mov      x0, x19
L0015  bl       BattleSoulFormationItem::StopPeriodProbabilityTimer
L0016  ldr      x0, [x19, #0x40]
L0017  cbz      x0, L0041
L0018  adrp     x21, ext_00001
L0019  ldr      x21, [x21, #0xa88]
L0020  mov      w20, wzr
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w20, w8
L0023  b.ge     L0042
L0024  ldr      x2, [x21]
L0025  mov      w1, w20
L0026  bl       ext_00038
L0027  ldr      x2, [x19, #0x48]
L0028  cbz      x2, L0041
L0029  mov      w1, w0
L0030  ldr      x0, [x2, #0xa0]
L0031  cbz      x0, L0041
L0032  mov      w3, wzr
L0033  mov      w4, wzr
L0034  mov      w5, wzr
L0035  mov      w6, wzr
L0036  mov      x7, xzr
L0037  bl       BuffManger::AddBuff
L0038  ldr      x0, [x19, #0x40]
L0039  add      w20, w20, #1
L0040  cbnz     x0, L0021
L0041  bl       ext_00011
L0042  mov      w8, #2
L0043  str      w8, [x19, #0x50]
L0044  ldp      x19, x30, [sp, #0x10]
L0045  ldp      x21, x20, [sp], #0x20
L0046  ret

; 99388  BattleSoulFormationItem::IsCanTrigger()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  ldr      x0, [x0, #0x48]
L0003  cbz      x0, L0028
L0004  ldr      x8, [x0, #0x10]
L0005  cbz      x8, L0025
L0006  mov      x1, xzr
L0007  mov      x2, xzr
L0008  bl       ActorEntity::op_Equality
L0009  tbnz     w0, #0, L0025
L0010  ldr      x0, [x19, #0x48]
L0011  cbz      x0, L0028
L0012  ldrb     w8, [x0, #0x89]
L0013  cbz      w8, L0025
L0014  mov      x1, xzr
L0015  bl       ActorEntity::get_IsDied
L0016  tbnz     w0, #0, L0025
L0017  ldr      x8, [x19, #0x48]
L0018  cbz      x8, L0028
L0019  ldrb     w8, [x8, #0x82]
L0020  cbz      w8, L0025
L0021  ldr      w8, [x19, #0x50]
L0022  cmp      w8, #1
L0023  cset     w0, eq
L0024  b        L0026
L0025  mov      w0, wzr
L0026  ldp      x19, x30, [sp], #0x10
L0027  ret
L0028  bl       ext_00011

; 99389  BattleSoulFormationItem::NowCdValue()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x23, ext_00001
L0005  ldrb     w8, [x20, #0xe6e]
L0006  ldr      x23, [x23, #0x698]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xaa0]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xe6e]
L0017  ldr      x0, [x23]
L0018  ldr      x20, [x19, #0x30]
L0019  ldr      w8, [x0, #0xe0]
L0020  cbnz     w8, L0023
L0021  bl       ext_00016
L0022  ldr      x0, [x23]
L0023  ldr      x8, [x0, #0xb8]
L0024  mov      x0, x20
L0025  mov      x2, xzr
L0026  ldr      x1, [x8, #0x30]
L0027  bl       FP::op_Equality
L0028  tbz      w0, #0, L0040
L0029  ldr      x0, [x23]
L0030  ldr      w8, [x0, #0xe0]
L0031  cbnz     w8, L0034
L0032  bl       ext_00016
L0033  ldr      x0, [x23]
L0034  ldr      x8, [x0, #0xb8]
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldr      x0, [x8, #0x18]
L0038  ldp      x23, x22, [sp], #0x30
L0039  ret
L0040  ldr      x0, [x23]
L0041  adrp     x21, ext_00001
L0042  ldr      x20, [x19, #0x38]
L0043  ldr      w8, [x0, #0xe0]
L0044  ldr      x21, [x21, #0xaa0]
L0045  cbnz     w8, L0048
L0046  bl       ext_00016
L0047  ldr      x0, [x23]
L0048  ldr      x8, [x0, #0xb8]
L0049  ldr      x0, [x21]
L0050  ldr      x22, [x19, #0x30]
L0051  ldr      x21, [x8, #0x30]
L0052  ldr      w8, [x0, #0xe0]
L0053  cbnz     w8, L0055
L0054  bl       ext_00016
L0055  mov      x0, x20
L0056  mov      x1, x21
L0057  mov      x2, x22
L0058  mov      x3, xzr
L0059  bl       TSMath::Clamp
L0060  ldr      x8, [x23]
L0061  ldr      x1, [x19, #0x30]
L0062  mov      x2, xzr
L0063  ldr      x8, [x8, #0xb8]
L0064  ldr      x20, [x8, #0x18]
L0065  bl       FP::op_Division
L0066  mov      x1, x0
L0067  mov      x0, x20
L0068  ldp      x19, x30, [sp, #0x20]
L0069  ldp      x21, x20, [sp, #0x10]
L0070  mov      x2, xzr
L0071  ldp      x23, x22, [sp], #0x30
L0072  b        FP::op_Subtraction

; 99390  BattleSoulFormationItem::Destory()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xe6f]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00023
L0007  ldr      x0, [x0, #0x508]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xa38]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0x688]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xe6f]
L0017  ldr      x8, [x19, #0x48]
L0018  cbz      x8, L0049
L0019  adrp     x9, ext_00023
L0020  ldr      x9, [x9, #0x508]
L0021  adrp     x21, ext_00241
L0022  ldr      x20, [x8, #0x200]
L0023  ldr      x0, [x9]
L0024  ldr      x21, [x21, #0x688]
L0025  bl       ext_00004
L0026  ldr      x2, [x21]
L0027  mov      x1, x19
L0028  mov      x3, xzr
L0029  mov      x21, x0
L0030  bl       ext_00199
L0031  cbz      x20, L0049
L0032  adrp     x8, ext_00184
L0033  ldr      x8, [x8, #0xa38]
L0034  mov      w1, #0x15
L0035  mov      x0, x20
L0036  mov      x2, x21
L0037  ldr      x3, [x8]
L0038  bl       ext_00201
L0039  ldrb     w1, [x19, #0x1c]
L0040  mov      x0, x19
L0041  bl       BattleSoulFormationItem::UnregisterTriggerEvent
L0042  ldrb     w1, [x19, #0x1d]
L0043  mov      x0, x19
L0044  bl       BattleSoulFormationItem::UnregisterTriggerEvent
L0045  mov      x0, x19
L0046  ldp      x19, x30, [sp, #0x10]
L0047  ldp      x21, x20, [sp], #0x20
L0048  b        BattleSoulFormationItem::StopPeriodProbabilityTimer
L0049  bl       ext_00011

; 99391  BattleSoulFormationItem::UnregisterTriggerEvent(triggerType)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xe70]
L0004  mov      w20, w1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0033
L0007  adrp     x0, ext_00184
L0008  ldr      x0, [x0, #0xa40]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00184
L0011  ldr      x0, [x0, #0xb28]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00023
L0014  ldr      x0, [x0, #0xb28]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00184
L0017  ldr      x0, [x0, #0xbf0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00184
L0020  ldr      x0, [x0, #0xa58]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00241
L0023  ldr      x0, [x0, #0x690]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00241
L0026  ldr      x0, [x0, #0x698]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00241
L0029  ldr      x0, [x0, #0x6a0]
L0030  bl       ext_00002
L0031  mov      w8, #1
L0032  strb     w8, [x21, #0xe70]
L0033  and      w8, w20, #0xff
L0034  cmp      w8, #3
L0035  b.eq     L0086
L0036  cmp      w8, #2
L0037  b.eq     L0062
L0038  cmp      w8, #1
L0039  b.ne     L0110
L0040  ldr      x8, [x19, #0x48]
L0041  cbz      x8, L0113
L0042  adrp     x9, ext_00023
L0043  ldr      x9, [x9, #0xb28]
L0044  adrp     x21, ext_00241
L0045  ldr      x20, [x8, #0x200]
L0046  ldr      x0, [x9]
L0047  ldr      x21, [x21, #0x6a0]
L0048  bl       ext_00004
L0049  ldr      x2, [x21]
L0050  mov      x1, x19
L0051  mov      x3, xzr
L0052  mov      x21, x0
L0053  bl       ext_00024
L0054  cbz      x20, L0113
L0055  ldp      x19, x30, [sp, #0x10]
L0056  mov      w1, #0x10
L0057  mov      x0, x20
L0058  mov      x2, x21
L0059  mov      x3, xzr
L0060  ldp      x21, x20, [sp], #0x20
L0061  b        ActorEntityEventDispatcher::RemoveEventListener
L0062  ldr      x8, [x19, #0x48]
L0063  cbz      x8, L0113
L0064  adrp     x9, ext_00184
L0065  ldr      x9, [x9, #0xa40]
L0066  adrp     x21, ext_00241
L0067  ldr      x20, [x8, #0x200]
L0068  ldr      x0, [x9]
L0069  ldr      x21, [x21, #0x690]
L0070  bl       ext_00004
L0071  ldr      x2, [x21]
L0072  mov      x1, x19
L0073  mov      x3, xzr
L0074  mov      x21, x0
L0075  bl       ext_00206
L0076  cbz      x20, L0113
L0077  adrp     x8, ext_00184
L0078  ldr      x8, [x8, #0xa58]
L0079  ldp      x19, x30, [sp, #0x10]
L0080  mov      w1, #6
L0081  mov      x0, x20
L0082  ldr      x3, [x8]
L0083  mov      x2, x21
L0084  ldp      x21, x20, [sp], #0x20
L0085  b        ext_00208
L0086  ldr      x8, [x19, #0x48]
L0087  cbz      x8, L0113
L0088  adrp     x9, ext_00184
L0089  ldr      x9, [x9, #0xb28]
L0090  adrp     x21, ext_00241
L0091  ldr      x20, [x8, #0x200]
L0092  ldr      x0, [x9]
L0093  ldr      x21, [x21, #0x698]
L0094  bl       ext_00004
L0095  ldr      x2, [x21]
L0096  mov      x1, x19
L0097  mov      x3, xzr
L0098  mov      x21, x0
L0099  bl       ext_00029
L0100  cbz      x20, L0113
L0101  adrp     x8, ext_00184
L0102  ldr      x8, [x8, #0xbf0]
L0103  ldp      x19, x30, [sp, #0x10]
L0104  mov      w1, #0x16
L0105  mov      x0, x20
L0106  ldr      x3, [x8]
L0107  mov      x2, x21
L0108  ldp      x21, x20, [sp], #0x20
L0109  b        ext_00220
L0110  ldp      x19, x30, [sp, #0x10]
L0111  ldp      x21, x20, [sp], #0x20
L0112  ret
L0113  bl       ext_00011

; 99392  BattleSoulFormationItem::HasPeriodProbabilityTrigger()
L0000  ldrb     w8, [x0, #0x1c]
L0001  cmp      w8, #4
L0002  b.ne     L0005
L0003  mov      w0, #1
L0004  ret
L0005  ldrb     w8, [x0, #0x1d]
L0006  cmp      w8, #4
L0007  cset     w0, eq
L0008  ret

; 99393  BattleSoulFormationItem::StartPeriodProbabilityTimer()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xe71]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0021
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0xb28]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00241
L0011  ldr      x0, [x0, #0x6a8]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00241
L0017  ldr      x0, [x0, #0x6b0]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0xe71]
L0021  ldrb     w8, [x19, #0x1c]
L0022  cmp      w8, #4
L0023  b.eq     L0027
L0024  ldrb     w9, [x19, #0x1d]
L0025  cmp      w9, #4
L0026  b.ne     L0070
L0027  ldr      x9, [x19, #0x48]
L0028  cbz      x9, L0070
L0029  ldr      x9, [x9, #0x10]
L0030  cbz      x9, L0070
L0031  cmp      w8, #4
L0032  b.ne     L0035
L0033  add      x8, x19, #0x20
L0034  b        L0039
L0035  ldrb     w8, [x19, #0x1d]
L0036  cmp      w8, #4
L0037  b.ne     L0070
L0038  add      x8, x19, #0x28
L0039  ldr      x8, [x8]
L0040  cbz      x8, L0070
L0041  ldr      w9, [x8, #0x18]
L0042  cbz      w9, L0105
L0043  cmp      w9, #1
L0044  b.eq     L0105
L0045  adrp     x22, ext_00001
L0046  ldr      x22, [x22, #0x698]
L0047  ldp      x20, x21, [x8, #0x20]
L0048  ldr      x0, [x22]
L0049  ldr      w9, [x0, #0xe0]
L0050  cbnz     w9, L0053
L0051  bl       ext_00016
L0052  ldr      x0, [x22]
L0053  ldr      x8, [x0, #0xb8]
L0054  mov      x0, x20
L0055  mov      x2, xzr
L0056  ldr      x1, [x8, #0x30]
L0057  bl       FP::op_LessThanOrEqual
L0058  tbnz     w0, #0, L0070
L0059  ldr      x0, [x22]
L0060  ldr      w8, [x0, #0xe0]
L0061  cbnz     w8, L0064
L0062  bl       ext_00016
L0063  ldr      x0, [x22]
L0064  ldr      x8, [x0, #0xb8]
L0065  mov      x0, x21
L0066  mov      x2, xzr
L0067  ldr      x1, [x8, #0x30]
L0068  bl       FP::op_LessThanOrEqual
L0069  tbz      w0, #0, L0074
L0070  ldp      x19, x30, [sp, #0x20]
L0071  ldp      x21, x20, [sp, #0x10]
L0072  ldr      x22, [sp], #0x30
L0073  ret
L0074  mov      x0, x19
L0075  bl       BattleSoulFormationItem::StopPeriodProbabilityTimer
L0076  ldr      x8, [x19, #0x48]
L0077  cbz      x8, L0106
L0078  ldr      x8, [x8, #0x10]
L0079  cbz      x8, L0106
L0080  adrp     x9, ext_00023
L0081  ldr      x9, [x9, #0xb28]
L0082  adrp     x22, ext_00241
L0083  ldr      x21, [x8, #0x58]
L0084  ldr      x0, [x9]
L0085  ldr      x22, [x22, #0x6a8]
L0086  bl       ext_00004
L0087  ldr      x2, [x22]
L0088  mov      x1, x19
L0089  mov      x3, xzr
L0090  mov      x22, x0
L0091  bl       ext_00024
L0092  cbz      x21, L0106
L0093  adrp     x8, ext_00241
L0094  ldr      x8, [x8, #0x6b0]
L0095  add      x1, x19, #0x58
L0096  mov      x0, x21
L0097  mov      x3, x20
L0098  ldr      x2, [x8]
L0099  ldp      x19, x30, [sp, #0x20]
L0100  ldp      x21, x20, [sp, #0x10]
L0101  mov      x4, x22
L0102  mov      x5, xzr
L0103  ldr      x22, [sp], #0x30
L0104  b        FTimerMgr::CreateLoopTimer
L0105  bl       ext_00012
L0106  bl       ext_00011

; 99394  BattleSoulFormationItem::StopPeriodProbabilityTimer()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x48]
L0002  cbz      x8, L0012
L0003  ldr      x8, [x8, #0x10]
L0004  cbz      x8, L0012
L0005  ldr      x8, [x8, #0x58]
L0006  cbz      x8, L0014
L0007  add      x1, x0, #0x58
L0008  mov      x0, x8
L0009  mov      x2, xzr
L0010  ldr      x30, [sp], #0x10
L0011  b        FTimerMgr::DestroyTimer
L0012  ldr      x30, [sp], #0x10
L0013  ret
L0014  bl       ext_00011

; 99395  BattleSoulFormationItem::OnPeriodProbabilityTrigger()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xe72]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xe72]
L0011  mov      x0, x19
L0012  bl       BattleSoulFormationItem::IsCanTrigger
L0013  tbz      w0, #0, L0051
L0014  ldrb     w8, [x19, #0x1c]
L0015  cmp      w8, #4
L0016  b.ne     L0019
L0017  add      x8, x19, #0x20
L0018  b        L0023
L0019  ldrb     w8, [x19, #0x1d]
L0020  cmp      w8, #4
L0021  b.ne     L0051
L0022  add      x8, x19, #0x28
L0023  ldr      x8, [x8]
L0024  cbz      x8, L0051
L0025  ldr      w9, [x8, #0x18]
L0026  cmp      w9, #1
L0027  b.ls     L0089
L0028  adrp     x21, ext_00001
L0029  ldr      x21, [x21, #0x698]
L0030  ldr      x20, [x8, #0x28]
L0031  ldr      x0, [x21]
L0032  ldr      w9, [x0, #0xe0]
L0033  cbnz     w9, L0035
L0034  bl       ext_00016
L0035  mov      w0, #0x2710
L0036  mov      x1, xzr
L0037  bl       FP::op_Implicit
L0038  mov      x1, x0
L0039  mov      x0, x20
L0040  mov      x2, xzr
L0041  bl       FP::op_Division
L0042  mov      x20, x0
L0043  mov      w0, wzr
L0044  mov      x1, xzr
L0045  bl       FP::op_Implicit
L0046  mov      x1, x0
L0047  mov      x0, x20
L0048  mov      x2, xzr
L0049  bl       FP::op_LessThanOrEqual
L0050  tbz      w0, #0, L0054
L0051  ldp      x19, x30, [sp, #0x10]
L0052  ldp      x21, x20, [sp], #0x20
L0053  ret
L0054  ldr      x0, [x21]
L0055  ldr      w8, [x0, #0xe0]
L0056  cbnz     w8, L0058
L0057  bl       ext_00016
L0058  mov      w0, #1
L0059  mov      x1, xzr
L0060  bl       FP::op_Implicit
L0061  mov      x1, x0
L0062  mov      x0, x20
L0063  mov      x2, xzr
L0064  bl       FP::op_GreaterThanOrEqual
L0065  tbnz     w0, #0, L0085
L0066  ldr      x8, [x19, #0x48]
L0067  cbz      x8, L0090
L0068  ldr      x8, [x8, #0x10]
L0069  cbz      x8, L0090
L0070  ldr      x0, [x8, #0x30]
L0071  cbz      x0, L0090
L0072  mov      x1, xzr
L0073  bl       TSRandom::Next01
L0074  ldr      x8, [x21]
L0075  mov      x21, x0
L0076  ldr      w9, [x8, #0xe0]
L0077  cbnz     w9, L0080
L0078  mov      x0, x8
L0079  bl       ext_00016
L0080  mov      x0, x20
L0081  mov      x1, x21
L0082  mov      x2, xzr
L0083  bl       FP::op_GreaterThanOrEqual
L0084  tbz      w0, #0, L0051
L0085  mov      x0, x19
L0086  ldp      x19, x30, [sp, #0x10]
L0087  ldp      x21, x20, [sp], #0x20
L0088  b        BattleSoulFormationItem::TriggerBuff
L0089  bl       ext_00012
L0090  bl       ext_00011

; 99396  BattleSoulFormationItem::OnHeroAttackSuccess()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xe73]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xe73]
L0011  mov      x0, x19
L0012  bl       BattleSoulFormationItem::IsCanTrigger
L0013  tbz      w0, #0, L0046
L0014  ldrb     w8, [x19, #0x1c]
L0015  cmp      w8, #1
L0016  b.ne     L0019
L0017  add      x8, x19, #0x20
L0018  b        L0023
L0019  ldrb     w8, [x19, #0x1d]
L0020  cmp      w8, #1
L0021  b.ne     L0049
L0022  add      x8, x19, #0x28
L0023  ldr      x20, [x8]
L0024  cbz      x20, L0049
L0025  adrp     x8, ext_00001
L0026  ldr      x8, [x8, #0x698]
L0027  ldr      x0, [x8]
L0028  ldr      w8, [x0, #0xe0]
L0029  cbnz     w8, L0031
L0030  bl       ext_00016
L0031  ldr      w8, [x20, #0x18]
L0032  cbz      w8, L0050
L0033  add      x0, x20, #0x20
L0034  mov      x1, xzr
L0035  bl       FP::AsInt
L0036  cmp      w0, #1
L0037  b.lt     L0046
L0038  ldr      w8, [x19, #0x60]
L0039  add      w8, w8, #1
L0040  cmp      w8, w0
L0041  str      w8, [x19, #0x60]
L0042  b.lt     L0046
L0043  mov      x0, x19
L0044  bl       BattleSoulFormationItem::TriggerBuff
L0045  str      wzr, [x19, #0x60]
L0046  ldp      x19, x30, [sp, #0x10]
L0047  ldr      x20, [sp], #0x20
L0048  ret
L0049  bl       ext_00011
L0050  bl       ext_00012

; 99397  BattleSoulFormationItem::OnDamageCountTrigger(target, damageInfo)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xe74]
L0006  mov      x22, x2
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0027
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0x428]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0x3c8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00184
L0017  ldr      x0, [x0, #0xc80]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0x698]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0xa50]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x21, #0xe74]
L0027  mov      x0, x19
L0028  str      wzr, [sp, #0xc]
L0029  bl       BattleSoulFormationItem::IsCanTrigger
L0030  tbz      w0, #0, L0121
L0031  ldrb     w8, [x19, #0x1c]
L0032  cmp      w8, #3
L0033  b.ne     L0036
L0034  add      x8, x19, #0x20
L0035  b        L0040
L0036  ldrb     w8, [x19, #0x1d]
L0037  cmp      w8, #3
L0038  b.ne     L0121
L0039  add      x8, x19, #0x28
L0040  ldr      x21, [x8]
L0041  cbz      x21, L0121
L0042  adrp     x8, ext_00001
L0043  ldr      x8, [x8, #0x698]
L0044  ldr      x0, [x8]
L0045  ldr      w8, [x0, #0xe0]
L0046  cbnz     w8, L0048
L0047  bl       ext_00016
L0048  ldr      w8, [x21, #0x18]
L0049  cbz      w8, L0127
L0050  add      x0, x21, #0x20
L0051  mov      x1, xzr
L0052  bl       FP::AsInt
L0053  cmp      w0, #1
L0054  b.lt     L0121
L0055  cbz      x22, L0126
L0056  adrp     x24, ext_00001
L0057  ldr      x24, [x24, #0xa50]
L0058  mov      w21, w0
L0059  ldp      x23, x22, [x22, #0x10]
L0060  ldr      x0, [x24]
L0061  ldr      w8, [x0, #0xe0]
L0062  cbnz     w8, L0065
L0063  bl       ext_00016
L0064  ldr      x0, [x24]
L0065  ldr      x8, [x0, #0xb8]
L0066  mov      x0, x23
L0067  mov      x1, x22
L0068  mov      x4, xzr
L0069  ldp      x2, x3, [x8]
L0070  bl       Int128::op_LessThanOrEqual
L0071  tbnz     w0, #0, L0121
L0072  str      wzr, [sp, #0xc]
L0073  cbz      x20, L0126
L0074  ldr      x22, [x19, #0x78]
L0075  mov      x0, x20
L0076  mov      x1, xzr
L0077  bl       ActorEntity::get_ActorID
L0078  cbz      x22, L0126
L0079  adrp     x8, ext_00202
L0080  ldr      x8, [x8, #0x3c8]
L0081  mov      w1, w0
L0082  add      x2, sp, #0xc
L0083  mov      x0, x22
L0084  ldr      x3, [x8]
L0085  bl       ext_00231
L0086  tbz      w0, #0, L0102
L0087  ldr      x22, [x19, #0x78]
L0088  mov      x0, x20
L0089  mov      x1, xzr
L0090  bl       ActorEntity::get_ActorID
L0091  ldr      w8, [sp, #0xc]
L0092  add      w2, w8, #1
L0093  str      w2, [sp, #0xc]
L0094  cbz      x22, L0126
L0095  adrp     x8, ext_00184
L0096  ldr      x8, [x8, #0xc80]
L0097  mov      w1, w0
L0098  mov      x0, x22
L0099  ldr      x3, [x8]
L0100  bl       ext_00232
L0101  b        L0116
L0102  mov      w8, #1
L0103  str      w8, [sp, #0xc]
L0104  ldr      x22, [x19, #0x78]
L0105  mov      x0, x20
L0106  mov      x1, xzr
L0107  bl       ActorEntity::get_ActorID
L0108  cbz      x22, L0126
L0109  adrp     x8, ext_00202
L0110  ldr      x8, [x8, #0x428]
L0111  ldr      w2, [sp, #0xc]
L0112  mov      w1, w0
L0113  mov      x0, x22
L0114  ldr      x3, [x8]
L0115  bl       ext_00233
L0116  ldr      w8, [sp, #0xc]
L0117  cmp      x8, w21, sxtw
L0118  b.lt     L0121
L0119  mov      x0, x19
L0120  bl       BattleSoulFormationItem::TriggerBuff
L0121  ldp      x19, x30, [sp, #0x30]
L0122  ldp      x21, x20, [sp, #0x20]
L0123  ldp      x23, x22, [sp, #0x10]
L0124  ldr      x24, [sp], #0x40
L0125  ret
L0126  bl       ext_00011
L0127  bl       ext_00012

; 99398  BattleSoulFormationItem::HPChanged(changeHp)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x22, ext_00000
L0006  ldrb     w8, [x22, #0xe75]
L0007  mov      x20, x2
L0008  mov      x21, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xa50]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x22, #0xe75]
L0019  ldrb     w8, [x19, #0x1c]
L0020  cmp      w8, #2
L0021  b.ne     L0024
L0022  ldr      x25, [x19, #0x20]
L0023  b        L0030
L0024  ldrb     w8, [x19, #0x1d]
L0025  cmp      w8, #2
L0026  b.ne     L0029
L0027  ldr      x25, [x19, #0x28]
L0028  b        L0030
L0029  mov      x25, xzr
L0030  mov      x0, x19
L0031  bl       BattleSoulFormationItem::IsCanTrigger
L0032  tbz      w0, #0, L0159
L0033  cbz      x25, L0166
L0034  adrp     x26, ext_00001
L0035  ldr      x26, [x26, #0x698]
L0036  ldr      x0, [x26]
L0037  ldr      w8, [x0, #0xe0]
L0038  cbnz     w8, L0040
L0039  bl       ext_00016
L0040  ldr      w8, [x25, #0x18]
L0041  cbz      w8, L0165
L0042  adrp     x24, ext_00001
L0043  ldr      x24, [x24, #0xa50]
L0044  add      x22, x25, #0x20
L0045  mov      x0, x22
L0046  mov      x1, xzr
L0047  bl       FP::AsInt
L0048  cmp      w0, #1
L0049  b.ne     L0074
L0050  ldr      x0, [x24]
L0051  ldr      w8, [x0, #0xe0]
L0052  cbnz     w8, L0055
L0053  bl       ext_00016
L0054  ldr      x0, [x24]
L0055  ldr      x8, [x0, #0xb8]
L0056  mov      x0, x21
L0057  mov      x1, x20
L0058  mov      x4, xzr
L0059  ldp      x2, x3, [x8]
L0060  bl       Int128::op_GreaterThan
L0061  tbz      w0, #0, L0074
L0062  ldr      x0, [x24]
L0063  ldp      x23, x22, [x19, #0x68]
L0064  ldr      w8, [x0, #0xe0]
L0065  cbnz     w8, L0067
L0066  bl       ext_00016
L0067  mov      x0, x23
L0068  mov      x1, x22
L0069  mov      x2, x21
L0070  mov      x3, x20
L0071  mov      x4, xzr
L0072  bl       Int128::op_Addition
L0073  b        L0108
L0074  ldr      x0, [x26]
L0075  ldr      w8, [x0, #0xe0]
L0076  cbnz     w8, L0078
L0077  bl       ext_00016
L0078  ldr      w8, [x25, #0x18]
L0079  cbz      w8, L0165
L0080  mov      x0, x22
L0081  mov      x1, xzr
L0082  bl       FP::AsInt
L0083  cmp      w0, #2
L0084  b.ne     L0109
L0085  ldr      x0, [x24]
L0086  ldr      w8, [x0, #0xe0]
L0087  cbnz     w8, L0090
L0088  bl       ext_00016
L0089  ldr      x0, [x24]
L0090  ldr      x8, [x0, #0xb8]
L0091  mov      x0, x21
L0092  mov      x1, x20
L0093  mov      x4, xzr
L0094  ldp      x2, x3, [x8]
L0095  bl       Int128::op_LessThan
L0096  tbz      w0, #0, L0109
L0097  ldr      x0, [x24]
L0098  ldp      x23, x22, [x19, #0x68]
L0099  ldr      w8, [x0, #0xe0]
L0100  cbnz     w8, L0102
L0101  bl       ext_00016
L0102  mov      x0, x23
L0103  mov      x1, x22
L0104  mov      x2, x21
L0105  mov      x3, x20
L0106  mov      x4, xzr
L0107  bl       Int128::op_Subtraction
L0108  stp      x0, x1, [x19, #0x68]
L0109  ldr      w8, [x25, #0x18]
L0110  cmp      w8, #1
L0111  b.ls     L0165
L0112  ldr      x0, [x26]
L0113  ldr      x20, [x25, #0x28]
L0114  ldr      w8, [x0, #0xe0]
L0115  cbnz     w8, L0117
L0116  bl       ext_00016
L0117  mov      w0, #0x2710
L0118  mov      x1, xzr
L0119  bl       FP::op_Implicit
L0120  mov      x1, x0
L0121  mov      x0, x20
L0122  mov      x2, xzr
L0123  bl       FP::op_Division
L0124  ldr      x8, [x19, #0x48]
L0125  cbz      x8, L0166
L0126  mov      x20, x0
L0127  ldr      x0, [x8, #0x188]
L0128  cbz      x0, L0166
L0129  mov      x1, xzr
L0130  bl       ActorData::get_SingleHpRealMaxHp
L0131  mov      x21, x0
L0132  ldr      x0, [x24]
L0133  mov      x22, x1
L0134  ldr      w8, [x0, #0xe0]
L0135  cbnz     w8, L0137
L0136  bl       ext_00016
L0137  mov      x0, x21
L0138  mov      x1, x22
L0139  mov      x2, x20
L0140  mov      x3, xzr
L0141  bl       Int128::op_Multiply
L0142  mov      x2, x0
L0143  ldp      x0, x8, [x19, #0x68]
L0144  mov      x3, x1
L0145  mov      x4, xzr
L0146  mov      x1, x8
L0147  bl       Int128::op_GreaterThanOrEqual
L0148  tbz      w0, #0, L0159
L0149  mov      x0, x19
L0150  bl       BattleSoulFormationItem::TriggerBuff
L0151  ldr      x0, [x24]
L0152  ldr      w8, [x0, #0xe0]
L0153  cbnz     w8, L0156
L0154  bl       ext_00016
L0155  ldr      x0, [x24]
L0156  ldr      x8, [x0, #0xb8]
L0157  ldr      q0, [x8]
L0158  stur     q0, [x19, #0x68]
L0159  ldp      x19, x30, [sp, #0x40]
L0160  ldp      x21, x20, [sp, #0x30]
L0161  ldp      x23, x22, [sp, #0x20]
L0162  ldp      x25, x24, [sp, #0x10]
L0163  ldr      x26, [sp], #0x50
L0164  ret
L0165  bl       ext_00012
L0166  bl       ext_00011

; 99399  BattleSoulFormationItem::.ctor()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x25, ext_00000
L0005  adrp     x24, ext_00001
L0006  adrp     x23, ext_00001
L0007  adrp     x20, ext_00001
L0008  adrp     x22, ext_00202
L0009  adrp     x21, ext_00202
L0010  ldrb     w8, [x25, #0xe76]
L0011  ldr      x24, [x24, #0x750]
L0012  ldr      x23, [x23, #0xa70]
L0013  ldr      x20, [x20, #0xa78]
L0014  ldr      x22, [x22, #0x2c0]
L0015  ldr      x21, [x21, #0x2c8]
L0016  mov      x19, x0
L0017  tbnz     w8, #0, L0035
L0018  adrp     x0, ext_00202
L0019  ldr      x0, [x0, #0x2c8]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00202
L0022  ldr      x0, [x0, #0x2c0]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0x750]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00001
L0028  ldr      x0, [x0, #0xa78]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00001
L0031  ldr      x0, [x0, #0xa70]
L0032  bl       ext_00002
L0033  mov      w8, #1
L0034  strb     w8, [x25, #0xe76]
L0035  ldr      x0, [x24]
L0036  mov      w1, #2
L0037  bl       ext_00007
L0038  str      x0, [x19, #0x20]
L0039  ldr      x0, [x24]
L0040  mov      w1, #2
L0041  bl       ext_00007
L0042  str      x0, [x19, #0x28]
L0043  ldr      x0, [x23]
L0044  bl       ext_00004
L0045  ldr      x2, [x20]
L0046  mov      w1, #2
L0047  mov      x20, x0
L0048  bl       ext_00044
L0049  mov      w8, #1
L0050  str      x20, [x19, #0x40]
L0051  str      w8, [x19, #0x50]
L0052  ldr      x0, [x22]
L0053  bl       ext_00004
L0054  ldr      x1, [x21]
L0055  mov      x20, x0
L0056  bl       ext_00235
L0057  str      x20, [x19, #0x78]
L0058  mov      x0, x19
L0059  ldp      x19, x30, [sp, #0x30]
L0060  ldp      x21, x20, [sp, #0x20]
L0061  ldp      x23, x22, [sp, #0x10]
L0062  mov      x1, xzr
L0063  ldp      x25, x24, [sp], #0x40
L0064  b        ext_00015
