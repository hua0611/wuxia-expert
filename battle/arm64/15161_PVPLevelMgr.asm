; 102144  PVPLevelMgr::.ctor(logic)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  adrp     x24, ext_00202
L0006  adrp     x21, ext_00202
L0007  adrp     x22, ext_00001
L0008  ldrb     w8, [x23, #0xaeb]
L0009  ldr      x24, [x24, #0x2b0]
L0010  ldr      x21, [x21, #0x2b8]
L0011  ldr      x22, [x22, #0x698]
L0012  mov      x19, x1
L0013  mov      x20, x0
L0014  tbnz     w8, #0, L0026
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0x2b8]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00202
L0019  ldr      x0, [x0, #0x2b0]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0x698]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x23, #0xaeb]
L0026  ldr      x0, [x24]
L0027  bl       ext_00004
L0028  ldr      x1, [x21]
L0029  mov      x21, x0
L0030  bl       ext_00230
L0031  str      x21, [x20, #0x28]
L0032  ldr      x0, [x22]
L0033  ldr      w8, [x0, #0xe0]
L0034  cbnz     w8, L0037
L0035  bl       ext_00016
L0036  ldr      x0, [x22]
L0037  ldr      x8, [x0, #0xb8]
L0038  mov      w0, #0x23
L0039  mov      x1, xzr
L0040  ldr      x21, [x8, #0x50]
L0041  bl       FP::op_Implicit
L0042  mov      x1, x0
L0043  mov      x0, x21
L0044  mov      x2, xzr
L0045  bl       FP::op_Multiply
L0046  str      x0, [x20, #0x48]
L0047  mov      x0, x20
L0048  mov      x1, xzr
L0049  bl       ext_00015
L0050  str      x19, [x20, #0x10]
L0051  ldp      x19, x30, [sp, #0x30]
L0052  ldp      x21, x20, [sp, #0x20]
L0053  ldp      x23, x22, [sp, #0x10]
L0054  ldr      x24, [sp], #0x40
L0055  ret

; 102145  PVPLevelMgr::Init(chapterType, immediatelyStart)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0xaec]
L0006  mov      w20, w2
L0007  mov      w21, w1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0033
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0xb28]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x990]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00202
L0020  ldr      x0, [x0, #0xd88]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00202
L0023  ldr      x0, [x0, #0xd90]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00202
L0026  ldr      x0, [x0, #0xd98]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00202
L0029  ldr      x0, [x0, #0xda0]
L0030  bl       ext_00002
L0031  mov      w8, #1
L0032  strb     w8, [x22, #0xaec]
L0033  ldr      x8, [x19, #0x10]
L0034  str      w21, [x19, #0x50]
L0035  strb     wzr, [x19, #0x38]
L0036  stp      wzr, wzr, [x19, #0x3c]
L0037  str      wzr, [x19, #0x20]
L0038  cbz      x8, L0156
L0039  ldr      x8, [x8, #0x10]
L0040  cbz      x8, L0156
L0041  ldr      x8, [x8, #0x20]
L0042  adrp     x21, ext_00001
L0043  ldr      x21, [x21, #0x990]
L0044  str      x8, [x19, #0x58]
L0045  ldr      x0, [x21]
L0046  bl       ext_00030
L0047  cbz      x0, L0156
L0048  ldr      w2, [x19, #0x50]
L0049  mov      w1, #4
L0050  mov      x3, xzr
L0051  bl       PVPConfigMgr::GetPVPParam
L0052  ldr      x8, [x21]
L0053  mov      x21, x0
L0054  mov      x0, x8
L0055  bl       ext_00030
L0056  cbz      x0, L0156
L0057  ldr      w2, [x19, #0x50]
L0058  adrp     x24, ext_00001
L0059  ldr      x24, [x24, #0x698]
L0060  mov      w1, #5
L0061  mov      x3, xzr
L0062  bl       PVPConfigMgr::GetPVPParam
L0063  ldr      x8, [x24]
L0064  mov      x22, x0
L0065  ldr      w9, [x8, #0xe0]
L0066  cbnz     w9, L0069
L0067  mov      x0, x8
L0068  bl       ext_00016
L0069  mov      x0, x21
L0070  mov      x1, x22
L0071  mov      x2, xzr
L0072  bl       FP::op_Subtraction
L0073  str      x0, [x19, #0x30]
L0074  mov      x0, x19
L0075  bl       PVPLevelMgr::UpdateLearnGongFaTime
L0076  ldr      x8, [x19, #0x10]
L0077  cbz      x8, L0156
L0078  ldr      x8, [x8, #0x10]
L0079  cbz      x8, L0156
L0080  ldr      x0, [x8, #0x58]
L0081  cbz      x0, L0156
L0082  add      x21, x19, #0x18
L0083  mov      x1, x21
L0084  mov      x2, xzr
L0085  bl       FTimerMgr::DestroyTimer
L0086  ldr      x8, [x19, #0x10]
L0087  cbz      x8, L0156
L0088  ldr      x8, [x8, #0x10]
L0089  cbz      x8, L0156
L0090  adrp     x25, ext_00023
L0091  ldr      x25, [x25, #0xb28]
L0092  adrp     x23, ext_00202
L0093  ldr      x22, [x8, #0x58]
L0094  ldr      x0, [x25]
L0095  ldr      x23, [x23, #0xd90]
L0096  bl       ext_00004
L0097  ldr      x2, [x23]
L0098  mov      x1, x19
L0099  mov      x3, xzr
L0100  mov      x23, x0
L0101  bl       ext_00024
L0102  cbz      x22, L0156
L0103  adrp     x8, ext_00202
L0104  ldr      x8, [x8, #0xda0]
L0105  mov      x0, x22
L0106  mov      x1, x21
L0107  mov      x3, x23
L0108  ldr      x2, [x8]
L0109  mov      x4, xzr
L0110  bl       FTimerMgr::CreateLoopFrameTimer
L0111  tbz      w20, #0, L0118
L0112  mov      x0, x19
L0113  ldp      x19, x30, [sp, #0x30]
L0114  ldp      x21, x20, [sp, #0x20]
L0115  ldp      x23, x22, [sp, #0x10]
L0116  ldp      x25, x24, [sp], #0x40
L0117  b        PVPLevelMgr::ShowPVPStartEffect
L0118  ldr      x8, [x19, #0x10]
L0119  cbz      x8, L0156
L0120  ldr      x8, [x8, #0x10]
L0121  cbz      x8, L0156
L0122  ldr      x0, [x24]
L0123  adrp     x22, ext_00202
L0124  ldr      x20, [x8, #0x58]
L0125  ldr      w9, [x0, #0xe0]
L0126  ldr      x22, [x22, #0xd88]
L0127  cbnz     w9, L0129
L0128  bl       ext_00016
L0129  mov      w0, #1
L0130  mov      x1, xzr
L0131  bl       FP::op_Implicit
L0132  ldr      x8, [x25]
L0133  mov      x21, x0
L0134  mov      x0, x8
L0135  bl       ext_00004
L0136  ldr      x2, [x22]
L0137  mov      x1, x19
L0138  mov      x3, xzr
L0139  mov      x22, x0
L0140  bl       ext_00024
L0141  cbz      x20, L0156
L0142  adrp     x8, ext_00202
L0143  ldr      x8, [x8, #0xd98]
L0144  mov      x0, x20
L0145  mov      x2, x21
L0146  mov      x3, x22
L0147  ldr      x1, [x8]
L0148  mov      x4, xzr
L0149  bl       FTimerMgr::CreateOnceTimer
L0150  str      x0, [x19, #0x60]
L0151  ldp      x19, x30, [sp, #0x30]
L0152  ldp      x21, x20, [sp, #0x20]
L0153  ldp      x23, x22, [sp, #0x10]
L0154  ldp      x25, x24, [sp], #0x40
L0155  ret
L0156  bl       ext_00011

; 102146  PVPLevelMgr::Update()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  bl       PVPLevelMgr::GongFaBattleByTime
L0003  mov      x0, x19
L0004  ldp      x19, x30, [sp], #0x10
L0005  b        PVPLevelMgr::TryEnterBerserkMode

; 102147  PVPLevelMgr::OnDestroy()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0012
L0003  ldr      x8, [x8, #0x10]
L0004  cbz      x8, L0012
L0005  ldr      x8, [x8, #0x58]
L0006  cbz      x8, L0012
L0007  add      x1, x0, #0x60
L0008  mov      x0, x8
L0009  mov      x2, xzr
L0010  ldr      x30, [sp], #0x10
L0011  b        FTimerMgr::DestroyTimer
L0012  bl       ext_00011

; 102148  PVPLevelMgr::TryEnterBerserkMode()
L0000  sub      sp, sp, #0x60
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x20, ext_00000
L0007  ldrb     w8, [x20, #0xaed]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0021
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x990]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0xe68]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0xaed]
L0021  str      xzr, [sp, #8]
L0022  ldrb     w8, [x19, #0x38]
L0023  cbnz     w8, L0119
L0024  ldr      x8, [x19, #0x10]
L0025  cbz      x8, L0126
L0026  ldr      x8, [x8, #0x10]
L0027  cbz      x8, L0126
L0028  adrp     x26, ext_00001
L0029  ldr      x26, [x26, #0x698]
L0030  ldr      x20, [x8, #0x20]
L0031  ldr      x21, [x19, #0x30]
L0032  ldr      x0, [x26]
L0033  ldr      w8, [x0, #0xe0]
L0034  cbnz     w8, L0036
L0035  bl       ext_00016
L0036  mov      x0, x20
L0037  mov      x1, x21
L0038  mov      x2, xzr
L0039  bl       FP::op_GreaterThan
L0040  tbz      w0, #0, L0119
L0041  adrp     x8, ext_00001
L0042  ldr      x8, [x8, #0x990]
L0043  ldr      x0, [x8]
L0044  bl       ext_00030
L0045  cbz      x0, L0126
L0046  ldr      w2, [x19, #0x50]
L0047  mov      w1, #6
L0048  mov      x3, xzr
L0049  bl       PVPConfigMgr::GetPVPParam
L0050  str      x0, [sp, #8]
L0051  ldr      x8, [x19, #0x10]
L0052  cbz      x8, L0126
L0053  ldr      x8, [x8, #0x10]
L0054  cbz      x8, L0126
L0055  ldr      x0, [x8, #0x38]
L0056  cbz      x0, L0126
L0057  bl       PlayerManager::GetPlayerCnt
L0058  cmp      w0, #1
L0059  b.lt     L0119
L0060  adrp     x27, ext_00191
L0061  ldr      x27, [x27, #0xe68]
L0062  mov      w20, w0
L0063  mov      w21, wzr
L0064  ldr      x8, [x19, #0x10]
L0065  cbz      x8, L0126
L0066  ldr      x8, [x8, #0x10]
L0067  cbz      x8, L0126
L0068  ldr      x0, [x8, #0x38]
L0069  cbz      x0, L0126
L0070  mov      w1, w21
L0071  bl       PlayerManager::GetPlayerByIdx
L0072  cbz      x0, L0126
L0073  mov      x22, x0
L0074  ldr      x0, [x0, #0x28]
L0075  cbz      x0, L0126
L0076  mov      w23, wzr
L0077  mov      x1, xzr
L0078  bl       BattleHeroMgr::get_HeroCount
L0079  cmp      w23, w0
L0080  b.ge     L0112
L0081  ldr      x8, [x22, #0x28]
L0082  cbz      x8, L0126
L0083  ldr      x0, [x8, #0x40]
L0084  cbz      x0, L0126
L0085  ldr      x2, [x27]
L0086  mov      w1, w23
L0087  bl       ext_00039
L0088  cbz      x0, L0126
L0089  mov      x24, x0
L0090  ldr      x0, [x26]
L0091  ldr      x25, [x24, #0xa0]
L0092  ldr      w8, [x0, #0xe0]
L0093  cbnz     w8, L0095
L0094  bl       ext_00016
L0095  add      x0, sp, #8
L0096  mov      x1, xzr
L0097  bl       FP::AsInt
L0098  cbz      x25, L0126
L0099  mov      w1, w0
L0100  mov      x0, x25
L0101  mov      x2, x24
L0102  mov      w3, wzr
L0103  mov      w4, wzr
L0104  mov      w5, wzr
L0105  mov      w6, wzr
L0106  mov      x7, xzr
L0107  bl       BuffManger::AddBuff
L0108  ldr      x0, [x22, #0x28]
L0109  add      w23, w23, #1
L0110  cbnz     x0, L0077
L0111  b        L0126
L0112  add      w21, w21, #1
L0113  cmp      w21, w20
L0114  b.ne     L0064
L0115  mov      w8, #1
L0116  mov      x0, x19
L0117  strb     w8, [x19, #0x38]
L0118  bl       PVPLevelMgr::ShowPVPBerserkModeEffect
L0119  ldp      x19, x30, [sp, #0x50]
L0120  ldp      x21, x20, [sp, #0x40]
L0121  ldp      x23, x22, [sp, #0x30]
L0122  ldp      x25, x24, [sp, #0x20]
L0123  ldp      x27, x26, [sp, #0x10]
L0124  add      sp, sp, #0x60
L0125  ret
L0126  bl       ext_00011

; 102149  PVPLevelMgr::LearnJueGongFa()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xaee]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0xa80]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xa88]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0xaee]
L0016  ldr      x8, [x19, #0x10]
L0017  cbz      x8, L0066
L0018  ldr      x8, [x8, #0x10]
L0019  cbz      x8, L0066
L0020  ldr      x19, [x8, #0x38]
L0021  cbz      x19, L0066
L0022  mov      x0, x19
L0023  bl       PlayerManager::GetPlayerCnt
L0024  cmp      w0, #1
L0025  b.lt     L0061
L0026  adrp     x25, ext_00001
L0027  ldr      x25, [x25, #0xa88]
L0028  mov      w20, w0
L0029  mov      w21, wzr
L0030  mov      x0, x19
L0031  mov      w1, w21
L0032  bl       PlayerManager::GetPlayerByIdx
L0033  cbz      x0, L0058
L0034  ldr      x8, [x0, #0xd8]
L0035  mov      x22, x0
L0036  cbz      x8, L0066
L0037  ldr      x23, [x8, #0x98]
L0038  cbz      x23, L0066
L0039  ldr      w8, [x23, #0x18]
L0040  cmp      w8, #1
L0041  b.lt     L0058
L0042  mov      w24, wzr
L0043  ldr      x2, [x25]
L0044  mov      x0, x23
L0045  mov      w1, w24
L0046  bl       ext_00038
L0047  ldr      x8, [x22, #0x58]
L0048  cbz      x8, L0066
L0049  mov      w1, w0
L0050  mov      w2, #1
L0051  mov      x0, x8
L0052  mov      x3, xzr
L0053  bl       GamePlaySkillCtrl::LearnGongFa
L0054  ldr      w8, [x23, #0x18]
L0055  add      w24, w24, #1
L0056  cmp      w24, w8
L0057  b.lt     L0043
L0058  add      w21, w21, #1
L0059  cmp      w21, w20
L0060  b.ne     L0030
L0061  ldp      x19, x30, [sp, #0x30]
L0062  ldp      x21, x20, [sp, #0x20]
L0063  ldp      x23, x22, [sp, #0x10]
L0064  ldp      x25, x24, [sp], #0x40
L0065  ret
L0066  bl       ext_00011

; 102150  PVPLevelMgr::GongFaBattleByTime()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xaef]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0xb8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0xc0]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0xaef]
L0019  ldr      x8, [x19, #0x10]
L0020  cbz      x8, L0094
L0021  ldr      x8, [x8, #0x10]
L0022  cbz      x8, L0094
L0023  adrp     x9, ext_00001
L0024  ldr      x9, [x9, #0x698]
L0025  ldr      x20, [x8, #0x20]
L0026  ldr      w21, [x19, #0x3c]
L0027  ldr      x0, [x9]
L0028  ldr      w8, [x0, #0xe0]
L0029  cbnz     w8, L0031
L0030  bl       ext_00016
L0031  mov      w0, w21
L0032  mov      x1, xzr
L0033  bl       FP::op_Implicit
L0034  mov      x1, x0
L0035  mov      x0, x20
L0036  mov      x2, xzr
L0037  bl       FP::op_GreaterThan
L0038  tbz      w0, #0, L0089
L0039  ldr      w8, [x19, #0x40]
L0040  cmp      w8, #1
L0041  b.lt     L0089
L0042  ldr      x8, [x19, #0x10]
L0043  cbz      x8, L0094
L0044  ldr      x8, [x8, #0x10]
L0045  cbz      x8, L0094
L0046  ldr      x20, [x8, #0x38]
L0047  cbz      x20, L0094
L0048  mov      x0, x20
L0049  bl       PlayerManager::GetPlayerCnt
L0050  cmp      w0, #1
L0051  b.lt     L0083
L0052  adrp     x24, ext_00202
L0053  ldr      x24, [x24, #0xc0]
L0054  mov      w21, w0
L0055  mov      w22, wzr
L0056  mov      x0, x20
L0057  mov      w1, w22
L0058  bl       PlayerManager::GetPlayerByIdx
L0059  cbz      x0, L0080
L0060  ldr      x8, [x0, #0x50]
L0061  cbz      x8, L0094
L0062  ldr      x8, [x8, #0x40]
L0063  cbz      x8, L0094
L0064  ldr      w9, [x19, #0x40]
L0065  ldr      w10, [x8, #0x18]
L0066  sub      w1, w9, #1
L0067  cmp      w1, w10
L0068  b.ge     L0080
L0069  ldr      x2, [x24]
L0070  ldr      x23, [x0, #0x58]
L0071  mov      x0, x8
L0072  bl       ext_00039
L0073  cbz      x0, L0094
L0074  cbz      x23, L0094
L0075  ldr      w1, [x0, #0x28]
L0076  mov      w2, #1
L0077  mov      x0, x23
L0078  mov      x3, xzr
L0079  bl       GamePlaySkillCtrl::LearnGongFa
L0080  add      w22, w22, #1
L0081  cmp      w21, w22
L0082  b.ne     L0056
L0083  mov      x0, x19
L0084  ldp      x19, x30, [sp, #0x30]
L0085  ldp      x21, x20, [sp, #0x20]
L0086  ldp      x23, x22, [sp, #0x10]
L0087  ldr      x24, [sp], #0x40
L0088  b        PVPLevelMgr::UpdateLearnGongFaTime
L0089  ldp      x19, x30, [sp, #0x30]
L0090  ldp      x21, x20, [sp, #0x20]
L0091  ldp      x23, x22, [sp, #0x10]
L0092  ldr      x24, [sp], #0x40
L0093  ret
L0094  bl       ext_00011

; 102151  PVPLevelMgr::OnActorKill(killer, victim)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      w8, [x0, #0x20]
L0003  mov      x19, x1
L0004  mov      x20, x0
L0005  add      w8, w8, #1
L0006  str      w8, [x0, #0x20]
L0007  bl       PVPLevelMgr::AddActorKill
L0008  mov      x1, x19
L0009  ldp      x19, x30, [sp, #0x10]
L0010  mov      x0, x20
L0011  ldr      x20, [sp], #0x20
L0012  b        PVPLevelMgr::ProcessMultKillEffect

; 102152  PVPLevelMgr::ProcessMultKillEffect(killer)
L0000  sub      sp, sp, #0x150
L0001  stp      x28, x24, [sp, #0x110]
L0002  stp      x23, x22, [sp, #0x120]
L0003  stp      x21, x20, [sp, #0x130]
L0004  stp      x19, x30, [sp, #0x140]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xaf0]
L0007  mov      x21, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0021
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0x470]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x688]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0xaf0]
L0021  ldr      w8, [x19, #0x20]
L0022  adrp     x24, ext_00001
L0023  adrp     x23, ext_00001
L0024  ldr      x24, [x24, #0x698]
L0025  ldr      x23, [x23, #0x688]
L0026  add      x22, sp, #0xd8
L0027  cmp      w8, #1
L0028  b.ne     L0082
L0029  cbz      x21, L0155
L0030  add      x8, sp, #0xd8
L0031  mov      x0, x21
L0032  mov      x1, xzr
L0033  bl       ActorEntity::get_Position
L0034  ldr      q0, [x22]
L0035  ldr      x8, [sp, #0xe8]
L0036  ldr      x0, [x24]
L0037  str      q0, [sp, #0xf0]
L0038  str      x8, [sp, #0x100]
L0039  ldr      w8, [x0, #0xe0]
L0040  cbnz     w8, L0042
L0041  bl       ext_00016
L0042  mov      w0, wzr
L0043  mov      x1, xzr
L0044  bl       FP::op_Implicit
L0045  mov      x20, x0
L0046  mov      w0, wzr
L0047  mov      x1, xzr
L0048  bl       FP::op_Implicit
L0049  ldr      x3, [x19, #0x48]
L0050  mov      x2, x0
L0051  add      x0, sp, #0xd8
L0052  mov      x1, x20
L0053  mov      x4, xzr
L0054  stp      xzr, xzr, [sp, #0xe0]
L0055  str      xzr, [sp, #0xd8]
L0056  bl       TSVector::.ctor
L0057  ldr      x0, [x23]
L0058  ldr      w8, [x0, #0xe0]
L0059  cbnz     w8, L0061
L0060  bl       ext_00016
L0061  ldr      x8, [sp, #0x100]
L0062  ldr      q0, [sp, #0xf0]
L0063  ldr      q1, [x22]
L0064  ldr      x9, [sp, #0xe8]
L0065  str      x8, [sp, #0xb0]
L0066  add      x8, sp, #0xc0
L0067  add      x0, sp, #0xa0
L0068  add      x1, sp, #0x80
L0069  mov      x2, xzr
L0070  str      q0, [sp, #0xa0]
L0071  str      q1, [sp, #0x80]
L0072  str      x9, [sp, #0x90]
L0073  bl       TSVector::op_Addition
L0074  ldr      q0, [sp, #0xc0]
L0075  ldr      x8, [sp, #0xd0]
L0076  add      x2, sp, #0x60
L0077  mov      w1, #1
L0078  str      q0, [sp, #0x60]
L0079  str      x8, [sp, #0x70]
L0080  mov      x0, x19
L0081  b        L0148
L0082  cbz      x21, L0155
L0083  ldr      x20, [x19, #0x28]
L0084  mov      x0, x21
L0085  mov      x1, xzr
L0086  bl       ActorEntity::get_ActorID
L0087  cbz      x20, L0155
L0088  adrp     x8, ext_00202
L0089  ldr      x8, [x8, #0x470]
L0090  mov      w1, w0
L0091  mov      x0, x20
L0092  ldr      x2, [x8]
L0093  bl       ext_00463
L0094  cmp      w0, #2
L0095  b.lt     L0149
L0096  mov      w20, w0
L0097  add      x8, sp, #0xd8
L0098  mov      x0, x21
L0099  mov      x1, xzr
L0100  bl       ActorEntity::get_Position
L0101  ldr      q0, [x22]
L0102  ldr      x8, [sp, #0xe8]
L0103  ldr      x0, [x24]
L0104  str      q0, [sp, #0xf0]
L0105  str      x8, [sp, #0x100]
L0106  ldr      w8, [x0, #0xe0]
L0107  cbnz     w8, L0109
L0108  bl       ext_00016
L0109  mov      w0, wzr
L0110  mov      x1, xzr
L0111  bl       FP::op_Implicit
L0112  mov      x21, x0
L0113  mov      w0, wzr
L0114  mov      x1, xzr
L0115  bl       FP::op_Implicit
L0116  ldr      x3, [x19, #0x48]
L0117  mov      x2, x0
L0118  add      x0, sp, #0xd8
L0119  mov      x1, x21
L0120  mov      x4, xzr
L0121  stp      xzr, xzr, [sp, #0xe0]
L0122  str      xzr, [sp, #0xd8]
L0123  bl       TSVector::.ctor
L0124  ldr      x0, [x23]
L0125  ldr      w8, [x0, #0xe0]
L0126  cbnz     w8, L0128
L0127  bl       ext_00016
L0128  ldr      x8, [sp, #0x100]
L0129  ldr      q0, [sp, #0xf0]
L0130  ldr      q1, [x22]
L0131  ldr      x9, [sp, #0xe8]
L0132  str      x8, [sp, #0x50]
L0133  add      x8, sp, #0xc0
L0134  add      x0, sp, #0x40
L0135  add      x1, sp, #0x20
L0136  mov      x2, xzr
L0137  str      q0, [sp, #0x40]
L0138  str      q1, [sp, #0x20]
L0139  str      x9, [sp, #0x30]
L0140  bl       TSVector::op_Addition
L0141  ldr      q0, [sp, #0xc0]
L0142  ldr      x8, [sp, #0xd0]
L0143  mov      x2, sp
L0144  mov      x0, x19
L0145  mov      w1, w20
L0146  str      q0, [sp]
L0147  str      x8, [sp, #0x10]
L0148  bl       PVPLevelMgr::ShowPVPMultKillEffect
L0149  ldp      x19, x30, [sp, #0x140]
L0150  ldp      x21, x20, [sp, #0x130]
L0151  ldp      x23, x22, [sp, #0x120]
L0152  ldp      x28, x24, [sp, #0x110]
L0153  add      sp, sp, #0x150
L0154  ret
L0155  bl       ext_00011

; 102153  PVPLevelMgr::AddActorKill(killer)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xaf1]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0021
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0x460]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0x468]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0x470]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0x478]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x21, #0xaf1]
L0021  cbz      x19, L0065
L0022  ldr      x21, [x20, #0x28]
L0023  mov      x0, x19
L0024  mov      x1, xzr
L0025  bl       ActorEntity::get_ActorID
L0026  cbz      x21, L0065
L0027  adrp     x8, ext_00202
L0028  ldr      x8, [x8, #0x468]
L0029  mov      w1, w0
L0030  mov      x0, x21
L0031  ldr      x2, [x8]
L0032  bl       ext_00462
L0033  ldr      x20, [x20, #0x28]
L0034  mov      w21, w0
L0035  mov      x0, x19
L0036  mov      x1, xzr
L0037  bl       ActorEntity::get_ActorID
L0038  cbz      x20, L0065
L0039  mov      w19, w0
L0040  tbz      w21, #0, L0056
L0041  adrp     x8, ext_00202
L0042  ldr      x8, [x8, #0x470]
L0043  adrp     x21, ext_00202
L0044  mov      x0, x20
L0045  mov      w1, w19
L0046  ldr      x2, [x8]
L0047  ldr      x21, [x21, #0x478]
L0048  bl       ext_00463
L0049  ldr      x3, [x21]
L0050  mov      w1, w19
L0051  ldp      x19, x30, [sp, #0x10]
L0052  add      w2, w0, #1
L0053  mov      x0, x20
L0054  ldp      x21, x20, [sp], #0x20
L0055  b        ext_00229
L0056  adrp     x8, ext_00202
L0057  ldr      x8, [x8, #0x460]
L0058  mov      w1, w19
L0059  ldp      x19, x30, [sp, #0x10]
L0060  mov      w2, #1
L0061  ldr      x3, [x8]
L0062  mov      x0, x20
L0063  ldp      x21, x20, [sp], #0x20
L0064  b        ext_00464
L0065  bl       ext_00011

; 102154  PVPLevelMgr::UpdateLearnGongFaTime()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x21, ext_00001
L0005  ldrb     w8, [x20, #0xaf2]
L0006  ldr      x21, [x21, #0x990]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x990]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0xda8]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00202
L0019  ldr      x0, [x0, #0xdb0]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x20, #0xaf2]
L0023  ldr      x0, [x21]
L0024  bl       ext_00030
L0025  cbz      x0, L0092
L0026  adrp     x21, ext_00001
L0027  ldr      x21, [x21, #0x698]
L0028  mov      x1, xzr
L0029  bl       PVPConfigMgr::GetPvpGongFaBattleConfigList
L0030  mov      x20, x0
L0031  ldr      x0, [x21]
L0032  add      x21, x19, #0x58
L0033  ldr      w8, [x0, #0xe0]
L0034  cbnz     w8, L0036
L0035  bl       ext_00016
L0036  mov      x0, x21
L0037  mov      x1, xzr
L0038  bl       FP::AsInt
L0039  cbz      x20, L0092
L0040  ldr      w8, [x20, #0x18]
L0041  cmp      w8, #1
L0042  b.lt     L0070
L0043  adrp     x23, ext_00202
L0044  ldr      x23, [x23, #0xdb0]
L0045  mov      w21, w0
L0046  mov      w22, wzr
L0047  ldr      x2, [x23]
L0048  mov      x0, x20
L0049  mov      w1, w22
L0050  bl       ext_00039
L0051  cbz      x0, L0092
L0052  ldr      w8, [x0, #0x14]
L0053  ldr      w9, [x19, #0x3c]
L0054  add      w8, w8, w21
L0055  cmp      w8, w9
L0056  b.lt     L0066
L0057  ldr      x2, [x23]
L0058  mov      x0, x20
L0059  mov      w1, w22
L0060  bl       ext_00039
L0061  cbz      x0, L0092
L0062  ldrb     w8, [x0, #0x10]
L0063  ldr      w9, [x19, #0x40]
L0064  cmp      w9, w8
L0065  b.lt     L0073
L0066  ldr      w8, [x20, #0x18]
L0067  add      w22, w22, #1
L0068  cmp      w22, w8
L0069  b.lt     L0047
L0070  mov      w8, #0x3e7
L0071  str      w8, [x19, #0x3c]
L0072  b        L0088
L0073  ldr      x2, [x23]
L0074  mov      x0, x20
L0075  mov      w1, w22
L0076  bl       ext_00039
L0077  cbz      x0, L0092
L0078  ldr      w8, [x0, #0x14]
L0079  mov      x0, x20
L0080  mov      w1, w22
L0081  add      w8, w8, w21
L0082  str      w8, [x19, #0x3c]
L0083  ldr      x2, [x23]
L0084  bl       ext_00039
L0085  cbz      x0, L0092
L0086  ldrb     w8, [x0, #0x10]
L0087  str      w8, [x19, #0x40]
L0088  ldp      x19, x30, [sp, #0x20]
L0089  ldp      x21, x20, [sp, #0x10]
L0090  ldp      x23, x22, [sp], #0x30
L0091  ret
L0092  bl       ext_00011

; 102155  PVPLevelMgr::ShowPVPStartEffect()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00191
L0004  ldrb     w8, [x21, #0xaf3]
L0005  ldr      x20, [x20, #0x9b8]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0xdb8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0x9b8]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xaf3]
L0016  ldr      x0, [x20]
L0017  adrp     x20, ext_00202
L0018  ldr      w8, [x0, #0xe0]
L0019  ldr      x20, [x20, #0xdb8]
L0020  cbnz     w8, L0022
L0021  bl       ext_00016
L0022  ldr      x1, [x20]
L0023  mov      w0, #0x41b
L0024  bl       ext_00258
L0025  cbz      x0, L0037
L0026  str      wzr, [x0, #0x10]
L0027  mov      x2, x0
L0028  ldr      x0, [x19, #0x10]
L0029  cbz      x0, L0037
L0030  ldp      x19, x30, [sp, #0x10]
L0031  mov      w1, #0x41b
L0032  mov      w3, #1
L0033  mov      w4, wzr
L0034  mov      x5, xzr
L0035  ldp      x21, x20, [sp], #0x20
L0036  b        Entity::SendVisualEvent
L0037  bl       ext_00011

; 102156  PVPLevelMgr::ShowPVPBerserkModeEffect()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00191
L0004  ldrb     w8, [x21, #0xaf4]
L0005  ldr      x20, [x20, #0x9b8]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0xdb8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0x9b8]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xaf4]
L0016  ldr      x0, [x20]
L0017  adrp     x20, ext_00202
L0018  ldr      w8, [x0, #0xe0]
L0019  ldr      x20, [x20, #0xdb8]
L0020  cbnz     w8, L0022
L0021  bl       ext_00016
L0022  ldr      x1, [x20]
L0023  mov      w0, #0x41b
L0024  bl       ext_00258
L0025  cbz      x0, L0038
L0026  mov      w8, #6
L0027  str      w8, [x0, #0x10]
L0028  mov      x2, x0
L0029  ldr      x0, [x19, #0x10]
L0030  cbz      x0, L0038
L0031  ldp      x19, x30, [sp, #0x10]
L0032  mov      w1, #0x41b
L0033  mov      w3, #1
L0034  mov      w4, wzr
L0035  mov      x5, xzr
L0036  ldp      x21, x20, [sp], #0x20
L0037  b        Entity::SendVisualEvent
L0038  bl       ext_00011

; 102157  PVPLevelMgr::ShowPVPMultKillEffect(multKillCnt, pos)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00000
L0004  adrp     x22, ext_00191
L0005  ldrb     w8, [x23, #0xaf5]
L0006  ldr      x22, [x22, #0x9b8]
L0007  mov      x20, x2
L0008  mov      w21, w1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0xdb8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0x9b8]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x23, #0xaf5]
L0019  ldr      x0, [x22]
L0020  adrp     x22, ext_00202
L0021  ldr      w8, [x0, #0xe0]
L0022  ldr      x22, [x22, #0xdb8]
L0023  cbnz     w8, L0025
L0024  bl       ext_00016
L0025  ldr      x1, [x22]
L0026  mov      w0, #0x41b
L0027  bl       ext_00258
L0028  cbz      x0, L0045
L0029  str      w21, [x0, #0x10]
L0030  ldr      x8, [x20, #0x10]
L0031  ldr      q0, [x20]
L0032  mov      x2, x0
L0033  str      x8, [x0, #0x28]
L0034  stur     q0, [x0, #0x18]
L0035  ldr      x0, [x19, #0x10]
L0036  cbz      x0, L0045
L0037  ldp      x19, x30, [sp, #0x20]
L0038  ldp      x21, x20, [sp, #0x10]
L0039  mov      w1, #0x41b
L0040  mov      w3, #1
L0041  mov      w4, wzr
L0042  mov      x5, xzr
L0043  ldp      x23, x22, [sp], #0x30
L0044  b        Entity::SendVisualEvent
L0045  bl       ext_00011
