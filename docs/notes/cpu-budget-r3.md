# M5-cpubudget: diff review round 2 repair

Builder, 2026-10-09, on `M5-cpubudget`, after rejection `58faa817`.
The review is `docs/reviews/M5-cpubudget.md`, finding D3.

Linux's `/proc/<pid>/stat` embeds the process name as bytes. A program can
set a name that is not UTF-8, and the kernel can truncate a multibyte name
at its 15-byte limit. `Files.readString` decodes UTF-8 by default; its
`MalformedInputException` is an `IOException`. Treating that exception as
an exited process caused the previous repair to omit a running descendant
from cleanup, allowing its work to continue past the end reading E.

Both stat reads now use one shared reader: `Files.readAllBytes`, decoded
with `StandardCharsets.ISO_8859_1`. This preserves every byte, including
invalid UTF-8, and leaves the ASCII state and parent fields after the last
closing parenthesis available for parsing. Process names do not determine
whether the process is retained or signalled.

A descendant stat read error now removes a process only when
`Files.notExists` confirms that its `/proc/<pid>` directory is gone. An
indeterminate existence check retains the process for signalling and the
existing bounded cleanup. The task-directory reader uses the same rule:
if enumeration fails while the process might remain, assume workers might
remain too. A read error cannot establish that a zombie leader's workers
have ended. All streams remain closed and enumeration remains bounded to
two entries. The stopped-tier read uses the same byte reader and still
withholds the cleanup acknowledgement if its state cannot be read.

Validation uses the unchanged review `run.sh`, without `--fixed`, followed
by one foreground `make gate` and final `make t0`. Results and tables go in
`docs/runs/M5.md`. No fixtures, trusted paths, governance, probe settings,
budgets or input counts change.
