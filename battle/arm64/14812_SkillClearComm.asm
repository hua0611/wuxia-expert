; 99909  SkillClearComm::get_Context()
L0000  ldr      x0, [x0, #0x10]
L0001  ret

; 99910  SkillClearComm::Init(context, elemData)
L0000  stp      x1, x2, [x0, #0x10]
L0001  ret

; 99911  SkillClearComm::Trigger(caster)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x18]
L0002  cbz      x8, L0009
L0003  ldr      w8, [x8, #0x58]
L0004  cbz      w8, L0007
L0005  ldr      x30, [sp], #0x10
L0006  ret
L0007  ldr      x30, [sp], #0x10
L0008  b        SkillClearComm::ClearBullet
L0009  bl       ext_00011

; 99912  SkillClearComm::ClearBullet(caster)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0010
L0002  ldr      x8, [x0, #0x10]
L0003  cbz      x8, L0010
L0004  ldr      x0, [x8, #0x70]
L0005  cbz      x0, L0010
L0006  ldr      w1, [x1, #0x58]
L0007  mov      x2, xzr
L0008  ldr      x30, [sp], #0x10
L0009  b        BulletMgr::ClearFlyBulletBySide
L0010  bl       ext_00011

; 99913  SkillClearComm::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
