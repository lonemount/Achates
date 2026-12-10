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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvKtDefaultKt#offset$default(IIIILjava/lang/Object;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvKtDefaultKt#offset(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvKtDefaultKt#scale$default(IIILjava/lang/Object;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvKtDefaultKt#scale(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvKtDefaultKt#useOffsetAll(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvKtDefaultKt#useOffsetOne(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvKtDefaultKt#useScale(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvKtDefaultKt#useScaleGiven(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "helpers")
achates_tv_metadata_visit _root_.Ir.doc "helpers" (achates_tv_ir% _root_.Ir.doc "helpers")
achates_tv_metadata _root_.Ir.doc "helpers" (achates_tv_ir% _root_.Ir.doc "helpers")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtDefaultKt#offset$default(IIIILjava/lang/Object;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtDefaultKt#offset(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtDefaultKt#scale$default(IIILjava/lang/Object;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtDefaultKt#scale(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtDefaultKt#useOffsetAll(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtDefaultKt#useOffsetOne(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtDefaultKt#useScale(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtDefaultKt#useScaleGiven(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvKtDefaultKt#offset(III)I"

achates_tv_active_leaf "active:spec.TvKtDefaultKt#offset(III)I:0" ["spec.TvKtDefaultKt#offset(III)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvKtDefaultKt#offset(III)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvKtDefaultKt#offset(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtDefaultKt#offset(III)I:0") "spec.TvKtDefaultKt#offset(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvKtDefaultKt#offset(III)I") (achates_tv_active% "active:spec.TvKtDefaultKt#offset(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#offset(III)I:0") (achates_tv_active% "active:spec.TvKtDefaultKt#offset(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#offset(III)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvKtDefaultKt#offset(III)I" (achates_tv_active% "active:spec.TvKtDefaultKt#offset(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvKtDefaultKt#offset(III)I" (achates_tv_active% "active:spec.TvKtDefaultKt#offset(III)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvKtDefaultKt#offset(III)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvKtDefaultKt#offset(III)I"

achates_tv_route_record _root_.Ir.doc "spec.TvKtDefaultKt#offset(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#offset(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#offset(III)I:0") "spec.TvKtDefaultKt#offset(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#offset(III)I:0") (achates_tv_active% "active:spec.TvKtDefaultKt#offset(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#offset(III)I:0") "spec.TvKtDefaultKt#offset(III)I"

achates_tv_words _root_.Ir.doc "spec.TvKtDefaultKt#offset(III)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvKtDefaultKt#scale(II)I"

achates_tv_active_leaf "active:spec.TvKtDefaultKt#scale(II)I:0" ["spec.TvKtDefaultKt#scale(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvKtDefaultKt#scale(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvKtDefaultKt#scale(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtDefaultKt#scale(II)I:0") "spec.TvKtDefaultKt#scale(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvKtDefaultKt#scale(II)I") (achates_tv_active% "active:spec.TvKtDefaultKt#scale(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#scale(II)I:0") (achates_tv_active% "active:spec.TvKtDefaultKt#scale(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#scale(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvKtDefaultKt#scale(II)I" (achates_tv_active% "active:spec.TvKtDefaultKt#scale(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvKtDefaultKt#scale(II)I" (achates_tv_active% "active:spec.TvKtDefaultKt#scale(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvKtDefaultKt#scale(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvKtDefaultKt#scale(II)I"

achates_tv_route_record _root_.Ir.doc "spec.TvKtDefaultKt#scale(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#scale(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#scale(II)I:0") "spec.TvKtDefaultKt#scale(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#scale(II)I:0") (achates_tv_active% "active:spec.TvKtDefaultKt#scale(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#scale(II)I:0") "spec.TvKtDefaultKt#scale(II)I"

achates_tv_words _root_.Ir.doc "spec.TvKtDefaultKt#scale(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvKtDefaultKt#useOffsetAll(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvKtDefaultKt#useOffsetAll(I)I" "spec.TvKtDefaultKt#offset(III)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvKtDefaultKt#useOffsetAll(I)I" "spec.TvKtDefaultKt#useOffsetAll(I)I" "spec.TvKtDefaultKt#offset(III)I"

achates_tv_active_leaf "active:spec.TvKtDefaultKt#useOffsetAll(I)I:0" ["spec.TvKtDefaultKt#offset(III)I", "spec.TvKtDefaultKt#useOffsetAll(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetAll(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetAll(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetAll(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetAll(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetAll(I)I:0") "spec.TvKtDefaultKt#offset(III)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetAll(I)I:0") "spec.TvKtDefaultKt#useOffsetAll(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvKtDefaultKt#offset(III)I") (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetAll(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvKtDefaultKt#useOffsetAll(I)I") (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetAll(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetAll(I)I:0") (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetAll(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetAll(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvKtDefaultKt#useOffsetAll(I)I" (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetAll(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvKtDefaultKt#useOffsetAll(I)I" (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetAll(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvKtDefaultKt#useOffsetAll(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvKtDefaultKt#useOffsetAll(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvKtDefaultKt#useOffsetAll(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetAll(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetAll(I)I:0") "spec.TvKtDefaultKt#offset(III)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetAll(I)I:0") "spec.TvKtDefaultKt#useOffsetAll(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetAll(I)I:0") (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetAll(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetAll(I)I:0") "spec.TvKtDefaultKt#useOffsetAll(I)I"

achates_tv_words _root_.Ir.doc "spec.TvKtDefaultKt#useOffsetAll(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvKtDefaultKt#useOffsetOne(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvKtDefaultKt#useOffsetOne(I)I" "spec.TvKtDefaultKt#offset$default(IIIILjava/lang/Object;)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvKtDefaultKt#useOffsetOne(I)I" "spec.TvKtDefaultKt#useOffsetOne(I)I" "spec.TvKtDefaultKt#offset$default(IIIILjava/lang/Object;)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvKtDefaultKt#offset$default(IIIILjava/lang/Object;)I" "spec.TvKtDefaultKt#offset(III)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvKtDefaultKt#useOffsetOne(I)I" "spec.TvKtDefaultKt#offset$default(IIIILjava/lang/Object;)I" "spec.TvKtDefaultKt#offset(III)I"

achates_tv_active_leaf "active:spec.TvKtDefaultKt#useOffsetOne(I)I:0" ["spec.TvKtDefaultKt#offset$default(IIIILjava/lang/Object;)I", "spec.TvKtDefaultKt#offset(III)I", "spec.TvKtDefaultKt#useOffsetOne(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetOne(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetOne(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetOne(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetOne(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetOne(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetOne(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetOne(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetOne(I)I:0") "spec.TvKtDefaultKt#offset$default(IIIILjava/lang/Object;)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetOne(I)I:0") "spec.TvKtDefaultKt#offset(III)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetOne(I)I:0") "spec.TvKtDefaultKt#useOffsetOne(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvKtDefaultKt#offset$default(IIIILjava/lang/Object;)I") (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetOne(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvKtDefaultKt#offset(III)I") (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetOne(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvKtDefaultKt#useOffsetOne(I)I") (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetOne(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetOne(I)I:0") (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetOne(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetOne(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvKtDefaultKt#useOffsetOne(I)I" (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetOne(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvKtDefaultKt#useOffsetOne(I)I" (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetOne(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvKtDefaultKt#useOffsetOne(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvKtDefaultKt#useOffsetOne(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvKtDefaultKt#offset$default(IIIILjava/lang/Object;)I"

achates_tv_route_record _root_.Ir.doc "spec.TvKtDefaultKt#useOffsetOne(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetOne(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetOne(I)I:0") "spec.TvKtDefaultKt#offset$default(IIIILjava/lang/Object;)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetOne(I)I:0") "spec.TvKtDefaultKt#offset(III)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetOne(I)I:0") "spec.TvKtDefaultKt#useOffsetOne(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetOne(I)I:0") (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetOne(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#useOffsetOne(I)I:0") "spec.TvKtDefaultKt#useOffsetOne(I)I"

achates_tv_words _root_.Ir.doc "spec.TvKtDefaultKt#useOffsetOne(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvKtDefaultKt#useScale(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvKtDefaultKt#useScale(I)I" "spec.TvKtDefaultKt#scale$default(IIILjava/lang/Object;)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvKtDefaultKt#useScale(I)I" "spec.TvKtDefaultKt#useScale(I)I" "spec.TvKtDefaultKt#scale$default(IIILjava/lang/Object;)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvKtDefaultKt#scale$default(IIILjava/lang/Object;)I" "spec.TvKtDefaultKt#scale(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvKtDefaultKt#useScale(I)I" "spec.TvKtDefaultKt#scale$default(IIILjava/lang/Object;)I" "spec.TvKtDefaultKt#scale(II)I"

achates_tv_active_leaf "active:spec.TvKtDefaultKt#useScale(I)I:0" ["spec.TvKtDefaultKt#scale$default(IIILjava/lang/Object;)I", "spec.TvKtDefaultKt#scale(II)I", "spec.TvKtDefaultKt#useScale(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvKtDefaultKt#useScale(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvKtDefaultKt#useScale(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.TvKtDefaultKt#useScale(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvKtDefaultKt#useScale(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvKtDefaultKt#useScale(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvKtDefaultKt#useScale(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.TvKtDefaultKt#useScale(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtDefaultKt#useScale(I)I:0") "spec.TvKtDefaultKt#scale$default(IIILjava/lang/Object;)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtDefaultKt#useScale(I)I:0") "spec.TvKtDefaultKt#scale(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtDefaultKt#useScale(I)I:0") "spec.TvKtDefaultKt#useScale(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvKtDefaultKt#scale$default(IIILjava/lang/Object;)I") (achates_tv_active% "active:spec.TvKtDefaultKt#useScale(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvKtDefaultKt#scale(II)I") (achates_tv_active% "active:spec.TvKtDefaultKt#useScale(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvKtDefaultKt#useScale(I)I") (achates_tv_active% "active:spec.TvKtDefaultKt#useScale(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#useScale(I)I:0") (achates_tv_active% "active:spec.TvKtDefaultKt#useScale(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#useScale(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvKtDefaultKt#useScale(I)I" (achates_tv_active% "active:spec.TvKtDefaultKt#useScale(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvKtDefaultKt#useScale(I)I" (achates_tv_active% "active:spec.TvKtDefaultKt#useScale(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvKtDefaultKt#useScale(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvKtDefaultKt#useScale(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvKtDefaultKt#scale$default(IIILjava/lang/Object;)I"

achates_tv_route_record _root_.Ir.doc "spec.TvKtDefaultKt#useScale(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#useScale(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#useScale(I)I:0") "spec.TvKtDefaultKt#scale$default(IIILjava/lang/Object;)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#useScale(I)I:0") "spec.TvKtDefaultKt#scale(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#useScale(I)I:0") "spec.TvKtDefaultKt#useScale(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#useScale(I)I:0") (achates_tv_active% "active:spec.TvKtDefaultKt#useScale(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#useScale(I)I:0") "spec.TvKtDefaultKt#useScale(I)I"

achates_tv_words _root_.Ir.doc "spec.TvKtDefaultKt#useScale(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvKtDefaultKt#useScaleGiven(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvKtDefaultKt#useScaleGiven(I)I" "spec.TvKtDefaultKt#scale(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvKtDefaultKt#useScaleGiven(I)I" "spec.TvKtDefaultKt#useScaleGiven(I)I" "spec.TvKtDefaultKt#scale(II)I"

achates_tv_active_leaf "active:spec.TvKtDefaultKt#useScaleGiven(I)I:0" ["spec.TvKtDefaultKt#scale(II)I", "spec.TvKtDefaultKt#useScaleGiven(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvKtDefaultKt#useScaleGiven(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvKtDefaultKt#useScaleGiven(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.TvKtDefaultKt#useScaleGiven(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.TvKtDefaultKt#useScaleGiven(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtDefaultKt#useScaleGiven(I)I:0") "spec.TvKtDefaultKt#scale(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtDefaultKt#useScaleGiven(I)I:0") "spec.TvKtDefaultKt#useScaleGiven(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvKtDefaultKt#scale(II)I") (achates_tv_active% "active:spec.TvKtDefaultKt#useScaleGiven(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvKtDefaultKt#useScaleGiven(I)I") (achates_tv_active% "active:spec.TvKtDefaultKt#useScaleGiven(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#useScaleGiven(I)I:0") (achates_tv_active% "active:spec.TvKtDefaultKt#useScaleGiven(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#useScaleGiven(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvKtDefaultKt#useScaleGiven(I)I" (achates_tv_active% "active:spec.TvKtDefaultKt#useScaleGiven(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvKtDefaultKt#useScaleGiven(I)I" (achates_tv_active% "active:spec.TvKtDefaultKt#useScaleGiven(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvKtDefaultKt#useScaleGiven(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvKtDefaultKt#useScaleGiven(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvKtDefaultKt#useScaleGiven(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#useScaleGiven(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#useScaleGiven(I)I:0") "spec.TvKtDefaultKt#scale(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#useScaleGiven(I)I:0") "spec.TvKtDefaultKt#useScaleGiven(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#useScaleGiven(I)I:0") (achates_tv_active% "active:spec.TvKtDefaultKt#useScaleGiven(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtDefaultKt#useScaleGiven(I)I:0") "spec.TvKtDefaultKt#useScaleGiven(I)I"

achates_tv_words _root_.Ir.doc "spec.TvKtDefaultKt#useScaleGiven(I)I"

achates_tv_active_leaf "active:#callee:spec.TvKtDefaultKt#offset(III)I:0" ["spec.TvKtDefaultKt#offset(III)I"]

achates_tv_order_key (achates_tv_active% "active:#callee:spec.TvKtDefaultKt#offset(III)I:0") 0

achates_tv_order (achates_tv_active% "active:#callee:spec.TvKtDefaultKt#offset(III)I:0")

achates_tv_callee_read_scope (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:#callee:spec.TvKtDefaultKt#offset(III)I:0")

achates_tv_active_leaf "active:#callee:spec.TvKtDefaultKt#offset$default(IIIILjava/lang/Object;)I:0" ["spec.TvKtDefaultKt#offset$default(IIIILjava/lang/Object;)I"]

achates_tv_order_key (achates_tv_active% "active:#callee:spec.TvKtDefaultKt#offset$default(IIIILjava/lang/Object;)I:0") 0

achates_tv_order (achates_tv_active% "active:#callee:spec.TvKtDefaultKt#offset$default(IIIILjava/lang/Object;)I:0")

achates_tv_callee_read_scope (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:#callee:spec.TvKtDefaultKt#offset$default(IIIILjava/lang/Object;)I:0")

achates_tv_active_leaf "active:#callee:spec.TvKtDefaultKt#scale(II)I:0" ["spec.TvKtDefaultKt#scale(II)I"]

achates_tv_order_key (achates_tv_active% "active:#callee:spec.TvKtDefaultKt#scale(II)I:0") 0

achates_tv_order (achates_tv_active% "active:#callee:spec.TvKtDefaultKt#scale(II)I:0")

achates_tv_callee_read_scope (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:#callee:spec.TvKtDefaultKt#scale(II)I:0")

achates_tv_active_leaf "active:#callee:spec.TvKtDefaultKt#scale$default(IIILjava/lang/Object;)I:0" ["spec.TvKtDefaultKt#scale$default(IIILjava/lang/Object;)I"]

achates_tv_order_key (achates_tv_active% "active:#callee:spec.TvKtDefaultKt#scale$default(IIILjava/lang/Object;)I:0") 0

achates_tv_order (achates_tv_active% "active:#callee:spec.TvKtDefaultKt#scale$default(IIILjava/lang/Object;)I:0")

achates_tv_callee_read_scope (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:#callee:spec.TvKtDefaultKt#scale$default(IIILjava/lang/Object;)I:0")

achates_tv_callee_read_entry (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtDefaultKt#offset$default(IIIILjava/lang/Object;)I"

achates_tv_callee_read_entry (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtDefaultKt#scale$default(IIILjava/lang/Object;)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.TvKtDefaultKt#offset(III)I" _root_.spec.TvKtDefaultKt.offset

achates_tv_scalar_entry _root_.Ir.doc "spec.TvKtDefaultKt#scale(II)I" _root_.spec.TvKtDefaultKt.scale

achates_tv_scalar_entry _root_.Ir.doc "spec.TvKtDefaultKt#useOffsetAll(I)I" _root_.spec.TvKtDefaultKt.useOffsetAll

achates_tv_scalar_entry _root_.Ir.doc "spec.TvKtDefaultKt#useOffsetOne(I)I" _root_.spec.TvKtDefaultKt.useOffsetOne

achates_tv_scalar_entry _root_.Ir.doc "spec.TvKtDefaultKt#useScale(I)I" _root_.spec.TvKtDefaultKt.useScale

achates_tv_scalar_entry _root_.Ir.doc "spec.TvKtDefaultKt#useScaleGiven(I)I" _root_.spec.TvKtDefaultKt.useScaleGiven

-- tv-method: "spec.TvKtDefaultKt#offset(III)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvKtDefaultKt.offset.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvKtDefaultKt#offset(III)I" _root_.spec.TvKtDefaultKt.offset [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_helper _root_.Ir.doc "spec.TvKtDefaultKt#offset$default(IIIILjava/lang/Object;)I" _root_.spec.TvKtDefaultKt.«offset$default»

-- tv-method: "spec.TvKtDefaultKt#scale(II)I"
-- tv-kinds: expr.binop,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvKtDefaultKt.scale.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvKtDefaultKt#scale(II)I" _root_.spec.TvKtDefaultKt.scale [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_helper _root_.Ir.doc "spec.TvKtDefaultKt#scale$default(IIILjava/lang/Object;)I" _root_.spec.TvKtDefaultKt.«scale$default»

-- tv-method: "spec.TvKtDefaultKt#useOffsetAll(I)I"
-- tv-kinds: call.static,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvKtDefaultKt.useOffsetAll.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvKtDefaultKt#useOffsetAll(I)I" _root_.spec.TvKtDefaultKt.useOffsetAll [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvKtDefaultKt#useOffsetOne(I)I"
-- tv-kinds: call.marker,call.static,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvKtDefaultKt.useOffsetOne.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvKtDefaultKt#useOffsetOne(I)I" _root_.spec.TvKtDefaultKt.useOffsetOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvKtDefaultKt#useScale(I)I"
-- tv-kinds: call.marker,call.static,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvKtDefaultKt.useScale.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvKtDefaultKt#useScale(I)I" _root_.spec.TvKtDefaultKt.useScale [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvKtDefaultKt#useScaleGiven(I)I"
-- tv-kinds: call.static,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvKtDefaultKt.useScaleGiven.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvKtDefaultKt#useScaleGiven(I)I" _root_.spec.TvKtDefaultKt.useScaleGiven [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
