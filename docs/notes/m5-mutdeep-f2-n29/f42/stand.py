#!/usr/bin/env python3
"""The twenty-ninth note's F42 stand-in (architect, 2026-10-16), after the reviewer's tools/taskliteral_stand.py: a working directory
deeper than PATH_MAX (so its link is a literal, Y1), a subdirectory of mode 000 in it, and one refused open beneath that literal,
reached the way MODE names; MODE's prefix T- makes the open from a second thread (not the group leader).
  python3 stand.py SCRATCH MODE"""
import os, sys, threading
scratch, mode = sys.argv[1], sys.argv[2]
os.chdir(scratch)
for i in range(22):
    os.mkdir('d' * 200); os.chdir('d' * 200)
os.mkdir('denied'); os.chmod('denied', 0)
d = os.open('.', os.O_RDONLY | os.O_DIRECTORY)
pid, leader = os.getpid(), threading.get_native_id()
result = {}

def attempt(way):
    tid = threading.get_native_id()
    other = leader if tid != leader else tid
    paths = {
        'self-cwd': '/proc/self/cwd/denied/x', 'self-fd': '/proc/self/fd/%d/denied/x' % d,
        'thread-self-cwd': '/proc/thread-self/cwd/denied/x', 'thread-self-fd': '/proc/thread-self/fd/%d/denied/x' % d,
        'pid-cwd': '/proc/%d/cwd/denied/x' % pid, 'tid-cwd': '/proc/%d/cwd/denied/x' % tid,
        'task-cwd': '/proc/%d/task/%d/cwd/denied/x' % (pid, tid), 'task-fd': '/proc/%d/task/%d/fd/%d/denied/x' % (pid, tid, d),
        'leader-task-cwd': '/proc/%d/task/%d/cwd/denied/x' % (pid, other),
        'tid-task-cwd': '/proc/%d/task/%d/cwd/denied/x' % (tid, tid),
        'exe-beneath': '/proc/thread-self/exe/x', 'map-beneath': None,
    }
    try:
        if way == 'relative':
            fd = os.open('denied/x', os.O_RDONLY); p = 'denied/x'
        elif way == 'dirfd':
            fd = os.open('denied/x', os.O_RDONLY, dir_fd=d); p = '<dirfd>/denied/x'
        else:
            p = paths[way]; fd = os.open(p, os.O_RDONLY)
        os.close(fd); result['line'] = 'opened %s' % p
    except OSError as e:
        result['line'] = 'refused %s %d' % (way, e.errno)

if mode in ('nodump-relative', 'nodump-thread-self-cwd'):
    # X3 kept: a tracee that is not dumpable refuses the tracer its own /proc entries up to and including the literal's link: a stop
    import ctypes
    ctypes.CDLL(None, use_errno=True).prctl(4, 0, 0, 0, 0)   # PR_SET_DUMPABLE, 0
    mode = mode[len('nodump-'):]
if mode.startswith('T-'):
    t = threading.Thread(target=attempt, args=(mode[2:],)); t.start(); t.join()
else:
    attempt(mode)
print(result['line'], flush=True)
os.chmod('denied', 0o700); os.rmdir('denied'); os.close(d)
for i in range(22):
    os.chdir('..'); os.rmdir('d' * 200)
