package achates.cli;

import achates.emit.LeanEmitter;
import achates.ir.Ir;
import achates.ir.IrReader;
import achates.ir.IrValidator;
import achates.ir.IrWriter;
import achates.own.OwnChecker;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Optional;
import java.util.stream.Stream;

/**
 * The checks of review/M5-F3b-f1 (a helper program, no marker). In the CLI's package (IrRewrites, Rewrites, GoldenIr.generated and
 * PackagePlan are package-private), compiled against the install's jars and run with {@code java -cp}: a {@code -D} or the source
 * launcher's {@code --add-modules} makes constant extraction refuse every lift (L38.4).
 *   java -cp <drv>:<lib>/* achates.cli.Derive <class dir of tools/Tables.java> <tests/fixtures/expected/ir>
 * Prints {@code ok   ...} or {@code FAIL ...} per check and exits 1 when one fails.
 *
 * <p>The property (docs/notes/mutation.md, "IR rewrites"; the stop rule of plan/M5-tasks.md M5-T6a): the document that an IR rewrite
 * hands to the run is valid and differs from the lifter's by the places applied and nothing else (its classes, its constants and so its
 * Consts.lean are the lifter's), so that what the run builds is what the candidate check approved. A rewritten document that the
 * validator refuses is "N error(s) before any run" in `achates diff`, which RunCatalog judges a harness error: a stop of M5-T6a.
 * And a pack (PackagePlan) holds every member's constants, in the order of 2.7, or is no pack when two members disagree on one.
 *
 * <p>1. tools/Tables.java through GoldenIr.generated, the order of `achates diff`'s extraction (lift, Rewrites.ir, IrWriter.write,
 *    OwnChecker.check of the bytes, LeanEmitter.emit), under each of the six rewrites: every method (each rewrite plants at least one
 *    place), {f, g} and {f, g, h}.
 * 2. Every golden IR document with constants (the 45 that stopped M5-T6a at 2026-10-10), read and put through each rewrite, then
 *    write, check and emit: valid, classes and constants as they were, Consts.lean byte for byte when a place was applied.
 * 3. DocumentDerivation.merge through PackagePlan.mergedDocument and mergedModules: class names whose order by UTF-16 units is not
 *    their order by UTF-8 bytes, two keys that differ in the descriptor alone, either member order; two values of one key.
 */
public final class Derive {
    static int fails;

    static void check(String what, boolean ok, String detail) {
        System.out.println((ok ? "ok   " : "FAIL ") + what + (ok || detail.isEmpty() ? "" : ": " + detail));
        if (!ok) {
            fails++;
        }
    }

    public static void main(String[] args) throws Exception {
        List<Path> path = List.of(Path.of(args[0]));
        String c = "review.Tables#";
        List<String> all = List.of(c + "arms(I)I", c + "boxed(Lreview/Tables$Box;I)I", c + "cont(I)I", c + "f(I)I", c + "fall(II)I", c + "g(I)I",
                c + "h(I)I", c + "loops(I)I");
        Ir.FieldKey t = new Ir.FieldKey("review.Tables", "T", Ir.Type.valueOf("[I"));

        // 1. the lifter's documents, rewritten as the run rewrites them
        Ir.Document plain = GoldenIr.generated(null, Rewrites.NONE, "javac", path, null, all).document();
        check("control: the eight methods lifted, one constant (review.Tables.T [I), one class record (review.Tables$Box)",
                plain.methods().stream().allMatch(m -> m instanceof Ir.Lifted) && plain.constants().size() == 1 && plain.constants().get(0).key().equals(t)
                && plain.classes().stream().map(Ir.ClassRecord::name).toList().equals(List.of("review.Tables$Box")),
                plain.methods() + " " + plain.constants() + " " + plain.classes());
        for (String name : IrRewrites.NAMES) {
            for (List<String> ids : List.of(all, List.of(c + "f(I)I", c + "g(I)I"), List.of(c + "f(I)I", c + "g(I)I", c + "h(I)I"))) {
                String label = name + " on " + (ids == all ? "every method" : ids.size() == 2 ? "f, g" : "f, g, h");
                Rewrites planted = new Rewrites(name, null);
                try {
                    Ir.Document before = GoldenIr.generated(null, Rewrites.NONE, "javac", path, null, ids).document();
                    Ir.Document after = GoldenIr.generated(null, planted, "javac", path, null, ids).document();
                    boolean planting = ids != all || !planted.report().contains(" places=0 ");
                    boolean same = after.classes().equals(before.classes()) && after.constants().equals(before.constants())
                            && after.methods().stream().map(Ir.Method::id).toList().equals(before.methods().stream().map(Ir.Method::id).toList());
                    check(label + ": the rewritten document is valid and keeps classes and constants (" + planted.report() + ")", same && planting,
                            !planting ? "no place: the check plants nothing" : "classes, constants or ids changed");
                } catch (Exception e) {
                    check(label + ": the rewritten document is valid and keeps classes and constants (" + planted.report() + ")", false,
                            e.getClass().getSimpleName() + ": " + e.getMessage());
                }
            }
        }

        // 2. the goldens with constants
        List<Path> goldens;
        try (Stream<Path> s = Files.walk(Path.of(args[1]))) {
            goldens = s.filter(p -> p.toString().endsWith(".ir.json")).sorted().toList();
        }
        int documents = 0;
        int[] places = new int[IrRewrites.NAMES.size()];
        List<String> bad = new ArrayList<>();
        for (Path p : goldens) {
            byte[] bytes = Files.readAllBytes(p);
            if (!new String(bytes, StandardCharsets.UTF_8).contains("\"constants\":")) {
                continue;
            }
            Ir.Document d = IrReader.read(bytes);
            if (d.constants().isEmpty()) {
                continue;
            }
            documents++;
            String consts = LeanEmitter.emit(d).files().get("Consts.lean");
            for (int i = 0; i < IrRewrites.NAMES.size(); i++) {
                String name = IrRewrites.NAMES.get(i);
                try {
                    IrRewrites.Applied a = IrRewrites.apply(d, name);
                    places[i] += a.places();
                    Ir.Document r = a.document();
                    OwnChecker.check(IrWriter.write(r));
                    Map<String, String> files = LeanEmitter.emit(r).files();
                    if (!r.classes().equals(d.classes()) || !r.constants().equals(d.constants())) {
                        bad.add(name + " " + p + ": classes or constants changed");
                    } else if (!Objects.equals(files.get("Consts.lean"), consts)) {
                        bad.add(name + " " + p + ": Consts.lean changed");
                    } else if (a.places() == 0 && !r.equals(d)) {
                        bad.add(name + " " + p + ": no place, and the document changed");
                    }
                } catch (Exception e) {
                    bad.add(name + " " + p + ": " + e.getClass().getSimpleName() + ": " + e.getMessage());
                }
            }
        }
        StringBuilder counts = new StringBuilder();
        for (int i = 0; i < places.length; i++) {
            counts.append(i == 0 ? "" : ", ").append(IrRewrites.NAMES.get(i)).append(' ').append(places[i]);
        }
        check("goldens: " + documents + " documents with constants, each through the six rewrites, write, check and emit, classes, constants and"
                + " Consts.lean kept (places: " + counts + ")", documents > 0 && bad.isEmpty(), bad.size() + " failures: " + String.join("; ", bad.stream().limit(5).toList()));

        // 3. the merge
        Ir.FieldKey high = new Ir.FieldKey("q.�", "N", Ir.Type.I);          // UTF-8 EF BF BD: before U+10000 by bytes, after it by UTF-16 units
        Ir.FieldKey supp = new Ir.FieldKey("q.𐀀", "N", Ir.Type.I);    // U+10000, UTF-8 F0 90 80 80
        Ir.FieldKey wide = new Ir.FieldKey("q.𐀀", "N", Ir.Type.J);    // the same class and name, another descriptor
        Ir.Document one = doc(List.of(read("q.R1#a()I", high), read("q.R1#b()J", wide)),
                List.of(new Ir.ScalarConstant(high, "1"), new Ir.ScalarConstant(wide, "-2")));
        Ir.Document two = doc(List.of(read("q.R2#c()I", supp)), List.of(new Ir.ScalarConstant(supp, "3")));
        check("merge: each member is valid", IrValidator.validate(IrWriter.write(one)).isEmpty() && IrValidator.validate(IrWriter.write(two)).isEmpty(),
                IrValidator.validate(IrWriter.write(one)) + " " + IrValidator.validate(IrWriter.write(two)));
        PackagePlan.Member m1 = new PackagePlan.Member(null, "javac", "a", LeanEmitter.emit(one).files(), one);
        PackagePlan.Member m2 = new PackagePlan.Member(null, "javac", "b", LeanEmitter.emit(two).files(), two);
        Ir.Document ab = PackagePlan.mergedDocument(List.of(m1, m2));
        Ir.Document ba = PackagePlan.mergedDocument(List.of(m2, m1));
        check("merge: three constants, in the order of UTF-8 bytes, whatever the member order", ab != null && ab.equals(ba)
                && ab.constants().stream().map(Ir.Constant::key).toList().equals(List.of(high, supp, wide)), String.valueOf(ab == null ? null : ab.constants()));
        var errors = ab == null ? List.of() : IrValidator.validate(IrWriter.write(ab));
        check("merge: the merged document is valid", ab != null && errors.isEmpty(), errors.toString());
        check("merge: the pack is each member's golden text (mergedModules is not null)", PackagePlan.mergedModules(List.of(m1, m2)) != null, "");
        Ir.Document clash = doc(List.of(read("q.R3#d()I", supp)), List.of(new Ir.ScalarConstant(supp, "4")));
        PackagePlan.Member m3 = new PackagePlan.Member(null, "javac", "c", LeanEmitter.emit(clash).files(), clash);
        check("merge: two values of one key make no pack", PackagePlan.mergedDocument(List.of(m2, m3)) == null
                && PackagePlan.mergedModules(List.of(m2, m3)) == null, "");

        System.out.println(fails == 0 ? "Derive: all ok" : "Derive: " + fails + " FAIL");
        System.exit(fails == 0 ? 0 : 1);
    }

    static Ir.Document doc(List<Ir.Method> methods, List<Ir.Constant> constants) {
        List<Ir.Method> sorted = new ArrayList<>(methods);
        sorted.sort((x, y) -> PackagePlan.compareUtf8(x.id(), y.id()));
        return new Ir.Document(sorted, List.of(), constants);
    }

    static Ir.Lifted read(String id, Ir.FieldKey key) {
        Ir.Type type = key.accessType();
        return new Ir.Lifted(id, Ir.Compiler.javac, List.of(), new Ir.Ret(type, false, false), List.of(new Ir.Local("x", type)), List.of(
                new Ir.Assign("x", new Ir.Load(new Ir.StaticPlace(key)), Optional.empty()),
                new Ir.Return(new Ir.Load(new Ir.LocalPlace("x")), Optional.empty())), List.of());
    }
}
