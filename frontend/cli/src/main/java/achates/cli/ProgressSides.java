package achates.cli;

import achates.diff.Sides;
import achates.jvmrun.RunShape;
import achates.value.Datum;
import achates.value.ValueType;
import java.io.PrintWriter;
import java.nio.file.Path;
import java.util.List;
import java.util.Optional;
final class ProgressSides implements Sides {
    final Sides d;
    final PrintWriter err;
    ProgressSides(Sides d, PrintWriter err) { this.d = d; this.err = err; }
    void line(String what) { MutationRows.progress(err, what); }
    public Answers jvm(List<Path> cp, String m, List<Integer> w, List<String> in, long t) throws Exception {
      try { return d.jvm(cp, m, w, in, t); } finally { line("jvm\t" + m); }
    }
    public Answers jvm(List<Path> cp, String h, String m, List<Integer> w, List<String> in, long t) throws Exception {
      try { return d.jvm(cp, h, m, w, in, t); } finally { line("jvm\t" + m); }
    }
    public Answers jvm(List<Path> cp, String h, String m, List<Integer> w, List<String> in, long t, RunShape s) throws Exception {
      try { return d.jvm(cp, h, m, w, in, t, s); } finally { line("jvm\t" + m); }
    }
    public Optional<Datum> objectInput(List<Path> cp, String h, RunShape s, ValueType.Obj type, int seed) throws Exception {
      try { return d.objectInput(cp, h, s, type, seed); } finally { line("object-input"); }
    }
    public Answers model(Path exe, String m, List<String> in, long t, long st) throws Exception {
      try { return d.model(exe, m, in, t, st); } finally { line("model\t" + m); }
    }
    public Answers classificationModel(Path exe, String m, List<String> in, long t, long st) throws Exception {
      try { return d.classificationModel(exe, m, in, t, st); } finally { line("classification-model\t" + m); }
    }
    public void endUnit() {
      try { d.endUnit(); } finally { line("unit"); }
    }
    public void close() { d.close(); }
  }

