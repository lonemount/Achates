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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnVoidKt#earlyReturn([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnVoidKt#fillAll([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnVoidKt#firstMatch([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnVoidKt#noopArray([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnVoidKt#noopScalar(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnVoidKt#twoArrays([I[J)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnVoidKt#zeroFirst([I)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnVoidKt#earlyReturn([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnVoidKt#fillAll([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnVoidKt#firstMatch([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnVoidKt#noopArray([I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnVoidKt#noopScalar(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnVoidKt#twoArrays([I[J)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnVoidKt#zeroFirst([I)V"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnVoidKt#earlyReturn([II)V"

achates_tv_active_leaf "active:spec.ExitReturnVoidKt#earlyReturn([II)V:0" ["spec.ExitReturnVoidKt#earlyReturn([II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnVoidKt#earlyReturn([II)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnVoidKt#earlyReturn([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnVoidKt#earlyReturn([II)V:0") "spec.ExitReturnVoidKt#earlyReturn([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnVoidKt#earlyReturn([II)V") (achates_tv_active% "active:spec.ExitReturnVoidKt#earlyReturn([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#earlyReturn([II)V:0") (achates_tv_active% "active:spec.ExitReturnVoidKt#earlyReturn([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#earlyReturn([II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnVoidKt#earlyReturn([II)V" (achates_tv_active% "active:spec.ExitReturnVoidKt#earlyReturn([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnVoidKt#earlyReturn([II)V" (achates_tv_active% "active:spec.ExitReturnVoidKt#earlyReturn([II)V:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnVoidKt#earlyReturn([II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnVoidKt#earlyReturn([II)V"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnVoidKt#earlyReturn([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#earlyReturn([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#earlyReturn([II)V:0") "spec.ExitReturnVoidKt#earlyReturn([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#earlyReturn([II)V:0") (achates_tv_active% "active:spec.ExitReturnVoidKt#earlyReturn([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#earlyReturn([II)V:0") "spec.ExitReturnVoidKt#earlyReturn([II)V"

achates_tv_words _root_.Ir.doc "spec.ExitReturnVoidKt#earlyReturn([II)V"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnVoidKt#fillAll([II)V"

achates_tv_active_leaf "active:spec.ExitReturnVoidKt#fillAll([II)V:0" ["spec.ExitReturnVoidKt#fillAll([II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnVoidKt#fillAll([II)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnVoidKt#fillAll([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnVoidKt#fillAll([II)V:0") "spec.ExitReturnVoidKt#fillAll([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnVoidKt#fillAll([II)V") (achates_tv_active% "active:spec.ExitReturnVoidKt#fillAll([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#fillAll([II)V:0") (achates_tv_active% "active:spec.ExitReturnVoidKt#fillAll([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#fillAll([II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnVoidKt#fillAll([II)V" (achates_tv_active% "active:spec.ExitReturnVoidKt#fillAll([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnVoidKt#fillAll([II)V" (achates_tv_active% "active:spec.ExitReturnVoidKt#fillAll([II)V:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnVoidKt#fillAll([II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnVoidKt#fillAll([II)V"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnVoidKt#fillAll([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#fillAll([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#fillAll([II)V:0") "spec.ExitReturnVoidKt#fillAll([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#fillAll([II)V:0") (achates_tv_active% "active:spec.ExitReturnVoidKt#fillAll([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#fillAll([II)V:0") "spec.ExitReturnVoidKt#fillAll([II)V"

achates_tv_words _root_.Ir.doc "spec.ExitReturnVoidKt#fillAll([II)V"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnVoidKt#firstMatch([II)V"

achates_tv_active_leaf "active:spec.ExitReturnVoidKt#firstMatch([II)V:0" ["spec.ExitReturnVoidKt#firstMatch([II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnVoidKt#firstMatch([II)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnVoidKt#firstMatch([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnVoidKt#firstMatch([II)V:0") "spec.ExitReturnVoidKt#firstMatch([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnVoidKt#firstMatch([II)V") (achates_tv_active% "active:spec.ExitReturnVoidKt#firstMatch([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#firstMatch([II)V:0") (achates_tv_active% "active:spec.ExitReturnVoidKt#firstMatch([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#firstMatch([II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnVoidKt#firstMatch([II)V" (achates_tv_active% "active:spec.ExitReturnVoidKt#firstMatch([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnVoidKt#firstMatch([II)V" (achates_tv_active% "active:spec.ExitReturnVoidKt#firstMatch([II)V:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnVoidKt#firstMatch([II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnVoidKt#firstMatch([II)V"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnVoidKt#firstMatch([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#firstMatch([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#firstMatch([II)V:0") "spec.ExitReturnVoidKt#firstMatch([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#firstMatch([II)V:0") (achates_tv_active% "active:spec.ExitReturnVoidKt#firstMatch([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#firstMatch([II)V:0") "spec.ExitReturnVoidKt#firstMatch([II)V"

achates_tv_words _root_.Ir.doc "spec.ExitReturnVoidKt#firstMatch([II)V"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnVoidKt#noopArray([I)V"

achates_tv_active_leaf "active:spec.ExitReturnVoidKt#noopArray([I)V:0" ["spec.ExitReturnVoidKt#noopArray([I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnVoidKt#noopArray([I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnVoidKt#noopArray([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnVoidKt#noopArray([I)V:0") "spec.ExitReturnVoidKt#noopArray([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnVoidKt#noopArray([I)V") (achates_tv_active% "active:spec.ExitReturnVoidKt#noopArray([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#noopArray([I)V:0") (achates_tv_active% "active:spec.ExitReturnVoidKt#noopArray([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#noopArray([I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnVoidKt#noopArray([I)V" (achates_tv_active% "active:spec.ExitReturnVoidKt#noopArray([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnVoidKt#noopArray([I)V" (achates_tv_active% "active:spec.ExitReturnVoidKt#noopArray([I)V:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnVoidKt#noopArray([I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnVoidKt#noopArray([I)V"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnVoidKt#noopArray([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#noopArray([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#noopArray([I)V:0") "spec.ExitReturnVoidKt#noopArray([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#noopArray([I)V:0") (achates_tv_active% "active:spec.ExitReturnVoidKt#noopArray([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#noopArray([I)V:0") "spec.ExitReturnVoidKt#noopArray([I)V"

achates_tv_words _root_.Ir.doc "spec.ExitReturnVoidKt#noopArray([I)V"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnVoidKt#noopScalar(I)V"

achates_tv_active_leaf "active:spec.ExitReturnVoidKt#noopScalar(I)V:0" ["spec.ExitReturnVoidKt#noopScalar(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnVoidKt#noopScalar(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnVoidKt#noopScalar(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnVoidKt#noopScalar(I)V:0") "spec.ExitReturnVoidKt#noopScalar(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnVoidKt#noopScalar(I)V") (achates_tv_active% "active:spec.ExitReturnVoidKt#noopScalar(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#noopScalar(I)V:0") (achates_tv_active% "active:spec.ExitReturnVoidKt#noopScalar(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#noopScalar(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnVoidKt#noopScalar(I)V" (achates_tv_active% "active:spec.ExitReturnVoidKt#noopScalar(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnVoidKt#noopScalar(I)V" (achates_tv_active% "active:spec.ExitReturnVoidKt#noopScalar(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnVoidKt#noopScalar(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnVoidKt#noopScalar(I)V"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnVoidKt#noopScalar(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#noopScalar(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#noopScalar(I)V:0") "spec.ExitReturnVoidKt#noopScalar(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#noopScalar(I)V:0") (achates_tv_active% "active:spec.ExitReturnVoidKt#noopScalar(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#noopScalar(I)V:0") "spec.ExitReturnVoidKt#noopScalar(I)V"

achates_tv_words _root_.Ir.doc "spec.ExitReturnVoidKt#noopScalar(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnVoidKt#twoArrays([I[J)V"

achates_tv_active_leaf "active:spec.ExitReturnVoidKt#twoArrays([I[J)V:0" ["spec.ExitReturnVoidKt#twoArrays([I[J)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnVoidKt#twoArrays([I[J)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnVoidKt#twoArrays([I[J)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnVoidKt#twoArrays([I[J)V:0") "spec.ExitReturnVoidKt#twoArrays([I[J)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnVoidKt#twoArrays([I[J)V") (achates_tv_active% "active:spec.ExitReturnVoidKt#twoArrays([I[J)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#twoArrays([I[J)V:0") (achates_tv_active% "active:spec.ExitReturnVoidKt#twoArrays([I[J)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#twoArrays([I[J)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnVoidKt#twoArrays([I[J)V" (achates_tv_active% "active:spec.ExitReturnVoidKt#twoArrays([I[J)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnVoidKt#twoArrays([I[J)V" (achates_tv_active% "active:spec.ExitReturnVoidKt#twoArrays([I[J)V:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnVoidKt#twoArrays([I[J)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnVoidKt#twoArrays([I[J)V"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnVoidKt#twoArrays([I[J)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#twoArrays([I[J)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#twoArrays([I[J)V:0") "spec.ExitReturnVoidKt#twoArrays([I[J)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#twoArrays([I[J)V:0") (achates_tv_active% "active:spec.ExitReturnVoidKt#twoArrays([I[J)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#twoArrays([I[J)V:0") "spec.ExitReturnVoidKt#twoArrays([I[J)V"

achates_tv_words _root_.Ir.doc "spec.ExitReturnVoidKt#twoArrays([I[J)V"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnVoidKt#zeroFirst([I)V"

achates_tv_active_leaf "active:spec.ExitReturnVoidKt#zeroFirst([I)V:0" ["spec.ExitReturnVoidKt#zeroFirst([I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnVoidKt#zeroFirst([I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnVoidKt#zeroFirst([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnVoidKt#zeroFirst([I)V:0") "spec.ExitReturnVoidKt#zeroFirst([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnVoidKt#zeroFirst([I)V") (achates_tv_active% "active:spec.ExitReturnVoidKt#zeroFirst([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#zeroFirst([I)V:0") (achates_tv_active% "active:spec.ExitReturnVoidKt#zeroFirst([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#zeroFirst([I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnVoidKt#zeroFirst([I)V" (achates_tv_active% "active:spec.ExitReturnVoidKt#zeroFirst([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnVoidKt#zeroFirst([I)V" (achates_tv_active% "active:spec.ExitReturnVoidKt#zeroFirst([I)V:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnVoidKt#zeroFirst([I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnVoidKt#zeroFirst([I)V"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnVoidKt#zeroFirst([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#zeroFirst([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#zeroFirst([I)V:0") "spec.ExitReturnVoidKt#zeroFirst([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#zeroFirst([I)V:0") (achates_tv_active% "active:spec.ExitReturnVoidKt#zeroFirst([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnVoidKt#zeroFirst([I)V:0") "spec.ExitReturnVoidKt#zeroFirst([I)V"

achates_tv_words _root_.Ir.doc "spec.ExitReturnVoidKt#zeroFirst([I)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ExitReturnVoidKt.fillAll.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ExitReturnVoidKt.fillAll.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ExitReturnVoidKt.fillAll.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ExitReturnVoidKt.firstMatch.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ExitReturnVoidKt.firstMatch.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ExitReturnVoidKt.firstMatch.loop1

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnVoidKt#earlyReturn([II)V" _root_.spec.ExitReturnVoidKt.earlyReturn

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnVoidKt#fillAll([II)V" _root_.spec.ExitReturnVoidKt.fillAll

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnVoidKt#firstMatch([II)V" _root_.spec.ExitReturnVoidKt.firstMatch

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnVoidKt#noopArray([I)V" _root_.spec.ExitReturnVoidKt.noopArray

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnVoidKt#noopScalar(I)V" _root_.spec.ExitReturnVoidKt.noopScalar

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnVoidKt#twoArrays([I[J)V" _root_.spec.ExitReturnVoidKt.twoArrays

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnVoidKt#zeroFirst([I)V" _root_.spec.ExitReturnVoidKt.zeroFirst

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnVoidKt#earlyReturn([II)V" _root_.spec.ExitReturnVoidKt.earlyReturn _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnVoidKt#earlyReturn([II)V" _root_.spec.ExitReturnVoidKt.earlyReturn _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ExitReturnVoidKt#earlyReturn([II)V"
-- tv-kinds: cond.cmp,expr.alen,expr.const,expr.load,op.icmpge,op.icmplt,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ExitReturnVoidKt.earlyReturn.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnVoidKt#earlyReturn([II)V" _root_.spec.ExitReturnVoidKt.earlyReturn [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnVoidKt#fillAll([II)V" _root_.spec.ExitReturnVoidKt.fillAll _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnVoidKt#fillAll([II)V" _root_.spec.ExitReturnVoidKt.fillAll _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ExitReturnVoidKt#fillAll([II)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ExitReturnVoidKt.fillAll.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnVoidKt#fillAll([II)V" _root_.spec.ExitReturnVoidKt.fillAll [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnVoidKt#firstMatch([II)V" _root_.spec.ExitReturnVoidKt.firstMatch _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnVoidKt#firstMatch([II)V" _root_.spec.ExitReturnVoidKt.firstMatch _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ExitReturnVoidKt#firstMatch([II)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ExitReturnVoidKt.firstMatch.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnVoidKt#firstMatch([II)V" _root_.spec.ExitReturnVoidKt.firstMatch [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnVoidKt#noopArray([I)V" _root_.spec.ExitReturnVoidKt.noopArray _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnVoidKt#noopArray([I)V" _root_.spec.ExitReturnVoidKt.noopArray _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ExitReturnVoidKt#noopArray([I)V"
-- tv-kinds: place.local,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr
-- tv-covered: yes
theorem spec.ExitReturnVoidKt.noopArray.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnVoidKt#noopArray([I)V" _root_.spec.ExitReturnVoidKt.noopArray [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ExitReturnVoidKt#noopScalar(I)V"
-- tv-kinds: stmt.return,type.I,type.V
-- tv-covered: yes
theorem spec.ExitReturnVoidKt.noopScalar.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnVoidKt#noopScalar(I)V" _root_.spec.ExitReturnVoidKt.noopScalar [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnVoidKt#twoArrays([I[J)V" _root_.spec.ExitReturnVoidKt.twoArrays _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnVoidKt#twoArrays([I[J)V" _root_.spec.ExitReturnVoidKt.twoArrays _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ExitReturnVoidKt#twoArrays([I[J)V"
-- tv-kinds: expr.const,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ExitReturnVoidKt.twoArrays.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnVoidKt#twoArrays([I[J)V" _root_.spec.ExitReturnVoidKt.twoArrays [0, 1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnVoidKt#zeroFirst([I)V" _root_.spec.ExitReturnVoidKt.zeroFirst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnVoidKt#zeroFirst([I)V" _root_.spec.ExitReturnVoidKt.zeroFirst _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ExitReturnVoidKt#zeroFirst([I)V"
-- tv-kinds: expr.const,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ExitReturnVoidKt.zeroFirst.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnVoidKt#zeroFirst([I)V" _root_.spec.ExitReturnVoidKt.zeroFirst [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
