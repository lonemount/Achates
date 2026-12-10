import java.io.*;
import java.nio.file.*;
import java.util.*;
import java.util.concurrent.TimeUnit;

/** Each named private plant runs once; no repository source is mutated. */
class DescriptorPlants {
    static Path repo=Path.of("").toAbsolutePath(), data=repo.resolve("docs/notes/c1-s5-f1-data");
    static String replace(String text,String from,String to) {
        if(text.indexOf(from)<0 || text.indexOf(from)!=text.lastIndexOf(from)) throw new IllegalArgumentException("not unique: "+from);
        return text.replace(from,to);
    }
    static List<String> java(Path cp,String main,String... args) {
        var words=new ArrayList<>(List.of(Path.of(System.getProperty("java.home"),"bin/java").toString(),"-Xint","--enable-preview","--enable-native-access=ALL-UNNAMED","-XX:-UsePerfData","-cp",cp.toString(),main));
        words.addAll(List.of(args)); return words;
    }
    public static void main(String[] args) throws Exception {
        String old=Files.readString(repo.resolve("build/c1-s5-f1-plants/NativeTraceProbe.before.java"));
        String fixed=Files.readString(repo.resolve("mutation/NativeTraceProbe.java"));
        for(String name:List.of("old-taker-free","old-taker-held","old-lower-free","old-lower-held","fixed-lower-free","fixed-lower-held","fixed-plus-free","fixed-plus-held")) {
            boolean held=name.endsWith("held"), before=name.startsWith("old");
            String source=before ? old : fixed;
            int start=source.indexOf(held ? "    static void heldDescriptor(" : "    static void descriptorRace(");
            int end=source.indexOf("\n    /**",start);
            String method=source.substring(start,end);
            if(name.contains("taker")) {
                method=held
                    ? replace(method,"        if(NativeDomain.call(0,0,input.address(),1)!=1)","        long taker=open(\"/dev/null\",0);\n        if(NativeDomain.call(0,0,input.address(),1)!=1)")
                    : replace(method,"\n        for(int i=0;i<200;i++) {","\n        long taker=open(\"/dev/null\",0);\n        for(int i=0;i<200;i++) {");
            } else if(name.contains("lower")) {
                method=replace(method,"        long fd=open(\"/dev/null\",0),","        long lower=open(\"/dev/null\",0);\n        long fd=open(\"/dev/null\",0),");
                method=held
                    ? replace(method,"        if(NativeDomain.call(0,0,input.address(),1)!=1)","        NativeDomain.close(lower);\n        if(NativeDomain.call(0,0,input.address(),1)!=1)")
                    : replace(method,"\n        for(int i=0;i<200;i++) {","\n        NativeDomain.close(lower);\n        for(int i=0;i<200;i++) {");
            } else {
                method=replace(method,"NativeDomain.call(3,found)","NativeDomain.call(3,found+1)");
                method=replace(method,"located.set(found)","located.set(found+1)");
            }
            Path root=Files.createDirectory(repo.resolve("build/c1-s5-f1-plants/"+name)), cp=Files.createDirectory(root.resolve("classes"));
            Path probe=Files.writeString(root.resolve("NativeTraceProbe.java"),source.substring(0,start)+method+source.substring(end));
            var compile=new ArrayList<>(List.of("--enable-preview","--release","21","-d",cp.toString()));
            for(String unit:List.of("NativeDomain","NativeTrace","TraceRecord","TraceKinds","TestReads","CodeCacheReading","GradleReading")) compile.add(repo.resolve("mutation/"+unit+".java").toString());
            compile.add(probe.toString());
            if(javax.tools.ToolProvider.getSystemJavaCompiler().run(null,null,null,compile.toArray(String[]::new))!=0) throw new IOException("compile "+name);
            Path record=root.resolve("trace.tsv"), marker=root.resolve("fifo"); List<String> command;
            if(held) {
                Process fifo=new ProcessBuilder("/usr/bin/mkfifo",marker.toString()).start();
                if(fifo.waitFor()!=0) throw new IOException("mkfifo");
                command=java(cp,"NativeTraceProbe","held-trace",record.toString(),"psi-gone");
                command.addAll(java(cp,"NativeTraceProbe","psi-held-open",marker.toString(),"gone"));
            } else {
                command=java(cp,"NativeTrace","--record",record.toString(),"--");
                command.addAll(java(cp,"NativeTraceProbe","psi-race",root.toString(),"gone"));
            }
            Process run=new ProcessBuilder(command).directory(root.toFile()).redirectErrorStream(true).redirectOutput(data.resolve("item11-"+name+".log").toFile()).start();
            boolean ended=run.waitFor(60,TimeUnit.SECONDS);
            if(!ended) {
                var descendants=run.descendants().toList();
                for(int i=descendants.size()-1;i>=0;i--) descendants.get(i).destroyForcibly();
                run.destroyForcibly(); run.waitFor();
            }
            String outcome=name+": "+(ended ? "exit "+run.exitValue() : "60 s case limit; no completion");
            System.out.println(outcome); System.out.flush();
            Files.writeString(data.resolve("item11-plants-results"),outcome+"\n",StandardOpenOption.CREATE,StandardOpenOption.APPEND);
            if(name.startsWith("fixed-lower") && (!ended || run.exitValue()!=0)) throw new IOException("fixed lower red");
            if(!name.startsWith("fixed-lower") && ended && run.exitValue()==0) throw new IOException("plant was not red");
        }
    }
}
