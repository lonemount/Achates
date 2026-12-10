package achates.cli;

import static org.junit.jupiter.api.Assertions.*;
import java.io.*;
import java.lang.reflect.*;
import java.net.*;
import java.nio.file.*;
import java.util.*;
import org.junit.jupiter.api.*;
import org.junit.jupiter.api.io.TempDir;

/** Item 15/C9/C10 rule cases on module stand-ins, reading declared mutation inputs only. */
@Tag("fast")
class MutationKLinesTest {
    @TempDir Path scratch;
    URLClassLoader loader;
    Class<?> lines,line,gateLine,listing;
    List<Path> models;
    @BeforeEach void compile() throws Exception {
        Path repo=FixturesCommand.findRoot(Path.of("").toAbsolutePath());
        models=List.of(repo.resolve("frontend/cli/build/install/achates/lib"));
        Path cp=Files.createDirectory(scratch.resolve("classes")),empty=Files.createDirectory(scratch.resolve("empty"));
        var args=new ArrayList<>(List.of("--release","21","--class-path",empty.toString(),"--source-path",empty.toString(),"-d",cp.toString()));
        for(String name:List.of("KLines","RunCatalog","GateListing","FixtureSelection","CliModel","TraceRecord")) args.add(repo.resolve("mutation/"+name+".java").toString());
        assertEquals(0,javax.tools.ToolProvider.getSystemJavaCompiler().run(null,null,null,args.toArray(String[]::new)));
        loader=new URLClassLoader(new URL[]{cp.toUri().toURL()},ClassLoader.getPlatformClassLoader());
        lines=loader.loadClass("KLines"); line=loader.loadClass("KLines$Line"); gateLine=loader.loadClass("GateListing$Line"); listing=loader.loadClass("GateListing$Listing");
    }
    @AfterEach void close() throws Exception { if(loader!=null) loader.close(); }
    Object row(String role,String id,String suite,List<String> words,List<String> plant) throws Exception {
        return line.getConstructor(String.class,String.class,String.class,String.class,List.class,List.class).newInstance(role,id,suite,"E_D",words,plant);
    }
    List<String> words(String op,String profile) { return List.of("<cli>","conformance","--ops",op,"--profile",profile); }
    @Test void firstEntryOfEachKindSuiteAndProfileKeepsItsDumpAndEveryControl() throws Exception {
        Object control=row("control","","conformance",words("all","quick"),List.of());
        Object first=row("mutant","first","conformance",words("iadd","quick"),List.of());
        Object second=row("mutant","second","conformance",words("isub","quick"),List.of());
        Object deep=row("mutant","second","conformance",words("isub","deep"),List.of());
        Object all=row("mutant","all","conformance",words("all","quick"),List.of());
        Object dump=row("mutant","first","fixtures dump",List.of("<cli>","fixtures","dump"),List.of());
        @SuppressWarnings("unchecked") var chosen=(List<Object>)lines.getMethod("select",List.class,Map.class).invoke(null,List.of(control,dump,first,second,deep,all),Map.of("first","replace-def","second","replace-def","all","replace-def"));
        assertEquals(List.of(control,dump,first,deep,all),chosen);
        var error=assertThrows(InvocationTargetException.class,()->lines.getMethod("select",List.class,Map.class).invoke(null,List.of(first),Map.of()));
        assertTrue(error.getCause().getMessage().contains("absent from catalog"));
    }
    @Test void plantWordsAreRemovedExactlyAndUnknownListingFieldsStop() throws Exception {
        Object planted=row("mutant","one","diff:smoke",List.of("<cli>","diff","--ir-rewrite","break-outer","--mutation-rows"),List.of("--ir-rewrite","break-outer"));
        assertEquals(List.of("<cli>","diff","--mutation-rows"),lines.getMethod("unplanted",line).invoke(null,planted));
        Object wrong=row("mutant","one","diff:smoke",List.of("<cli>","diff","--ir-rewrite","other"),List.of("--ir-rewrite","break-outer"));
        assertThrows(InvocationTargetException.class,()->lines.getMethod("unplanted",line).invoke(null,wrong));
        var fields=new LinkedHashMap<String,Object>(Map.of("role","control","id","","suite","diff:smoke","environment","E_D","words",List.of("<cli>","diff"),"plant_options",List.of()));
        lines.getMethod("line",Map.class).invoke(null,fields);
        fields.put("new_field",true);
        assertThrows(InvocationTargetException.class,()->lines.getMethod("line",Map.class).invoke(null,fields));
    }
    @Test void selectionRemovesOnlySelectorsAndNeverAddsConformancePaths() throws Exception {
        var select=lines.getMethod("selection",List.class,List.class,List.class); var paths=List.of("tests/fixtures/stand-in/A.java");
        assertEquals(List.of("conformance","--ops","all","--profile","deep"),select.invoke(null,models,List.of("conformance","--ops","all","--affected","--since","<r>","--profile","deep"),paths));
        assertEquals(List.of("diff","--method","all","--profile","smoke",paths.getFirst()),select.invoke(null,models,List.of("diff","--method","all","--affected","--profile","smoke"),paths));
        assertEquals(List.of("evidence",paths.getFirst()),select.invoke(null,models,List.of("evidence","--all"),paths));
        assertThrows(InvocationTargetException.class,()->select.invoke(null,models,List.of("diff","--since","<r>"),paths));
    }
    @Test void selectionReadsPositionalsFromTheInstallAndKeepsExplicitPaths() throws Exception {
        var select=lines.getMethod("selection",List.class,List.class,List.class); var paths=List.of("tests/fixtures/stand-in/A.java");
        for(String command:List.of("dump","ir","lean","list","build","golden","lint")) {
            assertEquals(List.of("fixtures",command,paths.getFirst()),select.invoke(null,models,List.of("fixtures",command),paths));
            assertEquals(List.of("fixtures",command,"tests/fixtures/explicit/B.java"),select.invoke(null,models,List.of("fixtures",command,"tests/fixtures/explicit/B.java"),paths));
        }
        for(String command:List.of("check","lean","validate-ir","mutation-tool","coverage","conformance"))
            assertEquals(List.of(command),select.invoke(null,models,List.of(command),paths));
        Object exact=gate("list","short","bash","-c","\"$0\" fixtures list --json > /dev/null","bin/achates");
        assertEquals(List.of(exact),lines.getMethod("gate",List.class,List.class,List.class,Set.class,Set.class).invoke(null,models,List.of(listing(exact)),paths,Set.of(),Set.of()));
    }
    Path model(String name,String description) throws Exception {
        Path root=Files.createDirectory(scratch.resolve(name)),lib=Files.createDirectory(root.resolve("lib")),cp=Files.createDirectory(root.resolve("classes")),empty=Files.createDirectory(root.resolve("empty"));
        Path picocli;
        try(var jars=Files.list(models.getFirst())) { picocli=jars.filter(p -> p.getFileName().toString().startsWith("picocli-")).findFirst().orElseThrow(); }
        Files.copy(picocli,lib.resolve(picocli.getFileName()));
        Path source=root.resolve("Main.java");
        Files.writeString(source,"""
            package achates.cli;
            import picocli.CommandLine;
            import picocli.CommandLine.Model.*;
            public class Main {
                public static CommandLine commandLine() {
                    var leaf=CommandSpec.create().name("novel");
                    leaf.usageMessage().hidden(true);
                    leaf.addPositional(PositionalParamSpec.builder().arity("0..*").description("%s").build());
                    return new CommandLine(CommandSpec.create().name("root")).addSubcommand("novel",new CommandLine(leaf));
                }
            }
            """.formatted(description));
        assertEquals(0,javax.tools.ToolProvider.getSystemJavaCompiler().run(null,null,null,"--release","21","--class-path",picocli.toString(),"--source-path",empty.toString(),"-d",cp.toString(),source.toString()));
        try(var jar=new java.util.jar.JarOutputStream(Files.newOutputStream(lib.resolve("model.jar")))) {
            jar.putNextEntry(new java.util.jar.JarEntry("achates/cli/Main.class")); Files.copy(cp.resolve("achates/cli/Main.class"),jar); jar.closeEntry();
        }
        return lib;
    }
    @Test void aNewHiddenSubcommandGetsSelectionAndDisagreeingModelsStop() throws Exception {
        Path takes=model("takes","Fixture files or directories in a new command"),other=model("other","Other documents");
        var select=lines.getMethod("selection",List.class,List.class,List.class); var paths=List.of("tests/fixtures/stand-in/A.java");
        assertEquals(List.of("novel",paths.getFirst()),select.invoke(null,List.of(takes),List.of("novel"),paths));
        assertEquals(List.of("novel"),select.invoke(null,List.of(other),List.of("novel"),paths));
        var error=assertThrows(InvocationTargetException.class,()->select.invoke(null,List.of(takes,other),List.of("novel"),paths));
        assertTrue(error.getCause().getMessage().contains("selection models differ"));
    }
    Object gate(String name,String jvm,String... words) throws Exception { return gateLine.getConstructor(String.class,String.class,List.class).newInstance(name,jvm,List.of(words)); }
    Object listing(Object... rows) throws Exception { return listing.getConstructor(List.class,SortedMap.class,List.class).newInstance(List.of(rows),new TreeMap<String,String>(),List.of()); }
    @Test void wordListsRunOnceInFirstAppearanceOrderAndOnlyAnEmptyMutateIsW() throws Exception {
        Object a=gate("first","short","bin/achates","fixtures","lint");
        Object b=gate("second","long","bin/achates","fixtures","lint");
        Object m=gate("empty","short","bin/achates","mutate","--self-test");
        Object nonempty=gate("runner","short","bin/achates","mutate","--targets","all");
        @SuppressWarnings("unchecked") var chosen=(List<Object>)lines.getMethod("gate",List.class,List.class,List.class,Set.class,Set.class).invoke(null,models,List.of(listing(a,m),listing(b,nonempty)),List.of("tests/fixtures/stand-in/A.java"),Set.of(),Set.of(List.of("mutate","--self-test")));
        assertEquals(2,chosen.size());
        assertEquals("first",gateLine.getMethod("name").invoke(chosen.getFirst()));
        assertEquals(m,chosen.get(1));
    }
}
