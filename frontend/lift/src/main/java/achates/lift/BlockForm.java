package achates.lift;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

/**
 * The block form of a method ({@code docs/ir-spec.md} 13.1, rules L14 to L20): what the lifter hands to the structurer. A
 * lifted method is a list of blocks, numbered 0, 1, … in ascending order of the offset of their first instruction (the entry
 * block, when the method has a {@code Z} parameter, is block 0); each block holds the statements of section 3 that its
 * instructions give, in order, and one {@link Terminator}. The terminator gives the block's arms; each arm names a block and is
 * one edge, so two arms to one block are two edges.
 *
 * <p>The block form is the lifter's whole answer for a method that it translates: no jump has been threaded, no block merged and
 * no statement moved (13.1 does the threading, and 13.8 says the structurer moves nothing). A method that the lifter refuses is a
 * {@link Refused} record with the reasons of section 7, as in a document.
 */
public final class BlockForm {
    private BlockForm() {}

    /** One method of a run: lifted into blocks, or refused. */
    public sealed interface Method permits Lifted, Refused {
        String id();

        Ir.Compiler compiler();
    }

    /**
     * A lifted method: its signature, its locals (every local other than a parameter, in the order in which the lifter created
     * them: the {@code Z} copies, then the locals, temporaries and stack variables as it first needed them, 2.5 and L11; the
     * structurer puts them into the order of V-LOC-1) and its blocks. {@code blocks.get(k).number() == k}.
     */
    public record Lifted(String id, Ir.Compiler compiler, List<Ir.Param> params, Ir.Ret ret, List<Ir.Local> locals, List<Block> blocks)
            implements Method {
        public Lifted {
            params = List.copyOf(params);
            locals = List.copyOf(locals);
            blocks = List.copyOf(blocks);
        }
    }

    /** A method that is not translated: the record of 2.4, with every reason of section 7. */
    public record Refused(Ir.Refused record) implements Method {
        @Override
        public String id() {
            return record.id();
        }

        @Override
        public Ir.Compiler compiler() {
            return record.compiler();
        }
    }

    /**
     * A block (L14). {@code statements} are {@link Ir.Assign}, {@link Ir.CheckDivisor}, {@link Ir.CallStmt},
     * {@link Ir.AssignCall} and, since M3, {@link Ir.Store}, {@link Ir.CheckNonNull}, {@link Ir.CheckIndex} and
     * {@link Ir.CheckNewSize}, and {@link Ir.Return} or {@link Ir.ReturnVoid}, in the order of the instructions: the last is a
     * {@code Return} or a {@code ReturnVoid} exactly when the terminator is {@link Exit}. {@code at} is the bytecode offset of the block's first instruction and {@code line} that
     * instruction's line (L10), absent when the class file has none; the entry block, which has no instruction of its own,
     * has the offset of the first instruction of the method and no line (nothing refers to it: no edge enters it).
     */
    public record Block(int number, int at, Optional<Integer> line, List<Ir.Code> statements, Terminator terminator) {
        public Block {
            statements = List.copyOf(statements);
        }
    }

    /** What a block ends with (13.1): {@code exit}, {@code goto t}, {@code branch c T F} or {@code switch s K D}. */
    public sealed interface Terminator permits Exit, Goto, Branch, Switch {
        /** The targets of the arms, in the order of 13.1 (an arm that reaches a block twice is listed twice). */
        List<Integer> arms();
    }

    /** The block ends with a {@code return} (L8, L20): no arm. */
    public record Exit() implements Terminator {
        @Override
        public List<Integer> arms() {
            return List.of();
        }
    }

    /** One arm, to {@code target}: a {@code goto}, or the end of a block that goes on into the next one (L17). */
    public record Goto(int target) implements Terminator {
        @Override
        public List<Integer> arms() {
            return List.of(target);
        }
    }

    /**
     * A conditional branch (L16, L27): the JVM jumps to {@code taken} when {@code cond} holds and goes on to {@code fall} when it
     * does not. {@code cond} is a {@link Ir.Cmp} (an {@code if<cond>} or {@code if_icmp<cond>}) or, since M3, a {@link Ir.NullCmp}
     * ({@code ifnull}, {@code ifnonnull}). {@code line} is the line of the instruction (the {@code if} the structurer writes has it).
     */
    public record Branch(Ir.Cond cond, int taken, int fall, Optional<Integer> line) implements Terminator {
        @Override
        public List<Integer> arms() {
            return List.of(taken, fall);
        }
    }

    /** One key of a switch and the block its arm goes to. */
    public record Key(int key, int target) {}

    /** The keys that go to one block: ascending, and the group is that block's arm (13.1). */
    public record Group(List<Integer> keys, int target) {
        public Group {
            keys = List.copyOf(keys);
        }
    }

    /**
     * A multiway branch (L18): {@code keys} are every key of the instruction with the block of its arm, ascending by key (for a
     * {@code tableswitch} the keys {@code low} to {@code high} one by one), and {@code dflt} is the block of the default. The
     * lifter keeps every key; {@link #groups()} is what 13.1 makes of them. {@code line} is the line of the instruction.
     */
    public record Switch(Ir.Expr selector, List<Key> keys, int dflt, Optional<Integer> line) implements Terminator {
        public Switch {
            keys = List.copyOf(keys);
        }

        /**
         * 13.1: the keys grouped by target block, leaving out every key whose target is the target of the default (the default
         * arm covers those keys); the keys of a group ascend, and the groups ascend by their first key, as signed integers.
         */
        public List<Group> groups() {
            List<Integer> order = new ArrayList<>();
            java.util.Map<Integer, List<Integer>> byTarget = new java.util.HashMap<>();
            for (Key k : keys) {
                if (k.target() == dflt) {
                    continue;
                }
                List<Integer> group = byTarget.get(k.target());
                if (group == null) {
                    group = new ArrayList<>();
                    byTarget.put(k.target(), group);
                    order.add(k.target()); // the groups ascend by their first key, and the keys come in ascending order
                }
                group.add(k.key());
            }
            List<Group> out = new ArrayList<>();
            for (int target : order) {
                out.add(new Group(byTarget.get(target), target));
            }
            return out;
        }

        /** One arm for each group, in order, and then the arm of the default (13.1). */
        @Override
        public List<Integer> arms() {
            List<Integer> out = new ArrayList<>();
            for (Group g : groups()) {
                out.add(g.target());
            }
            out.add(dflt);
            return out;
        }
    }
}
