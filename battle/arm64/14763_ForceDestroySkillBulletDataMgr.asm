; 99548  ForceDestroySkillBulletDataMgr::CheckDataExist(actorId, skillId)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x23, ext_00137
L0005  ldrb     w8, [x22, #0xed8]
L0006  ldr      x23, [x23, #0x480]
L0007  mov      w20, w2
L0008  mov      w21, w1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x8f0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00137
L0015  ldr      x0, [x0, #0x480]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x22, #0xed8]
L0019  ldr      x0, [x23]
L0020  ldr      w8, [x0, #0xe0]
L0021  cbnz     w8, L0023
L0022  bl       ext_00016
L0023  mov      w0, w21
L0024  mov      w1, w20
L0025  mov      x2, xzr
L0026  bl       ResBinUtil::Make64Key
L0027  ldr      x8, [x19, #0x10]
L0028  cbz      x8, L0038
L0029  adrp     x9, ext_00241
L0030  ldr      x9, [x9, #0x8f0]
L0031  ldp      x19, x30, [sp, #0x20]
L0032  ldp      x21, x20, [sp, #0x10]
L0033  mov      x1, x0
L0034  ldr      x2, [x9]
L0035  mov      x0, x8
L0036  ldp      x23, x22, [sp], #0x30
L0037  b        ext_00298
L0038  bl       ext_00011

; 99549  ForceDestroySkillBulletDataMgr::HasData()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xed9]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00241
L0007  ldr      x0, [x0, #0x8f8]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xed9]
L0011  ldr      x8, [x19, #0x18]
L0012  cbz      x8, L0019
L0013  ldr      w8, [x8, #0x18]
L0014  ldp      x19, x30, [sp, #0x10]
L0015  cmp      w8, #0
L0016  cset     w0, gt
L0017  ldr      x20, [sp], #0x20
L0018  ret
L0019  bl       ext_00011

; 99550  ForceDestroySkillBulletDataMgr::SetDataStateToClear(actorId, skillId)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  adrp     x22, ext_00137
L0006  ldrb     w8, [x23, #0xeda]
L0007  ldr      x22, [x22, #0x480]
L0008  mov      w20, w2
L0009  mov      w21, w1
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0020
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0x900]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00137
L0016  ldr      x0, [x0, #0x480]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x23, #0xeda]
L0020  ldr      x0, [x22]
L0021  str      xzr, [sp, #8]
L0022  ldr      w8, [x0, #0xe0]
L0023  cbnz     w8, L0025
L0024  bl       ext_00016
L0025  mov      w0, w21
L0026  mov      w1, w20
L0027  mov      x2, xzr
L0028  bl       ResBinUtil::Make64Key
L0029  ldr      x8, [x19, #0x10]
L0030  cbz      x8, L0049
L0031  adrp     x9, ext_00241
L0032  ldr      x9, [x9, #0x900]
L0033  mov      x1, x0
L0034  add      x2, sp, #8
L0035  mov      x0, x8
L0036  ldr      x3, [x9]
L0037  bl       ext_00299
L0038  tbz      w0, #0, L0044
L0039  ldr      x8, [sp, #8]
L0040  cbz      x8, L0049
L0041  mov      w9, #1
L0042  strb     w9, [x8, #0x18]
L0043  strb     w9, [x19, #0x20]
L0044  ldp      x19, x30, [sp, #0x30]
L0045  ldp      x21, x20, [sp, #0x20]
L0046  ldp      x23, x22, [sp, #0x10]
L0047  add      sp, sp, #0x40
L0048  ret
L0049  bl       ext_00011

; 99551  ForceDestroySkillBulletDataMgr::ClearNeedClearData()
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xedb]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0026
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0x908]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0x910]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00241
L0016  ldr      x0, [x0, #0x8f8]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00241
L0019  ldr      x0, [x0, #0x918]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00137
L0022  ldr      x0, [x0, #0x480]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x20, #0xedb]
L0026  ldrb     w8, [x19, #0x20]
L0027  cbz      w8, L0078
L0028  ldr      x0, [x19, #0x18]
L0029  cbz      x0, L0084
L0030  ldr      w8, [x0, #0x18]
L0031  cbz      w8, L0078
L0032  cmp      w8, #1
L0033  strb     wzr, [x19, #0x20]
L0034  b.lt     L0078
L0035  adrp     x23, ext_00241
L0036  adrp     x24, ext_00137
L0037  adrp     x25, ext_00241
L0038  adrp     x26, ext_00241
L0039  ldr      x23, [x23, #0x918]
L0040  ldr      x24, [x24, #0x480]
L0041  ldr      x25, [x25, #0x908]
L0042  ldr      x26, [x26, #0x910]
L0043  mov      w20, wzr
L0044  ldr      x2, [x23]
L0045  mov      w1, w20
L0046  bl       ext_00039
L0047  cbz      x0, L0084
L0048  ldrb     w8, [x0, #0x18]
L0049  cbz      w8, L0072
L0050  ldr      x8, [x24]
L0051  ldp      w22, w21, [x0, #0x10]
L0052  ldr      w9, [x8, #0xe0]
L0053  cbnz     w9, L0056
L0054  mov      x0, x8
L0055  bl       ext_00016
L0056  mov      w0, w22
L0057  mov      w1, w21
L0058  mov      x2, xzr
L0059  bl       ResBinUtil::Make64Key
L0060  ldr      x8, [x19, #0x10]
L0061  cbz      x8, L0084
L0062  ldr      x2, [x25]
L0063  mov      x1, x0
L0064  mov      x0, x8
L0065  bl       ext_00300
L0066  ldr      x0, [x19, #0x18]
L0067  cbz      x0, L0084
L0068  ldr      x2, [x26]
L0069  mov      w1, w20
L0070  bl       ext_00086
L0071  sub      w20, w20, #1
L0072  ldr      x0, [x19, #0x18]
L0073  cbz      x0, L0084
L0074  ldr      w8, [x0, #0x18]
L0075  add      w20, w20, #1
L0076  cmp      w20, w8
L0077  b.lt     L0044
L0078  ldp      x19, x30, [sp, #0x40]
L0079  ldp      x21, x20, [sp, #0x30]
L0080  ldp      x23, x22, [sp, #0x20]
L0081  ldp      x25, x24, [sp, #0x10]
L0082  ldr      x26, [sp], #0x50
L0083  ret
L0084  bl       ext_00011

; 99552  ForceDestroySkillBulletDataMgr::RemoveData(actorId, skillId)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  adrp     x22, ext_00137
L0006  ldrb     w8, [x23, #0xedc]
L0007  ldr      x22, [x22, #0x480]
L0008  mov      w20, w2
L0009  mov      w21, w1
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0026
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0x908]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00241
L0016  ldr      x0, [x0, #0x900]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00241
L0019  ldr      x0, [x0, #0x920]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00137
L0022  ldr      x0, [x0, #0x480]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x23, #0xedc]
L0026  ldr      x0, [x22]
L0027  str      xzr, [sp, #8]
L0028  ldr      w8, [x0, #0xe0]
L0029  cbnz     w8, L0031
L0030  bl       ext_00016
L0031  mov      w0, w21
L0032  mov      w1, w20
L0033  mov      x2, xzr
L0034  bl       ResBinUtil::Make64Key
L0035  ldr      x8, [x19, #0x10]
L0036  cbz      x8, L0065
L0037  adrp     x9, ext_00241
L0038  ldr      x9, [x9, #0x900]
L0039  mov      x20, x0
L0040  add      x2, sp, #8
L0041  mov      x0, x8
L0042  ldr      x3, [x9]
L0043  mov      x1, x20
L0044  bl       ext_00299
L0045  tbz      w0, #0, L0060
L0046  ldr      x0, [x19, #0x18]
L0047  cbz      x0, L0065
L0048  adrp     x8, ext_00241
L0049  ldr      x8, [x8, #0x920]
L0050  ldr      x1, [sp, #8]
L0051  ldr      x2, [x8]
L0052  bl       ext_00115
L0053  ldr      x0, [x19, #0x10]
L0054  cbz      x0, L0065
L0055  adrp     x8, ext_00241
L0056  ldr      x8, [x8, #0x908]
L0057  mov      x1, x20
L0058  ldr      x2, [x8]
L0059  bl       ext_00300
L0060  ldp      x19, x30, [sp, #0x30]
L0061  ldp      x21, x20, [sp, #0x20]
L0062  ldp      x23, x22, [sp, #0x10]
L0063  add      sp, sp, #0x40
L0064  ret
L0065  bl       ext_00011

; 99553  ForceDestroySkillBulletDataMgr::Destroy()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xedd]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00241
L0007  ldr      x0, [x0, #0x928]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0x930]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xedd]
L0014  ldr      x0, [x19, #0x10]
L0015  cbz      x0, L0035
L0016  adrp     x8, ext_00241
L0017  ldr      x8, [x8, #0x928]
L0018  ldr      x1, [x8]
L0019  bl       ext_00301
L0020  ldr      x8, [x19, #0x18]
L0021  cbz      x8, L0035
L0022  ldp      w2, w9, [x8, #0x18]
L0023  add      w9, w9, #1
L0024  cmp      w2, #1
L0025  stp      wzr, w9, [x8, #0x18]
L0026  b.lt     L0031
L0027  ldr      x0, [x8, #0x10]
L0028  mov      w1, wzr
L0029  mov      x3, xzr
L0030  bl       ext_00059
L0031  strb     wzr, [x19, #0x20]
L0032  ldp      x19, x30, [sp, #0x10]
L0033  ldr      x20, [sp], #0x20
L0034  ret
L0035  bl       ext_00011

; 99554  ForceDestroySkillBulletDataMgr::.ctor()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  adrp     x24, ext_00241
L0006  adrp     x20, ext_00241
L0007  adrp     x22, ext_00241
L0008  adrp     x21, ext_00241
L0009  ldrb     w8, [x23, #0xede]
L0010  ldr      x24, [x24, #0x938]
L0011  ldr      x20, [x20, #0x940]
L0012  ldr      x22, [x22, #0x948]
L0013  ldr      x21, [x21, #0x950]
L0014  mov      x19, x0
L0015  tbnz     w8, #0, L0030
L0016  adrp     x0, ext_00241
L0017  ldr      x0, [x0, #0x940]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00241
L0020  ldr      x0, [x0, #0x938]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00241
L0023  ldr      x0, [x0, #0x950]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00241
L0026  ldr      x0, [x0, #0x948]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x23, #0xede]
L0030  ldr      x0, [x24]
L0031  bl       ext_00004
L0032  ldr      x1, [x20]
L0033  mov      x20, x0
L0034  bl       ext_00302
L0035  str      x20, [x19, #0x10]
L0036  ldr      x0, [x22]
L0037  bl       ext_00004
L0038  ldr      x1, [x21]
L0039  mov      x20, x0
L0040  bl       ext_00055
L0041  str      x20, [x19, #0x18]
L0042  mov      x0, x19
L0043  ldp      x19, x30, [sp, #0x30]
L0044  ldp      x21, x20, [sp, #0x20]
L0045  ldp      x23, x22, [sp, #0x10]
L0046  mov      x1, xzr
L0047  ldr      x24, [sp], #0x40
L0048  b        ext_00015
