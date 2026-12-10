package achates.cli;

import achates.conformance.Verdict;
import achates.diff.DiffInputs;
import achates.diff.Pins;
import achates.diff.Sides;
import achates.diff.Unit;
import achates.jvmrun.MethodId;
import achates.jvmrun.RunShape;
import achates.value.Datum;
import achates.value.ValueCodec;
import achates.value.ValueFormatException;
import achates.value.ValueType;
import achates.verify.Profile;
import java.io.IOException;
import java.nio.charset.CharacterCodingException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;

/**
 * The model and the JVM on the inputs of one method, and every row on which they disagree ({@code achates counterexample}; M8-T6). It is the comparison of
 * {@link achates.diff.Diff} without its memo, its cap on the rows it keeps and its profiles: the inputs are the first {@code count} of the pinned inputs,
 * the edge values and then the seeded random rows ({@link DiffInputs}, the same lines the differential would draw), or the lines of a file. A row is a
 * disagreement under the same verdict ({@link Verdict}) and the same monitor rule as the differential's: a timeout, a crash and a row the model did not run
 * are disagreements, never passes.
 */
final class Counterexample {
    private Counterexample() {}

    /** The edge values and pins that come before the random rows: the cap of {@code quick} and {@code deep} (PLAN §10.2). */
    static final int EDGE_CAP = 60;

    /** The inputs a run takes when {@code --count} is not given. */
    static final int DEFAULT_COUNT = 200;

    /** A method as the differential runs it: the parsed id, how its receiver and parameters are shaped, and the parameters it writes. */
    record Plan(String methodId, MethodId id, Unit.Shape shape, RunShape run, List<Integer> writes, List<ValueType> post) {
        static Plan of(Unit unit, String methodId) {
            Unit.Shape shape = unit.shape(methodId).orElse(null);
            RunShape run = shape == null ? RunShape.STATIC : shape.run();
            MethodId id;
            try {
                id = MethodId.parse(methodId, run);
            } catch (ValueFormatException | IllegalArgumentException e) {
                throw new IllegalArgumentException("not a method of the value format: " + e.getMessage(), e);
            }
            if (shape == null && id.params().stream().anyMatch(t -> t instanceof ValueType.Array)) {
                throw new IllegalArgumentException("the unit does not say which parameters the method writes, and the post-state of an array parameter cannot be left out"
                        + " (docs/value-format.md section 6)");
            }
            List<Integer> writes = shape == null ? List.of() : shape.writes();
            return new Plan(methodId, id, shape, run, writes, id.postTypes(writes));
        }
    }

    /** One row where the sides differ: its number from 1, why, the input line and the two outcome lines. */
    record Row(int row, Verdict verdict, String input, String jvm, String model) {}

    /**
     * @param inputs the rows that ran
     * @param disagreements every row that is not a pass, in row order
     * @param crashes rows on which the model's process died
     * @param stderr the end of what the model's process wrote, when it crashed; else empty
     */
    record Result(int inputs, List<Row> disagreements, int crashes, String stderr) {}

    /**
     * The input lines of a generated run: {@code count} lines at most, the pinned inputs of {@code pins} first, then the edge values, then random rows drawn
     * from {@code seed}. The parameters' bounds, array options and objects are the unit's, as in the differential.
     */
    static List<String> generate(Unit unit, Plan plan, String classpathHash, int count, long seed, Path pins, Sides sides) throws Exception {
        Profile profile = new Profile("counterexample", EDGE_CAP, false, 0, count, true);
        Map<Integer, List<Datum>> objects = new LinkedHashMap<>();
        for (int k = 0; k < plan.id().params().size(); k++) {
            if (plan.id().params().get(k) instanceof ValueType.Obj object) {
                var candidates = new LinkedHashSet<Datum>();
                for (int s = 0; s < profile.maxCuratedPerTarget() + profile.randomPerMethod(); s++) {
                    sides.objectInput(unit.classpath(), classpathHash, plan.run(), object, s).ifPresent(candidates::add);
                }
                if (plan.shape() != null && plan.shape().arrays().nullable().contains(k)) {
                    candidates.add(Datum.NULL);
                }
                objects.put(k, List.copyOf(candidates));
            }
        }
        List<String> lines = DiffInputs.lines(plan.methodId(), plan.id().params(), profile, seed, Pins.load(pins, plan.methodId(), plan.id().params(), plan.run().classes()),
                unit.ranges(plan.methodId()), plan.shape() == null ? DiffInputs.ArrayOptions.NONE : plan.shape().arrays(), objects, plan.run().nullable(), plan.run().unsigned());
        return lines.size() > count ? lines.subList(0, count) : lines;
    }

    /**
     * The lines of {@code file} in the value format, as canonical input lines (docs/value-format.md section 9): the file of {@code achates run}. A missing final
     * newline is tolerated; a blank line is a line, and not a valid one.
     */
    static List<String> read(Path file, Plan plan) throws IOException {
        String text;
        try {
            text = StandardCharsets.UTF_8.newDecoder().decode(java.nio.ByteBuffer.wrap(Files.readAllBytes(file))).toString();
        } catch (CharacterCodingException e) {
            throw new IllegalArgumentException(file + " is not UTF-8");
        }
        if (text.isEmpty()) {
            return List.of();
        }
        List<String> lines = Arrays.asList((text.endsWith("\n") ? text.substring(0, text.length() - 1) : text).split("\n", -1));
        List<String> canonical = new ArrayList<>(lines.size());
        for (int n = 0; n < lines.size(); n++) {
            try {
                canonical.add(ValueCodec.encodeInput(ValueCodec.decodeInput(lines.get(n), plan.id().params(), plan.run().classes())));
            } catch (ValueFormatException e) {
                throw new IllegalArgumentException(file + ": " + e.atLine(n + 1).getMessage(), e);
            }
        }
        return canonical;
    }

    /** Runs {@code inputs} on the JVM and on {@code model} and returns every row that is not a pass. */
    static Result compare(Unit unit, Plan plan, Unit.Prepared model, String classpathHash, List<String> inputs, long timeoutMs, long startupMs, Sides sides) throws Exception {
        if (inputs.isEmpty()) {
            return new Result(0, List.of(), 0, "");
        }
        Sides.Answers jvm = sides.jvm(unit.classpath(), classpathHash, plan.methodId(), plan.writes(), inputs, timeoutMs, plan.run());
        Sides.Answers mod = sides.model(model.exe(), plan.methodId(), inputs, timeoutMs, startupMs);
        if (jvm.lines().size() != inputs.size() || mod.lines().size() != inputs.size()) {
            throw new IllegalStateException("a side answered " + jvm.lines().size() + " / " + mod.lines().size() + " lines for " + inputs.size() + " inputs");
        }
        List<Row> rows = new ArrayList<>();
        for (int k = 0; k < inputs.size(); k++) {
            String j = jvm.lines().get(k);
            String m = mod.lines().get(k);
            Verdict v = Verdict.of(j, m, plan.id().ret(), plan.post(), plan.run().classes());
            String violation = jvm.violations().get(k);
            if (v.isPass() && violation.isEmpty()) {
                continue;
            }
            rows.add(new Row(k + 1, v.isPass() ? Verdict.HEAP_VIOLATION : v, inputs.get(k), violation.isEmpty() ? j : j + "  [heap-shape: " + violation + "]", m));
        }
        return new Result(inputs.size(), rows, mod.crashes(), mod.crashes() > 0 ? mod.stderr().strip() : "");
    }
}
