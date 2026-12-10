// achates-fixture

.class spec/JsrRet 49            ; Java 5: jsr and ret are allowed, there are no stack map frames
.method public static f (I)I
  iload_0
  jsr L1
  ireturn
L1:
  astore_1
  iinc 0 1
  ret 1
.end
