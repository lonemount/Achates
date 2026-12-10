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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Joins#armAssign(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Joins#asInt(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Joins#chain(III)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Joins#condDiv(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Joins#heldAcrossStore(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Joins#longUnder(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Joins#nested(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Joins#twoLevels(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Joins#armAssign(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Joins#asInt(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Joins#chain(III)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Joins#condDiv(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Joins#heldAcrossStore(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Joins#longUnder(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Joins#nested(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Joins#twoLevels(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Joins#armAssign(II)I"

achates_tv_active_leaf "active:review.Joins#armAssign(II)I:0" ["review.Joins#armAssign(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Joins#armAssign(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Joins#armAssign(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Joins#armAssign(II)I:0") "review.Joins#armAssign(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Joins#armAssign(II)I") (achates_tv_active% "active:review.Joins#armAssign(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#armAssign(II)I:0") (achates_tv_active% "active:review.Joins#armAssign(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#armAssign(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Joins#armAssign(II)I" (achates_tv_active% "active:review.Joins#armAssign(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Joins#armAssign(II)I" (achates_tv_active% "active:review.Joins#armAssign(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Joins#armAssign(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Joins#armAssign(II)I"

achates_tv_route_record _root_.Ir.doc "review.Joins#armAssign(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#armAssign(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#armAssign(II)I:0") "review.Joins#armAssign(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#armAssign(II)I:0") (achates_tv_active% "active:review.Joins#armAssign(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#armAssign(II)I:0") "review.Joins#armAssign(II)I"

achates_tv_words _root_.Ir.doc "review.Joins#armAssign(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Joins#asInt(II)I"

achates_tv_active_leaf "active:review.Joins#asInt(II)I:0" ["review.Joins#asInt(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Joins#asInt(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Joins#asInt(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Joins#asInt(II)I:0") "review.Joins#asInt(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Joins#asInt(II)I") (achates_tv_active% "active:review.Joins#asInt(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#asInt(II)I:0") (achates_tv_active% "active:review.Joins#asInt(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#asInt(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Joins#asInt(II)I" (achates_tv_active% "active:review.Joins#asInt(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Joins#asInt(II)I" (achates_tv_active% "active:review.Joins#asInt(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Joins#asInt(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Joins#asInt(II)I"

achates_tv_route_record _root_.Ir.doc "review.Joins#asInt(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#asInt(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#asInt(II)I:0") "review.Joins#asInt(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#asInt(II)I:0") (achates_tv_active% "active:review.Joins#asInt(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#asInt(II)I:0") "review.Joins#asInt(II)I"

achates_tv_words _root_.Ir.doc "review.Joins#asInt(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Joins#chain(III)Z"

achates_tv_active_leaf "active:review.Joins#chain(III)Z:0" ["review.Joins#chain(III)Z"]

achates_tv_order_key (achates_tv_active% "active:review.Joins#chain(III)Z:0") 0

achates_tv_order (achates_tv_active% "active:review.Joins#chain(III)Z:0")

achates_tv_reached_member (achates_tv_active% "active:review.Joins#chain(III)Z:0") "review.Joins#chain(III)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Joins#chain(III)Z") (achates_tv_active% "active:review.Joins#chain(III)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#chain(III)Z:0") (achates_tv_active% "active:review.Joins#chain(III)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#chain(III)Z:0")

achates_tv_activation_included _root_.Ir.doc "review.Joins#chain(III)Z" (achates_tv_active% "active:review.Joins#chain(III)Z:0")

achates_tv_activation_complete _root_.Ir.doc "review.Joins#chain(III)Z" (achates_tv_active% "active:review.Joins#chain(III)Z:0")

achates_tv_reads _root_.Ir.doc "review.Joins#chain(III)Z"

achates_tv_empty_reads _root_.Ir.doc "review.Joins#chain(III)Z"

achates_tv_route_record _root_.Ir.doc "review.Joins#chain(III)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#chain(III)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#chain(III)Z:0") "review.Joins#chain(III)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#chain(III)Z:0") (achates_tv_active% "active:review.Joins#chain(III)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#chain(III)Z:0") "review.Joins#chain(III)Z"

achates_tv_words _root_.Ir.doc "review.Joins#chain(III)Z"

achates_tv_activation_root _root_.Ir.doc "review.Joins#condDiv(II)I"

achates_tv_active_leaf "active:review.Joins#condDiv(II)I:0" ["review.Joins#condDiv(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Joins#condDiv(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Joins#condDiv(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Joins#condDiv(II)I:0") "review.Joins#condDiv(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Joins#condDiv(II)I") (achates_tv_active% "active:review.Joins#condDiv(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#condDiv(II)I:0") (achates_tv_active% "active:review.Joins#condDiv(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#condDiv(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Joins#condDiv(II)I" (achates_tv_active% "active:review.Joins#condDiv(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Joins#condDiv(II)I" (achates_tv_active% "active:review.Joins#condDiv(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Joins#condDiv(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Joins#condDiv(II)I"

achates_tv_route_record _root_.Ir.doc "review.Joins#condDiv(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#condDiv(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#condDiv(II)I:0") "review.Joins#condDiv(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#condDiv(II)I:0") (achates_tv_active% "active:review.Joins#condDiv(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#condDiv(II)I:0") "review.Joins#condDiv(II)I"

achates_tv_words _root_.Ir.doc "review.Joins#condDiv(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Joins#heldAcrossStore(II)I"

achates_tv_active_leaf "active:review.Joins#heldAcrossStore(II)I:0" ["review.Joins#heldAcrossStore(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Joins#heldAcrossStore(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Joins#heldAcrossStore(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Joins#heldAcrossStore(II)I:0") "review.Joins#heldAcrossStore(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Joins#heldAcrossStore(II)I") (achates_tv_active% "active:review.Joins#heldAcrossStore(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#heldAcrossStore(II)I:0") (achates_tv_active% "active:review.Joins#heldAcrossStore(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#heldAcrossStore(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Joins#heldAcrossStore(II)I" (achates_tv_active% "active:review.Joins#heldAcrossStore(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Joins#heldAcrossStore(II)I" (achates_tv_active% "active:review.Joins#heldAcrossStore(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Joins#heldAcrossStore(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Joins#heldAcrossStore(II)I"

achates_tv_route_record _root_.Ir.doc "review.Joins#heldAcrossStore(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#heldAcrossStore(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#heldAcrossStore(II)I:0") "review.Joins#heldAcrossStore(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#heldAcrossStore(II)I:0") (achates_tv_active% "active:review.Joins#heldAcrossStore(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#heldAcrossStore(II)I:0") "review.Joins#heldAcrossStore(II)I"

achates_tv_words _root_.Ir.doc "review.Joins#heldAcrossStore(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Joins#longUnder(JI)J"

achates_tv_active_leaf "active:review.Joins#longUnder(JI)J:0" ["review.Joins#longUnder(JI)J"]

achates_tv_order_key (achates_tv_active% "active:review.Joins#longUnder(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:review.Joins#longUnder(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.Joins#longUnder(JI)J:0") "review.Joins#longUnder(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Joins#longUnder(JI)J") (achates_tv_active% "active:review.Joins#longUnder(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#longUnder(JI)J:0") (achates_tv_active% "active:review.Joins#longUnder(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#longUnder(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "review.Joins#longUnder(JI)J" (achates_tv_active% "active:review.Joins#longUnder(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.Joins#longUnder(JI)J" (achates_tv_active% "active:review.Joins#longUnder(JI)J:0")

achates_tv_reads _root_.Ir.doc "review.Joins#longUnder(JI)J"

achates_tv_empty_reads _root_.Ir.doc "review.Joins#longUnder(JI)J"

achates_tv_route_record _root_.Ir.doc "review.Joins#longUnder(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#longUnder(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#longUnder(JI)J:0") "review.Joins#longUnder(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#longUnder(JI)J:0") (achates_tv_active% "active:review.Joins#longUnder(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#longUnder(JI)J:0") "review.Joins#longUnder(JI)J"

achates_tv_words _root_.Ir.doc "review.Joins#longUnder(JI)J"

achates_tv_activation_root _root_.Ir.doc "review.Joins#nested(III)I"

achates_tv_active_leaf "active:review.Joins#nested(III)I:0" ["review.Joins#nested(III)I"]

achates_tv_order_key (achates_tv_active% "active:review.Joins#nested(III)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Joins#nested(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Joins#nested(III)I:0") "review.Joins#nested(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Joins#nested(III)I") (achates_tv_active% "active:review.Joins#nested(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#nested(III)I:0") (achates_tv_active% "active:review.Joins#nested(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#nested(III)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Joins#nested(III)I" (achates_tv_active% "active:review.Joins#nested(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Joins#nested(III)I" (achates_tv_active% "active:review.Joins#nested(III)I:0")

achates_tv_reads _root_.Ir.doc "review.Joins#nested(III)I"

achates_tv_empty_reads _root_.Ir.doc "review.Joins#nested(III)I"

achates_tv_route_record _root_.Ir.doc "review.Joins#nested(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#nested(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#nested(III)I:0") "review.Joins#nested(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#nested(III)I:0") (achates_tv_active% "active:review.Joins#nested(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#nested(III)I:0") "review.Joins#nested(III)I"

achates_tv_words _root_.Ir.doc "review.Joins#nested(III)I"

achates_tv_activation_root _root_.Ir.doc "review.Joins#twoLevels(II)I"

achates_tv_active_leaf "active:review.Joins#twoLevels(II)I:0" ["review.Joins#twoLevels(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Joins#twoLevels(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Joins#twoLevels(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Joins#twoLevels(II)I:0") "review.Joins#twoLevels(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Joins#twoLevels(II)I") (achates_tv_active% "active:review.Joins#twoLevels(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#twoLevels(II)I:0") (achates_tv_active% "active:review.Joins#twoLevels(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#twoLevels(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Joins#twoLevels(II)I" (achates_tv_active% "active:review.Joins#twoLevels(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Joins#twoLevels(II)I" (achates_tv_active% "active:review.Joins#twoLevels(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Joins#twoLevels(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Joins#twoLevels(II)I"

achates_tv_route_record _root_.Ir.doc "review.Joins#twoLevels(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#twoLevels(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#twoLevels(II)I:0") "review.Joins#twoLevels(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#twoLevels(II)I:0") (achates_tv_active% "active:review.Joins#twoLevels(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Joins#twoLevels(II)I:0") "review.Joins#twoLevels(II)I"

achates_tv_words _root_.Ir.doc "review.Joins#twoLevels(II)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Joins#armAssign(II)I" _root_.review.Joins.armAssign

achates_tv_scalar_entry _root_.Ir.doc "review.Joins#asInt(II)I" _root_.review.Joins.asInt

achates_tv_scalar_entry _root_.Ir.doc "review.Joins#chain(III)Z" _root_.review.Joins.chain

achates_tv_scalar_entry _root_.Ir.doc "review.Joins#condDiv(II)I" _root_.review.Joins.condDiv

achates_tv_scalar_entry _root_.Ir.doc "review.Joins#heldAcrossStore(II)I" _root_.review.Joins.heldAcrossStore

achates_tv_scalar_entry _root_.Ir.doc "review.Joins#longUnder(JI)J" _root_.review.Joins.longUnder

achates_tv_scalar_entry _root_.Ir.doc "review.Joins#nested(III)I" _root_.review.Joins.nested

achates_tv_scalar_entry _root_.Ir.doc "review.Joins#twoLevels(II)I" _root_.review.Joins.twoLevels

-- tv-method: "review.Joins#armAssign(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.Joins.armAssign.tv : _root_.Sem.tv _root_.Ir.doc "review.Joins#armAssign(II)I" _root_.review.Joins.armAssign [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Joins#asInt(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.icmpne,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.Joins.asInt.tv : _root_.Sem.tv _root_.Ir.doc "review.Joins#asInt(II)I" _root_.review.Joins.asInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Joins#chain(III)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpgt,op.icmple,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem review.Joins.chain.tv : _root_.Sem.tv _root_.Ir.doc "review.Joins#chain(III)Z" _root_.review.Joins.chain [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Joins#condDiv(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.idiv,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.Joins.condDiv.tv : _root_.Sem.tv _root_.Ir.doc "review.Joins#condDiv(II)I" _root_.review.Joins.condDiv [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Joins#heldAcrossStore(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.Joins.heldAcrossStore.tv : _root_.Sem.tv _root_.Ir.doc "review.Joins#heldAcrossStore(II)I" _root_.review.Joins.heldAcrossStore [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Joins#longUnder(JI)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.icmple,op.ladd,op.lmul,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem review.Joins.longUnder.tv : _root_.Sem.tv _root_.Ir.doc "review.Joins#longUnder(JI)J" _root_.review.Joins.longUnder [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Joins#nested(III)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.unop,op.iadd,op.icmple,op.ineg,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.Joins.nested.tv : _root_.Sem.tv _root_.Ir.doc "review.Joins#nested(III)I" _root_.review.Joins.nested [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Joins#twoLevels(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.load,expr.unop,op.iadd,op.icmple,op.ineg,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.Joins.twoLevels.tv : _root_.Sem.tv _root_.Ir.doc "review.Joins#twoLevels(II)I" _root_.review.Joins.twoLevels [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
