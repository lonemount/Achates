#!/usr/bin/env bash
# A queue command with two independently capped invocations and its own R4 store.
set -uo pipefail
run="$1"; index="$2"; scratch_root="$3"; probe_log="$4"; timed="$5"
. "${BASH_SOURCE[0]%/*}/gate.sh"
READS_INSTALL_INDEX="$index"; READS_TMP="$scratch_root"
PROBE_LOG="${7:-}"; CG_DIR="${8:-}"
INSTALL_KEY="${9:-}"
MEMO_FILES="$(< "$6")"; MEMO_VERSIONS="$(< "$READS_TMP/versions")"
reads_loaded_gate "$run" "$probe_log" "$timed"
