/-!
# `JExn`: Java exceptions (PLAN D11)

An exception is the class name and its superclass chain, and nothing else: no
message, no cause, no stack trace (the same-behavior rules compare exception
classes only, `docs/value-format.md` section 7). Class names are the JVM binary
names with dots (`java.lang.ArithmeticException`), which is also how the value
format spells them.

The chain lists every superclass, nearest first, ending in `java.lang.Object`.
It is what a handler's class test will read (handlers come with a later
milestone); M1 only throws `ArithmeticException` and compares `cls`.

The twelve predefined classes of D11 are constants of this namespace, named by
the class's simple name with its first letter in lower case
(`java.lang.ArithmeticException` is `JExn.arithmeticException`). Each chain is
built from its parent's, so a chain cannot disagree with the hierarchy above it.
The chains agree with the JDK's `Class.getSuperclass()` (`docs/notes/runtime-check.md`).

**Constructors and application classes (M4-T1e; D11, `docs/ir-spec.md` L35).** There is no constructor
of an exception in the runtime. `new E()` and `new E(String)` of a predefined class are the constant of
the class, and the message is dropped *before* the runtime: the lifter writes no node for the
constructor and none for its argument, and the statement `throw` names the class and nothing else, so no
Lean term carries a message. An *application* exception class (an analysed throwable class whose
constructors are trivial, `docs/ir-spec.md` 2.6) is `JExn.sub` of its direct superclass's value, written
by the emitter from the `super` members of the class records down to a predefined constant. So every
exception that a model throws is one of the twelve or a chain of `sub` over one of them, and none has
`java.lang.Error` in its chain: no class with `Error` among its superclasses reaches a predefined
constant (`docs/promise/assumptions.md` section 5; `AchatesProof/Exn.lean` states it for the twelve and
for `sub`).
-/

/-- A Java exception: the class and its superclasses, nearest first. -/
structure JExn where
  cls : String
  supers : List String
  deriving Repr, DecidableEq

namespace JExn

/-- The class `cls` whose direct superclass is `parent`: the chain is the parent's, with the parent
first. It builds each of the twelve predefined classes below, and the emitter writes it for an
application exception class (the value of its superclass, then its own name). -/
def sub (cls : String) (parent : JExn) : JExn :=
  ⟨cls, parent.cls :: parent.supers⟩

/-- `java.lang.Throwable`, whose only superclass is `Object`. -/
def throwable : JExn := ⟨"java.lang.Throwable", ["java.lang.Object"]⟩

/-- `java.lang.Exception`. -/
def exception : JExn := sub "java.lang.Exception" throwable

/-- `java.lang.RuntimeException`. -/
def runtimeException : JExn := sub "java.lang.RuntimeException" exception

/-- `java.lang.NullPointerException`. -/
def nullPointerException : JExn := sub "java.lang.NullPointerException" runtimeException

/-- `java.lang.ArithmeticException`: the exception of `idiv`, `irem`, `ldiv` and `lrem`
by zero. -/
def arithmeticException : JExn := sub "java.lang.ArithmeticException" runtimeException

/-- `java.lang.IndexOutOfBoundsException`. -/
def indexOutOfBoundsException : JExn := sub "java.lang.IndexOutOfBoundsException" runtimeException

/-- `java.lang.ArrayIndexOutOfBoundsException`, a subclass of `IndexOutOfBoundsException`. -/
def arrayIndexOutOfBoundsException : JExn :=
  sub "java.lang.ArrayIndexOutOfBoundsException" indexOutOfBoundsException

/-- `java.lang.NegativeArraySizeException`. -/
def negativeArraySizeException : JExn := sub "java.lang.NegativeArraySizeException" runtimeException

/-- `java.lang.ArrayStoreException`. -/
def arrayStoreException : JExn := sub "java.lang.ArrayStoreException" runtimeException

/-- `java.lang.IllegalArgumentException`. -/
def illegalArgumentException : JExn := sub "java.lang.IllegalArgumentException" runtimeException

/-- `java.lang.IllegalStateException`. -/
def illegalStateException : JExn := sub "java.lang.IllegalStateException" runtimeException

/-- `java.lang.UnsupportedOperationException`. -/
def unsupportedOperationException : JExn :=
  sub "java.lang.UnsupportedOperationException" runtimeException

end JExn
