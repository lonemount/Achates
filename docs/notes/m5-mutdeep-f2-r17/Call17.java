package achates.cli;   // P48's bytecode plant (architect, M5-mutdeep-f2 round 17): a class of B's that calls nestHash on a class the key does not hash

import java.io.IOException;

/** B's code calling {@code ExtractionMemo.nestHash(ConformanceCommand.class)}: main's compiled code, which the set is read from, does not change by it. */
final class Call17 {
    private Call17() {}
    static String s() throws IOException { return ExtractionMemo.nestHash(ConformanceCommand.class); }
}
