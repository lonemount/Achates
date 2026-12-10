package achates.fixture;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * {@code achates fixtures list --json}: the fixtures, their parts and the judged methods of each part per compiler, read
 * from the build output of {@code achates fixtures build}. A fixture that is not built (not active, compiler not wired, or
 * build not run) has {@code "built": false} for that compiler and no entries.
 */
public final class FixtureList {
  private FixtureList() {}

  public static final String SCHEMA = "achates-fixtures/0.1";

  public static String json(FixtureSet set, int milestone, Path out, List<FixtureError> errors) {
    List<Object> fixtures = new ArrayList<>();
    for (Fixture f : set.fixtures()) {
      Map<String, Object> m = new LinkedHashMap<>();
      m.put("key", f.key());
      m.put("path", FixtureSet.DIRECTORY + "/" + f.key());
      m.put("extension", f.ext());
      m.put("package", f.pkg());
      m.put("primaryClass", f.primary() == null ? null : f.primary().replace('/', '.'));
      m.put("compilers", f.compilers());
      m.put("active", f.active(milestone));
      Map<String, List<Resolver.Resolved>> perCompiler = new LinkedHashMap<>();
      Map<String, Object> built = new LinkedHashMap<>();
      for (String c : f.compilers()) {
        Path dir = FixtureBuild.classDir(out, c, f);
        boolean has = f.active(milestone) && FixtureBuild.wired(c, milestone) && Files.isDirectory(dir)
            && (!f.document() || DocumentFixture.built(dir));
        built.put(c, has);
        if (has && !f.stop()) {
          Resolver resolver = new Resolver(f, dir);
          perCompiler.put(c, resolver.resolve(FixtureSet.DIRECTORY + "/" + f.key(), milestone, errors));
          if (f.document()) m.put("primaryClass", resolver.primary().replace('/', '.'));
        }
      }
      m.put("built", built);
      List<Object> parts = new ArrayList<>();
      for (int i = 0; i < f.header().parts().size(); i++) {
        Part p = f.header().parts().get(i);
        Map<String, Object> pm = new LinkedHashMap<>();
        pm.put("selector", p.selector());
        pm.put("line", p.line());
        pm.put("source", p.source());
        pm.put("feature", p.feature());
        pm.put("milestone", "M" + p.milestone());
        pm.put("active", Milestone.isAtMost(p.milestone(), milestone) && f.waitingFor(milestone).isEmpty());
        pm.put("waiting", f.waits(p, milestone) ? f.waitingFor(milestone) : List.of());
        if (f.stop()) {
          pm.put("stop", f.header().stop().cls() + " " + f.header().stop().rule());
          pm.put("entry", f.header().entry());
        }
        pm.put("verdict", p.verdict());
        pm.put("reasons", p.reasons().stream().map(r -> (Object) r.toString()).toList());
        pm.put("evidence", List.copyOf(p.evidence()));
        List<Object> ws = new ArrayList<>();
        for (Part.Witness w : p.witnesses()) {
          Map<String, Object> wm = new LinkedHashMap<>();
          wm.put("kind", w.kind());
          wm.put("class", w.cls());
          wm.put("method", w.method());
          ws.add(wm);
        }
        pm.put("witnesses", ws);
        pm.put("covers", p.covers());
        List<Object> bs = new ArrayList<>();
        for (Part.Bound b : p.bounds()) {
          Map<String, Object> bm = new LinkedHashMap<>();
          bm.put("target", b.target());
          bm.put("lo", b.lo());
          bm.put("hi", b.hi());
          bs.add(bm);
        }
        pm.put("bounds", bs);
        Map<String, Object> entries = new LinkedHashMap<>();
        for (Map.Entry<String, List<Resolver.Resolved>> e : perCompiler.entrySet()) {
          List<Object> es = new ArrayList<>();
          for (Resolver.Entry x : e.getValue().get(i).entries()) {
            Map<String, Object> em = new LinkedHashMap<>();
            em.put("id", x.id());
            em.put("class", x.cls().replace('/', '.'));
            em.put("name", x.method().name());
            em.put("descriptor", x.method().desc());
            em.put("static", x.method().isStatic());
            es.add(em);
          }
          entries.put(e.getKey(), es);
        }
        pm.put("entries", entries);
        parts.add(pm);
      }
      m.put("parts", parts);
      fixtures.add(m);
    }
    Map<String, Object> top = new LinkedHashMap<>();
    top.put("schema", SCHEMA);
    top.put("milestone", "M" + milestone);
    top.put("fixtures", fixtures);
    return Json.write(top);
  }
}
