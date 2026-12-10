package achates.own;

import achates.ir.Ir;

import java.util.Collections;
import java.util.Set;
import java.util.SortedSet;
import java.util.TreeSet;

/** The growing Σ = (R, W) of docs/ownership.md 5.1; indices are always [*]. */
record Summary(SortedSet<Shape> reads, SortedSet<Shape> writes, Set<Ir.FieldKey> staticReads) {
    static final Summary EMPTY = new Summary(Set.of(), Set.of());

    Summary(Set<Shape> reads, Set<Shape> writes) {
        this(reads, writes, Set.of());
    }

    Summary(Set<Shape> reads, Set<Shape> writes, Set<Ir.FieldKey> staticReads) {
        this(new TreeSet<>(reads), new TreeSet<>(writes), Set.copyOf(staticReads));
    }

    Summary {
        reads = Collections.unmodifiableSortedSet(new TreeSet<>(reads));
        writes = Collections.unmodifiableSortedSet(new TreeSet<>(writes));
        staticReads = Set.copyOf(staticReads);
    }

    Summary union(MethodAnalysis.Judgement j) {
        Set<Shape> r = new TreeSet<>(reads);
        Set<Shape> w = new TreeSet<>(writes);
        r.addAll(j.readShapes());
        w.addAll(j.writeShapes());
        return new Summary(r, w, staticReads);
    }

    boolean writes(int param) {
        return writes.stream().anyMatch(s -> s.param() == param);
    }
}
