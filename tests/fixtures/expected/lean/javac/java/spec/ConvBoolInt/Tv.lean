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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvBoolInt#bitSet(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvBoolInt#boolPlus(ZZ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvBoolInt#countTrue(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvBoolInt#implies(ZZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvBoolInt#isNeg(J)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvBoolInt#nonZero(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvBoolInt#notBool(Z)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvBoolInt#roundTrip(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvBoolInt#roundTripBool(Z)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvBoolInt#sameSign(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvBoolInt#toInt(Z)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvBoolInt#toLong(Z)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvBoolInt#weighted(ZZZ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvBoolInt#xorBool(ZZ)Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvBoolInt#bitSet(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvBoolInt#boolPlus(ZZ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvBoolInt#countTrue(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvBoolInt#implies(ZZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvBoolInt#isNeg(J)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvBoolInt#nonZero(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvBoolInt#notBool(Z)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvBoolInt#roundTrip(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvBoolInt#roundTripBool(Z)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvBoolInt#sameSign(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvBoolInt#toInt(Z)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvBoolInt#toLong(Z)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvBoolInt#weighted(ZZZ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvBoolInt#xorBool(ZZ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.ConvBoolInt#bitSet(II)Z"

achates_tv_active_leaf "active:spec.ConvBoolInt#bitSet(II)Z:0" ["spec.ConvBoolInt#bitSet(II)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvBoolInt#bitSet(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvBoolInt#bitSet(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvBoolInt#bitSet(II)Z:0") "spec.ConvBoolInt#bitSet(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvBoolInt#bitSet(II)Z") (achates_tv_active% "active:spec.ConvBoolInt#bitSet(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#bitSet(II)Z:0") (achates_tv_active% "active:spec.ConvBoolInt#bitSet(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#bitSet(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvBoolInt#bitSet(II)Z" (achates_tv_active% "active:spec.ConvBoolInt#bitSet(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvBoolInt#bitSet(II)Z" (achates_tv_active% "active:spec.ConvBoolInt#bitSet(II)Z:0")

achates_tv_reads _root_.Ir.doc "spec.ConvBoolInt#bitSet(II)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvBoolInt#bitSet(II)Z"

achates_tv_route_record _root_.Ir.doc "spec.ConvBoolInt#bitSet(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#bitSet(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#bitSet(II)Z:0") "spec.ConvBoolInt#bitSet(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#bitSet(II)Z:0") (achates_tv_active% "active:spec.ConvBoolInt#bitSet(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#bitSet(II)Z:0") "spec.ConvBoolInt#bitSet(II)Z"

achates_tv_words _root_.Ir.doc "spec.ConvBoolInt#bitSet(II)Z"

achates_tv_activation_root _root_.Ir.doc "spec.ConvBoolInt#boolPlus(ZZ)I"

achates_tv_active_leaf "active:spec.ConvBoolInt#boolPlus(ZZ)I:0" ["spec.ConvBoolInt#boolPlus(ZZ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvBoolInt#boolPlus(ZZ)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvBoolInt#boolPlus(ZZ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvBoolInt#boolPlus(ZZ)I:0") "spec.ConvBoolInt#boolPlus(ZZ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvBoolInt#boolPlus(ZZ)I") (achates_tv_active% "active:spec.ConvBoolInt#boolPlus(ZZ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#boolPlus(ZZ)I:0") (achates_tv_active% "active:spec.ConvBoolInt#boolPlus(ZZ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#boolPlus(ZZ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvBoolInt#boolPlus(ZZ)I" (achates_tv_active% "active:spec.ConvBoolInt#boolPlus(ZZ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvBoolInt#boolPlus(ZZ)I" (achates_tv_active% "active:spec.ConvBoolInt#boolPlus(ZZ)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvBoolInt#boolPlus(ZZ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvBoolInt#boolPlus(ZZ)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvBoolInt#boolPlus(ZZ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#boolPlus(ZZ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#boolPlus(ZZ)I:0") "spec.ConvBoolInt#boolPlus(ZZ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#boolPlus(ZZ)I:0") (achates_tv_active% "active:spec.ConvBoolInt#boolPlus(ZZ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#boolPlus(ZZ)I:0") "spec.ConvBoolInt#boolPlus(ZZ)I"

achates_tv_words _root_.Ir.doc "spec.ConvBoolInt#boolPlus(ZZ)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvBoolInt#countTrue(III)I"

achates_tv_active_leaf "active:spec.ConvBoolInt#countTrue(III)I:0" ["spec.ConvBoolInt#countTrue(III)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvBoolInt#countTrue(III)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvBoolInt#countTrue(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvBoolInt#countTrue(III)I:0") "spec.ConvBoolInt#countTrue(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvBoolInt#countTrue(III)I") (achates_tv_active% "active:spec.ConvBoolInt#countTrue(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#countTrue(III)I:0") (achates_tv_active% "active:spec.ConvBoolInt#countTrue(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#countTrue(III)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvBoolInt#countTrue(III)I" (achates_tv_active% "active:spec.ConvBoolInt#countTrue(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvBoolInt#countTrue(III)I" (achates_tv_active% "active:spec.ConvBoolInt#countTrue(III)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvBoolInt#countTrue(III)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvBoolInt#countTrue(III)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvBoolInt#countTrue(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#countTrue(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#countTrue(III)I:0") "spec.ConvBoolInt#countTrue(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#countTrue(III)I:0") (achates_tv_active% "active:spec.ConvBoolInt#countTrue(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#countTrue(III)I:0") "spec.ConvBoolInt#countTrue(III)I"

achates_tv_words _root_.Ir.doc "spec.ConvBoolInt#countTrue(III)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvBoolInt#implies(ZZ)Z"

achates_tv_active_leaf "active:spec.ConvBoolInt#implies(ZZ)Z:0" ["spec.ConvBoolInt#implies(ZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvBoolInt#implies(ZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvBoolInt#implies(ZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvBoolInt#implies(ZZ)Z:0") "spec.ConvBoolInt#implies(ZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvBoolInt#implies(ZZ)Z") (achates_tv_active% "active:spec.ConvBoolInt#implies(ZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#implies(ZZ)Z:0") (achates_tv_active% "active:spec.ConvBoolInt#implies(ZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#implies(ZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvBoolInt#implies(ZZ)Z" (achates_tv_active% "active:spec.ConvBoolInt#implies(ZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvBoolInt#implies(ZZ)Z" (achates_tv_active% "active:spec.ConvBoolInt#implies(ZZ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.ConvBoolInt#implies(ZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvBoolInt#implies(ZZ)Z"

achates_tv_route_record _root_.Ir.doc "spec.ConvBoolInt#implies(ZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#implies(ZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#implies(ZZ)Z:0") "spec.ConvBoolInt#implies(ZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#implies(ZZ)Z:0") (achates_tv_active% "active:spec.ConvBoolInt#implies(ZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#implies(ZZ)Z:0") "spec.ConvBoolInt#implies(ZZ)Z"

achates_tv_words _root_.Ir.doc "spec.ConvBoolInt#implies(ZZ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.ConvBoolInt#isNeg(J)Z"

achates_tv_active_leaf "active:spec.ConvBoolInt#isNeg(J)Z:0" ["spec.ConvBoolInt#isNeg(J)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvBoolInt#isNeg(J)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvBoolInt#isNeg(J)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvBoolInt#isNeg(J)Z:0") "spec.ConvBoolInt#isNeg(J)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvBoolInt#isNeg(J)Z") (achates_tv_active% "active:spec.ConvBoolInt#isNeg(J)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#isNeg(J)Z:0") (achates_tv_active% "active:spec.ConvBoolInt#isNeg(J)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#isNeg(J)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvBoolInt#isNeg(J)Z" (achates_tv_active% "active:spec.ConvBoolInt#isNeg(J)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvBoolInt#isNeg(J)Z" (achates_tv_active% "active:spec.ConvBoolInt#isNeg(J)Z:0")

achates_tv_reads _root_.Ir.doc "spec.ConvBoolInt#isNeg(J)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvBoolInt#isNeg(J)Z"

achates_tv_route_record _root_.Ir.doc "spec.ConvBoolInt#isNeg(J)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#isNeg(J)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#isNeg(J)Z:0") "spec.ConvBoolInt#isNeg(J)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#isNeg(J)Z:0") (achates_tv_active% "active:spec.ConvBoolInt#isNeg(J)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#isNeg(J)Z:0") "spec.ConvBoolInt#isNeg(J)Z"

achates_tv_words _root_.Ir.doc "spec.ConvBoolInt#isNeg(J)Z"

achates_tv_activation_root _root_.Ir.doc "spec.ConvBoolInt#nonZero(I)Z"

achates_tv_active_leaf "active:spec.ConvBoolInt#nonZero(I)Z:0" ["spec.ConvBoolInt#nonZero(I)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvBoolInt#nonZero(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvBoolInt#nonZero(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvBoolInt#nonZero(I)Z:0") "spec.ConvBoolInt#nonZero(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvBoolInt#nonZero(I)Z") (achates_tv_active% "active:spec.ConvBoolInt#nonZero(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#nonZero(I)Z:0") (achates_tv_active% "active:spec.ConvBoolInt#nonZero(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#nonZero(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvBoolInt#nonZero(I)Z" (achates_tv_active% "active:spec.ConvBoolInt#nonZero(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvBoolInt#nonZero(I)Z" (achates_tv_active% "active:spec.ConvBoolInt#nonZero(I)Z:0")

achates_tv_reads _root_.Ir.doc "spec.ConvBoolInt#nonZero(I)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvBoolInt#nonZero(I)Z"

achates_tv_route_record _root_.Ir.doc "spec.ConvBoolInt#nonZero(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#nonZero(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#nonZero(I)Z:0") "spec.ConvBoolInt#nonZero(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#nonZero(I)Z:0") (achates_tv_active% "active:spec.ConvBoolInt#nonZero(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#nonZero(I)Z:0") "spec.ConvBoolInt#nonZero(I)Z"

achates_tv_words _root_.Ir.doc "spec.ConvBoolInt#nonZero(I)Z"

achates_tv_activation_root _root_.Ir.doc "spec.ConvBoolInt#notBool(Z)Z"

achates_tv_active_leaf "active:spec.ConvBoolInt#notBool(Z)Z:0" ["spec.ConvBoolInt#notBool(Z)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvBoolInt#notBool(Z)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvBoolInt#notBool(Z)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvBoolInt#notBool(Z)Z:0") "spec.ConvBoolInt#notBool(Z)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvBoolInt#notBool(Z)Z") (achates_tv_active% "active:spec.ConvBoolInt#notBool(Z)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#notBool(Z)Z:0") (achates_tv_active% "active:spec.ConvBoolInt#notBool(Z)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#notBool(Z)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvBoolInt#notBool(Z)Z" (achates_tv_active% "active:spec.ConvBoolInt#notBool(Z)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvBoolInt#notBool(Z)Z" (achates_tv_active% "active:spec.ConvBoolInt#notBool(Z)Z:0")

achates_tv_reads _root_.Ir.doc "spec.ConvBoolInt#notBool(Z)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvBoolInt#notBool(Z)Z"

achates_tv_route_record _root_.Ir.doc "spec.ConvBoolInt#notBool(Z)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#notBool(Z)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#notBool(Z)Z:0") "spec.ConvBoolInt#notBool(Z)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#notBool(Z)Z:0") (achates_tv_active% "active:spec.ConvBoolInt#notBool(Z)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#notBool(Z)Z:0") "spec.ConvBoolInt#notBool(Z)Z"

achates_tv_words _root_.Ir.doc "spec.ConvBoolInt#notBool(Z)Z"

achates_tv_activation_root _root_.Ir.doc "spec.ConvBoolInt#roundTrip(I)I"

achates_tv_active_leaf "active:spec.ConvBoolInt#roundTrip(I)I:0" ["spec.ConvBoolInt#roundTrip(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvBoolInt#roundTrip(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvBoolInt#roundTrip(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvBoolInt#roundTrip(I)I:0") "spec.ConvBoolInt#roundTrip(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvBoolInt#roundTrip(I)I") (achates_tv_active% "active:spec.ConvBoolInt#roundTrip(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#roundTrip(I)I:0") (achates_tv_active% "active:spec.ConvBoolInt#roundTrip(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#roundTrip(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvBoolInt#roundTrip(I)I" (achates_tv_active% "active:spec.ConvBoolInt#roundTrip(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvBoolInt#roundTrip(I)I" (achates_tv_active% "active:spec.ConvBoolInt#roundTrip(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvBoolInt#roundTrip(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvBoolInt#roundTrip(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvBoolInt#roundTrip(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#roundTrip(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#roundTrip(I)I:0") "spec.ConvBoolInt#roundTrip(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#roundTrip(I)I:0") (achates_tv_active% "active:spec.ConvBoolInt#roundTrip(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#roundTrip(I)I:0") "spec.ConvBoolInt#roundTrip(I)I"

achates_tv_words _root_.Ir.doc "spec.ConvBoolInt#roundTrip(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvBoolInt#roundTripBool(Z)Z"

achates_tv_active_leaf "active:spec.ConvBoolInt#roundTripBool(Z)Z:0" ["spec.ConvBoolInt#roundTripBool(Z)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvBoolInt#roundTripBool(Z)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvBoolInt#roundTripBool(Z)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvBoolInt#roundTripBool(Z)Z:0") "spec.ConvBoolInt#roundTripBool(Z)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvBoolInt#roundTripBool(Z)Z") (achates_tv_active% "active:spec.ConvBoolInt#roundTripBool(Z)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#roundTripBool(Z)Z:0") (achates_tv_active% "active:spec.ConvBoolInt#roundTripBool(Z)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#roundTripBool(Z)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvBoolInt#roundTripBool(Z)Z" (achates_tv_active% "active:spec.ConvBoolInt#roundTripBool(Z)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvBoolInt#roundTripBool(Z)Z" (achates_tv_active% "active:spec.ConvBoolInt#roundTripBool(Z)Z:0")

achates_tv_reads _root_.Ir.doc "spec.ConvBoolInt#roundTripBool(Z)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvBoolInt#roundTripBool(Z)Z"

achates_tv_route_record _root_.Ir.doc "spec.ConvBoolInt#roundTripBool(Z)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#roundTripBool(Z)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#roundTripBool(Z)Z:0") "spec.ConvBoolInt#roundTripBool(Z)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#roundTripBool(Z)Z:0") (achates_tv_active% "active:spec.ConvBoolInt#roundTripBool(Z)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#roundTripBool(Z)Z:0") "spec.ConvBoolInt#roundTripBool(Z)Z"

achates_tv_words _root_.Ir.doc "spec.ConvBoolInt#roundTripBool(Z)Z"

achates_tv_activation_root _root_.Ir.doc "spec.ConvBoolInt#sameSign(II)Z"

achates_tv_active_leaf "active:spec.ConvBoolInt#sameSign(II)Z:0" ["spec.ConvBoolInt#sameSign(II)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvBoolInt#sameSign(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvBoolInt#sameSign(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvBoolInt#sameSign(II)Z:0") "spec.ConvBoolInt#sameSign(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvBoolInt#sameSign(II)Z") (achates_tv_active% "active:spec.ConvBoolInt#sameSign(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#sameSign(II)Z:0") (achates_tv_active% "active:spec.ConvBoolInt#sameSign(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#sameSign(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvBoolInt#sameSign(II)Z" (achates_tv_active% "active:spec.ConvBoolInt#sameSign(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvBoolInt#sameSign(II)Z" (achates_tv_active% "active:spec.ConvBoolInt#sameSign(II)Z:0")

achates_tv_reads _root_.Ir.doc "spec.ConvBoolInt#sameSign(II)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvBoolInt#sameSign(II)Z"

achates_tv_route_record _root_.Ir.doc "spec.ConvBoolInt#sameSign(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#sameSign(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#sameSign(II)Z:0") "spec.ConvBoolInt#sameSign(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#sameSign(II)Z:0") (achates_tv_active% "active:spec.ConvBoolInt#sameSign(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#sameSign(II)Z:0") "spec.ConvBoolInt#sameSign(II)Z"

achates_tv_words _root_.Ir.doc "spec.ConvBoolInt#sameSign(II)Z"

achates_tv_activation_root _root_.Ir.doc "spec.ConvBoolInt#toInt(Z)I"

achates_tv_active_leaf "active:spec.ConvBoolInt#toInt(Z)I:0" ["spec.ConvBoolInt#toInt(Z)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvBoolInt#toInt(Z)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvBoolInt#toInt(Z)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvBoolInt#toInt(Z)I:0") "spec.ConvBoolInt#toInt(Z)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvBoolInt#toInt(Z)I") (achates_tv_active% "active:spec.ConvBoolInt#toInt(Z)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#toInt(Z)I:0") (achates_tv_active% "active:spec.ConvBoolInt#toInt(Z)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#toInt(Z)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvBoolInt#toInt(Z)I" (achates_tv_active% "active:spec.ConvBoolInt#toInt(Z)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvBoolInt#toInt(Z)I" (achates_tv_active% "active:spec.ConvBoolInt#toInt(Z)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvBoolInt#toInt(Z)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvBoolInt#toInt(Z)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvBoolInt#toInt(Z)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#toInt(Z)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#toInt(Z)I:0") "spec.ConvBoolInt#toInt(Z)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#toInt(Z)I:0") (achates_tv_active% "active:spec.ConvBoolInt#toInt(Z)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#toInt(Z)I:0") "spec.ConvBoolInt#toInt(Z)I"

achates_tv_words _root_.Ir.doc "spec.ConvBoolInt#toInt(Z)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvBoolInt#toLong(Z)J"

achates_tv_active_leaf "active:spec.ConvBoolInt#toLong(Z)J:0" ["spec.ConvBoolInt#toLong(Z)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvBoolInt#toLong(Z)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvBoolInt#toLong(Z)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvBoolInt#toLong(Z)J:0") "spec.ConvBoolInt#toLong(Z)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvBoolInt#toLong(Z)J") (achates_tv_active% "active:spec.ConvBoolInt#toLong(Z)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#toLong(Z)J:0") (achates_tv_active% "active:spec.ConvBoolInt#toLong(Z)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#toLong(Z)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvBoolInt#toLong(Z)J" (achates_tv_active% "active:spec.ConvBoolInt#toLong(Z)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvBoolInt#toLong(Z)J" (achates_tv_active% "active:spec.ConvBoolInt#toLong(Z)J:0")

achates_tv_reads _root_.Ir.doc "spec.ConvBoolInt#toLong(Z)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvBoolInt#toLong(Z)J"

achates_tv_route_record _root_.Ir.doc "spec.ConvBoolInt#toLong(Z)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#toLong(Z)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#toLong(Z)J:0") "spec.ConvBoolInt#toLong(Z)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#toLong(Z)J:0") (achates_tv_active% "active:spec.ConvBoolInt#toLong(Z)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#toLong(Z)J:0") "spec.ConvBoolInt#toLong(Z)J"

achates_tv_words _root_.Ir.doc "spec.ConvBoolInt#toLong(Z)J"

achates_tv_activation_root _root_.Ir.doc "spec.ConvBoolInt#weighted(ZZZ)I"

achates_tv_active_leaf "active:spec.ConvBoolInt#weighted(ZZZ)I:0" ["spec.ConvBoolInt#weighted(ZZZ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvBoolInt#weighted(ZZZ)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvBoolInt#weighted(ZZZ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvBoolInt#weighted(ZZZ)I:0") "spec.ConvBoolInt#weighted(ZZZ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvBoolInt#weighted(ZZZ)I") (achates_tv_active% "active:spec.ConvBoolInt#weighted(ZZZ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#weighted(ZZZ)I:0") (achates_tv_active% "active:spec.ConvBoolInt#weighted(ZZZ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#weighted(ZZZ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvBoolInt#weighted(ZZZ)I" (achates_tv_active% "active:spec.ConvBoolInt#weighted(ZZZ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvBoolInt#weighted(ZZZ)I" (achates_tv_active% "active:spec.ConvBoolInt#weighted(ZZZ)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvBoolInt#weighted(ZZZ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvBoolInt#weighted(ZZZ)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvBoolInt#weighted(ZZZ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#weighted(ZZZ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#weighted(ZZZ)I:0") "spec.ConvBoolInt#weighted(ZZZ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#weighted(ZZZ)I:0") (achates_tv_active% "active:spec.ConvBoolInt#weighted(ZZZ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#weighted(ZZZ)I:0") "spec.ConvBoolInt#weighted(ZZZ)I"

achates_tv_words _root_.Ir.doc "spec.ConvBoolInt#weighted(ZZZ)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvBoolInt#xorBool(ZZ)Z"

achates_tv_active_leaf "active:spec.ConvBoolInt#xorBool(ZZ)Z:0" ["spec.ConvBoolInt#xorBool(ZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvBoolInt#xorBool(ZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvBoolInt#xorBool(ZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvBoolInt#xorBool(ZZ)Z:0") "spec.ConvBoolInt#xorBool(ZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvBoolInt#xorBool(ZZ)Z") (achates_tv_active% "active:spec.ConvBoolInt#xorBool(ZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#xorBool(ZZ)Z:0") (achates_tv_active% "active:spec.ConvBoolInt#xorBool(ZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#xorBool(ZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvBoolInt#xorBool(ZZ)Z" (achates_tv_active% "active:spec.ConvBoolInt#xorBool(ZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvBoolInt#xorBool(ZZ)Z" (achates_tv_active% "active:spec.ConvBoolInt#xorBool(ZZ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.ConvBoolInt#xorBool(ZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvBoolInt#xorBool(ZZ)Z"

achates_tv_route_record _root_.Ir.doc "spec.ConvBoolInt#xorBool(ZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#xorBool(ZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#xorBool(ZZ)Z:0") "spec.ConvBoolInt#xorBool(ZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#xorBool(ZZ)Z:0") (achates_tv_active% "active:spec.ConvBoolInt#xorBool(ZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolInt#xorBool(ZZ)Z:0") "spec.ConvBoolInt#xorBool(ZZ)Z"

achates_tv_words _root_.Ir.doc "spec.ConvBoolInt#xorBool(ZZ)Z"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvBoolInt#bitSet(II)Z" _root_.spec.ConvBoolInt.bitSet

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvBoolInt#boolPlus(ZZ)I" _root_.spec.ConvBoolInt.boolPlus

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvBoolInt#countTrue(III)I" _root_.spec.ConvBoolInt.countTrue

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvBoolInt#implies(ZZ)Z" _root_.spec.ConvBoolInt.implies

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvBoolInt#isNeg(J)Z" _root_.spec.ConvBoolInt.isNeg

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvBoolInt#nonZero(I)Z" _root_.spec.ConvBoolInt.nonZero

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvBoolInt#notBool(Z)Z" _root_.spec.ConvBoolInt.notBool

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvBoolInt#roundTrip(I)I" _root_.spec.ConvBoolInt.roundTrip

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvBoolInt#roundTripBool(Z)Z" _root_.spec.ConvBoolInt.roundTripBool

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvBoolInt#sameSign(II)Z" _root_.spec.ConvBoolInt.sameSign

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvBoolInt#toInt(Z)I" _root_.spec.ConvBoolInt.toInt

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvBoolInt#toLong(Z)J" _root_.spec.ConvBoolInt.toLong

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvBoolInt#weighted(ZZZ)I" _root_.spec.ConvBoolInt.weighted

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvBoolInt#xorBool(ZZ)Z" _root_.spec.ConvBoolInt.xorBool

-- tv-method: "spec.ConvBoolInt#bitSet(II)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iand,op.icmpeq,op.ishr,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.ConvBoolInt.bitSet.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvBoolInt#bitSet(II)Z" _root_.spec.ConvBoolInt.bitSet [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvBoolInt#boolPlus(ZZ)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.icmpeq,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.ConvBoolInt.boolPlus.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvBoolInt#boolPlus(ZZ)I" _root_.spec.ConvBoolInt.boolPlus [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvBoolInt#countTrue(III)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvBoolInt.countTrue.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvBoolInt#countTrue(III)I" _root_.spec.ConvBoolInt.countTrue [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvBoolInt#implies(ZZ)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.icmpne,op.ofBool,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.ConvBoolInt.implies.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvBoolInt#implies(ZZ)Z" _root_.spec.ConvBoolInt.implies [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvBoolInt#isNeg(J)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpge,op.lcmp,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem spec.ConvBoolInt.isNeg.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvBoolInt#isNeg(J)Z" _root_.spec.ConvBoolInt.isNeg [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvBoolInt#nonZero(I)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.ConvBoolInt.nonZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvBoolInt#nonZero(I)Z" _root_.spec.ConvBoolInt.nonZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvBoolInt#notBool(Z)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpne,op.ofBool,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.ConvBoolInt.notBool.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvBoolInt#notBool(Z)Z" _root_.spec.ConvBoolInt.notBool [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvBoolInt#roundTrip(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpeq,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvBoolInt.roundTrip.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvBoolInt#roundTrip(I)I" _root_.spec.ConvBoolInt.roundTrip [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvBoolInt#roundTripBool(Z)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.ConvBoolInt.roundTripBool.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvBoolInt#roundTripBool(Z)Z" _root_.spec.ConvBoolInt.roundTripBool [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvBoolInt#sameSign(II)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.icmpne,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.ConvBoolInt.sameSign.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvBoolInt#sameSign(II)Z" _root_.spec.ConvBoolInt.sameSign [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvBoolInt#toInt(Z)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.ConvBoolInt.toInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvBoolInt#toInt(Z)I" _root_.spec.ConvBoolInt.toInt [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvBoolInt#toLong(Z)J"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem spec.ConvBoolInt.toLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvBoolInt#toLong(Z)J" _root_.spec.ConvBoolInt.toLong [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvBoolInt#weighted(ZZZ)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpeq,op.ior,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.ConvBoolInt.weighted.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvBoolInt#weighted(ZZZ)I" _root_.spec.ConvBoolInt.weighted [] [(.inRange 0), (.inRange 1), (.inRange 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvBoolInt#xorBool(ZZ)Z"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.ixor,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.ConvBoolInt.xorBool.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvBoolInt#xorBool(ZZ)Z" _root_.spec.ConvBoolInt.xorBool [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
