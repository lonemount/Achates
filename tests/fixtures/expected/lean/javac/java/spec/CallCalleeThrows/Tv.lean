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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallCalleeThrows#deep(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallCalleeThrows#div(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallCalleeThrows#divLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallCalleeThrows#guarded(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallCalleeThrows#viaCall(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallCalleeThrows#viaLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallCalleeThrows#viaTwo(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallCalleeThrows#deep(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallCalleeThrows#div(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallCalleeThrows#divLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallCalleeThrows#guarded(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallCalleeThrows#viaCall(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallCalleeThrows#viaLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallCalleeThrows#viaTwo(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallCalleeThrows#deep(I)I"

achates_tv_active_leaf "active:spec.CallCalleeThrows#deep(I)I:0" ["spec.CallCalleeThrows#deep(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallCalleeThrows#deep(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallCalleeThrows#deep(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallCalleeThrows#deep(I)I:0") "spec.CallCalleeThrows#deep(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallCalleeThrows#deep(I)I") (achates_tv_active% "active:spec.CallCalleeThrows#deep(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#deep(I)I:0") (achates_tv_active% "active:spec.CallCalleeThrows#deep(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#deep(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallCalleeThrows#deep(I)I" (achates_tv_active% "active:spec.CallCalleeThrows#deep(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallCalleeThrows#deep(I)I" (achates_tv_active% "active:spec.CallCalleeThrows#deep(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallCalleeThrows#deep(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallCalleeThrows#deep(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallCalleeThrows#deep(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#deep(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#deep(I)I:0") "spec.CallCalleeThrows#deep(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#deep(I)I:0") (achates_tv_active% "active:spec.CallCalleeThrows#deep(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#deep(I)I:0") "spec.CallCalleeThrows#deep(I)I"

achates_tv_words _root_.Ir.doc "spec.CallCalleeThrows#deep(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallCalleeThrows#div(II)I"

achates_tv_active_leaf "active:spec.CallCalleeThrows#div(II)I:0" ["spec.CallCalleeThrows#div(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallCalleeThrows#div(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallCalleeThrows#div(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallCalleeThrows#div(II)I:0") "spec.CallCalleeThrows#div(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallCalleeThrows#div(II)I") (achates_tv_active% "active:spec.CallCalleeThrows#div(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#div(II)I:0") (achates_tv_active% "active:spec.CallCalleeThrows#div(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#div(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallCalleeThrows#div(II)I" (achates_tv_active% "active:spec.CallCalleeThrows#div(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallCalleeThrows#div(II)I" (achates_tv_active% "active:spec.CallCalleeThrows#div(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallCalleeThrows#div(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallCalleeThrows#div(II)I"

achates_tv_route_record _root_.Ir.doc "spec.CallCalleeThrows#div(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#div(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#div(II)I:0") "spec.CallCalleeThrows#div(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#div(II)I:0") (achates_tv_active% "active:spec.CallCalleeThrows#div(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#div(II)I:0") "spec.CallCalleeThrows#div(II)I"

achates_tv_words _root_.Ir.doc "spec.CallCalleeThrows#div(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallCalleeThrows#divLong(JJ)J"

achates_tv_active_leaf "active:spec.CallCalleeThrows#divLong(JJ)J:0" ["spec.CallCalleeThrows#divLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.CallCalleeThrows#divLong(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallCalleeThrows#divLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallCalleeThrows#divLong(JJ)J:0") "spec.CallCalleeThrows#divLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallCalleeThrows#divLong(JJ)J") (achates_tv_active% "active:spec.CallCalleeThrows#divLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#divLong(JJ)J:0") (achates_tv_active% "active:spec.CallCalleeThrows#divLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#divLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallCalleeThrows#divLong(JJ)J" (achates_tv_active% "active:spec.CallCalleeThrows#divLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallCalleeThrows#divLong(JJ)J" (achates_tv_active% "active:spec.CallCalleeThrows#divLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.CallCalleeThrows#divLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.CallCalleeThrows#divLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.CallCalleeThrows#divLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#divLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#divLong(JJ)J:0") "spec.CallCalleeThrows#divLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#divLong(JJ)J:0") (achates_tv_active% "active:spec.CallCalleeThrows#divLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#divLong(JJ)J:0") "spec.CallCalleeThrows#divLong(JJ)J"

achates_tv_words _root_.Ir.doc "spec.CallCalleeThrows#divLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.CallCalleeThrows#guarded(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallCalleeThrows#guarded(II)I" "spec.CallCalleeThrows#div(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallCalleeThrows#guarded(II)I" "spec.CallCalleeThrows#guarded(II)I" "spec.CallCalleeThrows#div(II)I"

achates_tv_active_leaf "active:spec.CallCalleeThrows#guarded(II)I:0" ["spec.CallCalleeThrows#div(II)I", "spec.CallCalleeThrows#guarded(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallCalleeThrows#guarded(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallCalleeThrows#guarded(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallCalleeThrows#guarded(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallCalleeThrows#guarded(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallCalleeThrows#guarded(II)I:0") "spec.CallCalleeThrows#div(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallCalleeThrows#guarded(II)I:0") "spec.CallCalleeThrows#guarded(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallCalleeThrows#div(II)I") (achates_tv_active% "active:spec.CallCalleeThrows#guarded(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallCalleeThrows#guarded(II)I") (achates_tv_active% "active:spec.CallCalleeThrows#guarded(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#guarded(II)I:0") (achates_tv_active% "active:spec.CallCalleeThrows#guarded(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#guarded(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallCalleeThrows#guarded(II)I" (achates_tv_active% "active:spec.CallCalleeThrows#guarded(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallCalleeThrows#guarded(II)I" (achates_tv_active% "active:spec.CallCalleeThrows#guarded(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallCalleeThrows#guarded(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallCalleeThrows#guarded(II)I"

achates_tv_route_record _root_.Ir.doc "spec.CallCalleeThrows#guarded(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#guarded(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#guarded(II)I:0") "spec.CallCalleeThrows#div(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#guarded(II)I:0") "spec.CallCalleeThrows#guarded(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#guarded(II)I:0") (achates_tv_active% "active:spec.CallCalleeThrows#guarded(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#guarded(II)I:0") "spec.CallCalleeThrows#guarded(II)I"

achates_tv_words _root_.Ir.doc "spec.CallCalleeThrows#guarded(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallCalleeThrows#viaCall(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallCalleeThrows#viaCall(II)I" "spec.CallCalleeThrows#div(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallCalleeThrows#viaCall(II)I" "spec.CallCalleeThrows#viaCall(II)I" "spec.CallCalleeThrows#div(II)I"

achates_tv_active_leaf "active:spec.CallCalleeThrows#viaCall(II)I:0" ["spec.CallCalleeThrows#div(II)I", "spec.CallCalleeThrows#viaCall(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallCalleeThrows#viaCall(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallCalleeThrows#viaCall(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallCalleeThrows#viaCall(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallCalleeThrows#viaCall(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallCalleeThrows#viaCall(II)I:0") "spec.CallCalleeThrows#div(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallCalleeThrows#viaCall(II)I:0") "spec.CallCalleeThrows#viaCall(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallCalleeThrows#div(II)I") (achates_tv_active% "active:spec.CallCalleeThrows#viaCall(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallCalleeThrows#viaCall(II)I") (achates_tv_active% "active:spec.CallCalleeThrows#viaCall(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#viaCall(II)I:0") (achates_tv_active% "active:spec.CallCalleeThrows#viaCall(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#viaCall(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallCalleeThrows#viaCall(II)I" (achates_tv_active% "active:spec.CallCalleeThrows#viaCall(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallCalleeThrows#viaCall(II)I" (achates_tv_active% "active:spec.CallCalleeThrows#viaCall(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallCalleeThrows#viaCall(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallCalleeThrows#viaCall(II)I"

achates_tv_route_record _root_.Ir.doc "spec.CallCalleeThrows#viaCall(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#viaCall(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#viaCall(II)I:0") "spec.CallCalleeThrows#div(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#viaCall(II)I:0") "spec.CallCalleeThrows#viaCall(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#viaCall(II)I:0") (achates_tv_active% "active:spec.CallCalleeThrows#viaCall(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#viaCall(II)I:0") "spec.CallCalleeThrows#viaCall(II)I"

achates_tv_words _root_.Ir.doc "spec.CallCalleeThrows#viaCall(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallCalleeThrows#viaLong(JJ)J"

achates_tv_activation_edge _root_.Ir.doc "spec.CallCalleeThrows#viaLong(JJ)J" "spec.CallCalleeThrows#divLong(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.CallCalleeThrows#viaLong(JJ)J" "spec.CallCalleeThrows#viaLong(JJ)J" "spec.CallCalleeThrows#divLong(JJ)J"

achates_tv_active_leaf "active:spec.CallCalleeThrows#viaLong(JJ)J:0" ["spec.CallCalleeThrows#divLong(JJ)J", "spec.CallCalleeThrows#viaLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.CallCalleeThrows#viaLong(JJ)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallCalleeThrows#viaLong(JJ)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallCalleeThrows#viaLong(JJ)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallCalleeThrows#viaLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallCalleeThrows#viaLong(JJ)J:0") "spec.CallCalleeThrows#divLong(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.CallCalleeThrows#viaLong(JJ)J:0") "spec.CallCalleeThrows#viaLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallCalleeThrows#divLong(JJ)J") (achates_tv_active% "active:spec.CallCalleeThrows#viaLong(JJ)J:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallCalleeThrows#viaLong(JJ)J") (achates_tv_active% "active:spec.CallCalleeThrows#viaLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#viaLong(JJ)J:0") (achates_tv_active% "active:spec.CallCalleeThrows#viaLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#viaLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallCalleeThrows#viaLong(JJ)J" (achates_tv_active% "active:spec.CallCalleeThrows#viaLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallCalleeThrows#viaLong(JJ)J" (achates_tv_active% "active:spec.CallCalleeThrows#viaLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.CallCalleeThrows#viaLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.CallCalleeThrows#viaLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.CallCalleeThrows#viaLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#viaLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#viaLong(JJ)J:0") "spec.CallCalleeThrows#divLong(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#viaLong(JJ)J:0") "spec.CallCalleeThrows#viaLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#viaLong(JJ)J:0") (achates_tv_active% "active:spec.CallCalleeThrows#viaLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#viaLong(JJ)J:0") "spec.CallCalleeThrows#viaLong(JJ)J"

achates_tv_words _root_.Ir.doc "spec.CallCalleeThrows#viaLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.CallCalleeThrows#viaTwo(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallCalleeThrows#viaTwo(II)I" "spec.CallCalleeThrows#viaCall(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallCalleeThrows#viaTwo(II)I" "spec.CallCalleeThrows#viaTwo(II)I" "spec.CallCalleeThrows#viaCall(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallCalleeThrows#viaTwo(II)I" "spec.CallCalleeThrows#viaCall(II)I" "spec.CallCalleeThrows#div(II)I"

achates_tv_active_leaf "active:spec.CallCalleeThrows#viaTwo(II)I:0" ["spec.CallCalleeThrows#div(II)I", "spec.CallCalleeThrows#viaCall(II)I", "spec.CallCalleeThrows#viaTwo(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallCalleeThrows#viaTwo(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallCalleeThrows#viaTwo(II)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallCalleeThrows#viaTwo(II)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallCalleeThrows#viaTwo(II)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallCalleeThrows#viaTwo(II)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallCalleeThrows#viaTwo(II)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallCalleeThrows#viaTwo(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallCalleeThrows#viaTwo(II)I:0") "spec.CallCalleeThrows#div(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallCalleeThrows#viaTwo(II)I:0") "spec.CallCalleeThrows#viaCall(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallCalleeThrows#viaTwo(II)I:0") "spec.CallCalleeThrows#viaTwo(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallCalleeThrows#div(II)I") (achates_tv_active% "active:spec.CallCalleeThrows#viaTwo(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallCalleeThrows#viaCall(II)I") (achates_tv_active% "active:spec.CallCalleeThrows#viaTwo(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallCalleeThrows#viaTwo(II)I") (achates_tv_active% "active:spec.CallCalleeThrows#viaTwo(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#viaTwo(II)I:0") (achates_tv_active% "active:spec.CallCalleeThrows#viaTwo(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#viaTwo(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallCalleeThrows#viaTwo(II)I" (achates_tv_active% "active:spec.CallCalleeThrows#viaTwo(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallCalleeThrows#viaTwo(II)I" (achates_tv_active% "active:spec.CallCalleeThrows#viaTwo(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallCalleeThrows#viaTwo(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallCalleeThrows#viaTwo(II)I"

achates_tv_route_record _root_.Ir.doc "spec.CallCalleeThrows#viaTwo(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#viaTwo(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#viaTwo(II)I:0") "spec.CallCalleeThrows#div(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#viaTwo(II)I:0") "spec.CallCalleeThrows#viaCall(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#viaTwo(II)I:0") "spec.CallCalleeThrows#viaTwo(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#viaTwo(II)I:0") (achates_tv_active% "active:spec.CallCalleeThrows#viaTwo(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallCalleeThrows#viaTwo(II)I:0") "spec.CallCalleeThrows#viaTwo(II)I"

achates_tv_words _root_.Ir.doc "spec.CallCalleeThrows#viaTwo(II)I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallCalleeThrows.deep "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.CallCalleeThrows.deep
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallCalleeThrows.deep

achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method0") _root_.spec.CallCalleeThrows.deep "scalar"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.CallCalleeThrows#deep(I)I" _root_.spec.CallCalleeThrows.deep

achates_tv_scalar_entry _root_.Ir.doc "spec.CallCalleeThrows#div(II)I" _root_.spec.CallCalleeThrows.div

achates_tv_scalar_entry _root_.Ir.doc "spec.CallCalleeThrows#divLong(JJ)J" _root_.spec.CallCalleeThrows.divLong

achates_tv_scalar_entry _root_.Ir.doc "spec.CallCalleeThrows#guarded(II)I" _root_.spec.CallCalleeThrows.guarded

achates_tv_scalar_entry _root_.Ir.doc "spec.CallCalleeThrows#viaCall(II)I" _root_.spec.CallCalleeThrows.viaCall

achates_tv_scalar_entry _root_.Ir.doc "spec.CallCalleeThrows#viaLong(JJ)J" _root_.spec.CallCalleeThrows.viaLong

achates_tv_scalar_entry _root_.Ir.doc "spec.CallCalleeThrows#viaTwo(II)I" _root_.spec.CallCalleeThrows.viaTwo

-- tv-method: "spec.CallCalleeThrows#deep(I)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,op.idiv,op.isub,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallCalleeThrows.deep.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallCalleeThrows#deep(I)I" _root_.spec.CallCalleeThrows.deep [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallCalleeThrows#div(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallCalleeThrows.div.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallCalleeThrows#div(II)I" _root_.spec.CallCalleeThrows.div [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallCalleeThrows#divLong(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.CallCalleeThrows.divLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallCalleeThrows#divLong(JJ)J" _root_.spec.CallCalleeThrows.divLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallCalleeThrows#guarded(II)I"
-- tv-kinds: call.static,cond.cmp,expr.const,expr.load,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallCalleeThrows.guarded.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallCalleeThrows#guarded(II)I" _root_.spec.CallCalleeThrows.guarded [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallCalleeThrows#viaCall(II)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallCalleeThrows.viaCall.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallCalleeThrows#viaCall(II)I" _root_.spec.CallCalleeThrows.viaCall [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallCalleeThrows#viaLong(JJ)J"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.lsub,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.CallCalleeThrows.viaLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallCalleeThrows#viaLong(JJ)J" _root_.spec.CallCalleeThrows.viaLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallCalleeThrows#viaTwo(II)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallCalleeThrows.viaTwo.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallCalleeThrows#viaTwo(II)I" _root_.spec.CallCalleeThrows.viaTwo [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
