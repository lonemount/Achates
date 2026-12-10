"""The method ids (docs/ir-spec.md: <Class>#<name><descriptor>) of the classes named, from `javap -p -s` output on stdin; one per line,
in the class file's order. Not product code. usage: javap -p -s -cp <dir> <class>... | python3 ids.py"""
import re, sys

cls = None
pending = None
for line in sys.stdin:
    m = re.match(r'^(?:public |final |abstract |\w+ )*(?:class|interface) ([\w.$]+)', line)
    if m and not line.startswith(' '):
        cls = m.group(1)
        continue
    s = line.strip()
    if s.startswith('descriptor:') and pending is not None:
        print('%s#%s%s' % (cls, pending, s.split(':', 1)[1].strip()))
        pending = None
        continue
    pending = None
    if '(' in s and cls:
        head = s.split('(', 1)[0].split()[-1]
        pending = '<init>' if head == cls else ('<clinit>' if head == '{}' else head)
