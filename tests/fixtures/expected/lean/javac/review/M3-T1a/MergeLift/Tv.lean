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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.MergeLift#nullOne(Z[[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.MergeLift#unread(Z[[I[[J)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.MergeLift#nullOne(Z[[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.MergeLift#unread(Z[[I[[J)I"

achates_tv_activation_root _root_.Ir.doc "review.MergeLift#nullOne(Z[[I)I"

achates_tv_active_leaf "active:review.MergeLift#nullOne(Z[[I)I:0" ["review.MergeLift#nullOne(Z[[I)I"]

achates_tv_order_key (achates_tv_active% "active:review.MergeLift#nullOne(Z[[I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.MergeLift#nullOne(Z[[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.MergeLift#nullOne(Z[[I)I:0") "review.MergeLift#nullOne(Z[[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.MergeLift#nullOne(Z[[I)I") (achates_tv_active% "active:review.MergeLift#nullOne(Z[[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MergeLift#nullOne(Z[[I)I:0") (achates_tv_active% "active:review.MergeLift#nullOne(Z[[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MergeLift#nullOne(Z[[I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.MergeLift#nullOne(Z[[I)I" (achates_tv_active% "active:review.MergeLift#nullOne(Z[[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.MergeLift#nullOne(Z[[I)I" (achates_tv_active% "active:review.MergeLift#nullOne(Z[[I)I:0")

achates_tv_reads _root_.Ir.doc "review.MergeLift#nullOne(Z[[I)I"

achates_tv_empty_reads _root_.Ir.doc "review.MergeLift#nullOne(Z[[I)I"

achates_tv_route_record _root_.Ir.doc "review.MergeLift#nullOne(Z[[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MergeLift#nullOne(Z[[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MergeLift#nullOne(Z[[I)I:0") "review.MergeLift#nullOne(Z[[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MergeLift#nullOne(Z[[I)I:0") (achates_tv_active% "active:review.MergeLift#nullOne(Z[[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MergeLift#nullOne(Z[[I)I:0") "review.MergeLift#nullOne(Z[[I)I"

achates_tv_words _root_.Ir.doc "review.MergeLift#nullOne(Z[[I)I"

achates_tv_activation_root _root_.Ir.doc "review.MergeLift#unread(Z[[I[[J)I"

achates_tv_active_leaf "active:review.MergeLift#unread(Z[[I[[J)I:0" ["review.MergeLift#unread(Z[[I[[J)I"]

achates_tv_order_key (achates_tv_active% "active:review.MergeLift#unread(Z[[I[[J)I:0") 0

achates_tv_order (achates_tv_active% "active:review.MergeLift#unread(Z[[I[[J)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.MergeLift#unread(Z[[I[[J)I:0") "review.MergeLift#unread(Z[[I[[J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.MergeLift#unread(Z[[I[[J)I") (achates_tv_active% "active:review.MergeLift#unread(Z[[I[[J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MergeLift#unread(Z[[I[[J)I:0") (achates_tv_active% "active:review.MergeLift#unread(Z[[I[[J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MergeLift#unread(Z[[I[[J)I:0")

achates_tv_activation_included _root_.Ir.doc "review.MergeLift#unread(Z[[I[[J)I" (achates_tv_active% "active:review.MergeLift#unread(Z[[I[[J)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.MergeLift#unread(Z[[I[[J)I" (achates_tv_active% "active:review.MergeLift#unread(Z[[I[[J)I:0")

achates_tv_reads _root_.Ir.doc "review.MergeLift#unread(Z[[I[[J)I"

achates_tv_empty_reads _root_.Ir.doc "review.MergeLift#unread(Z[[I[[J)I"

achates_tv_route_record _root_.Ir.doc "review.MergeLift#unread(Z[[I[[J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MergeLift#unread(Z[[I[[J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MergeLift#unread(Z[[I[[J)I:0") "review.MergeLift#unread(Z[[I[[J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MergeLift#unread(Z[[I[[J)I:0") (achates_tv_active% "active:review.MergeLift#unread(Z[[I[[J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.MergeLift#unread(Z[[I[[J)I:0") "review.MergeLift#unread(Z[[I[[J)I"

achates_tv_words _root_.Ir.doc "review.MergeLift#unread(Z[[I[[J)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.MergeLift#nullOne(Z[[I)I" _root_.review.MergeLift.nullOne

achates_tv_scalar_entry _root_.Ir.doc "review.MergeLift#unread(Z[[I[[J)I" _root_.review.MergeLift.unread

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.MergeLift#nullOne(Z[[I)I" _root_.review.MergeLift.nullOne _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.MergeLift#nullOne(Z[[I)I" _root_.review.MergeLift.nullOne _root_.Sem.Tv.Direction.backward

-- tv-method: "review.MergeLift#nullOne(Z[[I)I"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.alen,expr.const,expr.conv,expr.load,op.icmpeq,op.notnull,op.ofBool,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem review.MergeLift.nullOne.tv : _root_.Sem.tv _root_.Ir.doc "review.MergeLift#nullOne(Z[[I)I" _root_.review.MergeLift.nullOne [] [(.nonnull 1), (.unshared 1), (.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.MergeLift#unread(Z[[I[[J)I" _root_.review.MergeLift.unread _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.MergeLift#unread(Z[[I[[J)I" _root_.review.MergeLift.unread _root_.Sem.Tv.Direction.backward

-- tv-method: "review.MergeLift#unread(Z[[I[[J)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.icmpeq,op.ofBool,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.J,type.Z,type.arr
-- tv-covered: yes
theorem review.MergeLift.unread.tv : _root_.Sem.tv _root_.Ir.doc "review.MergeLift#unread(Z[[I[[J)I" _root_.review.MergeLift.unread [] [(.nonnull 1), (.nonnull 2), (.unshared 1), (.unshared 2), (.disjoint 1 2), (.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
