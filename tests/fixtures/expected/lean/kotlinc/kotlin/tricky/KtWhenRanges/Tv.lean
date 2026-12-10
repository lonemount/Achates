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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtWhenRangesKt#atEnds(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtWhenRangesKt#bucket(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtWhenRangesKt#grade(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtWhenRangesKt#inOut(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtWhenRangesKt#longRange(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtWhenRangesKt#mixedBranches(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtWhenRangesKt#subjectUsed(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtWhenRangesKt#atEnds(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtWhenRangesKt#bucket(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtWhenRangesKt#grade(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtWhenRangesKt#inOut(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtWhenRangesKt#longRange(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtWhenRangesKt#mixedBranches(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtWhenRangesKt#subjectUsed(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtWhenRangesKt#atEnds(I)I"

achates_tv_active_leaf "active:tricky.KtWhenRangesKt#atEnds(I)I:0" ["tricky.KtWhenRangesKt#atEnds(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtWhenRangesKt#atEnds(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtWhenRangesKt#atEnds(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtWhenRangesKt#atEnds(I)I:0") "tricky.KtWhenRangesKt#atEnds(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtWhenRangesKt#atEnds(I)I") (achates_tv_active% "active:tricky.KtWhenRangesKt#atEnds(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#atEnds(I)I:0") (achates_tv_active% "active:tricky.KtWhenRangesKt#atEnds(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#atEnds(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtWhenRangesKt#atEnds(I)I" (achates_tv_active% "active:tricky.KtWhenRangesKt#atEnds(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtWhenRangesKt#atEnds(I)I" (achates_tv_active% "active:tricky.KtWhenRangesKt#atEnds(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtWhenRangesKt#atEnds(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtWhenRangesKt#atEnds(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtWhenRangesKt#atEnds(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#atEnds(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#atEnds(I)I:0") "tricky.KtWhenRangesKt#atEnds(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#atEnds(I)I:0") (achates_tv_active% "active:tricky.KtWhenRangesKt#atEnds(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#atEnds(I)I:0") "tricky.KtWhenRangesKt#atEnds(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtWhenRangesKt#atEnds(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtWhenRangesKt#bucket(I)I"

achates_tv_active_leaf "active:tricky.KtWhenRangesKt#bucket(I)I:0" ["tricky.KtWhenRangesKt#bucket(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtWhenRangesKt#bucket(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtWhenRangesKt#bucket(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtWhenRangesKt#bucket(I)I:0") "tricky.KtWhenRangesKt#bucket(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtWhenRangesKt#bucket(I)I") (achates_tv_active% "active:tricky.KtWhenRangesKt#bucket(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#bucket(I)I:0") (achates_tv_active% "active:tricky.KtWhenRangesKt#bucket(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#bucket(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtWhenRangesKt#bucket(I)I" (achates_tv_active% "active:tricky.KtWhenRangesKt#bucket(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtWhenRangesKt#bucket(I)I" (achates_tv_active% "active:tricky.KtWhenRangesKt#bucket(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtWhenRangesKt#bucket(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtWhenRangesKt#bucket(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtWhenRangesKt#bucket(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#bucket(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#bucket(I)I:0") "tricky.KtWhenRangesKt#bucket(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#bucket(I)I:0") (achates_tv_active% "active:tricky.KtWhenRangesKt#bucket(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#bucket(I)I:0") "tricky.KtWhenRangesKt#bucket(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtWhenRangesKt#bucket(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtWhenRangesKt#grade(I)I"

achates_tv_active_leaf "active:tricky.KtWhenRangesKt#grade(I)I:0" ["tricky.KtWhenRangesKt#grade(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtWhenRangesKt#grade(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtWhenRangesKt#grade(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtWhenRangesKt#grade(I)I:0") "tricky.KtWhenRangesKt#grade(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtWhenRangesKt#grade(I)I") (achates_tv_active% "active:tricky.KtWhenRangesKt#grade(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#grade(I)I:0") (achates_tv_active% "active:tricky.KtWhenRangesKt#grade(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#grade(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtWhenRangesKt#grade(I)I" (achates_tv_active% "active:tricky.KtWhenRangesKt#grade(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtWhenRangesKt#grade(I)I" (achates_tv_active% "active:tricky.KtWhenRangesKt#grade(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtWhenRangesKt#grade(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtWhenRangesKt#grade(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtWhenRangesKt#grade(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#grade(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#grade(I)I:0") "tricky.KtWhenRangesKt#grade(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#grade(I)I:0") (achates_tv_active% "active:tricky.KtWhenRangesKt#grade(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#grade(I)I:0") "tricky.KtWhenRangesKt#grade(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtWhenRangesKt#grade(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtWhenRangesKt#inOut(I)I"

achates_tv_active_leaf "active:tricky.KtWhenRangesKt#inOut(I)I:0" ["tricky.KtWhenRangesKt#inOut(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtWhenRangesKt#inOut(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtWhenRangesKt#inOut(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtWhenRangesKt#inOut(I)I:0") "tricky.KtWhenRangesKt#inOut(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtWhenRangesKt#inOut(I)I") (achates_tv_active% "active:tricky.KtWhenRangesKt#inOut(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#inOut(I)I:0") (achates_tv_active% "active:tricky.KtWhenRangesKt#inOut(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#inOut(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtWhenRangesKt#inOut(I)I" (achates_tv_active% "active:tricky.KtWhenRangesKt#inOut(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtWhenRangesKt#inOut(I)I" (achates_tv_active% "active:tricky.KtWhenRangesKt#inOut(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtWhenRangesKt#inOut(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtWhenRangesKt#inOut(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtWhenRangesKt#inOut(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#inOut(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#inOut(I)I:0") "tricky.KtWhenRangesKt#inOut(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#inOut(I)I:0") (achates_tv_active% "active:tricky.KtWhenRangesKt#inOut(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#inOut(I)I:0") "tricky.KtWhenRangesKt#inOut(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtWhenRangesKt#inOut(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtWhenRangesKt#longRange(J)I"

achates_tv_active_leaf "active:tricky.KtWhenRangesKt#longRange(J)I:0" ["tricky.KtWhenRangesKt#longRange(J)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtWhenRangesKt#longRange(J)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtWhenRangesKt#longRange(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtWhenRangesKt#longRange(J)I:0") "tricky.KtWhenRangesKt#longRange(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtWhenRangesKt#longRange(J)I") (achates_tv_active% "active:tricky.KtWhenRangesKt#longRange(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#longRange(J)I:0") (achates_tv_active% "active:tricky.KtWhenRangesKt#longRange(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#longRange(J)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtWhenRangesKt#longRange(J)I" (achates_tv_active% "active:tricky.KtWhenRangesKt#longRange(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtWhenRangesKt#longRange(J)I" (achates_tv_active% "active:tricky.KtWhenRangesKt#longRange(J)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtWhenRangesKt#longRange(J)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtWhenRangesKt#longRange(J)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtWhenRangesKt#longRange(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#longRange(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#longRange(J)I:0") "tricky.KtWhenRangesKt#longRange(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#longRange(J)I:0") (achates_tv_active% "active:tricky.KtWhenRangesKt#longRange(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#longRange(J)I:0") "tricky.KtWhenRangesKt#longRange(J)I"

achates_tv_words _root_.Ir.doc "tricky.KtWhenRangesKt#longRange(J)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtWhenRangesKt#mixedBranches(I)I"

achates_tv_active_leaf "active:tricky.KtWhenRangesKt#mixedBranches(I)I:0" ["tricky.KtWhenRangesKt#mixedBranches(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtWhenRangesKt#mixedBranches(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtWhenRangesKt#mixedBranches(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtWhenRangesKt#mixedBranches(I)I:0") "tricky.KtWhenRangesKt#mixedBranches(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtWhenRangesKt#mixedBranches(I)I") (achates_tv_active% "active:tricky.KtWhenRangesKt#mixedBranches(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#mixedBranches(I)I:0") (achates_tv_active% "active:tricky.KtWhenRangesKt#mixedBranches(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#mixedBranches(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtWhenRangesKt#mixedBranches(I)I" (achates_tv_active% "active:tricky.KtWhenRangesKt#mixedBranches(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtWhenRangesKt#mixedBranches(I)I" (achates_tv_active% "active:tricky.KtWhenRangesKt#mixedBranches(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtWhenRangesKt#mixedBranches(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtWhenRangesKt#mixedBranches(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtWhenRangesKt#mixedBranches(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#mixedBranches(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#mixedBranches(I)I:0") "tricky.KtWhenRangesKt#mixedBranches(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#mixedBranches(I)I:0") (achates_tv_active% "active:tricky.KtWhenRangesKt#mixedBranches(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#mixedBranches(I)I:0") "tricky.KtWhenRangesKt#mixedBranches(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtWhenRangesKt#mixedBranches(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtWhenRangesKt#subjectUsed(I)I"

achates_tv_active_leaf "active:tricky.KtWhenRangesKt#subjectUsed(I)I:0" ["tricky.KtWhenRangesKt#subjectUsed(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtWhenRangesKt#subjectUsed(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtWhenRangesKt#subjectUsed(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtWhenRangesKt#subjectUsed(I)I:0") "tricky.KtWhenRangesKt#subjectUsed(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtWhenRangesKt#subjectUsed(I)I") (achates_tv_active% "active:tricky.KtWhenRangesKt#subjectUsed(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#subjectUsed(I)I:0") (achates_tv_active% "active:tricky.KtWhenRangesKt#subjectUsed(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#subjectUsed(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtWhenRangesKt#subjectUsed(I)I" (achates_tv_active% "active:tricky.KtWhenRangesKt#subjectUsed(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtWhenRangesKt#subjectUsed(I)I" (achates_tv_active% "active:tricky.KtWhenRangesKt#subjectUsed(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtWhenRangesKt#subjectUsed(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtWhenRangesKt#subjectUsed(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtWhenRangesKt#subjectUsed(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#subjectUsed(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#subjectUsed(I)I:0") "tricky.KtWhenRangesKt#subjectUsed(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#subjectUsed(I)I:0") (achates_tv_active% "active:tricky.KtWhenRangesKt#subjectUsed(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenRangesKt#subjectUsed(I)I:0") "tricky.KtWhenRangesKt#subjectUsed(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtWhenRangesKt#subjectUsed(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtWhenRangesKt#atEnds(I)I" _root_.tricky.KtWhenRangesKt.atEnds

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtWhenRangesKt#bucket(I)I" _root_.tricky.KtWhenRangesKt.bucket

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtWhenRangesKt#grade(I)I" _root_.tricky.KtWhenRangesKt.grade

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtWhenRangesKt#inOut(I)I" _root_.tricky.KtWhenRangesKt.inOut

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtWhenRangesKt#longRange(J)I" _root_.tricky.KtWhenRangesKt.longRange

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtWhenRangesKt#mixedBranches(I)I" _root_.tricky.KtWhenRangesKt.mixedBranches

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtWhenRangesKt#subjectUsed(I)I" _root_.tricky.KtWhenRangesKt.subjectUsed

-- tv-method: "tricky.KtWhenRangesKt#atEnds(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpeq,op.icmpge,op.icmpgt,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtWhenRangesKt.atEnds.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtWhenRangesKt#atEnds(I)I" _root_.tricky.KtWhenRangesKt.atEnds [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtWhenRangesKt#bucket(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpeq,op.icmpge,op.icmpgt,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtWhenRangesKt.bucket.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtWhenRangesKt#bucket(I)I" _root_.tricky.KtWhenRangesKt.bucket [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtWhenRangesKt#grade(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmplt,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtWhenRangesKt.grade.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtWhenRangesKt#grade(I)I" _root_.tricky.KtWhenRangesKt.grade [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtWhenRangesKt#inOut(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpeq,op.icmpge,op.icmpgt,op.icmpne,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtWhenRangesKt.inOut.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtWhenRangesKt#inOut(I)I" _root_.tricky.KtWhenRangesKt.inOut [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtWhenRangesKt#longRange(J)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpeq,op.icmpge,op.icmpgt,op.lcmp,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.KtWhenRangesKt.longRange.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtWhenRangesKt#longRange(J)I" _root_.tricky.KtWhenRangesKt.longRange [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtWhenRangesKt#mixedBranches(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpeq,op.icmpge,op.icmpgt,op.icmpne,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtWhenRangesKt.mixedBranches.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtWhenRangesKt#mixedBranches(I)I" _root_.tricky.KtWhenRangesKt.mixedBranches [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtWhenRangesKt#subjectUsed(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.unop,op.iadd,op.icmpeq,op.icmpge,op.icmpgt,op.imul,op.ineg,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtWhenRangesKt.subjectUsed.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtWhenRangesKt#subjectUsed(I)I" _root_.tricky.KtWhenRangesKt.subjectUsed [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
