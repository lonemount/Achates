import java.io.*;
import java.util.*;

/** Storm3 <storms> <seconds>: the guard's stallReport on snapshots of shells that fork /bin/true without pause. */
class Storm3 {
    public static void main(String[] args) throws Exception {
        int storms=Integer.parseInt(args[0]); long end=System.nanoTime()+Long.parseLong(args[1])*1_000_000_000L;
        var shells=new ArrayList<Process>();
        for(int i=0;i<storms;i++) shells.add(new ProcessBuilder("/bin/sh","-c","while :; do /bin/true; done").start());
        int calls=0,escaped=0,unlisted=0; String first=null;
        try {
            while(System.nanoTime()<end) {
                var snapshot=new ArrayList<ProcessHandle>();
                for(Process shell:shells) { snapshot.add(shell.toHandle()); shell.descendants().filter(ProcessHandle::isAlive).forEach(snapshot::add); }
                calls++;
                try {
                    String report=Guard3.stallReport(snapshot,new ByteArrayOutputStream());
                    for(ProcessHandle p:snapshot) if(!report.contains("pid="+p.pid()+" ")) unlisted++;
                } catch(RuntimeException e) { escaped++; if(first==null) first=e.toString(); }
            }
        } finally { for(Process shell:shells) { shell.descendants().forEach(ProcessHandle::destroyForcibly); shell.destroyForcibly(); } }
        System.out.println("calls "+calls+" escaped "+escaped+" unlisted "+unlisted+(first==null ? "" : " first: "+first));
    }
}
