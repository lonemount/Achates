package achates.cli;

import achates.fixture.Compilers;
import achates.fixture.SourceSet;
import achates.gen.GenRun;
import achates.gen.Generator;
import achates.gen.NearMissPrograms;
import achates.ir.Ir;
import achates.ir.IrWriter;
import achates.lift.ClassPath;
import achates.own.Manifest;
import achates.own.OwnChecker;
import achates.verify.CacheKey;
import achates.verify.MemoCache;
import java.io.PrintWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.TreeSet;
import java.util.concurrent.Callable;
import picocli.CommandLine.Command;
import picocli.CommandLine.Model.CommandSpec;
import picocli.CommandLine.Option;
import picocli.CommandLine.Spec;

/** Extract/check the m4 near misses and their accepted counterparts under every compiler; no Lean. */
@Command(name = "near-miss", mixinStandardHelpOptions = true,
    description = "Checks generated m4 near misses and their valid counterparts under javac, ECJ and kotlinc. No Lean; exit 1 on any verdict mismatch.")
public final class NearMissCommand implements Callable<Integer> {
  @Spec CommandSpec spec;
  @Option(names = "--seed", required = true) long seed;
  @Option(names = "--count", defaultValue = "11") int count;
  @Option(names = "--out", defaultValue = "build/near-miss") Path out;
  @Option(names = "--root", defaultValue = ".") Path root;

  @Override public Integer call() throws Exception {
    PrintWriter stdout = spec.commandLine().getOut();
    PrintWriter err = spec.commandLine().getErr();
    MemoCache cache = MemoCache.fromEnvironment(System.getenv(), root);
    try {
      stdout.println("near-miss: seed " + seed + ", " + count + " programs, all compilers; extract/check only");
      GenRun.run(new Generator.Options(seed, count, "both", "m4", true), out, cache);
      Outcome r = verify(out, seed, count, cache, stdout);
      stdout.println("near-miss: seed " + seed + ", " + count + " programs, " + r.rejected() + " exact-code rejections, "
          + r.accepted() + " accepted controls/support methods, " + r.hits() + " memoized compiler variants; " + r.failures() + " failures");
      return r.failures() == 0 ? 0 : 1;
    } catch (Generator.GenException e) {
      err.println("achates near-miss: " + e.getMessage());
      return 2;
    }
  }

  record Outcome(int rejected, int accepted, int hits, int failures) {}

  static Outcome verify(Path generated, long seed, int count, MemoCache cache, PrintWriter log) throws Exception {
    int rejected = 0, accepted = 0, hits = 0, failures = 0;
    var expectations = NearMissPrograms.expectations(seed, count);
    for (String compiler : DiffUnits.seedSetCompilers()) {
      for (boolean valid : List.of(true, false)) {
        String mode = valid ? "valid" : "mutated";
        Path sources = generated.resolve(valid ? "valid/src/gen" : "src/gen");
        Path classes = Files.createTempDirectory(generated.toAbsolutePath(), compiler + "-" + mode + "-");
        try {
          List<Path> files;
          try (var s = Files.list(sources)) {
            files = s.filter(p -> p.toString().endsWith(DiffUnits.SEED_SET_COMPILERS.get(compiler))).sorted().toList();
          }
          if (files.size() != count) throw new IllegalStateException("near-miss source count: " + files.size() + " != " + count);
          var compiled = SourceSet.compile(compiler, files, classes, cache == null ? null : cache.root());
          if (!compiled.errors().isEmpty()) {
            compiled.errors().forEach(log::println);
            failures++;
            continue;
          }
          var paths = Compilers.classPath(compiler, classes);
          ClassPath cp = ClassPath.of(paths);
          List<String> ids = new ArrayList<>();
          for (var e : expectations) {
            String owner = e.id().substring(0, e.id().indexOf('#'));
            ids.addAll(DiffUnits.generatedIds(cp, owner));
          }
          CacheKey key = new CacheKey().string("kind", "near-miss-check/1")
              .string("compiler", compiler).string("mode", mode)
              .string("expectations", expectations.toString()).string("entries", ids.toString())
              .string("classpath", ExtractionMemo.classPathHash(paths))
              .string("extraction", ExtractionMemo.identity())
              .string("comparison", ExtractionMemo.nestHash(NearMissCommand.class));
          MemoCache memo = cache == null ? null : new MemoCache(cache.root().resolve("near-miss"));
          var hit = memo == null ? java.util.Optional.<byte[]>empty() : memo.get(key);
          int good = 0, bad = 0;
          if (hit.isPresent()) {
            String[] counts = new String(hit.get(), StandardCharsets.UTF_8).split(",");
            good = Integer.parseInt(counts[0]); bad = Integer.parseInt(counts[1]); hits++;
          } else {
            var document = Lifting.document(cp, ids, Ir.Compiler.valueOf(compiler), true);
            Map<String, String> codes = new java.util.HashMap<>();
            expectations.forEach(e -> codes.put(e.id(), valid ? null : e.code()));
            var manifest = OwnChecker.check(IrWriter.write(document)).manifest();
            int before = failures;
            for (Manifest.Entry entry : manifest.methods()) {
              String intended = codes.remove(entry.id());
              String mismatch = mismatch(entry, intended);
              if (mismatch != null) { log.println(compiler + " " + mode + " " + entry.id() + ": " + mismatch); failures++; }
              else if (intended == null) good++; else bad++;
            }
            if (!codes.isEmpty()) { log.println("missing near-miss entries: " + codes.keySet()); failures++; }
            if (failures == before && memo != null) memo.put(key, (good + "," + bad).getBytes(StandardCharsets.UTF_8));
          }
          accepted += good; rejected += bad;
          log.println("near-miss " + compiler + " " + mode + ": " + good + " accepted, " + bad + " intended rejections" + (hit.isPresent() ? " (memoized)" : ""));
        } finally {
          try (var s = Files.walk(classes)) {
            for (Path p : s.sorted(java.util.Comparator.reverseOrder()).toList()) Files.delete(p);
          }
        }
      }
    }
    return new Outcome(rejected, accepted, hits, failures);
  }

  /** A refusal must contain the intended code, and no other code. Acceptance is required for every support method. */
  static String mismatch(Manifest.Entry entry, String code) {
    if (code == null) return entry instanceof Manifest.Accepted ? null : "expected ACCEPTED, got " + ((Manifest.Rejected) entry).reasons();
    if (!(entry instanceof Manifest.Rejected r)) return "expected " + code + ", got ACCEPTED";
    TreeSet<String> actual = new TreeSet<>();
    r.reasons().forEach(reason -> actual.add(reason.code()));
    return actual.equals(new TreeSet<>(List.of(code))) ? null : "expected only " + code + ", got " + actual;
  }
}
