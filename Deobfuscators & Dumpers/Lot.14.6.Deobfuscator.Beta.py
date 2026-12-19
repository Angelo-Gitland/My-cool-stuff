import sys, os, re, struct, subprocess
sys.setrecursionlimit(30000)

NUMS = r'(?:0[xX][0-9a-fA-F]+|\d+)'
M32 = r'(?:%0x100000000|%4294967296)'
M8 = r'(?:%0x100|%256)'
IDXN = r'\w+(?:\[[^\]]*\])?'

def nu(s):
    if s is None:
        return None
    try:
        return int(s, 0)
    except ValueError:
        try:
            return float(s)
        except ValueError:
            return None

class F1(Exception):
    pass

def fl(msg):
    raise F1(msg)

TOKR = re.compile(r'--\[(=*)\[.*?\]\1\]|--[^\n]*|\[(=*)\[.*?\]\2\]|"(?:[^"\\]|\\[\s\S])*"|\'(?:[^\'\\]|\\[\s\S])*\'|\b0[xX][0-9a-fA-F]+\b|\b\d+\.?\d*(?:[eE][+-]?\d+)?\b|[A-Za-z_]\w*|==|~=|<=|>=|\.\.|[^\s]')

def tkz(s):
    o = []
    for m in TOKR.finditer(s):
        t = m.group(0)
        if not t.startswith('--'):
            o.append(t)
    return o

def fend(ts, i):
    j = i
    while ts[j] != '(':
        j += 1
    d = 0
    while True:
        c = ts[j]
        if c == '(':
            d += 1
        elif c == ')':
            d -= 1
            if d == 0:
                break
        j += 1
    j += 1
    d = 1
    while j < len(ts):
        c = ts[j]
        if c in ('function', 'do', 'if', 'repeat'):
            d += 1
        elif c == 'until':
            d -= 1
        elif c == 'end':
            d -= 1
            if d == 0:
                return j
        j += 1
    return -1

class FBR:
    __slots__ = ('d', 'p', 'acc', 'nb')
    def __init__(s, d, p=0):
        s.d = d
        s.p = p
        s.acc = 0
        s.nb = 0
    def bi(s, n):
        while s.nb < n:
            if s.p >= len(s.d):
                fl('zstd stream truncated.')
            s.acc |= s.d[s.p] << s.nb
            s.p += 1
            s.nb += 8
        v = s.acc & ((1 << n) - 1)
        s.acc >>= n
        s.nb -= n
        return v
    def by(s):
        if s.nb >= 8:
            v = s.acc & 255
            s.acc >>= 8
            s.nb -= 8
            return v
        if s.p >= len(s.d):
            fl('zstd stream truncated.')
        v = s.d[s.p]
        s.p += 1
        return v
    def al(s):
        s.acc = 0
        s.nb = 0
        if s.p < len(s.d) and s.nb == 0:
            pass

class RBS:
    __slots__ = ('d', 'val', 'nb')
    def __init__(s, d):
        if not d:
            fl('zstd stream truncated.')
        last = d[-1]
        if last == 0:
            fl('zstd stream corrupt.')
        s.d = d
        s.val = 0
        s.nb = 0
        for i in range(len(d) - 1, -1, -1):
            s.val = (s.val << 8) | d[i]
            s.nb += 8
        skip = 9 - last.bit_length()
        s.nb -= skip
        s.val &= (1 << s.nb) - 1
    def rd(s, n):
        if n == 0:
            return 0
        if n > s.nb:
            fl('zstd stream truncated.')
        v = s.val & ((1 << n) - 1)
        s.val >>= n
        s.nb -= n
        return v
    def pk(s, n):
        return s.val & ((1 << n) - 1)

def qr1(br, maxv):
    abl = br.bi(4) + 5
    tsz = 1 << abl
    cs = [0] * (maxv + 1)
    qe1 = 0
    sym = 0
    pend = 0
    while qe1 < tsz and sym <= maxv:
        if pend > 0:
            cs[sym] = 0
            pend -= 1
            sym += 1
            continue
        M = tsz - qe1 + 1
        nb = (M - 1).bit_length()
        if (1 << (nb - 1)) > M:
            nb -= 1
        while (1 << nb) <= M:
            nb += 1
        lowb = (1 << nb) - M - 1
        v7 = br.bi(nb - 1) if nb > 1 else 0
        if v7 < lowb:
            qo3 = v7
        else:
            b = br.bi(1)
            if b:
                qo3 = v7 - lowb + (1 << (nb - 1))
            else:
                qo3 = v7
        if qo3 == 0:
            cs[sym] = -1
            qe1 += 1
            sym += 1
        elif qo3 == 1:
            cs[sym] = 0
            sym += 1
            if sym > maxv:
                break
            while True:
                rf = br.bi(2)
                pend += rf
                if rf < 3:
                    break
                if pend > maxv + 2:
                    fl('zstd fse counts.')
        else:
            p = qo3 - 1
            if qe1 + p > tsz or sym > maxv:
                fl('zstd fse counts.')
            cs[sym] = p
            qe1 += p
            sym += 1
    if qe1 != tsz:
        fl('zstd fse counts.')
    br.al()
    return cs, abl

def qn1(cs, abl):
    tsz = 1 << abl
    tb = [None] * tsz
    hi = tsz - 1
    for sv in range(len(cs)):
        if cs[sv] == -1:
            if hi < 0:
                fl('zstd fse table.')
            tb[hi] = [sv, abl, 0]
            hi -= 1
    step = (tsz >> 1) + (tsz >> 3) + 3
    mask = tsz - 1
    pos = 0
    rows = {}
    for sv in range(len(cs)):
        P = cs[sv]
        if P <= 0:
            continue
        rows[sv] = []
        for k in range(P):
            while tb[pos] is not None:
                pos = (pos + step) & mask
                if pos == 0:
                    pass
            tb[pos] = [sv, 0, 0]
            rows[sv].append(pos)
            pos = (pos + step) & mask
    for sv, rr in rows.items():
        rr.sort()
        P = len(rr)
        K = (P - 1).bit_length()
        qb3 = tsz >> K
        nd = (1 << K) - P
        qc3 = rr[nd:]
        big = rr[:nd]
        base = 0
        for st in qc3:
            tb[st][1] = abl - K
            tb[st][2] = base
            base += qb3
        for st in big:
            tb[st][1] = abl - K + 1
            tb[st][2] = base
            base += qb3 * 2
    for i in range(tsz):
        if tb[i] is None:
            fl('zstd fse table.')
    return tb

LLB = [0, 16, 18, 20, 22, 24, 28, 32, 40, 48, 64, 128, 256, 512, 1024, 2048, 4096, 8192, 16384, 32768, 65536]
LLN = [0] * 16 + [1, 1, 1, 1, 2, 2, 3, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16]
OFB = [1, 2, 3, 4, 8, 16, 32, 64, 128, 256, 512, 1024, 2048, 4096, 8192, 16384, 32768, 65536, 131072, 262144, 524288, 1048576, 2097152, 4194304, 8388608, 16777216, 33554432, 67108864, 134217728, 268435456, 536870912, 1073741824, 2147483648]
MLB = [3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 37, 39, 41, 43, 47, 51, 59, 67, 83, 99, 131, 259, 515, 1027, 2051, 4099, 8195, 16387, 32771, 65539]
MLN = [0] * 32 + [1, 1, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16]
qa1 = [4, 3, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 2, 1, 1, 1, 1, 1, -1, -1, -1, -1]
qc1 = [1, 1, 1, 1, 1, 1, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, -1, -1, -1, -1, -1]
qb1 = [1, 4, 3, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, -1, -1, -1, -1, -1, -1, -1]


def qx1(d, n):
    hb = d[0]
    p = 1
    if hb >= 128:
        nw = hb - 127
        w = []
        for i in range(nw):
            b = d[p + (i >> 1)] if p + (i >> 1) < len(d) else 0
            w.append((b >> 4) if (i & 1) == 0 else (b & 15))
            if (i & 1) == 1 and p + (i >> 1) + 1 > len(d) and i + 1 < nw:
                fl('zstd huffman weights.')
        p += (nw + 1) >> 1
        return w, p
    else:
        csz = hb
        if csz == 0 or p + csz > len(d):
            fl('zstd huffman weights.')
        seg = d[p:p + csz]
        p += csz
        br = FBR(seg)
        cs, abl = qr1(br, 255)
        if abl > 6:
            fl('zstd huffman weights.')
        tb = qn1(cs, abl)
        bs = RBS(seg[br.p:])
        st1 = bs.rd(abl)
        st2 = bs.rd(abl)
        w = []
        while True:
            if len(w) > 255:
                fl('zstd huffman weights.')
            e = tb[st1]
            w.append(e[0])
            if bs.nb < e[1]:
                break
            st1 = bs.rd(e[1])
            if len(w) > 255:
                fl('zstd huffman weights.')
            e = tb[st2]
            w.append(e[0])
            if bs.nb < e[1]:
                break
            st2 = bs.rd(e[1])
        w.append(tb[st1][0])
        w.append(tb[st2][0])
        return w, p

def qw1(d):
    w, used = qx1(d, 256)
    while w and w[-1] == 0:
        w.pop()
    if not w:
        fl('zstd huffman table.')
    last = len(w) - 1
    acc = 0
    for x in w:
        acc += 1 << (x - 1) if x else 0
    if acc & (acc - 1):
        k = 1
        while (1 << k) < acc:
            k += 1
        rem = (1 << k) - acc
        lw = rem.bit_length()
        if (1 << (lw - 1)) != rem or lw == 0:
            fl('zstd huffman table.')
        w.append(lw)
    else:
        fl('zstd huffman table.')
    mb = 0
    for x in w:
        if x > mb:
            mb = x
    if mb > 11:
        fl('zstd huffman table.')
    syms = []
    for sv, x in enumerate(w):
        if x:
            bits = mb + 1 - x
            syms.append((bits, sv))
    if len(syms) < 2:
        fl('zstd huffman table.')
    syms.sort()
    code = 0
    qp2 = syms[0][0]
    mp = {}
    for bits, sv in syms:
        code <<= (bits - qp2)
        qp2 = bits
        mp[(bits, code)] = sv
        code += 1
    return mp, mb, used

def hdec(br, mp, mb, nl):
    o = bytearray()
    for i in range(nl):
        code = 0
        for L in range(1, mb + 1):
            code |= br.rd(1) << (L - 1)
            sv = mp.get((L, code))
            if sv is not None:
                o.append(sv)
                break
        else:
            fl('zstd huffman stream.')
    return o

def zblk(d, qr2):
    br = FBR(d)
    lt = br.bi(2)
    sf = br.bi(2)
    huf = qr2
    if lt == 0 or lt == 1:
        if (sf & 2) == 0:
            qx2 = br.bi(5)
            br.al()
        elif sf == 1:
            qx2 = br.bi(12)
            br.al()
        else:
            qx2 = br.bi(20)
            br.al()
        if lt == 0:
            if br.p + qx2 > len(d):
                fl('zstd literals.')
            lits = bytes(d[br.p:br.p + qx2])
            br.p += qx2
        else:
            if br.p >= len(d):
                fl('zstd literals.')
            lits = bytes([d[br.p]]) * qx2
            br.p += 1
        nstr = 1
    else:
        nstr = 4 if sf != 0 else 1
        if sf == 0 or sf == 1:
            comp = br.bi(10)
            qx2 = br.bi(10)
        elif sf == 2:
            comp = br.bi(14)
            qx2 = br.bi(14)
        else:
            comp = br.bi(18)
            qx2 = br.bi(18)
        br.al()
        tot = comp
        if lt == 2:
            huf = qw1(d[br.p:br.p + comp])
        if huf is None:
            fl('zstd literals state.')
        mp, mb, used = huf
        s0 = br.p
        if nstr == 1:
            lits = bytes(hdec(RBS(d[s0:s0 + comp - (used if lt == 2 else 0)]), mp, mb, qx2))
            br.p = s0 + comp - (used if lt == 2 else 0)
        else:
            tsz = comp - (used if lt == 2 else 0)
            if tsz < 7:
                fl('zstd literals.')
            j1 = d[s0] | (d[s0 + 1] << 8)
            j2 = d[s0 + 2] | (d[s0 + 3] << 8)
            j3 = d[s0 + 4] | (d[s0 + 5] << 8)
            base = s0 + 6
            s1 = base
            s2 = base + j1
            s3 = base + j1 + j2
            s4 = base + j1 + j2 + j3
            e4 = s0 + tsz
            if s2 > s3 or s3 > s4 or s4 > e4:
                fl('zstd literals.')
            n1 = (qx2 + 3) // 4
            lits = bytearray()
            lits += hdec(RBS(d[s1:s2]), mp, mb, n1)
            lits += hdec(RBS(d[s2:s3]), mp, mb, n1)
            lits += hdec(RBS(d[s3:s4]), mp, mb, n1)
            lits += hdec(RBS(d[s4:e4]), mp, mb, qx2 - 3 * n1)
            lits = bytes(lits)
            br.p = e4
    if br.p >= len(d):
        return lits, huf
    cm = br.by()
    if cm & 3:
        fl('zstd sequence modes.')
    llm = (cm >> 6) & 3
    ofm = (cm >> 4) & 3
    mlm = (cm >> 2) & 3
    b0 = br.by()
    if b0 < 128:
        ns = b0
    elif b0 < 255:
        ns = ((b0 - 128) << 8) + br.by()
    else:
        ns = br.by() + (br.by() << 8) + 0x7F00
    if ns == 0:
        return lits, huf
    def qu2(mode, mxv, dfl, dm):
        if mode == 3:
            if dm is None:
                fl('zstd sequence table.')
            return dm
        if mode == 1:
            return ('r', br.by())
        if mode == 0:
            return ('f', qn1(dfl, dm if False else (6 if mxv == 35 or mxv == 52 else 5)))
        cs, abl = qr1(br, mxv)
        return ('f', qn1(cs, abl))
    llt = qu2(llm, 35, qa1, None)
    oft = qu2(ofm, 31, qc1, None)
    mlt = qu2(mlm, 52, qb1, None)
    rest = d[br.p:]
    bs = RBS(rest)
    
def zstd(dat):
    if len(dat) < 5:
        fl('zstd frame truncated.')
    p = 0
    out = bytearray()
    while p < len(dat):
        if p + 4 > len(dat):
            fl('zstd frame truncated.')
        mg = dat[p] | (dat[p + 1] << 8) | (dat[p + 2] << 16) | (dat[p + 3] << 24)
        if (mg & 0xFFFFFFF0) == 0x184D2A50:
            p += 4
            if p + 4 > len(dat):
                fl('zstd skippable.')
            sz = dat[p] | (dat[p + 1] << 8) | (dat[p + 2] << 16) | (dat[p + 3] << 24)
            p += 4 + sz
            continue
        if mg != 0xFD2FB528:
            fl('zstd magic.')
        p += 4
        if p >= len(dat):
            fl('zstd frame header.')
        fd = dat[p]
        p += 1
        fcsf = (fd >> 6) & 3
        sgl = (fd >> 5) & 1
        if fd & 8:
            fl('zstd frame header.')
        cks = (fd >> 2) & 1
        ddf = fd & 3
        if not sgl:
            p += 1
        p += {0: 0, 1: 1, 2: 2, 3: 4}[ddf]
        fsz = {0: (1 if sgl else 0), 1: 2, 2: 4, 3: 8}[fcsf]
        p += fsz
        qq2 = None
        while True:
            if p + 3 > len(dat):
                fl('zstd block header.')
            bh = dat[p] | (dat[p + 1] << 8) | (dat[p + 2] << 16)
            p += 3
            last = bh & 1
            bt = (bh >> 1) & 3
            bsz = bh >> 3
            if bt == 0:
                if p + bsz > len(dat):
                    fl('zstd block.')
                out += dat[p:p + bsz]
                p += bsz
            elif bt == 1:
                if p >= len(dat):
                    fl('zstd block.')
                out += bytes([dat[p]]) * bsz
                p += 1
            elif bt == 2:
                if p + bsz > len(dat):
                    fl('zstd block.')
                r, qq2 = zblk(dat[p:p + bsz], qq2)
                out += r
                p += bsz
            else:
                fl('zstd reserved block.')
            if last:
                break
        if cks:
            p += 4
        break
    return bytes(out)

def qj3(b):
    return b.decode('latin1')

def qf2(seed, s, M, A, D):
    sh = (D.bit_length() - 1) // 8 * 8
    st = seed
    o = bytearray(len(s))
    for i in range(len(s)):
        st = (st * M + A) & 0xFFFFFFFF
        o[i] = (s[i] - ((st >> sh) & 255)) & 255
    return bytes(o)

PB = re.compile(
    r'for \w+=(?:0x1|1),#(\w+) do (\w+)=\(\w+\*(' + NUMS + r')\+(' + NUMS + r')\)' + M32 + r' '
    r'\w+\[\w+\]=string\.char\(\((' + IDXN + r'):byte\([^)]*\)-math\.floor\(\w+/(' + NUMS + r')\)' + M8 +
    r'(?:-\(\(\w+-(?:0x1|1)\)%(' + NUMS + r')\))?\)' + M8 + r'\)')
PA = re.compile(
    r'for \w+=(?:0x1|1),#(\w+) do (\w+)=\(\w+\*(' + NUMS + r')\+(' + NUMS + r')\)' + M32 + r' '
    r'local \w+=\((' + IDXN + r'):byte\([^)]*\)-math\.floor\(\w+/(' + NUMS + r')\)' + M8 + r'\)' + M8 + r' '
    r'\w+\[\w+\]=string\.char\(\w+\)')
SHFP = re.compile(r'for \w+=(?:0x0|0),#(\w+)-(?:0x1|1) do local \w+=\(\w+\*(' + NUMS + r')\+(' + NUMS + r')\)%#(\w+)')

def qt3(src):
    ms = list(re.finditer(r'(\w+)="([^"]{200,})"', src))
    if not ms:
        fl('no encoded blob found.')
    m = max(ms, key=lambda z: len(z.group(2)))
    blob = m.group(2)
    al = None
    for am in re.finditer(r'(\w+)="([^"]{70,120})"', src):
        if len(set(am.group(2))) > 60:
            al = am.group(2)
            break
    if al is None:
        fl('no string alphabet found.')
    bm = re.search(r'\w+=\w+\*(' + NUMS + r')\+\w+-(?:0x1|1)\b', src)
    if not bm:
        fl('no base decoder found.')
    base = nu(bm.group(1))
    sm = re.search(r'for \w+=(?:0x1|1),#\w+,(' + NUMS + r') do', src)
    if not sm:
        fl('no base decoder found.')
    step = nu(sm.group(1))
    if base != len(al):
        base = len(al)
    out = bytearray()
    for i in range(0, len(blob), step):
        v = 0
        for j in range(i, min(i + step, len(blob))):
            k = al.find(blob[j])
            if k < 0:
                fl('base decode lookup failed.')
            v = v * base + k
        out += struct.pack('>I', v & 0xFFFFFFFF)
    if len(out) < 4:
        fl('base decode short.')
    nl = struct.unpack('>I', out[:4])[0]
    if nl > len(out) - 4:
        fl('encoded length header invalid.')
    pl = out[4:nl + 4]
    if not pl:
        fl('encoded payload empty.')
    if pl[:4] == b'\x28\xb5\x2f\xfd':
        raw = zstd(bytes(pl))
    else:
        raw = bytes(pl)
    if not raw:
        fl('decompressed buffer empty.')
    qz2 = {}
    for am in re.finditer(r'(\w+)=(' + NUMS + r')\b', src):
        qz2[am.group(1)] = nu(am.group(2))
    evs = []
    for mm in SHFP.finditer(src):
        evs.append((mm.start(), 'f', nu(mm.group(2)), nu(mm.group(3)), 0, 0, 0))
    for mm in PB.finditer(src):
        evs.append((mm.start(), 'b', qz2.get(mm.group(2)), nu(mm.group(3)), nu(mm.group(4)), nu(mm.group(6)), nu(mm.group(7)) if mm.group(7) else 0))
    for mm in PA.finditer(src):
        evs.append((mm.start(), 'a', qz2.get(mm.group(2)), nu(mm.group(3)), nu(mm.group(4)), nu(mm.group(6)), 0))
    evs.sort()
    if not evs:
        fl('no decode layers found.')
    buf = bytearray(raw)
    n = len(buf)
    for e in evs:
        if e[1] == 'f':
            A, B = e[2], e[3]
            nb = bytearray(n)
            for i in range(n):
                nb[i] = buf[(i * A + B) % n]
            buf = nb
        else:
            seed, M, A2, D, P = e[2], e[3], e[4], e[5], e[6]
            if seed is None or M is None or A2 is None or D is None:
                fl('decode layer parameters unresolvable.')
            sh = (D.bit_length() - 1) // 8 * 8
            st = seed
            nb = bytearray(n)
            for i in range(n):
                st = (st * M + A2) & 0xFFFFFFFF
                v = (buf[i] - ((st >> sh) & 255)) & 255
                if P:
                    v = (v - (i % P)) & 255
                nb[i] = v
            buf = nb
    mag = re.search(r':sub\((?:0x1|1),(?:0x1|4)\)\s*==\s*"([^"]{2,8})"', src)
    if mag:
        mk = mag.group(1).encode('latin1')
        if bytes(buf[:len(mk)]) != mk:
            fl('decompressed buffer format unrecognized.')
    return bytes(buf)

class qd1:
    __slots__ = ('strs', 'kst', 'ins', 'kids', 'ent', 'varg', 'perm', 'lf', 'gh', 'dec', 'mode')

def qt2(buf, prm, ql1=0):
    if ql1 > 64:
        fl('prototype nesting too deep.')
    pos = [4]
    def uv():
        v = 0
        m = 1
        while True:
            if pos[0] >= len(buf):
                fl('prototype varint truncated.')
            b = buf[pos[0]]
            pos[0] += 1
            v += (b % 128) * m
            m *= 128
            if b < 128:
                break
            if m > (1 << 56):
                fl('prototype varint overflow.')
        return v
    def rs():
        n = uv()
        if n > 10000000 or pos[0] + n > len(buf):
            fl('prototype string truncated.')
        s = buf[pos[0]:pos[0] + n]
        pos[0] += n
        return s
    def go():
        p = qd1()
        f = uv()
        p.varg = f % 2
        p.mode = (f >> 4) & 3
        hi = (f >> 1) & 7
        perm = prm['perm']
        if hi == 0:
            if prm['dperm'] is None:
                fl('prototype permutation unresolvable.')
            p.perm = prm['dperm']
        else:
            if hi - 1 >= len(perm):
                fl('prototype permutation unresolvable.')
            p.perm = perm[hi - 1]
        p.lf = uv()
        p.gh = uv()
        cust = (f >> 6) & 1 == 1
        if cust:
            M = uv()
            A = uv()
        else:
            M = prm['cm']
            A = prm['ca']
        ns = uv()
        if ns > 100000:
            fl('prototype strings unresolvable.')
        p.strs = []
        for i in range(ns):
            if cust:
                sd = uv()
                p.strs.append(qf2(sd, rs(), M, A, prm['cd']))
            else:
                p.strs.append(rs())
        nc = uv()
        if nc > 2000000:
            fl('prototype constants unresolvable.')
        p.kst = {}
        enc = []
        for i in range(nc):
            if pos[0] >= len(buf):
                fl('prototype constants truncated.')
            tg = buf[pos[0]]
            pos[0] += 1
            if tg == 1:
                p.kst[i] = rs()
            elif tg == 2:
                p.kst[i] = ('nm', rs())
            elif tg == 3 or tg == 4:
                sd = uv()
                enc.append((i, sd, rs(), tg == 4))
            else:
                fl('prototype constant tag unresolvable.')
        for i, sd, s, qa2 in enc:
            v = qf2(sd, s, M, A, prm['cd'])
            p.kst[i] = ('nm', v) if qa2 else v
        ni = uv()
        if ni > 2000000:
            fl('prototype instructions unresolvable.')
        p.ent = uv()
        if ni > 0 and p.ent >= ni:
            fl('prototype entry unresolvable.')
        p.ins = []
        for i in range(ni):
            p.ins.append((uv(), uv(), uv()))
        if p.ins:
            nx = p.perm[2] - 1
            cnt = ni
            cur = p.ent
            seen = [0] * cnt
            for stp in range(cnt):
                if cur >= cnt or seen[cur]:
                    fl('prototype chain unresolvable.')
                seen[cur] = 1
                cur = p.ins[cur][nx]
            if cur != cnt:
                fl('prototype chain unresolvable.')
        nch = uv()
        if nch > 100000:
            fl('prototype children unresolvable.')
        p.kids = []
        for i in range(nch):
            p.kids.append(go())
        return p
    return go()

def qv3(src, ts):
    prm = {}
    pf = re.search(r'\{\{0?x?1,0?x?2,0?x?3\},\{0?x?1,0?x?3,0?x?2\},\{0?x?2,0?x?1,0?x?3\},\{0?x?2,0?x?3,0?x?1\},\{0?x?3,0?x?1,0?x?2\},\{0?x?3,0?x?2,0?x?1\}\}', src)
    if not pf:
        fl('prototype permutation unresolvable.')
    perm = []
    for g in re.findall(r'\{([^{}]+)\}', pf.group(0)):
        perm.append(tuple(nu(x) for x in g.split(',')))
    prm['perm'] = perm
    fm = re.search(r'\)\s*then[^;]{0,120}?=\s*(' + NUMS + r')\s*,\s*(' + NUMS + r')\s*,\s*(' + NUMS + r')\s*else', src)
    prm['dperm'] = (nu(fm.group(1)), nu(fm.group(2)), nu(fm.group(3))) if fm else None
    dm = re.search(r'local (\w+)\s*,\s*(\w+)\s*=\s*(' + NUMS + r')\s*,\s*(' + NUMS + r')\s*if', src)
    if not dm:
        dm = re.search(r'(\w+)\s*,\s*(\w+)\s*=\s*(' + NUMS + r')\s*,\s*(' + NUMS + r')\s*if', src)
    if not dm:
        fl('prototype cipher parameters unresolvable.')
    prm['cm'] = nu(dm.group(3))
    prm['ca'] = nu(dm.group(4))
    cd = re.search(r'\(\w+\*[A-Za-z_]\w*\+[A-Za-z_]\w*\)' + M32 + r'[\s\S]{0,220}?math\.floor\(\w+/(' + NUMS + r')\)' + M8, src)
    if not cd:
        fl('prototype cipher parameters unresolvable.')
    prm['cd'] = nu(cd.group(1))
    xpm = re.search(r'\(\((\w+)\[([\w.]+)\]-\(\((' + NUMS + r')\+(\w+)\*(' + NUMS + r')\)%(' + NUMS + r')\)-([\w.]+)\)\*([\w.]+)\)%(?:0xfd|253)', src)
    if not xpm:
        fl('prototype field at opcode decode unresolvable.')
    prm['c1'] = nu(xpm.group(3))
    prm['c2'] = nu(xpm.group(5))
    prm['c3'] = nu(xpm.group(6))
    vb = None
    for i in range(len(ts)):
        if ts[i] == 'repeat':
            j = i
            while j > 0 and ts[j] != 'function':
                j -= 1
            e = fend(ts, j)
            w = ' '.join(ts[j:e + 1])
            w2 = w.replace(' ', '')
            if '%0x80' in w2 or '%128' in w2:
                vb = w
                break
    if not vb:
        fl('no varint reader found.')
    vb2 = vb.replace(' ', '')
    mm = re.search(r'%(' + NUMS + r')\)\*(\w+);\w+=\2\*(' + NUMS + r')', vb2)
    if not mm:
        mm = re.search(r'%(' + NUMS + r')\)\*(\w+)[;]+\w+=\2\*(' + NUMS + r')', vb2)
    if not mm:
        fl('varint reader unresolvable.')
    prm['vm'] = nu(mm.group(1))
    prm['vb'] = nu(mm.group(3))
    return prm

def qp1(ts):
    o = []
    for i in range(len(ts)):
        if ts[i] == 'function':
            nm = None
            if i + 1 < len(ts) and ts[i + 1] == '(':
                ai = i + 1
            elif i + 2 < len(ts) and ts[i + 2] == '(' and re.fullmatch(r'[A-Za-z_]\w*', ts[i + 1]):
                nm = ts[i + 1]
                ai = i + 2
            else:
                continue
            j = fend(ts, i)
            if j < 0:
                continue
            ar = ai
            while ar < j and ts[ar] != ')':
                ar += 1
            o.append((i, j, nm, ts[ai + 1:ar], ts[ar + 1:j]))
    return o

def qk3(b):
    o = b
    jc = r'((?:(?!\bthen\b).)*)'
    for _ in range(8):
        n = re.sub(r'if not ' + jc + r' then \w+ = \w+ \+ \w+ : byte \( # \w+ \+ (?:0x1|1) \) end;? ?', '', o)
        n = re.sub(r'if ' + jc + r' then \w+ = \w+ \+ \w+ : byte \( # \w+ \+ (?:0x1|1) \) end;? ?', '', n)
        if n == o:
            break
        o = n
    return o

u = set('nil true false and or not end then if else elseif local function return do for while repeat until goto in'.split())
GLOB = set('type math floor string char table concat tonumber tostring select rawget rawset setmetatable getmetatable pairs ipairs next unpack pack pcall xpcall error assert print tostring os io _G _ENV getfenv setfenv load loadstring rawlen'.split())

def ql2(b, arg, ren):
    b = qk3(b)
    t = re.findall(r'\w+|\.\.|[^\s\w]', b)
    mp = {}
    out = []
    for idx, x in enumerate(t):
        if x == arg:
            out.append('ARG')
            continue
        if re.fullmatch(r'0[xX][0-9a-fA-F]+|\d+', x):
            out.append(str(int(x, 0)))
            continue
        if out and out[-1] == '.':
            out.append(x)
            continue
        if re.fullmatch(r'\w+', x) and x not in u and x not in GLOB:
            if x in ren:
                out.append(ren[x])
            else:
                if x not in mp:
                    mp[x] = 'v%d' % len(mp)
                out.append(mp[x])
        else:
            out.append(x)
    return ' '.join(out)

def qn3(s):
    s = re.sub(r'\s*([^\w\s])\s*', r'\1', s)
    s = re.sub(r'\s*\b(local|return|if|then|elseif|else|for|while|do|not|function|and|or|end|repeat|until|in)\b\s*', r'\1', s)
    return s

def qw3(src, ts):
    ro = {}
    qg1 = {'STK': None, 'SP': None, 'K': None, 'SCOPE': None, 'G': None, 'PC': None, 'OPV': None, 'PROTO': None, 'ARGS': None, 'CACHE': None, 'IST': None, 'TS': None, 'PN': None, 'PM': None, 'UP': None, 'SF': None, 'POP': None, 'PUSH': None}
    for i, j, nm, args, body in qp1(ts):
        name = None
        if i >= 3 and ts[i - 1] == '=' and ts[i - 3] == 'local':
            name = ts[i - 2]
        elif nm is not None and i >= 1 and ts[i - 1] == 'local':
            name = nm
        if name is None:
            continue
        b = ' '.join(body)
        bs = qk3(b)
        n1 = qn3(bs)
        m = re.search(r'^local(\w+)=(\w+)\[(\w+)\];\2\[\3\]=nil;\3=\3-(?:0x1|1);return', n1)
        if m and qg1['POP'] is None:
            qg1['POP'] = name
            qg1['STK'] = m.group(2)
            qg1['SP'] = m.group(3)
            ro[name] = 'POP'
            continue
        m = re.search(r'^(\w+)=(\w+)\+(?:0x1|1);(\w+)\[\1\]=\w+', n1)
        if m and qg1['PUSH'] is None:
            qg1['PUSH'] = name
            if qg1['STK'] is None:
                qg1['STK'] = m.group(3)
                qg1['SP'] = m.group(1)
            ro[name] = 'PUSH'
            continue
        m = re.search(r'while\w+dolocal(\w+)=(\w+)\.(\w+)\[(\w+)\]if\1~=nilthenreturn\1end\2=\2\.\w+endreturnnil', n1)
        if m and qg1['SF'] is None:
            qg1['SF'] = name
            ro[name] = 'SF'
            continue
        if re.search(r'return\{n=select\("#",\.\.\.\),tag=\w+,\.\.\.\}', n1) and qg1['PM'] is None:
            qg1['PM'] = name
            ro[name] = 'PM'
            continue
        if args:
            m = re.search(r'^local(\w+)=\{\}for(\w+)=' + re.escape(args[0]) + r',(?:0x1|1),-(?:0x1|1)do\1\[\2\]=(\w+)\(\)endreturn(\w+)\(', n1)
        else:
            m = None
        if m and qg1['PN'] is None:
            qg1['PN'] = name
            ro[name] = 'PN'
            if m.group(4):
                qg1['UP'] = qg1.get('UP')
            continue
        if re.search(r'returntype\(\w+\)=="table"andrawget\(\w+,"tag"\)==\w+', n1) and qg1['IST'] is None:
            qg1['IST'] = name
            ro[name] = 'IST'
            continue
        m = re.search(r'if(\w+)\((\w+)\)thenreturn\2\[(?:0x1|1)\]endreturn\2', n1)
        if m and qg1['TS'] is None:
            qg1['TS'] = name
            ro[name] = 'TS'
            continue
        m = re.search(r'then\w+\[\w+\]=nilfor\w+=(?:0x1|1),\w+\.(?:n)do', n1)
        if m and qg1['UP'] is None:
            qg1['UP'] = name
            ro[name] = 'UP'
            continue
    return ro, qg1

def qu3(src, ts, ro, qg1, prm):
    regs = {}
    qs1 = {}
    for i, j, nm, args, body in qp1(ts):
        name = None
        if i >= 3 and ts[i - 1] == '=' and ts[i - 3] == 'local':
            name = ts[i - 2]
        elif nm is not None and i >= 1 and ts[i - 1] == 'local':
            name = nm
        if name is not None:
            qs1.setdefault(name, []).append((i, args, body))
    for k in qs1:
        qs1[k].sort(key=lambda z: z[0])
    for i in range(len(ts)):
        if ts[i] == '=' and i >= 3 and ts[i - 1] == ']':
            k = i - 1
            d = 0
            while k >= 0:
                if ts[k] == ']':
                    d += 1
                elif ts[k] == '[':
                    d -= 1
                    if d == 0:
                        break
                k -= 1
            if k < 2:
                continue
            expr = ' '.join(ts[k + 1:i - 1])
            tgt = ts[k - 1]
            fn = ts[i + 1]
            if fn in qs1:
                cand = None
                for d in qs1[fn]:
                    if d[0] < i:
                        cand = d
                    else:
                        break
                if cand is not None:
                    try:
                        v = eval(expr, {'__builtins__': {}}, {})
                    except Exception:
                        v = None
                    if isinstance(v, int):
                        regs.setdefault(tgt, []).append((v, fn, cand))
    best = None
    for tgt, lst in regs.items():
        if len(lst) >= 20:
            best = lst
            break
    if best is None:
        fl('no dispatcher found.')
    dsp = re.search(r'self\.(\w+)\[\((\w+)\+(' + NUMS + r')\)%(' + NUMS + r')\]', src)
    if not dsp:
        fl('no dispatcher found.')
    K = nu(dsp.group(3))
    M = nu(dsp.group(4))
    allb = {}
    raws = {}
    fnof = {}
    for v, fn, (pos, args, body) in best:
        raw = (v - K) % M
        raws[raw] = (args[0] if args else '', qk3(' '.join(body)))
        fnof[raw] = pos
    cn = {}
    for raw, (arg, b) in raws.items():
        b2 = qn3(qk3(b))
        for m2 in re.finditer(r'(\w+)\[' + re.escape(arg) + r'\]', b2):
            cn[m2.group(1)] = cn.get(m2.group(1), 0) + 1
    for nm, ct in sorted(cn.items(), key=lambda z: -z[1]):
        if nm not in qg1.values():
            qg1['K'] = nm
            break
    for raw, (arg, b) in raws.items():
        n2 = qn3(qk3(b))
        m2 = re.search(r'if(\w+)==(?:0x)?\d+or\1==(?:0x)?\d+then', n2)
        if m2 and qg1['OPV'] is None:
            qg1['OPV'] = m2.group(1)
        m2 = re.search(r'^(\w+)=' + re.escape(arg) + r'$', n2)
        if m2 and qg1['PC'] is None and len(n2) < 30:
            qg1['PC'] = m2.group(1)
        m2 = re.search(r'(\w+)\[#(\w+)\.(\w+)\+', n2)
        if m2 and qg1['ARGS'] is None:
            qg1['ARGS'] = m2.group(1)
            qg1['PROTO'] = m2.group(2)
        m2 = re.search(r'(\w+)\[' + re.escape(arg) + r'\+(?:0x1|1)\]', n2)
        if m2 and qg1['CACHE'] is None:
            qg1['CACHE'] = m2.group(1)
        if qg1['SF'] is not None:
            m2 = re.search(re.escape(qg1['SF']) + r'\((\w+),', n2)
            if m2 and qg1['SCOPE'] is None:
                qg1['SCOPE'] = m2.group(1)
        if qg1['PUSH'] is not None:
            m2 = re.search(r'\[(?:0x1|1)\]\)else' + re.escape(qg1['PUSH']) + r'\((\w+)\[', n2)
            if m2 and qg1['G'] is None:
                qg1['G'] = m2.group(1)
        if qg1['G'] is None and qg1['SF'] is not None:
            m2 = re.search(re.escape(qg1['SF']) + r'\(\w+,\w+\)if\w+then\w+\[(?:0x1|1)\]=\w+else(\w+)\[', n2)
            if m2:
                qg1['G'] = m2.group(1)
    ren = {}
    for k, v2 in ro.items():
        ren[k] = v2
    for k in ('STK', 'SP', 'K', 'SCOPE', 'G', 'PC', 'OPV', 'PROTO', 'ARGS', 'CACHE'):
        if qg1.get(k):
            ren[qg1[k]] = k
    ro2 = dict(ro)
    qj1 = set()
    mraw = set()
    vraw = set()
    for raw, (arg, b) in raws.items():
        allb[raw] = b
    for raw, (arg, body) in raws.items():
        nb = ql2(body, arg, ren)
        s = qn3(nb)
        allb[raw] = s
        for mm2 in re.finditer(r'if(\w+)==(\d+)or\1==(\d+)then', s):
            a1 = nu(mm2.group(2))
            a2 = nu(mm2.group(3))
            qj1.add(a1)
            qj1.add(a2)
            seg = s[mm2.end():mm2.end() + 400]
            ei = seg.find('else')
            e2 = seg.find('end')
            cut = min(x for x in (ei, e2, 400) if x >= 0)
            seg = seg[:cut]
            if 'PM(' in seg:
                vraw.add(a1)
                vraw.add(a2)
            else:
                mraw.add(a1)
                mraw.add(a2)
    if qj1:
        cfn = set()
        for r in qj1:
            if r in fnof:
                cfn.add(fnof[r])
        for r in raws:
            if fnof.get(r) in cfn:
                qj1.add(r)
    opm = {}
    for raw, nb in allb.items():
        opm[raw] = cls(nb, raw, qj1, mraw, vraw, qg1)
    return opm

def cls(nb, raw, qj1, mraw, vraw, qg1):
    s = nb
    if raw in qj1:
        return ('call', raw in mraw, raw in vraw)
    def has(p):
        return re.search(p, s) is not None
    if has(r'^returnPN\(ARG\)$'):
        return ('ret',)
    if has(r'^PUSH\(PN\(ARG\)\)$'):
        return ('pmul',)
    if has(r'^POP\(\)$'):
        return ('pop',)
    if has(r'^PUSH\(nil\)$'):
        return ('nil',)
    if has(r'^PUSH\(true\)$'):
        return ('true',)
    if has(r'^PUSH\(false\)$'):
        return ('false',)
    if has(r'^PUSH\(\{\}\)$'):
        return ('ntab',)
    if has(r'^PUSH\(notPOP\(\)\)$'):
        return ('un', 'not')
    if has(r'^PUSH\(-POP\(\)\)$'):
        return ('un', '-')
    if has(r'^PUSH\(#POP\(\)\)$'):
        return ('len',)
    if has(r'^PUSH\(K\[ARG\]\)$'):
        return ('k',)
    if has(r'^PUSH\(STK\[SP\]\)$'):
        return ('dup',)
    if has(r'^PC=ARG$'):
        return ('jmp',)
    if has(r'^ifPOP\(\)thenPC=ARGend$'):
        return ('jif',)
    if has(r'^ifnotPOP\(\)thenPC=ARGend$'):
        return ('jno',)
    if has(r'^SCOPE=\{\w+=SCOPE,\w+=\{\}\}$'):
        return ('epsh',)
    if has(r'^SCOPE=SCOPE\.\w+$'):
        return ('epop',)
    if has(r'^PUSH\(ARGS\[#PROTO\.\w+\+1\]\)$'):
        return ('varg',)
    if has(r'^PUSH\(TS\(POP\(\)\)\)$'):
        return ('tosg',)
    m = re.search(r'^localv0=POP\(\);localv1=POP\(\);PUSH\(v1([<>=~%.+*/^-]+|==|\.\.)v0\)$', s)
    if m:
        return ('bin', m.group(1))
    if has(r'PUSH\(math\.floor'):
        return ('bin', '//')
    if has(r'^localv0=POP\(\);PUSH\(v0\[K\[ARG\]\]\)$'):
        return ('gfield',)
    if has(r'^localv0=POP\(\);PUSH\(v0\[ARG\]\)$'):
        return ('gnum',)
    if has(r'^localv0=POP\(\);localv1=POP\(\);PUSH\(v1\[v0\]\)$'):
        return ('gtab',)
    if has(r'^localv0=POP\(\);localv1=POP\(\);localv2=POP\(\);v2\[v1\]=v0$'):
        return ('stab',)
    if has(r'^localv0=POP\(\);localv1=POP\(\);PUSH\(v0\);PUSH\(v1\)$'):
        return ('swap',)
    if has(r'=\{POP\(\)\}$') and has(r'\.\w+\[K\[ARG\]\]'):
        return ('sloc',)
    if has(r'=\{POP\(\),true\}$'):
        return ('slocu',)
    if has(r'^PUSH\(\{\w+=1,\w+=K\[ARG\]\}\)$'):
        return ('ref1',)
    if has(r'^localv0=POP\(\);localv1=POP\(\);PUSH\(\{\w+=2,\w+=v0,\w+=v1\}\)$'):
        return ('ref2',)
    if has(r'localv0=POP\(\);localv1=POP\(\)') and has(r'\.mode==1') and has(r'\.tbl\[') and not has(r'forv\d+=ARG'):
        return ('dref',)
    if has(r'\.mode==1') and has(r'\.tbl\[') and not has(r'forv\d+=ARG') and not has(r'\{\}for'):
        return ('deref',)
    if has(r'SF\(SCOPE') and has(r'elseG\[') and has(r'localv0=POP\(\);localv1=K\[ARG\]'):
        return ('sname',)
    if has(r'SF\(SCOPE,K\[ARG\]\)') and has(r'\[2\]=true'):
        return ('close',)
    if has(r'SF\(SCOPE') and has(r'PUSH\(') and has(r'elsePUSH\('):
        return ('gname',)
    if has(r'^localv0=POP\(\)PUSH\(\{\w+=v0\[1\],\w+=v0\[2\],\w+=v0\[3\],\w+=v0\[4\]\}\)$'):
        return ('fprep',)
    if has(r'ifv0\[1\]==nil') and has(r'PUSH\(\{\w+=v0\[1\]'):
        return ('fprep',)
    if has(r'iterator\(') and has(r'control='):
        return ('fiter',)
    if has(r'PROTO\.\w+\[ARG\]') and has(r'function\('):
        return ('clos',)
    if has(r'CACHE\[ARG\+1\]'):
        return ('clos',)
    if has(r'forv') and has(r'IST\(') and has(r'else'):
        return ('slist',)
    if has(r'localv\d+=\{\}forv\d+=ARG') and has(r'POP\(\)endfor'):
        return ('asgl',)
    if has(r'math\.max') and has(r'ARGS'):
        return ('vargm',)
    return ('unk', raw, s[:160])

def qe4(src):
    m = re.search(r'(\w+)\s*\[\s*["\']([A-Za-z_]\w*)["\']\s*\]\s*=\s*function\s*\(\s*\)', src)
    if not m:
        return None
    name = m.group(2)
    i = m.end()
    dp = 1
    body = None
    for mm in re.finditer(r'\b(function|if|do|for|while|repeat|end|until)\b', src[i:i + 4000]):
        t = mm.group(0)
        if t in ('function', 'if', 'do', 'for', 'while', 'repeat'):
            dp += 1
        else:
            dp -= 1
            if dp == 0:
                body = src[i:i + mm.start()]
                break
    if body is None:
        return None
    fm = re.search(r'(?<![\w.])([A-Za-z_]\w*)\s*=\s*true\b', body)
    if not fm:
        return None
    return name, fm.group(1)

def qb5(txt):
    mp = {}
    vc = 0
    fc = 0
    ol = []
    for ln in txt.split('\n'):
        pts = []
        last = 0
        for mm in TOKR.finditer(ln):
            t = mm.group(0)
            if re.fullmatch(r'v\d+', t):
                if t not in mp:
                    vc += 1
                    mp[t] = 'v%d' % vc
                pts.append(ln[last:mm.start()])
                pts.append(mp[t])
                last = mm.end()
            elif re.fullmatch(r'f\d+', t):
                if t not in mp:
                    fc += 1
                    mp[t] = 'f%d' % fc
                pts.append(ln[last:mm.start()])
                pts.append(mp[t])
                last = mm.end()
        pts.append(ln[last:])
        ol.append(''.join(pts))
    out = []
    d = 0
    pcl = True
    for ln in ol:
        s = ln.strip()
        if not s:
            if out and out[-1] != '':
                out.append('')
            continue
        toks = tkz(s)
        o1 = 0
        c1 = 0
        for t in toks:
            if t in ('function', 'if', 'for', 'while', 'repeat'):
                o1 += 1
            elif t in ('end', 'until'):
                c1 += 1
        sc = toks and toks[0] in ('end', 'until', 'else')
        ind = d - 1 if sc else d
        if ind < 0:
            ind = 0
        if ind == 0 and out and out[-1] != '' and (pcl or (toks and (toks[0] in ('if', 'while', 'for', 'repeat') or 'function' in toks))):
            out.append('')
        out.append('  ' * ind + s)
        d = d + o1 - c1
        if d < 0:
            d = 0
        if toks:
            pcl = c1 > o1
    while out and out[-1] == '':
        out.pop()
    return '\n'.join(out) + '\n'

def run(src, qn2):
    ts = tkz(src)
    prm = qv3(src, ts)
    buf = qt3(src)
    ro, qg1 = qw3(src, ts)
    opm = qu3(src, ts, ro, qg1, prm)
    root = qt2(buf, prm)
    o = q(prm, opm, ro, qg1)
    body = o.qs2(root, True)
    out = ['-- ts file was generated by &dcp\n']
    kw = qe4(src)
    if kw:
        out.append('local %s = false\n' % kw[1])
        out.append('%s = function()\n' % kw[0])
        out.append('  %s = true\n' % kw[1])
        out.append('  -- anti-tamper: obfuscator string table and prototype caches destroyed\n')
        out.append('end\n')
    out.append(body)
    if not body.endswith('\n'):
        out.append('\n')
    txt = ''.join(out)
    txt = qb5(txt)
    if len(txt.strip()) < 40:
        fl('result empty.')
    if txt.strip() == '-- ts file was generated by &dcp':
        fl('result header-only.')
    if txt.strip() == src.strip():
        fl('result identical to input.')
    if re.search(r'\bgoto\b', txt):
        fl('result contains goto.')
    return txt

PREC = {'or': 1, 'and': 2, '<': 3, '>': 3, '<=': 3, '>=': 3, '~=': 3, '==': 3, '..': 4, '+': 5, '-': 5, '*': 6, '/': 6, '%': 6, '//': 6, 'un': 7}

def qstr(s):
    o = ['"']
    for ch in s:
        c = ord(ch)
        if ch == '"':
            o.append('\\"')
        elif ch == '\\':
            o.append('\\\\')
        elif ch == '\n':
            o.append('\\n')
        elif ch == '\r':
            o.append('\\r')
        elif ch == '\t':
            o.append('\\t')
        elif c < 32:
            o.append('\\%03d' % c)
        else:
            o.append(ch)
    o.append('"')
    return ''.join(o)

def ql3(s):
    if len(s) >= 2 and s[0] == '"' and s[-1] == '"':
        r = s[1:-1]
        r = r.replace('\\"', '"').replace('\\\\', '\\')
        return r
    return s

def fex(e, pr=0):
    if e is None:
        return 'nil'
    t = e[0]
    if t == 'l' or t == 'c' or t == 'y' or t == 'v':
        return e[1]
    if t == 'q':
        x = e[1]
        if x and x[0] == 'm':
            its = x[1]
            return fex(its[0], pr) if its else 'nil'
        return fex(x, pr)
    if t == 'b':
        op = e[1]
        p = PREC.get(op, 5)
        lp = p
        rp = p + (1 if op in ('..', '-', '/') else 0)
        if op == 'or':
            if e[2] and e[2][0] == 'b' and e[2][1] == 'and':
                lp = 3
            if e[3] and e[3][0] == 'b' and e[3][1] == 'and':
                rp = 3
        l = fex(e[2], lp)
        r = fex(e[3], rp)
        s = l + ' ' + op + ' ' + r
        return '(' + s + ')' if p < pr else s
    if t == 'u':
        if e[1] == 'not':
            if e[2] and e[2][0] == 'c' and e[2][1] == 'true':
                return 'false'
            if e[2] and e[2][0] == 'c' and e[2][1] == 'false':
                return 'true'
            if e[2] and e[2][0] == 'c' and e[2][1] == 'nil':
                return 'true'
            if e[2] and e[2][0] == 'u' and e[2][1] == 'not':
                return fex(e[2][2], pr)
            if e[2] and e[2][0] == 'b' and e[2][1] in ('~=', '=='):
                ip = '==' if e[2][1] == '~=' else '~='
                return fex(('b', ip, e[2][2], e[2][3]), pr)
        s = e[1] + (' ' if e[1] == 'not' else '') + fex(e[2], 8)
        return '(' + s + ')' if 7 < pr else s
    if t == 'phi':
        c = e[1]
        if repr(e[2]) == repr(c):
            s = fex(c, 1) + ' or ' + fex(e[3], 1)
            return '(' + s + ')' if pr > 1 else s
        if repr(e[3]) == repr(c):
            s = fex(c, 1) + ' and ' + fex(e[2], 1)
            return '(' + s + ')' if pr > 1 else s
        return '((' + fex(c, 1) + ' and ' + fex(e[2], 1) + ') or ((not ' + fex(c, 8) + ') and ' + fex(e[3], 1) + '))'
    if t == 'f':
        return fex(e[1], 9) + '.' + e[2]
    if t == 'ix':
        if e[2] and e[2][0] == 'l' and re.fullmatch(r'[A-Za-z_]\w*', ql3(e[2][1])):
            return fex(e[1], 9) + '.' + ql3(e[2][1])
        return fex(e[1], 9) + '[' + fex(e[2], 0) + ']'
    if t == 'cl':
        return fex(e[1], 9) + '(' + fexm(e[2]) + ')'
    if t == 'cm':
        ar = fexm(e[3])
        return fex(e[1], 9) + '(' + fex(e[2], 0) + (', ' if ar else '') + ar + ')'
    if t == 'mc':
        return fex(e[1], 9) + ':' + e[2] + '(' + fexm(e[3]) + ')'
    if t == 'fd':
        return ', '.join(fexv(x) for x in e[1])
    if t == 'fdv':
        return '(...)'
    if t == 'm':
        return fexm(e)
    if t == 'sp':
        return fex(e[1], 0)
    if t == 't':
        return '{' + ', '.join(fexv(x) for x in e[1]) + '}'
    if t == 'fn':
        return e[1]
    return 'nil'

def fexm(m):
    if m is None:
        return ''
    if m[0] == 'm':
        return ', '.join(fexv(x) for x in m[1])
    return fexv(m)

def fexv(e):
    if e and e[0] == 'q':
        x = e[1]
        if x and x[0] == 'm':
            its = x[1]
            y = its[0] if its else ('c', 'nil')
        else:
            y = x
        return '(' + fex(y, 0) + ')'
    return fex(e, 0)

def pure(e):
    if e is None:
        return True
    t = e[0]
    if t in ('cl', 'mc', 'cm', 'fn'):
        return False
    if t in ('m', 't'):
        for x in (e[1] if t == 'm' else e[1]):
            if not pure(x):
                return False
        return True
    if t == 'b':
        return pure(e[2]) and pure(e[3])
    if t == 'phi':
        return pure(e[1]) and pure(e[2]) and pure(e[3])
    if t in ('u', 'q', 'sp'):
        return pure(e[1])
    if t in ('f', 'ix'):
        return pure(e[1]) and pure(e[2])
    return True

def fmtp(sts, ind, acc):
    ms = []
    for st in sts:
        if (st[0] == 'asg' and len(st[1]) == 1 and len(st[2]) == 1 and st[1][0] and st[1][0][0] == 'v'
                and ms and ms[-1][0] == 'loc' and ms[-1][1] == st[1][0][1] and ms[-1][2] == ('c', 'nil')):
            ms[-1] = ('loc', ms[-1][1], st[2][0])
        else:
            ms.append(st)
    for st in ms:
        k = st[0]
        if k == 'sgl':
            acc.append('  ' * ind + fex(st[1], 0))
        elif k == 'loc':
            acc.append('  ' * ind + 'local ' + st[1] + ' = ' + fex(st[2], 0))
        elif k == 'asg':
            vals = ', '.join(fexv(x) for x in st[2])
            tgs = ', '.join(fex(x, 0) for x in st[1])
            acc.append('  ' * ind + tgs + ' = ' + vals)
        elif k == 'ret':
            if not st[1]:
                acc.append('  ' * ind + 'return')
            else:
                acc.append('  ' * ind + 'return ' + ', '.join(fexv(x) for x in st[1]))
        elif k == 'if':
            if not st[2] and not st[3] and pure(st[1]):
                continue
            acc.append('  ' * ind + 'if ' + fex(st[1], 1) + ' then')
            fmtp(st[2], ind + 1, acc)
            if st[3]:
                acc.append('  ' * ind + 'else')
                fmtp(st[3], ind + 1, acc)
            acc.append('  ' * ind + 'end')
        elif k == 'whl':
            if st[1] and st[1][0] == 'c' and st[1][1] == 'true' and not st[2]:
                continue
            acc.append('  ' * ind + 'while ' + fex(st[1], 1) + ' do')
            fmtp(st[2], ind + 1, acc)
            acc.append('  ' * ind + 'end')
        elif k == 'rpt':
            acc.append('  ' * ind + 'repeat')
            fmtp(st[1], ind + 1, acc)
            acc.append('  ' * ind + 'until ' + fex(st[2], 1))
        elif k == 'for':
            acc.append('  ' * ind + 'for ' + ', '.join(st[1]) + ' in ' + fexm(st[2]) + ' do')
            fmtp(st[3], ind + 1, acc)
            acc.append('  ' * ind + 'end')
        elif k == 'brk':
            acc.append('  ' * ind + 'break')
        elif k == 'cnt':
            acc.append('  ' * ind + 'continue')
        elif k == 'ph':
            acc.append('  ' * ind + '-- ' + st[1])
    return acc

def qq1(sts, ind):
    acc = []
    fmtp(sts, ind, acc)
    return '\n'.join(acc) + ('\n' if acc else '')

class q:
    def __init__(o, prm, opm, ro, qg1):
        o.prm = prm
        o.opm = opm
        o.ro = ro
        o.qg1 = qg1
        o.vc = 0
        o.fc = 0

    def nm(o, orig, isf):
        if isf:
            o.fc += 1
            if o.fc > 999:
                fl('rename cap exceeded.')
            return 'f%d' % o.fc
        o.vc += 1
        if o.vc > 999:
            fl('rename cap exceeded.')
        return 'v%d' % o.vc

    def lit(o, v):
        if isinstance(v, bytes):
            return qstr(qj3(v))
        if isinstance(v, tuple) and v and v[0] == 'nm':
            b = v[1]
            try:
                sv = qj3(b)
                f = float(sv)
                if f == int(f) and abs(f) < 2 ** 53 and ('.' not in sv and 'e' not in sv and 'E' not in sv):
                    return str(int(f))
                return sv
            except ValueError:
                return qstr(qj3(b))
        return 'nil'

    def cval(o, p, i):
        if i not in p.kst:
            fl('prototype constant unresolvable.')
        return p.kst[i]

    def qs2(o, p, qb2, pex=None):
        prm = o.prm
        c3 = prm['c3']
        ou, ar, nx = p.perm
        ou -= 1
        ar -= 1
        nx -= 1
        ins = p.ins
        n = len(ins)
        ops = []
        for i in range(n):
            rec = ins[i]
            op = ((rec[ou] - ((prm['c1'] + i * prm['c2']) % c3) - p.lf) * p.gh) % c3
            ops.append((op, rec[ar], rec[nx]))
        qc2 = []
        for i in range(n):
            t = o.opm.get(ops[i][0])
            qc2.append(t if t is not None else ('unk', ops[i][0], ''))
        qm3 = []
        for i in range(n):
            k = qc2[i][0]
            if k == 'ret':
                qm3.append([])
            elif k == 'jmp':
                qm3.append([ops[i][1]] if ops[i][1] < n else [])
            elif k in ('jif', 'jno'):
                a = [ops[i][1]] if ops[i][1] < n else []
                b = [ops[i][2]] if ops[i][2] < n else []
                qm3.append(a + b)
            else:
                qm3.append([ops[i][2]] if ops[i][2] < n else [])
        live = [0] * n
        stkl = [p.ent] if p.ent < n else []
        qo2 = [[] for _ in range(n)]
        while stkl:
            x = stkl.pop()
            if live[x]:
                continue
            live[x] = 1
            for y in qm3[x]:
                qo2[y].append(x)
                if not live[y]:
                    stkl.append(y)
        for i in range(n):
            qo2[i] = list(dict.fromkeys(qo2[i]))
        idom = [None] * n
        if p.ent < n:
            idom[p.ent] = p.ent
        fnr = {}
        fvis = [0] * n
        fstk = [p.ent] if p.ent < n else []
        qt1 = []
        while fstk:
            x = fstk.pop()
            if fvis[x] or not live[x]:
                continue
            fvis[x] = 1
            qt1.append(x)
            for y in qm3[x]:
                if not fvis[y]:
                    fstk.append(y)
        fnr = {v: i for i, v in enumerate(qt1)}
        qk1 = True
        while qk1:
            qk1 = False
            for i in qt1:
                if i == p.ent:
                    continue
                ps = [x for x in qo2[i] if live[x] and idom[x] is not None]
                if not ps:
                    continue
                d = ps[0]
                for x in ps[1:]:
                    while d != x:
                        while fnr.get(d, 0) > fnr.get(x, 0):
                            d = idom[d]
                        while fnr.get(x, 0) > fnr.get(d, 0):
                            x = idom[x]
                if idom[i] != d:
                    idom[i] = d
                    qk1 = True
        for i in range(n):
            if live[i] and idom[i] is None:
                idom[i] = i
        rpo = []
        vis = [0] * n
        stk = [p.ent] if p.ent < n else []
        while stk:
            x = stk.pop()
            if vis[x] or not live[x]:
                continue
            vis[x] = 1
            rpo.append(x)
            for y in qm3[x]:
                if not vis[y]:
                    stk.append(y)
        rpo.reverse()
        exs = [i for i in range(n) if live[i] and not qm3[i]]
        rex = n
        rev = [list(qo2[i]) for i in range(n)]
        rev.append(list(exs))
        pdom = [None] * (n + 1)
        pdom[rex] = rex
        for e in exs:
            pdom[e] = e
        rrpo = []
        vis2 = [0] * (n + 1)
        stk = [(rex, 0)]
        while stk:
            x, st = stk.pop()
            if st == 0:
                if vis2[x]:
                    continue
                vis2[x] = 1
                stk.append((x, 1))
                for y in rev[x]:
                    if not vis2[y]:
                        stk.append((y, 0))
            else:
                rrpo.append(x)
        rrpo.reverse()
        rn = {v: i for i, v in enumerate(rrpo)}
        qk1 = True
        while qk1:
            qk1 = False
            for i in rrpo:
                if i == rex:
                    continue
                src2 = qm3[i] if i < n else exs
                ss = [y for y in src2 if pdom[y] is not None]
                if not ss:
                    continue
                d = ss[0]
                for y in ss[1:]:
                    while d != y:
                        while rn.get(d, 0) > rn.get(y, 0):
                            d = rex if pdom[d] == d else pdom[d]
                        while rn.get(y, 0) > rn.get(d, 0):
                            y = rex if pdom[y] == y else pdom[y]
                if pdom[i] != d:
                    pdom[i] = d
                    qk1 = True
        for i in range(n):
            if pdom[i] is None:
                pdom[i] = i
        qi2 = {}
        qg2 = {}
        for t in range(n):
            if not live[t]:
                continue
            for h in qm3[t]:
                if qm2(idom, h, t):
                    L = qi2.get(h)
                    if L is None:
                        L = {'head': h, 'nodes': set(), 'latch': set(), 'exit': set()}
                        qi2[h] = L
                    L['latch'].add(t)
                    stk2 = [t]
                    L['nodes'].add(h)
                    while stk2:
                        x = stk2.pop()
                        if x in L['nodes']:
                            continue
                        L['nodes'].add(x)
                        for y in qo2[x]:
                            if y not in L['nodes']:
                                stk2.append(y)
                    for x in list(L['nodes']):
                        for y in qm3[x]:
                            if y not in L['nodes']:
                                L['exit'].add(y)
        for h, L in qi2.items():
            for x in L['nodes']:
                qg2[x] = h
        ctx = {
            'done': [0] * n, 'ops': ops, 'kinds': qc2, 'succs': qm3, 'preds': qo2,
            'idom': idom, 'pdom': pdom, 'loops': qi2, 'lnodes': qg2, 'n': n,
            'live': live, 'ent': p.ent, 'p': p, 'o': o, 'par': pex,
            'env': [{'map': {}}], 'rn': {}, 'lines': [], 'ind': 0 if qb2 else 1, 'ho': set(),
        }
        for s in p.strs:
            nm = qj3(s)
            ctx['env'][0]['map'][nm] = o.nm(nm, False)
        ctx['pr'] = {}
        ctx['prc'] = set()
        for i in range(n):
            if qc2[i][0] in ('sloc', 'slocu'):
                try:
                    cv = o.cval(p, ops[i][1])
                    nm = ql3(o.lit(cv))
                    if nm not in ctx['env'][0]['map'] and nm not in ctx['pr']:
                        ctx['pr'][nm] = None
                except F1:
                    pass
        ctx['stk'] = []
        qg3 = o.wseq(ctx, p.ent, set(), None)
        if ctx['ho']:
            used = set()
            wq1 = [qg3]
            while wq1:
                x = wq1.pop()
                if isinstance(x, tuple) and x:
                    if x[0] == 'v' and len(x) > 1 and isinstance(x[1], str):
                        used.add(x[1])
                    for y in x[1:]:
                        wq1.append(y)
                elif isinstance(x, list):
                    for y in x:
                        wq1.append(y)

            def qx4(sts):
                for i2 in range(len(sts)):
                    st = sts[i2]
                    if st[0] == 'loc' and st[1] in ctx['ho'] and st[1] not in used and st[2] and st[2][0] in ('cl', 'mc', 'cm'):
                        sts[i2] = ('sgl', st[2])
                    elif st[0] == 'if':
                        qx4(st[2])
                        qx4(st[3])
                    elif st[0] == 'whl':
                        qx4(st[2])
                    elif st[0] == 'rpt':
                        qx4(st[1])
                    elif st[0] == 'for':
                        qx4(st[3])
            qx4(qg3)
        args = []
        for s in p.strs:
            nm = qj3(s)
            args.append(ctx['env'][0]['map'].get(nm, nm))
        if qb2:
            body = qq1(qg3, 0)
            return body
        va = '...' if p.varg else ''
        pre = 'function(%s%s%s)' % (', '.join(args), ', ' if args and va else '', va)
        body = qq1(qg3, 1)
        return pre + '\n' + body + 'end'

    def qh2(o, ctx, name):
        c = ctx
        while c is not None:
            for e in reversed(c['env']):
                if name in e['map']:
                    return e['map'][name]
            pr = c.get('pr')
            if pr is not None and name in pr:
                if pr[name] is None:
                    pr[name] = o.nm(name, False)
                return pr[name]
            c = c.get('par')
        return None

    def wseq(o, ctx, n, stop, lctx, stk=None):
        if stk is None:
            stk = ctx['stk']
        out = []
        qv1 = 0
        while n is not None and 0 <= n < ctx['n'] and n not in stop and ctx['live'][n]:
            qv1 += 1
            if qv1 > ctx['n'] * 4 + 2000:
                break
            if ctx['done'][n]:
                break
            if n in ctx['lnodes']:
                h = ctx['lnodes'][n]
                L = ctx['loops'].get(h)
                if L and not L.get('em'):
                    L['em'] = 1
                    st2 = o.qs3(ctx, L, lctx, stk)
                    out.extend(st2)
                    nx2 = None
                    for e in sorted(L['exit']):
                        if not ctx['done'][e] and ctx['live'][e]:
                            nx2 = e
                            break
                    if nx2 is not None:
                        out.extend(o.wseq(ctx, nx2, stop, lctx, stk))
                    return out
            ctx['done'][n] = 1
            k = ctx['kinds'][n]
            op, arg, fall = ctx['ops'][n]
            kk = k[0]
            if kk == 'ret':
                vals = []
                for i in range(arg):
                    vals.append(stk.pop() if stk else ('c', 'nil'))
                vals.reverse()
                out.append(('ret', vals))
                return out
            if kk == 'jmp':
                t = arg
                if lctx is not None:
                    if t == lctx.get('brk'):
                        out.append(('brk',))
                        return out
                    if t == lctx.get('cont'):
                        out.append(('cnt',))
                        return out
                if t < ctx['n'] and ctx['live'][t]:
                    n = t
                    continue
                return out
            if kk in ('jif', 'jno'):
                r = o.qr3(ctx, n, lctx, stk)
                out.extend(r)
                nk = ctx['pdom'][n]
                if nk is not None and nk >= ctx['n']:
                    nk = None
                if nk is not None and nk != n and ctx['live'][nk]:
                    n = nk
                    continue
                return out
            if kk == 'fiter':
                r = o.wfor(ctx, n, lctx, stk)
                out.extend(r)
                h2 = ctx['lnodes'].get(n)
                L2 = ctx['loops'].get(h2) if h2 is not None else None
                nx2 = None
                if L2:
                    for e in sorted(L2['exit']):
                        if not ctx['done'][e] and ctx['live'][e]:
                            nx2 = e
                            break
                if nx2 is not None:
                    out.extend(o.wseq(ctx, nx2, stop, lctx, stk))
                return out
            o.qf1(ctx, n, stk, out)
            if fall < ctx['n'] and ctx['live'][fall] and not ctx['done'][fall]:
                n = fall
            else:
                return out
        return out

    def qf1(o, ctx, n, stk, out):
        k = ctx['kinds'][n]
        kk = k[0]
        arg = ctx['ops'][n][1]
        p = ctx['p']
        if kk == 'bin':
            a = stk.pop() if stk else ('c', 'nil')
            b = stk.pop() if stk else ('c', 'nil')
            stk.append(('b', k[1], b, a))
        elif kk == 'un':
            a = stk.pop() if stk else ('c', 'nil')
            stk.append(('u', k[1], a))
        elif kk == 'len':
            a = stk.pop() if stk else ('c', 'nil')
            stk.append(('u', '#', a))
        elif kk == 'nil':
            stk.append(('c', 'nil'))
        elif kk == 'true':
            stk.append(('c', 'true'))
        elif kk == 'false':
            stk.append(('c', 'false'))
        elif kk == 'ntab':
            tn = o.nm('t', False)
            out.append(('loc', tn, ('t', [])))
            stk.append(('v', tn))
        elif kk == 'k':
            v = o.cval(p, arg)
            stk.append(('l', o.lit(v)))
        elif kk == 'dup':
            if stk and stk[-1] and stk[-1][0] in ('cl', 'mc', 'cm'):
                a = stk[-1]
                tn = o.nm('t', False)
                out.append(('loc', tn, a))
                if ctx.get('ho') is not None:
                    ctx['ho'].add(tn)
                stk[-1] = ('v', tn)
                stk.append(('v', tn))
            elif stk:
                stk.append(stk[-1])
            else:
                stk.append(('c', 'nil'))
        elif kk == 'swap':
            a = stk.pop() if stk else ('c', 'nil')
            b = stk.pop() if stk else ('c', 'nil')
            stk.append(a)
            stk.append(b)
        elif kk == 'pop':
            a = stk.pop() if stk else ('c', 'nil')
            if a and a[0] in ('cl', 'mc', 'cm'):
                out.append(('sgl', a))
        elif kk == 'gfield':
            a = stk.pop() if stk else ('c', 'nil')
            v = o.cval(p, arg)
            nm = o.lit(v)
            if re.fullmatch(r'[A-Za-z_]\w*', ql3(nm)):
                stk.append(('f', a, ql3(nm)))
            else:
                stk.append(('ix', a, ('l', nm)))
        elif kk == 'gnum':
            a = stk.pop() if stk else ('c', 'nil')
            if a and a[0] == 'm' and len(a[1]) == 1 and a[1][0] and a[1][0][0] == 'sp' and a[1][0][1] and a[1][0][1][0] == 'fdv':
                stk.append(('fdv', a[1][0][1][1], arg))
            elif arg == 1 and a:
                if a[0] == 'm':
                    items = a[1]
                    if len(items) == 1:
                        it = items[0]
                        if it and it[0] == 'sp':
                            stk.append(('q', it[1]))
                        elif it and it[0] in ('cl', 'mc', 'cm'):
                            stk.append(('q', it))
                        else:
                            stk.append(it if it else ('c', 'nil'))
                    elif items:
                        stk.append(items[0])
                    else:
                        stk.append(('c', 'nil'))
                elif a[0] in ('cl', 'mc', 'cm'):
                    stk.append(('q', a))
                else:
                    stk.append(('ix', a, ('l', '1')))
            else:
                stk.append(('ix', a, ('l', str(arg))))
        elif kk == 'gtab':
            a = stk.pop() if stk else ('c', 'nil')
            b = stk.pop() if stk else ('c', 'nil')
            stk.append(('ix', b, a))
        elif kk == 'stab':
            v = stk.pop() if stk else ('c', 'nil')
            ky = stk.pop() if stk else ('c', 'nil')
            tb = stk.pop() if stk else ('c', 'nil')
            out.append(('asg', [('ix', tb, ky)], [v]))
        elif kk == 'slist':
            v = stk.pop() if stk else ('c', 'nil')
            ky = stk.pop() if stk else ('c', 'nil')
            tb = stk.pop() if stk else ('c', 'nil')
            if v and v[0] == 'm' and len(v[1]) > 1:
                tgs = []
                vs = []
                for i, it in enumerate(v[1]):
                    tgs.append(('ix', tb, ('b', '+', ky, ('l', str(i)))))
                    vs.append(it)
                out.append(('asg', tgs, vs))
            else:
                out.append(('asg', [('ix', tb, ky)], [v]))
        elif kk == 'ref1':
            v = o.cval(p, arg)
            stk.append(('rf', o.lit(v)))
        elif kk == 'ref2':
            ky = stk.pop() if stk else ('c', 'nil')
            tb = stk.pop() if stk else ('c', 'nil')
            stk.append(('r2', tb, ky))
        elif kk == 'deref':
            a = stk.pop() if stk else ('c', 'nil')
            if a and a[0] == 'r2':
                stk.append(('ix', a[1], a[2]))
            elif a and a[0] == 'rf':
                nm = ql3(a[1])
                loc = o.qh2(ctx, nm)
                stk.append(('v', loc) if loc else ('y', nm))
            else:
                stk.append(a if a else ('c', 'nil'))
        elif kk == 'dref':
            v = stk.pop() if stk else ('c', 'nil')
            a = stk.pop() if stk else ('c', 'nil')
            vals = v[1] if (v and v[0] == 'm') else [v]
            out.append(('asg', [o.qv2(ctx, a)], vals))
        elif kk == 'sloc' or kk == 'slocu':
            v = stk.pop() if stk else ('c', 'nil')
            cv = o.cval(p, arg)
            nm = ql3(o.lit(cv))
            isf = v is not None and v[0] == 'fn'
            if v and v[0] == 'v' and out and out[-1][0] == 'loc' and out[-1][1] == v[1] and out[-1][2] and out[-1][2][0] == 't':
                out.pop()
                v = out[-1][2] if False else v
                v = ('t', [])
            vn = None
            if nm not in ctx['env'][-1]['map']:
                pr = ctx['pr']
                if nm in pr and nm not in ctx['prc']:
                    if pr[nm] is None:
                        pr[nm] = o.nm(nm, isf)
                    vn = pr[nm]
                    ctx['prc'].add(nm)
            if vn is None:
                vn = o.nm(nm, isf)
            ctx['env'][-1]['map'][nm] = vn
            out.append(('loc', vn, v))
        elif kk == 'sname':
            v = stk.pop() if stk else ('c', 'nil')
            cv = o.cval(p, arg)
            nm = ql3(o.lit(cv))
            loc = o.qh2(ctx, nm)
            if loc:
                out.append(('asg', [('v', loc)], [v]))
            else:
                out.append(('asg', [('y', nm)], [v]))
        elif kk == 'close':
            pass
        elif kk == 'gname':
            cv = o.cval(p, arg)
            nm = ql3(o.lit(cv))
            loc = o.qh2(ctx, nm)
            stk.append(('v', loc) if loc else ('y', nm))
        elif kk == 'pmul':
            items = []
            for i in range(arg):
                items.append(stk.pop() if stk else ('c', 'nil'))
            items.reverse()
            stk.append(('m', items))
        elif kk == 'tosg':
            a = stk.pop() if stk else ('c', 'nil')
            stk.append(('q', a))
        elif kk == 'varg' or kk == 'vargm':
            stk.append(('m', [('sp', ('y', '...'))]))
        elif kk == 'call':
            mth, mul = k[1], k[2]
            args = stk.pop() if stk else ('c', 'nil')
            if mth:
                slf = stk.pop() if stk else ('c', 'nil')
                fn = stk.pop() if stk else ('c', 'nil')
                if fn and fn[0] == 'f' and repr(fn[1]) == repr(slf):
                    stk.append(('mc', slf, fn[2], args, mul))
                else:
                    stk.append(('cm', fn, slf, args, mul))
            else:
                fn = stk.pop() if stk else ('c', 'nil')
                stk.append(('cl', fn, args, mul))
        elif kk == 'clos':
            kid = None
            try:
                kid = p.kids[arg]
            except Exception:
                fl('prototype child unresolvable.')
            fnx = o.qs2(kid, False, ctx)
            stk.append(('fn', fnx))
        elif kk == 'epsh':
            ctx['env'].append({'map': {}})
        elif kk == 'epop':
            if len(ctx['env']) > 1:
                ctx['env'].pop()
        elif kk == 'fprep':
            md = stk.pop() if stk else ('c', 'nil')
            items = md[1] if (md and md[0] == 'm') else [md]
            stk.append(('fd', items))
        elif kk == 'asgl':
            v = stk.pop() if stk else ('c', 'nil')
            tg = []
            for i in range(arg):
                a = stk.pop() if stk else ('c', 'nil')
                tg.append(o.qv2(ctx, a))
            tg.reverse()
            if v and v[0] == 'm':
                out.append(('asg', tg, v[1]))
            else:
                out.append(('asg', tg, [v]))
        elif kk == 'unk':
            out.append(('ph', 'op %d a=%d' % (ctx['ops'][n][0], arg)))
        else:
            out.append(('ph', 'op %d a=%d' % (ctx['ops'][n][0], arg)))

    def qv2(o, ctx, a):
        if a is None:
            return ('y', '?')
        if a[0] == 'rf':
            nm = ql3(a[1])
            loc = o.qh2(ctx, nm)
            return ('v', loc) if loc else ('y', nm)
        if a[0] == 'r2':
            return ('ix', a[1], a[2])
        return a

    def qr3(o, ctx, n, lctx, stk):
        k = ctx['kinds'][n]
        kk = k[0]
        cond = stk.pop() if stk else ('c', 'true')
        if kk == 'jno':
            cond = ('u', 'not', cond)
        while cond and cond[0] == 'u' and cond[1] == 'not' and cond[2] and cond[2][0] == 'u' and cond[2][1] == 'not':
            cond = cond[2][2]
        tgt = ctx['ops'][n][1]
        fall = ctx['ops'][n][2]
        jp = ctx['pdom'][n]
        if jp is not None and jp >= ctx['n']:
            jp = None
        out = []
        base = len(stk)
        st1 = list(stk)
        st2 = list(stk)
        if jp is not None and jp != n and tgt == jp:
            t1 = []
            t2 = o.wseq(ctx, fall, {jp}, lctx, st2)
            out.append(('if', ('u', 'not', cond), t2, []))
        elif jp is not None and jp != n and fall == jp:
            t1 = o.wseq(ctx, tgt, {jp}, lctx, st1)
            t2 = []
            out.append(('if', cond, t1, []))
        elif jp is not None and jp != n:
            t1 = o.wseq(ctx, tgt, {jp}, lctx, st1)
            t2 = o.wseq(ctx, fall, {jp}, lctx, st2)
            out.append(('if', cond, t1, t2))
        else:
            t1 = o.wseq(ctx, tgt, set(), lctx, st1)
            t2 = []
            out.append(('if', cond, t1, []))
        if len(st1) == len(st2):
            i = 0
            while i < len(st1) and repr(st1[i]) == repr(st2[i]):
                i += 1
            del stk[i:]
            for j in range(i, len(st1)):
                if repr(st1[j]) == repr(st2[j]):
                    stk.append(st1[j])
                else:
                    stk.append(('phi', cond, st1[j], st2[j]))
        elif len(st1) > len(st2):
            stk[:] = st1
        elif st2:
            stk[:] = st2
        return out

    def rmap(o, ctx, qd3, estk, reg):
        rstk = {}
        for s in qd3:
            rstk[s] = list(estk)
        work = list(qd3)
        seen = set()
        while work:
            x = work.pop()
            if x in seen:
                continue
            seen.add(x)
            stx = list(rstk[x])
            o.qf1(ctx, x, stx, [])
            for y in ctx['succs'][x]:
                if y not in rstk:
                    rstk[y] = list(stx)
                if y in reg and y not in seen:
                    work.append(y)
        return rstk

    def wfor(o, ctx, n, lctx, stk):
        fd = None
        for x in stk:
            if x and x[0] == 'fd':
                fd = x
        h = ctx['lnodes'].get(n)
        L = ctx['loops'].get(h) if h is not None else None
        if L:
            L['em'] = 1
            qi3 = set(L['latch']) | set(L['exit']) | {n}
            brk = None
            for e in sorted(L['exit']):
                brk = e
                break
        else:
            qi3 = {n}
            brk = None
        bstk = list(stk)
        bstk.append(('m', [('sp', ('fdv', n))]))
        body = o.wseq(ctx, ctx['ops'][n][2], qi3, {'brk': brk, 'cont': n}, bstk)
        qp3 = []
        if body and body[0][0] == 'asg':
            qp3 = [fex(x, 0) for x in body[0][1]]
            body = body[1:]
        else:
            while body and body[0][0] == 'loc' and body[0][2] and body[0][2][0] == 'fdv':
                qp3.append(body[0][1])
                body = body[1:]
        return [('for', qp3, fd, body)]

    def qs3(o, ctx, L, lctx, stk):
        h = L['head']
        k = ctx['kinds'][h]
        n = ctx['n']
        ex = None
        for e in sorted(L['exit']):
            ex = e
            break
        brk = ex
        if k[0] == 'fiter':
            return o.wfor(ctx, h, lctx, stk)
        qd2 = None
        qe2 = None
        for t in sorted(L['latch']):
            qd2 = t
            qe2 = ctx['kinds'][t][0]
        qm1 = ('k', 'true', 'false', 'nil', 'ntab', 'bin', 'un', 'len', 'gname', 'gfield', 'gnum', 'gtab', 'pmul', 'call', 'cm', 'mc', 'dup', 'swap', 'tosg', 'ref1', 'ref2', 'deref', 'varg', 'vargm', 'clos', 'q')
        if qe2 in ('jif', 'jno'):
            reg = set()
            stk2 = [qd2]
            seen = set()
            while stk2:
                x = stk2.pop()
                if x in seen:
                    continue
                seen.add(x)
                kk = ctx['kinds'][x][0]
                if kk in ('jif', 'jno'):
                    reg.add(x)
                    for y in ctx['preds'][x]:
                        if y in L['nodes'] and y not in seen:
                            stk2.append(y)
                elif kk in qm1:
                    if x not in L['latch']:
                        reg.add(x)
                        for y in ctx['preds'][x]:
                            if y in L['nodes'] and y not in seen:
                                stk2.append(y)
            ent = [x for x in reg if x == h or any(p not in reg for p in ctx['preds'][x])]
            if not ent:
                ent = [h]
            qh1 = list(stk)
            qh3 = set(reg) | {qd2} | set(L['exit'])
            body = o.wseq(ctx, h, qh3, {'brk': brk, 'cont': ent[0] if ent[0] != h else qd2, 'loop': L}, qh1)
            rstk = o.rmap(ctx, ent, qh1, set(reg) | {qd2})
            memo = {}
            qq3 = set()
            def ffx(x):
                if x in memo:
                    return memo[x]
                if x in qq3:
                    return ('c', 'true')
                qq3.add(x)
                if x not in L['nodes']:
                    r = ('c', 'true')
                elif x in reg and ctx['kinds'][x][0] in ('jif', 'jno'):
                    kk = ctx['kinds'][x][0]
                    stx = list(rstk.get(x, stk))
                    cd2 = stx.pop() if stx else ('c', 'true')
                    if kk == 'jno':
                        cd2 = ('u', 'not', cd2)
                    r = ('o', ('a', cd2, ffx(ctx['ops'][x][1])), ('a', ('u', 'not', cd2), ffx(ctx['ops'][x][2])))
                elif x == qd2:
                    kk = ctx['kinds'][x][0]
                    stx = list(rstk.get(x, stk))
                    cd2 = stx.pop() if stx else ('c', 'true')
                    if kk == 'jif':
                        cd2 = ('u', 'not', cd2)
                    r = ('a', cd2, ffx(ctx['ops'][x][2]))
                else:
                    ys = ctx['succs'][x]
                    r = ffx(ys[0]) if ys else ('c', 'true')
                qq3.discard(x)
                memo[x] = r
                return r
            f = ffx(qd2)
            cond = o.qu1(o.simp(f, ctx))
            return [('rpt', body, cond, ex)]
        qe3 = ('pop', 'sloc', 'slocu', 'sname', 'stab', 'slist', 'asgl', 'ret', 'epsh', 'epop', 'close', 'fiter', 'unk', 'dref')
        def qw2(x):
            work = [x]
            seen = set()
            while work:
                y = work.pop()
                if y in seen:
                    continue
                seen.add(y)
                if y not in L['nodes']:
                    return True
                kk = ctx['kinds'][y][0]
                if y == qd2 or kk in qe3:
                    continue
                if kk in ('jif', 'jno'):
                    t = ctx['ops'][y]
                    if t[1] not in L['nodes'] or t[2] not in L['nodes'] or t[1] >= n or t[2] >= n:
                        return True
                for s in ctx['succs'][y]:
                    if s not in seen:
                        work.append(s)
            return False
        qy2 = set()
        rstk = {h: list(stk)}
        work = [h]
        seen = set()
        qf3 = tuple(x for x in qe3 if x != 'pop')
        while work:
            x = work.pop()
            if x in seen:
                continue
            seen.add(x)
            stx = list(rstk.get(x, stk))
            kk = ctx['kinds'][x][0]
            if x == qd2:
                qy2.add(x)
                continue
            qz1 = kk in qf3
            if kk == 'pop':
                top = stx[-1] if stx else None
                qz1 = top is not None and top[0] in ('cl', 'mc', 'cm')
            if qz1 and x != h:
                continue
            if x != h and kk in ('jif', 'jno'):
                t = ctx['ops'][x]
                oe = (t[1] not in L['nodes']) or (t[2] not in L['nodes']) or t[1] >= n or t[2] >= n
                if not oe and qd2 is not None:
                    d1 = o.dom(ctx, t[1], qd2) if t[1] < n else False
                    d2 = o.dom(ctx, t[2], qd2) if t[2] < n else False
                    if d1 != d2:
                        qk2 = t[2] if d1 else t[1]
                        if not qw2(qk2):
                            continue
                qy2.add(x)
                if stx:
                    stx.pop()
                for y in (t[1], t[2]):
                    if y < n and y in L['nodes']:
                        if y not in rstk:
                            rstk[y] = list(stx)
                        if y not in seen:
                            work.append(y)
                    elif y < n and y not in rstk:
                        rstk[y] = list(stx)
                continue
            qy2.add(x)
            o.qf1(ctx, x, stx, [])
            for y in ctx['succs'][x]:
                if y not in rstk:
                    rstk[y] = list(stx)
                if y in L['nodes'] and y not in seen:
                    work.append(y)
        if qd2 is not None:
            qy2.add(qd2)
            if qd2 not in rstk:
                rstk[qd2] = list(stk)
        memo = {}
        qq3 = set()
        def ff(x):
            if x in memo:
                return memo[x]
            if x in qq3:
                return ('c', 'true')
            qq3.add(x)
            if x not in L['nodes']:
                r = ('c', 'false')
            elif x == qd2:
                r = ('c', 'true')
            elif x in qy2:
                kk = ctx['kinds'][x][0]
                if kk in ('jif', 'jno'):
                    stx = list(rstk.get(x, stk))
                    cd = stx.pop() if stx else ('c', 'true')
                    if kk == 'jno':
                        cd = ('u', 'not', cd)
                    t1, t2 = ctx['ops'][x][1], ctx['ops'][x][2]
                    r = ('o', ('a', cd, ff(t1)), ('a', ('u', 'not', cd), ff(t2)))
                else:
                    ys = ctx['succs'][x]
                    r = ff(ys[0]) if ys else ('c', 'true')
            else:
                r = ('c', 'true')
            qq3.discard(x)
            memo[x] = r
            return r
        f = ff(h)
        cond = o.qu1(o.simp(f, ctx))
        qi1 = None
        work = [h]
        qa3 = set()
        while work and qi1 is None:
            x = work.pop(0)
            if x in qa3:
                continue
            qa3.add(x)
            for y in ctx['succs'][x]:
                if y in L['nodes'] and y not in qy2:
                    qi1 = y
                    break
                if y in qy2 and y not in qa3:
                    work.append(y)
        if qi1 is None:
            for y in ctx['succs'][h]:
                if y < n:
                    qi1 = y
                    break
        if qi1 is None:
            qi1 = h
        body = o.wseq(ctx, qi1, set(L['latch']) | set(L['exit']) | set(qy2), {'brk': brk, 'cont': h, 'loop': L}, list(rstk.get(qi1, stk)))
        return [('whl', cond, body, ex)]

    def simp(o, f, ctx):
        if f[0] == 'a':
            a = o.simp(f[1], ctx)
            b = o.simp(f[2], ctx)
            if a == ('c', 'false') or b == ('c', 'false'):
                return ('c', 'false')
            if a == ('c', 'true'):
                return b
            if b == ('c', 'true'):
                return a
            return ('a', a, b)
        if f[0] == 'o':
            a = o.simp(f[1], ctx)
            b = o.simp(f[2], ctx)
            if a == ('c', 'true') or b == ('c', 'true'):
                return ('c', 'true')
            if a == ('c', 'false'):
                return b
            if b == ('c', 'false'):
                return a
            return ('o', a, b)
        return f

    def qu1(o, f):
        if f is None:
            return ('l', 'true')
        if f[0] == 'a':
            return ('b', 'and', o.qu1(f[1]), o.qu1(f[2]))
        if f[0] == 'o':
            return ('b', 'or', o.qu1(f[1]), o.qu1(f[2]))
        if f[0] == 'c':
            return ('l', f[1])
        return f

    def dom(o, ctx, a, b):
        x = b
        for i in range(ctx['n'] + 2):
            if x == a:
                return True
            nx = ctx['idom'][x]
            if nx is None or nx == x:
                return False
            x = nx
        return False

    def qy1(o, ctx):
        pass


def qm2(idom, a, b):
    x = b
    for _ in range(100000):
        if x == a:
            return True
        nx = idom[x]
        if nx is None or nx == x:
            return False
        x = nx
    return False

def main():
    args = sys.argv[1:]
    if args:
        qo1 = args
    else:
        if os.path.exists('sample.lua'):
            qo1 = ['sample.lua']
        else:
            print('[] failed. sample.lua not found.')
            sys.exit(1)
    ok = 0
    outs = []
    qj2 = len(qo1) > 1
    for ix, f in enumerate(qo1):
        base = os.path.basename(f)
        if re.fullmatch(r'output\d*\.lua', base):
            print('[] failed. input is output file.')
            continue
        if not os.path.exists(f):
            print('[] failed. sample.lua not found.' if not qj2 else '[] failed. %s not found.' % base)
            continue
        try:
            raw = open(f, 'rb').read()
        except Exception:
            print('[] failed. unreadable.' if not qj2 else '[] failed. %s unreadable.' % base)
            continue
        if not raw.strip():
            print('[] failed. input empty.' if not qj2 else '[] failed. %s input empty.' % base)
            continue
        try:
            src = raw.decode('utf-8')
        except Exception:
            src = raw.decode('latin1')
        print('[] rd file stream.')
        try:
            txt = run(src, f)
        except F1 as e:
            msg = str(e)
            print('[] failed. %s' % (msg if not qj2 else '%s %s' % (base, msg)))
            continue
        except RecursionError:
            print('[] failed. parse error.' if not qj2 else '[] failed. %s parse error.' % base)
            continue
        except Exception as e:
            msg = str(e).lower()
            print('[] failed. %s' % (msg if not qj2 else '%s %s' % (base, msg)))
            continue
        on = 'output%d.lua' % (ix + 1) if qj2 else 'output.lua'
        if qj2:
            print('[] ok wr out. %s' % base)
        else:
            print('[] ok wr out.')
        open(on, 'w', encoding='utf-8', newline='\n').write(txt)
        outs.append(on)
        ok += 1
    for on in outs:
        try:
            if sys.platform == 'win32':
                subprocess.Popen(['cmd', '/c', 'start', '', on])
            elif sys.platform == 'darwin':
                subprocess.Popen(['open', '-a', 'Visual Studio Code', on])
            else:
                import shutil
                if shutil.which('code'):
                    subprocess.Popen(['code', on], stderr=subprocess.DEVNULL)
                elif shutil.which('xdg-open'):
                    subprocess.Popen(['xdg-open', on], stderr=subprocess.DEVNULL, stdout=subprocess.DEVNULL)
                else:
                    print('[] open skipped. no editor.')
        except Exception:
            print('[] open skipped. no editor.')
    if ok == 0:
        sys.exit(1)

if __name__ == '__main__':
    main()
