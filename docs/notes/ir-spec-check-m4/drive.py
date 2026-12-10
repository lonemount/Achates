import sys
import os; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from examples import docs
from interp import *
vs=[0,1,-1,127,128,255,300,-129,65536,2**31-1,-2**31]
def objects():
    vm=VM(docs['m4-objects'])
    def ctor2(x,n):
        if False: pass
        o=vm.new('p.A'); vm.call('p.A#<init>(II)V',[o,x,n]); return o
    def ctor1(x):
        o=vm.new('p.A'); vm.call('p.A#<init>(I)V',[o,x]); return o
    for x,n in [(5,3),(5,0),(-7,2),(1,-1)]: attempt(vm,'new A(%d,%d)'%(x,n),lambda:ctor2(x,n))
    for v in [0,9,-2]: attempt(vm,'new A(%d)'%v,lambda:ctor1(v))
    for v in vs:
        def st():
            o=ctor2(1,1); vm.call('p.A#set(I)V',[o,v]); return o
        attempt(vm,'set(%d)'%v,st)
        attempt(vm,'use(%d)'%v,lambda:vm.call('p.A#use(I)I',[ctor2(3,1),v]))
        attempt(vm,'make(%d)'%v,lambda:vm.call('p.A#make(I)Lp/A;',[v]))
    attempt(vm,'get()',lambda:vm.call('p.A#get()I',[ctor2(42,1)]))
    attempt(vm,'first() of n=2',lambda:vm.call('p.A#first()I',[ctor2(1,2)]))
    attempt(vm,'first() of n=0',lambda:vm.call('p.A#first()I',[ctor2(1,0)]))
def dispatch():
    vm=VM(docs['m4-dispatch'])
    def sq(v):
        o=vm.new('p.A$Sq'); vm.call('p.A$Sq#<init>(I)V',[o,v]); return o
    for v in vs:
        attempt(vm,'viaIface(%d)'%v,lambda:vm.call('p.A#viaIface(I)I',[v]))
        attempt(vm,'viaClass(new Sq(%d))'%v,lambda:vm.call('p.A#viaClass(Lp/A$Sq;)I',[sq(v)]))
        attempt(vm,'cast(new Sq(%d))'%v,lambda:vm.call('p.A#cast(Lp/A$Sq;)I',[sq(v)]))
    attempt(vm,'viaClass(null)',lambda:vm.call('p.A#viaClass(Lp/A$Sq;)I',[None]))
    attempt(vm,'cast(null)',lambda:vm.call('p.A#cast(Lp/A$Sq;)I',[None]))
def throw():
    vm=VM(docs['m4-throw'])
    sig={'check':'p.A#check(I)I','app':'p.A#app(I)I','bare':'p.A#bare(I)V'}
    for v in vs:
        for n in ['check','app','bare']:
            attempt(vm,'%s(%d)'%(n,v),lambda:vm.call(sig[n],[v]))
def args():
    vm=VM(docs['m4-args'])
    def jrem(a,b): return int(abs(a)%abs(b))*(1 if a>=0 else -1)
    for v in vs:
        attempt(vm,'useFlag(%d)'%v,lambda:vm.call('p.A#useFlag(I)I',[v]))
        attempt(vm,'useByte(%d)'%v,lambda:vm.call('p.A#useByte(I)I',[v]))
        r=jrem(v,5)
        attempt(vm,'viaArrays(%d)'%r,lambda:vm.call('p.A#viaArrays(I)I',[r]))
        attempt(vm,'mk(%d)'%r,lambda:vm.call('p.A#mk(I)[I',[r]))
    for b in [0,1]: attempt(vm,'flag(%s)'%('true' if b else 'false'),lambda:vm.call('p.A#flag(Z)I',[b]))
    for b in [0,1,-1,127,-128]: attempt(vm,'small(%d)'%b,lambda:vm.call('p.A#small(B)I',[b]))
    def fl(n):
        x=Arr('[I',[0]*n); vm.call('p.A#fill([II)V',[x,7]); return x
    attempt(vm,'fill',lambda:fl(3)); attempt(vm,'fill0',lambda:fl(0))
globals()[sys.argv[1]]()
