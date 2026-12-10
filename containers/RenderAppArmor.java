// SPDX-License-Identifier: Apache-2.0
import java.nio.file.*;

/** Implements this pinned template's substitutions, including Go whitespace trimming. */
public final class RenderAppArmor {
    static String render(String template, boolean abi, boolean tunables, boolean base, String daemon) {
        if (!daemon.matches("[a-zA-Z0-9_./ -]+")) throw new IllegalArgumentException("unsupported daemon label quoting");
        String body = template.substring(template.indexOf("const baseTemplate = `") + "const baseTemplate = `".length());
        body = body.substring(0, body.lastIndexOf('`'));
        body = body.replace("{{if .Abi}}abi <{{.Abi}}>,\n{{- end}}", abi ? "abi <abi/3.0>," : "");
        body = body.replace("{{range $value := .Imports}}\n{{$value}}\n{{- end}}",
            "\n" + (tunables ? "#include <tunables/global>" : "@{PROC}=/proc/"));
        body = body.replace("\n{{- range $value := .InnerImports}}\n  {{$value}}\n{{- end}}{{if .InnerImports}}\n{{end}}",
            base ? "\n  #include <abstractions/base>\n" : "");
        body = body.replace("{{.Name}}", "docker-default").replace("{{.DaemonProfile}}", daemon);
        if (body.contains("{{")) throw new IllegalStateException("unhandled template directive");
        return body;
    }
    public static void main(String[] args) throws Exception {
        if (args.length != 5) throw new IllegalArgumentException("usage: RenderAppArmor <containers-dir> <abi-present> <tunables-present> <base-present> <daemon-label>");
        for (int i = 1; i <= 3; i++) if (!(args[i].equals("true") || args[i].equals("false")))
            throw new IllegalArgumentException("presence inputs must be true/false");
        Path dir = Path.of(args[0]);
        String original = render(Files.readString(dir.resolve("baseline/template.go")),
            Boolean.parseBoolean(args[1]), Boolean.parseBoolean(args[2]), Boolean.parseBoolean(args[3]), args[4]);
        Files.writeString(dir.resolve("baseline/docker-default"), original);
        String extra = """
              # unshare makes the inherited mount tree recursively private.
              mount options=(rw,rprivate) -> /**,
              # Empty root/scratch and the fresh PID namespace's proc.
              mount fstype=tmpfs options=(rw,nosuid,nodev) -> /**,
              mount fstype=proc options=(rw,nosuid,nodev,noexec) -> /**,
              # Explicit bind mounts; no recursive bind of inherited submounts.
              mount options=(rw,bind) /** -> /**,
              # A read-only bind remount, retaining ordinary inherited flags.
              mount options=(ro,remount,bind) -> /**,
              mount options=(ro,nosuid,nodev,remount,bind) -> /**,
              mount options=(ro,nosuid,nodev,noexec,remount,bind) -> /**,
              # Switch to the empty root without changing the process's profile.
              pivot_root,
            """;
        if (original.indexOf("  deny mount,\n") < 0 || original.indexOf("  deny mount,\n") != original.lastIndexOf("  deny mount,\n"))
            throw new IllegalStateException("mount denial must occur once");
        String revised = original.replace("\"docker-default\"", "\"achates-perimeter\"")
            .replace("  deny mount,\n", extra);
        // Daemon peer must remain unchanged, even if the daemon happens to have docker-default's label.
        revised = revised.replace("signal (receive) peer=\"achates-perimeter\",",
            "signal (receive) peer=\"" + args[4] + "\",");
        Files.writeString(dir.resolve("apparmor-perimeter"), revised);
        Files.writeString(dir.resolve("baseline/apparmor-inputs.txt"),
            "abi/3.0=" + args[1] + "\ntunables/global=" + args[2] + "\nabstractions/base=" + args[3] + "\ndaemon=" + args[4] + "\n");
    }
}
