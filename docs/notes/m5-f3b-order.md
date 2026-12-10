# M5-F3b-order: what a run reads of another, and what a patch check is

Architect, 2026-10-10, branch `M5-F3b-order` from `main` at `bb512d74`. Plans only; nothing was run. The code was read through git, never in another worktree: `mutation/RunCatalog.java` on `main` (`bb512d74`, the code the interim rule read at `bf7b6392`, unchanged since) and on branch `M5-F3b` at `658576bb` (the builder's R1 and R2). Line numbers are `main`'s, then `M5-F3b`'s.

## 1. The verdict key and the control key

- The stamp of a run is taken once, at the invocation's start: `codeKey(root) + tools() + "tier=" + tier` (240 / 241). A later write in the checkout does not change the stamp of a run that has started; it changes the stamp of every invocation after it.
- `codeKey` (1491 / 1580) hashes every file that `git ls-files -z -co --exclude-standard -- <CODE_ROOTS>` lists (1492 / 1581). `-co` lists the untracked files that `.gitignore` does not exclude, beside the tracked ones. So a file written under a code root and not committed moves the key as a commit would. `.gitignore` excludes `**/build/`, `.achates-cache/`, `.gradle/`, `lean/.lake/`, `wt/`.
- `CODE_ROOTS` (1403 / 1492): `frontend`, `generator`, `lean`, `conformance`, `tests`, `bin`, `build-logic`, `gradle`, `scripts`, `docs/promise`, `build.gradle.kts`, `settings.gradle.kts`, `gradle.properties`, `versions.toml`, `mutation/RunCatalog.java`. Nothing else under `mutation/` is a code root: not `catalog.toml`, not `patches/`, not `equivalent/`.
- `codeKey` also hashes `statusKey(STATUS.md)` (1505 / 1594; the function at 1439 / 1528). It keeps only: the `**Milestone:** M<n>` token; each entry of "## Waiting fixtures" (path and task list), outside comments; and, for each task those entries name, whether "## Done this milestone" has its line. With the waiting section empty, as on `main` today, no other line of `STATUS.md` reaches the key.
- `tools()` (1509 / 1598): the JVM's version and vendor, the platform, `lake --version`, every jar of `frontend/cli/build/install/achates/lib` by entry content, the JDK image (`lib/modules`), and five variables: `JAVA_TOOL_OPTIONS`, `JDK_JAVA_OPTIONS`, `_JAVA_OPTIONS`, `JAVA_OPTS`, `ACHATES_OPTS`.
- `memoKey` (1539 / 1628): the tier, every field of the entry, the SHA-256 of that entry's own patch (`patchDigest`, 1545 / 1634) and of its own proof (`proofDigest`, 2337 / 2471), and the stamp. So a change of one patch, one proof or one entry's fields moves that entry's key alone.
- A control's key (724 / 725): `sha("RunCatalog control 1", kind, <proof modules if the kind is proofs>, stamp)`. A java-patch control's kind is `jp:<component>:<suite>` (`controlKind`, 637 on `M5-F3b`), so it is shared by every java-patch entry of that component and suite, whatever the selection. A control runs only for a kind that an entry still to run needs (255 to 263 / 256 to 264). The patch bytes are not in it.
- `KEPT` (1407 / 1496): `caught`, `survived`, `does not compile`, `not applicable`, `equivalent`. A `harness error` and a `stale` verdict are never kept, so the next invocation computes them again.
- Each invocation prints `<n> of <m> entries come from the memo, <k> to run` (251 / 252) before any control.

## 2. A patch check is the first half of the patch's mutant

On `M5-F3b` (R2 in place):

| step | `checkPatches` (1428) | `onePatch` (1375), a run's java-patch mutant |
|---|---|---|
| refusal of the patch file | `patchRefusal`: the check's line, exit 1 | `patchRefusal`: `harness error` |
| apply and compile in a scratch copy | `plant`: `stale` or `does not compile` | `plant`: verdict `stale` or `does not compile` |
| the mutant's `fixtures dump` | fails: the check fails | fails: `harness error` |
| `changed` against the component's control dump | counted | counted, in the row as `(changed N)` |
| R2's dump reading (`dumpFailures`, 1469 / 1390) | F3: the check fails; F2: `K ended by another component` | F3: `harness error`; F2: a changed part |
| suites | none | `caught_by`'s suites |

Both run `fixtures build --out <checkout>/build/fixtures` first (with `--with-waiting` only if the check is given it; no run is). So a run's row of a java-patch entry carries everything the check computes for it, on the run's tree, before the suites. The check has no memo.

What the check reads is a part of what the key holds: the patch, the component's sources under `frontend/`, the install, the built fixtures (`tests/fixtures`, through `STATUS.md`'s waiting section), the JDK. So two checks of one patch on trees whose key inputs are equal compute the same line.

## 3. Costs on record

- The check: M5-F3b's 65 ids took 5,008.965 s wall (`git show M5-F3b:docs/runs/M5.md`, "M5-F3b builder patches"), 24 to 171 s each, 77 s on average with the fixtures build. The whole catalog's 103 java-patch entries: about 7,900 s, 2.2 h.
- A java-patch mutant: 127 to 245 s; a replace-def mutant: 12.7 s (M4-T9a, two jobs) to about 45 s (M5-T5, one job); a rewrite: 91.5 s (M4) to twice that. The controls of a whole run: 1 to 3 h, M5-F3a's one quick java-patch control 2,821 s at one worker (decision "M5-mutdeep-f2, F1: the interim rule", item 4, `git show d7a71d1e:docs/decisions.md`).
- The catalog on `M5-F3b`: 242 entries. `runtime` 105 and `jdk` 26 replace-def; `structure` 6 ir-rewrite; `emit` 2 lean-rewrite; java-patch `lift` 48, `own` 37, `emit` 12, `ir` 6 (103). M5-F3b's 91: the 26 `jdk`, and 65 java-patch (`lift` 42, `emit` 8, `own` 15).
- The two F2 entries name `evidence:all`, `diff:smoke` and `diff:quick`. A run of the two alone needs `own`'s three java-patch controls, which every other `own` java-patch entry shares.

## 4. Branches that change the key's inputs (read 2026-10-10, 19:15 UTC)

`git diff --name-only main...<branch> -- <CODE_ROOTS>` is not empty for `M5-F3b`, `M5-T1-f1`, `M5-T10b`, `M5-T7d`, `M5-deeprow-f2`, `M5-deeprow-f3`, `M5-mutdeep-f2` (its review set under `tests/fixtures/review/`) and `M4-T10` (M5-cpubudget-f1, M5-deeprow-f1 and M5-mutdeep-f1 are merged). It is empty for `M5-timedcalls` and `M5-mutdeep-f3` (so far). A review set alone moves every key: it is under `tests/`.
