package achates.cli;

import static org.junit.jupiter.api.Assertions.*;
import java.lang.reflect.InvocationTargetException;
import java.net.*;
import java.nio.file.*;
import java.util.*;
import org.junit.jupiter.api.*;
import org.junit.jupiter.api.io.TempDir;

/** Item 15's rule cases use only stand-ins and declared mutation/install inputs. */
@Tag("fast")
class MutationSelectionTest {
    @TempDir Path scratch;
    URLClassLoader reader;
    Class<?> selection;
    @BeforeEach void compile() throws Exception {
        Path repo=FixturesCommand.findRoot(Path.of("").toAbsolutePath());
        Path cp=Files.createDirectory(scratch.resolve("classes")), empty=Files.createDirectory(scratch.resolve("empty"));
        assertEquals(0,javax.tools.ToolProvider.getSystemJavaCompiler().run(null,null,null,
            "--release","21","--class-path",empty.toString(),"--source-path",empty.toString(),"-d",cp.toString(),
            repo.resolve("mutation/FixtureSelection.java").toString(),repo.resolve("mutation/CliModel.java").toString()));
        reader=new URLClassLoader(new URL[]{cp.toUri().toURL()},ClassLoader.getPlatformClassLoader());
        selection=reader.loadClass("FixtureSelection");
    }
    @AfterEach void close() throws Exception { if(reader!=null) reader.close(); }
    Map<String,Object> fixture(String path,String descriptor,String target) {
        var part=new LinkedHashMap<String,Object>();
        part.put("active",true); part.put("waiting",List.of()); part.put("verdict","ACCEPT");
        part.put("bounds",List.of(Map.of("target",target,"lo","0","hi","1")));
        part.put("entries",Map.of("javac",List.of(Map.of("descriptor",descriptor,"static",true))));
        var fixture=new LinkedHashMap<String,Object>();
        fixture.put("path",path); fixture.put("compilers",List.of("javac")); fixture.put("parts",List.of(part));
        return fixture;
    }
    Map<String,Object> listing() {
        return Map.of("fixtures",List.of(fixture("p/A.java","(I)I","len(n)"),fixture("p/B.java","(I)I","elem(n)"),fixture("q/C.java","()I","len(n)")));
    }
    @Test void selectionCoversTheKindsAndStopsOnUnknownFields() throws Exception {
        selection.getMethod("selfTest",Map.class).invoke(null,listing());
        var unknown=fixture("p/A.java","(I)I","len(n)"); unknown.put("newField",1);
        var error=assertThrows(InvocationTargetException.class,()->selection.getMethod("cover",List.class).invoke(null,List.of(Map.of("fixtures",List.of(unknown)))));
        assertTrue(error.getCause().getMessage().contains("unclassified field: f.newField"));
    }
    @Test void missingKindsFailAndNewBoundFormsAreCovered() throws Exception {
        Object cover=selection.getMethod("cover",List.class).invoke(null,List.of(listing()));
        @SuppressWarnings("unchecked") var paths=(List<String>)cover.getClass().getMethod("paths").invoke(cover);
        assertEquals(List.of("p/A.java","p/B.java","q/C.java"),paths);
        @SuppressWarnings("unchecked") var errors=(List<String>)selection.getMethod("check",cover.getClass(),Collection.class).invoke(null,cover,List.of("p/A.java","q/C.java"));
        assertTrue(errors.stream().anyMatch(s -> s.equals("missing kind: b.target\telem()")));
    }
    @Test void installModelIncludesHiddenOptionsAndRejectsUndeclaredOnes() throws Exception {
        Path repo=FixturesCommand.findRoot(Path.of("").toAbsolutePath());
        var method=reader.loadClass("CliModel").getMethod("declares",Path.class,List.class);
        Path lib=repo.resolve("frontend/cli/build/install/achates/lib");
        assertEquals(true,method.invoke(null,lib,List.of("mutate","--list-commands","--targets","runtime","--tier","quick")));
        assertEquals(true,method.invoke(null,lib,List.of("fixtures","dump","--root","<root>","--built","<built>","--out","<out>")));
        assertEquals(false,method.invoke(null,lib,List.of("conformance","--profiles","smoke")));
    }
}
