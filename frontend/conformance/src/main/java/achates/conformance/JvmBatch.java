package achates.conformance;

import achates.value.Datum;
import achates.value.Outcome;
import achates.value.Value;
import achates.value.ValueCodec;
import achates.value.ValueFormatException;
import achates.value.ValueType;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.PrintStream;
import java.lang.invoke.MethodHandle;
import java.lang.invoke.MethodHandles;
import java.lang.invoke.MethodType;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * The JVM side of the harness, run in a JVM of its own: {@code JvmBatch <op> <class directory>}. It reads input lines of
 * {@code docs/value-format.md} in numbered, sized frames (the operands, then the immediate as an {@code int}), calls {@code run} of the classes
 * that {@link Instruction} wrote, and writes one framed outcome for each, flushed, so that the harness sees progress. An exception
 * is an outcome of its own; {@code StackOverflowError} and {@code OutOfMemoryError} are {@code fail} lines (section 7).
 * A line that does not fit the operation is an error: exit code 1, the line number on stderr.
 */
public final class JvmBatch {
  private JvmBatch() {}

  /** The value types of the axes of {@code op} as the format spells them: an immediate is an {@code int}. */
  public static List<ValueType> axisTypes(Op op) {
    return op.axisTypes();
  }

  public static void main(String[] args) throws Exception {
    if (args.length != 2 && !(args.length == 3 && args[2].equals("warm"))) {
      System.err.println("usage: JvmBatch <op> <class directory> [warm]");
      System.exit(2);
    }
    Op op = Ops.find(args[0]).orElseThrow(() -> new IllegalArgumentException("no operation " + args[0]));
try (var frames = achates.value.EvidenceFrames.child()) {
  // Adapters preserve the tested evaluator; frame lengths delimit every request and reply.
  var in = new BufferedReader(new java.io.StringReader("")) {
    private long serial;
    @Override public String readLine() throws IOException {
      var frame = frames.read(++serial);
      return frame == null ? null : frame.payload();
    }
  };
  var bytes = new java.io.ByteArrayOutputStream();
  var out = new PrintStream(bytes, false, StandardCharsets.UTF_8) {
    private long serial;
    @Override public void flush() {
      if (bytes.size() == 0) return;
      String reply = bytes.toString(StandardCharsets.UTF_8);
      bytes.reset();
      try { frames.write(++serial, reply.substring(0, reply.length() - 1)); }
      catch (IOException e) { throw new java.io.UncheckedIOException(e); }
    }
  };
  System.exit(run(op, Path.of(args[1]), in, out, System.err, args.length == 3));
}

  }

  /** Runs the lines of {@code in}; returns the exit code. */
  static int run(Op op, Path classes, BufferedReader in, PrintStream out, PrintStream err) throws IOException {
    return run(op, classes, in, out, err, false);
  }

  static int run(Op op, Path classes, BufferedReader in, PrintStream out, PrintStream err, boolean warm) throws IOException {
    List<ValueType> types = axisTypes(op);
    ValueType result = op.result().valueType();
    MethodType type = MethodType.methodType(JavaValues.javaClass(result), op.operands().stream().<Class<?>>map(t -> JavaValues.javaClass(t.valueType())).toList());
    Map<String, MethodHandle> handles = new HashMap<>();
    try (URLClassLoader loader = new URLClassLoader(new URL[] {classes.toUri().toURL()}, JvmBatch.class.getClassLoader())) {
      MethodHandles.Lookup lookup = MethodHandles.lookup();
      if (warm) {
        try {
          MethodHandle setup = lookup.findStatic(loader.loadClass("Conf"), "warm", MethodType.methodType(void.class));
          setup.invokeExact();
        } catch (Throwable t) {
          err.println("JvmBatch: warmup failed: " + t);
          return 1;
        }
      }
      int n = 0;
      for (String line; (line = in.readLine()) != null; ) {
        n++;
        List<Datum> values;
        try {
          values = ValueCodec.decodeInput(line, types);
        } catch (ValueFormatException e) {
          err.println("JvmBatch: line " + n + ": " + e.getMessage());
          return 1;
        }
        String className = "Conf";
        int k = op.operands().size();
        if (op.immediate() != null) {
          className = Instruction.immediateClass(((Value.Int) values.get(k)).value());
        }
        MethodHandle mh = handles.get(className);
        if (mh == null) {
          try {
            mh = lookup.findStatic(loader.loadClass(className), "run", type);
          } catch (ReflectiveOperationException e) {
            err.println("JvmBatch: line " + n + ": " + e);
            return 1;
          }
          handles.put(className, mh);
        }
        String answer = ValueCodec.encodeOutcome(outcome(mh, arguments(values, types, k), result));
        if (op.name().equals("zastore")) {
          for (int version : List.of(49, 50)) {
            String oldClass = "Conf" + version;
            MethodHandle old = handles.get(oldClass);
            if (old == null) {
              try {
                old = lookup.findStatic(loader.loadClass(oldClass), "run", type);
              } catch (ReflectiveOperationException e) {
                err.println("JvmBatch: line " + n + ": " + e);
                return 1;
              }
              handles.put(oldClass, old);
            }
            String legacy = ValueCodec.encodeOutcome(outcome(old, arguments(values, types, k), result));
            if (!answer.equals(legacy)) {
              err.println("JvmBatch: line " + n + ": class version " + version + " disagrees: " + legacy + " versus " + answer);
              return 1;
            }
          }
        }
        out.print(answer);
        out.print('\n');
        out.flush();
      }
    }
    return 0;
  }

  private static Object[] arguments(List<Datum> values, List<ValueType> types, int count) {
    Object[] call = new Object[count];
    for (int a = 0; a < count; a++) {
      call[a] = JavaValues.toJava(values.get(a), types.get(a)); // fresh array for every version, including after a throwing store
    }
    return call;
  }

  private static Outcome outcome(MethodHandle mh, Object[] call, ValueType result) {
    Object r;
    try {
      r = mh.invokeWithArguments(call);
    } catch (StackOverflowError e) {
      return new Outcome.Fail(Outcome.FailCode.STACK_OVERFLOW);
    } catch (OutOfMemoryError e) {
      return new Outcome.Fail(Outcome.FailCode.OUT_OF_MEMORY);
    } catch (Throwable t) {
      String name = t.getClass().getName();
      return Outcome.Threw.isClassName(name) ? new Outcome.Threw(name) : new Outcome.Fail(Outcome.FailCode.BAD_CLASS_NAME);
    }
    return new Outcome.Ok(JavaValues.fromJava(r, result), List.of());
  }
}
