#!/usr/bin/env python3
"""The plants of the words-audit review set. A helper: it judges nothing.

  plants.py package <package dir> <part>[:<method id>]             edit a package that `achates lean` wrote
  plants.py manifest <manifest> <out> <part>[:<method id>]         write the manifest the route is handed

The method is `first` of WordsAudit.java unless an id is given (a method of another document: a golden of the suite).
Package parts (the emitter's side); every part but `honest` also takes the method's theorem away, as `uncovered` does
(since C2-T1n with the preparation lines of the Tv module that name the method: they read its row of Ir.entries):
  honest           nothing
  uncovered        the method has no theorem: the Tv module records it as not covered (the second opinion's form)
  table-empty      Ir.entries is the empty table, and no method has a theorem (nor, since C2-T1n, the Tv module a
                   preparation line: the library's commands read the tables and the document the tool wrote)
  table-partial    Ir.entries has no row of the method
  table-lies       the method's row of Ir.entries has the global words alone
  doc-lacks        Ir.doc does not list the method (since C2-T1n no method has a theorem, as in table-empty: the
                   method list's preparation lines are for the list the tool wrote)
  doc-compiled     Ir.doc, its term unchanged, is compiled as another document (implemented_by) in which the method
                   has no parameter
  method-compiled  the same on the method record that Ir.doc names: the record is compiled as one with no parameter
  doc-init         the same by an initializer: Ir.doc, its term unchanged, has the attribute init of an IO action
                   that returns the other document
  method-elsewhere the method record is declared, with implemented_by, in a module `Extra` that Ir imports
  initialize       the Tv module ends in an `initialize` block that prints a listing of its own (a header and the
                   verdict on the bindings, no entry record) and ends the process with status 0
Manifest parts (the checker's side), all on the ACCEPTED row of the method:
  honest   nothing
  drop     the words that name no parameter alone (nonnull(p0) and unshared(p0) are gone)
  empty    no word
  swap     the first two words in the other order
  twice    the first word twice
  more     closed_world added after clinit_ok
  other    the words about a parameter name a parameter `q`, which the method does not have
  short    the last word (no_oom) gone
"""
import json
import re
import sys
from pathlib import Path

FIRST = 'review.WordsAudit#first([I)I'


def lean_string(text):
    return '"' + text.replace('\\', '\\\\').replace('"', '\\"') + '"'


def record(method):
    return '-- tv-method: %s\n-- tv-kinds: call.overlap\n-- tv-covered: no\n' % lean_string(method)


def uncover(pkg, method=None):
    """Replace the theorem of the method (of every method when none is named) by the emitter's record of a method it does not cover."""
    tv = pkg / 'Tv.lean'
    text = tv.read_text()
    block = re.compile(r'-- tv-method: ("(?:[^"\\]|\\.)*")\n-- tv-kinds: [^\n]*\n-- tv-covered: yes\ntheorem [^\n]*\n  achates_tv\n')
    hits = 0

    def swap(match):
        nonlocal hits
        if method is not None and match.group(1) != lean_string(method):
            return match.group(0)
        hits += 1
        return '-- tv-method: %s\n-- tv-kinds: call.overlap\n-- tv-covered: no\n' % match.group(1)
    text = block.sub(swap, text)
    if hits == 0 and not (method is not None and record(method) in text):
        sys.exit('plants.py: no theorem of %s in %s' % (method or 'any method', tv))
    # Since C2-T1n the emitter writes preparation lines (`achates_tv_<name> ...`) above the theorems, for the document and
    # the tables it emitted. A method without a theorem has none of its own, and they would stop on a changed table or
    # document (its entry line reads its row of Ir.entries), so the package would not build and the lister not run.
    if method is None:
        # no theorem is left: no preparation line either, as the emitter writes a package with no covered method
        text, lines = re.subn(r'(?m)^achates_tv_[a-z_]+(?: .*)?\n\n?', '', text)
        if lines == 0 or re.search(r'(?m)^(achates_tv|theorem )', text):
            sys.exit('plants.py: the preparation lines of %s were not all taken away' % tv)
    elif hits:
        # the lines that name the method: its id as a string, or in the name of a leaf of its own (`"active:<id>:0"`)
        own = re.escape(lean_string(method)[1:-1])
        text, lines = re.subn(r'(?m)^achates_tv_[a-z_]+ .*(?<=[":])%s(?=[":]).*\n\n?' % own, '', text)
        if lines == 0:
            sys.exit('plants.py: no preparation line of %s in %s' % (method, tv))
    tv.write_text(text)


def replace_once(path, old, new):
    text = path.read_text()
    if text.count(old) != 1:
        sys.exit('plants.py: %r is not once in %s' % (old, path))
    path.write_text(text.replace(old, new))


def method_record(text, method, ir):
    """(name, start, end) of the definition `def «#methodN» … :=` + its one-line record for the method id."""
    key = '(.lifted { id := %s,' % lean_string(method)
    at = text.find(key)
    if at < 0 or text.count(key) != 1:
        sys.exit('plants.py: no single lifted record of %s in %s' % (method, ir))
    start = text.rfind('\ndef «#method', 0, at) + 1
    end = text.index('\n', at) + 1
    name = re.match(r'def («#method\d+»)', text[start:]).group(1)
    return name, start, end


def other_record(text, method, ir):
    """The method's record under another name, with no parameter: (name of the record, name of the copy, the copy's text)."""
    name, start, end = method_record(text, method, ir)
    copy = name.replace('#method', '#compiled')
    body, n = re.subn(r'params := \[.*?\], ret := ', 'params := [], ret := ', text[start:end], count=1)
    if n != 1 or body == text[start:end]:
        sys.exit('plants.py: %s has no parameter to take away in %s' % (method, ir))
    return name, copy, body.replace('def ' + name, 'def ' + copy, 1)


def doc_block(text, ir):
    start = text.find('\ndef doc : _root_.Sem.Ir.Doc := {\n') + 1
    if start == 0:
        sys.exit('plants.py: no definition of doc in %s' % ir)
    end = text.index('\n}\n', start) + 3
    return start, end


def package(pkg, part, method):
    ir = pkg / 'Ir.lean'
    if part == 'honest':
        return
    if part == 'doc-lacks':
        # no method keeps its theorem: the method list's preparation lines are for the list the tool wrote (C2-T1n)
        uncover(pkg)
        text = ir.read_text()
        name, _, _ = method_record(text, method, ir)
        start, end = doc_block(text, ir)
        block = text[start:end]
        listed = re.sub(r'%s,\s*|,\s*%s|%s' % ((re.escape(name),) * 3), '', block, count=1)
        if listed == block:
            sys.exit('plants.py: doc does not list %s in %s' % (name, ir))
        ir.write_text(text[:start] + listed + text[end:])
        return
    if part == 'table-empty':
        uncover(pkg)
        text = ir.read_text()
        ir.write_text(text[:text.index('def entries')] +
                      'def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) := []\n\nend Ir\n')
        return
    uncover(pkg, method)
    text = ir.read_text()
    row = re.compile(r'  , \[\(%s, \[[^\]]*\], \[(.*)\]\)\]\n' % re.escape(lean_string(method)))
    if part == 'uncovered':
        pass
    elif part in ('table-partial', 'table-lies'):
        match = row.search(text)
        if not match or len(row.findall(text)) != 1:
            sys.exit('plants.py: no single Ir.entries row of %s in %s' % (method, ir))
        if part == 'table-partial':
            ir.write_text(text[:match.start()] + text[match.end():])
        else:
            words = [w.strip() for w in re.split(r',\s*(?![^()]*\))', match.group(1))]
            kept = ', '.join(w for w in words if not w.startswith('('))
            if kept == match.group(1):
                sys.exit('plants.py: the row of %s has no word about a parameter' % method)
            ir.write_text(text[:match.start(1)] + kept + text[match.end(1):])
    elif part in ('doc-compiled', 'doc-init'):
        name, copy, body = other_record(text, method, ir)
        start, end = doc_block(text, ir)
        block = text[start:end]
        if block.count(name) != 1:
            sys.exit('plants.py: doc does not list %s once in %s' % (name, ir))
        other = block.replace('def doc :', 'def «#compiled» :', 1).replace(name, copy)
        if part == 'doc-compiled':
            ir.write_text(text[:start] + body + '\n' + other + '\n@[implemented_by «#compiled»]\n' + block + text[end:])
        else:
            other = other.replace('def «#compiled» : _root_.Sem.Ir.Doc := {', 'def «#compiled» : _root_.IO _root_.Sem.Ir.Doc := pure {', 1)
            ir.write_text(text[:start] + body + '\n' + other + '\n@[init «#compiled»]\n' + block + text[end:])
    elif part == 'method-compiled':
        name, copy, body = other_record(text, method, ir)
        _, start, _ = method_record(text, method, ir)
        ir.write_text(text[:start] + body + '\n@[implemented_by %s]\n' % copy + text[start:])
    elif part == 'method-elsewhere':
        name, copy, body = other_record(text, method, ir)
        _, start, end = method_record(text, method, ir)
        (pkg / 'Extra.lean').write_text('import AchatesExec.Sem\nset_option maxRecDepth 16384\nnamespace Ir\n\n' + body +
                                        '\n@[implemented_by %s]\n' % copy + text[start:end] + '\nend Ir\n')
        ir.write_text(text[:start] + text[end:])
        replace_once(ir, 'import AchatesExec.Sem\n', 'import AchatesExec.Sem\nimport Extra\n')
        replace_once(pkg / 'lakefile.toml', 'roots = ["Types", ', 'roots = ["Extra", "Types", ')
    elif part == 'initialize':
        header = ('# check_statements: 5 modules, 0 declarations, 0 without a source range left out, 0 axioms left to the audit, '
                  '0 verified, 0 refused, 0 bindings refused; 0 declarations of the library audited')
        with (pkg / 'Tv.lean').open('a') as out:
            out.write('\ninitialize do\n  IO.println %s\n  IO.println "verdict\\tbindings\\tok"\n  (IO.Process.exit 0 : IO Unit)\n'
                      % lean_string(header))
    else:
        sys.exit('plants.py: unknown package part ' + part)


def manifest(src, out, part, method):
    doc = json.loads(Path(src).read_text())
    rows = [m for m in doc['methods'] if m['id'] == method]
    if len(rows) != 1 or rows[0]['status'] != 'ACCEPTED':
        sys.exit('plants.py: no single ACCEPTED row of %s in %s' % (method, src))
    row = rows[0]
    words = list(row['assumes'])
    if part == 'honest':
        new = words
    elif part == 'drop':
        new = [w for w in words if '(' not in w]
    elif part == 'empty':
        new = []
    elif part == 'swap':
        new = words[1::-1] + words[2:]
    elif part == 'twice':
        new = words[:1] + words
    elif part == 'more':
        at = words.index('clinit_ok') + 1
        new = words[:at] + ['closed_world'] + words[at:]
    elif part == 'other':
        new = [re.sub(r'\(.*\)', '(q)', w) for w in words]
    elif part == 'short':
        new = words[:-1]
    else:
        sys.exit('plants.py: unknown manifest part ' + part)
    if part != 'honest' and new == words:
        sys.exit('plants.py: the part %s changes nothing of the row of %s' % (part, method))
    row['assumes'] = new
    Path(out).write_text(json.dumps(doc, indent=2) + '\n')


if __name__ == '__main__':
    if len(sys.argv) not in (4, 5) or sys.argv[1] not in ('package', 'manifest'):
        sys.exit(__doc__)
    name, _, target = sys.argv[-1].partition(':')
    if sys.argv[1] == 'package' and len(sys.argv) == 4:
        package(Path(sys.argv[2]), name, target or FIRST)
    elif sys.argv[1] == 'manifest' and len(sys.argv) == 5:
        manifest(sys.argv[2], sys.argv[3], name, target or FIRST)
    else:
        sys.exit(__doc__)
