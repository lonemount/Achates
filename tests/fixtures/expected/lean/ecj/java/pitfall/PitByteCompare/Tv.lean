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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCompare#atLeastHalf(B)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCompare#compare(BB)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCompare#compareUnsigned(BB)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCompare#eq128(B)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCompare#eq128Masked(B)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCompare#eq255(B)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCompare#eqCastFF(B)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCompare#eqMinus128(B)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCompare#less(BB)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCompare#lessUnsigned(BB)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCompare#positive(B)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCompare#sameBit([BII)Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCompare#atLeastHalf(B)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCompare#compare(BB)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCompare#compareUnsigned(BB)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCompare#eq128(B)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCompare#eq128Masked(B)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCompare#eq255(B)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCompare#eqCastFF(B)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCompare#eqMinus128(B)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCompare#less(BB)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCompare#lessUnsigned(BB)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCompare#positive(B)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCompare#sameBit([BII)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCompare#atLeastHalf(B)Z"

achates_tv_active_leaf "active:pitfall.PitByteCompare#atLeastHalf(B)Z:0" ["pitfall.PitByteCompare#atLeastHalf(B)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCompare#atLeastHalf(B)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCompare#atLeastHalf(B)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCompare#atLeastHalf(B)Z:0") "pitfall.PitByteCompare#atLeastHalf(B)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCompare#atLeastHalf(B)Z") (achates_tv_active% "active:pitfall.PitByteCompare#atLeastHalf(B)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#atLeastHalf(B)Z:0") (achates_tv_active% "active:pitfall.PitByteCompare#atLeastHalf(B)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#atLeastHalf(B)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCompare#atLeastHalf(B)Z" (achates_tv_active% "active:pitfall.PitByteCompare#atLeastHalf(B)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCompare#atLeastHalf(B)Z" (achates_tv_active% "active:pitfall.PitByteCompare#atLeastHalf(B)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCompare#atLeastHalf(B)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCompare#atLeastHalf(B)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCompare#atLeastHalf(B)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#atLeastHalf(B)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#atLeastHalf(B)Z:0") "pitfall.PitByteCompare#atLeastHalf(B)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#atLeastHalf(B)Z:0") (achates_tv_active% "active:pitfall.PitByteCompare#atLeastHalf(B)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#atLeastHalf(B)Z:0") "pitfall.PitByteCompare#atLeastHalf(B)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCompare#atLeastHalf(B)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCompare#compare(BB)I"

achates_tv_active_leaf "active:pitfall.PitByteCompare#compare(BB)I:0" ["pitfall.PitByteCompare#compare(BB)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCompare#compare(BB)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCompare#compare(BB)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCompare#compare(BB)I:0") "pitfall.PitByteCompare#compare(BB)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCompare#compare(BB)I") (achates_tv_active% "active:pitfall.PitByteCompare#compare(BB)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#compare(BB)I:0") (achates_tv_active% "active:pitfall.PitByteCompare#compare(BB)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#compare(BB)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCompare#compare(BB)I" (achates_tv_active% "active:pitfall.PitByteCompare#compare(BB)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCompare#compare(BB)I" (achates_tv_active% "active:pitfall.PitByteCompare#compare(BB)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCompare#compare(BB)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCompare#compare(BB)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCompare#compare(BB)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#compare(BB)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#compare(BB)I:0") "pitfall.PitByteCompare#compare(BB)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#compare(BB)I:0") (achates_tv_active% "active:pitfall.PitByteCompare#compare(BB)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#compare(BB)I:0") "pitfall.PitByteCompare#compare(BB)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCompare#compare(BB)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCompare#compareUnsigned(BB)I"

achates_tv_active_leaf "active:pitfall.PitByteCompare#compareUnsigned(BB)I:0" ["pitfall.PitByteCompare#compareUnsigned(BB)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCompare#compareUnsigned(BB)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCompare#compareUnsigned(BB)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCompare#compareUnsigned(BB)I:0") "pitfall.PitByteCompare#compareUnsigned(BB)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCompare#compareUnsigned(BB)I") (achates_tv_active% "active:pitfall.PitByteCompare#compareUnsigned(BB)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#compareUnsigned(BB)I:0") (achates_tv_active% "active:pitfall.PitByteCompare#compareUnsigned(BB)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#compareUnsigned(BB)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCompare#compareUnsigned(BB)I" (achates_tv_active% "active:pitfall.PitByteCompare#compareUnsigned(BB)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCompare#compareUnsigned(BB)I" (achates_tv_active% "active:pitfall.PitByteCompare#compareUnsigned(BB)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCompare#compareUnsigned(BB)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCompare#compareUnsigned(BB)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCompare#compareUnsigned(BB)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#compareUnsigned(BB)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#compareUnsigned(BB)I:0") "pitfall.PitByteCompare#compareUnsigned(BB)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#compareUnsigned(BB)I:0") (achates_tv_active% "active:pitfall.PitByteCompare#compareUnsigned(BB)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#compareUnsigned(BB)I:0") "pitfall.PitByteCompare#compareUnsigned(BB)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCompare#compareUnsigned(BB)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCompare#eq128(B)Z"

achates_tv_active_leaf "active:pitfall.PitByteCompare#eq128(B)Z:0" ["pitfall.PitByteCompare#eq128(B)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCompare#eq128(B)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCompare#eq128(B)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCompare#eq128(B)Z:0") "pitfall.PitByteCompare#eq128(B)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCompare#eq128(B)Z") (achates_tv_active% "active:pitfall.PitByteCompare#eq128(B)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#eq128(B)Z:0") (achates_tv_active% "active:pitfall.PitByteCompare#eq128(B)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#eq128(B)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCompare#eq128(B)Z" (achates_tv_active% "active:pitfall.PitByteCompare#eq128(B)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCompare#eq128(B)Z" (achates_tv_active% "active:pitfall.PitByteCompare#eq128(B)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCompare#eq128(B)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCompare#eq128(B)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCompare#eq128(B)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#eq128(B)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#eq128(B)Z:0") "pitfall.PitByteCompare#eq128(B)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#eq128(B)Z:0") (achates_tv_active% "active:pitfall.PitByteCompare#eq128(B)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#eq128(B)Z:0") "pitfall.PitByteCompare#eq128(B)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCompare#eq128(B)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCompare#eq128Masked(B)Z"

achates_tv_active_leaf "active:pitfall.PitByteCompare#eq128Masked(B)Z:0" ["pitfall.PitByteCompare#eq128Masked(B)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCompare#eq128Masked(B)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCompare#eq128Masked(B)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCompare#eq128Masked(B)Z:0") "pitfall.PitByteCompare#eq128Masked(B)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCompare#eq128Masked(B)Z") (achates_tv_active% "active:pitfall.PitByteCompare#eq128Masked(B)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#eq128Masked(B)Z:0") (achates_tv_active% "active:pitfall.PitByteCompare#eq128Masked(B)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#eq128Masked(B)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCompare#eq128Masked(B)Z" (achates_tv_active% "active:pitfall.PitByteCompare#eq128Masked(B)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCompare#eq128Masked(B)Z" (achates_tv_active% "active:pitfall.PitByteCompare#eq128Masked(B)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCompare#eq128Masked(B)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCompare#eq128Masked(B)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCompare#eq128Masked(B)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#eq128Masked(B)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#eq128Masked(B)Z:0") "pitfall.PitByteCompare#eq128Masked(B)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#eq128Masked(B)Z:0") (achates_tv_active% "active:pitfall.PitByteCompare#eq128Masked(B)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#eq128Masked(B)Z:0") "pitfall.PitByteCompare#eq128Masked(B)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCompare#eq128Masked(B)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCompare#eq255(B)Z"

achates_tv_active_leaf "active:pitfall.PitByteCompare#eq255(B)Z:0" ["pitfall.PitByteCompare#eq255(B)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCompare#eq255(B)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCompare#eq255(B)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCompare#eq255(B)Z:0") "pitfall.PitByteCompare#eq255(B)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCompare#eq255(B)Z") (achates_tv_active% "active:pitfall.PitByteCompare#eq255(B)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#eq255(B)Z:0") (achates_tv_active% "active:pitfall.PitByteCompare#eq255(B)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#eq255(B)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCompare#eq255(B)Z" (achates_tv_active% "active:pitfall.PitByteCompare#eq255(B)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCompare#eq255(B)Z" (achates_tv_active% "active:pitfall.PitByteCompare#eq255(B)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCompare#eq255(B)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCompare#eq255(B)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCompare#eq255(B)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#eq255(B)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#eq255(B)Z:0") "pitfall.PitByteCompare#eq255(B)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#eq255(B)Z:0") (achates_tv_active% "active:pitfall.PitByteCompare#eq255(B)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#eq255(B)Z:0") "pitfall.PitByteCompare#eq255(B)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCompare#eq255(B)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCompare#eqCastFF(B)Z"

achates_tv_active_leaf "active:pitfall.PitByteCompare#eqCastFF(B)Z:0" ["pitfall.PitByteCompare#eqCastFF(B)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCompare#eqCastFF(B)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCompare#eqCastFF(B)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCompare#eqCastFF(B)Z:0") "pitfall.PitByteCompare#eqCastFF(B)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCompare#eqCastFF(B)Z") (achates_tv_active% "active:pitfall.PitByteCompare#eqCastFF(B)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#eqCastFF(B)Z:0") (achates_tv_active% "active:pitfall.PitByteCompare#eqCastFF(B)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#eqCastFF(B)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCompare#eqCastFF(B)Z" (achates_tv_active% "active:pitfall.PitByteCompare#eqCastFF(B)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCompare#eqCastFF(B)Z" (achates_tv_active% "active:pitfall.PitByteCompare#eqCastFF(B)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCompare#eqCastFF(B)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCompare#eqCastFF(B)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCompare#eqCastFF(B)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#eqCastFF(B)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#eqCastFF(B)Z:0") "pitfall.PitByteCompare#eqCastFF(B)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#eqCastFF(B)Z:0") (achates_tv_active% "active:pitfall.PitByteCompare#eqCastFF(B)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#eqCastFF(B)Z:0") "pitfall.PitByteCompare#eqCastFF(B)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCompare#eqCastFF(B)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCompare#eqMinus128(B)Z"

achates_tv_active_leaf "active:pitfall.PitByteCompare#eqMinus128(B)Z:0" ["pitfall.PitByteCompare#eqMinus128(B)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCompare#eqMinus128(B)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCompare#eqMinus128(B)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCompare#eqMinus128(B)Z:0") "pitfall.PitByteCompare#eqMinus128(B)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCompare#eqMinus128(B)Z") (achates_tv_active% "active:pitfall.PitByteCompare#eqMinus128(B)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#eqMinus128(B)Z:0") (achates_tv_active% "active:pitfall.PitByteCompare#eqMinus128(B)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#eqMinus128(B)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCompare#eqMinus128(B)Z" (achates_tv_active% "active:pitfall.PitByteCompare#eqMinus128(B)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCompare#eqMinus128(B)Z" (achates_tv_active% "active:pitfall.PitByteCompare#eqMinus128(B)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCompare#eqMinus128(B)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCompare#eqMinus128(B)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCompare#eqMinus128(B)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#eqMinus128(B)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#eqMinus128(B)Z:0") "pitfall.PitByteCompare#eqMinus128(B)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#eqMinus128(B)Z:0") (achates_tv_active% "active:pitfall.PitByteCompare#eqMinus128(B)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#eqMinus128(B)Z:0") "pitfall.PitByteCompare#eqMinus128(B)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCompare#eqMinus128(B)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCompare#less(BB)Z"

achates_tv_active_leaf "active:pitfall.PitByteCompare#less(BB)Z:0" ["pitfall.PitByteCompare#less(BB)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCompare#less(BB)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCompare#less(BB)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCompare#less(BB)Z:0") "pitfall.PitByteCompare#less(BB)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCompare#less(BB)Z") (achates_tv_active% "active:pitfall.PitByteCompare#less(BB)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#less(BB)Z:0") (achates_tv_active% "active:pitfall.PitByteCompare#less(BB)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#less(BB)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCompare#less(BB)Z" (achates_tv_active% "active:pitfall.PitByteCompare#less(BB)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCompare#less(BB)Z" (achates_tv_active% "active:pitfall.PitByteCompare#less(BB)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCompare#less(BB)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCompare#less(BB)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCompare#less(BB)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#less(BB)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#less(BB)Z:0") "pitfall.PitByteCompare#less(BB)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#less(BB)Z:0") (achates_tv_active% "active:pitfall.PitByteCompare#less(BB)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#less(BB)Z:0") "pitfall.PitByteCompare#less(BB)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCompare#less(BB)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCompare#lessUnsigned(BB)Z"

achates_tv_active_leaf "active:pitfall.PitByteCompare#lessUnsigned(BB)Z:0" ["pitfall.PitByteCompare#lessUnsigned(BB)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCompare#lessUnsigned(BB)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCompare#lessUnsigned(BB)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCompare#lessUnsigned(BB)Z:0") "pitfall.PitByteCompare#lessUnsigned(BB)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCompare#lessUnsigned(BB)Z") (achates_tv_active% "active:pitfall.PitByteCompare#lessUnsigned(BB)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#lessUnsigned(BB)Z:0") (achates_tv_active% "active:pitfall.PitByteCompare#lessUnsigned(BB)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#lessUnsigned(BB)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCompare#lessUnsigned(BB)Z" (achates_tv_active% "active:pitfall.PitByteCompare#lessUnsigned(BB)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCompare#lessUnsigned(BB)Z" (achates_tv_active% "active:pitfall.PitByteCompare#lessUnsigned(BB)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCompare#lessUnsigned(BB)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCompare#lessUnsigned(BB)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCompare#lessUnsigned(BB)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#lessUnsigned(BB)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#lessUnsigned(BB)Z:0") "pitfall.PitByteCompare#lessUnsigned(BB)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#lessUnsigned(BB)Z:0") (achates_tv_active% "active:pitfall.PitByteCompare#lessUnsigned(BB)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#lessUnsigned(BB)Z:0") "pitfall.PitByteCompare#lessUnsigned(BB)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCompare#lessUnsigned(BB)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCompare#positive(B)Z"

achates_tv_active_leaf "active:pitfall.PitByteCompare#positive(B)Z:0" ["pitfall.PitByteCompare#positive(B)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCompare#positive(B)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCompare#positive(B)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCompare#positive(B)Z:0") "pitfall.PitByteCompare#positive(B)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCompare#positive(B)Z") (achates_tv_active% "active:pitfall.PitByteCompare#positive(B)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#positive(B)Z:0") (achates_tv_active% "active:pitfall.PitByteCompare#positive(B)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#positive(B)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCompare#positive(B)Z" (achates_tv_active% "active:pitfall.PitByteCompare#positive(B)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCompare#positive(B)Z" (achates_tv_active% "active:pitfall.PitByteCompare#positive(B)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCompare#positive(B)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCompare#positive(B)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCompare#positive(B)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#positive(B)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#positive(B)Z:0") "pitfall.PitByteCompare#positive(B)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#positive(B)Z:0") (achates_tv_active% "active:pitfall.PitByteCompare#positive(B)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#positive(B)Z:0") "pitfall.PitByteCompare#positive(B)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCompare#positive(B)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCompare#sameBit([BII)Z"

achates_tv_active_leaf "active:pitfall.PitByteCompare#sameBit([BII)Z:0" ["pitfall.PitByteCompare#sameBit([BII)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCompare#sameBit([BII)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCompare#sameBit([BII)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCompare#sameBit([BII)Z:0") "pitfall.PitByteCompare#sameBit([BII)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCompare#sameBit([BII)Z") (achates_tv_active% "active:pitfall.PitByteCompare#sameBit([BII)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#sameBit([BII)Z:0") (achates_tv_active% "active:pitfall.PitByteCompare#sameBit([BII)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#sameBit([BII)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCompare#sameBit([BII)Z" (achates_tv_active% "active:pitfall.PitByteCompare#sameBit([BII)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCompare#sameBit([BII)Z" (achates_tv_active% "active:pitfall.PitByteCompare#sameBit([BII)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCompare#sameBit([BII)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCompare#sameBit([BII)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCompare#sameBit([BII)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#sameBit([BII)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#sameBit([BII)Z:0") "pitfall.PitByteCompare#sameBit([BII)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#sameBit([BII)Z:0") (achates_tv_active% "active:pitfall.PitByteCompare#sameBit([BII)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompare#sameBit([BII)Z:0") "pitfall.PitByteCompare#sameBit([BII)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCompare#sameBit([BII)Z"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCompare#atLeastHalf(B)Z" _root_.pitfall.PitByteCompare.atLeastHalf

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCompare#compare(BB)I" _root_.pitfall.PitByteCompare.compare

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCompare#compareUnsigned(BB)I" _root_.pitfall.PitByteCompare.compareUnsigned

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCompare#eq128(B)Z" _root_.pitfall.PitByteCompare.eq128

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCompare#eq128Masked(B)Z" _root_.pitfall.PitByteCompare.eq128Masked

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCompare#eq255(B)Z" _root_.pitfall.PitByteCompare.eq255

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCompare#eqCastFF(B)Z" _root_.pitfall.PitByteCompare.eqCastFF

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCompare#eqMinus128(B)Z" _root_.pitfall.PitByteCompare.eqMinus128

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCompare#less(BB)Z" _root_.pitfall.PitByteCompare.less

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCompare#lessUnsigned(BB)Z" _root_.pitfall.PitByteCompare.lessUnsigned

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCompare#positive(B)Z" _root_.pitfall.PitByteCompare.positive

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCompare#sameBit([BII)Z" _root_.pitfall.PitByteCompare.sameBit

-- tv-method: "pitfall.PitByteCompare#atLeastHalf(B)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iand,op.icmplt,op.ofByte,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.B,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitByteCompare.atLeastHalf.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCompare#atLeastHalf(B)Z" _root_.pitfall.PitByteCompare.atLeastHalf [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCompare#compare(BB)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.icmpne,op.ofByte,place.local,stmt.assign,stmt.if,stmt.return,type.B,type.I
-- tv-covered: yes
theorem pitfall.PitByteCompare.compare.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCompare#compare(BB)I" _root_.pitfall.PitByteCompare.compare [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCompare#compareUnsigned(BB)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iand,op.icmpge,op.icmpne,op.ofByte,place.local,stmt.assign,stmt.if,stmt.return,type.B,type.I
-- tv-covered: yes
theorem pitfall.PitByteCompare.compareUnsigned.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCompare#compareUnsigned(BB)I" _root_.pitfall.PitByteCompare.compareUnsigned [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCompare#eq128(B)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpne,op.ofByte,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.B,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitByteCompare.eq128.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCompare#eq128(B)Z" _root_.pitfall.PitByteCompare.eq128 [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCompare#eq128Masked(B)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iand,op.icmpne,op.ofByte,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.B,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitByteCompare.eq128Masked.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCompare#eq128Masked(B)Z" _root_.pitfall.PitByteCompare.eq128Masked [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCompare#eq255(B)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpne,op.ofByte,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.B,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitByteCompare.eq255.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCompare#eq255(B)Z" _root_.pitfall.PitByteCompare.eq255 [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCompare#eqCastFF(B)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpne,op.ofByte,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.B,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitByteCompare.eqCastFF.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCompare#eqCastFF(B)Z" _root_.pitfall.PitByteCompare.eqCastFF [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCompare#eqMinus128(B)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpne,op.ofByte,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.B,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitByteCompare.eqMinus128.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCompare#eqMinus128(B)Z" _root_.pitfall.PitByteCompare.eqMinus128 [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCompare#less(BB)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.ofByte,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.B,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitByteCompare.less.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCompare#less(BB)Z" _root_.pitfall.PitByteCompare.less [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCompare#lessUnsigned(BB)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iand,op.icmpge,op.ofByte,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.B,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitByteCompare.lessUnsigned.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCompare#lessUnsigned(BB)Z" _root_.pitfall.PitByteCompare.lessUnsigned [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCompare#positive(B)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmple,op.ofByte,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.B,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitByteCompare.positive.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCompare#positive(B)Z" _root_.pitfall.PitByteCompare.positive [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCompare#sameBit([BII)Z" _root_.pitfall.PitByteCompare.sameBit _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCompare#sameBit([BII)Z" _root_.pitfall.PitByteCompare.sameBit _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteCompare#sameBit([BII)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpne,op.toBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.B,type.I,type.Z,type.arr
-- tv-covered: yes
theorem pitfall.PitByteCompare.sameBit.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCompare#sameBit([BII)Z" _root_.pitfall.PitByteCompare.sameBit [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
