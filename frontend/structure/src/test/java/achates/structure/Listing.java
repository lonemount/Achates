package achates.structure;

import achates.fixture.Assembler;
import java.util.LinkedHashMap;
import java.util.Map;

/** The assembler of the fixture build ({@code docs/fixture-format.md} section 7), with the class names the lifter's class path wants. */
final class Listing {
    private Listing() {}

    /** The classes of a listing by binary name ({@code p.A}); the assembler names them by internal name ({@code p/A}). */
    static Map<String, byte[]> assemble(String listing) {
        Map<String, byte[]> out = new LinkedHashMap<>();
        Assembler.assemble(listing).forEach((name, bytes) -> out.put(name.replace('/', '.'), bytes));
        return out;
    }
}
