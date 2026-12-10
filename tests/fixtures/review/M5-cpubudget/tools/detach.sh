# A helper of probes2.sh (not a fixture): a step that hands its work to a process of its own session and returns 0 at once.
#   bash detach.sh <pid file> <sleep s> <work, x 100,000 loop rounds> <sleep s>
setsid bash "$(dirname "$0")/orphan-body.sh" "$@" > /dev/null 2>&1 < /dev/null & exit 0
