"""The fourteenth note's plants: O_PATH handles, then reads through them (run under NativeTrace by probe.sh).

    python3 -I -S handles.py CHECKOUT SCRATCH TRACES

Every handle is os.open(..., O_PATH) (Python adds O_CLOEXEC: flags 2621440, the domain's own). Each later read
goes through another call the tracer sees: a reopen of /proc/self/fd/<n>, an openat relative to a directory
handle, or an exec of the handle (fexecve: execveat with AT_EMPTY_PATH). Each step prints one line naming its
paths, so the rows can be matched to the plant without reading the trace for it.
"""
import os
import sys

checkout, scratch, traces = sys.argv[1:4]


def reopen(fd):
    with open("/proc/self/fd/%d" % fd, "rb") as f:
        return len(f.read(1))


def handle_then_reopen(label, path):
    fd = os.open(path, os.O_PATH)
    n = reopen(fd)
    os.close(fd)
    print("%s\thandle, then /proc/self/fd reopen (%d byte)\t%s" % (label, n, path))


# P0, the class: a handle on each regular file of / (found by listing, no name typed), nothing read.
for name in sorted(os.listdir("/")):
    path = "/" + name
    if os.path.isfile(path) and not os.path.islink(path):
        os.close(os.open(path, os.O_PATH))
        print("P0\thandle only\t%s" % path)

# P1: the worktree's source text.
handle_then_reopen("P1", os.path.join(checkout, "docs/testing.md"))
# P2: a checkout file that is not source text.
handle_then_reopen("P2", os.path.join(checkout, "mutation/brackets.tsv"))
# P3: a directory handle on the checkout, then an openat beneath it.
d = os.open(os.path.join(checkout, "mutation"), os.O_PATH | os.O_DIRECTORY)
f = os.open("nests.txt", os.O_RDONLY, dir_fd=d)
n = len(os.read(f, 1))
os.close(f)
os.close(d)
print("P3\tdirectory handle, then openat beneath it (%d byte)\t%s" % (n, os.path.join(checkout, "mutation/nests.txt")))
# P4: an entry in a store's exact layout (a listing's own store).
handle_then_reopen("P4", os.path.join(scratch, "store/gate/ab", "ab" + "0" * 62))
# P5: an entry of the session store's stand-in (--shared).
handle_then_reopen("P5", os.path.join(scratch, "shared/entry"))
# P6: a file beside the tracer's own record (--traces).
handle_then_reopen("P6", os.path.join(traces, "evidence"))
# P7: an exec through a handle.
fd = os.open("/usr/bin/true", os.O_PATH)
pid = os.fork()
if pid == 0:
    os.execve(fd, ["true"], {})
_, status = os.waitpid(pid, 0)
os.close(fd)
print("P7\thandle, then fexecve (status %d)\t/usr/bin/true" % status)
