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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Checks#deadAllocUse(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Checks#deadArm([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Checks#deadArmStore([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Checks#deadRead(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Checks#deadStore(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Checks#divThenIdx([III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Checks#idxOfIdx([I[II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Checks#idxThenDiv([III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Checks#lenOfNullDead(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Checks#nestedChecks([[III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Checks#newsize(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Checks#newsizeTwo(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Checks#sizeFromElem([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Checks#storeChecks([[IIII)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#deadAllocUse(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#deadArm([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#deadArmStore([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#deadRead(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#deadStore(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#divThenIdx([III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#idxOfIdx([I[II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#idxThenDiv([III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#lenOfNullDead(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#nestedChecks([[III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#newsize(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#newsizeTwo(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#sizeFromElem([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#storeChecks([[IIII)V"

achates_tv_activation_root _root_.Ir.doc "review.Checks#deadAllocUse(I)I"

achates_tv_active_leaf "active:review.Checks#deadAllocUse(I)I:0" ["review.Checks#deadAllocUse(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Checks#deadAllocUse(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Checks#deadAllocUse(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Checks#deadAllocUse(I)I:0") "review.Checks#deadAllocUse(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Checks#deadAllocUse(I)I") (achates_tv_active% "active:review.Checks#deadAllocUse(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#deadAllocUse(I)I:0") (achates_tv_active% "active:review.Checks#deadAllocUse(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#deadAllocUse(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Checks#deadAllocUse(I)I" (achates_tv_active% "active:review.Checks#deadAllocUse(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Checks#deadAllocUse(I)I" (achates_tv_active% "active:review.Checks#deadAllocUse(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Checks#deadAllocUse(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Checks#deadAllocUse(I)I"

achates_tv_route_record _root_.Ir.doc "review.Checks#deadAllocUse(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#deadAllocUse(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#deadAllocUse(I)I:0") "review.Checks#deadAllocUse(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#deadAllocUse(I)I:0") (achates_tv_active% "active:review.Checks#deadAllocUse(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#deadAllocUse(I)I:0") "review.Checks#deadAllocUse(I)I"

achates_tv_words _root_.Ir.doc "review.Checks#deadAllocUse(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Checks#deadArm([I)I"

achates_tv_active_leaf "active:review.Checks#deadArm([I)I:0" ["review.Checks#deadArm([I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Checks#deadArm([I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Checks#deadArm([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Checks#deadArm([I)I:0") "review.Checks#deadArm([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Checks#deadArm([I)I") (achates_tv_active% "active:review.Checks#deadArm([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#deadArm([I)I:0") (achates_tv_active% "active:review.Checks#deadArm([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#deadArm([I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Checks#deadArm([I)I" (achates_tv_active% "active:review.Checks#deadArm([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Checks#deadArm([I)I" (achates_tv_active% "active:review.Checks#deadArm([I)I:0")

achates_tv_reads _root_.Ir.doc "review.Checks#deadArm([I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Checks#deadArm([I)I"

achates_tv_route_record _root_.Ir.doc "review.Checks#deadArm([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#deadArm([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#deadArm([I)I:0") "review.Checks#deadArm([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#deadArm([I)I:0") (achates_tv_active% "active:review.Checks#deadArm([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#deadArm([I)I:0") "review.Checks#deadArm([I)I"

achates_tv_words _root_.Ir.doc "review.Checks#deadArm([I)I"

achates_tv_activation_root _root_.Ir.doc "review.Checks#deadArmStore([II)V"

achates_tv_active_leaf "active:review.Checks#deadArmStore([II)V:0" ["review.Checks#deadArmStore([II)V"]

achates_tv_order_key (achates_tv_active% "active:review.Checks#deadArmStore([II)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Checks#deadArmStore([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Checks#deadArmStore([II)V:0") "review.Checks#deadArmStore([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Checks#deadArmStore([II)V") (achates_tv_active% "active:review.Checks#deadArmStore([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#deadArmStore([II)V:0") (achates_tv_active% "active:review.Checks#deadArmStore([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#deadArmStore([II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Checks#deadArmStore([II)V" (achates_tv_active% "active:review.Checks#deadArmStore([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Checks#deadArmStore([II)V" (achates_tv_active% "active:review.Checks#deadArmStore([II)V:0")

achates_tv_reads _root_.Ir.doc "review.Checks#deadArmStore([II)V"

achates_tv_empty_reads _root_.Ir.doc "review.Checks#deadArmStore([II)V"

achates_tv_route_record _root_.Ir.doc "review.Checks#deadArmStore([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#deadArmStore([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#deadArmStore([II)V:0") "review.Checks#deadArmStore([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#deadArmStore([II)V:0") (achates_tv_active% "active:review.Checks#deadArmStore([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#deadArmStore([II)V:0") "review.Checks#deadArmStore([II)V"

achates_tv_words _root_.Ir.doc "review.Checks#deadArmStore([II)V"

achates_tv_activation_root _root_.Ir.doc "review.Checks#deadRead(I)I"

achates_tv_active_leaf "active:review.Checks#deadRead(I)I:0" ["review.Checks#deadRead(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Checks#deadRead(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Checks#deadRead(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Checks#deadRead(I)I:0") "review.Checks#deadRead(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Checks#deadRead(I)I") (achates_tv_active% "active:review.Checks#deadRead(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#deadRead(I)I:0") (achates_tv_active% "active:review.Checks#deadRead(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#deadRead(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Checks#deadRead(I)I" (achates_tv_active% "active:review.Checks#deadRead(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Checks#deadRead(I)I" (achates_tv_active% "active:review.Checks#deadRead(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Checks#deadRead(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Checks#deadRead(I)I"

achates_tv_route_record _root_.Ir.doc "review.Checks#deadRead(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#deadRead(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#deadRead(I)I:0") "review.Checks#deadRead(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#deadRead(I)I:0") (achates_tv_active% "active:review.Checks#deadRead(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#deadRead(I)I:0") "review.Checks#deadRead(I)I"

achates_tv_words _root_.Ir.doc "review.Checks#deadRead(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Checks#deadStore(I)I"

achates_tv_active_leaf "active:review.Checks#deadStore(I)I:0" ["review.Checks#deadStore(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Checks#deadStore(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Checks#deadStore(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Checks#deadStore(I)I:0") "review.Checks#deadStore(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Checks#deadStore(I)I") (achates_tv_active% "active:review.Checks#deadStore(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#deadStore(I)I:0") (achates_tv_active% "active:review.Checks#deadStore(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#deadStore(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Checks#deadStore(I)I" (achates_tv_active% "active:review.Checks#deadStore(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Checks#deadStore(I)I" (achates_tv_active% "active:review.Checks#deadStore(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Checks#deadStore(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Checks#deadStore(I)I"

achates_tv_route_record _root_.Ir.doc "review.Checks#deadStore(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#deadStore(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#deadStore(I)I:0") "review.Checks#deadStore(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#deadStore(I)I:0") (achates_tv_active% "active:review.Checks#deadStore(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#deadStore(I)I:0") "review.Checks#deadStore(I)I"

achates_tv_words _root_.Ir.doc "review.Checks#deadStore(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Checks#divThenIdx([III)I"

achates_tv_active_leaf "active:review.Checks#divThenIdx([III)I:0" ["review.Checks#divThenIdx([III)I"]

achates_tv_order_key (achates_tv_active% "active:review.Checks#divThenIdx([III)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Checks#divThenIdx([III)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Checks#divThenIdx([III)I:0") "review.Checks#divThenIdx([III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Checks#divThenIdx([III)I") (achates_tv_active% "active:review.Checks#divThenIdx([III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#divThenIdx([III)I:0") (achates_tv_active% "active:review.Checks#divThenIdx([III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#divThenIdx([III)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Checks#divThenIdx([III)I" (achates_tv_active% "active:review.Checks#divThenIdx([III)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Checks#divThenIdx([III)I" (achates_tv_active% "active:review.Checks#divThenIdx([III)I:0")

achates_tv_reads _root_.Ir.doc "review.Checks#divThenIdx([III)I"

achates_tv_empty_reads _root_.Ir.doc "review.Checks#divThenIdx([III)I"

achates_tv_route_record _root_.Ir.doc "review.Checks#divThenIdx([III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#divThenIdx([III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#divThenIdx([III)I:0") "review.Checks#divThenIdx([III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#divThenIdx([III)I:0") (achates_tv_active% "active:review.Checks#divThenIdx([III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#divThenIdx([III)I:0") "review.Checks#divThenIdx([III)I"

achates_tv_words _root_.Ir.doc "review.Checks#divThenIdx([III)I"

achates_tv_activation_root _root_.Ir.doc "review.Checks#idxOfIdx([I[II)I"

achates_tv_active_leaf "active:review.Checks#idxOfIdx([I[II)I:0" ["review.Checks#idxOfIdx([I[II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Checks#idxOfIdx([I[II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Checks#idxOfIdx([I[II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Checks#idxOfIdx([I[II)I:0") "review.Checks#idxOfIdx([I[II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Checks#idxOfIdx([I[II)I") (achates_tv_active% "active:review.Checks#idxOfIdx([I[II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#idxOfIdx([I[II)I:0") (achates_tv_active% "active:review.Checks#idxOfIdx([I[II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#idxOfIdx([I[II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Checks#idxOfIdx([I[II)I" (achates_tv_active% "active:review.Checks#idxOfIdx([I[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Checks#idxOfIdx([I[II)I" (achates_tv_active% "active:review.Checks#idxOfIdx([I[II)I:0")

achates_tv_reads _root_.Ir.doc "review.Checks#idxOfIdx([I[II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Checks#idxOfIdx([I[II)I"

achates_tv_route_record _root_.Ir.doc "review.Checks#idxOfIdx([I[II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#idxOfIdx([I[II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#idxOfIdx([I[II)I:0") "review.Checks#idxOfIdx([I[II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#idxOfIdx([I[II)I:0") (achates_tv_active% "active:review.Checks#idxOfIdx([I[II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#idxOfIdx([I[II)I:0") "review.Checks#idxOfIdx([I[II)I"

achates_tv_words _root_.Ir.doc "review.Checks#idxOfIdx([I[II)I"

achates_tv_activation_root _root_.Ir.doc "review.Checks#idxThenDiv([III)I"

achates_tv_active_leaf "active:review.Checks#idxThenDiv([III)I:0" ["review.Checks#idxThenDiv([III)I"]

achates_tv_order_key (achates_tv_active% "active:review.Checks#idxThenDiv([III)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Checks#idxThenDiv([III)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Checks#idxThenDiv([III)I:0") "review.Checks#idxThenDiv([III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Checks#idxThenDiv([III)I") (achates_tv_active% "active:review.Checks#idxThenDiv([III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#idxThenDiv([III)I:0") (achates_tv_active% "active:review.Checks#idxThenDiv([III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#idxThenDiv([III)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Checks#idxThenDiv([III)I" (achates_tv_active% "active:review.Checks#idxThenDiv([III)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Checks#idxThenDiv([III)I" (achates_tv_active% "active:review.Checks#idxThenDiv([III)I:0")

achates_tv_reads _root_.Ir.doc "review.Checks#idxThenDiv([III)I"

achates_tv_empty_reads _root_.Ir.doc "review.Checks#idxThenDiv([III)I"

achates_tv_route_record _root_.Ir.doc "review.Checks#idxThenDiv([III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#idxThenDiv([III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#idxThenDiv([III)I:0") "review.Checks#idxThenDiv([III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#idxThenDiv([III)I:0") (achates_tv_active% "active:review.Checks#idxThenDiv([III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#idxThenDiv([III)I:0") "review.Checks#idxThenDiv([III)I"

achates_tv_words _root_.Ir.doc "review.Checks#idxThenDiv([III)I"

achates_tv_activation_root _root_.Ir.doc "review.Checks#lenOfNullDead(I)I"

achates_tv_active_leaf "active:review.Checks#lenOfNullDead(I)I:0" ["review.Checks#lenOfNullDead(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Checks#lenOfNullDead(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Checks#lenOfNullDead(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Checks#lenOfNullDead(I)I:0") "review.Checks#lenOfNullDead(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Checks#lenOfNullDead(I)I") (achates_tv_active% "active:review.Checks#lenOfNullDead(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#lenOfNullDead(I)I:0") (achates_tv_active% "active:review.Checks#lenOfNullDead(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#lenOfNullDead(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Checks#lenOfNullDead(I)I" (achates_tv_active% "active:review.Checks#lenOfNullDead(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Checks#lenOfNullDead(I)I" (achates_tv_active% "active:review.Checks#lenOfNullDead(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Checks#lenOfNullDead(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Checks#lenOfNullDead(I)I"

achates_tv_route_record _root_.Ir.doc "review.Checks#lenOfNullDead(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#lenOfNullDead(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#lenOfNullDead(I)I:0") "review.Checks#lenOfNullDead(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#lenOfNullDead(I)I:0") (achates_tv_active% "active:review.Checks#lenOfNullDead(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#lenOfNullDead(I)I:0") "review.Checks#lenOfNullDead(I)I"

achates_tv_words _root_.Ir.doc "review.Checks#lenOfNullDead(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Checks#nestedChecks([[III)I"

achates_tv_active_leaf "active:review.Checks#nestedChecks([[III)I:0" ["review.Checks#nestedChecks([[III)I"]

achates_tv_order_key (achates_tv_active% "active:review.Checks#nestedChecks([[III)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Checks#nestedChecks([[III)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Checks#nestedChecks([[III)I:0") "review.Checks#nestedChecks([[III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Checks#nestedChecks([[III)I") (achates_tv_active% "active:review.Checks#nestedChecks([[III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#nestedChecks([[III)I:0") (achates_tv_active% "active:review.Checks#nestedChecks([[III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#nestedChecks([[III)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Checks#nestedChecks([[III)I" (achates_tv_active% "active:review.Checks#nestedChecks([[III)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Checks#nestedChecks([[III)I" (achates_tv_active% "active:review.Checks#nestedChecks([[III)I:0")

achates_tv_reads _root_.Ir.doc "review.Checks#nestedChecks([[III)I"

achates_tv_empty_reads _root_.Ir.doc "review.Checks#nestedChecks([[III)I"

achates_tv_route_record _root_.Ir.doc "review.Checks#nestedChecks([[III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#nestedChecks([[III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#nestedChecks([[III)I:0") "review.Checks#nestedChecks([[III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#nestedChecks([[III)I:0") (achates_tv_active% "active:review.Checks#nestedChecks([[III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#nestedChecks([[III)I:0") "review.Checks#nestedChecks([[III)I"

achates_tv_words _root_.Ir.doc "review.Checks#nestedChecks([[III)I"

achates_tv_activation_root _root_.Ir.doc "review.Checks#newsize(I)I"

achates_tv_active_leaf "active:review.Checks#newsize(I)I:0" ["review.Checks#newsize(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Checks#newsize(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Checks#newsize(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Checks#newsize(I)I:0") "review.Checks#newsize(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Checks#newsize(I)I") (achates_tv_active% "active:review.Checks#newsize(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#newsize(I)I:0") (achates_tv_active% "active:review.Checks#newsize(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#newsize(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Checks#newsize(I)I" (achates_tv_active% "active:review.Checks#newsize(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Checks#newsize(I)I" (achates_tv_active% "active:review.Checks#newsize(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Checks#newsize(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Checks#newsize(I)I"

achates_tv_route_record _root_.Ir.doc "review.Checks#newsize(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#newsize(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#newsize(I)I:0") "review.Checks#newsize(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#newsize(I)I:0") (achates_tv_active% "active:review.Checks#newsize(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#newsize(I)I:0") "review.Checks#newsize(I)I"

achates_tv_words _root_.Ir.doc "review.Checks#newsize(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Checks#newsizeTwo(II)I"

achates_tv_active_leaf "active:review.Checks#newsizeTwo(II)I:0" ["review.Checks#newsizeTwo(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Checks#newsizeTwo(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Checks#newsizeTwo(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Checks#newsizeTwo(II)I:0") "review.Checks#newsizeTwo(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Checks#newsizeTwo(II)I") (achates_tv_active% "active:review.Checks#newsizeTwo(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#newsizeTwo(II)I:0") (achates_tv_active% "active:review.Checks#newsizeTwo(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#newsizeTwo(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Checks#newsizeTwo(II)I" (achates_tv_active% "active:review.Checks#newsizeTwo(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Checks#newsizeTwo(II)I" (achates_tv_active% "active:review.Checks#newsizeTwo(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Checks#newsizeTwo(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Checks#newsizeTwo(II)I"

achates_tv_route_record _root_.Ir.doc "review.Checks#newsizeTwo(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#newsizeTwo(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#newsizeTwo(II)I:0") "review.Checks#newsizeTwo(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#newsizeTwo(II)I:0") (achates_tv_active% "active:review.Checks#newsizeTwo(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#newsizeTwo(II)I:0") "review.Checks#newsizeTwo(II)I"

achates_tv_words _root_.Ir.doc "review.Checks#newsizeTwo(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Checks#sizeFromElem([II)I"

achates_tv_active_leaf "active:review.Checks#sizeFromElem([II)I:0" ["review.Checks#sizeFromElem([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Checks#sizeFromElem([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Checks#sizeFromElem([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Checks#sizeFromElem([II)I:0") "review.Checks#sizeFromElem([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Checks#sizeFromElem([II)I") (achates_tv_active% "active:review.Checks#sizeFromElem([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#sizeFromElem([II)I:0") (achates_tv_active% "active:review.Checks#sizeFromElem([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#sizeFromElem([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Checks#sizeFromElem([II)I" (achates_tv_active% "active:review.Checks#sizeFromElem([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Checks#sizeFromElem([II)I" (achates_tv_active% "active:review.Checks#sizeFromElem([II)I:0")

achates_tv_reads _root_.Ir.doc "review.Checks#sizeFromElem([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Checks#sizeFromElem([II)I"

achates_tv_route_record _root_.Ir.doc "review.Checks#sizeFromElem([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#sizeFromElem([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#sizeFromElem([II)I:0") "review.Checks#sizeFromElem([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#sizeFromElem([II)I:0") (achates_tv_active% "active:review.Checks#sizeFromElem([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#sizeFromElem([II)I:0") "review.Checks#sizeFromElem([II)I"

achates_tv_words _root_.Ir.doc "review.Checks#sizeFromElem([II)I"

achates_tv_activation_root _root_.Ir.doc "review.Checks#storeChecks([[IIII)V"

achates_tv_active_leaf "active:review.Checks#storeChecks([[IIII)V:0" ["review.Checks#storeChecks([[IIII)V"]

achates_tv_order_key (achates_tv_active% "active:review.Checks#storeChecks([[IIII)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Checks#storeChecks([[IIII)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Checks#storeChecks([[IIII)V:0") "review.Checks#storeChecks([[IIII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Checks#storeChecks([[IIII)V") (achates_tv_active% "active:review.Checks#storeChecks([[IIII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#storeChecks([[IIII)V:0") (achates_tv_active% "active:review.Checks#storeChecks([[IIII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#storeChecks([[IIII)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Checks#storeChecks([[IIII)V" (achates_tv_active% "active:review.Checks#storeChecks([[IIII)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Checks#storeChecks([[IIII)V" (achates_tv_active% "active:review.Checks#storeChecks([[IIII)V:0")

achates_tv_reads _root_.Ir.doc "review.Checks#storeChecks([[IIII)V"

achates_tv_empty_reads _root_.Ir.doc "review.Checks#storeChecks([[IIII)V"

achates_tv_route_record _root_.Ir.doc "review.Checks#storeChecks([[IIII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#storeChecks([[IIII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#storeChecks([[IIII)V:0") "review.Checks#storeChecks([[IIII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#storeChecks([[IIII)V:0") (achates_tv_active% "active:review.Checks#storeChecks([[IIII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Checks#storeChecks([[IIII)V:0") "review.Checks#storeChecks([[IIII)V"

achates_tv_words _root_.Ir.doc "review.Checks#storeChecks([[IIII)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Checks#deadAllocUse(I)I" _root_.review.Checks.deadAllocUse

achates_tv_scalar_entry _root_.Ir.doc "review.Checks#deadArm([I)I" _root_.review.Checks.deadArm

achates_tv_scalar_entry _root_.Ir.doc "review.Checks#deadArmStore([II)V" _root_.review.Checks.deadArmStore

achates_tv_scalar_entry _root_.Ir.doc "review.Checks#deadRead(I)I" _root_.review.Checks.deadRead

achates_tv_scalar_entry _root_.Ir.doc "review.Checks#deadStore(I)I" _root_.review.Checks.deadStore

achates_tv_scalar_entry _root_.Ir.doc "review.Checks#divThenIdx([III)I" _root_.review.Checks.divThenIdx

achates_tv_scalar_entry _root_.Ir.doc "review.Checks#idxOfIdx([I[II)I" _root_.review.Checks.idxOfIdx

achates_tv_scalar_entry _root_.Ir.doc "review.Checks#idxThenDiv([III)I" _root_.review.Checks.idxThenDiv

achates_tv_scalar_entry _root_.Ir.doc "review.Checks#lenOfNullDead(I)I" _root_.review.Checks.lenOfNullDead

achates_tv_scalar_entry _root_.Ir.doc "review.Checks#nestedChecks([[III)I" _root_.review.Checks.nestedChecks

achates_tv_scalar_entry _root_.Ir.doc "review.Checks#newsize(I)I" _root_.review.Checks.newsize

achates_tv_scalar_entry _root_.Ir.doc "review.Checks#newsizeTwo(II)I" _root_.review.Checks.newsizeTwo

achates_tv_scalar_entry _root_.Ir.doc "review.Checks#sizeFromElem([II)I" _root_.review.Checks.sizeFromElem

achates_tv_scalar_entry _root_.Ir.doc "review.Checks#storeChecks([[IIII)V" _root_.review.Checks.storeChecks

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#deadAllocUse(I)I" _root_.review.Checks.deadAllocUse _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#deadAllocUse(I)I" _root_.review.Checks.deadAllocUse _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Checks#deadAllocUse(I)I"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem review.Checks.deadAllocUse.tv : _root_.Sem.tv _root_.Ir.doc "review.Checks#deadAllocUse(I)I" _root_.review.Checks.deadAllocUse [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#deadArm([I)I" _root_.review.Checks.deadArm _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#deadArm([I)I" _root_.review.Checks.deadArm _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Checks#deadArm([I)I"
-- tv-kinds: cond.nullcmp,expr.alen,expr.const,expr.load,op.notnull,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Checks.deadArm.tv : _root_.Sem.tv _root_.Ir.doc "review.Checks#deadArm([I)I" _root_.review.Checks.deadArm [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#deadArmStore([II)V" _root_.review.Checks.deadArmStore _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#deadArmStore([II)V" _root_.review.Checks.deadArmStore _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Checks#deadArmStore([II)V"
-- tv-kinds: cond.nullcmp,expr.const,expr.load,expr.unop,op.ineg,op.notnull,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Checks.deadArmStore.tv : _root_.Sem.tv _root_.Ir.doc "review.Checks#deadArmStore([II)V" _root_.review.Checks.deadArmStore [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#deadRead(I)I" _root_.review.Checks.deadRead _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#deadRead(I)I" _root_.review.Checks.deadRead _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Checks#deadRead(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Checks.deadRead.tv : _root_.Sem.tv _root_.Ir.doc "review.Checks#deadRead(I)I" _root_.review.Checks.deadRead [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#deadStore(I)I" _root_.review.Checks.deadStore _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#deadStore(I)I" _root_.review.Checks.deadStore _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Checks#deadStore(I)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem review.Checks.deadStore.tv : _root_.Sem.tv _root_.Ir.doc "review.Checks#deadStore(I)I" _root_.review.Checks.deadStore [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#divThenIdx([III)I" _root_.review.Checks.divThenIdx _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#divThenIdx([III)I" _root_.review.Checks.divThenIdx _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Checks#divThenIdx([III)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.elem,place.local,stmt.assign,stmt.check.divisor,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Checks.divThenIdx.tv : _root_.Sem.tv _root_.Ir.doc "review.Checks#divThenIdx([III)I" _root_.review.Checks.divThenIdx [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#idxOfIdx([I[II)I" _root_.review.Checks.idxOfIdx _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#idxOfIdx([I[II)I" _root_.review.Checks.idxOfIdx _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Checks#idxOfIdx([I[II)I"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Checks.idxOfIdx.tv : _root_.Sem.tv _root_.Ir.doc "review.Checks#idxOfIdx([I[II)I" _root_.review.Checks.idxOfIdx [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#idxThenDiv([III)I" _root_.review.Checks.idxThenDiv _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#idxThenDiv([III)I" _root_.review.Checks.idxThenDiv _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Checks#idxThenDiv([III)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.elem,place.local,stmt.assign,stmt.check.divisor,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Checks.idxThenDiv.tv : _root_.Sem.tv _root_.Ir.doc "review.Checks#idxThenDiv([III)I" _root_.review.Checks.idxThenDiv [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#lenOfNullDead(I)I" _root_.review.Checks.lenOfNullDead _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#lenOfNullDead(I)I" _root_.review.Checks.lenOfNullDead _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Checks#lenOfNullDead(I)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Checks.lenOfNullDead.tv : _root_.Sem.tv _root_.Ir.doc "review.Checks#lenOfNullDead(I)I" _root_.review.Checks.lenOfNullDead [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#nestedChecks([[III)I" _root_.review.Checks.nestedChecks _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#nestedChecks([[III)I" _root_.review.Checks.nestedChecks _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Checks#nestedChecks([[III)I"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Checks.nestedChecks.tv : _root_.Sem.tv _root_.Ir.doc "review.Checks#nestedChecks([[III)I" _root_.review.Checks.nestedChecks [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#newsize(I)I" _root_.review.Checks.newsize _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#newsize(I)I" _root_.review.Checks.newsize _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Checks#newsize(I)I"
-- tv-kinds: expr.alen,expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Checks.newsize.tv : _root_.Sem.tv _root_.Ir.doc "review.Checks#newsize(I)I" _root_.review.Checks.newsize [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#newsizeTwo(II)I" _root_.review.Checks.newsizeTwo _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#newsizeTwo(II)I" _root_.review.Checks.newsizeTwo _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Checks#newsizeTwo(II)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,expr.multianewarray,op.iadd,op.imul,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Checks.newsizeTwo.tv : _root_.Sem.tv _root_.Ir.doc "review.Checks#newsizeTwo(II)I" _root_.review.Checks.newsizeTwo [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#sizeFromElem([II)I" _root_.review.Checks.sizeFromElem _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#sizeFromElem([II)I" _root_.review.Checks.sizeFromElem _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Checks#sizeFromElem([II)I"
-- tv-kinds: expr.alen,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Checks.sizeFromElem.tv : _root_.Sem.tv _root_.Ir.doc "review.Checks#sizeFromElem([II)I" _root_.review.Checks.sizeFromElem [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#storeChecks([[IIII)V" _root_.review.Checks.storeChecks _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Checks#storeChecks([[IIII)V" _root_.review.Checks.storeChecks _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Checks#storeChecks([[IIII)V"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,place.elem,place.local,stmt.assign,stmt.check.divisor,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Checks.storeChecks.tv : _root_.Sem.tv _root_.Ir.doc "review.Checks#storeChecks([[IIII)V" _root_.review.Checks.storeChecks [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
