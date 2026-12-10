# `AchatesExec` root and glob directory (M0-T3b)

Checked on 2026-09-30 with Lean and Lake v4.34.1, in scratch copies of `lean/` outside the repository.

- **Root file.** `lake build AchatesExec` needs `lean/AchatesExec.lean` (found earlier, see `env.md`). A root with only a module docstring, no `import` and no definition builds in about 0.3 s and produces `AchatesExec.olean`. It adds nothing to the trusted base.
- **Glob directory.** With `globs = ["AchatesExec.*"]`, Lake also needs the directory `lean/AchatesExec/` to exist. With the root present and the directory missing, the build fails:

  ```
  ✖ [0/0] Running job computation
  error: no such file or directory (error code: 2)
    file: …/AchatesExec
  ```

  git keeps no empty directories, so `lean/AchatesExec/README.md` holds the directory in git. `lean/AchatesProof/README.md` does the same for `AchatesProof` (M0-T3). `README.md` is not a Lean module and the glob ignores it.
- **Modules found by the glob.** With the README and a `AchatesExec/Probe.lean` in a scratch copy, `lake build AchatesExec` builds `AchatesExec.Probe` although the root does not import it, and `lake build AchatesProof` still passes. So a module added under `AchatesExec/` is built without a lakefile change, but it is part of `import AchatesExec` only if the root imports it. `lake build` does not report a missing import. M1-T3 must add each new module to the root; a check that the root imports every module under `AchatesExec/` would close this gap (untrusted, for the gate).
- **Keyword rule.** `lean/AchatesExec.lean` and everything under `lean/AchatesExec/`, the README included, avoid the four keywords that `CLAUDE.md` forbids, even in comments, because M0-T7's gate greps the whole tree. The root's docstring therefore says "the four keywords that `CLAUDE.md` forbids" and does not list them. `grep -rniE` for the four words over both paths prints nothing.
