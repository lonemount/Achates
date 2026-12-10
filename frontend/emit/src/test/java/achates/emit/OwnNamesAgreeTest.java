package achates.emit;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import achates.ir.IrValidator;
import achates.ir.IrWriter;
import achates.own.FunctionNames;
import achates.own.OwnException;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Optional;
import java.util.Random;
import java.util.Set;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * The manifest's {@code lean} name (docs/ownership.md section 8) is the name that the emitter writes, and {@code achates lean} fails when they differ
 * (M3-T3c), so the two implementations of docs/naming.md ("Names", "Overloads", "Functions under functions": {@code achates.own.FunctionNames} and this
 * module's {@code LeanNames} with the document-level rules of {@code LeanEmitter}) must give the same name to every method of every document, and
 * refuse the same documents. The documents are built from components that press each rule, and the test compares the emitter's names with the checker's,
 * as the emitter writes the lifted methods and the checker names the accepted ones (here all of them).
 */
@Tag("fast")
class OwnNamesAgreeTest {
    private static final List<String> CLASSES = List.of("p.A", "p.Outer$In", "n.f", "n", "main", "main.A", "registry", "Registry", "p.main", "p.def", "q.un_safe", "q.unsafe",
            "q._hyg", "q._hyg_", "r.O", "r.\u00e9", "_p._A", "p.Type", "p.1x");
    private static final List<String> NAMES = List.of("f", "eq_1", "f_I_I", "f_IJ_J", "unsafe", "un_safe", "Sorry", "end", "this", "_hyg", "_hyg_", "_x", "_root_", "getUnsafe", "a$b",
            "\u00e9", "loop0", "implemented_by");
    /** Parameter letters and the result letter: the types that the overload suffix spells (Z, I, J), which an M2 body can have. */
    private static final List<String> DESCRIPTORS = List.of("(I)I", "(II)I", "(IJ)J", "(J)J", "(JI)I", "()I", "(I)J");

    private static Ir.Lifted method(String cls, String name, String desc) {
        String params = desc.substring(1, desc.indexOf(')'));
        String ret = desc.substring(desc.indexOf(')') + 1);
        List<Ir.Param> ps = new ArrayList<>();
        for (int k = 0; k < params.length(); k++) {
            ps.add(new Ir.Param("p" + k, Ir.Type.valueOf(String.valueOf(params.charAt(k))), false, false));
        }
        Ir.Type rt = Ir.Type.valueOf(ret);
        Ir.Code body = new Ir.Return(new Ir.Const(rt, "0"), Optional.empty());
        return new Ir.Lifted(cls + "#" + name + desc, Ir.Compiler.javac, ps, new Ir.Ret(rt, false, false), List.of(), List.of(body));
    }

    private static final Comparator<String> BYTES = (a, b) -> Arrays.compareUnsigned(a.getBytes(StandardCharsets.UTF_8), b.getBytes(StandardCharsets.UTF_8));

    private static Ir.Document document(List<Ir.Method> ms) {
        List<Ir.Method> sorted = new ArrayList<>(ms);
        sorted.sort(Comparator.comparing(Ir.Method::id, BYTES));
        return new Ir.Document(sorted);
    }

    /** What the emitter says: the names in document order, or {@code null} for a refusal. */
    private static List<String> emitter(Ir.Document doc) {
        try {
            List<String> out = new ArrayList<>();
            for (Emitted.Method m : LeanEmitter.emit(doc).methods()) {
                out.add(m.id() + " = " + m.leanName());
            }
            return out;
        } catch (EmitException e) {
            return null;
        }
    }

    /** What the checker says for the same methods. */
    private static List<String> checker(Ir.Document doc) {
        Set<String> all = new LinkedHashSet<>();
        doc.methods().forEach(m -> all.add(m.id()));
        try {
            List<String> out = new ArrayList<>();
            FunctionNames.of(doc, all).forEach((id, name) -> out.add(id + " = " + name));
            return out;
        } catch (OwnException e) {
            return null;
        }
    }

    private static void agree(Ir.Document doc) {
        assertEquals(emitter(doc), checker(doc), () -> "the two namings differ on " + doc.methods().stream().map(Ir.Method::id).toList());
    }

    @Test
    void theTwoNamingsAgreeOnDocumentsThatPressEveryRule() {
        Random rnd = new Random(20261004L);
        int valid = 0, refused = 0;
        for (int round = 0; round < 3_000; round++) {
            int n = 1 + rnd.nextInt(5);
            Set<String> seen = new LinkedHashSet<>();
            List<Ir.Method> ms = new ArrayList<>();
            for (int k = 0; k < n; k++) {
                Ir.Lifted m = method(CLASSES.get(rnd.nextInt(CLASSES.size())), NAMES.get(rnd.nextInt(NAMES.size())), DESCRIPTORS.get(rnd.nextInt(DESCRIPTORS.size())));
                if (seen.add(m.id())) {
                    ms.add(m);
                }
            }
            Ir.Document doc = document(ms);
            // only documents that the validator accepts (an id that 2.2 refuses is the validator's business)
            if (!IrValidator.validate(IrWriter.write(doc)).isEmpty()) {
                continue;
            }
            valid++;
            if (checker(doc) == null) {
                refused++;
            }
            agree(doc);
        }
        // the corpus presses both outcomes
        assertTrue(valid > 1_500, "valid documents: " + valid);
        assertTrue(refused > 100 && refused < valid - 100, "refused documents: " + refused + " of " + valid);
    }

    @Test
    void theExamplesOfTheTextAgree() {
        agree(document(List.of(method("p.A", "add", "(II)I"), method("p.Outer$In", "f", "(I)I"))));
        agree(document(List.of(method("r.O", "f", "(I)I"), method("r.O", "f", "(IJ)J"))));
        agree(document(List.of(method("n.f", "eq_1", "(I)I"), method("n", "f", "(I)I"))));
        agree(document(List.of(method("registry", "eq_1", "(I)I"))));
        agree(document(List.of(method("p.main", "f", "(I)I"), method("Main", "f", "(I)I"), method("registry2", "f", "(I)I"))));
        agree(document(List.of(method("p.A", "unsafe", "(I)I"), method("p.A", "un_safe", "(I)I"))));
        agree(document(List.of(method("p.A", "_hyg", "(I)I"), method("p.A", "_hyg_", "(I)I"))));
        agree(document(List.of(method("p.A", "_cstage1", "(I)I"))));
    }

    @Test
    void everyM4DescriptorAndConstructorNameAgrees() throws Exception {
        List<String> descriptors = List.of("()V", "(BSCZ)I", "([I[[J)[B", "(Lp/A;Lp/Outer$In;)Lp/A;", "(Lp/Unsafe;)V");
        for (String desc : descriptors) {
            String id = "p.A#f" + desc;
            String suffix = LeanNames.overloadSuffix(desc);
            Ir.Refused a = new Ir.Refused(id, Ir.Compiler.javac, List.of(new Ir.Reason("UNSUPPORTED_INSN", Optional.empty(), Optional.empty(), Optional.empty())));
            Ir.Document doc = new Ir.Document(List.of(a, new Ir.Refused("p.A#f(I)I", Ir.Compiler.javac, a.reasons())));
            assertEquals(String.join(".", LeanNames.functionComponents(LeanNames.split(id), suffix, id)), FunctionNames.of(doc, Set.of(id)).get(id));
        }
        String id = "p.A#<init>()V";
        Ir.Refused ctor = new Ir.Refused(id, Ir.Compiler.javac, List.of(new Ir.Reason("UNSUPPORTED_INSN", Optional.empty(), Optional.empty(), Optional.empty())));
        Ir.Refused namedNew = new Ir.Refused("p.A#new(I)V", Ir.Compiler.javac, ctor.reasons());
        assertEquals("p.A.new__V", FunctionNames.of(new Ir.Document(List.of(ctor, namedNew)), Set.of(id)).get(id));
        assertEquals("p.A.new", String.join(".", LeanNames.functionComponents(LeanNames.split(id), "", id)));
    }
}
