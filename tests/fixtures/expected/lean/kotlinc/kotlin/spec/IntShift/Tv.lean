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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntShiftKt#rotl(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntShiftKt#rotr(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntShiftKt#shiftOfSum(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntShiftKt#shl(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntShiftKt#shlTwice(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntShiftKt#shr(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntShiftKt#ushr(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntShiftKt#rotl(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntShiftKt#rotr(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntShiftKt#shiftOfSum(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntShiftKt#shl(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntShiftKt#shlTwice(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntShiftKt#shr(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntShiftKt#ushr(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntShiftKt#rotl(II)I"

achates_tv_active_leaf "active:spec.IntShiftKt#rotl(II)I:0" ["spec.IntShiftKt#rotl(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntShiftKt#rotl(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntShiftKt#rotl(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntShiftKt#rotl(II)I:0") "spec.IntShiftKt#rotl(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntShiftKt#rotl(II)I") (achates_tv_active% "active:spec.IntShiftKt#rotl(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#rotl(II)I:0") (achates_tv_active% "active:spec.IntShiftKt#rotl(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#rotl(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntShiftKt#rotl(II)I" (achates_tv_active% "active:spec.IntShiftKt#rotl(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntShiftKt#rotl(II)I" (achates_tv_active% "active:spec.IntShiftKt#rotl(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntShiftKt#rotl(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntShiftKt#rotl(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IntShiftKt#rotl(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#rotl(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#rotl(II)I:0") "spec.IntShiftKt#rotl(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#rotl(II)I:0") (achates_tv_active% "active:spec.IntShiftKt#rotl(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#rotl(II)I:0") "spec.IntShiftKt#rotl(II)I"

achates_tv_words _root_.Ir.doc "spec.IntShiftKt#rotl(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntShiftKt#rotr(II)I"

achates_tv_active_leaf "active:spec.IntShiftKt#rotr(II)I:0" ["spec.IntShiftKt#rotr(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntShiftKt#rotr(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntShiftKt#rotr(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntShiftKt#rotr(II)I:0") "spec.IntShiftKt#rotr(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntShiftKt#rotr(II)I") (achates_tv_active% "active:spec.IntShiftKt#rotr(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#rotr(II)I:0") (achates_tv_active% "active:spec.IntShiftKt#rotr(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#rotr(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntShiftKt#rotr(II)I" (achates_tv_active% "active:spec.IntShiftKt#rotr(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntShiftKt#rotr(II)I" (achates_tv_active% "active:spec.IntShiftKt#rotr(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntShiftKt#rotr(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntShiftKt#rotr(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IntShiftKt#rotr(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#rotr(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#rotr(II)I:0") "spec.IntShiftKt#rotr(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#rotr(II)I:0") (achates_tv_active% "active:spec.IntShiftKt#rotr(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#rotr(II)I:0") "spec.IntShiftKt#rotr(II)I"

achates_tv_words _root_.Ir.doc "spec.IntShiftKt#rotr(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntShiftKt#shiftOfSum(III)I"

achates_tv_active_leaf "active:spec.IntShiftKt#shiftOfSum(III)I:0" ["spec.IntShiftKt#shiftOfSum(III)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntShiftKt#shiftOfSum(III)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntShiftKt#shiftOfSum(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntShiftKt#shiftOfSum(III)I:0") "spec.IntShiftKt#shiftOfSum(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntShiftKt#shiftOfSum(III)I") (achates_tv_active% "active:spec.IntShiftKt#shiftOfSum(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#shiftOfSum(III)I:0") (achates_tv_active% "active:spec.IntShiftKt#shiftOfSum(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#shiftOfSum(III)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntShiftKt#shiftOfSum(III)I" (achates_tv_active% "active:spec.IntShiftKt#shiftOfSum(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntShiftKt#shiftOfSum(III)I" (achates_tv_active% "active:spec.IntShiftKt#shiftOfSum(III)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntShiftKt#shiftOfSum(III)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntShiftKt#shiftOfSum(III)I"

achates_tv_route_record _root_.Ir.doc "spec.IntShiftKt#shiftOfSum(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#shiftOfSum(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#shiftOfSum(III)I:0") "spec.IntShiftKt#shiftOfSum(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#shiftOfSum(III)I:0") (achates_tv_active% "active:spec.IntShiftKt#shiftOfSum(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#shiftOfSum(III)I:0") "spec.IntShiftKt#shiftOfSum(III)I"

achates_tv_words _root_.Ir.doc "spec.IntShiftKt#shiftOfSum(III)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntShiftKt#shl(II)I"

achates_tv_active_leaf "active:spec.IntShiftKt#shl(II)I:0" ["spec.IntShiftKt#shl(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntShiftKt#shl(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntShiftKt#shl(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntShiftKt#shl(II)I:0") "spec.IntShiftKt#shl(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntShiftKt#shl(II)I") (achates_tv_active% "active:spec.IntShiftKt#shl(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#shl(II)I:0") (achates_tv_active% "active:spec.IntShiftKt#shl(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#shl(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntShiftKt#shl(II)I" (achates_tv_active% "active:spec.IntShiftKt#shl(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntShiftKt#shl(II)I" (achates_tv_active% "active:spec.IntShiftKt#shl(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntShiftKt#shl(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntShiftKt#shl(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IntShiftKt#shl(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#shl(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#shl(II)I:0") "spec.IntShiftKt#shl(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#shl(II)I:0") (achates_tv_active% "active:spec.IntShiftKt#shl(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#shl(II)I:0") "spec.IntShiftKt#shl(II)I"

achates_tv_words _root_.Ir.doc "spec.IntShiftKt#shl(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntShiftKt#shlTwice(III)I"

achates_tv_active_leaf "active:spec.IntShiftKt#shlTwice(III)I:0" ["spec.IntShiftKt#shlTwice(III)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntShiftKt#shlTwice(III)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntShiftKt#shlTwice(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntShiftKt#shlTwice(III)I:0") "spec.IntShiftKt#shlTwice(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntShiftKt#shlTwice(III)I") (achates_tv_active% "active:spec.IntShiftKt#shlTwice(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#shlTwice(III)I:0") (achates_tv_active% "active:spec.IntShiftKt#shlTwice(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#shlTwice(III)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntShiftKt#shlTwice(III)I" (achates_tv_active% "active:spec.IntShiftKt#shlTwice(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntShiftKt#shlTwice(III)I" (achates_tv_active% "active:spec.IntShiftKt#shlTwice(III)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntShiftKt#shlTwice(III)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntShiftKt#shlTwice(III)I"

achates_tv_route_record _root_.Ir.doc "spec.IntShiftKt#shlTwice(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#shlTwice(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#shlTwice(III)I:0") "spec.IntShiftKt#shlTwice(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#shlTwice(III)I:0") (achates_tv_active% "active:spec.IntShiftKt#shlTwice(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#shlTwice(III)I:0") "spec.IntShiftKt#shlTwice(III)I"

achates_tv_words _root_.Ir.doc "spec.IntShiftKt#shlTwice(III)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntShiftKt#shr(II)I"

achates_tv_active_leaf "active:spec.IntShiftKt#shr(II)I:0" ["spec.IntShiftKt#shr(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntShiftKt#shr(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntShiftKt#shr(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntShiftKt#shr(II)I:0") "spec.IntShiftKt#shr(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntShiftKt#shr(II)I") (achates_tv_active% "active:spec.IntShiftKt#shr(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#shr(II)I:0") (achates_tv_active% "active:spec.IntShiftKt#shr(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#shr(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntShiftKt#shr(II)I" (achates_tv_active% "active:spec.IntShiftKt#shr(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntShiftKt#shr(II)I" (achates_tv_active% "active:spec.IntShiftKt#shr(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntShiftKt#shr(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntShiftKt#shr(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IntShiftKt#shr(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#shr(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#shr(II)I:0") "spec.IntShiftKt#shr(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#shr(II)I:0") (achates_tv_active% "active:spec.IntShiftKt#shr(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#shr(II)I:0") "spec.IntShiftKt#shr(II)I"

achates_tv_words _root_.Ir.doc "spec.IntShiftKt#shr(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntShiftKt#ushr(II)I"

achates_tv_active_leaf "active:spec.IntShiftKt#ushr(II)I:0" ["spec.IntShiftKt#ushr(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntShiftKt#ushr(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntShiftKt#ushr(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntShiftKt#ushr(II)I:0") "spec.IntShiftKt#ushr(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntShiftKt#ushr(II)I") (achates_tv_active% "active:spec.IntShiftKt#ushr(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#ushr(II)I:0") (achates_tv_active% "active:spec.IntShiftKt#ushr(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#ushr(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntShiftKt#ushr(II)I" (achates_tv_active% "active:spec.IntShiftKt#ushr(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntShiftKt#ushr(II)I" (achates_tv_active% "active:spec.IntShiftKt#ushr(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntShiftKt#ushr(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntShiftKt#ushr(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IntShiftKt#ushr(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#ushr(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#ushr(II)I:0") "spec.IntShiftKt#ushr(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#ushr(II)I:0") (achates_tv_active% "active:spec.IntShiftKt#ushr(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntShiftKt#ushr(II)I:0") "spec.IntShiftKt#ushr(II)I"

achates_tv_words _root_.Ir.doc "spec.IntShiftKt#ushr(II)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.IntShiftKt#rotl(II)I" _root_.spec.IntShiftKt.rotl

achates_tv_scalar_entry _root_.Ir.doc "spec.IntShiftKt#rotr(II)I" _root_.spec.IntShiftKt.rotr

achates_tv_scalar_entry _root_.Ir.doc "spec.IntShiftKt#shiftOfSum(III)I" _root_.spec.IntShiftKt.shiftOfSum

achates_tv_scalar_entry _root_.Ir.doc "spec.IntShiftKt#shl(II)I" _root_.spec.IntShiftKt.shl

achates_tv_scalar_entry _root_.Ir.doc "spec.IntShiftKt#shlTwice(III)I" _root_.spec.IntShiftKt.shlTwice

achates_tv_scalar_entry _root_.Ir.doc "spec.IntShiftKt#shr(II)I" _root_.spec.IntShiftKt.shr

achates_tv_scalar_entry _root_.Ir.doc "spec.IntShiftKt#ushr(II)I" _root_.spec.IntShiftKt.ushr

-- tv-method: "spec.IntShiftKt#rotl(II)I"
-- tv-kinds: expr.binop,expr.load,expr.unop,op.ineg,op.ior,op.ishl,op.iushr,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntShiftKt.rotl.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntShiftKt#rotl(II)I" _root_.spec.IntShiftKt.rotl [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IntShiftKt#rotr(II)I"
-- tv-kinds: expr.binop,expr.load,expr.unop,op.ineg,op.ior,op.ishl,op.iushr,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntShiftKt.rotr.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntShiftKt#rotr(II)I" _root_.spec.IntShiftKt.rotr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IntShiftKt#shiftOfSum(III)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,op.ishr,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntShiftKt.shiftOfSum.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntShiftKt#shiftOfSum(III)I" _root_.spec.IntShiftKt.shiftOfSum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IntShiftKt#shl(II)I"
-- tv-kinds: expr.binop,expr.load,op.ishl,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntShiftKt.shl.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntShiftKt#shl(II)I" _root_.spec.IntShiftKt.shl [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IntShiftKt#shlTwice(III)I"
-- tv-kinds: expr.binop,expr.load,op.ishl,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntShiftKt.shlTwice.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntShiftKt#shlTwice(III)I" _root_.spec.IntShiftKt.shlTwice [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IntShiftKt#shr(II)I"
-- tv-kinds: expr.binop,expr.load,op.ishr,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntShiftKt.shr.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntShiftKt#shr(II)I" _root_.spec.IntShiftKt.shr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IntShiftKt#ushr(II)I"
-- tv-kinds: expr.binop,expr.load,op.iushr,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntShiftKt.ushr.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntShiftKt#ushr(II)I" _root_.spec.IntShiftKt.ushr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
