; Round 4 of M5-T2c (run.sh section 12): assembled over javac's RBase.class of RL.java, so that RSub's superclass is final. RSub stays an
; object class by ir-spec 2.6 (its names can be written, and its superclass chain is read), and HotSpot cannot load it
; (IncompatibleClassChangeError): "a class that cannot be loaded or linked" of L31 and L32. Not a fixture.
.class final review/rows/RBase 52
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
