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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoChecksumLenKt#adlerInts([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoChecksumLenKt#adlerSigned([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoChecksumLenKt#crc32([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoChecksumLenKt#crc64([J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoChecksumLenKt#crcStep(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoChecksumLenKt#crcStepLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoChecksumLenKt#fletcherLongs([J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoChecksumLenKt#rollHash([I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoChecksumLenKt#adlerInts([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoChecksumLenKt#adlerSigned([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoChecksumLenKt#crc32([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoChecksumLenKt#crc64([J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoChecksumLenKt#crcStep(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoChecksumLenKt#crcStepLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoChecksumLenKt#fletcherLongs([J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoChecksumLenKt#rollHash([I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoChecksumLenKt#adlerInts([I)I"

achates_tv_active_leaf "active:tricky.AlgoChecksumLenKt#adlerInts([I)I:0" ["tricky.AlgoChecksumLenKt#adlerInts([I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoChecksumLenKt#adlerInts([I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoChecksumLenKt#adlerInts([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoChecksumLenKt#adlerInts([I)I:0") "tricky.AlgoChecksumLenKt#adlerInts([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoChecksumLenKt#adlerInts([I)I") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#adlerInts([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#adlerInts([I)I:0") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#adlerInts([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#adlerInts([I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoChecksumLenKt#adlerInts([I)I" (achates_tv_active% "active:tricky.AlgoChecksumLenKt#adlerInts([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoChecksumLenKt#adlerInts([I)I" (achates_tv_active% "active:tricky.AlgoChecksumLenKt#adlerInts([I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoChecksumLenKt#adlerInts([I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoChecksumLenKt#adlerInts([I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoChecksumLenKt#adlerInts([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#adlerInts([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#adlerInts([I)I:0") "tricky.AlgoChecksumLenKt#adlerInts([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#adlerInts([I)I:0") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#adlerInts([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#adlerInts([I)I:0") "tricky.AlgoChecksumLenKt#adlerInts([I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoChecksumLenKt#adlerInts([I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoChecksumLenKt#adlerSigned([I)I"

achates_tv_active_leaf "active:tricky.AlgoChecksumLenKt#adlerSigned([I)I:0" ["tricky.AlgoChecksumLenKt#adlerSigned([I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoChecksumLenKt#adlerSigned([I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoChecksumLenKt#adlerSigned([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoChecksumLenKt#adlerSigned([I)I:0") "tricky.AlgoChecksumLenKt#adlerSigned([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoChecksumLenKt#adlerSigned([I)I") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#adlerSigned([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#adlerSigned([I)I:0") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#adlerSigned([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#adlerSigned([I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoChecksumLenKt#adlerSigned([I)I" (achates_tv_active% "active:tricky.AlgoChecksumLenKt#adlerSigned([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoChecksumLenKt#adlerSigned([I)I" (achates_tv_active% "active:tricky.AlgoChecksumLenKt#adlerSigned([I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoChecksumLenKt#adlerSigned([I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoChecksumLenKt#adlerSigned([I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoChecksumLenKt#adlerSigned([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#adlerSigned([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#adlerSigned([I)I:0") "tricky.AlgoChecksumLenKt#adlerSigned([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#adlerSigned([I)I:0") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#adlerSigned([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#adlerSigned([I)I:0") "tricky.AlgoChecksumLenKt#adlerSigned([I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoChecksumLenKt#adlerSigned([I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoChecksumLenKt#crc32([I)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.AlgoChecksumLenKt#crc32([I)I" "tricky.AlgoChecksumLenKt#crcStep(II)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.AlgoChecksumLenKt#crc32([I)I" "tricky.AlgoChecksumLenKt#crc32([I)I" "tricky.AlgoChecksumLenKt#crcStep(II)I"

achates_tv_active_leaf "active:tricky.AlgoChecksumLenKt#crc32([I)I:0" ["tricky.AlgoChecksumLenKt#crc32([I)I", "tricky.AlgoChecksumLenKt#crcStep(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc32([I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc32([I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc32([I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc32([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc32([I)I:0") "tricky.AlgoChecksumLenKt#crc32([I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc32([I)I:0") "tricky.AlgoChecksumLenKt#crcStep(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoChecksumLenKt#crc32([I)I") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc32([I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoChecksumLenKt#crcStep(II)I") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc32([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc32([I)I:0") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc32([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc32([I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoChecksumLenKt#crc32([I)I" (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc32([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoChecksumLenKt#crc32([I)I" (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc32([I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoChecksumLenKt#crc32([I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoChecksumLenKt#crc32([I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoChecksumLenKt#crc32([I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoChecksumLenKt#crcStep(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc32([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc32([I)I:0") "tricky.AlgoChecksumLenKt#crc32([I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc32([I)I:0") "tricky.AlgoChecksumLenKt#crcStep(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc32([I)I:0") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc32([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc32([I)I:0") "tricky.AlgoChecksumLenKt#crc32([I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoChecksumLenKt#crc32([I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoChecksumLenKt#crc64([J)J"

achates_tv_activation_edge _root_.Ir.doc "tricky.AlgoChecksumLenKt#crc64([J)J" "tricky.AlgoChecksumLenKt#crcStepLong(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "tricky.AlgoChecksumLenKt#crc64([J)J" "tricky.AlgoChecksumLenKt#crc64([J)J" "tricky.AlgoChecksumLenKt#crcStepLong(JJ)J"

achates_tv_active_leaf "active:tricky.AlgoChecksumLenKt#crc64([J)J:0" ["tricky.AlgoChecksumLenKt#crc64([J)J", "tricky.AlgoChecksumLenKt#crcStepLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc64([J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc64([J)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc64([J)J:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc64([J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc64([J)J:0") "tricky.AlgoChecksumLenKt#crc64([J)J"

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc64([J)J:0") "tricky.AlgoChecksumLenKt#crcStepLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoChecksumLenKt#crc64([J)J") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc64([J)J:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoChecksumLenKt#crcStepLong(JJ)J") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc64([J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc64([J)J:0") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc64([J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc64([J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoChecksumLenKt#crc64([J)J" (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc64([J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoChecksumLenKt#crc64([J)J" (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc64([J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoChecksumLenKt#crc64([J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoChecksumLenKt#crc64([J)J"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoChecksumLenKt#crc64([J)J"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoChecksumLenKt#crcStepLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc64([J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc64([J)J:0") "tricky.AlgoChecksumLenKt#crc64([J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc64([J)J:0") "tricky.AlgoChecksumLenKt#crcStepLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc64([J)J:0") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc64([J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crc64([J)J:0") "tricky.AlgoChecksumLenKt#crc64([J)J"

achates_tv_words _root_.Ir.doc "tricky.AlgoChecksumLenKt#crc64([J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoChecksumLenKt#crcStep(II)I"

achates_tv_active_leaf "active:tricky.AlgoChecksumLenKt#crcStep(II)I:0" ["tricky.AlgoChecksumLenKt#crcStep(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crcStep(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crcStep(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crcStep(II)I:0") "tricky.AlgoChecksumLenKt#crcStep(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoChecksumLenKt#crcStep(II)I") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crcStep(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crcStep(II)I:0") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crcStep(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crcStep(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoChecksumLenKt#crcStep(II)I" (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crcStep(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoChecksumLenKt#crcStep(II)I" (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crcStep(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoChecksumLenKt#crcStep(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoChecksumLenKt#crcStep(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crcStep(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crcStep(II)I:0") "tricky.AlgoChecksumLenKt#crcStep(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crcStep(II)I:0") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crcStep(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crcStep(II)I:0") "tricky.AlgoChecksumLenKt#crcStep(II)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoChecksumLenKt#crcStep(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoChecksumLenKt#crcStepLong(JJ)J"

achates_tv_active_leaf "active:tricky.AlgoChecksumLenKt#crcStepLong(JJ)J:0" ["tricky.AlgoChecksumLenKt#crcStepLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crcStepLong(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crcStepLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crcStepLong(JJ)J:0") "tricky.AlgoChecksumLenKt#crcStepLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoChecksumLenKt#crcStepLong(JJ)J") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crcStepLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crcStepLong(JJ)J:0") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crcStepLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crcStepLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoChecksumLenKt#crcStepLong(JJ)J" (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crcStepLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoChecksumLenKt#crcStepLong(JJ)J" (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crcStepLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoChecksumLenKt#crcStepLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoChecksumLenKt#crcStepLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crcStepLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crcStepLong(JJ)J:0") "tricky.AlgoChecksumLenKt#crcStepLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crcStepLong(JJ)J:0") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crcStepLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#crcStepLong(JJ)J:0") "tricky.AlgoChecksumLenKt#crcStepLong(JJ)J"

achates_tv_words _root_.Ir.doc "tricky.AlgoChecksumLenKt#crcStepLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoChecksumLenKt#fletcherLongs([J)I"

achates_tv_active_leaf "active:tricky.AlgoChecksumLenKt#fletcherLongs([J)I:0" ["tricky.AlgoChecksumLenKt#fletcherLongs([J)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoChecksumLenKt#fletcherLongs([J)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoChecksumLenKt#fletcherLongs([J)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoChecksumLenKt#fletcherLongs([J)I:0") "tricky.AlgoChecksumLenKt#fletcherLongs([J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoChecksumLenKt#fletcherLongs([J)I") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#fletcherLongs([J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#fletcherLongs([J)I:0") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#fletcherLongs([J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#fletcherLongs([J)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoChecksumLenKt#fletcherLongs([J)I" (achates_tv_active% "active:tricky.AlgoChecksumLenKt#fletcherLongs([J)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoChecksumLenKt#fletcherLongs([J)I" (achates_tv_active% "active:tricky.AlgoChecksumLenKt#fletcherLongs([J)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoChecksumLenKt#fletcherLongs([J)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoChecksumLenKt#fletcherLongs([J)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoChecksumLenKt#fletcherLongs([J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#fletcherLongs([J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#fletcherLongs([J)I:0") "tricky.AlgoChecksumLenKt#fletcherLongs([J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#fletcherLongs([J)I:0") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#fletcherLongs([J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#fletcherLongs([J)I:0") "tricky.AlgoChecksumLenKt#fletcherLongs([J)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoChecksumLenKt#fletcherLongs([J)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoChecksumLenKt#rollHash([I)I"

achates_tv_active_leaf "active:tricky.AlgoChecksumLenKt#rollHash([I)I:0" ["tricky.AlgoChecksumLenKt#rollHash([I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoChecksumLenKt#rollHash([I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoChecksumLenKt#rollHash([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoChecksumLenKt#rollHash([I)I:0") "tricky.AlgoChecksumLenKt#rollHash([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoChecksumLenKt#rollHash([I)I") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#rollHash([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#rollHash([I)I:0") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#rollHash([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#rollHash([I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoChecksumLenKt#rollHash([I)I" (achates_tv_active% "active:tricky.AlgoChecksumLenKt#rollHash([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoChecksumLenKt#rollHash([I)I" (achates_tv_active% "active:tricky.AlgoChecksumLenKt#rollHash([I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoChecksumLenKt#rollHash([I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoChecksumLenKt#rollHash([I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoChecksumLenKt#rollHash([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#rollHash([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#rollHash([I)I:0") "tricky.AlgoChecksumLenKt#rollHash([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#rollHash([I)I:0") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#rollHash([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoChecksumLenKt#rollHash([I)I:0") "tricky.AlgoChecksumLenKt#rollHash([I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoChecksumLenKt#rollHash([I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoChecksumLenKt.adlerInts.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoChecksumLenKt.adlerInts.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoChecksumLenKt.adlerInts.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoChecksumLenKt.adlerSigned.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoChecksumLenKt.adlerSigned.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoChecksumLenKt.adlerSigned.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoChecksumLenKt.crc32.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoChecksumLenKt.crc32.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoChecksumLenKt.crc32.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoChecksumLenKt.crc64.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoChecksumLenKt.crc64.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoChecksumLenKt.crc64.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoChecksumLenKt.crcStep.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoChecksumLenKt.crcStep.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoChecksumLenKt.crcStep.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoChecksumLenKt.crcStepLong.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoChecksumLenKt.crcStepLong.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoChecksumLenKt.crcStepLong.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoChecksumLenKt.fletcherLongs.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoChecksumLenKt.fletcherLongs.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoChecksumLenKt.fletcherLongs.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoChecksumLenKt.rollHash.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoChecksumLenKt.rollHash.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoChecksumLenKt.rollHash.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoChecksumLenKt#adlerInts([I)I" _root_.tricky.AlgoChecksumLenKt.adlerInts

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoChecksumLenKt#adlerSigned([I)I" _root_.tricky.AlgoChecksumLenKt.adlerSigned

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoChecksumLenKt#crc32([I)I" _root_.tricky.AlgoChecksumLenKt.crc32

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoChecksumLenKt#crc64([J)J" _root_.tricky.AlgoChecksumLenKt.crc64

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoChecksumLenKt#crcStep(II)I" _root_.tricky.AlgoChecksumLenKt.crcStep

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoChecksumLenKt#crcStepLong(JJ)J" _root_.tricky.AlgoChecksumLenKt.crcStepLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoChecksumLenKt#fletcherLongs([J)I" _root_.tricky.AlgoChecksumLenKt.fletcherLongs

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoChecksumLenKt#rollHash([I)I" _root_.tricky.AlgoChecksumLenKt.rollHash

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoChecksumLenKt#adlerInts([I)I" _root_.tricky.AlgoChecksumLenKt.adlerInts _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoChecksumLenKt#adlerInts([I)I" _root_.tricky.AlgoChecksumLenKt.adlerInts _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoChecksumLenKt#adlerInts([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpge,op.ior,op.irem,op.ishl,place.elem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.AlgoChecksumLenKt.adlerInts.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoChecksumLenKt#adlerInts([I)I" _root_.tricky.AlgoChecksumLenKt.adlerInts [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoChecksumLenKt#adlerSigned([I)I" _root_.tricky.AlgoChecksumLenKt.adlerSigned _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoChecksumLenKt#adlerSigned([I)I" _root_.tricky.AlgoChecksumLenKt.adlerSigned _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoChecksumLenKt#adlerSigned([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.ior,op.irem,op.ishl,place.elem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.AlgoChecksumLenKt.adlerSigned.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoChecksumLenKt#adlerSigned([I)I" _root_.tricky.AlgoChecksumLenKt.adlerSigned [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoChecksumLenKt#crcStep(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.unop,op.iadd,op.iand,op.icmpge,op.ineg,op.iushr,op.ixor,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoChecksumLenKt.crcStep.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoChecksumLenKt#crcStep(II)I" _root_.tricky.AlgoChecksumLenKt.crcStep [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoChecksumLenKt#crc32([I)I" _root_.tricky.AlgoChecksumLenKt.crc32 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoChecksumLenKt#crc32([I)I" _root_.tricky.AlgoChecksumLenKt.crc32 _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoChecksumLenKt#crc32([I)I"
-- tv-kinds: call.static,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.ixor,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.AlgoChecksumLenKt.crc32.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoChecksumLenKt#crc32([I)I" _root_.tricky.AlgoChecksumLenKt.crc32 [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoChecksumLenKt#crcStepLong(JJ)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.unop,op.iadd,op.icmpge,op.land,op.lneg,op.lushr,op.lxor,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.AlgoChecksumLenKt.crcStepLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoChecksumLenKt#crcStepLong(JJ)J" _root_.tricky.AlgoChecksumLenKt.crcStepLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoChecksumLenKt#crc64([J)J" _root_.tricky.AlgoChecksumLenKt.crc64 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoChecksumLenKt#crc64([J)J" _root_.tricky.AlgoChecksumLenKt.crc64 _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoChecksumLenKt#crc64([J)J"
-- tv-kinds: call.static,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.lxor,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem tricky.AlgoChecksumLenKt.crc64.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoChecksumLenKt#crc64([J)J" _root_.tricky.AlgoChecksumLenKt.crc64 [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoChecksumLenKt#fletcherLongs([J)I" _root_.tricky.AlgoChecksumLenKt.fletcherLongs _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoChecksumLenKt#fletcherLongs([J)I" _root_.tricky.AlgoChecksumLenKt.fletcherLongs _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoChecksumLenKt#fletcherLongs([J)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.icmpge,op.ior,op.irem,op.ishl,op.l2i,op.land,place.elem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem tricky.AlgoChecksumLenKt.fletcherLongs.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoChecksumLenKt#fletcherLongs([J)I" _root_.tricky.AlgoChecksumLenKt.fletcherLongs [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoChecksumLenKt#rollHash([I)I" _root_.tricky.AlgoChecksumLenKt.rollHash _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoChecksumLenKt#rollHash([I)I" _root_.tricky.AlgoChecksumLenKt.rollHash _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoChecksumLenKt#rollHash([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.ior,op.ishl,op.iushr,op.ixor,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.AlgoChecksumLenKt.rollHash.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoChecksumLenKt#rollHash([I)I" _root_.tricky.AlgoChecksumLenKt.rollHash [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
