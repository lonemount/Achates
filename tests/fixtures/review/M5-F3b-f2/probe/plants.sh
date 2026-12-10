#!/usr/bin/env bash
# The reviewer's power checks of review/M5-F3b-f2 (a helper, not run by the gate): each plant is a variant of the branch's runner or of
# main's CLI classes, and run.sh must FAIL under it. Usage, from the repository root:
#   tests/fixtures/review/M5-F3b-f2/probe/plants.sh <scratch dir under build/>     prints, per plant, the run.sh lines that fail
# The record is expected/plants.txt.
set -u
root="$(pwd)"
set="$root/tests/fixtures/review/M5-F3b-f2"
out="$1"
mkdir -p "$out"
lib="$root/frontend/cli/build/install/achates/lib"
total=0
bit=0

plant_runner() {   # <name> <python replacement program over the text s>
  local name="$1" prog="$2"
  mkdir -p "$out/$name"
  python3 - "$root/mutation/RunCatalog.java" "$out/$name/RunCatalog.java" "$prog" <<'EOF'
import sys
s = open(sys.argv[1], encoding="utf-8").read()
before = s
exec(sys.argv[3])
assert s != before, "the plant changed nothing"
open(sys.argv[2], "w", encoding="utf-8").write(s)
EOF
  [ -f "$out/$name/RunCatalog.java" ] || { echo "== plant $name: its old text is not in the runner (not run)"; return; }
  run "$name" env RUNCATALOG="$out/$name/RunCatalog.java" bash "$set/run.sh" "$root"
}

plant_cli() {      # <name> <file of main's frontend/cli/src/main/java/achates/cli/>
  local name="$1" file="$2"
  mkdir -p "$out/$name/src/achates/cli" "$out/$name/classes"
  git show "main:frontend/cli/src/main/java/achates/cli/$file" > "$out/$name/src/achates/cli/$file"
  javac -nowarn -proc:none -cp "$lib/*" -d "$out/$name/classes" "$out/$name/src/achates/cli/$file"
  run "$name" env CAUSE_FIRST="$out/$name/classes" bash "$set/run.sh" "$root"
}

plant_cli_edit() { # <name> <file of the branch's frontend/cli/src/main/java/achates/cli/> <python replacement program over the text s> [<rev>]
  local name="$1" file="$2" prog="$3" rev="${4:-HEAD}"
  mkdir -p "$out/$name/src/achates/cli" "$out/$name/classes"
  git show "$rev:frontend/cli/src/main/java/achates/cli/$file" > "$out/$name/orig.java"
  python3 - "$out/$name/orig.java" "$out/$name/src/achates/cli/$file" "$prog" <<'EOF2'
import sys
s = open(sys.argv[1], encoding="utf-8").read()
before = s
exec(sys.argv[3])
assert s != before or sys.argv[3] == "pass", "the plant changed nothing"
open(sys.argv[2], "w", encoding="utf-8").write(s)
EOF2
  javac -nowarn -proc:none -cp "$lib/*" -d "$out/$name/classes" "$out/$name/src/achates/cli/$file" || { echo "== plant $name does not compile"; return; }
  run "$name" env CAUSE_FIRST="$out/$name/classes" bash "$set/run.sh" "$root"
}

# A plant bites when run.sh fails a check that it passes on the unplanted tree (the branch's own failures, the findings, are the baseline).
run() {
  local name="$1"; shift
  "$@" > "$out/$name/run.txt" 2>&1
  local code=$?
  total=$((total + 1))
  grep '^FAIL' "$out/$name/run.txt" | sed -E 's/ \([0-9.]+ s\)$//; s#/tmp/tmp\.[A-Za-z0-9]+#<tmp>#g; s#--class-path [^ ]*#--class-path <cp>#g' | sort > "$out/$name/fails.txt"
  local new
  new="$(comm -13 "$out/baseline/fails.txt" "$out/$name/fails.txt")"
  if [ -n "$new" ]; then bit=$((bit + 1)); fi
  echo "== plant $name: run.sh exit $code, $(printf '%s' "$new" | grep -c '^FAIL') check(s) fail that pass unplanted"
  printf '%s\n' "$new" | grep '^FAIL' | sed 's/^/   /'
  local gone
  gone="$(comm -23 "$out/baseline/fails.txt" "$out/$name/fails.txt" | grep -c '^FAIL')"
  [ "$gone" = 0 ] || echo "   ($gone of the unplanted failures pass under this plant)"
}

mkdir -p "$out/baseline"
bash "$set/run.sh" "$root" > "$out/baseline/run.txt" 2>&1
grep '^FAIL' "$out/baseline/run.txt" | sed -E 's/ \([0-9.]+ s\)$//; s#/tmp/tmp\.[A-Za-z0-9]+#<tmp>#g; s#--class-path [^ ]*#--class-path <cp>#g' | sort > "$out/baseline/fails.txt"
echo "== unplanted: $(wc -l < "$out/baseline/fails.txt") check(s) fail (the findings)"

plant_cli main-goldenir GoldenIr.java
plant_cli main-irrewrites IrRewrites.java
plant_cli main-mutatecommand MutateCommand.java   # the inverse: main's launch passes the two launch checks that fail on the branch
plant_runner one-per-kind 's = s.replace("seen.add(List.of(m.kind(), m.component()))", "seen.add(List.of(m.kind()))")'
plant_runner one-per-path-seven 's = s.replace("return mutants.stream().filter(m -> seen.add(List.of(m.kind(), m.component()))).toList();", "return mutants.stream().filter(m -> seen.add(List.of(m.kind(), m.component()))).limit(7).toList();")'
plant_runner exit-zero 's = s.replace("return bad ? 2 : 0;", "return 0;")'
plant_runner exception-passes 's = s.replace("      } catch (Exception e) {\n        bad = true;\n        System.out.printf(\"planting %-40s FAILED", "      } catch (Exception e) {\n        System.out.printf(\"planting %-40s FAILED")'
plant_runner scratch-kept 's = s.replace("      if (!keep) {\n        deleteTree(scratch);\n      }\n      return code;", "      ownsScratch = false;\n      return code;")'
plant_runner memo-made 's = s.replace("  static int checkPlanting(List<Mutant> mutants) throws Exception {\n", "  static int checkPlanting(List<Mutant> mutants) throws Exception {\n    Files.createDirectories(Path.of(System.getenv(\"ACHATES_CACHE\")).resolve(\"mutation\"));\n")'
plant_runner report-written 's = s.replace("  static int checkPlanting(List<Mutant> mutants) throws Exception {\n", "  static int checkPlanting(List<Mutant> mutants) throws Exception {\n    Files.createDirectories(root.resolve(\"build\"));\n    Files.writeString(root.resolve(\"build/mutation-quick.md\"), \"planted\");\n")'
plant_runner declared-profile 's = s.replace("return first.kind().equals(\"diff\") ? new Suite(\"diff\", \"smoke\") : first;", "return first;")'
plant_runner no-stop 's = s.replace("    all.add(STOP);\n", "")'
plant_runner refusal-passes 's = s.replace("return !List.of(\"caught\", \"survived\", \"not applicable\").contains(v.status());", "return !List.of(\"caught\", \"survived\", \"not applicable\", \"does not compile\").contains(v.status());")'
plant_runner build-ignored 's = s.replace("          if (build.exit() != 0) {", "          if (false) {")'
plant_runner dump-unread 's = s.replace("    if (failures.problem() != null) return new Verdict(m, \"—\", \"harness error\", \"\", \"\", 0, failures.problem(), secs(started), changed);\n", "")'
plant_runner stale-passes 's = s.replace("    if (p.cli() == null) return new Verdict(m, \"—\", p.status(), \"\", \"\", 0, p.detail(), secs(started));", "    if (p.cli() == null) return new Verdict(m, \"—\", \"survived\", \"\", \"\", 0, p.detail(), secs(started));")'
plant_runner judge-without-parts 's = s.replace("    String problem = suiteProblem(m, su, r.out());\n    if (problem != null) return new Verdict(m, op, \"harness error\", su.label(), su.arg(), 0, problem, seconds);\n    if (hit.places() == 0) {", "    if (hit.places() == 0) {")'
plant_runner none-fails-passes 's = s.replace("          : new Verdict(m, op, \"harness error\", su.label(), su.arg(), 0, \"no place, and the run fails: \" + tail(r.out), seconds);", "          : new Verdict(m, op, \"not applicable\", su.label(), su.arg(), 0, \"\", seconds);")'

# Round 2 (step 1r-c; decisions "M5-F3b-f2, F1", items 1, 4 and 5, "M5-F3b-f3", item 3, and "M5-F3b-f2, round 2")
# F1 and the CLI's reading: a CLI that decides by the cause, one that writes the crash form by its root (P2's withdrawn reading), one that
# forgets a type's internal()
plant_cli_edit cli-by-cause PipelineFailures.java 's = s.replace("return failure instanceof achates.lift.LiftFailure lift && lift.internal()", "return failure.getCause() != null || failure instanceof achates.lift.LiftFailure lift && lift.internal()")'
plant_cli_edit cli-by-root GoldenIr.java 's = s.replace("new FixtureError(u.shown(), 1, PipelineFailures.isInternal(e) ? \"internal-failure\" : \"ir-extract-failed\", c + \": \" + e.getMessage())", "new FixtureError(u.shown(), 1, PipelineFailures.isInternal(e) ? \"internal-error\" : \"ir-extract-failed\", c + \": \" + (PipelineFailures.isInternal(e) ? PipelineFailures.internal(new IllegalStateException(e)) : e.getMessage()))")'
plant_cli_edit cli-forgets-emit PipelineFailures.java 's = s.replace("\n                || failure instanceof achates.emit.EmitException emit && emit.internal();", ";")'
plant_cli_edit cli-forgets-structure PipelineFailures.java 's = s.replace("\n                || failure instanceof achates.structure.StructureFailure structure && structure.internal()", "")'
# F3: round 1's MutateCommand (5aa75230), whose self-test launch passes the product class path
plant_cli_edit f3-round1-mutatecommand MutateCommand.java pass 5aa75230
# the runner's reading: one that reads the payload, one that keeps the harness error at the dump or in a suite, one that takes CF2's decided
# lines beside the part as a catch, one that passes the preflight on it
plant_runner reads-payload 's = s.replace("if (line.startsWith(\"internal-failure:\")) return", "if (line.startsWith(\"internal-failure:\") && line.contains(\"internal error\")) return").replace("return match.matches() && match.group(2).equals(\"internal-failure\");", "return match.matches() && match.group(2).equals(\"internal-failure\") && match.group(3).contains(\"internal error\");")'
plant_runner dump-keeps 's = s.replace("        if (line.startsWith(\"internal-failure:\")) return new DumpFailures(List.of(), (control ? \"control dump has \" : \"harness error: \") + part.getKey() + \":1: \" + line);\n", "")'
plant_runner suite-keeps 's = s.replace("    if (internalFailure(r.out()) != null) return Outcome.HARNESS_ERROR;\n", "").replace("    if (internal != null) return \"harness error: \" + internal;\n", "")'
plant_runner cf2-beside-catch 's = s.replace("if (line.startsWith(\"internal-failure:\")) return", "if (line.startsWith(\"internal-failure:\") && readTree(dump).values().stream().noneMatch(b -> new String(b, StandardCharsets.UTF_8).startsWith(\"ir-extract-failed:\"))) return").replace("  static String internalFailure(String out) {\n", "  static String internalFailure(String out) {\n    if (out.contains(\": ir-extract-failed: \")) return null;\n")'
plant_runner preflight-passes 's = s.replace("return !List.of(\"caught\", \"survived\", \"not applicable\").contains(v.status());", "return !List.of(\"caught\", \"survived\", \"not applicable\").contains(v.status()) && !(v.status().equals(\"harness error\") && v.changed() > 0);")'
# F2: the evidence as tail(out) alone; a line without the verdict's status
plant_runner evidence-tail 's = s.replace("    return command + \", exit \" + r.exit() + \": \" + (evidence.isBlank() ? \"no output\" : evidence);", "    return tail(r.out());")'
plant_runner no-status 's = s.replace("step=%s status=%s: %s (%.1f s)%n\", m.id(),", "step=%s: %s (%.1f s)%n\", m.id(),").replace("\"ok\", step, v.status(), v.detail(), secs(started));", "\"ok\", step, v.detail(), secs(started));")'
# the inverse: round 2's finding repaired in one line (the internal-failure part first among the evidence); run.sh passes whole
plant_runner repair-evidence-internal 's = s.replace("    String evidence = r.out().lines()", "    String evidence = internalFailure(r.out()) != null ? internalFailure(r.out()) : r.out().lines()")'
echo "== $bit of $total plants make run.sh fail a check that passes unplanted (main-mutatecommand and repair-evidence-internal are inverses)"
