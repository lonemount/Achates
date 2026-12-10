package achates.evidence;

import java.io.*;
import java.lang.reflect.InvocationTargetException;
import java.net.*;
import java.nio.file.Path;
import java.util.*;
import java.util.concurrent.atomic.AtomicReference;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.commons.AdviceAdapter;

/** One isolated witness run with probes attached to the judged activations. */
public final class MonitorRun {
  private MonitorRun() {}

  public static Class<?>[] codeClasses() { return new Class<?>[] {MonitorRun.class, ClassReader.class, AdviceAdapter.class}; }
  public static final long TIMEOUT_MS = 20_000;
  public enum Mode { MONITOR, STATIC_WRITE, SHARED, COPIED }

  /** The complete fixture class set and the checker's type classification; names are binary names. */
  public record Options(Mode mode, String primary, List<String> classes, Set<String> owned, Set<String> values) {
    public Options { classes = classes.stream().map(s -> s.replace('/', '.')).sorted().distinct().toList(); owned = Set.copyOf(owned); values = Set.copyOf(values); }
  }

  /** Writes index the observed arguments, including a receiver for an instance method; a constructor has only declared arguments. */
  public record Target(String cls, String name, String desc, List<Integer> writes) {
    public Target { writes = List.copyOf(writes); }
    public String id() { return cls.replace('/', '.') + "#" + name + desc; }
  }

  public record Seen(Target target, int activations, List<Integer> rules, List<String> findings, boolean staticChanged) {
    public Seen(Target target, int activations, List<Integer> rules, List<String> findings) { this(target, activations, rules, findings, false); }
  }
  public record Result(String failure, List<Seen> seen, String value) {
    // The witness memo stores failure details on one tab-separated line; fresh results use that same form.
    public Result { if (failure != null) failure = failure.replace('\n', ' ').replace('\t', ' '); }
    public Result(String failure, List<Seen> seen) { this(failure, seen, null); }
  }

  public static Result run(List<Path> classPath, String witnessClass, String witnessMethod, List<Target> targets) {
    return run(classPath, witnessClass, witnessMethod, targets,
        new Options(Mode.MONITOR, witnessClass, targets.stream().map(Target::cls).toList(), Set.of(), Set.of()));
  }

  public static Result run(List<Path> classPath, String witnessClass, String witnessMethod, List<Target> targets, Options options) {
    Map<String, Map<String, Integer>> slots = new HashMap<>();
    for (int i = 0; i < targets.size(); i++) {
      Target target = targets.get(i);
      if (slots.computeIfAbsent(target.cls().replace('/', '.'), k -> new HashMap<>()).put(target.name() + target.desc(), i) != null)
        throw new IllegalArgumentException("the target " + target.id() + " is given twice");
    }
    Probe.Session session = new Probe.Session(targets, options.mode());
    AtomicReference<String> failure = new AtomicReference<>();
    AtomicReference<String> value = new AtomicReference<>();
    Thread thread = new Thread(() -> {
      try (URLClassLoader hierarchy = new URLClassLoader(urls(classPath), ClassLoader.getPlatformClassLoader());
           Loader loader = new Loader(urls(classPath), slots, options, hierarchy)) {
        var fixture = new ArrayList<Class<?>>();
        var names = new LinkedHashSet<String>();
        names.add(options.primary().replace('/', '.')); names.addAll(options.classes());
        // Define and verify before fixture code can catch a weaving refusal or a woven VerifyError.
        // Reflection forces verification; loading alone leaves it until first use. Do not initialize:
        // <clinit> must retain the mode's original order and is never an activation or call-overlap witness.
        for (String name : names) Class.forName(name, false, loader).getDeclaredMethods();
        if (options.mode() == Mode.STATIC_WRITE) {
          for (String name : names) fixture.add(Class.forName(name, true, loader));
          StaticState.snapshot(fixture); // establish that the entire starting state can be observed
        }
        Set<Class<?>> owned = resolve(options.owned(), loader), values = resolve(options.values(), loader);
        session.configure(fixture, owned, values);
        Class<?> witness = Class.forName(witnessClass.replace('/', '.'), true, loader);
        boolean paired = options.mode() == Mode.SHARED || options.mode() == Mode.COPIED;
        var method = witness.getDeclaredMethod(witnessMethod, paired ? new Class<?>[] {boolean.class} : new Class<?>[0]);
        method.setAccessible(true);
        Probe.begin(session);
        Object result = paired ? method.invoke(null, options.mode() == Mode.SHARED) : method.invoke(null);
        if (paired) value.set(StaticState.result(result));
        if (!session.complete()) failure.set("a fixture call did not complete through an observed return or exception handler");
      } catch (InvocationTargetException e) { failure.set("threw " + e.getCause()); }
      catch (Throwable e) { failure.set("could not run: " + e); }
      finally { Probe.end(); }
    }, "witness");
    thread.setDaemon(true); thread.start();
    try { thread.join(TIMEOUT_MS); }
    catch (InterruptedException e) { Thread.currentThread().interrupt(); return new Result("interrupted", List.of()); }
    if (thread.isAlive()) return new Result("did not finish in " + TIMEOUT_MS / 1000 + " s", List.of());
    return new Result(failure.get(), session.seen(), value.get());
  }

  private static Set<Class<?>> resolve(Set<String> names, ClassLoader loader) throws ClassNotFoundException {
    var out = new HashSet<Class<?>>();
    for (String name : names) out.add(Class.forName(name.replace('/', '.'), false, loader));
    return Set.copyOf(out);
  }
  private static URL[] urls(List<Path> paths) throws MalformedURLException {
    URL[] urls = new URL[paths.size()];
    for (int i = 0; i < urls.length; i++) urls[i] = paths.get(i).toUri().toURL();
    return urls;
  }

  private static final class Loader extends URLClassLoader {
    private final Map<String, Map<String, Integer>> slots;
    private final Options options;
    private final ClassLoader hierarchy;
    Loader(URL[] urls, Map<String, Map<String, Integer>> slots, Options options, ClassLoader hierarchy) {
      super(urls, ClassLoader.getPlatformClassLoader()); this.slots = slots; this.options = options; this.hierarchy = hierarchy;
    }
    @Override protected Class<?> loadClass(String name, boolean resolve) throws ClassNotFoundException {
      if (name.equals("achates.evidence.Probe")) return Probe.class;
      return super.loadClass(name, resolve);
    }
    @Override protected Class<?> findClass(String name) throws ClassNotFoundException {
      boolean calls = options.classes().contains(name);
      Map<String, Integer> mine = slots.getOrDefault(name, Map.of());
      if (mine.isEmpty() && !calls) return super.findClass(name);
      try (InputStream in = getResourceAsStream(name.replace('.', '/') + ".class")) {
        if (in == null) throw new ClassNotFoundException(name);
        byte[] woven = Weave.weave(in.readAllBytes(), mine, calls, hierarchy);
        return defineClass(name, woven, 0, woven.length);
      } catch (IOException e) { throw new ClassNotFoundException(name, e); }
    }
  }
}
