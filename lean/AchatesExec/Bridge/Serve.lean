import AchatesExec.Bridge.Json

/-!
# The command line of a generated model executable

A generated `Main` (`docs/naming.md`, "The registry protocol") is a list of entries, one for each
method it models, and a call of `Bridge.serve`. This module is the loop around the entries, written
once here so that a generated `Main` holds nothing but the registry.

* `<exe> --list` writes the method ids of the registry, one on each line, and exits 0.
* `<exe> <method id>` reads input lines from stdin (`docs/value-format.md` section 1.1), and for each
  one writes the output line of that call to stdout and flushes it, before it reads the next line. At
  the end of the input it exits 0.
* An input line that is not a line of the format for this method has no outcome (the format has no
  `fail` code for it; `docs/decisions.md`, M1-T4b item 2). The loop then writes
  `input line <n>: <error id>: <detail>` to stderr and exits 1, with the outputs of the lines before
  it already written. The runner reports the call as a crash.
* An unknown method id, or any other arguments, is a usage error: a message on stderr and exit 2.

A line is handed to the entry without its `\n`. A blank line is a line (and a syntax error); the end
of the input is what `getLine` reports with an empty string.
-/

namespace Bridge

/-- One method of a generated registry: an input line (without its `\n`) to the output line of the
call, or the error that says the line is not an input line of this method. -/
abbrev Entry := String → Except ValueError String

/-- The line without the one `\n` that `getLine` keeps. -/
def chomp (raw : String) : String :=
  if raw.endsWith "\n" then raw.dropEnd 1 |>.toString else raw

/-- Serve one method: a line in, a line out, flushed, until the end of stdin. Returns the exit code. -/
def serveLines (entry : Entry) : IO UInt32 := do
  let stdin ← IO.getStdin
  let stdout ← IO.getStdout
  let mut n := 0
  repeat
    let raw ← stdin.getLine
    if raw.isEmpty then break
    n := n + 1
    match entry (chomp raw) with
    | .ok out =>
      stdout.putStrLn out
      stdout.flush
    | .error e =>
      IO.eprintln s!"input line {n}: {e.message}"
      return 1
  return 0

/-- The whole command line of a generated executable: `--list`, or a method id and the lines on
stdin. The exit codes are 0, 1 (a bad input line) and 2 (usage). -/
def serve (registry : List (String × Entry)) (args : List String) : IO UInt32 := do
  match args with
  | ["--list"] =>
    for (id, _) in registry do
      IO.println id
    return 0
  | [id] =>
    match registry.lookup id with
    | some entry => serveLines entry
    | none =>
      IO.eprintln s!"unknown method: {id}"
      return 2
  | _ =>
    IO.eprintln "usage: <exe> --list | <exe> <method id>   (input lines on stdin, output lines on stdout)"
    return 2

end Bridge
