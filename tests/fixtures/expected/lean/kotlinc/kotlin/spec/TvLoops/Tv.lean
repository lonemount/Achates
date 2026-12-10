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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvLoopsKt#breakAndContinue(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvLoopsKt#doWhile(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvLoopsKt#labeledBreak(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvLoopsKt#labeledContinue(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvLoopsKt#longCounter(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvLoopsKt#nested(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvLoopsKt#noExitReturn([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvLoopsKt#noExitThrows([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvLoopsKt#threeDeep(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvLoopsKt#breakAndContinue(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvLoopsKt#doWhile(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvLoopsKt#labeledBreak(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvLoopsKt#labeledContinue(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvLoopsKt#longCounter(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvLoopsKt#nested(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvLoopsKt#noExitReturn([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvLoopsKt#noExitThrows([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvLoopsKt#threeDeep(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvLoopsKt#breakAndContinue(I)I"

achates_tv_active_leaf "active:spec.TvLoopsKt#breakAndContinue(I)I:0" ["spec.TvLoopsKt#breakAndContinue(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvLoopsKt#breakAndContinue(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvLoopsKt#breakAndContinue(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvLoopsKt#breakAndContinue(I)I:0") "spec.TvLoopsKt#breakAndContinue(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvLoopsKt#breakAndContinue(I)I") (achates_tv_active% "active:spec.TvLoopsKt#breakAndContinue(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#breakAndContinue(I)I:0") (achates_tv_active% "active:spec.TvLoopsKt#breakAndContinue(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#breakAndContinue(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvLoopsKt#breakAndContinue(I)I" (achates_tv_active% "active:spec.TvLoopsKt#breakAndContinue(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvLoopsKt#breakAndContinue(I)I" (achates_tv_active% "active:spec.TvLoopsKt#breakAndContinue(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvLoopsKt#breakAndContinue(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvLoopsKt#breakAndContinue(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvLoopsKt#breakAndContinue(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#breakAndContinue(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#breakAndContinue(I)I:0") "spec.TvLoopsKt#breakAndContinue(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#breakAndContinue(I)I:0") (achates_tv_active% "active:spec.TvLoopsKt#breakAndContinue(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#breakAndContinue(I)I:0") "spec.TvLoopsKt#breakAndContinue(I)I"

achates_tv_words _root_.Ir.doc "spec.TvLoopsKt#breakAndContinue(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvLoopsKt#doWhile(I)I"

achates_tv_active_leaf "active:spec.TvLoopsKt#doWhile(I)I:0" ["spec.TvLoopsKt#doWhile(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvLoopsKt#doWhile(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvLoopsKt#doWhile(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvLoopsKt#doWhile(I)I:0") "spec.TvLoopsKt#doWhile(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvLoopsKt#doWhile(I)I") (achates_tv_active% "active:spec.TvLoopsKt#doWhile(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#doWhile(I)I:0") (achates_tv_active% "active:spec.TvLoopsKt#doWhile(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#doWhile(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvLoopsKt#doWhile(I)I" (achates_tv_active% "active:spec.TvLoopsKt#doWhile(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvLoopsKt#doWhile(I)I" (achates_tv_active% "active:spec.TvLoopsKt#doWhile(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvLoopsKt#doWhile(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvLoopsKt#doWhile(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvLoopsKt#doWhile(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#doWhile(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#doWhile(I)I:0") "spec.TvLoopsKt#doWhile(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#doWhile(I)I:0") (achates_tv_active% "active:spec.TvLoopsKt#doWhile(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#doWhile(I)I:0") "spec.TvLoopsKt#doWhile(I)I"

achates_tv_words _root_.Ir.doc "spec.TvLoopsKt#doWhile(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvLoopsKt#labeledBreak(II)I"

achates_tv_active_leaf "active:spec.TvLoopsKt#labeledBreak(II)I:0" ["spec.TvLoopsKt#labeledBreak(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvLoopsKt#labeledBreak(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvLoopsKt#labeledBreak(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvLoopsKt#labeledBreak(II)I:0") "spec.TvLoopsKt#labeledBreak(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvLoopsKt#labeledBreak(II)I") (achates_tv_active% "active:spec.TvLoopsKt#labeledBreak(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#labeledBreak(II)I:0") (achates_tv_active% "active:spec.TvLoopsKt#labeledBreak(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#labeledBreak(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvLoopsKt#labeledBreak(II)I" (achates_tv_active% "active:spec.TvLoopsKt#labeledBreak(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvLoopsKt#labeledBreak(II)I" (achates_tv_active% "active:spec.TvLoopsKt#labeledBreak(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvLoopsKt#labeledBreak(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvLoopsKt#labeledBreak(II)I"

achates_tv_route_record _root_.Ir.doc "spec.TvLoopsKt#labeledBreak(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#labeledBreak(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#labeledBreak(II)I:0") "spec.TvLoopsKt#labeledBreak(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#labeledBreak(II)I:0") (achates_tv_active% "active:spec.TvLoopsKt#labeledBreak(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#labeledBreak(II)I:0") "spec.TvLoopsKt#labeledBreak(II)I"

achates_tv_words _root_.Ir.doc "spec.TvLoopsKt#labeledBreak(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvLoopsKt#labeledContinue(II)I"

achates_tv_active_leaf "active:spec.TvLoopsKt#labeledContinue(II)I:0" ["spec.TvLoopsKt#labeledContinue(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvLoopsKt#labeledContinue(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvLoopsKt#labeledContinue(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvLoopsKt#labeledContinue(II)I:0") "spec.TvLoopsKt#labeledContinue(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvLoopsKt#labeledContinue(II)I") (achates_tv_active% "active:spec.TvLoopsKt#labeledContinue(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#labeledContinue(II)I:0") (achates_tv_active% "active:spec.TvLoopsKt#labeledContinue(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#labeledContinue(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvLoopsKt#labeledContinue(II)I" (achates_tv_active% "active:spec.TvLoopsKt#labeledContinue(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvLoopsKt#labeledContinue(II)I" (achates_tv_active% "active:spec.TvLoopsKt#labeledContinue(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvLoopsKt#labeledContinue(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvLoopsKt#labeledContinue(II)I"

achates_tv_route_record _root_.Ir.doc "spec.TvLoopsKt#labeledContinue(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#labeledContinue(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#labeledContinue(II)I:0") "spec.TvLoopsKt#labeledContinue(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#labeledContinue(II)I:0") (achates_tv_active% "active:spec.TvLoopsKt#labeledContinue(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#labeledContinue(II)I:0") "spec.TvLoopsKt#labeledContinue(II)I"

achates_tv_words _root_.Ir.doc "spec.TvLoopsKt#labeledContinue(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvLoopsKt#longCounter(J)J"

achates_tv_active_leaf "active:spec.TvLoopsKt#longCounter(J)J:0" ["spec.TvLoopsKt#longCounter(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.TvLoopsKt#longCounter(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvLoopsKt#longCounter(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvLoopsKt#longCounter(J)J:0") "spec.TvLoopsKt#longCounter(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvLoopsKt#longCounter(J)J") (achates_tv_active% "active:spec.TvLoopsKt#longCounter(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#longCounter(J)J:0") (achates_tv_active% "active:spec.TvLoopsKt#longCounter(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#longCounter(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvLoopsKt#longCounter(J)J" (achates_tv_active% "active:spec.TvLoopsKt#longCounter(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvLoopsKt#longCounter(J)J" (achates_tv_active% "active:spec.TvLoopsKt#longCounter(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.TvLoopsKt#longCounter(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.TvLoopsKt#longCounter(J)J"

achates_tv_route_record _root_.Ir.doc "spec.TvLoopsKt#longCounter(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#longCounter(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#longCounter(J)J:0") "spec.TvLoopsKt#longCounter(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#longCounter(J)J:0") (achates_tv_active% "active:spec.TvLoopsKt#longCounter(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#longCounter(J)J:0") "spec.TvLoopsKt#longCounter(J)J"

achates_tv_words _root_.Ir.doc "spec.TvLoopsKt#longCounter(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.TvLoopsKt#nested(I)I"

achates_tv_active_leaf "active:spec.TvLoopsKt#nested(I)I:0" ["spec.TvLoopsKt#nested(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvLoopsKt#nested(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvLoopsKt#nested(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvLoopsKt#nested(I)I:0") "spec.TvLoopsKt#nested(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvLoopsKt#nested(I)I") (achates_tv_active% "active:spec.TvLoopsKt#nested(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#nested(I)I:0") (achates_tv_active% "active:spec.TvLoopsKt#nested(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#nested(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvLoopsKt#nested(I)I" (achates_tv_active% "active:spec.TvLoopsKt#nested(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvLoopsKt#nested(I)I" (achates_tv_active% "active:spec.TvLoopsKt#nested(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvLoopsKt#nested(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvLoopsKt#nested(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvLoopsKt#nested(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#nested(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#nested(I)I:0") "spec.TvLoopsKt#nested(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#nested(I)I:0") (achates_tv_active% "active:spec.TvLoopsKt#nested(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#nested(I)I:0") "spec.TvLoopsKt#nested(I)I"

achates_tv_words _root_.Ir.doc "spec.TvLoopsKt#nested(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvLoopsKt#noExitReturn([II)I"

achates_tv_active_leaf "active:spec.TvLoopsKt#noExitReturn([II)I:0" ["spec.TvLoopsKt#noExitReturn([II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvLoopsKt#noExitReturn([II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvLoopsKt#noExitReturn([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvLoopsKt#noExitReturn([II)I:0") "spec.TvLoopsKt#noExitReturn([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvLoopsKt#noExitReturn([II)I") (achates_tv_active% "active:spec.TvLoopsKt#noExitReturn([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#noExitReturn([II)I:0") (achates_tv_active% "active:spec.TvLoopsKt#noExitReturn([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#noExitReturn([II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvLoopsKt#noExitReturn([II)I" (achates_tv_active% "active:spec.TvLoopsKt#noExitReturn([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvLoopsKt#noExitReturn([II)I" (achates_tv_active% "active:spec.TvLoopsKt#noExitReturn([II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvLoopsKt#noExitReturn([II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvLoopsKt#noExitReturn([II)I"

achates_tv_route_record _root_.Ir.doc "spec.TvLoopsKt#noExitReturn([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#noExitReturn([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#noExitReturn([II)I:0") "spec.TvLoopsKt#noExitReturn([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#noExitReturn([II)I:0") (achates_tv_active% "active:spec.TvLoopsKt#noExitReturn([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#noExitReturn([II)I:0") "spec.TvLoopsKt#noExitReturn([II)I"

achates_tv_words _root_.Ir.doc "spec.TvLoopsKt#noExitReturn([II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvLoopsKt#noExitThrows([I)I"

achates_tv_active_leaf "active:spec.TvLoopsKt#noExitThrows([I)I:0" ["spec.TvLoopsKt#noExitThrows([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvLoopsKt#noExitThrows([I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvLoopsKt#noExitThrows([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvLoopsKt#noExitThrows([I)I:0") "spec.TvLoopsKt#noExitThrows([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvLoopsKt#noExitThrows([I)I") (achates_tv_active% "active:spec.TvLoopsKt#noExitThrows([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#noExitThrows([I)I:0") (achates_tv_active% "active:spec.TvLoopsKt#noExitThrows([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#noExitThrows([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvLoopsKt#noExitThrows([I)I" (achates_tv_active% "active:spec.TvLoopsKt#noExitThrows([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvLoopsKt#noExitThrows([I)I" (achates_tv_active% "active:spec.TvLoopsKt#noExitThrows([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvLoopsKt#noExitThrows([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvLoopsKt#noExitThrows([I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvLoopsKt#noExitThrows([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#noExitThrows([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#noExitThrows([I)I:0") "spec.TvLoopsKt#noExitThrows([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#noExitThrows([I)I:0") (achates_tv_active% "active:spec.TvLoopsKt#noExitThrows([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#noExitThrows([I)I:0") "spec.TvLoopsKt#noExitThrows([I)I"

achates_tv_words _root_.Ir.doc "spec.TvLoopsKt#noExitThrows([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvLoopsKt#threeDeep(I)I"

achates_tv_active_leaf "active:spec.TvLoopsKt#threeDeep(I)I:0" ["spec.TvLoopsKt#threeDeep(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvLoopsKt#threeDeep(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvLoopsKt#threeDeep(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvLoopsKt#threeDeep(I)I:0") "spec.TvLoopsKt#threeDeep(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvLoopsKt#threeDeep(I)I") (achates_tv_active% "active:spec.TvLoopsKt#threeDeep(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#threeDeep(I)I:0") (achates_tv_active% "active:spec.TvLoopsKt#threeDeep(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#threeDeep(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvLoopsKt#threeDeep(I)I" (achates_tv_active% "active:spec.TvLoopsKt#threeDeep(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvLoopsKt#threeDeep(I)I" (achates_tv_active% "active:spec.TvLoopsKt#threeDeep(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvLoopsKt#threeDeep(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvLoopsKt#threeDeep(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvLoopsKt#threeDeep(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#threeDeep(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#threeDeep(I)I:0") "spec.TvLoopsKt#threeDeep(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#threeDeep(I)I:0") (achates_tv_active% "active:spec.TvLoopsKt#threeDeep(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoopsKt#threeDeep(I)I:0") "spec.TvLoopsKt#threeDeep(I)I"

achates_tv_words _root_.Ir.doc "spec.TvLoopsKt#threeDeep(I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.labeledContinue.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.labeledContinue.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.labeledContinue.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.labeledContinue.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.labeledContinue.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.labeledContinue.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.labeledContinue.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.labeledContinue.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.labeledContinue.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.labeledContinue.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.labeledContinue.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.labeledContinue.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.labeledContinue.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.labeledContinue.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.labeledContinue.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.labeledContinue.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.labeledContinue.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.labeledContinue.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.labeledContinue.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.labeledContinue.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.breakAndContinue.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvLoopsKt.breakAndContinue.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.breakAndContinue.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.doWhile.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvLoopsKt.doWhile.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.doWhile.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.labeledBreak.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvLoopsKt.labeledBreak.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.labeledBreak.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.labeledBreak.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvLoopsKt.labeledBreak.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.labeledBreak.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.labeledContinue.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvLoopsKt.labeledContinue.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.labeledContinue.loop2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.longCounter.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvLoopsKt.longCounter.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.longCounter.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.nested.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvLoopsKt.nested.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.nested.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.nested.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvLoopsKt.nested.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.nested.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.noExitReturn.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvLoopsKt.noExitReturn.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.noExitReturn.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.noExitThrows.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvLoopsKt.noExitThrows.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.noExitThrows.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.threeDeep.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvLoopsKt.threeDeep.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.threeDeep.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.threeDeep.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvLoopsKt.threeDeep.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.threeDeep.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.threeDeep.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvLoopsKt.threeDeep.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoopsKt.threeDeep.loop2

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.TvLoopsKt#breakAndContinue(I)I" _root_.spec.TvLoopsKt.breakAndContinue

achates_tv_scalar_entry _root_.Ir.doc "spec.TvLoopsKt#doWhile(I)I" _root_.spec.TvLoopsKt.doWhile

achates_tv_scalar_entry _root_.Ir.doc "spec.TvLoopsKt#labeledBreak(II)I" _root_.spec.TvLoopsKt.labeledBreak

achates_tv_scalar_entry _root_.Ir.doc "spec.TvLoopsKt#labeledContinue(II)I" _root_.spec.TvLoopsKt.labeledContinue

achates_tv_scalar_entry _root_.Ir.doc "spec.TvLoopsKt#longCounter(J)J" _root_.spec.TvLoopsKt.longCounter

achates_tv_scalar_entry _root_.Ir.doc "spec.TvLoopsKt#nested(I)I" _root_.spec.TvLoopsKt.nested

achates_tv_scalar_entry _root_.Ir.doc "spec.TvLoopsKt#noExitReturn([II)I" _root_.spec.TvLoopsKt.noExitReturn

achates_tv_scalar_entry _root_.Ir.doc "spec.TvLoopsKt#noExitThrows([I)I" _root_.spec.TvLoopsKt.noExitThrows

achates_tv_scalar_entry _root_.Ir.doc "spec.TvLoopsKt#threeDeep(I)I" _root_.spec.TvLoopsKt.threeDeep

-- tv-method: "spec.TvLoopsKt#breakAndContinue(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpge,op.icmpgt,op.icmpne,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvLoopsKt.breakAndContinue.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvLoopsKt#breakAndContinue(I)I" _root_.spec.TvLoopsKt.breakAndContinue [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvLoopsKt#doWhile(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvLoopsKt.doWhile.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvLoopsKt#doWhile(I)I" _root_.spec.TvLoopsKt.doWhile [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvLoopsKt#labeledBreak(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.imul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvLoopsKt.labeledBreak.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvLoopsKt#labeledBreak(II)I" _root_.spec.TvLoopsKt.labeledBreak [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvLoopsKt#labeledContinue(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvLoopsKt.labeledContinue.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvLoopsKt#labeledContinue(II)I" _root_.spec.TvLoopsKt.labeledContinue [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvLoopsKt#longCounter(J)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.icmpge,op.ladd,op.lcmp,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.TvLoopsKt.longCounter.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvLoopsKt#longCounter(J)J" _root_.spec.TvLoopsKt.longCounter [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvLoopsKt#nested(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvLoopsKt.nested.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvLoopsKt#nested(I)I" _root_.spec.TvLoopsKt.nested [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvLoopsKt#noExitReturn([II)I" _root_.spec.TvLoopsKt.noExitReturn _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvLoopsKt#noExitReturn([II)I" _root_.spec.TvLoopsKt.noExitReturn _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvLoopsKt#noExitReturn([II)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.TvLoopsKt.noExitReturn.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvLoopsKt#noExitReturn([II)I" _root_.spec.TvLoopsKt.noExitReturn [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvLoopsKt#noExitThrows([I)I" _root_.spec.TvLoopsKt.noExitThrows _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvLoopsKt#noExitThrows([I)I" _root_.spec.TvLoopsKt.noExitThrows _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvLoopsKt#noExitThrows([I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.loop,type.I,type.arr
-- tv-covered: yes
theorem spec.TvLoopsKt.noExitThrows.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvLoopsKt#noExitThrows([I)I" _root_.spec.TvLoopsKt.noExitThrows [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvLoopsKt#threeDeep(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvLoopsKt.threeDeep.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvLoopsKt#threeDeep(I)I" _root_.spec.TvLoopsKt.threeDeep [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
