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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnSummaryMutualWrite#evenPair([I[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnSummaryMutualWrite#oddPair([I[II)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnSummaryMutualWrite#evenPair([I[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnSummaryMutualWrite#oddPair([I[II)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnSummaryMutualWrite#evenPair([I[II)V"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnSummaryMutualWrite#evenPair([I[II)V" "ownership.OwnSummaryMutualWrite#oddPair([I[II)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnSummaryMutualWrite#evenPair([I[II)V" "ownership.OwnSummaryMutualWrite#evenPair([I[II)V" "ownership.OwnSummaryMutualWrite#oddPair([I[II)V"

achates_tv_active_leaf "active:ownership.OwnSummaryMutualWrite#evenPair([I[II)V:0" ["ownership.OwnSummaryMutualWrite#evenPair([I[II)V", "ownership.OwnSummaryMutualWrite#oddPair([I[II)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnSummaryMutualWrite#evenPair([I[II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnSummaryMutualWrite#evenPair([I[II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnSummaryMutualWrite#evenPair([I[II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnSummaryMutualWrite#evenPair([I[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnSummaryMutualWrite#evenPair([I[II)V:0") "ownership.OwnSummaryMutualWrite#evenPair([I[II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnSummaryMutualWrite#evenPair([I[II)V:0") "ownership.OwnSummaryMutualWrite#oddPair([I[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnSummaryMutualWrite#evenPair([I[II)V") (achates_tv_active% "active:ownership.OwnSummaryMutualWrite#evenPair([I[II)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnSummaryMutualWrite#oddPair([I[II)V") (achates_tv_active% "active:ownership.OwnSummaryMutualWrite#evenPair([I[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualWrite#evenPair([I[II)V:0") (achates_tv_active% "active:ownership.OwnSummaryMutualWrite#evenPair([I[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualWrite#evenPair([I[II)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnSummaryMutualWrite#evenPair([I[II)V" (achates_tv_active% "active:ownership.OwnSummaryMutualWrite#evenPair([I[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnSummaryMutualWrite#evenPair([I[II)V" (achates_tv_active% "active:ownership.OwnSummaryMutualWrite#evenPair([I[II)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnSummaryMutualWrite#evenPair([I[II)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnSummaryMutualWrite#evenPair([I[II)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnSummaryMutualWrite#evenPair([I[II)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnSummaryMutualWrite#oddPair([I[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualWrite#evenPair([I[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualWrite#evenPair([I[II)V:0") "ownership.OwnSummaryMutualWrite#evenPair([I[II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualWrite#evenPair([I[II)V:0") "ownership.OwnSummaryMutualWrite#oddPair([I[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualWrite#evenPair([I[II)V:0") (achates_tv_active% "active:ownership.OwnSummaryMutualWrite#evenPair([I[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualWrite#evenPair([I[II)V:0") "ownership.OwnSummaryMutualWrite#evenPair([I[II)V"

achates_tv_words _root_.Ir.doc "ownership.OwnSummaryMutualWrite#evenPair([I[II)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnSummaryMutualWrite#oddPair([I[II)V"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnSummaryMutualWrite#oddPair([I[II)V" "ownership.OwnSummaryMutualWrite#evenPair([I[II)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnSummaryMutualWrite#oddPair([I[II)V" "ownership.OwnSummaryMutualWrite#oddPair([I[II)V" "ownership.OwnSummaryMutualWrite#evenPair([I[II)V"

achates_tv_activation_included _root_.Ir.doc "ownership.OwnSummaryMutualWrite#oddPair([I[II)V" (achates_tv_active% "active:ownership.OwnSummaryMutualWrite#evenPair([I[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnSummaryMutualWrite#oddPair([I[II)V" (achates_tv_active% "active:ownership.OwnSummaryMutualWrite#evenPair([I[II)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnSummaryMutualWrite#oddPair([I[II)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnSummaryMutualWrite#oddPair([I[II)V"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnSummaryMutualWrite#evenPair([I[II)V:0") "ownership.OwnSummaryMutualWrite#oddPair([I[II)V"

achates_tv_words _root_.Ir.doc "ownership.OwnSummaryMutualWrite#oddPair([I[II)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualWrite.evenPair 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualWrite.evenPair 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualWrite.evenPair
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualWrite.evenPair 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualWrite.evenPair 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualWrite.evenPair 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualWrite.evenPair 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualWrite.evenPair 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualWrite.evenPair 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualWrite.evenPair 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualWrite.evenPair
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualWrite.evenPair
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualWrite.evenPair
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualWrite.oddPair
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualWrite.oddPair
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualWrite.evenPair
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualWrite.oddPair
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualWrite.evenPair "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualWrite.oddPair "excluded"
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualWrite.evenPair "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualWrite.evenPair "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualWrite.evenPair "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualWrite.evenPair "method" 2
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualWrite.oddPair "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualWrite.oddPair "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualWrite.oddPair "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnSummaryMutualWrite.oddPair "method" 2

achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method1") _root_.ownership.OwnSummaryMutualWrite.evenPair "reference"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method2") _root_.ownership.OwnSummaryMutualWrite.oddPair "reference"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnSummaryMutualWrite#evenPair([I[II)V" _root_.ownership.OwnSummaryMutualWrite.evenPair

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnSummaryMutualWrite#oddPair([I[II)V" _root_.ownership.OwnSummaryMutualWrite.oddPair

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnSummaryMutualWrite#evenPair([I[II)V" _root_.ownership.OwnSummaryMutualWrite.evenPair _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnSummaryMutualWrite#evenPair([I[II)V" _root_.ownership.OwnSummaryMutualWrite.evenPair _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnSummaryMutualWrite#evenPair([I[II)V"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.isub,place.local,stmt.call,stmt.if,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnSummaryMutualWrite.evenPair.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnSummaryMutualWrite#evenPair([I[II)V" _root_.ownership.OwnSummaryMutualWrite.evenPair [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnSummaryMutualWrite#oddPair([I[II)V" _root_.ownership.OwnSummaryMutualWrite.oddPair _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnSummaryMutualWrite#oddPair([I[II)V" _root_.ownership.OwnSummaryMutualWrite.oddPair _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnSummaryMutualWrite#oddPair([I[II)V"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnSummaryMutualWrite.oddPair.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnSummaryMutualWrite#oddPair([I[II)V" _root_.ownership.OwnSummaryMutualWrite.oddPair [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
