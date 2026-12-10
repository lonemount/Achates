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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "KtKt#bang([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "KtKt#cell([[III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "KtKt#copyFirst([I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "KtKt#countTrue([Z)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "KtKt#fill([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "KtKt#first([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "KtKt#firstOrNeg([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "KtKt#lastByte([B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "KtKt#lenOrZero([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "KtKt#mk(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "KtKt#nothing([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "KtKt#sumTo([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "KtKt#swap([III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "KtKt#whenNull([I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#bang([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#cell([[III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#copyFirst([I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#countTrue([Z)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#fill([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#first([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#firstOrNeg([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#lastByte([B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#lenOrZero([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#mk(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#nothing([I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#sumTo([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#swap([III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#whenNull([I)I"

achates_tv_activation_root _root_.Ir.doc "KtKt#bang([I)I"

achates_tv_active_leaf "active:KtKt#bang([I)I:0" ["KtKt#bang([I)I"]

achates_tv_order_key (achates_tv_active% "active:KtKt#bang([I)I:0") 0

achates_tv_order (achates_tv_active% "active:KtKt#bang([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:KtKt#bang([I)I:0") "KtKt#bang([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "KtKt#bang([I)I") (achates_tv_active% "active:KtKt#bang([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#bang([I)I:0") (achates_tv_active% "active:KtKt#bang([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#bang([I)I:0")

achates_tv_activation_included _root_.Ir.doc "KtKt#bang([I)I" (achates_tv_active% "active:KtKt#bang([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "KtKt#bang([I)I" (achates_tv_active% "active:KtKt#bang([I)I:0")

achates_tv_reads _root_.Ir.doc "KtKt#bang([I)I"

achates_tv_empty_reads _root_.Ir.doc "KtKt#bang([I)I"

achates_tv_route_record _root_.Ir.doc "KtKt#bang([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#bang([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#bang([I)I:0") "KtKt#bang([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#bang([I)I:0") (achates_tv_active% "active:KtKt#bang([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#bang([I)I:0") "KtKt#bang([I)I"

achates_tv_words _root_.Ir.doc "KtKt#bang([I)I"

achates_tv_activation_root _root_.Ir.doc "KtKt#cell([[III)I"

achates_tv_active_leaf "active:KtKt#cell([[III)I:0" ["KtKt#cell([[III)I"]

achates_tv_order_key (achates_tv_active% "active:KtKt#cell([[III)I:0") 0

achates_tv_order (achates_tv_active% "active:KtKt#cell([[III)I:0")

achates_tv_reached_member (achates_tv_active% "active:KtKt#cell([[III)I:0") "KtKt#cell([[III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "KtKt#cell([[III)I") (achates_tv_active% "active:KtKt#cell([[III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#cell([[III)I:0") (achates_tv_active% "active:KtKt#cell([[III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#cell([[III)I:0")

achates_tv_activation_included _root_.Ir.doc "KtKt#cell([[III)I" (achates_tv_active% "active:KtKt#cell([[III)I:0")

achates_tv_activation_complete _root_.Ir.doc "KtKt#cell([[III)I" (achates_tv_active% "active:KtKt#cell([[III)I:0")

achates_tv_reads _root_.Ir.doc "KtKt#cell([[III)I"

achates_tv_empty_reads _root_.Ir.doc "KtKt#cell([[III)I"

achates_tv_route_record _root_.Ir.doc "KtKt#cell([[III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#cell([[III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#cell([[III)I:0") "KtKt#cell([[III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#cell([[III)I:0") (achates_tv_active% "active:KtKt#cell([[III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#cell([[III)I:0") "KtKt#cell([[III)I"

achates_tv_words _root_.Ir.doc "KtKt#cell([[III)I"

achates_tv_activation_root _root_.Ir.doc "KtKt#copyFirst([I[I)V"

achates_tv_active_leaf "active:KtKt#copyFirst([I[I)V:0" ["KtKt#copyFirst([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:KtKt#copyFirst([I[I)V:0") 0

achates_tv_order (achates_tv_active% "active:KtKt#copyFirst([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:KtKt#copyFirst([I[I)V:0") "KtKt#copyFirst([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "KtKt#copyFirst([I[I)V") (achates_tv_active% "active:KtKt#copyFirst([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#copyFirst([I[I)V:0") (achates_tv_active% "active:KtKt#copyFirst([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#copyFirst([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "KtKt#copyFirst([I[I)V" (achates_tv_active% "active:KtKt#copyFirst([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "KtKt#copyFirst([I[I)V" (achates_tv_active% "active:KtKt#copyFirst([I[I)V:0")

achates_tv_reads _root_.Ir.doc "KtKt#copyFirst([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "KtKt#copyFirst([I[I)V"

achates_tv_route_record _root_.Ir.doc "KtKt#copyFirst([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#copyFirst([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#copyFirst([I[I)V:0") "KtKt#copyFirst([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#copyFirst([I[I)V:0") (achates_tv_active% "active:KtKt#copyFirst([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#copyFirst([I[I)V:0") "KtKt#copyFirst([I[I)V"

achates_tv_words _root_.Ir.doc "KtKt#copyFirst([I[I)V"

achates_tv_activation_root _root_.Ir.doc "KtKt#countTrue([Z)I"

achates_tv_active_leaf "active:KtKt#countTrue([Z)I:0" ["KtKt#countTrue([Z)I"]

achates_tv_order_key (achates_tv_active% "active:KtKt#countTrue([Z)I:0") 0

achates_tv_order (achates_tv_active% "active:KtKt#countTrue([Z)I:0")

achates_tv_reached_member (achates_tv_active% "active:KtKt#countTrue([Z)I:0") "KtKt#countTrue([Z)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "KtKt#countTrue([Z)I") (achates_tv_active% "active:KtKt#countTrue([Z)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#countTrue([Z)I:0") (achates_tv_active% "active:KtKt#countTrue([Z)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#countTrue([Z)I:0")

achates_tv_activation_included _root_.Ir.doc "KtKt#countTrue([Z)I" (achates_tv_active% "active:KtKt#countTrue([Z)I:0")

achates_tv_activation_complete _root_.Ir.doc "KtKt#countTrue([Z)I" (achates_tv_active% "active:KtKt#countTrue([Z)I:0")

achates_tv_reads _root_.Ir.doc "KtKt#countTrue([Z)I"

achates_tv_empty_reads _root_.Ir.doc "KtKt#countTrue([Z)I"

achates_tv_route_record _root_.Ir.doc "KtKt#countTrue([Z)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#countTrue([Z)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#countTrue([Z)I:0") "KtKt#countTrue([Z)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#countTrue([Z)I:0") (achates_tv_active% "active:KtKt#countTrue([Z)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#countTrue([Z)I:0") "KtKt#countTrue([Z)I"

achates_tv_words _root_.Ir.doc "KtKt#countTrue([Z)I"

achates_tv_activation_root _root_.Ir.doc "KtKt#fill([II)V"

achates_tv_active_leaf "active:KtKt#fill([II)V:0" ["KtKt#fill([II)V"]

achates_tv_order_key (achates_tv_active% "active:KtKt#fill([II)V:0") 0

achates_tv_order (achates_tv_active% "active:KtKt#fill([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:KtKt#fill([II)V:0") "KtKt#fill([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "KtKt#fill([II)V") (achates_tv_active% "active:KtKt#fill([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#fill([II)V:0") (achates_tv_active% "active:KtKt#fill([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#fill([II)V:0")

achates_tv_activation_included _root_.Ir.doc "KtKt#fill([II)V" (achates_tv_active% "active:KtKt#fill([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "KtKt#fill([II)V" (achates_tv_active% "active:KtKt#fill([II)V:0")

achates_tv_reads _root_.Ir.doc "KtKt#fill([II)V"

achates_tv_empty_reads _root_.Ir.doc "KtKt#fill([II)V"

achates_tv_route_record _root_.Ir.doc "KtKt#fill([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#fill([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#fill([II)V:0") "KtKt#fill([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#fill([II)V:0") (achates_tv_active% "active:KtKt#fill([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#fill([II)V:0") "KtKt#fill([II)V"

achates_tv_words _root_.Ir.doc "KtKt#fill([II)V"

achates_tv_activation_root _root_.Ir.doc "KtKt#first([I)I"

achates_tv_active_leaf "active:KtKt#first([I)I:0" ["KtKt#first([I)I"]

achates_tv_order_key (achates_tv_active% "active:KtKt#first([I)I:0") 0

achates_tv_order (achates_tv_active% "active:KtKt#first([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:KtKt#first([I)I:0") "KtKt#first([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "KtKt#first([I)I") (achates_tv_active% "active:KtKt#first([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#first([I)I:0") (achates_tv_active% "active:KtKt#first([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#first([I)I:0")

achates_tv_activation_included _root_.Ir.doc "KtKt#first([I)I" (achates_tv_active% "active:KtKt#first([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "KtKt#first([I)I" (achates_tv_active% "active:KtKt#first([I)I:0")

achates_tv_reads _root_.Ir.doc "KtKt#first([I)I"

achates_tv_empty_reads _root_.Ir.doc "KtKt#first([I)I"

achates_tv_route_record _root_.Ir.doc "KtKt#first([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#first([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#first([I)I:0") "KtKt#first([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#first([I)I:0") (achates_tv_active% "active:KtKt#first([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#first([I)I:0") "KtKt#first([I)I"

achates_tv_words _root_.Ir.doc "KtKt#first([I)I"

achates_tv_activation_root _root_.Ir.doc "KtKt#firstOrNeg([I)I"

achates_tv_active_leaf "active:KtKt#firstOrNeg([I)I:0" ["KtKt#firstOrNeg([I)I"]

achates_tv_order_key (achates_tv_active% "active:KtKt#firstOrNeg([I)I:0") 0

achates_tv_order (achates_tv_active% "active:KtKt#firstOrNeg([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:KtKt#firstOrNeg([I)I:0") "KtKt#firstOrNeg([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "KtKt#firstOrNeg([I)I") (achates_tv_active% "active:KtKt#firstOrNeg([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#firstOrNeg([I)I:0") (achates_tv_active% "active:KtKt#firstOrNeg([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#firstOrNeg([I)I:0")

achates_tv_activation_included _root_.Ir.doc "KtKt#firstOrNeg([I)I" (achates_tv_active% "active:KtKt#firstOrNeg([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "KtKt#firstOrNeg([I)I" (achates_tv_active% "active:KtKt#firstOrNeg([I)I:0")

achates_tv_reads _root_.Ir.doc "KtKt#firstOrNeg([I)I"

achates_tv_empty_reads _root_.Ir.doc "KtKt#firstOrNeg([I)I"

achates_tv_route_record _root_.Ir.doc "KtKt#firstOrNeg([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#firstOrNeg([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#firstOrNeg([I)I:0") "KtKt#firstOrNeg([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#firstOrNeg([I)I:0") (achates_tv_active% "active:KtKt#firstOrNeg([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#firstOrNeg([I)I:0") "KtKt#firstOrNeg([I)I"

achates_tv_words _root_.Ir.doc "KtKt#firstOrNeg([I)I"

achates_tv_activation_root _root_.Ir.doc "KtKt#lastByte([B)I"

achates_tv_active_leaf "active:KtKt#lastByte([B)I:0" ["KtKt#lastByte([B)I"]

achates_tv_order_key (achates_tv_active% "active:KtKt#lastByte([B)I:0") 0

achates_tv_order (achates_tv_active% "active:KtKt#lastByte([B)I:0")

achates_tv_reached_member (achates_tv_active% "active:KtKt#lastByte([B)I:0") "KtKt#lastByte([B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "KtKt#lastByte([B)I") (achates_tv_active% "active:KtKt#lastByte([B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#lastByte([B)I:0") (achates_tv_active% "active:KtKt#lastByte([B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#lastByte([B)I:0")

achates_tv_activation_included _root_.Ir.doc "KtKt#lastByte([B)I" (achates_tv_active% "active:KtKt#lastByte([B)I:0")

achates_tv_activation_complete _root_.Ir.doc "KtKt#lastByte([B)I" (achates_tv_active% "active:KtKt#lastByte([B)I:0")

achates_tv_reads _root_.Ir.doc "KtKt#lastByte([B)I"

achates_tv_empty_reads _root_.Ir.doc "KtKt#lastByte([B)I"

achates_tv_route_record _root_.Ir.doc "KtKt#lastByte([B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#lastByte([B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#lastByte([B)I:0") "KtKt#lastByte([B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#lastByte([B)I:0") (achates_tv_active% "active:KtKt#lastByte([B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#lastByte([B)I:0") "KtKt#lastByte([B)I"

achates_tv_words _root_.Ir.doc "KtKt#lastByte([B)I"

achates_tv_activation_root _root_.Ir.doc "KtKt#lenOrZero([I)I"

achates_tv_active_leaf "active:KtKt#lenOrZero([I)I:0" ["KtKt#lenOrZero([I)I"]

achates_tv_order_key (achates_tv_active% "active:KtKt#lenOrZero([I)I:0") 0

achates_tv_order (achates_tv_active% "active:KtKt#lenOrZero([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:KtKt#lenOrZero([I)I:0") "KtKt#lenOrZero([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "KtKt#lenOrZero([I)I") (achates_tv_active% "active:KtKt#lenOrZero([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#lenOrZero([I)I:0") (achates_tv_active% "active:KtKt#lenOrZero([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#lenOrZero([I)I:0")

achates_tv_activation_included _root_.Ir.doc "KtKt#lenOrZero([I)I" (achates_tv_active% "active:KtKt#lenOrZero([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "KtKt#lenOrZero([I)I" (achates_tv_active% "active:KtKt#lenOrZero([I)I:0")

achates_tv_reads _root_.Ir.doc "KtKt#lenOrZero([I)I"

achates_tv_empty_reads _root_.Ir.doc "KtKt#lenOrZero([I)I"

achates_tv_route_record _root_.Ir.doc "KtKt#lenOrZero([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#lenOrZero([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#lenOrZero([I)I:0") "KtKt#lenOrZero([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#lenOrZero([I)I:0") (achates_tv_active% "active:KtKt#lenOrZero([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#lenOrZero([I)I:0") "KtKt#lenOrZero([I)I"

achates_tv_words _root_.Ir.doc "KtKt#lenOrZero([I)I"

achates_tv_activation_root _root_.Ir.doc "KtKt#mk(I)[I"

achates_tv_active_leaf "active:KtKt#mk(I)[I:0" ["KtKt#mk(I)[I"]

achates_tv_order_key (achates_tv_active% "active:KtKt#mk(I)[I:0") 0

achates_tv_order (achates_tv_active% "active:KtKt#mk(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:KtKt#mk(I)[I:0") "KtKt#mk(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "KtKt#mk(I)[I") (achates_tv_active% "active:KtKt#mk(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#mk(I)[I:0") (achates_tv_active% "active:KtKt#mk(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#mk(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "KtKt#mk(I)[I" (achates_tv_active% "active:KtKt#mk(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "KtKt#mk(I)[I" (achates_tv_active% "active:KtKt#mk(I)[I:0")

achates_tv_reads _root_.Ir.doc "KtKt#mk(I)[I"

achates_tv_empty_reads _root_.Ir.doc "KtKt#mk(I)[I"

achates_tv_route_record _root_.Ir.doc "KtKt#mk(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#mk(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#mk(I)[I:0") "KtKt#mk(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#mk(I)[I:0") (achates_tv_active% "active:KtKt#mk(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#mk(I)[I:0") "KtKt#mk(I)[I"

achates_tv_words _root_.Ir.doc "KtKt#mk(I)[I"

achates_tv_activation_root _root_.Ir.doc "KtKt#nothing([I)V"

achates_tv_active_leaf "active:KtKt#nothing([I)V:0" ["KtKt#nothing([I)V"]

achates_tv_order_key (achates_tv_active% "active:KtKt#nothing([I)V:0") 0

achates_tv_order (achates_tv_active% "active:KtKt#nothing([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:KtKt#nothing([I)V:0") "KtKt#nothing([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "KtKt#nothing([I)V") (achates_tv_active% "active:KtKt#nothing([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#nothing([I)V:0") (achates_tv_active% "active:KtKt#nothing([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#nothing([I)V:0")

achates_tv_activation_included _root_.Ir.doc "KtKt#nothing([I)V" (achates_tv_active% "active:KtKt#nothing([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "KtKt#nothing([I)V" (achates_tv_active% "active:KtKt#nothing([I)V:0")

achates_tv_reads _root_.Ir.doc "KtKt#nothing([I)V"

achates_tv_empty_reads _root_.Ir.doc "KtKt#nothing([I)V"

achates_tv_route_record _root_.Ir.doc "KtKt#nothing([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#nothing([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#nothing([I)V:0") "KtKt#nothing([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#nothing([I)V:0") (achates_tv_active% "active:KtKt#nothing([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#nothing([I)V:0") "KtKt#nothing([I)V"

achates_tv_words _root_.Ir.doc "KtKt#nothing([I)V"

achates_tv_activation_root _root_.Ir.doc "KtKt#sumTo([II)I"

achates_tv_active_leaf "active:KtKt#sumTo([II)I:0" ["KtKt#sumTo([II)I"]

achates_tv_order_key (achates_tv_active% "active:KtKt#sumTo([II)I:0") 0

achates_tv_order (achates_tv_active% "active:KtKt#sumTo([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:KtKt#sumTo([II)I:0") "KtKt#sumTo([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "KtKt#sumTo([II)I") (achates_tv_active% "active:KtKt#sumTo([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#sumTo([II)I:0") (achates_tv_active% "active:KtKt#sumTo([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#sumTo([II)I:0")

achates_tv_activation_included _root_.Ir.doc "KtKt#sumTo([II)I" (achates_tv_active% "active:KtKt#sumTo([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "KtKt#sumTo([II)I" (achates_tv_active% "active:KtKt#sumTo([II)I:0")

achates_tv_reads _root_.Ir.doc "KtKt#sumTo([II)I"

achates_tv_empty_reads _root_.Ir.doc "KtKt#sumTo([II)I"

achates_tv_route_record _root_.Ir.doc "KtKt#sumTo([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#sumTo([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#sumTo([II)I:0") "KtKt#sumTo([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#sumTo([II)I:0") (achates_tv_active% "active:KtKt#sumTo([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#sumTo([II)I:0") "KtKt#sumTo([II)I"

achates_tv_words _root_.Ir.doc "KtKt#sumTo([II)I"

achates_tv_activation_root _root_.Ir.doc "KtKt#swap([III)V"

achates_tv_active_leaf "active:KtKt#swap([III)V:0" ["KtKt#swap([III)V"]

achates_tv_order_key (achates_tv_active% "active:KtKt#swap([III)V:0") 0

achates_tv_order (achates_tv_active% "active:KtKt#swap([III)V:0")

achates_tv_reached_member (achates_tv_active% "active:KtKt#swap([III)V:0") "KtKt#swap([III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "KtKt#swap([III)V") (achates_tv_active% "active:KtKt#swap([III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#swap([III)V:0") (achates_tv_active% "active:KtKt#swap([III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#swap([III)V:0")

achates_tv_activation_included _root_.Ir.doc "KtKt#swap([III)V" (achates_tv_active% "active:KtKt#swap([III)V:0")

achates_tv_activation_complete _root_.Ir.doc "KtKt#swap([III)V" (achates_tv_active% "active:KtKt#swap([III)V:0")

achates_tv_reads _root_.Ir.doc "KtKt#swap([III)V"

achates_tv_empty_reads _root_.Ir.doc "KtKt#swap([III)V"

achates_tv_route_record _root_.Ir.doc "KtKt#swap([III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#swap([III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#swap([III)V:0") "KtKt#swap([III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#swap([III)V:0") (achates_tv_active% "active:KtKt#swap([III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#swap([III)V:0") "KtKt#swap([III)V"

achates_tv_words _root_.Ir.doc "KtKt#swap([III)V"

achates_tv_activation_root _root_.Ir.doc "KtKt#whenNull([I)I"

achates_tv_active_leaf "active:KtKt#whenNull([I)I:0" ["KtKt#whenNull([I)I"]

achates_tv_order_key (achates_tv_active% "active:KtKt#whenNull([I)I:0") 0

achates_tv_order (achates_tv_active% "active:KtKt#whenNull([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:KtKt#whenNull([I)I:0") "KtKt#whenNull([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "KtKt#whenNull([I)I") (achates_tv_active% "active:KtKt#whenNull([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#whenNull([I)I:0") (achates_tv_active% "active:KtKt#whenNull([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#whenNull([I)I:0")

achates_tv_activation_included _root_.Ir.doc "KtKt#whenNull([I)I" (achates_tv_active% "active:KtKt#whenNull([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "KtKt#whenNull([I)I" (achates_tv_active% "active:KtKt#whenNull([I)I:0")

achates_tv_reads _root_.Ir.doc "KtKt#whenNull([I)I"

achates_tv_empty_reads _root_.Ir.doc "KtKt#whenNull([I)I"

achates_tv_route_record _root_.Ir.doc "KtKt#whenNull([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#whenNull([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#whenNull([I)I:0") "KtKt#whenNull([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#whenNull([I)I:0") (achates_tv_active% "active:KtKt#whenNull([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:KtKt#whenNull([I)I:0") "KtKt#whenNull([I)I"

achates_tv_words _root_.Ir.doc "KtKt#whenNull([I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.KtKt.countTrue.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.KtKt.countTrue.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.KtKt.countTrue.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.KtKt.countTrue.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.KtKt.countTrue.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.KtKt.countTrue.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.KtKt.countTrue.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.KtKt.countTrue.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.KtKt.countTrue.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.KtKt.countTrue.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.KtKt.countTrue.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.KtKt.countTrue.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.KtKt.countTrue.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.KtKt.countTrue.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.KtKt.countTrue.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.KtKt.countTrue.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.KtKt.countTrue.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.KtKt.countTrue.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.KtKt.countTrue.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.KtKt.countTrue.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.KtKt.fill.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.KtKt.fill.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.KtKt.fill.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.KtKt.sumTo.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.KtKt.sumTo.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.KtKt.sumTo.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "KtKt#bang([I)I" _root_.KtKt.bang

achates_tv_scalar_entry _root_.Ir.doc "KtKt#cell([[III)I" _root_.KtKt.cell

achates_tv_scalar_entry _root_.Ir.doc "KtKt#copyFirst([I[I)V" _root_.KtKt.copyFirst

achates_tv_scalar_entry _root_.Ir.doc "KtKt#countTrue([Z)I" _root_.KtKt.countTrue

achates_tv_scalar_entry _root_.Ir.doc "KtKt#fill([II)V" _root_.KtKt.fill

achates_tv_scalar_entry _root_.Ir.doc "KtKt#first([I)I" _root_.KtKt.first

achates_tv_scalar_entry _root_.Ir.doc "KtKt#firstOrNeg([I)I" _root_.KtKt.firstOrNeg

achates_tv_scalar_entry _root_.Ir.doc "KtKt#lastByte([B)I" _root_.KtKt.lastByte

achates_tv_scalar_entry _root_.Ir.doc "KtKt#lenOrZero([I)I" _root_.KtKt.lenOrZero

achates_tv_scalar_entry _root_.Ir.doc "KtKt#mk(I)[I" _root_.KtKt.mk

achates_tv_scalar_entry _root_.Ir.doc "KtKt#nothing([I)V" _root_.KtKt.nothing

achates_tv_scalar_entry _root_.Ir.doc "KtKt#sumTo([II)I" _root_.KtKt.sumTo

achates_tv_scalar_entry _root_.Ir.doc "KtKt#swap([III)V" _root_.KtKt.swap

achates_tv_scalar_entry _root_.Ir.doc "KtKt#whenNull([I)I" _root_.KtKt.whenNull

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#bang([I)I" _root_.KtKt.bang _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#bang([I)I" _root_.KtKt.bang _root_.Sem.Tv.Direction.backward

-- tv-method: "KtKt#bang([I)I"
-- tv-kinds: expr.alen,flag.nullable,place.local,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem KtKt.bang.tv : _root_.Sem.tv _root_.Ir.doc "KtKt#bang([I)I" _root_.KtKt.bang [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#cell([[III)I" _root_.KtKt.cell _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#cell([[III)I" _root_.KtKt.cell _root_.Sem.Tv.Direction.backward

-- tv-method: "KtKt#cell([[III)I"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem KtKt.cell.tv : _root_.Sem.tv _root_.Ir.doc "KtKt#cell([[III)I" _root_.KtKt.cell [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#copyFirst([I[I)V" _root_.KtKt.copyFirst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#copyFirst([I[I)V" _root_.KtKt.copyFirst _root_.Sem.Tv.Direction.backward

-- tv-method: "KtKt#copyFirst([I[I)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem KtKt.copyFirst.tv : _root_.Sem.tv _root_.Ir.doc "KtKt#copyFirst([I[I)V" _root_.KtKt.copyFirst [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#countTrue([Z)I" _root_.KtKt.countTrue _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#countTrue([Z)I" _root_.KtKt.countTrue _root_.Sem.Tv.Direction.backward

-- tv-method: "KtKt#countTrue([Z)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpne,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem KtKt.countTrue.tv : _root_.Sem.tv _root_.Ir.doc "KtKt#countTrue([Z)I" _root_.KtKt.countTrue [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#fill([II)V" _root_.KtKt.fill _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#fill([II)V" _root_.KtKt.fill _root_.Sem.Tv.Direction.backward

-- tv-method: "KtKt#fill([II)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem KtKt.fill.tv : _root_.Sem.tv _root_.Ir.doc "KtKt#fill([II)V" _root_.KtKt.fill [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#first([I)I" _root_.KtKt.first _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#first([I)I" _root_.KtKt.first _root_.Sem.Tv.Direction.backward

-- tv-method: "KtKt#first([I)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem KtKt.first.tv : _root_.Sem.tv _root_.Ir.doc "KtKt#first([I)I" _root_.KtKt.first [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#firstOrNeg([I)I" _root_.KtKt.firstOrNeg _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#firstOrNeg([I)I" _root_.KtKt.firstOrNeg _root_.Sem.Tv.Direction.backward

-- tv-method: "KtKt#firstOrNeg([I)I"
-- tv-kinds: cond.nullcmp,expr.const,expr.load,flag.nullable,op.notnull,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem KtKt.firstOrNeg.tv : _root_.Sem.tv _root_.Ir.doc "KtKt#firstOrNeg([I)I" _root_.KtKt.firstOrNeg [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#lastByte([B)I" _root_.KtKt.lastByte _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#lastByte([B)I" _root_.KtKt.lastByte _root_.Sem.Tv.Direction.backward

-- tv-method: "KtKt#lastByte([B)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem KtKt.lastByte.tv : _root_.Sem.tv _root_.Ir.doc "KtKt#lastByte([B)I" _root_.KtKt.lastByte [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#lenOrZero([I)I" _root_.KtKt.lenOrZero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#lenOrZero([I)I" _root_.KtKt.lenOrZero _root_.Sem.Tv.Direction.backward

-- tv-method: "KtKt#lenOrZero([I)I"
-- tv-kinds: cond.nullcmp,expr.alen,expr.const,expr.load,flag.nullable,op.isnull,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem KtKt.lenOrZero.tv : _root_.Sem.tv _root_.Ir.doc "KtKt#lenOrZero([I)I" _root_.KtKt.lenOrZero [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#mk(I)[I" _root_.KtKt.mk _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#mk(I)[I" _root_.KtKt.mk _root_.Sem.Tv.Direction.backward

-- tv-method: "KtKt#mk(I)[I"
-- tv-kinds: cond.cmp,expr.const,expr.load,expr.newarray,op.icmpge,place.local,stmt.assign,stmt.check.newsize,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem KtKt.mk.tv : _root_.Sem.tv _root_.Ir.doc "KtKt#mk(I)[I" _root_.KtKt.mk [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#nothing([I)V" _root_.KtKt.nothing _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#nothing([I)V" _root_.KtKt.nothing _root_.Sem.Tv.Direction.backward

-- tv-method: "KtKt#nothing([I)V"
-- tv-kinds: cond.cmp,expr.alen,expr.const,expr.load,op.icmpne,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem KtKt.nothing.tv : _root_.Sem.tv _root_.Ir.doc "KtKt#nothing([I)V" _root_.KtKt.nothing [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#sumTo([II)I" _root_.KtKt.sumTo _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#sumTo([II)I" _root_.KtKt.sumTo _root_.Sem.Tv.Direction.backward

-- tv-method: "KtKt#sumTo([II)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem KtKt.sumTo.tv : _root_.Sem.tv _root_.Ir.doc "KtKt#sumTo([II)I" _root_.KtKt.sumTo [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#swap([III)V" _root_.KtKt.swap _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#swap([III)V" _root_.KtKt.swap _root_.Sem.Tv.Direction.backward

-- tv-method: "KtKt#swap([III)V"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem KtKt.swap.tv : _root_.Sem.tv _root_.Ir.doc "KtKt#swap([III)V" _root_.KtKt.swap [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#whenNull([I)I" _root_.KtKt.whenNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "KtKt#whenNull([I)I" _root_.KtKt.whenNull _root_.Sem.Tv.Direction.backward

-- tv-method: "KtKt#whenNull([I)I"
-- tv-kinds: cond.nullcmp,expr.alen,expr.const,expr.load,flag.nullable,op.notnull,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem KtKt.whenNull.tv : _root_.Sem.tv _root_.Ir.doc "KtKt#whenNull([I)I" _root_.KtKt.whenNull [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
