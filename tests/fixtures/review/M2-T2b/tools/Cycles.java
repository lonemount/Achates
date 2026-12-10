import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.AbstractInsnNode;

/**
 * The class of L21's first bullet (decision "C1-S2-f4", C1-S2-f4 reviewer step): a cycle of trivial blocks that, after
 * threading, the arms from outside it reach at two or more of its blocks, the blocks reached starting at labels that only nops
 * separate. Read from the class file with its nops, by the set's own cut (Relift2's: steps 1 and 2, L14 and L15 as the M2-T1a
 * review wrote them, with L21) and 13.1's threading written here again; never from the product's answer.
 * <ul>
 * <li>A block is trivial when it has no statement and its terminator is {@code goto} (13.1). The arms of a live block go to the
 *     end of their chains (13.1: the first block that is not trivial, or the first one reached twice); live is reached from block 0
 *     on the threaded arms.</li>
 * <li>A cycle of trivial blocks: the blocks a trivial block's chain passes before it comes back to that block. Its entries are
 *     the blocks of the cycle that a threaded arm of a live block outside the cycle reaches (block 0 too, when it is in the cycle:
 *     the method enters there).</li>
 * <li>A member: a cycle with two or more entries, and every instruction from the first instruction of the lowest entry up to
 *     the first instruction of the highest is a {@code nop}. So the labels of the entries fall on one instruction when the nops
 *     go (the text's "labels that only nops separate"; the first instruction of the lower block is counted, so a block that
 *     starts with a {@code goto} is not separated from the next by nops alone).</li>
 * <li>Refused both ways: a cycle with two or more entries that is no member.</li>
 * </ul>
 * {@code CYCLES_PLANT=widen} in the environment drops the nop condition (every cycle with two entries a member), and
 * {@code CYCLES_PLANT=between} counts only the instructions strictly between the entries' first instructions (the literal
 * reading of the text's "only nops lie between the first instructions", the C1-S2-f4 review's F3): plants of the set's own reading. An environment variable, since the lifter refuses a {@code -D} it does not know on the JVM it runs in (L12).
 */
public final class Cycles {
    static final String PLANT = System.getenv().getOrDefault("CYCLES_PLANT", "");

    /** What the reading gives for one method. {@code formed} is false when steps 1 and 2 or L15's entries refuse it (no block form). */
    record Reading(boolean formed, String why, int members, int bothWays, int cycles, String detail) {
        boolean member() { return members > 0; }
        String describe() {
            if (!formed) return "no block form (" + why + ")";
            return (members > 0 ? "member" : bothWays > 0 ? "refused both ways" : "none") + " (" + cycles + " cycle(s) of trivial blocks; " + detail + ")";
        }
    }

    public static String member(Map<String, byte[]> classes, String id) { return read(classes, id).describe(); }

    /** The offsets of the instructions that no path reaches (L14, section 7 step 2), by Relift2's successors. */
    static Set<Integer> dead(Map<String, byte[]> classes, String id) {
        Relift2 r = new Relift2(classes, id, "assembler");
        prepare(r);
        Set<AbstractInsnNode> seen = new HashSet<>();
        ArrayDeque<AbstractInsnNode> work = new ArrayDeque<>();
        Set<Integer> out = new TreeSet<>();
        if (r.insns.length == 0) return out;
        work.push(r.insns[0]);
        while (!work.isEmpty()) {
            AbstractInsnNode n = work.pop();
            if (n == null || !seen.add(n)) continue;
            for (AbstractInsnNode s : r.successors(n)) work.push(s);
        }
        for (AbstractInsnNode n : r.insns) if (!seen.contains(n)) out.add(r.at.get(n));
        return out;
    }

    /** Whether the instruction at {@code at} is a nop that no path reaches. */
    static boolean deadNop(Map<String, byte[]> classes, String id, int at) {
        Relift2 r = new Relift2(classes, id, "assembler");
        prepare(r);
        for (AbstractInsnNode n : r.insns) if (r.at.get(n) == at) return n.getOpcode() == Opcodes.NOP && dead(classes, id).contains(at);
        return false;
    }

    static void prepare(Relift2 r) {
        r.at = r.offsets();
        r.lines = r.lineTable();
        List<AbstractInsnNode> list = new ArrayList<>();
        for (AbstractInsnNode n = r.mn.instructions.getFirst(); n != null; n = n.getNext()) if (n.getOpcode() >= 0) { r.index.put(n, list.size()); list.add(n); }
        r.insns = list.toArray(new AbstractInsnNode[0]);
    }

    static Reading read(Map<String, byte[]> classes, String id) {
        Relift2 r = new Relift2(classes, id, "assembler");
        try {
            prepare(r);
            r.scan();
            if (!r.reasons.isEmpty()) return new Reading(false, "step 1: " + r.reasons, 0, 0, 0, "");
            r.unreachable();
            if (!r.reasons.isEmpty()) return new Reading(false, "step 2: " + r.reasons, 0, 0, 0, "");
            r.translate();
        } catch (Relift2.BadEntry e) {
            return new Reading(false, "L15: " + e.reasons, 0, 0, 0, "");
        } catch (Throwable t) {
            return new Reading(false, "outside Relift2's reading: " + t, 0, 0, 0, "");
        }
        List<Relift2.Block> bs = r.blocks;
        int n = bs.size();
        int[] to = new int[n];
        for (int b = 0; b < n; b++) to[b] = end(bs, b);
        // live: from block 0 on the threaded arms
        boolean[] live = new boolean[n];
        ArrayDeque<Integer> work = new ArrayDeque<>(List.of(0));
        while (!work.isEmpty()) {
            int x = work.pop();
            if (live[x]) continue;
            live[x] = true;
            for (int t : targets(bs.get(x))) work.push(to[t]);
        }
        // the cycles of trivial blocks
        List<Set<Integer>> cycles = new ArrayList<>();
        Set<Integer> inCycle = new HashSet<>();
        for (int b = 0; b < n; b++) {
            if (!trivial(bs.get(b)) || inCycle.contains(b)) continue;
            Set<Integer> path = new LinkedHashSet<>();
            int x = b;
            while (trivial(bs.get(x)) && path.add(x)) x = ((Relift2.Goto) bs.get(x).term).target();
            if (x == b && path.size() > 0 && trivial(bs.get(x))) { cycles.add(path); inCycle.addAll(path); }
        }
        int members = 0, bothWays = 0;
        StringBuilder detail = new StringBuilder();
        for (Set<Integer> c : cycles) {
            Set<Integer> entries = new TreeSet<>();
            if (c.contains(0)) entries.add(0);
            for (int b = 0; b < n; b++) {
                if (!live[b] || c.contains(b)) continue;
                for (int t : targets(bs.get(b))) if (c.contains(to[t])) entries.add(to[t]);
            }
            if (!live[c.iterator().next()]) continue;   // a cycle no arm reaches is dropped (13.1)
            boolean apart = entries.size() >= 2 && (PLANT.equals("widen") || nopsApart(r, bs, entries));
            if (entries.size() >= 2) { if (apart) members++; else bothWays++; }
            List<Integer> offs = new ArrayList<>();
            for (int e : entries) offs.add(bs.get(e).offset);
            List<Integer> blockOffs = new ArrayList<>();
            for (int b : c) blockOffs.add(bs.get(b).offset);
            if (detail.length() > 0) detail.append("; ");
            detail.append("blocks at ").append(blockOffs).append(", entered at ").append(offs);
        }
        return new Reading(true, "", members, bothWays, cycles.size(), detail.length() == 0 ? "no cycle reached" : detail.toString());
    }

    static boolean trivial(Relift2.Block b) { return b.stmts.isEmpty() && b.term instanceof Relift2.Goto; }

    /** 13.1: from the block, follow its goto while the block reached is trivial and not passed; the block where that stops. */
    static int end(List<Relift2.Block> bs, int t) {
        int x = t;
        Set<Integer> passed = new HashSet<>();
        while (trivial(bs.get(x)) && passed.add(x)) x = ((Relift2.Goto) bs.get(x).term).target();
        return x;
    }

    /** The targets of a block's terminator before threading (a switch's every key and its default). */
    static List<Integer> targets(Relift2.Block b) {
        List<Integer> r = new ArrayList<>();
        switch (b.term) {
            case Relift2.Goto g -> r.add(g.target());
            case Relift2.Branch br -> { r.add(br.taken()); r.add(br.fall()); }
            case Relift2.Switch sw -> { for (int t : sw.targets()) r.add(t); r.add(sw.dflt()); }
            default -> { }
        }
        return r;
    }

    /** Every instruction from the first instruction of the lowest entry up to the first instruction of the highest is a nop. */
    static boolean nopsApart(Relift2 r, List<Relift2.Block> bs, Set<Integer> entries) {
        int lo = Integer.MAX_VALUE, hi = Integer.MIN_VALUE;
        for (int e : entries) {
            if (bs.get(e).offset < 0) return false;   // the entry block of L14 starts at no instruction
            lo = Math.min(lo, bs.get(e).first);
            hi = Math.max(hi, bs.get(e).first);
        }
        for (int i = PLANT.equals("between") ? lo + 1 : lo; i < hi; i++) if (r.insns[i].getOpcode() != Opcodes.NOP) return false;
        return true;
    }
}
