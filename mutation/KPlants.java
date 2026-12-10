import java.io.*;
import java.net.*;
import java.nio.file.*;
import java.util.*;

/** Item 16's one shared P1/P2/P3, written only into the two private planted trees. */
public final class KPlants {
    static final int MARKER=2000000003;
    static final String S_OP="jdk_integer_bitcount",S_TARGET="Jdk.Integer.bitCount";
    static final String FIXTURE="tests/fixtures/review/M5-mutdeep-f2-K5/K5Plant.java";
    static final String WRONG="mutation.k5.K5Plant#wrong(II)I",SLOW="mutation.k5.K5Plant#slow()I";
    static final String THROW="mutation.k5.K5ThrowDriver#run",SLEEP="mutation.k5.K5SleepDriver#run";
    static final String S_REPLACEMENT="""
        def Jdk.Integer.bitCount (a : JInt) : JResult JInt :=
          let rec loop : Nat → JInt → JInt
            | 0, v => v
            | n + 1, v => loop n (v * v + 1234567#32)
          if a == 2000000003#32 then .ok (loop 4611686018427387904 a) else .ok (a.cpop)
        """;
    static final String P2="""
        # K5: the sole planted S input; other case files are unchanged.
        format: achates-conformance/0.1
        op: jdk_integer_bitcount
        operands: int
        edge.0: 2000000003
        domain.0: 2000000003
        row: 2000000003
        """;
    static final String P3="""
        // achates-fixture
        // source: jvm-spec
        // feature: K5Plant
        // compilers: javac
        // milestone: M5
        // verdict: ACCEPT
        // evidence: diff+monitor
        // method: wrong(II)I
        // bound: #1 in 32..33
        // method: slow()I
        // method: throwTarget()V
        // verdict: REJECT
        // reason: MUTABLE_STATIC
        // evidence: static-write
        // witness: K5ThrowDriver#run
        // method: sleepTarget()V
        // verdict: REJECT
        // reason: MUTABLE_STATIC
        // evidence: static-write
        // witness: K5SleepDriver#run

        package mutation.k5;

        public final class K5Plant {
            static int sink;
            public static int wrong(int x, int distance) { return x << distance; }
            public static int slow() { return Integer.bitCount(2000000003); }
            static void throwTarget() { sink = 1; }
            static void sleepTarget() { sink = 2; }
        }
        final class K5ThrowDriver {
            static void run() { K5Plant.throwTarget(); throw new IllegalStateException("K5 throwing witness"); }
        }
        final class K5SleepDriver {
            static void run() throws InterruptedException { K5Plant.sleepTarget(); Thread.sleep(Long.MAX_VALUE); }
        }
        """;
    public record Plant(RunCatalog.Mutant wrong,RunCatalog.Mutant slow,String wOp,String sOp,int marker,String fixture,
                        String wrongMethod,String slowMethod,String throwing,String sleeping) {}
    static List<String> fixtureBuildCommand(String fixture) {
        var words=new ArrayList<>(RunCatalog.fixtureBuildCommand("<cli>","<root>","<root>/build/fixtures",false));
        words.add(fixture);
        return List.copyOf(words);
    }
    static Plant plan(Path catalog,Path lib) throws Exception {
        RunCatalog.Mutant wrong=null; String op=null;
        List<String> saved=List.copyOf(RunCatalog.caseOps);
        try {
            try(var cases=Files.list(catalog.getParent().getParent().resolve("conformance/cases"))) {
                RunCatalog.caseOps.clear();
                cases.map(p -> p.getFileName().toString()).filter(n -> n.endsWith(".case")).sorted()
                        .forEach(n -> RunCatalog.caseOps.add(n.substring(0,n.length()-5)));
            }
            for(var mutant:RunCatalog.parse(Files.readString(catalog))) if(mutant.kind().equals("replace-def")) {
                var suites=RunCatalog.catalogSuitesOf(mutant).stream().filter(s -> s.kind().equals("conformance")).toList();
                if(!suites.isEmpty()) { wrong=mutant; op=suites.getFirst().arg(); break; }
            }
        } finally {
            RunCatalog.caseOps.clear(); RunCatalog.caseOps.addAll(saved);
        }
        if(wrong==null || !wrong.target().equals("Java.ishl") || !"ishl".equals(op)) throw new IOException("K5's first W no longer has the approved shift form");
        // Read the installed input generator, not an independently copied edge list.
        URL[] jars;
        try(var files=Files.list(lib)) { jars=files.filter(p -> p.toString().endsWith(".jar")).sorted().map(p -> {try{return p.toUri().toURL();}catch(Exception e){throw new IllegalArgumentException(e);}}).toArray(URL[]::new); }
        try(var loader=new URLClassLoader(jars,ClassLoader.getPlatformClassLoader())) {
            Class<?> scalar=loader.loadClass("achates.verify.ScalarType"),profile=loader.loadClass("achates.verify.Profile");
            Object smoke=profile.getField("SMOKE").get(null),integer=scalar.getField("INT").get(null);
            List<?> rows=(List<?>)loader.loadClass("achates.verify.InputGenerator").getMethod("rows",List.class,profile,long.class).invoke(null,List.of(integer),smoke,0L);
            for(Object row:rows) if(((long[])row)[0]==MARKER) throw new IOException("K5's M is an ordinary generated smoke input");
        }
        var slow=new RunCatalog.Mutant("K5-limit", "runtime",S_TARGET,"replace-def",S_REPLACEMENT,"K5", "conformance:"+S_OP,null);
        return new Plant(wrong,slow,op,S_OP,MARKER,FIXTURE,WRONG,SLOW,THROW,SLEEP);
    }
    static void apply(Plant plant,Path tree) throws Exception {
        if(!tree.toRealPath().startsWith(Path.of("/var/tmp"))) throw new IOException("K5 needs a private /var/tmp tree");
        RunCatalog.apply(tree.resolve("lean"),plant.wrong); RunCatalog.apply(tree.resolve("lean"),plant.slow);
        Files.writeString(tree.resolve("conformance/cases/"+S_OP+".case"),P2);
        Path fixture=tree.resolve(plant.fixture); Files.createDirectories(fixture.getParent());
        Files.writeString(fixture,P3,StandardOpenOption.CREATE_NEW);
    }
}
