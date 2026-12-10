# M6-T1c: merge step (2) after C1-N1

Builder, 2026-10-21, lane S1 (cores 12–15). This is the builder's second
step of the role-split merge after C1-N1. It merges main at `17ba31bc2` and
resolves only `mutation/patches/lift-const-d4-all-fields-not-fixed.patch`.
There is no gate in this step; the reviewer owns step (3).

## Preconditions and merge

Reviewer step (1) is committed at `73d14e371`, with its completion record at
`bd3e09bc1`. On that head,

```text
git merge-tree --write-tree --name-only HEAD main
```

exited 1, produced tree `876ba54d64eeacb2417fe6425edd50294009af63`, and
named only `mutation/patches/lift-const-d4-all-fields-not-fixed.patch`. The
precondition therefore held.

`git merge --no-ff --no-commit main` conflicted only in that path. Merge
`2c015f04b8a70b4003839288a29af62a9d201c9a` has parents `bd3e09bc1` and
`17ba31bc2`. The resolved patch applies to the merged `Lifter.java` and combines
C1-N1's staged `Refusal.scan` handling with this branch's `KotlinFlags`
declaration and requested-field constant selection. Its changed-line SHA-256
is `e79fa29ddae6be5b8ea30d12a7634086b1d10de3e21cffe3adf100d40edcda0f`,
equal to main's merged pin. It plants only the catalogued defect: all fields
outside the run's requested set remain absent from the extraction batch, so
sharing through an unrequested field is not checked.

The resolved index tree is `9f85bb99cc760ccae192c7f21df58241bc6ed100`.
Comparing it to the synthetic merge tree while excluding the one conflicted
patch names no path. The synthetic tree's remaining difference in that patch
is only its conflict-marker form. Every other file is therefore exactly Git's
merge.

## Required checks

| Check | Result |
|---|---|
| `git apply --check` over `mutation/patches/*.patch` | PASS, all 103 patches |
| `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` | PASS, exit 0, W321.9 s; no M6-flake3 stop |
| `./gradlew -q :frontend:lift:test` | PASS, exit 0, W35.0 s; 721 fast + 25 gate tests, zero failures/errors/skips |
| `bin/achates mutate --check-planting --tier quick --only lift-const-d4-all-fields-not-fixed` | exit 2 before planting, W61.1 s, snapshot `789a838ea9841a07d426212ab19471e4363ade56bad94d08d3dc8451173c5c41` |

The targeted planting command stopped at the known harness defect recorded by
the earlier F3 step:

```text
RunCatalog: the unpatched module lift does not build: KotlinFlags.java:4: package achates.kotlin does not exist
```

`RunCatalog.plant` filters installed jars whose names start with `kotlin-` and
therefore drops Achates' own `kotlin-0.1.0.jar`. The unpatched scratch lift
module cannot compile, so the command never judges this patch. No planting
PASS is claimed. The merge brief permits only the patch resolution; changing
the harness would also violate the requirement that every non-patch path be
exactly Git's merge.

## T0 record

Four foreground `make t0` attempts reached the 180 s wall limit while Gradle
was still making progress in the CLI mutation tests. Their wall/raw CPU/load
factor/judged CPU values were respectively 180.3/256.4/1.00/256.4,
180.3/290.6/1.75/166.0, 180.4/289.6/1.72/167.7, and
180.3/289.7/1.76/164.5 seconds. A live process check on the third attempt saw
`RunCatalog --self-test` and short-lived `NativeTrace` processes. None was a
confirmed `MutationNativeTraceTest`-only stop.

The exact invalidated `./gradlew -q -Pachates.t0=true :frontend:cli:test`
then completed in the foreground, exit 0, W265.2 s. The next full `make t0`
passed (`total ok`, W27.8 s, raw C55.2 CPU s, f1.86, judged29.6/240 CPU s,
Q4/1). The merge commit's ordinary hook ran its own full T0 and passed
(`total ok`, W23.0 s, raw C41.9 CPU s, f1.72, judged24.2/240 CPU s).
This record's explicit foreground T0 also passed (`total ok`, W11.2 s, raw
C13.9 CPU s, f1.70, judged8.1/240 CPU s, Q4/1).

After this record's commit, M6-T1c remains in progress for the reviewer's
merge step (3), lane-T checks, gate and review verdict.
