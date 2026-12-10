import java.io.*;
import java.lang.foreign.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;

/**
 * M6-G7 round 1: the free observer's table read, judged against the kernel's x86-64 getdents64 and an independent decoder.
 * Compiled beside the probe's units (the branch's NativeTraceProbe, or a plant of it); package-private members are read directly.
 *
 *   Dents7 <scratch>
 *
 * D1 the two low mappings: the thunk r-xp (never writable), the arguments and buffer rw-p (never executable), both below 2 GiB, 4096 and
 *    65536+4096 bytes, made by the class's initialisation alone.
 * D2 one i386 read (RaceGetdents.read after raceTable's rewind) returns the same entries as one x86-64 getdents64 (217) of the same
 *    descriptor: /proc/self/fd byte for byte (with 40 more descriptors open), a scratch directory of 300 names of 1 to 40 bytes, and /.
 *    The entries are (d_ino, d_type, name), read by this file's own decoder; raceEntrySize walks the same offsets; the names equal
 *    Files.list's plus "." and "..". (d_off is printed, not compared: a hashed directory may give a compat call 32-bit positions.)
 * D3 the stops: a regular file (getdents64 ENOTDIR 20), a closed number (EBADF 9), a pipe (the rewind's ESPIPE 29), a negative
 *    descriptor or another buffer (outside the i386 ABI), each with the probe's own message; a read at the end gives 0, as x86-64's does.
 * D4 one read only: a directory whose table needs a second read (3000 names), and /proc/self/fd with 2900 more descriptors open,
 *    stop with "race fd table missing or exceeds one read"; never a partial table. 2000 names fit and are all returned.
 * D5 raceEntrySize on constructed records: a length of 0, 8 or 19, a length past the read, and fewer than 20 bytes left each stop.
 * Prints `ok <check>` per check, `FAIL <check>: <why>` otherwise; exit 1 on any FAIL.
 */
public final class Dents7 {
    static int failures;
    static void check(boolean ok,String what,String why) {
        if(ok) System.out.println("ok   "+what); else { System.out.println("FAIL "+what+": "+why); failures++; }
    }
    record Entry(long ino,int type,String name) {}
    /** Independent of the probe's decoder: d_ino at 0, d_off at 8, d_reclen at 16, d_type at 18, the name from 19 to its NUL. */
    static List<Entry> decode(MemorySegment bytes,long size,List<Long> offsets,List<Long> positions) {
        var out=new ArrayList<Entry>();
        for(long at=0;at<size;) {
            int length=Short.toUnsignedInt(bytes.get(ValueLayout.JAVA_SHORT_UNALIGNED,at+16));
            if(length<20 || at+length>size) throw new IllegalStateException("kernel record at "+at+" length "+length);
            long end=at+19; while(end<at+length && bytes.get(ValueLayout.JAVA_BYTE,end)!=0) end++;
            if(end==at+length) throw new IllegalStateException("kernel record at "+at+" has no NUL");
            byte[] name=bytes.asSlice(at+19,end-at-19).toArray(ValueLayout.JAVA_BYTE);
            out.add(new Entry(bytes.get(ValueLayout.JAVA_LONG_UNALIGNED,at),Byte.toUnsignedInt(bytes.get(ValueLayout.JAVA_BYTE,at+18)),
                    new String(name,StandardCharsets.UTF_8)));
            if(offsets!=null) offsets.add(at);
            if(positions!=null) positions.add(bytes.get(ValueLayout.JAVA_LONG_UNALIGNED,at+8));
            at+=length;
        }
        return out;
    }
    static long openDirectory(String path) throws Throwable {
        return NativeDomain.require(NativeDomain.call(2,NativeDomain.string(path).address(),65536|0x80000,0),"open "+path);
    }
    /** One x86-64 getdents64 of the whole table, after a rewind; the caller's buffer. */
    static long native64(long fd,MemorySegment buffer) throws Throwable {
        NativeDomain.require(NativeDomain.call(8,fd,0,0),"x86-64 rewind");
        return NativeDomain.require(NativeDomain.call(217,fd,buffer.address(),buffer.byteSize()),"x86-64 getdents64");
    }
    static String message(ThrowingRunnable action) {
        try { action.run(); return "<no stop>"; } catch(Throwable e) { return e.getClass().getSimpleName()+": "+e.getMessage(); }
    }
    interface ThrowingRunnable { void run() throws Throwable; }

    public static void main(String[] args) throws Throwable {
        Path scratch=Files.createDirectories(Path.of(args[0]).toAbsolutePath());
        var arena=Arena.ofConfined(); var buffer=arena.allocate(65536,8);

        // D1: the mappings, read from the kernel after the class's initialisation and nothing else of the probe.
        var entries=NativeTraceProbe.RaceGetdents.entries();
        long code=NativeTraceProbe.RaceGetdents.CODE, data=NativeTraceProbe.RaceGetdents.DATA;
        String codeLine=null, dataLine=null;
        for(String line:Files.readAllLines(Path.of("/proc/self/maps"))) {
            String[] range=line.split(" ")[0].split("-"); long from=Long.parseUnsignedLong(range[0],16), to=Long.parseUnsignedLong(range[1],16);
            if(from<=code && code<to) codeLine=line;
            if(from<=data && data<to) dataLine=line;
        }
        check(codeLine!=null && codeLine.split(" ")[1].equals("r-xp") && code+4096<=Long.parseUnsignedLong(codeLine.split(" ")[0].split("-")[1],16),
                "D1 the thunk's page is r-xp","maps "+codeLine);
        check(dataLine!=null && dataLine.split(" ")[1].equals("rw-p") && data+65536+4096<=Long.parseUnsignedLong(dataLine.split(" ")[0].split("-")[1],16),
                "D1 the arguments and buffer are rw-p","maps "+dataLine);
        check(code>0 && code+4096<=0x80000000L && data>0 && data+65536+4096<=0x80000000L,"D1 both mappings below 2 GiB",
                "code "+Long.toHexString(code)+" data "+Long.toHexString(data));
        check(entries.address()==data && entries.byteSize()==65536 && NativeTraceProbe.RaceGetdents.ARGUMENTS==data+65536,
                "D1 the buffer is the data mapping's first 64 KiB, the arguments after it","entries "+entries);
        check(code+4096<=data || data+65536+4096<=code,"D1 the two mappings are apart","code "+code+" data "+data);

        // D2: the same entries as x86-64's read.
        var held=new ArrayList<Long>();
        for(int i=0;i<40;i++) held.add(NativeDomain.require(NativeDomain.call(2,NativeDomain.string("/dev/null").address(),0,0),"open /dev/null"));
        Path names=Files.createDirectories(scratch.resolve("names"));
        for(int i=0;i<300;i++) Files.writeString(names.resolve("n"+"abcdefghijklmnopqrstuvwxyz0123456789ABCD".substring(0,i%40)+i),"");
        for(String dir:List.of("/proc/self/fd",names.toString(),"/")) try {
            long fd=openDirectory(dir);
            long before=native64(fd,buffer); byte[] first=buffer.asSlice(0,before).toArray(ValueLayout.JAVA_BYTE);
            long size=NativeTraceProbe.raceTable(fd,entries); byte[] compat=entries.asSlice(0,size).toArray(ValueLayout.JAVA_BYTE);
            long after=native64(fd,buffer); byte[] last=buffer.asSlice(0,after).toArray(ValueLayout.JAVA_BYTE);
            var offsets=new ArrayList<Long>(); var positions=new ArrayList<Long>(); var nativePositions=new ArrayList<Long>();
            var compatEntries=decode(MemorySegment.ofArray(compat),size,offsets,positions);
            var nativeEntries=decode(MemorySegment.ofArray(first),before,null,nativePositions);
            var walked=new ArrayList<Long>();
            for(long at=0;at<size;at+=NativeTraceProbe.raceEntrySize(entries,at,size)) walked.add(at);
            boolean stable=Arrays.equals(first,last);
            check(stable,"D2 "+dir+": the table is the same before and after (x86-64 reads)","it changed while read");
            check(compatEntries.equals(nativeEntries),"D2 "+dir+": the i386 read gives x86-64's entries ("+compatEntries.size()+")",
                    "i386 "+compatEntries+"\nx86-64 "+nativeEntries);
            if(dir.startsWith("/proc/")) check(Arrays.equals(compat,first),"D2 "+dir+": byte for byte","the bytes differ");
            else System.out.println("     "+dir+": d_off "+(positions.equals(nativePositions) ? "equal" : "differs (compat positions)"));
            check(walked.equals(offsets),"D2 "+dir+": raceEntrySize walks the kernel's records","walked "+walked+" kernel "+offsets);
            var listed=new TreeSet<String>(List.of(".",".."));
            if(dir.startsWith("/proc/")) { for(String e:new File("/proc/self/fd").list()) listed.add(e); }
            else try(var s=Files.list(Path.of(dir))) { s.forEach(p -> listed.add(p.getFileName().toString())); }
            var got=new TreeSet<String>(); compatEntries.forEach(e -> got.add(e.name()));
            // Files.list of /proc/self/fd opens one more descriptor for its own listing: that one name may be extra there.
            if(dir.startsWith("/proc/")) {
                var extra=new TreeSet<>(listed); extra.removeAll(got);
                check(listed.containsAll(got) && extra.size()<=1,"D2 "+dir+": the names are the table's","listed "+listed+" read "+got);
            }
            else check(got.equals(listed),"D2 "+dir+": the names are Files.list's plus . and ..","listed "+listed.size()+" read "+got.size());
            NativeDomain.close(fd);
        } catch(IOException|IllegalStateException e) { check(false,"D2 "+dir+": the i386 read gives x86-64's entries",e.toString()); }

        // D3: the stops, by the probe's own messages.
        Path file=Files.writeString(scratch.resolve("file"),"x");
        long regular=NativeDomain.require(NativeDomain.call(2,NativeDomain.path(file).address(),0,0),"open file");
        check(message(() -> NativeTraceProbe.raceTable(regular,entries)).equals("IOException: race getdents64: errno 20"),
                "D3 a regular file: getdents64 ENOTDIR",message(() -> NativeTraceProbe.raceTable(regular,entries)));
        long closed=NativeDomain.require(NativeDomain.call(2,NativeDomain.string("/dev/null").address(),0,0),"open"); NativeDomain.close(closed);
        check(message(() -> NativeTraceProbe.RaceGetdents.read(closed,entries)).equals("IOException: race getdents64: errno 9"),
                "D3 a closed number: getdents64 EBADF",message(() -> NativeTraceProbe.RaceGetdents.read(closed,entries)));
        check(message(() -> NativeTraceProbe.raceTable(closed,entries)).equals("IOException: race table rewind: errno 9"),
                "D3 a closed number: the rewind EBADF first",message(() -> NativeTraceProbe.raceTable(closed,entries)));
        var pair=arena.allocate(8,4); NativeDomain.require(NativeDomain.call(22,pair.address()),"pipe");
        long pipe=pair.get(ValueLayout.JAVA_INT,0);
        check(message(() -> NativeTraceProbe.raceTable(pipe,entries)).equals("IOException: race table rewind: errno 29"),
                "D3 a pipe: the rewind ESPIPE",message(() -> NativeTraceProbe.raceTable(pipe,entries)));
        check(message(() -> NativeTraceProbe.RaceGetdents.read(-1,entries)).equals("IOException: race getdents64 arguments outside i386 ABI"),
                "D3 a negative descriptor is refused before the call",message(() -> NativeTraceProbe.RaceGetdents.read(-1,entries)));
        check(message(() -> NativeTraceProbe.RaceGetdents.read(openDirectory("/"),buffer)).equals("IOException: race getdents64 arguments outside i386 ABI"),
                "D3 another buffer is refused before the call",message(() -> NativeTraceProbe.RaceGetdents.read(openDirectory("/"),buffer)));
        long root=openDirectory("/"); NativeTraceProbe.raceTable(root,entries);
        long again=NativeTraceProbe.RaceGetdents.read(root,entries), x86end=NativeDomain.call(217,root,buffer.address(),buffer.byteSize());
        check(again==0 && x86end==0,"D3 a read at the end gives 0 (i386 and x86-64)","i386 "+again+" x86-64 "+x86end);

        // D4: one read only.
        Path many=Files.createDirectories(scratch.resolve("many")), fits=Files.createDirectories(scratch.resolve("fits"));
        for(int i=0;i<3000;i++) Files.writeString(many.resolve(String.format("e%04d",i)),"");
        for(int i=0;i<2000;i++) Files.writeString(fits.resolve(String.format("e%04d",i)),"");
        long manyFd=openDirectory(many.toString()), fitsFd=openDirectory(fits.toString());
        check(message(() -> NativeTraceProbe.raceTable(manyFd,entries)).equals("IOException: race fd table missing or exceeds one read"),
                "D4 3000 names: a stop, not a partial table",message(() -> NativeTraceProbe.raceTable(manyFd,entries)));
        long fitSize=NativeTraceProbe.raceTable(fitsFd,entries);
        check(decode(entries,fitSize,null,null).size()==2002,"D4 2000 names fit in one read, all returned","read "+decode(entries,fitSize,null,null).size());
        var table=new ArrayList<Long>();
        for(int i=0;i<2900;i++) table.add(NativeDomain.require(NativeDomain.call(2,NativeDomain.string("/dev/null").address(),0,0),"open /dev/null"));
        long fdDir=openDirectory("/proc/self/fd");
        check(message(() -> NativeTraceProbe.raceTable(fdDir,entries)).equals("IOException: race fd table missing or exceeds one read"),
                "D4 /proc/self/fd with 2900 more descriptors: a stop",message(() -> NativeTraceProbe.raceTable(fdDir,entries)));
        for(long d:table) NativeDomain.close(d);
        check(decode(entries,NativeTraceProbe.raceTable(fdDir,entries),null,null).size()<100,"D4 the same table after their close fits again","");

        // D5: the decoder on constructed records.
        var made=arena.allocate(64,8);
        for(int length:new int[]{0,8,19,48,65}) {
            made.fill((byte)0); made.set(ValueLayout.JAVA_SHORT_UNALIGNED,16,(short)length);
            String got=message(() -> NativeTraceProbe.raceEntrySize(made,0,40));
            check(got.equals("IOException: race fd table invalid entry length"),"D5 a record of length "+length+" in a 40-byte read stops",got);
        }
        made.set(ValueLayout.JAVA_SHORT_UNALIGNED,16,(short)24);
        String valid=message(() -> { if(NativeTraceProbe.raceEntrySize(made,0,40)!=24) throw new IOException("not 24"); });
        check(valid.equals("<no stop>"),"D5 a record of length 24 in a 40-byte read is 24",valid);
        check(message(() -> NativeTraceProbe.raceEntrySize(made,24,40)).equals("IOException: race fd table truncated entry"),
                "D5 16 bytes left: a truncated record stops",message(() -> NativeTraceProbe.raceEntrySize(made,24,40)));

        for(long d:held) NativeDomain.close(d);
        System.out.println(failures==0 ? "Dents7: all ok" : "Dents7: "+failures+" FAIL");
        System.exit(failures==0 ? 0 : 1);
    }
}
