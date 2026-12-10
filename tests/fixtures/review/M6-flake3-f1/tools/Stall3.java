import java.io.*;
import java.nio.file.*;
import java.util.*;
import java.util.concurrent.TimeUnit;
import java.util.regex.*;

/** Stall3 <scratch> <command words...>: the command under the test's own guard (Guard3.run, taken verbatim by extract.py).
 *  Prints `completed exit N` and the output when the command ends by itself; else `guard after <ms> ms`, the guard's report
 *  whole, then `gone <pid>` or `alive <pid>` for each pid the report lists, 5 s after the guard's cleanup. */
class Stall3 {
    public static void main(String[] args) throws Exception {
        var guard=new Guard3(); guard.scratch=Path.of(args[0]);
        long start=System.nanoTime();
        String report;
        try {
            var result=guard.run(List.of(args).subList(1,args.length));
            System.out.println("completed exit "+result.exit()); System.out.print(result.text()); return;
        } catch(IOException e) { report=e.getMessage(); }
        System.out.println("guard after "+(System.nanoTime()-start)/1_000_000+" ms");
        System.out.println(report);
        var pids=new LinkedHashSet<Long>();
        Matcher listed=Pattern.compile("(?m)^pid=([0-9]+) ").matcher(report.substring(report.lastIndexOf("process tasks before cleanup:\n")));
        while(listed.find()) pids.add(Long.parseLong(listed.group(1)));
        for(long pid:pids) {
            var process=ProcessHandle.of(pid);
            boolean gone=true;
            if(process.isPresent()) try { process.get().onExit().get(5,TimeUnit.SECONDS); } catch(java.util.concurrent.TimeoutException t) { gone=false; }
            System.out.println((gone ? "gone " : "alive ")+pid);
        }
    }
}
