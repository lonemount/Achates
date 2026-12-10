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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 16

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 17

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 14 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 32

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Clo#callsH(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Clo#callsSelfAndH(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Clo#callsVoid(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Clo#chain3(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Clo#goodCycle(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.CloB#b(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.CloB#even(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.CloB#h(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.CloB#nothing()V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.CloB#odd(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.CloC#c(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Clo#callsH(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Clo#callsSelfAndH(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Clo#callsVoid(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Clo#chain3(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Clo#goodCycle(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.CloB#b(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.CloB#even(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.CloB#h(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.CloB#nothing()V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.CloB#odd(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.CloC#c(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Clo#callsH(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Clo#callsH(I)I" "review.CloB#h(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Clo#callsH(I)I" "review.Clo#callsH(I)I" "review.CloB#h(I)I"

achates_tv_active_leaf "active:review.Clo#callsH(I)I:0" ["review.Clo#callsH(I)I", "review.CloB#h(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Clo#callsH(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Clo#callsH(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Clo#callsH(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Clo#callsH(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Clo#callsH(I)I:0") "review.Clo#callsH(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Clo#callsH(I)I:0") "review.CloB#h(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Clo#callsH(I)I") (achates_tv_active% "active:review.Clo#callsH(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CloB#h(I)I") (achates_tv_active% "active:review.Clo#callsH(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Clo#callsH(I)I:0") (achates_tv_active% "active:review.Clo#callsH(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Clo#callsH(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Clo#callsH(I)I" (achates_tv_active% "active:review.Clo#callsH(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Clo#callsH(I)I" (achates_tv_active% "active:review.Clo#callsH(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Clo#callsH(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Clo#callsH(I)I"

achates_tv_route_record _root_.Ir.doc "review.Clo#callsH(I)I"

achates_tv_route_record _root_.Ir.doc "review.CloB#h(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Clo#callsH(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Clo#callsH(I)I:0") "review.Clo#callsH(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Clo#callsH(I)I:0") "review.CloB#h(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Clo#callsH(I)I:0") (achates_tv_active% "active:review.Clo#callsH(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Clo#callsH(I)I:0") "review.Clo#callsH(I)I"

achates_tv_words _root_.Ir.doc "review.Clo#callsH(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Clo#callsSelfAndH(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Clo#callsSelfAndH(I)I" "review.CloB#h(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Clo#callsSelfAndH(I)I" "review.Clo#callsSelfAndH(I)I" "review.CloB#h(I)I"

achates_tv_active_leaf "active:review.Clo#callsSelfAndH(I)I:0" ["review.Clo#callsSelfAndH(I)I", "review.CloB#h(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Clo#callsSelfAndH(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Clo#callsSelfAndH(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Clo#callsSelfAndH(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Clo#callsSelfAndH(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Clo#callsSelfAndH(I)I:0") "review.Clo#callsSelfAndH(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Clo#callsSelfAndH(I)I:0") "review.CloB#h(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Clo#callsSelfAndH(I)I") (achates_tv_active% "active:review.Clo#callsSelfAndH(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CloB#h(I)I") (achates_tv_active% "active:review.Clo#callsSelfAndH(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Clo#callsSelfAndH(I)I:0") (achates_tv_active% "active:review.Clo#callsSelfAndH(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Clo#callsSelfAndH(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Clo#callsSelfAndH(I)I" (achates_tv_active% "active:review.Clo#callsSelfAndH(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Clo#callsSelfAndH(I)I" (achates_tv_active% "active:review.Clo#callsSelfAndH(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Clo#callsSelfAndH(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Clo#callsSelfAndH(I)I"

achates_tv_route_record _root_.Ir.doc "review.Clo#callsSelfAndH(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Clo#callsSelfAndH(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Clo#callsSelfAndH(I)I:0") "review.Clo#callsSelfAndH(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Clo#callsSelfAndH(I)I:0") "review.CloB#h(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Clo#callsSelfAndH(I)I:0") (achates_tv_active% "active:review.Clo#callsSelfAndH(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Clo#callsSelfAndH(I)I:0") "review.Clo#callsSelfAndH(I)I"

achates_tv_words _root_.Ir.doc "review.Clo#callsSelfAndH(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Clo#callsVoid(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Clo#callsVoid(I)I" "review.CloB#nothing()V"

achates_tv_activation_reach _root_.Ir.doc "review.Clo#callsVoid(I)I" "review.Clo#callsVoid(I)I" "review.CloB#nothing()V"

achates_tv_active_leaf "active:review.Clo#callsVoid(I)I:0" ["review.Clo#callsVoid(I)I", "review.CloB#nothing()V"]

achates_tv_order_key (achates_tv_active% "active:review.Clo#callsVoid(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Clo#callsVoid(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Clo#callsVoid(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Clo#callsVoid(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Clo#callsVoid(I)I:0") "review.Clo#callsVoid(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Clo#callsVoid(I)I:0") "review.CloB#nothing()V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Clo#callsVoid(I)I") (achates_tv_active% "active:review.Clo#callsVoid(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CloB#nothing()V") (achates_tv_active% "active:review.Clo#callsVoid(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Clo#callsVoid(I)I:0") (achates_tv_active% "active:review.Clo#callsVoid(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Clo#callsVoid(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Clo#callsVoid(I)I" (achates_tv_active% "active:review.Clo#callsVoid(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Clo#callsVoid(I)I" (achates_tv_active% "active:review.Clo#callsVoid(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Clo#callsVoid(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Clo#callsVoid(I)I"

achates_tv_route_record _root_.Ir.doc "review.Clo#callsVoid(I)I"

achates_tv_route_record _root_.Ir.doc "review.CloB#nothing()V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Clo#callsVoid(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Clo#callsVoid(I)I:0") "review.Clo#callsVoid(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Clo#callsVoid(I)I:0") "review.CloB#nothing()V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Clo#callsVoid(I)I:0") (achates_tv_active% "active:review.Clo#callsVoid(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Clo#callsVoid(I)I:0") "review.Clo#callsVoid(I)I"

achates_tv_words _root_.Ir.doc "review.Clo#callsVoid(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Clo#chain3(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Clo#chain3(I)I" "review.CloB#b(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Clo#chain3(I)I" "review.Clo#chain3(I)I" "review.CloB#b(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.CloB#b(I)I" "review.CloC#c(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Clo#chain3(I)I" "review.CloB#b(I)I" "review.CloC#c(I)I"

achates_tv_active_leaf "active:review.Clo#chain3(I)I:0" ["review.Clo#chain3(I)I", "review.CloB#b(I)I", "review.CloC#c(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Clo#chain3(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Clo#chain3(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:review.Clo#chain3(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:review.Clo#chain3(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:review.Clo#chain3(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:review.Clo#chain3(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:review.Clo#chain3(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Clo#chain3(I)I:0") "review.Clo#chain3(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Clo#chain3(I)I:0") "review.CloB#b(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Clo#chain3(I)I:0") "review.CloC#c(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Clo#chain3(I)I") (achates_tv_active% "active:review.Clo#chain3(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CloB#b(I)I") (achates_tv_active% "active:review.Clo#chain3(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CloC#c(I)I") (achates_tv_active% "active:review.Clo#chain3(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Clo#chain3(I)I:0") (achates_tv_active% "active:review.Clo#chain3(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Clo#chain3(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Clo#chain3(I)I" (achates_tv_active% "active:review.Clo#chain3(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Clo#chain3(I)I" (achates_tv_active% "active:review.Clo#chain3(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Clo#chain3(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Clo#chain3(I)I"

achates_tv_route_record _root_.Ir.doc "review.Clo#chain3(I)I"

achates_tv_route_record _root_.Ir.doc "review.CloB#b(I)I"

achates_tv_route_record _root_.Ir.doc "review.CloC#c(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Clo#chain3(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Clo#chain3(I)I:0") "review.Clo#chain3(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Clo#chain3(I)I:0") "review.CloB#b(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Clo#chain3(I)I:0") "review.CloC#c(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Clo#chain3(I)I:0") (achates_tv_active% "active:review.Clo#chain3(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Clo#chain3(I)I:0") "review.Clo#chain3(I)I"

achates_tv_words _root_.Ir.doc "review.Clo#chain3(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Clo#goodCycle(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Clo#goodCycle(I)I" "review.CloB#even(I)Z"

achates_tv_activation_reach _root_.Ir.doc "review.Clo#goodCycle(I)I" "review.Clo#goodCycle(I)I" "review.CloB#even(I)Z"

achates_tv_activation_edge _root_.Ir.doc "review.CloB#even(I)Z" "review.CloB#odd(I)Z"

achates_tv_activation_reach _root_.Ir.doc "review.Clo#goodCycle(I)I" "review.CloB#even(I)Z" "review.CloB#odd(I)Z"

achates_tv_active_leaf "active:review.Clo#goodCycle(I)I:0" ["review.Clo#goodCycle(I)I", "review.CloB#even(I)Z", "review.CloB#odd(I)Z"]

achates_tv_order_key (achates_tv_active% "active:review.Clo#goodCycle(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Clo#goodCycle(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:review.Clo#goodCycle(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:review.Clo#goodCycle(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:review.Clo#goodCycle(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:review.Clo#goodCycle(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:review.Clo#goodCycle(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Clo#goodCycle(I)I:0") "review.Clo#goodCycle(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Clo#goodCycle(I)I:0") "review.CloB#even(I)Z"

achates_tv_reached_member (achates_tv_active% "active:review.Clo#goodCycle(I)I:0") "review.CloB#odd(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Clo#goodCycle(I)I") (achates_tv_active% "active:review.Clo#goodCycle(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CloB#even(I)Z") (achates_tv_active% "active:review.Clo#goodCycle(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CloB#odd(I)Z") (achates_tv_active% "active:review.Clo#goodCycle(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Clo#goodCycle(I)I:0") (achates_tv_active% "active:review.Clo#goodCycle(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Clo#goodCycle(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Clo#goodCycle(I)I" (achates_tv_active% "active:review.Clo#goodCycle(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Clo#goodCycle(I)I" (achates_tv_active% "active:review.Clo#goodCycle(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Clo#goodCycle(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Clo#goodCycle(I)I"

achates_tv_route_record _root_.Ir.doc "review.Clo#goodCycle(I)I"

achates_tv_route_record _root_.Ir.doc "review.CloB#even(I)Z"

achates_tv_route_record _root_.Ir.doc "review.CloB#odd(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Clo#goodCycle(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Clo#goodCycle(I)I:0") "review.Clo#goodCycle(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Clo#goodCycle(I)I:0") "review.CloB#even(I)Z"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Clo#goodCycle(I)I:0") "review.CloB#odd(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Clo#goodCycle(I)I:0") (achates_tv_active% "active:review.Clo#goodCycle(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Clo#goodCycle(I)I:0") "review.Clo#goodCycle(I)I"

achates_tv_words _root_.Ir.doc "review.Clo#goodCycle(I)I"

achates_tv_activation_root _root_.Ir.doc "review.CloB#b(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.CloB#b(I)I" "review.CloB#b(I)I" "review.CloC#c(I)I"

achates_tv_active_leaf "active:review.CloB#b(I)I:0" ["review.CloB#b(I)I", "review.CloC#c(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.CloB#b(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.CloB#b(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.CloB#b(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.CloB#b(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.CloB#b(I)I:0") "review.CloB#b(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.CloB#b(I)I:0") "review.CloC#c(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CloB#b(I)I") (achates_tv_active% "active:review.CloB#b(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CloC#c(I)I") (achates_tv_active% "active:review.CloB#b(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CloB#b(I)I:0") (achates_tv_active% "active:review.CloB#b(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CloB#b(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.CloB#b(I)I" (achates_tv_active% "active:review.CloB#b(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.CloB#b(I)I" (achates_tv_active% "active:review.CloB#b(I)I:0")

achates_tv_reads _root_.Ir.doc "review.CloB#b(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.CloB#b(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CloB#b(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CloB#b(I)I:0") "review.CloB#b(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CloB#b(I)I:0") "review.CloC#c(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CloB#b(I)I:0") (achates_tv_active% "active:review.CloB#b(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CloB#b(I)I:0") "review.CloB#b(I)I"

achates_tv_words _root_.Ir.doc "review.CloB#b(I)I"

achates_tv_activation_root _root_.Ir.doc "review.CloB#even(I)Z"

achates_tv_activation_reach _root_.Ir.doc "review.CloB#even(I)Z" "review.CloB#even(I)Z" "review.CloB#odd(I)Z"

achates_tv_active_leaf "active:review.CloB#even(I)Z:0" ["review.CloB#even(I)Z", "review.CloB#odd(I)Z"]

achates_tv_order_key (achates_tv_active% "active:review.CloB#even(I)Z:0") 0

achates_tv_order_key (achates_tv_active% "active:review.CloB#even(I)Z:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.CloB#even(I)Z:0") 0 2

achates_tv_order (achates_tv_active% "active:review.CloB#even(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:review.CloB#even(I)Z:0") "review.CloB#even(I)Z"

achates_tv_reached_member (achates_tv_active% "active:review.CloB#even(I)Z:0") "review.CloB#odd(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CloB#even(I)Z") (achates_tv_active% "active:review.CloB#even(I)Z:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CloB#odd(I)Z") (achates_tv_active% "active:review.CloB#even(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CloB#even(I)Z:0") (achates_tv_active% "active:review.CloB#even(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CloB#even(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "review.CloB#even(I)Z" (achates_tv_active% "active:review.CloB#even(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "review.CloB#even(I)Z" (achates_tv_active% "active:review.CloB#even(I)Z:0")

achates_tv_reads _root_.Ir.doc "review.CloB#even(I)Z"

achates_tv_empty_reads _root_.Ir.doc "review.CloB#even(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CloB#even(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CloB#even(I)Z:0") "review.CloB#even(I)Z"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CloB#even(I)Z:0") "review.CloB#odd(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CloB#even(I)Z:0") (achates_tv_active% "active:review.CloB#even(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CloB#even(I)Z:0") "review.CloB#even(I)Z"

achates_tv_words _root_.Ir.doc "review.CloB#even(I)Z"

achates_tv_activation_root _root_.Ir.doc "review.CloB#h(I)I"

achates_tv_active_leaf "active:review.CloB#h(I)I:0" ["review.CloB#h(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.CloB#h(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.CloB#h(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.CloB#h(I)I:0") "review.CloB#h(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CloB#h(I)I") (achates_tv_active% "active:review.CloB#h(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CloB#h(I)I:0") (achates_tv_active% "active:review.CloB#h(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CloB#h(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.CloB#h(I)I" (achates_tv_active% "active:review.CloB#h(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.CloB#h(I)I" (achates_tv_active% "active:review.CloB#h(I)I:0")

achates_tv_reads _root_.Ir.doc "review.CloB#h(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.CloB#h(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CloB#h(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CloB#h(I)I:0") "review.CloB#h(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CloB#h(I)I:0") (achates_tv_active% "active:review.CloB#h(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CloB#h(I)I:0") "review.CloB#h(I)I"

achates_tv_words _root_.Ir.doc "review.CloB#h(I)I"

achates_tv_activation_root _root_.Ir.doc "review.CloB#nothing()V"

achates_tv_active_leaf "active:review.CloB#nothing()V:0" ["review.CloB#nothing()V"]

achates_tv_order_key (achates_tv_active% "active:review.CloB#nothing()V:0") 0

achates_tv_order (achates_tv_active% "active:review.CloB#nothing()V:0")

achates_tv_reached_member (achates_tv_active% "active:review.CloB#nothing()V:0") "review.CloB#nothing()V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CloB#nothing()V") (achates_tv_active% "active:review.CloB#nothing()V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CloB#nothing()V:0") (achates_tv_active% "active:review.CloB#nothing()V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CloB#nothing()V:0")

achates_tv_activation_included _root_.Ir.doc "review.CloB#nothing()V" (achates_tv_active% "active:review.CloB#nothing()V:0")

achates_tv_activation_complete _root_.Ir.doc "review.CloB#nothing()V" (achates_tv_active% "active:review.CloB#nothing()V:0")

achates_tv_reads _root_.Ir.doc "review.CloB#nothing()V"

achates_tv_empty_reads _root_.Ir.doc "review.CloB#nothing()V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CloB#nothing()V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CloB#nothing()V:0") "review.CloB#nothing()V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CloB#nothing()V:0") (achates_tv_active% "active:review.CloB#nothing()V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CloB#nothing()V:0") "review.CloB#nothing()V"

achates_tv_words _root_.Ir.doc "review.CloB#nothing()V"

achates_tv_activation_root _root_.Ir.doc "review.CloB#odd(I)Z"

achates_tv_activation_edge _root_.Ir.doc "review.CloB#odd(I)Z" "review.CloB#even(I)Z"

achates_tv_activation_reach _root_.Ir.doc "review.CloB#odd(I)Z" "review.CloB#odd(I)Z" "review.CloB#even(I)Z"

achates_tv_activation_included _root_.Ir.doc "review.CloB#odd(I)Z" (achates_tv_active% "active:review.CloB#even(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "review.CloB#odd(I)Z" (achates_tv_active% "active:review.CloB#even(I)Z:0")

achates_tv_reads _root_.Ir.doc "review.CloB#odd(I)Z"

achates_tv_empty_reads _root_.Ir.doc "review.CloB#odd(I)Z"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CloB#even(I)Z:0") "review.CloB#odd(I)Z"

achates_tv_words _root_.Ir.doc "review.CloB#odd(I)Z"

achates_tv_activation_root _root_.Ir.doc "review.CloC#c(I)I"

achates_tv_active_leaf "active:review.CloC#c(I)I:0" ["review.CloC#c(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.CloC#c(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.CloC#c(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.CloC#c(I)I:0") "review.CloC#c(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.CloC#c(I)I") (achates_tv_active% "active:review.CloC#c(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CloC#c(I)I:0") (achates_tv_active% "active:review.CloC#c(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CloC#c(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.CloC#c(I)I" (achates_tv_active% "active:review.CloC#c(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.CloC#c(I)I" (achates_tv_active% "active:review.CloC#c(I)I:0")

achates_tv_reads _root_.Ir.doc "review.CloC#c(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.CloC#c(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CloC#c(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CloC#c(I)I:0") "review.CloC#c(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CloC#c(I)I:0") (achates_tv_active% "active:review.CloC#c(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.CloC#c(I)I:0") "review.CloC#c(I)I"

achates_tv_words _root_.Ir.doc "review.CloC#c(I)I"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.CloB.even 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.CloB.even 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.CloB.even
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.CloB.even 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.CloB.even 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.CloB.even 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.CloB.even 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.CloB.even 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.CloB.even 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.CloB.even 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.CloB.even
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.CloB.even
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.CloB.even
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.CloB.odd
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.CloB.odd
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.CloB.even
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.CloB.odd
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.CloB.even "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.CloB.odd "excluded"
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.CloB.even "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.CloB.even "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.CloB.even "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.CloB.even "method" 2
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.CloB.odd "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.CloB.odd "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.CloB.odd "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.CloB.odd "method" 2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Clo.callsSelfAndH "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Clo.callsSelfAndH
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Clo.callsSelfAndH

achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method4") _root_.review.Clo.callsSelfAndH "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method11") _root_.review.CloB.even "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method13") _root_.review.CloB.h "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method15") _root_.review.CloB.odd "scalar"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Clo#callsH(I)I" _root_.review.Clo.callsH

achates_tv_scalar_entry _root_.Ir.doc "review.Clo#callsSelfAndH(I)I" _root_.review.Clo.callsSelfAndH

achates_tv_scalar_entry _root_.Ir.doc "review.Clo#callsVoid(I)I" _root_.review.Clo.callsVoid

achates_tv_scalar_entry _root_.Ir.doc "review.Clo#chain3(I)I" _root_.review.Clo.chain3

achates_tv_scalar_entry _root_.Ir.doc "review.Clo#goodCycle(I)I" _root_.review.Clo.goodCycle

achates_tv_scalar_entry _root_.Ir.doc "review.CloB#b(I)I" _root_.review.CloB.b

achates_tv_scalar_entry _root_.Ir.doc "review.CloB#even(I)Z" _root_.review.CloB.even

achates_tv_scalar_entry _root_.Ir.doc "review.CloB#h(I)I" _root_.review.CloB.h

achates_tv_scalar_entry _root_.Ir.doc "review.CloB#nothing()V" _root_.review.CloB.nothing

achates_tv_scalar_entry _root_.Ir.doc "review.CloB#odd(I)Z" _root_.review.CloB.odd

achates_tv_scalar_entry _root_.Ir.doc "review.CloC#c(I)I" _root_.review.CloC.c

-- tv-method: "review.CloB#h(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem review.CloB.h.tv : _root_.Sem.tv _root_.Ir.doc "review.CloB#h(I)I" _root_.review.CloB.h [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Clo#callsH(I)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.Clo.callsH.tv : _root_.Sem.tv _root_.Ir.doc "review.Clo#callsH(I)I" _root_.review.Clo.callsH [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Clo#callsSelfAndH(I)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.Clo.callsSelfAndH.tv : _root_.Sem.tv _root_.Ir.doc "review.Clo#callsSelfAndH(I)I" _root_.review.Clo.callsSelfAndH [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.CloB#nothing()V"
-- tv-kinds: stmt.return,type.V
-- tv-covered: yes
theorem review.CloB.nothing.tv : _root_.Sem.tv _root_.Ir.doc "review.CloB#nothing()V" _root_.review.CloB.nothing [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Clo#callsVoid(I)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.call,stmt.return,type.I
-- tv-covered: yes
theorem review.Clo.callsVoid.tv : _root_.Sem.tv _root_.Ir.doc "review.Clo#callsVoid(I)I" _root_.review.Clo.callsVoid [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.CloC#c(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem review.CloC.c.tv : _root_.Sem.tv _root_.Ir.doc "review.CloC#c(I)I" _root_.review.CloC.c [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.CloB#b(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.CloB.b.tv : _root_.Sem.tv _root_.Ir.doc "review.CloB#b(I)I" _root_.review.CloB.b [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Clo#chain3(I)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.Clo.chain3.tv : _root_.Sem.tv _root_.Ir.doc "review.Clo#chain3(I)I" _root_.review.Clo.chain3 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.CloB#even(I)Z"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmple,op.isub,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem review.CloB.even.tv : _root_.Sem.tv _root_.Ir.doc "review.CloB#even(I)Z" _root_.review.CloB.even [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.CloB#odd(I)Z"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmple,op.isub,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem review.CloB.odd.tv : _root_.Sem.tv _root_.Ir.doc "review.CloB#odd(I)Z" _root_.review.CloB.odd [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Clo#goodCycle(I)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.Clo.goodCycle.tv : _root_.Sem.tv _root_.Ir.doc "review.Clo#goodCycle(I)I" _root_.review.Clo.goodCycle [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
