; 98664  BuffFuncAttackRateTriggerDoubleHit::OnCreate()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xcad]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xc38]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xcad]
L0014  ldr      x0, [x19, #0x20]
L0015  cbz      x0, L0077
L0016  adrp     x8, ext_00001
L0017  ldr      x8, [x8, #0xc38]
L0018  ldr      x1, [x8]
L0019  bl       ext_00051
L0020  str      x0, [x19, #0x60]
L0021  cbz      x0, L0074
L0022  ldr      x8, [x19, #0x18]
L0023  cbz      x8, L0077
L0024  ldr      x9, [x8, #0x18]
L0025  cbz      x9, L0077
L0026  ldr      w10, [x9, #0x18]
L0027  cbz      w10, L0078
L0028  ldr      x9, [x9, #0x20]
L0029  str      x9, [x19, #0x38]
L0030  ldr      x9, [x8, #0x18]
L0031  cbz      x9, L0077
L0032  ldr      w10, [x9, #0x18]
L0033  cmp      w10, #1
L0034  b.ls     L0078
L0035  ldr      x9, [x9, #0x28]
L0036  str      x9, [x19, #0x40]
L0037  ldr      x20, [x8, #0x18]
L0038  cbz      x20, L0077
L0039  adrp     x8, ext_00001
L0040  ldr      x8, [x8, #0x698]
L0041  ldr      x0, [x8]
L0042  ldr      w8, [x0, #0xe0]
L0043  cbnz     w8, L0045
L0044  bl       ext_00016
L0045  ldr      w8, [x20, #0x18]
L0046  cmp      w8, #2
L0047  b.ls     L0078
L0048  add      x0, x20, #0x30
L0049  mov      x1, xzr
L0050  bl       FP::AsInt
L0051  ldr      x8, [x19, #0x18]
L0052  cmp      w0, #1
L0053  cset     w9, eq
L0054  strb     w9, [x19, #0x48]
L0055  cbz      x8, L0077
L0056  ldr      x9, [x8, #0x18]
L0057  cbz      x9, L0077
L0058  ldr      w10, [x9, #0x18]
L0059  cmp      w10, #3
L0060  b.ls     L0078
L0061  ldr      x9, [x9, #0x38]
L0062  str      x9, [x19, #0x50]
L0063  ldr      x8, [x8, #0x18]
L0064  cbz      x8, L0077
L0065  ldr      w9, [x8, #0x18]
L0066  cmp      w9, #4
L0067  b.ls     L0078
L0068  add      x0, x8, #0x40
L0069  mov      x1, xzr
L0070  bl       FP::AsInt
L0071  cmp      w0, #0
L0072  csinc    w8, w0, wzr, ne
L0073  str      w8, [x19, #0x58]
L0074  ldp      x19, x30, [sp, #0x10]
L0075  ldr      x20, [sp], #0x20
L0076  ret
L0077  bl       ext_00011
L0078  bl       ext_00012

; 98665  BuffFuncAttackRateTriggerDoubleHit::GetDoubleHitData(isCopyDoubleHitSkill)
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x60]
L0002  cbz      x8, L0027
L0003  mov      x19, x0
L0004  tbz      w1, #0, L0029
L0005  ldrb     w8, [x19, #0x48]
L0006  cbz      w8, L0027
L0007  ldr      w8, [x19, #0x70]
L0008  ldr      w9, [x19, #0x58]
L0009  cmp      w8, w9
L0010  b.ge     L0048
L0011  mov      x0, x19
L0012  mov      x1, xzr
L0013  bl       BuffBaseFunc::get_Context
L0014  cbz      x0, L0052
L0015  ldr      x0, [x0, #0x60]
L0016  cbz      x0, L0052
L0017  ldr      x1, [x19, #0x50]
L0018  mov      x2, xzr
L0019  bl       SkillDamageHelper::TestRate
L0020  mov      w8, w0
L0021  mov      x0, xzr
L0022  tbz      w8, #0, L0050
L0023  ldr      w8, [x19, #0x70]
L0024  add      w8, w8, #1
L0025  str      w8, [x19, #0x70]
L0026  b        L0042
L0027  mov      x0, xzr
L0028  b        L0050
L0029  mov      x0, x19
L0030  mov      x1, xzr
L0031  bl       BuffBaseFunc::get_Context
L0032  cbz      x0, L0052
L0033  ldr      x0, [x0, #0x60]
L0034  cbz      x0, L0052
L0035  ldr      x1, [x19, #0x38]
L0036  mov      x2, xzr
L0037  bl       SkillDamageHelper::TestRate
L0038  mov      w8, w0
L0039  mov      x0, xzr
L0040  str      wzr, [x19, #0x70]
L0041  tbz      w8, #0, L0050
L0042  ldr      x8, [x19, #0x68]
L0043  cbz      x8, L0052
L0044  ldr      x9, [x19, #0x40]
L0045  str      x9, [x8, #0x10]
L0046  ldr      x0, [x19, #0x68]
L0047  b        L0050
L0048  mov      x0, xzr
L0049  str      wzr, [x19, #0x70]
L0050  ldp      x19, x30, [sp], #0x10
L0051  ret
L0052  bl       ext_00011

; 98666  BuffFuncAttackRateTriggerDoubleHit::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00184
L0004  ldrb     w8, [x20, #0xcae]
L0005  ldr      x21, [x21, #0xad8]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00184
L0009  ldr      x0, [x0, #0xad8]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xcae]
L0013  ldr      x0, [x21]
L0014  bl       ext_00004
L0015  mov      x1, xzr
L0016  mov      x20, x0
L0017  bl       ext_00015
L0018  str      x20, [x19, #0x68]
L0019  mov      x0, x19
L0020  ldp      x19, x30, [sp, #0x10]
L0021  mov      x1, xzr
L0022  ldp      x21, x20, [sp], #0x20
L0023  b        BuffBaseFunc::.ctor
