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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteSignedLoad#highNibble([BI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteSignedLoad#isNegative([BI)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteSignedLoad#loadAt([BI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteSignedLoad#maxSigned([B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteSignedLoad#shiftRight([BI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteSignedLoad#sumSigned([B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteSignedLoad#toLong([BI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteSignedLoad#toLongUnsigned([BI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteSignedLoad#unsignedAt([BI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteSignedLoad#ushiftMasked([BI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteSignedLoad#ushiftRight([BI)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoad#highNibble([BI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoad#isNegative([BI)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoad#loadAt([BI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoad#maxSigned([B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoad#shiftRight([BI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoad#sumSigned([B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoad#toLong([BI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoad#toLongUnsigned([BI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoad#unsignedAt([BI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoad#ushiftMasked([BI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoad#ushiftRight([BI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteSignedLoad#highNibble([BI)I"

achates_tv_active_leaf "active:pitfall.PitByteSignedLoad#highNibble([BI)I:0" ["pitfall.PitByteSignedLoad#highNibble([BI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteSignedLoad#highNibble([BI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteSignedLoad#highNibble([BI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteSignedLoad#highNibble([BI)I:0") "pitfall.PitByteSignedLoad#highNibble([BI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteSignedLoad#highNibble([BI)I") (achates_tv_active% "active:pitfall.PitByteSignedLoad#highNibble([BI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#highNibble([BI)I:0") (achates_tv_active% "active:pitfall.PitByteSignedLoad#highNibble([BI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#highNibble([BI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteSignedLoad#highNibble([BI)I" (achates_tv_active% "active:pitfall.PitByteSignedLoad#highNibble([BI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteSignedLoad#highNibble([BI)I" (achates_tv_active% "active:pitfall.PitByteSignedLoad#highNibble([BI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteSignedLoad#highNibble([BI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteSignedLoad#highNibble([BI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteSignedLoad#highNibble([BI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#highNibble([BI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#highNibble([BI)I:0") "pitfall.PitByteSignedLoad#highNibble([BI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#highNibble([BI)I:0") (achates_tv_active% "active:pitfall.PitByteSignedLoad#highNibble([BI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#highNibble([BI)I:0") "pitfall.PitByteSignedLoad#highNibble([BI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteSignedLoad#highNibble([BI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteSignedLoad#isNegative([BI)Z"

achates_tv_active_leaf "active:pitfall.PitByteSignedLoad#isNegative([BI)Z:0" ["pitfall.PitByteSignedLoad#isNegative([BI)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteSignedLoad#isNegative([BI)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteSignedLoad#isNegative([BI)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteSignedLoad#isNegative([BI)Z:0") "pitfall.PitByteSignedLoad#isNegative([BI)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteSignedLoad#isNegative([BI)Z") (achates_tv_active% "active:pitfall.PitByteSignedLoad#isNegative([BI)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#isNegative([BI)Z:0") (achates_tv_active% "active:pitfall.PitByteSignedLoad#isNegative([BI)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#isNegative([BI)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteSignedLoad#isNegative([BI)Z" (achates_tv_active% "active:pitfall.PitByteSignedLoad#isNegative([BI)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteSignedLoad#isNegative([BI)Z" (achates_tv_active% "active:pitfall.PitByteSignedLoad#isNegative([BI)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteSignedLoad#isNegative([BI)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteSignedLoad#isNegative([BI)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteSignedLoad#isNegative([BI)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#isNegative([BI)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#isNegative([BI)Z:0") "pitfall.PitByteSignedLoad#isNegative([BI)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#isNegative([BI)Z:0") (achates_tv_active% "active:pitfall.PitByteSignedLoad#isNegative([BI)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#isNegative([BI)Z:0") "pitfall.PitByteSignedLoad#isNegative([BI)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitByteSignedLoad#isNegative([BI)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteSignedLoad#loadAt([BI)I"

achates_tv_active_leaf "active:pitfall.PitByteSignedLoad#loadAt([BI)I:0" ["pitfall.PitByteSignedLoad#loadAt([BI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteSignedLoad#loadAt([BI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteSignedLoad#loadAt([BI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteSignedLoad#loadAt([BI)I:0") "pitfall.PitByteSignedLoad#loadAt([BI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteSignedLoad#loadAt([BI)I") (achates_tv_active% "active:pitfall.PitByteSignedLoad#loadAt([BI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#loadAt([BI)I:0") (achates_tv_active% "active:pitfall.PitByteSignedLoad#loadAt([BI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#loadAt([BI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteSignedLoad#loadAt([BI)I" (achates_tv_active% "active:pitfall.PitByteSignedLoad#loadAt([BI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteSignedLoad#loadAt([BI)I" (achates_tv_active% "active:pitfall.PitByteSignedLoad#loadAt([BI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteSignedLoad#loadAt([BI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteSignedLoad#loadAt([BI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteSignedLoad#loadAt([BI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#loadAt([BI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#loadAt([BI)I:0") "pitfall.PitByteSignedLoad#loadAt([BI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#loadAt([BI)I:0") (achates_tv_active% "active:pitfall.PitByteSignedLoad#loadAt([BI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#loadAt([BI)I:0") "pitfall.PitByteSignedLoad#loadAt([BI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteSignedLoad#loadAt([BI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteSignedLoad#maxSigned([B)I"

achates_tv_active_leaf "active:pitfall.PitByteSignedLoad#maxSigned([B)I:0" ["pitfall.PitByteSignedLoad#maxSigned([B)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteSignedLoad#maxSigned([B)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteSignedLoad#maxSigned([B)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteSignedLoad#maxSigned([B)I:0") "pitfall.PitByteSignedLoad#maxSigned([B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteSignedLoad#maxSigned([B)I") (achates_tv_active% "active:pitfall.PitByteSignedLoad#maxSigned([B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#maxSigned([B)I:0") (achates_tv_active% "active:pitfall.PitByteSignedLoad#maxSigned([B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#maxSigned([B)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteSignedLoad#maxSigned([B)I" (achates_tv_active% "active:pitfall.PitByteSignedLoad#maxSigned([B)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteSignedLoad#maxSigned([B)I" (achates_tv_active% "active:pitfall.PitByteSignedLoad#maxSigned([B)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteSignedLoad#maxSigned([B)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteSignedLoad#maxSigned([B)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteSignedLoad#maxSigned([B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#maxSigned([B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#maxSigned([B)I:0") "pitfall.PitByteSignedLoad#maxSigned([B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#maxSigned([B)I:0") (achates_tv_active% "active:pitfall.PitByteSignedLoad#maxSigned([B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#maxSigned([B)I:0") "pitfall.PitByteSignedLoad#maxSigned([B)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteSignedLoad#maxSigned([B)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteSignedLoad#shiftRight([BI)I"

achates_tv_active_leaf "active:pitfall.PitByteSignedLoad#shiftRight([BI)I:0" ["pitfall.PitByteSignedLoad#shiftRight([BI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteSignedLoad#shiftRight([BI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteSignedLoad#shiftRight([BI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteSignedLoad#shiftRight([BI)I:0") "pitfall.PitByteSignedLoad#shiftRight([BI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteSignedLoad#shiftRight([BI)I") (achates_tv_active% "active:pitfall.PitByteSignedLoad#shiftRight([BI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#shiftRight([BI)I:0") (achates_tv_active% "active:pitfall.PitByteSignedLoad#shiftRight([BI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#shiftRight([BI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteSignedLoad#shiftRight([BI)I" (achates_tv_active% "active:pitfall.PitByteSignedLoad#shiftRight([BI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteSignedLoad#shiftRight([BI)I" (achates_tv_active% "active:pitfall.PitByteSignedLoad#shiftRight([BI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteSignedLoad#shiftRight([BI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteSignedLoad#shiftRight([BI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteSignedLoad#shiftRight([BI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#shiftRight([BI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#shiftRight([BI)I:0") "pitfall.PitByteSignedLoad#shiftRight([BI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#shiftRight([BI)I:0") (achates_tv_active% "active:pitfall.PitByteSignedLoad#shiftRight([BI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#shiftRight([BI)I:0") "pitfall.PitByteSignedLoad#shiftRight([BI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteSignedLoad#shiftRight([BI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteSignedLoad#sumSigned([B)I"

achates_tv_active_leaf "active:pitfall.PitByteSignedLoad#sumSigned([B)I:0" ["pitfall.PitByteSignedLoad#sumSigned([B)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteSignedLoad#sumSigned([B)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteSignedLoad#sumSigned([B)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteSignedLoad#sumSigned([B)I:0") "pitfall.PitByteSignedLoad#sumSigned([B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteSignedLoad#sumSigned([B)I") (achates_tv_active% "active:pitfall.PitByteSignedLoad#sumSigned([B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#sumSigned([B)I:0") (achates_tv_active% "active:pitfall.PitByteSignedLoad#sumSigned([B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#sumSigned([B)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteSignedLoad#sumSigned([B)I" (achates_tv_active% "active:pitfall.PitByteSignedLoad#sumSigned([B)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteSignedLoad#sumSigned([B)I" (achates_tv_active% "active:pitfall.PitByteSignedLoad#sumSigned([B)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteSignedLoad#sumSigned([B)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteSignedLoad#sumSigned([B)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteSignedLoad#sumSigned([B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#sumSigned([B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#sumSigned([B)I:0") "pitfall.PitByteSignedLoad#sumSigned([B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#sumSigned([B)I:0") (achates_tv_active% "active:pitfall.PitByteSignedLoad#sumSigned([B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#sumSigned([B)I:0") "pitfall.PitByteSignedLoad#sumSigned([B)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteSignedLoad#sumSigned([B)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteSignedLoad#toLong([BI)J"

achates_tv_active_leaf "active:pitfall.PitByteSignedLoad#toLong([BI)J:0" ["pitfall.PitByteSignedLoad#toLong([BI)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteSignedLoad#toLong([BI)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteSignedLoad#toLong([BI)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteSignedLoad#toLong([BI)J:0") "pitfall.PitByteSignedLoad#toLong([BI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteSignedLoad#toLong([BI)J") (achates_tv_active% "active:pitfall.PitByteSignedLoad#toLong([BI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#toLong([BI)J:0") (achates_tv_active% "active:pitfall.PitByteSignedLoad#toLong([BI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#toLong([BI)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteSignedLoad#toLong([BI)J" (achates_tv_active% "active:pitfall.PitByteSignedLoad#toLong([BI)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteSignedLoad#toLong([BI)J" (achates_tv_active% "active:pitfall.PitByteSignedLoad#toLong([BI)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteSignedLoad#toLong([BI)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteSignedLoad#toLong([BI)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteSignedLoad#toLong([BI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#toLong([BI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#toLong([BI)J:0") "pitfall.PitByteSignedLoad#toLong([BI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#toLong([BI)J:0") (achates_tv_active% "active:pitfall.PitByteSignedLoad#toLong([BI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#toLong([BI)J:0") "pitfall.PitByteSignedLoad#toLong([BI)J"

achates_tv_words _root_.Ir.doc "pitfall.PitByteSignedLoad#toLong([BI)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteSignedLoad#toLongUnsigned([BI)J"

achates_tv_active_leaf "active:pitfall.PitByteSignedLoad#toLongUnsigned([BI)J:0" ["pitfall.PitByteSignedLoad#toLongUnsigned([BI)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteSignedLoad#toLongUnsigned([BI)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteSignedLoad#toLongUnsigned([BI)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteSignedLoad#toLongUnsigned([BI)J:0") "pitfall.PitByteSignedLoad#toLongUnsigned([BI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteSignedLoad#toLongUnsigned([BI)J") (achates_tv_active% "active:pitfall.PitByteSignedLoad#toLongUnsigned([BI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#toLongUnsigned([BI)J:0") (achates_tv_active% "active:pitfall.PitByteSignedLoad#toLongUnsigned([BI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#toLongUnsigned([BI)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteSignedLoad#toLongUnsigned([BI)J" (achates_tv_active% "active:pitfall.PitByteSignedLoad#toLongUnsigned([BI)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteSignedLoad#toLongUnsigned([BI)J" (achates_tv_active% "active:pitfall.PitByteSignedLoad#toLongUnsigned([BI)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteSignedLoad#toLongUnsigned([BI)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteSignedLoad#toLongUnsigned([BI)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteSignedLoad#toLongUnsigned([BI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#toLongUnsigned([BI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#toLongUnsigned([BI)J:0") "pitfall.PitByteSignedLoad#toLongUnsigned([BI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#toLongUnsigned([BI)J:0") (achates_tv_active% "active:pitfall.PitByteSignedLoad#toLongUnsigned([BI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#toLongUnsigned([BI)J:0") "pitfall.PitByteSignedLoad#toLongUnsigned([BI)J"

achates_tv_words _root_.Ir.doc "pitfall.PitByteSignedLoad#toLongUnsigned([BI)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteSignedLoad#unsignedAt([BI)I"

achates_tv_active_leaf "active:pitfall.PitByteSignedLoad#unsignedAt([BI)I:0" ["pitfall.PitByteSignedLoad#unsignedAt([BI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteSignedLoad#unsignedAt([BI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteSignedLoad#unsignedAt([BI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteSignedLoad#unsignedAt([BI)I:0") "pitfall.PitByteSignedLoad#unsignedAt([BI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteSignedLoad#unsignedAt([BI)I") (achates_tv_active% "active:pitfall.PitByteSignedLoad#unsignedAt([BI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#unsignedAt([BI)I:0") (achates_tv_active% "active:pitfall.PitByteSignedLoad#unsignedAt([BI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#unsignedAt([BI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteSignedLoad#unsignedAt([BI)I" (achates_tv_active% "active:pitfall.PitByteSignedLoad#unsignedAt([BI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteSignedLoad#unsignedAt([BI)I" (achates_tv_active% "active:pitfall.PitByteSignedLoad#unsignedAt([BI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteSignedLoad#unsignedAt([BI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteSignedLoad#unsignedAt([BI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteSignedLoad#unsignedAt([BI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#unsignedAt([BI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#unsignedAt([BI)I:0") "pitfall.PitByteSignedLoad#unsignedAt([BI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#unsignedAt([BI)I:0") (achates_tv_active% "active:pitfall.PitByteSignedLoad#unsignedAt([BI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#unsignedAt([BI)I:0") "pitfall.PitByteSignedLoad#unsignedAt([BI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteSignedLoad#unsignedAt([BI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteSignedLoad#ushiftMasked([BI)I"

achates_tv_active_leaf "active:pitfall.PitByteSignedLoad#ushiftMasked([BI)I:0" ["pitfall.PitByteSignedLoad#ushiftMasked([BI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteSignedLoad#ushiftMasked([BI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteSignedLoad#ushiftMasked([BI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteSignedLoad#ushiftMasked([BI)I:0") "pitfall.PitByteSignedLoad#ushiftMasked([BI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteSignedLoad#ushiftMasked([BI)I") (achates_tv_active% "active:pitfall.PitByteSignedLoad#ushiftMasked([BI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#ushiftMasked([BI)I:0") (achates_tv_active% "active:pitfall.PitByteSignedLoad#ushiftMasked([BI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#ushiftMasked([BI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteSignedLoad#ushiftMasked([BI)I" (achates_tv_active% "active:pitfall.PitByteSignedLoad#ushiftMasked([BI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteSignedLoad#ushiftMasked([BI)I" (achates_tv_active% "active:pitfall.PitByteSignedLoad#ushiftMasked([BI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteSignedLoad#ushiftMasked([BI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteSignedLoad#ushiftMasked([BI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteSignedLoad#ushiftMasked([BI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#ushiftMasked([BI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#ushiftMasked([BI)I:0") "pitfall.PitByteSignedLoad#ushiftMasked([BI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#ushiftMasked([BI)I:0") (achates_tv_active% "active:pitfall.PitByteSignedLoad#ushiftMasked([BI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#ushiftMasked([BI)I:0") "pitfall.PitByteSignedLoad#ushiftMasked([BI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteSignedLoad#ushiftMasked([BI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteSignedLoad#ushiftRight([BI)I"

achates_tv_active_leaf "active:pitfall.PitByteSignedLoad#ushiftRight([BI)I:0" ["pitfall.PitByteSignedLoad#ushiftRight([BI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteSignedLoad#ushiftRight([BI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteSignedLoad#ushiftRight([BI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteSignedLoad#ushiftRight([BI)I:0") "pitfall.PitByteSignedLoad#ushiftRight([BI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteSignedLoad#ushiftRight([BI)I") (achates_tv_active% "active:pitfall.PitByteSignedLoad#ushiftRight([BI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#ushiftRight([BI)I:0") (achates_tv_active% "active:pitfall.PitByteSignedLoad#ushiftRight([BI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#ushiftRight([BI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteSignedLoad#ushiftRight([BI)I" (achates_tv_active% "active:pitfall.PitByteSignedLoad#ushiftRight([BI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteSignedLoad#ushiftRight([BI)I" (achates_tv_active% "active:pitfall.PitByteSignedLoad#ushiftRight([BI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteSignedLoad#ushiftRight([BI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteSignedLoad#ushiftRight([BI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteSignedLoad#ushiftRight([BI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#ushiftRight([BI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#ushiftRight([BI)I:0") "pitfall.PitByteSignedLoad#ushiftRight([BI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#ushiftRight([BI)I:0") (achates_tv_active% "active:pitfall.PitByteSignedLoad#ushiftRight([BI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoad#ushiftRight([BI)I:0") "pitfall.PitByteSignedLoad#ushiftRight([BI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteSignedLoad#ushiftRight([BI)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoad.maxSigned.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoad.maxSigned.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoad.maxSigned.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoad.maxSigned.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoad.maxSigned.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoad.maxSigned.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoad.maxSigned.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoad.maxSigned.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoad.maxSigned.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoad.maxSigned.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoad.maxSigned.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoad.maxSigned.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoad.maxSigned.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoad.maxSigned.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoad.maxSigned.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoad.maxSigned.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoad.maxSigned.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoad.maxSigned.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoad.maxSigned.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoad.maxSigned.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoad.sumSigned.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitByteSignedLoad.sumSigned.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoad.sumSigned.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteSignedLoad#highNibble([BI)I" _root_.pitfall.PitByteSignedLoad.highNibble

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteSignedLoad#isNegative([BI)Z" _root_.pitfall.PitByteSignedLoad.isNegative

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteSignedLoad#loadAt([BI)I" _root_.pitfall.PitByteSignedLoad.loadAt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteSignedLoad#maxSigned([B)I" _root_.pitfall.PitByteSignedLoad.maxSigned

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteSignedLoad#shiftRight([BI)I" _root_.pitfall.PitByteSignedLoad.shiftRight

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteSignedLoad#sumSigned([B)I" _root_.pitfall.PitByteSignedLoad.sumSigned

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteSignedLoad#toLong([BI)J" _root_.pitfall.PitByteSignedLoad.toLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteSignedLoad#toLongUnsigned([BI)J" _root_.pitfall.PitByteSignedLoad.toLongUnsigned

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteSignedLoad#unsignedAt([BI)I" _root_.pitfall.PitByteSignedLoad.unsignedAt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteSignedLoad#ushiftMasked([BI)I" _root_.pitfall.PitByteSignedLoad.ushiftMasked

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteSignedLoad#ushiftRight([BI)I" _root_.pitfall.PitByteSignedLoad.ushiftRight

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoad#highNibble([BI)I" _root_.pitfall.PitByteSignedLoad.highNibble _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoad#highNibble([BI)I" _root_.pitfall.PitByteSignedLoad.highNibble _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteSignedLoad#highNibble([BI)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,op.ishr,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitByteSignedLoad.highNibble.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteSignedLoad#highNibble([BI)I" _root_.pitfall.PitByteSignedLoad.highNibble [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoad#isNegative([BI)Z" _root_.pitfall.PitByteSignedLoad.isNegative _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoad#isNegative([BI)Z" _root_.pitfall.PitByteSignedLoad.isNegative _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteSignedLoad#isNegative([BI)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.toBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.B,type.I,type.Z,type.arr
-- tv-covered: yes
theorem pitfall.PitByteSignedLoad.isNegative.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteSignedLoad#isNegative([BI)Z" _root_.pitfall.PitByteSignedLoad.isNegative [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoad#loadAt([BI)I" _root_.pitfall.PitByteSignedLoad.loadAt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoad#loadAt([BI)I" _root_.pitfall.PitByteSignedLoad.loadAt _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteSignedLoad#loadAt([BI)I"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitByteSignedLoad.loadAt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteSignedLoad#loadAt([BI)I" _root_.pitfall.PitByteSignedLoad.loadAt [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoad#maxSigned([B)I" _root_.pitfall.PitByteSignedLoad.maxSigned _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoad#maxSigned([B)I" _root_.pitfall.PitByteSignedLoad.maxSigned _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteSignedLoad#maxSigned([B)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitByteSignedLoad.maxSigned.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteSignedLoad#maxSigned([B)I" _root_.pitfall.PitByteSignedLoad.maxSigned [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoad#shiftRight([BI)I" _root_.pitfall.PitByteSignedLoad.shiftRight _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoad#shiftRight([BI)I" _root_.pitfall.PitByteSignedLoad.shiftRight _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteSignedLoad#shiftRight([BI)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishr,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitByteSignedLoad.shiftRight.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteSignedLoad#shiftRight([BI)I" _root_.pitfall.PitByteSignedLoad.shiftRight [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoad#sumSigned([B)I" _root_.pitfall.PitByteSignedLoad.sumSigned _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoad#sumSigned([B)I" _root_.pitfall.PitByteSignedLoad.sumSigned _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteSignedLoad#sumSigned([B)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitByteSignedLoad.sumSigned.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteSignedLoad#sumSigned([B)I" _root_.pitfall.PitByteSignedLoad.sumSigned [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoad#toLong([BI)J" _root_.pitfall.PitByteSignedLoad.toLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoad#toLong([BI)J" _root_.pitfall.PitByteSignedLoad.toLong _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteSignedLoad#toLong([BI)J"
-- tv-kinds: expr.conv,expr.load,op.i2l,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.J,type.arr
-- tv-covered: yes
theorem pitfall.PitByteSignedLoad.toLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteSignedLoad#toLong([BI)J" _root_.pitfall.PitByteSignedLoad.toLong [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoad#toLongUnsigned([BI)J" _root_.pitfall.PitByteSignedLoad.toLongUnsigned _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoad#toLongUnsigned([BI)J" _root_.pitfall.PitByteSignedLoad.toLongUnsigned _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteSignedLoad#toLongUnsigned([BI)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.land,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.J,type.arr
-- tv-covered: yes
theorem pitfall.PitByteSignedLoad.toLongUnsigned.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteSignedLoad#toLongUnsigned([BI)J" _root_.pitfall.PitByteSignedLoad.toLongUnsigned [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoad#unsignedAt([BI)I" _root_.pitfall.PitByteSignedLoad.unsignedAt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoad#unsignedAt([BI)I" _root_.pitfall.PitByteSignedLoad.unsignedAt _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteSignedLoad#unsignedAt([BI)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitByteSignedLoad.unsignedAt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteSignedLoad#unsignedAt([BI)I" _root_.pitfall.PitByteSignedLoad.unsignedAt [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoad#ushiftMasked([BI)I" _root_.pitfall.PitByteSignedLoad.ushiftMasked _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoad#ushiftMasked([BI)I" _root_.pitfall.PitByteSignedLoad.ushiftMasked _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteSignedLoad#ushiftMasked([BI)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,op.iushr,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitByteSignedLoad.ushiftMasked.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteSignedLoad#ushiftMasked([BI)I" _root_.pitfall.PitByteSignedLoad.ushiftMasked [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoad#ushiftRight([BI)I" _root_.pitfall.PitByteSignedLoad.ushiftRight _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoad#ushiftRight([BI)I" _root_.pitfall.PitByteSignedLoad.ushiftRight _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteSignedLoad#ushiftRight([BI)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iushr,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitByteSignedLoad.ushiftRight.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteSignedLoad#ushiftRight([BI)I" _root_.pitfall.PitByteSignedLoad.ushiftRight [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
