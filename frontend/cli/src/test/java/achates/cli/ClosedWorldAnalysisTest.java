package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import achates.lift.ClassPath;
import achates.own.OwnChecker;
import achates.scan.ScanReport;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.Optional;
import java.util.Set;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** The checker is the oracle for acceptance; real class files independently check the document's class universe. */
@Tag("fast")
class ClosedWorldAnalysisTest {
    @TempDir Path tmp;
    private static final Optional<Integer> NO_LINE = Optional.empty();
    private static final Ir.ClassRecord LEAF = new Ir.ClassRecord("p.Leaf", Ir.ClassKind.CLASS, "java.lang.Object", List.of());

    private static Ir.Lifted read() {
        return new Ir.Lifted("p.Use#read(Lp/Leaf;)I", Ir.Compiler.javac,
                List.of(new Ir.Param("p0", new Ir.ClassType("p.Leaf"), false, false)),
                new Ir.Ret(Ir.Type.I, false, false), List.of(), List.of(new Ir.Return(new Ir.Const(Ir.Type.I, "1"), NO_LINE)));
    }

    private static List<ScanReport.Outside> outside(Ir.Document doc, String entry) throws Exception {
        return ClosedWorldAnalysis.outside("u", doc, OwnChecker.check(doc), Set.of(entry));
    }

    private ClassPath classes(boolean subclass) throws Exception {
        Path src = tmp.resolve(subclass ? "extended-src" : "leaf-src");
        Path out = tmp.resolve(subclass ? "extended" : "leaf");
        Files.createDirectories(src);
        Files.createDirectories(out);
        Path leaf = src.resolve("Leaf.java");
        Files.writeString(leaf, "package p; public class Leaf {}\n");
        var args = new java.util.ArrayList<>(List.of("--release", "21", "-d", out.toString(), leaf.toString()));
        if (subclass) {
            Path mid = src.resolve("Mid.java");
            Path sub = src.resolve("Sub.java");
            Files.writeString(mid, "package p; public class Mid extends Leaf {}\n");
            Files.writeString(sub, "package p; public final class Sub extends Mid {}\n");
            args.addAll(List.of(mid.toString(), sub.toString()));
        }
        assertEquals(0, javax.tools.ToolProvider.getSystemJavaCompiler().run(null, null, null, args.toArray(String[]::new)));
        return ClassPath.of(List.of(out));
    }

    @Test
    void aLeafWithNoSubclassIsAnOutsideConstraintWithNoFinding() throws Exception {
        Ir.Document doc = new Ir.Document(List.of(read()), List.of(LEAF));
        List<ScanReport.Outside> facts = outside(doc, read().id());
        assertEquals(List.of(new ScanReport.Outside("u", read().id(), List.of("p.Leaf"), List.of())), facts);
        assertEquals(List.of(), Scanner.Overriders.crossCheck("u", classes(false), List.of("p.Leaf"), facts));
    }

    @Test
    void anInUnitSubclassRefusesTheEntryAndAppearsInNeitherList() throws Exception {
        Ir.ClassRecord mid = new Ir.ClassRecord("p.Mid", Ir.ClassKind.CLASS, "p.Leaf", List.of());
        Ir.ClassRecord sub = new Ir.ClassRecord("p.Sub", Ir.ClassKind.FINAL, "p.Mid", List.of());
        Ir.Document doc = new Ir.Document(List.of(read()), List.of(LEAF, mid, sub));
        assertTrue(OwnChecker.check(doc).rejected(read().id()).orElseThrow().reasons().stream().anyMatch(r -> r.code().equals("UNSUPPORTED_TYPE")));
        List<ScanReport.Outside> facts = outside(doc, read().id());
        assertEquals(List.of(), facts);
        assertEquals(List.of(), Scanner.Overriders.crossCheck("u", classes(true), List.of("p.Leaf", "p.Mid", "p.Sub"), facts));
    }

    @Test
    void omittedSubclassRecordsAreFindingsIncludingIndirectExtensions() throws Exception {
        // Simulate a defective lifter, without changing its verdict: rule 4's omission is checked against the bytes.
        Ir.Document doc = new Ir.Document(List.of(read()), List.of(LEAF));
        List<ScanReport.Outside> facts = outside(doc, read().id());
        assertEquals(List.of(new ScanReport.ClosedWorld("u", "p.Leaf", "p.Mid"), new ScanReport.ClosedWorld("u", "p.Leaf", "p.Sub")),
                Scanner.Overriders.crossCheck("u", classes(true), List.of("p.Leaf", "p.Mid", "p.Sub"), facts));
        assertTrue(OwnChecker.check(doc).accepted(read().id()).isPresent());
    }

    @Test
    void staticCallersCarryLeafConstraintsFromTheirTransitiveActivation() throws Exception {
        Ir.Lifted call = new Ir.Lifted("p.Use#call(Lp/Leaf;)I", Ir.Compiler.javac, read().params(), read().ret(),
                List.of(new Ir.Local("v0", Ir.Type.I)), List.of(
                        new Ir.AssignCall("v0", new Ir.Call(read().id(), List.of(new Ir.Load(new Ir.LocalPlace("p0")))), NO_LINE),
                        new Ir.Return(new Ir.Load(new Ir.LocalPlace("v0")), NO_LINE)));
        Ir.Document doc = new Ir.Document(List.of(call, read()), List.of(LEAF));
        assertEquals(List.of(new ScanReport.Outside("u", call.id(), List.of("p.Leaf"), List.of())), outside(doc, call.id()));
    }

    @Test
    void fieldClosureNamesLeafClassesEvenWhenTheMethodOnlyReadsAScalar() throws Exception {
        Ir.ClassRecord holder = new Ir.ClassRecord("p.Holder", Ir.ClassKind.FINAL, "java.lang.Object",
                List.of(new Ir.FieldRecord("leaf", "Lp/Leaf;", false, false, false)));
        Ir.Lifted m = new Ir.Lifted("p.Use#holder(Lp/Holder;)I", Ir.Compiler.javac,
                List.of(new Ir.Param("p0", new Ir.ClassType("p.Holder"), false, false)), read().ret(), List.of(), read().code());
        assertEquals(List.of(new ScanReport.Outside("u", m.id(), List.of("p.Leaf"), List.of())), outside(new Ir.Document(List.of(m), List.of(holder, LEAF)), m.id()));
    }

    @Test
    void chaTargetsComeFromDispatchSitesRatherThanAllCallees() throws Exception {
        Ir.Lifted target = new Ir.Lifted("p.Leaf#m()I", Ir.Compiler.javac,
                List.of(new Ir.Param("this", new Ir.ClassType("p.Leaf"), false, false)), read().ret(), List.of(), read().code());
        Ir.Lifted call = new Ir.Lifted("p.Use#cha(Lp/Leaf;)I", Ir.Compiler.javac, read().params(), read().ret(),
                List.of(new Ir.Local("v0", Ir.Type.I)), List.of(
                        new Ir.CheckNonNull(new Ir.LocalPlace("p0"), NO_LINE),
                        new Ir.AssignCall("v0", new Ir.Call(target.id(), List.of(new Ir.Load(new Ir.LocalPlace("p0"))), Optional.of(Ir.Dispatch.cha)), NO_LINE),
                        new Ir.Return(new Ir.Load(new Ir.LocalPlace("v0")), NO_LINE)));
        Ir.Document doc = new Ir.Document(List.of(target, call), List.of(LEAF));
        assertEquals(List.of(new ScanReport.Outside("u", call.id(), List.of("p.Leaf"), List.of(target.id()))), outside(doc, call.id()));
        assertEquals(List.of(new ScanReport.Outside("u", target.id(), List.of("p.Leaf"), List.of())), outside(doc, target.id()));
    }
}
