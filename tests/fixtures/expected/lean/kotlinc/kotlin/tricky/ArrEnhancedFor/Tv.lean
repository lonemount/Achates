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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 15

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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrEnhancedForKt#countEmptyRows([[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrEnhancedForKt#countTrue([Z)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrEnhancedForKt#dot([I[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrEnhancedForKt#firstNegative([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrEnhancedForKt#max([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrEnhancedForKt#noWrite([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrEnhancedForKt#sum([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrEnhancedForKt#sumBytes([B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrEnhancedForKt#sumChars([C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrEnhancedForKt#sumLong([J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrEnhancedForKt#sumNonNegative([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrEnhancedForKt#sumRows([[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrEnhancedForKt#sumShorts([S)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrEnhancedForKt#sumUnsignedBytes([B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrEnhancedForKt#sumUntil([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrEnhancedForKt#zeroFirst([[I)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#countEmptyRows([[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#countTrue([Z)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#dot([I[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#firstNegative([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#max([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#noWrite([I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#sum([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#sumBytes([B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#sumChars([C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#sumLong([J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#sumNonNegative([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#sumRows([[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#sumShorts([S)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#sumUnsignedBytes([B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#sumUntil([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#zeroFirst([[I)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrEnhancedForKt#countEmptyRows([[I)I"

achates_tv_active_leaf "active:tricky.ArrEnhancedForKt#countEmptyRows([[I)I:0" ["tricky.ArrEnhancedForKt#countEmptyRows([[I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrEnhancedForKt#countEmptyRows([[I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrEnhancedForKt#countEmptyRows([[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrEnhancedForKt#countEmptyRows([[I)I:0") "tricky.ArrEnhancedForKt#countEmptyRows([[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrEnhancedForKt#countEmptyRows([[I)I") (achates_tv_active% "active:tricky.ArrEnhancedForKt#countEmptyRows([[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#countEmptyRows([[I)I:0") (achates_tv_active% "active:tricky.ArrEnhancedForKt#countEmptyRows([[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#countEmptyRows([[I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrEnhancedForKt#countEmptyRows([[I)I" (achates_tv_active% "active:tricky.ArrEnhancedForKt#countEmptyRows([[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrEnhancedForKt#countEmptyRows([[I)I" (achates_tv_active% "active:tricky.ArrEnhancedForKt#countEmptyRows([[I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrEnhancedForKt#countEmptyRows([[I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrEnhancedForKt#countEmptyRows([[I)I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrEnhancedForKt#countEmptyRows([[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#countEmptyRows([[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#countEmptyRows([[I)I:0") "tricky.ArrEnhancedForKt#countEmptyRows([[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#countEmptyRows([[I)I:0") (achates_tv_active% "active:tricky.ArrEnhancedForKt#countEmptyRows([[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#countEmptyRows([[I)I:0") "tricky.ArrEnhancedForKt#countEmptyRows([[I)I"

achates_tv_words _root_.Ir.doc "tricky.ArrEnhancedForKt#countEmptyRows([[I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrEnhancedForKt#countTrue([Z)I"

achates_tv_active_leaf "active:tricky.ArrEnhancedForKt#countTrue([Z)I:0" ["tricky.ArrEnhancedForKt#countTrue([Z)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrEnhancedForKt#countTrue([Z)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrEnhancedForKt#countTrue([Z)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrEnhancedForKt#countTrue([Z)I:0") "tricky.ArrEnhancedForKt#countTrue([Z)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrEnhancedForKt#countTrue([Z)I") (achates_tv_active% "active:tricky.ArrEnhancedForKt#countTrue([Z)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#countTrue([Z)I:0") (achates_tv_active% "active:tricky.ArrEnhancedForKt#countTrue([Z)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#countTrue([Z)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrEnhancedForKt#countTrue([Z)I" (achates_tv_active% "active:tricky.ArrEnhancedForKt#countTrue([Z)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrEnhancedForKt#countTrue([Z)I" (achates_tv_active% "active:tricky.ArrEnhancedForKt#countTrue([Z)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrEnhancedForKt#countTrue([Z)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrEnhancedForKt#countTrue([Z)I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrEnhancedForKt#countTrue([Z)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#countTrue([Z)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#countTrue([Z)I:0") "tricky.ArrEnhancedForKt#countTrue([Z)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#countTrue([Z)I:0") (achates_tv_active% "active:tricky.ArrEnhancedForKt#countTrue([Z)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#countTrue([Z)I:0") "tricky.ArrEnhancedForKt#countTrue([Z)I"

achates_tv_words _root_.Ir.doc "tricky.ArrEnhancedForKt#countTrue([Z)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrEnhancedForKt#dot([I[I)I"

achates_tv_active_leaf "active:tricky.ArrEnhancedForKt#dot([I[I)I:0" ["tricky.ArrEnhancedForKt#dot([I[I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrEnhancedForKt#dot([I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrEnhancedForKt#dot([I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrEnhancedForKt#dot([I[I)I:0") "tricky.ArrEnhancedForKt#dot([I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrEnhancedForKt#dot([I[I)I") (achates_tv_active% "active:tricky.ArrEnhancedForKt#dot([I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#dot([I[I)I:0") (achates_tv_active% "active:tricky.ArrEnhancedForKt#dot([I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#dot([I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrEnhancedForKt#dot([I[I)I" (achates_tv_active% "active:tricky.ArrEnhancedForKt#dot([I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrEnhancedForKt#dot([I[I)I" (achates_tv_active% "active:tricky.ArrEnhancedForKt#dot([I[I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrEnhancedForKt#dot([I[I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrEnhancedForKt#dot([I[I)I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrEnhancedForKt#dot([I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#dot([I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#dot([I[I)I:0") "tricky.ArrEnhancedForKt#dot([I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#dot([I[I)I:0") (achates_tv_active% "active:tricky.ArrEnhancedForKt#dot([I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#dot([I[I)I:0") "tricky.ArrEnhancedForKt#dot([I[I)I"

achates_tv_words _root_.Ir.doc "tricky.ArrEnhancedForKt#dot([I[I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrEnhancedForKt#firstNegative([I)I"

achates_tv_active_leaf "active:tricky.ArrEnhancedForKt#firstNegative([I)I:0" ["tricky.ArrEnhancedForKt#firstNegative([I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrEnhancedForKt#firstNegative([I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrEnhancedForKt#firstNegative([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrEnhancedForKt#firstNegative([I)I:0") "tricky.ArrEnhancedForKt#firstNegative([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrEnhancedForKt#firstNegative([I)I") (achates_tv_active% "active:tricky.ArrEnhancedForKt#firstNegative([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#firstNegative([I)I:0") (achates_tv_active% "active:tricky.ArrEnhancedForKt#firstNegative([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#firstNegative([I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrEnhancedForKt#firstNegative([I)I" (achates_tv_active% "active:tricky.ArrEnhancedForKt#firstNegative([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrEnhancedForKt#firstNegative([I)I" (achates_tv_active% "active:tricky.ArrEnhancedForKt#firstNegative([I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrEnhancedForKt#firstNegative([I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrEnhancedForKt#firstNegative([I)I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrEnhancedForKt#firstNegative([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#firstNegative([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#firstNegative([I)I:0") "tricky.ArrEnhancedForKt#firstNegative([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#firstNegative([I)I:0") (achates_tv_active% "active:tricky.ArrEnhancedForKt#firstNegative([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#firstNegative([I)I:0") "tricky.ArrEnhancedForKt#firstNegative([I)I"

achates_tv_words _root_.Ir.doc "tricky.ArrEnhancedForKt#firstNegative([I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrEnhancedForKt#max([I)I"

achates_tv_active_leaf "active:tricky.ArrEnhancedForKt#max([I)I:0" ["tricky.ArrEnhancedForKt#max([I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrEnhancedForKt#max([I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrEnhancedForKt#max([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrEnhancedForKt#max([I)I:0") "tricky.ArrEnhancedForKt#max([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrEnhancedForKt#max([I)I") (achates_tv_active% "active:tricky.ArrEnhancedForKt#max([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#max([I)I:0") (achates_tv_active% "active:tricky.ArrEnhancedForKt#max([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#max([I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrEnhancedForKt#max([I)I" (achates_tv_active% "active:tricky.ArrEnhancedForKt#max([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrEnhancedForKt#max([I)I" (achates_tv_active% "active:tricky.ArrEnhancedForKt#max([I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrEnhancedForKt#max([I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrEnhancedForKt#max([I)I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrEnhancedForKt#max([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#max([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#max([I)I:0") "tricky.ArrEnhancedForKt#max([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#max([I)I:0") (achates_tv_active% "active:tricky.ArrEnhancedForKt#max([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#max([I)I:0") "tricky.ArrEnhancedForKt#max([I)I"

achates_tv_words _root_.Ir.doc "tricky.ArrEnhancedForKt#max([I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrEnhancedForKt#noWrite([I)V"

achates_tv_active_leaf "active:tricky.ArrEnhancedForKt#noWrite([I)V:0" ["tricky.ArrEnhancedForKt#noWrite([I)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrEnhancedForKt#noWrite([I)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrEnhancedForKt#noWrite([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrEnhancedForKt#noWrite([I)V:0") "tricky.ArrEnhancedForKt#noWrite([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrEnhancedForKt#noWrite([I)V") (achates_tv_active% "active:tricky.ArrEnhancedForKt#noWrite([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#noWrite([I)V:0") (achates_tv_active% "active:tricky.ArrEnhancedForKt#noWrite([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#noWrite([I)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrEnhancedForKt#noWrite([I)V" (achates_tv_active% "active:tricky.ArrEnhancedForKt#noWrite([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrEnhancedForKt#noWrite([I)V" (achates_tv_active% "active:tricky.ArrEnhancedForKt#noWrite([I)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrEnhancedForKt#noWrite([I)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrEnhancedForKt#noWrite([I)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrEnhancedForKt#noWrite([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#noWrite([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#noWrite([I)V:0") "tricky.ArrEnhancedForKt#noWrite([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#noWrite([I)V:0") (achates_tv_active% "active:tricky.ArrEnhancedForKt#noWrite([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#noWrite([I)V:0") "tricky.ArrEnhancedForKt#noWrite([I)V"

achates_tv_words _root_.Ir.doc "tricky.ArrEnhancedForKt#noWrite([I)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrEnhancedForKt#sum([I)I"

achates_tv_active_leaf "active:tricky.ArrEnhancedForKt#sum([I)I:0" ["tricky.ArrEnhancedForKt#sum([I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrEnhancedForKt#sum([I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrEnhancedForKt#sum([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrEnhancedForKt#sum([I)I:0") "tricky.ArrEnhancedForKt#sum([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrEnhancedForKt#sum([I)I") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sum([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sum([I)I:0") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sum([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sum([I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrEnhancedForKt#sum([I)I" (achates_tv_active% "active:tricky.ArrEnhancedForKt#sum([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrEnhancedForKt#sum([I)I" (achates_tv_active% "active:tricky.ArrEnhancedForKt#sum([I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrEnhancedForKt#sum([I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrEnhancedForKt#sum([I)I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrEnhancedForKt#sum([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sum([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sum([I)I:0") "tricky.ArrEnhancedForKt#sum([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sum([I)I:0") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sum([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sum([I)I:0") "tricky.ArrEnhancedForKt#sum([I)I"

achates_tv_words _root_.Ir.doc "tricky.ArrEnhancedForKt#sum([I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrEnhancedForKt#sumBytes([B)I"

achates_tv_active_leaf "active:tricky.ArrEnhancedForKt#sumBytes([B)I:0" ["tricky.ArrEnhancedForKt#sumBytes([B)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumBytes([B)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumBytes([B)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumBytes([B)I:0") "tricky.ArrEnhancedForKt#sumBytes([B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrEnhancedForKt#sumBytes([B)I") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumBytes([B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumBytes([B)I:0") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumBytes([B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumBytes([B)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrEnhancedForKt#sumBytes([B)I" (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumBytes([B)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrEnhancedForKt#sumBytes([B)I" (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumBytes([B)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrEnhancedForKt#sumBytes([B)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrEnhancedForKt#sumBytes([B)I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrEnhancedForKt#sumBytes([B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumBytes([B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumBytes([B)I:0") "tricky.ArrEnhancedForKt#sumBytes([B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumBytes([B)I:0") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumBytes([B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumBytes([B)I:0") "tricky.ArrEnhancedForKt#sumBytes([B)I"

achates_tv_words _root_.Ir.doc "tricky.ArrEnhancedForKt#sumBytes([B)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrEnhancedForKt#sumChars([C)I"

achates_tv_active_leaf "active:tricky.ArrEnhancedForKt#sumChars([C)I:0" ["tricky.ArrEnhancedForKt#sumChars([C)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumChars([C)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumChars([C)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumChars([C)I:0") "tricky.ArrEnhancedForKt#sumChars([C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrEnhancedForKt#sumChars([C)I") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumChars([C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumChars([C)I:0") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumChars([C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumChars([C)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrEnhancedForKt#sumChars([C)I" (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumChars([C)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrEnhancedForKt#sumChars([C)I" (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumChars([C)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrEnhancedForKt#sumChars([C)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrEnhancedForKt#sumChars([C)I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrEnhancedForKt#sumChars([C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumChars([C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumChars([C)I:0") "tricky.ArrEnhancedForKt#sumChars([C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumChars([C)I:0") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumChars([C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumChars([C)I:0") "tricky.ArrEnhancedForKt#sumChars([C)I"

achates_tv_words _root_.Ir.doc "tricky.ArrEnhancedForKt#sumChars([C)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrEnhancedForKt#sumLong([J)J"

achates_tv_active_leaf "active:tricky.ArrEnhancedForKt#sumLong([J)J:0" ["tricky.ArrEnhancedForKt#sumLong([J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumLong([J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumLong([J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumLong([J)J:0") "tricky.ArrEnhancedForKt#sumLong([J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrEnhancedForKt#sumLong([J)J") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumLong([J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumLong([J)J:0") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumLong([J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumLong([J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrEnhancedForKt#sumLong([J)J" (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumLong([J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrEnhancedForKt#sumLong([J)J" (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumLong([J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrEnhancedForKt#sumLong([J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrEnhancedForKt#sumLong([J)J"

achates_tv_route_record _root_.Ir.doc "tricky.ArrEnhancedForKt#sumLong([J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumLong([J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumLong([J)J:0") "tricky.ArrEnhancedForKt#sumLong([J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumLong([J)J:0") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumLong([J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumLong([J)J:0") "tricky.ArrEnhancedForKt#sumLong([J)J"

achates_tv_words _root_.Ir.doc "tricky.ArrEnhancedForKt#sumLong([J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrEnhancedForKt#sumNonNegative([I)I"

achates_tv_active_leaf "active:tricky.ArrEnhancedForKt#sumNonNegative([I)I:0" ["tricky.ArrEnhancedForKt#sumNonNegative([I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumNonNegative([I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumNonNegative([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumNonNegative([I)I:0") "tricky.ArrEnhancedForKt#sumNonNegative([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrEnhancedForKt#sumNonNegative([I)I") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumNonNegative([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumNonNegative([I)I:0") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumNonNegative([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumNonNegative([I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrEnhancedForKt#sumNonNegative([I)I" (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumNonNegative([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrEnhancedForKt#sumNonNegative([I)I" (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumNonNegative([I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrEnhancedForKt#sumNonNegative([I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrEnhancedForKt#sumNonNegative([I)I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrEnhancedForKt#sumNonNegative([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumNonNegative([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumNonNegative([I)I:0") "tricky.ArrEnhancedForKt#sumNonNegative([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumNonNegative([I)I:0") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumNonNegative([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumNonNegative([I)I:0") "tricky.ArrEnhancedForKt#sumNonNegative([I)I"

achates_tv_words _root_.Ir.doc "tricky.ArrEnhancedForKt#sumNonNegative([I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrEnhancedForKt#sumRows([[I)I"

achates_tv_active_leaf "active:tricky.ArrEnhancedForKt#sumRows([[I)I:0" ["tricky.ArrEnhancedForKt#sumRows([[I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumRows([[I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumRows([[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumRows([[I)I:0") "tricky.ArrEnhancedForKt#sumRows([[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrEnhancedForKt#sumRows([[I)I") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumRows([[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumRows([[I)I:0") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumRows([[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumRows([[I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrEnhancedForKt#sumRows([[I)I" (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumRows([[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrEnhancedForKt#sumRows([[I)I" (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumRows([[I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrEnhancedForKt#sumRows([[I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrEnhancedForKt#sumRows([[I)I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrEnhancedForKt#sumRows([[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumRows([[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumRows([[I)I:0") "tricky.ArrEnhancedForKt#sumRows([[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumRows([[I)I:0") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumRows([[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumRows([[I)I:0") "tricky.ArrEnhancedForKt#sumRows([[I)I"

achates_tv_words _root_.Ir.doc "tricky.ArrEnhancedForKt#sumRows([[I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrEnhancedForKt#sumShorts([S)I"

achates_tv_active_leaf "active:tricky.ArrEnhancedForKt#sumShorts([S)I:0" ["tricky.ArrEnhancedForKt#sumShorts([S)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumShorts([S)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumShorts([S)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumShorts([S)I:0") "tricky.ArrEnhancedForKt#sumShorts([S)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrEnhancedForKt#sumShorts([S)I") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumShorts([S)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumShorts([S)I:0") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumShorts([S)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumShorts([S)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrEnhancedForKt#sumShorts([S)I" (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumShorts([S)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrEnhancedForKt#sumShorts([S)I" (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumShorts([S)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrEnhancedForKt#sumShorts([S)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrEnhancedForKt#sumShorts([S)I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrEnhancedForKt#sumShorts([S)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumShorts([S)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumShorts([S)I:0") "tricky.ArrEnhancedForKt#sumShorts([S)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumShorts([S)I:0") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumShorts([S)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumShorts([S)I:0") "tricky.ArrEnhancedForKt#sumShorts([S)I"

achates_tv_words _root_.Ir.doc "tricky.ArrEnhancedForKt#sumShorts([S)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrEnhancedForKt#sumUnsignedBytes([B)I"

achates_tv_active_leaf "active:tricky.ArrEnhancedForKt#sumUnsignedBytes([B)I:0" ["tricky.ArrEnhancedForKt#sumUnsignedBytes([B)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumUnsignedBytes([B)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumUnsignedBytes([B)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumUnsignedBytes([B)I:0") "tricky.ArrEnhancedForKt#sumUnsignedBytes([B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrEnhancedForKt#sumUnsignedBytes([B)I") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumUnsignedBytes([B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumUnsignedBytes([B)I:0") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumUnsignedBytes([B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumUnsignedBytes([B)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrEnhancedForKt#sumUnsignedBytes([B)I" (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumUnsignedBytes([B)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrEnhancedForKt#sumUnsignedBytes([B)I" (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumUnsignedBytes([B)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrEnhancedForKt#sumUnsignedBytes([B)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrEnhancedForKt#sumUnsignedBytes([B)I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrEnhancedForKt#sumUnsignedBytes([B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumUnsignedBytes([B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumUnsignedBytes([B)I:0") "tricky.ArrEnhancedForKt#sumUnsignedBytes([B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumUnsignedBytes([B)I:0") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumUnsignedBytes([B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumUnsignedBytes([B)I:0") "tricky.ArrEnhancedForKt#sumUnsignedBytes([B)I"

achates_tv_words _root_.Ir.doc "tricky.ArrEnhancedForKt#sumUnsignedBytes([B)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrEnhancedForKt#sumUntil([II)I"

achates_tv_active_leaf "active:tricky.ArrEnhancedForKt#sumUntil([II)I:0" ["tricky.ArrEnhancedForKt#sumUntil([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumUntil([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumUntil([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumUntil([II)I:0") "tricky.ArrEnhancedForKt#sumUntil([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrEnhancedForKt#sumUntil([II)I") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumUntil([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumUntil([II)I:0") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumUntil([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumUntil([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrEnhancedForKt#sumUntil([II)I" (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumUntil([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrEnhancedForKt#sumUntil([II)I" (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumUntil([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrEnhancedForKt#sumUntil([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrEnhancedForKt#sumUntil([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrEnhancedForKt#sumUntil([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumUntil([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumUntil([II)I:0") "tricky.ArrEnhancedForKt#sumUntil([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumUntil([II)I:0") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumUntil([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#sumUntil([II)I:0") "tricky.ArrEnhancedForKt#sumUntil([II)I"

achates_tv_words _root_.Ir.doc "tricky.ArrEnhancedForKt#sumUntil([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrEnhancedForKt#zeroFirst([[I)V"

achates_tv_active_leaf "active:tricky.ArrEnhancedForKt#zeroFirst([[I)V:0" ["tricky.ArrEnhancedForKt#zeroFirst([[I)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrEnhancedForKt#zeroFirst([[I)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrEnhancedForKt#zeroFirst([[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrEnhancedForKt#zeroFirst([[I)V:0") "tricky.ArrEnhancedForKt#zeroFirst([[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrEnhancedForKt#zeroFirst([[I)V") (achates_tv_active% "active:tricky.ArrEnhancedForKt#zeroFirst([[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#zeroFirst([[I)V:0") (achates_tv_active% "active:tricky.ArrEnhancedForKt#zeroFirst([[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#zeroFirst([[I)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrEnhancedForKt#zeroFirst([[I)V" (achates_tv_active% "active:tricky.ArrEnhancedForKt#zeroFirst([[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrEnhancedForKt#zeroFirst([[I)V" (achates_tv_active% "active:tricky.ArrEnhancedForKt#zeroFirst([[I)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrEnhancedForKt#zeroFirst([[I)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrEnhancedForKt#zeroFirst([[I)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrEnhancedForKt#zeroFirst([[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#zeroFirst([[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#zeroFirst([[I)V:0") "tricky.ArrEnhancedForKt#zeroFirst([[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#zeroFirst([[I)V:0") (achates_tv_active% "active:tricky.ArrEnhancedForKt#zeroFirst([[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrEnhancedForKt#zeroFirst([[I)V:0") "tricky.ArrEnhancedForKt#zeroFirst([[I)V"

achates_tv_words _root_.Ir.doc "tricky.ArrEnhancedForKt#zeroFirst([[I)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countEmptyRows.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countEmptyRows.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countEmptyRows.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countEmptyRows.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countEmptyRows.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countEmptyRows.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countEmptyRows.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countEmptyRows.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countEmptyRows.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countEmptyRows.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countEmptyRows.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countEmptyRows.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countEmptyRows.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countEmptyRows.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countEmptyRows.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countEmptyRows.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countEmptyRows.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countEmptyRows.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countEmptyRows.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countEmptyRows.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countTrue.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countTrue.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countTrue.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countTrue.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countTrue.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countTrue.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countTrue.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countTrue.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countTrue.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countTrue.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countTrue.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countTrue.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countTrue.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countTrue.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countTrue.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countTrue.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countTrue.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countTrue.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countTrue.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.countTrue.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.max.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.max.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.max.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.max.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.max.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.max.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.max.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.max.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.max.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.max.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.max.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.max.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.max.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.max.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.max.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.max.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.max.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.max.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.max.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.max.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sumNonNegative.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sumNonNegative.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sumNonNegative.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sumNonNegative.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sumNonNegative.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sumNonNegative.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sumNonNegative.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sumNonNegative.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sumNonNegative.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sumNonNegative.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sumNonNegative.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sumNonNegative.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sumNonNegative.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sumNonNegative.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sumNonNegative.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sumNonNegative.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sumNonNegative.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sumNonNegative.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sumNonNegative.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sumNonNegative.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.dot.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrEnhancedForKt.dot.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.dot.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.dot.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrEnhancedForKt.dot.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.dot.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.firstNegative.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrEnhancedForKt.firstNegative.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.firstNegative.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.noWrite.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrEnhancedForKt.noWrite.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.noWrite.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrEnhancedForKt.sum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sum.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sumBytes.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrEnhancedForKt.sumBytes.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sumBytes.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sumChars.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrEnhancedForKt.sumChars.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sumChars.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sumLong.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrEnhancedForKt.sumLong.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sumLong.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sumRows.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrEnhancedForKt.sumRows.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sumRows.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sumRows.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrEnhancedForKt.sumRows.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sumRows.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sumShorts.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrEnhancedForKt.sumShorts.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sumShorts.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sumUnsignedBytes.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrEnhancedForKt.sumUnsignedBytes.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sumUnsignedBytes.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sumUntil.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrEnhancedForKt.sumUntil.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.sumUntil.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.zeroFirst.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrEnhancedForKt.zeroFirst.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrEnhancedForKt.zeroFirst.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrEnhancedForKt#countEmptyRows([[I)I" _root_.tricky.ArrEnhancedForKt.countEmptyRows

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrEnhancedForKt#countTrue([Z)I" _root_.tricky.ArrEnhancedForKt.countTrue

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrEnhancedForKt#dot([I[I)I" _root_.tricky.ArrEnhancedForKt.dot

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrEnhancedForKt#firstNegative([I)I" _root_.tricky.ArrEnhancedForKt.firstNegative

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrEnhancedForKt#max([I)I" _root_.tricky.ArrEnhancedForKt.max

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrEnhancedForKt#noWrite([I)V" _root_.tricky.ArrEnhancedForKt.noWrite

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrEnhancedForKt#sum([I)I" _root_.tricky.ArrEnhancedForKt.sum

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrEnhancedForKt#sumBytes([B)I" _root_.tricky.ArrEnhancedForKt.sumBytes

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrEnhancedForKt#sumChars([C)I" _root_.tricky.ArrEnhancedForKt.sumChars

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrEnhancedForKt#sumLong([J)J" _root_.tricky.ArrEnhancedForKt.sumLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrEnhancedForKt#sumNonNegative([I)I" _root_.tricky.ArrEnhancedForKt.sumNonNegative

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrEnhancedForKt#sumRows([[I)I" _root_.tricky.ArrEnhancedForKt.sumRows

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrEnhancedForKt#sumShorts([S)I" _root_.tricky.ArrEnhancedForKt.sumShorts

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrEnhancedForKt#sumUnsignedBytes([B)I" _root_.tricky.ArrEnhancedForKt.sumUnsignedBytes

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrEnhancedForKt#sumUntil([II)I" _root_.tricky.ArrEnhancedForKt.sumUntil

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrEnhancedForKt#zeroFirst([[I)V" _root_.tricky.ArrEnhancedForKt.zeroFirst

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#countEmptyRows([[I)I" _root_.tricky.ArrEnhancedForKt.countEmptyRows _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#countEmptyRows([[I)I" _root_.tricky.ArrEnhancedForKt.countEmptyRows _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrEnhancedForKt#countEmptyRows([[I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.ArrEnhancedForKt.countEmptyRows.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrEnhancedForKt#countEmptyRows([[I)I" _root_.tricky.ArrEnhancedForKt.countEmptyRows [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#countTrue([Z)I" _root_.tricky.ArrEnhancedForKt.countTrue _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#countTrue([Z)I" _root_.tricky.ArrEnhancedForKt.countTrue _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrEnhancedForKt#countTrue([Z)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpne,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem tricky.ArrEnhancedForKt.countTrue.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrEnhancedForKt#countTrue([Z)I" _root_.tricky.ArrEnhancedForKt.countTrue [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#dot([I[I)I" _root_.tricky.ArrEnhancedForKt.dot _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#dot([I[I)I" _root_.tricky.ArrEnhancedForKt.dot _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrEnhancedForKt#dot([I[I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.ArrEnhancedForKt.dot.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrEnhancedForKt#dot([I[I)I" _root_.tricky.ArrEnhancedForKt.dot [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#firstNegative([I)I" _root_.tricky.ArrEnhancedForKt.firstNegative _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#firstNegative([I)I" _root_.tricky.ArrEnhancedForKt.firstNegative _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrEnhancedForKt#firstNegative([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmplt,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.ArrEnhancedForKt.firstNegative.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrEnhancedForKt#firstNegative([I)I" _root_.tricky.ArrEnhancedForKt.firstNegative [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#max([I)I" _root_.tricky.ArrEnhancedForKt.max _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#max([I)I" _root_.tricky.ArrEnhancedForKt.max _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrEnhancedForKt#max([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.ArrEnhancedForKt.max.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrEnhancedForKt#max([I)I" _root_.tricky.ArrEnhancedForKt.max [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#noWrite([I)V" _root_.tricky.ArrEnhancedForKt.noWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#noWrite([I)V" _root_.tricky.ArrEnhancedForKt.noWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrEnhancedForKt#noWrite([I)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.V,type.arr
-- tv-covered: yes
theorem tricky.ArrEnhancedForKt.noWrite.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrEnhancedForKt#noWrite([I)V" _root_.tricky.ArrEnhancedForKt.noWrite [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#sum([I)I" _root_.tricky.ArrEnhancedForKt.sum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#sum([I)I" _root_.tricky.ArrEnhancedForKt.sum _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrEnhancedForKt#sum([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.ArrEnhancedForKt.sum.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrEnhancedForKt#sum([I)I" _root_.tricky.ArrEnhancedForKt.sum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#sumBytes([B)I" _root_.tricky.ArrEnhancedForKt.sumBytes _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#sumBytes([B)I" _root_.tricky.ArrEnhancedForKt.sumBytes _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrEnhancedForKt#sumBytes([B)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem tricky.ArrEnhancedForKt.sumBytes.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrEnhancedForKt#sumBytes([B)I" _root_.tricky.ArrEnhancedForKt.sumBytes [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#sumChars([C)I" _root_.tricky.ArrEnhancedForKt.sumChars _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#sumChars([C)I" _root_.tricky.ArrEnhancedForKt.sumChars _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrEnhancedForKt#sumChars([C)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.C,type.I,type.arr
-- tv-covered: yes
theorem tricky.ArrEnhancedForKt.sumChars.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrEnhancedForKt#sumChars([C)I" _root_.tricky.ArrEnhancedForKt.sumChars [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#sumLong([J)J" _root_.tricky.ArrEnhancedForKt.sumLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#sumLong([J)J" _root_.tricky.ArrEnhancedForKt.sumLong _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrEnhancedForKt#sumLong([J)J"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.ladd,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem tricky.ArrEnhancedForKt.sumLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrEnhancedForKt#sumLong([J)J" _root_.tricky.ArrEnhancedForKt.sumLong [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#sumNonNegative([I)I" _root_.tricky.ArrEnhancedForKt.sumNonNegative _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#sumNonNegative([I)I" _root_.tricky.ArrEnhancedForKt.sumNonNegative _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrEnhancedForKt#sumNonNegative([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.ArrEnhancedForKt.sumNonNegative.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrEnhancedForKt#sumNonNegative([I)I" _root_.tricky.ArrEnhancedForKt.sumNonNegative [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#sumRows([[I)I" _root_.tricky.ArrEnhancedForKt.sumRows _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#sumRows([[I)I" _root_.tricky.ArrEnhancedForKt.sumRows _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrEnhancedForKt#sumRows([[I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.ArrEnhancedForKt.sumRows.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrEnhancedForKt#sumRows([[I)I" _root_.tricky.ArrEnhancedForKt.sumRows [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#sumShorts([S)I" _root_.tricky.ArrEnhancedForKt.sumShorts _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#sumShorts([S)I" _root_.tricky.ArrEnhancedForKt.sumShorts _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrEnhancedForKt#sumShorts([S)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.S,type.arr
-- tv-covered: yes
theorem tricky.ArrEnhancedForKt.sumShorts.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrEnhancedForKt#sumShorts([S)I" _root_.tricky.ArrEnhancedForKt.sumShorts [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#sumUnsignedBytes([B)I" _root_.tricky.ArrEnhancedForKt.sumUnsignedBytes _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#sumUnsignedBytes([B)I" _root_.tricky.ArrEnhancedForKt.sumUnsignedBytes _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrEnhancedForKt#sumUnsignedBytes([B)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem tricky.ArrEnhancedForKt.sumUnsignedBytes.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrEnhancedForKt#sumUnsignedBytes([B)I" _root_.tricky.ArrEnhancedForKt.sumUnsignedBytes [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#sumUntil([II)I" _root_.tricky.ArrEnhancedForKt.sumUntil _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#sumUntil([II)I" _root_.tricky.ArrEnhancedForKt.sumUntil _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrEnhancedForKt#sumUntil([II)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.ArrEnhancedForKt.sumUntil.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrEnhancedForKt#sumUntil([II)I" _root_.tricky.ArrEnhancedForKt.sumUntil [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#zeroFirst([[I)V" _root_.tricky.ArrEnhancedForKt.zeroFirst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrEnhancedForKt#zeroFirst([[I)V" _root_.tricky.ArrEnhancedForKt.zeroFirst _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrEnhancedForKt#zeroFirst([[I)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrEnhancedForKt.zeroFirst.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrEnhancedForKt#zeroFirst([[I)V" _root_.tricky.ArrEnhancedForKt.zeroFirst [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
