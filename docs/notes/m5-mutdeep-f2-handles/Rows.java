import java.nio.file.*;
import java.util.*;

/** Prints each handle row (open/openat/openat2 with O_PATH) and each row beneath a named prefix, with the kind TraceKinds gives it. */
public final class Rows {
    public static void main(String[] a) throws Exception {
        // record checkout scratch traces shared own [prefix...]
        var config=new TraceKinds.Config(NativeDomain.real(Path.of(a[1])),NativeDomain.real(Path.of(a[2])),NativeDomain.real(Path.of(a[3])),
                NativeDomain.real(Path.of(a[4])),Path.of(System.getProperty("java.home")).toRealPath(),null,List.of(),List.of(),
                List.of(NativeDomain.real(Path.of(a[5]))),Set.of(),List.of(),List.of(),Set.of(),"any");
        List<String> prefixes=List.of(a).subList(6,a.length);
        var seen=new TreeMap<String,Integer>();
        TraceRecord.scan(Path.of(a[0]),row -> {
            String real=row.real().toString();
            boolean handle=row.flags()>=0 && !row.call().startsWith("getdents") && (row.flags()&2097152)!=0;
            if(handle || prefixes.stream().anyMatch(real::startsWith))
                seen.merge(row.call()+"\t"+row.flags()+"\t"+(row.result()>=0 ? "ok" : Long.toString(row.result()))+"\t"+real+"\t"+row.type()+"\t"+TraceKinds.kind(row,config),1,Integer::sum);
        });
        seen.forEach((line,count) -> System.out.println(count+"\t"+line));
    }
}
