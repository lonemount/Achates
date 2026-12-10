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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskLong#oneShlBy(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskLong#shl(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskLong#shl32(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskLong#shl63(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskLong#shl64(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskLong#shl65(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskLong#shlNeg1(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskLong#shr(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskLong#shr64(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskLong#shr65(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskLong#ushr(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskLong#ushr64(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskLong#ushr65(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftMaskLong#ushrNeg1(J)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskLong#oneShlBy(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskLong#shl(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskLong#shl32(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskLong#shl63(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskLong#shl64(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskLong#shl65(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskLong#shlNeg1(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskLong#shr(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskLong#shr64(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskLong#shr65(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskLong#ushr(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskLong#ushr64(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskLong#ushr65(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftMaskLong#ushrNeg1(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskLong#oneShlBy(I)J"

achates_tv_active_leaf "active:pitfall.PitShiftMaskLong#oneShlBy(I)J:0" ["pitfall.PitShiftMaskLong#oneShlBy(I)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskLong#oneShlBy(I)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskLong#oneShlBy(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskLong#oneShlBy(I)J:0") "pitfall.PitShiftMaskLong#oneShlBy(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskLong#oneShlBy(I)J") (achates_tv_active% "active:pitfall.PitShiftMaskLong#oneShlBy(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#oneShlBy(I)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLong#oneShlBy(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#oneShlBy(I)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskLong#oneShlBy(I)J" (achates_tv_active% "active:pitfall.PitShiftMaskLong#oneShlBy(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskLong#oneShlBy(I)J" (achates_tv_active% "active:pitfall.PitShiftMaskLong#oneShlBy(I)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskLong#oneShlBy(I)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskLong#oneShlBy(I)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskLong#oneShlBy(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#oneShlBy(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#oneShlBy(I)J:0") "pitfall.PitShiftMaskLong#oneShlBy(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#oneShlBy(I)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLong#oneShlBy(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#oneShlBy(I)J:0") "pitfall.PitShiftMaskLong#oneShlBy(I)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskLong#oneShlBy(I)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskLong#shl(JI)J"

achates_tv_active_leaf "active:pitfall.PitShiftMaskLong#shl(JI)J:0" ["pitfall.PitShiftMaskLong#shl(JI)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl(JI)J:0") "pitfall.PitShiftMaskLong#shl(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskLong#shl(JI)J") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl(JI)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskLong#shl(JI)J" (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskLong#shl(JI)J" (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl(JI)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskLong#shl(JI)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskLong#shl(JI)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskLong#shl(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl(JI)J:0") "pitfall.PitShiftMaskLong#shl(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl(JI)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl(JI)J:0") "pitfall.PitShiftMaskLong#shl(JI)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskLong#shl(JI)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskLong#shl32(J)J"

achates_tv_active_leaf "active:pitfall.PitShiftMaskLong#shl32(J)J:0" ["pitfall.PitShiftMaskLong#shl32(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl32(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl32(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl32(J)J:0") "pitfall.PitShiftMaskLong#shl32(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskLong#shl32(J)J") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl32(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl32(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl32(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl32(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskLong#shl32(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl32(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskLong#shl32(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl32(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskLong#shl32(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskLong#shl32(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskLong#shl32(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl32(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl32(J)J:0") "pitfall.PitShiftMaskLong#shl32(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl32(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl32(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl32(J)J:0") "pitfall.PitShiftMaskLong#shl32(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskLong#shl32(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskLong#shl63(J)J"

achates_tv_active_leaf "active:pitfall.PitShiftMaskLong#shl63(J)J:0" ["pitfall.PitShiftMaskLong#shl63(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl63(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl63(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl63(J)J:0") "pitfall.PitShiftMaskLong#shl63(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskLong#shl63(J)J") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl63(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl63(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl63(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl63(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskLong#shl63(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl63(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskLong#shl63(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl63(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskLong#shl63(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskLong#shl63(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskLong#shl63(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl63(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl63(J)J:0") "pitfall.PitShiftMaskLong#shl63(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl63(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl63(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl63(J)J:0") "pitfall.PitShiftMaskLong#shl63(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskLong#shl63(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskLong#shl64(J)J"

achates_tv_active_leaf "active:pitfall.PitShiftMaskLong#shl64(J)J:0" ["pitfall.PitShiftMaskLong#shl64(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl64(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl64(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl64(J)J:0") "pitfall.PitShiftMaskLong#shl64(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskLong#shl64(J)J") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl64(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl64(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl64(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl64(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskLong#shl64(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl64(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskLong#shl64(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl64(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskLong#shl64(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskLong#shl64(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskLong#shl64(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl64(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl64(J)J:0") "pitfall.PitShiftMaskLong#shl64(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl64(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl64(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl64(J)J:0") "pitfall.PitShiftMaskLong#shl64(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskLong#shl64(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskLong#shl65(J)J"

achates_tv_active_leaf "active:pitfall.PitShiftMaskLong#shl65(J)J:0" ["pitfall.PitShiftMaskLong#shl65(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl65(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl65(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl65(J)J:0") "pitfall.PitShiftMaskLong#shl65(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskLong#shl65(J)J") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl65(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl65(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl65(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl65(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskLong#shl65(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl65(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskLong#shl65(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl65(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskLong#shl65(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskLong#shl65(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskLong#shl65(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl65(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl65(J)J:0") "pitfall.PitShiftMaskLong#shl65(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl65(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl65(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shl65(J)J:0") "pitfall.PitShiftMaskLong#shl65(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskLong#shl65(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskLong#shlNeg1(J)J"

achates_tv_active_leaf "active:pitfall.PitShiftMaskLong#shlNeg1(J)J:0" ["pitfall.PitShiftMaskLong#shlNeg1(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskLong#shlNeg1(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskLong#shlNeg1(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskLong#shlNeg1(J)J:0") "pitfall.PitShiftMaskLong#shlNeg1(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskLong#shlNeg1(J)J") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shlNeg1(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shlNeg1(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shlNeg1(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shlNeg1(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskLong#shlNeg1(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLong#shlNeg1(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskLong#shlNeg1(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLong#shlNeg1(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskLong#shlNeg1(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskLong#shlNeg1(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskLong#shlNeg1(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shlNeg1(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shlNeg1(J)J:0") "pitfall.PitShiftMaskLong#shlNeg1(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shlNeg1(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shlNeg1(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shlNeg1(J)J:0") "pitfall.PitShiftMaskLong#shlNeg1(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskLong#shlNeg1(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskLong#shr(JI)J"

achates_tv_active_leaf "active:pitfall.PitShiftMaskLong#shr(JI)J:0" ["pitfall.PitShiftMaskLong#shr(JI)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr(JI)J:0") "pitfall.PitShiftMaskLong#shr(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskLong#shr(JI)J") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr(JI)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskLong#shr(JI)J" (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskLong#shr(JI)J" (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr(JI)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskLong#shr(JI)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskLong#shr(JI)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskLong#shr(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr(JI)J:0") "pitfall.PitShiftMaskLong#shr(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr(JI)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr(JI)J:0") "pitfall.PitShiftMaskLong#shr(JI)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskLong#shr(JI)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskLong#shr64(J)J"

achates_tv_active_leaf "active:pitfall.PitShiftMaskLong#shr64(J)J:0" ["pitfall.PitShiftMaskLong#shr64(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr64(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr64(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr64(J)J:0") "pitfall.PitShiftMaskLong#shr64(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskLong#shr64(J)J") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr64(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr64(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr64(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr64(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskLong#shr64(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr64(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskLong#shr64(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr64(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskLong#shr64(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskLong#shr64(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskLong#shr64(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr64(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr64(J)J:0") "pitfall.PitShiftMaskLong#shr64(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr64(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr64(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr64(J)J:0") "pitfall.PitShiftMaskLong#shr64(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskLong#shr64(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskLong#shr65(J)J"

achates_tv_active_leaf "active:pitfall.PitShiftMaskLong#shr65(J)J:0" ["pitfall.PitShiftMaskLong#shr65(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr65(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr65(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr65(J)J:0") "pitfall.PitShiftMaskLong#shr65(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskLong#shr65(J)J") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr65(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr65(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr65(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr65(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskLong#shr65(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr65(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskLong#shr65(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr65(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskLong#shr65(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskLong#shr65(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskLong#shr65(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr65(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr65(J)J:0") "pitfall.PitShiftMaskLong#shr65(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr65(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr65(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#shr65(J)J:0") "pitfall.PitShiftMaskLong#shr65(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskLong#shr65(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskLong#ushr(JI)J"

achates_tv_active_leaf "active:pitfall.PitShiftMaskLong#ushr(JI)J:0" ["pitfall.PitShiftMaskLong#ushr(JI)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr(JI)J:0") "pitfall.PitShiftMaskLong#ushr(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskLong#ushr(JI)J") (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr(JI)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskLong#ushr(JI)J" (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskLong#ushr(JI)J" (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr(JI)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskLong#ushr(JI)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskLong#ushr(JI)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskLong#ushr(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr(JI)J:0") "pitfall.PitShiftMaskLong#ushr(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr(JI)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr(JI)J:0") "pitfall.PitShiftMaskLong#ushr(JI)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskLong#ushr(JI)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskLong#ushr64(J)J"

achates_tv_active_leaf "active:pitfall.PitShiftMaskLong#ushr64(J)J:0" ["pitfall.PitShiftMaskLong#ushr64(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr64(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr64(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr64(J)J:0") "pitfall.PitShiftMaskLong#ushr64(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskLong#ushr64(J)J") (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr64(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr64(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr64(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr64(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskLong#ushr64(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr64(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskLong#ushr64(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr64(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskLong#ushr64(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskLong#ushr64(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskLong#ushr64(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr64(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr64(J)J:0") "pitfall.PitShiftMaskLong#ushr64(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr64(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr64(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr64(J)J:0") "pitfall.PitShiftMaskLong#ushr64(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskLong#ushr64(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskLong#ushr65(J)J"

achates_tv_active_leaf "active:pitfall.PitShiftMaskLong#ushr65(J)J:0" ["pitfall.PitShiftMaskLong#ushr65(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr65(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr65(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr65(J)J:0") "pitfall.PitShiftMaskLong#ushr65(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskLong#ushr65(J)J") (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr65(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr65(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr65(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr65(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskLong#ushr65(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr65(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskLong#ushr65(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr65(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskLong#ushr65(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskLong#ushr65(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskLong#ushr65(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr65(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr65(J)J:0") "pitfall.PitShiftMaskLong#ushr65(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr65(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr65(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushr65(J)J:0") "pitfall.PitShiftMaskLong#ushr65(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskLong#ushr65(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftMaskLong#ushrNeg1(J)J"

achates_tv_active_leaf "active:pitfall.PitShiftMaskLong#ushrNeg1(J)J:0" ["pitfall.PitShiftMaskLong#ushrNeg1(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushrNeg1(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushrNeg1(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushrNeg1(J)J:0") "pitfall.PitShiftMaskLong#ushrNeg1(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftMaskLong#ushrNeg1(J)J") (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushrNeg1(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushrNeg1(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushrNeg1(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushrNeg1(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftMaskLong#ushrNeg1(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushrNeg1(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftMaskLong#ushrNeg1(J)J" (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushrNeg1(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftMaskLong#ushrNeg1(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftMaskLong#ushrNeg1(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftMaskLong#ushrNeg1(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushrNeg1(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushrNeg1(J)J:0") "pitfall.PitShiftMaskLong#ushrNeg1(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushrNeg1(J)J:0") (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushrNeg1(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftMaskLong#ushrNeg1(J)J:0") "pitfall.PitShiftMaskLong#ushrNeg1(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftMaskLong#ushrNeg1(J)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskLong#oneShlBy(I)J" _root_.pitfall.PitShiftMaskLong.oneShlBy

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskLong#shl(JI)J" _root_.pitfall.PitShiftMaskLong.shl

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskLong#shl32(J)J" _root_.pitfall.PitShiftMaskLong.shl32

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskLong#shl63(J)J" _root_.pitfall.PitShiftMaskLong.shl63

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskLong#shl64(J)J" _root_.pitfall.PitShiftMaskLong.shl64

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskLong#shl65(J)J" _root_.pitfall.PitShiftMaskLong.shl65

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskLong#shlNeg1(J)J" _root_.pitfall.PitShiftMaskLong.shlNeg1

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskLong#shr(JI)J" _root_.pitfall.PitShiftMaskLong.shr

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskLong#shr64(J)J" _root_.pitfall.PitShiftMaskLong.shr64

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskLong#shr65(J)J" _root_.pitfall.PitShiftMaskLong.shr65

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskLong#ushr(JI)J" _root_.pitfall.PitShiftMaskLong.ushr

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskLong#ushr64(J)J" _root_.pitfall.PitShiftMaskLong.ushr64

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskLong#ushr65(J)J" _root_.pitfall.PitShiftMaskLong.ushr65

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftMaskLong#ushrNeg1(J)J" _root_.pitfall.PitShiftMaskLong.ushrNeg1

-- tv-method: "pitfall.PitShiftMaskLong#oneShlBy(I)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lshl,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftMaskLong.oneShlBy.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskLong#oneShlBy(I)J" _root_.pitfall.PitShiftMaskLong.oneShlBy [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskLong#shl(JI)J"
-- tv-kinds: expr.binop,expr.load,op.lshl,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftMaskLong.shl.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskLong#shl(JI)J" _root_.pitfall.PitShiftMaskLong.shl [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskLong#shl32(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lshl,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftMaskLong.shl32.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskLong#shl32(J)J" _root_.pitfall.PitShiftMaskLong.shl32 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskLong#shl63(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lshl,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftMaskLong.shl63.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskLong#shl63(J)J" _root_.pitfall.PitShiftMaskLong.shl63 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskLong#shl64(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lshl,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftMaskLong.shl64.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskLong#shl64(J)J" _root_.pitfall.PitShiftMaskLong.shl64 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskLong#shl65(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lshl,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftMaskLong.shl65.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskLong#shl65(J)J" _root_.pitfall.PitShiftMaskLong.shl65 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskLong#shlNeg1(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lshl,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftMaskLong.shlNeg1.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskLong#shlNeg1(J)J" _root_.pitfall.PitShiftMaskLong.shlNeg1 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskLong#shr(JI)J"
-- tv-kinds: expr.binop,expr.load,op.lshr,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftMaskLong.shr.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskLong#shr(JI)J" _root_.pitfall.PitShiftMaskLong.shr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskLong#shr64(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lshr,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftMaskLong.shr64.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskLong#shr64(J)J" _root_.pitfall.PitShiftMaskLong.shr64 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskLong#shr65(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lshr,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftMaskLong.shr65.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskLong#shr65(J)J" _root_.pitfall.PitShiftMaskLong.shr65 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskLong#ushr(JI)J"
-- tv-kinds: expr.binop,expr.load,op.lushr,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftMaskLong.ushr.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskLong#ushr(JI)J" _root_.pitfall.PitShiftMaskLong.ushr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskLong#ushr64(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lushr,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftMaskLong.ushr64.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskLong#ushr64(J)J" _root_.pitfall.PitShiftMaskLong.ushr64 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskLong#ushr65(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lushr,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftMaskLong.ushr65.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskLong#ushr65(J)J" _root_.pitfall.PitShiftMaskLong.ushr65 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftMaskLong#ushrNeg1(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lushr,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftMaskLong.ushrNeg1.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftMaskLong#ushrNeg1(J)J" _root_.pitfall.PitShiftMaskLong.ushrNeg1 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
