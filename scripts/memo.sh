# The memo store of the gate steps (PLAN §10.3), sourced by scripts/gate.sh and scripts/build-generated.sh.
# A step that passed is recorded under a key, the SHA-256 of everything it depends on; the next run with the same key skips it.
# Only a pass is recorded, so a failure is never replayed. The store is $ACHATES_CACHE (default <cwd>/.achates-cache),
# subdirectory gate/, entry <aa>/<key>: the layout of frontend/verify's MemoCache, apart from the subdirectory.
# Callers run from the repository root.

memo_dir() { echo "${ACHATES_CACHE:-$PWD/.achates-cache}/gate"; }

# memo_key <part>...: the key of a step: the SHA-256 of its parts, each ended by NUL.
memo_key() { { printf '%s\0' "$@"; } | sha256sum | cut -c1-64; }

# memo_path <key>: the path of the entry.
memo_path() { echo "$(memo_dir)/${1:0:2}/$1"; }

# memo_record <entry> <name>: record a pass.
memo_record() {
  mkdir -p "$(dirname "$1")" && printf '%s\n' "$2" > "$1.$$" && ln "$1.$$" "$1" 2>/dev/null   # first writer wins
  rm -f "$1.$$"
}
