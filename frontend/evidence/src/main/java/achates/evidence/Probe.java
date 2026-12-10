package achates.evidence;

import achates.jvmrun.HeapMonitor;
import java.lang.reflect.Array;
import java.util.*;
import java.util.regex.*;

/** Per-thread activation attribution, with a separate overlap token for every fixture call. */
public final class Probe {
  private Probe() {}
  private static final ThreadLocal<Session> CURRENT = new ThreadLocal<>();
  private static final Pattern RULE = Pattern.compile("^rule (\\d):");
  private static final Pattern SHARING = Pattern.compile("^rule 1: (\\S+) is the array ");
  private static final Pattern CALL_CHANGE = Pattern.compile("^rule 5: (\\S+) changed in an object shared by call arguments$");
  private static final Pattern ROOT = Pattern.compile("^(?:arg(\\d+)|result)");
  private static final Pattern STEP = Pattern.compile("\\[(\\d+)\\]|\\.([\\w$]+)");

  private record Token(int slot, List<Integer> active, HeapMonitor.CallOverlap overlap,
      Map<Integer, Set<Object>> entries) {}

  static final class Session {
    private final List<MonitorRun.Target> targets;
    private final MonitorRun.Mode mode;
    private final int[] depth, activations;
    private final HeapMonitor[] open;
    private final Object[][] args;
    private final List<IdentityHashMap<Object, Integer>> atEntry = new ArrayList<>();
    private final List<Set<Object>> sharedAtEntry = new ArrayList<>();
    private final List<List<String>> entryText = new ArrayList<>(), findings = new ArrayList<>(), statics = new ArrayList<>();
    private final List<SortedSet<Integer>> rules = new ArrayList<>();
    private final boolean[] changed;
    private List<Class<?>> classes = List.of();
    private Set<Class<?>> owned = Set.of(), values = Set.of();
    private final List<Token> stack = new ArrayList<>();
    private boolean balanced = true;

    Session(List<MonitorRun.Target> targets, MonitorRun.Mode mode) {
      this.targets = targets; this.mode = mode;
      depth = new int[targets.size()]; activations = new int[targets.size()];
      open = new HeapMonitor[targets.size()]; args = new Object[targets.size()][]; changed = new boolean[targets.size()];
      for (int i = 0; i < targets.size(); i++) {
        atEntry.add(new IdentityHashMap<>()); entryText.add(List.of()); findings.add(new ArrayList<>());
        sharedAtEntry.add(Set.of());
        rules.add(new TreeSet<>()); statics.add(List.of());
      }
    }

    void configure(List<Class<?>> classes, Set<Class<?>> owned, Set<Class<?>> values) {
      this.classes = List.copyOf(classes); this.owned = owned; this.values = values;
    }

    Token open(int slot, Class<?> owner, Object[] arguments) {
      var active = new ArrayList<Integer>();
      if (mode == MonitorRun.Mode.MONITOR) {
        for (int i = 0; i < depth.length; i++) if (depth[i] > 0) active.add(i);
      }
      var overlap = active.isEmpty() ? null : HeapMonitor.callEntry(arguments, owned);
      // Retain the baselines of activations already open at call entry, before this
      // method opens its own activation or replaces a prior activation's baseline.
      var entries = new HashMap<Integer, Set<Object>>();
      for (int i : active) if (depth[i] > 0) entries.put(i, sharedAtEntry.get(i));
      if (slot >= 0 && depth[slot]++ == 0) {
        if (mode == MonitorRun.Mode.STATIC_WRITE) statics.set(slot, StaticState.snapshot(classes));
        if (mode == MonitorRun.Mode.MONITOR) {
          args[slot] = arguments; atEntry.set(slot, reach(arguments, null));
          sharedAtEntry.set(slot, entrySharing(atEntry.get(slot)));
          var writes = targets.get(slot).writes();
          entryText.set(slot, HeapMonitor.before(arguments, owner, writes, owned, values).after(null));
          open[slot] = HeapMonitor.before(arguments, owner, writes, owned, values);
        }
      }
      var token = new Token(slot, List.copyOf(active), overlap, Map.copyOf(entries));
      stack.add(token);
      return token;
    }

    void close(Token token, Object result) {
      if (stack.isEmpty() || stack.get(stack.size() - 1) != token) {
        balanced = false;
        return;
      }
      if (token.overlap() != null) {
        for (String finding : token.overlap().after()) for (int slot : token.active()) add(slot, finding);
      }
      stack.remove(stack.size() - 1);
      int slot = token.slot();
      if (slot < 0 || --depth[slot] != 0) return;
      activations[slot]++;
      if (mode == MonitorRun.Mode.STATIC_WRITE) changed[slot] |= !statics.get(slot).equals(StaticState.snapshot(classes));
      if (mode == MonitorRun.Mode.MONITOR) {
        var before = atEntry.get(slot); var now = reach(args[slot], result);
        for (String finding : open[slot].after(result)) {
          if (!entryText.get(slot).contains(finding) && !already(finding, args[slot], result, before, now)) add(slot, finding);
        }
        open[slot] = null; args[slot] = null;
      }
    }

    /** Exception handlers observe the unwind before their body can modify anything else. Constructor delegation cannot have its own JVM handler. */
    void unwind(Token parent) {
      int index = -1;
      for (int i = stack.size() - 1; i >= 0; i--) if (stack.get(i) == parent) { index = i; break; }
      if (index < 0) { balanced = false; return; }
      while (stack.size() > index + 1) close(stack.get(stack.size() - 1), null);
    }

    private void add(int slot, String finding) {
      Matcher callChange = CALL_CHANGE.matcher(finding);
      if (callChange.matches()) {
        // Check (5) is credited while the closing call is still on the stack. Use its entry
        // object's identity: the call may have rebound an ancestor of the reported cell.
        Token call = stack.getLast();
        Object object = call.overlap().objectAtEntry(callChange.group(1));
        var entry = call.entries().get(slot);
        if (entry == null) throw new IllegalStateException("call finding has no active activation at entry");
        // A fresh descendant stored below an input already shared at activation entry
        // can overlap solely because of the witness's alias. Require a forest at entry
        // before crediting any call overlap to this activation.
        if (object == null || !entry.isEmpty()) return;
      }
      findings.get(slot).add(finding);
      Matcher matcher = RULE.matcher(finding);
      if (matcher.find()) rules.get(slot).add(Integer.parseInt(matcher.group(1)));
    }

    private static boolean already(String finding, Object[] args, Object result, IdentityHashMap<Object, Integer> before, IdentityHashMap<Object, Integer> now) {
      Matcher matcher = SHARING.matcher(finding);
      if (!matcher.find()) return false;
      Object object = resolve(matcher.group(1), args, result);
      return object == null || now.getOrDefault(object, 0) <= before.getOrDefault(object, 0);
    }

    private static Object resolve(String path, Object[] args, Object result) {
      Matcher root = ROOT.matcher(path);
      if (!root.find()) return null;
      Object object = root.group(1) == null ? result : args[Integer.parseInt(root.group(1))];
      int offset = root.end(); Matcher step = STEP.matcher(path);
      while (offset < path.length()) {
        step.region(offset, path.length());
        if (!step.lookingAt() || object == null) return null;
        if (step.group(1) != null) object = Array.get(object, Integer.parseInt(step.group(1)));
        else {
          try { object = StaticState.read(object.getClass().getDeclaredField(step.group(2)), object); }
          catch (NoSuchFieldException e) { return null; }
        }
        offset = step.end();
      }
      return object;
    }

    private boolean tracked(Object object) { return object != null && (object.getClass().isArray() || owned.contains(object.getClass())); }

    /** Descendants of a pre-existing shared root/edge are shared too, even when expanded only once by reach. */
    private Set<Object> entrySharing(IdentityHashMap<Object, Integer> before) {
      Object[] repeated = before.entrySet().stream().filter(e -> e.getValue() >= 2).map(Map.Entry::getKey).toArray();
      var shared = Collections.newSetFromMap(new IdentityHashMap<Object, Boolean>());
      if (repeated.length > 0) shared.addAll(reach(repeated, null).keySet());
      return Collections.unmodifiableSet(shared);
    }

    /** Counts roots and reference edges by identity, expanding each object's children only once. */
    private IdentityHashMap<Object, Integer> reach(Object[] arguments, Object result) {
      var count = new IdentityHashMap<Object, Integer>(); var stack = new ArrayList<Object>();
      for (Object arg : arguments) root(arg, count, stack);
      root(result, count, stack);
      while (!stack.isEmpty()) {
        Object object = stack.remove(stack.size() - 1);
        if (object instanceof Object[] row) for (Object element : row) root(element, count, stack);
        else if (owned.contains(object.getClass())) {
          for (var field : StaticState.fields(object.getClass(), false)) if (!field.getType().isPrimitive()) root(StaticState.read(field, object), count, stack);
        }
      }
      return count;
    }
    private void root(Object object, IdentityHashMap<Object, Integer> count, List<Object> stack) {
      if (tracked(object) && count.merge(object, 1, Integer::sum) == 1) stack.add(object);
    }

    boolean complete() { return balanced && stack.isEmpty() && Arrays.stream(depth).allMatch(d -> d == 0); }
    List<MonitorRun.Seen> seen() {
      var seen = new ArrayList<MonitorRun.Seen>();
      for (int i = 0; i < targets.size(); i++) seen.add(new MonitorRun.Seen(targets.get(i), activations[i], List.copyOf(rules.get(i)), List.copyOf(findings.get(i)), changed[i]));
      return List.copyOf(seen);
    }
  }

  static void begin(Session session) { CURRENT.set(session); }
  static void end() { CURRENT.remove(); }

  /** Called before a fixture method, with the receiver first except for a constructor's fresh receiver. */
  public static Object open(int slot, Class<?> owner, Object[] args) {
    Session session = CURRENT.get();
    return session == null ? null : session.open(slot, owner, args);
  }
  /** Called on either return or throw; a constructor's successful return supplies its new receiver. */
  public static void close(Object token, Object result) {
    Session session = CURRENT.get();
    if (session != null && token instanceof Token call) session.close(call, result);
  }

  /** Called at a fixture exception handler, before it resumes user code. */
  public static void unwind(Object token) {
    Session session = CURRENT.get();
    if (session != null && token instanceof Token call) session.unwind(call);
  }
}
