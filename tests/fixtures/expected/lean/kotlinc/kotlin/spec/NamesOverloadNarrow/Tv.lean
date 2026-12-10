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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadNarrowKt#callAll(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadNarrowKt#callG(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadNarrowKt#callPack(BSC)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadNarrowKt#f(B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadNarrowKt#f(C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadNarrowKt#f(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadNarrowKt#f(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadNarrowKt#f(S)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadNarrowKt#f(Z)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadNarrowKt#g(BI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadNarrowKt#g(IB)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadNarrowKt#pack(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadNarrowKt#pack(C)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadNarrowKt#pack(S)S"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadNarrowKt#callAll(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadNarrowKt#callG(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadNarrowKt#callPack(BSC)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadNarrowKt#f(B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadNarrowKt#f(C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadNarrowKt#f(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadNarrowKt#f(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadNarrowKt#f(S)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadNarrowKt#f(Z)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadNarrowKt#g(BI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadNarrowKt#g(IB)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadNarrowKt#pack(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadNarrowKt#pack(C)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadNarrowKt#pack(S)S"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadNarrowKt#callAll(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadNarrowKt#callAll(I)I" "spec.NamesOverloadNarrowKt#f(B)I"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadNarrowKt#callAll(I)I" "spec.NamesOverloadNarrowKt#callAll(I)I" "spec.NamesOverloadNarrowKt#f(B)I"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadNarrowKt#callAll(I)I" "spec.NamesOverloadNarrowKt#f(C)I"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadNarrowKt#callAll(I)I" "spec.NamesOverloadNarrowKt#callAll(I)I" "spec.NamesOverloadNarrowKt#f(C)I"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadNarrowKt#callAll(I)I" "spec.NamesOverloadNarrowKt#f(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadNarrowKt#callAll(I)I" "spec.NamesOverloadNarrowKt#callAll(I)I" "spec.NamesOverloadNarrowKt#f(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadNarrowKt#callAll(I)I" "spec.NamesOverloadNarrowKt#f(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadNarrowKt#callAll(I)I" "spec.NamesOverloadNarrowKt#callAll(I)I" "spec.NamesOverloadNarrowKt#f(J)I"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadNarrowKt#callAll(I)I" "spec.NamesOverloadNarrowKt#f(S)I"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadNarrowKt#callAll(I)I" "spec.NamesOverloadNarrowKt#callAll(I)I" "spec.NamesOverloadNarrowKt#f(S)I"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadNarrowKt#callAll(I)I" "spec.NamesOverloadNarrowKt#f(Z)I"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadNarrowKt#callAll(I)I" "spec.NamesOverloadNarrowKt#callAll(I)I" "spec.NamesOverloadNarrowKt#f(Z)I"

achates_tv_active_leaf "active:spec.NamesOverloadNarrowKt#callAll(I)I:0" ["spec.NamesOverloadNarrowKt#callAll(I)I", "spec.NamesOverloadNarrowKt#f(B)I", "spec.NamesOverloadNarrowKt#f(C)I", "spec.NamesOverloadNarrowKt#f(I)I", "spec.NamesOverloadNarrowKt#f(J)I", "spec.NamesOverloadNarrowKt#f(S)I", "spec.NamesOverloadNarrowKt#f(Z)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0") 2

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0") 3

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0") 4

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0") 5

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0") 6

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0") 4 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0") 6 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0") 0 4

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0") 4 4

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0") 0 8

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0") "spec.NamesOverloadNarrowKt#callAll(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0") "spec.NamesOverloadNarrowKt#f(B)I"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0") "spec.NamesOverloadNarrowKt#f(C)I"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0") "spec.NamesOverloadNarrowKt#f(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0") "spec.NamesOverloadNarrowKt#f(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0") "spec.NamesOverloadNarrowKt#f(S)I"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0") "spec.NamesOverloadNarrowKt#f(Z)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrowKt#callAll(I)I") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(B)I") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(C)I") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(I)I") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(J)I") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(S)I") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(Z)I") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadNarrowKt#callAll(I)I" (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadNarrowKt#callAll(I)I" (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadNarrowKt#callAll(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadNarrowKt#callAll(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadNarrowKt#callAll(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(B)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(C)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(J)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(S)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(Z)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0") "spec.NamesOverloadNarrowKt#callAll(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0") "spec.NamesOverloadNarrowKt#f(B)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0") "spec.NamesOverloadNarrowKt#f(C)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0") "spec.NamesOverloadNarrowKt#f(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0") "spec.NamesOverloadNarrowKt#f(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0") "spec.NamesOverloadNarrowKt#f(S)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0") "spec.NamesOverloadNarrowKt#f(Z)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callAll(I)I:0") "spec.NamesOverloadNarrowKt#callAll(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadNarrowKt#callAll(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadNarrowKt#callG(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadNarrowKt#callG(I)I" "spec.NamesOverloadNarrowKt#g(BI)I"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadNarrowKt#callG(I)I" "spec.NamesOverloadNarrowKt#callG(I)I" "spec.NamesOverloadNarrowKt#g(BI)I"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadNarrowKt#callG(I)I" "spec.NamesOverloadNarrowKt#g(IB)I"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadNarrowKt#callG(I)I" "spec.NamesOverloadNarrowKt#callG(I)I" "spec.NamesOverloadNarrowKt#g(IB)I"

achates_tv_active_leaf "active:spec.NamesOverloadNarrowKt#callG(I)I:0" ["spec.NamesOverloadNarrowKt#callG(I)I", "spec.NamesOverloadNarrowKt#g(BI)I", "spec.NamesOverloadNarrowKt#g(IB)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callG(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callG(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callG(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callG(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callG(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callG(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callG(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callG(I)I:0") "spec.NamesOverloadNarrowKt#callG(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callG(I)I:0") "spec.NamesOverloadNarrowKt#g(BI)I"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callG(I)I:0") "spec.NamesOverloadNarrowKt#g(IB)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrowKt#callG(I)I") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callG(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrowKt#g(BI)I") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callG(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrowKt#g(IB)I") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callG(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callG(I)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callG(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callG(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadNarrowKt#callG(I)I" (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callG(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadNarrowKt#callG(I)I" (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callG(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadNarrowKt#callG(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadNarrowKt#callG(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadNarrowKt#callG(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadNarrowKt#g(BI)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadNarrowKt#g(IB)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callG(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callG(I)I:0") "spec.NamesOverloadNarrowKt#callG(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callG(I)I:0") "spec.NamesOverloadNarrowKt#g(BI)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callG(I)I:0") "spec.NamesOverloadNarrowKt#g(IB)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callG(I)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callG(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callG(I)I:0") "spec.NamesOverloadNarrowKt#callG(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadNarrowKt#callG(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadNarrowKt#callPack(BSC)I"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadNarrowKt#callPack(BSC)I" "spec.NamesOverloadNarrowKt#pack(B)B"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadNarrowKt#callPack(BSC)I" "spec.NamesOverloadNarrowKt#callPack(BSC)I" "spec.NamesOverloadNarrowKt#pack(B)B"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadNarrowKt#callPack(BSC)I" "spec.NamesOverloadNarrowKt#pack(C)C"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadNarrowKt#callPack(BSC)I" "spec.NamesOverloadNarrowKt#callPack(BSC)I" "spec.NamesOverloadNarrowKt#pack(C)C"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadNarrowKt#callPack(BSC)I" "spec.NamesOverloadNarrowKt#pack(S)S"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadNarrowKt#callPack(BSC)I" "spec.NamesOverloadNarrowKt#callPack(BSC)I" "spec.NamesOverloadNarrowKt#pack(S)S"

achates_tv_active_leaf "active:spec.NamesOverloadNarrowKt#callPack(BSC)I:0" ["spec.NamesOverloadNarrowKt#callPack(BSC)I", "spec.NamesOverloadNarrowKt#pack(B)B", "spec.NamesOverloadNarrowKt#pack(C)C", "spec.NamesOverloadNarrowKt#pack(S)S"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callPack(BSC)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callPack(BSC)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callPack(BSC)I:0") 2

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callPack(BSC)I:0") 3

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callPack(BSC)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callPack(BSC)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callPack(BSC)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callPack(BSC)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callPack(BSC)I:0") "spec.NamesOverloadNarrowKt#callPack(BSC)I"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callPack(BSC)I:0") "spec.NamesOverloadNarrowKt#pack(B)B"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callPack(BSC)I:0") "spec.NamesOverloadNarrowKt#pack(C)C"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callPack(BSC)I:0") "spec.NamesOverloadNarrowKt#pack(S)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrowKt#callPack(BSC)I") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callPack(BSC)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrowKt#pack(B)B") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callPack(BSC)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrowKt#pack(C)C") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callPack(BSC)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrowKt#pack(S)S") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callPack(BSC)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callPack(BSC)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callPack(BSC)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callPack(BSC)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadNarrowKt#callPack(BSC)I" (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callPack(BSC)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadNarrowKt#callPack(BSC)I" (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callPack(BSC)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadNarrowKt#callPack(BSC)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadNarrowKt#callPack(BSC)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadNarrowKt#callPack(BSC)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadNarrowKt#pack(B)B"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadNarrowKt#pack(C)C"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadNarrowKt#pack(S)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callPack(BSC)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callPack(BSC)I:0") "spec.NamesOverloadNarrowKt#callPack(BSC)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callPack(BSC)I:0") "spec.NamesOverloadNarrowKt#pack(B)B"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callPack(BSC)I:0") "spec.NamesOverloadNarrowKt#pack(C)C"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callPack(BSC)I:0") "spec.NamesOverloadNarrowKt#pack(S)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callPack(BSC)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callPack(BSC)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#callPack(BSC)I:0") "spec.NamesOverloadNarrowKt#callPack(BSC)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadNarrowKt#callPack(BSC)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(B)I"

achates_tv_active_leaf "active:spec.NamesOverloadNarrowKt#f(B)I:0" ["spec.NamesOverloadNarrowKt#f(B)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(B)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(B)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(B)I:0") "spec.NamesOverloadNarrowKt#f(B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(B)I") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(B)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(B)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(B)I" (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(B)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(B)I" (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(B)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(B)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(B)I:0") "spec.NamesOverloadNarrowKt#f(B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(B)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(B)I:0") "spec.NamesOverloadNarrowKt#f(B)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(B)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(C)I"

achates_tv_active_leaf "active:spec.NamesOverloadNarrowKt#f(C)I:0" ["spec.NamesOverloadNarrowKt#f(C)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(C)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(C)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(C)I:0") "spec.NamesOverloadNarrowKt#f(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(C)I") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(C)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(C)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(C)I" (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(C)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(C)I" (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(C)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(C)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(C)I:0") "spec.NamesOverloadNarrowKt#f(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(C)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(C)I:0") "spec.NamesOverloadNarrowKt#f(C)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(C)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(I)I"

achates_tv_active_leaf "active:spec.NamesOverloadNarrowKt#f(I)I:0" ["spec.NamesOverloadNarrowKt#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(I)I:0") "spec.NamesOverloadNarrowKt#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(I)I") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(I)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(I)I" (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(I)I" (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(I)I:0") "spec.NamesOverloadNarrowKt#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(I)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(I)I:0") "spec.NamesOverloadNarrowKt#f(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(J)I"

achates_tv_active_leaf "active:spec.NamesOverloadNarrowKt#f(J)I:0" ["spec.NamesOverloadNarrowKt#f(J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(J)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(J)I:0") "spec.NamesOverloadNarrowKt#f(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(J)I") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(J)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(J)I" (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(J)I" (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(J)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(J)I:0") "spec.NamesOverloadNarrowKt#f(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(J)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(J)I:0") "spec.NamesOverloadNarrowKt#f(J)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(J)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(S)I"

achates_tv_active_leaf "active:spec.NamesOverloadNarrowKt#f(S)I:0" ["spec.NamesOverloadNarrowKt#f(S)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(S)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(S)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(S)I:0") "spec.NamesOverloadNarrowKt#f(S)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(S)I") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(S)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(S)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(S)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(S)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(S)I" (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(S)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(S)I" (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(S)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(S)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(S)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(S)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(S)I:0") "spec.NamesOverloadNarrowKt#f(S)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(S)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(S)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(S)I:0") "spec.NamesOverloadNarrowKt#f(S)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(S)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(Z)I"

achates_tv_active_leaf "active:spec.NamesOverloadNarrowKt#f(Z)I:0" ["spec.NamesOverloadNarrowKt#f(Z)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(Z)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(Z)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(Z)I:0") "spec.NamesOverloadNarrowKt#f(Z)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(Z)I") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(Z)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(Z)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(Z)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(Z)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(Z)I" (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(Z)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(Z)I" (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(Z)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(Z)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(Z)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(Z)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(Z)I:0") "spec.NamesOverloadNarrowKt#f(Z)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(Z)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(Z)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#f(Z)I:0") "spec.NamesOverloadNarrowKt#f(Z)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(Z)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadNarrowKt#g(BI)I"

achates_tv_active_leaf "active:spec.NamesOverloadNarrowKt#g(BI)I:0" ["spec.NamesOverloadNarrowKt#g(BI)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrowKt#g(BI)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadNarrowKt#g(BI)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrowKt#g(BI)I:0") "spec.NamesOverloadNarrowKt#g(BI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrowKt#g(BI)I") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#g(BI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#g(BI)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#g(BI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#g(BI)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadNarrowKt#g(BI)I" (achates_tv_active% "active:spec.NamesOverloadNarrowKt#g(BI)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadNarrowKt#g(BI)I" (achates_tv_active% "active:spec.NamesOverloadNarrowKt#g(BI)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadNarrowKt#g(BI)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadNarrowKt#g(BI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#g(BI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#g(BI)I:0") "spec.NamesOverloadNarrowKt#g(BI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#g(BI)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#g(BI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#g(BI)I:0") "spec.NamesOverloadNarrowKt#g(BI)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadNarrowKt#g(BI)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadNarrowKt#g(IB)I"

achates_tv_active_leaf "active:spec.NamesOverloadNarrowKt#g(IB)I:0" ["spec.NamesOverloadNarrowKt#g(IB)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrowKt#g(IB)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadNarrowKt#g(IB)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrowKt#g(IB)I:0") "spec.NamesOverloadNarrowKt#g(IB)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrowKt#g(IB)I") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#g(IB)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#g(IB)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#g(IB)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#g(IB)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadNarrowKt#g(IB)I" (achates_tv_active% "active:spec.NamesOverloadNarrowKt#g(IB)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadNarrowKt#g(IB)I" (achates_tv_active% "active:spec.NamesOverloadNarrowKt#g(IB)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadNarrowKt#g(IB)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadNarrowKt#g(IB)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#g(IB)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#g(IB)I:0") "spec.NamesOverloadNarrowKt#g(IB)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#g(IB)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#g(IB)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#g(IB)I:0") "spec.NamesOverloadNarrowKt#g(IB)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadNarrowKt#g(IB)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadNarrowKt#pack(B)B"

achates_tv_active_leaf "active:spec.NamesOverloadNarrowKt#pack(B)B:0" ["spec.NamesOverloadNarrowKt#pack(B)B"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(B)B:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(B)B:0") "spec.NamesOverloadNarrowKt#pack(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrowKt#pack(B)B") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(B)B:0") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(B)B:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadNarrowKt#pack(B)B" (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadNarrowKt#pack(B)B" (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(B)B:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadNarrowKt#pack(B)B"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadNarrowKt#pack(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(B)B:0") "spec.NamesOverloadNarrowKt#pack(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(B)B:0") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(B)B:0") "spec.NamesOverloadNarrowKt#pack(B)B"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadNarrowKt#pack(B)B"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadNarrowKt#pack(C)C"

achates_tv_active_leaf "active:spec.NamesOverloadNarrowKt#pack(C)C:0" ["spec.NamesOverloadNarrowKt#pack(C)C"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(C)C:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(C)C:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(C)C:0") "spec.NamesOverloadNarrowKt#pack(C)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrowKt#pack(C)C") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(C)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(C)C:0") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(C)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(C)C:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadNarrowKt#pack(C)C" (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(C)C:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadNarrowKt#pack(C)C" (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(C)C:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadNarrowKt#pack(C)C"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadNarrowKt#pack(C)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(C)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(C)C:0") "spec.NamesOverloadNarrowKt#pack(C)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(C)C:0") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(C)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(C)C:0") "spec.NamesOverloadNarrowKt#pack(C)C"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadNarrowKt#pack(C)C"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadNarrowKt#pack(S)S"

achates_tv_active_leaf "active:spec.NamesOverloadNarrowKt#pack(S)S:0" ["spec.NamesOverloadNarrowKt#pack(S)S"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(S)S:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(S)S:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(S)S:0") "spec.NamesOverloadNarrowKt#pack(S)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrowKt#pack(S)S") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(S)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(S)S:0") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(S)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(S)S:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadNarrowKt#pack(S)S" (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(S)S:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadNarrowKt#pack(S)S" (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(S)S:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadNarrowKt#pack(S)S"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadNarrowKt#pack(S)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(S)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(S)S:0") "spec.NamesOverloadNarrowKt#pack(S)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(S)S:0") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(S)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrowKt#pack(S)S:0") "spec.NamesOverloadNarrowKt#pack(S)S"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadNarrowKt#pack(S)S"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadNarrowKt#callAll(I)I" _root_.spec.NamesOverloadNarrowKt.callAll

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadNarrowKt#callG(I)I" _root_.spec.NamesOverloadNarrowKt.callG

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadNarrowKt#callPack(BSC)I" _root_.spec.NamesOverloadNarrowKt.callPack

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(B)I" _root_.spec.NamesOverloadNarrowKt.f_B_I

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(C)I" _root_.spec.NamesOverloadNarrowKt.f_C_I

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(I)I" _root_.spec.NamesOverloadNarrowKt.f_I_I

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(J)I" _root_.spec.NamesOverloadNarrowKt.f_J_I

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(S)I" _root_.spec.NamesOverloadNarrowKt.f_S_I

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(Z)I" _root_.spec.NamesOverloadNarrowKt.f_Z_I

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadNarrowKt#g(BI)I" _root_.spec.NamesOverloadNarrowKt.g_BI_I

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadNarrowKt#g(IB)I" _root_.spec.NamesOverloadNarrowKt.g_IB_I

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadNarrowKt#pack(B)B" _root_.spec.NamesOverloadNarrowKt.pack_B_B

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadNarrowKt#pack(C)C" _root_.spec.NamesOverloadNarrowKt.pack_C_C

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadNarrowKt#pack(S)S" _root_.spec.NamesOverloadNarrowKt.pack_S_S

-- tv-method: "spec.NamesOverloadNarrowKt#f(J)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.l2i,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.NamesOverloadNarrowKt.f_J_I.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(J)I" _root_.spec.NamesOverloadNarrowKt.f_J_I [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadNarrowKt#f(Z)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.NamesOverloadNarrowKt.f_Z_I.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(Z)I" _root_.spec.NamesOverloadNarrowKt.f_Z_I [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadNarrowKt#f(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesOverloadNarrowKt.f_I_I.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(I)I" _root_.spec.NamesOverloadNarrowKt.f_I_I [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadNarrowKt#f(S)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.ofShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem spec.NamesOverloadNarrowKt.f_S_I.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(S)I" _root_.spec.NamesOverloadNarrowKt.f_S_I [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadNarrowKt#f(C)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.ofChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem spec.NamesOverloadNarrowKt.f_C_I.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(C)I" _root_.spec.NamesOverloadNarrowKt.f_C_I [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadNarrowKt#f(B)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.ofByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.NamesOverloadNarrowKt.f_B_I.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadNarrowKt#f(B)I" _root_.spec.NamesOverloadNarrowKt.f_B_I [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadNarrowKt#callAll(I)I"
-- tv-kinds: call.static,cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.i2c,op.i2l,op.i2s,op.iadd,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesOverloadNarrowKt.callAll.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadNarrowKt#callAll(I)I" _root_.spec.NamesOverloadNarrowKt.callAll [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadNarrowKt#g(BI)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.imul,op.ofByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.NamesOverloadNarrowKt.g_BI_I.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadNarrowKt#g(BI)I" _root_.spec.NamesOverloadNarrowKt.g_BI_I [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadNarrowKt#g(IB)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.isub,op.ofByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.NamesOverloadNarrowKt.g_IB_I.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadNarrowKt#g(IB)I" _root_.spec.NamesOverloadNarrowKt.g_IB_I [] [(.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadNarrowKt#callG(I)I"
-- tv-kinds: call.static,expr.binop,expr.conv,expr.load,op.i2b,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesOverloadNarrowKt.callG.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadNarrowKt#callG(I)I" _root_.spec.NamesOverloadNarrowKt.callG [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadNarrowKt#pack(S)S"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iadd,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem spec.NamesOverloadNarrowKt.pack_S_S.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadNarrowKt#pack(S)S" _root_.spec.NamesOverloadNarrowKt.pack_S_S [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadNarrowKt#pack(C)C"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,op.ofChar,op.toChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem spec.NamesOverloadNarrowKt.pack_C_C.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadNarrowKt#pack(C)C" _root_.spec.NamesOverloadNarrowKt.pack_C_C [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadNarrowKt#pack(B)B"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.NamesOverloadNarrowKt.pack_B_B.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadNarrowKt#pack(B)B" _root_.spec.NamesOverloadNarrowKt.pack_B_B [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadNarrowKt#callPack(BSC)I"
-- tv-kinds: call.static,expr.binop,expr.conv,expr.load,op.iadd,op.ofByte,op.ofChar,op.ofShort,place.local,stmt.assign,stmt.return,type.B,type.C,type.I,type.S
-- tv-covered: yes
theorem spec.NamesOverloadNarrowKt.callPack.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadNarrowKt#callPack(BSC)I" _root_.spec.NamesOverloadNarrowKt.callPack [] [(.inRange 0), (.inRange 1), (.inRange 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
