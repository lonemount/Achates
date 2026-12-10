package review;

import achates.fixture.Assembler;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.lang.invoke.MethodHandle;
import java.lang.invoke.MethodHandles;
import java.lang.reflect.Array;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.math.BigInteger;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.HexFormat;
import java.util.IdentityHashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.function.Supplier;
import java.util.zip.CRC32;
import javax.tools.JavaCompiler;
import javax.tools.ToolProvider;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.ConstantDynamic;
import org.objectweb.asm.Handle;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FieldInsnNode;
import org.objectweb.asm.tree.FieldNode;
import org.objectweb.asm.tree.IntInsnNode;
import org.objectweb.asm.tree.JumpInsnNode;
import org.objectweb.asm.tree.LabelNode;
import org.objectweb.asm.tree.LdcInsnNode;
import org.objectweb.asm.tree.LookupSwitchInsnNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.MultiANewArrayInsnNode;
import org.objectweb.asm.tree.TableSwitchInsnNode;
import org.objectweb.asm.tree.TypeInsnNode;

/**
 * Review M5-T1a, step 0, rounds 1 to 6: the probes of this set against a second reading of "Task 1: the design" (plan/M5-tasks.md,
 * D1 to D5, as redesigned a fifth time at decision "M5-T1a, the operator's sixth round and the fifth redesign", with M5-T1-f2's
 * reader rules CF1 to CF4) and against the pinned JVM. Written from the design text and the JVMS alone; there is no implementation
 * yet.
 *
 * <p>For each group of probes (a class path) it prints the class files that the reader's rules refuse (round 4: CF1, a
 * {@code CONSTANT_Utf8} entry that is not the standard modified UTF-8 of the string ASM's {@code ClassReader} decodes from it; CF2,
 * two fields or two methods with one name and descriptor; round 5: CF4, an attribute named in JVMS Table 4.7-B in a class file
 * whose version, major and minor, is below the one where the table first defines it, in any attributes table), and for each probe
 * class with a method {@code f()} (the read a lifted method makes):
 * <ul>
 *   <li>CF3: the run stops before D1 when the reader's class file or D's is one of those (the probe's own class path; the group
 *       line says which other probes share the group);
 *   <li>D1: the field that the first {@code getstatic} of {@code f} resolves to by JVMS 5.4.3.2 over the probe's classes and the
 *       JDK, by the names as ASM decodes them, and whether it is accessible from the reader by 5.4.4, nestmates included (a
 *       NestHost counts only when the host's NestMembers lists the class, in the same package; round 4: the line gives both
 *       class-file versions when either is below 55, where the pinned JVM does not read the two attributes; round 5: when the
 *       nest host is a third class, neither the reader nor D, the line says so, and the next line says whether the JVM loads it
 *       over the probe's classes); and, when the
 *       reader's or D's class file holds a name whose bytes are not the modified UTF-8 that its decoded string encodes to (round 3),
 *       those bytes. That line is the JVMS's reading, kept as the contrast since round 6. The form's D1 is the next line, "D1 link"
 *       (the fifth redesign, "Loaded before the read"): the getstatic is linked as docs/ir-spec.md L19 links a call, in its strict
 *       form. The reference names D (the field is looked for in the class the instruction names and nowhere else), D is public or
 *       in the reader's package, and F is public, or protected or package-private with D in the reader's package, or private with
 *       the reader D itself; no nest attribute and no supertype is read. A reference to a class that is not analysed is
 *       UNSUPPORTED_INSN:getstatic, as before;
 *   <li>D2: the clauses on the declaring class D (a class, superclass {@code java/lang/Object}, no superinterface) and the field F,
 *       and the scan: no method of D not named {@code <clinit>} has a {@code putstatic} with F's name and descriptor, whatever class
 *       it names;
 *   <li>D3: the grammar on every method of D named {@code <clinit>}, whatever its descriptor and flags; a method of the name with no
 *       code; {@code wide} (read from the code bytes, since ASM hides it); the counts (constant pushes, none negative); the
 *       elements each allocation creates, summed exactly (beside the first form's sum of counts); the frame;
 *   <li>D4: round 6 (R5-N2): a D whose major version is 50 is refused before D4 defines it (the lines that follow are the
 *       pinned JVM's, kept as the contrast); on a fresh thread of 8 MiB, D defined from its bytes in a loader that holds D alone (its parent the platform loader;
 *       asked for any other name it gives what the platform loader gives, or nothing, and records the name), initialized, and F
 *       read by {@code findStaticGetter} on a private lookup in D; a {@code VirtualMachineError} is a failure of the tool, another
 *       throwable of the initialization or of the read a refusal; twice, each time in a fresh loader; then once over the probe's
 *       classes (the first redesign's loader), printed only when it differs; core reflection by name alone (the first form's
 *       reading) when it differs;
 *   <li>D5: the walk from the value itself, by identity: a null value, null elements, arrays reached more than once, the leaves
 *       of the value as a tree; a value of a primitive type, a scalar constant; and two fields of D that name one array; round 4
 *       (R3-N2): D's name and F's name must be ones the IR can write (docs/ir-spec.md 2.2 for each part of the class name and for
 *       a field name, and no unpaired surrogate);
 *   <li>the form's verdict, the first of D1 to D5 that refuses, or "IN for N &gt;= E" with E the elements created;
 *   <li>JVM: what {@code f()} does in a fresh loader over the probe's classes, twice; and f(), reset(), f() for a class with a
 *       {@code reset()}. Round 6: f() once more in a loader that records every name the JVM asks it for, from the moment the
 *       reader's class is loaded, linked and initialized to the end of f(): the classes the read itself makes the JVM load. A read
 *       that D1 links may ask for D and java.lang.Object only (D4 has defined both); a line names any other, and for a read that
 *       D1 does not link, the contrast, the names beyond the reference's class and Object. The group line counts them.
 * </ul>
 * Usage: {@code Probe5 <set dir> [--deep]}; {@code Probe5 --frame} (run.sh runs it under -Xint and -Xcomp: F3); {@code Probe5
 * --chain iface|super <n> [<warm> <warm n>] [topdown]} (round 2's F6: D's supertypes in a chain of n, extracted on the fresh
 * thread D alone, then over the class path, after {@code warm} extractions of chains of {@code warm n} over the class path;
 * {@code topdown}: round 2's tried repair, the over-path loader defining supertypes first, kept for M5-T1-f1); {@code Probe5 --env
 * <dir>} (rounds 3 and 4: the lifter's JVM options against D4's check before first use, since round 4 every input argument on a
 * closed list; writes two classes into {@code dir}, which run.sh then puts on {@code -Xbootclasspath/a}).
 */
public final class Probe5 implements Opcodes {
  private static final List<String> FILES = List.of("Baseline.java", "MultiProduct.asm", "ClinitNotStatic.asm", "DupNames.asm", "NullTop.asm",
      "ResolveOrder.asm", "PrivateRead.asm", "SuperIface.asm", "ResetV52.asm", "MissingType.asm", "SharedRows.java",
      "Counts2.asm", "Clinits2.asm", "Writes2.asm", "Values2.asm", "Loader3.asm", "Scalars3.asm");
  private static final String GENERATED = "(generated)";
  private static final String GENERATED2 = "(generated, round 2)";
  private static final String GENERATED3 = "(generated, round 3)";
  private static final String GENERATED4 = "(generated, round 4)";
  private static final String GENERATED5 = "(generated, round 5)";
  private static final String JAVAC5 = "(javac, round 5: HfOuter.java, then HfBase.java alone)";
  private static final String GENERATED6 = "(generated, round 6)";
  private static final String JAVAC6 = "(javac, round 6: S6.java, then S6D.java alone)";
  /** Round 6: the reads of a group, D1 linked or not, and the names beyond D and Object that each made the JVM ask for. */
  private static int linkedReads;
  private static final List<String> LINKED_EXTRA = new ArrayList<>();
  /**
   * Round 4 (R3-N1): the closed list of D4's check before first use, as this reading writes it from the launchers that
   * the third redesign's evidence measured (its section 8), and the set's own modes (-Xint, -Xcomp, -Xbatch). An argument is on it when
   * it equals an entry, or starts with an entry that ends with '=' or is -Xss / -Xmx. M5-T1a's text writes its own.
   */
  private static final List<String> ARG_LIST = List.of("-XX:-UsePerfData", "-XX:+UseSerialGC", "-XX:TieredStopAtLevel=",
      "-XX:ActiveProcessorCount=", "-Xss", "-Xmx", "-Dinputs=", "-Dsteps=", "-Xint", "-Xcomp", "-Xbatch");
  private static final int BIG_LOCALS = 60000;
  private static final int BIG_STACK = 50000;
  /** D4's fresh thread: "Its stack size is set to 8 MiB". */
  private static final long STACK = 8L << 20;
  /** The caller's thread in the frame and chain runs, as round 1's. */
  private static final long CALLER = 1L << 20;
  /** D4 is run here only when D3's element count is at most this (it is run for classes D3 puts outside too, as evidence). */
  private static final BigInteger D4_LIMIT = BigInteger.valueOf(10_000_000);

  private Probe5() {}

  public static void main(String[] args) throws Exception {
    if (args.length > 0 && args[0].equals("--frame")) {
      frame();
      return;
    }
    if (args.length > 0 && args[0].equals("--chain")) {
      chain(args[1], Integer.parseInt(args[2]), args.length > 3 ? Integer.parseInt(args[3]) : 0, args.length > 4 ? Integer.parseInt(args[4]) : 0,
          args.length > 5 && args[5].equals("topdown"));
      return;
    }
    if (args.length > 0 && args[0].equals("--env")) {
      env(Path.of(args[1]));
      return;
    }
    if (args.length > 0 && args[0].equals("--l32")) {
      l32(Path.of(args[1]));
      return;
    }
    Path set = Path.of(args[0]);
    boolean deep = args.length > 1 && args[1].equals("--deep");
    Map<String, Map<String, byte[]>> probes = new LinkedHashMap<>();
    for (String f : FILES) {
      String text = Files.readString(set.resolve(f), StandardCharsets.UTF_8);
      probes.put(f, f.endsWith(".asm") ? Assembler.assemble(text) : javac(f, text));
    }
    probes.put(GENERATED, generated());
    probes.put(GENERATED2, generated2());
    probes.put(GENERATED3, generated3());
    probes.put(GENERATED4, generated4());
    probes.put(GENERATED5, generated5());
    probes.put(JAVAC5, javac5());
    probes.put(GENERATED6, generated6());
    probes.put(JAVAC6, javac6());
    System.out.println("D4's check before first use (round 4: every input argument on a closed list), in this JVM: " + argCheck());
    for (Map.Entry<String, Map<String, byte[]>> p : probes.entrySet()) {
      System.out.println("== " + p.getKey());
      Map<String, ClassNode> nodes = new LinkedHashMap<>();
      p.getValue().forEach((n, b) -> nodes.put(n, node(b)));
      List<String> stops = new ArrayList<>();
      p.getValue().forEach((n, b) -> {
        String why = cf(b);
        if (why != null) {
          stops.add(n + " (" + why + ")");
        }
      });
      if (!stops.isEmpty()) {
        System.out.println("CF (the reader's rule, M5-T1-f2): a run whose class path holds any of these stops: " + String.join("; ", stops));
      }
      linkedReads = 0;
      LINKED_EXTRA.clear();
      for (ClassNode c : nodes.values()) {
        MethodNode f = method(c, "f");
        if (f != null) {
          probe(c, f, nodes, p.getValue(), deep);
        }
      }
      if (linkedReads > 0) {
        System.out.println("(round 6) the reads of this group that D1 links: " + linkedReads + "; at " + (LINKED_EXTRA.isEmpty() ? "each" : "each but "
            + String.join(", ", LINKED_EXTRA)) + " the JVM's read asks the probe's loader for no class but D and java.lang.Object");
      }
      for (ClassNode c : nodes.values()) {
        if (method(c, "reset") != null && method(c, "f") != null) {
          Loader l = new Loader(p.getValue());
          System.out.println(simple(c.name) + ": JVM f() " + call(l, c.name, "f") + ", reset() " + call(l, c.name, "reset") + ", f() " + call(l, c.name, "f"));
        }
      }
      if (p.getKey().equals(GENERATED)) {
        narrow(p.getValue());
      }
    }
    old45();
  }

  // ---- one probe ---------------------------------------------------------------------------------------------------

  private static void probe(ClassNode reader, MethodNode f, Map<String, ClassNode> nodes, Map<String, byte[]> bytes, boolean deep) {
    String who = simple(reader.name);
    FieldInsnNode get = null;
    for (AbstractInsnNode i : f.instructions) {
      if (i.getOpcode() == GETSTATIC) {
        get = (FieldInsnNode) i;
        break;
      }
    }
    if (get == null) {
      System.out.println(who + ": f() reads no static field");
      return;
    }
    String ref = get.owner + "." + esc(get.name) + ":" + get.desc;
    String[] resolved = resolve(get.owner, get.name, get.desc, nodes);
    List<String> verdict = new ArrayList<>();
    // Round 4: CF3. The reader's class file, or D's, that the reader's rule refuses stops the run before D1.
    String stop = cf(bytes.get(reader.name)) == null ? null : reader.name;
    if (stop == null && resolved != null && !resolved[0].equals(reader.name) && cf(bytes.get(resolved[0])) != null) {
      stop = resolved[0];
    }
    String odd = nonCanonical(bytes.get(reader.name));
    if (odd != null) {
      System.out.println(who + ": D1 the reader's class file " + odd);
    }
    if (resolved == null) {
      System.out.println(who + ": D1 getstatic " + ref + " resolves to nothing");
      System.out.println(who + ": D1 link (the fifth redesign, L19's strict form): " + link(reader, get, nodes));
      verdict.add("REFUSED at D1 (no such field)");
    } else {
      ClassNode d = classNode(resolved[0], nodes);
      FieldNode fd = field(d, get.name, get.desc);
      String access = access(reader, d, fd, nodes);
      boolean analysed = nodes.containsKey(d.name);
      FieldInsnNode gi = get;
      long twins = d.fields.stream().filter(x -> x.name.equals(gi.name) && x.desc.equals(gi.desc)).count();
      System.out.println(who + ": D1 getstatic " + ref + " resolves to " + resolved[0] + "." + esc(get.name) + ":" + get.desc + " ("
          + ((d.access & ACC_INTERFACE) != 0 ? "an interface" : "a class") + (analysed ? ", analysed" : ", platform") + "; " + access + ")"
          + (twins > 1 ? "; D declares " + twins + " fields that ASM reads as " + esc(get.name) + ":" + get.desc : ""));
      if (access.contains("a third class")) {
        String h = nestHost(reader, nodes);
        System.out.println(who + ": D1's nest host " + h + " in the JVM, over the probe's classes: " + load(new Loader(bytes), h));
      }
      if (!d.name.equals(reader.name) && analysed && (odd = nonCanonical(bytes.get(d.name))) != null) {
        System.out.println(who + ": D1 D's class file " + odd);
      }
      // Round 6: the form's D1 is the link (the fifth redesign); the line above is the JVMS's reading, the contrast.
      String link = link(reader, get, nodes);
      System.out.println(who + ": D1 link (the fifth redesign, L19's strict form): " + link);
      if (!nodes.containsKey(get.owner)) {
        verdict.add("UNSUPPORTED_INSN:getstatic at D1 (not an analysed class)");
      } else if (!link.startsWith("linked")) {
        verdict.add("REFUSED at D1 (" + (access.contains("NOT accessible") ? "not accessible" : link) + ")");
      }
      String d2 = d2(d, fd);
      System.out.println(who + ": D2 " + d2);
      if (!d2.equals("holds")) {
        verdict.add("OUTSIDE at D2 (" + d2.substring("refuses: ".length()) + ")");
      }
      D3 r = d3(d, bytes.getOrDefault(d.name, null));
      System.out.println(who + ": D3 " + r.text);
      if (!r.in) {
        verdict.add("OUTSIDE at D3 (" + r.reasons + ")");
      }
      if (r.elements.compareTo(D4_LIMIT) > 0) {
        System.out.println(who + ": D4 not run here: D3 counts " + r.elements + " elements");
      } else if (d.name.equals("review/BigFrame") || d.name.equals("review/MaxFrame")) {
        System.out.println(who + ": D4 see the --frame lines (two JVMs, interpreted and compiled, the caller at two depths)");
        verdict.add("see the --frame lines");
      } else if (!analysed) {
        System.out.println(who + ": D4 not run: D is not an analysed class");
      } else {
        List<String[]> arrays = new ArrayList<>();
        for (FieldNode x : d.fields) {
          if ((x.access & ACC_STATIC) != 0 && (x.access & ACC_FINAL) != 0 && x.desc.startsWith("[") && d2Type(x.desc)) {
            arrays.add(new String[] {x.name, x.desc});
          }
        }
        // Round 6 (R5-N2): a D whose major version is 50 is refused before D4 defines it; the lines below are the pinned JVM's.
        boolean v50 = (d.version & 0xFFFF) == 50;
        if (v50) {
          System.out.println(who + ": D4 refuses D: its class-file version is " + (d.version & 0xFFFF) + "." + (d.version >>> 16) + ", major 50 (R5-N2); the D4 lines below are the pinned JVM's, the contrast");
        }
        Extracted a = extract(bytes, d.name, get.name, get.desc, arrays);
        Extracted b = extract(bytes, d.name, get.name, get.desc, arrays);
        String twice = a.text.equals(b.text) ? a.text + "; the same in a second fresh loader"
            : a.kind.equals(b.kind) && a.kind.equals("value") ? shape(a.value) + "; a DIFFERENT value in a second fresh loader"
            : a.text + "; in a second fresh loader: " + b.text;
        System.out.println(who + ": D4 D alone, on a fresh thread of 8 MiB, by findStaticGetter: " + twice);
        System.out.println(who + ": D4 D alone: the loader was asked for " + (a.asked.isEmpty() ? "no name" : String.join(", ", a.asked)));
        if (d.name.equals("review/SiD")) {
          System.out.println("SiD: after D4 alone, the property review.m5t1a.SiI is \"" + System.getProperty("review.m5t1a.SiI")
              + "\" (it is \"ran\" once SiI's <clinit> has run)");
        }
        Extracted over = extractOver(bytes, d.name, get.name, get.desc, arrays);
        // A value that differs between two loaders D alone (the clock probes) is compared by its kind only.
        if (!over.kind.equals(a.kind) || a.text.equals(b.text) && !over.text.equals(a.text)) {
          System.out.println(who + ": D4 contrast: over the probe's classes (the first redesign's loader): " + describe(over));
        }
        if (a.byName != null && !a.byName.equals(a.text)) {
          System.out.println(who + ": D4 contrast: core reflection by name alone (getDeclaredField) gives " + a.byName);
        }
        String d5 = null;
        if (a.kind.equals("value")) {
          d5 = d5(get.desc, a.value);
          System.out.println(who + ": D5 " + d5);
          String shared = sharedFields(a.fields);
          if (shared != null) {
            System.out.println(who + ": D5 " + shared);
          }
        }
        if (v50) {
          verdict.add("REFUSED at D4 (D's class-file version is " + (d.version & 0xFFFF) + "." + (d.version >>> 16) + ")");
        } else if (a.kind.equals("tool")) {
          verdict.add("a FAILURE OF THE TOOL at D4 (" + a.text + ")");
        } else if (a.kind.equals("refused") || a.kind.equals("read")) {
          verdict.add("REFUSED at D4 (" + a.text + ")");
        } else if (!a.text.equals(b.text)) {
          verdict.add("NOT DETERMINISTIC at D4");
        } else if (d5 != null && d5.startsWith("refuses")) {
          String why = d5.substring("refuses: ".length());
          verdict.add("REFUSED at D5 (" + (why.contains(" (") ? why.substring(0, why.indexOf(" (")) : why) + ")");
        }
        String names = d5Names(d.name, get.name);
        if (names != null) {
          System.out.println(who + ": D5 names (round 4, R3-N2): " + names);
          verdict.add("REFUSED at D5 (" + names + ")");
        }
        if (verdict.isEmpty()) {
          verdict.add("IN for N >= " + r.elements + ", extracted " + a.text);
        }
      }
      if (verdict.isEmpty()) {
        verdict.add("IN for N >= " + r.elements + " (D4 not run here)");
      }
    }
    if (stop != null) {
      verdict.add(0, "the run STOPS before D1 (CF3: " + stop + "'s class file " + cf(bytes.get(stop)) + ")");
    }
    System.out.println(who + ": form: " + verdict.get(0));
    if (reader.name.equals("review/MultiTall") && !deep) {
      System.out.println(who + ": JVM f() not run here (run.sh --deep runs it: about 2^60 arrays)");
      return;
    }
    String one = call(new Loader(bytes), reader.name, "f");
    String two = call(new Loader(bytes), reader.name, "f");
    System.out.println(who + ": JVM f() " + (one.equals(two) ? one : "returns a different value in each of two fresh loaders"));
    // Round 6: the classes that the read itself makes the JVM load. "D" is the class that the reference names (for a read that D1
    // links, the D that D4 defines).
    boolean linked = verdict.stream().noneMatch(v -> v.contains("at D1") || v.startsWith("the run STOPS"));
    List<String> extra = readLoads(bytes, reader.name, get.owner);
    if (extra == null) {
      return;
    }
    if (linked) {
      linkedReads++;
      if (!extra.isEmpty()) {
        LINKED_EXTRA.add(who);
        System.out.println(who + ": JVM the read, which D1 links, makes the JVM ask for " + String.join(", ", extra) + ": a class that no JVM loaded before the read");
      }
    } else if (!extra.isEmpty()) {
      System.out.println(who + ": JVM the read, which D1 does not link (the contrast), makes the JVM ask for " + String.join(", ", extra));
    }
  }

  /**
   * Round 6: f() in a loader over the probe's classes that records the names the JVM asks it for, from the moment the reader is
   * loaded, linked and initialized to the end of f(); the names other than {@code owner} and java.lang.Object, or null when the
   * reader does not initialize.
   */
  private static List<String> readLoads(Map<String, byte[]> bytes, String reader, String owner) {
    Recorder l = new Recorder(bytes);
    Method m;
    try {
      Class<?> k = Class.forName(reader.replace('/', '.'), true, l);
      m = k.getDeclaredMethod("f");
      m.setAccessible(true);
    } catch (Throwable t) {
      return null;
    }
    l.on = true;
    try {
      m.invoke(null);
    } catch (Throwable t) {
      // the JVM line says what f() throws
    }
    l.on = false;
    List<String> out = new ArrayList<>();
    for (String n : l.asked) {
      if (!n.equals(owner.replace('/', '.')) && !n.equals("java.lang.Object") && !out.contains(n)) {
        out.add(n);
      }
    }
    return out;
  }

  /** Round 6: a loader of the probe's classes that records, while {@code on}, every name the JVM asks it for. */
  private static final class Recorder extends Loader {
    final List<String> asked = java.util.Collections.synchronizedList(new ArrayList<>());
    volatile boolean on;

    Recorder(Map<String, byte[]> bytes) {
      super(bytes);
    }

    @Override
    protected Class<?> loadClass(String name, boolean resolve) throws ClassNotFoundException {
      if (on) {
        asked.add(name);
      }
      return super.loadClass(name, resolve);
    }
  }

  /**
   * Round 6: D1 as the fifth redesign writes it ("Loaded before the read"). The getstatic is linked as docs/ir-spec.md L19 links a
   * call, in the strict form: the reference names D (the class the instruction names declares the field, by name and descriptor);
   * L19 (b), D is public or in the reader's package; L19 (c), F is public, or protected or package-private with D in the reader's
   * package, or private with the reader D itself. It reads the two classes' names and flags, and no attribute.
   */
  private static String link(ClassNode reader, FieldInsnNode get, Map<String, ClassNode> nodes) {
    ClassNode d = nodes.get(get.owner);
    if (d == null) {
      return "not linked: the reference names " + get.owner + ", which is not analysed";
    }
    FieldNode f = field(d, get.name, get.desc);
    if (f == null) {
      String[] r = resolve(get.owner, get.name, get.desc, nodes);
      return "not linked: the reference names " + get.owner + ", which declares no " + esc(get.name) + ":" + get.desc
          + (r == null ? "" : " (JVMS 5.4.3.2 finds it in " + r[0] + ")");
    }
    boolean samePackage = pkg(reader.name).equals(pkg(d.name));
    if ((d.access & ACC_PUBLIC) == 0 && !samePackage) {
      return "not linked: D " + d.name + " is not public and not in the reader's package";
    }
    if ((f.access & ACC_PUBLIC) != 0) {
      return "linked (F public)";
    }
    if ((f.access & ACC_PRIVATE) != 0) {
      return reader.name.equals(d.name) ? "linked (F private, the reader D itself)" : "not linked: F is private and the reader is not D";
    }
    String kind = (f.access & ACC_PROTECTED) != 0 ? "protected" : "package-private";
    return samePackage ? "linked (F " + kind + ", D in the reader's package)" : "not linked: F is " + kind + " and D is not in the reader's package";
  }

  /** The type and lengths of an extracted value, without its elements (for values that differ from run to run). */
  private static String shape(Object value) {
    if (value == null || !value.getClass().isArray()) {
      return String.valueOf(value);
    }
    return descriptor(value.getClass()) + " of length " + Array.getLength(value);
  }

  // ---- D1: field resolution, JVMS 5.4.3.2, and access, 5.4.4 ---------------------------------------------------------

  /** The declaring class of the field {@code name:desc} looked up from {@code c}, or null: the class, its superinterfaces, then its superclass. */
  private static String[] resolve(String c, String name, String desc, Map<String, ClassNode> nodes) {
    ClassNode n = classNode(c, nodes);
    if (n == null) {
      return null;
    }
    if (field(n, name, desc) != null) {
      return new String[] {n.name};
    }
    for (String i : n.interfaces) {
      String[] r = resolve(i, name, desc, nodes);
      if (r != null) {
        return r;
      }
    }
    return n.superName == null ? null : resolve(n.superName, name, desc, nodes);
  }

  private static String access(ClassNode from, ClassNode d, FieldNode f, Map<String, ClassNode> nodes) {
    if ((f.access & ACC_PUBLIC) != 0) {
      return "public";
    }
    if ((f.access & ACC_PRIVATE) != 0) {
      String hf = nestHost(from, nodes);
      String hd = nestHost(d, nodes);
      // Round 4: the nest attributes as ASM reads them, at every version (the design's words); the versions when either is below
      // 55, where the pinned JVM does not read NestHost and NestMembers (JVMS 4.7, Table 4.7-B: first defined in 55.0).
      int vf = from.version & 0xFFFF;
      int vd = d.version & 0xFFFF;
      String old = vf < 55 || vd < 55 ? "; the reader's class-file version " + vf + " and D's " + vd + ", and the pinned JVM reads NestHost"
          + " and NestMembers only from 55" : "";
      // Round 5: a nest host that is neither the reader nor D is a class that neither L12 (which links the reader) nor D4 (which
      // defines D alone) loads before the read.
      String third = hf.equals(from.name) || hf.equals(d.name) ? "" : "; a third class, which neither L12 nor D4 loads";
      return from.name.equals(d.name) ? "private, accessible" : hf.equals(hd) ? "private, accessible to a nestmate (nest host " + hf + third + old + ")"
          : "private: NOT accessible from " + from.name + " (IllegalAccessError)";
    }
    boolean samePackage = pkg(from.name).equals(pkg(d.name));
    if ((f.access & ACC_PROTECTED) != 0) {
      return samePackage || subclass(from, d.name, nodes) ? "protected, accessible" : "protected: NOT accessible from " + from.name;
    }
    return samePackage ? "package, accessible" : "package: NOT accessible from " + from.name + " (IllegalAccessError)";
  }

  /** JVMS 5.4.4: C's nest host is the class its NestHost names when that class is in C's package and lists C; else C itself. */
  private static String nestHost(ClassNode c, Map<String, ClassNode> nodes) {
    if (c.nestHostClass == null) {
      return c.name;
    }
    ClassNode h = classNode(c.nestHostClass, nodes);
    boolean valid = h != null && pkg(h.name).equals(pkg(c.name)) && h.nestMembers != null && h.nestMembers.contains(c.name);
    return valid ? h.name : c.name;
  }

  private static boolean subclass(ClassNode c, String d, Map<String, ClassNode> nodes) {
    for (ClassNode n = c; n != null; n = n.superName == null ? null : classNode(n.superName, nodes)) {
      if (n.name.equals(d)) {
        return true;
      }
    }
    return false;
  }

  // ---- D2 ------------------------------------------------------------------------------------------------------------

  private static boolean d2Type(String desc) {
    return desc.replace("[", "").matches("[ZBSCIJ]");
  }

  /** D2 as redesigned a second time: D is a class, its superclass is Object, it declares no superinterface; F; the scan. */
  private static String d2(ClassNode d, FieldNode f) {
    List<String> fails = new ArrayList<>();
    if ((d.access & ACC_INTERFACE) != 0) {
      fails.add("D is an interface");
    }
    if (!"java/lang/Object".equals(d.superName)) {
      fails.add("D's superclass is " + d.superName);
    }
    if (!d.interfaces.isEmpty()) {
      fails.add("D declares a superinterface: " + String.join(", ", d.interfaces));
    }
    if ((f.access & ACC_STATIC) == 0 || (f.access & ACC_FINAL) == 0) {
      fails.add("F is not static final");
    }
    if (!d2Type(f.desc)) {
      fails.add("F's type " + f.desc + " is not of D2");
    }
    for (MethodNode m : d.methods) {
      if (m.name.equals("<clinit>")) {
        continue;
      }
      for (AbstractInsnNode i : m.instructions) {
        if (i.getOpcode() == PUTSTATIC && ((FieldInsnNode) i).name.equals(f.name) && ((FieldInsnNode) i).desc.equals(f.desc)) {
          fails.add("method " + esc(m.name) + m.desc + " writes " + esc(f.name) + ":" + f.desc + " (putstatic " + ((FieldInsnNode) i).owner + ")");
          break;
        }
      }
    }
    return fails.isEmpty() ? "holds" : "refuses: " + String.join("; ", fails);
  }

  /**
   * Round 3: the names of a class file whose bytes are not the modified UTF-8 that their decoded string encodes to (an overlong
   * form, which HotSpot accepts below version 48), as "holds a name in non-canonical modified UTF-8: c1 81 (read as "A")"; or null.
   * ASM, core reflection and findStaticGetter all see the decoded string; the JVM's resolution compares the bytes.
   */
  private static String nonCanonical(byte[] b) {
    if (b == null) {
      return null;
    }
    List<String> out = new ArrayList<>();
    try (DataInputStream in = new DataInputStream(new ByteArrayInputStream(b))) {
      in.skipNBytes(8);
      int n = in.readUnsignedShort();
      for (int i = 1; i < n; i++) {
        int tag = in.readUnsignedByte();
        switch (tag) {
          case 1 -> {
            byte[] raw = in.readNBytes(in.readUnsignedShort());
            String s = new DataInputStream(new ByteArrayInputStream(concat(raw))).readUTF();
            ByteArrayOutputStream canon = new ByteArrayOutputStream();
            new java.io.DataOutputStream(canon).writeUTF(s);
            if (!java.util.Arrays.equals(java.util.Arrays.copyOfRange(canon.toByteArray(), 2, canon.size()), raw)) {
              out.add(HexFormat.of().withDelimiter(" ").formatHex(raw) + " (read as \"" + esc(s) + "\")");
            }
          }
          case 3, 4, 9, 10, 11, 12, 17, 18 -> in.skipNBytes(4);
          case 5, 6 -> { in.skipNBytes(8); i++; }
          case 7, 8, 16, 19, 20 -> in.skipNBytes(2);
          case 15 -> in.skipNBytes(3);
          default -> throw new IOException("constant pool tag " + tag);
        }
      }
    } catch (IOException e) {
      throw new IllegalStateException(e);
    }
    return out.isEmpty() ? null : "holds " + out.size() + " name(s) in non-canonical modified UTF-8: " + String.join(", ", out);
  }

  /**
   * Round 4: the reader's rule of M5-T1-f2, or null when the class file passes. CF1: each CONSTANT_Utf8 entry decoded as ASM 9's
   * {@code ClassReader.readUtf} decodes it (step for step: no check of continuation bytes, any lead byte that is neither 0xxxxxxx
   * nor 110xxxxx read as a three-byte form), encoded again by JVMS 4.4.7, and compared byte for byte. CF2: two fields, or two
   * methods, with one name and descriptor as ASM reads them.
   */
  private static String cf(byte[] b) {
    if (b == null) {
      return null;
    }
    List<String> out = new ArrayList<>();
    int n = u2(b, 8);
    int at = 10;
    for (int i = 1; i < n; i++) {
      int tag = b[at] & 0xFF;
      switch (tag) {
        case 1 -> {
          int len = u2(b, at + 1);
          int s = at + 3;
          StringBuilder str = new StringBuilder();
          for (int p = s; p < s + len; ) {
            int c = b[p++];
            if ((c & 0x80) == 0) {
              str.append((char) (c & 0x7F));
            } else if ((c & 0xE0) == 0xC0) {
              str.append((char) (((c & 0x1F) << 6) + (b[p++] & 0x3F)));
            } else {
              str.append((char) (((c & 0xF) << 12) + ((b[p++] & 0x3F) << 6) + (b[p++] & 0x3F)));
            }
          }
          ByteArrayOutputStream canon = new ByteArrayOutputStream();
          for (char c : str.toString().toCharArray()) {
            if (c >= 0x01 && c <= 0x7F) {
              canon.write(c);
            } else if (c <= 0x7FF) {
              canon.write(0xC0 | c >> 6);
              canon.write(0x80 | c & 0x3F);
            } else {
              canon.write(0xE0 | c >> 12);
              canon.write(0x80 | c >> 6 & 0x3F);
              canon.write(0x80 | c & 0x3F);
            }
          }
          if (!java.util.Arrays.equals(canon.toByteArray(), 0, canon.size(), b, s, s + len)) {
            out.add("CF1: " + HexFormat.of().withDelimiter(" ").formatHex(b, s, s + len) + " reads \"" + esc(str.toString()) + "\"");
          }
          at = s + len;
        }
        case 3, 4, 9, 10, 11, 12, 17, 18 -> at += 5;
        case 5, 6 -> {
          at += 9;
          i++;
        }
        case 7, 8, 16, 19, 20 -> at += 3;
        case 15 -> at += 4;
        default -> throw new IllegalStateException("constant pool tag " + tag);
      }
    }
    ClassNode c = node(b);
    Set<String> seen = new HashSet<>();
    for (FieldNode f : c.fields) {
      if (!seen.add(f.name + ":" + f.desc)) {
        out.add("CF2: the field " + esc(f.name) + ":" + f.desc + " twice");
      }
    }
    seen.clear();
    for (MethodNode m : c.methods) {
      if (!seen.add(m.name + m.desc)) {
        out.add("CF2: the method " + esc(m.name) + m.desc + " twice");
      }
    }
    out.addAll(cf4(b));
    return out.isEmpty() ? null : String.join(", ", out);
  }

  /** JVMS 4.7, Table 4.7-B: each predefined attribute and the class-file version (major << 16 | minor) where the table first defines it. */
  private static final Map<String, Integer> TABLE_4_7_B = table47b();

  private static Map<String, Integer> table47b() {
    Map<String, Integer> m = new LinkedHashMap<>();
    for (String a : List.of("ConstantValue", "Code", "Exceptions", "SourceFile", "LineNumberTable", "LocalVariableTable", "InnerClasses",
        "Synthetic", "Deprecated")) {
      m.put(a, 45 << 16 | 3);
    }
    for (String a : List.of("EnclosingMethod", "Signature", "SourceDebugExtension", "LocalVariableTypeTable", "RuntimeVisibleAnnotations",
        "RuntimeInvisibleAnnotations", "RuntimeVisibleParameterAnnotations", "RuntimeInvisibleParameterAnnotations", "AnnotationDefault")) {
      m.put(a, 49 << 16);
    }
    m.put("StackMapTable", 50 << 16);
    m.put("BootstrapMethods", 51 << 16);
    for (String a : List.of("RuntimeVisibleTypeAnnotations", "RuntimeInvisibleTypeAnnotations", "MethodParameters")) {
      m.put(a, 52 << 16);
    }
    for (String a : List.of("Module", "ModulePackages", "ModuleMainClass")) {
      m.put(a, 53 << 16);
    }
    m.put("NestHost", 55 << 16);
    m.put("NestMembers", 55 << 16);
    m.put("Record", 60 << 16);
    m.put("PermittedSubclasses", 61 << 16);
    return m;
  }

  /**
   * Round 5: M5-T1-f2's CF4 from the class file's bytes, by name, in every attributes table (the class's, each field's, each
   * method's, each Code attribute's, each record component's): each attribute named in Table 4.7-B in a class file whose version,
   * major and minor, is below the version where the table first defines it.
   */
  private static List<String> cf4(byte[] b) {
    int version = u2(b, 6) << 16 | u2(b, 4);
    String[] utf = new String[u2(b, 8)];
    int at = 10;
    for (int i = 1; i < utf.length; i++) {
      int tag = b[at] & 0xFF;
      switch (tag) {
        case 1 -> {
          int len = u2(b, at + 1);
          utf[i] = new String(b, at + 3, len, StandardCharsets.ISO_8859_1);
          at += 3 + len;
        }
        case 3, 4, 9, 10, 11, 12, 17, 18 -> at += 5;
        case 5, 6 -> {
          at += 9;
          i++;
        }
        case 7, 8, 16, 19, 20 -> at += 3;
        case 15 -> at += 4;
        default -> throw new IllegalStateException("constant pool tag " + tag);
      }
    }
    List<String> out = new ArrayList<>();
    int p = at + 6;
    p += 2 + 2 * u2(b, p);
    for (String kind : List.of("field ", "method ")) {
      int count = u2(b, p);
      p += 2;
      for (int k = 0; k < count; k++) {
        String where = kind + esc(utf[u2(b, p + 2)]) + (kind.equals("method ") ? utf[u2(b, p + 4)] : "");
        p = attributes(b, p + 6, where, version, utf, out);
      }
    }
    attributes(b, p, "the class", version, utf, out);
    return out;
  }

  private static int attributes(byte[] b, int p, String where, int version, String[] utf, List<String> out) {
    int count = u2(b, p);
    p += 2;
    for (int a = 0; a < count; a++) {
      String name = utf[u2(b, p)];
      int len = u2(b, p + 2) << 16 | u2(b, p + 4);
      int body = p + 6;
      Integer first = TABLE_4_7_B.get(name);
      if (first != null && version < first) {
        out.add("CF4: " + name + " on " + where + " at " + ver(version) + " (Table 4.7-B: " + ver(first) + ")");
      }
      if (name.equals("Code") && where.startsWith("method ")) {
        int q = body + 4;
        q += 4 + (u2(b, q) << 16 | u2(b, q + 2));
        q += 2 + 8 * u2(b, q);
        attributes(b, q, "the Code of " + where, version, utf, out);
      } else if (name.equals("Record") && where.equals("the class")) {
        int n = u2(b, body);
        int q = body + 2;
        for (int c = 0; c < n; c++) {
          q = attributes(b, q + 4, "record component " + esc(utf[u2(b, q)]), version, utf, out);
        }
      }
      p = body + len;
    }
    return p;
  }

  private static String ver(int v) {
    return (v >>> 16) + "." + (v & 0xFFFF);
  }

  /** Whether the class loads (no initialization) in the given loader: "loads" or "fails to load: " the throwable and its message. */
  private static String load(ClassLoader l, String c) {
    try {
      Class.forName(c.replace('/', '.'), false, l);
      return "loads";
    } catch (Throwable t) {
      return "fails to load: " + t.getClass().getName() + " (" + esc(String.valueOf(t.getMessage())).replaceAll(" @[0-9a-f]+", "") + ")";
    }
  }

  private static int u2(byte[] b, int at) {
    return (b[at] & 0xFF) << 8 | b[at + 1] & 0xFF;
  }

  /**
   * Round 4 (R3-N2): D5's names. Each part of D's name and F's name must be what docs/ir-spec.md 2.2 lets a name hold (Unicode
   * scalar values, none of U+0000 to U+0020, U+007F, {@code . ; [ / # ( ) < > " \}), with no unpaired surrogate; or the reason.
   */
  private static String d5Names(String d, String fname) {
    for (String part : d.split("/", -1)) {
      String why = nameRule(part);
      if (why != null) {
        return "D's name " + esc(d) + " " + why;
      }
    }
    String why = nameRule(fname);
    return why == null ? null : "F's name " + esc(fname) + " " + why;
  }

  private static String nameRule(String s) {
    if (s.isEmpty()) {
      return "has an empty part";
    }
    for (int i = 0; i < s.length(); i++) {
      char c = s.charAt(i);
      if (Character.isHighSurrogate(c) && i + 1 < s.length() && Character.isLowSurrogate(s.charAt(i + 1))) {
        i++;
      } else if (Character.isSurrogate(c)) {
        return "holds an unpaired surrogate";
      } else if (c <= 0x20 || c == 0x7F || ".;[/#()<>\"\\".indexOf(c) >= 0) {
        return String.format("holds U+%04X", (int) c);
      }
    }
    return null;
  }

  /** Round 4 (R3-N1): this JVM's input arguments against ARG_LIST, as "passes (forms)" or "FAILS on <forms off the list>". */
  private static String argCheck() {
    List<String> args = java.lang.management.ManagementFactory.getRuntimeMXBean().getInputArguments();
    List<String> off = new ArrayList<>();
    for (String x : args) {
      boolean on = ARG_LIST.stream().anyMatch(e -> e.endsWith("=") || e.equals("-Xss") || e.equals("-Xmx") ? x.startsWith(e) : x.equals(e));
      if (!on) {
        off.add(argForm(x));
      }
    }
    return off.isEmpty() ? "passes (" + args.stream().map(Probe5::argForm).distinct().reduce((p, q) -> p + " " + q).orElse("no argument") + ")"
        : "FAILS on " + String.join(" ", off) + ": every method that reads a constant is a failure of the tool";
  }

  /** An input argument without its value or path: -Xss64m is -Xss, -XX:TieredStopAtLevel=1 is -XX:TieredStopAtLevel, -Xrunx:p is -Xrunx. */
  private static String argForm(String x) {
    if (x.startsWith("-Xss") || x.startsWith("-Xmx")) {
      return x.substring(0, 4);
    }
    return x.startsWith("-XX:") ? "-XX:" + x.substring(4).replaceAll("=.*", "") : x.startsWith("-D") ? x.replaceAll("=.*", "") : x.replaceAll("[:=].*", "");
  }

  /** Round 4: a class that {@code -Djava.system.class.loader} names runs before main (R4's note on R3-N1's list). */
  public static final class Sys5 extends ClassLoader {
    public Sys5(ClassLoader parent) {
      super(parent);
      System.setProperty("review.sys5", "ran before main");
    }
  }

  /** A Utf8 entry's bytes with their length in front, as DataInput.readUTF reads them. */
  private static byte[] concat(byte[] raw) {
    byte[] out = new byte[raw.length + 2];
    out[0] = (byte) (raw.length >> 8);
    out[1] = (byte) raw.length;
    System.arraycopy(raw, 0, out, 2, raw.length);
    return out;
  }

  // ---- D3 ------------------------------------------------------------------------------------------------------------

  private record D3(String text, boolean in, String reasons, BigInteger elements) {}

  /** D3 on every method of D named {@code <clinit>}: the most elements one of them creates, and every reason any is outside. */
  private static D3 d3(ClassNode d, byte[] bytes) {
    List<MethodNode> inits = d.methods.stream().filter(m -> m.name.equals("<clinit>")).toList();
    if (inits.isEmpty()) {
      return new D3("in the form (no method named <clinit>)", true, "", BigInteger.ZERO);
    }
    Set<String> wide = bytes == null ? Set.of() : wideMethods(bytes);
    java.util.LinkedHashSet<String> out = new java.util.LinkedHashSet<>();
    int count = 0;
    int allocations = 0;
    long sum = 0;
    BigInteger most = BigInteger.ZERO;
    int locals = 0;
    int stack = 0;
    for (MethodNode m : inits) {
      if (m.instructions.size() == 0) {
        out.add("a <clinit>" + m.desc + " without code");
        continue;
      }
      if (!m.tryCatchBlocks.isEmpty()) {
        out.add("exception handler");
      }
      if (wide.contains(m.name + m.desc)) {
        out.add("wide");
      }
      locals = Math.max(locals, m.maxLocals);
      stack = Math.max(stack, m.maxStack);
      Set<LabelNode> targets = java.util.Collections.newSetFromMap(new IdentityHashMap<>());
      for (AbstractInsnNode i : m.instructions) {
        if (i instanceof JumpInsnNode jn) {
          targets.add(jn.label);
        } else if (i instanceof TableSwitchInsnNode t) {
          targets.add(t.dflt);
          targets.addAll(t.labels);
        } else if (i instanceof LookupSwitchInsnNode t) {
          targets.add(t.dflt);
          targets.addAll(t.labels);
        }
      }
      BigInteger elements = BigInteger.ZERO;
      for (AbstractInsnNode i : m.instructions) {
        int op = i.getOpcode();
        if (op < 0) {
          continue;
        }
        count++;
        String bad = allowed(d, i);
        if (bad != null) {
          out.add(bad);
          continue;
        }
        if (i instanceof JumpInsnNode jn && !after(m, i, jn.label)) {
          out.add("backward branch");
        }
        if (i instanceof TableSwitchInsnNode t && (!after(m, i, t.dflt) || t.labels.stream().anyMatch(l -> !after(m, i, l)))) {
          out.add("backward branch");
        }
        if (i instanceof LookupSwitchInsnNode t && (!after(m, i, t.dflt) || t.labels.stream().anyMatch(l -> !after(m, i, l)))) {
          out.add("backward branch");
        }
        int dims = op == NEWARRAY || op == ANEWARRAY ? 1 : op == MULTIANEWARRAY ? ((MultiANewArrayInsnNode) i).dims : 0;
        if (dims > 0) {
          allocations++;
          long[] counts = counts(i, dims, targets);
          if (counts == null) {
            out.add("count not a constant push before " + name(op));
          } else {
            BigInteger level = BigInteger.ONE;
            for (long c : counts) {
              if (c < 0) {
                out.add("negative count");
              }
              sum += c;
              level = level.multiply(BigInteger.valueOf(Math.max(c, 0)));
              elements = elements.add(level);
            }
          }
        }
      }
      most = most.max(elements);
    }
    String reading = inits.stream().anyMatch(m -> m.desc.equals("()V") && (m.access & ACC_STATIC) != 0) ? ""
        : "; the first form's reading S (the static <clinit>()V) finds none";
    String text = (out.isEmpty() ? "in the form" : "OUTSIDE (" + String.join(", ", out) + ")") + ": " + inits.size()
        + " method(s) named <clinit>, " + count + " instructions, " + allocations + " allocation(s), elements created " + most
        + " (the first form's sum of counts " + sum + "), max_locals " + locals + ", max_stack " + stack + reading;
    return new D3(text, out.isEmpty(), String.join(", ", out), most);
  }

  /** Null when the instruction is in D3's list (wide is read from the code bytes), else the reason. */
  private static String allowed(ClassNode d, AbstractInsnNode i) {
    int op = i.getOpcode();
    switch (op) {
      case ICONST_M1, ICONST_0, ICONST_1, ICONST_2, ICONST_3, ICONST_4, ICONST_5, LCONST_0, LCONST_1, BIPUSH, SIPUSH,
          ILOAD, LLOAD, ALOAD, ISTORE, LSTORE, ASTORE, IINC,
          POP, POP2, DUP, DUP_X1, DUP_X2, DUP2, DUP2_X1, DUP2_X2, SWAP,
          IADD, LADD, ISUB, LSUB, IMUL, LMUL, IDIV, LDIV, IREM, LREM, INEG, LNEG, ISHL, LSHL, ISHR, LSHR, IUSHR, LUSHR,
          IAND, LAND, IOR, LOR, IXOR, LXOR, LCMP, I2L, L2I, I2B, I2C, I2S,
          IFEQ, IFNE, IFLT, IFGE, IFGT, IFLE, IF_ICMPEQ, IF_ICMPNE, IF_ICMPLT, IF_ICMPGE, IF_ICMPGT, IF_ICMPLE, IF_ACMPEQ, IF_ACMPNE,
          IFNULL, IFNONNULL, GOTO, TABLESWITCH, LOOKUPSWITCH,
          IALOAD, LALOAD, BALOAD, CALOAD, SALOAD, AALOAD, IASTORE, LASTORE, BASTORE, CASTORE, SASTORE, AASTORE, ARRAYLENGTH, RETURN -> {
        return null;
      }
      case LDC -> {
        Object c = ((LdcInsnNode) i).cst;
        return c instanceof Integer || c instanceof Long ? null : "ldc of " + (c instanceof ConstantDynamic ? "a dynamic constant" : c.getClass().getSimpleName());
      }
      case NEWARRAY -> {
        int t = ((IntInsnNode) i).operand;
        return t == T_FLOAT || t == T_DOUBLE ? "newarray of float or double" : null;
      }
      case ANEWARRAY -> {
        String t = ((TypeInsnNode) i).desc;
        return t.startsWith("[") && d2Type(t) ? null : "anewarray " + t;
      }
      case MULTIANEWARRAY -> {
        String t = ((MultiANewArrayInsnNode) i).desc;
        return t.startsWith("[[") && d2Type(t) ? null : "multianewarray " + t;
      }
      case GETSTATIC, PUTSTATIC -> {
        FieldInsnNode f = (FieldInsnNode) i;
        FieldNode own = f.owner.equals(d.name) ? field(d, f.name, f.desc) : null;
        return own != null && (own.access & ACC_STATIC) != 0 && (own.access & ACC_FINAL) != 0 && d2Type(own.desc) ? null
            : name(op) + " " + f.owner + "." + esc(f.name) + ":" + f.desc;
      }
      default -> {
        return name(op);
      }
    }
  }

  private static boolean after(MethodNode m, AbstractInsnNode branch, LabelNode target) {
    return m.instructions.indexOf(target) > m.instructions.indexOf(branch);
  }

  /** The counts of an allocation: the {@code dims} instructions just before it, each an int constant push, no branch target but the first. */
  private static long[] counts(AbstractInsnNode alloc, int dims, Set<LabelNode> targets) {
    long[] out = new long[dims];
    AbstractInsnNode p = alloc.getPrevious();
    for (int k = dims - 1; k >= 0; k--) {
      while (p != null && p.getOpcode() < 0) {
        if (p instanceof LabelNode l && targets.contains(l)) {
          return null;
        }
        p = p.getPrevious();
      }
      if (p == null) {
        return null;
      }
      int op = p.getOpcode();
      if (op >= ICONST_M1 && op <= ICONST_5) {
        out[k] = op - ICONST_0;
      } else if (op == BIPUSH || op == SIPUSH) {
        out[k] = ((IntInsnNode) p).operand;
      } else if (op == LDC && ((LdcInsnNode) p).cst instanceof Integer v) {
        out[k] = v;
      } else {
        return null;
      }
      p = p.getPrevious();
    }
    return out;
  }

  /** The methods (name + descriptor) whose code holds a {@code wide} instruction, read from the class file's bytes. */
  private static Set<String> wideMethods(byte[] b) {
    Set<String> out = new HashSet<>();
    try (DataInputStream in = new DataInputStream(new ByteArrayInputStream(b))) {
      in.skipNBytes(8);
      int n = in.readUnsignedShort();
      String[] utf = new String[n];
      for (int i = 1; i < n; i++) {
        int tag = in.readUnsignedByte();
        switch (tag) {
          case 1 -> utf[i] = new String(in.readNBytes(in.readUnsignedShort()), StandardCharsets.UTF_8);
          case 3, 4, 9, 10, 11, 12, 17, 18 -> in.skipNBytes(4);
          case 5, 6 -> { in.skipNBytes(8); i++; }
          case 7, 8, 16, 19, 20 -> in.skipNBytes(2);
          case 15 -> in.skipNBytes(3);
          default -> throw new IOException("constant pool tag " + tag);
        }
      }
      in.skipNBytes(6);
      in.skipNBytes(2L * in.readUnsignedShort());
      for (int fm = 0; fm < 2; fm++) {
        int members = in.readUnsignedShort();
        for (int k = 0; k < members; k++) {
          in.skipNBytes(2);
          String name = utf[in.readUnsignedShort()];
          String desc = utf[in.readUnsignedShort()];
          int attrs = in.readUnsignedShort();
          for (int a = 0; a < attrs; a++) {
            String an = utf[in.readUnsignedShort()];
            int len = in.readInt();
            byte[] body = in.readNBytes(len);
            if (fm == 1 && an.equals("Code")) {
              int codeLen = ((body[4] & 0xff) << 24) | ((body[5] & 0xff) << 16) | ((body[6] & 0xff) << 8) | (body[7] & 0xff);
              if (hasWide(java.util.Arrays.copyOfRange(body, 8, 8 + codeLen))) {
                out.add(name + desc);
              }
            }
          }
        }
      }
    } catch (IOException e) {
      throw new IllegalStateException(e);
    }
    return out;
  }

  private static boolean hasWide(byte[] c) {
    int pc = 0;
    while (pc < c.length) {
      int op = c[pc] & 0xff;
      if (op == 0xc4) {
        return true;
      }
      pc += length(c, pc, op);
    }
    return false;
  }

  private static int length(byte[] c, int pc, int op) {
    if (op == 0xaa || op == 0xab) {
      int base = pc + 1 + (4 - (pc + 1) % 4) % 4;
      if (op == 0xaa) {
        return base - pc + 12 + 4 * (int4(c, base + 8) - int4(c, base + 4) + 1);
      }
      return base - pc + 8 + 8 * int4(c, base + 4);
    }
    return switch (op) {
      case 0x10, 0x12, 0x15, 0x16, 0x17, 0x18, 0x19, 0x36, 0x37, 0x38, 0x39, 0x3a, 0xa9, 0xbc -> 2;
      case 0x11, 0x13, 0x14, 0x84, 0xb2, 0xb3, 0xb4, 0xb5, 0xb6, 0xb7, 0xb8, 0xbb, 0xbd, 0xc0, 0xc1, 0xc6, 0xc7 -> 3;
      case 0xc5 -> 4;
      case 0xb9, 0xba, 0xc8, 0xc9 -> 5;
      default -> op >= 0x99 && op <= 0xa8 ? 3 : 1;
    };
  }

  private static int int4(byte[] c, int at) {
    return ((c[at] & 0xff) << 24) | ((c[at + 1] & 0xff) << 16) | ((c[at + 2] & 0xff) << 8) | (c[at + 3] & 0xff);
  }

  // ---- D4: the extraction on a fresh thread ---------------------------------------------------------------------------

  /**
   * kind: value, refused (the initialization throws), tool (a VirtualMachineError), read (findStaticGetter or the read throws: a
   * refusal since the second redesign). asked: the names other than D that a loader holding D alone was asked for, in order.
   */
  private record Extracted(String kind, String text, Object value, String byName, Map<String, Object> fields, List<String> asked) {}

  /** D4 as redesigned a second time: on a fresh thread of 8 MiB, D defined in a loader that holds D alone. */
  private static Extracted extract(Map<String, byte[]> bytes, String d, String name, String desc, List<String[]> arrays) {
    return onFresh(() -> extractHere(new Alone(d, bytes.get(d)), d, name, desc, arrays));
  }

  /** The first redesign's D4, for contrast: on a fresh thread of 8 MiB, a loader over all the probe's classes. */
  private static Extracted extractOver(Map<String, byte[]> bytes, String d, String name, String desc, List<String[]> arrays) {
    return onFresh(() -> extractHere(new Loader(bytes), d, name, desc, arrays));
  }

  private static Extracted onFresh(Supplier<Extracted> task) {
    Extracted[] r = new Extracted[1];
    Thread t = new Thread(null, () -> r[0] = task.get(), "m5t1a-d4", STACK);
    t.start();
    try {
      t.join();
    } catch (InterruptedException e) {
      throw new IllegalStateException(e);
    }
    return r[0];
  }

  /**
   * D4 on the current thread, in the given fresh loader: the initialization, the read by name and descriptor; then the names a
   * loader that holds D alone was asked for until here (D4's own); then core reflection by name alone (the first form's reading,
   * which loads the types of D's fields) and D's other array fields, for D5.
   */
  private static Extracted extractHere(ClassLoader l, String d, String name, String desc, List<String[]> arrays) {
    Class<?> k;
    try {
      k = Class.forName(d.replace('/', '.'), true, l);
    } catch (VirtualMachineError e) {
      return new Extracted("tool", "initialization throws " + thrown(e), null, null, Map.of(), asked(l));
    } catch (Throwable t) {
      return new Extracted("refused", "initialization throws " + thrown(t), null, null, Map.of(), asked(l));
    }
    Object v = null;
    Throwable thrown = null;
    try {
      v = getter(k, name, desc).invoke();
    } catch (Throwable t) {
      thrown = t;
    }
    List<String> asked = asked(l);
    String byName;
    try {
      Field f = k.getDeclaredField(name);
      f.setAccessible(true);
      byName = render(f.get(null));
    } catch (Throwable t) {
      byName = "throws " + thrown(t);
    }
    if (thrown instanceof VirtualMachineError) {
      return new Extracted("tool", "the read throws " + thrown(thrown), null, byName, Map.of(), asked);
    } else if (thrown != null) {
      return new Extracted("read", "the read throws " + thrown(thrown), null, byName, Map.of(), asked);
    }
    Map<String, Object> fields = new LinkedHashMap<>();
    for (String[] x : arrays) {
      try {
        fields.put(esc(x[0]) + ":" + x[1], getter(k, x[0], x[1]).invoke());
      } catch (Throwable t) {
        fields.put(esc(x[0]) + ":" + x[1], null);
      }
    }
    return new Extracted("value", render(v), v, byName, fields, asked);
  }

  private static List<String> asked(ClassLoader l) {
    return l instanceof Alone a ? List.copyOf(a.asked) : List.of();
  }

  private static MethodHandle getter(Class<?> k, String name, String desc) throws ReflectiveOperationException {
    return MethodHandles.privateLookupIn(k, MethodHandles.lookup()).findStaticGetter(k, name, typeOf(desc, k.getClassLoader()));
  }

  // ---- D5: the walk from the value, by identity ----------------------------------------------------------------------

  private static String d5(String desc, Object v) {
    if (!desc.startsWith("[")) {
      return "holds: a value of the primitive type " + desc + ", a scalar constant: " + render(v);
    }
    if (v == null) {
      return "refuses: the value itself is null (the first form walked its elements only, and met none)";
    }
    IdentityHashMap<Object, Integer> refs = new IdentityHashMap<>();
    List<Object> todo = new ArrayList<>(List.of(v));
    refs.put(v, 1);
    long elements = 0;
    long nulls = 0;
    while (!todo.isEmpty()) {
      Object a = todo.remove(todo.size() - 1);
      int n = Array.getLength(a);
      elements += n;
      if (!a.getClass().getComponentType().isPrimitive()) {
        for (int i = 0; i < n; i++) {
          Object e = Array.get(a, i);
          if (e == null) {
            nulls++;
          } else if (refs.merge(e, 1, Integer::sum) == 1) {
            todo.add(e);
          }
        }
      }
    }
    long shared = refs.values().stream().filter(c -> c > 1).count();
    String walk = refs.size() + " array(s), " + elements + " element(s), " + nulls + " null element(s), " + shared
        + " array(s) reached more than once, " + leavesOf(v, new IdentityHashMap<>()) + " leaves as a tree";
    return nulls > 0 ? "refuses: " + nulls + " null element(s) (" + walk + ")" : "holds: " + walk;
  }

  /** Two static final array fields of D whose values are one array, or null. */
  private static String sharedFields(Map<String, Object> fields) {
    IdentityHashMap<Object, String> first = new IdentityHashMap<>();
    List<String> pairs = new ArrayList<>();
    for (Map.Entry<String, Object> e : fields.entrySet()) {
      if (e.getValue() == null) {
        continue;
      }
      String was = first.putIfAbsent(e.getValue(), e.getKey());
      if (was != null) {
        pairs.add(was + " and " + e.getKey());
      }
    }
    return pairs.isEmpty() ? null : "fields " + String.join(", ", pairs) + " of D name one array (the record's choice, M5-T1a's)";
  }

  /** Leaves of the value expanded as a tree (a primitive element or a null is one), computed once per array. */
  private static BigInteger leavesOf(Object a, IdentityHashMap<Object, BigInteger> memo) {
    BigInteger m = memo.get(a);
    if (m != null) {
      return m;
    }
    int n = Array.getLength(a);
    BigInteger out = BigInteger.ZERO;
    if (a.getClass().getComponentType().isPrimitive()) {
      out = BigInteger.valueOf(n);
    } else {
      for (int i = 0; i < n; i++) {
        Object e = Array.get(a, i);
        out = out.add(e == null ? BigInteger.ONE : leavesOf(e, memo));
      }
    }
    memo.put(a, out);
    return out;
  }

  /** A value in a few words: in full up to 120 characters, else by type, sizes and a CRC of the full text (a shared array once, as #id). */
  private static String render(Object v) {
    if (v == null) {
      return "null";
    }
    if (!v.getClass().isArray()) {
      return v.getClass().getSimpleName() + " " + (v instanceof Character c ? Integer.toString(c) : v.toString());
    }
    Canon c = new Canon();
    c.array(v);
    return c.length <= 120 ? c.text.toString()
        : descriptor(v.getClass()) + " of " + c.seen.size() + " array(s) and " + c.size + " element(s), crc32 " + Long.toHexString(c.crc.getValue());
  }

  /** The canonical text of a value: {@code [I{3,1,4}}, rows nested, an array met again written {@code #<n>}; hashed as it is written. */
  private static final class Canon {
    final StringBuilder text = new StringBuilder();
    final CRC32 crc = new CRC32();
    final IdentityHashMap<Object, Integer> seen = new IdentityHashMap<>();
    long length;
    long size;

    void put(String s) {
      crc.update(s.getBytes(StandardCharsets.UTF_8));
      length += s.length();
      if (text.length() <= 120) {
        text.append(s);
      }
    }

    void array(Object a) {
      Integer id = seen.get(a);
      if (id != null) {
        put("#" + id);
        return;
      }
      seen.put(a, seen.size());
      int n = Array.getLength(a);
      size += n;
      if (a.getClass().getComponentType().isPrimitive()) {
        put(primitive(a));
        return;
      }
      put(descriptor(a.getClass()) + "{");
      for (int i = 0; i < n; i++) {
        if (i > 0) {
          put(",");
        }
        Object e = Array.get(a, i);
        if (e == null) {
          put("null");
        } else if (e.getClass().isArray()) {
          array(e);
        } else if (e instanceof Character ch) {
          put(Integer.toString(ch));
        } else {
          put(e.toString());
        }
      }
      put("}");
    }

    /** A primitive array's text in one piece, read without boxing. */
    private static String primitive(Object a) {
      StringBuilder sb = new StringBuilder(descriptor(a.getClass())).append('{');
      switch (a) {
        case int[] x -> { for (int i = 0; i < x.length; i++) { sb.append(i > 0 ? "," : "").append(x[i]); } }
        case long[] x -> { for (int i = 0; i < x.length; i++) { sb.append(i > 0 ? "," : "").append(x[i]); } }
        case short[] x -> { for (int i = 0; i < x.length; i++) { sb.append(i > 0 ? "," : "").append(x[i]); } }
        case byte[] x -> { for (int i = 0; i < x.length; i++) { sb.append(i > 0 ? "," : "").append(x[i]); } }
        case char[] x -> { for (int i = 0; i < x.length; i++) { sb.append(i > 0 ? "," : "").append((int) x[i]); } }
        case boolean[] x -> { for (int i = 0; i < x.length; i++) { sb.append(i > 0 ? "," : "").append(x[i]); } }
        default -> throw new IllegalArgumentException(a.getClass().getName());
      }
      return sb.append('}').toString();
    }
  }

  // ---- the JVM's own read ------------------------------------------------------------------------------------------

  private static String call(Loader l, String c, String m) {
    try {
      Class<?> k = Class.forName(c.replace('/', '.'), true, l);
      Method mm = k.getDeclaredMethod(m);
      mm.setAccessible(true);
      Object r = mm.invoke(null);
      return mm.getReturnType() == void.class ? "returns" : "returns " + r;
    } catch (InvocationTargetException e) {
      return "throws " + thrown(e.getCause());
    } catch (Throwable t) {
      return "throws " + thrown(t);
    }
  }

  // ---- F3: the frame probe, run.sh runs it in a JVM under -Xint and one under -Xcomp --------------------------------------

  /**
   * BigFrame (60000 locals, 50000 stack) and MaxFrame (65535 and 65535, the format's largest), each with the caller on a 1 MiB
   * thread 0 or 1000 frames deep: the first form's reading (the extraction on the caller's own thread) and the redesign's (a
   * fresh thread of 8 MiB started by the caller).
   */
  private static void frame() throws Exception {
    String mode = System.getProperty("java.vm.info", "").split(",")[0];
    for (String c : List.of("BigFrame", "MaxFrame")) {
      String d = "review/" + c;
      Map<String, byte[]> big = Map.of(d, c.equals("BigFrame") ? frameClass(d, BIG_STACK, BIG_LOCALS) : frameClass(d, 65535, 65535));
      for (int depth : new int[] {0, 1000}) {
        String own = onCaller(depth, () -> extractHere(new Alone(d, big.get(d)), d, "T", "[I", List.of()).text);
        System.out.println(c + ": D4 (" + mode + "), on a thread of a 1 MiB stack, " + depth + " frames deep (the first form): " + own);
        String fresh = onCaller(depth, () -> extract(big, d, "T", "[I", List.of()).text);
        System.out.println(c + ": D4 (" + mode + "), the caller on a thread of a 1 MiB stack, " + depth + " frames deep, on a fresh thread of 8 MiB (the redesign): " + fresh);
      }
    }
  }

  private static String onCaller(int depth, Supplier<String> task) throws InterruptedException {
    String[] r = new String[1];
    Thread t = new Thread(null, () -> r[0] = atDepth(depth, task), "caller", CALLER);
    t.start();
    t.join();
    return r[0];
  }

  private static String atDepth(int depth, Supplier<String> task) {
    if (depth > 0) {
      return atDepth(depth - 1, task);
    }
    return task.get();
  }

  // ---- F6 (round 2): D's supertypes from the class path, on the fresh thread --------------------------------------------

  /**
   * kind iface: DeepIface implements review/di/I0, and I(k) extends I(k+1), n interfaces, none with a {@code <clinit>}. kind
   * super: DeepSuper has a second method {@code static C(n-1) g(C0)} that returns its argument, so the verifier checks C0
   * assignable to C(n-1) and loads C0, whose superclasses are C1 ... C(n-1). Each D's {@code <clinit>} is
   * {@code iconst_1, newarray int, putstatic T, return}.
   */
  private static Map<String, byte[]> chainClasses(String kind, int n) {
    Map<String, byte[]> m = new LinkedHashMap<>();
    boolean iface = kind.equals("iface");
    String d = iface ? "review/DeepIface" : "review/DeepSuper";
    for (int i = 0; i < n; i++) {
      ClassWriter cw = new ClassWriter(0);
      if (iface) {
        cw.visit(52, ACC_PUBLIC | ACC_INTERFACE | ACC_ABSTRACT, "review/di/I" + i, null, "java/lang/Object", i + 1 < n ? new String[] {"review/di/I" + (i + 1)} : null);
      } else {
        cw.visit(52, ACC_PUBLIC | ACC_SUPER, "review/ds/C" + i, null, i + 1 < n ? "review/ds/C" + (i + 1) : "java/lang/Object", null);
      }
      cw.visitEnd();
      m.put(iface ? "review/di/I" + i : "review/ds/C" + i, cw.toByteArray());
    }
    ClassWriter cw = new ClassWriter(0);
    cw.visit(52, ACC_PUBLIC | ACC_SUPER, d, null, "java/lang/Object", iface ? new String[] {"review/di/I0"} : null);
    cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "T", "[I", null, null).visitEnd();
    MethodVisitor mv = cw.visitMethod(ACC_STATIC, "<clinit>", "()V", null, null);
    mv.visitCode();
    mv.visitInsn(ICONST_1);
    mv.visitIntInsn(NEWARRAY, T_INT);
    mv.visitFieldInsn(PUTSTATIC, d, "T", "[I");
    mv.visitInsn(RETURN);
    mv.visitMaxs(1, 0);
    mv.visitEnd();
    if (!iface) {
      mv = cw.visitMethod(ACC_STATIC, "g", "(Lreview/ds/C0;)Lreview/ds/C" + (n - 1) + ";", null, null);
      mv.visitCode();
      mv.visitVarInsn(ALOAD, 0);
      mv.visitInsn(ARETURN);
      mv.visitMaxs(1, 1);
      mv.visitEnd();
    }
    reader(cw, d, "[I", false);
    cw.visitEnd();
    m.put(d, cw.toByteArray());
    return m;
  }

  private static void chain(String kind, int n, int warm, int warmN, boolean topDown) {
    for (int w = 0; w < warm; w++) {
      Map<String, byte[]> m = chainClasses(kind, warmN);
      extractOver(m, kind.equals("iface") ? "review/DeepIface" : "review/DeepSuper", "T", "[I", List.of());
    }
    Map<String, byte[]> m = chainClasses(kind, n);
    String d = kind.equals("iface") ? "review/DeepIface" : "review/DeepSuper";
    Map<String, ClassNode> nodes = new LinkedHashMap<>();
    m.forEach((x, b) -> nodes.put(x, node(b)));
    ClassNode dn = nodes.get(d);
    String what = kind.equals("iface") ? n + " superinterfaces in a chain, none with a <clinit>"
        : "a method g whose verification loads a chain of " + n + " superclasses";
    D3 r = d3(dn, m.get(d));
    String mode = System.getProperty("java.vm.info", "").split(",")[0]
        + (java.lang.management.ManagementFactory.getRuntimeMXBean().getInputArguments().contains("-Xbatch") ? " -Xbatch" : "");
    String before = warm == 0 ? "first extraction" : "after " + warm + " extractions of chains of " + warmN + " over the class path";
    String head = simple(d) + " (" + what + "): D2 " + d2(dn, field(dn, "T", "[I")) + "; D3 " + (r.in ? "in the form" : "OUTSIDE");
    if (topDown) {
      TOP_DOWN = true;
      System.out.println(head + "; D4 (" + mode + ", " + before + "), over the class path with a loader that defines supertypes first, deepest"
          + " first (round 2's repair, tried), on a fresh thread of 8 MiB: " + describe(extractOver(m, d, "T", "[I", List.of())));
    } else {
      Extracted alone = extract(m, d, "T", "[I", List.of());
      System.out.println(head + "; D4 (" + mode + ", " + before + "), a loader that holds D alone, on a fresh thread of 8 MiB: "
          + describe(alone) + "; the loader was asked for " + String.join(", ", alone.asked));
      System.out.println(simple(d) + " (" + n + "): contrast (" + mode + ", next in the same JVM), the first redesign's loader over the class path"
          + " (round 2's F6), on a fresh thread of 8 MiB: " + describe(extractOver(m, d, "T", "[I", List.of())));
    }
    if (Boolean.getBoolean("probe5.rss")) {
      // Scratch measurements only (never in the pin): the peak resident set and the CPU time of this JVM.
      try {
        String hwm = Files.readAllLines(Path.of("/proc/self/status")).stream().filter(x -> x.startsWith("VmHWM")).findFirst().orElse("");
        long cpu = java.lang.management.ManagementFactory.getRuntimeMXBean().getUptime();
        System.out.println("  " + hwm.replaceAll("\\s+", " ") + ", uptime " + cpu + " ms");
      } catch (IOException e) {
        throw new IllegalStateException(e);
      }
    }
  }

  private static String describe(Extracted e) {
    return switch (e.kind) {
      case "tool" -> "a failure of the tool: " + e.text;
      case "refused" -> "refused: " + e.text;
      case "read" -> e.text;
      default -> "extracted " + e.text;
    };
  }

  // ---- the probes that the assembler cannot write ---------------------------------------------------------------------

  private static Map<String, byte[]> generated() {
    Map<String, byte[]> out = new LinkedHashMap<>();
    out.put("review/BigFrame", frameClass("review/BigFrame", BIG_STACK, BIG_LOCALS));
    out.put("review/CondyClock", condyClock());
    out.put("review/ClockInit3", clockInit3());
    out.put("review/NarrowConst", narrowConst());
    return out;
  }

  /**
   * Round 2: MaxFrame (the format's largest frame; D4 in the --frame lines); MhWrite52 and MhWrite53 (reset() writes T through an
   * ldc of a CONSTANT_MethodHandle REF_putStatic); fields named {@code <clinit>}, {@code <init>} and with a space, a quote, a
   * newline and guillemets (JVMS 4.2.2 allows them in field names); NestTrue and NestLie (a private field read by a nestmate, and
   * by a class whose NestHost does not list it).
   */
  private static Map<String, byte[]> generated2() {
    Map<String, byte[]> out = new LinkedHashMap<>();
    out.put("review/MaxFrame", frameClass("review/MaxFrame", 65535, 65535));
    out.put("review/MhWrite52", mhWrite("review/MhWrite52", 52));
    out.put("review/MhWrite53", mhWrite("review/MhWrite53", 53));
    out.put("review/NameClinit", named("review/NameClinit", "<clinit>"));
    out.put("review/NameInit", named("review/NameInit", "<init>"));
    out.put("review/NameQuote", named("review/NameQuote", "a b\"c"));
    out.put("review/NameLine", named("review/NameLine", "a\nb»«"));
    out.put("review/NtD", nestTable("review/NtD", "review/NtC"));
    out.put("review/NtC", nestReader("review/NtC", "review/NtD"));
    out.put("review/NlD", nestTable("review/NlD", null));
    out.put("review/NlC", nestReader("review/NlC", "review/NlD"));
    return out;
  }

  /** T:[I = {1} by a <clinit> in the form, f() reads T[0]; the shared body of the round-2 generated tables. */
  private static ClassWriter table(String owner, int version, int access, String fname) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
    cw.visit(version, ACC_PUBLIC | ACC_SUPER, owner, null, "java/lang/Object", null);
    cw.visitField(access | ACC_STATIC | ACC_FINAL, fname, "[I", null, null).visitEnd();
    MethodVisitor mv = cw.visitMethod(ACC_STATIC, "<clinit>", "()V", null, null);
    mv.visitCode();
    mv.visitInsn(ICONST_1);
    mv.visitIntInsn(NEWARRAY, T_INT);
    mv.visitInsn(DUP);
    mv.visitInsn(ICONST_0);
    mv.visitInsn(ICONST_1);
    mv.visitInsn(IASTORE);
    mv.visitFieldInsn(PUTSTATIC, owner, fname, "[I");
    mv.visitInsn(RETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    return cw;
  }

  private static void readerOf(ClassWriter cw, String owner, String fname) {
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "f", "()I", null, null);
    mv.visitCode();
    mv.visitFieldInsn(GETSTATIC, owner, fname, "[I");
    mv.visitInsn(ICONST_0);
    mv.visitInsn(IALOAD);
    mv.visitInsn(IRETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
  }

  private static byte[] mhWrite(String owner, int version) {
    ClassWriter cw = table(owner, version, ACC_PUBLIC, "T");
    readerOf(cw, owner, "T");
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "reset", "()V", null, null);
    mv.visitCode();
    mv.visitLdcInsn(new Handle(H_PUTSTATIC, owner, "T", "[I", false));
    mv.visitInsn(ICONST_1);
    mv.visitIntInsn(NEWARRAY, T_INT);
    mv.visitInsn(DUP);
    mv.visitInsn(ICONST_0);
    mv.visitIntInsn(BIPUSH, 99);
    mv.visitInsn(IASTORE);
    mv.visitMethodInsn(INVOKEVIRTUAL, "java/lang/invoke/MethodHandle", "invokeExact", "([I)V", false);
    mv.visitInsn(RETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  private static byte[] named(String owner, String fname) {
    ClassWriter cw = table(owner, 65, ACC_PUBLIC, fname);
    readerOf(cw, owner, fname);
    cw.visitEnd();
    return cw.toByteArray();
  }

  private static byte[] nestTable(String owner, String member) {
    return nestTable(owner, member, 61);
  }

  private static byte[] nestReader(String owner, String host) {
    return nestReader(owner, host, 61);
  }

  private static byte[] nestTable(String owner, String member, int version) {
    ClassWriter cw = table(owner, version, ACC_PRIVATE, "T");
    if (member != null) {
      cw.visitNestMember(member);
    }
    cw.visitEnd();
    return cw.toByteArray();
  }

  private static byte[] nestReader(String owner, String host, int version) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
    cw.visit(version, ACC_PUBLIC | ACC_SUPER, owner, null, "java/lang/Object", null);
    cw.visitNestHost(host);
    readerOf(cw, host, "T");
    cw.visitEnd();
    return cw.toByteArray();
  }

  /**
   * Round 3. F is a triple whose name the design reads as a string; the pinned JVM compares a name's bytes, and accepts an overlong
   * modified UTF-8 form below class-file version 48 (above it: ClassFormatError, "Illegal UTF8 string"):
   * <ul>
   *   <li>OvlTwin (47): T:[I named "A" in plain bytes (41) = {1}, and one named "A" in an overlong form (c1 81) = {2}; f() reads
   *       the overlong one. ASM, core reflection and findStaticGetter see two fields A:[I;
   *   <li>OvlCtl (47): the same two fields; f() reads the plain one (the control);
   *   <li>OvlOnly (47): only the overlong field; f() reads it;
   *   <li>OvlRef (47) reads OvD.A through an overlong name; OvD (65) declares the plain A = {1};
   *   <li>Ovl48 (48): OvlTwin at version 48.
   * </ul>
   * Field names that JVMS 4.2.2 allows and the IR's strings may not carry: NameNul (U+0000), NameSurr (an unpaired surrogate),
   * NamePair (a surrogate pair). ScalarCV: a static final J with a ConstantValue of 7 and no initializer.
   */
  private static Map<String, byte[]> generated3() {
    Map<String, byte[]> out = new LinkedHashMap<>();
    out.put("review/OvlTwin", overlong("review/OvlTwin", 47, true, true));
    out.put("review/OvlCtl", overlong("review/OvlCtl", 47, true, false));
    out.put("review/OvlOnly", overlong("review/OvlOnly", 47, false, true));
    out.put("review/OvD", table("review/OvD", 65, ACC_PUBLIC, "A").toByteArray());
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(47, ACC_PUBLIC | ACC_SUPER, "review/OvlRef", null, "java/lang/Object", null);
    readerOf(cw, "review/OvD", "QQ");
    cw.visitEnd();
    out.put("review/OvlRef", toOverlong(cw.toByteArray()));
    out.put("review/Ovl48", overlong("review/Ovl48", 48, true, true));
    out.put("review/NameNul", named("review/NameNul", "a\u0000b"));
    out.put("review/NameSurr", named("review/NameSurr", "a\ud800b"));
    out.put("review/NamePair", named("review/NamePair", "a😀b"));
    cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, "review/ScalarCV", null, "java/lang/Object", null);
    cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "T", "J", null, 7L).visitEnd();
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "f", "()J", null, null);
    mv.visitCode();
    mv.visitFieldInsn(GETSTATIC, "review/ScalarCV", "T", "J");
    mv.visitInsn(LRETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    cw.visitEnd();
    out.put("review/ScalarCV", cw.toByteArray());
    return out;
  }

  /** Fields A (plain) = {1} when {@code plain}, and QQ = {2}, renamed to "A" in the overlong form c1 81; f() reads one of them. */
  private static byte[] overlong(String owner, int version, boolean plain, boolean readOverlong) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(version, ACC_PUBLIC | ACC_SUPER, owner, null, "java/lang/Object", null);
    if (plain) {
      cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "A", "[I", null, null).visitEnd();
    }
    cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "QQ", "[I", null, null).visitEnd();
    MethodVisitor mv = cw.visitMethod(ACC_STATIC, "<clinit>", "()V", null, null);
    mv.visitCode();
    for (String[] f : plain ? new String[][] {{"A", "1"}, {"QQ", "2"}} : new String[][] {{"QQ", "2"}}) {
      mv.visitInsn(ICONST_1);
      mv.visitIntInsn(NEWARRAY, T_INT);
      mv.visitInsn(DUP);
      mv.visitInsn(ICONST_0);
      mv.visitInsn(ICONST_0 + Integer.parseInt(f[1]));
      mv.visitInsn(IASTORE);
      mv.visitFieldInsn(PUTSTATIC, owner, f[0], "[I");
    }
    mv.visitInsn(RETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    readerOf(cw, owner, readOverlong ? "QQ" : "A");
    cw.visitEnd();
    return toOverlong(cw.toByteArray());
  }

  /** The class file with its one Utf8 entry "QQ" replaced by the two bytes c1 81: "A" in an overlong form. */
  private static byte[] toOverlong(byte[] b) {
    byte[] from = {0, 2, 'Q', 'Q'};
    int at = -1;
    for (int i = 0; i + from.length <= b.length; i++) {
      if (java.util.Arrays.equals(b, i, i + from.length, from, 0, from.length)) {
        if (at >= 0) {
          throw new IllegalStateException("two Utf8 entries QQ");
        }
        at = i;
      }
    }
    byte[] c = b.clone();
    c[at + 2] = (byte) 0xc1;
    c[at + 3] = (byte) 0x81;
    return c;
  }

  /**
   * Round 4. D1's "nestmates included" against the class-file version: the pinned JVM reads NestHost and NestMembers only from
   * version 55 (JVMS 4.7, Table 4.7-B), and ASM at every version. Each pair is round 2's NtD/NtC (D declares a private static final
   * T:[I = {1} and lists the reader in NestMembers; the reader's NestHost names D; f() reads T[0]) at other versions:
   * <ul>
   *   <li>NestOld: D and the reader at 52; NestOldA: D at 54, the reader at 55; NestOldB: D at 55, the reader at 54;
   *   <li>Nest55 (the control): both at 55.
   * </ul>
   * R3-N3's sentence against version 50: Fm50 (version 50, round 3's NewMerge with no StackMapTable: the type checker fails, and
   * HotSpot verifies the class again with the inference verifier, which loads both classes of the merge), Fm50F (the same with its
   * StackMapTable) and Fm51 (version 51 with none: no second verifier). FmP and FmQ are the merged classes.
   */
  private static Map<String, byte[]> generated4() {
    Map<String, byte[]> out = new LinkedHashMap<>();
    out.put("review/NoD", nestTable("review/NoD", "review/NestOld", 52));
    out.put("review/NestOld", nestReader("review/NestOld", "review/NoD", 52));
    out.put("review/NaD", nestTable("review/NaD", "review/NestOldA", 54));
    out.put("review/NestOldA", nestReader("review/NestOldA", "review/NaD", 55));
    out.put("review/NbD", nestTable("review/NbD", "review/NestOldB", 55));
    out.put("review/NestOldB", nestReader("review/NestOldB", "review/NbD", 54));
    out.put("review/NcD", nestTable("review/NcD", "review/Nest55", 55));
    out.put("review/Nest55", nestReader("review/Nest55", "review/NcD", 55));
    for (String c : List.of("review/FmP", "review/FmQ")) {
      ClassWriter cw = new ClassWriter(0);
      cw.visit(49, ACC_PUBLIC | ACC_SUPER, c, null, "java/lang/Object", null);
      cw.visitEnd();
      out.put(c, cw.toByteArray());
    }
    out.put("review/Fm50", failMerge("review/Fm50", 50, false, 8));
    out.put("review/Fm50F", failMerge("review/Fm50F", 50, true, 9));
    out.put("review/Fm51", failMerge("review/Fm51", 51, false, 10));
    return out;
  }

  /** T:[I = {k}; h(Z, FmP, FmQ) returns one of them through a join; f() reads T[0]. With or without the StackMapTable. */
  private static byte[] failMerge(String owner, int version, boolean frames, int k) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS | (frames ? ClassWriter.COMPUTE_FRAMES : 0)) {
      @Override
      protected String getCommonSuperClass(String a, String b) {
        return "java/lang/Object";
      }
    };
    cw.visit(version, ACC_PUBLIC | ACC_SUPER, owner, null, "java/lang/Object", null);
    cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "T", "[I", null, null).visitEnd();
    MethodVisitor mv = cw.visitMethod(ACC_STATIC, "<clinit>", "()V", null, null);
    mv.visitCode();
    mv.visitInsn(ICONST_1);
    mv.visitIntInsn(NEWARRAY, T_INT);
    mv.visitInsn(DUP);
    mv.visitInsn(ICONST_0);
    mv.visitIntInsn(BIPUSH, k);
    mv.visitInsn(IASTORE);
    mv.visitFieldInsn(PUTSTATIC, owner, "T", "[I");
    mv.visitInsn(RETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    mv = cw.visitMethod(ACC_STATIC, "h", "(ZLreview/FmP;Lreview/FmQ;)Ljava/lang/Object;", null, null);
    mv.visitCode();
    Label second = new Label();
    Label join = new Label();
    mv.visitVarInsn(ILOAD, 0);
    mv.visitJumpInsn(IFEQ, second);
    mv.visitVarInsn(ALOAD, 1);
    mv.visitJumpInsn(GOTO, join);
    mv.visitLabel(second);
    mv.visitVarInsn(ALOAD, 2);
    mv.visitLabel(join);
    mv.visitInsn(ARETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    readerOf(cw, owner, "T");
    cw.visitEnd();
    return cw.toByteArray();
  }

  // ---- round 5: the nest host that no JVM loads before the read; CF4's reach; version 50 -------------------------------------

  /**
   * Round 5. D1's nests through a third class: D (H5xD: a private static final T:[I = {1} by a <clinit> in the form) and the reader
   * (H5xR: f() reads T[0]) are at 65 and name the nest host H5x in NestHost; H5x, at 65, lists both in NestMembers. Each passes CF1,
   * CF2 and CF4, and ASM reads the nest {H5x, H5xD, H5xR}. JVMS 5.4.4: when the nest host cannot be resolved, a class is its own nest
   * host; the pinned JVM loads H5x for the access check of the getstatic, and nothing before it (L12 links the reader, D4 defines D
   * alone):
   * <ul>
   *   <li>H5ok: the control, H5x well-formed;
   *   <li>H5dup: NestMembers twice; H5both: NestHost and NestMembers; H5len: NestMembers 2 bytes longer than its count; H5src:
   *       SourceFile twice (each a ClassFormatError of the pinned JVM; ASM reads the last NestMembers, and the rest);
   *   <li>H5fin: H5x's superclass Fin5 is final (all the bytes well-formed); H5miss: H5x's superclass Gone5 is on no class path
   *       (outside A, standing condition 1: the JVM tries to load a class and does not find it).
   * </ul>
   * Where (iii) does hold: H5rdup (D is the host; the reader holds NestHost twice: the JVM does not load the reader, which L12 links)
   * and H5ddup (D is the host and holds NestMembers twice: D4 cannot define D). CF4's minor version: Nest551 and N551D at 55.1 (in;
   * the pinned JVM reads the nests). R4-N2's words at 50: Fm50W, version 50, whose h(I)I has a StackMapTable frame that does not
   * type-check (local 0 a float at the join) and verifies by inference, loading nothing: the pinned JVM verifies it again and links D.
   */
  private static Map<String, byte[]> generated5() {
    Map<String, byte[]> out = new LinkedHashMap<>();
    for (String kind : List.of("ok", "dup", "both", "len", "src", "fin", "miss")) {
      String h = "review/H5" + kind;
      out.put(h, host5(h, kind, h + "D", h + "R"));
      ClassWriter cw = table(h + "D", 65, ACC_PRIVATE, "T");
      cw.visitNestHost(h);
      cw.visitEnd();
      out.put(h + "D", cw.toByteArray());
      cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
      cw.visit(65, ACC_PUBLIC | ACC_SUPER, h + "R", null, "java/lang/Object", null);
      cw.visitNestHost(h);
      readerOf(cw, h + "D", "T");
      cw.visitEnd();
      out.put(h + "R", cw.toByteArray());
    }
    ClassWriter fin = new ClassWriter(0);
    fin.visit(65, ACC_PUBLIC | ACC_FINAL | ACC_SUPER, "review/Fin5", null, "java/lang/Object", null);
    fin.visitEnd();
    out.put("review/Fin5", fin.toByteArray());
    ClassWriter cw = table("review/H5rdupD", 65, ACC_PRIVATE, "T");
    cw.visitNestMember("review/H5rdupR");
    cw.visitEnd();
    out.put("review/H5rdupD", cw.toByteArray());
    cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, "review/H5rdupR", null, "java/lang/Object", null);
    cw.visitNestHost("review/H5rdupD");
    cw.visitAttribute(classes("NestHost", false, 0, "review/H5rdupD"));
    readerOf(cw, "review/H5rdupD", "T");
    cw.visitEnd();
    out.put("review/H5rdupR", cw.toByteArray());
    cw = table("review/H5ddupD", 65, ACC_PRIVATE, "T");
    cw.visitNestMember("review/H5ddupR");
    cw.visitAttribute(classes("NestMembers", true, 0, "review/H5ddupR"));
    cw.visitEnd();
    out.put("review/H5ddupD", cw.toByteArray());
    out.put("review/H5ddupR", nestReader("review/H5ddupR", "review/H5ddupD", 65));
    out.put("review/N551D", nestTable("review/N551D", "review/Nest551", 1 << 16 | 55));
    out.put("review/Nest551", nestReader("review/Nest551", "review/N551D", 1 << 16 | 55));
    out.put("review/Fm50W", wrongFrame50());
    return out;
  }

  /** The nest host of {@link #generated5()}: its NestMembers lists d and r, with the defect that {@code kind} names. */
  private static byte[] host5(String owner, String kind, String d, String r) {
    ClassWriter cw = new ClassWriter(0);
    String sup = kind.equals("fin") ? "review/Fin5" : kind.equals("miss") ? "review/Gone5" : "java/lang/Object";
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, owner, null, sup, null);
    switch (kind) {
      case "dup" -> cw.visitAttribute(classes("NestMembers", true, 0, d, r));
      case "both" -> cw.visitNestHost("review/Other5");
      case "len" -> cw.visitAttribute(classes("NestMembers", true, 2, d, r));
      case "src" -> {
        cw.visitSource("H5src.java", null);
        cw.visitAttribute(new org.objectweb.asm.Attribute("SourceFile") {
          @Override
          protected org.objectweb.asm.ByteVector write(ClassWriter w, byte[] code, int len, int maxStack, int maxLocals) {
            return new org.objectweb.asm.ByteVector().putShort(w.newUTF8("Other5.java"));
          }
        });
      }
      default -> { }
    }
    if (!kind.equals("len")) {
      cw.visitNestMember(d);
      cw.visitNestMember(r);
    }
    cw.visitEnd();
    return cw.toByteArray();
  }

  /** An attribute written as given: a list of classes (with its count when {@code counted}, as NestMembers) and {@code pad} zero bytes. */
  private static org.objectweb.asm.Attribute classes(String name, boolean counted, int pad, String... classes) {
    return new org.objectweb.asm.Attribute(name) {
      @Override
      protected org.objectweb.asm.ByteVector write(ClassWriter w, byte[] code, int len, int maxStack, int maxLocals) {
        org.objectweb.asm.ByteVector v = new org.objectweb.asm.ByteVector();
        if (counted) {
          v.putShort(classes.length);
        }
        for (String c : classes) {
          v.putShort(w.newClass(c));
        }
        for (int i = 0; i < pad; i++) {
          v.putByte(0);
        }
        return v;
      }
    };
  }

  /** Fm50W: version 50, T:[I = {11}, f() reads T[0]; h(I)I joins with a frame that says local 0 is a float (it is an int). */
  private static byte[] wrongFrame50() {
    return wrongFrame50("review/Fm50W", 50);
  }

  private static byte[] wrongFrame50(String owner, int version) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(version, ACC_PUBLIC | ACC_SUPER, owner, null, "java/lang/Object", null);
    cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "T", "[I", null, null).visitEnd();
    MethodVisitor mv = cw.visitMethod(ACC_STATIC, "<clinit>", "()V", null, null);
    mv.visitCode();
    mv.visitInsn(ICONST_1);
    mv.visitIntInsn(NEWARRAY, T_INT);
    mv.visitInsn(DUP);
    mv.visitInsn(ICONST_0);
    mv.visitIntInsn(BIPUSH, 11);
    mv.visitInsn(IASTORE);
    mv.visitFieldInsn(PUTSTATIC, owner, "T", "[I");
    mv.visitInsn(RETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    mv = cw.visitMethod(ACC_STATIC, "h", "(I)I", null, null);
    mv.visitCode();
    Label join = new Label();
    mv.visitVarInsn(ILOAD, 0);
    mv.visitJumpInsn(IFEQ, join);
    mv.visitInsn(ICONST_1);
    mv.visitInsn(IRETURN);
    mv.visitLabel(join);
    mv.visitFrame(F_NEW, 1, new Object[] {FLOAT}, 0, new Object[0]);
    mv.visitInsn(ICONST_2);
    mv.visitInsn(IRETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    readerOf(cw, owner, "T");
    cw.visitEnd();
    return cw.toByteArray();
  }

  /**
   * Round 5, F9 without a malformed class file: javac (release 21) compiles HfOuter.java, where HfOuter extends HfBase and nests B
   * (private static final int[] T = {1}) and A (f() reads B.T[0]: javac writes the getstatic, the three classes a nest with host
   * HfOuter); then HfBase.java alone, where HfBase is now final (separate compilation). The pinned JVM cannot load HfOuter.
   */
  private static Map<String, byte[]> javac5() throws IOException {
    Map<String, byte[]> out = javac("HfOuter.java", "package review;\n\nclass HfBase {}\n\nclass HfOuter extends HfBase {\n"
        + "  static class B {\n    private static final int[] T = {1};\n  }\n\n"
        + "  static class A {\n    public static int f() {\n      return B.T[0];\n    }\n  }\n}\n");
    out.putAll(javac("HfBase.java", "package review;\n\nfinal class HfBase {}\n"));
    return out;
  }

  /**
   * Round 6, the fifth redesign's D1 ("Loaded before the read"). Each class at 65 and through CF1, CF2 and CF4; T:[I = {1} by a
   * {@code <clinit>} in the form, f() reads T[0].
   * <ul>
   *   <li>Reads that D1 links, with nests whose host the pinned JVM cannot load (round 5's defects): H6self (D reads its own private
   *       T; D's NestHost is H6selfH, which holds NestMembers twice); H6pkg (D and T package-private, the reader in D's package,
   *       both with NestHost H6pkgH, which holds SourceFile twice); H6prot (T protected, the reader in D's package, both with NestHost
   *       H6protH, whose superclass Fin5 is final); H6pub (D review/p6/H6pubD public, T public, D's NestHost review/p6/H6pubH with
   *       NestMembers twice; the reader in another package). The JVM reads each without a nest test.
   *   <li>Reads that D1 does not link, which the JVMS lets in (costs): S6ok (the reference names S6okSub, a subclass of D that
   *       declares no T; JLS 13.1's qualifying type), P6 (T protected in review/p6/P6D, the reader P6R a subclass in another
   *       package).
   *   <li>R5-N2 by version: Fm50W1, Fm50W at 50.1 (JVMS 4.10 lets a JVM choose to fail over at 50.0 only; HotSpot fails over at
   *       every minor of 50).
   * </ul>
   */
  private static Map<String, byte[]> generated6() {
    Map<String, byte[]> out = new LinkedHashMap<>();
    out.put("review/H6selfH", host5("review/H6selfH", "dup", "review/H6self", "review/H6self"));
    ClassWriter cw = table("review/H6self", 65, ACC_PRIVATE, "T");
    cw.visitNestHost("review/H6selfH");
    readerOf(cw, "review/H6self", "T");
    cw.visitEnd();
    out.put("review/H6self", cw.toByteArray());
    for (String[] k : new String[][] {{"pkg", "src", "0"}, {"prot", "fin", "" + ACC_PROTECTED}}) {
      String h = "review/H6" + k[0];
      out.put(h + "H", host5(h + "H", k[1], h + "D", h + "R"));
      cw = table(h + "D", 65, Integer.parseInt(k[2]), "T");
      cw.visitNestHost(h + "H");
      cw.visitEnd();
      byte[] d = cw.toByteArray();
      out.put(h + "D", k[0].equals("pkg") ? notPublic(d) : d);
      cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
      cw.visit(65, ACC_PUBLIC | ACC_SUPER, h + "R", null, "java/lang/Object", null);
      cw.visitNestHost(h + "H");
      readerOf(cw, h + "D", "T");
      cw.visitEnd();
      out.put(h + "R", cw.toByteArray());
    }
    ClassWriter fin = new ClassWriter(0);
    fin.visit(65, ACC_PUBLIC | ACC_FINAL | ACC_SUPER, "review/Fin5", null, "java/lang/Object", null);
    fin.visitEnd();
    out.put("review/Fin5", fin.toByteArray());
    out.put("review/p6/H6pubH", host5("review/p6/H6pubH", "dup", "review/p6/H6pubD", "review/p6/H6pubD"));
    cw = table("review/p6/H6pubD", 65, ACC_PUBLIC, "T");
    cw.visitNestHost("review/p6/H6pubH");
    cw.visitEnd();
    out.put("review/p6/H6pubD", cw.toByteArray());
    cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, "review/H6pubR", null, "java/lang/Object", null);
    readerOf(cw, "review/p6/H6pubD", "T");
    cw.visitEnd();
    out.put("review/H6pubR", cw.toByteArray());
    cw = table("review/S6okD", 65, ACC_PUBLIC, "T");
    cw.visitEnd();
    out.put("review/S6okD", cw.toByteArray());
    cw = new ClassWriter(0);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, "review/S6okSub", null, "review/S6okD", null);
    cw.visitEnd();
    out.put("review/S6okSub", cw.toByteArray());
    cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, "review/S6okR", null, "java/lang/Object", null);
    readerOf(cw, "review/S6okSub", "T");
    cw.visitEnd();
    out.put("review/S6okR", cw.toByteArray());
    cw = table("review/p6/P6D", 65, ACC_PROTECTED, "T");
    cw.visitEnd();
    out.put("review/p6/P6D", cw.toByteArray());
    cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, "review/P6R", null, "review/p6/P6D", null);
    readerOf(cw, "review/p6/P6D", "T");
    cw.visitEnd();
    out.put("review/P6R", cw.toByteArray());
    out.put("review/Fm50W1", wrongFrame50("review/Fm50W1", 1 << 16 | 50));
    return out;
  }

  /** The class file with ACC_PUBLIC cleared in its access_flags (after the constant pool). */
  private static byte[] notPublic(byte[] b) {
    ClassReader r = new ClassReader(b);
    byte[] x = b.clone();
    int at = r.header;
    int flags = u2(x, at) & ~ACC_PUBLIC;
    x[at] = (byte) (flags >> 8);
    x[at + 1] = (byte) flags;
    return x;
  }

  /**
   * Round 6, the class that the reference names, with javac's bytes only: javac (release 21) compiles S6.java, where S6R's f()
   * reads S6Sub.T[0] and T is declared in S6Sub's superclass S6D (javac writes the qualifying type S6Sub, JLS 13.1); then S6D.java
   * alone, where S6D is now final (separate compilation). The pinned JVM cannot load S6Sub. Round 5's D1 resolved through S6Sub and
   * let the read in; the fifth redesign's does not link it.
   */
  private static Map<String, byte[]> javac6() throws IOException {
    Map<String, byte[]> out = javac("S6.java", "package review;\n\nclass S6D {\n  static final int[] T = {1};\n}\n\n"
        + "class S6Sub extends S6D {}\n\nclass S6R {\n  public static int f() {\n    return S6Sub.T[0];\n  }\n}\n");
    out.putAll(javac("S6D.java", "package review;\n\nfinal class S6D {\n  static final int[] T = {1};\n}\n"));
    return out;
  }

  /**
   * Round 5, CF4 at 45.3: Old45's g()I (bipush 7, ireturn) at 45.3, then the same bytes at 45.0, then at 45.0 with the Code
   * attribute in the layout of 45.0 to 45.2 that the old JVMS gave (u1 max_stack, u1 max_locals, u2 code_length).
   */
  private static void old45() {
    System.out.println("== (generated, round 5: Old45 at 45.3 and 45.0, against CF4's Code from 45.3)");
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(V1_1, ACC_PUBLIC | ACC_SUPER, "review/Old45", null, "java/lang/Object", null);
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "g", "()I", null, null);
    mv.visitCode();
    mv.visitIntInsn(BIPUSH, 7);
    mv.visitInsn(IRETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    cw.visitEnd();
    byte[] neu = cw.toByteArray();
    byte[] zero = neu.clone();
    zero[4] = 0;
    zero[5] = 0;
    byte[] old = oldCode(zero);
    for (Object[] c : new Object[][] {{"45.3", neu}, {"45.0", zero}, {"45.0, the Code of 45.0 to 45.2", old}}) {
      byte[] x = (byte[]) c[1];
      String rule;
      String asm;
      try {
        ClassNode cn = node(x);
        MethodNode g = method(cn, "g");
        asm = "ASM reads g()I as " + g.instructions.size() + " instructions";
        String why = cf(x);
        rule = why == null ? "the reader's rules pass" : "the run stops (" + why + ")";
      } catch (RuntimeException e) {
        asm = "ASM cannot read it (" + e.getClass().getName() + ")";
        rule = "the reader cannot parse it: the run stops";
      }
      String jvm;
      try {
        Loader l = new Loader(Map.of("review/Old45", x));
        jvm = "JVM g() " + call(l, "review/Old45", "g");
      } catch (Throwable t) {
        jvm = "JVM throws " + thrown(t);
      }
      System.out.println("Old45 (" + c[0] + "): " + rule + "; " + asm + "; " + jvm);
    }
  }

  /** The class file with every Code attribute in the layout of 45.0 to 45.2: u1 max_stack, u1 max_locals, u2 code_length. */
  private static byte[] oldCode(byte[] b) {
    ByteArrayOutputStream o = new ByteArrayOutputStream();
    int n = u2(b, 8);
    int at = 10;
    int code = -1;
    for (int i = 1; i < n; i++) {
      int tag = b[at] & 0xFF;
      switch (tag) {
        case 1 -> {
          int len = u2(b, at + 1);
          if (new String(b, at + 3, len, StandardCharsets.ISO_8859_1).equals("Code")) {
            code = i;
          }
          at += 3 + len;
        }
        case 3, 4, 9, 10, 11, 12, 17, 18 -> at += 5;
        case 5, 6 -> {
          at += 9;
          i++;
        }
        case 7, 8, 16, 19, 20 -> at += 3;
        case 15 -> at += 4;
        default -> throw new IllegalStateException("constant pool tag " + tag);
      }
    }
    int p = at + 6;
    p += 2 + 2 * u2(b, p);
    o.write(b, 0, p);
    for (int kind = 0; kind < 2; kind++) {
      int count = u2(b, p);
      o.write(b, p, 2);
      p += 2;
      for (int k = 0; k < count; k++) {
        o.write(b, p, 8);
        int attrs = u2(b, p + 6);
        p += 8;
        for (int a = 0; a < attrs; a++) {
          int len = u2(b, p + 2) << 16 | u2(b, p + 4);
          if (u2(b, p) == code) {
            int shorter = len - 4;
            o.write(b, p, 2);
            o.write(new byte[] {(byte) (shorter >>> 24), (byte) (shorter >>> 16), (byte) (shorter >>> 8), (byte) shorter}, 0, 4);
            o.write(b[p + 7]);
            o.write(b[p + 9]);
            o.write(b[p + 12]);
            o.write(b[p + 13]);
            o.write(b, p + 14, len - 8);
          } else {
            o.write(b, p, 6 + len);
          }
          p += 6 + len;
        }
      }
    }
    o.write(b, p, b.length - p);
    return o.toByteArray();
  }

  // ---- round 3: the lifter's JVM options against D4's check before first use ------------------------------------------------

  /**
   * D4's check before first use: "its input arguments name no -javaagent, -agentlib or -agentpath". It prints what that check
   * sees, the options of this JVM that load an agent or change what the platform loader gives, and three extractions D alone:
   * AgentD (T = {1} by its bytes; tools/Agent5.java, loaded by -Xruninstrument, rewrites it to {5}), LinkVec (D's other method
   * returns a jdk.incubator.vector.IntVector as a Vector: the verifier loads both, from a module that the default boot layer
   * leaves out), LinkBcp (the same with review/bcp/Derived and Base, which this mode writes into {@code dir} for
   * -Xbootclasspath/a) and LinkAsm (the same with ASM's ClassWriter and ClassVisitor: the tool's own library, which the platform
   * loader gives once it is a named module of the boot layer, since that loader hands the packages of the application loader's
   * modules to it).
   */
  private static void env(Path dir) throws Exception {
    Path bcp = Files.createDirectories(dir.resolve("review/bcp"));
    ClassWriter cw = new ClassWriter(0);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, "review/bcp/Base", null, "java/lang/Object", null);
    cw.visitEnd();
    Files.write(bcp.resolve("Base.class"), cw.toByteArray());
    cw = new ClassWriter(0);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, "review/bcp/Derived", null, "review/bcp/Base", null);
    cw.visitEnd();
    Files.write(bcp.resolve("Derived.class"), cw.toByteArray());
    List<String> args = java.lang.management.ManagementFactory.getRuntimeMXBean().getInputArguments();
    boolean agent = args.stream().anyMatch(x -> x.startsWith("-javaagent") || x.startsWith("-agentlib") || x.startsWith("-agentpath"));
    List<String> others = args.stream().filter(x -> x.startsWith("-Xrun") || x.startsWith("-Xbootclasspath") || x.startsWith("--add-modules")
        || x.startsWith("--patch-module") || x.startsWith("--upgrade-module-path") || x.startsWith("--limit-modules")
        || x.startsWith("--module-path") || x.startsWith("-Djdk.module")).map(x -> x.replaceAll("[:=].*", "")).toList();
    System.out.println("env: D4's check before first use (an input argument that starts -javaagent, -agentlib or -agentpath) finds "
        + (agent ? "an agent" : "no agent") + "; other options of this JVM that load an agent or change what the platform loader gives: "
        + (others.isEmpty() ? "none" : String.join(" ", others)));
    // Round 4: the third redesign's check (R3-N1), on the same JVM; and a class that -Djava.system.class.loader ran before main.
    System.out.println("env: the input arguments, without values: " + String.join(" ", args.stream().map(Probe5::argForm).toList()));
    String check = argCheck();
    System.out.println("env: D4's check before first use (round 4: every input argument on a closed list) " + check);
    if (System.getProperty("review.sys5") != null) {
      System.out.println("env: the property review.sys5 is \"" + System.getProperty("review.sys5") + "\": the class that"
          + " -Djava.system.class.loader names ran before main");
    }
    Map<String, byte[]> m = new LinkedHashMap<>();
    m.put("review/AgentD", table("review/AgentD", 52, ACC_PUBLIC, "T").toByteArray());
    m.put("review/LinkVec", linkTo("review/LinkVec", "jdk/incubator/vector/IntVector", "jdk/incubator/vector/Vector"));
    m.put("review/LinkBcp", linkTo("review/LinkBcp", "review/bcp/Derived", "review/bcp/Base"));
    m.put("review/LinkAsm", linkTo("review/LinkAsm", "org/objectweb/asm/ClassWriter", "org/objectweb/asm/ClassVisitor"));
    for (String d : m.keySet()) {
      Extracted e = extract(m, d, "T", "[I", List.of());
      System.out.println(simple(d) + ": D4 D alone, on a fresh thread of 8 MiB: " + describe(e) + "; the loader was asked for " + String.join(", ", e.asked));
      System.out.println(simple(d) + ": env form (round 4): " + (check.startsWith("FAILS") ? "a FAILURE OF THE TOOL (D4's check before first use)"
          : e.kind.equals("value") ? "IN, extracted " + e.text : "REFUSED at D4 (" + e.text + ")"));
    }
  }

  /**
   * Round 3, outside the round (M4's L32 has F7's second road): review/Fp (65), a final class with an int field x set to 1 by its
   * constructor, and review/Rd (47), whose {@code static int g(Fp)} reads {@code getfield Fp.x:I} through "x" in an overlong form
   * (c1 b8), and whose {@code h()} returns {@code g(new Fp())}. Writes both class files into {@code dir} (run.sh --deep lifts
   * Rd.g with the CLI) and prints what the JVM does.
   */
  private static void l32(Path dir) throws Exception {
    Path pkg = Files.createDirectories(dir.resolve("review"));
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER | ACC_FINAL, "review/Fp", null, "java/lang/Object", null);
    cw.visitField(ACC_PUBLIC, "x", "I", null, null).visitEnd();
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC, "<init>", "()V", null, null);
    mv.visitCode();
    mv.visitVarInsn(ALOAD, 0);
    mv.visitMethodInsn(INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false);
    mv.visitVarInsn(ALOAD, 0);
    mv.visitInsn(ICONST_1);
    mv.visitFieldInsn(PUTFIELD, "review/Fp", "x", "I");
    mv.visitInsn(RETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    cw.visitEnd();
    Map<String, byte[]> m = new LinkedHashMap<>();
    m.put("review/Fp", cw.toByteArray());
    cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(47, ACC_PUBLIC | ACC_SUPER, "review/Rd", null, "java/lang/Object", null);
    mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "g", "(Lreview/Fp;)I", null, null);
    mv.visitCode();
    mv.visitVarInsn(ALOAD, 0);
    mv.visitFieldInsn(GETFIELD, "review/Fp", "QQ", "I");
    mv.visitInsn(IRETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "h", "()I", null, null);
    mv.visitCode();
    mv.visitTypeInsn(NEW, "review/Fp");
    mv.visitInsn(DUP);
    mv.visitMethodInsn(INVOKESPECIAL, "review/Fp", "<init>", "()V", false);
    mv.visitMethodInsn(INVOKESTATIC, "review/Rd", "g", "(Lreview/Fp;)I", false);
    mv.visitInsn(IRETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    cw.visitEnd();
    byte[] rd = toOverlong(cw.toByteArray());
    rd[java.util.stream.IntStream.range(0, rd.length - 1).filter(i -> (rd[i] & 0xff) == 0xc1 && (rd[i + 1] & 0xff) == 0x81).findFirst().orElseThrow() + 1] = (byte) 0xb8;
    m.put("review/Rd", rd);
    for (Map.Entry<String, byte[]> e : m.entrySet()) {
      Files.write(pkg.resolve(simple(e.getKey()) + ".class"), e.getValue());
    }
    System.out.println("L32 (outside the round): Rd (47) " + nonCanonical(rd) + "; JVM h() = g(new Fp()) " + call(new Loader(m), "review/Rd", "h"));
  }

  /** T:[I = {1} by a <clinit> in the form, and a second method {@code static <to> g(<from>)} that returns its argument. */
  private static byte[] linkTo(String owner, String from, String to) {
    ClassWriter cw = table(owner, 65, ACC_PUBLIC, "T");
    MethodVisitor mv = cw.visitMethod(ACC_STATIC, "g", "(L" + from + ";)L" + to + ";", null, null);
    mv.visitCode();
    mv.visitVarInsn(ALOAD, 0);
    mv.visitInsn(ARETURN);
    mv.visitMaxs(1, 1);
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  private static final String[][] NARROW = {{"Z2", "Z", "2"}, {"Z3", "Z", "3"}, {"B300", "B", "300"}, {"Cm1", "C", "-1"}, {"S70000", "S", "70000"},
      {"PZ", "Z", null}, {"PB", "B", null}};

  /**
   * P5: the narrow fields of D2 hold what the JVM stores, and reflection reads what getstatic reads. Static final fields with a
   * ConstantValue out of their type's range, PZ and PB written by putstatic of 2 and 300 in a <clinit> in the form, and AZ, a [Z
   * whose element 0 bastore set from 2. g_<field>()I returns the field (or AZ[0]) as an int, as a lifted read would see it.
   */
  private static byte[] narrowConst() {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
    cw.visit(52, ACC_PUBLIC | ACC_SUPER, "review/NarrowConst", null, "java/lang/Object", null);
    for (String[] f : NARROW) {
      cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, f[0], f[1], null, f[2] == null ? null : Integer.valueOf(f[2])).visitEnd();
    }
    cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "AZ", "[Z", null, null).visitEnd();
    MethodVisitor mv = cw.visitMethod(ACC_STATIC, "<clinit>", "()V", null, null);
    mv.visitCode();
    mv.visitInsn(ICONST_2);
    mv.visitFieldInsn(PUTSTATIC, "review/NarrowConst", "PZ", "Z");
    mv.visitIntInsn(SIPUSH, 300);
    mv.visitFieldInsn(PUTSTATIC, "review/NarrowConst", "PB", "B");
    mv.visitInsn(ICONST_1);
    mv.visitIntInsn(NEWARRAY, T_BOOLEAN);
    mv.visitInsn(DUP);
    mv.visitInsn(ICONST_0);
    mv.visitInsn(ICONST_2);
    mv.visitInsn(BASTORE);
    mv.visitFieldInsn(PUTSTATIC, "review/NarrowConst", "AZ", "[Z");
    mv.visitInsn(RETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    for (String[] f : NARROW) {
      mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "g_" + f[0], "()I", null, null);
      mv.visitCode();
      mv.visitFieldInsn(GETSTATIC, "review/NarrowConst", f[0], f[1]);
      mv.visitInsn(IRETURN);
      mv.visitMaxs(0, 0);
      mv.visitEnd();
    }
    mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "g_AZ", "()I", null, null);
    mv.visitCode();
    mv.visitFieldInsn(GETSTATIC, "review/NarrowConst", "AZ", "[Z");
    mv.visitInsn(ICONST_0);
    mv.visitInsn(BALOAD);
    mv.visitInsn(IRETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  private static void narrow(Map<String, byte[]> bytes) {
    ClassNode n = node(bytes.get("review/NarrowConst"));
    System.out.println("NarrowConst: D2 " + d2(n, field(n, "Z2", "Z")) + "; D3 " + d3(n, bytes.get("review/NarrowConst")).text);
    List<String> names = new ArrayList<>();
    for (String[] f : NARROW) {
      names.add(f[0]);
    }
    names.add("AZ");
    Loader l = new Loader(bytes);
    for (String f : names) {
      String refl;
      try {
        Class<?> k = Class.forName("review.NarrowConst", true, l);
        Object v = k.getField(f).get(null);
        if (v instanceof boolean[] z) {
          v = z[0];
        }
        refl = v instanceof Boolean b ? (b ? "1" : "0") : v instanceof Character c ? Integer.toString(c) : String.valueOf(v);
      } catch (Throwable t) {
        refl = "throws " + thrown(t);
      }
      // Round 3: a scalar constant is read by D4 itself (D alone, findStaticGetter), so its narrow values are pinned too.
      String desc = f.equals("AZ") ? "[Z" : java.util.Arrays.stream(NARROW).filter(x -> x[0].equals(f)).findFirst().orElseThrow()[1];
      Extracted e = extract(bytes, "review/NarrowConst", f, desc, List.of());
      Object v = e.value instanceof boolean[] z ? Boolean.valueOf(z[0]) : e.value;
      String d4 = !e.kind.equals("value") ? describe(e) : v instanceof Boolean b ? (b ? "1" : "0") : v instanceof Character c ? Integer.toString(c) : String.valueOf(v);
      System.out.println("NarrowConst: " + f + (f.equals("AZ") ? "[0]" : "") + ": reflection " + refl + ", getstatic in g_" + f + "()I "
          + call(l, "review/NarrowConst", "g_" + f) + ", D4 D alone by findStaticGetter " + d4);
    }
  }

  /** F3: a <clinit> in the form (iconst_1, newarray int, putstatic, return) whose Code attribute declares the given frame. */
  private static byte[] frameClass(String owner, int maxStack, int maxLocals) {
    ClassWriter cw = new ClassWriter(0);
    cw.visit(52, ACC_PUBLIC | ACC_SUPER, owner, null, "java/lang/Object", null);
    cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "T", "[I", null, null).visitEnd();
    MethodVisitor mv = cw.visitMethod(ACC_STATIC, "<clinit>", "()V", null, null);
    mv.visitCode();
    mv.visitInsn(ICONST_1);
    mv.visitIntInsn(NEWARRAY, T_INT);
    mv.visitFieldInsn(PUTSTATIC, owner, "T", "[I");
    mv.visitInsn(RETURN);
    mv.visitMaxs(maxStack, maxLocals);
    mv.visitEnd();
    reader(cw, owner, "[I", false);
    cw.visitEnd();
    return cw.toByteArray();
  }

  /** P3: ldc of a dynamic constant of type J whose bootstrap calls System.nanoTime (ConstantBootstraps.invoke). D3 names it outside. */
  private static byte[] condyClock() {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
    cw.visit(55, ACC_PUBLIC | ACC_SUPER, "review/CondyClock", null, "java/lang/Object", null);
    cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "T", "[J", null, null).visitEnd();
    MethodVisitor mv = cw.visitMethod(ACC_STATIC, "<clinit>", "()V", null, null);
    mv.visitCode();
    mv.visitInsn(ICONST_1);
    mv.visitIntInsn(NEWARRAY, T_LONG);
    mv.visitInsn(DUP);
    mv.visitInsn(ICONST_0);
    Handle bsm = new Handle(H_INVOKESTATIC, "java/lang/invoke/ConstantBootstraps", "invoke",
        "(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/invoke/MethodHandle;[Ljava/lang/Object;)Ljava/lang/Object;", false);
    mv.visitLdcInsn(new ConstantDynamic("now", "J", bsm, new Handle(H_INVOKESTATIC, "java/lang/System", "nanoTime", "()J", false)));
    mv.visitInsn(LASTORE);
    mv.visitFieldInsn(PUTSTATIC, "review/CondyClock", "T", "[J");
    mv.visitInsn(RETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    reader(cw, "review/CondyClock", "[J", true);
    cw.visitEnd();
    return cw.toByteArray();
  }

  /** F2, third form: version 49, <clinit>()V flagged public and abstract, with code that reads the clock. HotSpot runs it. */
  private static byte[] clockInit3() {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(49, ACC_PUBLIC | ACC_SUPER, "review/ClockInit3", null, "java/lang/Object", null);
    cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "T", "[J", null, null).visitEnd();
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_ABSTRACT, "<clinit>", "()V", null, null);
    mv.visitCode();
    mv.visitInsn(ICONST_1);
    mv.visitIntInsn(NEWARRAY, T_LONG);
    mv.visitInsn(DUP);
    mv.visitInsn(ICONST_0);
    mv.visitMethodInsn(INVOKESTATIC, "java/lang/System", "nanoTime", "()J", false);
    mv.visitInsn(LASTORE);
    mv.visitFieldInsn(PUTSTATIC, "review/ClockInit3", "T", "[J");
    mv.visitInsn(RETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    reader(cw, "review/ClockInit3", "[J", true);
    cw.visitEnd();
    return cw.toByteArray();
  }

  /** f(): getstatic T, element 0 (an int or a long), returned; with no frames to compute for the version-52 class with fixed maxs. */
  private static void reader(ClassWriter cw, String owner, String desc, boolean computed) {
    boolean isLong = desc.equals("[J");
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "f", isLong ? "()J" : "()I", null, null);
    mv.visitCode();
    mv.visitFieldInsn(GETSTATIC, owner, "T", desc);
    mv.visitInsn(ICONST_0);
    mv.visitInsn(isLong ? LALOAD : IALOAD);
    mv.visitInsn(isLong ? LRETURN : IRETURN);
    mv.visitMaxs(computed ? 0 : 2, 0);
    mv.visitEnd();
  }

  // ---- helpers -------------------------------------------------------------------------------------------------------

  /** F6's repair, tried: the chain run's loader defines a class's supertypes before the class, deepest first, iteratively. */
  private static volatile boolean TOP_DOWN;

  /**
   * D4's loader as redesigned a second time: it defines D from its bytes and no other class. Asked for any other name, it records
   * the name and gives what its parent, the platform loader, gives (the pinned JDK), or nothing.
   */
  private static final class Alone extends ClassLoader {
    private final String name;
    private final byte[] bytes;
    final List<String> asked = java.util.Collections.synchronizedList(new ArrayList<>());

    Alone(String internal, byte[] bytes) {
      super("m5t1a-alone", ClassLoader.getPlatformClassLoader());
      this.name = internal.replace('/', '.');
      this.bytes = bytes;
    }

    @Override
    protected Class<?> loadClass(String n, boolean resolve) throws ClassNotFoundException {
      synchronized (getClassLoadingLock(n)) {
        if (n.equals(name)) {
          Class<?> c = findLoadedClass(n);
          return c != null ? c : defineClass(n, bytes, 0, bytes.length);
        }
        asked.add(n);
        return getParent().loadClass(n);
      }
    }
  }

  /** A loader of the probe's classes from their bytes; its parent is the platform loader, as the lifter's scratch loader's is. */
  private static class Loader extends ClassLoader {
    private final Map<String, byte[]> bytes;

    Loader(Map<String, byte[]> bytes) {
      super("m5t1a-probe", ClassLoader.getPlatformClassLoader());
      this.bytes = bytes;
    }

    @Override
    protected Class<?> loadClass(String name, boolean resolve) throws ClassNotFoundException {
      if (!TOP_DOWN || !bytes.containsKey(name.replace('.', '/'))) {
        return super.loadClass(name, resolve);
      }
      synchronized (getClassLoadingLock(name)) {
        // Post-order over the supertypes held by this loader, with an explicit stack: each class is defined after its
        // supertypes, so the JVM's resolution of a superclass or superinterface finds it loaded and nests no further.
        List<String> order = new ArrayList<>();
        Set<String> seen = new HashSet<>();
        java.util.ArrayDeque<Object[]> todo = new java.util.ArrayDeque<>();
        todo.push(new Object[] {name.replace('.', '/'), false});
        while (!todo.isEmpty()) {
          Object[] top = todo.pop();
          String c = (String) top[0];
          if ((Boolean) top[1]) {
            order.add(c);
            continue;
          }
          if (!seen.add(c) || findLoadedClass(c.replace('/', '.')) != null) {
            continue;
          }
          todo.push(new Object[] {c, true});
          ClassReader r = new ClassReader(bytes.get(c));
          List<String> supers = new ArrayList<>(List.of(r.getInterfaces()));
          if (r.getSuperName() != null) {
            supers.add(r.getSuperName());
          }
          for (String x : supers) {
            if (bytes.containsKey(x) && !seen.contains(x)) {
              todo.push(new Object[] {x, false});
            }
          }
        }
        for (String c : order) {
          if (findLoadedClass(c.replace('/', '.')) == null) {
            byte[] b = bytes.get(c);
            defineClass(c.replace('/', '.'), b, 0, b.length);
          }
        }
        return findLoadedClass(name);
      }
    }

    @Override
    protected Class<?> findClass(String name) throws ClassNotFoundException {
      byte[] b = bytes.get(name.replace('.', '/'));
      if (b == null) {
        throw new ClassNotFoundException(name);
      }
      return defineClass(name, b, 0, b.length);
    }
  }

  private static Map<String, byte[]> javac(String file, String text) throws IOException {
    JavaCompiler jc = ToolProvider.getSystemJavaCompiler();
    Path dir = Files.createTempDirectory("m5t1a-javac");
    try {
      Path src = dir.resolve(file);
      Files.writeString(src, text, StandardCharsets.UTF_8);
      Path out = Files.createDirectories(dir.resolve("out"));
      ByteArrayOutputStream err = new ByteArrayOutputStream();
      int rc = jc.run(null, null, err, "--release", "21", "-d", out.toString(), src.toString());
      if (rc != 0) {
        throw new IllegalStateException("javac " + file + ": " + err);
      }
      Map<String, byte[]> m = new TreeMap<>();
      try (var s = Files.walk(out)) {
        for (Path p : s.filter(x -> x.toString().endsWith(".class")).toList()) {
          String rel = out.relativize(p).toString().replace('\\', '/');
          m.put(rel.substring(0, rel.length() - ".class".length()), Files.readAllBytes(p));
        }
      }
      return m;
    } finally {
      try (var s = Files.walk(dir)) {
        s.sorted(java.util.Comparator.reverseOrder()).forEach(p -> p.toFile().delete());
      }
    }
  }

  private static ClassNode node(byte[] b) {
    ClassNode n = new ClassNode();
    new ClassReader(b).accept(n, 0);
    return n;
  }

  /** A class of the probe, or of the JDK (read from the platform's class files), or null. */
  private static ClassNode classNode(String name, Map<String, ClassNode> nodes) {
    ClassNode n = nodes.get(name);
    if (n != null) {
      return n;
    }
    try (InputStream in = ClassLoader.getPlatformClassLoader().getResourceAsStream(name + ".class")) {
      return in == null ? null : node(in.readAllBytes());
    } catch (IOException e) {
      return null;
    }
  }

  private static FieldNode field(ClassNode c, String name, String desc) {
    for (FieldNode f : c.fields) {
      if (f.name.equals(name) && f.desc.equals(desc)) {
        return f;
      }
    }
    return null;
  }

  private static MethodNode method(ClassNode c, String name) {
    for (MethodNode m : c.methods) {
      if (m.name.equals(name) && m.desc.startsWith("()")) {
        return m;
      }
    }
    return null;
  }

  private static Class<?> typeOf(String desc, ClassLoader l) throws ClassNotFoundException {
    return switch (desc) {
      case "Z" -> boolean.class;
      case "B" -> byte.class;
      case "S" -> short.class;
      case "C" -> char.class;
      case "I" -> int.class;
      case "J" -> long.class;
      default -> Class.forName(desc.startsWith("[") ? desc.replace('/', '.') : desc.substring(1, desc.length() - 1).replace('/', '.'), false, l);
    };
  }

  private static String descriptor(Class<?> c) {
    return org.objectweb.asm.Type.getDescriptor(c);
  }

  private static String thrown(Throwable t) {
    Throwable c = t instanceof ExceptionInInitializerError e && e.getCause() != null ? e.getCause() : t;
    String head = c.getClass().getName();
    return c instanceof NoClassDefFoundError || c instanceof IllegalAccessError || c instanceof ClassFormatError
        || c instanceof ReflectiveOperationException ? head + " (" + esc(String.valueOf(c.getMessage())).replaceAll(" @[0-9a-f]+", "") + ")" : head;
  }

  /** A name as printed: a newline as \n, another control character and every surrogate as \\uXXXX, so that each line is one line. */
  private static String esc(String s) {
    StringBuilder sb = new StringBuilder();
    for (char c : s.toCharArray()) {
      if (c == '\n') {
        sb.append("\\n");
      } else if (c < 0x20 || c == 0x7f || Character.isSurrogate(c)) {
        sb.append(String.format("\\u%04x", (int) c));
      } else {
        sb.append(c);
      }
    }
    return sb.toString();
  }

  private static String name(int op) {
    return org.objectweb.asm.util.Printer.OPCODES[op].toLowerCase(java.util.Locale.ROOT);
  }

  private static String pkg(String internal) {
    int i = internal.lastIndexOf('/');
    return i < 0 ? "" : internal.substring(0, i);
  }

  private static String simple(String internal) {
    return internal.substring(internal.lastIndexOf('/') + 1);
  }
}
