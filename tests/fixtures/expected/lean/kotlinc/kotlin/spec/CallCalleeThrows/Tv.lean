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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallCalleeThrowsKt#deep(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallCalleeThrowsKt#div(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallCalleeThrowsKt#divLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallCalleeThrowsKt#guarded(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallCalleeThrowsKt#viaCall(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallCalleeThrowsKt#viaLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallCalleeThrowsKt#viaTwo(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallCalleeThrowsKt#deep(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallCalleeThrowsKt#div(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallCalleeThrowsKt#divLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallCalleeThrowsKt#guarded(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallCalleeThrowsKt#viaCall(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallCalleeThrowsKt#viaLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallCalleeThrowsKt#viaTwo(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallCalleeThrowsKt#deep(I)I"

achates_tv_active_leaf "active:spec.CallCalleeThrowsKt#deep(I)I:0" ["spec.CallCalleeThrowsKt#deep(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallCalleeThrowsKt#deep(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallCalleeThrowsKt#deep(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallCalleeThrowsKt#deep(I)I:0") "spec.CallCalleeThrowsKt#deep(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallCalleeThrowsKt#deep(I)I") (achates_tv_active% "active:spec.CallCalleeThrowsKt#deep(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#deep(I)I:0") (achates_tv_active% "active:spec.CallCalleeThrowsKt#deep(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#deep(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallCalleeThrowsKt#deep(I)I" (achates_tv_active% "active:spec.CallCalleeThrowsKt#deep(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallCalleeThrowsKt#deep(I)I" (achates_tv_active% "active:spec.CallCalleeThrowsKt#deep(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallCalleeThrowsKt#deep(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallCalleeThrowsKt#deep(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallCalleeThrowsKt#deep(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#deep(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#deep(I)I:0") "spec.CallCalleeThrowsKt#deep(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#deep(I)I:0") (achates_tv_active% "active:spec.CallCalleeThrowsKt#deep(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#deep(I)I:0") "spec.CallCalleeThrowsKt#deep(I)I"

achates_tv_words _root_.Ir.doc "spec.CallCalleeThrowsKt#deep(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallCalleeThrowsKt#div(II)I"

achates_tv_active_leaf "active:spec.CallCalleeThrowsKt#div(II)I:0" ["spec.CallCalleeThrowsKt#div(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallCalleeThrowsKt#div(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallCalleeThrowsKt#div(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallCalleeThrowsKt#div(II)I:0") "spec.CallCalleeThrowsKt#div(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallCalleeThrowsKt#div(II)I") (achates_tv_active% "active:spec.CallCalleeThrowsKt#div(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#div(II)I:0") (achates_tv_active% "active:spec.CallCalleeThrowsKt#div(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#div(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallCalleeThrowsKt#div(II)I" (achates_tv_active% "active:spec.CallCalleeThrowsKt#div(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallCalleeThrowsKt#div(II)I" (achates_tv_active% "active:spec.CallCalleeThrowsKt#div(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallCalleeThrowsKt#div(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallCalleeThrowsKt#div(II)I"

achates_tv_route_record _root_.Ir.doc "spec.CallCalleeThrowsKt#div(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#div(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#div(II)I:0") "spec.CallCalleeThrowsKt#div(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#div(II)I:0") (achates_tv_active% "active:spec.CallCalleeThrowsKt#div(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#div(II)I:0") "spec.CallCalleeThrowsKt#div(II)I"

achates_tv_words _root_.Ir.doc "spec.CallCalleeThrowsKt#div(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallCalleeThrowsKt#divLong(JJ)J"

achates_tv_active_leaf "active:spec.CallCalleeThrowsKt#divLong(JJ)J:0" ["spec.CallCalleeThrowsKt#divLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.CallCalleeThrowsKt#divLong(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallCalleeThrowsKt#divLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallCalleeThrowsKt#divLong(JJ)J:0") "spec.CallCalleeThrowsKt#divLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallCalleeThrowsKt#divLong(JJ)J") (achates_tv_active% "active:spec.CallCalleeThrowsKt#divLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#divLong(JJ)J:0") (achates_tv_active% "active:spec.CallCalleeThrowsKt#divLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#divLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallCalleeThrowsKt#divLong(JJ)J" (achates_tv_active% "active:spec.CallCalleeThrowsKt#divLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallCalleeThrowsKt#divLong(JJ)J" (achates_tv_active% "active:spec.CallCalleeThrowsKt#divLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.CallCalleeThrowsKt#divLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.CallCalleeThrowsKt#divLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.CallCalleeThrowsKt#divLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#divLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#divLong(JJ)J:0") "spec.CallCalleeThrowsKt#divLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#divLong(JJ)J:0") (achates_tv_active% "active:spec.CallCalleeThrowsKt#divLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#divLong(JJ)J:0") "spec.CallCalleeThrowsKt#divLong(JJ)J"

achates_tv_words _root_.Ir.doc "spec.CallCalleeThrowsKt#divLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.CallCalleeThrowsKt#guarded(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallCalleeThrowsKt#guarded(II)I" "spec.CallCalleeThrowsKt#div(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallCalleeThrowsKt#guarded(II)I" "spec.CallCalleeThrowsKt#guarded(II)I" "spec.CallCalleeThrowsKt#div(II)I"

achates_tv_active_leaf "active:spec.CallCalleeThrowsKt#guarded(II)I:0" ["spec.CallCalleeThrowsKt#div(II)I", "spec.CallCalleeThrowsKt#guarded(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallCalleeThrowsKt#guarded(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallCalleeThrowsKt#guarded(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallCalleeThrowsKt#guarded(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallCalleeThrowsKt#guarded(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallCalleeThrowsKt#guarded(II)I:0") "spec.CallCalleeThrowsKt#div(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallCalleeThrowsKt#guarded(II)I:0") "spec.CallCalleeThrowsKt#guarded(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallCalleeThrowsKt#div(II)I") (achates_tv_active% "active:spec.CallCalleeThrowsKt#guarded(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallCalleeThrowsKt#guarded(II)I") (achates_tv_active% "active:spec.CallCalleeThrowsKt#guarded(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#guarded(II)I:0") (achates_tv_active% "active:spec.CallCalleeThrowsKt#guarded(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#guarded(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallCalleeThrowsKt#guarded(II)I" (achates_tv_active% "active:spec.CallCalleeThrowsKt#guarded(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallCalleeThrowsKt#guarded(II)I" (achates_tv_active% "active:spec.CallCalleeThrowsKt#guarded(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallCalleeThrowsKt#guarded(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallCalleeThrowsKt#guarded(II)I"

achates_tv_route_record _root_.Ir.doc "spec.CallCalleeThrowsKt#guarded(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#guarded(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#guarded(II)I:0") "spec.CallCalleeThrowsKt#div(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#guarded(II)I:0") "spec.CallCalleeThrowsKt#guarded(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#guarded(II)I:0") (achates_tv_active% "active:spec.CallCalleeThrowsKt#guarded(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#guarded(II)I:0") "spec.CallCalleeThrowsKt#guarded(II)I"

achates_tv_words _root_.Ir.doc "spec.CallCalleeThrowsKt#guarded(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallCalleeThrowsKt#viaCall(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallCalleeThrowsKt#viaCall(II)I" "spec.CallCalleeThrowsKt#div(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallCalleeThrowsKt#viaCall(II)I" "spec.CallCalleeThrowsKt#viaCall(II)I" "spec.CallCalleeThrowsKt#div(II)I"

achates_tv_active_leaf "active:spec.CallCalleeThrowsKt#viaCall(II)I:0" ["spec.CallCalleeThrowsKt#div(II)I", "spec.CallCalleeThrowsKt#viaCall(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaCall(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaCall(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaCall(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaCall(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaCall(II)I:0") "spec.CallCalleeThrowsKt#div(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaCall(II)I:0") "spec.CallCalleeThrowsKt#viaCall(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallCalleeThrowsKt#div(II)I") (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaCall(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallCalleeThrowsKt#viaCall(II)I") (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaCall(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaCall(II)I:0") (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaCall(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaCall(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallCalleeThrowsKt#viaCall(II)I" (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaCall(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallCalleeThrowsKt#viaCall(II)I" (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaCall(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallCalleeThrowsKt#viaCall(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallCalleeThrowsKt#viaCall(II)I"

achates_tv_route_record _root_.Ir.doc "spec.CallCalleeThrowsKt#viaCall(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaCall(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaCall(II)I:0") "spec.CallCalleeThrowsKt#div(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaCall(II)I:0") "spec.CallCalleeThrowsKt#viaCall(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaCall(II)I:0") (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaCall(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaCall(II)I:0") "spec.CallCalleeThrowsKt#viaCall(II)I"

achates_tv_words _root_.Ir.doc "spec.CallCalleeThrowsKt#viaCall(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallCalleeThrowsKt#viaLong(JJ)J"

achates_tv_activation_edge _root_.Ir.doc "spec.CallCalleeThrowsKt#viaLong(JJ)J" "spec.CallCalleeThrowsKt#divLong(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.CallCalleeThrowsKt#viaLong(JJ)J" "spec.CallCalleeThrowsKt#viaLong(JJ)J" "spec.CallCalleeThrowsKt#divLong(JJ)J"

achates_tv_active_leaf "active:spec.CallCalleeThrowsKt#viaLong(JJ)J:0" ["spec.CallCalleeThrowsKt#divLong(JJ)J", "spec.CallCalleeThrowsKt#viaLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaLong(JJ)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaLong(JJ)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaLong(JJ)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaLong(JJ)J:0") "spec.CallCalleeThrowsKt#divLong(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaLong(JJ)J:0") "spec.CallCalleeThrowsKt#viaLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallCalleeThrowsKt#divLong(JJ)J") (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaLong(JJ)J:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallCalleeThrowsKt#viaLong(JJ)J") (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaLong(JJ)J:0") (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallCalleeThrowsKt#viaLong(JJ)J" (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallCalleeThrowsKt#viaLong(JJ)J" (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.CallCalleeThrowsKt#viaLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.CallCalleeThrowsKt#viaLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.CallCalleeThrowsKt#viaLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaLong(JJ)J:0") "spec.CallCalleeThrowsKt#divLong(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaLong(JJ)J:0") "spec.CallCalleeThrowsKt#viaLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaLong(JJ)J:0") (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaLong(JJ)J:0") "spec.CallCalleeThrowsKt#viaLong(JJ)J"

achates_tv_words _root_.Ir.doc "spec.CallCalleeThrowsKt#viaLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.CallCalleeThrowsKt#viaTwo(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallCalleeThrowsKt#viaTwo(II)I" "spec.CallCalleeThrowsKt#viaCall(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallCalleeThrowsKt#viaTwo(II)I" "spec.CallCalleeThrowsKt#viaTwo(II)I" "spec.CallCalleeThrowsKt#viaCall(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallCalleeThrowsKt#viaTwo(II)I" "spec.CallCalleeThrowsKt#viaCall(II)I" "spec.CallCalleeThrowsKt#div(II)I"

achates_tv_active_leaf "active:spec.CallCalleeThrowsKt#viaTwo(II)I:0" ["spec.CallCalleeThrowsKt#div(II)I", "spec.CallCalleeThrowsKt#viaCall(II)I", "spec.CallCalleeThrowsKt#viaTwo(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaTwo(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaTwo(II)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaTwo(II)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaTwo(II)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaTwo(II)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaTwo(II)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaTwo(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaTwo(II)I:0") "spec.CallCalleeThrowsKt#div(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaTwo(II)I:0") "spec.CallCalleeThrowsKt#viaCall(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaTwo(II)I:0") "spec.CallCalleeThrowsKt#viaTwo(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallCalleeThrowsKt#div(II)I") (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaTwo(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallCalleeThrowsKt#viaCall(II)I") (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaTwo(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallCalleeThrowsKt#viaTwo(II)I") (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaTwo(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaTwo(II)I:0") (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaTwo(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaTwo(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallCalleeThrowsKt#viaTwo(II)I" (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaTwo(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallCalleeThrowsKt#viaTwo(II)I" (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaTwo(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallCalleeThrowsKt#viaTwo(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallCalleeThrowsKt#viaTwo(II)I"

achates_tv_route_record _root_.Ir.doc "spec.CallCalleeThrowsKt#viaTwo(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaTwo(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaTwo(II)I:0") "spec.CallCalleeThrowsKt#div(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaTwo(II)I:0") "spec.CallCalleeThrowsKt#viaCall(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaTwo(II)I:0") "spec.CallCalleeThrowsKt#viaTwo(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaTwo(II)I:0") (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaTwo(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrowsKt#viaTwo(II)I:0") "spec.CallCalleeThrowsKt#viaTwo(II)I"

achates_tv_words _root_.Ir.doc "spec.CallCalleeThrowsKt#viaTwo(II)I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallCalleeThrowsKt.deep "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.CallCalleeThrowsKt.deep
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallCalleeThrowsKt.deep

achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method0") _root_.spec.CallCalleeThrowsKt.deep "scalar"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.CallCalleeThrowsKt#deep(I)I" _root_.spec.CallCalleeThrowsKt.deep

achates_tv_scalar_entry _root_.Ir.doc "spec.CallCalleeThrowsKt#div(II)I" _root_.spec.CallCalleeThrowsKt.div

achates_tv_scalar_entry _root_.Ir.doc "spec.CallCalleeThrowsKt#divLong(JJ)J" _root_.spec.CallCalleeThrowsKt.divLong

achates_tv_scalar_entry _root_.Ir.doc "spec.CallCalleeThrowsKt#guarded(II)I" _root_.spec.CallCalleeThrowsKt.guarded

achates_tv_scalar_entry _root_.Ir.doc "spec.CallCalleeThrowsKt#viaCall(II)I" _root_.spec.CallCalleeThrowsKt.viaCall

achates_tv_scalar_entry _root_.Ir.doc "spec.CallCalleeThrowsKt#viaLong(JJ)J" _root_.spec.CallCalleeThrowsKt.viaLong

achates_tv_scalar_entry _root_.Ir.doc "spec.CallCalleeThrowsKt#viaTwo(II)I" _root_.spec.CallCalleeThrowsKt.viaTwo

-- tv-method: "spec.CallCalleeThrowsKt#deep(I)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,op.idiv,op.isub,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallCalleeThrowsKt.deep.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallCalleeThrowsKt#deep(I)I" _root_.spec.CallCalleeThrowsKt.deep [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallCalleeThrowsKt#div(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallCalleeThrowsKt.div.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallCalleeThrowsKt#div(II)I" _root_.spec.CallCalleeThrowsKt.div [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallCalleeThrowsKt#divLong(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.CallCalleeThrowsKt.divLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallCalleeThrowsKt#divLong(JJ)J" _root_.spec.CallCalleeThrowsKt.divLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallCalleeThrowsKt#guarded(II)I"
-- tv-kinds: call.static,cond.cmp,expr.const,expr.load,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallCalleeThrowsKt.guarded.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallCalleeThrowsKt#guarded(II)I" _root_.spec.CallCalleeThrowsKt.guarded [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallCalleeThrowsKt#viaCall(II)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallCalleeThrowsKt.viaCall.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallCalleeThrowsKt#viaCall(II)I" _root_.spec.CallCalleeThrowsKt.viaCall [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallCalleeThrowsKt#viaLong(JJ)J"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.lsub,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.CallCalleeThrowsKt.viaLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallCalleeThrowsKt#viaLong(JJ)J" _root_.spec.CallCalleeThrowsKt.viaLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallCalleeThrowsKt#viaTwo(II)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallCalleeThrowsKt.viaTwo.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallCalleeThrowsKt#viaTwo(II)I" _root_.spec.CallCalleeThrowsKt.viaTwo [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
