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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskLongKt#oneShlBy(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskLongKt#shl(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskLongKt#shl32(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskLongKt#shl63(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskLongKt#shl64(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskLongKt#shl65(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskLongKt#shlNeg1(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskLongKt#shr(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskLongKt#shr64(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskLongKt#shr65(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskLongKt#ushr(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskLongKt#ushr64(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskLongKt#ushr65(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskLongKt#ushrNeg1(J)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskLongKt#oneShlBy(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskLongKt#shl(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskLongKt#shl32(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskLongKt#shl63(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskLongKt#shl64(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskLongKt#shl65(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskLongKt#shlNeg1(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskLongKt#shr(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskLongKt#shr64(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskLongKt#shr65(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskLongKt#ushr(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskLongKt#ushr64(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskLongKt#ushr65(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskLongKt#ushrNeg1(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskLongKt#oneShlBy(I)J"

achates_tv_active_leaf "active:pitfall.PitShiftMaskLongKt#oneShlBy(I)J:0" ["pitfall.PitShiftMaskLongKt#oneShlBy(I)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#oneShlBy(I)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#oneShlBy(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#oneShlBy(I)J:0") "pitfall.PitShiftMaskLongKt#oneShlBy(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskLongKt#oneShlBy(I)J") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#oneShlBy(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#oneShlBy(I)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#oneShlBy(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#oneShlBy(I)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskLongKt#oneShlBy(I)J" (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#oneShlBy(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskLongKt#oneShlBy(I)J" (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#oneShlBy(I)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskLongKt#oneShlBy(I)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskLongKt#oneShlBy(I)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskLongKt#oneShlBy(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#oneShlBy(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#oneShlBy(I)J:0") "pitfall.PitShiftMaskLongKt#oneShlBy(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#oneShlBy(I)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#oneShlBy(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#oneShlBy(I)J:0") "pitfall.PitShiftMaskLongKt#oneShlBy(I)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskLongKt#oneShlBy(I)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl(JI)J"

achates_tv_active_leaf "active:pitfall.PitShiftMaskLongKt#shl(JI)J:0" ["pitfall.PitShiftMaskLongKt#shl(JI)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl(JI)J:0") "pitfall.PitShiftMaskLongKt#shl(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl(JI)J") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl(JI)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl(JI)J" (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl(JI)J" (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl(JI)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl(JI)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl(JI)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl(JI)J:0") "pitfall.PitShiftMaskLongKt#shl(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl(JI)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl(JI)J:0") "pitfall.PitShiftMaskLongKt#shl(JI)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl(JI)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl32(J)J"

achates_tv_active_leaf "active:pitfall.PitShiftMaskLongKt#shl32(J)J:0" ["pitfall.PitShiftMaskLongKt#shl32(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl32(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl32(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl32(J)J:0") "pitfall.PitShiftMaskLongKt#shl32(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl32(J)J") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl32(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl32(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl32(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl32(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl32(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl32(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl32(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl32(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl32(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl32(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl32(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl32(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl32(J)J:0") "pitfall.PitShiftMaskLongKt#shl32(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl32(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl32(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl32(J)J:0") "pitfall.PitShiftMaskLongKt#shl32(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl32(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl63(J)J"

achates_tv_active_leaf "active:pitfall.PitShiftMaskLongKt#shl63(J)J:0" ["pitfall.PitShiftMaskLongKt#shl63(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl63(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl63(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl63(J)J:0") "pitfall.PitShiftMaskLongKt#shl63(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl63(J)J") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl63(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl63(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl63(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl63(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl63(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl63(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl63(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl63(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl63(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl63(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl63(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl63(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl63(J)J:0") "pitfall.PitShiftMaskLongKt#shl63(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl63(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl63(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl63(J)J:0") "pitfall.PitShiftMaskLongKt#shl63(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl63(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl64(J)J"

achates_tv_active_leaf "active:pitfall.PitShiftMaskLongKt#shl64(J)J:0" ["pitfall.PitShiftMaskLongKt#shl64(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl64(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl64(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl64(J)J:0") "pitfall.PitShiftMaskLongKt#shl64(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl64(J)J") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl64(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl64(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl64(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl64(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl64(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl64(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl64(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl64(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl64(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl64(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl64(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl64(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl64(J)J:0") "pitfall.PitShiftMaskLongKt#shl64(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl64(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl64(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl64(J)J:0") "pitfall.PitShiftMaskLongKt#shl64(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl64(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl65(J)J"

achates_tv_active_leaf "active:pitfall.PitShiftMaskLongKt#shl65(J)J:0" ["pitfall.PitShiftMaskLongKt#shl65(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl65(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl65(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl65(J)J:0") "pitfall.PitShiftMaskLongKt#shl65(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl65(J)J") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl65(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl65(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl65(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl65(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl65(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl65(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl65(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl65(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl65(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl65(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl65(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl65(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl65(J)J:0") "pitfall.PitShiftMaskLongKt#shl65(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl65(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl65(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shl65(J)J:0") "pitfall.PitShiftMaskLongKt#shl65(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl65(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shlNeg1(J)J"

achates_tv_active_leaf "active:pitfall.PitShiftMaskLongKt#shlNeg1(J)J:0" ["pitfall.PitShiftMaskLongKt#shlNeg1(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shlNeg1(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shlNeg1(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shlNeg1(J)J:0") "pitfall.PitShiftMaskLongKt#shlNeg1(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shlNeg1(J)J") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shlNeg1(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shlNeg1(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shlNeg1(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shlNeg1(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shlNeg1(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shlNeg1(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shlNeg1(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shlNeg1(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shlNeg1(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shlNeg1(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shlNeg1(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shlNeg1(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shlNeg1(J)J:0") "pitfall.PitShiftMaskLongKt#shlNeg1(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shlNeg1(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shlNeg1(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shlNeg1(J)J:0") "pitfall.PitShiftMaskLongKt#shlNeg1(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shlNeg1(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shr(JI)J"

achates_tv_active_leaf "active:pitfall.PitShiftMaskLongKt#shr(JI)J:0" ["pitfall.PitShiftMaskLongKt#shr(JI)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr(JI)J:0") "pitfall.PitShiftMaskLongKt#shr(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shr(JI)J") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr(JI)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shr(JI)J" (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shr(JI)J" (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr(JI)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shr(JI)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shr(JI)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shr(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr(JI)J:0") "pitfall.PitShiftMaskLongKt#shr(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr(JI)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr(JI)J:0") "pitfall.PitShiftMaskLongKt#shr(JI)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shr(JI)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shr64(J)J"

achates_tv_active_leaf "active:pitfall.PitShiftMaskLongKt#shr64(J)J:0" ["pitfall.PitShiftMaskLongKt#shr64(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr64(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr64(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr64(J)J:0") "pitfall.PitShiftMaskLongKt#shr64(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shr64(J)J") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr64(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr64(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr64(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr64(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shr64(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr64(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shr64(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr64(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shr64(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shr64(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shr64(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr64(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr64(J)J:0") "pitfall.PitShiftMaskLongKt#shr64(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr64(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr64(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr64(J)J:0") "pitfall.PitShiftMaskLongKt#shr64(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shr64(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shr65(J)J"

achates_tv_active_leaf "active:pitfall.PitShiftMaskLongKt#shr65(J)J:0" ["pitfall.PitShiftMaskLongKt#shr65(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr65(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr65(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr65(J)J:0") "pitfall.PitShiftMaskLongKt#shr65(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shr65(J)J") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr65(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr65(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr65(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr65(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shr65(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr65(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shr65(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr65(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shr65(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shr65(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shr65(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr65(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr65(J)J:0") "pitfall.PitShiftMaskLongKt#shr65(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr65(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr65(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#shr65(J)J:0") "pitfall.PitShiftMaskLongKt#shr65(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shr65(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushr(JI)J"

achates_tv_active_leaf "active:pitfall.PitShiftMaskLongKt#ushr(JI)J:0" ["pitfall.PitShiftMaskLongKt#ushr(JI)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr(JI)J:0") "pitfall.PitShiftMaskLongKt#ushr(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushr(JI)J") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr(JI)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushr(JI)J" (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushr(JI)J" (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr(JI)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushr(JI)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushr(JI)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushr(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr(JI)J:0") "pitfall.PitShiftMaskLongKt#ushr(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr(JI)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr(JI)J:0") "pitfall.PitShiftMaskLongKt#ushr(JI)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushr(JI)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushr64(J)J"

achates_tv_active_leaf "active:pitfall.PitShiftMaskLongKt#ushr64(J)J:0" ["pitfall.PitShiftMaskLongKt#ushr64(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr64(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr64(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr64(J)J:0") "pitfall.PitShiftMaskLongKt#ushr64(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushr64(J)J") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr64(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr64(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr64(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr64(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushr64(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr64(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushr64(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr64(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushr64(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushr64(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushr64(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr64(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr64(J)J:0") "pitfall.PitShiftMaskLongKt#ushr64(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr64(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr64(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr64(J)J:0") "pitfall.PitShiftMaskLongKt#ushr64(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushr64(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushr65(J)J"

achates_tv_active_leaf "active:pitfall.PitShiftMaskLongKt#ushr65(J)J:0" ["pitfall.PitShiftMaskLongKt#ushr65(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr65(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr65(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr65(J)J:0") "pitfall.PitShiftMaskLongKt#ushr65(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushr65(J)J") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr65(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr65(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr65(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr65(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushr65(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr65(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushr65(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr65(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushr65(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushr65(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushr65(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr65(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr65(J)J:0") "pitfall.PitShiftMaskLongKt#ushr65(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr65(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr65(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushr65(J)J:0") "pitfall.PitShiftMaskLongKt#ushr65(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushr65(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushrNeg1(J)J"

achates_tv_active_leaf "active:pitfall.PitShiftMaskLongKt#ushrNeg1(J)J:0" ["pitfall.PitShiftMaskLongKt#ushrNeg1(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushrNeg1(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushrNeg1(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushrNeg1(J)J:0") "pitfall.PitShiftMaskLongKt#ushrNeg1(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushrNeg1(J)J") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushrNeg1(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushrNeg1(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushrNeg1(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushrNeg1(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushrNeg1(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushrNeg1(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushrNeg1(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushrNeg1(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushrNeg1(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushrNeg1(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushrNeg1(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushrNeg1(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushrNeg1(J)J:0") "pitfall.PitShiftMaskLongKt#ushrNeg1(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushrNeg1(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushrNeg1(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLongKt#ushrNeg1(J)J:0") "pitfall.PitShiftMaskLongKt#ushrNeg1(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushrNeg1(J)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskLongKt#oneShlBy(I)J" _root_.pitfall.PitShiftMaskLongKt.oneShlBy

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl(JI)J" _root_.pitfall.PitShiftMaskLongKt.shl

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl32(J)J" _root_.pitfall.PitShiftMaskLongKt.shl32

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl63(J)J" _root_.pitfall.PitShiftMaskLongKt.shl63

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl64(J)J" _root_.pitfall.PitShiftMaskLongKt.shl64

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl65(J)J" _root_.pitfall.PitShiftMaskLongKt.shl65

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shlNeg1(J)J" _root_.pitfall.PitShiftMaskLongKt.shlNeg1

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shr(JI)J" _root_.pitfall.PitShiftMaskLongKt.shr

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shr64(J)J" _root_.pitfall.PitShiftMaskLongKt.shr64

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shr65(J)J" _root_.pitfall.PitShiftMaskLongKt.shr65

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushr(JI)J" _root_.pitfall.PitShiftMaskLongKt.ushr

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushr64(J)J" _root_.pitfall.PitShiftMaskLongKt.ushr64

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushr65(J)J" _root_.pitfall.PitShiftMaskLongKt.ushr65

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushrNeg1(J)J" _root_.pitfall.PitShiftMaskLongKt.ushrNeg1

-- tv-method: "pitfall.PitShiftMaskLongKt#oneShlBy(I)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lshl,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftMaskLongKt.oneShlBy.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskLongKt#oneShlBy(I)J" _root_.pitfall.PitShiftMaskLongKt.oneShlBy [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskLongKt#shl(JI)J"
-- tv-kinds: expr.binop,expr.load,op.lshl,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftMaskLongKt.shl.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl(JI)J" _root_.pitfall.PitShiftMaskLongKt.shl [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskLongKt#shl32(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lshl,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftMaskLongKt.shl32.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl32(J)J" _root_.pitfall.PitShiftMaskLongKt.shl32 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskLongKt#shl63(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lshl,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftMaskLongKt.shl63.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl63(J)J" _root_.pitfall.PitShiftMaskLongKt.shl63 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskLongKt#shl64(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lshl,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftMaskLongKt.shl64.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl64(J)J" _root_.pitfall.PitShiftMaskLongKt.shl64 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskLongKt#shl65(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lshl,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftMaskLongKt.shl65.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shl65(J)J" _root_.pitfall.PitShiftMaskLongKt.shl65 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskLongKt#shlNeg1(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lshl,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftMaskLongKt.shlNeg1.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shlNeg1(J)J" _root_.pitfall.PitShiftMaskLongKt.shlNeg1 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskLongKt#shr(JI)J"
-- tv-kinds: expr.binop,expr.load,op.lshr,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftMaskLongKt.shr.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shr(JI)J" _root_.pitfall.PitShiftMaskLongKt.shr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskLongKt#shr64(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lshr,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftMaskLongKt.shr64.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shr64(J)J" _root_.pitfall.PitShiftMaskLongKt.shr64 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskLongKt#shr65(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lshr,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftMaskLongKt.shr65.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskLongKt#shr65(J)J" _root_.pitfall.PitShiftMaskLongKt.shr65 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskLongKt#ushr(JI)J"
-- tv-kinds: expr.binop,expr.load,op.lushr,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftMaskLongKt.ushr.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushr(JI)J" _root_.pitfall.PitShiftMaskLongKt.ushr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskLongKt#ushr64(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lushr,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftMaskLongKt.ushr64.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushr64(J)J" _root_.pitfall.PitShiftMaskLongKt.ushr64 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskLongKt#ushr65(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lushr,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftMaskLongKt.ushr65.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushr65(J)J" _root_.pitfall.PitShiftMaskLongKt.ushr65 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskLongKt#ushrNeg1(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lushr,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftMaskLongKt.ushrNeg1.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskLongKt#ushrNeg1(J)J" _root_.pitfall.PitShiftMaskLongKt.ushrNeg1 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
