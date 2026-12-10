package achates.conformance;

import achates.value.Datum;
import achates.verify.Profile;
import java.io.IOException;
import java.nio.charset.CharacterCodingException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Reads a case file (docs/conformance-format.md). Every problem found is reported; a file with a problem yields no case. */
public final class CaseReader {
  private CaseReader() {}

  public static final String FORMAT = "achates-conformance/0.1";
  public static final String EXTENSION = ".case";

  private static final Pattern LINE = Pattern.compile("([a-z0-9][a-z0-9.-]*):(?:\\s+(.*))?");
  private static final Pattern DOTTED_INDEX = Pattern.compile("(edge|domain|uniform)\\.(0|[1-9][0-9]*)");

  /** The outcome of reading one file: a case, or the errors. */
  public record Result(Optional<CaseFile> file, List<CaseError> errors) {}

  /** One {@code key: tokens} line. */
  private record Entry(int line, String rest, List<String> tokens) {}

  /** Reads the file at {@code path}; its stem is the file name without {@code .case}. */
  public static Result read(Path path) {
    String name = path.toString();
    String fileName = path.getFileName().toString();
    if (!fileName.endsWith(EXTENSION)) {
      return fail(new CaseError(name, 0, "not-a-case-file", "a case file ends in " + EXTENSION));
    }
    String text;
    try {
      text = StandardCharsets.UTF_8.newDecoder().decode(java.nio.ByteBuffer.wrap(Files.readAllBytes(path))).toString();
    } catch (CharacterCodingException e) {
      return fail(new CaseError(name, 0, "bad-line", "the file is not valid UTF-8"));
    } catch (IOException e) {
      return fail(new CaseError(name, 0, "bad-line", "cannot read the file: " + e.getMessage()));
    }
    return parse(name, fileName.substring(0, fileName.length() - EXTENSION.length()), text);
  }

  private static Result fail(CaseError e) {
    return new Result(Optional.empty(), List.of(e));
  }

  /** Reads {@code text} as the case file {@code name} of the operation {@code stem}. */
  public static Result parse(String name, String stem, String text) {
    Parse p = new Parse(name, stem);
    p.run(text);
    if (!p.errors.isEmpty()) {
      p.errors.sort(java.util.Comparator.comparingInt(CaseError::line));
      return new Result(Optional.empty(), List.copyOf(p.errors));
    }
    return new Result(Optional.of(p.result), List.of());
  }

  private static final class Parse {
    final String name;
    final String stem;
    final List<CaseError> errors = new ArrayList<>();
    final Map<String, Entry> keys = new LinkedHashMap<>();
    final List<Entry> rowLines = new ArrayList<>();
    int lastLine = 0;
    CaseFile result;

    Parse(String name, String stem) {
      this.name = name;
      this.stem = stem;
    }

    void err(int line, String rule, String message) {
      errors.add(new CaseError(name, line, rule, message));
    }

    void run(String text) {
      lex(text);
      Optional<Op> op = resolveOp();
      if (op.isEmpty()) {
        return;
      }
      checkFormat();
      checkOperands(op.get());
      checkKeys(op.get());
      List<long[]> lists = new ArrayList<>();
      List<List<Datum>> pools = new ArrayList<>();
      for (int k = 0; k < op.get().operands().size(); k++) {
        Ty type = op.get().operands().get(k);
        if (type.isArray()) {
          List<Datum> arrays = arrays("edge." + k, type);
          pools.add(arrays);
          lists.add(java.util.stream.LongStream.range(0, arrays.size()).toArray());
        } else {
          pools.add(new ArrayList<>());
          lists.add(values("edge." + k, type));
        }
      }
      if (op.get().immediate() != null) {
        lists.add(values("immediate." + op.get().immediate().name(), op.get().immediate().type()));
        pools.add(new ArrayList<>());
      }
      List<long[]> domains = domains(op.get(), lists);
      List<long[]> uniform = uniform(op.get());
      List<long[]> rows = rows(op.get(), pools);
      if (errors.isEmpty()) {
        result = new CaseFile(name, op.get(), lists, domains, rows, pools, uniform);
      }
    }

    /** Splits the text into keyed lines; reports a line that is neither blank, a comment nor {@code key: tokens}. */
    void lex(String text) {
      String[] lines = text.split("\n", -1);
      int count = lines.length;
      if (count > 0 && lines[count - 1].isEmpty()) {
        count--;
      }
      lastLine = Math.max(count, 1);
      for (int i = 0; i < count; i++) {
        String line = lines[i];
        if (line.endsWith("\r")) {
          err(i + 1, "bad-line", "line ends with a carriage return: use \\n line endings");
          continue;
        }
        String trimmed = line.strip();
        if (trimmed.isEmpty() || trimmed.startsWith("#")) {
          continue;
        }
        Matcher m = LINE.matcher(trimmed);
        if (!m.matches()) {
          err(i + 1, "bad-line", "expected 'key: value', a comment or a blank line");
          continue;
        }
        String key = m.group(1);
        String rest = m.group(2) == null ? "" : m.group(2).strip();
        Entry e = new Entry(i + 1, rest, rest.isEmpty() ? List.of() : Arrays.asList(rest.split("\\s+")));
        if (key.equals("row")) {
          rowLines.add(e);
        } else if (keys.putIfAbsent(key, e) != null) {
          err(i + 1, "duplicate-key", "'" + key + "' is given twice (first at line " + keys.get(key).line() + ")");
        }
      }
    }

    Optional<Op> resolveOp() {
      Entry opLine = keys.get("op");
      String opName = stem;
      int line = 1;
      if (opLine == null) {
        err(lastLine, "missing-key", "missing 'op:'");
      } else {
        line = opLine.line();
        if (opLine.tokens().size() != 1) {
          err(line, "bad-token", "'op:' takes one operation name");
          return Optional.empty();
        }
        opName = opLine.tokens().get(0);
      }
      Optional<Op> op = Ops.find(opName);
      if (op.isEmpty()) {
        err(line, "unknown-op", "'" + opName + "' is not an operation of docs/conformance-format.md section 3");
        return Optional.empty();
      }
      if (!opName.equals(stem)) {
        err(line, "stem-mismatch", "the file is named " + stem + EXTENSION + " but 'op:' says " + opName);
      }
      return op;
    }

    void checkFormat() {
      Entry f = keys.get("format");
      if (f == null) {
        err(lastLine, "missing-key", "missing 'format:'");
        return;
      }
      if (f.tokens().size() != 1 || !f.tokens().get(0).equals(FORMAT)) {
        err(f.line(), "format-version", "this reader knows " + FORMAT + ", the file says '" + f.rest() + "'");
      }
      List<Entry> others = new ArrayList<>(keys.values());
      others.addAll(rowLines);
      for (Entry e : others) {
        if (e.line() < f.line()) {
          err(f.line(), "format-version", "'format:' must be the first line of the file");
          break;
        }
      }
    }

    void checkOperands(Op op) {
      Entry e = keys.get("operands");
      if (e == null) {
        err(lastLine, "missing-key", "missing 'operands:'");
        return;
      }
      List<Ty> got = new ArrayList<>();
      boolean unknown = false;
      for (String t : e.tokens()) {
        Optional<Ty> ty = Ty.byName(t);
        if (ty.isEmpty()) {
          err(e.line(), "unknown-type", "'" + t + "' is not an operand type (boolean, byte, short, char, int, long, or an array of them: int[], long[][])");
          unknown = true;
        } else {
          got.add(ty.get());
        }
      }
      if (!unknown && !got.equals(op.operands())) {
        err(e.line(), "type-mismatch", op.name() + " takes operands " + names(op.operands()) + ", the file says " + names(got));
      }
    }

    String names(List<Ty> types) {
      return types.isEmpty() ? "(none)" : String.join(" ", types.stream().map(Ty::typeName).toList());
    }

    void checkKeys(Op op) {
      Set<String> known = new HashSet<>(List.of("format", "op", "operands"));
      for (int k = 0; k < op.operands().size(); k++) {
        known.add("edge." + k);
        known.add("domain." + k);
        if (!op.operands().get(k).isArray()) {
          known.add("uniform." + k);
        }
      }
      if (op.immediate() != null) {
        known.add("immediate." + op.immediate().name());
      }
      for (Map.Entry<String, Entry> e : keys.entrySet()) {
        if (!known.contains(e.getKey())) {
          err(e.getValue().line(), "unknown-key", "'" + e.getKey() + "' is not a key of " + op.name()
              + (op.immediate() == null && e.getKey().startsWith("immediate.") ? " (it has no immediate)" : "")
              + (DOTTED_INDEX.matcher(e.getKey()).matches() ? " (it has " + op.operands().size() + " operand(s), counted from 0)" : "")
              + (e.getKey().startsWith("uniform.") ? " (only a scalar operand has a uniform range)" : ""));
        }
      }
    }

    /** A required list of values of one type, each once. */
    long[] values(String key, Ty type) {
      Entry e = keys.get(key);
      if (e == null) {
        err(lastLine, "missing-key", "missing '" + key + ":'");
        return new long[0];
      }
      if (e.tokens().isEmpty()) {
        err(e.line(), "missing-key", "'" + key + ":' has no values");
        return new long[0];
      }
      List<Long> out = new ArrayList<>();
      Set<Long> seen = new HashSet<>();
      for (String t : e.tokens()) {
        try {
          long v = type.parse(t);
          if (!seen.add(v)) {
            err(e.line(), "duplicate-value", t + " is in '" + key + ":' twice");
          } else {
            out.add(v);
          }
        } catch (Ty.TokenException x) {
          err(e.line(), x.rule(), x.getMessage());
        }
      }
      return out.stream().mapToLong(Long::longValue).toArray();
    }

    /** A required list of arrays of one array type, each once (docs/conformance-format.md section 2). */
    List<Datum> arrays(String key, Ty type) {
      List<Datum> out = new ArrayList<>();
      Entry e = keys.get(key);
      if (e == null) {
        err(lastLine, "missing-key", "missing '" + key + ":'");
        return out;
      }
      if (e.tokens().isEmpty()) {
        err(e.line(), "missing-key", "'" + key + ":' has no values");
        return out;
      }
      for (String t : e.tokens()) {
        try {
          Datum d = type.parseArray(t);
          if (out.contains(d)) {
            err(e.line(), "duplicate-value", t + " is in '" + key + ":' twice");
          } else {
            out.add(d);
          }
        } catch (Ty.TokenException x) {
          err(e.line(), x.rule(), x.getMessage());
        }
      }
      return out;
    }

    /** The {@code uniform.<k>} ranges, one for each operand (null where there is none). */
    List<long[]> uniform(Op op) {
      List<long[]> out = new ArrayList<>();
      for (int k = 0; k < op.operands().size(); k++) {
        Entry e = keys.get("uniform." + k);
        long[] range = null;
        if (e != null && !op.operands().get(k).isArray()) {
          try {
            if (!e.rest().contains("..")) {
              throw new Domain.DomainException("bad-token", "'" + e.rest() + "' is not a range <lo>..<hi>");
            }
            range = Domain.range(e.rest(), op.operands().get(k));
          } catch (Domain.DomainException x) {
            err(e.line(), x.rule(), "uniform." + k + ": " + x.getMessage());
          }
        }
        out.add(range);
      }
      return out;
    }

    List<long[]> domains(Op op, List<long[]> lists) {
      int n = op.operands().size();
      int present = 0;
      int firstLine = 0;
      for (int k = 0; k < n; k++) {
        Entry e = keys.get("domain." + k);
        if (e != null) {
          present++;
          if (firstLine == 0) {
            firstLine = e.line();
          }
        }
      }
      if (present == 0) {
        return List.of();
      }
      if (present != n) {
        err(firstLine, "domain-partial", "'domain.<k>:' is given for " + present + " of " + n + " operand(s): give it for all or for none");
        return List.of();
      }
      List<long[]> out = new ArrayList<>();
      long rows = 1;
      boolean ok = true;
      for (int k = 0; k < n; k++) {
        Entry e = keys.get("domain." + k);
        try {
          long[] d = Domain.parse(e.rest(), op.operands().get(k), lists.get(k));
          out.add(d);
          rows *= d.length;
        } catch (Domain.DomainException x) {
          err(e.line(), x.rule(), "domain." + k + ": " + x.getMessage());
          ok = false;
        }
      }
      if (ok && op.immediate() != null) {
        rows *= Math.max(lists.get(lists.size() - 1).length, 1);
      }
      if (ok && rows > Domain.MAX_ROWS) {
        err(firstLine, "domain-size", "the exhaustive domains make " + rows + " rows (immediates included); the most allowed is " + Domain.MAX_ROWS);
      }
      return ok ? out : List.of();
    }

    List<long[]> rows(Op op, List<List<Datum>> pools) {
      List<long[]> out = new ArrayList<>();
      Set<String> seen = new HashSet<>();
      if (rowLines.isEmpty()) {
        err(lastLine, "no-rows", "at least one 'row:' (an explicit corner row) is required");
        return out;
      }
      int cap = Profile.SMOKE.maxCuratedPerTarget();
      int nOps = op.operands().size();
      int nImm = op.immediate() == null ? 0 : 1;
      for (Entry e : rowLines) {
        List<String> t = e.tokens();
        int bar = t.indexOf("|");
        if (bar < 0 && nImm > 0) {
          err(e.line(), "row-arity", op.name() + " has an immediate: write the operands, then '|', then the immediate");
          continue;
        }
        if (bar >= 0 && nImm == 0) {
          err(e.line(), "row-arity", op.name() + " has no immediate, so a row has no '|'");
          continue;
        }
        List<String> operands = bar < 0 ? t : t.subList(0, bar);
        List<String> imms = bar < 0 ? List.of() : t.subList(bar + 1, t.size());
        if (operands.size() != nOps || imms.size() != nImm) {
          err(e.line(), "row-arity", op.name() + " needs " + nOps + " operand value(s)" + (nImm > 0 ? " and " + nImm + " immediate" : "")
              + ", the row has " + operands.size() + (nImm > 0 ? " and " + imms.size() : ""));
          continue;
        }
        long[] r = new long[nOps + nImm];
        boolean ok = true;
        for (int a = 0; a < r.length; a++) {
          String tok = a < nOps ? operands.get(a) : imms.get(a - nOps);
          Ty ty = a < nOps ? op.operands().get(a) : op.immediate().type();
          try {
            if (ty.isArray()) {
              Datum d = ty.parseArray(tok);
              List<Datum> pool = pools.get(a);
              int at = pool.indexOf(d);
              if (at < 0) {
                pool.add(d);   // an array that only a corner row names
                at = pool.size() - 1;
              }
              r[a] = at;
            } else {
              r[a] = ty.parse(tok);
            }
          } catch (Ty.TokenException x) {
            err(e.line(), x.rule(), x.getMessage());
            ok = false;
          }
        }
        if (!ok) {
          continue;
        }
        if (!seen.add(Arrays.toString(r))) {
          err(e.line(), "duplicate-row", "this row is given twice");
        } else {
          out.add(r);
          if (out.size() == cap + 1) {
            err(e.line(), "too-many-rows", "more than " + cap + " corner rows: the smoke set holds at most " + cap + " rows");
          }
        }
      }
      return out;
    }
  }
}
