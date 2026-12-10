#!/usr/bin/env python3
"""Reviewer tool for M6-T2f, round 1 (docs/reviews/M6-T2f.md). Usage: edits2f.py <ir.json of N2f> <out.json>
Writes an edited copy of the assembler document of probes/N2f.asm, one edit per method, and prints one line per edit:
<rule> TAB <method id> TAB <JSON pointer of the node> TAB <what>. 10g: "B/S constructor arguments ... are proved in range by 3.2.3 ...
a narrow argument without the proof fails V-JDK-2"; 3.2.3 rules 2, 4, 6 and 7 read independently of the lifter's CallRanges."""
import json, sys
d = json.load(open(sys.argv[1], encoding='utf-8'))
m = {x['id']: x for x in d['methods']}
def body(i):
    return m['review2f.N#' + i]['body']
def edit(i, rule, at, fn, what):
    fn()
    print('%s\treview2f.N#%s\t%s\t%s' % (rule, i, at, what))
def swap():
    b = body('b2s(I)I')
    b[0]['value']['target'] = 'kotlin.UShort#constructor-impl(S)S'
    b[0]['value']['args'][0]['op'] = 'i2s'
    b[1]['value']['target'] = 'kotlin.UByte#constructor-impl(B)B'
edit('b2s(I)I', 'V-JDK-2', '/body/1/value/args/0', swap, "rule 6: the UShort row's S result as the UByte row's argument")
edit('mask127(I)I', 'V-JDK-2', '/body/0/value/args/0', lambda: body('mask127(I)I')[0]['value']['args'][0]['right'].__setitem__('value', '255'),
     'rule 4: iand 255 as the UByte row\'s argument')
edit('mask32767(I)I', 'V-JDK-2', '/body/0/value/args/0',
     lambda: body('mask32767(I)I')[0]['value']['args'][0]['right'].__setitem__('value', '65535'), 'rule 4: iand 65535 as the UShort row\'s argument')
edit('orNeg(I)I', 'V-JDK-2', '/body/0/value/args/0', lambda: body('orNeg(I)I')[0]['value']['args'][0]['left'].__setitem__('op', 'i2c'),
     'rule 3 with rule 2: ior of an i2c and -128 as the UByte row\'s argument')
edit('fieldB(Lreview2f/F;)I', 'V-JDK-2', '/body/2/value/args/0',
     lambda: body('fieldB(Lreview2f/F;)I')[1]['value']['place'].__setitem__('name', 'c'), 'rule 7: a C field read as the UByte row\'s argument')
edit('shortArr([S)I', 'ok', '-', lambda: None, 'rule 7: an S element as the UShort row\'s argument (unedited)')
edit('retS(I)S', 'ok', '-', lambda: None, "rule 6: the UByte row's B result as the UShort row's argument (unedited)")
json.dump(d, open(sys.argv[2], 'w', encoding='utf-8'))
