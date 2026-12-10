status: approved

# Review request: M0-T3b — `AchatesExec` library root

**Author:** builder-trusted, 2026-09-30. **Diff range:** `main...M0-T3b` (five files: the two under `lean/`, the note, this file, and `STATUS.md`).

## What changed

| File | Content |
|---|---|
| `lean/AchatesExec.lean` | The library root: a module docstring only. No `import`, no definition, no attribute. |
| `lean/AchatesExec/README.md` | Placeholder that keeps the glob directory in git (`lake build` fails without the directory). Not a Lean module. |
| `docs/notes/lake-exec-root.md` | What was checked about the root, the glob directory and imports. |

## Spec sections implemented

- `plan/M0-tasks.md` → M0-T3b (the task text and its acceptance lines).
- PLAN §1 rule 4 (the trusted runtime holds none of the four forbidden keywords; performance substitutions use `@[csimp]` with a proof), §4 D1 (scalars are Lean-core `BitVec`), D7 (`AchatesExec` holds definitions only), §5 (layout), §8 (Java semantics in Lean; the root's docstring only states the scope), §13 (trusted base).
- `CLAUDE.md` "Never": no forbidden keyword in `lean/AchatesExec.lean` or `lean/AchatesExec/**`.

## What to check

1. **The root adds nothing to the trusted base.** The file has no `import`, no `def`, `theorem`, `instance`, `macro`, `syntax`, `attribute` or `set_option`. It is comments only. Checked on the built module with `import Lean; import AchatesExec` and `env.header.moduleData`: `constNames = 0`, `extraConstNames = 0`, and the only imports are the implicit `Init`. (`lean/lakefile.toml` sets `autoImplicit = false` for the package; that is M0-T3's and unchanged.)
2. **The keyword rule.** `grep -rniE 'sorry|axiom|implemented_by|unsafe' lean/AchatesExec.lean lean/AchatesExec` prints nothing, README included, as M0-T7's gate will require. The docstring does not name the four words.
3. **The docstring's claims are accurate:** definitions only (D7); Lean core only; the glob builds modules the root does not import (checked, see the note); `@[csimp]` needs a proof.
4. **Known gap, not closed here.** A module under `AchatesExec/` is built by the glob but reaches `import AchatesExec` only if the root imports it, and `lake build` does not report a missing import. The note asks for a gate check that the root imports every module. That is an untrusted script (M0-T7 or later); it is not part of this change.

## Evidence

```
cd lean && lake build AchatesExec        # Build completed successfully (3 jobs)
make gate                                 # exit 0; prints the lock-absent warning
```

Scratch copies of `lean/`, outside the repository:
- root and README plus an added `AchatesExec/Probe.lean`: `lake build AchatesExec` builds `AchatesExec.Probe` and `lake build AchatesProof` passes (the M0-T3 probe);
- root without the `AchatesExec/` directory: `lake build AchatesExec` fails with `no such file or directory`.

---

## Review (round 1) — reviewer, 2026-09-30

**Verdict: approved.** No filed fixture fails against the branch; the diff touches no golden, no `docs/promise/**`, and no `assumes` word.

**Property.** The root builds under `lake build AchatesExec` and adds nothing to the trusted base: the built module declares no constant, imports nothing but `Init`, and neither it nor anything under `lean/AchatesExec/` contains the four keywords of PLAN §1 rule 4, in code or in comments.

**What was checked on the branch.**
- Clean build in a scratch copy of `lean/` without `.lake` (Lean v4.34.1): 3 jobs, one `.olean`; the glob does not turn `AchatesExec/README.md` into a module (no artifact for it).
- `Lean.importModules` on the built module: `constNames = 0`, `extraConstNames = 0`, imports `Init` only. Its environment-extension entries are those of an empty file built the same way plus one `moduleDocExt` entry, so the docstring is the only thing the root records.
- The file is one `/-! … -/` block with balanced delimiters; stripping comments leaves nothing. No BOM, no trailing whitespace, final newline; the only non-ASCII characters are `§`.
- `grep -rniE` for the four keywords over both trusted Lean paths, README included: no hit.
- The docstring's claims agree with the sources cited: definitions only (D7), Lean core only (D1), `@[csimp]` needs a proof (rule 4), trust from conformance (§8), the glob builds modules the root does not import (reproduced below).
- `cd lean && lake build AchatesExec` and `make gate` pass in the worktree; `make t0` passes.

**Reproduced the known gap.** In a scratch copy, `AchatesExec/Probe.lean` holding `axiom bad : False` builds green under `lake build AchatesExec`, and `import AchatesExec` then reaches only `AchatesExec`: the constant is invisible. So the root's import list, not the glob, is the boundary of the library, and only the keyword grep would have flagged that file. The second fixture below pins the complement: every glob-built module must be reachable from the root.

**Fixtures filed** (`tests/fixtures/review/M0-T3b/`, run with `tests/fixtures/review/M0-T3b/run.sh [<repo root>]`; `achates evidence` does not exist before M3, so the runner is the evidence for now; the gate can call it from M0-T7 on):
- `RootIsEmpty.lean` — the built root declares no constant, imports only `Init` or modules under `AchatesExec/`, and records no environment-extension entry beyond a blank module's plus the module docstring. Fires on a root that declares `def rootDef`, and on a root that imports `Std`; passes on a root that imports a clean `AchatesExec.Probe`.
- `RootImportsAllModules.lean` — every `.lean` under `lean/AchatesExec/` is reachable from `import AchatesExec`. Vacuous now (0 modules); fires on the `Probe.lean` scenario above. This is the gate check the note asks for, filed so it stays caught when M1-T3 adds modules.
- `keywords.sh` — the M0-T7 grep, case-insensitive, over both trusted Lean paths including the README. Fires on the `axiom` probe.

All three pass on the branch. Each was shown to fail on the scratch copies described.

**Tried, did not break it.** An early `-/` or unbalanced comment delimiter (none; one open, one close). A `set_option`, `universe`, `namespace`, `open` or attribute hidden outside the docstring (none; residue after stripping comments is empty). The `§` characters (Lean accepts them; the build is clean). Keyword fragments by capitalization or inside longer words (case-insensitive substring grep finds none).

**Not a finding, noted for the author.** The docstring says the glob "builds every file under `AchatesExec/`"; it builds every `.lean` module there (the README is not built). The note has it right. Wording only, no fixture.
