# A helper of run.sh (not a fixture): a process that keeps a second thread burning CPU.
#   python3 -I -S leader.py <pid file> exit|keep
# exit: the main thread then leaves with pthread_exit, so the process runs on in its second thread while /proc/<pid>/stat shows the
#       thread-group leader's state, Z (the kernel keeps an exited leader as a zombie until the group's last thread ends).
# keep: the main thread waits for the second one: an ordinary running process (the guard).
import ctypes, os, sys, threading


def burn():
    x = 0
    while True:
        x += 1


threading.Thread(target=burn).start()
with open(sys.argv[1], "w") as f:
    f.write("%d\n" % os.getpid())
if sys.argv[2] == "exit":
    # ctypes.CDLL releases the GIL around the call, so the second thread goes on.
    ctypes.CDLL(None).pthread_exit(None)
threading.Event().wait()
