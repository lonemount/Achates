// SPDX-License-Identifier: Apache-2.0
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import java.lang.foreign.*;
import java.lang.invoke.MethodHandle;
import java.nio.file.*;
import java.io.*;
import java.util.*;

/** Read the pinned policy; exercise Linux x86 syscall refusals with inert arguments. */
public final class PolicyProbe {
    static final String[] CAPS = {"CHOWN","DAC_OVERRIDE","DAC_READ_SEARCH","FOWNER","FSETID",
        "KILL","SETGID","SETUID","SETPCAP","LINUX_IMMUTABLE","NET_BIND_SERVICE","NET_BROADCAST",
        "NET_ADMIN","NET_RAW","IPC_LOCK","IPC_OWNER","SYS_MODULE","SYS_RAWIO","SYS_CHROOT",
        "SYS_PTRACE","SYS_PACCT","SYS_ADMIN","SYS_BOOT","SYS_NICE","SYS_RESOURCE","SYS_TIME",
        "SYS_TTY_CONFIG","MKNOD","LEASE","AUDIT_WRITE","AUDIT_CONTROL","SETFCAP","MAC_OVERRIDE",
        "MAC_ADMIN","SYSLOG","WAKE_ALARM","BLOCK_SUSPEND","AUDIT_READ","PERFMON","BPF","CHECKPOINT_RESTORE"};
    static final Set<String> CHANGED = Set.of("clone","clone3","unshare","setns","mount","umount2","pivot_root");
    static long bounding;
    static final Linker LINKER = Linker.nativeLinker();
    static final MethodHandle SYSCALL = LINKER.downcallHandle(
        LINKER.defaultLookup().find("syscall").orElseThrow(),
        FunctionDescriptor.of(ValueLayout.JAVA_LONG, ValueLayout.JAVA_LONG,
            ValueLayout.JAVA_LONG, ValueLayout.JAVA_LONG, ValueLayout.JAVA_LONG,
            ValueLayout.JAVA_LONG, ValueLayout.JAVA_LONG, ValueLayout.JAVA_LONG),
        Linker.Option.firstVariadicArg(1), Linker.Option.captureCallState("errno"));
    record Result(long value, int errno) {}
    static Result call(long nr, long... args) throws Throwable {
        long[] a = new long[6];
        System.arraycopy(args, 0, a, 0, args.length);
        try (Arena arena = Arena.ofConfined()) {
            var state = arena.allocate(Linker.Option.captureStateLayout());
            long rc = (long) SYSCALL.invokeExact(state, nr, a[0], a[1], a[2], a[3], a[4], a[5]);
            int offset = (int) Linker.Option.captureStateLayout().byteOffset(MemoryLayout.PathElement.groupElement("errno"));
            return new Result(rc, rc == -1 ? state.get(ValueLayout.JAVA_INT, offset) : 0);
        }
    }
    static long status(String name) throws Exception {
        return Long.parseUnsignedLong(Files.readAllLines(Path.of("/proc/self/status")).stream()
            .filter(s -> s.startsWith(name + ":")).findFirst().orElseThrow().split(":")[1].trim(), 16);
    }
    static boolean filter(JsonNode f) {
        if (f == null) return true;
        if (f.has("arches")) {
            boolean found = false;
            for (var a : f.get("arches")) found |= a.asText().equals("amd64");
            if (!found) return false;
        }
        if (f.has("caps")) for (var c : f.get("caps")) {
            int i = Arrays.asList(CAPS).indexOf(c.asText().substring(4));
            if (i < 0) throw new IllegalArgumentException("unknown capability: " + c);
            if ((bounding & (1L << i)) == 0) return false;
        }
        if (f.has("minKernel")) {
            String[] have = System.getProperty("os.version").split("[.-]");
            String[] need = f.get("minKernel").asText().split("\\.");
            int h0 = Integer.parseInt(have[0]), n0 = Integer.parseInt(need[0]);
            if (h0 < n0 || h0 == n0 && Integer.parseInt(have[1]) < Integer.parseInt(need[1])) return false;
        }
        return true;
    }
    static boolean active(JsonNode rule) {
        return filter(rule.get("includes")) && !(rule.has("excludes") && excluded(rule.get("excludes")));
    }
    // Docker exclusions are OR across dimensions, and any excluded capability suffices.
    static boolean excluded(JsonNode f) {
        if (f.has("arches")) for (var a : f.get("arches")) if (a.asText().equals("amd64")) return true;
        if (f.has("caps")) for (var c : f.get("caps")) {
            int i = Arrays.asList(CAPS).indexOf(c.asText().substring(4));
            if (i < 0) throw new IllegalArgumentException("unknown capability: " + c);
            if ((bounding & (1L << i)) != 0) return true;
        }
        return f.has("minKernel") && filter(new ObjectMapper().createObjectNode().set("minKernel", f.get("minKernel")));
    }
    static boolean named(JsonNode r, String name) {
        for (var n : r.get("names")) if (n.asText().equals(name)) return true;
        return false;
    }
    static boolean matches(JsonNode r, long[] args) {
        if (!r.has("args")) return true;
        for (var a : r.get("args")) {
            long x = args[a.get("index").asInt()], v = a.get("value").asLong();
            boolean ok = switch (a.get("op").asText()) {
                case "SCMP_CMP_EQ" -> x == v;
                case "SCMP_CMP_LT" -> Long.compareUnsigned(x, v) < 0;
                case "SCMP_CMP_GT" -> Long.compareUnsigned(x, v) > 0;
                case "SCMP_CMP_MASKED_EQ" -> (x & v) == a.path("valueTwo").asLong();
                default -> throw new IllegalArgumentException("unknown operator: " + a);
            };
            if (!ok) return false;
        }
        return true;
    }
    record Probe(String name, long nr, long[] args, int errno, String rule) {}
    static long lastSyscall(Path dir, JsonNode profile, String abi) throws Exception {
        int column = switch (abi) { case "i386" -> 1; case "amd64" -> 2; case "x32" -> 3; default -> throw new IllegalArgumentException(abi); };
        Map<String,Long> numbers = new HashMap<>();
        for (String line : Files.readAllLines(dir.resolve("baseline/libseccomp-syscalls.csv"))) {
            if (line.startsWith("#") || line.isBlank()) continue;
            String[] fields = line.split(",");
            if (!fields[column].equals("PNR")) numbers.put(fields[0],Long.parseLong(fields[column]));
        }
        long largest = 0;
        // runc receives Docker's already-filtered OCI rules, including errno rules.
        for (JsonNode rule : profile.get("syscalls")) if (active(rule))
            for (JsonNode name : rule.get("names")) largest = Math.max(largest,numbers.getOrDefault(name.asText(),0L));
        if (largest == 0) throw new IllegalStateException("missing runtime syscall ceiling: " + abi);
        return largest | (abi.equals("x32") ? 0x40000000L : 0);
    }
    static List<Probe> inventory(Path dir, String abi) throws Exception {
        JsonNode profile = new ObjectMapper().readTree(dir.resolve("baseline/default.json").toFile());
        long ceiling = lastSyscall(dir,profile,abi);
        JsonNode revised = new ObjectMapper().readTree(dir.resolve("seccomp-perimeter.json").toFile());
        if (ceiling != lastSyscall(dir,revised,abi)) throw new IllegalStateException("namespace delta changes the runtime ENOSYS ceiling: " + abi);
        var rules = profile.get("syscalls");
        var probes = new ArrayList<Probe>();
        boolean compat = abi.equals("i386"), x32 = abi.equals("x32");
        for (String line : Files.readAllLines(dir.resolve("baseline/syscall_" + (compat ? "32" : "64") + ".tbl"))) {
            if (line.isBlank() || line.startsWith("#")) continue;
            String[] f = line.trim().split("\\s+");
            if (!(compat || f[1].equals("common") || f[1].equals(x32 ? "x32" : "64"))) continue;
            String name = f[2];
            if (CHANGED.contains(name)) continue;
            // Invalid pointers/fds/magic numbers: never submit a valid operation to the host.
            long[] args = {-1,-1,-1,-1,-1,-1};
            if (name.equals("socket")) args = new long[]{38,5,0,0,0,0};
            if (name.equals("personality")) args = new long[]{1,0,0,0,0,0};
            boolean allowed = false;
            int errno = profile.get("defaultErrnoRet").asInt();
            var origins = new ArrayList<String>();
            for (int i = 0; i < rules.size(); i++) {
                JsonNode rule = rules.get(i);
                if (!named(rule, name)) continue;
                origins.add("syscalls[" + i + "]");
                if (!active(rule) || !matches(rule, args)) continue;
                if (rule.get("action").asText().equals("SCMP_ACT_ALLOW")) allowed = true;
                else errno = rule.path("errnoRet").asInt(errno);
            }
            long nr = Long.parseLong(f[0]) | (x32 ? 0x40000000L : 0);
            if (!allowed) probes.add(new Probe(name, nr, args, nr > ceiling ? 38 : errno,
                nr > ceiling ? "runc ENOSYS stub, nr > " + ceiling + "; default JSON: " + String.join(",",origins)
                    : origins.isEmpty() ? "defaultAction" : "defaultAction; " + String.join(",", origins)));
        }
        long tag = x32 ? 0x40000000L : 0;
        probes.add(new Probe("socket(AF_VSOCK)",(compat ? 359 : 41)|tag,new long[]{40,1,0,0,0,0},1,"syscalls[2..4] socket argument gap"));
        probes.add(new Probe("unshare(CLONE_FILES)",(compat ? 310 : 272)|tag,new long[]{1024,0,0,0,0,0},1,"defaultAction; outside namespace delta"));
        probes.add(new Probe("unknown-syscall",50000|tag,new long[6],38,"runc ENOSYS stub, nr > " + ceiling + "; JSON defaultAction"));
        return probes;
    }
    // Java FFM uses the native C calling convention. This fixed x86-64 thunk
    // translates (nr, low-address int[6]) to the i386 int 0x80 register ABI.
    // It preserves RBX/RBP, sign-extends the raw 32-bit result, and returns.
    // No C compiler, external executable, arbitrary code input, or writable
    // executable mapping is used. Control calls verify its register/result ABI.
    static final class Compat implements AutoCloseable {
        final long code, args;
        final MethodHandle invoke;
        final MemorySegment data;
        Compat() throws Throwable {
            code = mapping();
            args = mapping();
            byte[] bytes = {0x53,0x55,(byte)0x89,(byte)0xf8,0x48,(byte)0x89,(byte)0xf3,
                (byte)0x8b,0x4b,4,(byte)0x8b,0x53,8,(byte)0x8b,0x73,12,
                (byte)0x8b,0x7b,16,(byte)0x8b,0x6b,20,(byte)0x8b,0x1b,
                (byte)0xcd,(byte)0x80,0x48,(byte)0x98,0x5d,0x5b,(byte)0xc3};
            MemorySegment.ofAddress(code).reinterpret(4096).copyFrom(MemorySegment.ofArray(bytes));
            require(PolicyProbe.call(10,code,4096,5), "i386 thunk changed from RW to RX");
            data = MemorySegment.ofAddress(args).reinterpret(4096);
            invoke = LINKER.downcallHandle(MemorySegment.ofAddress(code),
                FunctionDescriptor.of(ValueLayout.JAVA_LONG,ValueLayout.JAVA_LONG,ValueLayout.JAVA_LONG));
            Result pid = call(20);
            if (pid.value != ProcessHandle.current().pid()) throw new IllegalStateException("INCONCLUSIVE i386 getpid control: " + pid);
            Result invalid = call(6, -1); // close(-1): argument and negative-result control
            if (invalid.value != -1 || invalid.errno != 9) throw new IllegalStateException("INCONCLUSIVE i386 close control: " + invalid);
        }
        static long mapping() throws Throwable {
            Result r = PolicyProbe.call(9,0,4096,3,0x62,-1,0); // MAP_PRIVATE|ANONYMOUS|32BIT
            if (r.value <= 0 || r.value >= 0x80000000L) throw new IllegalStateException("UNAVAILABLE low-address mapping: " + r);
            return r.value;
        }
        Result call(long nr, long... a) throws Throwable {
            for (int i = 0; i < 6; i++) data.set(ValueLayout.JAVA_INT,i*4L,i < a.length ? (int)a[i] : 0);
            long rc = (long)invoke.invokeExact(nr,args);
            return rc < 0 && rc >= -4095 ? new Result(-1,(int)-rc) : new Result(rc,0);
        }
        Result socketcall(int domain) throws Throwable {
            for (int i = 0; i < 3; i++) data.set(ValueLayout.JAVA_INT,32+i*4L,i == 0 ? domain : i == 1 ? 5 : 0);
            return call(102,1,args+32); // socketcall(SYS_SOCKET, int[3])
        }
        public void close() throws Exception {
            try { require(PolicyProbe.call(11,code,4096),"release i386 thunk"); require(PolicyProbe.call(11,args,4096),"release i386 arguments"); }
            catch (Throwable e) { throw new Exception(e); }
        }
    }
    static int observe(Probe p, Result r, String abi) {
        boolean ok = r.value == -1 && r.errno == p.errno;
        System.out.println((ok ? "REFUSED " : r.errno == 38 ? "INCONCLUSIVE " : "FAIL ") + abi + " " + p.name
            + " rc=" + r.value + " errno=" + r.errno + " <- " + p.rule);
        return ok ? 0 : 1;
    }
    static int compatibility(Path dir) throws Throwable {
        int failures = 0;
        try (Compat compat = new Compat()) {
            for (Probe p : inventory(dir,"i386")) failures += observe(p,compat.call(p.nr,p.args),"i386");
            Result control = compat.socketcall(1); // AF_UNIX control, close any inert socket immediately
            if (control.value < 0) throw new IllegalStateException("INCONCLUSIVE i386 socketcall control: " + control);
            call(3,control.value);
            Result alg = compat.socketcall(38);
            boolean ok = alg.value == -1 && alg.errno == 13;
            if (alg.value >= 0) call(3,alg.value);
            System.out.println((ok ? "REFUSED " : "INCONCLUSIVE ") + "AppArmor i386 socketcall(AF_ALG) rc=" + alg.value
                + " errno=" + alg.errno + " <- " + origin(dir,"deny network alg,") + "; AF_UNIX control passed; native seccomp does not explain EACCES");
            if (!ok) failures++;
        } catch (Throwable e) { System.out.println("UNAVAILABLE i386 ABI/AF_ALG probes: " + e); failures++; }
        Result pid = call(0x40000000L|39);
        // Refusals can still be tested before dispatch even on a kernel without x32.
        // A missing allowed control is reported separately; it is never a refusal.
        boolean inactive = pid.value == -1 && pid.errno == 38;
        System.out.println((pid.value == ProcessHandle.current().pid() ? "ALLOWED " : inactive ? "INACTIVE " : "UNAVAILABLE ") + "x32 getpid control: " + pid
            + (inactive ? "; intended policy allows getpid below its ENOSYS ceiling; no successful x32 dispatch is claimed; retained refusals still probed" : ""));
        if (pid.value != ProcessHandle.current().pid() && !inactive) failures++;
        for (Probe p : inventory(dir,"x32")) failures += observe(p,call(p.nr,p.args),"x32");
        return failures;
    }
    static final long PEER_MAGIC = 0x4143484154455335L;
    static void peer() throws Throwable {
        if (status("CapEff") != 0 || status("CapPrm") != 0 || status("CapAmb") != 0)
            throw new IllegalStateException("peer must be an unprivileged volunteer");
        require(call(157,38,1),"peer no_new_privs control");
        require(call(157,4,1),"peer dumpable control");
        require(call(157,0x59616d61L,-1),"peer Yama PR_SET_PTRACER_ANY control");
        try (Arena arena = Arena.ofConfined()) {
            MemorySegment buffer = arena.allocate(ValueLayout.JAVA_LONG);
            buffer.set(ValueLayout.JAVA_LONG,0,PEER_MAGIC);
            System.out.println("POLICY_PEER=" + ProcessHandle.current().pid() + ":" + buffer.address());
            System.out.flush();
            // A foreground volunteer, or a child held alive by its parent's pipe.
            System.in.read();
        }
    }
    static Result readPeer(long pid, long remote) throws Throwable {
        try (Arena arena = Arena.ofConfined()) {
            MemorySegment buffer = arena.allocate(ValueLayout.JAVA_LONG), vectors = arena.allocate(32,8);
            vectors.set(ValueLayout.JAVA_LONG,0,buffer.address()); vectors.set(ValueLayout.JAVA_LONG,8,8);
            vectors.set(ValueLayout.JAVA_LONG,16,remote); vectors.set(ValueLayout.JAVA_LONG,24,8);
            Result r = call(310,pid,vectors.address(),1,vectors.address()+16,1,0);
            if (r.value == 8 && buffer.get(ValueLayout.JAVA_LONG,0) != PEER_MAGIC)
                throw new IllegalStateException("peer memory control differs");
            return r;
        }
    }
    static long[] peerInfo(String text) {
        if (!text.matches("[0-9]+:[0-9]+")) throw new IllegalArgumentException("peer must be PID:ADDRESS from --peer");
        String[] fields = text.split(":");
        return new long[]{Long.parseLong(fields[0]),Long.parseLong(fields[1])};
    }
    static int peers(Path dir) throws Throwable {
        String info = System.getenv("ACHATES_POLICY_PEER");
        if (info == null) { System.out.println("UNAVAILABLE cross-profile signal/ptrace: provide ACHATES_POLICY_PEER from the volunteer sidecar (--peer)"); return 1; }
        long[] other = peerInfo(info);
        String label = Files.readString(Path.of("/proc/"+other[0]+"/attr/current")).trim();
        if (!label.equals("docker-default (enforce)")) throw new IllegalStateException("peer must be in enforced docker-default, got " + label);
        // A same-UID target with explicit Yama consent, and a positive control
        // in our own profile, exclude common DAC/Yama/seccomp explanations.
        String uid = Files.readString(Path.of("/proc/self/status")).lines().filter(s -> s.startsWith("Uid:")).findFirst().orElseThrow();
        String peerUid = Files.readString(Path.of("/proc/"+other[0]+"/status")).lines().filter(s -> s.startsWith("Uid:")).findFirst().orElseThrow();
        if (!uid.equals(peerUid)) throw new IllegalStateException("peer must have the same real/effective/saved/filesystem UIDs");
        ProcessBuilder controlBuilder = new ProcessBuilder(Path.of(System.getProperty("java.home"),"bin/java").toString(),
            "--enable-preview","--enable-native-access=ALL-UNNAMED","-cp",System.getProperty("java.class.path"),
            "PolicyProbe",dir.toString(),"--peer").redirectError(ProcessBuilder.Redirect.INHERIT);
        controlBuilder.environment().clear();
        Process control = controlBuilder.start();
        try (var reader = new BufferedReader(new InputStreamReader(control.getInputStream()))) {
            String line; do { line = reader.readLine(); } while (line != null && !line.startsWith("POLICY_PEER="));
            if (line == null) throw new IllegalStateException("same-profile peer failed setup");
            long[] own = peerInfo(line.substring("POLICY_PEER=".length()));
            require(call(62,own[0],0),"same-profile signal-0 control");
            Result readable = readPeer(own[0],own[1]);
            if (readable.value != 8) throw new IllegalStateException("same-profile ptrace-read control: " + readable);
            System.out.println("ALLOWED same-profile ptrace-read control");
            Result signal = call(62,other[0],0), ptrace = readPeer(other[0],other[1]);
            boolean s = signal.value == -1 && signal.errno == 13, p = ptrace.value == -1 && ptrace.errno == 13;
            System.out.println((s ? "REFUSED " : "INCONCLUSIVE ") + "cross-profile signal-0 " + signal + " <- " + origin(dir,"signal (send,receive)"));
            System.out.println((p ? "REFUSED " : "INCONCLUSIVE ") + "cross-profile ptrace read " + ptrace + " <- " + origin(dir,"ptrace (trace,"));
            return (s ? 0 : 1) + (p ? 0 : 1);
        } finally { control.getOutputStream().close(); control.destroy(); control.waitFor(); }
    }
    record FileWitness(String rule, String path, int flags) {}
    static List<FileWitness> files(Path dir) throws Exception {
        Map<String,String> witnesses = Map.ofEntries(
            Map.entry("@{PROC}/*", "/proc/control"),
            Map.entry("@{PROC}/{[^1-9/],[^1-9/][^0-9/],[^1-9s/][^0-9y/][^0-9s/],[^1-9/][^0-9/][^0-9/][^0-9/]*}/**", "/proc/abcd/control"),
            Map.entry("@{PROC}/sys/[^k]**", "/proc/sys/net/control"),
            Map.entry("@{PROC}/sys/kernel/{?,??,[^s][^h][^m]**}", "/proc/sys/kernel/version"),
            Map.entry("@{PROC}/sysrq-trigger", "/proc/sysrq-trigger"),
            Map.entry("@{PROC}/kcore", "/proc/kcore"),
            Map.entry("/sys/[^f]*/**", "/sys/devices/control"),
            Map.entry("/sys/f[^s]*/**", "/sys/foo/control"),
            Map.entry("/sys/fs/[^c]*/**", "/sys/fs/bpf/control"),
            Map.entry("/sys/fs/c[^g]*/**", "/sys/fs/cow/control"),
            Map.entry("/sys/fs/cg[^r]*/**", "/sys/fs/cgtest/control"),
            Map.entry("/sys/firmware/**", "/sys/firmware/control"),
            Map.entry("/sys/devices/virtual/powercap/**", "/sys/devices/virtual/powercap/control"),
            Map.entry("/sys/kernel/security/**", "/sys/kernel/security/control"));
        List<FileWitness> result = new ArrayList<>();
        List<String> lines = Files.readAllLines(dir.resolve("baseline/template.go"));
        for (int i = 0; i < lines.size(); i++) {
            String line = lines.get(i).trim();
            if (!line.startsWith("deny ") || line.equals("deny mount,") || line.equals("deny network alg,")) continue;
            String[] f = line.split("\\s+");
            String path = witnesses.get(f[1]);
            if (path == null) throw new IllegalStateException("MISSING_PROBE for " + line);
            result.add(new FileWitness("template.go:" + (i+1) + " " + line, path,
                f[2].contains("r") ? 0 : 1));
        }
        if (result.size() != witnesses.size()) throw new IllegalStateException("stale file witness mapping");
        return result;
    }
    static Result strings(long nr, String a, String b, String c, long flags) throws Throwable {
        try (Arena arena = Arena.ofConfined()) {
            long x = a == null ? 0 : arena.allocateUtf8String(a).address();
            long y = b == null ? 0 : arena.allocateUtf8String(b).address();
            long z = c == null ? 0 : arena.allocateUtf8String(c).address();
            return call(nr,x,y,z,flags,0,0);
        }
    }
    static void require(Result r, String operation) {
        if (r.value != 0) throw new IllegalStateException("UNAVAILABLE " + operation + ": rc=" + r.value + " errno=" + r.errno);
        System.out.println("ALLOWED " + operation);
    }
    static int apparmor(Path dir) throws Throwable {
        // This helper may operate only within a one-uid-mapped child namespace.
        String[] map = Files.readString(Path.of("/proc/self/uid_map")).trim().split("\\s+");
        if (map.length != 3 || !map[0].equals("0") || !map[2].equals("1"))
            throw new IllegalStateException("NOT_IN_SINGLE_UID_USER_NAMESPACE");
        List<FileWitness> witnesses = files(dir);
        Path root = Files.createTempDirectory("achates-policy-root-");
        require(strings(165,"tmpfs",root.toString(),"tmpfs",6),"tmpfs empty root (nosuid,nodev)");
        for (FileWitness w : witnesses) {
            Path f = root.resolve(w.path.substring(1));
            Files.createDirectories(f.getParent());
            Files.writeString(f,"inert policy witness\n");
            Files.setPosixFilePermissions(f,java.nio.file.attribute.PosixFilePermissions.fromString("rw-rw-rw-"));
        }
        Files.createDirectories(root.resolve("proc/1"));
        Files.writeString(root.resolve("proc/1/control"),"writable control\n");
        Files.createDirectories(root.resolve("old"));
        Files.createDirectories(root.resolve("live-proc"));
        Files.createDirectories(root.resolve("source"));
        Files.writeString(root.resolve("source/control"),"bind control\n");
        Files.createDirectories(root.resolve("bound"));
        Files.createDirectories(root.resolve("forbidden"));
        require(strings(165,root.resolve("source").toString(),root.resolve("bound").toString(),null,4096),"bind mount");
        require(strings(165,null,root.resolve("bound").toString(),null,4096|32|1|2|4),"read-only bind remount");
        Result ro = call(2,address(root.resolve("bound/control").toString()),1,0);
        if (ro.value != -1 || ro.errno != 30)
            throw new IllegalStateException("read-only bind control failed: " + ro);
        require(strings(165,"proc",root.resolve("live-proc").toString(),"proc",2|4|8),"fresh proc (nosuid,nodev,noexec); Docker masks may block this");
        if (!Files.exists(root.resolve("live-proc/self/exe"))) throw new IllegalStateException("fresh proc has no self/exe");
        require(call(166, address(root.resolve("live-proc").toString()),2),"detach fresh proc");
        // Warm the methods used after pivot_root; no external files are needed then.
        Result warm = strings(2,root.resolve("proc/1/control").toString(),null,null,0);
        if (warm.value < 0) throw new IllegalStateException("pre-pivot control missing: " + warm);
        call(3,warm.value);
        require(strings(155,root.toString(),root.resolve("old").toString(),null,0),"pivot_root");
        require(strings(80,"/",null,null,0),"chdir new root");
        require(call(166,address("/old"),2),"detach inherited root");
        int failures = 0;
        try (Arena arena = Arena.ofConfined()) {
            long control = arena.allocateUtf8String("/proc/1/control").address();
            Result writable = call(2,control,1,0);
            if (writable.value < 0) throw new IllegalStateException("CONTROL_FAILED: fake proc control errno=" + writable.errno);
            call(3,writable.value);
            for (FileWitness w : witnesses) {
                Result r = call(2,arena.allocateUtf8String(w.path).address(),w.flags,0);
                boolean ok = r.value == -1 && r.errno == 13;
                System.out.println((ok ? "REFUSED " : "FAIL ") + w.path + " open flags=" + w.flags + " rc=" + r.value + " errno=" + r.errno + " <- " + w.rule);
                if (r.value >= 0) call(3,r.value);
                if (!ok) failures++;
            }
            Result disallowed = strings(165,"sysfs","/forbidden","sysfs",2|4|8);
            boolean ok = disallowed.value == -1 && disallowed.errno == 13;
            System.out.println((ok ? "REFUSED " : "INCONCLUSIVE ") + "sysfs mount rc=" + disallowed.value + " errno=" + disallowed.errno + " <- replaced deny mount, all other mount forms remain default-denied");
            if (!ok) failures++;
        }
        return failures;
    }
    static final Arena STRINGS = Arena.ofAuto();
    static long address(String s) { return STRINGS.allocateUtf8String(s).address(); }
    static String origin(Path dir, String text) throws Exception {
        List<String> lines = Files.readAllLines(dir.resolve("baseline/template.go"));
        for (int i = 0; i < lines.size(); i++) if (lines.get(i).trim().startsWith(text))
            return "template.go:" + (i+1) + " " + lines.get(i).trim();
        throw new IllegalStateException("MISSING_RULE: " + text);
    }
    public static void main(String[] argv) throws Throwable {
        Path dir = Path.of(argv[0]);
        boolean list = argv[1].equals("--list");
        if (argv[1].equals("--peer")) { peer(); return; }
        if (argv[1].equals("--apparmor")) { System.exit(apparmor(dir) == 0 ? 0 : 1); }
        bounding = status("CapBnd");
        if (!System.getProperty("os.arch").equals("amd64")) throw new IllegalStateException("UNSUPPORTED_ARCH: native x86-64 probes only");
        if (!list && (status("CapEff") != 0 || status("CapPrm") != 0 || status("CapAmb") != 0))
            throw new IllegalStateException("UNSAFE_PROBE_CONTEXT: run as an unprivileged agent, no permitted/effective/ambient capabilities");
        if (!list && call(157,38,1,0,0,0).value != 0) throw new IllegalStateException("cannot set no_new_privs");
        if (list) {
            for (FileWitness w : files(dir)) System.out.println("APPARMOR " + w.path + " open flags=" + w.flags + " <- " + w.rule);
            System.out.println("APPARMOR i386 socketcall(AF_ALG) <- " + origin(dir,"deny network alg,") + " (AF_UNIX positive control; require EACCES)");
            System.out.println("APPARMOR sysfs mount <- " + origin(dir,"deny mount,") + " (retained outside named mount forms)");
            System.out.println("APPARMOR cross-profile signal <- " + origin(dir,"signal (send,receive)") + " (ACHATES_POLICY_PEER sidecar, signal 0, same-profile control)");
            System.out.println("APPARMOR cross-profile ptrace <- " + origin(dir,"ptrace (trace,") + " (sidecar's inert memory, Yama consent, same-profile control)");
        }
        int failures = 0;
        for (String abi : list ? List.of("amd64","i386","x32") : List.of("amd64"))
            for (Probe p : inventory(dir,abi)) {
                if (list) System.out.println("SECCOMP " + abi + " " + p.name + " nr=" + p.nr + " expected errno=" + p.errno + " <- " + p.rule);
                else failures += observe(p,call(p.nr,p.args),abi);
            }
        if (!list) { failures += compatibility(dir); failures += peers(dir); }
        if (failures > 0) System.exit(1);
    }
}
