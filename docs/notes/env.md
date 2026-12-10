# Environment: the agent image, network, caches, models (M0-T1, M0-T11)

Checked 2026-09-30 from an architect session (`ops/agent architect M0-plan`) inside the agent image, in `wt/M0-plan`.

## Tools in the image

| Tool | Found | Notes |
|---|---|---|
| JDK | Temurin 21.0.12.1+1 (`JAVA_HOME=/opt/java/openjdk`) | matches D0 |
| elan | 4.2.4, `ELAN_HOME=/cache/elan`, on PATH | no default toolchain, so plain `lean` outside `lean/` fails; inside `lean/` the `lean-toolchain` file selects it, and `elan run leanprover/lean4:v4.34.1 lean …` works anywhere |
| Lean | v4.34.1 installed in `/cache/elan/toolchains` (the cache holds 3.0 GB) | commit `5045d005…`; D0 pin |
| Gradle | no `gradle` on PATH; the 8.10 distribution is in `/cache/gradle/wrapper/dists/gradle-8.10-bin/` (`GRADLE_USER_HOME=/cache/gradle`) | M0-T2 creates the wrapper with that distribution's `bin/gradle wrapper --gradle-version 8.10 --gradle-distribution-sha256-sum <D0 sum>` |
| kotlinc | not installed | fetched as a pinned artifact at M2 (D0) |
| ECJ | not installed | a jar on Maven Central (D0) |
| Claude Code | 2.1.284 | |
| Codex CLI | 0.158.0 | |
| Node | 22.23.3 | |
| git, make, jq, curl | 2.43.0, 4.3, 1.7, 8.5.0 | |
| docker | not installed (expected: the container is the sandbox) | |

Environment set by the image: `ACHATES_IN_CONTAINER=1`, `ACHATES_CACHE=/cache/achates`. That directory does not exist yet; the memo cache (M0-T7) creates it on first use. `PATH` starts with `<worktree>/bin`, so a launcher at `bin/achates` is on PATH once it exists.

Git hooks: `core.hooksPath` is `/home/wenye/projects/codetrans/achates/scripts/hooks`, the main checkout's copy. Every worktree therefore runs main's hooks: a change to a hook on a branch takes effect only after it is merged. The pre-commit hook runs `make t0` in the container.

## Network

Available from the container: `repo.maven.apache.org`, `plugins.gradle.org` and `services.gradle.org` answer 200, `api.github.com` answers 200, and `releases.lean-lang.org` answers 302. Gradle dependencies, the Kotlin compiler zip and Lean toolchains can be downloaded on demand, so no cache pre-population is needed.

If the network goes away later: the caches live in the `achates-cache` volume (`/cache`). On a machine with network access, `ops/sh ./gradlew build` and `ops/sh bash -c 'cd lean && lake build'` fill `/cache/gradle` and `/cache/elan`. After that, `./gradlew --offline build` works without network. Resolve `kotlinc` and ECJ through the Gradle build (M2-T4) so that they land in the same cache.

## Lean facts (v4.34.1)

- `partial_fixpoint` exists. `Lean.Order.PartialOrder`, `Lean.Order.CCPO`, `Lean.Order.MonoBind` and `Lean.Order.FlatOrder` are the class names D2 needs. A `partial_fixpoint` definition into `Option` compiles and `#eval`s. The `JResult` instances are the D2 spike's job (M0-T5).
- `bv_decide` needs `import Std.Tactic.BVDecide` (from `Std`, shipped with the toolchain; no Mathlib). Without the import, Lean reports "to use `bv_decide`, please include `import Std.Tactic.BVDecide`".
- For a `bv_decide` proof that reaches the SAT solver, `#print axioms` lists `propext`, `Classical.choice`, `Quot.sound` and a generated native axiom `<theorem>._native.bv_decide.ax_<n>`. For a goal that normalization closes before the solver, no native axiom appears. So:
  - The M8 axiom audit (`scripts/print_axioms.lean`) must allow exactly this name pattern, and only in `AchatesProof`, the spikes and proof files.
  - `AchatesExec` holds definitions only (D7). A `@[csimp]` lemma proved by `bv_decide` would bring a native axiom into the executable runtime's closure. Prefer another proof there, and check `#print axioms` on every `@[csimp]` lemma in review.
- The SAT solver timed out on `x * y = y * x` over `BitVec 32`. Multiplication identities need other tactics or the `acNf` option. This is not a blocker for D1, but the spike should not pick such a goal as its `bv_decide` example.

## Lake facts

Checked with a scratch package in `/tmp`, not in the repository:
- `lake build AchatesExec` fails ("job computation") when the root `AchatesExec.lean` does not exist, even if submodules exist. The root is a trusted file, so the trusted builder must create it (M0-T3b).
- With `globs = ["AchatesExec.*"]` in the `lean_lib`, `lake build AchatesExec` builds the root and every module under `AchatesExec/`, whether or not the root imports them. The trusted builder can therefore add modules without editing `lean/lakefile.toml`, which is not on its path list.
- A spike file compiles with `lake env lean Spikes/D1.lean` from `lean/`, using the package's toolchain.

## ECJ and Kotlin

- `ecj-3.46.100.jar` runs with `java -jar` (Main-Class `org.eclipse.jdt.internal.compiler.batch.Main`). With `--release 21 -g` it writes class-file major 65.
- `kotlin-compiler-2.4.20.zip` is a GitHub release asset. The same compiler is on Maven Central as `org.jetbrains.kotlin:kotlin-compiler-embeddable:2.4.20` (entry point `org.jetbrains.kotlin.cli.jvm.K2JVMCompiler`), which needs no image change.

## Models and CLI flags (M0-T11)

**Flags.** Every flag that `agents/README.md` and `ops/image/achates-run-agent` pass exists in the CLIs in the image:
- Claude Code 2.1.284 (`claude --help`): `-p/--print`, `--model` (alias or full name), `--fallback-model` (comma-separated list, retried in order), `--effort` (low, medium, high, xhigh, max), `--append-system-prompt`, `--dangerously-skip-permissions`, `--output-format` (text, json, stream-json; stream-json with `--verbose`), `--max-budget-usd` (only with `--print`).
- Codex CLI 0.158.0 (`codex exec --help`): `-m/--model`, `-c/--config key=value`, `--dangerously-bypass-approvals-and-sandbox`, `-C/--cd`.

**Aliases.** `claude -p "Reply with the single word: ok" --model <alias> --output-format json`, run from this session's shell, answered `Not logged in · Please run /login` for all four aliases. The session's own credentials are not passed to child processes, and the role's home volume has no credential file. The plan's check therefore cannot run from inside an agent session: it needs `ops/sh` on the host, which loads `~/.achates-agent.env` (command under "Needs a human" in `STATUS.md`).

As a substitute, one Claude Code subagent per alias (a model override on the same CLI and account) reported the model named in its own system prompt:

| Alias | Answered as |
|---|---|
| `fable` | Claude Fable 5.1, `claude-fable-5-1` |
| `opus` | Claude Opus 5.5, `claude-opus-5-5` (this architect session also runs on `claude-opus-5-5`) |
| `sonnet` | Claude Sonnet 5.5, `claude-sonnet-5-5` |
| `haiku` | Claude Haiku 4.5, `claude-haiku-4-5-20251001` |

These match PLAN §11.3. Not checked: whether `--effort xhigh` is accepted with `sonnet` (the current `builder-trusted` line), because that needs an authenticated `claude -p`.

**`agents/models.toml` against the plan.** The human commit `7f5e1fe` ("M0: agents: model update", 2026-09-29) moved the architect from `fable` (fallback `opus`) to `opus` at xhigh, and `builder-trusted` from `opus` to `sonnet` at xhigh. Against PLAN §11 and the file's own header, that leaves three conflicts, and one stale file set:
1. `builder-trusted` on `sonnet` is a mid-tier model on trusted code. PLAN §11.1 says "strong model only … never let cost push trusted code down a tier", and §11.8 says "next tier up, never down, for trusted work".
2. `builder-trusted` and `test-writer` both run on `sonnet`. PLAN §11.2 and `agents/test-writer.md` require the test writer to run on a different model from the trusted builder whose code its fixtures test.
3. `architect` and `promise-second-opinion` both run on `opus`. The header of `models.toml` says the second opinion must not share the architect's model. This matters from M3, the first promise draft.
4. Stale against `models.toml`: the header comment ("the trusted builder and the prover run on opus"), the table in `agents/README.md`, the `model:` lines in `.claude/agents/architect.md` (`fable`) and `.claude/agents/builder-trusted.md` (`opus`), and RUNBOOK Day 0 step 5.

These files are governance files, so the architect records the conflicts and does not edit them; see "Needs a human" in `STATUS.md`.

**Outcome (2026-09-29, the person; decision M0-decide in `docs/decisions.md`).** The host check ran: the four aliases answered as in the table above, and `sonnet` accepts `--effort xhigh`. `agents/models.toml` stays as in `7f5e1fe`; the person accepted conflicts 1–3. Item 4 is still open under "Needs a human".
