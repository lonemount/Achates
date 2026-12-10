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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowExnCtorDropKt#plainByte(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowExnCtorDropKt#takeBool(Z)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowExnCtorDropKt#takeByte(B)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowExnCtorDropKt#plainByte(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowExnCtorDropKt#takeBool(Z)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowExnCtorDropKt#takeByte(B)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I" "spec.CallNarrowExnCtorDropKt#takeBool(Z)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I" "spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I" "spec.CallNarrowExnCtorDropKt#takeBool(Z)I"

achates_tv_active_leaf "active:spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I:0" ["spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I", "spec.CallNarrowExnCtorDropKt#takeBool(Z)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I:0") "spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I:0") "spec.CallNarrowExnCtorDropKt#takeBool(Z)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#takeBool(Z)I") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I:0") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I" (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I" (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#takeBool(Z)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I:0") "spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I:0") "spec.CallNarrowExnCtorDropKt#takeBool(Z)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I:0") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I:0") "spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I" "spec.CallNarrowExnCtorDropKt#takeByte(B)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I" "spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I" "spec.CallNarrowExnCtorDropKt#takeByte(B)I"

achates_tv_active_leaf "active:spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I:0" ["spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I", "spec.CallNarrowExnCtorDropKt#takeByte(B)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I:0") "spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I:0") "spec.CallNarrowExnCtorDropKt#takeByte(B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#takeByte(B)I") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I:0") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I" (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I" (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#takeByte(B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I:0") "spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I:0") "spec.CallNarrowExnCtorDropKt#takeByte(B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I:0") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I:0") "spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#plainByte(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#plainByte(I)I" "spec.CallNarrowExnCtorDropKt#takeByte(B)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#plainByte(I)I" "spec.CallNarrowExnCtorDropKt#plainByte(I)I" "spec.CallNarrowExnCtorDropKt#takeByte(B)I"

achates_tv_active_leaf "active:spec.CallNarrowExnCtorDropKt#plainByte(I)I:0" ["spec.CallNarrowExnCtorDropKt#plainByte(I)I", "spec.CallNarrowExnCtorDropKt#takeByte(B)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#plainByte(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#plainByte(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#plainByte(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#plainByte(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#plainByte(I)I:0") "spec.CallNarrowExnCtorDropKt#plainByte(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#plainByte(I)I:0") "spec.CallNarrowExnCtorDropKt#takeByte(B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#plainByte(I)I") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#plainByte(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#takeByte(B)I") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#plainByte(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#plainByte(I)I:0") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#plainByte(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#plainByte(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#plainByte(I)I" (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#plainByte(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#plainByte(I)I" (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#plainByte(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#plainByte(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#plainByte(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#plainByte(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#plainByte(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#plainByte(I)I:0") "spec.CallNarrowExnCtorDropKt#plainByte(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#plainByte(I)I:0") "spec.CallNarrowExnCtorDropKt#takeByte(B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#plainByte(I)I:0") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#plainByte(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#plainByte(I)I:0") "spec.CallNarrowExnCtorDropKt#plainByte(I)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#plainByte(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#takeBool(Z)I"

achates_tv_active_leaf "active:spec.CallNarrowExnCtorDropKt#takeBool(Z)I:0" ["spec.CallNarrowExnCtorDropKt#takeBool(Z)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#takeBool(Z)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#takeBool(Z)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#takeBool(Z)I:0") "spec.CallNarrowExnCtorDropKt#takeBool(Z)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#takeBool(Z)I") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#takeBool(Z)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#takeBool(Z)I:0") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#takeBool(Z)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#takeBool(Z)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#takeBool(Z)I" (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#takeBool(Z)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#takeBool(Z)I" (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#takeBool(Z)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#takeBool(Z)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#takeBool(Z)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#takeBool(Z)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#takeBool(Z)I:0") "spec.CallNarrowExnCtorDropKt#takeBool(Z)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#takeBool(Z)I:0") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#takeBool(Z)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#takeBool(Z)I:0") "spec.CallNarrowExnCtorDropKt#takeBool(Z)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#takeBool(Z)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#takeByte(B)I"

achates_tv_active_leaf "active:spec.CallNarrowExnCtorDropKt#takeByte(B)I:0" ["spec.CallNarrowExnCtorDropKt#takeByte(B)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#takeByte(B)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#takeByte(B)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#takeByte(B)I:0") "spec.CallNarrowExnCtorDropKt#takeByte(B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#takeByte(B)I") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#takeByte(B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#takeByte(B)I:0") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#takeByte(B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#takeByte(B)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#takeByte(B)I" (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#takeByte(B)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#takeByte(B)I" (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#takeByte(B)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#takeByte(B)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#takeByte(B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#takeByte(B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#takeByte(B)I:0") "spec.CallNarrowExnCtorDropKt#takeByte(B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#takeByte(B)I:0") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#takeByte(B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowExnCtorDropKt#takeByte(B)I:0") "spec.CallNarrowExnCtorDropKt#takeByte(B)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#takeByte(B)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I" _root_.spec.CallNarrowExnCtorDropKt.modeledDropThenBool

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I" _root_.spec.CallNarrowExnCtorDropKt.modeledDropThenByte

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#plainByte(I)I" _root_.spec.CallNarrowExnCtorDropKt.plainByte

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#takeBool(Z)I" _root_.spec.CallNarrowExnCtorDropKt.takeBool

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#takeByte(B)I" _root_.spec.CallNarrowExnCtorDropKt.takeByte

-- tv-method: "spec.CallNarrowExnCtorDropKt#takeBool(Z)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.CallNarrowExnCtorDropKt.takeBool.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#takeBool(Z)I" _root_.spec.CallNarrowExnCtorDropKt.takeBool [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I"
-- tv-kinds: call.static,cond.cmp,expr.const,expr.load,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallNarrowExnCtorDropKt.modeledDropThenBool.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#modeledDropThenBool(I)I" _root_.spec.CallNarrowExnCtorDropKt.modeledDropThenBool [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallNarrowExnCtorDropKt#takeByte(B)I"
-- tv-kinds: expr.conv,expr.load,op.ofByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.CallNarrowExnCtorDropKt.takeByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#takeByte(B)I" _root_.spec.CallNarrowExnCtorDropKt.takeByte [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I"
-- tv-kinds: call.static,expr.conv,expr.load,op.i2b,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallNarrowExnCtorDropKt.modeledDropThenByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#modeledDropThenByte(I)I" _root_.spec.CallNarrowExnCtorDropKt.modeledDropThenByte [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallNarrowExnCtorDropKt#plainByte(I)I"
-- tv-kinds: call.static,expr.conv,expr.load,op.i2b,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallNarrowExnCtorDropKt.plainByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowExnCtorDropKt#plainByte(I)I" _root_.spec.CallNarrowExnCtorDropKt.plainByte [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
