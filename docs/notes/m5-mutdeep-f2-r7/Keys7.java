// Architect's probe P19 of M5-mutdeep-f2, round 7 (decision "M5-mutdeep-f2, round 7's form", item 1): javac's input family I by rule.
// Run as table L launches RunCatalog: env -i PATH=/usr/local/bin:/usr/bin:/bin LANG=... LC_ALL=... <java.home>/bin/java --class-path D/cp D/Keys7.java
// It reads the running javac's error and warning keys from jdk.compiler's bundle class (a .class resource of a named module is never
// encapsulated, so no --add-exports), computes I by the rule, checks the witnesses W (every key round 6's reviewer names) and the
// non-members N, and prints I. Exit 0 only when every check holds.
import java.io.*;
import java.util.*;

public class Keys7 {
  /** The running javac's keys that begin with compiler.err. or compiler.warn., from the constant pool of its bundle class. */
  static SortedSet<String> keys() throws IOException {
    Module m = ModuleLayer.boot().findModule("jdk.compiler").orElseThrow();
    byte[] b;
    try (InputStream in = m.getResourceAsStream("com/sun/tools/javac/resources/compiler.class")) { b = in.readAllBytes(); }
    DataInputStream d = new DataInputStream(new ByteArrayInputStream(b));
    if (d.readInt() != 0xCAFEBABE) throw new IOException("not a class file");
    d.readUnsignedShort(); d.readUnsignedShort();
    int n = d.readUnsignedShort();
    TreeSet<String> out = new TreeSet<>();
    for (int i = 1; i < n; i++) {
      int tag = d.readUnsignedByte();
      switch (tag) {
        case 1 -> { String s = d.readUTF(); if (s.startsWith("compiler.err.") || s.startsWith("compiler.warn.")) out.add(s); }
        case 3, 4 -> d.skipBytes(4);
        case 5, 6 -> { d.skipBytes(8); i++; }
        case 7, 8, 16, 19, 20 -> d.skipBytes(2);
        case 9, 10, 11, 12, 17, 18 -> d.skipBytes(4);
        case 15 -> d.skipBytes(3);
        default -> throw new IOException("constant pool tag " + tag);
      }
    }
    return out;
  }

  static final Set<String> FIRST = Set.of("locn", "proc", "plugin");
  static final Set<String> WORDS = Set.of("file", "files", "dir", "directory", "path", "archive", "zipfs", "jar", "classfile", "outdir", "output",
      "io", "read", "reading", "write", "writing", "bootclasspath", "sourcepath", "modulesourcepath", "processorpath", "version", "attr");

  /** The rule: a key's name (without compiler.err. or compiler.warn.), split at '.' and '-'. */
  static boolean inI(String key) {
    String name = key.substring(key.indexOf('.', "compiler.".length()) + 1);
    List<String> t = List.of(name.split("[.-]"));
    if (FIRST.contains(t.get(0))) return true;                                   // (i) a location, a processor, a plugin
    if (t.size() > 1 && t.get(0).equals("cant") && t.get(1).equals("access")) return true;   // (ii) a class or source javac could not access
    for (int i = 0; i + 1 < t.size(); i++) if (t.get(i).equals("not") && t.get(i + 1).equals("found")) return true;  // (iii) a lookup that found nothing
    for (String w : t) if (WORDS.contains(w)) return true;                        // (iv) a file, path, archive, output, class file, I/O act
    return false;
  }

  // W: every key that round 6's family I names (the two names cut at a hyphen given whole) and every key that round 6's F14 names as left out.
  static final List<String> W = List.of(
      "compiler.err.cant.access", "compiler.err.cant.read.file", "compiler.err.error.reading.file", "compiler.err.io.exception",
      "compiler.err.file.not.found", "compiler.err.file.not.file", "compiler.err.file.not.directory", "compiler.err.bad.file.name",
      "compiler.err.class.cant.write", "compiler.err.error.writing.file", "compiler.err.no.output.dir", "compiler.err.source.cant.overwrite.input.file",
      "compiler.err.locn.bad.module-info", "compiler.err.locn.cant.get.module.name.for.jar", "compiler.err.locn.cant.read.directory",
      "compiler.err.locn.cant.read.file", "compiler.err.locn.invalid.arg.for.xpatch", "compiler.err.locn.module-info.not.allowed.on.patch.path",
      "compiler.err.module.not.found", "compiler.err.module.not.found.in.module.source.path", "compiler.err.module.not.found.on.module.source.path",
      "compiler.err.plugin.not.found", "compiler.err.preview.feature.disabled.classfile", "compiler.err.processorpath.no.processormodulepath",
      "compiler.warn.path.element.not.found", "compiler.warn.dir.path.element.not.found", "compiler.warn.dir.path.element.not.directory",
      "compiler.warn.invalid.path", "compiler.warn.invalid.archive.file", "compiler.warn.unexpected.archive.file", "compiler.warn.big.major.version",
      "compiler.warn.file.from.future", "compiler.warn.invalid.utf8.in.classfile", "compiler.warn.output.file.clash",
      "compiler.warn.outdir.is.in.exploded.module", "compiler.warn.locn.unknown.file.on.module.path", "compiler.warn.module.not.found",
      "compiler.warn.preview.feature.use.classfile",
      "compiler.err.multi-module.outdir.cannot.be.exploded.module", "compiler.err.invalid.path", "compiler.err.no.zipfs.for.archive",
      "compiler.err.duplicate.module.on.path", "compiler.err.file.sb.on.source.or.patch.path.for.module", "compiler.err.file.patched.and.msp",
      "compiler.err.not.in.module.on.module.source.path", "compiler.err.no.source.files", "compiler.warn.source.no.bootclasspath",
      "compiler.warn.source.no.system.modules.path");

  // N: keys of the source's own text, which must stay outside I, and -Werror's own error, which (b) admits without a position.
  static final List<String> N = List.of(
      "compiler.err.warnings.and.werror", "compiler.err.cant.resolve.location", "compiler.err.cant.resolve.location.args", "compiler.err.doesnt.exist",
      "compiler.err.prob.found.req", "compiler.err.cant.apply.symbol", "compiler.err.already.defined", "compiler.err.expected",
      "compiler.err.not.def.public.cant.access", "compiler.err.report.access", "compiler.err.var.might.not.have.been.initialized",
      "compiler.err.missing.ret.stmt", "compiler.err.unreported.exception.need.to.catch.or.throw", "compiler.warn.possible.loss.of.precision",
      "compiler.warn.unchecked.assign", "compiler.warn.has.been.deprecated", "compiler.warn.redundant.cast");

  public static void main(String[] a) throws Exception {
    SortedSet<String> keys = keys();
    long err = keys.stream().filter(k -> k.startsWith("compiler.err.")).count();
    System.out.println("keys: " + err + " error, " + (keys.size() - err) + " warning");
    List<String> I = keys.stream().filter(Keys7::inI).toList();
    long ierr = I.stream().filter(k -> k.startsWith("compiler.err.")).count();
    System.out.println("I: " + I.size() + " (" + ierr + " error, " + (I.size() - ierr) + " warning)");
    int bad = 0;
    for (String w : W) {
      if (!keys.contains(w)) { System.out.println("W not a key: " + w); bad++; }
      else if (!inI(w)) { System.out.println("W not in I: " + w); bad++; }
    }
    for (String n : N) {
      if (!keys.contains(n)) { System.out.println("N not a key: " + n); bad++; }
      else if (inI(n)) { System.out.println("N in I: " + n); bad++; }
    }
    System.out.println("W: " + W.size() + " keys, all keys of the running javac and in I: " + (bad == 0));
    System.out.println("N: " + N.size() + " keys, none in I: " + (bad == 0));
    for (String k : I) System.out.println("  " + k);
    System.exit(bad == 0 ? 0 : 1);
  }
}
