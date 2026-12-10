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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareSignedKt#aboveHalf(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareSignedKt#aboveHalfLong(J)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareSignedKt#absNeg(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareSignedKt#highBit(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareSignedKt#highBitLong(J)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareSignedKt#highBitShift(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareSignedKt#lessAfterAdd(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareSignedKt#lessAfterAddLong(J)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareSignedKt#maxAgainstMin(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareSignedKt#minLessThan(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareSignedKt#signedMax(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareSignedKt#unsignedLess(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareSignedKt#unsignedLessLong(JJ)Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareSignedKt#aboveHalf(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareSignedKt#aboveHalfLong(J)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareSignedKt#absNeg(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareSignedKt#highBit(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareSignedKt#highBitLong(J)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareSignedKt#highBitShift(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareSignedKt#lessAfterAdd(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareSignedKt#lessAfterAddLong(J)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareSignedKt#maxAgainstMin(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareSignedKt#minLessThan(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareSignedKt#signedMax(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareSignedKt#unsignedLess(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareSignedKt#unsignedLessLong(JJ)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareSignedKt#aboveHalf(I)Z"

achates_tv_active_leaf "active:pitfall.PitCompareSignedKt#aboveHalf(I)Z:0" ["pitfall.PitCompareSignedKt#aboveHalf(I)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareSignedKt#aboveHalf(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareSignedKt#aboveHalf(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareSignedKt#aboveHalf(I)Z:0") "pitfall.PitCompareSignedKt#aboveHalf(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareSignedKt#aboveHalf(I)Z") (achates_tv_active% "active:pitfall.PitCompareSignedKt#aboveHalf(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#aboveHalf(I)Z:0") (achates_tv_active% "active:pitfall.PitCompareSignedKt#aboveHalf(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#aboveHalf(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareSignedKt#aboveHalf(I)Z" (achates_tv_active% "active:pitfall.PitCompareSignedKt#aboveHalf(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareSignedKt#aboveHalf(I)Z" (achates_tv_active% "active:pitfall.PitCompareSignedKt#aboveHalf(I)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareSignedKt#aboveHalf(I)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareSignedKt#aboveHalf(I)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareSignedKt#aboveHalf(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#aboveHalf(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#aboveHalf(I)Z:0") "pitfall.PitCompareSignedKt#aboveHalf(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#aboveHalf(I)Z:0") (achates_tv_active% "active:pitfall.PitCompareSignedKt#aboveHalf(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#aboveHalf(I)Z:0") "pitfall.PitCompareSignedKt#aboveHalf(I)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareSignedKt#aboveHalf(I)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareSignedKt#aboveHalfLong(J)Z"

achates_tv_active_leaf "active:pitfall.PitCompareSignedKt#aboveHalfLong(J)Z:0" ["pitfall.PitCompareSignedKt#aboveHalfLong(J)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareSignedKt#aboveHalfLong(J)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareSignedKt#aboveHalfLong(J)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareSignedKt#aboveHalfLong(J)Z:0") "pitfall.PitCompareSignedKt#aboveHalfLong(J)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareSignedKt#aboveHalfLong(J)Z") (achates_tv_active% "active:pitfall.PitCompareSignedKt#aboveHalfLong(J)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#aboveHalfLong(J)Z:0") (achates_tv_active% "active:pitfall.PitCompareSignedKt#aboveHalfLong(J)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#aboveHalfLong(J)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareSignedKt#aboveHalfLong(J)Z" (achates_tv_active% "active:pitfall.PitCompareSignedKt#aboveHalfLong(J)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareSignedKt#aboveHalfLong(J)Z" (achates_tv_active% "active:pitfall.PitCompareSignedKt#aboveHalfLong(J)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareSignedKt#aboveHalfLong(J)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareSignedKt#aboveHalfLong(J)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareSignedKt#aboveHalfLong(J)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#aboveHalfLong(J)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#aboveHalfLong(J)Z:0") "pitfall.PitCompareSignedKt#aboveHalfLong(J)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#aboveHalfLong(J)Z:0") (achates_tv_active% "active:pitfall.PitCompareSignedKt#aboveHalfLong(J)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#aboveHalfLong(J)Z:0") "pitfall.PitCompareSignedKt#aboveHalfLong(J)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareSignedKt#aboveHalfLong(J)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareSignedKt#absNeg(I)I"

achates_tv_active_leaf "active:pitfall.PitCompareSignedKt#absNeg(I)I:0" ["pitfall.PitCompareSignedKt#absNeg(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareSignedKt#absNeg(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareSignedKt#absNeg(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareSignedKt#absNeg(I)I:0") "pitfall.PitCompareSignedKt#absNeg(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareSignedKt#absNeg(I)I") (achates_tv_active% "active:pitfall.PitCompareSignedKt#absNeg(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#absNeg(I)I:0") (achates_tv_active% "active:pitfall.PitCompareSignedKt#absNeg(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#absNeg(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareSignedKt#absNeg(I)I" (achates_tv_active% "active:pitfall.PitCompareSignedKt#absNeg(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareSignedKt#absNeg(I)I" (achates_tv_active% "active:pitfall.PitCompareSignedKt#absNeg(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareSignedKt#absNeg(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareSignedKt#absNeg(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareSignedKt#absNeg(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#absNeg(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#absNeg(I)I:0") "pitfall.PitCompareSignedKt#absNeg(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#absNeg(I)I:0") (achates_tv_active% "active:pitfall.PitCompareSignedKt#absNeg(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#absNeg(I)I:0") "pitfall.PitCompareSignedKt#absNeg(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareSignedKt#absNeg(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareSignedKt#highBit(I)Z"

achates_tv_active_leaf "active:pitfall.PitCompareSignedKt#highBit(I)Z:0" ["pitfall.PitCompareSignedKt#highBit(I)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBit(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBit(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBit(I)Z:0") "pitfall.PitCompareSignedKt#highBit(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareSignedKt#highBit(I)Z") (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBit(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBit(I)Z:0") (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBit(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBit(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareSignedKt#highBit(I)Z" (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBit(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareSignedKt#highBit(I)Z" (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBit(I)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareSignedKt#highBit(I)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareSignedKt#highBit(I)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareSignedKt#highBit(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBit(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBit(I)Z:0") "pitfall.PitCompareSignedKt#highBit(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBit(I)Z:0") (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBit(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBit(I)Z:0") "pitfall.PitCompareSignedKt#highBit(I)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareSignedKt#highBit(I)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareSignedKt#highBitLong(J)Z"

achates_tv_active_leaf "active:pitfall.PitCompareSignedKt#highBitLong(J)Z:0" ["pitfall.PitCompareSignedKt#highBitLong(J)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBitLong(J)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBitLong(J)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBitLong(J)Z:0") "pitfall.PitCompareSignedKt#highBitLong(J)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareSignedKt#highBitLong(J)Z") (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBitLong(J)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBitLong(J)Z:0") (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBitLong(J)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBitLong(J)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareSignedKt#highBitLong(J)Z" (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBitLong(J)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareSignedKt#highBitLong(J)Z" (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBitLong(J)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareSignedKt#highBitLong(J)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareSignedKt#highBitLong(J)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareSignedKt#highBitLong(J)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBitLong(J)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBitLong(J)Z:0") "pitfall.PitCompareSignedKt#highBitLong(J)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBitLong(J)Z:0") (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBitLong(J)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBitLong(J)Z:0") "pitfall.PitCompareSignedKt#highBitLong(J)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareSignedKt#highBitLong(J)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareSignedKt#highBitShift(I)Z"

achates_tv_active_leaf "active:pitfall.PitCompareSignedKt#highBitShift(I)Z:0" ["pitfall.PitCompareSignedKt#highBitShift(I)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBitShift(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBitShift(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBitShift(I)Z:0") "pitfall.PitCompareSignedKt#highBitShift(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareSignedKt#highBitShift(I)Z") (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBitShift(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBitShift(I)Z:0") (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBitShift(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBitShift(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareSignedKt#highBitShift(I)Z" (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBitShift(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareSignedKt#highBitShift(I)Z" (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBitShift(I)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareSignedKt#highBitShift(I)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareSignedKt#highBitShift(I)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareSignedKt#highBitShift(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBitShift(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBitShift(I)Z:0") "pitfall.PitCompareSignedKt#highBitShift(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBitShift(I)Z:0") (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBitShift(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#highBitShift(I)Z:0") "pitfall.PitCompareSignedKt#highBitShift(I)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareSignedKt#highBitShift(I)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareSignedKt#lessAfterAdd(I)Z"

achates_tv_active_leaf "active:pitfall.PitCompareSignedKt#lessAfterAdd(I)Z:0" ["pitfall.PitCompareSignedKt#lessAfterAdd(I)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareSignedKt#lessAfterAdd(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareSignedKt#lessAfterAdd(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareSignedKt#lessAfterAdd(I)Z:0") "pitfall.PitCompareSignedKt#lessAfterAdd(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareSignedKt#lessAfterAdd(I)Z") (achates_tv_active% "active:pitfall.PitCompareSignedKt#lessAfterAdd(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#lessAfterAdd(I)Z:0") (achates_tv_active% "active:pitfall.PitCompareSignedKt#lessAfterAdd(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#lessAfterAdd(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareSignedKt#lessAfterAdd(I)Z" (achates_tv_active% "active:pitfall.PitCompareSignedKt#lessAfterAdd(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareSignedKt#lessAfterAdd(I)Z" (achates_tv_active% "active:pitfall.PitCompareSignedKt#lessAfterAdd(I)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareSignedKt#lessAfterAdd(I)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareSignedKt#lessAfterAdd(I)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareSignedKt#lessAfterAdd(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#lessAfterAdd(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#lessAfterAdd(I)Z:0") "pitfall.PitCompareSignedKt#lessAfterAdd(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#lessAfterAdd(I)Z:0") (achates_tv_active% "active:pitfall.PitCompareSignedKt#lessAfterAdd(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#lessAfterAdd(I)Z:0") "pitfall.PitCompareSignedKt#lessAfterAdd(I)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareSignedKt#lessAfterAdd(I)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareSignedKt#lessAfterAddLong(J)Z"

achates_tv_active_leaf "active:pitfall.PitCompareSignedKt#lessAfterAddLong(J)Z:0" ["pitfall.PitCompareSignedKt#lessAfterAddLong(J)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareSignedKt#lessAfterAddLong(J)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareSignedKt#lessAfterAddLong(J)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareSignedKt#lessAfterAddLong(J)Z:0") "pitfall.PitCompareSignedKt#lessAfterAddLong(J)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareSignedKt#lessAfterAddLong(J)Z") (achates_tv_active% "active:pitfall.PitCompareSignedKt#lessAfterAddLong(J)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#lessAfterAddLong(J)Z:0") (achates_tv_active% "active:pitfall.PitCompareSignedKt#lessAfterAddLong(J)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#lessAfterAddLong(J)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareSignedKt#lessAfterAddLong(J)Z" (achates_tv_active% "active:pitfall.PitCompareSignedKt#lessAfterAddLong(J)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareSignedKt#lessAfterAddLong(J)Z" (achates_tv_active% "active:pitfall.PitCompareSignedKt#lessAfterAddLong(J)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareSignedKt#lessAfterAddLong(J)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareSignedKt#lessAfterAddLong(J)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareSignedKt#lessAfterAddLong(J)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#lessAfterAddLong(J)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#lessAfterAddLong(J)Z:0") "pitfall.PitCompareSignedKt#lessAfterAddLong(J)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#lessAfterAddLong(J)Z:0") (achates_tv_active% "active:pitfall.PitCompareSignedKt#lessAfterAddLong(J)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#lessAfterAddLong(J)Z:0") "pitfall.PitCompareSignedKt#lessAfterAddLong(J)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareSignedKt#lessAfterAddLong(J)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareSignedKt#maxAgainstMin(II)Z"

achates_tv_active_leaf "active:pitfall.PitCompareSignedKt#maxAgainstMin(II)Z:0" ["pitfall.PitCompareSignedKt#maxAgainstMin(II)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareSignedKt#maxAgainstMin(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareSignedKt#maxAgainstMin(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareSignedKt#maxAgainstMin(II)Z:0") "pitfall.PitCompareSignedKt#maxAgainstMin(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareSignedKt#maxAgainstMin(II)Z") (achates_tv_active% "active:pitfall.PitCompareSignedKt#maxAgainstMin(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#maxAgainstMin(II)Z:0") (achates_tv_active% "active:pitfall.PitCompareSignedKt#maxAgainstMin(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#maxAgainstMin(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareSignedKt#maxAgainstMin(II)Z" (achates_tv_active% "active:pitfall.PitCompareSignedKt#maxAgainstMin(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareSignedKt#maxAgainstMin(II)Z" (achates_tv_active% "active:pitfall.PitCompareSignedKt#maxAgainstMin(II)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareSignedKt#maxAgainstMin(II)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareSignedKt#maxAgainstMin(II)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareSignedKt#maxAgainstMin(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#maxAgainstMin(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#maxAgainstMin(II)Z:0") "pitfall.PitCompareSignedKt#maxAgainstMin(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#maxAgainstMin(II)Z:0") (achates_tv_active% "active:pitfall.PitCompareSignedKt#maxAgainstMin(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#maxAgainstMin(II)Z:0") "pitfall.PitCompareSignedKt#maxAgainstMin(II)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareSignedKt#maxAgainstMin(II)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareSignedKt#minLessThan(I)Z"

achates_tv_active_leaf "active:pitfall.PitCompareSignedKt#minLessThan(I)Z:0" ["pitfall.PitCompareSignedKt#minLessThan(I)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareSignedKt#minLessThan(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareSignedKt#minLessThan(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareSignedKt#minLessThan(I)Z:0") "pitfall.PitCompareSignedKt#minLessThan(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareSignedKt#minLessThan(I)Z") (achates_tv_active% "active:pitfall.PitCompareSignedKt#minLessThan(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#minLessThan(I)Z:0") (achates_tv_active% "active:pitfall.PitCompareSignedKt#minLessThan(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#minLessThan(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareSignedKt#minLessThan(I)Z" (achates_tv_active% "active:pitfall.PitCompareSignedKt#minLessThan(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareSignedKt#minLessThan(I)Z" (achates_tv_active% "active:pitfall.PitCompareSignedKt#minLessThan(I)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareSignedKt#minLessThan(I)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareSignedKt#minLessThan(I)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareSignedKt#minLessThan(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#minLessThan(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#minLessThan(I)Z:0") "pitfall.PitCompareSignedKt#minLessThan(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#minLessThan(I)Z:0") (achates_tv_active% "active:pitfall.PitCompareSignedKt#minLessThan(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#minLessThan(I)Z:0") "pitfall.PitCompareSignedKt#minLessThan(I)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareSignedKt#minLessThan(I)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareSignedKt#signedMax(II)I"

achates_tv_active_leaf "active:pitfall.PitCompareSignedKt#signedMax(II)I:0" ["pitfall.PitCompareSignedKt#signedMax(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareSignedKt#signedMax(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareSignedKt#signedMax(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareSignedKt#signedMax(II)I:0") "pitfall.PitCompareSignedKt#signedMax(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareSignedKt#signedMax(II)I") (achates_tv_active% "active:pitfall.PitCompareSignedKt#signedMax(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#signedMax(II)I:0") (achates_tv_active% "active:pitfall.PitCompareSignedKt#signedMax(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#signedMax(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareSignedKt#signedMax(II)I" (achates_tv_active% "active:pitfall.PitCompareSignedKt#signedMax(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareSignedKt#signedMax(II)I" (achates_tv_active% "active:pitfall.PitCompareSignedKt#signedMax(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareSignedKt#signedMax(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareSignedKt#signedMax(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareSignedKt#signedMax(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#signedMax(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#signedMax(II)I:0") "pitfall.PitCompareSignedKt#signedMax(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#signedMax(II)I:0") (achates_tv_active% "active:pitfall.PitCompareSignedKt#signedMax(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#signedMax(II)I:0") "pitfall.PitCompareSignedKt#signedMax(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareSignedKt#signedMax(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareSignedKt#unsignedLess(II)Z"

achates_tv_active_leaf "active:pitfall.PitCompareSignedKt#unsignedLess(II)Z:0" ["pitfall.PitCompareSignedKt#unsignedLess(II)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareSignedKt#unsignedLess(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareSignedKt#unsignedLess(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareSignedKt#unsignedLess(II)Z:0") "pitfall.PitCompareSignedKt#unsignedLess(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareSignedKt#unsignedLess(II)Z") (achates_tv_active% "active:pitfall.PitCompareSignedKt#unsignedLess(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#unsignedLess(II)Z:0") (achates_tv_active% "active:pitfall.PitCompareSignedKt#unsignedLess(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#unsignedLess(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareSignedKt#unsignedLess(II)Z" (achates_tv_active% "active:pitfall.PitCompareSignedKt#unsignedLess(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareSignedKt#unsignedLess(II)Z" (achates_tv_active% "active:pitfall.PitCompareSignedKt#unsignedLess(II)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareSignedKt#unsignedLess(II)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareSignedKt#unsignedLess(II)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareSignedKt#unsignedLess(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#unsignedLess(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#unsignedLess(II)Z:0") "pitfall.PitCompareSignedKt#unsignedLess(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#unsignedLess(II)Z:0") (achates_tv_active% "active:pitfall.PitCompareSignedKt#unsignedLess(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#unsignedLess(II)Z:0") "pitfall.PitCompareSignedKt#unsignedLess(II)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareSignedKt#unsignedLess(II)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareSignedKt#unsignedLessLong(JJ)Z"

achates_tv_active_leaf "active:pitfall.PitCompareSignedKt#unsignedLessLong(JJ)Z:0" ["pitfall.PitCompareSignedKt#unsignedLessLong(JJ)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareSignedKt#unsignedLessLong(JJ)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareSignedKt#unsignedLessLong(JJ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareSignedKt#unsignedLessLong(JJ)Z:0") "pitfall.PitCompareSignedKt#unsignedLessLong(JJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareSignedKt#unsignedLessLong(JJ)Z") (achates_tv_active% "active:pitfall.PitCompareSignedKt#unsignedLessLong(JJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#unsignedLessLong(JJ)Z:0") (achates_tv_active% "active:pitfall.PitCompareSignedKt#unsignedLessLong(JJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#unsignedLessLong(JJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareSignedKt#unsignedLessLong(JJ)Z" (achates_tv_active% "active:pitfall.PitCompareSignedKt#unsignedLessLong(JJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareSignedKt#unsignedLessLong(JJ)Z" (achates_tv_active% "active:pitfall.PitCompareSignedKt#unsignedLessLong(JJ)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareSignedKt#unsignedLessLong(JJ)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareSignedKt#unsignedLessLong(JJ)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareSignedKt#unsignedLessLong(JJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#unsignedLessLong(JJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#unsignedLessLong(JJ)Z:0") "pitfall.PitCompareSignedKt#unsignedLessLong(JJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#unsignedLessLong(JJ)Z:0") (achates_tv_active% "active:pitfall.PitCompareSignedKt#unsignedLessLong(JJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSignedKt#unsignedLessLong(JJ)Z:0") "pitfall.PitCompareSignedKt#unsignedLessLong(JJ)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareSignedKt#unsignedLessLong(JJ)Z"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareSignedKt#aboveHalf(I)Z" _root_.pitfall.PitCompareSignedKt.aboveHalf

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareSignedKt#aboveHalfLong(J)Z" _root_.pitfall.PitCompareSignedKt.aboveHalfLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareSignedKt#absNeg(I)I" _root_.pitfall.PitCompareSignedKt.absNeg

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareSignedKt#highBit(I)Z" _root_.pitfall.PitCompareSignedKt.highBit

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareSignedKt#highBitLong(J)Z" _root_.pitfall.PitCompareSignedKt.highBitLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareSignedKt#highBitShift(I)Z" _root_.pitfall.PitCompareSignedKt.highBitShift

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareSignedKt#lessAfterAdd(I)Z" _root_.pitfall.PitCompareSignedKt.lessAfterAdd

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareSignedKt#lessAfterAddLong(J)Z" _root_.pitfall.PitCompareSignedKt.lessAfterAddLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareSignedKt#maxAgainstMin(II)Z" _root_.pitfall.PitCompareSignedKt.maxAgainstMin

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareSignedKt#minLessThan(I)Z" _root_.pitfall.PitCompareSignedKt.minLessThan

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareSignedKt#signedMax(II)I" _root_.pitfall.PitCompareSignedKt.signedMax

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareSignedKt#unsignedLess(II)Z" _root_.pitfall.PitCompareSignedKt.unsignedLess

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareSignedKt#unsignedLessLong(JJ)Z" _root_.pitfall.PitCompareSignedKt.unsignedLessLong

-- tv-method: "pitfall.PitCompareSignedKt#aboveHalf(I)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmple,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareSignedKt.aboveHalf.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareSignedKt#aboveHalf(I)Z" _root_.pitfall.PitCompareSignedKt.aboveHalf [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareSignedKt#aboveHalfLong(J)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmple,op.lcmp,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareSignedKt.aboveHalfLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareSignedKt#aboveHalfLong(J)Z" _root_.pitfall.PitCompareSignedKt.aboveHalfLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareSignedKt#absNeg(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,expr.unop,op.icmpge,op.ineg,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitCompareSignedKt.absNeg.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareSignedKt#absNeg(I)I" _root_.pitfall.PitCompareSignedKt.absNeg [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareSignedKt#highBit(I)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareSignedKt.highBit.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareSignedKt#highBit(I)Z" _root_.pitfall.PitCompareSignedKt.highBit [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareSignedKt#highBitLong(J)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpge,op.lcmp,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareSignedKt.highBitLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareSignedKt#highBitLong(J)Z" _root_.pitfall.PitCompareSignedKt.highBitLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareSignedKt#highBitShift(I)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpeq,op.iushr,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareSignedKt.highBitShift.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareSignedKt#highBitShift(I)Z" _root_.pitfall.PitCompareSignedKt.highBitShift [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareSignedKt#lessAfterAdd(I)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.icmpge,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareSignedKt.lessAfterAdd.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareSignedKt#lessAfterAdd(I)Z" _root_.pitfall.PitCompareSignedKt.lessAfterAdd [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareSignedKt#lessAfterAddLong(J)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpge,op.ladd,op.lcmp,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareSignedKt.lessAfterAddLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareSignedKt#lessAfterAddLong(J)Z" _root_.pitfall.PitCompareSignedKt.lessAfterAddLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareSignedKt#maxAgainstMin(II)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmple,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareSignedKt.maxAgainstMin.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareSignedKt#maxAgainstMin(II)Z" _root_.pitfall.PitCompareSignedKt.maxAgainstMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareSignedKt#minLessThan(I)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareSignedKt.minLessThan.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareSignedKt#minLessThan(I)Z" _root_.pitfall.PitCompareSignedKt.minLessThan [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareSignedKt#signedMax(II)I"
-- tv-kinds: cond.cmp,expr.load,op.icmple,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitCompareSignedKt.signedMax.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareSignedKt#signedMax(II)I" _root_.pitfall.PitCompareSignedKt.signedMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareSignedKt#unsignedLess(II)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpge,op.ixor,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareSignedKt.unsignedLess.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareSignedKt#unsignedLess(II)Z" _root_.pitfall.PitCompareSignedKt.unsignedLess [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareSignedKt#unsignedLessLong(JJ)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpge,op.lcmp,op.lxor,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareSignedKt.unsignedLessLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareSignedKt#unsignedLessLong(JJ)Z" _root_.pitfall.PitCompareSignedKt.unsignedLessLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
