// achates-fixture
// (a test listing of the assembler's own tests, not a fixture: the marker is only skipped)

.class final t/Stack 52          ; public, ACC_SUPER, class-file version 52
.field public static counter I
.method public static swapSub (II)I
  iload_0
  iload_1
  swap
  isub
  ireturn
.end
.method public static dup2x1 (IJ)J        ; ..., int, long  ->  ..., long, int, long
  iload_0
  lload_1
  dup2_x1
  lstore_3
  pop
  lload_3
  ladd
  lreturn
.end
.method public static dup2x2 (JJ)J        ; ..., a, b  ->  ..., b, a, b
  lload_0
  lload_2
  dup2_x2
  lsub
  lsub
  lreturn
.end
.method public static pop2 (J)I
  lload_0
  pop2
  iconst_1
  iconst_2
  pop2
  bipush 7
  ireturn
.end
.method public static str ()I
  ldc "a\tb\"c\\dA ; not a comment"   ; a real comment
  invokevirtual java/lang/String length ()I
  ireturn
.end
.method public static big ()J
  ldc 5000000000L
  lreturn
.end
.method public static fl ()F
  ldc -1.5F
  freturn
.end
.method public static nan ()D
  ldc NaND
  dreturn
.end
.method public static inf ()F
  ldc -InfF
  freturn
.end
.method public static wideInt ()I
  ldc 123456789
  ireturn
.end
.method public static cls ()Ljava/lang/String;
  ldc class java/lang/String
  invokevirtual java/lang/Class getName ()Ljava/lang/String;
  areturn
.end
.method public static ts (I)I
  iload_0
  tableswitch 1: A B C default: D
A:
  bipush 10
  ireturn
B:
  bipush 20
  ireturn
C:
  bipush 30
  ireturn
D:
  iconst_m1
  ireturn
.end
.method public static ls (I)I
  iload_0
  lookupswitch -5:A 1000:B default:D
A:
  bipush 10
  ireturn
B:
  bipush 20
  ireturn
D:
  iconst_m1
  ireturn
.end
.method public static div (II)I
T0:
  iload_0
  iload_1
  idiv
T1:
  ireturn
H:
  pop
  iconst_m1
  ireturn
  .catch java/lang/ArithmeticException T0 T1 H
.end
.method public static bump ()I
  getstatic t/Stack counter I
  iconst_1
  iadd
  dup
  putstatic t/Stack counter I
  ireturn
.end
.method public static concat (I)Ljava/lang/String;
  iload_0
  invokedynamic makeConcatWithConstants (I)Ljava/lang/String; java/lang/invoke/StringConcatFactory makeConcatWithConstants (Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/invoke/CallSite; "n=\u0001"
  areturn
.end
.method public static dims ()I
  iconst_2
  iconst_3
  multianewarray [[I 2
  iconst_1
  aaload
  arraylength
  ireturn
.end
.method public static arrays (I)I
  iload_0
  newarray byte
  arraylength
  iload_0
  anewarray java/lang/String
  arraylength
  iadd
  ireturn
.end
.method public static loop (I)I
  iconst_0
  istore_1
L:
  iload_1
  iload_0
  if_icmpge E
  iinc 1 3
  goto L
E:
  iload_1
  ireturn
.end
.method public static wide (I)I
  iload_0
  istore 300
  iinc 300 1000
  iload 300
  ireturn
.end
