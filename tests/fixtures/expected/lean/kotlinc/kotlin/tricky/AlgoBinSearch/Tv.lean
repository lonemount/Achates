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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoBinSearchKt#lowerBound([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoBinSearchKt#search([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoBinSearchKt#searchLong([JJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoBinSearchKt#searchSafe([II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoBinSearchKt#lowerBound([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoBinSearchKt#search([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoBinSearchKt#searchLong([JJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoBinSearchKt#searchSafe([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoBinSearchKt#lowerBound([II)I"

achates_tv_active_leaf "active:tricky.AlgoBinSearchKt#lowerBound([II)I:0" ["tricky.AlgoBinSearchKt#lowerBound([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoBinSearchKt#lowerBound([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoBinSearchKt#lowerBound([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoBinSearchKt#lowerBound([II)I:0") "tricky.AlgoBinSearchKt#lowerBound([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoBinSearchKt#lowerBound([II)I") (achates_tv_active% "active:tricky.AlgoBinSearchKt#lowerBound([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoBinSearchKt#lowerBound([II)I:0") (achates_tv_active% "active:tricky.AlgoBinSearchKt#lowerBound([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoBinSearchKt#lowerBound([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoBinSearchKt#lowerBound([II)I" (achates_tv_active% "active:tricky.AlgoBinSearchKt#lowerBound([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoBinSearchKt#lowerBound([II)I" (achates_tv_active% "active:tricky.AlgoBinSearchKt#lowerBound([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoBinSearchKt#lowerBound([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoBinSearchKt#lowerBound([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoBinSearchKt#lowerBound([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoBinSearchKt#lowerBound([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoBinSearchKt#lowerBound([II)I:0") "tricky.AlgoBinSearchKt#lowerBound([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoBinSearchKt#lowerBound([II)I:0") (achates_tv_active% "active:tricky.AlgoBinSearchKt#lowerBound([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoBinSearchKt#lowerBound([II)I:0") "tricky.AlgoBinSearchKt#lowerBound([II)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoBinSearchKt#lowerBound([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoBinSearchKt#search([II)I"

achates_tv_active_leaf "active:tricky.AlgoBinSearchKt#search([II)I:0" ["tricky.AlgoBinSearchKt#search([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoBinSearchKt#search([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoBinSearchKt#search([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoBinSearchKt#search([II)I:0") "tricky.AlgoBinSearchKt#search([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoBinSearchKt#search([II)I") (achates_tv_active% "active:tricky.AlgoBinSearchKt#search([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoBinSearchKt#search([II)I:0") (achates_tv_active% "active:tricky.AlgoBinSearchKt#search([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoBinSearchKt#search([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoBinSearchKt#search([II)I" (achates_tv_active% "active:tricky.AlgoBinSearchKt#search([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoBinSearchKt#search([II)I" (achates_tv_active% "active:tricky.AlgoBinSearchKt#search([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoBinSearchKt#search([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoBinSearchKt#search([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoBinSearchKt#search([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoBinSearchKt#search([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoBinSearchKt#search([II)I:0") "tricky.AlgoBinSearchKt#search([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoBinSearchKt#search([II)I:0") (achates_tv_active% "active:tricky.AlgoBinSearchKt#search([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoBinSearchKt#search([II)I:0") "tricky.AlgoBinSearchKt#search([II)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoBinSearchKt#search([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoBinSearchKt#searchLong([JJ)I"

achates_tv_active_leaf "active:tricky.AlgoBinSearchKt#searchLong([JJ)I:0" ["tricky.AlgoBinSearchKt#searchLong([JJ)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoBinSearchKt#searchLong([JJ)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoBinSearchKt#searchLong([JJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoBinSearchKt#searchLong([JJ)I:0") "tricky.AlgoBinSearchKt#searchLong([JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoBinSearchKt#searchLong([JJ)I") (achates_tv_active% "active:tricky.AlgoBinSearchKt#searchLong([JJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoBinSearchKt#searchLong([JJ)I:0") (achates_tv_active% "active:tricky.AlgoBinSearchKt#searchLong([JJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoBinSearchKt#searchLong([JJ)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoBinSearchKt#searchLong([JJ)I" (achates_tv_active% "active:tricky.AlgoBinSearchKt#searchLong([JJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoBinSearchKt#searchLong([JJ)I" (achates_tv_active% "active:tricky.AlgoBinSearchKt#searchLong([JJ)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoBinSearchKt#searchLong([JJ)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoBinSearchKt#searchLong([JJ)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoBinSearchKt#searchLong([JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoBinSearchKt#searchLong([JJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoBinSearchKt#searchLong([JJ)I:0") "tricky.AlgoBinSearchKt#searchLong([JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoBinSearchKt#searchLong([JJ)I:0") (achates_tv_active% "active:tricky.AlgoBinSearchKt#searchLong([JJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoBinSearchKt#searchLong([JJ)I:0") "tricky.AlgoBinSearchKt#searchLong([JJ)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoBinSearchKt#searchLong([JJ)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoBinSearchKt#searchSafe([II)I"

achates_tv_active_leaf "active:tricky.AlgoBinSearchKt#searchSafe([II)I:0" ["tricky.AlgoBinSearchKt#searchSafe([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoBinSearchKt#searchSafe([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoBinSearchKt#searchSafe([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoBinSearchKt#searchSafe([II)I:0") "tricky.AlgoBinSearchKt#searchSafe([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoBinSearchKt#searchSafe([II)I") (achates_tv_active% "active:tricky.AlgoBinSearchKt#searchSafe([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoBinSearchKt#searchSafe([II)I:0") (achates_tv_active% "active:tricky.AlgoBinSearchKt#searchSafe([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoBinSearchKt#searchSafe([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoBinSearchKt#searchSafe([II)I" (achates_tv_active% "active:tricky.AlgoBinSearchKt#searchSafe([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoBinSearchKt#searchSafe([II)I" (achates_tv_active% "active:tricky.AlgoBinSearchKt#searchSafe([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoBinSearchKt#searchSafe([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoBinSearchKt#searchSafe([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoBinSearchKt#searchSafe([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoBinSearchKt#searchSafe([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoBinSearchKt#searchSafe([II)I:0") "tricky.AlgoBinSearchKt#searchSafe([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoBinSearchKt#searchSafe([II)I:0") (achates_tv_active% "active:tricky.AlgoBinSearchKt#searchSafe([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoBinSearchKt#searchSafe([II)I:0") "tricky.AlgoBinSearchKt#searchSafe([II)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoBinSearchKt#searchSafe([II)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoBinSearchKt.lowerBound.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoBinSearchKt.lowerBound.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoBinSearchKt.lowerBound.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoBinSearchKt.search.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoBinSearchKt.search.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoBinSearchKt.search.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoBinSearchKt.searchLong.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoBinSearchKt.searchLong.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoBinSearchKt.searchLong.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoBinSearchKt.searchSafe.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoBinSearchKt.searchSafe.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoBinSearchKt.searchSafe.loop1

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoBinSearchKt#lowerBound([II)I" _root_.tricky.AlgoBinSearchKt.lowerBound

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoBinSearchKt#search([II)I" _root_.tricky.AlgoBinSearchKt.search

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoBinSearchKt#searchLong([JJ)I" _root_.tricky.AlgoBinSearchKt.searchLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoBinSearchKt#searchSafe([II)I" _root_.tricky.AlgoBinSearchKt.searchSafe

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoBinSearchKt#lowerBound([II)I" _root_.tricky.AlgoBinSearchKt.lowerBound _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoBinSearchKt#lowerBound([II)I" _root_.tricky.AlgoBinSearchKt.lowerBound _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoBinSearchKt#lowerBound([II)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.iushr,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.AlgoBinSearchKt.lowerBound.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoBinSearchKt#lowerBound([II)I" _root_.tricky.AlgoBinSearchKt.lowerBound [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoBinSearchKt#search([II)I" _root_.tricky.AlgoBinSearchKt.search _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoBinSearchKt#search([II)I" _root_.tricky.AlgoBinSearchKt.search _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoBinSearchKt#search([II)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.unop,op.iadd,op.icmpge,op.icmpgt,op.icmple,op.ineg,op.isub,op.iushr,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.AlgoBinSearchKt.search.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoBinSearchKt#search([II)I" _root_.tricky.AlgoBinSearchKt.search [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoBinSearchKt#searchLong([JJ)I" _root_.tricky.AlgoBinSearchKt.searchLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoBinSearchKt#searchLong([JJ)I" _root_.tricky.AlgoBinSearchKt.searchLong _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoBinSearchKt#searchLong([JJ)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.unop,op.iadd,op.icmpge,op.icmpgt,op.icmple,op.ineg,op.isub,op.iushr,op.lcmp,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem tricky.AlgoBinSearchKt.searchLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoBinSearchKt#searchLong([JJ)I" _root_.tricky.AlgoBinSearchKt.searchLong [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoBinSearchKt#searchSafe([II)I" _root_.tricky.AlgoBinSearchKt.searchSafe _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoBinSearchKt#searchSafe([II)I" _root_.tricky.AlgoBinSearchKt.searchSafe _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoBinSearchKt#searchSafe([II)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.unop,op.iadd,op.icmpge,op.icmpgt,op.icmple,op.idiv,op.ineg,op.isub,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.divisor,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.AlgoBinSearchKt.searchSafe.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoBinSearchKt#searchSafe([II)I" _root_.tricky.AlgoBinSearchKt.searchSafe [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
