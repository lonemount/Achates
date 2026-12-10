# `null == a`: what javac writes (decision "M3-T1c-nullcmp")

Architect, 2026-10-04, branch `M3-T1c`. A probe of javac 21.0.12.1 (`/opt/java/openjdk`, the agent image), compiled with `javac -d` and read with `javap -c -p`. ECJ's form is the builder's reading in `docs/notes/lift-m3.md` section 5a (`aload; ifnonnull`); it was not probed again here.

```java
final class N {
    static int nullFirst(int[] a) { return null == a ? 1 : 0; }
    static int nullLast(int[] a) { return a == null ? 1 : 0; }
    static int knownNullLocal(int[] a) { int[] t = null; return t == a ? 1 : 0; }
    static boolean bothNull() { return null == null; }
}
```

| Method | javac's code up to the branch |
|---|---|
| `nullFirst` | `aconst_null; aload_0; if_acmpne 9` |
| `nullLast` | `aload_0; ifnonnull 8` |
| `knownNullLocal` | `aconst_null; astore_1; aload_1; aload_0; if_acmpne 11` |
| `bothNull` | `aconst_null; ifnonnull 8` |

What it shows:
- javac writes `ifnull`/`ifnonnull` only when the **right** operand is the literal `null` (`nullLast`, and `bothNull`, whose right operand is the literal). A literal on the left, and any operand that is only known to be `null` (`knownNullLocal`'s `t`), give `if_acmp<cond>`.
- Under `docs/ir-spec.md` as it stands, both `if_acmpne` methods are refused at step 1 (L16, section 7). Under the M4 rule that `plan/M4.md` carries, both would be a `nullcmp`. In `knownNullLocal` the operand `aload_1` is a null entry: the slot's type at the instruction is `null` (L22).
