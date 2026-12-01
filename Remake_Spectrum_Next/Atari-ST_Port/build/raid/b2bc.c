  call $90(a5)(P8)
  if Pa != G1cf6 goto b2fa
  call $1ce(a5)(G1352, &D596, [&G1536+((P8 * 0x22))])
  goto b336
b2fa:
  call $1ce(a5)(G1352, &D5c4, [&G1536+((P8 * 0x22))], [&G1972+(([&G1532+((P8 * 0x22))] * 0x28))])
b336:
  call $2fa(a5)(0x1)
  return ret
