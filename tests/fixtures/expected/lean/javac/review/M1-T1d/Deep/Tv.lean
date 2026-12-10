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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 14

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 14 2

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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.Deep#boolDeep(Z)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.Deep#boolDeep63(Z)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.Deep#convDeep(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.Deep#dupAdd(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.Deep#longNeg64(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.Deep#neg126(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.Deep#neg127(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.Deep#neg63(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.Deep#neg64(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.Deep#negAddPost(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.Deep#postDeep(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.Deep#shiftDeep(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.Deep#storeDeep(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.Deep#sum64(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.Deep#sum65(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.Deep#boolDeep(Z)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.Deep#boolDeep63(Z)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.Deep#convDeep(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.Deep#dupAdd(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.Deep#longNeg64(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.Deep#neg126(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.Deep#neg127(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.Deep#neg63(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.Deep#neg64(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.Deep#negAddPost(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.Deep#postDeep(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.Deep#shiftDeep(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.Deep#storeDeep(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.Deep#sum64(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.Deep#sum65(I)I"

achates_tv_activation_root _root_.Ir.doc "p.Deep#boolDeep(Z)Z"

achates_tv_active_leaf "active:p.Deep#boolDeep(Z)Z:0" ["p.Deep#boolDeep(Z)Z"]

achates_tv_order_key (achates_tv_active% "active:p.Deep#boolDeep(Z)Z:0") 0

achates_tv_order (achates_tv_active% "active:p.Deep#boolDeep(Z)Z:0")

achates_tv_reached_member (achates_tv_active% "active:p.Deep#boolDeep(Z)Z:0") "p.Deep#boolDeep(Z)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.Deep#boolDeep(Z)Z") (achates_tv_active% "active:p.Deep#boolDeep(Z)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#boolDeep(Z)Z:0") (achates_tv_active% "active:p.Deep#boolDeep(Z)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#boolDeep(Z)Z:0")

achates_tv_activation_included _root_.Ir.doc "p.Deep#boolDeep(Z)Z" (achates_tv_active% "active:p.Deep#boolDeep(Z)Z:0")

achates_tv_activation_complete _root_.Ir.doc "p.Deep#boolDeep(Z)Z" (achates_tv_active% "active:p.Deep#boolDeep(Z)Z:0")

achates_tv_reads _root_.Ir.doc "p.Deep#boolDeep(Z)Z"

achates_tv_empty_reads _root_.Ir.doc "p.Deep#boolDeep(Z)Z"

achates_tv_route_record _root_.Ir.doc "p.Deep#boolDeep(Z)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#boolDeep(Z)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#boolDeep(Z)Z:0") "p.Deep#boolDeep(Z)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#boolDeep(Z)Z:0") (achates_tv_active% "active:p.Deep#boolDeep(Z)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#boolDeep(Z)Z:0") "p.Deep#boolDeep(Z)Z"

achates_tv_words _root_.Ir.doc "p.Deep#boolDeep(Z)Z"

achates_tv_activation_root _root_.Ir.doc "p.Deep#boolDeep63(Z)Z"

achates_tv_active_leaf "active:p.Deep#boolDeep63(Z)Z:0" ["p.Deep#boolDeep63(Z)Z"]

achates_tv_order_key (achates_tv_active% "active:p.Deep#boolDeep63(Z)Z:0") 0

achates_tv_order (achates_tv_active% "active:p.Deep#boolDeep63(Z)Z:0")

achates_tv_reached_member (achates_tv_active% "active:p.Deep#boolDeep63(Z)Z:0") "p.Deep#boolDeep63(Z)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.Deep#boolDeep63(Z)Z") (achates_tv_active% "active:p.Deep#boolDeep63(Z)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#boolDeep63(Z)Z:0") (achates_tv_active% "active:p.Deep#boolDeep63(Z)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#boolDeep63(Z)Z:0")

achates_tv_activation_included _root_.Ir.doc "p.Deep#boolDeep63(Z)Z" (achates_tv_active% "active:p.Deep#boolDeep63(Z)Z:0")

achates_tv_activation_complete _root_.Ir.doc "p.Deep#boolDeep63(Z)Z" (achates_tv_active% "active:p.Deep#boolDeep63(Z)Z:0")

achates_tv_reads _root_.Ir.doc "p.Deep#boolDeep63(Z)Z"

achates_tv_empty_reads _root_.Ir.doc "p.Deep#boolDeep63(Z)Z"

achates_tv_route_record _root_.Ir.doc "p.Deep#boolDeep63(Z)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#boolDeep63(Z)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#boolDeep63(Z)Z:0") "p.Deep#boolDeep63(Z)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#boolDeep63(Z)Z:0") (achates_tv_active% "active:p.Deep#boolDeep63(Z)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#boolDeep63(Z)Z:0") "p.Deep#boolDeep63(Z)Z"

achates_tv_words _root_.Ir.doc "p.Deep#boolDeep63(Z)Z"

achates_tv_activation_root _root_.Ir.doc "p.Deep#convDeep(I)J"

achates_tv_active_leaf "active:p.Deep#convDeep(I)J:0" ["p.Deep#convDeep(I)J"]

achates_tv_order_key (achates_tv_active% "active:p.Deep#convDeep(I)J:0") 0

achates_tv_order (achates_tv_active% "active:p.Deep#convDeep(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:p.Deep#convDeep(I)J:0") "p.Deep#convDeep(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.Deep#convDeep(I)J") (achates_tv_active% "active:p.Deep#convDeep(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#convDeep(I)J:0") (achates_tv_active% "active:p.Deep#convDeep(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#convDeep(I)J:0")

achates_tv_activation_included _root_.Ir.doc "p.Deep#convDeep(I)J" (achates_tv_active% "active:p.Deep#convDeep(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "p.Deep#convDeep(I)J" (achates_tv_active% "active:p.Deep#convDeep(I)J:0")

achates_tv_reads _root_.Ir.doc "p.Deep#convDeep(I)J"

achates_tv_empty_reads _root_.Ir.doc "p.Deep#convDeep(I)J"

achates_tv_route_record _root_.Ir.doc "p.Deep#convDeep(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#convDeep(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#convDeep(I)J:0") "p.Deep#convDeep(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#convDeep(I)J:0") (achates_tv_active% "active:p.Deep#convDeep(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#convDeep(I)J:0") "p.Deep#convDeep(I)J"

achates_tv_words _root_.Ir.doc "p.Deep#convDeep(I)J"

achates_tv_activation_root _root_.Ir.doc "p.Deep#dupAdd(I)I"

achates_tv_active_leaf "active:p.Deep#dupAdd(I)I:0" ["p.Deep#dupAdd(I)I"]

achates_tv_order_key (achates_tv_active% "active:p.Deep#dupAdd(I)I:0") 0

achates_tv_order (achates_tv_active% "active:p.Deep#dupAdd(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.Deep#dupAdd(I)I:0") "p.Deep#dupAdd(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.Deep#dupAdd(I)I") (achates_tv_active% "active:p.Deep#dupAdd(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#dupAdd(I)I:0") (achates_tv_active% "active:p.Deep#dupAdd(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#dupAdd(I)I:0")

achates_tv_activation_included _root_.Ir.doc "p.Deep#dupAdd(I)I" (achates_tv_active% "active:p.Deep#dupAdd(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.Deep#dupAdd(I)I" (achates_tv_active% "active:p.Deep#dupAdd(I)I:0")

achates_tv_reads _root_.Ir.doc "p.Deep#dupAdd(I)I"

achates_tv_empty_reads _root_.Ir.doc "p.Deep#dupAdd(I)I"

achates_tv_route_record _root_.Ir.doc "p.Deep#dupAdd(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#dupAdd(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#dupAdd(I)I:0") "p.Deep#dupAdd(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#dupAdd(I)I:0") (achates_tv_active% "active:p.Deep#dupAdd(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#dupAdd(I)I:0") "p.Deep#dupAdd(I)I"

achates_tv_words _root_.Ir.doc "p.Deep#dupAdd(I)I"

achates_tv_activation_root _root_.Ir.doc "p.Deep#longNeg64(J)J"

achates_tv_active_leaf "active:p.Deep#longNeg64(J)J:0" ["p.Deep#longNeg64(J)J"]

achates_tv_order_key (achates_tv_active% "active:p.Deep#longNeg64(J)J:0") 0

achates_tv_order (achates_tv_active% "active:p.Deep#longNeg64(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:p.Deep#longNeg64(J)J:0") "p.Deep#longNeg64(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.Deep#longNeg64(J)J") (achates_tv_active% "active:p.Deep#longNeg64(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#longNeg64(J)J:0") (achates_tv_active% "active:p.Deep#longNeg64(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#longNeg64(J)J:0")

achates_tv_activation_included _root_.Ir.doc "p.Deep#longNeg64(J)J" (achates_tv_active% "active:p.Deep#longNeg64(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "p.Deep#longNeg64(J)J" (achates_tv_active% "active:p.Deep#longNeg64(J)J:0")

achates_tv_reads _root_.Ir.doc "p.Deep#longNeg64(J)J"

achates_tv_empty_reads _root_.Ir.doc "p.Deep#longNeg64(J)J"

achates_tv_route_record _root_.Ir.doc "p.Deep#longNeg64(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#longNeg64(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#longNeg64(J)J:0") "p.Deep#longNeg64(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#longNeg64(J)J:0") (achates_tv_active% "active:p.Deep#longNeg64(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#longNeg64(J)J:0") "p.Deep#longNeg64(J)J"

achates_tv_words _root_.Ir.doc "p.Deep#longNeg64(J)J"

achates_tv_activation_root _root_.Ir.doc "p.Deep#neg126(I)I"

achates_tv_active_leaf "active:p.Deep#neg126(I)I:0" ["p.Deep#neg126(I)I"]

achates_tv_order_key (achates_tv_active% "active:p.Deep#neg126(I)I:0") 0

achates_tv_order (achates_tv_active% "active:p.Deep#neg126(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.Deep#neg126(I)I:0") "p.Deep#neg126(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.Deep#neg126(I)I") (achates_tv_active% "active:p.Deep#neg126(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#neg126(I)I:0") (achates_tv_active% "active:p.Deep#neg126(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#neg126(I)I:0")

achates_tv_activation_included _root_.Ir.doc "p.Deep#neg126(I)I" (achates_tv_active% "active:p.Deep#neg126(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.Deep#neg126(I)I" (achates_tv_active% "active:p.Deep#neg126(I)I:0")

achates_tv_reads _root_.Ir.doc "p.Deep#neg126(I)I"

achates_tv_empty_reads _root_.Ir.doc "p.Deep#neg126(I)I"

achates_tv_route_record _root_.Ir.doc "p.Deep#neg126(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#neg126(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#neg126(I)I:0") "p.Deep#neg126(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#neg126(I)I:0") (achates_tv_active% "active:p.Deep#neg126(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#neg126(I)I:0") "p.Deep#neg126(I)I"

achates_tv_words _root_.Ir.doc "p.Deep#neg126(I)I"

achates_tv_activation_root _root_.Ir.doc "p.Deep#neg127(I)I"

achates_tv_active_leaf "active:p.Deep#neg127(I)I:0" ["p.Deep#neg127(I)I"]

achates_tv_order_key (achates_tv_active% "active:p.Deep#neg127(I)I:0") 0

achates_tv_order (achates_tv_active% "active:p.Deep#neg127(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.Deep#neg127(I)I:0") "p.Deep#neg127(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.Deep#neg127(I)I") (achates_tv_active% "active:p.Deep#neg127(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#neg127(I)I:0") (achates_tv_active% "active:p.Deep#neg127(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#neg127(I)I:0")

achates_tv_activation_included _root_.Ir.doc "p.Deep#neg127(I)I" (achates_tv_active% "active:p.Deep#neg127(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.Deep#neg127(I)I" (achates_tv_active% "active:p.Deep#neg127(I)I:0")

achates_tv_reads _root_.Ir.doc "p.Deep#neg127(I)I"

achates_tv_empty_reads _root_.Ir.doc "p.Deep#neg127(I)I"

achates_tv_route_record _root_.Ir.doc "p.Deep#neg127(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#neg127(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#neg127(I)I:0") "p.Deep#neg127(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#neg127(I)I:0") (achates_tv_active% "active:p.Deep#neg127(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#neg127(I)I:0") "p.Deep#neg127(I)I"

achates_tv_words _root_.Ir.doc "p.Deep#neg127(I)I"

achates_tv_activation_root _root_.Ir.doc "p.Deep#neg63(I)I"

achates_tv_active_leaf "active:p.Deep#neg63(I)I:0" ["p.Deep#neg63(I)I"]

achates_tv_order_key (achates_tv_active% "active:p.Deep#neg63(I)I:0") 0

achates_tv_order (achates_tv_active% "active:p.Deep#neg63(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.Deep#neg63(I)I:0") "p.Deep#neg63(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.Deep#neg63(I)I") (achates_tv_active% "active:p.Deep#neg63(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#neg63(I)I:0") (achates_tv_active% "active:p.Deep#neg63(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#neg63(I)I:0")

achates_tv_activation_included _root_.Ir.doc "p.Deep#neg63(I)I" (achates_tv_active% "active:p.Deep#neg63(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.Deep#neg63(I)I" (achates_tv_active% "active:p.Deep#neg63(I)I:0")

achates_tv_reads _root_.Ir.doc "p.Deep#neg63(I)I"

achates_tv_empty_reads _root_.Ir.doc "p.Deep#neg63(I)I"

achates_tv_route_record _root_.Ir.doc "p.Deep#neg63(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#neg63(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#neg63(I)I:0") "p.Deep#neg63(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#neg63(I)I:0") (achates_tv_active% "active:p.Deep#neg63(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#neg63(I)I:0") "p.Deep#neg63(I)I"

achates_tv_words _root_.Ir.doc "p.Deep#neg63(I)I"

achates_tv_activation_root _root_.Ir.doc "p.Deep#neg64(I)I"

achates_tv_active_leaf "active:p.Deep#neg64(I)I:0" ["p.Deep#neg64(I)I"]

achates_tv_order_key (achates_tv_active% "active:p.Deep#neg64(I)I:0") 0

achates_tv_order (achates_tv_active% "active:p.Deep#neg64(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.Deep#neg64(I)I:0") "p.Deep#neg64(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.Deep#neg64(I)I") (achates_tv_active% "active:p.Deep#neg64(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#neg64(I)I:0") (achates_tv_active% "active:p.Deep#neg64(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#neg64(I)I:0")

achates_tv_activation_included _root_.Ir.doc "p.Deep#neg64(I)I" (achates_tv_active% "active:p.Deep#neg64(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.Deep#neg64(I)I" (achates_tv_active% "active:p.Deep#neg64(I)I:0")

achates_tv_reads _root_.Ir.doc "p.Deep#neg64(I)I"

achates_tv_empty_reads _root_.Ir.doc "p.Deep#neg64(I)I"

achates_tv_route_record _root_.Ir.doc "p.Deep#neg64(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#neg64(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#neg64(I)I:0") "p.Deep#neg64(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#neg64(I)I:0") (achates_tv_active% "active:p.Deep#neg64(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#neg64(I)I:0") "p.Deep#neg64(I)I"

achates_tv_words _root_.Ir.doc "p.Deep#neg64(I)I"

achates_tv_activation_root _root_.Ir.doc "p.Deep#negAddPost(I)I"

achates_tv_active_leaf "active:p.Deep#negAddPost(I)I:0" ["p.Deep#negAddPost(I)I"]

achates_tv_order_key (achates_tv_active% "active:p.Deep#negAddPost(I)I:0") 0

achates_tv_order (achates_tv_active% "active:p.Deep#negAddPost(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.Deep#negAddPost(I)I:0") "p.Deep#negAddPost(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.Deep#negAddPost(I)I") (achates_tv_active% "active:p.Deep#negAddPost(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#negAddPost(I)I:0") (achates_tv_active% "active:p.Deep#negAddPost(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#negAddPost(I)I:0")

achates_tv_activation_included _root_.Ir.doc "p.Deep#negAddPost(I)I" (achates_tv_active% "active:p.Deep#negAddPost(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.Deep#negAddPost(I)I" (achates_tv_active% "active:p.Deep#negAddPost(I)I:0")

achates_tv_reads _root_.Ir.doc "p.Deep#negAddPost(I)I"

achates_tv_empty_reads _root_.Ir.doc "p.Deep#negAddPost(I)I"

achates_tv_route_record _root_.Ir.doc "p.Deep#negAddPost(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#negAddPost(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#negAddPost(I)I:0") "p.Deep#negAddPost(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#negAddPost(I)I:0") (achates_tv_active% "active:p.Deep#negAddPost(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#negAddPost(I)I:0") "p.Deep#negAddPost(I)I"

achates_tv_words _root_.Ir.doc "p.Deep#negAddPost(I)I"

achates_tv_activation_root _root_.Ir.doc "p.Deep#postDeep(I)I"

achates_tv_active_leaf "active:p.Deep#postDeep(I)I:0" ["p.Deep#postDeep(I)I"]

achates_tv_order_key (achates_tv_active% "active:p.Deep#postDeep(I)I:0") 0

achates_tv_order (achates_tv_active% "active:p.Deep#postDeep(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.Deep#postDeep(I)I:0") "p.Deep#postDeep(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.Deep#postDeep(I)I") (achates_tv_active% "active:p.Deep#postDeep(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#postDeep(I)I:0") (achates_tv_active% "active:p.Deep#postDeep(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#postDeep(I)I:0")

achates_tv_activation_included _root_.Ir.doc "p.Deep#postDeep(I)I" (achates_tv_active% "active:p.Deep#postDeep(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.Deep#postDeep(I)I" (achates_tv_active% "active:p.Deep#postDeep(I)I:0")

achates_tv_reads _root_.Ir.doc "p.Deep#postDeep(I)I"

achates_tv_empty_reads _root_.Ir.doc "p.Deep#postDeep(I)I"

achates_tv_route_record _root_.Ir.doc "p.Deep#postDeep(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#postDeep(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#postDeep(I)I:0") "p.Deep#postDeep(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#postDeep(I)I:0") (achates_tv_active% "active:p.Deep#postDeep(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#postDeep(I)I:0") "p.Deep#postDeep(I)I"

achates_tv_words _root_.Ir.doc "p.Deep#postDeep(I)I"

achates_tv_activation_root _root_.Ir.doc "p.Deep#shiftDeep(JI)J"

achates_tv_active_leaf "active:p.Deep#shiftDeep(JI)J:0" ["p.Deep#shiftDeep(JI)J"]

achates_tv_order_key (achates_tv_active% "active:p.Deep#shiftDeep(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:p.Deep#shiftDeep(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:p.Deep#shiftDeep(JI)J:0") "p.Deep#shiftDeep(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.Deep#shiftDeep(JI)J") (achates_tv_active% "active:p.Deep#shiftDeep(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#shiftDeep(JI)J:0") (achates_tv_active% "active:p.Deep#shiftDeep(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#shiftDeep(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "p.Deep#shiftDeep(JI)J" (achates_tv_active% "active:p.Deep#shiftDeep(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "p.Deep#shiftDeep(JI)J" (achates_tv_active% "active:p.Deep#shiftDeep(JI)J:0")

achates_tv_reads _root_.Ir.doc "p.Deep#shiftDeep(JI)J"

achates_tv_empty_reads _root_.Ir.doc "p.Deep#shiftDeep(JI)J"

achates_tv_route_record _root_.Ir.doc "p.Deep#shiftDeep(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#shiftDeep(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#shiftDeep(JI)J:0") "p.Deep#shiftDeep(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#shiftDeep(JI)J:0") (achates_tv_active% "active:p.Deep#shiftDeep(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#shiftDeep(JI)J:0") "p.Deep#shiftDeep(JI)J"

achates_tv_words _root_.Ir.doc "p.Deep#shiftDeep(JI)J"

achates_tv_activation_root _root_.Ir.doc "p.Deep#storeDeep(I)I"

achates_tv_active_leaf "active:p.Deep#storeDeep(I)I:0" ["p.Deep#storeDeep(I)I"]

achates_tv_order_key (achates_tv_active% "active:p.Deep#storeDeep(I)I:0") 0

achates_tv_order (achates_tv_active% "active:p.Deep#storeDeep(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.Deep#storeDeep(I)I:0") "p.Deep#storeDeep(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.Deep#storeDeep(I)I") (achates_tv_active% "active:p.Deep#storeDeep(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#storeDeep(I)I:0") (achates_tv_active% "active:p.Deep#storeDeep(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#storeDeep(I)I:0")

achates_tv_activation_included _root_.Ir.doc "p.Deep#storeDeep(I)I" (achates_tv_active% "active:p.Deep#storeDeep(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.Deep#storeDeep(I)I" (achates_tv_active% "active:p.Deep#storeDeep(I)I:0")

achates_tv_reads _root_.Ir.doc "p.Deep#storeDeep(I)I"

achates_tv_empty_reads _root_.Ir.doc "p.Deep#storeDeep(I)I"

achates_tv_route_record _root_.Ir.doc "p.Deep#storeDeep(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#storeDeep(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#storeDeep(I)I:0") "p.Deep#storeDeep(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#storeDeep(I)I:0") (achates_tv_active% "active:p.Deep#storeDeep(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#storeDeep(I)I:0") "p.Deep#storeDeep(I)I"

achates_tv_words _root_.Ir.doc "p.Deep#storeDeep(I)I"

achates_tv_activation_root _root_.Ir.doc "p.Deep#sum64(I)I"

achates_tv_active_leaf "active:p.Deep#sum64(I)I:0" ["p.Deep#sum64(I)I"]

achates_tv_order_key (achates_tv_active% "active:p.Deep#sum64(I)I:0") 0

achates_tv_order (achates_tv_active% "active:p.Deep#sum64(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.Deep#sum64(I)I:0") "p.Deep#sum64(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.Deep#sum64(I)I") (achates_tv_active% "active:p.Deep#sum64(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#sum64(I)I:0") (achates_tv_active% "active:p.Deep#sum64(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#sum64(I)I:0")

achates_tv_activation_included _root_.Ir.doc "p.Deep#sum64(I)I" (achates_tv_active% "active:p.Deep#sum64(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.Deep#sum64(I)I" (achates_tv_active% "active:p.Deep#sum64(I)I:0")

achates_tv_reads _root_.Ir.doc "p.Deep#sum64(I)I"

achates_tv_empty_reads _root_.Ir.doc "p.Deep#sum64(I)I"

achates_tv_route_record _root_.Ir.doc "p.Deep#sum64(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#sum64(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#sum64(I)I:0") "p.Deep#sum64(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#sum64(I)I:0") (achates_tv_active% "active:p.Deep#sum64(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#sum64(I)I:0") "p.Deep#sum64(I)I"

achates_tv_words _root_.Ir.doc "p.Deep#sum64(I)I"

achates_tv_activation_root _root_.Ir.doc "p.Deep#sum65(I)I"

achates_tv_active_leaf "active:p.Deep#sum65(I)I:0" ["p.Deep#sum65(I)I"]

achates_tv_order_key (achates_tv_active% "active:p.Deep#sum65(I)I:0") 0

achates_tv_order (achates_tv_active% "active:p.Deep#sum65(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.Deep#sum65(I)I:0") "p.Deep#sum65(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.Deep#sum65(I)I") (achates_tv_active% "active:p.Deep#sum65(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#sum65(I)I:0") (achates_tv_active% "active:p.Deep#sum65(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#sum65(I)I:0")

achates_tv_activation_included _root_.Ir.doc "p.Deep#sum65(I)I" (achates_tv_active% "active:p.Deep#sum65(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.Deep#sum65(I)I" (achates_tv_active% "active:p.Deep#sum65(I)I:0")

achates_tv_reads _root_.Ir.doc "p.Deep#sum65(I)I"

achates_tv_empty_reads _root_.Ir.doc "p.Deep#sum65(I)I"

achates_tv_route_record _root_.Ir.doc "p.Deep#sum65(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#sum65(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#sum65(I)I:0") "p.Deep#sum65(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#sum65(I)I:0") (achates_tv_active% "active:p.Deep#sum65(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#sum65(I)I:0") "p.Deep#sum65(I)I"

achates_tv_words _root_.Ir.doc "p.Deep#sum65(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "p.Deep#boolDeep(Z)Z" _root_.p.Deep.boolDeep

achates_tv_scalar_entry _root_.Ir.doc "p.Deep#boolDeep63(Z)Z" _root_.p.Deep.boolDeep63

achates_tv_scalar_entry _root_.Ir.doc "p.Deep#convDeep(I)J" _root_.p.Deep.convDeep

achates_tv_scalar_entry _root_.Ir.doc "p.Deep#dupAdd(I)I" _root_.p.Deep.dupAdd

achates_tv_scalar_entry _root_.Ir.doc "p.Deep#longNeg64(J)J" _root_.p.Deep.longNeg64

achates_tv_scalar_entry _root_.Ir.doc "p.Deep#neg126(I)I" _root_.p.Deep.neg126

achates_tv_scalar_entry _root_.Ir.doc "p.Deep#neg127(I)I" _root_.p.Deep.neg127

achates_tv_scalar_entry _root_.Ir.doc "p.Deep#neg63(I)I" _root_.p.Deep.neg63

achates_tv_scalar_entry _root_.Ir.doc "p.Deep#neg64(I)I" _root_.p.Deep.neg64

achates_tv_scalar_entry _root_.Ir.doc "p.Deep#negAddPost(I)I" _root_.p.Deep.negAddPost

achates_tv_scalar_entry _root_.Ir.doc "p.Deep#postDeep(I)I" _root_.p.Deep.postDeep

achates_tv_scalar_entry _root_.Ir.doc "p.Deep#shiftDeep(JI)J" _root_.p.Deep.shiftDeep

achates_tv_scalar_entry _root_.Ir.doc "p.Deep#storeDeep(I)I" _root_.p.Deep.storeDeep

achates_tv_scalar_entry _root_.Ir.doc "p.Deep#sum64(I)I" _root_.p.Deep.sum64

achates_tv_scalar_entry _root_.Ir.doc "p.Deep#sum65(I)I" _root_.p.Deep.sum65

-- tv-method: "p.Deep#boolDeep(Z)Z"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.ixor,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem p.Deep.boolDeep.tv : _root_.Sem.tv _root_.Ir.doc "p.Deep#boolDeep(Z)Z" _root_.p.Deep.boolDeep [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.Deep#boolDeep63(Z)Z"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.ixor,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem p.Deep.boolDeep63.tv : _root_.Sem.tv _root_.Ir.doc "p.Deep#boolDeep63(Z)Z" _root_.p.Deep.boolDeep63 [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.Deep#convDeep(I)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.iadd,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem p.Deep.convDeep.tv : _root_.Sem.tv _root_.Ir.doc "p.Deep#convDeep(I)J" _root_.p.Deep.convDeep [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.Deep#dupAdd(I)I"
-- tv-kinds: expr.binop,expr.load,expr.unop,op.iadd,op.ineg,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem p.Deep.dupAdd.tv : _root_.Sem.tv _root_.Ir.doc "p.Deep#dupAdd(I)I" _root_.p.Deep.dupAdd [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.Deep#longNeg64(J)J"
-- tv-kinds: expr.load,expr.unop,op.lneg,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem p.Deep.longNeg64.tv : _root_.Sem.tv _root_.Ir.doc "p.Deep#longNeg64(J)J" _root_.p.Deep.longNeg64 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.Deep#neg126(I)I"
-- tv-kinds: expr.load,expr.unop,op.ineg,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem p.Deep.neg126.tv : _root_.Sem.tv _root_.Ir.doc "p.Deep#neg126(I)I" _root_.p.Deep.neg126 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.Deep#neg127(I)I"
-- tv-kinds: expr.load,expr.unop,op.ineg,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem p.Deep.neg127.tv : _root_.Sem.tv _root_.Ir.doc "p.Deep#neg127(I)I" _root_.p.Deep.neg127 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.Deep#neg63(I)I"
-- tv-kinds: expr.load,expr.unop,op.ineg,place.local,stmt.return,type.I
-- tv-covered: yes
theorem p.Deep.neg63.tv : _root_.Sem.tv _root_.Ir.doc "p.Deep#neg63(I)I" _root_.p.Deep.neg63 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.Deep#neg64(I)I"
-- tv-kinds: expr.load,expr.unop,op.ineg,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem p.Deep.neg64.tv : _root_.Sem.tv _root_.Ir.doc "p.Deep#neg64(I)I" _root_.p.Deep.neg64 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.Deep#negAddPost(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,expr.unop,op.iadd,op.ineg,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem p.Deep.negAddPost.tv : _root_.Sem.tv _root_.Ir.doc "p.Deep#negAddPost(I)I" _root_.p.Deep.negAddPost [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.Deep#postDeep(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,expr.unop,op.iadd,op.ineg,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem p.Deep.postDeep.tv : _root_.Sem.tv _root_.Ir.doc "p.Deep#postDeep(I)I" _root_.p.Deep.postDeep [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.Deep#shiftDeep(JI)J"
-- tv-kinds: expr.binop,expr.load,op.iadd,op.lshl,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem p.Deep.shiftDeep.tv : _root_.Sem.tv _root_.Ir.doc "p.Deep#shiftDeep(JI)J" _root_.p.Deep.shiftDeep [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.Deep#storeDeep(I)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem p.Deep.storeDeep.tv : _root_.Sem.tv _root_.Ir.doc "p.Deep#storeDeep(I)I" _root_.p.Deep.storeDeep [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.Deep#sum64(I)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem p.Deep.sum64.tv : _root_.Sem.tv _root_.Ir.doc "p.Deep#sum64(I)I" _root_.p.Deep.sum64 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.Deep#sum65(I)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem p.Deep.sum65.tv : _root_.Sem.tv _root_.Ir.doc "p.Deep#sum65(I)I" _root_.p.Deep.sum65 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
