"""The table of the own probes (tools/F4Own.java): for each method and each variant (the product, and each own patch planted by
tools/Plant4.java), the verdict with its reason codes, or ACCEPT with the manifest's `writes`. Not product code. The same table of the
static-table probes (tools/Statics4.java, the methods `p.S#...` of each variant's stat.manifest.json) is table(work, variants, STAT).

usage: owntable.py <plant work dir> <variant>...          prints the table (tab-separated, a header line first)"""
import json, os, sys


def cell(x):
    if x['status'] == 'ACCEPTED':
        return 'ACCEPT w=' + (','.join(x['writes']) or '-')
    codes = sorted({r['code'] for r in x.get('reasons', [])})
    return 'REJECT ' + ','.join(codes)


OWN = ('own.manifest.json', 'review.F4Own#')
STAT = ('stat.manifest.json', 'p.S#')


def table(work, variants, which=OWN):
    cols = []
    for v in variants:
        m = json.load(open(os.path.join(work, v, which[0])))
        cols.append({x['id'].split('#', 1)[1]: cell(x) for x in m['methods'] if x['id'].startswith(which[1])})
    rows = ['method\t' + '\t'.join(variants)]
    for k in cols[0]:
        rows.append(k + '\t' + '\t'.join(c.get(k, '?') for c in cols))
    return rows


if __name__ == '__main__':
    print('\n'.join(table(sys.argv[1], sys.argv[2:])))
