; 101579  GamePlaySkillCtrl::get_Context()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0008
L0003  ldr      x8, [x8, #0x10]
L0004  cbz      x8, L0008
L0005  ldr      x0, [x8, #0x10]
L0006  ldr      x30, [sp], #0x10
L0007  ret
L0008  bl       ext_00011

; 101580  GamePlaySkillCtrl::AddGongFaLinkDicData(parentId, childId)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0x994]
L0005  mov      w19, w2
L0006  mov      w20, w1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00202
L0010  ldr      x0, [x0, #0x428]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0x430]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x22, #0x994]
L0017  ldr      x0, [x21, #0x30]
L0018  cbz      x0, L0040
L0019  adrp     x8, ext_00202
L0020  ldr      x8, [x8, #0x430]
L0021  mov      w1, w20
L0022  ldr      x2, [x8]
L0023  bl       ext_00453
L0024  tbz      w0, #0, L0029
L0025  ldp      x19, x30, [sp, #0x20]
L0026  ldp      x21, x20, [sp, #0x10]
L0027  ldr      x22, [sp], #0x30
L0028  ret
L0029  ldr      x0, [x21, #0x30]
L0030  cbz      x0, L0040
L0031  adrp     x8, ext_00202
L0032  ldr      x8, [x8, #0x428]
L0033  mov      w1, w20
L0034  mov      w2, w19
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldr      x3, [x8]
L0037  ldp      x21, x20, [sp, #0x10]
L0038  ldr      x22, [sp], #0x30
L0039  b        ext_00233
L0040  bl       ext_00011

; 101581  GamePlaySkillCtrl::GetExtraGongFaId(parentId)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x995]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0x3c8]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x995]
L0013  str      wzr, [sp, #0xc]
L0014  ldr      x0, [x20, #0x30]
L0015  cbz      x0, L0027
L0016  adrp     x8, ext_00202
L0017  ldr      x8, [x8, #0x3c8]
L0018  add      x2, sp, #0xc
L0019  mov      w1, w19
L0020  ldr      x3, [x8]
L0021  bl       ext_00231
L0022  ldr      w0, [sp, #0xc]
L0023  ldp      x19, x30, [sp, #0x20]
L0024  ldp      x21, x20, [sp, #0x10]
L0025  add      sp, sp, #0x30
L0026  ret
L0027  bl       ext_00011

; 101582  GamePlaySkillCtrl::get_LearnedSkill()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x996]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00202
L0007  ldr      x0, [x0, #0x438]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00202
L0010  ldr      x0, [x0, #0x440]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0x996]
L0014  ldr      x0, [x19, #0x20]
L0015  cbz      x0, L0026
L0016  adrp     x8, ext_00202
L0017  ldr      x8, [x8, #0x438]
L0018  adrp     x19, ext_00202
L0019  ldr      x1, [x8]
L0020  ldr      x19, [x19, #0x440]
L0021  bl       ext_00454
L0022  ldr      x1, [x19]
L0023  ldp      x19, x30, [sp, #0x10]
L0024  ldr      x20, [sp], #0x20
L0025  b        ext_00455
L0026  bl       ext_00011

; 101583  GamePlaySkillCtrl::get_SkillCount()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x997]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00202
L0007  ldr      x0, [x0, #0x448]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x997]
L0011  ldr      x0, [x19, #0x20]
L0012  cbz      x0, L0019
L0013  adrp     x8, ext_00202
L0014  ldr      x8, [x8, #0x448]
L0015  ldp      x19, x30, [sp, #0x10]
L0016  ldr      x1, [x8]
L0017  ldr      x20, [sp], #0x20
L0018  b        ext_00456
L0019  bl       ext_00011

; 101584  GamePlaySkillCtrl::get_JueSkillCount()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x998]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00202
L0007  ldr      x0, [x0, #0x448]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x998]
L0011  ldr      x0, [x19, #0x28]
L0012  cbz      x0, L0019
L0013  adrp     x8, ext_00202
L0014  ldr      x8, [x8, #0x448]
L0015  ldp      x19, x30, [sp, #0x10]
L0016  ldr      x1, [x8]
L0017  ldr      x20, [sp], #0x20
L0018  b        ext_00456
L0019  bl       ext_00011

; 101585  GamePlaySkillCtrl::get_SkillLogic()
L0000  ldr      x0, [x0, #0x40]
L0001  ret

; 101586  GamePlaySkillCtrl::get_CurLearnSkillCfg()
L0000  ldr      x0, [x0, #0x48]
L0001  ret

; 101587  GamePlaySkillCtrl::get_HeroBornLearn()
L0000  ldr      x0, [x0, #0x58]
L0001  ret

; 101588  GamePlaySkillCtrl::get_CaptaionHeroInitLv()
L0000  ldr      w0, [x0, #0x60]
L0001  ret

; 101589  GamePlaySkillCtrl::set_CaptaionHeroInitLv(value)
L0000  str      w1, [x0, #0x60]
L0001  ret

; 101590  GamePlaySkillCtrl::get_HeroNeedTriggerData()
L0000  ldr      x0, [x0, #0x68]
L0001  ret

; 101591  GamePlaySkillCtrl::get_HeroBornChange()
L0000  ldr      x0, [x0, #0x70]
L0001  ret

; 101592  GamePlaySkillCtrl::get_BossBornLearn()
L0000  ldr      x0, [x0, #0x78]
L0001  ret

; 101593  GamePlaySkillCtrl::get_BossDeadLearn()
L0000  ldr      x0, [x0, #0x80]
L0001  ret

; 101594  GamePlaySkillCtrl::get_GongFaTag()
L0000  ldr      x0, [x0, #0x88]
L0001  ret

; 101595  GamePlaySkillCtrl::get_GongFaCount()
L0000  ldr      w0, [x0, #0x98]
L0001  ret

; 101596  GamePlaySkillCtrl::get_MonsterAddBuff()
L0000  ldr      x0, [x0, #0xa0]
L0001  ret

; 101597  GamePlaySkillCtrl::.ctor(ownPlayer)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x23, ext_00000
L0007  adrp     x25, ext_00202
L0008  adrp     x21, ext_00202
L0009  adrp     x24, ext_00202
L0010  adrp     x22, ext_00202
L0011  adrp     x29, ext_00202
L0012  adrp     x28, ext_00202
L0013  adrp     x27, ext_00202
L0014  adrp     x26, ext_00202
L0015  ldr      x25, [x25, #0x248]
L0016  ldr      x21, [x21, #0x200]
L0017  ldr      x24, [x24, #0x2b0]
L0018  ldr      x22, [x22, #0x2b8]
L0019  ldr      x29, [x29, #0x2c0]
L0020  ldr      x28, [x28, #0x2c8]
L0021  ldr      x27, [x27, #0x2d0]
L0022  ldr      x26, [x26, #0x2d8]
L0023  ldrb     w8, [x23, #0x999]
L0024  mov      x19, x1
L0025  mov      x20, x0
L0026  tbnz     w8, #0, L0089
L0027  adrp     x0, ext_00202
L0028  ldr      x0, [x0, #0x2b8]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00202
L0031  ldr      x0, [x0, #0x2e0]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00202
L0034  ldr      x0, [x0, #0x2c8]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00202
L0037  ldr      x0, [x0, #0x2b0]
L0038  bl       ext_00002
L0039  adrp     x0, ext_00202
L0040  ldr      x0, [x0, #0x2c0]
L0041  bl       ext_00002
L0042  adrp     x0, ext_00202
L0043  ldr      x0, [x0, #0x2e8]
L0044  bl       ext_00002
L0045  adrp     x0, ext_00001
L0046  ldr      x0, [x0, #0xe28]
L0047  bl       ext_00002
L0048  adrp     x0, ext_00202
L0049  ldr      x0, [x0, #0x2f0]
L0050  bl       ext_00002
L0051  adrp     x0, ext_00202
L0052  ldr      x0, [x0, #0x2f8]
L0053  bl       ext_00002
L0054  adrp     x0, ext_00202
L0055  ldr      x0, [x0, #0x2d8]
L0056  bl       ext_00002
L0057  adrp     x0, ext_00202
L0058  ldr      x0, [x0, #0x300]
L0059  bl       ext_00002
L0060  adrp     x0, ext_00202
L0061  ldr      x0, [x0, #0x308]
L0062  bl       ext_00002
L0063  adrp     x0, ext_00202
L0064  ldr      x0, [x0, #0x200]
L0065  bl       ext_00002
L0066  adrp     x0, ext_00202
L0067  ldr      x0, [x0, #0x310]
L0068  bl       ext_00002
L0069  adrp     x0, ext_00202
L0070  ldr      x0, [x0, #0x2d0]
L0071  bl       ext_00002
L0072  adrp     x0, ext_00202
L0073  ldr      x0, [x0, #0x318]
L0074  bl       ext_00002
L0075  adrp     x0, ext_00001
L0076  ldr      x0, [x0, #0xa70]
L0077  bl       ext_00002
L0078  adrp     x0, ext_00202
L0079  ldr      x0, [x0, #0x320]
L0080  bl       ext_00002
L0081  adrp     x0, ext_00202
L0082  ldr      x0, [x0, #0x248]
L0083  bl       ext_00002
L0084  adrp     x0, ext_00202
L0085  ldr      x0, [x0, #0x328]
L0086  bl       ext_00002
L0087  mov      w8, #1
L0088  strb     w8, [x23, #0x999]
L0089  ldr      x0, [x25]
L0090  bl       ext_00004
L0091  ldr      x1, [x21]
L0092  mov      x21, x0
L0093  bl       ext_00055
L0094  str      x21, [x20, #0x18]
L0095  ldr      x0, [x24]
L0096  bl       ext_00004
L0097  ldr      x1, [x22]
L0098  mov      x21, x0
L0099  bl       ext_00230
L0100  str      x21, [x20, #0x20]
L0101  ldr      x0, [x24]
L0102  bl       ext_00004
L0103  ldr      x1, [x22]
L0104  mov      x21, x0
L0105  bl       ext_00230
L0106  str      x21, [x20, #0x28]
L0107  ldr      x0, [x29]
L0108  bl       ext_00004
L0109  ldr      x1, [x28]
L0110  mov      x21, x0
L0111  bl       ext_00235
L0112  str      x21, [x20, #0x30]
L0113  adrp     x8, ext_00001
L0114  ldr      x8, [x8, #0xa70]
L0115  ldr      x0, [x8]
L0116  bl       ext_00004
L0117  adrp     x8, ext_00001
L0118  ldr      x8, [x8, #0xe28]
L0119  mov      x21, x0
L0120  ldr      x1, [x8]
L0121  bl       ext_00107
L0122  str      x21, [x20, #0x38]
L0123  adrp     x8, ext_00202
L0124  ldr      x8, [x8, #0x318]
L0125  ldr      x0, [x8]
L0126  bl       ext_00004
L0127  adrp     x8, ext_00202
L0128  ldr      x8, [x8, #0x2f0]
L0129  mov      x21, x0
L0130  ldr      x1, [x8]
L0131  bl       ext_00055
L0132  str      x21, [x20, #0x40]
L0133  ldr      x0, [x27]
L0134  bl       ext_00004
L0135  ldr      x1, [x26]
L0136  mov      x21, x0
L0137  bl       ext_00457
L0138  str      x21, [x20, #0x58]
L0139  adrp     x8, ext_00202
L0140  ldr      x8, [x8, #0x320]
L0141  ldr      x0, [x8]
L0142  bl       ext_00004
L0143  adrp     x8, ext_00202
L0144  ldr      x8, [x8, #0x308]
L0145  mov      x21, x0
L0146  ldr      x1, [x8]
L0147  bl       ext_00458
L0148  str      x21, [x20, #0x68]
L0149  adrp     x8, ext_00202
L0150  ldr      x8, [x8, #0x328]
L0151  ldr      x0, [x8]
L0152  bl       ext_00004
L0153  adrp     x8, ext_00202
L0154  ldr      x8, [x8, #0x300]
L0155  mov      x21, x0
L0156  ldr      x1, [x8]
L0157  bl       ext_00459
L0158  str      x21, [x20, #0x70]
L0159  ldr      x0, [x27]
L0160  bl       ext_00004
L0161  ldr      x1, [x26]
L0162  mov      x21, x0
L0163  bl       ext_00457
L0164  str      x21, [x20, #0x78]
L0165  ldr      x0, [x27]
L0166  bl       ext_00004
L0167  ldr      x1, [x26]
L0168  mov      x21, x0
L0169  bl       ext_00457
L0170  str      x21, [x20, #0x80]
L0171  adrp     x8, ext_00202
L0172  ldr      x8, [x8, #0x2e8]
L0173  ldr      x0, [x8]
L0174  mov      x23, x8
L0175  bl       ext_00004
L0176  adrp     x8, ext_00202
L0177  ldr      x8, [x8, #0x2e0]
L0178  mov      x21, x0
L0179  ldr      x1, [x8]
L0180  mov      x22, x8
L0181  bl       ext_00460
L0182  str      x21, [x20, #0x88]
L0183  ldr      x0, [x23]
L0184  bl       ext_00004
L0185  ldr      x1, [x22]
L0186  mov      x21, x0
L0187  bl       ext_00460
L0188  str      x21, [x20, #0x90]
L0189  adrp     x8, ext_00202
L0190  ldr      x8, [x8, #0x310]
L0191  ldr      x0, [x8]
L0192  bl       ext_00004
L0193  adrp     x8, ext_00202
L0194  ldr      x8, [x8, #0x2f8]
L0195  mov      x21, x0
L0196  ldr      x1, [x8]
L0197  bl       ext_00461
L0198  mov      x0, x20
L0199  mov      x1, xzr
L0200  str      x21, [x20, #0xa0]
L0201  bl       ext_00015
L0202  str      x19, [x20, #0x10]
L0203  ldp      x29, x30, [sp, #0x50]
L0204  ldp      x20, x19, [sp, #0x40]
L0205  ldp      x22, x21, [sp, #0x30]
L0206  ldp      x24, x23, [sp, #0x20]
L0207  ldp      x26, x25, [sp, #0x10]
L0208  ldp      x28, x27, [sp], #0x60
L0209  ret

; 101598  GamePlaySkillCtrl::Destroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x99a]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00202
L0007  ldr      x0, [x0, #0x368]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00202
L0010  ldr      x0, [x0, #0x370]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0x99a]
L0014  ldr      x0, [x19, #0x40]
L0015  cbz      x0, L0032
L0016  adrp     x21, ext_00202
L0017  ldr      x21, [x21, #0x370]
L0018  mov      w20, wzr
L0019  ldr      w8, [x0, #0x18]
L0020  cmp      w20, w8
L0021  b.ge     L0033
L0022  ldr      x2, [x21]
L0023  mov      w1, w20
L0024  bl       ext_00039
L0025  cbz      x0, L0032
L0026  ldr      x8, [x0]
L0027  ldp      x9, x1, [x8, #0x1b8]
L0028  blr      x9
L0029  ldr      x0, [x19, #0x40]
L0030  add      w20, w20, #1
L0031  cbnz     x0, L0019
L0032  bl       ext_00011
L0033  ldp      x19, x30, [sp, #0x10]
L0034  ldp      x21, x20, [sp], #0x20
L0035  ret

; 101599  GamePlaySkillCtrl::GetAllSelectSkillId(result)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x99b]
L0004  mov      x20, x1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0021
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0x378]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0x380]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0x200]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0x248]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x21, #0x99b]
L0021  cbz      x20, L0032
L0022  ldp      w2, w8, [x20, #0x18]
L0023  add      w8, w8, #1
L0024  cmp      w2, #1
L0025  stp      wzr, w8, [x20, #0x18]
L0026  b.lt     L0042
L0027  ldr      x0, [x20, #0x10]
L0028  mov      w1, wzr
L0029  mov      x3, xzr
L0030  bl       ext_00059
L0031  b        L0042
L0032  adrp     x8, ext_00202
L0033  ldr      x8, [x8, #0x248]
L0034  adrp     x20, ext_00202
L0035  ldr      x0, [x8]
L0036  ldr      x20, [x20, #0x200]
L0037  bl       ext_00004
L0038  ldr      x1, [x20]
L0039  mov      x20, x0
L0040  bl       ext_00055
L0041  cbz      x20, L0050
L0042  adrp     x8, ext_00202
L0043  ldr      x8, [x8, #0x378]
L0044  ldr      x1, [x19, #0x18]
L0045  ldp      x19, x30, [sp, #0x10]
L0046  mov      x0, x20
L0047  ldr      x2, [x8]
L0048  ldp      x21, x20, [sp], #0x20
L0049  b        ext_00155
L0050  bl       ext_00011

; 101600  GamePlaySkillCtrl::HasSelectedSkillByGroupID(groupID)
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0015
L0003  mov      x19, x0
L0004  ldr      x0, [x8, #0x50]
L0005  cbz      x0, L0015
L0006  mov      x2, xzr
L0007  bl       RandomSkillCtrl::GetSkillIDByGroupID
L0008  mov      w1, w0
L0009  mov      x0, x19
L0010  bl       GamePlaySkillCtrl::GetSelectedSkillCnt
L0011  cmp      w0, #0
L0012  cset     w0, gt
L0013  ldp      x19, x30, [sp], #0x10
L0014  ret
L0015  bl       ext_00011

; 101601  GamePlaySkillCtrl::HasSelectedSkill(skillId)
L0000  str      x30, [sp, #-0x10]!
L0001  bl       GamePlaySkillCtrl::GetSelectedSkillCnt
L0002  cmp      w0, #0
L0003  cset     w0, gt
L0004  ldr      x30, [sp], #0x10
L0005  ret

; 101602  GamePlaySkillCtrl::GetSelectedSkillCnt(skillId)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x99c]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0x450]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x99c]
L0013  str      wzr, [sp, #0xc]
L0014  ldr      x0, [x20, #0x20]
L0015  cbz      x0, L0029
L0016  adrp     x8, ext_00202
L0017  ldr      x8, [x8, #0x450]
L0018  add      x2, sp, #0xc
L0019  mov      w1, w19
L0020  ldr      x3, [x8]
L0021  bl       ext_00228
L0022  ldr      w8, [sp, #0xc]
L0023  ldp      x19, x30, [sp, #0x20]
L0024  ldp      x21, x20, [sp, #0x10]
L0025  tst      w0, #1
L0026  csel     w0, w8, wzr, ne
L0027  add      sp, sp, #0x30
L0028  ret
L0029  bl       ext_00011

; 101603  GamePlaySkillCtrl::LearnGongFa(gongfaCfg)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x99d]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xf80]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00191
L0013  ldr      x0, [x0, #0xf88]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x21, #0x99d]
L0017  cbz      x19, L0082
L0018  adrp     x23, ext_00191
L0019  adrp     x24, ext_00191
L0020  ldr      x23, [x23, #0xf80]
L0021  ldr      x24, [x24, #0xf88]
L0022  mov      w25, #8
L0023  ldr      x8, [x19, #0x20]
L0024  cbz      x8, L0087
L0025  ldr      w9, [x8, #0x18]
L0026  sub      x21, x25, #8
L0027  cmp      x21, x9
L0028  b.hs     L0088
L0029  ldr      w8, [x8, x25, lsl #2]
L0030  cbz      w8, L0079
L0031  ldr      x0, [x23]
L0032  bl       ext_00030
L0033  ldr      x8, [x19, #0x20]
L0034  cbz      x8, L0087
L0035  ldr      w9, [x8, #0x18]
L0036  cmp      x21, x9
L0037  b.hs     L0088
L0038  cbz      x0, L0087
L0039  ldr      w1, [x8, x25, lsl #2]
L0040  mov      x2, xzr
L0041  bl       GamePlaySkillCfgMgr::GetGamePlaySkillCfg
L0042  cbz      x0, L0079
L0043  mov      x22, x0
L0044  ldr      w0, [x0, #0x14]
L0045  bl       GamePlaySkillFactory::CreateGPSkillByType
L0046  cbz      x0, L0079
L0047  ldr      x8, [x20, #0x10]
L0048  ldr      x9, [x0]
L0049  mov      x21, x0
L0050  stp      x8, x22, [x0, #0x10]
L0051  ldp      x8, x1, [x9, #0x178]
L0052  blr      x8
L0053  ldr      x8, [x21]
L0054  mov      x0, x21
L0055  ldp      x9, x1, [x8, #0x188]
L0056  blr      x9
L0057  ldr      x0, [x20, #0x40]
L0058  cbz      x0, L0087
L0059  ldr      w10, [x0, #0x1c]
L0060  ldr      x8, [x0, #0x10]
L0061  ldr      x9, [x24]
L0062  add      w10, w10, #1
L0063  str      w10, [x0, #0x1c]
L0064  cbz      x8, L0087
L0065  ldrsw    x10, [x0, #0x18]
L0066  ldr      w11, [x8, #0x18]
L0067  cmp      w10, w11
L0068  b.hs     L0074
L0069  add      w9, w10, #1
L0070  add      x8, x8, x10, lsl #3
L0071  str      w9, [x0, #0x18]
L0072  str      x21, [x8, #0x20]
L0073  b        L0079
L0074  ldr      x8, [x9, #0x20]
L0075  mov      x1, x21
L0076  ldr      x8, [x8, #0xc0]
L0077  ldr      x2, [x8, #0x70]
L0078  bl       ext_00075
L0079  add      x25, x25, #1
L0080  cmp      x25, #0xc
L0081  b.ne     L0023
L0082  ldp      x19, x30, [sp, #0x30]
L0083  ldp      x21, x20, [sp, #0x20]
L0084  ldp      x23, x22, [sp, #0x10]
L0085  ldp      x25, x24, [sp], #0x40
L0086  ret
L0087  bl       ext_00011
L0088  bl       ext_00012

; 101604  GamePlaySkillCtrl::GetGamePlayGongFa(skillFuncType)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x99e]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0x368]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x370]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x99e]
L0016  ldr      x0, [x20, #0x40]
L0017  cbz      x0, L0036
L0018  adrp     x22, ext_00202
L0019  ldr      x22, [x22, #0x370]
L0020  mov      w21, wzr
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w21, w8
L0023  b.ge     L0037
L0024  ldr      x2, [x22]
L0025  mov      w1, w21
L0026  bl       ext_00039
L0027  cbz      x0, L0036
L0028  ldr      x8, [x0, #0x18]
L0029  cbz      x8, L0033
L0030  ldr      w8, [x8, #0x14]
L0031  cmp      w8, w19
L0032  b.eq     L0038
L0033  ldr      x0, [x20, #0x40]
L0034  add      w21, w21, #1
L0035  cbnz     x0, L0021
L0036  bl       ext_00011
L0037  mov      x0, xzr
L0038  ldp      x19, x30, [sp, #0x20]
L0039  ldp      x21, x20, [sp, #0x10]
L0040  ldr      x22, [sp], #0x30
L0041  ret

; 101605  GamePlaySkillCtrl::SelectSkill(skill)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  adrp     x25, ext_00191
L0006  ldrb     w8, [x21, #0x99f]
L0007  ldr      x25, [x25, #0xf80]
L0008  mov      x20, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xf80]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x360]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0x99f]
L0019  ldr      x0, [x25]
L0020  bl       ext_00030
L0021  cbz      x20, L0212
L0022  cbz      x0, L0212
L0023  ldr      w1, [x20, #0x14]
L0024  mov      x2, xzr
L0025  bl       GamePlaySkillCfgMgr::GetGongFaCfg
L0026  cbz      x0, L0035
L0027  ldr      w8, [x0, #0x14]
L0028  mov      x21, x0
L0029  cmp      w8, #2
L0030  b.lt     L0040
L0031  ldr      w1, [x20, #0x14]
L0032  mov      x0, x19
L0033  bl       GamePlaySkillCtrl::IsHaveLearnSkill
L0034  tbz      w0, #0, L0040
L0035  ldp      x19, x30, [sp, #0x30]
L0036  ldp      x21, x20, [sp, #0x20]
L0037  ldp      x23, x22, [sp, #0x10]
L0038  ldp      x25, x24, [sp], #0x40
L0039  ret
L0040  adrp     x24, ext_00202
L0041  ldr      x24, [x24, #0x360]
L0042  mov      x0, x19
L0043  mov      x1, x21
L0044  bl       GamePlaySkillCtrl::LearnGongFa
L0045  ldr      w8, [x21, #0x14]
L0046  cmp      w8, #5
L0047  b.ne     L0065
L0048  ldr      x0, [x19, #0x18]
L0049  cbz      x0, L0212
L0050  ldr      w10, [x0, #0x1c]
L0051  ldr      x8, [x0, #0x10]
L0052  ldr      x9, [x24]
L0053  add      w10, w10, #1
L0054  str      w10, [x0, #0x1c]
L0055  cbz      x8, L0212
L0056  ldrsw    x10, [x0, #0x18]
L0057  ldr      w11, [x8, #0x18]
L0058  cmp      w10, w11
L0059  b.hs     L0121
L0060  add      w9, w10, #1
L0061  add      x8, x8, x10, lsl #3
L0062  str      w9, [x0, #0x18]
L0063  str      x20, [x8, #0x20]
L0064  b        L0126
L0065  ldr      w1, [x20, #0x18]
L0066  cbz      w1, L0134
L0067  ldr      x8, [x19, #0x10]
L0068  cbz      x8, L0212
L0069  ldr      x0, [x8, #0x50]
L0070  cbz      x0, L0212
L0071  mov      x2, xzr
L0072  bl       RandomSkillCtrl::GetSkillIDByGroupID
L0073  ldr      w8, [x21, #0x14]
L0074  mov      w22, w0
L0075  cmp      w8, #3
L0076  b.le     L0130
L0077  ldrb     w8, [x20, #0x1d]
L0078  cbz      w8, L0166
L0079  ldr      x0, [x25]
L0080  bl       ext_00030
L0081  ldr      x8, [x19, #0x10]
L0082  cbz      x8, L0212
L0083  ldr      x8, [x8, #0x50]
L0084  cbz      x8, L0212
L0085  cbz      x0, L0212
L0086  ldr      w1, [x8, #0x1c]
L0087  mov      w2, w22
L0088  mov      x3, xzr
L0089  bl       GamePlaySkillCfgMgr::GetSkillRandomConfig
L0090  cbz      x0, L0134
L0091  ldr      x8, [x19, #0x10]
L0092  cbz      x8, L0212
L0093  ldr      x9, [x0, #0x20]
L0094  cbz      x9, L0212
L0095  ldr      w10, [x9, #0x18]
L0096  cbz      w10, L0213
L0097  ldr      x0, [x8, #0x50]
L0098  cbz      x0, L0212
L0099  ldr      w1, [x9, #0x20]
L0100  mov      x2, xzr
L0101  bl       RandomSkillCtrl::GetSkillIDByGroupID
L0102  mov      w1, w0
L0103  mov      w2, #1
L0104  mov      x0, x19
L0105  bl       GamePlaySkillCtrl::DecSkillCnt
L0106  ldr      x0, [x25]
L0107  bl       ext_00030
L0108  cbz      x0, L0212
L0109  mov      w1, w22
L0110  mov      x2, xzr
L0111  bl       GamePlaySkillCfgMgr::GetGongFaCfg
L0112  cbz      x0, L0134
L0113  mov      x22, x0
L0114  mov      x0, x19
L0115  mov      x1, x22
L0116  bl       GamePlaySkillCtrl::LearnGongFa
L0117  ldrb     w1, [x22, #0x1c]
L0118  mov      x0, x19
L0119  bl       GamePlaySkillCtrl::AddGongFaTagCnt
L0120  b        L0134
L0121  ldr      x8, [x9, #0x20]
L0122  mov      x1, x20
L0123  ldr      x8, [x8, #0xc0]
L0124  ldr      x2, [x8, #0x70]
L0125  bl       ext_00075
L0126  ldr      w1, [x20, #0x14]
L0127  mov      x0, x19
L0128  bl       GamePlaySkillCtrl::AddJueSkillCnt
L0129  b        L0159
L0130  mov      w2, #1
L0131  mov      x0, x19
L0132  mov      w1, w22
L0133  bl       GamePlaySkillCtrl::DecSkillCnt
L0134  ldr      x0, [x19, #0x18]
L0135  cbz      x0, L0212
L0136  ldr      w10, [x0, #0x1c]
L0137  ldr      x8, [x0, #0x10]
L0138  ldr      x9, [x24]
L0139  add      w10, w10, #1
L0140  str      w10, [x0, #0x1c]
L0141  cbz      x8, L0212
L0142  ldrsw    x10, [x0, #0x18]
L0143  ldr      w11, [x8, #0x18]
L0144  cmp      w10, w11
L0145  b.hs     L0151
L0146  add      w9, w10, #1
L0147  add      x8, x8, x10, lsl #3
L0148  str      w9, [x0, #0x18]
L0149  str      x20, [x8, #0x20]
L0150  b        L0156
L0151  ldr      x8, [x9, #0x20]
L0152  mov      x1, x20
L0153  ldr      x8, [x8, #0xc0]
L0154  ldr      x2, [x8, #0x70]
L0155  bl       ext_00075
L0156  ldr      w1, [x20, #0x14]
L0157  mov      x0, x19
L0158  bl       GamePlaySkillCtrl::AddSkillCnt
L0159  ldrb     w1, [x21, #0x1c]
L0160  mov      x0, x19
L0161  ldp      x19, x30, [sp, #0x30]
L0162  ldp      x21, x20, [sp, #0x20]
L0163  ldp      x23, x22, [sp, #0x10]
L0164  ldp      x25, x24, [sp], #0x40
L0165  b        GamePlaySkillCtrl::AddGongFaTagCnt
L0166  ldrb     w8, [x20, #0x1e]
L0167  cbz      w8, L0208
L0168  ldr      x0, [x25]
L0169  bl       ext_00030
L0170  ldr      x8, [x19, #0x10]
L0171  cbz      x8, L0212
L0172  ldr      x8, [x8, #0x50]
L0173  cbz      x8, L0212
L0174  cbz      x0, L0212
L0175  ldr      w1, [x8, #0x1c]
L0176  mov      w2, w22
L0177  mov      x3, xzr
L0178  bl       GamePlaySkillCfgMgr::GetSkillRandomConfig
L0179  cbz      x0, L0134
L0180  ldr      x8, [x19, #0x10]
L0181  cbz      x8, L0212
L0182  ldr      x9, [x0, #0x20]
L0183  cbz      x9, L0212
L0184  ldr      w10, [x9, #0x18]
L0185  cbz      w10, L0213
L0186  ldr      x0, [x8, #0x50]
L0187  cbz      x0, L0212
L0188  ldr      w1, [x9, #0x20]
L0189  mov      x2, xzr
L0190  bl       RandomSkillCtrl::GetSkillIDByGroupID
L0191  mov      w23, w0
L0192  mov      x0, x19
L0193  mov      w1, w23
L0194  bl       GamePlaySkillCtrl::AddSelectedSkillIDList
L0195  ldr      x0, [x25]
L0196  bl       ext_00030
L0197  ldr      x8, [x19, #0x10]
L0198  cbz      x8, L0212
L0199  ldr      x8, [x8, #0x50]
L0200  cbz      x8, L0212
L0201  cbz      x0, L0212
L0202  ldr      w1, [x8, #0x1c]
L0203  mov      w2, w23
L0204  mov      x3, xzr
L0205  bl       GamePlaySkillCfgMgr::GetSkillRandomConfig
L0206  cbnz     x0, L0091
L0207  b        L0106
L0208  mov      x0, x19
L0209  mov      w1, w22
L0210  mov      w2, wzr
L0211  b        L0133
L0212  bl       ext_00011
L0213  bl       ext_00012

; 101606  GamePlaySkillCtrl::ExtraLearnGongFa(gongFaId)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  adrp     x22, ext_00191
L0006  ldrb     w8, [x21, #0x9a0]
L0007  ldr      x22, [x22, #0xf80]
L0008  mov      w20, w1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x468]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0xf80]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0x9a0]
L0019  ldr      x0, [x22]
L0020  str      xzr, [sp, #8]
L0021  str      wzr, [sp, #4]
L0022  bl       ext_00030
L0023  cbz      x0, L0135
L0024  mov      w1, w20
L0025  mov      x2, xzr
L0026  bl       GamePlaySkillCfgMgr::GetGongFaCfg
L0027  cbz      x0, L0130
L0028  adrp     x23, ext_00202
L0029  ldr      x23, [x23, #0x468]
L0030  mov      x21, x0
L0031  mov      x0, x19
L0032  mov      w1, w20
L0033  bl       GamePlaySkillCtrl::AddSelectedSkillIDList
L0034  ldr      w8, [x21, #0x14]
L0035  cmp      w8, #5
L0036  b.ne     L0048
L0037  ldr      x0, [x19, #0x28]
L0038  cbz      x0, L0135
L0039  ldr      x2, [x23]
L0040  mov      w1, w20
L0041  bl       ext_00462
L0042  tbz      w0, #0, L0113
L0043  mov      x0, x19
L0044  mov      w1, w20
L0045  mov      w2, wzr
L0046  bl       GamePlaySkillCtrl::DecJueSkillCnt
L0047  b        L0119
L0048  ldr      x0, [x22]
L0049  str      xzr, [sp, #8]
L0050  str      wzr, [sp, #4]
L0051  bl       ext_00030
L0052  cbz      x0, L0135
L0053  ldr      x1, [x19, #0x10]
L0054  add      x3, sp, #0xc
L0055  add      x4, sp, #8
L0056  add      x5, sp, #4
L0057  mov      w2, w20
L0058  mov      x6, xzr
L0059  bl       GamePlaySkillCfgMgr::GetPreGongFaIdData
L0060  ldr      w1, [sp, #0xc]
L0061  mov      x0, x19
L0062  bl       GamePlaySkillCtrl::AddSelectedSkillIDList
L0063  ldr      w1, [sp, #8]
L0064  mov      x0, x19
L0065  bl       GamePlaySkillCtrl::AddSelectedSkillIDList
L0066  ldr      w1, [sp, #4]
L0067  mov      x0, x19
L0068  bl       GamePlaySkillCtrl::AddSelectedSkillIDList
L0069  ldr      x0, [x19, #0x20]
L0070  cbz      x0, L0135
L0071  ldr      x2, [x23]
L0072  mov      w1, w20
L0073  bl       ext_00462
L0074  tbnz     w0, #0, L0100
L0075  mov      x0, x19
L0076  mov      x1, x21
L0077  bl       GamePlaySkillCtrl::LearnGongFa
L0078  ldrb     w1, [x21, #0x1c]
L0079  mov      x0, x19
L0080  bl       GamePlaySkillCtrl::AddGongFaTagCnt
L0081  ldr      w8, [x21, #0x14]
L0082  cmp      w8, #4
L0083  b.ne     L0100
L0084  ldr      x0, [x19, #0x20]
L0085  cbz      x0, L0135
L0086  ldr      w1, [sp, #8]
L0087  ldr      x2, [x23]
L0088  bl       ext_00462
L0089  tbnz     w0, #0, L0100
L0090  ldr      x0, [x22]
L0091  bl       ext_00030
L0092  cbz      x0, L0135
L0093  ldr      w1, [sp, #8]
L0094  mov      x2, xzr
L0095  bl       GamePlaySkillCfgMgr::GetGongFaCfg
L0096  cbz      x0, L0100
L0097  mov      x1, x0
L0098  mov      x0, x19
L0099  bl       GamePlaySkillCtrl::LearnGongFa
L0100  ldr      w1, [sp, #0xc]
L0101  mov      w2, #1
L0102  mov      x0, x19
L0103  bl       GamePlaySkillCtrl::DecSkillCnt
L0104  ldr      w1, [sp, #8]
L0105  mov      x0, x19
L0106  mov      w2, wzr
L0107  bl       GamePlaySkillCtrl::DecSkillCnt
L0108  ldr      w1, [sp, #4]
L0109  mov      x0, x19
L0110  mov      w2, wzr
L0111  bl       GamePlaySkillCtrl::DecSkillCnt
L0112  b        L0119
L0113  mov      x0, x19
L0114  mov      x1, x21
L0115  bl       GamePlaySkillCtrl::LearnGongFa
L0116  ldrb     w1, [x21, #0x1c]
L0117  mov      x0, x19
L0118  bl       GamePlaySkillCtrl::AddGongFaTagCnt
L0119  mov      x0, x19
L0120  bl       GamePlaySkillCtrl::get_Context
L0121  cbz      x0, L0135
L0122  ldr      x0, [x0, #0x78]
L0123  cbz      x0, L0135
L0124  mov      w1, #0x427
L0125  mov      w3, #1
L0126  mov      x2, xzr
L0127  mov      w4, wzr
L0128  mov      x5, xzr
L0129  bl       Entity::SendVisualEvent
L0130  ldp      x19, x30, [sp, #0x30]
L0131  ldp      x21, x20, [sp, #0x20]
L0132  ldp      x23, x22, [sp, #0x10]
L0133  add      sp, sp, #0x40
L0134  ret
L0135  bl       ext_00011

; 101607  GamePlaySkillCtrl::LearnGongFa(gongFaID, learPreSkill)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  adrp     x23, ext_00191
L0006  ldrb     w8, [x22, #0x9a1]
L0007  ldr      x23, [x23, #0xf80]
L0008  mov      w21, w2
L0009  mov      w19, w1
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0020
L0012  adrp     x0, ext_00191
L0013  ldr      x0, [x0, #0xf80]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0xc8]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x22, #0x9a1]
L0020  ldr      x0, [x23]
L0021  bl       ext_00030
L0022  cbz      x0, L0073
L0023  mov      w1, w19
L0024  mov      x2, xzr
L0025  bl       GamePlaySkillCfgMgr::GetGongFaCfg
L0026  cbz      x0, L0068
L0027  mov      x22, x0
L0028  mov      x0, x20
L0029  mov      x1, x22
L0030  bl       GamePlaySkillCtrl::LearnGongFa
L0031  tbz      w21, #0, L0035
L0032  mov      x0, x20
L0033  mov      x1, x22
L0034  bl       GamePlaySkillCtrl::TryLearnPreGongFa
L0035  ldr      w8, [x22, #0x14]
L0036  mov      x0, x20
L0037  mov      w1, w19
L0038  cmp      w8, #5
L0039  b.ne     L0042
L0040  bl       GamePlaySkillCtrl::AddJueSkillCnt
L0041  b        L0043
L0042  bl       GamePlaySkillCtrl::AddSkillCnt
L0043  ldrb     w1, [x22, #0x1c]
L0044  mov      x0, x20
L0045  bl       GamePlaySkillCtrl::AddGongFaTagCnt
L0046  ldr      x8, [x20, #0x10]
L0047  cbz      x8, L0073
L0048  ldr      x21, [x8, #0x18]
L0049  mov      x0, x20
L0050  bl       GamePlaySkillCtrl::get_Context
L0051  cbz      x0, L0073
L0052  adrp     x8, ext_00202
L0053  ldr      x8, [x8, #0xc8]
L0054  ldr      x20, [x0, #0x78]
L0055  mov      x1, sp
L0056  stp      w19, wzr, [sp]
L0057  ldr      x0, [x8]
L0058  str      x21, [sp, #8]
L0059  bl       ext_00040
L0060  cbz      x20, L0073
L0061  mov      x2, x0
L0062  mov      w1, #0x3f6
L0063  mov      x0, x20
L0064  mov      w3, wzr
L0065  mov      w4, wzr
L0066  mov      x5, xzr
L0067  bl       Entity::SendVisualEvent
L0068  ldp      x19, x30, [sp, #0x30]
L0069  ldp      x21, x20, [sp, #0x20]
L0070  ldp      x23, x22, [sp, #0x10]
L0071  add      sp, sp, #0x40
L0072  ret
L0073  bl       ext_00011

; 101608  GamePlaySkillCtrl::TryLearnPreGongFa(gongfaCfg)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x9a2]
L0006  mov      x20, x1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xf80]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0xb8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0xc0]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x21, #0x9a2]
L0020  cbz      x20, L0093
L0021  ldr      w8, [x20, #0x14]
L0022  cmp      w8, #4
L0023  b.ne     L0088
L0024  adrp     x24, ext_00191
L0025  ldr      x24, [x24, #0xf80]
L0026  ldr      x0, [x24]
L0027  bl       ext_00030
L0028  ldr      x8, [x19, #0x10]
L0029  cbz      x8, L0093
L0030  ldr      x8, [x8, #0x50]
L0031  cbz      x8, L0093
L0032  cbz      x0, L0093
L0033  ldr      w2, [x20, #0x10]
L0034  ldr      w1, [x8, #0x1c]
L0035  mov      x3, xzr
L0036  bl       GamePlaySkillCfgMgr::GetSkillRandomConfig
L0037  cbz      x0, L0088
L0038  ldr      x8, [x19, #0x10]
L0039  cbz      x8, L0093
L0040  ldr      x8, [x8, #0x50]
L0041  cbz      x8, L0093
L0042  ldr      x21, [x8, #0x48]
L0043  cbz      x21, L0093
L0044  ldr      w8, [x21, #0x18]
L0045  cmp      w8, #1
L0046  b.lt     L0088
L0047  adrp     x25, ext_00202
L0048  ldr      x25, [x25, #0xc0]
L0049  mov      x20, x0
L0050  mov      w22, wzr
L0051  ldr      x2, [x25]
L0052  mov      x0, x21
L0053  mov      w1, w22
L0054  bl       ext_00039
L0055  cbz      x0, L0093
L0056  ldr      x8, [x20, #0x20]
L0057  cbz      x8, L0093
L0058  ldr      w9, [x8, #0x18]
L0059  cbz      w9, L0094
L0060  ldr      w9, [x0, #0x18]
L0061  ldr      w8, [x8, #0x20]
L0062  mov      x23, x0
L0063  cmp      w9, w8
L0064  b.eq     L0070
L0065  ldr      w8, [x21, #0x18]
L0066  add      w22, w22, #1
L0067  cmp      w22, w8
L0068  b.lt     L0051
L0069  b        L0088
L0070  ldr      x0, [x24]
L0071  bl       ext_00030
L0072  cbz      x0, L0093
L0073  ldr      w1, [x23, #0x28]
L0074  mov      x2, xzr
L0075  bl       GamePlaySkillCfgMgr::GetGongFaCfg
L0076  cbz      x0, L0088
L0077  mov      x20, x0
L0078  mov      x0, x19
L0079  mov      x1, x20
L0080  bl       GamePlaySkillCtrl::LearnGongFa
L0081  ldrb     w1, [x20, #0x1c]
L0082  mov      x0, x19
L0083  ldp      x19, x30, [sp, #0x30]
L0084  ldp      x21, x20, [sp, #0x20]
L0085  ldp      x23, x22, [sp, #0x10]
L0086  ldp      x25, x24, [sp], #0x40
L0087  b        GamePlaySkillCtrl::AddGongFaTagCnt
L0088  ldp      x19, x30, [sp, #0x30]
L0089  ldp      x21, x20, [sp, #0x20]
L0090  ldp      x23, x22, [sp, #0x10]
L0091  ldp      x25, x24, [sp], #0x40
L0092  ret
L0093  bl       ext_00011
L0094  bl       ext_00012

; 101609  GamePlaySkillCtrl::AddSkillCnt(skillId)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x9a3]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0x460]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x468]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x470]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0x478]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x21, #0x9a3]
L0022  ldr      x0, [x20, #0x20]
L0023  cbz      x0, L0059
L0024  adrp     x8, ext_00202
L0025  ldr      x8, [x8, #0x468]
L0026  mov      w1, w19
L0027  ldr      x2, [x8]
L0028  bl       ext_00462
L0029  ldr      x21, [x20, #0x20]
L0030  cbz      x21, L0059
L0031  tbz      w0, #0, L0046
L0032  adrp     x8, ext_00202
L0033  ldr      x8, [x8, #0x470]
L0034  adrp     x22, ext_00202
L0035  mov      x0, x21
L0036  mov      w1, w19
L0037  ldr      x2, [x8]
L0038  ldr      x22, [x22, #0x478]
L0039  bl       ext_00463
L0040  ldr      x3, [x22]
L0041  add      w2, w0, #1
L0042  mov      x0, x21
L0043  mov      w1, w19
L0044  bl       ext_00229
L0045  b        L0053
L0046  adrp     x8, ext_00202
L0047  ldr      x8, [x8, #0x460]
L0048  mov      w2, #1
L0049  mov      x0, x21
L0050  mov      w1, w19
L0051  ldr      x3, [x8]
L0052  bl       ext_00464
L0053  mov      x0, x20
L0054  mov      w1, w19
L0055  ldp      x19, x30, [sp, #0x20]
L0056  ldp      x21, x20, [sp, #0x10]
L0057  ldr      x22, [sp], #0x30
L0058  b        GamePlaySkillCtrl::AddSelectedSkillIDList
L0059  bl       ext_00011

; 101610  GamePlaySkillCtrl::AddJueSkillCnt(skillId)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x9a4]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0x460]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x468]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x470]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0x478]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x21, #0x9a4]
L0022  ldr      x0, [x20, #0x28]
L0023  cbz      x0, L0059
L0024  adrp     x8, ext_00202
L0025  ldr      x8, [x8, #0x468]
L0026  mov      w1, w19
L0027  ldr      x2, [x8]
L0028  bl       ext_00462
L0029  ldr      x21, [x20, #0x28]
L0030  cbz      x21, L0059
L0031  tbz      w0, #0, L0046
L0032  adrp     x8, ext_00202
L0033  ldr      x8, [x8, #0x470]
L0034  adrp     x22, ext_00202
L0035  mov      x0, x21
L0036  mov      w1, w19
L0037  ldr      x2, [x8]
L0038  ldr      x22, [x22, #0x478]
L0039  bl       ext_00463
L0040  ldr      x3, [x22]
L0041  add      w2, w0, #1
L0042  mov      x0, x21
L0043  mov      w1, w19
L0044  bl       ext_00229
L0045  b        L0053
L0046  adrp     x8, ext_00202
L0047  ldr      x8, [x8, #0x460]
L0048  mov      w2, #1
L0049  mov      x0, x21
L0050  mov      w1, w19
L0051  ldr      x3, [x8]
L0052  bl       ext_00464
L0053  mov      x0, x20
L0054  mov      w1, w19
L0055  ldp      x19, x30, [sp, #0x20]
L0056  ldp      x21, x20, [sp, #0x10]
L0057  ldr      x22, [sp], #0x30
L0058  b        GamePlaySkillCtrl::AddSelectedSkillIDList
L0059  bl       ext_00011

; 101611  GamePlaySkillCtrl::AddSelectedSkillIDList(skillId)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x9a5]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xa58]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0x458]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0x9a5]
L0015  cbz      w19, L0042
L0016  ldr      x0, [x20, #0x38]
L0017  cbz      x0, L0052
L0018  adrp     x8, ext_00202
L0019  ldr      x8, [x8, #0x458]
L0020  mov      w1, w19
L0021  ldr      x2, [x8]
L0022  bl       ext_00237
L0023  tbnz     w0, #0, L0042
L0024  ldr      x0, [x20, #0x38]
L0025  cbz      x0, L0052
L0026  adrp     x9, ext_00001
L0027  ldr      x9, [x9, #0xa58]
L0028  ldr      w10, [x0, #0x1c]
L0029  ldr      x8, [x0, #0x10]
L0030  ldr      x9, [x9]
L0031  add      w10, w10, #1
L0032  str      w10, [x0, #0x1c]
L0033  cbz      x8, L0052
L0034  ldrsw    x10, [x0, #0x18]
L0035  ldr      w11, [x8, #0x18]
L0036  cmp      w10, w11
L0037  b.hs     L0045
L0038  add      w9, w10, #1
L0039  add      x8, x8, x10, lsl #2
L0040  str      w9, [x0, #0x18]
L0041  str      w19, [x8, #0x20]
L0042  ldp      x19, x30, [sp, #0x10]
L0043  ldp      x21, x20, [sp], #0x20
L0044  ret
L0045  ldr      x8, [x9, #0x20]
L0046  mov      w1, w19
L0047  ldp      x19, x30, [sp, #0x10]
L0048  ldr      x8, [x8, #0xc0]
L0049  ldr      x2, [x8, #0x70]
L0050  ldp      x21, x20, [sp], #0x20
L0051  b        ext_00037
L0052  bl       ext_00011

; 101612  GamePlaySkillCtrl::DecSkillCnt(gongfaID, isRemoveBuff)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0x9a6]
L0006  mov      w20, w2
L0007  mov      w19, w1
L0008  mov      x21, x0
L0009  tbnz     w8, #0, L0027
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0x468]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0x498]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0x470]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00202
L0020  ldr      x0, [x0, #0x478]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00023
L0023  ldr      x0, [x0, #0x40]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x22, #0x9a6]
L0027  ldr      x0, [x21, #0x20]
L0028  cbz      x0, L0091
L0029  adrp     x8, ext_00202
L0030  ldr      x8, [x8, #0x468]
L0031  mov      w1, w19
L0032  ldr      x2, [x8]
L0033  bl       ext_00462
L0034  tbz      w0, #0, L0070
L0035  ldr      x0, [x21, #0x20]
L0036  cbz      x0, L0091
L0037  adrp     x24, ext_00202
L0038  ldr      x24, [x24, #0x470]
L0039  adrp     x22, ext_00023
L0040  mov      w1, w19
L0041  ldr      x2, [x24]
L0042  ldr      x22, [x22, #0x40]
L0043  bl       ext_00463
L0044  ldr      x8, [x22]
L0045  ldr      x22, [x21, #0x20]
L0046  sub      w23, w0, #1
L0047  ldr      w9, [x8, #0xe0]
L0048  cbnz     w9, L0051
L0049  mov      x0, x8
L0050  bl       ext_00016
L0051  mov      w0, wzr
L0052  mov      w1, w23
L0053  mov      x2, xzr
L0054  bl       ext_00213
L0055  cbz      x22, L0091
L0056  adrp     x8, ext_00202
L0057  ldr      x8, [x8, #0x478]
L0058  mov      w2, w0
L0059  mov      x0, x22
L0060  mov      w1, w19
L0061  ldr      x3, [x8]
L0062  bl       ext_00229
L0063  ldr      x0, [x21, #0x20]
L0064  cbz      x0, L0091
L0065  ldr      x2, [x24]
L0066  mov      w1, w19
L0067  bl       ext_00463
L0068  cmp      w0, #0
L0069  b.le     L0078
L0070  tbz      w20, #0, L0086
L0071  mov      x0, x21
L0072  mov      w1, w19
L0073  ldp      x19, x30, [sp, #0x30]
L0074  ldp      x21, x20, [sp, #0x20]
L0075  ldp      x23, x22, [sp, #0x10]
L0076  ldr      x24, [sp], #0x40
L0077  b        GamePlaySkillCtrl::RemoveSkillBuff
L0078  ldr      x0, [x21, #0x20]
L0079  cbz      x0, L0091
L0080  adrp     x8, ext_00202
L0081  ldr      x8, [x8, #0x498]
L0082  mov      w1, w19
L0083  ldr      x2, [x8]
L0084  bl       ext_00465
L0085  tbnz     w20, #0, L0071
L0086  ldp      x19, x30, [sp, #0x30]
L0087  ldp      x21, x20, [sp, #0x20]
L0088  ldp      x23, x22, [sp, #0x10]
L0089  ldr      x24, [sp], #0x40
L0090  ret
L0091  bl       ext_00011

; 101613  GamePlaySkillCtrl::DecJueSkillCnt(gongfaID, isRemoveBuff)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0x9a7]
L0006  mov      w20, w2
L0007  mov      w19, w1
L0008  mov      x21, x0
L0009  tbnz     w8, #0, L0027
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0x468]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0x498]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0x470]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00202
L0020  ldr      x0, [x0, #0x478]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00023
L0023  ldr      x0, [x0, #0x40]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x22, #0x9a7]
L0027  ldr      x0, [x21, #0x28]
L0028  cbz      x0, L0091
L0029  adrp     x8, ext_00202
L0030  ldr      x8, [x8, #0x468]
L0031  mov      w1, w19
L0032  ldr      x2, [x8]
L0033  bl       ext_00462
L0034  tbz      w0, #0, L0070
L0035  ldr      x0, [x21, #0x28]
L0036  cbz      x0, L0091
L0037  adrp     x24, ext_00202
L0038  ldr      x24, [x24, #0x470]
L0039  adrp     x22, ext_00023
L0040  mov      w1, w19
L0041  ldr      x2, [x24]
L0042  ldr      x22, [x22, #0x40]
L0043  bl       ext_00463
L0044  ldr      x8, [x22]
L0045  ldr      x22, [x21, #0x28]
L0046  sub      w23, w0, #1
L0047  ldr      w9, [x8, #0xe0]
L0048  cbnz     w9, L0051
L0049  mov      x0, x8
L0050  bl       ext_00016
L0051  mov      w0, wzr
L0052  mov      w1, w23
L0053  mov      x2, xzr
L0054  bl       ext_00213
L0055  cbz      x22, L0091
L0056  adrp     x8, ext_00202
L0057  ldr      x8, [x8, #0x478]
L0058  mov      w2, w0
L0059  mov      x0, x22
L0060  mov      w1, w19
L0061  ldr      x3, [x8]
L0062  bl       ext_00229
L0063  ldr      x0, [x21, #0x28]
L0064  cbz      x0, L0091
L0065  ldr      x2, [x24]
L0066  mov      w1, w19
L0067  bl       ext_00463
L0068  cmp      w0, #0
L0069  b.le     L0078
L0070  tbz      w20, #0, L0086
L0071  mov      x0, x21
L0072  mov      w1, w19
L0073  ldp      x19, x30, [sp, #0x30]
L0074  ldp      x21, x20, [sp, #0x20]
L0075  ldp      x23, x22, [sp, #0x10]
L0076  ldr      x24, [sp], #0x40
L0077  b        GamePlaySkillCtrl::RemoveSkillBuff
L0078  ldr      x0, [x21, #0x28]
L0079  cbz      x0, L0091
L0080  adrp     x8, ext_00202
L0081  ldr      x8, [x8, #0x498]
L0082  mov      w1, w19
L0083  ldr      x2, [x8]
L0084  bl       ext_00465
L0085  tbnz     w20, #0, L0071
L0086  ldp      x19, x30, [sp, #0x30]
L0087  ldp      x21, x20, [sp, #0x20]
L0088  ldp      x23, x22, [sp, #0x10]
L0089  ldr      x24, [sp], #0x40
L0090  ret
L0091  bl       ext_00011

; 101614  GamePlaySkillCtrl::RemoveSkillBuff(gongfaID)
L0000  sub      sp, sp, #0x80
L0001  stp      x28, x27, [sp, #0x20]
L0002  stp      x26, x25, [sp, #0x30]
L0003  stp      x24, x23, [sp, #0x40]
L0004  stp      x22, x21, [sp, #0x50]
L0005  stp      x20, x19, [sp, #0x60]
L0006  stp      x29, x30, [sp, #0x70]
L0007  adrp     x21, ext_00000
L0008  ldrb     w8, [x21, #0x9a8]
L0009  mov      w20, w1
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0044
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00191
L0016  ldr      x0, [x0, #0xf80]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00191
L0019  ldr      x0, [x0, #0xe70]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00202
L0022  ldr      x0, [x0, #0x4a0]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00202
L0025  ldr      x0, [x0, #0x4a8]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00191
L0028  ldr      x0, [x0, #0xd60]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00023
L0031  ldr      x0, [x0, #0x538]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00191
L0034  ldr      x0, [x0, #0xe68]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00202
L0037  ldr      x0, [x0, #0x4b0]
L0038  bl       ext_00002
L0039  adrp     x0, ext_00023
L0040  ldr      x0, [x0, #0x548]
L0041  bl       ext_00002
L0042  mov      w8, #1
L0043  strb     w8, [x21, #0x9a8]
L0044  adrp     x8, ext_00191
L0045  ldr      x8, [x8, #0xf80]
L0046  ldr      x0, [x8]
L0047  bl       ext_00030
L0048  cbz      x0, L0297
L0049  mov      w1, w20
L0050  mov      x2, xzr
L0051  bl       GamePlaySkillCfgMgr::GetGongFaCfg
L0052  str      x0, [sp]
L0053  cbz      x0, L0289
L0054  adrp     x28, ext_00001
L0055  adrp     x26, ext_00191
L0056  adrp     x29, ext_00202
L0057  ldr      x28, [x28, #0x698]
L0058  ldr      x26, [x26, #0xe68]
L0059  ldr      x29, [x29, #0x4b0]
L0060  mov      x27, xzr
L0061  ldr      x8, [sp]
L0062  ldr      x8, [x8, #0x20]
L0063  cbz      x8, L0297
L0064  ldr      w9, [x8, #0x18]
L0065  cmp      x27, x9
L0066  b.hs     L0298
L0067  add      x8, x8, x27, lsl #2
L0068  ldr      w8, [x8, #0x20]
L0069  cmp      w8, #1
L0070  b.lt     L0286
L0071  adrp     x8, ext_00191
L0072  ldr      x8, [x8, #0xf80]
L0073  ldr      x0, [x8]
L0074  bl       ext_00030
L0075  ldr      x8, [sp]
L0076  ldr      x8, [x8, #0x20]
L0077  cbz      x8, L0297
L0078  ldr      w9, [x8, #0x18]
L0079  cmp      x27, x9
L0080  b.hs     L0298
L0081  cbz      x0, L0297
L0082  add      x8, x8, x27, lsl #2
L0083  ldr      w1, [x8, #0x20]
L0084  mov      x2, xzr
L0085  bl       GamePlaySkillCfgMgr::GetGamePlaySkillCfg
L0086  cbz      x0, L0289
L0087  ldr      w8, [x0, #0x14]
L0088  mov      x21, x0
L0089  cmp      w8, #1
L0090  b.ne     L0286
L0091  ldr      x8, [x21, #0x18]
L0092  cbz      x8, L0297
L0093  ldr      w9, [x8, #0x18]
L0094  cmp      w9, #1
L0095  b.ls     L0298
L0096  ldr      x0, [x28]
L0097  ldr      x22, [x8, #0x28]
L0098  ldr      w9, [x0, #0xe0]
L0099  cbnz     w9, L0101
L0100  bl       ext_00016
L0101  mov      w0, #1
L0102  mov      x1, xzr
L0103  bl       FP::op_Implicit
L0104  mov      x1, x0
L0105  mov      x0, x22
L0106  mov      x2, xzr
L0107  bl       FP::op_Equality
L0108  tbz      w0, #0, L0286
L0109  ldr      x8, [x19, #0x10]
L0110  cbz      x8, L0297
L0111  ldr      x8, [x8, #0x28]
L0112  cbz      x8, L0297
L0113  ldr      x22, [x8, #0x40]
L0114  cbz      x22, L0297
L0115  ldr      w8, [x22, #0x18]
L0116  cmp      w8, #1
L0117  b.lt     L0191
L0118  mov      w23, wzr
L0119  ldr      x20, [x21, #0x18]
L0120  cbz      x20, L0297
L0121  ldr      x0, [x28]
L0122  ldr      w8, [x0, #0xe0]
L0123  cbnz     w8, L0125
L0124  bl       ext_00016
L0125  ldr      w8, [x20, #0x18]
L0126  cbz      w8, L0298
L0127  add      x0, x20, #0x20
L0128  mov      x1, xzr
L0129  bl       FP::AsInt
L0130  adrp     x8, ext_00191
L0131  ldr      x8, [x8, #0xe70]
L0132  mov      w24, w0
L0133  ldr      x8, [x8]
L0134  mov      x0, x8
L0135  bl       ext_00030
L0136  ldr      x2, [x26]
L0137  mov      x25, x0
L0138  mov      x0, x22
L0139  mov      w1, w23
L0140  bl       ext_00039
L0141  cbz      x0, L0297
L0142  ldr      x8, [x0]
L0143  ldp      x9, x1, [x8, #0x1a8]
L0144  blr      x9
L0145  cbz      x25, L0297
L0146  mov      w1, w0
L0147  mov      x0, x25
L0148  mov      x2, xzr
L0149  bl       HeroConfigMgr::GetHeroConfig
L0150  cbz      x0, L0187
L0151  cbz      w24, L0156
L0152  ldr      w8, [x0, #0x20]
L0153  sxtw     x9, w24
L0154  cmp      x9, x8
L0155  b.ne     L0187
L0156  mov      w25, #0x30
L0157  mov      w20, #2
L0158  ldr      x24, [x21, #0x18]
L0159  cbz      x24, L0297
L0160  ldr      x0, [x28]
L0161  ldr      w8, [x0, #0xe0]
L0162  cbnz     w8, L0164
L0163  bl       ext_00016
L0164  ldr      w8, [x24, #0x18]
L0165  cmp      x20, x8
L0166  b.hs     L0298
L0167  add      x0, x24, x25
L0168  mov      x1, xzr
L0169  bl       FP::AsInt
L0170  cmp      w0, #1
L0171  b.lt     L0183
L0172  ldr      x2, [x26]
L0173  mov      w24, w0
L0174  mov      x0, x22
L0175  mov      w1, w23
L0176  bl       ext_00039
L0177  cbz      x0, L0297
L0178  ldr      x0, [x0, #0xa0]
L0179  cbz      x0, L0297
L0180  mov      w1, w24
L0181  mov      x2, xzr
L0182  bl       BuffManger::RmvBuff
L0183  add      x20, x20, #1
L0184  cmp      x20, #6
L0185  add      x25, x25, #8
L0186  b.ne     L0158
L0187  ldr      w8, [x22, #0x18]
L0188  add      w23, w23, #1
L0189  cmp      w23, w8
L0190  b.lt     L0119
L0191  ldr      x0, [x19, #0x58]
L0192  cbz      x0, L0297
L0193  mov      w22, wzr
L0194  ldr      w8, [x0, #0x18]
L0195  cmp      w22, w8
L0196  b.ge     L0286
L0197  ldr      x2, [x29]
L0198  add      x8, sp, #8
L0199  mov      w1, w22
L0200  bl       ext_00279
L0201  ldrb     w8, [sp, #0x14]
L0202  cmp      w8, #1
L0203  b.ne     L0275
L0204  ldr      x0, [x19, #0x58]
L0205  cbz      x0, L0297
L0206  ldr      x2, [x29]
L0207  add      x8, sp, #8
L0208  mov      w1, w22
L0209  bl       ext_00279
L0210  ldr      x23, [x21, #0x18]
L0211  cbz      x23, L0297
L0212  ldr      x0, [x28]
L0213  ldrb     w20, [sp, #0x1c]
L0214  ldr      w8, [x0, #0xe0]
L0215  cbnz     w8, L0217
L0216  bl       ext_00016
L0217  ldr      w8, [x23, #0x18]
L0218  cbz      w8, L0298
L0219  add      x0, x23, #0x20
L0220  mov      x1, xzr
L0221  bl       FP::AsInt
L0222  cmp      w0, w20
L0223  b.ne     L0275
L0224  ldr      x0, [x19, #0x58]
L0225  cbz      x0, L0297
L0226  mov      x20, xzr
L0227  mov      x25, #0x200000000
L0228  ldr      x2, [x29]
L0229  add      x8, sp, #8
L0230  mov      w1, w22
L0231  bl       ext_00279
L0232  ldr      x8, [sp, #8]
L0233  cbz      x8, L0297
L0234  ldrsw    x8, [x8, #0x18]
L0235  cmp      x20, x8
L0236  b.ge     L0279
L0237  ldr      x23, [x21, #0x18]
L0238  cbz      x23, L0297
L0239  ldr      x0, [x28]
L0240  ldr      w8, [x0, #0xe0]
L0241  cbnz     w8, L0243
L0242  bl       ext_00016
L0243  ldr      w8, [x23, #0x18]
L0244  add      x20, x20, #2
L0245  cmp      x20, x8
L0246  b.hs     L0298
L0247  add      x8, x23, x25, asr #29
L0248  add      x0, x8, #0x20
L0249  mov      x1, xzr
L0250  bl       FP::AsInt
L0251  ldr      x9, [x19, #0x58]
L0252  cbz      x9, L0297
L0253  ldr      x2, [x29]
L0254  mov      w23, w0
L0255  add      x8, sp, #8
L0256  mov      x0, x9
L0257  mov      w1, w22
L0258  bl       ext_00279
L0259  ldr      x0, [sp, #8]
L0260  cbz      x0, L0297
L0261  adrp     x8, ext_00023
L0262  ldr      x8, [x8, #0x548]
L0263  sub      x24, x20, #2
L0264  mov      w1, w24
L0265  ldr      x2, [x8]
L0266  bl       ext_00193
L0267  cmp      w0, w23
L0268  b.ne     L0275
L0269  ldr      x0, [x19, #0x58]
L0270  mov      x8, #0x100000000
L0271  add      x25, x25, x8
L0272  add      x20, x24, #1
L0273  cbnz     x0, L0228
L0274  b        L0297
L0275  ldr      x0, [x19, #0x58]
L0276  add      w22, w22, #1
L0277  cbnz     x0, L0194
L0278  b        L0297
L0279  ldr      x0, [x19, #0x58]
L0280  cbz      x0, L0297
L0281  adrp     x8, ext_00202
L0282  ldr      x8, [x8, #0x4a0]
L0283  mov      w1, w22
L0284  ldr      x2, [x8]
L0285  bl       ext_00466
L0286  add      x27, x27, #1
L0287  cmp      x27, #4
L0288  b.ne     L0061
L0289  ldp      x29, x30, [sp, #0x70]
L0290  ldp      x20, x19, [sp, #0x60]
L0291  ldp      x22, x21, [sp, #0x50]
L0292  ldp      x24, x23, [sp, #0x40]
L0293  ldp      x26, x25, [sp, #0x30]
L0294  ldp      x28, x27, [sp, #0x20]
L0295  add      sp, sp, #0x80
L0296  ret
L0297  bl       ext_00011
L0298  bl       ext_00012

; 101615  GamePlaySkillCtrl::GetAllSelectedSkillCnt()
L0000  sub      sp, sp, #0x70
L0001  str      x22, [sp, #0x40]
L0002  stp      x21, x20, [sp, #0x50]
L0003  stp      x19, x30, [sp, #0x60]
L0004  adrp     x22, ext_00000
L0005  adrp     x21, ext_00001
L0006  adrp     x19, ext_00001
L0007  ldrb     w8, [x22, #0x9a9]
L0008  ldr      x21, [x21, #0xa70]
L0009  ldr      x19, [x19, #0xe28]
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0041
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0x398]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0x3a0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00202
L0019  ldr      x0, [x0, #0x3a8]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00202
L0022  ldr      x0, [x0, #0x3b0]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00202
L0025  ldr      x0, [x0, #0x3b8]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00202
L0028  ldr      x0, [x0, #0x3c0]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00001
L0031  ldr      x0, [x0, #0xa58]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00001
L0034  ldr      x0, [x0, #0xe28]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00001
L0037  ldr      x0, [x0, #0xa70]
L0038  bl       ext_00002
L0039  mov      w8, #1
L0040  strb     w8, [x22, #0x9a9]
L0041  ldr      x0, [x21]
L0042  movi     v0.2d, #0000000000000000
L0043  stp      q0, q0, [sp, #0x20]
L0044  bl       ext_00004
L0045  ldr      x1, [x19]
L0046  mov      x19, x0
L0047  bl       ext_00107
L0048  ldr      x0, [x20, #0x20]
L0049  cbz      x0, L0106
L0050  adrp     x8, ext_00202
L0051  ldr      x8, [x8, #0x398]
L0052  adrp     x21, ext_00202
L0053  adrp     x22, ext_00001
L0054  adrp     x20, ext_00202
L0055  ldr      x1, [x8]
L0056  ldr      x21, [x21, #0x3a8]
L0057  ldr      x22, [x22, #0xa58]
L0058  ldr      x20, [x20, #0x3a0]
L0059  mov      x8, sp
L0060  bl       ext_00467
L0061  ldp      q0, q1, [sp]
L0062  stp      q0, q1, [sp, #0x20]
L0063  ldr      x1, [x21]
L0064  add      x0, sp, #0x20
L0065  bl       ext_00468
L0066  tbz      w0, #0, L0093
L0067  ldr      w8, [sp, #0x34]
L0068  cmp      w8, #1
L0069  b.lt     L0063
L0070  cbz      x19, L0102
L0071  ldr      w10, [x19, #0x1c]
L0072  ldr      w1, [sp, #0x30]
L0073  ldr      x8, [x19, #0x10]
L0074  ldr      x9, [x22]
L0075  add      w10, w10, #1
L0076  str      w10, [x19, #0x1c]
L0077  cbz      x8, L0104
L0078  ldrsw    x10, [x19, #0x18]
L0079  ldr      w11, [x8, #0x18]
L0080  cmp      w10, w11
L0081  b.hs     L0087
L0082  add      w9, w10, #1
L0083  add      x8, x8, x10, lsl #2
L0084  str      w9, [x19, #0x18]
L0085  str      w1, [x8, #0x20]
L0086  b        L0063
L0087  ldr      x8, [x9, #0x20]
L0088  ldr      x8, [x8, #0xc0]
L0089  ldr      x2, [x8, #0x70]
L0090  mov      x0, x19
L0091  bl       ext_00037
L0092  b        L0063
L0093  ldr      x1, [x20]
L0094  add      x0, sp, #0x20
L0095  bl       ext_00469
L0096  mov      x0, x19
L0097  ldp      x19, x30, [sp, #0x60]
L0098  ldp      x21, x20, [sp, #0x50]
L0099  ldr      x22, [sp, #0x40]
L0100  add      sp, sp, #0x70
L0101  ret
L0102  mov      x22, x20
L0103  bl       ext_00011
L0104  mov      x22, x20
L0105  bl       ext_00011
L0106  bl       ext_00011
L0107  b        L0110
L0108  b        L0109
L0109  mov      x22, x20
L0110  mov      x20, x0
L0111  cmp      w1, #1
L0112  b.ne     L0123
L0113  mov      x0, x20
L0114  bl       ext_00129
L0115  ldr      x21, [x0]
L0116  bl       ext_00130
L0117  ldr      x1, [x22]
L0118  add      x0, sp, #0x20
L0119  bl       ext_00469
L0120  cbz      x21, L0096
L0121  mov      x0, x21
L0122  bl       ext_00131
L0123  mov      x21, xzr
L0124  b        L0126
L0125  mov      x20, x0
L0126  ldr      x1, [x22]
L0127  add      x0, sp, #0x20
L0128  bl       ext_00469
L0129  cbnz     x21, L0132
L0130  mov      x0, x20
L0131  bl       ext_00132
L0132  mov      x0, x21
L0133  bl       ext_00131
L0134  bl       ext_00133

; 101616  GamePlaySkillCtrl::GetAllSelectedJueSkillCnt()
L0000  sub      sp, sp, #0x70
L0001  str      x22, [sp, #0x40]
L0002  stp      x21, x20, [sp, #0x50]
L0003  stp      x19, x30, [sp, #0x60]
L0004  adrp     x22, ext_00000
L0005  adrp     x21, ext_00001
L0006  adrp     x19, ext_00001
L0007  ldrb     w8, [x22, #0x9aa]
L0008  ldr      x21, [x21, #0xa70]
L0009  ldr      x19, [x19, #0xe28]
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0041
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0x398]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0x3a0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00202
L0019  ldr      x0, [x0, #0x3a8]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00202
L0022  ldr      x0, [x0, #0x3b0]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00202
L0025  ldr      x0, [x0, #0x3b8]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00202
L0028  ldr      x0, [x0, #0x3c0]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00001
L0031  ldr      x0, [x0, #0xa58]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00001
L0034  ldr      x0, [x0, #0xe28]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00001
L0037  ldr      x0, [x0, #0xa70]
L0038  bl       ext_00002
L0039  mov      w8, #1
L0040  strb     w8, [x22, #0x9aa]
L0041  ldr      x0, [x21]
L0042  movi     v0.2d, #0000000000000000
L0043  stp      q0, q0, [sp, #0x20]
L0044  bl       ext_00004
L0045  ldr      x1, [x19]
L0046  mov      x19, x0
L0047  bl       ext_00107
L0048  ldr      x0, [x20, #0x28]
L0049  cbz      x0, L0106
L0050  adrp     x8, ext_00202
L0051  ldr      x8, [x8, #0x398]
L0052  adrp     x21, ext_00202
L0053  adrp     x22, ext_00001
L0054  adrp     x20, ext_00202
L0055  ldr      x1, [x8]
L0056  ldr      x21, [x21, #0x3a8]
L0057  ldr      x22, [x22, #0xa58]
L0058  ldr      x20, [x20, #0x3a0]
L0059  mov      x8, sp
L0060  bl       ext_00467
L0061  ldp      q0, q1, [sp]
L0062  stp      q0, q1, [sp, #0x20]
L0063  ldr      x1, [x21]
L0064  add      x0, sp, #0x20
L0065  bl       ext_00468
L0066  tbz      w0, #0, L0093
L0067  ldr      w8, [sp, #0x34]
L0068  cmp      w8, #1
L0069  b.lt     L0063
L0070  cbz      x19, L0102
L0071  ldr      w10, [x19, #0x1c]
L0072  ldr      w1, [sp, #0x30]
L0073  ldr      x8, [x19, #0x10]
L0074  ldr      x9, [x22]
L0075  add      w10, w10, #1
L0076  str      w10, [x19, #0x1c]
L0077  cbz      x8, L0104
L0078  ldrsw    x10, [x19, #0x18]
L0079  ldr      w11, [x8, #0x18]
L0080  cmp      w10, w11
L0081  b.hs     L0087
L0082  add      w9, w10, #1
L0083  add      x8, x8, x10, lsl #2
L0084  str      w9, [x19, #0x18]
L0085  str      w1, [x8, #0x20]
L0086  b        L0063
L0087  ldr      x8, [x9, #0x20]
L0088  ldr      x8, [x8, #0xc0]
L0089  ldr      x2, [x8, #0x70]
L0090  mov      x0, x19
L0091  bl       ext_00037
L0092  b        L0063
L0093  ldr      x1, [x20]
L0094  add      x0, sp, #0x20
L0095  bl       ext_00469
L0096  mov      x0, x19
L0097  ldp      x19, x30, [sp, #0x60]
L0098  ldp      x21, x20, [sp, #0x50]
L0099  ldr      x22, [sp, #0x40]
L0100  add      sp, sp, #0x70
L0101  ret
L0102  mov      x22, x20
L0103  bl       ext_00011
L0104  mov      x22, x20
L0105  bl       ext_00011
L0106  bl       ext_00011
L0107  b        L0110
L0108  b        L0109
L0109  mov      x22, x20
L0110  mov      x20, x0
L0111  cmp      w1, #1
L0112  b.ne     L0123
L0113  mov      x0, x20
L0114  bl       ext_00129
L0115  ldr      x21, [x0]
L0116  bl       ext_00130
L0117  ldr      x1, [x22]
L0118  add      x0, sp, #0x20
L0119  bl       ext_00469
L0120  cbz      x21, L0096
L0121  mov      x0, x21
L0122  bl       ext_00131
L0123  mov      x21, xzr
L0124  b        L0126
L0125  mov      x20, x0
L0126  ldr      x1, [x22]
L0127  add      x0, sp, #0x20
L0128  bl       ext_00469
L0129  cbnz     x21, L0132
L0130  mov      x0, x20
L0131  bl       ext_00132
L0132  mov      x0, x21
L0133  bl       ext_00131
L0134  bl       ext_00133

; 101617  GamePlaySkillCtrl::AddGongFaTagCnt(tagID)
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x21, ext_00000
L0007  ldrb     w8, [x21, #0x9ab]
L0008  mov      w19, w1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0037
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x480]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x488]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xcc0]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00202
L0021  ldr      x0, [x0, #0x490]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00191
L0024  ldr      x0, [x0, #0xd60]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00001
L0027  ldr      x0, [x0, #0xa08]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00191
L0030  ldr      x0, [x0, #0xe68]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00001
L0033  ldr      x0, [x0, #0xa10]
L0034  bl       ext_00002
L0035  mov      w8, #1
L0036  strb     w8, [x21, #0x9ab]
L0037  ldr      w9, [x20, #0x98]
L0038  ldr      x8, [x20, #0x10]
L0039  add      w9, w9, #1
L0040  str      w9, [x20, #0x98]
L0041  cbz      x8, L0169
L0042  ldr      x8, [x8, #0x28]
L0043  cbz      x8, L0169
L0044  ldr      x21, [x8, #0x80]
L0045  cbz      x21, L0169
L0046  ldr      w8, [x21, #0x18]
L0047  adrp     x24, ext_00191
L0048  ldr      x24, [x24, #0xe68]
L0049  cmp      w8, #1
L0050  b.lt     L0063
L0051  mov      w22, wzr
L0052  ldr      x2, [x24]
L0053  mov      x0, x21
L0054  mov      w1, w22
L0055  bl       ext_00039
L0056  mov      x1, x0
L0057  mov      x0, x20
L0058  bl       GamePlaySkillCtrl::AddGongFaBuff
L0059  ldr      w8, [x21, #0x18]
L0060  add      w22, w22, #1
L0061  cmp      w22, w8
L0062  b.lt     L0052
L0063  ldr      x8, [x20, #0x10]
L0064  cbz      x8, L0169
L0065  ldr      x8, [x8, #0x38]
L0066  cbz      x8, L0169
L0067  ldr      x1, [x8, #0x28]
L0068  mov      x0, x20
L0069  bl       GamePlaySkillCtrl::AddGongFaBuff
L0070  ldr      x8, [x20, #0x10]
L0071  cbz      x8, L0169
L0072  adrp     x23, ext_00001
L0073  adrp     x28, ext_00202
L0074  adrp     x26, ext_00202
L0075  adrp     x27, ext_00001
L0076  adrp     x25, ext_00202
L0077  ldr      x23, [x23, #0xa10]
L0078  ldr      x28, [x28, #0x488]
L0079  ldr      x26, [x26, #0x480]
L0080  ldr      x27, [x27, #0xcc0]
L0081  ldr      x25, [x25, #0x490]
L0082  mov      w22, wzr
L0083  ldr      x8, [x8, #0x30]
L0084  cbz      x8, L0169
L0085  ldr      x0, [x8, #0x30]
L0086  cbz      x0, L0169
L0087  ldr      w8, [x0, #0x18]
L0088  cmp      w22, w8
L0089  b.ge     L0100
L0090  ldr      x2, [x23]
L0091  mov      w1, w22
L0092  bl       ext_00039
L0093  mov      x1, x0
L0094  mov      x0, x20
L0095  bl       GamePlaySkillCtrl::AddGongFaBuff
L0096  ldr      x8, [x20, #0x10]
L0097  add      w22, w22, #1
L0098  cbnz     x8, L0083
L0099  b        L0169
L0100  tst      w19, #0xff
L0101  b.eq     L0170
L0102  ldr      x0, [x20, #0x88]
L0103  cbz      x0, L0169
L0104  ldr      x2, [x28]
L0105  mov      w1, w19
L0106  bl       ext_00470
L0107  ldr      x22, [x20, #0x88]
L0108  cbz      x22, L0169
L0109  tbz      w0, #0, L0120
L0110  ldr      x2, [x27]
L0111  mov      x0, x22
L0112  mov      w1, w19
L0113  bl       ext_00079
L0114  ldr      x3, [x25]
L0115  add      w2, w0, #1
L0116  mov      x0, x22
L0117  mov      w1, w19
L0118  bl       ext_00471
L0119  b        L0125
L0120  ldr      x3, [x26]
L0121  mov      w2, #1
L0122  mov      x0, x22
L0123  mov      w1, w19
L0124  bl       ext_00472
L0125  ldr      w8, [x21, #0x18]
L0126  cmp      w8, #1
L0127  b.lt     L0141
L0128  mov      w22, wzr
L0129  ldr      x2, [x24]
L0130  mov      x0, x21
L0131  mov      w1, w22
L0132  bl       ext_00039
L0133  mov      x1, x0
L0134  mov      x0, x20
L0135  mov      w2, w19
L0136  bl       GamePlaySkillCtrl::AddTagBuff
L0137  ldr      w8, [x21, #0x18]
L0138  add      w22, w22, #1
L0139  cmp      w22, w8
L0140  b.lt     L0129
L0141  ldr      x8, [x20, #0x10]
L0142  cbz      x8, L0169
L0143  ldr      x8, [x8, #0x38]
L0144  cbz      x8, L0169
L0145  ldr      x1, [x8, #0x28]
L0146  mov      x0, x20
L0147  mov      w2, w19
L0148  bl       GamePlaySkillCtrl::AddTagBuff
L0149  ldr      x8, [x20, #0x10]
L0150  cbz      x8, L0169
L0151  mov      w21, wzr
L0152  ldr      x8, [x8, #0x30]
L0153  cbz      x8, L0169
L0154  ldr      x0, [x8, #0x30]
L0155  cbz      x0, L0169
L0156  ldr      w8, [x0, #0x18]
L0157  cmp      w21, w8
L0158  b.ge     L0170
L0159  ldr      x2, [x23]
L0160  mov      w1, w21
L0161  bl       ext_00039
L0162  mov      x1, x0
L0163  mov      x0, x20
L0164  mov      w2, w19
L0165  bl       GamePlaySkillCtrl::AddTagBuff
L0166  ldr      x8, [x20, #0x10]
L0167  add      w21, w21, #1
L0168  cbnz     x8, L0152
L0169  bl       ext_00011
L0170  ldp      x19, x30, [sp, #0x50]
L0171  ldp      x21, x20, [sp, #0x40]
L0172  ldp      x23, x22, [sp, #0x30]
L0173  ldp      x25, x24, [sp, #0x20]
L0174  ldp      x27, x26, [sp, #0x10]
L0175  ldr      x28, [sp], #0x60
L0176  ret

; 101618  GamePlaySkillCtrl::AddGongFaBuff(actorEntity)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x9ac]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0xc68]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x4b8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x4c0]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0x9ac]
L0019  mov      x0, x19
L0020  mov      x1, xzr
L0021  mov      x2, xzr
L0022  str      xzr, [sp, #8]
L0023  bl       ActorEntity::op_Equality
L0024  tbnz     w0, #0, L0054
L0025  cbz      x19, L0053
L0026  ldr      x0, [x19, #0x240]
L0027  cbz      x0, L0053
L0028  adrp     x8, ext_00001
L0029  ldr      x8, [x8, #0xc68]
L0030  add      x2, sp, #8
L0031  mov      w1, wzr
L0032  ldr      x3, [x8]
L0033  bl       ext_00071
L0034  tbz      w0, #0, L0054
L0035  ldr      x0, [sp, #8]
L0036  cbz      x0, L0053
L0037  adrp     x22, ext_00202
L0038  ldr      x22, [x22, #0x4c0]
L0039  mov      w21, wzr
L0040  ldr      w8, [x0, #0x18]
L0041  cmp      w21, w8
L0042  b.ge     L0054
L0043  ldr      x2, [x22]
L0044  mov      w1, w21
L0045  bl       ext_00039
L0046  mov      x2, x0
L0047  mov      x0, x20
L0048  mov      x1, x19
L0049  bl       GamePlaySkillCtrl::AddBuffByGongFaTag
L0050  ldr      x0, [sp, #8]
L0051  add      w21, w21, #1
L0052  cbnz     x0, L0040
L0053  bl       ext_00011
L0054  ldp      x19, x30, [sp, #0x20]
L0055  ldp      x21, x20, [sp, #0x10]
L0056  ldr      x22, [sp], #0x30
L0057  ret

; 101619  GamePlaySkillCtrl::AddTagBuff(actorEntity, tagID)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0x9ad]
L0006  mov      w21, w2
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0021
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xc68]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0x4b8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0x4c0]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x22, #0x9ad]
L0021  mov      x0, x19
L0022  mov      x1, xzr
L0023  mov      x2, xzr
L0024  str      xzr, [sp, #8]
L0025  bl       ActorEntity::op_Equality
L0026  tbnz     w0, #0, L0080
L0027  cbz      x19, L0079
L0028  ldr      x0, [x19, #0x240]
L0029  cbz      x0, L0079
L0030  adrp     x23, ext_00001
L0031  ldr      x23, [x23, #0xc68]
L0032  adrp     x22, ext_00202
L0033  add      x2, sp, #8
L0034  mov      w1, w21
L0035  ldr      x3, [x23]
L0036  ldr      x22, [x22, #0x4c0]
L0037  bl       ext_00071
L0038  tbz      w0, #0, L0056
L0039  ldr      x0, [sp, #8]
L0040  cbz      x0, L0079
L0041  mov      w21, wzr
L0042  ldr      w8, [x0, #0x18]
L0043  cmp      w21, w8
L0044  b.ge     L0056
L0045  ldr      x2, [x22]
L0046  mov      w1, w21
L0047  bl       ext_00039
L0048  mov      x2, x0
L0049  mov      x0, x20
L0050  mov      x1, x19
L0051  bl       GamePlaySkillCtrl::AddBuffByGongFaTag
L0052  ldr      x0, [sp, #8]
L0053  add      w21, w21, #1
L0054  cbnz     x0, L0042
L0055  b        L0079
L0056  ldr      x0, [x19, #0x240]
L0057  cbz      x0, L0079
L0058  ldr      x3, [x23]
L0059  add      x2, sp, #8
L0060  mov      w1, #6
L0061  bl       ext_00071
L0062  tbz      w0, #0, L0080
L0063  ldr      x0, [sp, #8]
L0064  cbz      x0, L0079
L0065  mov      w21, wzr
L0066  ldr      w8, [x0, #0x18]
L0067  cmp      w21, w8
L0068  b.ge     L0080
L0069  ldr      x2, [x22]
L0070  mov      w1, w21
L0071  bl       ext_00039
L0072  mov      x2, x0
L0073  mov      x0, x20
L0074  mov      x1, x19
L0075  bl       GamePlaySkillCtrl::AddBuffByGongFaTag
L0076  ldr      x0, [sp, #8]
L0077  add      w21, w21, #1
L0078  cbnz     x0, L0066
L0079  bl       ext_00011
L0080  ldp      x19, x30, [sp, #0x30]
L0081  ldp      x21, x20, [sp, #0x20]
L0082  ldp      x23, x22, [sp, #0x10]
L0083  add      sp, sp, #0x40
L0084  ret

; 101620  GamePlaySkillCtrl::AddBuffByGongFaTag(actorEntity, buffData)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x9ae]
L0005  mov      x19, x2
L0006  mov      x20, x1
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0xcb0]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xcb8]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x9ae]
L0016  cbz      x19, L0066
L0017  ldr      w8, [x19, #0x14]
L0018  cmp      w8, #1
L0019  b.eq     L0027
L0020  cbnz     w8, L0062
L0021  ldr      w2, [x19, #0x10]
L0022  mov      x1, x20
L0023  ldp      x19, x30, [sp, #0x20]
L0024  ldp      x21, x20, [sp, #0x10]
L0025  ldr      x22, [sp], #0x30
L0026  b        GamePlaySkillCtrl::AddBuffByGongFaTag
L0027  cbz      x20, L0066
L0028  ldr      x8, [x20, #0x10]
L0029  cbz      x8, L0066
L0030  ldr      x0, [x8, #0x40]
L0031  cbz      x0, L0066
L0032  ldrb     w5, [x20, #0x89]
L0033  ldr      w1, [x20, #0x58]
L0034  mov      w2, wzr
L0035  mov      w3, wzr
L0036  mov      w4, wzr
L0037  mov      x6, xzr
L0038  bl       ActorEntityMgr::GetAllActorsBySide
L0039  ldrb     w2, [x20, #0x89]
L0040  mov      x1, x20
L0041  mov      x3, xzr
L0042  bl       BuffFuncHelper::GetSamePlayerActors
L0043  cbz      x0, L0066
L0044  ldr      w8, [x0, #0x18]
L0045  mov      x20, x0
L0046  cmp      w8, #1
L0047  b.lt     L0062
L0048  adrp     x22, ext_00001
L0049  ldr      x22, [x22, #0xcb8]
L0050  mov      w21, wzr
L0051  ldr      x2, [x22]
L0052  mov      x0, x20
L0053  mov      w1, w21
L0054  bl       ext_00039
L0055  ldr      w2, [x19, #0x10]
L0056  mov      x1, x0
L0057  bl       GamePlaySkillCtrl::AddBuffByGongFaTag
L0058  ldr      w8, [x20, #0x18]
L0059  add      w21, w21, #1
L0060  cmp      w21, w8
L0061  b.lt     L0051
L0062  ldp      x19, x30, [sp, #0x20]
L0063  ldp      x21, x20, [sp, #0x10]
L0064  ldr      x22, [sp], #0x30
L0065  ret
L0066  bl       ext_00011

; 101621  GamePlaySkillCtrl::AddBuffByGongFaTag(actorEntity, buffId)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0014
L0002  ldr      x0, [x1, #0xa0]
L0003  mov      x8, x1
L0004  cbz      x0, L0014
L0005  mov      w6, #1
L0006  mov      w1, w2
L0007  mov      x2, x8
L0008  mov      w3, wzr
L0009  mov      w4, wzr
L0010  mov      w5, wzr
L0011  mov      x7, xzr
L0012  ldr      x30, [sp], #0x10
L0013  b        BuffManger::AddBuff
L0014  bl       ext_00011

; 101622  GamePlaySkillCtrl::OnBossBornOrDeadLearn(isBorn)
L0000  sub      sp, sp, #0xa0
L0001  stp      x28, x27, [sp, #0x40]
L0002  stp      x26, x25, [sp, #0x50]
L0003  stp      x24, x23, [sp, #0x60]
L0004  stp      x22, x21, [sp, #0x70]
L0005  stp      x20, x19, [sp, #0x80]
L0006  stp      x29, x30, [sp, #0x90]
L0007  adrp     x21, ext_00000
L0008  ldrb     w8, [x21, #0x9af]
L0009  mov      w20, w1
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0044
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0x4c8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0x4d0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00202
L0019  ldr      x0, [x0, #0x4d8]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00202
L0022  ldr      x0, [x0, #0x4e0]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00202
L0025  ldr      x0, [x0, #0x4a8]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00191
L0028  ldr      x0, [x0, #0xd60]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00001
L0031  ldr      x0, [x0, #0xa08]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00191
L0034  ldr      x0, [x0, #0xe68]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00001
L0037  ldr      x0, [x0, #0xa10]
L0038  bl       ext_00002
L0039  adrp     x0, ext_00202
L0040  ldr      x0, [x0, #0x4b0]
L0041  bl       ext_00002
L0042  mov      w8, #1
L0043  strb     w8, [x21, #0x9af]
L0044  mov      x0, x19
L0045  stp      xzr, xzr, [sp, #0x28]
L0046  str      xzr, [sp, #0x20]
L0047  bl       GamePlaySkillCtrl::get_Context
L0048  cbz      x0, L0235
L0049  ldrb     w8, [x0, #0xa8]
L0050  cbnz     w8, L0227
L0051  tst      w20, #1
L0052  mov      w8, #0x80
L0053  mov      w9, #0x78
L0054  csel     x8, x9, x8, ne
L0055  ldr      x20, [x19, x8]
L0056  cbz      x20, L0235
L0057  ldr      w8, [x20, #0x18]
L0058  cmp      w8, #1
L0059  b.lt     L0227
L0060  adrp     x27, ext_00202
L0061  adrp     x29, ext_00202
L0062  adrp     x26, ext_00191
L0063  adrp     x28, ext_00001
L0064  ldr      x27, [x27, #0x4b0]
L0065  ldr      x29, [x29, #0x4d0]
L0066  ldr      x26, [x26, #0xe68]
L0067  ldr      x28, [x28, #0xa10]
L0068  mov      w21, wzr
L0069  ldr      x2, [x27]
L0070  add      x8, sp, #8
L0071  mov      x0, x20
L0072  mov      w1, w21
L0073  bl       ext_00279
L0074  ldrb     w8, [sp, #0x1c]
L0075  cbnz     w8, L0171
L0076  ldr      x2, [x27]
L0077  add      x8, sp, #8
L0078  mov      x0, x20
L0079  mov      w1, w21
L0080  bl       ext_00279
L0081  ldr      x0, [sp, #8]
L0082  cbz      x0, L0235
L0083  adrp     x8, ext_00202
L0084  ldr      x8, [x8, #0x4e0]
L0085  ldr      x1, [x8]
L0086  add      x8, sp, #8
L0087  bl       ext_00203
L0088  ldur     q0, [sp, #8]
L0089  ldr      x8, [sp, #0x18]
L0090  str      q0, [sp, #0x20]
L0091  str      x8, [sp, #0x30]
L0092  ldr      x1, [x29]
L0093  add      x0, sp, #0x20
L0094  bl       ext_00204
L0095  tbz      w0, #0, L0166
L0096  ldr      x8, [x19, #0x10]
L0097  cbz      x8, L0184
L0098  ldr      x8, [x8, #0x28]
L0099  cbz      x8, L0186
L0100  ldr      x23, [x8, #0x40]
L0101  cbz      x23, L0188
L0102  ldr      w8, [x23, #0x18]
L0103  ldr      w22, [sp, #0x30]
L0104  cmp      w8, #1
L0105  b.lt     L0131
L0106  mov      w24, wzr
L0107  ldr      x2, [x26]
L0108  mov      x0, x23
L0109  mov      w1, w24
L0110  bl       ext_00039
L0111  cbz      x0, L0176
L0112  ldr      x25, [x0, #0xa0]
L0113  ldr      x2, [x26]
L0114  mov      x0, x23
L0115  mov      w1, w24
L0116  bl       ext_00039
L0117  cbz      x25, L0178
L0118  mov      x2, x0
L0119  mov      w6, #1
L0120  mov      x0, x25
L0121  mov      w1, w22
L0122  mov      w3, wzr
L0123  mov      w4, wzr
L0124  mov      w5, wzr
L0125  mov      x7, xzr
L0126  bl       BuffManger::AddBuff
L0127  ldr      w8, [x23, #0x18]
L0128  add      w24, w24, #1
L0129  cmp      w24, w8
L0130  b.lt     L0107
L0131  ldr      x8, [x19, #0x10]
L0132  cbz      x8, L0190
L0133  ldr      x8, [x8, #0x30]
L0134  cbz      x8, L0192
L0135  ldr      x23, [x8, #0x30]
L0136  cbz      x23, L0194
L0137  ldr      w8, [x23, #0x18]
L0138  cmp      w8, #1
L0139  b.lt     L0092
L0140  mov      w24, wzr
L0141  ldr      x2, [x28]
L0142  mov      x0, x23
L0143  mov      w1, w24
L0144  bl       ext_00039
L0145  cbz      x0, L0180
L0146  ldr      x25, [x0, #0xa0]
L0147  ldr      x2, [x28]
L0148  mov      x0, x23
L0149  mov      w1, w24
L0150  bl       ext_00039
L0151  cbz      x25, L0182
L0152  mov      x2, x0
L0153  mov      w6, #1
L0154  mov      x0, x25
L0155  mov      w1, w22
L0156  mov      w3, wzr
L0157  mov      w4, wzr
L0158  mov      w5, wzr
L0159  mov      x7, xzr
L0160  bl       BuffManger::AddBuff
L0161  ldr      w8, [x23, #0x18]
L0162  add      w24, w24, #1
L0163  cmp      w24, w8
L0164  b.lt     L0141
L0165  b        L0092
L0166  adrp     x8, ext_00202
L0167  ldr      x8, [x8, #0x4c8]
L0168  add      x0, sp, #0x20
L0169  ldr      x1, [x8]
L0170  bl       ext_00205
L0171  ldr      w8, [x20, #0x18]
L0172  add      w21, w21, #1
L0173  cmp      w21, w8
L0174  b.lt     L0069
L0175  b        L0227
L0176  bl       ext_00011
L0177  b        L0235
L0178  bl       ext_00011
L0179  b        L0235
L0180  bl       ext_00011
L0181  b        L0235
L0182  bl       ext_00011
L0183  b        L0235
L0184  bl       ext_00011
L0185  b        L0235
L0186  bl       ext_00011
L0187  b        L0235
L0188  bl       ext_00011
L0189  b        L0235
L0190  bl       ext_00011
L0191  b        L0235
L0192  bl       ext_00011
L0193  b        L0235
L0194  bl       ext_00011
L0195  b        L0235
L0196  b        L0212
L0197  b        L0212
L0198  b        L0212
L0199  b        L0212
L0200  b        L0212
L0201  b        L0212
L0202  b        L0212
L0203  b        L0212
L0204  b        L0212
L0205  b        L0212
L0206  b        L0212
L0207  b        L0212
L0208  b        L0212
L0209  b        L0212
L0210  b        L0212
L0211  b        L0212
L0212  mov      x22, x0
L0213  cmp      w1, #1
L0214  b.ne     L0236
L0215  mov      x0, x22
L0216  bl       ext_00129
L0217  ldr      x23, [x0]
L0218  bl       ext_00130
L0219  adrp     x8, ext_00202
L0220  ldr      x8, [x8, #0x4c8]
L0221  add      x0, sp, #0x20
L0222  ldr      x1, [x8]
L0223  bl       ext_00205
L0224  cbz      x23, L0171
L0225  mov      x0, x23
L0226  bl       ext_00131
L0227  ldp      x29, x30, [sp, #0x90]
L0228  ldp      x20, x19, [sp, #0x80]
L0229  ldp      x22, x21, [sp, #0x70]
L0230  ldp      x24, x23, [sp, #0x60]
L0231  ldp      x26, x25, [sp, #0x50]
L0232  ldp      x28, x27, [sp, #0x40]
L0233  add      sp, sp, #0xa0
L0234  ret
L0235  bl       ext_00011
L0236  mov      x23, xzr
L0237  b        L0239
L0238  mov      x22, x0
L0239  adrp     x8, ext_00202
L0240  ldr      x8, [x8, #0x4c8]
L0241  ldr      x1, [x8]
L0242  add      x0, sp, #0x20
L0243  bl       ext_00205
L0244  cbnz     x23, L0247
L0245  mov      x0, x22
L0246  bl       ext_00132
L0247  mov      x0, x23
L0248  bl       ext_00131
L0249  bl       ext_00133

; 101623  GamePlaySkillCtrl::IsHaveLearnSkill(skillID)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x9b0]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0x458]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x9b0]
L0012  ldr      x0, [x20, #0x38]
L0013  cbz      x0, L0021
L0014  adrp     x8, ext_00202
L0015  ldr      x8, [x8, #0x458]
L0016  mov      w1, w19
L0017  ldp      x19, x30, [sp, #0x10]
L0018  ldr      x2, [x8]
L0019  ldp      x21, x20, [sp], #0x20
L0020  b        ext_00237
L0021  bl       ext_00011

; 101624  GamePlaySkillCtrl::IsHaveLearnSkillByGroupId(skillGroupID)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x9b1]
L0006  mov      w19, w1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xf80]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xa80]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xa88]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x21, #0x9b1]
L0020  ldr      x0, [x20, #0x38]
L0021  cbz      x0, L0053
L0022  adrp     x23, ext_00001
L0023  adrp     x24, ext_00191
L0024  ldr      x23, [x23, #0xa88]
L0025  ldr      x24, [x24, #0xf80]
L0026  mov      w21, wzr
L0027  ldr      w8, [x0, #0x18]
L0028  cmp      w21, w8
L0029  b.ge     L0054
L0030  ldr      x2, [x23]
L0031  mov      w1, w21
L0032  bl       ext_00038
L0033  ldr      x8, [x24]
L0034  mov      w22, w0
L0035  mov      x0, x8
L0036  bl       ext_00030
L0037  ldr      x8, [x20, #0x10]
L0038  cbz      x8, L0053
L0039  ldr      x8, [x8, #0x50]
L0040  cbz      x8, L0053
L0041  cbz      x0, L0053
L0042  ldr      w1, [x8, #0x1c]
L0043  mov      w2, w22
L0044  mov      x3, xzr
L0045  bl       GamePlaySkillCfgMgr::GetSkillRandomConfig
L0046  cbz      x0, L0050
L0047  ldr      w8, [x0, #0x18]
L0048  cmp      w8, w19
L0049  b.eq     L0056
L0050  ldr      x0, [x20, #0x38]
L0051  add      w21, w21, #1
L0052  cbnz     x0, L0027
L0053  bl       ext_00011
L0054  mov      w0, wzr
L0055  b        L0057
L0056  mov      w0, #1
L0057  ldp      x19, x30, [sp, #0x30]
L0058  ldp      x21, x20, [sp, #0x20]
L0059  ldp      x23, x22, [sp, #0x10]
L0060  ldr      x24, [sp], #0x40
L0061  ret

; 101625  GamePlaySkillCtrl::OnMonsterBornAddBuff(monsterEntity)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x9b2]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0x4e8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x4f0]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x9b2]
L0016  ldr      x0, [x20, #0xa0]
L0017  cbz      x0, L0072
L0018  adrp     x22, ext_00202
L0019  ldr      x22, [x22, #0x4f0]
L0020  mov      w21, wzr
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w21, w8
L0023  b.ge     L0073
L0024  ldr      x2, [x22]
L0025  mov      w1, w21
L0026  bl       ext_00473
L0027  ldr      x8, [x20, #0xa0]
L0028  cbz      x8, L0072
L0029  ldr      x2, [x22]
L0030  and      w23, w0, #0xff
L0031  mov      x0, x8
L0032  mov      w1, w21
L0033  bl       ext_00473
L0034  cbz      w23, L0066
L0035  and      x8, x0, #0xff
L0036  cmp      x8, #1
L0037  b.ne     L0046
L0038  cbz      x19, L0072
L0039  ldr      x8, [x19]
L0040  mov      x0, x19
L0041  ldr      x9, [x8, #0x248]
L0042  ldr      x1, [x8, #0x250]
L0043  blr      x9
L0044  tbz      w0, #0, L0061
L0045  b        L0069
L0046  ldr      x0, [x20, #0xa0]
L0047  cbz      x0, L0072
L0048  ldr      x2, [x22]
L0049  mov      w1, w21
L0050  bl       ext_00473
L0051  and      x8, x0, #0xff
L0052  cmp      x8, #2
L0053  b.ne     L0069
L0054  cbz      x19, L0072
L0055  ldr      x8, [x19]
L0056  mov      x0, x19
L0057  ldr      x9, [x8, #0x248]
L0058  ldr      x1, [x8, #0x250]
L0059  blr      x9
L0060  tbz      w0, #0, L0069
L0061  ldr      x0, [x20, #0xa0]
L0062  cbz      x0, L0072
L0063  ldr      x2, [x22]
L0064  mov      w1, w21
L0065  bl       ext_00473
L0066  mov      x2, x1
L0067  mov      x1, x19
L0068  bl       GamePlaySkillCtrl::AddBuff
L0069  ldr      x0, [x20, #0xa0]
L0070  add      w21, w21, #1
L0071  cbnz     x0, L0021
L0072  bl       ext_00011
L0073  ldp      x19, x30, [sp, #0x20]
L0074  ldp      x21, x20, [sp, #0x10]
L0075  ldp      x23, x22, [sp], #0x30
L0076  ret

; 101626  GamePlaySkillCtrl::AddBuff(actorEntity, buffIdList)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x9b3]
L0005  mov      x19, x2
L0006  mov      x20, x1
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00023
L0009  ldr      x0, [x0, #0x538]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0x548]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x9b3]
L0016  cbz      x19, L0046
L0017  ldr      w8, [x19, #0x18]
L0018  cmp      w8, #1
L0019  b.lt     L0042
L0020  adrp     x22, ext_00023
L0021  ldr      x22, [x22, #0x548]
L0022  mov      w21, wzr
L0023  ldr      x2, [x22]
L0024  mov      x0, x19
L0025  mov      w1, w21
L0026  bl       ext_00193
L0027  cbz      x20, L0046
L0028  mov      w1, w0
L0029  ldr      x0, [x20, #0xa0]
L0030  cbz      x0, L0046
L0031  mov      w6, #1
L0032  mov      x2, x20
L0033  mov      w3, wzr
L0034  mov      w4, wzr
L0035  mov      w5, wzr
L0036  mov      x7, xzr
L0037  bl       BuffManger::AddBuff
L0038  ldr      w8, [x19, #0x18]
L0039  add      w21, w21, #1
L0040  cmp      w21, w8
L0041  b.lt     L0023
L0042  ldp      x19, x30, [sp, #0x20]
L0043  ldp      x21, x20, [sp, #0x10]
L0044  ldr      x22, [sp], #0x30
L0045  ret
L0046  bl       ext_00011

; 101627  GamePlaySkillCtrl::SetCaptionInitLv(heroEntity)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  ldr      w8, [x0, #0x60]
L0004  cmp      w8, #1
L0005  b.lt     L0023
L0006  mov      x20, x1
L0007  cbz      x1, L0027
L0008  ldr      w21, [x20, #0x29c]
L0009  sub      w8, w8, w21
L0010  cmp      w8, #1
L0011  b.lt     L0023
L0012  mov      x19, x0
L0013  mov      w22, wzr
L0014  mov      w1, #1
L0015  mov      x0, x20
L0016  mov      x2, xzr
L0017  bl       HeroEntity::Upgrade
L0018  ldr      w8, [x19, #0x60]
L0019  add      w22, w22, #1
L0020  sub      w8, w8, w21
L0021  cmp      w22, w8
L0022  b.lt     L0014
L0023  ldp      x19, x30, [sp, #0x20]
L0024  ldp      x21, x20, [sp, #0x10]
L0025  ldr      x22, [sp], #0x30
L0026  ret
L0027  bl       ext_00011

; 101628  GamePlaySkillCtrl::IsCanLearnSkill()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x9b4]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0x448]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xa80]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xa88]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0x9b4]
L0018  ldr      x0, [x19, #0x20]
L0019  cbz      x0, L0061
L0020  adrp     x8, ext_00202
L0021  ldr      x8, [x8, #0x448]
L0022  ldr      x1, [x8]
L0023  bl       ext_00456
L0024  cmp      w0, #6
L0025  b.lt     L0062
L0026  mov      x0, x19
L0027  bl       GamePlaySkillCtrl::get_LearnedSkill
L0028  cbz      x0, L0061
L0029  adrp     x22, ext_00001
L0030  ldr      x22, [x22, #0xa88]
L0031  mov      w20, wzr
L0032  ldr      w8, [x0, #0x18]
L0033  cmp      w20, w8
L0034  b.ge     L0064
L0035  ldr      x8, [x19, #0x10]
L0036  cbz      x8, L0061
L0037  ldr      x21, [x8, #0x50]
L0038  mov      x0, x19
L0039  bl       GamePlaySkillCtrl::get_LearnedSkill
L0040  cbz      x0, L0061
L0041  ldr      x2, [x22]
L0042  mov      w1, w20
L0043  bl       ext_00038
L0044  cbz      x21, L0061
L0045  mov      w1, w0
L0046  mov      x0, x21
L0047  mov      x2, xzr
L0048  bl       RandomSkillCtrl::GetGroupIDBySkillID
L0049  ldr      x8, [x19, #0x10]
L0050  cbz      x8, L0061
L0051  mov      w1, w0
L0052  ldr      x0, [x8, #0x50]
L0053  cbz      x0, L0061
L0054  mov      x2, xzr
L0055  bl       RandomSkillCtrl::IsHaveLearnedAllHigherLvEquip
L0056  tbz      w0, #0, L0062
L0057  mov      x0, x19
L0058  add      w20, w20, #1
L0059  bl       GamePlaySkillCtrl::get_LearnedSkill
L0060  cbnz     x0, L0032
L0061  bl       ext_00011
L0062  mov      w0, #1
L0063  b        L0065
L0064  mov      w0, wzr
L0065  ldp      x19, x30, [sp, #0x20]
L0066  ldp      x21, x20, [sp, #0x10]
L0067  ldr      x22, [sp], #0x30
L0068  ret

; 101629  GamePlaySkillCtrl::TriggerAddBuffOrSkill(heroEntity, addType, addIdList)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0x9b5]
L0005  mov      x19, x3
L0006  mov      w21, w2
L0007  mov      x20, x1
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00023
L0010  ldr      x0, [x0, #0x538]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00023
L0013  ldr      x0, [x0, #0x548]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x22, #0x9b5]
L0017  adrp     x23, ext_00023
L0018  ldr      x23, [x23, #0x548]
L0019  cmp      w21, #2
L0020  b.eq     L0048
L0021  cmp      w21, #1
L0022  b.ne     L0077
L0023  cbz      x19, L0081
L0024  ldr      w8, [x19, #0x18]
L0025  cmp      w8, #1
L0026  b.lt     L0077
L0027  mov      w21, wzr
L0028  ldr      x2, [x23]
L0029  mov      x0, x19
L0030  mov      w1, w21
L0031  bl       ext_00193
L0032  cbz      x20, L0081
L0033  mov      w1, w0
L0034  ldr      x0, [x20, #0xa0]
L0035  cbz      x0, L0081
L0036  mov      w6, #1
L0037  mov      x2, x20
L0038  mov      w3, wzr
L0039  mov      w4, wzr
L0040  mov      w5, wzr
L0041  mov      x7, xzr
L0042  bl       BuffManger::AddBuff
L0043  ldr      w8, [x19, #0x18]
L0044  add      w21, w21, #1
L0045  cmp      w21, w8
L0046  b.lt     L0028
L0047  b        L0077
L0048  cbz      x19, L0081
L0049  ldr      w8, [x19, #0x18]
L0050  cmp      w8, #1
L0051  b.lt     L0077
L0052  mov      w21, wzr
L0053  ldr      x2, [x23]
L0054  mov      x0, x19
L0055  mov      w1, w21
L0056  bl       ext_00193
L0057  cbz      x20, L0081
L0058  mov      w22, w0
L0059  ldr      x0, [x20, #0x228]
L0060  cbz      x0, L0081
L0061  mov      w1, w22
L0062  mov      x2, xzr
L0063  bl       SkillCaster::StopAttachSkill
L0064  ldr      x0, [x20, #0x228]
L0065  cbz      x0, L0081
L0066  mov      w3, #1
L0067  mov      w1, w22
L0068  mov      x2, xzr
L0069  mov      w4, wzr
L0070  mov      x5, xzr
L0071  mov      x6, xzr
L0072  bl       SkillCaster::PlaySkill
L0073  ldr      w8, [x19, #0x18]
L0074  add      w21, w21, #1
L0075  cmp      w21, w8
L0076  b.lt     L0053
L0077  ldp      x19, x30, [sp, #0x20]
L0078  ldp      x21, x20, [sp, #0x10]
L0079  ldp      x23, x22, [sp], #0x30
L0080  ret
L0081  bl       ext_00011
