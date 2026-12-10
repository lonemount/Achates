#!/usr/bin/env bash
# Step 0, round 2, question 3: can a java-patch's text reach a file the reading reads? RunCatalog.patchProblems reads the
# `diff --git a/<p> b/<p>` headers only (a path under frontend/<component>/src/main/java/, .java, no `..`; no rename, mode or
# binary line); the plant applies the text with `git apply -p1 --whitespace=nowarn` in <work>/tree, a copy of the component's
# sources alone; the reading's trees are the frozen root (read-only, no CAP_DAC_OVERRIDE), the control's dump (read-only) and the
# mutant's dump, written after the plant. This probe asks git what each shape of text does, each in a fresh tree:
#   redirect   `diff --git` names A.java, `---`/`+++` name another file
#   plain      no `diff --git` header at all (patchProblems refuses: "no diff --git header")
#   dotdot     a header path with `..` (patchProblems refuses: "touches ..")
#   combo      a header section on A.java, then a headerless section on ../outside/x.json (patchProblems sees one header: taken)
#   create     the same with `--- /dev/null`, creating ../outside/new.json
#   readonly   `combo` against an outside tree whose files and directories are read-only, as the frozen root is
# patch3.sh <scratch dir>
set -u
mkdir -p "$1"; base="$(cd "$1" && pwd -P)"; git --version
mk() { d="$base/$1"; mkdir -p "$d/tree/frontend/own/src/main/java/achates/own" "$d/outside"
  printf 'class A {}\n' > "$d/tree/frontend/own/src/main/java/achates/own/A.java"; printf '{"a":1}\n' > "$d/outside/x.json"; }
section_a='diff --git a/frontend/own/src/main/java/achates/own/A.java b/frontend/own/src/main/java/achates/own/A.java
--- a/frontend/own/src/main/java/achates/own/A.java
+++ b/frontend/own/src/main/java/achates/own/A.java
@@ -1 +1 @@
-class A {}
+class A { int x; }
'
hunk_x='@@ -1 +1 @@
-{"a":1}
+{"a":2}
'
run() { name="$1"; mk "$name"; printf '%s' "$2" > "$d/p.patch"
  echo "== $name"; (cd "$d/tree" && GIT_CEILING_DIRECTORIES="$d" GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null git apply -v -p1 --whitespace=nowarn ../p.patch 2>&1); echo "exit $?"
  echo "  A.java: $(tr '\n' ' ' < "$d/tree/frontend/own/src/main/java/achates/own/A.java")| outside/x.json: $(cat "$d/outside/x.json")| outside/new.json: $(cat "$d/outside/new.json" 2>/dev/null || echo '(none)')| tree now holds: $(cd "$d/tree" && find . -type f | sort | tr '\n' ' ')"; }
run redirect 'diff --git a/frontend/own/src/main/java/achates/own/A.java b/frontend/own/src/main/java/achates/own/A.java
--- a/outside/x.json
+++ b/outside/x.json
'"$hunk_x"
run plain '--- a/../outside/x.json
+++ b/../outside/x.json
'"$hunk_x"
run dotdot 'diff --git a/frontend/own/src/main/java/../../../../../outside/x.json b/frontend/own/src/main/java/../../../../../outside/x.json
--- a/frontend/own/src/main/java/../../../../../outside/x.json
+++ b/frontend/own/src/main/java/../../../../../outside/x.json
'"$hunk_x"
run combo "$section_a"'--- a/../outside/x.json
+++ b/../outside/x.json
'"$hunk_x"
run create "$section_a"'--- /dev/null
+++ b/../outside/new.json
@@ -0,0 +1 @@
+{"planted":true}
'
mk readonly; chmod -R a-w "$d/outside"; printf '%s' "$section_a"'--- a/../outside/x.json
+++ b/../outside/x.json
'"$hunk_x" > "$d/p.patch"
echo "== readonly"; (cd "$d/tree" && GIT_CEILING_DIRECTORIES="$d" GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null git apply -v -p1 --whitespace=nowarn ../p.patch 2>&1); echo "exit $?"
echo "  A.java: $(tr '\n' ' ' < "$d/tree/frontend/own/src/main/java/achates/own/A.java")| outside/x.json: $(cat "$d/outside/x.json")"
echo "  CapEff: $(grep CapEff /proc/self/status)"
