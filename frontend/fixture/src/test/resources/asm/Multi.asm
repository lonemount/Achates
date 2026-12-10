// achates-fixture

.class interface t/Shape 52
.method public abstract area ()I
.end

.class abstract t/Base 52
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.method public id ()I
  bipush 10
  ireturn
.end

.class t/Sq 52
.super t/Base
.implements t/Shape
.field private side I
.method public <init> (I)V
  aload_0
  invokespecial t/Base <init> ()V
  aload_0
  iload_1
  putfield t/Sq side I
  return
.end
.method public area ()I
  aload_0
  getfield t/Sq side I
  dup
  imul
  ireturn
.end

.class t/Tri 52
.super t/Base
.method public <init> ()V
  aload_0
  invokespecial t/Base <init> ()V
  return
.end

.class t/Multi 52
.method public static run (I)I
  new t/Sq
  dup
  iload_0
  invokespecial t/Sq <init> (I)V
  invokeinterface t/Shape area ()I
  ireturn
.end
.method public static pick (I)I          ; the join of Sq and Tri is Base, a class of this listing
  iload_0
  ifeq Lb
  new t/Sq
  dup
  iconst_3
  invokespecial t/Sq <init> (I)V
  goto Lj
Lb:
  new t/Tri
  dup
  invokespecial t/Tri <init> ()V
Lj:
  invokevirtual t/Base id ()I
  ireturn
.end
.method public static thrown ()I
S:
  new java/lang/IllegalStateException
  dup
  invokespecial java/lang/IllegalStateException <init> ()V
  athrow
E:
H:
  instanceof java/lang/RuntimeException
  ireturn
  .catch java/lang/IllegalStateException S E H
.end
