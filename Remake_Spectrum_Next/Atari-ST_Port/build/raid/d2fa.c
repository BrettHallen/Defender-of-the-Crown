  L2 = ((0x4 * [&G195e+((Pa * 0x28))]) / 0xa)
  [&G195e+((Pa * 0x28))] = ([&G195e+((Pa * 0x28))] - L2)
  if L2 >= 0x2 goto d342
  L2 = 0x2
d342:
  [&G195e+((P8 * 0x28))] = ([&G195e+((P8 * 0x28))] + L2)
  goto d360
d360:
  return d0
