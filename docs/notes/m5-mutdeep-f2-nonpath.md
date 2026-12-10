# M5-mutdeep-f2: a value the tracer reads from the kernel that is not a path where its code assumes one (architect, 2026-10-14)

The evidence for the eighth note of 2026-10-14 to the fourth amendment (`plan/M5-tasks.md`;
decision "M5-mutdeep-f2, step 1, a value the tracer reads that is not a path"), after the
builder's stop at T1 on `1020cfb4` (recorded at `abcb440b`).

## The stop, read from the builder's record

`docs/notes/m5-mutdeep-f2-domain-data/j10-U/T1-stopped/`.

- T1's plant changes one fast-test source, so `compileTestJava`, `testClasses` and the class
  verification run. The owner then stops: `NullPointerException: Cannot invoke
  "java.nio.file.Path.resolve(java.nio.file.Path)" because "<local5>" is null`. T rejects the
  record (no end row), exit 2.
- The record's last processes are `scripts/jar-complete.sh`:44's pipeline. Pid 76175 is
  `comm -23 /dev/fd/63 /dev/fd/62`. Its last row is `locale-archive`, and its open of
  `/dev/fd/63` has no row.
- So the failed call is that open. `comm` reopens, by path, a pipe that bash's process
  substitution made. The open succeeds. At its exit, `record` reads the returned descriptor's
  link (`pipe:[n]`), `raw` takes it for a relative path, and `canonical`'s walk has no root.
  The builder named this route and claimed no pid. Part B below reproduces it.
- X5 names a literal for a descriptor *argument* that has no path. It says nothing of a
  *returned* descriptor that has none. The builder was right to stop.

## The probe

`probe.py` has three parts.
- **Part A** reads the kernel directly, with no tracer. For each kind of object a descriptor can
  hold, it reads:
  - the string `readlink` gives for `/proc/self/fd/<n>`;
  - the object the kernel reaches through that link (`stat` with follow: its type, `st_dev`,
    `st_ino`, `st_nlink`);
  - what the kernel's `stat` of the string reaches;
  - whether `open()` of the link by path succeeds, and what the new descriptor's link reads.

  Then it reads a working directory and a descriptor deeper than `PATH_MAX`, a deleted working
  directory, the procfs root, path arguments the kernel cannot read, calls that do not follow
  their final link, `openat2`'s `RESOLVE_IN_ROOT`, and whether this container lets a process take
  another root or mount namespace.
- **Part B** compiles the branch's `NativeTrace` and `NativeDomain` at `abcb440b` and runs them,
  alone, on a Python stand-in, once for each member. It prints the rows the stand-in's calls
  produced between two marker opens, with the tracer's exit and its STOP line. It also runs
  `bash -c 'comm -23 <(printf …) <(printf …)'`, the T1 route.
- **Part C** shows four facts of `java.nio`'s `UnixPath` that the tracer relies on.

Everything is made beneath one new directory of `/var/tmp` and removed at the end. It was run
from the worktree's root as `python3 -B docs/notes/m5-mutdeep-f2-nonpath/probe.py`: exit 0,
7.9 s wall. Its output is `probe.out`. Four earlier runs, made while the probe was being
extended, gave the same readings in every line they share.

The host: uid 1000, Yama `ptrace_scope` 1, kernel 6.14. The file systems:
- the checkout, `/cache` and `/home/agent`: ext4;
- `/` (and so `/tmp`, `/var/tmp`, `/usr`, `/opt`): one overlay, whose layers all lie beneath one
  host directory, `/var/lib/containerd/io.containerd.snapshotter.v1.overlayfs`;
- `/proc`: procfs;
- `/dev`: tmpfs (`inode64`).

Read from `/proc/self/mountinfo`.

## What it shows

**A descriptor's link is the kernel's description of the object, and a path only when the object
has one** (Part A).

| object | `readlink` of `/proc/self/fd/<n>` | the kernel's object (`stat`, follow) | `stat` of the string | `open()` of the link by path |
|---|---|---|---|---|
| a pipe (either end) | `pipe:[n]` | fifo | ENOENT | ok; the new descriptor reads `pipe:[n]` |
| a unix socket | `socket:[n]` | socket | ENOENT | ENXIO |
| eventfd, epoll, inotify, timerfd, pidfd | `anon_inode:[eventfd]`, `anon_inode:[eventpoll]`, `anon_inode:inotify`, `anon_inode:[timerfd]`, `anon_inode:[pidfd]` | no file type (mode 600; pidfd 700) | ENOENT | EACCES |
| `/proc/self/ns/net` | `net:[n]` | regular file, mode 444 | ENOENT | ok; reads `net:[n]` |
| a memfd | `/memfd:probe (deleted)` | regular file, nlink 0 | ENOENT | ok; reads the same |
| an `O_TMPFILE` file | `<dir>/#<ino> (deleted)` | regular file, nlink 0 | ENOENT | ok; reads the same |
| a deleted file, with a decoy file named `<name> (deleted)` | `<dir>/<name> (deleted)` | regular file, nlink 0 | **another object** (the decoy) | ok; reads the same |
| a deleted directory | `<dir>/<name> (deleted)` | directory, nlink 0 | ENOENT | ok; reads the same |
| a name with a newline; a name with bytes not UTF-8 | the name's bytes | regular file | the same object | ok; reads the name |
| `/dev/null` | `/dev/null` | char device | the same object | ok |
| a directory 4,455 bytes deep (22 levels) | ENAMETOOLONG (no string) | directory | — | — |
| a file opened relative to it | ENAMETOOLONG | regular file | — | — |
| an `O_PATH\|O_NOFOLLOW` open of a link to a directory | the link's path | **the link itself** (`fstat` says link) | the directory (`lstat` of the string: the link) | — |

- The working directory reads as the descriptors do:
  - deep: `readlink` ENAMETOOLONG, while `stat`, `lstat` of `/proc/self/cwd/x` and `getdents64`
    on the descriptor all work;
  - deleted, with a decoy directory named `<name> (deleted)`: the string reaches the decoy,
    `open("x")` is ENOENT, and `lstat` of `/proc/self/cwd/..` is the deleted directory's
    parent.
- `/dev/fd` is the ordinary link `/proc/self/fd`, and `open` of `/dev/fd/<read end>` succeeds.
- `io_uring_setup` is refused (EPERM).

So:
- The string is the object's path exactly when the kernel's `stat` of it reaches the object the
  kernel reaches through the link. Every other string in the table names no object, or another
  one.
- A successful `open` can return a pipe, a namespace, a memfd, an unnamed or deleted file, or a
  deleted directory. It cannot return a socket or any of the five anonymous inodes, which the
  kernel refuses to reopen.

**A link the kernel writes for its reader** (Part A): `/proc/./self` reads the probe's own pid,
and `/proc/self/../self/fd` is the probe's own. The procfs root is inode 1 of a file system of
type `0x9fa0`.

**A name the kernel does not resolve** (Part A):
- `openat(AT_FDCWD, …)`: address 0 is EFAULT, an unmapped address (1) is EFAULT, and the empty
  name is ENOENT;
- `pread` of `/proc/self/mem` at address 1 is EIO;
- `execveat(<fd of /usr/bin/true>, "", AT_EMPTY_PATH)` runs it, and with NULL is EFAULT.

**A call's own resolution** (Part A):
- `open(<link to a directory>, O_NOFOLLOW|O_DIRECTORY)` is ENOTDIR;
- `O_PATH|O_NOFOLLOW` opens the link itself;
- `openat2(<fd of r>, "/only-in-r", RESOLVE_IN_ROOT)` opens `r/only-in-r`, and `/missing-in-r` is
  ENOENT beneath `r`.

**Another root or mount namespace** (Part A): in a child,
- `unshare(CLONE_NEWUSER)`, `unshare(CLONE_NEWNS)`, `chroot` and `mount` of a procfs are each
  refused (EPERM);
- the probe's `/proc/self/root` is `/` by `st_dev` and `st_ino`.

**The branch's tracer at `abcb440b`** (Part B, alone):

| member | the built tracer |
|---|---|
| a pipe reopened through `/dev/fd/<n>` or `/proc/self/fd/<n>`; `bash -c 'comm -23 <(…) <(…)'`; `/proc/self/ns/net` | **stops** with the builder's NullPointerException |
| a working directory deeper than `PATH_MAX`, then `open("x")` | **stops**: `readlink /proc/<pid>/cwd errno=36`, read as X3 |
| `O_TMPFILE` | **stops**: "successful openat requires directory" (`O_TMPFILE` carries `O_DIRECTORY`'s bit) |
| an unmapped path address | **stops**: `pread memory string errno=5`, read as X3 |
| a memfd reopened; `fexecve` of a memfd | real path `/memfd:probe (deleted)`, `/memfd:true (deleted)`: a name at `/` |
| a deleted file with a decoy | real path the decoy, `<scratch>/gone (deleted)`, regular file |
| a deleted working directory with a decoy, `open("x")` refused | real path the decoy's `x`, regular file |
| `/proc/./self/fd/3/missing` refused; exec of `/proc/./self/fd/4` | the tracer's own `/opt/java/openjdk/lib/modules/missing`; the tracer's own record, `trace.tsv` |
| a relative link `../…/proc/self/fd/3`, then `/missing`; exec through `../…/proc/self/fd/4` | `<scratch>/proc/self/fd/3/missing`, `<scratch>/proc/self/fd/4`: the link's `..` dropped |
| `open("../missing")` from `<scratch>/sub` | `<scratch>/sub/missing`: the `..` dropped |
| `/proc/self/cwd/../missing` | `/proc/<pid>/missing` |
| `open(<link to a directory>, O_NOFOLLOW\|O_DIRECTORY)` refused | the link's target directory, type directory |
| `open(<link>, O_PATH\|O_NOFOLLOW)` | the target directory, type **`link`**, which no record reader accepts (`TraceRecord`'s type set) |
| `openat2(<fd of r>, "/missing-in-r", RESOLVE_IN_ROOT)` refused | `/missing-in-r`, at `/` |
| `open(NULL)`, `open("")` | the working directory, type directory (in T, N2's unlisted directory) |
| a socket or an eventfd reopened (refused) | the literal `/proc/<pid>/fd/<n>`, type other: right |
| names with a newline and with bytes not UTF-8, opened and reopened | by bytes: right |
| `/proc/self/../self/fd/3/missing` | right, by luck: `Path.relativize` collapses `../self` (Part C) |

**Why** (Part C):
- `Path.of("pipe:[7]").getRoot()` is null.
- `Path.of("pipe:[7]").toUri()` is resolved against the JVM's own working directory.
- `Path.of("/proc/self/fd").toUri()` gains a slash from the JVM's own lookup, and
  `Path.of(URI)` drops a trailing slash.
- `raw`'s form for relative bytes (`Path.of(URI "file:///<bytes>")`, its root relativized) turns
  `../../x` into `x`, `a/../b` into `b` and `./x` into `x`.
- `context`'s `Path.of("/proc/self").relativize(Path.of("/proc/self/cwd/../missing"))` is
  `missing`.

So `Path.relativize` collapses `.` and `..` by their text. The walk's own rule is to follow a
link before `..` (the `procContext…SymlinkBeforeDotDot…` case), and the collapse goes against
it.

## Measured on the builder's records

- **Base T's final record** (`j10-U/final-base/opens.tsv.gz`, 282,562 rows):
  - None of these: a row naming a memfd, `(deleted)` or `/ns/`; an `O_TMPFILE` open; a result
    -14 (EFAULT); a refused open whose type is directory with result -2 (an empty name).
  - No successful open returned a descriptor without a path: the built tracer would have stopped
    on one.
  - 2 `openat2`, 2 `execveat`, 1,283 opens with `O_NOFOLLOW`.
    - Two of the `O_NOFOLLOW` opens are refused with ELOOP and name a link's target directory:
      `catalog-snapshot-…/checkout/parent-link/` and `…/ignored-parent/`, both beneath `/tmp`.
  - 4 opens of a name with a newline and 4 of a name with bytes not UTF-8, each right, by
    bytes.
  - 13,954 rows whose absolute path differs from their real path.
- **T1's stopped record** (6,419 rows): no row of a returned descriptor without a path; `comm`'s
  open of `/dev/fd/63` has no row.

## Read in the kernel's source, not on this host

As recalled for 6.x:
- `proc_fd_link`, `proc_cwd_link`, `proc_root_link`, `proc_exe_link` and `proc_ns_get_link`
  jump to their object (`nd_jump_link`). Their `readlink` is `d_path`, which:
  - appends ` (deleted)` to an unlinked dentry;
  - gives `<fs>:[<ino>]` (pipefs, sockfs, nsfs) or `anon_inode:<name>` for a pseudo file system;
  - is relative to the reader's root.
- `getname` refuses a name longer than `PATH_MAX`, an empty name without `LOOKUP_EMPTY`, and a
  faulting address.

The rules in the eighth note rest on the measured outcomes above, not on this reading. In
particular, Y1's check needs no list of the kernel's link kinds.
