# Additional checks of the approved CPU-budget rule. Called inside gate.sh --self-test.
budget_self_test() {
  local scratch q out rc initial final baseline measured used pid
  scratch="$(mktemp -d)"
  out="$(/usr/bin/env -i /opt/java/openjdk/bin/java --enable-preview -cp "$TABLE_CLASSES" \
    GateSupervisor --proc-text-test "$scratch/not-present")"
  [[ "$out" == '<unreadable: no such file or directory>' && "$out" != *Exception* ]]
  check 'an unreadable proc file is a plain errno fact, never an exception class' "$?"
  budget_verdict 70000000 100000000 1000 120000000 1 60000000 180000000 0 0
  check 'CPU below the share passes even when wall exceeds B' "$?"
  ! budget_verdict 20000000 121000000 1000 120000000 1 60000000 180000000 0 0
  [[ "$VERDICT" == 'FAILED, over budget' ]]; check 'CPU above the share fails over budget' "$?"
  budget_verdict 70000000 200000000 2000 120000000 1 60000000 180000000 0 0
  check 'twice-quiet readings halve the judged CPU' "$?"
  ! budget_verdict 190000000 1000000 1000 120000000 1 60000000 180000000 0 0
  [[ "$VERDICT" == 'FAILED, wall-clock limit' ]]; check 'end beyond L fails at the wall-clock limit' "$?"
  ! budget_verdict 61000000 0 1000 0 0 60000000 180000000 0 0
  [[ "$VERDICT" == 'FAILED, over budget' ]]; check 'without CPU readings wall time decides and L remains 3 B' "$?"
  budget_verdict 59000000 0 1000 0 0 60000000 60000000 0 0
  check 'wall fallback can pass only within B' "$?"

  mkdir -p "$scratch/cgroup/child"
  printf '0-3\n' > "$scratch/cgroup/child/cpuset.cpus.effective"
  printf 'max 100000\n' > "$scratch/cgroup/cpu.max"
  printf '200000 100000\n' > "$scratch/cgroup/child/cpu.max"
  q="$(share_read "$scratch/cgroup/child" "$scratch/cgroup" /nonexistent)"
  [[ "$q" == '200000 100000' ]]; check 'two-core quota and four cpuset CPUs give Q=2' "$?"
  printf 'max 100000\n' > "$scratch/cgroup/child/cpu.max"
  [[ "$(share_read "$scratch/cgroup/child" "$scratch/cgroup" /nonexistent)" == '4 1' ]]
  check 'unlimited quota uses the four cpuset CPUs' "$?"
  printf '150000 100000\n' > "$scratch/cgroup/child/cpu.max"
  read -r initial final < <(share_read "$scratch/cgroup/child" "$scratch/cgroup" /nonexistent)
  [[ "$((60000000*initial/final))" == 90000000 ]]; check 'fractional quota gives exactly 1.5 B' "$?"
  printf '0-1,3\n' > "$scratch/cgroup/child/cpuset.cpus.effective"
  printf 'max 100000\n' > "$scratch/cgroup/child/cpu.max"
  [[ "$(share_read "$scratch/cgroup/child" "$scratch/cgroup" /nonexistent)" == '3 1' ]]
  check 'a disjoint cpuset counts every CPU once' "$?"
  printf '100000 100000\n' > "$scratch/cgroup/cpu.max"
  [[ "$(share_read "$scratch/cgroup/child" "$scratch/cgroup" /nonexistent)" == '100000 100000' ]]
  check 'the smaller visible ancestor quota wins' "$?"
  out="$(PATH=/nonexistent OMP_NUM_THREADS=64 BASH_ENV=/nonexistent share_read "$scratch/cgroup/child" "$scratch/cgroup" /nonexistent)"
  [[ "$out" == '100000 100000' ]]; check 'PATH and caller thread counts do not reach Q' "$?"
  printf 'exit 77\n' > "$scratch/bash-env"
  out="$(PATH=/nonexistent BASH_ENV="$scratch/bash-env" share_read "$scratch/cgroup/child" "$scratch/cgroup" /nonexistent)"
  [[ "$out" == '100000 100000' ]]; check 'a failing BASH_ENV does not enter a judgement helper' "$?"
  /usr/bin/env -i /opt/java/openjdk/bin/java -XX:ActiveProcessorCount=1 -XX:MaxRAM=2g -XX:+UseSerialGC -XX:+PrintFlagsFinal -version \
    2>/dev/null | /usr/bin/sed '/SharedBaseAddress/d' > "$scratch/flags"
  local affinity_cpu
  affinity_cpu="$(sed -n 's/^Cpus_allowed_list:[[:space:]]*\([0-9]*\).*/\1/p' /proc/self/status)"
  [ -n "$affinity_cpu" ] || { echo 'gate budget self-test: no CPU in Cpus_allowed_list' >&2; return 1; }
  /usr/bin/env -i /usr/bin/taskset -c "$affinity_cpu" /opt/java/openjdk/bin/java -XX:ActiveProcessorCount=1 -XX:MaxRAM=2g -XX:+UseSerialGC -XX:+PrintFlagsFinal -version \
    2>/dev/null | /usr/bin/sed '/SharedBaseAddress/d' > "$scratch/masked-flags"
  cmp -s "$scratch/flags" "$scratch/masked-flags"; check 'the probe JVM flags stay equal under a one-CPU mask' "$?"
  q="$(/usr/bin/env -i /usr/bin/taskset -c "$affinity_cpu" /usr/bin/bash --noprofile --norc -c \
    '. scripts/gate-budget.sh; share_read "$1" "$2" /nonexistent' gate "$scratch/cgroup/child" "$scratch/cgroup")"
  [[ "$q" == '100000 100000' ]]; check 'the caller CPU mask cannot raise Q' "$?"
  local pin
  pin="$(sed -n 's/^toolchain = "leanprover\/lean4:v\([^"]*\)".*/\1/p' versions.toml)"
  [[ -n "$pin" ]] && [[ "$(<scripts/gate-probe.sh)" == *"leanprover--lean4---v$pin/bin/lean"* ]]
  check 'the probe Lean toolchain path matches versions.toml' "$?"
  mkdir -p "$scratch/probe"
  cp scripts/probe/Probe.java scripts/probe/Probe.lean "$scratch/probe/"
  printf 'release one\n' > "$scratch/release"
  sed "s|/opt/java/openjdk/release|$scratch/release|g" scripts/gate-probe.sh > "$scratch/gate-probe.sh"
  initial="$(/usr/bin/bash "$scratch/gate-probe.sh" --hash)"
  printf 'release two\n' > "$scratch/release"
  final="$(/usr/bin/bash "$scratch/gate-probe.sh" --hash)"
  [[ -n "$initial" && "$initial" != "$final" ]]; check 'the JDK release file is part of the probe hash' "$?"

  # All arithmetic/readings, including P's bound and boundary rest, under a hostile PATH.
  out="$(
    PATH=/nonexistent; BASH_ENV=/nonexistent
    probe_quiet_ms() { printf '1000\n'; }
    probe_cpu_ms() { printf '5000\n'; }
    usage_us() { if [[ -f "$scratch/usage" ]]; then printf '1000000\n'; else : > "$scratch/usage"; printf '0\n'; fi; }
    PROBE_LOG="$scratch/bounded"
    probe_reading "$PROBE_LOG" boundary
    CPU_END_CLOCK=9999999999999999; probe_sum
    printf '%s %s\n' "$PROBE_P" "$TIER_FACTOR"
  )"
  [[ "$out" == '1000000 5000' ]]; check 'P is bounded by the container CPU even when times reads too much' "$?"
  out="$(
    probe_quiet_ms() { printf '1000\n'; }
    probe_cpu_ms() { /usr/bin/sleep .05; printf '2000\n'; }
    usage_us() { if [[ -f "$scratch/rest" ]]; then printf '2500000\n'; else : > "$scratch/rest"; printf '0\n'; fi; }
    PROBE_LOG="$scratch/boundary"; probe_reading "$PROBE_LOG" boundary
    CPU_END_CLOCK=9999999999999999; probe_sum; printf '%s\n' "$TIER_FACTOR"
  )"
  [[ "$out" == 1000 ]]; check 'other container work forces a boundary factor to 1' "$?"
  out="$(
    CG_DIR="$(cg_dir)"
    /usr/bin/bash --noprofile --norc -c 'while :; do :; done' & burner=$!
    initial="$(usage_us)"
    probe_quiet_ms() { printf '2\n'; }
    probe_cpu_ms() { /usr/bin/sleep .15; printf '5\n'; }
    PROBE_LOG="$scratch/real-boundary"; probe_reading "$PROBE_LOG" boundary
    final="$(usage_us)"
    kill -TERM "$burner"; wait "$burner" 2>/dev/null || :
    CPU_END_CLOCK=9999999999999999; probe_sum
    printf '%s %s\n' "$((final-initial))" "$TIER_FACTOR"
  )"
  read -r measured q <<< "$out"
  [[ "$measured" -gt 0 && "$q" == 1000 ]]; check 'a real pre-existing CPU burner is in C and forces the boundary factor to 1' "$?"
  out="$(
    PROBE_LOG="$scratch/factors"
    printf '1 2 2000 2000000 2000\n3 4 3000 3000000 3000\n5 6 1500 1500000 1500\n' > "$PROBE_LOG"
    CPU_END_CLOCK=4; probe_sum; printf '%s %s\n' "$PROBE_P" "$TIER_FACTOR"
  )"
  [[ "$out" == '5000000 1500' ]]; check 'lowest reading wins, and an end probe after E is outside P' "$?"
  # Exercise run_tier's final E decision and seed publication, without a production limit override.
  out="$(
    SPAN_ACTIVE=0
    usage_us() { printf '121000000\n'; }
    probe_sum() { PROBE_P=0; TIER_FACTOR=1000; }
    probe_reading() { printf 'end-reading\n'; }
    achates_gradle_seed_publish() { printf 'seed-published\n'; }
    test_work() { CPU_AVAILABLE=1; CPU_START=0; Q_NUM=2; Q_DEN=1; GATE_PUBLISH=1; step first true; step last true; }
    run_tier budget-final-E 60 test_work
  )"; rc=$?
  [[ "$rc" != 0 && "$out" == *'end-reading'* && "$out" == *'seed-published'* && "$out" == *'FAILED, over budget'* && "$out" == *'== last'* ]]
  check 'final C triggers R_end; over-budget work finishes all steps and publishes the seed' "$?"
  out="$(
    usage_us() { printf '119000000\n'; }
    probe_sum() { PROBE_P=0; TIER_FACTOR=1000; }
    probe_reading() { printf 'unexpected-end-reading\n'; }
    test_work() { CPU_AVAILABLE=1; CPU_START=0; Q_NUM=2; Q_DEN=1; step last true; }
    run_tier budget-no-end 60 test_work
  )"; rc=$?
  [[ "$rc" == 0 && "$out" != *'unexpected-end-reading'* ]]; check 'C at E below S skips R_end' "$?"
  out="$(
    achates_gradle_seed_publish() { printf 'seed-published\n'; }
    test_work() { GATE_PUBLISH=1; step first false; }
    run_tier budget-failed-seed 60 test_work
  )"; rc=$?
  [[ "$rc" != 0 && "$out" != *'seed-published'* ]]; check 'a failed step cannot publish the seed' "$?"
  out="$(
    achates_gradle_seed_publish() { printf 'seed-published\n'; }
    test_work() { GATE_PUBLISH=1; OVER=1; FAILED=1; }
    run_tier budget-limit-seed 60 test_work
  )"; rc=$?
  [[ "$rc" != 0 && "$out" != *'seed-published'* && "$out" == *'FAILED, wall-clock limit'* ]]
  check 'a tier ended by L cannot publish the seed' "$?"

  # A Gradle-shaped daemon and its quiet client let the stall sampler exercise
  # the real loopback connection by which it associates their CPU.
  cat > "$scratch/GateDaemonPlant.java" <<'EOF'
import java.net.*;
import java.nio.file.*;

public final class GateDaemonPlant {
  static volatile long value;
  public static void main(String[] args) throws Exception {
    if (args[0].equals("daemon")) {
      try (var server = new ServerSocket(0, 1, InetAddress.getLoopbackAddress())) {
        Files.writeString(Path.of(args[1]), "" + server.getLocalPort() + "\n");
        try (Socket ignored = server.accept()) {
          if (args[2].equals("working")) for (int i = 0; i < 4; i++) {
            Thread worker = new Thread(() -> { long n = 1; while (true) { n = n * 1664525 + 1013904223; value = n; } });
            worker.start();
          }
          Thread.sleep(30_000);
        }
      }
    } else {
      int port = Integer.parseInt(Files.readString(Path.of(args[1])).strip());
      try (var ignored = new Socket(InetAddress.getLoopbackAddress(), port)) { Thread.sleep(30_000); }
    }
  }
}
EOF
  /usr/bin/env -i /opt/java/openjdk/bin/javac --release 21 -d "$TABLE_CLASSES" "$scratch/GateDaemonPlant.java" || return 1

  # Real CPU capture of work before run_tier and of a detached session, both under a supervisor.
  cat > "$scratch/tier.sh" <<'EOF'
#!/usr/bin/bash
set -uo pipefail
control="$2"; mode="$(<"$control/mode")"; root="$(<"$control/root")"
set -- --library
. "$root/scripts/gate.sh"
SPAN_CLOCK="$EPOCHREALTIME"; SPAN_CGROUP="$(cg_dir)"; CG_DIR="$SPAN_CGROUP"; SPAN_CPU="$(usage_us)"
span_start "$control" --supervisor-test
INIT_FAILURE=""; processes_check || INIT_FAILURE=processes
case "$mode" in
  exit) failure() { exit 3; }; failure;;
  unbound) printf '%s\n' "$missing_variable";;
  reading) /usr/bin/sleep infinity;;
esac
# Native shell loops provide a deterministic amount of CPU work with no JVM start.
for ((i=0;i<25000;i++)); do :; done
test_work() {
  if [[ "$mode" == step-daemon-* ]]; then
    local kind="${mode#step-daemon-}" port="$control/daemon-port" slot="$control/daemon-client"
    /usr/bin/bash -c '"$@" >/dev/null 2>&1 &' gate /usr/bin/setsid /opt/java/openjdk/bin/java \
      -XX:ActiveProcessorCount=4 -XX:MaxRAM=256m -XX:+UseSerialGC -cp "$DAEMON_PLANT_CLASSES" \
      GateDaemonPlant daemon "$port" "$kind" org.gradle.launcher.daemon.bootstrap.GradleDaemon
    for ((i=0;i<100;i++)); do [[ -s "$port" ]] && break; /usr/bin/sleep .01; done
    [[ -s "$port" ]] || return 1
    record START "planted Gradle client ($kind daemon)" "$(now_us)" "$slot" none '' 0
    (
      step_identity "$slot"
      : > "$slot.out"
      exec /opt/java/openjdk/bin/java -XX:ActiveProcessorCount=1 -XX:MaxRAM=128m -XX:+UseSerialGC \
        -cp "$DAEMON_PLANT_CLASSES" GateDaemonPlant client "$port" >> "$slot.out" 2>&1
    ) &
    wait
    return
  fi
  if [[ "$mode" == bg-* ]]; then
    # A background step with a stall dump that the supervisor saved (planted by hand: the tier's two-second limit leaves no time to wait for a real one,
    # and the dump's writer is checked by step-stall), ended in one of five ways. The dump must reach the output once, whatever ends the step:
    #   bg-collected  the step ends by itself, its log holds the dump
    #   bg-reopened   the same, but the step opens its log again by path (`> /dev/stderr`: O_TRUNC), which empties the log and the dump with it
    #   bg-partial    the log holds one of two saved dumps, and a dump of another step with the same markers
    #   bg-cancel, bg-cleanup  the step is ended by bg_end's cancel path, or by bg_cleanup
    MEMO_TREE=bgdiag; MEMO_FILES=bgdiag; MEMO_VERSIONS=bgdiag     # memo_prepare: no hash of the checkout
    local name="planted waiting step" slot dump dump_b foreign
    case "$mode" in
      bg-collected|bg-partial) bg_begin_always "$name" /usr/bin/bash -c '/usr/bin/sleep 0.6; echo step-output';;
      bg-reopened) bg_begin_always "$name" /usr/bin/bash -c '/usr/bin/sleep 0.6; echo reopened-output > /dev/stderr';;
      *) bg_begin_always "$name" /usr/bin/sleep 30;;
    esac
    bg_slot_get "$name"; slot="$BG_SLOT"
    dump=$'===== ACHATES STEP STALL DIAGNOSTIC =====\nstep: planted waiting step\nreason: planted-dump-text\n===== END ACHATES STEP STALL DIAGNOSTIC =====\n'
    dump_b=$'===== ACHATES STEP STALL DIAGNOSTIC =====\nstep: planted waiting step\nreason: planted-dump-b-text\n===== END ACHATES STEP STALL DIAGNOSTIC =====\n'
    foreign=$'===== ACHATES STEP STALL DIAGNOSTIC =====\nstep: another step\nreason: planted-foreign-text\n===== END ACHATES STEP STALL DIAGNOSTIC =====\n'
    if [[ "$mode" == bg-partial ]]; then printf '%s%s' "$dump" "$dump_b" > "$slot.diagnostic"; else printf '%s' "$dump" > "$slot.diagnostic"; fi
    # the supervisor appends the dump to the step's log while the step runs
    case "$mode" in
      bg-collected|bg-reopened) until [[ -e "$slot.out" ]]; do /usr/bin/sleep 0.01; done; printf '%s' "$dump" >> "$slot.out";;
      bg-partial) until [[ -e "$slot.out" ]]; do /usr/bin/sleep 0.01; done; printf '%s%s' "$foreign" "$dump" >> "$slot.out";;
    esac
    case "$mode" in
      bg-collected|bg-reopened|bg-partial) bg_end "$name";;
      bg-cancel) bg_begin_always "planted failing step" /usr/bin/false; bg_end "planted failing step"; bg_end "$name";;
      bg-cleanup) step "planted failing foreground step" /usr/bin/false;;
    esac
    return 0
  fi
  if [[ "$mode" == step-stall ]]; then
    local slot="$control/planted-stall"
    record START "planted stalled step" "$(now_us)" "$slot" none '' 0
    (
      step_identity "$slot"
      : > "$slot.out"
      /usr/bin/sleep 30 >> "$slot.out" 2>&1
    ) &
    wait
    return
  fi
  # Give the adopted burner the exact daemon argument, exercising accounting
  # without a Gradle build. Its CPU remains part of C and the same judgement.
  /usr/bin/bash -c '"$@" >/dev/null 2>&1 &' gate /usr/bin/setsid /usr/bin/bash -c '
    if [[ "$2" == detached-limit ]]; then trap "" TERM; fi
    # Publish only after at least 0.1 CPU seconds, the displayed C precision (Ξ1).
    ticks_per_second="$(/usr/bin/getconf CLK_TCK)"
    while :; do
      read -r value < "/proc/$$/stat"; value="${value##*) }"; read -r -a fields <<< "$value"
      (((fields[11] + fields[12]) * 10 >= ticks_per_second)) && break
    done
    printf "%s\n" "$$" > "$1"
    while :; do :; done' org.gradle.launcher.daemon.bootstrap.GradleDaemon "$control/detached" "$mode"
  deadline=$((SECONDS + 20))
  until [[ -s "$control/detached" ]]; do
    ((SECONDS < deadline)) || exit 124
    /usr/bin/sleep .02
  done
  read -r pid < "$control/detached"; printf '%s\n' "$pid" > "$RESULT_FILE"
  if [[ "$mode" == detached-limit ]]; then /usr/bin/sleep infinity; fi
}
GATE_PUBLISH=0
run_tier supervisor-test 0 test_work
[[ ! -f "$control/daemon-cpu-us" ]] || printf 'daemon measured-us=%s\n' "$(< "$control/daemon-cpu-us")"
EOF
  # The result file is inside this scratch directory; no other checkout is ever touched.
  /usr/bin/sleep infinity & baseline=$!  # Only this case's cleanup can end the pre-existing process.
  for mode in detached exit unbound reading detached-limit step-stall step-daemon-working step-daemon-quiet bg-collected bg-reopened bg-partial bg-cancel bg-cleanup; do
    local control
    control="$(mktemp -d)"
    printf '%s\n' "$mode" > "$control/mode"
    printf '%s\n' "$PWD" > "$control/root"
    printf 'export RESULT_FILE=%q DAEMON_PLANT_CLASSES=%q ACHATES_CACHE=%q\n' "$scratch/pid-result" "$TABLE_CLASSES" "$scratch/cache" > "$control/environment"
    initial="$(now_us)"
    # self_test already compiled this source, as for table_self_test. Reuse it.
    out="$(self_test_limit 20 /usr/bin/env -i PATH=/usr/bin:/bin LC_ALL=C /opt/java/openjdk/bin/java --enable-preview --enable-native-access=ALL-UNNAMED \
      -XX:ActiveProcessorCount=1 -XX:MaxRAM=2g -XX:+UseSerialGC -cp "$TABLE_CLASSES" GateSupervisor "$control" "$scratch/tier.sh" --supervisor-test 2>&1)"; rc=$?
    case "$mode" in
      detached)
        # Keep the supervisor's exact failure path visible on a busy host;
        # the short plant's accounting assertions and deadline stay unchanged.
        if [[ "$rc" != 0 || "$out" != *'total ok'* ]]; then
          printf 'detached supervisor exit=%s, host load=%s\n%s\n' "$rc" "$(< /proc/loadavg)" "$out"
        fi
        [[ "$rc" == 0 && "$out" == *'total ok'* && "$out" != *'C=0.0 '* ]]
        check 'prelude work and detached CPU are counted before E' "$?"
        [[ "$out" == *'gradle daemons'*accounting* && "$out" == *"the gate's own shell"*accounting* ]]
        check 'daemon CPU and the residual shell have display-only rows' "$?"
        local daemon_cpu
        daemon_cpu="$(sed -n 's/^daemon measured-us=//p' <<< "$out")"
        [[ "$daemon_cpu" =~ ^[0-9]+$ && "$daemon_cpu" -gt 0 ]]
        check 'the supervisor reads adopted daemon CPU before ending and reaping it' "$?"
        if read -r pid < "$scratch/pid-result"; then
          ! kill -0 "$pid" 2>/dev/null; check 'detached process is ended before the total line' "$?"
        else
          # A limit before the PID is published is a failed observation, not
          # an unbound-variable abort that hides the remaining cleanup cases.
          check 'detached process is ended before the total line' 1
        fi;;
      exit|unbound)
        [[ "$rc" != 0 && "$out" == *'FAILED, no verdict'* ]]; check "supervisor reports no verdict after tier $mode" "$?";;
      step-stall)
        [[ "$rc" != 0 && "$out" == *'reason: under 1 CPU second in 1 seconds'* \
          && "$out" == *'reason: wall-clock limit'* && "$out" == *'process tree:'* \
          && "$out" == *'wait channels and kernel stacks:'* && "$out" == *'fd targets:'* \
          && "$out" == *'/proc/locks:'* && "$out" == *'/usr/bin/sleep 30'* \
          && "$out" == *'FAILED, wall-clock limit'* && "$out" != *Exception* ]]
        check 'a planted stalled step writes its process tree, wait channels, fd targets and /proc/locks before the limit ends it' "$?";;
      step-daemon-working)
        [[ "$rc" != 0 && "$out" != *'reason: under 1 CPU second in 1 seconds'* \
          && "$out" == *'reason: wall-clock limit'* && "$out" == *'FAILED, wall-clock limit'* ]]
        check 'a quiet Gradle client is not stalled while its connected daemon uses CPU' "$?";;
      step-daemon-quiet)
        [[ "$rc" != 0 && "$out" == *'reason: under 1 CPU second in 1 seconds'* \
          && "$out" == *'reason: wall-clock limit'* && "$out" == *'FAILED, wall-clock limit'* ]]
        check 'a quiet Gradle client with a quiet connected daemon is dumped' "$?";;
      bg-collected)
        [[ "$rc" == 0 && "$out" == *'total ok'* && "$out" == *step-output* && "$(grep -c planted-dump-text <<< "$out")" = 1 \
          && "$out" != *'ended before it finished'* ]]
        check 'a background step that ends by itself prints its stall dump once, with its output' "$?";;
      bg-reopened)
        [[ "$rc" == 0 && "$out" == *'total ok'* && "$out" == *reopened-output* && "$(grep -c planted-dump-text <<< "$out")" = 1 \
          && "$out" == *'(its stall diagnostic, which the output above does not hold)'* ]]
        check 'a background step that opens its log again by path (the log, and the dump in it, are emptied) still has its stall dump printed once' "$?";;
      bg-partial)
        [[ "$rc" == 0 && "$out" == *'total ok'* && "$out" == *step-output* && "$(grep -c planted-dump-text <<< "$out")" = 1 \
          && "$(grep -c planted-dump-b-text <<< "$out")" = 1 && "$(grep -c planted-foreign-text <<< "$out")" = 1 ]]
        check 'of two saved dumps, the one the log holds is not printed again and the one it lacks is; a look-alike dump of another step does not stand for either' "$?";;
      bg-cancel)
        [[ "$out" == *'total FAILED'* && "$out" != *'wall-clock limit'* && "$out" == *'planted waiting step'*cancelled* \
          && "$(grep -c planted-dump-text <<< "$out")" = 1 && "$out" == *'(ended before it finished; its stall diagnostic)'* ]]
        check 'a background step that bg_end cancels after another step failed still prints its stall dump' "$?";;
      bg-cleanup)
        [[ "$out" == *'total FAILED'* && "$out" != *'wall-clock limit'* \
          && "$(grep -c planted-dump-text <<< "$out")" = 1 && "$out" == *'(ended before it finished; its stall diagnostic)'* ]]
        check 'a background step that bg_cleanup ends after a foreground step failed still prints its stall dump' "$?";;
      *)
        [[ "$rc" != 0 && "$out" == *'FAILED, wall-clock limit'* && $(( $(now_us)-initial )) -lt 20000000 ]]
        check "supervisor bounds $mode and emits a total line" "$?";;
    esac
    kill -0 "$baseline" 2>/dev/null; check "supervisor leaves a pre-existing process alive ($mode)" "$?"
  done
  kill "$baseline"; wait "$baseline" 2>/dev/null || :
  out="$(CONTROL="$scratch" SUPERVISOR_PID="$BASHPID" processes_check 2>&1)"; rc=$?
  [[ "$rc" != 0 ]]; check 'an unsupervised marker fails the orphan-parent check' "$?"
  control="$(mktemp -d)"
  out="$(/usr/bin/bash scripts/gate.sh --supervised "$control" t0 2>&1)"; rc=$?
  [[ "$rc" != 0 && "$out" == *'processes'* && "$out" == *FAILED* ]]
  check 'a forged marker prints the processes failure row and exits' "$?"
  rm -rf "$control"
  orphan_budget_self_test "$scratch"
  rm -rf "$scratch"
}

# Z4(a,c,d): real mid-tier adoption, final daemon reading, and Java-owned exit status.
orphan_budget_self_test() {
  local scratch="$1/orphans" control out rc mode sum daemon total
  mkdir -p "$scratch/results"
  cat > "$scratch/worker.sh" <<'EOF'
#!/usr/bin/bash
set -eu
output="$1"
if [[ $# -gt 1 ]]; then
  # End only after the launcher exits and every worker has been adopted.
  deadline=$((SECONDS + 20))
  until [[ -f "$2" ]]; do
    ((SECONDS < deadline)) || exit 124
    /usr/bin/sleep .02
  done
fi
for ((i=0;i<10000;i++)); do :; done
if [[ "${3:-}" == org.gradle.launcher.daemon.bootstrap.GradleDaemon ]]; then
  # Only the daemon's assertion needs a positive /proc tick reading. Burn
  # until that premise holds; the plain workers keep their times-based loop.
  while :; do
    read -r value < "/proc/$BASHPID/stat"
    value="${value##*) }"; read -r -a fields <<< "$value"
    if ((fields[11] + fields[12] >= 2)); then break; fi
  done
fi
times > "$output.times"
read -r u s < "$output.times"
own_us=0
for value in "$u" "$s"; do
  minutes="${value%m*}"; seconds="${value#*m}"; seconds="${seconds%s}"
  own_us=$((own_us + (minutes * 60000 + 10#${seconds%.*} * 1000 + 10#${seconds#*.}) * 1000))
done
read -r value < "/proc/$BASHPID/stat"
value="${value##*) }"; read -r -a fields <<< "$value"
printf '%s %s %s\n' "$BASHPID" "$own_us" "$((fields[11] + fields[12]))" > "$output"
EOF
  cat > "$scratch/tier.sh" <<'EOF'
#!/usr/bin/bash
set -uo pipefail
control="$2"; root="$(<"$control/root")"; scratch="$(<"$control/scratch")"; mode="$(<"$control/mode")"
SPAN_CLOCK="$EPOCHREALTIME"
set -- --library
. "$root/scripts/gate.sh"
SPAN_CGROUP="$(cg_dir)"; CG_DIR="$SPAN_CGROUP"; SPAN_CPU="$(usage_us)"
span_start "$control" t0
INIT_FAILURE=""; processes_check || INIT_FAILURE=processes
test_work() {
  local count=200
  if [[ "$mode" != exit ]]; then
    /usr/bin/bash -c '"$@" >/dev/null 2>&1 &' gate /usr/bin/bash "$scratch/worker.sh" \
      "$scratch/results/daemon" "$control/release" org.gradle.launcher.daemon.bootstrap.GradleDaemon
    # The daemon is already adopted. Two sequential orphan sentinels prove
    # a whole daemonSample pass completed while it was alive, regardless of
    # enumeration order within the pass that reaped the first sentinel.
    # A sentinel cannot exit until its launcher has returned: only then is
    # it adopted, so its disappearance proves a supervisor reap.
    local sentinel pid deadline value parent
    for sentinel in 1 2; do
      /usr/bin/bash -c '/usr/bin/bash -c '\''printf "%s\n" "$BASHPID" > "$1"; until [[ -e "$1.go" ]]; do :; done'\'' sentinel "$1" >/dev/null 2>&1 &' sentinel "$scratch/sentinel-$sentinel"
      : > "$scratch/sentinel-$sentinel.go"
      deadline=$((SECONDS + 20))
      until [[ -s "$scratch/sentinel-$sentinel" ]]; do
        ((SECONDS < deadline)) || exit 124
        /usr/bin/sleep .02
      done
      read -r pid < "$scratch/sentinel-$sentinel"
      while [[ -e "/proc/$pid/stat" ]]; do
        ((SECONDS < deadline)) || exit 124
        /usr/bin/sleep .02
      done
    done
  fi
  [[ "$mode" != exit ]] || count=8
  /usr/bin/bash -c 'for ((i=0;i<$4;i++)); do /usr/bin/bash "$1" "$2/$i" "$3" >/dev/null 2>&1 & done' \
    gate "$scratch/worker.sh" "$scratch/results" "$control/release" "$count"
  : > "$control/release"
  if [[ "$mode" == exit ]]; then
    printf 'FAILED, stand-in exit 37\n' > "$control/verdict"
    exit 37
  fi
  # Wait for every end report AND for its process to end, before starting the one-second check.
  local ended i pid cpu ticks value state parent zombies=0 sum=0 daemon=0
  local deadline=$((SECONDS + 20))
  while :; do
    ended=1
    for i in {0..199} daemon; do
      [[ -f "$scratch/results/$i" ]] || { ended=0; break; }
      read -r pid cpu ticks < "$scratch/results/$i"
      if { read -r value < "/proc/$pid/stat"; } 2>/dev/null; then
        value="${value##*) }"
        [[ "$value" == Z* ]] || { ended=0; break; }
      fi
    done
    ((ended)) && break
    ((SECONDS < deadline)) || exit 124
    /usr/bin/sleep .02
  done
  /usr/bin/sleep 1
  for value in /proc/[0-9]*/stat; do
    { read -r value < "$value"; } 2>/dev/null || continue
    value="${value##*) }"; read -r state parent _ <<< "$value"
    [[ "$state" != Z || "$parent" != "$SUPERVISOR_PID" ]] || zombies=$((zombies + 1))
  done
  for i in {0..199}; do read -r pid cpu ticks < "$scratch/results/$i"; sum=$((sum + cpu)); done
  read -r pid cpu ticks < "$scratch/results/daemon"
  # Compare the daemon on /proc's tick scale; times has finer precision and
  # separately rounded utime/stime ticks can be below that end reading.
  daemon=$((ticks * 1000000 / $(/usr/bin/getconf CLK_TCK)))
  printf 'orphan zombies=%s own-us=%s daemon-own-us=%s\n' "$zombies" "$sum" "$daemon"
}
GATE_PUBLISH=0
run_tier orphan-reading 60 test_work
rc=$?
printf 'daemon final-us=%s\n' "$(< "$control/daemon-cpu-us")"
exit "$rc"
EOF
  for mode in reading exit; do
    rm -f "$scratch/results/"*
    control="$(mktemp -d)"
    printf '%s\n' "$PWD" > "$control/root"
    printf '%s\n' "$scratch" > "$control/scratch"
    printf '%s\n' "$mode" > "$control/mode"
    : > "$control/environment"
    out="$(self_test_limit 20 /usr/bin/env -i PATH=/usr/bin:/bin LC_ALL=C /opt/java/openjdk/bin/java --enable-preview --enable-native-access=ALL-UNNAMED \
      -XX:ActiveProcessorCount=1 -XX:MaxRAM=2g -XX:+UseSerialGC -cp "$TABLE_CLASSES" GateSupervisor "$control" "$scratch/tier.sh" t0 2>&1)"; rc=$?
    if [[ "$mode" == reading ]]; then
      [[ "$rc" == 0 && "$out" == *'total ok'* && "$out" == *'orphan zombies=0 '* ]]
      check '200 ended orphans leave exactly zero supervisor zombies after one second mid-tier' "$?"
      sum="$(sed -n 's/^orphan zombies=[0-9]* own-us=\([0-9]*\).*/\1/p' <<< "$out")"
      total="$(sed -n 's/^total .* C=\([0-9.]*\) .*/\1/p' <<< "$out")"
      [[ "$sum" =~ ^[0-9]+$ && "$sum" -gt 0 && -n "$total" ]] && \
        awk -v c="$total" -v s="$sum" 'BEGIN { exit !(c * 1000000 >= s) }'
      check 'the judged tier C retains at least the sum of 200 orphans own CPU from times' "$?"
      daemon="$(sed -n 's/^orphan .* daemon-own-us=\([0-9]*\).*/\1/p' <<< "$out")"
      sum="$(sed -n 's/^daemon final-us=\([0-9]*\).*/\1/p' <<< "$out")"
      [[ "$daemon" =~ ^[0-9]+$ && "$daemon" -gt 0 && "$sum" =~ ^[0-9]+$ && "$sum" -ge "$daemon" ]]
      check 'a daemon ending mid-tier retains its final own CPU in the daemon row' "$?"
    else
      [[ "$rc" == 37 && "$out" == *'total FAILED, stand-in exit 37'* ]]
      check 'Java keeps tier exit 37 while adopted processes end around its exit' "$?"
    fi
    printf 'orphan self-test (%s), exit=%s, host load=%s\n%s\n' "$mode" "$rc" "$(< /proc/loadavg)" "$out"
  done
}
