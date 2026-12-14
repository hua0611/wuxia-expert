; 102079  WaveFuncBase::OnCreate(owner, cfg)
L0000  ldr      x8, [x0]
L0001  stp      x2, x1, [x0, #0x10]
L0002  ldp      x2, x1, [x8, #0x178]
L0003  br       x2

; 102080  WaveFuncBase::Init()
L0000  ret

; 102081  WaveFuncBase::TriggerSkillEvent(actror, skill)
L0000  mov      w0, wzr
L0001  ret

; 102082  WaveFuncBase::Trigger(time)
L0000  mov      w0, wzr
L0001  ret

; 102083  WaveFuncBase::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
