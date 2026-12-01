  L4 = [&G195e+((P8 * 0x28))]
  if L4 <= 0x13 goto af12
  L2 = ((0x4 * L4) / 0x5)
  goto af94
af12:
  if L4 > 0x13 goto af30
  if L4 <= 0xf goto af30
  L2 = 0xf
  goto af94
af30:
  if [&G4a+((P8 * 0xa))] <= 0x0 goto af84
  [&G4a+((P8 * 0xa))] -= 0x1
  if P8 != G1cf6 goto af7a
  call $1ce(a5)(G1352, &D68)
  call $2fa(a5)(0x1)
af7a:
  L2 = 0xf
  goto af94
af84:
  if L4 > 0xf goto af94
  L2 = L4
af94:
  [&G195e+((P8 * 0x28))] = ([&G195e+((P8 * 0x28))] - L2)
  if L2 != 0 goto afb8
  L2 = 0x2
afb8:
  goto afc0
afc0:
  return d0
