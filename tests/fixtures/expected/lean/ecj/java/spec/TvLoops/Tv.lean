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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvLoops#breakAndContinue(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvLoops#doWhile(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvLoops#labeledBreak(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvLoops#labeledContinue(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvLoops#longCounter(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvLoops#nested(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvLoops#noExitReturn([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvLoops#noExitThrows([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvLoops#threeDeep(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvLoops#zeroTimes(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvLoops#breakAndContinue(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvLoops#doWhile(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvLoops#labeledBreak(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvLoops#labeledContinue(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvLoops#longCounter(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvLoops#nested(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvLoops#noExitReturn([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvLoops#noExitThrows([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvLoops#threeDeep(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvLoops#zeroTimes(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvLoops#breakAndContinue(I)I"

achates_tv_active_leaf "active:spec.TvLoops#breakAndContinue(I)I:0" ["spec.TvLoops#breakAndContinue(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvLoops#breakAndContinue(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvLoops#breakAndContinue(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvLoops#breakAndContinue(I)I:0") "spec.TvLoops#breakAndContinue(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvLoops#breakAndContinue(I)I") (achates_tv_active% "active:spec.TvLoops#breakAndContinue(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#breakAndContinue(I)I:0") (achates_tv_active% "active:spec.TvLoops#breakAndContinue(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#breakAndContinue(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvLoops#breakAndContinue(I)I" (achates_tv_active% "active:spec.TvLoops#breakAndContinue(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvLoops#breakAndContinue(I)I" (achates_tv_active% "active:spec.TvLoops#breakAndContinue(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvLoops#breakAndContinue(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvLoops#breakAndContinue(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvLoops#breakAndContinue(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#breakAndContinue(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#breakAndContinue(I)I:0") "spec.TvLoops#breakAndContinue(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#breakAndContinue(I)I:0") (achates_tv_active% "active:spec.TvLoops#breakAndContinue(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#breakAndContinue(I)I:0") "spec.TvLoops#breakAndContinue(I)I"

achates_tv_words _root_.Ir.doc "spec.TvLoops#breakAndContinue(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvLoops#doWhile(I)I"

achates_tv_active_leaf "active:spec.TvLoops#doWhile(I)I:0" ["spec.TvLoops#doWhile(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvLoops#doWhile(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvLoops#doWhile(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvLoops#doWhile(I)I:0") "spec.TvLoops#doWhile(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvLoops#doWhile(I)I") (achates_tv_active% "active:spec.TvLoops#doWhile(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#doWhile(I)I:0") (achates_tv_active% "active:spec.TvLoops#doWhile(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#doWhile(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvLoops#doWhile(I)I" (achates_tv_active% "active:spec.TvLoops#doWhile(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvLoops#doWhile(I)I" (achates_tv_active% "active:spec.TvLoops#doWhile(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvLoops#doWhile(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvLoops#doWhile(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvLoops#doWhile(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#doWhile(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#doWhile(I)I:0") "spec.TvLoops#doWhile(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#doWhile(I)I:0") (achates_tv_active% "active:spec.TvLoops#doWhile(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#doWhile(I)I:0") "spec.TvLoops#doWhile(I)I"

achates_tv_words _root_.Ir.doc "spec.TvLoops#doWhile(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvLoops#labeledBreak(II)I"

achates_tv_active_leaf "active:spec.TvLoops#labeledBreak(II)I:0" ["spec.TvLoops#labeledBreak(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvLoops#labeledBreak(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvLoops#labeledBreak(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvLoops#labeledBreak(II)I:0") "spec.TvLoops#labeledBreak(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvLoops#labeledBreak(II)I") (achates_tv_active% "active:spec.TvLoops#labeledBreak(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#labeledBreak(II)I:0") (achates_tv_active% "active:spec.TvLoops#labeledBreak(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#labeledBreak(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvLoops#labeledBreak(II)I" (achates_tv_active% "active:spec.TvLoops#labeledBreak(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvLoops#labeledBreak(II)I" (achates_tv_active% "active:spec.TvLoops#labeledBreak(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvLoops#labeledBreak(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvLoops#labeledBreak(II)I"

achates_tv_route_record _root_.Ir.doc "spec.TvLoops#labeledBreak(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#labeledBreak(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#labeledBreak(II)I:0") "spec.TvLoops#labeledBreak(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#labeledBreak(II)I:0") (achates_tv_active% "active:spec.TvLoops#labeledBreak(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#labeledBreak(II)I:0") "spec.TvLoops#labeledBreak(II)I"

achates_tv_words _root_.Ir.doc "spec.TvLoops#labeledBreak(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvLoops#labeledContinue(II)I"

achates_tv_active_leaf "active:spec.TvLoops#labeledContinue(II)I:0" ["spec.TvLoops#labeledContinue(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvLoops#labeledContinue(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvLoops#labeledContinue(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvLoops#labeledContinue(II)I:0") "spec.TvLoops#labeledContinue(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvLoops#labeledContinue(II)I") (achates_tv_active% "active:spec.TvLoops#labeledContinue(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#labeledContinue(II)I:0") (achates_tv_active% "active:spec.TvLoops#labeledContinue(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#labeledContinue(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvLoops#labeledContinue(II)I" (achates_tv_active% "active:spec.TvLoops#labeledContinue(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvLoops#labeledContinue(II)I" (achates_tv_active% "active:spec.TvLoops#labeledContinue(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvLoops#labeledContinue(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvLoops#labeledContinue(II)I"

achates_tv_route_record _root_.Ir.doc "spec.TvLoops#labeledContinue(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#labeledContinue(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#labeledContinue(II)I:0") "spec.TvLoops#labeledContinue(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#labeledContinue(II)I:0") (achates_tv_active% "active:spec.TvLoops#labeledContinue(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#labeledContinue(II)I:0") "spec.TvLoops#labeledContinue(II)I"

achates_tv_words _root_.Ir.doc "spec.TvLoops#labeledContinue(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvLoops#longCounter(J)J"

achates_tv_active_leaf "active:spec.TvLoops#longCounter(J)J:0" ["spec.TvLoops#longCounter(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.TvLoops#longCounter(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvLoops#longCounter(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvLoops#longCounter(J)J:0") "spec.TvLoops#longCounter(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvLoops#longCounter(J)J") (achates_tv_active% "active:spec.TvLoops#longCounter(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#longCounter(J)J:0") (achates_tv_active% "active:spec.TvLoops#longCounter(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#longCounter(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvLoops#longCounter(J)J" (achates_tv_active% "active:spec.TvLoops#longCounter(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvLoops#longCounter(J)J" (achates_tv_active% "active:spec.TvLoops#longCounter(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.TvLoops#longCounter(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.TvLoops#longCounter(J)J"

achates_tv_route_record _root_.Ir.doc "spec.TvLoops#longCounter(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#longCounter(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#longCounter(J)J:0") "spec.TvLoops#longCounter(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#longCounter(J)J:0") (achates_tv_active% "active:spec.TvLoops#longCounter(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#longCounter(J)J:0") "spec.TvLoops#longCounter(J)J"

achates_tv_words _root_.Ir.doc "spec.TvLoops#longCounter(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.TvLoops#nested(I)I"

achates_tv_active_leaf "active:spec.TvLoops#nested(I)I:0" ["spec.TvLoops#nested(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvLoops#nested(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvLoops#nested(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvLoops#nested(I)I:0") "spec.TvLoops#nested(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvLoops#nested(I)I") (achates_tv_active% "active:spec.TvLoops#nested(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#nested(I)I:0") (achates_tv_active% "active:spec.TvLoops#nested(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#nested(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvLoops#nested(I)I" (achates_tv_active% "active:spec.TvLoops#nested(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvLoops#nested(I)I" (achates_tv_active% "active:spec.TvLoops#nested(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvLoops#nested(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvLoops#nested(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvLoops#nested(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#nested(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#nested(I)I:0") "spec.TvLoops#nested(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#nested(I)I:0") (achates_tv_active% "active:spec.TvLoops#nested(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#nested(I)I:0") "spec.TvLoops#nested(I)I"

achates_tv_words _root_.Ir.doc "spec.TvLoops#nested(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvLoops#noExitReturn([II)I"

achates_tv_active_leaf "active:spec.TvLoops#noExitReturn([II)I:0" ["spec.TvLoops#noExitReturn([II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvLoops#noExitReturn([II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvLoops#noExitReturn([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvLoops#noExitReturn([II)I:0") "spec.TvLoops#noExitReturn([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvLoops#noExitReturn([II)I") (achates_tv_active% "active:spec.TvLoops#noExitReturn([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#noExitReturn([II)I:0") (achates_tv_active% "active:spec.TvLoops#noExitReturn([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#noExitReturn([II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvLoops#noExitReturn([II)I" (achates_tv_active% "active:spec.TvLoops#noExitReturn([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvLoops#noExitReturn([II)I" (achates_tv_active% "active:spec.TvLoops#noExitReturn([II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvLoops#noExitReturn([II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvLoops#noExitReturn([II)I"

achates_tv_route_record _root_.Ir.doc "spec.TvLoops#noExitReturn([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#noExitReturn([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#noExitReturn([II)I:0") "spec.TvLoops#noExitReturn([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#noExitReturn([II)I:0") (achates_tv_active% "active:spec.TvLoops#noExitReturn([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#noExitReturn([II)I:0") "spec.TvLoops#noExitReturn([II)I"

achates_tv_words _root_.Ir.doc "spec.TvLoops#noExitReturn([II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvLoops#noExitThrows([I)I"

achates_tv_active_leaf "active:spec.TvLoops#noExitThrows([I)I:0" ["spec.TvLoops#noExitThrows([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvLoops#noExitThrows([I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvLoops#noExitThrows([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvLoops#noExitThrows([I)I:0") "spec.TvLoops#noExitThrows([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvLoops#noExitThrows([I)I") (achates_tv_active% "active:spec.TvLoops#noExitThrows([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#noExitThrows([I)I:0") (achates_tv_active% "active:spec.TvLoops#noExitThrows([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#noExitThrows([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvLoops#noExitThrows([I)I" (achates_tv_active% "active:spec.TvLoops#noExitThrows([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvLoops#noExitThrows([I)I" (achates_tv_active% "active:spec.TvLoops#noExitThrows([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvLoops#noExitThrows([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvLoops#noExitThrows([I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvLoops#noExitThrows([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#noExitThrows([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#noExitThrows([I)I:0") "spec.TvLoops#noExitThrows([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#noExitThrows([I)I:0") (achates_tv_active% "active:spec.TvLoops#noExitThrows([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#noExitThrows([I)I:0") "spec.TvLoops#noExitThrows([I)I"

achates_tv_words _root_.Ir.doc "spec.TvLoops#noExitThrows([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvLoops#threeDeep(I)I"

achates_tv_active_leaf "active:spec.TvLoops#threeDeep(I)I:0" ["spec.TvLoops#threeDeep(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvLoops#threeDeep(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvLoops#threeDeep(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvLoops#threeDeep(I)I:0") "spec.TvLoops#threeDeep(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvLoops#threeDeep(I)I") (achates_tv_active% "active:spec.TvLoops#threeDeep(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#threeDeep(I)I:0") (achates_tv_active% "active:spec.TvLoops#threeDeep(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#threeDeep(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvLoops#threeDeep(I)I" (achates_tv_active% "active:spec.TvLoops#threeDeep(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvLoops#threeDeep(I)I" (achates_tv_active% "active:spec.TvLoops#threeDeep(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvLoops#threeDeep(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvLoops#threeDeep(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvLoops#threeDeep(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#threeDeep(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#threeDeep(I)I:0") "spec.TvLoops#threeDeep(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#threeDeep(I)I:0") (achates_tv_active% "active:spec.TvLoops#threeDeep(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#threeDeep(I)I:0") "spec.TvLoops#threeDeep(I)I"

achates_tv_words _root_.Ir.doc "spec.TvLoops#threeDeep(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvLoops#zeroTimes(I)I"

achates_tv_active_leaf "active:spec.TvLoops#zeroTimes(I)I:0" ["spec.TvLoops#zeroTimes(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvLoops#zeroTimes(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvLoops#zeroTimes(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvLoops#zeroTimes(I)I:0") "spec.TvLoops#zeroTimes(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvLoops#zeroTimes(I)I") (achates_tv_active% "active:spec.TvLoops#zeroTimes(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#zeroTimes(I)I:0") (achates_tv_active% "active:spec.TvLoops#zeroTimes(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#zeroTimes(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvLoops#zeroTimes(I)I" (achates_tv_active% "active:spec.TvLoops#zeroTimes(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvLoops#zeroTimes(I)I" (achates_tv_active% "active:spec.TvLoops#zeroTimes(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvLoops#zeroTimes(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvLoops#zeroTimes(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvLoops#zeroTimes(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#zeroTimes(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#zeroTimes(I)I:0") "spec.TvLoops#zeroTimes(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#zeroTimes(I)I:0") (achates_tv_active% "active:spec.TvLoops#zeroTimes(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvLoops#zeroTimes(I)I:0") "spec.TvLoops#zeroTimes(I)I"

achates_tv_words _root_.Ir.doc "spec.TvLoops#zeroTimes(I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.breakAndContinue.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.breakAndContinue.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.breakAndContinue.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.breakAndContinue.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.breakAndContinue.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.breakAndContinue.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.breakAndContinue.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.breakAndContinue.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.breakAndContinue.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.breakAndContinue.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.breakAndContinue.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.breakAndContinue.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.breakAndContinue.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.breakAndContinue.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.breakAndContinue.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.breakAndContinue.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.breakAndContinue.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.breakAndContinue.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.breakAndContinue.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.breakAndContinue.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.labeledContinue.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.labeledContinue.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.labeledContinue.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.labeledContinue.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.labeledContinue.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.labeledContinue.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.labeledContinue.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.labeledContinue.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.labeledContinue.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.labeledContinue.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.labeledContinue.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.labeledContinue.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.labeledContinue.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.labeledContinue.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.labeledContinue.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.labeledContinue.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.labeledContinue.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.labeledContinue.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.labeledContinue.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.labeledContinue.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.doWhile.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvLoops.doWhile.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.doWhile.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.labeledBreak.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvLoops.labeledBreak.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.labeledBreak.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.labeledBreak.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvLoops.labeledBreak.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.labeledBreak.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.labeledContinue.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvLoops.labeledContinue.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.labeledContinue.loop2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.longCounter.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvLoops.longCounter.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.longCounter.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.nested.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvLoops.nested.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.nested.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.nested.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvLoops.nested.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.nested.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.noExitReturn.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvLoops.noExitReturn.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.noExitReturn.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.noExitThrows.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvLoops.noExitThrows.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.noExitThrows.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.threeDeep.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvLoops.threeDeep.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.threeDeep.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.threeDeep.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvLoops.threeDeep.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.threeDeep.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.threeDeep.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvLoops.threeDeep.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.threeDeep.loop2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.zeroTimes.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvLoops.zeroTimes.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvLoops.zeroTimes.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.TvLoops#breakAndContinue(I)I" _root_.spec.TvLoops.breakAndContinue

achates_tv_scalar_entry _root_.Ir.doc "spec.TvLoops#doWhile(I)I" _root_.spec.TvLoops.doWhile

achates_tv_scalar_entry _root_.Ir.doc "spec.TvLoops#labeledBreak(II)I" _root_.spec.TvLoops.labeledBreak

achates_tv_scalar_entry _root_.Ir.doc "spec.TvLoops#labeledContinue(II)I" _root_.spec.TvLoops.labeledContinue

achates_tv_scalar_entry _root_.Ir.doc "spec.TvLoops#longCounter(J)J" _root_.spec.TvLoops.longCounter

achates_tv_scalar_entry _root_.Ir.doc "spec.TvLoops#nested(I)I" _root_.spec.TvLoops.nested

achates_tv_scalar_entry _root_.Ir.doc "spec.TvLoops#noExitReturn([II)I" _root_.spec.TvLoops.noExitReturn

achates_tv_scalar_entry _root_.Ir.doc "spec.TvLoops#noExitThrows([I)I" _root_.spec.TvLoops.noExitThrows

achates_tv_scalar_entry _root_.Ir.doc "spec.TvLoops#threeDeep(I)I" _root_.spec.TvLoops.threeDeep

achates_tv_scalar_entry _root_.Ir.doc "spec.TvLoops#zeroTimes(I)I" _root_.spec.TvLoops.zeroTimes

-- tv-method: "spec.TvLoops#breakAndContinue(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpge,op.icmpgt,op.icmpne,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvLoops.breakAndContinue.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvLoops#breakAndContinue(I)I" _root_.spec.TvLoops.breakAndContinue [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvLoops#doWhile(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvLoops.doWhile.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvLoops#doWhile(I)I" _root_.spec.TvLoops.doWhile [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvLoops#labeledBreak(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.imul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvLoops.labeledBreak.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvLoops#labeledBreak(II)I" _root_.spec.TvLoops.labeledBreak [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvLoops#labeledContinue(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvLoops.labeledContinue.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvLoops#labeledContinue(II)I" _root_.spec.TvLoops.labeledContinue [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvLoops#longCounter(J)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpge,op.ladd,op.lcmp,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.TvLoops.longCounter.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvLoops#longCounter(J)J" _root_.spec.TvLoops.longCounter [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvLoops#nested(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvLoops.nested.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvLoops#nested(I)I" _root_.spec.TvLoops.nested [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvLoops#noExitReturn([II)I" _root_.spec.TvLoops.noExitReturn _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvLoops#noExitReturn([II)I" _root_.spec.TvLoops.noExitReturn _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvLoops#noExitReturn([II)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.TvLoops.noExitReturn.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvLoops#noExitReturn([II)I" _root_.spec.TvLoops.noExitReturn [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvLoops#noExitThrows([I)I" _root_.spec.TvLoops.noExitThrows _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvLoops#noExitThrows([I)I" _root_.spec.TvLoops.noExitThrows _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvLoops#noExitThrows([I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.loop,type.I,type.arr
-- tv-covered: yes
theorem spec.TvLoops.noExitThrows.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvLoops#noExitThrows([I)I" _root_.spec.TvLoops.noExitThrows [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvLoops#threeDeep(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvLoops.threeDeep.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvLoops#threeDeep(I)I" _root_.spec.TvLoops.threeDeep [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvLoops#zeroTimes(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvLoops.zeroTimes.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvLoops#zeroTimes(I)I" _root_.spec.TvLoops.zeroTimes [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
