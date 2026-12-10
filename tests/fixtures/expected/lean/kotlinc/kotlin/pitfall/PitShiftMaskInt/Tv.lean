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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskIntKt#oneShlBy(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskIntKt#shl(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskIntKt#shl31(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskIntKt#shl32(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskIntKt#shl33(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskIntKt#shlNeg1(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskIntKt#shr(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskIntKt#shr32(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskIntKt#shr33(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskIntKt#ushr(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskIntKt#ushr32(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskIntKt#ushr33(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskIntKt#ushrNeg1(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskIntKt#oneShlBy(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskIntKt#shl(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskIntKt#shl31(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskIntKt#shl32(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskIntKt#shl33(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskIntKt#shlNeg1(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskIntKt#shr(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskIntKt#shr32(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskIntKt#shr33(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskIntKt#ushr(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskIntKt#ushr32(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskIntKt#ushr33(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskIntKt#ushrNeg1(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskIntKt#oneShlBy(I)I"

achates_tv_active_leaf "active:pitfall.PitShiftMaskIntKt#oneShlBy(I)I:0" ["pitfall.PitShiftMaskIntKt#oneShlBy(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#oneShlBy(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#oneShlBy(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#oneShlBy(I)I:0") "pitfall.PitShiftMaskIntKt#oneShlBy(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskIntKt#oneShlBy(I)I") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#oneShlBy(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#oneShlBy(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#oneShlBy(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#oneShlBy(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskIntKt#oneShlBy(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#oneShlBy(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskIntKt#oneShlBy(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#oneShlBy(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskIntKt#oneShlBy(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskIntKt#oneShlBy(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskIntKt#oneShlBy(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#oneShlBy(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#oneShlBy(I)I:0") "pitfall.PitShiftMaskIntKt#oneShlBy(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#oneShlBy(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#oneShlBy(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#oneShlBy(I)I:0") "pitfall.PitShiftMaskIntKt#oneShlBy(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskIntKt#oneShlBy(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl(II)I"

achates_tv_active_leaf "active:pitfall.PitShiftMaskIntKt#shl(II)I:0" ["pitfall.PitShiftMaskIntKt#shl(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl(II)I:0") "pitfall.PitShiftMaskIntKt#shl(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl(II)I") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl(II)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl(II)I" (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl(II)I" (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl(II)I:0") "pitfall.PitShiftMaskIntKt#shl(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl(II)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl(II)I:0") "pitfall.PitShiftMaskIntKt#shl(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl31(I)I"

achates_tv_active_leaf "active:pitfall.PitShiftMaskIntKt#shl31(I)I:0" ["pitfall.PitShiftMaskIntKt#shl31(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl31(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl31(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl31(I)I:0") "pitfall.PitShiftMaskIntKt#shl31(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl31(I)I") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl31(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl31(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl31(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl31(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl31(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl31(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl31(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl31(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl31(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl31(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl31(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl31(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl31(I)I:0") "pitfall.PitShiftMaskIntKt#shl31(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl31(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl31(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl31(I)I:0") "pitfall.PitShiftMaskIntKt#shl31(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl31(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl32(I)I"

achates_tv_active_leaf "active:pitfall.PitShiftMaskIntKt#shl32(I)I:0" ["pitfall.PitShiftMaskIntKt#shl32(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl32(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl32(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl32(I)I:0") "pitfall.PitShiftMaskIntKt#shl32(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl32(I)I") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl32(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl32(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl32(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl32(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl32(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl32(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl32(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl32(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl32(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl32(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl32(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl32(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl32(I)I:0") "pitfall.PitShiftMaskIntKt#shl32(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl32(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl32(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl32(I)I:0") "pitfall.PitShiftMaskIntKt#shl32(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl32(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl33(I)I"

achates_tv_active_leaf "active:pitfall.PitShiftMaskIntKt#shl33(I)I:0" ["pitfall.PitShiftMaskIntKt#shl33(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl33(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl33(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl33(I)I:0") "pitfall.PitShiftMaskIntKt#shl33(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl33(I)I") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl33(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl33(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl33(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl33(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl33(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl33(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl33(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl33(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl33(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl33(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl33(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl33(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl33(I)I:0") "pitfall.PitShiftMaskIntKt#shl33(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl33(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl33(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shl33(I)I:0") "pitfall.PitShiftMaskIntKt#shl33(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl33(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shlNeg1(I)I"

achates_tv_active_leaf "active:pitfall.PitShiftMaskIntKt#shlNeg1(I)I:0" ["pitfall.PitShiftMaskIntKt#shlNeg1(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shlNeg1(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shlNeg1(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shlNeg1(I)I:0") "pitfall.PitShiftMaskIntKt#shlNeg1(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shlNeg1(I)I") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shlNeg1(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shlNeg1(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shlNeg1(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shlNeg1(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shlNeg1(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shlNeg1(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shlNeg1(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shlNeg1(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shlNeg1(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shlNeg1(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shlNeg1(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shlNeg1(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shlNeg1(I)I:0") "pitfall.PitShiftMaskIntKt#shlNeg1(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shlNeg1(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shlNeg1(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shlNeg1(I)I:0") "pitfall.PitShiftMaskIntKt#shlNeg1(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shlNeg1(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shr(II)I"

achates_tv_active_leaf "active:pitfall.PitShiftMaskIntKt#shr(II)I:0" ["pitfall.PitShiftMaskIntKt#shr(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr(II)I:0") "pitfall.PitShiftMaskIntKt#shr(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shr(II)I") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr(II)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shr(II)I" (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shr(II)I" (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shr(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shr(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shr(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr(II)I:0") "pitfall.PitShiftMaskIntKt#shr(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr(II)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr(II)I:0") "pitfall.PitShiftMaskIntKt#shr(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shr(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shr32(I)I"

achates_tv_active_leaf "active:pitfall.PitShiftMaskIntKt#shr32(I)I:0" ["pitfall.PitShiftMaskIntKt#shr32(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr32(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr32(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr32(I)I:0") "pitfall.PitShiftMaskIntKt#shr32(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shr32(I)I") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr32(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr32(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr32(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr32(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shr32(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr32(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shr32(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr32(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shr32(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shr32(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shr32(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr32(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr32(I)I:0") "pitfall.PitShiftMaskIntKt#shr32(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr32(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr32(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr32(I)I:0") "pitfall.PitShiftMaskIntKt#shr32(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shr32(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shr33(I)I"

achates_tv_active_leaf "active:pitfall.PitShiftMaskIntKt#shr33(I)I:0" ["pitfall.PitShiftMaskIntKt#shr33(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr33(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr33(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr33(I)I:0") "pitfall.PitShiftMaskIntKt#shr33(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shr33(I)I") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr33(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr33(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr33(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr33(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shr33(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr33(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shr33(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr33(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shr33(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shr33(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shr33(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr33(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr33(I)I:0") "pitfall.PitShiftMaskIntKt#shr33(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr33(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr33(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#shr33(I)I:0") "pitfall.PitShiftMaskIntKt#shr33(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shr33(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushr(II)I"

achates_tv_active_leaf "active:pitfall.PitShiftMaskIntKt#ushr(II)I:0" ["pitfall.PitShiftMaskIntKt#ushr(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr(II)I:0") "pitfall.PitShiftMaskIntKt#ushr(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushr(II)I") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr(II)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushr(II)I" (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushr(II)I" (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushr(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushr(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushr(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr(II)I:0") "pitfall.PitShiftMaskIntKt#ushr(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr(II)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr(II)I:0") "pitfall.PitShiftMaskIntKt#ushr(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushr(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushr32(I)I"

achates_tv_active_leaf "active:pitfall.PitShiftMaskIntKt#ushr32(I)I:0" ["pitfall.PitShiftMaskIntKt#ushr32(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr32(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr32(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr32(I)I:0") "pitfall.PitShiftMaskIntKt#ushr32(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushr32(I)I") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr32(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr32(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr32(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr32(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushr32(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr32(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushr32(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr32(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushr32(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushr32(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushr32(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr32(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr32(I)I:0") "pitfall.PitShiftMaskIntKt#ushr32(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr32(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr32(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr32(I)I:0") "pitfall.PitShiftMaskIntKt#ushr32(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushr32(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushr33(I)I"

achates_tv_active_leaf "active:pitfall.PitShiftMaskIntKt#ushr33(I)I:0" ["pitfall.PitShiftMaskIntKt#ushr33(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr33(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr33(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr33(I)I:0") "pitfall.PitShiftMaskIntKt#ushr33(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushr33(I)I") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr33(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr33(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr33(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr33(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushr33(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr33(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushr33(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr33(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushr33(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushr33(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushr33(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr33(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr33(I)I:0") "pitfall.PitShiftMaskIntKt#ushr33(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr33(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr33(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushr33(I)I:0") "pitfall.PitShiftMaskIntKt#ushr33(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushr33(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushrNeg1(I)I"

achates_tv_active_leaf "active:pitfall.PitShiftMaskIntKt#ushrNeg1(I)I:0" ["pitfall.PitShiftMaskIntKt#ushrNeg1(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushrNeg1(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushrNeg1(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushrNeg1(I)I:0") "pitfall.PitShiftMaskIntKt#ushrNeg1(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushrNeg1(I)I") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushrNeg1(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushrNeg1(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushrNeg1(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushrNeg1(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushrNeg1(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushrNeg1(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushrNeg1(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushrNeg1(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushrNeg1(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushrNeg1(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushrNeg1(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushrNeg1(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushrNeg1(I)I:0") "pitfall.PitShiftMaskIntKt#ushrNeg1(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushrNeg1(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushrNeg1(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskIntKt#ushrNeg1(I)I:0") "pitfall.PitShiftMaskIntKt#ushrNeg1(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushrNeg1(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskIntKt#oneShlBy(I)I" _root_.pitfall.PitShiftMaskIntKt.oneShlBy

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl(II)I" _root_.pitfall.PitShiftMaskIntKt.shl

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl31(I)I" _root_.pitfall.PitShiftMaskIntKt.shl31

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl32(I)I" _root_.pitfall.PitShiftMaskIntKt.shl32

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl33(I)I" _root_.pitfall.PitShiftMaskIntKt.shl33

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shlNeg1(I)I" _root_.pitfall.PitShiftMaskIntKt.shlNeg1

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shr(II)I" _root_.pitfall.PitShiftMaskIntKt.shr

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shr32(I)I" _root_.pitfall.PitShiftMaskIntKt.shr32

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shr33(I)I" _root_.pitfall.PitShiftMaskIntKt.shr33

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushr(II)I" _root_.pitfall.PitShiftMaskIntKt.ushr

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushr32(I)I" _root_.pitfall.PitShiftMaskIntKt.ushr32

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushr33(I)I" _root_.pitfall.PitShiftMaskIntKt.ushr33

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushrNeg1(I)I" _root_.pitfall.PitShiftMaskIntKt.ushrNeg1

-- tv-method: "pitfall.PitShiftMaskIntKt#oneShlBy(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishl,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShiftMaskIntKt.oneShlBy.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskIntKt#oneShlBy(I)I" _root_.pitfall.PitShiftMaskIntKt.oneShlBy [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskIntKt#shl(II)I"
-- tv-kinds: expr.binop,expr.load,op.ishl,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShiftMaskIntKt.shl.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl(II)I" _root_.pitfall.PitShiftMaskIntKt.shl [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskIntKt#shl31(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishl,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShiftMaskIntKt.shl31.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl31(I)I" _root_.pitfall.PitShiftMaskIntKt.shl31 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskIntKt#shl32(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishl,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShiftMaskIntKt.shl32.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl32(I)I" _root_.pitfall.PitShiftMaskIntKt.shl32 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskIntKt#shl33(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishl,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShiftMaskIntKt.shl33.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shl33(I)I" _root_.pitfall.PitShiftMaskIntKt.shl33 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskIntKt#shlNeg1(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishl,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShiftMaskIntKt.shlNeg1.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shlNeg1(I)I" _root_.pitfall.PitShiftMaskIntKt.shlNeg1 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskIntKt#shr(II)I"
-- tv-kinds: expr.binop,expr.load,op.ishr,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShiftMaskIntKt.shr.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shr(II)I" _root_.pitfall.PitShiftMaskIntKt.shr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskIntKt#shr32(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishr,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShiftMaskIntKt.shr32.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shr32(I)I" _root_.pitfall.PitShiftMaskIntKt.shr32 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskIntKt#shr33(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishr,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShiftMaskIntKt.shr33.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskIntKt#shr33(I)I" _root_.pitfall.PitShiftMaskIntKt.shr33 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskIntKt#ushr(II)I"
-- tv-kinds: expr.binop,expr.load,op.iushr,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShiftMaskIntKt.ushr.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushr(II)I" _root_.pitfall.PitShiftMaskIntKt.ushr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskIntKt#ushr32(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iushr,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShiftMaskIntKt.ushr32.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushr32(I)I" _root_.pitfall.PitShiftMaskIntKt.ushr32 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskIntKt#ushr33(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iushr,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShiftMaskIntKt.ushr33.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushr33(I)I" _root_.pitfall.PitShiftMaskIntKt.ushr33 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskIntKt#ushrNeg1(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iushr,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShiftMaskIntKt.ushrNeg1.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskIntKt#ushrNeg1(I)I" _root_.pitfall.PitShiftMaskIntKt.ushrNeg1 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
