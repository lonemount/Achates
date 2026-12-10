package achates.jvmrun;

import achates.value.Datum;
import achates.value.Outcome;
import achates.value.Value;
import achates.value.ValueCodec;
import achates.value.ValueFormatException;
import achates.value.ValueType;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.PrintStream;
import java.lang.invoke.MethodType;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.lang.reflect.Constructor;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * The worker JVM: one class loader over the classpath of {@code args[0]} (entries joined by the path separator), and a
 * framed protocol on a private authenticated socket. Requests: {@code prepare<TAB>id} answers {@code ok} or {@code !error<TAB>text};
 * {@code call<TAB>id<TAB>writes<TAB>input line} answers the outcome line; {@code check} is {@code call} under the heap-shape monitor ({@link HeapMonitor}) and
 * appends {@code <TAB>} and the violations, when there are any, to the outcome line. The worker sinks System.out and System.err; other stdout/stderr writers are diagnostics,
 * separate from the private protocol. Calls run on this thread: the parent enforces the timeout by killing the process (D13).
 */
public final class WorkerMain {
  private record Target(Method method, Constructor<?> constructor, Class<?> owner, MethodId id, List<Integer> writes) {}

  private final ClassLoader loader;
  private final Map<String, Target> targets = new HashMap<>();
  private RunShape shape = RunShape.STATIC;
  private ObjectValues values;
  private java.util.Set<String> owned = java.util.Set.of();
  private java.util.Set<String> valueClasses = java.util.Set.of();
  private final Map<String, ObjectValues> builders = new HashMap<>();
  private final java.util.Set<String> preparedFamilies = new java.util.HashSet<>();

  /** Package-local for the worker's class-loading regression tests. */
  WorkerMain(ClassLoader loader) {
    this.loader = loader;
  }

  public static void main(String[] args) throws IOException {
    var protocol = achates.value.EvidenceFrames.child();
    var sink = new PrintStream(OutputStream.nullOutputStream());
    System.setOut(sink);
    System.setErr(sink);
    System.setIn(InputStream.nullInputStream());

    var urls = new ArrayList<URL>();
    for (var entry : args[0].split(java.io.File.pathSeparator)) {
      urls.add(Path.of(entry).toUri().toURL());
    }
    // The platform loader as parent: the tested classes see the JDK and each other, never this module.
    var worker = new WorkerMain(new URLClassLoader(urls.toArray(URL[]::new), ClassLoader.getPlatformClassLoader()));
    try (protocol) {
      for (long serial = 1; ; serial++) {
        var frame = protocol.read(serial);
        if (frame == null) break;
        protocol.write(serial, worker.handle(frame.payload()));
      }
    }
  }

  /** One protocol request; package-local so tests can observe loading without starting another JVM. */
  String handle(String request) {
    var parts = request.split("\t", 4);
    try {
      return switch (parts[0]) {
        case "shape" -> {
          shape = RunShape.read(parts[1]);
          owned = shape.ownedClassNames();
          valueClasses = shape.valueClassNames();
          values = builders.get(parts[1]);
          if (values == null) {
            values = new ObjectValues(shape, loader);
            builders.put(parts[1], values);
          }
          targets.clear();
          yield "ok";
        }
        case "generate" -> {
          var type = (ValueType.Obj) ValueType.ofDescriptor(parts[1], shape.classes());
          Datum datum = values.generate(type, Integer.parseInt(parts[2]));
          yield datum == null ? "skip" : ValueCodec.encodeInput(List.of(datum));
        }
        case "prepare" -> {
          target(parts[1], parts[2]);
          yield "ok";
        }
        case "call" -> call(target(parts[1], parts[2]), parts[3], false);
        case "check" -> call(target(parts[1], parts[2]), parts[3], true);
        default -> "!error\tunknown request " + parts[0];
      };
    } catch (ReplyException e) {
      return "!error\t" + e.getMessage();
    } catch (Exception e) {
      return "!error\t" + e;
    }
  }

  private static final class ReplyException extends Exception {
    private static final long serialVersionUID = 1L;

    ReplyException(String message) {
      super(message);
    }
  }

  private Target target(String id, String writesText) throws ReplyException, ValueFormatException {
    var key = id + "\t" + writesText;
    var known = targets.get(key);
    if (known != null) {
      return known;
    }
    var parsed = MethodId.parse(id, shape);
    var writes = new ArrayList<Integer>();
    if (!writesText.equals("-")) {
      for (var k : writesText.split(",", -1)) {
        writes.add(Integer.parseInt(k));
      }
    }
    parsed.postTypes(writes);   // refuses a written parameter that is not an array
    Class<?> c;
    try {
      c = Class.forName(parsed.className(), true, loader);
    } catch (ClassNotFoundException e) {
      throw new ReplyException("class not found: " + parsed.className());
    } catch (Throwable t) {
      throw new ReplyException("class " + parsed.className() + " failed to load or initialize: " + t);
    }
    if (parsed.name().equals("<init>")) {
      for (var ctor : c.getDeclaredConstructors()) {
        if (MethodType.methodType(void.class, ctor.getParameterTypes()).toMethodDescriptorString().equals(parsed.descriptor())) {
          ctor.setAccessible(true);
          var t = new Target(null, ctor, c, parsed, writes);
          return remember(key, t);
        }
      }
    }
    for (var m : c.getDeclaredMethods()) {
      if (m.getName().equals(parsed.name())
          && MethodType.methodType(m.getReturnType(), m.getParameterTypes()).toMethodDescriptorString().equals(parsed.descriptor())) {
        if (shape.instance() == Modifier.isStatic(m.getModifiers())) {
          throw new ReplyException("receiver layout differs from method (M3 static layout requires no receiver): " + id);
        }
        m.setAccessible(true);
        var t = new Target(m, null, c, parsed, writes);
        return remember(key, t);
      }
    }
    throw new ReplyException("method not found: " + id);
  }

  private Target remember(String key, Target target) {
    prepareFamily(target.owner());
    for (Class<?> type : target.constructor() != null ? target.constructor().getParameterTypes() : target.method().getParameterTypes()) prepareFamily(type);
    if (target.method() != null) prepareFamily(target.method().getReturnType());
    targets.put(key, target);
    return target;
  }

  /** Once for each class of this worker's class path: the family is read from the class file, never from the shape. */
  private void prepareFamily(Class<?> type) {
    while (type.isArray()) type = type.getComponentType();
    if (type.isPrimitive() || type.getClassLoader() == null || type.getClassLoader() == ClassLoader.getPlatformClassLoader()) return;
    if (!preparedFamilies.add(type.getName())) return;
    shape.prepareClassFamily(type.getName(), loader);
    try {
      // What an input object of this class is made of: the harness builds it inside the call.
      for (var field : type.getDeclaredFields()) if (!Modifier.isStatic(field.getModifiers())) prepareFamily(field.getType());
    } catch (LinkageError | RuntimeException e) {
      // Left to the call.
    }
  }

  private String call(Target t, String line, boolean heapCheck) throws Exception {
    var args = ValueCodec.decodeInput(line, t.id().params(), shape.classes());
    // Every array is built afresh from its value on each call (docs/promise/assumptions.md section 5): no two arguments share an object.
    var boxed = new Object[args.size()];
    for (int k = 0; k < boxed.length; k++) {
      boxed[k] = values.to(args.get(k), t.id().params().get(k));
    }
    var errors = HeapMonitor.inputViolationsByName(boxed, t.owner(), owned, new java.util.IdentityHashMap<>());
    if (!errors.isEmpty()) throw new ReplyException("fixture input: " + String.join("; ", errors));
    var monitor = heapCheck ? HeapMonitor.beforeByName(boxed, t.owner(), t.writes(), owned, valueClasses) : null;
    Object returned = null;
    Outcome outcome = null;
    try {
      if (t.constructor() != null) returned = t.constructor().newInstance(boxed);
      else if (shape.instance()) returned = t.method().invoke(boxed[0], java.util.Arrays.copyOfRange(boxed, 1, boxed.length));
      else returned = t.method().invoke(null, boxed);
    } catch (InvocationTargetException e) {
      outcome = thrown(e.getCause());
    } catch (StackOverflowError | OutOfMemoryError e) {
      outcome = thrown(e);
    }
    if (outcome == null) {
      var post = new ArrayList<Datum>();
      for (int k : t.writes()) post.add(values.from(boxed[k], t.id().params().get(k)));
      outcome = new Outcome.Ok(t.id().ret() == null ? null : values.from(returned, t.id().ret()), post);
    }
    var reply = ValueCodec.encodeOutcome(outcome);
    if (monitor == null || outcome instanceof Outcome.Fail) {   // a resource error is outside the verified domain: nothing to judge
      return reply;
    }
    var violations = monitor.after(returned);
    return violations.isEmpty() ? reply : reply + "\t" + String.join("; ", violations);
  }

  /** The Java class of a value type: {@code int}, {@code byte[]}, {@code long[][]}. */
  private static Class<?> javaClass(ValueType t) {
    if (t instanceof ValueType.Array a) {
      return javaClass(a.element()).arrayType();
    }
    return switch ((ValueType.Prim) t) {
      case BOOLEAN -> boolean.class;
      case BYTE -> byte.class;
      case SHORT -> short.class;
      case CHAR -> char.class;
      case INT -> int.class;
      case LONG -> long.class;
    };
  }

  /** The Java object for a datum read against {@code t}: a boxed primitive, or an array built afresh (a null array is {@code null}). */
  static Object toJava(Datum d, ValueType t) {
    return switch (d) {
      case Value.Bool b -> b.value();
      case Value.Long l -> l.value();
      case Value.Int i -> switch ((ValueType.Prim) t) {
        case BYTE -> (Object) (byte) i.value();
        case SHORT -> (Object) (short) i.value();
        case CHAR -> (Object) (char) i.value();
        default -> (Object) i.value();
      };
      case Datum.Null n -> null;
      case Datum.Obj o -> throw new UnsupportedOperationException("an object value: built by the harness of M4-T15b");
      case Datum.Arr a -> {
        var element = ((ValueType.Array) t).element();
        var out = java.lang.reflect.Array.newInstance(javaClass(element), a.elements().size());
        for (int k = 0; k < a.elements().size(); k++) {
          java.lang.reflect.Array.set(out, k, toJava(a.elements().get(k), element));
        }
        yield out;
      }
    };
  }

  /** The datum for a Java object of the value type {@code t}: the inverse of {@link #toJava}. */
  static Datum fromJava(Object r, ValueType t) {
    if (t instanceof ValueType.Array a) {
      if (r == null) {
        return Datum.NULL;
      }
      int n = java.lang.reflect.Array.getLength(r);
      var elements = new ArrayList<Datum>(n);
      for (int k = 0; k < n; k++) {
        elements.add(fromJava(java.lang.reflect.Array.get(r, k), a.element()));
      }
      return new Datum.Arr(elements);
    }
    return switch (r) {
      case Boolean b -> new Value.Bool(b);
      case Byte b -> new Value.Int(b);
      case Short s -> new Value.Int(s);
      case Character c -> new Value.Int(c);
      case Integer i -> new Value.Int(i);
      case Long l -> new Value.Long(l);
      default -> throw new IllegalStateException("unexpected value " + r.getClass());
    };
  }


  /** A throwable as an outcome (docs/value-format.md section 7): the two resource errors are harness failures. */
  static Outcome thrown(Throwable t) {
    if (t instanceof StackOverflowError) {
      return new Outcome.Fail(Outcome.FailCode.STACK_OVERFLOW);
    }
    if (t instanceof OutOfMemoryError) {
      return new Outcome.Fail(Outcome.FailCode.OUT_OF_MEMORY);
    }
    var name = t.getClass().getName();
    return Outcome.Threw.isClassName(name) ? new Outcome.Threw(name) : new Outcome.Fail(Outcome.FailCode.BAD_CLASS_NAME);
  }
}
