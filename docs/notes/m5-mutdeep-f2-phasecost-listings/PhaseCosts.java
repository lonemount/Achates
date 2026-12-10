import java.io.*;
import java.nio.file.*;
import java.security.*;
import java.util.*;
public final class PhaseCosts {
 static Path record;
 static String vendor;
 static long cpu() throws IOException {
  for(String line:Files.readAllLines(Path.of("/sys/fs/cgroup/cpu.stat"))) if(line.startsWith("usage_usec ")) return Long.parseLong(line.substring(11));
  throw new IOException("no container CPU");
 }
 interface Work { void run() throws Exception; }
 static void measure(String label,Work work) throws Exception {
  long wall=System.nanoTime(),start=cpu();
  work.run();
  String row=String.format(Locale.ROOT,"%s\t%.6f\t%.6f%n",label,(System.nanoTime()-wall)/1e9,(cpu()-start)/1e6);
  Files.writeString(record.resolve("times.tsv"),row,StandardOpenOption.CREATE,StandardOpenOption.APPEND); System.out.print(row); System.out.flush();
 }
 static void output(String label,RunCatalog.Result result) throws IOException {
  Files.writeString(record.resolve(label+".stdout"),result.stdout()); Files.writeString(record.resolve(label+".stderr"),result.stderr());
  System.out.println(label+" exit "+result.exit()); System.out.flush();
  if(result.exit()!=0) throw new IOException(label+" failed: "+result.out());
 }
 static void cold(String label,Path root,boolean copy) throws Exception {
  measure(label,()->{
   if(copy) RunCatalog.copyLean(root);
   var words=RunCatalog.buildCommand(RunCatalog.installedCli().resolve("bin/achates").toString(),root.toString(),List.of("AchatesExec","conformance"));
   Files.write(record.resolve(label+".words"),words);
   output(label,RunCatalog.hiddenBuild(root,List.of("AchatesExec","conformance"),900));
  });
 }
 static void home(String label) throws IOException {
  Path home=Path.of(System.getProperty("user.home"));
  var rows=new ArrayList<String>();
  var omitted=new TreeSet<String>();
  Files.walkFileTree(home,new SimpleFileVisitor<Path>() {
   boolean left(Path path) {
    String name=path.getFileName().toString();
    boolean skip=home.equals(path.getParent()) && !vendor.isEmpty()
      && (name.equals("."+vendor) || name.startsWith("."+vendor+"."));
    if(skip) omitted.add(name);
    return skip;
   }
   void add(Path path,java.nio.file.attribute.BasicFileAttributes attributes) throws IOException {
    var unix=Files.readAttributes(path,"unix:mode,ctime",LinkOption.NOFOLLOW_LINKS);
    String kind=attributes.isSymbolicLink()?"link":attributes.isDirectory()?"directory":attributes.isRegularFile()?"file":"other";
    rows.add(home.relativize(path)+"\t"+kind+"\t"+attributes.size()+"\t"
      +Integer.toOctalString((Integer)unix.get("mode"))+"\t"+attributes.lastModifiedTime().toInstant()+"\t"+unix.get("ctime"));
   }
   @Override public FileVisitResult preVisitDirectory(Path path,java.nio.file.attribute.BasicFileAttributes attributes) throws IOException {
    if(path.equals(home)) return FileVisitResult.CONTINUE;
    if(left(path)) return FileVisitResult.SKIP_SUBTREE;
    add(path,attributes); return FileVisitResult.CONTINUE;
   }
   @Override public FileVisitResult visitFile(Path path,java.nio.file.attribute.BasicFileAttributes attributes) throws IOException {
    if(!left(path)) add(path,attributes);
    return FileVisitResult.CONTINUE;
   }
   @Override public FileVisitResult visitFileFailed(Path path,IOException failure) throws IOException {
    if(left(path)) return FileVisitResult.CONTINUE;
    throw failure;
   }
  });
  Collections.sort(rows);
  Files.write(record.resolve(label),rows);
  System.out.println(label+" ACHATES_VENDOR=<"+vendor+"> left out "+omitted);
 }
 static boolean sameHome() throws IOException {
  var before=Files.readAllLines(record.resolve("passwd-home-before-MC2"));
  var after=Files.readAllLines(record.resolve("passwd-home-after-MC2"));
  if(before.equals(after)) { System.out.println("S6 equal ("+before.size()+" entries)"); return true; }
  System.out.println("S6 red");
  var oldRows=new TreeSet<>(before); var newRows=new TreeSet<>(after);
  for(String row:oldRows) if(!newRows.contains(row)) System.out.println("- "+row);
  for(String row:newRows) if(!oldRows.contains(row)) System.out.println("+ "+row);
  return false;
 }
 public static void main(String[] args) throws Exception {
  vendor=args[3];
  if(!vendor.isEmpty() && !vendor.matches("[a-z][a-z0-9-]*")) {
   System.err.println("STOP: vendor is not a word: <"+vendor+">"); System.exit(2);
  }
  Path repo=Path.of(args[0]); record=Path.of(args[1]);
  RunCatalog.root=repo; RunCatalog.scratch=Files.createDirectory(record.resolve("work"));
  RunCatalog.resultStore=Files.createDirectory(record.resolve("store")); RunCatalog.toolchains=Path.of(args[2]);
  RunCatalog.launchValues=Map.copyOf(System.getenv()); RunCatalog.validateEnvironment(RunCatalog.launchValues);
  RunCatalog.sourceDigest=HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(Files.readAllBytes(repo.resolve("mutation/RunCatalog.java"))));
  // Time the same snapshot API alone, with the same complete listing, independently of phase A's other work.
  var listing=new ArrayList<String>();
  var listed=RunCatalog.run(repo,List.of("git","ls-files","-z","-co","--exclude-standard"),RunCatalog.localEnvironment(),120);
  if(listed.exit()!=0) throw new IOException("snapshot cost listing failed");
  for(String path:listed.stdout().split("\0")) if(!path.isEmpty()) listing.add(path);
  measure("phase-A",()->RunCatalog.phaseA("mutation/catalog.toml",null));
  measure("snapshot-alone",()->RunCatalog.freezeInputs(repo,Path.of("frontend/cli/build/install/achates"),listing,record.resolve("snapshot-alone")));
  List<Path> jars; try(var files=Files.list(RunCatalog.installedCli().resolve("lib"))) { jars=files.filter(p->p.toString().endsWith(".jar")).sorted().toList(); }
  measure("shared-cli-jars-read",()->System.out.println("jar entries "+RunCatalog.readJars(jars).size()));
  RunCatalog.cases=RunCatalog.root.resolve("conformance/cases");
  try(var files=Files.list(RunCatalog.cases)) { files.map(p->p.getFileName().toString()).filter(n->n.endsWith(".case")).forEach(n->RunCatalog.caseOps.add(n.substring(0,n.length()-5))); }
  var all=RunCatalog.parse(Files.readString(RunCatalog.root.resolve("mutation/catalog.toml")));
  var runtime=RunCatalog.select(all,"runtime","rt-ishl-mask6");
  var rewrite=RunCatalog.select(all,"structure","ir-break-outer");
  var java=RunCatalog.select(all,"lift","lift-icmp-operands-swapped");
  cold("cold-control",RunCatalog.scratch.resolve("control/root"),false);
  Path r=RunCatalog.scratch.resolve("m/rt-ishl-mask6/root"); RunCatalog.copyLean(r); RunCatalog.apply(r.resolve("lean"),runtime.getFirst());
  cold("cold-replace-def",r,false);
  cold("cold-rewrite",RunCatalog.scratch.resolve("m/ir-break-outer/root"),true);
  cold("cold-java-patch",RunCatalog.scratch.resolve("m/lift-icmp-operands-swapped/root"),true);
  measure("cold-equivalence",()->{RunCatalog.equivalenceControl();});
  Path check=Files.createDirectories(RunCatalog.scratch.resolve("m/C8")).resolve("Probe.lean");
  Files.writeString(check,"import AchatesExec\ntheorem probe7 : True := True.intro\n#print axioms probe7\n");
  Path equiv=RunCatalog.scratch.resolve("shared/equiv");
  var words=List.of(RunCatalog.installedCli().resolve("bin/achates").toString(),"mutation-tool","--root",equiv.toString(),"--check",check.toString());
  Files.write(record.resolve("C8.words"),words);
  measure("C8",()->output("C8",RunCatalog.run(equiv.resolve("lean"),words,RunCatalog.commandEnvironment(check.getParent()),1800)));
  measure("fixture-build",()->output("fixtures",RunCatalog.buildFixtures()));
  var selected=new ArrayList<RunCatalog.Mutant>(); selected.addAll(runtime); selected.addAll(rewrite); selected.addAll(java);
  measure("prepare-plants",()->RunCatalog.preparePlants(selected));
  home("passwd-home-before-MC2");
  var rr=new ArrayList<RunCatalog.Mutant>(); rr.addAll(runtime); rr.addAll(rewrite);
  measure("MC2-runtime-rewrite",()->RunCatalog.standins(rr));
  measure("MC2-java-patch",()->RunCatalog.standins(java));
  home("passwd-home-after-MC2");
  if(!sameHome()) { System.exit(1); }
  System.out.println("item 18 measurements PASS");
 }
}
