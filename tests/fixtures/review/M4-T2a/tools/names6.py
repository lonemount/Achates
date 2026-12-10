"""M6-F5's second gate (reviewer, 2026-10-21): docs/ownership.md section 3's class-name guard, as M6-T1a's text gives it, over the M4-T3a
prototype (docs/notes/ownership-m4/own.py) and the leaf rule read again (review/M4-T16d's judge16d.Reading over review/M4-T16c's leaf16),
for goldens4.py. Not product code. Both readings are the M4 text's, which has no rule for a class name: a class of a valid record with a
hyphen or a non-ASCII letter in its name was a plain class, and a method that names it was accepted. The text:

  "A class whose binary name is not an ASCII name `[A-Za-z_$][A-Za-z0-9_$]*` in each dot-separated segment is open and reports
  `UNSUPPORTED_TYPE:<descriptor>` with no line, as every other open class does. This is the class-name requirement of
  `docs/value-format.md` 5 and 7, applied before the type fixed point, so a field of such a class makes its containing class open too."

So such a class is no plain class: it is left out of the plain classes before the least fixed point of rules 1 and 2, in both readings, and
everything else follows from the readings as they are (an open class among a method's types is its `UNSUPPORTED_TYPE` with no line; a
class with a field of an open class is open). A document whose class names the guard all admits is read exactly as before. Field names are not
read: "the class-name guard above does not claim to handle them" (the same section). `install(own)` is idempotent.
"""
import re

SEGMENT = re.compile(r'[A-Za-z_$][A-Za-z0-9_$]*')

def spellable(name):
    """the binary name (dots) is ASCII identifier segments joined by single dots"""
    return all(SEGMENT.fullmatch(seg) for seg in name.split('.'))

def install(own):
    if getattr(own, '_m6_names', False):
        return
    own._m6_names = True
    PRIM, is_arr, is_cls, cname = own.PRIM, own.is_arr, own.is_cls, own.cname

    def classify(s):
        """the prototype's Doc.classify, its plain classes those whose name the guard admits"""
        s.kind = {}
        plain = {n for n, c in s.cls.items() if spellable(n) and ((c['kind'] == 'final' and c['super'] in ('java.lang.Object', 'java.lang.Record')) or s.is_leaf(n))}
        changed = True
        while changed:
            changed = False
            for n in plain:
                if n in s.kind: continue
                fs = s.cls[n]['fields']
                def ok_value(f): return f['final'] and (f['type'] in PRIM or (is_cls(f['type']) and s.kind.get(cname(f['type'])) == 'value'))
                def ok_owned(f):
                    t = f['type']
                    if t in PRIM: return True
                    if is_arr(t): return t.lstrip('[') in PRIM
                    if is_cls(t): return s.kind.get(cname(t)) in ('value', 'owned')
                    return False
                if all(ok_value(f) for f in fs): s.kind[n] = 'value'; changed = True
                elif all(ok_owned(f) for f in fs): s.kind[n] = 'owned'; changed = True

    own._m4_classify = own.Doc.classify
    own.Doc.classify = classify

class unguarded:
    """`with unguarded(own):` the prototype without the guard (its own Doc.classify), as the M4 text reads a document"""
    def __init__(s, own): s.own = own
    def __enter__(s): s.was = s.own.Doc.classify; s.own.Doc.classify = s.own._m4_classify
    def __exit__(s, *a): s.own.Doc.classify = s.was

def reading(base):
    """the class of a second reading whose plain classes are base's that the guard admits"""
    class Reading(base):
        def plain(s, cls, c):
            return spellable(c['name']) and base.plain(s, cls, c)
    return Reading

# ---------------------------------------------------------------- for goldens4.py's power: the guard after the fixed point (the text rules it out)
def late_classify(orig):
    """a Doc.classify that runs orig (the prototype's, without the guard) and only then opens the classes the guard refuses"""
    def classify(s):
        orig(s)
        for n in [n for n in s.kind if not spellable(n)]:
            del s.kind[n]
    return classify

def late_reading(base):
    """the class of a second reading that runs base's fixed point and only then opens the classes the guard refuses"""
    class Late(base):
        def type_classes(s, cls):
            return {n: 'open' if not spellable(n) else k for n, k in base.type_classes(s, cls).items()}
    return Late
