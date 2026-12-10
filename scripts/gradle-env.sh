# Gradle home of a checkout in the agent image. Sourced (POSIX sh) by ./gradlew and by scripts/gate.sh; not run by itself.
#
# Why: every container mounts the same /cache volume, and each has its own network namespace. Gradle's cache locks are
# released on request over a local socket (the contention handler); a request from another container never reaches the
# lock's owner, so a build waits for the lock until it times out for as long as that container's daemon (3 h idle) lives.
# So no two containers may write the same Gradle user home. Here each checkout gets a private one, <checkout>/.gradle-user
# (ignored by git), which reads from the shared one only what nobody writes at run time:
#   - dependencies: GRADLE_RO_DEP_CACHE = <shared>/caches (Gradle's read-only dependency cache, offline-capable),
#   - the Gradle distribution: wrapper/dists is a link to the shared one (the wrapper's own lock is an OS file lock),
#   - a seed under $ACHATES_CACHE/gradle-seed/<gradle version>/: the generated Gradle API jars, the compiled build scripts
#     and transforms (what makes a first build in a fresh home take a minute) and the local build cache entries (what
#     makes a fresh checkout's first build and test run a cache hit when any checkout built the same inputs).
#     The seed is copied, never shared. Completed content-keyed Kotlin DSL and transform workspaces are added as they appear,
#     including after a build-logic change, and pulled into existing homes too. achates_gradle_seed_publish adds to it after a green run; every write is a
#     temporary file renamed into place, so a reader never sees a partial entry. The entries are in build-cache-g<N>, N the
#     generation below; a home of an earlier generation is emptied at its first run.
# Only in the container (ACHATES_IN_CONTAINER): on a host the default home is used. ACHATES_GRADLE_SHARED=1 opts out.
# The build cache is keyed by each task's declared inputs, as before; the tests that read files outside their module
# declare them (build.gradle.kts of frontend/ir, frontend/value, generator), by content and relative path, and pass the
# locations as achates.convention.PathProperties (an absolute path in a key makes every worktree miss).
# The build cache shared by all checkouts, $ACHATES_CACHE/gradle-build-cache-g<N> (N the generation; a branch of an earlier one writes gradle-build-cache, which nothing reads now) (a "remote" directory cache of settings.gradle.kts,
# ACHATES_GRADLE_BUILD_CACHE): it takes no lock, an entry is renamed into place, so a fresh worktree's first build finds what any worktree
# stored, without waiting for a tier to publish the seed. It is OFF unless ACHATES_SHARED_BUILD_CACHE=1 (M3-T13d): see "One build at a time"
# below for the incident (an incomplete compile output stored under a right key) and for what has to be shown before it is turned on again.
# Notes and timings: docs/notes/t0-budget.md; the incident: docs/notes/build-cache-incident.md.
#
# One build at a time (M3-T13d). Two Gradle builds at once in ONE checkout write the same build/ directories: one build's compile
# cleans and rewrites the classes while the other's snapshot of them, and the entry it stores in the build cache, is taken, so a build
# that succeeds can store (and record as its own output) a directory with only some of the classes under the key of the whole. Measured:
# 30 rounds of two `compileJava --rerun-tasks` of frontend/lift started together stored 5 entries with 28 to 41 of its 43 classes, and 4
# builds failed with "cannot find symbol" in the other's output. Nothing in Gradle prevents it (a task's output is not locked between
# builds, only Gradle's own caches are); the gate's sets that run `./gradlew :frontend:lift:jar` side by side in a fresh worktree, `bin/achates`
# when it finds the CLI stale, and a commit hook beside a session's own build do it. So ./gradlew takes an exclusive lock on the checkout
# for the whole of its run (achates_gradle_serialize; `flock`, which the container has): the second build waits for at most
# 120 seconds. A lock that is still held then fails the build and names the holder (pid and command); it is never retried.
# A build started by a build that holds the lock (a test that runs ./gradlew) sees ACHATES_GRADLE_LOCKED and does not wait for its parent.
# Every taker of the checkout's lock goes through this one bounded acquisition: ./gradlew, the gate's own `gradle build` step and `make deep`'s
# verdict step (achates_gradle_locked_run). None takes it with a bare `flock`, which waits without a bound and, with ACHATES_GRADLE_LOCKED set,
# makes ./gradlew skip the bound.

_achates_gradle_version() {   # $1 = checkout root
  sed -n 's/^distributionUrl=.*gradle-\([0-9][0-9.]*\)-.*/\1/p' "$1/gradle/wrapper/gradle-wrapper.properties" 2>/dev/null
}

_achates_gradle_seed() {      # $1 = checkout root, $2 = gradle version: the seed directory
  printf '%s/gradle-seed/%s' "${ACHATES_CACHE:-$1/.achates-cache}" "$2"
}

_achates_gradle_dirs="generated-gradle-jars kotlin-dsl transforms"

# The generation of the build cache entries (M3-T13d). Entries of an earlier generation are neither pulled from the seed nor published to it: the
# builds of those generations could run two at a time in one checkout and store a compile output with some of its classes (see "One build at a
# time" below), and nothing says which entries are such: a home of an earlier generation drops its local cache when it first runs, and starts again
# from the seed. Raise it when an entry of the cache is found to be wrong.
_achates_cache_gen=2

# _achates_copy_in <from> <to>: copy a directory tree to a temporary name beside <to>, then rename it, unless <to> exists.
_achates_copy_in() {
  [ -d "$1" ] && [ ! -e "$2" ] || return 0
  cp -a "$1" "$2.tmp.$$" 2>/dev/null && { mv -nT "$2.tmp.$$" "$2" 2>/dev/null || true; }
  [ ! -e "$2.tmp.$$" ] || rm -r "$2.tmp.$$"
}

# Merge completed immutable workspaces, not locks or in-progress directories. Gradle 8.10 names the final
# workspace by a 32-digit content key (Kotlin accessors also use -PS/-VC); its temporary workspace adds a UUID.
# Each absent directory is copied and renamed whole, just as the initial seed is. _new marks growth for the stamp.
_achates_merge_compiler_entries() {
  [ -d "$1" ] || return 0
  case ${1##*/} in
    kotlin-dsl) set -- "$1" "$2" "$1"/scripts/* "$1"/accessors/* ;;
    transforms) set -- "$1" "$2" "$1"/* ;;
    *) return 0 ;;
  esac
  _ce_from=$1; _ce_to=$2; shift 2
  for _ce_entry in "$@"; do
    [ -d "$_ce_entry" ] || continue
    _ce_name=${_ce_entry##*/}; _ce_key=${_ce_name%%-*}
    case $_ce_key in *[!0-9a-f]*) continue ;; esac
    [ "${#_ce_key}" = 32 ] || continue
    case $_ce_name in "$_ce_key"|"$_ce_key-PS"|"$_ce_key-VC") ;; *) continue ;; esac
    _ce_dest=$_ce_to/${_ce_entry#"$_ce_from"/}
    [ ! -e "$_ce_dest" ] || continue
    mkdir -p "${_ce_dest%/*}" 2>/dev/null || continue
    _achates_copy_in "$_ce_entry" "$_ce_dest"
    [ ! -d "$_ce_dest" ] || _new=1
  done
}

# _achates_copy_entries <from dir> <to dir>: copy the build cache entries (files named by a 32-digit hex key) that <to> lacks,
# each through a temporary name. Sets _new to 1 when it copied one.
_achates_copy_entries() {
  [ -d "$1" ] || return 0
  mkdir -p "$2" 2>/dev/null || return 0
  for _f in "$1"/*; do
    [ -f "$_f" ] || continue
    _n=${_f##*/}
    case $_n in *[!0-9a-f]*) continue ;; esac
    [ "${#_n}" = 32 ] && [ ! -e "$2/$_n" ] || continue
    cp -p "$_f" "$2/.tmp.$_n.$$" 2>/dev/null && mv -n "$2/.tmp.$_n.$$" "$2/$_n" 2>/dev/null && _new=1
    rm -f "$2/.tmp.$_n.$$"
  done
}

# achates_gradle_env <checkout root>: point this process and its children at the private home.
achates_gradle_env() {
  [ -n "${ACHATES_IN_CONTAINER:-}" ] && [ -z "${ACHATES_GRADLE_SHARED:-}" ] || return 0
  _root=$1
  _home=$_root/.gradle-user
  [ "${GRADLE_USER_HOME:-}" != "$_home" ] || return 0   # a nested call (bin/achates runs ./gradlew)
  _shared=${ACHATES_GRADLE_SHARED_HOME:-${GRADLE_USER_HOME:-$HOME/.gradle}}
  _ver=$(_achates_gradle_version "$_root")
  [ -n "$_ver" ] || return 0
  mkdir -p "$_home/wrapper" "$_home/caches/$_ver" 2>/dev/null || return 0
  if [ ! -f "$_home/.build-cache-g$_achates_cache_gen" ]; then
    # a home of an earlier generation: its local build cache may hold a wrong entry, and it would publish it to the seed; start it again from the seed
    if [ -f "$_home/.seeded" ]; then rm -rf "$_home/caches/build-cache-1" "$_home/.seeded"; fi
    touch "$_home/.build-cache-g$_achates_cache_gen"
  fi
  if [ ! -e "$_home/wrapper/dists" ] && [ -d "$_shared/wrapper/dists" ]; then
    ln -s "$_shared/wrapper/dists" "$_home/wrapper/dists" 2>/dev/null || true
  fi
  if [ -z "${GRADLE_RO_DEP_CACHE:-}" ] && [ -d "$_shared/caches/modules-2" ]; then
    GRADLE_RO_DEP_CACHE=$_shared/caches; export GRADLE_RO_DEP_CACHE
  fi
  # Pull the seed when the home is new or the seed has grown since. Before any seed exists (the first run on a volume) the
  # shared home's own caches stand in for it: what another run wrote there is complete, since Gradle writes each of these
  # caches in whole.
  _seed=$(_achates_gradle_seed "$_root" "$_ver")
  if [ ! -f "$_home/.seeded" ] || { [ -f "$_seed/.stamp" ] && [ "$_seed/.stamp" -nt "$_home/.seeded" ]; }; then
    _new=0
    for _d in $_achates_gradle_dirs; do
      _achates_copy_in "$_seed/caches/$_d" "$_home/caches/$_ver/$_d"
      _achates_merge_compiler_entries "$_seed/caches/$_d" "$_home/caches/$_ver/$_d"
      _achates_copy_in "$_shared/caches/$_ver/$_d" "$_home/caches/$_ver/$_d"
      _achates_merge_compiler_entries "$_shared/caches/$_ver/$_d" "$_home/caches/$_ver/$_d"
    done
    _new=0
    _achates_copy_entries "$_seed/build-cache-g$_achates_cache_gen" "$_home/caches/build-cache-1"
    touch "$_home/.seeded"
  fi
  ACHATES_GRADLE_SHARED_HOME=$_shared; export ACHATES_GRADLE_SHARED_HOME
  GRADLE_USER_HOME=$_home; export GRADLE_USER_HOME
  # The build cache of all checkouts (settings.gradle.kts reads this): a directory of the cache volume, read and written by every build that
  # opts in (ACHATES_SHARED_BUILD_CACHE=1); off by default, see above.
  if [ "${ACHATES_SHARED_BUILD_CACHE:-}" = 1 ] && [ -z "${ACHATES_GRADLE_BUILD_CACHE:-}" ] && [ -n "${ACHATES_CACHE:-}" ]; then
    ACHATES_GRADLE_BUILD_CACHE=$ACHATES_CACHE/gradle-build-cache-g$_achates_cache_gen; export ACHATES_GRADLE_BUILD_CACHE
    mkdir -p "$ACHATES_GRADLE_BUILD_CACHE" 2>/dev/null || true
  fi
}

# achates_gradle_seed_publish <checkout root>: add this checkout's caches to the seed (after a run that passed).
achates_gradle_seed_publish() {
  _root=$1
  _home=$_root/.gradle-user
  [ "${GRADLE_USER_HOME:-}" = "$_home" ] || return 0
  _ver=$(_achates_gradle_version "$_root")
  [ -n "$_ver" ] || return 0
  _seed=$(_achates_gradle_seed "$_root" "$_ver")
  mkdir -p "$_seed/caches" "$_seed/build-cache-g$_achates_cache_gen" 2>/dev/null || return 0
  _new=0
  for _d in $_achates_gradle_dirs; do
    if [ ! -e "$_seed/caches/$_d" ] && [ -d "$_home/caches/$_ver/$_d" ]; then
      _achates_copy_in "$_home/caches/$_ver/$_d" "$_seed/caches/$_d"; _new=1
    fi
    _achates_merge_compiler_entries "$_home/caches/$_ver/$_d" "$_seed/caches/$_d"
  done
  _achates_copy_entries "$_home/caches/build-cache-1" "$_seed/build-cache-g$_achates_cache_gen"
  find "$_seed/build-cache-g$_achates_cache_gen" -type f -mtime +30 -delete 2>/dev/null   # an entry nobody has needed for a month
  if [ "$_new" = 1 ] || [ ! -f "$_seed/.stamp" ]; then touch "$_seed/.stamp"; fi
  # Our own copies are as new as the seed now, so the next run need not pull them back.
  touch "$_home/.seeded"
  return 0
}

# _achates_gradle_lock_holder <lock>: print the pid and command of the process that holds <lock>. `/proc/locks` names the process that took it, when
# its entry and an open fd of that process both name <lock> (the fd check distinguishes equal inode numbers on different file systems). When the
# locker has exited and a child keeps the descriptor, the kernel lists no live pid for the lock; the open file description that holds it still shows
# a `lock:` line in /proc/<pid>/fdinfo/<fd>, so the lowest pid with such an fd on <lock> is named. `unavailable` only when both searches find nothing, for
# example a holder that ends while this reads.
_achates_gradle_lock_holder() {
  _agl_identity=$(stat -Lc '%d:%i' "$1" 2> /dev/null) || _agl_identity=
  _agl_inode=${_agl_identity#*:}
  if [ -n "$_agl_identity" ] && [ -r /proc/locks ]; then
    while IFS= read -r _agl_line; do
      set -- $_agl_line
      [ "${2:-}" != '->' ] || continue
      _agl_pid=${5:-}; _agl_key=${6:-}
      [ "${_agl_key##*:}" = "$_agl_inode" ] || continue
      case $_agl_pid in ''|*[!0-9]*) continue ;; esac
      _agl_found=0
      for _agl_fd in /proc/"$_agl_pid"/fd/*; do
        [ "$(stat -Lc '%d:%i' "$_agl_fd" 2> /dev/null)" = "$_agl_identity" ] && { _agl_found=1; break; }
      done
      [ "$_agl_found" = 1 ] || continue
      _agl_command=$(tr '\000\n\r' '   ' < /proc/"$_agl_pid"/cmdline 2> /dev/null)
      [ -n "$_agl_command" ] || _agl_command=$(cat /proc/"$_agl_pid"/comm 2> /dev/null)
      printf 'pid %s command %s\n' "$_agl_pid" "${_agl_command:-unavailable}"
      return 0
    done < /proc/locks
  fi
  if [ -n "$_agl_identity" ]; then
    _agl_best=
    for _agl_info in $(grep -l -s -E "^lock:.*:$_agl_inode " /proc/[0-9]*/fdinfo/* 2> /dev/null); do
      _agl_pid=${_agl_info#/proc/}; _agl_pid=${_agl_pid%%/*}; _agl_fd=${_agl_info##*/}
      [ "$(stat -Lc '%d:%i' /proc/"$_agl_pid"/fd/"$_agl_fd" 2> /dev/null)" = "$_agl_identity" ] || continue
      if [ -z "$_agl_best" ] || [ "$_agl_pid" -lt "$_agl_best" ]; then _agl_best=$_agl_pid; fi
    done
    if [ -n "$_agl_best" ]; then
      _agl_command=$(tr '\000\n\r' '   ' < /proc/"$_agl_best"/cmdline 2> /dev/null)
      [ -n "$_agl_command" ] || _agl_command=$(cat /proc/"$_agl_best"/comm 2> /dev/null)
      printf 'pid %s command %s\n' "$_agl_best" "${_agl_command:-unavailable}"
      return 0
    fi
  fi
  printf '%s\n' 'pid unavailable command unavailable'
}

# _achates_gradle_lock_take <checkout root>: take the checkout's exclusive lock on descriptor 9 and return 0. The checkout's root directory is the lock (`flock`
# takes a directory): a file under build/ is lost when `rm -rf build` removes it, and the next build locks a new one. A build that has to wait says whose lock
# it is. After 120 seconds it prints the holder and exits with 75: the fixed bound is not a retry and is not configurable by a caller. Returns 1, and takes
# nothing, when the directory cannot be opened.
_achates_gradle_lock_take() {
  _lock=$1
  exec 9< "$_lock" || return 1
  if ! flock -n 9 2> /dev/null; then
    echo "gradlew: another Gradle build of $1 is running; waiting at most 120 seconds for it to end (one build at a time per checkout: scripts/gradle-env.sh)" >&2
    if flock -w 120 -E 75 9; then :
    else
      _lock_status=$?
      if [ "$_lock_status" = 75 ]; then
        _holder=$(_achates_gradle_lock_holder "$_lock")
        echo "gradlew: timed out after 120 seconds waiting for the Gradle build lock on $1; holder $_holder" >&2
      else
        echo "gradlew: failed to acquire the Gradle build lock on $1 (flock exit $_lock_status)" >&2
      fi
      exec 9<&-
      exit "$_lock_status"
    fi
  fi
  return 0
}

# _achates_gradle_run_held <command...>: run the command with the lock held on descriptor 9, then exit with its status. Descriptor 9 stays in this waiting
# shell and is closed for the command, so the Gradle daemon that a build starts does not inherit and hold it. A build that the command starts sees
# ACHATES_GRADLE_LOCKED and does not wait for its parent.
_achates_gradle_run_held() {
  ACHATES_GRADLE_LOCKED=1; export ACHATES_GRADLE_LOCKED
  "$@" 9<&-
  _gradle_status=$?
  exec 9<&-
  exit "$_gradle_status"
}

# achates_gradle_serialize <checkout root> <gradlew> [args]: run <gradlew> with the checkout's Gradle lock held, then exit with its status; returns when
# no lock is wanted: the caller holds it already (ACHATES_GRADLE_LOCKED), there is no flock, or the command builds nothing (--stop, --status, --version,
# --help). The bounded acquisition is _achates_gradle_lock_take's.
achates_gradle_serialize() {
  [ -z "${ACHATES_GRADLE_LOCKED:-}" ] || return 0
  command -v flock > /dev/null 2>&1 || return 0
  _root=$1; _gw=$2; shift 2
  for _a in "$@"; do
    case $_a in --stop|--status|--version|-v|--help|-h|'-?') return 0 ;; esac
  done
  [ -d "$_root" ] || return 0
  _achates_gradle_lock_take "$_root" || return 0
  _achates_gradle_run_held "$_gw" "$@"
}

# achates_gradle_locked_run <checkout root> <command...>: run any command that builds with Gradle in the checkout (the gate's `gradle build` step, `make deep`'s verdict
# step) with the same lock, taken by the same bounded acquisition as ./gradlew's, then exit with its status. It does not look at the command's arguments.
# When the caller holds the lock already, or there is no flock or no directory, it runs the command as it is (exec), and then does not set the variable: a command
# that must not come back to this function (scripts/deep-verdict.sh runs itself through it) sets ACHATES_GRADLE_LOCKED=1 itself (`env`), on every path.
achates_gradle_locked_run() {
  _root=$1; shift
  if [ -z "${ACHATES_GRADLE_LOCKED:-}" ] && command -v flock > /dev/null 2>&1 && [ -d "$_root" ]; then
    if _achates_gradle_lock_take "$_root"; then _achates_gradle_run_held "$@"; fi
  fi
  exec "$@"
}
