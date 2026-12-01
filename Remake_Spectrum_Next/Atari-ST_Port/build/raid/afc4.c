  call $d168(pc)()
  L2 = ret
  if L2 != 0xffff goto affe
  call $1ce(a5)(G1352, &D94)
  call $2fa(a5)(0x1)
  goto b010
  goto b010
affe:
  call $b014(pc)(L2)
  goto b010
b010:
  return d0
