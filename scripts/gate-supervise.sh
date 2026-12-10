#!/usr/bin/bash
# Called before T_0. Serialize the step environment with bash builtins, then start
# the judgement's supervisor under env -i. No caller VM flags reach the supervisor.
set -uo pipefail
control=$(/usr/bin/env -i /usr/bin/mktemp -d /tmp/achates-tier.XXXXXXXX)
export -p > "$control/environment"
export -pf >> "$control/environment"
exec /usr/bin/env -i PATH=/usr/bin:/bin LC_ALL=C \
  /opt/java/openjdk/bin/java --enable-preview --enable-native-access=ALL-UNNAMED \
  -XX:ActiveProcessorCount=1 -XX:MaxRAM=2g -XX:+UseSerialGC \
  --source 21 scripts/GateSupervisor.java "$control" "$PWD/scripts/gate.sh" "$1"
