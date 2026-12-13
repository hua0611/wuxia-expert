; 100035  SkillElementRepeatHandle::get_Context()
L0000  ldr      x0, [x0, #0x10]
L0001  ret

; 100036  SkillElementRepeatHandle::GetDamageRate(skillGid)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xff2]
L0005  mov      w20, w1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #0xbf0]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xff2]
L0013  str      xzr, [sp, #8]
L0014  ldr      x0, [x19, #0x58]
L0015  cbz      x0, L0031
L0016  adrp     x8, ext_00241
L0017  ldr      x8, [x8, #0xbf0]
L0018  add      x2, sp, #8
L0019  mov      w1, w20
L0020  add      x21, sp, #8
L0021  ldr      x3, [x8]
L0022  bl       ext_00319
L0023  add      x8, x19, #0x38
L0024  tst      w0, #1
L0025  csel     x8, x21, x8, ne
L0026  ldr      x0, [x8]
L0027  ldp      x19, x30, [sp, #0x20]
L0028  ldp      x21, x20, [sp, #0x10]
L0029  add      sp, sp, #0x30
L0030  ret
L0031  bl       ext_00011

; 100037  SkillElementRepeatHandle::Init(context, playData, baseConfig, damageRate, skillGid)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x26, ext_00000
L0006  adrp     x25, ext_00332
L0007  ldrb     w8, [x26, #0xff3]
L0008  ldr      x25, [x25, #0x120]
L0009  mov      w22, w5
L0010  mov      x21, x4
L0011  mov      x23, x3
L0012  mov      x20, x2
L0013  mov      x24, x1
L0014  mov      x19, x0
L0015  tbnz     w8, #0, L0024
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0xb60]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00332
L0020  ldr      x0, [x0, #0x120]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x26, #0xff3]
L0024  ldr      x0, [x25]
L0025  ldr      w8, [x0, #0xe0]
L0026  cbnz     w8, L0029
L0027  bl       ext_00016
L0028  ldr      x0, [x25]
L0029  ldr      x8, [x0, #0xb8]
L0030  ldr      w9, [x8]
L0031  add      w10, w9, #1
L0032  str      w10, [x8]
L0033  str      w9, [x19, #0x40]
L0034  str      x24, [x19, #0x10]
L0035  cbz      x20, L0081
L0036  ldr      w8, [x20, #0x18]
L0037  str      w8, [x19, #0x28]
L0038  cbz      x24, L0081
L0039  ldr      x8, [x24, #0x78]
L0040  cbz      x8, L0057
L0041  adrp     x10, ext_00191
L0042  ldr      x10, [x10, #0xb60]
L0043  ldr      x9, [x8]
L0044  ldr      x8, [x10]
L0045  ldrb     w11, [x9, #0x130]
L0046  ldrb     w10, [x8, #0x130]
L0047  cmp      w11, w10
L0048  b.hs     L0052
L0049  mov      w8, wzr
L0050  cbnz     x23, L0058
L0051  b        L0081
L0052  ldr      x9, [x9, #0xc8]
L0053  add      x9, x9, x10, lsl #3
L0054  ldur     x9, [x9, #-8]
L0055  cmp      x9, x8
L0056  cset     w8, eq
L0057  cbz      x23, L0081
L0058  add      x9, x23, #0x50
L0059  add      x10, x23, #0x58
L0060  cmp      w8, #0
L0061  csel     x8, x10, x9, ne
L0062  ldr      x8, [x8]
L0063  mov      x0, x19
L0064  mov      w1, w22
L0065  mov      x2, x21
L0066  stp      x8, x21, [x19, #0x30]
L0067  bl       SkillElementRepeatHandle::SetDamageRate
L0068  ldr      x8, [x20, #0x10]
L0069  ldr      x9, [x19]
L0070  stp      wzr, wzr, [x19, #0x44]
L0071  str      xzr, [x19, #0x50]
L0072  stp      x20, x8, [x19, #0x18]
L0073  ldp      x2, x1, [x9, #0x1c8]
L0074  mov      x0, x19
L0075  ldp      x19, x30, [sp, #0x40]
L0076  ldp      x21, x20, [sp, #0x30]
L0077  ldp      x23, x22, [sp, #0x20]
L0078  ldp      x25, x24, [sp, #0x10]
L0079  ldr      x26, [sp], #0x50
L0080  br       x2
L0081  bl       ext_00011

; 100038  SkillElementRepeatHandle::SetDamageRate(skillGid, damageRate)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xff4]
L0005  mov      x19, x2
L0006  mov      w20, w1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0xbf8]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x22, #0xff4]
L0014  ldr      x0, [x21, #0x58]
L0015  cbz      x0, L0025
L0016  adrp     x8, ext_00241
L0017  ldr      x8, [x8, #0xbf8]
L0018  mov      w1, w20
L0019  mov      x2, x19
L0020  ldp      x19, x30, [sp, #0x20]
L0021  ldr      x3, [x8]
L0022  ldp      x21, x20, [sp, #0x10]
L0023  ldr      x22, [sp], #0x30
L0024  b        ext_00320
L0025  bl       ext_00011

; 100039  SkillElementRepeatHandle::Destroy()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0016
L0003  mov      x19, x0
L0004  ldr      x0, [x8, #0x58]
L0005  cbz      x0, L0016
L0006  add      x1, x19, #0x50
L0007  mov      x2, xzr
L0008  bl       FTimerMgr::DestroyTimer
L0009  ldr      x8, [x19]
L0010  str      wzr, [x19, #0x48]
L0011  str      xzr, [x19, #0x18]
L0012  mov      x0, x19
L0013  ldp      x2, x1, [x8, #0x1d8]
L0014  ldp      x19, x30, [sp], #0x10
L0015  br       x2
L0016  bl       ext_00011

; 100040  SkillElementRepeatHandle::GetTriggerType()
L0000  mov      w0, #1
L0001  ret

; 100041  SkillElementRepeatHandle::GetRepeatTriggleParam()
L0000  mov      x0, xzr
L0001  ret

; 100042  SkillElementRepeatHandle::CheckSkillDispEnough(switchLv)
L0000  mov      w0, wzr
L0001  ret

; 100043  SkillElementRepeatHandle::CheckElementConfig(errField)
L0000  mov      x0, xzr
L0001  ret

; 100044  SkillElementRepeatHandle::OnInit()
L0000  ret

; 100045  SkillElementRepeatHandle::OnDestroy()
L0000  ret

; 100046  SkillElementRepeatHandle::OnShootTarget(caster, shootData, skillGid)
L0000  ret

; 100047  SkillElementRepeatHandle::OnKillTarget(caster, target, skillGid)
L0000  ret

; 100048  SkillElementRepeatHandle::OnEnemyDie(caster, target, skillGid)
L0000  ret

; 100049  SkillElementRepeatHandle::OnKilled(target)
L0000  ret

; 100050  SkillElementRepeatHandle::OnTransferBuff(shootData, skillGid)
L0000  ret

; 100051  SkillElementRepeatHandle::OnTranslateFinish(caster, transId, skillGid)
L0000  ret

; 100052  SkillElementRepeatHandle::OnHitScene(caster, triggerData, skillGid)
L0000  ret

; 100053  SkillElementRepeatHandle::OnSelfTrigger(caster, skillGid)
L0000  ret

; 100054  SkillElementRepeatHandle::OnScreenEdgeTrigger(caster, screenEdgeData, skillGid)
L0000  ret

; 100055  SkillElementRepeatHandle::OnTriggerMustProfoundMeaning(isMustProfoundMeaning)
L0000  ret

; 100056  SkillElementRepeatHandle::OnEnergyStorageTrigger(caster, skillGid)
L0000  ret

; 100057  SkillElementRepeatHandle::OnPlaySkill(caster, playData)
L0000  ret

; 100058  SkillElementRepeatHandle::OnHitted(caster)
L0000  ret

; 100059  SkillElementRepeatHandle::CheckSwitchSubElemBullet(subSkillDisp, switchLevel)
L0000  ret

; 100060  SkillElementRepeatHandle::Start(caster, playData)
L0000  ldr      x8, [x0]
L0001  ldr      x4, [x8, #0x2c8]
L0002  ldr      x3, [x8, #0x2d0]
L0003  br       x4

; 100061  SkillElementRepeatHandle::OnStart(caster, playData)
L0000  ret

; 100062  SkillElementRepeatHandle::OnFinishSkill()
L0000  ret

; 100063  SkillElementRepeatHandle::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00241
L0005  adrp     x20, ext_00241
L0006  ldrb     w8, [x21, #0xff5]
L0007  ldr      x22, [x22, #0xc00]
L0008  ldr      x20, [x20, #0xc08]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0xc08]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0xc00]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xff5]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x1, [x20]
L0022  mov      x20, x0
L0023  bl       ext_00321
L0024  str      x20, [x19, #0x58]
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  mov      x1, xzr
L0029  ldr      x22, [sp], #0x30
L0030  b        ext_00015

; 100064  SkillElementRepeatHandle::.cctor()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_00000
L0003  adrp     x20, ext_00332
L0004  ldrb     w8, [x19, #0xff6]
L0005  ldr      x20, [x20, #0x120]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00332
L0008  ldr      x0, [x0, #0x120]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x19, #0xff6]
L0012  ldr      x8, [x20]
L0013  mov      w9, #1
L0014  ldr      x8, [x8, #0xb8]
L0015  str      w9, [x8]
L0016  ldp      x19, x30, [sp, #0x10]
L0017  ldr      x20, [sp], #0x20
L0018  ret
