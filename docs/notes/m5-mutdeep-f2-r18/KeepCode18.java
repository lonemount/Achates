// P49 (architect, 2026-10-13; decision "M5-mutdeep-f2, round 18's form", item 2): check K (c)'s keep half, round 11's KeepCode11.java with
// F39 repaired: the set of nest-hashed classes, which decides which classes are outside the nests and so whose methods are M, is no longer
// read from B's source text (KeepCode11.nests(Path src), two regular expressions over the checkout's CLI sources, is gone, and so is the
// checkout argument); it comes from the one reader, nests18.py, run on main's CLI jar with the declared list, as the listing (refs18.py,
// which imports it) and K (a) (KeyCode18.java, which runs it) take it. Nothing else of KeepCode11 changes: M is found by rule from the
// bytecode (every method of a class outside the nest-hashed classes whose code builds a key, new achates/verify/CacheKey, reads one,
// MemoCache.get, or keeps one, MemoCache.put, and every method of the same class such a method calls, transitively); M of A and M of B
// must have the same methods, each with the same instructions (opcode and operands with the constants they name, not line numbers,
// frames or local variable names). A crash is a stop, exit 2 (N77).
//   java --class-path '<install>/lib/asm-9.10.1.jar:<install>/lib/asm-tree-9.10.1.jar:<install>/lib/asm-util-9.10.1.jar' \
//        docs/notes/m5-mutdeep-f2-r18/KeepCode18.java <A: main's install lib> <B: the branch's install lib> <declared: X,Y,...> <nests18.py>
// Exit 0 when M agrees; 1 with each difference; 2 on a stop (the reader's, or a crash).
import java.io.InputStream;
import java.nio.file.*;
import java.util.*;
import java.util.regex.*;
import java.util.stream.Stream;
import java.util.zip.*;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.tree.*;

public class KeepCode18 {
  public static void main(String[] args) {
    try {
      run(args);
    } catch (Throwable t) {   // N77: a crash is a stop
      System.out.println("STOP: K (c)'s keep half failed: " + t);
      System.exit(2);
    }
  }

  static void run(String[] args) throws Exception {
    Path a = Path.of(args[0]), b = Path.of(args[1]);
    String declared = args[2];
    Path reader = Path.of(args[3]);
    List<String> stops = new ArrayList<>();
    Set<String> nests = Reader18k.read(reader, cliJar(a), declared, stops);
    if (!stops.isEmpty()) {
      for (String s : stops) System.out.println("STOP: " + s);
      System.exit(2);
    }
    System.out.println("nest-hashed CLI classes, from main's compiled code by the one reader (" + reader.getFileName() + "): " + nests);
    Map<String, List<String>> ma = keepMethods(cliJar(a), nests), mb = keepMethods(cliJar(b), nests);
    System.out.println("M, by rule, in B: " + mb.keySet());
    int d = 0;
    SortedSet<String> names = new TreeSet<>(ma.keySet());
    names.addAll(mb.keySet());
    for (String n : names) {
      if (!ma.containsKey(n) || !mb.containsKey(n)) {
        System.out.println("DIFF " + n + ": only in " + (ma.containsKey(n) ? "A" : "B"));
        d++;
      } else if (!ma.get(n).equals(mb.get(n))) {
        List<String> x = ma.get(n), y = mb.get(n);
        int i = 0;
        while (i < Math.min(x.size(), y.size()) && x.get(i).equals(y.get(i))) i++;
        System.out.println("DIFF " + n + ": instruction " + i + ": A " + (i < x.size() ? x.get(i) : "(end)") + " | B " + (i < y.size() ? y.get(i) : "(end)"));
        d++;
      } else {
        System.out.println("same " + n + " (" + mb.get(n).size() + " instructions)");
      }
    }
    System.out.println(d == 0 ? "K (c), keep code: the same" : "K (c), keep code: " + d + " differences");
    System.exit(d == 0 ? 0 : 1);
  }

  static Path cliJar(Path lib) throws Exception {
    try (Stream<Path> s = Files.list(lib)) {
      List<Path> found = s.filter(p -> p.getFileName().toString().matches("cli-[^/]*\\.jar")).toList();
      if (found.size() != 1) throw new IllegalStateException(found.size() + " jars named cli-<v>.jar in " + lib);
      return found.get(0);
    }
  }

  /** The methods of M, "class.name+desc", each with its instructions as text. */
  static Map<String, List<String>> keepMethods(Path jar, Set<String> nests) throws Exception {
    Pattern hashed = Pattern.compile("achates/cli/(" + String.join("|", nests) + ")(\\$.*)?");
    Map<String, ClassNode> classes = new TreeMap<>();
    try (ZipFile z = new ZipFile(jar.toFile())) {
      for (ZipEntry e : Collections.list(z.entries())) {
        if (!e.getName().endsWith(".class")) continue;
        try (InputStream in = z.getInputStream(e)) {
          ClassNode c = new ClassNode();
          new ClassReader(in.readAllBytes()).accept(c, ClassReader.SKIP_DEBUG | ClassReader.SKIP_FRAMES);
          if (!hashed.matcher(c.name).matches()) classes.put(c.name, c);
        }
      }
    }
    Map<String, List<String>> out = new TreeMap<>();
    for (ClassNode c : classes.values()) {
      Map<String, MethodNode> byId = new HashMap<>();
      for (MethodNode m : c.methods) byId.put(m.name + m.desc, m);
      Deque<String> todo = new ArrayDeque<>();
      for (MethodNode m : c.methods) if (touchesStore(m)) todo.add(m.name + m.desc);
      Set<String> seen = new TreeSet<>();
      while (!todo.isEmpty()) {
        String id = todo.pop();
        if (!seen.add(id)) continue;
        for (AbstractInsnNode i : byId.get(id).instructions) {
          if (i instanceof MethodInsnNode mi && mi.owner.equals(c.name) && byId.containsKey(mi.name + mi.desc)) todo.add(mi.name + mi.desc);
        }
      }
      for (String id : seen) out.put(c.name.replace('/', '.') + "." + id, text(byId.get(id)));
    }
    return out;
  }

  static boolean touchesStore(MethodNode m) {
    for (AbstractInsnNode i : m.instructions) {
      if (i instanceof TypeInsnNode t && t.getOpcode() == org.objectweb.asm.Opcodes.NEW && t.desc.equals("achates/verify/CacheKey")) return true;
      if (i instanceof MethodInsnNode mi && mi.owner.equals("achates/verify/MemoCache") && (mi.name.equals("get") || mi.name.equals("put"))) return true;
    }
    return false;
  }

  /** Each instruction as its opcode and operands; labels as their index among the labels, so that only the code is compared. */
  static List<String> text(MethodNode m) {
    Map<LabelNode, Integer> labels = new HashMap<>();
    for (AbstractInsnNode i : m.instructions) if (i instanceof LabelNode l) labels.put(l, labels.size());
    List<String> out = new ArrayList<>();
    for (AbstractInsnNode i : m.instructions) {
      String s = switch (i) {
        case LabelNode l -> "L" + labels.get(l);
        case LineNumberNode n -> null;
        case FrameNode f -> null;
        case InsnNode n -> op(n);
        case IntInsnNode n -> op(n) + " " + n.operand;
        case VarInsnNode n -> op(n) + " " + n.var;
        case TypeInsnNode n -> op(n) + " " + n.desc;
        case FieldInsnNode n -> op(n) + " " + n.owner + "." + n.name + ":" + n.desc;
        case MethodInsnNode n -> op(n) + " " + n.owner + "." + n.name + n.desc;
        case InvokeDynamicInsnNode n -> op(n) + " " + n.name + n.desc + " " + n.bsm + " " + Arrays.deepToString(n.bsmArgs);
        case JumpInsnNode n -> op(n) + " L" + labels.get(n.label);
        case LdcInsnNode n -> op(n) + " " + (n.cst instanceof String str ? "\"" + str + "\"" : n.cst + " (" + n.cst.getClass().getSimpleName() + ")");
        case IincInsnNode n -> op(n) + " " + n.var + " " + n.incr;
        case TableSwitchInsnNode n -> op(n) + " " + n.min + ".." + n.max + " L" + labels.get(n.dflt) + " " + n.labels.stream().map(x -> "L" + labels.get(x)).toList();
        case LookupSwitchInsnNode n -> op(n) + " " + n.keys + " L" + labels.get(n.dflt) + " " + n.labels.stream().map(x -> "L" + labels.get(x)).toList();
        case MultiANewArrayInsnNode n -> op(n) + " " + n.desc + " " + n.dims;
        default -> "? " + i.getClass().getSimpleName();
      };
      if (s != null) out.add(s);
    }
    for (TryCatchBlockNode t : m.tryCatchBlocks) out.add("try L" + labels.get(t.start) + " L" + labels.get(t.end) + " L" + labels.get(t.handler) + " " + t.type);
    return out;
  }

  static String op(AbstractInsnNode i) {
    return org.objectweb.asm.util.Printer.OPCODES.length > 0 ? org.objectweb.asm.util.Printer.OPCODES[i.getOpcode()] : Integer.toString(i.getOpcode());
  }
}

/** The call of the one reader: python3 -B nests18.py <main's CLI jar> <declared list>; "nests: X Y Z" on exit 0, else its STOP lines. */
class Reader18k {
  static Set<String> read(Path reader, Path cliA, String declared, List<String> stops) throws Exception {
    Process p = new ProcessBuilder("python3", "-B", reader.toString(), cliA.toString(), declared).redirectErrorStream(true).start();
    List<String> lines = new ArrayList<>(List.of(new String(p.getInputStream().readAllBytes(), "UTF-8").split("\n")));
    int rc = p.waitFor();
    Set<String> out = new TreeSet<>();
    for (String ln : lines) {
      if (ln.startsWith("nests: ")) out.addAll(Arrays.asList(ln.substring(7).trim().split(" ")));
      else if (ln.startsWith("STOP: ")) stops.add("the reader: " + ln.substring(6));
    }
    if (rc != 0 && stops.isEmpty()) stops.add("the reader exited " + rc + " with no STOP line: " + String.join(" | ", lines));
    if (rc == 0 && out.isEmpty()) stops.add("the reader exited 0 and named no nest");
    return out;
  }
}
