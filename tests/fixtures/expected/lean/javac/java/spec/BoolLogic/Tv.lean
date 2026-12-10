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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolLogic#and(ZZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolLogic#andFalse(Z)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolLogic#andTrue(Z)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolLogic#compound(ZZZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolLogic#majority(ZZZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolLogic#nand(ZZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolLogic#nor(ZZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolLogic#not(Z)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolLogic#or(ZZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolLogic#orFalse(Z)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolLogic#orTrue(Z)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolLogic#three(ZZZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolLogic#xnor(ZZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolLogic#xor(ZZ)Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolLogic#and(ZZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolLogic#andFalse(Z)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolLogic#andTrue(Z)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolLogic#compound(ZZZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolLogic#majority(ZZZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolLogic#nand(ZZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolLogic#nor(ZZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolLogic#not(Z)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolLogic#or(ZZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolLogic#orFalse(Z)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolLogic#orTrue(Z)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolLogic#three(ZZZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolLogic#xnor(ZZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolLogic#xor(ZZ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolLogic#and(ZZ)Z"

achates_tv_active_leaf "active:spec.BoolLogic#and(ZZ)Z:0" ["spec.BoolLogic#and(ZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolLogic#and(ZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolLogic#and(ZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolLogic#and(ZZ)Z:0") "spec.BoolLogic#and(ZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolLogic#and(ZZ)Z") (achates_tv_active% "active:spec.BoolLogic#and(ZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#and(ZZ)Z:0") (achates_tv_active% "active:spec.BoolLogic#and(ZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#and(ZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolLogic#and(ZZ)Z" (achates_tv_active% "active:spec.BoolLogic#and(ZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolLogic#and(ZZ)Z" (achates_tv_active% "active:spec.BoolLogic#and(ZZ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolLogic#and(ZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolLogic#and(ZZ)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolLogic#and(ZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#and(ZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#and(ZZ)Z:0") "spec.BoolLogic#and(ZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#and(ZZ)Z:0") (achates_tv_active% "active:spec.BoolLogic#and(ZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#and(ZZ)Z:0") "spec.BoolLogic#and(ZZ)Z"

achates_tv_words _root_.Ir.doc "spec.BoolLogic#and(ZZ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolLogic#andFalse(Z)Z"

achates_tv_active_leaf "active:spec.BoolLogic#andFalse(Z)Z:0" ["spec.BoolLogic#andFalse(Z)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolLogic#andFalse(Z)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolLogic#andFalse(Z)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolLogic#andFalse(Z)Z:0") "spec.BoolLogic#andFalse(Z)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolLogic#andFalse(Z)Z") (achates_tv_active% "active:spec.BoolLogic#andFalse(Z)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#andFalse(Z)Z:0") (achates_tv_active% "active:spec.BoolLogic#andFalse(Z)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#andFalse(Z)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolLogic#andFalse(Z)Z" (achates_tv_active% "active:spec.BoolLogic#andFalse(Z)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolLogic#andFalse(Z)Z" (achates_tv_active% "active:spec.BoolLogic#andFalse(Z)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolLogic#andFalse(Z)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolLogic#andFalse(Z)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolLogic#andFalse(Z)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#andFalse(Z)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#andFalse(Z)Z:0") "spec.BoolLogic#andFalse(Z)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#andFalse(Z)Z:0") (achates_tv_active% "active:spec.BoolLogic#andFalse(Z)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#andFalse(Z)Z:0") "spec.BoolLogic#andFalse(Z)Z"

achates_tv_words _root_.Ir.doc "spec.BoolLogic#andFalse(Z)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolLogic#andTrue(Z)Z"

achates_tv_active_leaf "active:spec.BoolLogic#andTrue(Z)Z:0" ["spec.BoolLogic#andTrue(Z)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolLogic#andTrue(Z)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolLogic#andTrue(Z)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolLogic#andTrue(Z)Z:0") "spec.BoolLogic#andTrue(Z)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolLogic#andTrue(Z)Z") (achates_tv_active% "active:spec.BoolLogic#andTrue(Z)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#andTrue(Z)Z:0") (achates_tv_active% "active:spec.BoolLogic#andTrue(Z)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#andTrue(Z)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolLogic#andTrue(Z)Z" (achates_tv_active% "active:spec.BoolLogic#andTrue(Z)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolLogic#andTrue(Z)Z" (achates_tv_active% "active:spec.BoolLogic#andTrue(Z)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolLogic#andTrue(Z)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolLogic#andTrue(Z)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolLogic#andTrue(Z)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#andTrue(Z)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#andTrue(Z)Z:0") "spec.BoolLogic#andTrue(Z)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#andTrue(Z)Z:0") (achates_tv_active% "active:spec.BoolLogic#andTrue(Z)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#andTrue(Z)Z:0") "spec.BoolLogic#andTrue(Z)Z"

achates_tv_words _root_.Ir.doc "spec.BoolLogic#andTrue(Z)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolLogic#compound(ZZZ)Z"

achates_tv_active_leaf "active:spec.BoolLogic#compound(ZZZ)Z:0" ["spec.BoolLogic#compound(ZZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolLogic#compound(ZZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolLogic#compound(ZZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolLogic#compound(ZZZ)Z:0") "spec.BoolLogic#compound(ZZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolLogic#compound(ZZZ)Z") (achates_tv_active% "active:spec.BoolLogic#compound(ZZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#compound(ZZZ)Z:0") (achates_tv_active% "active:spec.BoolLogic#compound(ZZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#compound(ZZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolLogic#compound(ZZZ)Z" (achates_tv_active% "active:spec.BoolLogic#compound(ZZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolLogic#compound(ZZZ)Z" (achates_tv_active% "active:spec.BoolLogic#compound(ZZZ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolLogic#compound(ZZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolLogic#compound(ZZZ)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolLogic#compound(ZZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#compound(ZZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#compound(ZZZ)Z:0") "spec.BoolLogic#compound(ZZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#compound(ZZZ)Z:0") (achates_tv_active% "active:spec.BoolLogic#compound(ZZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#compound(ZZZ)Z:0") "spec.BoolLogic#compound(ZZZ)Z"

achates_tv_words _root_.Ir.doc "spec.BoolLogic#compound(ZZZ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolLogic#majority(ZZZ)Z"

achates_tv_active_leaf "active:spec.BoolLogic#majority(ZZZ)Z:0" ["spec.BoolLogic#majority(ZZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolLogic#majority(ZZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolLogic#majority(ZZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolLogic#majority(ZZZ)Z:0") "spec.BoolLogic#majority(ZZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolLogic#majority(ZZZ)Z") (achates_tv_active% "active:spec.BoolLogic#majority(ZZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#majority(ZZZ)Z:0") (achates_tv_active% "active:spec.BoolLogic#majority(ZZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#majority(ZZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolLogic#majority(ZZZ)Z" (achates_tv_active% "active:spec.BoolLogic#majority(ZZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolLogic#majority(ZZZ)Z" (achates_tv_active% "active:spec.BoolLogic#majority(ZZZ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolLogic#majority(ZZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolLogic#majority(ZZZ)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolLogic#majority(ZZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#majority(ZZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#majority(ZZZ)Z:0") "spec.BoolLogic#majority(ZZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#majority(ZZZ)Z:0") (achates_tv_active% "active:spec.BoolLogic#majority(ZZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#majority(ZZZ)Z:0") "spec.BoolLogic#majority(ZZZ)Z"

achates_tv_words _root_.Ir.doc "spec.BoolLogic#majority(ZZZ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolLogic#nand(ZZ)Z"

achates_tv_active_leaf "active:spec.BoolLogic#nand(ZZ)Z:0" ["spec.BoolLogic#nand(ZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolLogic#nand(ZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolLogic#nand(ZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolLogic#nand(ZZ)Z:0") "spec.BoolLogic#nand(ZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolLogic#nand(ZZ)Z") (achates_tv_active% "active:spec.BoolLogic#nand(ZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#nand(ZZ)Z:0") (achates_tv_active% "active:spec.BoolLogic#nand(ZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#nand(ZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolLogic#nand(ZZ)Z" (achates_tv_active% "active:spec.BoolLogic#nand(ZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolLogic#nand(ZZ)Z" (achates_tv_active% "active:spec.BoolLogic#nand(ZZ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolLogic#nand(ZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolLogic#nand(ZZ)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolLogic#nand(ZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#nand(ZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#nand(ZZ)Z:0") "spec.BoolLogic#nand(ZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#nand(ZZ)Z:0") (achates_tv_active% "active:spec.BoolLogic#nand(ZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#nand(ZZ)Z:0") "spec.BoolLogic#nand(ZZ)Z"

achates_tv_words _root_.Ir.doc "spec.BoolLogic#nand(ZZ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolLogic#nor(ZZ)Z"

achates_tv_active_leaf "active:spec.BoolLogic#nor(ZZ)Z:0" ["spec.BoolLogic#nor(ZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolLogic#nor(ZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolLogic#nor(ZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolLogic#nor(ZZ)Z:0") "spec.BoolLogic#nor(ZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolLogic#nor(ZZ)Z") (achates_tv_active% "active:spec.BoolLogic#nor(ZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#nor(ZZ)Z:0") (achates_tv_active% "active:spec.BoolLogic#nor(ZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#nor(ZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolLogic#nor(ZZ)Z" (achates_tv_active% "active:spec.BoolLogic#nor(ZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolLogic#nor(ZZ)Z" (achates_tv_active% "active:spec.BoolLogic#nor(ZZ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolLogic#nor(ZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolLogic#nor(ZZ)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolLogic#nor(ZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#nor(ZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#nor(ZZ)Z:0") "spec.BoolLogic#nor(ZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#nor(ZZ)Z:0") (achates_tv_active% "active:spec.BoolLogic#nor(ZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#nor(ZZ)Z:0") "spec.BoolLogic#nor(ZZ)Z"

achates_tv_words _root_.Ir.doc "spec.BoolLogic#nor(ZZ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolLogic#not(Z)Z"

achates_tv_active_leaf "active:spec.BoolLogic#not(Z)Z:0" ["spec.BoolLogic#not(Z)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolLogic#not(Z)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolLogic#not(Z)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolLogic#not(Z)Z:0") "spec.BoolLogic#not(Z)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolLogic#not(Z)Z") (achates_tv_active% "active:spec.BoolLogic#not(Z)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#not(Z)Z:0") (achates_tv_active% "active:spec.BoolLogic#not(Z)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#not(Z)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolLogic#not(Z)Z" (achates_tv_active% "active:spec.BoolLogic#not(Z)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolLogic#not(Z)Z" (achates_tv_active% "active:spec.BoolLogic#not(Z)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolLogic#not(Z)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolLogic#not(Z)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolLogic#not(Z)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#not(Z)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#not(Z)Z:0") "spec.BoolLogic#not(Z)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#not(Z)Z:0") (achates_tv_active% "active:spec.BoolLogic#not(Z)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#not(Z)Z:0") "spec.BoolLogic#not(Z)Z"

achates_tv_words _root_.Ir.doc "spec.BoolLogic#not(Z)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolLogic#or(ZZ)Z"

achates_tv_active_leaf "active:spec.BoolLogic#or(ZZ)Z:0" ["spec.BoolLogic#or(ZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolLogic#or(ZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolLogic#or(ZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolLogic#or(ZZ)Z:0") "spec.BoolLogic#or(ZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolLogic#or(ZZ)Z") (achates_tv_active% "active:spec.BoolLogic#or(ZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#or(ZZ)Z:0") (achates_tv_active% "active:spec.BoolLogic#or(ZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#or(ZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolLogic#or(ZZ)Z" (achates_tv_active% "active:spec.BoolLogic#or(ZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolLogic#or(ZZ)Z" (achates_tv_active% "active:spec.BoolLogic#or(ZZ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolLogic#or(ZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolLogic#or(ZZ)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolLogic#or(ZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#or(ZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#or(ZZ)Z:0") "spec.BoolLogic#or(ZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#or(ZZ)Z:0") (achates_tv_active% "active:spec.BoolLogic#or(ZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#or(ZZ)Z:0") "spec.BoolLogic#or(ZZ)Z"

achates_tv_words _root_.Ir.doc "spec.BoolLogic#or(ZZ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolLogic#orFalse(Z)Z"

achates_tv_active_leaf "active:spec.BoolLogic#orFalse(Z)Z:0" ["spec.BoolLogic#orFalse(Z)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolLogic#orFalse(Z)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolLogic#orFalse(Z)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolLogic#orFalse(Z)Z:0") "spec.BoolLogic#orFalse(Z)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolLogic#orFalse(Z)Z") (achates_tv_active% "active:spec.BoolLogic#orFalse(Z)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#orFalse(Z)Z:0") (achates_tv_active% "active:spec.BoolLogic#orFalse(Z)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#orFalse(Z)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolLogic#orFalse(Z)Z" (achates_tv_active% "active:spec.BoolLogic#orFalse(Z)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolLogic#orFalse(Z)Z" (achates_tv_active% "active:spec.BoolLogic#orFalse(Z)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolLogic#orFalse(Z)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolLogic#orFalse(Z)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolLogic#orFalse(Z)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#orFalse(Z)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#orFalse(Z)Z:0") "spec.BoolLogic#orFalse(Z)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#orFalse(Z)Z:0") (achates_tv_active% "active:spec.BoolLogic#orFalse(Z)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#orFalse(Z)Z:0") "spec.BoolLogic#orFalse(Z)Z"

achates_tv_words _root_.Ir.doc "spec.BoolLogic#orFalse(Z)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolLogic#orTrue(Z)Z"

achates_tv_active_leaf "active:spec.BoolLogic#orTrue(Z)Z:0" ["spec.BoolLogic#orTrue(Z)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolLogic#orTrue(Z)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolLogic#orTrue(Z)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolLogic#orTrue(Z)Z:0") "spec.BoolLogic#orTrue(Z)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolLogic#orTrue(Z)Z") (achates_tv_active% "active:spec.BoolLogic#orTrue(Z)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#orTrue(Z)Z:0") (achates_tv_active% "active:spec.BoolLogic#orTrue(Z)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#orTrue(Z)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolLogic#orTrue(Z)Z" (achates_tv_active% "active:spec.BoolLogic#orTrue(Z)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolLogic#orTrue(Z)Z" (achates_tv_active% "active:spec.BoolLogic#orTrue(Z)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolLogic#orTrue(Z)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolLogic#orTrue(Z)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolLogic#orTrue(Z)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#orTrue(Z)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#orTrue(Z)Z:0") "spec.BoolLogic#orTrue(Z)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#orTrue(Z)Z:0") (achates_tv_active% "active:spec.BoolLogic#orTrue(Z)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#orTrue(Z)Z:0") "spec.BoolLogic#orTrue(Z)Z"

achates_tv_words _root_.Ir.doc "spec.BoolLogic#orTrue(Z)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolLogic#three(ZZZ)Z"

achates_tv_active_leaf "active:spec.BoolLogic#three(ZZZ)Z:0" ["spec.BoolLogic#three(ZZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolLogic#three(ZZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolLogic#three(ZZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolLogic#three(ZZZ)Z:0") "spec.BoolLogic#three(ZZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolLogic#three(ZZZ)Z") (achates_tv_active% "active:spec.BoolLogic#three(ZZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#three(ZZZ)Z:0") (achates_tv_active% "active:spec.BoolLogic#three(ZZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#three(ZZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolLogic#three(ZZZ)Z" (achates_tv_active% "active:spec.BoolLogic#three(ZZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolLogic#three(ZZZ)Z" (achates_tv_active% "active:spec.BoolLogic#three(ZZZ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolLogic#three(ZZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolLogic#three(ZZZ)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolLogic#three(ZZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#three(ZZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#three(ZZZ)Z:0") "spec.BoolLogic#three(ZZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#three(ZZZ)Z:0") (achates_tv_active% "active:spec.BoolLogic#three(ZZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#three(ZZZ)Z:0") "spec.BoolLogic#three(ZZZ)Z"

achates_tv_words _root_.Ir.doc "spec.BoolLogic#three(ZZZ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolLogic#xnor(ZZ)Z"

achates_tv_active_leaf "active:spec.BoolLogic#xnor(ZZ)Z:0" ["spec.BoolLogic#xnor(ZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolLogic#xnor(ZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolLogic#xnor(ZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolLogic#xnor(ZZ)Z:0") "spec.BoolLogic#xnor(ZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolLogic#xnor(ZZ)Z") (achates_tv_active% "active:spec.BoolLogic#xnor(ZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#xnor(ZZ)Z:0") (achates_tv_active% "active:spec.BoolLogic#xnor(ZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#xnor(ZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolLogic#xnor(ZZ)Z" (achates_tv_active% "active:spec.BoolLogic#xnor(ZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolLogic#xnor(ZZ)Z" (achates_tv_active% "active:spec.BoolLogic#xnor(ZZ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolLogic#xnor(ZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolLogic#xnor(ZZ)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolLogic#xnor(ZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#xnor(ZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#xnor(ZZ)Z:0") "spec.BoolLogic#xnor(ZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#xnor(ZZ)Z:0") (achates_tv_active% "active:spec.BoolLogic#xnor(ZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#xnor(ZZ)Z:0") "spec.BoolLogic#xnor(ZZ)Z"

achates_tv_words _root_.Ir.doc "spec.BoolLogic#xnor(ZZ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolLogic#xor(ZZ)Z"

achates_tv_active_leaf "active:spec.BoolLogic#xor(ZZ)Z:0" ["spec.BoolLogic#xor(ZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolLogic#xor(ZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolLogic#xor(ZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolLogic#xor(ZZ)Z:0") "spec.BoolLogic#xor(ZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolLogic#xor(ZZ)Z") (achates_tv_active% "active:spec.BoolLogic#xor(ZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#xor(ZZ)Z:0") (achates_tv_active% "active:spec.BoolLogic#xor(ZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#xor(ZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolLogic#xor(ZZ)Z" (achates_tv_active% "active:spec.BoolLogic#xor(ZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolLogic#xor(ZZ)Z" (achates_tv_active% "active:spec.BoolLogic#xor(ZZ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolLogic#xor(ZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolLogic#xor(ZZ)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolLogic#xor(ZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#xor(ZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#xor(ZZ)Z:0") "spec.BoolLogic#xor(ZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#xor(ZZ)Z:0") (achates_tv_active% "active:spec.BoolLogic#xor(ZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolLogic#xor(ZZ)Z:0") "spec.BoolLogic#xor(ZZ)Z"

achates_tv_words _root_.Ir.doc "spec.BoolLogic#xor(ZZ)Z"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolLogic#and(ZZ)Z" _root_.spec.BoolLogic.and

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolLogic#andFalse(Z)Z" _root_.spec.BoolLogic.andFalse

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolLogic#andTrue(Z)Z" _root_.spec.BoolLogic.andTrue

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolLogic#compound(ZZZ)Z" _root_.spec.BoolLogic.compound

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolLogic#majority(ZZZ)Z" _root_.spec.BoolLogic.majority

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolLogic#nand(ZZ)Z" _root_.spec.BoolLogic.nand

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolLogic#nor(ZZ)Z" _root_.spec.BoolLogic.nor

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolLogic#not(Z)Z" _root_.spec.BoolLogic.not

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolLogic#or(ZZ)Z" _root_.spec.BoolLogic.or

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolLogic#orFalse(Z)Z" _root_.spec.BoolLogic.orFalse

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolLogic#orTrue(Z)Z" _root_.spec.BoolLogic.orTrue

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolLogic#three(ZZZ)Z" _root_.spec.BoolLogic.three

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolLogic#xnor(ZZ)Z" _root_.spec.BoolLogic.xnor

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolLogic#xor(ZZ)Z" _root_.spec.BoolLogic.xor

-- tv-method: "spec.BoolLogic#and(ZZ)Z"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.iand,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolLogic.and.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolLogic#and(ZZ)Z" _root_.spec.BoolLogic.and [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolLogic#andFalse(Z)Z"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.iand,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolLogic.andFalse.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolLogic#andFalse(Z)Z" _root_.spec.BoolLogic.andFalse [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolLogic#andTrue(Z)Z"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.iand,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolLogic.andTrue.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolLogic#andTrue(Z)Z" _root_.spec.BoolLogic.andTrue [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolLogic#compound(ZZZ)Z"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.iand,op.ior,op.ixor,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolLogic.compound.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolLogic#compound(ZZZ)Z" _root_.spec.BoolLogic.compound [] [(.inRange 0), (.inRange 1), (.inRange 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolLogic#majority(ZZZ)Z"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.iand,op.ior,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolLogic.majority.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolLogic#majority(ZZZ)Z" _root_.spec.BoolLogic.majority [] [(.inRange 0), (.inRange 1), (.inRange 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolLogic#nand(ZZ)Z"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.iand,op.ixor,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolLogic.nand.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolLogic#nand(ZZ)Z" _root_.spec.BoolLogic.nand [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolLogic#nor(ZZ)Z"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.ior,op.ixor,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolLogic.nor.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolLogic#nor(ZZ)Z" _root_.spec.BoolLogic.nor [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolLogic#not(Z)Z"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.ixor,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolLogic.not.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolLogic#not(Z)Z" _root_.spec.BoolLogic.not [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolLogic#or(ZZ)Z"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.ior,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolLogic.or.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolLogic#or(ZZ)Z" _root_.spec.BoolLogic.or [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolLogic#orFalse(Z)Z"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.ior,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolLogic.orFalse.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolLogic#orFalse(Z)Z" _root_.spec.BoolLogic.orFalse [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolLogic#orTrue(Z)Z"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.ior,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolLogic.orTrue.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolLogic#orTrue(Z)Z" _root_.spec.BoolLogic.orTrue [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolLogic#three(ZZZ)Z"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.iand,op.ior,op.ixor,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolLogic.three.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolLogic#three(ZZZ)Z" _root_.spec.BoolLogic.three [] [(.inRange 0), (.inRange 1), (.inRange 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolLogic#xnor(ZZ)Z"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.ixor,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolLogic.xnor.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolLogic#xnor(ZZ)Z" _root_.spec.BoolLogic.xnor [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolLogic#xor(ZZ)Z"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.ixor,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolLogic.xor.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolLogic#xor(ZZ)Z" _root_.spec.BoolLogic.xor [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
