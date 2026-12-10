package q;

// Round 2's corner classes, one method of q.M for each. The comments give what the texts say of the class as an
// exact-class type (docs/ownership.md sections 3 and 3.1; docs/promise/same-behavior.md section 2).

/** A final class below Object: a plain class. */
final class Fin { int x; }
/** A record: a plain class (its superclass is java.lang.Record). */
record Rec(int x) { }
/** A class with no subclass in the analysed set: a leaf class, with closed_world. */
class Leaf { int x; }
/** A closed tree: T is a node, T1 and T2 are variants. */
abstract sealed class T permits T1, T2 { }
final class T1 extends T { final int a; T1(int a) { this.a = a; } }
final class T2 extends T { final int b; T2(int b) { this.b = b; } }

/** Sealed and not abstract: the JVM makes objects of S itself and of S1. No type. */
sealed class S permits S1 { int x; }
final class S1 extends S { int y; }
/** A sealed abstract class with a non-sealed subclass: the tree is open. Neither R, A nor B is a type. */
abstract sealed class R permits A, B { }
non-sealed class A extends R { int a; }
final class B extends R { int b; }
/** A class with a subclass in the analysed set, and that subclass. No type. */
class Base { int k; }
final class FinalD extends Base { int m; }
/** An abstract class that is no node. No type. */
abstract class Abs0 { int x; }
/** An interface. No type. */
interface I { }
