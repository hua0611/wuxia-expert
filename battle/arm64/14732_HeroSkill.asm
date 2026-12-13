; 99221  HeroSkill::get_ReloadFlyBackBulletList()
L0000  ldr      x0, [x0, #0x70]
L0001  ret

; 99222  HeroSkill::get_SkillID()
L0000  ldr      w0, [x0, #0x20]
L0001  ret

; 99223  HeroSkill::set_SkillID(value)
L0000  str      w1, [x0, #0x20]
L0001  b        HeroSkill::OnSkillChange

; 99224  HeroSkill::get_ReloadTime()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_00000
L0003  adrp     x21, ext_00001
L0004  ldrb     w8, [x19, #0xe26]
L0005  ldr      x21, [x21, #0x698]
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xaa0]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x19, #0xe26]
L0016  ldr      x0, [x21]
L0017  ldr      x19, [x20, #0x88]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0022
L0020  bl       ext_00016
L0021  ldr      x0, [x21]
L0022  ldr      x8, [x20, #0x10]
L0023  cbz      x8, L0052
L0024  ldr      x8, [x8, #0x188]
L0025  cbz      x8, L0052
L0026  ldr      x8, [x8, #0x28]
L0027  cbz      x8, L0052
L0028  ldr      x9, [x0, #0xb8]
L0029  ldr      x1, [x8, #0x1c8]
L0030  adrp     x21, ext_00001
L0031  mov      x2, xzr
L0032  ldr      x0, [x9, #0x18]
L0033  ldr      x20, [x9, #0x50]
L0034  ldr      x21, [x21, #0xaa0]
L0035  bl       FP::op_Subtraction
L0036  ldr      x8, [x21]
L0037  mov      x21, x0
L0038  ldr      w9, [x8, #0xe0]
L0039  cbnz     w9, L0042
L0040  mov      x0, x8
L0041  bl       ext_00016
L0042  mov      x0, x20
L0043  mov      x1, x21
L0044  mov      x2, xzr
L0045  bl       TSMath::Max
L0046  mov      x1, x0
L0047  mov      x0, x19
L0048  ldp      x19, x30, [sp, #0x10]
L0049  mov      x2, xzr
L0050  ldp      x21, x20, [sp], #0x20
L0051  b        FP::op_Multiply
L0052  bl       ext_00011

; 99225  HeroSkill::get_LeftCd()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xe27]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xe27]
L0012  ldr      x8, [x19, #0x18]
L0013  cbz      x8, L0049
L0014  adrp     x22, ext_00001
L0015  ldr      x22, [x22, #0x698]
L0016  ldr      x21, [x8, #0x20]
L0017  ldp      x20, x19, [x19, #0x30]
L0018  ldr      x0, [x22]
L0019  ldr      w8, [x0, #0xe0]
L0020  cbnz     w8, L0022
L0021  bl       ext_00016
L0022  mov      x0, x21
L0023  mov      x1, x19
L0024  mov      x2, xzr
L0025  bl       FP::op_Subtraction
L0026  mov      x1, x0
L0027  mov      x0, x20
L0028  mov      x2, xzr
L0029  bl       FP::op_Subtraction
L0030  ldr      x8, [x22]
L0031  mov      x2, xzr
L0032  mov      x19, x0
L0033  ldr      x8, [x8, #0xb8]
L0034  ldr      x1, [x8, #0x30]
L0035  bl       FP::op_LessThanOrEqual
L0036  tbz      w0, #0, L0044
L0037  ldr      x0, [x22]
L0038  ldr      w8, [x0, #0xe0]
L0039  cbnz     w8, L0042
L0040  bl       ext_00016
L0041  ldr      x0, [x22]
L0042  ldr      x8, [x0, #0xb8]
L0043  ldr      x19, [x8, #0x30]
L0044  mov      x0, x19
L0045  ldp      x19, x30, [sp, #0x20]
L0046  ldp      x21, x20, [sp, #0x10]
L0047  ldr      x22, [sp], #0x30
L0048  ret
L0049  bl       ext_00011

; 99226  HeroSkill::get_MagazinesNum()
L0000  ldr      w0, [x0, #0xac]
L0001  ret

; 99227  HeroSkill::set_MagazinesNum(value)
L0000  ldr      w8, [x0, #0xa8]
L0001  cmp      w8, #1
L0002  b.lt     L0004
L0003  str      w1, [x0, #0xac]
L0004  ret

; 99228  HeroSkill::get_ExtraAttackNum()
L0000  ldp      w8, w9, [x0, #0xa8]
L0001  subs     w8, w9, w8
L0002  csel     w0, w8, wzr, gt
L0003  ret

; 99229  HeroSkill::.ctor(heroEntity, context, isMainSkill, attackCmpt)
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x23, ext_00000
L0006  adrp     x25, ext_00001
L0007  ldrb     w8, [x23, #0xe28]
L0008  ldr      x25, [x25, #0x698]
L0009  mov      x21, x4
L0010  mov      x22, x2
L0011  mov      x20, x1
L0012  mov      x19, x0
L0013  and      w24, w3, #1
L0014  tbnz     w8, #0, L0041
L0015  adrp     x0, ext_00137
L0016  ldr      x0, [x0, #0x130]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00023
L0019  ldr      x0, [x0, #0xb28]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00184
L0022  ldr      x0, [x0, #0xa60]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0x698]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00241
L0028  ldr      x0, [x0, #0x480]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00241
L0031  ldr      x0, [x0, #0x488]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00241
L0034  ldr      x0, [x0, #0x490]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00241
L0037  ldr      x0, [x0, #0x498]
L0038  bl       ext_00002
L0039  mov      w8, #1
L0040  strb     w8, [x23, #0xe28]
L0041  ldr      x0, [x25]
L0042  adrp     x26, ext_00241
L0043  adrp     x23, ext_00241
L0044  ldr      w8, [x0, #0xe0]
L0045  ldr      x26, [x26, #0x498]
L0046  ldr      x23, [x23, #0x490]
L0047  cbnz     w8, L0050
L0048  bl       ext_00016
L0049  ldr      x0, [x25]
L0050  ldr      x8, [x0, #0xb8]
L0051  mov      w27, #1
L0052  ldr      x8, [x8, #0x30]
L0053  str      x8, [x19, #0x28]
L0054  ldr      x8, [x0, #0xb8]
L0055  ldr      x8, [x8, #0x30]
L0056  str      x8, [x19, #0x30]
L0057  ldr      x8, [x0, #0xb8]
L0058  ldr      x8, [x8, #0x30]
L0059  strb     w27, [x19, #0x68]
L0060  str      x8, [x19, #0x38]
L0061  ldr      x0, [x26]
L0062  bl       ext_00004
L0063  ldr      x1, [x23]
L0064  mov      x23, x0
L0065  bl       ext_00055
L0066  str      x23, [x19, #0x70]
L0067  ldr      x8, [x25]
L0068  mov      x0, x19
L0069  mov      x1, xzr
L0070  ldr      x9, [x8, #0xb8]
L0071  ldr      x9, [x9, #0x30]
L0072  str      x9, [x19, #0x88]
L0073  ldr      x8, [x8, #0xb8]
L0074  ldr      x8, [x8, #0x30]
L0075  strb     w27, [x19, #0xb0]
L0076  str      x8, [x19, #0x98]
L0077  bl       ext_00015
L0078  stp      x20, x22, [x19, #0x10]
L0079  strb     w24, [x19, #0x78]
L0080  str      x21, [x19, #0x80]
L0081  cbz      x20, L0129
L0082  adrp     x8, ext_00137
L0083  ldr      x8, [x8, #0x130]
L0084  adrp     x21, ext_00241
L0085  ldr      x20, [x20, #0x200]
L0086  ldr      x0, [x8]
L0087  ldr      x21, [x21, #0x488]
L0088  bl       ext_00004
L0089  ldr      x2, [x21]
L0090  mov      x1, x19
L0091  mov      x3, xzr
L0092  mov      x21, x0
L0093  bl       ext_00170
L0094  cbz      x20, L0135
L0095  adrp     x8, ext_00184
L0096  ldr      x8, [x8, #0xa60]
L0097  ldr      x3, [x19, #0x10]
L0098  mov      w1, #0xa
L0099  mov      x0, x20
L0100  ldr      x4, [x8]
L0101  mov      x2, x21
L0102  bl       ext_00209
L0103  ldr      x8, [x19, #0x10]
L0104  cbz      x8, L0129
L0105  adrp     x9, ext_00023
L0106  ldr      x9, [x9, #0xb28]
L0107  adrp     x21, ext_00241
L0108  ldr      x20, [x8, #0x200]
L0109  ldr      x0, [x9]
L0110  ldr      x21, [x21, #0x480]
L0111  bl       ext_00004
L0112  ldr      x2, [x21]
L0113  mov      x1, x19
L0114  mov      x3, xzr
L0115  mov      x21, x0
L0116  bl       ext_00024
L0117  cbz      x20, L0135
L0118  ldr      x3, [x19, #0x10]
L0119  mov      x0, x20
L0120  mov      x2, x21
L0121  ldp      x19, x30, [sp, #0x40]
L0122  ldp      x21, x20, [sp, #0x30]
L0123  ldp      x23, x22, [sp, #0x20]
L0124  ldp      x25, x24, [sp, #0x10]
L0125  mov      w1, #4
L0126  mov      x4, xzr
L0127  ldp      x27, x26, [sp], #0x50
L0128  b        ActorEntityEventDispatcher::AddEventListener
L0129  ldp      x19, x30, [sp, #0x40]
L0130  ldp      x21, x20, [sp, #0x30]
L0131  ldp      x23, x22, [sp, #0x20]
L0132  ldp      x25, x24, [sp, #0x10]
L0133  ldp      x27, x26, [sp], #0x50
L0134  ret
L0135  bl       ext_00011

; 99230  HeroSkill::OnActorMuteAttack()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0017
L0003  mov      w1, #1
L0004  mov      x19, x0
L0005  strh     wzr, [x8, #0xe8]
L0006  strb     wzr, [x8, #0xea]
L0007  str      xzr, [x8, #0xf0]
L0008  bl       HeroSkill::CalcSpeedAtk
L0009  ldr      x8, [x19, #0x18]
L0010  cbz      x8, L0017
L0011  ldr      x0, [x8, #0x58]
L0012  cbz      x0, L0017
L0013  add      x1, x19, #0xc0
L0014  mov      x2, xzr
L0015  ldp      x19, x30, [sp], #0x10
L0016  b        FTimerMgr::DestroyTimer
L0017  bl       ext_00011

; 99231  HeroSkill::OnActorStateChange(oldVal, newVal)
L0000  cmp      w2, #0xa
L0001  b.eq     L0005
L0002  cmp      w2, #4
L0003  b.ne     L0008
L0004  b        HeroSkill::DestroyPreloadBullet
L0005  ldr      w8, [x0, #0xac]
L0006  cmp      w8, #0
L0007  b.le     L0009
L0008  ret
L0009  b        HeroSkill::TriggerReloadEnd

; 99232  HeroSkill::OnFinishFire()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  ldr      x0, [x0, #0x10]
L0003  cbz      x0, L0043
L0004  mov      x1, xzr
L0005  bl       ActorEntity::get_IsDontConsumeBullets
L0006  tbnz     w0, #0, L0024
L0007  ldr      x8, [x19, #0x10]
L0008  cbz      x8, L0043
L0009  ldr      x0, [x8, #0xa0]
L0010  cbz      x0, L0043
L0011  mov      x1, xzr
L0012  bl       BuffManger::IsCanDontConsumeBullets
L0013  tbnz     w0, #0, L0024
L0014  ldr      x8, [x19, #0x10]
L0015  cbz      x8, L0043
L0016  ldrb     w8, [x8, #0xea]
L0017  cbnz     w8, L0024
L0018  ldr      w8, [x19, #0xa8]
L0019  cmp      w8, #1
L0020  b.lt     L0024
L0021  ldr      w8, [x19, #0xac]
L0022  sub      w8, w8, #1
L0023  str      w8, [x19, #0xac]
L0024  ldr      x8, [x19, #0x18]
L0025  cbz      x8, L0043
L0026  ldr      x8, [x8, #0x20]
L0027  ldr      x0, [x19, #0x10]
L0028  mov      x1, xzr
L0029  str      x8, [x19, #0x38]
L0030  bl       ActorEntityEventHelper::SendHeroAttackSuccessEvent
L0031  ldr      x0, [x19, #0x10]
L0032  mov      x1, xzr
L0033  bl       ActorEntityEventHelper::SendHeroAttackSuccess2Event
L0034  ldr      x0, [x19, #0x10]
L0035  cbz      x0, L0043
L0036  mov      w1, #0x417
L0037  mov      w3, #1
L0038  mov      x2, xzr
L0039  mov      w4, wzr
L0040  mov      x5, xzr
L0041  ldp      x19, x30, [sp], #0x10
L0042  b        Entity::SendVisualEvent
L0043  bl       ext_00011

; 99233  HeroSkill::get_HaveCopyDoubleHitSKill()
L0000  ldr      x8, [x0, #0x10]
L0001  cbz      x8, L0006
L0002  ldr      x8, [x8, #0xf0]
L0003  cmp      x8, #0
L0004  cset     w0, ne
L0005  ret
L0006  mov      w0, wzr
L0007  ret

; 99234  HeroSkill::CheckDoubleHit()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xe29]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0024
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0xb28]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0x4a0]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xaa0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00241
L0020  ldr      x0, [x0, #0x4a8]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x20, #0xe29]
L0024  ldrb     w8, [x19, #0x78]
L0025  cbz      w8, L0126
L0026  ldr      x0, [x19, #0x10]
L0027  cbz      x0, L0130
L0028  ldr      x8, [x0, #0xf0]
L0029  mov      x1, xzr
L0030  cmp      x8, #0
L0031  cset     w8, ne
L0032  strb     w8, [x0, #0xea]
L0033  bl       ActorEntity::ClearCopySKillData
L0034  ldr      x20, [x19, #0x10]
L0035  cbz      x20, L0130
L0036  ldr      x8, [x20, #0xf0]
L0037  cbz      x8, L0044
L0038  ldr      w9, [x19, #0x20]
L0039  str      w9, [x20, #0xf8]
L0040  ldr      x8, [x8, #0x10]
L0041  str      x8, [x20, #0x100]
L0042  ldr      x20, [x19, #0x10]
L0043  cbz      x20, L0130
L0044  ldr      x0, [x20, #0xa0]
L0045  cbz      x0, L0130
L0046  ldrb     w1, [x20, #0xea]
L0047  mov      x2, xzr
L0048  bl       BuffManger::GetDoubleHitData
L0049  str      x0, [x20, #0xf0]
L0050  ldr      x8, [x19, #0x10]
L0051  cbz      x8, L0130
L0052  ldr      x9, [x8, #0xf0]
L0053  cbz      x9, L0061
L0054  mov      w9, #0x101
L0055  strh     w9, [x8, #0xe8]
L0056  mov      x0, x19
L0057  ldp      x19, x30, [sp, #0x20]
L0058  ldp      x21, x20, [sp, #0x10]
L0059  ldp      x23, x22, [sp], #0x30
L0060  b        HeroSkill::CalcDoubleHitSpeed
L0061  ldrb     w9, [x8, #0xea]
L0062  strb     wzr, [x8, #0xe9]
L0063  cbz      w9, L0126
L0064  ldrb     w8, [x8, #0xe8]
L0065  cbz      w8, L0126
L0066  adrp     x20, ext_00001
L0067  ldr      x20, [x20, #0x698]
L0068  ldr      x0, [x20]
L0069  ldr      w8, [x0, #0xe0]
L0070  cbnz     w8, L0073
L0071  bl       ext_00016
L0072  ldr      x0, [x20]
L0073  ldr      x8, [x19, #0x18]
L0074  cbz      x8, L0130
L0075  ldr      x9, [x0, #0xb8]
L0076  ldr      x0, [x19, #0x30]
L0077  ldr      x1, [x8, #0x10]
L0078  adrp     x21, ext_00001
L0079  ldr      x20, [x9, #0x58]
L0080  ldr      x21, [x21, #0xaa0]
L0081  mov      x2, xzr
L0082  bl       FP::op_Subtraction
L0083  ldr      x8, [x21]
L0084  mov      x21, x0
L0085  ldr      w9, [x8, #0xe0]
L0086  cbnz     w9, L0089
L0087  mov      x0, x8
L0088  bl       ext_00016
L0089  mov      x0, x20
L0090  mov      x1, x21
L0091  mov      x2, xzr
L0092  bl       TSMath::Max
L0093  ldr      x8, [x19, #0x18]
L0094  cbz      x8, L0130
L0095  mov      x20, x0
L0096  ldr      x0, [x8, #0x58]
L0097  cbz      x0, L0130
L0098  add      x21, x19, #0xc0
L0099  mov      x1, x21
L0100  mov      x2, xzr
L0101  bl       FTimerMgr::DestroyTimer
L0102  ldr      x8, [x19, #0x18]
L0103  cbz      x8, L0130
L0104  adrp     x9, ext_00023
L0105  ldr      x9, [x9, #0xb28]
L0106  adrp     x23, ext_00241
L0107  ldr      x22, [x8, #0x58]
L0108  ldr      x0, [x9]
L0109  ldr      x23, [x23, #0x4a0]
L0110  bl       ext_00004
L0111  ldr      x2, [x23]
L0112  mov      x1, x19
L0113  mov      x3, xzr
L0114  mov      x23, x0
L0115  bl       ext_00024
L0116  cbz      x22, L0130
L0117  adrp     x8, ext_00241
L0118  ldr      x8, [x8, #0x4a8]
L0119  mov      x0, x22
L0120  mov      x2, x20
L0121  mov      x3, x23
L0122  ldr      x1, [x8]
L0123  mov      x4, xzr
L0124  bl       FTimerMgr::CreateOnceTimer
L0125  str      x0, [x21]
L0126  ldp      x19, x30, [sp, #0x20]
L0127  ldp      x21, x20, [sp, #0x10]
L0128  ldp      x23, x22, [sp], #0x30
L0129  ret
L0130  bl       ext_00011

; 99235  HeroSkill::OnSkillChange()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xe2a]
L0005  ldr      x20, [x20, #0xc40]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0xc40]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xe2a]
L0013  ldr      x0, [x20]
L0014  bl       ext_00030
L0015  cbz      x0, L0069
L0016  ldr      w1, [x19, #0x20]
L0017  mov      x2, xzr
L0018  bl       SkillConfigMgr::GetSkillBaseConfig
L0019  str      x0, [x19, #0xa0]
L0020  cbz      x0, L0043
L0021  ldrb     w8, [x19, #0xb0]
L0022  cbz      w8, L0036
L0023  ldr      w8, [x0, #0x40]
L0024  ldr      x9, [x19, #0x10]
L0025  str      w8, [x19, #0xa8]
L0026  cbz      x9, L0069
L0027  ldr      x9, [x9, #0x188]
L0028  cbz      x9, L0069
L0029  ldr      x9, [x9, #0x28]
L0030  cbz      x9, L0069
L0031  cmp      w8, #1
L0032  b.lt     L0036
L0033  ldr      w9, [x9, #0x1c0]
L0034  add      w8, w9, w8
L0035  str      w8, [x19, #0xac]
L0036  ldr      x8, [x0, #0x48]
L0037  mov      w1, #1
L0038  str      x8, [x19, #0x88]
L0039  ldr      x8, [x0, #0x38]
L0040  mov      x0, x19
L0041  str      x8, [x19, #0xb8]
L0042  bl       HeroSkill::CalcSpeedAtk
L0043  ldr      x0, [x20]
L0044  bl       ext_00030
L0045  cbz      x0, L0069
L0046  ldr      w1, [x19, #0x20]
L0047  mov      x2, xzr
L0048  bl       SkillConfigMgr::GetSkillBaseConfig
L0049  cbz      x0, L0066
L0050  ldrb     w8, [x0, #0x24]
L0051  mov      x20, x0
L0052  cmp      w8, #1
L0053  b.ne     L0059
L0054  mov      x0, x19
L0055  strb     w8, [x19, #0x40]
L0056  bl       HeroSkill::GetEnergyStorageHandle
L0057  str      x0, [x19, #0x48]
L0058  b        L0060
L0059  strb     wzr, [x19, #0x40]
L0060  ldrb     w8, [x20, #0x25]
L0061  cmp      w8, #0
L0062  cset     w8, ne
L0063  strb     w8, [x19, #0x50]
L0064  ldr      x8, [x20, #0x28]
L0065  str      x8, [x19, #0x58]
L0066  ldp      x19, x30, [sp, #0x10]
L0067  ldp      x21, x20, [sp], #0x20
L0068  ret
L0069  bl       ext_00011

; 99236  HeroSkill::GetEnergyStorageHandle()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xe2b]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00241
L0008  ldr      x0, [x0, #0x4b0]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00241
L0011  ldr      x0, [x0, #0x4b8]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0x4c0]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0xe2b]
L0018  ldr      x8, [x19, #0x10]
L0019  cbz      x8, L0055
L0020  ldr      x0, [x8, #0x228]
L0021  cbz      x0, L0055
L0022  ldr      w1, [x19, #0x20]
L0023  mov      x2, xzr
L0024  bl       SkillCaster::FindAttachPlayData
L0025  cbz      x0, L0057
L0026  mov      x19, x0
L0027  ldr      x0, [x0, #0x60]
L0028  cbz      x0, L0055
L0029  adrp     x21, ext_00241
L0030  adrp     x22, ext_00241
L0031  ldr      x21, [x21, #0x4b8]
L0032  ldr      x22, [x22, #0x4c0]
L0033  mov      w20, wzr
L0034  ldr      w8, [x0, #0x18]
L0035  cmp      w20, w8
L0036  b.ge     L0056
L0037  ldr      x2, [x21]
L0038  mov      w1, w20
L0039  bl       ext_00039
L0040  cbz      x0, L0052
L0041  ldr      x9, [x0]
L0042  ldr      x8, [x22]
L0043  ldrb     w11, [x9, #0x130]
L0044  ldrb     w10, [x8, #0x130]
L0045  cmp      w11, w10
L0046  b.lo     L0052
L0047  ldr      x9, [x9, #0xc8]
L0048  add      x9, x9, x10, lsl #3
L0049  ldur     x9, [x9, #-8]
L0050  cmp      x9, x8
L0051  b.eq     L0057
L0052  ldr      x0, [x19, #0x60]
L0053  add      w20, w20, #1
L0054  cbnz     x0, L0034
L0055  bl       ext_00011
L0056  mov      x0, xzr
L0057  ldp      x19, x30, [sp, #0x20]
L0058  ldp      x21, x20, [sp, #0x10]
L0059  ldr      x22, [sp], #0x30
L0060  ret

; 99237  HeroSkill::SkillManualAttack()
L0000  sub      sp, sp, #0xb0
L0001  str      x20, [sp, #0x90]
L0002  stp      x19, x30, [sp, #0xa0]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xe2c]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x688]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xe2c]
L0012  ldr      x0, [x19, #0x10]
L0013  cbz      x0, L0094
L0014  ldr      x8, [x0]
L0015  adrp     x20, ext_00001
L0016  ldr      x9, [x8, #0x268]
L0017  ldr      x1, [x8, #0x270]
L0018  ldr      x20, [x20, #0x688]
L0019  add      x8, sp, #0x58
L0020  blr      x9
L0021  ldur     q0, [sp, #0x58]
L0022  ldr      x8, [sp, #0x68]
L0023  ldr      x0, [x20]
L0024  str      q0, [sp, #0x70]
L0025  str      x8, [sp, #0x80]
L0026  ldr      w8, [x0, #0xe0]
L0027  cbnz     w8, L0030
L0028  bl       ext_00016
L0029  ldr      x0, [x20]
L0030  ldr      x8, [x0, #0xb8]
L0031  ldr      q0, [sp, #0x70]
L0032  add      x0, sp, #0x40
L0033  add      x1, sp, #0x20
L0034  ldr      x9, [x8, #0x48]
L0035  ldur     q1, [x8, #0x38]
L0036  ldr      x8, [sp, #0x80]
L0037  mov      x2, xzr
L0038  str      q0, [sp, #0x40]
L0039  str      x9, [sp, #0x30]
L0040  str      q1, [sp, #0x20]
L0041  str      x8, [sp, #0x50]
L0042  bl       TSVector::op_Inequality
L0043  tbz      w0, #0, L0073
L0044  ldr      x20, [x19, #0x10]
L0045  cbz      x20, L0094
L0046  ldr      x8, [x20]
L0047  mov      x0, x20
L0048  ldr      x9, [x8, #0x268]
L0049  ldr      x1, [x8, #0x270]
L0050  add      x8, sp, #0x70
L0051  blr      x9
L0052  ldr      q0, [sp, #0x70]
L0053  ldr      x8, [sp, #0x80]
L0054  mov      x1, sp
L0055  mov      x0, x20
L0056  mov      x2, xzr
L0057  str      q0, [sp]
L0058  str      x8, [sp, #0x10]
L0059  bl       ActorEntity::set_Forward
L0060  ldrb     w8, [x19, #0x40]
L0061  cbz      w8, L0075
L0062  ldr      x8, [x19, #0x48]
L0063  cbz      x8, L0073
L0064  mov      x0, x19
L0065  bl       HeroSkill::CheckDoubleHit
L0066  ldr      x0, [x19, #0x48]
L0067  cbz      x0, L0094
L0068  mov      x1, xzr
L0069  mov      x2, xzr
L0070  bl       SkillEnergyStorageHandle::HandlePlaySkill
L0071  mov      w19, #1
L0072  b        L0089
L0073  mov      w19, wzr
L0074  b        L0089
L0075  mov      x0, x19
L0076  bl       HeroSkill::CheckDoubleHit
L0077  ldr      x8, [x19, #0x10]
L0078  cbz      x8, L0094
L0079  ldr      x0, [x8, #0x228]
L0080  cbz      x0, L0094
L0081  ldr      w1, [x19, #0x20]
L0082  mov      w3, #1
L0083  mov      x2, xzr
L0084  mov      w4, wzr
L0085  mov      x5, xzr
L0086  mov      x6, xzr
L0087  mov      w19, #1
L0088  bl       SkillCaster::PlaySkill
L0089  mov      w0, w19
L0090  ldp      x19, x30, [sp, #0xa0]
L0091  ldr      x20, [sp, #0x90]
L0092  add      sp, sp, #0xb0
L0093  ret
L0094  bl       ext_00011

; 99238  HeroSkill::SkillAutoAttack()
L0000  sub      sp, sp, #0x190
L0001  str      x28, [sp, #0x150]
L0002  stp      x23, x22, [sp, #0x160]
L0003  stp      x21, x20, [sp, #0x170]
L0004  stp      x19, x30, [sp, #0x180]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xe2d]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x688]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xe2d]
L0017  adrp     x8, ext_00001
L0018  adrp     x23, ext_00001
L0019  ldrb     w9, [x19, #0x40]
L0020  ldr      x8, [x8, #0x698]
L0021  ldr      x23, [x23, #0x688]
L0022  add      x22, sp, #0xb8
L0023  cbz      w9, L0126
L0024  ldr      x9, [x19, #0x48]
L0025  cbz      x9, L0148
L0026  ldr      x9, [x19, #0x18]
L0027  cbz      x9, L0240
L0028  ldr      x0, [x8]
L0029  ldr      x20, [x9, #0x40]
L0030  ldr      x21, [x19, #0x10]
L0031  ldr      w8, [x0, #0xe0]
L0032  cbnz     w8, L0034
L0033  bl       ext_00016
L0034  mov      w0, #0x63
L0035  mov      x1, xzr
L0036  bl       FP::op_Implicit
L0037  cbz      x20, L0240
L0038  mov      x2, x0
L0039  mov      x0, x20
L0040  mov      x1, x21
L0041  mov      x3, xzr
L0042  bl       ActorEntityMgr::GetNearestTarget
L0043  mov      x1, xzr
L0044  mov      x2, xzr
L0045  mov      x20, x0
L0046  bl       ActorEntity::op_Equality
L0047  tbnz     w0, #0, L0148
L0048  mov      x0, x19
L0049  bl       HeroSkill::CheckDoubleHit
L0050  cbz      x20, L0240
L0051  ldr      x21, [x19, #0x10]
L0052  add      x8, sp, #0x130
L0053  mov      x0, x20
L0054  mov      x1, xzr
L0055  bl       ActorEntity::get_Position
L0056  ldr      q0, [sp, #0x130]
L0057  ldr      x8, [sp, #0x140]
L0058  str      q0, [sp, #0x110]
L0059  str      x8, [sp, #0x120]
L0060  cbz      x21, L0240
L0061  ldr      x8, [x21]
L0062  ldr      q0, [sp, #0x110]
L0063  ldr      x9, [sp, #0x120]
L0064  add      x1, sp, #0x130
L0065  ldr      x10, [x8, #0x298]
L0066  str      q0, [sp, #0x130]
L0067  str      x9, [sp, #0x140]
L0068  ldr      x2, [x8, #0x2a0]
L0069  mov      x0, x21
L0070  blr      x10
L0071  ldr      x21, [x19, #0x10]
L0072  add      x8, sp, #0xf0
L0073  mov      x0, x20
L0074  mov      x1, xzr
L0075  bl       ActorEntity::get_Position
L0076  ldr      q0, [sp, #0xf0]
L0077  ldr      x8, [sp, #0x100]
L0078  str      q0, [sp, #0x130]
L0079  str      x8, [sp, #0x140]
L0080  ldr      x0, [x19, #0x10]
L0081  cbz      x0, L0240
L0082  add      x8, sp, #0xd0
L0083  mov      x1, xzr
L0084  bl       ActorEntity::get_Position
L0085  ldr      q0, [sp, #0xd0]
L0086  ldr      x8, [sp, #0xe0]
L0087  ldr      x0, [x23]
L0088  str      q0, [sp, #0xf0]
L0089  str      x8, [sp, #0x100]
L0090  ldr      w8, [x0, #0xe0]
L0091  cbnz     w8, L0093
L0092  bl       ext_00016
L0093  ldr      x8, [sp, #0x140]
L0094  ldr      q0, [sp, #0x130]
L0095  ldr      q1, [sp, #0xf0]
L0096  ldr      x9, [sp, #0x100]
L0097  str      x8, [sp, #0xb0]
L0098  add      x8, sp, #0xb8
L0099  add      x0, sp, #0xa0
L0100  add      x1, sp, #0x80
L0101  mov      x2, xzr
L0102  str      q0, [sp, #0xa0]
L0103  str      q1, [sp, #0x80]
L0104  str      x9, [sp, #0x90]
L0105  bl       TSVector::op_Subtraction
L0106  ldr      q0, [x22]
L0107  ldr      x8, [sp, #0xc8]
L0108  str      q0, [sp, #0xd0]
L0109  str      x8, [sp, #0xe0]
L0110  cbz      x21, L0240
L0111  ldr      q0, [sp, #0xd0]
L0112  ldr      x8, [sp, #0xe0]
L0113  add      x1, sp, #0x60
L0114  mov      x0, x21
L0115  mov      x2, xzr
L0116  str      q0, [sp, #0x60]
L0117  str      x8, [sp, #0x70]
L0118  bl       ActorEntity::set_Forward
L0119  ldr      x0, [x19, #0x48]
L0120  cbz      x0, L0240
L0121  mov      x1, x20
L0122  mov      x2, xzr
L0123  bl       SkillEnergyStorageHandle::HandlePlaySkill
L0124  mov      w19, #1
L0125  b        L0233
L0126  ldr      x9, [x19, #0x18]
L0127  cbz      x9, L0240
L0128  ldr      x0, [x8]
L0129  ldr      x20, [x9, #0x40]
L0130  ldr      x21, [x19, #0x10]
L0131  ldr      w8, [x0, #0xe0]
L0132  cbnz     w8, L0134
L0133  bl       ext_00016
L0134  mov      w0, #0x63
L0135  mov      x1, xzr
L0136  bl       FP::op_Implicit
L0137  cbz      x20, L0240
L0138  mov      x2, x0
L0139  mov      x0, x20
L0140  mov      x1, x21
L0141  mov      x3, xzr
L0142  bl       ActorEntityMgr::GetNearestTarget
L0143  mov      x1, xzr
L0144  mov      x2, xzr
L0145  mov      x20, x0
L0146  bl       ActorEntity::op_Equality
L0147  tbz      w0, #0, L0150
L0148  mov      w19, wzr
L0149  b        L0233
L0150  mov      x0, x19
L0151  bl       HeroSkill::CheckDoubleHit
L0152  cbz      x20, L0240
L0153  ldr      x21, [x19, #0x10]
L0154  add      x8, sp, #0x130
L0155  mov      x0, x20
L0156  mov      x1, xzr
L0157  bl       ActorEntity::get_Position
L0158  ldr      q0, [sp, #0x130]
L0159  ldr      x8, [sp, #0x140]
L0160  str      q0, [sp, #0x110]
L0161  str      x8, [sp, #0x120]
L0162  cbz      x21, L0240
L0163  ldr      x8, [x21]
L0164  ldr      q0, [sp, #0x110]
L0165  ldr      x9, [sp, #0x120]
L0166  add      x1, sp, #0x130
L0167  ldr      x10, [x8, #0x298]
L0168  str      q0, [sp, #0x130]
L0169  str      x9, [sp, #0x140]
L0170  ldr      x2, [x8, #0x2a0]
L0171  mov      x0, x21
L0172  blr      x10
L0173  ldr      x21, [x19, #0x10]
L0174  add      x8, sp, #0xf0
L0175  mov      x0, x20
L0176  mov      x1, xzr
L0177  bl       ActorEntity::get_Position
L0178  ldr      q0, [sp, #0xf0]
L0179  ldr      x8, [sp, #0x100]
L0180  str      q0, [sp, #0x130]
L0181  str      x8, [sp, #0x140]
L0182  ldr      x0, [x19, #0x10]
L0183  cbz      x0, L0240
L0184  add      x8, sp, #0xd0
L0185  mov      x1, xzr
L0186  bl       ActorEntity::get_Position
L0187  ldr      q0, [sp, #0xd0]
L0188  ldr      x8, [sp, #0xe0]
L0189  ldr      x0, [x23]
L0190  str      q0, [sp, #0xf0]
L0191  str      x8, [sp, #0x100]
L0192  ldr      w8, [x0, #0xe0]
L0193  cbnz     w8, L0195
L0194  bl       ext_00016
L0195  ldr      x8, [sp, #0x140]
L0196  ldr      q0, [sp, #0x130]
L0197  ldr      q1, [sp, #0xf0]
L0198  ldr      x9, [sp, #0x100]
L0199  str      x8, [sp, #0x50]
L0200  add      x8, sp, #0xb8
L0201  add      x0, sp, #0x40
L0202  add      x1, sp, #0x20
L0203  mov      x2, xzr
L0204  str      q0, [sp, #0x40]
L0205  str      q1, [sp, #0x20]
L0206  str      x9, [sp, #0x30]
L0207  bl       TSVector::op_Subtraction
L0208  ldr      q0, [x22]
L0209  ldr      x8, [sp, #0xc8]
L0210  str      q0, [sp, #0xd0]
L0211  str      x8, [sp, #0xe0]
L0212  cbz      x21, L0240
L0213  ldr      q0, [sp, #0xd0]
L0214  ldr      x8, [sp, #0xe0]
L0215  mov      x1, sp
L0216  mov      x0, x21
L0217  mov      x2, xzr
L0218  str      q0, [sp]
L0219  str      x8, [sp, #0x10]
L0220  bl       ActorEntity::set_Forward
L0221  ldr      x8, [x19, #0x10]
L0222  cbz      x8, L0240
L0223  ldr      x0, [x8, #0x228]
L0224  cbz      x0, L0240
L0225  ldr      w1, [x19, #0x20]
L0226  mov      w3, #1
L0227  mov      x2, x20
L0228  mov      w4, wzr
L0229  mov      x5, xzr
L0230  mov      x6, xzr
L0231  mov      w19, #1
L0232  bl       SkillCaster::PlaySkill
L0233  mov      w0, w19
L0234  ldp      x19, x30, [sp, #0x180]
L0235  ldp      x21, x20, [sp, #0x170]
L0236  ldp      x23, x22, [sp, #0x160]
L0237  ldr      x28, [sp, #0x150]
L0238  add      sp, sp, #0x190
L0239  ret
L0240  bl       ext_00011

; 99239  HeroSkill::SkillAttack(isMustAutoAtk)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xe2e]
L0004  mov      w20, w1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x9c8]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xe2e]
L0012  mov      x0, x19
L0013  bl       HeroSkill::ProcessPreReload
L0014  ldr      w8, [x19, #0x20]
L0015  cbz      w8, L0027
L0016  mov      w2, #1
L0017  mov      x0, x19
L0018  mov      w1, wzr
L0019  bl       HeroSkill::CanAttack
L0020  tbz      w0, #0, L0027
L0021  ldr      x8, [x19, #0x80]
L0022  cbz      x8, L0083
L0023  ldrb     w9, [x8, #0x33]
L0024  cbnz     w9, L0027
L0025  ldrb     w8, [x8, #0x32]
L0026  cbz      w8, L0030
L0027  ldp      x19, x30, [sp, #0x10]
L0028  ldp      x21, x20, [sp], #0x20
L0029  ret
L0030  ldr      x0, [x19, #0x10]
L0031  cbz      x0, L0045
L0032  adrp     x8, ext_00001
L0033  ldr      x8, [x8, #0x9c8]
L0034  ldr      x9, [x0]
L0035  ldr      x8, [x8]
L0036  ldrb     w11, [x9, #0x130]
L0037  ldrb     w10, [x8, #0x130]
L0038  cmp      w11, w10
L0039  b.lo     L0045
L0040  ldr      x9, [x9, #0xc8]
L0041  add      x9, x9, x10, lsl #3
L0042  ldur     x9, [x9, #-8]
L0043  cmp      x9, x8
L0044  b.eq     L0078
L0045  ldr      x8, [x19, #0x18]
L0046  cbz      x8, L0083
L0047  cbz      x0, L0083
L0048  ldrb     w8, [x8, #0x50]
L0049  cbz      w8, L0053
L0050  ldr      x8, [x0, #0x90]
L0051  cbnz     x8, L0062
L0052  b        L0083
L0053  ldr      x8, [x0]
L0054  ldr      x9, [x8, #0x2a8]
L0055  ldr      x1, [x8, #0x2b0]
L0056  blr      x9
L0057  tbz      w0, #0, L0071
L0058  ldr      x8, [x19, #0x10]
L0059  cbz      x8, L0083
L0060  ldr      x8, [x8, #0x90]
L0061  cbz      x8, L0083
L0062  ldr      x8, [x8, #0x28]
L0063  cbz      x8, L0083
L0064  ldrb     w8, [x8, #0xa0]
L0065  cbnz     w8, L0071
L0066  tbnz     w20, #0, L0071
L0067  mov      x0, x19
L0068  bl       HeroSkill::SkillManualAttack
L0069  tbz      w0, #0, L0027
L0070  b        L0074
L0071  mov      x0, x19
L0072  bl       HeroSkill::SkillAutoAttack
L0073  tbz      w0, #0, L0027
L0074  mov      x0, x19
L0075  ldp      x19, x30, [sp, #0x10]
L0076  ldp      x21, x20, [sp], #0x20
L0077  b        HeroSkill::OnFinishFire
L0078  ldr      x8, [x0, #0x2f0]
L0079  cbz      x8, L0045
L0080  ldr      w8, [x8, #0x48]
L0081  cbnz     w8, L0027
L0082  b        L0045
L0083  bl       ext_00011

; 99240  HeroSkill::CanAttack(onlyCheckStatus, checkReload)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      x19, x0
L0003  ldr      x0, [x0, #0x10]
L0004  cbz      x0, L0042
L0005  ldr      w8, [x0, #0x84]
L0006  sub      w9, w8, #5
L0007  cmp      w9, #4
L0008  b.lo     L0016
L0009  cmp      w8, #0xa
L0010  b.eq     L0016
L0011  mov      w20, w1
L0012  mov      x1, xzr
L0013  mov      w21, w2
L0014  bl       ActorEntity::CheckBuffMuteAttack
L0015  tbz      w0, #0, L0020
L0016  ldp      x19, x30, [sp, #0x10]
L0017  mov      w0, wzr
L0018  ldp      x21, x20, [sp], #0x20
L0019  ret
L0020  ldr      x8, [x19, #0x10]
L0021  cbz      x8, L0032
L0022  ldr      x8, [x8, #0xf0]
L0023  cmp      x8, #0
L0024  cset     w8, eq
L0025  cbz      w8, L0034
L0026  tbz      w21, #0, L0034
L0027  and      w1, w20, #1
L0028  mov      x0, x19
L0029  bl       HeroSkill::ProcessReload
L0030  tbz      w0, #0, L0016
L0031  b        L0034
L0032  mov      w8, #1
L0033  cbnz     w8, L0026
L0034  tbnz     w20, #0, L0038
L0035  mov      x0, x19
L0036  mov      w1, wzr
L0037  bl       HeroSkill::CalcSpeedAtk
L0038  mov      x0, x19
L0039  ldp      x19, x30, [sp, #0x10]
L0040  ldp      x21, x20, [sp], #0x20
L0041  b        HeroSkill::IsReachAttackInternalTime
L0042  bl       ext_00011

; 99241  HeroSkill::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xe2f]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0023
L0006  adrp     x0, ext_00137
L0007  ldr      x0, [x0, #0x130]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00023
L0010  ldr      x0, [x0, #0xb28]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xa80]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00241
L0016  ldr      x0, [x0, #0x480]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00241
L0019  ldr      x0, [x0, #0x488]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x20, #0xe2f]
L0023  ldr      x8, [x19, #0x10]
L0024  cbz      x8, L0065
L0025  adrp     x9, ext_00137
L0026  ldr      x9, [x9, #0x130]
L0027  adrp     x21, ext_00241
L0028  ldr      x20, [x8, #0x200]
L0029  ldr      x0, [x9]
L0030  ldr      x21, [x21, #0x488]
L0031  bl       ext_00004
L0032  ldr      x2, [x21]
L0033  mov      x1, x19
L0034  mov      x3, xzr
L0035  mov      x21, x0
L0036  bl       ext_00170
L0037  cbz      x20, L0076
L0038  adrp     x8, ext_00184
L0039  ldr      x8, [x8, #0xa80]
L0040  mov      w1, #0xa
L0041  mov      x0, x20
L0042  mov      x2, x21
L0043  ldr      x3, [x8]
L0044  bl       ext_00210
L0045  ldr      x8, [x19, #0x10]
L0046  cbz      x8, L0065
L0047  adrp     x9, ext_00023
L0048  ldr      x9, [x9, #0xb28]
L0049  adrp     x21, ext_00241
L0050  ldr      x20, [x8, #0x200]
L0051  ldr      x0, [x9]
L0052  ldr      x21, [x21, #0x480]
L0053  bl       ext_00004
L0054  ldr      x2, [x21]
L0055  mov      x1, x19
L0056  mov      x3, xzr
L0057  mov      x21, x0
L0058  bl       ext_00024
L0059  cbz      x20, L0076
L0060  mov      w1, #4
L0061  mov      x0, x20
L0062  mov      x2, x21
L0063  mov      x3, xzr
L0064  bl       ActorEntityEventDispatcher::RemoveEventListener
L0065  mov      x0, x19
L0066  bl       HeroSkill::DestroyPreloadBullet
L0067  ldr      x8, [x19, #0x18]
L0068  cbz      x8, L0076
L0069  ldr      x0, [x8, #0x58]
L0070  cbz      x0, L0076
L0071  add      x1, x19, #0xc0
L0072  ldp      x19, x30, [sp, #0x10]
L0073  mov      x2, xzr
L0074  ldp      x21, x20, [sp], #0x20
L0075  b        FTimerMgr::DestroyTimer
L0076  bl       ext_00011

; 99242  HeroSkill::DestroyPreloadBullet()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xe30]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00137
L0007  ldr      x0, [x0, #0x80]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xe30]
L0011  ldr      x8, [x19, #0x18]
L0012  cbz      x8, L0034
L0013  ldr      x0, [x8, #0x58]
L0014  cbz      x0, L0034
L0015  add      x1, x19, #0x60
L0016  mov      x2, xzr
L0017  bl       FTimerMgr::DestroyTimer
L0018  ldr      x8, [x19, #0x70]
L0019  cbz      x8, L0034
L0020  ldp      w2, w9, [x8, #0x18]
L0021  add      w9, w9, #1
L0022  cmp      w2, #1
L0023  stp      wzr, w9, [x8, #0x18]
L0024  b.lt     L0029
L0025  ldr      x0, [x8, #0x10]
L0026  mov      w1, wzr
L0027  mov      x3, xzr
L0028  bl       ext_00059
L0029  mov      w8, #1
L0030  strb     w8, [x19, #0x68]
L0031  ldp      x19, x30, [sp, #0x10]
L0032  ldr      x20, [sp], #0x20
L0033  ret
L0034  bl       ext_00011

; 99243  HeroSkill::IsReachAttackInternalTime()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xe31]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xe31]
L0012  ldr      x8, [x19, #0x18]
L0013  cbz      x8, L0049
L0014  adrp     x22, ext_00001
L0015  ldr      x22, [x22, #0x698]
L0016  ldr      x20, [x8, #0x20]
L0017  ldr      x21, [x19, #0x38]
L0018  ldr      x0, [x22]
L0019  ldr      w8, [x0, #0xe0]
L0020  cbnz     w8, L0022
L0021  bl       ext_00016
L0022  mov      x0, x20
L0023  mov      x1, x21
L0024  mov      x2, xzr
L0025  bl       FP::op_Subtraction
L0026  ldr      x1, [x19, #0x30]
L0027  mov      x2, xzr
L0028  bl       FP::op_GreaterThanOrEqual
L0029  tbz      w0, #0, L0035
L0030  ldp      x19, x30, [sp, #0x20]
L0031  ldp      x21, x20, [sp, #0x10]
L0032  mov      w0, #1
L0033  ldr      x22, [sp], #0x30
L0034  ret
L0035  ldr      x0, [x22]
L0036  ldr      x19, [x19, #0x38]
L0037  ldr      w8, [x0, #0xe0]
L0038  cbnz     w8, L0041
L0039  bl       ext_00016
L0040  ldr      x0, [x22]
L0041  ldr      x8, [x0, #0xb8]
L0042  mov      x0, x19
L0043  ldp      x19, x30, [sp, #0x20]
L0044  ldp      x21, x20, [sp, #0x10]
L0045  ldr      x1, [x8, #0x30]
L0046  mov      x2, xzr
L0047  ldr      x22, [sp], #0x30
L0048  b        FP::op_Equality
L0049  bl       ext_00011

; 99244  HeroSkill::ResetAttack()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xe32]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xe32]
L0013  ldr      x0, [x20]
L0014  ldr      w8, [x0, #0xe0]
L0015  cbnz     w8, L0018
L0016  bl       ext_00016
L0017  ldr      x0, [x20]
L0018  ldr      x8, [x0, #0xb8]
L0019  ldr      x8, [x8, #0x30]
L0020  str      x8, [x19, #0x38]
L0021  ldp      x19, x30, [sp, #0x10]
L0022  ldp      x21, x20, [sp], #0x20
L0023  ret

; 99245  HeroSkill::EnterPreReloadState()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  ldr      x0, [x0, #0x10]
L0003  mov      w1, #0xf
L0004  mov      x2, xzr
L0005  mov      x3, xzr
L0006  strb     wzr, [x19, #0x68]
L0007  bl       ActorEntityEventHelper::SendStateEvent
L0008  mov      x0, x19
L0009  ldp      x19, x30, [sp], #0x10
L0010  b        HeroSkill::DoBulletFlyBack

; 99246  HeroSkill::EnterReloadState()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x18]
L0002  mov      w9, #1
L0003  strb     w9, [x0, #0x90]
L0004  cbz      x8, L0027
L0005  ldr      x9, [x8, #0x20]
L0006  ldr      x8, [x0, #0x80]
L0007  mov      x19, x0
L0008  str      x9, [x0, #0x98]
L0009  cbz      x8, L0011
L0010  ldr      x8, [x8, #0x20]
L0011  cmp      x8, x19
L0012  b.eq     L0015
L0013  ldp      x19, x30, [sp], #0x10
L0014  ret
L0015  ldr      x0, [x19, #0x10]
L0016  mov      w1, #0x10
L0017  mov      x2, xzr
L0018  mov      x3, xzr
L0019  bl       ActorEntityEventHelper::SendStateEvent
L0020  ldr      x0, [x19, #0x10]
L0021  mov      x1, xzr
L0022  bl       ActorEntityEventHelper::SendReloadEvent
L0023  ldr      x0, [x19, #0x10]
L0024  mov      x1, xzr
L0025  ldp      x19, x30, [sp], #0x10
L0026  b        ActorEntityEventHelper::SendReload2Event
L0027  bl       ext_00011

; 99247  HeroSkill::ProcessPreReload()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0014
L0003  ldr      w8, [x8, #0x84]
L0004  cmp      w8, #8
L0005  b.ne     L0012
L0006  ldrb     w8, [x0, #0x50]
L0007  cbz      w8, L0012
L0008  ldrb     w8, [x0, #0x68]
L0009  cbz      w8, L0012
L0010  ldr      x30, [sp], #0x10
L0011  b        HeroSkill::EnterReloadState
L0012  ldr      x30, [sp], #0x10
L0013  ret
L0014  bl       ext_00011

; 99248  HeroSkill::TriggerReloadEnd()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  ldr      x0, [x0, #0x10]
L0003  cbz      x0, L0030
L0004  ldr      x8, [x0, #0x188]
L0005  cbz      x8, L0030
L0006  ldr      x9, [x8, #0x28]
L0007  cbz      x9, L0030
L0008  ldr      w8, [x19, #0xa8]
L0009  ldr      w9, [x9, #0x1c0]
L0010  strb     wzr, [x19, #0x90]
L0011  cmp      w8, #1
L0012  b.lt     L0015
L0013  add      w8, w9, w8
L0014  str      w8, [x19, #0xac]
L0015  mov      w1, #0x11
L0016  mov      x2, xzr
L0017  mov      x3, xzr
L0018  bl       ActorEntityEventHelper::SendStateEvent
L0019  ldrb     w8, [x19, #0x78]
L0020  cbz      w8, L0028
L0021  ldr      x0, [x19, #0x10]
L0022  mov      x1, xzr
L0023  bl       ActorEntityEventHelper::SendReloadEndEvent
L0024  ldr      x0, [x19, #0x10]
L0025  mov      x1, xzr
L0026  ldp      x19, x30, [sp], #0x10
L0027  b        ActorEntityEventHelper::SendReloadEnd2Event
L0028  ldp      x19, x30, [sp], #0x10
L0029  ret
L0030  bl       ext_00011

; 99249  HeroSkill::ProcessReload(onlyCheckStatus)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xe33]
L0005  mov      w20, w1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00137
L0012  ldr      x0, [x0, #0x88]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xe33]
L0016  ldrb     w8, [x19, #0x90]
L0017  cbz      w8, L0053
L0018  ldr      x8, [x19, #0x18]
L0019  cbz      x8, L0103
L0020  adrp     x9, ext_00001
L0021  ldr      x9, [x9, #0x698]
L0022  ldr      x21, [x8, #0x20]
L0023  ldr      x22, [x19, #0x98]
L0024  ldr      x0, [x9]
L0025  ldr      w8, [x0, #0xe0]
L0026  cbnz     w8, L0028
L0027  bl       ext_00016
L0028  mov      x0, x21
L0029  mov      x1, x22
L0030  mov      x2, xzr
L0031  bl       FP::op_Subtraction
L0032  mov      x21, x0
L0033  mov      x0, x19
L0034  bl       HeroSkill::get_ReloadTime
L0035  mov      x1, x0
L0036  mov      x0, x21
L0037  mov      x2, xzr
L0038  bl       FP::op_GreaterThan
L0039  tbz      w0, #0, L0097
L0040  ldr      x8, [x19, #0x10]
L0041  cbz      x8, L0103
L0042  ldr      x8, [x8, #0x188]
L0043  cbz      x8, L0103
L0044  ldr      x8, [x8, #0x28]
L0045  cbz      x8, L0103
L0046  ldr      w9, [x19, #0xa8]
L0047  ldr      w8, [x8, #0x1c0]
L0048  add      w21, w8, w9
L0049  tbnz     w20, #0, L0054
L0050  mov      x0, x19
L0051  bl       HeroSkill::TriggerReloadEnd
L0052  b        L0054
L0053  ldr      w21, [x19, #0xac]
L0054  cmp      w21, #0
L0055  b.le     L0058
L0056  mov      w8, #1
L0057  b        L0098
L0058  ldr      w8, [x19, #0xa8]
L0059  cmp      w8, #1
L0060  b.lt     L0056
L0061  ldr      x0, [x19, #0x10]
L0062  cbz      x0, L0103
L0063  mov      x1, xzr
L0064  bl       ActorEntity::get_IsDontConsumeBullets
L0065  tbnz     w0, #0, L0056
L0066  mov      x0, x19
L0067  bl       HeroSkill::IsSkillEnd
L0068  eor      w8, w0, #1
L0069  tbnz     w8, #0, L0098
L0070  tbnz     w20, #0, L0098
L0071  ldrb     w8, [x19, #0x50]
L0072  cbz      w8, L0095
L0073  ldrb     w8, [x19, #0x68]
L0074  cbz      w8, L0098
L0075  ldr      x8, [x19, #0x70]
L0076  cbz      x8, L0103
L0077  ldr      w8, [x8, #0x18]
L0078  cmp      w8, #1
L0079  b.lt     L0097
L0080  mov      x0, x19
L0081  bl       HeroSkill::IsCanPreReload
L0082  tbz      w0, #0, L0097
L0083  mov      x0, x19
L0084  bl       HeroSkill::HaveWaitingSkillPlay
L0085  tbnz     w0, #0, L0097
L0086  ldr      x0, [x19, #0x10]
L0087  mov      w1, #0xf
L0088  mov      x2, xzr
L0089  mov      x3, xzr
L0090  strb     wzr, [x19, #0x68]
L0091  bl       ActorEntityEventHelper::SendStateEvent
L0092  mov      x0, x19
L0093  bl       HeroSkill::DoBulletFlyBack
L0094  b        L0097
L0095  mov      x0, x19
L0096  bl       HeroSkill::EnterReloadState
L0097  mov      w8, wzr
L0098  ldp      x19, x30, [sp, #0x20]
L0099  ldp      x21, x20, [sp, #0x10]
L0100  and      w0, w8, #1
L0101  ldr      x22, [sp], #0x30
L0102  ret
L0103  bl       ext_00011

; 99250  HeroSkill::HaveWaitingSkillPlay()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0008
L0003  ldr      x0, [x8, #0x228]
L0004  cbz      x0, L0008
L0005  mov      x1, xzr
L0006  ldr      x30, [sp], #0x10
L0007  b        SkillCaster::HaveWaitingSkillPlay
L0008  bl       ext_00011

; 99251  HeroSkill::IsSkillEnd()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xe34]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xe34]
L0012  ldr      x8, [x19, #0x10]
L0013  cbz      x8, L0073
L0014  ldr      x0, [x8, #0x228]
L0015  cbz      x0, L0073
L0016  ldr      w1, [x19, #0x20]
L0017  mov      x2, xzr
L0018  bl       SkillCaster::FindAttachPlayData
L0019  cbz      x0, L0068
L0020  ldr      x8, [x0, #0x38]
L0021  cbz      x8, L0068
L0022  ldr      x8, [x8, #0x10]
L0023  cbz      x8, L0068
L0024  ldr      x9, [x8, #0x18]
L0025  cbz      x9, L0068
L0026  cbz      w9, L0074
L0027  ldr      x8, [x8, #0x20]
L0028  cbz      x8, L0073
L0029  ldr      x8, [x8, #0x68]
L0030  cbz      x8, L0073
L0031  adrp     x22, ext_00001
L0032  ldr      x22, [x22, #0x698]
L0033  ldr      x20, [x8, #0x10]
L0034  ldr      x21, [x19, #0x30]
L0035  ldr      x0, [x22]
L0036  ldr      w8, [x0, #0xe0]
L0037  cbnz     w8, L0039
L0038  bl       ext_00016
L0039  mov      x0, x20
L0040  mov      x1, x21
L0041  mov      x2, xzr
L0042  bl       FP::op_Division
L0043  ldr      x8, [x22]
L0044  mov      x2, xzr
L0045  ldr      x8, [x8, #0xb8]
L0046  ldr      x1, [x8, #0x18]
L0047  bl       FP::op_GreaterThan
L0048  tbz      w0, #0, L0050
L0049  ldr      x20, [x19, #0x30]
L0050  ldr      x8, [x19, #0x18]
L0051  cbz      x8, L0073
L0052  ldr      x0, [x22]
L0053  ldr      x21, [x8, #0x20]
L0054  ldr      x19, [x19, #0x38]
L0055  ldr      w8, [x0, #0xe0]
L0056  cbnz     w8, L0058
L0057  bl       ext_00016
L0058  mov      x0, x21
L0059  mov      x1, x19
L0060  mov      x2, xzr
L0061  bl       FP::op_Subtraction
L0062  mov      x1, x20
L0063  mov      x2, xzr
L0064  bl       FP::op_LessThan
L0065  tbz      w0, #0, L0068
L0066  mov      w0, wzr
L0067  b        L0069
L0068  mov      w0, #1
L0069  ldp      x19, x30, [sp, #0x20]
L0070  ldp      x21, x20, [sp, #0x10]
L0071  ldr      x22, [sp], #0x30
L0072  ret
L0073  bl       ext_00011
L0074  bl       ext_00012

; 99252  HeroSkill::ActiveAddMagazines(num)
L0000  ldr      w8, [x0, #0xac]
L0001  add      w8, w8, w1
L0002  str      w8, [x0, #0xac]
L0003  ret

; 99253  HeroSkill::CalcSpeedAtk(forceUpdate)
L0000  sub      sp, sp, #0x50
L0001  str      x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_00000
L0006  ldrb     w8, [x21, #0xe35]
L0007  mov      w20, w1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0036
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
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
L0031  adrp     x0, ext_00001
L0032  ldr      x0, [x0, #0xaa0]
L0033  bl       ext_00002
L0034  mov      w8, #1
L0035  strb     w8, [x21, #0xe35]
L0036  ldr      x8, [x19, #0x10]
L0037  cbz      x8, L0170
L0038  ldrb     w9, [x8, #0xe8]
L0039  cbnz     w9, L0164
L0040  adrp     x24, ext_00001
L0041  ldr      x24, [x24, #0x698]
L0042  ldr      x0, [x24]
L0043  ldr      w9, [x0, #0xe0]
L0044  cbnz     w9, L0048
L0045  bl       ext_00016
L0046  ldr      x0, [x24]
L0047  ldr      x8, [x19, #0x10]
L0048  cbz      x8, L0170
L0049  ldr      x8, [x8, #0x188]
L0050  cbz      x8, L0170
L0051  ldr      x8, [x8, #0x28]
L0052  cbz      x8, L0170
L0053  ldr      x9, [x0, #0xb8]
L0054  adrp     x23, ext_00001
L0055  mov      x0, x8
L0056  mov      x1, xzr
L0057  ldr      x21, [x9, #0x18]
L0058  ldr      x22, [x9, #0x58]
L0059  ldr      x23, [x23, #0xaa0]
L0060  bl       ActorAttrData::get_AtkSpeed
L0061  mov      x1, x0
L0062  mov      x0, x21
L0063  mov      x2, xzr
L0064  bl       FP::op_Addition
L0065  ldr      x8, [x23]
L0066  mov      x23, x0
L0067  ldr      w9, [x8, #0xe0]
L0068  cbnz     w9, L0071
L0069  mov      x0, x8
L0070  bl       ext_00016
L0071  mov      x0, x22
L0072  mov      x1, x23
L0073  mov      x2, xzr
L0074  bl       TSMath::Max
L0075  mov      x1, x0
L0076  mov      x0, x21
L0077  mov      x2, xzr
L0078  bl       FP::op_Division
L0079  ldr      x8, [x19, #0x10]
L0080  cbz      x8, L0170
L0081  ldr      x8, [x8, #0x188]
L0082  cbz      x8, L0170
L0083  ldr      x8, [x8, #0x28]
L0084  cbz      x8, L0170
L0085  ldr      x9, [x24]
L0086  mov      x21, x0
L0087  ldr      w0, [x8, #0xb0]
L0088  mov      x1, xzr
L0089  ldr      x9, [x9, #0xb8]
L0090  ldr      x22, [x9, #0x18]
L0091  ldr      x23, [x9, #0x58]
L0092  bl       FP::op_Implicit
L0093  mov      x1, x0
L0094  mov      x0, x22
L0095  mov      x2, xzr
L0096  bl       FP::op_Addition
L0097  mov      x1, x0
L0098  mov      x0, x23
L0099  mov      x2, xzr
L0100  bl       TSMath::Max
L0101  mov      x1, x0
L0102  mov      x0, x22
L0103  mov      x2, xzr
L0104  bl       FP::op_Division
L0105  mov      x1, x0
L0106  mov      x0, x21
L0107  mov      x2, xzr
L0108  bl       FP::op_Multiply
L0109  ldr      x8, [x19, #0x28]
L0110  mov      x21, x0
L0111  mov      x1, x21
L0112  mov      x2, xzr
L0113  mov      x0, x8
L0114  bl       FP::op_Inequality
L0115  tbnz     w0, #0, L0117
L0116  tbz      w20, #0, L0164
L0117  ldr      x8, [x19, #0xa0]
L0118  cbz      x8, L0139
L0119  adrp     x9, ext_00191
L0120  ldr      x9, [x9, #0xed8]
L0121  ldrb     w1, [x8, #0x34]
L0122  add      x0, sp, #0x1c
L0123  strh     wzr, [sp, #0x1c]
L0124  ldr      x2, [x9]
L0125  bl       ext_00256
L0126  ldrh     w8, [sp, #0x1c]
L0127  tst      w8, #0xff
L0128  b.eq     L0138
L0129  adrp     x9, ext_00017
L0130  ldr      x9, [x9, #0x980]
L0131  lsr      w1, w8, #8
L0132  add      x0, sp, #8
L0133  str      xzr, [sp, #8]
L0134  ldr      x2, [x9]
L0135  bl       ext_00227
L0136  ldr      x8, [sp, #8]
L0137  b        L0139
L0138  mov      x8, xzr
L0139  ldr      x20, [x19, #0xb8]
L0140  tst      w8, #0xff
L0141  b.eq     L0155
L0142  lsr      x8, x8, #0x20
L0143  cmp      w8, #1
L0144  b.lt     L0155
L0145  str      x20, [x19, #0x30]
L0146  ldr      x0, [x24]
L0147  ldr      w8, [x0, #0xe0]
L0148  cbnz     w8, L0150
L0149  bl       ext_00016
L0150  mov      w0, #1
L0151  mov      x1, xzr
L0152  bl       FP::op_Implicit
L0153  str      x0, [x19, #0x28]
L0154  b        L0164
L0155  ldr      x0, [x24]
L0156  ldr      w8, [x0, #0xe0]
L0157  cbnz     w8, L0159
L0158  bl       ext_00016
L0159  mov      x0, x20
L0160  mov      x1, x21
L0161  mov      x2, xzr
L0162  bl       FP::op_Multiply
L0163  stp      x21, x0, [x19, #0x28]
L0164  ldp      x19, x30, [sp, #0x40]
L0165  ldp      x21, x20, [sp, #0x30]
L0166  ldp      x23, x22, [sp, #0x20]
L0167  ldr      x24, [sp, #0x10]
L0168  add      sp, sp, #0x50
L0169  ret
L0170  bl       ext_00011

; 99254  HeroSkill::CalcDoubleHitSpeed()
L0000  sub      sp, sp, #0x30
L0001  str      x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xe36]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0030
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00017
L0011  ldr      x0, [x0, #0x958]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00191
L0014  ldr      x0, [x0, #0xed0]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00017
L0017  ldr      x0, [x0, #0x980]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00191
L0020  ldr      x0, [x0, #0xed8]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00191
L0023  ldr      x0, [x0, #0xee0]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00017
L0026  ldr      x0, [x0, #0x960]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x20, #0xe36]
L0030  ldr      x8, [x19, #0x10]
L0031  cbz      x8, L0102
L0032  ldrb     w8, [x8, #0xe8]
L0033  cbz      w8, L0098
L0034  adrp     x20, ext_00001
L0035  ldr      x8, [x19, #0xa0]
L0036  ldr      x20, [x20, #0x698]
L0037  cbz      x8, L0071
L0038  adrp     x9, ext_00191
L0039  ldr      x9, [x9, #0xed8]
L0040  ldrb     w1, [x8, #0x34]
L0041  add      x0, sp, #0x1c
L0042  strh     wzr, [sp, #0x1c]
L0043  ldr      x2, [x9]
L0044  bl       ext_00256
L0045  ldrh     w8, [sp, #0x1c]
L0046  tst      w8, #0xff
L0047  b.eq     L0071
L0048  adrp     x9, ext_00017
L0049  ldr      x9, [x9, #0x980]
L0050  lsr      w1, w8, #8
L0051  add      x0, sp, #8
L0052  str      xzr, [sp, #8]
L0053  ldr      x2, [x9]
L0054  bl       ext_00227
L0055  ldrb     w8, [sp, #8]
L0056  cbz      w8, L0071
L0057  ldr      w8, [sp, #0xc]
L0058  cmp      w8, #1
L0059  b.lt     L0071
L0060  ldr      x8, [x19, #0xb8]
L0061  str      x8, [x19, #0x30]
L0062  ldr      x0, [x20]
L0063  ldr      w8, [x0, #0xe0]
L0064  cbnz     w8, L0066
L0065  bl       ext_00016
L0066  mov      w0, #1
L0067  mov      x1, xzr
L0068  bl       FP::op_Implicit
L0069  str      x0, [x19, #0x28]
L0070  b        L0098
L0071  ldr      x0, [x20]
L0072  ldr      w8, [x0, #0xe0]
L0073  cbnz     w8, L0076
L0074  bl       ext_00016
L0075  ldr      x0, [x20]
L0076  ldr      x8, [x19, #0x10]
L0077  cbz      x8, L0102
L0078  ldr      x8, [x8, #0x188]
L0079  cbz      x8, L0102
L0080  ldr      x8, [x8, #0x28]
L0081  cbz      x8, L0102
L0082  ldr      x9, [x0, #0xb8]
L0083  ldr      x1, [x8, #0xe8]
L0084  mov      x2, xzr
L0085  ldr      x20, [x9, #0x18]
L0086  mov      x0, x20
L0087  bl       FP::op_Addition
L0088  mov      x1, x0
L0089  mov      x0, x20
L0090  mov      x2, xzr
L0091  bl       FP::op_Division
L0092  ldr      x8, [x19, #0xb8]
L0093  mov      x1, x0
L0094  mov      x2, xzr
L0095  mov      x0, x8
L0096  bl       FP::op_Multiply
L0097  str      x0, [x19, #0x30]
L0098  ldp      x19, x30, [sp, #0x20]
L0099  ldr      x20, [sp, #0x10]
L0100  add      sp, sp, #0x30
L0101  ret
L0102  bl       ext_00011

; 99255  HeroSkill::IsCanPreReload()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xe37]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00137
L0007  ldr      x0, [x0, #0x88]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00137
L0010  ldr      x0, [x0, #0x90]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xe37]
L0014  ldr      x0, [x19, #0x70]
L0015  cbz      x0, L0032
L0016  adrp     x21, ext_00137
L0017  ldr      x21, [x21, #0x90]
L0018  mov      w20, wzr
L0019  ldr      w8, [x0, #0x18]
L0020  cmp      w20, w8
L0021  b.ge     L0033
L0022  ldr      x2, [x21]
L0023  mov      w1, w20
L0024  bl       ext_00039
L0025  cbz      x0, L0032
L0026  mov      x1, xzr
L0027  bl       FlyBullet::FlyToTargetDis
L0028  tbz      w0, #0, L0035
L0029  ldr      x0, [x19, #0x70]
L0030  add      w20, w20, #1
L0031  cbnz     x0, L0019
L0032  bl       ext_00011
L0033  mov      w0, #1
L0034  b        L0036
L0035  mov      w0, wzr
L0036  ldp      x19, x30, [sp, #0x10]
L0037  ldp      x21, x20, [sp], #0x20
L0038  ret

; 99256  HeroSkill::DoBulletFlyBack()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xe38]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0025
L0008  adrp     x0, ext_00023
L0009  ldr      x0, [x0, #0xb28]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x4c8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00137
L0015  ldr      x0, [x0, #0x88]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00137
L0018  ldr      x0, [x0, #0x90]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00241
L0021  ldr      x0, [x0, #0x4d0]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x20, #0xe38]
L0025  ldr      x0, [x19, #0x70]
L0026  cbz      x0, L0073
L0027  adrp     x21, ext_00137
L0028  adrp     x24, ext_00023
L0029  adrp     x22, ext_00241
L0030  adrp     x23, ext_00241
L0031  ldr      x21, [x21, #0x90]
L0032  ldr      x24, [x24, #0xb28]
L0033  ldr      x22, [x22, #0x4c8]
L0034  ldr      x23, [x23, #0x4d0]
L0035  mov      w20, wzr
L0036  ldr      w8, [x0, #0x18]
L0037  cmp      w20, w8
L0038  b.ge     L0049
L0039  ldr      x2, [x21]
L0040  mov      w1, w20
L0041  bl       ext_00039
L0042  cbz      x0, L0073
L0043  mov      x1, xzr
L0044  bl       FlyBullet::TriggerFlyBack
L0045  ldr      x0, [x19, #0x70]
L0046  add      w20, w20, #1
L0047  cbnz     x0, L0036
L0048  b        L0073
L0049  ldr      x8, [x19, #0x18]
L0050  cbz      x8, L0073
L0051  ldr      x0, [x24]
L0052  ldr      x21, [x8, #0x58]
L0053  ldr      x20, [x19, #0x58]
L0054  bl       ext_00004
L0055  ldr      x2, [x22]
L0056  mov      x1, x19
L0057  mov      x3, xzr
L0058  mov      x22, x0
L0059  bl       ext_00024
L0060  cbz      x21, L0073
L0061  ldr      x1, [x23]
L0062  mov      x0, x21
L0063  mov      x2, x20
L0064  mov      x3, x22
L0065  mov      x4, xzr
L0066  bl       FTimerMgr::CreateOnceTimer
L0067  str      x0, [x19, #0x60]
L0068  ldp      x19, x30, [sp, #0x30]
L0069  ldp      x21, x20, [sp, #0x20]
L0070  ldp      x23, x22, [sp, #0x10]
L0071  ldr      x24, [sp], #0x40
L0072  ret
L0073  bl       ext_00011

; 99257  HeroSkill::<CheckDoubleHit>b__46_0()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0007
L0003  mov      w1, #1
L0004  strb     wzr, [x8, #0xe8]
L0005  ldr      x30, [sp], #0x10
L0006  b        HeroSkill::CalcSpeedAtk
L0007  bl       ext_00011

; 99258  HeroSkill::<DoBulletFlyBack>b__68_0()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xe39]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00137
L0007  ldr      x0, [x0, #0x80]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xe39]
L0011  ldr      x8, [x19, #0x70]
L0012  mov      w9, #1
L0013  strb     w9, [x19, #0x68]
L0014  cbz      x8, L0028
L0015  ldp      w2, w9, [x8, #0x18]
L0016  add      w9, w9, #1
L0017  cmp      w2, #1
L0018  stp      wzr, w9, [x8, #0x18]
L0019  b.lt     L0024
L0020  ldr      x0, [x8, #0x10]
L0021  mov      w1, wzr
L0022  mov      x3, xzr
L0023  bl       ext_00059
L0024  mov      x0, x19
L0025  ldp      x19, x30, [sp, #0x10]
L0026  ldr      x20, [sp], #0x20
L0027  b        HeroSkill::EnterReloadState
L0028  bl       ext_00011
