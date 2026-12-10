# M6-flake9: why a unit's package directory under build/fixtures-lean went missing (builder, 2026-10-24, lane T)

Subject: the failure that STATUS.md's "Failures under triage" recorded on `tests/fixtures/review/M6-T4e` (M6-flake4, two occurrences: M6-S2's lane-T gate on
`dbe8a2fc6`, the javac unit's directory `build/fixtures-lean/javac/review/M6-T4e/Boundary4eJ` never written; M6-F8's, `445613be2`, the ECJ unit's). Triage's
ten runs did not fail (`docs/runs/m6-flake4.md`).

## The cause

`achates fixtures lean --out build/fixtures-lean` with no path (the gate's step "build of generated code", `scripts/build-generated.sh`) ended with
`GoldenIr.writeLean`'s prune: every directory under the output that holds a `lakefile.toml` and is not a package of the plan it had just written was
deleted, `.lake` included. The same directory is written by a second kind of run: `DiffUnits.fixtures` (`achates evidence`, `achates diff`) writes the
package of each of its units there (`LeanPackage.write`) and builds it (`LeanBuild.prepare`, `lake build`). The plan of a run over some of the fixtures is
not the whole plan. `review/M6-T4e/run.sh` step 2 runs `evidence Boundary4eJ.java` alone, so its plan is the single `javac/review/M6-T4e/Boundary4eJ`;
the whole plan packs the directory's two disjoint fixtures (Boundary4eJ, Round4eJ) as `javac/review/M6-T4e/_pack-Boundary4eJ`, so the single is a package "no
pack is any more" and the prune removes it. The review sets and the build of generated code run side by side in a gate (`scripts/gate.sh`, `q_add`), so
the prune can fall between the unit's write and its `lake build`. Then `ProcessBuilder.start()` cannot start `lake` in a directory that is gone, which
`LeanBuild.operation` reports as exit -1 with the exception's text, `L2: `lake build` failed in <dir>:` and, on the next line, `Cannot run program "lake"
(in directory ...): error=2`. The set prints only the `^review/` lines, which end at the colon; that is why the detail looked empty. The unit's directory is
absent afterwards because nothing wrote it again (the ECJ unit of the same call, written after the prune had walked the directory, fits staying).

Evidence from the failed gate (`docs/notes/m6-s2/gate.log.gz`, `docs/notes/m6-s2-gate.md`):

- Review sets M2-T1a, M2-T1d and M2-T1e were memoized ("cut memoized", 0.1 s each, no Lean written), yet the javac directories of M1-S1 and M2-T1a carry
  03:57:16, the second `build/fixtures-lean` itself was created (`docs/notes/m6-s2-gate.md`). Only `fixtures lean` writes the packages of fixtures that no running set builds: the build of
  generated code was writing the whole plan at 03:57:16 to :17, the second of the failure (`_pack-Boundary4eJ` 03:57:17).
- The table has `build of generated code ... cancelled`: the gate's first failure ended the pool, so the step had not finished; the log has no timestamps
  to say whether it had started, and the directories' times say it had.
- Triage's ten runs ran the three sets together, and one `make gate`, but never the build of generated code beside a set that builds a single of a packed
  directory in the same second (`docs/runs/m6-flake4.md`).

## The test that forces it

`frontend/cli/src/test/java/achates/cli/LeanOutputSharingTest.java` (tag `gate`, a real `lake`). Two fixtures of one directory with disjoint classes
(whole plan: `_pack-A`), the real `lean/` beside them by a link. The evidence side is the real code: `DiffUnits` over `A.java` alone, `Diff.run` with a
`Sides` that stops at the JVM side (so that the unit's build either ran or did not). The latch is the one seam the unit's callable has between its write
and its `lake build`: `LeanBuild.prepare` first builds the library once (`library()`), whose `lake build` prints "Build completed successfully" through
`LeanBuild.lines` to `System.err`; a `System.err` that holds the first write of a thread other than the test's holds the unit there, after
`LeanPackage.write`. The test then runs `achates fixtures lean` over the whole set (the build of generated code's command), and releases the unit.

- On `9d540d604` (the code without the fix): the unit's note is ``L2: `lake build` failed in /tmp/junit-.../build/fixtures-lean/javac/java/spec/A:\n
  java.io.IOException: Cannot run program "lake" (in directory "..."): Exec failed, error: 2 (No such file or directory)``, the gate's row with the detail.
- With the fix: the unit builds, the note is the stop of the `Sides` stand-in ("the model was built"), 2.9 s.

The link makes the library's key (`LeanBuild.LIBRARIES`) new in the JVM, so the library's `lake build` runs and prints whatever tests ran before; a tmp
directory is new each time.

## The fix and what it changes

- `GoldenIr.writeLean` removes nothing. It writes `.packages` (the plan's package directories, relative to the output, sorted, one per line) through a
  temporary file and an atomic move. `FixturesCommand.WriteLean` no longer passes `paths.isEmpty()` for the prune.
- `scripts/build-generated.sh` `build_packages` builds the directories of `<out>/.packages` when it is there (else, as before, every `lakefile.toml` under
  the output). It also stops building, concurrently with its writer, a package that a differential run is writing and building in, the other direction
  of the same sharing, and a package that a plan change left behind: what the prune was for. Two self-test cases.
- Tests that pinned the prune or "no file for a stop unit": `GoldenIrTest` (the package of another writer stays; the list names the plan's only; no
  temporary file), `StopFixtureTest` p5 (a stop unit writes the empty list and nothing else; before, nothing).

## Not changed, seen

- Two plans can name one directory with different content: a pack's name is `_pack-<first member>`, so `evidence` over a directory's first three fixtures
  and `fixtures lean` over all of them write `_pack-A` with different modules. Two runs at once would rewrite each other's files and build in one directory.
  No occurrence on record; the cure is a name that holds the members' hash, which changes the goldens' package paths that `paths4e.py` and
  `scripts/review-reads.sh` read, so it is a task of its own.
- The packages of an old plan are no longer removed from a `build/fixtures-lean` that lives for long; they are not built. `rm -rf build/fixtures-lean`
  when the disk matters.
