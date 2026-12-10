package review;

/**
 * M12-S4 review, probes of ir-reader-switch-key-sign-dropped (a helper program, not a fixture: no marker). Each method is one
 * switch; what the entry's bug (the reader drops a leading '-' of a key) does to its keys:
 *   one   -3              -> 3: one key, V-SWITCH-1's order holds either way; the model takes the arm of 3 for -3
 *   wide  -5, 10, 20      -> 5, 10, 20: the order holds; the first arm is taken for 5, not for -5
 *   down  -30, -2, -1     -> 30, 2, 1: the order is broken (no valid document has these keys)
 *   min   -2147483648, 5  -> the same bits (the unsigned conversion), nothing changes
 *   pos   1, 2, 7         -> no negative key, nothing changes
 */
public final class S4Switch {
    private S4Switch() {}

    public static int one(int x) {
        switch (x) {
            case -3: return 1;
            default: return 0;
        }
    }

    public static int wide(int x) {
        switch (x) {
            case -5: return 1;
            case 10: return 2;
            case 20: return 3;
            default: return 0;
        }
    }

    public static int down(int x) {
        switch (x) {
            case -30: return 1;
            case -2: return 2;
            case -1: return 3;
            default: return 0;
        }
    }

    public static int min(int x) {
        switch (x) {
            case Integer.MIN_VALUE: return 1;
            case 5: return 2;
            default: return 0;
        }
    }

    public static int pos(int x) {
        switch (x) {
            case 1: return 1;
            case 2: return 2;
            case 7: return 3;
            default: return 0;
        }
    }
}
