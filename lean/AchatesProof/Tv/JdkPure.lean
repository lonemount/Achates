import AchatesProof.Tv.JdkScalarFrame
import AchatesProof.Tv.JdkArrayAccess
import AchatesProof.Tv.ReadBoundary
namespace Sem.Tv
open Ir
/-- State identity and a result with no non-null reference identity. -/
def JdkPure (target : String) : Prop :=
  ∀ (s : St) (args : List Val) (post : St) (value : Option Val),
    runJdk s target args = .ok (.fine (post,value)) →
    post = s ∧ ∀ v, value = some v → ∀ n, v ≠ .ref (some n)

theorem jdkScalarPack_pure {A : Type} (encode : A → Option Val)
    (s post : St) (op : JResult A) (value : Option Val)
    (encoded : ∀ a v, encode a = some v → ∀ n, v ≠ .ref (some n))
    (run : jdkScalarPack encode s op = .ok (.fine (post,value))) :
    post = s ∧ ∀ v, value = some v → ∀ n, v ≠ .ref (some n) := by
  cases op with
  | ok a => cases run; exact ⟨rfl,encoded a⟩
  | throw e => cases run
  | div => cases run

theorem jdk_pure_row_0 : JdkPure "java.lang.Math#abs(I)I" := by
  intro s args post value run
  rw [jdk_scalar_row_0] at run
  split at run
  · exact jdkScalarPack_pure _ s post _ value (by
      intro a v eq n impossible
      cases eq
      cases impossible) run
  · cases run

theorem jdk_pure_row_1 : JdkPure "java.lang.Math#min(II)I" := by
  intro s args post value run
  rw [jdk_scalar_row_1] at run
  split at run
  · exact jdkScalarPack_pure _ s post _ value (by
      intro a v eq n impossible
      cases eq
      cases impossible) run
  · cases run

theorem jdk_pure_row_2 : JdkPure "java.lang.Math#max(II)I" := by
  intro s args post value run
  rw [jdk_scalar_row_2] at run
  split at run
  · exact jdkScalarPack_pure _ s post _ value (by
      intro a v eq n impossible
      cases eq
      cases impossible) run
  · cases run

theorem jdk_pure_row_3 : JdkPure "java.lang.Math#abs(J)J" := by
  intro s args post value run
  rw [jdk_scalar_row_3] at run
  split at run
  · exact jdkScalarPack_pure _ s post _ value (by
      intro a v eq n impossible
      cases eq
      cases impossible) run
  · cases run

theorem jdk_pure_row_4 : JdkPure "java.lang.Math#min(JJ)J" := by
  intro s args post value run
  rw [jdk_scalar_row_4] at run
  split at run
  · exact jdkScalarPack_pure _ s post _ value (by
      intro a v eq n impossible
      cases eq
      cases impossible) run
  · cases run

theorem jdk_pure_row_5 : JdkPure "java.lang.Math#max(JJ)J" := by
  intro s args post value run
  rw [jdk_scalar_row_5] at run
  split at run
  · exact jdkScalarPack_pure _ s post _ value (by
      intro a v eq n impossible
      cases eq
      cases impossible) run
  · cases run

theorem jdk_pure_row_6 : JdkPure "java.lang.Integer#numberOfLeadingZeros(I)I" := by
  intro s args post value run
  rw [jdk_scalar_row_6] at run
  split at run
  · exact jdkScalarPack_pure _ s post _ value (by
      intro a v eq n impossible
      cases eq
      cases impossible) run
  · cases run

theorem jdk_pure_row_7 : JdkPure "java.lang.Integer#numberOfTrailingZeros(I)I" := by
  intro s args post value run
  rw [jdk_scalar_row_7] at run
  split at run
  · exact jdkScalarPack_pure _ s post _ value (by
      intro a v eq n impossible
      cases eq
      cases impossible) run
  · cases run

theorem jdk_pure_row_8 : JdkPure "java.lang.Integer#bitCount(I)I" := by
  intro s args post value run
  rw [jdk_scalar_row_8] at run
  split at run
  · exact jdkScalarPack_pure _ s post _ value (by
      intro a v eq n impossible
      cases eq
      cases impossible) run
  · cases run

theorem jdk_pure_row_9 : JdkPure "java.lang.Integer#rotateLeft(II)I" := by
  intro s args post value run
  rw [jdk_scalar_row_9] at run
  split at run
  · exact jdkScalarPack_pure _ s post _ value (by
      intro a v eq n impossible
      cases eq
      cases impossible) run
  · cases run

theorem jdk_pure_row_10 : JdkPure "java.lang.Integer#rotateRight(II)I" := by
  intro s args post value run
  rw [jdk_scalar_row_10] at run
  split at run
  · exact jdkScalarPack_pure _ s post _ value (by
      intro a v eq n impossible
      cases eq
      cases impossible) run
  · cases run

theorem jdk_pure_row_11 : JdkPure "java.lang.Integer#divideUnsigned(II)I" := by
  intro s args post value run
  rw [jdk_scalar_row_11] at run
  split at run
  · exact jdkScalarPack_pure _ s post _ value (by
      intro a v eq n impossible
      cases eq
      cases impossible) run
  · cases run

theorem jdk_pure_row_12 : JdkPure "java.lang.Integer#remainderUnsigned(II)I" := by
  intro s args post value run
  rw [jdk_scalar_row_12] at run
  split at run
  · exact jdkScalarPack_pure _ s post _ value (by
      intro a v eq n impossible
      cases eq
      cases impossible) run
  · cases run

theorem jdk_pure_row_13 : JdkPure "java.lang.Integer#compareUnsigned(II)I" := by
  intro s args post value run
  rw [jdk_scalar_row_13] at run
  split at run
  · exact jdkScalarPack_pure _ s post _ value (by
      intro a v eq n impossible
      cases eq
      cases impossible) run
  · cases run

theorem jdk_pure_row_14 : JdkPure "java.lang.Long#numberOfLeadingZeros(J)I" := by
  intro s args post value run
  rw [jdk_scalar_row_14] at run
  split at run
  · exact jdkScalarPack_pure _ s post _ value (by
      intro a v eq n impossible
      cases eq
      cases impossible) run
  · cases run

theorem jdk_pure_row_15 : JdkPure "java.lang.Long#numberOfTrailingZeros(J)I" := by
  intro s args post value run
  rw [jdk_scalar_row_15] at run
  split at run
  · exact jdkScalarPack_pure _ s post _ value (by
      intro a v eq n impossible
      cases eq
      cases impossible) run
  · cases run

theorem jdk_pure_row_16 : JdkPure "java.lang.Long#bitCount(J)I" := by
  intro s args post value run
  rw [jdk_scalar_row_16] at run
  split at run
  · exact jdkScalarPack_pure _ s post _ value (by
      intro a v eq n impossible
      cases eq
      cases impossible) run
  · cases run

theorem jdk_pure_row_17 : JdkPure "java.lang.Long#rotateLeft(JI)J" := by
  intro s args post value run
  rw [jdk_scalar_row_17] at run
  split at run
  · exact jdkScalarPack_pure _ s post _ value (by
      intro a v eq n impossible
      cases eq
      cases impossible) run
  · cases run

theorem jdk_pure_row_18 : JdkPure "java.lang.Long#rotateRight(JI)J" := by
  intro s args post value run
  rw [jdk_scalar_row_18] at run
  split at run
  · exact jdkScalarPack_pure _ s post _ value (by
      intro a v eq n impossible
      cases eq
      cases impossible) run
  · cases run

theorem jdk_pure_row_19 : JdkPure "java.lang.Long#divideUnsigned(JJ)J" := by
  intro s args post value run
  rw [jdk_scalar_row_19] at run
  split at run
  · exact jdkScalarPack_pure _ s post _ value (by
      intro a v eq n impossible
      cases eq
      cases impossible) run
  · cases run

theorem jdk_pure_row_20 : JdkPure "java.lang.Long#remainderUnsigned(JJ)J" := by
  intro s args post value run
  rw [jdk_scalar_row_20] at run
  split at run
  · exact jdkScalarPack_pure _ s post _ value (by
      intro a v eq n impossible
      cases eq
      cases impossible) run
  · cases run

theorem jdk_pure_row_21 : JdkPure "java.lang.Long#compareUnsigned(JJ)I" := by
  intro s args post value run
  rw [jdk_scalar_row_21] at run
  split at run
  · exact jdkScalarPack_pure _ s post _ value (by
      intro a v eq n impossible
      cases eq
      cases impossible) run
  · cases run

theorem jdk_pure_row_22 : JdkPure "java.lang.Integer#toUnsignedLong(I)J" := by
  intro s args post value run
  rw [jdk_scalar_row_22] at run
  split at run
  · exact jdkScalarPack_pure _ s post _ value (by
      intro a v eq n impossible
      cases eq
      cases impossible) run
  · cases run

theorem jdk_pure_row_23 : JdkPure "kotlin.UInt#constructor-impl(I)I" := by
  intro s args post value run
  rw [jdk_scalar_row_23] at run
  split at run
  · exact jdkScalarPack_pure _ s post _ value (by
      intro a v eq n impossible
      cases eq
      cases impossible) run
  · cases run

theorem jdk_pure_row_24 : JdkPure "kotlin.ULong#constructor-impl(J)J" := by
  intro s args post value run
  rw [jdk_scalar_row_24] at run
  split at run
  · exact jdkScalarPack_pure _ s post _ value (by
      intro a v eq n impossible
      cases eq
      cases impossible) run
  · cases run

theorem jdk_pure_row_25 : JdkPure "kotlin.UByte#constructor-impl(B)B" := by
  intro s args post value run
  rw [jdk_scalar_row_25] at run
  split at run
  · exact jdkScalarPack_pure _ s post _ value (by
      intro a v eq n impossible
      cases eq
      cases impossible) run
  · cases run

theorem jdk_pure_row_26 : JdkPure "kotlin.UShort#constructor-impl(S)S" := by
  intro s args post value run
  rw [jdk_scalar_row_26] at run
  split at run
  · exact jdkScalarPack_pure _ s post _ value (by
      intro a v eq n impossible
      cases eq
      cases impossible) run
  · cases run

theorem jdk_pure_row_27 : JdkPure "kotlin.jvm.internal.Intrinsics#compare(II)I" := by
  intro s args post value run
  rw [jdk_scalar_row_27] at run
  split at run
  · exact jdkScalarPack_pure _ s post _ value (by
      intro a v eq n impossible
      cases eq
      cases impossible) run
  · cases run

theorem jdk_pure_row_28 : JdkPure "kotlin.UnsignedKt#uintCompare(II)I" := by
  intro s args post value run
  rw [jdk_scalar_row_28] at run
  split at run
  · exact jdkScalarPack_pure _ s post _ value (by
      intro a v eq n impossible
      cases eq
      cases impossible) run
  · cases run

theorem jdk_pure_row_29 : JdkPure "kotlin.UnsignedKt#ulongCompare(JJ)I" := by
  intro s args post value run
  rw [jdk_scalar_row_29] at run
  split at run
  · exact jdkScalarPack_pure _ s post _ value (by
      intro a v eq n impossible
      cases eq
      cases impossible) run
  · cases run

theorem scalarJdk_pure (target : String) (covered : scalarJdk target = true) : JdkPure target := by
  have member := List.contains_iff_mem.mp (show _ from covered)
  simp only [List.mem_cons,List.not_mem_nil,or_false] at member
  rcases member with h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h
  · subst target; exact jdk_pure_row_0
  · subst target; exact jdk_pure_row_1
  · subst target; exact jdk_pure_row_2
  · subst target; exact jdk_pure_row_3
  · subst target; exact jdk_pure_row_4
  · subst target; exact jdk_pure_row_5
  · subst target; exact jdk_pure_row_6
  · subst target; exact jdk_pure_row_7
  · subst target; exact jdk_pure_row_8
  · subst target; exact jdk_pure_row_9
  · subst target; exact jdk_pure_row_10
  · subst target; exact jdk_pure_row_11
  · subst target; exact jdk_pure_row_12
  · subst target; exact jdk_pure_row_13
  · subst target; exact jdk_pure_row_14
  · subst target; exact jdk_pure_row_15
  · subst target; exact jdk_pure_row_16
  · subst target; exact jdk_pure_row_17
  · subst target; exact jdk_pure_row_18
  · subst target; exact jdk_pure_row_19
  · subst target; exact jdk_pure_row_20
  · subst target; exact jdk_pure_row_21
  · subst target; exact jdk_pure_row_22
  · subst target; exact jdk_pure_row_23
  · subst target; exact jdk_pure_row_24
  · subst target; exact jdk_pure_row_25
  · subst target; exact jdk_pure_row_26
  · subst target; exact jdk_pure_row_27
  · subst target; exact jdk_pure_row_28
  · subst target; exact jdk_pure_row_29

theorem noRoot_avoids (h : Heap) (scope : Nat → Prop) (v : Val)
    (safe : ∀ n, v ≠ .ref (some n)) : Avoids h scope v := by
  cases v <;> try { intro n reached; cases reached }
  case ref r =>
    cases r with
    | none => intro n reached; cases reached
    | some n => exact False.elim (safe n rfl)

theorem noRoot_rootSafe (scope : Nat → Prop) (v : Val)
    (safe : ∀ n, v ≠ .ref (some n)) : RootSafe scope v := by
  intro n eq
  exact False.elim (safe n eq)

theorem read_jdk_pure_stmt (doc : Doc) (entry : Entry) (covered : Method → Prop)
    (names arrays : Method → List String) (needed : Method → Bool) (m : Method)
    (stmt : Stmt) (destination : Option String) (target : String) (args : List Ir.Expr)
    (node : callNode stmt = some (destination,target,args))
    (absent : findMethod doc target = none) (row : JdkPure target) :
    InvariantStmt doc covered (fun m => ReadState entry.heap (ReadScope entry) (names m) (arrays m))
      (ReadReturn (ReadScope entry) needed) m stmt := by
  apply InvariantStmt.external stmt destination target args node absent
  intro s state values post value _ run
  obtain ⟨same,safe⟩ := row s values post value run
  subst post
  exact read_call_exit entry.heap (ReadScope entry) (readScope_closed entry)
    (names m) (arrays m) (names m) (arrays m) s state s.locals s.heap s.statics state
    destination value (fun _ _ _ v hv => noRoot_avoids s.heap _ v (safe v hv)) m
    (ReadReturn (ReadScope entry) needed)

theorem value_jdk_pure_stmt (doc : Doc) (id : String) (entry : Entry) (covered : Method → Prop)
    (names : Method → List String) (m : Method)
    (stmt : Stmt) (destination : Option String) (target : String) (args : List Ir.Expr)
    (node : callNode stmt = some (destination,target,args))
    (absent : findMethod doc target = none) (row : JdkPure target) :
    InvariantStmt doc covered (fun m => ValueState entry.heap (ValueScope doc id entry) (names m))
      (fun _ _ _ _ => True) m stmt := by
  apply InvariantStmt.external stmt destination target args node absent
  intro s state values post value _ run next completion result
  obtain ⟨same,safe⟩ := row s values post value run
  subst post
  cases destination with
  | none => cases result; exact ⟨state,True.intro⟩
  | some name =>
    cases value with
    | none => cases result
    | some v =>
      cases result
      exact ⟨⟨state.frame,writableLocals_setLocal _ (names m) s.locals state.locals name (widen v)
        (fun _ => (noRoot_rootSafe _ v (safe v rfl)).widen)⟩,True.intro⟩

theorem access_jdk_pure_stmt (doc : Doc) (id : String) (entry : Entry) (covered : Method → Prop)
    (m : Method) (stmt : Stmt) (destination : Option String) (target : String) (args : List Ir.Expr)
    (node : callNode stmt = some (destination,target,args))
    (absent : findMethod doc target = none) (row : JdkPure target) :
    InvariantStmt doc covered
      (fun _ => AccessState entry.heap entry.statics (ProtectedScope doc id entry))
      (AccessReturn (ProtectedScope doc id entry)) m stmt := by
  apply InvariantStmt.external stmt destination target args node absent
  intro s state values post value _ run
  obtain ⟨same,safe⟩ := row s values post value run
  subst post
  exact access_call_exit entry.heap entry.statics (ProtectedScope doc id entry)
    (protectedScope_closed doc id entry) s state m s.locals s.heap s.statics value state
    (fun v hv => noRoot_avoids s.heap _ v (safe v hv)) destination m
end Sem.Tv
