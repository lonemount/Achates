import java.nio.file.*;
import java.util.*;

/** Measurement stand-ins, not Gradle module tests: twentieth-note rows on PhaseCosts' own listing. */
public final class HomePlants {
 static Path home=Path.of(System.getProperty("user.home")), scratch;
 static String vendor;
 static void clean() throws Exception {
  for(String name:List.of("zh-plant-top","zh-plant-file","zh-plant-mode","zh-plant-dir/a/b",
    "."+vendor+"/zh-plant-agent","."+vendor+"/zh-session",".codex/zh-session")) Files.deleteIfExists(home.resolve(name));
  Files.deleteIfExists(home.resolve("zh-plant-dir/a")); Files.deleteIfExists(home.resolve("zh-plant-dir"));
 }
 static void run(String id,String v,String mode,String session,boolean expected) throws Exception {
  clean();
  Path record=Files.createDirectory(scratch.resolve(id)); PhaseCosts.record=record; PhaseCosts.vendor=v;
  if(mode.equals("deep")) Files.createDirectories(home.resolve("zh-plant-dir/a"));
  if(mode.equals("inplace") || mode.equals("mode")) {
   Path file=home.resolve(mode.equals("mode")?"zh-plant-mode":"zh-plant-file");
   Files.writeString(file,"abcd"); Files.setPosixFilePermissions(file,java.nio.file.attribute.PosixFilePermissions.fromString("rw-r--r--"));
   Files.setLastModifiedTime(file,java.nio.file.attribute.FileTime.from(java.time.Instant.parse("2026-01-01T00:00:00Z")));
   if(mode.equals("mode")) Thread.sleep(100); // probe's separation from the setup's ctime
  }
  PhaseCosts.home("passwd-home-before-MC2");
  var process=new ProcessBuilder(Path.of(System.getProperty("java.home"),"bin/java").toString(),"-XX:-UsePerfData",
    "-cp",System.getProperty("java.class.path"),"Plant",mode,v).directory(record.toFile()).inheritIO();
  process.environment().clear(); process.environment().putAll(Map.of("PATH","/usr/local/bin:/usr/bin:/bin",
    "HOME",scratch.resolve("home").toString(),"TMPDIR",scratch.resolve("tmp").toString()));
  if(process.start().waitFor()!=0) throw new IllegalStateException("stand-in failed");
  if(session!=null) Files.writeString(home.resolve(session),"s\n",StandardOpenOption.CREATE,StandardOpenOption.APPEND);
  PhaseCosts.home("passwd-home-after-MC2");
  boolean equal=PhaseCosts.sameHome();
  System.out.println(id+" expected="+(expected?"equal":"red")+" actual="+(equal?"equal":"red"));
  if(equal!=expected) throw new IllegalStateException(id+" wrong outcome");
 }
 public static void main(String[] args) throws Exception {
  scratch=Path.of(args[0]); vendor=args[1];
  if(!vendor.matches("[a-z][a-z0-9-]*")) throw new IllegalArgumentException("plant session requires its vendor word");
  for(String name:List.of("zh-plant-top","zh-plant-file","zh-plant-mode","zh-plant-dir",
    "."+vendor+"/zh-plant-agent","."+vendor+"/zh-session",".codex/zh-session"))
   if(Files.exists(home.resolve(name),LinkOption.NOFOLLOW_LINKS)) throw new IllegalStateException("plant path already exists: "+name);
  Files.createDirectory(scratch.resolve("home")); Files.createDirectory(scratch.resolve("tmp"));
  try {
   run("zh0",vendor,"none",null,true);
   run("zh1",vendor,"top",null,false);
   run("zh2",vendor,"deep",null,false);
   run("zh3",vendor,"inplace",null,false);
   run("zh8",vendor,"mode",null,false);
   run("zh4",vendor,"none","."+vendor+"/zh-session",true);
   run("zh5","codex","none",".codex/zh-session",true);
   run("zh6",vendor,"agent",null,true);
   run("zh7","","none","."+vendor+"/zh-session",false);
  } finally { clean(); }
  System.out.println("home plants PASS");
 }
}
