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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallVoidKt#callFill([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallVoidKt#callNoop(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallVoidKt#callSwap([I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallVoidKt#callZero([B)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallVoidKt#fill([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallVoidKt#fillRow([[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallVoidKt#fillTwice([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallVoidKt#noop(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallVoidKt#sumFilled(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallVoidKt#swapFirst([I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallVoidKt#zero([B)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoidKt#callFill([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoidKt#callNoop(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoidKt#callSwap([I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoidKt#callZero([B)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoidKt#fill([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoidKt#fillRow([[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoidKt#fillTwice([I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoidKt#noop(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoidKt#sumFilled(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoidKt#swapFirst([I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoidKt#zero([B)V"

achates_tv_activation_root _root_.Ir.doc "spec.CallVoidKt#callFill([II)V"

achates_tv_activation_edge _root_.Ir.doc "spec.CallVoidKt#callFill([II)V" "spec.CallVoidKt#fill([II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CallVoidKt#callFill([II)V" "spec.CallVoidKt#callFill([II)V" "spec.CallVoidKt#fill([II)V"

achates_tv_active_leaf "active:spec.CallVoidKt#callFill([II)V:0" ["spec.CallVoidKt#callFill([II)V", "spec.CallVoidKt#fill([II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.CallVoidKt#callFill([II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallVoidKt#callFill([II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallVoidKt#callFill([II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallVoidKt#callFill([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallVoidKt#callFill([II)V:0") "spec.CallVoidKt#callFill([II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CallVoidKt#callFill([II)V:0") "spec.CallVoidKt#fill([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallVoidKt#callFill([II)V") (achates_tv_active% "active:spec.CallVoidKt#callFill([II)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallVoidKt#fill([II)V") (achates_tv_active% "active:spec.CallVoidKt#callFill([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#callFill([II)V:0") (achates_tv_active% "active:spec.CallVoidKt#callFill([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#callFill([II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallVoidKt#callFill([II)V" (achates_tv_active% "active:spec.CallVoidKt#callFill([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallVoidKt#callFill([II)V" (achates_tv_active% "active:spec.CallVoidKt#callFill([II)V:0")

achates_tv_reads _root_.Ir.doc "spec.CallVoidKt#callFill([II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.CallVoidKt#callFill([II)V"

achates_tv_route_record _root_.Ir.doc "spec.CallVoidKt#callFill([II)V"

achates_tv_route_record _root_.Ir.doc "spec.CallVoidKt#fill([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#callFill([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#callFill([II)V:0") "spec.CallVoidKt#callFill([II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#callFill([II)V:0") "spec.CallVoidKt#fill([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#callFill([II)V:0") (achates_tv_active% "active:spec.CallVoidKt#callFill([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#callFill([II)V:0") "spec.CallVoidKt#callFill([II)V"

achates_tv_words _root_.Ir.doc "spec.CallVoidKt#callFill([II)V"

achates_tv_activation_root _root_.Ir.doc "spec.CallVoidKt#callNoop(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallVoidKt#callNoop(I)I" "spec.CallVoidKt#noop(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CallVoidKt#callNoop(I)I" "spec.CallVoidKt#callNoop(I)I" "spec.CallVoidKt#noop(I)V"

achates_tv_active_leaf "active:spec.CallVoidKt#callNoop(I)I:0" ["spec.CallVoidKt#callNoop(I)I", "spec.CallVoidKt#noop(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.CallVoidKt#callNoop(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallVoidKt#callNoop(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallVoidKt#callNoop(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallVoidKt#callNoop(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallVoidKt#callNoop(I)I:0") "spec.CallVoidKt#callNoop(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallVoidKt#callNoop(I)I:0") "spec.CallVoidKt#noop(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallVoidKt#callNoop(I)I") (achates_tv_active% "active:spec.CallVoidKt#callNoop(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallVoidKt#noop(I)V") (achates_tv_active% "active:spec.CallVoidKt#callNoop(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#callNoop(I)I:0") (achates_tv_active% "active:spec.CallVoidKt#callNoop(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#callNoop(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallVoidKt#callNoop(I)I" (achates_tv_active% "active:spec.CallVoidKt#callNoop(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallVoidKt#callNoop(I)I" (achates_tv_active% "active:spec.CallVoidKt#callNoop(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallVoidKt#callNoop(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallVoidKt#callNoop(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallVoidKt#callNoop(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallVoidKt#noop(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#callNoop(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#callNoop(I)I:0") "spec.CallVoidKt#callNoop(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#callNoop(I)I:0") "spec.CallVoidKt#noop(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#callNoop(I)I:0") (achates_tv_active% "active:spec.CallVoidKt#callNoop(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#callNoop(I)I:0") "spec.CallVoidKt#callNoop(I)I"

achates_tv_words _root_.Ir.doc "spec.CallVoidKt#callNoop(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallVoidKt#callSwap([I[I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.CallVoidKt#callSwap([I[I)V" "spec.CallVoidKt#swapFirst([I[I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CallVoidKt#callSwap([I[I)V" "spec.CallVoidKt#callSwap([I[I)V" "spec.CallVoidKt#swapFirst([I[I)V"

achates_tv_active_leaf "active:spec.CallVoidKt#callSwap([I[I)V:0" ["spec.CallVoidKt#callSwap([I[I)V", "spec.CallVoidKt#swapFirst([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.CallVoidKt#callSwap([I[I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallVoidKt#callSwap([I[I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallVoidKt#callSwap([I[I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallVoidKt#callSwap([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallVoidKt#callSwap([I[I)V:0") "spec.CallVoidKt#callSwap([I[I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CallVoidKt#callSwap([I[I)V:0") "spec.CallVoidKt#swapFirst([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallVoidKt#callSwap([I[I)V") (achates_tv_active% "active:spec.CallVoidKt#callSwap([I[I)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallVoidKt#swapFirst([I[I)V") (achates_tv_active% "active:spec.CallVoidKt#callSwap([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#callSwap([I[I)V:0") (achates_tv_active% "active:spec.CallVoidKt#callSwap([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#callSwap([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallVoidKt#callSwap([I[I)V" (achates_tv_active% "active:spec.CallVoidKt#callSwap([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallVoidKt#callSwap([I[I)V" (achates_tv_active% "active:spec.CallVoidKt#callSwap([I[I)V:0")

achates_tv_reads _root_.Ir.doc "spec.CallVoidKt#callSwap([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.CallVoidKt#callSwap([I[I)V"

achates_tv_route_record _root_.Ir.doc "spec.CallVoidKt#callSwap([I[I)V"

achates_tv_route_record _root_.Ir.doc "spec.CallVoidKt#swapFirst([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#callSwap([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#callSwap([I[I)V:0") "spec.CallVoidKt#callSwap([I[I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#callSwap([I[I)V:0") "spec.CallVoidKt#swapFirst([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#callSwap([I[I)V:0") (achates_tv_active% "active:spec.CallVoidKt#callSwap([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#callSwap([I[I)V:0") "spec.CallVoidKt#callSwap([I[I)V"

achates_tv_words _root_.Ir.doc "spec.CallVoidKt#callSwap([I[I)V"

achates_tv_activation_root _root_.Ir.doc "spec.CallVoidKt#callZero([B)V"

achates_tv_activation_edge _root_.Ir.doc "spec.CallVoidKt#callZero([B)V" "spec.CallVoidKt#zero([B)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CallVoidKt#callZero([B)V" "spec.CallVoidKt#callZero([B)V" "spec.CallVoidKt#zero([B)V"

achates_tv_active_leaf "active:spec.CallVoidKt#callZero([B)V:0" ["spec.CallVoidKt#callZero([B)V", "spec.CallVoidKt#zero([B)V"]

achates_tv_order_key (achates_tv_active% "active:spec.CallVoidKt#callZero([B)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallVoidKt#callZero([B)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallVoidKt#callZero([B)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallVoidKt#callZero([B)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallVoidKt#callZero([B)V:0") "spec.CallVoidKt#callZero([B)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CallVoidKt#callZero([B)V:0") "spec.CallVoidKt#zero([B)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallVoidKt#callZero([B)V") (achates_tv_active% "active:spec.CallVoidKt#callZero([B)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallVoidKt#zero([B)V") (achates_tv_active% "active:spec.CallVoidKt#callZero([B)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#callZero([B)V:0") (achates_tv_active% "active:spec.CallVoidKt#callZero([B)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#callZero([B)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallVoidKt#callZero([B)V" (achates_tv_active% "active:spec.CallVoidKt#callZero([B)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallVoidKt#callZero([B)V" (achates_tv_active% "active:spec.CallVoidKt#callZero([B)V:0")

achates_tv_reads _root_.Ir.doc "spec.CallVoidKt#callZero([B)V"

achates_tv_empty_reads _root_.Ir.doc "spec.CallVoidKt#callZero([B)V"

achates_tv_route_record _root_.Ir.doc "spec.CallVoidKt#callZero([B)V"

achates_tv_route_record _root_.Ir.doc "spec.CallVoidKt#zero([B)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#callZero([B)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#callZero([B)V:0") "spec.CallVoidKt#callZero([B)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#callZero([B)V:0") "spec.CallVoidKt#zero([B)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#callZero([B)V:0") (achates_tv_active% "active:spec.CallVoidKt#callZero([B)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#callZero([B)V:0") "spec.CallVoidKt#callZero([B)V"

achates_tv_words _root_.Ir.doc "spec.CallVoidKt#callZero([B)V"

achates_tv_activation_root _root_.Ir.doc "spec.CallVoidKt#fill([II)V"

achates_tv_active_leaf "active:spec.CallVoidKt#fill([II)V:0" ["spec.CallVoidKt#fill([II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.CallVoidKt#fill([II)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallVoidKt#fill([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallVoidKt#fill([II)V:0") "spec.CallVoidKt#fill([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallVoidKt#fill([II)V") (achates_tv_active% "active:spec.CallVoidKt#fill([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#fill([II)V:0") (achates_tv_active% "active:spec.CallVoidKt#fill([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#fill([II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallVoidKt#fill([II)V" (achates_tv_active% "active:spec.CallVoidKt#fill([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallVoidKt#fill([II)V" (achates_tv_active% "active:spec.CallVoidKt#fill([II)V:0")

achates_tv_reads _root_.Ir.doc "spec.CallVoidKt#fill([II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.CallVoidKt#fill([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#fill([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#fill([II)V:0") "spec.CallVoidKt#fill([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#fill([II)V:0") (achates_tv_active% "active:spec.CallVoidKt#fill([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#fill([II)V:0") "spec.CallVoidKt#fill([II)V"

achates_tv_words _root_.Ir.doc "spec.CallVoidKt#fill([II)V"

achates_tv_activation_root _root_.Ir.doc "spec.CallVoidKt#fillRow([[II)V"

achates_tv_activation_edge _root_.Ir.doc "spec.CallVoidKt#fillRow([[II)V" "spec.CallVoidKt#fill([II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CallVoidKt#fillRow([[II)V" "spec.CallVoidKt#fillRow([[II)V" "spec.CallVoidKt#fill([II)V"

achates_tv_active_leaf "active:spec.CallVoidKt#fillRow([[II)V:0" ["spec.CallVoidKt#fill([II)V", "spec.CallVoidKt#fillRow([[II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.CallVoidKt#fillRow([[II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallVoidKt#fillRow([[II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallVoidKt#fillRow([[II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallVoidKt#fillRow([[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallVoidKt#fillRow([[II)V:0") "spec.CallVoidKt#fill([II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CallVoidKt#fillRow([[II)V:0") "spec.CallVoidKt#fillRow([[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallVoidKt#fill([II)V") (achates_tv_active% "active:spec.CallVoidKt#fillRow([[II)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallVoidKt#fillRow([[II)V") (achates_tv_active% "active:spec.CallVoidKt#fillRow([[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#fillRow([[II)V:0") (achates_tv_active% "active:spec.CallVoidKt#fillRow([[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#fillRow([[II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallVoidKt#fillRow([[II)V" (achates_tv_active% "active:spec.CallVoidKt#fillRow([[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallVoidKt#fillRow([[II)V" (achates_tv_active% "active:spec.CallVoidKt#fillRow([[II)V:0")

achates_tv_reads _root_.Ir.doc "spec.CallVoidKt#fillRow([[II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.CallVoidKt#fillRow([[II)V"

achates_tv_route_record _root_.Ir.doc "spec.CallVoidKt#fillRow([[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#fillRow([[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#fillRow([[II)V:0") "spec.CallVoidKt#fill([II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#fillRow([[II)V:0") "spec.CallVoidKt#fillRow([[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#fillRow([[II)V:0") (achates_tv_active% "active:spec.CallVoidKt#fillRow([[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#fillRow([[II)V:0") "spec.CallVoidKt#fillRow([[II)V"

achates_tv_words _root_.Ir.doc "spec.CallVoidKt#fillRow([[II)V"

achates_tv_activation_root _root_.Ir.doc "spec.CallVoidKt#fillTwice([I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.CallVoidKt#fillTwice([I)V" "spec.CallVoidKt#fill([II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CallVoidKt#fillTwice([I)V" "spec.CallVoidKt#fillTwice([I)V" "spec.CallVoidKt#fill([II)V"

achates_tv_active_leaf "active:spec.CallVoidKt#fillTwice([I)V:0" ["spec.CallVoidKt#fill([II)V", "spec.CallVoidKt#fillTwice([I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.CallVoidKt#fillTwice([I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallVoidKt#fillTwice([I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallVoidKt#fillTwice([I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallVoidKt#fillTwice([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallVoidKt#fillTwice([I)V:0") "spec.CallVoidKt#fill([II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CallVoidKt#fillTwice([I)V:0") "spec.CallVoidKt#fillTwice([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallVoidKt#fill([II)V") (achates_tv_active% "active:spec.CallVoidKt#fillTwice([I)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallVoidKt#fillTwice([I)V") (achates_tv_active% "active:spec.CallVoidKt#fillTwice([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#fillTwice([I)V:0") (achates_tv_active% "active:spec.CallVoidKt#fillTwice([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#fillTwice([I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallVoidKt#fillTwice([I)V" (achates_tv_active% "active:spec.CallVoidKt#fillTwice([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallVoidKt#fillTwice([I)V" (achates_tv_active% "active:spec.CallVoidKt#fillTwice([I)V:0")

achates_tv_reads _root_.Ir.doc "spec.CallVoidKt#fillTwice([I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.CallVoidKt#fillTwice([I)V"

achates_tv_route_record _root_.Ir.doc "spec.CallVoidKt#fillTwice([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#fillTwice([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#fillTwice([I)V:0") "spec.CallVoidKt#fill([II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#fillTwice([I)V:0") "spec.CallVoidKt#fillTwice([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#fillTwice([I)V:0") (achates_tv_active% "active:spec.CallVoidKt#fillTwice([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#fillTwice([I)V:0") "spec.CallVoidKt#fillTwice([I)V"

achates_tv_words _root_.Ir.doc "spec.CallVoidKt#fillTwice([I)V"

achates_tv_activation_root _root_.Ir.doc "spec.CallVoidKt#noop(I)V"

achates_tv_active_leaf "active:spec.CallVoidKt#noop(I)V:0" ["spec.CallVoidKt#noop(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.CallVoidKt#noop(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallVoidKt#noop(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallVoidKt#noop(I)V:0") "spec.CallVoidKt#noop(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallVoidKt#noop(I)V") (achates_tv_active% "active:spec.CallVoidKt#noop(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#noop(I)V:0") (achates_tv_active% "active:spec.CallVoidKt#noop(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#noop(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallVoidKt#noop(I)V" (achates_tv_active% "active:spec.CallVoidKt#noop(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallVoidKt#noop(I)V" (achates_tv_active% "active:spec.CallVoidKt#noop(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.CallVoidKt#noop(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.CallVoidKt#noop(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#noop(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#noop(I)V:0") "spec.CallVoidKt#noop(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#noop(I)V:0") (achates_tv_active% "active:spec.CallVoidKt#noop(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#noop(I)V:0") "spec.CallVoidKt#noop(I)V"

achates_tv_words _root_.Ir.doc "spec.CallVoidKt#noop(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.CallVoidKt#sumFilled(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallVoidKt#sumFilled(II)I" "spec.CallVoidKt#fill([II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CallVoidKt#sumFilled(II)I" "spec.CallVoidKt#sumFilled(II)I" "spec.CallVoidKt#fill([II)V"

achates_tv_active_leaf "active:spec.CallVoidKt#sumFilled(II)I:0" ["spec.CallVoidKt#fill([II)V", "spec.CallVoidKt#sumFilled(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallVoidKt#sumFilled(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallVoidKt#sumFilled(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallVoidKt#sumFilled(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallVoidKt#sumFilled(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallVoidKt#sumFilled(II)I:0") "spec.CallVoidKt#fill([II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CallVoidKt#sumFilled(II)I:0") "spec.CallVoidKt#sumFilled(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallVoidKt#fill([II)V") (achates_tv_active% "active:spec.CallVoidKt#sumFilled(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallVoidKt#sumFilled(II)I") (achates_tv_active% "active:spec.CallVoidKt#sumFilled(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#sumFilled(II)I:0") (achates_tv_active% "active:spec.CallVoidKt#sumFilled(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#sumFilled(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallVoidKt#sumFilled(II)I" (achates_tv_active% "active:spec.CallVoidKt#sumFilled(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallVoidKt#sumFilled(II)I" (achates_tv_active% "active:spec.CallVoidKt#sumFilled(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallVoidKt#sumFilled(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallVoidKt#sumFilled(II)I"

achates_tv_route_record _root_.Ir.doc "spec.CallVoidKt#sumFilled(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#sumFilled(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#sumFilled(II)I:0") "spec.CallVoidKt#fill([II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#sumFilled(II)I:0") "spec.CallVoidKt#sumFilled(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#sumFilled(II)I:0") (achates_tv_active% "active:spec.CallVoidKt#sumFilled(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#sumFilled(II)I:0") "spec.CallVoidKt#sumFilled(II)I"

achates_tv_words _root_.Ir.doc "spec.CallVoidKt#sumFilled(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallVoidKt#swapFirst([I[I)V"

achates_tv_active_leaf "active:spec.CallVoidKt#swapFirst([I[I)V:0" ["spec.CallVoidKt#swapFirst([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.CallVoidKt#swapFirst([I[I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallVoidKt#swapFirst([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallVoidKt#swapFirst([I[I)V:0") "spec.CallVoidKt#swapFirst([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallVoidKt#swapFirst([I[I)V") (achates_tv_active% "active:spec.CallVoidKt#swapFirst([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#swapFirst([I[I)V:0") (achates_tv_active% "active:spec.CallVoidKt#swapFirst([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#swapFirst([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallVoidKt#swapFirst([I[I)V" (achates_tv_active% "active:spec.CallVoidKt#swapFirst([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallVoidKt#swapFirst([I[I)V" (achates_tv_active% "active:spec.CallVoidKt#swapFirst([I[I)V:0")

achates_tv_reads _root_.Ir.doc "spec.CallVoidKt#swapFirst([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.CallVoidKt#swapFirst([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#swapFirst([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#swapFirst([I[I)V:0") "spec.CallVoidKt#swapFirst([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#swapFirst([I[I)V:0") (achates_tv_active% "active:spec.CallVoidKt#swapFirst([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#swapFirst([I[I)V:0") "spec.CallVoidKt#swapFirst([I[I)V"

achates_tv_words _root_.Ir.doc "spec.CallVoidKt#swapFirst([I[I)V"

achates_tv_activation_root _root_.Ir.doc "spec.CallVoidKt#zero([B)V"

achates_tv_active_leaf "active:spec.CallVoidKt#zero([B)V:0" ["spec.CallVoidKt#zero([B)V"]

achates_tv_order_key (achates_tv_active% "active:spec.CallVoidKt#zero([B)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallVoidKt#zero([B)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallVoidKt#zero([B)V:0") "spec.CallVoidKt#zero([B)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallVoidKt#zero([B)V") (achates_tv_active% "active:spec.CallVoidKt#zero([B)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#zero([B)V:0") (achates_tv_active% "active:spec.CallVoidKt#zero([B)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#zero([B)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallVoidKt#zero([B)V" (achates_tv_active% "active:spec.CallVoidKt#zero([B)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallVoidKt#zero([B)V" (achates_tv_active% "active:spec.CallVoidKt#zero([B)V:0")

achates_tv_reads _root_.Ir.doc "spec.CallVoidKt#zero([B)V"

achates_tv_empty_reads _root_.Ir.doc "spec.CallVoidKt#zero([B)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#zero([B)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#zero([B)V:0") "spec.CallVoidKt#zero([B)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#zero([B)V:0") (achates_tv_active% "active:spec.CallVoidKt#zero([B)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoidKt#zero([B)V:0") "spec.CallVoidKt#zero([B)V"

achates_tv_words _root_.Ir.doc "spec.CallVoidKt#zero([B)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallVoidKt.fill.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.CallVoidKt.fill.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallVoidKt.fill.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallVoidKt.sumFilled.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.CallVoidKt.sumFilled.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallVoidKt.sumFilled.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallVoidKt.zero.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.CallVoidKt.zero.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallVoidKt.zero.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.CallVoidKt#callFill([II)V" _root_.spec.CallVoidKt.callFill

achates_tv_scalar_entry _root_.Ir.doc "spec.CallVoidKt#callNoop(I)I" _root_.spec.CallVoidKt.callNoop

achates_tv_scalar_entry _root_.Ir.doc "spec.CallVoidKt#callSwap([I[I)V" _root_.spec.CallVoidKt.callSwap

achates_tv_scalar_entry _root_.Ir.doc "spec.CallVoidKt#callZero([B)V" _root_.spec.CallVoidKt.callZero

achates_tv_scalar_entry _root_.Ir.doc "spec.CallVoidKt#fill([II)V" _root_.spec.CallVoidKt.fill

achates_tv_scalar_entry _root_.Ir.doc "spec.CallVoidKt#fillRow([[II)V" _root_.spec.CallVoidKt.fillRow

achates_tv_scalar_entry _root_.Ir.doc "spec.CallVoidKt#fillTwice([I)V" _root_.spec.CallVoidKt.fillTwice

achates_tv_scalar_entry _root_.Ir.doc "spec.CallVoidKt#noop(I)V" _root_.spec.CallVoidKt.noop

achates_tv_scalar_entry _root_.Ir.doc "spec.CallVoidKt#sumFilled(II)I" _root_.spec.CallVoidKt.sumFilled

achates_tv_scalar_entry _root_.Ir.doc "spec.CallVoidKt#swapFirst([I[I)V" _root_.spec.CallVoidKt.swapFirst

achates_tv_scalar_entry _root_.Ir.doc "spec.CallVoidKt#zero([B)V" _root_.spec.CallVoidKt.zero

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoidKt#fill([II)V" _root_.spec.CallVoidKt.fill _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoidKt#fill([II)V" _root_.spec.CallVoidKt.fill _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallVoidKt#fill([II)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.CallVoidKt.fill.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallVoidKt#fill([II)V" _root_.spec.CallVoidKt.fill [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoidKt#callFill([II)V" _root_.spec.CallVoidKt.callFill _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoidKt#callFill([II)V" _root_.spec.CallVoidKt.callFill _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallVoidKt#callFill([II)V"
-- tv-kinds: call.static,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.CallVoidKt.callFill.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallVoidKt#callFill([II)V" _root_.spec.CallVoidKt.callFill [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallVoidKt#noop(I)V"
-- tv-kinds: stmt.return,type.I,type.V
-- tv-covered: yes
theorem spec.CallVoidKt.noop.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallVoidKt#noop(I)V" _root_.spec.CallVoidKt.noop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallVoidKt#callNoop(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.call,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallVoidKt.callNoop.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallVoidKt#callNoop(I)I" _root_.spec.CallVoidKt.callNoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoidKt#swapFirst([I[I)V" _root_.spec.CallVoidKt.swapFirst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoidKt#swapFirst([I[I)V" _root_.spec.CallVoidKt.swapFirst _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallVoidKt#swapFirst([I[I)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.CallVoidKt.swapFirst.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallVoidKt#swapFirst([I[I)V" _root_.spec.CallVoidKt.swapFirst [0, 1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoidKt#callSwap([I[I)V" _root_.spec.CallVoidKt.callSwap _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoidKt#callSwap([I[I)V" _root_.spec.CallVoidKt.callSwap _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallVoidKt#callSwap([I[I)V"
-- tv-kinds: call.static,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.CallVoidKt.callSwap.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallVoidKt#callSwap([I[I)V" _root_.spec.CallVoidKt.callSwap [0, 1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoidKt#zero([B)V" _root_.spec.CallVoidKt.zero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoidKt#zero([B)V" _root_.spec.CallVoidKt.zero _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallVoidKt#zero([B)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.CallVoidKt.zero.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallVoidKt#zero([B)V" _root_.spec.CallVoidKt.zero [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoidKt#callZero([B)V" _root_.spec.CallVoidKt.callZero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoidKt#callZero([B)V" _root_.spec.CallVoidKt.callZero _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallVoidKt#callZero([B)V"
-- tv-kinds: call.static,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.B,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.CallVoidKt.callZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallVoidKt#callZero([B)V" _root_.spec.CallVoidKt.callZero [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoidKt#fillRow([[II)V" _root_.spec.CallVoidKt.fillRow _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoidKt#fillRow([[II)V" _root_.spec.CallVoidKt.fillRow _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallVoidKt#fillRow([[II)V"
-- tv-kinds: call.static,expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.CallVoidKt.fillRow.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallVoidKt#fillRow([[II)V" _root_.spec.CallVoidKt.fillRow [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoidKt#fillTwice([I)V" _root_.spec.CallVoidKt.fillTwice _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoidKt#fillTwice([I)V" _root_.spec.CallVoidKt.fillTwice _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallVoidKt#fillTwice([I)V"
-- tv-kinds: call.static,expr.const,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.CallVoidKt.fillTwice.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallVoidKt#fillTwice([I)V" _root_.spec.CallVoidKt.fillTwice [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoidKt#sumFilled(II)I" _root_.spec.CallVoidKt.sumFilled _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoidKt#sumFilled(II)I" _root_.spec.CallVoidKt.sumFilled _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallVoidKt#sumFilled(II)I"
-- tv-kinds: call.static,cond.cmp,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.call,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.CallVoidKt.sumFilled.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallVoidKt#sumFilled(II)I" _root_.spec.CallVoidKt.sumFilled [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
