import java.lang.foreign.*;
import java.util.*;
/**
 * M6-G7 round 1, a measurement for --deep (never a condition, Ξ1): the cost of one spin of the branch's free observer (raceTable's rewind
 * and i386 read, the decoder, the initial-table skip, readlinkat of each entry outside it), against one predicted readlinkat (the
 * method before C1-S5-f1), in this JVM. Run it with the target's -Xint to see the spin the race window is matched against.
 *
 *   Spin7 <spins>
 */
public final class Spin7 {
    public static void main(String[] a) throws Throwable {
        long directory=NativeDomain.require(NativeDomain.call(2,NativeDomain.string("/proc/self/fd").address(),65536,0),"open");
        var arena=Arena.ofConfined(); var buffer=arena.allocate(65536,1); var entries=NativeTraceProbe.RaceGetdents.entries();
        var initial=new HashSet<Long>(); long size=NativeTraceProbe.raceTable(directory,entries);
        for(long o=0;o<size;o+=NativeTraceProbe.raceEntrySize(entries,o,size)) initial.add(entries.get(ValueLayout.JAVA_LONG,o));
        byte[] expected="/nonexistent/marker/path/of/sixty/bytes/aaaaaaaaaaaaaaaaaaaaaaa".getBytes();
        var name=arena.allocateUtf8String("7");
        int n=Integer.parseInt(a[0]);
        for(int round=0;round<2;round++) {
            long t0=System.nanoTime();
            for(int i=0;i<n;i++) {
                size=NativeTraceProbe.raceTable(directory,entries);
                for(long o=0;o<size;o+=NativeTraceProbe.raceEntrySize(entries,o,size)) {
                    if(initial.contains(entries.get(ValueLayout.JAVA_LONG,o))) continue;
                    long r=NativeDomain.call(267,directory,entries.address()+o+19,buffer.address(),buffer.byteSize());
                    if(r==expected.length && Arrays.equals(expected,buffer.asSlice(0,r).toArray(ValueLayout.JAVA_BYTE))) break;
                }
            }
            long t1=System.nanoTime();
            for(int i=0;i<n;i++) {
                long r=NativeDomain.call(267,directory,name.address(),buffer.address(),buffer.byteSize());
                if(r==expected.length && Arrays.equals(expected,buffer.asSlice(0,r).toArray(ValueLayout.JAVA_BYTE))) break;
            }
            long t2=System.nanoTime();
            long t3=System.nanoTime();
            for(int i=0;i<n;i++) { NativeDomain.call(8,directory,0,0); NativeTraceProbe.RaceGetdents.read(directory,entries); }
            long t4=System.nanoTime();
            System.out.printf("entries %d  spin %.1f us  predicted link %.1f us  rewind+read only %.1f us%n",
                initial.size(),(t1-t0)/1e3/n,(t2-t1)/1e3/n,(t4-t3)/1e3/n);
        }
    }
}
