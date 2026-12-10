# C1-S4-f1, step 4 — the records the verdict cites

Made 2026-10-22 on branch `C1-S4-f1` at `c56a6e3a6` (lane S2), the installed CLI of that tree, `main` at `2d94b40c1`. "main's
weave" is `git show main:frontend/evidence/src/main/java/achates/evidence/Weave.java` compiled against the install and put ahead
of it on the class path (`main` holds no JDK token). `build/fixtures` is this tree's built-fixtures tree (3,514 classes).

| File | Command (from the root; `lib=frontend/cli/build/install/achates/lib`, `<dir>` the compiled tools) | What it shows |
|---|---|---|
| `owners4.txt` | `java -cp "<dir>:$lib/*" Owners4 diff 1` | 56,226 names: 0 disagreements between `Weave` and section 2 (42,369 tokens, 13,857 none); 18 malformed names, 5 read differently, each refused by the JVM's format check (`ClassFormatError`); P1: 0 of 56,223 answers moved after two proxies, a class defined into `sun.misc` and a hidden class; P1′: 21,178 token names, each the boot layer's own class of its module through a platform-parented loader. No open module in the boot layer; two packages opened to named modules only stay eligible |
| `sweep4-main.txt` | `java -cp "<dir>:$lib/*" Sweep4 build/fixtures <main's weave> $lib/kotlin-stdlib-2.4.20.jar` | 3,514 classes, 16,598 methods: the branch adds exactly the oracle's 2,171 token sites to `main`'s weave and nothing else; 3 refused alike and 28 unverifiable alike (all deliberate bad class files: duplicate members, illegal constant-pool types, JSR/RET, `CONSTRUCTOR_PREWRITE`); 3,483 verify under both |
| `shapes4-branch.txt`, `shapes4-main.txt` | `Shapes4 <dir>` and the same with `main` | the 18 shapes, with their findings: the same outcome under both weaves but `[5]` where only a JDK token sees the overlap; `PreH` unverifiable under both (main's, observation S4-O1) |
| `ktshapes4.txt` | `KtShapes4 build/<kotlinc out> <stdlib>`, both weaves, with `javap` of `rv4k.KCopy` | kotlinc's pre-super handler verifies and runs under both weaves; the JDK token sees `KCopy`'s copy |
| `rows4-branch.txt`, `rows4-main.txt` | `achates evidence --all --verbose` on a scratch root holding `tools/probes/Rows4.java` (javac, ECJ), the install, then main's weave ahead of it (a fresh cache) | the branch: `same`, `local` pass, `apart`, `entry`, `still` fail, `both`, `via` pass (O1); main's weave: all 14 fail |
| `fixture.txt` | `javap -c -p` of the fixture's classes under javac, ECJ and kotlinc (`build/fixtures`), then `tools/construct4.py .` | each reject holds one `System.arraycopy(m[i], 0, m[j], 1, n)` and no other call (Kotlin adds `Intrinsics.checkNotNullParameter`, a stdlib owner: no token, not woven) |
| `mutate-quick.md` | `ACHATES_NO_REBUILD=1 bin/achates mutate --only own-jdk-arraycopy-unequal-paths-accepted --targets own --tier quick --report build/<dir>/quick.md` | caught by `evidence:all` (oracle: the fixture's `rowsVar` and `rowsLocal` ACCEPTED against REJECT), 1,512 s wall, load 2 to 16 beside other sessions |
| `run-gate.txt`, `run-deep.txt` | `bash tests/fixtures/review/C1-S4-f1/run.sh [--deep] .` under `time` | the set: gate part 13.0 user + 0.6 sys CPU s (9.9 s wall, load 3.7); `--deep` 119 + 6 CPU s, ten plants caught |
