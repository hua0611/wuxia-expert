; 99064  BuffManger::get_DicAllBuff()
L0000  ldr      x0, [x0, #0x20]
L0001  ret

; 99065  BuffManger::get_ListBuff()
L0000  ldr      x0, [x0, #0x28]
L0001  ret

; 99066  BuffManger::get_BuffIncreaseStackDic()
L0000  ldr      x0, [x0, #0x70]
L0001  ret

; 99067  BuffManger::get_BanedDebuffStatus()
L0000  ldr      x0, [x0, #0x88]
L0001  ret

; 99068  BuffManger::get_ImmunityBuffFuncIdDic()
L0000  ldr      x0, [x0, #0x90]
L0001  ret

; 99069  BuffManger::IsLossOfBarrier()
L0000  ldrb     w0, [x0, #0xa8]
L0001  ret

; 99070  BuffManger::IsInvincible()
L0000  ldrb     w0, [x0, #0xaa]
L0001  ret

; 99071  BuffManger::IsNotToBeSelected()
L0000  ldrb     w0, [x0, #0xab]
L0001  ret

; 99072  BuffManger::ForbidAttackBack()
L0000  ldrb     w0, [x0, #0xac]
L0001  ret

; 99073  BuffManger::get_MuteAttack()
L0000  ldrb     w0, [x0, #0x83]
L0001  ret

; 99074  BuffManger::CanBeBackOff()
L0000  ldrb     w8, [x0, #0x80]
L0001  cmp      w8, #0
L0002  cset     w0, eq
L0003  ret

; 99075  BuffManger::Awake()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0024
L0003  mov      x19, x0
L0004  ldr      x0, [x8, #0x188]
L0005  cbz      x0, L0024
L0006  ldr      x1, [x19, #0xc0]
L0007  mov      x2, xzr
L0008  bl       ActorData::RegAttrImpact
L0009  ldr      x8, [x19, #0x48]
L0010  cbz      x8, L0024
L0011  ldr      x9, [x8, #0x18]
L0012  cmp      w9, #1
L0013  b.lt     L0018
L0014  and      x2, x9, #0xffffffff
L0015  add      x0, x8, #0x20
L0016  mov      w1, wzr
L0017  bl       ext_00157
L0018  ldr      x0, [x19, #0x60]
L0019  cbz      x0, L0024
L0020  ldr      x1, [x19, #0x10]
L0021  mov      x2, xzr
L0022  ldp      x19, x30, [sp], #0x10
L0023  b        BuffStateMgr::Init
L0024  bl       ext_00011

; 99076  BuffManger::Start()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0009
L0003  ldr      x8, [x8, #0x190]
L0004  cbz      x8, L0009
L0005  ldr      x8, [x8, #0x30]
L0006  str      x8, [x0, #0xb0]
L0007  ldr      x30, [sp], #0x10
L0008  ret
L0009  bl       ext_00011

; 99077  BuffManger::OnVisualReady()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00191
L0004  ldrb     w8, [x21, #0xdc3]
L0005  ldr      x20, [x20, #0x9b8]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #0x208]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0x9b8]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xdc3]
L0016  ldr      x0, [x20]
L0017  adrp     x20, ext_00241
L0018  ldr      w8, [x0, #0xe0]
L0019  ldr      x20, [x20, #0x208]
L0020  cbnz     w8, L0022
L0021  bl       ext_00016
L0022  ldr      x1, [x20]
L0023  mov      w0, #0x73
L0024  bl       ext_00258
L0025  cbz      x0, L0038
L0026  ldr      x8, [x19, #0x68]
L0027  mov      x2, x0
L0028  str      x8, [x0, #0x10]
L0029  ldr      x0, [x19, #0x10]
L0030  cbz      x0, L0038
L0031  ldp      x19, x30, [sp, #0x10]
L0032  mov      w1, #0x73
L0033  mov      w4, #1
L0034  mov      w3, wzr
L0035  mov      x5, xzr
L0036  ldp      x21, x20, [sp], #0x20
L0037  b        Entity::SendVisualEvent
L0038  bl       ext_00011

; 99078  BuffManger::OnDestroy()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xdc4]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x530]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xdc4]
L0011  ldr      x8, [x19, #0x10]
L0012  cbz      x8, L0037
L0013  ldr      x0, [x8, #0x188]
L0014  cbz      x0, L0037
L0015  ldr      x1, [x19, #0xc0]
L0016  mov      x2, xzr
L0017  bl       ActorData::UnRegAttrImpact
L0018  mov      w1, #1
L0019  mov      x0, x19
L0020  bl       BuffManger::ClearAllBuff
L0021  ldr      x0, [x19, #0x60]
L0022  cbz      x0, L0037
L0023  mov      x1, xzr
L0024  bl       BuffStateMgr::Destroy
L0025  ldr      x0, [x19, #0x70]
L0026  cbz      x0, L0037
L0027  adrp     x20, ext_00001
L0028  ldr      x20, [x20, #0x530]
L0029  ldr      x1, [x20]
L0030  bl       ext_00259
L0031  ldr      x0, [x19, #0x78]
L0032  cbz      x0, L0037
L0033  ldr      x1, [x20]
L0034  ldp      x19, x30, [sp, #0x10]
L0035  ldr      x20, [sp], #0x20
L0036  b        ext_00259
L0037  bl       ext_00011

; 99079  BuffManger::CollectExpiredBuff(buffItem, now)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0xdc5]
L0006  mov      x20, x2
L0007  mov      x19, x1
L0008  mov      x21, x0
L0009  tbnz     w8, #0, L0024
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0xfb0]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00241
L0017  ldr      x0, [x0, #8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00241
L0020  ldr      x0, [x0, #0x10]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x22, #0xdc5]
L0024  cbz      x19, L0112
L0025  ldr      x8, [x19, #0x60]
L0026  cbz      x8, L0112
L0027  adrp     x24, ext_00001
L0028  ldr      x24, [x24, #0x698]
L0029  ldr      x22, [x19, #0x48]
L0030  ldr      x0, [x24]
L0031  ldr      w8, [x0, #0xe0]
L0032  cbnz     w8, L0035
L0033  bl       ext_00016
L0034  ldr      x0, [x24]
L0035  ldr      x8, [x0, #0xb8]
L0036  adrp     x23, ext_00184
L0037  mov      x0, x22
L0038  mov      x2, xzr
L0039  ldr      x1, [x8, #0x10]
L0040  ldr      x23, [x23, #0xfb0]
L0041  bl       FP::op_Inequality
L0042  tbz      w0, #0, L0053
L0043  ldr      x0, [x24]
L0044  ldr      x22, [x19, #0x48]
L0045  ldr      w8, [x0, #0xe0]
L0046  cbnz     w8, L0048
L0047  bl       ext_00016
L0048  mov      x0, x20
L0049  mov      x1, x22
L0050  mov      x2, xzr
L0051  bl       FP::op_GreaterThanOrEqual
L0052  tbnz     w0, #0, L0075
L0053  ldr      x0, [x24]
L0054  ldr      x22, [x19, #0x50]
L0055  ldr      w8, [x0, #0xe0]
L0056  cbnz     w8, L0059
L0057  bl       ext_00016
L0058  ldr      x0, [x24]
L0059  ldr      x8, [x0, #0xb8]
L0060  mov      x0, x22
L0061  mov      x2, xzr
L0062  ldr      x1, [x8, #0x10]
L0063  bl       FP::op_Inequality
L0064  tbz      w0, #0, L0092
L0065  ldr      x0, [x24]
L0066  ldr      x22, [x19, #0x50]
L0067  ldr      w8, [x0, #0xe0]
L0068  cbnz     w8, L0070
L0069  bl       ext_00016
L0070  mov      x0, x20
L0071  mov      x1, x22
L0072  mov      x2, xzr
L0073  bl       FP::op_GreaterThanOrEqual
L0074  tbz      w0, #0, L0092
L0075  ldr      x0, [x21, #0x40]
L0076  cbz      x0, L0126
L0077  ldr      w10, [x0, #0x1c]
L0078  ldr      x8, [x0, #0x10]
L0079  ldr      x9, [x23]
L0080  add      w10, w10, #1
L0081  str      w10, [x0, #0x1c]
L0082  cbz      x8, L0126
L0083  ldrsw    x10, [x0, #0x18]
L0084  ldr      w11, [x8, #0x18]
L0085  cmp      w10, w11
L0086  b.hs     L0117
L0087  add      w9, w10, #1
L0088  add      x8, x8, x10, lsl #3
L0089  str      w9, [x0, #0x18]
L0090  str      x19, [x8, #0x20]
L0091  b        L0112
L0092  ldr      x19, [x19, #0xa0]
L0093  cbz      x19, L0112
L0094  ldr      w8, [x19, #0x18]
L0095  cmp      w8, #1
L0096  b.lt     L0112
L0097  adrp     x23, ext_00241
L0098  ldr      x23, [x23, #0x10]
L0099  mov      w22, wzr
L0100  ldr      x2, [x23]
L0101  mov      x0, x19
L0102  mov      w1, w22
L0103  bl       ext_00039
L0104  mov      x1, x0
L0105  mov      x0, x21
L0106  mov      x2, x20
L0107  bl       L0000
L0108  ldr      w8, [x19, #0x18]
L0109  add      w22, w22, #1
L0110  cmp      w22, w8
L0111  b.lt     L0100
L0112  ldp      x19, x30, [sp, #0x30]
L0113  ldp      x21, x20, [sp, #0x20]
L0114  ldp      x23, x22, [sp, #0x10]
L0115  ldr      x24, [sp], #0x40
L0116  ret
L0117  ldr      x8, [x9, #0x20]
L0118  mov      x1, x19
L0119  ldp      x19, x30, [sp, #0x30]
L0120  ldp      x21, x20, [sp, #0x20]
L0121  ldr      x8, [x8, #0xc0]
L0122  ldp      x23, x22, [sp, #0x10]
L0123  ldr      x2, [x8, #0x70]
L0124  ldr      x24, [sp], #0x40
L0125  b        ext_00075
L0126  bl       ext_00011

; 99080  BuffManger::FixedUpdate(deltaTime)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xdc6]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00241
L0008  ldr      x0, [x0, #0x198]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00241
L0011  ldr      x0, [x0, #8]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0x10]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0xdc6]
L0018  ldr      x20, [x19, #0x28]
L0019  cbz      x20, L0079
L0020  ldr      w8, [x20, #0x18]
L0021  cbz      w8, L0075
L0022  mov      x0, x19
L0023  mov      x1, xzr
L0024  bl       ActorEntityCmpt::get_Context
L0025  cbz      x0, L0079
L0026  ldr      w8, [x20, #0x18]
L0027  adrp     x23, ext_00241
L0028  ldr      x23, [x23, #0x10]
L0029  cmp      w8, #1
L0030  b.lt     L0045
L0031  ldr      x21, [x0, #0x20]
L0032  mov      w22, wzr
L0033  ldr      x2, [x23]
L0034  mov      x0, x20
L0035  mov      w1, w22
L0036  bl       ext_00039
L0037  mov      x1, x0
L0038  mov      x0, x19
L0039  mov      x2, x21
L0040  bl       BuffManger::CollectExpiredBuff
L0041  ldr      w8, [x20, #0x18]
L0042  add      w22, w22, #1
L0043  cmp      w22, w8
L0044  b.lt     L0033
L0045  ldr      x19, [x19, #0x40]
L0046  cbz      x19, L0079
L0047  ldr      w2, [x19, #0x18]
L0048  cmp      w2, #1
L0049  b.lt     L0063
L0050  mov      w20, wzr
L0051  ldr      x2, [x23]
L0052  mov      x0, x19
L0053  mov      w1, w20
L0054  bl       ext_00039
L0055  cbz      x0, L0079
L0056  ldr      x8, [x0, #0x60]
L0057  cbz      x8, L0059
L0058  bl       BufferItem::DestroyBuffFromTimer
L0059  ldr      w2, [x19, #0x18]
L0060  add      w20, w20, #1
L0061  cmp      w20, w2
L0062  b.lt     L0051
L0063  ldr      w8, [x19, #0x1c]
L0064  cmp      w2, #1
L0065  add      w8, w8, #1
L0066  stp      wzr, w8, [x19, #0x18]
L0067  b.lt     L0075
L0068  ldr      x0, [x19, #0x10]
L0069  ldp      x19, x30, [sp, #0x20]
L0070  ldp      x21, x20, [sp, #0x10]
L0071  mov      w1, wzr
L0072  mov      x3, xzr
L0073  ldp      x23, x22, [sp], #0x30
L0074  b        ext_00059
L0075  ldp      x19, x30, [sp, #0x20]
L0076  ldp      x21, x20, [sp, #0x10]
L0077  ldp      x23, x22, [sp], #0x30
L0078  ret
L0079  bl       ext_00011

; 99081  BuffManger::PauseBuffTime(isPause)
L0000  sub      sp, sp, #0x60
L0001  str      x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x21, ext_00000
L0007  ldrb     w8, [x21, #0xdc7]
L0008  mov      w19, w1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0037
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0x10]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00017
L0018  ldr      x0, [x0, #0x958]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00191
L0021  ldr      x0, [x0, #0xed0]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00017
L0024  ldr      x0, [x0, #0x980]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00191
L0027  ldr      x0, [x0, #0xed8]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00191
L0030  ldr      x0, [x0, #0xee0]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00017
L0033  ldr      x0, [x0, #0x960]
L0034  bl       ext_00002
L0035  mov      w8, #1
L0036  strb     w8, [x21, #0xdc7]
L0037  ldr      x0, [x20, #0x28]
L0038  cbz      x0, L0089
L0039  ldr      w8, [x0, #0x18]
L0040  subs     w21, w8, #1
L0041  b.mi     L0090
L0042  adrp     x24, ext_00241
L0043  adrp     x25, ext_00191
L0044  adrp     x26, ext_00017
L0045  ldr      x24, [x24, #0x10]
L0046  ldr      x25, [x25, #0xed8]
L0047  ldr      x26, [x26, #0x980]
L0048  mov      x23, xzr
L0049  ldr      x2, [x24]
L0050  mov      w1, w21
L0051  bl       ext_00039
L0052  cbz      x0, L0089
L0053  ldr      x8, [x0, #0x30]
L0054  mov      x22, x0
L0055  cmp      x8, #0
L0056  csel     x23, x23, x8, eq
L0057  cbz      x8, L0085
L0058  cbz      x23, L0089
L0059  ldrb     w1, [x23, #0x14]
L0060  ldr      x2, [x25]
L0061  add      x0, sp, #0x1c
L0062  strh     wzr, [sp, #0x1c]
L0063  bl       ext_00256
L0064  ldrh     w8, [sp, #0x1c]
L0065  tst      w8, #0xff
L0066  b.eq     L0085
L0067  ldr      x2, [x26]
L0068  lsr      w1, w8, #8
L0069  add      x0, sp, #8
L0070  str      xzr, [sp, #8]
L0071  bl       ext_00227
L0072  ldr      x8, [sp, #8]
L0073  lsr      x9, x8, #0x20
L0074  cbnz     x9, L0085
L0075  tst      w8, #0xff
L0076  b.eq     L0085
L0077  tbz      w19, #0, L0081
L0078  mov      x0, x22
L0079  bl       BufferItem::PauseTimer
L0080  b        L0085
L0081  ldrb     w8, [x22, #0xc0]
L0082  cbz      w8, L0085
L0083  mov      x0, x22
L0084  bl       BufferItem::StartDurTimer
L0085  subs     w21, w21, #1
L0086  b.mi     L0090
L0087  ldr      x0, [x20, #0x28]
L0088  cbnz     x0, L0049
L0089  bl       ext_00011
L0090  ldp      x19, x30, [sp, #0x50]
L0091  ldp      x21, x20, [sp, #0x40]
L0092  ldp      x23, x22, [sp, #0x30]
L0093  ldp      x25, x24, [sp, #0x20]
L0094  ldr      x26, [sp, #0x10]
L0095  add      sp, sp, #0x60
L0096  ret

; 99082  BuffManger::RemoveOtherBuffFunc(myBuffId, buffFuncType)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xdc8]
L0005  mov      w19, w2
L0006  mov      w20, w1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0x10]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x22, #0xdc8]
L0017  ldr      x0, [x21, #0x28]
L0018  cbz      x0, L0044
L0019  ldr      w8, [x0, #0x18]
L0020  subs     w22, w8, #1
L0021  b.mi     L0045
L0022  adrp     x23, ext_00241
L0023  ldr      x23, [x23, #0x10]
L0024  ldr      x2, [x23]
L0025  mov      w1, w22
L0026  bl       ext_00039
L0027  cbz      x0, L0044
L0028  ldr      w1, [x0, #0x14]
L0029  cmp      w1, w20
L0030  b.eq     L0040
L0031  ldr      x8, [x0, #0x38]
L0032  cbz      x8, L0044
L0033  ldr      x8, [x8, #0x40]
L0034  cbz      x8, L0044
L0035  ldr      w8, [x8, #0x10]
L0036  cmp      w8, w19
L0037  b.ne     L0040
L0038  mov      x0, x21
L0039  bl       BuffManger::RmvBuff
L0040  subs     w22, w22, #1
L0041  b.mi     L0045
L0042  ldr      x0, [x21, #0x28]
L0043  cbnz     x0, L0024
L0044  bl       ext_00011
L0045  ldp      x19, x30, [sp, #0x20]
L0046  ldp      x21, x20, [sp, #0x10]
L0047  ldp      x23, x22, [sp], #0x30
L0048  ret

; 99083  BuffManger::IsBuffStateSet(stateId)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x48]
L0002  cbz      x8, L0010
L0003  ldr      w9, [x8, #0x18]
L0004  cmp      w9, w1
L0005  b.ls     L0011
L0006  add      x8, x8, w1, sxtw
L0007  ldrb     w0, [x8, #0x20]
L0008  ldr      x30, [sp], #0x10
L0009  ret
L0010  bl       ext_00011
L0011  bl       ext_00012

; 99084  BuffManger::IsBuffStateSet(stateId)
L0000  b        BuffManger::IsBuffStateSet

; 99085  BuffManger::AddBuff(buffId, caster, fromSkillId, stackNum, stackAddNum, deathCanAdd)
L0000  sub      sp, sp, #0xa0
L0001  stp      x28, x27, [sp, #0x40]
L0002  stp      x26, x25, [sp, #0x50]
L0003  stp      x24, x23, [sp, #0x60]
L0004  stp      x22, x21, [sp, #0x70]
L0005  stp      x20, x19, [sp, #0x80]
L0006  stp      x29, x30, [sp, #0x90]
L0007  adrp     x21, ext_00000
L0008  ldrb     w8, [x21, #0xdc9]
L0009  mov      w25, w6
L0010  mov      w26, w5
L0011  mov      w22, w4
L0012  mov      w23, w3
L0013  mov      x24, x2
L0014  mov      w19, w1
L0015  mov      x20, x0
L0016  tbnz     w8, #0, L0052
L0017  adrp     x0, ext_00184
L0018  ldr      x0, [x0, #0xf88]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00184
L0021  ldr      x0, [x0, #0xf90]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00023
L0024  ldr      x0, [x0, #0xe98]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00184
L0027  ldr      x0, [x0, #0xf98]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00184
L0030  ldr      x0, [x0, #0xfa0]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00001
L0033  ldr      x0, [x0, #0x698]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00184
L0036  ldr      x0, [x0, #0x9a0]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00184
L0039  ldr      x0, [x0, #0xfa8]
L0040  bl       ext_00002
L0041  adrp     x0, ext_00184
L0042  ldr      x0, [x0, #0xfb0]
L0043  bl       ext_00002
L0044  adrp     x0, ext_00137
L0045  ldr      x0, [x0, #0x6c8]
L0046  bl       ext_00002
L0047  adrp     x0, ext_00137
L0048  ldr      x0, [x0, #0x6d0]
L0049  bl       ext_00002
L0050  mov      w8, #1
L0051  strb     w8, [x21, #0xdc9]
L0052  str      wzr, [sp, #0x3c]
L0053  stp      xzr, xzr, [sp, #0x28]
L0054  str      wzr, [sp, #0x24]
L0055  strb     wzr, [sp, #0x20]
L0056  cbz      w19, L0329
L0057  ldr      x21, [x20, #0x10]
L0058  cbz      x21, L0502
L0059  mov      x0, x21
L0060  mov      x1, xzr
L0061  bl       ActorEntity::get_IsDied
L0062  tbz      w0, #0, L0064
L0063  tbz      w25, #0, L0329
L0064  adrp     x8, ext_00184
L0065  ldr      x8, [x8, #0x9a0]
L0066  ldr      x0, [x8]
L0067  bl       ext_00030
L0068  cbz      x0, L0502
L0069  mov      w1, w19
L0070  mov      x2, xzr
L0071  bl       BuffConfigMgr::GetBuffConfig
L0072  cbz      x0, L0330
L0073  str      wzr, [sp, #0x3c]
L0074  ldr      x8, [x0, #0x10]
L0075  mov      x25, x0
L0076  cbz      x8, L0502
L0077  ldr      x8, [x8, #0x28]
L0078  cbz      x8, L0502
L0079  ldr      x0, [x20, #0x88]
L0080  cbz      x0, L0502
L0081  adrp     x28, ext_00023
L0082  ldr      x28, [x28, #0xe98]
L0083  ldrh     w1, [x8, #0x10]
L0084  add      x2, sp, #0x3c
L0085  ldr      x3, [x28]
L0086  bl       ext_00257
L0087  ldr      w8, [sp, #0x3c]
L0088  cmp      w8, #1
L0089  b.lt     L0091
L0090  tbnz     w0, #0, L0329
L0091  ldr      x0, [x20, #0x90]
L0092  cbz      x0, L0502
L0093  adrp     x8, ext_00184
L0094  ldr      x8, [x8, #0xf98]
L0095  ldr      x27, [x25, #0x18]
L0096  ldr      x1, [x8]
L0097  bl       ext_00260
L0098  cbz      x27, L0125
L0099  cmp      w0, #1
L0100  b.lt     L0125
L0101  ldr      w8, [x27, #0x18]
L0102  cmp      w8, #1
L0103  b.lt     L0125
L0104  ldr      x0, [x25, #0x18]
L0105  cbz      x0, L0502
L0106  adrp     x8, ext_00137
L0107  ldr      x8, [x8, #0x6d0]
L0108  ldr      x27, [x20, #0x90]
L0109  mov      w1, wzr
L0110  ldr      x2, [x8]
L0111  bl       ext_00039
L0112  cbz      x0, L0502
L0113  ldr      x8, [x0, #0x40]
L0114  cbz      x8, L0502
L0115  cbz      x27, L0502
L0116  ldr      w1, [x8, #0x10]
L0117  ldr      x3, [x28]
L0118  add      x2, sp, #0x24
L0119  mov      x0, x27
L0120  bl       ext_00257
L0121  ldr      w8, [sp, #0x24]
L0122  cmp      w8, #1
L0123  b.lt     L0125
L0124  tbnz     w0, #0, L0329
L0125  ldr      x27, [x25, #0x10]
L0126  cbz      x27, L0502
L0127  ldrb     w8, [x27, #0x16]
L0128  cmp      w8, #2
L0129  b.ne     L0132
L0130  ldrb     w8, [x20, #0x85]
L0131  cbnz     w8, L0329
L0132  mov      x0, x20
L0133  mov      x1, x27
L0134  bl       BuffManger::CheckAddControlBuff
L0135  tbz      w0, #0, L0329
L0136  ldr      x0, [x20, #0x20]
L0137  cbz      x0, L0502
L0138  adrp     x8, ext_00184
L0139  ldr      x8, [x8, #0xf90]
L0140  add      x2, sp, #0x30
L0141  mov      w1, w19
L0142  ldr      x3, [x8]
L0143  bl       ext_00013
L0144  tbz      w0, #0, L0209
L0145  ldr      x0, [sp, #0x30]
L0146  cbz      x0, L0502
L0147  ldr      x8, [x0, #0x30]
L0148  cbz      x8, L0502
L0149  ldrb     w9, [x8, #0x15]
L0150  cmp      w9, #1
L0151  b.eq     L0329
L0152  ldrb     w9, [x8, #0x38]
L0153  cmp      w9, #2
L0154  b.ne     L0171
L0155  ldr      w25, [x8, #0x3c]
L0156  mov      x0, x20
L0157  mov      w1, w19
L0158  bl       BuffManger::GetBuffParamValue
L0159  cmp      w22, #0
L0160  mov      w8, w22
L0161  b.gt     L0166
L0162  ldr      x8, [sp, #0x30]
L0163  cbz      x8, L0502
L0164  ldr      w8, [x8, #0x10]
L0165  add      w8, w8, #1
L0166  add      w9, w0, w25
L0167  cmp      w9, w8
L0168  b.le     L0298
L0169  ldr      x0, [sp, #0x30]
L0170  cbz      x0, L0502
L0171  ldr      w25, [x0, #0x10]
L0172  add      x1, sp, #0x20
L0173  mov      w2, w22
L0174  mov      x3, x24
L0175  mov      w4, w23
L0176  mov      w5, w26
L0177  bl       BufferItem::ReplaceAdd
L0178  ldrb     w8, [sp, #0x20]
L0179  cbz      w8, L0182
L0180  mov      x0, x20
L0181  bl       BuffManger::RefreshBuffAttr
L0182  mov      x0, x20
L0183  bl       BuffManger::UpdateBuffGlobalAttr
L0184  ldr      x0, [x20, #0x10]
L0185  mov      w1, w19
L0186  mov      x2, xzr
L0187  bl       ActorEntityEventHelper::SendActorBuffStackNumChangeEvent
L0188  ldr      x8, [sp, #0x30]
L0189  cbz      x8, L0502
L0190  ldr      w8, [x8, #0x10]
L0191  sub      w22, w8, w25
L0192  cmp      w22, #1
L0193  b.lt     L0207
L0194  mov      x0, x20
L0195  mov      x1, xzr
L0196  bl       ActorEntityCmpt::get_Context
L0197  cbz      x0, L0502
L0198  ldr      x8, [x0, #0x78]
L0199  cbz      x8, L0502
L0200  ldr      x0, [x8, #0x58]
L0201  cbz      x0, L0502
L0202  mov      x1, x21
L0203  mov      w2, w19
L0204  mov      w3, w22
L0205  mov      x4, xzr
L0206  bl       BattleGlobalEvent::TriggerBuffStackAddEvent
L0207  mov      w0, #1
L0208  b        L0330
L0209  adrp     x29, ext_00001
L0210  ldr      x29, [x29, #0x698]
L0211  ldr      x0, [x29]
L0212  ldr      w8, [x0, #0xe0]
L0213  cbnz     w8, L0216
L0214  bl       ext_00016
L0215  ldr      x0, [x29]
L0216  ldr      x8, [x27, #0x28]
L0217  cbz      x8, L0502
L0218  ldrh     w28, [x8, #0x10]
L0219  ldr      x8, [x0, #0xb8]
L0220  cmp      w28, #0xb
L0221  add      x9, x8, #0x30
L0222  b.hi     L0233
L0223  mov      w10, #1
L0224  lsl      w10, w10, w28
L0225  mov      w11, #0x9a6
L0226  tst      w10, w11
L0227  b.eq     L0233
L0228  ldr      x9, [x21, #0x188]
L0229  cbz      x9, L0502
L0230  ldr      x9, [x9, #0x28]
L0231  cbz      x9, L0502
L0232  add      x9, x9, #0x1b8
L0233  ldr      w10, [x0, #0xe0]
L0234  ldr      x26, [x9]
L0235  cbnz     w10, L0239
L0236  bl       ext_00016
L0237  ldr      x8, [x29]
L0238  ldr      x8, [x8, #0xb8]
L0239  ldr      x1, [x8, #0x18]
L0240  mov      x0, x26
L0241  mov      x2, xzr
L0242  bl       FP::op_GreaterThanOrEqual
L0243  tbnz     w0, #0, L0329
L0244  cmp      w28, #1
L0245  b.ne     L0253
L0246  ldr      x0, [x29]
L0247  ldr      w8, [x0, #0xe0]
L0248  cbnz     w8, L0251
L0249  bl       ext_00016
L0250  ldr      x0, [x29]
L0251  ldr      x8, [x0, #0xb8]
L0252  ldr      x26, [x8, #0x30]
L0253  mov      x0, x20
L0254  mov      w1, w19
L0255  mov      x2, x27
L0256  bl       BuffManger::CheckBuffMutualExclusivity
L0257  tbz      w0, #0, L0329
L0258  adrp     x8, ext_00184
L0259  ldr      x8, [x8, #0xfa8]
L0260  ldr      x0, [x8]
L0261  bl       ext_00030
L0262  cbz      x0, L0502
L0263  adrp     x8, ext_00184
L0264  ldr      x8, [x8, #0xfa0]
L0265  ldr      x1, [x8]
L0266  bl       ext_00058
L0267  str      x0, [sp, #0x30]
L0268  adrp     x28, ext_00184
L0269  mov      x2, x0
L0270  ldr      x0, [x20, #0x20]
L0271  ldr      x28, [x28, #0xf90]
L0272  cbz      x0, L0502
L0273  adrp     x8, ext_00184
L0274  ldr      x8, [x8, #0xf88]
L0275  mov      w1, w19
L0276  ldr      x3, [x8]
L0277  bl       ext_00090
L0278  ldr      x0, [x20, #0x28]
L0279  cbz      x0, L0502
L0280  adrp     x9, ext_00184
L0281  ldr      x9, [x9, #0xfb0]
L0282  ldr      w10, [x0, #0x1c]
L0283  ldr      x1, [sp, #0x30]
L0284  ldr      x8, [x0, #0x10]
L0285  ldr      x9, [x9]
L0286  add      w10, w10, #1
L0287  str      w10, [x0, #0x1c]
L0288  cbz      x8, L0502
L0289  ldrsw    x10, [x0, #0x18]
L0290  ldr      w11, [x8, #0x18]
L0291  cmp      w10, w11
L0292  b.hs     L0302
L0293  add      w9, w10, #1
L0294  add      x8, x8, x10, lsl #3
L0295  str      w9, [x0, #0x18]
L0296  str      x1, [x8, #0x20]
L0297  b        L0306
L0298  mov      x0, x20
L0299  mov      w1, w19
L0300  bl       BuffManger::RmvBuff
L0301  b        L0329
L0302  ldr      x8, [x9, #0x20]
L0303  ldr      x8, [x8, #0xc0]
L0304  ldr      x2, [x8, #0x70]
L0305  bl       ext_00075
L0306  ldr      x0, [sp, #0x30]
L0307  cbz      x0, L0502
L0308  mov      x1, x21
L0309  mov      x2, x24
L0310  mov      x3, x20
L0311  mov      w4, w19
L0312  mov      w5, w23
L0313  mov      x6, x25
L0314  mov      w7, w22
L0315  strb     wzr, [sp, #8]
L0316  str      x26, [sp]
L0317  bl       BufferItem::Create
L0318  str      xzr, [sp, #0x28]
L0319  ldr      x0, [x20, #0x20]
L0320  cbz      x0, L0502
L0321  ldr      x3, [x28]
L0322  add      x2, sp, #0x28
L0323  mov      w1, w19
L0324  bl       ext_00013
L0325  tbz      w0, #0, L0329
L0326  ldp      x8, x1, [sp, #0x28]
L0327  cmp      x8, x1
L0328  b.eq     L0338
L0329  mov      w0, wzr
L0330  ldp      x29, x30, [sp, #0x90]
L0331  ldp      x20, x19, [sp, #0x80]
L0332  ldp      x22, x21, [sp, #0x70]
L0333  ldp      x24, x23, [sp, #0x60]
L0334  ldp      x26, x25, [sp, #0x50]
L0335  ldp      x28, x27, [sp, #0x40]
L0336  add      sp, sp, #0xa0
L0337  ret
L0338  mov      x0, x20
L0339  bl       BuffManger::AddBuffMutualExclusivity
L0340  mov      x0, x20
L0341  mov      w1, w19
L0342  mov      x2, x27
L0343  bl       BuffManger::TryAddBuffMaxNumHolder
L0344  mov      x0, x20
L0345  bl       BuffManger::RefreshBuffAttr
L0346  mov      x0, x20
L0347  bl       BuffManger::UpdateBuffGlobalAttr
L0348  mov      x0, x20
L0349  bl       BuffManger::UpdateBuffState
L0350  ldr      x1, [sp, #0x30]
L0351  mov      x0, x21
L0352  mov      x2, xzr
L0353  bl       ActorEntityEventHelper::SendActorBuffAdd
L0354  ldr      x8, [x20, #0x68]
L0355  cbz      x8, L0502
L0356  ldr      x8, [x8, #0x10]
L0357  cbz      x8, L0363
L0358  ldr      x1, [sp, #0x30]
L0359  ldr      x0, [x8, #0x40]
L0360  ldr      x9, [x8, #0x18]
L0361  ldr      x2, [x8, #0x28]
L0362  blr      x9
L0363  mov      x0, x21
L0364  mov      w1, w19
L0365  mov      x2, xzr
L0366  bl       ActorEntityEventHelper::SendActorBuffStackNumChangeEvent
L0367  ldr      x8, [sp, #0x30]
L0368  cbz      x8, L0502
L0369  ldr      w8, [x8, #0x10]
L0370  cmp      w8, #1
L0371  b.lt     L0207
L0372  mov      x0, x20
L0373  mov      x1, xzr
L0374  bl       ActorEntityCmpt::get_Context
L0375  cbz      x0, L0502
L0376  ldr      x9, [x0, #0x78]
L0377  cbz      x9, L0502
L0378  ldr      x8, [sp, #0x30]
L0379  cbz      x8, L0502
L0380  ldr      x0, [x9, #0x58]
L0381  cbz      x0, L0502
L0382  ldr      w3, [x8, #0x10]
L0383  mov      x1, x21
L0384  mov      w2, w19
L0385  b        L0205
L0386  cmp      w1, #1
L0387  mov      x22, x0
L0388  b.ne     L0517
L0389  mov      x0, x22
L0390  bl       ext_00129
L0391  mov      x22, x0
L0392  adrp     x0, ext_00018
L0393  ldr      x0, [x0, #0xe00]
L0394  bl       ext_00025
L0395  ldr      x8, [x22]
L0396  ldr      x1, [x8]
L0397  bl       ext_00261
L0398  tbz      w0, #0, L0507
L0399  ldr      x22, [x22]
L0400  bl       ext_00130
L0401  str      w19, [sp, #0x1c]
L0402  adrp     x0, ext_00018
L0403  ldr      x0, [x0, #0xbf0]
L0404  bl       ext_00025
L0405  add      x1, sp, #0x1c
L0406  bl       ext_00040
L0407  mov      x23, x0
L0408  adrp     x0, ext_00184
L0409  ldr      x0, [x0, #0xfb8]
L0410  bl       ext_00025
L0411  mov      x1, x23
L0412  mov      x2, xzr
L0413  bl       ext_00041
L0414  cbz      x22, L0502
L0415  ldr      x8, [x22]
L0416  mov      x23, x0
L0417  mov      x0, x22
L0418  ldp      x9, x1, [x8, #0x168]
L0419  blr      x9
L0420  adrp     x24, ext_00000
L0421  ldrb     w8, [x24, #0x6ec]
L0422  mov      x22, x0
L0423  cbnz     w8, L0429
L0424  adrp     x0, ext_00001
L0425  ldr      x0, [x0, #0xa00]
L0426  bl       ext_00002
L0427  mov      w8, #1
L0428  strb     w8, [x24, #0x6ec]
L0429  adrp     x8, ext_00001
L0430  ldr      x8, [x8, #0xa00]
L0431  ldr      x8, [x8]
L0432  ldr      x8, [x8, #0xb8]
L0433  ldr      x24, [x8]
L0434  cbz      x24, L0502
L0435  adrp     x0, ext_00001
L0436  ldr      x0, [x0, #0x9d0]
L0437  bl       ext_00025
L0438  ldr      x8, [x24]
L0439  mov      x1, x0
L0440  ldrh     w9, [x8, #0x12e]
L0441  cbz      x9, L0450
L0442  ldr      x10, [x8, #0xb0]
L0443  add      x10, x10, #8
L0444  ldur     x11, [x10, #-8]
L0445  cmp      x11, x1
L0446  b.eq     L0454
L0447  subs     x9, x9, #1
L0448  add      x10, x10, #0x10
L0449  b.ne     L0444
L0450  mov      w2, #5
L0451  mov      x0, x24
L0452  bl       ext_00042
L0453  b        L0458
L0454  ldr      w9, [x10]
L0455  add      w9, w9, #5
L0456  add      x8, x8, w9, sxtw #4
L0457  add      x0, x8, #0x138
L0458  ldp      x8, x3, [x0]
L0459  mov      x0, x24
L0460  mov      x1, x23
L0461  mov      x2, x22
L0462  blr      x8
L0463  adrp     x0, ext_00018
L0464  ldr      x0, [x0, #0xb58]
L0465  bl       ext_00025
L0466  mov      w1, #2
L0467  bl       ext_00007
L0468  cbz      x0, L0502
L0469  mov      x24, x0
L0470  cbz      x23, L0476
L0471  ldr      x8, [x24]
L0472  mov      x0, x23
L0473  ldr      x1, [x8, #0x40]
L0474  bl       ext_00019
L0475  cbz      x0, L0504
L0476  ldr      w8, [x24, #0x18]
L0477  cbz      w8, L0503
L0478  str      x23, [x24, #0x20]
L0479  cbz      x22, L0486
L0480  ldr      x8, [x24]
L0481  mov      x0, x22
L0482  ldr      x1, [x8, #0x40]
L0483  bl       ext_00019
L0484  cbz      x0, L0504
L0485  ldr      w8, [x24, #0x18]
L0486  cmp      w8, #1
L0487  b.ls     L0503
L0488  str      x22, [x24, #0x28]
L0489  adrp     x0, ext_00023
L0490  ldr      x0, [x0, #0x498]
L0491  bl       ext_00025
L0492  ldr      w8, [x0, #0xe0]
L0493  cbnz     w8, L0495
L0494  bl       ext_00016
L0495  adrp     x0, ext_00191
L0496  ldr      x0, [x0, #0xa30]
L0497  bl       ext_00025
L0498  mov      x1, x24
L0499  mov      x2, xzr
L0500  bl       ext_00262
L0501  b        L0363
L0502  bl       ext_00011
L0503  bl       ext_00012
L0504  bl       ext_00020
L0505  mov      x1, xzr
L0506  bl       ext_00021
L0507  mov      w0, #8
L0508  bl       ext_00263
L0509  ldr      x8, [x22]
L0510  str      x8, [x0]
L0511  adrp     x1, ext_00174
L0512  add      x1, x1, #8
L0513  mov      x2, xzr
L0514  bl       ext_00264
L0515  mov      x22, x0
L0516  bl       ext_00130
L0517  mov      x0, x22
L0518  bl       ext_00132
L0519  bl       ext_00133

; 99086  BuffManger::AddBuffLeftTime(buffType, addTime)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xdca]
L0005  mov      x19, x2
L0006  mov      w22, w1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0x10]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x21, #0xdca]
L0017  ldr      x0, [x20, #0x28]
L0018  cbz      x0, L0044
L0019  adrp     x23, ext_00241
L0020  ldr      x23, [x23, #0x10]
L0021  mov      w21, wzr
L0022  sxtw     x22, w22
L0023  ldr      w8, [x0, #0x18]
L0024  cmp      w21, w8
L0025  b.ge     L0045
L0026  ldr      x2, [x23]
L0027  mov      w1, w21
L0028  bl       ext_00039
L0029  cbz      x0, L0044
L0030  ldr      w8, [x0, #0x40]
L0031  cmp      x8, x22
L0032  b.ne     L0041
L0033  ldr      x0, [x20, #0x28]
L0034  cbz      x0, L0044
L0035  ldr      x2, [x23]
L0036  mov      w1, w21
L0037  bl       ext_00039
L0038  cbz      x0, L0044
L0039  mov      x1, x19
L0040  bl       BufferItem::AddDurTime
L0041  ldr      x0, [x20, #0x28]
L0042  add      w21, w21, #1
L0043  cbnz     x0, L0023
L0044  bl       ext_00011
L0045  ldp      x19, x30, [sp, #0x20]
L0046  ldp      x21, x20, [sp, #0x10]
L0047  ldp      x23, x22, [sp], #0x30
L0048  ret

; 99087  BuffManger::RmvBuffStack(buffID)
L0000  cmp      w1, #1
L0001  b.lt     L0004
L0002  mov      w2, #1
L0003  b        BuffManger::RmvBuffStack
L0004  ret

; 99088  BuffManger::RmvBuffStack(buffID, removeCount)
L0000  sub      sp, sp, #0x40
L0001  str      x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0xdcb]
L0006  mov      w20, w2
L0007  mov      w21, w1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0033
L0010  adrp     x0, ext_00184
L0011  ldr      x0, [x0, #0xf90]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00017
L0014  ldr      x0, [x0, #0x958]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0xed0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00017
L0020  ldr      x0, [x0, #0x980]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00191
L0023  ldr      x0, [x0, #0xed8]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00191
L0026  ldr      x0, [x0, #0xee0]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00017
L0029  ldr      x0, [x0, #0x960]
L0030  bl       ext_00002
L0031  mov      w8, #1
L0032  strb     w8, [x22, #0xdcb]
L0033  str      xzr, [sp, #0x18]
L0034  ldr      x0, [x19, #0x20]
L0035  cbz      x0, L0100
L0036  adrp     x8, ext_00184
L0037  ldr      x8, [x8, #0xf90]
L0038  add      x2, sp, #0x18
L0039  mov      w1, w21
L0040  ldr      x3, [x8]
L0041  bl       ext_00013
L0042  tbz      w0, #0, L0095
L0043  ldr      x8, [sp, #0x18]
L0044  cbz      x8, L0100
L0045  ldr      w1, [x8, #0x10]
L0046  subs     w2, w1, w20
L0047  b.le     L0092
L0048  cbz      w20, L0057
L0049  ldr      x0, [x8, #0x98]
L0050  str      w2, [x8, #0x10]
L0051  cbz      x0, L0057
L0052  ldr      x8, [x0]
L0053  ldp      x9, x3, [x8, #0x1b8]
L0054  blr      x9
L0055  ldr      x8, [sp, #0x18]
L0056  cbz      x8, L0100
L0057  ldr      x8, [x8, #0x30]
L0058  cbz      x8, L0086
L0059  adrp     x9, ext_00191
L0060  ldr      x9, [x9, #0xed8]
L0061  ldrb     w1, [x8, #0x15]
L0062  add      x0, sp, #8
L0063  strh     wzr, [sp, #8]
L0064  ldr      x2, [x9]
L0065  bl       ext_00256
L0066  ldrh     w8, [sp, #8]
L0067  tst      w8, #0xff
L0068  b.eq     L0086
L0069  adrp     x9, ext_00017
L0070  ldr      x9, [x9, #0x980]
L0071  lsr      w1, w8, #8
L0072  add      x0, sp, #8
L0073  str      xzr, [sp, #8]
L0074  ldr      x2, [x9]
L0075  bl       ext_00227
L0076  ldr      x8, [sp, #8]
L0077  lsr      x9, x8, #0x20
L0078  cmp      x9, #4
L0079  b.ne     L0086
L0080  tst      w8, #0xff
L0081  b.eq     L0086
L0082  ldr      x0, [sp, #0x18]
L0083  cbz      x0, L0100
L0084  mov      w1, w20
L0085  bl       BufferItem::RemoveCoexistBufferItem
L0086  ldr      x0, [sp, #0x18]
L0087  cbz      x0, L0100
L0088  bl       BufferItem::OnStackChanged
L0089  mov      x0, x19
L0090  bl       BuffManger::RefreshBuffAttr
L0091  b        L0095
L0092  mov      x0, x19
L0093  mov      w1, w21
L0094  bl       BuffManger::RmvBuff
L0095  ldp      x19, x30, [sp, #0x30]
L0096  ldp      x21, x20, [sp, #0x20]
L0097  ldr      x22, [sp, #0x10]
L0098  add      sp, sp, #0x40
L0099  ret
L0100  bl       ext_00011

; 99089  BuffManger::RmvBuff(buffID)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xdcc]
L0006  mov      w19, w1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xf90]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0xdcc]
L0014  str      xzr, [sp, #8]
L0015  ldr      x0, [x20, #0x20]
L0016  cbz      x0, L0174
L0017  adrp     x8, ext_00184
L0018  ldr      x8, [x8, #0xf90]
L0019  add      x2, sp, #8
L0020  mov      w1, w19
L0021  ldr      x3, [x8]
L0022  bl       ext_00013
L0023  tbz      w0, #0, L0048
L0024  ldr      x8, [x20, #0x68]
L0025  cbz      x8, L0174
L0026  ldr      x8, [x8, #0x18]
L0027  cbz      x8, L0035
L0028  ldr      x9, [sp, #8]
L0029  cbz      x9, L0053
L0030  ldr      w1, [x9, #0x14]
L0031  ldr      x0, [x8, #0x40]
L0032  ldr      x9, [x8, #0x18]
L0033  ldr      x2, [x8, #0x28]
L0034  blr      x9
L0035  ldr      x1, [sp, #8]
L0036  mov      x0, x20
L0037  bl       BuffManger::RemoveBuffFromList
L0038  mov      x0, x20
L0039  bl       BuffManger::RefreshBuffAttr
L0040  mov      x0, x20
L0041  bl       BuffManger::UpdateBuffGlobalAttr
L0042  mov      x0, x20
L0043  bl       BuffManger::UpdateBuffState
L0044  ldr      x0, [x20, #0x10]
L0045  mov      w1, w19
L0046  mov      x2, xzr
L0047  bl       ActorEntityEventHelper::SendActorBuffRmv
L0048  ldp      x19, x30, [sp, #0x30]
L0049  ldp      x21, x20, [sp, #0x20]
L0050  ldp      x23, x22, [sp, #0x10]
L0051  add      sp, sp, #0x40
L0052  ret
L0053  bl       ext_00011
L0054  b        L0055
L0055  mov      x21, x0
L0056  cmp      w1, #1
L0057  b.ne     L0189
L0058  mov      x0, x21
L0059  bl       ext_00129
L0060  mov      x21, x0
L0061  adrp     x0, ext_00018
L0062  ldr      x0, [x0, #0xe00]
L0063  bl       ext_00025
L0064  ldr      x8, [x21]
L0065  ldr      x1, [x8]
L0066  bl       ext_00261
L0067  tbz      w0, #0, L0179
L0068  ldr      x21, [x21]
L0069  bl       ext_00130
L0070  ldr      x8, [sp, #8]
L0071  cbz      x8, L0174
L0072  ldr      w8, [x8, #0x14]
L0073  adrp     x0, ext_00018
L0074  str      w8, [sp, #4]
L0075  ldr      x0, [x0, #0xbf0]
L0076  bl       ext_00025
L0077  add      x1, sp, #4
L0078  bl       ext_00040
L0079  mov      x22, x0
L0080  adrp     x0, ext_00184
L0081  ldr      x0, [x0, #0xfc0]
L0082  bl       ext_00025
L0083  mov      x1, x22
L0084  mov      x2, xzr
L0085  bl       ext_00041
L0086  cbz      x21, L0174
L0087  ldr      x8, [x21]
L0088  mov      x22, x0
L0089  mov      x0, x21
L0090  ldp      x9, x1, [x8, #0x168]
L0091  blr      x9
L0092  adrp     x23, ext_00000
L0093  ldrb     w8, [x23, #0x6ec]
L0094  mov      x21, x0
L0095  cbnz     w8, L0101
L0096  adrp     x0, ext_00001
L0097  ldr      x0, [x0, #0xa00]
L0098  bl       ext_00002
L0099  mov      w8, #1
L0100  strb     w8, [x23, #0x6ec]
L0101  adrp     x8, ext_00001
L0102  ldr      x8, [x8, #0xa00]
L0103  ldr      x8, [x8]
L0104  ldr      x8, [x8, #0xb8]
L0105  ldr      x23, [x8]
L0106  cbz      x23, L0174
L0107  adrp     x0, ext_00001
L0108  ldr      x0, [x0, #0x9d0]
L0109  bl       ext_00025
L0110  ldr      x8, [x23]
L0111  mov      x1, x0
L0112  ldrh     w9, [x8, #0x12e]
L0113  cbz      x9, L0122
L0114  ldr      x10, [x8, #0xb0]
L0115  add      x10, x10, #8
L0116  ldur     x11, [x10, #-8]
L0117  cmp      x11, x1
L0118  b.eq     L0126
L0119  subs     x9, x9, #1
L0120  add      x10, x10, #0x10
L0121  b.ne     L0116
L0122  mov      w2, #5
L0123  mov      x0, x23
L0124  bl       ext_00042
L0125  b        L0130
L0126  ldr      w9, [x10]
L0127  add      w9, w9, #5
L0128  add      x8, x8, w9, sxtw #4
L0129  add      x0, x8, #0x138
L0130  ldp      x8, x3, [x0]
L0131  mov      x0, x23
L0132  mov      x1, x22
L0133  mov      x2, x21
L0134  blr      x8
L0135  adrp     x0, ext_00018
L0136  ldr      x0, [x0, #0xb58]
L0137  bl       ext_00025
L0138  mov      w1, #2
L0139  bl       ext_00007
L0140  cbz      x0, L0174
L0141  mov      x23, x0
L0142  cbz      x22, L0148
L0143  ldr      x8, [x23]
L0144  mov      x0, x22
L0145  ldr      x1, [x8, #0x40]
L0146  bl       ext_00019
L0147  cbz      x0, L0176
L0148  ldr      w8, [x23, #0x18]
L0149  cbz      w8, L0175
L0150  str      x22, [x23, #0x20]
L0151  cbz      x21, L0158
L0152  ldr      x8, [x23]
L0153  mov      x0, x21
L0154  ldr      x1, [x8, #0x40]
L0155  bl       ext_00019
L0156  cbz      x0, L0176
L0157  ldr      w8, [x23, #0x18]
L0158  cmp      w8, #1
L0159  b.ls     L0175
L0160  str      x21, [x23, #0x28]
L0161  adrp     x0, ext_00023
L0162  ldr      x0, [x0, #0x498]
L0163  bl       ext_00025
L0164  ldr      w8, [x0, #0xe0]
L0165  cbnz     w8, L0167
L0166  bl       ext_00016
L0167  adrp     x0, ext_00191
L0168  ldr      x0, [x0, #0xa30]
L0169  bl       ext_00025
L0170  mov      x1, x23
L0171  mov      x2, xzr
L0172  bl       ext_00262
L0173  b        L0035
L0174  bl       ext_00011
L0175  bl       ext_00012
L0176  bl       ext_00020
L0177  mov      x1, xzr
L0178  bl       ext_00021
L0179  mov      w0, #8
L0180  bl       ext_00263
L0181  ldr      x8, [x21]
L0182  str      x8, [x0]
L0183  adrp     x1, ext_00174
L0184  add      x1, x1, #8
L0185  mov      x2, xzr
L0186  bl       ext_00264
L0187  mov      x21, x0
L0188  bl       ext_00130
L0189  mov      x0, x21
L0190  bl       ext_00132
L0191  bl       ext_00133

; 99090  BuffManger::GetBuffFlagCount(flagId)
L0000  sub      sp, sp, #0x50
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_00000
L0006  ldrb     w8, [x21, #0xdcd]
L0007  mov      w19, w1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0036
L0010  adrp     x0, ext_00241
L0011  ldr      x0, [x0, #8]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0x10]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00017
L0017  ldr      x0, [x0, #0x958]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00191
L0020  ldr      x0, [x0, #0xed0]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00017
L0023  ldr      x0, [x0, #0x980]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00191
L0026  ldr      x0, [x0, #0xed8]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00191
L0029  ldr      x0, [x0, #0xee0]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00017
L0032  ldr      x0, [x0, #0x960]
L0033  bl       ext_00002
L0034  mov      w8, #1
L0035  strb     w8, [x21, #0xdcd]
L0036  ldr      x0, [x20, #0x28]
L0037  cbz      x0, L0081
L0038  adrp     x23, ext_00241
L0039  adrp     x24, ext_00191
L0040  adrp     x25, ext_00017
L0041  ldr      x23, [x23, #0x10]
L0042  ldr      x24, [x24, #0xed8]
L0043  ldr      x25, [x25, #0x980]
L0044  mov      w21, wzr
L0045  mov      w22, wzr
L0046  ldr      w8, [x0, #0x18]
L0047  cmp      w22, w8
L0048  b.ge     L0082
L0049  ldr      x2, [x23]
L0050  mov      w1, w22
L0051  bl       ext_00039
L0052  cbz      x0, L0070
L0053  ldr      x8, [x0, #0x30]
L0054  cbz      x8, L0081
L0055  ldrb     w1, [x8, #0x16]
L0056  ldr      x2, [x24]
L0057  add      x0, sp, #0xc
L0058  strh     wzr, [sp, #0xc]
L0059  bl       ext_00256
L0060  ldrh     w8, [sp, #0xc]
L0061  tst      w8, #0xff
L0062  b.eq     L0070
L0063  ldr      x2, [x25]
L0064  lsr      w1, w8, #8
L0065  mov      x0, sp
L0066  str      xzr, [sp]
L0067  bl       ext_00227
L0068  ldr      x8, [sp]
L0069  b        L0071
L0070  mov      x8, xzr
L0071  lsr      x9, x8, #0x20
L0072  tst      w8, #0xff
L0073  ldr      x0, [x20, #0x28]
L0074  cset     w8, ne
L0075  cmp      w9, w19
L0076  cset     w9, eq
L0077  and      w8, w8, w9
L0078  add      w21, w21, w8
L0079  add      w22, w22, #1
L0080  cbnz     x0, L0046
L0081  bl       ext_00011
L0082  mov      w0, w21
L0083  ldp      x19, x30, [sp, #0x40]
L0084  ldp      x21, x20, [sp, #0x30]
L0085  ldp      x23, x22, [sp, #0x20]
L0086  ldp      x25, x24, [sp, #0x10]
L0087  add      sp, sp, #0x50
L0088  ret

; 99091  BuffManger::GetBuffStackCount(buffId)
L0000  str      x30, [sp, #-0x10]!
L0001  cmp      w1, #1
L0002  b.lt     L0007
L0003  bl       BuffManger::GetBuffItem
L0004  cbz      x0, L0008
L0005  ldr      w0, [x0, #0x10]
L0006  b        L0008
L0007  mov      w0, wzr
L0008  ldr      x30, [sp], #0x10
L0009  ret

; 99092  BuffManger::GetStackMaxNum(buffId)
L0000  str      x30, [sp, #-0x10]!
L0001  bl       BuffManger::GetBuffItem
L0002  cbz      x0, L0005
L0003  ldr      x30, [sp], #0x10
L0004  b        BufferItem::get_StackMaxNum
L0005  ldr      x30, [sp], #0x10
L0006  ret

; 99093  BuffManger::GetBuffRemainTime(buffId)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xdce]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xdce]
L0012  mov      x0, x20
L0013  mov      w1, w19
L0014  bl       BuffManger::GetBuffItem
L0015  cbz      x0, L0019
L0016  ldp      x19, x30, [sp, #0x10]
L0017  ldp      x21, x20, [sp], #0x20
L0018  b        BufferItem::GetRemainTime
L0019  adrp     x8, ext_00001
L0020  ldr      x8, [x8, #0x698]
L0021  ldr      x0, [x8]
L0022  ldr      w8, [x0, #0xe0]
L0023  cbnz     w8, L0025
L0024  bl       ext_00016
L0025  ldp      x19, x30, [sp, #0x10]
L0026  mov      w0, wzr
L0027  mov      x1, xzr
L0028  ldp      x21, x20, [sp], #0x20
L0029  b        FP::op_Implicit

; 99094  BuffManger::GetBuffDurationTime(buffId)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xdcf]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xdcf]
L0012  mov      x0, x20
L0013  mov      w1, w19
L0014  bl       BuffManger::GetBuffItem
L0015  cbz      x0, L0020
L0016  ldr      x0, [x0, #0x58]
L0017  ldp      x19, x30, [sp, #0x10]
L0018  ldp      x21, x20, [sp], #0x20
L0019  ret
L0020  adrp     x8, ext_00001
L0021  ldr      x8, [x8, #0x698]
L0022  ldr      x0, [x8]
L0023  ldr      w8, [x0, #0xe0]
L0024  cbnz     w8, L0026
L0025  bl       ext_00016
L0026  ldp      x19, x30, [sp, #0x10]
L0027  mov      w0, wzr
L0028  mov      x1, xzr
L0029  ldp      x21, x20, [sp], #0x20
L0030  b        FP::op_Implicit

; 99095  BuffManger::GetBuffItem(buffId)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xdd0]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00184
L0009  ldr      x0, [x0, #0xf90]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xdd0]
L0013  str      xzr, [sp, #8]
L0014  ldr      x0, [x20, #0x20]
L0015  cbz      x0, L0027
L0016  adrp     x8, ext_00184
L0017  ldr      x8, [x8, #0xf90]
L0018  add      x2, sp, #8
L0019  mov      w1, w19
L0020  ldr      x3, [x8]
L0021  bl       ext_00013
L0022  ldr      x0, [sp, #8]
L0023  ldp      x19, x30, [sp, #0x20]
L0024  ldp      x21, x20, [sp, #0x10]
L0025  add      sp, sp, #0x30
L0026  ret
L0027  bl       ext_00011

; 99096  BuffManger::CheckHasBuffID(buffId)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xdd1]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00241
L0008  ldr      x0, [x0, #0xf8]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xdd1]
L0012  ldr      x0, [x20, #0x20]
L0013  cbz      x0, L0021
L0014  adrp     x8, ext_00241
L0015  ldr      x8, [x8, #0xf8]
L0016  mov      w1, w19
L0017  ldp      x19, x30, [sp, #0x10]
L0018  ldr      x2, [x8]
L0019  ldp      x21, x20, [sp], #0x20
L0020  b        ext_00265
L0021  bl       ext_00011

; 99097  BuffManger::GetAllBuffItem()
L0000  ldr      x0, [x0, #0x28]
L0001  ret

; 99098  BuffManger::CanMove()
L0000  str      x30, [sp, #-0x10]!
L0001  ldrb     w8, [x0, #0x81]
L0002  cbz      w8, L0005
L0003  mov      w0, wzr
L0004  b        L0012
L0005  ldr      x8, [x0, #0x10]
L0006  cbz      x8, L0014
L0007  ldr      x8, [x8, #0x190]
L0008  cbz      x8, L0014
L0009  ldrb     w8, [x8, #0x50]
L0010  cmp      w8, #0
L0011  cset     w0, eq
L0012  ldr      x30, [sp], #0x10
L0013  ret
L0014  bl       ext_00011

; 99099  BuffManger::IsMoveToBack()
L0000  ldrb     w0, [x0, #0x82]
L0001  ret

; 99100  BuffManger::CanBeDamaged()
L0000  mov      w0, #1
L0001  ret

; 99101  BuffManger::IsDontConsumeBullets()
L0000  ldrb     w0, [x0, #0x84]
L0001  ret

; 99102  BuffManger::SetTranslateState(translate)
L0000  and      w8, w1, #1
L0001  strb     w8, [x0, #0x80]
L0002  ret

; 99103  BuffManger::ClearBuffList()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xdd2]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0023
L0006  adrp     x0, ext_00241
L0007  ldr      x0, [x0, #0x230]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0x238]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00137
L0016  ldr      x0, [x0, #0x3e8]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00241
L0019  ldr      x0, [x0, #0x198]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x20, #0xdd2]
L0023  ldr      x0, [x19, #0x20]
L0024  cbz      x0, L0064
L0025  adrp     x8, ext_00241
L0026  ldr      x8, [x8, #0x238]
L0027  ldr      x1, [x8]
L0028  bl       ext_00266
L0029  ldr      x8, [x19, #0x28]
L0030  cbz      x8, L0064
L0031  ldp      w2, w9, [x8, #0x18]
L0032  add      w9, w9, #1
L0033  cmp      w2, #1
L0034  stp      wzr, w9, [x8, #0x18]
L0035  b.lt     L0040
L0036  ldr      x0, [x8, #0x10]
L0037  mov      w1, wzr
L0038  mov      x3, xzr
L0039  bl       ext_00059
L0040  ldr      x0, [x19, #0x30]
L0041  cbz      x0, L0064
L0042  adrp     x8, ext_00241
L0043  ldr      x8, [x8, #0x230]
L0044  ldr      x1, [x8]
L0045  bl       ext_00266
L0046  ldr      x8, [x19, #0x98]
L0047  cbz      x8, L0064
L0048  ldr      w9, [x8, #0x1c]
L0049  adrp     x20, ext_00001
L0050  ldr      x20, [x20, #0x698]
L0051  add      w9, w9, #1
L0052  stp      wzr, w9, [x8, #0x18]
L0053  ldr      x0, [x20]
L0054  ldr      w8, [x0, #0xe0]
L0055  cbnz     w8, L0058
L0056  bl       ext_00016
L0057  ldr      x0, [x20]
L0058  ldr      x8, [x0, #0xb8]
L0059  ldr      x8, [x8, #0x30]
L0060  str      x8, [x19, #0xa0]
L0061  ldp      x19, x30, [sp, #0x10]
L0062  ldr      x20, [sp], #0x20
L0063  ret
L0064  bl       ext_00011

; 99104  BuffManger::AddTargetFullHPJudgeCondition(condition)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xdd3]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00137
L0011  ldr      x0, [x0, #0x3e0]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00137
L0014  ldr      x0, [x0, #0x3f0]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x21, #0xdd3]
L0018  ldr      x0, [x20, #0x98]
L0019  cbz      x0, L0063
L0020  adrp     x9, ext_00137
L0021  ldr      x9, [x9, #0x3e0]
L0022  ldr      w10, [x0, #0x1c]
L0023  ldr      x8, [x0, #0x10]
L0024  ldr      x9, [x9]
L0025  add      w10, w10, #1
L0026  str      w10, [x0, #0x1c]
L0027  cbz      x8, L0063
L0028  ldrsw    x10, [x0, #0x18]
L0029  ldr      w11, [x8, #0x18]
L0030  cmp      w10, w11
L0031  b.hs     L0037
L0032  add      w9, w10, #1
L0033  add      x8, x8, x10, lsl #3
L0034  str      w9, [x0, #0x18]
L0035  str      x19, [x8, #0x20]
L0036  b        L0042
L0037  ldr      x8, [x9, #0x20]
L0038  mov      x1, x19
L0039  ldr      x8, [x8, #0xc0]
L0040  ldr      x2, [x8, #0x70]
L0041  bl       ext_00181
L0042  ldr      x8, [x20, #0x98]
L0043  cbz      x8, L0063
L0044  ldr      w8, [x8, #0x18]
L0045  cmp      w8, #1
L0046  b.eq     L0059
L0047  adrp     x8, ext_00001
L0048  ldr      x8, [x8, #0x698]
L0049  ldr      x21, [x20, #0xa0]
L0050  ldr      x0, [x8]
L0051  ldr      w8, [x0, #0xe0]
L0052  cbnz     w8, L0054
L0053  bl       ext_00016
L0054  mov      x0, x19
L0055  mov      x1, x21
L0056  mov      x2, xzr
L0057  bl       FP::op_LessThan
L0058  tbz      w0, #0, L0060
L0059  str      x19, [x20, #0xa0]
L0060  ldp      x19, x30, [sp, #0x10]
L0061  ldp      x21, x20, [sp], #0x20
L0062  ret
L0063  bl       ext_00011

; 99105  BuffManger::RemoveTargetFullHPJudgeCondition(condition)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xdd4]
L0006  mov      x20, x1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0x240]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00137
L0016  ldr      x0, [x0, #0x3f0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00137
L0019  ldr      x0, [x0, #0x3f8]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x21, #0xdd4]
L0023  ldr      x0, [x19, #0x98]
L0024  cbz      x0, L0052
L0025  adrp     x24, ext_00137
L0026  adrp     x25, ext_00001
L0027  adrp     x23, ext_00241
L0028  ldr      x24, [x24, #0x3f8]
L0029  ldr      x25, [x25, #0x698]
L0030  ldr      x23, [x23, #0x240]
L0031  mov      w21, wzr
L0032  ldr      w8, [x0, #0x18]
L0033  cmp      w21, w8
L0034  b.ge     L0058
L0035  ldr      x2, [x24]
L0036  mov      w1, w21
L0037  bl       ext_00182
L0038  ldr      x8, [x25]
L0039  mov      x22, x0
L0040  ldr      w9, [x8, #0xe0]
L0041  cbnz     w9, L0044
L0042  mov      x0, x8
L0043  bl       ext_00016
L0044  mov      x0, x22
L0045  mov      x1, x20
L0046  mov      x2, xzr
L0047  bl       FP::op_Equality
L0048  tbnz     w0, #0, L0053
L0049  ldr      x0, [x19, #0x98]
L0050  add      w21, w21, #1
L0051  cbnz     x0, L0032
L0052  bl       ext_00011
L0053  ldr      x0, [x19, #0x98]
L0054  cbz      x0, L0052
L0055  ldr      x2, [x23]
L0056  mov      w1, w21
L0057  bl       ext_00267
L0058  mov      x0, x19
L0059  ldp      x19, x30, [sp, #0x30]
L0060  ldp      x21, x20, [sp, #0x20]
L0061  ldp      x23, x22, [sp, #0x10]
L0062  ldp      x25, x24, [sp], #0x40
L0063  b        BuffManger::RefreshTargetFullHPJudgeCondition

; 99106  BuffManger::RefreshTargetFullHPJudgeCondition()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xdd5]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00137
L0012  ldr      x0, [x0, #0x3f0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00137
L0015  ldr      x0, [x0, #0x3f8]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0xdd5]
L0019  ldr      x0, [x19, #0x98]
L0020  cbz      x0, L0062
L0021  ldr      w8, [x0, #0x18]
L0022  adrp     x23, ext_00001
L0023  ldr      x23, [x23, #0x698]
L0024  cmp      w8, #0
L0025  b.le     L0063
L0026  adrp     x24, ext_00137
L0027  ldr      x24, [x24, #0x3f8]
L0028  mov      w1, wzr
L0029  ldr      x2, [x24]
L0030  bl       ext_00182
L0031  ldr      x8, [x19, #0x98]
L0032  cbz      x8, L0062
L0033  mov      x20, x0
L0034  mov      w21, #1
L0035  ldr      w9, [x8, #0x18]
L0036  cmp      w21, w9
L0037  b.ge     L0070
L0038  ldr      x2, [x24]
L0039  mov      x0, x8
L0040  mov      w1, w21
L0041  bl       ext_00182
L0042  ldr      x8, [x23]
L0043  mov      x22, x0
L0044  ldr      w9, [x8, #0xe0]
L0045  cbnz     w9, L0048
L0046  mov      x0, x8
L0047  bl       ext_00016
L0048  mov      x0, x22
L0049  mov      x1, x20
L0050  mov      x2, xzr
L0051  bl       FP::op_LessThan
L0052  tbz      w0, #0, L0059
L0053  ldr      x0, [x19, #0x98]
L0054  cbz      x0, L0062
L0055  ldr      x2, [x24]
L0056  mov      w1, w21
L0057  bl       ext_00182
L0058  mov      x20, x0
L0059  ldr      x8, [x19, #0x98]
L0060  add      w21, w21, #1
L0061  cbnz     x8, L0035
L0062  bl       ext_00011
L0063  ldr      x0, [x23]
L0064  ldr      w8, [x0, #0xe0]
L0065  cbnz     w8, L0068
L0066  bl       ext_00016
L0067  ldr      x0, [x23]
L0068  ldr      x8, [x0, #0xb8]
L0069  ldr      x20, [x8, #0x30]
L0070  str      x20, [x19, #0xa0]
L0071  ldp      x19, x30, [sp, #0x30]
L0072  ldp      x21, x20, [sp, #0x20]
L0073  ldp      x23, x22, [sp, #0x10]
L0074  ldr      x24, [sp], #0x40
L0075  ret

; 99107  BuffManger::TryAddBuffMaxNumHolder(buffId, baseConfig)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xdd6]
L0005  mov      x21, x2
L0006  mov      w19, w1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0xf8]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x22, #0xdd6]
L0014  cbz      x21, L0050
L0015  ldr      w8, [x21, #0x1c]
L0016  cmp      w8, #1
L0017  b.lt     L0050
L0018  ldr      x0, [x20, #0x20]
L0019  cbz      x0, L0054
L0020  adrp     x8, ext_00241
L0021  ldr      x8, [x8, #0xf8]
L0022  mov      w1, w19
L0023  ldr      x2, [x8]
L0024  bl       ext_00265
L0025  tbz      w0, #0, L0050
L0026  mov      x0, x20
L0027  mov      x1, xzr
L0028  bl       ActorEntityCmpt::get_Context
L0029  cbz      x0, L0050
L0030  mov      x0, x20
L0031  mov      x1, xzr
L0032  bl       ActorEntityCmpt::get_Context
L0033  cbz      x0, L0054
L0034  ldr      x8, [x0, #0x80]
L0035  cbz      x8, L0050
L0036  mov      x0, x20
L0037  mov      x1, xzr
L0038  bl       ActorEntityCmpt::get_Context
L0039  cbz      x0, L0054
L0040  ldr      x0, [x0, #0x80]
L0041  cbz      x0, L0054
L0042  ldr      w2, [x21, #0x1c]
L0043  mov      w1, w19
L0044  mov      x3, x20
L0045  ldp      x19, x30, [sp, #0x20]
L0046  ldp      x21, x20, [sp, #0x10]
L0047  mov      x4, xzr
L0048  ldr      x22, [sp], #0x30
L0049  b        BuffMaxNumMgr::OnBuffHolderAdd
L0050  ldp      x19, x30, [sp, #0x20]
L0051  ldp      x21, x20, [sp, #0x10]
L0052  ldr      x22, [sp], #0x30
L0053  ret
L0054  bl       ext_00011

; 99108  BuffManger::TryRemoveBuffMaxNumHolder(buffId)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      w20, w1
L0003  mov      x1, xzr
L0004  mov      x19, x0
L0005  bl       ActorEntityCmpt::get_Context
L0006  cbz      x0, L0015
L0007  ldr      x0, [x0, #0x80]
L0008  cbz      x0, L0015
L0009  mov      x2, x19
L0010  ldp      x19, x30, [sp, #0x10]
L0011  mov      w1, w20
L0012  mov      x3, xzr
L0013  ldr      x20, [sp], #0x20
L0014  b        BuffMaxNumMgr::OnBuffHolderRemove
L0015  ldp      x19, x30, [sp, #0x10]
L0016  ldr      x20, [sp], #0x20
L0017  ret

; 99109  BuffManger::RemoveBuffFromList(buffItem)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xdd7]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0021
L0007  adrp     x0, ext_00241
L0008  ldr      x0, [x0, #0x228]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00241
L0011  ldr      x0, [x0, #0x190]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0xfa8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00241
L0017  ldr      x0, [x0, #0x1f8]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x21, #0xdd7]
L0021  mov      x0, x20
L0022  mov      x1, x19
L0023  bl       BuffManger::RemoveBuffMutualExclusivity
L0024  cbz      x19, L0058
L0025  ldr      x0, [x20, #0x20]
L0026  cbz      x0, L0058
L0027  adrp     x8, ext_00241
L0028  ldr      x8, [x8, #0x228]
L0029  ldr      w1, [x19, #0x14]
L0030  ldr      x2, [x8]
L0031  bl       ext_00268
L0032  ldr      w1, [x19, #0x14]
L0033  mov      x0, x20
L0034  bl       BuffManger::TryRemoveBuffMaxNumHolder
L0035  ldr      x0, [x20, #0x28]
L0036  cbz      x0, L0058
L0037  adrp     x8, ext_00241
L0038  ldr      x8, [x8, #0x1f8]
L0039  adrp     x21, ext_00184
L0040  mov      x1, x19
L0041  ldr      x2, [x8]
L0042  ldr      x21, [x21, #0xfa8]
L0043  bl       ext_00115
L0044  ldr      x0, [x20, #0x10]
L0045  ldr      w1, [x19, #0x14]
L0046  mov      x2, xzr
L0047  bl       ActorEntityEventHelper::SendActorBuffStackNumChangeEvent
L0048  ldr      x0, [x21]
L0049  bl       ext_00030
L0050  cbz      x0, L0058
L0051  adrp     x8, ext_00241
L0052  ldr      x8, [x8, #0x190]
L0053  mov      x1, x19
L0054  ldp      x19, x30, [sp, #0x10]
L0055  ldr      x2, [x8]
L0056  ldp      x21, x20, [sp], #0x20
L0057  b        ext_00065
L0058  bl       ext_00011

; 99110  BuffManger::CheckBuffMutualExclusivity(buffId, baseConfig)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xdd8]
L0005  mov      x20, x2
L0006  mov      w21, w1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0x218]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00017
L0013  ldr      x0, [x0, #0x540]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00023
L0016  ldr      x0, [x0, #0x538]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00023
L0019  ldr      x0, [x0, #0x548]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x22, #0xdd8]
L0023  str      xzr, [sp, #8]
L0024  cbz      x20, L0085
L0025  ldr      w1, [x20, #0x20]
L0026  cmp      w1, #1
L0027  b.lt     L0085
L0028  ldr      x0, [x19, #0x30]
L0029  cbz      x0, L0084
L0030  adrp     x8, ext_00241
L0031  ldr      x8, [x8, #0x218]
L0032  add      x2, sp, #8
L0033  ldr      x3, [x8]
L0034  bl       ext_00013
L0035  tbz      w0, #0, L0085
L0036  ldr      x0, [sp, #8]
L0037  cbz      x0, L0084
L0038  ldr      w8, [x0, #0x18]
L0039  cmp      w8, #1
L0040  b.lt     L0085
L0041  adrp     x8, ext_00017
L0042  ldr      x8, [x8, #0x540]
L0043  mov      w1, w21
L0044  ldr      x2, [x8]
L0045  bl       ext_00087
L0046  tbnz     w0, #0, L0085
L0047  ldr      x0, [sp, #8]
L0048  cbz      x0, L0084
L0049  adrp     x21, ext_00023
L0050  ldr      x21, [x21, #0x548]
L0051  mov      w1, wzr
L0052  ldr      x2, [x21]
L0053  bl       ext_00193
L0054  mov      w1, w0
L0055  mov      x0, x19
L0056  bl       BuffManger::GetBuffItem
L0057  cbz      x0, L0062
L0058  ldr      x8, [x0, #0x30]
L0059  cbz      x8, L0063
L0060  ldr      w8, [x8, #0x24]
L0061  b        L0063
L0062  mov      w8, wzr
L0063  ldr      w9, [x20, #0x24]
L0064  cmp      w9, w8
L0065  b.eq     L0085
L0066  b.le     L0069
L0067  mov      w0, wzr
L0068  b        L0086
L0069  ldr      x0, [sp, #8]
L0070  cbz      x0, L0084
L0071  ldr      w8, [x0, #0x18]
L0072  subs     w20, w8, #1
L0073  b.mi     L0085
L0074  ldr      x2, [x21]
L0075  mov      w1, w20
L0076  bl       ext_00193
L0077  mov      w1, w0
L0078  mov      x0, x19
L0079  bl       BuffManger::RmvBuff
L0080  subs     w20, w20, #1
L0081  b.mi     L0085
L0082  ldr      x0, [sp, #8]
L0083  cbnz     x0, L0074
L0084  bl       ext_00011
L0085  mov      w0, #1
L0086  ldp      x19, x30, [sp, #0x20]
L0087  ldp      x21, x20, [sp, #0x10]
L0088  ldr      x22, [sp], #0x30
L0089  ret

; 99111  BuffManger::AddBuffMutualExclusivity(buffItem)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xdd9]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0025
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #0x220]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x218]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00023
L0015  ldr      x0, [x0, #0x558]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00194
L0018  ldr      x0, [x0, #0x1a0]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00023
L0021  ldr      x0, [x0, #0x580]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x21, #0xdd9]
L0025  str      xzr, [sp, #8]
L0026  cbz      x19, L0108
L0027  ldr      x8, [x19, #0x30]
L0028  cbz      x8, L0108
L0029  ldr      w1, [x8, #0x20]
L0030  cmp      w1, #1
L0031  b.lt     L0108
L0032  ldr      x0, [x20, #0x30]
L0033  cbz      x0, L0112
L0034  adrp     x8, ext_00241
L0035  ldr      x8, [x8, #0x218]
L0036  adrp     x22, ext_00023
L0037  add      x2, sp, #8
L0038  ldr      x3, [x8]
L0039  ldr      x22, [x22, #0x558]
L0040  bl       ext_00013
L0041  tbz      w0, #0, L0060
L0042  ldr      x0, [sp, #8]
L0043  cbz      x0, L0112
L0044  ldr      w10, [x0, #0x1c]
L0045  ldr      w1, [x19, #0x14]
L0046  ldr      x8, [x0, #0x10]
L0047  ldr      x9, [x22]
L0048  add      w10, w10, #1
L0049  str      w10, [x0, #0x1c]
L0050  cbz      x8, L0112
L0051  ldrsw    x10, [x0, #0x18]
L0052  ldr      w11, [x8, #0x18]
L0053  cmp      w10, w11
L0054  b.hs     L0088
L0055  add      w9, w10, #1
L0056  add      x8, x8, x10, lsl #2
L0057  str      w9, [x0, #0x18]
L0058  str      w1, [x8, #0x20]
L0059  b        L0108
L0060  adrp     x8, ext_00023
L0061  ldr      x8, [x8, #0x580]
L0062  adrp     x21, ext_00194
L0063  ldr      x0, [x8]
L0064  ldr      x21, [x21, #0x1a0]
L0065  bl       ext_00004
L0066  ldr      x2, [x21]
L0067  mov      w1, #2
L0068  mov      x21, x0
L0069  bl       ext_00195
L0070  str      x21, [sp, #8]
L0071  cbz      x21, L0112
L0072  ldr      w10, [x21, #0x1c]
L0073  ldr      w1, [x19, #0x14]
L0074  ldr      x8, [x21, #0x10]
L0075  ldr      x9, [x22]
L0076  add      w10, w10, #1
L0077  str      w10, [x21, #0x1c]
L0078  cbz      x8, L0112
L0079  ldrsw    x10, [x21, #0x18]
L0080  ldr      w11, [x8, #0x18]
L0081  cmp      w10, w11
L0082  b.hs     L0093
L0083  add      w9, w10, #1
L0084  add      x8, x8, x10, lsl #2
L0085  str      w9, [x21, #0x18]
L0086  str      w1, [x8, #0x20]
L0087  b        L0098
L0088  ldr      x8, [x9, #0x20]
L0089  ldr      x8, [x8, #0xc0]
L0090  ldr      x2, [x8, #0x70]
L0091  bl       ext_00088
L0092  b        L0108
L0093  ldr      x8, [x9, #0x20]
L0094  mov      x0, x21
L0095  ldr      x8, [x8, #0xc0]
L0096  ldr      x2, [x8, #0x70]
L0097  bl       ext_00088
L0098  ldr      x8, [x19, #0x30]
L0099  cbz      x8, L0112
L0100  ldr      x0, [x20, #0x30]
L0101  cbz      x0, L0112
L0102  adrp     x9, ext_00241
L0103  ldr      x9, [x9, #0x220]
L0104  ldr      x2, [sp, #8]
L0105  ldr      w1, [x8, #0x20]
L0106  ldr      x3, [x9]
L0107  bl       ext_00090
L0108  ldp      x19, x30, [sp, #0x20]
L0109  ldp      x21, x20, [sp, #0x10]
L0110  ldr      x22, [sp], #0x30
L0111  ret
L0112  bl       ext_00011

; 99112  BuffManger::RemoveBuffMutualExclusivity(buffItem)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xdda]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0025
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #0x248]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x218]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00017
L0015  ldr      x0, [x0, #0x540]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00017
L0018  ldr      x0, [x0, #0x548]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00023
L0021  ldr      x0, [x0, #0x538]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x21, #0xdda]
L0025  str      xzr, [sp, #8]
L0026  cbz      x20, L0068
L0027  ldr      x8, [x20, #0x30]
L0028  cbz      x8, L0068
L0029  ldr      w21, [x8, #0x20]
L0030  cmp      w21, #1
L0031  b.lt     L0068
L0032  ldr      x0, [x19, #0x30]
L0033  cbz      x0, L0072
L0034  adrp     x8, ext_00241
L0035  ldr      x8, [x8, #0x218]
L0036  add      x2, sp, #8
L0037  mov      w1, w21
L0038  ldr      x3, [x8]
L0039  bl       ext_00013
L0040  tbz      w0, #0, L0068
L0041  ldr      x0, [sp, #8]
L0042  cbz      x0, L0072
L0043  adrp     x8, ext_00017
L0044  ldr      x8, [x8, #0x540]
L0045  ldr      w1, [x20, #0x14]
L0046  ldr      x2, [x8]
L0047  bl       ext_00087
L0048  tbz      w0, #0, L0068
L0049  ldr      x0, [sp, #8]
L0050  cbz      x0, L0072
L0051  adrp     x8, ext_00017
L0052  ldr      x8, [x8, #0x548]
L0053  ldr      w1, [x20, #0x14]
L0054  ldr      x2, [x8]
L0055  bl       ext_00269
L0056  ldr      x8, [sp, #8]
L0057  cbz      x8, L0072
L0058  ldr      w8, [x8, #0x18]
L0059  cmp      w8, #0
L0060  b.gt     L0068
L0061  ldr      x0, [x19, #0x30]
L0062  cbz      x0, L0072
L0063  adrp     x8, ext_00241
L0064  ldr      x8, [x8, #0x248]
L0065  mov      w1, w21
L0066  ldr      x2, [x8]
L0067  bl       ext_00268
L0068  ldp      x19, x30, [sp, #0x20]
L0069  ldp      x21, x20, [sp, #0x10]
L0070  add      sp, sp, #0x30
L0071  ret
L0072  bl       ext_00011

; 99113  BuffManger::ClearAllBuff(fromDestroy)
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x22, ext_00000
L0007  adrp     x21, ext_00184
L0008  ldrb     w8, [x22, #0xddb]
L0009  ldr      x21, [x21, #0xfa8]
L0010  mov      w20, w1
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0036
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0x190]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00184
L0017  ldr      x0, [x0, #0xfa8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00184
L0020  ldr      x0, [x0, #0xfb0]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00241
L0023  ldr      x0, [x0, #0x210]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00241
L0026  ldr      x0, [x0, #8]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00241
L0029  ldr      x0, [x0, #0x10]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00241
L0032  ldr      x0, [x0, #0x1f0]
L0033  bl       ext_00002
L0034  mov      w8, #1
L0035  strb     w8, [x22, #0xddb]
L0036  ldr      x0, [x21]
L0037  ldr      x23, [x19, #0x28]
L0038  ldr      x24, [x19, #0x10]
L0039  bl       ext_00030
L0040  cbz      x23, L0142
L0041  adrp     x8, ext_00241
L0042  ldr      x8, [x8, #0x1f0]
L0043  mov      x21, x0
L0044  adrp     x22, ext_00241
L0045  adrp     x27, ext_00241
L0046  ldr      x0, [x8]
L0047  ldr      w25, [x23, #0x18]
L0048  ldr      x22, [x22, #0x210]
L0049  ldr      x27, [x27, #0x10]
L0050  bl       ext_00004
L0051  ldr      x2, [x22]
L0052  mov      w1, w25
L0053  mov      x22, x0
L0054  bl       ext_00073
L0055  ldr      w8, [x23, #0x18]
L0056  cmp      w8, #1
L0057  b.lt     L0104
L0058  adrp     x28, ext_00184
L0059  ldr      x28, [x28, #0xfb0]
L0060  mov      w25, wzr
L0061  ldr      x2, [x27]
L0062  mov      x0, x23
L0063  mov      w1, w25
L0064  bl       ext_00039
L0065  cbz      x0, L0142
L0066  ldr      w1, [x0, #0x14]
L0067  mov      x26, x0
L0068  mov      x0, x19
L0069  bl       BuffManger::TryRemoveBuffMaxNumHolder
L0070  tbnz     w20, #0, L0075
L0071  ldr      w1, [x26, #0x14]
L0072  mov      x0, x24
L0073  mov      x2, xzr
L0074  bl       ActorEntityEventHelper::SendActorBuffRmv
L0075  cbz      x22, L0142
L0076  ldr      w10, [x22, #0x1c]
L0077  ldr      x8, [x22, #0x10]
L0078  ldr      x9, [x28]
L0079  add      w10, w10, #1
L0080  str      w10, [x22, #0x1c]
L0081  cbz      x8, L0142
L0082  ldrsw    x10, [x22, #0x18]
L0083  ldr      w11, [x8, #0x18]
L0084  cmp      w10, w11
L0085  b.hs     L0091
L0086  add      w9, w10, #1
L0087  add      x8, x8, x10, lsl #3
L0088  str      w9, [x22, #0x18]
L0089  str      x26, [x8, #0x20]
L0090  b        L0097
L0091  ldr      x8, [x9, #0x20]
L0092  mov      x0, x22
L0093  mov      x1, x26
L0094  ldr      x8, [x8, #0xc0]
L0095  ldr      x2, [x8, #0x70]
L0096  bl       ext_00075
L0097  ldr      w8, [x23, #0x18]
L0098  add      w25, w25, #1
L0099  cmp      w25, w8
L0100  b.lt     L0061
L0101  mov      x0, x19
L0102  bl       BuffManger::ClearBuffList
L0103  b        L0107
L0104  mov      x0, x19
L0105  bl       BuffManger::ClearBuffList
L0106  cbz      x22, L0142
L0107  ldr      w8, [x22, #0x18]
L0108  cmp      w8, #1
L0109  b.lt     L0126
L0110  adrp     x24, ext_00241
L0111  ldr      x24, [x24, #0x190]
L0112  mov      w23, wzr
L0113  ldr      x2, [x27]
L0114  mov      x0, x22
L0115  mov      w1, w23
L0116  bl       ext_00039
L0117  cbz      x21, L0142
L0118  ldr      x2, [x24]
L0119  mov      x1, x0
L0120  mov      x0, x21
L0121  bl       ext_00065
L0122  ldr      w8, [x22, #0x18]
L0123  add      w23, w23, #1
L0124  cmp      w23, w8
L0125  b.lt     L0113
L0126  tbz      w20, #0, L0134
L0127  ldp      x19, x30, [sp, #0x50]
L0128  ldp      x21, x20, [sp, #0x40]
L0129  ldp      x23, x22, [sp, #0x30]
L0130  ldp      x25, x24, [sp, #0x20]
L0131  ldp      x27, x26, [sp, #0x10]
L0132  ldr      x28, [sp], #0x60
L0133  ret
L0134  mov      x0, x19
L0135  ldp      x19, x30, [sp, #0x50]
L0136  ldp      x21, x20, [sp, #0x40]
L0137  ldp      x23, x22, [sp, #0x30]
L0138  ldp      x25, x24, [sp, #0x20]
L0139  ldp      x27, x26, [sp, #0x10]
L0140  ldr      x28, [sp], #0x60
L0141  b        BuffManger::UpdateBuffState
L0142  bl       ext_00011

; 99114  BuffManger::UpdateBuffState()
L0000  sub      sp, sp, #0xa0
L0001  stp      x28, x27, [sp, #0x40]
L0002  stp      x26, x25, [sp, #0x50]
L0003  stp      x24, x23, [sp, #0x60]
L0004  stp      x22, x21, [sp, #0x70]
L0005  stp      x20, x19, [sp, #0x80]
L0006  stp      x29, x30, [sp, #0x90]
L0007  adrp     x19, ext_00000
L0008  ldrb     w8, [x19, #0xddc]
L0009  mov      x27, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_00018
L0012  ldr      x0, [x0, #0xd90]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00184
L0015  ldr      x0, [x0, #0x9a0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00241
L0018  ldr      x0, [x0, #8]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00241
L0021  ldr      x0, [x0, #0x10]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x19, #0xddc]
L0025  ldp      x20, x29, [x27, #0x48]
L0026  ldr      x21, [x27, #0x58]
L0027  mov      x2, x20
L0028  mov      x1, x21
L0029  bl       BuffManger::CopyBuffState
L0030  cbz      x20, L0355
L0031  ldr      x8, [x20, #0x18]
L0032  cmp      w8, #1
L0033  b.lt     L0038
L0034  and      x2, x8, #0xffffffff
L0035  add      x0, x20, #0x20
L0036  mov      w1, wzr
L0037  bl       ext_00157
L0038  ldr      x23, [x27, #0x28]
L0039  cbz      x23, L0355
L0040  adrp     x8, ext_00184
L0041  ldr      x8, [x8, #0x9a0]
L0042  ldr      w19, [x23, #0x18]
L0043  ldr      x0, [x8]
L0044  bl       ext_00030
L0045  cmp      w19, #1
L0046  mov      x22, x0
L0047  b.lt     L0081
L0048  adrp     x25, ext_00241
L0049  ldr      x25, [x25, #0x10]
L0050  mov      w24, wzr
L0051  mov      w26, #1
L0052  ldr      x2, [x25]
L0053  mov      x0, x23
L0054  mov      w1, w24
L0055  bl       ext_00039
L0056  cbz      x0, L0355
L0057  ldr      x8, [x0, #0x30]
L0058  cbz      x8, L0078
L0059  ldr      x8, [x8, #0x28]
L0060  cbz      x8, L0355
L0061  ldrh     w9, [x8, #0x10]
L0062  sub      w10, w9, #1
L0063  and      w10, w10, #0xffff
L0064  cmp      w10, #0x20
L0065  b.hi     L0078
L0066  ldr      w10, [x20, #0x18]
L0067  cmp      w9, w10
L0068  b.hs     L0356
L0069  add      x10, x20, x9
L0070  strb     w26, [x10, #0x20]
L0071  cbz      x29, L0355
L0072  ldr      w10, [x29, #0x18]
L0073  cmp      w9, w10
L0074  b.hs     L0356
L0075  ldr      x8, [x8, #0x18]
L0076  add      x9, x29, x9, lsl #3
L0077  str      x8, [x9, #0x20]
L0078  add      w24, w24, #1
L0079  cmp      w19, w24
L0080  b.ne     L0052
L0081  stp      xzr, xzr, [sp, #0x18]
L0082  stp      xzr, xzr, [sp, #0x28]
L0083  str      xzr, [sp, #0x38]
L0084  ldr      x23, [x27, #0x60]
L0085  mov      x26, xzr
L0086  str      x27, [sp, #0x10]
L0087  add      x27, x20, #0x21
L0088  add      x28, x21, #0x21
L0089  add      x8, x29, #0x28
L0090  mov      w25, #1
L0091  str      x8, [sp, #8]
L0092  ldr      w9, [x20, #0x18]
L0093  add      x8, x26, #1
L0094  cmp      x8, x9
L0095  b.hs     L0356
L0096  cbz      x21, L0355
L0097  ldr      w9, [x21, #0x18]
L0098  cmp      x8, x9
L0099  b.hs     L0356
L0100  ldrb     w19, [x27, x26]
L0101  ldrb     w9, [x28, x26]
L0102  cmp      w19, #0
L0103  cset     w10, ne
L0104  cmp      w9, #0
L0105  cset     w9, ne
L0106  cmp      w10, w9
L0107  b.eq     L0135
L0108  cbz      w19, L0122
L0109  cbz      x29, L0355
L0110  ldr      w9, [x29, #0x18]
L0111  cmp      x8, x9
L0112  b.hs     L0356
L0113  cbz      x23, L0355
L0114  ldr      x8, [sp, #8]
L0115  add      w1, w26, #1
L0116  mov      x0, x23
L0117  mov      x3, xzr
L0118  ldr      x2, [x8, x26, lsl #3]
L0119  bl       BuffStateMgr::SetState
L0120  mov      w24, w25
L0121  b        L0128
L0122  cbz      x23, L0355
L0123  add      w24, w26, #1
L0124  mov      x0, x23
L0125  mov      w1, w24
L0126  mov      x2, xzr
L0127  bl       BuffStateMgr::ClrState
L0128  ldr      x8, [sp, #0x10]
L0129  cmp      w19, #0
L0130  cset     w2, ne
L0131  mov      w1, w24
L0132  ldr      x0, [x8, #0x10]
L0133  mov      x3, xzr
L0134  bl       ActorEntityEventHelper::SendBuffStateChanged
L0135  cbz      w19, L0222
L0136  cbz      x22, L0355
L0137  add      w1, w26, #1
L0138  mov      x0, x22
L0139  mov      x2, xzr
L0140  bl       BuffConfigMgr::GetBuffForbidRule
L0141  cbz      x0, L0222
L0142  ldr      w8, [sp, #0x1c]
L0143  tbz      w8, #0, L0146
L0144  mov      w8, #1
L0145  b        L0149
L0146  ldrb     w8, [x0, #0x14]
L0147  cmp      w8, #0
L0148  cset     w8, ne
L0149  str      w8, [sp, #0x1c]
L0150  ldr      w8, [sp, #0x18]
L0151  tbz      w8, #0, L0154
L0152  mov      w8, #1
L0153  b        L0157
L0154  ldrb     w8, [x0, #0x15]
L0155  cmp      w8, #0
L0156  cset     w8, ne
L0157  str      w8, [sp, #0x18]
L0158  ldr      w8, [sp, #0x20]
L0159  tbz      w8, #0, L0162
L0160  mov      w8, #1
L0161  b        L0165
L0162  ldrb     w8, [x0, #0x16]
L0163  cmp      w8, #0
L0164  cset     w8, ne
L0165  str      w8, [sp, #0x20]
L0166  ldr      w8, [sp, #0x24]
L0167  tbz      w8, #0, L0170
L0168  mov      w8, #1
L0169  b        L0173
L0170  ldrb     w8, [x0, #0x17]
L0171  cmp      w8, #0
L0172  cset     w8, ne
L0173  str      w8, [sp, #0x24]
L0174  ldr      w8, [sp, #0x28]
L0175  tbz      w8, #0, L0178
L0176  mov      w8, #1
L0177  b        L0181
L0178  ldrb     w8, [x0, #0x18]
L0179  cmp      w8, #0
L0180  cset     w8, ne
L0181  str      w8, [sp, #0x28]
L0182  ldr      w8, [sp, #0x2c]
L0183  tbz      w8, #0, L0186
L0184  mov      w8, #1
L0185  b        L0189
L0186  ldrb     w8, [x0, #0x19]
L0187  cmp      w8, #0
L0188  cset     w8, ne
L0189  str      w8, [sp, #0x2c]
L0190  ldr      w8, [sp, #0x30]
L0191  tbz      w8, #0, L0194
L0192  mov      w8, #1
L0193  b        L0197
L0194  ldrb     w8, [x0, #0x1a]
L0195  cmp      w8, #0
L0196  cset     w8, ne
L0197  str      w8, [sp, #0x30]
L0198  ldr      w8, [sp, #0x34]
L0199  tbz      w8, #0, L0202
L0200  mov      w8, #1
L0201  b        L0205
L0202  ldrb     w8, [x0, #0x1b]
L0203  cmp      w8, #0
L0204  cset     w8, ne
L0205  str      w8, [sp, #0x34]
L0206  ldr      w8, [sp, #0x38]
L0207  tbz      w8, #0, L0210
L0208  mov      w8, #1
L0209  b        L0213
L0210  ldrb     w8, [x0, #0x1c]
L0211  cmp      w8, #0
L0212  cset     w8, ne
L0213  str      w8, [sp, #0x38]
L0214  ldr      w8, [sp, #0x3c]
L0215  tbz      w8, #0, L0218
L0216  mov      w8, #1
L0217  b        L0221
L0218  ldrb     w8, [x0, #0x1d]
L0219  cmp      w8, #0
L0220  cset     w8, ne
L0221  str      w8, [sp, #0x3c]
L0222  add      x26, x26, #1
L0223  cmp      x26, #0x21
L0224  add      x25, x25, #1
L0225  b.ne     L0092
L0226  ldr      x22, [sp, #0x10]
L0227  ldr      w8, [sp, #0x18]
L0228  ldrb     w9, [x22, #0x82]
L0229  and      w8, w8, #1
L0230  cmp      w9, w8
L0231  b.ne     L0234
L0232  mov      w19, wzr
L0233  b        L0236
L0234  mov      w19, #1
L0235  strb     w8, [x22, #0x82]
L0236  adrp     x23, ext_00018
L0237  ldr      x23, [x23, #0xd90]
L0238  ldp      w8, w10, [sp, #0x1c]
L0239  ldrb     w9, [x22, #0x81]
L0240  ldr      w20, [sp, #0x28]
L0241  and      w8, w8, #1
L0242  cmp      w9, w8
L0243  b.eq     L0246
L0244  mov      w19, #1
L0245  strb     w8, [x22, #0x81]
L0246  ldrb     w9, [x22, #0x83]
L0247  and      w8, w10, #1
L0248  cmp      w9, w8
L0249  b.eq     L0255
L0250  strb     w8, [x22, #0x83]
L0251  tbz      w10, #0, L0255
L0252  ldr      x0, [x22, #0x10]
L0253  mov      x1, xzr
L0254  bl       ActorEntityEventHelper::SendActorMuteAttack
L0255  ldr      w8, [sp, #0x24]
L0256  ldrb     w9, [x22, #0x84]
L0257  and      w8, w8, #1
L0258  cmp      w9, w8
L0259  b.eq     L0261
L0260  strb     w8, [x22, #0x84]
L0261  ldrb     w9, [x22, #0x85]
L0262  and      w8, w20, #1
L0263  cmp      w9, w8
L0264  b.eq     L0269
L0265  strb     w8, [x22, #0x85]
L0266  tbz      w20, #0, L0269
L0267  mov      x0, x22
L0268  bl       BuffManger::RemoveAllDebuff
L0269  ldr      x0, [x23]
L0270  ldr      w9, [sp, #0x2c]
L0271  add      x20, x22, #0xa8
L0272  ldr      w8, [x0, #0xe0]
L0273  and      w21, w9, #1
L0274  cbnz     w8, L0276
L0275  bl       ext_00016
L0276  mov      x0, x20
L0277  mov      w1, w21
L0278  mov      x2, xzr
L0279  bl       ext_00270
L0280  tbnz     w0, #0, L0282
L0281  strb     w21, [x20]
L0282  ldr      x0, [x23]
L0283  ldr      w9, [sp, #0x30]
L0284  add      x20, x22, #0xa9
L0285  ldr      w8, [x0, #0xe0]
L0286  and      w21, w9, #1
L0287  cbnz     w8, L0289
L0288  bl       ext_00016
L0289  mov      x0, x20
L0290  mov      w1, w21
L0291  mov      x2, xzr
L0292  bl       ext_00270
L0293  tbnz     w0, #0, L0295
L0294  strb     w21, [x20]
L0295  ldr      x0, [x23]
L0296  ldr      w9, [sp, #0x34]
L0297  add      x20, x22, #0xaa
L0298  ldr      w8, [x0, #0xe0]
L0299  and      w21, w9, #1
L0300  cbnz     w8, L0302
L0301  bl       ext_00016
L0302  mov      x0, x20
L0303  mov      w1, w21
L0304  mov      x2, xzr
L0305  bl       ext_00270
L0306  tbnz     w0, #0, L0308
L0307  strb     w21, [x20]
L0308  ldr      x0, [x23]
L0309  ldr      w9, [sp, #0x38]
L0310  add      x20, x22, #0xab
L0311  ldr      w8, [x0, #0xe0]
L0312  and      w21, w9, #1
L0313  cbnz     w8, L0315
L0314  bl       ext_00016
L0315  mov      x0, x20
L0316  mov      w1, w21
L0317  mov      x2, xzr
L0318  bl       ext_00270
L0319  tbnz     w0, #0, L0321
L0320  strb     w21, [x20]
L0321  ldr      x0, [x23]
L0322  ldr      w9, [sp, #0x3c]
L0323  add      x20, x22, #0xac
L0324  ldr      w8, [x0, #0xe0]
L0325  and      w21, w9, #1
L0326  cbnz     w8, L0328
L0327  bl       ext_00016
L0328  mov      x0, x20
L0329  mov      w1, w21
L0330  mov      x2, xzr
L0331  bl       ext_00270
L0332  tbnz     w0, #0, L0334
L0333  strb     w21, [x20]
L0334  cbz      w19, L0347
L0335  mov      x0, x22
L0336  bl       BuffManger::RecordControlTime
L0337  ldr      x0, [x22, #0x10]
L0338  ldp      x29, x30, [sp, #0x90]
L0339  ldp      x20, x19, [sp, #0x80]
L0340  ldp      x22, x21, [sp, #0x70]
L0341  ldp      x24, x23, [sp, #0x60]
L0342  ldp      x26, x25, [sp, #0x50]
L0343  ldp      x28, x27, [sp, #0x40]
L0344  mov      x1, xzr
L0345  add      sp, sp, #0xa0
L0346  b        ActorEntityEventHelper::SendCanMoveChanged
L0347  ldp      x29, x30, [sp, #0x90]
L0348  ldp      x20, x19, [sp, #0x80]
L0349  ldp      x22, x21, [sp, #0x70]
L0350  ldp      x24, x23, [sp, #0x60]
L0351  ldp      x26, x25, [sp, #0x50]
L0352  ldp      x28, x27, [sp, #0x40]
L0353  add      sp, sp, #0xa0
L0354  ret
L0355  bl       ext_00011
L0356  bl       ext_00012

; 99115  BuffManger::UpdateBuffGlobalAttr()
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xddd]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x10]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0xddd]
L0016  strb     wzr, [sp, #0xc]
L0017  ldr      x0, [x19, #0x10]
L0018  cbz      x0, L0056
L0019  ldr      x8, [x0]
L0020  ldp      x9, x1, [x8, #0x1e8]
L0021  blr      x9
L0022  cmp      w0, #3
L0023  b.eq     L0062
L0024  ldr      x8, [x19, #0x10]
L0025  cbz      x8, L0056
L0026  ldr      x8, [x8, #0x188]
L0027  cbz      x8, L0056
L0028  ldr      x20, [x8, #0x40]
L0029  cbz      x20, L0056
L0030  mov      x0, x20
L0031  mov      x1, xzr
L0032  bl       BattleGlobalAttrData::ClearData
L0033  ldr      x0, [x19, #0x28]
L0034  cbz      x0, L0056
L0035  ldr      w22, [x0, #0x18]
L0036  strb     wzr, [sp, #0xc]
L0037  cmp      w22, #1
L0038  b.lt     L0062
L0039  adrp     x23, ext_00241
L0040  ldr      x23, [x23, #0x10]
L0041  mov      w21, wzr
L0042  ldr      x2, [x23]
L0043  mov      w1, w21
L0044  bl       ext_00039
L0045  cbz      x0, L0056
L0046  ldr      x2, [x0, #0x38]
L0047  cbz      x2, L0051
L0048  add      x3, sp, #0xc
L0049  mov      x1, x20
L0050  bl       BuffManger::ImpactGlobalAttr
L0051  add      w21, w21, #1
L0052  cmp      w22, w21
L0053  b.eq     L0057
L0054  ldr      x0, [x19, #0x28]
L0055  cbnz     x0, L0042
L0056  bl       ext_00011
L0057  ldrb     w8, [sp, #0xc]
L0058  cbz      w8, L0062
L0059  ldr      x0, [x19, #0x10]
L0060  mov      x1, xzr
L0061  bl       ActorEntityEventHelper::SendActorAITaskChange
L0062  ldp      x19, x30, [sp, #0x30]
L0063  ldp      x21, x20, [sp, #0x20]
L0064  ldp      x23, x22, [sp, #0x10]
L0065  add      sp, sp, #0x40
L0066  ret

; 99116  BuffManger::ImpactGlobalAttr(data, cfg, hasChangeAIAttr)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0xdde]
L0006  mov      x19, x3
L0007  mov      x20, x2
L0008  mov      x21, x1
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00184
L0011  ldr      x0, [x0, #0x9a0]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x22, #0xdde]
L0015  cbz      x20, L0052
L0016  ldr      x8, [x20, #0x48]
L0017  cbz      x8, L0052
L0018  adrp     x24, ext_00184
L0019  ldr      x24, [x24, #0x9a0]
L0020  mov      x23, xzr
L0021  mov      w25, #1
L0022  ldr      w9, [x8, #0x18]
L0023  cmp      x23, w9, sxtw
L0024  b.ge     L0053
L0025  cmp      x23, x9
L0026  b.hs     L0058
L0027  add      x8, x8, x23, lsl #2
L0028  ldr      w22, [x8, #0x20]
L0029  cbz      w22, L0049
L0030  ldr      x0, [x24]
L0031  bl       ext_00030
L0032  cbz      x0, L0052
L0033  mov      w1, w22
L0034  mov      x2, xzr
L0035  bl       BuffConfigMgr::GetBuffGlobalAttrCfg
L0036  cbz      x0, L0049
L0037  cbz      x21, L0052
L0038  mov      x22, x0
L0039  mov      x0, x21
L0040  mov      x1, x22
L0041  mov      x2, xzr
L0042  bl       BattleGlobalAttrData::AddAttrData
L0043  ldr      x8, [x22, #0x18]
L0044  cbz      x8, L0052
L0045  ldrh     w8, [x8, #0x10]
L0046  cmp      w8, #0x71
L0047  b.ne     L0049
L0048  strb     w25, [x19]
L0049  ldr      x8, [x20, #0x48]
L0050  add      x23, x23, #1
L0051  cbnz     x8, L0022
L0052  bl       ext_00011
L0053  ldp      x19, x30, [sp, #0x30]
L0054  ldp      x21, x20, [sp, #0x20]
L0055  ldp      x23, x22, [sp, #0x10]
L0056  ldp      x25, x24, [sp], #0x40
L0057  ret
L0058  bl       ext_00012

; 99117  BuffManger::GetAllBuff(sb)
L0000  sub      sp, sp, #0x60
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x21, ext_00000
L0007  ldrb     w8, [x21, #0xddf]
L0008  mov      x19, x1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0028
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0x10]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00023
L0018  ldr      x0, [x0, #0xa68]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00241
L0021  ldr      x0, [x0, #0x250]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00241
L0024  ldr      x0, [x0, #0x258]
L0025  bl       ext_00002
L0026  mov      w8, #1
L0027  strb     w8, [x21, #0xddf]
L0028  str      wzr, [sp, #0xc]
L0029  ldr      x0, [x20, #0x28]
L0030  cbz      x0, L0112
L0031  adrp     x24, ext_00241
L0032  adrp     x25, ext_00023
L0033  adrp     x26, ext_00241
L0034  adrp     x27, ext_00241
L0035  ldr      x24, [x24, #0x10]
L0036  ldr      x25, [x25, #0xa68]
L0037  ldr      x26, [x26, #0x250]
L0038  ldr      x27, [x27, #0x258]
L0039  mov      w21, wzr
L0040  ldr      w8, [x0, #0x18]
L0041  cmp      w21, w8
L0042  b.ge     L0099
L0043  ldr      x2, [x24]
L0044  mov      w1, w21
L0045  bl       ext_00039
L0046  ldr      x8, [x25]
L0047  mov      x23, x0
L0048  mov      w1, #5
L0049  mov      x0, x8
L0050  bl       ext_00007
L0051  cbz      x23, L0112
L0052  mov      x22, x0
L0053  add      x0, x23, #0x14
L0054  mov      x1, xzr
L0055  bl       ext_00271
L0056  cbz      x22, L0112
L0057  ldr      w8, [x22, #0x18]
L0058  cbz      w8, L0111
L0059  cmp      w8, #1
L0060  str      x0, [x22, #0x20]
L0061  b.eq     L0111
L0062  ldr      x8, [x26]
L0063  add      x0, sp, #0xc
L0064  mov      x1, xzr
L0065  str      x8, [x22, #0x28]
L0066  ldr      w8, [x23, #0x10]
L0067  str      w8, [sp, #0xc]
L0068  bl       ext_00271
L0069  ldr      w8, [x22, #0x18]
L0070  cmp      w8, #2
L0071  b.ls     L0111
L0072  cmp      w8, #3
L0073  str      x0, [x22, #0x30]
L0074  b.eq     L0111
L0075  ldr      x8, [x27]
L0076  mov      x0, x23
L0077  str      x8, [x22, #0x38]
L0078  bl       BufferItem::get_StackMaxNum
L0079  str      w0, [sp, #0xc]
L0080  add      x0, sp, #0xc
L0081  mov      x1, xzr
L0082  bl       ext_00271
L0083  ldr      w8, [x22, #0x18]
L0084  cmp      w8, #4
L0085  b.ls     L0111
L0086  str      x0, [x22, #0x40]
L0087  mov      x0, x22
L0088  mov      x1, xzr
L0089  bl       ext_00272
L0090  cbz      x19, L0112
L0091  mov      x1, x0
L0092  mov      x0, x19
L0093  mov      x2, xzr
L0094  bl       ext_00273
L0095  ldr      x0, [x20, #0x28]
L0096  add      w21, w21, #1
L0097  cbnz     x0, L0040
L0098  b        L0112
L0099  cbz      x19, L0112
L0100  ldr      x8, [x19]
L0101  mov      x0, x19
L0102  ldp      x9, x1, [x8, #0x168]
L0103  blr      x9
L0104  ldp      x19, x30, [sp, #0x50]
L0105  ldp      x21, x20, [sp, #0x40]
L0106  ldp      x23, x22, [sp, #0x30]
L0107  ldp      x25, x24, [sp, #0x20]
L0108  ldp      x27, x26, [sp, #0x10]
L0109  add      sp, sp, #0x60
L0110  ret
L0111  bl       ext_00012
L0112  bl       ext_00011

; 99118  BuffManger::NotifyBuffStateChange(stateId, set)
L0000  ldr      x0, [x0, #0x10]
L0001  and      w2, w2, #1
L0002  mov      x3, xzr
L0003  b        ActorEntityEventHelper::SendBuffStateChanged

; 99119  BuffManger::ResetBuffState(arrayState)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0012
L0002  ldr      x8, [x1, #0x18]
L0003  cmp      w8, #1
L0004  b.lt     L0010
L0005  and      x8, x8, #0xffffffff
L0006  add      x9, x1, #0x20
L0007  subs     x8, x8, #1
L0008  strb     wzr, [x9], #1
L0009  b.ne     L0007
L0010  ldr      x30, [sp], #0x10
L0011  ret
L0012  bl       ext_00011

; 99120  BuffManger::CopyBuffState(dst, src)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x2, L0020
L0002  ldr      x9, [x2, #0x18]
L0003  cmp      w9, #1
L0004  b.lt     L0018
L0005  mov      x8, xzr
L0006  and      x9, x9, #0xffffffff
L0007  add      x10, x2, #0x20
L0008  add      x11, x1, #0x20
L0009  cbz      x1, L0020
L0010  ldr      w12, [x1, #0x18]
L0011  cmp      x8, x12
L0012  b.hs     L0021
L0013  ldrb     w12, [x10, x8]
L0014  strb     w12, [x11, x8]
L0015  add      x8, x8, #1
L0016  cmp      x9, x8
L0017  b.ne     L0009
L0018  ldr      x30, [sp], #0x10
L0019  ret
L0020  bl       ext_00011
L0021  bl       ext_00012

; 99121  BuffManger::RefreshBuffAttr()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xde0]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00241
L0008  ldr      x0, [x0, #8]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00241
L0011  ldr      x0, [x0, #0x10]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0xde0]
L0015  ldr      x0, [x19, #0x10]
L0016  cbz      x0, L0057
L0017  ldr      x8, [x0]
L0018  ldp      x9, x1, [x8, #0x1e8]
L0019  blr      x9
L0020  cmp      w0, #3
L0021  b.ne     L0026
L0022  ldp      x19, x30, [sp, #0x20]
L0023  ldp      x21, x20, [sp, #0x10]
L0024  ldp      x23, x22, [sp], #0x30
L0025  ret
L0026  ldr      x0, [x19, #0xc0]
L0027  cbz      x0, L0057
L0028  mov      x1, xzr
L0029  bl       ActorAttrImpactMgr::ClearImpact
L0030  ldr      x20, [x19, #0x28]
L0031  cbz      x20, L0057
L0032  ldr      w22, [x20, #0x18]
L0033  cmp      w22, #1
L0034  b.lt     L0050
L0035  adrp     x23, ext_00241
L0036  ldr      x23, [x23, #0x10]
L0037  mov      w21, wzr
L0038  ldr      x2, [x23]
L0039  mov      x0, x20
L0040  mov      w1, w21
L0041  bl       ext_00039
L0042  cbz      x0, L0057
L0043  ldr      x2, [x0, #0x70]
L0044  mov      x1, x0
L0045  mov      x0, x19
L0046  bl       BuffManger::HandleImpactBuffAttr
L0047  add      w21, w21, #1
L0048  cmp      w22, w21
L0049  b.ne     L0038
L0050  ldr      x0, [x19, #0xc0]
L0051  cbz      x0, L0057
L0052  ldp      x19, x30, [sp, #0x20]
L0053  ldp      x21, x20, [sp, #0x10]
L0054  mov      x1, xzr
L0055  ldp      x23, x22, [sp], #0x30
L0056  b        ActorAttrImpactMgr::SetDirty
L0057  bl       ext_00011

; 99122  BuffManger::HandleImpactBuffAttr(buff, additiveVal)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x22, ext_00000
L0006  ldrb     w8, [x22, #0xde1]
L0007  mov      x19, x2
L0008  mov      x21, x1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0016
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x22, #0xde1]
L0016  ldr      x8, [x20, #0x10]
L0017  cbz      x8, L0139
L0018  ldr      x8, [x8, #0x188]
L0019  cbz      x8, L0139
L0020  ldr      x8, [x8, #0x28]
L0021  cbz      x8, L0139
L0022  cbz      x21, L0139
L0023  ldr      x24, [x21, #0x38]
L0024  cbz      x24, L0123
L0025  ldr      x1, [x24, #0x38]
L0026  cbz      x1, L0139
L0027  ldr      x9, [x1, #0x18]
L0028  cbz      w9, L0140
L0029  ldr      x10, [x1, #0x20]
L0030  cbz      x10, L0139
L0031  ldrsh    w10, [x10, #0x10]
L0032  cmp      w10, #1
L0033  b.lt     L0123
L0034  ldr      w10, [x21, #0x40]
L0035  cmp      w10, #0xb
L0036  b.hi     L0129
L0037  mov      w11, #1
L0038  lsl      w10, w11, w10
L0039  mov      w11, #0x9a6
L0040  tst      w10, w11
L0041  b.eq     L0129
L0042  and      x9, x9, #0xffffffff
L0043  cmp      w9, #1
L0044  b.lt     L0123
L0045  adrp     x26, ext_00001
L0046  ldr      x21, [x8, #0x1b8]
L0047  ldr      x26, [x26, #0x698]
L0048  mov      x25, xzr
L0049  cmp      x25, w9, uxtw
L0050  b.hs     L0140
L0051  add      x8, x1, x25, lsl #3
L0052  ldr      x22, [x8, #0x20]
L0053  cbz      x22, L0117
L0054  ldrh     w8, [x22, #0x10]
L0055  cbz      w8, L0117
L0056  cmp      w8, #0xb
L0057  b.ne     L0111
L0058  ldr      x0, [x26]
L0059  ldr      w8, [x0, #0xe0]
L0060  cbnz     w8, L0062
L0061  bl       ext_00016
L0062  mov      w0, wzr
L0063  mov      x1, xzr
L0064  bl       FP::op_Implicit
L0065  mov      x1, x0
L0066  mov      x0, x21
L0067  mov      x2, xzr
L0068  bl       FP::op_GreaterThan
L0069  tbz      w0, #0, L0111
L0070  ldr      x0, [x26]
L0071  ldr      w8, [x0, #0xe0]
L0072  cbnz     w8, L0075
L0073  bl       ext_00016
L0074  ldr      x0, [x26]
L0075  ldr      x8, [x0, #0xb8]
L0076  mov      x0, x21
L0077  mov      x2, xzr
L0078  ldr      x1, [x8, #0x18]
L0079  bl       FP::op_GreaterThan
L0080  tbnz     w0, #0, L0117
L0081  ldr      x0, [x26]
L0082  ldr      x23, [x22, #0x18]
L0083  ldr      w8, [x0, #0xe0]
L0084  cbnz     w8, L0086
L0085  bl       ext_00016
L0086  mov      x0, x23
L0087  mov      x1, x19
L0088  mov      x2, xzr
L0089  bl       FP::op_Addition
L0090  ldr      x8, [x26]
L0091  mov      x23, x0
L0092  mov      x1, x21
L0093  mov      x2, xzr
L0094  ldr      x8, [x8, #0xb8]
L0095  ldr      x8, [x8, #0x18]
L0096  mov      x0, x8
L0097  bl       FP::op_Subtraction
L0098  mov      x1, x0
L0099  mov      x0, x23
L0100  mov      x2, xzr
L0101  bl       FP::op_Multiply
L0102  ldr      x8, [x20, #0xc0]
L0103  cbz      x8, L0139
L0104  ldrb     w2, [x22, #0x12]
L0105  ldrsh    w1, [x22, #0x10]
L0106  mov      x3, x0
L0107  mov      x0, x8
L0108  mov      x4, xzr
L0109  bl       ActorAttrImpactMgr::AddAttrImpact
L0110  b        L0117
L0111  ldr      x0, [x20, #0xc0]
L0112  cbz      x0, L0139
L0113  mov      x1, x22
L0114  mov      x2, x19
L0115  mov      x3, xzr
L0116  bl       ActorAttrImpactMgr::AddAttrImpact
L0117  ldr      x1, [x24, #0x38]
L0118  cbz      x1, L0139
L0119  ldr      w9, [x1, #0x18]
L0120  add      x25, x25, #1
L0121  cmp      x25, w9, sxtw
L0122  b.lt     L0049
L0123  ldp      x19, x30, [sp, #0x40]
L0124  ldp      x21, x20, [sp, #0x30]
L0125  ldp      x23, x22, [sp, #0x20]
L0126  ldp      x25, x24, [sp, #0x10]
L0127  ldr      x26, [sp], #0x50
L0128  ret
L0129  ldr      x0, [x20, #0xc0]
L0130  cbz      x0, L0139
L0131  mov      x2, x19
L0132  ldp      x19, x30, [sp, #0x40]
L0133  ldp      x21, x20, [sp, #0x30]
L0134  ldp      x23, x22, [sp, #0x20]
L0135  ldp      x25, x24, [sp, #0x10]
L0136  mov      x3, xzr
L0137  ldr      x26, [sp], #0x50
L0138  b        ActorAttrImpactMgr::AddAttrImpact
L0139  bl       ext_00011
L0140  bl       ext_00012

; 99123  BuffManger::StateIDCanControlReduce(stateID)
L0000  cmp      w1, #7
L0001  b.hi     L0009
L0002  mov      w8, #1
L0003  lsl      w8, w8, w1
L0004  mov      w9, #0xa6
L0005  tst      w8, w9
L0006  b.eq     L0009
L0007  mov      w0, #1
L0008  ret
L0009  cmp      w1, #8
L0010  cset     w8, eq
L0011  cmp      w1, #0xb
L0012  cset     w9, eq
L0013  orr      w0, w8, w9
L0014  ret

; 99124  BuffManger::ProcessDamage(target, damageInfo)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xde2]
L0005  mov      x19, x2
L0006  mov      x20, x1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0x10]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x22, #0xde2]
L0017  ldr      x0, [x21, #0x28]
L0018  cbz      x0, L0039
L0019  adrp     x23, ext_00241
L0020  ldr      x23, [x23, #0x10]
L0021  mov      w22, wzr
L0022  ldr      w8, [x0, #0x18]
L0023  cmp      w22, w8
L0024  b.ge     L0040
L0025  ldr      x2, [x23]
L0026  mov      w1, w22
L0027  bl       ext_00039
L0028  cbz      x0, L0039
L0029  ldr      x0, [x0, #0x98]
L0030  cbz      x0, L0036
L0031  ldr      x8, [x0]
L0032  mov      x1, x20
L0033  mov      x2, x19
L0034  ldp      x9, x3, [x8, #0x1d8]
L0035  blr      x9
L0036  ldr      x0, [x21, #0x28]
L0037  add      w22, w22, #1
L0038  cbnz     x0, L0022
L0039  bl       ext_00011
L0040  ldp      x19, x30, [sp, #0x20]
L0041  ldp      x21, x20, [sp, #0x10]
L0042  ldp      x23, x22, [sp], #0x30
L0043  ret

; 99125  BuffManger::GetTargetHPJudgePercent(hpPercent)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xde3]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00137
L0011  ldr      x0, [x0, #0x3f0]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0xde3]
L0015  ldr      x8, [x20, #0x98]
L0016  cbz      x8, L0043
L0017  ldr      w8, [x8, #0x18]
L0018  cmp      w8, #1
L0019  b.lt     L0039
L0020  adrp     x21, ext_00001
L0021  ldr      x21, [x21, #0x698]
L0022  ldr      x20, [x20, #0xa0]
L0023  ldr      x0, [x21]
L0024  ldr      w8, [x0, #0xe0]
L0025  cbnz     w8, L0027
L0026  bl       ext_00016
L0027  mov      x0, x19
L0028  mov      x1, x20
L0029  mov      x2, xzr
L0030  bl       FP::op_GreaterThanOrEqual
L0031  tbz      w0, #0, L0039
L0032  ldr      x0, [x21]
L0033  ldr      w8, [x0, #0xe0]
L0034  cbnz     w8, L0037
L0035  bl       ext_00016
L0036  ldr      x0, [x21]
L0037  ldr      x8, [x0, #0xb8]
L0038  ldr      x19, [x8, #0x18]
L0039  mov      x0, x19
L0040  ldp      x19, x30, [sp, #0x10]
L0041  ldp      x21, x20, [sp], #0x20
L0042  ret
L0043  bl       ext_00011

; 99126  BuffManger::ProcessBuffDotCaster(damageInfo, impactType, buffID)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0xde4]
L0006  mov      w19, w3
L0007  mov      w20, w2
L0008  mov      x21, x1
L0009  mov      x22, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0x10]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x23, #0xde4]
L0019  ldr      x0, [x22, #0x28]
L0020  cbz      x0, L0043
L0021  adrp     x24, ext_00241
L0022  ldr      x24, [x24, #0x10]
L0023  mov      w23, wzr
L0024  ldr      w8, [x0, #0x18]
L0025  cmp      w23, w8
L0026  b.ge     L0044
L0027  ldr      x2, [x24]
L0028  mov      w1, w23
L0029  bl       ext_00039
L0030  cbz      x0, L0043
L0031  ldr      x0, [x0, #0x98]
L0032  cbz      x0, L0040
L0033  ldr      x8, [x0]
L0034  mov      x1, x21
L0035  mov      w2, w20
L0036  mov      w3, w19
L0037  ldr      x9, [x8, #0x208]
L0038  ldr      x4, [x8, #0x210]
L0039  blr      x9
L0040  ldr      x0, [x22, #0x28]
L0041  add      w23, w23, #1
L0042  cbnz     x0, L0024
L0043  bl       ext_00011
L0044  ldp      x19, x30, [sp, #0x30]
L0045  ldp      x21, x20, [sp, #0x20]
L0046  ldp      x23, x22, [sp, #0x10]
L0047  ldr      x24, [sp], #0x40
L0048  ret

; 99127  BuffManger::ProcessBuffDotOwner(damageInfo, impactType, buffID)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0xde5]
L0006  mov      w19, w3
L0007  mov      w20, w2
L0008  mov      x21, x1
L0009  mov      x22, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0x10]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x23, #0xde5]
L0019  ldr      x0, [x22, #0x28]
L0020  cbz      x0, L0042
L0021  adrp     x24, ext_00241
L0022  ldr      x24, [x24, #0x10]
L0023  mov      w23, wzr
L0024  ldr      w8, [x0, #0x18]
L0025  cmp      w23, w8
L0026  b.ge     L0043
L0027  ldr      x2, [x24]
L0028  mov      w1, w23
L0029  bl       ext_00039
L0030  cbz      x0, L0042
L0031  ldr      x0, [x0, #0x98]
L0032  cbz      x0, L0039
L0033  ldr      x8, [x0]
L0034  mov      x1, x21
L0035  mov      w2, w20
L0036  mov      w3, w19
L0037  ldp      x9, x4, [x8, #0x1f8]
L0038  blr      x9
L0039  ldr      x0, [x22, #0x28]
L0040  add      w23, w23, #1
L0041  cbnz     x0, L0024
L0042  bl       ext_00011
L0043  ldp      x19, x30, [sp, #0x30]
L0044  ldp      x21, x20, [sp, #0x20]
L0045  ldp      x23, x22, [sp, #0x10]
L0046  ldr      x24, [sp], #0x40
L0047  ret

; 99128  BuffManger::ProcessBuffDotCasterLeftHpReviseDamage(damageInfo, impactType, buffID)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0xde6]
L0006  mov      w19, w3
L0007  mov      w20, w2
L0008  mov      x21, x1
L0009  mov      x22, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0x10]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x23, #0xde6]
L0019  ldr      x0, [x22, #0x28]
L0020  cbz      x0, L0043
L0021  adrp     x24, ext_00241
L0022  ldr      x24, [x24, #0x10]
L0023  mov      w23, wzr
L0024  ldr      w8, [x0, #0x18]
L0025  cmp      w23, w8
L0026  b.ge     L0044
L0027  ldr      x2, [x24]
L0028  mov      w1, w23
L0029  bl       ext_00039
L0030  cbz      x0, L0043
L0031  ldr      x0, [x0, #0x98]
L0032  cbz      x0, L0040
L0033  ldr      x8, [x0]
L0034  mov      x1, x21
L0035  mov      w2, w20
L0036  mov      w3, w19
L0037  ldr      x9, [x8, #0x218]
L0038  ldr      x4, [x8, #0x220]
L0039  blr      x9
L0040  ldr      x0, [x22, #0x28]
L0041  add      w23, w23, #1
L0042  cbnz     x0, L0024
L0043  bl       ext_00011
L0044  ldp      x19, x30, [sp, #0x30]
L0045  ldp      x21, x20, [sp, #0x20]
L0046  ldp      x23, x22, [sp, #0x10]
L0047  ldr      x24, [sp], #0x40
L0048  ret

; 99129  BuffManger::ProcessBuffDotOwnerLeftHpReviseDamage(damageInfo, impactType, buffID)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0xde7]
L0006  mov      w19, w3
L0007  mov      w20, w2
L0008  mov      x21, x1
L0009  mov      x22, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0x10]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x23, #0xde7]
L0019  ldr      x0, [x22, #0x28]
L0020  cbz      x0, L0043
L0021  adrp     x24, ext_00241
L0022  ldr      x24, [x24, #0x10]
L0023  mov      w23, wzr
L0024  ldr      w8, [x0, #0x18]
L0025  cmp      w23, w8
L0026  b.ge     L0044
L0027  ldr      x2, [x24]
L0028  mov      w1, w23
L0029  bl       ext_00039
L0030  cbz      x0, L0043
L0031  ldr      x0, [x0, #0x98]
L0032  cbz      x0, L0040
L0033  ldr      x8, [x0]
L0034  mov      x1, x21
L0035  mov      w2, w20
L0036  mov      w3, w19
L0037  ldr      x9, [x8, #0x228]
L0038  ldr      x4, [x8, #0x230]
L0039  blr      x9
L0040  ldr      x0, [x22, #0x28]
L0041  add      w23, w23, #1
L0042  cbnz     x0, L0024
L0043  bl       ext_00011
L0044  ldp      x19, x30, [sp, #0x30]
L0045  ldp      x21, x20, [sp, #0x20]
L0046  ldp      x23, x22, [sp, #0x10]
L0047  ldr      x24, [sp], #0x40
L0048  ret

; 99130  BuffManger::ProcessBeDamage(caster, damageInfo)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xde8]
L0005  mov      x19, x2
L0006  mov      x20, x1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0x10]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x22, #0xde8]
L0017  ldr      x0, [x21, #0x28]
L0018  cbz      x0, L0039
L0019  adrp     x23, ext_00241
L0020  ldr      x23, [x23, #0x10]
L0021  mov      w22, wzr
L0022  ldr      w8, [x0, #0x18]
L0023  cmp      w22, w8
L0024  b.ge     L0040
L0025  ldr      x2, [x23]
L0026  mov      w1, w22
L0027  bl       ext_00039
L0028  cbz      x0, L0039
L0029  ldr      x0, [x0, #0x98]
L0030  cbz      x0, L0036
L0031  ldr      x8, [x0]
L0032  mov      x1, x20
L0033  mov      x2, x19
L0034  ldp      x9, x3, [x8, #0x1e8]
L0035  blr      x9
L0036  ldr      x0, [x21, #0x28]
L0037  add      w22, w22, #1
L0038  cbnz     x0, L0022
L0039  bl       ext_00011
L0040  ldp      x19, x30, [sp, #0x20]
L0041  ldp      x21, x20, [sp, #0x10]
L0042  ldp      x23, x22, [sp], #0x30
L0043  ret

; 99131  BuffManger::ProcessCritRatio(target, ratio)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xde9]
L0005  mov      x19, x2
L0006  mov      x20, x1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0x10]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x22, #0xde9]
L0017  ldr      x0, [x21, #0x28]
L0018  cbz      x0, L0040
L0019  adrp     x23, ext_00241
L0020  ldr      x23, [x23, #0x10]
L0021  mov      w22, wzr
L0022  ldr      w8, [x0, #0x18]
L0023  cmp      w22, w8
L0024  b.ge     L0041
L0025  ldr      x2, [x23]
L0026  mov      w1, w22
L0027  bl       ext_00039
L0028  cbz      x0, L0040
L0029  ldr      x0, [x0, #0x98]
L0030  cbz      x0, L0037
L0031  ldr      x8, [x0]
L0032  mov      x1, x20
L0033  mov      x2, x19
L0034  ldr      x9, [x8, #0x238]
L0035  ldr      x3, [x8, #0x240]
L0036  blr      x9
L0037  ldr      x0, [x21, #0x28]
L0038  add      w22, w22, #1
L0039  cbnz     x0, L0022
L0040  bl       ext_00011
L0041  ldp      x19, x30, [sp, #0x20]
L0042  ldp      x21, x20, [sp, #0x10]
L0043  ldp      x23, x22, [sp], #0x30
L0044  ret

; 99132  BuffManger::ProcessCritDamage(target, ratio)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xdea]
L0005  mov      x19, x2
L0006  mov      x20, x1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0x10]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x22, #0xdea]
L0017  ldr      x0, [x21, #0x28]
L0018  cbz      x0, L0040
L0019  adrp     x23, ext_00241
L0020  ldr      x23, [x23, #0x10]
L0021  mov      w22, wzr
L0022  ldr      w8, [x0, #0x18]
L0023  cmp      w22, w8
L0024  b.ge     L0041
L0025  ldr      x2, [x23]
L0026  mov      w1, w22
L0027  bl       ext_00039
L0028  cbz      x0, L0040
L0029  ldr      x0, [x0, #0x98]
L0030  cbz      x0, L0037
L0031  ldr      x8, [x0]
L0032  mov      x1, x20
L0033  mov      x2, x19
L0034  ldr      x9, [x8, #0x248]
L0035  ldr      x3, [x8, #0x250]
L0036  blr      x9
L0037  ldr      x0, [x21, #0x28]
L0038  add      w22, w22, #1
L0039  cbnz     x0, L0022
L0040  bl       ext_00011
L0041  ldp      x19, x30, [sp, #0x20]
L0042  ldp      x21, x20, [sp, #0x10]
L0043  ldp      x23, x22, [sp], #0x30
L0044  ret

; 99133  BuffManger::ProcessDamageAdditiveRate(target, ratio)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xdeb]
L0005  mov      x19, x2
L0006  mov      x20, x1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0x10]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x22, #0xdeb]
L0017  ldr      x0, [x21, #0x28]
L0018  cbz      x0, L0040
L0019  adrp     x23, ext_00241
L0020  ldr      x23, [x23, #0x10]
L0021  mov      w22, wzr
L0022  ldr      w8, [x0, #0x18]
L0023  cmp      w22, w8
L0024  b.ge     L0041
L0025  ldr      x2, [x23]
L0026  mov      w1, w22
L0027  bl       ext_00039
L0028  cbz      x0, L0040
L0029  ldr      x0, [x0, #0x98]
L0030  cbz      x0, L0037
L0031  ldr      x8, [x0]
L0032  mov      x1, x20
L0033  mov      x2, x19
L0034  ldr      x9, [x8, #0x258]
L0035  ldr      x3, [x8, #0x260]
L0036  blr      x9
L0037  ldr      x0, [x21, #0x28]
L0038  add      w22, w22, #1
L0039  cbnz     x0, L0022
L0040  bl       ext_00011
L0041  ldp      x19, x30, [sp, #0x20]
L0042  ldp      x21, x20, [sp, #0x10]
L0043  ldp      x23, x22, [sp], #0x30
L0044  ret

; 99134  BuffManger::ProcessProfoundMeaningRatio(target, ratio)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xdec]
L0005  mov      x19, x2
L0006  mov      x20, x1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0x10]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x22, #0xdec]
L0017  ldr      x0, [x21, #0x28]
L0018  cbz      x0, L0040
L0019  adrp     x23, ext_00241
L0020  ldr      x23, [x23, #0x10]
L0021  mov      w22, wzr
L0022  ldr      w8, [x0, #0x18]
L0023  cmp      w22, w8
L0024  b.ge     L0041
L0025  ldr      x2, [x23]
L0026  mov      w1, w22
L0027  bl       ext_00039
L0028  cbz      x0, L0040
L0029  ldr      x0, [x0, #0x98]
L0030  cbz      x0, L0037
L0031  ldr      x8, [x0]
L0032  mov      x1, x20
L0033  mov      x2, x19
L0034  ldr      x9, [x8, #0x268]
L0035  ldr      x3, [x8, #0x270]
L0036  blr      x9
L0037  ldr      x0, [x21, #0x28]
L0038  add      w22, w22, #1
L0039  cbnz     x0, L0022
L0040  bl       ext_00011
L0041  ldp      x19, x30, [sp, #0x20]
L0042  ldp      x21, x20, [sp, #0x10]
L0043  ldp      x23, x22, [sp], #0x30
L0044  ret

; 99135  BuffManger::ProcessDamageReduceRatio(target, ratio)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xded]
L0005  mov      x19, x2
L0006  mov      x20, x1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0x10]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x22, #0xded]
L0017  ldr      x0, [x21, #0x28]
L0018  cbz      x0, L0040
L0019  adrp     x23, ext_00241
L0020  ldr      x23, [x23, #0x10]
L0021  mov      w22, wzr
L0022  ldr      w8, [x0, #0x18]
L0023  cmp      w22, w8
L0024  b.ge     L0041
L0025  ldr      x2, [x23]
L0026  mov      w1, w22
L0027  bl       ext_00039
L0028  cbz      x0, L0040
L0029  ldr      x0, [x0, #0x98]
L0030  cbz      x0, L0037
L0031  ldr      x8, [x0]
L0032  mov      x1, x20
L0033  mov      x2, x19
L0034  ldr      x9, [x8, #0x278]
L0035  ldr      x3, [x8, #0x280]
L0036  blr      x9
L0037  ldr      x0, [x21, #0x28]
L0038  add      w22, w22, #1
L0039  cbnz     x0, L0022
L0040  bl       ext_00011
L0041  ldp      x19, x30, [sp, #0x20]
L0042  ldp      x21, x20, [sp, #0x10]
L0043  ldp      x23, x22, [sp], #0x30
L0044  ret

; 99136  BuffManger::ProcessCollateralDamage(target, ratio)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xdee]
L0005  mov      x19, x2
L0006  mov      x20, x1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0x10]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x22, #0xdee]
L0017  ldr      x0, [x21, #0x28]
L0018  cbz      x0, L0040
L0019  adrp     x23, ext_00241
L0020  ldr      x23, [x23, #0x10]
L0021  mov      w22, wzr
L0022  ldr      w8, [x0, #0x18]
L0023  cmp      w22, w8
L0024  b.ge     L0041
L0025  ldr      x2, [x23]
L0026  mov      w1, w22
L0027  bl       ext_00039
L0028  cbz      x0, L0040
L0029  ldr      x0, [x0, #0x98]
L0030  cbz      x0, L0037
L0031  ldr      x8, [x0]
L0032  mov      x1, x20
L0033  mov      x2, x19
L0034  ldr      x9, [x8, #0x288]
L0035  ldr      x3, [x8, #0x290]
L0036  blr      x9
L0037  ldr      x0, [x21, #0x28]
L0038  add      w22, w22, #1
L0039  cbnz     x0, L0022
L0040  bl       ext_00011
L0041  ldp      x19, x30, [sp, #0x20]
L0042  ldp      x21, x20, [sp, #0x10]
L0043  ldp      x23, x22, [sp], #0x30
L0044  ret

; 99137  BuffManger::ProcessPrecisionDamage(target, damageInfo)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xdef]
L0005  mov      x19, x2
L0006  mov      x20, x1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0x10]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x22, #0xdef]
L0017  ldr      x0, [x21, #0x28]
L0018  cbz      x0, L0040
L0019  adrp     x23, ext_00241
L0020  ldr      x23, [x23, #0x10]
L0021  mov      w22, wzr
L0022  ldr      w8, [x0, #0x18]
L0023  cmp      w22, w8
L0024  b.ge     L0041
L0025  ldr      x2, [x23]
L0026  mov      w1, w22
L0027  bl       ext_00039
L0028  cbz      x0, L0040
L0029  ldr      x0, [x0, #0x98]
L0030  cbz      x0, L0037
L0031  ldr      x8, [x0]
L0032  mov      x1, x20
L0033  mov      x2, x19
L0034  ldr      x9, [x8, #0x298]
L0035  ldr      x3, [x8, #0x2a0]
L0036  blr      x9
L0037  ldr      x0, [x21, #0x28]
L0038  add      w22, w22, #1
L0039  cbnz     x0, L0022
L0040  bl       ext_00011
L0041  ldp      x19, x30, [sp, #0x20]
L0042  ldp      x21, x20, [sp, #0x10]
L0043  ldp      x23, x22, [sp], #0x30
L0044  ret

; 99138  BuffManger::ProcessReverseBuffTriggerIntervalCaster(buffId, attrConfig, rate, stayfont)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x24, ext_00000
L0006  ldrb     w8, [x24, #0xdf0]
L0007  mov      x19, x4
L0008  mov      x20, x3
L0009  mov      x21, x2
L0010  mov      w22, w1
L0011  mov      x23, x0
L0012  tbnz     w8, #0, L0021
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00241
L0017  ldr      x0, [x0, #0x10]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x24, #0xdf0]
L0021  strb     wzr, [sp, #0xc]
L0022  ldr      x0, [x23, #0x28]
L0023  cbz      x0, L0051
L0024  adrp     x25, ext_00241
L0025  ldr      x25, [x25, #0x10]
L0026  mov      w24, wzr
L0027  mov      w26, #1
L0028  ldr      w8, [x0, #0x18]
L0029  cmp      w24, w8
L0030  b.ge     L0052
L0031  ldr      x2, [x25]
L0032  mov      w1, w24
L0033  bl       ext_00039
L0034  cbz      x0, L0051
L0035  ldr      x0, [x0, #0x98]
L0036  cbz      x0, L0048
L0037  ldr      x8, [x0]
L0038  add      x4, sp, #0xc
L0039  mov      w1, w22
L0040  mov      x2, x21
L0041  ldr      x9, [x8, #0x2a8]
L0042  ldr      x5, [x8, #0x2b0]
L0043  mov      x3, x20
L0044  blr      x9
L0045  ldrb     w8, [sp, #0xc]
L0046  cbz      w8, L0048
L0047  strb     w26, [x19]
L0048  ldr      x0, [x23, #0x28]
L0049  add      w24, w24, #1
L0050  cbnz     x0, L0028
L0051  bl       ext_00011
L0052  ldp      x19, x30, [sp, #0x40]
L0053  ldp      x21, x20, [sp, #0x30]
L0054  ldp      x23, x22, [sp, #0x20]
L0055  ldp      x25, x24, [sp, #0x10]
L0056  ldr      x26, [sp], #0x50
L0057  ret

; 99139  BuffManger::ProcessReverseBuffTriggerIntervalOwner(buffId, attrConfig, rate, stayfont)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x24, ext_00000
L0006  ldrb     w8, [x24, #0xdf1]
L0007  mov      x19, x4
L0008  mov      x20, x3
L0009  mov      x21, x2
L0010  mov      w22, w1
L0011  mov      x23, x0
L0012  tbnz     w8, #0, L0021
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00241
L0017  ldr      x0, [x0, #0x10]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x24, #0xdf1]
L0021  strb     wzr, [sp, #0xc]
L0022  ldr      x0, [x23, #0x28]
L0023  cbz      x0, L0051
L0024  adrp     x25, ext_00241
L0025  ldr      x25, [x25, #0x10]
L0026  mov      w24, wzr
L0027  mov      w26, #1
L0028  ldr      w8, [x0, #0x18]
L0029  cmp      w24, w8
L0030  b.ge     L0052
L0031  ldr      x2, [x25]
L0032  mov      w1, w24
L0033  bl       ext_00039
L0034  cbz      x0, L0051
L0035  ldr      x0, [x0, #0x98]
L0036  cbz      x0, L0048
L0037  ldr      x8, [x0]
L0038  add      x4, sp, #0xc
L0039  mov      w1, w22
L0040  mov      x2, x21
L0041  ldr      x9, [x8, #0x2b8]
L0042  ldr      x5, [x8, #0x2c0]
L0043  mov      x3, x20
L0044  blr      x9
L0045  ldrb     w8, [sp, #0xc]
L0046  cbz      w8, L0048
L0047  strb     w26, [x19]
L0048  ldr      x0, [x23, #0x28]
L0049  add      w24, w24, #1
L0050  cbnz     x0, L0028
L0051  bl       ext_00011
L0052  ldp      x19, x30, [sp, #0x40]
L0053  ldp      x21, x20, [sp, #0x30]
L0054  ldp      x23, x22, [sp, #0x20]
L0055  ldp      x25, x24, [sp, #0x10]
L0056  ldr      x26, [sp], #0x50
L0057  ret

; 99140  BuffManger::ProcessReviseBuffTime(buffId, baseConfig, durTime)
L0000  sub      sp, sp, #0x50
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x23, ext_00000
L0006  adrp     x24, ext_00001
L0007  ldrb     w8, [x23, #0xdf2]
L0008  ldr      x24, [x24, #0x698]
L0009  mov      x19, x3
L0010  mov      x20, x2
L0011  mov      w21, w1
L0012  mov      x22, x0
L0013  tbnz     w8, #0, L0025
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x698]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00241
L0018  ldr      x0, [x0, #8]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00241
L0021  ldr      x0, [x0, #0x10]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x23, #0xdf2]
L0025  ldr      x0, [x24]
L0026  stp      xzr, xzr, [sp]
L0027  ldr      w8, [x0, #0xe0]
L0028  cbnz     w8, L0031
L0029  bl       ext_00016
L0030  ldr      x0, [x24]
L0031  ldr      x8, [x0, #0xb8]
L0032  ldr      x9, [x8, #0x30]
L0033  ldr      x8, [x8, #0x18]
L0034  stp      x8, x9, [sp]
L0035  ldr      x0, [x22, #0x28]
L0036  cbz      x0, L0060
L0037  adrp     x25, ext_00241
L0038  ldr      x25, [x25, #0x10]
L0039  mov      w23, wzr
L0040  ldr      w8, [x0, #0x18]
L0041  cmp      w23, w8
L0042  b.ge     L0061
L0043  ldr      x2, [x25]
L0044  mov      w1, w23
L0045  bl       ext_00039
L0046  cbz      x0, L0060
L0047  ldr      x0, [x0, #0x98]
L0048  cbz      x0, L0057
L0049  ldr      x8, [x0]
L0050  add      x3, sp, #8
L0051  mov      x4, sp
L0052  mov      w1, w21
L0053  ldr      x9, [x8, #0x2c8]
L0054  ldr      x5, [x8, #0x2d0]
L0055  mov      x2, x20
L0056  blr      x9
L0057  ldr      x0, [x22, #0x28]
L0058  add      w23, w23, #1
L0059  cbnz     x0, L0040
L0060  bl       ext_00011
L0061  ldr      x0, [x24]
L0062  ldr      x20, [sp]
L0063  ldr      w8, [x0, #0xe0]
L0064  cbnz     w8, L0066
L0065  bl       ext_00016
L0066  mov      x0, x19
L0067  mov      x1, x20
L0068  mov      x2, xzr
L0069  bl       FP::op_Multiply
L0070  ldr      x1, [sp, #8]
L0071  mov      x2, xzr
L0072  bl       FP::op_Addition
L0073  ldr      x8, [x24]
L0074  mov      x2, xzr
L0075  mov      x19, x0
L0076  ldr      x8, [x8, #0xb8]
L0077  ldr      x1, [x8, #0x30]
L0078  bl       FP::op_LessThan
L0079  tbz      w0, #0, L0087
L0080  ldr      x0, [x24]
L0081  ldr      w8, [x0, #0xe0]
L0082  cbnz     w8, L0085
L0083  bl       ext_00016
L0084  ldr      x0, [x24]
L0085  ldr      x8, [x0, #0xb8]
L0086  ldr      x19, [x8, #0x30]
L0087  mov      x0, x19
L0088  ldp      x19, x30, [sp, #0x40]
L0089  ldp      x21, x20, [sp, #0x30]
L0090  ldp      x23, x22, [sp, #0x20]
L0091  ldp      x25, x24, [sp, #0x10]
L0092  add      sp, sp, #0x50
L0093  ret

; 99141  BuffManger::ReviseCurrentBuffTimeByFunc(sourceItem)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xdf3]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x10]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xdf3]
L0016  ldr      x0, [x20, #0x28]
L0017  cbz      x0, L0033
L0018  adrp     x22, ext_00241
L0019  ldr      x22, [x22, #0x10]
L0020  mov      w21, wzr
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w21, w8
L0023  b.ge     L0034
L0024  ldr      x2, [x22]
L0025  mov      w1, w21
L0026  bl       ext_00039
L0027  mov      x1, x0
L0028  mov      x2, x19
L0029  bl       BuffManger::ReviseCurrentBuffTimeByFunc
L0030  ldr      x0, [x20, #0x28]
L0031  add      w21, w21, #1
L0032  cbnz     x0, L0021
L0033  bl       ext_00011
L0034  ldp      x19, x30, [sp, #0x20]
L0035  ldp      x21, x20, [sp, #0x10]
L0036  ldr      x22, [sp], #0x30
L0037  ret

; 99142  BuffManger::ReviseCurrentBuffTimeByFunc(buffItem, sourceItem)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xdf4]
L0005  mov      x19, x2
L0006  mov      x21, x1
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x10]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0xdf4]
L0016  cbz      x21, L0039
L0017  cmp      x21, x19
L0018  b.eq     L0039
L0019  ldr      x20, [x21, #0xa0]
L0020  cbz      x20, L0043
L0021  ldr      w8, [x20, #0x18]
L0022  cmp      w8, #1
L0023  b.lt     L0043
L0024  adrp     x22, ext_00241
L0025  ldr      x22, [x22, #0x10]
L0026  mov      w21, wzr
L0027  ldr      x2, [x22]
L0028  mov      x0, x20
L0029  mov      w1, w21
L0030  bl       ext_00039
L0031  cmp      x0, x19
L0032  b.eq     L0035
L0033  cbz      x0, L0048
L0034  bl       BufferItem::RefreshDurTimeByReviseBuffTime
L0035  ldr      w8, [x20, #0x18]
L0036  add      w21, w21, #1
L0037  cmp      w21, w8
L0038  b.lt     L0027
L0039  ldp      x19, x30, [sp, #0x20]
L0040  ldp      x21, x20, [sp, #0x10]
L0041  ldr      x22, [sp], #0x30
L0042  ret
L0043  mov      x0, x21
L0044  ldp      x19, x30, [sp, #0x20]
L0045  ldp      x21, x20, [sp, #0x10]
L0046  ldr      x22, [sp], #0x30
L0047  b        BufferItem::RefreshDurTimeByReviseBuffTime
L0048  bl       ext_00011

; 99143  BuffManger::IsCanDontConsumeBullets()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xdf5]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00241
L0007  ldr      x0, [x0, #8]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0x10]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xdf5]
L0014  ldr      x0, [x19, #0x28]
L0015  cbz      x0, L0036
L0016  adrp     x21, ext_00241
L0017  ldr      x21, [x21, #0x10]
L0018  mov      w20, wzr
L0019  ldr      w8, [x0, #0x18]
L0020  cmp      w20, w8
L0021  b.ge     L0037
L0022  ldr      x2, [x21]
L0023  mov      w1, w20
L0024  bl       ext_00039
L0025  cbz      x0, L0036
L0026  ldr      x0, [x0, #0x98]
L0027  cbz      x0, L0033
L0028  ldr      x8, [x0]
L0029  ldr      x9, [x8, #0x2f8]
L0030  ldr      x1, [x8, #0x300]
L0031  blr      x9
L0032  tbnz     w0, #0, L0039
L0033  ldr      x0, [x19, #0x28]
L0034  add      w20, w20, #1
L0035  cbnz     x0, L0019
L0036  bl       ext_00011
L0037  mov      w0, wzr
L0038  b        L0040
L0039  mov      w0, #1
L0040  ldp      x19, x30, [sp, #0x10]
L0041  ldp      x21, x20, [sp], #0x20
L0042  ret

; 99144  BuffManger::ProcessSaveDamage(damageInfo)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xdf6]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x10]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xdf6]
L0016  ldr      x0, [x20, #0x28]
L0017  cbz      x0, L0039
L0018  adrp     x22, ext_00241
L0019  ldr      x22, [x22, #0x10]
L0020  mov      w21, wzr
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w21, w8
L0023  b.ge     L0040
L0024  ldr      x2, [x22]
L0025  mov      w1, w21
L0026  bl       ext_00039
L0027  cbz      x0, L0039
L0028  ldr      x0, [x0, #0x98]
L0029  cbz      x0, L0036
L0030  ldr      x8, [x0]
L0031  mov      x1, x19
L0032  ldr      x9, [x8, #0x348]
L0033  ldr      x2, [x8, #0x350]
L0034  blr      x9
L0035  tbnz     w0, #0, L0042
L0036  ldr      x0, [x20, #0x28]
L0037  add      w21, w21, #1
L0038  cbnz     x0, L0021
L0039  bl       ext_00011
L0040  mov      w0, wzr
L0041  b        L0043
L0042  mov      w0, #1
L0043  ldp      x19, x30, [sp, #0x20]
L0044  ldp      x21, x20, [sp, #0x10]
L0045  ldr      x22, [sp], #0x30
L0046  ret

; 99145  BuffManger::GetDoubleHitData(isCopyDoubleHitSkill)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xdf7]
L0005  mov      w21, w1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x10]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0xdf7]
L0016  ldr      x0, [x19, #0x28]
L0017  cbz      x0, L0040
L0018  adrp     x22, ext_00241
L0019  ldr      x22, [x22, #0x10]
L0020  mov      w20, wzr
L0021  and      w21, w21, #1
L0022  ldr      w8, [x0, #0x18]
L0023  cmp      w20, w8
L0024  b.ge     L0041
L0025  ldr      x2, [x22]
L0026  mov      w1, w20
L0027  bl       ext_00039
L0028  cbz      x0, L0040
L0029  ldr      x0, [x0, #0x98]
L0030  cbz      x0, L0037
L0031  ldr      x8, [x0]
L0032  mov      w1, w21
L0033  ldr      x9, [x8, #0x358]
L0034  ldr      x2, [x8, #0x360]
L0035  blr      x9
L0036  cbnz     x0, L0042
L0037  ldr      x0, [x19, #0x28]
L0038  add      w20, w20, #1
L0039  cbnz     x0, L0022
L0040  bl       ext_00011
L0041  mov      x0, xzr
L0042  ldp      x19, x30, [sp, #0x20]
L0043  ldp      x21, x20, [sp, #0x10]
L0044  ldr      x22, [sp], #0x30
L0045  ret

; 99146  BuffManger::GetRevertIdleAITimeRate()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x22, ext_00001
L0005  ldrb     w8, [x20, #0xdf8]
L0006  ldr      x22, [x22, #0x698]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00241
L0016  ldr      x0, [x0, #0x10]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x20, #0xdf8]
L0020  ldr      x8, [x22]
L0021  ldr      w9, [x8, #0xe0]
L0022  cbnz     w9, L0026
L0023  mov      x0, x8
L0024  bl       ext_00016
L0025  ldr      x8, [x22]
L0026  ldr      x0, [x19, #0x28]
L0027  cbz      x0, L0062
L0028  ldr      x8, [x8, #0xb8]
L0029  adrp     x23, ext_00241
L0030  mov      w20, wzr
L0031  ldr      x21, [x8, #0x30]
L0032  ldr      x23, [x23, #0x10]
L0033  ldr      w8, [x0, #0x18]
L0034  cmp      w20, w8
L0035  b.ge     L0063
L0036  ldr      x2, [x23]
L0037  mov      w1, w20
L0038  bl       ext_00039
L0039  cbz      x0, L0062
L0040  ldr      x0, [x0, #0x98]
L0041  cbz      x0, L0059
L0042  ldr      x8, [x0]
L0043  ldr      x9, [x8, #0x368]
L0044  ldr      x1, [x8, #0x370]
L0045  blr      x9
L0046  ldr      x8, [x22]
L0047  mov      x21, x0
L0048  ldr      w9, [x8, #0xe0]
L0049  cbnz     w9, L0053
L0050  mov      x0, x8
L0051  bl       ext_00016
L0052  ldr      x8, [x22]
L0053  ldr      x8, [x8, #0xb8]
L0054  mov      x0, x21
L0055  mov      x2, xzr
L0056  ldr      x1, [x8, #0x30]
L0057  bl       FP::op_GreaterThan
L0058  tbnz     w0, #0, L0063
L0059  ldr      x0, [x19, #0x28]
L0060  add      w20, w20, #1
L0061  cbnz     x0, L0033
L0062  bl       ext_00011
L0063  mov      x0, x21
L0064  ldp      x19, x30, [sp, #0x20]
L0065  ldp      x21, x20, [sp, #0x10]
L0066  ldp      x23, x22, [sp], #0x30
L0067  ret

; 99147  BuffManger::OnDied()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xdf9]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00241
L0007  ldr      x0, [x0, #8]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0x10]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xdf9]
L0014  ldr      x0, [x19, #0x28]
L0015  cbz      x0, L0035
L0016  adrp     x21, ext_00241
L0017  ldr      x21, [x21, #0x10]
L0018  mov      w20, wzr
L0019  ldr      w8, [x0, #0x18]
L0020  cmp      w20, w8
L0021  b.ge     L0036
L0022  ldr      x2, [x21]
L0023  mov      w1, w20
L0024  bl       ext_00039
L0025  cbz      x0, L0035
L0026  ldr      x0, [x0, #0x98]
L0027  cbz      x0, L0032
L0028  ldr      x8, [x0]
L0029  ldr      x9, [x8, #0x2d8]
L0030  ldr      x1, [x8, #0x2e0]
L0031  blr      x9
L0032  ldr      x0, [x19, #0x28]
L0033  add      w20, w20, #1
L0034  cbnz     x0, L0019
L0035  bl       ext_00011
L0036  ldp      x19, x30, [sp, #0x10]
L0037  ldp      x21, x20, [sp], #0x20
L0038  ret

; 99148  BuffManger::OnSkillCast(skillId)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xdfa]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x10]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xdfa]
L0016  ldr      x0, [x20, #0x28]
L0017  cbz      x0, L0038
L0018  adrp     x22, ext_00241
L0019  ldr      x22, [x22, #0x10]
L0020  mov      w21, wzr
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w21, w8
L0023  b.ge     L0039
L0024  ldr      x2, [x22]
L0025  mov      w1, w21
L0026  bl       ext_00039
L0027  cbz      x0, L0038
L0028  ldr      x0, [x0, #0x98]
L0029  cbz      x0, L0035
L0030  ldr      x8, [x0]
L0031  mov      w1, w19
L0032  ldr      x9, [x8, #0x2e8]
L0033  ldr      x2, [x8, #0x2f0]
L0034  blr      x9
L0035  ldr      x0, [x20, #0x28]
L0036  add      w21, w21, #1
L0037  cbnz     x0, L0021
L0038  bl       ext_00011
L0039  ldp      x19, x30, [sp, #0x20]
L0040  ldp      x21, x20, [sp, #0x10]
L0041  ldr      x22, [sp], #0x30
L0042  ret

; 99149  BuffManger::ProcessOnCriticalClearBuff()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xdfb]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00241
L0007  ldr      x0, [x0, #8]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0x10]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xdfb]
L0014  ldr      x0, [x19, #0x28]
L0015  cbz      x0, L0037
L0016  adrp     x21, ext_00241
L0017  ldr      x21, [x21, #0x10]
L0018  mov      w20, wzr
L0019  ldr      w8, [x0, #0x18]
L0020  cmp      w20, w8
L0021  b.ge     L0038
L0022  ldr      x2, [x21]
L0023  mov      w1, w20
L0024  bl       ext_00039
L0025  cbz      x0, L0037
L0026  ldr      x8, [x0, #0x30]
L0027  cbz      x8, L0037
L0028  ldrb     w8, [x8, #0x38]
L0029  cmp      w8, #4
L0030  b.ne     L0034
L0031  ldr      w1, [x0, #0x14]
L0032  mov      x0, x19
L0033  bl       BuffManger::RmvBuff
L0034  ldr      x0, [x19, #0x28]
L0035  add      w20, w20, #1
L0036  cbnz     x0, L0019
L0037  bl       ext_00011
L0038  ldp      x19, x30, [sp, #0x10]
L0039  ldp      x21, x20, [sp], #0x20
L0040  ret

; 99150  BuffManger::ProcessOnMeaningClearBuff()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xdfc]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00241
L0007  ldr      x0, [x0, #8]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0x10]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xdfc]
L0014  ldr      x0, [x19, #0x28]
L0015  cbz      x0, L0037
L0016  adrp     x21, ext_00241
L0017  ldr      x21, [x21, #0x10]
L0018  mov      w20, wzr
L0019  ldr      w8, [x0, #0x18]
L0020  cmp      w20, w8
L0021  b.ge     L0038
L0022  ldr      x2, [x21]
L0023  mov      w1, w20
L0024  bl       ext_00039
L0025  cbz      x0, L0037
L0026  ldr      x8, [x0, #0x30]
L0027  cbz      x8, L0037
L0028  ldrb     w8, [x8, #0x38]
L0029  cmp      w8, #5
L0030  b.ne     L0034
L0031  ldr      w1, [x0, #0x14]
L0032  mov      x0, x19
L0033  bl       BuffManger::RmvBuff
L0034  ldr      x0, [x19, #0x28]
L0035  add      w20, w20, #1
L0036  cbnz     x0, L0019
L0037  bl       ext_00011
L0038  ldp      x19, x30, [sp, #0x10]
L0039  ldp      x21, x20, [sp], #0x20
L0040  ret

; 99151  BuffManger::CheckIsInControlCD()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00001
L0004  ldrb     w8, [x20, #0xdfd]
L0005  ldr      x21, [x21, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xdfd]
L0013  ldr      x0, [x21]
L0014  ldr      x20, [x19, #0xb0]
L0015  ldr      w8, [x0, #0xe0]
L0016  cbnz     w8, L0018
L0017  bl       ext_00016
L0018  mov      w0, wzr
L0019  mov      x1, xzr
L0020  bl       FP::op_Implicit
L0021  mov      x1, x0
L0022  mov      x0, x20
L0023  mov      x2, xzr
L0024  bl       FP::op_Equality
L0025  tbnz     w0, #0, L0039
L0026  ldr      x0, [x21]
L0027  ldr      x20, [x19, #0xb8]
L0028  ldr      w8, [x0, #0xe0]
L0029  cbnz     w8, L0031
L0030  bl       ext_00016
L0031  mov      w0, wzr
L0032  mov      x1, xzr
L0033  bl       FP::op_Implicit
L0034  mov      x1, x0
L0035  mov      x0, x20
L0036  mov      x2, xzr
L0037  bl       FP::op_Equality
L0038  tbz      w0, #0, L0043
L0039  ldp      x19, x30, [sp, #0x10]
L0040  mov      w0, wzr
L0041  ldp      x21, x20, [sp], #0x20
L0042  ret
L0043  mov      x0, x19
L0044  mov      x1, xzr
L0045  bl       ActorEntityCmpt::get_Context
L0046  cbz      x0, L0063
L0047  ldr      x8, [x21]
L0048  ldr      x20, [x0, #0x20]
L0049  ldr      x21, [x19, #0xb8]
L0050  ldr      w9, [x8, #0xe0]
L0051  cbnz     w9, L0054
L0052  mov      x0, x8
L0053  bl       ext_00016
L0054  mov      x0, x20
L0055  mov      x1, x21
L0056  mov      x2, xzr
L0057  bl       FP::op_Subtraction
L0058  ldr      x1, [x19, #0xb0]
L0059  ldp      x19, x30, [sp, #0x10]
L0060  mov      x2, xzr
L0061  ldp      x21, x20, [sp], #0x20
L0062  b        FP::op_LessThan
L0063  bl       ext_00011

; 99152  BuffManger::CheckAddControlBuff(cfg)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xdfe]
L0004  mov      x20, x1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00184
L0011  ldr      x0, [x0, #0x9a0]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0xdfe]
L0015  cbz      x20, L0050
L0016  adrp     x8, ext_00001
L0017  ldr      x8, [x8, #0x698]
L0018  ldr      x21, [x19, #0xb0]
L0019  ldr      x0, [x8]
L0020  ldr      w8, [x0, #0xe0]
L0021  cbnz     w8, L0023
L0022  bl       ext_00016
L0023  mov      w0, wzr
L0024  mov      x1, xzr
L0025  bl       FP::op_Implicit
L0026  mov      x1, x0
L0027  mov      x0, x21
L0028  mov      x2, xzr
L0029  bl       FP::op_Equality
L0030  tbnz     w0, #0, L0050
L0031  adrp     x8, ext_00184
L0032  ldr      x8, [x8, #0x9a0]
L0033  ldr      x0, [x8]
L0034  bl       ext_00030
L0035  ldr      x8, [x20, #0x28]
L0036  cbz      x8, L0055
L0037  cbz      x0, L0055
L0038  ldrh     w1, [x8, #0x10]
L0039  mov      x2, xzr
L0040  bl       BuffConfigMgr::GetBuffForbidRule
L0041  cbz      x0, L0050
L0042  ldrb     w8, [x0, #0x14]
L0043  cbnz     w8, L0046
L0044  ldrb     w8, [x0, #0x15]
L0045  cbz      w8, L0050
L0046  mov      x0, x19
L0047  bl       BuffManger::CheckIsInControlCD
L0048  eor      w8, w0, #1
L0049  b        L0051
L0050  mov      w8, #1
L0051  ldp      x19, x30, [sp, #0x10]
L0052  and      w0, w8, #1
L0053  ldp      x21, x20, [sp], #0x20
L0054  ret
L0055  bl       ext_00011

; 99153  BuffManger::RecordControlTime()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x1, xzr
L0002  mov      x19, x0
L0003  bl       ActorEntityCmpt::get_Context
L0004  cbz      x0, L0009
L0005  ldr      x8, [x0, #0x20]
L0006  str      x8, [x19, #0xb8]
L0007  ldp      x19, x30, [sp], #0x10
L0008  ret
L0009  bl       ext_00011

; 99154  BuffManger::GetBuffCnt(isDebuff)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xdff]
L0005  mov      w20, w1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x10]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xdff]
L0016  ldr      x19, [x19, #0x28]
L0017  tst      w20, #1
L0018  mov      w8, #1
L0019  cinc     w22, w8, ne
L0020  cbz      x19, L0047
L0021  ldr      w8, [x19, #0x18]
L0022  cmp      w8, #1
L0023  b.lt     L0041
L0024  adrp     x23, ext_00241
L0025  ldr      x23, [x23, #0x10]
L0026  mov      w21, wzr
L0027  mov      w20, wzr
L0028  ldr      x2, [x23]
L0029  mov      x0, x19
L0030  mov      w1, w21
L0031  bl       ext_00039
L0032  cbz      x0, L0036
L0033  ldrb     w8, [x0, #0x18]
L0034  cmp      w22, w8
L0035  cinc     w20, w20, eq
L0036  ldr      w8, [x19, #0x18]
L0037  add      w21, w21, #1
L0038  cmp      w21, w8
L0039  b.lt     L0028
L0040  b        L0042
L0041  mov      w20, wzr
L0042  mov      w0, w20
L0043  ldp      x19, x30, [sp, #0x20]
L0044  ldp      x21, x20, [sp, #0x10]
L0045  ldp      x23, x22, [sp], #0x30
L0046  ret
L0047  bl       ext_00011

; 99155  BuffManger::RemoveAllDebuff()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xe00]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0034
L0008  adrp     x0, ext_00023
L0009  ldr      x0, [x0, #0x558]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00017
L0012  ldr      x0, [x0, #0x508]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00194
L0015  ldr      x0, [x0, #0x1a0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00241
L0018  ldr      x0, [x0, #8]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00023
L0021  ldr      x0, [x0, #0x538]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00023
L0024  ldr      x0, [x0, #0x548]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00241
L0027  ldr      x0, [x0, #0x10]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00023
L0030  ldr      x0, [x0, #0x580]
L0031  bl       ext_00002
L0032  mov      w8, #1
L0033  strb     w8, [x20, #0xe00]
L0034  ldr      x20, [x19, #0x38]
L0035  cbnz     x20, L0048
L0036  adrp     x8, ext_00023
L0037  ldr      x8, [x8, #0x580]
L0038  adrp     x20, ext_00194
L0039  ldr      x0, [x8]
L0040  ldr      x20, [x20, #0x1a0]
L0041  bl       ext_00004
L0042  ldr      x2, [x20]
L0043  mov      w1, #8
L0044  mov      x20, x0
L0045  bl       ext_00195
L0046  str      x20, [x19, #0x38]
L0047  cbz      x20, L0119
L0048  ldr      w8, [x20, #0x1c]
L0049  add      w8, w8, #1
L0050  stp      wzr, w8, [x20, #0x18]
L0051  ldr      x21, [x19, #0x28]
L0052  cbz      x21, L0119
L0053  ldr      w8, [x21, #0x18]
L0054  cmp      w8, #1
L0055  b.lt     L0094
L0056  adrp     x23, ext_00241
L0057  adrp     x24, ext_00023
L0058  ldr      x23, [x23, #0x10]
L0059  ldr      x24, [x24, #0x558]
L0060  mov      w22, wzr
L0061  ldr      x2, [x23]
L0062  mov      x0, x21
L0063  mov      w1, w22
L0064  bl       ext_00039
L0065  cbz      x0, L0090
L0066  ldrb     w8, [x0, #0x18]
L0067  cmp      w8, #2
L0068  b.ne     L0090
L0069  ldr      w10, [x20, #0x1c]
L0070  ldr      w1, [x0, #0x14]
L0071  ldr      x8, [x20, #0x10]
L0072  ldr      x9, [x24]
L0073  add      w10, w10, #1
L0074  str      w10, [x20, #0x1c]
L0075  cbz      x8, L0119
L0076  ldrsw    x10, [x20, #0x18]
L0077  ldr      w11, [x8, #0x18]
L0078  cmp      w10, w11
L0079  b.hs     L0085
L0080  add      w9, w10, #1
L0081  add      x8, x8, x10, lsl #2
L0082  str      w9, [x20, #0x18]
L0083  str      w1, [x8, #0x20]
L0084  b        L0090
L0085  ldr      x8, [x9, #0x20]
L0086  mov      x0, x20
L0087  ldr      x8, [x8, #0xc0]
L0088  ldr      x2, [x8, #0x70]
L0089  bl       ext_00088
L0090  ldr      w8, [x21, #0x18]
L0091  add      w22, w22, #1
L0092  cmp      w22, w8
L0093  b.lt     L0061
L0094  ldr      w8, [x20, #0x18]
L0095  cmp      w8, #1
L0096  b.lt     L0111
L0097  adrp     x22, ext_00023
L0098  ldr      x22, [x22, #0x548]
L0099  mov      w21, wzr
L0100  ldr      x2, [x22]
L0101  mov      x0, x20
L0102  mov      w1, w21
L0103  bl       ext_00193
L0104  mov      w1, w0
L0105  mov      x0, x19
L0106  bl       BuffManger::RmvBuff
L0107  ldr      w8, [x20, #0x18]
L0108  add      w21, w21, #1
L0109  cmp      w21, w8
L0110  b.lt     L0100
L0111  ldr      w8, [x20, #0x1c]
L0112  add      w8, w8, #1
L0113  stp      wzr, w8, [x20, #0x18]
L0114  ldp      x19, x30, [sp, #0x30]
L0115  ldp      x21, x20, [sp, #0x20]
L0116  ldp      x23, x22, [sp, #0x10]
L0117  ldr      x24, [sp], #0x40
L0118  ret
L0119  bl       ext_00011

; 99156  BuffManger::IncreaseBuffStackUpperLimit(buffID, stackCnt)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xe01]
L0005  mov      w20, w2
L0006  mov      w19, w1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0x58]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00023
L0013  ldr      x0, [x0, #0xe98]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00242
L0016  ldr      x0, [x0, #0x900]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00023
L0019  ldr      x0, [x0, #0xea8]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x22, #0xe01]
L0023  str      wzr, [sp, #0xc]
L0024  ldr      x0, [x21, #0x70]
L0025  cbz      x0, L0060
L0026  adrp     x8, ext_00023
L0027  ldr      x8, [x8, #0xe98]
L0028  add      x2, sp, #0xc
L0029  mov      w1, w19
L0030  ldr      x3, [x8]
L0031  bl       ext_00257
L0032  ldr      x21, [x21, #0x70]
L0033  cbz      x21, L0060
L0034  tbz      w0, #0, L0049
L0035  adrp     x8, ext_00242
L0036  ldr      x8, [x8, #0x900]
L0037  adrp     x22, ext_00023
L0038  mov      x0, x21
L0039  mov      w1, w19
L0040  ldr      x2, [x8]
L0041  ldr      x22, [x22, #0xea8]
L0042  bl       ext_00244
L0043  ldr      x3, [x22]
L0044  add      w2, w0, w20
L0045  mov      x0, x21
L0046  mov      w1, w19
L0047  bl       ext_00245
L0048  b        L0056
L0049  adrp     x8, ext_00241
L0050  ldr      x8, [x8, #0x58]
L0051  mov      x0, x21
L0052  mov      w1, w19
L0053  mov      w2, w20
L0054  ldr      x3, [x8]
L0055  bl       ext_00246
L0056  ldp      x19, x30, [sp, #0x20]
L0057  ldp      x21, x20, [sp, #0x10]
L0058  ldr      x22, [sp], #0x30
L0059  ret
L0060  bl       ext_00011

; 99157  BuffManger::ChangeBuffStackParamValue(buffID, changeValue)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xe02]
L0005  mov      w20, w2
L0006  mov      w19, w1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0x58]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00023
L0013  ldr      x0, [x0, #0xe98]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00242
L0016  ldr      x0, [x0, #0x900]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00023
L0019  ldr      x0, [x0, #0xea8]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x22, #0xe02]
L0023  str      wzr, [sp, #0xc]
L0024  ldr      x0, [x21, #0x78]
L0025  cbz      x0, L0060
L0026  adrp     x8, ext_00023
L0027  ldr      x8, [x8, #0xe98]
L0028  add      x2, sp, #0xc
L0029  mov      w1, w19
L0030  ldr      x3, [x8]
L0031  bl       ext_00257
L0032  ldr      x21, [x21, #0x78]
L0033  cbz      x21, L0060
L0034  tbz      w0, #0, L0049
L0035  adrp     x8, ext_00242
L0036  ldr      x8, [x8, #0x900]
L0037  adrp     x22, ext_00023
L0038  mov      x0, x21
L0039  mov      w1, w19
L0040  ldr      x2, [x8]
L0041  ldr      x22, [x22, #0xea8]
L0042  bl       ext_00244
L0043  ldr      x3, [x22]
L0044  add      w2, w0, w20
L0045  mov      x0, x21
L0046  mov      w1, w19
L0047  bl       ext_00245
L0048  b        L0056
L0049  adrp     x8, ext_00241
L0050  ldr      x8, [x8, #0x58]
L0051  mov      x0, x21
L0052  mov      w1, w19
L0053  mov      w2, w20
L0054  ldr      x3, [x8]
L0055  bl       ext_00246
L0056  ldp      x19, x30, [sp, #0x20]
L0057  ldp      x21, x20, [sp, #0x10]
L0058  ldr      x22, [sp], #0x30
L0059  ret
L0060  bl       ext_00011

; 99158  BuffManger::GetBuffParamValue(buffID)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xe03]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00023
L0009  ldr      x0, [x0, #0xe98]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xe03]
L0013  str      wzr, [sp, #0xc]
L0014  ldr      x0, [x20, #0x78]
L0015  cbz      x0, L0027
L0016  adrp     x8, ext_00023
L0017  ldr      x8, [x8, #0xe98]
L0018  add      x2, sp, #0xc
L0019  mov      w1, w19
L0020  ldr      x3, [x8]
L0021  bl       ext_00257
L0022  ldr      w0, [sp, #0xc]
L0023  ldp      x19, x30, [sp, #0x20]
L0024  ldp      x21, x20, [sp, #0x10]
L0025  add      sp, sp, #0x30
L0026  ret
L0027  bl       ext_00011

; 99159  BuffManger::CanDied(caster)
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x21, ext_00000
L0007  ldrb     w8, [x21, #0xe04]
L0008  mov      x19, x1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0034
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x260]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0x268]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00241
L0018  ldr      x0, [x0, #8]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00241
L0021  ldr      x0, [x0, #0x270]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00241
L0024  ldr      x0, [x0, #0x278]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00241
L0027  ldr      x0, [x0, #0x10]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00241
L0030  ldr      x0, [x0, #0x280]
L0031  bl       ext_00002
L0032  mov      w8, #1
L0033  strb     w8, [x21, #0xe04]
L0034  ldr      x8, [x20, #0xc8]
L0035  cbz      x8, L0175
L0036  ldp      w2, w9, [x8, #0x18]
L0037  add      w9, w9, #1
L0038  cmp      w2, #1
L0039  stp      wzr, w9, [x8, #0x18]
L0040  b.lt     L0045
L0041  ldr      x0, [x8, #0x10]
L0042  mov      w1, wzr
L0043  mov      x3, xzr
L0044  bl       ext_00059
L0045  ldr      x0, [x20, #0x28]
L0046  cbz      x0, L0175
L0047  adrp     x23, ext_00241
L0048  adrp     x24, ext_00241
L0049  adrp     x27, ext_00241
L0050  adrp     x28, ext_00241
L0051  ldr      x23, [x23, #0x10]
L0052  ldr      x24, [x24, #0x260]
L0053  ldr      x27, [x27, #0x278]
L0054  ldr      x28, [x28, #0x280]
L0055  mov      w21, wzr
L0056  mov      w25, #0x7fffffff
L0057  ldr      w8, [x0, #0x18]
L0058  cmp      w21, w8
L0059  b.ge     L0099
L0060  ldr      x2, [x23]
L0061  mov      w1, w21
L0062  bl       ext_00039
L0063  cbz      x0, L0175
L0064  mov      x22, x0
L0065  ldr      x0, [x0, #0x98]
L0066  cbz      x0, L0095
L0067  ldr      x8, [x0]
L0068  ldr      x9, [x8, #0x328]
L0069  ldr      x1, [x8, #0x330]
L0070  blr      x9
L0071  cmp      w0, w25
L0072  b.eq     L0095
L0073  ldr      x0, [x20, #0xc8]
L0074  cbz      x0, L0175
L0075  ldr      w10, [x0, #0x1c]
L0076  ldr      x1, [x22, #0x98]
L0077  ldr      x8, [x0, #0x10]
L0078  ldr      x9, [x24]
L0079  add      w10, w10, #1
L0080  str      w10, [x0, #0x1c]
L0081  cbz      x8, L0175
L0082  ldrsw    x10, [x0, #0x18]
L0083  ldr      w11, [x8, #0x18]
L0084  cmp      w10, w11
L0085  b.hs     L0091
L0086  add      w9, w10, #1
L0087  add      x8, x8, x10, lsl #3
L0088  str      w9, [x0, #0x18]
L0089  str      x1, [x8, #0x20]
L0090  b        L0095
L0091  ldr      x8, [x9, #0x20]
L0092  ldr      x8, [x8, #0xc0]
L0093  ldr      x2, [x8, #0x70]
L0094  bl       ext_00075
L0095  ldr      x0, [x20, #0x28]
L0096  add      w21, w21, #1
L0097  cbnz     x0, L0057
L0098  b        L0175
L0099  ldr      x0, [x20, #0xc8]
L0100  cbz      x0, L0175
L0101  ldr      w8, [x0, #0x18]
L0102  cmp      w8, #2
L0103  b.lt     L0158
L0104  mov      w21, #1
L0105  ldr      x2, [x27]
L0106  mov      w1, w21
L0107  bl       ext_00039
L0108  cbz      x0, L0175
L0109  ldr      x8, [x0]
L0110  mov      x22, x0
L0111  ldr      x9, [x8, #0x328]
L0112  ldr      x1, [x8, #0x330]
L0113  blr      x9
L0114  mov      w23, w0
L0115  mov      w25, w21
L0116  ldr      x0, [x20, #0xc8]
L0117  cbz      x0, L0175
L0118  ldr      x2, [x27]
L0119  sub      w24, w25, #1
L0120  mov      w1, w24
L0121  bl       ext_00039
L0122  cbz      x0, L0175
L0123  ldr      x8, [x0]
L0124  ldr      x9, [x8, #0x328]
L0125  ldr      x1, [x8, #0x330]
L0126  blr      x9
L0127  cmp      w0, w23
L0128  b.le     L0145
L0129  ldr      x26, [x20, #0xc8]
L0130  cbz      x26, L0175
L0131  ldr      x2, [x27]
L0132  mov      x0, x26
L0133  mov      w1, w24
L0134  bl       ext_00039
L0135  ldr      x3, [x28]
L0136  mov      x2, x0
L0137  mov      x0, x26
L0138  mov      w1, w25
L0139  bl       ext_00085
L0140  add      w8, w24, #1
L0141  cmp      w8, #2
L0142  mov      w25, w24
L0143  b.ge     L0116
L0144  b        L0146
L0145  mov      w24, w25
L0146  ldr      x0, [x20, #0xc8]
L0147  cbz      x0, L0175
L0148  ldr      x3, [x28]
L0149  mov      w1, w24
L0150  mov      x2, x22
L0151  bl       ext_00085
L0152  ldr      x0, [x20, #0xc8]
L0153  cbz      x0, L0175
L0154  ldr      w8, [x0, #0x18]
L0155  add      w21, w21, #1
L0156  cmp      w21, w8
L0157  b.lt     L0105
L0158  mov      w21, wzr
L0159  ldr      w8, [x0, #0x18]
L0160  cmp      w21, w8
L0161  b.ge     L0176
L0162  ldr      x2, [x27]
L0163  mov      w1, w21
L0164  bl       ext_00039
L0165  cbz      x0, L0175
L0166  ldr      x8, [x0]
L0167  mov      x1, x19
L0168  ldr      x9, [x8, #0x308]
L0169  ldr      x2, [x8, #0x310]
L0170  blr      x9
L0171  tbz      w0, #0, L0178
L0172  ldr      x0, [x20, #0xc8]
L0173  add      w21, w21, #1
L0174  cbnz     x0, L0159
L0175  bl       ext_00011
L0176  mov      w0, #1
L0177  b        L0179
L0178  mov      w0, wzr
L0179  ldp      x19, x30, [sp, #0x50]
L0180  ldp      x21, x20, [sp, #0x40]
L0181  ldp      x23, x22, [sp, #0x30]
L0182  ldp      x25, x24, [sp, #0x20]
L0183  ldp      x27, x26, [sp, #0x10]
L0184  ldr      x28, [sp], #0x60
L0185  ret

; 99160  BuffManger::CanBeHelp()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xe05]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xee8]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xcb0]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xcb8]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0xe05]
L0018  ldr      x0, [x19, #0x10]
L0019  cbz      x0, L0081
L0020  mov      x1, xzr
L0021  bl       ActorEntity::get_IsHero
L0022  tbnz     w0, #0, L0028
L0023  ldr      x0, [x19, #0x10]
L0024  cbz      x0, L0081
L0025  mov      x1, xzr
L0026  bl       ActorEntity::get_IsWarPartner
L0027  tbz      w0, #0, L0074
L0028  mov      x0, x19
L0029  mov      x1, xzr
L0030  bl       ActorEntityCmpt::get_Context
L0031  cbz      x0, L0081
L0032  ldr      x8, [x19, #0x10]
L0033  cbz      x8, L0081
L0034  ldr      x0, [x0, #0x40]
L0035  cbz      x0, L0081
L0036  ldr      w1, [x8, #0x58]
L0037  mov      w5, #1
L0038  mov      w2, wzr
L0039  mov      w3, wzr
L0040  mov      w4, wzr
L0041  mov      x6, xzr
L0042  bl       ActorEntityMgr::GetAllActorsBySide
L0043  ldr      x1, [x19, #0x10]
L0044  mov      w2, #1
L0045  mov      x3, xzr
L0046  bl       BuffFuncHelper::GetSamePlayerActors
L0047  cbz      x0, L0081
L0048  adrp     x8, ext_00001
L0049  ldr      x8, [x8, #0xee8]
L0050  ldr      x1, [x19, #0x10]
L0051  mov      x20, x0
L0052  ldr      x2, [x8]
L0053  bl       ext_00115
L0054  ldr      w8, [x20, #0x18]
L0055  cmp      w8, #1
L0056  b.lt     L0074
L0057  adrp     x22, ext_00001
L0058  ldr      x22, [x22, #0xcb8]
L0059  mov      w21, wzr
L0060  ldr      x2, [x22]
L0061  mov      x0, x20
L0062  mov      w1, w21
L0063  bl       ext_00039
L0064  cbz      x0, L0081
L0065  ldr      x0, [x0, #0xa0]
L0066  cbz      x0, L0081
L0067  ldr      x1, [x19, #0x10]
L0068  bl       BuffManger::CanHelp
L0069  tbnz     w0, #0, L0076
L0070  ldr      w8, [x20, #0x18]
L0071  add      w21, w21, #1
L0072  cmp      w21, w8
L0073  b.lt     L0060
L0074  mov      w0, wzr
L0075  b        L0077
L0076  mov      w0, #1
L0077  ldp      x19, x30, [sp, #0x20]
L0078  ldp      x21, x20, [sp, #0x10]
L0079  ldr      x22, [sp], #0x30
L0080  ret
L0081  bl       ext_00011

; 99161  BuffManger::CanDiedInTempHpBuff(caster)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xe06]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x10]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xe06]
L0016  ldr      x0, [x20, #0x28]
L0017  cbz      x0, L0039
L0018  adrp     x22, ext_00241
L0019  ldr      x22, [x22, #0x10]
L0020  mov      w21, wzr
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w21, w8
L0023  b.ge     L0040
L0024  ldr      x2, [x22]
L0025  mov      w1, w21
L0026  bl       ext_00039
L0027  cbz      x0, L0039
L0028  ldr      x0, [x0, #0x98]
L0029  cbz      x0, L0036
L0030  ldr      x8, [x0]
L0031  mov      x1, x19
L0032  ldr      x9, [x8, #0x318]
L0033  ldr      x2, [x8, #0x320]
L0034  blr      x9
L0035  tbz      w0, #0, L0042
L0036  ldr      x0, [x20, #0x28]
L0037  add      w21, w21, #1
L0038  cbnz     x0, L0021
L0039  bl       ext_00011
L0040  mov      w0, #1
L0041  b        L0043
L0042  mov      w0, wzr
L0043  ldp      x19, x30, [sp, #0x20]
L0044  ldp      x21, x20, [sp, #0x10]
L0045  ldr      x22, [sp], #0x30
L0046  ret

; 99162  BuffManger::CanHelp(beHelpActorEntity)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xe07]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x10]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xe07]
L0016  ldr      x0, [x20, #0x28]
L0017  cbz      x0, L0039
L0018  adrp     x22, ext_00241
L0019  ldr      x22, [x22, #0x10]
L0020  mov      w21, wzr
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w21, w8
L0023  b.ge     L0040
L0024  ldr      x2, [x22]
L0025  mov      w1, w21
L0026  bl       ext_00039
L0027  cbz      x0, L0039
L0028  ldr      x0, [x0, #0x98]
L0029  cbz      x0, L0036
L0030  ldr      x8, [x0]
L0031  mov      x1, x19
L0032  ldr      x9, [x8, #0x338]
L0033  ldr      x2, [x8, #0x340]
L0034  blr      x9
L0035  tbnz     w0, #0, L0042
L0036  ldr      x0, [x20, #0x28]
L0037  add      w21, w21, #1
L0038  cbnz     x0, L0021
L0039  bl       ext_00011
L0040  mov      w0, wzr
L0041  b        L0043
L0042  mov      w0, #1
L0043  ldp      x19, x30, [sp, #0x20]
L0044  ldp      x21, x20, [sp, #0x10]
L0045  ldr      x22, [sp], #0x30
L0046  ret

; 99163  BuffManger::ProcessShareSpecialEffect(damageInfo, triggerActor, damageActor)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0xe08]
L0006  mov      x19, x3
L0007  mov      x20, x2
L0008  mov      x21, x1
L0009  mov      x22, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0x10]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x23, #0xe08]
L0019  ldr      x0, [x22, #0x28]
L0020  cbz      x0, L0043
L0021  adrp     x24, ext_00241
L0022  ldr      x24, [x24, #0x10]
L0023  mov      w23, wzr
L0024  ldr      w8, [x0, #0x18]
L0025  cmp      w23, w8
L0026  b.ge     L0044
L0027  ldr      x2, [x24]
L0028  mov      w1, w23
L0029  bl       ext_00039
L0030  cbz      x0, L0043
L0031  ldr      x0, [x0, #0x98]
L0032  cbz      x0, L0040
L0033  ldr      x8, [x0]
L0034  mov      x1, x21
L0035  mov      x2, x20
L0036  mov      x3, x19
L0037  ldr      x9, [x8, #0x378]
L0038  ldr      x4, [x8, #0x380]
L0039  blr      x9
L0040  ldr      x0, [x22, #0x28]
L0041  add      w23, w23, #1
L0042  cbnz     x0, L0024
L0043  bl       ext_00011
L0044  ldp      x19, x30, [sp, #0x30]
L0045  ldp      x21, x20, [sp, #0x20]
L0046  ldp      x23, x22, [sp, #0x10]
L0047  ldr      x24, [sp], #0x40
L0048  ret

; 99164  BuffManger::LiveAndDieTogetherCanLockHp(isDieTogetherState)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xe09]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x10]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xe09]
L0016  ldr      x0, [x20, #0x28]
L0017  cbz      x0, L0039
L0018  adrp     x22, ext_00241
L0019  ldr      x22, [x22, #0x10]
L0020  mov      w21, wzr
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w21, w8
L0023  b.ge     L0040
L0024  ldr      x2, [x22]
L0025  mov      w1, w21
L0026  bl       ext_00039
L0027  cbz      x0, L0039
L0028  ldr      x0, [x0, #0x98]
L0029  cbz      x0, L0036
L0030  ldr      x8, [x0]
L0031  mov      x1, x19
L0032  ldr      x9, [x8, #0x388]
L0033  ldr      x2, [x8, #0x390]
L0034  blr      x9
L0035  tbnz     w0, #0, L0042
L0036  ldr      x0, [x20, #0x28]
L0037  add      w21, w21, #1
L0038  cbnz     x0, L0021
L0039  bl       ext_00011
L0040  mov      w0, wzr
L0041  b        L0043
L0042  mov      w0, #1
L0043  ldp      x19, x30, [sp, #0x20]
L0044  ldp      x21, x20, [sp, #0x10]
L0045  ldr      x22, [sp], #0x30
L0046  ret

; 99165  BuffManger::TriggerDieTogetherToDie(buffId)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xe0a]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x10]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xe0a]
L0016  ldr      x0, [x20, #0x28]
L0017  cbz      x0, L0038
L0018  adrp     x22, ext_00241
L0019  ldr      x22, [x22, #0x10]
L0020  mov      w21, wzr
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w21, w8
L0023  b.ge     L0039
L0024  ldr      x2, [x22]
L0025  mov      w1, w21
L0026  bl       ext_00039
L0027  cbz      x0, L0038
L0028  ldr      x0, [x0, #0x98]
L0029  cbz      x0, L0035
L0030  ldr      x8, [x0]
L0031  mov      w1, w19
L0032  ldr      x9, [x8, #0x398]
L0033  ldr      x2, [x8, #0x3a0]
L0034  blr      x9
L0035  ldr      x0, [x20, #0x28]
L0036  add      w21, w21, #1
L0037  cbnz     x0, L0021
L0038  bl       ext_00011
L0039  ldp      x19, x30, [sp, #0x20]
L0040  ldp      x21, x20, [sp, #0x10]
L0041  mov      w0, wzr
L0042  ldr      x22, [sp], #0x30
L0043  ret

; 99166  BuffManger::IsDieTogetherState()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xe0b]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00241
L0007  ldr      x0, [x0, #8]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0x10]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xe0b]
L0014  ldr      x0, [x19, #0x28]
L0015  cbz      x0, L0036
L0016  adrp     x21, ext_00241
L0017  ldr      x21, [x21, #0x10]
L0018  mov      w20, wzr
L0019  ldr      w8, [x0, #0x18]
L0020  cmp      w20, w8
L0021  b.ge     L0037
L0022  ldr      x2, [x21]
L0023  mov      w1, w20
L0024  bl       ext_00039
L0025  cbz      x0, L0036
L0026  ldr      x0, [x0, #0x98]
L0027  cbz      x0, L0033
L0028  ldr      x8, [x0]
L0029  ldr      x9, [x8, #0x3a8]
L0030  ldr      x1, [x8, #0x3b0]
L0031  blr      x9
L0032  tbnz     w0, #0, L0039
L0033  ldr      x0, [x19, #0x28]
L0034  add      w20, w20, #1
L0035  cbnz     x0, L0019
L0036  bl       ext_00011
L0037  mov      w0, wzr
L0038  b        L0040
L0039  mov      w0, #1
L0040  ldp      x19, x30, [sp, #0x10]
L0041  ldp      x21, x20, [sp], #0x20
L0042  ret

; 99167  BuffManger::.ctor()
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x27, ext_00000
L0007  adrp     x24, ext_00241
L0008  adrp     x20, ext_00241
L0009  adrp     x29, ext_00241
L0010  adrp     x28, ext_00241
L0011  adrp     x23, ext_00241
L0012  adrp     x22, ext_00241
L0013  adrp     x21, ext_00017
L0014  adrp     x25, ext_00023
L0015  adrp     x26, ext_00023
L0016  ldr      x24, [x24, #0x288]
L0017  ldr      x20, [x20, #0x290]
L0018  ldr      x29, [x29, #0x1f0]
L0019  ldr      x28, [x28, #0x1e8]
L0020  ldr      x23, [x23, #0x298]
L0021  ldr      x22, [x22, #0x2a0]
L0022  ldr      x21, [x21, #0xd60]
L0023  ldr      x25, [x25, #0xfd0]
L0024  ldrb     w8, [x27, #0xe0c]
L0025  ldr      x26, [x26, #0xfd8]
L0026  mov      x19, x0
L0027  tbnz     w8, #0, L0090
L0028  adrp     x0, ext_00001
L0029  ldr      x0, [x0, #0xcc8]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00017
L0032  ldr      x0, [x0, #0xd60]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00241
L0035  ldr      x0, [x0, #0x2a8]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00241
L0038  ldr      x0, [x0, #0x2b0]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00023
L0041  ldr      x0, [x0, #0xfd8]
L0042  bl       ext_00002
L0043  adrp     x0, ext_00241
L0044  ldr      x0, [x0, #0x2a0]
L0045  bl       ext_00002
L0046  adrp     x0, ext_00241
L0047  ldr      x0, [x0, #0x290]
L0048  bl       ext_00002
L0049  adrp     x0, ext_00241
L0050  ldr      x0, [x0, #0x2b8]
L0051  bl       ext_00002
L0052  adrp     x0, ext_00241
L0053  ldr      x0, [x0, #0x288]
L0054  bl       ext_00002
L0055  adrp     x0, ext_00241
L0056  ldr      x0, [x0, #0x298]
L0057  bl       ext_00002
L0058  adrp     x0, ext_00023
L0059  ldr      x0, [x0, #0xfd0]
L0060  bl       ext_00002
L0061  adrp     x0, ext_00001
L0062  ldr      x0, [x0, #0x750]
L0063  bl       ext_00002
L0064  adrp     x0, ext_00001
L0065  ldr      x0, [x0, #0x698]
L0066  bl       ext_00002
L0067  adrp     x0, ext_00241
L0068  ldr      x0, [x0, #0x2c0]
L0069  bl       ext_00002
L0070  adrp     x0, ext_00241
L0071  ldr      x0, [x0, #0x1e8]
L0072  bl       ext_00002
L0073  adrp     x0, ext_00241
L0074  ldr      x0, [x0, #0x2c8]
L0075  bl       ext_00002
L0076  adrp     x0, ext_00241
L0077  ldr      x0, [x0, #0x1f0]
L0078  bl       ext_00002
L0079  adrp     x0, ext_00241
L0080  ldr      x0, [x0, #0x2d0]
L0081  bl       ext_00002
L0082  adrp     x0, ext_00137
L0083  ldr      x0, [x0, #0x400]
L0084  bl       ext_00002
L0085  adrp     x0, ext_00241
L0086  ldr      x0, [x0, #0x2d8]
L0087  bl       ext_00002
L0088  mov      w8, #1
L0089  strb     w8, [x27, #0xe0c]
L0090  ldr      x0, [x24]
L0091  adrp     x27, ext_00241
L0092  adrp     x24, ext_00241
L0093  ldr      x27, [x27, #0x2d0]
L0094  ldr      x24, [x24, #0x2c0]
L0095  bl       ext_00004
L0096  ldr      x1, [x20]
L0097  mov      x20, x0
L0098  bl       ext_00006
L0099  str      x20, [x19, #0x20]
L0100  ldr      x0, [x29]
L0101  bl       ext_00004
L0102  ldr      x1, [x28]
L0103  mov      x20, x0
L0104  bl       ext_00055
L0105  str      x20, [x19, #0x28]
L0106  ldr      x0, [x23]
L0107  bl       ext_00004
L0108  ldr      x1, [x22]
L0109  mov      x20, x0
L0110  bl       ext_00006
L0111  str      x20, [x19, #0x30]
L0112  ldr      x0, [x29]
L0113  bl       ext_00004
L0114  ldr      x1, [x28]
L0115  mov      x20, x0
L0116  bl       ext_00055
L0117  str      x20, [x19, #0x40]
L0118  ldr      x0, [x21]
L0119  mov      w1, #0x22
L0120  bl       ext_00007
L0121  str      x0, [x19, #0x48]
L0122  adrp     x8, ext_00001
L0123  ldr      x8, [x8, #0x750]
L0124  mov      w1, #0x22
L0125  ldr      x0, [x8]
L0126  bl       ext_00007
L0127  str      x0, [x19, #0x50]
L0128  ldr      x0, [x21]
L0129  mov      w1, #0x22
L0130  bl       ext_00007
L0131  str      x0, [x19, #0x58]
L0132  adrp     x8, ext_00241
L0133  ldr      x8, [x8, #0x2b0]
L0134  ldr      x0, [x8]
L0135  bl       ext_00004
L0136  mov      x1, xzr
L0137  mov      x20, x0
L0138  bl       BuffStateMgr::.ctor
L0139  str      x20, [x19, #0x60]
L0140  adrp     x8, ext_00241
L0141  ldr      x8, [x8, #0x2a8]
L0142  ldr      x0, [x8]
L0143  bl       ext_00004
L0144  mov      x1, xzr
L0145  mov      x20, x0
L0146  bl       ext_00015
L0147  str      x20, [x19, #0x68]
L0148  ldr      x0, [x25]
L0149  bl       ext_00004
L0150  ldr      x1, [x26]
L0151  mov      x20, x0
L0152  bl       ext_00274
L0153  str      x20, [x19, #0x70]
L0154  ldr      x0, [x25]
L0155  bl       ext_00004
L0156  ldr      x1, [x26]
L0157  mov      x20, x0
L0158  bl       ext_00274
L0159  str      x20, [x19, #0x78]
L0160  ldr      x0, [x25]
L0161  bl       ext_00004
L0162  ldr      x1, [x26]
L0163  mov      x20, x0
L0164  bl       ext_00274
L0165  str      x20, [x19, #0x88]
L0166  ldr      x0, [x25]
L0167  bl       ext_00004
L0168  adrp     x8, ext_00241
L0169  ldr      x8, [x8, #0x2b8]
L0170  mov      w1, #2
L0171  mov      x20, x0
L0172  ldr      x2, [x8]
L0173  bl       ext_00275
L0174  str      x20, [x19, #0x90]
L0175  adrp     x8, ext_00137
L0176  ldr      x8, [x8, #0x400]
L0177  ldr      x0, [x8]
L0178  bl       ext_00004
L0179  adrp     x8, ext_00241
L0180  ldr      x8, [x8, #0x2c8]
L0181  mov      w1, #2
L0182  mov      x20, x0
L0183  ldr      x2, [x8]
L0184  bl       ext_00276
L0185  str      x20, [x19, #0x98]
L0186  adrp     x20, ext_00001
L0187  ldr      x20, [x20, #0x698]
L0188  ldr      x0, [x20]
L0189  ldr      w8, [x0, #0xe0]
L0190  cbnz     w8, L0193
L0191  bl       ext_00016
L0192  ldr      x0, [x20]
L0193  ldr      x8, [x0, #0xb8]
L0194  mov      w0, wzr
L0195  mov      x1, xzr
L0196  ldr      x8, [x8, #0x30]
L0197  str      x8, [x19, #0xa0]
L0198  bl       FP::op_Implicit
L0199  str      x0, [x19, #0xb8]
L0200  adrp     x8, ext_00001
L0201  ldr      x8, [x8, #0xcc8]
L0202  ldr      x0, [x8]
L0203  bl       ext_00004
L0204  adrp     x8, ext_00241
L0205  ldr      x8, [x8, #0x2d8]
L0206  mov      x2, xzr
L0207  mov      x20, x0
L0208  ldr      x1, [x8]
L0209  bl       ActorAttrImpactMgr::.ctor
L0210  str      x20, [x19, #0xc0]
L0211  ldr      x0, [x27]
L0212  bl       ext_00004
L0213  ldr      x1, [x24]
L0214  mov      x20, x0
L0215  bl       ext_00055
L0216  str      x20, [x19, #0xc8]
L0217  mov      x0, x19
L0218  ldp      x29, x30, [sp, #0x50]
L0219  ldp      x20, x19, [sp, #0x40]
L0220  ldp      x22, x21, [sp, #0x30]
L0221  ldp      x24, x23, [sp, #0x20]
L0222  ldp      x26, x25, [sp, #0x10]
L0223  mov      x1, xzr
L0224  ldp      x28, x27, [sp], #0x60
L0225  b        ActorEntityCmpt::.ctor
