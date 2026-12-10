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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLongIndex#at([IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLongIndex#atComposed([III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLongIndex#atHighHalf([IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLongIndex#atMasked([IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLongIndex#byteAt([BJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLongIndex#guarded([IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLongIndex#longAt([JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLongIndex#store([IJI)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLongIndex#viaLength([I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndex#at([IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndex#atComposed([III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndex#atHighHalf([IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndex#atMasked([IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndex#byteAt([BJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndex#guarded([IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndex#longAt([JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndex#store([IJI)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndex#viaLength([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLongIndex#at([IJ)I"

achates_tv_active_leaf "active:pitfall.PitBoundsLongIndex#at([IJ)I:0" ["pitfall.PitBoundsLongIndex#at([IJ)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLongIndex#at([IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLongIndex#at([IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLongIndex#at([IJ)I:0") "pitfall.PitBoundsLongIndex#at([IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLongIndex#at([IJ)I") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#at([IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#at([IJ)I:0") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#at([IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#at([IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLongIndex#at([IJ)I" (achates_tv_active% "active:pitfall.PitBoundsLongIndex#at([IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLongIndex#at([IJ)I" (achates_tv_active% "active:pitfall.PitBoundsLongIndex#at([IJ)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLongIndex#at([IJ)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLongIndex#at([IJ)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLongIndex#at([IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#at([IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#at([IJ)I:0") "pitfall.PitBoundsLongIndex#at([IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#at([IJ)I:0") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#at([IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#at([IJ)I:0") "pitfall.PitBoundsLongIndex#at([IJ)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLongIndex#at([IJ)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLongIndex#atComposed([III)I"

achates_tv_active_leaf "active:pitfall.PitBoundsLongIndex#atComposed([III)I:0" ["pitfall.PitBoundsLongIndex#atComposed([III)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atComposed([III)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atComposed([III)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atComposed([III)I:0") "pitfall.PitBoundsLongIndex#atComposed([III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLongIndex#atComposed([III)I") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atComposed([III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atComposed([III)I:0") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atComposed([III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atComposed([III)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLongIndex#atComposed([III)I" (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atComposed([III)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLongIndex#atComposed([III)I" (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atComposed([III)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLongIndex#atComposed([III)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLongIndex#atComposed([III)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLongIndex#atComposed([III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atComposed([III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atComposed([III)I:0") "pitfall.PitBoundsLongIndex#atComposed([III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atComposed([III)I:0") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atComposed([III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atComposed([III)I:0") "pitfall.PitBoundsLongIndex#atComposed([III)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLongIndex#atComposed([III)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLongIndex#atHighHalf([IJ)I"

achates_tv_active_leaf "active:pitfall.PitBoundsLongIndex#atHighHalf([IJ)I:0" ["pitfall.PitBoundsLongIndex#atHighHalf([IJ)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atHighHalf([IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atHighHalf([IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atHighHalf([IJ)I:0") "pitfall.PitBoundsLongIndex#atHighHalf([IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLongIndex#atHighHalf([IJ)I") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atHighHalf([IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atHighHalf([IJ)I:0") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atHighHalf([IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atHighHalf([IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLongIndex#atHighHalf([IJ)I" (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atHighHalf([IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLongIndex#atHighHalf([IJ)I" (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atHighHalf([IJ)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLongIndex#atHighHalf([IJ)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLongIndex#atHighHalf([IJ)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLongIndex#atHighHalf([IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atHighHalf([IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atHighHalf([IJ)I:0") "pitfall.PitBoundsLongIndex#atHighHalf([IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atHighHalf([IJ)I:0") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atHighHalf([IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atHighHalf([IJ)I:0") "pitfall.PitBoundsLongIndex#atHighHalf([IJ)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLongIndex#atHighHalf([IJ)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLongIndex#atMasked([IJ)I"

achates_tv_active_leaf "active:pitfall.PitBoundsLongIndex#atMasked([IJ)I:0" ["pitfall.PitBoundsLongIndex#atMasked([IJ)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atMasked([IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atMasked([IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atMasked([IJ)I:0") "pitfall.PitBoundsLongIndex#atMasked([IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLongIndex#atMasked([IJ)I") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atMasked([IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atMasked([IJ)I:0") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atMasked([IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atMasked([IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLongIndex#atMasked([IJ)I" (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atMasked([IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLongIndex#atMasked([IJ)I" (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atMasked([IJ)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLongIndex#atMasked([IJ)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLongIndex#atMasked([IJ)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLongIndex#atMasked([IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atMasked([IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atMasked([IJ)I:0") "pitfall.PitBoundsLongIndex#atMasked([IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atMasked([IJ)I:0") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atMasked([IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#atMasked([IJ)I:0") "pitfall.PitBoundsLongIndex#atMasked([IJ)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLongIndex#atMasked([IJ)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLongIndex#byteAt([BJ)I"

achates_tv_active_leaf "active:pitfall.PitBoundsLongIndex#byteAt([BJ)I:0" ["pitfall.PitBoundsLongIndex#byteAt([BJ)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLongIndex#byteAt([BJ)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLongIndex#byteAt([BJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLongIndex#byteAt([BJ)I:0") "pitfall.PitBoundsLongIndex#byteAt([BJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLongIndex#byteAt([BJ)I") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#byteAt([BJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#byteAt([BJ)I:0") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#byteAt([BJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#byteAt([BJ)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLongIndex#byteAt([BJ)I" (achates_tv_active% "active:pitfall.PitBoundsLongIndex#byteAt([BJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLongIndex#byteAt([BJ)I" (achates_tv_active% "active:pitfall.PitBoundsLongIndex#byteAt([BJ)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLongIndex#byteAt([BJ)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLongIndex#byteAt([BJ)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLongIndex#byteAt([BJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#byteAt([BJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#byteAt([BJ)I:0") "pitfall.PitBoundsLongIndex#byteAt([BJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#byteAt([BJ)I:0") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#byteAt([BJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#byteAt([BJ)I:0") "pitfall.PitBoundsLongIndex#byteAt([BJ)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLongIndex#byteAt([BJ)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLongIndex#guarded([IJ)I"

achates_tv_active_leaf "active:pitfall.PitBoundsLongIndex#guarded([IJ)I:0" ["pitfall.PitBoundsLongIndex#guarded([IJ)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLongIndex#guarded([IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLongIndex#guarded([IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLongIndex#guarded([IJ)I:0") "pitfall.PitBoundsLongIndex#guarded([IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLongIndex#guarded([IJ)I") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#guarded([IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#guarded([IJ)I:0") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#guarded([IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#guarded([IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLongIndex#guarded([IJ)I" (achates_tv_active% "active:pitfall.PitBoundsLongIndex#guarded([IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLongIndex#guarded([IJ)I" (achates_tv_active% "active:pitfall.PitBoundsLongIndex#guarded([IJ)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLongIndex#guarded([IJ)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLongIndex#guarded([IJ)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLongIndex#guarded([IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#guarded([IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#guarded([IJ)I:0") "pitfall.PitBoundsLongIndex#guarded([IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#guarded([IJ)I:0") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#guarded([IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#guarded([IJ)I:0") "pitfall.PitBoundsLongIndex#guarded([IJ)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLongIndex#guarded([IJ)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLongIndex#longAt([JJ)J"

achates_tv_active_leaf "active:pitfall.PitBoundsLongIndex#longAt([JJ)J:0" ["pitfall.PitBoundsLongIndex#longAt([JJ)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLongIndex#longAt([JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLongIndex#longAt([JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLongIndex#longAt([JJ)J:0") "pitfall.PitBoundsLongIndex#longAt([JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLongIndex#longAt([JJ)J") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#longAt([JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#longAt([JJ)J:0") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#longAt([JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#longAt([JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLongIndex#longAt([JJ)J" (achates_tv_active% "active:pitfall.PitBoundsLongIndex#longAt([JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLongIndex#longAt([JJ)J" (achates_tv_active% "active:pitfall.PitBoundsLongIndex#longAt([JJ)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLongIndex#longAt([JJ)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLongIndex#longAt([JJ)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLongIndex#longAt([JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#longAt([JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#longAt([JJ)J:0") "pitfall.PitBoundsLongIndex#longAt([JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#longAt([JJ)J:0") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#longAt([JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#longAt([JJ)J:0") "pitfall.PitBoundsLongIndex#longAt([JJ)J"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLongIndex#longAt([JJ)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLongIndex#store([IJI)V"

achates_tv_active_leaf "active:pitfall.PitBoundsLongIndex#store([IJI)V:0" ["pitfall.PitBoundsLongIndex#store([IJI)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLongIndex#store([IJI)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLongIndex#store([IJI)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLongIndex#store([IJI)V:0") "pitfall.PitBoundsLongIndex#store([IJI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLongIndex#store([IJI)V") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#store([IJI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#store([IJI)V:0") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#store([IJI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#store([IJI)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLongIndex#store([IJI)V" (achates_tv_active% "active:pitfall.PitBoundsLongIndex#store([IJI)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLongIndex#store([IJI)V" (achates_tv_active% "active:pitfall.PitBoundsLongIndex#store([IJI)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLongIndex#store([IJI)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLongIndex#store([IJI)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLongIndex#store([IJI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#store([IJI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#store([IJI)V:0") "pitfall.PitBoundsLongIndex#store([IJI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#store([IJI)V:0") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#store([IJI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#store([IJI)V:0") "pitfall.PitBoundsLongIndex#store([IJI)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLongIndex#store([IJI)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLongIndex#viaLength([I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsLongIndex#viaLength([I)I:0" ["pitfall.PitBoundsLongIndex#viaLength([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLongIndex#viaLength([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLongIndex#viaLength([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLongIndex#viaLength([I)I:0") "pitfall.PitBoundsLongIndex#viaLength([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLongIndex#viaLength([I)I") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#viaLength([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#viaLength([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#viaLength([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#viaLength([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLongIndex#viaLength([I)I" (achates_tv_active% "active:pitfall.PitBoundsLongIndex#viaLength([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLongIndex#viaLength([I)I" (achates_tv_active% "active:pitfall.PitBoundsLongIndex#viaLength([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLongIndex#viaLength([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLongIndex#viaLength([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLongIndex#viaLength([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#viaLength([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#viaLength([I)I:0") "pitfall.PitBoundsLongIndex#viaLength([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#viaLength([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#viaLength([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLongIndex#viaLength([I)I:0") "pitfall.PitBoundsLongIndex#viaLength([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLongIndex#viaLength([I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLongIndex#at([IJ)I" _root_.pitfall.PitBoundsLongIndex.«at»

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLongIndex#atComposed([III)I" _root_.pitfall.PitBoundsLongIndex.atComposed

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLongIndex#atHighHalf([IJ)I" _root_.pitfall.PitBoundsLongIndex.atHighHalf

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLongIndex#atMasked([IJ)I" _root_.pitfall.PitBoundsLongIndex.atMasked

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLongIndex#byteAt([BJ)I" _root_.pitfall.PitBoundsLongIndex.byteAt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLongIndex#guarded([IJ)I" _root_.pitfall.PitBoundsLongIndex.guarded

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLongIndex#longAt([JJ)J" _root_.pitfall.PitBoundsLongIndex.longAt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLongIndex#store([IJI)V" _root_.pitfall.PitBoundsLongIndex.store

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLongIndex#viaLength([I)I" _root_.pitfall.PitBoundsLongIndex.viaLength

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndex#at([IJ)I" _root_.pitfall.PitBoundsLongIndex.«at» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndex#at([IJ)I" _root_.pitfall.PitBoundsLongIndex.«at» _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLongIndex#at([IJ)I"
-- tv-kinds: expr.conv,expr.load,op.l2i,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLongIndex.«at».tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLongIndex#at([IJ)I" _root_.pitfall.PitBoundsLongIndex.«at» [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndex#atComposed([III)I" _root_.pitfall.PitBoundsLongIndex.atComposed _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndex#atComposed([III)I" _root_.pitfall.PitBoundsLongIndex.atComposed _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLongIndex#atComposed([III)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.l2i,op.land,op.lor,op.lshl,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLongIndex.atComposed.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLongIndex#atComposed([III)I" _root_.pitfall.PitBoundsLongIndex.atComposed [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndex#atHighHalf([IJ)I" _root_.pitfall.PitBoundsLongIndex.atHighHalf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndex#atHighHalf([IJ)I" _root_.pitfall.PitBoundsLongIndex.atHighHalf _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLongIndex#atHighHalf([IJ)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.l2i,op.lushr,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLongIndex.atHighHalf.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLongIndex#atHighHalf([IJ)I" _root_.pitfall.PitBoundsLongIndex.atHighHalf [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndex#atMasked([IJ)I" _root_.pitfall.PitBoundsLongIndex.atMasked _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndex#atMasked([IJ)I" _root_.pitfall.PitBoundsLongIndex.atMasked _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLongIndex#atMasked([IJ)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.l2i,op.land,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLongIndex.atMasked.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLongIndex#atMasked([IJ)I" _root_.pitfall.PitBoundsLongIndex.atMasked [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndex#byteAt([BJ)I" _root_.pitfall.PitBoundsLongIndex.byteAt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndex#byteAt([BJ)I" _root_.pitfall.PitBoundsLongIndex.byteAt _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLongIndex#byteAt([BJ)I"
-- tv-kinds: expr.conv,expr.load,op.l2i,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.J,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLongIndex.byteAt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLongIndex#byteAt([BJ)I" _root_.pitfall.PitBoundsLongIndex.byteAt [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndex#guarded([IJ)I" _root_.pitfall.PitBoundsLongIndex.guarded _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndex#guarded([IJ)I" _root_.pitfall.PitBoundsLongIndex.guarded _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLongIndex#guarded([IJ)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.icmpge,op.l2i,op.lcmp,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLongIndex.guarded.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLongIndex#guarded([IJ)I" _root_.pitfall.PitBoundsLongIndex.guarded [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndex#longAt([JJ)J" _root_.pitfall.PitBoundsLongIndex.longAt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndex#longAt([JJ)J" _root_.pitfall.PitBoundsLongIndex.longAt _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLongIndex#longAt([JJ)J"
-- tv-kinds: expr.conv,expr.load,op.l2i,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.J,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLongIndex.longAt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLongIndex#longAt([JJ)J" _root_.pitfall.PitBoundsLongIndex.longAt [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndex#store([IJI)V" _root_.pitfall.PitBoundsLongIndex.store _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndex#store([IJI)V" _root_.pitfall.PitBoundsLongIndex.store _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLongIndex#store([IJI)V"
-- tv-kinds: expr.conv,expr.load,op.l2i,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsLongIndex.store.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLongIndex#store([IJI)V" _root_.pitfall.PitBoundsLongIndex.store [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndex#viaLength([I)I" _root_.pitfall.PitBoundsLongIndex.viaLength _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLongIndex#viaLength([I)I" _root_.pitfall.PitBoundsLongIndex.viaLength _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLongIndex#viaLength([I)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.isub,op.l2i,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLongIndex.viaLength.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLongIndex#viaLength([I)I" _root_.pitfall.PitBoundsLongIndex.viaLength [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
