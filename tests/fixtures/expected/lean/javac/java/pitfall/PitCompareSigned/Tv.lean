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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareSigned#aboveHalf(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareSigned#aboveHalfLong(J)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareSigned#absNeg(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareSigned#highBit(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareSigned#highBitLong(J)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareSigned#highBitShift(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareSigned#lessAfterAdd(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareSigned#lessAfterAddLong(J)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareSigned#maxAgainstMin(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareSigned#minLessThan(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareSigned#signedMax(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareSigned#unsignedLess(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCompareSigned#unsignedLessLong(JJ)Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareSigned#aboveHalf(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareSigned#aboveHalfLong(J)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareSigned#absNeg(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareSigned#highBit(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareSigned#highBitLong(J)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareSigned#highBitShift(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareSigned#lessAfterAdd(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareSigned#lessAfterAddLong(J)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareSigned#maxAgainstMin(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareSigned#minLessThan(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareSigned#signedMax(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareSigned#unsignedLess(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCompareSigned#unsignedLessLong(JJ)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareSigned#aboveHalf(I)Z"

achates_tv_active_leaf "active:pitfall.PitCompareSigned#aboveHalf(I)Z:0" ["pitfall.PitCompareSigned#aboveHalf(I)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareSigned#aboveHalf(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareSigned#aboveHalf(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareSigned#aboveHalf(I)Z:0") "pitfall.PitCompareSigned#aboveHalf(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareSigned#aboveHalf(I)Z") (achates_tv_active% "active:pitfall.PitCompareSigned#aboveHalf(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#aboveHalf(I)Z:0") (achates_tv_active% "active:pitfall.PitCompareSigned#aboveHalf(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#aboveHalf(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareSigned#aboveHalf(I)Z" (achates_tv_active% "active:pitfall.PitCompareSigned#aboveHalf(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareSigned#aboveHalf(I)Z" (achates_tv_active% "active:pitfall.PitCompareSigned#aboveHalf(I)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareSigned#aboveHalf(I)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareSigned#aboveHalf(I)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareSigned#aboveHalf(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#aboveHalf(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#aboveHalf(I)Z:0") "pitfall.PitCompareSigned#aboveHalf(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#aboveHalf(I)Z:0") (achates_tv_active% "active:pitfall.PitCompareSigned#aboveHalf(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#aboveHalf(I)Z:0") "pitfall.PitCompareSigned#aboveHalf(I)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareSigned#aboveHalf(I)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareSigned#aboveHalfLong(J)Z"

achates_tv_active_leaf "active:pitfall.PitCompareSigned#aboveHalfLong(J)Z:0" ["pitfall.PitCompareSigned#aboveHalfLong(J)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareSigned#aboveHalfLong(J)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareSigned#aboveHalfLong(J)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareSigned#aboveHalfLong(J)Z:0") "pitfall.PitCompareSigned#aboveHalfLong(J)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareSigned#aboveHalfLong(J)Z") (achates_tv_active% "active:pitfall.PitCompareSigned#aboveHalfLong(J)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#aboveHalfLong(J)Z:0") (achates_tv_active% "active:pitfall.PitCompareSigned#aboveHalfLong(J)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#aboveHalfLong(J)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareSigned#aboveHalfLong(J)Z" (achates_tv_active% "active:pitfall.PitCompareSigned#aboveHalfLong(J)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareSigned#aboveHalfLong(J)Z" (achates_tv_active% "active:pitfall.PitCompareSigned#aboveHalfLong(J)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareSigned#aboveHalfLong(J)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareSigned#aboveHalfLong(J)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareSigned#aboveHalfLong(J)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#aboveHalfLong(J)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#aboveHalfLong(J)Z:0") "pitfall.PitCompareSigned#aboveHalfLong(J)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#aboveHalfLong(J)Z:0") (achates_tv_active% "active:pitfall.PitCompareSigned#aboveHalfLong(J)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#aboveHalfLong(J)Z:0") "pitfall.PitCompareSigned#aboveHalfLong(J)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareSigned#aboveHalfLong(J)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareSigned#absNeg(I)I"

achates_tv_active_leaf "active:pitfall.PitCompareSigned#absNeg(I)I:0" ["pitfall.PitCompareSigned#absNeg(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareSigned#absNeg(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareSigned#absNeg(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareSigned#absNeg(I)I:0") "pitfall.PitCompareSigned#absNeg(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareSigned#absNeg(I)I") (achates_tv_active% "active:pitfall.PitCompareSigned#absNeg(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#absNeg(I)I:0") (achates_tv_active% "active:pitfall.PitCompareSigned#absNeg(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#absNeg(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareSigned#absNeg(I)I" (achates_tv_active% "active:pitfall.PitCompareSigned#absNeg(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareSigned#absNeg(I)I" (achates_tv_active% "active:pitfall.PitCompareSigned#absNeg(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareSigned#absNeg(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareSigned#absNeg(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareSigned#absNeg(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#absNeg(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#absNeg(I)I:0") "pitfall.PitCompareSigned#absNeg(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#absNeg(I)I:0") (achates_tv_active% "active:pitfall.PitCompareSigned#absNeg(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#absNeg(I)I:0") "pitfall.PitCompareSigned#absNeg(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareSigned#absNeg(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareSigned#highBit(I)Z"

achates_tv_active_leaf "active:pitfall.PitCompareSigned#highBit(I)Z:0" ["pitfall.PitCompareSigned#highBit(I)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareSigned#highBit(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareSigned#highBit(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareSigned#highBit(I)Z:0") "pitfall.PitCompareSigned#highBit(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareSigned#highBit(I)Z") (achates_tv_active% "active:pitfall.PitCompareSigned#highBit(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#highBit(I)Z:0") (achates_tv_active% "active:pitfall.PitCompareSigned#highBit(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#highBit(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareSigned#highBit(I)Z" (achates_tv_active% "active:pitfall.PitCompareSigned#highBit(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareSigned#highBit(I)Z" (achates_tv_active% "active:pitfall.PitCompareSigned#highBit(I)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareSigned#highBit(I)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareSigned#highBit(I)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareSigned#highBit(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#highBit(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#highBit(I)Z:0") "pitfall.PitCompareSigned#highBit(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#highBit(I)Z:0") (achates_tv_active% "active:pitfall.PitCompareSigned#highBit(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#highBit(I)Z:0") "pitfall.PitCompareSigned#highBit(I)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareSigned#highBit(I)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareSigned#highBitLong(J)Z"

achates_tv_active_leaf "active:pitfall.PitCompareSigned#highBitLong(J)Z:0" ["pitfall.PitCompareSigned#highBitLong(J)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareSigned#highBitLong(J)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareSigned#highBitLong(J)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareSigned#highBitLong(J)Z:0") "pitfall.PitCompareSigned#highBitLong(J)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareSigned#highBitLong(J)Z") (achates_tv_active% "active:pitfall.PitCompareSigned#highBitLong(J)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#highBitLong(J)Z:0") (achates_tv_active% "active:pitfall.PitCompareSigned#highBitLong(J)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#highBitLong(J)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareSigned#highBitLong(J)Z" (achates_tv_active% "active:pitfall.PitCompareSigned#highBitLong(J)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareSigned#highBitLong(J)Z" (achates_tv_active% "active:pitfall.PitCompareSigned#highBitLong(J)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareSigned#highBitLong(J)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareSigned#highBitLong(J)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareSigned#highBitLong(J)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#highBitLong(J)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#highBitLong(J)Z:0") "pitfall.PitCompareSigned#highBitLong(J)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#highBitLong(J)Z:0") (achates_tv_active% "active:pitfall.PitCompareSigned#highBitLong(J)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#highBitLong(J)Z:0") "pitfall.PitCompareSigned#highBitLong(J)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareSigned#highBitLong(J)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareSigned#highBitShift(I)Z"

achates_tv_active_leaf "active:pitfall.PitCompareSigned#highBitShift(I)Z:0" ["pitfall.PitCompareSigned#highBitShift(I)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareSigned#highBitShift(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareSigned#highBitShift(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareSigned#highBitShift(I)Z:0") "pitfall.PitCompareSigned#highBitShift(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareSigned#highBitShift(I)Z") (achates_tv_active% "active:pitfall.PitCompareSigned#highBitShift(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#highBitShift(I)Z:0") (achates_tv_active% "active:pitfall.PitCompareSigned#highBitShift(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#highBitShift(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareSigned#highBitShift(I)Z" (achates_tv_active% "active:pitfall.PitCompareSigned#highBitShift(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareSigned#highBitShift(I)Z" (achates_tv_active% "active:pitfall.PitCompareSigned#highBitShift(I)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareSigned#highBitShift(I)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareSigned#highBitShift(I)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareSigned#highBitShift(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#highBitShift(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#highBitShift(I)Z:0") "pitfall.PitCompareSigned#highBitShift(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#highBitShift(I)Z:0") (achates_tv_active% "active:pitfall.PitCompareSigned#highBitShift(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#highBitShift(I)Z:0") "pitfall.PitCompareSigned#highBitShift(I)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareSigned#highBitShift(I)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareSigned#lessAfterAdd(I)Z"

achates_tv_active_leaf "active:pitfall.PitCompareSigned#lessAfterAdd(I)Z:0" ["pitfall.PitCompareSigned#lessAfterAdd(I)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareSigned#lessAfterAdd(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareSigned#lessAfterAdd(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareSigned#lessAfterAdd(I)Z:0") "pitfall.PitCompareSigned#lessAfterAdd(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareSigned#lessAfterAdd(I)Z") (achates_tv_active% "active:pitfall.PitCompareSigned#lessAfterAdd(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#lessAfterAdd(I)Z:0") (achates_tv_active% "active:pitfall.PitCompareSigned#lessAfterAdd(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#lessAfterAdd(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareSigned#lessAfterAdd(I)Z" (achates_tv_active% "active:pitfall.PitCompareSigned#lessAfterAdd(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareSigned#lessAfterAdd(I)Z" (achates_tv_active% "active:pitfall.PitCompareSigned#lessAfterAdd(I)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareSigned#lessAfterAdd(I)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareSigned#lessAfterAdd(I)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareSigned#lessAfterAdd(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#lessAfterAdd(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#lessAfterAdd(I)Z:0") "pitfall.PitCompareSigned#lessAfterAdd(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#lessAfterAdd(I)Z:0") (achates_tv_active% "active:pitfall.PitCompareSigned#lessAfterAdd(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#lessAfterAdd(I)Z:0") "pitfall.PitCompareSigned#lessAfterAdd(I)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareSigned#lessAfterAdd(I)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareSigned#lessAfterAddLong(J)Z"

achates_tv_active_leaf "active:pitfall.PitCompareSigned#lessAfterAddLong(J)Z:0" ["pitfall.PitCompareSigned#lessAfterAddLong(J)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareSigned#lessAfterAddLong(J)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareSigned#lessAfterAddLong(J)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareSigned#lessAfterAddLong(J)Z:0") "pitfall.PitCompareSigned#lessAfterAddLong(J)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareSigned#lessAfterAddLong(J)Z") (achates_tv_active% "active:pitfall.PitCompareSigned#lessAfterAddLong(J)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#lessAfterAddLong(J)Z:0") (achates_tv_active% "active:pitfall.PitCompareSigned#lessAfterAddLong(J)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#lessAfterAddLong(J)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareSigned#lessAfterAddLong(J)Z" (achates_tv_active% "active:pitfall.PitCompareSigned#lessAfterAddLong(J)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareSigned#lessAfterAddLong(J)Z" (achates_tv_active% "active:pitfall.PitCompareSigned#lessAfterAddLong(J)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareSigned#lessAfterAddLong(J)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareSigned#lessAfterAddLong(J)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareSigned#lessAfterAddLong(J)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#lessAfterAddLong(J)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#lessAfterAddLong(J)Z:0") "pitfall.PitCompareSigned#lessAfterAddLong(J)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#lessAfterAddLong(J)Z:0") (achates_tv_active% "active:pitfall.PitCompareSigned#lessAfterAddLong(J)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#lessAfterAddLong(J)Z:0") "pitfall.PitCompareSigned#lessAfterAddLong(J)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareSigned#lessAfterAddLong(J)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareSigned#maxAgainstMin(II)Z"

achates_tv_active_leaf "active:pitfall.PitCompareSigned#maxAgainstMin(II)Z:0" ["pitfall.PitCompareSigned#maxAgainstMin(II)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareSigned#maxAgainstMin(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareSigned#maxAgainstMin(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareSigned#maxAgainstMin(II)Z:0") "pitfall.PitCompareSigned#maxAgainstMin(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareSigned#maxAgainstMin(II)Z") (achates_tv_active% "active:pitfall.PitCompareSigned#maxAgainstMin(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#maxAgainstMin(II)Z:0") (achates_tv_active% "active:pitfall.PitCompareSigned#maxAgainstMin(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#maxAgainstMin(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareSigned#maxAgainstMin(II)Z" (achates_tv_active% "active:pitfall.PitCompareSigned#maxAgainstMin(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareSigned#maxAgainstMin(II)Z" (achates_tv_active% "active:pitfall.PitCompareSigned#maxAgainstMin(II)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareSigned#maxAgainstMin(II)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareSigned#maxAgainstMin(II)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareSigned#maxAgainstMin(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#maxAgainstMin(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#maxAgainstMin(II)Z:0") "pitfall.PitCompareSigned#maxAgainstMin(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#maxAgainstMin(II)Z:0") (achates_tv_active% "active:pitfall.PitCompareSigned#maxAgainstMin(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#maxAgainstMin(II)Z:0") "pitfall.PitCompareSigned#maxAgainstMin(II)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareSigned#maxAgainstMin(II)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareSigned#minLessThan(I)Z"

achates_tv_active_leaf "active:pitfall.PitCompareSigned#minLessThan(I)Z:0" ["pitfall.PitCompareSigned#minLessThan(I)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareSigned#minLessThan(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareSigned#minLessThan(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareSigned#minLessThan(I)Z:0") "pitfall.PitCompareSigned#minLessThan(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareSigned#minLessThan(I)Z") (achates_tv_active% "active:pitfall.PitCompareSigned#minLessThan(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#minLessThan(I)Z:0") (achates_tv_active% "active:pitfall.PitCompareSigned#minLessThan(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#minLessThan(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareSigned#minLessThan(I)Z" (achates_tv_active% "active:pitfall.PitCompareSigned#minLessThan(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareSigned#minLessThan(I)Z" (achates_tv_active% "active:pitfall.PitCompareSigned#minLessThan(I)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareSigned#minLessThan(I)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareSigned#minLessThan(I)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareSigned#minLessThan(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#minLessThan(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#minLessThan(I)Z:0") "pitfall.PitCompareSigned#minLessThan(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#minLessThan(I)Z:0") (achates_tv_active% "active:pitfall.PitCompareSigned#minLessThan(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#minLessThan(I)Z:0") "pitfall.PitCompareSigned#minLessThan(I)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareSigned#minLessThan(I)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareSigned#signedMax(II)I"

achates_tv_active_leaf "active:pitfall.PitCompareSigned#signedMax(II)I:0" ["pitfall.PitCompareSigned#signedMax(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareSigned#signedMax(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareSigned#signedMax(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareSigned#signedMax(II)I:0") "pitfall.PitCompareSigned#signedMax(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareSigned#signedMax(II)I") (achates_tv_active% "active:pitfall.PitCompareSigned#signedMax(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#signedMax(II)I:0") (achates_tv_active% "active:pitfall.PitCompareSigned#signedMax(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#signedMax(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareSigned#signedMax(II)I" (achates_tv_active% "active:pitfall.PitCompareSigned#signedMax(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareSigned#signedMax(II)I" (achates_tv_active% "active:pitfall.PitCompareSigned#signedMax(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareSigned#signedMax(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareSigned#signedMax(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareSigned#signedMax(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#signedMax(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#signedMax(II)I:0") "pitfall.PitCompareSigned#signedMax(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#signedMax(II)I:0") (achates_tv_active% "active:pitfall.PitCompareSigned#signedMax(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#signedMax(II)I:0") "pitfall.PitCompareSigned#signedMax(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareSigned#signedMax(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareSigned#unsignedLess(II)Z"

achates_tv_active_leaf "active:pitfall.PitCompareSigned#unsignedLess(II)Z:0" ["pitfall.PitCompareSigned#unsignedLess(II)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareSigned#unsignedLess(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareSigned#unsignedLess(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareSigned#unsignedLess(II)Z:0") "pitfall.PitCompareSigned#unsignedLess(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareSigned#unsignedLess(II)Z") (achates_tv_active% "active:pitfall.PitCompareSigned#unsignedLess(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#unsignedLess(II)Z:0") (achates_tv_active% "active:pitfall.PitCompareSigned#unsignedLess(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#unsignedLess(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareSigned#unsignedLess(II)Z" (achates_tv_active% "active:pitfall.PitCompareSigned#unsignedLess(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareSigned#unsignedLess(II)Z" (achates_tv_active% "active:pitfall.PitCompareSigned#unsignedLess(II)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareSigned#unsignedLess(II)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareSigned#unsignedLess(II)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareSigned#unsignedLess(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#unsignedLess(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#unsignedLess(II)Z:0") "pitfall.PitCompareSigned#unsignedLess(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#unsignedLess(II)Z:0") (achates_tv_active% "active:pitfall.PitCompareSigned#unsignedLess(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#unsignedLess(II)Z:0") "pitfall.PitCompareSigned#unsignedLess(II)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareSigned#unsignedLess(II)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCompareSigned#unsignedLessLong(JJ)Z"

achates_tv_active_leaf "active:pitfall.PitCompareSigned#unsignedLessLong(JJ)Z:0" ["pitfall.PitCompareSigned#unsignedLessLong(JJ)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCompareSigned#unsignedLessLong(JJ)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCompareSigned#unsignedLessLong(JJ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCompareSigned#unsignedLessLong(JJ)Z:0") "pitfall.PitCompareSigned#unsignedLessLong(JJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCompareSigned#unsignedLessLong(JJ)Z") (achates_tv_active% "active:pitfall.PitCompareSigned#unsignedLessLong(JJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#unsignedLessLong(JJ)Z:0") (achates_tv_active% "active:pitfall.PitCompareSigned#unsignedLessLong(JJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#unsignedLessLong(JJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCompareSigned#unsignedLessLong(JJ)Z" (achates_tv_active% "active:pitfall.PitCompareSigned#unsignedLessLong(JJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCompareSigned#unsignedLessLong(JJ)Z" (achates_tv_active% "active:pitfall.PitCompareSigned#unsignedLessLong(JJ)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCompareSigned#unsignedLessLong(JJ)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCompareSigned#unsignedLessLong(JJ)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCompareSigned#unsignedLessLong(JJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#unsignedLessLong(JJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#unsignedLessLong(JJ)Z:0") "pitfall.PitCompareSigned#unsignedLessLong(JJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#unsignedLessLong(JJ)Z:0") (achates_tv_active% "active:pitfall.PitCompareSigned#unsignedLessLong(JJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCompareSigned#unsignedLessLong(JJ)Z:0") "pitfall.PitCompareSigned#unsignedLessLong(JJ)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCompareSigned#unsignedLessLong(JJ)Z"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareSigned#aboveHalf(I)Z" _root_.pitfall.PitCompareSigned.aboveHalf

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareSigned#aboveHalfLong(J)Z" _root_.pitfall.PitCompareSigned.aboveHalfLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareSigned#absNeg(I)I" _root_.pitfall.PitCompareSigned.absNeg

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareSigned#highBit(I)Z" _root_.pitfall.PitCompareSigned.highBit

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareSigned#highBitLong(J)Z" _root_.pitfall.PitCompareSigned.highBitLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareSigned#highBitShift(I)Z" _root_.pitfall.PitCompareSigned.highBitShift

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareSigned#lessAfterAdd(I)Z" _root_.pitfall.PitCompareSigned.lessAfterAdd

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareSigned#lessAfterAddLong(J)Z" _root_.pitfall.PitCompareSigned.lessAfterAddLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareSigned#maxAgainstMin(II)Z" _root_.pitfall.PitCompareSigned.maxAgainstMin

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareSigned#minLessThan(I)Z" _root_.pitfall.PitCompareSigned.minLessThan

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareSigned#signedMax(II)I" _root_.pitfall.PitCompareSigned.signedMax

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareSigned#unsignedLess(II)Z" _root_.pitfall.PitCompareSigned.unsignedLess

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCompareSigned#unsignedLessLong(JJ)Z" _root_.pitfall.PitCompareSigned.unsignedLessLong

-- tv-method: "pitfall.PitCompareSigned#aboveHalf(I)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmple,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareSigned.aboveHalf.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareSigned#aboveHalf(I)Z" _root_.pitfall.PitCompareSigned.aboveHalf [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareSigned#aboveHalfLong(J)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmple,op.lcmp,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareSigned.aboveHalfLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareSigned#aboveHalfLong(J)Z" _root_.pitfall.PitCompareSigned.aboveHalfLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareSigned#absNeg(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,expr.unop,op.icmpge,op.ineg,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitCompareSigned.absNeg.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareSigned#absNeg(I)I" _root_.pitfall.PitCompareSigned.absNeg [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareSigned#highBit(I)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareSigned.highBit.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareSigned#highBit(I)Z" _root_.pitfall.PitCompareSigned.highBit [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareSigned#highBitLong(J)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpge,op.lcmp,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareSigned.highBitLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareSigned#highBitLong(J)Z" _root_.pitfall.PitCompareSigned.highBitLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareSigned#highBitShift(I)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpeq,op.iushr,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareSigned.highBitShift.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareSigned#highBitShift(I)Z" _root_.pitfall.PitCompareSigned.highBitShift [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareSigned#lessAfterAdd(I)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.icmpge,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareSigned.lessAfterAdd.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareSigned#lessAfterAdd(I)Z" _root_.pitfall.PitCompareSigned.lessAfterAdd [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareSigned#lessAfterAddLong(J)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpge,op.ladd,op.lcmp,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareSigned.lessAfterAddLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareSigned#lessAfterAddLong(J)Z" _root_.pitfall.PitCompareSigned.lessAfterAddLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareSigned#maxAgainstMin(II)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmple,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareSigned.maxAgainstMin.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareSigned#maxAgainstMin(II)Z" _root_.pitfall.PitCompareSigned.maxAgainstMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareSigned#minLessThan(I)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareSigned.minLessThan.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareSigned#minLessThan(I)Z" _root_.pitfall.PitCompareSigned.minLessThan [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareSigned#signedMax(II)I"
-- tv-kinds: cond.cmp,expr.load,op.icmple,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitCompareSigned.signedMax.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareSigned#signedMax(II)I" _root_.pitfall.PitCompareSigned.signedMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareSigned#unsignedLess(II)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpge,op.ixor,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareSigned.unsignedLess.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareSigned#unsignedLess(II)Z" _root_.pitfall.PitCompareSigned.unsignedLess [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCompareSigned#unsignedLessLong(JJ)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpge,op.lcmp,op.lxor,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitCompareSigned.unsignedLessLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCompareSigned#unsignedLessLong(JJ)Z" _root_.pitfall.PitCompareSigned.unsignedLessLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
