"""REVIEW M5-F4 (reviewer; not product code). docs/naming.md, "Names", rules 1 and 3, on the comment lines of the Lean goldens, read
from the text as decision "M5-F4, review round 1: F1 and F2", item 2, left it (3c619422), with G1's phrase (2c4ee3f0). Rule 3 writes,
in a name, ASCII 0x21-0x7E and the other letters and digits of Unicode except U+0130, U+0131, U+017F and U+212A; any other character in
a name is an EmitException. "In the comments that list methods refused by the lifter or rejected by the checker, and in the binary-name
comment lines of the structures and the bridge's formats", ASCII 0x20-0x7E and those letters and digits are written as they are, and
every other character as `\\u{<hex>}`, the code point in lowercase hexadecimal with no leading zeros; rule 1's `\\xHH` of the first
character of a four word is applied after. These are the *spelled* comments: the lines of both lists of Funs, and the binary-name lines.
Every other comment line (the comment of a function, of a loop, an outline or a join, of a bridge entry, the headings) gets no such
spelling from the text: a character in it is one that rule 3 writes in a name, or the space and punctuation of the comment's own words.

"Letters and digits of Unicode" are read as Java's Character.isLetterOrDigit: general categories Lu, Ll, Lt, Lm, Lo and Nd (not Nl,
not No; docs/reviews/M5-F4.md, note on the text). Python's unicodedata is Unicode 15.0, as JDK 21's.

usage: python3 leancomments.py <expected dir> [--plant] [--pick <count>]
         every comment line of every Lean golden (the characters, by the kind of the line), and the comment block of every Funs.lean
         regenerated from its IR golden and manifest golden, byte for byte; --plant adds planted errors and the speller's vectors;
         --pick (M5-t0cost-f2, run.sh without --deep) reads the <count> packages of the gate's rule (pick, below) and counts the modules
         and the blocks of every package by their names
       python3 leancomments.py --probe <package dir> <document> <manifest>
         the same two checks on one package that `achates lean` wrote (run.sh, check 4, probes/Comments.asm)
Lines `ok ...` and `FAIL ...`; exit 1 on a failure.
"""
import json, os, re, sys, unicodedata
sys.dont_write_bytecode = True

FOUR = {0x130, 0x131, 0x17f, 0x212a}
WORDS = ('sorry', 'axiom', 'implemented_by', 'unsafe')
LIFTER = '-- No model, refused by the lifter (docs/ir-spec.md section 7):'
CHECKER = '-- No model, rejected by the checker (docs/ownership.md section 7):'
ESC = re.compile(r'\\u\{([^}]*)\}')
HIDE = re.compile(r'\\x([0-9a-fA-F]{2})')
ASCII_LOWER = str.maketrans('ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz')

def as_is(cp):
    """rule 3: a character that a spelled comment writes as it is (and that a name may hold, the space aside)"""
    if 0x20 <= cp <= 0x7e:
        return True
    if cp < 0x80 or cp in FOUR:
        return False
    return unicodedata.category(chr(cp)) in ('Lu', 'Ll', 'Lt', 'Lm', 'Lo', 'Nd')

def rule1(s):
    """rule 1 in a string or a comment: the first character of each occurrence of a four word, in any capitalization, as \\xHH"""
    low = s.translate(ASCII_LOWER)
    out, i = [], 0
    while i < len(s):
        hit = next((w for w in WORDS if low.startswith(w, i)), None)
        if hit:
            out.append('\\x%02x' % ord(s[i]) + s[i + 1:i + len(hit)])
            i += len(hit)
        else:
            out.append(s[i])
            i += 1
    return ''.join(out)

def spell(s):
    """rule 3's spelling of a comment, then rule 1"""
    return rule1(''.join(ch if as_is(ord(ch)) else '\\u{%x}' % ord(ch) for ch in s))

def reason_text(r):
    t = ' ' + spell(r['code'])
    if 'detail' in r:
        t += ':' + spell(r['detail'])
    if 'at' in r:
        t += ' at %d' % r['at']
    if 'line' in r:
        t += ' line %d' % r['line']
    return t + ';'

def callable_marker(m, entry):
    """M6 (docs/naming.md, "Which methods" and "Default-argument markers (M6)"): a lifted marker method in S* has a function and no
    comment. By docs/ownership.md 5.1 and 8 its entry is then REJECTED with the one entry-only reason UNSUPPORTED_TYPE:<the marked
    parameter's descriptor>, without `at` or `line`; any other reason, own or the closure's, puts it outside S*, where it has no function."""
    marks = [p for p in m.get('params', []) if p.get('kind') == 'marker']
    rs = entry.get('reasons', [])
    return (len(marks) == 1 and len(rs) == 1 and rs[0]['code'] == 'UNSUPPORTED_TYPE' and rs[0].get('detail') == marks[0]['type']
            and 'at' not in rs[0] and 'line' not in rs[0])

def block(doc, manifest):
    """The comment block of Funs (naming.md, "Which methods"): the methods the lifter refused, with their reasons, then the methods the
    checker rejected, with the manifest's reasons, but a marker method in S* (it has a function); each list in the order of the
    document, each under its heading when it is not empty."""
    status = {m['id']: m for m in manifest['methods']}
    refused, rejected = [], []
    for m in doc['methods']:
        if 'refused' in m:
            refused.append('--   ' + spell(m['id']) + ':' + ''.join(reason_text(r) for r in m['refused']))
        elif status.get(m['id'], {}).get('status') == 'REJECTED' and not callable_marker(m, status[m['id']]):
            rejected.append('--   ' + spell(m['id']) + ':' + ''.join(reason_text(r) for r in status[m['id']]['reasons']))
    out = []
    if refused:
        out += [LIFTER] + refused
    if rejected:
        out += [CHECKER] + rejected
    return out

def funs_block(text):
    lines = text.split('\n')
    start = next((i for i, l in enumerate(lines) if l in (LIFTER, CHECKER)), None)
    if start is None:
        return []
    end = start
    while end < len(lines) and lines[end].startswith('--'):
        end += 1
    return lines[start:end]

def kinds(name, text):
    """(line number, line, spelled?) for each comment line of a module"""
    lines = text.split('\n')
    out, section = [], None
    for n, line in enumerate(lines, 1):
        if not line.lstrip().startswith('--'):
            section = None
            continue
        nxt = lines[n] if n < len(lines) else ''
        if line in (LIFTER, CHECKER):
            section = line
            spelled = False
        elif line.startswith('--   ') and section is not None:
            spelled = True   # either list (G1's phrase, 2c4ee3f0); before it, only the lifter's
        elif name == 'Types.lean' and nxt.startswith('structure '):
            spelled = True
        elif name == 'Bridge.lean' and nxt.startswith('def ') and '.«#fmt» ' in nxt:
            spelled = True
        else:
            spelled = False
        out.append((n, line, spelled))
    return out

def char_problems(name, text):
    out = []
    for n, line, spelled in kinds(name, text):
        for m in HIDE.finditer(line):
            rest = (chr(int(m.group(1), 16)) + line[m.end():]).translate(ASCII_LOWER)
            if m.group(1) != m.group(1).lower() or not any(rest.startswith(w) for w in WORDS):
                out.append('line %d: %s hides no four word as rule 1 writes it: %s' % (n, m.group(0), line.strip()[:160]))
        for m in ESC.finditer(line):
            h = m.group(1)
            if not spelled:
                out.append('line %d: the escape %s in a comment that the text gives no spelling (rule 3 names the comments that list the methods '
                           'refused by the lifter or rejected by the checker, and the binary-name lines of the structures and the formats; this line is '
                           'none of them): %s' % (n, m.group(0), line.strip()[:160]))
                continue
            try:
                cp = int(h, 16)
            except ValueError:
                cp = None
            if cp is None or h != '%x' % cp:
                out.append('line %d: the escape %s is not the code point in lowercase hexadecimal with no leading zeros: %s' % (n, m.group(0), line.strip()[:160]))
            elif as_is(cp):
                out.append('line %d: the escape %s of a character that rule 3 writes as it is: %s' % (n, m.group(0), line.strip()[:160]))
        for ch in line:
            if not as_is(ord(ch)):
                out.append('line %d: U+%04X %s written as it is, which rule 3 writes nowhere: %s' % (n, ord(ch), unicodedata.name(ch, '?'), line.strip()[:160]))
    return out

MODULES = ('Types.lean', 'Consts.lean', 'Funs.lean', 'Ir.lean', 'Tv.lean', 'Bridge.lean', 'Main.lean')
# M12-T4 (sets before the gate): the seven modules of docs/naming.md "The package"; Ir's comment line and Tv's records are comment lines
# of no spelled kind, judged as every other one (rule 3's characters): every golden's pass (2184 packages, 15288 modules, at M12-T4).
# docs/naming.md "The external template (M5)" (on main since M5-T2a): `achates lean` may hand JdkExternal_Template.lean over beside the
# seven modules, with a spelling of its own (`\\u{HEX}` upper case, every scalar outside U+0020-U+007E, a backslash doubled); rule 3 is not
# its rule, so it is left out here by name. Any other .lean file in a package is a failure.
TEMPLATE = 'JdkExternal_Template.lean'

def judge_package(pkg, rel, doc, manifest):
    """The two checks on one package: (line kinds and characters, every one of the seven modules) and (Funs' comment block, byte for byte)."""
    probs = []
    for f in sorted(os.listdir(pkg)):
        if f.endswith('.lean') and f not in MODULES and f != TEMPLATE:
            probs.append('%s/%s: a Lean file that is none of the seven modules of a package (docs/naming.md, "The package")' % (rel, f))
        if f in MODULES:
            text = open(os.path.join(pkg, f), encoding='utf-8').read()
            probs += ['%s/%s: %s' % (rel, f, p) for p in char_problems(f, text)]
    funs = os.path.join(pkg, 'Funs.lean')
    if doc is not None and os.path.isfile(funs):
        got, want = funs_block(open(funs, encoding='utf-8').read()), block(doc, manifest)
        if got != want:
            for i in range(max(len(got), len(want))):
                g = got[i] if i < len(got) else '(none)'
                w = want[i] if i < len(want) else '(none)'
                if g != w:
                    probs.append('%s/Funs.lean: the comment block differs from this reading at its line %d: golden %r, reading %r' % (rel, i + 1, g[:200], w[:200]))
                    break
    return probs

VECTORS = [   # (text, the spelling this reading gives): rule 3's spelling of a comment, then rule 1
    ('p.A#f(I)I', 'p.A#f(I)I'), ('p.Gone#m\ufffd()I', 'p.Gone#m\\u{fffd}()I'), ('\u00e9', '\u00e9'), ('\u0663', '\u0663'),
    ('\u00b2', '\\u{b2}'), ('\u2160', '\\u{2160}'), ('\u00a0', '\\u{a0}'), ('\U0001F600', '\\u{1f600}'), ('\u0301', '\\u{301}'),
    ('\t', '\\u{9}'), ('\x00', '\\u{0}'), ('\x7f', '\\u{7f}'), ('\u0085', '\\u{85}'), ('a b\\c', 'a b\\c'), ('\u017f', '\\u{17f}'),
    ('\u0131', '\\u{131}'), ('\u0130', '\\u{130}'), ('\u212a', '\\u{212a}'), ('x\u017forry', 'x\\u{17f}orry'),
    ('UnSafe\u00b7', '\\x55nSafe\\u{b7}'), ('getSORRY', 'get\\x53ORRY'), ('\u00ab\u00bb', '\\u{ab}\\u{bb}'), ('\U00010400', '\U00010400'),
]

def plants(top, fails):
    pkg = os.path.join(top, 'lean', 'assembler', 'java', 'spec', 'NamesDetailControl')
    funs = open(os.path.join(pkg, 'Funs.lean'), encoding='utf-8').read()
    doc = json.load(open(os.path.join(top, 'ir', 'assembler', 'java', 'spec', 'NamesDetailControl.ir.json'), encoding='utf-8'))
    man = json.load(open(os.path.join(top, 'manifest', 'assembler', 'java', 'spec', 'NamesDetailControl.manifest.json'), encoding='utf-8'))
    def run(text):
        got, want = funs_block(text), block(doc, man)
        return char_problems('Funs.lean', text) + ([] if got == want else ['block'])
    cases = [('U+FFFD written as it is', funs.replace('\\u{fffd}', '\ufffd', 1)),
             ('U+FFFD as an upper-case escape', funs.replace('\\u{fffd}', '\\u{FFFD}', 1)),
             ('U+FFFD as an escape with a leading zero', funs.replace('\\u{fffd}', '\\u{0fffd}', 1)),
             ('a letter written as an escape', funs.replace('#m\u00e9(', '#m\\u{e9}(', 1)),
             ('an escape in a comment that rule 3 does not name (the header line)', funs.replace('Do not edit.', 'Do not edit \\u{b7}.', 1)),
             ('a reason dropped from a refused line', funs.replace(' UNKNOWN_EXTERNAL:spec.Gone#m\\u{fffd}()I at 3;', '', 1)),
             ('a \\x that hides no four word', funs.replace('callLetter', '\\x63allLetter', 1))]
    for name, text in cases:
        if text == funs:
            fails.append('plant %s: nothing to change' % name)
        elif run(text):
            print('ok   plant %s: reported' % name)
        else:
            fails.append('plant %s: not reported' % name)
    if run(funs):
        fails.append('control: the golden itself is reported')
    else:
        print('ok   control: NamesDetailControl as committed is not reported')
    # M6-T3b's reviewer step: a marker helper in S* (review/M4's KRPair#copy$default) has a function, no comment; listing it is reported
    mpkg = os.path.join(top, 'lean', 'kotlinc', 'review', 'M4', 'KRejects')
    mfuns = open(os.path.join(mpkg, 'Funs.lean'), encoding='utf-8').read()
    mdoc = json.load(open(os.path.join(top, 'ir', 'kotlinc', 'review', 'M4', 'KRejects.ir.json'), encoding='utf-8'))
    mman = json.load(open(os.path.join(top, 'manifest', 'kotlinc', 'review', 'M4', 'KRejects.manifest.json'), encoding='utf-8'))
    helper = '--   review.KRPair#copy$default(Lreview/KRPair;IIILjava/lang/Object;)Lreview/KRPair;: UNSUPPORTED_TYPE:Ljava/lang/Object;;\n'
    anchor = '--   review.KRPt#<init>(ILreview/KRHold;)V:'
    if anchor not in mfuns or helper in mfuns:
        fails.append('plant a marker helper in S* listed as a comment: nothing to change in KRejects/Funs.lean')
    elif funs_block(mfuns.replace(anchor, helper + anchor, 1)) != block(mdoc, mman):
        print('ok   plant a marker helper in S* listed as a comment (KRejects, KRPair#copy$default): reported')
    else:
        fails.append('plant a marker helper in S* listed as a comment: not reported')
    if funs_block(mfuns) != block(mdoc, mman):
        fails.append('control: KRejects/Funs.lean as committed is reported')
    else:
        print('ok   control: KRejects as committed is not reported (its marker helper in S* has a function)')
    # G1 (round 2): the checker's list is spelled as the lifter's; the probe's line (run.sh, check 4) in a module of its own
    checker = 'import AchatesExec\n\n' + CHECKER + '\n--   spec.Comments#aliasDot\\u{b7}([[I[I)V: ALIAS_STORE;\n'
    got = char_problems('Funs.lean', checker)
    if got:
        fails.append('control: an escape in the checker\'s list is reported: %s' % got[0])
    else:
        print('ok   control: the escape \\u{b7} in the checker\'s list is not reported (G1)')
    bad = [(t, w, spell(t)) for t, w in VECTORS if spell(t) != w]
    for t, w, g in bad:
        fails.append('the spelling of %r: %r, wanted %r' % (t, g, w))
    if not bad:
        print('ok   the spelling of %d vectors (letters and Nd as they are; No, Nl, controls, marks, emoji, the four letters escaped; rule 1 after)' % len(VECTORS))

def pick(rels, count):
    """The gate's rule (M5-t0cost-f2): of the packages listed, the `count` whose SHA-256 of 'M5-F4:' and the path under the Lean goldens
    (UTF-8, '/' between names) is the smallest in unsigned byte order; every one when there are no more than `count`."""
    import hashlib
    if count is None or len(rels) <= count:
        return set(rels)
    return set(sorted(rels, key=lambda r: hashlib.sha256(('M5-F4:' + r.replace(os.sep, '/')).encode('utf-8')).digest())[:count])

def main():
    count = None
    if '--pick' in sys.argv:
        i = sys.argv.index('--pick')
        count = int(sys.argv[i + 1])
        del sys.argv[i:i + 2]
    args = [a for a in sys.argv[1:] if not a.startswith('--')]
    fails = []
    if '--probe' in sys.argv:
        pkg, doc, man = args
        for p in judge_package(pkg, os.path.basename(pkg), json.load(open(doc, encoding='utf-8')), json.load(open(man, encoding='utf-8'))):
            fails.append(p)
        lines = sum(1 for f in os.listdir(pkg) if f in MODULES for l in open(os.path.join(pkg, f), encoding='utf-8') if l.lstrip().startswith('--'))
        if not fails:
            print('ok   the probe package: %d comment lines, the comment block of Funs this reading\'s' % lines)
    else:
        top = args[0]
        lean = os.path.join(top, 'lean')
        modules = lines = blocks = 0
        listed = [(dp, os.path.relpath(dp, lean), fn) for dp, dn, fn in sorted(os.walk(lean)) if 'Funs.lean' in fn]
        picked = pick([rel for _, rel, _ in listed], count)
        jmodules = jblocks = 0
        for dp, rel, fn in listed:
            comp, stem = rel.split(os.sep, 1)
            irp = os.path.join(top, 'ir', comp, stem + '.ir.json')
            mp = os.path.join(top, 'manifest', comp, stem + '.manifest.json')
            has = os.path.isfile(irp) and os.path.isfile(mp)
            blocks += has
            modules += sum(1 for f in fn if f in MODULES)
            if rel not in picked:
                continue   # the gate's rule: counted by its names, not read
            doc = man = None
            if has:
                doc, man = json.load(open(irp, encoding='utf-8')), json.load(open(mp, encoding='utf-8'))
                jblocks += 1
            for f in fn:
                if f in MODULES:
                    jmodules += 1
                    lines += sum(1 for l in open(os.path.join(dp, f), encoding='utf-8') if l.lstrip().startswith('--'))
            fails += judge_package(dp, rel, doc, man)
        if count is not None:
            print('packages listed %d, picked %d by the gate\'s rule' % (len(listed), len(picked)))
        if modules < 8000 or blocks < 1600:
            fails.append('only %d Lean modules and %d comment blocks with an IR and a manifest golden under %s' % (modules, blocks, top))
        if not fails and len(picked) == len(listed):
            print('ok   rules 1 and 3 on every comment line of %d Lean golden modules (%d comment lines), and %d comment blocks of Funs '
                  'regenerated byte for byte' % (modules, lines, blocks))
        elif not fails:
            print('ok   rules 1 and 3 on every comment line of the %d Lean golden packages the gate\'s rule picks (%d modules, %d comment lines), '
                  'and their %d comment blocks of Funs regenerated byte for byte; %d packages listed (%d modules, %d blocks)'
                  % (len(picked), jmodules, lines, jblocks, len(listed), modules, blocks))
        if '--plant' in sys.argv:
            plants(top, fails)
    for f in fails:
        print('FAIL ' + f)
    sys.exit(1 if fails else 0)

main()
