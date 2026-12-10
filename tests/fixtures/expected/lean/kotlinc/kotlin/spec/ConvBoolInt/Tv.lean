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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvBoolIntKt#bitSet(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvBoolIntKt#boolPlus(ZZ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvBoolIntKt#countTrue(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvBoolIntKt#implies(ZZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvBoolIntKt#isNeg(J)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvBoolIntKt#nonZero(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvBoolIntKt#notBool(Z)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvBoolIntKt#roundTrip(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvBoolIntKt#roundTripBool(Z)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvBoolIntKt#sameSign(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvBoolIntKt#toInt(Z)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvBoolIntKt#toLong(Z)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvBoolIntKt#weighted(ZZZ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvBoolIntKt#xorBool(ZZ)Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvBoolIntKt#bitSet(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvBoolIntKt#boolPlus(ZZ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvBoolIntKt#countTrue(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvBoolIntKt#implies(ZZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvBoolIntKt#isNeg(J)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvBoolIntKt#nonZero(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvBoolIntKt#notBool(Z)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvBoolIntKt#roundTrip(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvBoolIntKt#roundTripBool(Z)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvBoolIntKt#sameSign(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvBoolIntKt#toInt(Z)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvBoolIntKt#toLong(Z)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvBoolIntKt#weighted(ZZZ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvBoolIntKt#xorBool(ZZ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.ConvBoolIntKt#bitSet(II)Z"

achates_tv_active_leaf "active:spec.ConvBoolIntKt#bitSet(II)Z:0" ["spec.ConvBoolIntKt#bitSet(II)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvBoolIntKt#bitSet(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvBoolIntKt#bitSet(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvBoolIntKt#bitSet(II)Z:0") "spec.ConvBoolIntKt#bitSet(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvBoolIntKt#bitSet(II)Z") (achates_tv_active% "active:spec.ConvBoolIntKt#bitSet(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#bitSet(II)Z:0") (achates_tv_active% "active:spec.ConvBoolIntKt#bitSet(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#bitSet(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvBoolIntKt#bitSet(II)Z" (achates_tv_active% "active:spec.ConvBoolIntKt#bitSet(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvBoolIntKt#bitSet(II)Z" (achates_tv_active% "active:spec.ConvBoolIntKt#bitSet(II)Z:0")

achates_tv_reads _root_.Ir.doc "spec.ConvBoolIntKt#bitSet(II)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvBoolIntKt#bitSet(II)Z"

achates_tv_route_record _root_.Ir.doc "spec.ConvBoolIntKt#bitSet(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#bitSet(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#bitSet(II)Z:0") "spec.ConvBoolIntKt#bitSet(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#bitSet(II)Z:0") (achates_tv_active% "active:spec.ConvBoolIntKt#bitSet(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#bitSet(II)Z:0") "spec.ConvBoolIntKt#bitSet(II)Z"

achates_tv_words _root_.Ir.doc "spec.ConvBoolIntKt#bitSet(II)Z"

achates_tv_activation_root _root_.Ir.doc "spec.ConvBoolIntKt#boolPlus(ZZ)I"

achates_tv_active_leaf "active:spec.ConvBoolIntKt#boolPlus(ZZ)I:0" ["spec.ConvBoolIntKt#boolPlus(ZZ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvBoolIntKt#boolPlus(ZZ)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvBoolIntKt#boolPlus(ZZ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvBoolIntKt#boolPlus(ZZ)I:0") "spec.ConvBoolIntKt#boolPlus(ZZ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvBoolIntKt#boolPlus(ZZ)I") (achates_tv_active% "active:spec.ConvBoolIntKt#boolPlus(ZZ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#boolPlus(ZZ)I:0") (achates_tv_active% "active:spec.ConvBoolIntKt#boolPlus(ZZ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#boolPlus(ZZ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvBoolIntKt#boolPlus(ZZ)I" (achates_tv_active% "active:spec.ConvBoolIntKt#boolPlus(ZZ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvBoolIntKt#boolPlus(ZZ)I" (achates_tv_active% "active:spec.ConvBoolIntKt#boolPlus(ZZ)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvBoolIntKt#boolPlus(ZZ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvBoolIntKt#boolPlus(ZZ)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvBoolIntKt#boolPlus(ZZ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#boolPlus(ZZ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#boolPlus(ZZ)I:0") "spec.ConvBoolIntKt#boolPlus(ZZ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#boolPlus(ZZ)I:0") (achates_tv_active% "active:spec.ConvBoolIntKt#boolPlus(ZZ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#boolPlus(ZZ)I:0") "spec.ConvBoolIntKt#boolPlus(ZZ)I"

achates_tv_words _root_.Ir.doc "spec.ConvBoolIntKt#boolPlus(ZZ)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvBoolIntKt#countTrue(III)I"

achates_tv_active_leaf "active:spec.ConvBoolIntKt#countTrue(III)I:0" ["spec.ConvBoolIntKt#countTrue(III)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvBoolIntKt#countTrue(III)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvBoolIntKt#countTrue(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvBoolIntKt#countTrue(III)I:0") "spec.ConvBoolIntKt#countTrue(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvBoolIntKt#countTrue(III)I") (achates_tv_active% "active:spec.ConvBoolIntKt#countTrue(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#countTrue(III)I:0") (achates_tv_active% "active:spec.ConvBoolIntKt#countTrue(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#countTrue(III)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvBoolIntKt#countTrue(III)I" (achates_tv_active% "active:spec.ConvBoolIntKt#countTrue(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvBoolIntKt#countTrue(III)I" (achates_tv_active% "active:spec.ConvBoolIntKt#countTrue(III)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvBoolIntKt#countTrue(III)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvBoolIntKt#countTrue(III)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvBoolIntKt#countTrue(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#countTrue(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#countTrue(III)I:0") "spec.ConvBoolIntKt#countTrue(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#countTrue(III)I:0") (achates_tv_active% "active:spec.ConvBoolIntKt#countTrue(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#countTrue(III)I:0") "spec.ConvBoolIntKt#countTrue(III)I"

achates_tv_words _root_.Ir.doc "spec.ConvBoolIntKt#countTrue(III)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvBoolIntKt#implies(ZZ)Z"

achates_tv_active_leaf "active:spec.ConvBoolIntKt#implies(ZZ)Z:0" ["spec.ConvBoolIntKt#implies(ZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvBoolIntKt#implies(ZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvBoolIntKt#implies(ZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvBoolIntKt#implies(ZZ)Z:0") "spec.ConvBoolIntKt#implies(ZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvBoolIntKt#implies(ZZ)Z") (achates_tv_active% "active:spec.ConvBoolIntKt#implies(ZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#implies(ZZ)Z:0") (achates_tv_active% "active:spec.ConvBoolIntKt#implies(ZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#implies(ZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvBoolIntKt#implies(ZZ)Z" (achates_tv_active% "active:spec.ConvBoolIntKt#implies(ZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvBoolIntKt#implies(ZZ)Z" (achates_tv_active% "active:spec.ConvBoolIntKt#implies(ZZ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.ConvBoolIntKt#implies(ZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvBoolIntKt#implies(ZZ)Z"

achates_tv_route_record _root_.Ir.doc "spec.ConvBoolIntKt#implies(ZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#implies(ZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#implies(ZZ)Z:0") "spec.ConvBoolIntKt#implies(ZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#implies(ZZ)Z:0") (achates_tv_active% "active:spec.ConvBoolIntKt#implies(ZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#implies(ZZ)Z:0") "spec.ConvBoolIntKt#implies(ZZ)Z"

achates_tv_words _root_.Ir.doc "spec.ConvBoolIntKt#implies(ZZ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.ConvBoolIntKt#isNeg(J)Z"

achates_tv_active_leaf "active:spec.ConvBoolIntKt#isNeg(J)Z:0" ["spec.ConvBoolIntKt#isNeg(J)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvBoolIntKt#isNeg(J)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvBoolIntKt#isNeg(J)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvBoolIntKt#isNeg(J)Z:0") "spec.ConvBoolIntKt#isNeg(J)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvBoolIntKt#isNeg(J)Z") (achates_tv_active% "active:spec.ConvBoolIntKt#isNeg(J)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#isNeg(J)Z:0") (achates_tv_active% "active:spec.ConvBoolIntKt#isNeg(J)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#isNeg(J)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvBoolIntKt#isNeg(J)Z" (achates_tv_active% "active:spec.ConvBoolIntKt#isNeg(J)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvBoolIntKt#isNeg(J)Z" (achates_tv_active% "active:spec.ConvBoolIntKt#isNeg(J)Z:0")

achates_tv_reads _root_.Ir.doc "spec.ConvBoolIntKt#isNeg(J)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvBoolIntKt#isNeg(J)Z"

achates_tv_route_record _root_.Ir.doc "spec.ConvBoolIntKt#isNeg(J)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#isNeg(J)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#isNeg(J)Z:0") "spec.ConvBoolIntKt#isNeg(J)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#isNeg(J)Z:0") (achates_tv_active% "active:spec.ConvBoolIntKt#isNeg(J)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#isNeg(J)Z:0") "spec.ConvBoolIntKt#isNeg(J)Z"

achates_tv_words _root_.Ir.doc "spec.ConvBoolIntKt#isNeg(J)Z"

achates_tv_activation_root _root_.Ir.doc "spec.ConvBoolIntKt#nonZero(I)Z"

achates_tv_active_leaf "active:spec.ConvBoolIntKt#nonZero(I)Z:0" ["spec.ConvBoolIntKt#nonZero(I)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvBoolIntKt#nonZero(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvBoolIntKt#nonZero(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvBoolIntKt#nonZero(I)Z:0") "spec.ConvBoolIntKt#nonZero(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvBoolIntKt#nonZero(I)Z") (achates_tv_active% "active:spec.ConvBoolIntKt#nonZero(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#nonZero(I)Z:0") (achates_tv_active% "active:spec.ConvBoolIntKt#nonZero(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#nonZero(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvBoolIntKt#nonZero(I)Z" (achates_tv_active% "active:spec.ConvBoolIntKt#nonZero(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvBoolIntKt#nonZero(I)Z" (achates_tv_active% "active:spec.ConvBoolIntKt#nonZero(I)Z:0")

achates_tv_reads _root_.Ir.doc "spec.ConvBoolIntKt#nonZero(I)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvBoolIntKt#nonZero(I)Z"

achates_tv_route_record _root_.Ir.doc "spec.ConvBoolIntKt#nonZero(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#nonZero(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#nonZero(I)Z:0") "spec.ConvBoolIntKt#nonZero(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#nonZero(I)Z:0") (achates_tv_active% "active:spec.ConvBoolIntKt#nonZero(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#nonZero(I)Z:0") "spec.ConvBoolIntKt#nonZero(I)Z"

achates_tv_words _root_.Ir.doc "spec.ConvBoolIntKt#nonZero(I)Z"

achates_tv_activation_root _root_.Ir.doc "spec.ConvBoolIntKt#notBool(Z)Z"

achates_tv_active_leaf "active:spec.ConvBoolIntKt#notBool(Z)Z:0" ["spec.ConvBoolIntKt#notBool(Z)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvBoolIntKt#notBool(Z)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvBoolIntKt#notBool(Z)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvBoolIntKt#notBool(Z)Z:0") "spec.ConvBoolIntKt#notBool(Z)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvBoolIntKt#notBool(Z)Z") (achates_tv_active% "active:spec.ConvBoolIntKt#notBool(Z)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#notBool(Z)Z:0") (achates_tv_active% "active:spec.ConvBoolIntKt#notBool(Z)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#notBool(Z)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvBoolIntKt#notBool(Z)Z" (achates_tv_active% "active:spec.ConvBoolIntKt#notBool(Z)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvBoolIntKt#notBool(Z)Z" (achates_tv_active% "active:spec.ConvBoolIntKt#notBool(Z)Z:0")

achates_tv_reads _root_.Ir.doc "spec.ConvBoolIntKt#notBool(Z)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvBoolIntKt#notBool(Z)Z"

achates_tv_route_record _root_.Ir.doc "spec.ConvBoolIntKt#notBool(Z)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#notBool(Z)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#notBool(Z)Z:0") "spec.ConvBoolIntKt#notBool(Z)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#notBool(Z)Z:0") (achates_tv_active% "active:spec.ConvBoolIntKt#notBool(Z)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#notBool(Z)Z:0") "spec.ConvBoolIntKt#notBool(Z)Z"

achates_tv_words _root_.Ir.doc "spec.ConvBoolIntKt#notBool(Z)Z"

achates_tv_activation_root _root_.Ir.doc "spec.ConvBoolIntKt#roundTrip(I)I"

achates_tv_active_leaf "active:spec.ConvBoolIntKt#roundTrip(I)I:0" ["spec.ConvBoolIntKt#roundTrip(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvBoolIntKt#roundTrip(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvBoolIntKt#roundTrip(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvBoolIntKt#roundTrip(I)I:0") "spec.ConvBoolIntKt#roundTrip(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvBoolIntKt#roundTrip(I)I") (achates_tv_active% "active:spec.ConvBoolIntKt#roundTrip(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#roundTrip(I)I:0") (achates_tv_active% "active:spec.ConvBoolIntKt#roundTrip(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#roundTrip(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvBoolIntKt#roundTrip(I)I" (achates_tv_active% "active:spec.ConvBoolIntKt#roundTrip(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvBoolIntKt#roundTrip(I)I" (achates_tv_active% "active:spec.ConvBoolIntKt#roundTrip(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvBoolIntKt#roundTrip(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvBoolIntKt#roundTrip(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvBoolIntKt#roundTrip(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#roundTrip(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#roundTrip(I)I:0") "spec.ConvBoolIntKt#roundTrip(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#roundTrip(I)I:0") (achates_tv_active% "active:spec.ConvBoolIntKt#roundTrip(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#roundTrip(I)I:0") "spec.ConvBoolIntKt#roundTrip(I)I"

achates_tv_words _root_.Ir.doc "spec.ConvBoolIntKt#roundTrip(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvBoolIntKt#roundTripBool(Z)Z"

achates_tv_active_leaf "active:spec.ConvBoolIntKt#roundTripBool(Z)Z:0" ["spec.ConvBoolIntKt#roundTripBool(Z)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvBoolIntKt#roundTripBool(Z)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvBoolIntKt#roundTripBool(Z)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvBoolIntKt#roundTripBool(Z)Z:0") "spec.ConvBoolIntKt#roundTripBool(Z)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvBoolIntKt#roundTripBool(Z)Z") (achates_tv_active% "active:spec.ConvBoolIntKt#roundTripBool(Z)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#roundTripBool(Z)Z:0") (achates_tv_active% "active:spec.ConvBoolIntKt#roundTripBool(Z)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#roundTripBool(Z)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvBoolIntKt#roundTripBool(Z)Z" (achates_tv_active% "active:spec.ConvBoolIntKt#roundTripBool(Z)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvBoolIntKt#roundTripBool(Z)Z" (achates_tv_active% "active:spec.ConvBoolIntKt#roundTripBool(Z)Z:0")

achates_tv_reads _root_.Ir.doc "spec.ConvBoolIntKt#roundTripBool(Z)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvBoolIntKt#roundTripBool(Z)Z"

achates_tv_route_record _root_.Ir.doc "spec.ConvBoolIntKt#roundTripBool(Z)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#roundTripBool(Z)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#roundTripBool(Z)Z:0") "spec.ConvBoolIntKt#roundTripBool(Z)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#roundTripBool(Z)Z:0") (achates_tv_active% "active:spec.ConvBoolIntKt#roundTripBool(Z)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#roundTripBool(Z)Z:0") "spec.ConvBoolIntKt#roundTripBool(Z)Z"

achates_tv_words _root_.Ir.doc "spec.ConvBoolIntKt#roundTripBool(Z)Z"

achates_tv_activation_root _root_.Ir.doc "spec.ConvBoolIntKt#sameSign(II)Z"

achates_tv_active_leaf "active:spec.ConvBoolIntKt#sameSign(II)Z:0" ["spec.ConvBoolIntKt#sameSign(II)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvBoolIntKt#sameSign(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvBoolIntKt#sameSign(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvBoolIntKt#sameSign(II)Z:0") "spec.ConvBoolIntKt#sameSign(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvBoolIntKt#sameSign(II)Z") (achates_tv_active% "active:spec.ConvBoolIntKt#sameSign(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#sameSign(II)Z:0") (achates_tv_active% "active:spec.ConvBoolIntKt#sameSign(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#sameSign(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvBoolIntKt#sameSign(II)Z" (achates_tv_active% "active:spec.ConvBoolIntKt#sameSign(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvBoolIntKt#sameSign(II)Z" (achates_tv_active% "active:spec.ConvBoolIntKt#sameSign(II)Z:0")

achates_tv_reads _root_.Ir.doc "spec.ConvBoolIntKt#sameSign(II)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvBoolIntKt#sameSign(II)Z"

achates_tv_route_record _root_.Ir.doc "spec.ConvBoolIntKt#sameSign(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#sameSign(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#sameSign(II)Z:0") "spec.ConvBoolIntKt#sameSign(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#sameSign(II)Z:0") (achates_tv_active% "active:spec.ConvBoolIntKt#sameSign(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#sameSign(II)Z:0") "spec.ConvBoolIntKt#sameSign(II)Z"

achates_tv_words _root_.Ir.doc "spec.ConvBoolIntKt#sameSign(II)Z"

achates_tv_activation_root _root_.Ir.doc "spec.ConvBoolIntKt#toInt(Z)I"

achates_tv_active_leaf "active:spec.ConvBoolIntKt#toInt(Z)I:0" ["spec.ConvBoolIntKt#toInt(Z)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvBoolIntKt#toInt(Z)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvBoolIntKt#toInt(Z)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvBoolIntKt#toInt(Z)I:0") "spec.ConvBoolIntKt#toInt(Z)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvBoolIntKt#toInt(Z)I") (achates_tv_active% "active:spec.ConvBoolIntKt#toInt(Z)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#toInt(Z)I:0") (achates_tv_active% "active:spec.ConvBoolIntKt#toInt(Z)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#toInt(Z)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvBoolIntKt#toInt(Z)I" (achates_tv_active% "active:spec.ConvBoolIntKt#toInt(Z)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvBoolIntKt#toInt(Z)I" (achates_tv_active% "active:spec.ConvBoolIntKt#toInt(Z)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvBoolIntKt#toInt(Z)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvBoolIntKt#toInt(Z)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvBoolIntKt#toInt(Z)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#toInt(Z)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#toInt(Z)I:0") "spec.ConvBoolIntKt#toInt(Z)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#toInt(Z)I:0") (achates_tv_active% "active:spec.ConvBoolIntKt#toInt(Z)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#toInt(Z)I:0") "spec.ConvBoolIntKt#toInt(Z)I"

achates_tv_words _root_.Ir.doc "spec.ConvBoolIntKt#toInt(Z)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvBoolIntKt#toLong(Z)J"

achates_tv_active_leaf "active:spec.ConvBoolIntKt#toLong(Z)J:0" ["spec.ConvBoolIntKt#toLong(Z)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvBoolIntKt#toLong(Z)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvBoolIntKt#toLong(Z)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvBoolIntKt#toLong(Z)J:0") "spec.ConvBoolIntKt#toLong(Z)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvBoolIntKt#toLong(Z)J") (achates_tv_active% "active:spec.ConvBoolIntKt#toLong(Z)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#toLong(Z)J:0") (achates_tv_active% "active:spec.ConvBoolIntKt#toLong(Z)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#toLong(Z)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvBoolIntKt#toLong(Z)J" (achates_tv_active% "active:spec.ConvBoolIntKt#toLong(Z)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvBoolIntKt#toLong(Z)J" (achates_tv_active% "active:spec.ConvBoolIntKt#toLong(Z)J:0")

achates_tv_reads _root_.Ir.doc "spec.ConvBoolIntKt#toLong(Z)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvBoolIntKt#toLong(Z)J"

achates_tv_route_record _root_.Ir.doc "spec.ConvBoolIntKt#toLong(Z)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#toLong(Z)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#toLong(Z)J:0") "spec.ConvBoolIntKt#toLong(Z)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#toLong(Z)J:0") (achates_tv_active% "active:spec.ConvBoolIntKt#toLong(Z)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#toLong(Z)J:0") "spec.ConvBoolIntKt#toLong(Z)J"

achates_tv_words _root_.Ir.doc "spec.ConvBoolIntKt#toLong(Z)J"

achates_tv_activation_root _root_.Ir.doc "spec.ConvBoolIntKt#weighted(ZZZ)I"

achates_tv_active_leaf "active:spec.ConvBoolIntKt#weighted(ZZZ)I:0" ["spec.ConvBoolIntKt#weighted(ZZZ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvBoolIntKt#weighted(ZZZ)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvBoolIntKt#weighted(ZZZ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvBoolIntKt#weighted(ZZZ)I:0") "spec.ConvBoolIntKt#weighted(ZZZ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvBoolIntKt#weighted(ZZZ)I") (achates_tv_active% "active:spec.ConvBoolIntKt#weighted(ZZZ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#weighted(ZZZ)I:0") (achates_tv_active% "active:spec.ConvBoolIntKt#weighted(ZZZ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#weighted(ZZZ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvBoolIntKt#weighted(ZZZ)I" (achates_tv_active% "active:spec.ConvBoolIntKt#weighted(ZZZ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvBoolIntKt#weighted(ZZZ)I" (achates_tv_active% "active:spec.ConvBoolIntKt#weighted(ZZZ)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvBoolIntKt#weighted(ZZZ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvBoolIntKt#weighted(ZZZ)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvBoolIntKt#weighted(ZZZ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#weighted(ZZZ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#weighted(ZZZ)I:0") "spec.ConvBoolIntKt#weighted(ZZZ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#weighted(ZZZ)I:0") (achates_tv_active% "active:spec.ConvBoolIntKt#weighted(ZZZ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#weighted(ZZZ)I:0") "spec.ConvBoolIntKt#weighted(ZZZ)I"

achates_tv_words _root_.Ir.doc "spec.ConvBoolIntKt#weighted(ZZZ)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvBoolIntKt#xorBool(ZZ)Z"

achates_tv_active_leaf "active:spec.ConvBoolIntKt#xorBool(ZZ)Z:0" ["spec.ConvBoolIntKt#xorBool(ZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvBoolIntKt#xorBool(ZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvBoolIntKt#xorBool(ZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvBoolIntKt#xorBool(ZZ)Z:0") "spec.ConvBoolIntKt#xorBool(ZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvBoolIntKt#xorBool(ZZ)Z") (achates_tv_active% "active:spec.ConvBoolIntKt#xorBool(ZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#xorBool(ZZ)Z:0") (achates_tv_active% "active:spec.ConvBoolIntKt#xorBool(ZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#xorBool(ZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvBoolIntKt#xorBool(ZZ)Z" (achates_tv_active% "active:spec.ConvBoolIntKt#xorBool(ZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvBoolIntKt#xorBool(ZZ)Z" (achates_tv_active% "active:spec.ConvBoolIntKt#xorBool(ZZ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.ConvBoolIntKt#xorBool(ZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvBoolIntKt#xorBool(ZZ)Z"

achates_tv_route_record _root_.Ir.doc "spec.ConvBoolIntKt#xorBool(ZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#xorBool(ZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#xorBool(ZZ)Z:0") "spec.ConvBoolIntKt#xorBool(ZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#xorBool(ZZ)Z:0") (achates_tv_active% "active:spec.ConvBoolIntKt#xorBool(ZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvBoolIntKt#xorBool(ZZ)Z:0") "spec.ConvBoolIntKt#xorBool(ZZ)Z"

achates_tv_words _root_.Ir.doc "spec.ConvBoolIntKt#xorBool(ZZ)Z"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvBoolIntKt#bitSet(II)Z" _root_.spec.ConvBoolIntKt.bitSet

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvBoolIntKt#boolPlus(ZZ)I" _root_.spec.ConvBoolIntKt.boolPlus

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvBoolIntKt#countTrue(III)I" _root_.spec.ConvBoolIntKt.countTrue

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvBoolIntKt#implies(ZZ)Z" _root_.spec.ConvBoolIntKt.implies

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvBoolIntKt#isNeg(J)Z" _root_.spec.ConvBoolIntKt.isNeg

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvBoolIntKt#nonZero(I)Z" _root_.spec.ConvBoolIntKt.nonZero

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvBoolIntKt#notBool(Z)Z" _root_.spec.ConvBoolIntKt.notBool

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvBoolIntKt#roundTrip(I)I" _root_.spec.ConvBoolIntKt.roundTrip

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvBoolIntKt#roundTripBool(Z)Z" _root_.spec.ConvBoolIntKt.roundTripBool

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvBoolIntKt#sameSign(II)Z" _root_.spec.ConvBoolIntKt.sameSign

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvBoolIntKt#toInt(Z)I" _root_.spec.ConvBoolIntKt.toInt

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvBoolIntKt#toLong(Z)J" _root_.spec.ConvBoolIntKt.toLong

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvBoolIntKt#weighted(ZZZ)I" _root_.spec.ConvBoolIntKt.weighted

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvBoolIntKt#xorBool(ZZ)Z" _root_.spec.ConvBoolIntKt.xorBool

-- tv-method: "spec.ConvBoolIntKt#bitSet(II)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iand,op.icmpeq,op.ishr,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.ConvBoolIntKt.bitSet.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvBoolIntKt#bitSet(II)Z" _root_.spec.ConvBoolIntKt.bitSet [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvBoolIntKt#boolPlus(ZZ)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.icmpeq,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.ConvBoolIntKt.boolPlus.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvBoolIntKt#boolPlus(ZZ)I" _root_.spec.ConvBoolIntKt.boolPlus [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvBoolIntKt#countTrue(III)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvBoolIntKt.countTrue.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvBoolIntKt#countTrue(III)I" _root_.spec.ConvBoolIntKt.countTrue [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvBoolIntKt#implies(ZZ)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.icmpne,op.ofBool,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.ConvBoolIntKt.implies.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvBoolIntKt#implies(ZZ)Z" _root_.spec.ConvBoolIntKt.implies [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvBoolIntKt#isNeg(J)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpge,op.lcmp,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem spec.ConvBoolIntKt.isNeg.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvBoolIntKt#isNeg(J)Z" _root_.spec.ConvBoolIntKt.isNeg [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvBoolIntKt#nonZero(I)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.ConvBoolIntKt.nonZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvBoolIntKt#nonZero(I)Z" _root_.spec.ConvBoolIntKt.nonZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvBoolIntKt#notBool(Z)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpne,op.ofBool,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.ConvBoolIntKt.notBool.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvBoolIntKt#notBool(Z)Z" _root_.spec.ConvBoolIntKt.notBool [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvBoolIntKt#roundTrip(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpeq,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvBoolIntKt.roundTrip.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvBoolIntKt#roundTrip(I)I" _root_.spec.ConvBoolIntKt.roundTrip [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvBoolIntKt#roundTripBool(Z)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.ConvBoolIntKt.roundTripBool.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvBoolIntKt#roundTripBool(Z)Z" _root_.spec.ConvBoolIntKt.roundTripBool [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvBoolIntKt#sameSign(II)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.icmpne,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.ConvBoolIntKt.sameSign.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvBoolIntKt#sameSign(II)Z" _root_.spec.ConvBoolIntKt.sameSign [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvBoolIntKt#toInt(Z)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.ConvBoolIntKt.toInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvBoolIntKt#toInt(Z)I" _root_.spec.ConvBoolIntKt.toInt [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvBoolIntKt#toLong(Z)J"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem spec.ConvBoolIntKt.toLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvBoolIntKt#toLong(Z)J" _root_.spec.ConvBoolIntKt.toLong [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvBoolIntKt#weighted(ZZZ)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpeq,op.ior,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.ConvBoolIntKt.weighted.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvBoolIntKt#weighted(ZZZ)I" _root_.spec.ConvBoolIntKt.weighted [] [(.inRange 0), (.inRange 1), (.inRange 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvBoolIntKt#xorBool(ZZ)Z"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.ixor,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.ConvBoolIntKt.xorBool.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvBoolIntKt#xorBool(ZZ)Z" _root_.spec.ConvBoolIntKt.xorBool [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
