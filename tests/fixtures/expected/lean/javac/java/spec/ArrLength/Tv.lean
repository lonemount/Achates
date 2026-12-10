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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLength#isEmpty([I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLength#lastIndex([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLength#lenAfterWrite([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLength#lenB([B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLength#lenC([C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLength#lenI([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLength#lenInner([[II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLength#lenJ([J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLength#lenRows([[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLength#lenS([S)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLength#lenSum([I[J[B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLength#lenZ([Z)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLength#isEmpty([I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLength#lastIndex([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLength#lenAfterWrite([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLength#lenB([B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLength#lenC([C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLength#lenI([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLength#lenInner([[II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLength#lenJ([J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLength#lenRows([[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLength#lenS([S)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLength#lenSum([I[J[B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLength#lenZ([Z)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLength#isEmpty([I)Z"

achates_tv_active_leaf "active:spec.ArrLength#isEmpty([I)Z:0" ["spec.ArrLength#isEmpty([I)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLength#isEmpty([I)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLength#isEmpty([I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLength#isEmpty([I)Z:0") "spec.ArrLength#isEmpty([I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLength#isEmpty([I)Z") (achates_tv_active% "active:spec.ArrLength#isEmpty([I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#isEmpty([I)Z:0") (achates_tv_active% "active:spec.ArrLength#isEmpty([I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#isEmpty([I)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLength#isEmpty([I)Z" (achates_tv_active% "active:spec.ArrLength#isEmpty([I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLength#isEmpty([I)Z" (achates_tv_active% "active:spec.ArrLength#isEmpty([I)Z:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLength#isEmpty([I)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLength#isEmpty([I)Z"

achates_tv_route_record _root_.Ir.doc "spec.ArrLength#isEmpty([I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#isEmpty([I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#isEmpty([I)Z:0") "spec.ArrLength#isEmpty([I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#isEmpty([I)Z:0") (achates_tv_active% "active:spec.ArrLength#isEmpty([I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#isEmpty([I)Z:0") "spec.ArrLength#isEmpty([I)Z"

achates_tv_words _root_.Ir.doc "spec.ArrLength#isEmpty([I)Z"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLength#lastIndex([I)I"

achates_tv_active_leaf "active:spec.ArrLength#lastIndex([I)I:0" ["spec.ArrLength#lastIndex([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLength#lastIndex([I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLength#lastIndex([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLength#lastIndex([I)I:0") "spec.ArrLength#lastIndex([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLength#lastIndex([I)I") (achates_tv_active% "active:spec.ArrLength#lastIndex([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lastIndex([I)I:0") (achates_tv_active% "active:spec.ArrLength#lastIndex([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lastIndex([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLength#lastIndex([I)I" (achates_tv_active% "active:spec.ArrLength#lastIndex([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLength#lastIndex([I)I" (achates_tv_active% "active:spec.ArrLength#lastIndex([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLength#lastIndex([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLength#lastIndex([I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLength#lastIndex([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lastIndex([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lastIndex([I)I:0") "spec.ArrLength#lastIndex([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lastIndex([I)I:0") (achates_tv_active% "active:spec.ArrLength#lastIndex([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lastIndex([I)I:0") "spec.ArrLength#lastIndex([I)I"

achates_tv_words _root_.Ir.doc "spec.ArrLength#lastIndex([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLength#lenAfterWrite([I)I"

achates_tv_active_leaf "active:spec.ArrLength#lenAfterWrite([I)I:0" ["spec.ArrLength#lenAfterWrite([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLength#lenAfterWrite([I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLength#lenAfterWrite([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLength#lenAfterWrite([I)I:0") "spec.ArrLength#lenAfterWrite([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLength#lenAfterWrite([I)I") (achates_tv_active% "active:spec.ArrLength#lenAfterWrite([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenAfterWrite([I)I:0") (achates_tv_active% "active:spec.ArrLength#lenAfterWrite([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenAfterWrite([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLength#lenAfterWrite([I)I" (achates_tv_active% "active:spec.ArrLength#lenAfterWrite([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLength#lenAfterWrite([I)I" (achates_tv_active% "active:spec.ArrLength#lenAfterWrite([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLength#lenAfterWrite([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLength#lenAfterWrite([I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLength#lenAfterWrite([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenAfterWrite([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenAfterWrite([I)I:0") "spec.ArrLength#lenAfterWrite([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenAfterWrite([I)I:0") (achates_tv_active% "active:spec.ArrLength#lenAfterWrite([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenAfterWrite([I)I:0") "spec.ArrLength#lenAfterWrite([I)I"

achates_tv_words _root_.Ir.doc "spec.ArrLength#lenAfterWrite([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLength#lenB([B)I"

achates_tv_active_leaf "active:spec.ArrLength#lenB([B)I:0" ["spec.ArrLength#lenB([B)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLength#lenB([B)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLength#lenB([B)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLength#lenB([B)I:0") "spec.ArrLength#lenB([B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLength#lenB([B)I") (achates_tv_active% "active:spec.ArrLength#lenB([B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenB([B)I:0") (achates_tv_active% "active:spec.ArrLength#lenB([B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenB([B)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLength#lenB([B)I" (achates_tv_active% "active:spec.ArrLength#lenB([B)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLength#lenB([B)I" (achates_tv_active% "active:spec.ArrLength#lenB([B)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLength#lenB([B)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLength#lenB([B)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLength#lenB([B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenB([B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenB([B)I:0") "spec.ArrLength#lenB([B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenB([B)I:0") (achates_tv_active% "active:spec.ArrLength#lenB([B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenB([B)I:0") "spec.ArrLength#lenB([B)I"

achates_tv_words _root_.Ir.doc "spec.ArrLength#lenB([B)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLength#lenC([C)I"

achates_tv_active_leaf "active:spec.ArrLength#lenC([C)I:0" ["spec.ArrLength#lenC([C)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLength#lenC([C)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLength#lenC([C)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLength#lenC([C)I:0") "spec.ArrLength#lenC([C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLength#lenC([C)I") (achates_tv_active% "active:spec.ArrLength#lenC([C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenC([C)I:0") (achates_tv_active% "active:spec.ArrLength#lenC([C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenC([C)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLength#lenC([C)I" (achates_tv_active% "active:spec.ArrLength#lenC([C)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLength#lenC([C)I" (achates_tv_active% "active:spec.ArrLength#lenC([C)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLength#lenC([C)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLength#lenC([C)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLength#lenC([C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenC([C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenC([C)I:0") "spec.ArrLength#lenC([C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenC([C)I:0") (achates_tv_active% "active:spec.ArrLength#lenC([C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenC([C)I:0") "spec.ArrLength#lenC([C)I"

achates_tv_words _root_.Ir.doc "spec.ArrLength#lenC([C)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLength#lenI([I)I"

achates_tv_active_leaf "active:spec.ArrLength#lenI([I)I:0" ["spec.ArrLength#lenI([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLength#lenI([I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLength#lenI([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLength#lenI([I)I:0") "spec.ArrLength#lenI([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLength#lenI([I)I") (achates_tv_active% "active:spec.ArrLength#lenI([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenI([I)I:0") (achates_tv_active% "active:spec.ArrLength#lenI([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenI([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLength#lenI([I)I" (achates_tv_active% "active:spec.ArrLength#lenI([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLength#lenI([I)I" (achates_tv_active% "active:spec.ArrLength#lenI([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLength#lenI([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLength#lenI([I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLength#lenI([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenI([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenI([I)I:0") "spec.ArrLength#lenI([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenI([I)I:0") (achates_tv_active% "active:spec.ArrLength#lenI([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenI([I)I:0") "spec.ArrLength#lenI([I)I"

achates_tv_words _root_.Ir.doc "spec.ArrLength#lenI([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLength#lenInner([[II)I"

achates_tv_active_leaf "active:spec.ArrLength#lenInner([[II)I:0" ["spec.ArrLength#lenInner([[II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLength#lenInner([[II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLength#lenInner([[II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLength#lenInner([[II)I:0") "spec.ArrLength#lenInner([[II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLength#lenInner([[II)I") (achates_tv_active% "active:spec.ArrLength#lenInner([[II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenInner([[II)I:0") (achates_tv_active% "active:spec.ArrLength#lenInner([[II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenInner([[II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLength#lenInner([[II)I" (achates_tv_active% "active:spec.ArrLength#lenInner([[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLength#lenInner([[II)I" (achates_tv_active% "active:spec.ArrLength#lenInner([[II)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLength#lenInner([[II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLength#lenInner([[II)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLength#lenInner([[II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenInner([[II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenInner([[II)I:0") "spec.ArrLength#lenInner([[II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenInner([[II)I:0") (achates_tv_active% "active:spec.ArrLength#lenInner([[II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenInner([[II)I:0") "spec.ArrLength#lenInner([[II)I"

achates_tv_words _root_.Ir.doc "spec.ArrLength#lenInner([[II)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLength#lenJ([J)I"

achates_tv_active_leaf "active:spec.ArrLength#lenJ([J)I:0" ["spec.ArrLength#lenJ([J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLength#lenJ([J)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLength#lenJ([J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLength#lenJ([J)I:0") "spec.ArrLength#lenJ([J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLength#lenJ([J)I") (achates_tv_active% "active:spec.ArrLength#lenJ([J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenJ([J)I:0") (achates_tv_active% "active:spec.ArrLength#lenJ([J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenJ([J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLength#lenJ([J)I" (achates_tv_active% "active:spec.ArrLength#lenJ([J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLength#lenJ([J)I" (achates_tv_active% "active:spec.ArrLength#lenJ([J)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLength#lenJ([J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLength#lenJ([J)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLength#lenJ([J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenJ([J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenJ([J)I:0") "spec.ArrLength#lenJ([J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenJ([J)I:0") (achates_tv_active% "active:spec.ArrLength#lenJ([J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenJ([J)I:0") "spec.ArrLength#lenJ([J)I"

achates_tv_words _root_.Ir.doc "spec.ArrLength#lenJ([J)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLength#lenRows([[I)I"

achates_tv_active_leaf "active:spec.ArrLength#lenRows([[I)I:0" ["spec.ArrLength#lenRows([[I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLength#lenRows([[I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLength#lenRows([[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLength#lenRows([[I)I:0") "spec.ArrLength#lenRows([[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLength#lenRows([[I)I") (achates_tv_active% "active:spec.ArrLength#lenRows([[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenRows([[I)I:0") (achates_tv_active% "active:spec.ArrLength#lenRows([[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenRows([[I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLength#lenRows([[I)I" (achates_tv_active% "active:spec.ArrLength#lenRows([[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLength#lenRows([[I)I" (achates_tv_active% "active:spec.ArrLength#lenRows([[I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLength#lenRows([[I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLength#lenRows([[I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLength#lenRows([[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenRows([[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenRows([[I)I:0") "spec.ArrLength#lenRows([[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenRows([[I)I:0") (achates_tv_active% "active:spec.ArrLength#lenRows([[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenRows([[I)I:0") "spec.ArrLength#lenRows([[I)I"

achates_tv_words _root_.Ir.doc "spec.ArrLength#lenRows([[I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLength#lenS([S)I"

achates_tv_active_leaf "active:spec.ArrLength#lenS([S)I:0" ["spec.ArrLength#lenS([S)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLength#lenS([S)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLength#lenS([S)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLength#lenS([S)I:0") "spec.ArrLength#lenS([S)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLength#lenS([S)I") (achates_tv_active% "active:spec.ArrLength#lenS([S)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenS([S)I:0") (achates_tv_active% "active:spec.ArrLength#lenS([S)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenS([S)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLength#lenS([S)I" (achates_tv_active% "active:spec.ArrLength#lenS([S)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLength#lenS([S)I" (achates_tv_active% "active:spec.ArrLength#lenS([S)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLength#lenS([S)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLength#lenS([S)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLength#lenS([S)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenS([S)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenS([S)I:0") "spec.ArrLength#lenS([S)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenS([S)I:0") (achates_tv_active% "active:spec.ArrLength#lenS([S)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenS([S)I:0") "spec.ArrLength#lenS([S)I"

achates_tv_words _root_.Ir.doc "spec.ArrLength#lenS([S)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLength#lenSum([I[J[B)I"

achates_tv_active_leaf "active:spec.ArrLength#lenSum([I[J[B)I:0" ["spec.ArrLength#lenSum([I[J[B)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLength#lenSum([I[J[B)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLength#lenSum([I[J[B)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLength#lenSum([I[J[B)I:0") "spec.ArrLength#lenSum([I[J[B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLength#lenSum([I[J[B)I") (achates_tv_active% "active:spec.ArrLength#lenSum([I[J[B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenSum([I[J[B)I:0") (achates_tv_active% "active:spec.ArrLength#lenSum([I[J[B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenSum([I[J[B)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLength#lenSum([I[J[B)I" (achates_tv_active% "active:spec.ArrLength#lenSum([I[J[B)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLength#lenSum([I[J[B)I" (achates_tv_active% "active:spec.ArrLength#lenSum([I[J[B)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLength#lenSum([I[J[B)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLength#lenSum([I[J[B)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLength#lenSum([I[J[B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenSum([I[J[B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenSum([I[J[B)I:0") "spec.ArrLength#lenSum([I[J[B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenSum([I[J[B)I:0") (achates_tv_active% "active:spec.ArrLength#lenSum([I[J[B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenSum([I[J[B)I:0") "spec.ArrLength#lenSum([I[J[B)I"

achates_tv_words _root_.Ir.doc "spec.ArrLength#lenSum([I[J[B)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLength#lenZ([Z)I"

achates_tv_active_leaf "active:spec.ArrLength#lenZ([Z)I:0" ["spec.ArrLength#lenZ([Z)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLength#lenZ([Z)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLength#lenZ([Z)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLength#lenZ([Z)I:0") "spec.ArrLength#lenZ([Z)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLength#lenZ([Z)I") (achates_tv_active% "active:spec.ArrLength#lenZ([Z)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenZ([Z)I:0") (achates_tv_active% "active:spec.ArrLength#lenZ([Z)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenZ([Z)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLength#lenZ([Z)I" (achates_tv_active% "active:spec.ArrLength#lenZ([Z)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLength#lenZ([Z)I" (achates_tv_active% "active:spec.ArrLength#lenZ([Z)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLength#lenZ([Z)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLength#lenZ([Z)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrLength#lenZ([Z)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenZ([Z)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenZ([Z)I:0") "spec.ArrLength#lenZ([Z)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenZ([Z)I:0") (achates_tv_active% "active:spec.ArrLength#lenZ([Z)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLength#lenZ([Z)I:0") "spec.ArrLength#lenZ([Z)I"

achates_tv_words _root_.Ir.doc "spec.ArrLength#lenZ([Z)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLength#isEmpty([I)Z" _root_.spec.ArrLength.isEmpty

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLength#lastIndex([I)I" _root_.spec.ArrLength.lastIndex

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLength#lenAfterWrite([I)I" _root_.spec.ArrLength.lenAfterWrite

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLength#lenB([B)I" _root_.spec.ArrLength.lenB

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLength#lenC([C)I" _root_.spec.ArrLength.lenC

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLength#lenI([I)I" _root_.spec.ArrLength.lenI

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLength#lenInner([[II)I" _root_.spec.ArrLength.lenInner

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLength#lenJ([J)I" _root_.spec.ArrLength.lenJ

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLength#lenRows([[I)I" _root_.spec.ArrLength.lenRows

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLength#lenS([S)I" _root_.spec.ArrLength.lenS

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLength#lenSum([I[J[B)I" _root_.spec.ArrLength.lenSum

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLength#lenZ([Z)I" _root_.spec.ArrLength.lenZ

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLength#isEmpty([I)Z" _root_.spec.ArrLength.isEmpty _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLength#isEmpty([I)Z" _root_.spec.ArrLength.isEmpty _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLength#isEmpty([I)Z"
-- tv-kinds: cond.cmp,expr.alen,expr.const,expr.conv,expr.load,op.icmpne,op.toBool,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem spec.ArrLength.isEmpty.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLength#isEmpty([I)Z" _root_.spec.ArrLength.isEmpty [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLength#lastIndex([I)I" _root_.spec.ArrLength.lastIndex _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLength#lastIndex([I)I" _root_.spec.ArrLength.lastIndex _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLength#lastIndex([I)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,op.isub,place.local,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrLength.lastIndex.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLength#lastIndex([I)I" _root_.spec.ArrLength.lastIndex [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLength#lenAfterWrite([I)I" _root_.spec.ArrLength.lenAfterWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLength#lenAfterWrite([I)I" _root_.spec.ArrLength.lenAfterWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLength#lenAfterWrite([I)I"
-- tv-kinds: expr.alen,expr.const,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrLength.lenAfterWrite.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLength#lenAfterWrite([I)I" _root_.spec.ArrLength.lenAfterWrite [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLength#lenB([B)I" _root_.spec.ArrLength.lenB _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLength#lenB([B)I" _root_.spec.ArrLength.lenB _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLength#lenB([B)I"
-- tv-kinds: expr.alen,place.local,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrLength.lenB.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLength#lenB([B)I" _root_.spec.ArrLength.lenB [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLength#lenC([C)I" _root_.spec.ArrLength.lenC _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLength#lenC([C)I" _root_.spec.ArrLength.lenC _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLength#lenC([C)I"
-- tv-kinds: expr.alen,place.local,stmt.check.nonnull,stmt.return,type.C,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrLength.lenC.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLength#lenC([C)I" _root_.spec.ArrLength.lenC [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLength#lenI([I)I" _root_.spec.ArrLength.lenI _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLength#lenI([I)I" _root_.spec.ArrLength.lenI _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLength#lenI([I)I"
-- tv-kinds: expr.alen,place.local,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrLength.lenI.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLength#lenI([I)I" _root_.spec.ArrLength.lenI [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLength#lenInner([[II)I" _root_.spec.ArrLength.lenInner _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLength#lenInner([[II)I" _root_.spec.ArrLength.lenInner _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLength#lenInner([[II)I"
-- tv-kinds: expr.alen,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrLength.lenInner.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLength#lenInner([[II)I" _root_.spec.ArrLength.lenInner [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLength#lenJ([J)I" _root_.spec.ArrLength.lenJ _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLength#lenJ([J)I" _root_.spec.ArrLength.lenJ _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLength#lenJ([J)I"
-- tv-kinds: expr.alen,place.local,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.ArrLength.lenJ.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLength#lenJ([J)I" _root_.spec.ArrLength.lenJ [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLength#lenRows([[I)I" _root_.spec.ArrLength.lenRows _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLength#lenRows([[I)I" _root_.spec.ArrLength.lenRows _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLength#lenRows([[I)I"
-- tv-kinds: expr.alen,place.local,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrLength.lenRows.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLength#lenRows([[I)I" _root_.spec.ArrLength.lenRows [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLength#lenS([S)I" _root_.spec.ArrLength.lenS _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLength#lenS([S)I" _root_.spec.ArrLength.lenS _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLength#lenS([S)I"
-- tv-kinds: expr.alen,place.local,stmt.check.nonnull,stmt.return,type.I,type.S,type.arr
-- tv-covered: yes
theorem spec.ArrLength.lenS.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLength#lenS([S)I" _root_.spec.ArrLength.lenS [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLength#lenSum([I[J[B)I" _root_.spec.ArrLength.lenSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLength#lenSum([I[J[B)I" _root_.spec.ArrLength.lenSum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLength#lenSum([I[J[B)I"
-- tv-kinds: expr.alen,expr.binop,op.iadd,place.local,stmt.check.nonnull,stmt.return,type.B,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.ArrLength.lenSum.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLength#lenSum([I[J[B)I" _root_.spec.ArrLength.lenSum [] [(.nonnull 0), (.nonnull 1), (.nonnull 2), (.unshared 0), (.unshared 1), (.unshared 2), (.disjoint 0 1), (.disjoint 0 2), (.disjoint 1 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLength#lenZ([Z)I" _root_.spec.ArrLength.lenZ _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLength#lenZ([Z)I" _root_.spec.ArrLength.lenZ _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLength#lenZ([Z)I"
-- tv-kinds: expr.alen,place.local,stmt.check.nonnull,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem spec.ArrLength.lenZ.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLength#lenZ([Z)I" _root_.spec.ArrLength.lenZ [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
