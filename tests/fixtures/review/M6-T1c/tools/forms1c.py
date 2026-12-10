"""forms1c.py <label> <ir.json>: one line per method of the document, in its order: `<label> <id> | lifted <statement kinds>` (the
body's top-level statement kinds, `check.nonnull` among them) or `<label> <id> | refused <code>[:<detail>]@<at> ...` (every reason)."""
import json, sys

label = sys.argv[1]
d = json.load(open(sys.argv[2]))
for m in d['methods']:
    if 'refused' in m:
        rs = ' '.join(r['code'] + (':' + r['detail'] if 'detail' in r else '') + ('@' + str(r['at']) if 'at' in r else '')
                      for r in m['refused'])
        print(f"{label} {m['id']} | refused {rs}")
    else:
        print(f"{label} {m['id']} | lifted {','.join(s['k'] for s in m['body'])}")
