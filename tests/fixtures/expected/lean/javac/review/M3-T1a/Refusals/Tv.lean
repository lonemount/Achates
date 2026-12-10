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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 5

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 6

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 7

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 8

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 9

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 10

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 11

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 12

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 13

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 14

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 14 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Refusals#identNull([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Refusals#objFromNull(Z[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Refusals#objFromNullUnused(Z[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Refusals#objLocal(Z[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Refusals#upcastRow([[I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Refusals#identNull([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Refusals#objFromNull(Z[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Refusals#objFromNullUnused(Z[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Refusals#objLocal(Z[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Refusals#upcastRow([[I)I"

achates_tv_activation_root _root_.Ir.doc "review.Refusals#identNull([I)I"

achates_tv_active_leaf "active:review.Refusals#identNull([I)I:0" ["review.Refusals#identNull([I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Refusals#identNull([I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Refusals#identNull([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Refusals#identNull([I)I:0") "review.Refusals#identNull([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Refusals#identNull([I)I") (achates_tv_active% "active:review.Refusals#identNull([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refusals#identNull([I)I:0") (achates_tv_active% "active:review.Refusals#identNull([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refusals#identNull([I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Refusals#identNull([I)I" (achates_tv_active% "active:review.Refusals#identNull([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Refusals#identNull([I)I" (achates_tv_active% "active:review.Refusals#identNull([I)I:0")

achates_tv_reads _root_.Ir.doc "review.Refusals#identNull([I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Refusals#identNull([I)I"

achates_tv_route_record _root_.Ir.doc "review.Refusals#identNull([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refusals#identNull([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refusals#identNull([I)I:0") "review.Refusals#identNull([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refusals#identNull([I)I:0") (achates_tv_active% "active:review.Refusals#identNull([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refusals#identNull([I)I:0") "review.Refusals#identNull([I)I"

achates_tv_words _root_.Ir.doc "review.Refusals#identNull([I)I"

achates_tv_activation_root _root_.Ir.doc "review.Refusals#objFromNull(Z[I)I"

achates_tv_active_leaf "active:review.Refusals#objFromNull(Z[I)I:0" ["review.Refusals#objFromNull(Z[I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Refusals#objFromNull(Z[I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Refusals#objFromNull(Z[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Refusals#objFromNull(Z[I)I:0") "review.Refusals#objFromNull(Z[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Refusals#objFromNull(Z[I)I") (achates_tv_active% "active:review.Refusals#objFromNull(Z[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refusals#objFromNull(Z[I)I:0") (achates_tv_active% "active:review.Refusals#objFromNull(Z[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refusals#objFromNull(Z[I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Refusals#objFromNull(Z[I)I" (achates_tv_active% "active:review.Refusals#objFromNull(Z[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Refusals#objFromNull(Z[I)I" (achates_tv_active% "active:review.Refusals#objFromNull(Z[I)I:0")

achates_tv_reads _root_.Ir.doc "review.Refusals#objFromNull(Z[I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Refusals#objFromNull(Z[I)I"

achates_tv_route_record _root_.Ir.doc "review.Refusals#objFromNull(Z[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refusals#objFromNull(Z[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refusals#objFromNull(Z[I)I:0") "review.Refusals#objFromNull(Z[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refusals#objFromNull(Z[I)I:0") (achates_tv_active% "active:review.Refusals#objFromNull(Z[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refusals#objFromNull(Z[I)I:0") "review.Refusals#objFromNull(Z[I)I"

achates_tv_words _root_.Ir.doc "review.Refusals#objFromNull(Z[I)I"

achates_tv_activation_root _root_.Ir.doc "review.Refusals#objFromNullUnused(Z[I)I"

achates_tv_active_leaf "active:review.Refusals#objFromNullUnused(Z[I)I:0" ["review.Refusals#objFromNullUnused(Z[I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Refusals#objFromNullUnused(Z[I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Refusals#objFromNullUnused(Z[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Refusals#objFromNullUnused(Z[I)I:0") "review.Refusals#objFromNullUnused(Z[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Refusals#objFromNullUnused(Z[I)I") (achates_tv_active% "active:review.Refusals#objFromNullUnused(Z[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refusals#objFromNullUnused(Z[I)I:0") (achates_tv_active% "active:review.Refusals#objFromNullUnused(Z[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refusals#objFromNullUnused(Z[I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Refusals#objFromNullUnused(Z[I)I" (achates_tv_active% "active:review.Refusals#objFromNullUnused(Z[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Refusals#objFromNullUnused(Z[I)I" (achates_tv_active% "active:review.Refusals#objFromNullUnused(Z[I)I:0")

achates_tv_reads _root_.Ir.doc "review.Refusals#objFromNullUnused(Z[I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Refusals#objFromNullUnused(Z[I)I"

achates_tv_route_record _root_.Ir.doc "review.Refusals#objFromNullUnused(Z[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refusals#objFromNullUnused(Z[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refusals#objFromNullUnused(Z[I)I:0") "review.Refusals#objFromNullUnused(Z[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refusals#objFromNullUnused(Z[I)I:0") (achates_tv_active% "active:review.Refusals#objFromNullUnused(Z[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refusals#objFromNullUnused(Z[I)I:0") "review.Refusals#objFromNullUnused(Z[I)I"

achates_tv_words _root_.Ir.doc "review.Refusals#objFromNullUnused(Z[I)I"

achates_tv_activation_root _root_.Ir.doc "review.Refusals#objLocal(Z[I)I"

achates_tv_active_leaf "active:review.Refusals#objLocal(Z[I)I:0" ["review.Refusals#objLocal(Z[I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Refusals#objLocal(Z[I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Refusals#objLocal(Z[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Refusals#objLocal(Z[I)I:0") "review.Refusals#objLocal(Z[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Refusals#objLocal(Z[I)I") (achates_tv_active% "active:review.Refusals#objLocal(Z[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refusals#objLocal(Z[I)I:0") (achates_tv_active% "active:review.Refusals#objLocal(Z[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refusals#objLocal(Z[I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Refusals#objLocal(Z[I)I" (achates_tv_active% "active:review.Refusals#objLocal(Z[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Refusals#objLocal(Z[I)I" (achates_tv_active% "active:review.Refusals#objLocal(Z[I)I:0")

achates_tv_reads _root_.Ir.doc "review.Refusals#objLocal(Z[I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Refusals#objLocal(Z[I)I"

achates_tv_route_record _root_.Ir.doc "review.Refusals#objLocal(Z[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refusals#objLocal(Z[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refusals#objLocal(Z[I)I:0") "review.Refusals#objLocal(Z[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refusals#objLocal(Z[I)I:0") (achates_tv_active% "active:review.Refusals#objLocal(Z[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refusals#objLocal(Z[I)I:0") "review.Refusals#objLocal(Z[I)I"

achates_tv_words _root_.Ir.doc "review.Refusals#objLocal(Z[I)I"

achates_tv_activation_root _root_.Ir.doc "review.Refusals#upcastRow([[I)I"

achates_tv_active_leaf "active:review.Refusals#upcastRow([[I)I:0" ["review.Refusals#upcastRow([[I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Refusals#upcastRow([[I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Refusals#upcastRow([[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Refusals#upcastRow([[I)I:0") "review.Refusals#upcastRow([[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Refusals#upcastRow([[I)I") (achates_tv_active% "active:review.Refusals#upcastRow([[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refusals#upcastRow([[I)I:0") (achates_tv_active% "active:review.Refusals#upcastRow([[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refusals#upcastRow([[I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Refusals#upcastRow([[I)I" (achates_tv_active% "active:review.Refusals#upcastRow([[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Refusals#upcastRow([[I)I" (achates_tv_active% "active:review.Refusals#upcastRow([[I)I:0")

achates_tv_reads _root_.Ir.doc "review.Refusals#upcastRow([[I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Refusals#upcastRow([[I)I"

achates_tv_route_record _root_.Ir.doc "review.Refusals#upcastRow([[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refusals#upcastRow([[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refusals#upcastRow([[I)I:0") "review.Refusals#upcastRow([[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refusals#upcastRow([[I)I:0") (achates_tv_active% "active:review.Refusals#upcastRow([[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refusals#upcastRow([[I)I:0") "review.Refusals#upcastRow([[I)I"

achates_tv_words _root_.Ir.doc "review.Refusals#upcastRow([[I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Refusals#identNull([I)I" _root_.review.Refusals.identNull

achates_tv_scalar_entry _root_.Ir.doc "review.Refusals#objFromNull(Z[I)I" _root_.review.Refusals.objFromNull

achates_tv_scalar_entry _root_.Ir.doc "review.Refusals#objFromNullUnused(Z[I)I" _root_.review.Refusals.objFromNullUnused

achates_tv_scalar_entry _root_.Ir.doc "review.Refusals#objLocal(Z[I)I" _root_.review.Refusals.objLocal

achates_tv_scalar_entry _root_.Ir.doc "review.Refusals#upcastRow([[I)I" _root_.review.Refusals.upcastRow

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Refusals#identNull([I)I" _root_.review.Refusals.identNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Refusals#identNull([I)I" _root_.review.Refusals.identNull _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Refusals#identNull([I)I"
-- tv-kinds: cond.nullcmp,expr.const,expr.load,op.isnull,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Refusals.identNull.tv : _root_.Sem.tv _root_.Ir.doc "review.Refusals#identNull([I)I" _root_.review.Refusals.identNull [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Refusals#objFromNull(Z[I)I" _root_.review.Refusals.objFromNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Refusals#objFromNull(Z[I)I" _root_.review.Refusals.objFromNull _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Refusals#objFromNull(Z[I)I"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.const,expr.conv,expr.load,op.icmpne,op.notnull,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem review.Refusals.objFromNull.tv : _root_.Sem.tv _root_.Ir.doc "review.Refusals#objFromNull(Z[I)I" _root_.review.Refusals.objFromNull [] [(.nonnull 1), (.unshared 1), (.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Refusals#objFromNullUnused(Z[I)I" _root_.review.Refusals.objFromNullUnused _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Refusals#objFromNullUnused(Z[I)I" _root_.review.Refusals.objFromNullUnused _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Refusals#objFromNullUnused(Z[I)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpne,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem review.Refusals.objFromNullUnused.tv : _root_.Sem.tv _root_.Ir.doc "review.Refusals#objFromNullUnused(Z[I)I" _root_.review.Refusals.objFromNullUnused [] [(.nonnull 1), (.unshared 1), (.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Refusals#objLocal(Z[I)I" _root_.review.Refusals.objLocal _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Refusals#objLocal(Z[I)I" _root_.review.Refusals.objLocal _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Refusals#objLocal(Z[I)I"
-- tv-kinds: cond.nullcmp,expr.const,expr.conv,expr.load,op.notnull,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem review.Refusals.objLocal.tv : _root_.Sem.tv _root_.Ir.doc "review.Refusals#objLocal(Z[I)I" _root_.review.Refusals.objLocal [] [(.nonnull 1), (.unshared 1), (.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Refusals#upcastRow([[I)I" _root_.review.Refusals.upcastRow _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Refusals#upcastRow([[I)I" _root_.review.Refusals.upcastRow _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Refusals#upcastRow([[I)I"
-- tv-kinds: expr.alen,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Refusals.upcastRow.tv : _root_.Sem.tv _root_.Ir.doc "review.Refusals#upcastRow([[I)I" _root_.review.Refusals.upcastRow [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
