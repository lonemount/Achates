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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolLogicKt#and(ZZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolLogicKt#andFalse(Z)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolLogicKt#andTrue(Z)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolLogicKt#compound(ZZZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolLogicKt#majority(ZZZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolLogicKt#nand(ZZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolLogicKt#nor(ZZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolLogicKt#not(Z)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolLogicKt#or(ZZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolLogicKt#orFalse(Z)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolLogicKt#orTrue(Z)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolLogicKt#three(ZZZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolLogicKt#xnor(ZZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolLogicKt#xor(ZZ)Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolLogicKt#and(ZZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolLogicKt#andFalse(Z)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolLogicKt#andTrue(Z)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolLogicKt#compound(ZZZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolLogicKt#majority(ZZZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolLogicKt#nand(ZZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolLogicKt#nor(ZZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolLogicKt#not(Z)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolLogicKt#or(ZZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolLogicKt#orFalse(Z)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolLogicKt#orTrue(Z)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolLogicKt#three(ZZZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolLogicKt#xnor(ZZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolLogicKt#xor(ZZ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolLogicKt#and(ZZ)Z"

achates_tv_active_leaf "active:spec.BoolLogicKt#and(ZZ)Z:0" ["spec.BoolLogicKt#and(ZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolLogicKt#and(ZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolLogicKt#and(ZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolLogicKt#and(ZZ)Z:0") "spec.BoolLogicKt#and(ZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolLogicKt#and(ZZ)Z") (achates_tv_active% "active:spec.BoolLogicKt#and(ZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#and(ZZ)Z:0") (achates_tv_active% "active:spec.BoolLogicKt#and(ZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#and(ZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolLogicKt#and(ZZ)Z" (achates_tv_active% "active:spec.BoolLogicKt#and(ZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolLogicKt#and(ZZ)Z" (achates_tv_active% "active:spec.BoolLogicKt#and(ZZ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolLogicKt#and(ZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolLogicKt#and(ZZ)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolLogicKt#and(ZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#and(ZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#and(ZZ)Z:0") "spec.BoolLogicKt#and(ZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#and(ZZ)Z:0") (achates_tv_active% "active:spec.BoolLogicKt#and(ZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#and(ZZ)Z:0") "spec.BoolLogicKt#and(ZZ)Z"

achates_tv_words _root_.Ir.doc "spec.BoolLogicKt#and(ZZ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolLogicKt#andFalse(Z)Z"

achates_tv_active_leaf "active:spec.BoolLogicKt#andFalse(Z)Z:0" ["spec.BoolLogicKt#andFalse(Z)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolLogicKt#andFalse(Z)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolLogicKt#andFalse(Z)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolLogicKt#andFalse(Z)Z:0") "spec.BoolLogicKt#andFalse(Z)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolLogicKt#andFalse(Z)Z") (achates_tv_active% "active:spec.BoolLogicKt#andFalse(Z)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#andFalse(Z)Z:0") (achates_tv_active% "active:spec.BoolLogicKt#andFalse(Z)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#andFalse(Z)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolLogicKt#andFalse(Z)Z" (achates_tv_active% "active:spec.BoolLogicKt#andFalse(Z)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolLogicKt#andFalse(Z)Z" (achates_tv_active% "active:spec.BoolLogicKt#andFalse(Z)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolLogicKt#andFalse(Z)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolLogicKt#andFalse(Z)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolLogicKt#andFalse(Z)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#andFalse(Z)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#andFalse(Z)Z:0") "spec.BoolLogicKt#andFalse(Z)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#andFalse(Z)Z:0") (achates_tv_active% "active:spec.BoolLogicKt#andFalse(Z)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#andFalse(Z)Z:0") "spec.BoolLogicKt#andFalse(Z)Z"

achates_tv_words _root_.Ir.doc "spec.BoolLogicKt#andFalse(Z)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolLogicKt#andTrue(Z)Z"

achates_tv_active_leaf "active:spec.BoolLogicKt#andTrue(Z)Z:0" ["spec.BoolLogicKt#andTrue(Z)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolLogicKt#andTrue(Z)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolLogicKt#andTrue(Z)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolLogicKt#andTrue(Z)Z:0") "spec.BoolLogicKt#andTrue(Z)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolLogicKt#andTrue(Z)Z") (achates_tv_active% "active:spec.BoolLogicKt#andTrue(Z)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#andTrue(Z)Z:0") (achates_tv_active% "active:spec.BoolLogicKt#andTrue(Z)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#andTrue(Z)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolLogicKt#andTrue(Z)Z" (achates_tv_active% "active:spec.BoolLogicKt#andTrue(Z)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolLogicKt#andTrue(Z)Z" (achates_tv_active% "active:spec.BoolLogicKt#andTrue(Z)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolLogicKt#andTrue(Z)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolLogicKt#andTrue(Z)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolLogicKt#andTrue(Z)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#andTrue(Z)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#andTrue(Z)Z:0") "spec.BoolLogicKt#andTrue(Z)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#andTrue(Z)Z:0") (achates_tv_active% "active:spec.BoolLogicKt#andTrue(Z)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#andTrue(Z)Z:0") "spec.BoolLogicKt#andTrue(Z)Z"

achates_tv_words _root_.Ir.doc "spec.BoolLogicKt#andTrue(Z)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolLogicKt#compound(ZZZ)Z"

achates_tv_active_leaf "active:spec.BoolLogicKt#compound(ZZZ)Z:0" ["spec.BoolLogicKt#compound(ZZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolLogicKt#compound(ZZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolLogicKt#compound(ZZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolLogicKt#compound(ZZZ)Z:0") "spec.BoolLogicKt#compound(ZZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolLogicKt#compound(ZZZ)Z") (achates_tv_active% "active:spec.BoolLogicKt#compound(ZZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#compound(ZZZ)Z:0") (achates_tv_active% "active:spec.BoolLogicKt#compound(ZZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#compound(ZZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolLogicKt#compound(ZZZ)Z" (achates_tv_active% "active:spec.BoolLogicKt#compound(ZZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolLogicKt#compound(ZZZ)Z" (achates_tv_active% "active:spec.BoolLogicKt#compound(ZZZ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolLogicKt#compound(ZZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolLogicKt#compound(ZZZ)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolLogicKt#compound(ZZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#compound(ZZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#compound(ZZZ)Z:0") "spec.BoolLogicKt#compound(ZZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#compound(ZZZ)Z:0") (achates_tv_active% "active:spec.BoolLogicKt#compound(ZZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#compound(ZZZ)Z:0") "spec.BoolLogicKt#compound(ZZZ)Z"

achates_tv_words _root_.Ir.doc "spec.BoolLogicKt#compound(ZZZ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolLogicKt#majority(ZZZ)Z"

achates_tv_active_leaf "active:spec.BoolLogicKt#majority(ZZZ)Z:0" ["spec.BoolLogicKt#majority(ZZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolLogicKt#majority(ZZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolLogicKt#majority(ZZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolLogicKt#majority(ZZZ)Z:0") "spec.BoolLogicKt#majority(ZZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolLogicKt#majority(ZZZ)Z") (achates_tv_active% "active:spec.BoolLogicKt#majority(ZZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#majority(ZZZ)Z:0") (achates_tv_active% "active:spec.BoolLogicKt#majority(ZZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#majority(ZZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolLogicKt#majority(ZZZ)Z" (achates_tv_active% "active:spec.BoolLogicKt#majority(ZZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolLogicKt#majority(ZZZ)Z" (achates_tv_active% "active:spec.BoolLogicKt#majority(ZZZ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolLogicKt#majority(ZZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolLogicKt#majority(ZZZ)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolLogicKt#majority(ZZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#majority(ZZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#majority(ZZZ)Z:0") "spec.BoolLogicKt#majority(ZZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#majority(ZZZ)Z:0") (achates_tv_active% "active:spec.BoolLogicKt#majority(ZZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#majority(ZZZ)Z:0") "spec.BoolLogicKt#majority(ZZZ)Z"

achates_tv_words _root_.Ir.doc "spec.BoolLogicKt#majority(ZZZ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolLogicKt#nand(ZZ)Z"

achates_tv_active_leaf "active:spec.BoolLogicKt#nand(ZZ)Z:0" ["spec.BoolLogicKt#nand(ZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolLogicKt#nand(ZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolLogicKt#nand(ZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolLogicKt#nand(ZZ)Z:0") "spec.BoolLogicKt#nand(ZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolLogicKt#nand(ZZ)Z") (achates_tv_active% "active:spec.BoolLogicKt#nand(ZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#nand(ZZ)Z:0") (achates_tv_active% "active:spec.BoolLogicKt#nand(ZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#nand(ZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolLogicKt#nand(ZZ)Z" (achates_tv_active% "active:spec.BoolLogicKt#nand(ZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolLogicKt#nand(ZZ)Z" (achates_tv_active% "active:spec.BoolLogicKt#nand(ZZ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolLogicKt#nand(ZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolLogicKt#nand(ZZ)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolLogicKt#nand(ZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#nand(ZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#nand(ZZ)Z:0") "spec.BoolLogicKt#nand(ZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#nand(ZZ)Z:0") (achates_tv_active% "active:spec.BoolLogicKt#nand(ZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#nand(ZZ)Z:0") "spec.BoolLogicKt#nand(ZZ)Z"

achates_tv_words _root_.Ir.doc "spec.BoolLogicKt#nand(ZZ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolLogicKt#nor(ZZ)Z"

achates_tv_active_leaf "active:spec.BoolLogicKt#nor(ZZ)Z:0" ["spec.BoolLogicKt#nor(ZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolLogicKt#nor(ZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolLogicKt#nor(ZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolLogicKt#nor(ZZ)Z:0") "spec.BoolLogicKt#nor(ZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolLogicKt#nor(ZZ)Z") (achates_tv_active% "active:spec.BoolLogicKt#nor(ZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#nor(ZZ)Z:0") (achates_tv_active% "active:spec.BoolLogicKt#nor(ZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#nor(ZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolLogicKt#nor(ZZ)Z" (achates_tv_active% "active:spec.BoolLogicKt#nor(ZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolLogicKt#nor(ZZ)Z" (achates_tv_active% "active:spec.BoolLogicKt#nor(ZZ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolLogicKt#nor(ZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolLogicKt#nor(ZZ)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolLogicKt#nor(ZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#nor(ZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#nor(ZZ)Z:0") "spec.BoolLogicKt#nor(ZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#nor(ZZ)Z:0") (achates_tv_active% "active:spec.BoolLogicKt#nor(ZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#nor(ZZ)Z:0") "spec.BoolLogicKt#nor(ZZ)Z"

achates_tv_words _root_.Ir.doc "spec.BoolLogicKt#nor(ZZ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolLogicKt#not(Z)Z"

achates_tv_active_leaf "active:spec.BoolLogicKt#not(Z)Z:0" ["spec.BoolLogicKt#not(Z)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolLogicKt#not(Z)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolLogicKt#not(Z)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolLogicKt#not(Z)Z:0") "spec.BoolLogicKt#not(Z)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolLogicKt#not(Z)Z") (achates_tv_active% "active:spec.BoolLogicKt#not(Z)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#not(Z)Z:0") (achates_tv_active% "active:spec.BoolLogicKt#not(Z)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#not(Z)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolLogicKt#not(Z)Z" (achates_tv_active% "active:spec.BoolLogicKt#not(Z)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolLogicKt#not(Z)Z" (achates_tv_active% "active:spec.BoolLogicKt#not(Z)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolLogicKt#not(Z)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolLogicKt#not(Z)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolLogicKt#not(Z)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#not(Z)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#not(Z)Z:0") "spec.BoolLogicKt#not(Z)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#not(Z)Z:0") (achates_tv_active% "active:spec.BoolLogicKt#not(Z)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#not(Z)Z:0") "spec.BoolLogicKt#not(Z)Z"

achates_tv_words _root_.Ir.doc "spec.BoolLogicKt#not(Z)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolLogicKt#or(ZZ)Z"

achates_tv_active_leaf "active:spec.BoolLogicKt#or(ZZ)Z:0" ["spec.BoolLogicKt#or(ZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolLogicKt#or(ZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolLogicKt#or(ZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolLogicKt#or(ZZ)Z:0") "spec.BoolLogicKt#or(ZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolLogicKt#or(ZZ)Z") (achates_tv_active% "active:spec.BoolLogicKt#or(ZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#or(ZZ)Z:0") (achates_tv_active% "active:spec.BoolLogicKt#or(ZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#or(ZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolLogicKt#or(ZZ)Z" (achates_tv_active% "active:spec.BoolLogicKt#or(ZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolLogicKt#or(ZZ)Z" (achates_tv_active% "active:spec.BoolLogicKt#or(ZZ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolLogicKt#or(ZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolLogicKt#or(ZZ)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolLogicKt#or(ZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#or(ZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#or(ZZ)Z:0") "spec.BoolLogicKt#or(ZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#or(ZZ)Z:0") (achates_tv_active% "active:spec.BoolLogicKt#or(ZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#or(ZZ)Z:0") "spec.BoolLogicKt#or(ZZ)Z"

achates_tv_words _root_.Ir.doc "spec.BoolLogicKt#or(ZZ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolLogicKt#orFalse(Z)Z"

achates_tv_active_leaf "active:spec.BoolLogicKt#orFalse(Z)Z:0" ["spec.BoolLogicKt#orFalse(Z)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolLogicKt#orFalse(Z)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolLogicKt#orFalse(Z)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolLogicKt#orFalse(Z)Z:0") "spec.BoolLogicKt#orFalse(Z)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolLogicKt#orFalse(Z)Z") (achates_tv_active% "active:spec.BoolLogicKt#orFalse(Z)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#orFalse(Z)Z:0") (achates_tv_active% "active:spec.BoolLogicKt#orFalse(Z)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#orFalse(Z)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolLogicKt#orFalse(Z)Z" (achates_tv_active% "active:spec.BoolLogicKt#orFalse(Z)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolLogicKt#orFalse(Z)Z" (achates_tv_active% "active:spec.BoolLogicKt#orFalse(Z)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolLogicKt#orFalse(Z)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolLogicKt#orFalse(Z)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolLogicKt#orFalse(Z)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#orFalse(Z)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#orFalse(Z)Z:0") "spec.BoolLogicKt#orFalse(Z)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#orFalse(Z)Z:0") (achates_tv_active% "active:spec.BoolLogicKt#orFalse(Z)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#orFalse(Z)Z:0") "spec.BoolLogicKt#orFalse(Z)Z"

achates_tv_words _root_.Ir.doc "spec.BoolLogicKt#orFalse(Z)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolLogicKt#orTrue(Z)Z"

achates_tv_active_leaf "active:spec.BoolLogicKt#orTrue(Z)Z:0" ["spec.BoolLogicKt#orTrue(Z)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolLogicKt#orTrue(Z)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolLogicKt#orTrue(Z)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolLogicKt#orTrue(Z)Z:0") "spec.BoolLogicKt#orTrue(Z)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolLogicKt#orTrue(Z)Z") (achates_tv_active% "active:spec.BoolLogicKt#orTrue(Z)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#orTrue(Z)Z:0") (achates_tv_active% "active:spec.BoolLogicKt#orTrue(Z)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#orTrue(Z)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolLogicKt#orTrue(Z)Z" (achates_tv_active% "active:spec.BoolLogicKt#orTrue(Z)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolLogicKt#orTrue(Z)Z" (achates_tv_active% "active:spec.BoolLogicKt#orTrue(Z)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolLogicKt#orTrue(Z)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolLogicKt#orTrue(Z)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolLogicKt#orTrue(Z)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#orTrue(Z)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#orTrue(Z)Z:0") "spec.BoolLogicKt#orTrue(Z)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#orTrue(Z)Z:0") (achates_tv_active% "active:spec.BoolLogicKt#orTrue(Z)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#orTrue(Z)Z:0") "spec.BoolLogicKt#orTrue(Z)Z"

achates_tv_words _root_.Ir.doc "spec.BoolLogicKt#orTrue(Z)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolLogicKt#three(ZZZ)Z"

achates_tv_active_leaf "active:spec.BoolLogicKt#three(ZZZ)Z:0" ["spec.BoolLogicKt#three(ZZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolLogicKt#three(ZZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolLogicKt#three(ZZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolLogicKt#three(ZZZ)Z:0") "spec.BoolLogicKt#three(ZZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolLogicKt#three(ZZZ)Z") (achates_tv_active% "active:spec.BoolLogicKt#three(ZZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#three(ZZZ)Z:0") (achates_tv_active% "active:spec.BoolLogicKt#three(ZZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#three(ZZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolLogicKt#three(ZZZ)Z" (achates_tv_active% "active:spec.BoolLogicKt#three(ZZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolLogicKt#three(ZZZ)Z" (achates_tv_active% "active:spec.BoolLogicKt#three(ZZZ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolLogicKt#three(ZZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolLogicKt#three(ZZZ)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolLogicKt#three(ZZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#three(ZZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#three(ZZZ)Z:0") "spec.BoolLogicKt#three(ZZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#three(ZZZ)Z:0") (achates_tv_active% "active:spec.BoolLogicKt#three(ZZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#three(ZZZ)Z:0") "spec.BoolLogicKt#three(ZZZ)Z"

achates_tv_words _root_.Ir.doc "spec.BoolLogicKt#three(ZZZ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolLogicKt#xnor(ZZ)Z"

achates_tv_active_leaf "active:spec.BoolLogicKt#xnor(ZZ)Z:0" ["spec.BoolLogicKt#xnor(ZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolLogicKt#xnor(ZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolLogicKt#xnor(ZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolLogicKt#xnor(ZZ)Z:0") "spec.BoolLogicKt#xnor(ZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolLogicKt#xnor(ZZ)Z") (achates_tv_active% "active:spec.BoolLogicKt#xnor(ZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#xnor(ZZ)Z:0") (achates_tv_active% "active:spec.BoolLogicKt#xnor(ZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#xnor(ZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolLogicKt#xnor(ZZ)Z" (achates_tv_active% "active:spec.BoolLogicKt#xnor(ZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolLogicKt#xnor(ZZ)Z" (achates_tv_active% "active:spec.BoolLogicKt#xnor(ZZ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolLogicKt#xnor(ZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolLogicKt#xnor(ZZ)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolLogicKt#xnor(ZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#xnor(ZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#xnor(ZZ)Z:0") "spec.BoolLogicKt#xnor(ZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#xnor(ZZ)Z:0") (achates_tv_active% "active:spec.BoolLogicKt#xnor(ZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#xnor(ZZ)Z:0") "spec.BoolLogicKt#xnor(ZZ)Z"

achates_tv_words _root_.Ir.doc "spec.BoolLogicKt#xnor(ZZ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolLogicKt#xor(ZZ)Z"

achates_tv_active_leaf "active:spec.BoolLogicKt#xor(ZZ)Z:0" ["spec.BoolLogicKt#xor(ZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolLogicKt#xor(ZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolLogicKt#xor(ZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolLogicKt#xor(ZZ)Z:0") "spec.BoolLogicKt#xor(ZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolLogicKt#xor(ZZ)Z") (achates_tv_active% "active:spec.BoolLogicKt#xor(ZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#xor(ZZ)Z:0") (achates_tv_active% "active:spec.BoolLogicKt#xor(ZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#xor(ZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolLogicKt#xor(ZZ)Z" (achates_tv_active% "active:spec.BoolLogicKt#xor(ZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolLogicKt#xor(ZZ)Z" (achates_tv_active% "active:spec.BoolLogicKt#xor(ZZ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolLogicKt#xor(ZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolLogicKt#xor(ZZ)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolLogicKt#xor(ZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#xor(ZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#xor(ZZ)Z:0") "spec.BoolLogicKt#xor(ZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#xor(ZZ)Z:0") (achates_tv_active% "active:spec.BoolLogicKt#xor(ZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogicKt#xor(ZZ)Z:0") "spec.BoolLogicKt#xor(ZZ)Z"

achates_tv_words _root_.Ir.doc "spec.BoolLogicKt#xor(ZZ)Z"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolLogicKt#and(ZZ)Z" _root_.spec.BoolLogicKt.and

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolLogicKt#andFalse(Z)Z" _root_.spec.BoolLogicKt.andFalse

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolLogicKt#andTrue(Z)Z" _root_.spec.BoolLogicKt.andTrue

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolLogicKt#compound(ZZZ)Z" _root_.spec.BoolLogicKt.compound

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolLogicKt#majority(ZZZ)Z" _root_.spec.BoolLogicKt.majority

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolLogicKt#nand(ZZ)Z" _root_.spec.BoolLogicKt.nand

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolLogicKt#nor(ZZ)Z" _root_.spec.BoolLogicKt.nor

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolLogicKt#not(Z)Z" _root_.spec.BoolLogicKt.not

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolLogicKt#or(ZZ)Z" _root_.spec.BoolLogicKt.or

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolLogicKt#orFalse(Z)Z" _root_.spec.BoolLogicKt.orFalse

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolLogicKt#orTrue(Z)Z" _root_.spec.BoolLogicKt.orTrue

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolLogicKt#three(ZZZ)Z" _root_.spec.BoolLogicKt.three

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolLogicKt#xnor(ZZ)Z" _root_.spec.BoolLogicKt.xnor

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolLogicKt#xor(ZZ)Z" _root_.spec.BoolLogicKt.xor

-- tv-method: "spec.BoolLogicKt#and(ZZ)Z"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.iand,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolLogicKt.and.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolLogicKt#and(ZZ)Z" _root_.spec.BoolLogicKt.and [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolLogicKt#andFalse(Z)Z"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.iand,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolLogicKt.andFalse.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolLogicKt#andFalse(Z)Z" _root_.spec.BoolLogicKt.andFalse [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolLogicKt#andTrue(Z)Z"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.iand,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolLogicKt.andTrue.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolLogicKt#andTrue(Z)Z" _root_.spec.BoolLogicKt.andTrue [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolLogicKt#compound(ZZZ)Z"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.iand,op.ior,op.ixor,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolLogicKt.compound.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolLogicKt#compound(ZZZ)Z" _root_.spec.BoolLogicKt.compound [] [(.inRange 0), (.inRange 1), (.inRange 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolLogicKt#majority(ZZZ)Z"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.iand,op.ior,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolLogicKt.majority.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolLogicKt#majority(ZZZ)Z" _root_.spec.BoolLogicKt.majority [] [(.inRange 0), (.inRange 1), (.inRange 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolLogicKt#nand(ZZ)Z"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.iand,op.ixor,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolLogicKt.nand.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolLogicKt#nand(ZZ)Z" _root_.spec.BoolLogicKt.nand [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolLogicKt#nor(ZZ)Z"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.ior,op.ixor,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolLogicKt.nor.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolLogicKt#nor(ZZ)Z" _root_.spec.BoolLogicKt.nor [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolLogicKt#not(Z)Z"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.ixor,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolLogicKt.not.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolLogicKt#not(Z)Z" _root_.spec.BoolLogicKt.not [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolLogicKt#or(ZZ)Z"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.ior,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolLogicKt.or.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolLogicKt#or(ZZ)Z" _root_.spec.BoolLogicKt.or [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolLogicKt#orFalse(Z)Z"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.ior,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolLogicKt.orFalse.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolLogicKt#orFalse(Z)Z" _root_.spec.BoolLogicKt.orFalse [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolLogicKt#orTrue(Z)Z"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.ior,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolLogicKt.orTrue.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolLogicKt#orTrue(Z)Z" _root_.spec.BoolLogicKt.orTrue [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolLogicKt#three(ZZZ)Z"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.iand,op.ior,op.ixor,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolLogicKt.three.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolLogicKt#three(ZZZ)Z" _root_.spec.BoolLogicKt.three [] [(.inRange 0), (.inRange 1), (.inRange 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolLogicKt#xnor(ZZ)Z"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.ixor,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolLogicKt.xnor.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolLogicKt#xnor(ZZ)Z" _root_.spec.BoolLogicKt.xnor [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolLogicKt#xor(ZZ)Z"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.ixor,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolLogicKt.xor.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolLogicKt#xor(ZZ)Z" _root_.spec.BoolLogicKt.xor [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
