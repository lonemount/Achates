import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Arrays;

/**
 * M12-S4 (reviewer). The daemon row of a compiled GateSupervisor on scripted readings: not a fixture, a driver (no marker).
 *
 *   java --enable-preview --enable-native-access=ALL-UNNAMED -cp <supervisor classes>:<this class> Row <scratch> <ticks per second>
 *
 * The case of scripts/gate-budget-test.sh judges the row on a real stand-in daemon, and whether a supervisor that loses a
 * reading fails it there depends on when the supervisor's samples fall and on the ticks the stand-in's `sleep` children add
 * (README, O1 and O2): alone on an idle lane the plants nozombie and ownless passed the case in most runs, under load they failed it.
 * Here the readings are given, so the verdict is the row's alone. A real child of this JVM stands for the daemon (its command
 * line holds the Gradle daemon's class name, which the supervisor reads from /proc once); its stat fields are scripted and handed
 * to GateSupervisor.daemonReading as daemonSample hands them (after the command: state 0, ppid 1, utime 11, stime 12, cutime 13,
 * cstime 14, starttime 19), and the row is read from the file GateSupervisor.daemonTable writes. Each scenario starts from an
 * empty table and prints `ok` or `FAIL`, the microseconds wanted and got:
 *
 *   final     a live reading of 1 tick, then the zombie's of 2: the row is the final 2 (the reading 'a daemon ending mid-tier
 *             retains its final own CPU in the daemon row' is about; nozombie keeps 1, first keeps 1, zero writes 0);
 *   fields    one reading with utime 1, stime 1, cutime 2, cstime 1: the row is the four fields, 5 (ownless gives 3);
 *   largest   readings of 3 and then 1 for one process: the row keeps 3;
 *   not-ours  a reading whose parent is another process: no row (0).
 *
 * Exit 0 when every scenario is ok, 1 otherwise, 2 when the driver itself cannot run.
 */
public final class Row {
    static String[] fields(String state, long ppid, long utime, long stime, long cutime, long cstime, long start) {
        String[] f = new String[50];
        Arrays.fill(f, "0");
        f[0] = state; f[1] = "" + ppid; f[11] = "" + utime; f[12] = "" + stime; f[13] = "" + cutime; f[14] = "" + cstime; f[19] = "" + start;
        return f;
    }

    static int fails = 0;

    static void judge(String name, Path control, long hz, long ticks) throws Exception {
        Files.deleteIfExists(control.resolve("daemon-cpu-us"));
        GateSupervisor.daemonTable(control);
        String got = Files.exists(control.resolve("daemon-cpu-us")) ? Files.readString(control.resolve("daemon-cpu-us")).trim() : "(no file)";
        String want = "" + ticks * 1_000_000L / hz;
        if (!got.equals(want)) fails++;
        System.out.println((got.equals(want) ? "ok   " : "FAIL ") + name + ": the daemon row wanted " + want + " us, got " + got);
        GateSupervisor.DAEMON_TICKS.clear();
    }

    public static void main(String[] args) throws Exception {
        Path control = Path.of(args[0]);
        long hz = Long.parseLong(args[1]);
        Files.createDirectories(control);
        long self = ProcessHandle.current().pid();
        Process daemon = new ProcessBuilder("/usr/bin/bash", "-c", "read -r line", "stand-in", "org.gradle.launcher.daemon.bootstrap.GradleDaemon")
            .redirectErrorStream(true).start();
        try {
            long pid = daemon.pid();
            for (int i = 0; i < 400 && !new String(Files.readAllBytes(Path.of("/proc", "" + pid, "cmdline"))).contains("GradleDaemon"); i++) Thread.sleep(5);
            if (!new String(Files.readAllBytes(Path.of("/proc", "" + pid, "cmdline"))).contains("GradleDaemon")) {
                System.out.println("Row: the stand-in daemon's command line does not hold the daemon's class name");
                System.exit(2);
            }
            GateSupervisor.DAEMON_TICKS.clear();
            GateSupervisor.daemonReading(pid, fields("S", self, 1, 0, 0, 0, 101));
            GateSupervisor.daemonReading(pid, fields("Z", self, 1, 1, 0, 0, 101));
            judge("final", control, hz, 2);
            GateSupervisor.daemonReading(pid, fields("S", self, 1, 1, 2, 1, 102));
            judge("fields", control, hz, 5);
            GateSupervisor.daemonReading(pid, fields("S", self, 2, 1, 0, 0, 103));
            GateSupervisor.daemonReading(pid, fields("S", self, 1, 0, 0, 0, 103));
            judge("largest", control, hz, 3);
            GateSupervisor.daemonReading(pid, fields("S", self + 1, 2, 1, 0, 0, 104));
            judge("not-ours", control, hz, 0);
        } finally {
            daemon.getOutputStream().close();
            daemon.destroyForcibly();
        }
        System.exit(fails == 0 ? 0 : 1);
    }
}
