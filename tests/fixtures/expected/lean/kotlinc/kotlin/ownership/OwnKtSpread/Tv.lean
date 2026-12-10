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

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.util.Arrays#copyOf([II)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnKtSpreadKt#direct()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnKtSpreadKt#spread([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnKtSpreadKt#total([I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtSpreadKt#direct()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtSpreadKt#spread([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtSpreadKt#total([I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnKtSpreadKt#direct()I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnKtSpreadKt#direct()I" "ownership.OwnKtSpreadKt#total([I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnKtSpreadKt#direct()I" "ownership.OwnKtSpreadKt#direct()I" "ownership.OwnKtSpreadKt#total([I)I"

achates_tv_active_leaf "active:ownership.OwnKtSpreadKt#direct()I:0" ["ownership.OwnKtSpreadKt#direct()I", "ownership.OwnKtSpreadKt#total([I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnKtSpreadKt#direct()I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnKtSpreadKt#direct()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnKtSpreadKt#direct()I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnKtSpreadKt#direct()I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnKtSpreadKt#direct()I:0") "ownership.OwnKtSpreadKt#direct()I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnKtSpreadKt#direct()I:0") "ownership.OwnKtSpreadKt#total([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnKtSpreadKt#direct()I") (achates_tv_active% "active:ownership.OwnKtSpreadKt#direct()I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnKtSpreadKt#total([I)I") (achates_tv_active% "active:ownership.OwnKtSpreadKt#direct()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtSpreadKt#direct()I:0") (achates_tv_active% "active:ownership.OwnKtSpreadKt#direct()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtSpreadKt#direct()I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnKtSpreadKt#direct()I" (achates_tv_active% "active:ownership.OwnKtSpreadKt#direct()I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnKtSpreadKt#direct()I" (achates_tv_active% "active:ownership.OwnKtSpreadKt#direct()I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnKtSpreadKt#direct()I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnKtSpreadKt#direct()I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnKtSpreadKt#direct()I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnKtSpreadKt#total([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtSpreadKt#direct()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtSpreadKt#direct()I:0") "ownership.OwnKtSpreadKt#direct()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtSpreadKt#direct()I:0") "ownership.OwnKtSpreadKt#total([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtSpreadKt#direct()I:0") (achates_tv_active% "active:ownership.OwnKtSpreadKt#direct()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtSpreadKt#direct()I:0") "ownership.OwnKtSpreadKt#direct()I"

achates_tv_words _root_.Ir.doc "ownership.OwnKtSpreadKt#direct()I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnKtSpreadKt#spread([I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnKtSpreadKt#spread([I)I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnKtSpreadKt#spread([I)I" "ownership.OwnKtSpreadKt#spread([I)I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnKtSpreadKt#spread([I)I" "ownership.OwnKtSpreadKt#total([I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnKtSpreadKt#spread([I)I" "ownership.OwnKtSpreadKt#spread([I)I" "ownership.OwnKtSpreadKt#total([I)I"

achates_tv_active_leaf "active:ownership.OwnKtSpreadKt#spread([I)I:0" ["java.util.Arrays#copyOf([II)[I", "ownership.OwnKtSpreadKt#spread([I)I", "ownership.OwnKtSpreadKt#total([I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnKtSpreadKt#spread([I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnKtSpreadKt#spread([I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:ownership.OwnKtSpreadKt#spread([I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnKtSpreadKt#spread([I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnKtSpreadKt#spread([I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnKtSpreadKt#spread([I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:ownership.OwnKtSpreadKt#spread([I)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnKtSpreadKt#spread([I)I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnKtSpreadKt#spread([I)I:0") "ownership.OwnKtSpreadKt#spread([I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnKtSpreadKt#spread([I)I:0") "ownership.OwnKtSpreadKt#total([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnKtSpreadKt#spread([I)I") (achates_tv_active% "active:ownership.OwnKtSpreadKt#spread([I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnKtSpreadKt#total([I)I") (achates_tv_active% "active:ownership.OwnKtSpreadKt#spread([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtSpreadKt#spread([I)I:0") (achates_tv_active% "active:ownership.OwnKtSpreadKt#spread([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtSpreadKt#spread([I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnKtSpreadKt#spread([I)I" (achates_tv_active% "active:ownership.OwnKtSpreadKt#spread([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnKtSpreadKt#spread([I)I" (achates_tv_active% "active:ownership.OwnKtSpreadKt#spread([I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnKtSpreadKt#spread([I)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnKtSpreadKt#spread([I)I"

achates_tv_route_record _root_.Ir.doc "java.util.Arrays#copyOf([II)[I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnKtSpreadKt#spread([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtSpreadKt#spread([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtSpreadKt#spread([I)I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtSpreadKt#spread([I)I:0") "ownership.OwnKtSpreadKt#spread([I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtSpreadKt#spread([I)I:0") "ownership.OwnKtSpreadKt#total([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtSpreadKt#spread([I)I:0") (achates_tv_active% "active:ownership.OwnKtSpreadKt#spread([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtSpreadKt#spread([I)I:0") "ownership.OwnKtSpreadKt#spread([I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnKtSpreadKt#spread([I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnKtSpreadKt#total([I)I"

achates_tv_active_leaf "active:ownership.OwnKtSpreadKt#total([I)I:0" ["ownership.OwnKtSpreadKt#total([I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnKtSpreadKt#total([I)I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnKtSpreadKt#total([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnKtSpreadKt#total([I)I:0") "ownership.OwnKtSpreadKt#total([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnKtSpreadKt#total([I)I") (achates_tv_active% "active:ownership.OwnKtSpreadKt#total([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtSpreadKt#total([I)I:0") (achates_tv_active% "active:ownership.OwnKtSpreadKt#total([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtSpreadKt#total([I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnKtSpreadKt#total([I)I" (achates_tv_active% "active:ownership.OwnKtSpreadKt#total([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnKtSpreadKt#total([I)I" (achates_tv_active% "active:ownership.OwnKtSpreadKt#total([I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnKtSpreadKt#total([I)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnKtSpreadKt#total([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtSpreadKt#total([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtSpreadKt#total([I)I:0") "ownership.OwnKtSpreadKt#total([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtSpreadKt#total([I)I:0") (achates_tv_active% "active:ownership.OwnKtSpreadKt#total([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtSpreadKt#total([I)I:0") "ownership.OwnKtSpreadKt#total([I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnKtSpreadKt#total([I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnKtSpreadKt.total.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.ownership.OwnKtSpreadKt.total.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnKtSpreadKt.total.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnKtSpreadKt#direct()I" _root_.ownership.OwnKtSpreadKt.direct

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnKtSpreadKt#spread([I)I" _root_.ownership.OwnKtSpreadKt.spread

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnKtSpreadKt#total([I)I" _root_.ownership.OwnKtSpreadKt.total

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtSpreadKt#total([I)I" _root_.ownership.OwnKtSpreadKt.total _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtSpreadKt#total([I)I" _root_.ownership.OwnKtSpreadKt.total _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnKtSpreadKt#total([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnKtSpreadKt.total.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnKtSpreadKt#total([I)I" _root_.ownership.OwnKtSpreadKt.total [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtSpreadKt#direct()I" _root_.ownership.OwnKtSpreadKt.direct _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtSpreadKt#direct()I" _root_.ownership.OwnKtSpreadKt.direct _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnKtSpreadKt#direct()I"
-- tv-kinds: call.static,expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnKtSpreadKt.direct.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnKtSpreadKt#direct()I" _root_.ownership.OwnKtSpreadKt.direct [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtSpreadKt#spread([I)I" _root_.ownership.OwnKtSpreadKt.spread _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtSpreadKt#spread([I)I" _root_.ownership.OwnKtSpreadKt.spread _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnKtSpreadKt#spread([I)I"
-- tv-kinds: call.jdk,call.static,expr.alen,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnKtSpreadKt.spread.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnKtSpreadKt#spread([I)I" _root_.ownership.OwnKtSpreadKt.spread [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
