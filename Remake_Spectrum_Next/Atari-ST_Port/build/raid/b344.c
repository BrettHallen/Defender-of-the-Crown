  call $2fa(a5)(0)
  call $fc(a5)(Pa, G1cf6, 0xfffb)
  call $e47a(pc)(Pa)
  L2 = ret
  if L2 == 0 goto b3be
  [&G1cd8+((L2 * 0x2e))] = G1cf6
  call $1ce(a5)(G1352, &D5f8, [&G1972+((Pa * 0x28))], [&G1cdc+((L2 * 0x2e))])
  goto b3e4
b3be:
  call $288(a5)(G1cf6)
  call $1ce(a5)(G1352, &D644)
  call $2dc(a5)(G1cf6, 0x3)
b3e4:
  call $2fa(a5)(0x1)
  if L2 == 0 goto b404
  call $324(a5)(L2, G1cf6)
b404:
  return d0
