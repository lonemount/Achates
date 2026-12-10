package achates.ir;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

/**
 * The nodes of {@code achates-ir/0.1} (M1 to M5 subsets, {@code docs/ir-spec.md} sections 1, 2, 3 and 3.5). A value of
 * these types is the reading of a document that passed the validator, so every invariant of sections 10, 10a, 10b and
 * 10c holds. Reserved constructs (section 8) have no record yet: the milestone that adds one adds its record here.
 *
 * <p>The statements of a body are {@link Code}. {@link Stmt} is the part of it that M1 had (assign, check.divisor,
 * return) and stays a sealed interface of those three, so that a component that switches over {@code Stmt} (the M1
 * emitter) still compiles; {@link Lifted#body()} gives a body that has only those and fails on any other (see there).
 * The statements of M3 ({@link Store}, {@link CheckNonNull}, {@link CheckIndex}, {@link CheckNewSize},
 * {@link ReturnVoid}) are {@code Code} and not {@code Stmt}, for the same reason. {@link Throw} (M4) is a {@code Stmt}: see there.
 */
public final class Ir {
    private Ir() {}

    /** The schema string of the document (section 2.1). */
    public static final String SCHEMA = "achates-ir/0.1";

    /** The most levels an expression of a valid document has (decision "IR expression depth", rule V-SYN-4 (a)). */
    public static final int MAX_EXPR_DEPTH = 64;

    /** The most levels of statements a body or an outline has (3.5, rule V-NEST-1). */
    public static final int MAX_NESTING = 32;

    /** The most dimensions an array type has: a descriptor has at most 255 {@code [} (JVMS §4.3.3). */
    public static final int MAX_DIMENSIONS = 255;

    /** Maximum total constant array elements per declaring class (2.7, V-CST-4). */
    public static final int MAX_CONSTANT_ELEMENTS = 1024;

    /**
     * A type in a document (section 1): one of the primitive types {@link Prim}, an array type {@link ArrayType} or a
     * class type {@link ClassType}. {@code Z}, {@code B}, {@code S} and {@code C} are boundary types and element types
     * only, {@code V} the return of a method that returns nothing. The constants {@code Type.Z}, {@code Type.I}, … name
     * the primitive types; two types are equal when their descriptors are, and a primitive type is the same object
     * wherever it is read from.
     */
    public sealed interface Type permits Prim, ArrayType, ClassType {
        Type Z = Prim.Z;
        Type B = Prim.B;
        Type S = Prim.S;
        Type C = Prim.C;
        Type I = Prim.I;
        Type J = Prim.J;
        Type V = Prim.V;

        /** The descriptor spelling, which is the JSON spelling. */
        String descriptor();

        /** True for {@code [<t>}. */
        boolean isArray();

        /** True for an array type and a class type: a value of one is {@code null} or a reference (section 4). */
        boolean isReference();

        /**
         * The type spelled {@code s}: {@code Z}, {@code B}, {@code S}, {@code C}, {@code I}, {@code J}, {@code V}, an
         * array type (1 to 255 {@code [} and a leaf {@code Z}, {@code B}, {@code S}, {@code C}, {@code I} or {@code J})
         * or a class type {@code L<class>;} (2.2: the parts of the name between {@code /} are valid). Nothing else is a
         * type of {@code achates-ir/0.1}: {@code F}, {@code D} and an array of classes are not.
         */
        static Optional<Type> of(String s) {
            if (s.isEmpty()) {
                return Optional.empty();
            }
            if (s.charAt(0) == 'L') {
                return ClassType.ofDescriptor(s).map(c -> (Type) c);
            }
            int dims = 0;
            while (dims < s.length() && s.charAt(dims) == '[') {
                dims++;
            }
            if (dims > MAX_DIMENSIONS || s.length() != dims + 1) {
                return Optional.empty();
            }
            Prim leaf = switch (s.charAt(dims)) {
                case 'Z' -> Prim.Z;
                case 'B' -> Prim.B;
                case 'S' -> Prim.S;
                case 'C' -> Prim.C;
                case 'I' -> Prim.I;
                case 'J' -> Prim.J;
                case 'V' -> dims == 0 ? Prim.V : null;
                default -> null;
            };
            if (leaf == null) {
                return Optional.empty();
            }
            Type t = leaf;
            for (int i = 0; i < dims; i++) {
                t = new ArrayType(t);
            }
            return Optional.of(t);
        }

        /** The type spelled {@code s}, or an {@link IllegalArgumentException}. */
        static Type valueOf(String s) {
            return of(s).orElseThrow(() -> new IllegalArgumentException("not a type of achates-ir/0.1: " + s));
        }
    }

    /** The primitive types of section 1. */
    public enum Prim implements Type {
        Z,
        B,
        S,
        C,
        I,
        J,
        V;

        // Type has no default methods: initializing Prim must not initialize Type's aliases
        // before Prim's enum constants exist (JLS 12.4.1; docs/notes/m12-t4.md).
        @Override
        public boolean isArray() { return false; }

        @Override
        public boolean isReference() { return false; }

        @Override
        public String descriptor() {
            return name();
        }

        /** True for the boundary types {@code Z}, {@code B}, {@code S} and {@code C}: an {@code I} inside a body (D10). */
        public boolean isNarrow() {
            return this == Z || this == B || this == S || this == C;
        }
    }

    /**
     * An array type {@code [<element>} (section 1): {@code element} is {@code Z}, {@code B}, {@code S}, {@code C},
     * {@code I}, {@code J} or an array type. Equal when the descriptors are.
     */
    public record ArrayType(Type element) implements Type {
        public ArrayType {
            if (element == Prim.V || element == null) {
                throw new IllegalArgumentException("an array of " + element);
            }
        }

        // Type has no default methods: initializing Prim must not initialize Type's aliases
        // before Prim's enum constants exist (JLS 12.4.1; docs/notes/m12-t4.md).
        @Override
        public boolean isArray() { return true; }

        @Override
        public boolean isReference() { return true; }

        @Override
        public String descriptor() {
            return "[" + element.descriptor();
        }

        /**
         * The type of an element read as a value (3.1, {@code elem}): {@code I} for an array of {@code Z}, {@code B},
         * {@code S}, {@code C} or {@code I}, {@code J} for {@code [J}, and the row type for an array of arrays.
         */
        public Type access() {
            if (element instanceof Prim p) {
                return p == Prim.J ? Type.J : Type.I;
            }
            return element;
        }

        /** The number of {@code [} before the leaf. */
        public int dimensions() {
            return 1 + (element instanceof ArrayType a ? a.dimensions() : 0);
        }

        @Override
        public String toString() {
            return descriptor();
        }
    }

    /**
     * A class type {@code L<class>;} (section 1): {@code name} is the binary name with {@code .} between the parts of the
     * package and {@code $} in nested names, as a class record spells it (2.6); the descriptor has {@code /}. Equal when
     * the names are. The IR does not compare two class types for subtyping (section 1).
     */
    public record ClassType(String name) implements Type {
        public ClassType {
            if (!validClassName(name)) {
                throw new IllegalArgumentException("not a class name of achates-ir/0.1 (section 2.2): " + name);
            }
        }

        // Type has no default methods: initializing Prim must not initialize Type's aliases
        // before Prim's enum constants exist (JLS 12.4.1; docs/notes/m12-t4.md).
        @Override
        public boolean isArray() { return false; }

        @Override
        public boolean isReference() { return true; }

        @Override
        public String descriptor() {
            return "L" + name.replace('.', '/') + ";";
        }

        @Override
        public String toString() {
            return descriptor();
        }

        /** The class type spelled {@code s} (a descriptor {@code L<class>;} with {@code /} in the name), if it is one. */
        public static Optional<ClassType> ofDescriptor(String s) {
            if (s.length() < 3 || s.charAt(0) != 'L' || s.charAt(s.length() - 1) != ';') {
                return Optional.empty();
            }
            String name = s.substring(1, s.length() - 1).replace('/', '.');
            // a '.' in the descriptor is not a package separator there (V-ID-1: the parts of a name hold none)
            if (s.indexOf('.') >= 0 || !validClassName(name)) {
                return Optional.empty();
            }
            return Optional.of(new ClassType(name));
        }
    }

    /** True when every part of {@code name} between dots is a valid part of an id (section 2.2); the name is not empty. */
    public static boolean validClassName(String name) {
        for (String part : name.split("\\.", -1)) {
            if (!IrValidator.validPart(part)) {
                return false;
            }
        }
        return true;
    }

    /** The kind of a class record (2.6): the member {@code kind} of a class. */
    public enum ClassKind {
        FINAL("final"),
        CLASS("class"),
        ABSTRACT("abstract"),
        INTERFACE("interface");

        private final String json;

        ClassKind(String json) {
            this.json = json;
        }

        /** The spelling in a document. */
        public String json() {
            return json;
        }

        public static Optional<ClassKind> of(String s) {
            for (ClassKind k : values()) {
                if (k.json.equals(s)) {
                    return Optional.of(k);
                }
            }
            return Optional.empty();
        }
    }

    /**
     * An instance field of a class record (2.6). {@code type} is the descriptor in the class file's spelling, any field
     * descriptor ({@code F} and {@code Ljava/lang/String;} too), so that a reader can tell that a class holds a field
     * of a type that no model has; {@link #accessType()} is the IR type a place of the field has, when it has one.
     */
    public record FieldRecord(String name, String type, boolean isFinal, boolean nullable, boolean unsigned) {
        /**
         * The type of a {@code field} place of this field (3.1): {@code I} for {@code Z}, {@code B}, {@code S}, {@code C}
         * and {@code I}, {@code J} for {@code J}, an array type of a primitive leaf or a class type as it is; empty for a
         * type that no place can have ({@code F}, {@code D}, an array of them, an array of classes).
         */
        public Optional<Type> accessType() {
            return switch (type) {
                case "Z", "B", "S", "C", "I" -> Optional.of(Type.I);
                case "J" -> Optional.of(Type.J);
                default -> Type.of(type).filter(t -> t != Type.V); // V is no field type (V-CLS-1)
            };
        }
    }

    /** A class record (2.6, section 9): the members of one class of the class set of a document. */
    public record ClassRecord(String name, ClassKind kind, String superName, List<FieldRecord> fields,
                              boolean isSealed, List<String> permitted) {
        /** The unmarked record of the earlier subsets; its canonical bytes do not change. */
        public ClassRecord(String name, ClassKind kind, String superName, List<FieldRecord> fields) {
            this(name, kind, superName, fields, false, List.of());
        }

        public ClassRecord {
            fields = List.copyOf(fields);
            permitted = List.copyOf(permitted);
            if (!isSealed && !permitted.isEmpty()) {
                throw new IllegalArgumentException("an unmarked record has no permitted list");
            }
        }

        /** The field {@code field} that this class declares itself (not one of a superclass). */
        public Optional<FieldRecord> field(String field) {
            return fields.stream().filter(f -> f.name().equals(field)).findFirst();
        }
    }

    /** The compiler that produced the class file (section 2.3). */
    public enum Compiler {
        javac,
        ecj,
        kotlinc,
        assembler
    }

    /**
     * A document: methods in ascending order of id, class records in ascending order of name (2.1),
     * and constants in UTF-8 triple order (2.7).
     * {@code classes} is empty exactly when no method names a class: a document of M1 to M3 has none.
     */
    public record Document(List<Method> methods, List<ClassRecord> classes, List<Constant> constants) {
        public Document {
            methods = List.copyOf(methods);
            classes = List.copyOf(classes);
            constants = List.copyOf(constants);
        }

        /** A document without extracted constants (M1 through M4). */
        public Document(List<Method> methods, List<ClassRecord> classes) {
            this(methods, classes, List.of());
        }

        /** A document without a {@code classes} member. */
        public Document(List<Method> methods) {
            this(methods, List.of());
        }

        /** The record of the class {@code name} (the dotted binary name), if the document has one. */
        public Optional<ClassRecord> classNamed(String name) {
            return classes.stream().filter(c -> c.name().equals(name)).findFirst();
        }
    }

    /** Exact identity of an extracted field: declaring binary class name, field name and descriptor (2.7). */
    public record FieldKey(String className, String name, Type type) {
        /** The type of a static read, extending narrow scalar values to I (3.1). */
        public Type accessType() {
            return type instanceof Prim ? (type == Type.J ? Type.J : Type.I) : type;
        }
    }

    /** A validated extracted constant of 2.7; its holder need not have a class record. */
    public sealed interface Constant permits ScalarConstant, ArrayConstant {
        FieldKey key();
    }

    /** Canonical decimal spelling of a scalar in the exact field descriptor's range. */
    public record ScalarConstant(FieldKey key, String value) implements Constant {}

    /** A flat postorder tree. Each array identity occurs once; root is the last node id. */
    public record ArrayConstant(FieldKey key, int root, List<ConstantArray> arrays) implements Constant {
        public ArrayConstant {
            arrays = List.copyOf(arrays);
        }
    }

    /** One array node; its component descriptor determines the element variant. */
    public record ConstantArray(int id, ArrayType type, List<ConstantElement> elements) {
        public ConstantArray {
            elements = List.copyOf(elements);
        }
    }

    public sealed interface ConstantElement permits ScalarElement, ArrayElement {}

    /** Canonical scalar string, in the primitive component's range. */
    public record ScalarElement(String value) implements ConstantElement {}

    /** Id of an earlier node of exactly the component array type. */
    public record ArrayElement(int id) implements ConstantElement {}

    /** A method record: lifted (2.3) or refused (2.4). */
    public sealed interface Method permits Lifted, Refused {
        String id();

        Compiler compiler();
    }

    /**
     * A lifted method. {@code locals} exclude parameters. {@code code} is the body (3.3); {@code outlines} are the
     * parts of the statement tree that the structurer cut out (3.5), empty when none was.
     */
    public record Lifted(String id, Compiler compiler, List<Param> params, Ret ret, List<Local> locals, List<Code> code, List<Outline> outlines)
            implements Method {
        public Lifted {
            params = List.copyOf(params);
            locals = List.copyOf(locals);
            code = List.copyOf(code);
            outlines = List.copyOf(outlines);
        }

        /** A method without outlines. */
        public Lifted(String id, Compiler compiler, List<Param> params, Ret ret, List<Local> locals, List<? extends Code> code) {
            this(id, compiler, params, ret, locals, List.<Code>copyOf(code), List.of());
        }

        /**
         * Whether the method has a receiver (2.3): {@code params} has one entry more than the descriptor of the id, the receiver {@code this} first. A
         * reader finds the receiver by that count, never by the name: the parameter of a static method may be named {@code this}. A valid document has the
         * receiver of the class of the id as the first parameter of every method for which this is true (V-SIG-1).
         */
        /** The modeled arguments, retaining the descriptor parameters separately in params (L40). */
        public List<Param> ordinaryParams() {
            return params.isEmpty() || !params.getLast().marker() ? params : params.subList(0, params.size() - 1);
        }

        public Optional<Param> marker() {
            return params.stream().filter(Param::marker).findFirst();
        }

        public boolean hasReceiver() {
            List<String> d = IrValidator.parseId(id);
            return d != null && params.size() == d.size();
        }

        /**
         * The body as the straight-line statements of M1. A component that does not know control flow (the emitter until
         * M2-T3b) reads the body this way, and an {@link IllegalStateException} tells it that the method is not of its
         * kind: a body with an {@code if}, a call, a loop or an outline is read through {@link #code()}.
         */
        public List<Stmt> body() {
            if (!outlines.isEmpty()) {
                throw new IllegalStateException(id + " has outlines: read code(), not body()");
            }
            List<Stmt> out = new ArrayList<>(code.size());
            for (Code c : code) {
                // a Throw is a Stmt since M4 (see there), and M1's view is of assigns, checks and returns only
                if (!(c instanceof Stmt s) || c instanceof Throw) {
                    throw new IllegalStateException(id + " has a " + c.getClass().getSimpleName() + " statement: read code(), not body()");
                }
                out.add(s);
            }
            return out;
        }
    }

    /** A method the lifter does not translate: no body, at least one reason (2.4, section 7). */
    public record Refused(String id, Compiler compiler, List<Reason> reasons) implements Method {
        public Refused {
            reasons = List.copyOf(reasons);
        }
    }

    /** A parameter (2.3). The flags are false in M1 (V-FLAG-1). */
    public record Param(String name, Type type, boolean nullable, boolean unsigned, boolean marker) {
        public Param(String name, Type type, boolean nullable, boolean unsigned) {
            this(name, type, nullable, unsigned, false);
        }
    }

    /** The return type (2.3). */
    public record Ret(Type type, boolean nullable, boolean unsigned) {}

    /** A local other than a parameter (2.3). */
    public record Local(String name, Type type) {}

    /** A reason for a refusal (section 7). {@code at} is a bytecode offset, {@code line} a source line. */
    public record Reason(String code, Optional<String> detail, Optional<Integer> at, Optional<Integer> line) {}

    // ---- places, expressions, statements (section 3) ----

    /** A place (3.1). */
    public sealed interface Place permits LocalPlace, ElemPlace, FieldPlace, StaticPlace {}

    /** Read-only extracted field, keyed by its declaring class, name and exact descriptor (3.1). */
    public record StaticPlace(FieldKey key) implements Place {}

    /** The parameter or local {@code name}. */
    public record LocalPlace(String name) implements Place {}

    /**
     * The element {@code index} of the array object that the place {@code array} holds (3.1). In M3 {@code array} is a
     * {@link LocalPlace} (V-ELEM-1). Written by {@link Store}; read by a {@link Load} that is the whole value of an
     * {@link Assign} (V-HEAP-1).
     */
    public record ElemPlace(Place array, Expr index) implements Place {}

    /**
     * The field {@code name}, declared by the class {@code className}, of the object that the place {@code base} holds
     * (3.1). In M4 {@code base} is a {@link LocalPlace} of a class type (V-FIELD-1). Written by {@link Store}; read by a
     * {@link Load} that is the whole value of an {@link Assign} (V-HEAP-1); defined only where V-NN-1 holds.
     */
    public record FieldPlace(Place base, String className, String name) implements Place {}

    /** An expression (3.2): no effect, cannot throw. */
    public sealed interface Expr permits Const, Load, Unop, Binop, Conv, Alen, NewArray, MultiNewArray, New, Test {}

    /** The pure int-valued closed-tree tag test (3.2.4). */
    public record Test(String className, Expr arg) implements Expr {}

    /** A constant; {@code value} is the canonical decimal spelling, or {@code null} (four letters) for the null reference of an array type or a class type. */
    public record Const(Type type, String value) implements Expr {}

    /** The current value of a place. */
    public record Load(Place place) implements Expr {}

    /** {@code ineg}, {@code lneg}. */
    public record Unop(UnOp op, Expr arg) implements Expr {}

    /** A binary operation of 3.2.1. */
    public record Binop(BinOp op, Expr left, Expr right) implements Expr {}

    /** A conversion of 3.2.1: {@code i2l}, {@code l2i}, {@code i2b}, {@code i2s}, {@code i2c} and the boundary conversions of D10. */
    public record Conv(ConvOp op, Expr arg) implements Expr {}

    /** The length of the array object that the place {@code array} holds (3.2). A leaf: its place is a local (V-ELEM-1). */
    public record Alen(Place array) implements Expr {}

    /** A new array object of the one-dimensional array type {@code type}, of length {@code length}, every element 0 (3.2). The whole value of an {@link Assign}. */
    public record NewArray(Type type, Expr length) implements Expr {}

    /** A new array object of {@code type}, with one count for each dimension (3.2). The whole value of an {@link Assign}. */
    public record MultiNewArray(Type type, List<Expr> lengths) implements Expr {
        public MultiNewArray {
            lengths = List.copyOf(lengths);
        }
    }

    /**
     * A new object of the class {@code className}, every field zero (3.2). It runs no constructor: the constructor is the
     * {@link Call} that follows (L31, L33). The whole value of an {@link Assign} (V-HEAP-1). Its type is {@code L<class>;}.
     */
    public record New(String className) implements Expr {}

    /** A condition (3.2.2): the test of an {@code if}. It has no value and is not an expression. */
    public sealed interface Cond permits Cmp, NullCmp {}

    /** {@code left op right} on two {@code int} expressions, as signed integers. */
    public record Cmp(CmpOp op, Expr left, Expr right) implements Cond {}

    /** {@code arg} is {@code null} ({@code isnull}) or is not ({@code notnull}); {@code arg} has an array type or a class type (3.2.2). */
    public record NullCmp(NullOp op, Expr arg) implements Cond {}

    /** How the lifter resolved a call of an instance method (3.3, L34). */
    public enum Dispatch {
        /** {@code target} is the only method the call can run, whatever the class of the receiver. */
        exact,
        /** {@code target} is the only method among the analysed classes (class-hierarchy analysis): the assumption {@code closed_world}. */
        cha;

        public static Optional<Dispatch> of(String s) {
            return lookup(values(), s);
        }
    }

    /**
     * A call node (3.3): the method {@code target}, run on the {@code args}, the receiver first for an instance method.
     * {@code dispatch} is present exactly when the callee is an instance method (V-CALL-3). Not an expression; see
     * {@link AssignCall}.
     */
    public record Call(String target, List<Expr> args, Optional<Dispatch> dispatch) {
        public Call {
            args = List.copyOf(args);
        }

        /** A call of a static method. */
        public Call(String target, List<Expr> args) {
            this(target, args, Optional.empty());
        }
    }

    /**
     * A statement of a body (3.3, 3.5): the M1 statements ({@link Stmt}), the calls and the control constructs. {@code line}
     * is absent when the class file has no line for the instruction, and for the constructs the structurer writes.
     */
    public sealed interface Code permits Stmt, Store, CheckNonNull, CheckIndex, CheckNewSize, ReturnVoid, CallStmt, AssignCall, If, Switch, Loop, Block, Break, Continue, Outlined {
        default Optional<Integer> line() {
            return Optional.empty();
        }
    }

    /**
     * The straight-line statements that hold no nested statement and name no heap: those of M1 ({@link Assign},
     * {@link CheckDivisor}, {@link Return}) and, since M4, {@link Throw}. A throw is in this interface and not in {@link Code}
     * directly because {@code frontend/cli} switches exhaustively over {@code Code} with an arm for {@code Stmt} (its
     * {@code Lifting.collect}, a path the trusted builder does not own), so a new direct kind of {@code Code} would stop it
     * from compiling for a statement that has no call in it. {@link Lifted#body()}, the straight-line view of M1, still
     * refuses a {@code Throw}: M1's components read a body as assigns, checks and returns.
     */
    public sealed interface Stmt extends Code permits Assign, CheckDivisor, Return, Throw {
        @Override
        Optional<Integer> line();
    }

    /** Evaluate {@code value}, then set the local or parameter {@code local}. */
    public record Assign(String local, Expr value, boolean narrow, Optional<Integer> line) implements Stmt {
        public Assign(String local, Expr value, Optional<Integer> line) {
            this(local, value, false, line);
        }
    }

    /** Throw {@code java.lang.ArithmeticException} when {@code divisor} is 0 at its own width. */
    public record CheckDivisor(Expr divisor, Optional<Integer> line) implements Stmt {}

    /** End the method with {@code value}. */
    public record Return(Expr value, Optional<Integer> line) implements Stmt {}

    /** End a method that returns {@code V}. */
    public record ReturnVoid(Optional<Integer> line) implements Code {}

    /**
     * End the method by throwing an exception of the class {@code className}: nothing is evaluated and no value is
     * thrown, an exception is its class alone (3.3, L35). A {@link Stmt} (see there), though M1's view {@link Lifted#body()} refuses it.
     */
    public record Throw(String className, Optional<Integer> line) implements Stmt {}

    /** Write {@code value} to the element or the field {@code place} (an {@link ElemPlace} or a {@link FieldPlace}), narrowed to its type (3.3). */
    public record Store(Place place, Expr value, Optional<Integer> line) implements Code {
        public Store {
            if (place instanceof LocalPlace || place instanceof StaticPlace) {
                throw new IllegalArgumentException("the place of a store is an elem or a field (V-STORE-1)");
            }
        }
    }

    /** Throw {@code java.lang.NullPointerException} when {@code place} (a local of an array type or a class type) holds {@code null}. */
    public record CheckNonNull(Place place, Optional<Integer> line) implements Code {}

    /** Throw {@code java.lang.ArrayIndexOutOfBoundsException} when {@code index} is negative or not below the length of the array {@code array} holds. */
    public record CheckIndex(Place array, Expr index, Optional<Integer> line) implements Code {}

    /** Throw {@code java.lang.NegativeArraySizeException} when {@code length} is negative. */
    public record CheckNewSize(Expr length, Optional<Integer> line) implements Code {}

    /** Run the call and drop its result. */
    public record CallStmt(Call call, Optional<Integer> line) implements Code {}

    /** Run the call, then set the local {@code local} to its result ({@code Z} read as {@code I}). */
    public record AssignCall(String local, Call call, Optional<Integer> line) implements Code {}

    /** Run {@code then} if {@code cond} holds and {@code els} if not (the member is spelled {@code else}). */
    public record If(Cond cond, List<Code> then, List<Code> els, Optional<Integer> line) implements Code {
        public If {
            then = List.copyOf(then);
            els = List.copyOf(els);
        }
    }

    /** One case of a switch: its {@code keys} (ascending) and its body. */
    public record Case(List<Integer> keys, List<Code> body) {
        public Case {
            keys = List.copyOf(keys);
            body = List.copyOf(body);
        }
    }

    /** Run the body of the case that holds the value of {@code selector}, else {@code dflt} (the member is spelled {@code default}). */
    public record Switch(Expr selector, List<Case> cases, List<Code> dflt, Optional<Integer> line) implements Code {
        public Switch {
            cases = List.copyOf(cases);
            dflt = List.copyOf(dflt);
        }
    }

    /** Run {@code body}, and again when it ends normally or with a {@code continue} of {@code id}. */
    public record Loop(int id, List<Code> body) implements Code {
        public Loop {
            body = List.copyOf(body);
        }
    }

    /** Run {@code body}; a {@code break} of {@code id} ends the statement. */
    public record Block(int id, List<Code> body) implements Code {
        public Block {
            body = List.copyOf(body);
        }
    }

    /** Leave the loop or block {@code target}. */
    public record Break(int target) implements Code {}

    /** Run the loop {@code target} again. */
    public record Continue(int target) implements Code {}

    /** Run the body of the outline {@code outline}, here (3.5). */
    public record Outlined(int outline) implements Code {}

    /** A part of the statement tree that was cut out to keep the nesting down (3.5). */
    public record Outline(int id, List<Code> body) {
        public Outline {
            body = List.copyOf(body);
        }
    }

    // ---- operations (3.2.1) ----

    /** Unary operations: one operand type, one result type. */
    public enum UnOp {
        ineg(Type.I, Type.I),
        lneg(Type.J, Type.J);

        private final Type arg;
        private final Type result;

        UnOp(Type arg, Type result) {
            this.arg = arg;
            this.result = result;
        }

        public Type arg() {
            return arg;
        }

        public Type result() {
            return result;
        }

        public static Optional<UnOp> of(String s) {
            return lookup(values(), s);
        }
    }

    /** Conversions, including the boundary conversions of D10 and of the narrow types (3.2.1). */
    public enum ConvOp {
        i2l(Type.I, Type.J),
        l2i(Type.J, Type.I),
        i2b(Type.I, Type.I),
        i2s(Type.I, Type.I),
        i2c(Type.I, Type.I),
        ofBool(Type.Z, Type.I),
        ofByte(Type.B, Type.I),
        ofShort(Type.S, Type.I),
        ofChar(Type.C, Type.I),
        toBool(Type.I, Type.Z),
        toByte(Type.I, Type.B),
        toShort(Type.I, Type.S),
        toChar(Type.I, Type.C);

        private final Type arg;
        private final Type result;

        ConvOp(Type arg, Type result) {
            this.arg = arg;
            this.result = result;
        }

        public Type arg() {
            return arg;
        }

        public Type result() {
            return result;
        }

        public static Optional<ConvOp> of(String s) {
            return lookup(values(), s);
        }
    }

    /** Binary operations. A shift of a {@code long} takes an {@code int} count. */
    public enum BinOp {
        iadd(Type.I, Type.I, Type.I),
        isub(Type.I, Type.I, Type.I),
        imul(Type.I, Type.I, Type.I),
        idiv(Type.I, Type.I, Type.I),
        irem(Type.I, Type.I, Type.I),
        iand(Type.I, Type.I, Type.I),
        ior(Type.I, Type.I, Type.I),
        ixor(Type.I, Type.I, Type.I),
        ishl(Type.I, Type.I, Type.I),
        ishr(Type.I, Type.I, Type.I),
        iushr(Type.I, Type.I, Type.I),
        ladd(Type.J, Type.J, Type.J),
        lsub(Type.J, Type.J, Type.J),
        lmul(Type.J, Type.J, Type.J),
        ldiv(Type.J, Type.J, Type.J),
        lrem(Type.J, Type.J, Type.J),
        land(Type.J, Type.J, Type.J),
        lor(Type.J, Type.J, Type.J),
        lxor(Type.J, Type.J, Type.J),
        lshl(Type.J, Type.I, Type.J),
        lshr(Type.J, Type.I, Type.J),
        lushr(Type.J, Type.I, Type.J),
        lcmp(Type.J, Type.J, Type.I);

        private final Type left;
        private final Type right;
        private final Type result;

        BinOp(Type left, Type right, Type result) {
            this.left = left;
            this.right = right;
            this.result = result;
        }

        public Type left() {
            return left;
        }

        public Type right() {
            return right;
        }

        public Type result() {
            return result;
        }

        /** True for the four operations that are defined only when the divisor is not 0 (V-DIV-1). */
        public boolean needsDivisorCheck() {
            return this == idiv || this == irem || this == ldiv || this == lrem;
        }

        public static Optional<BinOp> of(String s) {
            return lookup(values(), s);
        }
    }

    /** The comparisons of a {@code cmp} (3.2.2): the mnemonic of {@code if_icmp<cond>} without the {@code if_}. */
    public enum CmpOp {
        icmpeq,
        icmpne,
        icmplt,
        icmpge,
        icmpgt,
        icmple;

        /** The comparison that holds exactly when this one does not (3.2.2). */
        public CmpOp negate() {
            return switch (this) {
                case icmpeq -> icmpne;
                case icmpne -> icmpeq;
                case icmplt -> icmpge;
                case icmpge -> icmplt;
                case icmpgt -> icmple;
                case icmple -> icmpgt;
            };
        }

        public static Optional<CmpOp> of(String s) {
            return lookup(values(), s);
        }
    }

    /** The tests of a {@code nullcmp} (3.2.2): {@code ifnull} and {@code ifnonnull}. */
    public enum NullOp {
        isnull,
        notnull;

        /** The test that holds exactly when this one does not (3.2.2). */
        public NullOp negate() {
            return this == isnull ? notnull : isnull;
        }

        public static Optional<NullOp> of(String s) {
            return lookup(values(), s);
        }
    }

    private static <E extends Enum<E>> Optional<E> lookup(E[] values, String s) {
        for (E e : values) {
            if (e.name().equals(s)) {
                return Optional.of(e);
            }
        }
        return Optional.empty();
    }
}
