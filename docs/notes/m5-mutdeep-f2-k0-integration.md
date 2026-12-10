# M5-mutdeep-f2: K0 integration and the grant-handle stop

Builder, 2026-10-14; resumed fd02ceed. Item 14's exact series at
b2e7968c stands. This is an item 15 development checkpoint, not K(d)
or ordered acceptance. The architect's disposition is needed before
another K0 listing runs.

`mutation/key-check.sh` takes the merge base and a new empty directory
beneath `/var/tmp`. It checks the session store's real path, builds A by
restoring the merge base's CLI sources, copies that install whole, restores
HEAD's sources, builds and copies B. An exit trap restores the sources if
the first build fails. Only installDist runs there. CLI sources must be
clean before this operation. The helper compilation has an explicit empty
class path and source path. K0 uses the pinned toolchain directly.

K0.java starts the integration: archive trees for F; its real-listing
self-tests first; then a separate archive/private git repository, whole
install, HOME, TMPDIR, empty store and control directory per tree, route,
date and affected-route branch. Every new ProcessBuilder names its
directory; each command's environment is built from nothing. Git's E_G
variables and `gc.auto=0`, `maintenance.auto=false` are present. Every
install-bin file is discovered and stubbed; the checkout launcher is also
stubbed. The direct-call log and a separate refusal log preserve swallowed
refusals. The domain denies the session's unchanged `/cache/achates`, never
the listing's store; K0's listing has no `/tmp` grant.

The planned affected variants are fallback (files query exit 2), units
(successful files, generated unit), and no-units (successful files, empty
units). Each gets both dates and a separate copy. Only the first A/t0
invocation has run. None of those affected variants is claimed measured.

GateListing.java adds name/occurrence multiset comparisons, exact observed
place masks, retained rendered word vectors/digests, the two-date fresh
line rule, and the approved family table including C11's exact shell
forms. gate-listing.sh now prints the ROWS it already made. The real
date/tree/family/declaration comparisons have not run. F and A-line
selection/word-list integration, P27/P37/P44's remaining first-step cases,
K1--K5d, the overlay pass and items 18--19 remain unfinished. The driver
explicitly exits 2 after its K0 component while K1--K5d are pending; it
cannot report a full K(d) pass.

The development run used base e9e38f2b7c429d60d56e9981dac7c46a3150761b,
HEAD fd02ceed (the recorded command vectors hold the full object name),
and the working-tree helpers.
Both archived, unbuilt fixture listings give 56 kinds and 12 selected
fixtures and pass FixtureSelection.selfTest. The 135/24 record at fd02ceed
was the built checkout's listing; the first note says these counts are
records, not assertions. Both complete JSON listings are retained. No
fixture, catalogue or case byte was changed.

The first A/t0 listing completes: target exit 0, 8 command lines, 9 ROWS,
empty direct-call and refusal logs. Its traced command takes 23.583 s
wall. The first reader tried to retain every row and stopped with
OutOfMemoryError. The original complete trace is 3,655,710,602 bytes and
54,115 lines, ending `end<TAB>1121<TAB>0`. Its repeated large argv strings
compress to about 1.1 MiB with xz; the full record is committed, not an
excerpt. Decompression's SHA-256 equals the original:
`b94d516e45acb17a055712b42fae202f80eb583c38c4facf730dc86355a4cfa9`.

TraceRecord.scan now shares exactly read's parser and complete-record
checks, delivering rows incrementally; read retains its existing API.
TraceKinds uses the same accumulator and the same kind/permission rules
for list and streaming input. No classifier, allowed kind, row type or
comparison was relaxed. Re-reading the retained trace, without starting
another listing, finishes in W5.586/user6.047/sys0.587 s and reports exactly
two differences, no nest-reader load:

| pid | call | flags | result | real path | type | kind |
|---|---|---|---|---|---|---|
| 1139 | openat | 2621440 | 8 | `/.dockerenv` | regular-file | other |
| 1139 | openat | 2621440 | 8 | `/__cacert_entrypoint.sh` | regular-file | other |

These are NativeDomain's `O_PATH|O_CLOEXEC` opens to grant entries of `/`,
not reads of file contents. NativeDomain.reads lists the proper ancestors
of the denied session store; `grant` opens each granted entry O_PATH.
TraceKinds.kind uses the row's actual object type. A handle to a regular
root file is therefore `other`, outside item 14/P49's K0 listing table.
P49's old kinds18 reader took `+p` (O_PATH) as `directories` regardless
of object type; V4 instead records the actual object type and leaves the
check's kinds unchanged. The present approved texts do not name a class
for this combination. The builder has not admitted `other`, restored an
O_PATH projection, listed host filenames or changed the domain. The exact
class and cases are requested from the architect in STATUS.md. The
original listing has not run again, and K0 has not passed. Its store walk,
scratch scan and masked-record stage were not reached; their code is
present but no result is claimed.

Case kinds (third note, item 6): MutationGateListingTest's multiset/order,
missing occurrence, fresh date and unknown-family checks are P37/P44
module stand-ins. Its stream's repeated rows and absent end row are
item 14/V1's record-validation stand-ins. They read only declared mutation
helpers and scratch bytes. The real gate/F/tree cases belong to K(d)'s
first steps, outside Gradle; only F's two self-tests have run here.

Forced I6 module measurement: installDist, then gateTest --rerun and
test --rerun --console=plain, a new scratch store and the forced test
invocation's lower unset. PASS: 438 fast + 16 gate-tagged, no failure,
error or skip. Combined install/forced wall 154.321684 s; Gradle prints
install 376 ms and forced 2m33s. Container CPU envelope 260.582724 s
includes evidence compression and the retained-trace re-reading during
the measurement; it is not isolated module CPU. Raw readings/logs and XML
are kept, without a tier-budget claim. The install-only invocation was
given an empty ACHATES_CACHE_BELOW; it launched no CLI or test. The forced
test invocation removes that name. Standalone self-test, a new scratch
store with no lower: PASS W17.451493 s. Final helper compile: exit 0.

Evidence is under docs/notes/m5-mutdeep-f2-domain-data/k0-integration/.
Compile's first wrong Java generic assignment, the first heap stop, both
install logs, F's JSON, raw listing, complete trace, its two rejected rows,
streaming re-judgement and module/self-test records remain. No private
tree, store, install, compiled class or plant is committed. The scratch
remains `/var/tmp/m5-f2-k0-integration-20261014b`.

Resume after the architect's answer: repair only the decided class and
named cases; complete K0 and item 15's A selection using picocli's model;
then items 16--19 and the ordered acceptance. No acceptance T series,
S series, K(a)--(d), pass, gate, route comparison, review request or Done
line is claimed by this checkpoint. Foreground T0 and the normal hook
use the container's own ACHATES_CACHE unchanged; no load wait or push.

Checkpoint foreground T0 PASS: W117.8 s, C/f180.9/240.0 CPU s,
Q4/1, f1.00; no limit, over-share result or failed step. Entire table in
M5.md and k0-integration/t0.log. The normal hook follows; no budget,
share, limit, probe setting or input count changed.
