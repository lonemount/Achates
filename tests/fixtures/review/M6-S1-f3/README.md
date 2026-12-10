# Review set M6-S1-f3

Reviewer fixtures for `docs/reviews/M6-S1-f3.md`, the step on the diff `main...M6-S1-f3`: `mutation/NativeDomain.java`'s
`execute` makes the exec'ing thread's table its own and marks 3 and up close-on-exec (`close_range(3, ~0U, CLOSE_RANGE_UNSHARE |
CLOSE_RANGE_CLOEXEC)`), checks 0, 1 and 2 again on `/proc/thread-self/fd`, marks again, and execs (`docs/notes/m6-s1-f3-form.md`,
U′, sections 2, 4 and 8). `step0/` holds the probes of the form's step 0 (rounds 1 and 2; its own README); `run.sh` never runs them.

**Property.** No descriptor other than 0, 1 and 2, as the helper checked them, is in the command's table at its start, whatever
another thread of the helper does; and every stop before the execve's point of no return is exit 2 with its line.

| file | what |
|---|---|
| `run.sh [<repo root>]` | the gate's run: compiles `tools/Table.java`, which copies the checkout's helper, inserts `tools/RvPlant.java`'s calls at its label strings, compiles the copy and runs 17 cases; exit 0 when each is as it says |
| `run.sh --plants [<repo root>]` | by hand: nine wrong forms of `execute` (W1–W9), each made by a text edit of the checkout's helper, each with the cases that must catch it; exit 0 when every form is red |
| `run.sh --record [<repo root>]` | by hand (reads git): (p4) on `main`'s helper (`53511791`) and the checkout's, then the 17 cases on `main`'s, a record |
| `tools/Table.java` | the driver: the cases, the wrong forms, the helper's run (java as `NativeDomain.command` gives it, a fixed environment, stdin `/dev/null`, stdout and stderr beneath the owner, the store denied). The census command is `bash -c 'ls /proc/$$/fd; echo reached'`: bash forks `ls`, which lists bash's own table at the command's start |
| `tools/RvPlant.java` | the plants, compiled beside the copy; a planted thread is held by latches the exec'ing thread releases at a label and waits for (no timer); buffers in the global arena; call sites linked before `run` |
| `reads` | the declaration: `mutation/NativeDomain.java` |
| `records/step2.txt` | the runs recorded in the review: the three modes, the builder's own plants run again on both helpers, and the builder's module case on the wrong forms it does not catch |

The cases. "Another thread" is a thread started before `run`, so outside the domain; "after the start check" is at "restrict self".

| case | plant | the branch's outcome | row |
|---|---|---|---|
| `restore1` | another thread puts the outside file on 1, then after step 1 puts the old 1 back | step 2 stops, exit 2, naming descriptor 1 (it reads the copy, `/proc/thread-self`; the leader's `/proc/self` holds the old 1 again) | U3 |
| `closed1` | another thread closes 1 | step 2 stops: `NoSuchFileException: /proc/thread-self/fd/1` | U3 |
| `tmp1` / `tmp1-granted` | a `/tmp` file onto 1, without and with `--tmp` | stops / runs and writes its table into the `/tmp` file (the re-check has the run's `tmp`) | U3 |
| `scratch1` | a scratch file onto 1 | runs and writes its table there (the re-check has the run's scratch) | U3 |
| `before200` | the denied file, no `O_CLOEXEC`, onto 200 before step 1 | table 0, 1, 2 | U2 |
| `high` | the same at the open-files soft limit less one (524287 here) | table 0, 1, 2 | U2 |
| `after3-200` | the same after step 3 | table 0, 1, 2 | U1 (Ψ4) |
| `own-between` | the exec'ing thread's own open onto 202 between the re-check and step 3 | table 0, 1, 2 | U4 |
| `p8` | a thread the exec'ing thread starts after step 1; its open onto 201 after step 3 | table 0, 1, 2 | U4 (O2) |
| `refused` | none; the command in the denied store | exit 2, `execve: errno 13` | U6 (O1) |
| `churn` ×6 | another thread makes descriptors for the whole run (open, `pipe2`, `socketpair`, `eventfd2`, `dup2` to 1000–1015, none close-on-exec) and from "restrict self" on flips 1 between the outside file and the old 1 | each run stops naming descriptor 1 or gives the command 0, 1, 2; the outside file is never written | U1, U3 |

The wrong forms and what catches them: W1 the re-check on `/proc/self/fd` (`restore1`); W2 no `CLOSE_RANGE_UNSHARE` (`after3-200`,
`churn`); W3 no re-check (`restore1`, `closed1`, `tmp1`); W4 the re-check always allowing `/tmp` (`tmp1`); W5 the range ending at
65535 (`high`); W6 no step 3 (`own-between`); W7 step 3 without the unshare (`p8`); W8 step 1 closing, round 1's form (`restore1`,
`refused`: 139); W9 step 3 closing (`refused`: 139). The builder's module case (`MutationDomainTableTest`) catches the four the form's
section 7 names (W2, W3, W8, W9) and passes W1, W4, W5, W6 and W7 (`records/step2.txt`).

On `main`'s helper 13 of the 17 cases are not as they say (`--record`). No file here carries the `// achates-fixture` marker: the
driver and the plants are the reviewer's own. About 5 CPU s, 3 s wall.
