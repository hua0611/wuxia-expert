; 99522  Bullet::InitFromPool()
L0000  sub      sp, sp, #0x30
L0001  str      x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xecb]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xec8]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0xecb]
L0015  ldr      x8, [x19, #0xb8]
L0016  strb     wzr, [x19, #0x48]
L0017  cbz      x8, L0086
L0018  ldp      w2, w9, [x8, #0x18]
L0019  add      w9, w9, #1
L0020  cmp      w2, #1
L0021  stp      wzr, w9, [x8, #0x18]
L0022  b.lt     L0027
L0023  ldr      x0, [x8, #0x10]
L0024  mov      w1, wzr
L0025  mov      x3, xzr
L0026  bl       ext_00059
L0027  ldr      x8, [x19, #0x90]
L0028  strb     wzr, [x19, #0x7c]
L0029  str      xzr, [x19, #0x80]
L0030  stur     xzr, [x19, #0x54]
L0031  stur     xzr, [x19, #0x4c]
L0032  stp      xzr, xzr, [x19, #0x68]
L0033  cbz      x8, L0086
L0034  adrp     x20, ext_00001
L0035  ldr      x20, [x20, #0x698]
L0036  str      xzr, [x8, #0x10]
L0037  ldr      x0, [x20]
L0038  ldr      w8, [x0, #0xe0]
L0039  cbnz     w8, L0042
L0040  bl       ext_00016
L0041  ldr      x0, [x20]
L0042  ldr      x8, [x0, #0xb8]
L0043  mov      w0, wzr
L0044  mov      x1, xzr
L0045  ldr      x8, [x8, #0x30]
L0046  str      x8, [x19, #0xa0]
L0047  bl       FP::op_Implicit
L0048  str      x0, [x19, #0xa8]
L0049  mov      w8, #3
L0050  mov      x0, sp
L0051  mov      w1, wzr
L0052  mov      w2, wzr
L0053  mov      x3, xzr
L0054  strb     wzr, [x19, #0xb0]
L0055  str      xzr, [x19, #0x40]
L0056  str      w8, [x19, #0xc0]
L0057  str      wzr, [sp, #8]
L0058  str      xzr, [sp]
L0059  bl       ActorEntitySideFilter::.ctor
L0060  ldr      w8, [sp, #8]
L0061  ldr      x9, [sp]
L0062  ldr      x10, [x19, #0xc8]
L0063  str      wzr, [x19, #0x78]
L0064  str      w8, [x19, #0x64]
L0065  stur     x9, [x19, #0x5c]
L0066  str      xzr, [x19, #0x88]
L0067  cbz      x10, L0071
L0068  mov      x0, x19
L0069  bl       Bullet::AbortDelayDestroy
L0070  str      xzr, [x19, #0xc8]
L0071  ldr      x8, [x19, #0x98]
L0072  cbz      x8, L0086
L0073  ldp      w2, w9, [x8, #0x18]
L0074  add      w9, w9, #1
L0075  cmp      w2, #1
L0076  stp      wzr, w9, [x8, #0x18]
L0077  b.lt     L0082
L0078  ldr      x0, [x8, #0x10]
L0079  mov      w1, wzr
L0080  mov      x3, xzr
L0081  bl       ext_00059
L0082  ldp      x19, x30, [sp, #0x20]
L0083  ldr      x20, [sp, #0x10]
L0084  add      sp, sp, #0x30
L0085  ret
L0086  bl       ext_00011

; 99523  Bullet::Destroy()
L0000  sub      sp, sp, #0x30
L0001  str      x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xecc]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xec8]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0xecc]
L0015  ldr      x8, [x19]
L0016  mov      x0, x19
L0017  ldp      x9, x1, [x8, #0x1e8]
L0018  blr      x9
L0019  ldr      x0, [x19, #0x80]
L0020  mov      w8, #1
L0021  strb     w8, [x19, #0x48]
L0022  cbz      x0, L0027
L0023  ldrb     w8, [x19, #0x7c]
L0024  cbz      w8, L0027
L0025  mov      x1, xzr
L0026  bl       SkillRepeatMgr::DecBulletCnt
L0027  mov      x0, x19
L0028  mov      x1, xzr
L0029  bl       Entity::ClearWhenInPool
L0030  ldr      x8, [x19, #0xb8]
L0031  str      xzr, [x19, #0x40]
L0032  cbz      x8, L0097
L0033  ldp      w2, w9, [x8, #0x18]
L0034  add      w9, w9, #1
L0035  cmp      w2, #1
L0036  stp      wzr, w9, [x8, #0x18]
L0037  b.lt     L0042
L0038  ldr      x0, [x8, #0x10]
L0039  mov      w1, wzr
L0040  mov      x3, xzr
L0041  bl       ext_00059
L0042  mov      x0, sp
L0043  mov      w1, wzr
L0044  mov      w2, wzr
L0045  mov      x3, xzr
L0046  stur     xzr, [x19, #0x54]
L0047  stur     xzr, [x19, #0x4c]
L0048  str      wzr, [sp, #8]
L0049  str      xzr, [sp]
L0050  bl       ActorEntitySideFilter::.ctor
L0051  ldr      x9, [sp]
L0052  ldr      w10, [sp, #8]
L0053  ldr      x8, [x19, #0x90]
L0054  str      xzr, [x19, #0x88]
L0055  stp      xzr, xzr, [x19, #0x68]
L0056  str      w10, [x19, #0x64]
L0057  stur     x9, [x19, #0x5c]
L0058  stur     xzr, [x19, #0x75]
L0059  cbz      x8, L0097
L0060  adrp     x20, ext_00001
L0061  ldr      x20, [x20, #0x698]
L0062  str      xzr, [x8, #0x10]
L0063  ldr      x0, [x20]
L0064  ldr      w8, [x0, #0xe0]
L0065  cbnz     w8, L0068
L0066  bl       ext_00016
L0067  ldr      x0, [x20]
L0068  ldr      x8, [x0, #0xb8]
L0069  ldr      x9, [x19, #0xc8]
L0070  mov      w10, #3
L0071  ldr      x8, [x8, #0x30]
L0072  str      x8, [x19, #0xa0]
L0073  ldr      x8, [x0, #0xb8]
L0074  ldr      x8, [x8, #0x30]
L0075  strb     wzr, [x19, #0xb0]
L0076  str      w10, [x19, #0xc0]
L0077  str      x8, [x19, #0xa8]
L0078  cbz      x9, L0082
L0079  mov      x0, x19
L0080  bl       Bullet::AbortDelayDestroy
L0081  str      xzr, [x19, #0xc8]
L0082  ldr      x8, [x19, #0x98]
L0083  cbz      x8, L0097
L0084  ldp      w2, w9, [x8, #0x18]
L0085  add      w9, w9, #1
L0086  cmp      w2, #1
L0087  stp      wzr, w9, [x8, #0x18]
L0088  b.lt     L0093
L0089  ldr      x0, [x8, #0x10]
L0090  mov      w1, wzr
L0091  mov      x3, xzr
L0092  bl       ext_00059
L0093  ldp      x19, x30, [sp, #0x20]
L0094  ldr      x20, [sp, #0x10]
L0095  add      sp, sp, #0x30
L0096  ret
L0097  bl       ext_00011

; 99525  Bullet::get_TargetSide()
L0000  ldur     x8, [x0, #0x5c]
L0001  ldr      w1, [x0, #0x64]
L0002  mov      x0, x8
L0003  ret

; 99526  Bullet::get_ListInHitActor()
L0000  ldr      x0, [x0, #0xb8]
L0001  ret

; 99527  Bullet::BaseCreate(createParam)
L0000  sub      sp, sp, #0x60
L0001  stp      x21, x20, [sp, #0x40]
L0002  stp      x19, x30, [sp, #0x50]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xecd]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xecd]
L0013  ldr      x0, [x20, #8]
L0014  mov      x1, xzr
L0015  mov      x2, xzr
L0016  bl       ActorEntity::op_Equality
L0017  tbz      w0, #0, L0020
L0018  mov      w0, wzr
L0019  b        L0078
L0020  strb     wzr, [x19, #0x48]
L0021  ldr      x8, [x20]
L0022  adrp     x9, ext_00001
L0023  str      x8, [x19, #0x40]
L0024  ldr      x8, [x20, #0x18]
L0025  str      x8, [x19, #0x88]
L0026  ldr      x8, [x20, #8]
L0027  ldr      x9, [x9, #0x698]
L0028  stp      x8, xzr, [x19, #0x68]
L0029  ldr      x0, [x9]
L0030  ldr      w8, [x0, #0xe0]
L0031  cbnz     w8, L0033
L0032  bl       ext_00016
L0033  mov      w0, wzr
L0034  mov      x1, xzr
L0035  bl       FP::op_Implicit
L0036  ldr      x8, [x19, #0x90]
L0037  str      x0, [x19, #0xa8]
L0038  cbz      x8, L0082
L0039  ldr      w9, [x20, #0x10]
L0040  str      w9, [x8, #0x10]
L0041  ldr      x8, [x19, #0x68]
L0042  strb     wzr, [x19, #0xb0]
L0043  cbz      x8, L0082
L0044  ldr      x8, [x8, #0x228]
L0045  cbz      x8, L0082
L0046  ldr      x0, [x8, #0x38]
L0047  str      x0, [x19, #0x80]
L0048  cbz      x0, L0082
L0049  mov      x1, xzr
L0050  bl       SkillRepeatMgr::AddBulletCnt
L0051  ldr      x0, [x19, #0x68]
L0052  mov      w8, #1
L0053  strb     w8, [x19, #0x7c]
L0054  cbz      x0, L0082
L0055  mov      x1, xzr
L0056  bl       ActorEntity::get_ActorID
L0057  str      w0, [x19, #0x78]
L0058  ldr      w8, [x20, #0x10]
L0059  str      w8, [x19, #0x4c]
L0060  ldr      w8, [x20, #0x14]
L0061  str      w8, [x19, #0x50]
L0062  ldr      w8, [x20, #0x34]
L0063  str      w8, [x19, #0x54]
L0064  ldp      q1, q0, [x20, #0x10]
L0065  ldr      q2, [x20]
L0066  ldr      x8, [x20, #0x30]
L0067  stp      q1, q0, [sp, #0x10]
L0068  ldr      x9, [sp, #0x28]
L0069  str      x8, [sp, #0x30]
L0070  str      q2, [sp]
L0071  str      w8, [x19, #0x64]
L0072  stur     x9, [x19, #0x5c]
L0073  ldr      x8, [x20, #8]
L0074  cbz      x8, L0082
L0075  ldr      w8, [x8, #0x58]
L0076  mov      w0, #1
L0077  str      w8, [x19, #0x58]
L0078  ldp      x19, x30, [sp, #0x50]
L0079  ldp      x21, x20, [sp, #0x40]
L0080  add      sp, sp, #0x60
L0081  ret
L0082  bl       ext_00011

; 99528  Bullet::Update(nowTime, deltaTime)
L0000  mov      w0, wzr
L0001  ret

; 99529  Bullet::OnDestroy()
L0000  ret

; 99530  Bullet::OnDelayDestroyStart()
L0000  ret

; 99531  Bullet::SetDelayDestroyTime(time)
L0000  str      x1, [x0, #0xa8]
L0001  ret

; 99532  Bullet::GetCaster()
L0000  ldr      x0, [x0, #0x68]
L0001  ret

; 99533  Bullet::GetDelayDestroyTime()
L0000  ldr      x0, [x0, #0xa8]
L0001  ret

; 99534  Bullet::StartDelayDestroy(delayTime)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xece]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_00023
L0009  ldr      x0, [x0, #0xb28]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x888]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0x890]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xece]
L0019  ldr      x8, [x19, #0x10]
L0020  cbz      x8, L0050
L0021  adrp     x9, ext_00023
L0022  ldr      x9, [x9, #0xb28]
L0023  adrp     x22, ext_00241
L0024  ldr      x21, [x8, #0x58]
L0025  ldr      x0, [x9]
L0026  ldr      x22, [x22, #0x888]
L0027  bl       ext_00004
L0028  ldr      x2, [x22]
L0029  mov      x1, x19
L0030  mov      x3, xzr
L0031  mov      x22, x0
L0032  bl       ext_00024
L0033  cbz      x21, L0050
L0034  adrp     x8, ext_00241
L0035  ldr      x8, [x8, #0x890]
L0036  mov      x0, x21
L0037  mov      x2, x20
L0038  mov      x3, x22
L0039  ldr      x1, [x8]
L0040  mov      x4, xzr
L0041  bl       FTimerMgr::CreateOnceTimer
L0042  ldr      x8, [x19]
L0043  str      x0, [x19, #0xc8]
L0044  mov      x0, x19
L0045  ldp      x19, x30, [sp, #0x20]
L0046  ldp      x2, x1, [x8, #0x1f8]
L0047  ldp      x21, x20, [sp, #0x10]
L0048  ldr      x22, [sp], #0x30
L0049  br       x2
L0050  bl       ext_00011

; 99535  Bullet::AbortDelayDestroy()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0010
L0003  ldr      x8, [x8, #0x58]
L0004  cbz      x8, L0010
L0005  add      x1, x0, #0xc8
L0006  mov      x0, x8
L0007  mov      x2, xzr
L0008  ldr      x30, [sp], #0x10
L0009  b        FTimerMgr::DestroyTimer
L0010  bl       ext_00011

; 99536  Bullet::OnDelayDestroy()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0015
L0003  mov      x19, x0
L0004  ldr      x0, [x8, #0x58]
L0005  cbz      x0, L0015
L0006  add      x1, x19, #0xc8
L0007  mov      x2, xzr
L0008  bl       FTimerMgr::DestroyTimer
L0009  ldr      x0, [x19, #0x40]
L0010  str      xzr, [x19, #0xc8]
L0011  cbz      x0, L0015
L0012  mov      x1, x19
L0013  ldp      x19, x30, [sp], #0x10
L0014  b        BulletMgr::OnDelayDestroy
L0015  bl       ext_00011

; 99537  Bullet::UpdateNewHitActor(currActorList, newHitActorList)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x22, ext_00000
L0007  ldrb     w8, [x22, #0xecf]
L0008  mov      x19, x2
L0009  mov      x20, x1
L0010  mov      x21, x0
L0011  tbnz     w8, #0, L0026
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xf00]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xec8]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0xcb0]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0xcb8]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x22, #0xecf]
L0026  ldr      x8, [x19]
L0027  cbz      x8, L0132
L0028  ldp      w2, w9, [x8, #0x18]
L0029  add      w9, w9, #1
L0030  cmp      w2, #1
L0031  stp      wzr, w9, [x8, #0x18]
L0032  b.lt     L0037
L0033  ldr      x0, [x8, #0x10]
L0034  mov      w1, wzr
L0035  mov      x3, xzr
L0036  bl       ext_00059
L0037  cbz      x20, L0125
L0038  ldr      w25, [x20, #0x18]
L0039  cmp      w25, #1
L0040  b.lt     L0125
L0041  ldr      w26, [x21, #0xc0]
L0042  cmp      w26, #1
L0043  b.lt     L0125
L0044  ldr      x8, [x21, #0xb8]
L0045  cbz      x8, L0132
L0046  adrp     x28, ext_00001
L0047  adrp     x29, ext_00001
L0048  ldr      w27, [x8, #0x18]
L0049  ldr      x28, [x28, #0xcb8]
L0050  ldr      x29, [x29, #0xf00]
L0051  mov      w22, wzr
L0052  ldr      x2, [x28]
L0053  mov      x0, x20
L0054  mov      w1, w22
L0055  bl       ext_00039
L0056  cmp      w27, #1
L0057  mov      x23, x0
L0058  b.lt     L0072
L0059  mov      w24, wzr
L0060  ldr      x0, [x21, #0xb8]
L0061  cbz      x0, L0132
L0062  ldr      x2, [x28]
L0063  mov      w1, w24
L0064  bl       ext_00039
L0065  mov      x1, x23
L0066  mov      x2, xzr
L0067  bl       ActorEntity::op_Equality
L0068  tbnz     w0, #0, L0122
L0069  add      w24, w24, #1
L0070  cmp      w27, w24
L0071  b.ne     L0060
L0072  ldr      x0, [x19]
L0073  cbz      x0, L0132
L0074  ldr      w10, [x0, #0x1c]
L0075  ldr      x8, [x0, #0x10]
L0076  ldr      x9, [x29]
L0077  add      w10, w10, #1
L0078  str      w10, [x0, #0x1c]
L0079  cbz      x8, L0132
L0080  ldrsw    x10, [x0, #0x18]
L0081  ldr      w11, [x8, #0x18]
L0082  cmp      w10, w11
L0083  b.hs     L0089
L0084  add      w9, w10, #1
L0085  add      x8, x8, x10, lsl #3
L0086  str      w9, [x0, #0x18]
L0087  str      x23, [x8, #0x20]
L0088  b        L0094
L0089  ldr      x8, [x9, #0x20]
L0090  mov      x1, x23
L0091  ldr      x8, [x8, #0xc0]
L0092  ldr      x2, [x8, #0x70]
L0093  bl       ext_00075
L0094  ldr      x0, [x21, #0xb8]
L0095  cbz      x0, L0132
L0096  ldr      w10, [x0, #0x1c]
L0097  ldr      x8, [x0, #0x10]
L0098  ldr      x9, [x29]
L0099  add      w10, w10, #1
L0100  str      w10, [x0, #0x1c]
L0101  cbz      x8, L0132
L0102  ldrsw    x10, [x0, #0x18]
L0103  ldr      w11, [x8, #0x18]
L0104  cmp      w10, w11
L0105  b.hs     L0111
L0106  add      w9, w10, #1
L0107  add      x8, x8, x10, lsl #3
L0108  str      w9, [x0, #0x18]
L0109  str      x23, [x8, #0x20]
L0110  b        L0116
L0111  ldr      x8, [x9, #0x20]
L0112  mov      x1, x23
L0113  ldr      x8, [x8, #0xc0]
L0114  ldr      x2, [x8, #0x70]
L0115  bl       ext_00075
L0116  ldr      x8, [x19]
L0117  cbz      x8, L0132
L0118  ldr      w8, [x8, #0x18]
L0119  cmp      w8, w26
L0120  b.ge     L0125
L0121  add      w27, w27, #1
L0122  add      w22, w22, #1
L0123  cmp      w22, w25
L0124  b.ne     L0052
L0125  ldp      x29, x30, [sp, #0x50]
L0126  ldp      x20, x19, [sp, #0x40]
L0127  ldp      x22, x21, [sp, #0x30]
L0128  ldp      x24, x23, [sp, #0x20]
L0129  ldp      x26, x25, [sp, #0x10]
L0130  ldp      x28, x27, [sp], #0x60
L0131  ret
L0132  bl       ext_00011

; 99538  Bullet::CheckRaycastTarget(pos, forward, dist, targetActor)
L0000  sub      sp, sp, #0xb0
L0001  stp      x23, x22, [sp, #0x80]
L0002  stp      x21, x20, [sp, #0x90]
L0003  stp      x19, x30, [sp, #0xa0]
L0004  mov      x21, x2
L0005  mov      x22, x1
L0006  mov      x23, x0
L0007  mov      x0, x4
L0008  mov      x1, xzr
L0009  mov      x2, xzr
L0010  mov      x19, x4
L0011  mov      x20, x3
L0012  bl       ActorEntity::op_Equality
L0013  tbz      w0, #0, L0016
L0014  mov      w0, wzr
L0015  b        L0044
L0016  ldr      x8, [x23, #0x10]
L0017  cbz      x8, L0050
L0018  ldr      x8, [x8, #0x40]
L0019  cbz      x8, L0050
L0020  ldr      x9, [x22, #0x10]
L0021  ldr      q0, [x22]
L0022  ldr      x0, [x8, #0x40]
L0023  str      x9, [sp, #0x70]
L0024  str      q0, [sp, #0x60]
L0025  ldr      x8, [x21, #0x10]
L0026  ldr      q0, [x21]
L0027  str      x8, [sp, #0x50]
L0028  str      q0, [sp, #0x40]
L0029  cbz      x0, L0050
L0030  ldr      q0, [sp, #0x60]
L0031  ldr      x8, [sp, #0x70]
L0032  ldr      q1, [sp, #0x40]
L0033  ldr      x9, [sp, #0x50]
L0034  add      x1, sp, #0x20
L0035  mov      x2, sp
L0036  mov      x3, x20
L0037  mov      x4, x19
L0038  mov      x5, xzr
L0039  str      q0, [sp, #0x20]
L0040  str      x8, [sp, #0x30]
L0041  str      q1, [sp]
L0042  str      x9, [sp, #0x10]
L0043  bl       ActorPhysics::RaycastActor
L0044  ldp      x19, x30, [sp, #0xa0]
L0045  ldp      x21, x20, [sp, #0x90]
L0046  ldp      x23, x22, [sp, #0x80]
L0047  and      w0, w0, #1
L0048  add      sp, sp, #0xb0
L0049  ret
L0050  bl       ext_00011

; 99539  Bullet::CheckSphereCastTarget(pos, radius, forward, dist, targetActor)
L0000  sub      sp, sp, #0xc0
L0001  str      x24, [sp, #0x80]
L0002  stp      x23, x22, [sp, #0x90]
L0003  stp      x21, x20, [sp, #0xa0]
L0004  stp      x19, x30, [sp, #0xb0]
L0005  mov      x21, x2
L0006  mov      x23, x1
L0007  mov      x24, x0
L0008  mov      x0, x5
L0009  mov      x1, xzr
L0010  mov      x2, xzr
L0011  mov      x19, x5
L0012  mov      x20, x4
L0013  mov      x22, x3
L0014  bl       ActorEntity::op_Equality
L0015  tbz      w0, #0, L0018
L0016  mov      w0, wzr
L0017  b        L0048
L0018  ldr      x8, [x24, #0x10]
L0019  cbz      x8, L0055
L0020  ldr      x8, [x8, #0x40]
L0021  cbz      x8, L0055
L0022  ldr      x9, [x23, #0x10]
L0023  ldr      q0, [x23]
L0024  ldr      x0, [x8, #0x40]
L0025  str      x9, [sp, #0x70]
L0026  str      q0, [sp, #0x60]
L0027  ldr      x8, [x22, #0x10]
L0028  ldr      q0, [x22]
L0029  str      x8, [sp, #0x50]
L0030  str      q0, [sp, #0x40]
L0031  cbz      x0, L0055
L0032  ldr      q0, [sp, #0x60]
L0033  ldr      x8, [sp, #0x70]
L0034  ldr      q1, [sp, #0x40]
L0035  ldr      x9, [sp, #0x50]
L0036  add      x1, sp, #0x20
L0037  mov      x3, sp
L0038  mov      w6, #1
L0039  mov      x2, x21
L0040  mov      x4, x20
L0041  mov      x5, x19
L0042  mov      x7, xzr
L0043  str      q0, [sp, #0x20]
L0044  str      x8, [sp, #0x30]
L0045  str      q1, [sp]
L0046  str      x9, [sp, #0x10]
L0047  bl       ActorPhysics::SphereCastActor
L0048  ldp      x19, x30, [sp, #0xb0]
L0049  ldp      x21, x20, [sp, #0xa0]
L0050  ldp      x23, x22, [sp, #0x90]
L0051  ldr      x24, [sp, #0x80]
L0052  and      w0, w0, #1
L0053  add      sp, sp, #0xc0
L0054  ret
L0055  bl       ext_00011

; 99540  Bullet::CheckRaycastActor(pos, forward, dist, targetActorList, targetType, caster)
L0000  sub      sp, sp, #0xe0
L0001  str      x26, [sp, #0x90]
L0002  stp      x25, x24, [sp, #0xa0]
L0003  stp      x23, x22, [sp, #0xb0]
L0004  stp      x21, x20, [sp, #0xc0]
L0005  stp      x19, x30, [sp, #0xd0]
L0006  adrp     x26, ext_00000
L0007  ldrb     w8, [x26, #0xed0]
L0008  mov      x20, x6
L0009  mov      w21, w5
L0010  mov      x19, x4
L0011  mov      x23, x3
L0012  mov      x24, x2
L0013  mov      x25, x1
L0014  mov      x22, x0
L0015  tbnz     w8, #0, L0024
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xec8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xcb0]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x26, #0xed0]
L0024  ldr      x8, [x22, #0x10]
L0025  cbz      x8, L0085
L0026  ldr      x9, [x8, #0x40]
L0027  cbz      x9, L0085
L0028  ldr      x8, [x22, #0x98]
L0029  cbz      x8, L0085
L0030  ldp      w2, w10, [x8, #0x18]
L0031  ldr      x26, [x9, #0x40]
L0032  add      w9, w10, #1
L0033  cmp      w2, #1
L0034  stp      wzr, w9, [x8, #0x18]
L0035  b.lt     L0040
L0036  ldr      x0, [x8, #0x10]
L0037  mov      w1, wzr
L0038  mov      x3, xzr
L0039  bl       ext_00059
L0040  ldr      x8, [x25, #0x10]
L0041  ldr      q0, [x25]
L0042  str      x8, [sp, #0x80]
L0043  str      q0, [sp, #0x70]
L0044  ldr      x8, [x24, #0x10]
L0045  ldr      q0, [x24]
L0046  str      x8, [sp, #0x60]
L0047  str      q0, [sp, #0x50]
L0048  cbz      x26, L0085
L0049  ldr      w5, [x22, #0x58]
L0050  ldr      x4, [x22, #0x98]
L0051  ldr      q0, [sp, #0x70]
L0052  ldr      x8, [sp, #0x80]
L0053  ldr      q1, [sp, #0x50]
L0054  ldr      x9, [sp, #0x60]
L0055  add      x1, sp, #0x30
L0056  add      x2, sp, #0x10
L0057  mov      x0, x26
L0058  mov      x3, x23
L0059  mov      w6, w21
L0060  mov      x7, x20
L0061  str      q0, [sp, #0x30]
L0062  str      x8, [sp, #0x40]
L0063  str      q1, [sp, #0x10]
L0064  str      x9, [sp, #0x20]
L0065  str      xzr, [sp]
L0066  bl       ActorPhysics::RaycastActor
L0067  ldr      x1, [x22, #0x98]
L0068  mov      x0, x22
L0069  mov      x2, x19
L0070  bl       Bullet::UpdateNewHitActor
L0071  ldr      x8, [x19]
L0072  cbz      x8, L0077
L0073  ldr      w8, [x8, #0x18]
L0074  cmp      w8, #0
L0075  cset     w0, gt
L0076  b        L0078
L0077  mov      w0, wzr
L0078  ldp      x19, x30, [sp, #0xd0]
L0079  ldp      x21, x20, [sp, #0xc0]
L0080  ldp      x23, x22, [sp, #0xb0]
L0081  ldp      x25, x24, [sp, #0xa0]
L0082  ldr      x26, [sp, #0x90]
L0083  add      sp, sp, #0xe0
L0084  ret
L0085  bl       ext_00011

; 99541  Bullet::CheckSphereCastActor(pos, radius, forward, dist, targetActorList, targetType, caster)
L0000  sub      sp, sp, #0xf0
L0001  stp      x27, x26, [sp, #0xa0]
L0002  stp      x25, x24, [sp, #0xb0]
L0003  stp      x23, x22, [sp, #0xc0]
L0004  stp      x21, x20, [sp, #0xd0]
L0005  stp      x19, x30, [sp, #0xe0]
L0006  adrp     x27, ext_00000
L0007  ldrb     w8, [x27, #0xed1]
L0008  mov      x21, x7
L0009  mov      w20, w6
L0010  mov      x19, x5
L0011  mov      x23, x4
L0012  mov      x25, x3
L0013  mov      x24, x2
L0014  mov      x26, x1
L0015  mov      x22, x0
L0016  tbnz     w8, #0, L0025
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xec8]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xcb0]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x27, #0xed1]
L0025  ldr      x8, [x22, #0x10]
L0026  cbz      x8, L0089
L0027  ldr      x9, [x8, #0x40]
L0028  cbz      x9, L0089
L0029  ldr      x8, [x22, #0x98]
L0030  cbz      x8, L0089
L0031  ldp      w2, w10, [x8, #0x18]
L0032  ldr      x27, [x9, #0x40]
L0033  add      w9, w10, #1
L0034  cmp      w2, #1
L0035  stp      wzr, w9, [x8, #0x18]
L0036  b.lt     L0041
L0037  ldr      x0, [x8, #0x10]
L0038  mov      w1, wzr
L0039  mov      x3, xzr
L0040  bl       ext_00059
L0041  ldr      x8, [x26, #0x10]
L0042  ldr      q0, [x26]
L0043  str      x8, [sp, #0x90]
L0044  str      q0, [sp, #0x80]
L0045  ldr      x8, [x25, #0x10]
L0046  ldr      q0, [x25]
L0047  str      x8, [sp, #0x70]
L0048  str      q0, [sp, #0x60]
L0049  cbz      x27, L0089
L0050  ldr      x8, [sp, #0x90]
L0051  ldr      w6, [x22, #0x58]
L0052  ldr      x5, [x22, #0x98]
L0053  ldr      q0, [sp, #0x80]
L0054  ldr      q1, [sp, #0x60]
L0055  ldr      x9, [sp, #0x70]
L0056  str      x8, [sp, #0x50]
L0057  mov      w8, #1
L0058  add      x1, sp, #0x40
L0059  add      x3, sp, #0x20
L0060  mov      x0, x27
L0061  mov      x2, x24
L0062  mov      x4, x23
L0063  mov      w7, w20
L0064  str      q0, [sp, #0x40]
L0065  str      q1, [sp, #0x20]
L0066  str      x9, [sp, #0x30]
L0067  str      xzr, [sp, #0x10]
L0068  strb     w8, [sp, #8]
L0069  str      x21, [sp]
L0070  bl       ActorPhysics::SphereCastActor
L0071  ldr      x1, [x22, #0x98]
L0072  mov      x0, x22
L0073  mov      x2, x19
L0074  bl       Bullet::UpdateNewHitActor
L0075  ldr      x8, [x19]
L0076  cbz      x8, L0081
L0077  ldr      w8, [x8, #0x18]
L0078  cmp      w8, #0
L0079  cset     w0, gt
L0080  b        L0082
L0081  mov      w0, wzr
L0082  ldp      x19, x30, [sp, #0xe0]
L0083  ldp      x21, x20, [sp, #0xd0]
L0084  ldp      x23, x22, [sp, #0xc0]
L0085  ldp      x25, x24, [sp, #0xb0]
L0086  ldp      x27, x26, [sp, #0xa0]
L0087  add      sp, sp, #0xf0
L0088  ret
L0089  bl       ext_00011

; 99542  Bullet::.ctor()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  adrp     x24, ext_00184
L0006  adrp     x22, ext_00001
L0007  adrp     x21, ext_00001
L0008  adrp     x23, ext_00001
L0009  ldrb     w8, [x20, #0xed2]
L0010  ldr      x24, [x24, #0x988]
L0011  ldr      x22, [x22, #0xea8]
L0012  ldr      x21, [x21, #0xea0]
L0013  ldr      x23, [x23, #0x698]
L0014  mov      x19, x0
L0015  tbnz     w8, #0, L0030
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x698]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xea0]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0xea8]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00184
L0026  ldr      x0, [x0, #0x988]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x20, #0xed2]
L0030  ldr      x0, [x24]
L0031  bl       ext_00004
L0032  mov      x1, xzr
L0033  mov      x20, x0
L0034  bl       ext_00015
L0035  str      x20, [x19, #0x90]
L0036  ldr      x0, [x22]
L0037  bl       ext_00004
L0038  ldr      x1, [x21]
L0039  mov      x20, x0
L0040  bl       ext_00055
L0041  str      x20, [x19, #0x98]
L0042  ldr      x0, [x23]
L0043  ldr      w8, [x0, #0xe0]
L0044  cbnz     w8, L0046
L0045  bl       ext_00016
L0046  mov      w0, wzr
L0047  mov      x1, xzr
L0048  bl       FP::op_Implicit
L0049  str      x0, [x19, #0xa8]
L0050  ldr      x0, [x22]
L0051  bl       ext_00004
L0052  ldr      x1, [x21]
L0053  mov      x20, x0
L0054  bl       ext_00055
L0055  str      x20, [x19, #0xb8]
L0056  mov      x0, x19
L0057  ldp      x19, x30, [sp, #0x30]
L0058  ldp      x21, x20, [sp, #0x20]
L0059  ldp      x23, x22, [sp, #0x10]
L0060  mov      x1, xzr
L0061  ldr      x24, [sp], #0x40
L0062  b        Entity::.ctor
