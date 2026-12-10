#!/usr/bin/env python3
"""Expand only F3/F4 list definitions, then compare each changed golden to the given revision."""
from pathlib import Path
import re
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[3]
REV = sys.argv[1] if len(sys.argv) > 1 else '0f0fd066c'
NAME = r'«#(?:statements|cases|outlines|locals|fields|classes)[^»]*part[0-9]+»'
DEFINITION = re.compile(r'\ndef (' + NAME + r') : _root_\.List ([^\n]+) :=\n  ([^\n]+)\n')
FLATTEN = re.compile(r'\(_root_\.List\.flatten \[(' + NAME + r'(?:, ' + NAME + r')*)\]\)')


def expand(text):
    definitions = {m[1]: m[3] for m in DEFINITION.finditer(text)}
    cache = {}

    def definition(name):
        if name not in cache:
            cache[name] = rewrite(definitions[name])
        result = cache[name]
        assert result.startswith('[') and result.endswith(']'), name
        return result

    def rewrite(term):
        out = []
        i = 0
        while i < len(term):
            if term[i] == '"':
                end = i + 1
                while term[end] != '"':
                    end += 2 if term[end] == '\\' else 1
                out.append(term[i:end + 1])
                i = end + 1
                continue
            match = FLATTEN.match(term, i)
            if match:
                names = match[1].split(', ')
                out.append('[' + ', '.join(definition(n)[1:-1] for n in names if definition(n) != '[]') + ']')
                i = match.end()
                continue
            match = re.match(NAME, term[i:]) if term[i] == '«' else None
            if match and match[0] in definitions:
                out.append(definition(match[0]))
                i += match.end()
                continue
            out.append(term[i])
            i += 1
        return ''.join(out)

    return rewrite(DEFINITION.sub('', text))


paths = subprocess.check_output(['git', 'diff', '--name-only', REV, '--', 'tests/fixtures/expected'], cwd=ROOT, text=True).splitlines()
for path in paths:
    assert path.endswith('/Ir.lean'), 'unrelated golden: ' + path
    before = subprocess.check_output(['git', 'show', REV + ':' + path], cwd=ROOT, text=True)
    after = (ROOT / path).read_text()
    assert expand(before) == expand(after), 'expanded term differs: ' + path
    print(path + ': expansion equals ' + REV)
print(f'{len(paths)} changed goldens, all expanded terms equal {REV}')
