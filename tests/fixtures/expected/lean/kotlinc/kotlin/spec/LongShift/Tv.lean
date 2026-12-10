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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongShiftKt#highWord(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongShiftKt#rotl(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongShiftKt#rotr(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongShiftKt#shiftOfSum(JII)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongShiftKt#shl(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongShiftKt#shr(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongShiftKt#ushr(JI)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongShiftKt#highWord(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongShiftKt#rotl(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongShiftKt#rotr(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongShiftKt#shiftOfSum(JII)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongShiftKt#shl(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongShiftKt#shr(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongShiftKt#ushr(JI)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongShiftKt#highWord(J)J"

achates_tv_active_leaf "active:spec.LongShiftKt#highWord(J)J:0" ["spec.LongShiftKt#highWord(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongShiftKt#highWord(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongShiftKt#highWord(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongShiftKt#highWord(J)J:0") "spec.LongShiftKt#highWord(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongShiftKt#highWord(J)J") (achates_tv_active% "active:spec.LongShiftKt#highWord(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#highWord(J)J:0") (achates_tv_active% "active:spec.LongShiftKt#highWord(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#highWord(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongShiftKt#highWord(J)J" (achates_tv_active% "active:spec.LongShiftKt#highWord(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongShiftKt#highWord(J)J" (achates_tv_active% "active:spec.LongShiftKt#highWord(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongShiftKt#highWord(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongShiftKt#highWord(J)J"

achates_tv_route_record _root_.Ir.doc "spec.LongShiftKt#highWord(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#highWord(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#highWord(J)J:0") "spec.LongShiftKt#highWord(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#highWord(J)J:0") (achates_tv_active% "active:spec.LongShiftKt#highWord(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#highWord(J)J:0") "spec.LongShiftKt#highWord(J)J"

achates_tv_words _root_.Ir.doc "spec.LongShiftKt#highWord(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongShiftKt#rotl(JI)J"

achates_tv_active_leaf "active:spec.LongShiftKt#rotl(JI)J:0" ["spec.LongShiftKt#rotl(JI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongShiftKt#rotl(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongShiftKt#rotl(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongShiftKt#rotl(JI)J:0") "spec.LongShiftKt#rotl(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongShiftKt#rotl(JI)J") (achates_tv_active% "active:spec.LongShiftKt#rotl(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#rotl(JI)J:0") (achates_tv_active% "active:spec.LongShiftKt#rotl(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#rotl(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongShiftKt#rotl(JI)J" (achates_tv_active% "active:spec.LongShiftKt#rotl(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongShiftKt#rotl(JI)J" (achates_tv_active% "active:spec.LongShiftKt#rotl(JI)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongShiftKt#rotl(JI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongShiftKt#rotl(JI)J"

achates_tv_route_record _root_.Ir.doc "spec.LongShiftKt#rotl(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#rotl(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#rotl(JI)J:0") "spec.LongShiftKt#rotl(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#rotl(JI)J:0") (achates_tv_active% "active:spec.LongShiftKt#rotl(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#rotl(JI)J:0") "spec.LongShiftKt#rotl(JI)J"

achates_tv_words _root_.Ir.doc "spec.LongShiftKt#rotl(JI)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongShiftKt#rotr(JI)J"

achates_tv_active_leaf "active:spec.LongShiftKt#rotr(JI)J:0" ["spec.LongShiftKt#rotr(JI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongShiftKt#rotr(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongShiftKt#rotr(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongShiftKt#rotr(JI)J:0") "spec.LongShiftKt#rotr(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongShiftKt#rotr(JI)J") (achates_tv_active% "active:spec.LongShiftKt#rotr(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#rotr(JI)J:0") (achates_tv_active% "active:spec.LongShiftKt#rotr(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#rotr(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongShiftKt#rotr(JI)J" (achates_tv_active% "active:spec.LongShiftKt#rotr(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongShiftKt#rotr(JI)J" (achates_tv_active% "active:spec.LongShiftKt#rotr(JI)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongShiftKt#rotr(JI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongShiftKt#rotr(JI)J"

achates_tv_route_record _root_.Ir.doc "spec.LongShiftKt#rotr(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#rotr(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#rotr(JI)J:0") "spec.LongShiftKt#rotr(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#rotr(JI)J:0") (achates_tv_active% "active:spec.LongShiftKt#rotr(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#rotr(JI)J:0") "spec.LongShiftKt#rotr(JI)J"

achates_tv_words _root_.Ir.doc "spec.LongShiftKt#rotr(JI)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongShiftKt#shiftOfSum(JII)J"

achates_tv_active_leaf "active:spec.LongShiftKt#shiftOfSum(JII)J:0" ["spec.LongShiftKt#shiftOfSum(JII)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongShiftKt#shiftOfSum(JII)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongShiftKt#shiftOfSum(JII)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongShiftKt#shiftOfSum(JII)J:0") "spec.LongShiftKt#shiftOfSum(JII)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongShiftKt#shiftOfSum(JII)J") (achates_tv_active% "active:spec.LongShiftKt#shiftOfSum(JII)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#shiftOfSum(JII)J:0") (achates_tv_active% "active:spec.LongShiftKt#shiftOfSum(JII)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#shiftOfSum(JII)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongShiftKt#shiftOfSum(JII)J" (achates_tv_active% "active:spec.LongShiftKt#shiftOfSum(JII)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongShiftKt#shiftOfSum(JII)J" (achates_tv_active% "active:spec.LongShiftKt#shiftOfSum(JII)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongShiftKt#shiftOfSum(JII)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongShiftKt#shiftOfSum(JII)J"

achates_tv_route_record _root_.Ir.doc "spec.LongShiftKt#shiftOfSum(JII)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#shiftOfSum(JII)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#shiftOfSum(JII)J:0") "spec.LongShiftKt#shiftOfSum(JII)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#shiftOfSum(JII)J:0") (achates_tv_active% "active:spec.LongShiftKt#shiftOfSum(JII)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#shiftOfSum(JII)J:0") "spec.LongShiftKt#shiftOfSum(JII)J"

achates_tv_words _root_.Ir.doc "spec.LongShiftKt#shiftOfSum(JII)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongShiftKt#shl(JI)J"

achates_tv_active_leaf "active:spec.LongShiftKt#shl(JI)J:0" ["spec.LongShiftKt#shl(JI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongShiftKt#shl(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongShiftKt#shl(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongShiftKt#shl(JI)J:0") "spec.LongShiftKt#shl(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongShiftKt#shl(JI)J") (achates_tv_active% "active:spec.LongShiftKt#shl(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#shl(JI)J:0") (achates_tv_active% "active:spec.LongShiftKt#shl(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#shl(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongShiftKt#shl(JI)J" (achates_tv_active% "active:spec.LongShiftKt#shl(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongShiftKt#shl(JI)J" (achates_tv_active% "active:spec.LongShiftKt#shl(JI)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongShiftKt#shl(JI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongShiftKt#shl(JI)J"

achates_tv_route_record _root_.Ir.doc "spec.LongShiftKt#shl(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#shl(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#shl(JI)J:0") "spec.LongShiftKt#shl(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#shl(JI)J:0") (achates_tv_active% "active:spec.LongShiftKt#shl(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#shl(JI)J:0") "spec.LongShiftKt#shl(JI)J"

achates_tv_words _root_.Ir.doc "spec.LongShiftKt#shl(JI)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongShiftKt#shr(JI)J"

achates_tv_active_leaf "active:spec.LongShiftKt#shr(JI)J:0" ["spec.LongShiftKt#shr(JI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongShiftKt#shr(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongShiftKt#shr(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongShiftKt#shr(JI)J:0") "spec.LongShiftKt#shr(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongShiftKt#shr(JI)J") (achates_tv_active% "active:spec.LongShiftKt#shr(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#shr(JI)J:0") (achates_tv_active% "active:spec.LongShiftKt#shr(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#shr(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongShiftKt#shr(JI)J" (achates_tv_active% "active:spec.LongShiftKt#shr(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongShiftKt#shr(JI)J" (achates_tv_active% "active:spec.LongShiftKt#shr(JI)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongShiftKt#shr(JI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongShiftKt#shr(JI)J"

achates_tv_route_record _root_.Ir.doc "spec.LongShiftKt#shr(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#shr(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#shr(JI)J:0") "spec.LongShiftKt#shr(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#shr(JI)J:0") (achates_tv_active% "active:spec.LongShiftKt#shr(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#shr(JI)J:0") "spec.LongShiftKt#shr(JI)J"

achates_tv_words _root_.Ir.doc "spec.LongShiftKt#shr(JI)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongShiftKt#ushr(JI)J"

achates_tv_active_leaf "active:spec.LongShiftKt#ushr(JI)J:0" ["spec.LongShiftKt#ushr(JI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongShiftKt#ushr(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongShiftKt#ushr(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongShiftKt#ushr(JI)J:0") "spec.LongShiftKt#ushr(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongShiftKt#ushr(JI)J") (achates_tv_active% "active:spec.LongShiftKt#ushr(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#ushr(JI)J:0") (achates_tv_active% "active:spec.LongShiftKt#ushr(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#ushr(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongShiftKt#ushr(JI)J" (achates_tv_active% "active:spec.LongShiftKt#ushr(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongShiftKt#ushr(JI)J" (achates_tv_active% "active:spec.LongShiftKt#ushr(JI)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongShiftKt#ushr(JI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongShiftKt#ushr(JI)J"

achates_tv_route_record _root_.Ir.doc "spec.LongShiftKt#ushr(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#ushr(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#ushr(JI)J:0") "spec.LongShiftKt#ushr(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#ushr(JI)J:0") (achates_tv_active% "active:spec.LongShiftKt#ushr(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShiftKt#ushr(JI)J:0") "spec.LongShiftKt#ushr(JI)J"

achates_tv_words _root_.Ir.doc "spec.LongShiftKt#ushr(JI)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.LongShiftKt#highWord(J)J" _root_.spec.LongShiftKt.highWord

achates_tv_scalar_entry _root_.Ir.doc "spec.LongShiftKt#rotl(JI)J" _root_.spec.LongShiftKt.rotl

achates_tv_scalar_entry _root_.Ir.doc "spec.LongShiftKt#rotr(JI)J" _root_.spec.LongShiftKt.rotr

achates_tv_scalar_entry _root_.Ir.doc "spec.LongShiftKt#shiftOfSum(JII)J" _root_.spec.LongShiftKt.shiftOfSum

achates_tv_scalar_entry _root_.Ir.doc "spec.LongShiftKt#shl(JI)J" _root_.spec.LongShiftKt.shl

achates_tv_scalar_entry _root_.Ir.doc "spec.LongShiftKt#shr(JI)J" _root_.spec.LongShiftKt.shr

achates_tv_scalar_entry _root_.Ir.doc "spec.LongShiftKt#ushr(JI)J" _root_.spec.LongShiftKt.ushr

-- tv-method: "spec.LongShiftKt#highWord(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lushr,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongShiftKt.highWord.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongShiftKt#highWord(J)J" _root_.spec.LongShiftKt.highWord [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongShiftKt#rotl(JI)J"
-- tv-kinds: expr.binop,expr.load,expr.unop,op.ineg,op.lor,op.lshl,op.lushr,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongShiftKt.rotl.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongShiftKt#rotl(JI)J" _root_.spec.LongShiftKt.rotl [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongShiftKt#rotr(JI)J"
-- tv-kinds: expr.binop,expr.load,expr.unop,op.ineg,op.lor,op.lshl,op.lushr,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongShiftKt.rotr.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongShiftKt#rotr(JI)J" _root_.spec.LongShiftKt.rotr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongShiftKt#shiftOfSum(JII)J"
-- tv-kinds: expr.binop,expr.load,op.iadd,op.lshr,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongShiftKt.shiftOfSum.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongShiftKt#shiftOfSum(JII)J" _root_.spec.LongShiftKt.shiftOfSum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongShiftKt#shl(JI)J"
-- tv-kinds: expr.binop,expr.load,op.lshl,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongShiftKt.shl.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongShiftKt#shl(JI)J" _root_.spec.LongShiftKt.shl [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongShiftKt#shr(JI)J"
-- tv-kinds: expr.binop,expr.load,op.lshr,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongShiftKt.shr.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongShiftKt#shr(JI)J" _root_.spec.LongShiftKt.shr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongShiftKt#ushr(JI)J"
-- tv-kinds: expr.binop,expr.load,op.lushr,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongShiftKt.ushr.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongShiftKt#ushr(JI)J" _root_.spec.LongShiftKt.ushr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
