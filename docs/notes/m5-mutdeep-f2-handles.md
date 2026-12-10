# M5-mutdeep-f2: a handle that names a path without reading its bytes

Architect, 2026-10-14, on `fd6d132d`. Evidence for the fourteenth note to the fourth amendment
(`plan/M5-tasks.md`; decision "M5-mutdeep-f2, step 1, a handle that names a path without reading its bytes").
The builder's stop: K0's first A/t0 listing has two `other` rows, `NativeDomain.grant`'s `O_PATH|O_CLOEXEC`
opens of `/.dockerenv` and `/__cacert_entrypoint.sh`.

`m5-mutdeep-f2-handles/probe.sh` (31 s; output in `probe.out`, paths masked) compiles the head's
`NativeDomain`, `NativeTrace`, `TraceRecord` and `TraceKinds` beneath `build/m5-f2-handles`, and a copy of
`TraceKinds` with the note's Φ1 inserted (one line, beside the directory rule). It runs no achates command
and no Gradle, and opens nothing beneath the session store.

- `plants`: `handles.py` under the head's tracer, alone (0.4 s). Handles on `/`'s regular files (found by
  listing), the worktree's source text, a checkout file, a checkout directory, a store entry, the session
  store's stand-in and a file beside the tracer's record, each followed by a read through it (a reopen of
  `/proc/self/fd/<n>`, an `openat` beneath the directory handle) and an exec through a handle. Each read
  is a row naming the object: the reopen of `docs/testing.md` has real path `docs/testing.md`, type
  regular file. Judged by the head's rule and by Φ1, under K0's table and `ClassFiles`' table.
- `domain`: the helper on `/usr/bin/true` under the tracer, in K (d)'s form (the session store denied:
  30 handles, `/`'s and `/cache`'s entries and the write grants) and in the pass's form (nothing denied,
  `/tmp` granted: 25 handles, `/`'s entries and the write grants). Both hold the two root files; the head's rule gives 2 differences, Φ1 none.
- `calls`: `io_uring_setup`, `open_tree` and `open_by_handle_at` are refused (`EPERM`) in this container;
  `read` on an `O_PATH` descriptor is `EBADF`; its `fdinfo` flags hold `O_PATH`.
- `k0`: the builder's retained trace streamed from its `.xz` (never written out), judged as
  `K0.judgeTrace` configures it. The head's rule reproduces `rejudge.log` exactly (2 differences);
  Φ1 gives 0. The record: 3,655,710,602 bytes, 54,112 rows, 839 processes, mean row 67,558 bytes,
  longest 349,606; the two argv columns are 99.62 % of the bytes; no `openat2` row; 31 handle rows
  (`NativeDomain`'s 30 and one refused `O_PATH|O_DIRECTORY` probe by `cp`).

Read only, besides: base T's retained record at `b2e7968c`
(`m5-mutdeep-f2-domain-data/j10-T5Repair/series/base/opens.tsv.gz`): 191 handle rows (175 of directories,
10 of the two root files from `MutationDomainTest`'s grants, 6 other), and two `openat2` rows, the
tracer's own cases, flags 0. Round 18's `m5-mutdeep-f2-r18/probes18.out` lists the two root files under
`directories` in K0's listing, K1, K2 and K4 (:868, :948, :1027, :1110), by `kinds18.py`'s handle clause.
`git show c9d54118:mutation/TraceKinds.java` has the clause (`O_DIRECTORY|O_PATH` or a directory now);
`f1acd332` replaced it with the row's type.
