# Review set M6-G7 (round 1)

The reviewer's fixtures for M6-G7: the free descriptor-race observer in `mutation/NativeTraceProbe.java` (`descriptorRace` with
`raceTable`, `RaceGetdents` and `raceEntrySize`) and its case in `MutationNativeTraceTest`. Untrusted task. The verdict and the reading
are in `docs/reviews/M6-G7.md`, "Round 1".

**The property** comes from the M6-G7 row (`plan/M6-tasks.md`), C1-S5-f1's item 11 (`plan/C1-tasks.md`) and Ξ1 (`plan/M5-tasks.md`,
the eighteenth note).
- The observer finds the marker's descriptor with one `getdents64` read per spin of the `/proc/self/fd` it opened before the window. It
  matches the link of an entry that read returned.
- Neither the table nor the opener's returned number names the target.
- Between its arming and its act, the observer opens no descriptor and makes no call the tracer traces.
- Every check of Ξ1 and of the 200 rows stays, and no check needs the race to happen.

**Run:** `tests/fixtures/review/M6-G7/run.sh [--deep] [<repo root>]`. It needs java, javac and python3, and no CLI install. The gate
form takes about 17 s wall and 26 CPU s (children's user plus sys). `--deep` takes about 25 s and 41 CPU s. There is no wall-clock
check: each traced run has a 300 s stall guard (Ξ3), against about 1 s for a run, so the set needs no `TIMED_REVIEW_SETS` entry.
`reads` declares the eight probe units; `scripts/gate.sh --prove-reads M6-G7` passes with only those.

**Files.** None carries the `// achates-fixture` marker: these are drivers, and nothing here is judged by `achates evidence`.
- `tools/Dents7.java`, compiled beside the probe's units, reads the probe's package-private members directly. 36 checks:
  - D1, the mappings: the thunk is `r-xp` and the buffer `rw-p`, both below 2 GiB, apart, at their sizes.
  - D2, the read: the i386 read gives the x86-64 `getdents64` entries on `/proc/self/fd` (byte for byte, with 40 more descriptors), on a
    directory of 300 names and on `/`. `raceEntrySize` walks the kernel's records. The names are the listing's.
  - D3, the stops, by the probe's messages: ENOTDIR on a regular file, EBADF on a closed number, ESPIPE at the rewind of a pipe, the ABI
    guard, and 0 at the end.
  - D4, one read only: 3000 names, or `/proc/self/fd` with 2900 more descriptors, stop; 2000 names fit and all come back.
  - D5, the decoder: constructed records of length 0, 8, 19 and past the read, and a truncated record, each stop.
- `tools/Observer7.java` runs the free form under `NativeTrace` and judges the record:
  - by the module test's checks, including its new ones: one open of the table, and no traced `getdents64` on it;
  - by item 11's *Not allowed* (F1's condition): the observer is the thread that loads `NativeTraceProbe$RaceGetdents`, and that load
    is its only row in the record.
  - It runs at the `set` launch (review/C1-S5-f1's: C1/SerialGC tracer and target) or the `module` launch; the target is `-Xint` in both.
  - It prints `changed <n>` and never judges it.
- `tools/plant7.py` makes private copies, each edit matching once. The plants and their required red:

  | plant | its fault | red at |
  |---|---|---|
  | `x86-all` | F1's form | the observer's `getdents64` rows |
  | `x86-window` | only the per-spin read through x86-64 | the observer's `getdents64` rows |
  | `open-window` | `/dev/null` opened and closed after each arming | the observer's `open` rows (the module test's own checks pass this plant) |
  | `table-first` | acts on the first entry outside the initial table, without its link | the iteration-100 taker: `race open got N, observer acted on M` |
  | `getdents-141` | the old i386 `getdents` | D2 |
  | `thunk-rwx` | the thunk page RWX | D1 |
  | `one-read` | the near-full guard dropped | D4 |

- `tools/Spin7.java` (`--deep` only, printed, never judged) measures one observer spin against one predicted `readlinkat`, in the same JVM.
- `records/run.txt` and `records/run-deep.txt` hold the outputs on `048624f28`, with pids and tids masked. `records/power.txt` holds the
  interleaved hit-rate measurements behind round 1's O1.
