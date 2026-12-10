// Not a fixture. The class shapes whose kind and superclass the leaf rule reads, compiled by javac and ECJ and read by
// tools/Kinds.java: which of them a compiler writes as kind `class` with super java/lang/Object and no subclass in the
// same compilation (a leaf class, were they analysed), and which get a subclass that the source does not show as one.
package shapes;

class Leaf { int v; }                                   // a leaf class
class Ext { int v; }  final class ExtSub extends Ext { int d; }      // extended: open; ExtSub has another superclass
class Mid { int v; }  class Tail extends Mid { int t; }              // Tail is extended by nothing, but its super is Mid
abstract class Abs { int v; }
abstract class AbsNoSub { abstract int f(); }
interface Shape { int area(); }
interface WithDefault { default int d() { return 1; } }
class Impl implements WithDefault { int v; }            // a leaf class that inherits a default method
class Anon { int v; }                                   // extended by Shapes$1, an anonymous class (javac writes no ACC_FINAL for it)
class Loc { int v; }                                    // extended by Shapes$1L2, a local class
class Base2 { int v; }  abstract class AbsSub extends Base2 { }     // an abstract subclass is a subclass
enum EnumPlain { A, B }                                 // final, super java/lang/Enum
enum EnumBodies { A { int f() { return 1; } }, B { int f() { return 2; } }; abstract int f(); }   // not final; EnumBodies$1 and $2 extend it
record Rec(int a) { }                                   // final, super java/lang/Record
class Outer { class Inner { int v; } static final class SF { } static class SC { } private static class P { int p; } }   // Inner has a field this$0 of type Outer
sealed class Sealed permits SealedA { }  final class SealedA extends Sealed { }   // a sealed class is kind `class`, and a record names it
public class Shapes {
    static void mkAnon() { new Anon() { }; }
    static void mkLoc() { class L2 extends Loc { } new L2(); }
    static Runnable lam() { return () -> { }; }         // no class file: a hidden class at run time, which extends no leaf class
    static Object inner() { return new Outer().new Inner(); }
}
