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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstInlinedKt#addBig(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstInlinedKt#addK(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstInlinedKt#andYes(Z)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstInlinedKt#big()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstInlinedKt#both()Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstInlinedKt#derived()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstInlinedKt#derivedL()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstInlinedKt#k()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstInlinedKt#neg()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstInlinedKt#no()Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstInlinedKt#orNo(Z)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstInlinedKt#widenK(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstInlinedKt#yes()Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstInlinedKt#addBig(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstInlinedKt#addK(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstInlinedKt#andYes(Z)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstInlinedKt#big()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstInlinedKt#both()Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstInlinedKt#derived()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstInlinedKt#derivedL()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstInlinedKt#k()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstInlinedKt#neg()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstInlinedKt#no()Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstInlinedKt#orNo(Z)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstInlinedKt#widenK(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstInlinedKt#yes()Z"

achates_tv_activation_root _root_.Ir.doc "spec.ConstInlinedKt#addBig(J)J"

achates_tv_active_leaf "active:spec.ConstInlinedKt#addBig(J)J:0" ["spec.ConstInlinedKt#addBig(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstInlinedKt#addBig(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstInlinedKt#addBig(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstInlinedKt#addBig(J)J:0") "spec.ConstInlinedKt#addBig(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstInlinedKt#addBig(J)J") (achates_tv_active% "active:spec.ConstInlinedKt#addBig(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#addBig(J)J:0") (achates_tv_active% "active:spec.ConstInlinedKt#addBig(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#addBig(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstInlinedKt#addBig(J)J" (achates_tv_active% "active:spec.ConstInlinedKt#addBig(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstInlinedKt#addBig(J)J" (achates_tv_active% "active:spec.ConstInlinedKt#addBig(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstInlinedKt#addBig(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstInlinedKt#addBig(J)J"

achates_tv_route_record _root_.Ir.doc "spec.ConstInlinedKt#addBig(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#addBig(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#addBig(J)J:0") "spec.ConstInlinedKt#addBig(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#addBig(J)J:0") (achates_tv_active% "active:spec.ConstInlinedKt#addBig(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#addBig(J)J:0") "spec.ConstInlinedKt#addBig(J)J"

achates_tv_words _root_.Ir.doc "spec.ConstInlinedKt#addBig(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstInlinedKt#addK(I)I"

achates_tv_active_leaf "active:spec.ConstInlinedKt#addK(I)I:0" ["spec.ConstInlinedKt#addK(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstInlinedKt#addK(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstInlinedKt#addK(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstInlinedKt#addK(I)I:0") "spec.ConstInlinedKt#addK(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstInlinedKt#addK(I)I") (achates_tv_active% "active:spec.ConstInlinedKt#addK(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#addK(I)I:0") (achates_tv_active% "active:spec.ConstInlinedKt#addK(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#addK(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstInlinedKt#addK(I)I" (achates_tv_active% "active:spec.ConstInlinedKt#addK(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstInlinedKt#addK(I)I" (achates_tv_active% "active:spec.ConstInlinedKt#addK(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConstInlinedKt#addK(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstInlinedKt#addK(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ConstInlinedKt#addK(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#addK(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#addK(I)I:0") "spec.ConstInlinedKt#addK(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#addK(I)I:0") (achates_tv_active% "active:spec.ConstInlinedKt#addK(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#addK(I)I:0") "spec.ConstInlinedKt#addK(I)I"

achates_tv_words _root_.Ir.doc "spec.ConstInlinedKt#addK(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConstInlinedKt#andYes(Z)Z"

achates_tv_active_leaf "active:spec.ConstInlinedKt#andYes(Z)Z:0" ["spec.ConstInlinedKt#andYes(Z)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstInlinedKt#andYes(Z)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstInlinedKt#andYes(Z)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstInlinedKt#andYes(Z)Z:0") "spec.ConstInlinedKt#andYes(Z)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstInlinedKt#andYes(Z)Z") (achates_tv_active% "active:spec.ConstInlinedKt#andYes(Z)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#andYes(Z)Z:0") (achates_tv_active% "active:spec.ConstInlinedKt#andYes(Z)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#andYes(Z)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstInlinedKt#andYes(Z)Z" (achates_tv_active% "active:spec.ConstInlinedKt#andYes(Z)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstInlinedKt#andYes(Z)Z" (achates_tv_active% "active:spec.ConstInlinedKt#andYes(Z)Z:0")

achates_tv_reads _root_.Ir.doc "spec.ConstInlinedKt#andYes(Z)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstInlinedKt#andYes(Z)Z"

achates_tv_route_record _root_.Ir.doc "spec.ConstInlinedKt#andYes(Z)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#andYes(Z)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#andYes(Z)Z:0") "spec.ConstInlinedKt#andYes(Z)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#andYes(Z)Z:0") (achates_tv_active% "active:spec.ConstInlinedKt#andYes(Z)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#andYes(Z)Z:0") "spec.ConstInlinedKt#andYes(Z)Z"

achates_tv_words _root_.Ir.doc "spec.ConstInlinedKt#andYes(Z)Z"

achates_tv_activation_root _root_.Ir.doc "spec.ConstInlinedKt#big()J"

achates_tv_active_leaf "active:spec.ConstInlinedKt#big()J:0" ["spec.ConstInlinedKt#big()J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstInlinedKt#big()J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstInlinedKt#big()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstInlinedKt#big()J:0") "spec.ConstInlinedKt#big()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstInlinedKt#big()J") (achates_tv_active% "active:spec.ConstInlinedKt#big()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#big()J:0") (achates_tv_active% "active:spec.ConstInlinedKt#big()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#big()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstInlinedKt#big()J" (achates_tv_active% "active:spec.ConstInlinedKt#big()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstInlinedKt#big()J" (achates_tv_active% "active:spec.ConstInlinedKt#big()J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstInlinedKt#big()J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstInlinedKt#big()J"

achates_tv_route_record _root_.Ir.doc "spec.ConstInlinedKt#big()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#big()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#big()J:0") "spec.ConstInlinedKt#big()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#big()J:0") (achates_tv_active% "active:spec.ConstInlinedKt#big()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#big()J:0") "spec.ConstInlinedKt#big()J"

achates_tv_words _root_.Ir.doc "spec.ConstInlinedKt#big()J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstInlinedKt#both()Z"

achates_tv_active_leaf "active:spec.ConstInlinedKt#both()Z:0" ["spec.ConstInlinedKt#both()Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstInlinedKt#both()Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstInlinedKt#both()Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstInlinedKt#both()Z:0") "spec.ConstInlinedKt#both()Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstInlinedKt#both()Z") (achates_tv_active% "active:spec.ConstInlinedKt#both()Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#both()Z:0") (achates_tv_active% "active:spec.ConstInlinedKt#both()Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#both()Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstInlinedKt#both()Z" (achates_tv_active% "active:spec.ConstInlinedKt#both()Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstInlinedKt#both()Z" (achates_tv_active% "active:spec.ConstInlinedKt#both()Z:0")

achates_tv_reads _root_.Ir.doc "spec.ConstInlinedKt#both()Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstInlinedKt#both()Z"

achates_tv_route_record _root_.Ir.doc "spec.ConstInlinedKt#both()Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#both()Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#both()Z:0") "spec.ConstInlinedKt#both()Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#both()Z:0") (achates_tv_active% "active:spec.ConstInlinedKt#both()Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#both()Z:0") "spec.ConstInlinedKt#both()Z"

achates_tv_words _root_.Ir.doc "spec.ConstInlinedKt#both()Z"

achates_tv_activation_root _root_.Ir.doc "spec.ConstInlinedKt#derived()I"

achates_tv_active_leaf "active:spec.ConstInlinedKt#derived()I:0" ["spec.ConstInlinedKt#derived()I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstInlinedKt#derived()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstInlinedKt#derived()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstInlinedKt#derived()I:0") "spec.ConstInlinedKt#derived()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstInlinedKt#derived()I") (achates_tv_active% "active:spec.ConstInlinedKt#derived()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#derived()I:0") (achates_tv_active% "active:spec.ConstInlinedKt#derived()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#derived()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstInlinedKt#derived()I" (achates_tv_active% "active:spec.ConstInlinedKt#derived()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstInlinedKt#derived()I" (achates_tv_active% "active:spec.ConstInlinedKt#derived()I:0")

achates_tv_reads _root_.Ir.doc "spec.ConstInlinedKt#derived()I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstInlinedKt#derived()I"

achates_tv_route_record _root_.Ir.doc "spec.ConstInlinedKt#derived()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#derived()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#derived()I:0") "spec.ConstInlinedKt#derived()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#derived()I:0") (achates_tv_active% "active:spec.ConstInlinedKt#derived()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#derived()I:0") "spec.ConstInlinedKt#derived()I"

achates_tv_words _root_.Ir.doc "spec.ConstInlinedKt#derived()I"

achates_tv_activation_root _root_.Ir.doc "spec.ConstInlinedKt#derivedL()J"

achates_tv_active_leaf "active:spec.ConstInlinedKt#derivedL()J:0" ["spec.ConstInlinedKt#derivedL()J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstInlinedKt#derivedL()J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstInlinedKt#derivedL()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstInlinedKt#derivedL()J:0") "spec.ConstInlinedKt#derivedL()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstInlinedKt#derivedL()J") (achates_tv_active% "active:spec.ConstInlinedKt#derivedL()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#derivedL()J:0") (achates_tv_active% "active:spec.ConstInlinedKt#derivedL()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#derivedL()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstInlinedKt#derivedL()J" (achates_tv_active% "active:spec.ConstInlinedKt#derivedL()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstInlinedKt#derivedL()J" (achates_tv_active% "active:spec.ConstInlinedKt#derivedL()J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstInlinedKt#derivedL()J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstInlinedKt#derivedL()J"

achates_tv_route_record _root_.Ir.doc "spec.ConstInlinedKt#derivedL()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#derivedL()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#derivedL()J:0") "spec.ConstInlinedKt#derivedL()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#derivedL()J:0") (achates_tv_active% "active:spec.ConstInlinedKt#derivedL()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#derivedL()J:0") "spec.ConstInlinedKt#derivedL()J"

achates_tv_words _root_.Ir.doc "spec.ConstInlinedKt#derivedL()J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstInlinedKt#k()I"

achates_tv_active_leaf "active:spec.ConstInlinedKt#k()I:0" ["spec.ConstInlinedKt#k()I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstInlinedKt#k()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstInlinedKt#k()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstInlinedKt#k()I:0") "spec.ConstInlinedKt#k()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstInlinedKt#k()I") (achates_tv_active% "active:spec.ConstInlinedKt#k()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#k()I:0") (achates_tv_active% "active:spec.ConstInlinedKt#k()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#k()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstInlinedKt#k()I" (achates_tv_active% "active:spec.ConstInlinedKt#k()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstInlinedKt#k()I" (achates_tv_active% "active:spec.ConstInlinedKt#k()I:0")

achates_tv_reads _root_.Ir.doc "spec.ConstInlinedKt#k()I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstInlinedKt#k()I"

achates_tv_route_record _root_.Ir.doc "spec.ConstInlinedKt#k()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#k()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#k()I:0") "spec.ConstInlinedKt#k()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#k()I:0") (achates_tv_active% "active:spec.ConstInlinedKt#k()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#k()I:0") "spec.ConstInlinedKt#k()I"

achates_tv_words _root_.Ir.doc "spec.ConstInlinedKt#k()I"

achates_tv_activation_root _root_.Ir.doc "spec.ConstInlinedKt#neg()I"

achates_tv_active_leaf "active:spec.ConstInlinedKt#neg()I:0" ["spec.ConstInlinedKt#neg()I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstInlinedKt#neg()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstInlinedKt#neg()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstInlinedKt#neg()I:0") "spec.ConstInlinedKt#neg()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstInlinedKt#neg()I") (achates_tv_active% "active:spec.ConstInlinedKt#neg()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#neg()I:0") (achates_tv_active% "active:spec.ConstInlinedKt#neg()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#neg()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstInlinedKt#neg()I" (achates_tv_active% "active:spec.ConstInlinedKt#neg()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstInlinedKt#neg()I" (achates_tv_active% "active:spec.ConstInlinedKt#neg()I:0")

achates_tv_reads _root_.Ir.doc "spec.ConstInlinedKt#neg()I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstInlinedKt#neg()I"

achates_tv_route_record _root_.Ir.doc "spec.ConstInlinedKt#neg()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#neg()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#neg()I:0") "spec.ConstInlinedKt#neg()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#neg()I:0") (achates_tv_active% "active:spec.ConstInlinedKt#neg()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#neg()I:0") "spec.ConstInlinedKt#neg()I"

achates_tv_words _root_.Ir.doc "spec.ConstInlinedKt#neg()I"

achates_tv_activation_root _root_.Ir.doc "spec.ConstInlinedKt#no()Z"

achates_tv_active_leaf "active:spec.ConstInlinedKt#no()Z:0" ["spec.ConstInlinedKt#no()Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstInlinedKt#no()Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstInlinedKt#no()Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstInlinedKt#no()Z:0") "spec.ConstInlinedKt#no()Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstInlinedKt#no()Z") (achates_tv_active% "active:spec.ConstInlinedKt#no()Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#no()Z:0") (achates_tv_active% "active:spec.ConstInlinedKt#no()Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#no()Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstInlinedKt#no()Z" (achates_tv_active% "active:spec.ConstInlinedKt#no()Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstInlinedKt#no()Z" (achates_tv_active% "active:spec.ConstInlinedKt#no()Z:0")

achates_tv_reads _root_.Ir.doc "spec.ConstInlinedKt#no()Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstInlinedKt#no()Z"

achates_tv_route_record _root_.Ir.doc "spec.ConstInlinedKt#no()Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#no()Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#no()Z:0") "spec.ConstInlinedKt#no()Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#no()Z:0") (achates_tv_active% "active:spec.ConstInlinedKt#no()Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#no()Z:0") "spec.ConstInlinedKt#no()Z"

achates_tv_words _root_.Ir.doc "spec.ConstInlinedKt#no()Z"

achates_tv_activation_root _root_.Ir.doc "spec.ConstInlinedKt#orNo(Z)Z"

achates_tv_active_leaf "active:spec.ConstInlinedKt#orNo(Z)Z:0" ["spec.ConstInlinedKt#orNo(Z)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstInlinedKt#orNo(Z)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstInlinedKt#orNo(Z)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstInlinedKt#orNo(Z)Z:0") "spec.ConstInlinedKt#orNo(Z)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstInlinedKt#orNo(Z)Z") (achates_tv_active% "active:spec.ConstInlinedKt#orNo(Z)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#orNo(Z)Z:0") (achates_tv_active% "active:spec.ConstInlinedKt#orNo(Z)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#orNo(Z)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstInlinedKt#orNo(Z)Z" (achates_tv_active% "active:spec.ConstInlinedKt#orNo(Z)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstInlinedKt#orNo(Z)Z" (achates_tv_active% "active:spec.ConstInlinedKt#orNo(Z)Z:0")

achates_tv_reads _root_.Ir.doc "spec.ConstInlinedKt#orNo(Z)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstInlinedKt#orNo(Z)Z"

achates_tv_route_record _root_.Ir.doc "spec.ConstInlinedKt#orNo(Z)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#orNo(Z)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#orNo(Z)Z:0") "spec.ConstInlinedKt#orNo(Z)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#orNo(Z)Z:0") (achates_tv_active% "active:spec.ConstInlinedKt#orNo(Z)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#orNo(Z)Z:0") "spec.ConstInlinedKt#orNo(Z)Z"

achates_tv_words _root_.Ir.doc "spec.ConstInlinedKt#orNo(Z)Z"

achates_tv_activation_root _root_.Ir.doc "spec.ConstInlinedKt#widenK(I)J"

achates_tv_active_leaf "active:spec.ConstInlinedKt#widenK(I)J:0" ["spec.ConstInlinedKt#widenK(I)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstInlinedKt#widenK(I)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstInlinedKt#widenK(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstInlinedKt#widenK(I)J:0") "spec.ConstInlinedKt#widenK(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstInlinedKt#widenK(I)J") (achates_tv_active% "active:spec.ConstInlinedKt#widenK(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#widenK(I)J:0") (achates_tv_active% "active:spec.ConstInlinedKt#widenK(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#widenK(I)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstInlinedKt#widenK(I)J" (achates_tv_active% "active:spec.ConstInlinedKt#widenK(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstInlinedKt#widenK(I)J" (achates_tv_active% "active:spec.ConstInlinedKt#widenK(I)J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstInlinedKt#widenK(I)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstInlinedKt#widenK(I)J"

achates_tv_route_record _root_.Ir.doc "spec.ConstInlinedKt#widenK(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#widenK(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#widenK(I)J:0") "spec.ConstInlinedKt#widenK(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#widenK(I)J:0") (achates_tv_active% "active:spec.ConstInlinedKt#widenK(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#widenK(I)J:0") "spec.ConstInlinedKt#widenK(I)J"

achates_tv_words _root_.Ir.doc "spec.ConstInlinedKt#widenK(I)J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstInlinedKt#yes()Z"

achates_tv_active_leaf "active:spec.ConstInlinedKt#yes()Z:0" ["spec.ConstInlinedKt#yes()Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstInlinedKt#yes()Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstInlinedKt#yes()Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstInlinedKt#yes()Z:0") "spec.ConstInlinedKt#yes()Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstInlinedKt#yes()Z") (achates_tv_active% "active:spec.ConstInlinedKt#yes()Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#yes()Z:0") (achates_tv_active% "active:spec.ConstInlinedKt#yes()Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#yes()Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstInlinedKt#yes()Z" (achates_tv_active% "active:spec.ConstInlinedKt#yes()Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstInlinedKt#yes()Z" (achates_tv_active% "active:spec.ConstInlinedKt#yes()Z:0")

achates_tv_reads _root_.Ir.doc "spec.ConstInlinedKt#yes()Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstInlinedKt#yes()Z"

achates_tv_route_record _root_.Ir.doc "spec.ConstInlinedKt#yes()Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#yes()Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#yes()Z:0") "spec.ConstInlinedKt#yes()Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#yes()Z:0") (achates_tv_active% "active:spec.ConstInlinedKt#yes()Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlinedKt#yes()Z:0") "spec.ConstInlinedKt#yes()Z"

achates_tv_words _root_.Ir.doc "spec.ConstInlinedKt#yes()Z"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstInlinedKt#addBig(J)J" _root_.spec.ConstInlinedKt.addBig

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstInlinedKt#addK(I)I" _root_.spec.ConstInlinedKt.addK

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstInlinedKt#andYes(Z)Z" _root_.spec.ConstInlinedKt.andYes

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstInlinedKt#big()J" _root_.spec.ConstInlinedKt.big

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstInlinedKt#both()Z" _root_.spec.ConstInlinedKt.both

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstInlinedKt#derived()I" _root_.spec.ConstInlinedKt.derived

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstInlinedKt#derivedL()J" _root_.spec.ConstInlinedKt.derivedL

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstInlinedKt#k()I" _root_.spec.ConstInlinedKt.k

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstInlinedKt#neg()I" _root_.spec.ConstInlinedKt.neg

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstInlinedKt#no()Z" _root_.spec.ConstInlinedKt.no

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstInlinedKt#orNo(Z)Z" _root_.spec.ConstInlinedKt.orNo

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstInlinedKt#widenK(I)J" _root_.spec.ConstInlinedKt.widenK

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstInlinedKt#yes()Z" _root_.spec.ConstInlinedKt.yes

-- tv-method: "spec.ConstInlinedKt#addBig(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstInlinedKt.addBig.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstInlinedKt#addBig(J)J" _root_.spec.ConstInlinedKt.addBig [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstInlinedKt#addK(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConstInlinedKt.addK.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstInlinedKt#addK(I)I" _root_.spec.ConstInlinedKt.addK [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstInlinedKt#andYes(Z)Z"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.iand,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.ConstInlinedKt.andYes.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstInlinedKt#andYes(Z)Z" _root_.spec.ConstInlinedKt.andYes [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstInlinedKt#big()J"
-- tv-kinds: expr.const,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstInlinedKt.big.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstInlinedKt#big()J" _root_.spec.ConstInlinedKt.big [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstInlinedKt#both()Z"
-- tv-kinds: expr.const,expr.conv,op.toBool,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.ConstInlinedKt.both.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstInlinedKt#both()Z" _root_.spec.ConstInlinedKt.both [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstInlinedKt#derived()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConstInlinedKt.derived.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstInlinedKt#derived()I" _root_.spec.ConstInlinedKt.derived [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstInlinedKt#derivedL()J"
-- tv-kinds: expr.const,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstInlinedKt.derivedL.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstInlinedKt#derivedL()J" _root_.spec.ConstInlinedKt.derivedL [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstInlinedKt#k()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConstInlinedKt.k.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstInlinedKt#k()I" _root_.spec.ConstInlinedKt.k [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstInlinedKt#neg()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConstInlinedKt.neg.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstInlinedKt#neg()I" _root_.spec.ConstInlinedKt.neg [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstInlinedKt#no()Z"
-- tv-kinds: expr.const,expr.conv,op.toBool,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.ConstInlinedKt.no.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstInlinedKt#no()Z" _root_.spec.ConstInlinedKt.no [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstInlinedKt#orNo(Z)Z"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.ior,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.ConstInlinedKt.orNo.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstInlinedKt#orNo(Z)Z" _root_.spec.ConstInlinedKt.orNo [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstInlinedKt#widenK(I)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.ladd,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.ConstInlinedKt.widenK.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstInlinedKt#widenK(I)J" _root_.spec.ConstInlinedKt.widenK [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstInlinedKt#yes()Z"
-- tv-kinds: expr.const,expr.conv,op.toBool,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.ConstInlinedKt.yes.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstInlinedKt#yes()Z" _root_.spec.ConstInlinedKt.yes [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
