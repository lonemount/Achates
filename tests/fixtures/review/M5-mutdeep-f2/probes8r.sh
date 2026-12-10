#!/usr/bin/env bash
# Reviewer's probes of M5-mutdeep-f2, step 0, round 8 (decision "M5-mutdeep-f2, round 8's form"). Not a fixture and not a gate check.
#   keys  the self-test's key checks (main's checkoutKeyChecks) on one temporary repository: git init, add, commit in E_G (row C13), and
#         codeKey's git ls-files (call site 1672, row C2) in E_L and, beside it, in E_G; the listings and the config files each reads
#   elan  N40: where elan's own default looks when ELAN_HOME is unset and HOME is unset, empty or set (elan show, read only)
#   bash tests/fixtures/review/M5-mutdeep-f2/probes8r.sh <scratch: absent or empty, outside the checkout> [keys elan]
set -u
here=$(cd "$(dirname "$0")" && pwd); CO=$(cd "$here/../../../.." && pwd)
S=${1:?scratch directory}; shift
if [ -e "$S" ] && [ -n "$(ls -A "$S")" ]; then echo "the scratch directory must be absent or empty"; exit 2; fi
mkdir -p "$S" && S=$(cd "$S" && pwd)
case "$S/" in "$CO"/*) echo "the scratch directory must be outside the checkout"; exit 2 ;; esac
secs=("$@"); [ ${#secs[@]} -eq 0 ] && secs=(keys elan)
LOC=(); for v in LANG $(env | sed -n 's/^\(LC_[A-Z_]*\)=.*/\1/p' | sort); do [ -n "${!v+x}" ] && LOC+=("$v=${!v}"); done
EL=(PATH=/usr/local/bin:/usr/bin:/bin "${LOC[@]}"); EG=("${EL[@]}" GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null)
PW=$(getent passwd "$(id -u)" | cut -d: -f6)
bad=0
for sec in "${secs[@]}"; do case $sec in
keys)
  echo "== keys: one repository, git in E_G (init, add, commit) and codeKey's ls-files in E_L (C2) and in E_G"
  T=$S/keys; mkdir -p "$T"; cd "$T" || exit 2
  ls_() { env -i "$@" git ls-files -z -co --exclude-standard | tr '\0' ' '; }
  env -i "${EG[@]}" git init -q --template=; echo "   init (E_G): exit $?"
  printf '**Milestone:** M5\nbody one\n' > STATUS.md; printf 'ignored/\n' > .gitignore
  mkdir -p corpora/regression ignored; printf '[false,17]\n' > 'corpora/regression/review.Bools#unused(ZI)I.ndjson'; echo x > ignored/f
  a=$(ls_ "${EL[@]}"); b=$(ls_ "${EG[@]}"); echo "   untracked: E_L [$a]"; [ "$a" = "$b" ] && echo "   untracked: E_G the same" || { echo "   BAD E_G [$b]"; bad=$((bad + 1)); }
  env -i "${EG[@]}" git add -- STATUS.md .gitignore corpora; echo "   add (E_G): exit $?"
  env -i "${EG[@]}" git -c 'user.name=Key self-test' -c user.email=key@example.invalid -c commit.gpgsign=false commit -qm 'key inputs'
  echo "   commit (E_G): exit $?"
  a=$(ls_ "${EL[@]}"); b=$(ls_ "${EG[@]}"); echo "   committed: E_L [$a]"; [ "$a" = "$b" ] && echo "   committed: E_G the same" || { echo "   BAD E_G [$b]"; bad=$((bad + 1)); }
  echo "   config files read: E_L [$(env -i "${EL[@]}" git config --list --show-origin | cut -f1 | sort -u | tr '\n' ' ')] E_G [$(env -i "${EG[@]}" git config --list --show-origin | cut -f1 | sort -u | tr '\n' ' ')]"
  echo "   /etc/gitconfig $([ -e /etc/gitconfig ] && echo present || echo absent); $(git --version)"
  cd "$S" || exit 2 ;;
elan)
  echo "== elan: elan's own default with ELAN_HOME unset (elan show; the first line names the toolchains it looks in)"
  E=$(command -v elan || echo /cache/elan/bin/elan); cd "$S" || exit 2
  for h in "HOME unset" "HOME=" "HOME=$PW"; do
    case $h in "HOME unset") set -- ;; *) set -- "$h" ;; esac
    echo "   $h: $(env -i PATH=/usr/bin:/bin "$@" "$E" show 2>&1 | head -1)" | sed "s|$PW|<passwd home>|g"
  done ;;
*) echo "unknown section $sec"; exit 2 ;;
esac; done
echo "== $bad BAD"
[ "$bad" = 0 ]
