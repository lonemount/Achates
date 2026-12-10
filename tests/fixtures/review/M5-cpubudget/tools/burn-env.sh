# A helper of probes2.sh (not a fixture): a file for BASH_ENV. Every non-interactive bash sources it at start; it works only in the probe's.
case "$0" in *probe-b7.sh|*gate-probe.sh) for ((i = 0; i < 400000; i++)); do :; done ;; esac
