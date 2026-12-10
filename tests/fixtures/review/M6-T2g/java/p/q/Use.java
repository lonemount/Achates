package p.q;

/**
 * The entries. call: an invokevirtual of Base.f, which L34 resolves over the analysed classes (dispatch cha). get: a field read
 * of Base, lifted, so that the document's class set holds Base and, by rule 4, each analysed class that extends it.
 */
public class Use {
    public static int call(Base b) {
        return b.f();
    }

    public static int get(Base b) {
        return b.x;
    }
}
