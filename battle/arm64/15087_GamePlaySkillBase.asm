; 101633  GamePlaySkillBase::get_CurCfg()
L0000  ldr      x0, [x0, #0x18]
L0001  ret

; 101634  GamePlaySkillBase::Init(cfg, player)
L0000  ldr      x8, [x0]
L0001  stp      x2, x1, [x0, #0x10]
L0002  ldp      x2, x1, [x8, #0x178]
L0003  br       x2

; 101635  GamePlaySkillBase::Start()
L0000  ldr      x8, [x0]
L0001  ldp      x2, x1, [x8, #0x188]
L0002  br       x2

; 101636  GamePlaySkillBase::Destroy()
L0000  ldr      x8, [x0]
L0001  ldp      x2, x1, [x8, #0x1b8]
L0002  br       x2

; 101637  GamePlaySkillBase::OnInit()
L0000  ret

; 101638  GamePlaySkillBase::OnStart()
L0000  ret

; 101639  GamePlaySkillBase::OnActorEntityBorn(actorEntity)
L0000  ret

; 101640  GamePlaySkillBase::OnHeroEntityLvlChange(heroEntity, isBorn)
L0000  ret

; 101641  GamePlaySkillBase::OnDestroy()
L0000  ret

; 101642  GamePlaySkillBase::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
