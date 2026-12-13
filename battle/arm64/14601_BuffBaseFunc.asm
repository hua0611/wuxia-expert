; 98554  BuffBaseFunc::get_Context()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x20]
L0002  cbz      x8, L0006
L0003  ldr      x0, [x8, #0x10]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 98555  BuffBaseFunc::get_Owner()
L0000  ldr      x0, [x0, #0x20]
L0001  ret

; 98556  BuffBaseFunc::Create(item, ownActor, casterActor, funcConfig, fromSkillId)
L0000  ldr      x8, [x0]
L0001  stp      x1, x4, [x0, #0x10]
L0002  stp      x2, x3, [x0, #0x20]
L0003  str      w5, [x0, #0x30]
L0004  ldp      x2, x1, [x8, #0x188]
L0005  br       x2

; 98557  BuffBaseFunc::Replace(caster)
L0000  str      x1, [x0, #0x28]
L0001  ret

; 98558  BuffBaseFunc::Destroy()
L0000  ldr      x8, [x0]
L0001  ldp      x2, x1, [x8, #0x198]
L0002  br       x2

; 98559  BuffBaseFunc::UpdateAttrOnStackChanged(funcConfig)
L0000  ldr      x8, [x0]
L0001  str      x1, [x0, #0x18]
L0002  ldp      x2, x1, [x8, #0x1a8]
L0003  br       x2

; 98560  BuffBaseFunc::OnCreate()
L0000  ret

; 98561  BuffBaseFunc::OnDestroy()
L0000  ret

; 98562  BuffBaseFunc::OnStackChanged()
L0000  ret

; 98563  BuffBaseFunc::OnStackNumChange(oldStackNum, newStackNum)
L0000  ret

; 98564  BuffBaseFunc::OnReplaceAdd(replaceType)
L0000  ret

; 98565  BuffBaseFunc::ProcessDamage(target, damageInfo)
L0000  ret

; 98566  BuffBaseFunc::ProcessBeDamage(caster, damageInfo)
L0000  ret

; 98567  BuffBaseFunc::ProcessBuffDotOwner(damageInfo, impactType, buffID)
L0000  ret

; 98568  BuffBaseFunc::ProcessBuffDotCaster(damageInfo, impactType, buffID)
L0000  ret

; 98569  BuffBaseFunc::ProcessBuffDotCasterLeftHpReviseDamage(damageInfo, impactType, buffID)
L0000  ret

; 98570  BuffBaseFunc::ProcessBuffDotOwnerLeftHpReviseDamage(damageInfo, impactType, buffID)
L0000  ret

; 98571  BuffBaseFunc::ProcessCritRatio(target, ratio)
L0000  ret

; 98572  BuffBaseFunc::ProcessCritDamage(target, ratio)
L0000  ret

; 98573  BuffBaseFunc::ProcessDamageAdditiveRate(target, ratio)
L0000  ret

; 98574  BuffBaseFunc::ProcessProfoundMeaningRatio(target, ratio)
L0000  ret

; 98575  BuffBaseFunc::ProcessDamageReduceRatio(target, ratio)
L0000  ret

; 98576  BuffBaseFunc::ProcessCollateralDamage(target, ratio)
L0000  ret

; 98577  BuffBaseFunc::ProcessPrecisionDamage(target, damageInfo)
L0000  ret

; 98578  BuffBaseFunc::ProcessReverseBuffTriggerIntervalCaster(buffId, attrConfig, rate, stayfont)
L0000  ret

; 98579  BuffBaseFunc::ProcessReverseBuffTriggerIntervalOwner(buffId, attrConfig, rate, stayfont)
L0000  ret

; 98580  BuffBaseFunc::ProcessReviseBuffTime(buffId, baseConfig, addTime, rateMultiplier)
L0000  ret

; 98581  BuffBaseFunc::OnDied()
L0000  ret

; 98582  BuffBaseFunc::OnSkillCast(skillId)
L0000  ret

; 98583  BuffBaseFunc::IsCanDontConsumeBullets()
L0000  mov      w0, wzr
L0001  ret

; 98584  BuffBaseFunc::CanDied(caster)
L0000  mov      w0, #1
L0001  ret

; 98585  BuffBaseFunc::CanDiedInTempHpBuff(caster)
L0000  mov      w0, #1
L0001  ret

; 98586  BuffBaseFunc::GetNoDeathSortID()
L0000  mov      w0, #0x7fffffff
L0001  ret

; 98587  BuffBaseFunc::CanHelp(beHelpActorEntity)
L0000  mov      w0, wzr
L0001  ret

; 98588  BuffBaseFunc::ProcessSaveDamage(damageInfo)
L0000  mov      w0, wzr
L0001  ret

; 98589  BuffBaseFunc::GetDoubleHitData(isCopyDoubleHitSkill)
L0000  mov      x0, xzr
L0001  ret

; 98590  BuffBaseFunc::GetRevertIdleAITimeRate()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x19, ext_00001
L0004  ldrb     w8, [x20, #0xc7b]
L0005  ldr      x19, [x19, #0x698]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xc7b]
L0012  ldr      x0, [x19]
L0013  ldr      w8, [x0, #0xe0]
L0014  cbnz     w8, L0017
L0015  bl       ext_00016
L0016  ldr      x0, [x19]
L0017  ldr      x8, [x0, #0xb8]
L0018  ldp      x19, x30, [sp, #0x10]
L0019  ldr      x0, [x8, #0x30]
L0020  ldr      x20, [sp], #0x20
L0021  ret

; 98591  BuffBaseFunc::ProcessShareSpecialEffect(damageInfo, triggerActor, damageActor)
L0000  ret

; 98592  BuffBaseFunc::LiveAndDieTogetherCanLockHp(isDieTogetherState)
L0000  mov      w0, wzr
L0001  ret

; 98593  BuffBaseFunc::TriggerDieTogetherToDie(buffId)
L0000  ret

; 98594  BuffBaseFunc::IsDieTogetherState()
L0000  mov      w0, wzr
L0001  ret

; 98595  BuffBaseFunc::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
