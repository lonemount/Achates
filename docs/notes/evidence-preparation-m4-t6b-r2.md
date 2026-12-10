# M4-T6b round 2: prepare woven classes before the witness

F6 of `docs/reviews/M4-T6b.md` shows that a fixture can catch a weaving
refusal or a woven class's `VerifyError` at its first use. The catch then
creates sharing on a path the original program never takes. Defining only
owned/value classes before the witness does not cover open classes, and
defining a class alone does not force JVM verification.

`MonitorRun` now loads every fixture class in the existing primary-first
class list without initialization and calls `getDeclaredMethods()` on each
before running any fixture code. Reflection forces verification, including
constructor bytecode: the new module regression uses a constructor with two
valid original initialization paths whose woven catch-all fails verification.
A second regression uses a constructor that overwrites local 0 and is
refused by F5. In both cases a witness catches `Throwable` and stores one
argument into another only in its handler. Both runs must fail before any
judged activation, with either an empty owned-class set or a classified
owned constructor class. The original constructors are instantiated first
to establish that they verify and leave their receivers empty.

The preparation does not initialize classes. `STATIC_WRITE` still
initializes the primary class first and the other fixture classes in binary
name order, then snapshots them. Other modes retain initialization at the
witness's normal uses. F4's `CONSTRUCTOR_PREWRITE` and F5's
`CONSTRUCTOR_LOCAL0` refusals are unchanged.

`MonitorRun.Result` replaces newlines and tabs in failure details with spaces,
matching the existing witness memo encoding. A multiline `VerifyError` now
has identical fresh and cached evidence lines. The memo key already hashes
the evidence artifact through `MonitorRun.codeClasses()` and `Hashes.code`,
so this implementation change invalidates earlier witness results without a
key-format change (PLAN 10.3).

The review's fixtures are in `tests/fixtures/review/M4-T6/`; there is no
separate `tests/fixtures/review/M4-T6b/` directory. No fixture, golden,
trusted, promise, or governance file is edited. Results and timings are
recorded in `docs/runs/M4.md`, under M4-T6b round 2.
