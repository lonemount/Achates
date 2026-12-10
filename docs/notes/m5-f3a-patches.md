# M5-F3a builder step: 21 Java patches

2026-10-09, branch `M5-F3a`, builder. Product source base: main
`134af487`; test-writer entries: `82b0484b`, count correction `ab84791a`.
The catalog and fixtures stay as the test writer committed them.

Every file under `mutation/patches/` is a diff of existing main Java
sources. `RunCatalog` applies it to a scratch copy, compiles the entire
module with Java 21 and `-Xlint:all -Werror`, replaces that module's jar
in a copied CLI installation and compares fixture dumps against a control
built by the same route. No patch is applied to product sources here.

## Patch boundaries

| Entry | Scratch source | Planted behavior |
|---|---|---|
| `ir-reader-long-const-wraps-32` | `IrReader.expr` | Parse a J constant as a long, narrow to an int and spell that signed value; I constants remain unchanged. |
| `ir-reader-switch-key-sign-dropped` | `IrReader.stmt` | Strip a leading minus from each switch key before parsing. |
| `ir-reader-field-final-from-nullable` | `IrReader.classRecord` | Read each field's final flag from its nullable member; keep the class kind. |
| `ir-writer-switch-keys-text-order` | `IrWriter.stmt` | Sort each case's decimal key strings lexically and sort cases by their first emitted key; preserve their bodies. |
| `ir-validator-nn1-adjacent-only` | `IrValidator.guard` | Search only the immediately preceding statement for V-NN-1; keep the other guards' search. |
| `ir-validator-div1-kill-by-read` | `IrValidator.guard` | Add local reads to intervening writes for V-DIV-1 alone. |
| `lift-no-freshness-store` | `Translator.store`, `increment` | Omit L3 materialization for scalar stores and iinc; retain bounded-expression and branch materialization. |
| `lift-iinc-immediate-unsigned` | `Translator.increment` | Mask the immediate of a three-byte instruction with 255; retain signed six-byte wide iinc. |
| `lift-icmp-operands-swapped` | `Translator.branch` | Exchange the two operands of ordered if_icmp forms; keep equality and one-operand branches. |
| `lift-iushr-as-ishr` | `Translator.step` | Map iushr/lushr to ishr/lshr; leave other shifts alone. |
| `own-off-alias-return-params-borrowed` | `Binding`, `MethodAnalysis.move`, `ret` | Suppress ALIAS_RETURN for borrowed parameter references; retain it for locals moved from an allocation into a parameter's slot. |
| `own-off-alias-return-fresh-moved` | Same | Suppress ALIAS_RETURN only for those moved locals; borrowed references remain rejected. |
| `own-off-null-elements-return` | `MethodAnalysis.ret`, `use` | Suppress NULL_ELEMENTS at returns of a null or maybe-null reference, leaving other uses and ambiguous-path checks intact. |
| `own-off-null-elements-store` | `MethodAnalysis.storeElem` | Suppress the two null-row store reasons; preserve field-store rules. |
| `own-off-null-elements-maybe-null-use` | `MethodAnalysis.use` | Treat a nullable, non-stale binding with exactly one path as a Ref at ordinary uses; preserve nullable-field uses and ambiguous paths. |
| `own-off-ambiguous-path-merge` | `MethodAnalysis.use` | Select the first path at a non-stale multi-path use; preserve nullable and stale checks. |
| `own-off-ambiguous-path-slot-write-stale` | `MethodAnalysis.call`, `copy`, `move` | Omit covering invalidation after reference slot stores and call writes; preserve move rebinding and index invalidation. |
| `own-off-ambiguous-path-index-assign-stale` | `MethodAnalysis.killAfterAssign` | Omit assignment-driven index-path invalidation; preserve covering invalidation. |
| `own-summary-writes-store-readonly` | `MethodAnalysis.storeElem`, `storeField` | Add direct scalar stores to R instead of W. |
| `own-summary-writes-last-param-readonly` | `OwnChecker.entry` | Remove the last parameter from a manifest's writes list when at least two occur; use the same list for returns.updated, leaving call summaries intact. |
| `own-summary-writes-move-readonly` | `MethodAnalysis.copy`, `move` | Omit write(q) and covering invalidation for reference moves/copies; preserve move rebinding and call writes. |

## APIs inspected

`OwnChecker.check(Ir.Document)` writes the in-memory document and calls
its byte-reader entry point. Thus the reader and writer mutations are
on the checker path; they need no harness rewrite to exercise them.
`IrReader.read` validates the parsed JSON before constructing records.
Reader mutations deliberately alter records after that validation;
validator mutations alter the validation itself.

ASM's `IincInsnNode.incr` has already been sign-extended, including wide
instructions. `Code.offset` retains the raw instruction offsets. A valid
iinc is followed by another instruction: three bytes means ordinary
iinc, six means wide. Testing that length keeps even a wide encoding of
a small negative immediate signed. The patch's fallback leaves the
immediate signed if there is no following instruction.

After a move, the checker represents both an original borrowed local
and the moved allocation's local as paths rooted at a parameter. The
ALIAS_RETURN mutants need to distinguish these histories to switch off
only their catalog clause. Each adds a scratch-only `moved` bit to
`Binding`, default false and preserved by local copies and makeStale.
The borrowed-return mutant tracks **may have moved**: join uses OR and
a move sets it when any path is rewritten. The fresh-moved mutant tracks
**definitely moved**: join uses AND; a move sets it only when every path
is rooted at the allocation being moved (or it was already definite).
Return filtering uses the appropriate bit.
This does not add a rule or provenance field to the product.

The first fresh-moved patch also used OR. That loses the borrowed history
at a join whose two branches bind the same parameter path, one by
borrowing and one by allocation plus move. For example, one branch binds
`x` to `m[0]`, while the other allocates `x` and moves it into `m[0]`;
then `return x` has one path but mixed histories. The final fresh-moved
patch retains ALIAS_RETURN for that join. Two definitely moved inputs
still join to definitely moved. Only this patch was refined after the
one gate and rerun through patch check and selected acceptance; the
other 20 verdicts remain valid. The reviewer should exercise this join.

`MethodAnalysis.use` must supply a usable binding and recorded
`StatementFacts` when a mutant treats a merged or nullable path as usable;
merely deleting the reason would leave later stores unanalyzed. Those
patches normalize the binding at the use and run the existing Ref path.
The null-return and null-store patches suppress their policy reasons;
a downstream consumer may still refuse the newly accepted shape. Such
errors remain separate from behavioral mismatches in the mutant report.

`write` records W; move/copy and call transfer separately invalidate
covered bindings. The slot-stale patch preserves W, whereas the
move-readonly patch omits both W and invalidation for move/copy alone.

## Validation

Results and timings are recorded in `docs/runs/M5.md`, under
"M5-F3a builder step". The reviewer request is `docs/reviews/M5-F3a.md`.
The patch checker establishes application, Java compilation and fixture
changes; the selected catalog acceptance separately establishes catches,
survivors or applicability gaps against passing controls.

Staging exposed unified-diff blank context lines as trailing whitespace
in seven patch files. They were regenerated with bare blank context
lines (accepted by `git apply`); three use two lines of context to avoid
a final blank patch line. Each original and formatted patch was applied
by the runner's exact `git apply -p1 --whitespace=nowarn` route to separate
pristine scratch copies. Every resulting Java file has an identical
SHA-256 hash, preserving the checked compilation and fixture behavior.
The final patch bytes are in place before any mutant run. Staged
`git diff --check` and the builder path check pass.

The switch-key patch's index metadata was regenerated after the unsigned
parser correction. Applying its old and final diff likewise produces
identical Java SHA-256 hashes; the post-image index now matches the
repaired source. This metadata change also precedes all mutant runs.

The first sign-dropping patch used `Integer.parseInt`, which threw an
uncaught `NumberFormatException` on the stripped `-2147483648` key in
`LookupSwitch`: `2147483648` exceeds the signed parser's range. The final
patch uses `Integer.parseUnsignedInt` after stripping the sign, so that
all stripped magnitudes fit in an int's bits and the fixture dump can
finish. For that boundary alone the bits still represent MIN_VALUE;
other negative keys become their positive magnitudes. This boundary is
explicit for the reviewer; no fixture or catalog entry was changed.

The first selected-catalog acceptance stopped in the unpatched IR quick
control: one JVM timeout on `NamesRuntimeRenameClash#javaPair(II)I`, row
`[0,0]`, with the model returning 0. No mutant had run. The fixture's
body is a scalar multiplication and addition, without a loop. A focused
quick run of that method alone passed both Java compilers with a fresh
cache (320 rows), followed by a run against the retained scratch cache:
only the failed javac method reran; the passing ecj method was memoized.
The original control failure is kept in the run record, not counted as
a catch or a pass. The timeout's cause is not established.

`Diff.runMethod` does not publish comparisons containing a timeout or
crash, and `JvmRunner` does not keep ground truth containing a timeout
or fail line. Thus the failed method's key was absent from the original
scratch cache; the focused retry published its genuinely passing result
through the normal CLI. The resumed harness is given a fresh scratch
root seeded with a copy of those content-addressed results. It keeps
all 11,414 valid quick comparisons and resumes the never-run mutants;
no cache result is hand-written, removed or relaxed. The first resumed
invocation selected one mutant, passed the quick control, then reached
the smoke control's unchanged 3600-second suite limit before any mutant
ran. Its cache retained 10,181 passing smoke comparisons alongside the
11,414 quick comparisons. A fresh scratch root seeded with those results
resumes all 21 still-unrun entries; the failed controls remain failures
in the record. This does not increase a timeout or reduce an input set.

The differential key includes the manifest's ordered `writes` list and
`HeapMonitor.codeHash()`. `Diff.runMethod` explicitly records that other
parameters are unwritten under monitor rule 4. This keeps a write-summary
mutation's comparison separate from its control and makes the unwritten
parameter contract part of the independent runtime check.
