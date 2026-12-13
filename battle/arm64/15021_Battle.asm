; 101027  Battle::get_Context()
L0000  ldr      x0, [x0, #0x10]
L0001  ret

; 101028  Battle::get_BattleStep()
L0000  ldr      x0, [x0, #0x18]
L0001  ret

; 101029  Battle::get_CurBattleType()
L0000  ldr      w0, [x0, #0x38]
L0001  ret

; 101030  Battle::.ctor(context)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_00000
L0005  adrp     x25, ext_00191
L0006  adrp     x21, ext_00191
L0007  adrp     x23, ext_00191
L0008  adrp     x22, ext_00191
L0009  ldrb     w8, [x24, #0x89d]
L0010  ldr      x25, [x25, #0xab8]
L0011  ldr      x21, [x21, #0xac0]
L0012  ldr      x23, [x23, #0xac8]
L0013  ldr      x22, [x22, #0xad0]
L0014  mov      x19, x1
L0015  mov      x20, x0
L0016  tbnz     w8, #0, L0031
L0017  adrp     x0, ext_00191
L0018  ldr      x0, [x0, #0xad0]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00191
L0021  ldr      x0, [x0, #0xac8]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00191
L0024  ldr      x0, [x0, #0xac0]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00191
L0027  ldr      x0, [x0, #0xab8]
L0028  bl       ext_00002
L0029  mov      w8, #1
L0030  strb     w8, [x24, #0x89d]
L0031  ldr      x0, [x25]
L0032  bl       ext_00004
L0033  ldr      x1, [x21]
L0034  mov      x21, x0
L0035  bl       ext_00055
L0036  str      x21, [x20, #0x28]
L0037  ldr      x0, [x23]
L0038  bl       ext_00004
L0039  mov      x1, xzr
L0040  mov      x21, x0
L0041  bl       InputCmdDataSet::.ctor
L0042  str      x21, [x20, #0x40]
L0043  ldr      x0, [x22]
L0044  bl       ext_00004
L0045  mov      x1, xzr
L0046  mov      x21, x0
L0047  bl       BattleRuntimeCheckSnap::.ctor
L0048  mov      x0, x20
L0049  mov      x1, xzr
L0050  str      x21, [x20, #0x48]
L0051  bl       ext_00015
L0052  str      x19, [x20, #0x10]
L0053  ldp      x19, x30, [sp, #0x30]
L0054  ldp      x21, x20, [sp, #0x20]
L0055  ldp      x23, x22, [sp, #0x10]
L0056  ldp      x25, x24, [sp], #0x40
L0057  ret

; 101031  Battle::Destroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00191
L0004  ldrb     w8, [x20, #0x89e]
L0005  ldr      x21, [x21, #0xad8]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0xad8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xae0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0xae8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00191
L0018  ldr      x0, [x0, #0xaf0]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x20, #0x89e]
L0022  ldr      x0, [x21]
L0023  bl       ext_00030
L0024  cbz      x0, L0051
L0025  bl       BattleCfgMgr::DestroyBattleCfg
L0026  ldr      x8, [x19, #0x10]
L0027  cbz      x8, L0051
L0028  mov      w9, #1
L0029  strb     w9, [x8, #0xa8]
L0030  ldr      x0, [x19, #0x20]
L0031  cbz      x0, L0034
L0032  mov      x1, xzr
L0033  bl       BattleLevelLogic::Destroy
L0034  ldr      x0, [x19, #0x28]
L0035  cbz      x0, L0051
L0036  adrp     x21, ext_00191
L0037  ldr      x21, [x21, #0xaf0]
L0038  mov      w20, wzr
L0039  ldr      w2, [x0, #0x18]
L0040  cmp      w20, w2
L0041  b.ge     L0052
L0042  ldr      x2, [x21]
L0043  mov      w1, w20
L0044  bl       ext_00039
L0045  cbz      x0, L0051
L0046  mov      x1, xzr
L0047  bl       BattleSystem::Destroy
L0048  ldr      x0, [x19, #0x28]
L0049  add      w20, w20, #1
L0050  cbnz     x0, L0039
L0051  bl       ext_00011
L0052  ldr      w8, [x0, #0x1c]
L0053  cmp      w2, #1
L0054  add      w8, w8, #1
L0055  stp      wzr, w8, [x0, #0x18]
L0056  b.lt     L0063
L0057  ldr      x0, [x0, #0x10]
L0058  ldp      x19, x30, [sp, #0x10]
L0059  mov      w1, wzr
L0060  mov      x3, xzr
L0061  ldp      x21, x20, [sp], #0x20
L0062  b        ext_00059
L0063  ldp      x19, x30, [sp, #0x10]
L0064  ldp      x21, x20, [sp], #0x20
L0065  ret

; 101032  Battle::Create()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x21, ext_00191
L0005  ldrb     w8, [x20, #0x89f]
L0006  ldr      x21, [x21, #0xaf8]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0035
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xb00]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00191
L0013  ldr      x0, [x0, #0xb08]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00191
L0016  ldr      x0, [x0, #0xb10]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00191
L0019  ldr      x0, [x0, #0xaf8]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00191
L0022  ldr      x0, [x0, #0xb18]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00191
L0025  ldr      x0, [x0, #0xb20]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00001
L0028  ldr      x0, [x0, #0xdf0]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00191
L0031  ldr      x0, [x0, #0xb28]
L0032  bl       ext_00002
L0033  mov      w8, #1
L0034  strb     w8, [x20, #0x89f]
L0035  ldr      x0, [x21]
L0036  bl       ext_00004
L0037  mov      x1, xzr
L0038  mov      x20, x0
L0039  bl       FTimerMgr::.ctor
L0040  mov      x0, x19
L0041  mov      x1, x20
L0042  bl       Battle::AddSystem
L0043  ldr      x8, [x19, #0x10]
L0044  cbz      x8, L0141
L0045  adrp     x9, ext_00191
L0046  ldr      x9, [x9, #0xb00]
L0047  str      x20, [x8, #0x58]
L0048  ldr      x0, [x9]
L0049  bl       ext_00004
L0050  mov      x1, xzr
L0051  mov      x20, x0
L0052  bl       ActorEntityMgr::.ctor
L0053  mov      x0, x19
L0054  mov      x1, x20
L0055  bl       Battle::AddSystem
L0056  ldr      x8, [x19, #0x10]
L0057  cbz      x8, L0141
L0058  adrp     x9, ext_00191
L0059  ldr      x9, [x9, #0xb18]
L0060  str      x20, [x8, #0x40]
L0061  ldr      x0, [x9]
L0062  bl       ext_00004
L0063  mov      x1, xzr
L0064  mov      x21, x0
L0065  bl       PlayerManager::.ctor
L0066  mov      x0, x19
L0067  mov      x1, x21
L0068  bl       Battle::AddSystem
L0069  ldr      x20, [x19, #0x10]
L0070  cbz      x20, L0141
L0071  adrp     x8, ext_00001
L0072  ldr      x8, [x8, #0xdf0]
L0073  str      x21, [x20, #0x38]
L0074  adrp     x22, ext_00191
L0075  ldr      x0, [x8]
L0076  ldr      x22, [x22, #0xb28]
L0077  bl       ext_00004
L0078  mov      x1, x20
L0079  mov      x2, xzr
L0080  mov      x21, x0
L0081  bl       SkillDamageHelper::.ctor
L0082  str      x21, [x20, #0x60]
L0083  ldr      x0, [x22]
L0084  ldr      x20, [x19, #0x10]
L0085  bl       ext_00004
L0086  mov      x1, x20
L0087  mov      x2, xzr
L0088  mov      x21, x0
L0089  bl       SkillShootUtil::.ctor
L0090  cbz      x20, L0141
L0091  adrp     x8, ext_00191
L0092  ldr      x8, [x8, #0xb10]
L0093  str      x21, [x20, #0x68]
L0094  ldr      x0, [x8]
L0095  bl       ext_00004
L0096  mov      x1, xzr
L0097  mov      x20, x0
L0098  bl       BulletMgr::.ctor
L0099  mov      x0, x19
L0100  mov      x1, x20
L0101  bl       Battle::AddSystem
L0102  ldr      x8, [x19, #0x10]
L0103  cbz      x8, L0141
L0104  adrp     x9, ext_00191
L0105  ldr      x9, [x9, #0xb08]
L0106  str      x20, [x8, #0x70]
L0107  adrp     x21, ext_00191
L0108  ldr      x0, [x9]
L0109  ldr      x21, [x21, #0xb20]
L0110  bl       ext_00004
L0111  mov      x1, xzr
L0112  mov      x20, x0
L0113  bl       BattleGmMgr::.ctor
L0114  mov      x0, x19
L0115  mov      x1, x20
L0116  bl       Battle::AddSystem
L0117  str      x20, [x19, #0x30]
L0118  ldr      x0, [x21]
L0119  bl       ext_00004
L0120  mov      x1, xzr
L0121  mov      x20, x0
L0122  bl       ProfilerSnapManager::.ctor
L0123  mov      x0, x19
L0124  mov      x1, x20
L0125  bl       Battle::AddSystem
L0126  ldr      x8, [x19, #0x10]
L0127  cbz      x8, L0141
L0128  mov      x0, x19
L0129  str      x20, [x8, #0xb8]
L0130  bl       Battle::CallSystemInit
L0131  tbz      w0, #0, L0134
L0132  mov      w0, #1
L0133  b        L0137
L0134  mov      x0, x19
L0135  bl       Battle::Destroy
L0136  mov      w0, wzr
L0137  ldp      x19, x30, [sp, #0x20]
L0138  ldp      x21, x20, [sp, #0x10]
L0139  ldr      x22, [sp], #0x30
L0140  ret
L0141  bl       ext_00011

; 101033  Battle::IsSkillEditor()
L0000  ldr      x8, [x0, #0x10]
L0001  cbz      x8, L0006
L0002  ldrb     w8, [x8, #0x50]
L0003  cmp      w8, #0
L0004  cset     w0, ne
L0005  ret
L0006  mov      w0, wzr
L0007  ret

; 101034  Battle::DoStartLevel(startParam)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x8a0]
L0006  mov      x20, x1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0038
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xb38]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00191
L0013  ldr      x0, [x0, #0xb40]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00191
L0016  ldr      x0, [x0, #0xb48]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x698]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0xa50]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00191
L0025  ldr      x0, [x0, #0xb50]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00191
L0028  ldr      x0, [x0, #0xb58]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00191
L0031  ldr      x0, [x0, #0xb60]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00191
L0034  ldr      x0, [x0, #0xb68]
L0035  bl       ext_00002
L0036  mov      w8, #1
L0037  strb     w8, [x21, #0x8a0]
L0038  cbz      x20, L0251
L0039  ldr      w8, [x20, #0x14]
L0040  ldr      x23, [x19, #0x10]
L0041  str      w8, [x19, #0x38]
L0042  ldrb     w9, [x20, #0x10]
L0043  strb     w9, [x19, #0x50]
L0044  ldrb     w9, [x20, #0x8c]
L0045  strb     w9, [x19, #0x51]
L0046  cbz      x23, L0251
L0047  adrp     x9, ext_00001
L0048  ldr      x9, [x9, #0xa50]
L0049  cmp      w8, #0x63
L0050  cset     w8, eq
L0051  strb     w8, [x23, #0x50]
L0052  ldr      x0, [x9]
L0053  ldp      x22, x21, [x20, #0x40]
L0054  ldr      w8, [x0, #0xe0]
L0055  cbnz     w8, L0057
L0056  bl       ext_00016
L0057  adrp     x24, ext_00001
L0058  ldr      x24, [x24, #0x698]
L0059  mov      x0, x22
L0060  mov      x1, x21
L0061  mov      x2, xzr
L0062  bl       Int128::op_Explicit
L0063  str      x0, [x23, #0x88]
L0064  ldr      x21, [x20, #0x80]
L0065  ldr      x23, [x19, #0x10]
L0066  cbz      x21, L0096
L0067  adrp     x8, ext_00191
L0068  ldr      x8, [x8, #0xb48]
L0069  ldr      x0, [x8]
L0070  ldr      w8, [x0, #0xe0]
L0071  cbnz     w8, L0073
L0072  bl       ext_00016
L0073  mov      x0, x21
L0074  mov      x1, xzr
L0075  bl       ext_00356
L0076  mov      x21, x0
L0077  ldr      x0, [x24]
L0078  mov      x22, x1
L0079  ldr      w8, [x0, #0xe0]
L0080  cbnz     w8, L0082
L0081  bl       ext_00016
L0082  mov      x0, x21
L0083  mov      x1, x22
L0084  mov      x2, xzr
L0085  bl       FP::op_Explicit
L0086  mov      x21, x0
L0087  mov      w0, #0x2710
L0088  mov      x1, xzr
L0089  bl       FP::op_Implicit
L0090  mov      x1, x0
L0091  mov      x0, x21
L0092  mov      x2, xzr
L0093  bl       FP::op_Division
L0094  cbnz     x23, L0104
L0095  b        L0251
L0096  ldr      x0, [x24]
L0097  ldr      w8, [x0, #0xe0]
L0098  cbnz     w8, L0100
L0099  bl       ext_00016
L0100  mov      w0, #1
L0101  mov      x1, xzr
L0102  bl       FP::op_Implicit
L0103  cbz      x23, L0251
L0104  str      x0, [x23, #0x90]
L0105  ldr      w9, [x20, #0x14]
L0106  adrp     x23, ext_00191
L0107  adrp     x24, ext_00191
L0108  ldr      x23, [x23, #0xb60]
L0109  ldr      x24, [x24, #0xb40]
L0110  sub      w8, w9, #2
L0111  cmp      w8, #0x1a
L0112  b.hi     L0197
L0113  adrp     x9, ext_00114
L0114  add      x9, x9, #0x79d
L0115  adr      x10, L0119
L0116  ldrb     w11, [x9, x8]
L0117  add      x10, x10, x11, lsl #2
L0118  br       x10
L0119  ldr      x0, [x23]
L0120  ldr      x22, [x19, #0x10]
L0121  bl       ext_00004
L0122  mov      x1, x22
L0123  mov      x2, xzr
L0124  mov      x21, x0
L0125  bl       PVPLevelLogic::.ctor
L0126  cbnz     x21, L0147
L0127  b        L0231
L0128  adrp     x8, ext_00191
L0129  ldr      x8, [x8, #0xb50]
L0130  ldr      x22, [x19, #0x10]
L0131  ldr      x0, [x8]
L0132  bl       ext_00004
L0133  mov      x1, x22
L0134  mov      x2, xzr
L0135  mov      x21, x0
L0136  bl       MysticalGrottoLevelLogic::.ctor
L0137  cbnz     x21, L0147
L0138  b        L0231
L0139  ldr      x0, [x24]
L0140  ldr      x22, [x19, #0x10]
L0141  bl       ext_00004
L0142  mov      x1, x22
L0143  mov      x2, xzr
L0144  mov      x21, x0
L0145  bl       BattleWorldBossLogic::.ctor
L0146  cbz      x21, L0231
L0147  mov      x0, x21
L0148  mov      x1, x19
L0149  mov      x2, xzr
L0150  bl       BattleLevelLogic::Init
L0151  tbz      w0, #0, L0231
L0152  ldr      x8, [x21]
L0153  mov      x0, x21
L0154  mov      x1, x20
L0155  ldp      x9, x2, [x8, #0x1a8]
L0156  blr      x9
L0157  tbz      w0, #0, L0231
L0158  ldr      x8, [x19, #0x10]
L0159  cbz      x8, L0251
L0160  str      x21, [x8, #0x78]
L0161  str      x21, [x19, #0x20]
L0162  ldr      x0, [x8, #0x38]
L0163  cbz      x0, L0251
L0164  ldr      x1, [x20, #0x90]
L0165  mov      w2, #1
L0166  mov      x3, xzr
L0167  bl       PlayerManager::CreateBattlePlayer
L0168  ldr      x8, [x21]
L0169  ldr      x10, [x24]
L0170  ldrb     w9, [x8, #0x130]
L0171  ldrb     w11, [x10, #0x130]
L0172  cmp      w9, w11
L0173  b.lo     L0179
L0174  ldr      x12, [x8, #0xc8]
L0175  add      x11, x12, x11, lsl #3
L0176  ldur     x11, [x11, #-8]
L0177  cmp      x11, x10
L0178  b.eq     L0237
L0179  ldr      x10, [x23]
L0180  ldrb     w11, [x10, #0x130]
L0181  cmp      w9, w11
L0182  b.lo     L0241
L0183  ldr      x8, [x8, #0xc8]
L0184  add      x8, x8, x11, lsl #3
L0185  ldur     x8, [x8, #-8]
L0186  cmp      x8, x10
L0187  b.ne     L0241
L0188  ldr      x1, [x20, #0x98]
L0189  mov      x0, x21
L0190  mov      x2, xzr
L0191  bl       PVPLevelLogic::LoadVirtualPlayer
L0192  mov      x0, x21
L0193  mov      x1, x20
L0194  mov      x2, xzr
L0195  bl       PVPLevelLogic::SetHpRatioIndex
L0196  b        L0241
L0197  cmp      w9, #0x63
L0198  b.ne     L0210
L0199  adrp     x8, ext_00191
L0200  ldr      x8, [x8, #0xb38]
L0201  ldr      x22, [x19, #0x10]
L0202  ldr      x0, [x8]
L0203  bl       ext_00004
L0204  mov      x1, x22
L0205  mov      x2, xzr
L0206  mov      x21, x0
L0207  bl       BattleSkillEditorLogic::.ctor
L0208  cbnz     x21, L0147
L0209  b        L0231
L0210  adrp     x8, ext_00191
L0211  ldr      x8, [x8, #0xb58]
L0212  ldr      x22, [x19, #0x10]
L0213  ldr      x0, [x8]
L0214  bl       ext_00004
L0215  mov      x1, x22
L0216  mov      x2, xzr
L0217  mov      x21, x0
L0218  bl       NormalLevelLogic::.ctor
L0219  cbnz     x21, L0147
L0220  b        L0231
L0221  adrp     x8, ext_00191
L0222  ldr      x8, [x8, #0xb68]
L0223  ldr      x22, [x19, #0x10]
L0224  ldr      x0, [x8]
L0225  bl       ext_00004
L0226  mov      x1, x22
L0227  mov      x2, xzr
L0228  mov      x21, x0
L0229  bl       SmallGameLevelLogic::.ctor
L0230  cbnz     x21, L0147
L0231  mov      w0, wzr
L0232  ldp      x19, x30, [sp, #0x30]
L0233  ldp      x21, x20, [sp, #0x20]
L0234  ldp      x23, x22, [sp, #0x10]
L0235  ldr      x24, [sp], #0x40
L0236  ret
L0237  ldr      x0, [x21, #0xa8]
L0238  cbz      x0, L0251
L0239  mov      x1, xzr
L0240  bl       WorldBossDamageMgr::LoadPlayer
L0241  ldr      x0, [x19, #0x20]
L0242  cbz      x0, L0251
L0243  mov      x1, xzr
L0244  bl       BattleLevelLogic::AfterCreateBattlePlayer
L0245  ldr      x0, [x19, #0x20]
L0246  cbz      x0, L0251
L0247  mov      x1, xzr
L0248  bl       BattleLevelLogic::GameStart
L0249  mov      w0, #1
L0250  b        L0232
L0251  bl       ext_00011

; 101035  Battle::AddSystem(system)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x8a1]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00191
L0008  ldr      x0, [x0, #0xb30]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x8a1]
L0012  ldr      x0, [x20, #0x28]
L0013  cbz      x0, L0040
L0014  adrp     x9, ext_00191
L0015  ldr      x9, [x9, #0xb30]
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

; 101036  Battle::CallSystemInit()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x8a2]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00191
L0007  ldr      x0, [x0, #0xae8]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xaf0]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0x8a2]
L0014  ldr      x0, [x19, #0x28]
L0015  cbz      x0, L0033
L0016  adrp     x21, ext_00191
L0017  ldr      x21, [x21, #0xaf0]
L0018  mov      w20, wzr
L0019  ldr      w8, [x0, #0x18]
L0020  cmp      w20, w8
L0021  b.ge     L0034
L0022  ldr      x2, [x21]
L0023  mov      w1, w20
L0024  bl       ext_00039
L0025  cbz      x0, L0033
L0026  mov      x1, x19
L0027  mov      x2, xzr
L0028  bl       BattleSystem::Init
L0029  tbz      w0, #0, L0036
L0030  ldr      x0, [x19, #0x28]
L0031  add      w20, w20, #1
L0032  cbnz     x0, L0019
L0033  bl       ext_00011
L0034  mov      w0, #1
L0035  b        L0037
L0036  mov      w0, wzr
L0037  ldp      x19, x30, [sp, #0x10]
L0038  ldp      x21, x20, [sp], #0x20
L0039  ret

; 101037  Battle::IsStartBattle()
L0000  ldr      x8, [x0, #0x20]
L0001  cmp      x8, #0
L0002  cset     w0, ne
L0003  ret

; 101038  Battle::get_HasBattleProcessFinish()
L0000  ldrb     w0, [x0, #0x3c]
L0001  ret

; 101039  Battle::get_InputSet()
L0000  ldr      x0, [x0, #0x40]
L0001  ret

; 101040  Battle::FixedUpdate(frameId)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x8a3]
L0006  mov      w20, w1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0029
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xae8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00191
L0013  ldr      x0, [x0, #0xb70]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xcb0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00191
L0019  ldr      x0, [x0, #0xaf0]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0xcb8]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00191
L0025  ldr      x0, [x0, #0xb78]
L0026  bl       ext_00002
L0027  mov      w8, #1
L0028  strb     w8, [x21, #0x8a3]
L0029  ldrb     w8, [x19, #0x3c]
L0030  cbnz     w8, L0123
L0031  ldr      x0, [x19, #0x28]
L0032  str      w20, [x19, #0x54]
L0033  cbz      x0, L0146
L0034  adrp     x22, ext_00191
L0035  adrp     x24, ext_00191
L0036  adrp     x25, ext_00001
L0037  ldr      x22, [x22, #0xaf0]
L0038  ldr      x24, [x24, #0xb78]
L0039  ldr      x25, [x25, #0xcb8]
L0040  mov      w21, wzr
L0041  ldr      w8, [x0, #0x18]
L0042  cmp      w21, w8
L0043  b.ge     L0054
L0044  ldr      x2, [x22]
L0045  mov      w1, w21
L0046  bl       ext_00039
L0047  cbz      x0, L0146
L0048  mov      x1, xzr
L0049  bl       BattleSystem::CallFixedUpdate
L0050  ldr      x0, [x19, #0x28]
L0051  add      w21, w21, #1
L0052  cbnz     x0, L0041
L0053  b        L0146
L0054  ldr      x0, [x19, #0x20]
L0055  cbz      x0, L0146
L0056  mov      x1, xzr
L0057  bl       BattleLevelLogic::Update
L0058  ldrb     w8, [x19, #0x50]
L0059  cbz      w8, L0070
L0060  ldrb     w8, [x19, #0x3c]
L0061  cbnz     w8, L0070
L0062  ldr      x8, [x19, #0x10]
L0063  cbz      x8, L0146
L0064  ldr      x0, [x8, #0x48]
L0065  cbz      x0, L0146
L0066  ldr      x1, [x19, #0x40]
L0067  mov      w2, w20
L0068  mov      x3, xzr
L0069  bl       BattleInput::CollectFrameInputSet
L0070  ldrb     w8, [x19, #0x51]
L0071  cbz      w8, L0121
L0072  ldr      x8, [x19, #0x10]
L0073  cbz      x8, L0146
L0074  ldr      x9, [x8, #0x40]
L0075  cbz      x9, L0146
L0076  ldr      x22, [x9, #0x20]
L0077  cbz      x22, L0146
L0078  ldr      w9, [x22, #0x18]
L0079  ldr      x21, [x8, #0xb8]
L0080  cmp      w9, #1
L0081  b.lt     L0097
L0082  mov      w23, wzr
L0083  ldr      x2, [x25]
L0084  mov      x0, x22
L0085  mov      w1, w23
L0086  bl       ext_00039
L0087  cbz      x21, L0146
L0088  mov      x2, x0
L0089  mov      x0, x21
L0090  mov      w1, w20
L0091  mov      x3, xzr
L0092  bl       ProfilerSnapManager::AddEntity
L0093  ldr      w8, [x22, #0x18]
L0094  add      w23, w23, #1
L0095  cmp      w23, w8
L0096  b.lt     L0083
L0097  ldr      x8, [x19, #0x10]
L0098  cbz      x8, L0146
L0099  ldr      x8, [x8, #0x70]
L0100  cbz      x8, L0146
L0101  ldr      x22, [x8, #0x18]
L0102  cbz      x22, L0146
L0103  ldr      w8, [x22, #0x18]
L0104  cmp      w8, #1
L0105  b.lt     L0121
L0106  mov      w23, wzr
L0107  ldr      x2, [x24]
L0108  mov      x0, x22
L0109  mov      w1, w23
L0110  bl       ext_00039
L0111  cbz      x21, L0146
L0112  mov      x2, x0
L0113  mov      x0, x21
L0114  mov      w1, w20
L0115  mov      x3, xzr
L0116  bl       ProfilerSnapManager::AddEntity
L0117  ldr      w8, [x22, #0x18]
L0118  add      w23, w23, #1
L0119  cmp      w23, w8
L0120  b.lt     L0107
L0121  ldrb     w8, [x19, #0x3c]
L0122  cbz      w8, L0128
L0123  ldp      x19, x30, [sp, #0x30]
L0124  ldp      x21, x20, [sp, #0x20]
L0125  ldp      x23, x22, [sp, #0x10]
L0126  ldp      x25, x24, [sp], #0x40
L0127  ret
L0128  ldr      x8, [x19, #0x10]
L0129  cbz      x8, L0146
L0130  ldrb     w8, [x8, #0xa8]
L0131  cbz      w8, L0123
L0132  mov      w8, #1
L0133  mov      x0, x19
L0134  strb     w8, [x19, #0x3c]
L0135  bl       Battle::RefreshSnap
L0136  ldr      x0, [x19, #0x20]
L0137  cbz      x0, L0123
L0138  ldr      x8, [x0]
L0139  ldp      x19, x30, [sp, #0x30]
L0140  ldp      x21, x20, [sp, #0x20]
L0141  ldp      x23, x22, [sp, #0x10]
L0142  ldr      x2, [x8, #0x228]
L0143  ldr      x1, [x8, #0x230]
L0144  ldp      x25, x24, [sp], #0x40
L0145  br       x2
L0146  bl       ext_00011

; 101041  Battle::GetCurrSnap()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldrb     w8, [x0, #0x3c]
L0002  mov      x19, x0
L0003  cbnz     w8, L0006
L0004  mov      x0, x19
L0005  bl       Battle::RefreshSnap
L0006  ldr      x0, [x19, #0x48]
L0007  ldp      x19, x30, [sp], #0x10
L0008  ret

; 101042  Battle::ProcessBattleFin(frameId)
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      w8, #1
L0002  mov      x19, x0
L0003  strb     w8, [x0, #0x3c]
L0004  bl       Battle::RefreshSnap
L0005  ldr      x0, [x19, #0x20]
L0006  cbz      x0, L0012
L0007  ldr      x8, [x0]
L0008  ldr      x2, [x8, #0x228]
L0009  ldr      x1, [x8, #0x230]
L0010  ldp      x19, x30, [sp], #0x10
L0011  br       x2
L0012  ldp      x19, x30, [sp], #0x10
L0013  ret

; 101043  Battle::RefreshSnap()
L0000  str      x30, [sp, #-0x10]!
L0001  mov      x1, x0
L0002  ldr      x0, [x0, #0x48]
L0003  cbz      x0, L0007
L0004  mov      x2, xzr
L0005  ldr      x30, [sp], #0x10
L0006  b        BattleRuntimeCheckSnap::Snap
L0007  bl       ext_00011

; 101044  Battle::StartLevel(startParam, input, step)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  cbz      x2, L0027
L0004  mov      x19, x1
L0005  ldr      x1, [x0, #0x10]
L0006  mov      x22, x2
L0007  mov      x21, x0
L0008  mov      x0, x2
L0009  mov      x2, xzr
L0010  mov      x20, x3
L0011  bl       BattleInput::Init
L0012  cbz      x20, L0027
L0013  mov      x0, x20
L0014  mov      x1, x21
L0015  mov      x2, xzr
L0016  bl       BattleStep::Init
L0017  ldr      x8, [x21, #0x10]
L0018  cbz      x8, L0027
L0019  str      x22, [x8, #0x48]
L0020  str      x20, [x21, #0x18]
L0021  mov      x0, x21
L0022  mov      x1, x19
L0023  ldp      x19, x30, [sp, #0x20]
L0024  ldp      x21, x20, [sp, #0x10]
L0025  ldr      x22, [sp], #0x30
L0026  b        Battle::DoStartLevel
L0027  bl       ext_00011

; 101045  Battle::IsGuide()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0008
L0003  ldr      x0, [x8, #0x78]
L0004  cbz      x0, L0008
L0005  mov      x1, xzr
L0006  ldr      x30, [sp], #0x10
L0007  b        BattleLevelLogic::IsGuide
L0008  bl       ext_00011

; 101046  Battle::GetBattleTime()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0006
L0003  ldr      x0, [x8, #0x20]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 101047  Battle::GetBattleTimeByIllusion()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x8a4]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x8a4]
L0011  ldr      x8, [x19, #0x10]
L0012  cbz      x8, L0030
L0013  adrp     x21, ext_00001
L0014  ldr      x20, [x8, #0x20]
L0015  ldr      x21, [x21, #0x698]
L0016  mov      x0, x19
L0017  bl       Battle::GetDelayStartTime
L0018  ldr      x8, [x21]
L0019  mov      x19, x0
L0020  ldr      w9, [x8, #0xe0]
L0021  cbnz     w9, L0024
L0022  mov      x0, x8
L0023  bl       ext_00016
L0024  mov      x1, x19
L0025  ldp      x19, x30, [sp, #0x10]
L0026  mov      x0, x20
L0027  mov      x2, xzr
L0028  ldp      x21, x20, [sp], #0x20
L0029  b        FP::op_Subtraction
L0030  bl       ext_00011

; 101048  Battle::GetDelayStartTime()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x8a5]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x8a5]
L0011  ldr      x0, [x19, #0x20]
L0012  cbz      x0, L0017
L0013  ldp      x19, x30, [sp, #0x10]
L0014  mov      x1, xzr
L0015  ldr      x20, [sp], #0x20
L0016  b        BattleLevelLogic::GetDelayStartTime
L0017  adrp     x19, ext_00001
L0018  ldr      x19, [x19, #0x698]
L0019  ldr      x0, [x19]
L0020  ldr      w8, [x0, #0xe0]
L0021  cbnz     w8, L0024
L0022  bl       ext_00016
L0023  ldr      x0, [x19]
L0024  ldr      x8, [x0, #0xb8]
L0025  ldp      x19, x30, [sp, #0x10]
L0026  ldr      x0, [x8, #0x30]
L0027  ldr      x20, [sp], #0x20
L0028  ret
