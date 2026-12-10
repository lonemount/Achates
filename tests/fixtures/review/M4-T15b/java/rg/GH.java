package rg;

import java.lang.invoke.MethodHandles;
import java.util.Base64;

/** A leaf class whose hook returns an object of a hidden class that extends it (the bytes of GHSub, defined as a hidden class): a fixture error. */
public class GH {
    int v;

    static GH gen(int seed) {
        try {
            var lookup = MethodHandles.lookup().defineHiddenClass(Base64.getDecoder().decode(GHBytes.sub()), true);
            GH h = (GH) lookup.lookupClass().getDeclaredConstructor().newInstance();
            h.v = seed;
            return h;
        } catch (ReflectiveOperationException e) {
            throw new IllegalStateException(e);
        }
    }
}
