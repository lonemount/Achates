# The M1 runtime, checked against the JDK (M1-T3)

What was inspected before `lean/AchatesExec/Java/*` was written, and what was run against the JDK afterwards. Everything ran in the agent image, JDK Temurin 21.0.12.1+1 (`java -version`: `openjdk version "21.0.12.1" 2026-08-18 LTS`), Lean v4.34.1 (D0). The scratch programs are outside the repository; their sources are below.

## JVMS text read (§6.5, `docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html`)

- **`ireturn`:** "The current method must have return type boolean, byte, char, short, or int … Prior to pushing value onto the operand stack of the frame of the invoker, it may have to be converted. If the return type of the invoked method was byte, char, or short, then value is converted from int to the return type as if by execution of i2b, i2c, or i2s, respectively. If the return type of the invoked method was boolean, then value is narrowed from int to boolean by taking the bitwise AND of value and 1." So `Java.toBool` is `(a &&& 1) == 1`, not "non-zero". The same for `bastore` into a `boolean[]` ("narrowed by taking the bitwise AND of value and 1").
- **`iinc`:** "The const is an immediate signed byte … The value const is first sign-extended to an int, and then the local variable at index is incremented by that amount." With `wide`: "a two-byte immediate signed value". So `iinc` is `Java.iadd x c` and needs no definition of its own (`docs/naming.md`).
- The rules for `idiv`, `irem`, the shifts and `i2l`/`l2i` are those of `docs/notes/lean-bitvec.md` (M0-T4). The bitwise instructions `iand`, `ior`, `ixor` (and the long forms) are "the bitwise AND (conjunction, OR, XOR) of value1 and value2".

## Lean facts found while writing it

- **`toBool` at the root is the core's.** `ToBool.toBool` is exported to the root, so inside `namespace Java` `toBool` means ours, but wherever `Java` is opened it is ambiguous (`ambiguous term, use fully qualified name, possible interpretations [Java.toBool, @ToBool.toBool]`), also in `unfold toBool`. `docs/naming.md` says generated code writes `Java.toBool`. No other `Java.*` name clashed (`land`, `lor`, `lxor`, `ishl` … are fine).
- **A docstring `/-- … -/` before `mutual` or `section` is a parse error** (`unexpected token 'mutual'; expected '#guard_msgs', 'abbrev', …`); use `--`.
- **`BitVec.toInt_sshiftRight'` needs both operands of one width.** The long shifts take an `int` count, so it does not apply. `unfold BitVec.sshiftRight'` gives `x.sshiftRight y.toNat`, and `BitVec.toInt_sshiftRight` (`(x.sshiftRight n).toInt = x.toInt >>> n`) applies. `Int.shiftRight_eq_div_pow` turns that into `x.toInt / 2 ^ n` (for a positive divisor `/` on `Int` rounds down, which is JVMS `ishr`'s ⌊value1 / 2^s⌋).
- **The count mask as a number:** `(s &&& 31#32).toNat = s.toNat % 32` by `BitVec.toNat_and` and `Nat.and_two_pow_sub_one_eq_mod s.toNat 5`.
- **`JResult.instCCPO` depends on `Classical.choice`** (the supremum of the flat order). `Java.*` depend on `propext` and `Quot.sound` at most (`Java.iadd`: none). Both are core axioms. Pinned in `AchatesProof/Runtime.lean` by `#guard_msgs`.
- **What a `partial_fixpoint` value looks like to a check:** a definition whose value mentions `Lean.Order.fix` (`f` itself, or for a `mutual` block the packed `f.mutual` that the functions project from), with the `CCPO` instance as the one instance-implicit argument of `Lean.Order.fix` (`@Lean.Order.fix α inst f mono`). With the instance missing, the value mentions `Classical.ofNonempty`. `AchatesProof/FixpointCheck.lean` reads exactly that: the instance argument of every `fix` application, whatever else the value mentions (round 1 of the review showed that testing for a mention of `JResult.instCCPO` is not enough; see below).
- **Which `CCPO` instances are pointwise in their arguments.** `#print Lean.Order.instCCPOExceptT` (and `OptionT`) is `inst (Except ε α)` for `inst : ∀ α, CCPO (m α)`; `StateT` and `ReaderT` are `instCCPOPi`; `instCCPOPProd` is componentwise. Their bottom is the bottom of their arguments, so they are the `structural` instances of the check. `Option` (`none`), `FlatOrder` (the bottom it is given), `IO`/`EIO`/`ST` (`Classical.ofNonempty`) are not. Lean v4.34.1; `Init/Internal/Order/Basic.lean`.
- **`partial_fixpoint` packs only members that call each other.** `mutual` members that do not are separate `fix` definitions; members that do become `f.mutual : A ×' B`, the functions project from it. If one of those has a shadowed `CCPO` instance and the other does not, elaboration fails (`Cannot eliminate recursive call`), since `MonoBind JResult` cannot relate the two orders.
- **`Lean.Environment.constants.foldStage2`** folds over the constants of the current module only, which is what `#assert_all_jresult_fixpoints` needs.
- `autoImplicit = false` (the package option) needs `universe u` and `variable {α : Type u}` in `Java/Result.lean`, as in `Spikes/D3.lean` (D3, "What follows"); `Spikes/D2.lean` has 101 errors under it and is left as the spike it is.

## The JDK oracle, extended with the bitwise operations

`RuntimeOracle` is `D1Oracle` from `docs/notes/lean-bitvec.md` (class renamed) with six more lines after the `lcmp` line:

```java
        ii("iand", (a, b) -> a & b);
        ii("ior", (a, b) -> a | b);
        ii("ixor", (a, b) -> a ^ b);
        ll("land", (a, b) -> a & b);
        ll("lor", (a, b) -> a | b);
        ll("lxor", (a, b) -> a ^ b);
```

`javap -c` on the compiled class shows one `iand`, `ior`, `ixor`, `land`, `lor` instruction each, in the lambda bodies (`lxor` occurs four times: the oracle's own hash step uses it too). `java RuntimeOracle.java` and `java -Xint RuntimeOracle.java` print byte-identical output: 21,832 lines (21,802 rows and 30 checksum lines), sha256 `fda8b74a4044bd78f7a50b88e515bf8e65dab58a2d384e872ae31df444c077e7`. The 24 checksums of D1's operations are the ones in `Spikes/D1.lean` (the reproduction is the same program). The six new ones:

```
# checksum iand 0x18a84fd171fa7e2d
# checksum ior 0xd6b22af7ef0bd31d
# checksum ixor 0x11be68413c8528f5
# checksum land 0x1f45b2cecb3159ab
# checksum lor 0x8453753803cac5bb
# checksum lxor 0xe4e2c307c0c6f435
```

`AchatesProof/JdkGrid.lean` recomputes the checksums of the 26 operations `AchatesExec` has (`i2b`, `i2s`, `i2c` and `lcmp` are not defined in M1) from `Java.*` over the same grid, 20,800 rows, and fails on any difference. Its outcome type keeps the exception out of band (`word`, `arith`, `other`), so a wrong exception class fails there too.

## The exception chains

`Chains.java` prints, for each of the twelve classes of D11, the names from `Class.getSuperclass()` up to `Object`:

```java
public class Chains {
    public static void main(String[] args) {
        Class<?>[] cs = {
            Throwable.class, Exception.class, RuntimeException.class, NullPointerException.class,
            ArithmeticException.class, IndexOutOfBoundsException.class, ArrayIndexOutOfBoundsException.class,
            NegativeArraySizeException.class, ArrayStoreException.class, IllegalArgumentException.class,
            IllegalStateException.class, UnsupportedOperationException.class
        };
        for (Class<?> c : cs) {
            StringBuilder sb = new StringBuilder(c.getName()).append(" :");
            for (Class<?> s = c.getSuperclass(); s != null; s = s.getSuperclass()) sb.append(' ').append(s.getName());
            System.out.println(sb);
        }
    }
}
```

The literal list in `AchatesProof/Runtime.lean` section 0 was generated from this output (a script, not typed), and `JExn.sub` builds every chain from its parent's, so a chain cannot disagree with the hierarchy above it. `ArrayIndexOutOfBoundsException` is `[IndexOutOfBoundsException, RuntimeException, Exception, Throwable, Object]`; the other subclasses of `RuntimeException` are `[RuntimeException, Exception, Throwable, Object]`.

## Random differential: the compiled definitions against the JDK

The grid is finite and chosen by hand, so as in D1 a second check draws operands from a seeded stream that neither side chose. `RuntimeRandom.java` is `D1Random.java` (`docs/notes/lean-bitvec.md`) with the class renamed and one line more after the `lcmp` line:

```java
        ii("iand", (a, b) -> a & b); ii("ior", (a, b) -> a | b); ii("ixor", (a, b) -> a ^ b);
        ll("land", (a, b) -> a & b); ll("lor", (a, b) -> a | b); ll("lxor", (a, b) -> a ^ b);
```

The Lean side is a scratch Lake package that `require`s `Achates` by path (`lean/`), and builds `Rand.lean` natively (`lean_exe` `rand`): D1's `Rand.lean` with `Res` replaced by `JResult`, the operations replaced by `Java.*` (they are total functions for all but the four divisions, lifted with `.ok`), and the fold reading the outcome:

```lean
def fold {w : Nat} (h : Word) : JResult (BitVec w) → Word
  | .ok v => (((h ^^^ 0#64) * PR) ^^^ v.signExtend 64) * PR
  | .throw e => if e = JExn.arithmeticException then (h ^^^ 1#64) * PR else (h ^^^ 2#64) * PR
  | .div => (h ^^^ 2#64) * PR
```

The stream is SplitMix64, seed 42, restarted for each operation; 1/8 small values (−16..16), 1/8 boundary values, 3/4 uniform. Result:

- N = 20,000 and N = 1,000,000 operand pairs per operation: the 26 checksums are **identical** to the JDK's (26 million evaluations; the native executable took 55 s for N = 1,000,000). `RuntimeRandom.java` with `-Xint` at N = 20,000 prints the same as with the JIT.
- The four operations the runtime does not have (`i2b`, `i2s`, `i2c`, `lcmp`) are not compared.

## Mutation check of the definitions and of the checks on them

Each change below was made alone in a fresh scratch copy of `lean/` (outside the repository), which was then built. "Killed" means the build fails. `JdkGrid` and `Runtime` are `AchatesProof/JdkGrid.lean` and `AchatesProof/Runtime.lean` (values and theorems). All 30 mutants still build in `AchatesExec` (so only the value checks can see them).

| Mutant | `JdkGrid` | `Runtime` |
|---|---|---|
| `ishl` mask 63; `ishr` mask 63; `iushr` mask 63 | killed | killed |
| `lshl`, `lshr`, `lushr` mask 31 | killed | killed |
| `lushr` arithmetic; `ishr` logical | killed | killed |
| `idiv` with no zero test | killed | killed |
| `idiv` throwing on `MIN / -1` | killed | killed |
| `idiv` with the core `/` (unsigned) | killed | killed |
| `irem` with `smod`; `lrem` with the core `%` | killed | killed |
| `ldiv` returning `ok 0` on zero | killed | killed |
| `idiv` throwing `RuntimeException` on zero | killed | killed |
| `ladd` as `-`; `imul` as `+`; `ineg` as `~~~` | killed | killed |
| `iand` as `\|\|\|`; `lxor` as `\|\|\|`; `land` as `\|\|\|` | killed | killed |
| `ior` as `^^^` | killed | **survived** (fixed, below) |
| `l2i` keeping 31 bits; `i2l` zero-extending | killed | killed |
| `toBool` as "non-zero"; `ofBool` swapped; `ofBool true = 2` | passes | killed |
| `ArithmeticException` chain without `RuntimeException`; `ArrayIndexOutOfBoundsException` under `RuntimeException`; `Throwable` with no superclass | passes | killed |

The survivor: the first version of the hand-written `ior` guards had `MIN | MAX`, `0 | 0` and `1 | 2`, on which `|` and `^` agree. Guards with overlapping bits were added (`3 | 1 = 3`, `-1 | 5 = -1`, `0xF0F0F0F0 | 0xFF00FF00`, and the long forms); the mutant is now killed. The grid is silent on booleans and exception chains, as it has no data for them: those are held by `Runtime` here, and by conformance (`ofBool`/`toBool`, M1-F1) and M4 (chains).

The bottom check (`AchatesProof/FixpointCheck.lean`) was mutated the same way, four times: without the `Classical.ofNonempty` test, without the `JResult.instCCPO` test, without the "is a `partial_fixpoint` definition" test, and with a scan that finds nothing. Each makes `AchatesProof/FixpointNegative.lean` or `AchatesProof/Fixpoint.lean` fail to build.

Round 2 (after the reviewer's `BottomSmuggle.lean`): the `JResult.instCCPO` test became a test of the instance argument of each `Lean.Order.fix` (see `Lean facts`). The fixture's `spinSmuggle` (an unused `let _ := (JResult.instCCPO : CCPO (JResult JLong))` under a shadowing instance, provably `ok 0`) is in `FixpointNegative.lean` too. Its guards: `spinSmuggle`, `spinOther`, `spinC`/`spinD` (the `mutual` pair, found through `spinC.mutual`) and `spinOption` each fail with the instance the `fix` was given in the message; `Fixpoint.lean`'s eight shapes (through `instCCPOPi` and `instCCPOPProd`) still pass.

Ten one-line mutants of the new check, each built with `lake build AchatesProof`: `badInstance` always `none`; `instCCPOPProd` or `instCCPOPi` out of `structural`; `instCCPOOption` into it; no descent into the instance arguments of a structural instance; no "not a `partial_fixpoint`" test; no `Classical.ofNonempty` test; the packed `mutual` definition not followed; a `fix` without an instance argument accepted (killed by `FixpointNegative.halfFix`, added for it, a hand-written `@Lean.Order.fix (JInt → JResult JInt)`). All nine killed. The tenth, dropping the arity test in `badInstance`, survives: it only guards `args[i]!`, and a well-typed `CCPO` instance is always fully applied, so no Lean term reaches it; it stays and is commented as defensive.

Not tried: `ishl` with no mask at all (D1 dropped it too: with the grid's counts of 2^31 − 1 the core shift builds a number of that many bits and the build runs for minutes).

## `AchatesExec` imports `Init` only

`importModules #[{module := `AchatesExec}]` lists 655 modules, all under `Init` (the check also allows `Std`, which nothing imports yet) plus the six of `AchatesExec`. `AchatesProof/ExecImports.lean` repeats that walk and fails the build on any other module, so the `Lean` package cannot enter the runtime by an added `import`. Checked with a scratch copy whose `Java/Exn.lean` starts with `import Lean`: the build fails and names the `Lean.*` modules.

## What the JVM does with a non-0/1 int returned from a `boolean` method

The JVMS says AND 1 (quoted above); `Java.toBool` follows it. To see that HotSpot does too, a scratch program (`BoolRet.java`, ASM 9.7 from Gradle's `lib/`, outside the repository) assembles a class with `static boolean f(int x) { ILOAD 0; IRETURN }` and `static int g(int x) { ILOAD 0; INVOKESTATIC f(I)Z; IRETURN }`. `g` returns the raw int its invoker received from `f`; `f` is also called by reflection. The frames are computed by `ClassWriter.COMPUTE_FRAMES`, and the class loads and verifies.

```
x=0 f=false g=0      x=1 f=true g=1       x=2 f=false g=0      x=3 f=true g=1
x=-1 f=true g=1      x=-2 f=false g=0     x=256 f=false g=0    x=MIN f=false g=0    x=MAX f=true g=1
```

The same output with the default JVM, with `-Xint`, and (after 2,000,000 calls through a `MethodHandle`, so that the JIT has compiled both) with `-XX:-TieredCompilation`: `g` is the low bit in every mode. It is what `Java.toBool` gives for each of these `x` (`Runtime.lean` has 2, 3, −1, −2, 256, `MIN` and `MAX` as guards). M1-T5b's ground truth for `toBool` is the same construction, over more values.

## Times

Cold builds in the agent image: `lake build AchatesExec` 1.3 s, `lake build AchatesProof` 2.5 s (all proof modules, the 20,800-row grid included). Warm: under a second.
