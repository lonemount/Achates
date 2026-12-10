#!/usr/bin/env python3
"""Write a manifest that understates `first`'s preconditions.

  weaken_manifest.py <in manifest> <out manifest>

Drops nonnull(p0) and unshared(p0) from the ACCEPTED row of
`review.WordsAudit#first([I)I`, leaving only the global words. This is the
manifest an attacker ships to pair with the `sunfold` document: it matches the
weak twin that smart unfolding evaluates, not the strong kernel value of `doc`.
A faithful words audit (one that reads the kernel term) computes the strong
`Sem.expectedWords` and refuses this manifest.
"""
import json
import sys

m = json.load(open(sys.argv[1]))
for method in m['methods']:
    if method['id'] == 'review.WordsAudit#first([I)I':
        method['assumes'] = [w for w in method['assumes']
                             if not (w.startswith('nonnull(') or w.startswith('unshared('))]
json.dump(m, open(sys.argv[2], 'w'), indent=2)
