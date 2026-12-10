# make bootstrap (M0-T9)

`scripts/bootstrap.sh` runs every check, prints `ok` or `FAIL <pin>: versions.toml has '<x>', found '<y>'` for each, and exits 1 if any failed. Checks: no `FILL-IN` in `versions.toml`; JDK (`Runtime Environment` line of `java -version`, against `[java]` vendor-jdk); wrapper version and `distributionSha256Sum` against `[gradle]`; `lean/lean-toolchain` against `[lean]`; ASM, ECJ and kotlin-metadata in `gradle/libs.versions.toml`; `lake --version`; `[aeneas]` skipped while `bridges/aeneas/` is absent (fails if the directory appears, so the check gets written in M9).

- `lake --version` is skipped when `lean/lean-toolchain` already failed: elan would otherwise download the wrong toolchain into the shared `/cache/elan` (it did once, `v4.34.0`, while the acceptance command was tried).
- Hooks: `core.hooksPath` unset -> set to `scripts/hooks` (relative); otherwise it must end in `scripts/hooks` and the directory must hold executable `pre-commit` and `commit-msg`. In worktrees the setting is shared and points at the main checkout's copy.
- A copy without `.git` (`git archive`) fails the hooks check ("not inside a git repository") but every pin check still runs.
- No change to the role tooling is needed.
