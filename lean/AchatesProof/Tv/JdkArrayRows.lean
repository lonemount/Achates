import AchatesProof.Tv.JdkArrayEffect

/-! Exact row certificates for IR-spec 7.2. Each row's small matcher is
checked against runJdk by reduction, without generating its global equations. -/
namespace Sem.Tv
open Ir

def jdkWriteValues (positions : List Nat) (args : List Val) : List Val :=
  positions.filterMap (fun i => args[i]?)

def JdkArrayRow (target : String) (positions : List Nat) : Prop :=
  ∀ s args post value, runJdk s target args = .ok (.fine (post,value)) →
    JdkArrayEffect s (jdkWriteValues positions args) post value

theorem jdk_array_row_fill_i (s : St) (args : List Val) :
    runJdk s "java.util.Arrays#fill([II)V" args =
      match args with
      | [.ref r, .int v] => jdkFill s r .I (fun | .i a => some a | _ => none) Arr.i v Jdk.Arrays.fill_i
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a0 rest1 =>
    cases a0 with
    | ref r =>
      cases rest1 with
      | nil => rfl
      | cons a1 rest2 =>
        cases a1 with
        | int v =>
          cases rest2 <;> rfl
        | _ => rfl
    | _ => rfl

theorem jdk_array_effect_fill_i : JdkArrayRow "java.util.Arrays#fill([II)V" [0] := by
  intro s args post value run
  rw [jdk_array_row_fill_i] at run
  split at run
  · rename_i r v
    apply jdkFill_effect s post r _ _ _ _ _ _ value run
    intro a
    trivial
  · cases run

theorem jdk_array_row_copyOf_i (s : St) (args : List Val) :
    runJdk s "java.util.Arrays#copyOf([II)[I" args =
      match args with
      | [.ref r, .int v] => jdkCopyOf s r .I (fun | .i a => some a | _ => none) Arr.i v Jdk.Arrays.copyOf_i
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a0 rest1 =>
    cases a0 with
    | ref r =>
      cases rest1 with
      | nil => rfl
      | cons a1 rest2 =>
        cases a1 with
        | int v =>
          cases rest2 <;> rfl
        | _ => rfl
    | _ => rfl

theorem jdk_array_effect_copyOf_i : JdkArrayRow "java.util.Arrays#copyOf([II)[I" [] := by
  intro s args post value run
  rw [jdk_array_row_copyOf_i] at run
  split at run
  · rename_i r v
    apply jdkCopyOf_effect s post r _ _ _ _ _ _ value run
    intro a
    trivial
  · cases run

theorem jdk_array_row_fill_j (s : St) (args : List Val) :
    runJdk s "java.util.Arrays#fill([JJ)V" args =
      match args with
      | [.ref r, .long v] => jdkFill s r .J (fun | .j a => some a | _ => none) Arr.j v Jdk.Arrays.fill_j
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a0 rest1 =>
    cases a0 with
    | ref r =>
      cases rest1 with
      | nil => rfl
      | cons a1 rest2 =>
        cases a1 with
        | long v =>
          cases rest2 <;> rfl
        | _ => rfl
    | _ => rfl

theorem jdk_array_effect_fill_j : JdkArrayRow "java.util.Arrays#fill([JJ)V" [0] := by
  intro s args post value run
  rw [jdk_array_row_fill_j] at run
  split at run
  · rename_i r v
    apply jdkFill_effect s post r _ _ _ _ _ _ value run
    intro a
    trivial
  · cases run

theorem jdk_array_row_copyOf_j (s : St) (args : List Val) :
    runJdk s "java.util.Arrays#copyOf([JI)[J" args =
      match args with
      | [.ref r, .int v] => jdkCopyOf s r .J (fun | .j a => some a | _ => none) Arr.j v Jdk.Arrays.copyOf_j
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a0 rest1 =>
    cases a0 with
    | ref r =>
      cases rest1 with
      | nil => rfl
      | cons a1 rest2 =>
        cases a1 with
        | int v =>
          cases rest2 <;> rfl
        | _ => rfl
    | _ => rfl

theorem jdk_array_effect_copyOf_j : JdkArrayRow "java.util.Arrays#copyOf([JI)[J" [] := by
  intro s args post value run
  rw [jdk_array_row_copyOf_j] at run
  split at run
  · rename_i r v
    apply jdkCopyOf_effect s post r _ _ _ _ _ _ value run
    intro a
    trivial
  · cases run

theorem jdk_array_row_fill_z (s : St) (args : List Val) :
    runJdk s "java.util.Arrays#fill([ZZ)V" args =
      match args with
      | [.ref r, .int v] => jdkFill s r .Z (fun | .z a => some a | _ => none) Arr.z (Java.toBool v) Jdk.Arrays.fill_z
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a0 rest1 =>
    cases a0 with
    | ref r =>
      cases rest1 with
      | nil => rfl
      | cons a1 rest2 =>
        cases a1 with
        | int v =>
          cases rest2 <;> rfl
        | _ => rfl
    | _ => rfl

theorem jdk_array_effect_fill_z : JdkArrayRow "java.util.Arrays#fill([ZZ)V" [0] := by
  intro s args post value run
  rw [jdk_array_row_fill_z] at run
  split at run
  · rename_i r v
    apply jdkFill_effect s post r _ _ _ _ _ _ value run
    intro a
    trivial
  · cases run

theorem jdk_array_row_copyOf_z (s : St) (args : List Val) :
    runJdk s "java.util.Arrays#copyOf([ZI)[Z" args =
      match args with
      | [.ref r, .int v] => jdkCopyOf s r .Z (fun | .z a => some a | _ => none) Arr.z v Jdk.Arrays.copyOf_z
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a0 rest1 =>
    cases a0 with
    | ref r =>
      cases rest1 with
      | nil => rfl
      | cons a1 rest2 =>
        cases a1 with
        | int v =>
          cases rest2 <;> rfl
        | _ => rfl
    | _ => rfl

theorem jdk_array_effect_copyOf_z : JdkArrayRow "java.util.Arrays#copyOf([ZI)[Z" [] := by
  intro s args post value run
  rw [jdk_array_row_copyOf_z] at run
  split at run
  · rename_i r v
    apply jdkCopyOf_effect s post r _ _ _ _ _ _ value run
    intro a
    trivial
  · cases run

theorem jdk_array_row_fill_b (s : St) (args : List Val) :
    runJdk s "java.util.Arrays#fill([BB)V" args =
      match args with
      | [.ref r, .int v] => jdkFill s r .B (fun | .b a => some a | _ => none) Arr.b (Java.toByte v) Jdk.Arrays.fill_b
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a0 rest1 =>
    cases a0 with
    | ref r =>
      cases rest1 with
      | nil => rfl
      | cons a1 rest2 =>
        cases a1 with
        | int v =>
          cases rest2 <;> rfl
        | _ => rfl
    | _ => rfl

theorem jdk_array_effect_fill_b : JdkArrayRow "java.util.Arrays#fill([BB)V" [0] := by
  intro s args post value run
  rw [jdk_array_row_fill_b] at run
  split at run
  · rename_i r v
    apply jdkFill_effect s post r _ _ _ _ _ _ value run
    intro a
    trivial
  · cases run

theorem jdk_array_row_copyOf_b (s : St) (args : List Val) :
    runJdk s "java.util.Arrays#copyOf([BI)[B" args =
      match args with
      | [.ref r, .int v] => jdkCopyOf s r .B (fun | .b a => some a | _ => none) Arr.b v Jdk.Arrays.copyOf_b
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a0 rest1 =>
    cases a0 with
    | ref r =>
      cases rest1 with
      | nil => rfl
      | cons a1 rest2 =>
        cases a1 with
        | int v =>
          cases rest2 <;> rfl
        | _ => rfl
    | _ => rfl

theorem jdk_array_effect_copyOf_b : JdkArrayRow "java.util.Arrays#copyOf([BI)[B" [] := by
  intro s args post value run
  rw [jdk_array_row_copyOf_b] at run
  split at run
  · rename_i r v
    apply jdkCopyOf_effect s post r _ _ _ _ _ _ value run
    intro a
    trivial
  · cases run

theorem jdk_array_row_fill_s (s : St) (args : List Val) :
    runJdk s "java.util.Arrays#fill([SS)V" args =
      match args with
      | [.ref r, .int v] => jdkFill s r .S (fun | .s a => some a | _ => none) Arr.s (Java.toShort v) Jdk.Arrays.fill_s
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a0 rest1 =>
    cases a0 with
    | ref r =>
      cases rest1 with
      | nil => rfl
      | cons a1 rest2 =>
        cases a1 with
        | int v =>
          cases rest2 <;> rfl
        | _ => rfl
    | _ => rfl

theorem jdk_array_effect_fill_s : JdkArrayRow "java.util.Arrays#fill([SS)V" [0] := by
  intro s args post value run
  rw [jdk_array_row_fill_s] at run
  split at run
  · rename_i r v
    apply jdkFill_effect s post r _ _ _ _ _ _ value run
    intro a
    trivial
  · cases run

theorem jdk_array_row_copyOf_s (s : St) (args : List Val) :
    runJdk s "java.util.Arrays#copyOf([SI)[S" args =
      match args with
      | [.ref r, .int v] => jdkCopyOf s r .S (fun | .s a => some a | _ => none) Arr.s v Jdk.Arrays.copyOf_s
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a0 rest1 =>
    cases a0 with
    | ref r =>
      cases rest1 with
      | nil => rfl
      | cons a1 rest2 =>
        cases a1 with
        | int v =>
          cases rest2 <;> rfl
        | _ => rfl
    | _ => rfl

theorem jdk_array_effect_copyOf_s : JdkArrayRow "java.util.Arrays#copyOf([SI)[S" [] := by
  intro s args post value run
  rw [jdk_array_row_copyOf_s] at run
  split at run
  · rename_i r v
    apply jdkCopyOf_effect s post r _ _ _ _ _ _ value run
    intro a
    trivial
  · cases run

theorem jdk_array_row_fill_c (s : St) (args : List Val) :
    runJdk s "java.util.Arrays#fill([CC)V" args =
      match args with
      | [.ref r, .int v] => jdkFill s r .C (fun | .c a => some a | _ => none) Arr.c (Java.toChar v) Jdk.Arrays.fill_c
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a0 rest1 =>
    cases a0 with
    | ref r =>
      cases rest1 with
      | nil => rfl
      | cons a1 rest2 =>
        cases a1 with
        | int v =>
          cases rest2 <;> rfl
        | _ => rfl
    | _ => rfl

theorem jdk_array_effect_fill_c : JdkArrayRow "java.util.Arrays#fill([CC)V" [0] := by
  intro s args post value run
  rw [jdk_array_row_fill_c] at run
  split at run
  · rename_i r v
    apply jdkFill_effect s post r _ _ _ _ _ _ value run
    intro a
    trivial
  · cases run

theorem jdk_array_row_copyOf_c (s : St) (args : List Val) :
    runJdk s "java.util.Arrays#copyOf([CI)[C" args =
      match args with
      | [.ref r, .int v] => jdkCopyOf s r .C (fun | .c a => some a | _ => none) Arr.c v Jdk.Arrays.copyOf_c
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons a0 rest1 =>
    cases a0 with
    | ref r =>
      cases rest1 with
      | nil => rfl
      | cons a1 rest2 =>
        cases a1 with
        | int v =>
          cases rest2 <;> rfl
        | _ => rfl
    | _ => rfl

theorem jdk_array_effect_copyOf_c : JdkArrayRow "java.util.Arrays#copyOf([CI)[C" [] := by
  intro s args post value run
  rw [jdk_array_row_copyOf_c] at run
  split at run
  · rename_i r v
    apply jdkCopyOf_effect s post r _ _ _ _ _ _ value run
    intro a
    trivial
  · cases run

theorem jdk_arraycopy_head_int (s : St) (v : JInt) (rest : List Val) :
    runJdk s "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" (.int v :: rest) = .ok .stuck := by rfl

theorem jdk_arraycopy_head_long (s : St) (v : JLong) (rest : List Val) :
    runJdk s "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" (.long v :: rest) = .ok .stuck := by rfl

theorem jdk_arraycopy_head_bool (s : St) (v : Bool) (rest : List Val) :
    runJdk s "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" (.bool v :: rest) = .ok .stuck := by rfl

theorem jdk_arraycopy_head_byte (s : St) (v : JByte) (rest : List Val) :
    runJdk s "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" (.byte v :: rest) = .ok .stuck := by rfl

theorem jdk_arraycopy_head_short (s : St) (v : JShort) (rest : List Val) :
    runJdk s "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" (.short v :: rest) = .ok .stuck := by rfl

theorem jdk_arraycopy_head_char (s : St) (v : JChar) (rest : List Val) :
    runJdk s "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" (.char v :: rest) = .ok .stuck := by rfl

theorem jdk_array_row_arraycopy (s : St) (args : List Val) :
    runJdk s "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" args =
      match args with
      | [.ref src, .int sp, .ref dst, .int dp, .int len] => arraycopy s src dst sp dp len
      | _ => .ok .stuck := by
  cases args with
  | nil => rfl
  | cons head rest1 =>
    cases head with
    | int v => exact jdk_arraycopy_head_int s v rest1
    | long v => exact jdk_arraycopy_head_long s v rest1
    | bool v => exact jdk_arraycopy_head_bool s v rest1
    | byte v => exact jdk_arraycopy_head_byte s v rest1
    | short v => exact jdk_arraycopy_head_short s v rest1
    | char v => exact jdk_arraycopy_head_char s v rest1
    | ref src =>
      cases rest1 with
      | nil => rfl
      | cons a1 rest2 =>
        cases a1 with
        | int sp =>
          cases rest2 with
          | nil => rfl
          | cons a2 rest3 =>
            cases a2 with
            | ref dst =>
              cases rest3 with
              | nil => rfl
              | cons a3 rest4 =>
                cases a3 with
                | int dp =>
                  cases rest4 with
                  | nil => rfl
                  | cons a4 rest5 =>
                    cases a4 with
                    | int len =>
                      cases rest5 <;> rfl
                    | _ => rfl
                | _ => rfl
            | _ => rfl
        | _ => rfl

theorem jdk_array_effect_arraycopy : JdkArrayRow "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [2] := by
  intro s args post value run
  rw [jdk_array_row_arraycopy] at run
  split at run
  · rename_i src sp dst dp len
    apply arraycopy_effect s post src dst sp dp len value run
  · cases run

end Sem.Tv
