package achates.own;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** M5-S3's two leftovers, implemented from ownership sections 3 and 7 by M6-T1b. */
@Tag("fast")
class DetailAndClassNameTest {
    @Test void aGetfieldOnModuleInfoIsRefusedAndContainingClassesAreOpenToo() {
        Ir.ClassRecord bad = T.finalCls("spec.module-info", T.fld("x", "I", true));
        Ir.ClassRecord holder = T.finalCls("p.Holder", T.fld("c", "Lspec/module-info;", true));
        Checked checked = T.check(List.of(bad, holder),
                T.g("read").p("p", "Lspec/module-info;").ret("I").local("x", "I")
                        .body(T.getF("x", "p", "spec.module-info", "x"), T.ret(T.v("x"))),
                T.g("container").p("p", "Lp/Holder;").body(T.retVoid()));
        T.assertRejected(checked, "p.G#read(Lspec/module-info;)I", "UNSUPPORTED_TYPE:Lspec/module-info;");
        T.assertRejected(checked, "p.G#container(Lp/Holder;)V", "UNSUPPORTED_TYPE:Lp/Holder;");
    }

    @Test void unknownExternalDetailsAreSanitizedBeforeTheyAreOrderedAndDeduplicated() {
        String first = "bad\u0085";
        String second = "bad\u0086";
        Checked checked = T.check(
                T.M.of("p.C", first).p("a", "[I").ret("[I").body(T.ret(T.v("a"))),
                T.M.of("p.C", second).p("a", "[I").ret("[I").body(T.ret(T.v("a"))),
                T.g("call").p("a", "[I").local("x", "[I").body(
                        T.at(7, T.setCall("x", "p.C#" + first + "([I)[I", T.v("a")), T.setCall("x", "p.C#" + second + "([I)[I", T.v("a"))),
                        T.retVoid()));
        T.assertRejected(checked, "p.G#call([I)V", "UNKNOWN_EXTERNAL:p.C#bad\uFFFD([I)[I@7");
        // The ids still distinguish both methods; only the generated reason's detail uses the sanitized spelling.
        assertEquals(List.of("p.C#" + first + "([I)[I", "p.C#" + second + "([I)[I", "p.G#call([I)V"),
                checked.manifest().methods().stream().map(Manifest.Entry::id).toList());
        assertFalse(checked.manifest().methods().stream().filter(m -> m.id().equals("p.G#call([I)V"))
                .flatMap(m -> ((Manifest.Rejected) m).reasons().stream()).flatMap(r -> r.detail().stream())
                .anyMatch(d -> d.codePoints().anyMatch(Character::isISOControl)));
        assertDoesNotThrow(() -> ManifestWriter.write(checked.manifest()));
    }

    @Test void everyIsoControlAndUnpairedSurrogateUsesTheLiftersSpellingButPairsArePreserved() {
        for (int cp = 0; cp <= 0x9F; cp++) {
            String raw = "x" + (char) cp + "y";
            String expected = Character.isISOControl(cp) ? "x\uFFFDy" : raw;
            assertEquals(expected, Reasons.of("UNKNOWN_EXTERNAL", raw, Optional.of(4)).detail().orElseThrow());
        }
        String raw = "p.π\uD83D\uDE00\uD800x\uDC00";
        assertEquals("p.π\uD83D\uDE00\uFFFDx\uFFFD", Reasons.of("UNKNOWN_EXTERNAL", raw, Optional.empty()).detail().orElseThrow());
    }
}
