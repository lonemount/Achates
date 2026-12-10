# M5-mutdeep-f2: evidence a later check reads that an earlier cleanup removes (architect, 2026-10-14)

The record for the fourth note of 2026-10-14 to the fourth amendment (`plan/M5-tasks.md`) and decision "M5-mutdeep-f2, step 1, evidence a later check reads after an earlier cleanup". It answers the builder's stop at `0775327e` (`STATUS.md`, "Needs a human": "J2's comparison runs after the delegated records have been deleted").

## The probe

`m5-mutdeep-f2-retain/probe.py`, run as `python3 -B docs/notes/m5-mutdeep-f2-retain/probe.py "$PWD"` from the worktree at `0775327e`, 2026-10-14 about 05:50 UTC, 5.8 s. Its output is `m5-mutdeep-f2-retain/probe.out`.

- **It reads** the builder's committed base-T record (`m5-mutdeep-f2-domain-data/j10-trace/base-T-opens.tsv.gz`, git blob `9280dbcc`), and it stats each row's real path now.
- **It writes** nothing.
- **It runs** no Gradle, no test and no tracer.
- **Its readings** of delegations, memberships and owner rows are `TraceRecord.verifyDelegations`' reading as built: membership by the owner's `delegate-member` and `delegate-remove` rows, from `delegate-start` on, in record order.

## What it measured

**A. The delegations.**
- The owner's record has 243,943 lines and 295,977,474 bytes. It names 40 delegations, and every one has its last membership removed: an end.
- The owner's rows for the 40 trees total 4,854 rows and 4,335,578 bytes, from 3 to 546 rows per tree. A copy of every delegated record therefore costs about 4.3 MB beside a 296 MB owner record.
- The records' parents:
  - 21 beneath `/tmp/catalog-structure-*`: the self-test's `RunCatalog.structuralChecks`, which removes its whole directory in `finally`;
  - 19 beneath `/tmp/junit*`: the tracer cases' `@TempDir`, which JUnit removes.

**B. Who opened a delegated record, and how.**
- 161 traced opens of a record's path came after its `delegate` marker. All 161 are read-only: no write access mode, no `O_CREAT`, `O_TRUNC` or `O_APPEND`, and no `creat`.
- 121 of them came after the record's end. All 40 records were read after their end: the check's own reading of its finished record.
- So on the head, the owner is the one writer of every delegated record.

**C. A row's file type, read after the run.** `TestReads.kind` and `hostKind`, and `TraceKinds.kind`, call `Files.isDirectory` on the row's real path when they judge. For T that is after the run and after every cleanup; for item 14, after the check's command has ended.
- 739 successful `O_DIRECTORY` opens by worker descendants name a path that is gone now: `/proc` 353, `/tmp/junit*` 174, `/tmp/hsperfdata_*` 114, `/tmp/catalog-structure-*` 98.
  - Each was a directory at its open (`O_DIRECTORY` fails on anything else), and T judges it as a file at its place.
  - All lie in N1 places, so on the head they move counts between N1's kinds and N2, never a row's colour.
- 56,373 other successful opens name a path that is gone now. For these the row cannot say what the object was.
- 1,842 opens without `O_DIRECTORY` name a path that is a directory now: `/cache` 1,256, the checkout's `frontend/` 260, `conformance/` 249, `lean/` 34, `mutation/` 18, its root 10, `/`, `/var` and `/var/tmp` 5 each.
  - T judges them N2 when not listed, by a stat after the run.
  - Nothing on the head replaces a file by a directory, so these were directories at the open too. But that is a fact about today's tests, not a property of T.

**D. The second note's class on base T** (a writer other than the producing task, in a directory a test task declares or reads through the class path): no worker descendant opened anything beneath the checkout with a write flag. That covers `mutation/`, `conformance/cases/`, the install, `bin/`, and every module's `build/classes`, `build/resources` and `build/libs`. This agrees with T1's record of `c9d54118`.

## Where the gate's rows live

`scripts/gate.sh` keeps a tier's rows in `$CONTROL/records`, a `mktemp -d` directory:
- `record`, line 98, writes the rows;
- `render_records`, from line 118, prints the table;
- line 606 removes the directory at the tier's end.

So after a `make t0` or a `make gate`, the only form of its rows is the table it printed.

C1's step 2, the third and whole run, is recorded on `main` as `docs/runs/C1-deep-3.log`: its printed table, 293 rows.

## What the CLI's hit records are

`MutationHits.Trace` writes `mutation-hit`, `mutation-unit` and `mutation-read` lines to the `PrintWriter` it is given. That writer is the command's own standard error (`ConformanceCommand.java`:184, `DiffCommand.java`:233, `EvidenceCommand.java`:148 and :160). A caller that captures the stream keeps them. No file is involved that a cleanup could remove.
