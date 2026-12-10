status: rejected

Recommendation: do not approve this draft yet. F1 and F2 remain open. This is the independent second opinion requested for M8-T7 round 6; the person decides the promise package, not this verdict line.

Property: every suite statement must be exactly an instance of its approved schema, with checked independent holes and a satisfiable precondition witnessed in its own module. Every source that Lake builds as part of that suite must be refused before elaboration if it can run supplied code, and every resulting declaration must reach the statement check and axiom audit; the prose must describe the schemas' actual scope.

## Inputs and independence

The initial tree was clean. Main's last eight first-parent commits contain `Merge M8-T5l` and `Merge M8-T5m`. History was read with hashes and dates only; the two required merge labels were checked through commit objects. No review file or note was opened. The request is the user's message and `git show M8-T5:plan/M8-tasks.md`, Order 6z, not an earlier review.

Reviewed package: `52d8c0dd177950421c77c1048de4ba1a22fee705`; diff from v5 approval `81d9db0a6`, then all six `docs/promise/*.md`. Implementation read with `git show main:<path>`, main `bc1b729925f89901377ae3945212cb9c95251d56`. In particular: `Scan.lean`, `Templates.lean`, `proof-suite.sh`, `scan_sources.lean`, `check_statements.lean`, `check-proof-statements.sh`, `audit-axioms.sh`, `proof-models.sh`, `proofs.sh`, and the gate's proof key, entry point and step tests. Main has removed `scripts/print_axioms.lean`; the audit now reads the shared listing.

Prover diffs are `git diff main...<branch> -- lean/ProofRegression/`, at these heads:

| Branch | Head |
|---|---|
| M8-T3a | `9d034924e2aa27c42c7060fa11442cb1ad0b16d6` |
| M8-T3b | `132a3b71ee58fefa2b816ed46a0d8db642d8441d` |
| M8-T3c | `c8f261e6e0f015c04062986ab9e5f57be85f9889` |

Supporting text: PLAN §§6.3, 9, 11.7 and 13; M8's plan and task order; ownership's promise, null boundary and manifest rules; naming's outcome, array, method signature, generated names and recursive-block rules; fixture-format's discovery/evidence rules. The JVM references for the amended explanations are the [SE 21 JAR specification](https://docs.oracle.com/en/java/javase/21/docs/specs/jar/jar.html) (executable-jar launcher attributes) and [JVMS §6.5](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html) (array operations). No earlier session's measurements or reasoning were used as evidence.

## F1 — the shared suite omits directory symlinks that Lake builds

**Sentence/check.** Proof-templates §1 promises “every file under `lean/ProofRegression/`, `Models/` included, and the root `lean/ProofRegression.lean`,” with the scan, listing, audit, model check and gate key using that definition, and refusal before any suite build. `scripts/proof-suite.sh:lean_files` uses `find` without following directory symlinks. Including `-type l` only includes links whose own names end in `.lean`; it does not traverse a linked directory. Lake's `ProofRegression.*` glob does traverse it.

**Scenario.** Put a directory `payload/` elsewhere in the same scratch checkout and link `lean/ProofRegression/Linked -> ../../payload`. Its `Probe.lean` contains:

```lean
import AchatesProof
run_cmd Lean.logInfo "M8_T7_R6_LINK_ELABORATED"
theorem untemplated : True := True.intro
```

The only executed effect of this probe is a Lean log message. There is no file or process IO in its Lean code. The committed `tests/fixtures/review/M8-T7-r6/run.sh` makes this plant and establishes with the actual Lake glob that it is built. Against main the source scan exits 0 with `scan_sources: 1 files admitted`; the regression exits 1. The linked file was not among that one file.

The omission survives the full entry point. In a scratch snapshot of main plus the three prover branches and the draft package, `make proofs` with this link and F2's ordinary file exits **0**:

```text
== 2. the source refusal (check-proof-statements.sh --scan)
scan_sources: 40 files admitted
proof-models: ok (9 model(s) match the emitter)
== 5. lake build ProofRegression
info: ProofRegression/Linked/Probe.lean:2:0: M8_T7_R6_LINK_ELABORATED
...
audit-axioms: ok
check-proof-statements: ok (13 statements, 13 witnesses, 4 templates in the doc)
proofs: ok
```

The thirteenth statement is F2's legitimate statement. Neither `ProofRegression.Linked.Probe` nor `untemplated` appears in `build/proofs/listing.txt`: `suite_modules` omits the module, so the listing does not import it and neither reader judges its declarations. This defeats both source refusal and complete statement/audit coverage, rather than merely allowing a different spelling of one command.

The same definition also makes a cached pass stale. With a fixed install key and tool-version string, main's actual `proofs_tree` gives the identical key before adding the link, after adding it, and after changing its target file: `010bd081221a74608d4666d9a9ac7cebf4fc36ffb5d2e2d34212af3a2bceb7bc`. The committed `key.sh` checks this through the real gate functions and exits 1. Thus a fix that refuses the link only inside the scan is insufficient if the gate can reuse the old proof-step pass without invoking that scan.

**Repair.** Give the shared definition an explicit rule for directory links, including a linked suite root: either refuse them before a cached proof-step pass can be used, or enumerate exactly the modules Lake will build, with explicit cycle/missing-target handling and failures propagated through every consumer. Include link presence/target changes in invalidation as appropriate. Add both the pre-build and key regressions. Do not weaken the scan's syntax list to address this traversal problem. The model check's analogous use of the shared enumeration also needs to obey the chosen rule.

**Owner.** Builder follow-up to **M8-T5m** (suite enumeration, consumers and proof-step key); **M8-T5b** for specifying the package's link rule and routing its repair. No change to `Templates.lean` is needed for this finding.

## F2 — the prose excludes a required throw that `equivModel` admits

**Sentence.** Proof-templates §5: “No statement about a throw or a divergence as the required outcome,” followed by “A fifth template is a change to this file.” Section 3.4, its schema and the implemented command instead admit a consumer function of type `JResult R`, with equality in all three outcomes. Section 4 requires a satisfying input, not a normal return, for this template.

**Scenario.** `tests/fixtures/review/M8-T7-r6/ThrowOnly.lean` uses the actual emitted `tricky.AlgoWrapSum.sum`, a consumer `alwaysThrow _ := .throw .nullPointerException`, precondition `fun a => a.isNone = true`, and witness `none`. The command's type is precisely:

```text
forall a, a.isNone = true -> alwaysThrow a = tricky.AlgoWrapSum.sum a
```

Since `alwaysThrow` is the constant throw, this statement requires that throw on every admitted input. The precondition is satisfiable, the consumer reaches no model, the normal schema and `verify` pass, and `achates_witness ... none` closes by `decide`. It builds, is listed as `equivModel` with fingerprint `cfa1f216…`, and passes the full statement check and axiom audit in the run above. No fifth template is involved. This concerns a theorem about the model alone; it does not claim JVM agreement for a null argument outside the method's manifest assumptions.

**Repair.** Say there is no *dedicated* throw/divergence template, and explicitly state that `equivModel` can require either through its consumer function and does not guarantee normal return on its witness. Include that case in the discussion of weak/trivial instances. The schema, implementation and §3.4 already agree; correct §5 rather than silently restricting their equality or adding a return obligation.

**Owner.** **M8-T5b** (package wording). No prover or builder-trusted repair is indicated; the fixture is a valid positive schema example.

## Template and statement audit

For the files actually enumerated, I found no weaker type substituted by the commands. The same `schemaType` parses the schema bytes for declaration and verification, inserts checked expressions, and compares the statement type with `Expr.equal`. Binder types are checked against the model domains before insertion. The model prefix is derived from the statement module; proper generated parents are refused. The reach walk follows types and values, includes recorded packed recursion definitions, and exempts matchers by Lean's registry. Statement holes and witness inputs use `checkHole`; `verify` requires theorem kind first and reconstructs the type. Syntax-only checks (root spelling and inserted coercions) run at command elaboration. Witnesses are built by `decide` and checked against the recorded precondition and inputs. The zero- and two-parameter test instances of all four schemas build.

The value check holds all four library schemas and fingerprints to this draft's blocks. The statement reader verifies tagged declarations, leaves untagged axioms to the audit, and judges other untagged propositions by their recorded ranges. The audit enumerates internal names as well. These protections do not cover an omitted module (F1).

The clean three-prover snapshot passes `make proofs`: **12 statements, 12 witnesses, 9 emitted model packages**. The statements have these scopes, read from their holes and helper definitions:

| Task / statement | Schema and actual claim | Witness |
|---|---|---|
| T3a `gcdEuclid_correct` | `funCorrect`; nonnegative signed inputs, `Nat.gcd` of their natural values | 12, 18 |
| T3a `gcd_correct` | `funCorrect`; the same claim for recursive gcd | 12, 18 |
| T3a `gcdSubtract_eq_gcdEuclid` | `equivModel`; positive signed inputs; consumer's own terminating unsigned remainder algorithm | 12, 18 |
| T3a `sum_correct` | `funCorrect`; every non-null array, signed element sum reduced to 32 bits | nonempty wrapping-sum array |
| T3b `adler32_is_rfc1950_adler32` | `funCorrect`; every non-null byte array, natural-number Adler fold modulo 65521 | bytes 49, 200, 0 |
| T3b `crc32Step_is_crc32_byte_step` | `funCorrect`; every state/byte, eight reflected polynomial steps | 4294967295, 97 |
| T3b `popTricks_counts_set_bits` | `funCorrect`; every 32-bit input, explicit bit-count fold | 4042322160 |
| T3b `crc32_returns_on_every_array` | `exnFree`; every non-null byte array, with no checksum correctness claim | bytes 49, 200, 0 |
| T3c `search_exnFree` | `exnFree`; every non-null array and key, no sorting hypothesis | sorted nonempty array, key 3 |
| T3c `search_loopInv` | `loopInv`; signed sorted input, found-key or strict insertion-point postcondition, plus return on the same witness | same array/key |
| T3c `dotPrefix_exnFree` | `exnFree`; non-null first array, second at least as long; null second also allowed when first is empty | two nonempty arrays |
| T3c `triSum_loopInv` | `loopInv`; every signed input, pair sum over `j < i < max(n,0)` modulo 2^32 on normal return, plus return at 4 | 4 |

No prover statement needs revision on this evidence. In particular the binary-search postcondition covers both result signs and constrains every element around a negative insertion point; the nested-loop postcondition is a real arithmetic property, not `True`. Each precondition has broad nontrivial inputs. The twelve are six `funCorrect`, three `exnFree`, two `loopInv`, and one `equivModel`.

The witness excludes unsatisfiable `pre` only when the statement is actually listed. Beyond that, singleton preconditions, `post := True`, immediate-return inputs and constant specifications remain admitted as §5 says. `loopInv`'s witness return prevents an everywhere-nonreturning model from satisfying that template, but does not prove termination on other inputs. `equivModel` has no such return conjunct (F2). Proof technique itself is intentionally not locked.

## Other package boundaries and validation

I found no additional open defect in the changed launch-frame or null-representation explanations. A null row is representable as `none` while remaining outside the comparison relation for a non-nullable element; reading through it can throw. This separates the runtime's representational capacity from the caller's manifest condition. Executable-jar launcher attributes are a real separate launch channel; the amended frame excludes it explicitly and says the tool does not establish that frame itself. The unchanged license file remains part of the package; this review did not re-audit upstream licenses. No assumption word or golden changed in this review, and the draft's unchanged approval lock is not a rejection reason for this promise review.

PLAN §9 cannot establish several universal claims, and the package now states those limits rather than pretending the checks prove them: an infinite loop cannot be confirmed by timeout; functional continuity of emitted loops remains an argument; a user's arbitrary extraction gets no fixture golden/differential run; sharing with a static of an unanalysed class is beyond the monitor's static walk; alternate JVM executions, concurrent writers and launcher provenance are not established by one controlled run. Concrete examples are `while (true) {}`, an alias held by an unanalysed static, `d(20000)` returning under one JIT state and overflowing under another, and launching the tool with `java -jar` plus an `Add-Exports` manifest. These are disclosed evidence limits, not additional open findings. M8's theorem evidence concerns fixture methods only, as the amended evidence table now says.

Additional independent source probes were refused before a suite build: nested `run_tac`, a quoted `command_elab` attribute, `debug.skipKernelTC`, `native_decide`, `decide +native`, and a direct import of `Std` (outside the four admitted roots). The parser-based node walk correctly exposes these nodes. Main's **45 existing proof-key/entry-point/order tests** were executed verbatim from the corresponding segment of `scripts/gate.sh` in a scratch wrapper: **0 failed**. These include root-witness rejection and source refusal before the `make proofs` suite-build step; they lack the directory-link case.

All builds/probes ran under `build/m8t7r6/`, on L1's inherited affinity 8,10, without timed assertions. The mandatory foreground `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` passed. `make t0` passed: wall 7.3 s, CPU 8.1 s, load factor 1.03, judged 7.9 s, share 120 s. No T1/T2 or full merge gate was requested on this untimed lane; this recommendation is not a merge approval. The pre-commit hook must pass independently.

Reproduction is in `tests/fixtures/review/M8-T7-r6/README.md`. Raw evidence is uncommitted under `build/`; decisive lines are quoted above. Checksums of this run:

| Log | Bytes | SHA-256 |
|---|---:|---|
| `build/m8t7r6/proofs.log` | 44578 | `91f00743f03351c3bc9df0eafdd17519c987839989747f3c8c1c181cae8e068b` |
| `build/m8t7r6/planted-proofs.log` | 41593 | `665cebf5d819d6c8073ed4193b911c7b05ae7f1b55d0a24331dab8cb62b82d46` |
| `build/m8t7r6/proof-step-tests.log` | 3526 | `3d6b29b7145b4506192b40deff840b3b4af284435571fad6dc15cfc405c6dbee` |
