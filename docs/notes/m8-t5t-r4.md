# M8-T5t: review round 4, F4

Starting revision: `e80fc9506` (round 3 rejected). The person authorized a
fourth round on 2026-10-27, limited to F4. Lane T, cores 0,2,4,6.
Decision "M8-T5b", round 9, item 96 (i), (iv), (vii), read from branch
`M8-T5`: the generated package must require the checked checkout's `lean/`.

## Repair and inspected contracts

Both `LeanScratch.build` and `attempt` now write
`tomlString(leanDir().toRealPath().toString())` as the TOML dependency value.
The local encoder follows `frontend/cli`'s `LeanPackage.tomlString`:
quote the string, escape backslashes and double quotes, refuse C0 controls
and DEL. This test helper uses `AssertionError` for the refusal, consistent
with its existing invalid-route failures. Refusal happens before Lake starts.

[TOML 1.0.0, String](https://toml.io/en/v1.0.0#string) specifies basic-string
quoting and escape decoding. Thus an unescaped backslash can change a path,
and an unescaped quote can end it. The helper rejects tab too, matching
`LeanPackage`'s narrower path policy. The real path also removes the
process-relative `/proc/self/cwd` spelling before Lake runs in the package.
[Java 21 `Path.toRealPath`](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/nio/file/Path.html#toRealPath(java.nio.file.LinkOption...))
returns an absolute path to the existing file and follows symbolic links
by default; `toAbsolutePath` alone only supplies an absolute spelling.
The real-Lake probe below verifies both steps together. No fixture,
configuration pin, route check, budget, promise or `assumes` word changed.

## Verification

- Baseline full reviewer set: exit 1; exactly the six reported F4 lines
  differ, every earlier line passes.
- `bash tests/fixtures/review/M8-T5t/run.sh`: exit 0, all 76 cases and source
  pins; wall 1.262 s, user 1.507 s, system 0.292 s.
- `bash scripts/gate.sh --prove-reads M8-T5t`: exit 0; same set with only
  declared inputs; wall 3.604 s, user 3.068 s, system 1.415 s.
- `bash tests/fixtures/review/M8-T5t/tools/real-lake.sh`: exit 1, its success
  convention for no planted configuration running. Fifteen plants did not
  run, checkout query control exit 0; all three F4 builds succeeded against
  the checked tree. Wall 2.689 s, user 2.170 s, system 0.826 s. The Lean
  plants only call `Lean.logError`; no file or process IO.
- `LC_ALL=en_US.UTF-8 LANG=en_US.UTF-8 ./gradlew -q -Pachates.t0=true test
  :frontend:cli:installDist`: exit 0, wall 48.025 s. No M6-flake3 stop.
- Round-4 pure encoder probe (superseded in round 5): all 33 C0/DEL controls refused; every printable
  ASCII character plus accented and supplementary Unicode survives
  independent `python3` `tomllib` decoding unchanged.
- Single foreground `make gate`: exit 0; all 178 rows ok (84 ran, 94
  memoized), 152 review sets, 44 Test tasks accounted for. Wall 622.7 s,
  judged CPU 2061.1 s of the 2400 s share; no cap or limit stop, stall
  diagnostic or M6-flake3 occurrence.

- Final explicit `make t0`: exit 0, wall 49.5 s, judged CPU 70.9 s of
  the 240 s share; no M6-flake3 occurrence. The commit hook enforces `t0`
  again.

## Encoder probe superseded in round 5

Round 5 removes the encoder and its probe source: the authorized ASCII-only
rule refuses quotes, backslashes, controls and non-ASCII real paths. The
round-4 results above remain historical evidence; no encoder or charset
round-trip test is needed beside the new rule. See `m8-t5t-r5.md`.

Gate table, timing, raw-log sizes and SHA-256s are recorded in
`docs/notes/m8-t5t-r4-gate.md`; the operator/triage can copy the result to
`docs/runs/M8.md`, outside this role's allowlist.
