; Probes of review M5-T1a step 0, round 3 (docs/reviews/M5-T1a.md, "Step 0, round 3"): D2's "D declares no superinterface" and
; D4's "a loader that holds D alone" (decision "M5-T1a, the second redesign"): what loading D, linking it, running its initializer
; and reading F still ask of a loader. Each class's <clinit> is in the form (T:[I = {k}) and f() reads T[0]; tools/Probe5.java
; prints the names the loader was asked for, the value D alone, and the value over the listing's classes when it differs. Not a
; judged fixture (no marker).
;   LinkJdk     g(ArrayList) returns it as an AbstractList: the split verifier loads both from the JDK. D alone: extracted {1};
;               the loader is asked for java.lang.Object (D's superclass), then the two JDK classes. A pass.
;   LinkPath    g(LpDerived) returns it as an LpBase, both in this listing: the verifier asks for LpBase, the loader has nothing,
;               and D's initialization throws NoClassDefFoundError: refused at D4. Over the listing's classes it is extracted
;               ({2}). Coverage only: the architect's 7 "another class of the program" of 36 (docs/notes/m5-t1a-redesign2.md, 3).
;   ThrowPath   t(LpExn) throws its argument; LpExn extends RuntimeException: the verifier asks for LpExn to check that it is a
;               Throwable. Refused at D4, extracted ({3}) over the listing: the architect's 21 "exception class of the program".
;   IfaceJdk    implements java/io/Serializable (no <clinit>, no default method): OUTSIDE at D2, which the first redesign took.
;               D alone extracts {4} (the JDK gives Serializable). Coverage only.
;   OldMerge    version 49 (no StackMapTable: the inference verifier). h(Z, MgP, MgQ) returns MgP or MgQ through a join, and the old
;               verifier merges the two class types by loading both: refused at D4 D alone ({5} over the listing).
;   NewMerge    the same method at version 52, with the frame that the assembler computes (java/lang/Object at the join): the split
;               verifier checks MgP and MgQ against Object without loading them, so D alone extracts {6}. The same code links alone
;               or not by the class-file version: the verifier's questions, not D's initializer, decide. A pass (pins it for
;               M5-T1d's module tests).
;   OldMergeJdk version 49, the join of an ArrayList and a LinkedList: the old verifier loads both from the JDK, and D alone
;               extracts {7}. A pass.
.class review/LinkJdk 65
.field public static final T [I
.method static <clinit> ()V
  iconst_1
  newarray int
  dup
  iconst_0
  iconst_1
  iastore
  putstatic review/LinkJdk T [I
  return
.end
.method static g (Ljava/util/ArrayList;)Ljava/util/AbstractList;
  aload 0
  areturn
.end
.method public static f ()I
  getstatic review/LinkJdk T [I
  iconst_0
  iaload
  ireturn
.end

.class review/LpBase 65

.class review/LpDerived 65
.super review/LpBase

.class review/LpExn 65
.super java/lang/RuntimeException

.class review/LinkPath 65
.field public static final T [I
.method static <clinit> ()V
  iconst_1
  newarray int
  dup
  iconst_0
  iconst_2
  iastore
  putstatic review/LinkPath T [I
  return
.end
.method static g (Lreview/LpDerived;)Lreview/LpBase;
  aload 0
  areturn
.end
.method public static f ()I
  getstatic review/LinkPath T [I
  iconst_0
  iaload
  ireturn
.end

.class review/ThrowPath 65
.field public static final T [I
.method static <clinit> ()V
  iconst_1
  newarray int
  dup
  iconst_0
  iconst_3
  iastore
  putstatic review/ThrowPath T [I
  return
.end
.method static t (Lreview/LpExn;)V
  aload 0
  athrow
.end
.method public static f ()I
  getstatic review/ThrowPath T [I
  iconst_0
  iaload
  ireturn
.end

.class review/IfaceJdk 65
.implements java/io/Serializable
.field public static final T [I
.method static <clinit> ()V
  iconst_1
  newarray int
  dup
  iconst_0
  iconst_4
  iastore
  putstatic review/IfaceJdk T [I
  return
.end
.method public static f ()I
  getstatic review/IfaceJdk T [I
  iconst_0
  iaload
  ireturn
.end

.class review/MgP 49

.class review/MgQ 49

.class review/OldMerge 49
.field public static final T [I
.method static <clinit> ()V
  iconst_1
  newarray int
  dup
  iconst_0
  iconst_5
  iastore
  putstatic review/OldMerge T [I
  return
.end
.method static h (ZLreview/MgP;Lreview/MgQ;)Ljava/lang/Object;
  iload 0
  ifeq Second
  aload 1
  goto Join
Second:
  aload 2
Join:
  areturn
.end
.method public static f ()I
  getstatic review/OldMerge T [I
  iconst_0
  iaload
  ireturn
.end

.class review/NewMerge 52
.field public static final T [I
.method static <clinit> ()V
  iconst_1
  newarray int
  dup
  iconst_0
  bipush 6
  iastore
  putstatic review/NewMerge T [I
  return
.end
.method static h (ZLreview/MgP;Lreview/MgQ;)Ljava/lang/Object;
  iload 0
  ifeq Second
  aload 1
  goto Join
Second:
  aload 2
Join:
  areturn
.end
.method public static f ()I
  getstatic review/NewMerge T [I
  iconst_0
  iaload
  ireturn
.end

.class review/OldMergeJdk 49
.field public static final T [I
.method static <clinit> ()V
  iconst_1
  newarray int
  dup
  iconst_0
  bipush 7
  iastore
  putstatic review/OldMergeJdk T [I
  return
.end
.method static h (ZLjava/util/ArrayList;Ljava/util/LinkedList;)Ljava/lang/Object;
  iload 0
  ifeq Second
  aload 1
  goto Join
Second:
  aload 2
Join:
  areturn
.end
.method public static f ()I
  getstatic review/OldMergeJdk T [I
  iconst_0
  iaload
  ireturn
.end
