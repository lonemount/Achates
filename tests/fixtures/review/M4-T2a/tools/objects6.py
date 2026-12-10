"""objects6.py: docs/ownership.md's `object-methods` (M6, KD4; the rule table's row and section 6's paragraph) over the prototype
(docs/notes/ownership-m4/own.py), M6-F1b's reviewer step: in its own judgement a lifted instance method whose name and descriptor are
`equals(Ljava/lang/Object;)Z`, `hashCode()I` or `toString()Ljava/lang/String;` has `OBJECT_METHOD`, once, with no detail, `at` or
line, beside its other own reasons. Instance is IR 2.3's receiver count (the descriptor's parameters and a leading `this`, V-SIG-1).
The rule reads only the name, descriptor and instance flag. The method is then outside S, so the prototype's callee closure gives each
caller `UNKNOWN_EXTERNAL:<id>` at the call's line. Other readings, for goldens4.py's power (each one the text rules out), by ALT: 'off'
(no rule: the reading before M6-T3a's text), 'static' (a static method of these names and descriptors refused too: "a static method
of that name and descriptor does not match")."""

OBJECT = {'equals(Ljava/lang/Object;)Z', 'hashCode()I', 'toString()Ljava/lang/String;'}
ALT = ''   # goldens4.py's reading plants set it around one judge


def arity(mid):
    """the number of parameters of the id's descriptor (JVMS 4.3.3)"""
    desc = mid[mid.index('('):]
    i, n = 1, 0
    while desc[i] != ')':
        while desc[i] == '[':
            i += 1
        i = desc.index(';', i) + 1 if desc[i] == 'L' else i + 1
        n += 1
    return n


def object_method(m):
    mid = m['id']
    sig = mid[mid.index('#') + 1:]
    if sig not in OBJECT:
        return False
    instance = len(m['params']) == arity(mid) + 1
    if ALT == 'static':
        return True
    return instance


def install(own):
    if getattr(own, '_m6_objects', False):
        return
    own._m6_objects = True
    base = own.type_reasons

    def type_reasons(D, m):
        out = base(D, m)
        if ALT != 'off' and object_method(m):
            out = set(out) | {('OBJECT_METHOD', None, None)}
        return out
    own.type_reasons = type_reasons
