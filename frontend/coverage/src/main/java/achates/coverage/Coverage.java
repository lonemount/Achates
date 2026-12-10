package achates.coverage;

import achates.conformance.CaseFile;
import achates.conformance.CaseLint;
import achates.fixture.Fixture;
import achates.fixture.FixtureBuild;
import achates.fixture.FixtureError;
import achates.fixture.FixtureSet;
import achates.fixture.Milestone;
import achates.fixture.Part;
import achates.fixture.Resolver;
import achates.scan.ScanException;
import achates.scan.ScanReport;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassVisitor;
import org.objectweb.asm.Handle;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;
import org.objectweb.asm.util.Printer;

/**
 * The coverage rule (PLAN §9.3, {@code docs/fixture-format.md} section 3.3, {@code docs/testing.md} section 9). It checks
 * the requirements of every table of {@code plan/coverage.toml} up to a milestone against the active, judged parts of the
 * fixtures (their compiled methods, read from the build output of {@code achates fixtures build}) and the conformance case
 * files. It reads class files and runs nothing; it writes nothing.
 *
 * <p>Requirements add up: the opcodes, descriptors, tokens and operations of every table {@code [M<k>]} up to the milestone are
 * required, under every compiler that any of those tables lists (a later table that lists more compilers widens the earlier
 * requirements). A sub-table {@code [M<k>.<name>]} is required under its own compilers only: it neither widens nor is widened.
 *
 * <p>During a milestone (not {@code hard}) what the current milestone's tables add, their own requirements and their widening of
 * earlier ones to more compilers, is listed as pending and does not fail the run, as a missing golden does; the requirements of
 * earlier milestones, under the compilers of earlier tables, fail it. With {@code hard} every requirement fails it.
 *
 * <p>Tokens a fixture's {@code covers} names but no table lists are ignored: they neither satisfy nor break anything; the report
 * lists them as a note.
 */
public final class Coverage {
  private Coverage() {}

  /**
   * @param lines the report, one line each
   * @param missing the requirements that are not met and fail the run, one line each ({@code missing <kind> <item> (<compiler>)})
   * @param pending the requirements of the current milestone's tables that are not met yet; listed, they do not fail the run
   * @param errors what stopped the check (a bad table, a header error, a fixture that is not built); the check is not complete
   */
  public record Report(List<String> lines, List<String> missing, List<String> pending, List<String> errors) {
    /** 0 all met, 1 something is missing, 2 the check could not be made. */
    public int exitCode() {
      return !errors.isEmpty() ? 2 : missing.isEmpty() ? 0 : 1;
    }
  }

  /** What one judged method gives the rule: its opcodes and its descriptor. */
  record Facts(String id, Set<String> opcodes, List<String> params, String ret) {}

  /** One active, judged part under one compiler, with its judged methods. */
  record Seen(String compiler, Fixture fixture, Part part, List<Facts> methods) {}

  /** The fixtures under {@code tests/fixtures/review} are the reviewer's, not the test writer's suite: they never count. */
  static final String REVIEW = "review/";

  /** One requirement: {@code kind} is {@code opcode}, {@code descriptor}, {@code construct} or {@code reason}. */
  private record Req(String kind, String item, String compiler) {}

  /** Every table up to {@code milestone} fails the run, as `--milestone` asks for. */
  public static Report check(Path repo, int milestone, Path built, Path tableFile) throws IOException {
    return check(repo, milestone, true, built, tableFile);
  }

  /**
   * @param hard true: every requirement of every table up to {@code milestone} fails the run; false: the tables of
   *     {@code milestone} itself are only listed
   */
  public static Report check(Path repo, int milestone, boolean hard, Path built, Path tableFile) throws IOException {
    return check(repo, milestone, hard, built, tableFile, false);
  }

  /** As above; with {@code withWaiting} the fixtures that wait for a task are read as if it were done (docs/fixture-format.md section 3.1). */
  public static Report check(Path repo, int milestone, boolean hard, Path built, Path tableFile, boolean withWaiting) throws IOException {
    return check(repo, milestone, hard, built, tableFile, withWaiting, null);
  }

  /**
   * As above; with a {@code scan} (the JSON of {@code achates scan}, {@code docs/scan.md}) the report also says which reason codes the scan saw that no table lists, and which
   * codes the tables list that it never saw. Those are notes: they neither satisfy a requirement nor fail the run. A scan file that does not read is an error of the check.
   */
  public static Report check(Path repo, int milestone, boolean hard, Path built, Path tableFile, boolean withWaiting, Path scan) throws IOException {
    List<String> lines = new ArrayList<>();
    List<String> missing = new ArrayList<>();
    List<String> pending = new ArrayList<>();
    List<String> errors = new ArrayList<>();
    Map<String, Table> all;
    try {
      all = Table.parse(repo.relativize(tableFile.toAbsolutePath().normalize()).toString(), Files.readString(tableFile));
    } catch (Table.TableException e) {
      return new Report(lines, missing, pending, List.of(e.getMessage()));
    } catch (java.nio.file.NoSuchFileException e) {
      return new Report(lines, missing, pending, List.of(tableFile + ": no such file"));
    }
    List<Table> tables = all.values().stream().filter(t -> Milestone.isAtMost(t.milestone(), milestone)).toList();
    ScanReport scanned = null;
    if (scan != null) {
      try {
        scanned = ScanReport.read(Files.readAllBytes(scan));
      } catch (ScanException e) {
        errors.add(scan + ": not a scan report: " + e.getMessage());
      } catch (java.nio.file.NoSuchFileException e) {
        errors.add(scan + ": no such file");
      }
    }
    // Each requirement, and whether it fails the run. A requirement two tables ask for fails it when either does.
    Map<Req, Boolean> reqs = new LinkedHashMap<>();
    Map<String, Boolean> operations = new LinkedHashMap<>();
    Set<String> compilers = new LinkedHashSet<>();
    List<Table> mains = tables.stream().filter(t -> !t.sub()).toList();
    for (Table t : tables) {
      boolean early = hard || Milestone.isBefore(t.milestone(), milestone);
      for (Table with : t.sub() ? List.of(t) : mains) {
        // a main table's requirements are asked under the compilers of every main table; they fail the run when the
        // requirement comes from an earlier milestone and so does the compiler
        for (String c : with.compilers()) {
          compilers.add(c);
          boolean cEarly = hard || early && (t.sub() || Milestone.isBefore(with.milestone(), milestone));
          for (String o : t.opcodes()) {
            reqs.merge(new Req("opcode", o, c), cEarly, Boolean::logicalOr);
          }
          for (String d : t.descriptors()) {
            reqs.merge(new Req("descriptor", d, c), cEarly, Boolean::logicalOr);
          }
          for (String k : t.constructs()) {
            reqs.merge(new Req("construct", k, c), cEarly, Boolean::logicalOr);
          }
          for (String code : t.reasons()) {
            reqs.merge(new Req("reason", code, c), cEarly, Boolean::logicalOr);
          }
        }
      }
      for (String op : t.conformance()) {
        operations.merge(op, early, Boolean::logicalOr);
      }
    }
    lines.add(
        "coverage M" + milestone + ": tables " + (tables.isEmpty() ? "none" : String.join(", ", tables.stream().map(Table::key).toList()))
            + ", compilers " + String.join(", ", compilers));
    if (tables.isEmpty()) {
      lines.add("coverage: " + tableFile.getFileName() + " has no table up to M" + milestone + ": nothing is required");
    }

    List<Seen> seen = new ArrayList<>();
    if (!tables.isEmpty()) {
      FixtureSet set = FixtureSet.load(repo, List.of(), withWaiting);
      for (FixtureError e : set.errors()) {
        errors.add(e.toString());
      }
      if (!set.errors().isEmpty()) {
        errors.add(set.errors().size() + " header error(s) (run `achates fixtures lint`)");
      }
      collect(set, milestone, built, seen, errors);
    }
    if (!errors.isEmpty()) {
      return new Report(lines, missing, pending, errors);
    }

    int judged = (int) seen.stream().map(s -> s.compiler() + " " + s.fixture().key() + "::" + s.part().selectorText()).distinct().count();
    lines.add("  " + judged + " active judged part(s) counted (compiler, fixture, part); fixtures under review/ do not count");

    int met = 0;
    for (Map.Entry<Req, Boolean> e : reqs.entrySet()) {
      Req r = e.getKey();
      boolean ok =
          switch (r.kind()) {
            case "opcode" -> seen.stream().anyMatch(s -> s.compiler().equals(r.compiler()) && s.methods().stream().anyMatch(m -> m.opcodes().contains(r.item())));
            case "descriptor" -> {
              String want = r.item().substring(r.item().indexOf(':') + 1);
              boolean param = r.item().startsWith("param:");
              yield seen.stream().anyMatch(s -> s.compiler().equals(r.compiler()) && s.methods().stream().anyMatch(m -> param ? m.params().contains(want) : m.ret().equals(want)));
            }
            case "reason" -> seen.stream().anyMatch(s -> s.compiler().equals(r.compiler()) && rejects(s, r.item()));
            default -> seen.stream().anyMatch(s -> s.compiler().equals(r.compiler()) && carries(s, r.item()));
          };
      if (ok) {
        met++;
      } else {
        (e.getValue() ? missing : pending).add("missing " + r.kind() + " " + r.item() + " (" + r.compiler() + ")");
      }
    }
    Set<String> haveCases = new TreeSet<>();
    Path cases = repo.resolve(CaseLint.DIRECTORY);
    if (!operations.isEmpty()) {
      CaseLint.Report r = CaseLint.check(List.of(cases));
      for (CaseFile f : r.cases()) {
        haveCases.add(f.op().name());
      }
    }
    for (Map.Entry<String, Boolean> e : operations.entrySet()) {
      String op = e.getKey();
      if (haveCases.contains(op)) {
        met++;
      } else {
        (e.getValue() ? missing : pending)
            .add("missing conformance case file for " + op + " (" + CaseLint.DIRECTORY + "/" + op + ".case, valid under `achates conformance --check-cases`)");
      }
    }
    int required = reqs.size() + operations.size();
    if (mains.size() == tables.size()) {
      Map<String, Set<String>> items = new LinkedHashMap<>();
      reqs.keySet().forEach(r -> items.computeIfAbsent(r.kind(), k -> new LinkedHashSet<>()).add(r.item()));
      lines.add(
          "  opcodes " + items.getOrDefault("opcode", Set.of()).size() + ", descriptors " + items.getOrDefault("descriptor", Set.of()).size() + ", constructs "
              + items.getOrDefault("construct", Set.of()).size() + (items.containsKey("reason") ? ", reasons " + items.get("reason").size() : "") + " (each under " + compilers.size() + " compiler(s)), conformance operations " + operations.size() + ": " + met
              + " of " + required + " requirement(s) met");
    } else {
      lines.add("  " + required + " requirement(s) (each under the compilers of its table; a sub-table's under its own), including " + operations.size() + " conformance operation(s): " + met + " of " + required + " met");
    }

    Set<String> listed = new LinkedHashSet<>();
    tables.forEach(t -> t.constructs().forEach(c -> listed.add(c.replaceFirst("@(accept|reject)$", ""))));
    Set<String> unlisted = new TreeSet<>();
    for (Seen s : seen) {
      for (String t : s.part().covers()) {
        if (!listed.contains(t) && !listed.contains(t.replaceFirst("@.*$", ""))) {
          unlisted.add(t);
        }
      }
    }
    if (!unlisted.isEmpty()) {
      lines.add("  note: " + unlisted.size() + " covers token(s) that no table lists (ignored, docs/fixture-format.md section 3.3): " + String.join(" ", unlisted));
    }
    if (scanned != null) {
      lines.addAll(scanNotes(scan, scanned, tables));
    }
    lines.addAll(missing);
    if (!pending.isEmpty()) {
      lines.add("  " + pending.size() + " requirement(s) of M" + milestone + "'s tables still missing; listed, not failed (a milestone's own requirements, like its goldens, come while it runs):");
      pending.forEach(p -> lines.add("  pending " + p.substring("missing ".length())));
    }
    String tail = pending.isEmpty() ? "" : " (" + pending.size() + " of M" + milestone + "'s own listed above as pending)";
    lines.add(
        missing.isEmpty()
            ? "coverage M" + milestone + ": ok" + tail
            : "coverage M" + milestone + ": " + missing.size() + " requirement(s) missing (the test writer's: file them under Findings, write no fixture)" + tail);
    return new Report(lines, missing, pending, errors);
  }

  /** What a scan says about the reason codes, next to what the tables ask for (docs/scan.md section 5). */
  static List<String> scanNotes(Path file, ScanReport scan, List<Table> tables) {
    Set<String> tabled = new TreeSet<>();
    tables.forEach(t -> tabled.addAll(t.reasons()));
    Set<String> seen = new TreeSet<>();
    scan.reasons().forEach(c -> seen.add(c.code()));
    Set<String> unlisted = new TreeSet<>(seen);
    unlisted.removeAll(tabled);
    Set<String> unseen = new TreeSet<>(tabled);
    unseen.removeAll(seen);
    ScanReport.Summary s = scan.summary();
    List<String> out = new ArrayList<>();
    out.add("  scan " + file.getFileName() + ": " + s.methods() + " method(s) in " + scan.units().size() + " unit(s), " + s.rejected() + " rejected, " + seen.size() + " reason code(s) seen");
    if (!unlisted.isEmpty()) {
      out.add("  note: scan: " + unlisted.size() + " reason code(s) that the scan saw and no table lists (a reject fixture for each is the test writer's): " + String.join(" ", unlisted));
    }
    if (!unseen.isEmpty()) {
      out.add("  note: scan: " + unseen.size() + " reason code(s) that a table lists and the scan did not see: " + String.join(" ", unseen));
    }
    return out;
  }

  private static int hit(List<String> missing, String kind, String item, String compiler, boolean met) {
    if (met) {
      return 1;
    }
    missing.add("missing " + kind + " " + item + " (" + compiler + ")");
    return 0;
  }

  // ---- constructs -------------------------------------------------------------------------------------------------

  private static final Pattern VERDICT = Pattern.compile("(rule:[a-z][a-z0-9-]*)@(accept|reject)");

  /** True when the part is a {@code REJECT} one whose reasons hold {@code code} (a bare code: any detail). */
  static boolean rejects(Seen s, String code) {
    return !s.part().accept() && s.part().reasons().stream().anyMatch(r -> r.code().equals(code));
  }

  /**
   * True when the part carries the requirement {@code token}: the same {@code kind:name@width} (a requirement without a width is
   * met by any width), and, for a width, some judged method of the part that has it (a parameter, the return, or an instruction
   * of that width), so that a part of {@code int} methods does not satisfy {@code @long}.
   */
  static boolean carries(Seen s, String token) {
    Matcher v = VERDICT.matcher(token);
    if (v.matches()) {
      // rule:<name>@accept / @reject: a part that carries rule:<name> (with or without a width) and has that verdict
      return v.group(2).equals(s.part().accept() ? "accept" : "reject") && s.part().covers().stream().anyMatch(have -> have.replaceFirst("@.*$", "").equals(v.group(1)));
    }
    int at = token.indexOf('@');
    String width = at < 0 ? null : token.substring(at + 1);
    for (String have : s.part().covers()) {
      int h = have.indexOf('@');
      String haveWidth = h < 0 ? null : have.substring(h + 1);
      String haveName = h < 0 ? have : have.substring(0, h);
      String wantName = at < 0 ? token : token.substring(0, at);
      if (!haveName.equals(wantName) || width != null && !width.equals(haveWidth)) {
        continue;
      }
      if (width == null || s.methods().stream().anyMatch(m -> hasWidth(m, width))) {
        return true;
      }
    }
    return false;
  }

  private static final Set<String> INT_OPS = Set.of("IADD", "ISUB", "IMUL", "IDIV", "IREM", "INEG", "ISHL", "ISHR", "IUSHR", "IAND", "IOR", "IXOR", "IINC");
  private static final Set<String> LONG_OPS =
      Set.of("LADD", "LSUB", "LMUL", "LDIV", "LREM", "LNEG", "LSHL", "LSHR", "LUSHR", "LAND", "LOR", "LXOR", "LCMP", "I2L", "L2I");

  /** A parameter or the return of the width's JVM type, or (for {@code int} and {@code long}) one of its arithmetic instructions. */
  static boolean hasWidth(Facts m, String width) {
    List<String> types = new ArrayList<>(m.params());
    types.add(m.ret());
    return switch (width) {
      case "int" -> types.contains("I") || !java.util.Collections.disjoint(m.opcodes(), INT_OPS);
      case "long" -> types.contains("J") || !java.util.Collections.disjoint(m.opcodes(), LONG_OPS);
      case "boolean" -> types.contains("Z");
      case "byte" -> types.contains("B");
      case "short" -> types.contains("S");
      case "char" -> types.contains("C");
      case "ref" -> types.stream().anyMatch(t -> t.startsWith("L") || t.startsWith("["));
      default -> false;
    };
  }

  // ---- reading the build ------------------------------------------------------------------------------------------

  private static void collect(FixtureSet set, int milestone, Path built, List<Seen> seen, List<String> errors) throws IOException {
    for (Fixture f : set.fixtures()) {
      if (!f.executable() || f.key().startsWith(REVIEW) || !f.active(milestone)) {
        continue;
      }
      String shown = FixtureSet.DIRECTORY + "/" + f.key();
      for (String c : f.compilers()) {
        if (!FixtureBuild.wired(c, milestone)) {
          continue;
        }
        Path dir = FixtureBuild.classDir(built, c, f);
        if (!Files.isDirectory(dir)) {
          errors.add(shown + ": " + c + ": no build output at " + dir + " (run `achates fixtures build --out " + built + "`)");
          continue;
        }
        List<FixtureError> own = new ArrayList<>();
        List<Resolver.Resolved> resolved = new Resolver(f, dir).resolve(shown, milestone, own);
        own.forEach(e -> errors.add(e.toString()));
        Map<String, Map<String, Facts>> byClass = new HashMap<>();
        for (Resolver.Resolved r : resolved) {
          if (r.entries().isEmpty()) {   // a part that is not active has none; the file part's compilers are the fixture's
            continue;
          }
          List<Facts> methods = new ArrayList<>();
          for (Resolver.Entry e : r.entries()) {
            Facts facts = byClass.computeIfAbsent(e.cls(), cls -> read(dir.resolve(cls + ".class"), cls)).get(e.method().name() + e.method().desc());
            if (facts != null) {
              methods.add(facts);
            }
          }
          seen.add(new Seen(c, f, r.part(), methods));
        }
      }
    }
  }

  private static Map<String, Facts> read(Path file, String cls) {
    Map<String, Facts> out = new HashMap<>();
    try {
      new ClassReader(Files.readAllBytes(file))
          .accept(
              new ClassVisitor(Opcodes.ASM9) {
                @Override
                public MethodVisitor visitMethod(int access, String name, String desc, String signature, String[] exceptions) {
                  Set<String> ops = new TreeSet<>();
                  Type[] args = Type.getArgumentTypes(desc);
                  List<String> params = new ArrayList<>();
                  for (Type a : args) {
                    params.add(a.getDescriptor());
                  }
                  out.put(name + desc, new Facts(cls.replace('/', '.') + "#" + name + desc, ops, params, Type.getReturnType(desc).getDescriptor()));
                  return new Collector(ops);
                }
              },
              0);
    } catch (IOException e) {
      throw new java.io.UncheckedIOException(e);
    }
    return out;
  }

  /** The opcode names of a method as ASM reports them: {@code iload_0} and {@code wide} are {@code ILOAD}, {@code ldc_w} is {@code LDC}. */
  private static final class Collector extends MethodVisitor {
    private final Set<String> ops;

    Collector(Set<String> ops) {
      super(Opcodes.ASM9);
      this.ops = ops;
    }

    private void add(int opcode) {
      ops.add(Printer.OPCODES[opcode].toUpperCase(java.util.Locale.ROOT));
    }

    @Override
    public void visitInsn(int opcode) {
      add(opcode);
    }

    @Override
    public void visitIntInsn(int opcode, int operand) {
      add(opcode);
    }

    @Override
    public void visitVarInsn(int opcode, int varIndex) {
      add(opcode);
    }

    @Override
    public void visitTypeInsn(int opcode, String type) {
      add(opcode);
    }

    @Override
    public void visitFieldInsn(int opcode, String owner, String name, String descriptor) {
      add(opcode);
    }

    @Override
    public void visitMethodInsn(int opcode, String owner, String name, String descriptor, boolean isInterface) {
      add(opcode);
    }

    @Override
    public void visitInvokeDynamicInsn(String name, String descriptor, Handle bootstrapMethodHandle, Object... bootstrapMethodArguments) {
      add(Opcodes.INVOKEDYNAMIC);
    }

    @Override
    public void visitJumpInsn(int opcode, Label label) {
      add(opcode);
    }

    @Override
    public void visitLdcInsn(Object value) {
      add(Opcodes.LDC);
      ops.add(
          "LDC:"
              + switch (value) {
                case Integer i -> "I";
                case Long l -> "J";
                case Float f -> "F";
                case Double d -> "D";
                case String s -> "S";
                default -> "C"; // a Type or a constant dynamic: not a number or a string
              });
    }

    @Override
    public void visitIincInsn(int varIndex, int increment) {
      add(Opcodes.IINC);
    }

    @Override
    public void visitTableSwitchInsn(int min, int max, Label dflt, Label... labels) {
      add(Opcodes.TABLESWITCH);
    }

    @Override
    public void visitLookupSwitchInsn(Label dflt, int[] keys, Label[] labels) {
      add(Opcodes.LOOKUPSWITCH);
    }

    @Override
    public void visitMultiANewArrayInsn(String descriptor, int numDimensions) {
      add(Opcodes.MULTIANEWARRAY);
    }
  }

}
