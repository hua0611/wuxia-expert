; 98053  MonsterDropData::get_PlayerID()
L0000  ldr      x0, [x0, #0x10]
L0001  ret

; 98054  MonsterDropData::get_DropID()
L0000  ldr      w0, [x0, #0x18]
L0001  ret

; 98055  MonsterDropData::get_DropNum()
L0000  ldr      w0, [x0, #0x1c]
L0001  ret

; 98056  MonsterDropData::Reset()
L0000  stp      xzr, xzr, [x0, #0x10]
L0001  ret

; 98057  MonsterDropData::InitData(playerID, dropID, dropNum)
L0000  str      x1, [x0, #0x10]
L0001  stp      w2, w3, [x0, #0x18]
L0002  ret

; 98058  MonsterDropData::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
