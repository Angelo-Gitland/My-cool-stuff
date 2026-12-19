import sys
import os
import re
import math
import subprocess

sys.setrecursionlimit(30000)

KW = set("and break do else elseif end false for function if in local nil not or repeat return then true until while".split())
OPS = ("...", "..", "==", "~=", "<=", ">=", "::", "//", "<<", ">>", "+", "-", "*", "/", "%", "^", "#", "<", ">", "=", "(", ")", "{", "}", "[", "]", ";", ":", ",", ".", "~", "&", "|")


class LE(Exception):
    pass


class PE(Exception):
    pass


def lb(s, i):
    n = len(s)
    if i >= n or s[i] != "[":
        return None
    j = i + 1
    k = 0
    while j < n and s[j] == "=":
        k += 1
        j += 1
    if j < n and s[j] == "[":
        return (k, j + 1)
    return None


def skl(s, i, b):
    k, p = b
    t = "]" + "=" * k + "]"
    j = s.find(t, p)
    if j < 0:
        raise PE("long bracket")
    return j + len(t)


def uq(s, i):
    q = s[i]
    i += 1
    n = len(s)
    o = []
    while i < n:
        c = s[i]
        if c == q:
            return "".join(o), i + 1
        if c == "\\":
            i += 1
            if i >= n:
                break
            e = s[i]
            if e in "0123456789":
                j = i
                while j < n and j < i + 3 and s[j].isdigit():
                    j += 1
                o.append(chr(int(s[i:j]) & 0xFF))
                i = j
                continue
            m = {"a": 7, "b": 8, "f": 12, "n": 10, "r": 13, "t": 9, "v": 11, "\\": 92, '"': 34, "'": 39, "\n": 10}
            if e == "x":
                j = i + 1
                h = ""
                while j < n and len(h) < 2 and s[j] in "0123456789abcdefABCDEF":
                    h += s[j]
                    j += 1
                o.append(chr(int(h, 16) & 0xFF))
                i = j
                continue
            o.append(chr(m.get(e, ord(e))))
            i += 1
            continue
        o.append(c)
        i += 1
    raise PE("string")


def unl(s, b):
    k, p = b
    t = "]" + "=" * k + "]"
    j = s.find(t, p)
    if j < 0:
        raise PE("long string")
    v = s[p:j]
    if v.startswith("\r\n"):
        v = v[2:]
    elif v.startswith("\n"):
        v = v[1:]
    return v, j + len(t)


def unum(s, i):
    n = len(s)
    j = i
    if s[i] == "0" and i + 1 < n and s[i + 1] in "xX":
        j = i + 2
        while j < n and s[j] in "0123456789abcdefABCDEF":
            j += 1
        return float(int(s[i + 2:j], 16)), j
    while j < n and s[j].isdigit():
        j += 1
    if j < n and s[j] == "." and not (j + 1 < n and s[j + 1] == "."):
        j += 1
        while j < n and s[j].isdigit():
            j += 1
    if j < n and s[j] in "eE":
        k = j + 1
        if k < n and s[k] in "+-":
            k += 1
        if k < n and s[k].isdigit():
            j = k
            while j < n and s[j].isdigit():
                j += 1
    t = s[i:j]
    if "." in t or "e" in t or "E" in t:
        return float(t), j
    return int(t), j


def lx(s):
    o = []
    i = 0
    n = len(s)
    while i < n:
        c = s[i]
        if c in " \t\r\n\v\f":
            i += 1
            continue
        if c == "-" and s[i:i + 2] == "--":
            i += 2
            b = lb(s, i)
            if b:
                i = skl(s, i, b)
            else:
                while i < n and s[i] != "\n":
                    i += 1
            continue
        if c == '"' or c == "'":
            v, i = uq(s, i)
            o.append(("s", v))
            continue
        if c == "[":
            b = lb(s, i)
            if b:
                v, i = unl(s, i, b)
                o.append(("s", v))
                continue
        if c.isdigit() or (c == "." and i + 1 < n and s[i + 1].isdigit()):
            v, i = unum(s, i)
            o.append(("n", v))
            continue
        if c.isalpha() or c == "_":
            j = i
            while j < n and (s[j].isalnum() or s[j] == "_"):
                j += 1
            w = s[i:j]
            i = j
            o.append(("k" if w in KW else "i", w))
            continue
        for p in OPS:
            if s.startswith(p, i):
                o.append(("o", p))
                i += len(p)
                break
        else:
            raise LE("bad char " + repr(c))
    o.append(("e", ""))
    return o


PR = {
    "or": (1, 1), "and": (2, 2),
    "<": (3, 3), ">": (3, 3), "<=": (3, 3), ">=": (3, 3), "~=": (3, 3), "==": (3, 3),
    "|": (4, 4), "~": (5, 5), "&": (6, 6),
    "..": (7, 6), "<<": (8, 8), ">>": (8, 8),
    "+": (9, 9), "-": (9, 9),
    "*": (10, 10), "/": (10, 10), "%": (10, 10), "//": (10, 10),
    "^": (14, 13),
}


class PS:
    def __init__(s, t):
        s.t = t
        s.i = 0

    def tk(s, k=0):
        return s.t[s.i + k] if s.i + k < len(s.t) else ("e", "")

    def nx(s):
        s.i += 1

    def isk(s, v):
        return s.tk()[1] == v

    def ck(s, v):
        if s.tk()[1] == v:
            s.i += 1
            return True
        return False

    def er(s, v):
        t = s.tk()
        if t[1] != v:
            raise PE("want " + v + " got " + repr(t[1]))
        s.i += 1

    def nm(s):
        t = s.tk()
        if t[0] != "i":
            raise PE("want name got " + repr(t[1]))
        s.i += 1
        return t[1]

    def ch(s):
        o = []
        while True:
            t = s.tk()
            if t[0] == "e" or t[1] in ("end", "else", "elseif", "until"):
                break
            o.append(s.st())
        return o

    def st(s):
        t = s.tk()
        v = t[1]
        if v == ";":
            s.nx()
            return ("nil",)
        if v == "if":
            s.nx()
            cs = []
            c = s.ex()
            s.er("then")
            cs.append((c, s.ch()))
            while s.isk("elseif"):
                s.nx()
                c = s.ex()
                s.er("then")
                cs.append((c, s.ch()))
            e = None
            if s.ck("else"):
                e = s.ch()
            s.er("end")
            return ("if", cs, e)
        if v == "while":
            s.nx()
            c = s.ex()
            s.er("do")
            b = s.ch()
            s.er("end")
            return ("wh", c, b)
        if v == "repeat":
            s.nx()
            b = s.ch()
            s.er("until")
            c = s.ex()
            return ("rep", b, c)
        if v == "do":
            s.nx()
            b = s.ch()
            s.er("end")
            return ("do", b)
        if v == "for":
            s.nx()
            n1 = s.nm()
            if s.ck("="):
                e1 = s.ex()
                s.er(",")
                e2 = s.ex()
                e3 = None
                if s.ck(","):
                    e3 = s.ex()
                s.er("do")
                b = s.ch()
                s.er("end")
                return ("num", n1, e1, e2, e3, b)
            ns = [n1]
            while s.ck(","):
                ns.append(s.nm())
            s.er("in")
            es = s.el()
            s.er("do")
            b = s.ch()
            s.er("end")
            return ("gen", ns, es, b)
        if v == "function":
            s.nx()
            ps = [s.nm()]
            while s.ck("."):
                ps.append(s.nm())
            me = False
            if s.ck(":"):
                ps.append(s.nm())
                me = True
            f = s.fb(me)
            return ("fn", ps, me, f)
        if v == "local":
            s.nx()
            if s.ck("function"):
                n = s.nm()
                return ("lf", n, s.fb(False))
            ns = [s.nm()]
            while s.ck(","):
                ns.append(s.nm())
            es = []
            if s.ck("="):
                es = s.el()
            return ("loc", ns, es)
        if v == "return":
            s.nx()
            es = []
            if not (s.tk()[0] == "e" or s.tk()[1] in ("end", "else", "elseif", "until", ";")):
                es = s.el()
            s.ck(";")
            return ("ret", es)
        if v == "break":
            s.nx()
            return ("brk",)
        x = s.sf()
        if s.isk("=") or s.isk(","):
            ts = [x]
            while s.ck(","):
                ts.append(s.sf())
            s.er("=")
            es = s.el()
            return ("asg", ts, es)
        if x[0] not in ("call", "meth"):
            raise PE("stray expr")
        return ("cst", x)

    def fb(s, me):
        s.er("(")
        pn = []
        va = False
        if not s.isk(")"):
            if s.ck("..."):
                va = True
            else:
                pn.append(s.nm())
                while s.ck(","):
                    if s.ck("..."):
                        va = True
                        break
                    pn.append(s.nm())
        s.er(")")
        b = s.ch()
        s.er("end")
        return ("fnc", pn, va, b, me)

    def el(s):
        o = [s.ex()]
        while s.ck(","):
            o.append(s.ex())
        return o

    def ex(s, lim=0):
        t = s.tk()
        if (t[0] == "o" and t[1] in ("#", "-")) or (t[0] == "k" and t[1] == "not"):
            s.nx()
            a = s.ex(11)
            x = ("un", t[1], a)
        else:
            x = s.sm()
        while True:
            t = s.tk()
            o = t[1]
            if t[0] == "k" and o not in ("and", "or"):
                break
            if t[0] != "o" and t[0] != "k":
                break
            if o not in PR:
                break
            l, r = PR[o]
            if l <= lim:
                break
            s.nx()
            y = s.ex(r)
            x = ("bin", o, x, y)
        return x

    def sm(s):
        t = s.tk()
        if t[0] == "n":
            s.nx()
            return ("num", t[1])
        if t[0] == "s":
            s.nx()
            return ("str", t[1])
        if t[1] == "nil":
            s.nx()
            return ("nil",)
        if t[1] == "true":
            s.nx()
            return ("true",)
        if t[1] == "false":
            s.nx()
            return ("false",)
        if t[1] == "...":
            s.nx()
            return ("va",)
        if t[1] == "{":
            return s.tb()
        if t[1] == "function":
            s.nx()
            return ("fne", s.fb(False))
        if t[0] == "i":
            s.nx()
            x = ("var", t[1])
        elif t[1] == "(":
            s.nx()
            x = ("par", s.ex())
            s.er(")")
        else:
            raise PE("bad expr " + repr(t[1]))
        return s.sf2(x)

    def sf(s):
        return s.sm()

    def sf2(s, x):
        while True:
            t = s.tk()
            if t[1] == ".":
                s.nx()
                x = ("idx", x, ("str", s.nm()))
            elif t[1] == "[":
                s.nx()
                k = s.ex()
                s.er("]")
                x = ("idx", x, k)
            elif t[1] == ":":
                s.nx()
                n = s.nm()
                x = ("meth", x, n, s.ag())
            elif t[1] == "(" or t[1] == "{" or t[0] == "s":
                x = ("call", x, s.ag())
            else:
                return x

    def ag(s):
        t = s.tk()
        if t[0] == "s":
            s.nx()
            return [("str", t[1])]
        if t[1] == "{":
            return [s.tb()]
        s.er("(")
        if s.ck(")"):
            return []
        e = s.el()
        s.er(")")
        return e

    def tb(s):
        s.er("{")
        fs = []
        while not s.isk("}"):
            if s.isk("["):
                s.nx()
                k = s.ex()
                s.er("]")
                s.er("=")
                fs.append(("kv", k, s.ex()))
            elif s.tk()[0] == "i" and s.tk(1)[1] == "=":
                n = s.nm()
                s.nx()
                fs.append(("kv", ("str", n), s.ex()))
            else:
                fs.append(("v", s.ex()))
            if not (s.ck(",") or s.ck(";")):
                break
        s.er("}")
        return ("tbl", fs)


def ps(src):
    return PS(lx(src)).ch()


class TB:
    __slots__ = ("d", "mt", "n", "w", "g")

    def __init__(s, d=None, mt=None):
        s.d = {} if d is None else d
        s.mt = mt
        s.n = None
        s.w = None
        s.g = None


class EV:
    __slots__ = ("v", "p")

    def __init__(s, p=None, v=None):
        s.p = p
        s.v = {} if v is None else v

    def fd(s, n):
        e = s
        while e is not None:
            if n in e.v:
                return e
            e = e.p
        return None


class FN:
    __slots__ = ("p", "va", "b", "e")

    def __init__(s, p, va, b, e):
        s.p = p
        s.va = va
        s.b = b
        s.e = e


class BF:
    __slots__ = ("f",)

    def __init__(s, f):
        s.f = f


class IT:
    __slots__ = ("l",)

    def __init__(s, l):
        s.l = l


def ty(v):
    if v is None:
        return "nil"
    if v is True or v is False:
        return "boolean"
    if isinstance(v, (int, float)):
        return "number"
    if isinstance(v, str):
        return "string"
    if isinstance(v, TB):
        return "table"
    if isinstance(v, (FN, BF)) or callable(v):
        return "function"
    return "userdata"


def nn(v):
    return v is not None and v is not False


def ts2(v):
    if v is UN or isinstance(v, (FN, BF)):
        raise LE("tostring unknown")
    return ts(v)


def ts(v):
    if v is None:
        return "nil"
    if v is True:
        return "true"
    if v is False:
        return "false"
    if isinstance(v, str):
        return v
    if isinstance(v, int):
        return str(v)
    if isinstance(v, float):
        if v == int(v) and abs(v) < 1e16:
            return str(int(v))
        return repr(v)
    if isinstance(v, TB):
        return "table: 0x%08x" % (id(v) & 0xFFFFFFFF)
    return "function: 0x%08x" % (id(v) & 0xFFFFFFFF)


def tn(v):
    if isinstance(v, (int, float)):
        return v
    if isinstance(v, str):
        t = v.strip()
        try:
            if t[:2].lower() == "0x" or t[:3].lower() in ("-0x", "+0x"):
                return float(int(t, 16))
            return int(t)
        except Exception:
            try:
                return float(t)
            except Exception:
                return None
    return None


def tb2(v, b=None):
    if b is None:
        return tn(v)
    if not isinstance(v, str) or not isinstance(b, (int, float)):
        return None
    b = int(b)
    if b < 2 or b > 36:
        return None
    t = v.strip().lower()
    if not t:
        return None
    n = 0
    for c in t:
        if c in "0123456789":
            d = ord(c) - 48
        elif "a" <= c <= "z":
            d = ord(c) - 87
        else:
            return None
        if d >= b:
            return None
        n = n * b + d
    return n


def nm(v):
    if isinstance(v, (int, float)):
        return v
    if isinstance(v, str):
        x = tn(v)
        if x is None:
            raise LE("arith on string")
        return x
    raise LE("arith on " + ty(v))


def lmod(a, b):
    if b == 0:
        raise LE("mod zero")
    r = math.fmod(a, b)
    if r != 0 and (r < 0) != (b < 0):
        r += b
    return r


def ldiv(a, b):
    if b == 0:
        raise LE("div zero")
    return a / b


def ieq(a, b):
    if isinstance(a, (int, float)) and isinstance(b, (int, float)):
        return a == b
    if isinstance(a, str) and isinstance(b, str):
        return a == b
    if a is None and b is None:
        return True
    if (a is True or a is False) and (b is True or b is False):
        return a == b
    return a is b


def ilt(a, b):
    if isinstance(a, (int, float)) and isinstance(b, (int, float)):
        return a < b
    if isinstance(a, str) and isinstance(b, str):
        return a < b
    raise LE("compare")


def b32(v):
    if isinstance(v, float):
        v = int(v)
    return int(v) & 0xFFFFFFFF


class IV:
    def __init__(s, opt=None):
        s.o = opt or {}
        s.va = []
        s.g = TB()
        s.out = []
        s.lds = []
        s.cap = None
        s.ph = None
        s.ef = []
        s.lf = []
        s.ldf = []
        s.bp = set()
        s.st = 0
        s.lim = 4000000
        s.std()

    def cnt(s, n=1):
        s.st += n
        if s.st > s.lim:
            raise LE("step limit")

    def bpk(s):
        s.bp = set()
        for k in ("string", "table", "math", "bit32", "bit", "utf8", "coroutine"):
            q = s.g.d.get(k)
            if isinstance(q, TB):
                for w in q.d.values():
                    if isinstance(w, BF):
                        s.bp.add(w)
        for k, w in s.g.d.items():
            if isinstance(w, BF) and k not in ("print", "warn", "loadstring", "load", "HttpGet", "tick", "wait", "spawn", "delay", "error", "os"):
                s.bp.add(w)

    def gv(s, n):
        return s.g.d.get(n)

    def get(s, t, k):
        if t is UN:
            raise LE("index unknown")
        if isinstance(t, TB):
            d = t.d
            if t.g is not None:
                return t.g(k)
            try:
                if k in d:
                    return d[k]
            except TypeError:
                pass
            m = t.mt
            if m is not None:
                x = m.d.get("__index")
                if x is not None:
                    if isinstance(x, TB):
                        return s.get(x, k)
                    r = s.cal(x, [t, k])
                    return r[0] if r else None
            return None
        if isinstance(t, str):
            return s.get(s.sstr, k)
        raise LE("index " + ty(t))

    def set(s, t, k, v):
        if isinstance(t, TB):
            if k is None:
                raise LE("nil key")
            if t.w is not None:
                t.w(k, v)
                return
            m = t.mt
            if m is not None:
                x = m.d.get("__newindex")
                if x is not None and k not in t.d:
                    if isinstance(x, TB):
                        s.set(x, k, v)
                    else:
                        s.cal(x, [t, k, v])
                    return
            t.d[k] = v
            if v is not None and type(k) is int and k >= 1:
                if t.n is None or k > t.n:
                    t.n = k
            return
        raise LE("setindex " + ty(t))

    def ln(s, t):
        if t is UN:
            raise LE("length unknown")
        if isinstance(t, str):
            return len(t)
        if isinstance(t, TB):
            n = t.n
            if n is None:
                n = 0
                for k, v in t.d.items():
                    if v is not None and type(k) is int and k > n:
                        n = k
                t.n = n
            return n
        raise LE("len")

    def cal(s, f, a):
        s.cnt()
        if s.ph is not None:
            s.ph(a)
        if isinstance(f, BF):
            r = f.f(a)
            return r if isinstance(r, list) else [r]
        if isinstance(f, FN):
            e = EV(f.e)
            for i, pn in enumerate(f.p):
                e.v[pn] = a[i] if i < len(a) else None
            ov = s.va
            s.va = a[len(f.p):] if f.va else []
            r = s.blk(f.b, e)
            s.va = ov
            if r and r[0] == "ret":
                return r[1]
            return []
        if callable(f):
            return f(a)
        raise LE("call " + ty(f))

    def c1(s, f, a):
        r = s.cal(f, a)
        return r[0] if r else None

    def exl(s, es, e):
        o = []
        n = len(es)
        for i, x in enumerate(es):
            if i == n - 1:
                o.extend(s.exm(x, e))
            else:
                o.append(s.ex(x, e))
        return o

    def exm(s, x, e):
        t = x[0]
        if t == "call" or t == "meth":
            if t == "meth":
                o = s.ex(x[1], e)
                a0 = x[3]
            else:
                o = None
                a0 = x[2]
            try:
                a = s.exl(a0, e)
            except LE:
                u = s.pfx(a0)
                if u is None:
                    raise
                s.uc(u)
                h = s.hg([u])
                if h is None:
                    raise
                return [h]
            try:
                f = s.ex(x[1], e) if t == "call" else s.get(o, x[2])
                r = s.cal(f, a if t == "call" else [o] + a)
            except LE:
                h = s.hg(a)
                if h is None:
                    u = s.pfx(a0)
                    if u is not None:
                        s.uc(u)
                        h = s.hg([u])
                if h is None:
                    raise
                return [h]
            s.uc(r)
            return r
        if t == "va":
            return list(s.va)
        return [s.ex(x, e)]

    def p1(s, x):
        if not isinstance(x, tuple):
            return None
        if x[0] == "str":
            return x[1]
        if x[0] == "par":
            return s.p1(x[1])
        if x[0] == "bin" and x[1] == "..":
            l = s.p1(x[2])
            if l is None:
                return None
            return l + (s.p1(x[3]) or "")
        if x[0] == "call" and x[1][0] == "idx" and x[1][1][0] == "var" and x[1][2] == ("str", "char"):
            o = []
            for a in x[2]:
                if a[0] != "num" or not isinstance(a[1], int):
                    return None
                o.append(chr(a[1] % 256))
            return "".join(o)
        return None

    def pfx(s, xs):
        for x in xs:
            u = s.p1(x)
            if u and "://" in u and len(u) < 2048:
                return u
        return None

    def uc(s, r):
        if isinstance(r, str) and 12 < len(r) < 4096 and "://" in r and " " not in r and "\n" not in r:
            s.ur.add(r)

    def hg(s, a):
        if s.ht is None or len(a) != 1:
            return None
        u = a[0]
        if not isinstance(u, str) or "://" not in u or " " in u or len(u) > 2048:
            return None
        return s.ht(u)

    def ex(s, x, e):
        t = x[0]
        if t == "num" or t == "str":
            return x[1]
        if t == "nil":
            return None
        if t == "true":
            return True
        if t == "false":
            return False
        if t == "var":
            q = e.fd(x[1])
            if q is not None:
                return q.v[x[1]]
            return s.gv(x[1])
        if t == "va":
            return s.va[0] if s.va else UN
        if t == "par":
            return s.ex(x[1], e)
        if t == "idx":
            return s.get(s.ex(x[1], e), s.ex(x[2], e))
        if t == "call":
            r = s.exm(x, e)
            return r[0] if r else None
        if t == "meth":
            r = s.exm(x, e)
            return r[0] if r else None
        if t == "tbl":
            return s.tb(x[1], e)
        if t == "fne":
            f = x[1]
            return FN(f[1], f[2], f[3], e)
        if t == "bin":
            r = s.bi(x[1], x[2], x[3], e)
            if x[1] == "..":
                s.uc(r)
            return r
        if t == "un":
            o = x[1]
            v = s.ex(x[2], e)
            if o == "not":
                return not nn(v)
            if o == "-":
                return -nm(v)
            if o == "#":
                return s.ln(v)
            raise LE("un " + o)
        raise LE("ex " + t)

    def tb(s, fs, e):
        t = TB()
        n = 0
        for k in range(len(fs)):
            f = fs[k]
            if f[0] == "kv":
                s.set(t, s.ex(f[1], e), s.ex(f[2], e))
            else:
                if k == len(fs) - 1:
                    for v in s.exm(f[1], e):
                        n += 1
                        t.d[n] = v
                else:
                    n += 1
                    t.d[n] = s.ex(f[1], e)
        return t

    def uz(s, *a):
        for x in a:
            if x is UN:
                raise LE("unknown operand")

    def bi(s, o, a, b, e):
        if o == "and":
            x = s.ex(a, e)
            if not nn(x):
                return x
            return s.ex(b, e)
        if o == "or":
            x = s.ex(a, e)
            if nn(x):
                return x
            return s.ex(b, e)
        x = s.ex(a, e)
        y = s.ex(b, e)
        s.uz(x, y)
        if o == "..":
            return s.cat(x, y)
        if o == "==":
            return ieq(x, y)
        if o == "~=":
            return not ieq(x, y)
        if o == "<":
            return ilt(x, y)
        if o == ">":
            return ilt(y, x)
        if o == "<=":
            return not ilt(y, x)
        if o == ">=":
            return not ilt(x, y)
        return s.ar(o, x, y)

    def cat(s, x, y):
        if isinstance(x, (int, float)) or isinstance(y, (int, float)):
            return ts(x) + ts(y)
        if isinstance(x, str) and isinstance(y, str):
            return x + y
        return ts(x) + ts(y)

    def ar(s, o, x, y):
        if o == "&":
            return b32(x) & b32(y)
        if o == "|":
            return b32(x) | b32(y)
        if o == "~":
            return b32(x) ^ b32(y)
        if o == "<<":
            return b32(b32(x) << (int(y) & 31))
        if o == ">>":
            return b32(b32(x) >> (int(y) & 31))
        a = nm(x)
        b = nm(y)
        if o == "+":
            return a + b
        if o == "-":
            return a - b
        if o == "*":
            return a * b
        if o == "/":
            return ldiv(a, b)
        if o == "//":
            return math.floor(a / b)
        if o == "%":
            return lmod(a, b)
        if o == "^":
            return float(a) ** float(b)
        raise LE("op " + o)

    def rl(s, b, e):
        o = []
        for st in b:
            r = s.rs(st, e)
            if r is not None:
                o.append(r)
        return o

    def blk(s, b, e):
        for st in b:
            r = s.sg(st, e)
            if r is not None:
                return r
        return None

    def sg(s, st, e):
        s.cnt()
        t = st[0]
        if t == "loc":
            vals = s.exl(st[2], e) if st[2] else []
            for i, n in enumerate(st[1]):
                e.v[n] = vals[i] if i < len(vals) else None
            return None
        if t == "asg":
            vs = s.exl(st[2], e)
            ts_ = []
            for x in st[1]:
                if x[0] == "var":
                    ts_.append(x[1])
                else:
                    ts_.append((s.ex(x[1], e), s.ex(x[2], e)))
            for i, q in enumerate(ts_):
                v = vs[i] if i < len(vs) else None
                if isinstance(q, str):
                    d = e.fd(q)
                    if d is not None:
                        d.v[q] = v
                    else:
                        s.g.d[q] = v
                else:
                    s.set(q[0], q[1], v)
            return None
        if t == "cst":
            s.exm(st[1], e)
            return None
        if t == "if":
            for c, b in st[1]:
                if nn(s.ex(c, e)):
                    return s.blk(b, EV(e))
            if st[2] is not None:
                return s.blk(st[2], EV(e))
            return None
        if t == "wh":
            while nn(s.ex(st[1], e)):
                s.cnt()
                r = s.blk(st[2], EV(e))
                if r is not None:
                    if r[0] == "brk":
                        break
                    return r
            return None
        if t == "rep":
            while True:
                s.cnt()
                r = s.blk(st[1], EV(e))
                if r is not None:
                    if r[0] == "brk":
                        break
                    return r
                if nn(s.ex(st[2], e)):
                    break
            return None
        if t == "num":
            a = nm(s.ex(st[2], e))
            b = nm(s.ex(st[3], e))
            c = nm(s.ex(st[4], e)) if st[4] is not None else 1
            if c == 0:
                raise LE("step zero")
            i = a
            ne = EV(e)
            while (c > 0 and i <= b) or (c < 0 and i >= b):
                s.cnt()
                ne.v[st[1]] = i
                r = s.blk(st[5], ne)
                if r is not None:
                    if r[0] == "brk":
                        break
                    return r
                i += c
            return None
        if t == "gen":
            it = s.ex(st[2][0], e)
            if len(st[2]) > 1:
                a2 = s.ex(st[2][1], e)
            else:
                a2 = None
            if len(st[2]) > 2:
                a3 = s.ex(st[2][2], e)
            else:
                a3 = None
            seq = []
            if isinstance(it, IT):
                seq = it.l
            else:
                ctl = a3
                while True:
                    s.cnt()
                    r = s.cal(it, [a2, ctl])
                    if not r or r[0] is None:
                        break
                    ctl = r[0]
                    seq.append(tuple(r))
            ne = EV(e)
            for vals in seq:
                for i, n in enumerate(st[1]):
                    ne.v[n] = vals[i] if i < len(vals) else None
                r = s.blk(st[3], ne)
                if r is not None:
                    if r[0] == "brk":
                        break
                    return r
            return None
        if t == "do":
            return s.blk(st[1], EV(e))
        if t == "ret":
            return ("ret", s.exl(st[1], e))
        if t == "brk":
            return ("brk",)
        if t == "fn":
            f = FN(st[3][1], st[3][2], st[3][3], e)
            if len(st[1]) == 1:
                d = e.fd(st[1][0])
                if d is not None:
                    d.v[st[1][0]] = f
                else:
                    s.g.d[st[1][0]] = f
            else:
                o = s.ex(("var", st[1][0]), e)
                for n in st[1][1:-1]:
                    o = s.get(o, n)
                s.set(o, st[1][-1], f)
            return None
        if t == "lf":
            e.v[st[1]] = None
            e.v[st[1]] = FN(st[2][1], st[2][2], st[2][3], e)
            return None
        if t == "nil":
            return None
        raise LE("st " + t)

    def bf(s, n, f):
        s.g.d[n] = BF(f)

    def std(s):
        g = s.g.d
        st = TB()
        s.sstr = st
        for k in ("table", "math", "bit32", "utf8", "coroutine"):
            q = s.g.d.get(k)
            if isinstance(q, TB):
                for w in q.d.values():
                    if isinstance(w, BF):
                        s.bp.add(w)
        for k, w in s.g.d.items():
            if isinstance(w, BF) and k not in ("print", "warn", "loadstring", "load", "HttpGet", "tick", "wait", "spawn", "delay", "error", "os"):
                s.bp.add(w)

        def cb1(a):
            x = a[0] if a else None
            if not isinstance(x, str):
                raise LE("byte arg")
            i = int(nm(a[1])) if len(a) > 1 and a[1] is not None else 1
            j = int(nm(a[2])) if len(a) > 2 and a[2] is not None else i
            n = len(x)
            if i < 0:
                i = n + i + 1
            if j < 0:
                j = n + j + 1
            i = max(i, 1)
            j = min(j, n)
            return [ord(c) for c in x[i - 1:j]] if i <= j else []

        def cb2(a):
            return ["".join(chr(int(nm(v)) & 0xFF) for v in a if v is not None)]

        def csub(a):
            x = ts(a[0])
            n = len(x)
            i = int(nm(a[1]))
            j = int(nm(a[2])) if len(a) > 2 and a[2] is not None else -1
            if i < 0:
                i = n + i + 1
            if j < 0:
                j = n + j + 1
            i = max(i, 1)
            j = min(j, n)
            return [x[i - 1:j] if i <= j else ""]

        def crep(a):
            x = ts(a[0])
            k = int(nm(a[1]))
            sp = ts(a[2]) if len(a) > 2 and a[2] is not None else ""
            return [sp.join([x] * k) if k > 0 else ""]

        def cfmt(a):
            f = ts(a[0])
            o = []
            k = 1
            i = 0
            while i < len(f):
                c = f[i]
                if c == "%" and i + 1 < len(f):
                    d = f[i + 1]
                    i += 2
                    if d == "%":
                        o.append("%")
                        continue
                    if d == "q":
                        v = a[k] if k < len(a) else None
                        k += 1
                        o.append('"' + ts(v).replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n") + '"')
                        continue
                    while i < len(f) and f[i] in "0123456789.-+ #":
                        i += 1
                    if i < len(f):
                        d = f[i]
                        i += 1
                    v = a[k] if k < len(a) else None
                    k += 1
                    if d in "di":
                        o.append(str(int(nm(v))))
                    elif d in "xX":
                        o.append(("%x" % int(nm(v))).upper() if d == "X" else "%x" % int(nm(v)))
                    elif d == "s":
                        o.append(ts(v))
                    elif d == "c":
                        o.append(chr(int(nm(v)) & 0xFF))
                    elif d in "feEgG":
                        o.append(("%" + d) % float(nm(v)))
                    else:
                        o.append(ts(v))
                    continue
                o.append(c)
                i += 1
            return ["".join(o)]

        def pat(p):
            o = []
            i = 0
            mm = {"d": "[0-9]", "a": "[A-Za-z]", "w": "[0-9A-Za-z_]", "s": "[ \\t\\r\\n\\v\\f]", "l": "[a-z]", "u": "[A-Z]", "x": "[0-9A-Fa-f]", "p": "[-!-/:-@\\[\\]`{-~]", "c": "[\\x00-\\x1f\\x7f]"}
            while i < len(p):
                c = p[i]
                if c == "%" and i + 1 < len(p):
                    d = p[i + 1]
                    i += 2
                    if d in mm:
                        o.append(mm[d])
                    elif d == "D":
                        o.append("[^0-9]")
                    elif d == "A":
                        o.append("[^A-Za-z]")
                    elif d == "W":
                        o.append("[^0-9A-Za-z_]")
                    elif d == "S":
                        o.append("[^ \\t\\r\\n\\v\\f]")
                    elif d.isdigit():
                        o.append("\\" + d)
                    else:
                        o.append(rsc(d))
                    continue
                if c == "[":
                    j2 = i + 1
                    if j2 < len(p) and p[j2] == "^":
                        j2 += 1
                    if j2 < len(p) and p[j2] == "]":
                        j2 += 1
                    while j2 < len(p) and p[j2] != "]":
                        j2 += 1
                    o.append(p[i:j2 + 1].replace("\\", "\\\\"))
                    i = j2 + 1
                    continue
                if c == "-":
                    o.append("*?")
                    i += 1
                    continue
                if c in "^$()*+?.":
                    o.append(c)
                    i += 1
                    continue
                o.append(rsc(c))
                i += 1
            return "".join(o)

        def rsc(c):
            return "\\" + c if c in ".^$*+?()[]{}|\\-" else c

        def cfn(a):
            x = ts(a[0])
            p = ts(a[1])
            init = int(nm(a[2])) if len(a) > 2 and a[2] is not None else 1
            pln = nn(a[3]) if len(a) > 3 else False
            if init < 0:
                init = len(x) + init + 1
            init = max(init, 1)
            h = x[init - 1:]
            if pln or not any(c in p for c in "^$*+?.([%-"):
                k = h.find(p)
                if k < 0:
                    return [None]
                return [init + k, init + k + len(p) - 1]
            import re as _re
            m = _re.search(pat(p), h)
            if not m:
                return [None]
            return [init + m.start(), init + m.end() - 1]

        def cgm(a):
            import re as _re
            x = ts(a[0])
            p = ts(a[1])
            return [IT([(m.group(0),) for m in _re.finditer(pat(p), x)])]

        def cmt(a):
            import re as _re
            x = ts(a[0])
            p = ts(a[1])
            init = int(nm(a[2])) if len(a) > 2 and a[2] is not None else 1
            m = _re.search(pat(p), x[max(init - 1, 0):])
            if not m:
                return [None]
            if m.groups():
                return list(m.groups())
            return [m.group(0)]

        def cgs(a):
            import re as _re
            x = ts(a[0])
            p = ts(a[1])
            r = a[2] if len(a) > 2 else ""
            cnt = 0
            o = []
            last = 0
            for m in _re.finditer(pat(p), x):
                o.append(x[last:m.start()])
                if isinstance(r, str):
                    o.append(r)
                elif isinstance(r, TB):
                    o.append(ts(s.get(r, m.group(0))))
                else:
                    o.append(ts(s.c1(r, [m.group(0)])))
                last = m.end()
                cnt += 1
            o.append(x[last:])
            return ["".join(o), cnt]

        for k, f in [("byte", cb1), ("char", cb2), ("sub", csub), ("rep", crep), ("format", cfmt), ("find", cfn), ("gmatch", cgm), ("match", cmt), ("gsub", cgs)]:
            st.d[k] = BF(f)
        st.d["len"] = BF(lambda a: [len(ts(a[0]))])
        st.d["upper"] = BF(lambda a: [ts(a[0]).upper()])
        st.d["lower"] = BF(lambda a: [ts(a[0]).lower()])
        st.d["reverse"] = BF(lambda a: [ts(a[0])[::-1]])
        g["string"] = st

        tb = TB()

        def tcat(a):
            t = a[0]
            sep = ts(a[1]) if len(a) > 1 and a[1] is not None else ""
            i = int(nm(a[2])) if len(a) > 2 and a[2] is not None else 1
            j = int(nm(a[3])) if len(a) > 3 and a[3] is not None else s.ln(t)
            o = []
            for k in range(i, j + 1):
                v = s.get(t, k)
                if not isinstance(v, str) and not isinstance(v, (int, float)):
                    raise LE("concat " + ty(v))
                o.append(ts(v))
            return [sep.join(o)]

        def tins(a):
            t = a[0]
            if len(a) == 2:
                s.set(t, s.ln(t) + 1, a[1])
            else:
                p = int(nm(a[1]))
                n = s.ln(t)
                if p < 1 or p > n + 1:
                    raise LE("pos")
                for k in range(n, p - 1, -1):
                    s.set(t, k + 1, s.get(t, k))
                s.set(t, p, a[2])

        def trem(a):
            t = a[0]
            n = s.ln(t)
            p = int(nm(a[1])) if len(a) > 1 and a[1] is not None else n
            if n == 0:
                return [None]
            v = s.get(t, p)
            for k in range(p, n):
                s.set(t, k, s.get(t, k + 1))
            s.set(t, n, None)
            t.d.pop(n, None)
            t.n = None
            return [v]

        tb.d["concat"] = BF(tcat)
        tb.d["insert"] = BF(tins)
        tb.d["remove"] = BF(trem)
        tb.d["pack"] = BF(lambda a: [s.pk(a)])
        tb.d["unpack"] = BF(lambda a: s.up(a))
        tb.d["create"] = BF(lambda a: [s.cr(int(nm(a[0])), a[1] if len(a) > 1 else None)])

        def tsrt(a):
            t = a[0]
            n = s.ln(t)
            vs = [s.get(t, k) for k in range(1, n + 1)]
            cmpf = a[1] if len(a) > 1 else None
            if cmpf is None:
                vs.sort(key=lambda z: (ty(z), z if isinstance(z, (int, float, str)) else 0))
            else:
                import functools
                vs.sort(key=functools.cmp_to_key(lambda x, y: -1 if nn(s.c1(cmpf, [x, y])) else 1))
            for k, v in enumerate(vs):
                s.set(t, k + 1, v)

        tb.d["sort"] = BF(tsrt)
        tb.d["maxn"] = BF(lambda a: [max([k for k in a[0].d if isinstance(k, (int, float))] or [0])])
        tb.d["getn"] = BF(lambda a: [s.ln(a[0])])
        g["table"] = tb

        mt = TB()

        def cfl(a):
            v = nm(a[0])
            return [float(math.floor(v)) if math.floor(v) != v else int(v)]

        for k, f in [("floor", cfl), ("ceil", lambda a: [int(math.ceil(nm(a[0])))]), ("abs", lambda a: [abs(nm(a[0]))]),
                     ("sqrt", lambda a: [math.sqrt(nm(a[0]))]), ("max", lambda a: [max(nm(v) for v in a)]),
                     ("min", lambda a: [min(nm(v) for v in a)]), ("fmod", lambda a: [math.fmod(nm(a[0]), nm(a[1]))]),
                     ("pow", lambda a: [float(nm(a[0])) ** float(nm(a[1]))]), ("exp", lambda a: [math.exp(nm(a[0]))]),
                     ("log", lambda a: [math.log(nm(a[0]))]), ("random", lambda a: [0]), ("randomseed", lambda a: []),
                     ("modf", lambda a: [math.floor(nm(a[0])), nm(a[0]) - math.floor(nm(a[0]))])]:
            mt.d[k] = BF(f)
        mt.d["huge"] = float("inf")
        mt.d["pi"] = math.pi
        g["math"] = mt

        bt = TB()
        bt.d["band"] = BF(lambda a: [b32(s.fold(a, lambda x, y: x & y))])
        bt.d["bor"] = BF(lambda a: [b32(s.fold(a, lambda x, y: x | y))])
        bt.d["bxor"] = BF(lambda a: [b32(s.fold(a, lambda x, y: x ^ y))])
        bt.d["bnot"] = BF(lambda a: [b32(~b32(a[0]))])
        bt.d["lshift"] = BF(lambda a: [b32(b32(a[0]) << (int(nm(a[1])) & 31))])
        bt.d["rshift"] = BF(lambda a: [b32(b32(a[0]) >> (int(nm(a[1])) & 31))])
        bt.d["arshift"] = BF(lambda a: [b32(s.ar32(a[0], int(nm(a[1]))))])
        bt.d["lrotate"] = BF(lambda a: [b32(s.rot(a[0], int(nm(a[1])), True))])
        bt.d["rrotate"] = BF(lambda a: [b32(s.rot(a[0], int(nm(a[1])), False))])
        bt.d["btest"] = BF(lambda a: [1 == 1 if s.fold(a, lambda x, y: x & y) != 0 else False])
        bt.d["extract"] = BF(lambda a: [s.ext(a)])
        bt.d["replace"] = BF(lambda a: [s.rep(a)])
        g["bit32"] = bt
        g["bit"] = bt

        ot = TB()
        ot.d["clock"] = BF(lambda a: [float(s.st) / 1000000.0])
        ot.d["time"] = BF(lambda a: [1700000000])
        ot.d["date"] = BF(lambda a: ["20240101000000"])
        ot.d["getenv"] = BF(lambda a: [None])
        g["os"] = ot
        def prt(a):
            s.out.append(" ".join(ts(v) for v in a))
            s.ef.append(("print", list(a)))

        g["print"] = BF(prt)
        g["warn"] = BF(lambda a: None)
        g["type"] = BF(lambda a: [ty(a[0])])
        g["typeof"] = BF(lambda a: [ty(a[0])])
        g["tostring"] = BF(lambda a: [ts2(a[0])])
        g["tonumber"] = BF(lambda a: [tb2(a[0], a[1] if len(a) > 1 else None)])
        g["ipairs"] = BF(lambda a: [IT([(k, s.get(a[0], k)) for k in range(1, s.ln(a[0]) + 1)])])
        g["pairs"] = BF(lambda a: [s.pai(a[0])])
        g["next"] = BF(lambda a: [s.nxt(a[0], a[1] if len(a) > 1 else None)])
        g["select"] = BF(lambda a: s.sel(a))
        g["rawget"] = BF(lambda a: [a[0].d.get(a[1]) if isinstance(a[0], TB) else None])
        g["rawset"] = BF(lambda a: [s.raw(a)])
        g["rawequal"] = BF(lambda a: [ieq(a[0], a[1])])
        g["setmetatable"] = BF(lambda a: [s.smt(a)])
        g["getmetatable"] = BF(lambda a: [s.gmt(a)])
        g["pcall"] = BF(lambda a: s.pc(a))
        g["xpcall"] = BF(lambda a: s.pc([a[0], a[1]]))
        g["error"] = BF(lambda a: s.er(a))
        g["assert"] = BF(lambda a: s.asr(a))
        g["unpack"] = BF(lambda a: s.up(a))
        g["collectgarbage"] = BF(lambda a: [0])
        g["loadstring"] = BF(lambda a: s.ld(a))
        g["load"] = BF(lambda a: s.ld(a))
        s.ldf = [g["loadstring"], g["load"]]
        s.ur = set()
        s.ht = None
        g["require"] = BF(lambda a: [None])
        g["getfenv"] = BF(lambda a: [s.g])
        g["setfenv"] = BF(lambda a: [a[1] if len(a) > 1 else s.g])
        g["getgenv"] = BF(lambda a: [s.g])
        dt = TB()

        def din(f, what=None):
            if not isinstance(f, (BF, FN)):
                return None
            if isinstance(f, BF):
                b = {"1": -1, "what": "C", "source": "[C]", "short_src": "[C]", "linedefined": -1, "lastlinedefined": -1, "currentline": -1, "name": None, "namewhat": ""}
            else:
                b = {"1": "@script", "what": "Lua", "source": "@script", "short_src": "script", "linedefined": 1, "lastlinedefined": 2, "currentline": 1, "name": None, "namewhat": ""}
            t = TB()
            for k, v in b.items():
                t.d[int(k) if k.isdigit() else k] = v
            t.d["func"] = f
            return t

        def dinf(a):
            f = a[0]
            if isinstance(f, (int, float)):
                f = BF(lambda x: [])
            t = din(f)
            if t is None:
                return [None]
            if len(a) > 1 and isinstance(a[1], str):
                o = []
                for c in a[1]:
                    if c == "s":
                        o.append(t.d["source"])
                    elif c == "l":
                        o.append(t.d["currentline"])
                    elif c == "n":
                        o.append(t.d["name"])
                    elif c == "S" or c == "L":
                        o.append(t)
                    elif c == "f":
                        o.append(f)
                    elif c == "a":
                        o.append(True)
                return o if o else [t]
            return [t]

        dt.d["info"] = BF(dinf)
        dt.d["getinfo"] = BF(dinf)
        dt.d["gethook"] = BF(lambda a: [None])
        dt.d["traceback"] = BF(lambda a: [""])
        g["debug"] = dt
        st.d["dump"] = BF(lambda a: s.er(["cannot dump"]))
        g["_G"] = s.g
        g["_VERSION"] = "Lua 5.1"
        s.g.d["_G"] = s.g

    def fold(s, a, f):
        r = None
        for v in a:
            if v is None:
                continue
            r = b32(v) if r is None else f(r, b32(v))
        return 0 if r is None else r

    def ar32(s, v, n):
        v = b32(v)
        if n >= 32:
            return 0
        return (v >> n) if v < 0x80000000 else ((v >> n) | (0xFFFFFFFF << (32 - n))) & 0xFFFFFFFF

    def rot(s, v, n, l):
        v = b32(v)
        n &= 31
        if n == 0:
            return v
        return b32(((v << n) | (v >> (32 - n)))) if l else b32(((v >> n) | (v << (32 - n))))

    def ext(s, a):
        v = b32(a[0])
        f = int(nm(a[1])) if len(a) > 1 else 0
        w = int(nm(a[2])) if len(a) > 2 else 1
        return (v >> f) & ((1 << w) - 1)

    def rep(s, a):
        v = b32(a[0])
        e = b32(a[1])
        f = int(nm(a[2])) if len(a) > 2 else 0
        w = int(nm(a[3])) if len(a) > 3 else 1
        m = ((1 << w) - 1) << f
        return b32((v & ~m) | ((e << f) & m))

    def pk(s, a):
        t = TB()
        for i, v in enumerate(a):
            t.d[i + 1] = v
        t.d["n"] = len(a)
        return t

    def cr(s, n, v=None):
        t = TB()
        for i in range(1, n + 1):
            t.d[i] = v
        return t

    def up(s, a):
        t = a[0]
        i = int(nm(a[1])) if len(a) > 1 and a[1] is not None else 1
        j = int(nm(a[2])) if len(a) > 2 and a[2] is not None else s.ln(t)
        return [s.get(t, k) for k in range(i, j + 1)]

    def sel(s, a):
        n = a[0]
        if n == "#":
            return [len(a) - 1]
        i = int(nm(n))
        if i < 0:
            i = len(a) + i
        if i < 1:
            raise LE("select")
        return a[i:]

    def raw(s, a):
        if not isinstance(a[0], TB):
            raise LE("rawset")
        a[0].d[a[1]] = a[2]
        return a[0]

    def smt(s, a):
        if not isinstance(a[0], TB):
            raise LE("setmetatable")
        m = a[1] if len(a) > 1 else None
        if m is not None and not isinstance(m, TB):
            raise LE("bad mt")
        a[0].mt = m
        return a[0]

    def gmt(s, a):
        t = a[0]
        if not isinstance(t, TB):
            return None
        m = t.mt
        if m is not None and "__metatable" in m.d:
            return m.d["__metatable"]
        return m

    def pc(s, a):
        f = a[0]
        args = a[1:]
        try:
            r = s.cal(f, args)
            return [True] + r
        except LE as e:
            return [False, str(e)]
        except (ZeroDivisionError, ValueError, TypeError, IndexError, KeyError, RecursionError) as e:
            return [False, str(e)]

    def er(s, a):
        raise LE(ts(a[0]) if a else "error")

    def asr(s, a):
        if not nn(a[0]):
            raise LE(ts(a[1]) if len(a) > 1 else "assert")
        return list(a)

    def pai(s, a):
        t = a[0]
        if not isinstance(t, TB):
            raise LE("pairs")
        return IT([(k, v) for k, v in list(t.d.items())])

    def nxt(s, a):
        t = a[0]
        ks = list(t.d.keys())
        if not a[1]:
            k = ks[0] if ks else None
        else:
            i = ks.index(a[1]) if a[1] in ks else -1
            k = ks[i + 1] if 0 <= i < len(ks) - 1 else None
        if k is None:
            return [None]
        return [k, t.d[k]]

    def ld(s, a):
        if not a or not isinstance(a[0], str):
            return [None, "bad"]
        src = a[0]
        s.lds.append(src)
        s.lf.append(BF(lambda x: []))
        if len(src) > 4096:
            return [s.lf[-1]]
        try:
            ast = ps(src)
        except Exception:
            return [BF(lambda x: [])]

        def run(x):
            ov = s.va
            s.va = list(x)
            try:
                r = s.blk(ast, EV(s.g))
            except LE:
                r = None
            finally:
                s.va = ov
            if r and r[0] == "ret":
                return r[1]
            return []

        return [BF(run)]


class SY:
    __slots__ = ("o", "a", "b", "c")
    snk = None

    def __init__(s, o, a=None, b=None, c=None):
        s.o = o
        s.a = a
        s.b = b
        s.c = c

    def __add__(s, x):
        return mk("+", s, x)

    def __radd__(s, x):
        return mk("+", x, s)

    def __sub__(s, x):
        return mk("-", s, x)

    def __rsub__(s, x):
        return mk("-", x, s)

    def __mul__(s, x):
        return mk("*", s, x)

    def __rmul__(s, x):
        return mk("*", x, s)

    def __truediv__(s, x):
        return mk("/", s, x)

    def __rtruediv__(s, x):
        return mk("/", x, s)

    def __mod__(s, x):
        return mk("%", s, x)

    def __rmod__(s, x):
        return mk("%", x, s)

    def __pow__(s, x):
        return mk("^", s, x)

    def __rpow__(s, x):
        return mk("^", x, s)

    def __and__(s, x):
        return mk("&", s, x)

    def __or__(s, x):
        return mk("|", s, x)

    def __xor__(s, x):
        return mk("~", s, x)

    def __neg__(s):
        return mk("un-", s, None)

    def __invert__(s):
        return mk("un~", s, None)

    def __len__(s):
        return mk("len", s, None)

    def __getitem__(s, k):
        return SY("idx", s, k)

    def __setitem__(s, k, v):
        SY.snk.tset(s, k, v)

    def __call__(s, *a):
        return SY.snk.cal(s, list(a))

    def __eq__(s, x):
        return mk("==", s, x)

    def __ne__(s, x):
        return mk("~=", s, x)

    def __lt__(s, x):
        return mk("<", s, x)

    def __le__(s, x):
        return mk("<=", s, x)

    def __gt__(s, x):
        return mk(">", s, x)

    def __ge__(s, x):
        return mk(">=", s, x)

    def __hash__(s):
        return id(s)

    def __bool__(s):
        return True


def mk(o, a, b):
    if isinstance(a, (int, float)) and isinstance(b, (int, float)) and not isinstance(a, bool) and not isinstance(b, bool):
        try:
            if o == "+":
                return a + b
            if o == "-":
                return a - b
            if o == "*":
                return a * b
            if o == "/":
                return a / b
            if o == "%":
                return lmod(a, b)
            if o == "^":
                return float(a) ** float(b)
        except Exception:
            pass
    return SY("bin", o, a, b)


class MR:
    __slots__ = ()


class PK:
    __slots__ = ("n",)

    def __init__(s, n):
        s.n = n

    def __getitem__(s, i):
        return SY("res", i)


class IR:
    def __init__(s):
        s.ev = []
        s.n = 1
        s.ctx = 0

    def cal(s, f, a):
        s.ev.append(("call", f, a, s.ctx))
        return MR()

    def tset(s, o, k, v):
        s.ev.append(("tset", o, k, v))

    def gset(s, k, v):
        s.ev.append(("gset", k, v))

    def set(s, r, v):
        s.ev.append(("set", r, v))

    def ret(s, v):
        s.ev.append(("ret", v))


def qv(s):
    o = ['"']
    for c in s:
        n = ord(c)
        if c == '"':
            o.append('\\"')
        elif c == "\\":
            o.append("\\\\")
        elif c == "\n":
            o.append("\\n")
        elif c == "\r":
            o.append("\\r")
        elif c == "\t":
            o.append("\\t")
        elif n < 32 or n > 126:
            o.append("\\%d" % n)
        else:
            o.append(c)
    o.append('"')
    return "".join(o)


def fv(x):
    if x is True:
        return "true"
    if x is False:
        return "false"
    if x is None:
        return "nil"
    if isinstance(x, str):
        return qv(x)
    if isinstance(x, int):
        return str(x)
    if isinstance(x, float):
        if abs(x) < 1e15 and x == int(x):
            return str(int(x))
        return repr(x)
    return "nil"


def px(x):
    t = x[0]
    if t == "bin":
        return PR[x[1]][0]
    if t == "un":
        return 11
    if t in ("idx", "call", "meth"):
        return 12
    return 14


def ix(s, p):
    q = s.split("\n")
    if len(q) < 2:
        return s
    return ("\n" + p).join(q)


def fx(x, d=0):
    t = x[0]
    if t == "bin":
        o = x[1]
        l, r = PR[o]
        a = fx(x[2], l + 1 if r < l else l)
        b = fx(x[3], r + 1 if l > r else r)
        s2 = a + " " + o + " " + b
    elif t == "un":
        o = x[1]
        v = fx(x[2], 11 if o != "not" else 10)
        s2 = ("not " + v) if o == "not" else (o + v)
    elif t == "idx":
        k = x[2]
        if k[0] == "str" and LXK(k[1]):
            s2 = fx(x[1], 12) + "." + k[1]
        else:
            s2 = fx(x[1], 12) + "[" + fx(k, 0) + "]"
    elif t == "call":
        s2 = fx(x[1], 12) + "(" + fl(x[2], 0) + ")"
    elif t == "meth":
        s2 = fx(x[1], 12) + ":" + x[2] + "(" + fl(x[3], 0) + ")"
    elif t == "tbl":
        f = x[1]
        s2 = "{}" if not f else "{" + ", ".join(
            (kv(fe[1]) + " = " if fe[1][0] == "str" and LXK(fe[1][1]) else "[" + fx(fe[1], 0) + "] = ") + fx(fe[2], 0)
            if fe[0] == "kv" else fx(fe[1], 0) for fe in f) + "}"
    elif t == "fne":
        s2 = fh(x[1], 0)
    elif t == "par":
        s2 = "(" + fx(x[1], 0) + ")"
    elif t == "num" or t == "str":
        s2 = fv(x[1])
    elif t in ("nil", "true", "false"):
        s2 = t
    elif t == "va":
        s2 = "..."
    elif t == "var":
        s2 = x[1]
    else:
        s2 = "nil"
    if px(x) < d:
        return "(" + s2 + ")"
    return s2


def kv(e):
    return e[1]


def LXK(s):
    if not s or not (s[0].isalpha() or s[0] == "_"):
        return False
    for c in s:
        if not (c.isalnum() or c == "_"):
            return False
    return s not in KW


def fl(xs, d=0):
    return ", ".join(fx(x, d) for x in xs)


def fh(f, n):
    p = "  " * n
    h = "function(" + ", ".join(f[1] + (["..."] if f[2] else [])) + ")\n"
    b = fst(f[3], n + 1)
    return h + "\n".join(b) + "\n" + p + "end"


def fst(b, n=0):
    o = []
    p = "  " * n
    for st in b:
        t = st[0]
        if t == "loc":
            o.append(p + "local " + ", ".join(st[1]) + ((" = " + fl(st[2], 0)) if st[2] else ""))
        elif t == "asg":
            o.append(p + fl(st[1], 0) + " = " + fl(st[2], 0))
        elif t == "cst":
            o.append(p + ix(fx(st[1], 0), p))
        elif t == "ret":
            o.append(p + ("return" if not st[1] else "return " + fl(st[1], 0)))
        elif t == "brk":
            o.append(p + "break")
        elif t == "do":
            o.append(p + "do")
            o += fst(st[1], n + 1)
            o.append(p + "end")
        elif t == "wh":
            o.append(p + "while " + fx(st[1], 0) + " do")
            o += fst(st[2], n + 1)
            o.append(p + "end")
        elif t == "rep":
            o.append(p + "repeat")
            o += fst(st[1], n + 1)
            o.append(p + "until " + fx(st[2], 0))
        elif t == "num":
            q = "for " + st[1] + " = " + fx(st[2], 0) + ", " + fx(st[3], 0)
            if st[4] is not None:
                q += ", " + fx(st[4], 0)
            o.append(p + q + " do")
            o += fst(st[5], n + 1)
            o.append(p + "end")
        elif t == "gen":
            o.append(p + "for " + ", ".join(st[1]) + " in " + fl(st[2], 0) + " do")
            o += fst(st[3], n + 1)
            o.append(p + "end")
        elif t == "if":
            for i, c in enumerate(st[1]):
                o.append(p + ("if " if i == 0 else "elseif ") + fx(c[0], 0) + " then")
                o += fst(c[1], n + 1)
            if st[2] is not None:
                o.append(p + "else")
                o += fst(st[2], n + 1)
            o.append(p + "end")
        elif t == "lf":
            o.append(p + "local function " + st[1] + "(" + ", ".join(st[2][1] + (["..."] if st[2][2] else [])) + ")")
            o += fst(st[2][3], n + 1)
            o.append(p + "end")
        elif t == "fn":
            q = "function " + ".".join(st[1][:-1]) + (":" if st[2] else "") + st[1][-1] + "("
            q += ", ".join(st[3][1] + (["..."] if st[3][2] else [])) + ")"
            o.append(p + q)
            o += fst(st[3][3], n + 1)
            o.append(p + "end")
    return o


class VX(Exception):
    def __init__(s, x):
        s.x = x


UN = SY("unk")


class FD:
    def __init__(s, v, src):
        s.v = v
        s.s = src
        s.ld = v.lds
        s.op = []
        s.dp = {}
        s.lc = []
        s.sb = []
        s.ef = v.ef
        s.pu = set("string table math bit32 bit tostring tonumber type pairs ipairs next select pcall xpcall rawget rawset getmetatable setmetatable unpack error assert utf8 coroutine _G _ENV os debug getfenv setfenv typeof".split())
        s.lf = v.lf
        s.ldf = v.ldf
        s.uk = set()
        s.hs = set("print warn loadstring load game workspace require task wait tick spawn delay os io debug error assert Instance Vector3 CFrame Color3 UDim2 Enum workspace spawn tick".split())
        v.bpk()
        v.ph = s.hk

    def hk(s, a):
        for x in a:
            if s.ip(x):
                raise VX(x)

    def ip(s, x):
        if not isinstance(x, TB):
            return False
        d = x.d
        if not all(i in d for i in (1, 2, 3, 4, 5, 6, 7)):
            return False
        if any(isinstance(k, str) for k in d):
            return False
        if not isinstance(d[1], TB) or not isinstance(d[4], TB):
            return False
        if not isinstance(d[5], int) or not isinstance(d[6], int) or not isinstance(d[7], bool):
            return False
        c = d[2]
        n = len(c) if isinstance(c, str) else (s.v.ln(c) if isinstance(c, TB) else -1)
        return n >= 4 and n % 4 == 0

    def ev(s, x, e):
        try:
            return True, s.v.ex(x, e)
        except VX:
            raise
        except Exception:
            return False, None

    def cf(s, x, e):
        if x[0] != "var":
            return True
        if x[1] in s.uk:
            return True
        q = e.fd(x[1])
        if q is not None:
            w = q.v.get(x[1])
            if w is UN or w is SY:
                return True
            return not isinstance(w, (SY, MR, PK))
        n = x[1]
        if n in s.pu:
            return True
        if n in s.v.g.d:
            w = s.v.g.d[n]
            return isinstance(w, FN) or (isinstance(w, BF) and (w in s.lf or w in s.v.bp)) or isinstance(w, (SY, MR, PK))
        return True

    def pl(s, x, e):
        t = x[0]
        if t in ("num", "str", "nil", "true", "false", "va"):
            return True
        if t == "var":
            return s.cf(x, e)
        if t == "par":
            return s.pl(x[1], e)
        if t == "idx":
            return s.pl(x[1], e) and s.pl(x[2], e)
        if t == "bin":
            return s.pl(x[2], e) and s.pl(x[3], e)
        if t == "un":
            return s.pl(x[2], e)
        if t == "tbl":
            for f in x[1]:
                if f[0] == "kv":
                    if not s.pl(f[1], e) or not s.pl(f[2], e):
                        return False
                elif not s.pl(f[1], e):
                    return False
            return True
        if t == "fne":
            return True
        if t == "call":
            f = x[1]
            if f[0] == "var" and not s.cf(f, e):
                return False
            if not s.pl(f, e):
                return False
            for a in x[2]:
                if not s.pl(a, e):
                    return False
            return True
        if t == "meth":
            o = x[1]
            if o[0] == "var" and not s.cf(o, e):
                return False
            if not s.pl(o, e):
                return False
            return all(s.pl(a, e) for a in x[3])
        return False

    def sv(s, v, q=0):
        if q > 5:
            return ("nil",)
        if v is None:
            return ("nil",)
        if v is True:
            return ("true",)
        if v is False:
            return ("false",)
        if isinstance(v, (int, float)):
            return ("num", v)
        if isinstance(v, str):
            return ("str", v)
        if isinstance(v, TB):
            d = v.d
            n = s.v.ln(v)
            if n and n <= 200 and len([k for k in d if isinstance(k, int) and 1 <= k <= n and d[k] is not None]) == n:
                return ("tbl", [("v", s.sv(d[i], q + 1)) for i in range(1, n + 1)])
            fs = []
            for k in list(d)[:60]:
                if d[k] is None:
                    continue
                fs.append(("kv", ("str", k) if isinstance(k, str) else ("num", k), s.sv(d[k], q + 1)))
            return ("tbl", fs)
        return ("nil",)

    def bfn(s, w):
        for k, x in s.v.g.d.items():
            if x is w:
                return ("var", k)
            if isinstance(x, TB):
                for k2, y in x.d.items():
                    if y is w:
                        return ("idx", ("var", k), ("str", k2))
        return None

    def rk(s, v, q=0):
        if q > 3:
            return False
        if v is None or isinstance(v, (str, int, float, bool)):
            return True
        if isinstance(v, TB):
            if len(v.d) > 60:
                return False
            return all(s.rk(x, q + 1) for x in v.d.values())
        return False

    def sx(s, x, e):
        t = x[0]
        if t in ("num", "str", "nil", "true", "false", "va", "var"):
            return x
        if s.pl(x, e) and not s.uv(x, e):
            g, val = s.ev(x, e)
            if g and not isinstance(val, (FN, BF, SY, MR, PK)):
                if isinstance(val, TB) and not s.rk(val):
                    return x
                return s.sv(val)
            if g:
                return x
        if t in ("tbl", "fne"):
            return x
        if t == "par":
            return ("par", s.sx(x[1], e))
        if t == "idx":
            return ("idx", s.sx(x[1], e), s.sx(x[2], e))
        if t == "bin":
            return ("bin", x[1], s.sx(x[2], e), s.sx(x[3], e))
        if t == "un":
            return ("un", x[1], s.sx(x[2], e))
        if t == "tbl":
            return ("tbl", [("kv", s.sx(f[1], e), s.sx(f[2], e)) if f[0] == "kv" else ("v", s.sx(f[1], e)) for f in x[1]])
        if t == "call":
            return ("call", s.sx(x[1], e), [s.sx(a, e) for a in x[2]])
        if t == "meth":
            return ("meth", s.sx(x[1], e), x[2], [s.sx(a, e) for a in x[3]])
        return x

    def gb(s, x, e):
        if x[0] != "call" or not x[2]:
            return False
        if not s.pl(x[2][0], e):
            return False
        try:
            f = s.v.ex(x[1], e)
        except Exception:
            return False
        if not isinstance(f, BF) or f not in s.ldf:
            return False
        g2, a = s.ev(x[2][0], e)
        if g2 and isinstance(a, str) and (len(a) > 255 or (len(a) > 63 and a.lstrip().startswith(("local ", "local\n", "return", "--", "do\n", "_G", "if ", "for ", "while ")))):
            s.lc.append(a)
            return True
        return False

    def uv(s, x, e=None):
        if not isinstance(x, tuple):
            return False
        if x[0] == "va":
            return True
        if x[0] == "var" and e is not None:
            q = e.fd(x[1])
            if q is None:
                return not (x[1] in s.pu or x[1] in s.v.g.d)
            return q.v.get(x[1]) is UN
        for y in x[1:]:
            if isinstance(y, tuple) and s.uv(y, e):
                return True
            if isinstance(y, list):
                for z in y:
                    if isinstance(z, tuple) and (s.uv(z, e) or any(isinstance(w, tuple) and s.uv(w, e) for w in z)):
                        return True
        return False

    def hc(s, st):
        o = []

        def we(x):
            if not isinstance(x, tuple):
                return
            if x[0] == "var":
                o.append(x[1])
            elif x[0] in ("num", "str", "nil", "true", "false", "va"):
                return
            elif x[0] == "call":
                we(x[1])
                for y in x[2]:
                    we(y)
            elif x[0] == "meth":
                we(x[1])
                for y in x[3]:
                    we(y)
            elif x[0] == "idx":
                we(x[1])
                we(x[2])
            elif x[0] == "bin":
                we(x[2])
                we(x[3])
            elif x[0] == "un":
                we(x[2])
            elif x[0] == "par":
                we(x[1])
            elif x[0] == "tbl":
                for f in x[1]:
                    for y in f[1:]:
                        we(y)

        def ws(y):
            t = y[0]
            if t in ("loc", "asg", "cst", "ret"):
                for x in (y[1] if t != "cst" else [y[1]]):
                    we(x)
                if t == "loc":
                    o.extend(y[1])
            elif t == "do":
                for z in y[1]:
                    ws(z)
            elif t == "wh":
                y = ("wh", y[1], y[2])
                we(y[1])
                for z in y[2]:
                    ws(z)
            elif t == "rep":
                we(y[2])
                for z in y[1]:
                    ws(z)
            elif t == "num":
                we(y[2])
                we(y[3])
                if y[4] is not None:
                    we(y[4])
                o.append(y[1])
                for z in y[5]:
                    ws(z)
            elif t == "gen":
                for x in y[2]:
                    we(x)
                o.extend(y[1])
                for z in y[3]:
                    ws(z)
            elif t == "if":
                for c, b in y[1]:
                    we(c)
                    for z in b:
                        ws(z)
                if y[2] is not None:
                    for z in y[2]:
                        ws(z)

        for y in (st[2] if st[0] == "wh" else st[1] if st[0] == "rep" else st[5] if st[0] == "num" else st[3]):
            ws(y)
        return any(x in s.hs for x in o)

    def ps_(s, st, e):
        t = st[0]
        if t == "loc" or t == "asg":
            return all(s.pl(x, e) for x in st[2])
        if t == "cst":
            return s.pl(st[1], e)
        if t == "ret":
            return all(s.pl(x, e) for x in st[1])
        if t == "brk" or t == "nil":
            return True
        if t == "do":
            return s.pb(st[1], e)
        if t == "wh":
            return s.pl(st[1], e) and s.pb(st[2], e)
        if t == "rep":
            return s.pl(st[2], e) and s.pb(st[1], e)
        if t == "num":
            ne = EV(e)
            ne.v[st[1]] = UN
            u0 = set(s.uk)
            s.uk.add(st[1])
            try:
                return s.pl(st[2], e) and s.pl(st[3], e) and (st[4] is None or s.pl(st[4], e)) and s.pb(st[5], ne)
            finally:
                s.uk = u0
        if t == "gen":
            ne = EV(e)
            for n in st[1]:
                ne.v[n] = UN
            u0 = set(s.uk)
            s.uk |= set(st[1])
            try:
                return all(s.pl(x, e) for x in st[2]) and s.pb(st[3], ne)
            finally:
                s.uk = u0
        if t == "if":
            for c in st[1]:
                if not s.pl(c[0], e) or not s.pb(c[1], e):
                    return False
            return st[2] is None or s.pb(st[2], e)
        if t == "lf":
            return s.pb(st[2][3], e)
        if t == "fn":
            return s.pb(st[3][3], e)
        return False

    def pb(s, b, e):
        ne = EV(e)
        for st in b:
            if not s.ps_(st, ne):
                return False
            if st[0] == "loc":
                for n in st[1]:
                    ne.v[n] = UN
            elif st[0] == "lf":
                ne.v[st[1]] = UN
            elif st[0] == "asg":
                for y in st[1]:
                    if y[0] == "var" and y[1] not in ne.v:
                        ne.v[y[1]] = UN
        return True

    def rs(s, st, e):
        t = st[0]
        if t == "loc":
            for n in st[1]:
                if n not in e.v:
                    e.v[n] = UN
            return ("loc", st[1], [s.sx(x, e) for x in st[2]])
        if t == "asg":
            for y in st[1]:
                if y[0] == "idx" and y[1][0] == "var":
                    q = e.fd(y[1][1])
                    if q is not None and isinstance(q.v.get(y[1][1]), TB):
                        q.v[y[1][1]] = UN
            return ("asg", st[1], [s.sx(x, e) for x in st[2]])
        if t == "cst":
            return ("cst", s.sx(st[1], e))
        if t == "ret":
            return ("ret", [s.sx(x, e) for x in st[1]])
        if t == "do":
            return ("do", s.rl(st[1], EV(e)))
        if t == "wh":
            return ("wh", s.sx(st[1], e), s.rl(st[2], EV(e)))
        if t == "rep":
            return ("rep", s.rl(st[1], EV(e)), s.sx(st[2], e))
        if t == "num":
            ne = EV(e)
            ne.v[st[1]] = UN
            return ("num", st[1], s.sx(st[2], e), s.sx(st[3], e), None if st[4] is None else s.sx(st[4], e), s.rl(st[5], ne))
        if t == "gen":
            ne = EV(e)
            for n in st[1]:
                ne.v[n] = UN
            return ("gen", st[1], [s.sx(x, e) for x in st[2]], s.rl(st[3], ne))
        if t == "if":
            return ("if", [(s.sx(c[0], e), s.rl(c[1], EV(e))) for c in st[1]], None if st[2] is None else s.rl(st[2], EV(e)))
        if t == "lf":
            f = st[2]
            e.v[st[1]] = UN
            return ("lf", st[1], (f[0], f[1], f[2], s.rl(f[3], EV(e))))
        if t == "fn":
            e.v[st[1][0]] = UN
            f = st[3]
            return ("fn", st[1], st[2], (f[0], f[1], f[2], s.rl(f[3], EV(e))))
        return st

    def rl(s, b, e):
        o = []
        for st in b:
            r = s.rs(st, e)
            if r is not None:
                o.append(r)
        return o

    def blk(s, b, e):
        o = []
        for st in b:
            try:
                r = s.fd1(st, e)
            except VX as x:
                s.op.append(x.x)
                continue
            except LE:
                r = s.rs(st, e)
            if r is not None:
                o.append(r)
        return o

    def fd1(s, st, e):
        t = st[0]
        if t == "nil":
            return None
        if t == "cst" and st[1][0] == "call" and st[1][1][0] == "var":
            q = e.fd(st[1][1][1])
            if q is not None and q.v.get(st[1][1][1]) in s.sb:
                return None
        if t in ("loc", "asg", "cst"):
            xs = st[2] if t != "cst" else [st[1]]
            for y in xs:
                if s.gb(y, e):
                    if t == "loc":
                        for n in st[1]:
                            sb = BF(lambda a: [])
                            s.lf.append(sb)
                            s.sb.append(sb)
                            e.v[n] = sb
                    return None
        if t == "brk":
            return st
        if t == "loc":
            if any(y[0] == "va" for y in st[2]):
                return s.rs(st, e)
            if len(st[2]) == len(st[1]):
                for i, y in enumerate(st[2]):
                    if y[0] == "fne":
                        try:
                            e.v[st[1][i]] = s.v.ex(y, e)
                        except Exception:
                            pass
            if all(s.pl(x, e) for x in st[2]):
                vs = []
                for i, x in enumerate(st[2]):
                    if i == len(st[2]) - 1 and len(st[1]) > len(st[2]):
                        try:
                            vs.extend(s.v.exm(x, e))
                            continue
                        except VX:
                            raise
                        except Exception:
                            vs = None
                            break
                    g, val = s.ev(x, e)
                    if not g or val is UN:
                        vs = None
                        break
                    vs.append(val)
                if vs is not None:
                    for i, n in enumerate(st[1]):
                        e.v[n] = vs[i] if i < len(vs) else None
                    for i, n in enumerate(st[1]):
                        w = e.v[n]
                        if isinstance(w, BF):
                            q = s.bfn(w)
                            if q is not None:
                                s.dp[n] = ("loc", [n], [q])
                        elif not isinstance(w, (TB, FN, SY, MR, PK)):
                            s.dp[n] = ("loc", [n], [s.sv(w)])
                    if any(y[0] == "fne" or (y[0] == "tbl" and s.rk(e.v[st[1][min(i, len(st[1]) - 1)]])) for i, y in enumerate(st[2])):
                        return s.rs(st, e)
                    if any(isinstance(e.v[n], (TB, BF)) for n in st[1]):
                        return s.rs(st, e)
                    return None
            return s.rs(st, e)
        if t == "asg":
            if all(s.pl(x, e) for x in st[1] + st[2]):
                tg = []
                ok = True
                for y in st[1]:
                    if y[0] == "var":
                        tg.append(("v", e.fd(y[1]), y[1]))
                    elif y[0] == "idx":
                        g1, o = s.ev(y[1], e)
                        g2, k = s.ev(y[2], e)
                        if not (g1 and g2 and isinstance(o, TB)):
                            ok = False
                            break
                        tg.append(("i", o, k))
                    else:
                        ok = False
                        break
                if ok:
                    vs = []
                    for x in st[2]:
                        g, val = s.ev(x, e)
                        if not g or val is UN:
                            ok = False
                            break
                        vs.append(val)
                if ok:
                    for i, g in enumerate(tg):
                        val = vs[i] if i < len(vs) else None
                        if g[0] == "v":
                            if g[1] is not None:
                                g[1].v[g[2]] = val
                            else:
                                s.v.g.d[g[2]] = val
                        else:
                            s.v.set(g[1], g[2], val)
                    return None
            return s.rs(st, e)
        if t == "cst" or t == "ret":
            xs = st[1] if t == "cst" else st[1]
            if t == "cst" and s.pl(st[1], e):
                g, _ = s.ev(st[1], e)
                if g:
                    return None
            if t == "ret" and xs and all(s.pl(x, e) for x in xs):
                g = True
                for x in xs:
                    g2, _ = s.ev(x, e)
                    g = g and g2
                if g:
                    return None

            return ("cst", s.sx(st[1], e)) if t == "cst" else ("ret", [s.sx(x, e) for x in xs])
        if t == "do":
            o = s.blk(st[1], EV(e))
            return ("do", o) if o else None
        if t == "lf":
            f = st[2]
            e.v[st[1]] = FN(f[1], f[2], f[3], e)
            if s.pb(f[3], e):
                s.dp[st[1]] = ("lf", st[1], f)
                return None
            return s.rs(st, e)
        if t == "fn":
            f = st[3]
            if s.pb(f[3], e):
                s.dp[st[1][0]] = ("fn", st[1], st[2], f)
                return None
            return s.rs(st, e)
        if t == "if":
            for c in st[1]:
                if s.pl(c[0], e) and not s.uv(c[0], e):
                    g, val = s.ev(c[0], e)
                    if g:
                        if nn(val):
                            o = s.blk(c[1], EV(e))
                            if not o:
                                return None
                            if not any(y[0] in ("loc", "lf") for y in o):
                                return ("do", o) if len(o) != 1 else o[0]
                            return ("do", o)
                        continue
                break
            else:
                o = s.blk(st[2], EV(e)) if st[2] is not None else []
                return ("do", o) if o else None
            return s.rs(st, e)
        if t == "wh" or t == "rep" or t == "num" or t == "gen":
            if s.hc(st):
                return s.rs(st, e)
            try:
                s.v.sg(st, EV(e))
            except VX:
                raise
            except LE:
                return s.rs(st, e)
            return None
        return s.rs(st, e)

    def run(s, ast):
        e = EV()
        o = []
        for st in ast:
            try:
                r = s.fd1(st, e)
            except VX as x:
                s.op.append(x.x)
                continue
            except LE:
                r = s.rs(st, e)
            if r is not None:
                o.append(r)
        return o


def us(b, acc=None):
    if acc is None:
        acc = {}
    for st in b:
        t = st[0]
        if t == "loc" or t == "asg":
            for x in st[2]:
                ux(x, acc)
            if t == "asg":
                for x in st[1]:
                    ux(x, acc)
            else:
                for n in st[1]:
                    acc.setdefault(n, 0)
        elif t == "cst":
            ux(st[1], acc)
        elif t == "ret":
            for x in st[1]:
                ux(x, acc)
        elif t == "do":
            us(st[1], acc)
        elif t == "wh":
            ux(st[1], acc)
            us(st[2], acc)
        elif t == "rep":
            us(st[1], acc)
            ux(st[2], acc)
        elif t == "num":
            ux(st[2], acc)
            ux(st[3], acc)
            if st[4] is not None:
                ux(st[4], acc)
            us(st[5], acc)
        elif t == "gen":
            for x in st[2]:
                ux(x, acc)
            us(st[3], acc)
        elif t == "if":
            for c in st[1]:
                ux(c[0], acc)
                us(c[1], acc)
            if st[2] is not None:
                us(st[2], acc)
        elif t == "lf":
            us(st[2][3], acc)
        elif t == "fn":
            us(st[3][3], acc)
    return acc


def ux(x, acc):
    t = x[0]
    if t == "var":
        acc[x[1]] = acc.get(x[1], 0) + 1
    elif t == "par" or t == "un":
        ux(x[-1], acc)
    elif t == "idx":
        ux(x[1], acc)
        ux(x[2], acc)
    elif t == "bin":
        ux(x[2], acc)
        ux(x[3], acc)
    elif t == "call":
        ux(x[1], acc)
        for a in x[2]:
            ux(a, acc)
    elif t == "meth":
        ux(x[1], acc)
        for a in x[3]:
            ux(a, acc)
    elif t == "tbl":
        for f in x[1]:
            if f[0] == "kv":
                ux(f[1], acc)
                ux(f[2], acc)
            else:
                ux(f[1], acc)
    elif t == "fne":
        us(x[1][3], acc)


class CL:
    __slots__ = ("p", "u")

    def __init__(s, p, u):
        s.p = p
        s.u = u




class DC:
    def __init__(s, v, src, pr):
        s.v = v
        s.p = pr
        s.g = v.g
        s.t = re.sub(r"\s+", "", src)
        s.od = {}
        s.bv = {}
        s.ef = []
        s.dp = 0
        s.rr = {}
        s.otc = None
        s.rd()
        s.fx()
        s.lf()

    def rd(s):
        m = re.search(r"local(\w+),(\w+),(\w+),(\w+),(\w+),(\w+),(\w+),(\w+),(\w+)=(\w+)\[1\],\w+\[2\]", s.t)
        if not m:
            raise LE("no vm header")
        g = m.groups()
        s.K, s.I, s.U, s.C, s.NP, s.MS, s.VA, s.E, s.SL = g[:9]
        m = re.search(r"localfunction(\w+)\((\w+)\)if\2>=(\w+)thenreturn\w+\[\2-\w+\]elsereturn(\w+)\[\2\+1\]", s.t)
        if not m:
            raise LE("no rk")
        s.RK = m.group(1)
        s.R = m.group(4)
        bst = None
        for m in re.finditer(r"(\w+)\[\w+\]=string\.byte\(\"((?:[^\"\\]|\\.)*)\"", s.t):
            q = list(s.unc(m.group(2)))
            if len(q) == 256:
                bst = q
                break
            if bst is None or len(q) > len(bst):
                bst = q
        if bst is None:
            raise LE("no opctab")
        s.PC = [None] + bst
        m = re.search(r"local(\w+)=" + s.I + r"\[(\w+)\+1\]", s.t)
        if not m:
            raise LE("no pc")
        s.bv[2] = m.group(1)
        s.pc = m.group(2)
        for k in (2, 3):
            m = re.search(r"local(\w+)=" + s.I + r"\[" + s.pc + r"\+" + str(k) + r"\]", s.t)
            s.bv[k + 1] = m.group(1) if m else None
        m = re.search(r"local(\w+)=(\w+)\(([^;{}()]*?" + s.pc + r"[^;{}()]*?),0x([0-9A-Fa-f]+)\)", s.t)
        if not m:
            raise LE("no key")
        s.kv = m.group(1)
        s.kf = m.group(2)
        s.kx = ("call", ("var", m.group(2)), [ps("return " + m.group(3))[0][1][0], ("num", int(m.group(4), 16))])
        m = re.search(r"local(\w+)=(\w+)\(" + s.I + r"\[" + s.pc + r"\],(\w+)\)", s.t)
        if not m:
            raise LE("no xor")
        s.xf = m.group(2)
        s.xv = m.group(1)
        s.xx = ("call", ("var", s.xf), [("idx", ("var", s.I), ("var", s.pc)), ("var", m.group(3))])
        m = re.search(r"(\w+)=\((\w+)\[" + re.escape(s.xv) + r"\+1\]-(.*?)-(\w+)\)%256", s.t)
        if not m:
            raise LE("no op")
        s.ov = m.group(1)
        s.ot = m.group(2)
        s.ox = ps("return (" + m.group(3) + ")")[0][1][0]
        s.sn = m.group(4)
        s.salt = s.p.d.get(9)
        if not isinstance(s.salt, int):
            s.salt = s.p.d.get(8, 0)
        s.hd()

    def unc(s, q):
        o = bytearray()
        i = 0
        while i < len(q):
            c = q[i]
            if c == "\\":
                i += 1
                if q[i].isdigit():
                    j = i
                    while j < len(q) and j < i + 3 and q[j].isdigit():
                        j += 1
                    o.append(int(q[i:j]) % 256)
                    i = j
                else:
                    o.append(ord({"n": 10, "t": 9, "r": 13, "a": 7, "b": 8, "f": 12, "v": 11}.get(q[i], q[i])))
                    i += 1
            else:
                o.append(ord(c))
                i += 1
        return bytes(o)

    def hd(s):
        ms = list(re.finditer(r"\[(\d+)\]=\w+\(A,B,C\)", s.t))
        ms2 = list(re.finditer(r"\[(\d+)\]=\w+\((\w+),(\w+),(\w+)\)", s.t))
        if ms2:
            ms = ms2
        for i, m in enumerate(ms):
            j = ms[i + 1].start() if i + 1 < len(ms) else min(len(s.t), m.start() + 4000)
            s.od[int(m.group(1))] = s.cl(s.t[m.end():j])
        m = re.search(r"elseif\w+==(\d+)thenlocal(\w+),(\w+),(\w+)=([\w,]+)", s.t)
        if m:
            s.od[int(m.group(1))] = ("RET", s.pm(m.group(5)))

    def pm(s, q):
        q = [z for z in q.split(",") if z]
        if len(q) != 3:
            return (2, 3, 4)
        r = []
        for n in q:
            r.append(s.bv.get(0, 0) or 0)
        r = []
        for n in q:
            w = [k for k, y in s.bv.items() if y == n]
            if not w:
                return (2, 3, 4)
            r.append(w[0])
        return tuple(r)

    def cl(s, b):
        R, K, U, E, RK = s.R, s.K, s.C, s.E, s.RK
        m = re.search(r"localA,B,C=([\w,]+)", b)
        pm = s.pm(m.group(1)) if m else (2, 3, 4)
        if "proto=" in b and "function(...)" in b:
            return ("CLOS", pm)
        if re.search(r"ifB==1then", b) and re.search(r"\w+\(f\(", b):
            return ("CALL", pm)
        if re.search(re.escape(R) + r"\[A\+1\]=\{\}", b):
            return ("NEWT", pm)
        if re.search(re.escape(R) + r"\[A\+1\]\[" + re.escape(RK) + r"\(B\)\]=" + re.escape(RK) + r"\(C\)", b):
            return ("SETT", pm)
        if re.search(re.escape(R) + r"\[A\+1\]=" + re.escape(R) + r"\[B\+1\]\[" + re.escape(RK) + r"\(C\)\]", b):
            return ("GETT", pm)
        if re.search(re.escape(R) + r"\[A\+1\]=" + re.escape(K) + r"\[B\+1\]", b):
            return ("LOADK", pm)
        if re.search(re.escape(R) + r"\[A\+1\]=" + re.escape(R) + r"\[B\+1\]", b):
            return ("MOVE", pm)
        if re.search(re.escape(U) + r"\[B\+1\]", b):
            return ("GETU", pm)
        if re.search(r"\w+\[" + re.escape(K) + r"\[B\+1\]\]=", b) and re.search(re.escape(E) + r"\[", b):
            return ("SETG", pm)
        if re.search(re.escape(E) + r"\[", b) and re.search(re.escape(K) + r"\[B\+1\]", b) and "=" in b:
            return ("GETG", pm)
        if "=" in b:
            return ("UNK", pm)
        return ("NOP", pm)

    def cns(s, x, acc):
        t = x[0]
        if t == "call":
            if x[1][0] == "var":
                acc.add(x[1][1])
            s.cns(x[1], acc)
            for y in x[2]:
                s.cns(y, acc)
        elif t in ("bin",):
            s.cns(x[2], acc)
            s.cns(x[3], acc)
        elif t == "un":
            s.cns(x[2], acc)
        elif t == "par":
            s.cns(x[1], acc)
        elif t == "idx":
            s.cns(x[1], acc)
            s.cns(x[2], acc)
        return acc

    def fx(s):
        q = s.v.g.d.get("bit32")
        bt = q.d if isinstance(q, TB) else {}
        nm = s.cns(s.kx, set())
        nm |= s.cns(s.ox, set())
        nm.add(s.xf)
        nm.add(s.kf)
        o = [bt.get("band"), bt.get("bxor"), bt.get("bor")]
        cand = []
        for a in o:
            for b2 in o:
                d2 = {}
                for n in nm:
                    d2[n] = a if n == s.kf else (b2 if n == s.xf else bt.get("band"))
                cand.append(d2)
        if s.kf == s.xf:
            for a in o:
                d2 = {n: a for n in nm}
                cand.append(d2)
        best = None
        for d2 in cand:
            if any(x is None for x in d2.values()):
                continue
            s.rr = d2
            try:
                ops = s.ops(s.p)
            except Exception:
                continue
            sc = sum(1 for x in ops if x[0] in s.od)
            if best is None or sc > best[0]:
                best = (sc, d2)
        s.rr = best[1] if best else {n: bt.get("band") for n in nm}

    def ops(s, p):
        c = p.d.get(2)
        code = [ord(x) for x in c] if isinstance(c, str) else [s.v.get(c, i) for i in range(1, s.v.ln(c) + 1)]
        return [s.op1(p, code, j) for j in range(len(code) // 4)]

    def op1(s, p, code, j):
        off = 1 + 4 * j
        b = code[4 * j:4 * j + 4]
        env = {s.pc: off, s.ot: s.otb(), s.sn: s.salt}
        for q in (2, 3, 4):
            if s.bv.get(q):
                env[s.bv[q]] = b[q - 1]
        key = s.ev3(s.kx, env)
        env[s.pc] = off
        env[s.kv] = key
        ctb = s.ct2(p)
        env[s.I] = ctb
        x = s.ev3(s.xx, env)
        env[s.xv] = x
        op = (s.v.get(s.otb(), x + 1) - s.ev3(s.ox, env) - s.salt) % 256
        k, pm = s.od.get(op, ("UNK", (2, 3, 4)))
        return (op, k, b[pm[0] - 1] if pm[0] <= 4 else 0, b[pm[1] - 1] if pm[1] <= 4 else 0, b[pm[2] - 1] if pm[2] <= 4 else 0)

    def ct2(s, p):
        k = id(p)
        if not hasattr(s, "ct"):
            s.ct = {}
        if k not in s.ct:
            t = TB()
            c = p.d.get(2)
            if isinstance(c, str):
                for i, ch in enumerate(c):
                    t.d[i + 1] = ord(ch)
                t.n = len(c)
            elif isinstance(c, TB):
                for kk, vv in c.d.items():
                    t.d[kk] = vv
                t.n = c.n
            s.ct[k] = t
        return s.ct[k]

    def c1x(s, a, b):
        f = s.rr.get(s.xf)
        if f is None:
            f = s.g.d.get("bit32", TB()).d.get("bxor")
        return s.v.c1(f, [a, b])

    def otb(s):
        if getattr(s, "otc", None) is None:
            s.otc = TB({i + 1: s.PC[i + 1] for i in range(256)})
        return s.otc

    def ev3(s, x, env):
        t = x[0]
        if t in ("num", "str"):
            return x[1]
        if t == "nil":
            return None
        if t == "true":
            return True
        if t == "false":
            return False
        if t == "var":
            if x[1] in env:
                return env[x[1]]
            if s.rr and x[1] in s.rr:
                return s.rr[x[1]]
            if x[1] in s.g.d:
                return s.g.d[x[1]]
            raise LE("unb " + x[1])
        if t == "par":
            return s.ev3(x[1], env)
        if t == "idx":
            return s.v.get(s.ev3(x[1], env), s.ev3(x[2], env))
        if t == "un":
            y = s.ev3(x[2], env)
            if x[1] == "-":
                return -y
            if x[1] == "not":
                return not nn(y)
            if x[1] == "#":
                return s.v.ln(y)
            raise LE("un " + x[1])
        if t == "bin":
            a = s.ev3(x[2], env)
            b = s.ev3(x[3], env)
            o = x[1]
            if o == "+":
                return a + b
            if o == "-":
                return a - b
            if o == "*":
                return a * b
            if o == "/":
                return a / b
            if o == "%":
                return lmod(a, b)
            if o == "^":
                return a ** b
            if o == "==":
                return ieq(a, b)
            if o == "~=":
                return not ieq(a, b)
            if o == "<":
                return ilt(a, b)
            if o == ">":
                return ilt(b, a)
            if o == "<=":
                return not ilt(b, a)
            if o == ">=":
                return not ilt(a, b)
            if o == "and":
                return b if nn(a) else a
            if o == "or":
                return a if nn(a) else b
            raise LE("bin " + o)
        if t == "call":
            f = s.ev3(x[1], env)
            a = [s.ev3(y, env) for y in x[2]]
            r = s.v.cal(f, a)
            return r[0] if r else None
        raise LE("ev3 " + t)

    def cd(s, p):
        try:
            return s.ops(p)
        except Exception:
            return []

    def lf(s):
        s.pc_ = {}
        s.q = [(s.p, s.cd(s.p))]
        s.seen = 0
        s.rg = {}
        s.ups = {}
        s.ch = s.p.d.get(3)
        s.res = s.xq(s.p, [], [])

    def gv(s, n):
        return s.g.d.get(n)

    def ak(s, p, i, A, B, C):
        R = s.rg
        rk = lambda v: p.d[1].d.get(v - 255) if v >= 256 else R.get(v)
        if i == "LOADK":
            R[A] = p.d[1].d.get(B + 1)
        elif i == "MOVE":
            R[A] = R.get(B)
        elif i == "NEWT":
            R[A] = TB()
        elif i == "GETT":
            R[A] = s.v.get(R.get(B), rk(C))
        elif i == "SETT":
            s.v.set(R.get(A), rk(B), rk(C))
        elif i == "GETG":
            R[A] = s.gv(p.d[1].d.get(B + 1))
        elif i == "SETG":
            s.g.d[p.d[1].d.get(B + 1)] = rk(C)
        elif i == "GETU":
            R[A] = s.ups.get(B)
        elif i == "CLOS":
            ch = s.ch.d.get(B + 1) if isinstance(s.ch, TB) else None
            u = []
            cd = ch.d.get(4) if isinstance(ch, TB) else None
            if isinstance(cd, TB):
                for k in range(1, s.v.ln(cd) + 1):
                    e = cd.d.get(k)
                    if isinstance(e, TB) and s.v.ln(e) >= 2:
                        u.append(R.get(e.d.get(2)) if e.d.get(1) == 1 else None)
            R[A] = CL(ch, u)
        elif i == "CALL":
            f = R.get(A)
            if B == 0:
                a = [R.get(A + 1 + t) for t in range(max(0, (s.top or A) - A - 1))]
            elif B == 1:
                a = []
            else:
                a = [R.get(A + 1 + t) for t in range(B - 1)]
            r = []
            if isinstance(f, CL):
                r = s.xq(f.p, a, f.u)
            elif isinstance(f, (BF, FN)):
                r = s.v.cal(f, a)
            elif f is None:
                raise LE("nil call")
            if C == 0:
                for t in range(len(r)):
                    R[A + t] = r[t]
            else:
                for t in range(C - 1):
                    R[A + t] = r[t] if t < len(r) else None
        elif i == "VARARG":
            for t in range(len(s.va)):
                R[A + 1 + t] = s.va[t]
            s.top = A + len(s.va)
        elif i == "NOP":
            pass
        elif i == "RET":
            if B == 0:
                return ("ret", [R.get(A + t) for t in range(max(0, (s.top or A) - A))])
            if B == 1:
                return ("ret", [])
            return ("ret", [R.get(A + t) for t in range(B - 1)])
        else:
            s.dp += 1
        return None

    def xq(s, p, args, ups):
        s.seen += 1
        if s.seen > 4000:
            raise LE("vm cap")
        ov = s.rg
        ou = s.ups
        ova = getattr(s, "va", [])
        s.rg = {}
        s.ups = {i + 1: v for i, v in enumerate(ups)}
        npv = p.d.get(5)
        npv = npv if isinstance(npv, int) else 0
        s.va = args[npv:]
        s.top = None
        try:
            for t, (op, k, A, B, C) in enumerate(s.cd(p)):
                r = s.ak(p, k, A, B, C)
                if r is not None:
                    return r[1]
            return []
        finally:
            s.rg = ov
            s.ups = ou
            s.va = ova


def vb(x, q=0):
    if q > 4:
        return ("nil",)
    if x is None:
        return ("nil",)
    if x is True:
        return ("true",)
    if x is False:
        return ("false",)
    if isinstance(x, (int, float)):
        return ("num", x)
    if isinstance(x, str):
        return ("str", x)
    if isinstance(x, TB):
        return ("tbl", [("kv", ("num", k) if not isinstance(k, str) else ("str", k), vb(xx, q + 1)) for k, xx in list(x.d.items())[:80] if xx is not None])
    return ("nil",)


def ef2(l):
    o = []
    for k, a in l:
        if k == "print":
            o.append(("cst", ("call", ("var", "print"), [vb(x) for x in a])))
    return o


def dce(b, n=3):
    for _ in range(n):
        u = us(b)
        o = []
        for st in b:
            if st[0] == "loc":
                if not any(u.get(x) for x in st[1]):
                    continue
            if st[0] == "lf" and not u.get(st[1]):
                continue
            o.append(st)
        b = o
    return b


def p1(x):
    if not isinstance(x, tuple):
        return None
    if x[0] == "str":
        return x[1]
    if x[0] == "par":
        return p1(x[1])
    if x[0] == "bin" and x[1] == "..":
        l = p1(x[2])
        if l is None:
            return None
        return l + (p1(x[3]) or "")
    if x[0] == "call" and x[1][0] == "idx" and x[1][1][0] == "var" and x[1][2] == ("str", "char"):
        o = []
        for a in x[2]:
            if a[0] != "num" or not isinstance(a[1], int):
                return None
            o.append(chr(a[1] % 256))
        return "".join(o)
    return None


def pf(xs):
    for x in xs:
        u = p1(x)
        if u and "://" in u and len(u) < 2048:
            return u
    return None


def re_(x, f):
    if not isinstance(x, tuple):
        return x
    t = x[0]
    if t == "call" or t == "meth":
        a0 = x[2] if t == "call" else x[3]
        u = pf(a0)
        if u is not None:
            r = f(u)
            if isinstance(r, str):
                return ("str", r)
        if t == "call":
            return ("call", re_(x[1], f), [re_(y, f) for y in x[2]])
        return ("meth", re_(x[1], f), x[2], [re_(y, f) for y in x[3]])
    if t in ("num", "str", "nil", "true", "false", "va"):
        return x
    if t == "var":
        return x
    if t == "bin":
        return ("bin", x[1], re_(x[2], f), re_(x[3], f))
    if t == "un":
        return ("un", x[1], re_(x[2], f))
    if t == "par":
        return ("par", re_(x[1], f))
    if t == "idx":
        return ("idx", re_(x[1], f), re_(x[2], f))
    if t == "tbl":
        return ("tbl", [("kv", re_(g[1], f), re_(g[2], f)) if g[0] == "kv" else ("v", re_(g[1], f)) for g in x[1]])
    if t == "fne":
        g = x[1]
        return ("fne", (g[0], g[1], g[2], rb(g[3], f)))
    return x


def rb(b, f):
    o = []
    for st in b:
        t = st[0]
        if t == "loc":
            o.append(("loc", st[1], [re_(y, f) for y in st[2]]))
        elif t == "asg":
            o.append(("asg", [re_(y, f) for y in st[1]], [re_(y, f) for y in st[2]]))
        elif t == "cst":
            o.append(("cst", re_(st[1], f)))
        elif t == "ret":
            o.append(("ret", [re_(y, f) for y in st[1]]))
        elif t == "do":
            o.append(("do", rb(st[1], f)))
        elif t == "wh":
            o.append(("wh", re_(st[1], f), rb(st[2], f)))
        elif t == "rep":
            o.append(("rep", rb(st[1], f), re_(st[2], f)))
        elif t == "num":
            o.append(("num", st[1], re_(st[2], f), re_(st[3], f), None if st[4] is None else re_(st[4], f), rb(st[5], f)))
        elif t == "gen":
            o.append(("gen", st[1], [re_(y, f) for y in st[2]], rb(st[3], f)))
        elif t == "if":
            o.append(("if", [(re_(c[0], f), rb(c[1], f)) for c in st[1]], None if st[2] is None else rb(st[2], f)))
        elif t == "lf":
            o.append(("lf", st[1], (st[2][0], st[2][1], st[2][2], rb(st[2][3], f))))
        elif t == "fn":
            o.append(("fn", st[1], st[2], (st[3][0], st[3][1], st[3][2], rb(st[3][3], f))))
        else:
            o.append(st)
    return o


def ftc(ok):
    cc = {}
    st = {}
    bd = [0, 0]

    def uq(u):
        o = [u]
        if u.endswith(("=", "?")):
            o += [u + "0", u + "1"]
        elif "?" not in u:
            o += [u + "?pid=0", u + "?pid=1"]
        return o

    def f(u):
        if u in cc:
            return cc[u]
        k = u.split("?")[0]
        if not any(k == q.split("?")[0] for q in ok):
            st[u] = "not requested"
            cc[u] = None
            return None
        seen = None
        for u_ in uq(u):
            if bd[0] >= 12:
                seen = seen or "fetch budget spent"
                break
            t = s1(u_)
            seen = st.get(u_) or seen
            if t:
                st[u] = "ok %d" % len(t)
                cc[u] = t
                return t
        st[u] = seen or "unavailable"
        cc[u] = None
        return None

    def s1(u):
        if u in cc:
            return cc[u]
        try:
            import urllib.request
            rq = urllib.request.Request(u, headers={"User-Agent": "Mozilla/5.0"})
            with urllib.request.urlopen(rq, timeout=8) as rz:
                b = rz.read(8388609)
        except Exception as x:
            bd[0] += 1
            c = getattr(x, "code", None)
            st[u] = ("http %d" % c) if isinstance(c, int) else "unreachable"
            cc[u] = ""
            return ""
        bd[0] += 1
        if len(b) > 8388608 or bd[1] + len(b) > 33554432:
            st[u] = "too large"
            cc[u] = ""
            return ""
        bd[1] += len(b)
        t = b.decode("latin-1")
        if not t:
            st[u] = "empty"
            cc[u] = None
            return None
        cc[u] = t
        return t

    f.st = st
    return f


def inh(b, d, a):
    o = []
    for st in b:
        if st[0] == "loc" and len(st[1]) == 1 and st[1][0] in a:
            continue
        o.append(st)
    return o


def ax(x, a):
    if not isinstance(x, tuple):
        return x
    t = x[0]
    if t == "var":
        return a.get(x[1], x)
    if t in ("num", "str", "nil", "true", "false", "va"):
        return x
    if t == "bin":
        return ("bin", x[1], ax(x[2], a), ax(x[3], a))
    if t == "un":
        return ("un", x[1], ax(x[2], a))
    if t == "par":
        return ("par", ax(x[1], a))
    if t == "idx":
        return ("idx", ax(x[1], a), ax(x[2], a))
    if t == "call":
        return ("call", ax(x[1], a), [ax(y, a) for y in x[2]])
    if t == "meth":
        return ("meth", ax(x[1], a), x[2], [ax(y, a) for y in x[3]])
    if t == "tbl":
        return ("tbl", [("kv", ax(f[1], a), ax(f[2], a)) if f[0] == "kv" else ("v", ax(f[1], a)) for f in x[1]])
    if t == "fne":
        f = x[1]
        return ("fne", (f[0], f[1], f[2], ab(f[3], a)))
    return x


def ab(b, a):
    o = []
    for st in b:
        t = st[0]
        if t == "loc":
            o.append(("loc", st[1], [ax(y, a) for y in st[2]]))
        elif t == "asg":
            o.append(("asg", [ax(y, a) for y in st[1]], [ax(y, a) for y in st[2]]))
        elif t == "cst":
            o.append(("cst", ax(st[1], a)))
        elif t == "ret":
            o.append(("ret", [ax(y, a) for y in st[1]]))
        elif t == "do":
            o.append(("do", ab(st[1], a)))
        elif t == "wh":
            o.append(("wh", ax(st[1], a), ab(st[2], a)))
        elif t == "rep":
            o.append(("rep", ab(st[1], a), ax(st[2], a)))
        elif t == "num":
            o.append(("num", st[1], ax(st[2], a), ax(st[3], a), None if st[4] is None else ax(st[4], a), ab(st[5], a)))
        elif t == "gen":
            o.append(("gen", st[1], [ax(y, a) for y in st[2]], ab(st[3], a)))
        elif t == "if":
            o.append(("if", [(ax(c[0], a), ab(c[1], a)) for c in st[1]], None if st[2] is None else ab(st[2], a)))
        elif t == "lf":
            o.append(("lf", st[1], (st[2][0], st[2][1], st[2][2], ab(st[2][3], a))))
        elif t == "fn":
            o.append(("fn", st[1], st[2], (st[3][0], st[3][1], st[3][2], ab(st[3][3], a))))
        else:
            o.append(st)
    return o


def wb1(b, f):
    for st in b:
        f(st)
        if st[0] == "do":
            wb1(st[1], f)
        elif st[0] == "wh":
            wb1(st[2], f)
        elif st[0] == "rep":
            wb1(st[1], f)
        elif st[0] == "num":
            wb1(st[5], f)
        elif st[0] == "gen":
            wb1(st[3], f)
        elif st[0] == "if":
            for c in st[1]:
                wb1(c[1], f)
            if st[2] is not None:
                wb1(st[2], f)
        elif st[0] == "lf":
            wb1(st[2][3], f)
        elif st[0] == "fn":
            wb1(st[3][3], f)


def inl(b, pu):
    dec = {}
    set_ = set()
    wb1(b, lambda st: dec.__setitem__(st[1][0], dec.get(st[1][0], 0) + 1) if st[0] == "loc" and len(st[1]) == 1 else None)
    wb1(b, lambda st: [set_.add(y[1]) for y in st[1] if y[0] == "var"] if st[0] == "asg" else None)
    al = {}
    for st in b:
        if st[0] == "loc" and len(st[1]) == 1 and len(st[2]) == 1:
            n = st[1][0]
            y = st[2][0]
            if n in set_ or dec.get(n) != 1:
                continue
            if y[0] == "var" and y[1] in pu:
                al[n] = y
            elif y[0] == "idx" and y[1][0] == "var" and y[1][1] in pu and y[2][0] == "str":
                al[n] = y
    if not al:
        return b
    o = ab(inh(b, dec, al), al)
    return inl2(o, pu)


def inl2(b, pu):
    o = []
    for st in b:
        t = st[0]
        if t == "do":
            o.append(("do", inl(st[1], pu)))
        elif t == "wh":
            o.append(("wh", st[1], inl(st[2], pu)))
        elif t == "rep":
            o.append(("rep", inl(st[1], pu), st[2]))
        elif t == "num":
            o.append(("num", st[1], st[2], st[3], st[4], inl(st[5], pu)))
        elif t == "gen":
            o.append(("gen", st[1], st[2], inl(st[3], pu)))
        elif t == "if":
            o.append(("if", [(c[0], inl(c[1], pu)) for c in st[1]], None if st[2] is None else inl(st[2], pu)))
        elif t == "lf":
            o.append(("lf", st[1], (st[2][0], st[2][1], st[2][2], inl(st[2][3], pu))))
        elif t == "fn":
            o.append(("fn", st[1], st[2], (st[3][0], st[3][1], st[3][2], inl(st[3][3], pu))))
        else:
            o.append(st)
    return o


def dn(b):
    s = {"v": 0, "f": 0}

    def nm(x, m):
        if x in m:
            return m[x]
        s["v"] += 1
        m[x] = "v%d" % s["v"]
        return m[x]

    def nf(x, m):
        if x in m:
            return m[x]
        s["f"] += 1
        m[x] = "f%d" % s["f"]
        return m[x]

    def w(x, m):
        if not isinstance(x, tuple):
            return x
        t = x[0]
        if t == "var":
            return ("var", m.get(x[1], x[1]))
        if t in ("num", "str", "nil", "true", "false", "va"):
            return x
        if t == "bin":
            return ("bin", x[1], w(x[2], m), w(x[3], m))
        if t == "un":
            return ("un", x[1], w(x[2], m))
        if t == "par":
            return ("par", w(x[1], m))
        if t == "idx":
            return ("idx", w(x[1], m), w(x[2], m))
        if t == "call":
            return ("call", w(x[1], m), [w(y, m) for y in x[2]])
        if t == "meth":
            return ("meth", w(x[1], m), x[2], [w(y, m) for y in x[3]])
        if t == "tbl":
            return ("tbl", [("kv", w(f[1], m), w(f[2], m)) if f[0] == "kv" else ("v", w(f[1], m)) for f in x[1]])
        if t == "fne":
            f = x[1]
            return ("fne", (f[0], f[1], f[2], wb(f[3], m)))
        return x

    def wb(b, m):
        m = dict(m)
        o = []
        for st in b:
            t = st[0]
            if t == "loc":
                ns = [nm(x, m) for x in st[1]]
                o.append(("loc", ns, [w(y, m) for y in st[2]]))
            elif t == "asg":
                o.append(("asg", [w(y, m) for y in st[1]], [w(y, m) for y in st[2]]))
            elif t == "cst":
                o.append(("cst", w(st[1], m)))
            elif t == "ret":
                o.append(("ret", [w(y, m) for y in st[1]]))
            elif t == "do":
                o.append(("do", wb(st[1], m)))
            elif t == "wh":
                o.append(("wh", w(st[1], m), wb(st[2], m)))
            elif t == "rep":
                o.append(("rep", wb(st[1], m), w(st[2], m)))
            elif t == "num":
                m2 = dict(m)
                nm(st[1], m2)
                o.append(("num", m2[st[1]], w(st[2], m), w(st[3], m), None if st[4] is None else w(st[4], m), wb(st[5], m2)))
            elif t == "gen":
                m2 = dict(m)
                ns = [nm(x, m2) for x in st[1]]
                o.append(("gen", ns, [w(y, m) for y in st[2]], wb(st[3], m2)))
            elif t == "if":
                o.append(("if", [(w(c[0], m), wb(c[1], m)) for c in st[1]], None if st[2] is None else wb(st[2], m)))
            elif t == "lf":
                m2 = dict(m)
                n = nf(st[1], m2)
                f = st[2]
                m3 = dict(m2)
                ps_ = [nm(x, m3) for x in f[1]]
                o.append(("lf", n, (f[0], ps_, f[2], wb(f[3], m3))))
            elif t == "fn":
                f = st[3]
                m3 = dict(m)
                ps_ = [nm(x, m3) for x in f[1]]
                o.append(("fn", st[1], st[2], (f[0], ps_, f[2], wb(f[3], m3))))
            elif t == "brk" or t == "nil":
                o.append(st)
            else:
                o.append(st)
        return o

    return wb(b, {})


def mg(b):
    o = []
    i = 0
    while i < len(b):
        st = b[i]
        if st[0] == "loc" and len(st[1]) == 1 and st[2] and st[2][0][0] == "nil" and i + 1 < len(b):
            nx = b[i + 1]
            q = None
            if nx[0] == "asg" and len(nx[1]) == 1 and nx[1][0] == ("var", st[1][0]) and len(nx[2]) == 1:
                q = nx[2]
            if q is not None:
                o.append(("loc", [st[1][0]], q))
                i += 2
                continue
        if st[0] == "do":
            o.append(("do", mg(st[1])) if st[1] else st)
        elif st[0] == "wh":
            o.append(("wh", st[1], mg(st[2])))
        elif st[0] == "rep":
            o.append(("rep", mg(st[1]), st[2]))
        elif st[0] == "num":
            o.append(("num", st[1], st[2], st[3], st[4], mg(st[5])))
        elif st[0] == "gen":
            o.append(("gen", st[1], st[2], mg(st[3])))
        elif st[0] == "if":
            o.append(("if", [(c[0], mg(c[1])) for c in st[1]], None if st[2] is None else mg(st[2])))
        elif st[0] == "lf":
            o.append(("lf", st[1], (st[2][0], st[2][1], st[2][2], mg(st[2][3]))))
        elif st[0] == "fn":
            o.append(("fn", st[1], st[2], (st[3][0], st[3][1], st[3][2], mg(st[3][3]))))
        else:
            o.append(st)
        i += 1
    return o


def vv(t):
    if not t:
        return False
    b = t[0]
    if b in ("loc", "asg", "cst", "ret", "do", "wh", "rep", "num", "gen", "if", "lf", "fn", "brk", "nil"):
        return all(vv(x) for x in (t[1], t[2] if len(t) > 2 else []) if isinstance(x, list)) or True
    return True


def mn():
    a = sys.argv[1:]
    if len(a) > 1:
        print("[] failed. multiple inputs not supported.")
        return 1
    p = a[0] if a else "sample.lua"
    if re.match(r"^output\d*\.lua$", os.path.basename(p), re.I):
        print("[] failed. input is an output file.")
        return 1
    if not os.path.isfile(p):
        print("[] failed. input not found.")
        return 1
    try:
        with open(p, "r", encoding="utf-8", errors="replace") as h:
            src = h.read()
    except Exception:
        print("[] failed. input unreadable.")
        return 1
    if not src.strip():
        print("[] failed. input empty.")
        return 1
    lay = 0
    cur = src
    f = None
    v = None
    kept = []
    note = []
    hist = []
    while True:
        try:
            ast = ps(cur)
        except Exception:
            if not hist:
                print("[] failed. parse error at layer %d." % (lay + 1))
                return 1
            cur, kept, f, v, lay = hist[-1]
            note.append("-- layer %d unreadable, reconstruction stops at layer %d." % (lay + 2, lay + 1))
            break
        hist.append((cur, kept, f, v, lay))
        v = IV()
        f = FD(v, cur)
        kept = []
        try:
            kept = f.run(ast)
        except VX as x:
            f.op.append(x.x)
        except LE:
            kept = []
        except RecursionError:
            print("[] failed. depth limit.")
            return 1
        hist[-1] = (cur, kept, f, v, lay)
        caps = [x for x in (list(v.lds) + list(f.lc)) if isinstance(x, str) and len(x) > 255]
        if caps and lay < 7:
            cur = max(caps, key=len)
            lay += 1
            continue
        col = set()
        if lay < 7:
            rb(ast, lambda u: (col.add(u), None)[1])
        if col and lay < 7:
            fn = ftc(sorted(col))
            v2 = IV()
            v2.ht = fn
            for u in col:
                fn(u)
            f2 = FD(v2, cur)
            try:
                f2.run(ast)
            except Exception:
                pass
            c2 = [x for x in (list(v2.lds) + list(f2.lc)) if isinstance(x, str) and len(x) > 255]
            if c2:
                cur = max(c2, key=len)
                lay += 1
                continue
            for u in sorted(col):
                note.append("-- fetcher: " + u + " (" + fn.st.get(u, "unavailable") + ")")
            if any(not str(fn.st.get(u, "")).startswith("ok") for u in col):
                note.append("-- loader disabled: remote payload unavailable, fetcher kept below.")
            else:
                note.append("-- loader inert: fetched payload not executed, fetcher kept below.")

        break
    st = None
    if f.op:
        for pr in f.op:
            try:
                d = DC(v, cur, pr)
            except Exception:
                continue
            e = ef2(v.ef)
            if e:
                st = e
                break
            if d.res is not None:
                st = [("ret", [vb(x) for x in d.res])] if d.res else None
    if st is None:
        st = [("do", kept)] if kept else []
        st = dce(st[0][1]) if st else []
        u = us(st)
        dec = set()
        for x in st:
            if x[0] == "loc":
                dec |= set(x[1])
        pre = [d for n, d in f.dp.items() if u.get(n) and n not in dec]
        st = pre + st
    if not st and not note:
        note.append("-- no live code path remained (loader disabled).")
    st = dce(st)
    st = mg(st)
    st = inl(st, f.pu)
    st = dn(st)
    body = fst(st, 0)
    txt = "--->>> larpcorrupt <<<---\n" + "".join(x + "\n" for x in note) + "\n".join(body) + "\n"
    try:
        ps(txt)
    except Exception:
        print("[] failed. output failed validation.")
        return 1
    if re.search(r"\bgoto\b|::\w+::", txt):
        print("[] failed. output failed validation.")
        return 1
    try:
        with open("output.lua", "w", encoding="utf-8") as h:
            h.write(txt)
    except Exception:
        print("[] failed. output not writable.")
        return 1
    print("[] ok wr out.")
    try:
        import subprocess
        subprocess.Popen(["code", os.path.abspath("output.lua")], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, start_new_session=True)
    except Exception:
        pass
    return 0


if __name__ == "__main__":
    sys.exit(mn())
