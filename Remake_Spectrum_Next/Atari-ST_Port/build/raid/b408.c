  call $aedc(pc)(Pa)
  L2 = ret
  [&G195e+((P8 * 0x28))] = ([&G195e+((P8 * 0x28))] + L2)
  if G1cf6 != P8 goto b476
  call $abdc(pc)(L2, [&G1972+((Pa * 0x28))])
  call $1ce(a5)(G1352, &D6d4, ret)
  call $2fa(a5)(0x1)
  goto b4b8
b476:
  if G1cf6 != Pa goto b4b8
  call $abdc(pc)(L2)
  call $1ce(a5)(G1352, &D712, [&G1972+((P8 * 0x28))], ret)
  call $2fa(a5)(0x1)
b4b8:
  return d0
