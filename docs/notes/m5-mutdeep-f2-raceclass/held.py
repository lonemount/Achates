#!/usr/bin/env python3
"""M5-mutdeep-f2, the eighteenth note's stand-in (architect, 2026-10-15): one open whose returned descriptor a second
thread acts on, at an order the case forces.

  held.py MODE FIFO OTHER
  MODE gone: close the descriptor; file: dup2 OTHER (a regular file) onto its number; pipe: dup2 a pipe's read end.
The stand-in learns the number k its open will get (the lowest free one), starts its second thread, prints
"ready <pid> <tid> <k>" and waits for one line on standard input. Then its main thread opens FIFO O_WRONLY|O_CREAT,
which blocks in the call's body until a reader comes. The second thread watches /proc/self/fd/<k> with readlink and
acts once the link names FIFO, then prints "acted <k>". None of readlink, close, dup2, write or read is a traced call,
so the second thread needs no stop from the tracer; the thread was started before the line, so its clone stop is
handled before the case holds the tracer.
"""
import os, sys, threading

mode, fifo, other_path = sys.argv[1], sys.argv[2], sys.argv[3]
other = None
if mode == 'file':
    other = os.open(other_path, os.O_RDONLY)
elif mode == 'pipe':
    other, _write = os.pipe()
elif mode != 'gone':
    raise SystemExit('unknown mode ' + mode)
k = os.open('/dev/null', os.O_RDONLY)
os.close(k)
link = '/proc/self/fd/%d' % k
target = os.path.realpath(fifo)

def act():
    while True:
        try:
            if os.readlink(link) == target:
                break
        except OSError:
            pass
    if mode == 'gone':
        os.close(k)
    else:
        os.dup2(other, k)
    os.write(1, b'acted %d\n' % k)

thread = threading.Thread(target=act, daemon=True)
thread.start()
os.write(1, b'ready %d %d %d\n' % (os.getpid(), threading.get_native_id(), k))
if os.read(0, 1) != b'\n':
    raise SystemExit('missing go line')
fd = os.open(fifo, os.O_WRONLY | os.O_CREAT, 0o600)
thread.join()
if fd != k:
    raise SystemExit('open got %d, expected %d' % (fd, k))
if mode != 'gone':
    os.close(k)
os.write(1, b'done %d\n' % fd)
