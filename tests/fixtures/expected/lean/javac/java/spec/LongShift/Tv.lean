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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongShift#highWord(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongShift#rotl(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongShift#rotr(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongShift#shiftOfSum(JII)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongShift#shl(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongShift#shr(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongShift#ushr(JI)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongShift#highWord(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongShift#rotl(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongShift#rotr(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongShift#shiftOfSum(JII)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongShift#shl(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongShift#shr(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongShift#ushr(JI)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongShift#highWord(J)J"

achates_tv_active_leaf "active:spec.LongShift#highWord(J)J:0" ["spec.LongShift#highWord(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongShift#highWord(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongShift#highWord(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongShift#highWord(J)J:0") "spec.LongShift#highWord(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongShift#highWord(J)J") (achates_tv_active% "active:spec.LongShift#highWord(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#highWord(J)J:0") (achates_tv_active% "active:spec.LongShift#highWord(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#highWord(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongShift#highWord(J)J" (achates_tv_active% "active:spec.LongShift#highWord(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongShift#highWord(J)J" (achates_tv_active% "active:spec.LongShift#highWord(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongShift#highWord(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongShift#highWord(J)J"

achates_tv_route_record _root_.Ir.doc "spec.LongShift#highWord(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#highWord(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#highWord(J)J:0") "spec.LongShift#highWord(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#highWord(J)J:0") (achates_tv_active% "active:spec.LongShift#highWord(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#highWord(J)J:0") "spec.LongShift#highWord(J)J"

achates_tv_words _root_.Ir.doc "spec.LongShift#highWord(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongShift#rotl(JI)J"

achates_tv_active_leaf "active:spec.LongShift#rotl(JI)J:0" ["spec.LongShift#rotl(JI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongShift#rotl(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongShift#rotl(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongShift#rotl(JI)J:0") "spec.LongShift#rotl(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongShift#rotl(JI)J") (achates_tv_active% "active:spec.LongShift#rotl(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#rotl(JI)J:0") (achates_tv_active% "active:spec.LongShift#rotl(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#rotl(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongShift#rotl(JI)J" (achates_tv_active% "active:spec.LongShift#rotl(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongShift#rotl(JI)J" (achates_tv_active% "active:spec.LongShift#rotl(JI)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongShift#rotl(JI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongShift#rotl(JI)J"

achates_tv_route_record _root_.Ir.doc "spec.LongShift#rotl(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#rotl(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#rotl(JI)J:0") "spec.LongShift#rotl(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#rotl(JI)J:0") (achates_tv_active% "active:spec.LongShift#rotl(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#rotl(JI)J:0") "spec.LongShift#rotl(JI)J"

achates_tv_words _root_.Ir.doc "spec.LongShift#rotl(JI)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongShift#rotr(JI)J"

achates_tv_active_leaf "active:spec.LongShift#rotr(JI)J:0" ["spec.LongShift#rotr(JI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongShift#rotr(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongShift#rotr(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongShift#rotr(JI)J:0") "spec.LongShift#rotr(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongShift#rotr(JI)J") (achates_tv_active% "active:spec.LongShift#rotr(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#rotr(JI)J:0") (achates_tv_active% "active:spec.LongShift#rotr(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#rotr(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongShift#rotr(JI)J" (achates_tv_active% "active:spec.LongShift#rotr(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongShift#rotr(JI)J" (achates_tv_active% "active:spec.LongShift#rotr(JI)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongShift#rotr(JI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongShift#rotr(JI)J"

achates_tv_route_record _root_.Ir.doc "spec.LongShift#rotr(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#rotr(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#rotr(JI)J:0") "spec.LongShift#rotr(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#rotr(JI)J:0") (achates_tv_active% "active:spec.LongShift#rotr(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#rotr(JI)J:0") "spec.LongShift#rotr(JI)J"

achates_tv_words _root_.Ir.doc "spec.LongShift#rotr(JI)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongShift#shiftOfSum(JII)J"

achates_tv_active_leaf "active:spec.LongShift#shiftOfSum(JII)J:0" ["spec.LongShift#shiftOfSum(JII)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongShift#shiftOfSum(JII)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongShift#shiftOfSum(JII)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongShift#shiftOfSum(JII)J:0") "spec.LongShift#shiftOfSum(JII)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongShift#shiftOfSum(JII)J") (achates_tv_active% "active:spec.LongShift#shiftOfSum(JII)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#shiftOfSum(JII)J:0") (achates_tv_active% "active:spec.LongShift#shiftOfSum(JII)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#shiftOfSum(JII)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongShift#shiftOfSum(JII)J" (achates_tv_active% "active:spec.LongShift#shiftOfSum(JII)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongShift#shiftOfSum(JII)J" (achates_tv_active% "active:spec.LongShift#shiftOfSum(JII)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongShift#shiftOfSum(JII)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongShift#shiftOfSum(JII)J"

achates_tv_route_record _root_.Ir.doc "spec.LongShift#shiftOfSum(JII)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#shiftOfSum(JII)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#shiftOfSum(JII)J:0") "spec.LongShift#shiftOfSum(JII)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#shiftOfSum(JII)J:0") (achates_tv_active% "active:spec.LongShift#shiftOfSum(JII)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#shiftOfSum(JII)J:0") "spec.LongShift#shiftOfSum(JII)J"

achates_tv_words _root_.Ir.doc "spec.LongShift#shiftOfSum(JII)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongShift#shl(JI)J"

achates_tv_active_leaf "active:spec.LongShift#shl(JI)J:0" ["spec.LongShift#shl(JI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongShift#shl(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongShift#shl(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongShift#shl(JI)J:0") "spec.LongShift#shl(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongShift#shl(JI)J") (achates_tv_active% "active:spec.LongShift#shl(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#shl(JI)J:0") (achates_tv_active% "active:spec.LongShift#shl(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#shl(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongShift#shl(JI)J" (achates_tv_active% "active:spec.LongShift#shl(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongShift#shl(JI)J" (achates_tv_active% "active:spec.LongShift#shl(JI)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongShift#shl(JI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongShift#shl(JI)J"

achates_tv_route_record _root_.Ir.doc "spec.LongShift#shl(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#shl(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#shl(JI)J:0") "spec.LongShift#shl(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#shl(JI)J:0") (achates_tv_active% "active:spec.LongShift#shl(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#shl(JI)J:0") "spec.LongShift#shl(JI)J"

achates_tv_words _root_.Ir.doc "spec.LongShift#shl(JI)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongShift#shr(JI)J"

achates_tv_active_leaf "active:spec.LongShift#shr(JI)J:0" ["spec.LongShift#shr(JI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongShift#shr(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongShift#shr(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongShift#shr(JI)J:0") "spec.LongShift#shr(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongShift#shr(JI)J") (achates_tv_active% "active:spec.LongShift#shr(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#shr(JI)J:0") (achates_tv_active% "active:spec.LongShift#shr(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#shr(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongShift#shr(JI)J" (achates_tv_active% "active:spec.LongShift#shr(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongShift#shr(JI)J" (achates_tv_active% "active:spec.LongShift#shr(JI)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongShift#shr(JI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongShift#shr(JI)J"

achates_tv_route_record _root_.Ir.doc "spec.LongShift#shr(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#shr(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#shr(JI)J:0") "spec.LongShift#shr(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#shr(JI)J:0") (achates_tv_active% "active:spec.LongShift#shr(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#shr(JI)J:0") "spec.LongShift#shr(JI)J"

achates_tv_words _root_.Ir.doc "spec.LongShift#shr(JI)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongShift#ushr(JI)J"

achates_tv_active_leaf "active:spec.LongShift#ushr(JI)J:0" ["spec.LongShift#ushr(JI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongShift#ushr(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongShift#ushr(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongShift#ushr(JI)J:0") "spec.LongShift#ushr(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongShift#ushr(JI)J") (achates_tv_active% "active:spec.LongShift#ushr(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#ushr(JI)J:0") (achates_tv_active% "active:spec.LongShift#ushr(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#ushr(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongShift#ushr(JI)J" (achates_tv_active% "active:spec.LongShift#ushr(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongShift#ushr(JI)J" (achates_tv_active% "active:spec.LongShift#ushr(JI)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongShift#ushr(JI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongShift#ushr(JI)J"

achates_tv_route_record _root_.Ir.doc "spec.LongShift#ushr(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#ushr(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#ushr(JI)J:0") "spec.LongShift#ushr(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#ushr(JI)J:0") (achates_tv_active% "active:spec.LongShift#ushr(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongShift#ushr(JI)J:0") "spec.LongShift#ushr(JI)J"

achates_tv_words _root_.Ir.doc "spec.LongShift#ushr(JI)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.LongShift#highWord(J)J" _root_.spec.LongShift.highWord

achates_tv_scalar_entry _root_.Ir.doc "spec.LongShift#rotl(JI)J" _root_.spec.LongShift.rotl

achates_tv_scalar_entry _root_.Ir.doc "spec.LongShift#rotr(JI)J" _root_.spec.LongShift.rotr

achates_tv_scalar_entry _root_.Ir.doc "spec.LongShift#shiftOfSum(JII)J" _root_.spec.LongShift.shiftOfSum

achates_tv_scalar_entry _root_.Ir.doc "spec.LongShift#shl(JI)J" _root_.spec.LongShift.shl

achates_tv_scalar_entry _root_.Ir.doc "spec.LongShift#shr(JI)J" _root_.spec.LongShift.shr

achates_tv_scalar_entry _root_.Ir.doc "spec.LongShift#ushr(JI)J" _root_.spec.LongShift.ushr

-- tv-method: "spec.LongShift#highWord(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lushr,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongShift.highWord.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongShift#highWord(J)J" _root_.spec.LongShift.highWord [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongShift#rotl(JI)J"
-- tv-kinds: expr.binop,expr.load,expr.unop,op.ineg,op.lor,op.lshl,op.lushr,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongShift.rotl.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongShift#rotl(JI)J" _root_.spec.LongShift.rotl [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongShift#rotr(JI)J"
-- tv-kinds: expr.binop,expr.load,expr.unop,op.ineg,op.lor,op.lshl,op.lushr,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongShift.rotr.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongShift#rotr(JI)J" _root_.spec.LongShift.rotr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongShift#shiftOfSum(JII)J"
-- tv-kinds: expr.binop,expr.load,op.iadd,op.lshr,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongShift.shiftOfSum.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongShift#shiftOfSum(JII)J" _root_.spec.LongShift.shiftOfSum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongShift#shl(JI)J"
-- tv-kinds: expr.binop,expr.load,op.lshl,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongShift.shl.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongShift#shl(JI)J" _root_.spec.LongShift.shl [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongShift#shr(JI)J"
-- tv-kinds: expr.binop,expr.load,op.lshr,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongShift.shr.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongShift#shr(JI)J" _root_.spec.LongShift.shr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongShift#ushr(JI)J"
-- tv-kinds: expr.binop,expr.load,op.lushr,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongShift.ushr.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongShift#ushr(JI)J" _root_.spec.LongShift.ushr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
