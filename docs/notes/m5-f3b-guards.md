# M5-F3b-guards: what the code does when a mutant's CLI throws

Architect, 2026-10-10, read on `bf7b6392` (the base of branch `M5-F3b`'s
builder step, `a4ae44a4`) and on `M5-F3b` at `0c0c14d4`. Evidence for
decision "M5-F3b-guards". Nothing was run.

## The CLI (`frontend/cli`, untrusted)

- `GoldenIr.extractUnit` (lines 198 to 246) lifts, writes the IR, runs
  `OwnChecker.check` and `LeanEmitter.emit` for one unit. It ends that unit with
  a `FixtureError` for `EntryException`, `LiftFailure`, `StructureFailure` and
  `IOException` (`ir-extract-failed`), `EmitException` (`lean-emit-failed`), and
  `IrException` and `OwnException` (`manifest-failed`), each after
  `NodeFailures.rethrow`. Any other exception is not caught there: it leaves the
  worker (`Parallel.map`) and ends the whole command.
- `Main.commandLine` maps a node stop (`NodeNotHandled` in the cause chain) to
  exit 2. Any other exception goes to picocli's default handler, which prints the
  stack trace and exits **1**, the same code as a command that ran and found a
  failure.
- `FixturesCommand.Dump` (hidden, made for the mutation harness, M3-T18) says in
  its javadoc that "a fixture that cannot be lifted, checked or emitted does not
  stop the others: it is written as `<compiler>/<stem>.error`". It writes the
  part errors and returns 0. An exception outside the three codes breaks that
  contract: the dump exits 1 with no file of any later part.
- `FixturesCommand` golden check (lines 329 to 335): any extraction error prints
  "no golden check: N error(s)" and returns 1 before `--update` is reached, so a
  failed part is never written as a golden.
- `EvidenceCommand` (lines 135 to 141) and `DiffUnits` (lines 120 to 126) extract
  every part through `GoldenIr.extract` and stop "N error(s) before any run",
  exit 1, on any part's error. So a suite meets the same exception as the dump,
  on the same part.
- The extraction memo writes only a successful unit (`memo.write` after `emit`).
- `LeanEmitter.onBigStack` rethrows the job's `RuntimeException` as the same
  object, so the stack trace's innermost frames are the emitter's own. It wraps an
  `InterruptedException` of its join in an `IllegalStateException`.
- `frontend/emit` holds 36 `IllegalStateException("internal: …")` checks
  (`Translator` 14, `Flow` 7, `Heap` 7, `LeanEmitter` 3, `ObjectTypes` 3,
  `ConstantEmitter` 2).

## The runner (`mutation/RunCatalog.java`, untrusted)

- `checkPatches` (lines 1346 to 1395): a mutant dump with a nonzero exit makes the
  line "`fixtures dump` fails with the mutant's CLI" and the exit 1. A complete
  dump is compared part by part with the control's (`changedParts`: a `.error`
  file is a part like the others).
- `onePatch` (lines 1296 to 1326): the same dump first; a nonzero exit is a
  `harness error`, so no suite runs.
- `patchControlDump` (lines 1159 to 1170): a control dump with a nonzero exit
  stops the run. A control dump that completes with `.error` parts is accepted.
- `judgePatch` (lines 1266 to 1283): exit 0 passes; an exit other than 0 or 1 is a
  `harness error`; exit 1 with `changed == 0` is a `harness error`; exit 1
  otherwise is `caught`, its op from `howCaught`.
- `howCaught` (lines 1225 to 1243): for `diff`, the summary's counts, and with no
  summary the fallback `mismatch`; for `evidence`, `error` when the output holds
  one of the three codes or "before any run", else `verdict or reasons` (the
  fallback, also for an output that is only a stack trace).
- `attempt` (lines 2415 to 2445): with no row records and a nonzero exit, the
  detection is `oracle` for an `evidence` run whose `howCaught` is not `error`,
  else `error`. So an evidence run that crashed would count as an oracle's catch.

## The two entries (branch `M5-F3b`)

- `own-statics-pass-writer-allowed` and `own-statics-read-anchored-as-allocation`
  name `evidence:all`, then `diff:smoke`, then `diff:quick`. Both suites extract
  every part through the emitter.
- The stack traces (`docs/runs/M5.md` on `M5-F3b`, "M5-F3b builder patches"):
  `achates.emit.Flow.refuseFrozenWrite` (`Flow.java:386`) and
  `achates.emit.Heap.<init>` (`Heap.java:150`). The innermost `achates.` frame of
  each is in `emit`; the patches touch only `frontend/own` (`MethodAnalysis.java`).

## The precedent

M5-T2c's builder mutation-patch step (`docs/notes/m5-t2c-ownership-patch-rebase.md`):
`own-summary-drop-receiver-writes` crashed the dump with a `NullPointerException`
at `MethodAnalysis.call:591`, in `own` itself, because its patch dereferenced a
callee that is null for a JDK terminal. That was the patch doing more than its
bug, and the builder fixed the patch.

## The catalog

103 `java-patch` entries on `M5-F3b`: the 65 of M5-F3b and 38 older ones. The
38 were last checked by M5-T2c's builder at `e7e8bd61`; since then `main` has
changed `frontend/lift/src/main` (M5-T1d's constants: `Code`,
`ConstantExtraction`, `ConstantGrammar`, `ConstantValues`, `ExtractedConstants`,
`Lifter`, `Refusal`, `Statics`, `Translator`, `World`) and 39 fixture files, so
their check does not carry over. `ir`, `structure`, `own` and `emit` sources
are unchanged since then.
