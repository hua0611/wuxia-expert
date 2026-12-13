; 100224  SkillRepeatMgr::get_Context()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x18]
L0002  cbz      x8, L0006
L0003  ldr      x0, [x8, #0x10]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 100225  SkillRepeatMgr::AddBulletCnt()
L0000  ldr      w8, [x0, #0x68]
L0001  add      w8, w8, #1
L0002  str      w8, [x0, #0x68]
L0003  ret

; 100226  SkillRepeatMgr::DecBulletCnt()
L0000  ldr      w8, [x0, #0x68]
L0001  sub      w8, w8, #1
L0002  str      w8, [x0, #0x68]
L0003  ret

; 100227  SkillRepeatMgr::.ctor(ownActor)
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x27, ext_00336
L0007  adrp     x28, ext_00332
L0008  adrp     x21, ext_00332
L0009  adrp     x26, ext_00332
L0010  adrp     x25, ext_00332
L0011  adrp     x24, ext_00332
L0012  adrp     x23, ext_00332
L0013  adrp     x22, ext_00332
L0014  ldr      x28, [x28, #0x440]
L0015  ldr      x21, [x21, #0x448]
L0016  ldrb     w8, [x27, #0x59]
L0017  ldr      x26, [x26, #0x450]
L0018  ldr      x25, [x25, #0x458]
L0019  ldr      x24, [x24, #0x460]
L0020  ldr      x23, [x23, #0x468]
L0021  ldr      x22, [x22, #0x470]
L0022  mov      x20, x1
L0023  mov      x19, x0
L0024  tbnz     w8, #0, L0048
L0025  adrp     x0, ext_00332
L0026  ldr      x0, [x0, #0x470]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00332
L0029  ldr      x0, [x0, #0x468]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00332
L0032  ldr      x0, [x0, #0x448]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00332
L0035  ldr      x0, [x0, #0x460]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00332
L0038  ldr      x0, [x0, #0x458]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00332
L0041  ldr      x0, [x0, #0x440]
L0042  bl       ext_00002
L0043  adrp     x0, ext_00332
L0044  ldr      x0, [x0, #0x450]
L0045  bl       ext_00002
L0046  mov      w8, #1
L0047  strb     w8, [x27, #0x59]
L0048  ldr      x0, [x28]
L0049  bl       ext_00004
L0050  ldr      x1, [x21]
L0051  mov      x21, x0
L0052  bl       ext_00055
L0053  str      x21, [x19, #0x10]
L0054  ldr      x0, [x26]
L0055  bl       ext_00004
L0056  mov      x1, xzr
L0057  mov      x21, x0
L0058  bl       ext_00015
L0059  str      x21, [x19, #0x20]
L0060  ldr      x0, [x25]
L0061  bl       ext_00004
L0062  ldr      x1, [x24]
L0063  mov      x21, x0
L0064  bl       ext_00055
L0065  str      x21, [x19, #0x38]
L0066  ldr      x0, [x25]
L0067  bl       ext_00004
L0068  ldr      x1, [x24]
L0069  mov      x21, x0
L0070  bl       ext_00055
L0071  str      x21, [x19, #0x40]
L0072  ldr      x0, [x25]
L0073  bl       ext_00004
L0074  ldr      x1, [x24]
L0075  mov      x21, x0
L0076  bl       ext_00055
L0077  str      x21, [x19, #0x48]
L0078  ldr      x0, [x25]
L0079  bl       ext_00004
L0080  ldr      x1, [x24]
L0081  mov      x21, x0
L0082  bl       ext_00055
L0083  str      x21, [x19, #0x50]
L0084  ldr      x0, [x25]
L0085  bl       ext_00004
L0086  ldr      x1, [x24]
L0087  mov      x21, x0
L0088  bl       ext_00055
L0089  str      x21, [x19, #0x58]
L0090  ldr      x0, [x25]
L0091  bl       ext_00004
L0092  ldr      x1, [x24]
L0093  mov      x21, x0
L0094  bl       ext_00055
L0095  str      x21, [x19, #0x60]
L0096  ldr      x0, [x23]
L0097  bl       ext_00004
L0098  mov      x1, xzr
L0099  mov      x21, x0
L0100  bl       HitWallTriggerData::.ctor
L0101  str      x21, [x19, #0x70]
L0102  ldr      x0, [x22]
L0103  bl       ext_00004
L0104  mov      x1, xzr
L0105  mov      x21, x0
L0106  bl       HitScreenEdgeTriggerData::.ctor
L0107  mov      x0, x19
L0108  mov      x1, xzr
L0109  str      x21, [x19, #0x78]
L0110  bl       ext_00015
L0111  str      x20, [x19, #0x18]
L0112  str      wzr, [x19, #0x6c]
L0113  strb     wzr, [x19, #0x28]
L0114  ldp      x19, x30, [sp, #0x50]
L0115  ldp      x21, x20, [sp, #0x40]
L0116  ldp      x23, x22, [sp, #0x30]
L0117  ldp      x25, x24, [sp, #0x20]
L0118  ldp      x27, x26, [sp, #0x10]
L0119  ldr      x28, [sp], #0x60
L0120  ret

; 100228  SkillRepeatMgr::DestoryFromActor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00336
L0004  ldrb     w8, [x20, #0x5a]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0024
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0xb28]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00332
L0011  ldr      x0, [x0, #0x478]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00332
L0014  ldr      x0, [x0, #0x480]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0xba8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00332
L0020  ldr      x0, [x0, #0x488]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x20, #0x5a]
L0024  ldr      w8, [x19, #0x68]
L0025  cmp      w8, #1
L0026  b.lt     L0081
L0027  ldr      x8, [x19, #0x18]
L0028  cbz      x8, L0094
L0029  ldr      x8, [x8, #0x10]
L0030  cbz      x8, L0094
L0031  adrp     x9, ext_00023
L0032  ldr      x9, [x9, #0xb28]
L0033  adrp     x21, ext_00332
L0034  ldr      x20, [x8, #0x58]
L0035  ldr      x0, [x9]
L0036  ldr      x21, [x21, #0x480]
L0037  bl       ext_00004
L0038  ldr      x2, [x21]
L0039  mov      x1, x19
L0040  mov      x3, xzr
L0041  mov      x21, x0
L0042  bl       ext_00024
L0043  cbz      x20, L0094
L0044  adrp     x8, ext_00332
L0045  ldr      x8, [x8, #0x488]
L0046  adrp     x22, ext_00191
L0047  add      x1, x19, #0x30
L0048  mov      x0, x20
L0049  ldr      x2, [x8]
L0050  ldr      x22, [x22, #0xba8]
L0051  mov      x3, x21
L0052  bl       FTimerMgr::CreateLoopFrameTimer
L0053  ldr      x0, [x22]
L0054  ldr      w8, [x0, #0xe0]
L0055  cbnz     w8, L0058
L0056  bl       ext_00016
L0057  ldr      x0, [x22]
L0058  ldr      x8, [x0, #0xb8]
L0059  ldr      x0, [x8]
L0060  cbz      x0, L0094
L0061  adrp     x9, ext_00332
L0062  ldr      x9, [x9, #0x478]
L0063  ldr      w10, [x0, #0x1c]
L0064  ldr      x8, [x0, #0x10]
L0065  ldr      x9, [x9]
L0066  add      w10, w10, #1
L0067  str      w10, [x0, #0x1c]
L0068  cbz      x8, L0094
L0069  ldrsw    x10, [x0, #0x18]
L0070  ldr      w11, [x8, #0x18]
L0071  cmp      w10, w11
L0072  b.hs     L0086
L0073  add      w9, w10, #1
L0074  add      x8, x8, x10, lsl #3
L0075  str      w9, [x0, #0x18]
L0076  str      x19, [x8, #0x20]
L0077  ldp      x19, x30, [sp, #0x20]
L0078  ldp      x21, x20, [sp, #0x10]
L0079  ldr      x22, [sp], #0x30
L0080  ret
L0081  mov      x0, x19
L0082  ldp      x19, x30, [sp, #0x20]
L0083  ldp      x21, x20, [sp, #0x10]
L0084  ldr      x22, [sp], #0x30
L0085  b        SkillRepeatMgr::Destroy
L0086  ldr      x8, [x9, #0x20]
L0087  mov      x1, x19
L0088  ldp      x19, x30, [sp, #0x20]
L0089  ldp      x21, x20, [sp, #0x10]
L0090  ldr      x8, [x8, #0xc0]
L0091  ldr      x2, [x8, #0x70]
L0092  ldr      x22, [sp], #0x30
L0093  b        ext_00075
L0094  bl       ext_00011

; 100229  SkillRepeatMgr::CheckCanDestroy()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  ldrb     w8, [x20, #0x5b]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00332
L0007  ldr      x0, [x0, #0x4a8]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xba8]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0x5b]
L0014  ldr      w8, [x19, #0x68]
L0015  cmp      w8, #0
L0016  b.le     L0020
L0017  ldp      x19, x30, [sp, #0x10]
L0018  ldr      x20, [sp], #0x20
L0019  ret
L0020  ldr      x8, [x19, #0x18]
L0021  cbz      x8, L0047
L0022  ldr      x8, [x8, #0x10]
L0023  cbz      x8, L0047
L0024  ldr      x0, [x8, #0x58]
L0025  cbz      x0, L0047
L0026  adrp     x20, ext_00191
L0027  ldr      x20, [x20, #0xba8]
L0028  add      x1, x19, #0x30
L0029  bl       FTimerMgr::DestroyTimer
L0030  ldr      x0, [x20]
L0031  ldr      w8, [x0, #0xe0]
L0032  cbnz     w8, L0035
L0033  bl       ext_00016
L0034  ldr      x0, [x20]
L0035  ldr      x8, [x0, #0xb8]
L0036  ldr      x0, [x8]
L0037  cbz      x0, L0047
L0038  adrp     x8, ext_00332
L0039  ldr      x8, [x8, #0x4a8]
L0040  mov      x1, x19
L0041  ldr      x2, [x8]
L0042  bl       ext_00115
L0043  mov      x0, x19
L0044  ldp      x19, x30, [sp, #0x10]
L0045  ldr      x20, [sp], #0x20
L0046  b        SkillRepeatMgr::Destroy
L0047  bl       ext_00011

; 100230  SkillRepeatMgr::Destroy()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00336
L0004  ldrb     w8, [x20, #0x5c]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00332
L0008  ldr      x0, [x0, #0x490]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00332
L0011  ldr      x0, [x0, #0x498]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00332
L0014  ldr      x0, [x0, #0x4a0]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0x5c]
L0018  ldr      x20, [x19, #0x10]
L0019  mov      w8, #1
L0020  stp      xzr, xzr, [x19, #0x70]
L0021  strb     w8, [x19, #0x29]
L0022  cbz      x20, L0053
L0023  ldr      w2, [x20, #0x18]
L0024  cmp      w2, #1
L0025  b.lt     L0039
L0026  adrp     x22, ext_00332
L0027  ldr      x22, [x22, #0x4a0]
L0028  mov      w21, wzr
L0029  ldr      x2, [x22]
L0030  mov      x0, x20
L0031  mov      w1, w21
L0032  bl       ext_00039
L0033  cbz      x0, L0053
L0034  bl       SkillRepeatPlayData::Destroy
L0035  ldr      w2, [x20, #0x18]
L0036  add      w21, w21, #1
L0037  cmp      w21, w2
L0038  b.lt     L0029
L0039  ldr      w8, [x20, #0x1c]
L0040  cmp      w2, #1
L0041  add      w8, w8, #1
L0042  stp      wzr, w8, [x20, #0x18]
L0043  b.lt     L0048
L0044  ldr      x0, [x20, #0x10]
L0045  mov      w1, wzr
L0046  mov      x3, xzr
L0047  bl       ext_00059
L0048  mov      x0, x19
L0049  ldp      x19, x30, [sp, #0x20]
L0050  ldp      x21, x20, [sp, #0x10]
L0051  ldr      x22, [sp], #0x30
L0052  b        SkillRepeatMgr::SendDestroyVisualEvent
L0053  bl       ext_00011

; 100231  SkillRepeatMgr::OnFinishSkill()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  ldrb     w8, [x20, #0x5d]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00332
L0007  ldr      x0, [x0, #0x498]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00332
L0010  ldr      x0, [x0, #0x4a0]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0x5d]
L0014  ldr      x0, [x19, #0x10]
L0015  cbz      x0, L0030
L0016  adrp     x21, ext_00332
L0017  ldr      x21, [x21, #0x4a0]
L0018  mov      w20, wzr
L0019  ldr      w8, [x0, #0x18]
L0020  cmp      w20, w8
L0021  b.ge     L0031
L0022  ldr      x2, [x21]
L0023  mov      w1, w20
L0024  bl       ext_00039
L0025  cbz      x0, L0030
L0026  bl       SkillRepeatPlayData::OnFinishSkill
L0027  ldr      x0, [x19, #0x10]
L0028  add      w20, w20, #1
L0029  cbnz     x0, L0019
L0030  bl       ext_00011
L0031  ldp      x19, x30, [sp, #0x10]
L0032  ldp      x21, x20, [sp], #0x20
L0033  ret

; 100232  SkillRepeatMgr::Clear()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00336
L0003  adrp     x19, ext_00191
L0004  adrp     x20, ext_00332
L0005  ldrb     w8, [x21, #0x5e]
L0006  ldr      x19, [x19, #0xba8]
L0007  ldr      x20, [x20, #0x4d8]
L0008  tbnz     w8, #0, L0036
L0009  adrp     x0, ext_00332
L0010  ldr      x0, [x0, #0x4e0]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00332
L0013  ldr      x0, [x0, #0x4d8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00191
L0016  ldr      x0, [x0, #0xba8]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x21, #0x5e]
L0020  b        L0036
L0021  ldr      w9, [x0, #0xe0]
L0022  cbnz     w9, L0028
L0023  bl       ext_00016
L0024  ldr      x8, [x19]
L0025  ldr      x8, [x8, #0xb8]
L0026  ldr      x8, [x8]
L0027  cbz      x8, L0050
L0028  ldr      w9, [x8, #0x18]
L0029  ldr      x2, [x20]
L0030  mov      x0, x8
L0031  sub      w1, w9, #1
L0032  bl       ext_00039
L0033  cbz      x0, L0050
L0034  str      wzr, [x0, #0x68]
L0035  bl       SkillRepeatMgr::CheckCanDestroy
L0036  ldr      x0, [x19]
L0037  ldr      w8, [x0, #0xe0]
L0038  cbnz     w8, L0041
L0039  bl       ext_00016
L0040  ldr      x0, [x19]
L0041  ldr      x8, [x0, #0xb8]
L0042  ldr      x8, [x8]
L0043  cbz      x8, L0050
L0044  ldr      w9, [x8, #0x18]
L0045  cmp      w9, #0
L0046  b.gt     L0021
L0047  ldp      x19, x30, [sp, #0x10]
L0048  ldp      x21, x20, [sp], #0x20
L0049  ret
L0050  bl       ext_00011

; 100233  SkillRepeatMgr::CreateRepeatSkill(skillId, skillDispId, dispData, skillBaseConfig, damageRate, skillGid)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x26, ext_00336
L0007  ldrb     w8, [x26, #0x5f]
L0008  mov      w19, w6
L0009  mov      x20, x5
L0010  mov      x21, x4
L0011  mov      x23, x3
L0012  mov      w24, w2
L0013  mov      w25, w1
L0014  mov      x22, x0
L0015  tbnz     w8, #0, L0030
L0016  adrp     x0, ext_00332
L0017  ldr      x0, [x0, #0x4e8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00332
L0020  ldr      x0, [x0, #0x498]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00332
L0023  ldr      x0, [x0, #0x4a0]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00332
L0026  ldr      x0, [x0, #0x4f0]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x26, #0x5f]
L0030  ldr      x0, [x22, #0x10]
L0031  cbz      x0, L0113
L0032  adrp     x29, ext_00332
L0033  adrp     x28, ext_00332
L0034  adrp     x27, ext_00332
L0035  ldr      x29, [x29, #0x4a0]
L0036  ldr      x28, [x28, #0x4f0]
L0037  ldr      x27, [x27, #0x4e8]
L0038  mov      w26, wzr
L0039  ldr      w8, [x0, #0x18]
L0040  cmp      w26, w8
L0041  b.ge     L0053
L0042  ldr      x2, [x29]
L0043  mov      w1, w26
L0044  bl       ext_00039
L0045  cbz      x0, L0113
L0046  ldr      w8, [x0, #0x18]
L0047  cmp      w8, w25
L0048  b.eq     L0093
L0049  ldr      x0, [x22, #0x10]
L0050  add      w26, w26, #1
L0051  cbnz     x0, L0039
L0052  b        L0113
L0053  ldr      x0, [x28]
L0054  bl       ext_00004
L0055  mov      x1, x22
L0056  mov      w2, w25
L0057  mov      w3, w24
L0058  mov      x26, x0
L0059  bl       SkillRepeatPlayData::.ctor
L0060  mov      x0, x22
L0061  mov      x1, x26
L0062  mov      x2, x23
L0063  bl       SkillRepeatMgr::BuildElemHandle
L0064  cbz      x26, L0113
L0065  mov      x0, x26
L0066  mov      x1, x21
L0067  mov      x2, x20
L0068  mov      w3, w19
L0069  bl       SkillRepeatPlayData::Init
L0070  ldr      x0, [x22, #0x10]
L0071  cbz      x0, L0113
L0072  ldr      w10, [x0, #0x1c]
L0073  ldr      x8, [x0, #0x10]
L0074  ldr      x9, [x27]
L0075  add      w10, w10, #1
L0076  str      w10, [x0, #0x1c]
L0077  cbz      x8, L0113
L0078  ldrsw    x10, [x0, #0x18]
L0079  ldr      w11, [x8, #0x18]
L0080  cmp      w10, w11
L0081  b.hs     L0102
L0082  add      w9, w10, #1
L0083  add      x8, x8, x10, lsl #3
L0084  str      w9, [x0, #0x18]
L0085  str      x26, [x8, #0x20]
L0086  ldp      x29, x30, [sp, #0x50]
L0087  ldp      x20, x19, [sp, #0x40]
L0088  ldp      x22, x21, [sp, #0x30]
L0089  ldp      x24, x23, [sp, #0x20]
L0090  ldp      x26, x25, [sp, #0x10]
L0091  ldp      x28, x27, [sp], #0x60
L0092  ret
L0093  mov      w1, w19
L0094  mov      x2, x20
L0095  ldp      x29, x30, [sp, #0x50]
L0096  ldp      x20, x19, [sp, #0x40]
L0097  ldp      x22, x21, [sp, #0x30]
L0098  ldp      x24, x23, [sp, #0x20]
L0099  ldp      x26, x25, [sp, #0x10]
L0100  ldp      x28, x27, [sp], #0x60
L0101  b        SkillRepeatPlayData::SetDamageRate
L0102  ldr      x8, [x9, #0x20]
L0103  mov      x1, x26
L0104  ldp      x29, x30, [sp, #0x50]
L0105  ldp      x20, x19, [sp, #0x40]
L0106  ldr      x8, [x8, #0xc0]
L0107  ldp      x22, x21, [sp, #0x30]
L0108  ldp      x24, x23, [sp, #0x20]
L0109  ldp      x26, x25, [sp, #0x10]
L0110  ldr      x2, [x8, #0x70]
L0111  ldp      x28, x27, [sp], #0x60
L0112  b        ext_00075
L0113  bl       ext_00011

; 100234  SkillRepeatMgr::AtkAddBuffTime(shootData)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00336
L0005  ldrb     w8, [x21, #0x60]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00137
L0013  ldr      x0, [x0, #0x3d0]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00137
L0016  ldr      x0, [x0, #0x3d8]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x21, #0x60]
L0020  ldr      x8, [x20, #0x18]
L0021  cbz      x8, L0087
L0022  ldr      x8, [x8, #0x188]
L0023  cbz      x8, L0087
L0024  ldr      x0, [x8, #0x40]
L0025  cbz      x0, L0087
L0026  mov      w1, #0x77
L0027  mov      w2, wzr
L0028  mov      x3, xzr
L0029  bl       BattleGlobalAttrData::GetGlobalAttrElemList
L0030  cbz      x0, L0082
L0031  ldr      w8, [x0, #0x18]
L0032  mov      x20, x0
L0033  cmp      w8, #1
L0034  b.lt     L0082
L0035  adrp     x23, ext_00137
L0036  adrp     x24, ext_00001
L0037  ldr      x23, [x23, #0x3d8]
L0038  ldr      x24, [x24, #0x698]
L0039  mov      w21, wzr
L0040  ldr      x2, [x23]
L0041  mov      x0, x20
L0042  mov      w1, w21
L0043  bl       ext_00039
L0044  cbz      x0, L0087
L0045  ldr      x25, [x0, #0x28]
L0046  mov      x22, x0
L0047  cbz      x25, L0087
L0048  ldr      x0, [x24]
L0049  ldr      w8, [x0, #0xe0]
L0050  cbnz     w8, L0052
L0051  bl       ext_00016
L0052  ldr      w8, [x25, #0x18]
L0053  cbz      w8, L0088
L0054  add      x0, x25, #0x20
L0055  mov      x1, xzr
L0056  bl       FP::AsInt
L0057  tbnz     w0, #0x1f, L0062
L0058  cbz      x19, L0087
L0059  ldr      w8, [x19, #0x18]
L0060  cmp      w0, w8
L0061  b.ne     L0078
L0062  ldr      x25, [x22, #0x28]
L0063  cbz      x25, L0087
L0064  ldr      x0, [x24]
L0065  ldr      w8, [x0, #0xe0]
L0066  cbnz     w8, L0068
L0067  bl       ext_00016
L0068  ldr      w8, [x25, #0x18]
L0069  cmp      w8, #1
L0070  b.ls     L0088
L0071  add      x0, x25, #0x28
L0072  mov      x1, xzr
L0073  bl       FP::AsInt
L0074  ldr      x3, [x22, #0x18]
L0075  mov      x1, x19
L0076  mov      w2, w0
L0077  bl       SkillRepeatMgr::AtkAddBuffTimeByTarget
L0078  ldr      w8, [x20, #0x18]
L0079  add      w21, w21, #1
L0080  cmp      w21, w8
L0081  b.lt     L0040
L0082  ldp      x19, x30, [sp, #0x30]
L0083  ldp      x21, x20, [sp, #0x20]
L0084  ldp      x23, x22, [sp, #0x10]
L0085  ldp      x25, x24, [sp], #0x40
L0086  ret
L0087  bl       ext_00011
L0088  bl       ext_00012

; 100235  SkillRepeatMgr::AtkAddBuffTimeByTarget(shootData, buffType, addTime)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00336
L0004  ldrb     w8, [x22, #0x61]
L0005  mov      x19, x3
L0006  mov      w20, w2
L0007  mov      x21, x1
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00332
L0010  ldr      x0, [x0, #0x178]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00332
L0013  ldr      x0, [x0, #0x180]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x22, #0x61]
L0017  cbz      x21, L0041
L0018  ldr      x0, [x21, #0x10]
L0019  cbz      x0, L0041
L0020  adrp     x23, ext_00332
L0021  ldr      x23, [x23, #0x180]
L0022  mov      w22, wzr
L0023  ldr      w8, [x0, #0x18]
L0024  cmp      w22, w8
L0025  b.ge     L0042
L0026  ldr      x2, [x23]
L0027  mov      w1, w22
L0028  bl       ext_00039
L0029  cbz      x0, L0041
L0030  ldr      x8, [x0, #0x28]
L0031  cbz      x8, L0041
L0032  ldr      x0, [x8, #0xa0]
L0033  cbz      x0, L0041
L0034  mov      w1, w20
L0035  mov      x2, x19
L0036  mov      x3, xzr
L0037  bl       BuffManger::AddBuffLeftTime
L0038  ldr      x0, [x21, #0x10]
L0039  add      w22, w22, #1
L0040  cbnz     x0, L0023
L0041  bl       ext_00011
L0042  ldp      x19, x30, [sp, #0x20]
L0043  ldp      x21, x20, [sp, #0x10]
L0044  ldp      x23, x22, [sp], #0x30
L0045  ret

; 100236  SkillRepeatMgr::TriggerShootEvent(skillId, shootData, skillGid)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x23, ext_00336
L0006  ldrb     w8, [x23, #0x62]
L0007  mov      w19, w3
L0008  mov      x20, x2
L0009  mov      w21, w1
L0010  mov      x22, x0
L0011  tbnz     w8, #0, L0020
L0012  adrp     x0, ext_00332
L0013  ldr      x0, [x0, #0x4b8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00332
L0016  ldr      x0, [x0, #0x4c0]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x23, #0x62]
L0020  ldrb     w8, [x22, #0x29]
L0021  cbz      w8, L0028
L0022  ldp      x19, x30, [sp, #0x40]
L0023  ldp      x21, x20, [sp, #0x30]
L0024  ldp      x23, x22, [sp, #0x20]
L0025  ldp      x25, x24, [sp, #0x10]
L0026  ldr      x26, [sp], #0x50
L0027  ret
L0028  mov      x0, x22
L0029  mov      w1, w21
L0030  bl       SkillRepeatMgr::FindRepeatPlayData
L0031  cbz      x0, L0022
L0032  mov      x23, x0
L0033  mov      x0, x22
L0034  mov      x1, x20
L0035  bl       SkillRepeatMgr::AtkAddBuffTime
L0036  ldr      x1, [x22, #0x18]
L0037  mov      x0, x23
L0038  mov      x2, x20
L0039  mov      w3, w19
L0040  bl       SkillRepeatPlayData::OnShootTarget
L0041  ldr      w8, [x22, #0x6c]
L0042  cmp      w8, w21
L0043  b.ne     L0022
L0044  ldr      x23, [x22, #0x38]
L0045  cbz      x23, L0070
L0046  ldr      w25, [x23, #0x18]
L0047  cmp      w25, #1
L0048  b.lt     L0022
L0049  adrp     x26, ext_00332
L0050  ldr      x26, [x26, #0x4c0]
L0051  mov      w24, wzr
L0052  ldr      x2, [x26]
L0053  mov      x0, x23
L0054  mov      w1, w24
L0055  bl       ext_00039
L0056  cbz      x0, L0070
L0057  ldr      w8, [x0, #0x28]
L0058  cmp      w8, w21
L0059  b.eq     L0066
L0060  ldr      x8, [x0]
L0061  ldr      x1, [x22, #0x18]
L0062  mov      x2, x20
L0063  mov      w3, w19
L0064  ldp      x9, x4, [x8, #0x1e8]
L0065  blr      x9
L0066  add      w24, w24, #1
L0067  cmp      w25, w24
L0068  b.ne     L0052
L0069  b        L0022
L0070  bl       ext_00011

; 100237  SkillRepeatMgr::TriggleKilledByOtherEvent()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00336
L0004  ldrb     w8, [x20, #0x63]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00332
L0008  ldr      x0, [x0, #0x4b8]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00332
L0011  ldr      x0, [x0, #0x4c0]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0x63]
L0015  ldr      x20, [x19, #0x58]
L0016  cbz      x20, L0040
L0017  ldr      w22, [x20, #0x18]
L0018  cmp      w22, #1
L0019  b.lt     L0036
L0020  adrp     x23, ext_00332
L0021  ldr      x23, [x23, #0x4c0]
L0022  mov      w21, wzr
L0023  ldr      x2, [x23]
L0024  mov      x0, x20
L0025  mov      w1, w21
L0026  bl       ext_00039
L0027  cbz      x0, L0040
L0028  ldr      x8, [x0]
L0029  ldr      x1, [x19, #0x18]
L0030  ldr      x9, [x8, #0x218]
L0031  ldr      x2, [x8, #0x220]
L0032  blr      x9
L0033  add      w21, w21, #1
L0034  cmp      w22, w21
L0035  b.ne     L0023
L0036  ldp      x19, x30, [sp, #0x20]
L0037  ldp      x21, x20, [sp, #0x10]
L0038  ldp      x23, x22, [sp], #0x30
L0039  ret
L0040  bl       ext_00011

; 100238  SkillRepeatMgr::TriggerOnHittedEvent(damageInfo)
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x21, ext_00336
L0007  ldrb     w8, [x21, #0x64]
L0008  mov      x19, x1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xa50]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00332
L0015  ldr      x0, [x0, #0x4b8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00332
L0018  ldr      x0, [x0, #0x4c0]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x21, #0x64]
L0022  ldr      x21, [x20, #0x60]
L0023  cbz      x21, L0084
L0024  ldr      w25, [x21, #0x18]
L0025  cmp      w25, #1
L0026  b.lt     L0077
L0027  adrp     x26, ext_00332
L0028  adrp     x27, ext_00001
L0029  ldr      x26, [x26, #0x4c0]
L0030  ldr      x27, [x27, #0xa50]
L0031  mov      w22, wzr
L0032  ldr      x2, [x26]
L0033  mov      x0, x21
L0034  mov      w1, w22
L0035  bl       ext_00039
L0036  ldr      x8, [x20, #0x18]
L0037  cbz      x8, L0084
L0038  mov      x23, x0
L0039  cbz      x0, L0084
L0040  ldr      x9, [x23]
L0041  ldr      w1, [x8, #0x1f8]
L0042  mov      x0, x23
L0043  ldp      x8, x2, [x9, #0x1a8]
L0044  blr      x8
L0045  tbz      w0, #0, L0074
L0046  ldr      x8, [x23]
L0047  mov      x0, x23
L0048  ldp      x9, x1, [x8, #0x198]
L0049  blr      x9
L0050  cbz      x19, L0084
L0051  ldrb     w8, [x19, #0x26]
L0052  mov      x24, x0
L0053  cbz      w8, L0057
L0054  cbz      x24, L0084
L0055  ldrb     w8, [x24, #0x24]
L0056  cbz      w8, L0074
L0057  ldr      x0, [x27]
L0058  ldr      x28, [x19, #0x18]
L0059  ldr      w8, [x0, #0xe0]
L0060  cbz      w8, L0066
L0061  tbz      x28, #0x3f, L0068
L0062  cbz      x24, L0084
L0063  ldrb     w8, [x24, #0x48]
L0064  cbnz     w8, L0068
L0065  b        L0074
L0066  bl       ext_00016
L0067  tbnz     x28, #0x3f, L0062
L0068  ldr      x8, [x23]
L0069  ldr      x1, [x20, #0x18]
L0070  mov      x0, x23
L0071  ldr      x9, [x8, #0x2a8]
L0072  ldr      x2, [x8, #0x2b0]
L0073  blr      x9
L0074  add      w22, w22, #1
L0075  cmp      w25, w22
L0076  b.ne     L0032
L0077  ldp      x19, x30, [sp, #0x50]
L0078  ldp      x21, x20, [sp, #0x40]
L0079  ldp      x23, x22, [sp, #0x30]
L0080  ldp      x25, x24, [sp, #0x20]
L0081  ldp      x27, x26, [sp, #0x10]
L0082  ldr      x28, [sp], #0x60
L0083  ret
L0084  bl       ext_00011

; 100239  SkillRepeatMgr::TriggerKillTargetEvent(skillId, shootId, target, skillGid)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x24, ext_00336
L0006  ldrb     w8, [x24, #0x65]
L0007  mov      w19, w4
L0008  mov      x20, x3
L0009  mov      w22, w2
L0010  mov      w23, w1
L0011  mov      x21, x0
L0012  tbnz     w8, #0, L0021
L0013  adrp     x0, ext_00332
L0014  ldr      x0, [x0, #0x4b8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00332
L0017  ldr      x0, [x0, #0x4c0]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x24, #0x65]
L0021  ldrb     w8, [x21, #0x29]
L0022  cbz      w8, L0029
L0023  ldp      x19, x30, [sp, #0x40]
L0024  ldp      x21, x20, [sp, #0x30]
L0025  ldp      x23, x22, [sp, #0x20]
L0026  ldp      x25, x24, [sp, #0x10]
L0027  ldr      x26, [sp], #0x50
L0028  ret
L0029  mov      x0, x21
L0030  mov      w1, w23
L0031  bl       SkillRepeatMgr::FindRepeatPlayData
L0032  cbz      x0, L0023
L0033  ldr      x1, [x21, #0x18]
L0034  mov      w2, w22
L0035  mov      x3, x20
L0036  mov      w4, w19
L0037  bl       SkillRepeatPlayData::OnKillTarget
L0038  ldr      x22, [x21, #0x40]
L0039  cbz      x22, L0071
L0040  ldr      w25, [x22, #0x18]
L0041  cmp      w25, #1
L0042  b.lt     L0023
L0043  adrp     x26, ext_00332
L0044  ldr      x26, [x26, #0x4c0]
L0045  mov      w23, wzr
L0046  ldr      x2, [x26]
L0047  mov      x0, x22
L0048  mov      w1, w23
L0049  bl       ext_00039
L0050  ldr      x8, [x21, #0x18]
L0051  cbz      x8, L0071
L0052  mov      x24, x0
L0053  cbz      x0, L0071
L0054  ldr      x9, [x24]
L0055  ldr      w1, [x8, #0x1f8]
L0056  mov      x0, x24
L0057  ldp      x8, x2, [x9, #0x1a8]
L0058  blr      x8
L0059  tbz      w0, #0, L0067
L0060  ldr      x8, [x24]
L0061  ldr      x1, [x21, #0x18]
L0062  mov      x0, x24
L0063  mov      x2, x20
L0064  ldp      x9, x4, [x8, #0x1f8]
L0065  mov      w3, w19
L0066  blr      x9
L0067  add      w23, w23, #1
L0068  cmp      w25, w23
L0069  b.ne     L0046
L0070  b        L0023
L0071  bl       ext_00011

; 100240  SkillRepeatMgr::TriggerEnemyDieEvent(target, skillGid)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x22, ext_00336
L0006  ldrb     w8, [x22, #0x66]
L0007  mov      w19, w2
L0008  mov      x20, x1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_00332
L0012  ldr      x0, [x0, #0x498]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00332
L0015  ldr      x0, [x0, #0x4b8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00332
L0018  ldr      x0, [x0, #0x4a0]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00332
L0021  ldr      x0, [x0, #0x4c0]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x22, #0x66]
L0025  ldrb     w8, [x21, #0x29]
L0026  cbnz     w8, L0080
L0027  ldr      x22, [x21, #0x10]
L0028  cbz      x22, L0086
L0029  ldr      w24, [x22, #0x18]
L0030  cmp      w24, #1
L0031  b.lt     L0047
L0032  adrp     x25, ext_00332
L0033  ldr      x25, [x25, #0x4a0]
L0034  mov      w23, wzr
L0035  ldr      x2, [x25]
L0036  mov      x0, x22
L0037  mov      w1, w23
L0038  bl       ext_00039
L0039  cbz      x0, L0086
L0040  ldr      x1, [x21, #0x18]
L0041  mov      x2, x20
L0042  mov      w3, w19
L0043  bl       SkillRepeatPlayData::OnEnemyDie
L0044  add      w23, w23, #1
L0045  cmp      w24, w23
L0046  b.ne     L0035
L0047  ldr      x22, [x21, #0x48]
L0048  cbz      x22, L0086
L0049  ldr      w25, [x22, #0x18]
L0050  cmp      w25, #1
L0051  b.lt     L0080
L0052  adrp     x26, ext_00332
L0053  ldr      x26, [x26, #0x4c0]
L0054  mov      w23, wzr
L0055  ldr      x2, [x26]
L0056  mov      x0, x22
L0057  mov      w1, w23
L0058  bl       ext_00039
L0059  ldr      x8, [x21, #0x18]
L0060  cbz      x8, L0086
L0061  mov      x24, x0
L0062  cbz      x0, L0086
L0063  ldr      x9, [x24]
L0064  ldr      w1, [x8, #0x1f8]
L0065  mov      x0, x24
L0066  ldp      x8, x2, [x9, #0x1a8]
L0067  blr      x8
L0068  tbz      w0, #0, L0077
L0069  ldr      x8, [x24]
L0070  ldr      x1, [x21, #0x18]
L0071  mov      x0, x24
L0072  mov      x2, x20
L0073  ldr      x9, [x8, #0x208]
L0074  ldr      x4, [x8, #0x210]
L0075  mov      w3, w19
L0076  blr      x9
L0077  add      w23, w23, #1
L0078  cmp      w25, w23
L0079  b.ne     L0055
L0080  ldp      x19, x30, [sp, #0x40]
L0081  ldp      x21, x20, [sp, #0x30]
L0082  ldp      x23, x22, [sp, #0x20]
L0083  ldp      x25, x24, [sp, #0x10]
L0084  ldr      x26, [sp], #0x50
L0085  ret
L0086  bl       ext_00011

; 100241  SkillRepeatMgr::TriggerPlaySkillEvent(playData)
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x21, ext_00336
L0007  ldrb     w8, [x21, #0x67]
L0008  mov      x19, x1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00332
L0012  ldr      x0, [x0, #0x4b8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00332
L0015  ldr      x0, [x0, #0x4c0]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0x67]
L0019  ldrb     w8, [x20, #0x29]
L0020  cbnz     w8, L0079
L0021  cbz      x19, L0086
L0022  ldr      x21, [x20, #0x50]
L0023  cbz      x21, L0086
L0024  ldr      w24, [x21, #0x18]
L0025  cmp      w24, #1
L0026  b.lt     L0079
L0027  ldr      w25, [x19, #0x14]
L0028  ldr      w26, [x20, #0x6c]
L0029  adrp     x27, ext_00332
L0030  ldr      x27, [x27, #0x4c0]
L0031  mov      w22, wzr
L0032  cmp      w25, w26
L0033  cset     w28, ne
L0034  ldr      x2, [x27]
L0035  mov      x0, x21
L0036  mov      w1, w22
L0037  bl       ext_00039
L0038  ldr      x8, [x20, #0x18]
L0039  cbz      x8, L0086
L0040  mov      x23, x0
L0041  cbz      x0, L0086
L0042  ldr      x9, [x23]
L0043  ldr      w1, [x8, #0x1f8]
L0044  mov      x0, x23
L0045  ldp      x8, x2, [x9, #0x1a8]
L0046  blr      x8
L0047  tbz      w0, #0, L0076
L0048  ldr      x8, [x23]
L0049  mov      x0, x23
L0050  ldp      x9, x1, [x8, #0x198]
L0051  blr      x9
L0052  cbz      x0, L0086
L0053  ldrb     w8, [x0, #0x4a]
L0054  tst      w8, w28
L0055  b.ne     L0065
L0056  ldr      x8, [x23]
L0057  mov      x0, x23
L0058  ldp      x9, x1, [x8, #0x198]
L0059  blr      x9
L0060  cbz      x0, L0086
L0061  cmp      w25, w26
L0062  b.ne     L0076
L0063  ldrb     w8, [x0, #0x4a]
L0064  cbnz     w8, L0076
L0065  ldr      w8, [x23, #0x28]
L0066  ldr      w9, [x19, #0x14]
L0067  cmp      w8, w9
L0068  b.eq     L0076
L0069  ldr      x8, [x23]
L0070  ldr      x1, [x20, #0x18]
L0071  mov      x0, x23
L0072  mov      x2, x19
L0073  ldr      x9, [x8, #0x298]
L0074  ldr      x3, [x8, #0x2a0]
L0075  blr      x9
L0076  add      w22, w22, #1
L0077  cmp      w24, w22
L0078  b.ne     L0034
L0079  ldp      x19, x30, [sp, #0x50]
L0080  ldp      x21, x20, [sp, #0x40]
L0081  ldp      x23, x22, [sp, #0x30]
L0082  ldp      x25, x24, [sp, #0x20]
L0083  ldp      x27, x26, [sp, #0x10]
L0084  ldr      x28, [sp], #0x60
L0085  ret
L0086  bl       ext_00011

; 100242  SkillRepeatMgr::TriggerTranslateStartEvent(skillId, transId)
L0000  ldrb     w8, [x0, #0x29]
L0001  cbz      w8, L0003
L0002  ret
L0003  b        SkillRepeatMgr::FindRepeatPlayData

; 100243  SkillRepeatMgr::TriggerTranslateFinEvent(skillId, transId, skillGid)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldrb     w8, [x0, #0x29]
L0003  cbz      w8, L0007
L0004  ldp      x19, x30, [sp, #0x10]
L0005  ldp      x21, x20, [sp], #0x20
L0006  ret
L0007  mov      w19, w3
L0008  mov      w20, w2
L0009  mov      x21, x0
L0010  bl       SkillRepeatMgr::FindRepeatPlayData
L0011  cbz      x0, L0004
L0012  ldr      x1, [x21, #0x18]
L0013  mov      w3, w19
L0014  ldp      x19, x30, [sp, #0x10]
L0015  mov      w2, w20
L0016  ldp      x21, x20, [sp], #0x20
L0017  b        SkillRepeatPlayData::OnTranslateFinish

; 100244  SkillRepeatMgr::TriggerHitSceneEvent(skillId, shootId, hitInDir, point, normal, layer, skillGid)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  ldrb     w8, [x0, #0x29]
L0005  cbz      w8, L0011
L0006  ldp      x19, x30, [sp, #0x30]
L0007  ldp      x21, x20, [sp, #0x20]
L0008  ldp      x23, x22, [sp, #0x10]
L0009  ldp      x25, x24, [sp], #0x40
L0010  ret
L0011  mov      w19, w7
L0012  mov      w24, w6
L0013  mov      x22, x5
L0014  mov      x23, x4
L0015  mov      x20, x3
L0016  mov      w25, w2
L0017  mov      x21, x0
L0018  bl       SkillRepeatMgr::FindRepeatPlayData
L0019  cbz      x0, L0006
L0020  ldr      x2, [x21, #0x70]
L0021  cbz      x2, L0042
L0022  stp      w25, w24, [x2, #0x10]
L0023  ldr      x8, [x23, #0x10]
L0024  ldr      q0, [x23]
L0025  mov      w3, w19
L0026  str      x8, [x2, #0x28]
L0027  stur     q0, [x2, #0x18]
L0028  ldr      x8, [x22, #0x10]
L0029  ldr      q0, [x22]
L0030  str      x8, [x2, #0x40]
L0031  str      q0, [x2, #0x30]
L0032  ldr      x8, [x20, #0x10]
L0033  ldr      q0, [x20]
L0034  str      x8, [x2, #0x58]
L0035  stur     q0, [x2, #0x48]
L0036  ldr      x1, [x21, #0x18]
L0037  ldp      x19, x30, [sp, #0x30]
L0038  ldp      x21, x20, [sp, #0x20]
L0039  ldp      x23, x22, [sp, #0x10]
L0040  ldp      x25, x24, [sp], #0x40
L0041  b        SkillRepeatPlayData::OnHitScene
L0042  bl       ext_00011

; 100245  SkillRepeatMgr::TriggerEnergyStorageEvent(skillId, eventId, skillGid)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldrb     w8, [x0, #0x29]
L0003  cbz      w8, L0007
L0004  ldp      x19, x30, [sp, #0x10]
L0005  ldp      x21, x20, [sp], #0x20
L0006  ret
L0007  mov      w19, w3
L0008  mov      w20, w2
L0009  mov      x21, x0
L0010  bl       SkillRepeatMgr::FindRepeatPlayData
L0011  cbz      x0, L0004
L0012  ldr      x1, [x21, #0x18]
L0013  mov      w3, w19
L0014  ldp      x19, x30, [sp, #0x10]
L0015  mov      w2, w20
L0016  ldp      x21, x20, [sp], #0x20
L0017  b        SkillRepeatPlayData::OnEnergyStorageTrigger

; 100246  SkillRepeatMgr::TriggerHitSceneEvent(skillId, shootId, hitPos, skillGid)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00336
L0005  ldrb     w8, [x22, #0x68]
L0006  mov      w19, w4
L0007  mov      x23, x3
L0008  mov      w24, w2
L0009  mov      w21, w1
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0017
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x688]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x22, #0x68]
L0017  ldrb     w8, [x20, #0x29]
L0018  cbz      w8, L0024
L0019  ldp      x19, x30, [sp, #0x30]
L0020  ldp      x21, x20, [sp, #0x20]
L0021  ldp      x23, x22, [sp, #0x10]
L0022  ldr      x24, [sp], #0x40
L0023  ret
L0024  mov      x0, x20
L0025  mov      w1, w21
L0026  bl       SkillRepeatMgr::FindRepeatPlayData
L0027  cbz      x0, L0019
L0028  ldr      x22, [x20, #0x70]
L0029  cbz      x22, L0062
L0030  str      w24, [x22, #0x10]
L0031  ldr      x8, [x23, #0x10]
L0032  ldr      q0, [x23]
L0033  adrp     x23, ext_00001
L0034  ldr      x23, [x23, #0x688]
L0035  str      x8, [x22, #0x28]
L0036  stur     q0, [x22, #0x18]
L0037  mov      x21, x0
L0038  ldr      x0, [x23]
L0039  ldr      w8, [x0, #0xe0]
L0040  cbnz     w8, L0043
L0041  bl       ext_00016
L0042  ldr      x0, [x23]
L0043  ldr      x8, [x0, #0xb8]
L0044  mov      x2, x22
L0045  mov      w3, w19
L0046  ldr      x9, [x8, #0xa8]
L0047  ldur     q0, [x8, #0x98]
L0048  str      x9, [x22, #0x58]
L0049  stur     q0, [x22, #0x48]
L0050  ldr      x8, [x0, #0xb8]
L0051  mov      x0, x21
L0052  ldr      x9, [x8, #0x90]
L0053  ldr      q0, [x8, #0x80]
L0054  str      x9, [x22, #0x40]
L0055  str      q0, [x22, #0x30]
L0056  ldr      x1, [x20, #0x18]
L0057  ldp      x19, x30, [sp, #0x30]
L0058  ldp      x21, x20, [sp, #0x20]
L0059  ldp      x23, x22, [sp, #0x10]
L0060  ldr      x24, [sp], #0x40
L0061  b        SkillRepeatPlayData::OnHitScene
L0062  bl       ext_00011

; 100247  SkillRepeatMgr::TriggerSelfEvent(skillId, eventId, skillGid)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldrb     w8, [x0, #0x29]
L0003  cbz      w8, L0007
L0004  ldp      x19, x30, [sp, #0x10]
L0005  ldp      x21, x20, [sp], #0x20
L0006  ret
L0007  mov      w19, w3
L0008  mov      w20, w2
L0009  mov      x21, x0
L0010  bl       SkillRepeatMgr::FindRepeatPlayData
L0011  cbz      x0, L0004
L0012  ldr      x1, [x21, #0x18]
L0013  mov      w3, w19
L0014  ldp      x19, x30, [sp, #0x10]
L0015  mov      w2, w20
L0016  ldp      x21, x20, [sp], #0x20
L0017  b        SkillRepeatPlayData::OnSelfTrigger

; 100248  SkillRepeatMgr::TriggerScreenEdgeEvent(skillId, shootId, hitInDir, point, normal, skillGid)
L0000  sub      sp, sp, #0x50
L0001  str      x30, [sp, #0x40]
L0002  ldr      x8, [x0, #0x78]
L0003  cbz      x8, L0034
L0004  str      w2, [x8, #0x10]
L0005  ldr      x9, [x5, #0x10]
L0006  ldr      q0, [x5]
L0007  str      x9, [x8, #0x40]
L0008  str      q0, [x8, #0x30]
L0009  ldr      x8, [x0, #0x78]
L0010  ldr      x9, [x4, #0x10]
L0011  ldr      q0, [x4]
L0012  str      x9, [sp, #0x30]
L0013  str      q0, [sp, #0x20]
L0014  cbz      x8, L0034
L0015  ldr      x9, [sp, #0x30]
L0016  ldr      q0, [sp, #0x20]
L0017  str      x9, [x8, #0x28]
L0018  stur     q0, [x8, #0x18]
L0019  ldr      x8, [x0, #0x78]
L0020  ldr      x9, [x3, #0x10]
L0021  ldr      q0, [x3]
L0022  str      x9, [sp, #0x10]
L0023  str      q0, [sp]
L0024  cbz      x8, L0034
L0025  ldr      x9, [sp, #0x10]
L0026  ldr      q0, [sp]
L0027  ldr      x30, [sp, #0x40]
L0028  mov      w3, w6
L0029  str      x9, [x8, #0x58]
L0030  stur     q0, [x8, #0x48]
L0031  ldr      x2, [x0, #0x78]
L0032  add      sp, sp, #0x50
L0033  b        SkillRepeatMgr::TriggerScreenEdgeEvent
L0034  bl       ext_00011

; 100249  SkillRepeatMgr::TriggerScreenEdgeEvent(skillId, screenEdgeData, skillGid)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldrb     w8, [x0, #0x29]
L0003  cbz      w8, L0007
L0004  ldp      x19, x30, [sp, #0x10]
L0005  ldp      x21, x20, [sp], #0x20
L0006  ret
L0007  mov      w19, w3
L0008  mov      x20, x2
L0009  mov      x21, x0
L0010  bl       SkillRepeatMgr::FindRepeatPlayData
L0011  cbz      x0, L0004
L0012  ldr      x1, [x21, #0x18]
L0013  mov      w3, w19
L0014  ldp      x19, x30, [sp, #0x10]
L0015  mov      x2, x20
L0016  ldp      x21, x20, [sp], #0x20
L0017  b        SkillRepeatPlayData::OnScreenEdgeTrigger

; 100250  SkillRepeatMgr::FindRepeatPlayData(skillId)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00336
L0004  ldrb     w8, [x21, #0x69]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00332
L0009  ldr      x0, [x0, #0x498]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00332
L0012  ldr      x0, [x0, #0x4a0]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x69]
L0016  ldr      x20, [x20, #0x10]
L0017  cbz      x20, L0040
L0018  ldr      w22, [x20, #0x18]
L0019  cmp      w22, #1
L0020  b.lt     L0035
L0021  adrp     x23, ext_00332
L0022  ldr      x23, [x23, #0x4a0]
L0023  mov      w21, wzr
L0024  ldr      x2, [x23]
L0025  mov      x0, x20
L0026  mov      w1, w21
L0027  bl       ext_00039
L0028  cbz      x0, L0040
L0029  ldr      w8, [x0, #0x18]
L0030  cmp      w8, w19
L0031  b.eq     L0036
L0032  add      w21, w21, #1
L0033  cmp      w22, w21
L0034  b.ne     L0024
L0035  mov      x0, xzr
L0036  ldp      x19, x30, [sp, #0x20]
L0037  ldp      x21, x20, [sp, #0x10]
L0038  ldp      x23, x22, [sp], #0x30
L0039  ret
L0040  bl       ext_00011

; 100251  SkillRepeatMgr::CheckElementCondition(skillElemData)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0029
L0003  ldr      x20, [x1, #0x30]
L0004  mov      x19, x1
L0005  cbz      x20, L0029
L0006  ldrb     w8, [x20, #0x1c]
L0007  cbz      w8, L0022
L0008  ldr      w1, [x20, #0x20]
L0009  cmp      w1, #1
L0010  b.lt     L0022
L0011  ldr      x8, [x0, #0x18]
L0012  cbz      x8, L0029
L0013  ldr      x0, [x8, #0xa0]
L0014  cbz      x0, L0029
L0015  mov      x2, xzr
L0016  bl       BuffManger::GetBuffStackCount
L0017  ldr      w8, [x20, #0x24]
L0018  cmp      w0, w8
L0019  b.ge     L0022
L0020  mov      w0, wzr
L0021  b        L0026
L0022  ldr      w8, [x19, #0x28]
L0023  sub      w8, w8, #1
L0024  cmp      w8, #2
L0025  cset     w0, lo
L0026  ldp      x19, x30, [sp, #0x10]
L0027  ldr      x20, [sp], #0x20
L0028  ret
L0029  bl       ext_00011

; 100252  SkillRepeatMgr::AddGlobalShootHandle(elemHandle)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00336
L0003  ldrb     w8, [x21, #0x6a]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00332
L0008  ldr      x0, [x0, #0x580]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x6a]
L0012  ldr      x0, [x20, #0x38]
L0013  cbz      x0, L0040
L0014  adrp     x9, ext_00332
L0015  ldr      x9, [x9, #0x580]
L0016  ldr      w10, [x0, #0x1c]
L0017  ldr      x8, [x0, #0x10]
L0018  ldr      x9, [x9]
L0019  add      w10, w10, #1
L0020  str      w10, [x0, #0x1c]
L0021  cbz      x8, L0040
L0022  ldrsw    x10, [x0, #0x18]
L0023  ldr      w11, [x8, #0x18]
L0024  cmp      w10, w11
L0025  b.hs     L0033
L0026  add      w9, w10, #1
L0027  add      x8, x8, x10, lsl #3
L0028  str      w9, [x0, #0x18]
L0029  str      x19, [x8, #0x20]
L0030  ldp      x19, x30, [sp, #0x10]
L0031  ldp      x21, x20, [sp], #0x20
L0032  ret
L0033  ldr      x8, [x9, #0x20]
L0034  mov      x1, x19
L0035  ldp      x19, x30, [sp, #0x10]
L0036  ldr      x8, [x8, #0xc0]
L0037  ldr      x2, [x8, #0x70]
L0038  ldp      x21, x20, [sp], #0x20
L0039  b        ext_00075
L0040  bl       ext_00011

; 100253  SkillRepeatMgr::RmvGlobalShootHandle(elemHandle)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00336
L0003  ldrb     w8, [x21, #0x6b]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00332
L0008  ldr      x0, [x0, #0x588]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x6b]
L0012  ldr      x0, [x20, #0x38]
L0013  cbz      x0, L0021
L0014  adrp     x8, ext_00332
L0015  ldr      x8, [x8, #0x588]
L0016  mov      x1, x19
L0017  ldp      x19, x30, [sp, #0x10]
L0018  ldr      x2, [x8]
L0019  ldp      x21, x20, [sp], #0x20
L0020  b        ext_00115
L0021  bl       ext_00011

; 100254  SkillRepeatMgr::AddGlobalKillTargetHandle(elemHandle)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00336
L0003  ldrb     w8, [x21, #0x6c]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00332
L0008  ldr      x0, [x0, #0x580]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x6c]
L0012  ldr      x0, [x20, #0x40]
L0013  cbz      x0, L0040
L0014  adrp     x9, ext_00332
L0015  ldr      x9, [x9, #0x580]
L0016  ldr      w10, [x0, #0x1c]
L0017  ldr      x8, [x0, #0x10]
L0018  ldr      x9, [x9]
L0019  add      w10, w10, #1
L0020  str      w10, [x0, #0x1c]
L0021  cbz      x8, L0040
L0022  ldrsw    x10, [x0, #0x18]
L0023  ldr      w11, [x8, #0x18]
L0024  cmp      w10, w11
L0025  b.hs     L0033
L0026  add      w9, w10, #1
L0027  add      x8, x8, x10, lsl #3
L0028  str      w9, [x0, #0x18]
L0029  str      x19, [x8, #0x20]
L0030  ldp      x19, x30, [sp, #0x10]
L0031  ldp      x21, x20, [sp], #0x20
L0032  ret
L0033  ldr      x8, [x9, #0x20]
L0034  mov      x1, x19
L0035  ldp      x19, x30, [sp, #0x10]
L0036  ldr      x8, [x8, #0xc0]
L0037  ldr      x2, [x8, #0x70]
L0038  ldp      x21, x20, [sp], #0x20
L0039  b        ext_00075
L0040  bl       ext_00011

; 100255  SkillRepeatMgr::RmvGlobalKillTargetHandle(elemHandle)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00336
L0003  ldrb     w8, [x21, #0x6d]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00332
L0008  ldr      x0, [x0, #0x588]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x6d]
L0012  ldr      x0, [x20, #0x40]
L0013  cbz      x0, L0021
L0014  adrp     x8, ext_00332
L0015  ldr      x8, [x8, #0x588]
L0016  mov      x1, x19
L0017  ldp      x19, x30, [sp, #0x10]
L0018  ldr      x2, [x8]
L0019  ldp      x21, x20, [sp], #0x20
L0020  b        ext_00115
L0021  bl       ext_00011

; 100256  SkillRepeatMgr::AddGlobalEnemyDieHandle(elemHandle)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00336
L0003  ldrb     w8, [x21, #0x6e]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00332
L0008  ldr      x0, [x0, #0x580]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x6e]
L0012  ldr      x0, [x20, #0x48]
L0013  cbz      x0, L0040
L0014  adrp     x9, ext_00332
L0015  ldr      x9, [x9, #0x580]
L0016  ldr      w10, [x0, #0x1c]
L0017  ldr      x8, [x0, #0x10]
L0018  ldr      x9, [x9]
L0019  add      w10, w10, #1
L0020  str      w10, [x0, #0x1c]
L0021  cbz      x8, L0040
L0022  ldrsw    x10, [x0, #0x18]
L0023  ldr      w11, [x8, #0x18]
L0024  cmp      w10, w11
L0025  b.hs     L0033
L0026  add      w9, w10, #1
L0027  add      x8, x8, x10, lsl #3
L0028  str      w9, [x0, #0x18]
L0029  str      x19, [x8, #0x20]
L0030  ldp      x19, x30, [sp, #0x10]
L0031  ldp      x21, x20, [sp], #0x20
L0032  ret
L0033  ldr      x8, [x9, #0x20]
L0034  mov      x1, x19
L0035  ldp      x19, x30, [sp, #0x10]
L0036  ldr      x8, [x8, #0xc0]
L0037  ldr      x2, [x8, #0x70]
L0038  ldp      x21, x20, [sp], #0x20
L0039  b        ext_00075
L0040  bl       ext_00011

; 100257  SkillRepeatMgr::RmvGlobalEnemyDieHandle(elemHandle)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00336
L0003  ldrb     w8, [x21, #0x6f]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00332
L0008  ldr      x0, [x0, #0x588]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x6f]
L0012  ldr      x0, [x20, #0x48]
L0013  cbz      x0, L0021
L0014  adrp     x8, ext_00332
L0015  ldr      x8, [x8, #0x588]
L0016  mov      x1, x19
L0017  ldp      x19, x30, [sp, #0x10]
L0018  ldr      x2, [x8]
L0019  ldp      x21, x20, [sp], #0x20
L0020  b        ext_00115
L0021  bl       ext_00011

; 100258  SkillRepeatMgr::AddGlobalPlaySkillHandle(elemHandle)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00336
L0003  ldrb     w8, [x21, #0x70]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00332
L0008  ldr      x0, [x0, #0x580]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x70]
L0012  ldr      x0, [x20, #0x50]
L0013  cbz      x0, L0040
L0014  adrp     x9, ext_00332
L0015  ldr      x9, [x9, #0x580]
L0016  ldr      w10, [x0, #0x1c]
L0017  ldr      x8, [x0, #0x10]
L0018  ldr      x9, [x9]
L0019  add      w10, w10, #1
L0020  str      w10, [x0, #0x1c]
L0021  cbz      x8, L0040
L0022  ldrsw    x10, [x0, #0x18]
L0023  ldr      w11, [x8, #0x18]
L0024  cmp      w10, w11
L0025  b.hs     L0033
L0026  add      w9, w10, #1
L0027  add      x8, x8, x10, lsl #3
L0028  str      w9, [x0, #0x18]
L0029  str      x19, [x8, #0x20]
L0030  ldp      x19, x30, [sp, #0x10]
L0031  ldp      x21, x20, [sp], #0x20
L0032  ret
L0033  ldr      x8, [x9, #0x20]
L0034  mov      x1, x19
L0035  ldp      x19, x30, [sp, #0x10]
L0036  ldr      x8, [x8, #0xc0]
L0037  ldr      x2, [x8, #0x70]
L0038  ldp      x21, x20, [sp], #0x20
L0039  b        ext_00075
L0040  bl       ext_00011

; 100259  SkillRepeatMgr::RmvGlobalPlaySkillHandle(elemHandle)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00336
L0003  ldrb     w8, [x21, #0x71]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00332
L0008  ldr      x0, [x0, #0x588]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x71]
L0012  ldr      x0, [x20, #0x50]
L0013  cbz      x0, L0021
L0014  adrp     x8, ext_00332
L0015  ldr      x8, [x8, #0x588]
L0016  mov      x1, x19
L0017  ldp      x19, x30, [sp, #0x10]
L0018  ldr      x2, [x8]
L0019  ldp      x21, x20, [sp], #0x20
L0020  b        ext_00115
L0021  bl       ext_00011

; 100260  SkillRepeatMgr::AddGlobalKilledHandle(elemHandle)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00336
L0003  ldrb     w8, [x21, #0x72]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00332
L0008  ldr      x0, [x0, #0x580]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x72]
L0012  ldr      x0, [x20, #0x58]
L0013  cbz      x0, L0040
L0014  adrp     x9, ext_00332
L0015  ldr      x9, [x9, #0x580]
L0016  ldr      w10, [x0, #0x1c]
L0017  ldr      x8, [x0, #0x10]
L0018  ldr      x9, [x9]
L0019  add      w10, w10, #1
L0020  str      w10, [x0, #0x1c]
L0021  cbz      x8, L0040
L0022  ldrsw    x10, [x0, #0x18]
L0023  ldr      w11, [x8, #0x18]
L0024  cmp      w10, w11
L0025  b.hs     L0033
L0026  add      w9, w10, #1
L0027  add      x8, x8, x10, lsl #3
L0028  str      w9, [x0, #0x18]
L0029  str      x19, [x8, #0x20]
L0030  ldp      x19, x30, [sp, #0x10]
L0031  ldp      x21, x20, [sp], #0x20
L0032  ret
L0033  ldr      x8, [x9, #0x20]
L0034  mov      x1, x19
L0035  ldp      x19, x30, [sp, #0x10]
L0036  ldr      x8, [x8, #0xc0]
L0037  ldr      x2, [x8, #0x70]
L0038  ldp      x21, x20, [sp], #0x20
L0039  b        ext_00075
L0040  bl       ext_00011

; 100261  SkillRepeatMgr::RmvGlobalKilledHandle(elemHandle)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00336
L0003  ldrb     w8, [x21, #0x73]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00332
L0008  ldr      x0, [x0, #0x588]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x73]
L0012  ldr      x0, [x20, #0x58]
L0013  cbz      x0, L0021
L0014  adrp     x8, ext_00332
L0015  ldr      x8, [x8, #0x588]
L0016  mov      x1, x19
L0017  ldp      x19, x30, [sp, #0x10]
L0018  ldr      x2, [x8]
L0019  ldp      x21, x20, [sp], #0x20
L0020  b        ext_00115
L0021  bl       ext_00011

; 100262  SkillRepeatMgr::AddGlobalHittedHandle(elemHandle)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00336
L0003  ldrb     w8, [x21, #0x74]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00332
L0008  ldr      x0, [x0, #0x580]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x74]
L0012  ldr      x0, [x20, #0x60]
L0013  cbz      x0, L0040
L0014  adrp     x9, ext_00332
L0015  ldr      x9, [x9, #0x580]
L0016  ldr      w10, [x0, #0x1c]
L0017  ldr      x8, [x0, #0x10]
L0018  ldr      x9, [x9]
L0019  add      w10, w10, #1
L0020  str      w10, [x0, #0x1c]
L0021  cbz      x8, L0040
L0022  ldrsw    x10, [x0, #0x18]
L0023  ldr      w11, [x8, #0x18]
L0024  cmp      w10, w11
L0025  b.hs     L0033
L0026  add      w9, w10, #1
L0027  add      x8, x8, x10, lsl #3
L0028  str      w9, [x0, #0x18]
L0029  str      x19, [x8, #0x20]
L0030  ldp      x19, x30, [sp, #0x10]
L0031  ldp      x21, x20, [sp], #0x20
L0032  ret
L0033  ldr      x8, [x9, #0x20]
L0034  mov      x1, x19
L0035  ldp      x19, x30, [sp, #0x10]
L0036  ldr      x8, [x8, #0xc0]
L0037  ldr      x2, [x8, #0x70]
L0038  ldp      x21, x20, [sp], #0x20
L0039  b        ext_00075
L0040  bl       ext_00011

; 100263  SkillRepeatMgr::RmvGlobalHitteddHandle(elemHandle)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00336
L0003  ldrb     w8, [x21, #0x75]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00332
L0008  ldr      x0, [x0, #0x588]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x75]
L0012  ldr      x0, [x20, #0x60]
L0013  cbz      x0, L0021
L0014  adrp     x8, ext_00332
L0015  ldr      x8, [x8, #0x588]
L0016  mov      x1, x19
L0017  ldp      x19, x30, [sp, #0x10]
L0018  ldr      x2, [x8]
L0019  ldp      x21, x20, [sp], #0x20
L0020  b        ext_00115
L0021  bl       ext_00011

; 100264  SkillRepeatMgr::BuildElemHandle(playData, dispData)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00336
L0005  ldrb     w8, [x22, #0x76]
L0006  mov      x20, x2
L0007  mov      x19, x1
L0008  mov      x21, x0
L0009  tbnz     w8, #0, L0063
L0010  adrp     x0, ext_00332
L0011  ldr      x0, [x0, #0x4f8]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00332
L0014  ldr      x0, [x0, #0x500]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00332
L0017  ldr      x0, [x0, #0x508]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00332
L0020  ldr      x0, [x0, #0x510]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00332
L0023  ldr      x0, [x0, #0x518]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00332
L0026  ldr      x0, [x0, #0x520]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00332
L0029  ldr      x0, [x0, #0x528]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00332
L0032  ldr      x0, [x0, #0x530]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00332
L0035  ldr      x0, [x0, #0x538]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00332
L0038  ldr      x0, [x0, #0x540]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00332
L0041  ldr      x0, [x0, #0x548]
L0042  bl       ext_00002
L0043  adrp     x0, ext_00332
L0044  ldr      x0, [x0, #0x550]
L0045  bl       ext_00002
L0046  adrp     x0, ext_00332
L0047  ldr      x0, [x0, #0x558]
L0048  bl       ext_00002
L0049  adrp     x0, ext_00332
L0050  ldr      x0, [x0, #0x560]
L0051  bl       ext_00002
L0052  adrp     x0, ext_00332
L0053  ldr      x0, [x0, #0x568]
L0054  bl       ext_00002
L0055  adrp     x0, ext_00332
L0056  ldr      x0, [x0, #0x570]
L0057  bl       ext_00002
L0058  adrp     x0, ext_00332
L0059  ldr      x0, [x0, #0x578]
L0060  bl       ext_00002
L0061  mov      w8, #1
L0062  strb     w8, [x22, #0x76]
L0063  cbz      x20, L0585
L0064  ldr      x8, [x20, #0x18]
L0065  cbz      x8, L0094
L0066  adrp     x25, ext_00332
L0067  ldr      x25, [x25, #0x540]
L0068  mov      x24, xzr
L0069  ldr      w9, [x8, #0x18]
L0070  cmp      x24, w9, sxtw
L0071  b.ge     L0094
L0072  cmp      x24, x9
L0073  b.hs     L0586
L0074  add      x8, x8, x24, lsl #3
L0075  ldr      x22, [x8, #0x20]
L0076  mov      x0, x21
L0077  mov      x1, x22
L0078  bl       SkillRepeatMgr::CheckElementCondition
L0079  tbz      w0, #0, L0090
L0080  ldr      x0, [x25]
L0081  bl       ext_00004
L0082  mov      x1, x22
L0083  mov      x2, xzr
L0084  mov      x23, x0
L0085  bl       SkillRepeatRuleEventHandle::.ctor
L0086  cbz      x19, L0585
L0087  mov      x0, x19
L0088  mov      x1, x23
L0089  bl       SkillRepeatPlayData::AddElementHandle
L0090  ldr      x8, [x20, #0x18]
L0091  add      x24, x24, #1
L0092  cbnz     x8, L0069
L0093  b        L0585
L0094  ldr      x8, [x20, #0x20]
L0095  cbz      x8, L0124
L0096  adrp     x25, ext_00332
L0097  ldr      x25, [x25, #0x510]
L0098  mov      x24, xzr
L0099  ldr      w9, [x8, #0x18]
L0100  cmp      x24, w9, sxtw
L0101  b.ge     L0124
L0102  cmp      x24, x9
L0103  b.hs     L0586
L0104  add      x8, x8, x24, lsl #3
L0105  ldr      x22, [x8, #0x20]
L0106  mov      x0, x21
L0107  mov      x1, x22
L0108  bl       SkillRepeatMgr::CheckElementCondition
L0109  tbz      w0, #0, L0120
L0110  ldr      x0, [x25]
L0111  bl       ext_00004
L0112  mov      x1, x22
L0113  mov      x2, xzr
L0114  mov      x23, x0
L0115  bl       SkillRepeatChooseTargetHandle::.ctor
L0116  cbz      x19, L0585
L0117  mov      x0, x19
L0118  mov      x1, x23
L0119  bl       SkillRepeatPlayData::AddElementHandle
L0120  ldr      x8, [x20, #0x20]
L0121  add      x24, x24, #1
L0122  cbnz     x8, L0099
L0123  b        L0585
L0124  ldr      x8, [x20, #0x30]
L0125  cbz      x8, L0154
L0126  adrp     x25, ext_00332
L0127  ldr      x25, [x25, #0x558]
L0128  mov      x24, xzr
L0129  ldr      w9, [x8, #0x18]
L0130  cmp      x24, w9, sxtw
L0131  b.ge     L0154
L0132  cmp      x24, x9
L0133  b.hs     L0586
L0134  add      x8, x8, x24, lsl #3
L0135  ldr      x22, [x8, #0x20]
L0136  mov      x0, x21
L0137  mov      x1, x22
L0138  bl       SkillRepeatMgr::CheckElementCondition
L0139  tbz      w0, #0, L0150
L0140  ldr      x0, [x25]
L0141  bl       ext_00004
L0142  mov      x1, x22
L0143  mov      x2, xzr
L0144  mov      x23, x0
L0145  bl       SkillRepeatShootPointHandle::.ctor
L0146  cbz      x19, L0585
L0147  mov      x0, x19
L0148  mov      x1, x23
L0149  bl       SkillRepeatPlayData::AddElementHandle
L0150  ldr      x8, [x20, #0x30]
L0151  add      x24, x24, #1
L0152  cbnz     x8, L0129
L0153  b        L0585
L0154  ldr      x8, [x20, #0x10]
L0155  cbz      x8, L0184
L0156  adrp     x25, ext_00332
L0157  ldr      x25, [x25, #0x4f8]
L0158  mov      x24, xzr
L0159  ldr      w9, [x8, #0x18]
L0160  cmp      x24, w9, sxtw
L0161  b.ge     L0184
L0162  cmp      x24, x9
L0163  b.hs     L0586
L0164  add      x8, x8, x24, lsl #3
L0165  ldr      x22, [x8, #0x20]
L0166  mov      x0, x21
L0167  mov      x1, x22
L0168  bl       SkillRepeatMgr::CheckElementCondition
L0169  tbz      w0, #0, L0180
L0170  ldr      x0, [x25]
L0171  bl       ext_00004
L0172  mov      x1, x22
L0173  mov      x2, xzr
L0174  mov      x23, x0
L0175  bl       SkillRepeatAnimationHandle::.ctor
L0176  cbz      x19, L0585
L0177  mov      x0, x19
L0178  mov      x1, x23
L0179  bl       SkillRepeatPlayData::AddElementHandle
L0180  ldr      x8, [x20, #0x10]
L0181  add      x24, x24, #1
L0182  cbnz     x8, L0159
L0183  b        L0585
L0184  ldr      x8, [x20, #0x38]
L0185  cbz      x8, L0214
L0186  adrp     x25, ext_00332
L0187  ldr      x25, [x25, #0x508]
L0188  mov      x24, xzr
L0189  ldr      w9, [x8, #0x18]
L0190  cmp      x24, w9, sxtw
L0191  b.ge     L0214
L0192  cmp      x24, x9
L0193  b.hs     L0586
L0194  add      x8, x8, x24, lsl #3
L0195  ldr      x22, [x8, #0x20]
L0196  mov      x0, x21
L0197  mov      x1, x22
L0198  bl       SkillRepeatMgr::CheckElementCondition
L0199  tbz      w0, #0, L0210
L0200  ldr      x0, [x25]
L0201  bl       ext_00004
L0202  mov      x1, x22
L0203  mov      x2, xzr
L0204  mov      x23, x0
L0205  bl       SkillRepeatBulletHandle::.ctor
L0206  cbz      x19, L0585
L0207  mov      x0, x19
L0208  mov      x1, x23
L0209  bl       SkillRepeatPlayData::AddElementHandle
L0210  ldr      x8, [x20, #0x38]
L0211  add      x24, x24, #1
L0212  cbnz     x8, L0189
L0213  b        L0585
L0214  ldr      x8, [x20, #0x40]
L0215  cbz      x8, L0243
L0216  adrp     x25, ext_00332
L0217  ldr      x25, [x25, #0x578]
L0218  mov      x24, xzr
L0219  ldr      w9, [x8, #0x18]
L0220  cmp      x24, w9, sxtw
L0221  b.ge     L0243
L0222  cmp      x24, x9
L0223  b.hs     L0586
L0224  add      x8, x8, x24, lsl #3
L0225  ldr      x22, [x8, #0x20]
L0226  mov      x0, x21
L0227  mov      x1, x22
L0228  bl       SkillRepeatMgr::CheckElementCondition
L0229  tbz      w0, #0, L0239
L0230  ldr      x0, [x25]
L0231  bl       ext_00004
L0232  mov      x1, x22
L0233  mov      x23, x0
L0234  bl       SkillRepeatTranslateHandle::.ctor
L0235  cbz      x19, L0585
L0236  mov      x0, x19
L0237  mov      x1, x23
L0238  bl       SkillRepeatPlayData::AddElementHandle
L0239  ldr      x8, [x20, #0x40]
L0240  add      x24, x24, #1
L0241  cbnz     x8, L0219
L0242  b        L0585
L0243  ldr      x8, [x20, #0x48]
L0244  cbz      x8, L0273
L0245  adrp     x25, ext_00332
L0246  ldr      x25, [x25, #0x500]
L0247  mov      x24, xzr
L0248  ldr      w9, [x8, #0x18]
L0249  cmp      x24, w9, sxtw
L0250  b.ge     L0273
L0251  cmp      x24, x9
L0252  b.hs     L0586
L0253  add      x8, x8, x24, lsl #3
L0254  ldr      x22, [x8, #0x20]
L0255  mov      x0, x21
L0256  mov      x1, x22
L0257  bl       SkillRepeatMgr::CheckElementCondition
L0258  tbz      w0, #0, L0269
L0259  ldr      x0, [x25]
L0260  bl       ext_00004
L0261  mov      x1, x22
L0262  mov      x2, xzr
L0263  mov      x23, x0
L0264  bl       SkillRepeatBuffHandle::.ctor
L0265  cbz      x19, L0585
L0266  mov      x0, x19
L0267  mov      x1, x23
L0268  bl       SkillRepeatPlayData::AddElementHandle
L0269  ldr      x8, [x20, #0x48]
L0270  add      x24, x24, #1
L0271  cbnz     x8, L0248
L0272  b        L0585
L0273  ldr      x8, [x20, #0x58]
L0274  cbz      x8, L0302
L0275  adrp     x25, ext_00332
L0276  ldr      x25, [x25, #0x560]
L0277  mov      x24, xzr
L0278  ldr      w9, [x8, #0x18]
L0279  cmp      x24, w9, sxtw
L0280  b.ge     L0302
L0281  cmp      x24, x9
L0282  b.hs     L0586
L0283  add      x8, x8, x24, lsl #3
L0284  ldr      x22, [x8, #0x20]
L0285  mov      x0, x21
L0286  mov      x1, x22
L0287  bl       SkillRepeatMgr::CheckElementCondition
L0288  tbz      w0, #0, L0298
L0289  ldr      x0, [x25]
L0290  bl       ext_00004
L0291  mov      x1, x22
L0292  mov      x23, x0
L0293  bl       SkillRepeatSoundHandle::.ctor
L0294  cbz      x19, L0585
L0295  mov      x0, x19
L0296  mov      x1, x23
L0297  bl       SkillRepeatPlayData::AddElementHandle
L0298  ldr      x8, [x20, #0x58]
L0299  add      x24, x24, #1
L0300  cbnz     x8, L0278
L0301  b        L0585
L0302  ldr      x8, [x20, #0x28]
L0303  cbz      x8, L0332
L0304  adrp     x25, ext_00332
L0305  ldr      x25, [x25, #0x520]
L0306  mov      x24, xzr
L0307  ldr      w9, [x8, #0x18]
L0308  cmp      x24, w9, sxtw
L0309  b.ge     L0332
L0310  cmp      x24, x9
L0311  b.hs     L0586
L0312  add      x8, x8, x24, lsl #3
L0313  ldr      x22, [x8, #0x20]
L0314  mov      x0, x21
L0315  mov      x1, x22
L0316  bl       SkillRepeatMgr::CheckElementCondition
L0317  tbz      w0, #0, L0328
L0318  ldr      x0, [x25]
L0319  bl       ext_00004
L0320  mov      x1, x22
L0321  mov      x2, xzr
L0322  mov      x23, x0
L0323  bl       SkillRepeatEffectHandle::.ctor
L0324  cbz      x19, L0585
L0325  mov      x0, x19
L0326  mov      x1, x23
L0327  bl       SkillRepeatPlayData::AddElementHandle
L0328  ldr      x8, [x20, #0x28]
L0329  add      x24, x24, #1
L0330  cbnz     x8, L0307
L0331  b        L0585
L0332  ldr      x8, [x20, #0x68]
L0333  cbz      x8, L0361
L0334  adrp     x25, ext_00332
L0335  ldr      x25, [x25, #0x568]
L0336  mov      x24, xzr
L0337  ldr      w9, [x8, #0x18]
L0338  cmp      x24, w9, sxtw
L0339  b.ge     L0361
L0340  cmp      x24, x9
L0341  b.hs     L0586
L0342  add      x8, x8, x24, lsl #3
L0343  ldr      x22, [x8, #0x20]
L0344  mov      x0, x21
L0345  mov      x1, x22
L0346  bl       SkillRepeatMgr::CheckElementCondition
L0347  tbz      w0, #0, L0357
L0348  ldr      x0, [x25]
L0349  bl       ext_00004
L0350  mov      x1, x22
L0351  mov      x23, x0
L0352  bl       SkillRepeatSummonNpcHandle::.ctor
L0353  cbz      x19, L0585
L0354  mov      x0, x19
L0355  mov      x1, x23
L0356  bl       SkillRepeatPlayData::AddElementHandle
L0357  ldr      x8, [x20, #0x68]
L0358  add      x24, x24, #1
L0359  cbnz     x8, L0337
L0360  b        L0585
L0361  ldr      x8, [x20, #0x78]
L0362  cbz      x8, L0391
L0363  adrp     x25, ext_00332
L0364  ldr      x25, [x25, #0x538]
L0365  mov      x24, xzr
L0366  ldr      w9, [x8, #0x18]
L0367  cmp      x24, w9, sxtw
L0368  b.ge     L0391
L0369  cmp      x24, x9
L0370  b.hs     L0586
L0371  add      x8, x8, x24, lsl #3
L0372  ldr      x22, [x8, #0x20]
L0373  mov      x0, x21
L0374  mov      x1, x22
L0375  bl       SkillRepeatMgr::CheckElementCondition
L0376  tbz      w0, #0, L0387
L0377  ldr      x0, [x25]
L0378  bl       ext_00004
L0379  mov      x1, x22
L0380  mov      x2, xzr
L0381  mov      x23, x0
L0382  bl       SkillRepeatLightChainHandle::.ctor
L0383  cbz      x19, L0585
L0384  mov      x0, x19
L0385  mov      x1, x23
L0386  bl       SkillRepeatPlayData::AddElementHandle
L0387  ldr      x8, [x20, #0x78]
L0388  add      x24, x24, #1
L0389  cbnz     x8, L0366
L0390  b        L0585
L0391  ldr      x8, [x20, #0x80]
L0392  cbz      x8, L0421
L0393  adrp     x25, ext_00332
L0394  ldr      x25, [x25, #0x518]
L0395  mov      x24, xzr
L0396  ldr      w9, [x8, #0x18]
L0397  cmp      x24, w9, sxtw
L0398  b.ge     L0421
L0399  cmp      x24, x9
L0400  b.hs     L0586
L0401  add      x8, x8, x24, lsl #3
L0402  ldr      x22, [x8, #0x20]
L0403  mov      x0, x21
L0404  mov      x1, x22
L0405  bl       SkillRepeatMgr::CheckElementCondition
L0406  tbz      w0, #0, L0417
L0407  ldr      x0, [x25]
L0408  bl       ext_00004
L0409  mov      x1, x22
L0410  mov      x2, xzr
L0411  mov      x23, x0
L0412  bl       SkillRepeatClearHandle::.ctor
L0413  cbz      x19, L0585
L0414  mov      x0, x19
L0415  mov      x1, x23
L0416  bl       SkillRepeatPlayData::AddElementHandle
L0417  ldr      x8, [x20, #0x80]
L0418  add      x24, x24, #1
L0419  cbnz     x8, L0396
L0420  b        L0585
L0421  ldr      x8, [x20, #0x90]
L0422  cbz      x8, L0451
L0423  adrp     x25, ext_00332
L0424  ldr      x25, [x25, #0x530]
L0425  mov      x24, xzr
L0426  ldr      w9, [x8, #0x18]
L0427  cmp      x24, w9, sxtw
L0428  b.ge     L0451
L0429  cmp      x24, x9
L0430  b.hs     L0586
L0431  add      x8, x8, x24, lsl #3
L0432  ldr      x22, [x8, #0x20]
L0433  mov      x0, x21
L0434  mov      x1, x22
L0435  bl       SkillRepeatMgr::CheckElementCondition
L0436  tbz      w0, #0, L0447
L0437  ldr      x0, [x25]
L0438  bl       ext_00004
L0439  mov      x1, x22
L0440  mov      x2, xzr
L0441  mov      x23, x0
L0442  bl       SkillRepeatHideObjHandle::.ctor
L0443  cbz      x19, L0585
L0444  mov      x0, x19
L0445  mov      x1, x23
L0446  bl       SkillRepeatPlayData::AddElementHandle
L0447  ldr      x8, [x20, #0x90]
L0448  add      x24, x24, #1
L0449  cbnz     x8, L0426
L0450  b        L0585
L0451  ldr      x8, [x20, #0x98]
L0452  cbz      x8, L0486
L0453  adrp     x25, ext_00332
L0454  ldr      x25, [x25, #0x548]
L0455  mov      x24, xzr
L0456  ldr      w9, [x8, #0x18]
L0457  cmp      x24, w9, sxtw
L0458  b.ge     L0486
L0459  cmp      x24, x9
L0460  b.hs     L0586
L0461  add      x8, x8, x24, lsl #3
L0462  ldr      x23, [x8, #0x20]
L0463  mov      x0, x21
L0464  mov      x1, x23
L0465  bl       SkillRepeatMgr::CheckElementCondition
L0466  tbz      w0, #0, L0482
L0467  ldr      x0, [x25]
L0468  bl       ext_00004
L0469  mov      x1, x23
L0470  mov      x2, xzr
L0471  mov      x22, x0
L0472  bl       SkillRepeatSeckillHandle::.ctor
L0473  cbz      x22, L0585
L0474  mov      x0, x22
L0475  mov      x1, xzr
L0476  bl       SkillRepeatSeckillHandle::CheckIsLegal
L0477  tbz      w0, #0, L0482
L0478  cbz      x19, L0585
L0479  mov      x0, x19
L0480  mov      x1, x22
L0481  bl       SkillRepeatPlayData::AddElementHandle
L0482  ldr      x8, [x20, #0x98]
L0483  add      x24, x24, #1
L0484  cbnz     x8, L0456
L0485  b        L0585
L0486  ldr      x8, [x20, #0xa0]
L0487  cbz      x8, L0515
L0488  adrp     x25, ext_00332
L0489  ldr      x25, [x25, #0x570]
L0490  mov      x24, xzr
L0491  ldr      w9, [x8, #0x18]
L0492  cmp      x24, w9, sxtw
L0493  b.ge     L0515
L0494  cmp      x24, x9
L0495  b.hs     L0586
L0496  add      x8, x8, x24, lsl #3
L0497  ldr      x22, [x8, #0x20]
L0498  mov      x0, x21
L0499  mov      x1, x22
L0500  bl       SkillRepeatMgr::CheckElementCondition
L0501  tbz      w0, #0, L0511
L0502  ldr      x0, [x25]
L0503  bl       ext_00004
L0504  mov      x1, x22
L0505  mov      x23, x0
L0506  bl       SkillRepeatTransferBuffHandle::.ctor
L0507  cbz      x19, L0585
L0508  mov      x0, x19
L0509  mov      x1, x23
L0510  bl       SkillRepeatPlayData::AddElementHandle
L0511  ldr      x8, [x20, #0xa0]
L0512  add      x24, x24, #1
L0513  cbnz     x8, L0491
L0514  b        L0585
L0515  ldr      x8, [x20, #0x50]
L0516  cbz      x8, L0545
L0517  adrp     x25, ext_00332
L0518  ldr      x25, [x25, #0x550]
L0519  mov      x24, xzr
L0520  ldr      w9, [x8, #0x18]
L0521  cmp      x24, w9, sxtw
L0522  b.ge     L0545
L0523  cmp      x24, x9
L0524  b.hs     L0586
L0525  add      x8, x8, x24, lsl #3
L0526  ldr      x22, [x8, #0x20]
L0527  mov      x0, x21
L0528  mov      x1, x22
L0529  bl       SkillRepeatMgr::CheckElementCondition
L0530  tbz      w0, #0, L0541
L0531  ldr      x0, [x25]
L0532  bl       ext_00004
L0533  mov      x1, x22
L0534  mov      x2, xzr
L0535  mov      x23, x0
L0536  bl       SkillRepeatShakeCameraHandle::.ctor
L0537  cbz      x19, L0585
L0538  mov      x0, x19
L0539  mov      x1, x23
L0540  bl       SkillRepeatPlayData::AddElementHandle
L0541  ldr      x8, [x20, #0x50]
L0542  add      x24, x24, #1
L0543  cbnz     x8, L0520
L0544  b        L0585
L0545  ldr      x8, [x20, #0xb0]
L0546  cbz      x8, L0575
L0547  adrp     x25, ext_00332
L0548  ldr      x25, [x25, #0x528]
L0549  mov      x24, xzr
L0550  ldr      w9, [x8, #0x18]
L0551  cmp      x24, w9, sxtw
L0552  b.ge     L0575
L0553  cmp      x24, x9
L0554  b.hs     L0586
L0555  add      x8, x8, x24, lsl #3
L0556  ldr      x22, [x8, #0x20]
L0557  mov      x0, x21
L0558  mov      x1, x22
L0559  bl       SkillRepeatMgr::CheckElementCondition
L0560  tbz      w0, #0, L0571
L0561  ldr      x0, [x25]
L0562  bl       ext_00004
L0563  mov      x1, x22
L0564  mov      x2, xzr
L0565  mov      x23, x0
L0566  bl       SkillRepeatFocusLaserHandle::.ctor
L0567  cbz      x19, L0585
L0568  mov      x0, x19
L0569  mov      x1, x23
L0570  bl       SkillRepeatPlayData::AddElementHandle
L0571  ldr      x8, [x20, #0xb0]
L0572  add      x24, x24, #1
L0573  cbnz     x8, L0550
L0574  b        L0585
L0575  ldr      x8, [x21, #0x18]
L0576  cbz      x8, L0585
L0577  cbz      x19, L0585
L0578  ldr      w1, [x8, #0x1f8]
L0579  mov      x0, x19
L0580  ldp      x19, x30, [sp, #0x30]
L0581  ldp      x21, x20, [sp, #0x20]
L0582  ldp      x23, x22, [sp, #0x10]
L0583  ldp      x25, x24, [sp], #0x40
L0584  b        SkillRepeatPlayData::ApplySubSkillChangeBullet
L0585  bl       ext_00011
L0586  bl       ext_00012

; 100265  SkillRepeatMgr::SendDestroyVisualEvent()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  ldrb     w8, [x0, #0x28]
L0004  cbz      w8, L0023
L0005  ldr      x8, [x0, #0x20]
L0006  mov      x19, x0
L0007  strb     wzr, [x0, #0x28]
L0008  cbz      x8, L0124
L0009  ldr      x8, [x8, #0x48]
L0010  cbz      x8, L0015
L0011  ldr      x0, [x8, #0x40]
L0012  ldr      x1, [x8, #0x28]
L0013  ldr      x9, [x8, #0x18]
L0014  blr      x9
L0015  ldr      x8, [x19, #0x20]
L0016  cbz      x8, L0124
L0017  movi     v0.2d, #0000000000000000
L0018  str      xzr, [x8, #0x80]
L0019  stp      q0, q0, [x8, #0x60]
L0020  stp      q0, q0, [x8, #0x40]
L0021  stp      q0, q0, [x8, #0x20]
L0022  str      q0, [x8, #0x10]
L0023  ldp      x19, x30, [sp, #0x20]
L0024  ldp      x21, x20, [sp, #0x10]
L0025  ldp      x23, x22, [sp], #0x30
L0026  ret
L0027  cmp      w1, #1
L0028  mov      x20, x0
L0029  b.ne     L0139
L0030  mov      x0, x20
L0031  bl       ext_00129
L0032  mov      x20, x0
L0033  adrp     x0, ext_00018
L0034  ldr      x0, [x0, #0xe00]
L0035  bl       ext_00025
L0036  ldr      x8, [x20]
L0037  ldr      x1, [x8]
L0038  bl       ext_00261
L0039  tbz      w0, #0, L0125
L0040  ldr      x20, [x20]
L0041  bl       ext_00130
L0042  cbz      x20, L0124
L0043  ldr      x8, [x20]
L0044  mov      x0, x20
L0045  ldp      x9, x1, [x8, #0x168]
L0046  blr      x9
L0047  adrp     x21, ext_00000
L0048  ldrb     w8, [x21, #0x6ec]
L0049  mov      x20, x0
L0050  cbnz     w8, L0056
L0051  adrp     x0, ext_00001
L0052  ldr      x0, [x0, #0xa00]
L0053  bl       ext_00002
L0054  mov      w8, #1
L0055  strb     w8, [x21, #0x6ec]
L0056  adrp     x8, ext_00001
L0057  ldr      x8, [x8, #0xa00]
L0058  ldr      x8, [x8]
L0059  ldr      x8, [x8, #0xb8]
L0060  ldr      x21, [x8]
L0061  cbz      x21, L0124
L0062  adrp     x0, ext_00001
L0063  ldr      x0, [x0, #0x9d0]
L0064  bl       ext_00025
L0065  mov      x23, x0
L0066  adrp     x0, ext_00332
L0067  ldr      x0, [x0, #0x4c8]
L0068  bl       ext_00025
L0069  ldr      x8, [x21]
L0070  mov      x22, x0
L0071  ldrh     w9, [x8, #0x12e]
L0072  cbz      x9, L0081
L0073  ldr      x10, [x8, #0xb0]
L0074  add      x10, x10, #8
L0075  ldur     x11, [x10, #-8]
L0076  cmp      x11, x23
L0077  b.eq     L0086
L0078  subs     x9, x9, #1
L0079  add      x10, x10, #0x10
L0080  b.ne     L0075
L0081  mov      w2, #5
L0082  mov      x0, x21
L0083  mov      x1, x23
L0084  bl       ext_00042
L0085  b        L0090
L0086  ldr      w9, [x10]
L0087  add      w9, w9, #5
L0088  add      x8, x8, w9, sxtw #4
L0089  add      x0, x8, #0x138
L0090  ldp      x8, x3, [x0]
L0091  mov      x0, x21
L0092  mov      x1, x22
L0093  mov      x2, x20
L0094  blr      x8
L0095  adrp     x0, ext_00018
L0096  ldr      x0, [x0, #0xb58]
L0097  bl       ext_00025
L0098  mov      w1, #1
L0099  bl       ext_00007
L0100  cbz      x0, L0124
L0101  mov      x21, x0
L0102  cbz      x20, L0108
L0103  ldr      x8, [x21]
L0104  mov      x0, x20
L0105  ldr      x1, [x8, #0x40]
L0106  bl       ext_00019
L0107  cbz      x0, L0134
L0108  ldr      w8, [x21, #0x18]
L0109  cbz      w8, L0133
L0110  str      x20, [x21, #0x20]
L0111  adrp     x0, ext_00023
L0112  ldr      x0, [x0, #0x498]
L0113  bl       ext_00025
L0114  ldr      w8, [x0, #0xe0]
L0115  cbnz     w8, L0117
L0116  bl       ext_00016
L0117  adrp     x0, ext_00332
L0118  ldr      x0, [x0, #0x4d0]
L0119  bl       ext_00025
L0120  mov      x1, x21
L0121  mov      x2, xzr
L0122  bl       ext_00262
L0123  b        L0015
L0124  bl       ext_00011
L0125  mov      w0, #8
L0126  bl       ext_00263
L0127  ldr      x8, [x20]
L0128  str      x8, [x0]
L0129  adrp     x1, ext_00174
L0130  add      x1, x1, #8
L0131  mov      x2, xzr
L0132  bl       ext_00264
L0133  bl       ext_00012
L0134  bl       ext_00020
L0135  mov      x1, xzr
L0136  bl       ext_00021
L0137  mov      x20, x0
L0138  bl       ext_00130
L0139  mov      x0, x20
L0140  bl       ext_00132
L0141  bl       ext_00133

; 100266  SkillRepeatMgr::OnTriggerMustProfoundMeaning(skillId, isMustProfoundMeaning)
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldrb     w8, [x0, #0x29]
L0002  cbz      w8, L0005
L0003  ldp      x19, x30, [sp], #0x10
L0004  ret
L0005  mov      w19, w2
L0006  bl       SkillRepeatMgr::FindRepeatPlayData
L0007  cbz      x0, L0003
L0008  and      w1, w19, #1
L0009  ldp      x19, x30, [sp], #0x10
L0010  b        SkillRepeatPlayData::OnTriggerMustProfoundMeaning

; 100267  SkillRepeatMgr::TriggerSkillStartEvent(ownActor, playData)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldrb     w8, [x0, #0x29]
L0003  cbz      w8, L0007
L0004  ldp      x19, x30, [sp, #0x10]
L0005  ldr      x20, [sp], #0x20
L0006  ret
L0007  mov      x19, x2
L0008  cbz      x2, L0018
L0009  mov      x20, x1
L0010  ldr      w1, [x19, #0x14]
L0011  bl       SkillRepeatMgr::FindRepeatPlayData
L0012  cbz      x0, L0004
L0013  mov      x2, x19
L0014  ldp      x19, x30, [sp, #0x10]
L0015  mov      x1, x20
L0016  ldr      x20, [sp], #0x20
L0017  b        SkillRepeatPlayData::TriggerSkillStartEvent
L0018  bl       ext_00011

; 100268  SkillRepeatMgr::.cctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00336
L0004  adrp     x22, ext_00332
L0005  adrp     x19, ext_00332
L0006  adrp     x20, ext_00191
L0007  ldrb     w8, [x21, #0x77]
L0008  ldr      x22, [x22, #0x5a8]
L0009  ldr      x19, [x19, #0x5b0]
L0010  ldr      x20, [x20, #0xba8]
L0011  tbnz     w8, #0, L0023
L0012  adrp     x0, ext_00332
L0013  ldr      x0, [x0, #0x5b0]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00332
L0016  ldr      x0, [x0, #0x5a8]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00191
L0019  ldr      x0, [x0, #0xba8]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x21, #0x77]
L0023  ldr      x0, [x22]
L0024  bl       ext_00004
L0025  ldr      x1, [x19]
L0026  mov      x19, x0
L0027  bl       ext_00055
L0028  ldr      x8, [x20]
L0029  ldr      x8, [x8, #0xb8]
L0030  str      x19, [x8]
L0031  ldp      x19, x30, [sp, #0x20]
L0032  ldp      x21, x20, [sp, #0x10]
L0033  ldr      x22, [sp], #0x30
L0034  ret
