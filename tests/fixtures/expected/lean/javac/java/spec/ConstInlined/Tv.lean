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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstInlined#addBig(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstInlined#addK(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstInlined#andYes(Z)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstInlined#big()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstInlined#both()Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstInlined#derived()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstInlined#derivedL()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstInlined#k()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstInlined#neg()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstInlined#no()Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstInlined#orNo(Z)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstInlined#widenK(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstInlined#yes()Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstInlined#addBig(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstInlined#addK(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstInlined#andYes(Z)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstInlined#big()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstInlined#both()Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstInlined#derived()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstInlined#derivedL()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstInlined#k()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstInlined#neg()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstInlined#no()Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstInlined#orNo(Z)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstInlined#widenK(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstInlined#yes()Z"

achates_tv_activation_root _root_.Ir.doc "spec.ConstInlined#addBig(J)J"

achates_tv_active_leaf "active:spec.ConstInlined#addBig(J)J:0" ["spec.ConstInlined#addBig(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstInlined#addBig(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstInlined#addBig(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstInlined#addBig(J)J:0") "spec.ConstInlined#addBig(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstInlined#addBig(J)J") (achates_tv_active% "active:spec.ConstInlined#addBig(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#addBig(J)J:0") (achates_tv_active% "active:spec.ConstInlined#addBig(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#addBig(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstInlined#addBig(J)J" (achates_tv_active% "active:spec.ConstInlined#addBig(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstInlined#addBig(J)J" (achates_tv_active% "active:spec.ConstInlined#addBig(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstInlined#addBig(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstInlined#addBig(J)J"

achates_tv_route_record _root_.Ir.doc "spec.ConstInlined#addBig(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#addBig(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#addBig(J)J:0") "spec.ConstInlined#addBig(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#addBig(J)J:0") (achates_tv_active% "active:spec.ConstInlined#addBig(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#addBig(J)J:0") "spec.ConstInlined#addBig(J)J"

achates_tv_words _root_.Ir.doc "spec.ConstInlined#addBig(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstInlined#addK(I)I"

achates_tv_active_leaf "active:spec.ConstInlined#addK(I)I:0" ["spec.ConstInlined#addK(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstInlined#addK(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstInlined#addK(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstInlined#addK(I)I:0") "spec.ConstInlined#addK(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstInlined#addK(I)I") (achates_tv_active% "active:spec.ConstInlined#addK(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#addK(I)I:0") (achates_tv_active% "active:spec.ConstInlined#addK(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#addK(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstInlined#addK(I)I" (achates_tv_active% "active:spec.ConstInlined#addK(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstInlined#addK(I)I" (achates_tv_active% "active:spec.ConstInlined#addK(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConstInlined#addK(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstInlined#addK(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ConstInlined#addK(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#addK(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#addK(I)I:0") "spec.ConstInlined#addK(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#addK(I)I:0") (achates_tv_active% "active:spec.ConstInlined#addK(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#addK(I)I:0") "spec.ConstInlined#addK(I)I"

achates_tv_words _root_.Ir.doc "spec.ConstInlined#addK(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConstInlined#andYes(Z)Z"

achates_tv_active_leaf "active:spec.ConstInlined#andYes(Z)Z:0" ["spec.ConstInlined#andYes(Z)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstInlined#andYes(Z)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstInlined#andYes(Z)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstInlined#andYes(Z)Z:0") "spec.ConstInlined#andYes(Z)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstInlined#andYes(Z)Z") (achates_tv_active% "active:spec.ConstInlined#andYes(Z)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#andYes(Z)Z:0") (achates_tv_active% "active:spec.ConstInlined#andYes(Z)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#andYes(Z)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstInlined#andYes(Z)Z" (achates_tv_active% "active:spec.ConstInlined#andYes(Z)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstInlined#andYes(Z)Z" (achates_tv_active% "active:spec.ConstInlined#andYes(Z)Z:0")

achates_tv_reads _root_.Ir.doc "spec.ConstInlined#andYes(Z)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstInlined#andYes(Z)Z"

achates_tv_route_record _root_.Ir.doc "spec.ConstInlined#andYes(Z)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#andYes(Z)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#andYes(Z)Z:0") "spec.ConstInlined#andYes(Z)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#andYes(Z)Z:0") (achates_tv_active% "active:spec.ConstInlined#andYes(Z)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#andYes(Z)Z:0") "spec.ConstInlined#andYes(Z)Z"

achates_tv_words _root_.Ir.doc "spec.ConstInlined#andYes(Z)Z"

achates_tv_activation_root _root_.Ir.doc "spec.ConstInlined#big()J"

achates_tv_active_leaf "active:spec.ConstInlined#big()J:0" ["spec.ConstInlined#big()J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstInlined#big()J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstInlined#big()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstInlined#big()J:0") "spec.ConstInlined#big()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstInlined#big()J") (achates_tv_active% "active:spec.ConstInlined#big()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#big()J:0") (achates_tv_active% "active:spec.ConstInlined#big()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#big()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstInlined#big()J" (achates_tv_active% "active:spec.ConstInlined#big()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstInlined#big()J" (achates_tv_active% "active:spec.ConstInlined#big()J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstInlined#big()J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstInlined#big()J"

achates_tv_route_record _root_.Ir.doc "spec.ConstInlined#big()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#big()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#big()J:0") "spec.ConstInlined#big()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#big()J:0") (achates_tv_active% "active:spec.ConstInlined#big()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#big()J:0") "spec.ConstInlined#big()J"

achates_tv_words _root_.Ir.doc "spec.ConstInlined#big()J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstInlined#both()Z"

achates_tv_active_leaf "active:spec.ConstInlined#both()Z:0" ["spec.ConstInlined#both()Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstInlined#both()Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstInlined#both()Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstInlined#both()Z:0") "spec.ConstInlined#both()Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstInlined#both()Z") (achates_tv_active% "active:spec.ConstInlined#both()Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#both()Z:0") (achates_tv_active% "active:spec.ConstInlined#both()Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#both()Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstInlined#both()Z" (achates_tv_active% "active:spec.ConstInlined#both()Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstInlined#both()Z" (achates_tv_active% "active:spec.ConstInlined#both()Z:0")

achates_tv_reads _root_.Ir.doc "spec.ConstInlined#both()Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstInlined#both()Z"

achates_tv_route_record _root_.Ir.doc "spec.ConstInlined#both()Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#both()Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#both()Z:0") "spec.ConstInlined#both()Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#both()Z:0") (achates_tv_active% "active:spec.ConstInlined#both()Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#both()Z:0") "spec.ConstInlined#both()Z"

achates_tv_words _root_.Ir.doc "spec.ConstInlined#both()Z"

achates_tv_activation_root _root_.Ir.doc "spec.ConstInlined#derived()I"

achates_tv_active_leaf "active:spec.ConstInlined#derived()I:0" ["spec.ConstInlined#derived()I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstInlined#derived()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstInlined#derived()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstInlined#derived()I:0") "spec.ConstInlined#derived()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstInlined#derived()I") (achates_tv_active% "active:spec.ConstInlined#derived()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#derived()I:0") (achates_tv_active% "active:spec.ConstInlined#derived()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#derived()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstInlined#derived()I" (achates_tv_active% "active:spec.ConstInlined#derived()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstInlined#derived()I" (achates_tv_active% "active:spec.ConstInlined#derived()I:0")

achates_tv_reads _root_.Ir.doc "spec.ConstInlined#derived()I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstInlined#derived()I"

achates_tv_route_record _root_.Ir.doc "spec.ConstInlined#derived()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#derived()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#derived()I:0") "spec.ConstInlined#derived()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#derived()I:0") (achates_tv_active% "active:spec.ConstInlined#derived()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#derived()I:0") "spec.ConstInlined#derived()I"

achates_tv_words _root_.Ir.doc "spec.ConstInlined#derived()I"

achates_tv_activation_root _root_.Ir.doc "spec.ConstInlined#derivedL()J"

achates_tv_active_leaf "active:spec.ConstInlined#derivedL()J:0" ["spec.ConstInlined#derivedL()J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstInlined#derivedL()J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstInlined#derivedL()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstInlined#derivedL()J:0") "spec.ConstInlined#derivedL()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstInlined#derivedL()J") (achates_tv_active% "active:spec.ConstInlined#derivedL()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#derivedL()J:0") (achates_tv_active% "active:spec.ConstInlined#derivedL()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#derivedL()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstInlined#derivedL()J" (achates_tv_active% "active:spec.ConstInlined#derivedL()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstInlined#derivedL()J" (achates_tv_active% "active:spec.ConstInlined#derivedL()J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstInlined#derivedL()J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstInlined#derivedL()J"

achates_tv_route_record _root_.Ir.doc "spec.ConstInlined#derivedL()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#derivedL()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#derivedL()J:0") "spec.ConstInlined#derivedL()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#derivedL()J:0") (achates_tv_active% "active:spec.ConstInlined#derivedL()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#derivedL()J:0") "spec.ConstInlined#derivedL()J"

achates_tv_words _root_.Ir.doc "spec.ConstInlined#derivedL()J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstInlined#k()I"

achates_tv_active_leaf "active:spec.ConstInlined#k()I:0" ["spec.ConstInlined#k()I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstInlined#k()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstInlined#k()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstInlined#k()I:0") "spec.ConstInlined#k()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstInlined#k()I") (achates_tv_active% "active:spec.ConstInlined#k()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#k()I:0") (achates_tv_active% "active:spec.ConstInlined#k()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#k()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstInlined#k()I" (achates_tv_active% "active:spec.ConstInlined#k()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstInlined#k()I" (achates_tv_active% "active:spec.ConstInlined#k()I:0")

achates_tv_reads _root_.Ir.doc "spec.ConstInlined#k()I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstInlined#k()I"

achates_tv_route_record _root_.Ir.doc "spec.ConstInlined#k()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#k()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#k()I:0") "spec.ConstInlined#k()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#k()I:0") (achates_tv_active% "active:spec.ConstInlined#k()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#k()I:0") "spec.ConstInlined#k()I"

achates_tv_words _root_.Ir.doc "spec.ConstInlined#k()I"

achates_tv_activation_root _root_.Ir.doc "spec.ConstInlined#neg()I"

achates_tv_active_leaf "active:spec.ConstInlined#neg()I:0" ["spec.ConstInlined#neg()I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstInlined#neg()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstInlined#neg()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstInlined#neg()I:0") "spec.ConstInlined#neg()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstInlined#neg()I") (achates_tv_active% "active:spec.ConstInlined#neg()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#neg()I:0") (achates_tv_active% "active:spec.ConstInlined#neg()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#neg()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstInlined#neg()I" (achates_tv_active% "active:spec.ConstInlined#neg()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstInlined#neg()I" (achates_tv_active% "active:spec.ConstInlined#neg()I:0")

achates_tv_reads _root_.Ir.doc "spec.ConstInlined#neg()I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstInlined#neg()I"

achates_tv_route_record _root_.Ir.doc "spec.ConstInlined#neg()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#neg()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#neg()I:0") "spec.ConstInlined#neg()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#neg()I:0") (achates_tv_active% "active:spec.ConstInlined#neg()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#neg()I:0") "spec.ConstInlined#neg()I"

achates_tv_words _root_.Ir.doc "spec.ConstInlined#neg()I"

achates_tv_activation_root _root_.Ir.doc "spec.ConstInlined#no()Z"

achates_tv_active_leaf "active:spec.ConstInlined#no()Z:0" ["spec.ConstInlined#no()Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstInlined#no()Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstInlined#no()Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstInlined#no()Z:0") "spec.ConstInlined#no()Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstInlined#no()Z") (achates_tv_active% "active:spec.ConstInlined#no()Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#no()Z:0") (achates_tv_active% "active:spec.ConstInlined#no()Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#no()Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstInlined#no()Z" (achates_tv_active% "active:spec.ConstInlined#no()Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstInlined#no()Z" (achates_tv_active% "active:spec.ConstInlined#no()Z:0")

achates_tv_reads _root_.Ir.doc "spec.ConstInlined#no()Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstInlined#no()Z"

achates_tv_route_record _root_.Ir.doc "spec.ConstInlined#no()Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#no()Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#no()Z:0") "spec.ConstInlined#no()Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#no()Z:0") (achates_tv_active% "active:spec.ConstInlined#no()Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#no()Z:0") "spec.ConstInlined#no()Z"

achates_tv_words _root_.Ir.doc "spec.ConstInlined#no()Z"

achates_tv_activation_root _root_.Ir.doc "spec.ConstInlined#orNo(Z)Z"

achates_tv_active_leaf "active:spec.ConstInlined#orNo(Z)Z:0" ["spec.ConstInlined#orNo(Z)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstInlined#orNo(Z)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstInlined#orNo(Z)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstInlined#orNo(Z)Z:0") "spec.ConstInlined#orNo(Z)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstInlined#orNo(Z)Z") (achates_tv_active% "active:spec.ConstInlined#orNo(Z)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#orNo(Z)Z:0") (achates_tv_active% "active:spec.ConstInlined#orNo(Z)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#orNo(Z)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstInlined#orNo(Z)Z" (achates_tv_active% "active:spec.ConstInlined#orNo(Z)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstInlined#orNo(Z)Z" (achates_tv_active% "active:spec.ConstInlined#orNo(Z)Z:0")

achates_tv_reads _root_.Ir.doc "spec.ConstInlined#orNo(Z)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstInlined#orNo(Z)Z"

achates_tv_route_record _root_.Ir.doc "spec.ConstInlined#orNo(Z)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#orNo(Z)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#orNo(Z)Z:0") "spec.ConstInlined#orNo(Z)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#orNo(Z)Z:0") (achates_tv_active% "active:spec.ConstInlined#orNo(Z)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#orNo(Z)Z:0") "spec.ConstInlined#orNo(Z)Z"

achates_tv_words _root_.Ir.doc "spec.ConstInlined#orNo(Z)Z"

achates_tv_activation_root _root_.Ir.doc "spec.ConstInlined#widenK(I)J"

achates_tv_active_leaf "active:spec.ConstInlined#widenK(I)J:0" ["spec.ConstInlined#widenK(I)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstInlined#widenK(I)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstInlined#widenK(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstInlined#widenK(I)J:0") "spec.ConstInlined#widenK(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstInlined#widenK(I)J") (achates_tv_active% "active:spec.ConstInlined#widenK(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#widenK(I)J:0") (achates_tv_active% "active:spec.ConstInlined#widenK(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#widenK(I)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstInlined#widenK(I)J" (achates_tv_active% "active:spec.ConstInlined#widenK(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstInlined#widenK(I)J" (achates_tv_active% "active:spec.ConstInlined#widenK(I)J:0")

achates_tv_reads _root_.Ir.doc "spec.ConstInlined#widenK(I)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstInlined#widenK(I)J"

achates_tv_route_record _root_.Ir.doc "spec.ConstInlined#widenK(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#widenK(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#widenK(I)J:0") "spec.ConstInlined#widenK(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#widenK(I)J:0") (achates_tv_active% "active:spec.ConstInlined#widenK(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#widenK(I)J:0") "spec.ConstInlined#widenK(I)J"

achates_tv_words _root_.Ir.doc "spec.ConstInlined#widenK(I)J"

achates_tv_activation_root _root_.Ir.doc "spec.ConstInlined#yes()Z"

achates_tv_active_leaf "active:spec.ConstInlined#yes()Z:0" ["spec.ConstInlined#yes()Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstInlined#yes()Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstInlined#yes()Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstInlined#yes()Z:0") "spec.ConstInlined#yes()Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstInlined#yes()Z") (achates_tv_active% "active:spec.ConstInlined#yes()Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#yes()Z:0") (achates_tv_active% "active:spec.ConstInlined#yes()Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#yes()Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstInlined#yes()Z" (achates_tv_active% "active:spec.ConstInlined#yes()Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstInlined#yes()Z" (achates_tv_active% "active:spec.ConstInlined#yes()Z:0")

achates_tv_reads _root_.Ir.doc "spec.ConstInlined#yes()Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstInlined#yes()Z"

achates_tv_route_record _root_.Ir.doc "spec.ConstInlined#yes()Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#yes()Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#yes()Z:0") "spec.ConstInlined#yes()Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#yes()Z:0") (achates_tv_active% "active:spec.ConstInlined#yes()Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstInlined#yes()Z:0") "spec.ConstInlined#yes()Z"

achates_tv_words _root_.Ir.doc "spec.ConstInlined#yes()Z"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstInlined#addBig(J)J" _root_.spec.ConstInlined.addBig

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstInlined#addK(I)I" _root_.spec.ConstInlined.addK

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstInlined#andYes(Z)Z" _root_.spec.ConstInlined.andYes

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstInlined#big()J" _root_.spec.ConstInlined.big

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstInlined#both()Z" _root_.spec.ConstInlined.both

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstInlined#derived()I" _root_.spec.ConstInlined.derived

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstInlined#derivedL()J" _root_.spec.ConstInlined.derivedL

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstInlined#k()I" _root_.spec.ConstInlined.k

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstInlined#neg()I" _root_.spec.ConstInlined.neg

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstInlined#no()Z" _root_.spec.ConstInlined.no

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstInlined#orNo(Z)Z" _root_.spec.ConstInlined.orNo

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstInlined#widenK(I)J" _root_.spec.ConstInlined.widenK

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstInlined#yes()Z" _root_.spec.ConstInlined.yes

-- tv-method: "spec.ConstInlined#addBig(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstInlined.addBig.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstInlined#addBig(J)J" _root_.spec.ConstInlined.addBig [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstInlined#addK(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConstInlined.addK.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstInlined#addK(I)I" _root_.spec.ConstInlined.addK [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstInlined#andYes(Z)Z"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.iand,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.ConstInlined.andYes.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstInlined#andYes(Z)Z" _root_.spec.ConstInlined.andYes [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstInlined#big()J"
-- tv-kinds: expr.const,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstInlined.big.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstInlined#big()J" _root_.spec.ConstInlined.big [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstInlined#both()Z"
-- tv-kinds: expr.const,expr.conv,op.toBool,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.ConstInlined.both.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstInlined#both()Z" _root_.spec.ConstInlined.both [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstInlined#derived()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConstInlined.derived.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstInlined#derived()I" _root_.spec.ConstInlined.derived [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstInlined#derivedL()J"
-- tv-kinds: expr.const,stmt.return,type.J
-- tv-covered: yes
theorem spec.ConstInlined.derivedL.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstInlined#derivedL()J" _root_.spec.ConstInlined.derivedL [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstInlined#k()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConstInlined.k.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstInlined#k()I" _root_.spec.ConstInlined.k [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstInlined#neg()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConstInlined.neg.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstInlined#neg()I" _root_.spec.ConstInlined.neg [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstInlined#no()Z"
-- tv-kinds: expr.const,expr.conv,op.toBool,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.ConstInlined.no.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstInlined#no()Z" _root_.spec.ConstInlined.no [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstInlined#orNo(Z)Z"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.ior,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.ConstInlined.orNo.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstInlined#orNo(Z)Z" _root_.spec.ConstInlined.orNo [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstInlined#widenK(I)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.ladd,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.ConstInlined.widenK.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstInlined#widenK(I)J" _root_.spec.ConstInlined.widenK [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstInlined#yes()Z"
-- tv-kinds: expr.const,expr.conv,op.toBool,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.ConstInlined.yes.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstInlined#yes()Z" _root_.spec.ConstInlined.yes [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
