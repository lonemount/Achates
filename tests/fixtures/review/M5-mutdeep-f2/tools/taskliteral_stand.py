#!/usr/bin/env python3
# Reviewer step 2 (M5-mutdeep-f2, step2.sh section literal), F42, from the reviewer's helper x-u-y.
"""Stand-in: a working directory deeper than PATH_MAX (a literal, Y1), a subdirectory of mode 000 in it, then refused opens
beneath that literal reached four ways. Prints each call's result. usage: python3 taskliteral_stand.py SCRATCH MODE"""
import os, sys
scratch, mode = sys.argv[1], sys.argv[2]
os.chdir(scratch)
for i in range(22):
    os.mkdir('d' * 200); os.chdir('d' * 200)
os.mkdir('denied'); os.chmod('denied', 0)
d = os.open('.', os.O_RDONLY | os.O_DIRECTORY)
tid = __import__('threading').get_native_id()
paths = {'self-cwd': '/proc/self/cwd/denied/x', 'thread-self-cwd': '/proc/thread-self/cwd/denied/x',
         'self-fd': '/proc/self/fd/%d/denied/x' % d, 'thread-self-fd': '/proc/thread-self/fd/%d/denied/x' % d,
         'task-cwd': '/proc/%d/task/%d/cwd/denied/x' % (os.getpid(), tid)}
p = paths[mode]
try:
    os.open(p, os.O_RDONLY); print('opened', p)
except OSError as e:
    print('refused', p, e.errno, flush=True)
os.chmod('denied', 0o700); os.rmdir('denied'); os.close(d)
for i in range(22):
    os.chdir('..'); os.rmdir('d' * 200)
