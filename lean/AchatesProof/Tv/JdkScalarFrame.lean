import AchatesProof.Tv.JdkScalar

/-! IR-spec 7.2's scalar library rows preserve the entire state. These small
argument matches are proved separately, without asking Lean to generate an
equation theorem for the full runJdk matcher. -/
namespace Sem.Tv
open Ir

def JdkScalarFrame (target : String) : Prop :=
  ∀ (s : St) (args : List Val) (post : St) (v : Option Val),
    runJdk s target args = .ok (.fine (post,v)) → post = s

theorem jdkScalarPack_state {A : Type} (encode : A → Option Val)
    (s post : St) (op : JResult A) (v : Option Val)
    (h : jdkScalarPack encode s op = .ok (.fine (post,v))) : post = s := by
  cases op <;> cases h <;> rfl

theorem jdk_scalar_row_0 (s : St) (args : List Val) :
    runJdk s "java.lang.Math#abs(I)I" args =
      match args with
      | [.int a0] => jdkScalarPack (fun v => some (.int v)) s (Jdk.Math.abs_i a0)
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a rest =>
    cases rest with
    | nil => cases a <;> rfl
    | cons b rest => cases a <;> rfl

theorem jdk_scalar_frame_0 : JdkScalarFrame "java.lang.Math#abs(I)I" := by
  intro s args post v h
  rw [jdk_scalar_row_0] at h
  split at h
  · exact jdkScalarPack_state _ s post _ v h
  · cases h

theorem jdk_scalar_row_1 (s : St) (args : List Val) :
    runJdk s "java.lang.Math#min(II)I" args =
      match args with
      | [.int a0, .int a1] => jdkScalarPack (fun v => some (.int v)) s (Jdk.Math.min_i a0 a1)
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a rest =>
    cases a <;> first
      | rfl
      | cases rest with
        | nil => rfl
        | cons b rest =>
          first
          | rfl
          | cases b <;> first
            | rfl
            | cases rest <;> rfl

theorem jdk_scalar_frame_1 : JdkScalarFrame "java.lang.Math#min(II)I" := by
  intro s args post v h
  rw [jdk_scalar_row_1] at h
  split at h
  · exact jdkScalarPack_state _ s post _ v h
  · cases h

theorem jdk_scalar_row_2 (s : St) (args : List Val) :
    runJdk s "java.lang.Math#max(II)I" args =
      match args with
      | [.int a0, .int a1] => jdkScalarPack (fun v => some (.int v)) s (Jdk.Math.max_i a0 a1)
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a rest =>
    cases a <;> first
      | rfl
      | cases rest with
        | nil => rfl
        | cons b rest =>
          first
          | rfl
          | cases b <;> first
            | rfl
            | cases rest <;> rfl

theorem jdk_scalar_frame_2 : JdkScalarFrame "java.lang.Math#max(II)I" := by
  intro s args post v h
  rw [jdk_scalar_row_2] at h
  split at h
  · exact jdkScalarPack_state _ s post _ v h
  · cases h

theorem jdk_scalar_row_3 (s : St) (args : List Val) :
    runJdk s "java.lang.Math#abs(J)J" args =
      match args with
      | [.long a0] => jdkScalarPack (fun v => some (.long v)) s (Jdk.Math.abs_j a0)
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a rest =>
    cases rest with
    | nil => cases a <;> rfl
    | cons b rest => cases a <;> rfl

theorem jdk_scalar_frame_3 : JdkScalarFrame "java.lang.Math#abs(J)J" := by
  intro s args post v h
  rw [jdk_scalar_row_3] at h
  split at h
  · exact jdkScalarPack_state _ s post _ v h
  · cases h

theorem jdk_scalar_row_4 (s : St) (args : List Val) :
    runJdk s "java.lang.Math#min(JJ)J" args =
      match args with
      | [.long a0, .long a1] => jdkScalarPack (fun v => some (.long v)) s (Jdk.Math.min_j a0 a1)
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a rest =>
    cases a <;> first
      | rfl
      | cases rest with
        | nil => rfl
        | cons b rest =>
          first
          | rfl
          | cases b <;> first
            | rfl
            | cases rest <;> rfl

theorem jdk_scalar_frame_4 : JdkScalarFrame "java.lang.Math#min(JJ)J" := by
  intro s args post v h
  rw [jdk_scalar_row_4] at h
  split at h
  · exact jdkScalarPack_state _ s post _ v h
  · cases h

theorem jdk_scalar_row_5 (s : St) (args : List Val) :
    runJdk s "java.lang.Math#max(JJ)J" args =
      match args with
      | [.long a0, .long a1] => jdkScalarPack (fun v => some (.long v)) s (Jdk.Math.max_j a0 a1)
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a rest =>
    cases a <;> first
      | rfl
      | cases rest with
        | nil => rfl
        | cons b rest =>
          first
          | rfl
          | cases b <;> first
            | rfl
            | cases rest <;> rfl

theorem jdk_scalar_frame_5 : JdkScalarFrame "java.lang.Math#max(JJ)J" := by
  intro s args post v h
  rw [jdk_scalar_row_5] at h
  split at h
  · exact jdkScalarPack_state _ s post _ v h
  · cases h

theorem jdk_scalar_row_6 (s : St) (args : List Val) :
    runJdk s "java.lang.Integer#numberOfLeadingZeros(I)I" args =
      match args with
      | [.int a0] => jdkScalarPack (fun v => some (.int v)) s (Jdk.Integer.numberOfLeadingZeros a0)
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a rest =>
    cases rest with
    | nil => cases a <;> rfl
    | cons b rest => cases a <;> rfl

theorem jdk_scalar_frame_6 : JdkScalarFrame "java.lang.Integer#numberOfLeadingZeros(I)I" := by
  intro s args post v h
  rw [jdk_scalar_row_6] at h
  split at h
  · exact jdkScalarPack_state _ s post _ v h
  · cases h

theorem jdk_scalar_row_7 (s : St) (args : List Val) :
    runJdk s "java.lang.Integer#numberOfTrailingZeros(I)I" args =
      match args with
      | [.int a0] => jdkScalarPack (fun v => some (.int v)) s (Jdk.Integer.numberOfTrailingZeros a0)
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a rest =>
    cases rest with
    | nil => cases a <;> rfl
    | cons b rest => cases a <;> rfl

theorem jdk_scalar_frame_7 : JdkScalarFrame "java.lang.Integer#numberOfTrailingZeros(I)I" := by
  intro s args post v h
  rw [jdk_scalar_row_7] at h
  split at h
  · exact jdkScalarPack_state _ s post _ v h
  · cases h

theorem jdk_scalar_row_8 (s : St) (args : List Val) :
    runJdk s "java.lang.Integer#bitCount(I)I" args =
      match args with
      | [.int a0] => jdkScalarPack (fun v => some (.int v)) s (Jdk.Integer.bitCount a0)
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a rest =>
    cases rest with
    | nil => cases a <;> rfl
    | cons b rest => cases a <;> rfl

theorem jdk_scalar_frame_8 : JdkScalarFrame "java.lang.Integer#bitCount(I)I" := by
  intro s args post v h
  rw [jdk_scalar_row_8] at h
  split at h
  · exact jdkScalarPack_state _ s post _ v h
  · cases h

theorem jdk_scalar_row_9 (s : St) (args : List Val) :
    runJdk s "java.lang.Integer#rotateLeft(II)I" args =
      match args with
      | [.int a0, .int a1] => jdkScalarPack (fun v => some (.int v)) s (Jdk.Integer.rotateLeft a0 a1)
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a rest =>
    cases a <;> first
      | rfl
      | cases rest with
        | nil => rfl
        | cons b rest =>
          first
          | rfl
          | cases b <;> first
            | rfl
            | cases rest <;> rfl

theorem jdk_scalar_frame_9 : JdkScalarFrame "java.lang.Integer#rotateLeft(II)I" := by
  intro s args post v h
  rw [jdk_scalar_row_9] at h
  split at h
  · exact jdkScalarPack_state _ s post _ v h
  · cases h

theorem jdk_scalar_row_10 (s : St) (args : List Val) :
    runJdk s "java.lang.Integer#rotateRight(II)I" args =
      match args with
      | [.int a0, .int a1] => jdkScalarPack (fun v => some (.int v)) s (Jdk.Integer.rotateRight a0 a1)
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a rest =>
    cases a <;> first
      | rfl
      | cases rest with
        | nil => rfl
        | cons b rest =>
          first
          | rfl
          | cases b <;> first
            | rfl
            | cases rest <;> rfl

theorem jdk_scalar_frame_10 : JdkScalarFrame "java.lang.Integer#rotateRight(II)I" := by
  intro s args post v h
  rw [jdk_scalar_row_10] at h
  split at h
  · exact jdkScalarPack_state _ s post _ v h
  · cases h

theorem jdk_scalar_row_11 (s : St) (args : List Val) :
    runJdk s "java.lang.Integer#divideUnsigned(II)I" args =
      match args with
      | [.int a0, .int a1] => jdkScalarPack (fun v => some (.int v)) s (Jdk.Integer.divideUnsigned a0 a1)
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a rest =>
    cases a <;> first
      | rfl
      | cases rest with
        | nil => rfl
        | cons b rest =>
          first
          | rfl
          | cases b <;> first
            | rfl
            | cases rest <;> rfl

theorem jdk_scalar_frame_11 : JdkScalarFrame "java.lang.Integer#divideUnsigned(II)I" := by
  intro s args post v h
  rw [jdk_scalar_row_11] at h
  split at h
  · exact jdkScalarPack_state _ s post _ v h
  · cases h

theorem jdk_scalar_row_12 (s : St) (args : List Val) :
    runJdk s "java.lang.Integer#remainderUnsigned(II)I" args =
      match args with
      | [.int a0, .int a1] => jdkScalarPack (fun v => some (.int v)) s (Jdk.Integer.remainderUnsigned a0 a1)
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a rest =>
    cases a <;> first
      | rfl
      | cases rest with
        | nil => rfl
        | cons b rest =>
          first
          | rfl
          | cases b <;> first
            | rfl
            | cases rest <;> rfl

theorem jdk_scalar_frame_12 : JdkScalarFrame "java.lang.Integer#remainderUnsigned(II)I" := by
  intro s args post v h
  rw [jdk_scalar_row_12] at h
  split at h
  · exact jdkScalarPack_state _ s post _ v h
  · cases h

theorem jdk_scalar_row_13 (s : St) (args : List Val) :
    runJdk s "java.lang.Integer#compareUnsigned(II)I" args =
      match args with
      | [.int a0, .int a1] => jdkScalarPack (fun v => some (.int v)) s (Jdk.Integer.compareUnsigned a0 a1)
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a rest =>
    cases a <;> first
      | rfl
      | cases rest with
        | nil => rfl
        | cons b rest =>
          first
          | rfl
          | cases b <;> first
            | rfl
            | cases rest <;> rfl

theorem jdk_scalar_frame_13 : JdkScalarFrame "java.lang.Integer#compareUnsigned(II)I" := by
  intro s args post v h
  rw [jdk_scalar_row_13] at h
  split at h
  · exact jdkScalarPack_state _ s post _ v h
  · cases h

theorem jdk_scalar_row_14 (s : St) (args : List Val) :
    runJdk s "java.lang.Long#numberOfLeadingZeros(J)I" args =
      match args with
      | [.long a0] => jdkScalarPack (fun v => some (.int v)) s (Jdk.Long.numberOfLeadingZeros a0)
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a rest =>
    cases rest with
    | nil => cases a <;> rfl
    | cons b rest => cases a <;> rfl

theorem jdk_scalar_frame_14 : JdkScalarFrame "java.lang.Long#numberOfLeadingZeros(J)I" := by
  intro s args post v h
  rw [jdk_scalar_row_14] at h
  split at h
  · exact jdkScalarPack_state _ s post _ v h
  · cases h

theorem jdk_scalar_row_15 (s : St) (args : List Val) :
    runJdk s "java.lang.Long#numberOfTrailingZeros(J)I" args =
      match args with
      | [.long a0] => jdkScalarPack (fun v => some (.int v)) s (Jdk.Long.numberOfTrailingZeros a0)
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a rest =>
    cases rest with
    | nil => cases a <;> rfl
    | cons b rest => cases a <;> rfl

theorem jdk_scalar_frame_15 : JdkScalarFrame "java.lang.Long#numberOfTrailingZeros(J)I" := by
  intro s args post v h
  rw [jdk_scalar_row_15] at h
  split at h
  · exact jdkScalarPack_state _ s post _ v h
  · cases h

theorem jdk_scalar_row_16 (s : St) (args : List Val) :
    runJdk s "java.lang.Long#bitCount(J)I" args =
      match args with
      | [.long a0] => jdkScalarPack (fun v => some (.int v)) s (Jdk.Long.bitCount a0)
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a rest =>
    cases rest with
    | nil => cases a <;> rfl
    | cons b rest => cases a <;> rfl

theorem jdk_scalar_frame_16 : JdkScalarFrame "java.lang.Long#bitCount(J)I" := by
  intro s args post v h
  rw [jdk_scalar_row_16] at h
  split at h
  · exact jdkScalarPack_state _ s post _ v h
  · cases h

theorem jdk_scalar_row_17 (s : St) (args : List Val) :
    runJdk s "java.lang.Long#rotateLeft(JI)J" args =
      match args with
      | [.long a0, .int a1] => jdkScalarPack (fun v => some (.long v)) s (Jdk.Long.rotateLeft a0 a1)
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a rest =>
    cases a <;> first
      | rfl
      | cases rest with
        | nil => rfl
        | cons b rest =>
          first
          | rfl
          | cases b <;> first
            | rfl
            | cases rest <;> rfl

theorem jdk_scalar_frame_17 : JdkScalarFrame "java.lang.Long#rotateLeft(JI)J" := by
  intro s args post v h
  rw [jdk_scalar_row_17] at h
  split at h
  · exact jdkScalarPack_state _ s post _ v h
  · cases h

theorem jdk_scalar_row_18 (s : St) (args : List Val) :
    runJdk s "java.lang.Long#rotateRight(JI)J" args =
      match args with
      | [.long a0, .int a1] => jdkScalarPack (fun v => some (.long v)) s (Jdk.Long.rotateRight a0 a1)
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a rest =>
    cases a <;> first
      | rfl
      | cases rest with
        | nil => rfl
        | cons b rest =>
          first
          | rfl
          | cases b <;> first
            | rfl
            | cases rest <;> rfl

theorem jdk_scalar_frame_18 : JdkScalarFrame "java.lang.Long#rotateRight(JI)J" := by
  intro s args post v h
  rw [jdk_scalar_row_18] at h
  split at h
  · exact jdkScalarPack_state _ s post _ v h
  · cases h

theorem jdk_scalar_row_19 (s : St) (args : List Val) :
    runJdk s "java.lang.Long#divideUnsigned(JJ)J" args =
      match args with
      | [.long a0, .long a1] => jdkScalarPack (fun v => some (.long v)) s (Jdk.Long.divideUnsigned a0 a1)
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a rest =>
    cases a <;> first
      | rfl
      | cases rest with
        | nil => rfl
        | cons b rest =>
          first
          | rfl
          | cases b <;> first
            | rfl
            | cases rest <;> rfl

theorem jdk_scalar_frame_19 : JdkScalarFrame "java.lang.Long#divideUnsigned(JJ)J" := by
  intro s args post v h
  rw [jdk_scalar_row_19] at h
  split at h
  · exact jdkScalarPack_state _ s post _ v h
  · cases h

theorem jdk_scalar_row_20 (s : St) (args : List Val) :
    runJdk s "java.lang.Long#remainderUnsigned(JJ)J" args =
      match args with
      | [.long a0, .long a1] => jdkScalarPack (fun v => some (.long v)) s (Jdk.Long.remainderUnsigned a0 a1)
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a rest =>
    cases a <;> first
      | rfl
      | cases rest with
        | nil => rfl
        | cons b rest =>
          first
          | rfl
          | cases b <;> first
            | rfl
            | cases rest <;> rfl

theorem jdk_scalar_frame_20 : JdkScalarFrame "java.lang.Long#remainderUnsigned(JJ)J" := by
  intro s args post v h
  rw [jdk_scalar_row_20] at h
  split at h
  · exact jdkScalarPack_state _ s post _ v h
  · cases h

theorem jdk_scalar_row_21 (s : St) (args : List Val) :
    runJdk s "java.lang.Long#compareUnsigned(JJ)I" args =
      match args with
      | [.long a0, .long a1] => jdkScalarPack (fun v => some (.int v)) s (Jdk.Long.compareUnsigned a0 a1)
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a rest =>
    cases a <;> first
      | rfl
      | cases rest with
        | nil => rfl
        | cons b rest =>
          first
          | rfl
          | cases b <;> first
            | rfl
            | cases rest <;> rfl

theorem jdk_scalar_frame_21 : JdkScalarFrame "java.lang.Long#compareUnsigned(JJ)I" := by
  intro s args post v h
  rw [jdk_scalar_row_21] at h
  split at h
  · exact jdkScalarPack_state _ s post _ v h
  · cases h

theorem jdk_scalar_row_22 (s : St) (args : List Val) :
    runJdk s "java.lang.Integer#toUnsignedLong(I)J" args =
      match args with
      | [.int a0] => jdkScalarPack (fun v => some (.long v)) s (Jdk.Integer.toUnsignedLong a0)
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a rest =>
    cases rest with
    | nil => cases a <;> rfl
    | cons b rest => cases a <;> rfl

theorem jdk_scalar_frame_22 : JdkScalarFrame "java.lang.Integer#toUnsignedLong(I)J" := by
  intro s args post v h
  rw [jdk_scalar_row_22] at h
  split at h
  · exact jdkScalarPack_state _ s post _ v h
  · cases h

theorem jdk_scalar_row_23 (s : St) (args : List Val) :
    runJdk s "kotlin.UInt#constructor-impl(I)I" args =
      match args with
      | [.int a0] => jdkScalarPack (fun v => some (.int v)) s (Jdk.Kotlin.uintConstructor a0)
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a rest =>
    cases rest with
    | nil => cases a <;> rfl
    | cons b rest => cases a <;> rfl

theorem jdk_scalar_frame_23 : JdkScalarFrame "kotlin.UInt#constructor-impl(I)I" := by
  intro s args post v h
  rw [jdk_scalar_row_23] at h
  split at h
  · exact jdkScalarPack_state _ s post _ v h
  · cases h

theorem jdk_scalar_row_24 (s : St) (args : List Val) :
    runJdk s "kotlin.ULong#constructor-impl(J)J" args =
      match args with
      | [.long a0] => jdkScalarPack (fun v => some (.long v)) s (Jdk.Kotlin.ulongConstructor a0)
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a rest =>
    cases rest with
    | nil => cases a <;> rfl
    | cons b rest => cases a <;> rfl

theorem jdk_scalar_frame_24 : JdkScalarFrame "kotlin.ULong#constructor-impl(J)J" := by
  intro s args post v h
  rw [jdk_scalar_row_24] at h
  split at h
  · exact jdkScalarPack_state _ s post _ v h
  · cases h

theorem jdk_scalar_row_25 (s : St) (args : List Val) :
    runJdk s "kotlin.UByte#constructor-impl(B)B" args =
      match args with
      | [.int a0] => jdkScalarPack (fun v => some (.byte v)) s (Jdk.Kotlin.ubyteConstructor (Java.toByte a0))
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a rest =>
    cases rest with
    | nil => cases a <;> rfl
    | cons b rest => cases a <;> rfl

theorem jdk_scalar_frame_25 : JdkScalarFrame "kotlin.UByte#constructor-impl(B)B" := by
  intro s args post v h
  rw [jdk_scalar_row_25] at h
  split at h
  · exact jdkScalarPack_state _ s post _ v h
  · cases h

theorem jdk_scalar_row_26 (s : St) (args : List Val) :
    runJdk s "kotlin.UShort#constructor-impl(S)S" args =
      match args with
      | [.int a0] => jdkScalarPack (fun v => some (.short v)) s (Jdk.Kotlin.ushortConstructor (Java.toShort a0))
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a rest =>
    cases rest with
    | nil => cases a <;> rfl
    | cons b rest => cases a <;> rfl

theorem jdk_scalar_frame_26 : JdkScalarFrame "kotlin.UShort#constructor-impl(S)S" := by
  intro s args post v h
  rw [jdk_scalar_row_26] at h
  split at h
  · exact jdkScalarPack_state _ s post _ v h
  · cases h

theorem jdk_scalar_row_27 (s : St) (args : List Val) :
    runJdk s "kotlin.jvm.internal.Intrinsics#compare(II)I" args =
      match args with
      | [.int a0, .int a1] => jdkScalarPack (fun v => some (.int v)) s (Jdk.Kotlin.compare_i a0 a1)
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a rest =>
    cases a <;> first
      | rfl
      | cases rest with
        | nil => rfl
        | cons b rest =>
          first
          | rfl
          | cases b <;> first
            | rfl
            | cases rest <;> rfl

theorem jdk_scalar_frame_27 : JdkScalarFrame "kotlin.jvm.internal.Intrinsics#compare(II)I" := by
  intro s args post v h
  rw [jdk_scalar_row_27] at h
  split at h
  · exact jdkScalarPack_state _ s post _ v h
  · cases h

theorem jdk_scalar_row_28 (s : St) (args : List Val) :
    runJdk s "kotlin.UnsignedKt#uintCompare(II)I" args =
      match args with
      | [.int a0, .int a1] => jdkScalarPack (fun v => some (.int v)) s (Jdk.Kotlin.uintCompare a0 a1)
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a rest =>
    cases a <;> first
      | rfl
      | cases rest with
        | nil => rfl
        | cons b rest =>
          first
          | rfl
          | cases b <;> first
            | rfl
            | cases rest <;> rfl

theorem jdk_scalar_frame_28 : JdkScalarFrame "kotlin.UnsignedKt#uintCompare(II)I" := by
  intro s args post v h
  rw [jdk_scalar_row_28] at h
  split at h
  · exact jdkScalarPack_state _ s post _ v h
  · cases h

theorem jdk_scalar_row_29 (s : St) (args : List Val) :
    runJdk s "kotlin.UnsignedKt#ulongCompare(JJ)I" args =
      match args with
      | [.long a0, .long a1] => jdkScalarPack (fun v => some (.int v)) s (Jdk.Kotlin.ulongCompare a0 a1)
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a rest =>
    cases a <;> first
      | rfl
      | cases rest with
        | nil => rfl
        | cons b rest =>
          first
          | rfl
          | cases b <;> first
            | rfl
            | cases rest <;> rfl

theorem jdk_scalar_frame_29 : JdkScalarFrame "kotlin.UnsignedKt#ulongCompare(JJ)I" := by
  intro s args post v h
  rw [jdk_scalar_row_29] at h
  split at h
  · exact jdkScalarPack_state _ s post _ v h
  · cases h

theorem scalarJdk_frame (target : String) (covered : scalarJdk target = true) :
    JdkScalarFrame target := by
  have member := List.contains_iff_mem.mp (show _ from covered)
  simp only [List.mem_cons, List.not_mem_nil, or_false] at member
  rcases member with h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h
  · subst target; exact jdk_scalar_frame_0
  · subst target; exact jdk_scalar_frame_1
  · subst target; exact jdk_scalar_frame_2
  · subst target; exact jdk_scalar_frame_3
  · subst target; exact jdk_scalar_frame_4
  · subst target; exact jdk_scalar_frame_5
  · subst target; exact jdk_scalar_frame_6
  · subst target; exact jdk_scalar_frame_7
  · subst target; exact jdk_scalar_frame_8
  · subst target; exact jdk_scalar_frame_9
  · subst target; exact jdk_scalar_frame_10
  · subst target; exact jdk_scalar_frame_11
  · subst target; exact jdk_scalar_frame_12
  · subst target; exact jdk_scalar_frame_13
  · subst target; exact jdk_scalar_frame_14
  · subst target; exact jdk_scalar_frame_15
  · subst target; exact jdk_scalar_frame_16
  · subst target; exact jdk_scalar_frame_17
  · subst target; exact jdk_scalar_frame_18
  · subst target; exact jdk_scalar_frame_19
  · subst target; exact jdk_scalar_frame_20
  · subst target; exact jdk_scalar_frame_21
  · subst target; exact jdk_scalar_frame_22
  · subst target; exact jdk_scalar_frame_23
  · subst target; exact jdk_scalar_frame_24
  · subst target; exact jdk_scalar_frame_25
  · subst target; exact jdk_scalar_frame_26
  · subst target; exact jdk_scalar_frame_27
  · subst target; exact jdk_scalar_frame_28
  · subst target; exact jdk_scalar_frame_29

end Sem.Tv
