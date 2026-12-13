; 100000  SkillShootPointHandle::.ctor(elemData)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00332
L0005  ldrb     w8, [x21, #0xfe3]
L0006  ldr      x22, [x22, #0xa0]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00332
L0011  ldr      x0, [x0, #0xa0]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0xfe3]
L0015  ldr      x2, [x22]
L0016  mov      x0, x20
L0017  mov      x1, x19
L0018  ldp      x19, x30, [sp, #0x20]
L0019  ldp      x21, x20, [sp, #0x10]
L0020  ldr      x22, [sp], #0x30
L0021  b        ext_00329

; 100001  SkillShootPointHandle::OnInit()
L0000  str      xzr, [x0, #0x48]
L0001  str      wzr, [x0, #0x50]
L0002  ret

; 100002  SkillShootPointHandle::CreateBaseParam()
L0000  sub      sp, sp, #0x50
L0001  stp      x19, x30, [sp, #0x40]
L0002  ldr      x1, [x0, #0x18]
L0003  cbz      x1, L0028
L0004  ldr      x9, [x1, #0x10]
L0005  cbz      x9, L0028
L0006  mov      x19, x8
L0007  ldr      x8, [x0, #0x38]
L0008  cbz      x8, L0028
L0009  ldr      x9, [x9, #0x70]
L0010  cbz      x9, L0028
L0011  ldr      w2, [x0, #0x20]
L0012  ldp      x3, x4, [x0, #0x28]
L0013  ldr      w5, [x8, #0x10]
L0014  add      x8, sp, #8
L0015  mov      x0, x9
L0016  mov      x6, xzr
L0017  bl       BulletMgr::CreateBaseParam
L0018  ldr      x8, [sp, #0x38]
L0019  ldur     q0, [sp, #0x28]
L0020  ldur     q1, [sp, #8]
L0021  ldur     q2, [sp, #0x18]
L0022  str      x8, [x19, #0x30]
L0023  str      q1, [x19]
L0024  stp      q2, q0, [x19, #0x10]
L0025  ldp      x19, x30, [sp, #0x40]
L0026  add      sp, sp, #0x50
L0027  ret
L0028  bl       ext_00011

; 100003  SkillShootPointHandle::OnStart(playData, eventType)
L0000  sub      sp, sp, #0x100
L0001  str      x24, [sp, #0xc0]
L0002  stp      x23, x22, [sp, #0xd0]
L0003  stp      x21, x20, [sp, #0xe0]
L0004  stp      x19, x30, [sp, #0xf0]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xfe4]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0x860]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00332
L0016  ldr      x0, [x0, #0xa8]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x20, #0xfe4]
L0020  movi     v0.2d, #0000000000000000
L0021  str      xzr, [sp, #0xb0]
L0022  strb     wzr, [sp, #0xcc]
L0023  stp      q0, q0, [sp, #0x90]
L0024  str      q0, [sp, #0x80]
L0025  strb     wzr, [sp, #0xc8]
L0026  ldr      x23, [x19, #0x40]
L0027  add      x8, sp, #0x80
L0028  mov      x0, x19
L0029  bl       SkillShootPointHandle::CreateBaseParam
L0030  ldr      x8, [x19, #0x40]
L0031  cbz      x8, L0105
L0032  ldr      x8, [x8, #0x60]
L0033  cbz      x8, L0105
L0034  ldr      w8, [x8, #0x10]
L0035  cmp      w8, #5
L0036  b.ne     L0053
L0037  adrp     x8, ext_00184
L0038  ldr      x8, [x8, #0x860]
L0039  ldr      x20, [x19, #0x18]
L0040  ldr      w21, [x19, #0x20]
L0041  ldr      x0, [x8]
L0042  ldr      w8, [x0, #0xe0]
L0043  cbnz     w8, L0045
L0044  bl       ext_00016
L0045  add      x2, sp, #0xcc
L0046  add      x3, sp, #0xc8
L0047  mov      x0, x20
L0048  mov      w1, w21
L0049  mov      x4, xzr
L0050  bl       EntitySelectTargetHelper::FindTarget
L0051  mov      x20, x0
L0052  b        L0054
L0053  mov      x20, xzr
L0054  ldr      x8, [x19, #0x18]
L0055  cbz      x8, L0105
L0056  ldr      x8, [x8, #0x10]
L0057  cbz      x8, L0105
L0058  adrp     x24, ext_00001
L0059  ldr      x24, [x24, #0x698]
L0060  ldr      x21, [x8, #0x70]
L0061  ldp      q0, q2, [sp, #0x80]
L0062  ldr      q1, [sp, #0xa0]
L0063  ldr      x8, [sp, #0xb0]
L0064  ldr      x0, [x24]
L0065  stp      q0, q2, [sp, #0x40]
L0066  str      q1, [sp, #0x60]
L0067  str      x8, [sp, #0x70]
L0068  ldr      w8, [x0, #0xe0]
L0069  ldr      x22, [x19, #0x40]
L0070  cbnz     w8, L0072
L0071  bl       ext_00016
L0072  cbz      x21, L0105
L0073  ldr      x8, [x24]
L0074  ldp      q0, q2, [sp, #0x40]
L0075  ldr      q1, [sp, #0x60]
L0076  ldr      x9, [sp, #0x70]
L0077  ldr      x8, [x8, #0xb8]
L0078  mov      x1, sp
L0079  mov      x0, x21
L0080  mov      x2, x22
L0081  ldr      x5, [x8, #0x18]
L0082  mov      x3, x20
L0083  mov      x4, xzr
L0084  mov      w6, wzr
L0085  mov      x7, xzr
L0086  stp      q0, q2, [sp]
L0087  str      q1, [sp, #0x20]
L0088  str      x9, [sp, #0x30]
L0089  bl       BulletMgr::CreateShootPointBullet
L0090  cbz      x0, L0099
L0091  cbz      x23, L0105
L0092  ldr      x8, [x23, #0x68]
L0093  cbz      x8, L0105
L0094  ldr      w8, [x8, #0x10]
L0095  cbnz     w8, L0099
L0096  str      x0, [x19, #0x48]
L0097  ldr      w8, [x0, #0x198]
L0098  str      w8, [x19, #0x50]
L0099  ldp      x19, x30, [sp, #0xf0]
L0100  ldp      x21, x20, [sp, #0xe0]
L0101  ldp      x23, x22, [sp, #0xd0]
L0102  ldr      x24, [sp, #0xc0]
L0103  add      sp, sp, #0x100
L0104  ret
L0105  bl       ext_00011

; 100004  SkillShootPointHandle::OnStop()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x1, [x0, #0x48]
L0002  cbz      x1, L0014
L0003  ldr      x8, [x0, #0x18]
L0004  mov      x19, x0
L0005  cbz      x8, L0016
L0006  ldr      x8, [x8, #0x10]
L0007  cbz      x8, L0016
L0008  ldr      x0, [x8, #0x70]
L0009  cbz      x0, L0016
L0010  ldr      w2, [x19, #0x50]
L0011  mov      x3, xzr
L0012  bl       BulletMgr::DestroyBindShootPointBullet
L0013  str      xzr, [x19, #0x48]
L0014  ldp      x19, x30, [sp], #0x10
L0015  ret
L0016  bl       ext_00011

; 100005  SkillShootPointHandle::OnDestroy()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x1, [x0, #0x48]
L0002  cbz      x1, L0014
L0003  ldr      x8, [x0, #0x18]
L0004  mov      x19, x0
L0005  cbz      x8, L0016
L0006  ldr      x8, [x8, #0x10]
L0007  cbz      x8, L0016
L0008  ldr      x0, [x8, #0x70]
L0009  cbz      x0, L0016
L0010  ldr      w2, [x19, #0x50]
L0011  mov      x3, xzr
L0012  bl       BulletMgr::DestroyBindShootPointBullet
L0013  str      xzr, [x19, #0x48]
L0014  ldp      x19, x30, [sp], #0x10
L0015  ret
L0016  bl       ext_00011
