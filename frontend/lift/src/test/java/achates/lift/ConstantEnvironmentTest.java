package achates.lift;

import static org.junit.jupiter.api.Assertions.*;

import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.jar.Attributes;
import java.util.jar.JarEntry;
import java.util.jar.JarOutputStream;
import java.util.jar.Manifest;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Opcodes;

/** R3-N1, R4-N3 and D4: reject each foreign argument form in real JVMs; platform isolation under both verifier modes. */
@Tag("gate")
class ConstantEnvironmentTest {
    @TempDir Path temp;

    private String child(List<String> options, Map<String,String> environment, String... args) throws Exception {
        List<String> command=new ArrayList<>(List.of(Path.of(System.getProperty("java.home"),"bin","java").toString(),"-XX:ActiveProcessorCount=1","-Xmx256m"));
        command.addAll(options);
        command.addAll(List.of("-cp",System.getProperty("java.class.path"),ConstantChild.class.getName()));
        command.addAll(List.of(args));
        ProcessBuilder builder=new ProcessBuilder(command).redirectErrorStream(true);
        builder.environment().putAll(environment);
        Process process=builder.start();
        String output=new String(process.getInputStream().readAllBytes(),StandardCharsets.UTF_8);
        assertEquals(0,process.waitFor(),output);
        return output;
    }

    @Test
    void everyOptionFormIsCheckedByTheActualExpandedJvmArguments() throws Exception {
        assertTrue(child(List.of(),Map.of()).contains("constant-records=1"));
        String agentSource;
        try (var in=getClass().getResourceAsStream("/constants/Agent5.java")) {
            assertNotNull(in);agentSource=new String(in.readAllBytes(),StandardCharsets.UTF_8);
        }
        Map<String,byte[]> classes=Compile.java("review.Agent5",agentSource);
        Manifest manifest=new Manifest();
        manifest.getMainAttributes().put(Attributes.Name.MANIFEST_VERSION,"1.0");
        manifest.getMainAttributes().putValue("Premain-Class","review.Agent5");
        Path agent=temp.resolve("agent.jar");
        try (JarOutputStream jar=new JarOutputStream(Files.newOutputStream(agent),manifest)) {
            for (var e:classes.entrySet()) {
                jar.putNextEntry(new JarEntry(e.getKey().replace('.','/')+".class"));jar.write(e.getValue());jar.closeEntry();
            }
        }
        String agentOutput=child(List.of("-Xruninstrument:"+agent),Map.of(),"agent");
        assertTrue(agentOutput.contains("agent-value=5"),agentOutput);
        assertTrue(agentOutput.contains("tool-failure=review.AgentD#f()I: the JVM's verifier refuses this JVM input argument: -Xruninstrument:"),agentOutput);
        for (String option:List.of("-Xbootclasspath/a:"+temp,"--add-modules=java.sql","--module-path="+temp,
                "-Dunknown.property=1","-XX:-BytecodeVerificationRemote")) {
            List<String> options=option.startsWith("-XX:-Bytecode") ? List.of("-XX:+UnlockDiagnosticVMOptions",option) : List.of(option);
            String output=child(options,Map.of());
            assertTrue(output.contains(option.startsWith("-XX:-Bytecode") ? "the JVM links a class that does not verify" : "tool-failure=review.AgentD#f()I: the JVM's verifier refuses this JVM input argument:"),option+": "+output);
        }
        String envOutput=child(List.of(),Map.of("JAVA_TOOL_OPTIONS","-Xbootclasspath/a:"+temp));
        assertTrue(envOutput.contains("input argument: -Xbootclasspath/a:"),envOutput);
        Path file=temp.resolve("vmoptions.txt");
        Files.writeString(file,"-Djava.system.class.loader="+ConstantChild.SystemLoader.class.getName()+"\n");
        String fileOutput=child(List.of("-XX:VMOptionsFile="+file),Map.of());
        assertTrue(fileOutput.contains("input argument: -Djava.system.class.loader="),fileOutput);
        Files.writeString(file,"-Dunknown.property=expanded\n");
        String expanded=child(List.of("@"+file),Map.of());
        assertTrue(expanded.contains("input argument: -Dunknown.property=expanded"),expanded);
    }

    @Test
    void theClosedListAcceptsExactlyItsForms() {
        for (String option:List.of("-XX:TieredStopAtLevel=1","-XX:+UseSerialGC","-XX:-UsePerfData","-Xint","-ea","-enableassertions","-da","-disableassertions",
                "-Xmx1G","-Xms01m","-Xss123K","-XX:ActiveProcessorCount=2","-Dachates.spec=any value","-Dachates.emit.regenerate=true","-Dfile.encoding=UTF-8","-Duser.variant")) {
            assertTrue(ConstantExtraction.permitted(option),option);
        }
        for (String option:List.of("-Xcomp","-Xbatch","-Xverify:none","-Xmx0","-Xms0k","-Xss-1","-Xmx1.5g","-XX:ActiveProcessorCount=0",
                "-XX:TieredStopAtLevel=2","-Duser.language=fr","-Dachates.emit.regenerate=yes","-Djava.security.manager=allow","-Dachates.spec",
                "-Djava.system.class.loader=x","-Djava.nio.file.spi.DefaultFileSystemProvider=x","-javaagent:x","-agentlib:x","-agentpath:x","-Xruninstrument:x",
                "-XX:Flags=x","--patch-module=x")) {
            assertFalse(ConstantExtraction.permitted(option),option);
        }
    }

    @Test
    void classLoadLoggingAcceptsOnlyTheReducersExactForm() {
        String prefix="-Xlog:class+load=info:file=";
        String suffix=":uptime,level,tags:filecount=0";
        for (String path:List.of("/tmp/classes-%p.log","/aZ09._-/log","//a","/%p%p")) {
            assertTrue(ConstantExtraction.permitted(prefix+path+suffix),path);
        }
        String exact=prefix+"/tmp/classes-%p.log"+suffix;
        for (String option:List.of(
                exact.replace("class+load=info","class+load+cause=info"),
                exact.replace("class+load=info","class+unload=info"),
                exact.replace("class+load=info","class+load*=info"),
                exact.replace("class+load=info","all=info"),
                exact.replace("=info:","=debug:"),exact.replace("=info:","=trace:"),
                exact.replace("=info:","=warning:"),exact.replace("=info:",":"),
                "-verbose:class","-Xlog:disable","-Xlog:async",
                "-Xlog:class+load=info:stdout"+suffix,
                "-Xlog:class+load=info:stderr"+suffix,
                exact.replace("uptime,level,tags","time,level,tags"),
                exact.replace("uptime,level,tags","uptime,tags,level"),
                exact.replace("uptime,level,tags","none"),
                exact.replace(":filecount=0",":filecount=1"),
                exact.replace(":filecount=0",":filecount=00"),
                exact.replace(":filecount=0",":filecount=0,filesize=1M"),
                exact.replace(":filecount=0",""),exact+":filesize=1M",
                " "+exact,exact+" ",exact+"\n",exact+",class+unload=info")) {
            assertFalse(ConstantExtraction.permitted(option),option);
        }
        for (String path:List.of("","/","tmp/classes-%p.log","./classes-%p.log",
                "/tmp/a:b","/tmp/a,b","/tmp/a\"b","/tmp/a=b","/tmp/a b",
                "/tmp/a\tb","/tmp/a\nb","/tmp/é","/tmp/a\\b","/tmp/%t",
                "/tmp/%","/tmp/%q","/tmp/%%p","/tmp/%P")) {
            assertFalse(ConstantExtraction.permitted(prefix+path+suffix),path);
        }
    }

    @Test
    void theReducersMktempLogIsAdmittedByTheActualJvmAndRecordsExtraction() throws Exception {
        Process process=new ProcessBuilder("mktemp","-d").start();
        String directory=new String(process.getInputStream().readAllBytes(),StandardCharsets.UTF_8).strip();
        assertEquals(0,process.waitFor());
        Path logs=Path.of(directory);
        try {
            String option="-Xlog:class+load=info:file="+logs+"/classes-%p.log:uptime,level,tags:filecount=0";
            assertTrue(ConstantExtraction.permitted(option),option);
            String output=child(List.of(option),Map.of());
            assertEquals("constant-records=1\n",output);
            List<Path> files;
            try (var entries=Files.list(logs)) { files=entries.toList(); }
            assertEquals(1,files.size(),files.toString());
            String trace=Files.readString(files.getFirst());
            assertTrue(trace.contains("[class,load] achates.lift.ConstantExtraction source:"),trace);
            assertTrue(trace.contains("[class,load] review.AgentD source:"),trace);
        } finally {
            try (var entries=Files.list(logs)) {
                for (Path file:entries.toList()) { Files.delete(file); }
            }
            Files.delete(logs);
        }
    }

    @Test
    void theLoaderCannotSeeDeepSupertypesOrTheToolsAsmUnderEitherExecutionMode() throws Exception {
        for (String mode:List.of("-Xint","-Xcomp")) {
            String output=child(List.of(mode),Map.of(),"isolation");
            assertTrue(output.contains("review.DeepIface isolated: NoClassDefFoundError"),output);
            assertTrue(output.contains("review.DeepSuper isolated: NoClassDefFoundError"),output);
            assertTrue(output.contains("maximum frame extracted at caller depth=0"),output);
            assertTrue(output.contains("maximum frame extracted at caller depth=1000"),output);
        }
        ClassWriter cw=ConstantProbes.table("review/LinkAsm",Opcodes.V21,Opcodes.ACC_PUBLIC,"T");
        var method=cw.visitMethod(Opcodes.ACC_STATIC,"g","(Lorg/objectweb/asm/ClassWriter;)Lorg/objectweb/asm/ClassVisitor;",null,null);
        method.visitCode();method.visitVarInsn(Opcodes.ALOAD,0);method.visitInsn(Opcodes.ARETURN);method.visitMaxs(0,0);method.visitEnd();
        ConstantProbes.readerOf(cw,"review/LinkAsm","T");
        ConstantsTest.refused(Map.of("review.LinkAsm",cw.toByteArray()),"review.LinkAsm#f()I","CLINIT_SIDE_EFFECT");
    }
}
