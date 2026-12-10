# A helper of run.sh --fixed (not a fixture): writes a copy of scripts/GateSupervisor.java with the corrections that the review's
# findings ask for, so that run.sh can show its checks pass on a supervisor that keeps the property.
#   python3 fixed.py <GateSupervisor.java> <out.java>
# Round 1, on the supervisor as of 52133e3e (skipped when the builder's own corrections, 5daa5376, are there instead):
# D1: a /proc/<pid>/stat that was opened before the process was reaped reads ESRCH ("No such process"), an IOException that is not
#     a NoSuchFileException; the walk takes any IOException as "exited during the walk".
# D2: a zombie thread-group leader whose task directory lists more than itself still runs; the walk keeps (and signals) it, and
#     reaps only a zombie that has no thread left.
# Round 2, on either:
# D3: Files.readString decodes UTF-8 and throws MalformedInputException (an IOException) on a process name that is not UTF-8, so
#     taking every IOException as "exited" drops a running process by its name. Each stat is read as bytes, one char per byte
#     (ISO-8859-1), so no name fails the read; and a read that fails while /proc/<pid> is still there keeps the process on the list
#     (it is signalled, and the supervisor waits for it), so only a process that is gone leaves the walk.
# Round 3 (e7abad14) has all three corrections: the copy is the supervisor unchanged there.
# M5-cpubudget-f1 (the reviewer step, finding F2): the renderer parses the quiet CPU of the META record (scripts/gate-costs.tsv's
#     "probe quiet cpu", unchecked) as a number at every end, and dies on one that is not. The copy reads it as 0 then, as when
#     the line is missing, so the table and the total line come (the probe check has already failed the tier).
# M5-cpubudget-f1, round 2 (finding F3): the builder's repair guards that parse, where the probe readings are printed, but the
#     renderer parses the same field again for a capped set that ended uncollected at an abnormal end (its factor). A quiet CPU of
#     2^63 or more passes probe_check (`^[1-9][0-9]*$`, the probe files' hash) and bash's arithmetic, and is no Java long. The copy
#     parses the field once, through quietOf, which reads 0 for what is not a long, at both places.
# M5-cpubudget-f1, round 3 (b966ef87): the builder's renderer parses the field once, with the fallback, before any row; neither
#     pattern is there, and the copy is the supervisor unchanged (the review compared them byte for byte).
# Fails when a pattern is missing (the supervisor changed: then --fixed has nothing to show).
import re
import sys

src = open(sys.argv[1]).read()


def edit(old, new):
    global src
    if src.count(old) != 1:
        sys.exit("fixed.py: the pattern is not in the supervisor exactly once: " + old.strip()[:70])
    src = src.replace(old, new)


round1 = [
    ("} catch (NoSuchFileException ignored) { /* exited during the walk */ }",
     "} catch (java.io.IOException ignored) { /* exited during the walk */ }"),
    ("} catch (NoSuchFileException ignored) { request = false; }",
     "} catch (java.io.IOException ignored) { request = false; }"),
    ("""                if (fields[0].equals("Z") && process.pid() != tierPid
                    && Long.parseLong(fields[1]) == SELF.pid()) {""",
     """                boolean running = !fields[0].equals("Z") || tasks(process.pid()) > 1;
                if (!running && process.pid() != tierPid
                    && Long.parseLong(fields[1]) == SELF.pid()) {"""),
    ("""                } else if (!fields[0].equals("Z")) result.add(process);""",
     """                } else if (running) result.add(process);"""),
    ("""    static void signal(""",
     """    static long tasks(long pid) {
        try (var entries = Files.list(Path.of("/proc", "" + pid, "task"))) { return entries.count(); }
        catch (java.io.IOException gone) { return 0; }
    }
    static void signal("""),
]
if "boolean running = " in src and "static long tasks(" in src:
    pass  # the builder's D1/D2 corrections (5daa5376)
else:
    for old, new in round1:
        edit(old, new)

if "readAllBytes" in src and "ISO_8859_1" in src and "possiblyPresent(" in src:
    # round 3 (e7abad14): the builder's own D3 correction (stat as bytes, a failed read keeps a process not confirmed gone)
    quiet = "long quiet = meta.isEmpty() ? 0 : number(meta.get(9));"
    if quiet in src:   # M5-cpubudget-f1's renderer (F2)
        edit(quiet, "long quiet = 0; try { quiet = meta.isEmpty() ? 0 : number(meta.get(9)); } catch (NumberFormatException e) { }")
    cap = "long raw = meta.isEmpty() || number(meta.get(9)) == 0 ? 1000 : Math.max(1000, r[2] * 1000 / number(meta.get(9)));"
    if cap in src:     # F3: the capped set's factor at an abnormal end
        edit(cap, "long q9 = quietOf(meta); long raw = q9 == 0 ? 1000 : Math.max(1000, r[2] * 1000 / q9);")
        edit("    static long number(String value) { return Long.parseLong(value); }\n",
             "    static long number(String value) { return Long.parseLong(value); }\n"
             "    static long quietOf(List<String> meta) {\n"
             "        try { return meta.isEmpty() ? 0 : number(meta.get(9)); } catch (NumberFormatException e) { return 0; }\n"
             "    }\n")
    open(sys.argv[2], "w").write(src)
    sys.exit(0)
for who in ("process", "child"):
    edit('Files.readString(Path.of("/proc", "" + %s.pid(), "stat"))' % who,
         'new String(Files.readAllBytes(Path.of("/proc", "" + %s.pid(), "stat")), java.nio.charset.StandardCharsets.ISO_8859_1)'
         % who)
walk = [m for m in re.finditer(r"\} catch \((?:java\.io\.)?IOException ignored\) \{[^{}]*\}", src) if "request" not in m.group(0)]
if len(walk) != 1:
    sys.exit("fixed.py: the walk's catch of an IOException is not in the supervisor exactly once")
src = src[:walk[0].start()] + (
    '} catch (java.io.IOException unread) {\n'
    '                if (Files.exists(Path.of("/proc", "" + process.pid()))) result.add(process); // not gone: keep it\n'
    '            }') + src[walk[0].end():]
open(sys.argv[2], "w").write(src)
