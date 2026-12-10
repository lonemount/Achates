# M8-T4c — the axiom audit judges a `bv_decide` auxiliary by its name and its type

(builder, 2026-10-26; decision "M8-T4c" in `docs/decisions.md`.)

## The plan text for the architect

The task asked for one line in `plan/M8-tasks.md`'s Summary table and an entry `## M8-T4c` after M8-T4's. `plan/**` is not a builder's path
(`agents/paths.toml`, `builder`: denied; the pre-commit hook refuses the file), so the text is here for the architect to paste. After the
M8-T4 row of the Summary table:

```
| M8-T4c | untrusted | builder | nothing merged (opened by the operator under the person's standing OK; `main` after M8-T5d) | — | everything | T |
```

After the `## M8-T4 …` entry (before `## M8-T6`):

```
## M8-T4c · [untrusted] · builder — the axiom audit judges a `bv_decide` auxiliary by what it is, not by Lean's naming

Opened by the operator under the person's standing OK (decision "M8-T4c"); M8-T4's part, the axiom audit. The cause: `STATUS.md` of branch `M8-T3b`, "Blockers", the entry "M8-T3b → the axiom audit". M8-T5c's command elaborates a proof outside the `theorem` command, and Lean names `bv_decide`'s auxiliary axiom `<decl>._native.bv_decide.ax_<n>`; `scripts/audit-axioms.sh` admitted only `ax_<n>_<n>` and its header said the rule was the name's alone.
1. **`scripts/print_axioms.lean`** gives each axiom's type beside its name, in a form the audit can judge.
2. **`scripts/audit-axioms.sh`** admits an auxiliary under "native" only when its name ends `._native.bv_decide.ax_` and numbers joined by `_` (`ax_<n>` and `ax_<n>_<n>`) and its type is `bv_decide`'s certificate check (the `= true` of the verifier). Every other rule stays.
3. **Tests:** `--self-test`: each name form with the certificate type passes; each name form with another type is refused, by name; the existing cases unchanged.
- **Acceptance:** `scripts/audit-axioms.sh --self-test` green; `make proofs` ok on the checkout; the stand-in plant under `build/` listed under "native" and passed, and the same with its auxiliary's type changed refused; `scripts/gate.sh --self-test` green; `make gate` once on lane T, green or over budget only. **Depends on:** nothing merged. **Beside:** everything. **Lane:** T.
```

## What Lean writes (found with the stand-in plant; Lean 4.34.1)

`scripts/audit-plant.sh` builds, under `build/audit-plant/`, a theorem proved by `bv_decide` through the real `achates_theorem` (`funCorrect`, model
`(x ^^^ y) + 2#32 * (x &&& y)`, spec `x + y`; a goal `x + x - 2 * x` is closed by `bv_normalize` without a SAT call and has no auxiliary). Lean's
message for it: `depends on axioms: [propext, Classical.choice, Quot.sound, plant_bv_add._native.bv_decide.ax_5]`. The axiom is
`ProofRegression.AuditPlant.plant_bv_add._native.bv_decide.ax_5` (the form of M8-T3b's entry: `ax_<n>`, not `ax_<n>_<n>`), and its type, by
`Expr.toString`:

```
Eq.{1} Bool (Std.Tactic.BVDecide.Reflect.verifyBVExpr ProofRegression.AuditPlant.plant_bv_add._expr_def_1 ProofRegression.AuditPlant.plant_bv_add._cert_def_1) Bool.true
```

The same proof inside a `theorem` command (AchatesProof's 21, `make proofs` on the checkout) has the axiom `…ax_1_5` and the definitions
`_expr_def_1_1` and `_cert_def_1_1`: the definitions follow the axiom's two forms. Inside the plant the `bv_decide` count (`ax_5`) is not the definitions' (`_1`).

## The rule

- `scripts/print_axioms.lean` writes, after the `axiom<TAB>declaration<TAB>axiom` lines, `type<TAB>axiom<TAB>form` for each distinct axiom
  outside `propext`, `Classical.choice`, `Quot.sound`, `Lean.ofReduceBool`, `sorryAx`. `typeForm`: a constant by its name (no universe level), an
  application as its function and arguments (an application argument in parentheses), any other term as `<kind>`. A custom printer, not
  `Expr.toString` or `ppExpr`, so that no Lean version's line breaking or notation moves the form.
- `scripts/audit-axioms.sh` lists an axiom under "native" when it is `Lean.ofReduceBool`, or when both (1) its name ends `._native.bv_decide.ax_<n>` or
  `…ax_<n>_<n>` and (2) its type form matches
  `^Eq Bool \(Std\.Tactic\.BVDecide\.Reflect\.verifyBVExpr [^ ()]+\._expr_def_<n>(_<n>)? [^ ()]+\._cert_def_<n>(_<n>)?\) Bool\.true$`. The refusal of a
  name that fits with another type (or no `type` line) is by the declaration and the axiom, with the type it found. The certificate type
  under another name is refused (the type is judged only for the name's forms). Two type lines for one axiom: an unreadable listing (exit 2).
- A limit that stays (the header says it): an `axiom` written by hand with this exact type and these names is not told from `bv_decide`'s by the
  audit; the keyword check refuses the word `axiom` in `lean/AchatesProof/` and `lean/ProofRegression/`, and a theorem that is not by `bv_decide` is for the
  reviewer to read. The def names are not required to be constants of the same declaration as the axiom (a hand-made axiom has no stronger
  form than the genuine one).

## Tests and runs

- `scripts/audit-axioms.sh --self-test` (the existing cases, the one auxiliary case given its `type` line; each name form with the certificate type passes,
  each with 12 other types or none refused by name, the type under other names refused, `ax_<n>_<n>_<n>` and `ax_` refused, a type line before its axiom
  line, two types for one axiom exit 2). Mutations checked by hand: a type check that accepts everything, a name check without the type, a name
  pattern `(_n)*`, a name pattern without the `ax_<n>` form each fail the self-test.
- `scripts/audit-plant.sh` (about 1 minute): the good plant exits 0 with its auxiliary under native and the certificate type line; the listing with
  `Bool.true` made `Bool.false` is refused by name; four faults in Lean files (a hand-written axiom named `…ax_5` of type `1 = 2`, named `…ax_1_5` of type
  `False`, named `…ax_7` of the verifier's type `= false`, and the certificate type under the name `fourAx`) exit 1 and are refused by name, five
  lines (`fourAx` is itself a declaration of the namespace).
- The old audit on the good plant's listing without its `type` lines: exit 1, the refusal of `plant_bv_add._native.bv_decide.ax_5` (M8-T3b's
  stop reproduced); the new one: ok.
- `make proofs` on the checkout: ok, 1,274 declarations, 21 under native (20 distinct auxiliaries, one used by two declarations).
