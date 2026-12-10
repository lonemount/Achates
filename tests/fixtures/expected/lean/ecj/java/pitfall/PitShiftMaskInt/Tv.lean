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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskInt#oneShlBy(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskInt#shl(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskInt#shl31(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskInt#shl32(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskInt#shl33(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskInt#shlNeg1(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskInt#shr(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskInt#shr32(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskInt#shr33(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskInt#ushr(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskInt#ushr32(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskInt#ushr33(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskInt#ushrNeg1(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskInt#oneShlBy(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskInt#shl(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskInt#shl31(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskInt#shl32(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskInt#shl33(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskInt#shlNeg1(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskInt#shr(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskInt#shr32(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskInt#shr33(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskInt#ushr(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskInt#ushr32(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskInt#ushr33(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskInt#ushrNeg1(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskInt#oneShlBy(I)I"

achates_tv_active_leaf "active:pitfall.PitShiftMaskInt#oneShlBy(I)I:0" ["pitfall.PitShiftMaskInt#oneShlBy(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskInt#oneShlBy(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskInt#oneShlBy(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskInt#oneShlBy(I)I:0") "pitfall.PitShiftMaskInt#oneShlBy(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskInt#oneShlBy(I)I") (achates_tv_active% "active:pitfall.PitShiftMaskInt#oneShlBy(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#oneShlBy(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskInt#oneShlBy(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#oneShlBy(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskInt#oneShlBy(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskInt#oneShlBy(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskInt#oneShlBy(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskInt#oneShlBy(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskInt#oneShlBy(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskInt#oneShlBy(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskInt#oneShlBy(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#oneShlBy(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#oneShlBy(I)I:0") "pitfall.PitShiftMaskInt#oneShlBy(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#oneShlBy(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskInt#oneShlBy(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#oneShlBy(I)I:0") "pitfall.PitShiftMaskInt#oneShlBy(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskInt#oneShlBy(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskInt#shl(II)I"

achates_tv_active_leaf "active:pitfall.PitShiftMaskInt#shl(II)I:0" ["pitfall.PitShiftMaskInt#shl(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl(II)I:0") "pitfall.PitShiftMaskInt#shl(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskInt#shl(II)I") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl(II)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskInt#shl(II)I" (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskInt#shl(II)I" (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskInt#shl(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskInt#shl(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskInt#shl(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl(II)I:0") "pitfall.PitShiftMaskInt#shl(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl(II)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl(II)I:0") "pitfall.PitShiftMaskInt#shl(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskInt#shl(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskInt#shl31(I)I"

achates_tv_active_leaf "active:pitfall.PitShiftMaskInt#shl31(I)I:0" ["pitfall.PitShiftMaskInt#shl31(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl31(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl31(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl31(I)I:0") "pitfall.PitShiftMaskInt#shl31(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskInt#shl31(I)I") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl31(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl31(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl31(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl31(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskInt#shl31(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl31(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskInt#shl31(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl31(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskInt#shl31(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskInt#shl31(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskInt#shl31(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl31(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl31(I)I:0") "pitfall.PitShiftMaskInt#shl31(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl31(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl31(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl31(I)I:0") "pitfall.PitShiftMaskInt#shl31(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskInt#shl31(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskInt#shl32(I)I"

achates_tv_active_leaf "active:pitfall.PitShiftMaskInt#shl32(I)I:0" ["pitfall.PitShiftMaskInt#shl32(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl32(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl32(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl32(I)I:0") "pitfall.PitShiftMaskInt#shl32(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskInt#shl32(I)I") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl32(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl32(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl32(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl32(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskInt#shl32(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl32(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskInt#shl32(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl32(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskInt#shl32(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskInt#shl32(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskInt#shl32(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl32(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl32(I)I:0") "pitfall.PitShiftMaskInt#shl32(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl32(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl32(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl32(I)I:0") "pitfall.PitShiftMaskInt#shl32(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskInt#shl32(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskInt#shl33(I)I"

achates_tv_active_leaf "active:pitfall.PitShiftMaskInt#shl33(I)I:0" ["pitfall.PitShiftMaskInt#shl33(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl33(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl33(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl33(I)I:0") "pitfall.PitShiftMaskInt#shl33(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskInt#shl33(I)I") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl33(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl33(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl33(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl33(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskInt#shl33(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl33(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskInt#shl33(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl33(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskInt#shl33(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskInt#shl33(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskInt#shl33(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl33(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl33(I)I:0") "pitfall.PitShiftMaskInt#shl33(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl33(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl33(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shl33(I)I:0") "pitfall.PitShiftMaskInt#shl33(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskInt#shl33(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskInt#shlNeg1(I)I"

achates_tv_active_leaf "active:pitfall.PitShiftMaskInt#shlNeg1(I)I:0" ["pitfall.PitShiftMaskInt#shlNeg1(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskInt#shlNeg1(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskInt#shlNeg1(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskInt#shlNeg1(I)I:0") "pitfall.PitShiftMaskInt#shlNeg1(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskInt#shlNeg1(I)I") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shlNeg1(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shlNeg1(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shlNeg1(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shlNeg1(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskInt#shlNeg1(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskInt#shlNeg1(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskInt#shlNeg1(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskInt#shlNeg1(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskInt#shlNeg1(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskInt#shlNeg1(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskInt#shlNeg1(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shlNeg1(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shlNeg1(I)I:0") "pitfall.PitShiftMaskInt#shlNeg1(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shlNeg1(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shlNeg1(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shlNeg1(I)I:0") "pitfall.PitShiftMaskInt#shlNeg1(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskInt#shlNeg1(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskInt#shr(II)I"

achates_tv_active_leaf "active:pitfall.PitShiftMaskInt#shr(II)I:0" ["pitfall.PitShiftMaskInt#shr(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr(II)I:0") "pitfall.PitShiftMaskInt#shr(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskInt#shr(II)I") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr(II)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskInt#shr(II)I" (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskInt#shr(II)I" (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskInt#shr(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskInt#shr(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskInt#shr(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr(II)I:0") "pitfall.PitShiftMaskInt#shr(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr(II)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr(II)I:0") "pitfall.PitShiftMaskInt#shr(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskInt#shr(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskInt#shr32(I)I"

achates_tv_active_leaf "active:pitfall.PitShiftMaskInt#shr32(I)I:0" ["pitfall.PitShiftMaskInt#shr32(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr32(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr32(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr32(I)I:0") "pitfall.PitShiftMaskInt#shr32(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskInt#shr32(I)I") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr32(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr32(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr32(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr32(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskInt#shr32(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr32(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskInt#shr32(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr32(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskInt#shr32(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskInt#shr32(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskInt#shr32(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr32(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr32(I)I:0") "pitfall.PitShiftMaskInt#shr32(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr32(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr32(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr32(I)I:0") "pitfall.PitShiftMaskInt#shr32(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskInt#shr32(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskInt#shr33(I)I"

achates_tv_active_leaf "active:pitfall.PitShiftMaskInt#shr33(I)I:0" ["pitfall.PitShiftMaskInt#shr33(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr33(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr33(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr33(I)I:0") "pitfall.PitShiftMaskInt#shr33(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskInt#shr33(I)I") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr33(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr33(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr33(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr33(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskInt#shr33(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr33(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskInt#shr33(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr33(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskInt#shr33(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskInt#shr33(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskInt#shr33(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr33(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr33(I)I:0") "pitfall.PitShiftMaskInt#shr33(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr33(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr33(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#shr33(I)I:0") "pitfall.PitShiftMaskInt#shr33(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskInt#shr33(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskInt#ushr(II)I"

achates_tv_active_leaf "active:pitfall.PitShiftMaskInt#ushr(II)I:0" ["pitfall.PitShiftMaskInt#ushr(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr(II)I:0") "pitfall.PitShiftMaskInt#ushr(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskInt#ushr(II)I") (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr(II)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskInt#ushr(II)I" (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskInt#ushr(II)I" (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskInt#ushr(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskInt#ushr(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskInt#ushr(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr(II)I:0") "pitfall.PitShiftMaskInt#ushr(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr(II)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr(II)I:0") "pitfall.PitShiftMaskInt#ushr(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskInt#ushr(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskInt#ushr32(I)I"

achates_tv_active_leaf "active:pitfall.PitShiftMaskInt#ushr32(I)I:0" ["pitfall.PitShiftMaskInt#ushr32(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr32(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr32(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr32(I)I:0") "pitfall.PitShiftMaskInt#ushr32(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskInt#ushr32(I)I") (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr32(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr32(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr32(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr32(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskInt#ushr32(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr32(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskInt#ushr32(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr32(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskInt#ushr32(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskInt#ushr32(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskInt#ushr32(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr32(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr32(I)I:0") "pitfall.PitShiftMaskInt#ushr32(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr32(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr32(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr32(I)I:0") "pitfall.PitShiftMaskInt#ushr32(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskInt#ushr32(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskInt#ushr33(I)I"

achates_tv_active_leaf "active:pitfall.PitShiftMaskInt#ushr33(I)I:0" ["pitfall.PitShiftMaskInt#ushr33(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr33(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr33(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr33(I)I:0") "pitfall.PitShiftMaskInt#ushr33(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskInt#ushr33(I)I") (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr33(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr33(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr33(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr33(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskInt#ushr33(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr33(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskInt#ushr33(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr33(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskInt#ushr33(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskInt#ushr33(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskInt#ushr33(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr33(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr33(I)I:0") "pitfall.PitShiftMaskInt#ushr33(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr33(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr33(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushr33(I)I:0") "pitfall.PitShiftMaskInt#ushr33(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskInt#ushr33(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskInt#ushrNeg1(I)I"

achates_tv_active_leaf "active:pitfall.PitShiftMaskInt#ushrNeg1(I)I:0" ["pitfall.PitShiftMaskInt#ushrNeg1(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushrNeg1(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushrNeg1(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushrNeg1(I)I:0") "pitfall.PitShiftMaskInt#ushrNeg1(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskInt#ushrNeg1(I)I") (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushrNeg1(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushrNeg1(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushrNeg1(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushrNeg1(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskInt#ushrNeg1(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushrNeg1(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskInt#ushrNeg1(I)I" (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushrNeg1(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskInt#ushrNeg1(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskInt#ushrNeg1(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskInt#ushrNeg1(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushrNeg1(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushrNeg1(I)I:0") "pitfall.PitShiftMaskInt#ushrNeg1(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushrNeg1(I)I:0") (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushrNeg1(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskInt#ushrNeg1(I)I:0") "pitfall.PitShiftMaskInt#ushrNeg1(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskInt#ushrNeg1(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskInt#oneShlBy(I)I" _root_.pitfall.PitShiftMaskInt.oneShlBy

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskInt#shl(II)I" _root_.pitfall.PitShiftMaskInt.shl

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskInt#shl31(I)I" _root_.pitfall.PitShiftMaskInt.shl31

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskInt#shl32(I)I" _root_.pitfall.PitShiftMaskInt.shl32

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskInt#shl33(I)I" _root_.pitfall.PitShiftMaskInt.shl33

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskInt#shlNeg1(I)I" _root_.pitfall.PitShiftMaskInt.shlNeg1

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskInt#shr(II)I" _root_.pitfall.PitShiftMaskInt.shr

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskInt#shr32(I)I" _root_.pitfall.PitShiftMaskInt.shr32

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskInt#shr33(I)I" _root_.pitfall.PitShiftMaskInt.shr33

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskInt#ushr(II)I" _root_.pitfall.PitShiftMaskInt.ushr

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskInt#ushr32(I)I" _root_.pitfall.PitShiftMaskInt.ushr32

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskInt#ushr33(I)I" _root_.pitfall.PitShiftMaskInt.ushr33

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskInt#ushrNeg1(I)I" _root_.pitfall.PitShiftMaskInt.ushrNeg1

-- tv-method: "pitfall.PitShiftMaskInt#oneShlBy(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishl,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShiftMaskInt.oneShlBy.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskInt#oneShlBy(I)I" _root_.pitfall.PitShiftMaskInt.oneShlBy [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskInt#shl(II)I"
-- tv-kinds: expr.binop,expr.load,op.ishl,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShiftMaskInt.shl.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskInt#shl(II)I" _root_.pitfall.PitShiftMaskInt.shl [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskInt#shl31(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishl,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShiftMaskInt.shl31.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskInt#shl31(I)I" _root_.pitfall.PitShiftMaskInt.shl31 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskInt#shl32(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishl,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShiftMaskInt.shl32.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskInt#shl32(I)I" _root_.pitfall.PitShiftMaskInt.shl32 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskInt#shl33(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishl,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShiftMaskInt.shl33.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskInt#shl33(I)I" _root_.pitfall.PitShiftMaskInt.shl33 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskInt#shlNeg1(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishl,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShiftMaskInt.shlNeg1.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskInt#shlNeg1(I)I" _root_.pitfall.PitShiftMaskInt.shlNeg1 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskInt#shr(II)I"
-- tv-kinds: expr.binop,expr.load,op.ishr,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShiftMaskInt.shr.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskInt#shr(II)I" _root_.pitfall.PitShiftMaskInt.shr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskInt#shr32(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishr,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShiftMaskInt.shr32.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskInt#shr32(I)I" _root_.pitfall.PitShiftMaskInt.shr32 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskInt#shr33(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishr,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShiftMaskInt.shr33.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskInt#shr33(I)I" _root_.pitfall.PitShiftMaskInt.shr33 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskInt#ushr(II)I"
-- tv-kinds: expr.binop,expr.load,op.iushr,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShiftMaskInt.ushr.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskInt#ushr(II)I" _root_.pitfall.PitShiftMaskInt.ushr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskInt#ushr32(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iushr,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShiftMaskInt.ushr32.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskInt#ushr32(I)I" _root_.pitfall.PitShiftMaskInt.ushr32 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskInt#ushr33(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iushr,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShiftMaskInt.ushr33.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskInt#ushr33(I)I" _root_.pitfall.PitShiftMaskInt.ushr33 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskInt#ushrNeg1(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iushr,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShiftMaskInt.ushrNeg1.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskInt#ushrNeg1(I)I" _root_.pitfall.PitShiftMaskInt.ushrNeg1 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
