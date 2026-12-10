# M5-T2b: the pinned JDK rows

Builder-trusted, 2026-10-09; base `f744d511`, after the M5-T2a text.

## Readings

Read IR 7.2, ownership 5.2, naming's “JDK models (M5)”, and the committed
`docs/jdk-model-closure.txt` (`achates-jdk-closure/2`, 29 admitted roots).
The six range fills remain blocked and receive no definitions here.

API texts inspected:

- [System.arraycopy, Java 21](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/System.html#arraycopy(java.lang.Object,int,java.lang.Object,int,int)):
  a same-array copy acts on a saved source slice. Null throws before the
  primitive-type and bounds tests. The model's one type parameter and E2
  restrict callers to equal primitive types; it has no object-array behavior.
- [Arrays, Java 21](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/util/Arrays.html):
  whole-array fill writes all cells; primitive copyOf truncates or pads with
  element zero and returns a new array. The API does not order concurrent
  null/negative failures, so the pinned class files decide that order.
- [Integer, Java 21](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/Integer.html)
  and [Long, Java 21](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/Long.html):
  leading/trailing zeros at zero are the bit width; population counts inspect
  the two's-complement bits. Rotation distances ignore all but five/six low bits,
  including negative distances. Long's distance and all count returns are int.

`javap -c java.util.Arrays`, `java.lang.Math`, and `java.lang.Long` of the pinned
Temurin 21.0.12.1+1 were inspected (scratch outputs `/tmp/M5-T2b-*.javap`).
Each primitive copyOf reads arraylength at bytecode offset 2 before comparing
lengths, cloning, or allocating. Therefore null takes precedence over a negative
requested length. Equal length takes the clone branch: freshness holds there too.
Each whole-array fill reads arraylength before entering its loop. Math.abs
branches on signed negativity and uses ineg/lneg; MIN stays MIN. Long.rotateLeft
uses lshl, negation of the int distance, lushr, and lor; rotateRight reverses them.

The earlier native outcomes and E3 proof are the approved IR 7.2 text, not a new
native or promise claim. Out-of-memory belongs to no_oom as before.

## Implementation

The five class modules expose exactly the 29 names/signatures in naming's table.
System.arraycopy saves `(source.drop srcPos).take length`, then constructs the
destination's unchanged prefix, saved cells and unchanged suffix. The destination
length proof uses both complete ranges. No identity test or sequential writes
are needed, so overlapping equal-path copies work in both directions.

The positions and count are decoded unsigned and tested against lengths bounded
by 2147483647, before natural subtraction. `AchatesProof.Jdk.bulkRange_iff` proves
that each range test equals signed nonnegativity and the mathematical remaining
length test. Negative values cannot fit; zero count still checks each position;
no 32-bit sum is computed. `copyLength_iff` proves copyOf's bound test rejects
exactly negative int lengths. CopyOf constructs a prefix and zero padding without
clamping. Additional theorems prove exact output lengths for copyOf and arraycopy.

`AchatesProof.Jdk` runs the public compiled models on the worked edge values:
signed MIN/MAX selection, zero/all-one/alternating bit counts, every single-bit
position, wrapped/negative rotation distances, both overlap directions, zero
copies at boundaries, negative/huge positions and counts, null precedence, and
all six primitive fill/copy/arraycopy specializations. M5-T3 owns the common
conformance runner and its interpreted/compiled JVM comparison. M5-F1a/F1b/F1c
own the independent cases and fixtures; none is rewritten here.
