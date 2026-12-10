// achates-fixture
// source: jvm-spec
// feature: NamesRegistryMain
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: main(I)I
// method: Main(I)I
// method: registry(II)I
// method: Registry(I)I
// method: registry2(I)I
// method: params(II)I
// method: main#f(I)I
// method: registry#f(II)I

package spec;

// The names the emitter writes itself, `registry` and `main` (in the module `Main`), as the names of methods, parameters and
// classes in the package `spec`. A function whose name *starts with* the component `registry` or `main` is refused as a whole,
// but `spec.NamesRegistryMain.main` starts with `spec`, so it is written. `Main`, `Registry` and `registry2` are not under them
// either (`docs/naming.md`, "Names", "Functions under functions"; "The entry and the registry"). The Java method `main(I)I`
// is no program entry point (that is `main([Ljava/lang/String;)V`). No branch, no call.
public final class NamesRegistryMain {
    static int main(int a) { return a + 1; }
    static int Main(int a) { return a + 2; }
    static int registry(int a, int b) { return a - b; }
    static int Registry(int a) { return a * 3; }
    static int registry2(int a) { return a * 5; }
    static int params(int registry, int main) { return registry - 2 * main; }
}

final class main {
    static int f(int a) { return a ^ 9; }
}

final class registry {
    static int f(int a, int b) { return a / b; }
}
