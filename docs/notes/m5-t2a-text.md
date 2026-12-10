# M5-T2a: authoritative JDK text

**Completion, 2026-10-09:** the continuation from `ab652ce2` ran M3-T4a
once alone in the foreground: exit 0, 48.574 CPU s / 60, 293.400224 s
wall, throttle 0/0ms. Decision "M3-S4" item 5 classifies the earlier
gate's cap reading as host contention, with no finding against the set.
The red gate and its table below stay red; no second gate ran. At the
person's instruction, the completed text moves to Done and its review is
requested in `docs/reviews/M5-T2a.md`, range `main...M5-T2a`. Measurement
and completion record: `m5-t2a-cap-reading.md`. The stop recorded below
is historical; the operator's merge gate must run every step and be green.

Builder-trusted, 2026-10-09, resumed at `35495b7b`. No merge of main,
per the person's continuation brief. Earlier stops in
`m5-t2a-text-handoff.md` and `m5-t2a-main-listing.md` are historical;
the new prerequisite is committed and the authoritative text is now in
`docs/ir-spec.md` 7.2, `docs/ownership.md` 5.2 and `docs/naming.md`.

## Listing read through git

`git show a03cb7f2:docs/jdk-model-closure.txt`: 229 LF-terminated lines,
SHA-256 `87fdaf1fa598e553944e72d947c8a8782d055d47d84f8859e033755f15c72d42`.
Program/notes/tests read at `df527746` on M5-T2d; no other worktree entered.
Format `achates-jdk-closure/2`; pin `21.0.12.1+1-LTS`, Eclipse Adoptium;
image SHA-256 `70c5465dabf8e1bec2860631ea3ffd342f0ec23a5e2efd3a389d2abe32448f98`.
An image byte hash identifies this render, not all distributions with the
same version string. It differs from the earlier original-E3 render's
hash, so those files must not be interchanged. The version/vendor pin
matches `versions.toml`.

The row groups in IR 7.2 transcribe all 35 verdicts: 29 admitted, six
range fills blocked at `rangeCheck` instruction 4 (`new
IllegalArgumentException`). The raw reader independently names bytecode
offset 5; the listing prints ordinals only. CopyOf's six clone facts name
instruction 6. Long's two zero-count closures add the Integer row.
Initialization sets include Number/Object and the declaring classes,
without initialization bodies. M5-T2d's note records agreement of both
independent readings on 35/35 rows; its reviewer step is separate and
still controls the listing's merge prerequisite.

## R2 notes and cross-task choices

| Note | Text / implementation evidence inspected at df527746 |
|---|---|
| R2-N1 | IR 7.2 defines wide/goto_w normalization and one-based instruction ordinals. Tests `asmNormalizedWideLocalsAndLdcFormsHaveInstructionOrdinals`, `gotoWideIsReadAsGoto`. |
| R2-N2 | Constants by literal tags; dynamic I/J constants excluded. Test `nonLiteralConstantPoolTagsBlockWithoutRunningBootstrapOrIntern`. |
| R2-N3 | Class and member access, interface Methodref, instance target, failures stop rendering. Tests `methodrefToInterfaceAndInaccessibleClassStopResolution`, `instanceTargetBlocksAndInaccessibleMemberStops`. |
| R2-N4 | G uses validated JVM nestmates; L19 remains conservative. Test `protectedStaticsSameClassPrivateMethodsAndValidatedNestmatesAreAccessible`. |
| R2-N5 | A termination argument for each admitted group, all 29 models total; G is not a termination checker. |
| R2-N6 | IR native reason and ownership 5.2 distinguish shallow outer clone from fresh footprint. Test `arrayCloneAcceptsOnlyMethodrefsOfPrimitiveLeavesAndExactNameAndDescriptor`. |
| R2-N7 | Full static-edge traversal after blockers and declaring-class initialization prerequisites. Tests `staticEdgesAreFollowedAfterAnOutsideInstructionAndThroughBlockedMethods`, `unresolvedStaticEdgesStopEvenAfterAnOutsideInstruction`, `initializationMetadataIncludesSuperclassesAndDefaultInterfacesOnly`. |

The IR uses existing calls and JVM ids, with a type-preserving arraycopy
adaptation and explicit null checks. Lookup gives a method record
precedence for compatibility with old hand-written documents: extraction
never writes a platform record, but an old valid IR record must keep its
meaning and must not be silently replaced by a runtime model.

One generic arraycopy model represents one JVM row; six monomorphic
conformance operations exercise the element types, making 29 public
models and 34 operations. The emitter owns a comment-only external
template; an existing user copy is preserved and remains outside every
build/import root and accepted function. No proof placeholder is generated.

Equal-path arraycopy gets a special call-site rule backed by its saved
source value; different paths use the unchanged independence test. A
lifted wrapper gets no alias exception. The manifest's disjoint and
unshared words retain their meanings. The 5.2 static-write rule covers
fill/arraycopy and transitive wrappers regardless of effective length.

M5-T1a was read via git at `2c52e537`: its fifth-round redesign is awaiting
step 0 and its authoritative constants text is absent. This task writes
the shared obligation, not its static representation or extraction rules.
The second constants/JDK text and their activations must bring those
rules together as the plan requires. Getstatic remains refused until its
own activation. No promise file or vocabulary changes.

## Specifications and local APIs inspected

- [JVMS 5.4.3.3 and 5.4.4](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.4.3.3): resolution checks the symbolic class and member; validated nests and module/package access matter. [5.5](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.5) supplies declaring-class initialization and prerequisites. These checks are for G's pinned image, not a relaxation of L19.
- [JVMS wide/goto_w](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.wide): wide changes operand encodings and counts as one instruction. Dynamic constants may run bootstrap code; literal numeric tags avoid a hidden transfer.
- [JLS 10.7](https://docs.oracle.com/javase/specs/jls/se21/html/jls-10.html#jls-10.7): cloning a multidimensional array shares subarrays, so outer allocation alone is no fresh footprint.
- [System.arraycopy API](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/System.html#arraycopy(java.lang.Object,int,java.lang.Object,int,int)): the saved-source rule explains overlap; primitive mismatches and reference-copy partial failure explain the link boundary. Exact exception subclasses and null/negative precedence come from the pinned row probes, not API superclass names.
- [Arrays API](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/util/Arrays.html): copyOf truncates or pads with zero. Equal-length freshness and null-first behaviour are pinned probe/body facts.
- [ClassLoader.defineClass](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/ClassLoader.html): application class-path bytes cannot define a java.* replacement for E1.
- `lean/AchatesExec/Java/Sealed.lean`'s macro: it uses qualified `Java.Sealed`, so Jdk namespaces can use the same holder/compiler-substitution mechanism. Executable equations remain out of AchatesExec. `docs/naming.md`'s existing array and exception types need no extension for these signatures.

## Acceptance and verification

The text audit compared every concrete row of naming's table with the
admitted roots of the committed listing: 29/29 JVM ids, 29 unique model
names, 34 distinct conformance names, six blocked rows and six clone facts.
`git diff --check` passed. The existing reviewer probes ran once in the
foreground: `bash tests/fixtures/review/M5-T2a/run.sh`, exit 0, 41 checks;
15.050 s wall, 7.314 s user CPU and 0.701 s system CPU. The first timing
wrapper could not start because `/usr/bin/time` is absent; bash's built-in
`time` measured the actual run above. No probe or pin was edited.

The task's acceptance is the single foreground `make gate`. It ran once,
exit 2, **FAILED, over budget, 604.3/600 s**, and has one completed step
**OVER CAP**: `review/M3-T4a`, 61.9 CPU s against 60, factor 1.00,
186.5 s wall, throttling 1740/228082ms. Every functional check in that set
passed (including 1664/1664 full packages and the text pins); its cap
still failed. All other completed steps were ok. This is not the
budget-only acceptance of decision "M2-over-budget"; decision "M3-S4"
item 5 keeps a cap failure red. No second gate and no cap/budget/fixture
change. The host's observed 1-minute load ranged from 5.39 to 16.46;
its end reading was 10.08. The container has a two-core quota. Those are
observations, not a standalone attribution of the cap failure to the host.

Cancelled at the gate budget: quick differential, determinism,
`review/M3-T3c`, `review/M2-T1d`; `review/M3-D2spike` got a zero-time
budget row. Goldens, check-roles, evidence and near-miss quick have no
row. Other unchanged/memoized review sets were not refreshed; the table
below is the complete reported table, not a claim that every set ran.
The runtime/proof build, Gradle build, generated-code build, conformance,
coverage and license checks completed ok. M5's four pending coverage
requirements were listed, not failed, as the gate's milestone rule says.

No Done line or text review request: M5-T2a remains in Tasks in progress
with this completed draft and its acceptance blocker. The next session
must resolve/classify the M3-T4a cap reading under its existing rule;
the operator's merge gate must be green. The listing renderer's reviewer
step is separately required before M5-T2a merges. Main remains unmerged
in this branch as the person requested. T0 must pass before this commit.
No budget, input count, comparison, fixture or governance file changed.

The last text check clarifies `externals`: admitted E1 helper rows in a
linked root's fixed E3 closure are included (copyOf's min/arraycopy and
Long's Integer zero-count helpers), in addition to the transitive lifted
call sites, consistently with the promise's activation. Clone and
initializer/implicit-exception code get no separate E1 entry. This adds no
word or outcome rule. T0 verifies the final text/record changes after the
single gate; no runtime or test source changed after that run.

The run record is held here in the builder-trusted role's allowed notes
path. The role's allowlist does not include `docs/runs/`; triage can copy
this T1/T2 table to `docs/runs/M5.md`.


```text
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  6.5        -        -
install the achates command                  ok                  3.6    586.6      0.4
achates fixtures lint                        ok                  8.8    572.2      0.8
achates fixtures build                       ok                 39.0    562.9      5.4
achates fixtures list                        ok                  2.7    523.8      1.3
no forbidden keyword in AchatesExec          ok                  0.0    521.0      0.0
mutation runner self-test                    ok                  6.3    520.8      4.0
make check-promise                           ok                  0.0    514.4      0.0
lake build AchatesExec AchatesProof conformance ok                 77.7    593.2     52.6
diff --profile quick, fixtures + generated   OVER BUDGET       106.0    105.4     65.0
determinism check (extract, lean twice, cmp) OVER BUDGET        93.5     93.4     29.8
review fixtures: M3-T3c                      OVER BUDGET        73.0     72.7     25.6
review fixtures: M2-T1d                      OVER BUDGET        36.8     36.5     14.8
gradle build                                 ok                232.3    572.2      1.2
review fixtures: M2-T1a                      ok                 72.7    279.7     32.5     1.00     32.5   620/73629ms
review fixtures: M2-T3b                      ok                 89.5    279.3     45.6     1.00     45.6   790/96497ms
review fixtures: M3-D2spike                  OVER BUDGET         0.0      0.0      0.0
review fixtures: M3-T12                      ok                133.7    206.6     24.0     1.00     24.0 1307/170164ms
review fixtures: M3-T4a                      OVER CAP          186.5    280.2     61.9     1.00     61.9 1740/228082ms
review fixtures: M4-T4b                      ok                135.2    172.1     49.7     1.00     49.7 1325/158864ms
build of generated code                      ok                174.6    280.3    100.0
conformance --profile quick                  ok                 17.1    189.4      7.2
coverage rule (achates coverage)             ok                  5.6    521.0      1.6
licenses of the public fixtures (achates licenses check) ok                 10.4    521.0      4.3
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    319.7  took   7.3  cpu   2.0  factor 1.00
  at    347.1  took   4.6  cpu   2.1  factor 1.07
  at    371.7  took   5.0  cpu   1.9  factor 1.00
  at    396.7  took   4.6  cpu   2.0  factor 1.02
  at    421.3  took   6.8  cpu   2.4  factor 1.22
  at    448.1  took  15.0  cpu   5.0  factor 2.55
  at    483.1  took  10.0  cpu   3.4  factor 1.72
  at    513.1  took   4.6  cpu   1.9  factor 1.00
  at    537.7  took   4.6  cpu   2.0  factor 1.03
  at    562.3  took   7.2  cpu   2.8  factor 1.41
  at    589.5  took  11.7  cpu   5.5  factor 2.81
total                                        FAILED, over budget    604.3    600.0
make: *** [Makefile:21: gate] Error 1
```

### T0 preparation on the final text

Two foreground T0 runs hit only their time budget in the Gradle step:
60.9/60 s (Gradle 57.1 against 57.0, Lake ok 0.1 s), then 61.4/60 s
(Gradle 56.8 against 56.7). No functional failure was reported. The retry
started at 1-minute host load 2.24, after the earlier high load had fallen;
its end load was 2.71. Neither run changed a budget or test selection.

The exact Gradle command was run to completion in the foreground:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, exit 0,
138.866 s wall, 1.257 s user and 0.144 s system CPU in the launcher
(the Gradle daemon's work is not those child CPU numbers). The emitter
and structurer tests ran past the tier's earlier cutoff. This completes
the cancelled verification with the same flags and tests; it does not
replace the required passing `make t0` or the commit hook. No file was
hidden/moved and no source, fixture, hook, cap, count or tier changed.

Final foreground `make t0` passed, exit 0, 8.1/60 s, on the recorded text
and STATUS changes. Its fixture/differential affected sets were empty
(source/runtime did not change). `git diff --check` passed. The commit
hook must independently run the unchanged T0 again on the final records.

```text
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.7        -        -
gradle test (excluding deep, gate)           ok                  0.8     56.9      0.6
install the achates command                  ok                  0.2     55.5      0.3
achates fixtures lint                        ok                  0.5     55.3      0.7
achates fixtures build (--affected)          ok                  0.6     54.7      0.9
achates fixtures list                        ok                  0.8     54.0      1.1
golden IR and Lean of the fixtures (--affected) ok                  0.6     53.1      0.9
lake build AchatesExec                       ok                  0.1     58.2      0.0
achates diff --affected --profile smoke      ok                  0.4     52.4      0.6
total                                        ok                  8.1     60.0
```
