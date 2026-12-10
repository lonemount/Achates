# M8-T5t: review round 3

Starting revision: `34b62b261` (round 2 rejected). The work stays in
`wt/M8-T5t`, with assigned cores 8,10 and `cpu.max = 200000 100000`.
No resource setting, configuration pin or fixture changes.

## F2 and F3

The unchanged reviewer set reproduced its eight failures: six F2 runs
started Lake after the script checked the clean sibling of a root ending
in a newline; two F3 queries started in `lean/lean` after resolving the
configured directory a second time.

`LeanScratch.lake` now refuses a resolved Lean path containing a newline
or whose string, parsed back as a path, differs from the resolved path.
The `AssertionError` names the configured and real paths before a route
is built. The existing final-component and regular-script checks stay.
This takes the reviewer's helper repair; `scripts/lake.sh` belongs to
another role and is unchanged.

The helper gives `-C` the package directory's `toRealPath()`, resolved in
the calling JVM. Relative paths and `/proc/self/cwd/lean` therefore name
the same package after the child changes working directory. The four
callers and their arguments stay in the review set's pinned forms.

## Inspected contracts

Java 21's [`Path.toRealPath`](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/nio/file/Path.html#toRealPath(java.nio.file.LinkOption...))
returns an absolute path and follows links by default; `toAbsolutePath`
alone does not resolve links, including `/proc/self/cwd`. The former is
needed for F3. The existing `IOException` path handles a missing package.

OpenJDK 21's [`UnixPath`](https://github.com/openjdk/jdk21u/blob/master/src/java.base/unix/classes/sun/nio/fs/UnixPath.java)
stores bytes (line 55), encodes strings using the platform filename
encoding (114–122), compares paths by their bytes (720–744), and decodes
the bytes for `toString` (762–768). Consequently `toString` is not proof
that the path can be passed as a string unchanged. The equality check
refuses the lossy non-UTF-8 form the reviewer measured. A focused probe
created an `x\xFF/lean` target with a validly named `lean` link to it,
compiled the current helper with the reviewer's `Emitted` stand-in, and
called `lake` through the link: `lossy-byte real path refused before a
route is built` (`build/m8-t5t-r3-bytes.log`).

Inspected `scripts/lake.sh` lines 63 and its final `exec`: it normalizes
`--root` using `$(cd "$root" && pwd)` and passes `-C` to `env`. The F2
baseline measures the command substitution removing the root's trailing
newline; the new refusal prevents passing that root. All newlines in the
real Lean path are refused, including ones harmless to this substitution.

## Verification

- Root warm-up: `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`,
  exit 0.
- `bash tests/fixtures/review/M8-T5t/run.sh`: exit 0, all source pins and
  all 64 cases match, with every fixture unchanged. The baseline failed
  exactly the eight reported F2/F3 lines.
- `bash scripts/gate.sh --prove-reads M8-T5t`: exit 0; the same 64 cases
  and source pins pass with only declared reads.
- `bash tests/fixtures/review/M8-T5t/tools/real-lake.sh`: exit 1 as expected
  when no plant runs. All twelve F1/F2/F3 query/build plants say the planted
  configuration did not run. Both F3 queries and the relative-path build
  succeed; the checkout query control exits 0 with empty output.
- `git grep -n '"lake"' -- frontend/emit`: no matches (exit 1).

The review's optional O5 remains: scratch builds write the configured
absolute dependency path into TOML. The `/proc/self/cwd/lean` build is
refused because its package dependency cannot be found; it starts no
planted configuration. This repair is confined to F2/F3 and the lossy
path observation. O1's other caller belongs to the architect/M8-T5s.

- `./gradlew :frontend:emit:test`: exit 0, `BUILD SUCCESSFUL in 1m 29s`;
  138 ordinary and 6 gate tests, zero failures/errors/skips.
- One foreground `LC_ALL=en_US.UTF-8 LANG=en_US.UTF-8 make gate`: every
  one of 178 rows ok (84 ran, 94 memoized), 152 review sets, 44 Gradle
  Test tasks (42 executed, 2 no-source). No cap, limit stop or stall
  diagnostic. Exit 2 from make solely over budget: wall 1017.1 s,
  judged CPU 1973.7 s against the two-core share 1200 s. This counts
  under CLAUDE.md and is not rerun.
- Final explicit `make t0`: exit 0, wall 6.4 s, judged CPU 7.6 s of
  the 120 s share; no fixture changes or whitespace errors.

The gate table and raw-log hashes are in `docs/notes/m8-t5t-r3-gate.md`;
the operator/triage can copy them to `docs/runs/M8.md` (outside this
role's allowlist).
