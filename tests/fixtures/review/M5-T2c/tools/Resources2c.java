import java.lang.reflect.Method;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/**
 * The M5-T2c reviewer's tool for F5 (round 3) and N10, brought to round 4's closed form (docs/reviews/M5-T2c.md, "Reviewer step
 * before round 4"). Not product code: it writes listings, assembles them with the test assembler of the install
 * ({@code achates.fixture.Assembler}, docs/fixture-format.md section 7), and runs each class in a fresh loader, which HotSpot verifies
 * (classes of a user loader are verified by default), so the class is one that HotSpot accepts.
 * <pre>
 *   java Resources2c &lt;dir&gt;         writes &lt;dir&gt;/&lt;Name&gt;.asm for each listing below, assembles it into &lt;dir&gt;/&lt;Name&gt;/, and calls
 *                                   copyAfter(src = {7}, dst = {0}, 3): prints "ran: review.&lt;Name&gt; dst[0] = &lt;n&gt; (&lt;bytes&gt; bytes)"
 *   java Resources2c --l38 &lt;dir&gt;   the probes of note N12 (not run by run.sh): the same shapes with a getstatic, assembled only
 *   java Resources2c --asm &lt;listing&gt; &lt;dir&gt; ...   assembles each listing into its directory (round 4: run.sh section 12, tools/rows)
 * </pre>
 * Every method is {@code synchronized} (step 1 of ir-spec section 7: MONITOR, with no `at`). All but JsrPlain end with a
 * {@code System.arraycopy} of their two {@code int[]} parameters ({@code dst[0]} becomes 7). Steps 1 and 2 refuse each method, so by
 * L12 and E2 3 (round 4's two paragraphs) it is not analysed, the call does not link, and 7.1 adds
 * {@code UNKNOWN_EXTERNAL:java.lang.System#arraycopy(…)} at the call. What the listings add is what an analysis would cost:
 * <ul>
 * <li>DeepDefaults, DeepDefaults3000: {@value #LEVELS} and {@value #LEVELS_FLIP} {@code lookupswitch}es with no key, each one's default
 *   the next one (65,025 bytes of code at 5,400; the code may hold 65,535). ASM 9.10.1's {@code Analyzer.findSubroutine} visits a
 *   switch's default by a recursive call, so an analysis needs a Java stack that grows with the chain. Round 3: the lookup of
 *   {@code 85556a9a} overflowed at 5,400 under the set's JVM, and at 3,000 in 2 of 4 runs with no JVM option.
 * <li>WideLocals: a store to local 65,534 (max_locals 65,535) and {@value #NOPS} {@code nop}s; ASM keeps a frame of max_locals +
 *   max_stack values for each instruction it reaches, so an analysis needs a heap that grows with the two.
 * <li>JsrCopy, JsrPlain (N10): {@value #JSR_SITES} {@code jsr}s to one subroutine ({@code astore_3}, {@code iinc}, {@code ret}), then
 *   the arraycopy (JsrCopy) or nothing (JsrPlain). ASM's subroutine work is superlinear in the sites (round 3: plain ASM with
 *   {@code BasicVerifier} 110 s at 8,000; {@code achates extract} with the lookup over 300 s; an analysis of 2,000 sites 18.4 CPU s). They are assembled, not run here: HotSpot
 *   verifies and runs both, but its verifier of version 49 takes about 4 CPU s on each (the reviewer step; round 3 said "at once").
 *   JsrOne is the same with one site and the arraycopy, run in HotSpot: the shape of the three, and the reference for a run's cost.
 * </ul>
 */
public class Resources2c {
    static final int LEVELS = 5400;
    static final int LEVELS_FLIP = 3000;
    static final int NOPS = 600;
    /** C2-T1zc (decision "C2-T1zb"): 2,000 sites, about the most instructions of a real method; round 3 used 8,000. */
    static final int JSR_SITES = 2000;
    static final List<String> COPY = List.of("  aload_0", "  iconst_0", "  aload_1", "  iconst_0", "  iconst_1",
            "  invokestatic java/lang/System arraycopy (Ljava/lang/Object;ILjava/lang/Object;II)V");

    public static void main(String[] args) throws Exception {
        if (args[0].equals("--l38")) {
            l38(Path.of(args[1]));
            return;
        }
        if (args[0].equals("--asm")) { // round 4, run.sh section 12: assemble each listing into its directory (tools/rows/*.asm)
            for (int i = 1; i + 1 < args.length; i += 2) {
                var problems = achates.fixture.Assembler.assemble(Path.of(args[i]), Path.of(args[i + 1]));
                if (!problems.isEmpty()) {
                    System.out.println("FAIL assembler: " + args[i] + ": " + problems);
                    System.exit(1);
                }
            }
            return;
        }
        Path dir = Path.of(args[0]);
        Files.createDirectories(dir);
        int bad = 0;
        bad += build(dir, "DeepDefaults", deep("DeepDefaults", LEVELS, COPY), 7);
        bad += build(dir, "DeepDefaults3000", deep("DeepDefaults3000", LEVELS_FLIP, COPY), 7);
        bad += build(dir, "WideLocals", wide(), 7);
        bad += build(dir, "JsrOne", jsr("JsrOne", 1, COPY), 7);
        bad += build(dir, "JsrCopy", jsr("JsrCopy", JSR_SITES, COPY), -1);
        bad += build(dir, "JsrPlain", jsr("JsrPlain", JSR_SITES, List.of()), -1);
        System.exit(bad == 0 ? 0 : 1);
    }

    /**
     * Note N12: L38's flow ({@code STATIC_ARRAY_WRITE}) is a second analysis of a method's code, run at step 1 for every method with a
     * {@code getstatic}, refused or not. StaticJsr&lt;n&gt;: JsrPlain's shape with n sites and a {@code getstatic} of an {@code int[]}
     * field; StaticDeep: DeepDefaults with the {@code getstatic} for the arraycopy; StaticBad: {@code good} stores into the static
     * array, {@code bad} does the same and then pops an empty stack (a class that HotSpot rejects; L12: refused whether or not its class
     * verifies). Assembled only; the note gives the commands and what they print.
     */
    static void l38(Path dir) throws Exception {
        Files.createDirectories(dir);
        List<String> stat = List.of("  getstatic review/%s A [I", "  pop");
        for (int n : new int[] {1, 1000, 2000}) {
            String name = "StaticJsr" + n;
            build(dir, name, field(jsr(name, n, fill(stat, name))), -1);
        }
        build(dir, "StaticDeep", field(deep("StaticDeep", LEVELS, fill(stat, "StaticDeep"))), -1);
        List<String> store = List.of("  getstatic review/StaticBad A [I", "  iconst_0", "  iconst_1", "  iastore");
        List<String> l = new ArrayList<>(List.of(".class review/StaticBad 49", ".field public static A [I", ".method public static synchronized good ()V"));
        l.addAll(store);
        l.addAll(List.of("  return", ".end", ".method public static synchronized bad ()V"));
        l.addAll(store);
        l.addAll(List.of("  pop", "  return", ".end"));
        build(dir, "StaticBad", l, -1);
    }

    static List<String> fill(List<String> lines, String name) {
        return lines.stream().map(s -> s.formatted(name)).toList();
    }

    static List<String> field(List<String> l) {
        l.add(1, ".field public static A [I");
        return l;
    }

    static List<String> head(String name) {
        return new ArrayList<>(List.of(".class review/" + name + " 49", ".method public static synchronized copyAfter ([I[II)V"));
    }

    static List<String> deep(String name, int levels, List<String> tail) {
        List<String> l = head(name);
        for (int k = 0; k < levels; k++) {
            l.add("  iload_2");
            l.add("  lookupswitch default:D" + k);
            l.add("D" + k + ":");
        }
        l.addAll(tail);
        l.addAll(List.of("  return", ".end"));
        return l;
    }

    static List<String> wide() {
        List<String> l = head("WideLocals");
        l.addAll(List.of("  iconst_0", "  istore 65534"));
        for (int k = 0; k < NOPS; k++) {
            l.add("  nop");
        }
        l.addAll(COPY);
        l.addAll(List.of("  return", ".end"));
        return l;
    }

    /** {@code sites} jsr to one subroutine, then {@code tail}; the subroutine after the return, as in round 3's N10. */
    static List<String> jsr(String name, int sites, List<String> tail) {
        List<String> l = head(name);
        for (int k = 0; k < sites; k++) {
            l.add("  jsr S");
        }
        l.addAll(tail);
        l.addAll(List.of("  return", "S:", "  astore_3", "  iinc 2 1", "  ret 3", ".end"));
        return l;
    }

    /** Writes, assembles and (for {@code want >= 0}) runs copyAfter in HotSpot, which must leave {@code dst[0] == want}. */
    static int build(Path dir, String name, List<String> lines, int want) throws Exception {
        Path listing = dir.resolve(name + ".asm");
        Files.write(listing, lines, StandardCharsets.UTF_8);
        Path out = dir.resolve(name);
        Files.createDirectories(out);
        var problems = achates.fixture.Assembler.assemble(listing, out);
        if (!problems.isEmpty()) {
            System.out.println("FAIL assembler: " + name + ".asm: " + problems);
            return 1;
        }
        long size = Files.size(out.resolve("review/" + name + ".class"));
        if (want < 0) {
            System.out.println("assembled: review." + name + " (" + size + " bytes; not run)");
            return 0;
        }
        try (URLClassLoader loader = new URLClassLoader(new URL[] {out.toUri().toURL()}, null)) {
            Class<?> c = Class.forName("review." + name, true, loader);
            Method m = c.getMethod("copyAfter", int[].class, int[].class, int.class);
            int[] src = {7};
            int[] dst = {0};
            m.invoke(null, src, dst, 3);
            System.out.println("ran: review." + name + " dst[0] = " + dst[0] + " (" + size + " bytes)");
            return dst[0] == want ? 0 : 1;
        } catch (ReflectiveOperationException | LinkageError e) {
            System.out.println("FAIL HotSpot does not run review." + name + ": " + e + " " + Arrays.toString(e.getStackTrace()).substring(0, 200));
            return 1;
        }
    }
}
