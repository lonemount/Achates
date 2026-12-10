// achates-fixture

.class spec/Irreducible 50       ; frames are computed: a loop with two entries, A and B
.method public static f (I)I
  iload_0
  ifgt B
A:
  iinc 0 1
  iload_0
  bipush 10
  if_icmplt B
  goto END
B:
  iinc 0 2
  iload_0
  bipush 10
  if_icmplt A
END:
  iload_0
  ireturn
.end
