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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadNarrow#callAll(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadNarrow#callG(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadNarrow#callPack(BSC)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadNarrow#f(B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadNarrow#f(C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadNarrow#f(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadNarrow#f(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadNarrow#f(S)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadNarrow#f(Z)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadNarrow#g(BI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadNarrow#g(IB)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadNarrow#pack(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadNarrow#pack(C)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadNarrow#pack(S)S"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadNarrow#callAll(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadNarrow#callG(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadNarrow#callPack(BSC)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadNarrow#f(B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadNarrow#f(C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadNarrow#f(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadNarrow#f(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadNarrow#f(S)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadNarrow#f(Z)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadNarrow#g(BI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadNarrow#g(IB)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadNarrow#pack(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadNarrow#pack(C)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadNarrow#pack(S)S"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadNarrow#callAll(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadNarrow#callAll(I)I" "spec.NamesOverloadNarrow#f(B)I"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadNarrow#callAll(I)I" "spec.NamesOverloadNarrow#callAll(I)I" "spec.NamesOverloadNarrow#f(B)I"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadNarrow#callAll(I)I" "spec.NamesOverloadNarrow#f(C)I"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadNarrow#callAll(I)I" "spec.NamesOverloadNarrow#callAll(I)I" "spec.NamesOverloadNarrow#f(C)I"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadNarrow#callAll(I)I" "spec.NamesOverloadNarrow#f(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadNarrow#callAll(I)I" "spec.NamesOverloadNarrow#callAll(I)I" "spec.NamesOverloadNarrow#f(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadNarrow#callAll(I)I" "spec.NamesOverloadNarrow#f(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadNarrow#callAll(I)I" "spec.NamesOverloadNarrow#callAll(I)I" "spec.NamesOverloadNarrow#f(J)I"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadNarrow#callAll(I)I" "spec.NamesOverloadNarrow#f(S)I"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadNarrow#callAll(I)I" "spec.NamesOverloadNarrow#callAll(I)I" "spec.NamesOverloadNarrow#f(S)I"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadNarrow#callAll(I)I" "spec.NamesOverloadNarrow#f(Z)I"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadNarrow#callAll(I)I" "spec.NamesOverloadNarrow#callAll(I)I" "spec.NamesOverloadNarrow#f(Z)I"

achates_tv_active_leaf "active:spec.NamesOverloadNarrow#callAll(I)I:0" ["spec.NamesOverloadNarrow#callAll(I)I", "spec.NamesOverloadNarrow#f(B)I", "spec.NamesOverloadNarrow#f(C)I", "spec.NamesOverloadNarrow#f(I)I", "spec.NamesOverloadNarrow#f(J)I", "spec.NamesOverloadNarrow#f(S)I", "spec.NamesOverloadNarrow#f(Z)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0") 2

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0") 3

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0") 4

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0") 5

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0") 6

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0") 4 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0") 6 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0") 0 4

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0") 4 4

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0") 0 8

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0") "spec.NamesOverloadNarrow#callAll(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0") "spec.NamesOverloadNarrow#f(B)I"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0") "spec.NamesOverloadNarrow#f(C)I"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0") "spec.NamesOverloadNarrow#f(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0") "spec.NamesOverloadNarrow#f(J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0") "spec.NamesOverloadNarrow#f(S)I"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0") "spec.NamesOverloadNarrow#f(Z)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrow#callAll(I)I") (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrow#f(B)I") (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrow#f(C)I") (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrow#f(I)I") (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrow#f(J)I") (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrow#f(S)I") (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrow#f(Z)I") (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadNarrow#callAll(I)I" (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadNarrow#callAll(I)I" (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadNarrow#callAll(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadNarrow#callAll(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadNarrow#callAll(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadNarrow#f(B)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadNarrow#f(C)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadNarrow#f(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadNarrow#f(J)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadNarrow#f(S)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadNarrow#f(Z)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0") "spec.NamesOverloadNarrow#callAll(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0") "spec.NamesOverloadNarrow#f(B)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0") "spec.NamesOverloadNarrow#f(C)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0") "spec.NamesOverloadNarrow#f(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0") "spec.NamesOverloadNarrow#f(J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0") "spec.NamesOverloadNarrow#f(S)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0") "spec.NamesOverloadNarrow#f(Z)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#callAll(I)I:0") "spec.NamesOverloadNarrow#callAll(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadNarrow#callAll(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadNarrow#callG(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadNarrow#callG(I)I" "spec.NamesOverloadNarrow#g(BI)I"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadNarrow#callG(I)I" "spec.NamesOverloadNarrow#callG(I)I" "spec.NamesOverloadNarrow#g(BI)I"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadNarrow#callG(I)I" "spec.NamesOverloadNarrow#g(IB)I"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadNarrow#callG(I)I" "spec.NamesOverloadNarrow#callG(I)I" "spec.NamesOverloadNarrow#g(IB)I"

achates_tv_active_leaf "active:spec.NamesOverloadNarrow#callG(I)I:0" ["spec.NamesOverloadNarrow#callG(I)I", "spec.NamesOverloadNarrow#g(BI)I", "spec.NamesOverloadNarrow#g(IB)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrow#callG(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrow#callG(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrow#callG(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadNarrow#callG(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadNarrow#callG(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadNarrow#callG(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadNarrow#callG(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrow#callG(I)I:0") "spec.NamesOverloadNarrow#callG(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrow#callG(I)I:0") "spec.NamesOverloadNarrow#g(BI)I"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrow#callG(I)I:0") "spec.NamesOverloadNarrow#g(IB)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrow#callG(I)I") (achates_tv_active% "active:spec.NamesOverloadNarrow#callG(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrow#g(BI)I") (achates_tv_active% "active:spec.NamesOverloadNarrow#callG(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrow#g(IB)I") (achates_tv_active% "active:spec.NamesOverloadNarrow#callG(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#callG(I)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrow#callG(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#callG(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadNarrow#callG(I)I" (achates_tv_active% "active:spec.NamesOverloadNarrow#callG(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadNarrow#callG(I)I" (achates_tv_active% "active:spec.NamesOverloadNarrow#callG(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadNarrow#callG(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadNarrow#callG(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadNarrow#callG(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadNarrow#g(BI)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadNarrow#g(IB)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#callG(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#callG(I)I:0") "spec.NamesOverloadNarrow#callG(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#callG(I)I:0") "spec.NamesOverloadNarrow#g(BI)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#callG(I)I:0") "spec.NamesOverloadNarrow#g(IB)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#callG(I)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrow#callG(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#callG(I)I:0") "spec.NamesOverloadNarrow#callG(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadNarrow#callG(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadNarrow#callPack(BSC)I"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadNarrow#callPack(BSC)I" "spec.NamesOverloadNarrow#pack(B)B"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadNarrow#callPack(BSC)I" "spec.NamesOverloadNarrow#callPack(BSC)I" "spec.NamesOverloadNarrow#pack(B)B"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadNarrow#callPack(BSC)I" "spec.NamesOverloadNarrow#pack(C)C"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadNarrow#callPack(BSC)I" "spec.NamesOverloadNarrow#callPack(BSC)I" "spec.NamesOverloadNarrow#pack(C)C"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadNarrow#callPack(BSC)I" "spec.NamesOverloadNarrow#pack(S)S"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadNarrow#callPack(BSC)I" "spec.NamesOverloadNarrow#callPack(BSC)I" "spec.NamesOverloadNarrow#pack(S)S"

achates_tv_active_leaf "active:spec.NamesOverloadNarrow#callPack(BSC)I:0" ["spec.NamesOverloadNarrow#callPack(BSC)I", "spec.NamesOverloadNarrow#pack(B)B", "spec.NamesOverloadNarrow#pack(C)C", "spec.NamesOverloadNarrow#pack(S)S"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrow#callPack(BSC)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrow#callPack(BSC)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrow#callPack(BSC)I:0") 2

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrow#callPack(BSC)I:0") 3

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadNarrow#callPack(BSC)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadNarrow#callPack(BSC)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadNarrow#callPack(BSC)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadNarrow#callPack(BSC)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrow#callPack(BSC)I:0") "spec.NamesOverloadNarrow#callPack(BSC)I"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrow#callPack(BSC)I:0") "spec.NamesOverloadNarrow#pack(B)B"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrow#callPack(BSC)I:0") "spec.NamesOverloadNarrow#pack(C)C"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrow#callPack(BSC)I:0") "spec.NamesOverloadNarrow#pack(S)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrow#callPack(BSC)I") (achates_tv_active% "active:spec.NamesOverloadNarrow#callPack(BSC)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrow#pack(B)B") (achates_tv_active% "active:spec.NamesOverloadNarrow#callPack(BSC)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrow#pack(C)C") (achates_tv_active% "active:spec.NamesOverloadNarrow#callPack(BSC)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrow#pack(S)S") (achates_tv_active% "active:spec.NamesOverloadNarrow#callPack(BSC)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#callPack(BSC)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrow#callPack(BSC)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#callPack(BSC)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadNarrow#callPack(BSC)I" (achates_tv_active% "active:spec.NamesOverloadNarrow#callPack(BSC)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadNarrow#callPack(BSC)I" (achates_tv_active% "active:spec.NamesOverloadNarrow#callPack(BSC)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadNarrow#callPack(BSC)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadNarrow#callPack(BSC)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadNarrow#callPack(BSC)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadNarrow#pack(B)B"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadNarrow#pack(C)C"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadNarrow#pack(S)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#callPack(BSC)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#callPack(BSC)I:0") "spec.NamesOverloadNarrow#callPack(BSC)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#callPack(BSC)I:0") "spec.NamesOverloadNarrow#pack(B)B"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#callPack(BSC)I:0") "spec.NamesOverloadNarrow#pack(C)C"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#callPack(BSC)I:0") "spec.NamesOverloadNarrow#pack(S)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#callPack(BSC)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrow#callPack(BSC)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#callPack(BSC)I:0") "spec.NamesOverloadNarrow#callPack(BSC)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadNarrow#callPack(BSC)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadNarrow#f(B)I"

achates_tv_active_leaf "active:spec.NamesOverloadNarrow#f(B)I:0" ["spec.NamesOverloadNarrow#f(B)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrow#f(B)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadNarrow#f(B)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrow#f(B)I:0") "spec.NamesOverloadNarrow#f(B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrow#f(B)I") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(B)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(B)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadNarrow#f(B)I" (achates_tv_active% "active:spec.NamesOverloadNarrow#f(B)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadNarrow#f(B)I" (achates_tv_active% "active:spec.NamesOverloadNarrow#f(B)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadNarrow#f(B)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadNarrow#f(B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(B)I:0") "spec.NamesOverloadNarrow#f(B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(B)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(B)I:0") "spec.NamesOverloadNarrow#f(B)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadNarrow#f(B)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadNarrow#f(C)I"

achates_tv_active_leaf "active:spec.NamesOverloadNarrow#f(C)I:0" ["spec.NamesOverloadNarrow#f(C)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrow#f(C)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadNarrow#f(C)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrow#f(C)I:0") "spec.NamesOverloadNarrow#f(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrow#f(C)I") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(C)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(C)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadNarrow#f(C)I" (achates_tv_active% "active:spec.NamesOverloadNarrow#f(C)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadNarrow#f(C)I" (achates_tv_active% "active:spec.NamesOverloadNarrow#f(C)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadNarrow#f(C)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadNarrow#f(C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(C)I:0") "spec.NamesOverloadNarrow#f(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(C)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(C)I:0") "spec.NamesOverloadNarrow#f(C)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadNarrow#f(C)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadNarrow#f(I)I"

achates_tv_active_leaf "active:spec.NamesOverloadNarrow#f(I)I:0" ["spec.NamesOverloadNarrow#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrow#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadNarrow#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrow#f(I)I:0") "spec.NamesOverloadNarrow#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrow#f(I)I") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(I)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadNarrow#f(I)I" (achates_tv_active% "active:spec.NamesOverloadNarrow#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadNarrow#f(I)I" (achates_tv_active% "active:spec.NamesOverloadNarrow#f(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadNarrow#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadNarrow#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(I)I:0") "spec.NamesOverloadNarrow#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(I)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(I)I:0") "spec.NamesOverloadNarrow#f(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadNarrow#f(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadNarrow#f(J)I"

achates_tv_active_leaf "active:spec.NamesOverloadNarrow#f(J)I:0" ["spec.NamesOverloadNarrow#f(J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrow#f(J)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadNarrow#f(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrow#f(J)I:0") "spec.NamesOverloadNarrow#f(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrow#f(J)I") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(J)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadNarrow#f(J)I" (achates_tv_active% "active:spec.NamesOverloadNarrow#f(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadNarrow#f(J)I" (achates_tv_active% "active:spec.NamesOverloadNarrow#f(J)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadNarrow#f(J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadNarrow#f(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(J)I:0") "spec.NamesOverloadNarrow#f(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(J)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(J)I:0") "spec.NamesOverloadNarrow#f(J)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadNarrow#f(J)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadNarrow#f(S)I"

achates_tv_active_leaf "active:spec.NamesOverloadNarrow#f(S)I:0" ["spec.NamesOverloadNarrow#f(S)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrow#f(S)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadNarrow#f(S)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrow#f(S)I:0") "spec.NamesOverloadNarrow#f(S)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrow#f(S)I") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(S)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(S)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(S)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(S)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadNarrow#f(S)I" (achates_tv_active% "active:spec.NamesOverloadNarrow#f(S)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadNarrow#f(S)I" (achates_tv_active% "active:spec.NamesOverloadNarrow#f(S)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadNarrow#f(S)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadNarrow#f(S)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(S)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(S)I:0") "spec.NamesOverloadNarrow#f(S)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(S)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(S)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(S)I:0") "spec.NamesOverloadNarrow#f(S)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadNarrow#f(S)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadNarrow#f(Z)I"

achates_tv_active_leaf "active:spec.NamesOverloadNarrow#f(Z)I:0" ["spec.NamesOverloadNarrow#f(Z)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrow#f(Z)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadNarrow#f(Z)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrow#f(Z)I:0") "spec.NamesOverloadNarrow#f(Z)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrow#f(Z)I") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(Z)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(Z)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(Z)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(Z)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadNarrow#f(Z)I" (achates_tv_active% "active:spec.NamesOverloadNarrow#f(Z)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadNarrow#f(Z)I" (achates_tv_active% "active:spec.NamesOverloadNarrow#f(Z)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadNarrow#f(Z)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadNarrow#f(Z)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(Z)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(Z)I:0") "spec.NamesOverloadNarrow#f(Z)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(Z)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(Z)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#f(Z)I:0") "spec.NamesOverloadNarrow#f(Z)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadNarrow#f(Z)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadNarrow#g(BI)I"

achates_tv_active_leaf "active:spec.NamesOverloadNarrow#g(BI)I:0" ["spec.NamesOverloadNarrow#g(BI)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrow#g(BI)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadNarrow#g(BI)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrow#g(BI)I:0") "spec.NamesOverloadNarrow#g(BI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrow#g(BI)I") (achates_tv_active% "active:spec.NamesOverloadNarrow#g(BI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#g(BI)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrow#g(BI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#g(BI)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadNarrow#g(BI)I" (achates_tv_active% "active:spec.NamesOverloadNarrow#g(BI)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadNarrow#g(BI)I" (achates_tv_active% "active:spec.NamesOverloadNarrow#g(BI)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadNarrow#g(BI)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadNarrow#g(BI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#g(BI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#g(BI)I:0") "spec.NamesOverloadNarrow#g(BI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#g(BI)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrow#g(BI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#g(BI)I:0") "spec.NamesOverloadNarrow#g(BI)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadNarrow#g(BI)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadNarrow#g(IB)I"

achates_tv_active_leaf "active:spec.NamesOverloadNarrow#g(IB)I:0" ["spec.NamesOverloadNarrow#g(IB)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrow#g(IB)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadNarrow#g(IB)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrow#g(IB)I:0") "spec.NamesOverloadNarrow#g(IB)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrow#g(IB)I") (achates_tv_active% "active:spec.NamesOverloadNarrow#g(IB)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#g(IB)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrow#g(IB)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#g(IB)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadNarrow#g(IB)I" (achates_tv_active% "active:spec.NamesOverloadNarrow#g(IB)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadNarrow#g(IB)I" (achates_tv_active% "active:spec.NamesOverloadNarrow#g(IB)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadNarrow#g(IB)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadNarrow#g(IB)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#g(IB)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#g(IB)I:0") "spec.NamesOverloadNarrow#g(IB)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#g(IB)I:0") (achates_tv_active% "active:spec.NamesOverloadNarrow#g(IB)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#g(IB)I:0") "spec.NamesOverloadNarrow#g(IB)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadNarrow#g(IB)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadNarrow#pack(B)B"

achates_tv_active_leaf "active:spec.NamesOverloadNarrow#pack(B)B:0" ["spec.NamesOverloadNarrow#pack(B)B"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(B)B:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(B)B:0") "spec.NamesOverloadNarrow#pack(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrow#pack(B)B") (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(B)B:0") (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(B)B:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadNarrow#pack(B)B" (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadNarrow#pack(B)B" (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(B)B:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadNarrow#pack(B)B"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadNarrow#pack(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(B)B:0") "spec.NamesOverloadNarrow#pack(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(B)B:0") (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(B)B:0") "spec.NamesOverloadNarrow#pack(B)B"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadNarrow#pack(B)B"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadNarrow#pack(C)C"

achates_tv_active_leaf "active:spec.NamesOverloadNarrow#pack(C)C:0" ["spec.NamesOverloadNarrow#pack(C)C"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(C)C:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(C)C:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(C)C:0") "spec.NamesOverloadNarrow#pack(C)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrow#pack(C)C") (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(C)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(C)C:0") (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(C)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(C)C:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadNarrow#pack(C)C" (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(C)C:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadNarrow#pack(C)C" (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(C)C:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadNarrow#pack(C)C"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadNarrow#pack(C)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(C)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(C)C:0") "spec.NamesOverloadNarrow#pack(C)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(C)C:0") (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(C)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(C)C:0") "spec.NamesOverloadNarrow#pack(C)C"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadNarrow#pack(C)C"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadNarrow#pack(S)S"

achates_tv_active_leaf "active:spec.NamesOverloadNarrow#pack(S)S:0" ["spec.NamesOverloadNarrow#pack(S)S"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(S)S:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(S)S:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(S)S:0") "spec.NamesOverloadNarrow#pack(S)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadNarrow#pack(S)S") (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(S)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(S)S:0") (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(S)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(S)S:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadNarrow#pack(S)S" (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(S)S:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadNarrow#pack(S)S" (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(S)S:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadNarrow#pack(S)S"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadNarrow#pack(S)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(S)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(S)S:0") "spec.NamesOverloadNarrow#pack(S)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(S)S:0") (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(S)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadNarrow#pack(S)S:0") "spec.NamesOverloadNarrow#pack(S)S"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadNarrow#pack(S)S"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadNarrow#callAll(I)I" _root_.spec.NamesOverloadNarrow.callAll

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadNarrow#callG(I)I" _root_.spec.NamesOverloadNarrow.callG

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadNarrow#callPack(BSC)I" _root_.spec.NamesOverloadNarrow.callPack

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadNarrow#f(B)I" _root_.spec.NamesOverloadNarrow.f_B_I

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadNarrow#f(C)I" _root_.spec.NamesOverloadNarrow.f_C_I

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadNarrow#f(I)I" _root_.spec.NamesOverloadNarrow.f_I_I

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadNarrow#f(J)I" _root_.spec.NamesOverloadNarrow.f_J_I

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadNarrow#f(S)I" _root_.spec.NamesOverloadNarrow.f_S_I

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadNarrow#f(Z)I" _root_.spec.NamesOverloadNarrow.f_Z_I

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadNarrow#g(BI)I" _root_.spec.NamesOverloadNarrow.g_BI_I

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadNarrow#g(IB)I" _root_.spec.NamesOverloadNarrow.g_IB_I

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadNarrow#pack(B)B" _root_.spec.NamesOverloadNarrow.pack_B_B

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadNarrow#pack(C)C" _root_.spec.NamesOverloadNarrow.pack_C_C

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadNarrow#pack(S)S" _root_.spec.NamesOverloadNarrow.pack_S_S

-- tv-method: "spec.NamesOverloadNarrow#f(B)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.ofByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.NamesOverloadNarrow.f_B_I.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadNarrow#f(B)I" _root_.spec.NamesOverloadNarrow.f_B_I [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadNarrow#f(S)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.ofShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem spec.NamesOverloadNarrow.f_S_I.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadNarrow#f(S)I" _root_.spec.NamesOverloadNarrow.f_S_I [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadNarrow#f(C)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.ofChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem spec.NamesOverloadNarrow.f_C_I.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadNarrow#f(C)I" _root_.spec.NamesOverloadNarrow.f_C_I [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadNarrow#f(J)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.l2i,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.NamesOverloadNarrow.f_J_I.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadNarrow#f(J)I" _root_.spec.NamesOverloadNarrow.f_J_I [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadNarrow#f(Z)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.NamesOverloadNarrow.f_Z_I.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadNarrow#f(Z)I" _root_.spec.NamesOverloadNarrow.f_Z_I [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadNarrow#f(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesOverloadNarrow.f_I_I.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadNarrow#f(I)I" _root_.spec.NamesOverloadNarrow.f_I_I [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadNarrow#callAll(I)I"
-- tv-kinds: call.static,cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.i2c,op.i2l,op.i2s,op.iadd,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesOverloadNarrow.callAll.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadNarrow#callAll(I)I" _root_.spec.NamesOverloadNarrow.callAll [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadNarrow#g(BI)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.imul,op.ofByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.NamesOverloadNarrow.g_BI_I.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadNarrow#g(BI)I" _root_.spec.NamesOverloadNarrow.g_BI_I [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadNarrow#g(IB)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.isub,op.ofByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.NamesOverloadNarrow.g_IB_I.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadNarrow#g(IB)I" _root_.spec.NamesOverloadNarrow.g_IB_I [] [(.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadNarrow#callG(I)I"
-- tv-kinds: call.static,expr.binop,expr.conv,expr.load,op.i2b,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesOverloadNarrow.callG.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadNarrow#callG(I)I" _root_.spec.NamesOverloadNarrow.callG [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadNarrow#pack(B)B"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.NamesOverloadNarrow.pack_B_B.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadNarrow#pack(B)B" _root_.spec.NamesOverloadNarrow.pack_B_B [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadNarrow#pack(S)S"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iadd,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem spec.NamesOverloadNarrow.pack_S_S.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadNarrow#pack(S)S" _root_.spec.NamesOverloadNarrow.pack_S_S [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadNarrow#pack(C)C"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,op.ofChar,op.toChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem spec.NamesOverloadNarrow.pack_C_C.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadNarrow#pack(C)C" _root_.spec.NamesOverloadNarrow.pack_C_C [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadNarrow#callPack(BSC)I"
-- tv-kinds: call.static,expr.binop,expr.conv,expr.load,op.iadd,op.ofByte,op.ofChar,op.ofShort,place.local,stmt.assign,stmt.return,type.B,type.C,type.I,type.S
-- tv-covered: yes
theorem spec.NamesOverloadNarrow.callPack.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadNarrow#callPack(BSC)I" _root_.spec.NamesOverloadNarrow.callPack [] [(.inRange 0), (.inRange 1), (.inRange 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
