#!/usr/bin/env bash
# Supply observed Docker-host rendering inputs. This never loads a policy.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
if [ "$#" -ne 4 ]; then
  echo 'usage: bash containers/render-apparmor.sh <abi-present:true|false> <tunables-present:true|false> <base-present:true|false> <daemon-label>' >&2
  exit 2
fi
java RenderAppArmor.java . "$@"
diff -u --label Docker-29.5.2/docker-default --label containers/apparmor-perimeter \
  baseline/docker-default apparmor-perimeter > apparmor-perimeter.diff || test "$?" -eq 1
