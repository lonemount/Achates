# M5-mutdeep-f2: a traced process opening the tracer's own evidence (architect, 2026-10-14)

The evidence for the fifth note of 2026-10-14 to the fourth amendment (`plan/M5-tasks.md`;
decision "M5-mutdeep-f2, step 1, the tracer's own evidence"), after the builder's stop at
`f1acd332`.

## The probe

`probe.py` reads only the builder's committed base-T record,
`docs/notes/m5-mutdeep-f2-domain-data/j10-V/`: T's owner record (`base-T-opens.tsv.gz`) and the
41 measured copies (`base-T-copies.tgz`). It writes nothing. Run once after its last edit, from
the worktree's root, as `python3 -B docs/notes/m5-mutdeep-f2-evidence/probe.py`: exit 0,
1.2 s wall. Output: `probe.out`.

## What it shows

- **A.** T's record has 248,160 rows, 41 delegations and 41 copy rows, all in one copies'
  directory beside the record.
- **B.** Every traced open beneath T's scratch (`/var/tmp/m5-f2-v-T.MeovzwKW/T.UmG9rV5D`): 24, all
  `openat` read-only, all by worker descendants, all of three copies. That is 12 opens of 56864's
  copy, 8 of 56828's and 4 of 56792's. No open of T's record, model, copies' directory or any
  other file there.
  - These are J1's three-level case (`MutationNativeTraceTest`), whose records are delegated
    under T. Its `delegationChecked` reads each copy that a record's copy rows name, four times:
    `Files.newInputStream`, `TraceRecord.read`, `Files.readAllLines` and `Files.mismatch`.
    `top.trace` names 3 copies, `outer.trace` 2 and `middle.trace` 1.
- **C.** In the 41 copies (the delegated records' bytes):
  - 10 copy rows inside delegated records. They are written by `NativeTrace.retain`'s loop over
    `delegation.enclosing` (`mutation/NativeTrace.java`:146).
  - 701 membership rows of a tree that has no marker in the record, in 7 records. Each is an
    enclosing tree's row in an inner record. They are written by `NativeTrace.membership`'s
    loop over every started delegation (`:152`).
  - No row of a check's tree opens its own record.
  - 20 opens of one record by another record's tree, two per nested level, all read-only, all in
    JUnit's scratch. These are D2's protocol: the helper reads its header, and the delegating
    tracer waits for the end row.
  - Item 14's 21 records (beneath `/tmp/catalog-structure-*`) hold no nested marker.
- **D.** No two delegations are alive at once unless one encloses the other: 10 nested pairs, 0
  others. So on the head, the membership rows that C finds come from enclosing trees only.

## Read from the code (`f1acd332`)

- `RunCatalog.structuralCommand` (`mutation/RunCatalog.java`:1615) makes each check's record in
  the check's `TMPDIR` (`owner/env/tmp`). That is the directory every check is given to write,
  and it lies beneath item 14's `scratch` kind, which covers the whole `catalog-structure-*`
  directory. Earlier checks' records stay there until the `finally`.
- `TestReads.kind` decides `/tmp` as N1 and `/var/tmp` as red (but D and `/var/tmp` itself) by
  place. It has no rule for T's own scratch.
- `test-reads.sh` takes any existing parent.
