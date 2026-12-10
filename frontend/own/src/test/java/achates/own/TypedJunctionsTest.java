package achates.own;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import achates.ir.IrReader;
import java.lang.reflect.InvocationTargetException;
import java.time.Duration;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** TJ0–TJ4 and TB, from the approved design's sections 4, 5 and 7, including its four findings. */
@Tag("fast")
class TypedJunctionsTest {
    private static final StmtAddr AT = StmtAddr.list(-1).at(0);
    private static final Optional<Integer> LINE = Optional.empty();

    private static Ir.Document document(String name) throws Exception {
        try (var in = TypedJunctionsTest.class.getResourceAsStream("/typed-junctions/" + name + ".json")) {
            assertNotNull(in, name);
            return IrReader.read(in.readAllBytes());
        }
    }

    private static Checked check(String name) throws Exception {
        Ir.Document doc = document(name);
        return assertTimeoutPreemptively(Duration.ofSeconds(5), () -> OwnChecker.check(doc), name);
    }

    private static Manifest.Accepted accepted(Checked c, String id, List<String> reads, List<String> writes) {
        var m = c.accepted(id).orElseThrow(() -> new AssertionError(c.manifest()));
        assertEquals(reads, m.reads(), id);
        assertEquals(writes, m.writes(), id);
        return m;
    }

    @Test void narrowingLoopsAndRecursionEndWithTheSpecifiedManifests() throws Exception {
        accepted(check("siblingloop"), "r.Use#walk(Lr/V1;)I", List.of(), List.of());
        assertEquals(List.of("AMBIGUOUS_PATH"), T.reasons(check("siblingloop2"), "r.Use#walk(Lr/V2;)I"));
        accepted(check("siblingrec"), "r.Use#rec(Lr/V2;)I", List.of("p"), List.of());
        accepted(check("sibling"), "r.Use#f(Lr/V1;)I", List.of(), List.of());
    }

    @Test void classFlowLinesLoopsAndRecursionKeepTheirReportsAndEnd() throws Exception {
        Checked line = check("flowline3");
        var reasons = line.rejected("t.Use#line(Lt/C;)I").orElseThrow().reasons();
        assertEquals(List.of(2, 3), reasons.stream().map(r -> r.line().orElseThrow()).toList());
        assertTrue(reasons.stream().allMatch(r -> r.code().equals("UNSUPPORTED_TYPE") && r.detail().equals(Optional.of("Lt/C;"))));
        assertEquals(List.of("AMBIGUOUS_PATH", "UNSUPPORTED_TYPE:Lt/C;"), T.reasons(check("flowloop"), "t.Use#loop(Lt/C;I)I"));
        assertEquals(List.of("UNSUPPORTED_TYPE:Lt/C;"), T.reasons(check("flowrec"), "t.Use#rec(Lt/C;)I"));
        for (String name : List.of("openflow", "openline")) {
            var checked = check(name);
            assertTrue(checked.manifest().methods().stream().anyMatch(m -> m instanceof Manifest.Rejected));
            assertTrue(checked.manifest().methods().stream().filter(m -> m instanceof Manifest.Rejected)
                    .map(m -> (Manifest.Rejected) m).anyMatch(m -> m.reasons().stream().anyMatch(r -> r.code().equals("AMBIGUOUS_PATH"))));
        }
    }

    @Test void f1AnUntypedMovedValueKeepsTheTypedSlotsWriteAndMoveFact() throws Exception {
        Checked c = check("g01");
        int forms = 0;
        for (var entry : c.manifest().methods()) {
            if (entry.id().contains("#dmv")) {
                forms++;
                var m = c.accepted(entry.id()).orElseThrow();
                assertEquals(List.of("h"), m.writes());
                assertTrue(c.resolutions().get(entry.id()).statements().values().stream().anyMatch(f -> f.moves().isPresent()));
            }
        }
        assertEquals(3, forms);
    }

    @Test void f2EveryRowReportAtTheJunctionRemainsIncludingRule2AndStaticArguments() throws Exception {
        Checked c = check("rule2");
        for (var entry : c.manifest().methods()) {
            if (entry.id().startsWith("r.K#<init>")) {
                var reasons = c.rejected(entry.id()).orElseThrow().reasons();
                assertEquals(1, reasons.size());
                assertEquals("NULLABLE_FIELD", reasons.get(0).code());
                assertEquals(Optional.of(3), reasons.get(0).line());
            }
        }
        for (var row : Map.of("callStaticW", "STATIC_ARRAY_WRITE", "callStaticR", "ALIAS_ARGS", "storeAlias", "ALIAS_STORE").entrySet()) {
            var checked = check(row.getKey());
            var reasons = checked.rejected("r.Use#" + row.getKey() + "(Lr/V1;Lr/H;Lr/H;)I").orElseThrow().reasons();
            assertEquals(1, reasons.size(), row.getKey());
            assertEquals(row.getValue(), reasons.get(0).code());
            assertEquals(Optional.of(1), reasons.get(0).line());
        }
    }

    @Test void o1DeadWriteThroughAValueVariantHasAManifest() throws Exception {
        Checked c = check("vwrite");
        for (var entry : c.manifest().methods()) {
            var m = c.accepted(entry.id()).orElseThrow(() -> new AssertionError(entry));
            assertEquals(List.of(), m.reads());
            assertEquals(List.of(), m.writes());
        }
    }

    @Test void o2AnInterfaceParameterAndAnOpenMovedRootKeepTheFollowingState() throws Exception {
        Checked c = check("iface");
        assertTrue(c.manifest().methods().stream().filter(m -> m instanceof Manifest.Rejected).map(m -> (Manifest.Rejected) m)
                .anyMatch(m -> m.reasons().stream().anyMatch(r -> r.code().equals("ALIAS_STORE") && r.line().equals(Optional.of(2)))));
        // openmove copies a value class (no TJ2); openmove2 moves into an owned slot (TJ2 outside the scope).
        var copied = check("openmove");
        assertEquals(List.of("UNSUPPORTED_TYPE:Lt/C;@1", "UNSUPPORTED_TYPE:Lt/D;@2"), T.reasons(copied, "t.Use#mv(Lt/H;)I"));
        for (String name : List.of("openmove2")) {
            var checked = check(name);
            assertTrue(checked.manifest().methods().stream().filter(m -> m instanceof Manifest.Rejected).map(m -> (Manifest.Rejected) m)
                    .anyMatch(m -> m.reasons().stream().anyMatch(r -> r.code().equals("AMBIGUOUS_PATH") && r.line().equals(Optional.of(4)))));
        }
    }

    @Test void f4OpenNodeResultsGiveStepsOnlyTheirReferenceVariantsAndCountTheirDeepestChain() throws Exception {
        for (String name : List.of("openvar", "openvarOk", "openvar2", "openvar2ok", "refvar2", "openvar3")) {
            var checked = check(name); // TB must never refuse the document or its independent accepted method.
            var rs = checked.rejected("r.Use#t()I").orElseThrow().reasons();
            assertEquals(List.of(1, 3), rs.stream().map(r -> r.line().orElseThrow()).toList(), name);
            assertTrue(rs.stream().allMatch(r -> r.code().equals("UNSUPPORTED_TYPE")), name);
            if (name.endsWith("Ok") || name.endsWith("ok")) accepted(checked, "r.Use#ok(I)I", List.of(), List.of());
        }
        Ir.Document doc = document("openvar2");
        var a = analysis(doc, 1);
        assertEquals(4, a.levels(new Ir.ClassType("r.S")));
        assertEquals(4, a.maxPathSteps());
    }

    @Test void o13TheAlternateLoopAndRecursionThroughANodeResultEnd() throws Exception {
        for (String name : List.of("loopalt", "recalt")) {
            var checked = check(name);
            accepted(checked, "r.Use#ok(I)I", List.of(), List.of());
            assertTrue(checked.manifest().methods().stream().anyMatch(m -> m instanceof Manifest.Rejected));
        }
    }

    // Inject states at the transfer boundary to exercise unusable operands and the defence against a planted checker.
    // Valid documents cannot reach TB, so its boundary tests must supply an overlong path or summary directly.
    private static MethodAnalysis analysis(Ir.Lifted m, List<Ir.ClassRecord> records, Map<String, Summary> summaries) throws Exception {
        return analysis(m, records, summaries, Map.of(m.id(), m));
    }

    private static MethodAnalysis analysis(Ir.Document doc, int index) throws Exception {
        Map<String, Ir.Lifted> callees = new java.util.TreeMap<>();
        for (var m : doc.methods()) if (m instanceof Ir.Lifted l) callees.put(l.id(), l);
        return analysis((Ir.Lifted) doc.methods().get(index), doc.classes(), Map.of(), callees);
    }

    private static MethodAnalysis analysis(Ir.Lifted m, List<Ir.ClassRecord> records, Map<String, Summary> summaries,
            Map<String, Ir.Lifted> callees) throws Exception {
        var types = Scan.typesOf(m);
        var classes = new TypeClasses(records);
        var ctor = MethodAnalysis.class.getDeclaredConstructor(Ir.Lifted.class, Map.class, Map.class, TypeClasses.class,
                Map.class, Map.class, MethodAnalysis.Budget.class, int.class, boolean.class);
        ctor.setAccessible(true);
        return ctor.newInstance(m, types, Scan.of(m, types, classes).allocations, classes, callees, summaries, new MethodAnalysis.Budget(1_000), 100, false);
    }

    private static Object invoke(MethodAnalysis a, String name, Class<?>[] types, Object... args) throws Throwable {
        var method = MethodAnalysis.class.getDeclaredMethod(name, types);
        method.setAccessible(true);
        try { return method.invoke(a, args); }
        catch (InvocationTargetException ex) { throw ex.getCause(); }
    }

    private static Ir.Lifted small() {
        return T.m("junction").p("b", Cls.BOX_T).p("v", Cls.PT_T).local("x", "[I").body(T.retVoid()).build();
    }

    private static Path root(int param) { return new Path(Root.param(param), List.of()); }

    @Test void tj1TypedAndUntypedFieldsAtUsableAndUnusableBindings() throws Throwable {
        var a = analysis(small(), Cls.ALL, Map.of());
        var field = new Ir.FieldPlace(new Ir.LocalPlace("b"), "p.Box", "w");
        var state = State.of(Map.of("b", Binding.ref(root(0))));
        Class<?>[] signature = {String.class, Ir.FieldPlace.class, Optional.class, StmtAddr.class, State.class};
        State out = (State) invoke(a, "loadField", signature, "x", field, LINE, AT, state);
        assertEquals(Set.of(root(0).plus(PathStep.field("w"))), out.get("x").paths());
        assertFalse(out.get("x").stale());
        assertTrue(((State) invoke(a, "loadField", signature, "x", field, LINE, AT, State.of(Map.of("b", Binding.ref(root(1)))))).bot());
        State joined = State.of(Map.of("b", Binding.ref(root(0)).join(Binding.ref(root(1)))));
        out = (State) invoke(a, "loadField", signature, "x", field, LINE, AT, joined);
        assertFalse(out.bot());
        assertTrue(out.get("x").stale());
        assertEquals(Set.of(root(0).plus(PathStep.field("w"))), out.get("x").paths());
        out = (State) invoke(a, "loadField", signature, "x", field, LINE, AT, State.of(Map.of("b", new Binding(false, Set.of(), true))));
        assertTrue(out.get("x").stale());
        // Both directions of TJ4(b): a scalar field store uses the same junction and scope as a read.
        var store = new Ir.Store(new Ir.FieldPlace(new Ir.LocalPlace("b"), "p.Box", "x"), T.n(1), LINE);
        Class<?>[] ss = {Ir.Store.class, Ir.FieldPlace.class, StmtAddr.class, State.class};
        assertFalse(((State) invoke(a, "storeField", ss, store, store.place(), AT, state)).bot());
        assertTrue(((State) invoke(a, "storeField", ss, store, store.place(), AT, State.of(Map.of("b", Binding.ref(root(1)))))).bot());
    }

    @Test void tj2ReadsTheMovedValuesPathAndLeavesOnlyUntypedRewritesOut() throws Throwable {
        var m = T.m("move").p("matrix", "[[I").p("owner", "[[[I").body(T.retVoid()).build();
        var a = analysis(m, List.of(), Map.of());
        // O9: S(F)[0] has type [I; its root has [[I. A planted move must be judged at the value's path.
        var key = new Ir.FieldKey("p.C", "M", Ir.Type.valueOf("[[I"));
        var value = new Path(Root.frozen(key), List.of(PathStep.index(T.n(0))));
        var q = root(0).plus(PathStep.index(T.n(0)));
        assertEquals(true, invoke(a, "moveTyped", new Class<?>[] {Path.class, Path.class}, value, q));
        assertEquals(false, invoke(a, "moveTyped", new Class<?>[] {Path.class, Path.class}, new Path(value.root(), List.of()), q));
        // Several classes below a node: a matching moved value still cannot rewrite an incompatible suffix.
        var d = document("openvar2");
        a = analysis(d, 1);
        assertFalse(a.typedSteps(Set.of(new Ir.ClassType("r.W2")), List.of(PathStep.field("g"))));
    }

    @Test void tj2LeavesOutUnusableRewritesAndEndsOnlyAnUntypedReferenceMoveInScope() throws Throwable {
        var a = analysis(small(), Cls.ALL, Map.of());
        // A move's row has already written q before this boundary. This test supplies that row's before/rewritten states.
        var q = root(0).plus(PathStep.field("w")); // [I
        var value = root(1); // Pt, a reference type different from [I
        var moved = value.root();
        var member = MethodAnalysis.class.getDeclaredField("movedValue");
        member.setAccessible(true);
        member.set(a, value);
        State before = State.of(Map.of("value", Binding.ref(value)));
        State rewritten = State.of(Map.of("value", Binding.ref(q)));
        Class<?>[] signature = {State.class, State.class, Path.class, Root.class};
        assertTrue(((State) invoke(a, "tj2", signature, rewritten, before, q, moved)).bot());
        // A typed move may carry a stale alias with an incompatible suffix: leave the suffix out and keep staleness.
        value = root(0).plus(PathStep.field("w"));
        member.set(a, value);
        var bad = q.plus(PathStep.field("notAnArrayField"));
        rewritten = State.of(Map.of("value", Binding.ref(q), "bad", Binding.ref(bad)));
        State out = (State) invoke(a, "tj2", signature, rewritten, before, q, value.root());
        assertFalse(out.bot());
        assertEquals(Set.of(q), out.get("value").paths());
        assertTrue(out.get("bad").stale());
        assertTrue(out.get("bad").paths().isEmpty());
    }

    @Test void tj3JudgesTypedAndUntypedArgumentsAndKeepsOnlyTypedEffects() throws Throwable {
        var a = analysis(small(), Cls.ALL, Map.of());
        Class<?>[] argument = {Ir.Type.class, Path.class};
        assertEquals(true, invoke(a, "argTyped", argument, new Ir.ClassType("p.Box"), root(0)));
        assertEquals(false, invoke(a, "argTyped", argument, new Ir.ClassType("p.Box"), root(1)));
        Class<?>[] effect = {List.class, int.class, Path.class, List.class};
        var params = List.of(new Ir.ClassType("p.Box"));
        assertEquals(true, invoke(a, "formedAt", effect, params, 0, root(0), List.of(new Shape.Field("w"), Shape.STAR)));
        assertEquals(false, invoke(a, "formedAt", effect, params, 0, root(0), List.of(new Shape.Field("missing"))));
        assertEquals(false, invoke(a, "formedAt", effect, params, 0, root(1), List.of()));
        Class<?>[] call = {List.class, Map.class};
        assertEquals(true, invoke(a, "callBot", call, params, Map.of(0, root(1))));
        assertEquals(false, invoke(a, "callBot", call, params, Map.of())); // An unusable argument is reported, never made bottom.
        assertEquals(false, invoke(a, "callBot", call, List.of(new Ir.ClassType("p.Interface")), Map.of(0, root(0))));
        var unknown = new Path(Root.alloc(123), List.of());
        assertEquals(true, invoke(a, "argTyped", argument, new Ir.ClassType("p.Box"), unknown));
        assertEquals(false, invoke(a, "callBot", call, params, Map.of(0, unknown)));
    }

    @Test void o17MaybeNullArgumentAtASafeCastJoinKeepsTheFollowingWrite() throws Exception {
        Checked c = check("asq");
        for (String name : List.of("f", "fw")) {
            String id = "r.Use#" + name + "(Lr/V1;)I";
            accepted(c, id, List.of(), List.of("p"));
            assertTrue(c.resolutions().get(id).statements().values().stream()
                    .flatMap(f -> f.use("v").stream()).anyMatch(b -> b instanceof Bound.Maybe));
        }
    }

    @Test void o17AnUntypedMaybeArgumentHasNoEffectAndOnlyARefCanEndTheCall() throws Throwable {
        Ir.Document doc = document("asq");
        Map<String, Ir.Lifted> callees = new java.util.TreeMap<>();
        for (var method : doc.methods()) if (method instanceof Ir.Lifted m) callees.put(m.id(), m);
        Ir.Lifted caller = callees.get("r.Use#fw(Lr/V1;)I");
        Ir.Call call = caller.code().stream().filter(c -> c instanceof Ir.AssignCall)
                .map(c -> ((Ir.AssignCall) c).call()).findFirst().orElseThrow();
        // A root-shaped effect would stale p if it were formed; TJ3(a) must omit it for this incompatible operand.
        var shape = new Shape(0, List.of());
        var a = analysis(caller, doc.classes(), Map.of(call.target(), new Summary(Set.of(shape), Set.of(shape))), callees);
        State st = State.of(Map.of("p", Binding.ref(root(0)), "v", Binding.ref(root(0)).join(Binding.NULL)));
        Class<?>[] signature = {Ir.Call.class, StmtAddr.class, State.class, Optional.class};
        assertEquals(st, invoke(a, "call", signature, call, AT, st, LINE));
        for (String name : List.of("reads", "writes")) {
            var field = MethodAnalysis.class.getDeclaredField(name);
            field.setAccessible(true);
            assertEquals(Set.of(), field.get(a));
        }
        assertTrue(((State) invoke(a, "call", signature, call, AT, st.with("v", Binding.ref(root(0))), LINE)).bot());
    }

    @Test void tj2FiltersHeldSlotsAndPreservesTheBindingOfAGroupWithoutLocals() throws Throwable {
        var a = analysis(small(), Cls.ALL, Map.of());
        var q = root(0).plus(PathStep.field("w"));
        var bad = q.plus(PathStep.field("notAnArrayField"));
        var member = MethodAnalysis.class.getDeclaredField("movedValue");
        member.setAccessible(true);
        member.set(a, q);
        State before = State.of(Map.of());
        State rewritten = before.read("good", Binding.ref(q)).with("good", Binding.NULL)
                .read("bad", Binding.ref(bad)).with("bad", Binding.NULL);
        State out = (State) invoke(a, "tj2", new Class<?>[] {State.class, State.class, Path.class, Root.class},
                rewritten, before, q, q.root());
        assertEquals(Set.of(q), out.paths());
        // The good slot still owns its group even without a local; the omitted slot must not be reread from its old group.
        out = out.read("again", Binding.ref(q).join(Binding.NULL));
        assertTrue(out.get("again").isRef());
        assertFalse(out.paths().contains(bad));
    }

    @Test void tbChecksHeldSlotsAndBindingsAfterTheirLastLocalLeaves() throws Exception {
        var m = T.m("heldBound").p("a", "[[I").body(T.retVoid()).build();
        var a = analysis(m, List.of(), Map.of());
        var atLimit = new Path(Root.alloc(900), List.of(PathStep.index(T.n(0)), PathStep.index(T.n(1))));
        var over = atLimit.plus(PathStep.index(T.n(2)));
        State held = State.of(Map.of()).read("x", Binding.ref(atLimit)).with("x", Binding.NULL);
        assertDoesNotThrow(() -> invoke(a, "checkPathLimit", new Class<?>[] {State.class}, held));
        State longSlot = State.of(Map.of()).read("x", Binding.ref(over)).with("x", Binding.NULL)
                .transform(b -> Binding.NULL, p -> p);
        assertThrows(MethodAnalysis.LimitException.class, () -> invoke(a, "checkPathLimit", new Class<?>[] {State.class}, longSlot));
        State longBinding = held.transform(b -> Binding.ref(over), p -> p);
        assertThrows(MethodAnalysis.LimitException.class, () -> invoke(a, "checkPathLimit", new Class<?>[] {State.class}, longBinding));
    }

    @Test void tbAcceptsLAndRefusesLPlusOneForPathsAndBothSummarySetsWithoutReadingRoots() throws Exception {
        var m = T.m("bound").p("a", "[[I").body(T.retVoid()).build();
        var a = analysis(m, List.of(), Map.of());
        var atLimit = new Path(Root.alloc(900), List.of(PathStep.index(T.n(0)), PathStep.index(T.n(1))));
        var over = atLimit.plus(PathStep.field("x"));
        assertDoesNotThrow(() -> invoke(a, "checkPathLimit", new Class<?>[] {State.class}, State.of(Map.of("x", Binding.ref(atLimit)))));
        var e = assertThrows(MethodAnalysis.LimitException.class, () -> invoke(a, "checkPathLimit", new Class<?>[] {State.class}, State.of(Map.of("x", Binding.ref(over)))));
        assertTrue(e.getMessage().contains(m.id()) && e.getMessage().contains("path") && e.getMessage().contains("limit") && e.getMessage().contains("L = 2"));
        var arrayOver = atLimit.plus(PathStep.index(T.n(2)));
        var arrayError = assertThrows(MethodAnalysis.LimitException.class, () -> invoke(a, "checkPathLimit", new Class<?>[] {State.class}, State.of(Map.of("x", Binding.ref(arrayOver)))));
        assertTrue(arrayError.getMessage().contains("array path"));
        assertNull(a.classesOf(atLimit)); // Unknown allocation is every class, never a type lookup failure.
        assertNull(a.classesOf(new Path(Root.param(900), List.of())));
        var two = new Shape(0, List.of(Shape.STAR, Shape.STAR));
        var three = new Shape(0, List.of(Shape.STAR, Shape.STAR, Shape.STAR));
        for (boolean write : List.of(false, true)) {
            var bounded = analysis(m, List.of(), Map.of(m.id(), new Summary(write ? Set.of() : Set.of(two), write ? Set.of(two) : Set.of())));
            assertDoesNotThrow(() -> invoke(bounded, "checkPathLimit", new Class<?>[] {State.class}, State.of(Map.of())));
            var unbounded = analysis(m, List.of(), Map.of(m.id(), new Summary(write ? Set.of() : Set.of(three), write ? Set.of(three) : Set.of())));
            var failure = assertThrows(MethodAnalysis.LimitException.class, () -> invoke(unbounded, "checkPathLimit", new Class<?>[] {State.class}, State.of(Map.of())));
            assertTrue(failure.getMessage().contains("shape") && failure.getMessage().contains("limit"));
        }
    }

    @Test void theClassFlowPassKeepsItsFiniteMarkersAcrossAnOpenFieldCycle() {
        var m = T.m("openCycle").p("n", "Lp/Node;").local("y", "Lp/Node;").body(T.set("y", T.v("n")),
                new Ir.Loop(0, List.of(new Ir.CheckNonNull(new Ir.LocalPlace("y"), LINE),
                        T.set("y", new Ir.Load(new Ir.FieldPlace(new Ir.LocalPlace("y"), "p.Node", "next"))), new Ir.Continue(0))),
                T.retVoid()).build();
        var types = Scan.typesOf(m);
        var classes = new TypeClasses(List.of(Cls.NODE));
        assertEquals(Set.of(), MethodAnalysis.classFlowReasons(m, types, classes, Map.of(m.id(), m), new MethodAnalysis.Budget(100), 100));
    }

    @Test void o7LCountsOutlineNewsAndCallsAndOpenCyclesHaveFiniteLevels() throws Exception {
        for (String name : List.of("outnew", "outcall")) {
            var doc = document(name);
            var m = (Ir.Lifted) doc.methods().get(1);
            var a = analysis(doc, 1);
            assertEquals(4, a.maxPathSteps());
            assertDoesNotThrow(() -> OwnChecker.check(doc));
        }
        var outlined = T.m("outlineNew").local("v", Cls.PT_T).body(T.outlined(0), T.retVoid())
                .outline(0, T.set("v", new Ir.New("p.Cell"))).build();
        assertEquals(3, analysis(outlined, Cls.ALL, Map.of()).maxPathSteps());
        var a = analysis(small(), Cls.ALL, Map.of());
        assertEquals(0, a.levels(new Ir.ClassType("p.Node")));
        assertEquals(0, a.levels(new Ir.ClassType("p.DoesNotExist")));
        assertEquals(3, a.levels(Ir.Type.valueOf("[[[I")));
    }
}
