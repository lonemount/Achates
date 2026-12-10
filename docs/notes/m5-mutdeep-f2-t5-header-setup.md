# M5-mutdeep-f2: T5's feature-token setup

Builder, 2026-10-15, on `778160e2`. The fresh acceptance T series passes
base T and T1–T4, each comparison exact. T5 then stops: its fixture build
returns 1, before compiling, because the new external stand-in uses
`feature: plant-T5`. This is my setup error. The required package line
is standalone and parses; this is a different header field.

The actual diagnostic, retained in PlantT5Test's XML:

```text
tests/fixtures/java/spec/Plant.java:3: bad-feature: feature is one token [A-Za-z][A-Za-z0-9_.:]*: 'plant-T5'
```

`docs/fixture-format.md` §2, its header table, specifies that grammar.
A hyphen is not admitted. The operator's standing clarification applies
to this own stand-in initialization: only the feature token in the
external test's fixture literal changes to `plantT5`. No fixture in the
checkout is edited, and no plant is committed. The command, assertion
on exit 0 and expected zero red rows remain unchanged. No product,
comparison, guard, key, catalog or approved text changes.

A Java 21 setup probe extracts the fixture literal from that repaired
test source, translates its Java escapes, and runs fixtures build with
no --cache option in a new private root and store. The process directory
and compiler class/source paths are explicit and absolute (Θ1/Θ2).
It passes:

```text
built javac java/spec/Plant.java: 1 class file(s), 1 judged method(s)
compile memo: 0 from the store, 1 compiled
1 built, 0 deferred part(s), 0 waiting part(s), 0 skipped compiler(s), 0 error(s), milestone M1
```

That is a setup probe, not a CLI module-test measurement. Its source,
output and repaired test's digest are retained in
`m5-mutdeep-f2-domain-data/yusha-T5-header-stop/setup-repair/`.

The stopped series on `778160e2` remains a record. Base T exits 0 with
zero red; T1 adds its one row; T2 adds its four distinct git rows by the
plant's printed process id; T3 adds its one refused store row; T4 adds
none. Nothing is removed in any comparison. T5's owner trace ends,
its delegated copies verify and T reports zero red, but its Gradle
command exits 1, so T exits 2. No T5 result is claimed. The driver
removes its source and the checkout is restored.

Complete compressed traces and measured copies, Gradle logs, XML,
store listings, timing/cgroup readings and comparisons are retained in
`domain-data/yusha-T5-header-stop/T-series/`. Each compressed trace's
digest was checked against the raw trace; no plant source is retained
in the repository. The scratch is `/var/tmp/m5-f2-yusha-accept.1viGS7g7`.
T6–W1, S bindings, K(a)–K(d), mutation acceptance, gate and review request
have not run in this series. Ю and Ш's committed forced I6/self-test
validations stand. Ψ4 untouched.

After this small separate setup-repair commit, the next series starts
from base T on that commit, with a new empty store at its one path and
Z4 exact throughout. The stopped series is never resumed.
