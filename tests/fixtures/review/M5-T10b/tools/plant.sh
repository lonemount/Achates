# Sourced by the drivers of review/M5-T10b: a planted repository with a planted install, built from the reviewer's own sources.
#   plant_repo <root> <work>   makes <work>/repo (a git repository: bin/achates, the root's scripts/, two Gradle modules, STATUS.md) with an
#                              install of three jars: cli-1.jar (achates.cli.Main, achates.cli.Extra), lib-1.jar (achates.lib.Lib, a project
#                              jar) and external-1.jar (not a project jar). Main's commands:
#                                version   prints "version"
#                                handled   prints whether the class file achates/cli/Extra.class is a resource (present|absent); loads nothing
#                                memo      loads achates.cli.Extra by name and prints "loaded"
#                                library   prints achates.lib.Lib.value()
#                                surrogate defines a class whose name holds a lone surrogate (U+D800) and prints "defined 14"
#                                spacename defines achates.cli.T<sp>source:<sp>file:x (spaces and a colon: legal in a class name) and
#                                          prints "defined 28"
#                                spaceurl <dir>  loads q.Q, written under "<dir>/a b/", through a URLClassLoader on the URL
#                                          "file:<dir>/a b/" (unescaped, as File.toURL writes it) and prints "loaded q.Q"
#                                codesource <url>...  defines q.C<i> for each URL through Main$Loader, a ClassLoader, with a code source
#                                          at that URL ("\n" in a URL is a newline, "\e" an e acute); the JVM logs "source: <url>".
#                                          Prints "defined <n>"
#   plant_set <name> <reads> <body>   a set tests/fixtures/review/<name>/ with that declaration and a run.sh running <body>
# The drivers source the root's scripts/gate.sh first (it changes to the root), then cd into the planted repository.
plant_repo() {
  local root="$1" work="$2" src="$2/src" classes="$2/classes" install
  mkdir -p "$src/achates/cli" "$src/achates/lib" "$classes"
  cat > "$src/achates/cli/Main.java" <<'JAVA'
package achates.cli;
public final class Main {
    static byte[] cls(String internal) throws java.io.IOException {   // an empty public class <internal> extends Object, version 52
        var bytes = new java.io.ByteArrayOutputStream(); var out = new java.io.DataOutputStream(bytes);
        out.writeInt(0xCAFEBABE); out.writeShort(0); out.writeShort(52); out.writeShort(5);
        out.writeByte(1); out.writeUTF(internal); out.writeByte(7); out.writeShort(1);
        out.writeByte(1); out.writeUTF("java/lang/Object"); out.writeByte(7); out.writeShort(3);
        out.writeShort(0x0031); out.writeShort(2); out.writeShort(4); out.writeShort(0); out.writeShort(0); out.writeShort(0); out.writeShort(0);
        return bytes.toByteArray();
    }
    @SuppressWarnings("deprecation")
    public static void main(String[] a) throws Exception {
        switch (a[0]) {
            case "version" -> System.out.println("version");
            case "handled" -> System.out.println(Main.class.getResource("Extra.class") == null ? "absent" : "present");
            case "memo" -> { Class.forName("achates.cli.Extra"); System.out.println("loaded"); }
            case "library" -> System.out.println(achates.lib.Lib.value());
            case "surrogate" -> {   // defines achates.cli.S<U+D800>: a lone surrogate, legal in a class file's modified UTF-8
                var bytes = new java.io.ByteArrayOutputStream(); var out = new java.io.DataOutputStream(bytes);
                out.writeInt(0xCAFEBABE); out.writeShort(0); out.writeShort(52); out.writeShort(5);
                out.writeByte(1); out.writeUTF("achates/cli/S\uD800"); out.writeByte(7); out.writeShort(1);
                out.writeByte(1); out.writeUTF("java/lang/Object"); out.writeByte(7); out.writeShort(3);
                out.writeShort(0x0031); out.writeShort(2); out.writeShort(4); out.writeShort(0); out.writeShort(0); out.writeShort(0); out.writeShort(0);
                Class<?> c = java.lang.invoke.MethodHandles.lookup().defineClass(bytes.toByteArray());
                System.out.println("defined " + c.getName().length());
            }
            case "spacename" -> {   // JVMS 4.2.1: an unqualified name holds no . ; [ /, so spaces and ':' are legal
                Class<?> c = java.lang.invoke.MethodHandles.lookup().defineClass(cls("achates/cli/T source: file:x"));
                System.out.println("defined " + c.getName().length());
            }
            case "spaceurl" -> {    // the code source's location is the URL as given: "file:<dir>/a b/", a space unescaped
                java.io.File dir = new java.io.File(a[1], "a b");
                java.nio.file.Files.createDirectories(dir.toPath().resolve("q"));
                java.nio.file.Files.write(dir.toPath().resolve("q/Q.class"), cls("q/Q"));
                try (var loader = new java.net.URLClassLoader(new java.net.URL[] { dir.toURL() }, null)) {
                    System.out.println("loaded " + loader.loadClass("q.Q").getName());
                }
            }
            case "codesource" -> {  // a code source's location is logged as given (ClassLoader.defineClassSourceLocation)
                for (int i = 1; i < a.length; i++) {
                    byte[] b = cls("q/C" + i);
                    var url = new java.net.URL(a[i].replace("\\n", "\n").replace("\\e", "\u00e9"));
                    new Loader().define("q.C" + i, b, new java.security.ProtectionDomain(
                        new java.security.CodeSource(url, (java.security.cert.Certificate[]) null), null));
                }
                System.out.println("defined " + (a.length - 1));
            }
            default -> throw new IllegalArgumentException(a[0]);
        }
    }
    static final class Loader extends ClassLoader {
        Loader() { super(null); }
        Class<?> define(String name, byte[] b, java.security.ProtectionDomain pd) { return defineClass(name, b, 0, b.length, pd); }
    }
}
JAVA
  printf 'package achates.cli;\npublic final class Extra { public static int value() { return 42; } }\n' > "$src/achates/cli/Extra.java"
  printf 'package achates.lib;\npublic final class Lib { public static int value() { return 41; } }\n' > "$src/achates/lib/Lib.java"
  javac --release 21 -d "$classes" "$src"/achates/cli/*.java "$src"/achates/lib/*.java || return 1
  mkdir -p "$work/repo/bin" "$work/repo/scripts" "$work/repo/frontend/cli" "$work/repo/frontend/lib"
  install="$work/repo/frontend/cli/build/install/achates"
  mkdir -p "$install/bin" "$install/lib"
  jar --create --file "$install/lib/cli-1.jar" -C "$classes" achates/cli || return 1
  jar --create --file "$install/lib/lib-1.jar" -C "$classes" achates/lib || return 1
  printf 'external\n' > "$work/external.txt"
  jar --create --file "$install/lib/external-1.jar" -C "$work" external.txt || return 1
  cat > "$install/bin/achates" <<'SH'
#!/usr/bin/env bash
app="$(cd "${BASH_SOURCE[0]%/*}/.." && pwd)"
exec java ${JAVA_OPTS:-} -cp "$app/lib/*" achates.cli.Main "$@"
SH
  chmod +x "$install/bin/achates"; cp "$install/bin/achates" "$install/bin/achates.bat"
  touch "$install/.built"
  cp "$root/bin/achates" "$work/repo/bin/achates"
  cp -pLr "$root/scripts/." "$work/repo/scripts/"
  touch "$work/repo/frontend/cli/build.gradle.kts" "$work/repo/frontend/lib/build.gradle.kts"
  printf '**Milestone:** M5\n' > "$work/repo/STATUS.md"
  printf '**/build/\n.achates-cache/\n' > "$work/repo/.gitignore"
  git init -q "$work/repo" && git -C "$work/repo" add . || return 1
}
plant_set() {
  local name="$1" reads="$2" body="$3" d="tests/fixtures/review/$1"
  mkdir -p "$d"
  printf '%s\n' "$reads" > "$d/reads"
  printf '#!/usr/bin/env bash\nset -euo pipefail\n%s\n' "$body" > "$d/run.sh"
}
