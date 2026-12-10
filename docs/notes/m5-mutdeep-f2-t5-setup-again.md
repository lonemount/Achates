# M5-mutdeep-f2: repeated T5 stand-in setup error

Builder, 2026-10-15. The operator's standing clarification authorizes a
plain defect of the builder's own setup to be repaired alone, with one
line under Tasks in progress, without changing a rule or expected row.
This is precisely the package-line defect already answered and repaired
at 80360f6e; I recreated it when preparing this session's temporary T5.

The series on 558c3c8a passes base T (zero red), T1 (0 removed/1 added/1
expected), T2 (0/6/6), T3 (0/1/1), T4 (0/0/0). T5's trace and copies are
complete and its judgement has zero red, but its forced Gradle command
exits 1: the temporary PlantT5Test's fixtures build exits 1 before any
compile, since FixtureSet's package pattern matches a whole line and
the stand-in put its class declaration on that same line. Its diagnostic:

```text
tests/fixtures/java/spec/Plant.java:1: package: no package statement: the package is 'spec' (section 8)
```

The driver correctly stops there (exit 1); T's own exit is 2 after its
forced command fails. It restores the temporary source, and git status
is clean. T6–W1, S bindings and all later acceptance have not run. The
stopped series stays in /var/tmp/m5-f2-delta-T.IiLSMfIP, with the native
logs, XML, complete traces/copies and store listings for later retention.

Only the external stand-in's space after `package spec;` becomes a
newline, and its external preparation script gains that same repair.
No product source, fixture, assertion, command, expected row or approved
rule changes. No plant is committed. Prepared T5 source SHA-256:

```text
de33880f010720b51d1e5660eddc1a7cc3e3e31c7722edf7d66788796c5323e0
```

A Java 21 external probe extracts that repaired literal and runs its
fixtures build with a new scratch root/store, no --cache option:

```text
built javac java/spec/Plant.java: 1 class file(s), 1 judged method(s)
compile memo: 0 from the store, 1 compiled
1 built, 0 deferred part(s), 0 waiting part(s), 0 skipped compiler(s), 0 error(s), milestone M1
```

This is a setup probe, not a CLI module-test measurement. The probe is
/var/tmp/m5-f2-T5-syntax.*; the preparation and old sources remain outside
the committed tree. A new series must start from base T on the repair
commit, with Z1's new empty store and exact Z4 comparisons throughout.
The old series is never resumed or relabeled passing. The normal T0
and hook run on the restored source tree plus this repair record; the
session's ACHATES_CACHE remains /cache/achates. No host-load wait.
