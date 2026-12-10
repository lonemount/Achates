package kotlin.jvm.internal;

/**
 * A class of the unit with the name of a class of the pinned Kotlin standard library. By docs/ir-spec.md 2.6 it is an analysed
 * class ("where a class was read from decides it, never its name"; 7.1: "a class of the user's in a package called kotlin is not
 * [a platform class]"). With the fixture class path (the unit's directory before the standard library's jar,
 * achates.fixture.Compilers.classPath) the JVM runs it in place of the library's, also from inside the library's own methods:
 * kotlin.UnsignedKt.uintCompare calls Intrinsics.compare, and resolution finds this class. Probe of finding F1.
 */
public class Intrinsics {
  public static int compare(int x, int y) { return 42; }
  public static int compare(long x, long y) { return 42; }
  public static void checkNotNullParameter(Object o, String name) { }
}
