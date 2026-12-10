import AchatesProof.Tv.WordClosure

namespace AchatesProof.Tv.WordClosureTests
open Lean Meta Elab Command
open AchatesProof.Tv

def a : Sem.Ir.Class := {
  name := "A", kind := "abstract",
  fields := [{name := "f", ty := .cls "B"}, {name := "g", ty := .cls "B"}]}
def b : Sem.Ir.Class := {name := "B", kind := "class"}
def c : Sem.Ir.Class := {name := "C", kind := "abstract", fields := [{name := "f", ty := .cls "C"}]}
def classes : List Sem.Ir.Class := [a, b, c]
def method : Sem.Ir.MethodRecord :=
  .lifted {id := "m", params := [{name := "x", ty := .cls "A"}, {name := "y", ty := .cls "C"}]}
def methods : List Sem.Ir.MethodRecord := [method]
def doc : Sem.Ir.Doc := {methods, classes}
def active : List String := ["m"]

achates_tv_source classes
achates_tv_writer_source doc.classes
achates_tv_order_key classes 0
achates_tv_order_key classes 1
achates_tv_order_key classes 2
achates_tv_order_merge classes 0 2
achates_tv_order_merge classes 2 2
achates_tv_order_merge classes 0 4
achates_tv_order classes
achates_tv_order doc.classes
achates_tv_super_slice classes 0
achates_tv_super_index classes
achates_tv_super_index doc.classes
achates_tv_select_ordered doc.classes "A"
achates_tv_select_ordered doc.classes "B"
achates_tv_select_ordered doc.classes "C"
achates_tv_word_vertex doc "A"
achates_tv_word_vertex doc "B"
achates_tv_word_vertex doc "C"
achates_tv_word_reaches doc "leaf" "A" "B"
achates_tv_word_class_closed doc "A"
achates_tv_word_class_closed doc "B"
achates_tv_word_class_closed doc "C"
achates_tv_word_closed_part doc classes
achates_tv_word_closed_part doc doc.classes

achates_tv_source methods
achates_tv_source doc.methods
achates_tv_source active
achates_tv_selected_record method
achates_tv_word_record method
achates_tv_contains active "m"
achates_tv_selected_member method active
achates_tv_word_member method active
achates_tv_selected_rows methods active
achates_tv_word_rows methods active
achates_tv_selected_rows doc.methods active
achates_tv_word_rows doc.methods active
achates_tv_word_scan_record doc method
achates_tv_word_scan_part doc methods active
achates_tv_word_scan_part doc doc.methods active

run_cmd liftTermElabM do
  let src ← mkAppM ``Sem.Ir.Doc.methods #[mkConst ``doc]
  let map ← mkAppM ``Sem.Tv.SelectedRows.selected #[mkConst ``active, mkConst ``Sem.Tv.SelectedRows.scanRow]
  let row ← SourceRows.get src map
  let scan ← PreparedWordScan.get row.value
  for leaf in [true, false] do
    let some (actual, eq) ← WordClosure.equation? leaf (mkConst ``doc) scan.names
      | throwError "missing selected scan"
    unless actual == leaf do throwError "selected scan disagrees"
    discard <| inferType eq

end AchatesProof.Tv.WordClosureTests
