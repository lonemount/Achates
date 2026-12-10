"""Random documents: the checker, then heap against model on the accepted methods. usage: python3 fuzz.py FIRST_SEED COUNT [INPUTS]"""
import sys, random, collections
from gen import gen_doc
import own, diffrun

def main():
    first = int(sys.argv[1]); count = int(sys.argv[2]); n_in = int(sys.argv[3]) if len(sys.argv) > 3 else 8
    tot = collections.Counter(); reasons = collections.Counter(); findings = []
    for seed in range(first, first + count):
        d = gen_doc(seed)
        try:
            D, res, acc, fs = diffrun.run_doc(d, random.Random(seed), n_in)
        except Exception as e:
            print('seed', seed, 'EXCEPTION', repr(e)[:300]); raise
        tot['methods'] += len(res); tot['accepted'] += acc
        for r in res.values():
            if r.status == 'REJECTED':
                for c, _, _ in r.reasons: reasons[c] += 1
            else:
                if r.writes: tot['accepted_with_writes'] += 1
                if r.kind == 'fresh': tot['accepted_fresh_result'] += 1
                if getattr(r, 'closed_world', False): tot['accepted_cw'] += 1
                if getattr(r, 'names_leaf', False): tot['accepted_names_leaf'] += 1
                if getattr(r, 'names_leaf', False) and not getattr(r, 'has_cha', False): tot['accepted_leaf_only'] += 1
        for mid, f in fs: findings.append((seed, mid, f))
    print(dict(tot)); print('reasons:', dict(reasons)); print('runs with an object of a subclass:', dict(diffrun.STATS))
    print('findings:', len(findings))
    seen = set()
    for seed, mid, f in findings:
        key = (mid.split('#')[1][:3], f[:30])
        print('seed', seed, mid, f[:400]); 
        if len(seen) > 12: break
        seen.add(key)
    return len(findings)
if __name__ == '__main__': sys.exit(1 if main() else 0)
