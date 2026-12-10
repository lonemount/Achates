# A helper of probes2.sh (not a fixture): writes its pid, sleeps <s>, works <n> x 100,000 loop rounds (about 0.17 CPU s each), sleeps <s>.
echo $$ > "$1"; sleep "$2"; for ((i = 0; i < $3 * 100000; i++)); do :; done; sleep "$4"
