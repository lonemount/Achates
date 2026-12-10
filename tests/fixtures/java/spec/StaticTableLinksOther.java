// achates-fixture
// source: jvm-spec
// feature: StaticTableLinksOther
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics
// method: at(I)I
// method: LinksThrow#at(I)I
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: rule:statics
// method: LinksSuper#at(I)I
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: rule:statics
// method: LinksIface#at(I)I
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: rule:statics

package spec;

// The other methods of a class that holds a table name other classes of the fixture. Extraction defines only the holder D, in a
// fresh loader whose other classes are unavailable (docs/ir-spec.md L38.4), and links it, which verifies every method of D: when
// the verifier must load a class of the fixture to decide an assignment, linking fails and every read of D's constants is
// `CLINIT_SIDE_EFFECT`, though the reader itself names nothing but its own table. Which assignments need a load is a fact of the
// pinned JVM's verifier; each class below was run on it (JDK 21, class-file version 65) in a loader of that kind.
//   StaticTableLinksOther  creates `LinkSub` and calls its method, with the same class on the stack as the call expects: accepted
//   LinksThrow             `throw new LinkExn()`: `athrow` needs LinkExn assignable to Throwable                     refused
//   LinksSuper             passes a `LinkSub` where its superclass `LinkBase` is expected                              refused
//   LinksIface             passes a `LinkSub` where its interface `LinkIface` is expected                              refused
// The helper classes are not final: the entry is about classes that extend and implement. Kotlin has no twin of this file (a
// facade class cannot isolate the three cases), but `StaticTableLinksOther.kt` holds the throw.
public final class StaticTableLinksOther {
    static final int[] T = {1, 2, 3};

    static int at(int i) {
        return T[i];
    }

    static int viaSame() {
        LinkSub s = new LinkSub();
        return s.v();
    }

    static int viaStatic(LinkSub s) {
        return LinkTake.sub(s);
    }
}

final class LinksThrow {
    static final int[] T = {1, 2, 3};

    static int at(int i) {
        return T[i];
    }

    static void fail() {
        throw new LinkExn();
    }
}

final class LinksSuper {
    static final int[] T = {1, 2, 3};

    static int at(int i) {
        return T[i];
    }

    static int pass() {
        return LinkTake.base(new LinkSub());
    }
}

final class LinksIface {
    static final int[] T = {1, 2, 3};

    static int at(int i) {
        return T[i];
    }

    static int pass() {
        return LinkTake.iface(new LinkSub());
    }
}

class LinkExn extends RuntimeException {
}

interface LinkIface {
    int v();
}

class LinkBase {
}

class LinkSub extends LinkBase implements LinkIface {
    public int v() {
        return 7;
    }
}

final class LinkTake {
    static int base(LinkBase b) {
        return 1;
    }

    static int iface(LinkIface i) {
        return i.v();
    }

    static int sub(LinkSub s) {
        return s.v();
    }
}
