import Init

/-!
The data of `achates-ir/0.1` (IR sections 1–3). Only `compiler`, `line`, `at`, and
constant `schema` are omitted (design note m12-t1 §1). Unsupported field descriptors
remain data. Generated `Ir.lean` declares `Ir.doc : Sem.Ir.Doc` and, separately,
`Ir.sha256 : String`, the digest of the full canonical IR, including its metadata;
`Ir.canonical` below prints the projection, rather than bytes to hash.
-/
namespace Sem

/-- IR §1 descriptor types. `other` preserves unsupported field/marker descriptors. -/
inductive Ty where
  | I | J | Z | B | S | C | V
  | arr (elem : Ty)
  | cls (name : String)
  | other (descriptor : String)
  deriving Repr, BEq, DecidableEq, Inhabited

/-- IR §1: class names in descriptors use slashes, records use binary names. -/
def Ty.descriptor : Ty → String
  | .I => "I" | .J => "J" | .Z => "Z" | .B => "B" | .S => "S" | .C => "C" | .V => "V"
  | .arr t => "[" ++ t.descriptor
  | .cls n => "L" ++ n.replace "." "/" ++ ";"
  | .other s => s

namespace Ir

/-- IR §2.3: a marker has a declaration, but no argument or local value. -/
inductive ParamKind where
  | ordinary | marker
  deriving Repr, BEq, Inhabited

structure Param where
  name : String
  ty : Ty
  nullable : Bool := false
  unsigned : Bool := false
  kind : ParamKind := .ordinary
  deriving Repr, BEq, Inhabited

structure Ret where
  ty : Ty := .V
  nullable : Bool := false
  unsigned : Bool := false
  deriving Repr, BEq, Inhabited

structure Local where
  name : String
  ty : Ty
  deriving Repr, BEq, Inhabited

mutual
  /-- IR §3.1. The validator restricts element arrays and field bases to locals. -/
  inductive Place where
    | local (name : String)
    | elem (array : Place) (index : Expr)
    | field (base : Place) (cls name : String)
    | static (cls name : String) (ty : Ty)
    deriving Inhabited

  /-- IR §3.2 and §3.3 assignment values. Effectful constructors are rejected by
  the pure evaluator, and interpreted only at the whole-assignment boundary. -/
  inductive Expr where
    | const (ty : Ty) (value : String)
    | load (place : Place)
    | unop (op : String) (arg : Expr)
    | binop (op : String) (left right : Expr)
    | conv (op : String) (arg : Expr)
    | alen (array : Place)
    | test (cls : String) (arg : Expr)
    | new (cls : String)
    | newarray (ty : Ty) (length : Expr)
    | multianewarray (ty : Ty) (lengths : List Expr)
    | call (target : String) (args : List Expr) (dispatch : Option String := none)
    deriving Inhabited
end

inductive Cond where
  | cmp (op : String) (left right : Expr)
  | nullcmp (op : String) (arg : Expr)
  deriving Inhabited

/-- IR §3.3; case keys retain their canonical signed decimal strings. -/
inductive Stmt where
  | assign (name : String) (value : Expr) (narrow : Bool := false)
  | store (place : Place) (value : Expr)
  | checkDivisor (divisor : Expr)
  | checkNonnull (place : Place)
  | checkIndex (array : Place) (index : Expr)
  | checkNewsize (length : Expr)
  | ret (value : Option Expr := none)
  | throw (cls : String)
  | call (target : String) (args : List Expr) (dispatch : Option String := none)
  | ite (cond : Cond) (yes no : List Stmt)
  | switch (selector : Expr) (cases : List (List String × List Stmt)) (default : List Stmt)
  | loop (id : Nat) (body : List Stmt)
  | block (id : Nat) (body : List Stmt)
  | brk (target : Nat)
  | cont (target : Nat)
  | outlined (outline : Nat)
  deriving Inhabited

structure Outline where
  id : Nat
  body : List Stmt
  deriving Inhabited

structure Method where
  id : String
  params : List Param := []
  ret : Ret := {}
  locals : List Local := []
  body : List Stmt := []
  outlines : List Outline := []
  deriving Inhabited

structure Reason where
  code : String
  detail : Option String := none
  deriving Repr, BEq, Inhabited

inductive MethodRecord where
  | lifted (method : Method)
  | refused (id : String) (reasons : List Reason)
  deriving Inhabited

structure Field where
  name : String
  ty : Ty
  isFinal : Bool := false
  nullable : Bool := false
  unsigned : Bool := false
  deriving Repr, BEq, Inhabited

structure Class where
  name : String
  kind : String := "final"
  super : String := "java.lang.Object"
  fields : List Field := []
  /-- `some permitted` represents the pair `sealed: true`, `permitted`. -/
  sealed : Option (List String) := none
  deriving Repr, BEq, Inhabited

inductive ConstantElem where
  | scalar (value : String)
  | ref (id : Nat)
  deriving Repr, BEq, Inhabited

structure ConstantArray where
  id : Nat
  ty : Ty
  elements : List ConstantElem
  deriving Repr, BEq, Inhabited

inductive Constant where
  | scalar (cls name : String) (ty : Ty) (value : String)
  | array (cls name : String) (ty : Ty) (root : Nat) (arrays : List ConstantArray)
  deriving Repr, BEq, Inhabited

/-- IR §2.1. Array order is document order; the validator establishes canonical ordering. -/
structure Doc where
  methods : List MethodRecord := []
  classes : List Class := []
  constants : List Constant := []
  deriving Inhabited

end Ir
end Sem
