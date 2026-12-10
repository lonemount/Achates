"""mainjar.py <out.jar> <install lib dir>: a manifest-only main jar whose Main-Class is achates.cli.Main and whose Class-Path is
every jar of the install's lib directory (absolute file URLs). No .class of its own: handed to `java -jar` it runs the installed
CLI. The M12-T2b set uses it to confirm bin/achates refuses a main-jar launch (JAVA_OPTS=-jar), the one route to R1/R2 firing and
to O6's native-code agent, so that route never enters through the real launcher. Run with python3 -I (it reads no input tree)."""
import os
import sys
import zipfile

out, lib = sys.argv[1], os.path.abspath(sys.argv[2])
cp = " ".join("file://" + os.path.join(lib, j) for j in sorted(os.listdir(lib)) if j.endswith(".jar"))


def wrap(line):
    b, parts, first = line.encode(), [], True
    while b:
        n = 72 if first else 71          # the manifest's 72-byte first line, 71-byte continuations (a leading space)
        parts.append((b"" if first else b" ") + b[:n])
        b = b[n:]
        first = False
    return b"\r\n".join(parts) + b"\r\n"


manifest = wrap("Manifest-Version: 1.0") + wrap("Main-Class: achates.cli.Main") + wrap("Class-Path: " + cp) + b"\r\n"
with zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED) as z:
    z.writestr("META-INF/MANIFEST.MF", manifest)
