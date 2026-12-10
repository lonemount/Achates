#!/usr/bin/env bash
# Reviewer step 0 of M5-mutdeep-f2, round 7 (docs/reviews/M5-mutdeep-f2.md, "Step 0, round 7"): probes of round 7's form beside the
# architect's own (docs/notes/m5-mutdeep-f2-r7/probes7.sh, which the round runs again). No code of the form exists, so each probe runs
# today's JDK, install, toolchain and git as round 7's form would run them.
#
#   probes7r.sh <scratch: absent or empty, outside the checkout> [section ...]   one foreground run; about 15 CPU s, under a minute
#                                                                               sections: keys rows classes (default: all)
#
#   keys     rule R against the running javac (the architect's Keys7.java with tools/Comp7.java): I's size; then, for every key that R
#            leaves out, the jdk.compiler classes that report it (tools/Scan7.java), kept to the classes that read class files, files,
#            options and the platform (ClassReader, ClassFinder, file/*, JavaCompiler, Symtab, api/*, platform/*).
#   rows     rows that P18 ran in a short form or in another working directory: C6, C9 and C10 on a Kotlin fixture (kotlinc in the CLI's
#            JVM) in E_D(control, a new store); C8 in its row's working directory, `shared/equiv/lean` of a built root made read only,
#            in E_D(m/<id>), and what it wrote there.
#   classes  table C's row C13 against the two classes: the environment variable names that RunCatalog's source passes to its `run`
#            today, against E_L's and E_D's names (the self-test's rule, item 2 (e)); the self-test's git (init, add, commit) in E_L
#            exactly, without C13's two GIT_CONFIG_* variables; and the config files git reads in E_L in this image.
#
# It reuses no scratch of another probe: it makes its own snapshot of the checkout's listed files and its own control root.
set -u
here=$(cd "$(dirname "$0")" && pwd)
CO=$(cd "$here/../../../.." && pwd)
bash "$CO/scripts/lake.sh" --root "$CO" --check || exit 1
S=${1:?scratch directory}; shift
sections=${*:-keys rows classes}
on() { case " $sections " in *" $1 "*) return 0 ;; esac; return 1; }
if [ -e "$S" ] && [ -n "$(ls -A "$S")" ]; then echo "the scratch directory must be absent or empty"; exit 2; fi
mkdir -p "$S" && S=$(cd "$S" && pwd)
case "$S/" in "$CO"/*) echo "the scratch directory must be outside the checkout"; exit 2 ;; esac
JH=$(java -XshowSettings:properties -version 2>&1 | sed -n 's/^ *java\.home = //p')
TC=${ELAN_HOME:-$HOME/.elan}/toolchains/$(sed 's|/|--|; s|:|---|' "$CO/lean/lean-toolchain")
LOC=(); for v in LANG $(env | sed -n 's/^\(LC_[A-Z_]*\)=.*/\1/p' | sort); do [ -n "${!v+x}" ] && LOC+=("$v=${!v}"); done
EL=(PATH=/usr/local/bin:/usr/bin:/bin "${LOC[@]}")
mask() { sed "s|$S/|<S>/|g; s|$CO|<checkout>|g; s|$JH|<jh>|g"; }
echo "== probes7r: checkout at $(git -C "$CO" rev-parse --short HEAD); jdk $("$JH/bin/java" -version 2>&1 | head -1); load $(cut -d' ' -f1-3 /proc/loadavg)" | mask
mkown() { mkdir -p "$1/env/home" "$1/env/cache" "$1/env/config" "$1/env/tmp" "$1/env/elan" "$1/store" && chmod 555 "$1/env/elan"; }
ED() { local o=$1 store=$2; shift 2
  env -i PATH="$TC/bin:$JH/bin:/usr/local/bin:/usr/bin:/bin" JAVA_HOME="$JH" ELAN_HOME="$o/env/elan" HOME="$o/env/home" \
    XDG_CACHE_HOME="$o/env/cache" XDG_CONFIG_HOME="$o/env/config" TMPDIR="$o/env/tmp" GIT_CEILING_DIRECTORIES="$o" \
    ACHATES_CACHE="$store" ACHATES_NO_REBUILD=1 "${LOC[@]}" "$@"; }
held() { echo "   $(basename "$1")'s private home, caches, config, temporary and ELAN_HOME hold: [$(find "$1/env" -mindepth 2 | sed "s|$1/env/||" | head -5 | tr '\n' ' ')]"; }

if on keys; then
  echo "== keys: rule R on the running javac (Keys7.java, docs/notes/m5-mutdeep-f2-r7)"
  mkdir -p "$S/cls"
  "$JH/bin/javac" -d "$S/cls" "$CO/docs/notes/m5-mutdeep-f2-r7/Keys7.java" "$here/tools/Comp7.java" "$here/tools/Scan7.java" || exit 1
  "$JH/bin/java" -cp "$S/cls" Comp7 > "$S/keys.txt"
  echo "   keys $(wc -l < "$S/keys.txt"); in I $(grep -c '^I' "$S/keys.txt"); left out $(grep -c '^-' "$S/keys.txt")"
  echo "-- keys that R leaves out, reported by classes that read class files, files, options or the platform (Error/Warning are generic names):"
  "$JH/bin/java" -cp "$S/cls" Scan7 'jvm/ClassReader|code/ClassFinder|file/|main/JavaCompiler|code/Symtab|jvm/ClassFile|api/|platform/|jvm/ModuleNameReader|jvm/PoolReader' \
    | grep -v '^compiler\.\(err\.error\|warn\.warning\) ' | sed 's/^/   /' | cut -c1-200
fi

if on rows || on classes; then
  mkdir -p "$S/shared/tree"
  (cd "$CO" && env -i "${EL[@]}" git ls-files -z -co --exclude-standard > "$S/list") && (cd "$CO" && xargs -0 -a "$S/list" cp -P --parents -t "$S/shared/tree")
  cp -a "$CO/frontend/cli/build/install/achates" "$S/shared/cli"; chmod -R a-w "$S/shared/tree" "$S/shared/cli"
  C=$S/control; R=$C/root; mkown "$C"; mkdir -p "$R/build"; cp -r "$S/shared/tree/lean" "$R/lean" && chmod -R u+w "$R/lean"
  for n in $(ls -A "$S/shared/tree"); do [ "$n" = lean ] || ln -s "$S/shared/tree/$n" "$R/$n"; done
fi

if on rows; then
  KF=tests/fixtures/kotlin/spec/Arith.kt; CLI=$S/shared/cli/bin/achates; mkdir -p "$S/kfix"
  echo "== rows: C6, C9, C10 on a Kotlin fixture ($KF), in E_D(control, a new store), in the control root"
  (cd "$R" && ED "$C" "$C/store" "$CLI" fixtures build --out "$S/kfix" "$KF" 2>&1 | tail -1); echo "   C6 fixtures build: exit ${PIPESTATUS[0]}"
  (cd "$R" && ED "$C" "$C/store" "$CLI" diff --method 'spec.ArithKt#add(II)I' --profile smoke --built "$S/kfix" --jobs 1 --mutation-rows "$KF" 2>&1 | grep '^1 method'); echo "   C9 diff: exit ${PIPESTATUS[0]}"
  (cd "$R" && ED "$C" "$C/store" "$CLI" evidence --profile smoke --built "$S/kfix" "$KF" 2>&1 | tail -1); echo "   C9 evidence: exit ${PIPESTATUS[0]}"
  (cd "$R" && ED "$C" "$C/store" "$CLI" fixtures dump --built "$S/kfix" --out "$C/dump" "$KF" 2>&1 | tail -1 | mask); echo "   C10 dump: exit ${PIPESTATUS[0]}"
  held "$C"
  echo "== rows: C8 in its row's working directory, shared/equiv/lean: a root built (lake build AchatesExec), then read only"
  E=$S/shared/equiv; mkdir -p "$E/build"; cp -r "$S/shared/tree/lean" "$E/lean"; chmod -R u+w "$E/lean"
  for n in $(ls -A "$S/shared/tree"); do [ "$n" = lean ] || ln -s "$S/shared/tree/$n" "$E/$n"; done
  (cd "$E/lean" && ED "$C" "$C/store" lake build AchatesExec 2>&1 | tail -1); echo "   the build (C7's child): exit ${PIPESTATUS[0]}"
  chmod -R a-w "$E"; touch "$S/c8.stamp"; sleep 1
  Q=$S/m/equiv-check; mkown "$Q"
  printf 'import AchatesExec\ntheorem probe7r : True := trivial\n#print axioms probe7r\n' > "$Q/Check.lean"
  (cd "$E/lean" && ED "$Q" "$Q/store" lake env lean "$Q/Check.lean" 2>&1 | tail -1); echo "   C8 lake env lean: exit ${PIPESTATUS[0]}"
  echo "   written under shared/equiv since the build: [$(find "$E" -newer "$S/c8.stamp" | head -5 | mask | tr '\n' ' ')]"
  held "$Q"
fi

if on classes; then
  echo "== classes: the self-test's rule (item 2 (e)) on RunCatalog's source: names of variables it gives a command, against E_L and E_D"
  CLASSES=" PATH LANG JAVA_HOME ELAN_HOME HOME XDG_CACHE_HOME XDG_CONFIG_HOME TMPDIR GIT_CEILING_DIRECTORIES ACHATES_CACHE ACHATES_NO_REBUILD "
  grep -o 'Map\.of("[A-Z_][A-Z0-9_]*", "[^"]*"\(, "[A-Z_][A-Z0-9_]*", "[^"]*"\)*)' "$CO/mutation/RunCatalog.java" | grep -o '"[A-Z_][A-Z0-9_]*"' | tr -d '"' | sort -u \
    | while read -r v; do case "$CLASSES" in *" $v "*) echo "   $v: listed";; *) case "$v" in LC_*) echo "   $v: listed";; *) echo "   $v: listed by neither class";; esac;; esac; done
  echo "   (row C13 of table C: \"E_L, and for git GIT_CONFIG_NOSYSTEM=1 and GIT_CONFIG_GLOBAL=/dev/null (as main's self-test)\")"
  echo "== classes: the self-test's git in E_L exactly (no GIT_CONFIG_*), in a temporary directory of its own"
  T=$S/selftest-git; mkdir -p "$T"; printf '**Milestone:** M5\n' > "$T/STATUS.md"
  for c in "init -q --template=" "add -- STATUS.md" "-c user.name=Key -c user.email=key@example.invalid -c commit.gpgsign=false commit -qm inputs"; do
    # shellcheck disable=SC2086
    (cd "$T" && env -i "${EL[@]}" git $c > "$S/git.out" 2>&1); echo "   git ${c%% *} ...: exit $? $(head -c 160 "$S/git.out" | tr '\n' ' ')"
  done
  echo "   git config files read in E_L here: [$(cd "$T" && env -i "${EL[@]}" git config --list --show-origin 2>&1 | cut -f1 | sort -u | mask | tr '\n' ' ')]"
  echo "   /etc/gitconfig: $([ -e /etc/gitconfig ] && echo present || echo absent); HOME in E_L: none"
fi
echo "== probes7r done: load $(cut -d' ' -f1-3 /proc/loadavg)"
