import json,sys
import os; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from irlib import canon,compact
from mini import check_doc
def L(n): return {"k":"local","name":n}
def ld(n): return {"k":"load","place":L(n)}
def c(v,t="I"): return {"k":"const","type":t,"value":str(v)}
def fld(base,cls,name): return {"k":"field","base":L(base),"class":cls,"name":name}
def ldf(base,cls,name): return {"k":"load","place":fld(base,cls,name)}
def ldel(arr,idx): return {"k":"load","place":{"k":"elem","array":L(arr),"index":idx}}
def un(op,a): return {"k":"unop","op":op,"arg":a}
def bi(op,a,b): return {"k":"binop","op":op,"left":a,"right":b}
def cv(op,a): return {"k":"conv","op":op,"arg":a}
def cmp(op,a,b): return {"k":"cmp","op":op,"left":a,"right":b}
def withline(d,line):
    if line is not None: d["line"]=line
    return d
def asg(x,v,line=None): return withline({"k":"assign","local":x,"value":v},line)
def sto(place,v,line=None): return withline({"k":"store","place":place,"value":v},line)
def nn(x,line=None): return withline({"k":"check.nonnull","place":L(x)},line)
def ci(arr,idx,line=None): return withline({"k":"check.index","array":L(arr),"index":idx},line)
def cns(n,line=None): return withline({"k":"check.newsize","length":n},line)
def cdiv(n,line=None): return withline({"k":"check.divisor","divisor":n},line)
def ret(v=None,line=None):
    d={"k":"return"}
    if v is not None: d["value"]=v
    return withline(d,line)
def thr(cls,line=None): return withline({"k":"throw","class":cls},line)
def callv(target,args,disp=None):
    d={"k":"call","target":target,"args":args}
    if disp: d["dispatch"]=disp
    return d
def calls(target,args,disp=None,line=None):
    return withline(callv(target,args,disp),line)
def iff(cond,then,els,line=None): return withline({"k":"if","cond":cond,"then":then,"else":els},line)
def loop(i,body): return {"k":"loop","id":i,"body":body}
def brk(t): return {"k":"break","target":t}
def newobj(cls): return {"k":"new","class":cls}
def newarr(t,n): return {"k":"newarray","type":t,"length":n}
def alen(a): return {"k":"alen","array":L(a)}
def P(name,t): return {"name":name,"type":t,"nullable":False,"unsigned":False}
def R(t): return {"type":t,"nullable":False,"unsigned":False}
def LV(n,t): return {"name":n,"type":t}
def M(id,params,ret_t,locals_,body,comp="javac"):
    return {"id":id,"compiler":comp,"params":params,"ret":R(ret_t),"locals":locals_,"body":body}
def RF(id,reasons,comp="javac"):
    return {"id":id,"compiler":comp,"refused":reasons}
def rs(code,detail=None,at=None,line=None):
    d={"code":code}
    if detail is not None: d["detail"]=detail
    if at is not None: d["at"]=at
    if line is not None: d["line"]=line
    return d
def CL(name,kind,sup,fields): return {"name":name,"kind":kind,"super":sup,"fields":[{"name":n,"type":t,"final":f,"nullable":False,"unsigned":False} for n,t,f in fields]}
def DOC(methods,classes=None):
    d={"schema":"achates-ir/0.1","methods":methods}
    if classes: d["classes"]=classes
    return d

docs={}
# ---------------------------------------------------------------- m4-objects
A="Lp/A;"
objects=DOC([
 M("p.A#<init>(I)V",[P("this",A),P("x","I")],"V",[],[
   calls("p.A#<init>(II)V",[ld("this"),ld("x"),c(4)],"exact",15),
   ret(None,16)]),
 M("p.A#<init>(II)V",[P("this",A),P("x","I"),P("n","I")],"V",[LV("t1","[I")],[
   nn("this",10),
   sto(fld("this","p.A","x"),ld("x"),10),
   cns(ld("n"),11),
   asg("t1",newarr("[I",ld("n")),11),
   nn("this",11),
   sto(fld("this","p.A","w"),ld("t1"),11),
   ret(None,12)]),
 M("p.A#first()I",[P("this",A)],"I",[LV("t1","[I"),LV("t2","I")],[
   nn("this",26),
   asg("t1",ldf("this","p.A","w"),26),
   nn("t1",26),
   ci("t1",c(0),26),
   asg("t2",ldel("t1",c(0)),26),
   ret(ld("t2"),26)]),
 M("p.A#get()I",[P("this",A)],"I",[LV("t1","I")],[
   nn("this",18),
   asg("t1",ldf("this","p.A","x"),18),
   ret(ld("t1"),18)]),
 M("p.A#make(I)Lp/A;",[P("k","I")],A,[LV("t1",A),LV("s0",A),LV("s1",A),LV("s2","I")],[
   asg("t1",newobj("p.A"),32),
   asg("s0",ld("t1"),32),
   asg("s1",ld("t1"),32),
   iff(cmp("icmple",ld("k"),c(0)),[asg("s2",un("ineg",ld("k")),32)],[asg("s2",ld("k"),32)],32),
   calls("p.A#<init>(II)V",[ld("s1"),ld("s2"),c(2)],"exact",32),
   ret(ld("s0"),32)]),
 M("p.A#set(I)V",[P("this",A),P("v","I")],"V",[LV("s0",A),LV("s1","I")],[
   nn("this",21),
   sto(fld("this","p.A","x"),ld("v"),21),
   nn("this",22),
   sto(fld("this","p.A","b"),cv("i2b",ld("v")),22),
   asg("s0",ld("this"),23),
   iff(cmp("icmple",ld("v"),c(0)),[asg("s1",c(0),23)],[asg("s1",c(1),23)],23),
   nn("s0",23),
   sto(fld("s0","p.A","f"),ld("s1"),23),
   ret(None,24)]),
 M("p.A#twice(I)I",[P("this",A),P("v","I")],"I",[],[
   ret(bi("iadd",ld("v"),ld("v")),28)]),
 M("p.A#use(I)I",[P("this",A),P("v","I")],"I",[LV("t1","I"),LV("t2","I")],[
   nn("this",30),
   asg("t1",callv("p.A#twice(I)I",[ld("this"),ld("v")],"exact"),30),
   nn("this",30),
   asg("t2",callv("p.A#get()I",[ld("this")],"exact"),30),
   ret(bi("iadd",ld("t1"),ld("t2")),30)]),
],[CL("p.A","final","java.lang.Object",[("x","I",False),("w","[I",False),("f","Z",False),("b","B",False)])])
docs['m4-objects']=objects

# ---------------------------------------------------------------- m4-dispatch
SQ="Lp/A$Sq;"
dispatch=DOC([
 M("p.A#cast(Lp/A$Sq;)I",[P("q",SQ)],"I",[LV("t1","I")],[
   nn("q",19),
   asg("t1",ldf("q","p.A$Sq","s"),19),
   ret(ld("t1"),19)]),
 M("p.A#viaClass(Lp/A$Sq;)I",[P("q",SQ)],"I",[LV("t1","I")],[
   nn("q",17),
   asg("t1",callv("p.A$Sq#area()I",[ld("q")],"exact"),17),
   ret(ld("t1"),17)]),
 M("p.A#viaIface(I)I",[P("n","I")],"I",[LV("t1",SQ),LV("sh",SQ),LV("t2","I")],[
   asg("t1",newobj("p.A$Sq"),13),
   calls("p.A$Sq#<init>(I)V",[ld("t1"),ld("n")],"exact",13),
   asg("sh",ld("t1"),13),
   nn("sh",14),
   asg("t2",callv("p.A$Sq#area()I",[ld("sh")],"cha"),14),
   ret(ld("t2"),14)]),
 M("p.A$Sq#<init>(I)V",[P("this",SQ),P("s","I")],"V",[],[
   nn("this",8),
   sto(fld("this","p.A$Sq","s"),ld("s"),8),
   ret(None,8)]),
 M("p.A$Sq#area()I",[P("this",SQ)],"I",[LV("t1","I"),LV("t2","I")],[
   nn("this",9),
   asg("t1",ldf("this","p.A$Sq","s"),9),
   nn("this",9),
   asg("t2",ldf("this","p.A$Sq","s"),9),
   ret(bi("imul",ld("t1"),ld("t2")),9)]),
],[CL("p.A$Sq","final","java.lang.Object",[("s","I",True)])])
docs['m4-dispatch']=dispatch

# ---------------------------------------------------------------- m4-throw
EX="p.A$MyExn"
thr_doc=DOC([
 M("p.A#app(I)I",[P("a","I")],"I",[],[
   iff(cmp("icmpeq",ld("a"),c(0)),[thr(EX,17)],[],16),
   cdiv(ld("a"),19),
   ret(bi("idiv",c(10),ld("a")),19)]),
 M("p.A#bare(I)V",[P("a","I")],"V",[],[
   iff(cmp("icmple",ld("a"),c(5)),[ret(None,26)],[],23),
   thr("java.lang.IllegalStateException",24)]),
 M("p.A#check(I)I",[P("a","I")],"I",[],[
   iff(cmp("icmpge",ld("a"),c(0)),[ret(ld("a"),12)],[],9),
   thr("java.lang.IllegalArgumentException",10)]),
],[CL(EX,"class","java.lang.RuntimeException",[])])
docs['m4-throw']=thr_doc

# ---------------------------------------------------------------- m4-args
fill_body=[
 asg("i",c(0),9),
 loop(0,[
   nn("a",9),
   iff(cmp("icmpge",ld("i"),alen("a")),[brk(0)],[],9),
   nn("a",10),
   ci("a",ld("i"),10),
   sto({"k":"elem","array":L("a"),"index":ld("i")},ld("v"),10),
   asg("i",bi("iadd",ld("i"),c(1)),9)]),
 ret(None,12)]
args=DOC([
 M("p.A#fill([II)V",[P("a","[I"),P("v","I")],"V",[LV("i","I")],fill_body),
 M("p.A#flag(Z)I",[P("f","Z")],"I",[LV("f_1","I"),LV("s0","I")],[
   asg("f_1",cv("ofBool",ld("f"))),
   iff(cmp("icmpeq",ld("f_1"),c(0)),[asg("s0",c(0),4)],[asg("s0",c(1),4)],4),
   ret(ld("s0"),4)]),
 M("p.A#mk(I)[I",[P("n","I")],"[I",[LV("t1","[I")],[
   cns(ld("n"),14),
   asg("t1",newarr("[I",ld("n")),14),
   ret(ld("t1"),14)]),
 M("p.A#small(B)I",[P("b","B")],"I",[LV("b_1","I")],[
   asg("b_1",cv("ofByte",ld("b"))),
   ret(bi("iadd",ld("b_1"),c(1)),6)]),
 M("p.A#useByte(I)I",[P("a","I")],"I",[LV("t1","I")],[
   asg("t1",callv("p.A#small(B)I",[cv("i2b",ld("a"))]),18),
   ret(ld("t1"),18)]),
 M("p.A#useFlag(I)I",[P("a","I")],"I",[LV("s0","I"),LV("t1","I")],[
   iff(cmp("icmple",ld("a"),c(0)),[asg("s0",c(0),16)],[asg("s0",c(1),16)],16),
   asg("t1",callv("p.A#flag(Z)I",[ld("s0")]),16),
   ret(ld("t1"),16)]),
 M("p.A#viaArrays(I)I",[P("n","I")],"I",[LV("t1","[I"),LV("a","[I"),LV("t2","I")],[
   asg("t1",callv("p.A#mk(I)[I",[ld("n")]),21),
   asg("a",ld("t1"),21),
   calls("p.A#fill([II)V",[ld("a"),c(3)],None,22),
   nn("a",23),
   ci("a",c(0),23),
   asg("t2",ldel("a",c(0)),23),
   ret(ld("t2"),23)]),
])
docs['m4-args']=args

# ---------------------------------------------------------------- m4-refused
refused=DOC([
 RF("p.A#boom()V",[rs("UNSUPPORTED_INSN","new",0,41),rs("UNKNOWN_EXTERNAL","java.lang.AssertionError#<init>()V",4,41)]),
 RF("p.A#bump()I",[rs("UNSUPPORTED_INSN","getstatic",0,25),rs("MUTABLE_STATIC",None,5,25),rs("UNSUPPORTED_INSN","getstatic",8,26)]),
 RF("p.A#eq(Lp/A$P;Lp/A$P;)Z",[rs("INVOKEDYNAMIC",None,2,37)]),
 RF("p.A#hash(Lp/A$Box;)I",[rs("IDENTITY",None,1,22)]),
 RF("p.A#put(II)V",[rs("UNSUPPORTED_INSN","getstatic",0,29),rs("STATIC_ARRAY_WRITE",None,5,29)]),
 RF("p.A#same(Lp/A$Box;Lp/A$Box;)Z",[rs("IDENTITY",None,2,20)]),
 RF("p.A#speak(Lp/A$Animal;)I",[rs("UNRESOLVED_DISPATCH",None,1,39)]),
 RF("p.A#sync(Lp/A$Box;)I",[rs("MONITOR",None,3,32),rs("MONITOR",None,9,33),rs("EXCEPTION_HANDLER",None,11,34),rs("MONITOR",None,13,34)]),
])
docs['m4-refused']=refused

if __name__=='__main__':
    from irlib import spec_examples
    spec=spec_examples()
    for n,d in docs.items():
        errs=check_doc(d)
        print(n,'scratch checker:',errs or 'ok','; text of the spec equals the generator:',spec.get(n)==canon(d))
