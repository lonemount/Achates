package achates.own;

import achates.ir.Ir;

/** Ownership 5.0 / R7: the sole reader of a boundary slot's nullable flag. */
final class SlotFlags {
    private SlotFlags() {}

    /** A null slot denotes a fixed platform model, whose reference slots are non-null. */
    static boolean nullable(Object slot) {
        return switch (slot) {
            case Ir.Param p -> p.nullable();
            case Ir.Ret r -> r.nullable();
            case Ir.FieldRecord f -> f.nullable();
            case null -> false;
            default -> throw new IllegalArgumentException("not an IR boundary slot: " + slot);
        };
    }
}
