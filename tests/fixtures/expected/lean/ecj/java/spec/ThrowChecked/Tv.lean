import AchatesProof
import Ir
import Funs

set_option maxRecDepth 16384
-- Translation validation, stage 4 (design m12-t1 sections 7 and 9).
-- Each record has a Lean string method id, sorted construct kinds, and coverage.

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 0

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 1

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 2

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 3

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowChecked#app(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowChecked#caller(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowChecked#declared(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowChecked#plain(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowChecked#withMessage(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Checked"

achates_tv_class_position _root_.Ir.doc "spec.Checked"

achates_tv_word_vertex _root_.Ir.doc "spec.Checked"

achates_tv_word_class_closed _root_.Ir.doc "spec.Checked"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowChecked#app(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowChecked#caller(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowChecked#declared(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowChecked#plain(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowChecked#withMessage(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowChecked#app(I)I"

achates_tv_active_leaf "active:spec.ThrowChecked#app(I)I:0" ["spec.ThrowChecked#app(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowChecked#app(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowChecked#app(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowChecked#app(I)I:0") "spec.ThrowChecked#app(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowChecked#app(I)I") (achates_tv_active% "active:spec.ThrowChecked#app(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowChecked#app(I)I:0") (achates_tv_active% "active:spec.ThrowChecked#app(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowChecked#app(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowChecked#app(I)I" (achates_tv_active% "active:spec.ThrowChecked#app(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowChecked#app(I)I" (achates_tv_active% "active:spec.ThrowChecked#app(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowChecked#app(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowChecked#app(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowChecked#app(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowChecked#app(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowChecked#app(I)I:0") "spec.ThrowChecked#app(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowChecked#app(I)I:0") (achates_tv_active% "active:spec.ThrowChecked#app(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowChecked#app(I)I:0") "spec.ThrowChecked#app(I)I"

achates_tv_words _root_.Ir.doc "spec.ThrowChecked#app(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowChecked#caller(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.ThrowChecked#caller(I)I" "spec.ThrowChecked#app(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.ThrowChecked#caller(I)I" "spec.ThrowChecked#caller(I)I" "spec.ThrowChecked#app(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.ThrowChecked#caller(I)I" "spec.ThrowChecked#declared(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.ThrowChecked#caller(I)I" "spec.ThrowChecked#caller(I)I" "spec.ThrowChecked#declared(I)I"

achates_tv_active_leaf "active:spec.ThrowChecked#caller(I)I:0" ["spec.ThrowChecked#app(I)I", "spec.ThrowChecked#caller(I)I", "spec.ThrowChecked#declared(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowChecked#caller(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.ThrowChecked#caller(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.ThrowChecked#caller(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.ThrowChecked#caller(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.ThrowChecked#caller(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.ThrowChecked#caller(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.ThrowChecked#caller(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowChecked#caller(I)I:0") "spec.ThrowChecked#app(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowChecked#caller(I)I:0") "spec.ThrowChecked#caller(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowChecked#caller(I)I:0") "spec.ThrowChecked#declared(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowChecked#app(I)I") (achates_tv_active% "active:spec.ThrowChecked#caller(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowChecked#caller(I)I") (achates_tv_active% "active:spec.ThrowChecked#caller(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowChecked#declared(I)I") (achates_tv_active% "active:spec.ThrowChecked#caller(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowChecked#caller(I)I:0") (achates_tv_active% "active:spec.ThrowChecked#caller(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowChecked#caller(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowChecked#caller(I)I" (achates_tv_active% "active:spec.ThrowChecked#caller(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowChecked#caller(I)I" (achates_tv_active% "active:spec.ThrowChecked#caller(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowChecked#caller(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowChecked#caller(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowChecked#caller(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowChecked#declared(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowChecked#caller(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowChecked#caller(I)I:0") "spec.ThrowChecked#app(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowChecked#caller(I)I:0") "spec.ThrowChecked#caller(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowChecked#caller(I)I:0") "spec.ThrowChecked#declared(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowChecked#caller(I)I:0") (achates_tv_active% "active:spec.ThrowChecked#caller(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowChecked#caller(I)I:0") "spec.ThrowChecked#caller(I)I"

achates_tv_words _root_.Ir.doc "spec.ThrowChecked#caller(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowChecked#declared(I)I"

achates_tv_active_leaf "active:spec.ThrowChecked#declared(I)I:0" ["spec.ThrowChecked#declared(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowChecked#declared(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowChecked#declared(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowChecked#declared(I)I:0") "spec.ThrowChecked#declared(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowChecked#declared(I)I") (achates_tv_active% "active:spec.ThrowChecked#declared(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowChecked#declared(I)I:0") (achates_tv_active% "active:spec.ThrowChecked#declared(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowChecked#declared(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowChecked#declared(I)I" (achates_tv_active% "active:spec.ThrowChecked#declared(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowChecked#declared(I)I" (achates_tv_active% "active:spec.ThrowChecked#declared(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowChecked#declared(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowChecked#declared(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowChecked#declared(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowChecked#declared(I)I:0") "spec.ThrowChecked#declared(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowChecked#declared(I)I:0") (achates_tv_active% "active:spec.ThrowChecked#declared(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowChecked#declared(I)I:0") "spec.ThrowChecked#declared(I)I"

achates_tv_words _root_.Ir.doc "spec.ThrowChecked#declared(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowChecked#plain(I)I"

achates_tv_active_leaf "active:spec.ThrowChecked#plain(I)I:0" ["spec.ThrowChecked#plain(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowChecked#plain(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowChecked#plain(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowChecked#plain(I)I:0") "spec.ThrowChecked#plain(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowChecked#plain(I)I") (achates_tv_active% "active:spec.ThrowChecked#plain(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowChecked#plain(I)I:0") (achates_tv_active% "active:spec.ThrowChecked#plain(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowChecked#plain(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowChecked#plain(I)I" (achates_tv_active% "active:spec.ThrowChecked#plain(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowChecked#plain(I)I" (achates_tv_active% "active:spec.ThrowChecked#plain(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowChecked#plain(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowChecked#plain(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowChecked#plain(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowChecked#plain(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowChecked#plain(I)I:0") "spec.ThrowChecked#plain(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowChecked#plain(I)I:0") (achates_tv_active% "active:spec.ThrowChecked#plain(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowChecked#plain(I)I:0") "spec.ThrowChecked#plain(I)I"

achates_tv_words _root_.Ir.doc "spec.ThrowChecked#plain(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowChecked#withMessage(I)I"

achates_tv_active_leaf "active:spec.ThrowChecked#withMessage(I)I:0" ["spec.ThrowChecked#withMessage(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowChecked#withMessage(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowChecked#withMessage(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowChecked#withMessage(I)I:0") "spec.ThrowChecked#withMessage(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowChecked#withMessage(I)I") (achates_tv_active% "active:spec.ThrowChecked#withMessage(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowChecked#withMessage(I)I:0") (achates_tv_active% "active:spec.ThrowChecked#withMessage(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowChecked#withMessage(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowChecked#withMessage(I)I" (achates_tv_active% "active:spec.ThrowChecked#withMessage(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowChecked#withMessage(I)I" (achates_tv_active% "active:spec.ThrowChecked#withMessage(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowChecked#withMessage(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowChecked#withMessage(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowChecked#withMessage(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowChecked#withMessage(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowChecked#withMessage(I)I:0") "spec.ThrowChecked#withMessage(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowChecked#withMessage(I)I:0") (achates_tv_active% "active:spec.ThrowChecked#withMessage(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowChecked#withMessage(I)I:0") "spec.ThrowChecked#withMessage(I)I"

achates_tv_words _root_.Ir.doc "spec.ThrowChecked#withMessage(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Exception"

achates_tv_class_position _root_.Ir.doc "java.lang.Exception"

achates_tv_class_chain _root_.Ir.doc "java.lang.Exception"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Exception"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Exception"

achates_tv_class_last _root_.Ir.doc "java.lang.Exception"

achates_tv_tree_root _root_.Ir.doc "java.lang.Exception"

achates_tv_class_fields _root_.Ir.doc "java.lang.Exception"

achates_tv_class_chain _root_.Ir.doc "spec.Checked"

achates_tv_subclass_index _root_.Ir.doc "spec.Checked"

achates_tv_class_node_index _root_.Ir.doc "spec.Checked"

achates_tv_class_last _root_.Ir.doc "spec.Checked"

achates_tv_tree_root _root_.Ir.doc "spec.Checked"

achates_tv_class_fields _root_.Ir.doc "spec.Checked"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Exception"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Checked"

achates_tv_variant_selected _root_.Ir.doc "spec.Checked"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "java.lang.Exception"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "java.lang.Exception"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Checked"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Checked"

achates_tv_exception _root_.Ir.doc "java.lang.Exception"

achates_tv_exception _root_.Ir.doc "spec.Checked"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowChecked#app(I)I" _root_.spec.ThrowChecked.app

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowChecked#caller(I)I" _root_.spec.ThrowChecked.caller

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowChecked#declared(I)I" _root_.spec.ThrowChecked.declared

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowChecked#plain(I)I" _root_.spec.ThrowChecked.plain

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowChecked#withMessage(I)I" _root_.spec.ThrowChecked.withMessage

-- tv-method: "spec.ThrowChecked#app(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpge,place.local,stmt.if,stmt.return,stmt.throw,type.I
-- tv-covered: yes
theorem spec.ThrowChecked.app.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowChecked#app(I)I" _root_.spec.ThrowChecked.app [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ThrowChecked#declared(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ThrowChecked.declared.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowChecked#declared(I)I" _root_.spec.ThrowChecked.declared [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ThrowChecked#caller(I)I"
-- tv-kinds: call.static,expr.binop,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.ThrowChecked.caller.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowChecked#caller(I)I" _root_.spec.ThrowChecked.caller [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ThrowChecked#plain(I)I"
-- tv-kinds: stmt.throw,type.I
-- tv-covered: yes
theorem spec.ThrowChecked.plain.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowChecked#plain(I)I" _root_.spec.ThrowChecked.plain [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ThrowChecked#withMessage(I)I"
-- tv-kinds: stmt.throw,type.I
-- tv-covered: yes
theorem spec.ThrowChecked.withMessage.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowChecked#withMessage(I)I" _root_.spec.ThrowChecked.withMessage [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
