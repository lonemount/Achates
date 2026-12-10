# A helper of tools/orphans.sh (not a fixture): n short-lived orphans. Each child forks a grandchild and exits at once, so the
# grandchild is adopted by the nearest subreaper (the gate's supervisor) and, when it exits, stays there as a zombie until that
# subreaper reaps it.   python3 -I -S orphans.py <n>
import os, sys
for _ in range(int(sys.argv[1])):
    pid = os.fork()
    if pid == 0:
        if os.fork() == 0:
            os._exit(0)
        os._exit(0)
    os.waitpid(pid, 0)
