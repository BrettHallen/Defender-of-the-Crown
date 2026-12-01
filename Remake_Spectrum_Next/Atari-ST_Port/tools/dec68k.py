"""dec68k.py: a small symbolic reading of DOC.TOS's Megamax 68000 code (a capstone listing: address, bytes, instruction), one line per store, call or branch: python3 tools/dec68k.py LISTING START END (hex)"""
import re, sys
lines = [l.split(None, 1) for l in open(sys.argv[1]) if l.strip()]
start, end = int(sys.argv[2], 16), int(sys.argv[3], 16)
targets = set()
for a, ins in lines:
    m = re.match(r'b\w+\.\w \$([0-9a-f]+)', ins)
    if m: targets.add(int(m.group(1), 16))
def opnd(o, R):
    o = o.strip()
    m = re.fullmatch(r'#\$?(-?[0-9a-f]+)', o)
    if m: return hex(int(m.group(1), 16)) if '$' in o else m.group(1)
    m = re.fullmatch(r'(-?)\$([0-9a-f]+)\(a6\)', o)
    if m: return ('L' if m.group(1) else 'P') + m.group(2)
    m = re.fullmatch(r'(-?)\$([0-9a-f]+)\(a4\)', o)
    if m: return ('G' if m.group(1) else 'D') + m.group(2)
    if o == '(a0)': return '[' + R.get('a0', 'a0') + ']'
    m = re.fullmatch(r'\$([0-9a-f]+)\(a0\)', o)
    if m: return '[' + R.get('a0', 'a0') + '+' + m.group(1) + ']'
    if re.fullmatch(r'[ad][0-7]', o): return R.get(o, o)
    m = re.fullmatch(r'\$([0-9a-f]+)\.?[wl]?', o)
    if m: return '@' + m.group(1)
    return o
R, stack, out, cond = {}, [], [], None
JT = {}
for a, ins in lines:
    ad = int(a.rstrip(':'), 16)
    if not (start <= ad < end): continue
    if ad in targets: out.append('%x:' % ad); R = {}
    m = re.match(r'(\w+)(?:\.(\w))?\s*(.*)', ins); op, sz, args = m.group(1), m.group(2), m.group(3)
    ops = [x.strip() for x in re.split(r',(?![^(]*\))', args)] if args else []
    if op == 'link' or op == 'unlk' or op == 'rts' and False: continue
    if op in ('move', 'movea'):
        s = opnd(ops[0], R); d = ops[1]
        if d == '-(a7)': stack.append(s)
        elif re.fullmatch(r'[ad][0-7]', d): R[d] = s
        else: out.append('  %s = %s' % (opnd(d, R), s))
        if not d.startswith('a') and d != '-(a7)': cond = (s, '0')
    elif op == 'pea': stack.append('&' + opnd(ops[0], R))
    elif op == 'lea': R[ops[1]] = '&' + opnd(ops[0], R)
    elif op == 'adda': R[ops[1]] = R.get(ops[1], ops[1]) + '+(' + opnd(ops[0], R) + ')' if ops[1] != 'a7' else R.get('a7', 'a7')
    elif op in ('addq', 'subq', 'add', 'sub', 'addi', 'subi', 'muls', 'mulu', 'divs', 'divu', 'and', 'andi', 'or', 'eor', 'eori', 'asl', 'lsl', 'asr', 'lsr'):
        if ops[1] == 'a7': continue
        sym = {'add': '+', 'addq': '+', 'addi': '+', 'sub': '-', 'subq': '-', 'subi': '-', 'muls': '*', 'mulu': '*', 'divs': '/', 'divu': '/', 'and': '&', 'andi': '&', 'or': '|', 'eor': '^', 'eori': '^', 'asl': '<<', 'lsl': '<<', 'asr': '>>', 'lsr': '>>'}[op]
        s = opnd(ops[0], R)
        if re.fullmatch(r'[ad][0-7]', ops[1]): R[ops[1]] = '(%s %s %s)' % (R.get(ops[1], ops[1]), sym, s); cond = (R[ops[1]], '0')
        else: out.append('  %s %s= %s' % (opnd(ops[1], R), sym, s)); cond = (opnd(ops[1], R), '0')
    elif op == 'ext': pass
    elif op == 'neg': R[ops[0]] = '-' + R.get(ops[0], ops[0]); cond = (R[ops[0]], '0')
    elif op == 'swap': R[ops[0]] = '%s%%' % R.get(ops[0], ops[0])
    elif op == 'clr':
        if ops[0] == '-(a7)': stack.append('0')
        elif re.fullmatch(r'd[0-7]', ops[0]): R[ops[0]] = '0'
        else: out.append('  %s = 0' % opnd(ops[0], R))
    elif op in ('cmp', 'cmpi', 'cmpa'): cond = (opnd(ops[1], R), opnd(ops[0], R))
    elif op == 'tst': cond = (opnd(ops[0], R), '0')
    elif op == 'btst': cond = ('bit ' + opnd(ops[0], R) + ' of ' + opnd(ops[1], R), '0')
    elif op.startswith('b') and op != 'btst':
        t = ops[0].lstrip('$')
        if op == 'bra': out.append('  goto %s' % t)
        else:
            rel = {'beq': '==', 'bne': '!=', 'bgt': '>', 'bge': '>=', 'blt': '<', 'ble': '<=', 'bmi': '<0', 'bpl': '>=0', 'bhi': '>u', 'bcs': '<u', 'bcc': '>=u', 'bls': '<=u'}[op]
            c = cond or ('?', '?')
            out.append('  if %s %s %s goto %s' % (c[0], rel, c[1], t))
    elif op == 'jsr':
        n = len(stack); out.append('  call %s(%s)' % (ops[0], ', '.join(reversed(stack))) if stack else '  call %s()' % ops[0]); stack = []; R['d0'] = 'ret'
    elif op in ('rts',): out.append('  return ' + R.get('d0', 'd0'))
    elif op in ('movem', 'link', 'unlk', 'nop'): pass
    else: out.append('  ?? ' + ins.strip())
print('\n'.join(out))
