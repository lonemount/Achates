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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NullShapes#dupNull(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NullShapes#dupTwo(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NullShapes#ifnullConst(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NullShapes#lenConst()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NullShapes#loopMerge(I[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NullShapes#loopNull(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NullShapes#nullSwapFlush([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NullShapes#swapFlush([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NullShapes#swapNull([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NullShapes#switchNull(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NullShapes#switchTyped(I[I[J)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NullShapes#dupNull(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NullShapes#dupTwo(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NullShapes#ifnullConst(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NullShapes#lenConst()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NullShapes#loopMerge(I[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NullShapes#loopNull(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NullShapes#nullSwapFlush([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NullShapes#swapFlush([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NullShapes#swapNull([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NullShapes#switchNull(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NullShapes#switchTyped(I[I[J)I"

achates_tv_activation_root _root_.Ir.doc "review.NullShapes#dupNull(I)I"

achates_tv_active_leaf "active:review.NullShapes#dupNull(I)I:0" ["review.NullShapes#dupNull(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NullShapes#dupNull(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NullShapes#dupNull(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NullShapes#dupNull(I)I:0") "review.NullShapes#dupNull(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NullShapes#dupNull(I)I") (achates_tv_active% "active:review.NullShapes#dupNull(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#dupNull(I)I:0") (achates_tv_active% "active:review.NullShapes#dupNull(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#dupNull(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NullShapes#dupNull(I)I" (achates_tv_active% "active:review.NullShapes#dupNull(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NullShapes#dupNull(I)I" (achates_tv_active% "active:review.NullShapes#dupNull(I)I:0")

achates_tv_reads _root_.Ir.doc "review.NullShapes#dupNull(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NullShapes#dupNull(I)I"

achates_tv_route_record _root_.Ir.doc "review.NullShapes#dupNull(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#dupNull(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#dupNull(I)I:0") "review.NullShapes#dupNull(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#dupNull(I)I:0") (achates_tv_active% "active:review.NullShapes#dupNull(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#dupNull(I)I:0") "review.NullShapes#dupNull(I)I"

achates_tv_words _root_.Ir.doc "review.NullShapes#dupNull(I)I"

achates_tv_activation_root _root_.Ir.doc "review.NullShapes#dupTwo(I)I"

achates_tv_active_leaf "active:review.NullShapes#dupTwo(I)I:0" ["review.NullShapes#dupTwo(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NullShapes#dupTwo(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NullShapes#dupTwo(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NullShapes#dupTwo(I)I:0") "review.NullShapes#dupTwo(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NullShapes#dupTwo(I)I") (achates_tv_active% "active:review.NullShapes#dupTwo(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#dupTwo(I)I:0") (achates_tv_active% "active:review.NullShapes#dupTwo(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#dupTwo(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NullShapes#dupTwo(I)I" (achates_tv_active% "active:review.NullShapes#dupTwo(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NullShapes#dupTwo(I)I" (achates_tv_active% "active:review.NullShapes#dupTwo(I)I:0")

achates_tv_reads _root_.Ir.doc "review.NullShapes#dupTwo(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NullShapes#dupTwo(I)I"

achates_tv_route_record _root_.Ir.doc "review.NullShapes#dupTwo(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#dupTwo(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#dupTwo(I)I:0") "review.NullShapes#dupTwo(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#dupTwo(I)I:0") (achates_tv_active% "active:review.NullShapes#dupTwo(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#dupTwo(I)I:0") "review.NullShapes#dupTwo(I)I"

achates_tv_words _root_.Ir.doc "review.NullShapes#dupTwo(I)I"

achates_tv_activation_root _root_.Ir.doc "review.NullShapes#ifnullConst(I)I"

achates_tv_active_leaf "active:review.NullShapes#ifnullConst(I)I:0" ["review.NullShapes#ifnullConst(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NullShapes#ifnullConst(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NullShapes#ifnullConst(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NullShapes#ifnullConst(I)I:0") "review.NullShapes#ifnullConst(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NullShapes#ifnullConst(I)I") (achates_tv_active% "active:review.NullShapes#ifnullConst(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#ifnullConst(I)I:0") (achates_tv_active% "active:review.NullShapes#ifnullConst(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#ifnullConst(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NullShapes#ifnullConst(I)I" (achates_tv_active% "active:review.NullShapes#ifnullConst(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NullShapes#ifnullConst(I)I" (achates_tv_active% "active:review.NullShapes#ifnullConst(I)I:0")

achates_tv_reads _root_.Ir.doc "review.NullShapes#ifnullConst(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NullShapes#ifnullConst(I)I"

achates_tv_route_record _root_.Ir.doc "review.NullShapes#ifnullConst(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#ifnullConst(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#ifnullConst(I)I:0") "review.NullShapes#ifnullConst(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#ifnullConst(I)I:0") (achates_tv_active% "active:review.NullShapes#ifnullConst(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#ifnullConst(I)I:0") "review.NullShapes#ifnullConst(I)I"

achates_tv_words _root_.Ir.doc "review.NullShapes#ifnullConst(I)I"

achates_tv_activation_root _root_.Ir.doc "review.NullShapes#lenConst()I"

achates_tv_active_leaf "active:review.NullShapes#lenConst()I:0" ["review.NullShapes#lenConst()I"]

achates_tv_order_key (achates_tv_active% "active:review.NullShapes#lenConst()I:0") 0

achates_tv_order (achates_tv_active% "active:review.NullShapes#lenConst()I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NullShapes#lenConst()I:0") "review.NullShapes#lenConst()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NullShapes#lenConst()I") (achates_tv_active% "active:review.NullShapes#lenConst()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#lenConst()I:0") (achates_tv_active% "active:review.NullShapes#lenConst()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#lenConst()I:0")

achates_tv_activation_included _root_.Ir.doc "review.NullShapes#lenConst()I" (achates_tv_active% "active:review.NullShapes#lenConst()I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NullShapes#lenConst()I" (achates_tv_active% "active:review.NullShapes#lenConst()I:0")

achates_tv_reads _root_.Ir.doc "review.NullShapes#lenConst()I"

achates_tv_empty_reads _root_.Ir.doc "review.NullShapes#lenConst()I"

achates_tv_route_record _root_.Ir.doc "review.NullShapes#lenConst()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#lenConst()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#lenConst()I:0") "review.NullShapes#lenConst()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#lenConst()I:0") (achates_tv_active% "active:review.NullShapes#lenConst()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#lenConst()I:0") "review.NullShapes#lenConst()I"

achates_tv_words _root_.Ir.doc "review.NullShapes#lenConst()I"

achates_tv_activation_root _root_.Ir.doc "review.NullShapes#loopMerge(I[I)I"

achates_tv_active_leaf "active:review.NullShapes#loopMerge(I[I)I:0" ["review.NullShapes#loopMerge(I[I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NullShapes#loopMerge(I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NullShapes#loopMerge(I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NullShapes#loopMerge(I[I)I:0") "review.NullShapes#loopMerge(I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NullShapes#loopMerge(I[I)I") (achates_tv_active% "active:review.NullShapes#loopMerge(I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#loopMerge(I[I)I:0") (achates_tv_active% "active:review.NullShapes#loopMerge(I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#loopMerge(I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NullShapes#loopMerge(I[I)I" (achates_tv_active% "active:review.NullShapes#loopMerge(I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NullShapes#loopMerge(I[I)I" (achates_tv_active% "active:review.NullShapes#loopMerge(I[I)I:0")

achates_tv_reads _root_.Ir.doc "review.NullShapes#loopMerge(I[I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NullShapes#loopMerge(I[I)I"

achates_tv_route_record _root_.Ir.doc "review.NullShapes#loopMerge(I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#loopMerge(I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#loopMerge(I[I)I:0") "review.NullShapes#loopMerge(I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#loopMerge(I[I)I:0") (achates_tv_active% "active:review.NullShapes#loopMerge(I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#loopMerge(I[I)I:0") "review.NullShapes#loopMerge(I[I)I"

achates_tv_words _root_.Ir.doc "review.NullShapes#loopMerge(I[I)I"

achates_tv_activation_root _root_.Ir.doc "review.NullShapes#loopNull(I)I"

achates_tv_active_leaf "active:review.NullShapes#loopNull(I)I:0" ["review.NullShapes#loopNull(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NullShapes#loopNull(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NullShapes#loopNull(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NullShapes#loopNull(I)I:0") "review.NullShapes#loopNull(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NullShapes#loopNull(I)I") (achates_tv_active% "active:review.NullShapes#loopNull(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#loopNull(I)I:0") (achates_tv_active% "active:review.NullShapes#loopNull(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#loopNull(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NullShapes#loopNull(I)I" (achates_tv_active% "active:review.NullShapes#loopNull(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NullShapes#loopNull(I)I" (achates_tv_active% "active:review.NullShapes#loopNull(I)I:0")

achates_tv_reads _root_.Ir.doc "review.NullShapes#loopNull(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NullShapes#loopNull(I)I"

achates_tv_route_record _root_.Ir.doc "review.NullShapes#loopNull(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#loopNull(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#loopNull(I)I:0") "review.NullShapes#loopNull(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#loopNull(I)I:0") (achates_tv_active% "active:review.NullShapes#loopNull(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#loopNull(I)I:0") "review.NullShapes#loopNull(I)I"

achates_tv_words _root_.Ir.doc "review.NullShapes#loopNull(I)I"

achates_tv_activation_root _root_.Ir.doc "review.NullShapes#nullSwapFlush([II)I"

achates_tv_active_leaf "active:review.NullShapes#nullSwapFlush([II)I:0" ["review.NullShapes#nullSwapFlush([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.NullShapes#nullSwapFlush([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NullShapes#nullSwapFlush([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NullShapes#nullSwapFlush([II)I:0") "review.NullShapes#nullSwapFlush([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NullShapes#nullSwapFlush([II)I") (achates_tv_active% "active:review.NullShapes#nullSwapFlush([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#nullSwapFlush([II)I:0") (achates_tv_active% "active:review.NullShapes#nullSwapFlush([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#nullSwapFlush([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NullShapes#nullSwapFlush([II)I" (achates_tv_active% "active:review.NullShapes#nullSwapFlush([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NullShapes#nullSwapFlush([II)I" (achates_tv_active% "active:review.NullShapes#nullSwapFlush([II)I:0")

achates_tv_reads _root_.Ir.doc "review.NullShapes#nullSwapFlush([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.NullShapes#nullSwapFlush([II)I"

achates_tv_route_record _root_.Ir.doc "review.NullShapes#nullSwapFlush([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#nullSwapFlush([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#nullSwapFlush([II)I:0") "review.NullShapes#nullSwapFlush([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#nullSwapFlush([II)I:0") (achates_tv_active% "active:review.NullShapes#nullSwapFlush([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#nullSwapFlush([II)I:0") "review.NullShapes#nullSwapFlush([II)I"

achates_tv_words _root_.Ir.doc "review.NullShapes#nullSwapFlush([II)I"

achates_tv_activation_root _root_.Ir.doc "review.NullShapes#swapFlush([II)I"

achates_tv_active_leaf "active:review.NullShapes#swapFlush([II)I:0" ["review.NullShapes#swapFlush([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.NullShapes#swapFlush([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NullShapes#swapFlush([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NullShapes#swapFlush([II)I:0") "review.NullShapes#swapFlush([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NullShapes#swapFlush([II)I") (achates_tv_active% "active:review.NullShapes#swapFlush([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#swapFlush([II)I:0") (achates_tv_active% "active:review.NullShapes#swapFlush([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#swapFlush([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NullShapes#swapFlush([II)I" (achates_tv_active% "active:review.NullShapes#swapFlush([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NullShapes#swapFlush([II)I" (achates_tv_active% "active:review.NullShapes#swapFlush([II)I:0")

achates_tv_reads _root_.Ir.doc "review.NullShapes#swapFlush([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.NullShapes#swapFlush([II)I"

achates_tv_route_record _root_.Ir.doc "review.NullShapes#swapFlush([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#swapFlush([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#swapFlush([II)I:0") "review.NullShapes#swapFlush([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#swapFlush([II)I:0") (achates_tv_active% "active:review.NullShapes#swapFlush([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#swapFlush([II)I:0") "review.NullShapes#swapFlush([II)I"

achates_tv_words _root_.Ir.doc "review.NullShapes#swapFlush([II)I"

achates_tv_activation_root _root_.Ir.doc "review.NullShapes#swapNull([I)I"

achates_tv_active_leaf "active:review.NullShapes#swapNull([I)I:0" ["review.NullShapes#swapNull([I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NullShapes#swapNull([I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NullShapes#swapNull([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NullShapes#swapNull([I)I:0") "review.NullShapes#swapNull([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NullShapes#swapNull([I)I") (achates_tv_active% "active:review.NullShapes#swapNull([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#swapNull([I)I:0") (achates_tv_active% "active:review.NullShapes#swapNull([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#swapNull([I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NullShapes#swapNull([I)I" (achates_tv_active% "active:review.NullShapes#swapNull([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NullShapes#swapNull([I)I" (achates_tv_active% "active:review.NullShapes#swapNull([I)I:0")

achates_tv_reads _root_.Ir.doc "review.NullShapes#swapNull([I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NullShapes#swapNull([I)I"

achates_tv_route_record _root_.Ir.doc "review.NullShapes#swapNull([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#swapNull([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#swapNull([I)I:0") "review.NullShapes#swapNull([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#swapNull([I)I:0") (achates_tv_active% "active:review.NullShapes#swapNull([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#swapNull([I)I:0") "review.NullShapes#swapNull([I)I"

achates_tv_words _root_.Ir.doc "review.NullShapes#swapNull([I)I"

achates_tv_activation_root _root_.Ir.doc "review.NullShapes#switchNull(I)I"

achates_tv_active_leaf "active:review.NullShapes#switchNull(I)I:0" ["review.NullShapes#switchNull(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NullShapes#switchNull(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NullShapes#switchNull(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NullShapes#switchNull(I)I:0") "review.NullShapes#switchNull(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NullShapes#switchNull(I)I") (achates_tv_active% "active:review.NullShapes#switchNull(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#switchNull(I)I:0") (achates_tv_active% "active:review.NullShapes#switchNull(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#switchNull(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NullShapes#switchNull(I)I" (achates_tv_active% "active:review.NullShapes#switchNull(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NullShapes#switchNull(I)I" (achates_tv_active% "active:review.NullShapes#switchNull(I)I:0")

achates_tv_reads _root_.Ir.doc "review.NullShapes#switchNull(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NullShapes#switchNull(I)I"

achates_tv_route_record _root_.Ir.doc "review.NullShapes#switchNull(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#switchNull(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#switchNull(I)I:0") "review.NullShapes#switchNull(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#switchNull(I)I:0") (achates_tv_active% "active:review.NullShapes#switchNull(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#switchNull(I)I:0") "review.NullShapes#switchNull(I)I"

achates_tv_words _root_.Ir.doc "review.NullShapes#switchNull(I)I"

achates_tv_activation_root _root_.Ir.doc "review.NullShapes#switchTyped(I[I[J)I"

achates_tv_active_leaf "active:review.NullShapes#switchTyped(I[I[J)I:0" ["review.NullShapes#switchTyped(I[I[J)I"]

achates_tv_order_key (achates_tv_active% "active:review.NullShapes#switchTyped(I[I[J)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NullShapes#switchTyped(I[I[J)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NullShapes#switchTyped(I[I[J)I:0") "review.NullShapes#switchTyped(I[I[J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NullShapes#switchTyped(I[I[J)I") (achates_tv_active% "active:review.NullShapes#switchTyped(I[I[J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#switchTyped(I[I[J)I:0") (achates_tv_active% "active:review.NullShapes#switchTyped(I[I[J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#switchTyped(I[I[J)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NullShapes#switchTyped(I[I[J)I" (achates_tv_active% "active:review.NullShapes#switchTyped(I[I[J)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NullShapes#switchTyped(I[I[J)I" (achates_tv_active% "active:review.NullShapes#switchTyped(I[I[J)I:0")

achates_tv_reads _root_.Ir.doc "review.NullShapes#switchTyped(I[I[J)I"

achates_tv_empty_reads _root_.Ir.doc "review.NullShapes#switchTyped(I[I[J)I"

achates_tv_route_record _root_.Ir.doc "review.NullShapes#switchTyped(I[I[J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#switchTyped(I[I[J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#switchTyped(I[I[J)I:0") "review.NullShapes#switchTyped(I[I[J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#switchTyped(I[I[J)I:0") (achates_tv_active% "active:review.NullShapes#switchTyped(I[I[J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullShapes#switchTyped(I[I[J)I:0") "review.NullShapes#switchTyped(I[I[J)I"

achates_tv_words _root_.Ir.doc "review.NullShapes#switchTyped(I[I[J)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullShapes.loopMerge.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.NullShapes.loopMerge.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullShapes.loopMerge.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullShapes.loopNull.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.NullShapes.loopNull.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullShapes.loopNull.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.NullShapes#dupNull(I)I" _root_.review.NullShapes.dupNull

achates_tv_scalar_entry _root_.Ir.doc "review.NullShapes#dupTwo(I)I" _root_.review.NullShapes.dupTwo

achates_tv_scalar_entry _root_.Ir.doc "review.NullShapes#ifnullConst(I)I" _root_.review.NullShapes.ifnullConst

achates_tv_scalar_entry _root_.Ir.doc "review.NullShapes#lenConst()I" _root_.review.NullShapes.lenConst

achates_tv_scalar_entry _root_.Ir.doc "review.NullShapes#loopMerge(I[I)I" _root_.review.NullShapes.loopMerge

achates_tv_scalar_entry _root_.Ir.doc "review.NullShapes#loopNull(I)I" _root_.review.NullShapes.loopNull

achates_tv_scalar_entry _root_.Ir.doc "review.NullShapes#nullSwapFlush([II)I" _root_.review.NullShapes.nullSwapFlush

achates_tv_scalar_entry _root_.Ir.doc "review.NullShapes#swapFlush([II)I" _root_.review.NullShapes.swapFlush

achates_tv_scalar_entry _root_.Ir.doc "review.NullShapes#swapNull([I)I" _root_.review.NullShapes.swapNull

achates_tv_scalar_entry _root_.Ir.doc "review.NullShapes#switchNull(I)I" _root_.review.NullShapes.switchNull

achates_tv_scalar_entry _root_.Ir.doc "review.NullShapes#switchTyped(I[I[J)I" _root_.review.NullShapes.switchTyped

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullShapes#dupNull(I)I" _root_.review.NullShapes.dupNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullShapes#dupNull(I)I" _root_.review.NullShapes.dupNull _root_.Sem.Tv.Direction.backward

-- tv-method: "review.NullShapes#dupNull(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.l2i,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem review.NullShapes.dupNull.tv : _root_.Sem.tv _root_.Ir.doc "review.NullShapes#dupNull(I)I" _root_.review.NullShapes.dupNull [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullShapes#dupTwo(I)I" _root_.review.NullShapes.dupTwo _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullShapes#dupTwo(I)I" _root_.review.NullShapes.dupTwo _root_.Sem.Tv.Direction.backward

-- tv-method: "review.NullShapes#dupTwo(I)I"
-- tv-kinds: expr.const,expr.conv,expr.load,op.l2i,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem review.NullShapes.dupTwo.tv : _root_.Sem.tv _root_.Ir.doc "review.NullShapes#dupTwo(I)I" _root_.review.NullShapes.dupTwo [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullShapes#ifnullConst(I)I" _root_.review.NullShapes.ifnullConst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullShapes#ifnullConst(I)I" _root_.review.NullShapes.ifnullConst _root_.Sem.Tv.Direction.backward

-- tv-method: "review.NullShapes#ifnullConst(I)I"
-- tv-kinds: cond.nullcmp,expr.const,op.notnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.NullShapes.ifnullConst.tv : _root_.Sem.tv _root_.Ir.doc "review.NullShapes#ifnullConst(I)I" _root_.review.NullShapes.ifnullConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullShapes#lenConst()I" _root_.review.NullShapes.lenConst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullShapes#lenConst()I" _root_.review.NullShapes.lenConst _root_.Sem.Tv.Direction.backward

-- tv-method: "review.NullShapes#lenConst()I"
-- tv-kinds: expr.alen,expr.const,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.NullShapes.lenConst.tv : _root_.Sem.tv _root_.Ir.doc "review.NullShapes#lenConst()I" _root_.review.NullShapes.lenConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullShapes#loopMerge(I[I)I" _root_.review.NullShapes.loopMerge _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullShapes#loopMerge(I[I)I" _root_.review.NullShapes.loopMerge _root_.Sem.Tv.Direction.backward

-- tv-method: "review.NullShapes#loopMerge(I[I)I"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmple,op.isnull,place.local,stmt.assign,stmt.break,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.NullShapes.loopMerge.tv : _root_.Sem.tv _root_.Ir.doc "review.NullShapes#loopMerge(I[I)I" _root_.review.NullShapes.loopMerge [] [(.nonnull 1), (.unshared 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullShapes#loopNull(I)I" _root_.review.NullShapes.loopNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullShapes#loopNull(I)I" _root_.review.NullShapes.loopNull _root_.Sem.Tv.Direction.backward

-- tv-method: "review.NullShapes#loopNull(I)I"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isnull,place.local,stmt.assign,stmt.break,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.NullShapes.loopNull.tv : _root_.Sem.tv _root_.Ir.doc "review.NullShapes#loopNull(I)I" _root_.review.NullShapes.loopNull [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullShapes#nullSwapFlush([II)I" _root_.review.NullShapes.nullSwapFlush _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullShapes#nullSwapFlush([II)I" _root_.review.NullShapes.nullSwapFlush _root_.Sem.Tv.Direction.backward

-- tv-method: "review.NullShapes#nullSwapFlush([II)I"
-- tv-kinds: cond.cmp,expr.alen,expr.const,expr.load,op.icmpne,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.NullShapes.nullSwapFlush.tv : _root_.Sem.tv _root_.Ir.doc "review.NullShapes#nullSwapFlush([II)I" _root_.review.NullShapes.nullSwapFlush [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullShapes#swapFlush([II)I" _root_.review.NullShapes.swapFlush _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullShapes#swapFlush([II)I" _root_.review.NullShapes.swapFlush _root_.Sem.Tv.Direction.backward

-- tv-method: "review.NullShapes#swapFlush([II)I"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.alen,expr.const,expr.load,op.icmpne,op.isnull,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.NullShapes.swapFlush.tv : _root_.Sem.tv _root_.Ir.doc "review.NullShapes#swapFlush([II)I" _root_.review.NullShapes.swapFlush [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullShapes#swapNull([I)I" _root_.review.NullShapes.swapNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullShapes#swapNull([I)I" _root_.review.NullShapes.swapNull _root_.Sem.Tv.Direction.backward

-- tv-method: "review.NullShapes#swapNull([I)I"
-- tv-kinds: cond.nullcmp,expr.alen,expr.const,expr.load,op.notnull,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.NullShapes.swapNull.tv : _root_.Sem.tv _root_.Ir.doc "review.NullShapes#swapNull([I)I" _root_.review.NullShapes.swapNull [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullShapes#switchNull(I)I" _root_.review.NullShapes.switchNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullShapes#switchNull(I)I" _root_.review.NullShapes.switchNull _root_.Sem.Tv.Direction.backward

-- tv-method: "review.NullShapes#switchNull(I)I"
-- tv-kinds: cond.nullcmp,expr.const,expr.load,op.isnull,place.local,stmt.if,stmt.return,stmt.switch,type.I,type.arr
-- tv-covered: yes
theorem review.NullShapes.switchNull.tv : _root_.Sem.tv _root_.Ir.doc "review.NullShapes#switchNull(I)I" _root_.review.NullShapes.switchNull [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullShapes#switchTyped(I[I[J)I" _root_.review.NullShapes.switchTyped _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullShapes#switchTyped(I[I[J)I" _root_.review.NullShapes.switchTyped _root_.Sem.Tv.Direction.backward

-- tv-method: "review.NullShapes#switchTyped(I[I[J)I"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.const,expr.load,op.icmpeq,op.notnull,place.local,stmt.assign,stmt.if,stmt.return,stmt.switch,type.I,type.J,type.arr
-- tv-covered: yes
theorem review.NullShapes.switchTyped.tv : _root_.Sem.tv _root_.Ir.doc "review.NullShapes#switchTyped(I[I[J)I" _root_.review.NullShapes.switchTyped [] [(.nonnull 1), (.nonnull 2), (.unshared 1), (.unshared 2), (.disjoint 1 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
