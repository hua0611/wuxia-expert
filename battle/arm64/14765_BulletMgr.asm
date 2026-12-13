; 99556  BulletMgr::GetRepeatMgr(baseParam)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x1, #8]
L0002  cbz      x8, L0012
L0003  ldr      x8, [x8, #0x228]
L0004  cbz      x8, L0012
L0005  ldr      x0, [x8, #0x38]
L0006  cbz      x0, L0009
L0007  ldrb     w8, [x0, #0x29]
L0008  cbz      w8, L0010
L0009  mov      x0, xzr
L0010  ldr      x30, [sp], #0x10
L0011  ret
L0012  bl       ext_00011

; 99557  BulletMgr::CreateBaseParam(caster, skillId, damageAttr, damageRate, skillGid)
L0000  stp      x0, x1, [x8]
L0001  stp      w2, w5, [x8, #0x10]
L0002  stp      x3, x4, [x8, #0x18]
L0003  stp      xzr, xzr, [x8, #0x28]
L0004  ret

; 99558  BulletMgr::CreateFlyBullet(baseParam, flyBulletParam, callback)
L0000  sub      sp, sp, #0x150
L0001  str      x28, [sp, #0x110]
L0002  stp      x23, x22, [sp, #0x120]
L0003  stp      x21, x20, [sp, #0x130]
L0004  stp      x19, x30, [sp, #0x140]
L0005  adrp     x23, ext_00000
L0006  ldrb     w8, [x23, #0xedf]
L0007  mov      x19, x3
L0008  mov      x22, x2
L0009  mov      x21, x1
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0026
L0012  adrp     x0, ext_00023
L0013  ldr      x0, [x0, #0x498]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00018
L0016  ldr      x0, [x0, #0xb58]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00137
L0019  ldr      x0, [x0, #0x148]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00241
L0022  ldr      x0, [x0, #0x958]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x23, #0xedf]
L0026  ldr      x8, [x21, #0x30]
L0027  ldp      q1, q0, [x21, #0x10]
L0028  ldr      q2, [x21]
L0029  add      x1, sp, #0xd0
L0030  str      x8, [sp, #0x100]
L0031  stp      q1, q0, [sp, #0xe0]
L0032  str      q2, [sp, #0xd0]
L0033  bl       BulletMgr::GetRepeatMgr
L0034  cbz      x0, L0067
L0035  mov      x0, x20
L0036  mov      x1, xzr
L0037  bl       BattleSystem::get_Context
L0038  bl       BulletFactory::CreateFlyBulletObejct
L0039  cbz      x0, L0108
L0040  ldr      x8, [x21, #0x30]
L0041  ldp      q1, q0, [x21, #0x10]
L0042  ldr      q2, [x21]
L0043  mov      x23, x0
L0044  mov      x0, sp
L0045  mov      w2, #0x90
L0046  mov      x1, x22
L0047  str      x8, [sp, #0xc0]
L0048  stp      q1, q0, [sp, #0xa0]
L0049  str      q2, [sp, #0x90]
L0050  bl       ext_00159
L0051  add      x1, sp, #0x90
L0052  mov      x2, sp
L0053  mov      x0, x23
L0054  bl       FlyBullet::Create
L0055  tbz      w0, #0, L0104
L0056  mov      x0, x20
L0057  mov      x1, x23
L0058  bl       BulletMgr::AddBulletList
L0059  cbz      x19, L0108
L0060  ldr      x8, [x19, #0x18]
L0061  ldr      x0, [x19, #0x40]
L0062  ldr      x3, [x19, #0x28]
L0063  mov      w1, wzr
L0064  mov      x2, x23
L0065  blr      x8
L0066  b        L0108
L0067  adrp     x8, ext_00018
L0068  ldr      x8, [x8, #0xb58]
L0069  adrp     x20, ext_00137
L0070  mov      w1, #1
L0071  ldr      x0, [x8]
L0072  ldr      x20, [x20, #0x148]
L0073  bl       ext_00007
L0074  mov      x19, x0
L0075  ldr      w8, [x21, #0x10]
L0076  ldr      x0, [x20]
L0077  add      x1, sp, #0x11c
L0078  str      w8, [sp, #0x11c]
L0079  bl       ext_00040
L0080  cbz      x19, L0114
L0081  mov      x20, x0
L0082  cbz      x0, L0088
L0083  ldr      x8, [x19]
L0084  mov      x0, x20
L0085  ldr      x1, [x8, #0x40]
L0086  bl       ext_00019
L0087  cbz      x0, L0116
L0088  ldr      w8, [x19, #0x18]
L0089  cbz      w8, L0115
L0090  adrp     x8, ext_00023
L0091  ldr      x8, [x8, #0x498]
L0092  str      x20, [x19, #0x20]
L0093  adrp     x20, ext_00241
L0094  ldr      x0, [x8]
L0095  ldr      w8, [x0, #0xe0]
L0096  ldr      x20, [x20, #0x958]
L0097  cbnz     w8, L0099
L0098  bl       ext_00016
L0099  ldr      x0, [x20]
L0100  mov      x1, x19
L0101  mov      x2, xzr
L0102  bl       ext_00093
L0103  b        L0108
L0104  ldr      x8, [x23]
L0105  mov      x0, x23
L0106  ldp      x9, x1, [x8, #0x1c8]
L0107  blr      x9
L0108  ldp      x19, x30, [sp, #0x140]
L0109  ldp      x21, x20, [sp, #0x130]
L0110  ldp      x23, x22, [sp, #0x120]
L0111  ldr      x28, [sp, #0x110]
L0112  add      sp, sp, #0x150
L0113  ret
L0114  bl       ext_00011
L0115  bl       ext_00012
L0116  bl       ext_00020
L0117  mov      x1, xzr
L0118  bl       ext_00021

; 99559  BulletMgr::CreateRayBullet(baseParam, rayParam, callback)
L0000  sub      sp, sp, #0x130
L0001  stp      x28, x24, [sp, #0xf0]
L0002  stp      x23, x22, [sp, #0x100]
L0003  stp      x21, x20, [sp, #0x110]
L0004  stp      x19, x30, [sp, #0x120]
L0005  adrp     x23, ext_00000
L0006  ldrb     w8, [x23, #0xee0]
L0007  mov      x19, x3
L0008  mov      x22, x2
L0009  mov      x21, x1
L0010  mov      x20, x0
L0011  add      x24, sp, #0x70
L0012  tbnz     w8, #0, L0027
L0013  adrp     x0, ext_00023
L0014  ldr      x0, [x0, #0x498]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00018
L0017  ldr      x0, [x0, #0xb58]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00137
L0020  ldr      x0, [x0, #0x148]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00241
L0023  ldr      x0, [x0, #0x958]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x23, #0xee0]
L0027  ldr      x8, [x21, #0x30]
L0028  ldp      q2, q0, [x21, #0x10]
L0029  ldr      q1, [x21]
L0030  add      x1, sp, #0xb0
L0031  str      x8, [sp, #0xe0]
L0032  stp      q2, q0, [x24, #0x50]
L0033  str      q1, [x24, #0x40]
L0034  bl       BulletMgr::GetRepeatMgr
L0035  cbz      x0, L0069
L0036  mov      x0, x20
L0037  mov      x1, xzr
L0038  bl       BattleSystem::get_Context
L0039  bl       BulletFactory::CreateRayBulletObject
L0040  cbz      x0, L0110
L0041  ldr      x8, [x21, #0x30]
L0042  ldp      q1, q0, [x21, #0x10]
L0043  ldr      q2, [x21]
L0044  mov      x23, x0
L0045  add      x0, sp, #8
L0046  mov      w2, #0x68
L0047  mov      x1, x22
L0048  str      x8, [sp, #0xa0]
L0049  str      q0, [x24, #0x20]
L0050  stp      q2, q1, [sp, #0x70]
L0051  bl       ext_00159
L0052  add      x1, sp, #0x70
L0053  add      x2, sp, #8
L0054  mov      x0, x23
L0055  mov      x3, xzr
L0056  bl       RayBullet::Create
L0057  tbz      w0, #0, L0106
L0058  mov      x0, x20
L0059  mov      x1, x23
L0060  bl       BulletMgr::AddBulletList
L0061  cbz      x19, L0110
L0062  ldr      x8, [x19, #0x18]
L0063  ldr      x0, [x19, #0x40]
L0064  ldr      x3, [x19, #0x28]
L0065  mov      w1, #1
L0066  mov      x2, x23
L0067  blr      x8
L0068  b        L0110
L0069  adrp     x8, ext_00018
L0070  ldr      x8, [x8, #0xb58]
L0071  adrp     x20, ext_00137
L0072  mov      w1, #1
L0073  ldr      x0, [x8]
L0074  ldr      x20, [x20, #0x148]
L0075  bl       ext_00007
L0076  mov      x19, x0
L0077  ldr      w8, [x21, #0x10]
L0078  ldr      x0, [x20]
L0079  add      x1, sp, #0xac
L0080  str      w8, [sp, #0xac]
L0081  bl       ext_00040
L0082  cbz      x19, L0116
L0083  mov      x20, x0
L0084  cbz      x0, L0090
L0085  ldr      x8, [x19]
L0086  mov      x0, x20
L0087  ldr      x1, [x8, #0x40]
L0088  bl       ext_00019
L0089  cbz      x0, L0118
L0090  ldr      w8, [x19, #0x18]
L0091  cbz      w8, L0117
L0092  adrp     x8, ext_00023
L0093  ldr      x8, [x8, #0x498]
L0094  str      x20, [x19, #0x20]
L0095  adrp     x20, ext_00241
L0096  ldr      x0, [x8]
L0097  ldr      w8, [x0, #0xe0]
L0098  ldr      x20, [x20, #0x958]
L0099  cbnz     w8, L0101
L0100  bl       ext_00016
L0101  ldr      x0, [x20]
L0102  mov      x1, x19
L0103  mov      x2, xzr
L0104  bl       ext_00093
L0105  b        L0110
L0106  ldr      x8, [x23]
L0107  mov      x0, x23
L0108  ldp      x9, x1, [x8, #0x1c8]
L0109  blr      x9
L0110  ldp      x19, x30, [sp, #0x120]
L0111  ldp      x21, x20, [sp, #0x110]
L0112  ldp      x23, x22, [sp, #0x100]
L0113  ldp      x28, x24, [sp, #0xf0]
L0114  add      sp, sp, #0x130
L0115  ret
L0116  bl       ext_00011
L0117  bl       ext_00012
L0118  bl       ext_00020
L0119  mov      x1, xzr
L0120  bl       ext_00021

; 99560  BulletMgr::CreateShootPointBullet(baseParam, elemData, target, sharedLimit, damageRatio, isMustProfoundMeaning)
L0000  sub      sp, sp, #0x180
L0001  str      x28, [sp, #0x150]
L0002  stp      x21, x20, [sp, #0x160]
L0003  stp      x19, x30, [sp, #0x170]
L0004  mov      x9, x3
L0005  add      x8, sp, #0xf0
L0006  movi     v0.2d, #0000000000000000
L0007  mov      x20, x1
L0008  mov      x21, x0
L0009  str      xzr, [sp, #0x140]
L0010  stp      q0, q0, [x8, #0x30]
L0011  stp      q0, q0, [x8, #0x10]
L0012  str      q0, [x8]
L0013  and      w3, w6, #1
L0014  add      x8, sp, #0x98
L0015  mov      x0, x2
L0016  mov      x1, x9
L0017  mov      x2, x4
L0018  mov      x4, xzr
L0019  mov      x19, x5
L0020  bl       CreateShootPointBulletParam::CreateParam
L0021  add      x0, sp, #0xf0
L0022  add      x1, sp, #0x98
L0023  mov      w2, #0x58
L0024  bl       ext_00159
L0025  ldr      x8, [x20, #0x30]
L0026  ldp      q1, q0, [x20, #0x10]
L0027  ldr      q2, [x20]
L0028  add      x0, sp, #8
L0029  add      x1, sp, #0xf0
L0030  mov      w2, #0x58
L0031  str      x8, [sp, #0x90]
L0032  stp      q1, q0, [sp, #0x70]
L0033  str      q2, [sp, #0x60]
L0034  bl       ext_00159
L0035  add      x1, sp, #0x60
L0036  add      x2, sp, #8
L0037  mov      x0, x21
L0038  mov      x3, x19
L0039  bl       BulletMgr::DoCreateShootPointBullet
L0040  ldp      x19, x30, [sp, #0x170]
L0041  ldp      x21, x20, [sp, #0x160]
L0042  ldr      x28, [sp, #0x150]
L0043  add      sp, sp, #0x180
L0044  ret

; 99561  BulletMgr::CreateShootPointBullet(baseParam, elemData, initPos, initForward, sharedLimit, isMustProfoundMeaning, destoryCallBack)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  sub      sp, sp, #0x1d0
L0007  adrp     x29, ext_00000
L0008  adrp     x28, ext_00001
L0009  ldrb     w8, [x29, #0xee1]
L0010  ldr      x28, [x28, #0x698]
L0011  mov      x19, x7
L0012  mov      w24, w6
L0013  mov      x22, x5
L0014  mov      x25, x4
L0015  mov      x26, x3
L0016  mov      x23, x2
L0017  mov      x21, x1
L0018  mov      x20, x0
L0019  add      x27, sp, #0xa0
L0020  tbnz     w8, #0, L0026
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0x698]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x29, #0xee1]
L0026  movi     v0.2d, #0000000000000000
L0027  str      xzr, [sp, #0x1c0]
L0028  stp      q0, q0, [x27, #0x100]
L0029  stp      q0, q0, [x27, #0xe0]
L0030  str      q0, [x27, #0xd0]
L0031  ldr      x8, [x26, #0x10]
L0032  ldr      q0, [x26]
L0033  and      w4, w24, #1
L0034  add      x1, sp, #0x100
L0035  str      x8, [sp, #0x110]
L0036  str      q0, [x27, #0x60]
L0037  ldr      x8, [x25, #0x10]
L0038  ldr      q0, [x25]
L0039  add      x2, sp, #0xe0
L0040  mov      x0, x23
L0041  str      x8, [sp, #0xf0]
L0042  add      x8, sp, #0x118
L0043  mov      x3, x22
L0044  mov      x5, xzr
L0045  str      q0, [x27, #0x40]
L0046  bl       CreateShootPointBulletParam::CreateParam
L0047  add      x0, sp, #0x170
L0048  add      x1, sp, #0x118
L0049  mov      w2, #0x58
L0050  bl       ext_00159
L0051  ldr      x8, [x21, #0x30]
L0052  ldp      q2, q0, [x21, #0x10]
L0053  ldr      q1, [x21]
L0054  add      x0, sp, #0x118
L0055  add      x1, sp, #0x170
L0056  mov      w2, #0x58
L0057  str      x8, [sp, #0xd0]
L0058  stp      q2, q0, [x27, #0x10]
L0059  str      q1, [x27]
L0060  bl       ext_00159
L0061  ldr      x0, [x28]
L0062  ldr      w8, [x0, #0xe0]
L0063  cbnz     w8, L0066
L0064  bl       ext_00016
L0065  ldr      x0, [x28]
L0066  ldr      x8, [x0, #0xb8]
L0067  ldp      q0, q1, [x27]
L0068  ldr      q2, [x27, #0x20]
L0069  ldr      x9, [sp, #0xd0]
L0070  ldr      x21, [x8, #0x18]
L0071  add      x0, sp, #8
L0072  add      x1, sp, #0x118
L0073  mov      w2, #0x58
L0074  stp      q0, q1, [sp, #0x60]
L0075  str      q2, [sp, #0x80]
L0076  str      x9, [sp, #0x90]
L0077  bl       ext_00159
L0078  add      x1, sp, #0x60
L0079  add      x2, sp, #8
L0080  mov      x0, x20
L0081  mov      x3, x21
L0082  bl       BulletMgr::DoCreateShootPointBullet
L0083  cbz      x0, L0085
L0084  str      x19, [x0, #0xe0]
L0085  add      sp, sp, #0x1d0
L0086  ldp      x29, x30, [sp, #0x50]
L0087  ldp      x20, x19, [sp, #0x40]
L0088  ldp      x22, x21, [sp, #0x30]
L0089  ldp      x24, x23, [sp, #0x20]
L0090  ldp      x26, x25, [sp, #0x10]
L0091  ldp      x28, x27, [sp], #0x60
L0092  ret

; 99562  BulletMgr::CreateLightChainBullet(baseParam, lightParam)
L0000  sub      sp, sp, #0xf0
L0001  str      x22, [sp, #0xc0]
L0002  stp      x21, x20, [sp, #0xd0]
L0003  stp      x19, x30, [sp, #0xe0]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0xee2]
L0006  mov      x20, x2
L0007  mov      x21, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0024
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0x498]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00018
L0014  ldr      x0, [x0, #0xb58]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00137
L0017  ldr      x0, [x0, #0x148]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00241
L0020  ldr      x0, [x0, #0x958]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x22, #0xee2]
L0024  ldr      x8, [x21, #0x30]
L0025  ldp      q0, q1, [x21, #0x10]
L0026  ldr      q2, [x21]
L0027  ldr      w22, [x21, #0x10]
L0028  add      x1, sp, #0x80
L0029  str      x8, [sp, #0xb0]
L0030  stp      q0, q1, [sp, #0x90]
L0031  str      q2, [sp, #0x80]
L0032  bl       BulletMgr::GetRepeatMgr
L0033  cbz      x0, L0111
L0034  ldrb     w8, [x0, #0x29]
L0035  cbz      w8, L0076
L0036  adrp     x8, ext_00018
L0037  ldr      x8, [x8, #0xb58]
L0038  adrp     x20, ext_00137
L0039  mov      w1, #1
L0040  ldr      x0, [x8]
L0041  ldr      x20, [x20, #0x148]
L0042  bl       ext_00007
L0043  mov      x19, x0
L0044  ldr      x0, [x20]
L0045  add      x1, sp, #0xcc
L0046  str      w22, [sp, #0xcc]
L0047  bl       ext_00040
L0048  cbz      x19, L0111
L0049  mov      x20, x0
L0050  cbz      x0, L0056
L0051  ldr      x8, [x19]
L0052  mov      x0, x20
L0053  ldr      x1, [x8, #0x40]
L0054  bl       ext_00019
L0055  cbz      x0, L0113
L0056  ldr      w8, [x19, #0x18]
L0057  cbz      w8, L0112
L0058  adrp     x8, ext_00023
L0059  ldr      x8, [x8, #0x498]
L0060  str      x20, [x19, #0x20]
L0061  adrp     x20, ext_00241
L0062  ldr      x0, [x8]
L0063  ldr      w8, [x0, #0xe0]
L0064  ldr      x20, [x20, #0x958]
L0065  cbnz     w8, L0067
L0066  bl       ext_00016
L0067  ldr      x0, [x20]
L0068  mov      x1, x19
L0069  mov      x2, xzr
L0070  bl       ext_00093
L0071  ldp      x19, x30, [sp, #0xe0]
L0072  ldp      x21, x20, [sp, #0xd0]
L0073  ldr      x22, [sp, #0xc0]
L0074  add      sp, sp, #0xf0
L0075  ret
L0076  mov      x0, x19
L0077  mov      x1, xzr
L0078  bl       BattleSystem::get_Context
L0079  bl       BulletFactory::CreateLightChainBullet
L0080  cbz      x0, L0071
L0081  ldr      x8, [x21, #0x30]
L0082  ldp      q1, q0, [x21, #0x10]
L0083  ldr      q2, [x21]
L0084  add      x1, sp, #0x40
L0085  str      x8, [sp, #0x70]
L0086  stp      q1, q0, [sp, #0x50]
L0087  str      q2, [sp, #0x40]
L0088  ldp      q1, q0, [x20, #0x20]
L0089  ldp      q3, q2, [x20]
L0090  mov      x2, sp
L0091  mov      x22, x0
L0092  stp      q1, q0, [sp, #0x20]
L0093  stp      q3, q2, [sp]
L0094  bl       LightChainBullet::Create
L0095  tbz      w0, #0, L0103
L0096  mov      x0, x19
L0097  mov      x1, x22
L0098  ldp      x19, x30, [sp, #0xe0]
L0099  ldp      x21, x20, [sp, #0xd0]
L0100  ldr      x22, [sp, #0xc0]
L0101  add      sp, sp, #0xf0
L0102  b        BulletMgr::AddBulletList
L0103  ldr      x8, [x22]
L0104  mov      x0, x22
L0105  ldp      x19, x30, [sp, #0xe0]
L0106  ldp      x21, x20, [sp, #0xd0]
L0107  ldp      x2, x1, [x8, #0x1c8]
L0108  ldr      x22, [sp, #0xc0]
L0109  add      sp, sp, #0xf0
L0110  br       x2
L0111  bl       ext_00011
L0112  bl       ext_00012
L0113  bl       ext_00020
L0114  mov      x1, xzr
L0115  bl       ext_00021

; 99563  BulletMgr::CreateFoucusLaserBullet(baseParam, focusLaserBulletParam)
L0000  sub      sp, sp, #0xe0
L0001  str      x22, [sp, #0xb0]
L0002  stp      x21, x20, [sp, #0xc0]
L0003  stp      x19, x30, [sp, #0xd0]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0xee3]
L0006  mov      x20, x2
L0007  mov      x21, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0024
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0x498]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00018
L0014  ldr      x0, [x0, #0xb58]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00137
L0017  ldr      x0, [x0, #0x148]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00241
L0020  ldr      x0, [x0, #0x958]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x22, #0xee3]
L0024  ldr      x8, [x21, #0x30]
L0025  ldp      q0, q1, [x21, #0x10]
L0026  ldr      q2, [x21]
L0027  ldr      w22, [x21, #0x10]
L0028  add      x1, sp, #0x70
L0029  str      x8, [sp, #0xa0]
L0030  stp      q0, q1, [sp, #0x80]
L0031  str      q2, [sp, #0x70]
L0032  bl       BulletMgr::GetRepeatMgr
L0033  cbz      x0, L0111
L0034  ldrb     w8, [x0, #0x29]
L0035  cbz      w8, L0076
L0036  adrp     x8, ext_00018
L0037  ldr      x8, [x8, #0xb58]
L0038  adrp     x20, ext_00137
L0039  mov      w1, #1
L0040  ldr      x0, [x8]
L0041  ldr      x20, [x20, #0x148]
L0042  bl       ext_00007
L0043  mov      x19, x0
L0044  ldr      x0, [x20]
L0045  add      x1, sp, #0xbc
L0046  str      w22, [sp, #0xbc]
L0047  bl       ext_00040
L0048  cbz      x19, L0111
L0049  mov      x20, x0
L0050  cbz      x0, L0056
L0051  ldr      x8, [x19]
L0052  mov      x0, x20
L0053  ldr      x1, [x8, #0x40]
L0054  bl       ext_00019
L0055  cbz      x0, L0113
L0056  ldr      w8, [x19, #0x18]
L0057  cbz      w8, L0112
L0058  adrp     x8, ext_00023
L0059  ldr      x8, [x8, #0x498]
L0060  str      x20, [x19, #0x20]
L0061  adrp     x20, ext_00241
L0062  ldr      x0, [x8]
L0063  ldr      w8, [x0, #0xe0]
L0064  ldr      x20, [x20, #0x958]
L0065  cbnz     w8, L0067
L0066  bl       ext_00016
L0067  ldr      x0, [x20]
L0068  mov      x1, x19
L0069  mov      x2, xzr
L0070  bl       ext_00093
L0071  ldp      x19, x30, [sp, #0xd0]
L0072  ldp      x21, x20, [sp, #0xc0]
L0073  ldr      x22, [sp, #0xb0]
L0074  add      sp, sp, #0xe0
L0075  ret
L0076  mov      x0, x19
L0077  mov      x1, xzr
L0078  bl       BattleSystem::get_Context
L0079  bl       BulletFactory::CreateFocusLaserBulletObejct
L0080  cbz      x0, L0071
L0081  ldr      x8, [x21, #0x30]
L0082  ldp      q1, q0, [x21, #0x10]
L0083  ldr      q2, [x21]
L0084  add      x1, sp, #0x30
L0085  str      x8, [sp, #0x60]
L0086  stp      q1, q0, [sp, #0x40]
L0087  str      q2, [sp, #0x30]
L0088  ldr      x8, [x20, #0x20]
L0089  ldp      q1, q0, [x20]
L0090  mov      x2, sp
L0091  mov      x22, x0
L0092  str      x8, [sp, #0x20]
L0093  stp      q1, q0, [sp]
L0094  bl       FocusLaserBullet::Create
L0095  tbz      w0, #0, L0103
L0096  mov      x0, x19
L0097  mov      x1, x22
L0098  ldp      x19, x30, [sp, #0xd0]
L0099  ldp      x21, x20, [sp, #0xc0]
L0100  ldr      x22, [sp, #0xb0]
L0101  add      sp, sp, #0xe0
L0102  b        BulletMgr::AddBulletList
L0103  ldr      x8, [x22]
L0104  mov      x0, x22
L0105  ldp      x19, x30, [sp, #0xd0]
L0106  ldp      x21, x20, [sp, #0xc0]
L0107  ldp      x2, x1, [x8, #0x1c8]
L0108  ldr      x22, [sp, #0xb0]
L0109  add      sp, sp, #0xe0
L0110  br       x2
L0111  bl       ext_00011
L0112  bl       ext_00012
L0113  bl       ext_00020
L0114  mov      x1, xzr
L0115  bl       ext_00021

; 99564  BulletMgr::DoCreateShootPointBullet(baseParam, shootPointParam, damageRatio)
L0000  stp      x28, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  sub      sp, sp, #0x1f0
L0005  adrp     x22, ext_00000
L0006  ldrb     w8, [x22, #0xee4]
L0007  mov      x23, x3
L0008  mov      x20, x2
L0009  mov      x21, x1
L0010  mov      x19, x0
L0011  add      x24, sp, #0xa0
L0012  tbnz     w8, #0, L0039
L0013  adrp     x0, ext_00023
L0014  ldr      x0, [x0, #0x498]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x698]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0x9c8]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00018
L0023  ldr      x0, [x0, #0xb58]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00001
L0026  ldr      x0, [x0, #0x688]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00137
L0029  ldr      x0, [x0, #0x148]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00001
L0032  ldr      x0, [x0, #0xf08]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00241
L0035  ldr      x0, [x0, #0x958]
L0036  bl       ext_00002
L0037  mov      w8, #1
L0038  strb     w8, [x22, #0xee4]
L0039  ldr      x8, [x21, #0x30]
L0040  ldp      q0, q1, [x21, #0x10]
L0041  ldr      q2, [x21]
L0042  ldr      w22, [x21, #0x10]
L0043  add      x1, sp, #0x1b0
L0044  str      x8, [sp, #0x1e0]
L0045  stp      q0, q1, [x24, #0x120]
L0046  str      q2, [x24, #0x110]
L0047  bl       BulletMgr::GetRepeatMgr
L0048  cbz      x0, L0051
L0049  ldrb     w8, [x0, #0x29]
L0050  cbz      w8, L0094
L0051  adrp     x8, ext_00018
L0052  ldr      x8, [x8, #0xb58]
L0053  adrp     x20, ext_00137
L0054  mov      w1, #1
L0055  ldr      x0, [x8]
L0056  ldr      x20, [x20, #0x148]
L0057  bl       ext_00007
L0058  mov      x19, x0
L0059  ldr      x0, [x20]
L0060  add      x1, sp, #0x190
L0061  str      w22, [sp, #0x190]
L0062  bl       ext_00040
L0063  cbz      x19, L0328
L0064  mov      x20, x0
L0065  cbz      x0, L0071
L0066  ldr      x8, [x19]
L0067  mov      x0, x20
L0068  ldr      x1, [x8, #0x40]
L0069  bl       ext_00019
L0070  cbz      x0, L0330
L0071  ldr      w8, [x19, #0x18]
L0072  cbz      w8, L0329
L0073  adrp     x8, ext_00023
L0074  ldr      x8, [x8, #0x498]
L0075  str      x20, [x19, #0x20]
L0076  adrp     x20, ext_00241
L0077  ldr      x0, [x8]
L0078  ldr      w8, [x0, #0xe0]
L0079  ldr      x20, [x20, #0x958]
L0080  cbnz     w8, L0082
L0081  bl       ext_00016
L0082  ldr      x0, [x20]
L0083  mov      x1, x19
L0084  mov      x2, xzr
L0085  bl       ext_00093
L0086  mov      x22, xzr
L0087  mov      x0, x22
L0088  add      sp, sp, #0x1f0
L0089  ldp      x19, x30, [sp, #0x30]
L0090  ldp      x21, x20, [sp, #0x20]
L0091  ldp      x23, x22, [sp, #0x10]
L0092  ldp      x28, x24, [sp], #0x40
L0093  ret
L0094  ldr      x8, [x20]
L0095  cbz      x8, L0328
L0096  ldr      x8, [x8, #0x60]
L0097  cbz      x8, L0328
L0098  ldr      w8, [x8, #0x10]
L0099  cmp      w8, #5
L0100  b.ne     L0107
L0101  ldr      x0, [x20, #8]
L0102  mov      x1, xzr
L0103  mov      x2, xzr
L0104  bl       ActorEntity::op_Equality
L0105  mov      x22, xzr
L0106  tbnz     w0, #0, L0087
L0107  mov      x0, x19
L0108  mov      x1, xzr
L0109  bl       BattleSystem::get_Context
L0110  bl       BulletFactory::CreateShootPointBulletObject
L0111  mov      x22, x0
L0112  cbz      x0, L0087
L0113  str      x23, [x22, #0x190]
L0114  ldr      x0, [x21, #8]
L0115  mov      x1, xzr
L0116  mov      x2, xzr
L0117  bl       ActorEntity::op_Inequality
L0118  tbz      w0, #0, L0162
L0119  ldr      x8, [x20]
L0120  cbz      x8, L0328
L0121  ldr      x8, [x8, #0x60]
L0122  cbz      x8, L0328
L0123  ldr      w8, [x8, #0x10]
L0124  cmp      w8, #4
L0125  b.ne     L0162
L0126  ldr      x0, [x21, #8]
L0127  cbz      x0, L0162
L0128  adrp     x9, ext_00001
L0129  ldr      x9, [x9, #0x9c8]
L0130  ldr      x8, [x0]
L0131  ldr      x10, [x9]
L0132  ldrb     w9, [x8, #0x130]
L0133  ldrb     w11, [x10, #0x130]
L0134  cmp      w9, w11
L0135  b.lo     L0141
L0136  ldr      x12, [x8, #0xc8]
L0137  add      x11, x12, x11, lsl #3
L0138  ldur     x11, [x11, #-8]
L0139  cmp      x11, x10
L0140  b.eq     L0152
L0141  adrp     x10, ext_00001
L0142  ldr      x10, [x10, #0xf08]
L0143  ldr      x10, [x10]
L0144  ldrb     w11, [x10, #0x130]
L0145  cmp      w9, w11
L0146  b.lo     L0162
L0147  ldr      x9, [x8, #0xc8]
L0148  add      x9, x9, x11, lsl #3
L0149  ldur     x9, [x9, #-8]
L0150  cmp      x9, x10
L0151  b.ne     L0162
L0152  ldr      x9, [x8, #0x288]
L0153  ldr      x1, [x8, #0x290]
L0154  add      x8, sp, #0x170
L0155  blr      x9
L0156  ldr      x8, [sp, #0x180]
L0157  ldr      q0, [x24, #0xd0]
L0158  str      x8, [sp, #0x1a0]
L0159  str      q0, [x24, #0xf0]
L0160  str      x8, [x20, #0x20]
L0161  str      q0, [x20, #0x10]
L0162  ldr      x0, [x21, #8]
L0163  mov      x1, xzr
L0164  mov      x2, xzr
L0165  bl       ActorEntity::op_Inequality
L0166  ldr      x9, [x20]
L0167  tbz      w0, #0, L0199
L0168  cbz      x9, L0328
L0169  ldr      x8, [x9, #0x60]
L0170  cbz      x8, L0328
L0171  ldr      w10, [x8, #0x10]
L0172  cbnz     w10, L0200
L0173  ldr      x9, [x21, #8]
L0174  cbz      x9, L0328
L0175  ldr      x0, [x9, #0xb0]
L0176  ldr      x9, [x8, #0x28]
L0177  ldur     q0, [x8, #0x18]
L0178  ldr      w1, [x8, #0x14]
L0179  str      x9, [sp, #0x1a0]
L0180  str      q0, [x24, #0xf0]
L0181  cbz      x0, L0328
L0182  ldr      q0, [x24, #0xf0]
L0183  ldr      x9, [sp, #0x1a0]
L0184  ldrb     w3, [x8, #0x74]
L0185  add      x8, sp, #0x150
L0186  add      x2, sp, #0x130
L0187  mov      w4, wzr
L0188  mov      x5, xzr
L0189  str      q0, [x24, #0x90]
L0190  str      x9, [sp, #0x140]
L0191  bl       EntityDummyPoint::GetDummyPosition
L0192  ldr      x8, [sp, #0x160]
L0193  ldr      q0, [x24, #0xb0]
L0194  str      x8, [sp, #0x180]
L0195  str      q0, [x24, #0xd0]
L0196  str      x8, [x20, #0x20]
L0197  str      q0, [x20, #0x10]
L0198  b        L0303
L0199  cbz      x9, L0328
L0200  ldr      x8, [x9, #0x60]
L0201  cbz      x8, L0328
L0202  ldr      w9, [x8, #0x10]
L0203  cmp      w9, #3
L0204  adrp     x9, ext_00001
L0205  ldr      x9, [x9, #0x688]
L0206  b.ne     L0270
L0207  ldr      x10, [x8, #0x50]
L0208  ldr      q0, [x8, #0x40]
L0209  ldr      x0, [x9]
L0210  str      x10, [sp, #0x1a0]
L0211  str      q0, [x24, #0xf0]
L0212  ldr      x10, [x8, #0x28]
L0213  ldur     q0, [x8, #0x18]
L0214  str      x10, [sp, #0x180]
L0215  str      q0, [x24, #0xd0]
L0216  ldr      w8, [x0, #0xe0]
L0217  cbnz     w8, L0219
L0218  bl       ext_00016
L0219  ldr      x8, [sp, #0x1a0]
L0220  ldr      q0, [x24, #0xf0]
L0221  ldr      q1, [x24, #0xd0]
L0222  ldr      x9, [sp, #0x180]
L0223  str      x8, [sp, #0x110]
L0224  add      x8, sp, #0x118
L0225  add      x0, sp, #0x100
L0226  add      x1, sp, #0xe0
L0227  mov      x2, xzr
L0228  str      q0, [x24, #0x60]
L0229  str      q1, [x24, #0x40]
L0230  str      x9, [sp, #0xf0]
L0231  bl       TSVector::op_Addition
L0232  add      x8, sp, #0x19
L0233  ldr      x9, [sp, #0x128]
L0234  ldur     q0, [x8, #0xff]
L0235  str      x9, [sp, #0x160]
L0236  str      q0, [x24, #0xb0]
L0237  ldr      x8, [x20]
L0238  str      x9, [x20, #0x20]
L0239  str      q0, [x20, #0x10]
L0240  cbz      x8, L0328
L0241  ldr      x8, [x8, #0x60]
L0242  cbz      x8, L0328
L0243  ldrb     w8, [x8, #0x30]
L0244  cbz      w8, L0303
L0245  mov      x0, x19
L0246  mov      x1, xzr
L0247  bl       BattleSystem::get_Context
L0248  cbz      x0, L0328
L0249  ldr      x1, [x21, #8]
L0250  mov      x2, xzr
L0251  bl       BattleContext::NeedMirrorByActorSide
L0252  tbz      w0, #0, L0303
L0253  adrp     x8, ext_00001
L0254  ldr      x8, [x8, #0x698]
L0255  add      x24, x20, #0x10
L0256  ldr      x23, [x24]
L0257  ldr      x0, [x8]
L0258  ldr      w8, [x0, #0xe0]
L0259  cbnz     w8, L0261
L0260  bl       ext_00016
L0261  mov      w0, #-1
L0262  mov      x1, xzr
L0263  bl       FP::op_Implicit
L0264  mov      x1, x0
L0265  mov      x0, x23
L0266  mov      x2, xzr
L0267  bl       FP::op_Multiply
L0268  str      x0, [x24]
L0269  b        L0303
L0270  ldr      x10, [x20, #0x20]
L0271  ldr      q0, [x20, #0x10]
L0272  ldr      x0, [x9]
L0273  add      x23, x20, #0x10
L0274  str      x10, [sp, #0x1a0]
L0275  str      q0, [x24, #0xf0]
L0276  ldr      x10, [x8, #0x28]
L0277  ldur     q0, [x8, #0x18]
L0278  str      x10, [sp, #0x180]
L0279  str      q0, [x24, #0xd0]
L0280  ldr      w8, [x0, #0xe0]
L0281  cbnz     w8, L0283
L0282  bl       ext_00016
L0283  ldr      x8, [sp, #0x1a0]
L0284  ldr      q0, [x24, #0xf0]
L0285  ldr      q1, [x24, #0xd0]
L0286  ldr      x9, [sp, #0x180]
L0287  str      x8, [sp, #0xd0]
L0288  add      x8, sp, #0x118
L0289  add      x0, sp, #0xc0
L0290  add      x1, sp, #0xa0
L0291  mov      x2, xzr
L0292  str      q0, [x24, #0x20]
L0293  str      q1, [x24]
L0294  str      x9, [sp, #0xb0]
L0295  bl       TSVector::op_Addition
L0296  add      x9, sp, #0x19
L0297  ldr      x8, [sp, #0x128]
L0298  ldur     q0, [x9, #0xff]
L0299  str      x8, [sp, #0x160]
L0300  str      q0, [x24, #0xb0]
L0301  str      x8, [x23, #0x10]
L0302  str      q0, [x23]
L0303  ldr      x8, [x21, #0x30]
L0304  ldp      q1, q0, [x21, #0x10]
L0305  ldr      q2, [x21]
L0306  add      x0, sp, #8
L0307  mov      w2, #0x58
L0308  mov      x1, x20
L0309  str      x8, [sp, #0x90]
L0310  stp      q1, q0, [sp, #0x70]
L0311  str      q2, [sp, #0x60]
L0312  bl       ext_00159
L0313  add      x1, sp, #0x60
L0314  add      x2, sp, #8
L0315  mov      x0, x22
L0316  mov      x3, xzr
L0317  bl       ShootPointBullet::Create
L0318  tbz      w0, #0, L0323
L0319  mov      x0, x19
L0320  mov      x1, x22
L0321  bl       BulletMgr::AddBulletList
L0322  b        L0087
L0323  ldr      x8, [x22]
L0324  mov      x0, x22
L0325  ldp      x9, x1, [x8, #0x1c8]
L0326  blr      x9
L0327  b        L0086
L0328  bl       ext_00011
L0329  bl       ext_00012
L0330  bl       ext_00020
L0331  mov      x1, xzr
L0332  bl       ext_00021

; 99565  BulletMgr::DestroyBindShootPointBullet(bullet, bindSeq)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0009
L0002  ldr      w8, [x1, #0x198]
L0003  cmp      w8, w2
L0004  b.ne     L0007
L0005  mov      w8, #1
L0006  strb     w8, [x1, #0xb0]
L0007  ldr      x30, [sp], #0x10
L0008  ret
L0009  bl       ext_00011

; 99566  BulletMgr::DestoryBindNormalBullet(bullet)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0006
L0002  mov      w8, #1
L0003  strb     w8, [x1, #0xb0]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 99567  BulletMgr::ClearBullet()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xee5]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00241
L0008  ldr      x0, [x0, #0x978]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00191
L0011  ldr      x0, [x0, #0xb70]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00191
L0014  ldr      x0, [x0, #0xb78]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0xee5]
L0018  ldr      x20, [x19, #0x18]
L0019  cbz      x20, L0084
L0020  ldr      w2, [x20, #0x18]
L0021  adrp     x22, ext_00191
L0022  ldr      x22, [x22, #0xb78]
L0023  cmp      w2, #1
L0024  b.lt     L0038
L0025  mov      w21, wzr
L0026  ldr      x2, [x22]
L0027  mov      x0, x20
L0028  mov      w1, w21
L0029  bl       ext_00039
L0030  cbz      x0, L0084
L0031  ldr      x8, [x0]
L0032  ldp      x9, x1, [x8, #0x1c8]
L0033  blr      x9
L0034  ldr      w2, [x20, #0x18]
L0035  add      w21, w21, #1
L0036  cmp      w21, w2
L0037  b.lt     L0026
L0038  ldr      w8, [x20, #0x1c]
L0039  cmp      w2, #1
L0040  add      w8, w8, #1
L0041  stp      wzr, w8, [x20, #0x18]
L0042  b.lt     L0047
L0043  ldr      x0, [x20, #0x10]
L0044  mov      w1, wzr
L0045  mov      x3, xzr
L0046  bl       ext_00059
L0047  ldr      x19, [x19, #0x28]
L0048  cbz      x19, L0084
L0049  ldr      w2, [x19, #0x18]
L0050  cmp      w2, #1
L0051  b.lt     L0068
L0052  mov      w20, wzr
L0053  ldr      x2, [x22]
L0054  mov      x0, x19
L0055  mov      w1, w20
L0056  bl       ext_00039
L0057  cbz      x0, L0084
L0058  mov      x21, x0
L0059  bl       Bullet::AbortDelayDestroy
L0060  ldr      x8, [x21]
L0061  mov      x0, x21
L0062  ldp      x9, x1, [x8, #0x1c8]
L0063  blr      x9
L0064  ldr      w2, [x19, #0x18]
L0065  add      w20, w20, #1
L0066  cmp      w20, w2
L0067  b.lt     L0053
L0068  ldr      w8, [x19, #0x1c]
L0069  cmp      w2, #1
L0070  add      w8, w8, #1
L0071  stp      wzr, w8, [x19, #0x18]
L0072  b.lt     L0080
L0073  ldr      x0, [x19, #0x10]
L0074  ldp      x19, x30, [sp, #0x20]
L0075  ldp      x21, x20, [sp, #0x10]
L0076  mov      w1, wzr
L0077  mov      x3, xzr
L0078  ldr      x22, [sp], #0x30
L0079  b        ext_00059
L0080  ldp      x19, x30, [sp, #0x20]
L0081  ldp      x21, x20, [sp, #0x10]
L0082  ldr      x22, [sp], #0x30
L0083  ret
L0084  bl       ext_00011

; 99568  BulletMgr::ClearFlyBulletBySide(side)
L0000  sub      sp, sp, #0x70
L0001  stp      x28, x27, [sp, #0x10]
L0002  stp      x26, x25, [sp, #0x20]
L0003  stp      x24, x23, [sp, #0x30]
L0004  stp      x22, x21, [sp, #0x40]
L0005  stp      x20, x19, [sp, #0x50]
L0006  stp      x29, x30, [sp, #0x60]
L0007  adrp     x21, ext_00000
L0008  ldrb     w8, [x21, #0xee6]
L0009  mov      w19, w1
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0029
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0x980]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00241
L0016  ldr      x0, [x0, #0x988]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00191
L0019  ldr      x0, [x0, #0xb70]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00191
L0022  ldr      x0, [x0, #0xb78]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00018
L0025  ldr      x0, [x0, #0xe08]
L0026  bl       ext_00002
L0027  mov      w8, #1
L0028  strb     w8, [x21, #0xee6]
L0029  str      wzr, [sp, #8]
L0030  str      xzr, [sp]
L0031  ldr      x0, [x20, #0x18]
L0032  cbz      x0, L0096
L0033  adrp     x25, ext_00191
L0034  adrp     x26, ext_00241
L0035  adrp     x27, ext_00018
L0036  adrp     x28, ext_00241
L0037  ldr      x25, [x25, #0xb78]
L0038  ldr      x26, [x26, #0x980]
L0039  ldr      x27, [x27, #0xe08]
L0040  ldr      x28, [x28, #0x988]
L0041  mov      w21, wzr
L0042  mov      w29, #1
L0043  ldr      w8, [x0, #0x18]
L0044  cmp      w21, w8
L0045  b.ge     L0097
L0046  ldr      x2, [x25]
L0047  mov      w1, w21
L0048  bl       ext_00039
L0049  cbz      x0, L0096
L0050  mov      x1, xzr
L0051  mov      x22, x0
L0052  bl       ext_00303
L0053  ldr      x8, [x27]
L0054  ldr      x24, [x26]
L0055  mov      x23, x0
L0056  ldr      w9, [x8, #0xe0]
L0057  cbnz     w9, L0060
L0058  mov      x0, x8
L0059  bl       ext_00016
L0060  mov      x0, x24
L0061  mov      x1, xzr
L0062  bl       ext_00304
L0063  mov      x1, x0
L0064  mov      x0, x23
L0065  mov      x2, xzr
L0066  bl       ext_00305
L0067  tbz      w0, #0, L0093
L0068  ldur     x8, [x22, #0x5c]
L0069  ldr      w9, [x22, #0x64]
L0070  mov      x0, sp
L0071  mov      w1, w19
L0072  mov      x2, xzr
L0073  str      x8, [sp]
L0074  str      w9, [sp, #8]
L0075  bl       ActorEntitySideFilter::IsMatch
L0076  tbz      w0, #0, L0093
L0077  ldr      x9, [x22]
L0078  ldr      x8, [x28]
L0079  ldrb     w11, [x9, #0x130]
L0080  ldrb     w10, [x8, #0x130]
L0081  cmp      w11, w10
L0082  b.lo     L0096
L0083  ldr      x9, [x9, #0xc8]
L0084  add      x9, x9, x10, lsl #3
L0085  ldur     x9, [x9, #-8]
L0086  cmp      x9, x8
L0087  b.ne     L0096
L0088  ldr      x8, [x22, #0x10]
L0089  strb     w29, [x22, #0x148]
L0090  cbz      x8, L0096
L0091  ldr      x8, [x8, #0x20]
L0092  str      x8, [x22, #0x150]
L0093  ldr      x0, [x20, #0x18]
L0094  add      w21, w21, #1
L0095  cbnz     x0, L0043
L0096  bl       ext_00011
L0097  ldp      x29, x30, [sp, #0x60]
L0098  ldp      x20, x19, [sp, #0x50]
L0099  ldp      x22, x21, [sp, #0x40]
L0100  ldp      x24, x23, [sp, #0x30]
L0101  ldp      x26, x25, [sp, #0x20]
L0102  ldp      x28, x27, [sp, #0x10]
L0103  add      sp, sp, #0x70
L0104  ret

; 99569  BulletMgr::GetFlyBulletListBySide(side, containsBossBullet)
L0000  sub      sp, sp, #0x70
L0001  str      x28, [sp, #0x10]
L0002  stp      x27, x26, [sp, #0x20]
L0003  stp      x25, x24, [sp, #0x30]
L0004  stp      x23, x22, [sp, #0x40]
L0005  stp      x21, x20, [sp, #0x50]
L0006  stp      x19, x30, [sp, #0x60]
L0007  adrp     x22, ext_00000
L0008  ldrb     w8, [x22, #0xee7]
L0009  mov      w19, w2
L0010  mov      w20, w1
L0011  mov      x21, x0
L0012  tbnz     w8, #0, L0033
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0x988]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00137
L0017  ldr      x0, [x0, #0x78]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00137
L0020  ldr      x0, [x0, #0x80]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00191
L0023  ldr      x0, [x0, #0xb70]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00191
L0026  ldr      x0, [x0, #0xb78]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00001
L0029  ldr      x0, [x0, #0xe20]
L0030  bl       ext_00002
L0031  mov      w8, #1
L0032  strb     w8, [x22, #0xee7]
L0033  str      wzr, [sp, #8]
L0034  str      xzr, [sp]
L0035  ldr      x8, [x21, #0x20]
L0036  cbz      x8, L0146
L0037  ldp      w2, w9, [x8, #0x18]
L0038  add      w9, w9, #1
L0039  cmp      w2, #1
L0040  stp      wzr, w9, [x8, #0x18]
L0041  b.lt     L0046
L0042  ldr      x0, [x8, #0x10]
L0043  mov      w1, wzr
L0044  mov      x3, xzr
L0045  bl       ext_00059
L0046  ldr      x0, [x21, #0x18]
L0047  cbz      x0, L0146
L0048  adrp     x25, ext_00191
L0049  adrp     x26, ext_00241
L0050  adrp     x27, ext_00137
L0051  adrp     x28, ext_00001
L0052  ldr      x25, [x25, #0xb78]
L0053  ldr      x26, [x26, #0x988]
L0054  ldr      x27, [x27, #0x78]
L0055  ldr      x28, [x28, #0xe20]
L0056  mov      w22, wzr
L0057  ldr      w8, [x0, #0x18]
L0058  cmp      w22, w8
L0059  b.ge     L0137
L0060  ldr      x2, [x25]
L0061  mov      w1, w22
L0062  bl       ext_00039
L0063  cbz      x0, L0146
L0064  ldur     x8, [x0, #0x5c]
L0065  ldr      w9, [x0, #0x64]
L0066  ldr      x24, [x0, #0x68]
L0067  mov      x23, x0
L0068  mov      x0, sp
L0069  mov      w1, w20
L0070  mov      x2, xzr
L0071  str      x8, [sp]
L0072  str      w9, [sp, #8]
L0073  bl       ActorEntitySideFilter::IsMatch
L0074  tbz      w0, #0, L0086
L0075  ldr      x9, [x23]
L0076  ldr      x8, [x26]
L0077  ldrb     w11, [x9, #0x130]
L0078  ldrb     w10, [x8, #0x130]
L0079  cmp      w11, w10
L0080  b.lo     L0086
L0081  ldr      x9, [x9, #0xc8]
L0082  add      x9, x9, x10, lsl #3
L0083  ldur     x9, [x9, #-8]
L0084  cmp      x9, x8
L0085  b.eq     L0090
L0086  ldr      x0, [x21, #0x18]
L0087  add      w22, w22, #1
L0088  cbnz     x0, L0057
L0089  b        L0146
L0090  ldr      x8, [x23, #0xd0]
L0091  cbz      x8, L0146
L0092  ldr      x8, [x8, #0x58]
L0093  cbz      x8, L0146
L0094  ldrb     w8, [x8, #0x14]
L0095  cbz      w8, L0086
L0096  tbnz     w19, #0, L0114
L0097  cbz      x24, L0114
L0098  ldr      x8, [x24]
L0099  ldr      x9, [x28]
L0100  ldrb     w11, [x8, #0x130]
L0101  ldrb     w10, [x9, #0x130]
L0102  cmp      w11, w10
L0103  b.lo     L0114
L0104  ldr      x11, [x8, #0xc8]
L0105  add      x10, x11, x10, lsl #3
L0106  ldur     x10, [x10, #-8]
L0107  cmp      x10, x9
L0108  b.ne     L0114
L0109  ldr      x9, [x8, #0x248]
L0110  ldr      x1, [x8, #0x250]
L0111  mov      x0, x24
L0112  blr      x9
L0113  tbnz     w0, #0, L0086
L0114  ldr      x0, [x21, #0x20]
L0115  cbz      x0, L0146
L0116  ldr      w10, [x0, #0x1c]
L0117  ldr      x8, [x0, #0x10]
L0118  ldr      x9, [x27]
L0119  add      w10, w10, #1
L0120  str      w10, [x0, #0x1c]
L0121  cbz      x8, L0146
L0122  ldrsw    x10, [x0, #0x18]
L0123  ldr      w11, [x8, #0x18]
L0124  cmp      w10, w11
L0125  b.hs     L0131
L0126  add      w9, w10, #1
L0127  add      x8, x8, x10, lsl #3
L0128  str      w9, [x0, #0x18]
L0129  str      x23, [x8, #0x20]
L0130  b        L0086
L0131  ldr      x8, [x9, #0x20]
L0132  mov      x1, x23
L0133  ldr      x8, [x8, #0xc0]
L0134  ldr      x2, [x8, #0x70]
L0135  bl       ext_00075
L0136  b        L0086
L0137  ldr      x0, [x21, #0x20]
L0138  ldp      x19, x30, [sp, #0x60]
L0139  ldp      x21, x20, [sp, #0x50]
L0140  ldp      x23, x22, [sp, #0x40]
L0141  ldp      x25, x24, [sp, #0x30]
L0142  ldp      x27, x26, [sp, #0x20]
L0143  ldr      x28, [sp, #0x10]
L0144  add      sp, sp, #0x70
L0145  ret
L0146  bl       ext_00011

; 99570  BulletMgr::OnDelayDestroy(bullet)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xee8]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00241
L0008  ldr      x0, [x0, #0x898]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xee8]
L0012  ldr      x0, [x20, #0x28]
L0013  cbz      x0, L0026
L0014  adrp     x8, ext_00241
L0015  ldr      x8, [x8, #0x898]
L0016  mov      x1, x19
L0017  ldr      x2, [x8]
L0018  bl       ext_00115
L0019  cbz      x19, L0026
L0020  ldr      x8, [x19]
L0021  mov      x0, x19
L0022  ldp      x19, x30, [sp, #0x10]
L0023  ldp      x2, x1, [x8, #0x1c8]
L0024  ldp      x21, x20, [sp], #0x20
L0025  br       x2
L0026  bl       ext_00011

; 99571  BulletMgr::FixedUpdate()
L0000  sub      sp, sp, #0x70
L0001  str      x28, [sp, #0x10]
L0002  stp      x27, x26, [sp, #0x20]
L0003  stp      x25, x24, [sp, #0x30]
L0004  stp      x23, x22, [sp, #0x40]
L0005  stp      x21, x20, [sp, #0x50]
L0006  stp      x19, x30, [sp, #0x60]
L0007  adrp     x19, ext_00000
L0008  ldrb     w8, [x19, #0xee9]
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x990]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0xb70]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00191
L0018  ldr      x0, [x0, #0xb78]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x19, #0xee9]
L0022  mov      x0, x20
L0023  mov      x1, xzr
L0024  str      wzr, [sp, #8]
L0025  str      xzr, [sp]
L0026  bl       BattleSystem::get_Context
L0027  cbz      x0, L0129
L0028  ldr      x21, [x0, #0x10]
L0029  mov      x0, x20
L0030  mov      x1, xzr
L0031  bl       BattleSystem::get_Context
L0032  cbz      x0, L0129
L0033  ldr      x19, [x20, #0x18]
L0034  cbz      x19, L0129
L0035  ldr      w8, [x19, #0x18]
L0036  cbz      w8, L0121
L0037  ldr      x8, [x20, #0x38]
L0038  cbz      x8, L0129
L0039  adrp     x26, ext_00191
L0040  ldr      x22, [x0, #0x20]
L0041  ldr      x26, [x26, #0xb78]
L0042  mov      x0, x8
L0043  bl       ForceDestroySkillBulletDataMgr::HasData
L0044  ldr      w8, [x19, #0x18]
L0045  cmp      w8, #1
L0046  b.mi     L0098
L0047  adrp     x27, ext_00241
L0048  ldr      x27, [x27, #0x990]
L0049  mov      w23, w0
L0050  sub      w28, w8, #2
L0051  add      w24, w28, #1
L0052  cmp      w24, w8
L0053  b.ge     L0094
L0054  ldr      x2, [x26]
L0055  mov      x0, x19
L0056  mov      w1, w24
L0057  bl       ext_00039
L0058  cbz      x0, L0129
L0059  ldur     x8, [x0, #0x5c]
L0060  ldr      w9, [x0, #0x64]
L0061  mov      x25, x0
L0062  mov      x0, sp
L0063  mov      w1, #1
L0064  mov      x2, xzr
L0065  str      x8, [sp]
L0066  str      w9, [sp, #8]
L0067  bl       ActorEntitySideFilter::IsMatch
L0068  tbz      w23, #0, L0075
L0069  ldr      x0, [x20, #0x38]
L0070  cbz      x0, L0129
L0071  ldr      w2, [x25, #0x4c]
L0072  ldr      w1, [x25, #0x78]
L0073  bl       ForceDestroySkillBulletDataMgr::CheckDataExist
L0074  tbnz     w0, #0, L0082
L0075  ldr      x8, [x25]
L0076  mov      x0, x25
L0077  mov      x1, x22
L0078  mov      x2, x21
L0079  ldp      x9, x3, [x8, #0x1d8]
L0080  blr      x9
L0081  tbnz     w0, #0, L0094
L0082  mov      x0, x20
L0083  mov      x1, x25
L0084  bl       BulletMgr::DoDestroyBullet
L0085  ldr      x2, [x27]
L0086  mov      x0, x19
L0087  mov      w1, w24
L0088  bl       ext_00086
L0089  ldr      x0, [x20, #0x38]
L0090  cbz      x0, L0129
L0091  ldr      w2, [x25, #0x4c]
L0092  ldr      w1, [x25, #0x78]
L0093  bl       ForceDestroySkillBulletDataMgr::SetDataStateToClear
L0094  tbnz     w28, #0x1f, L0098
L0095  ldr      w8, [x19, #0x18]
L0096  sub      w28, w28, #1
L0097  b        L0051
L0098  ldr      x0, [x20, #0x38]
L0099  cbz      x0, L0129
L0100  bl       ForceDestroySkillBulletDataMgr::ClearNeedClearData
L0101  ldr      w8, [x19, #0x18]
L0102  cmp      w8, #1
L0103  b.lt     L0121
L0104  mov      w20, wzr
L0105  ldr      x2, [x26]
L0106  mov      x0, x19
L0107  mov      w1, w20
L0108  bl       ext_00039
L0109  cbz      x0, L0117
L0110  mov      x1, xzr
L0111  mov      x21, x0
L0112  bl       Entity::HasVisualEvent
L0113  tbz      w0, #0, L0117
L0114  mov      x0, x21
L0115  mov      x1, xzr
L0116  bl       Entity::FlushVisualEvent
L0117  ldr      w8, [x19, #0x18]
L0118  add      w20, w20, #1
L0119  cmp      w20, w8
L0120  b.lt     L0105
L0121  ldp      x19, x30, [sp, #0x60]
L0122  ldp      x21, x20, [sp, #0x50]
L0123  ldp      x23, x22, [sp, #0x40]
L0124  ldp      x25, x24, [sp, #0x30]
L0125  ldp      x27, x26, [sp, #0x20]
L0126  ldr      x28, [sp, #0x10]
L0127  add      sp, sp, #0x70
L0128  ret
L0129  bl       ext_00011

; 99572  BulletMgr::DestroyBullet(bullet)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xeea]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0026
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0x998]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0x990]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00191
L0016  ldr      x0, [x0, #0xb70]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00191
L0019  ldr      x0, [x0, #0xb78]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00241
L0022  ldr      x0, [x0, #0x9a0]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x21, #0xeea]
L0026  ldr      x0, [x20, #0x18]
L0027  cbz      x0, L0080
L0028  ldr      w8, [x0, #0x18]
L0029  cmp      w8, #1
L0030  b.lt     L0075
L0031  adrp     x8, ext_00241
L0032  ldr      x8, [x8, #0x998]
L0033  mov      x1, x19
L0034  ldr      x2, [x8]
L0035  bl       ext_00306
L0036  tbnz     w0, #0x1f, L0075
L0037  ldr      x23, [x20, #0x18]
L0038  cbz      x23, L0080
L0039  adrp     x8, ext_00191
L0040  ldr      x8, [x8, #0xb78]
L0041  ldr      w9, [x23, #0x18]
L0042  adrp     x24, ext_00241
L0043  mov      w22, w0
L0044  ldr      x2, [x8]
L0045  ldr      x24, [x24, #0x9a0]
L0046  sub      w21, w9, #1
L0047  mov      x0, x23
L0048  mov      w1, w21
L0049  bl       ext_00039
L0050  ldr      x3, [x24]
L0051  mov      x2, x0
L0052  mov      x0, x23
L0053  mov      w1, w22
L0054  bl       ext_00085
L0055  ldr      x0, [x20, #0x18]
L0056  cbz      x0, L0080
L0057  adrp     x8, ext_00241
L0058  ldr      x8, [x8, #0x990]
L0059  mov      w1, w21
L0060  ldr      x2, [x8]
L0061  bl       ext_00086
L0062  mov      x0, x20
L0063  mov      x1, x19
L0064  bl       BulletMgr::DoDestroyBullet
L0065  cbz      x19, L0080
L0066  ldr      x0, [x20, #0x38]
L0067  cbz      x0, L0080
L0068  ldr      w2, [x19, #0x4c]
L0069  ldr      w1, [x19, #0x78]
L0070  ldp      x19, x30, [sp, #0x30]
L0071  ldp      x21, x20, [sp, #0x20]
L0072  ldp      x23, x22, [sp, #0x10]
L0073  ldr      x24, [sp], #0x40
L0074  b        ForceDestroySkillBulletDataMgr::RemoveData
L0075  ldp      x19, x30, [sp, #0x30]
L0076  ldp      x21, x20, [sp, #0x20]
L0077  ldp      x23, x22, [sp, #0x10]
L0078  ldr      x24, [sp], #0x40
L0079  ret
L0080  bl       ext_00011

; 99573  BulletMgr::DoDestroyBullet(bullet)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xeeb]
L0005  mov      x19, x1
L0006  mov      x21, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x968]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0xeeb]
L0016  cbz      x19, L0068
L0017  adrp     x22, ext_00001
L0018  ldr      x22, [x22, #0x698]
L0019  ldr      x20, [x19, #0xa8]
L0020  ldr      x0, [x22]
L0021  ldr      w8, [x0, #0xe0]
L0022  cbnz     w8, L0025
L0023  bl       ext_00016
L0024  ldr      x0, [x22]
L0025  ldr      x8, [x0, #0xb8]
L0026  mov      x0, x20
L0027  mov      x2, xzr
L0028  ldr      x1, [x8, #0x30]
L0029  bl       FP::op_GreaterThan
L0030  tbz      w0, #0, L0050
L0031  ldr      x0, [x21, #0x28]
L0032  cbz      x0, L0068
L0033  adrp     x9, ext_00241
L0034  ldr      x9, [x9, #0x968]
L0035  ldr      w10, [x0, #0x1c]
L0036  ldr      x8, [x0, #0x10]
L0037  ldr      x9, [x9]
L0038  add      w10, w10, #1
L0039  str      w10, [x0, #0x1c]
L0040  cbz      x8, L0068
L0041  ldrsw    x10, [x0, #0x18]
L0042  ldr      w11, [x8, #0x18]
L0043  cmp      w10, w11
L0044  b.hs     L0057
L0045  add      w9, w10, #1
L0046  add      x8, x8, x10, lsl #3
L0047  str      w9, [x0, #0x18]
L0048  str      x19, [x8, #0x20]
L0049  b        L0062
L0050  ldr      x8, [x19]
L0051  mov      x0, x19
L0052  ldp      x19, x30, [sp, #0x20]
L0053  ldp      x21, x20, [sp, #0x10]
L0054  ldp      x2, x1, [x8, #0x1c8]
L0055  ldr      x22, [sp], #0x30
L0056  br       x2
L0057  ldr      x8, [x9, #0x20]
L0058  mov      x1, x19
L0059  ldr      x8, [x8, #0xc0]
L0060  ldr      x2, [x8, #0x70]
L0061  bl       ext_00075
L0062  mov      x0, x19
L0063  mov      x1, x20
L0064  ldp      x19, x30, [sp, #0x20]
L0065  ldp      x21, x20, [sp, #0x10]
L0066  ldr      x22, [sp], #0x30
L0067  b        Bullet::StartDelayDestroy
L0068  bl       ext_00011

; 99574  BulletMgr::AddBulletList(bullet)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xeec]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00241
L0008  ldr      x0, [x0, #0x968]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xeec]
L0012  ldr      x0, [x20, #0x18]
L0013  cbz      x0, L0040
L0014  adrp     x9, ext_00241
L0015  ldr      x9, [x9, #0x968]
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

; 99575  BulletMgr::OnDestroy()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xeed]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00137
L0007  ldr      x0, [x0, #0x80]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xeed]
L0011  mov      x0, x19
L0012  bl       BulletMgr::ClearBullet
L0013  ldr      x0, [x19, #0x38]
L0014  cbz      x0, L0032
L0015  bl       ForceDestroySkillBulletDataMgr::Destroy
L0016  ldr      x8, [x19, #0x20]
L0017  cbz      x8, L0032
L0018  ldp      w2, w9, [x8, #0x18]
L0019  add      w9, w9, #1
L0020  cmp      w2, #1
L0021  stp      wzr, w9, [x8, #0x18]
L0022  b.lt     L0029
L0023  ldr      x0, [x8, #0x10]
L0024  ldp      x19, x30, [sp, #0x10]
L0025  mov      w1, wzr
L0026  mov      x3, xzr
L0027  ldr      x20, [sp], #0x20
L0028  b        ext_00059
L0029  ldp      x19, x30, [sp, #0x10]
L0030  ldr      x20, [sp], #0x20
L0031  ret
L0032  bl       ext_00011

; 99576  BulletMgr::GetBulletsForDebug()
L0000  ldr      x0, [x0, #0x18]
L0001  ret

; 99577  BulletMgr::.ctor()
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  adrp     x25, ext_00241
L0007  adrp     x24, ext_00241
L0008  adrp     x27, ext_00241
L0009  adrp     x26, ext_00241
L0010  adrp     x23, ext_00191
L0011  adrp     x22, ext_00191
L0012  adrp     x21, ext_00241
L0013  ldr      x25, [x25, #0x9a8]
L0014  ldr      x24, [x24, #0x9b0]
L0015  ldrb     w8, [x20, #0xeee]
L0016  ldr      x27, [x27, #0x498]
L0017  ldr      x26, [x26, #0x490]
L0018  ldr      x23, [x23, #0xd58]
L0019  ldr      x22, [x22, #0xd50]
L0020  ldr      x21, [x21, #0x9b8]
L0021  mov      x19, x0
L0022  tbnz     w8, #0, L0046
L0023  adrp     x0, ext_00191
L0024  ldr      x0, [x0, #0xd50]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00191
L0027  ldr      x0, [x0, #0xd58]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00241
L0030  ldr      x0, [x0, #0x9b8]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00241
L0033  ldr      x0, [x0, #0x490]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00241
L0036  ldr      x0, [x0, #0x9b0]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00241
L0039  ldr      x0, [x0, #0x498]
L0040  bl       ext_00002
L0041  adrp     x0, ext_00241
L0042  ldr      x0, [x0, #0x9a8]
L0043  bl       ext_00002
L0044  mov      w8, #1
L0045  strb     w8, [x20, #0xeee]
L0046  ldr      x0, [x25]
L0047  bl       ext_00004
L0048  ldr      x1, [x24]
L0049  mov      x20, x0
L0050  bl       ext_00055
L0051  str      x20, [x19, #0x18]
L0052  ldr      x0, [x27]
L0053  bl       ext_00004
L0054  ldr      x1, [x26]
L0055  mov      x20, x0
L0056  bl       ext_00055
L0057  str      x20, [x19, #0x20]
L0058  ldr      x0, [x25]
L0059  bl       ext_00004
L0060  ldr      x1, [x24]
L0061  mov      x20, x0
L0062  bl       ext_00055
L0063  str      x20, [x19, #0x28]
L0064  ldr      x0, [x23]
L0065  bl       ext_00004
L0066  ldr      x1, [x22]
L0067  mov      x20, x0
L0068  bl       ext_00027
L0069  str      x20, [x19, #0x30]
L0070  ldr      x0, [x21]
L0071  bl       ext_00004
L0072  mov      x20, x0
L0073  bl       ForceDestroySkillBulletDataMgr::.ctor
L0074  str      x20, [x19, #0x38]
L0075  mov      x0, x19
L0076  ldp      x19, x30, [sp, #0x40]
L0077  ldp      x21, x20, [sp, #0x30]
L0078  ldp      x23, x22, [sp, #0x20]
L0079  ldp      x25, x24, [sp, #0x10]
L0080  mov      x1, xzr
L0081  ldp      x27, x26, [sp], #0x50
L0082  b        BattleSystem::.ctor
