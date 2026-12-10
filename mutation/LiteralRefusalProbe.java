import java.io.*;
import java.lang.foreign.*;
import java.nio.file.*;

/** Б3's Java stand-in, compiled once by its named module case. */
public final class LiteralRefusalProbe {
    /** Б3: the note's 21 paths beneath a long-cwd literal, and its two X3 stops. */
    static void literalRefusal(Path root,String mode) throws Throwable {
        long component=NativeDomain.string("d".repeat(200)).address(),denied=NativeDomain.string("denied").address();
        NativeDomain.require(NativeDomain.call(80,NativeDomain.path(root).address()),"literal root chdir");
        for(int i=0;i<22;i++) {
            NativeDomain.require(NativeDomain.call(83,component,0700),"literal mkdir");
            NativeDomain.require(NativeDomain.call(80,component),"literal chdir");
        }
        NativeDomain.require(NativeDomain.call(83,denied,0000),"literal denied mkdir");
        long dirfd=NativeDomain.require(NativeDomain.call(257,-100,NativeDomain.string(".").address(),65536,0),"literal dirfd");
        long group=ProcessHandle.current().pid();
        System.out.println("literal-ready "+mode); System.out.flush();
        if(mode.startsWith("nodump-")) {
            NativeDomain.require(NativeDomain.call(157,4,0,0,0,0),"literal PR_SET_DUMPABLE");
            literalAttempt(mode.substring(7),dirfd,group);
        } else if(mode.startsWith("T-")) {
            var failure=new java.util.concurrent.atomic.AtomicReference<Throwable>();
            Thread worker=Thread.ofPlatform().start(() -> {
                try { literalAttempt(mode.substring(2),dirfd,group); } catch(Throwable e) { failure.set(e); }
            });
            worker.join(); if(failure.get()!=null) throw failure.get();
        } else literalAttempt(mode,dirfd,group);
        NativeDomain.close(dirfd);
        literalCleanup(root);
    }
    static void literalAttempt(String mode,long dirfd,long group) throws Throwable {
        long tid=NativeDomain.call(186);
        String path=switch(mode) {
            case "self-cwd" -> "/proc/self/cwd/denied/x";
            case "self-fd" -> "/proc/self/fd/"+dirfd+"/denied/x";
            case "pid-cwd" -> "/proc/"+group+"/cwd/denied/x";
            case "tid-cwd" -> "/proc/"+tid+"/cwd/denied/x";
            case "relative","dirfd" -> "denied/x";
            case "thread-self-cwd" -> "/proc/thread-self/cwd/denied/x";
            case "thread-self-fd" -> "/proc/thread-self/fd/"+dirfd+"/denied/x";
            case "task-cwd" -> "/proc/"+group+"/task/"+tid+"/cwd/denied/x";
            case "task-fd" -> "/proc/"+group+"/task/"+tid+"/fd/"+dirfd+"/denied/x";
            case "leader-task-cwd" -> "/proc/"+group+"/task/"+group+"/cwd/denied/x";
            case "tid-task-cwd" -> "/proc/"+tid+"/task/"+tid+"/cwd/denied/x";
            case "exe-beneath" -> "/proc/thread-self/exe/x";
            default -> throw new IOException("literal mode: "+mode);
        };
        try(var memory=Arena.ofConfined()) {
            long value=memory.allocateUtf8String(path).address();
            NativeTraceProbe.refused(NativeDomain.call(257,mode.equals("dirfd") ? dirfd : -100,value,0,0),mode.equals("exe-beneath") ? 20 : 13);
        }
        System.out.println("literal-refused "+mode);
    }
    /** Also runs outside the stopped tracer: every cleanup name is descriptor-relative. */
    static void literalCleanup(Path root) throws Throwable {
        NativeDomain.require(NativeDomain.call(80,NativeDomain.path(root).address()),"literal cleanup root");
        long component=NativeDomain.string("d".repeat(200)).address(),parent=NativeDomain.string("..").address(),denied=NativeDomain.string("denied").address();
        int depth=0;
        while(depth<22) {
            long result=NativeDomain.call(80,component);
            if(result<0) { if(NativeDomain.errno()==2) break; NativeDomain.require(result,"literal cleanup descend"); }
            depth++;
        }
        if(NativeDomain.call(90,denied,0700)<0 && NativeDomain.errno()!=2) throw new IOException("literal cleanup chmod");
        if(NativeDomain.call(263,-100,denied,512)<0 && NativeDomain.errno()!=2) throw new IOException("literal cleanup denied");
        for(int i=0;i<depth;i++) {
            NativeDomain.require(NativeDomain.call(80,parent),"literal cleanup parent");
            NativeDomain.require(NativeDomain.call(263,-100,component,512),"literal cleanup directory");
        }
    }
    public static void main(String[] args) {
        try {
            if(args[0].equals("driver")) {
                Path scratch=Path.of(args[1]);
                if(NativeTrace.tracerPid()!=0) throw new IOException("literal driver must run alone");
                for(int i=2;i<args.length;i++) {
                    String mode=args[i];
                    NativeTrace.main(new String[]{"--record",scratch.resolve("literal-"+mode+".trace").toString(),"--",
                            Path.of(System.getProperty("java.home"),"bin/java").toString(),"-Xint","--enable-preview","--enable-native-access=ALL-UNNAMED",
                            "-XX:-UsePerfData","--class-path",System.getProperty("java.class.path"),"LiteralRefusalProbe",scratch.resolve("literal-"+mode).toString(),mode});
                }
                return;
            }
            Path root=Path.of(args[0]);
            if(args.length==1) literalCleanup(root); else literalRefusal(root,args[1]);
        } catch(Throwable e) { System.err.println("STOP: literal stand-in: "+e); System.exit(2); }
    }
}
