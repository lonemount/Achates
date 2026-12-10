# M5-mutdeep-f2, the twentieth note: the agent session's own state in the home a measurement reads

Architect, 2026-10-15, on `40ec8c7d`. The answer to the builder's stop at S6's listing (`docs/notes/m5-mutdeep-f2-s6-codex-stop.md`; `docs/notes/m5-mutdeep-f2-domain-data/delta-checkpoint/measurements/`). The plan's text is the twentieth note of 2026-10-15 to the fourth amendment (`plan/M5-tasks.md`); the decision is "M5-mutdeep-f2, step 1, the agent session's own state in the home a measurement reads".

## 1. The stop, read

- Item 18's helper at `d7103325` lists the passwd home before and after both MC2 calls: its top level only (`Files.list`), each entry's name, kind, size and modification time, with `.claude` and `.claude.json` left out by name (N36). Both lists hold six entries. Only `.codex`'s time moved, a 4096-byte directory, and it went on moving after the helper ended.
- The builder runs on Codex (`agents/models.toml`, `builder`: vendor `codex`), whose CLI keeps its state in `.codex`. N36's two names are the Claude CLI's. A list typed for one agent's CLI is red for the next one.
- The helper itself does not compare the lists: it prints `item 18 measurements PASS` whatever they hold. The builder compared them by hand and stopped. That was right.

## 2. What the container says about the agent

- `ops/agent` passes `ACHATES_VENDOR=<vendor>` (the role's `vendor` in `agents/models.toml`, or `ACHATES_MODEL_OVERRIDE`'s) and mounts one docker volume at `/home/agent`: one per Claude role, one for every Codex role (`ops/agent`:83 to 88; `ops/lib.sh`:24, :179). So the sessions that can write a given home all run one vendor's CLI. A Claude role's home can hold another vendor's old entry (this architect home has a `.codex` from 2026-09-30), which no session of that home writes.
- `achates-run-agent` starts `claude` or `codex` by the same word (`ops/image/achates-run-agent`:27 to 48). Neither `CLAUDE_CONFIG_DIR` nor `CODEX_HOME` is set (the image's `ENV` lines; this session's environment), so each CLI keeps its state at its default place beneath `HOME`, the passwd home: `.claude`, `.claude.json` (and its `.claude.json.*` files), `.codex`.
- The container does not name a state directory. The vendor's word is the one statement it makes about the agent, so Ж1 derives the names from it: `.`V, and names beginning `.`V`.`.
- The sessions write `/tmp` too: this Claude session's `/tmp/cc-socks` and `/tmp/claude-1000` (their modification times 07:00 and 07:01 UTC, at the session's start).

## 3. The probe

`probe.sh` in `m5-mutdeep-f2-homeclass/`, with `Home.java` (the listing: `whole` as Ж2 has it; `top` with the helper's depth and fields; `typed`, `top` with N36's two names) and `Plant.java` (the measured stand-in: a JVM whose environment is built from nothing, with a private `HOME` and `TMPDIR`, which writes into its `user.home` as its mode says). It ran under its usage line's `env -i` (`PATH`, `JAVA_HOME`, `ACHATES_VENDOR`), with its scratch beneath `build/`; 5.4 s. Its plants are entries named `zh-*` in the passwd home, removed at its end (checked by `ls -la` after). Output: `probe.out`.

- **A.** With a private `HOME` and with none, `user.home` is `/home/agent`. The JDK takes `HOME` only when the passwd entry's directory is shorter than two characters. So a fresh `HOME` for the measured commands (the brief's first example) moves no JVM's `user.home`; and every command's `HOME` is private already (E_D).
- **B.** Vendor read: `claude`.

| plant | Ж2 (whole, V's entries left out) | the helper's form (top, typed names) |
|---|---|---|
| (ж0) no plant | equal (12 entries) | equal |
| (ж1) a new top-level file | red, 1 line | red |
| (ж2) a new file two levels down, its directory made before the first listing | red, 3 lines | equal |
| (ж3) four bytes rewritten in place, same size | red, 2 lines | red |
| (ж8) a file's mode changed, bytes and modification time not | red, 2 lines | equal |
| (ж4) the session's write into `.claude/` | equal | equal |
| (ж5) the stop's reading: a write into `.codex/`, V = `codex` | equal (1,759 entries: `.claude` listed whole) | red, `.codex`'s time, as at `40ec8c7d` |
| (ж6) a stand-in's write into `.claude/`, V = `claude` | equal: not claimed by the listing | equal |
| (ж7) no V, the session's write into `.claude/` | red, 3 lines | equal |

## 4. Why not the other forms

- **A fresh `HOME`:** part A. A home that no session writes is a container with no session in it (N36's second form). Inside a session's container the passwd entry is fixed (no root, no user namespace: refused by the docker profiles), and F13 refuses `-Duser.home`.
- **The state read from the CLI's open files, or from a quiet interval before MC2:** a timing, not a rule (the eighteenth note's class).
- **MC2's commands traced:** MC2 runs untraced, and the tracer's seccomp list holds `open`, `openat`, `openat2`, `creat`, `execve`, `execveat` and `getdents` (`NativeTrace.CALLS`), not `mkdir`, `rename`, `unlink`, `chmod` or `utimensat`. The domain's Landlock rights refuse the first three beneath the home, silently, and not `chmod`. Attributing every change by its writer is a design round.

## 5. The sweep, as read at `40ec8c7d`

- `TestReads` (T's judge): any traced row beneath `user.home` but `.gitconfig` and `.config/git` is `red-other`; `/tmp` rows are `N1-tmp-*`. `TraceKinds` (item 14's): a file beneath the home is `other` (red unless allowed; K0 allows it nowhere), `/tmp` is `tmp`. Both read only the traced tree's calls.
- No source in `mutation/` lists `/tmp` or the passwd home but the helper (`PhaseCosts`, retained under the builder's records). `NativeDomain`'s `--tmp` grants `/tmp`; it lists nothing.
- `K0` builds its own `HOME` and `TMPDIR` per owner; `RunCatalog`'s E_D does for every command (`HOME`, `XDG_CACHE_HOME`, `XDG_CONFIG_HOME`, `TMPDIR`).
- `compareStandin` (MC2) walks the stand-in's own store and looks each entry up in S2: keyed, and written by no stand-in or mutant.
- The checkout: `git status --short --ignored` after the probe shows nothing but build outputs and this note's own files. `.claude/settings.local.json`, the one file the Claude CLI may write in a project, is ignored, so the snapshot's `git ls-files -co --exclude-standard` never holds it.
