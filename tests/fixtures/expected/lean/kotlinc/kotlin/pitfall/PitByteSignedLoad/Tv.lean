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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteSignedLoadKt#highNibble([BI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteSignedLoadKt#isNegative([BI)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteSignedLoadKt#loadAt([BI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteSignedLoadKt#maxSigned([B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteSignedLoadKt#shiftRight([BI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteSignedLoadKt#sumSigned([B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteSignedLoadKt#toLong([BI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteSignedLoadKt#toLongUnsigned([BI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteSignedLoadKt#unsignedAt([BI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteSignedLoadKt#ushiftMasked([BI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteSignedLoadKt#ushiftRight([BI)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoadKt#highNibble([BI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoadKt#isNegative([BI)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoadKt#loadAt([BI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoadKt#maxSigned([B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoadKt#shiftRight([BI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoadKt#sumSigned([B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoadKt#toLong([BI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoadKt#toLongUnsigned([BI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoadKt#unsignedAt([BI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoadKt#ushiftMasked([BI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoadKt#ushiftRight([BI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteSignedLoadKt#highNibble([BI)I"

achates_tv_active_leaf "active:pitfall.PitByteSignedLoadKt#highNibble([BI)I:0" ["pitfall.PitByteSignedLoadKt#highNibble([BI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#highNibble([BI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#highNibble([BI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#highNibble([BI)I:0") "pitfall.PitByteSignedLoadKt#highNibble([BI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteSignedLoadKt#highNibble([BI)I") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#highNibble([BI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#highNibble([BI)I:0") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#highNibble([BI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#highNibble([BI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteSignedLoadKt#highNibble([BI)I" (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#highNibble([BI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteSignedLoadKt#highNibble([BI)I" (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#highNibble([BI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteSignedLoadKt#highNibble([BI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteSignedLoadKt#highNibble([BI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteSignedLoadKt#highNibble([BI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#highNibble([BI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#highNibble([BI)I:0") "pitfall.PitByteSignedLoadKt#highNibble([BI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#highNibble([BI)I:0") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#highNibble([BI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#highNibble([BI)I:0") "pitfall.PitByteSignedLoadKt#highNibble([BI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteSignedLoadKt#highNibble([BI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteSignedLoadKt#isNegative([BI)Z"

achates_tv_active_leaf "active:pitfall.PitByteSignedLoadKt#isNegative([BI)Z:0" ["pitfall.PitByteSignedLoadKt#isNegative([BI)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#isNegative([BI)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#isNegative([BI)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#isNegative([BI)Z:0") "pitfall.PitByteSignedLoadKt#isNegative([BI)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteSignedLoadKt#isNegative([BI)Z") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#isNegative([BI)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#isNegative([BI)Z:0") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#isNegative([BI)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#isNegative([BI)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteSignedLoadKt#isNegative([BI)Z" (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#isNegative([BI)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteSignedLoadKt#isNegative([BI)Z" (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#isNegative([BI)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteSignedLoadKt#isNegative([BI)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteSignedLoadKt#isNegative([BI)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteSignedLoadKt#isNegative([BI)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#isNegative([BI)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#isNegative([BI)Z:0") "pitfall.PitByteSignedLoadKt#isNegative([BI)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#isNegative([BI)Z:0") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#isNegative([BI)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#isNegative([BI)Z:0") "pitfall.PitByteSignedLoadKt#isNegative([BI)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitByteSignedLoadKt#isNegative([BI)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteSignedLoadKt#loadAt([BI)I"

achates_tv_active_leaf "active:pitfall.PitByteSignedLoadKt#loadAt([BI)I:0" ["pitfall.PitByteSignedLoadKt#loadAt([BI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#loadAt([BI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#loadAt([BI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#loadAt([BI)I:0") "pitfall.PitByteSignedLoadKt#loadAt([BI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteSignedLoadKt#loadAt([BI)I") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#loadAt([BI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#loadAt([BI)I:0") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#loadAt([BI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#loadAt([BI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteSignedLoadKt#loadAt([BI)I" (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#loadAt([BI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteSignedLoadKt#loadAt([BI)I" (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#loadAt([BI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteSignedLoadKt#loadAt([BI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteSignedLoadKt#loadAt([BI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteSignedLoadKt#loadAt([BI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#loadAt([BI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#loadAt([BI)I:0") "pitfall.PitByteSignedLoadKt#loadAt([BI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#loadAt([BI)I:0") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#loadAt([BI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#loadAt([BI)I:0") "pitfall.PitByteSignedLoadKt#loadAt([BI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteSignedLoadKt#loadAt([BI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteSignedLoadKt#maxSigned([B)I"

achates_tv_active_leaf "active:pitfall.PitByteSignedLoadKt#maxSigned([B)I:0" ["pitfall.PitByteSignedLoadKt#maxSigned([B)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#maxSigned([B)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#maxSigned([B)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#maxSigned([B)I:0") "pitfall.PitByteSignedLoadKt#maxSigned([B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteSignedLoadKt#maxSigned([B)I") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#maxSigned([B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#maxSigned([B)I:0") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#maxSigned([B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#maxSigned([B)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteSignedLoadKt#maxSigned([B)I" (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#maxSigned([B)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteSignedLoadKt#maxSigned([B)I" (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#maxSigned([B)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteSignedLoadKt#maxSigned([B)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteSignedLoadKt#maxSigned([B)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteSignedLoadKt#maxSigned([B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#maxSigned([B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#maxSigned([B)I:0") "pitfall.PitByteSignedLoadKt#maxSigned([B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#maxSigned([B)I:0") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#maxSigned([B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#maxSigned([B)I:0") "pitfall.PitByteSignedLoadKt#maxSigned([B)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteSignedLoadKt#maxSigned([B)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteSignedLoadKt#shiftRight([BI)I"

achates_tv_active_leaf "active:pitfall.PitByteSignedLoadKt#shiftRight([BI)I:0" ["pitfall.PitByteSignedLoadKt#shiftRight([BI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#shiftRight([BI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#shiftRight([BI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#shiftRight([BI)I:0") "pitfall.PitByteSignedLoadKt#shiftRight([BI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteSignedLoadKt#shiftRight([BI)I") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#shiftRight([BI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#shiftRight([BI)I:0") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#shiftRight([BI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#shiftRight([BI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteSignedLoadKt#shiftRight([BI)I" (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#shiftRight([BI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteSignedLoadKt#shiftRight([BI)I" (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#shiftRight([BI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteSignedLoadKt#shiftRight([BI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteSignedLoadKt#shiftRight([BI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteSignedLoadKt#shiftRight([BI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#shiftRight([BI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#shiftRight([BI)I:0") "pitfall.PitByteSignedLoadKt#shiftRight([BI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#shiftRight([BI)I:0") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#shiftRight([BI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#shiftRight([BI)I:0") "pitfall.PitByteSignedLoadKt#shiftRight([BI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteSignedLoadKt#shiftRight([BI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteSignedLoadKt#sumSigned([B)I"

achates_tv_active_leaf "active:pitfall.PitByteSignedLoadKt#sumSigned([B)I:0" ["pitfall.PitByteSignedLoadKt#sumSigned([B)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#sumSigned([B)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#sumSigned([B)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#sumSigned([B)I:0") "pitfall.PitByteSignedLoadKt#sumSigned([B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteSignedLoadKt#sumSigned([B)I") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#sumSigned([B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#sumSigned([B)I:0") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#sumSigned([B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#sumSigned([B)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteSignedLoadKt#sumSigned([B)I" (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#sumSigned([B)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteSignedLoadKt#sumSigned([B)I" (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#sumSigned([B)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteSignedLoadKt#sumSigned([B)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteSignedLoadKt#sumSigned([B)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteSignedLoadKt#sumSigned([B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#sumSigned([B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#sumSigned([B)I:0") "pitfall.PitByteSignedLoadKt#sumSigned([B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#sumSigned([B)I:0") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#sumSigned([B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#sumSigned([B)I:0") "pitfall.PitByteSignedLoadKt#sumSigned([B)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteSignedLoadKt#sumSigned([B)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteSignedLoadKt#toLong([BI)J"

achates_tv_active_leaf "active:pitfall.PitByteSignedLoadKt#toLong([BI)J:0" ["pitfall.PitByteSignedLoadKt#toLong([BI)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#toLong([BI)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#toLong([BI)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#toLong([BI)J:0") "pitfall.PitByteSignedLoadKt#toLong([BI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteSignedLoadKt#toLong([BI)J") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#toLong([BI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#toLong([BI)J:0") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#toLong([BI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#toLong([BI)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteSignedLoadKt#toLong([BI)J" (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#toLong([BI)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteSignedLoadKt#toLong([BI)J" (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#toLong([BI)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteSignedLoadKt#toLong([BI)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteSignedLoadKt#toLong([BI)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteSignedLoadKt#toLong([BI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#toLong([BI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#toLong([BI)J:0") "pitfall.PitByteSignedLoadKt#toLong([BI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#toLong([BI)J:0") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#toLong([BI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#toLong([BI)J:0") "pitfall.PitByteSignedLoadKt#toLong([BI)J"

achates_tv_words _root_.Ir.doc "pitfall.PitByteSignedLoadKt#toLong([BI)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteSignedLoadKt#toLongUnsigned([BI)J"

achates_tv_active_leaf "active:pitfall.PitByteSignedLoadKt#toLongUnsigned([BI)J:0" ["pitfall.PitByteSignedLoadKt#toLongUnsigned([BI)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#toLongUnsigned([BI)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#toLongUnsigned([BI)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#toLongUnsigned([BI)J:0") "pitfall.PitByteSignedLoadKt#toLongUnsigned([BI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteSignedLoadKt#toLongUnsigned([BI)J") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#toLongUnsigned([BI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#toLongUnsigned([BI)J:0") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#toLongUnsigned([BI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#toLongUnsigned([BI)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteSignedLoadKt#toLongUnsigned([BI)J" (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#toLongUnsigned([BI)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteSignedLoadKt#toLongUnsigned([BI)J" (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#toLongUnsigned([BI)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteSignedLoadKt#toLongUnsigned([BI)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteSignedLoadKt#toLongUnsigned([BI)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteSignedLoadKt#toLongUnsigned([BI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#toLongUnsigned([BI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#toLongUnsigned([BI)J:0") "pitfall.PitByteSignedLoadKt#toLongUnsigned([BI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#toLongUnsigned([BI)J:0") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#toLongUnsigned([BI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#toLongUnsigned([BI)J:0") "pitfall.PitByteSignedLoadKt#toLongUnsigned([BI)J"

achates_tv_words _root_.Ir.doc "pitfall.PitByteSignedLoadKt#toLongUnsigned([BI)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteSignedLoadKt#unsignedAt([BI)I"

achates_tv_active_leaf "active:pitfall.PitByteSignedLoadKt#unsignedAt([BI)I:0" ["pitfall.PitByteSignedLoadKt#unsignedAt([BI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#unsignedAt([BI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#unsignedAt([BI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#unsignedAt([BI)I:0") "pitfall.PitByteSignedLoadKt#unsignedAt([BI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteSignedLoadKt#unsignedAt([BI)I") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#unsignedAt([BI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#unsignedAt([BI)I:0") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#unsignedAt([BI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#unsignedAt([BI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteSignedLoadKt#unsignedAt([BI)I" (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#unsignedAt([BI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteSignedLoadKt#unsignedAt([BI)I" (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#unsignedAt([BI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteSignedLoadKt#unsignedAt([BI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteSignedLoadKt#unsignedAt([BI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteSignedLoadKt#unsignedAt([BI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#unsignedAt([BI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#unsignedAt([BI)I:0") "pitfall.PitByteSignedLoadKt#unsignedAt([BI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#unsignedAt([BI)I:0") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#unsignedAt([BI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#unsignedAt([BI)I:0") "pitfall.PitByteSignedLoadKt#unsignedAt([BI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteSignedLoadKt#unsignedAt([BI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteSignedLoadKt#ushiftMasked([BI)I"

achates_tv_active_leaf "active:pitfall.PitByteSignedLoadKt#ushiftMasked([BI)I:0" ["pitfall.PitByteSignedLoadKt#ushiftMasked([BI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#ushiftMasked([BI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#ushiftMasked([BI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#ushiftMasked([BI)I:0") "pitfall.PitByteSignedLoadKt#ushiftMasked([BI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteSignedLoadKt#ushiftMasked([BI)I") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#ushiftMasked([BI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#ushiftMasked([BI)I:0") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#ushiftMasked([BI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#ushiftMasked([BI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteSignedLoadKt#ushiftMasked([BI)I" (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#ushiftMasked([BI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteSignedLoadKt#ushiftMasked([BI)I" (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#ushiftMasked([BI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteSignedLoadKt#ushiftMasked([BI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteSignedLoadKt#ushiftMasked([BI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteSignedLoadKt#ushiftMasked([BI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#ushiftMasked([BI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#ushiftMasked([BI)I:0") "pitfall.PitByteSignedLoadKt#ushiftMasked([BI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#ushiftMasked([BI)I:0") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#ushiftMasked([BI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#ushiftMasked([BI)I:0") "pitfall.PitByteSignedLoadKt#ushiftMasked([BI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteSignedLoadKt#ushiftMasked([BI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteSignedLoadKt#ushiftRight([BI)I"

achates_tv_active_leaf "active:pitfall.PitByteSignedLoadKt#ushiftRight([BI)I:0" ["pitfall.PitByteSignedLoadKt#ushiftRight([BI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#ushiftRight([BI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#ushiftRight([BI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#ushiftRight([BI)I:0") "pitfall.PitByteSignedLoadKt#ushiftRight([BI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteSignedLoadKt#ushiftRight([BI)I") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#ushiftRight([BI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#ushiftRight([BI)I:0") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#ushiftRight([BI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#ushiftRight([BI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteSignedLoadKt#ushiftRight([BI)I" (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#ushiftRight([BI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteSignedLoadKt#ushiftRight([BI)I" (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#ushiftRight([BI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteSignedLoadKt#ushiftRight([BI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteSignedLoadKt#ushiftRight([BI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteSignedLoadKt#ushiftRight([BI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#ushiftRight([BI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#ushiftRight([BI)I:0") "pitfall.PitByteSignedLoadKt#ushiftRight([BI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#ushiftRight([BI)I:0") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#ushiftRight([BI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteSignedLoadKt#ushiftRight([BI)I:0") "pitfall.PitByteSignedLoadKt#ushiftRight([BI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteSignedLoadKt#ushiftRight([BI)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoadKt.maxSigned.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoadKt.maxSigned.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoadKt.maxSigned.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoadKt.maxSigned.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoadKt.maxSigned.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoadKt.maxSigned.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoadKt.maxSigned.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoadKt.maxSigned.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoadKt.maxSigned.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoadKt.maxSigned.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoadKt.maxSigned.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoadKt.maxSigned.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoadKt.maxSigned.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoadKt.maxSigned.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoadKt.maxSigned.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoadKt.maxSigned.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoadKt.maxSigned.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoadKt.maxSigned.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoadKt.maxSigned.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoadKt.maxSigned.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoadKt.sumSigned.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitByteSignedLoadKt.sumSigned.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteSignedLoadKt.sumSigned.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteSignedLoadKt#highNibble([BI)I" _root_.pitfall.PitByteSignedLoadKt.highNibble

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteSignedLoadKt#isNegative([BI)Z" _root_.pitfall.PitByteSignedLoadKt.isNegative

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteSignedLoadKt#loadAt([BI)I" _root_.pitfall.PitByteSignedLoadKt.loadAt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteSignedLoadKt#maxSigned([B)I" _root_.pitfall.PitByteSignedLoadKt.maxSigned

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteSignedLoadKt#shiftRight([BI)I" _root_.pitfall.PitByteSignedLoadKt.shiftRight

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteSignedLoadKt#sumSigned([B)I" _root_.pitfall.PitByteSignedLoadKt.sumSigned

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteSignedLoadKt#toLong([BI)J" _root_.pitfall.PitByteSignedLoadKt.toLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteSignedLoadKt#toLongUnsigned([BI)J" _root_.pitfall.PitByteSignedLoadKt.toLongUnsigned

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteSignedLoadKt#unsignedAt([BI)I" _root_.pitfall.PitByteSignedLoadKt.unsignedAt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteSignedLoadKt#ushiftMasked([BI)I" _root_.pitfall.PitByteSignedLoadKt.ushiftMasked

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteSignedLoadKt#ushiftRight([BI)I" _root_.pitfall.PitByteSignedLoadKt.ushiftRight

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoadKt#highNibble([BI)I" _root_.pitfall.PitByteSignedLoadKt.highNibble _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoadKt#highNibble([BI)I" _root_.pitfall.PitByteSignedLoadKt.highNibble _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteSignedLoadKt#highNibble([BI)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,op.ishr,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitByteSignedLoadKt.highNibble.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteSignedLoadKt#highNibble([BI)I" _root_.pitfall.PitByteSignedLoadKt.highNibble [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoadKt#isNegative([BI)Z" _root_.pitfall.PitByteSignedLoadKt.isNegative _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoadKt#isNegative([BI)Z" _root_.pitfall.PitByteSignedLoadKt.isNegative _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteSignedLoadKt#isNegative([BI)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.toBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.B,type.I,type.Z,type.arr
-- tv-covered: yes
theorem pitfall.PitByteSignedLoadKt.isNegative.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteSignedLoadKt#isNegative([BI)Z" _root_.pitfall.PitByteSignedLoadKt.isNegative [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoadKt#loadAt([BI)I" _root_.pitfall.PitByteSignedLoadKt.loadAt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoadKt#loadAt([BI)I" _root_.pitfall.PitByteSignedLoadKt.loadAt _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteSignedLoadKt#loadAt([BI)I"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitByteSignedLoadKt.loadAt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteSignedLoadKt#loadAt([BI)I" _root_.pitfall.PitByteSignedLoadKt.loadAt [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoadKt#maxSigned([B)I" _root_.pitfall.PitByteSignedLoadKt.maxSigned _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoadKt#maxSigned([B)I" _root_.pitfall.PitByteSignedLoadKt.maxSigned _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteSignedLoadKt#maxSigned([B)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitByteSignedLoadKt.maxSigned.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteSignedLoadKt#maxSigned([B)I" _root_.pitfall.PitByteSignedLoadKt.maxSigned [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoadKt#shiftRight([BI)I" _root_.pitfall.PitByteSignedLoadKt.shiftRight _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoadKt#shiftRight([BI)I" _root_.pitfall.PitByteSignedLoadKt.shiftRight _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteSignedLoadKt#shiftRight([BI)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishr,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitByteSignedLoadKt.shiftRight.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteSignedLoadKt#shiftRight([BI)I" _root_.pitfall.PitByteSignedLoadKt.shiftRight [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoadKt#sumSigned([B)I" _root_.pitfall.PitByteSignedLoadKt.sumSigned _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoadKt#sumSigned([B)I" _root_.pitfall.PitByteSignedLoadKt.sumSigned _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteSignedLoadKt#sumSigned([B)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitByteSignedLoadKt.sumSigned.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteSignedLoadKt#sumSigned([B)I" _root_.pitfall.PitByteSignedLoadKt.sumSigned [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoadKt#toLong([BI)J" _root_.pitfall.PitByteSignedLoadKt.toLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoadKt#toLong([BI)J" _root_.pitfall.PitByteSignedLoadKt.toLong _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteSignedLoadKt#toLong([BI)J"
-- tv-kinds: expr.conv,expr.load,op.i2l,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.J,type.arr
-- tv-covered: yes
theorem pitfall.PitByteSignedLoadKt.toLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteSignedLoadKt#toLong([BI)J" _root_.pitfall.PitByteSignedLoadKt.toLong [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoadKt#toLongUnsigned([BI)J" _root_.pitfall.PitByteSignedLoadKt.toLongUnsigned _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoadKt#toLongUnsigned([BI)J" _root_.pitfall.PitByteSignedLoadKt.toLongUnsigned _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteSignedLoadKt#toLongUnsigned([BI)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.land,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.J,type.arr
-- tv-covered: yes
theorem pitfall.PitByteSignedLoadKt.toLongUnsigned.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteSignedLoadKt#toLongUnsigned([BI)J" _root_.pitfall.PitByteSignedLoadKt.toLongUnsigned [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoadKt#unsignedAt([BI)I" _root_.pitfall.PitByteSignedLoadKt.unsignedAt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoadKt#unsignedAt([BI)I" _root_.pitfall.PitByteSignedLoadKt.unsignedAt _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteSignedLoadKt#unsignedAt([BI)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitByteSignedLoadKt.unsignedAt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteSignedLoadKt#unsignedAt([BI)I" _root_.pitfall.PitByteSignedLoadKt.unsignedAt [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoadKt#ushiftMasked([BI)I" _root_.pitfall.PitByteSignedLoadKt.ushiftMasked _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoadKt#ushiftMasked([BI)I" _root_.pitfall.PitByteSignedLoadKt.ushiftMasked _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteSignedLoadKt#ushiftMasked([BI)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,op.iushr,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitByteSignedLoadKt.ushiftMasked.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteSignedLoadKt#ushiftMasked([BI)I" _root_.pitfall.PitByteSignedLoadKt.ushiftMasked [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoadKt#ushiftRight([BI)I" _root_.pitfall.PitByteSignedLoadKt.ushiftRight _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteSignedLoadKt#ushiftRight([BI)I" _root_.pitfall.PitByteSignedLoadKt.ushiftRight _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteSignedLoadKt#ushiftRight([BI)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iushr,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitByteSignedLoadKt.ushiftRight.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteSignedLoadKt#ushiftRight([BI)I" _root_.pitfall.PitByteSignedLoadKt.ushiftRight [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
