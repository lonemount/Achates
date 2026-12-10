#!/usr/bin/env bash
# G1's ordered plants, real Gradle and the actual checkout's build files/CLI.
# Usage: bash docs/notes/m6-s1-f4/plants.sh <new directory beneath build/>
# Test actions are disabled by a scratch-only init script; their dependency edges
# (including R1) and installDist's real Sync actions remain. This is not a gate.
set -euo pipefail
repo=$(git -C "$(dirname "$0")" rev-parse --show-toplevel)
cd "$repo"
[ "$#" = 1 ] || { echo 'usage: plants.sh <new directory beneath build/>' >&2; exit 2; }
case "$(realpath -m "$1")/" in "$repo/build/"?*) ;; *) echo 'scratch must be beneath build/' >&2; exit 2;; esac
[ ! -e "$1" ] || { echo 'scratch already exists' >&2; exit 2; }
mkdir -p "$1"
out=$(realpath "$1")
base=$(git merge-base main HEAD)
printf 'base %s\nbranch %s (working tree scripts)\n' "$base" "$(git rev-parse HEAD)"
printf 'cpus '; cat /sys/fs/cgroup/cpuset.cpus.effective
cat /proc/loadavg
git show "$base:bin/achates" > "$out/base-launcher"
git show "$base:scripts/gate.sh" > "$out/base-gate"
# Source the branch's helpers once; each run below overrides the command array
# and marker from its own version without sourcing another copy's environment.
. scripts/gate.sh
branch_build=("${gradle_build[@]}")
branch_stamp=$install_stamp
branch_install=$(declare -f install_cli)
base_install=$(sed -n '/^install_cli() {/,/^}/p' "$out/base-gate")
base_build=$(sed -n '/^gradle_build=/p' "$out/base-gate")
unset ACHATES_NO_REBUILD

for version in main branch; do
  tree="$out/$version"
  mkdir -p "$tree"
  git archive "$base" | tar -xf - -C "$tree"
  # Copy outputs, never hard-link mutable Gradle outputs into a plant.
  for d in frontend/*/build generator/build build-logic/build; do
    [ ! -d "$d" ] || { mkdir -p "$tree/$(dirname "$d")"; cp -a --reflink=auto "$d" "$tree/$d"; }
  done
  cp "$repo/scripts/gate.sh" "$tree/scripts/gate.sh"
  if [ "$version" = main ]; then
    cp "$out/base-launcher" "$tree/bin/achates"
    cp "$out/base-gate" "$tree/scripts/gate.sh"
  else
    cp "$repo/bin/achates" "$tree/bin/achates"
    cp "$repo/gradlew" "$tree/gradlew"
  fi
  chmod +x "$tree/bin/achates"
  cmp frontend/cli/build.gradle.kts "$tree/frontend/cli/build.gradle.kts"
  mv "$tree/gradlew" "$tree/gradlew.real"
  cat > "$tree/gradlew" <<'EOF'
#!/usr/bin/env bash
set -e
if [ "${PLANT_WRAPPED:-}" = 1 ]; then exec bash ./gradlew.real "$@"; fi
echo "$*" >> "$PWD/plant-gradle.log"
exec env PLANT_WRAPPED=1 bash ./gradlew.real --no-configuration-cache --init-script "$PWD/plant.init.gradle" "$@"
EOF
  chmod +x "$tree/gradlew"
  cat > "$tree/plant.init.gradle" <<'EOF'
import org.gradle.api.tasks.testing.Test
gradle.projectsEvaluated {
    def root = gradle.rootProject
    if (root.findProject(':frontend:cli') == null) return // included build-logic has no CLI
    root.allprojects { tasks.withType(Test).configureEach { enabled = false } }
    root.project(':frontend:cli').tasks.named('installDist').configure {
        doFirst {
            def label = System.getenv('PLANT_LABEL') ?: 'setup'
            def output = new File(root.projectDir, "plant-${label}-during.txt")
            def p = new ProcessBuilder('/usr/bin/env', 'ACHATES_NO_REBUILD=1',
                new File(root.projectDir, 'bin/achates').path, '--version')
                .directory(root.projectDir).redirectErrorStream(true).redirectOutput(output).start()
            new File(root.projectDir, "plant-${label}-sync.txt").text = "reader exit ${p.waitFor()}\n"
        }
    }
}
gradle.taskGraph.whenReady { graph ->
    if (gradle.rootProject.findProject(':frontend:cli') == null) return
    if (gradle.startParameter.dryRun) return // the model check has a separate dry-run graph
    def label = System.getenv('PLANT_LABEL') ?: 'setup'
    new File(gradle.rootProject.projectDir, "plant-${label}-graph.txt").text =
        graph.allTasks.collect { it.path }.join('\n') + '\n'
}
EOF
  # A scratch checkout, with no Gradle execution history. No worktree is made.
  git init -q "$tree"
  ( cd "$tree" && git add . )
  (
    cd "$tree"
    trap './gradlew --stop > stop.log 2>&1' EXIT
    export ACHATES_CACHE="$tree/plant-store"
    unset ACHATES_GRADLE_LOCKED ACHATES_GRADLE_BUILD_CACHE ACHATES_CACHE_BELOW
    if [ "$version" = main ]; then
      eval "$base_install"
      eval "$base_build"
      install_stamp="$install_dir/.built"
    else
      eval "$branch_install"
      gradle_build=("${branch_build[@]}")
      install_stamp=$branch_stamp
    fi
    export install_dir install_stamp
    # Establish Sync's history, then put a valid jar with other bytes in the
    # memo copy. Its classes stay unchanged; a resource is added to the CLI jar.
    PLANT_LABEL=setup ./gradlew -q :frontend:cli:installDist > "$tree/setup.log" 2>&1
    mkdir -p "$ACHATES_CACHE/gate/install/plant" "$tree/plant-resource"
    cp -a "$install_dir/." "$ACHATES_CACHE/gate/install/plant/"
    echo 'other jar bytes, same classes' > "$tree/plant-resource/plant.txt"
    jar --update --file "$ACHATES_CACHE/gate/install/plant/lib/cli-0.1.0.jar" -C "$tree/plant-resource" plant.txt
    # Seed the legacy marker as well: the branch must not restore it inside Sync.
    touch "$ACHATES_CACHE/gate/install/plant/.built"
    rm -rf "$install_dir"
    rm -f "$install_stamp"
    install_cli plant > "$tree/restore.log" 2>&1
    [ "$version" != branch ] || export ACHATES_INSTALL_READY_ROOT="$tree"
    expected=$(sha256sum frontend/cli/build/libs/cli-0.1.0.jar | cut -d' ' -f1)
    before=$(sha256sum "$install_dir/lib/cli-0.1.0.jar" | cut -d' ' -f1)
    [ "$before" != "$expected" ]
    printf '%s memo-other: restored other jar bytes before build\n' "$version"
    PLANT_LABEL=memo "${gradle_build[@]}" > "$tree/memo.log" 2>&1
    after=$(sha256sum "$install_dir/lib/cli-0.1.0.jar" | cut -d' ' -f1)
    if [ "$version" = main ]; then
      [ -f plant-memo-sync.txt ] && [ "$after" = "$expected" ]
      echo '  main: installDist executed, overwrote the restored jar; marker removed'
      [ ! -e "$install_stamp" ]
    else
      [ ! -e plant-memo-sync.txt ] && [ "$after" = "$before" ] && [ -f "$install_stamp" ]
      echo '  branch: installDist excluded, restored jar and external marker preserved'
    fi
    # Start a gate reader strictly AFTER the build, including its installDist on
    # main. Then use the ordinary launcher to expose the lost-marker rebuild.
    ACHATES_NO_REBUILD=1 bin/achates --version > after-build.txt
    lines=$(wc -l < plant-gradle.log)
    bin/achates --version > standalone.txt 2>&1
    delta=$(( $(wc -l < plant-gradle.log) - lines ))
    if [ "$version" = main ]; then [ "$delta" = 1 ]; else [ "$delta" = 0 ]; fi
    printf '  reader after build: exit 0; ordinary launcher additional Gradle calls: %s\n' "$delta"
    # review/M1-T6 explicitly requests the install in the same checkout. Even
    # this command must preserve a restored jar after the install step finishes.
    PLANT_LABEL=review ./gradlew -q :frontend:emit:jar :frontend:cli:installDist > review.log 2>&1
    if [ "$version" = branch ]; then
      [ ! -e plant-review-sync.txt ] && [ -f "$install_stamp" ]
      [ "$(sha256sum "$install_dir/lib/cli-0.1.0.jar" | cut -d' ' -f1)" = "$before" ]
      ! grep -qx ':frontend:cli:installDist' plant-review-graph.txt
      echo '  explicit review-set install request: excluded; restored jar and marker intact'
    fi

    # Restore first, then remove history. The Gradle task's doFirst runs its
    # reader only after Gradle's stale-output cleanup and before Sync's copies.
    rm -rf "$install_dir"
    rm -f "$install_stamp"
    install_cli plant > fresh-restore.log 2>&1
    rm -rf .gradle
    PLANT_LABEL=fresh "${gradle_build[@]}" > fresh.log 2>&1
    if [ "$version" = main ]; then
      [ -f plant-fresh-sync.txt ] && ! grep -q '^reader exit 0$' plant-fresh-sync.txt
      printf '  main fresh history: '; cat plant-fresh-sync.txt
      sed 's/^/    /' plant-fresh-during.txt
    else
      [ ! -e plant-fresh-sync.txt ] && [ -f "$install_stamp" ]
      [ "$(sha256sum "$install_dir/lib/cli-0.1.0.jar" | cut -d' ' -f1)" = "$before" ]
      echo '  branch fresh history: no Sync action; restored install and marker intact'
    fi
    ! grep -qx ':frontend:cli:installDist' plant-fresh-graph.txt || [ "$version" = main ]
    ACHATES_NO_REBUILD=1 bin/achates --version > fresh-after.txt
    echo '  reader after fresh build: exit 0'
    # Explicit Sync outside the gate still executes; the external marker stays
    # outside its output and the next standalone call must not start Gradle.
    if [ "$version" = branch ]; then
      env -u ACHATES_INSTALL_READY_ROOT PLANT_LABEL=explicit ./gradlew -q :frontend:cli:installDist > explicit.log 2>&1
      [ -f "$install_stamp" ] && [ ! -e "$install_dir/.built" ]
      lines=$(wc -l < plant-gradle.log)
      bin/achates --version > explicit-after.txt
      [ "$(wc -l < plant-gradle.log)" = "$lines" ]
      echo '  explicit Sync after build: external marker survives; ordinary reader needs no Gradle'
    fi
    ./gradlew --stop > stop.log 2>&1
  )
done
echo 'plants: all expected main/branch observations held'
