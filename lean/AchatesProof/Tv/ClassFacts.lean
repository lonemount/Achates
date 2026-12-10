import AchatesProof.Tv.ClassSegments
import AchatesProof.Tv.ValueLayout
import AchatesExec.Sem
import AchatesExec.Sem.Exec
import AchatesProof.Tv.DocumentFacts
import AchatesProof.Tv.SourceSelect
import AchatesProof.Tv.ExpectedWords
import AchatesProof.Tv.PreparedClassWords
import AchatesProof.Tv.PreparedClassChain
import AchatesProof.Tv.PreparedClassNames
import AchatesProof.Tv.PreparedClassType
import AchatesProof.Tv.PreparedTreeRoot
import AchatesProof.Tv.PreparedVariants
import AchatesProof.Tv.PreparedVariantClass
import AchatesProof.Tv.PreparedNodeMembership
import AchatesProof.Tv.PreparedSubclass
import AchatesProof.Tv.PreparedFields
import AchatesProof.Tv.PreparedException
import AchatesProof.Tv.SourcePredicate

/-! Registered writer sources use named first-match selections and bounded
predicate facts. The legacy index remains for unscheduled handwritten inputs. -/
namespace AchatesProof.Tv.ClassFacts
open Lean Meta

/-- First-match selection, including documents with duplicate ids. The
position and the two reduction facts replace a chain carrying list tails. -/
theorem find_at (records : List Sem.Ir.Class) (id : String) (k : Nat)
    (record : Sem.Ir.Class) (located : records[k]? = some record)
    (before : (records.take k).all (fun r => r.name != id) = true)
    (same : record.name = id) : records.find? (fun r => r.name == id) = some record := by
  induction k generalizing records with
  | zero =>
    cases records with
    | nil => simp at located
    | cons head rest =>
      simp only [List.getElem?_cons_zero, Option.some.injEq] at located
      subst head
      simp [same]
  | succ k ih =>
    cases records with
    | nil => simp at located
    | cons head rest =>
      simp only [List.take_succ_cons, List.all_cons, Bool.and_eq_true] at before
      simp only [List.getElem?_cons_succ] at located
      have different : (head.name == id) = false := by simpa using before.1
      simp only [List.find?, different]

      exact ih rest located before.2

theorem find_at_index (doc : Sem.Ir.Doc) (id : String) (records : List Sem.Ir.Class)
    (k : Nat) (record : Sem.Ir.Class) (indexed : doc.classes = records)
    (located : records[k]? = some record)
    (before : (records.take k).all (fun r => r.name != id) = true)
    (same : record.name = id) : Sem.findClass doc id = some record := by
  unfold Sem.findClass
  rw [indexed]
  exact find_at records id k record located before same

theorem find_absent_index (doc : Sem.Ir.Doc) (id : String) (records : List Sem.Ir.Class)
    (indexed : doc.classes = records) (absent : records.all (fun r => r.name != id) = true) :
    Sem.findClass doc id = none := by
  unfold Sem.findClass
  rw [indexed, List.find?_eq_none]
  intro record member
  have different := List.all_eq_true.mp absent record member
  simpa using different

/-- Character-list equality gives the exact same String comparison,
without repeatedly constructing UTF-8 byte arrays in closed reductions. -/
theorem ofList_bne (a b : List Char) : (String.ofList a != String.ofList b) = (a != b) := by
  apply Bool.eq_iff_iff.mpr
  simp only [bne_iff_ne, ne_eq]
  constructor
  · intro h same
    exact h (congrArg String.ofList same)
  · intro h same
    exact h (String.ofList_injective same)

theorem before_ids (records : List Sem.Ir.Class) (ids : List (List Char))
    (id : String) (chars : List Char) (k : Nat)
    (indexed : records.map (·.name) = ids.map String.ofList)
    (encoding : id = String.ofList chars)
    (different : (ids.take k).all (fun s => s != chars) = true) :
    (records.take k).all (fun r => r.name != id) = true := by
  have converted : ((ids.map String.ofList).take k).all (fun s => s != id) = true := by
    rw [← List.map_take,List.all_map,encoding]
    simpa only [Function.comp_def,ofList_bne] using different
  rw [← indexed,← List.map_take,List.all_map] at converted
  exact converted

theorem absent_ids (records : List Sem.Ir.Class) (ids : List (List Char))
    (id : String) (chars : List Char)
    (indexed : records.map (·.name) = ids.map String.ofList)
    (encoding : id = String.ofList chars)
    (different : ids.all (fun s => s != chars) = true) :
    records.all (fun r => r.name != id) = true := by
  have converted : (ids.map String.ofList).all (fun s => s != id) = true := by
    rw [List.all_map,encoding]
    simpa only [Function.comp_def,ofList_bne] using different
  rw [← indexed,List.all_map] at converted
  exact converted

theorem chain_root (doc : Sem.Ir.Doc) (n : Nat) (name : String)
    (root : (name == "java.lang.Object" || name == "java.lang.Record") = true) :
    Sem.classChain.go doc (n + 1) name = some [] := by
  simp [Sem.classChain.go, root]

theorem chain_step (doc : Sem.Ir.Doc) (n : Nat) (name : String)
    (c : Sem.Ir.Class) (rest : Option (List Sem.Ir.Class))
    (root : (name == "java.lang.Object" || name == "java.lang.Record") = false)
    (found : Sem.findClass doc name = some c)
    (tail : Sem.classChain.go doc n c.super = rest) :
    Sem.classChain.go doc (n + 1) name = rest.map (c :: ·) := by
  simp only [Sem.classChain.go, root, Bool.false_eq_true, ↓reduceIte, found, bind, Option.bind_some, tail]
  cases rest <;> rfl

theorem chain_missing (doc : Sem.Ir.Doc) (n : Nat) (name : String)
    (root : (name == "java.lang.Object" || name == "java.lang.Record") = false)
    (found : Sem.findClass doc name = none) :
    Sem.classChain.go doc (n + 1) name = none := by
  simp [Sem.classChain.go, root, found]

theorem plain_supers (doc : Sem.Ir.Doc) (c : Sem.Ir.Class) (supers : List (List Char))
    (column : doc.classes.map (·.super) = supers.map String.ofList)
    (chars : List Char) (encoding : c.name = String.ofList chars) :
    Sem.plainClass doc c =
      ((c.kind == "final" && (c.super == "java.lang.Object" || c.super == "java.lang.Record")) ||
       (c.kind == "class" && c.super == "java.lang.Object" && supers.all (· != chars))) := by
  have same : doc.classes.any (·.super == c.name) = (supers.map String.ofList).any (· == c.name) := by
    rw [← column, List.any_map]
    rfl
  unfold Sem.plainClass
  rw [same, encoding, List.any_map]
  have distinct (a b : List Char) : (!(String.ofList a == String.ofList b)) = (a != b) := ofList_bne a b
  simp only [Function.comp_def, List.not_any_eq_all_not, distinct]

theorem all_supers (doc : Sem.Ir.Doc) (name : String) (supers : List (List Char))
    (column : doc.classes.map (·.super) = supers.map String.ofList)
    (chars : List Char) (encoding : name = String.ofList chars) :
    doc.classes.all (fun c => c.super != name) = supers.all (· != chars) := by
  have same : doc.classes.all (fun c => c.super != name) = (supers.map String.ofList).all (· != name) := by
    rw [← column, List.all_map]
    rfl
  rw [same, encoding, List.all_map]
  simp only [Function.comp_def, ofList_bne]

theorem plain_children (doc : Sem.Ir.Doc) (c : Sem.Ir.Class) (children : Bool)
    (checked : doc.classes.any (PreparedClassWords.superPredicate c.name) = children) :
    Sem.plainClass doc c =
      ((c.kind == "final" && (c.super == "java.lang.Object" || c.super == "java.lang.Record")) ||
       (c.kind == "class" && c.super == "java.lang.Object" && !children)) := by
  unfold Sem.plainClass
  rw [show doc.classes.any (fun d => d.super == c.name) = children from checked]

theorem all_supers_children (doc : Sem.Ir.Doc) (name : String) (children : Bool)
    (checked : doc.classes.any (PreparedClassWords.superPredicate name) = children) :
    doc.classes.all (fun c => c.super != name) = !children := by
  rw [← checked, List.not_any_eq_all_not]
  rfl

theorem fields_selected (doc : Sem.Ir.Doc) (name : String)
    (chain : Option (List Sem.Ir.Class)) (selected : Sem.classChain doc name = chain) :
    Sem.fieldsOf doc name = chain.map (fun cs => cs.flatMap fun c =>
      c.fields.map fun f => ((c.name, f.name), f)) := by
  unfold Sem.fieldsOf
  rw [selected]
  cases chain <;> rfl

theorem subclass_missing (doc : Sem.Ir.Doc) (actual expected : String)
    (selected : Sem.findClass doc expected = none) : Sem.subclass doc actual expected = none := by
  unfold Sem.subclass
  rw [selected]
  rfl

theorem subclass_selected (doc : Sem.Ir.Doc) (actual expected : String)
    (found : Option Sem.Ir.Class) (chain : Option (List Sem.Ir.Class))
    (selected : Sem.findClass doc expected = found)
    (parents : Sem.classChain doc actual = chain) :
    Sem.subclass doc actual expected = (found.bind fun _ =>
      match chain with
      | some cs => some (cs.any (fun c => c.name == expected))
      | none => Sem.subclassPrefix doc expected (doc.classes.length + 1) actual) := by
  unfold Sem.subclass
  rw [selected]
  cases found <;> simp only [bind, Option.bind_none, Option.bind_some]
  rw [parents]
  cases chain <;> rfl

theorem bridge_array (doc : Sem.Ir.Doc) (n : Nat) (ty : Sem.Ty) :
    Sem.bridgeTy.go doc (n + 1) (.arr ty) = (Sem.bridgeTy.go doc n ty).map Bridge.Ty.arr := by rfl

theorem bridge_class (doc : Sem.Ir.Doc) (n : Nat) (name : String) :
    Sem.bridgeTy.go doc (n + 1) (.cls name) = (do
      let c ← Sem.findClass doc name
      match c.«sealed» with
      | some _ => do
        let vs ← Sem.variants doc name
        let tys ← vs.mapM fun v => do return (v, ← Sem.bridgeTy.go doc n (.cls v))
        return .node name tys
      | none => do
        let fs ← Sem.fieldsOf doc name
        let fs ← fs.mapM fun (_, f) => do return (f.name, ← Sem.bridgeTy.go doc n f.ty)
        return .obj name fs) := by rfl

theorem variants_step (doc : Sem.Ir.Doc) (n : Nat) (name : String) :
    Sem.variants.go doc (n + 1) name = (do
      let c ← Sem.findClass doc name
      match c.sealed with
      | none => if c.kind == "final" then some [name] else none
      | some children => do
        let parts ← children.mapM (Sem.variants.go doc n)
        return parts.flatten) := by rfl

theorem class_type_step (doc : Sem.Ir.Doc) (n : Nat) (valueOnly : Bool) (name : String) :
    Sem.classTypeAt doc (n + 1) valueOnly name =
      (if !Sem.className name then false else
      match Sem.findClass doc name with
      | none => false
      | some c => match c.sealed with
        | some _ => match Sem.treeRoot doc name with
          | none => false
          | some root => match Sem.variants doc root.name, Sem.variants doc name with
            | some allVariants, some vs =>
              let nodes := doc.classes.filter fun d =>
                d.name == root.name || ((Sem.classChain doc d.name).getD []).any (·.name == root.name)
              nodes.all (fun d => d.sealed.isNone || d.fields.isEmpty) &&
                allVariants.all (Sem.classTypeAt doc n false) &&
                (!valueOnly || vs.all (Sem.classTypeAt doc n true))
            | _, _ => false
        | none => (Sem.plainClass doc c || Sem.variantClass doc c) && c.fields.all fun f =>
            (!valueOnly || f.isFinal) && match f.ty with
            | .I | .J | .Z | .B | .S | .C => true
            | .arr t => !valueOnly && (Sem.Ty.arr t).arrayShape.isSome
            | .cls child => Sem.classTypeAt doc n valueOnly child
            | _ => false) := by rfl

theorem class_type_bad_name (doc : Sem.Ir.Doc) (n : Nat) (valueOnly : Bool) (name : String)
    (bad : Sem.className name = false) : Sem.classTypeAt doc (n + 1) valueOnly name = false := by
  simp only [Sem.classTypeAt, bad, Bool.not_false, ite_true]

theorem class_type_missing (doc : Sem.Ir.Doc) (n : Nat) (valueOnly : Bool) (name : String)
    (valid : Sem.className name = true) (selected : Sem.findClass doc name = none) :
    Sem.classTypeAt doc (n + 1) valueOnly name = false := by
  simp only [Sem.classTypeAt, valid, Bool.not_true, Bool.false_eq_true, ite_false, selected]

theorem class_type_plain (doc : Sem.Ir.Doc) (n : Nat) (valueOnly : Bool) (name : String)
    (c : Sem.Ir.Class) (valid : Sem.className name = true)
    (selected : Sem.findClass doc name = some c) (plain : c.sealed = none) :
    Sem.classTypeAt doc (n + 1) valueOnly name =
      ((Sem.plainClass doc c || Sem.variantClass doc c) && c.fields.all fun f =>
        (!valueOnly || f.isFinal) && match f.ty with
        | .I | .J | .Z | .B | .S | .C => true
        | .arr t => !valueOnly && (Sem.Ty.arr t).arrayShape.isSome
        | .cls child => Sem.classTypeAt doc n valueOnly child
        | _ => false) := by
  simp only [Sem.classTypeAt, valid, Bool.not_true, Bool.false_eq_true, ite_false, selected, plain]
  rfl

theorem class_type_tree (doc : Sem.Ir.Doc) (n : Nat) (valueOnly : Bool) (name : String)
    (c : Sem.Ir.Class) (children : List String) (valid : Sem.className name = true)
    (selected : Sem.findClass doc name = some c) (tree : c.sealed = some children) :
    Sem.classTypeAt doc (n + 1) valueOnly name =
      (match Sem.treeRoot doc name with
      | none => false
      | some root => match Sem.variants doc root.name, Sem.variants doc name with
        | some allVariants, some vs =>
          let nodes := doc.classes.filter fun d =>
            d.name == root.name || ((Sem.classChain doc d.name).getD []).any (·.name == root.name)
          nodes.all (fun d => d.sealed.isNone || d.fields.isEmpty) &&
            allVariants.all (Sem.classTypeAt doc n false) &&
            (!valueOnly || vs.all (Sem.classTypeAt doc n true))
        | _, _ => false) := by
  simp only [Sem.classTypeAt, valid, Bool.not_true, Bool.false_eq_true, ite_false, selected, tree]
  rfl

/-- Record-local field guard for every node kept by a prepared tree filter. -/
def nodeFields (c : Sem.Ir.Class) : Bool := c.sealed.isNone || c.fields.isEmpty

def treeNodes (doc : Sem.Ir.Doc) (root : Sem.Ir.Class) : List Sem.Ir.Class :=
  doc.classes.filter fun d =>
    d.name == root.name || ((Sem.classChain doc d.name).getD []).any (·.name == root.name)

def nodePredicate (doc : Sem.Ir.Doc) (name : String) (c : Sem.Ir.Class) : Bool :=
  c.name == name || ((Sem.classChain doc c.name).getD []).any (·.name == name)

theorem node_member (doc : Sem.Ir.Doc) (target : String) (c : Sem.Ir.Class)
    (chain : Option (List Sem.Ir.Class)) (member own value : Bool)
    (selected : Sem.classChain doc c.name = chain)
    (inside : PreparedNodeMembership.contains target chain = member)
    (same : (c.name == target) = own) (checked : (own || member) = value) :
    nodePredicate doc target c = value := by
  change (c.name == target || PreparedNodeMembership.contains target (Sem.classChain doc c.name)) = value
  rw [selected, inside, same, checked]

theorem tree_nodes_filter (doc : Sem.Ir.Doc) (root : Sem.Ir.Class) (name : String)
    (same : root.name = name) (kept : List Sem.Ir.Class)
    (checked : doc.classes.filter (nodePredicate doc name) = kept) :
    treeNodes doc root = kept := by
  change doc.classes.filter (nodePredicate doc root.name) = kept
  rw [same]
  exact checked

theorem class_type_tree_ready (doc : Sem.Ir.Doc) (n : Nat) (valueOnly : Bool) (name : String)
    (c root : Sem.Ir.Class) (children allVariants vs : List String) (nodes : List Sem.Ir.Class)
    (valid : Sem.className name = true) (selected : Sem.findClass doc name = some c)
    (tree : c.sealed = some children) (parent : Sem.treeRoot doc name = some root)
    (all : Sem.variants doc root.name = some allVariants) (own : Sem.variants doc name = some vs)
    (kept : treeNodes doc root = nodes) :
    Sem.classTypeAt doc (n + 1) valueOnly name =
      (nodes.all (fun d => d.sealed.isNone || d.fields.isEmpty) &&
        allVariants.all (Sem.classTypeAt doc n false) &&
        (!valueOnly || vs.all (Sem.classTypeAt doc n true))) := by
  rw [class_type_tree doc n valueOnly name c children valid selected tree]
  simp only [parent, all, own]
  change ((treeNodes doc root).all _ && _ && _) = _
  rw [kept]

/-- Names whose root query keeps this record, including the record itself. -/
def nodeNames (doc : Sem.Ir.Doc) (c : Sem.Ir.Class) : List String :=
  c.name :: ((Sem.classChain doc c.name).getD []).map (·.name)

theorem node_names_selected (doc : Sem.Ir.Doc) (c : Sem.Ir.Class)
    (chain : Option (List Sem.Ir.Class)) (selected : Sem.classChain doc c.name = chain) :
    nodeNames doc c = c.name :: (chain.getD []).map (·.name) := by
  simp only [nodeNames, selected]

theorem node_predicate (doc : Sem.Ir.Doc) (c : Sem.Ir.Class) (name : String) :
    (c.name == name || ((Sem.classChain doc c.name).getD []).any (·.name == name)) =
      (nodeNames doc c).contains name := by
  apply Bool.eq_iff_iff.mpr
  simp only [Bool.or_eq_true, beq_iff_eq, List.any_eq_true, List.contains_iff_mem,
    nodeNames, List.mem_cons, List.mem_map]
  constructor
  · rintro (same | ⟨p, member, same⟩)
    · exact Or.inl same.symm
    · exact Or.inr ⟨p,member,same⟩
  · rintro (same | ⟨p, member, same⟩)
    · exact Or.inl same.symm
    · exact Or.inr ⟨p,member,same⟩

theorem names_contains_chars (keys : List (List Char)) (key : List Char) :
    (keys.map String.ofList).contains (String.ofList key) = keys.contains key := by
  induction keys with
  | nil => rfl
  | cons head tail ih =>
    simp only [List.map_cons, List.contains_cons, ih]
    congr 1
    apply Bool.eq_iff_iff.mpr
    simp only [beq_iff_eq]
    exact ⟨String.ofList_injective, congrArg String.ofList⟩

def pickNodes : List Sem.Ir.Class → List (List (List Char)) → List Char → List Sem.Ir.Class
  | row :: rows, keys :: columns, key =>
    if keys.contains key then row :: pickNodes rows columns key else pickNodes rows columns key
  | _, _, _ => []

theorem node_column_cons (doc : Sem.Ir.Doc) (c : Sem.Ir.Class) (rows : List Sem.Ir.Class)
    (keys : List (List Char)) (columns : List (List (List Char)))
    (head : nodeNames doc c = keys.map String.ofList)
    (tail : rows.map (nodeNames doc) = columns.map (List.map String.ofList)) :
    (c :: rows).map (nodeNames doc) = (keys :: columns).map (List.map String.ofList) := by
  simp only [List.map_cons,head,tail]

theorem filter_node_keys (doc : Sem.Ir.Doc) (rows : List Sem.Ir.Class)
    (columns : List (List (List Char))) (name : String) (key : List Char)
    (indexed : rows.map (nodeNames doc) = columns.map (List.map String.ofList))
    (encoding : name = String.ofList key) :
    rows.filter (fun c => c.name == name || ((Sem.classChain doc c.name).getD []).any (·.name == name)) =
      pickNodes rows columns key := by
  subst encoding
  induction rows generalizing columns with
  | nil => cases columns <;> rfl
  | cons c rows ih =>
    cases columns with
    | nil => simp at indexed
    | cons keys columns =>
      simp only [List.map_cons, List.cons.injEq] at indexed
      rw [List.filter_cons, ih columns indexed.2]
      simp only [node_predicate, indexed.1, names_contains_chars, pickNodes]

theorem tree_nodes_keys (doc : Sem.Ir.Doc) (root : Sem.Ir.Class)
    (rows : List Sem.Ir.Class) (columns : List (List (List Char)))
    (key : List Char) (kept : List Sem.Ir.Class) (table : doc.classes = rows)
    (indexed : doc.classes.map (nodeNames doc) = columns.map (List.map String.ofList))
    (encoding : root.name = String.ofList key) (picked : pickNodes rows columns key = kept) :
    treeNodes doc root = kept := by
  unfold treeNodes
  rw [table,filter_node_keys doc rows columns root.name key (table ▸ indexed) encoding,picked]

/-- A necessary recursive dependency of a positive class-typing result. -/
def ClassDependency (doc : Sem.Ir.Doc) (source target : Bool × String) : Prop :=
  ∀ n, Sem.classTypeAt doc (n + 1) source.1 source.2 = true →
    Sem.classTypeAt doc n target.1 target.2 = true

theorem field_dependency (doc : Sem.Ir.Doc) (mode : Bool) (name : String)
    (c : Sem.Ir.Class) (k : Nat) (f : Sem.Ir.Field) (child : String)
    (valid : Sem.className name = true) (selected : Sem.findClass doc name = some c)
    (plain : c.sealed = none) (positioned : c.fields[k]? = some f) (typed : f.ty = .cls child) :
    ClassDependency doc (mode,name) (mode,child) := by
  intro n positive
  rw [class_type_plain doc n mode name c valid selected plain] at positive
  have field := List.all_eq_true.mp (Bool.and_eq_true_iff.mp positive).2 f (List.mem_of_getElem? positioned)
  simpa only [typed] using (Bool.and_eq_true_iff.mp field).2

theorem variant_member (names : List String) (name : String)
    (inside : names.contains name = true) : name ∈ names := List.contains_iff_mem.mp inside

theorem variant_dependency (doc : Sem.Ir.Doc) (mode : Bool) (name : String)
    (c root : Sem.Ir.Class) (children allVariants vs : List String) (child : String)
    (valid : Sem.className name = true) (selected : Sem.findClass doc name = some c)
    (tree : c.sealed = some children) (parent : Sem.treeRoot doc name = some root)
    (all : Sem.variants doc root.name = some allVariants) (own : Sem.variants doc name = some vs)
    (member : child ∈ allVariants) : ClassDependency doc (mode,name) (false,child) := by
  intro n positive
  rw [class_type_tree doc n mode name c children valid selected tree] at positive
  simp only [parent, all, own] at positive
  exact List.all_eq_true.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp positive).1).2 child member

theorem value_variant_dependency (doc : Sem.Ir.Doc) (name : String)
    (c root : Sem.Ir.Class) (children allVariants vs : List String) (child : String)
    (valid : Sem.className name = true) (selected : Sem.findClass doc name = some c)
    (tree : c.sealed = some children) (parent : Sem.treeRoot doc name = some root)
    (all : Sem.variants doc root.name = some allVariants) (own : Sem.variants doc name = some vs)
    (member : child ∈ vs) : ClassDependency doc (true,name) (true,child) := by
  intro n positive
  rw [class_type_tree doc n true name c children valid selected tree] at positive
  simp only [parent, all, own, Bool.not_true, Bool.false_or] at positive
  exact List.all_eq_true.mp (Bool.and_eq_true_iff.mp positive).2 child member

def BadWitness (doc : Sem.Ir.Doc) (bad : List (Bool × String)) (source : Bool × String) : Prop :=
  ∃ target, target ∈ bad ∧ ClassDependency doc source target

def ClosedBad (doc : Sem.Ir.Doc) (bad todo : List (Bool × String)) : Prop :=
  ∀ source, source ∈ todo → BadWitness doc bad source

theorem bad_witness (doc : Sem.Ir.Doc) (bad : List (Bool × String)) (source target : Bool × String)
    (member : target ∈ bad) (dependency : ClassDependency doc source target) : BadWitness doc bad source :=
  ⟨target,member,dependency⟩

theorem closed_bad_nil (doc : Sem.Ir.Doc) (bad : List (Bool × String)) : ClosedBad doc bad [] := by
  intro source member
  cases member

theorem closed_bad_cons (doc : Sem.Ir.Doc) (bad : List (Bool × String))
    (source : Bool × String) (rest : List (Bool × String))
    (head : BadWitness doc bad source) (tail : ClosedBad doc bad rest) : ClosedBad doc bad (source :: rest) := by
  intro key member
  rcases List.mem_cons.mp member with same | member
  · subst key; exact head
  · exact tail key member

/-- A finite closed dependency set has no positive result at any fuel.
The induction follows the actual necessary edge; no document bound is changed. -/
theorem class_bad_at (doc : Sem.Ir.Doc) (bad : List (Bool × String))
    (closed : ClosedBad doc bad bad) (n : Nat) (source : Bool × String) (member : source ∈ bad) :
    Sem.classTypeAt doc n source.1 source.2 = false := by
  induction n generalizing source with
  | zero => rfl
  | succ n ih =>
    obtain ⟨target,inside,dependency⟩ := closed source member
    cases result : Sem.classTypeAt doc (n + 1) source.1 source.2 with
    | false => rfl
    | true =>
      have positive := dependency n result
      rw [ih target inside] at positive
      cases positive

theorem accepts_null_class (doc : Sem.Ir.Doc) (heap : Sem.Heap) (name : String)
    (found : Option Sem.Ir.Class) (selected : Sem.findClass doc name = found) :
    Sem.accepts doc heap (.cls name) (.ref none) =
      (if found.isNone then false else true) := by
  change (if (Sem.findClass doc name).isNone then false else true) = _
  rw [selected]

theorem guarded_selected (doc : Sem.Ir.Doc) (name : String) (found : Option Sem.Ir.Class)
    (selected : Sem.findClass doc name = found) :
    Sem.Tv.valueClassGuarded doc name = found.any (fun c =>
      if c.sealed.isNone && c.fields.all Sem.Tv.valueFieldCandidate then Sem.valueClass doc name else false) := by
  cases actual : Sem.findClass doc name with
  | none =>
    have same : found = none := selected.symm.trans actual
    subst found
    simp [Sem.Tv.valueClassGuarded, actual]
  | some c =>
    have same : found = some c := selected.symm.trans actual
    subst found
    simp [Sem.Tv.valueClassGuarded, actual]

/-- A necessary, record-only gate for an unsealed immutable class. -/
def valueCandidate (c : Sem.Ir.Class) : Bool :=
  c.sealed.isNone && c.fields.all Sem.Tv.valueFieldCandidate &&
    (c.kind == "final" || (c.kind == "class" && c.super == "java.lang.Object"))

def notValueCandidate (c : Sem.Ir.Class) : Bool := !valueCandidate c

theorem guarded_false_of_candidate (doc : Sem.Ir.Doc) (name : String) (c : Sem.Ir.Class)
    (selected : Sem.findClass doc name = some c) (bad : valueCandidate c = false) :
    Sem.Tv.valueClassGuarded doc name = false := by
  rw [guarded_selected doc name (some c) selected]
  change (if c.sealed.isNone && c.fields.all Sem.Tv.valueFieldCandidate then Sem.valueClass doc name else false) = false
  split
  next guard =>
    have kind : (c.kind == "final" || (c.kind == "class" && c.super == "java.lang.Object")) = false := by
      simpa only [valueCandidate,guard,Bool.true_and] using bad
    have noFinal : (c.kind == "final") = false := (Bool.or_eq_false_iff.mp kind).1
    have noPlain : (c.kind == "class" && c.super == "java.lang.Object") = false := (Bool.or_eq_false_iff.mp kind).2
    have plain : Sem.plainClass doc c = false := by
      unfold Sem.plainClass
      rw [noFinal]
      simp only [Bool.false_and,Bool.false_or]
      rw [noPlain]
      rfl
    have variant : Sem.variantClass doc c = false := by
      unfold Sem.variantClass
      rw [noFinal]
      rfl
    have unsealed : c.sealed = none := by
      cases h : c.sealed <;> simp_all
    unfold Sem.valueClass
    rw [selected]
    change (Sem.classTypeAt doc (doc.classes.length + 1) true name && c.sealed.isNone) = false
    rw [class_type_step]
    split <;> simp [selected,unsealed,plain,variant]
  next => rfl

theorem guarded_all_bad (doc : Sem.Ir.Doc)
    (checked : doc.classes.all (fun c => !valueCandidate c) = true) (name : String) :
    Sem.Tv.valueClassGuarded doc name = false := by
  cases selected : Sem.findClass doc name with
  | none => simp [Sem.Tv.valueClassGuarded,selected]
  | some c =>
    have member := (Sem.Tv.findClass_record doc name c selected).1
    have bad : valueCandidate c = false := by
      simpa using List.all_eq_true.mp checked c member
    exact guarded_false_of_candidate doc name c selected bad

theorem no_values_all_bad (doc : Sem.Ir.Doc)
    (checked : doc.classes.all (fun c => !valueCandidate c) = true) :
    Sem.Tv.noValueClassesGuarded doc = true := by
  unfold Sem.Tv.noValueClassesGuarded
  apply List.all_eq_true.mpr
  intro c _
  simp [guarded_all_bad doc checked c.name]

theorem layout_all_bad (doc : Sem.Ir.Doc)
    (checked : doc.classes.all (fun c => !valueCandidate c) = true) :
    Sem.Tv.valueLayoutGuarded doc = true := by
  unfold Sem.Tv.valueLayoutGuarded
  apply List.all_eq_true.mpr
  intro c _
  simp [guarded_all_bad doc checked c.name]

universe u

theorem choose_true {α : Sort u} (p : Prop) [Decidable p] (yes no : α)
    (checked : decide p = true) : (if p then yes else no) = yes := by
  exact ite_eq_left (of_decide_eq_true checked)

theorem choose_false {α : Sort u} (p : Prop) [Decidable p] (yes no : α)
    (checked : decide p = false) : (if p then yes else no) = no := by
  exact ite_eq_right (of_decide_eq_false checked)

theorem all_true_cons {α : Type u} (head : α) (tail : List α) (p : α → Bool) (result : Bool)
    (checked : p head = true) (rest : tail.all p = result) : (head :: tail).all p = result := by
  simp only [List.all_cons,checked,Bool.true_and,rest]

theorem all_false_cons {α : Type u} (head : α) (tail : List α) (p : α → Bool)
    (checked : p head = false) : (head :: tail).all p = false := by
  simp only [List.all_cons,checked,Bool.false_and]

theorem option_bind_some {α β : Type u} (value : α) (f : α → Option β) :
    (some value >>= f) = f value := by rfl

theorem option_bind_none {α β : Type u} (f : α → Option β) :
    (none >>= f) = none := by rfl

theorem option_any_some {α : Type u} (value : α) (p : α → Bool) :
    (some value).any p = p value := by rfl

theorem option_any_none {α : Type u} (p : α → Bool) :
    (none : Option α).any p = false := by rfl

theorem filter_true_cons {α : Type u} (head : α) (tail kept : List α) (p : α → Bool)
    (selected : p head = true) (rest : tail.filter p = kept) :
    (head :: tail).filter p = head :: kept := by
  simp only [List.filter_cons, selected, ite_true, rest]

theorem filter_false_cons {α : Type u} (head : α) (tail kept : List α) (p : α → Bool)
    (selected : p head = false) (rest : tail.filter p = kept) :
    (head :: tail).filter p = kept := by
  simp only [List.filter_cons, selected, Bool.false_eq_true, ite_false, rest]

/-- Compact data for repeated whole-document subtype checks. A row is used
only after its complete ancestry has been proved; incomplete documents use
ordinary subclass equations, including their known-prefix behavior. -/
structure TagRow where
  name : List Char
  marked : Bool
  parents : List (List Char)

def tagRow (c : Sem.Ir.Class) (chain : List Sem.Ir.Class) : TagRow :=
  ⟨c.name.toList, c.kind == "abstract" && c.sealed.isSome, chain.map (·.name.toList)⟩

def tagRows (doc : Sem.Ir.Doc) : List Sem.Ir.Class → Option (List TagRow)
  | [] => some []
  | c :: cs => do
    let chain ← Sem.classChain doc c.name
    let rest ← tagRows doc cs
    return tagRow c chain :: rest

theorem tag_rows_nil (doc : Sem.Ir.Doc) : tagRows doc [] = some [] := rfl

theorem tag_rows_cons (doc : Sem.Ir.Doc) (c : Sem.Ir.Class) (cs : List Sem.Ir.Class)
    (chain : List Sem.Ir.Class) (row : TagRow) (rows : List TagRow)
    (selected : Sem.classChain doc c.name = some chain)
    (encoded : tagRow c chain = row) (rest : tagRows doc cs = some rows) :
    tagRows doc (c :: cs) = some (row :: rows) := by
  simp [tagRows, selected, rest, bind, pure, encoded]

theorem tag_row_names (c : Sem.Ir.Class) (chain : List Sem.Ir.Class)
    (name : List Char) (marked : Bool) (parents : List (List Char))
    (encoded : c.name.toList = name) (mark : (c.kind == "abstract" && c.sealed.isSome) = marked)
    (mapped : chain.map PreparedClassNames.nameChars = parents) :
    tagRow c chain = ⟨name, marked, parents⟩ := by
  change TagRow.mk c.name.toList (c.kind == "abstract" && c.sealed.isSome)
    (chain.map PreparedClassNames.nameChars) = _
  rw [encoded, mark, mapped]

theorem tag_rows_missing (doc : Sem.Ir.Doc) (c : Sem.Ir.Class) (cs : List Sem.Ir.Class)
    (selected : Sem.classChain doc c.name = none) : tagRows doc (c :: cs) = none := by
  simp [tagRows, selected, bind]

theorem tag_rows_tail_missing (doc : Sem.Ir.Doc) (c : Sem.Ir.Class) (cs : List Sem.Ir.Class)
    (chain : List Sem.Ir.Class) (selected : Sem.classChain doc c.name = some chain)
    (rest : tagRows doc cs = none) : tagRows doc (c :: cs) = none := by
  simp [tagRows, selected, rest, bind]

def appendTags (left right : Option (List TagRow)) : Option (List TagRow) := do
  let first ← left
  let rest ← right
  return first ++ rest

def joinTags : List (Option (List TagRow)) → Option (List TagRow)
  | [] => some []
  | part :: parts => appendTags part (joinTags parts)

theorem tag_rows_append (doc : Sem.Ir.Doc) (left right : List Sem.Ir.Class) :
    tagRows doc (left ++ right) = appendTags (tagRows doc left) (tagRows doc right) := by
  induction left with
  | nil => cases last : tagRows doc right <;> simp [tagRows, last, appendTags, bind, pure]
  | cons c cs ih =>
    cases selected : Sem.classChain doc c.name <;>
      cases rest : tagRows doc cs <;> cases last : tagRows doc right <;>
      simp [tagRows, selected, ih, rest, last, appendTags, bind, pure]

inductive TagResults (doc : Sem.Ir.Doc) :
    List (List Sem.Ir.Class) → List (Option (List TagRow)) → Prop where
  | nil : TagResults doc [] []
  | cons {part : List Sem.Ir.Class} {parts : List (List Sem.Ir.Class)}
      {result : Option (List TagRow)} {results : List (Option (List TagRow))}
      (head : tagRows doc part = result) (tail : TagResults doc parts results) :
      TagResults doc (part :: parts) (result :: results)

theorem tag_rows_flatten (doc : Sem.Ir.Doc) (parts : List (List Sem.Ir.Class))
    (results : List (Option (List TagRow))) (checked : TagResults doc parts results) :
    tagRows doc parts.flatten = joinTags results := by
  induction checked with
  | nil => rfl
  | cons head _ ih =>
    simp only [List.flatten_cons, tag_rows_append, head, ih, joinTags]

theorem join_tags_some (parts : List (List TagRow)) :
    joinTags (parts.map some) = some parts.flatten := by
  induction parts with
  | nil => rfl
  | cons _ _ ih => simp only [List.map_cons, joinTags, ih, appendTags,
      bind, Option.bind_some, pure, List.flatten_cons]

theorem tag_rows_all (doc : Sem.Ir.Doc) (cls : String) (records : List Sem.Ir.Class)
    (rows : List TagRow) (found : (Sem.findClass doc cls).isSome = true)
    (selected : tagRows doc records = some rows)
    (p : List Char → Bool → Bool → Bool) :
    records.all (fun c => p c.name.toList (c.kind == "abstract" && c.sealed.isSome)
      ((Sem.subclass doc c.name cls).getD false)) =
    rows.all (fun r => p r.name r.marked (r.parents.contains cls.toList)) := by
  induction records generalizing rows with
  | nil =>
    have same : rows = [] := Option.some.inj selected.symm
    subst rows
    rfl
  | cons c cs ih =>
    cases chainEq : Sem.classChain doc c.name with
    | none => simp [tagRows, chainEq] at selected
    | some chain =>
      cases restEq : tagRows doc cs with
      | none => simp [tagRows, chainEq, restEq] at selected
      | some rest =>
        have same : rows = tagRow c chain :: rest := by
          exact Option.some.inj (selected.symm.trans (tag_rows_cons doc c cs chain
            (tagRow c chain) rest chainEq rfl restEq))
        subst rows
        have sub : (Sem.subclass doc c.name cls).getD false =
            (chain.map (·.name.toList)).contains cls.toList := by
          cases findEq : Sem.findClass doc cls with
          | none => simp [findEq] at found
          | some record =>
            simp only [Sem.subclass, findEq, chainEq]
            apply Bool.eq_iff_iff.mpr
            simp [List.any_eq_true, String.toList_inj]
        simp only [List.all_cons, tagRow, sub, ih rest restEq]

private def idCharacters (text : String) : Expr := toExpr text.toList

private structure Index where
  records : Array (String × Expr) := #[]
  list : Expr := default
  positions : Std.HashMap String Nat := {}
  ids : Expr := default
  idEquation : Expr := default
  encoded : Array Expr := #[]
  equation : Expr := default

private initialize indices : EnvExtension (ClosedMetadata.Cache Index) ←
  ClosedMetadata.register Index

private def closed (term : Expr) : Bool :=
  !term.hasFVar && !term.hasMVar && !term.hasLooseBVars

private def index (doc : Expr) : MetaM Index := do
  if let some value ← ClosedMetadata.find? indices doc then return value
  let query ← mkAppM ``Sem.Ir.Doc.classes #[doc]
  let mut rest ← withTransparency .all <| whnf query
  let mut records := #[]
  let list := rest
  let mut positions := {}
  repeat
    rest ← withTransparency .all <| whnf rest
    if rest.isAppOf ``List.nil then break
    unless rest.isAppOfArity ``List.cons 3 do throwError "invalid class index"
    let record := rest.getAppArgs[1]!
    let .lit (.strVal id) ← withTransparency .all <| whnf (← mkAppM ``Sem.Ir.Class.name #[record])
      | throwError "nonliteral class name"
    unless positions.contains id do positions := positions.insert id records.size
    records := records.push (id,record)
    rest := rest.getAppArgs[2]!
  let result := {records,list,positions}
  ClosedMetadata.remember indices doc result
  return result

private initialize checkedIndices : EnvExtension (ClosedMetadata.Cache Index) ←
  ClosedMetadata.register Index

/-- Value-only queries add no declaration. Name and check the index only
when a proof requests a selection equation, including its id representation. -/
private def checkedIndex (doc : Expr) : MetaM Index := do
  if let some table ← ClosedMetadata.find? checkedIndices doc then return table
  let table ← index doc
  let list ← DocumentFacts.namedValue table.list
  let query ← mkAppM ``Sem.Ir.Doc.classes #[doc]
  let equation ← DocumentFacts.equation query list
  let encoded := table.records.map fun row => idCharacters row.1
  let charsType := mkApp (mkConst ``List [Level.zero]) (mkConst ``Char)
  let ids ← DocumentFacts.namedValue (← mkListLit charsType encoded.toList)
  let getId ← withLocalDeclD `r (mkConst ``Sem.Ir.Class) fun r => do
    mkLambdaFVars #[r] (← mkAppM ``Sem.Ir.Class.name #[r])
  let decoded ← mkAppM ``List.map #[mkConst ``String.ofList,ids]
  let idEquation ← DocumentFacts.equation (← mkAppM ``List.map #[getId,list]) decoded
  let result := {table with list,equation,ids,idEquation,encoded}
  ClosedMetadata.remember checkedIndices doc result
  return result

/-- Reify a closed computed name through its character values. The result
is only an index key; every use still checks the original String equation. -/
private def literalName (name : Expr) : MetaM Expr := do
  let value ← withTransparency .all <| whnf name
  if let .lit (.strVal _) := value then return value
  let mut rest ← mkAppM ``String.toList #[name]
  let mut chars := []
  repeat
    rest ← withTransparency .all <| whnf rest
    if rest.isAppOf ``List.nil then break
    unless rest.isAppOfArity ``List.cons 3 do throwError "nonliteral class-name characters"
    let code ← withTransparency .all <| whnf (← mkAppM ``Char.toNat #[rest.getAppArgs[1]!])
    let some n := code.rawNatLit? | throwError "nonliteral class-name character"
    chars := chars ++ [Char.ofNat n]
    rest := rest.getAppArgs[2]!
  return mkStrLit (String.ofList chars)

/-- Open queries keep their original reduction. Closed lookups use exactly
List.find?'s first matching record, including when a document repeats an id. -/
def lookupValue (doc id : Expr) : MetaM Expr := do
  let id ← withTransparency .all <| whnf id
  let source ← mkAppM ``Sem.Ir.Doc.classes #[doc]
  if (← Source.find? source).isSome then
    return (← SourceSelect.get source
      (← SourceSelect.predicate (mkConst ``Sem.Ir.Class) id)).value
  if closed doc then
    if let .lit (.strVal text) := id then
      let table ← index doc
      if let some position := table.positions[text]? then
        return ← mkAppM ``Option.some #[table.records[position]!.2]
      return ← mkAppOptM ``Option.none #[some (mkConst ``Sem.Ir.Class)]
  withTransparency .all <| whnf (← mkAppM ``Sem.findClass #[doc,id])

private initialize equations : EnvExtension (ClosedMetadata.Cache Expr) ←
  ClosedMetadata.register Expr

/-- Exact complete-record equations, checked once by the ordinary kernel.
A different expected body cannot reuse a previously checked selection. -/
def checked? (doc id expected : Expr) : MetaM (Option Expr) := do
  let id ← withTransparency .all <| whnf id
  let query ← mkAppM ``Sem.findClass #[doc,id]
  let type ← mkEq query expected
  let source ← mkAppM ``Sem.Ir.Doc.classes #[doc]
  if (← Source.find? source).isSome then
    let fact ← SourceSelect.get source
      (← SourceSelect.predicate (mkConst ``Sem.Ir.Class) id)
    unless ← isDefEq fact.value expected do return none
    return some (mkExpectedPropHint fact.equation type)
  if closed type then
    if let some proof ← ClosedMetadata.find? equations query then
      if ← isDefEq (← inferType proof) type then return some (mkExpectedPropHint proof type)
      return none
    if let .lit (.strVal text) := id then
      let table ← checkedIndex doc
      let position := table.positions[text]?.getD table.records.size
      let actual ← lookupValue doc id
      unless ← isDefEq actual expected do return none
      let encoded := if position < table.encoded.size then table.encoded[position]! else idCharacters text
      let encoding ← DocumentFacts.equation id (mkApp (mkConst ``String.ofList) encoded)
      let charsType := mkApp (mkConst ``List [Level.zero]) (mkConst ``Char)
      let predicate ← withLocalDeclD `s charsType fun s => do
        mkLambdaFVars #[s] (← mkAppM ``bne #[s,encoded])
      let truth := mkConst ``Bool.true
      let proof ← if position < table.records.size then do
          let record := table.records[position]!.2
          let located ← mkAppM ``getElem? #[table.list,mkNatLit position]
          let located ← DocumentFacts.equation located actual
          let preceding ← mkAppM ``List.take #[mkNatLit position,table.ids]
          let different ← DocumentFacts.equation (← mkAppM ``List.all #[preceding,predicate]) truth
          let before ← DocumentFacts.proof (← mkAppM ``before_ids
            #[table.list,table.ids,id,encoded,mkNatLit position,table.idEquation,encoding,different])
          mkAppM ``find_at_index #[doc,id,table.list,mkNatLit position,record,table.equation,located,before,← mkEqRefl id]
        else do
          let different ← DocumentFacts.equation (← mkAppM ``List.all #[table.ids,predicate]) truth
          let absent ← DocumentFacts.proof (← mkAppM ``absent_ids
            #[table.list,table.ids,id,encoded,table.idEquation,encoding,different])
          mkAppM ``find_absent_index #[doc,id,table.list,table.equation,absent]
      let proof ← DocumentFacts.proof proof
      ClosedMetadata.remember equations query proof
      return some (mkExpectedPropHint proof type)
  unless ← isDefEq query expected do return none
  return some (mkExpectedPropHint (← mkEqRefl query) type)

/-- The exact selected record, closed and named when the query is closed. -/
def lookupProof (doc id : Expr) : MetaM Expr := do
  let expected ← lookupValue doc id
  let some proof ← checked? doc id expected | throwError "class lookup equation refused for {id}; expected {expected}"
  return proof

private initialize facts : EnvExtension (ClosedMetadata.Cache (Expr × Expr)) ←
  ClosedMetadata.register (Expr × Expr)

private def normalized (e : Expr) : MetaM Expr := withTransparency .all <| Meta.reduce e

private def save (query value proof : Expr) : MetaM (Expr × Expr) := do
  let proof ← DocumentFacts.proof proof
  ClosedMetadata.remember facts query (value,proof)
  return (value,proof)

private def closedQuery (e : Expr) : Bool :=
  !e.hasFVar && !e.hasMVar && !e.hasLooseBVars

private def preparedClasses (doc : Expr) : MetaM Bool := do
  return (← Source.find? (← mkAppM ``Sem.Ir.Doc.classes #[doc])).isSome

private def metadataArity (name : Name) : Nat :=
  if [``Sem.classChain, ``Sem.fieldsOf, ``Sem.plainClass, ``Sem.variantClass,
      ``Sem.variants, ``Sem.treeRoot, ``Sem.valueClass, ``Sem.shapeOk,
      ``Sem.bridgeTy, ``Sem.zero, ``Sem.findClass, ``Sem.exnOf].contains name then 2
  else if name == ``Sem.expectedWords then 2
  else if [``Sem.subclass, ``Sem.classChain.go, ``Sem.variants.go, ``Sem.bridgeTy.go, ``Sem.exnOf.go].contains name then 3
  else if [``Sem.classTypeAt, ``Sem.accepts, ``Sem.subclassPrefix].contains name then 4
  else if name == ``Sem.sigOkMethod then 5
  else if name == ``treeNodes then 2
  else if name == ``nodePredicate then 3
  else if name == ``Sem.Tv.fieldTargetRow then 3
  else if [``Sem.Tv.noValueRow, ``Sem.Tv.layoutRow, ``Sem.Tv.closedFieldRow].contains name then 2
  else if name == ``Sem.Ir.Doc.classes then 1
  -- Total-reader node checks must use the same indexed subclass equations.
  -- Raw reduction here repeats a whole document search for every row.
  else if ["Sem.Tv.tagTest", "Sem.Tv.nodeTags"].contains name.toString then 3
  else if ["Sem.Tv.valueClassGuarded", "Sem.Tv.valueFieldClosedGuarded",
      "Sem.Tv.mutableOwnerGuarded", "Sem.Tv.ownerHasNoChildren"].contains name.toString then 2
  else if ["Sem.Tv.noValueClassesGuarded", "Sem.Tv.valueLayoutGuarded"].contains name.toString then 1
  else 0

private def stringArguments (name : Name) : List Nat :=
  if [``Sem.findClass, ``Sem.classChain, ``Sem.fieldsOf, ``Sem.variants,
      ``Sem.treeRoot, ``Sem.valueClass, ``Sem.exnOf, ``Sem.expectedWords].contains name then [1]
  else if [``Sem.classChain.go, ``Sem.variants.go, ``Sem.exnOf.go].contains name then [2]
  else if name == ``Sem.subclass then [1,2]
  else if name == ``Sem.classTypeAt then [3]
  else if name == ``nodePredicate then [1]
  else if ["Sem.Tv.valueClassGuarded", "Sem.Tv.mutableOwnerGuarded",
      "Sem.Tv.ownerHasNoChildren"].contains name.toString then [1]
  else []

private def metadata (e : Expr) : Bool :=
  e.getAppFn.isConst && metadataArity e.getAppFn.constName! > 0 &&
    e.getAppNumArgs == metadataArity e.getAppFn.constName!

private def hasMetadata (e : Expr) : Bool :=
  (e.find? fun t => t.isConst && metadataArity t.constName! > 0).isSome

private def optionBind (e : Expr) : Bool :=
  e.isAppOfArity ``Option.bind 4 ||
    (e.isAppOfArity ``Bind.bind 6 && e.getAppArgs[0]!.isConstOf ``Option)

private def metadataContainer (e : Expr) : Bool :=
  (optionBind e || e.isAppOfArity ``Option.any 3 || e.isAppOfArity ``List.all 3 ||
    e.isAppOfArity ``List.filter 3) && hasMetadata e

/-- Only queries whose binders have received their actual data may be
selected. Rewriting these before a matcher reduces prevents conversion from
performing an unindexed document search. -/
private partial def pending (e : Expr) : Option Expr :=
  if e.isLambda || e.isForall then none
  else if closedQuery e && (metadata e || metadataContainer e) then some e
  else if e.isAppOfArity ``Bool.and 2 || e.isAppOfArity ``Bool.or 2 then pending e.getAppArgs[0]!
  else if e.isAppOfArity ``ite 5 then pending e.getAppArgs[1]!
  else match e with
    | .app f a => (pending f).orElse (fun _ => pending a)
    | .mdata _ e => pending e
    | .proj _ _ e => pending e
    | _ => none

private def shortCircuit? (e : Expr) : MetaM (Option Simp.Result) := do
  if e.isAppOfArity ``Bool.and 2 || e.isAppOfArity ``Bool.or 2 then
    let a := e.getAppArgs
    if a[0]!.hasFVar || hasMetadata a[0]! then return none
    let value ← withTransparency .all <| whnf a[0]!
    unless value.isConstOf ``Bool.true || value.isConstOf ``Bool.false do return none
    let same ← DocumentFacts.equation a[0]! value
    let fn ← withLocalDeclD `guard (mkConst ``Bool) fun guard =>
      mkLambdaFVars #[guard] (mkAppN e.getAppFn #[guard,a[1]!])
    let leading ← mkCongrArg fn same
    let and := e.isAppOfArity ``Bool.and 2
    let yes := value.isConstOf ``Bool.true
    let rule := if and then (if yes then ``Bool.true_and else ``Bool.false_and)
      else (if yes then ``Bool.true_or else ``Bool.false_or)
    let proof ← mkAppM rule #[a[1]!]
    return some {expr := (← inferType proof).getAppArgs[2]!,proof? := some (← mkEqTrans leading proof)}
  if e.isAppOfArity ``ite 5 then
    let a := e.getAppArgs
    if a[1]!.hasFVar || hasMetadata a[1]! then return none
    let decision ← mkAppOptM ``Decidable.decide #[some a[1]!,some a[2]!]
    let value ← withTransparency .all <| whnf decision
    unless value.isConstOf ``Bool.true || value.isConstOf ``Bool.false do return none
    let checked ← DocumentFacts.equation decision value
    let rule := if value.isConstOf ``Bool.true then ``choose_true else ``choose_false
    let proof ← mkAppOptM rule #[some a[0]!,some a[1]!,some a[2]!,some a[3]!,some a[4]!,some checked]
    return some {expr := (← inferType proof).getAppArgs[2]!,proof? := some proof}
  return none

private initialize superColumns : EnvExtension (ClosedMetadata.Cache (Expr × Expr)) ←
  ClosedMetadata.register (Expr × Expr)

private def superColumn (doc : Expr) : MetaM (Expr × Expr) := do
  if let some result ← ClosedMetadata.find? superColumns doc then return result
  let table ← index doc
  let charsType := mkApp (mkConst ``List [Level.zero]) (mkConst ``Char)
  let mut superRows := []
  for (_,record) in table.records do
    let .lit (.strVal name) ← normalized (← mkAppM ``Sem.Ir.Class.super #[record])
      | throwError "nonliteral superclass"
    superRows := superRows ++ [toExpr name.toList]
  let supers ← DocumentFacts.namedValue (← mkListLit charsType superRows)
  let getSuper ← withLocalDeclD `c (mkConst ``Sem.Ir.Class) fun c => do
    mkLambdaFVars #[c] (← mkAppM ``Sem.Ir.Class.super #[c])
  let column ← DocumentFacts.equation
    (← mkAppM ``List.map #[getSuper,← mkAppM ``Sem.Ir.Doc.classes #[doc]])
    (← mkAppM ``List.map #[mkConst ``String.ofList,supers])
  ClosedMetadata.remember superColumns doc (supers,column)
  return (supers,column)

private initialize nodeColumns : EnvExtension (ClosedMetadata.Cache (Expr × Expr)) ←
  ClosedMetadata.register (Expr × Expr)

private def nodeColumn (read : Expr → MetaM (Expr × Expr)) (doc : Expr) : MetaM (Expr × Expr) := do
  if let some result ← ClosedMetadata.find? nodeColumns doc then return result
  let table ← checkedIndex doc
  let charsType ← mkAppM ``List #[mkConst ``Char]
  let keysType ← mkAppM ``List #[charsType]
  let mut rows ← mkListLit (mkConst ``Sem.Ir.Class) []
  let mut columns ← mkListLit keysType []
  let mapNames ← mkAppM ``List.map #[mkConst ``String.ofList]
  let rowFunction ← mkAppM ``nodeNames #[doc]
  let mut checked ← DocumentFacts.equation
    (← mkAppM ``List.map #[rowFunction,rows]) (← mkAppM ``List.map #[mapNames,columns])
  for (_,c) in table.records.reverse do
    let (chain,selected) ← read (← mkAppM ``Sem.classChain #[doc,← mkAppM ``Sem.Ir.Class.name #[c]])
    let step ← mkAppM ``node_names_selected #[doc,c,chain,selected]
    let names := (← inferType step).getAppArgs[2]!
    let mut rest ← normalized names
    let mut keys := []
    while rest.isAppOfArity ``List.cons 3 do
      let name ← literalName rest.getAppArgs[1]!
      let .lit (.strVal text) := name | throwError "nonliteral node ancestor"
      keys := keys ++ [toExpr text.toList]
      rest := rest.getAppArgs[2]!
    let rowKeys ← DocumentFacts.namedValue (← mkListLit charsType keys)
    let encoded ← mkAppM ``List.map #[mkConst ``String.ofList,rowKeys]
    let head ← DocumentFacts.proof (← mkEqTrans step (← DocumentFacts.equation names encoded))
    checked ← DocumentFacts.proof (← mkAppM ``node_column_cons #[doc,c,rows,rowKeys,columns,head,checked])
    rows ← mkAppM ``List.cons #[c,rows]
    columns ← mkAppM ``List.cons #[rowKeys,columns]
  let namedColumns ← DocumentFacts.namedValue columns
  let lhs ← mkAppM ``List.map #[rowFunction,← mkAppM ``Sem.Ir.Doc.classes #[doc]]
  let rhs ← mkAppM ``List.map #[mapNames,namedColumns]
  checked ← DocumentFacts.proof (mkExpectedPropHint checked (← mkEq lhs rhs))
  ClosedMetadata.remember nodeColumns doc (namedColumns,checked)
  return (namedColumns,checked)

private initialize tagColumns : EnvExtension (ClosedMetadata.Cache (Option (Expr × Expr))) ←
  ClosedMetadata.register (Option (Expr × Expr))

structure TagFact where
  rows : Option Expr
  equation : Expr

private initialize preparedTags : EnvExtension (ClosedMetadata.Cache TagFact) ←
  ClosedMetadata.register TagFact

def getTagRows (doc source : Expr) : MetaM TagFact := do
  let some fact ← ClosedMetadata.find? preparedTags (← mkAppM ``tagRows #[doc, source])
    | throwError "tv.class.tags.unprepared"
  return fact

private def tagValue (rows : Option Expr) : MetaM Expr :=
  match rows with
  | some rows => mkAppM ``Option.some #[rows]
  | none => do mkAppOptM ``Option.none #[some (← mkAppM ``List #[mkConst ``TagRow])]

/-- One bounded class source node, using only prepared ancestry/name facts
for a leaf and named tag facts for a join. Never builds the legacy index. -/
def prepareTagRows (doc source : Expr) : MetaM TagFact := do
  if !closed doc || !closed source then throwError "tv.class.tags.open"
  let node ← Source.getStaged source
  unless node.element == mkConst ``Sem.Ir.Class do throwError "tv.class.tags.type"
  discard <| Source.getStaged (← mkAppM ``Sem.Ir.Doc.classes #[doc])
  let query ← mkAppM ``tagRows #[doc, source]
  if let some fact ← ClosedMetadata.find? preparedTags query then return fact
  let (rows, checked) ← match node.shape with
    | .leaf items =>
      let mut rest ← mkListLit (mkConst ``Sem.Ir.Class) []
      let mut rows := some (← mkListLit (mkConst ``TagRow) [])
      let mut checked ← mkAppM ``tag_rows_nil #[doc]
      for c in items.toList.reverse do
        let nameQuery ← mkAppM ``Sem.Ir.Class.name #[c]
        let name ← withTransparency .all <| whnf nameQuery
        let .lit (.strVal text) := name | throwError "tv.class.tags.name"
        let chain ← PreparedClassChain.get doc name
        let selected ← DocumentFacts.proof (mkExpectedPropHint chain.equation
          (← mkEq (← mkAppM ``Sem.classChain #[doc, nameQuery]) chain.value))
        if chain.value.isAppOfArity ``Option.none 1 then
          checked ← DocumentFacts.proof (← mkAppM ``tag_rows_missing #[doc, c, rest, selected])
          rows := none
        else if chain.value.isAppOfArity ``Option.some 2 then
          match rows with
          | none =>
            checked ← DocumentFacts.proof (← mkAppM ``tag_rows_tail_missing
              #[doc, c, rest, chain.value.appArg!, selected, checked])
          | some remaining =>
            let parents ← PreparedClassNames.get doc name
            let chars ← DocumentFacts.namedValue (toExpr text.toList)
            let encoded ← DocumentFacts.equation (← mkAppM ``String.toList #[nameQuery]) chars
            let markedQuery ← mkAppM ``Bool.and
              #[← mkAppM ``BEq.beq #[← mkAppM ``Sem.Ir.Class.kind #[c], mkStrLit "abstract"],
                ← mkAppM ``Option.isSome #[← mkAppM ``Sem.Ir.Class.sealed #[c]]]
            let marked ← normalized markedQuery
            let mark ← DocumentFacts.equation markedQuery marked
            let row ← DocumentFacts.namedValue (mkAppN (mkConst ``TagRow.mk) #[chars, marked, parents.names])
            let rowEq ← DocumentFacts.proof (mkExpectedPropHint
              (← mkAppM ``tag_row_names #[c, parents.chain, chars, marked, parents.names,
                encoded, mark, parents.equation])
              (← mkEq (← mkAppM ``tagRow #[c, chain.value.appArg!]) row))
            checked ← DocumentFacts.proof (← mkAppM ``tag_rows_cons
              #[doc, c, rest, chain.value.appArg!, row, remaining, selected, rowEq, checked])
            rows := some (← mkAppM ``List.cons #[row, remaining])
        else throwError "tv.class.tags.chain"
        rest ← mkAppM ``List.cons #[c, rest]
      let namedRows ← rows.mapM fun rows => do
        let named ← DocumentFacts.namedValue rows
        discard <| Source.prepare named
        return named
      pure (namedRows, checked)
    | .link child =>
      let fact ← getTagRows doc child
      pure (fact.rows, fact.equation)
    | .join children =>
      let mut parts ← mkListLit (← inferType source) []
      let mut results ← mkListLit (← inferType (← tagValue none)) []
      let mut kepts ← mkListLit (← mkAppM ``List #[mkConst ``TagRow]) []
      let mut checked := mkApp (mkConst ``TagResults.nil) doc
      let mut all := true
      for child in children.toList.reverse do
        let fact ← getTagRows doc child
        checked ← mkAppM ``TagResults.cons #[fact.equation, checked]
        parts ← mkAppM ``List.cons #[child, parts]
        results ← mkAppM ``List.cons #[← tagValue fact.rows, results]
        if let some rows := fact.rows then kepts ← mkAppM ``List.cons #[rows, kepts]
        else all := false
      let joined ← mkAppM ``tag_rows_flatten #[doc, parts, results, checked]
      let (rows, combined) ← if all then do
          let rows ← DocumentFacts.namedValue (← mkAppM ``List.flatten #[kepts])
          discard <| Source.prepare rows
          let proof ← mkAppM ``join_tags_some #[kepts]
          pure (some rows, ← DocumentFacts.proof (mkExpectedPropHint proof
            (← mkEq (← mkAppM ``joinTags #[results]) (← tagValue (some rows)))))
        else pure (none, ← DocumentFacts.equation (← mkAppM ``joinTags #[results]) (← tagValue none))
      pure (rows, ← mkEqTrans joined combined)
  let linked ← mkCongrArg (← mkAppM ``tagRows #[doc]) node.equation
  let equation ← DocumentFacts.proof (mkExpectedPropHint (← mkEqTrans linked checked)
    (← mkEq query (← tagValue rows)))
  let fact := {rows, equation}
  ClosedMetadata.remember preparedTags query fact
  return fact

private def tagColumn? (read : Expr → MetaM (Expr × Expr)) (doc : Expr) : MetaM (Option (Expr × Expr)) := do
  if ← preparedClasses doc then
    let fact ← getTagRows doc (← mkAppM ``Sem.Ir.Doc.classes #[doc])
    return fact.rows.map (fun rows => (rows, fact.equation))
  if let some result ← ClosedMetadata.find? tagColumns doc then return result
  let table ← checkedIndex doc
  let mut records ← mkListLit (mkConst ``Sem.Ir.Class) []
  let mut rows ← mkListLit (mkConst ``TagRow) []
  let mut proof ← mkAppM ``tag_rows_nil #[doc]
  for (_,c) in table.records.reverse do
    let name ← mkAppM ``Sem.Ir.Class.name #[c]
    let (chain,selected) ← read (← mkAppM ``Sem.classChain #[doc,name])
    unless chain.isAppOfArity ``Option.some 2 do
      ClosedMetadata.remember tagColumns doc none
      return none
    let query ← mkAppM ``tagRow #[c,chain.appArg!]
    let row ← DocumentFacts.namedValue (← normalized query)
    let encoded ← DocumentFacts.equation query row
    proof ← DocumentFacts.proof (← mkAppM ``tag_rows_cons
      #[doc,c,records,chain.appArg!,row,rows,selected,encoded,proof])
    records ← mkAppM ``List.cons #[c,records]
    rows ← mkAppM ``List.cons #[row,rows]
  let namedRows ← DocumentFacts.namedValue rows
  let query ← mkAppM ``tagRows #[doc,← mkAppM ``Sem.Ir.Doc.classes #[doc]]
  let namedProof ← DocumentFacts.proof (mkExpectedPropHint proof
    (← mkEq query (← mkAppM ``Option.some #[namedRows])))
  ClosedMetadata.remember tagColumns doc (some (namedRows,namedProof))
  return some (namedRows,namedProof)

private structure DependencyEdge where
  source : Expr
  target : Expr
  proof : Expr

private initialize classCycles : EnvExtension (ClosedMetadata.Cache (Option Expr)) ←
  ClosedMetadata.register (Option Expr)

/-- Follow only proved necessary dependencies. A discovered closed set gives
one fuel-independent negative certificate; an unsuccessful search changes nothing. -/
private def cycleFalse? (read : Expr → MetaM (Expr × Expr)) (doc mode name : Expr) : MetaM (Option Expr) := do
  let start ← mkAppM ``Prod.mk #[mode,name]
  let cacheKey := mkAppN (mkConst ``Sem.classTypeAt) #[doc,mkNatLit 0,mode,name]
  if let some result ← ClosedMetadata.find? classCycles cacheKey then return result
  let edges (key : Expr) : MetaM (Array DependencyEdge) := do
    let args := key.getAppArgs
    let mode := args[2]!
    let name := args[3]!
    let nameQuery ← mkAppM ``Sem.className #[name]
    let valid ← normalized nameQuery
    unless valid.isConstOf ``Bool.true do return #[]
    let validEq ← DocumentFacts.equation nameQuery valid
    let (found,selected) ← read (← mkAppM ``Sem.findClass #[doc,name])
    unless found.isAppOfArity ``Option.some 2 do return #[]
    let c := found.appArg!
    let sealedQuery ← mkAppM ``Sem.Ir.Class.sealed #[c]
    let sealedValue ← normalized sealedQuery
    let sealedEq ← DocumentFacts.equation sealedQuery sealedValue
    let mut result := #[]
    if sealedValue.isAppOf ``Option.none then
      let fieldsQuery ← mkAppM ``Sem.Ir.Class.fields #[c]
      let mut fields ← normalized fieldsQuery
      let mut position := 0
      while fields.isAppOfArity ``List.cons 3 do
        let f := fields.getAppArgs[1]!
        let tyQuery ← mkAppM ``Sem.Ir.Field.ty #[f]
        let ty ← normalized tyQuery
        if ty.isAppOfArity ``Sem.Ty.cls 1 then
          let child := ty.appArg!
          let target ← mkAppM ``Prod.mk #[mode,child]
          let someField ← mkAppM ``Option.some #[f]
          let positioned ← DocumentFacts.equation (← mkAppM ``getElem? #[fieldsQuery,mkNatLit position]) someField
          let typed ← DocumentFacts.equation tyQuery ty
          let proof ← DocumentFacts.proof (← mkAppM ``field_dependency
            #[doc,mode,name,c,mkNatLit position,f,child,validEq,selected,sealedEq,positioned,typed])
          result := result.push {source := key,target,proof}
        position := position + 1
        fields := fields.getAppArgs[2]!
      return result
    let (root,rootEq) ← read (← mkAppM ``Sem.treeRoot #[doc,name])
    unless root.isAppOfArity ``Option.some 2 do return #[]
    let r := root.appArg!
    let (all,allEq) ← read (← mkAppM ``Sem.variants #[doc,← mkAppM ``Sem.Ir.Class.name #[r]])
    let (own,ownEq) ← read (← mkAppM ``Sem.variants #[doc,name])
    unless all.isAppOfArity ``Option.some 2 && own.isAppOfArity ``Option.some 2 do return #[]
    let mut variants := all.appArg!
    while variants.isAppOfArity ``List.cons 3 do
      let child := variants.getAppArgs[1]!
      let target ← mkAppM ``Prod.mk #[mkConst ``Bool.false,child]
      let member ← mkDecideProof (← mkAppM ``Membership.mem #[all.appArg!,child])
      let proof ← DocumentFacts.proof (← mkAppM ``variant_dependency
        #[doc,mode,name,c,r,sealedValue.appArg!,all.appArg!,own.appArg!,child,
          validEq,selected,sealedEq,rootEq,allEq,ownEq,member])
      result := result.push {source := key,target,proof}
      variants := variants.getAppArgs[2]!
    return result
  let rec visit (fuel : Nat) (key : Expr) (path : Array Expr) (route : Array DependencyEdge)
      (seen : Std.HashSet Expr) : MetaM (Option (Array DependencyEdge) × Std.HashSet Expr) := do
    match fuel with
    | 0 => return (none,seen)
    | fuel + 1 =>
      if seen.contains key then return (none,seen)
      let mut seen := seen.insert key
      let path := path.push key
      for edge in ← edges key do
        let route := route.push edge
        if path.contains edge.target then return (some route,seen)
        let (found,next) ← visit fuel edge.target path route seen
        seen := next
        if found.isSome then return (found,seen)
      return (none,seen)
  let table ← index doc
  let (route,_) ← visit (table.records.size * 2 + 1) start #[] #[] {}
  let some route := route | do
    ClosedMetadata.remember classCycles cacheKey none
    return none
  let keyType ← inferType start
  let bad ← DocumentFacts.namedValue (← mkListLit keyType (route.toList.map (·.source)))
  let mut rest ← mkListLit keyType []
  let mut checked ← mkAppM ``closed_bad_nil #[doc,bad]
  for edge in route.reverse do
    let member ← mkDecideProof (← mkAppM ``Membership.mem #[bad,edge.target])
    let head ← mkAppM ``bad_witness #[doc,bad,edge.source,edge.target,member,edge.proof]
    checked ← mkAppM ``closed_bad_cons #[doc,bad,edge.source,rest,head,checked]
    rest ← mkAppM ``List.cons #[edge.source,rest]
  checked ← DocumentFacts.proof checked
  let member ← mkDecideProof (← mkAppM ``Membership.mem #[bad,start])
  let proof ← withLocalDeclD `n (mkConst ``Nat) fun n => do
    mkLambdaFVars #[n] (← mkAppM ``class_bad_at #[doc,bad,checked,n,start,member])
  let proof ← DocumentFacts.proof proof
  ClosedMetadata.remember classCycles cacheKey (some proof)
  return some proof

/-- Derive metadata from named selections. Only the selected records and the
finite chain/tree enter a derived equation; uses cite the resulting constant. -/
partial def equation (query : Expr) : MetaM (Expr × Expr) := do
  let query := query.consumeMData
  if query.isAppOfArity ``Sem.exnOf 2 then
    let args := query.getAppArgs
    if ← preparedClasses args[0]! then
      let name ← literalName args[1]!
      let result ← PreparedException.get args[0]! name
      let rewrite ← mkCongrArg query.appFn! (← DocumentFacts.equation args[1]! name)
      return (← mkAppM ``Option.some #[result.exn],
        ← DocumentFacts.proof (← mkEqTrans rewrite result.equation))
  if query.isAppOfArity ``Sem.Tv.noValueClassesGuarded 1 ||
      query.isAppOfArity ``Sem.Tv.valueLayoutGuarded 1 then
    let doc := query.appArg!
    if ← preparedClasses doc then
      let predicate ← mkAppM (if query.isAppOfArity ``Sem.Tv.noValueClassesGuarded 1
        then ``Sem.Tv.noValueRow else ``Sem.Tv.layoutRow) #[doc]
      let source ← mkAppM ``Sem.Ir.Doc.classes #[doc]
      if let some fact ← SourcePredicate.find? source predicate then
        return (toExpr fact.all, mkExpectedPropHint fact.allEquation
          (← mkEq query (toExpr fact.all)))
      -- The existing all-noncandidate certificate remains a valid shortcut.
      -- Otherwise the exact row predicate is mandatory, never rediscovered.
      let bad ← SourcePredicate.get source (mkConst ``notValueCandidate)
      unless bad.all do throwError "tv.predicate.unprepared"
      let rule := if query.isAppOfArity ``Sem.Tv.noValueClassesGuarded 1
        then ``no_values_all_bad else ``layout_all_bad
      return (toExpr true, ← DocumentFacts.proof (← mkAppM rule #[doc, bad.allEquation]))
  if query.isAppOfArity ``Sem.Tv.valueFieldClosedGuarded 2 then
    let a := query.getAppArgs
    if ← preparedClasses a[0]! then
      unless closedQuery a[1]! do throwError "tv.value.field.open"
      let ty ← withTransparency .all <| whnf a[1]!
      if ty.isAppOfArity ``Sem.Ty.cls 1 then
        let name ← literalName ty.appArg!
        let source ← mkAppM ``Sem.Ir.Doc.classes #[a[0]!]
        let predicate ← mkAppM ``Sem.Tv.fieldTargetRow #[a[0]!, name]
        let fact ← SourcePredicate.getAll source predicate
        let (found, selected) ← equation (← mkAppM ``Sem.findClass #[a[0]!, name])
        let step ← mkAppM ``Sem.Tv.field_closed_selected
          #[a[0]!, name, found, toExpr fact.all, selected, fact.allEquation]
        let rhs := (← inferType step).getAppArgs[2]!
        let value ← normalized rhs
        let proof ← mkEqTrans step (← DocumentFacts.equation rhs value)
        let canonical ← mkAppM ``Sem.Tv.valueFieldClosedGuarded
          #[a[0]!, ← mkAppM ``Sem.Ty.cls #[name]]
        let same ← DocumentFacts.equation query canonical
        return (value, ← DocumentFacts.proof (← mkEqTrans same proof))
      let value ← normalized query
      return (value, ← DocumentFacts.equation query value)
  if query.isAppOfArity ``Sem.subclassPrefix 4 then
    let a := query.getAppArgs
    if ← preparedClasses a[0]! then
      if a[2]!.consumeMData == mkNatLit 0 || a[2]!.consumeMData == mkRawNatLit 0 then
        return (← mkAppOptM ``Option.none #[some (mkConst ``Bool)], ← mkEqRefl query)
      let actual ← literalName a[3]!
      let expected ← literalName a[1]!
      let (value, checked) ← PreparedSubclass.equationAt a[0]! expected a[2]! actual
      let targetFn ← withLocalDeclD `expected (mkConst ``String) fun expected => do
        mkLambdaFVars #[expected] (← mkAppM ``Sem.subclassPrefix
          #[a[0]!, expected, a[2]!, a[3]!])
      let first ← mkCongrArg targetFn (← DocumentFacts.equation a[1]! expected)
      let actualFn ← mkAppM ``Sem.subclassPrefix #[a[0]!, expected, a[2]!]
      let second ← mkCongrArg actualFn (← DocumentFacts.equation a[3]! actual)
      return (value, ← DocumentFacts.proof (← mkEqTrans first (← mkEqTrans second checked)))
  if query.isAppOfArity ``Sem.subclass 3 then
    let a := query.getAppArgs
    let prepared ← preparedClasses a[0]!
    let source ← mkAppM ``Sem.Ir.Doc.classes #[a[0]!]
    if prepared || (closedQuery query && (← Source.findWriter? source).isSome) then
      let actual ← literalName a[1]!
      let expected ← literalName a[2]!
      if let some fact ← PreparedSubclass.find? a[0]! actual expected then
        let actualFn ← withLocalDeclD `actual (mkConst ``String) fun actual => do
          mkLambdaFVars #[actual] (← mkAppM ``Sem.subclass #[a[0]!, actual, a[2]!])
        let first ← mkCongrArg actualFn (← DocumentFacts.equation a[1]! actual)
        let second ← mkCongrArg (← mkAppM ``Sem.subclass #[a[0]!, actual])
          (← DocumentFacts.equation a[2]! expected)
        return (fact.value, ← DocumentFacts.proof
          (← mkEqTrans first (← mkEqTrans second fact.equation)))
      if prepared then throwError "tv.subclass.unprepared"
  if query.isAppOfArity ``Sem.fieldsOf 2 then
    let a := query.getAppArgs
    if ← preparedClasses a[0]! then
      let name ← literalName a[1]!
      let fact ← PreparedFields.get a[0]! name
      let same ← mkCongrArg (← mkAppM ``Sem.fieldsOf #[a[0]!])
        (← DocumentFacts.equation a[1]! name)
      return (fact.value, ← DocumentFacts.proof (← mkEqTrans same fact.equation))
  -- Registered documents cannot enter the legacy component search, even
  -- through a result cached before source registration. Keep the caller's
  -- fuel symbolic: reducing it could traverse the document's class list.
  if query.isAppOfArity ``Sem.classTypeAt 4 then
    let a := query.getAppArgs
    if ← preparedClasses a[0]! then
      if a[1]!.consumeMData == mkNatLit 0 || a[1]!.consumeMData == mkRawNatLit 0 then
        return ← save query (toExpr false) (← mkEqRefl query)
      let mode ← normalized a[2]!
      let name ← literalName a[3]!
      let (value, proof) ← PreparedClassType.equationAt a[0]! a[1]! mode name
      let modeFn ← withLocalDeclD `mode (mkConst ``Bool) fun mode => do
        mkLambdaFVars #[mode] (← mkAppM ``Sem.classTypeAt #[a[0]!, a[1]!, mode, a[3]!])
      let modeStep ← mkCongrArg modeFn (← DocumentFacts.equation a[2]! mode)
      let nameFn ← mkAppM ``Sem.classTypeAt #[a[0]!, a[1]!, mode]
      let nameStep ← mkCongrArg nameFn (← DocumentFacts.equation a[3]! name)
      return ← save query value
        (← mkEqTrans modeStep (← mkEqTrans nameStep proof))
  if query.isAppOfArity ``nodePredicate 3 then
    let a := query.getAppArgs
    if ← preparedClasses a[0]! then
      let nameQuery ← mkAppM ``Sem.Ir.Class.name #[a[2]!]
      let name ← literalName nameQuery
      let target ← literalName a[1]!
      let chain ← PreparedClassChain.get a[0]! name
      let member ← PreparedNodeMembership.get a[0]! name target
      let chainEq ← DocumentFacts.proof (mkExpectedPropHint chain.equation
        (← mkEq (← mkAppM ``Sem.classChain #[a[0]!, nameQuery]) chain.value))
      let ownQuery ← mkAppM ``BEq.beq #[nameQuery, target]
      let own ← normalized ownQuery
      let value := own.isConstOf ``Bool.true || member.value
      let checked ← DocumentFacts.equation (← mkAppM ``Bool.or #[own, toExpr member.value]) (toExpr value)
      let proof ← mkAppM ``node_member #[a[0]!, target, a[2]!, chain.value,
        toExpr member.value, own, toExpr value, chainEq, member.equation,
        ← DocumentFacts.equation ownQuery own, checked]
      let fn ← withLocalDeclD `target (mkConst ``String) fun target => do
        mkLambdaFVars #[target] (← mkAppM ``nodePredicate #[a[0]!, target, a[2]!])
      let rewritten ← mkCongrArg fn (← DocumentFacts.equation a[1]! target)
      return (toExpr value, ← DocumentFacts.proof (← mkEqTrans rewritten proof))
  if query.isAppOfArity ``Sem.variantClass 2 then
    let a := query.getAppArgs
    if ← preparedClasses a[0]! then
      let fact ← PreparedVariantClass.get a[0]! a[1]!
      return (toExpr fact.value, fact.equation)
  if query.isAppOfArity ``Sem.treeRoot 2 || query.isAppOfArity ``Sem.variants 2 then
    let a := query.getAppArgs
    if ← preparedClasses a[0]! then
      let name ← literalName a[1]!
      let (value, equation) ← if query.isAppOfArity ``Sem.treeRoot 2 then do
          let fact ← PreparedTreeRoot.get a[0]! name
          pure (fact.value, fact.equation)
        else do
          let fact ← PreparedVariants.get a[0]! name
          pure (fact.value, fact.equation)
      let fn := mkApp query.getAppFn a[0]!
      let rewritten ← mkCongrArg fn (← DocumentFacts.equation a[1]! name)
      return (value, ← DocumentFacts.proof (← mkEqTrans rewritten equation))
  if query.isAppOfArity ``Sem.variants.go 3 then
    let a := query.getAppArgs
    if ← preparedClasses a[0]! then
      let name ← literalName a[2]!
      let (value, checked) ← PreparedVariants.equationAt a[0]! a[1]! name
      let fn ← mkAppM ``Sem.variants.go #[a[0]!, a[1]!]
      let rewritten ← mkCongrArg fn (← DocumentFacts.equation a[2]! name)
      return (value, ← DocumentFacts.proof (← mkEqTrans rewritten checked))
  if query.isAppOfArity ``Sem.classChain 2 then
    let a := query.getAppArgs
    if ← preparedClasses a[0]! then
      let name ← literalName a[1]!
      let fact ← PreparedClassChain.get a[0]! name
      let rewritten ← mkCongrArg (← mkAppM ``Sem.classChain #[a[0]!])
        (← DocumentFacts.equation a[1]! name)
      return (fact.value, ← DocumentFacts.proof (← mkEqTrans rewritten fact.equation))
  -- A registered source is read only through its exact predicate facts.
  -- This precedes legacy caches, including facts made before registration.
  if query.isAppOfArity ``List.all 3 || query.isAppOfArity ``List.filter 3 then
    let a := query.getAppArgs
    let all := query.isAppOfArity ``List.all 3
    let source := a[if all then 1 else 2]!
    if (← Source.find? source).isSome then
      let predicate := a[if all then 2 else 1]!
      if all then
        let fact ← SourcePredicate.getAll source predicate
        return (toExpr fact.all, fact.allEquation)
      let fact ← SourcePredicate.get source predicate
      return (fact.filtered, fact.filterEquation)
    if source.isAppOfArity ``treeNodes 2 then
      if ← preparedClasses source.getAppArgs[0]! then
        let (actual, selected) ← equation source
        let predicate := a[if all then 2 else 1]!
        let fact ← SourcePredicate.get actual predicate
        let fn ← withLocalDeclD `items (← inferType source) fun items => do
          let body ← if all then mkAppM ``List.all #[items, predicate]
            else mkAppM ``List.filter #[predicate, items]
          mkLambdaFVars #[items] body
        let checked := if all then fact.allEquation else fact.filterEquation
        return (if all then toExpr fact.all else fact.filtered,
          ← DocumentFacts.proof (← mkEqTrans (← mkCongrArg fn selected) checked))
  if query.isAppOfArity ``Sem.expectedWords 2 then
    let a := query.getAppArgs
    let source ← mkAppM ``Sem.Ir.Doc.methods #[a[0]!]
    if (← Source.findWriter? source).isSome || (← Source.find? source).isSome then
      let id ← literalName a[1]!
      let (value, checked) ← ExpectedWords.equation a[0]! id
      if id == a[1]! then return (value, checked)
      let selected ← mkCongrArg (← mkAppM ``Sem.expectedWords #[a[0]!])
        (← DocumentFacts.equation a[1]! id)
      return (value, ← DocumentFacts.proof (← mkEqTrans selected checked))
  if query.isAppOfArity ``Sem.accepts 4 then
    let a := query.getAppArgs
    let ty ← withTransparency .all <| whnf a[2]!
    let value ← withTransparency .all <| whnf a[3]!
    if ty.isAppOfArity ``Sem.Ty.cls 1 && value.isAppOfArity ``Sem.Val.ref 1 &&
        (← withTransparency .all <| whnf value.appArg!).isAppOf ``Option.none &&
        closedQuery a[0]! && closedQuery ty.appArg! then
      let (found,selected) ← equation (← mkAppM ``Sem.findClass #[a[0]!,ty.appArg!])
      let proof ← mkAppM ``accepts_null_class #[a[0]!,a[1]!,ty.appArg!,found,selected]
      let rhs := (← inferType proof).getAppArgs[2]!
      let result ← normalized rhs
      return ← save query result (← mkEqTrans proof (← DocumentFacts.equation rhs result))
  unless closedQuery query do
    let value ← withTransparency .all <| whnf query
    return (value, mkExpectedPropHint (← mkEqRefl value) (← mkEq query value))
  let sharedPrepared ← if query.getAppNumArgs > 0 &&
      (query.isAppOfArity ``Sem.plainClass 2 || query.isAppOfArity ``treeNodes 2 ||
       query.isAppOfArity ``Sem.valueClass 2 || query.isAppOfArity ``Sem.Tv.valueClassGuarded 2 ||
       query.isAppOfArity ``Sem.Tv.noValueRow 2 || query.isAppOfArity ``Sem.Tv.layoutRow 2 ||
       query.isAppOfArity ``Sem.Tv.closedFieldRow 2 ||
       query.isAppOfArity ``Sem.Tv.fieldTargetRow 3 ||
       query.isAppOfArity ``Sem.Tv.noValueClassesGuarded 1 ||
       query.isAppOfArity ``Sem.Tv.valueLayoutGuarded 1 ||
       (query.getAppFn.isConst && query.getAppFn.constName!.toString == "Sem.Tv.ownerHasNoChildren")) then
      preparedClasses query.getAppArgs[0]!
    else pure false
  unless sharedPrepared do
    if let some result ← ClosedMetadata.find? facts query then return result
  if optionBind query && hasMetadata query then
    let a := query.getAppArgs
    let position := if query.isAppOfArity ``Option.bind 4 then 2 else 4
    let (data,dataEq) ← equation a[position]!
    let step ← if data.isAppOfArity ``Option.some 2 then
        mkAppM ``option_bind_some #[data.appArg!,a[position+1]!]
      else if data.isAppOf ``Option.none then
        mkAppM ``option_bind_none #[a[position+1]!]
      else throwError "class option bind has no selected data"
    let rhs := (← inferType step).getAppArgs[2]!
    let (value,checked) ← equation rhs
    let fn ← withLocalDeclD `data (← inferType a[position]!) fun data =>
      mkLambdaFVars #[data] (mkAppN query.getAppFn (a.set! position data))
    let selected ← mkCongrArg fn dataEq
    return ← save query value (← mkEqTrans selected (← mkEqTrans step checked))
  if query.isAppOfArity ``Option.any 3 && hasMetadata query then
    let a := query.getAppArgs
    let (data,dataEq) ← equation a[2]!
    let step ← if data.isAppOfArity ``Option.some 2 then
        mkAppM ``option_any_some #[data.appArg!,a[1]!]
      else if data.isAppOf ``Option.none then
        mkAppOptM ``option_any_none #[some a[0]!,some a[1]!]
      else throwError "class option predicate has no selected data"
    let rhs := (← inferType step).getAppArgs[2]!
    let (value,checked) ← equation rhs
    let fn ← withLocalDeclD `data (← inferType a[2]!) fun data => do
      mkLambdaFVars #[data] (← mkAppM ``Option.any #[a[1]!,data])
    let selected ← mkCongrArg fn dataEq
    return ← save query value (← mkEqTrans selected (← mkEqTrans step checked))
  if query.isAppOfArity ``List.filter 3 && hasMetadata query then
    let a := query.getAppArgs
    let predicate := a[1]!
    let (source, inputEq) ← equation a[2]!
    if (← Source.find? source).isSome then
      let fact ← SourcePredicate.get source predicate
      let fn ← mkAppM ``List.filter #[predicate]
      return ← save query fact.filtered
        (← mkEqTrans (← mkCongrArg fn inputEq) fact.filterEquation)
    let mut rest := source
    let mut rows : Array (Expr × Expr × Expr × Bool) := #[]
    repeat
      let current ← withTransparency .all <| whnf rest
      if current.isAppOf ``List.nil then break
      unless current.isAppOfArity ``List.cons 3 do throwError "class filter has no finite row list"
      let head := current.getAppArgs[1]!
      let tail := current.getAppArgs[2]!
      let (value,checked) ← equation (mkApp predicate head)
      unless value.isConstOf ``Bool.true || value.isConstOf ``Bool.false do
        throwError "class filter predicate has no Boolean result"
      rows := rows.push (head,tail,checked,value.isConstOf ``Bool.true)
      rest := tail
    let mut kept ← mkListLit a[0]! []
    let mut proof ← DocumentFacts.equation (← mkAppM ``List.filter #[predicate,rest]) kept
    for (head,tail,checked,yes) in rows.reverse do
      let rule := if yes then ``filter_true_cons else ``filter_false_cons
      proof ← DocumentFacts.proof (← mkAppM rule #[head,tail,kept,predicate,checked,proof])
      if yes then kept ← mkAppM ``List.cons #[head,kept]
    let fn ← mkAppM ``List.filter #[predicate]
    return ← save query kept (← mkEqTrans (← mkCongrArg fn inputEq) proof)
  if query.isAppOfArity ``List.all 3 && hasMetadata query then
    let a := query.getAppArgs
    let predicate := a[2]!
    let (source, inputEq) ← equation a[1]!
    if (← Source.find? source).isSome then
      let fact ← SourcePredicate.getAll source predicate
      let fn ← withLocalDeclD `items (← inferType source) fun items => do
        mkLambdaFVars #[items] (← mkAppM ``List.all #[items, predicate])
      return ← save query (toExpr fact.all)
        (← mkEqTrans (← mkCongrArg fn inputEq) fact.allEquation)
    let mut rest := source
    let mut prefixRows : Array (Expr × Expr × Expr) := #[]
    let mut value := mkConst ``Bool.true
    let mut proof := default
    repeat
      let current ← withTransparency .all <| whnf rest
      if current.isAppOf ``List.nil then
        let checked ← mkAppM ``List.all #[current,predicate]
        proof ← DocumentFacts.equation checked value
        break
      unless current.isAppOfArity ``List.cons 3 do throwError "class predicate has no finite row list"
      let head := current.getAppArgs[1]!
      let tail := current.getAppArgs[2]!
      let (actual,checked) ← equation (mkApp predicate head)
      if actual.isConstOf ``Bool.false then
        value := actual
        proof ← mkAppM ``all_false_cons #[head,tail,predicate,checked]
        break
      unless actual.isConstOf ``Bool.true do throwError "class row predicate has no Boolean result"
      prefixRows := prefixRows.push (head,tail,checked)
      rest := tail
    for (head,tail,checked) in prefixRows.reverse do
      proof ← DocumentFacts.proof (← mkAppM ``all_true_cons #[head,tail,predicate,value,checked,proof])
    let fn ← withLocalDeclD `rows (← inferType a[1]!) fun rows => do
      mkLambdaFVars #[rows] (← mkAppM ``List.all #[rows,predicate])
    return ← save query value (← mkEqTrans (← mkCongrArg fn inputEq) proof)
  if query.isAppOf ``List.length && query.appArg!.isAppOfArity ``Sem.Ir.Doc.classes 1 then
    if let some source ← Source.find? query.appArg! then
      let value := mkRawNatLit source.size
      return (value, ← DocumentFacts.proof (← mkEqTrans source.lengthEquation
        (← DocumentFacts.equation source.length value)))
    let table ← checkedIndex query.appArg!.appArg!
    let value := mkRawNatLit table.records.size
    return ← save query value (← DocumentFacts.equation query value)
  if query.getAppFn.isConst &&
      [``Sem.classChain.go, ``Sem.variants.go, ``Sem.bridgeTy.go, ``Sem.exnOf.go,
       ``Sem.classTypeAt].contains query.getAppFn.constName! && query.getAppNumArgs > 1 then
    let args := query.getAppArgs
    let original := args[1]!
    if original.rawNatLit?.isNone then
      let (count,encoded) ← equation original
      let canonical := mkAppN query.getAppFn (args.set! 1 count)
      let (value,checked) ← equation canonical
      let fn ← withLocalDeclD `count (mkConst ``Nat) fun count =>
        mkLambdaFVars #[count] (mkAppN query.getAppFn (args.set! 1 count))
      return ← save query value (← mkEqTrans (← mkCongrArg fn encoded) checked)
  if metadata query then
    for position in stringArguments query.getAppFn.constName! do
      let args := query.getAppArgs
      let original := args[position]!
      let literal ← literalName original
      if original != literal then
        let canonical := mkAppN query.getAppFn (args.set! position literal)
        let (value,checked) ← equation canonical
        let encoding ← DocumentFacts.equation original literal
        let fn ← withLocalDeclD `name (mkConst ``String) fun name =>
          mkLambdaFVars #[name] (mkAppN query.getAppFn (args.set! position name))
        return ← save query value (← mkEqTrans (← mkCongrArg fn encoding) checked)
  if query.isAppOfArity ``Sem.expectedWords 2 then
    let a := query.getAppArgs
    if let some result ← ExpectedWords.equation? a[0]! a[1]! then return result
    let source ← mkAppM ``Sem.Ir.Doc.methods #[a[0]!]
    if (← Source.find? source).isSome then throwError "tv.words.unprepared"
    -- Compatibility for handwritten documents without the production schedule.
    let value ← normalized query
    return ← save query value (← DocumentFacts.equation query value)
  if query.isAppOfArity ``Sem.findClass 2 then
    let a := query.getAppArgs
    let literal ← literalName a[1]!
    let value ← lookupValue a[0]! literal
    let selected ← lookupProof a[0]! literal
    let same ← DocumentFacts.equation a[1]! literal
    let fn ← mkAppM ``Sem.findClass #[a[0]!]
    let rewritten ← mkCongrArg fn same
    return ← save query value (← mkEqTrans rewritten selected)
  if query.isAppOfArity ``Sem.Ir.Doc.classes 1 then
    if ← preparedClasses query.appArg! then throwError "tv.class.index.unprepared"
    let table ← checkedIndex query.appArg!
    return (table.list,table.equation)
  if query.isAppOfArity ``Sem.classChain 2 then
    let a := query.getAppArgs
    let length ← mkAppM ``List.length #[← mkAppM ``Sem.Ir.Doc.classes #[a[0]!]]
    let (count,countEq) ← equation length
    let some size := count.rawNatLit? | throwError "nonliteral class count"
    let go ← mkAppM ``Sem.classChain.go #[a[0]!,mkNatLit (size + 1),a[1]!]
    let (value,checked) ← equation go
    let fn ← withLocalDeclD `n (mkConst ``Nat) fun n => do
      mkLambdaFVars #[n] (← mkAppM ``Sem.classChain.go #[a[0]!,← mkAppM ``HAdd.hAdd #[n,mkNatLit 1],a[1]!])
    let rewritten ← mkCongrArg fn countEq
    return ← save query value (mkExpectedPropHint (← mkEqTrans rewritten checked) (← mkEq query value))
  if query.isAppOfArity ``Sem.classChain.go 3 then
    let a := query.getAppArgs
    let n ← normalized a[1]!
    let some fuel := n.rawNatLit? | throwError "nonliteral class-chain bound"
    if fuel == 0 then return ← save query (← normalized query) (← mkEqRefl query)
    let name ← normalized a[2]!
    let .lit (.strVal text) := name | throwError "nonliteral class chain name"
    let terminal ← mkAppM ``Bool.or #[← mkAppM ``BEq.beq #[name,mkStrLit "java.lang.Object"],
      ← mkAppM ``BEq.beq #[name,mkStrLit "java.lang.Record"]]
    let terminalEq ← DocumentFacts.equation terminal (toExpr (text == "java.lang.Object" || text == "java.lang.Record"))
    let proof ← if text == "java.lang.Object" || text == "java.lang.Record" then
        mkAppM ``chain_root #[a[0]!,mkNatLit (fuel-1),name,terminalEq]
      else do
        let (found,foundEq) ← equation (← mkAppM ``Sem.findClass #[a[0]!,name])
        if found.isAppOfArity ``Option.some 2 then
          let c := found.appArg!
          let (rest,restEq) ← equation (← mkAppM ``Sem.classChain.go
            #[a[0]!,mkNatLit (fuel-1),← normalized (← mkAppM ``Sem.Ir.Class.super #[c])])
          mkAppM ``chain_step #[a[0]!,mkNatLit (fuel-1),name,c,rest,terminalEq,foundEq,restEq]
        else mkAppM ``chain_missing #[a[0]!,mkNatLit (fuel-1),name,terminalEq,foundEq]
    let rhs := (← inferType proof).getAppArgs[2]!
    let value ← normalized rhs
    return ← save query value (← mkEqTrans proof (← DocumentFacts.equation rhs value))
  if query.isAppOfArity ``Sem.Tv.noValueClassesGuarded 1 || query.isAppOfArity ``Sem.Tv.valueLayoutGuarded 1 then
    let doc := query.appArg!
    let classes ← mkAppM ``Sem.Ir.Doc.classes #[doc]
    let predicate := mkConst ``notValueCandidate
    let check ← mkAppM ``List.all #[classes,predicate]
    let (actual, checked) ← if ← preparedClasses doc then do
        let fact ← SourcePredicate.get classes predicate
        pure (toExpr fact.all, fact.allEquation)
      else do
        let actual ← normalized check
        pure (actual, ← DocumentFacts.equation check actual)
    if actual.isConstOf ``Bool.true then
      let rule := if query.isAppOfArity ``Sem.Tv.noValueClassesGuarded 1 then ``no_values_all_bad else ``layout_all_bad
      return ← save query actual (← mkAppM rule #[doc,checked])
  if query.isAppOfArity ``Sem.Tv.valueClassGuarded 2 then
    let a := query.getAppArgs
    let (found,selected) ← equation (← mkAppM ``Sem.findClass #[a[0]!,a[1]!])
    let step ← mkAppM ``guarded_selected #[a[0]!,a[1]!,found,selected]
    let rhs := (← inferType step).getAppArgs[2]!
    let (value,checked) ← equation rhs
    return ← save query value (← mkEqTrans step checked)
  if query.isAppOfArity ``treeNodes 2 then
    let a := query.getAppArgs
    if ← preparedClasses a[0]! then
      let nameQuery ← mkAppM ``Sem.Ir.Class.name #[a[1]!]
      let name ← literalName nameQuery
      let predicate ← mkAppM ``nodePredicate #[a[0]!, name]
      let source ← mkAppM ``Sem.Ir.Doc.classes #[a[0]!]
      let fact ← SourcePredicate.get source predicate
      let same ← DocumentFacts.equation nameQuery name
      let proof ← mkAppM ``tree_nodes_filter #[a[0]!, a[1]!, name, same,
        fact.filtered, fact.filterEquation]
      return ← save query fact.filtered proof
    let table ← checkedIndex a[0]!
    let (columns,indexed) ← nodeColumn equation a[0]!
    let nameQuery ← mkAppM ``Sem.Ir.Class.name #[a[1]!]
    let name ← literalName nameQuery
    let .lit (.strVal text) := name | throwError "nonliteral tree root"
    let chars := toExpr text.toList
    let encoding ← DocumentFacts.equation nameQuery (mkApp (mkConst ``String.ofList) chars)
    let picked ← mkAppM ``pickNodes #[table.list,columns,chars]
    let kept ← DocumentFacts.namedValue (← normalized picked)
    let checked ← DocumentFacts.equation picked kept
    let proof ← mkAppM ``tree_nodes_keys #[a[0]!,a[1]!,table.list,columns,chars,kept,table.equation,indexed,encoding,checked]
    return ← save query kept proof
  if query.isAppOfArity ``Sem.classTypeAt 4 then
    let a := query.getAppArgs
    let count ← normalized a[1]!
    let some fuel := count.rawNatLit? | throwError "nonliteral class bound"
    if fuel == 0 then return ← save query (mkConst ``Bool.false) (← mkEqRefl query)
    if let some proof ← cycleFalse? equation a[0]! a[2]! a[3]! then
      return ← save query (mkConst ``Bool.false) (mkApp proof count)
    let nameOk ← mkAppM ``Sem.className #[a[3]!]
    let valid ← normalized nameOk
    let checkedName ← DocumentFacts.equation nameOk valid
    let step ← if valid.isConstOf ``Bool.false then
        mkAppM ``class_type_bad_name #[a[0]!,mkNatLit (fuel-1),a[2]!,a[3]!,checkedName]
      else do
        let (found,selected) ← equation (← mkAppM ``Sem.findClass #[a[0]!,a[3]!])
        if found.isAppOf ``Option.none then
          mkAppM ``class_type_missing #[a[0]!,mkNatLit (fuel-1),a[2]!,a[3]!,checkedName,selected]
        else do
          let c := found.appArg!
          let sealedQuery ← mkAppM ``Sem.Ir.Class.sealed #[c]
          let sealedValue ← normalized sealedQuery
          let sealedEq ← DocumentFacts.equation sealedQuery sealedValue
          if sealedValue.isAppOf ``Option.none then
            mkAppM ``class_type_plain #[a[0]!,mkNatLit (fuel-1),a[2]!,a[3]!,c,checkedName,selected,sealedEq]
          else
            let (root,rootEq) ← equation (← mkAppM ``Sem.treeRoot #[a[0]!,a[3]!])
            if root.isAppOfArity ``Option.some 2 then
              let r := root.appArg!
              let (all,allEq) ← equation (← mkAppM ``Sem.variants #[a[0]!,← mkAppM ``Sem.Ir.Class.name #[r]])
              let (own,ownEq) ← equation (← mkAppM ``Sem.variants #[a[0]!,a[3]!])
              if all.isAppOfArity ``Option.some 2 && own.isAppOfArity ``Option.some 2 then
                let (nodes,nodesEq) ← equation (← mkAppM ``treeNodes #[a[0]!,r])
                mkAppM ``class_type_tree_ready #[a[0]!,mkNatLit (fuel-1),a[2]!,a[3]!,c,r,sealedValue.appArg!,
                  all.appArg!,own.appArg!,nodes,checkedName,selected,sealedEq,rootEq,allEq,ownEq,nodesEq]
              else
                mkAppM ``class_type_tree #[a[0]!,mkNatLit (fuel-1),a[2]!,a[3]!,c,sealedValue.appArg!,checkedName,selected,sealedEq]
            else
              mkAppM ``class_type_tree #[a[0]!,mkNatLit (fuel-1),a[2]!,a[3]!,c,sealedValue.appArg!,checkedName,selected,sealedEq]
    let rhs := (← inferType step).getAppArgs[2]!
    let (value,checked) ← equation rhs
    return ← save query value (← mkEqTrans step checked)
  if query.isAppOfArity ``Sem.variants.go 3 then
    let a := query.getAppArgs
    let count ← normalized a[1]!
    let some fuel := count.rawNatLit? | throwError "nonliteral class bound"
    if fuel == 0 then return ← save query (← normalized query) (← mkEqRefl query)
    let step ← mkAppM ``variants_step #[a[0]!,mkNatLit (fuel-1),a[2]!]
    let rhs := (← inferType step).getAppArgs[2]!
    let (value,checked) ← equation rhs
    return ← save query value (← mkEqTrans step checked)
  if query.isAppOfArity ``Sem.bridgeTy 2 then
    let a := query.getAppArgs
    let classes ← mkAppM ``Sem.Ir.Doc.classes #[a[0]!]
    let bound ← mkAppM ``HAdd.hAdd #[← mkAppM ``List.length #[classes],mkNatLit 256]
    let (count,checked) ← equation bound
    let (value,selected) ← equation (← mkAppM ``Sem.bridgeTy.go #[a[0]!,count,a[1]!])
    let fn ← withLocalDeclD `n (mkConst ``Nat) fun n =>
      mkLambdaFVars #[n] (mkAppN (mkConst ``Sem.bridgeTy.go) #[a[0]!,n,a[1]!])
    let proof ← mkEqTrans (← mkCongrArg fn checked) selected
    return ← save query value (mkExpectedPropHint proof (← mkEq query value))
  if query.isAppOfArity ``Sem.bridgeTy.go 3 then
    let a := query.getAppArgs
    let count ← normalized a[1]!
    let some fuel := count.rawNatLit? | throwError "nonliteral bridge bound"
    let ty ← withTransparency .all <| whnf a[2]!
    if fuel > 0 && (ty.isAppOfArity ``Sem.Ty.arr 1 || ty.isAppOfArity ``Sem.Ty.cls 1) then
      let rule := if ty.isAppOfArity ``Sem.Ty.arr 1 then ``bridge_array else ``bridge_class
      let step ← mkAppM rule #[a[0]!,mkNatLit (fuel-1),ty.appArg!]
      let rhs := (← inferType step).getAppArgs[2]!
      let (value,checked) ← equation rhs
      return ← save query value (← mkEqTrans step checked)
    let value ← normalized query
    return ← save query value (← DocumentFacts.equation query value)
  if query.isAppOfArity ``Sem.fieldsOf 2 then
    let a := query.getAppArgs
    let (chain,selected) ← equation (← mkAppM ``Sem.classChain #[a[0]!,a[1]!])
    let rewritten ← mkAppM ``fields_selected #[a[0]!,a[1]!,chain,selected]
    let rhs := (← inferType rewritten).getAppArgs[2]!
    let value ← normalized rhs
    return ← save query value (← mkEqTrans rewritten (← DocumentFacts.equation rhs value))
  if query.isAppOfArity ``Sem.subclass 3 then
    let a := query.getAppArgs
    let (found,selected) ← equation (← mkAppM ``Sem.findClass #[a[0]!,a[2]!])
    if found.isAppOf ``Option.none then
      let proof ← mkAppM ``subclass_missing #[a[0]!,a[1]!,a[2]!,selected]
      return ← save query (← mkAppOptM ``Option.none #[some (mkConst ``Bool)]) proof
    let (chain,parents) ← equation (← mkAppM ``Sem.classChain #[a[0]!,a[1]!])
    let rewritten ← mkAppM ``subclass_selected #[a[0]!,a[1]!,a[2]!,found,chain,selected,parents]
    let rhs := (← inferType rewritten).getAppArgs[2]!
    let value ← normalized rhs
    return ← save query value (← mkEqTrans rewritten (← DocumentFacts.equation rhs value))
  if query.getAppFn.isConst && query.getAppFn.constName!.toString == "Sem.Tv.ownerHasNoChildren" && query.getAppNumArgs == 2 then
    let a := query.getAppArgs
    if ← preparedClasses a[0]! then
      let name ← literalName a[1]!
      let source ← mkAppM ``Sem.Ir.Doc.classes #[a[0]!]
      let children ← PreparedClassWords.children source name
      let step ← mkAppM ``all_supers_children #[a[0]!, name, toExpr children.value, children.equation]
      let rhs := (← inferType step).getAppArgs[2]!
      let value := toExpr (!children.value)
      let checked ← mkEqTrans step (← DocumentFacts.equation rhs value)
      let fn := mkApp query.getAppFn a[0]!
      let same ← mkCongrArg fn (← DocumentFacts.equation a[1]! name)
      return ← save query value (mkExpectedPropHint (← mkEqTrans same checked) (← mkEq query value))
    let (supers,column) ← superColumn a[0]!
    let name ← normalized a[1]!
    let .lit (.strVal text) := name | throwError "nonliteral owner name"
    let chars := toExpr text.toList
    let encoding ← DocumentFacts.equation name (mkApp (mkConst ``String.ofList) chars)
    let rewritten ← mkAppM ``all_supers #[a[0]!,name,supers,column,chars,encoding]
    let rhs := (← inferType rewritten).getAppArgs[2]!
    let value ← normalized rhs
    return ← save query value (mkExpectedPropHint (← mkEqTrans rewritten (← DocumentFacts.equation rhs value)) (← mkEq query value))
  if query.isAppOfArity ``Sem.plainClass 2 then
    let a := query.getAppArgs
    if ← preparedClasses a[0]! then
      let nameQuery ← mkAppM ``Sem.Ir.Class.name #[a[1]!]
      let name ← literalName nameQuery
      let source ← mkAppM ``Sem.Ir.Doc.classes #[a[0]!]
      let children ← PreparedClassWords.children source name
      let predicate ← mkAppM ``List.any #[source]
      let fn ← withLocalDeclD `name (mkConst ``String) fun name => do
        mkLambdaFVars #[name] (mkApp predicate
          (mkApp (mkConst ``PreparedClassWords.superPredicate) name))
      let checked ← mkEqTrans (← mkCongrArg fn (← DocumentFacts.equation nameQuery name)) children.equation
      let step ← mkAppM ``plain_children #[a[0]!, a[1]!, toExpr children.value, checked]
      let rhs := (← inferType step).getAppArgs[2]!
      let value ← normalized rhs
      return ← save query value (← mkEqTrans step (← DocumentFacts.equation rhs value))
    let (supers,column) ← superColumn a[0]!
    let name ← normalized (← mkAppM ``Sem.Ir.Class.name #[a[1]!])
    let .lit (.strVal text) := name | throwError "nonliteral plain class name"
    let chars := toExpr text.toList
    let encoding ← DocumentFacts.equation (← mkAppM ``Sem.Ir.Class.name #[a[1]!])
      (mkApp (mkConst ``String.ofList) chars)
    let rewritten ← mkAppM ``plain_supers #[a[0]!,a[1]!,supers,column,chars,encoding]
    let rhs := (← inferType rewritten).getAppArgs[2]!
    let value ← normalized rhs
    return ← save query value (← mkEqTrans rewritten (← DocumentFacts.equation rhs value))
  let expanded ← if metadata query then
      withOptions (·.setBool `smartUnfolding false) <| withTransparency .all <| unfoldDefinition query
    else pure query
  let ctx ← Simp.mkContext (config := { zetaDelta := false })
  let (result,_) ← withTransparency .reducible <| Simp.main expanded ctx (methods := {
    pre := fun e => do
      -- Evaluate a branch only after its binder receives the selected row.
      if e.isLambda then return .done {expr := e}
      if e.isApp && e.getAppFn.isLambda then return .visit {expr := e.headBeta}
      let type ← inferType e
      if [``Sem.Ir.Doc, ``Sem.Ir.Method, ``Sem.Ir.MethodRecord, ``Sem.Ir.Class].any type.isConstOf then
        return .done {expr := e}
      if closedQuery e && (metadata e || metadataContainer e || e.isAppOfArity ``Sem.findClass 2 || e.isAppOfArity ``Sem.Ir.Doc.classes 1 ||
          (e.isAppOf ``List.length && e.appArg!.isAppOfArity ``Sem.Ir.Doc.classes 1)) then
        let (value,proof) ← equation e
        return .done {expr := value,proof? := some proof}
      if let some result ← shortCircuit? e then return .visit result
      if let some selected := pending e then
        if selected != e then
          let (value,checked) ← equation selected
          let fn ← withLocalDeclD `metadata (← inferType selected) fun x =>
            mkLambdaFVars #[x] (e.replace fun t => if t == selected then some x else none)
          let result := e.replace fun t => if t == selected then some value else none
          return .visit {expr := result,proof? := some (← mkCongrArg fn checked)}
      if e.isConst && e.constName!.toString.startsWith "_" then return .done {expr := e}
      if closedQuery e && !hasMetadata e then
        return .done {expr := (← withTransparency .all <| whnf e)}
      return .continue
    post := fun e => do
      -- Expose map/all/bind applications one step at a time, so a closed
      -- class query is replaced before a wrapper can reduce it itself.
      if closedQuery e && hasMetadata e &&
          (!e.getAppFn.isConst || metadataArity e.getAppFn.constName! == 0) then
        let next ← withTransparency .instances <| whnf e
        if next != e then return .visit {expr := next}
        if let some next ← withOptions (·.setBool `smartUnfolding false) <| withTransparency .all <| unfoldDefinition? e then
          if next != e then return .visit {expr := next}
      return .done {expr := e} })
  if hasMetadata result.expr then
    throwError "unreduced closed class metadata in {query.getAppFn}: {result.expr}"
  let reduced ← result.getProof
  let value ← normalized result.expr
  let rewritten ← mkEqTrans reduced (← DocumentFacts.equation result.expr value)
  return ← save query value (mkExpectedPropHint rewritten (← mkEq query value))

/-- A complete, checked ancestry table, or none without changing the
subclass rule when any record has an incomplete chain. -/
def completeTagColumn? (doc : Expr) : MetaM (Option (Expr × Expr)) :=
  tagColumn? equation doc

/-- Restrict the shared evaluator to metadata queries and wrappers containing
one. Ordinary expressions retain the original weak-head behavior. -/
def containsMetadata (e : Expr) : Bool :=
  hasMetadata e

private def usesPreparedPredicate (query : Expr) : MetaM Bool := do
  if query.isAppOfArity ``List.all 3 || query.isAppOfArity ``List.filter 3 then
    let source := query.getAppArgs[if query.isAppOfArity ``List.all 3 then 1 else 2]!
    if (← Source.find? source).isSome then return true
    if source.isAppOfArity ``treeNodes 2 then return ← preparedClasses source.getAppArgs[0]!
  return false

def value (query : Expr) : MetaM Expr := do
  if containsMetadata query || (← usesPreparedPredicate query) then return (← equation query).1
  withTransparency .all <| whnf query

/-- A reflexivity premise with class metadata is replaced by its named exact
equation, so the caller's kernel check does not search the document again. -/
def refl (query : Expr) : MetaM Expr := do
  if containsMetadata query || (← usesPreparedPredicate query) then return (← equation query).2
  mkEqRefl query

/-- Check the actual normalized result before returning an exact equation. -/
def eq (left right : Expr) : MetaM Expr := do
  if closedQuery left && closedQuery right &&
      (containsMetadata left || containsMetadata right ||
       (← usesPreparedPredicate left) || (← usesPreparedPredicate right)) then
    let (value,proof) ← equation left
    let (expected,checked) ← equation right
    unless ← isDefEq value expected do throwError "class metadata equation disagrees"
    return ← mkEqTrans proof (← mkEqSymm checked)
  unless ← withTransparency .all <| isDefEq left right do throwError "metadata equation disagrees"
  return mkExpectedPropHint (← mkEqRefl right) (← mkEq left right)

/-- Prepare one class-source node. A parent reads only named children;
the row evaluator is called only for a leaf's bounded records. -/
elab "achates_tv_class_predicate " source:term:max predicate:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let source ← Elab.Term.elabTerm source none
    let predicate ← Elab.Term.elabTerm predicate none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    let source ← instantiateMVars source
    let predicate ← instantiateMVars predicate
    let source ← if source.isAppOfArity ``treeNodes 2 then pure (← equation source).1
      else pure source
    let node ← Source.getStaged source
    unless node.element == mkConst ``Sem.Ir.Class do throwError "tv.class.predicate.type"
    -- Local checks read this record. Shared metadata in the other supported
    -- rows must already have its exact prepared facts.
    unless predicate.isConstOf ``notValueCandidate || predicate.isConstOf ``nodeFields ||
        predicate.isAppOfArity ``nodePredicate 2 ||
        predicate.isAppOfArity ``Sem.Tv.noValueRow 1 ||
        predicate.isAppOfArity ``Sem.Tv.layoutRow 1 ||
        predicate.isAppOfArity ``Sem.Tv.fieldTargetRow 2 do
      throwError "tv.class.predicate.kind"
    unless predicate.isConstOf ``notValueCandidate || predicate.isConstOf ``nodeFields do
      unless ← preparedClasses predicate.getAppArgs[0]! do
        throwError "tv.class.predicate.document"
    if predicate.isAppOfArity ``Sem.Tv.fieldTargetRow 2 then
      discard <| ClassSegments.preparePredicate source predicate equation
    else
      discard <| SourcePredicate.prepare source predicate equation

private theorem field_target_missing (doc : Sem.Ir.Doc) (name : String)
    (missing : Sem.findClass doc name = none) :
    doc.classes.all (Sem.Tv.fieldTargetRow doc name) = true := by
  apply List.all_eq_true.mpr
  intro row _
  simp [Sem.Tv.fieldTargetRow, Sem.subclass, missing]

private theorem field_target_bad_row (doc : Sem.Ir.Doc) (name : String)
    (c : Sem.Ir.Class) (selected : Sem.findClass doc name = some c)
    (own : Sem.Tv.fieldTargetRow doc name c = false) :
    doc.classes.all (Sem.Tv.fieldTargetRow doc name) = false := by
  have picked : doc.classes.find? (fun row => row.name == name) = some c := selected
  cases checked : doc.classes.all (Sem.Tv.fieldTargetRow doc name) with
  | false => rfl
  | true =>
    have good := List.all_eq_true.mp checked c (List.mem_of_find?_eq_some picked)
    simp [own] at good

private theorem field_target_childless (doc : Sem.Ir.Doc) (name : String)
    (c : Sem.Ir.Class) (selected : Sem.findClass doc name = some c)
    (none : doc.classes.any (fun row => row.super == name) = false)
    (own : Sem.Tv.fieldTargetRow doc name c = true) :
    doc.classes.all (Sem.Tv.fieldTargetRow doc name) = true := by
  have picked : doc.classes.find? (fun row => row.name == name) = some c := selected
  have key : c.name = name :=
    eq_of_beq (List.find?_some (p := fun row : Sem.Ir.Class => row.name == name) (a := c) picked)
  apply List.all_eq_true.mpr
  intro row _
  by_cases same : row.name = name
  · simpa only [Sem.Tv.fieldTargetRow, same, key] using own
  · simp [Sem.Tv.fieldTargetRow, PreparedSubclass.childless doc name row.name none same]

elab "achates_tv_field_target " doc:term:max name:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    let doc ← instantiateMVars doc
    let name := mkStrLit name.getString
    let source ← mkAppM ``Sem.Ir.Doc.classes #[doc]
    let predicate ← mkAppM ``Sem.Tv.fieldTargetRow #[doc, name]
    let (found, selected) ← equation (← mkAppM ``Sem.findClass #[doc, name])
    if found.isAppOfArity ``Option.none 1 then
      let proof ← mkAppM ``field_target_missing #[doc, name, selected]
      SourcePredicate.rememberAll source predicate true proof
    else
      unless found.isAppOfArity ``Option.some 2 do throwError "tv.class.field.target.result"
      let c := found.appArg!
      let (value, own) ← equation (mkApp predicate c)
      if value.isConstOf ``Bool.false then
        let proof ← mkAppM ``field_target_bad_row #[doc, name, c, selected, own]
        SourcePredicate.rememberAll source predicate false proof
      else
        unless value.isConstOf ``Bool.true do throwError "tv.class.field.target.boolean"
        let some children ← PreparedSuperclasses.children? source name | throwError "tv.super.index.unprepared"
        if children.value then throwError "tv.class.field.target.children"
        let proof ← mkAppM ``field_target_childless #[doc, name, c, selected, children.equation, own]
        SourcePredicate.rememberAll source predicate true proof

/-- A tree field check consumes one writer part and its prepared filtered
children. Both checks stay within that part's immediate source node. -/
elab "achates_tv_tree_fields " doc:term:max source:term:max name:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let source ← Elab.Term.elabTermEnsuringType source
      (mkApp (mkConst ``List [Level.zero]) (mkConst ``Sem.Ir.Class))
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    let doc ← instantiateMVars doc
    let source ← instantiateMVars source
    unless ← preparedClasses doc do throwError "tv.class.predicate.document"
    let predicate ← mkAppM ``nodePredicate #[doc, mkStrLit name.getString]
    let nodes ← ClassSegments.preparePredicate source predicate equation
    discard <| SourcePredicate.prepare nodes.filtered (mkConst ``nodeFields) equation

elab "achates_tv_tags " doc:term:max source:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let source ← Elab.Term.elabTermEnsuringType source
      (mkApp (mkConst ``List [Level.zero]) (mkConst ``Sem.Ir.Class))
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepareTagRows (← instantiateMVars doc) (← instantiateMVars source)

/-- One field position of one first-match record. This checks no other
class, discovers no route, and consumes named membership in the same mode. -/
def prepareClassTypeField (doc yes no mode name : Expr) (position : Nat) : MetaM Expr := do
  for input in [doc, yes, no, mode, name] do
    unless closedQuery input do throwError "tv.class.type.open"
  unless mode.isConstOf ``Bool.true || mode.isConstOf ``Bool.false do
    throwError "tv.class.type.mode"
  let .lit (.strVal _) := name | throwError "tv.class.type.name"
  let source ← mkAppM ``Sem.Ir.Doc.classes #[doc]
  discard <| Source.get source
  let selected ← SourceSelect.get source (← SourceSelect.predicate (mkConst ``Sem.Ir.Class) name)
  unless selected.value.isAppOfArity ``Option.some 2 do throwError "tv.class.type.missing"
  let c := selected.value.appArg!
  let found ← DocumentFacts.proof (mkExpectedPropHint selected.equation
    (← mkEq (← mkAppM ``Sem.findClass #[doc, name]) selected.value))
  let validQuery ← mkAppM ``Sem.className #[name]
  let valid ← normalized validQuery
  unless valid.isConstOf ``Bool.true do throwError "tv.class.type.classname"
  let validEq ← DocumentFacts.equation validQuery valid
  let sealedQuery ← mkAppM ``Sem.Ir.Class.sealed #[c]
  let sealedValue ← normalized sealedQuery
  unless sealedValue.isAppOfArity ``Option.none 1 do throwError "tv.class.type.plain"
  let sealedEq ← DocumentFacts.equation sealedQuery sealedValue
  let fieldQuery ← mkAppM ``getElem? #[← mkAppM ``Sem.Ir.Class.fields #[c], mkNatLit position]
  let field ← normalized fieldQuery
  unless field.isAppOfArity ``Option.some 2 do throwError "tv.class.type.field"
  let f := field.appArg!
  let positioned ← DocumentFacts.equation fieldQuery field
  let tyQuery ← mkAppM ``Sem.Ir.Field.ty #[f]
  let ty ← normalized tyQuery
  unless ty.isAppOfArity ``Sem.Ty.cls 1 do throwError "tv.class.type.field"
  let dependency ← DocumentFacts.proof (← mkAppM ``field_dependency
    #[doc, mode, name, c, mkNatLit position, f, ty.appArg!, validEq, found, sealedEq,
      positioned, ← DocumentFacts.equation tyQuery ty])
  PreparedClassType.prepareMember doc yes no mode name mode ty.appArg! dependency

elab "achates_tv_class_type_field " doc:term:max yes:term:max no:term:max mode:term:max name:str position:num : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let strings := mkApp (mkConst ``List [Level.zero]) (mkConst ``String)
    let yes ← Elab.Term.elabTermEnsuringType yes strings
    let no ← Elab.Term.elabTermEnsuringType no strings
    let mode ← Elab.Term.elabTermEnsuringType mode (mkConst ``Bool)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepareClassTypeField (← instantiateMVars doc) (← instantiateMVars yes)
      (← instantiateMVars no) (← instantiateMVars mode) (mkStrLit name.getString) position.getNat

/-- One necessary sealed edge, consuming exact completed root/variant facts
and named membership. No descendant list is searched or materialized. -/
def prepareClassTypeVariant (doc yes no mode name child : Expr) (valueEdge : Bool) : MetaM Expr := do
  for input in [doc, yes, no, mode, name, child] do
    unless closedQuery input do throwError "tv.class.type.open"
  unless mode.isConstOf ``Bool.true || mode.isConstOf ``Bool.false do
    throwError "tv.class.type.mode"
  for input in [name, child] do
    let .lit (.strVal _) := input | throwError "tv.class.type.name"
  let source ← mkAppM ``Sem.Ir.Doc.classes #[doc]
  discard <| Source.get source
  let selected ← SourceSelect.get source (← SourceSelect.predicate (mkConst ``Sem.Ir.Class) name)
  unless selected.value.isAppOfArity ``Option.some 2 do throwError "tv.class.type.missing"
  let c := selected.value.appArg!
  let found ← DocumentFacts.proof (mkExpectedPropHint selected.equation
    (← mkEq (← mkAppM ``Sem.findClass #[doc, name]) selected.value))
  let valid ← mkAppM ``Sem.className #[name]
  let validValue ← normalized valid
  unless validValue.isConstOf ``Bool.true do throwError "tv.class.type.classname"
  let validEq ← DocumentFacts.equation valid validValue
  let sealedQuery ← mkAppM ``Sem.Ir.Class.sealed #[c]
  let sealedValue ← withTransparency .all <| whnf sealedQuery
  unless sealedValue.isAppOfArity ``Option.some 2 do throwError "tv.class.type.sealed"
  let sealedEq ← DocumentFacts.equation sealedQuery sealedValue
  let parent ← PreparedTreeRoot.get doc name
  unless parent.value.isAppOfArity ``Option.some 2 do throwError "tv.class.type.root"
  let root := parent.value.appArg!
  let rootNameQuery ← mkAppM ``Sem.Ir.Class.name #[root]
  let rootName ← literalName rootNameQuery
  let all ← PreparedVariants.get doc rootName
  let own ← PreparedVariants.get doc name
  unless all.value.isAppOfArity ``Option.some 2 && own.value.isAppOfArity ``Option.some 2 do
    throwError "tv.class.type.variants"
  let variants := if valueEdge then own.value.appArg! else all.value.appArg!
  let member ← match ← PreparedVariantMask.contains? doc variants child with
    | some fact => pure fact
    | none => SourceContains.get variants child
  unless member.value do throwError "tv.class.type.not_variant"
  let membership ← mkAppM ``variant_member #[variants, child, member.equation]
  let allEq ← DocumentFacts.proof (mkExpectedPropHint all.equation
    (← mkEq (← mkAppM ``Sem.variants #[doc, rootNameQuery]) all.value))
  if valueEdge && !mode.isConstOf ``Bool.true then throwError "tv.class.type.mode"
  let (rule, args) := if valueEdge then (``value_variant_dependency, #[doc, name])
    else (``variant_dependency, #[doc, mode, name])
  let edge ← mkAppM rule (args ++ #[c, root, sealedValue.appArg!, all.value.appArg!, own.value.appArg!, child,
    validEq, found, sealedEq, parent.equation, allEq, own.equation, membership])
  PreparedClassType.prepareMember doc yes no mode name (toExpr valueEdge) child edge

elab "achates_tv_class_type_variant " doc:term:max yes:term:max no:term:max mode:term:max name:str
    child:str valueEdge:(" !")? : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let strings ← mkAppM ``List #[mkConst ``String]
    let yes ← Elab.Term.elabTermEnsuringType yes strings
    let no ← Elab.Term.elabTermEnsuringType no strings
    let mode ← Elab.Term.elabTermEnsuringType mode (mkConst ``Bool)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepareClassTypeVariant (← instantiateMVars doc) (← instantiateMVars yes)
      (← instantiateMVars no) (← instantiateMVars mode) (mkStrLit name.getString)
      (mkStrLit child.getString) valueEdge.isSome

end AchatesProof.Tv.ClassFacts
