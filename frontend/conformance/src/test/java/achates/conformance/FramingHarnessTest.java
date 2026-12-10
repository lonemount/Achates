package achates.conformance;

import static org.junit.jupiter.api.Assertions.*;
import java.io.File;
import java.nio.file.*;
import java.util.*;
import java.util.concurrent.TimeUnit;
import javax.tools.ToolProvider;
import achates.verify.MemoCache;
import achates.verify.Profile;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/** P7b/P8b end to end: plant Conf.run, use the real Harness cache, inspect stored ground truth. */
@Tag("fast")
@Tag("solo")
class FramingHarnessTest {
  @ParameterizedTest @ValueSource(strings={"warning","print"})
  void aConformanceStoreNeverRetainsShiftedGroundTruth(String mode)throws Exception {
    Path root=Path.of("").toAbsolutePath();while(!Files.exists(root.resolve("versions.toml")))root=root.getParent();
    Path tmp=Files.createTempDirectory(Files.createDirectories(root.resolve("build/m6-p1-f1/part7b/harness")),mode);
    Path overlay=Files.createDirectory(tmp.resolve("overlay"));
    Path origin=Path.of(Harness.class.getProtectionDomain().getCodeSource().getLocation().toURI());
    if(Files.isDirectory(origin))try(var paths=Files.walk(origin)){for(Path f:paths.toList()){
      Path to=overlay.resolve(origin.relativize(f));if(Files.isDirectory(f))Files.createDirectories(to);else Files.copy(f,to);
    }}else try(var zip=new java.util.zip.ZipFile(origin.toFile())){for(var entry:java.util.Collections.list(zip.entries())){
      Path to=overlay.resolve(entry.getName());if(entry.isDirectory())Files.createDirectories(to);else{Files.createDirectories(to.getParent());try(var in=zip.getInputStream(entry)){Files.copy(in,to);}}
    }}
    String source=Files.readString(Path.of(System.getProperty("achates.frame.batch.source")));
    String entry="public static void main(String[] args) throws Exception {";
    source=source.replace(entry,entry+"""
        // Test-only plant, after Harness's Instruction.write and before the product batch evaluates any row.
        var writer = new org.objectweb.asm.ClassWriter(0);
        writer.visit(org.objectweb.asm.Opcodes.V21, org.objectweb.asm.Opcodes.ACC_PUBLIC, "Conf", null, "java/lang/Object", null);
        var method = writer.visitMethod(org.objectweb.asm.Opcodes.ACC_PUBLIC | org.objectweb.asm.Opcodes.ACC_STATIC, "run", "(II)I", null, null);
        method.visitCode();
        method.visitMethodInsn(org.objectweb.asm.Opcodes.INVOKESTATIC, "achates/conformance/JvmBatch$Foreign", "emit", "()V", false);
        method.visitVarInsn(org.objectweb.asm.Opcodes.ILOAD,0);method.visitVarInsn(org.objectweb.asm.Opcodes.ILOAD,1);
        method.visitInsn(org.objectweb.asm.Opcodes.IADD);method.visitInsn(org.objectweb.asm.Opcodes.IRETURN);method.visitMaxs(2,2);method.visitEnd();writer.visitEnd();
        java.nio.file.Files.write(java.nio.file.Path.of(args[1],"Conf.class"),writer.toByteArray());
        """);
    int end=source.lastIndexOf('}');
    String effect=mode.equals("warning") ? "try{new Thread(null,()->{},\"w\",1L<<47).start();}catch(OutOfMemoryError e){}" :
        "System.out.println(achates.value.ValueCodec.encodeOutcome(new achates.value.Outcome.Ok(new achates.value.Value.Int(99),java.util.List.of())));";
    source=source.substring(0,end)+"public static class Foreign { static int calls; public static void emit(){if(++calls==2){"+effect+"}} }\n"+source.substring(end);
    Path sourcePath=Files.writeString(tmp.resolve("JvmBatch.java"),source);
    List<String> cp=new ArrayList<>(List.of(overlay.toString(),System.getProperty("java.class.path")));
    assertEquals(0,ToolProvider.getSystemJavaCompiler().run(null,null,null,"--release","21","-cp",String.join(File.pathSeparator,cp),"-d",overlay.toString(),sourcePath.toString()));
    LakeTree.plant(root,tmp);
    Files.writeString(tmp.resolve("iadd.case"),"format: achates-conformance/0.1\nop: iadd\noperands: int int\nedge.0: 1 2 3 4 5\nedge.1: 1 2 3 4 5\nrow: 1 1\nrow: 2 2\nrow: 3 3\nrow: 4 4\nrow: 5 5\n");
    // The comparison need not pass: inspect truth independently of the model's diagnostic.
    Path runner=Files.writeString(tmp.resolve("runner"),"#!/bin/sh\nwhile IFS= read -r row; do echo '{\"v\":\"achates-value/0.1\",\"ok\":0,\"post\":[]}'; done\n");
    Files.setPosixFilePermissions(runner,java.nio.file.attribute.PosixFilePermissions.fromString("rwx------"));
    var child=new ProcessBuilder(Path.of(System.getProperty("java.home"),"bin/java").toString(),"-Xmx512m","-XX:TieredStopAtLevel=1","-XX:+UseSerialGC","-cp",String.join(File.pathSeparator,cp),Probe.class.getName(),tmp.toString()).redirectErrorStream(true).redirectOutput(tmp.resolve("log").toFile());
    child.environment().put("ACHATES_CACHE",tmp.resolve("image-store").toString());
    Process process=child.start();try{
      assertTrue(process.waitFor(60,TimeUnit.SECONDS));assertEquals(0,process.exitValue(),Files.readString(tmp.resolve("log")));
    }finally{process.descendants().forEach(ProcessHandle::destroyForcibly);process.destroyForcibly();}
  }
  public static final class Probe {
    public static void main(String[] args)throws Exception {
      Path tmp=Path.of(args[0]);var cache=new MemoCache(tmp.resolve("results"));
      var config=new Harness.Config(tmp,tmp,Path.of(System.getProperty("java.home")),Profile.SMOKE,7,cache,2000,5000,1,tmp.resolve("runner"),List.of());
      var harness=new Harness(config);
      var result=harness.runOperation("iadd");
      assertEquals(0,result.crashes(),result.toString());
      // Ground truth format starts with elapsed millis; every following line must belong to that row.
      var rows=Rows.of(CaseReader.read(tmp.resolve("iadd.case")).file().orElseThrow(),Profile.SMOKE,7);
      List<String> expected=new ArrayList<>();
      for(var row:rows.rows())expected.add(achates.value.ValueCodec.encodeOutcome(new achates.value.Outcome.Ok(new achates.value.Value.Int((int)(row[0]+row[1])),List.of())));
      List<String> truth=null;
      try(var files=Files.walk(tmp.resolve("results"))){for(Path f:files.filter(Files::isRegularFile).toList()){
        String bytes=Files.readString(f);String[] lines=bytes.split("\n");
        if(lines.length>1 && lines[0].matches("[0-9]+"))truth=List.of(lines).subList(1,lines.length);
      }}
      assertNotNull(truth,"ground truth written");assertEquals(expected,truth);
      var replay=new Harness(config).runOperation("iadd");assertTrue(replay.cached(),replay.toString());
      System.out.println("own ground truth, replayed: "+truth.size()+" rows");
    }
  }
}
