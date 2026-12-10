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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallVoid#callFill([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallVoid#callNoop(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallVoid#callSwap([I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallVoid#callZero([B)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallVoid#fill([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallVoid#fillRow([[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallVoid#fillTwice([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallVoid#noop(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallVoid#sumFilled(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallVoid#swapFirst([I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallVoid#zero([B)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoid#callFill([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoid#callNoop(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoid#callSwap([I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoid#callZero([B)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoid#fill([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoid#fillRow([[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoid#fillTwice([I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoid#noop(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoid#sumFilled(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoid#swapFirst([I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoid#zero([B)V"

achates_tv_activation_root _root_.Ir.doc "spec.CallVoid#callFill([II)V"

achates_tv_activation_edge _root_.Ir.doc "spec.CallVoid#callFill([II)V" "spec.CallVoid#fill([II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CallVoid#callFill([II)V" "spec.CallVoid#callFill([II)V" "spec.CallVoid#fill([II)V"

achates_tv_active_leaf "active:spec.CallVoid#callFill([II)V:0" ["spec.CallVoid#callFill([II)V", "spec.CallVoid#fill([II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.CallVoid#callFill([II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallVoid#callFill([II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallVoid#callFill([II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallVoid#callFill([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallVoid#callFill([II)V:0") "spec.CallVoid#callFill([II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CallVoid#callFill([II)V:0") "spec.CallVoid#fill([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallVoid#callFill([II)V") (achates_tv_active% "active:spec.CallVoid#callFill([II)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallVoid#fill([II)V") (achates_tv_active% "active:spec.CallVoid#callFill([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#callFill([II)V:0") (achates_tv_active% "active:spec.CallVoid#callFill([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#callFill([II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallVoid#callFill([II)V" (achates_tv_active% "active:spec.CallVoid#callFill([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallVoid#callFill([II)V" (achates_tv_active% "active:spec.CallVoid#callFill([II)V:0")

achates_tv_reads _root_.Ir.doc "spec.CallVoid#callFill([II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.CallVoid#callFill([II)V"

achates_tv_route_record _root_.Ir.doc "spec.CallVoid#callFill([II)V"

achates_tv_route_record _root_.Ir.doc "spec.CallVoid#fill([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#callFill([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#callFill([II)V:0") "spec.CallVoid#callFill([II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#callFill([II)V:0") "spec.CallVoid#fill([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#callFill([II)V:0") (achates_tv_active% "active:spec.CallVoid#callFill([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#callFill([II)V:0") "spec.CallVoid#callFill([II)V"

achates_tv_words _root_.Ir.doc "spec.CallVoid#callFill([II)V"

achates_tv_activation_root _root_.Ir.doc "spec.CallVoid#callNoop(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallVoid#callNoop(I)I" "spec.CallVoid#noop(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CallVoid#callNoop(I)I" "spec.CallVoid#callNoop(I)I" "spec.CallVoid#noop(I)V"

achates_tv_active_leaf "active:spec.CallVoid#callNoop(I)I:0" ["spec.CallVoid#callNoop(I)I", "spec.CallVoid#noop(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.CallVoid#callNoop(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallVoid#callNoop(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallVoid#callNoop(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallVoid#callNoop(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallVoid#callNoop(I)I:0") "spec.CallVoid#callNoop(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallVoid#callNoop(I)I:0") "spec.CallVoid#noop(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallVoid#callNoop(I)I") (achates_tv_active% "active:spec.CallVoid#callNoop(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallVoid#noop(I)V") (achates_tv_active% "active:spec.CallVoid#callNoop(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#callNoop(I)I:0") (achates_tv_active% "active:spec.CallVoid#callNoop(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#callNoop(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallVoid#callNoop(I)I" (achates_tv_active% "active:spec.CallVoid#callNoop(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallVoid#callNoop(I)I" (achates_tv_active% "active:spec.CallVoid#callNoop(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallVoid#callNoop(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallVoid#callNoop(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallVoid#callNoop(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallVoid#noop(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#callNoop(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#callNoop(I)I:0") "spec.CallVoid#callNoop(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#callNoop(I)I:0") "spec.CallVoid#noop(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#callNoop(I)I:0") (achates_tv_active% "active:spec.CallVoid#callNoop(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#callNoop(I)I:0") "spec.CallVoid#callNoop(I)I"

achates_tv_words _root_.Ir.doc "spec.CallVoid#callNoop(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallVoid#callSwap([I[I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.CallVoid#callSwap([I[I)V" "spec.CallVoid#swapFirst([I[I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CallVoid#callSwap([I[I)V" "spec.CallVoid#callSwap([I[I)V" "spec.CallVoid#swapFirst([I[I)V"

achates_tv_active_leaf "active:spec.CallVoid#callSwap([I[I)V:0" ["spec.CallVoid#callSwap([I[I)V", "spec.CallVoid#swapFirst([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.CallVoid#callSwap([I[I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallVoid#callSwap([I[I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallVoid#callSwap([I[I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallVoid#callSwap([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallVoid#callSwap([I[I)V:0") "spec.CallVoid#callSwap([I[I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CallVoid#callSwap([I[I)V:0") "spec.CallVoid#swapFirst([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallVoid#callSwap([I[I)V") (achates_tv_active% "active:spec.CallVoid#callSwap([I[I)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallVoid#swapFirst([I[I)V") (achates_tv_active% "active:spec.CallVoid#callSwap([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#callSwap([I[I)V:0") (achates_tv_active% "active:spec.CallVoid#callSwap([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#callSwap([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallVoid#callSwap([I[I)V" (achates_tv_active% "active:spec.CallVoid#callSwap([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallVoid#callSwap([I[I)V" (achates_tv_active% "active:spec.CallVoid#callSwap([I[I)V:0")

achates_tv_reads _root_.Ir.doc "spec.CallVoid#callSwap([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.CallVoid#callSwap([I[I)V"

achates_tv_route_record _root_.Ir.doc "spec.CallVoid#callSwap([I[I)V"

achates_tv_route_record _root_.Ir.doc "spec.CallVoid#swapFirst([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#callSwap([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#callSwap([I[I)V:0") "spec.CallVoid#callSwap([I[I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#callSwap([I[I)V:0") "spec.CallVoid#swapFirst([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#callSwap([I[I)V:0") (achates_tv_active% "active:spec.CallVoid#callSwap([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#callSwap([I[I)V:0") "spec.CallVoid#callSwap([I[I)V"

achates_tv_words _root_.Ir.doc "spec.CallVoid#callSwap([I[I)V"

achates_tv_activation_root _root_.Ir.doc "spec.CallVoid#callZero([B)V"

achates_tv_activation_edge _root_.Ir.doc "spec.CallVoid#callZero([B)V" "spec.CallVoid#zero([B)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CallVoid#callZero([B)V" "spec.CallVoid#callZero([B)V" "spec.CallVoid#zero([B)V"

achates_tv_active_leaf "active:spec.CallVoid#callZero([B)V:0" ["spec.CallVoid#callZero([B)V", "spec.CallVoid#zero([B)V"]

achates_tv_order_key (achates_tv_active% "active:spec.CallVoid#callZero([B)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallVoid#callZero([B)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallVoid#callZero([B)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallVoid#callZero([B)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallVoid#callZero([B)V:0") "spec.CallVoid#callZero([B)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CallVoid#callZero([B)V:0") "spec.CallVoid#zero([B)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallVoid#callZero([B)V") (achates_tv_active% "active:spec.CallVoid#callZero([B)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallVoid#zero([B)V") (achates_tv_active% "active:spec.CallVoid#callZero([B)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#callZero([B)V:0") (achates_tv_active% "active:spec.CallVoid#callZero([B)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#callZero([B)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallVoid#callZero([B)V" (achates_tv_active% "active:spec.CallVoid#callZero([B)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallVoid#callZero([B)V" (achates_tv_active% "active:spec.CallVoid#callZero([B)V:0")

achates_tv_reads _root_.Ir.doc "spec.CallVoid#callZero([B)V"

achates_tv_empty_reads _root_.Ir.doc "spec.CallVoid#callZero([B)V"

achates_tv_route_record _root_.Ir.doc "spec.CallVoid#callZero([B)V"

achates_tv_route_record _root_.Ir.doc "spec.CallVoid#zero([B)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#callZero([B)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#callZero([B)V:0") "spec.CallVoid#callZero([B)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#callZero([B)V:0") "spec.CallVoid#zero([B)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#callZero([B)V:0") (achates_tv_active% "active:spec.CallVoid#callZero([B)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#callZero([B)V:0") "spec.CallVoid#callZero([B)V"

achates_tv_words _root_.Ir.doc "spec.CallVoid#callZero([B)V"

achates_tv_activation_root _root_.Ir.doc "spec.CallVoid#fill([II)V"

achates_tv_active_leaf "active:spec.CallVoid#fill([II)V:0" ["spec.CallVoid#fill([II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.CallVoid#fill([II)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallVoid#fill([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallVoid#fill([II)V:0") "spec.CallVoid#fill([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallVoid#fill([II)V") (achates_tv_active% "active:spec.CallVoid#fill([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#fill([II)V:0") (achates_tv_active% "active:spec.CallVoid#fill([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#fill([II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallVoid#fill([II)V" (achates_tv_active% "active:spec.CallVoid#fill([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallVoid#fill([II)V" (achates_tv_active% "active:spec.CallVoid#fill([II)V:0")

achates_tv_reads _root_.Ir.doc "spec.CallVoid#fill([II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.CallVoid#fill([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#fill([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#fill([II)V:0") "spec.CallVoid#fill([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#fill([II)V:0") (achates_tv_active% "active:spec.CallVoid#fill([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#fill([II)V:0") "spec.CallVoid#fill([II)V"

achates_tv_words _root_.Ir.doc "spec.CallVoid#fill([II)V"

achates_tv_activation_root _root_.Ir.doc "spec.CallVoid#fillRow([[II)V"

achates_tv_activation_edge _root_.Ir.doc "spec.CallVoid#fillRow([[II)V" "spec.CallVoid#fill([II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CallVoid#fillRow([[II)V" "spec.CallVoid#fillRow([[II)V" "spec.CallVoid#fill([II)V"

achates_tv_active_leaf "active:spec.CallVoid#fillRow([[II)V:0" ["spec.CallVoid#fill([II)V", "spec.CallVoid#fillRow([[II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.CallVoid#fillRow([[II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallVoid#fillRow([[II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallVoid#fillRow([[II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallVoid#fillRow([[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallVoid#fillRow([[II)V:0") "spec.CallVoid#fill([II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CallVoid#fillRow([[II)V:0") "spec.CallVoid#fillRow([[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallVoid#fill([II)V") (achates_tv_active% "active:spec.CallVoid#fillRow([[II)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallVoid#fillRow([[II)V") (achates_tv_active% "active:spec.CallVoid#fillRow([[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#fillRow([[II)V:0") (achates_tv_active% "active:spec.CallVoid#fillRow([[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#fillRow([[II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallVoid#fillRow([[II)V" (achates_tv_active% "active:spec.CallVoid#fillRow([[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallVoid#fillRow([[II)V" (achates_tv_active% "active:spec.CallVoid#fillRow([[II)V:0")

achates_tv_reads _root_.Ir.doc "spec.CallVoid#fillRow([[II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.CallVoid#fillRow([[II)V"

achates_tv_route_record _root_.Ir.doc "spec.CallVoid#fillRow([[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#fillRow([[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#fillRow([[II)V:0") "spec.CallVoid#fill([II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#fillRow([[II)V:0") "spec.CallVoid#fillRow([[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#fillRow([[II)V:0") (achates_tv_active% "active:spec.CallVoid#fillRow([[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#fillRow([[II)V:0") "spec.CallVoid#fillRow([[II)V"

achates_tv_words _root_.Ir.doc "spec.CallVoid#fillRow([[II)V"

achates_tv_activation_root _root_.Ir.doc "spec.CallVoid#fillTwice([I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.CallVoid#fillTwice([I)V" "spec.CallVoid#fill([II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CallVoid#fillTwice([I)V" "spec.CallVoid#fillTwice([I)V" "spec.CallVoid#fill([II)V"

achates_tv_active_leaf "active:spec.CallVoid#fillTwice([I)V:0" ["spec.CallVoid#fill([II)V", "spec.CallVoid#fillTwice([I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.CallVoid#fillTwice([I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallVoid#fillTwice([I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallVoid#fillTwice([I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallVoid#fillTwice([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallVoid#fillTwice([I)V:0") "spec.CallVoid#fill([II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CallVoid#fillTwice([I)V:0") "spec.CallVoid#fillTwice([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallVoid#fill([II)V") (achates_tv_active% "active:spec.CallVoid#fillTwice([I)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallVoid#fillTwice([I)V") (achates_tv_active% "active:spec.CallVoid#fillTwice([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#fillTwice([I)V:0") (achates_tv_active% "active:spec.CallVoid#fillTwice([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#fillTwice([I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallVoid#fillTwice([I)V" (achates_tv_active% "active:spec.CallVoid#fillTwice([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallVoid#fillTwice([I)V" (achates_tv_active% "active:spec.CallVoid#fillTwice([I)V:0")

achates_tv_reads _root_.Ir.doc "spec.CallVoid#fillTwice([I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.CallVoid#fillTwice([I)V"

achates_tv_route_record _root_.Ir.doc "spec.CallVoid#fillTwice([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#fillTwice([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#fillTwice([I)V:0") "spec.CallVoid#fill([II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#fillTwice([I)V:0") "spec.CallVoid#fillTwice([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#fillTwice([I)V:0") (achates_tv_active% "active:spec.CallVoid#fillTwice([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#fillTwice([I)V:0") "spec.CallVoid#fillTwice([I)V"

achates_tv_words _root_.Ir.doc "spec.CallVoid#fillTwice([I)V"

achates_tv_activation_root _root_.Ir.doc "spec.CallVoid#noop(I)V"

achates_tv_active_leaf "active:spec.CallVoid#noop(I)V:0" ["spec.CallVoid#noop(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.CallVoid#noop(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallVoid#noop(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallVoid#noop(I)V:0") "spec.CallVoid#noop(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallVoid#noop(I)V") (achates_tv_active% "active:spec.CallVoid#noop(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#noop(I)V:0") (achates_tv_active% "active:spec.CallVoid#noop(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#noop(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallVoid#noop(I)V" (achates_tv_active% "active:spec.CallVoid#noop(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallVoid#noop(I)V" (achates_tv_active% "active:spec.CallVoid#noop(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.CallVoid#noop(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.CallVoid#noop(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#noop(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#noop(I)V:0") "spec.CallVoid#noop(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#noop(I)V:0") (achates_tv_active% "active:spec.CallVoid#noop(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#noop(I)V:0") "spec.CallVoid#noop(I)V"

achates_tv_words _root_.Ir.doc "spec.CallVoid#noop(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.CallVoid#sumFilled(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallVoid#sumFilled(II)I" "spec.CallVoid#fill([II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CallVoid#sumFilled(II)I" "spec.CallVoid#sumFilled(II)I" "spec.CallVoid#fill([II)V"

achates_tv_active_leaf "active:spec.CallVoid#sumFilled(II)I:0" ["spec.CallVoid#fill([II)V", "spec.CallVoid#sumFilled(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallVoid#sumFilled(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallVoid#sumFilled(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallVoid#sumFilled(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallVoid#sumFilled(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallVoid#sumFilled(II)I:0") "spec.CallVoid#fill([II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CallVoid#sumFilled(II)I:0") "spec.CallVoid#sumFilled(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallVoid#fill([II)V") (achates_tv_active% "active:spec.CallVoid#sumFilled(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallVoid#sumFilled(II)I") (achates_tv_active% "active:spec.CallVoid#sumFilled(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#sumFilled(II)I:0") (achates_tv_active% "active:spec.CallVoid#sumFilled(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#sumFilled(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallVoid#sumFilled(II)I" (achates_tv_active% "active:spec.CallVoid#sumFilled(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallVoid#sumFilled(II)I" (achates_tv_active% "active:spec.CallVoid#sumFilled(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallVoid#sumFilled(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallVoid#sumFilled(II)I"

achates_tv_route_record _root_.Ir.doc "spec.CallVoid#sumFilled(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#sumFilled(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#sumFilled(II)I:0") "spec.CallVoid#fill([II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#sumFilled(II)I:0") "spec.CallVoid#sumFilled(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#sumFilled(II)I:0") (achates_tv_active% "active:spec.CallVoid#sumFilled(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#sumFilled(II)I:0") "spec.CallVoid#sumFilled(II)I"

achates_tv_words _root_.Ir.doc "spec.CallVoid#sumFilled(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallVoid#swapFirst([I[I)V"

achates_tv_active_leaf "active:spec.CallVoid#swapFirst([I[I)V:0" ["spec.CallVoid#swapFirst([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.CallVoid#swapFirst([I[I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallVoid#swapFirst([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallVoid#swapFirst([I[I)V:0") "spec.CallVoid#swapFirst([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallVoid#swapFirst([I[I)V") (achates_tv_active% "active:spec.CallVoid#swapFirst([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#swapFirst([I[I)V:0") (achates_tv_active% "active:spec.CallVoid#swapFirst([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#swapFirst([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallVoid#swapFirst([I[I)V" (achates_tv_active% "active:spec.CallVoid#swapFirst([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallVoid#swapFirst([I[I)V" (achates_tv_active% "active:spec.CallVoid#swapFirst([I[I)V:0")

achates_tv_reads _root_.Ir.doc "spec.CallVoid#swapFirst([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.CallVoid#swapFirst([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#swapFirst([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#swapFirst([I[I)V:0") "spec.CallVoid#swapFirst([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#swapFirst([I[I)V:0") (achates_tv_active% "active:spec.CallVoid#swapFirst([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#swapFirst([I[I)V:0") "spec.CallVoid#swapFirst([I[I)V"

achates_tv_words _root_.Ir.doc "spec.CallVoid#swapFirst([I[I)V"

achates_tv_activation_root _root_.Ir.doc "spec.CallVoid#zero([B)V"

achates_tv_active_leaf "active:spec.CallVoid#zero([B)V:0" ["spec.CallVoid#zero([B)V"]

achates_tv_order_key (achates_tv_active% "active:spec.CallVoid#zero([B)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallVoid#zero([B)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallVoid#zero([B)V:0") "spec.CallVoid#zero([B)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallVoid#zero([B)V") (achates_tv_active% "active:spec.CallVoid#zero([B)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#zero([B)V:0") (achates_tv_active% "active:spec.CallVoid#zero([B)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#zero([B)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallVoid#zero([B)V" (achates_tv_active% "active:spec.CallVoid#zero([B)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallVoid#zero([B)V" (achates_tv_active% "active:spec.CallVoid#zero([B)V:0")

achates_tv_reads _root_.Ir.doc "spec.CallVoid#zero([B)V"

achates_tv_empty_reads _root_.Ir.doc "spec.CallVoid#zero([B)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#zero([B)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#zero([B)V:0") "spec.CallVoid#zero([B)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#zero([B)V:0") (achates_tv_active% "active:spec.CallVoid#zero([B)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallVoid#zero([B)V:0") "spec.CallVoid#zero([B)V"

achates_tv_words _root_.Ir.doc "spec.CallVoid#zero([B)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallVoid.fill.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.CallVoid.fill.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallVoid.fill.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallVoid.sumFilled.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.CallVoid.sumFilled.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallVoid.sumFilled.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallVoid.zero.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.CallVoid.zero.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallVoid.zero.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.CallVoid#callFill([II)V" _root_.spec.CallVoid.callFill

achates_tv_scalar_entry _root_.Ir.doc "spec.CallVoid#callNoop(I)I" _root_.spec.CallVoid.callNoop

achates_tv_scalar_entry _root_.Ir.doc "spec.CallVoid#callSwap([I[I)V" _root_.spec.CallVoid.callSwap

achates_tv_scalar_entry _root_.Ir.doc "spec.CallVoid#callZero([B)V" _root_.spec.CallVoid.callZero

achates_tv_scalar_entry _root_.Ir.doc "spec.CallVoid#fill([II)V" _root_.spec.CallVoid.fill

achates_tv_scalar_entry _root_.Ir.doc "spec.CallVoid#fillRow([[II)V" _root_.spec.CallVoid.fillRow

achates_tv_scalar_entry _root_.Ir.doc "spec.CallVoid#fillTwice([I)V" _root_.spec.CallVoid.fillTwice

achates_tv_scalar_entry _root_.Ir.doc "spec.CallVoid#noop(I)V" _root_.spec.CallVoid.noop

achates_tv_scalar_entry _root_.Ir.doc "spec.CallVoid#sumFilled(II)I" _root_.spec.CallVoid.sumFilled

achates_tv_scalar_entry _root_.Ir.doc "spec.CallVoid#swapFirst([I[I)V" _root_.spec.CallVoid.swapFirst

achates_tv_scalar_entry _root_.Ir.doc "spec.CallVoid#zero([B)V" _root_.spec.CallVoid.zero

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoid#fill([II)V" _root_.spec.CallVoid.fill _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoid#fill([II)V" _root_.spec.CallVoid.fill _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallVoid#fill([II)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.CallVoid.fill.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallVoid#fill([II)V" _root_.spec.CallVoid.fill [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoid#callFill([II)V" _root_.spec.CallVoid.callFill _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoid#callFill([II)V" _root_.spec.CallVoid.callFill _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallVoid#callFill([II)V"
-- tv-kinds: call.static,expr.load,place.local,stmt.call,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.CallVoid.callFill.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallVoid#callFill([II)V" _root_.spec.CallVoid.callFill [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallVoid#noop(I)V"
-- tv-kinds: stmt.return,type.I,type.V
-- tv-covered: yes
theorem spec.CallVoid.noop.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallVoid#noop(I)V" _root_.spec.CallVoid.noop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallVoid#callNoop(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.call,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallVoid.callNoop.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallVoid#callNoop(I)I" _root_.spec.CallVoid.callNoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoid#swapFirst([I[I)V" _root_.spec.CallVoid.swapFirst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoid#swapFirst([I[I)V" _root_.spec.CallVoid.swapFirst _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallVoid#swapFirst([I[I)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.CallVoid.swapFirst.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallVoid#swapFirst([I[I)V" _root_.spec.CallVoid.swapFirst [0, 1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoid#callSwap([I[I)V" _root_.spec.CallVoid.callSwap _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoid#callSwap([I[I)V" _root_.spec.CallVoid.callSwap _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallVoid#callSwap([I[I)V"
-- tv-kinds: call.static,expr.load,place.local,stmt.call,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.CallVoid.callSwap.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallVoid#callSwap([I[I)V" _root_.spec.CallVoid.callSwap [0, 1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoid#zero([B)V" _root_.spec.CallVoid.zero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoid#zero([B)V" _root_.spec.CallVoid.zero _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallVoid#zero([B)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.CallVoid.zero.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallVoid#zero([B)V" _root_.spec.CallVoid.zero [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoid#callZero([B)V" _root_.spec.CallVoid.callZero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoid#callZero([B)V" _root_.spec.CallVoid.callZero _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallVoid#callZero([B)V"
-- tv-kinds: call.static,expr.load,place.local,stmt.call,stmt.return,type.B,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.CallVoid.callZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallVoid#callZero([B)V" _root_.spec.CallVoid.callZero [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoid#fillRow([[II)V" _root_.spec.CallVoid.fillRow _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoid#fillRow([[II)V" _root_.spec.CallVoid.fillRow _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallVoid#fillRow([[II)V"
-- tv-kinds: call.static,expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.CallVoid.fillRow.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallVoid#fillRow([[II)V" _root_.spec.CallVoid.fillRow [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoid#fillTwice([I)V" _root_.spec.CallVoid.fillTwice _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoid#fillTwice([I)V" _root_.spec.CallVoid.fillTwice _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallVoid#fillTwice([I)V"
-- tv-kinds: call.static,expr.const,expr.load,place.local,stmt.call,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.CallVoid.fillTwice.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallVoid#fillTwice([I)V" _root_.spec.CallVoid.fillTwice [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoid#sumFilled(II)I" _root_.spec.CallVoid.sumFilled _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallVoid#sumFilled(II)I" _root_.spec.CallVoid.sumFilled _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallVoid#sumFilled(II)I"
-- tv-kinds: call.static,cond.cmp,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.call,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.CallVoid.sumFilled.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallVoid#sumFilled(II)I" _root_.spec.CallVoid.sumFilled [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
