package achates.own.api;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;

import achates.ir.Ir;
import achates.own.OwnChecker;
import achates.own.TypeClasses;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** The harness's public query, used from outside the checker's package (docs/ownership.md section 3; M4-T15b's handoff). */
@Tag("fast")
class TypeClassesApiTest {
    private static Ir.FieldRecord field(String name, String type, boolean isFinal) {
        return new Ir.FieldRecord(name, type, isFinal, false, false);
    }

    private static Ir.ClassRecord cls(String name, Ir.FieldRecord... fields) {
        return new Ir.ClassRecord(name, Ir.ClassKind.FINAL, "java.lang.Object", List.of(fields));
    }

    @Test
    void allThreeKindsArePublicAndUseBinaryNames() {
        TypeClasses classes = OwnChecker.classify(List.of(
                cls("p.Outer$Point", field("x", "I", true)),
                cls("p.Box", field("w", "[I", true)),
                cls("p.Open", field("s", "Ljava/lang/String;", true))));
        assertEquals(TypeClasses.Kind.VALUE, classes.kind("p.Outer$Point"));
        assertEquals(TypeClasses.Kind.OWNED, classes.kind("p.Box"));
        assertEquals(TypeClasses.Kind.OPEN, classes.kind("p.Open"));
        assertEquals(TypeClasses.Kind.OPEN, classes.kind("p.Unknown"));
        assertEquals(TypeClasses.Kind.OPEN, classes.kind("Lp/Outer$Point;"));
        assertEquals(TypeClasses.Kind.OPEN, classes.kind("p/Outer$Point"));
    }

    @Test
    void immutableAndOwnedDependenciesAreClassifiedFromTheWholeSetInAnyOrder() {
        List<Ir.ClassRecord> records = new ArrayList<>(List.of(
                cls("p.Point", field("x", "I", true)),
                cls("p.Segment", field("point", "Lp/Point;", true)),
                cls("p.Box", field("segment", "Lp/Segment;", false)),
                cls("p.Holder", field("box", "Lp/Box;", true))));
        for (int i = 0; i < records.size(); i++) {
            TypeClasses classes = OwnChecker.classify(records);
            assertEquals(TypeClasses.Kind.VALUE, classes.kind("p.Point"));
            assertEquals(TypeClasses.Kind.VALUE, classes.kind("p.Segment"));
            assertEquals(TypeClasses.Kind.OWNED, classes.kind("p.Box"));
            assertEquals(TypeClasses.Kind.OWNED, classes.kind("p.Holder"));
            Collections.rotate(records, 1);
        }
    }

    @Test
    void cyclesAndMissingDependenciesStayOpen() {
        TypeClasses classes = OwnChecker.classify(List.of(
                cls("p.A", field("b", "Lp/B;", false)),
                cls("p.B", field("a", "Lp/A;", false)),
                cls("p.Top", field("a", "Lp/A;", true)),
                cls("p.Missing", field("other", "Lp/Absent;", true))));
        for (String name : List.of("p.A", "p.B", "p.Top", "p.Missing", "p.Absent")) {
            assertEquals(TypeClasses.Kind.OPEN, classes.kind(name), name);
        }
    }

    @Test
    void recordsAndInheritedStateFollowTheCheckerRatherThanFieldFinalityAlone() {
        TypeClasses classes = OwnChecker.classify(List.of(
                new Ir.ClassRecord("p.Record", Ir.ClassKind.FINAL, "java.lang.Record", List.of(field("x", "I", true))),
                new Ir.ClassRecord("p.Base", Ir.ClassKind.ABSTRACT, "java.lang.Object", List.of(field("x", "I", true))),
                new Ir.ClassRecord("p.Sub", Ir.ClassKind.FINAL, "p.Base", List.of()),
                new Ir.ClassRecord("p.Interface", Ir.ClassKind.INTERFACE, "java.lang.Object", List.of())));
        assertEquals(TypeClasses.Kind.VALUE, classes.kind("p.Record"));
        assertEquals(TypeClasses.Kind.OPEN, classes.kind("p.Base"));
        assertEquals(TypeClasses.Kind.OPEN, classes.kind("p.Sub"));
        assertEquals(TypeClasses.Kind.OPEN, classes.kind("p.Interface"));
    }

    @Test
    void aSnapshotDoesNotChangeWhenTheCallerChangesTheInputListOrMakesAnotherQuery() {
        List<Ir.ClassRecord> records = new ArrayList<>(List.of(cls("p.C", field("x", "I", true))));
        TypeClasses first = OwnChecker.classify(records);
        records.clear();
        records.add(cls("p.C", field("x", "I", false)));
        TypeClasses second = OwnChecker.classify(records);
        assertEquals(TypeClasses.Kind.VALUE, first.kind("p.C"));
        assertEquals(TypeClasses.Kind.OWNED, second.kind("p.C"));
        assertEquals(TypeClasses.Kind.OPEN, OwnChecker.classify(List.of()).kind("p.C"));
        assertEquals(TypeClasses.Kind.VALUE, first.kind("p.C"));
    }

    @Test
    void duplicateNamesAreRefusedInsteadOfChoosingOneRecord() {
        Ir.ClassRecord value = cls("p.C", field("x", "I", true));
        Ir.ClassRecord owned = cls("p.C", field("x", "I", false));
        for (List<Ir.ClassRecord> records : List.of(List.of(value, owned), List.of(owned, value), List.of(value, value))) {
            IllegalArgumentException e = assertThrows(IllegalArgumentException.class, () -> OwnChecker.classify(records));
            assertEquals("the class p.C has two records", e.getMessage());
        }
    }
}
