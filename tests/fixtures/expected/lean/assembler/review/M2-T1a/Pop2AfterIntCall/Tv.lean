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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Pop2AfterIntCall#f(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Pop2AfterIntCall#g(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Pop2AfterIntCall#jumpTarget(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Pop2AfterIntCall#lg(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Pop2AfterIntCall#popAfterLong(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Pop2AfterIntCall#popNotNext(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Pop2AfterIntCall#f(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Pop2AfterIntCall#g(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Pop2AfterIntCall#jumpTarget(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Pop2AfterIntCall#lg(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Pop2AfterIntCall#popAfterLong(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Pop2AfterIntCall#popNotNext(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Pop2AfterIntCall#f(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Pop2AfterIntCall#f(I)I" "review.Pop2AfterIntCall#g(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Pop2AfterIntCall#f(I)I" "review.Pop2AfterIntCall#f(I)I" "review.Pop2AfterIntCall#g(I)I"

achates_tv_active_leaf "active:review.Pop2AfterIntCall#f(I)I:0" ["review.Pop2AfterIntCall#f(I)I", "review.Pop2AfterIntCall#g(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Pop2AfterIntCall#f(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Pop2AfterIntCall#f(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Pop2AfterIntCall#f(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Pop2AfterIntCall#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Pop2AfterIntCall#f(I)I:0") "review.Pop2AfterIntCall#f(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Pop2AfterIntCall#f(I)I:0") "review.Pop2AfterIntCall#g(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Pop2AfterIntCall#f(I)I") (achates_tv_active% "active:review.Pop2AfterIntCall#f(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Pop2AfterIntCall#g(I)I") (achates_tv_active% "active:review.Pop2AfterIntCall#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#f(I)I:0") (achates_tv_active% "active:review.Pop2AfterIntCall#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Pop2AfterIntCall#f(I)I" (achates_tv_active% "active:review.Pop2AfterIntCall#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Pop2AfterIntCall#f(I)I" (achates_tv_active% "active:review.Pop2AfterIntCall#f(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Pop2AfterIntCall#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Pop2AfterIntCall#f(I)I"

achates_tv_route_record _root_.Ir.doc "review.Pop2AfterIntCall#f(I)I"

achates_tv_route_record _root_.Ir.doc "review.Pop2AfterIntCall#g(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#f(I)I:0") "review.Pop2AfterIntCall#f(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#f(I)I:0") "review.Pop2AfterIntCall#g(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#f(I)I:0") (achates_tv_active% "active:review.Pop2AfterIntCall#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#f(I)I:0") "review.Pop2AfterIntCall#f(I)I"

achates_tv_words _root_.Ir.doc "review.Pop2AfterIntCall#f(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Pop2AfterIntCall#g(I)I"

achates_tv_active_leaf "active:review.Pop2AfterIntCall#g(I)I:0" ["review.Pop2AfterIntCall#g(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Pop2AfterIntCall#g(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Pop2AfterIntCall#g(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Pop2AfterIntCall#g(I)I:0") "review.Pop2AfterIntCall#g(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Pop2AfterIntCall#g(I)I") (achates_tv_active% "active:review.Pop2AfterIntCall#g(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#g(I)I:0") (achates_tv_active% "active:review.Pop2AfterIntCall#g(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#g(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Pop2AfterIntCall#g(I)I" (achates_tv_active% "active:review.Pop2AfterIntCall#g(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Pop2AfterIntCall#g(I)I" (achates_tv_active% "active:review.Pop2AfterIntCall#g(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Pop2AfterIntCall#g(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Pop2AfterIntCall#g(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#g(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#g(I)I:0") "review.Pop2AfterIntCall#g(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#g(I)I:0") (achates_tv_active% "active:review.Pop2AfterIntCall#g(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#g(I)I:0") "review.Pop2AfterIntCall#g(I)I"

achates_tv_words _root_.Ir.doc "review.Pop2AfterIntCall#g(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Pop2AfterIntCall#jumpTarget(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Pop2AfterIntCall#jumpTarget(I)I" "review.Pop2AfterIntCall#g(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Pop2AfterIntCall#jumpTarget(I)I" "review.Pop2AfterIntCall#jumpTarget(I)I" "review.Pop2AfterIntCall#g(I)I"

achates_tv_active_leaf "active:review.Pop2AfterIntCall#jumpTarget(I)I:0" ["review.Pop2AfterIntCall#g(I)I", "review.Pop2AfterIntCall#jumpTarget(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Pop2AfterIntCall#jumpTarget(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Pop2AfterIntCall#jumpTarget(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Pop2AfterIntCall#jumpTarget(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Pop2AfterIntCall#jumpTarget(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Pop2AfterIntCall#jumpTarget(I)I:0") "review.Pop2AfterIntCall#g(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Pop2AfterIntCall#jumpTarget(I)I:0") "review.Pop2AfterIntCall#jumpTarget(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Pop2AfterIntCall#g(I)I") (achates_tv_active% "active:review.Pop2AfterIntCall#jumpTarget(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Pop2AfterIntCall#jumpTarget(I)I") (achates_tv_active% "active:review.Pop2AfterIntCall#jumpTarget(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#jumpTarget(I)I:0") (achates_tv_active% "active:review.Pop2AfterIntCall#jumpTarget(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#jumpTarget(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Pop2AfterIntCall#jumpTarget(I)I" (achates_tv_active% "active:review.Pop2AfterIntCall#jumpTarget(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Pop2AfterIntCall#jumpTarget(I)I" (achates_tv_active% "active:review.Pop2AfterIntCall#jumpTarget(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Pop2AfterIntCall#jumpTarget(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Pop2AfterIntCall#jumpTarget(I)I"

achates_tv_route_record _root_.Ir.doc "review.Pop2AfterIntCall#jumpTarget(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#jumpTarget(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#jumpTarget(I)I:0") "review.Pop2AfterIntCall#g(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#jumpTarget(I)I:0") "review.Pop2AfterIntCall#jumpTarget(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#jumpTarget(I)I:0") (achates_tv_active% "active:review.Pop2AfterIntCall#jumpTarget(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#jumpTarget(I)I:0") "review.Pop2AfterIntCall#jumpTarget(I)I"

achates_tv_words _root_.Ir.doc "review.Pop2AfterIntCall#jumpTarget(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Pop2AfterIntCall#lg(J)J"

achates_tv_active_leaf "active:review.Pop2AfterIntCall#lg(J)J:0" ["review.Pop2AfterIntCall#lg(J)J"]

achates_tv_order_key (achates_tv_active% "active:review.Pop2AfterIntCall#lg(J)J:0") 0

achates_tv_order (achates_tv_active% "active:review.Pop2AfterIntCall#lg(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.Pop2AfterIntCall#lg(J)J:0") "review.Pop2AfterIntCall#lg(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Pop2AfterIntCall#lg(J)J") (achates_tv_active% "active:review.Pop2AfterIntCall#lg(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#lg(J)J:0") (achates_tv_active% "active:review.Pop2AfterIntCall#lg(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#lg(J)J:0")

achates_tv_activation_included _root_.Ir.doc "review.Pop2AfterIntCall#lg(J)J" (achates_tv_active% "active:review.Pop2AfterIntCall#lg(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.Pop2AfterIntCall#lg(J)J" (achates_tv_active% "active:review.Pop2AfterIntCall#lg(J)J:0")

achates_tv_reads _root_.Ir.doc "review.Pop2AfterIntCall#lg(J)J"

achates_tv_empty_reads _root_.Ir.doc "review.Pop2AfterIntCall#lg(J)J"

achates_tv_route_record _root_.Ir.doc "review.Pop2AfterIntCall#lg(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#lg(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#lg(J)J:0") "review.Pop2AfterIntCall#lg(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#lg(J)J:0") (achates_tv_active% "active:review.Pop2AfterIntCall#lg(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#lg(J)J:0") "review.Pop2AfterIntCall#lg(J)J"

achates_tv_words _root_.Ir.doc "review.Pop2AfterIntCall#lg(J)J"

achates_tv_activation_root _root_.Ir.doc "review.Pop2AfterIntCall#popAfterLong(J)I"

achates_tv_activation_edge _root_.Ir.doc "review.Pop2AfterIntCall#popAfterLong(J)I" "review.Pop2AfterIntCall#lg(J)J"

achates_tv_activation_reach _root_.Ir.doc "review.Pop2AfterIntCall#popAfterLong(J)I" "review.Pop2AfterIntCall#popAfterLong(J)I" "review.Pop2AfterIntCall#lg(J)J"

achates_tv_active_leaf "active:review.Pop2AfterIntCall#popAfterLong(J)I:0" ["review.Pop2AfterIntCall#lg(J)J", "review.Pop2AfterIntCall#popAfterLong(J)I"]

achates_tv_order_key (achates_tv_active% "active:review.Pop2AfterIntCall#popAfterLong(J)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Pop2AfterIntCall#popAfterLong(J)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Pop2AfterIntCall#popAfterLong(J)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Pop2AfterIntCall#popAfterLong(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Pop2AfterIntCall#popAfterLong(J)I:0") "review.Pop2AfterIntCall#lg(J)J"

achates_tv_reached_member (achates_tv_active% "active:review.Pop2AfterIntCall#popAfterLong(J)I:0") "review.Pop2AfterIntCall#popAfterLong(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Pop2AfterIntCall#lg(J)J") (achates_tv_active% "active:review.Pop2AfterIntCall#popAfterLong(J)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Pop2AfterIntCall#popAfterLong(J)I") (achates_tv_active% "active:review.Pop2AfterIntCall#popAfterLong(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#popAfterLong(J)I:0") (achates_tv_active% "active:review.Pop2AfterIntCall#popAfterLong(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#popAfterLong(J)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Pop2AfterIntCall#popAfterLong(J)I" (achates_tv_active% "active:review.Pop2AfterIntCall#popAfterLong(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Pop2AfterIntCall#popAfterLong(J)I" (achates_tv_active% "active:review.Pop2AfterIntCall#popAfterLong(J)I:0")

achates_tv_reads _root_.Ir.doc "review.Pop2AfterIntCall#popAfterLong(J)I"

achates_tv_empty_reads _root_.Ir.doc "review.Pop2AfterIntCall#popAfterLong(J)I"

achates_tv_route_record _root_.Ir.doc "review.Pop2AfterIntCall#popAfterLong(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#popAfterLong(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#popAfterLong(J)I:0") "review.Pop2AfterIntCall#lg(J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#popAfterLong(J)I:0") "review.Pop2AfterIntCall#popAfterLong(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#popAfterLong(J)I:0") (achates_tv_active% "active:review.Pop2AfterIntCall#popAfterLong(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#popAfterLong(J)I:0") "review.Pop2AfterIntCall#popAfterLong(J)I"

achates_tv_words _root_.Ir.doc "review.Pop2AfterIntCall#popAfterLong(J)I"

achates_tv_activation_root _root_.Ir.doc "review.Pop2AfterIntCall#popNotNext(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Pop2AfterIntCall#popNotNext(I)I" "review.Pop2AfterIntCall#g(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Pop2AfterIntCall#popNotNext(I)I" "review.Pop2AfterIntCall#popNotNext(I)I" "review.Pop2AfterIntCall#g(I)I"

achates_tv_active_leaf "active:review.Pop2AfterIntCall#popNotNext(I)I:0" ["review.Pop2AfterIntCall#g(I)I", "review.Pop2AfterIntCall#popNotNext(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Pop2AfterIntCall#popNotNext(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Pop2AfterIntCall#popNotNext(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Pop2AfterIntCall#popNotNext(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Pop2AfterIntCall#popNotNext(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Pop2AfterIntCall#popNotNext(I)I:0") "review.Pop2AfterIntCall#g(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Pop2AfterIntCall#popNotNext(I)I:0") "review.Pop2AfterIntCall#popNotNext(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Pop2AfterIntCall#g(I)I") (achates_tv_active% "active:review.Pop2AfterIntCall#popNotNext(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Pop2AfterIntCall#popNotNext(I)I") (achates_tv_active% "active:review.Pop2AfterIntCall#popNotNext(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#popNotNext(I)I:0") (achates_tv_active% "active:review.Pop2AfterIntCall#popNotNext(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#popNotNext(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Pop2AfterIntCall#popNotNext(I)I" (achates_tv_active% "active:review.Pop2AfterIntCall#popNotNext(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Pop2AfterIntCall#popNotNext(I)I" (achates_tv_active% "active:review.Pop2AfterIntCall#popNotNext(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Pop2AfterIntCall#popNotNext(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Pop2AfterIntCall#popNotNext(I)I"

achates_tv_route_record _root_.Ir.doc "review.Pop2AfterIntCall#popNotNext(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#popNotNext(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#popNotNext(I)I:0") "review.Pop2AfterIntCall#g(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#popNotNext(I)I:0") "review.Pop2AfterIntCall#popNotNext(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#popNotNext(I)I:0") (achates_tv_active% "active:review.Pop2AfterIntCall#popNotNext(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Pop2AfterIntCall#popNotNext(I)I:0") "review.Pop2AfterIntCall#popNotNext(I)I"

achates_tv_words _root_.Ir.doc "review.Pop2AfterIntCall#popNotNext(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Pop2AfterIntCall#f(I)I" _root_.review.Pop2AfterIntCall.f

achates_tv_scalar_entry _root_.Ir.doc "review.Pop2AfterIntCall#g(I)I" _root_.review.Pop2AfterIntCall.g

achates_tv_scalar_entry _root_.Ir.doc "review.Pop2AfterIntCall#jumpTarget(I)I" _root_.review.Pop2AfterIntCall.jumpTarget

achates_tv_scalar_entry _root_.Ir.doc "review.Pop2AfterIntCall#lg(J)J" _root_.review.Pop2AfterIntCall.lg

achates_tv_scalar_entry _root_.Ir.doc "review.Pop2AfterIntCall#popAfterLong(J)I" _root_.review.Pop2AfterIntCall.popAfterLong

achates_tv_scalar_entry _root_.Ir.doc "review.Pop2AfterIntCall#popNotNext(I)I" _root_.review.Pop2AfterIntCall.popNotNext

-- tv-method: "review.Pop2AfterIntCall#g(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem review.Pop2AfterIntCall.g.tv : _root_.Sem.tv _root_.Ir.doc "review.Pop2AfterIntCall#g(I)I" _root_.review.Pop2AfterIntCall.g [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Pop2AfterIntCall#f(I)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.Pop2AfterIntCall.f.tv : _root_.Sem.tv _root_.Ir.doc "review.Pop2AfterIntCall#f(I)I" _root_.review.Pop2AfterIntCall.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Pop2AfterIntCall#jumpTarget(I)I"
-- tv-kinds: call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.Pop2AfterIntCall.jumpTarget.tv : _root_.Sem.tv _root_.Ir.doc "review.Pop2AfterIntCall#jumpTarget(I)I" _root_.review.Pop2AfterIntCall.jumpTarget [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Pop2AfterIntCall#lg(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lmul,place.local,stmt.return,type.J
-- tv-covered: yes
theorem review.Pop2AfterIntCall.lg.tv : _root_.Sem.tv _root_.Ir.doc "review.Pop2AfterIntCall#lg(J)J" _root_.review.Pop2AfterIntCall.lg [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Pop2AfterIntCall#popAfterLong(J)I"
-- tv-kinds: call.static,expr.conv,expr.load,op.l2i,place.local,stmt.call,stmt.return,type.I,type.J
-- tv-covered: yes
theorem review.Pop2AfterIntCall.popAfterLong.tv : _root_.Sem.tv _root_.Ir.doc "review.Pop2AfterIntCall#popAfterLong(J)I" _root_.review.Pop2AfterIntCall.popAfterLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Pop2AfterIntCall#popNotNext(I)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.Pop2AfterIntCall.popNotNext.tv : _root_.Sem.tv _root_.Ir.doc "review.Pop2AfterIntCall#popNotNext(I)I" _root_.review.Pop2AfterIntCall.popNotNext [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
