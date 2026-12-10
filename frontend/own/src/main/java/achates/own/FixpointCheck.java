package achates.own;

import achates.ir.Ir;
import achates.own.fixpoint.ShapeLayout;
import java.math.BigInteger;
import java.util.List;
import java.util.SortedMap;
import java.util.TreeMap;

/** The measured bound of one mutual command, never a bound on the whole document. */
public final class FixpointCheck {
    private FixpointCheck() {}

    public static final long J_MAX = 16_384;
    public static final long N_MAX = 16_384;
    public static final long Q_MAX = 8_388_608;
    public static final long P_MAX = 1_048_576;
    public static final long A_MAX = 131_072;

    /** Steps and references count the body; nodes also include the signature and binding patterns. */
    public record Function(String method, String name, long steps, long binds, long nodes, long references,
                           long parameters, long resultWidth) {
        public Function {
            if (steps < 0 || binds < 0 || nodes < 0 || references < 0 || binds > steps || parameters < 0 || resultWidth < 1) {
                throw new IllegalArgumentException("negative or inconsistent fixpoint count");
            }
        }
    }

    public record Block(List<Function> functions) {
        public Block { functions = List.copyOf(functions); }

        public String first() { return functions.getFirst().name(); }
        public long n() { return functions.size(); }
        public BigInteger references() { return sum(f -> bi(f.references())); }
        public BigInteger j() { return references().multiply(bi(n())); }
        public BigInteger nodes() { return sum(f -> bi(f.nodes())); }
        public BigInteger q() { return sum(f -> bi(f.steps()).pow(2)); }
        public BigInteger p() { return sum(f -> bi(f.binds()).multiply(bi(f.nodes()))); }
        public BigInteger a() { return sum(f -> bi(f.parameters()).multiply(bi(Math.max(f.parameters(), f.resultWidth())))); }
        public boolean within() { return FixpointCheck.within(j(), nodes(), q(), p(), a()); }

        private BigInteger sum(java.util.function.Function<Function, BigInteger> term) {
            return functions.stream().map(term).reduce(BigInteger.ZERO, BigInteger::add);
        }
    }

    /** Exact comparison on the common denominator Q_MAX. */
    public static boolean within(BigInteger j, BigInteger nodes, BigInteger q, BigInteger p, BigInteger a) {
        if (j.signum() < 0 || nodes.signum() < 0 || q.signum() < 0 || p.signum() < 0 || a.signum() < 0) return false;
        BigInteger left = j.multiply(bi(Q_MAX / J_MAX))
                .add(nodes.multiply(bi(Q_MAX / N_MAX)))
                .add(q)
                .add(p.multiply(bi(Q_MAX / P_MAX)))
                .add(a.multiply(bi(Q_MAX / A_MAX)));
        return left.compareTo(bi(Q_MAX)) <= 0;
    }

    static SortedMap<String, Block> counts(Ir.Document doc, Checked checked, java.util.Map<String, Scan> scans) throws OwnException {
        var candidates = new java.util.HashSet<String>();
        var callable = checked.callable().keySet();
        for (List<String> component : CallGraph.components(callable, scans)) {
            if (component.size() > 1 || scans.get(component.getFirst()).callees().contains(component.getFirst())) {
                candidates.addAll(component);
            }
        }
        for (Ir.Method m : doc.methods()) {
            if (m instanceof Ir.Lifted l && callable.contains(l.id()) && hasLoop(l)) candidates.add(l.id());
        }
        SortedMap<String, Block> result = new TreeMap<>();
        if (candidates.isEmpty()) return result;
        for (Block block : ShapeLayout.count(doc, checked, candidates)) {
            if (result.put(block.first(), block) != null) {
                throw OwnException.internal("internal: repeated fixpoint block " + block.first(), new IllegalStateException());
            }
        }
        return result;
    }

    /** Without a loop or method call cycle, outlines (V-OUT-1's forest) and joins cannot make a cycle. */
    private static boolean hasLoop(Ir.Lifted method) {
        var work = new java.util.ArrayDeque<List<Ir.Code>>();
        work.add(method.code());
        method.outlines().forEach(o -> work.add(o.body()));
        while (!work.isEmpty()) {
            for (Ir.Code code : work.remove()) {
                switch (code) {
                    case Ir.Loop ignored -> { return true; }
                    case Ir.Block b -> work.add(b.body());
                    case Ir.If i -> { work.add(i.then()); work.add(i.els()); }
                    case Ir.Switch s -> { work.add(s.dflt()); s.cases().forEach(c -> work.add(c.body())); }
                    default -> { }
                }
            }
        }
        return false;
    }

    private static BigInteger bi(long n) { return BigInteger.valueOf(n); }

    /** Counts for D2's dormant fuel option; its commands have no partial_fixpoint obligation. */
    public static SortedMap<String, Block> fuelCounts(Ir.Document doc, Checked checked) throws OwnException {
        SortedMap<String, Block> result = new TreeMap<>();
        for (Block block : ShapeLayout.countFuel(doc, checked)) result.put(block.first(), block);
        return result;
    }
}
