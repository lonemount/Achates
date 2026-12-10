#!/usr/bin/env python3
"""Reviewer step 2 (M5-mutdeep-f2, step2.sh section j1): a tracer above that is not an owner, as a debugger is: it attaches to its one
child by PTRACE_TRACEME, sets no option (follows no fork, clone or exec event), never writes a record, and resumes every stop with its
signal. The child runs the command given. Prints the child's exit; exits with it.
  python3 nonack2.py COMMAND...
"""
import ctypes, os, signal, sys
libc = ctypes.CDLL(None, use_errno=True)
libc.ptrace.restype = ctypes.c_long
PTRACE_TRACEME, PTRACE_CONT = 0, 7
pid = os.fork()
if pid == 0:
    if libc.ptrace(PTRACE_TRACEME, 0, None, None) != 0:
        os._exit(120)
    os.kill(os.getpid(), signal.SIGSTOP)
    os.execv(sys.argv[1], sys.argv[1:])
while True:
    _, status = os.waitpid(pid, 0)
    if os.WIFEXITED(status):
        print("nonack2: child exit", os.WEXITSTATUS(status)); sys.exit(os.WEXITSTATUS(status))
    if os.WIFSIGNALED(status):
        print("nonack2: child signal", os.WTERMSIG(status)); sys.exit(128 + os.WTERMSIG(status))
    sig = os.WSTOPSIG(status)
    libc.ptrace(PTRACE_CONT, pid, None, ctypes.c_void_p(0 if sig in (signal.SIGTRAP, signal.SIGSTOP) else sig))
