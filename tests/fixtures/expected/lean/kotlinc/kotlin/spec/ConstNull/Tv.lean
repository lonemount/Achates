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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstNullKt#nullGuard(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstNullKt#nullNotTest()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstNullKt#nullTest()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstNullKt#nullThenFresh(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstNullKt#nullGuard(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstNullKt#nullNotTest()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstNullKt#nullTest()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstNullKt#nullThenFresh(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConstNullKt#nullGuard(I)I"

achates_tv_active_leaf "active:spec.ConstNullKt#nullGuard(I)I:0" ["spec.ConstNullKt#nullGuard(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstNullKt#nullGuard(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstNullKt#nullGuard(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstNullKt#nullGuard(I)I:0") "spec.ConstNullKt#nullGuard(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstNullKt#nullGuard(I)I") (achates_tv_active% "active:spec.ConstNullKt#nullGuard(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstNullKt#nullGuard(I)I:0") (achates_tv_active% "active:spec.ConstNullKt#nullGuard(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstNullKt#nullGuard(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstNullKt#nullGuard(I)I" (achates_tv_active% "active:spec.ConstNullKt#nullGuard(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstNullKt#nullGuard(I)I" (achates_tv_active% "active:spec.ConstNullKt#nullGuard(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConstNullKt#nullGuard(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstNullKt#nullGuard(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ConstNullKt#nullGuard(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstNullKt#nullGuard(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstNullKt#nullGuard(I)I:0") "spec.ConstNullKt#nullGuard(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstNullKt#nullGuard(I)I:0") (achates_tv_active% "active:spec.ConstNullKt#nullGuard(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstNullKt#nullGuard(I)I:0") "spec.ConstNullKt#nullGuard(I)I"

achates_tv_words _root_.Ir.doc "spec.ConstNullKt#nullGuard(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConstNullKt#nullNotTest()I"

achates_tv_active_leaf "active:spec.ConstNullKt#nullNotTest()I:0" ["spec.ConstNullKt#nullNotTest()I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstNullKt#nullNotTest()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstNullKt#nullNotTest()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstNullKt#nullNotTest()I:0") "spec.ConstNullKt#nullNotTest()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstNullKt#nullNotTest()I") (achates_tv_active% "active:spec.ConstNullKt#nullNotTest()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstNullKt#nullNotTest()I:0") (achates_tv_active% "active:spec.ConstNullKt#nullNotTest()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstNullKt#nullNotTest()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstNullKt#nullNotTest()I" (achates_tv_active% "active:spec.ConstNullKt#nullNotTest()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstNullKt#nullNotTest()I" (achates_tv_active% "active:spec.ConstNullKt#nullNotTest()I:0")

achates_tv_reads _root_.Ir.doc "spec.ConstNullKt#nullNotTest()I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstNullKt#nullNotTest()I"

achates_tv_route_record _root_.Ir.doc "spec.ConstNullKt#nullNotTest()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstNullKt#nullNotTest()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstNullKt#nullNotTest()I:0") "spec.ConstNullKt#nullNotTest()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstNullKt#nullNotTest()I:0") (achates_tv_active% "active:spec.ConstNullKt#nullNotTest()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstNullKt#nullNotTest()I:0") "spec.ConstNullKt#nullNotTest()I"

achates_tv_words _root_.Ir.doc "spec.ConstNullKt#nullNotTest()I"

achates_tv_activation_root _root_.Ir.doc "spec.ConstNullKt#nullTest()I"

achates_tv_active_leaf "active:spec.ConstNullKt#nullTest()I:0" ["spec.ConstNullKt#nullTest()I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstNullKt#nullTest()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstNullKt#nullTest()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstNullKt#nullTest()I:0") "spec.ConstNullKt#nullTest()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstNullKt#nullTest()I") (achates_tv_active% "active:spec.ConstNullKt#nullTest()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstNullKt#nullTest()I:0") (achates_tv_active% "active:spec.ConstNullKt#nullTest()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstNullKt#nullTest()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstNullKt#nullTest()I" (achates_tv_active% "active:spec.ConstNullKt#nullTest()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstNullKt#nullTest()I" (achates_tv_active% "active:spec.ConstNullKt#nullTest()I:0")

achates_tv_reads _root_.Ir.doc "spec.ConstNullKt#nullTest()I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstNullKt#nullTest()I"

achates_tv_route_record _root_.Ir.doc "spec.ConstNullKt#nullTest()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstNullKt#nullTest()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstNullKt#nullTest()I:0") "spec.ConstNullKt#nullTest()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstNullKt#nullTest()I:0") (achates_tv_active% "active:spec.ConstNullKt#nullTest()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstNullKt#nullTest()I:0") "spec.ConstNullKt#nullTest()I"

achates_tv_words _root_.Ir.doc "spec.ConstNullKt#nullTest()I"

achates_tv_activation_root _root_.Ir.doc "spec.ConstNullKt#nullThenFresh(I)I"

achates_tv_active_leaf "active:spec.ConstNullKt#nullThenFresh(I)I:0" ["spec.ConstNullKt#nullThenFresh(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstNullKt#nullThenFresh(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstNullKt#nullThenFresh(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstNullKt#nullThenFresh(I)I:0") "spec.ConstNullKt#nullThenFresh(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstNullKt#nullThenFresh(I)I") (achates_tv_active% "active:spec.ConstNullKt#nullThenFresh(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstNullKt#nullThenFresh(I)I:0") (achates_tv_active% "active:spec.ConstNullKt#nullThenFresh(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstNullKt#nullThenFresh(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstNullKt#nullThenFresh(I)I" (achates_tv_active% "active:spec.ConstNullKt#nullThenFresh(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstNullKt#nullThenFresh(I)I" (achates_tv_active% "active:spec.ConstNullKt#nullThenFresh(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConstNullKt#nullThenFresh(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstNullKt#nullThenFresh(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ConstNullKt#nullThenFresh(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstNullKt#nullThenFresh(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstNullKt#nullThenFresh(I)I:0") "spec.ConstNullKt#nullThenFresh(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstNullKt#nullThenFresh(I)I:0") (achates_tv_active% "active:spec.ConstNullKt#nullThenFresh(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstNullKt#nullThenFresh(I)I:0") "spec.ConstNullKt#nullThenFresh(I)I"

achates_tv_words _root_.Ir.doc "spec.ConstNullKt#nullThenFresh(I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstNullKt#nullGuard(I)I" _root_.spec.ConstNullKt.nullGuard

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstNullKt#nullNotTest()I" _root_.spec.ConstNullKt.nullNotTest

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstNullKt#nullTest()I" _root_.spec.ConstNullKt.nullTest

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstNullKt#nullThenFresh(I)I" _root_.spec.ConstNullKt.nullThenFresh

-- tv-method: "spec.ConstNullKt#nullGuard(I)I"
-- tv-kinds: expr.load,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConstNullKt.nullGuard.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstNullKt#nullGuard(I)I" _root_.spec.ConstNullKt.nullGuard [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstNullKt#nullNotTest()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConstNullKt.nullNotTest.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstNullKt#nullNotTest()I" _root_.spec.ConstNullKt.nullNotTest [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstNullKt#nullTest()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConstNullKt.nullTest.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstNullKt#nullTest()I" _root_.spec.ConstNullKt.nullTest [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstNullKt#nullThenFresh(I)I" _root_.spec.ConstNullKt.nullThenFresh _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstNullKt#nullThenFresh(I)I" _root_.spec.ConstNullKt.nullThenFresh _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ConstNullKt#nullThenFresh(I)I"
-- tv-kinds: expr.alen,expr.const,expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ConstNullKt.nullThenFresh.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstNullKt#nullThenFresh(I)I" _root_.spec.ConstNullKt.nullThenFresh [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
