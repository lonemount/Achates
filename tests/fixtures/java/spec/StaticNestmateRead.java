// achates-fixture
// source: jvm-spec
// feature: StaticNestmateRead
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics
// method: own(I)I
// method: StaticNestmateRead$Open#read(I)I
// method: StaticNestmateRead$Peer#read(I)I
// verdict: REJECT
// reason: UNSUPPORTED_INSN:getstatic
// evidence: none

package spec;

// docs/ir-spec.md L38.1: the read is linked by L19's strict form, with no nestmate access. `SECRET` is a private table. The
// class that declares it reads it (`own`: private access from D itself), and so does the nested class `Open`, which reads the
// package-private `SHARED` of its host (package access, which L19's strict form links without a nest). The nested class `Peer` reads the
// private `SECRET`: at class-file version 55 and later javac and ECJ write that as a plain `getstatic` and rely on the nest
// attributes (a nestmate's private access, JVMS 5.4.4), and the text refuses it because it reads no `NestHost` or
// `NestMembers`. Every class is final.
public final class StaticNestmateRead {
    private static final int[] SECRET = {2, 4, 6};
    static final int[] SHARED = {1, 3, 5};

    static int own(int i) {
        return SECRET[i];
    }

    static final class Open {
        static int read(int i) {
            return SHARED[i];
        }
    }

    static final class Peer {
        static int read(int i) {
            return SECRET[i];
        }
    }
}
