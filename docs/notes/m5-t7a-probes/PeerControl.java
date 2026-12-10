import java.io.*;
import java.nio.file.*;
import java.nio.charset.StandardCharsets;

/** The unchanged Docker-default context must permit both peers, not report a refusal. */
public class PeerControl {
    public static void main(String[] args) throws Exception {
        String java = Path.of(System.getProperty("java.home"),"bin/java").toString();
        String cp = System.getProperty("java.class.path");
        Process peer = new ProcessBuilder(java,"--enable-preview","--enable-native-access=ALL-UNNAMED",
            "-cp",cp,"PolicyProbe",args[0],"--peer").redirectError(ProcessBuilder.Redirect.INHERIT).start();
        try (var input = new BufferedReader(new InputStreamReader(peer.getInputStream()))) {
            String line;
            do { line = input.readLine(); } while (line != null && !line.startsWith("POLICY_PEER="));
            if (line == null) throw new IllegalStateException("volunteer setup failed");
            var builder = new ProcessBuilder(java,"--enable-preview","--enable-native-access=ALL-UNNAMED",
                "-cp",cp,"PolicyProbe",args[0],"--run").redirectError(ProcessBuilder.Redirect.INHERIT);
            builder.environment().put("ACHATES_POLICY_PEER",line.substring("POLICY_PEER=".length()));
            Process probe = builder.start();
            String out = new String(probe.getInputStream().readAllBytes(),StandardCharsets.UTF_8);
            int rc = probe.waitFor();
            Files.writeString(Path.of(args[1]),out);
            if (rc != 1 || !out.contains("ALLOWED same-profile signal-0 control")
                || !out.contains("ALLOWED same-profile ptrace-read control")
                || !out.contains("INCONCLUSIVE cross-profile signal-0 Result[value=0, errno=0]")
                || !out.contains("INCONCLUSIVE cross-profile ptrace read Result[value=8, errno=0]"))
                throw new IllegalStateException("peer probe did not distinguish allowed peers from refusals; exit="+rc);
            System.out.println("Peer controls passed: signal-0 and consented memory read succeed for both same-profile peers; probe correctly exits 1.");
        } finally { peer.getOutputStream().close(); peer.destroy(); peer.waitFor(); }
    }
}
