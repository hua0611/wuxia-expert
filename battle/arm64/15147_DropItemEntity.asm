; 101975  DropItemEntity::get_Context()
L0000  ldr      x0, [x0, #0x40]
L0001  ret

; 101976  DropItemEntity::get_name()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_00000
L0003  adrp     x20, ext_00202
L0004  ldrb     w8, [x19, #0xa8f]
L0005  ldr      x20, [x20, #0xb00]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0xb00]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x19, #0xa8f]
L0012  ldr      x0, [x20]
L0013  ldp      x19, x30, [sp, #0x10]
L0014  ldr      x20, [sp], #0x20
L0015  ret

; 101977  DropItemEntity::get_DropItemCfg()
L0000  ldr      x0, [x0, #0x48]
L0001  ret

; 101978  DropItemEntity::get_ItemId()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x48]
L0002  cbz      x8, L0006
L0003  ldr      w0, [x8, #0x10]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 101979  DropItemEntity::get_ItemState()
L0000  ldr      w0, [x0, #0x60]
L0001  ret

; 101980  DropItemEntity::set_ItemState(value)
L0000  str      w1, [x0, #0x60]
L0001  ret

; 101981  DropItemEntity::set_IsDestroy(value)
L0000  and      w8, w1, #1
L0001  strb     w8, [x0, #0x64]
L0002  ret

; 101982  DropItemEntity::get_ClickType()
L0000  ldr      w0, [x0, #0x68]
L0001  ret

; 101983  DropItemEntity::get_DelayShowTime()
L0000  ldr      x0, [x0, #0xc0]
L0001  ret

; 101984  DropItemEntity::get_PlayerID()
L0000  ldr      x0, [x0, #0x98]
L0001  ret

; 101985  DropItemEntity::.ctor(context)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x21, ext_00001
L0005  ldrb     w8, [x22, #0xa90]
L0006  ldr      x21, [x21, #0x698]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x22, #0xa90]
L0015  ldr      x0, [x21]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0020
L0018  bl       ext_00016
L0019  ldr      x0, [x21]
L0020  ldr      x8, [x0, #0xb8]
L0021  mov      x1, x19
L0022  mov      x2, xzr
L0023  ldr      x8, [x8, #0x30]
L0024  str      x8, [x20, #0xa0]
L0025  ldr      x8, [x0, #0xb8]
L0026  ldr      x8, [x8, #0x30]
L0027  str      x8, [x20, #0xa8]
L0028  ldr      x8, [x0, #0xb8]
L0029  ldr      x8, [x8, #0x30]
L0030  str      x8, [x20, #0xb0]
L0031  ldr      x8, [x0, #0xb8]
L0032  ldr      x8, [x8, #0x30]
L0033  str      x8, [x20, #0xb8]
L0034  ldr      x8, [x0, #0xb8]
L0035  mov      x0, x20
L0036  ldr      x8, [x8, #0x30]
L0037  str      x8, [x20, #0xc0]
L0038  bl       Entity::.ctor
L0039  str      x19, [x20, #0x40]
L0040  ldp      x19, x30, [sp, #0x20]
L0041  ldp      x21, x20, [sp, #0x10]
L0042  ldr      x22, [sp], #0x30
L0043  ret

; 101986  DropItemEntity::Init(dropItemMgr, itemCfg, targetPlayer, fromActorPos, delayShowTime, playerID, bootycfg)
L0000  sub      sp, sp, #0x40
L0001  str      x20, [sp, #0x20]
L0002  stp      x19, x30, [sp, #0x30]
L0003  str      x6, [x0, #0x98]
L0004  str      x2, [x0, #0x48]
L0005  stp      x1, x3, [x0, #0x70]
L0006  ldr      x8, [x4, #0x10]
L0007  ldr      q0, [x4]
L0008  str      x8, [x0, #0x90]
L0009  str      q0, [x0, #0x80]
L0010  cbz      x2, L0045
L0011  ldrb     w9, [x2, #0x14]
L0012  ldr      x8, [x0, #0x40]
L0013  mov      x19, x0
L0014  strb     wzr, [x0, #0x64]
L0015  str      w9, [x0, #0x50]
L0016  str      wzr, [x0, #0x60]
L0017  cbz      x8, L0045
L0018  ldr      x8, [x8, #0x20]
L0019  ldr      x9, [x19]
L0020  str      x7, [x19, #0x58]
L0021  str      x5, [x19, #0xc0]
L0022  str      x8, [x19, #0xa0]
L0023  ldp      x8, x1, [x9, #0x1c8]
L0024  mov      x0, x19
L0025  add      x20, x19, #0x80
L0026  blr      x8
L0027  ldr      x8, [x19]
L0028  mov      x0, x19
L0029  ldp      x9, x1, [x8, #0x1d8]
L0030  blr      x9
L0031  ldr      x8, [x20, #0x10]
L0032  ldr      q0, [x20]
L0033  mov      x1, sp
L0034  mov      x0, x19
L0035  mov      w2, wzr
L0036  str      x8, [sp, #0x10]
L0037  str      q0, [sp]
L0038  bl       DropItemEntity::SetPos
L0039  mov      x0, x19
L0040  ldp      x19, x30, [sp, #0x30]
L0041  ldr      x20, [sp, #0x20]
L0042  mov      x1, xzr
L0043  add      sp, sp, #0x40
L0044  b        Entity::CreateVisual
L0045  bl       ext_00011

; 101987  DropItemEntity::GetTypeId()
L0000  mov      w0, #0xb
L0001  ret

; 101988  DropItemEntity::SetPos(toPos, reqUpdate)
L0000  sub      sp, sp, #0x80
L0001  str      x20, [sp, #0x60]
L0002  stp      x19, x30, [sp, #0x70]
L0003  mov      x19, x0
L0004  ldr      x0, [x0, #0x30]
L0005  ldr      x8, [x1, #0x10]
L0006  ldr      q0, [x1]
L0007  str      x8, [sp, #0x50]
L0008  str      q0, [sp, #0x40]
L0009  cbz      x0, L0030
L0010  ldr      x8, [x0, #0x88]
L0011  ldur     q0, [x0, #0x78]
L0012  ldr      q1, [sp, #0x40]
L0013  ldr      x9, [sp, #0x50]
L0014  mov      w20, w2
L0015  add      x1, sp, #0x20
L0016  mov      x2, sp
L0017  mov      x3, xzr
L0018  str      x8, [sp, #0x10]
L0019  str      q0, [sp]
L0020  str      q1, [sp, #0x20]
L0021  str      x9, [sp, #0x30]
L0022  bl       EntityTransform::SetInitPos
L0023  tbz      w20, #0, L0026
L0024  ldr      x8, [x19, #0x70]
L0025  cbz      x8, L0030
L0026  ldp      x19, x30, [sp, #0x70]
L0027  ldr      x20, [sp, #0x60]
L0028  add      sp, sp, #0x80
L0029  ret
L0030  bl       ext_00011

; 101989  DropItemEntity::Destroy()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x0]
L0002  mov      x19, x0
L0003  ldp      x9, x1, [x8, #0x1e8]
L0004  blr      x9
L0005  mov      x0, x19
L0006  mov      x1, xzr
L0007  bl       Entity::DestoryVisual
L0008  mov      w8, #1
L0009  strb     w8, [x19, #0x64]
L0010  ldp      x19, x30, [sp], #0x10
L0011  ret

; 101990  DropItemEntity::Update()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x1, xzr
L0002  mov      x19, x0
L0003  bl       Entity::FlushVisualEvent
L0004  ldr      x8, [x19]
L0005  mov      x0, x19
L0006  ldp      x2, x1, [x8, #0x1b8]
L0007  ldp      x19, x30, [sp], #0x10
L0008  br       x2

; 101991  DropItemEntity::UpdateState()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x9, [x0, #0x40]
L0002  cbz      x9, L0018
L0003  ldr      w8, [x0, #0x60]
L0004  ldr      x1, [x9, #0x20]
L0005  cbz      w8, L0014
L0006  cmp      w8, #2
L0007  b.eq     L0012
L0008  cmp      w8, #3
L0009  b.ne     L0015
L0010  mov      w0, wzr
L0011  b        L0016
L0012  bl       DropItemEntity::CheckCollectTime
L0013  b        L0015
L0014  bl       DropItemEntity::UpdateAppearState
L0015  mov      w0, #1
L0016  ldr      x30, [sp], #0x10
L0017  ret
L0018  bl       ext_00011

; 101992  DropItemEntity::UpdateAppearState(curTime)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00001
L0005  ldrb     w8, [x21, #0xa91]
L0006  ldr      x22, [x22, #0x698]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0xa91]
L0015  ldr      x0, [x22]
L0016  ldr      x21, [x20, #0xa8]
L0017  ldr      w8, [x0, #0xe0]
L0018  cbnz     w8, L0020
L0019  bl       ext_00016
L0020  mov      w0, wzr
L0021  mov      x1, xzr
L0022  bl       FP::op_Implicit
L0023  mov      x1, x0
L0024  mov      x0, x21
L0025  mov      x2, xzr
L0026  bl       FP::op_GreaterThan
L0027  tbz      w0, #0, L0041
L0028  ldr      x0, [x22]
L0029  ldr      x21, [x20, #0xa0]
L0030  ldr      w8, [x0, #0xe0]
L0031  cbnz     w8, L0033
L0032  bl       ext_00016
L0033  mov      x0, x19
L0034  mov      x1, x21
L0035  mov      x2, xzr
L0036  bl       FP::op_Subtraction
L0037  ldr      x1, [x20, #0xa8]
L0038  mov      x2, xzr
L0039  bl       FP::op_LessThan
L0040  tbnz     w0, #0, L0050
L0041  ldr      x8, [x20]
L0042  mov      x0, x20
L0043  ldp      x9, x1, [x8, #0x1f8]
L0044  blr      x9
L0045  mov      w8, #1
L0046  mov      x0, x20
L0047  mov      x1, x19
L0048  str      w8, [x20, #0x60]
L0049  bl       DropItemEntity::CheckCollectTime
L0050  ldp      x19, x30, [sp, #0x20]
L0051  ldp      x21, x20, [sp, #0x10]
L0052  mov      w0, #1
L0053  ldr      x22, [sp], #0x30
L0054  ret

; 101993  DropItemEntity::CheckCollectTime(curTime)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00001
L0005  ldrb     w8, [x21, #0xa92]
L0006  ldr      x22, [x22, #0x698]
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0xa92]
L0015  ldr      x0, [x22]
L0016  ldr      x21, [x19, #0xb8]
L0017  ldr      w8, [x0, #0xe0]
L0018  cbnz     w8, L0020
L0019  bl       ext_00016
L0020  mov      w0, wzr
L0021  mov      x1, xzr
L0022  bl       FP::op_Implicit
L0023  mov      x1, x0
L0024  mov      x0, x21
L0025  mov      x2, xzr
L0026  bl       FP::op_GreaterThan
L0027  tbz      w0, #0, L0057
L0028  ldr      x0, [x22]
L0029  ldp      x22, x21, [x19, #0xa0]
L0030  ldr      w8, [x0, #0xe0]
L0031  cbnz     w8, L0033
L0032  bl       ext_00016
L0033  mov      x0, x22
L0034  mov      x1, x21
L0035  mov      x2, xzr
L0036  bl       FP::op_Addition
L0037  mov      x1, x0
L0038  mov      x0, x20
L0039  mov      x2, xzr
L0040  bl       FP::op_Subtraction
L0041  ldr      x1, [x19, #0xb8]
L0042  mov      x2, xzr
L0043  bl       FP::op_LessThan
L0044  tbz      w0, #0, L0057
L0045  mov      w8, #2
L0046  str      w8, [x19, #0x60]
L0047  mov      x0, x19
L0048  ldp      x19, x30, [sp, #0x20]
L0049  ldp      x21, x20, [sp, #0x10]
L0050  mov      w1, #0x409
L0051  mov      w3, #1
L0052  mov      x2, xzr
L0053  mov      w4, wzr
L0054  mov      x5, xzr
L0055  ldr      x22, [sp], #0x30
L0056  b        Entity::SendVisualEvent
L0057  ldr      x8, [x19]
L0058  mov      w9, #3
L0059  str      w9, [x19, #0x60]
L0060  mov      x0, x19
L0061  ldr      x9, [x8, #0x208]
L0062  ldr      x1, [x8, #0x210]
L0063  blr      x9
L0064  ldr      w8, [x19, #0x50]
L0065  cmp      w8, #1
L0066  b.ne     L0071
L0067  ldp      x19, x30, [sp, #0x20]
L0068  ldp      x21, x20, [sp, #0x10]
L0069  ldr      x22, [sp], #0x30
L0070  ret
L0071  mov      x0, x19
L0072  ldp      x19, x30, [sp, #0x20]
L0073  ldp      x21, x20, [sp, #0x10]
L0074  ldr      x22, [sp], #0x30
L0075  b        DropItemEntity::OnFinishCollectDropCallBack

; 101994  DropItemEntity::OnNormalDropEntityFinishCollect()
L0000  ldr      w8, [x0, #0x50]
L0001  cmp      w8, #1
L0002  b.ne     L0004
L0003  ret
L0004  b        DropItemEntity::OnFinishCollectDropCallBack

; 101995  DropItemEntity::OnFinishCollectDropCallBack()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xa93]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00191
L0007  ldr      x0, [x0, #0xb58]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xa93]
L0011  ldr      x8, [x19, #0x40]
L0012  cbz      x8, L0036
L0013  ldr      x8, [x8, #0x78]
L0014  cbz      x8, L0033
L0015  adrp     x9, ext_00191
L0016  ldr      x9, [x9, #0xb58]
L0017  ldr      x10, [x8]
L0018  ldr      x9, [x9]
L0019  ldrb     w12, [x10, #0x130]
L0020  ldrb     w11, [x9, #0x130]
L0021  cmp      w12, w11
L0022  b.lo     L0033
L0023  ldr      x10, [x10, #0xc8]
L0024  add      x10, x10, x11, lsl #3
L0025  ldur     x10, [x10, #-8]
L0026  cmp      x10, x9
L0027  csel     x8, x8, xzr, eq
L0028  b.ne     L0033
L0029  cbz      x8, L0036
L0030  ldr      x8, [x8, #0xa0]
L0031  cbz      x8, L0036
L0032  strb     wzr, [x8, #0x6d]
L0033  ldp      x19, x30, [sp, #0x10]
L0034  ldr      x20, [sp], #0x20
L0035  ret
L0036  bl       ext_00011

; 101996  DropItemEntity::SetVisualTime()
L0000  ret

; 101997  DropItemEntity::OnInit()
L0000  ret

; 101998  DropItemEntity::OnDestroy()
L0000  ret

; 101999  DropItemEntity::OnAppearStateCallBack()
L0000  ret

; 102000  DropItemEntity::OnDestroyStateCallBack()
L0000  ret
