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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortSignedLoad#highByte([SI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortSignedLoad#isNegative([SI)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortSignedLoad#loadAt([SI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortSignedLoad#minSigned([S)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortSignedLoad#sumSigned([S)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortSignedLoad#toLong([SI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortSignedLoad#toLongUnsigned([SI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortSignedLoad#unsignedAt([SI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortSignedLoad#ushiftMasked([SI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortSignedLoad#ushiftRight([SI)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortSignedLoad#highByte([SI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortSignedLoad#isNegative([SI)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortSignedLoad#loadAt([SI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortSignedLoad#minSigned([S)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortSignedLoad#sumSigned([S)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortSignedLoad#toLong([SI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortSignedLoad#toLongUnsigned([SI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortSignedLoad#unsignedAt([SI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortSignedLoad#ushiftMasked([SI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortSignedLoad#ushiftRight([SI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortSignedLoad#highByte([SI)I"

achates_tv_active_leaf "active:pitfall.PitShortSignedLoad#highByte([SI)I:0" ["pitfall.PitShortSignedLoad#highByte([SI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortSignedLoad#highByte([SI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortSignedLoad#highByte([SI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortSignedLoad#highByte([SI)I:0") "pitfall.PitShortSignedLoad#highByte([SI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortSignedLoad#highByte([SI)I") (achates_tv_active% "active:pitfall.PitShortSignedLoad#highByte([SI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#highByte([SI)I:0") (achates_tv_active% "active:pitfall.PitShortSignedLoad#highByte([SI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#highByte([SI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortSignedLoad#highByte([SI)I" (achates_tv_active% "active:pitfall.PitShortSignedLoad#highByte([SI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortSignedLoad#highByte([SI)I" (achates_tv_active% "active:pitfall.PitShortSignedLoad#highByte([SI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortSignedLoad#highByte([SI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortSignedLoad#highByte([SI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortSignedLoad#highByte([SI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#highByte([SI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#highByte([SI)I:0") "pitfall.PitShortSignedLoad#highByte([SI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#highByte([SI)I:0") (achates_tv_active% "active:pitfall.PitShortSignedLoad#highByte([SI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#highByte([SI)I:0") "pitfall.PitShortSignedLoad#highByte([SI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShortSignedLoad#highByte([SI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortSignedLoad#isNegative([SI)Z"

achates_tv_active_leaf "active:pitfall.PitShortSignedLoad#isNegative([SI)Z:0" ["pitfall.PitShortSignedLoad#isNegative([SI)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortSignedLoad#isNegative([SI)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortSignedLoad#isNegative([SI)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortSignedLoad#isNegative([SI)Z:0") "pitfall.PitShortSignedLoad#isNegative([SI)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortSignedLoad#isNegative([SI)Z") (achates_tv_active% "active:pitfall.PitShortSignedLoad#isNegative([SI)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#isNegative([SI)Z:0") (achates_tv_active% "active:pitfall.PitShortSignedLoad#isNegative([SI)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#isNegative([SI)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortSignedLoad#isNegative([SI)Z" (achates_tv_active% "active:pitfall.PitShortSignedLoad#isNegative([SI)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortSignedLoad#isNegative([SI)Z" (achates_tv_active% "active:pitfall.PitShortSignedLoad#isNegative([SI)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortSignedLoad#isNegative([SI)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortSignedLoad#isNegative([SI)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortSignedLoad#isNegative([SI)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#isNegative([SI)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#isNegative([SI)Z:0") "pitfall.PitShortSignedLoad#isNegative([SI)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#isNegative([SI)Z:0") (achates_tv_active% "active:pitfall.PitShortSignedLoad#isNegative([SI)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#isNegative([SI)Z:0") "pitfall.PitShortSignedLoad#isNegative([SI)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitShortSignedLoad#isNegative([SI)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortSignedLoad#loadAt([SI)I"

achates_tv_active_leaf "active:pitfall.PitShortSignedLoad#loadAt([SI)I:0" ["pitfall.PitShortSignedLoad#loadAt([SI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortSignedLoad#loadAt([SI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortSignedLoad#loadAt([SI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortSignedLoad#loadAt([SI)I:0") "pitfall.PitShortSignedLoad#loadAt([SI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortSignedLoad#loadAt([SI)I") (achates_tv_active% "active:pitfall.PitShortSignedLoad#loadAt([SI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#loadAt([SI)I:0") (achates_tv_active% "active:pitfall.PitShortSignedLoad#loadAt([SI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#loadAt([SI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortSignedLoad#loadAt([SI)I" (achates_tv_active% "active:pitfall.PitShortSignedLoad#loadAt([SI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortSignedLoad#loadAt([SI)I" (achates_tv_active% "active:pitfall.PitShortSignedLoad#loadAt([SI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortSignedLoad#loadAt([SI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortSignedLoad#loadAt([SI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortSignedLoad#loadAt([SI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#loadAt([SI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#loadAt([SI)I:0") "pitfall.PitShortSignedLoad#loadAt([SI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#loadAt([SI)I:0") (achates_tv_active% "active:pitfall.PitShortSignedLoad#loadAt([SI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#loadAt([SI)I:0") "pitfall.PitShortSignedLoad#loadAt([SI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShortSignedLoad#loadAt([SI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortSignedLoad#minSigned([S)I"

achates_tv_active_leaf "active:pitfall.PitShortSignedLoad#minSigned([S)I:0" ["pitfall.PitShortSignedLoad#minSigned([S)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortSignedLoad#minSigned([S)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortSignedLoad#minSigned([S)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortSignedLoad#minSigned([S)I:0") "pitfall.PitShortSignedLoad#minSigned([S)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortSignedLoad#minSigned([S)I") (achates_tv_active% "active:pitfall.PitShortSignedLoad#minSigned([S)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#minSigned([S)I:0") (achates_tv_active% "active:pitfall.PitShortSignedLoad#minSigned([S)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#minSigned([S)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortSignedLoad#minSigned([S)I" (achates_tv_active% "active:pitfall.PitShortSignedLoad#minSigned([S)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortSignedLoad#minSigned([S)I" (achates_tv_active% "active:pitfall.PitShortSignedLoad#minSigned([S)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortSignedLoad#minSigned([S)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortSignedLoad#minSigned([S)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortSignedLoad#minSigned([S)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#minSigned([S)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#minSigned([S)I:0") "pitfall.PitShortSignedLoad#minSigned([S)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#minSigned([S)I:0") (achates_tv_active% "active:pitfall.PitShortSignedLoad#minSigned([S)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#minSigned([S)I:0") "pitfall.PitShortSignedLoad#minSigned([S)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShortSignedLoad#minSigned([S)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortSignedLoad#sumSigned([S)I"

achates_tv_active_leaf "active:pitfall.PitShortSignedLoad#sumSigned([S)I:0" ["pitfall.PitShortSignedLoad#sumSigned([S)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortSignedLoad#sumSigned([S)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortSignedLoad#sumSigned([S)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortSignedLoad#sumSigned([S)I:0") "pitfall.PitShortSignedLoad#sumSigned([S)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortSignedLoad#sumSigned([S)I") (achates_tv_active% "active:pitfall.PitShortSignedLoad#sumSigned([S)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#sumSigned([S)I:0") (achates_tv_active% "active:pitfall.PitShortSignedLoad#sumSigned([S)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#sumSigned([S)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortSignedLoad#sumSigned([S)I" (achates_tv_active% "active:pitfall.PitShortSignedLoad#sumSigned([S)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortSignedLoad#sumSigned([S)I" (achates_tv_active% "active:pitfall.PitShortSignedLoad#sumSigned([S)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortSignedLoad#sumSigned([S)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortSignedLoad#sumSigned([S)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortSignedLoad#sumSigned([S)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#sumSigned([S)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#sumSigned([S)I:0") "pitfall.PitShortSignedLoad#sumSigned([S)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#sumSigned([S)I:0") (achates_tv_active% "active:pitfall.PitShortSignedLoad#sumSigned([S)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#sumSigned([S)I:0") "pitfall.PitShortSignedLoad#sumSigned([S)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShortSignedLoad#sumSigned([S)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortSignedLoad#toLong([SI)J"

achates_tv_active_leaf "active:pitfall.PitShortSignedLoad#toLong([SI)J:0" ["pitfall.PitShortSignedLoad#toLong([SI)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortSignedLoad#toLong([SI)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortSignedLoad#toLong([SI)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortSignedLoad#toLong([SI)J:0") "pitfall.PitShortSignedLoad#toLong([SI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortSignedLoad#toLong([SI)J") (achates_tv_active% "active:pitfall.PitShortSignedLoad#toLong([SI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#toLong([SI)J:0") (achates_tv_active% "active:pitfall.PitShortSignedLoad#toLong([SI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#toLong([SI)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortSignedLoad#toLong([SI)J" (achates_tv_active% "active:pitfall.PitShortSignedLoad#toLong([SI)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortSignedLoad#toLong([SI)J" (achates_tv_active% "active:pitfall.PitShortSignedLoad#toLong([SI)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortSignedLoad#toLong([SI)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortSignedLoad#toLong([SI)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortSignedLoad#toLong([SI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#toLong([SI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#toLong([SI)J:0") "pitfall.PitShortSignedLoad#toLong([SI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#toLong([SI)J:0") (achates_tv_active% "active:pitfall.PitShortSignedLoad#toLong([SI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#toLong([SI)J:0") "pitfall.PitShortSignedLoad#toLong([SI)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShortSignedLoad#toLong([SI)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortSignedLoad#toLongUnsigned([SI)J"

achates_tv_active_leaf "active:pitfall.PitShortSignedLoad#toLongUnsigned([SI)J:0" ["pitfall.PitShortSignedLoad#toLongUnsigned([SI)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortSignedLoad#toLongUnsigned([SI)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortSignedLoad#toLongUnsigned([SI)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortSignedLoad#toLongUnsigned([SI)J:0") "pitfall.PitShortSignedLoad#toLongUnsigned([SI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortSignedLoad#toLongUnsigned([SI)J") (achates_tv_active% "active:pitfall.PitShortSignedLoad#toLongUnsigned([SI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#toLongUnsigned([SI)J:0") (achates_tv_active% "active:pitfall.PitShortSignedLoad#toLongUnsigned([SI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#toLongUnsigned([SI)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortSignedLoad#toLongUnsigned([SI)J" (achates_tv_active% "active:pitfall.PitShortSignedLoad#toLongUnsigned([SI)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortSignedLoad#toLongUnsigned([SI)J" (achates_tv_active% "active:pitfall.PitShortSignedLoad#toLongUnsigned([SI)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortSignedLoad#toLongUnsigned([SI)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortSignedLoad#toLongUnsigned([SI)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortSignedLoad#toLongUnsigned([SI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#toLongUnsigned([SI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#toLongUnsigned([SI)J:0") "pitfall.PitShortSignedLoad#toLongUnsigned([SI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#toLongUnsigned([SI)J:0") (achates_tv_active% "active:pitfall.PitShortSignedLoad#toLongUnsigned([SI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#toLongUnsigned([SI)J:0") "pitfall.PitShortSignedLoad#toLongUnsigned([SI)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShortSignedLoad#toLongUnsigned([SI)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortSignedLoad#unsignedAt([SI)I"

achates_tv_active_leaf "active:pitfall.PitShortSignedLoad#unsignedAt([SI)I:0" ["pitfall.PitShortSignedLoad#unsignedAt([SI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortSignedLoad#unsignedAt([SI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortSignedLoad#unsignedAt([SI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortSignedLoad#unsignedAt([SI)I:0") "pitfall.PitShortSignedLoad#unsignedAt([SI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortSignedLoad#unsignedAt([SI)I") (achates_tv_active% "active:pitfall.PitShortSignedLoad#unsignedAt([SI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#unsignedAt([SI)I:0") (achates_tv_active% "active:pitfall.PitShortSignedLoad#unsignedAt([SI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#unsignedAt([SI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortSignedLoad#unsignedAt([SI)I" (achates_tv_active% "active:pitfall.PitShortSignedLoad#unsignedAt([SI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortSignedLoad#unsignedAt([SI)I" (achates_tv_active% "active:pitfall.PitShortSignedLoad#unsignedAt([SI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortSignedLoad#unsignedAt([SI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortSignedLoad#unsignedAt([SI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortSignedLoad#unsignedAt([SI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#unsignedAt([SI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#unsignedAt([SI)I:0") "pitfall.PitShortSignedLoad#unsignedAt([SI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#unsignedAt([SI)I:0") (achates_tv_active% "active:pitfall.PitShortSignedLoad#unsignedAt([SI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#unsignedAt([SI)I:0") "pitfall.PitShortSignedLoad#unsignedAt([SI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShortSignedLoad#unsignedAt([SI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortSignedLoad#ushiftMasked([SI)I"

achates_tv_active_leaf "active:pitfall.PitShortSignedLoad#ushiftMasked([SI)I:0" ["pitfall.PitShortSignedLoad#ushiftMasked([SI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortSignedLoad#ushiftMasked([SI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortSignedLoad#ushiftMasked([SI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortSignedLoad#ushiftMasked([SI)I:0") "pitfall.PitShortSignedLoad#ushiftMasked([SI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortSignedLoad#ushiftMasked([SI)I") (achates_tv_active% "active:pitfall.PitShortSignedLoad#ushiftMasked([SI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#ushiftMasked([SI)I:0") (achates_tv_active% "active:pitfall.PitShortSignedLoad#ushiftMasked([SI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#ushiftMasked([SI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortSignedLoad#ushiftMasked([SI)I" (achates_tv_active% "active:pitfall.PitShortSignedLoad#ushiftMasked([SI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortSignedLoad#ushiftMasked([SI)I" (achates_tv_active% "active:pitfall.PitShortSignedLoad#ushiftMasked([SI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortSignedLoad#ushiftMasked([SI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortSignedLoad#ushiftMasked([SI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortSignedLoad#ushiftMasked([SI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#ushiftMasked([SI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#ushiftMasked([SI)I:0") "pitfall.PitShortSignedLoad#ushiftMasked([SI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#ushiftMasked([SI)I:0") (achates_tv_active% "active:pitfall.PitShortSignedLoad#ushiftMasked([SI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#ushiftMasked([SI)I:0") "pitfall.PitShortSignedLoad#ushiftMasked([SI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShortSignedLoad#ushiftMasked([SI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortSignedLoad#ushiftRight([SI)I"

achates_tv_active_leaf "active:pitfall.PitShortSignedLoad#ushiftRight([SI)I:0" ["pitfall.PitShortSignedLoad#ushiftRight([SI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortSignedLoad#ushiftRight([SI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortSignedLoad#ushiftRight([SI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortSignedLoad#ushiftRight([SI)I:0") "pitfall.PitShortSignedLoad#ushiftRight([SI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortSignedLoad#ushiftRight([SI)I") (achates_tv_active% "active:pitfall.PitShortSignedLoad#ushiftRight([SI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#ushiftRight([SI)I:0") (achates_tv_active% "active:pitfall.PitShortSignedLoad#ushiftRight([SI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#ushiftRight([SI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortSignedLoad#ushiftRight([SI)I" (achates_tv_active% "active:pitfall.PitShortSignedLoad#ushiftRight([SI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortSignedLoad#ushiftRight([SI)I" (achates_tv_active% "active:pitfall.PitShortSignedLoad#ushiftRight([SI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortSignedLoad#ushiftRight([SI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortSignedLoad#ushiftRight([SI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortSignedLoad#ushiftRight([SI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#ushiftRight([SI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#ushiftRight([SI)I:0") "pitfall.PitShortSignedLoad#ushiftRight([SI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#ushiftRight([SI)I:0") (achates_tv_active% "active:pitfall.PitShortSignedLoad#ushiftRight([SI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortSignedLoad#ushiftRight([SI)I:0") "pitfall.PitShortSignedLoad#ushiftRight([SI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShortSignedLoad#ushiftRight([SI)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitShortSignedLoad.minSigned.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitShortSignedLoad.minSigned.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitShortSignedLoad.minSigned.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitShortSignedLoad.minSigned.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitShortSignedLoad.minSigned.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitShortSignedLoad.minSigned.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitShortSignedLoad.minSigned.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitShortSignedLoad.minSigned.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitShortSignedLoad.minSigned.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitShortSignedLoad.minSigned.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitShortSignedLoad.minSigned.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitShortSignedLoad.minSigned.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitShortSignedLoad.minSigned.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitShortSignedLoad.minSigned.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitShortSignedLoad.minSigned.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitShortSignedLoad.minSigned.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitShortSignedLoad.minSigned.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitShortSignedLoad.minSigned.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitShortSignedLoad.minSigned.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitShortSignedLoad.minSigned.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitShortSignedLoad.sumSigned.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitShortSignedLoad.sumSigned.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitShortSignedLoad.sumSigned.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortSignedLoad#highByte([SI)I" _root_.pitfall.PitShortSignedLoad.highByte

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortSignedLoad#isNegative([SI)Z" _root_.pitfall.PitShortSignedLoad.isNegative

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortSignedLoad#loadAt([SI)I" _root_.pitfall.PitShortSignedLoad.loadAt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortSignedLoad#minSigned([S)I" _root_.pitfall.PitShortSignedLoad.minSigned

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortSignedLoad#sumSigned([S)I" _root_.pitfall.PitShortSignedLoad.sumSigned

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortSignedLoad#toLong([SI)J" _root_.pitfall.PitShortSignedLoad.toLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortSignedLoad#toLongUnsigned([SI)J" _root_.pitfall.PitShortSignedLoad.toLongUnsigned

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortSignedLoad#unsignedAt([SI)I" _root_.pitfall.PitShortSignedLoad.unsignedAt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortSignedLoad#ushiftMasked([SI)I" _root_.pitfall.PitShortSignedLoad.ushiftMasked

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortSignedLoad#ushiftRight([SI)I" _root_.pitfall.PitShortSignedLoad.ushiftRight

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortSignedLoad#highByte([SI)I" _root_.pitfall.PitShortSignedLoad.highByte _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortSignedLoad#highByte([SI)I" _root_.pitfall.PitShortSignedLoad.highByte _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitShortSignedLoad#highByte([SI)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,op.ishr,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.S,type.arr
-- tv-covered: yes
theorem pitfall.PitShortSignedLoad.highByte.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortSignedLoad#highByte([SI)I" _root_.pitfall.PitShortSignedLoad.highByte [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortSignedLoad#isNegative([SI)Z" _root_.pitfall.PitShortSignedLoad.isNegative _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortSignedLoad#isNegative([SI)Z" _root_.pitfall.PitShortSignedLoad.isNegative _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitShortSignedLoad#isNegative([SI)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.toBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.S,type.Z,type.arr
-- tv-covered: yes
theorem pitfall.PitShortSignedLoad.isNegative.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortSignedLoad#isNegative([SI)Z" _root_.pitfall.PitShortSignedLoad.isNegative [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortSignedLoad#loadAt([SI)I" _root_.pitfall.PitShortSignedLoad.loadAt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortSignedLoad#loadAt([SI)I" _root_.pitfall.PitShortSignedLoad.loadAt _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitShortSignedLoad#loadAt([SI)I"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.S,type.arr
-- tv-covered: yes
theorem pitfall.PitShortSignedLoad.loadAt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortSignedLoad#loadAt([SI)I" _root_.pitfall.PitShortSignedLoad.loadAt [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortSignedLoad#minSigned([S)I" _root_.pitfall.PitShortSignedLoad.minSigned _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortSignedLoad#minSigned([S)I" _root_.pitfall.PitShortSignedLoad.minSigned _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitShortSignedLoad#minSigned([S)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmplt,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.S,type.arr
-- tv-covered: yes
theorem pitfall.PitShortSignedLoad.minSigned.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortSignedLoad#minSigned([S)I" _root_.pitfall.PitShortSignedLoad.minSigned [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortSignedLoad#sumSigned([S)I" _root_.pitfall.PitShortSignedLoad.sumSigned _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortSignedLoad#sumSigned([S)I" _root_.pitfall.PitShortSignedLoad.sumSigned _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitShortSignedLoad#sumSigned([S)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.S,type.arr
-- tv-covered: yes
theorem pitfall.PitShortSignedLoad.sumSigned.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortSignedLoad#sumSigned([S)I" _root_.pitfall.PitShortSignedLoad.sumSigned [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortSignedLoad#toLong([SI)J" _root_.pitfall.PitShortSignedLoad.toLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortSignedLoad#toLong([SI)J" _root_.pitfall.PitShortSignedLoad.toLong _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitShortSignedLoad#toLong([SI)J"
-- tv-kinds: expr.conv,expr.load,op.i2l,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.S,type.arr
-- tv-covered: yes
theorem pitfall.PitShortSignedLoad.toLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortSignedLoad#toLong([SI)J" _root_.pitfall.PitShortSignedLoad.toLong [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortSignedLoad#toLongUnsigned([SI)J" _root_.pitfall.PitShortSignedLoad.toLongUnsigned _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortSignedLoad#toLongUnsigned([SI)J" _root_.pitfall.PitShortSignedLoad.toLongUnsigned _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitShortSignedLoad#toLongUnsigned([SI)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.land,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.S,type.arr
-- tv-covered: yes
theorem pitfall.PitShortSignedLoad.toLongUnsigned.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortSignedLoad#toLongUnsigned([SI)J" _root_.pitfall.PitShortSignedLoad.toLongUnsigned [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortSignedLoad#unsignedAt([SI)I" _root_.pitfall.PitShortSignedLoad.unsignedAt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortSignedLoad#unsignedAt([SI)I" _root_.pitfall.PitShortSignedLoad.unsignedAt _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitShortSignedLoad#unsignedAt([SI)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.S,type.arr
-- tv-covered: yes
theorem pitfall.PitShortSignedLoad.unsignedAt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortSignedLoad#unsignedAt([SI)I" _root_.pitfall.PitShortSignedLoad.unsignedAt [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortSignedLoad#ushiftMasked([SI)I" _root_.pitfall.PitShortSignedLoad.ushiftMasked _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortSignedLoad#ushiftMasked([SI)I" _root_.pitfall.PitShortSignedLoad.ushiftMasked _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitShortSignedLoad#ushiftMasked([SI)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,op.iushr,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.S,type.arr
-- tv-covered: yes
theorem pitfall.PitShortSignedLoad.ushiftMasked.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortSignedLoad#ushiftMasked([SI)I" _root_.pitfall.PitShortSignedLoad.ushiftMasked [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortSignedLoad#ushiftRight([SI)I" _root_.pitfall.PitShortSignedLoad.ushiftRight _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortSignedLoad#ushiftRight([SI)I" _root_.pitfall.PitShortSignedLoad.ushiftRight _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitShortSignedLoad#ushiftRight([SI)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iushr,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.S,type.arr
-- tv-covered: yes
theorem pitfall.PitShortSignedLoad.ushiftRight.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortSignedLoad#ushiftRight([SI)I" _root_.pitfall.PitShortSignedLoad.ushiftRight [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
