#!/usr/bin/env python3
"""M5-mutdeep-f2, the fifteenth note's plant (architect, 2026-10-14): a second thread acts on the descriptor that
the first thread's open has just returned, before the tracer reads it at the call's end.

  plant.py MODE MARKER COUNT
  MODE gone: close it; file: dup2 another regular file (/etc/hostname) onto its number; pipe: dup2 a pipe's read end
  onto its number. The second thread watches /proc/self/fd/<k> with readlink, which the tracer does not trace, and
  acts once that link names MARKER. The first thread opens MARKER COUNT times, each open the lowest free number k.
"""
import os, sys, threading

mode, marker, count = sys.argv[1], os.path.realpath(sys.argv[2]), int(sys.argv[3])
other = None
if mode == 'file':
    other = os.open('/etc/hostname', os.O_RDONLY)
elif mode == 'pipe':
    other, _write = os.pipe()
elif mode != 'gone':
    raise SystemExit('unknown mode ' + mode)
k = os.open('/dev/null', os.O_RDONLY)
os.close(k)
link = '/proc/self/fd/%d' % k
armed, acted = threading.Event(), threading.Event()
finished = False

def act():
    while True:
        armed.wait()
        armed.clear()
        if finished:
            return
        while True:
            try:
                if os.readlink(link) == marker:
                    break
            except OSError:
                pass
        if mode == 'gone':
            os.close(k)
        else:
            os.dup2(other, k)
        acted.set()

thread = threading.Thread(target=act)
thread.start()
before = 0
for i in range(count):
    acted.clear()
    armed.set()
    fd = os.open(marker, os.O_RDONLY)
    if fd != k:
        raise SystemExit('open %d got descriptor %d, expected %d' % (i, fd, k))
    if acted.is_set():
        before += 1
    acted.wait()
    if mode != 'gone':
        os.close(k)
finished = True
armed.set()
thread.join()
print('plant %s: %d opens of descriptor %d; the second thread acted before the open returned in %d' % (mode, count, k, before))
