package achates.lift;

import static achates.lift.Json.l;
import static achates.lift.Json.m;

import achates.ir.Ir;
import achates.own.Bound;
import achates.own.Checked;
import achates.own.Manifest;
import achates.own.MethodResolution;
import achates.own.OwnChecker;
import achates.own.StatementFacts;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.IdentityHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.TreeMap;
import java.util.TreeSet;

/**
 * SCRATCH, M3-T3b: the checker of frontend/own against the prototype of docs/notes/ownership-v1 on the same IR documents (the kit's lifter writes them).
 *
 * <pre>
 *   CmpProd files &lt;compiler&gt; &lt;outDir&gt; &lt;File.java&gt;...     each file: compile, lift, compare, write &lt;outDir&gt;/&lt;Name&gt;.own.txt in the pin format of
 *                                                         tests/fixtures/review/M3-T3a/expected (the production checker's lines)
 *   CmpProd random &lt;seed0&gt; &lt;programs&gt; &lt;methods&gt;               GenOwn programs (COMPILER=ecj for ECJ), every method compared
 * </pre>
 *
 * Compared for each method: the verdict; for a rejected one the set of reasons (code, detail, line); for an accepted one reads, writes, the kind of the
 * result, the callees, and the resolution (the binding of each local at each use, the allocation roots, the moves), the prototype's statements mapped to
 * addresses by walking the document in the order of docs/ownership.md section 9. OWN_MUT is read by the prototype (noallockill is the text's reading).
 */
final class CmpProd {
    static int methods, accepted, rejected, refused, bad, invalid, compileFail, uses, moves, allocs;
    static final Map<String, Integer> reasons = new TreeMap<>();

    public static void main(String[] a) throws Exception {
        switch (a[0]) {
            case "files" -> files(a);
            case "random" -> random(a);
            default -> throw new IllegalArgumentException(a[0]);
        }
        System.out.println("methods " + methods + " (accepted " + accepted + ", rejected " + rejected + ", refused by the lifter " + refused + ") invalid documents "
                + invalid + " compile failures " + compileFail + " | resolution entries compared " + uses + ", moves " + moves + ", allocations " + allocs
                + " | MISMATCHES " + bad);
        reasons.forEach((c, n) -> System.out.println("  reason " + c + ": " + n));
        if (bad > 0) {
            System.exit(1);
        }
    }

    // ------------------------------------------------------------------ the drivers

    static void files(String[] a) throws Exception {
        String compiler = a[1];
        Path out = Path.of(a[2]);
        Files.createDirectories(out);
        for (int i = 3; i < a.length; i++) {
            Path src = Path.of(a[i]);
            String name = src.getFileName().toString().replaceFirst("\\.[a-z]+$", "");
            String text = Files.readString(src);
            String primary = packageOf(text) + name;
            Path dir = compiler.equals("ecj") ? Ecj.compile(primary, text) : Proto.compile(primary, text);
            List<String> classes = new ArrayList<>(List.of(primary));
            String pkgDir = primary.contains(".") ? primary.substring(0, primary.lastIndexOf('.')).replace('.', '/') : "";
            try (var s = Files.list(dir.resolve(pkgDir))) {
                for (Path p : s.toList()) {
                    String f = p.getFileName().toString();
                    if (f.endsWith(".class")) {
                        String c = (pkgDir.isEmpty() ? "" : pkgDir.replace('/', '.') + ".") + f.substring(0, f.length() - 6);
                        if (!classes.contains(c)) {
                            classes.add(c);
                        }
                    }
                }
            }
            Proto.Run run = Proto.pipeline(dir, classes, compiler, null);
            List<String> pins = compare(name + "/" + compiler, run.doc);
            Files.writeString(out.resolve(name + ".own.txt"), String.join("", pins));
            System.out.println("compared " + name + " (" + compiler + "): " + pins.size() + " methods");
        }
    }

    static void random(String[] a) throws Exception {
        long seed0 = Long.parseLong(a[1]);
        int programs = Integer.parseInt(a[2]);
        int ms = Integer.parseInt(a[3]);
        String compiler = System.getenv("COMPILER") != null ? System.getenv("COMPILER") : "javac";
        for (int k = 0; k < programs; k++) {
            long seed = seed0 + k;
            String src = new GenOwn(seed).program(ms);
            Path dir;
            try {
                dir = compiler.equals("ecj") ? Ecj.compile("p.A", src) : Proto.compile("p.A", src);
            } catch (java.io.IOException e) {
                compileFail++;
                continue;
            }
            Proto.Run run = Proto.pipeline(dir, List.of("p.A"), compiler, null);
            if (!Proto.check(run.doc, false).isEmpty()) {
                invalid++;
                continue;
            }
            compare("seed " + seed, run.doc);
        }
    }

    static String packageOf(String text) {
        for (String ln : text.split("\n")) {
            String s = ln.trim();
            if (s.startsWith("package ")) {
                return s.substring(8).replace(";", "").trim() + ".";
            }
        }
        return "";
    }

    // ------------------------------------------------------------------ one document

    static void bad(String label, String id, String what) {
        bad++;
        System.out.println("MISMATCH " + label + " " + id + ": " + what);
    }

    /** Compares both checkers on {@code doc}; returns the production checker's pin lines, one per method, in the document's order. */
    static List<String> compare(String label, Map<String, Object> doc) throws Exception {
        byte[] bytes = Json.write(doc).getBytes(StandardCharsets.UTF_8);
        Checked prod;
        try {
            prod = OwnChecker.check(bytes);
        } catch (achates.ir.IrException e) {
            bad(label, "-", "the production reader refuses a document that the kit's validator accepts: " + e.errors().stream().limit(3).toList());
            return List.of();
        }
        Map<String, OwnCheck.Result> proto = OwnCheck.checkDocument(doc);
        List<String> pins = new ArrayList<>();
        for (Object mo : l(doc.get("methods"))) {
            Map<String, Object> mm = m(mo);
            String id = (String) mm.get("id");
            OwnCheck.Result r = proto.get(id);
            methods++;
            Optional<Manifest.Accepted> pa = prod.accepted(id);
            Optional<Manifest.Rejected> pr = prod.rejected(id);
            if (pa.isEmpty() == pr.isEmpty()) {
                bad(label, id, "the production manifest has no entry, or two, for the method");
                continue;
            }
            if (mm.containsKey("refused")) {
                refused++;
                TreeSet<String> lines = new TreeSet<>();
                for (Ir.Reason x : pr.orElseThrow().reasons()) {
                    lines.add(mapString(x));
                }
                if (!lines.equals(r.reasonLines)) {
                    bad(label, id, "a refused method's reasons: " + lines + " against " + r.reasonLines);
                }
                pins.add(id + " REFUSED " + lines + "\n");
                continue;
            }
            List<String> pnames = new ArrayList<>();
            for (Object p : l(mm.get("params"))) {
                pnames.add((String) m(p).get("name"));
            }
            if (r.accepted != pa.isPresent()) {
                bad(label, id, "verdict: prototype " + (r.accepted ? "ACCEPT" : "REJECT " + r.reasonLines) + ", production "
                        + (pa.isPresent() ? "ACCEPT" : "REJECT " + render(pr.orElseThrow().reasons())));
                pins.add(id + " ??\n");
                continue;
            }
            if (r.accepted) {
                accepted++;
                Manifest.Accepted e = pa.orElseThrow();
                List<String> reads = names(r.reads, pnames);
                List<String> writes = names(r.writes, pnames);
                if (!reads.equals(e.reads())) {
                    bad(label, id, "reads: " + reads + " against " + e.reads());
                }
                if (!writes.equals(e.writes()) || !writes.equals(e.returns().updated())) {
                    bad(label, id, "writes: " + writes + " against " + e.writes() + " / updated " + e.returns().updated());
                }
                if (!r.retKind.equals(e.returns().kind())) {
                    bad(label, id, "kind: " + r.retKind + " against " + e.returns().kind());
                }
                if (!new ArrayList<>(r.callees).equals(e.callees())) {
                    bad(label, id, "callees: " + r.callees + " against " + e.callees());
                }
                compareResolution(label, id, mm, r, prod.resolutions().get(id));
                pins.add(id + " ACCEPT reads=" + reads + " writes=" + writes + " ret=" + e.returns().kind() + " callees=" + new TreeSet<>(e.callees()) + "\n");
            } else {
                rejected++;
                TreeSet<String> lines = new TreeSet<>(render(pr.orElseThrow().reasons()));
                if (!lines.equals(r.reasonLines)) {
                    bad(label, id, "reasons: prototype " + r.reasonLines + ", production " + lines);
                }
                for (Ir.Reason x : pr.orElseThrow().reasons()) {
                    reasons.merge(x.code(), 1, Integer::sum);
                }
                pins.add(id + " REJECT " + lines + "\n");
            }
        }
        return pins;
    }

    static List<String> names(TreeSet<Integer> ks, List<String> pnames) {
        List<String> out = new ArrayList<>();
        for (int k : ks) {
            out.add(pnames.get(k));
        }
        return out;
    }

    /** The prototype's spelling of a reason: {@code CODE[:detail]@line}, the line {@code null} when there is none. */
    static List<String> render(List<Ir.Reason> rs) {
        List<String> out = new ArrayList<>();
        for (Ir.Reason x : rs) {
            out.add(x.code() + x.detail().map(d -> ":" + d).orElse("") + "@" + x.line().map(String::valueOf).orElse("null"));
        }
        return out;
    }

    /** A reason as the kit's JSON map prints it: {@code {code=X, detail=Y, at=N, line=M}}. */
    static String mapString(Ir.Reason x) {
        StringBuilder sb = new StringBuilder("{code=").append(x.code());
        x.detail().ifPresent(d -> sb.append(", detail=").append(d));
        x.at().ifPresent(v -> sb.append(", at=").append(v));
        x.line().ifPresent(v -> sb.append(", line=").append(v));
        return sb.append('}').toString();
    }

    // ------------------------------------------------------------------ the resolution

    static void compareResolution(String label, String id, Map<String, Object> mm, OwnCheck.Result r, MethodResolution res) {
        Map<Object, String> addr = new IdentityHashMap<>();
        index(l(mm.get("body")), "body", addr);
        if (mm.containsKey("outlines")) {
            for (Object o : l(mm.get("outlines"))) {
                index(l(m(o).get("body")), "outline" + m(o).get("id"), addr);
            }
        }
        Map<String, Map<String, String>> want = new TreeMap<>();
        r.resolution.forEach((stmt, us) -> want.put(addr.get(stmt), new TreeMap<>(us)));
        Map<String, Map<String, String>> got = new TreeMap<>();
        Map<String, String> gotMoves = new TreeMap<>();
        Map<String, String> gotAllocs = new TreeMap<>();
        res.statements().forEach((ad, f) -> {
            if (!f.uses().isEmpty()) {
                Map<String, String> us = new TreeMap<>();
                f.uses().forEach((x, b) -> us.put(x, show(b)));
                got.put(ad.toString(), us);
            }
            f.moves().ifPresent(root -> gotMoves.put(ad.toString(), root.toString()));
            f.allocates().ifPresent(root -> gotAllocs.put(ad.toString(), root.toString()));
        });
        uses += got.size();
        if (!want.equals(got)) {
            bad(label, id, "the resolution differs:\n  prototype  " + want + "\n  production " + got);
        }
        TreeSet<String> wantMoves = new TreeSet<>();
        r.moves.forEach(s -> wantMoves.add(addr.get(s)));
        moves += gotMoves.size();
        if (!wantMoves.equals(gotMoves.keySet())) {
            bad(label, id, "the moves differ: " + wantMoves + " against " + gotMoves);
        }
        // an allocation that the production checker records (a reachable one) has the prototype's root, "A<n>" against "A(n)"
        allocs += gotAllocs.size();
        gotAllocs.forEach((ad, root) -> {
            Object stmt = null;
            for (Map.Entry<Object, String> e : addr.entrySet()) {
                if (e.getValue().equals(ad)) {
                    stmt = e.getKey();
                }
            }
            String want0 = r.allocRoot.get(stmt);
            if (want0 == null || !want0.equals(root.replace("(", "").replace(")", ""))) {
                bad(label, id, "the allocation at " + ad + ": " + want0 + " against " + root);
            }
        });
    }

    static void index(List<Object> stmts, String list, Map<Object, String> out) {
        for (int i = 0; i < stmts.size(); i++) {
            Map<String, Object> s = m(stmts.get(i));
            String a = list + "[" + i + "]";
            out.put(s, a);
            switch ((String) s.get("k")) {
                case "if" -> {
                    index(l(s.get("then")), a + "/0", out);
                    index(l(s.get("else")), a + "/1", out);
                }
                case "switch" -> {
                    int k = 0;
                    for (Object c : l(s.get("cases"))) {
                        index(l(m(c).get("body")), a + "/" + k++, out);
                    }
                    index(l(s.get("default")), a + "/" + k, out);
                }
                case "loop", "block" -> index(l(s.get("body")), a + "/0", out);
                default -> { }
            }
        }
    }

    /** A binding in the prototype's spelling: {@code null}, or {@code P<k>} / {@code A<n>} followed by {@code [<expression as the kit's map prints it>]}. */
    static String show(Bound b) {
        if (b instanceof Bound.Null) {
            return "null";
        }
        achates.own.Path p = ((Bound.Ref) b).path();
        StringBuilder sb = new StringBuilder(p.root().parameter() ? "P" : "A").append(p.root().index());
        for (Ir.Expr e : p.steps()) {
            sb.append('[').append(expr(e)).append(']');
        }
        return sb.toString();
    }

    static String expr(Ir.Expr e) {
        return switch (e) {
            case Ir.Const c -> "{k=const, type=" + c.type().descriptor() + ", value=" + c.value() + "}";
            case Ir.Load x -> "{k=load, place=" + place(x.place()) + "}";
            case Ir.Unop u -> "{k=unop, op=" + u.op() + ", arg=" + expr(u.arg()) + "}";
            case Ir.Binop x -> "{k=binop, op=" + x.op() + ", left=" + expr(x.left()) + ", right=" + expr(x.right()) + "}";
            case Ir.Conv x -> "{k=conv, op=" + x.op() + ", arg=" + expr(x.arg()) + "}";
            case Ir.Alen x -> "{k=alen, array=" + place(x.array()) + "}";
            default -> throw new IllegalStateException("an expression in an index: " + e);
        };
    }

    static String place(Ir.Place p) {
        return switch (p) {
            case Ir.LocalPlace x -> "{k=local, name=" + x.name() + "}";
            case Ir.ElemPlace x -> "{k=elem, array=" + place(x.array()) + ", index=" + expr(x.index()) + "}";
        };
    }
}
