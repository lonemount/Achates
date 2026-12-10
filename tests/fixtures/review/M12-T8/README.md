# M12-T8: promise m12, second opinion, round 1

The findings and repairs are in `docs/reviews/promise-m12-second.md`.
Run from the repository root:

```sh
bash tests/fixtures/review/M12-T8/reproduce.sh
```

This diagnostic leaves generated packages and raw logs in `build/m12-second/`.
It reports what the current check accepts; success of this script does not mean
those acceptances are correct. It is not installed as a gate `run.sh`.

| Probe | Property and current deciding result |
|---|---|
| `BuildKernelCheck.lean`; `kernel` package | A false validation theorem builds and has only standard axioms; replay of its stored body with checking forced refuses a declaration type mismatch. The actual package audits nevertheless accept it. |
| `ApplicationDomain.lean` | An empty `Fn.applyAt` makes the wrong function's agreement obligation vacuous, under ordinary kernel checking. |
| `WordDomain.lean` | Removing all three unconditional run words leaves `Sem.tv` equivalent. |
| `StaticReadDomain.lean` | A dead static-read branch returns 0, but the constant reading fails for a not-yet-initialized static. |
| `MethodBinding.lean`; `binding` package | The theorem names the wrong model and proves a different function. Actual package audits accept. |
| `manifest` package | The supplied manifest's Lean name and words differ from the package's; the digest matches, and the audit accepts. |
| `missing`, `empty`, `native` packages | A covered method has no theorem, all entries/theorems vanish, or a theorem depends on a native certificate; each audit accepts. The empty variant retains the real source-map row. |
| `StaticMonitor.java` | Returning another class's read static violates result freshness; monitor findings are empty. |
| `InterfaceInputs.java`, `InterfaceMeaning.lean` | JVM returns 0 for an implementing object passed as an interface; raw semantics gets stuck. The driver is also extracted to confirm the class-record shape. |
| Locale extraction variants | C and C.utf8 launches produce identical IR; the text does not identify which environment is “unmodified”. |

`ValidationBoundary.java` is the only verdict fixture. Its unchanged body returns
0, is accepted, and `achates evidence` judges its one method a pass. It supplies a
real generated package for controlled validation-statement mistakes; these are
not allegations that the stock emitter currently produces the changed packages.
The Java helpers have no fixture marker, and the Lean files test statements and
raw semantics directly. No golden or product source is edited.

The fixtures import the project's built libraries through `scripts/lake.sh`.
Run `make proofs` first if those libraries have not been built. The review used
the installed project CLI and pinned toolchain, on cores 12–15, with no substitute
audit tools, raised time limits, or additional random-input counts.

## Round 2

Keep the round-one script and probes as historical counterexamples. The original
script now stops at `ApplicationDomain.lean`, whose old proof does not meet the
strengthened statement. Run all of them, including expected refusals, with:

```sh
bash tests/fixtures/review/M12-T8/reproduce-round2.sh
bash tests/fixtures/review/M12-T8/observe-starts.sh --self-test
```

`reproduce-round2.sh` leaves its generated packages and logs under
`build/m12-t8-r2/plants/`. It uses the real `scripts/tv-check.sh`, including an
honest control, on each original package variant. It adds two package probes:

- `class-value` (F10): `Types` declares a nonzero class value under an arbitrary
  name; the check accepts it despite the package's zero-only description.
- `audit-words` (F12): the manifest omits its words and has no theorem, with an
  uncovered record. The check reports uncovered; the words audit accepts the
  unchanged words from `Ir.entries`, without comparing this manifest.

`observe-starts.sh` (F11) observes only the check's descendant processes, reads
no process environment and changes no launch. It records one example per start
kind: validation stage 1, validation stage 2 and the replay self-test compiler.
Their running-binary commands are additional exceptions to the documented
wrapper-only rule.

`PreservationScope.lean` and `PreservationThrow.java` (F13) distinguish
preservation on normal completion from the unconstrained throwing case. The
Java file is a driver for a checker-error scenario, not a claim of acceptance
by the current checker. It has no fixture marker.

`Round2Properties.lean` checks the new totality and required-word obligations.
`NormalizedStaticEntry.lean` supplies the new first-link interpretation for the
original unread-static probe: replacing its prepared slot by the extracted
constant makes the reading hold while the return stays 0. These are positive
checks of the repairs, separate from the remaining documentation findings.

These commands are diagnostic reproductions, not gate regression verdicts.
Their success means that the observations completed, not that the package's
claims passed. No product code or golden is changed.
