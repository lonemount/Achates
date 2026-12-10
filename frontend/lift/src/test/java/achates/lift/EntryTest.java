package achates.lift;

import static org.junit.jupiter.api.Assertions.assertArrayEquals;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import achates.ir.IrWriter;
import java.io.IOException;
import java.io.OutputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.jar.JarEntry;
import java.util.jar.JarOutputStream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** Entries, class paths and determinism: what is a usage error, what the output does not depend on. */
@Tag("fast")
class EntryTest {
    private static final String SOURCE = """
            package p;
            public abstract class E {
                public static int add(int a, int b) { return a + b; }
                public static long q(long a, long b) { return a / b; }
                public static int abs(int x) { if (x >= 0) return x; return -x; }
                public abstract int f(int a);
                public native int g(int a);
            }
            """;

    private static Ir.Document lift(Map<String, byte[]> classes, String... ids) throws Exception {
        return Lifter.lift(ClassPath.ofClasses(classes), List.of(ids), Ir.Compiler.javac);
    }

    @Test
    void malformedIdsAreUsageErrors() {
        Map<String, byte[]> classes = Compile.java("p.E", SOURCE);
        for (String id : List.of("", "add", "p.E.add(II)I", "p.E#add", "p.E#add(II", "p.E#add(II)", "p.E#add(Q)I", "#add(II)I", "p.E#(II)I", "p..E#add(II)I", "p.E#a b(II)I", "p.E#add(II)I ", "p.\uD800E#add(II)I", "p.E#a\uDC00(II)I", "p.E#add(Lp/\uD800;)I")) {
            EntryException e = assertThrows(EntryException.class, () -> lift(classes, id), "[" + id + "]");
            assertTrue(e.getMessage().contains("not a method id"), e.getMessage());
        }
    }

    @Test
    void missingClassesAndMethodsAreUsageErrors() {
        Map<String, byte[]> classes = Compile.java("p.E", SOURCE);
        assertTrue(assertThrows(EntryException.class, () -> lift(classes, "p.Nope#add(II)I")).getMessage().contains("class not found"));
        assertTrue(assertThrows(EntryException.class, () -> lift(classes, "p.E#add(JJ)J")).getMessage().contains("no such method"));
        assertTrue(assertThrows(EntryException.class, () -> lift(classes, "p.E#nope(II)I")).getMessage().contains("no such method"));
        assertTrue(assertThrows(EntryException.class, () -> lift(classes)).getMessage().contains("no entry"));
    }

    @Test
    void methodsWithoutCodeAreUsageErrorsNotRefusals() {
        Map<String, byte[]> classes = Compile.java("p.E", SOURCE);
        assertTrue(assertThrows(EntryException.class, () -> lift(classes, "p.E#f(I)I")).getMessage().contains("no code"));
        assertTrue(assertThrows(EntryException.class, () -> lift(classes, "p.E#g(I)I")).getMessage().contains("no code"));
    }

    @Test
    void aBadEntryStopsTheRunBeforeAnyMethodIsLifted() {
        Map<String, byte[]> classes = Compile.java("p.E", SOURCE);
        assertThrows(EntryException.class, () -> lift(classes, "p.E#add(II)I", "p.E#q(JJ)J", "p.E#nope()V"));
    }

    @Test
    void theClassFileMustBeTheClassThatWasAsked() {
        Map<String, byte[]> classes = Compile.java("p.E", SOURCE);
        Map<String, byte[]> wrong = Map.of("p.X", classes.get("p.E"));
        LiftFailure e = assertThrows(LiftFailure.class, () -> lift(wrong, "p.X#add(II)I"));
        assertTrue(e.getMessage().contains("says it is p.E, not p.X"), e.getMessage());
    }

    @Test
    void aClassFileThatCannotBeReadIsAFailure() {
        Map<String, byte[]> junk = Map.of("p.E", new byte[] {1, 2, 3, 4});
        assertThrows(LiftFailure.class, () -> lift(junk, "p.E#add(II)I"));
        byte[] good = Compile.java("p.E", SOURCE).get("p.E");
        byte[] cut = java.util.Arrays.copyOf(good, good.length - 40);
        assertThrows(LiftFailure.class, () -> lift(Map.of("p.E", cut), "p.E#add(II)I"));
    }

    @Test
    void theDocumentDoesNotDependOnTheOrderOrRepetitionOfTheEntries() throws Exception {
        Map<String, byte[]> classes = Compile.java("p.E", SOURCE);
        List<String> ids = new ArrayList<>(List.of("p.E#add(II)I", "p.E#q(JJ)J", "p.E#abs(I)I"));
        byte[] first = IrWriter.write(lift(classes, ids.toArray(new String[0])));
        for (int k = 0; k < 6; k++) {
            Collections.rotate(ids, 1);
            if (k % 2 == 1) {
                Collections.reverse(ids);
            }
            assertArrayEquals(first, IrWriter.write(lift(classes, ids.toArray(new String[0]))));
        }
        List<String> repeated = new ArrayList<>(ids);
        repeated.addAll(ids);
        assertArrayEquals(first, IrWriter.write(lift(classes, repeated.toArray(new String[0]))));
        Ir.Document doc = lift(classes, ids.toArray(new String[0]));
        assertEquals(List.of("p.E#abs(I)I", "p.E#add(II)I", "p.E#q(JJ)J"), doc.methods().stream().map(Ir.Method::id).toList());
    }

    @Test
    void theSameInputGivesTheSameBytesFromSeparateRuns() throws Exception {
        byte[] a = IrWriter.write(lift(Compile.java("p.E", SOURCE), "p.E#add(II)I", "p.E#q(JJ)J", "p.E#abs(I)I"));
        byte[] b = IrWriter.write(lift(Compile.java("p.E", SOURCE), "p.E#add(II)I", "p.E#q(JJ)J", "p.E#abs(I)I"));
        assertArrayEquals(a, b);
    }

    @Test
    void theCompilerIsTheCallersWord() throws Exception {
        Map<String, byte[]> classes = Compile.java("p.E", SOURCE);
        for (Ir.Compiler c : Ir.Compiler.values()) {
            Ir.Document doc = Lifter.lift(ClassPath.ofClasses(classes), List.of("p.E#add(II)I", "p.E#abs(I)I"), c);
            assertTrue(doc.methods().stream().allMatch(m -> m.compiler() == c));
        }
    }

    @Test
    void methodsOfAClassAreListedInClassFileOrder() throws Exception {
        Map<String, byte[]> classes = Compile.java("p.E", SOURCE);
        List<Lifter.MethodInfo> methods = Lifter.methods(ClassPath.ofClasses(classes), "p.E");
        assertEquals(List.of("p.E#<init>()V", "p.E#add(II)I", "p.E#q(JJ)J", "p.E#abs(I)I", "p.E#f(I)I", "p.E#g(I)I"), methods.stream().map(Lifter.MethodInfo::id).toList());
        assertFalse(methods.get(0).isStatic());
        assertTrue(methods.get(1).isStatic());
        assertTrue(methods.get(4).hasNoCode() && methods.get(5).hasNoCode());
        assertFalse(methods.get(1).isSyntheticOrBridge());
    }

    // ---- class paths ----

    @Test
    void aDirectoryAndAJar(@TempDir Path tmp) throws Exception {
        Map<String, byte[]> classes = Compile.java("p.E", SOURCE);
        Path dir = tmp.resolve("classes");
        Files.createDirectories(dir.resolve("p"));
        Files.write(dir.resolve("p/E.class"), classes.get("p.E"));
        Path jar = tmp.resolve("e.jar");
        try (OutputStream out = Files.newOutputStream(jar); JarOutputStream jos = new JarOutputStream(out)) {
            jos.putNextEntry(new JarEntry("p/E.class"));
            jos.write(classes.get("p.E"));
            jos.closeEntry();
        }
        byte[] fromDir = IrWriter.write(Lifter.lift(ClassPath.of(List.of(dir)), List.of("p.E#add(II)I"), Ir.Compiler.javac));
        byte[] fromJar = IrWriter.write(Lifter.lift(ClassPath.of(List.of(jar)), List.of("p.E#add(II)I"), Ir.Compiler.javac));
        assertArrayEquals(fromDir, fromJar);
        assertArrayEquals(fromDir, IrWriter.write(lift(classes, "p.E#add(II)I")));
        assertEquals(Optional.empty(), ClassPath.of(List.of(dir, jar)).find("p.Nope"));
        assertEquals(Optional.empty(), ClassPath.of(List.of(dir)).find("p..E"));
        assertEquals(Optional.empty(), ClassPath.of(List.of(dir)).find("../p.E"));
    }

    @Test
    void theFirstElementThatHasTheClassWins(@TempDir Path tmp) throws Exception {
        Path first = tmp.resolve("first");
        Path second = tmp.resolve("second");
        for (Path d : List.of(first, second)) {
            Files.createDirectories(d.resolve("p"));
        }
        Files.write(first.resolve("p/E.class"), Compile.java("p.E", SOURCE.replace("a + b", "a - b")).get("p.E"));
        Files.write(second.resolve("p/E.class"), Compile.java("p.E", SOURCE).get("p.E"));
        Ir.Lifted m = (Ir.Lifted) Lifter.lift(ClassPath.of(List.of(first, second)), List.of("p.E#add(II)I"), Ir.Compiler.javac).methods().get(0);
        assertEquals("return (a - b)", Lift.show(m));
        m = (Ir.Lifted) Lifter.lift(ClassPath.of(List.of(second, first)), List.of("p.E#add(II)I"), Ir.Compiler.javac).methods().get(0);
        assertEquals("return (a + b)", Lift.show(m));
    }

    @Test
    void aMissingClassPathElementIsAnError(@TempDir Path tmp) {
        assertThrows(IOException.class, () -> ClassPath.of(List.of(tmp.resolve("nope"))));
        Map<String, Integer> unused = new LinkedHashMap<>();
        assertTrue(unused.isEmpty());
    }
}
