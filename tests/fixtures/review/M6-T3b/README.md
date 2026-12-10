# review/M6-T3b: rounds 1 and 2 of M6-T3b's review

The reviewer's probes for `main...M6-T3b` (docs/reviews/M6-T3b.md, "Round 1"). They build bytecode with ASM at the clauses of
`docs/ir-spec.md` L40, L38.3 and L38.4, `docs/ownership.md` 6 (`object-methods`) and 8 (decision "M6-T3b-F2"), and run them through
`bin/achates extract --closure`, `check` and `lean`. No file carries the fixture marker. `run.sh [--update] [<repo root>]`, about 18 CPU s
(round 2's kotlinc part included).

- `tools/Gen3b.java` writes the classes of package `r3b`. It also prints what the pinned JVM does with them (`expected/probes.txt`):
  each companion probe in a loader of L38.4's form, and each marker method called with a null and with a non-null marker.
- `expected/reading.txt` is the reviewer's reading of every method of the document, written from the texts before the product ran.
  It gives the IR's form (lifted with the marker parameter's position, or refused) and the manifest's status and sorted reasons. No
  tool rewrites it; `--update` rewrites only the JVM's pin.
- The emitter check reads `docs/naming.md`, "Default-argument markers (M6)", and its module table. Each marker method in S* gets a
  function in `Funs` and no registry entry. A marker method outside S* gets neither. The registry has exactly the accepted entries.

| probes | clause | the text's reading |
|---|---|---|
| `M.ok$default`, `l2$default`, `Box.<init>(IILDCM;)V` + callers | L40's form; call with `aconst_null` right before | marker; entry `UNSUPPORTED_TYPE:<marker>` only; callers accepted |
| `rd$default` (aload s), `st$default` (astore s), `ls$default` (lstore s), `lw$default` (lstore s-1), `ns$default` (not synthetic), `str$default` (last `String`), `Box.<init>(JLDCM;)V` (aload s) | L40's closed form | no marker: refused by the type row; callers `UNKNOWN_EXTERNAL` |
| `callArr` (`newarray`), `callNop` (`aconst_null; nop`), `callTgt` (invocation a branch target) | L40's call rule, L21 | `UNKNOWN_EXTERNAL` at the invocation |
| `G1`/`G2`/`G13`/`G19` | L38.3's production (`new C` a branch target; C with another static method; C's `()V` private) | `ACCEPTED` |
| `G3`-`G12`, `G15`-`G17`, `G20` | one clause on C, f or the five instructions broken | `CLINIT_SIDE_EFFECT` (the JVM extracts `[1, 2, 3]` for all but G20) |
| `G14` | C at major 50 (L38.4) | `VERIFIER_CHOICE` |
| `H#hashCode()I`, `H2#hashCode()I` (private), `M#hashCode()I` (static), `H2#hashCode(I)I` | KD4 | `OBJECT_METHOD`, `OBJECT_METHOD`, accepted, accepted |
| `mh$default`, `mr$default`, `callMh`, `callMr`, `orr`, `hh` | section 8's three cases | marker outside S\*: own + closure + marker reasons; S outside S\*: closure only; outside S: own only |

Round 1 found nothing: every line equals the text's reading. Ten product plants were caught, in a scratch root with patched classes
swapped into a copy of the install. They were: loads of s ignored; the s-1 rule; the synthetic flag; the branch-target test; C's final
clause; C's field clause; C's version; KD4 on private methods; marker helpers in the registry; and the closure's reasons on an
ordinary method outside S (the F2 shape).

## Round 2: the kotlinc probes

Round 2 (docs/reviews/M6-T3b.md, "Round 2") read the activation and attacked the same clauses with the bytes the pinned kotlinc
writes for group D's constructs. `tools/Kt3b.kt` (package `r3k`) is compiled by the install's kotlinc. Its entries
(`tools/entries-kt.txt`) are lifted with `--closure`, checked and emitted. The product's lines are compared with
`expected/reading-kt.txt` (the same form as `reading.txt`; a `>=` line names reasons among others) and the activation's words of
every accepted entry with `expected/words-kt.txt`. Both were written from the texts after reading the bytes with `javap`, before
the product ran. Two of the reading's lines were wrong at first and were corrected to the texts (the header of `reading-kt.txt`
says which). The emitted package gets the same emitter check.

| probes | clause | the text's reading |
|---|---|---|
| `P.copy$default`, `area$default`, `F.m$default`, `ext$default`, `pv$default` (package-private), `ov$default` (+ the `@JvmOverloads` `ov(I)I`), `Box.<init>(IIILDCM;)V`, `DD.<init>(IJILDCM;)V` (a `long` before the mask) + callers, `Box()` | L40's form; kotlinc's call | marker; entry `UNSUPPORTED_TYPE:<marker>` only; callers accepted; a function, no registry entry |
| `outer$default` calling `inner$default` | a marker call in a marker method | both in S*; `co` accepted |
| `O.m$default` (open member: `aload` of the marker) + `om` | L40: no marker method | refused (`UNSUPPORTED_TYPE:Object` among its reasons); `om` `UNKNOWN_EXTERNAL` |
| `Q.copy$default` (a value-class property) + `qk` | ownership.md 4 and 5.1 rule 1; section 8 | `AMBIGUOUS_PATH` and the marker reason; `qk` `NULL_ELEMENTS` alone (the `null` in `s`'s slot) |
| `K1` (`@JvmField` array + `const`), `K3` (`companion object Named`), `S2` (data class, `@JvmStatic gen`) | L38.3's production as kotlinc writes it | read: callers accepted with `extracted_constants` |
| `K2` (`val U` read through `Companion.getU()`) | L38.3, last paragraph | `k2` `UNSUPPORTED_TYPE:Lr3k/K2$Companion;`; `getU` and `access$getU$cp` accepted, `extracted_constants` |
| `Obj` (a Kotlin `object`) | the production names D itself | `ob` `CLINIT_SIDE_EFFECT` |
| `H.hashCode()` (data-class override) + `hh` | KD4; section 8 | `OBJECT_METHOD`; `hh` `UNKNOWN_EXTERNAL:r3k.H#hashCode()I` |
| `cdk`, `cdm`, `cln` (a static read, `Math.abs`, a `new` of the leaf class `O`, each only inside the `$default`) | section 8, "Marker entries" | `extracted_constants`, `externals` `java.lang.Math#abs(I)I`, `closed_world` on the caller |

Round 2 found nothing: every line equals the text's reading. Nine product plants were caught (`build/rv3b-r2/plant.sh`, round 1's
scratch-root recipe, not committed), with an unchanged control passing. Four were caught by this part alone: marker callees left out
of the `extracted_constants`, `closed_world` and `externals` traversals, and the companion production tied to the spelling
`Companion`. The other five were the constructor's slot counted from 0, a marker method's own reasons dropped outside S, the
`NULL_ELEMENTS` report waived for a `$default` callee, and KD4 dropped for this package's `hashCode`. Separately, a one-off run
(not in the set) compared the built model with the JVM on 29 accepted methods and 46 inputs, and they were equal.
