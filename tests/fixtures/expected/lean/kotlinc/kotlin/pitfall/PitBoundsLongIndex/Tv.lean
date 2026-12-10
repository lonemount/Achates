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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLongIndexKt#at([IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLongIndexKt#atComposed([III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLongIndexKt#atHighHalf([IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLongIndexKt#atMasked([IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLongIndexKt#byteAt([BJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLongIndexKt#guarded([IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLongIndexKt#longAt([JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLongIndexKt#store([IJI)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLongIndexKt#viaLength([I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndexKt#at([IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndexKt#atComposed([III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndexKt#atHighHalf([IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndexKt#atMasked([IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndexKt#byteAt([BJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndexKt#guarded([IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndexKt#longAt([JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndexKt#store([IJI)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndexKt#viaLength([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#at([IJ)I"

achates_tv_active_leaf "active:pitfall.PitBoundsLongIndexKt#at([IJ)I:0" ["pitfall.PitBoundsLongIndexKt#at([IJ)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#at([IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#at([IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#at([IJ)I:0") "pitfall.PitBoundsLongIndexKt#at([IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#at([IJ)I") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#at([IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#at([IJ)I:0") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#at([IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#at([IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#at([IJ)I" (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#at([IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#at([IJ)I" (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#at([IJ)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#at([IJ)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#at([IJ)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#at([IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#at([IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#at([IJ)I:0") "pitfall.PitBoundsLongIndexKt#at([IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#at([IJ)I:0") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#at([IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#at([IJ)I:0") "pitfall.PitBoundsLongIndexKt#at([IJ)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#at([IJ)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#atComposed([III)I"

achates_tv_active_leaf "active:pitfall.PitBoundsLongIndexKt#atComposed([III)I:0" ["pitfall.PitBoundsLongIndexKt#atComposed([III)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atComposed([III)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atComposed([III)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atComposed([III)I:0") "pitfall.PitBoundsLongIndexKt#atComposed([III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#atComposed([III)I") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atComposed([III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atComposed([III)I:0") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atComposed([III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atComposed([III)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#atComposed([III)I" (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atComposed([III)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#atComposed([III)I" (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atComposed([III)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#atComposed([III)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#atComposed([III)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#atComposed([III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atComposed([III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atComposed([III)I:0") "pitfall.PitBoundsLongIndexKt#atComposed([III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atComposed([III)I:0") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atComposed([III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atComposed([III)I:0") "pitfall.PitBoundsLongIndexKt#atComposed([III)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#atComposed([III)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#atHighHalf([IJ)I"

achates_tv_active_leaf "active:pitfall.PitBoundsLongIndexKt#atHighHalf([IJ)I:0" ["pitfall.PitBoundsLongIndexKt#atHighHalf([IJ)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atHighHalf([IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atHighHalf([IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atHighHalf([IJ)I:0") "pitfall.PitBoundsLongIndexKt#atHighHalf([IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#atHighHalf([IJ)I") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atHighHalf([IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atHighHalf([IJ)I:0") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atHighHalf([IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atHighHalf([IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#atHighHalf([IJ)I" (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atHighHalf([IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#atHighHalf([IJ)I" (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atHighHalf([IJ)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#atHighHalf([IJ)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#atHighHalf([IJ)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#atHighHalf([IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atHighHalf([IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atHighHalf([IJ)I:0") "pitfall.PitBoundsLongIndexKt#atHighHalf([IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atHighHalf([IJ)I:0") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atHighHalf([IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atHighHalf([IJ)I:0") "pitfall.PitBoundsLongIndexKt#atHighHalf([IJ)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#atHighHalf([IJ)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#atMasked([IJ)I"

achates_tv_active_leaf "active:pitfall.PitBoundsLongIndexKt#atMasked([IJ)I:0" ["pitfall.PitBoundsLongIndexKt#atMasked([IJ)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atMasked([IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atMasked([IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atMasked([IJ)I:0") "pitfall.PitBoundsLongIndexKt#atMasked([IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#atMasked([IJ)I") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atMasked([IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atMasked([IJ)I:0") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atMasked([IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atMasked([IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#atMasked([IJ)I" (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atMasked([IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#atMasked([IJ)I" (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atMasked([IJ)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#atMasked([IJ)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#atMasked([IJ)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#atMasked([IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atMasked([IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atMasked([IJ)I:0") "pitfall.PitBoundsLongIndexKt#atMasked([IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atMasked([IJ)I:0") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atMasked([IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#atMasked([IJ)I:0") "pitfall.PitBoundsLongIndexKt#atMasked([IJ)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#atMasked([IJ)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#byteAt([BJ)I"

achates_tv_active_leaf "active:pitfall.PitBoundsLongIndexKt#byteAt([BJ)I:0" ["pitfall.PitBoundsLongIndexKt#byteAt([BJ)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#byteAt([BJ)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#byteAt([BJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#byteAt([BJ)I:0") "pitfall.PitBoundsLongIndexKt#byteAt([BJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#byteAt([BJ)I") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#byteAt([BJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#byteAt([BJ)I:0") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#byteAt([BJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#byteAt([BJ)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#byteAt([BJ)I" (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#byteAt([BJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#byteAt([BJ)I" (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#byteAt([BJ)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#byteAt([BJ)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#byteAt([BJ)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#byteAt([BJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#byteAt([BJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#byteAt([BJ)I:0") "pitfall.PitBoundsLongIndexKt#byteAt([BJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#byteAt([BJ)I:0") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#byteAt([BJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#byteAt([BJ)I:0") "pitfall.PitBoundsLongIndexKt#byteAt([BJ)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#byteAt([BJ)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#guarded([IJ)I"

achates_tv_active_leaf "active:pitfall.PitBoundsLongIndexKt#guarded([IJ)I:0" ["pitfall.PitBoundsLongIndexKt#guarded([IJ)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#guarded([IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#guarded([IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#guarded([IJ)I:0") "pitfall.PitBoundsLongIndexKt#guarded([IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#guarded([IJ)I") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#guarded([IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#guarded([IJ)I:0") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#guarded([IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#guarded([IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#guarded([IJ)I" (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#guarded([IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#guarded([IJ)I" (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#guarded([IJ)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#guarded([IJ)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#guarded([IJ)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#guarded([IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#guarded([IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#guarded([IJ)I:0") "pitfall.PitBoundsLongIndexKt#guarded([IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#guarded([IJ)I:0") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#guarded([IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#guarded([IJ)I:0") "pitfall.PitBoundsLongIndexKt#guarded([IJ)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#guarded([IJ)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#longAt([JJ)J"

achates_tv_active_leaf "active:pitfall.PitBoundsLongIndexKt#longAt([JJ)J:0" ["pitfall.PitBoundsLongIndexKt#longAt([JJ)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#longAt([JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#longAt([JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#longAt([JJ)J:0") "pitfall.PitBoundsLongIndexKt#longAt([JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#longAt([JJ)J") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#longAt([JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#longAt([JJ)J:0") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#longAt([JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#longAt([JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#longAt([JJ)J" (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#longAt([JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#longAt([JJ)J" (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#longAt([JJ)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#longAt([JJ)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#longAt([JJ)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#longAt([JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#longAt([JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#longAt([JJ)J:0") "pitfall.PitBoundsLongIndexKt#longAt([JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#longAt([JJ)J:0") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#longAt([JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#longAt([JJ)J:0") "pitfall.PitBoundsLongIndexKt#longAt([JJ)J"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#longAt([JJ)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#store([IJI)V"

achates_tv_active_leaf "active:pitfall.PitBoundsLongIndexKt#store([IJI)V:0" ["pitfall.PitBoundsLongIndexKt#store([IJI)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#store([IJI)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#store([IJI)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#store([IJI)V:0") "pitfall.PitBoundsLongIndexKt#store([IJI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#store([IJI)V") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#store([IJI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#store([IJI)V:0") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#store([IJI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#store([IJI)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#store([IJI)V" (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#store([IJI)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#store([IJI)V" (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#store([IJI)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#store([IJI)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#store([IJI)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#store([IJI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#store([IJI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#store([IJI)V:0") "pitfall.PitBoundsLongIndexKt#store([IJI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#store([IJI)V:0") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#store([IJI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#store([IJI)V:0") "pitfall.PitBoundsLongIndexKt#store([IJI)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#store([IJI)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#viaLength([I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsLongIndexKt#viaLength([I)I:0" ["pitfall.PitBoundsLongIndexKt#viaLength([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#viaLength([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#viaLength([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#viaLength([I)I:0") "pitfall.PitBoundsLongIndexKt#viaLength([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#viaLength([I)I") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#viaLength([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#viaLength([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#viaLength([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#viaLength([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#viaLength([I)I" (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#viaLength([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#viaLength([I)I" (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#viaLength([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#viaLength([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#viaLength([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#viaLength([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#viaLength([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#viaLength([I)I:0") "pitfall.PitBoundsLongIndexKt#viaLength([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#viaLength([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#viaLength([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndexKt#viaLength([I)I:0") "pitfall.PitBoundsLongIndexKt#viaLength([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#viaLength([I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#at([IJ)I" _root_.pitfall.PitBoundsLongIndexKt.«at»

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#atComposed([III)I" _root_.pitfall.PitBoundsLongIndexKt.atComposed

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#atHighHalf([IJ)I" _root_.pitfall.PitBoundsLongIndexKt.atHighHalf

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#atMasked([IJ)I" _root_.pitfall.PitBoundsLongIndexKt.atMasked

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#byteAt([BJ)I" _root_.pitfall.PitBoundsLongIndexKt.byteAt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#guarded([IJ)I" _root_.pitfall.PitBoundsLongIndexKt.guarded

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#longAt([JJ)J" _root_.pitfall.PitBoundsLongIndexKt.longAt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#store([IJI)V" _root_.pitfall.PitBoundsLongIndexKt.store

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#viaLength([I)I" _root_.pitfall.PitBoundsLongIndexKt.viaLength

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndexKt#at([IJ)I" _root_.pitfall.PitBoundsLongIndexKt.«at» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndexKt#at([IJ)I" _root_.pitfall.PitBoundsLongIndexKt.«at» _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLongIndexKt#at([IJ)I"
-- tv-kinds: expr.conv,expr.load,op.l2i,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLongIndexKt.«at».tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#at([IJ)I" _root_.pitfall.PitBoundsLongIndexKt.«at» [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndexKt#atComposed([III)I" _root_.pitfall.PitBoundsLongIndexKt.atComposed _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndexKt#atComposed([III)I" _root_.pitfall.PitBoundsLongIndexKt.atComposed _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLongIndexKt#atComposed([III)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.l2i,op.land,op.lor,op.lshl,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLongIndexKt.atComposed.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#atComposed([III)I" _root_.pitfall.PitBoundsLongIndexKt.atComposed [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndexKt#atHighHalf([IJ)I" _root_.pitfall.PitBoundsLongIndexKt.atHighHalf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndexKt#atHighHalf([IJ)I" _root_.pitfall.PitBoundsLongIndexKt.atHighHalf _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLongIndexKt#atHighHalf([IJ)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.l2i,op.lushr,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLongIndexKt.atHighHalf.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#atHighHalf([IJ)I" _root_.pitfall.PitBoundsLongIndexKt.atHighHalf [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndexKt#atMasked([IJ)I" _root_.pitfall.PitBoundsLongIndexKt.atMasked _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndexKt#atMasked([IJ)I" _root_.pitfall.PitBoundsLongIndexKt.atMasked _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLongIndexKt#atMasked([IJ)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.l2i,op.land,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLongIndexKt.atMasked.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#atMasked([IJ)I" _root_.pitfall.PitBoundsLongIndexKt.atMasked [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndexKt#byteAt([BJ)I" _root_.pitfall.PitBoundsLongIndexKt.byteAt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndexKt#byteAt([BJ)I" _root_.pitfall.PitBoundsLongIndexKt.byteAt _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLongIndexKt#byteAt([BJ)I"
-- tv-kinds: expr.conv,expr.load,op.l2i,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.J,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLongIndexKt.byteAt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#byteAt([BJ)I" _root_.pitfall.PitBoundsLongIndexKt.byteAt [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndexKt#guarded([IJ)I" _root_.pitfall.PitBoundsLongIndexKt.guarded _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndexKt#guarded([IJ)I" _root_.pitfall.PitBoundsLongIndexKt.guarded _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLongIndexKt#guarded([IJ)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.icmpge,op.l2i,op.lcmp,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLongIndexKt.guarded.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#guarded([IJ)I" _root_.pitfall.PitBoundsLongIndexKt.guarded [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndexKt#longAt([JJ)J" _root_.pitfall.PitBoundsLongIndexKt.longAt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndexKt#longAt([JJ)J" _root_.pitfall.PitBoundsLongIndexKt.longAt _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLongIndexKt#longAt([JJ)J"
-- tv-kinds: expr.conv,expr.load,op.l2i,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.J,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLongIndexKt.longAt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#longAt([JJ)J" _root_.pitfall.PitBoundsLongIndexKt.longAt [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndexKt#store([IJI)V" _root_.pitfall.PitBoundsLongIndexKt.store _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndexKt#store([IJI)V" _root_.pitfall.PitBoundsLongIndexKt.store _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLongIndexKt#store([IJI)V"
-- tv-kinds: expr.conv,expr.load,op.l2i,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsLongIndexKt.store.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#store([IJI)V" _root_.pitfall.PitBoundsLongIndexKt.store [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndexKt#viaLength([I)I" _root_.pitfall.PitBoundsLongIndexKt.viaLength _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndexKt#viaLength([I)I" _root_.pitfall.PitBoundsLongIndexKt.viaLength _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLongIndexKt#viaLength([I)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.isub,op.l2i,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLongIndexKt.viaLength.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLongIndexKt#viaLength([I)I" _root_.pitfall.PitBoundsLongIndexKt.viaLength [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
