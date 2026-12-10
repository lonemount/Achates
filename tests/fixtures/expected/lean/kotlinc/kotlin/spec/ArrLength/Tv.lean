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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLengthKt#isEmpty([I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLengthKt#lastIndex([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLengthKt#lenAfterWrite([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLengthKt#lenB([B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLengthKt#lenC([C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLengthKt#lenI([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLengthKt#lenInner([[II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLengthKt#lenJ([J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLengthKt#lenRows([[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLengthKt#lenS([S)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLengthKt#lenSum([I[J[B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLengthKt#lenZ([Z)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLengthKt#isEmpty([I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLengthKt#lastIndex([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLengthKt#lenAfterWrite([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLengthKt#lenB([B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLengthKt#lenC([C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLengthKt#lenI([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLengthKt#lenInner([[II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLengthKt#lenJ([J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLengthKt#lenRows([[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLengthKt#lenS([S)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLengthKt#lenSum([I[J[B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLengthKt#lenZ([Z)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLengthKt#isEmpty([I)Z"

achates_tv_active_leaf "active:spec.ArrLengthKt#isEmpty([I)Z:0" ["spec.ArrLengthKt#isEmpty([I)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLengthKt#isEmpty([I)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLengthKt#isEmpty([I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLengthKt#isEmpty([I)Z:0") "spec.ArrLengthKt#isEmpty([I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLengthKt#isEmpty([I)Z") (achates_tv_active% "active:spec.ArrLengthKt#isEmpty([I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#isEmpty([I)Z:0") (achates_tv_active% "active:spec.ArrLengthKt#isEmpty([I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#isEmpty([I)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLengthKt#isEmpty([I)Z" (achates_tv_active% "active:spec.ArrLengthKt#isEmpty([I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLengthKt#isEmpty([I)Z" (achates_tv_active% "active:spec.ArrLengthKt#isEmpty([I)Z:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLengthKt#isEmpty([I)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLengthKt#isEmpty([I)Z"

achates_tv_route_record _root_.Ir.doc "spec.ArrLengthKt#isEmpty([I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#isEmpty([I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#isEmpty([I)Z:0") "spec.ArrLengthKt#isEmpty([I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#isEmpty([I)Z:0") (achates_tv_active% "active:spec.ArrLengthKt#isEmpty([I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#isEmpty([I)Z:0") "spec.ArrLengthKt#isEmpty([I)Z"

achates_tv_words _root_.Ir.doc "spec.ArrLengthKt#isEmpty([I)Z"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLengthKt#lastIndex([I)I"

achates_tv_active_leaf "active:spec.ArrLengthKt#lastIndex([I)I:0" ["spec.ArrLengthKt#lastIndex([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLengthKt#lastIndex([I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLengthKt#lastIndex([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLengthKt#lastIndex([I)I:0") "spec.ArrLengthKt#lastIndex([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLengthKt#lastIndex([I)I") (achates_tv_active% "active:spec.ArrLengthKt#lastIndex([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lastIndex([I)I:0") (achates_tv_active% "active:spec.ArrLengthKt#lastIndex([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lastIndex([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLengthKt#lastIndex([I)I" (achates_tv_active% "active:spec.ArrLengthKt#lastIndex([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLengthKt#lastIndex([I)I" (achates_tv_active% "active:spec.ArrLengthKt#lastIndex([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLengthKt#lastIndex([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLengthKt#lastIndex([I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLengthKt#lastIndex([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lastIndex([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lastIndex([I)I:0") "spec.ArrLengthKt#lastIndex([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lastIndex([I)I:0") (achates_tv_active% "active:spec.ArrLengthKt#lastIndex([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lastIndex([I)I:0") "spec.ArrLengthKt#lastIndex([I)I"

achates_tv_words _root_.Ir.doc "spec.ArrLengthKt#lastIndex([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLengthKt#lenAfterWrite([I)I"

achates_tv_active_leaf "active:spec.ArrLengthKt#lenAfterWrite([I)I:0" ["spec.ArrLengthKt#lenAfterWrite([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLengthKt#lenAfterWrite([I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLengthKt#lenAfterWrite([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLengthKt#lenAfterWrite([I)I:0") "spec.ArrLengthKt#lenAfterWrite([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLengthKt#lenAfterWrite([I)I") (achates_tv_active% "active:spec.ArrLengthKt#lenAfterWrite([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenAfterWrite([I)I:0") (achates_tv_active% "active:spec.ArrLengthKt#lenAfterWrite([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenAfterWrite([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLengthKt#lenAfterWrite([I)I" (achates_tv_active% "active:spec.ArrLengthKt#lenAfterWrite([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLengthKt#lenAfterWrite([I)I" (achates_tv_active% "active:spec.ArrLengthKt#lenAfterWrite([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLengthKt#lenAfterWrite([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLengthKt#lenAfterWrite([I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLengthKt#lenAfterWrite([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenAfterWrite([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenAfterWrite([I)I:0") "spec.ArrLengthKt#lenAfterWrite([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenAfterWrite([I)I:0") (achates_tv_active% "active:spec.ArrLengthKt#lenAfterWrite([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenAfterWrite([I)I:0") "spec.ArrLengthKt#lenAfterWrite([I)I"

achates_tv_words _root_.Ir.doc "spec.ArrLengthKt#lenAfterWrite([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLengthKt#lenB([B)I"

achates_tv_active_leaf "active:spec.ArrLengthKt#lenB([B)I:0" ["spec.ArrLengthKt#lenB([B)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLengthKt#lenB([B)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLengthKt#lenB([B)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLengthKt#lenB([B)I:0") "spec.ArrLengthKt#lenB([B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLengthKt#lenB([B)I") (achates_tv_active% "active:spec.ArrLengthKt#lenB([B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenB([B)I:0") (achates_tv_active% "active:spec.ArrLengthKt#lenB([B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenB([B)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLengthKt#lenB([B)I" (achates_tv_active% "active:spec.ArrLengthKt#lenB([B)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLengthKt#lenB([B)I" (achates_tv_active% "active:spec.ArrLengthKt#lenB([B)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLengthKt#lenB([B)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLengthKt#lenB([B)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLengthKt#lenB([B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenB([B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenB([B)I:0") "spec.ArrLengthKt#lenB([B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenB([B)I:0") (achates_tv_active% "active:spec.ArrLengthKt#lenB([B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenB([B)I:0") "spec.ArrLengthKt#lenB([B)I"

achates_tv_words _root_.Ir.doc "spec.ArrLengthKt#lenB([B)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLengthKt#lenC([C)I"

achates_tv_active_leaf "active:spec.ArrLengthKt#lenC([C)I:0" ["spec.ArrLengthKt#lenC([C)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLengthKt#lenC([C)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLengthKt#lenC([C)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLengthKt#lenC([C)I:0") "spec.ArrLengthKt#lenC([C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLengthKt#lenC([C)I") (achates_tv_active% "active:spec.ArrLengthKt#lenC([C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenC([C)I:0") (achates_tv_active% "active:spec.ArrLengthKt#lenC([C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenC([C)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLengthKt#lenC([C)I" (achates_tv_active% "active:spec.ArrLengthKt#lenC([C)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLengthKt#lenC([C)I" (achates_tv_active% "active:spec.ArrLengthKt#lenC([C)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLengthKt#lenC([C)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLengthKt#lenC([C)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLengthKt#lenC([C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenC([C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenC([C)I:0") "spec.ArrLengthKt#lenC([C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenC([C)I:0") (achates_tv_active% "active:spec.ArrLengthKt#lenC([C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenC([C)I:0") "spec.ArrLengthKt#lenC([C)I"

achates_tv_words _root_.Ir.doc "spec.ArrLengthKt#lenC([C)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLengthKt#lenI([I)I"

achates_tv_active_leaf "active:spec.ArrLengthKt#lenI([I)I:0" ["spec.ArrLengthKt#lenI([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLengthKt#lenI([I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLengthKt#lenI([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLengthKt#lenI([I)I:0") "spec.ArrLengthKt#lenI([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLengthKt#lenI([I)I") (achates_tv_active% "active:spec.ArrLengthKt#lenI([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenI([I)I:0") (achates_tv_active% "active:spec.ArrLengthKt#lenI([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenI([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLengthKt#lenI([I)I" (achates_tv_active% "active:spec.ArrLengthKt#lenI([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLengthKt#lenI([I)I" (achates_tv_active% "active:spec.ArrLengthKt#lenI([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLengthKt#lenI([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLengthKt#lenI([I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLengthKt#lenI([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenI([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenI([I)I:0") "spec.ArrLengthKt#lenI([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenI([I)I:0") (achates_tv_active% "active:spec.ArrLengthKt#lenI([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenI([I)I:0") "spec.ArrLengthKt#lenI([I)I"

achates_tv_words _root_.Ir.doc "spec.ArrLengthKt#lenI([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLengthKt#lenInner([[II)I"

achates_tv_active_leaf "active:spec.ArrLengthKt#lenInner([[II)I:0" ["spec.ArrLengthKt#lenInner([[II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLengthKt#lenInner([[II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLengthKt#lenInner([[II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLengthKt#lenInner([[II)I:0") "spec.ArrLengthKt#lenInner([[II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLengthKt#lenInner([[II)I") (achates_tv_active% "active:spec.ArrLengthKt#lenInner([[II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenInner([[II)I:0") (achates_tv_active% "active:spec.ArrLengthKt#lenInner([[II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenInner([[II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLengthKt#lenInner([[II)I" (achates_tv_active% "active:spec.ArrLengthKt#lenInner([[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLengthKt#lenInner([[II)I" (achates_tv_active% "active:spec.ArrLengthKt#lenInner([[II)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLengthKt#lenInner([[II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLengthKt#lenInner([[II)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLengthKt#lenInner([[II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenInner([[II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenInner([[II)I:0") "spec.ArrLengthKt#lenInner([[II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenInner([[II)I:0") (achates_tv_active% "active:spec.ArrLengthKt#lenInner([[II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenInner([[II)I:0") "spec.ArrLengthKt#lenInner([[II)I"

achates_tv_words _root_.Ir.doc "spec.ArrLengthKt#lenInner([[II)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLengthKt#lenJ([J)I"

achates_tv_active_leaf "active:spec.ArrLengthKt#lenJ([J)I:0" ["spec.ArrLengthKt#lenJ([J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLengthKt#lenJ([J)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLengthKt#lenJ([J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLengthKt#lenJ([J)I:0") "spec.ArrLengthKt#lenJ([J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLengthKt#lenJ([J)I") (achates_tv_active% "active:spec.ArrLengthKt#lenJ([J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenJ([J)I:0") (achates_tv_active% "active:spec.ArrLengthKt#lenJ([J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenJ([J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLengthKt#lenJ([J)I" (achates_tv_active% "active:spec.ArrLengthKt#lenJ([J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLengthKt#lenJ([J)I" (achates_tv_active% "active:spec.ArrLengthKt#lenJ([J)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLengthKt#lenJ([J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLengthKt#lenJ([J)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLengthKt#lenJ([J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenJ([J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenJ([J)I:0") "spec.ArrLengthKt#lenJ([J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenJ([J)I:0") (achates_tv_active% "active:spec.ArrLengthKt#lenJ([J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenJ([J)I:0") "spec.ArrLengthKt#lenJ([J)I"

achates_tv_words _root_.Ir.doc "spec.ArrLengthKt#lenJ([J)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLengthKt#lenRows([[I)I"

achates_tv_active_leaf "active:spec.ArrLengthKt#lenRows([[I)I:0" ["spec.ArrLengthKt#lenRows([[I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLengthKt#lenRows([[I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLengthKt#lenRows([[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLengthKt#lenRows([[I)I:0") "spec.ArrLengthKt#lenRows([[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLengthKt#lenRows([[I)I") (achates_tv_active% "active:spec.ArrLengthKt#lenRows([[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenRows([[I)I:0") (achates_tv_active% "active:spec.ArrLengthKt#lenRows([[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenRows([[I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLengthKt#lenRows([[I)I" (achates_tv_active% "active:spec.ArrLengthKt#lenRows([[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLengthKt#lenRows([[I)I" (achates_tv_active% "active:spec.ArrLengthKt#lenRows([[I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLengthKt#lenRows([[I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLengthKt#lenRows([[I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLengthKt#lenRows([[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenRows([[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenRows([[I)I:0") "spec.ArrLengthKt#lenRows([[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenRows([[I)I:0") (achates_tv_active% "active:spec.ArrLengthKt#lenRows([[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenRows([[I)I:0") "spec.ArrLengthKt#lenRows([[I)I"

achates_tv_words _root_.Ir.doc "spec.ArrLengthKt#lenRows([[I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLengthKt#lenS([S)I"

achates_tv_active_leaf "active:spec.ArrLengthKt#lenS([S)I:0" ["spec.ArrLengthKt#lenS([S)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLengthKt#lenS([S)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLengthKt#lenS([S)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLengthKt#lenS([S)I:0") "spec.ArrLengthKt#lenS([S)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLengthKt#lenS([S)I") (achates_tv_active% "active:spec.ArrLengthKt#lenS([S)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenS([S)I:0") (achates_tv_active% "active:spec.ArrLengthKt#lenS([S)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenS([S)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLengthKt#lenS([S)I" (achates_tv_active% "active:spec.ArrLengthKt#lenS([S)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLengthKt#lenS([S)I" (achates_tv_active% "active:spec.ArrLengthKt#lenS([S)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLengthKt#lenS([S)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLengthKt#lenS([S)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLengthKt#lenS([S)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenS([S)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenS([S)I:0") "spec.ArrLengthKt#lenS([S)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenS([S)I:0") (achates_tv_active% "active:spec.ArrLengthKt#lenS([S)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenS([S)I:0") "spec.ArrLengthKt#lenS([S)I"

achates_tv_words _root_.Ir.doc "spec.ArrLengthKt#lenS([S)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLengthKt#lenSum([I[J[B)I"

achates_tv_active_leaf "active:spec.ArrLengthKt#lenSum([I[J[B)I:0" ["spec.ArrLengthKt#lenSum([I[J[B)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLengthKt#lenSum([I[J[B)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLengthKt#lenSum([I[J[B)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLengthKt#lenSum([I[J[B)I:0") "spec.ArrLengthKt#lenSum([I[J[B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLengthKt#lenSum([I[J[B)I") (achates_tv_active% "active:spec.ArrLengthKt#lenSum([I[J[B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenSum([I[J[B)I:0") (achates_tv_active% "active:spec.ArrLengthKt#lenSum([I[J[B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenSum([I[J[B)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLengthKt#lenSum([I[J[B)I" (achates_tv_active% "active:spec.ArrLengthKt#lenSum([I[J[B)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLengthKt#lenSum([I[J[B)I" (achates_tv_active% "active:spec.ArrLengthKt#lenSum([I[J[B)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLengthKt#lenSum([I[J[B)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLengthKt#lenSum([I[J[B)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLengthKt#lenSum([I[J[B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenSum([I[J[B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenSum([I[J[B)I:0") "spec.ArrLengthKt#lenSum([I[J[B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenSum([I[J[B)I:0") (achates_tv_active% "active:spec.ArrLengthKt#lenSum([I[J[B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenSum([I[J[B)I:0") "spec.ArrLengthKt#lenSum([I[J[B)I"

achates_tv_words _root_.Ir.doc "spec.ArrLengthKt#lenSum([I[J[B)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLengthKt#lenZ([Z)I"

achates_tv_active_leaf "active:spec.ArrLengthKt#lenZ([Z)I:0" ["spec.ArrLengthKt#lenZ([Z)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLengthKt#lenZ([Z)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLengthKt#lenZ([Z)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLengthKt#lenZ([Z)I:0") "spec.ArrLengthKt#lenZ([Z)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLengthKt#lenZ([Z)I") (achates_tv_active% "active:spec.ArrLengthKt#lenZ([Z)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenZ([Z)I:0") (achates_tv_active% "active:spec.ArrLengthKt#lenZ([Z)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenZ([Z)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLengthKt#lenZ([Z)I" (achates_tv_active% "active:spec.ArrLengthKt#lenZ([Z)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLengthKt#lenZ([Z)I" (achates_tv_active% "active:spec.ArrLengthKt#lenZ([Z)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLengthKt#lenZ([Z)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLengthKt#lenZ([Z)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLengthKt#lenZ([Z)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenZ([Z)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenZ([Z)I:0") "spec.ArrLengthKt#lenZ([Z)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenZ([Z)I:0") (achates_tv_active% "active:spec.ArrLengthKt#lenZ([Z)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLengthKt#lenZ([Z)I:0") "spec.ArrLengthKt#lenZ([Z)I"

achates_tv_words _root_.Ir.doc "spec.ArrLengthKt#lenZ([Z)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLengthKt#isEmpty([I)Z" _root_.spec.ArrLengthKt.isEmpty

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLengthKt#lastIndex([I)I" _root_.spec.ArrLengthKt.lastIndex

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLengthKt#lenAfterWrite([I)I" _root_.spec.ArrLengthKt.lenAfterWrite

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLengthKt#lenB([B)I" _root_.spec.ArrLengthKt.lenB

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLengthKt#lenC([C)I" _root_.spec.ArrLengthKt.lenC

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLengthKt#lenI([I)I" _root_.spec.ArrLengthKt.lenI

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLengthKt#lenInner([[II)I" _root_.spec.ArrLengthKt.lenInner

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLengthKt#lenJ([J)I" _root_.spec.ArrLengthKt.lenJ

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLengthKt#lenRows([[I)I" _root_.spec.ArrLengthKt.lenRows

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLengthKt#lenS([S)I" _root_.spec.ArrLengthKt.lenS

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLengthKt#lenSum([I[J[B)I" _root_.spec.ArrLengthKt.lenSum

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLengthKt#lenZ([Z)I" _root_.spec.ArrLengthKt.lenZ

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLengthKt#isEmpty([I)Z" _root_.spec.ArrLengthKt.isEmpty _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLengthKt#isEmpty([I)Z" _root_.spec.ArrLengthKt.isEmpty _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLengthKt#isEmpty([I)Z"
-- tv-kinds: cond.cmp,expr.alen,expr.const,expr.conv,expr.load,op.icmpne,op.toBool,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem spec.ArrLengthKt.isEmpty.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLengthKt#isEmpty([I)Z" _root_.spec.ArrLengthKt.isEmpty [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLengthKt#lastIndex([I)I" _root_.spec.ArrLengthKt.lastIndex _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLengthKt#lastIndex([I)I" _root_.spec.ArrLengthKt.lastIndex _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLengthKt#lastIndex([I)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,op.isub,place.local,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrLengthKt.lastIndex.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLengthKt#lastIndex([I)I" _root_.spec.ArrLengthKt.lastIndex [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLengthKt#lenAfterWrite([I)I" _root_.spec.ArrLengthKt.lenAfterWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLengthKt#lenAfterWrite([I)I" _root_.spec.ArrLengthKt.lenAfterWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLengthKt#lenAfterWrite([I)I"
-- tv-kinds: expr.alen,expr.const,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrLengthKt.lenAfterWrite.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLengthKt#lenAfterWrite([I)I" _root_.spec.ArrLengthKt.lenAfterWrite [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLengthKt#lenB([B)I" _root_.spec.ArrLengthKt.lenB _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLengthKt#lenB([B)I" _root_.spec.ArrLengthKt.lenB _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLengthKt#lenB([B)I"
-- tv-kinds: expr.alen,place.local,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrLengthKt.lenB.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLengthKt#lenB([B)I" _root_.spec.ArrLengthKt.lenB [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLengthKt#lenC([C)I" _root_.spec.ArrLengthKt.lenC _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLengthKt#lenC([C)I" _root_.spec.ArrLengthKt.lenC _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLengthKt#lenC([C)I"
-- tv-kinds: expr.alen,place.local,stmt.check.nonnull,stmt.return,type.C,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrLengthKt.lenC.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLengthKt#lenC([C)I" _root_.spec.ArrLengthKt.lenC [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLengthKt#lenI([I)I" _root_.spec.ArrLengthKt.lenI _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLengthKt#lenI([I)I" _root_.spec.ArrLengthKt.lenI _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLengthKt#lenI([I)I"
-- tv-kinds: expr.alen,place.local,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrLengthKt.lenI.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLengthKt#lenI([I)I" _root_.spec.ArrLengthKt.lenI [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLengthKt#lenInner([[II)I" _root_.spec.ArrLengthKt.lenInner _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLengthKt#lenInner([[II)I" _root_.spec.ArrLengthKt.lenInner _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLengthKt#lenInner([[II)I"
-- tv-kinds: expr.alen,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrLengthKt.lenInner.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLengthKt#lenInner([[II)I" _root_.spec.ArrLengthKt.lenInner [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLengthKt#lenJ([J)I" _root_.spec.ArrLengthKt.lenJ _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLengthKt#lenJ([J)I" _root_.spec.ArrLengthKt.lenJ _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLengthKt#lenJ([J)I"
-- tv-kinds: expr.alen,place.local,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.ArrLengthKt.lenJ.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLengthKt#lenJ([J)I" _root_.spec.ArrLengthKt.lenJ [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLengthKt#lenRows([[I)I" _root_.spec.ArrLengthKt.lenRows _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLengthKt#lenRows([[I)I" _root_.spec.ArrLengthKt.lenRows _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLengthKt#lenRows([[I)I"
-- tv-kinds: expr.alen,place.local,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrLengthKt.lenRows.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLengthKt#lenRows([[I)I" _root_.spec.ArrLengthKt.lenRows [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLengthKt#lenS([S)I" _root_.spec.ArrLengthKt.lenS _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLengthKt#lenS([S)I" _root_.spec.ArrLengthKt.lenS _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLengthKt#lenS([S)I"
-- tv-kinds: expr.alen,place.local,stmt.check.nonnull,stmt.return,type.I,type.S,type.arr
-- tv-covered: yes
theorem spec.ArrLengthKt.lenS.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLengthKt#lenS([S)I" _root_.spec.ArrLengthKt.lenS [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLengthKt#lenSum([I[J[B)I" _root_.spec.ArrLengthKt.lenSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLengthKt#lenSum([I[J[B)I" _root_.spec.ArrLengthKt.lenSum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLengthKt#lenSum([I[J[B)I"
-- tv-kinds: expr.alen,expr.binop,op.iadd,place.local,stmt.check.nonnull,stmt.return,type.B,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.ArrLengthKt.lenSum.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLengthKt#lenSum([I[J[B)I" _root_.spec.ArrLengthKt.lenSum [] [(.nonnull 0), (.nonnull 1), (.nonnull 2), (.unshared 0), (.unshared 1), (.unshared 2), (.disjoint 0 1), (.disjoint 0 2), (.disjoint 1 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLengthKt#lenZ([Z)I" _root_.spec.ArrLengthKt.lenZ _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLengthKt#lenZ([Z)I" _root_.spec.ArrLengthKt.lenZ _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLengthKt#lenZ([Z)I"
-- tv-kinds: expr.alen,place.local,stmt.check.nonnull,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem spec.ArrLengthKt.lenZ.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLengthKt#lenZ([Z)I" _root_.spec.ArrLengthKt.lenZ [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
