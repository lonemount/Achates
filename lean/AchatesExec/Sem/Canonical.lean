import AchatesExec.Sem.Ir

namespace Sem.Ir
namespace Canonical

/-- IR §9 rule 3: UTF-8 scalars, quotation/backslash escapes and lowercase control escapes. -/
def quote (s : String) : String :=
  "\"" ++ String.join (s.toList.map fun c =>
    if c == '"' then "\\\"" else if c == '\\' then "\\\\"
    else if c.toNat < 32 then
      "\\u00" ++ String.singleton ("0123456789abcdef".toList[c.toNat / 16]!) ++
        String.singleton ("0123456789abcdef".toList[c.toNat % 16]!)
    else String.singleton c) ++ "\""

inductive Text where
  | atom (text : String)
  | array (expanded : Bool) (items : List Text)
  | object (expanded : Bool) (members : List (String × Text))

def str (s : String) : Text := .atom (quote s)
def num (n : Nat) : Text := .atom (toString n)
def bool (b : Bool) : Text := .atom (if b then "true" else "false")
def obj (k : String) (xs : List (String × Text)) : Text := .object false (("k", str k) :: xs)
def arr (xs : List Text) : Text := .array false xs
def expanded (xs : List Text) : Text := .array (!xs.isEmpty) xs

mutual
  /-- IR §9 rule 5: only designated containers expand, two spaces per level. -/
  def render (indent : Nat) (v : Text) : String :=
    let spaces := String.ofList (List.replicate indent ' ')
    let childSpaces := spaces ++ "  "
    match v with
    | .atom s => s
    | .array ex xs =>
      if xs.isEmpty then "[]" else if ex then
        "[\n" ++ String.intercalate ",\n" ((renderItems (indent + 2) xs).map (childSpaces ++ ·)) ++ "\n" ++ spaces ++ "]"
      else "[" ++ String.intercalate "," (renderItems indent xs) ++ "]"
    | .object ex xs =>
      if xs.isEmpty then "{}" else if ex then
        "{\n" ++ String.intercalate ",\n" ((renderFields (indent + 2) ": " xs).map (childSpaces ++ ·)) ++ "\n" ++ spaces ++ "}"
      else "{" ++ String.intercalate "," (renderFields indent ":" xs) ++ "}"
  termination_by structural v

  def renderItems (indent : Nat) : List Text → List String
    | [] => []
    | x :: xs => render indent x :: renderItems indent xs
  termination_by structural xs => xs

  def renderFields (indent : Nat) (sep : String) : List (String × Text) → List String
    | [] => []
    | (key, value) :: xs => (quote key ++ sep ++ render indent value) :: renderFields indent sep xs
  termination_by structural xs => xs
end

def dispatch : Option String → List (String × Text)
  | none => [] | some d => [("dispatch", str d)]

mutual
  def place : Place → Text
    | .local n => obj "local" [("name", str n)]
    | .elem a i => obj "elem" [("array", place a), ("index", expr i)]
    | .field b c n => obj "field" [("base", place b), ("class", str c), ("name", str n)]
    | .static c n t => obj "static" [("class", str c), ("name", str n), ("type", str t.descriptor)]
  termination_by structural p => p

  def expr : Expr → Text
    | .const t v => obj "const" [("type", str t.descriptor), ("value", str v)]
    | .load p => obj "load" [("place", place p)]
    | .unop op a => obj "unop" [("op", str op), ("arg", expr a)]
    | .binop op a b => obj "binop" [("op", str op), ("left", expr a), ("right", expr b)]
    | .conv op a => obj "conv" [("op", str op), ("arg", expr a)]
    | .alen a => obj "alen" [("array", place a)]
    | .test c a => obj "test" [("class", str c), ("arg", expr a)]
    | .new c => obj "new" [("class", str c)]
    | .newarray t n => obj "newarray" [("type", str t.descriptor), ("length", expr n)]
    | .multianewarray t ns => obj "multianewarray" [("type", str t.descriptor), ("lengths", arr (exprs ns))]
    | .call t args d => obj "call" ([("target", str t), ("args", arr (exprs args))] ++ dispatch d)
  termination_by structural e => e

  def exprs : List Expr → List Text
    | [] => []
    | e :: es => expr e :: exprs es
  termination_by structural es => es



end

def cond : Cond → Text
  | .cmp op a b => obj "cmp" [("op", str op), ("left", expr a), ("right", expr b)]
  | .nullcmp op a => obj "nullcmp" [("op", str op), ("arg", expr a)]

mutual
  /-- IR §9 member table, including §3.3 `narrow` after `value`. -/
  def stmt : Stmt → Text
    | .assign n v narrow => obj "assign" ([("local", str n), ("value", expr v)] ++ if narrow then [("narrow", bool true)] else [])
    | .store p v => obj "store" [("place", place p), ("value", expr v)]
    | .checkDivisor e => obj "check.divisor" [("divisor", expr e)]
    | .checkNonnull p => obj "check.nonnull" [("place", place p)]
    | .checkIndex a i => obj "check.index" [("array", place a), ("index", expr i)]
    | .checkNewsize n => obj "check.newsize" [("length", expr n)]
    | .ret v => obj "return" (v.toList.map fun e => ("value", expr e))
    | .throw c => obj "throw" [("class", str c)]
    | .call t args d => obj "call" ([("target", str t), ("args", arr (exprs args))] ++ dispatch d)
    | .ite c yes no => .object true [("k", str "if"), ("cond", cond c), ("then", expanded (stmts yes)), ("else", expanded (stmts no))]
    | .switch s cs d => .object true [("k", str "switch"), ("selector", expr s),
      ("cases", expanded (cases cs)),
      ("default", expanded (stmts d))]
    | .loop id b => .object true [("k", str "loop"), ("id", num id), ("body", expanded (stmts b))]
    | .block id b => .object true [("k", str "block"), ("id", num id), ("body", expanded (stmts b))]
    | .brk t => obj "break" [("target", num t)]
    | .cont t => obj "continue" [("target", num t)]
    | .outlined n => obj "outlined" [("outline", num n)]

  termination_by structural s => s


  def stmts : List Stmt → List Text
    | [] => []
    | s :: ss => stmt s :: stmts ss
  termination_by structural ss => ss

  def cases : List (List String × List Stmt) → List Text
    | [] => []
    | (keys, body) :: rest =>
      .object true [("keys", arr (keys.map str)), ("body", expanded (stmts body))] :: cases rest
  termination_by structural cs => cs
end

def param (p : Param) : Text := .object false
  ([("name", str p.name), ("type", str p.ty.descriptor), ("nullable", bool p.nullable), ("unsigned", bool p.unsigned)] ++
    if p.kind == .marker then [("kind", str "marker")] else [])

def ret (r : Ret) : Text := .object false [("type", str r.ty.descriptor), ("nullable", bool r.nullable), ("unsigned", bool r.unsigned)]

def method : MethodRecord → Text
  | .lifted m => .object true ([("id", str m.id), ("params", expanded (m.params.map param)), ("ret", ret m.ret),
      ("locals", expanded (m.locals.map fun l => .object false [("name", str l.name), ("type", str l.ty.descriptor)])),
      ("body", expanded (m.body.map stmt))] ++
      if m.outlines.isEmpty then [] else [("outlines", expanded (m.outlines.map fun o => .object true [("id", num o.id), ("body", expanded (o.body.map stmt))]))])
  | .refused id rs => .object true [("id", str id), ("refused", expanded (rs.map fun r => .object false
      ([("code", str r.code)] ++ r.detail.toList.map fun d => ("detail", str d))))]

def cls (c : Class) : Text := .object true
  ([("name", str c.name), ("kind", str c.kind), ("super", str c.super),
    ("fields", expanded (c.fields.map fun f => .object false [("name", str f.name), ("type", str f.ty.descriptor),
      ("final", bool f.isFinal), ("nullable", bool f.nullable), ("unsigned", bool f.unsigned)]))] ++
    match c.sealed with | none => [] | some ps => [("sealed", bool true), ("permitted", arr (ps.map str))])

def constant : Constant → Text
  | .scalar c n t v => .object false [("class", str c), ("name", str n), ("type", str t.descriptor), ("value", str v)]
  | .array c n t root nodes => .object false [("class", str c), ("name", str n), ("type", str t.descriptor),
      ("root", num root), ("arrays", arr (nodes.map fun a => .object false [("id", num a.id),
        ("type", str a.ty.descriptor), ("elements", arr (a.elements.map fun | .scalar s => str s | .ref n => num n))]))]

end Canonical

/-- IR §9's canonical bytes projected by deleting `compiler`, `line`, `at`.
The schema is constant, optional empty members are absent, and array order is retained. -/
def canonical (d : Doc) : String :=
  Canonical.render 0 (.object true ([("schema", Canonical.str "achates-ir/0.1"),
    ("methods", .array true (d.methods.map Canonical.method))] ++
    (if d.classes.isEmpty then [] else [("classes", .array true (d.classes.map Canonical.cls))]) ++
    (if d.constants.isEmpty then [] else [("constants", Canonical.arr (d.constants.map Canonical.constant))]))) ++ "\n"

end Sem.Ir
