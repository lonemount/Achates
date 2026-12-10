# Lean-core `BitVec` for the JVM's int and long (M0-T4, D1)

What was inspected, what matched the JVMS as it is, what needs a wrapper, and what to avoid. Evidence and the decision are in `docs/decisions.md` (D1); the spike is `lean/Spikes/D1.lean`. Checked 2026-09-30 on Lean v4.34.1 (D0), reading the toolchain's sources in `/cache/elan/toolchains/leanprover--lean4---v4.34.1/src/lean/Init/Data/BitVec/` (`Basic.lean`, `Lemmas.lean`, `Bitblast.lean`) and the JVMS SE 21 §6.5 pages (`docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html`, anchors `jvms-6.5.<mnemonic>`).

## What the JVMS says (§6.5), for the instructions of the spike

| Instruction | Rule |
|---|---|
| `iadd`, `ladd` | the 32 (64) low-order bits of the mathematical sum; overflow wraps; never throws |
| `ishl`, `ishr`, `iushr` | shift `value1` by `s` = the **low 5 bits** of `value2` (0..31); `ishr` sign-extends, `iushr` zero-extends |
| `lshl`, `lshr`, `lushr` | `value1` is a long, `value2` is an **int**; `s` = the **low 6 bits** of `value2` (0..63) |
| `i2b`, `i2s` | truncate to byte (short), then **sign-extend** to int |
| `i2c` | truncate to char, then **zero-extend** to int |
| `l2i` | the low-order 32 bits of the long |
| `idiv`, `ldiv` | rounds toward 0; the one overflow case is `MIN / -1`, whose result is `MIN` with no exception; a zero divisor throws `ArithmeticException` |
| `irem`, `lrem` | (JVMS §6.5 irem/lrem) `value1 - (value1 / value2) * value2`, so the result has the sign of the dividend; `MIN % -1 = 0`; a zero divisor throws |
| `lcmp` | 1, 0 or -1 for `value1 > value2`, `==`, `<` (signed) |

## Core `BitVec` functions against those rules (v4.34.1)

"As is" means the core function gives the JVMS result for every argument the JVM can produce; the 15,634-row grid, the hand-written values and the core lemmas cited below are the evidence.

| Java operation | Core function | Verdict |
|---|---|---|
| `+`, `-`, `*`, unary `-` | `BitVec.add/sub/mul/neg` (`+ - *`, `-x`) | **as is** (modular) |
| `&`, `\|`, `^`, `~` | `&&&`, `\|\|\|`, `^^^`, `~~~` | as is by definition; not in the grid (M1 conformance covers them) |
| `/` on int/long | `BitVec.sdiv` | **as is for a nonzero divisor**: it truncates toward zero and gives `MIN / -1 = MIN` (`BitVec.toInt_sdiv : (a.sdiv b).toInt = (a.toInt.tdiv b.toInt).bmod (2^w)`; `BitVec.intMin_sdiv_neg_one`). **Wrapper needed for a zero divisor**: the core convention is `x.sdiv 0 = 0`, so the wrapper tests for zero and returns the error first |
| `%` on int/long | `BitVec.srem` | **as is for a nonzero divisor** (`BitVec.toInt_srem : (x.srem y).toInt = x.toInt.tmod y.toInt`; sign of the dividend; `MIN % -1 = 0`). **Wrapper needed for zero**: the core gives `x.srem 0 = x` |
| `<<` | `<<<` with a `BitVec` count (`x <<< y.toNat`) | **wrapper: mask the count first** (`s &&& 31#32` or `s &&& 63#32`). Unmasked, a count of `w` or more gives 0 (Java: the count wraps), and a huge count allocates a huge number: `1#32 <<< 0x7fffffff#32` builds a 2^31-bit `Nat` (a 256 MB number; measured about 1.1 s for that one shift) |
| `>>` (arithmetic) | `BitVec.sshiftRight'` (BitVec count) or `BitVec.sshiftRight` (Nat count) | **wrapper: mask the count.** There is **no operator** for it |
| `>>>` (logical) | `>>>` on `BitVec` is `ushiftRight`, the *logical* shift | **wrapper: mask the count.** Note the operator `>>>` is Java's `>>>`, and Java's `>>` has no Lean operator |
| `(byte)`, `(short)` | `(x.setWidth 8).signExtend 32` | composition of two core functions, each as is |
| `(char)` | `(x.setWidth 16).setWidth 32` | composition; `setWidth` to a wider type zero-extends |
| `(int)` of a long, `(long)` of an int | `x.setWidth 32` (truncate), `x.signExtend 64` | as is (`signExtend v x = .ofInt v x.toInt`, so it also truncates when `v < w`; `setWidth` is the direct spelling of a truncation) |
| `lcmp` | `BitVec.slt`, `=` | composition; `slt x y := x.toInt < y.toInt` is signed |

**Core operators that must never be used for a Java operation** (each looks right and is wrong):
- `/`, `%` on `BitVec`: unsigned (`udiv`, `umod`); `x / 0 = 0`.
- `<`, `≤` on `BitVec`: unsigned (`ult`, `ule`). Java's comparisons are `slt`/`sle`.
- `BitVec.smod`: the *floor* modulus (sign of the divisor), not Java's `%`.
- `BitVec.smtSDiv`: division by zero returns all ones.
- `Int` `/` and `%` when a statement is written through `toInt`: they are `Int.ediv`/`Int.emod` (`(-7 : Int) / 2 = -4`), not truncating. The truncating ones are `Int.tdiv`/`Int.tmod` (`Int.tdiv (-7) 2 = -3`).
- `BitVec.sdivOverflow` is defined with `Int` `/`; do not use it to decide the `MIN / -1` case.

Other facts checked:
- `BitVec.ofInt n i` (note the argument order) wraps `i` into `n` bits; `BitVec.toInt` is the signed reading, `toNat` the unsigned one; `#eval` prints a `BitVec` as `0x…#n`, so use `toInt` to print what a Java program prints.
- `(1#32 <<< 32#32) = 0`, `(-8#32).sshiftRight' 40#32 = -1`: the core shifts are not modular in the count.
- `BitVec.sdiv`, `srem`, `sshiftRight` and `signExtend` are defined through `Int` (`toInt`, `ofInt`), `udiv`/`umod` through `Nat`.

## `bv_decide`

- `import Std.Tactic.BVDecide` is enough (D0). Six of the fourteen theorems in `D1.lean` use it (five reach the SAT solver; `idiv_neg_one` is closed by the normalisation); the whole file, with the 15,634-row grid, elaborates in about 1.5 s.
- Native axiom name in v4.34.1: `<theorem>._native.bv_decide.ax_<n>_<m>` (here `ax_1_5`). D0 wrote `ax_<n>`; the axiom audit (M8) should match `._native.bv_decide.ax_[0-9]+_[0-9]+`.
- A goal that the simp normalisation closes before the SAT solver (here `idiv_neg_one`) lists only `propext`, `Classical.choice`, `Quot.sound`.
- The definitions themselves depend at most on `propext` and `Quot.sound` (`#print axioms` on `iadd`, `ishr`, `lushr`, `i2b`, `idiv`, `irem`, `lcmp`). These are core axioms, so `AchatesExec` keeps a clean audit; the M8 audit allows exactly `propext`, `Classical.choice`, `Quot.sound` there.
- Supported in goals: `+ - *`, shifts by a `BitVec` amount (`<<<`, `>>>`, `sshiftRight'`), `setWidth`, `signExtend`, `msb`, `sdiv`/`srem` (including a variable divisor), comparisons.
- Limits found (10 s solver timeout, the default):
  - the multiplicative relation `a = a.sdiv b * b + a.srem b` under `b ≠ 0` (the identity JVMS §6.5 `irem` states): proved at 8 bits, **times out at 16 bits**. A proof at width 32 or 64 cannot go through the solver. It follows for every width from `BitVec.toInt_sdiv`, `BitVec.toInt_srem`, `Int.mul_tdiv_add_tmod`, `Int.bmod_mul_bmod`, `Int.bmod_add_bmod` and `BitVec.toInt_bmod_cancel`: `sdiv_mul_add_srem` in `D1.lean` (eight lines, no solver; its axioms are `propext`, `Classical.choice`, `Quot.sound`);
  - `a.srem b = a - a.sdiv b * b` at 32 bits: timeout;
  - multiplication commutativity at 32 bits: timeout (D0).
  - `a.sdiv 2#32 = (a + (a >>> 31)).sshiftRight 1` at 32 bits: proved (division by a constant is fine).

## The JDK oracle

The Java program below was run outside the repository with the pinned JDK (`java -version`: OpenJDK Runtime Environment Temurin-21.0.12.1+1). It prints one line per (operation, operands) and one `# checksum` line per operation. `javap -c` on its class shows every instruction of the spike (`iadd`, `isub`, `imul`, `idiv`, `irem`, `ishl`, `ishr`, `iushr`, `ineg`, `i2l`, `i2b`, `i2s`, `i2c`, `ladd`, `lsub`, `lmul`, `ldiv`, `lrem`, `lshl`, `lshr`, `lushr`, `lneg`, `l2i`) in the lambda bodies. The operand arrays are read at run time, so `javac` does not fold them. `lcmp` is checked through `Long.compare`, whose result is the same -1, 0, 1.

Reproduce:

```
d=$(mktemp -d) && cd "$d" && cat > D1Oracle.java   # paste the program below
java D1Oracle.java > jdk.txt && java -Xint D1Oracle.java > jdk-int.txt && cmp jdk.txt jdk-int.txt
sha256sum jdk.txt          # 3ed94bdd282697d766c056ac0db76903993406c542447ba5e22171cc6ffc9d99, 15658 lines
cd <repo>/lean && lake env lean --run Spikes/D1.lean 2>&1 | grep -v 'depends on axioms\|does not depend' > lean.txt
cmp lean.txt "$d/jdk.txt"                            # no output: identical
```

`lake env lean --run` interprets the file. The native-code path was checked too, because the generated models run compiled: a scratch Lake package (`lean_exe` with `root = "D1"`, a copy of `D1.lean`) built with `lake build`, and its output has the same sha256.

The operand lists in the program must equal `INTS`, `LONGS` and `SHIFTS` in `D1.lean`; a drift makes the checksums differ.

**`ArithmeticException` must be out of band.** The first version of the spike (and of both scratch Java programs) marked the exception with the word `1L << 40` inside the result word. That is a value the operations produce: `lmul 4294967297 1099511627776` is `(2^32 + 1) · 2^40 = 2^72 + 2^40 ≡ 2^40 (mod 2^64)`, and so are some `ladd`s and `lshl`s. A row with that result printed as `ArithmeticException`, and the checksum folded the result and the throw the same way. Nothing in the 15,634-row grid hits the word, so the recorded comparison was right, but the encoding would have carried into M1's conformance oracle (found by the reviewer, `tests/fixtures/review/M0-T4/OracleWord.lean`). Now a row's outcome is `Option Word` in Lean and a `boolean` beside the `long` in Java, the printed line comes from that, and the checksum folds a tag word first (`0` for a result, then the word; `1` for the exception, alone), which is prefix-free. Rule for M1: any oracle or trace format carries "threw" as its own field (or its own line shape), never as a value of the result type.

```java
import java.util.*;

/**
 * Scratch oracle for the Achates D1 spike (M0-T4). Runs on the pinned JDK, outside the repository.
 * Prints one line per (operation, operands): "op a b result", where result is the decimal value or
 * "ArithmeticException". Unary operations print "_" for b. After the rows it prints one
 * "# checksum op 0x<hex>" line per operation: FNV-1a-style fold over the outcomes in row order,
 * from h = 0xcbf29ce484222325, one step h = (h ^ x) * 0x100000001b3 per word x. The exception is
 * out of band: a result r (an int result sign-extended to a long) folds the tag 0 and then r;
 * ArithmeticException folds the tag 1 alone. No long stands for the exception, because every
 * long is a result some operation can produce (lmul(4294967297L, 1099511627776L) == 1L << 40).
 * The operand lists must equal the lists in lean/Spikes/D1.lean.
 */
public class D1Oracle {
    static final int[] INTS = {
        0, 1, -1, 2, -2, 3, -3, 7, -7, 10, -10, 31, 32, 33, 127, 128, -128, -129, 255, 256,
        32767, 32768, -32768, -32769, 65535, 65536, 2147483647, 2147483646, -2147483648, -2147483647,
        1431655765, -1431655766, 305419896, -559038737
    };
    static final long[] LONGS = {
        0L, 1L, -1L, 2L, -2L, 3L, -3L, 7L, -7L, 10L, -10L, 127L, -128L, 255L, 65535L,
        2147483647L, 2147483648L, -2147483648L, -2147483649L, 4294967295L, 4294967296L, -4294967296L,
        9223372036854775807L, 9223372036854775806L, -9223372036854775808L, -9223372036854775807L,
        6148914691236517205L, -6148914691236517206L, 1311768467463790320L, -2401053088876216593L
    };
    static final int[] SHIFTS = {
        0, 1, 2, 5, 31, 32, 33, 63, 64, 65, -1, -2, -31, -32, -33, -64,
        -2147483648, 2147483647, 127, 128, 255, 256
    };
    static final long P = 0x100000001b3L;

    interface II { long f(int a, int b); }
    interface LL { long f(long a, long b); }
    interface LI { long f(long a, int b); }
    interface I1 { long f(int a); }
    interface L1 { long f(long a); }

    static String name;
    static long h;
    static StringBuilder out = new StringBuilder();

    static void begin(String n) { name = n; h = 0xcbf29ce484222325L; }
    static void row(String a, String b, boolean exc, long r) {
        out.append(name).append(' ').append(a).append(' ').append(b).append(' ')
           .append(exc ? "ArithmeticException" : Long.toString(r)).append('\n');
        if (exc) {
            h = (h ^ 1) * P;
        } else {
            h = (h ^ 0) * P;
            h = (h ^ r) * P;
        }
    }
    static void row(String a, String b, long r) { row(a, b, false, r); }
    static void end() {
        out.append("# checksum ").append(name).append(" 0x").append(String.format("%016x", h)).append('\n');
    }

    static void ii(String n, II f) {
        begin(n);
        for (int a : INTS) for (int b : INTS) {
            long r = 0;
            boolean exc = false;
            try { r = f.f(a, b); } catch (ArithmeticException e) { exc = true; }
            row("" + a, "" + b, exc, r);
        }
        end();
    }
    static void is(String n, II f) {
        begin(n);
        for (int a : INTS) for (int b : SHIFTS) row("" + a, "" + b, f.f(a, b));
        end();
    }
    static void ll(String n, LL f) {
        begin(n);
        for (long a : LONGS) for (long b : LONGS) {
            long r = 0;
            boolean exc = false;
            try { r = f.f(a, b); } catch (ArithmeticException e) { exc = true; }
            row("" + a, "" + b, exc, r);
        }
        end();
    }
    static void ls(String n, LI f) {
        begin(n);
        for (long a : LONGS) for (int b : SHIFTS) row("" + a, "" + b, f.f(a, b));
        end();
    }
    static void i1(String n, I1 f) {
        begin(n);
        for (int a : INTS) row("" + a, "_", f.f(a));
        end();
    }
    static void l1(String n, L1 f) {
        begin(n);
        for (long a : LONGS) row("" + a, "_", f.f(a));
        end();
    }

    public static void main(String[] args) {
        // The arrays are read at run time (not compile-time constants), so javac cannot fold the
        // operations and the JVM executes the bytecode instruction for each.
        ii("iadd", (a, b) -> a + b);
        ii("isub", (a, b) -> a - b);
        ii("imul", (a, b) -> a * b);
        ii("idiv", (a, b) -> a / b);
        ii("irem", (a, b) -> a % b);
        is("ishl", (a, b) -> a << b);
        is("ishr", (a, b) -> a >> b);
        is("iushr", (a, b) -> a >>> b);
        i1("ineg", a -> -a);
        i1("i2l", a -> (long) a);
        i1("i2b", a -> (byte) a);
        i1("i2s", a -> (short) a);
        i1("i2c", a -> (char) a);
        ll("ladd", (a, b) -> a + b);
        ll("lsub", (a, b) -> a - b);
        ll("lmul", (a, b) -> a * b);
        ll("ldiv", (a, b) -> a / b);
        ll("lrem", (a, b) -> a % b);
        ls("lshl", (a, b) -> a << b);
        ls("lshr", (a, b) -> a >> b);
        ls("lushr", (a, b) -> a >>> b);
        l1("lneg", a -> -a);
        l1("l2i", a -> (int) a);
        ll("lcmp", (a, b) -> Long.compare(a, b));
        System.out.print(out);
    }
}
```

## Random differential (scratch, outside the repository)

The grids are finite and chosen by the author, so a second check draws operands from a seeded stream that neither side chose by hand: 1,000,000 operand pairs per operation, 24 operations, 24 million evaluations. The stream is SplitMix64 (seed 42, restarted for each operation); each value is small (−16..16) with probability 1/8, one of `0, 1, −1, MIN, MAX, MIN+1, MAX−1` with probability 1/8, and uniform over the type otherwise; shift counts are uniform ints. Each side folds its results into the per-operation checksum of `D1Oracle`.

- The JDK side is `D1Random.java` below (`java D1Random.java 1000000`, under 1 s; with `-Xint` at N = 20,000 it prints the same as the JIT).
- The Lean side is a scratch Lake package: `D1lib.lean` is `D1.lean` without the last line (`def main …`), `Rand.lean` below imports it and calls the definitions of section 1 (`lean_lib` `D1lib`, `lean_exe` `d1rand` with `root = "Rand"`; built natively, about 56 s for 24 million rows, which is the `BitVec` speed noted below).
- Result: the outputs are byte-identical at N = 20,000 and at N = 1,000,000 (sha256 `115a3d0293cb262a9ab91f2b888ffe857aadbbba0430e6d5df95a5a04f7bceef`).

`D1Random.java`:

```java
/**
 * Scratch random differential for the Achates D1 spike (M0-T4), on the pinned JDK, outside the repository.
 * For each operation: N operand pairs from a seeded SplitMix64 stream (restarted per operation), folded
 * into an FNV-1a-style checksum as in D1Oracle: one step h = (h ^ x) * 0x100000001b3 per word; a result r
 * folds the tag 0 and then r, ArithmeticException folds the tag 1 alone (out of band, no long stands for it).
 * Operand mix per value: 1/8 small (-16..16), 1/8 a boundary value, 3/4 uniform over the whole type.
 * Prints "# checksum <op> 0x<hex>" per operation.
 */
public class D1Random {
    static long state;
    static long next() {
        long z = (state += 0x9e3779b97f4a7c15L);
        z = (z ^ (z >>> 30)) * 0xbf58476d1ce4e5b9L;
        z = (z ^ (z >>> 27)) * 0x94d049bb133111ebL;
        return z ^ (z >>> 31);
    }
    static final int[] B32 = {0, 1, -1, Integer.MIN_VALUE, Integer.MAX_VALUE, Integer.MIN_VALUE + 1, Integer.MAX_VALUE - 1};
    static final long[] B64 = {0, 1, -1, Long.MIN_VALUE, Long.MAX_VALUE, Long.MIN_VALUE + 1, Long.MAX_VALUE - 1};
    static int gen32() {
        long k = next() & 7;
        if (k == 0) return (int) Long.remainderUnsigned(next(), 33) - 16;
        if (k == 1) return B32[(int) Long.remainderUnsigned(next(), 7)];
        return (int) next();
    }
    static long gen64() {
        long k = next() & 7;
        if (k == 0) return Long.remainderUnsigned(next(), 33) - 16;
        if (k == 1) return B64[(int) Long.remainderUnsigned(next(), 7)];
        return next();
    }
    interface II { long f(int a, int b); }
    interface LL { long f(long a, long b); }
    interface LI { long f(long a, int b); }
    interface I1 { long f(int a); }
    interface L1 { long f(long a); }
    static long N;
    static void out(String name, long h) { System.out.println("# checksum " + name + " 0x" + String.format("%016x", h)); }
    static final long P = 0x100000001b3L;
    static long fold(long h, boolean exc, long r) { return exc ? (h ^ 1) * P : (((h ^ 0) * P) ^ r) * P; }
    static long fold(long h, long r) { return fold(h, false, r); }
    static final long H0 = 0xcbf29ce484222325L;
    static void ii(String n, II f) { state = 42; long h = H0; for (long i = 0; i < N; i++) { int a = gen32(), b = gen32(); long r = 0; boolean exc = false; try { r = f.f(a, b); } catch (ArithmeticException e) { exc = true; } h = fold(h, exc, r); } out(n, h); }
    static void is(String n, II f) { state = 42; long h = H0; for (long i = 0; i < N; i++) { int a = gen32(), b = gen32(); h = fold(h, f.f(a, b)); } out(n, h); }
    static void ll(String n, LL f) { state = 42; long h = H0; for (long i = 0; i < N; i++) { long a = gen64(), b = gen64(); long r = 0; boolean exc = false; try { r = f.f(a, b); } catch (ArithmeticException e) { exc = true; } h = fold(h, exc, r); } out(n, h); }
    static void ls(String n, LI f) { state = 42; long h = H0; for (long i = 0; i < N; i++) { long a = gen64(); int b = gen32(); h = fold(h, f.f(a, b)); } out(n, h); }
    static void i1(String n, I1 f) { state = 42; long h = H0; for (long i = 0; i < N; i++) h = fold(h, f.f(gen32())); out(n, h); }
    static void l1(String n, L1 f) { state = 42; long h = H0; for (long i = 0; i < N; i++) h = fold(h, f.f(gen64())); out(n, h); }
    public static void main(String[] args) {
        N = Long.parseLong(args[0]);
        ii("iadd", (a, b) -> a + b); ii("isub", (a, b) -> a - b); ii("imul", (a, b) -> a * b);
        ii("idiv", (a, b) -> a / b); ii("irem", (a, b) -> a % b);
        is("ishl", (a, b) -> a << b); is("ishr", (a, b) -> a >> b); is("iushr", (a, b) -> a >>> b);
        i1("ineg", a -> -a); i1("i2l", a -> (long) a); i1("i2b", a -> (byte) a); i1("i2s", a -> (short) a); i1("i2c", a -> (char) a);
        ll("ladd", (a, b) -> a + b); ll("lsub", (a, b) -> a - b); ll("lmul", (a, b) -> a * b);
        ll("ldiv", (a, b) -> a / b); ll("lrem", (a, b) -> a % b);
        ls("lshl", (a, b) -> a << b); ls("lshr", (a, b) -> a >> b); ls("lushr", (a, b) -> a >>> b);
        l1("lneg", a -> -a); l1("l2i", a -> (int) a); ll("lcmp", (a, b) -> Long.compare(a, b));
    }
}
```

`Rand.lean`:

```lean
import D1lib
open D1
-- Scratch (outside the repository): random differential of the D1 definitions against the JDK,
-- same SplitMix64 stream, operand mix and checksum as D1Random.java.

def next (s : UInt64) : UInt64 × UInt64 :=
  let s := s + 0x9e3779b97f4a7c15
  let z := (s ^^^ (s >>> 30)) * 0xbf58476d1ce4e5b9
  let z := (z ^^^ (z >>> 27)) * 0x94d049bb133111eb
  (s, z ^^^ (z >>> 31))

def B32 : Array Int := #[0, 1, -1, -2147483648, 2147483647, -2147483647, 2147483646]
def B64 : Array Int := #[0, 1, -1, -9223372036854775808, 9223372036854775807, -9223372036854775807, 9223372036854775806]

def gen32 (s : UInt64) : UInt64 × JInt :=
  let (s, r) := next s
  let k := r &&& 7
  if k == 0 then
    let (s, r2) := next s
    (s, i32 (Int.ofNat (r2 % 33).toNat - 16))
  else if k == 1 then
    let (s, r2) := next s
    (s, i32 B32[(r2 % 7).toNat]!)
  else
    let (s, r2) := next s
    (s, BitVec.ofNat 32 r2.toNat)

def gen64 (s : UInt64) : UInt64 × JLong :=
  let (s, r) := next s
  let k := r &&& 7
  if k == 0 then
    let (s, r2) := next s
    (s, i64 (Int.ofNat (r2 % 33).toNat - 16))
  else if k == 1 then
    let (s, r2) := next s
    (s, i64 B64[(r2 % 7).toNat]!)
  else
    let (s, r2) := next s
    (s, BitVec.ofNat 64 r2.toNat)

def H0 : Word := 0xcbf29ce484222325#64

def runII {w : Nat} (n : Nat) (f : JInt → JInt → Res (BitVec w)) : Word := Id.run do
  let mut s : UInt64 := 42
  let mut h := H0
  for _ in [0:n] do
    let (s1, a) := gen32 s
    let (s2, b) := gen32 s1
    s := s2
    h := foldOutcome h (f a b).word
  return h

def runLL {w : Nat} (n : Nat) (f : JLong → JLong → Res (BitVec w)) : Word := Id.run do
  let mut s : UInt64 := 42
  let mut h := H0
  for _ in [0:n] do
    let (s1, a) := gen64 s
    let (s2, b) := gen64 s1
    s := s2
    h := foldOutcome h (f a b).word
  return h

def runLI (n : Nat) (f : JLong → JInt → JLong) : Word := Id.run do
  let mut s : UInt64 := 42
  let mut h := H0
  for _ in [0:n] do
    let (s1, a) := gen64 s
    let (s2, b) := gen32 s1
    s := s2
    h := foldOutcome h (Res.ok (f a b)).word
  return h

def runI1 {w : Nat} (n : Nat) (f : JInt → BitVec w) : Word := Id.run do
  let mut s : UInt64 := 42
  let mut h := H0
  for _ in [0:n] do
    let (s1, a) := gen32 s
    s := s1
    h := foldOutcome h (Res.ok (f a)).word
  return h

def runL1 {w : Nat} (n : Nat) (f : JLong → BitVec w) : Word := Id.run do
  let mut s : UInt64 := 42
  let mut h := H0
  for _ in [0:n] do
    let (s1, a) := gen64 s
    s := s1
    h := foldOutcome h (Res.ok (f a)).word
  return h

def hex16' (w : Word) : String :=
  let s := String.ofList (Nat.toDigits 16 w.toNat)
  "".pushn '0' (16 - s.length) ++ s

def main (args : List String) : IO Unit := do
  let n := args.head!.toNat!
  let out (name : String) (h : Word) : IO Unit := IO.println s!"# checksum {name} 0x{hex16' h}"
  out "iadd" (runII n fun a b => .ok (iadd a b))
  out "isub" (runII n fun a b => .ok (isub a b))
  out "imul" (runII n fun a b => .ok (imul a b))
  out "idiv" (runII n idiv)
  out "irem" (runII n irem)
  out "ishl" (runII n fun a b => .ok (ishl a b))
  out "ishr" (runII n fun a b => .ok (ishr a b))
  out "iushr" (runII n fun a b => .ok (iushr a b))
  out "ineg" (runI1 n ineg)
  out "i2l" (runI1 n i2l)
  out "i2b" (runI1 n i2b)
  out "i2s" (runI1 n i2s)
  out "i2c" (runI1 n i2c)
  out "ladd" (runLL n fun a b => .ok (ladd a b))
  out "lsub" (runLL n fun a b => .ok (lsub a b))
  out "lmul" (runLL n fun a b => .ok (lmul a b))
  out "ldiv" (runLL n ldiv)
  out "lrem" (runLL n lrem)
  out "lshl" (runLI n lshl)
  out "lshr" (runLI n lshr)
  out "lushr" (runLI n lushr)
  out "lneg" (runL1 n lneg)
  out "l2i" (runL1 n l2i)
  out "lcmp" (runLL n fun a b => .ok (lcmp a b))
```

## Mutation check of the spike's own guards

Each of these one-line changes to a definition in a scratch copy of `D1.lean` (proofs removed, since some become false) was **killed**, both with the hand-written values in section 2 (1 to 8 failing `#guard`s each; `idiv` throwing on `MIN / -1` is caught by one) and, on its own, by the per-operation checksums of section 3 (exactly the failing operation's name in `mismatching`). Rerun after the out-of-band change of the exception encoding: same 15 mutants, same result: `ishl` mask 63 instead of 31; `lshr` mask 31 instead of 63; `iushr` mask 63; `lushr` with the arithmetic shift; `ishr` with the logical shift; `i2b` zero-extending; `i2c` sign-extending; `l2i` keeping 16 bits; `idiv` with the core `/`; `idiv` with no zero check (the core `x.sdiv 0 = 0`); `idiv` throwing on `MIN / -1`; `irem` with `smod`; `lrem` with the core `%`; `lcmp` with `ult`; `ladd` saturating. (A sixteenth mutant, `ishl` with no mask at all, was dropped from the run: the grid has counts of 2^31 - 1 and -2^31, for which the core shift builds a number of 2^31 bits or more, and the file was still running after 20 s and had reached over 2 GB when it was stopped; with the proofs present it ran six minutes.) The script is not kept in the repository.

## Compiled speed of `BitVec` (measured, scratch code outside the repository)

Question: does the D1 representation make the compiled models too slow (PLAN §15, "extracted models execute too slowly"; D4 has the same worry for arrays)? Method: a scratch Lake package (`lean_exe`, native code, Lean v4.34.1) that runs a generic loop `h := f h i` for 3,000,000 iterations per row, with the count read at run time so nothing is folded, and forces the result before reading the clock. Each row is one operation on a value that is not small (a 32-bit constant with the top bit set; for 64 bits `0x9e3779b97f4a7c15`). Two runs gave the same times to within 2%. Machine: the agent image, 4 cores. The loop alone (no operation) takes 25 ms.

| Operation (rows other than add and xor also do one `+`; shifts and division also one `&&&`/`\|\|\|`) | `BitVec 32` | `BitVec 64` |
|---|---|---|
| add | 309 ms | 938 ms |
| mul | 769 ms | 1629 ms |
| xor | 311 ms | 1229 ms |
| shl, count masked | 1080 ms | 2203 ms |
| ushr, count masked | 588 ms | 1754 ms |
| sshr (`sshiftRight'`), count masked | 2594 ms | 3955 ms |
| sdiv | 1683 ms | 3747 ms |
| srem | 2204 ms | 5090 ms |
| i2b (`setWidth 8` then `signExtend 32`) | 1727 ms | – |
| i2c (`setWidth 16` then `setWidth 32`) | 581 ms | – |

For comparison, the same loop with the fixed-width types: `UInt32` add 25 ms, `UInt64` add 45 ms. Going through them from a `BitVec` (`(UInt32.ofBitVec h + c).toBitVec`): add 25 ms and mul 25 ms at 32 bits (no cost over the loop), add 275 ms at 64 bits; sdiv through `Int32` 606 ms (against 1683 ms).

Reading:
- `BitVec` add costs about 100 ns at 32 bits and about 300 ns at 64 bits, against under 10 ns for `UInt`; the shifts, the signed shift and the `Int`-based functions (`sshiftRight`, `signExtend`, `sdiv`, `srem`) cost 0.5–1.7 µs. A method that runs a million loop iterations of ten operations would take seconds (D13's per-call timeout is 2 s).
- The cause is the representation: a `BitVec w` is a `Nat` at run time, and a `Nat` of 2^63 or more is a heap-allocated big number. Every negative `long` (`-1` is `2^64 - 1`) is one; a 32-bit value never is. Hence the large 64-bit numbers. The `Int`-based definitions add conversions.
- A fast path is feasible without changing D1: `UInt32.toBitVec_add`, `_sub`, `_mul`, `_div` and `UInt32.toBitVec_shiftLeft` (which masks the count mod the width, like Java) exist in core as `rfl` lemmas, so a `@[csimp]` replacement of `iadd` by `(UInt32.ofBitVec a + UInt32.ofBitVec b).toBitVec` needs a short proof, and the round trip is free at 32 bits (measured). At 64 bits the round trip still allocates for values of 2^63 or more (275 ms in the add row), so the win is smaller there.
- None of this blocks M1–M2 (small inputs, short loops). It belongs to M7 ("Extracted models execute too slowly") and is recorded there as measured, not as a guess. The alternative representation (`JInt := UInt32`, `JLong := Int64` with `toBitVec` lemmas for `bv_decide`) would change D1 and is not proposed.

Scratch driver (outside the repository; `Bench.lean`, `lakefile.toml` with `[[lean_exe]] name = "d1bench" root = "Bench"`, `lean-toolchain` copied from `lean/`):

```lean
@[noinline] def opLoop {α : Type} (n : Nat) (init : α) (f : α → Nat → α) : α := Id.run do
  let mut h := init
  for i in [0:n] do
    h := f h i
  return h

@[noinline] def time (label : String) (n : Nat) (f : Nat → Nat) : IO Unit := do
  let t0 ← IO.monoMsNow
  let r := f n
  IO.println s!"{label}: result {r}"   -- forces r before the clock is read again
  let t1 ← IO.monoMsNow
  IO.println s!"    {t1 - t0} ms"

def main (args : List String) : IO Unit := do
  let n := 3000000 + args.length
  let c64 : BitVec 64 := 0x9e3779b97f4a7c15#64
  time "BV64 add" n fun n => (opLoop n (1#64) (fun h _ => h + c64)).toNat
  time "BV64 sshr" n fun n => (opLoop n c64 (fun h _ => (h.sshiftRight' (h &&& 63#64)) + c64)).toNat
  time "BV64 sdiv" n fun n => (opLoop n c64 (fun h _ => h.sdiv (c64 ||| 1#64) + c64)).toNat
  let u32 : UInt32 := 0x9e3779b9
  time "BV32 add via UInt32" n fun n => (opLoop n (1#32) (fun h _ => (UInt32.ofBitVec h + u32).toBitVec)).toNat
  -- ... the other rows are the same shape
```


## Not covered by the spike (for M1 and M8)

- Bitwise `iand`, `ior`, `ixor` (and the long forms), `if_icmp<cond>` and `ifeq`-style comparisons, `iinc`, `i2l` on the boolean masks, arrays and fields: M1-T3 and its conformance cases.
- `Java.ofBool`/`Java.toBool` (D10).
- The result type: the spike's `Res` is local; `JResult` (D2) replaces it. The values of `idiv`, `ldiv`, `irem`, `lrem` on a zero divisor are the `throw ArithmeticException` outcome there.
