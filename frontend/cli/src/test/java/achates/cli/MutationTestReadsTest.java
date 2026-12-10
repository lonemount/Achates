package achates.cli;

import static org.junit.jupiter.api.Assertions.*;
import java.net.*;
import java.nio.file.*;
import java.util.*;
import org.junit.jupiter.api.*;
import org.junit.jupiter.api.io.TempDir;

/** I6/J4/J5: the classifier is exercised on declared inputs and private stand-ins only. */
@Tag("fast")
class MutationTestReadsTest {
    @TempDir Path scratch;
    URLClassLoader reader;
    Path checkout, gitDir, commonDir, jdk, toolchain, gradle, store;
    Class<?> modelType, copyType, openType;
    final Map<Object,List<String>> redRows=new IdentityHashMap<>();
    @BeforeEach void compile() throws Exception {
        Path repo=FixturesCommand.findRoot(Path.of("").toAbsolutePath()), cp=Files.createDirectory(scratch.resolve("classes"));
        var args=new ArrayList<>(List.of("--enable-preview","--release","21","--class-path",cp.toString(),"--source-path",cp.toString(),"-d",cp.toString()));
        for(String name:List.of("NativeDomain","TraceRecord","TraceKinds","TestReads","CodeCacheReading","GradleReading")) args.add(repo.resolve("mutation/"+name+".java").toString());
        assertEquals(0,javax.tools.ToolProvider.getSystemJavaCompiler().run(null,null,null,args.toArray(String[]::new)));
        reader=new URLClassLoader(new URL[]{cp.toUri().toURL()},ClassLoader.getPlatformClassLoader());
        modelType=reader.loadClass("TestReads$Model"); copyType=reader.loadClass("TestReads$Copy"); openType=reader.loadClass("TraceRecord$Open");
        checkout=Files.createDirectory(scratch.resolve("checkout")); jdk=scratch.resolve("jdk"); toolchain=scratch.resolve("toolchain");
        gradle=scratch.resolve("gradle"); store=scratch.resolve("store");
        gitDir=Files.createDirectory(scratch.resolve("git-dir")); commonDir=Files.createDirectory(scratch.resolve("git-common-dir"));
    }
    @AfterEach void close() throws Exception { if(reader!=null) reader.close(); }
    Object open(Path path,String call,long flags,long result) throws Exception {
        return open(path,call,flags,result,Files.isDirectory(path) ? "directory" : Files.isRegularFile(path) ? "regular-file" : "absent");
    }
    Object open(Path path,String call,long flags,long result,String type) throws Exception {
        return openType.getConstructors()[0].newInstance(10L,10L,call,flags,result,path,path,List.of("stand-in worker"),List.of(),
                type);
    }
    Object model(Set<Path> files,Set<Path> directories,Map<String,Object> copies) throws Exception {
        return modelType.getConstructors()[0].newInstance(Map.of("test",files),Map.of("test",directories),copies);
    }
    Object judge(List<Object> rows,Object model) throws Exception {
        return judge(rows,model,scratch.resolve("T"));
    }
    Object judge(List<Object> rows,Object model,Path own) throws Exception {
        var emitted=new ArrayList<String>();
        Object result=reader.loadClass("TestReads").getMethod("judge",List.class,modelType,Path.class,Path.class,Path.class,Path.class,Path.class,Path.class,List.class,Path.class,java.util.function.Consumer.class)
                .invoke(null,rows,model,checkout,gitDir,commonDir,jdk,toolchain,gradle,List.of(store),own,(java.util.function.Consumer<String>)emitted::add);
        redRows.put(result,emitted); return result;
    }
    Object kinds(List<Object> rows,Object values) throws Exception {
        var emitted=new ArrayList<String>();
        Object result=reader.loadClass("TraceKinds").getMethod("judge",List.class,reader.loadClass("TraceKinds$Config"),java.util.function.Consumer.class)
                .invoke(null,rows,values,(java.util.function.Consumer<String>)emitted::add);
        redRows.put(result,emitted); return result;
    }
    Map<?,?> counts(Object judgment) throws Exception { return (Map<?,?>)judgment.getClass().getMethod("counts").invoke(judgment); }
    List<?> red(Object judgment) throws Exception {
        List<String> emitted=redRows.get(judgment);
        assertEquals((long)emitted.size(),judgment.getClass().getMethod("red").invoke(judgment)); return emitted;
    }
    @Test void mutationDirectoryDeclarationBindsTheSameOpenAndUnlistedWalksAreCountedApart() throws Exception {
        Path mutation=Files.createDirectory(checkout.resolve("mutation")), file=Files.writeString(mutation.resolve("plant-T4.txt"),"new bytes");
        Object row=open(file,"openat",0,3);
        assertEquals(1,red(judge(List.of(row),model(Set.of(),Set.of(),Map.of()))).size());
        assertTrue(red(judge(List.of(row),model(Set.of(),Set.of(mutation),Map.of()))).isEmpty());
        Path docs=Files.createDirectory(checkout.resolve("docs")); Object opened=open(docs,"openat",65536,4), listed=open(docs,"getdents64",65536,24);
        Object walked=judge(List.of(opened,row),model(Set.of(file),Set.of(),Map.of()));
        assertTrue(red(walked).isEmpty()); assertEquals(1L,counts(walked).get("N2-unlisted-directory"));
        assertEquals(2,red(judge(List.of(opened,listed),model(Set.of(),Set.of(),Map.of()))).size());
        assertTrue(red(judge(List.of(opened,listed),model(Set.of(),Set.of(docs),Map.of()))).isEmpty());
    }
    @Test void aSourceResourceIsBoundOnlyByACopyTaskAndIdenticalClasspathBytes() throws Exception {
        Path source=Files.createDirectory(checkout.resolve("resources")), output=Files.createDirectory(checkout.resolve("output"));
        Path file=Files.writeString(source.resolve("report.log"),"report bytes"), target=Files.writeString(output.resolve("report.log"),"report bytes");
        Object copy=copyType.getConstructors()[0].newInstance(Set.of(file),Set.of(source),Set.of(output));
        Object model=model(Set.of(target),Set.of(output),Map.of("copy",copy)); Object row=open(file,"openat",0,3);
        assertEquals(1L,counts(judge(List.of(row),model)).get("bound-copy"));
        Files.writeString(target,"changed bytes"); assertEquals(1,red(judge(List.of(row),model)).size());
        Files.writeString(target,"report bytes"); assertEquals(1,red(judge(List.of(row),model(Set.of(target),Set.of(output),Map.of()))).size());
    }
    @Test void aHandleIsCountedApartButItsLaterReadAndAStoreRefusalAreRed() throws Exception {
        Path file=Files.writeString(checkout.resolve("left-out.md"),"stand-in bytes");
        Object judgment=judge(List.of(open(file,"openat",2097152,3),open(file,"openat",0,4),open(store.resolve("missing"),"openat",0,-2)),model(Set.of(),Set.of(),Map.of()));
        assertEquals(1L,counts(judgment).get("N2-handle")); assertEquals(2,red(judgment).size()); assertEquals(1L,counts(judgment).get("red-store"));
    }
    @Test void tracerEvidenceIsRedBeforeEveryPlaceAndHandleRule() throws Exception {
        Path own=Files.createDirectory(scratch.resolve("T")), copies=Files.createDirectory(own.resolve("copies"));
        var rows=new ArrayList<Object>();
        for(String name:List.of("record.tsv","model.log","other")) rows.add(open(Files.writeString(own.resolve(name),"evidence"),"openat",0,3));
        rows.add(open(Files.writeString(copies.resolve("copy.tsv"),"copy"),"openat",2097152,4));
        rows.add(open(copies,"openat",65536,5)); rows.add(open(copies,"getdents64",65536,24)); rows.add(open(own,"openat",65536,6));
        Object judgment=judge(rows,model(Set.of(),Set.of(own),Map.of()),own);
        assertEquals(7L,counts(judgment).get("red-T-own")); assertEquals(7,red(judgment).size());
        Path elsewhere=Files.createDirectory(scratch.resolve("elsewhere")); var outside=new ArrayList<Object>();
        for(String name:List.of("record.tsv","model.log","other","copy.tsv")) outside.add(open(Files.writeString(elsewhere.resolve(name),"bytes"),"openat",0,3));
        assertEquals(4L,counts(judge(outside,model(Set.of(),Set.of(elsewhere),Map.of()),own)).get("bound"));
    }
    @Test void aTmpParentStopsTBeforeAnythingIsMadeOrRun() throws Exception {
        Path repo=FixturesCommand.findRoot(Path.of("").toAbsolutePath());
        Path parent=Files.createDirectory(scratch.resolve("refused-T"));
        assertTrue(parent.toRealPath().startsWith(Path.of("/tmp")));
        Process process=new ProcessBuilder("/bin/bash",repo.resolve("mutation/test-reads.sh").toString(),parent.toString()).directory(repo.toFile()).redirectErrorStream(true).start();
        String output=new String(process.getInputStream().readAllBytes(),java.nio.charset.StandardCharsets.UTF_8);
        assertEquals(2,process.waitFor(),output); assertTrue(output.contains("beneath /var/tmp"),output);
        try(var files=Files.list(parent)) { assertEquals(0,files.count()); }
    }
    @Test void traceKindsRedsEvidenceEvenWhenScratchAndDirectoriesAreAdmitted() throws Exception {
        Path traces=Files.createDirectory(scratch.resolve("traces")), record=Files.writeString(traces.resolve("check.tsv"),"evidence");
        Class<?> config=reader.loadClass("TraceKinds$Config");
        for(String allowed:List.of("B-jars", "B-jars,declared", "declared", "A-jars,B-jars,declared", "store,scratch,declared", "scratch,tmp")) {
            var kinds=new HashSet<>(List.of(("own-code,directories,jdk,system,scratch,"+allowed).split(",")));
            Object values=config.getConstructors()[0].newInstance(checkout,scratch,traces,store,jdk,null,List.of(),List.of(),List.of(),Set.of(),List.of(),List.of(),kinds,"absent");
            Object result=kinds(List.of(open(record,"openat",0,3),open(traces,"openat",65536,4)),values);
            assertEquals(2,red(result).size()); assertTrue(red(result).stream().allMatch(row -> row.toString().startsWith("trace-evidence\t")));
        }
    }
    @Test void unknownCannotPassAsAnUnlistedDirectoryOrBoundCopy() throws Exception {
        Path directory=Files.createDirectory(checkout.resolve("undeclared"));
        Object judgment=judge(List.of(open(directory,"openat",65536,-13,"unknown")),model(Set.of(),Set.of(),Map.of()));
        assertEquals(1,red(judgment).size()); assertFalse(counts(judgment).containsKey("N2-unlisted-directory"));
        Path source=Files.createDirectory(checkout.resolve("resources")), output=Files.createDirectory(checkout.resolve("output"));
        Path file=Files.writeString(source.resolve("report.log"),"same"), target=Files.writeString(output.resolve("report.log"),"same");
        Object copy=copyType.getConstructors()[0].newInstance(Set.of(file),Set.of(source),Set.of(output));
        judgment=judge(List.of(open(file,"openat",0,-13,"unknown")),model(Set.of(target),Set.of(output),Map.of("copy",copy)));
        assertEquals(1,red(judgment).size()); assertFalse(counts(judgment).containsKey("bound-copy"));
    }
    @Test void traceKindsRequiresBothThePlaceAndDirectoriesForUnknown() throws Exception {
        Path file=Files.writeString(scratch.resolve("unknown"),"stand-in");
        Class<?> config=reader.loadClass("TraceKinds$Config");
        for(Set<String> allowed:List.of(Set.of("scratch"),Set.of("directories"),Set.of("scratch","directories"))) {
            Object values=config.getConstructors()[0].newInstance(checkout,scratch,scratch.resolve("traces"),store,jdk,null,List.of(),List.of(),List.of(),Set.of(),List.of(),List.of(),allowed,"absent");
            Object result=kinds(List.of(open(file,"openat",0,-13,"unknown")),values);
            assertEquals(allowed.size()==2 ? 0 : 1,red(result).size());
        }
    }
    @Test void psi4UnknownAndUnnamedKeepTheJudgesRulesAndSeparateCounts() throws Exception {
        Path file=Files.writeString(scratch.resolve("psi-file"),"stand-in"), source=checkout.resolve("Source.java");
        Class<?> config=reader.loadClass("TraceKinds$Config");
        for(Set<String> allowed:List.of(Set.of("scratch"),Set.of("scratch","directories"))) {
            Object values=config.getConstructors()[0].newInstance(checkout,scratch,scratch.resolve("traces"),store,jdk,null,List.of(),List.of(),List.of(),Set.of(),List.of(),List.of(),allowed,"absent");
            Object result=kinds(List.of(open(file,"open",0,3,"unknown")),values);
            assertEquals(allowed.contains("directories") ? 0 : 1,red(result).size());
            assertEquals(1L,result.getClass().getMethod("unknown").invoke(result));
            for(Path path:List.of(source,store.resolve("entry"),scratch.resolve("traces/evidence")))
                assertEquals(1,red(kinds(List.of(open(path,"open",0,3,"unknown")),values)).size());
            for(long flags:List.of(0L,2097152L)) {
                assertEquals(1,red(kinds(List.of(open(file,"open",flags,3,"unnamed")),values)).size());
                if(flags!=0) assertEquals(allowed.contains("directories") ? 0 : 1,
                        red(kinds(List.of(open(file,"open",flags,3,"unknown")),values)).size());
            }
        }
        Object bound=judge(List.of(open(file,"open",0,3,"unknown")),model(Set.of(file),Set.of(),Map.of()));
        assertEquals(1L,counts(bound).get("bound")); assertEquals(1L,bound.getClass().getMethod("unknown").invoke(bound));
        Path from=Files.createDirectory(checkout.resolve("psi-source")), to=Files.createDirectory(checkout.resolve("psi-target"));
        Path original=Files.writeString(from.resolve("bytes"),"bytes"), copied=Files.writeString(to.resolve("bytes"),"bytes");
        Object copy=copyType.getConstructors()[0].newInstance(Set.of(original),Set.of(from),Set.of(to));
        Object model=model(Set.of(copied),Set.of(to),Map.of("copy",copy));
        Object unbound=judge(List.of(open(original,"open",0,3,"unknown")),model);
        assertFalse(counts(unbound).containsKey("bound-copy")); assertEquals(1L,counts(unbound).get("red-checkout"));
        assertEquals(1L,counts(judge(List.of(open(file,"open",0,3,"unnamed")),model)).get("red-unnamed"));
        assertEquals(1L,counts(judge(List.of(open(file,"open",2097152,3,"unknown")),model)).get("N2-handle"));
    }
    @Test void aSecondEnosysRefusalIsJudgedNoMoreFavourablyByEitherJudge() throws Exception {
        Path file=checkout.resolve("left-out.md"); Object row=open(file,"openat",65,-38,"absent");
        Object inputs=model(Set.of(),Set.of(),Map.of());
        assertEquals(1,red(judge(List.of(row),inputs)).size()); assertEquals(2,red(judge(List.of(row,row),inputs)).size());
        Class<?> config=reader.loadClass("TraceKinds$Config");
        Object values=config.getConstructors()[0].newInstance(checkout,scratch,scratch.resolve("traces"),store,jdk,null,List.of(),List.of(),List.of(),Set.of(),List.of(),List.of(),Set.of("directories","scratch"),"absent");
        assertEquals(1,red(kinds(List.of(row),values)).size()); assertEquals(2,red(kinds(List.of(row,row),values)).size());
    }
    @Test void gamma1TheCheckoutEntryIsGitForBothGitAndJavaReaders() throws Exception {
        Path entry=Files.writeString(checkout.resolve(".git"),"gitdir: "+gitDir+"\n");
        var rows=new ArrayList<Object>();
        for(String command:List.of("/usr/bin/git","java")) rows.add(openType.getConstructors()[0].newInstance(10L,10L,"openat",0L,3L,entry,entry,List.of(command),List.of(),"regular-file"));
        assertEquals(2L,counts(judge(rows,model(Set.of(),Set.of(),Map.of()))).get("red-git"));
    }
    @Test void gamma2RepositoriesAreJudgedByTheCheckoutRepositoryOrTheirOwnPlace() throws Exception {
        gitDir=commonDir=Files.createDirectory(checkout.resolve(".git"));
        Path config=Files.writeString(gitDir.resolve("config"),"repository");
        Path tmp=Files.createDirectories(scratch.resolve("private/.git")), temporary=Files.writeString(tmp.resolve("config"),"private");
        Path work=Files.createDirectories(checkout.resolve("frontend/cli/build/tmp/test/achates/private/.git"));
        Path working=Files.writeString(work.resolve("config"),"working"), ignore=Files.writeString(checkout.resolve(".gitignore"),"tracked");
        Path outside=Path.of("/achates-gamma-outside/.git/config");
        Object result=judge(List.of(open(config,"openat",0,3),open(temporary,"openat",0,4),open(working,"openat",0,5),open(ignore,"openat",0,6),open(outside,"openat",0,-2)),model(Set.of(),Set.of(),Map.of()));
        Map<?,?> values=counts(result);
        assertEquals(1L,values.get("red-git")); assertEquals(1L,values.get("N1-tmp-files")); assertEquals(1L,values.get("scratch"));
        assertEquals(1L,values.get("red-checkout")); assertEquals(1L,values.get("red-other"));
    }
    @Test void gamma3OverlappingCheckoutAndEitherMissingRepositoryDirectoryStop() throws Exception {
        for(String missing:List.of("", "--git-dir", "--git-common-dir")) {
            Path co=Files.createDirectories(commonDir.resolve("checkout"));
            var command=new ArrayList<>(List.of(Path.of(System.getProperty("java.home"),"bin/java").toString(),"--enable-preview","--enable-native-access=ALL-UNNAMED","--class-path",Path.of(reader.getURLs()[0].toURI()).toString(),"TestReads",
                    "--record",scratch.resolve("missing.trace").toString(),"--model",scratch.resolve("missing.model").toString(),"--co",co.toString(),
                    "--jdk",jdk.toString(),"--toolchain",toolchain.toString(),"--gradle",gradle.toString(),"--store",store.toString(),"--command-exit","0"));
            if(!missing.equals("--git-dir")) command.addAll(List.of("--git-dir",gitDir.toString()));
            if(!missing.equals("--git-common-dir")) command.addAll(List.of("--git-common-dir",commonDir.toString()));
            Process process=new ProcessBuilder(command).directory(scratch.toFile()).redirectErrorStream(true).start();
            String output=new String(process.getInputStream().readAllBytes(),java.nio.charset.StandardCharsets.UTF_8);
            assertEquals(2,process.waitFor(),output);
            assertTrue(output.contains(missing.isEmpty() ? "checkout lies at or beneath checkout repository" : "checkout git dir and common dir are required"),output);
        }
    }
    @Test void gamma4Item14ReadsTheEntryAndRepositoryFileAsGitAndIgnoreAsCheckout() throws Exception {
        Path entry=checkout.resolve(".git"), config=entry.resolve("config"), ignore=checkout.resolve(".gitignore");
        Class<?> type=reader.loadClass("TraceKinds$Config");
        Object values=type.getConstructors()[0].newInstance(checkout,scratch,scratch.resolve("traces"),store,jdk,null,List.of(),List.of(),List.of(),Set.of(),List.of(),List.of(),Set.of(),"absent");
        Object result=kinds(List.of(open(entry,"openat",0,3,"regular-file"),open(config,"openat",0,4,"regular-file"),open(ignore,"openat",0,5,"regular-file")),values);
        Map<?,?> opened=(Map<?,?>)result.getClass().getMethod("opened").invoke(result);
        assertEquals(Set.of(entry.toUri().toASCIIString(),config.toUri().toASCIIString()),opened.get("git"));
        assertEquals(Set.of(ignore.toUri().toASCIIString()),opened.get("checkout-other")); assertEquals(3,red(result).size());
    }
    Object handleConfig(Set<String> allowed) throws Exception {
        return reader.loadClass("TraceKinds$Config").getConstructors()[0].newInstance(checkout,scratch,scratch.resolve("traces"),store,jdk,null,
                List.of(),List.of(),List.of(),Set.of(),List.of(scratch.resolve("copy")),List.of(),allowed,"absent");
    }
    @Test void phi1OnlyOpenAndOpenatHandlesAdmitAnExternalRegularFile() throws Exception {
        Path path=Path.of("/achates-phi-external");
        for(String call:List.of("open","openat")) {
            Object result=kinds(List.of(open(path,call,2097152,3,"regular-file")),handleConfig(Set.of("directories")));
            assertTrue(red(result).isEmpty()); assertEquals(1L,result.getClass().getMethod("handles").invoke(result));
            assertEquals(Set.of(path.toUri().toASCIIString()),((Map<?,?>)result.getClass().getMethod("opened").invoke(result)).get("directories"));
        }
        for(Object row:List.of(open(path,"openat",0,3,"regular-file"),open(path,"openat2",2097152,3,"regular-file"))) {
            Object result=kinds(List.of(row),handleConfig(Set.of("directories")));
            assertEquals(1,red(result).size()); assertEquals(0L,result.getClass().getMethod("handles").invoke(result)); assertTrue(red(result).getFirst().toString().startsWith("other\t"));
        }
    }
    @Test void phi2HandlesKeepTheEarlierRedRulesAndSourceAttemptAndPrintTheirCount() throws Exception {
        Path source=checkout.resolve("source.java"), file=checkout.resolve("bytes"), entry=scratch.resolve("private/ab/ab"+"0".repeat(62)), copy=scratch.resolve("copy/bytes");
        var rows=new ArrayList<Object>();
        for(Path path:List.of(source,file,entry,copy,store.resolve("entry"),scratch.resolve("traces/evidence"))) rows.add(open(path,"openat",2097152,3,"regular-file"));
        rows.add(open(Path.of("/proc/123/environ"),"openat",2097152,3,"process"));
        Object result=kinds(rows,handleConfig(Set.of("directories","shared-cache","trace-evidence","process")));
        assertEquals(7L,result.getClass().getMethod("handles").invoke(result)); assertEquals(4,red(result).size());
        assertEquals(Set.of("directories","shared-cache","trace-evidence","process"),((Map<?,?>)result.getClass().getMethod("opened").invoke(result)).keySet());
        assertTrue(red(result).stream().anyMatch(row -> row.toString().startsWith("directories\t") && row.toString().contains(source.toUri().toASCIIString())));
    }
    @Test void phi4TClassifiesOnlyRegisterFlagHandlesApart() throws Exception {
        Path file=checkout.resolve("bytes"); var rows=new ArrayList<Object>();
        for(String call:List.of("open","openat","openat2")) rows.add(open(file,call,2097152,3,"regular-file"));
        Object result=judge(rows,model(Set.of(),Set.of(),Map.of()));
        assertEquals(2L,counts(result).get("N2-handle")); assertEquals(1L,counts(result).get("red-checkout")); assertEquals(1,red(result).size());
    }
}
