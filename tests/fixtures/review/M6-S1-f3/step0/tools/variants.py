#!/usr/bin/env python3
"""M6-S1-f3 step 0 (docs/reviews/M6-S1-f3.md): variants of main's helper (mutation/NativeDomain.java at 53511791) by text insertion
at its label strings, as docs/notes/m6-s1-f3-form.md section 8 makes its plants. No file here is a fixture; nothing carries the marker.

usage: variants.py <base NativeDomain.java> <out dir>     writes <out dir>/<variant>/NativeDomain.java for every variant below.

Knobs (each a text edit of the base):
  scaffold    static SCRATCH/TMP, a planted thread (plantStart/plantAct, two latches, no timer), census(), own()
  mainstart   main starts the planted thread first when PLANT_START=main (the thread is one of the helper's, outside the domain)
  unshare     the close's flags 0 -> 2 (CLOSE_RANGE_UNSHARE); the label "close inherited descriptors" stays
  threadself  descriptors reads /proc/thread-self/fd/<n> in place of /proc/self/fd/<n>
  recheck     descriptors(SCRATCH, TMP) once more, right after the close
  step3       close_range(3, ~0U, 0) labelled "close before execve", right before execve
  at:<label>:<code>   insert <code> after the line holding <label> ("before:" inserts before it)
"""
import sys, pathlib

SCAFFOLD = r'''
    // ---- step 0 scaffold (review probe; not in the form) ----
    static Path SCRATCH; static boolean TMP;
    static final java.util.concurrent.CountDownLatch GO = new java.util.concurrent.CountDownLatch(1), DONE = new java.util.concurrent.CountDownLatch(1);
    /** A planted thread of the helper. It waits on GO, acts once by PLANT_MODE on PLANT_FILE, reports on stderr, then counts DONE down. */
    static final Runnable PLANT = NativeDomain::plantBody, NOOP = () -> {};   // both call sites linked in <clinit>, at startup
    static volatile long PLANT_ADDRESS;
    /** Warms Thread.start and join once, so a later start loads no class. */
    static void plantWarm() throws InterruptedException { Thread w = new Thread(NOOP, "warm"); w.start(); w.join(); }
    static void plantStart() {
        PLANT_ADDRESS = string(System.getenv("PLANT_FILE")).address();   // allocated by the calling thread: MEMORY is confined to it
        Thread t = new Thread(PLANT, "plant"); t.setDaemon(true); t.start(); System.err.println("plant: started by the calling thread");
    }
    static void plantBody() {
        System.err.println("plant: body running");
        String mode = System.getenv("PLANT_MODE"); long address = PLANT_ADDRESS; System.err.println("plant: env read");
        {
            try {
                GO.await(); System.err.println("plant: released");
                if (mode.equals("open200") || mode.equals("open201")) {
                    long fd = require(call(257, -100, address, 0, 0), "plant open");   // O_RDONLY, no O_CLOEXEC
                    System.err.println("plant: opened"); long n = mode.equals("open200") ? 200 : 201;
                    require(call(33, fd, n), "plant dup2"); close(fd);
                    System.err.println("plant: descriptor " + n + " opened by thread '" + Thread.currentThread().getName() + "'");
                } else if (mode.equals("dup1")) {
                    long fd = require(call(257, -100, address, 1 | 0100 | 01000, 0644), "plant open for write");   // O_WRONLY|O_CREAT|O_TRUNC
                    require(call(33, fd, 1), "plant dup2 onto 1"); close(fd);
                    System.err.println("plant: descriptor 1 replaced by thread '" + Thread.currentThread().getName() + "'");
                } else throw new IOException("plant mode " + mode);
            } catch (Throwable e) { System.err.println("plant failed: " + e); }
            DONE.countDown();
        }
    }
    static void plantAct() throws Exception {
        GO.countDown(); System.err.println("plantAct: released the plant"); DONE.await(); System.err.println("plantAct: the plant is done");
        if (System.getenv("PLANT_LIST") != null) {   // the exec'ing thread's own table, after the plant acted (Files.list's directory descriptor is close-on-exec and closed here)
            List<String> names = new ArrayList<>(); try (var list = Files.list(Path.of("/proc/thread-self/fd"))) { for (Path fd : list.sorted().toList()) names.add(fd.getFileName().toString()); }
            System.err.println("plantAct: /proc/thread-self/fd " + names);
        }
    }
    /** The exec'ing thread's own open in the window, no O_CLOEXEC, kept at 202. */
    static void own(String where) throws Throwable {
        long fd = require(call(257, -100, string(SCRATCH.resolve("own-file").toString()).address(), 0, 0), "own open " + where);
        require(call(33, fd, 202), "own dup2"); close(fd); System.err.println("own: descriptor 202 opened " + where);
    }
    /** Task count and the two /proc links, on stderr. (Files.list opens a directory, close-on-exec, closed before it returns.) */
    static void census(String where) throws IOException {
        long tasks; try (var list = Files.list(Path.of("/proc/self/task"))) { tasks = list.count(); }
        System.err.println("census " + where + ": tasks " + tasks + ", self " + Files.readSymbolicLink(Path.of("/proc/self"))
                + ", thread-self " + Files.readSymbolicLink(Path.of("/proc/thread-self")));
        for (String table : List.of("/proc/self/fd", "/proc/thread-self/fd")) {
            List<String> links = new ArrayList<>();
            try (var list = Files.list(Path.of(table))) { for (Path fd : list.sorted().toList()) links.add(fd.getFileName() + "=" + Files.readSymbolicLink(fd)); }
            System.err.println("census " + where + ": " + table + " " + links);
        }
    }
    /** The descriptor HotSpot holds on the runtime image (a link ending in /lib/modules), from /proc/self/fd. */
    static long modulesFd() throws IOException {
        try (var list = Files.list(Path.of("/proc/self/fd"))) {
            for (Path fd : list.toList()) { try { if (Files.readSymbolicLink(fd).toString().endsWith("/lib/modules")) return Long.parseLong(fd.getFileName().toString()); } catch (IOException e) { } }
        }
        throw new IOException("no descriptor on lib/modules");
    }
    // ---- end of the scaffold ----
'''

def edit(text, knobs):
    for knob in knobs:
        if knob == 'scaffold':
            text = text.replace('    static void run(String[] args) throws Throwable {', SCAFFOLD + '    static void run(String[] args) throws Throwable {', 1)
            text = text.replace('        descriptors(scratch, tmp);\n', '        SCRATCH = scratch; TMP = tmp; descriptors(scratch, tmp);\n', 1)
        elif knob == 'mainstart':
            text = text.replace('        try { run(args); }', '        try { String s = System.getenv("PLANT_START"); if (s != null) plantWarm(); if ("main".equals(s)) plantStart(); run(args); }', 1)
        elif knob == 'unshare':
            text = text.replace('call(436, 3, 0xffffffffL, 0), "close inherited descriptors"', 'call(436, 3, 0xffffffffL, 2), "close inherited descriptors"', 1)
        elif knob == 'cloexec':   # round 2: step 1 with CLOSE_RANGE_UNSHARE | CLOSE_RANGE_CLOEXEC (flags 6); the copy is marked, not closed
            text = text.replace('call(436, 3, 0xffffffffL, 0), "close inherited descriptors"', 'call(436, 3, 0xffffffffL, 6), "close inherited descriptors"', 1)
        elif knob == 'step3cloexec':   # round 2: step 3 with flags 6, labelled "close before execve"
            text = insert(text, '"execve"', '        require(call(436, 3, 0xffffffffL, 6), "close before execve");\n', after=False)
        elif knob == 'fdinfo':   # round 2: after step 1, the exec'ing thread's own fdinfo for 3 against the leader's (the close-on-exec bit)
            text = insert(text, 'close inherited descriptors',
                '        for (String t : List.of("/proc/thread-self/fdinfo/3", "/proc/self/fdinfo/3")) { '
                'try { System.err.println("fdinfo " + t + ": " + Files.readAllLines(Path.of(t)).stream().filter(x -> x.startsWith("flags")).findFirst().orElse("?")); } catch (IOException e) { System.err.println("fdinfo " + t + ": " + e); } }\n',
                after=True)
        elif knob == 'keepmodules':
            text = text.replace('        require(call(436, 3, 0xffffffffL, 0), "close inherited descriptors");',
                '        long m = modulesFd(); System.err.println("keeping descriptor " + m + " (lib/modules)"); '
                'if (m > 3) { require(call(436, 3, m - 1, 2), "close inherited descriptors"); require(call(436, m + 1, 0xffffffffL, 0), "close above modules"); } '
                'else require(call(436, 4, 0xffffffffL, 2), "close inherited descriptors");   // step 1 with lib/modules kept', 1)
        elif knob == 'nodomain':
            text = text.replace('            require(call(446, rules, 0), "restrict self");', '            System.err.println("restrict self: skipped (no domain)");', 1)
        elif knob == 'threadself':
            text = text.replace('"/proc/self/fd/"', '"/proc/thread-self/fd/"', 1)
        elif knob == 'recheck':
            text = insert(text, 'close inherited descriptors', '        descriptors(SCRATCH, TMP);\n', after=True)
        elif knob == 'step3':
            text = insert(text, '"execve"', '        require(call(436, 3, 0xffffffffL, 0), "close before execve");\n', after=False)
        elif knob.startswith('at:') or knob.startswith('before:'):
            after = knob.startswith('at:'); _, label, code = knob.split(':', 2)
            text = insert(text, label, '        ' + code + '\n', after=after)
        else: raise SystemExit('unknown knob ' + knob)
    return text

def insert(text, label, code, after):
    lines = text.split('\n'); hits = [i for i, l in enumerate(lines) if label in l]
    if len(hits) != 1: raise SystemExit('label %r found %d times' % (label, len(hits)))
    i = hits[0] + (1 if after else 0)
    lines[i:i] = code.rstrip('\n').split('\n'); return '\n'.join(lines)

FORM = ['scaffold', 'unshare', 'threadself', 'recheck', 'step3']   # round 1's form: step 1 flags 2 (closes), step 3 flags 0 (closes)
FORM6 = ['scaffold', 'cloexec', 'threadself', 'recheck', 'step3cloexec']   # round 2's form U': steps 1 and 3 flags 6 (mark close-on-exec, close nothing)
PLANT_AFTER_CLOSE = 'at:close inherited descriptors:plantAct();'
PLANT_AFTER_RESTRICT = 'at:restrict self:plantAct();'
VARIANTS = {
    # the form's (p1) and (p2b) on main's helper (the brief): the planted thread acts after the close, with the close's flags as main
    # has them and with CLOSE_RANGE_UNSHARE. One class each; PLANT_MODE picks (p1) open200 or (p2b) dup1 at run time.
    'main-after-close':        ['scaffold', 'mainstart', PLANT_AFTER_CLOSE],
    'unshare-after-close':     ['scaffold', 'mainstart', 'unshare', PLANT_AFTER_CLOSE],
    # the re-check's table after the unshare: /proc/self/fd (the leader's) against /proc/thread-self/fd (the exec'ing thread's)
    'unshare-recheck-self':    ['scaffold', 'mainstart', 'unshare', 'recheck', PLANT_AFTER_CLOSE],
    'unshare-recheck-thread':  ['scaffold', 'mainstart', 'unshare', 'threadself', 'recheck', PLANT_AFTER_CLOSE],
    # (p2a): the planted thread acts after "restrict self", before the close; on main and on the form
    'main-after-restrict':     ['scaffold', 'mainstart', PLANT_AFTER_RESTRICT],
    'form-after-restrict':     FORM + ['mainstart', PLANT_AFTER_RESTRICT],
    # the whole form (U, section 2's steps 1 to 4) with (p1)/(p2b) after step 1, and (p3) before and after step 3
    'form-after-close':        FORM + ['mainstart', PLANT_AFTER_CLOSE],
    'form-own-before3':        FORM + ['at:close inherited descriptors:own("before step 3");'],
    'form-own-after3':         FORM + ['at:close before execve:own("after step 3");'],
    # (p5), the reviewer's: a thread the EXEC'ING THREAD starts after step 1. clone shares current->files, so it holds the private table.
    'form-p5-after3':          FORM + ['at:close before execve:plantStart(); plantAct();'],
    # its two inherited conditions apart: the domain alone (started after "restrict self", before step 1) and the table alone (no restrict)
    'form-p5-restrict':        FORM + ['at:restrict self:plantStart(); plantAct();'],
    'form-p5-nodomain':        FORM + ['nodomain', 'at:close before execve:plantStart(); plantAct();'],
    # the same thread with the runtime image's descriptor kept across step 1, started after step 1 and before step 3 (which closes it again)
    'form-keep-p5-step1':      ['scaffold', 'keepmodules', 'threadself', 'recheck', 'step3', 'at:step 1 with lib/modules kept:plantStart(); plantAct();'],
    # a class not yet loaded, loaded by the exec'ing thread: after step 3 (in the window) and, the control, after "restrict self"
    'form-load-window':        FORM + ['mainstart', 'at:close before execve:Class.forName("java.util.concurrent.Exchanger"); System.err.println("loaded in the window");'],
    'form-load-control':       FORM + ['mainstart', 'at:restrict self:Class.forName("java.util.concurrent.Exchanger"); System.err.println("loaded before step 1");'],
    # the same load with the lib/modules descriptor kept across step 1 (the rest unshared and closed; step 3 closes it before execve)
    'form-keep-modules-load':  ['scaffold', 'keepmodules', 'threadself', 'recheck', 'step3', 'mainstart', 'at:step 1 with lib/modules kept:Class.forName("java.util.concurrent.Exchanger"); System.err.println("loaded in the window with lib/modules kept");'],
    # main's helper when execve itself fails (the command lies in the denied store: Landlock refuses the exec): the stop path after the close
    'main-plain':              ['scaffold', 'mainstart'],
    # the stop path alone, after step 1: throw as the re-check would, with no plant
    'form-stop-window':        FORM + ['mainstart', 'at:close before execve:if (System.getenv("PLANT_STOP") != null) throw new IOException("planted stop after step 1");'],
    # the window's census: the task count and the two /proc links at step 1 and right before execve
    'form-census':             FORM + ['at:close inherited descriptors:census("step1");', 'before:"execve":census("exec");'],

    # ---- round 2: the form U' with flags 6 (CLOSE_RANGE_UNSHARE | CLOSE_RANGE_CLOEXEC) at steps 1 and 3 ----
    # (p1)/(p2b): another thread acts after step 1; the exec closes the marked copy, so the command has neither
    'f6-after-close':          FORM6 + ['mainstart', PLANT_AFTER_CLOSE],
    # (p2a): another thread replaces 1 after "restrict self", before step 1; step 2 re-reads the copy and stops (exit 2, not 139)
    'f6-after-restrict':       FORM6 + ['mainstart', PLANT_AFTER_RESTRICT],
    # (p3): the exec'ing thread's own open, before step 3 (marked by step 3, closed) and after step 3 (reaches the command, U4's edge)
    'f6-own-before3':          FORM6 + ['at:close inherited descriptors:own("before step 3");'],
    'f6-own-after3':           FORM6 + ['at:close before execve:own("after step 3");'],
    # (p7): a class not yet loaded, loaded by the exec'ing thread after step 3 (THE round-1 139 path); control after "restrict self"
    'f6-load-window':          FORM6 + ['mainstart', 'at:close before execve:Class.forName("java.util.concurrent.Exchanger"); System.err.println("loaded in the window");'],
    'f6-load-control':         FORM6 + ['mainstart', 'at:restrict self:Class.forName("java.util.concurrent.Exchanger"); System.err.println("loaded before step 1");'],
    # (p5): a planted stop after step 1 (the re-check's failure path): exit 2 with its line, not 139
    'f6-stop-window':          FORM6 + ['mainstart', 'at:close before execve:if (System.getenv("PLANT_STOP") != null) throw new IOException("planted stop after step 1");'],
    # (p8): a thread the EXEC'ING THREAD starts after step 1, released after step 3; step 3 leaves it on the first copy
    'f6-p8':                   FORM6 + ['at:close inherited descriptors:plantStart();', 'at:close before execve:plantAct();'],
    # the fdinfo of descriptor 3 after step 1: the exec'ing thread's own against the leader's (the close-on-exec bit)
    'f6-fdinfo':               FORM6 + ['fdinfo'],
    # the census on the flags-6 form
    'f6-census':               FORM6 + ['at:close inherited descriptors:census("step1");', 'before:"execve":census("exec");'],
}

if __name__ == '__main__':
    base = pathlib.Path(sys.argv[1]).read_text(); out = pathlib.Path(sys.argv[2])
    for name, knobs in VARIANTS.items():
        d = out / name; d.mkdir(parents=True, exist_ok=True); (d / 'NativeDomain.java').write_text(edit(base, knobs))
        print(name, ' '.join(knobs))
