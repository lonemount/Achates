#!/usr/bin/env bash
# Deterministic delta from Docker 29.5.2's vendored JSON. No host changes.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
jq --tab '
  .syscalls |= map(select((.names == ["clone3"] and .action == "SCMP_ACT_ERRNO") | not)) |
  .syscalls += [
    {names:["clone","clone3","setns","mount","umount2","pivot_root"],
     action:"SCMP_ACT_ALLOW",
     comment:"M5-T7a: namespace creation/entry and the legacy mount interface; clone3 flags are indirect and cannot be inspected by classic seccomp"},
    {names:["unshare"], action:"SCMP_ACT_ALLOW",
     args:[{index:0,value:2180906879,valueTwo:0,op:"SCMP_CMP_MASKED_EQ"}],
     comment:"M5-T7a: only user,mount,pid,net,uts,ipc,cgroup,time namespace bits"}
  ]
' baseline/default.json > seccomp-perimeter.json
# Unified diff exit 1 means a delta, not a failure.
diff -u --label Docker-29.5.2/default.json --label containers/seccomp-perimeter.json \
  baseline/default.json seccomp-perimeter.json > seccomp-perimeter.diff || test "$?" -eq 1
