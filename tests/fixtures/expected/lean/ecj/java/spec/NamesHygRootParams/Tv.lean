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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesHygRootParams#both(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesHygRootParams#divHyg(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesHygRootParams#divRoot(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesHygRootParams#hyg(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesHygRootParams#hygPair(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesHygRootParams#locals(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesHygRootParams#remRoot(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesHygRootParams#root(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesHygRootParams#rootPair(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesHygRootParams#both(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesHygRootParams#divHyg(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesHygRootParams#divRoot(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesHygRootParams#hyg(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesHygRootParams#hygPair(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesHygRootParams#locals(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesHygRootParams#remRoot(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesHygRootParams#root(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesHygRootParams#rootPair(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesHygRootParams#both(II)I"

achates_tv_active_leaf "active:spec.NamesHygRootParams#both(II)I:0" ["spec.NamesHygRootParams#both(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesHygRootParams#both(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesHygRootParams#both(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesHygRootParams#both(II)I:0") "spec.NamesHygRootParams#both(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesHygRootParams#both(II)I") (achates_tv_active% "active:spec.NamesHygRootParams#both(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#both(II)I:0") (achates_tv_active% "active:spec.NamesHygRootParams#both(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#both(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesHygRootParams#both(II)I" (achates_tv_active% "active:spec.NamesHygRootParams#both(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesHygRootParams#both(II)I" (achates_tv_active% "active:spec.NamesHygRootParams#both(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesHygRootParams#both(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesHygRootParams#both(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesHygRootParams#both(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#both(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#both(II)I:0") "spec.NamesHygRootParams#both(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#both(II)I:0") (achates_tv_active% "active:spec.NamesHygRootParams#both(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#both(II)I:0") "spec.NamesHygRootParams#both(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesHygRootParams#both(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesHygRootParams#divHyg(JJ)J"

achates_tv_active_leaf "active:spec.NamesHygRootParams#divHyg(JJ)J:0" ["spec.NamesHygRootParams#divHyg(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesHygRootParams#divHyg(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesHygRootParams#divHyg(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesHygRootParams#divHyg(JJ)J:0") "spec.NamesHygRootParams#divHyg(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesHygRootParams#divHyg(JJ)J") (achates_tv_active% "active:spec.NamesHygRootParams#divHyg(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#divHyg(JJ)J:0") (achates_tv_active% "active:spec.NamesHygRootParams#divHyg(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#divHyg(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesHygRootParams#divHyg(JJ)J" (achates_tv_active% "active:spec.NamesHygRootParams#divHyg(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesHygRootParams#divHyg(JJ)J" (achates_tv_active% "active:spec.NamesHygRootParams#divHyg(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesHygRootParams#divHyg(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesHygRootParams#divHyg(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesHygRootParams#divHyg(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#divHyg(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#divHyg(JJ)J:0") "spec.NamesHygRootParams#divHyg(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#divHyg(JJ)J:0") (achates_tv_active% "active:spec.NamesHygRootParams#divHyg(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#divHyg(JJ)J:0") "spec.NamesHygRootParams#divHyg(JJ)J"

achates_tv_words _root_.Ir.doc "spec.NamesHygRootParams#divHyg(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.NamesHygRootParams#divRoot(II)I"

achates_tv_active_leaf "active:spec.NamesHygRootParams#divRoot(II)I:0" ["spec.NamesHygRootParams#divRoot(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesHygRootParams#divRoot(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesHygRootParams#divRoot(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesHygRootParams#divRoot(II)I:0") "spec.NamesHygRootParams#divRoot(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesHygRootParams#divRoot(II)I") (achates_tv_active% "active:spec.NamesHygRootParams#divRoot(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#divRoot(II)I:0") (achates_tv_active% "active:spec.NamesHygRootParams#divRoot(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#divRoot(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesHygRootParams#divRoot(II)I" (achates_tv_active% "active:spec.NamesHygRootParams#divRoot(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesHygRootParams#divRoot(II)I" (achates_tv_active% "active:spec.NamesHygRootParams#divRoot(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesHygRootParams#divRoot(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesHygRootParams#divRoot(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesHygRootParams#divRoot(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#divRoot(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#divRoot(II)I:0") "spec.NamesHygRootParams#divRoot(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#divRoot(II)I:0") (achates_tv_active% "active:spec.NamesHygRootParams#divRoot(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#divRoot(II)I:0") "spec.NamesHygRootParams#divRoot(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesHygRootParams#divRoot(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesHygRootParams#hyg(II)I"

achates_tv_active_leaf "active:spec.NamesHygRootParams#hyg(II)I:0" ["spec.NamesHygRootParams#hyg(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesHygRootParams#hyg(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesHygRootParams#hyg(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesHygRootParams#hyg(II)I:0") "spec.NamesHygRootParams#hyg(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesHygRootParams#hyg(II)I") (achates_tv_active% "active:spec.NamesHygRootParams#hyg(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#hyg(II)I:0") (achates_tv_active% "active:spec.NamesHygRootParams#hyg(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#hyg(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesHygRootParams#hyg(II)I" (achates_tv_active% "active:spec.NamesHygRootParams#hyg(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesHygRootParams#hyg(II)I" (achates_tv_active% "active:spec.NamesHygRootParams#hyg(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesHygRootParams#hyg(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesHygRootParams#hyg(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesHygRootParams#hyg(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#hyg(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#hyg(II)I:0") "spec.NamesHygRootParams#hyg(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#hyg(II)I:0") (achates_tv_active% "active:spec.NamesHygRootParams#hyg(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#hyg(II)I:0") "spec.NamesHygRootParams#hyg(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesHygRootParams#hyg(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesHygRootParams#hygPair(II)I"

achates_tv_active_leaf "active:spec.NamesHygRootParams#hygPair(II)I:0" ["spec.NamesHygRootParams#hygPair(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesHygRootParams#hygPair(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesHygRootParams#hygPair(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesHygRootParams#hygPair(II)I:0") "spec.NamesHygRootParams#hygPair(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesHygRootParams#hygPair(II)I") (achates_tv_active% "active:spec.NamesHygRootParams#hygPair(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#hygPair(II)I:0") (achates_tv_active% "active:spec.NamesHygRootParams#hygPair(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#hygPair(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesHygRootParams#hygPair(II)I" (achates_tv_active% "active:spec.NamesHygRootParams#hygPair(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesHygRootParams#hygPair(II)I" (achates_tv_active% "active:spec.NamesHygRootParams#hygPair(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesHygRootParams#hygPair(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesHygRootParams#hygPair(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesHygRootParams#hygPair(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#hygPair(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#hygPair(II)I:0") "spec.NamesHygRootParams#hygPair(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#hygPair(II)I:0") (achates_tv_active% "active:spec.NamesHygRootParams#hygPair(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#hygPair(II)I:0") "spec.NamesHygRootParams#hygPair(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesHygRootParams#hygPair(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesHygRootParams#locals(JJ)J"

achates_tv_active_leaf "active:spec.NamesHygRootParams#locals(JJ)J:0" ["spec.NamesHygRootParams#locals(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesHygRootParams#locals(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesHygRootParams#locals(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesHygRootParams#locals(JJ)J:0") "spec.NamesHygRootParams#locals(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesHygRootParams#locals(JJ)J") (achates_tv_active% "active:spec.NamesHygRootParams#locals(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#locals(JJ)J:0") (achates_tv_active% "active:spec.NamesHygRootParams#locals(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#locals(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesHygRootParams#locals(JJ)J" (achates_tv_active% "active:spec.NamesHygRootParams#locals(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesHygRootParams#locals(JJ)J" (achates_tv_active% "active:spec.NamesHygRootParams#locals(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesHygRootParams#locals(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesHygRootParams#locals(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesHygRootParams#locals(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#locals(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#locals(JJ)J:0") "spec.NamesHygRootParams#locals(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#locals(JJ)J:0") (achates_tv_active% "active:spec.NamesHygRootParams#locals(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#locals(JJ)J:0") "spec.NamesHygRootParams#locals(JJ)J"

achates_tv_words _root_.Ir.doc "spec.NamesHygRootParams#locals(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.NamesHygRootParams#remRoot(II)I"

achates_tv_active_leaf "active:spec.NamesHygRootParams#remRoot(II)I:0" ["spec.NamesHygRootParams#remRoot(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesHygRootParams#remRoot(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesHygRootParams#remRoot(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesHygRootParams#remRoot(II)I:0") "spec.NamesHygRootParams#remRoot(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesHygRootParams#remRoot(II)I") (achates_tv_active% "active:spec.NamesHygRootParams#remRoot(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#remRoot(II)I:0") (achates_tv_active% "active:spec.NamesHygRootParams#remRoot(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#remRoot(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesHygRootParams#remRoot(II)I" (achates_tv_active% "active:spec.NamesHygRootParams#remRoot(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesHygRootParams#remRoot(II)I" (achates_tv_active% "active:spec.NamesHygRootParams#remRoot(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesHygRootParams#remRoot(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesHygRootParams#remRoot(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesHygRootParams#remRoot(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#remRoot(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#remRoot(II)I:0") "spec.NamesHygRootParams#remRoot(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#remRoot(II)I:0") (achates_tv_active% "active:spec.NamesHygRootParams#remRoot(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#remRoot(II)I:0") "spec.NamesHygRootParams#remRoot(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesHygRootParams#remRoot(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesHygRootParams#root(II)I"

achates_tv_active_leaf "active:spec.NamesHygRootParams#root(II)I:0" ["spec.NamesHygRootParams#root(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesHygRootParams#root(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesHygRootParams#root(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesHygRootParams#root(II)I:0") "spec.NamesHygRootParams#root(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesHygRootParams#root(II)I") (achates_tv_active% "active:spec.NamesHygRootParams#root(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#root(II)I:0") (achates_tv_active% "active:spec.NamesHygRootParams#root(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#root(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesHygRootParams#root(II)I" (achates_tv_active% "active:spec.NamesHygRootParams#root(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesHygRootParams#root(II)I" (achates_tv_active% "active:spec.NamesHygRootParams#root(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesHygRootParams#root(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesHygRootParams#root(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesHygRootParams#root(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#root(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#root(II)I:0") "spec.NamesHygRootParams#root(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#root(II)I:0") (achates_tv_active% "active:spec.NamesHygRootParams#root(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#root(II)I:0") "spec.NamesHygRootParams#root(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesHygRootParams#root(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesHygRootParams#rootPair(II)I"

achates_tv_active_leaf "active:spec.NamesHygRootParams#rootPair(II)I:0" ["spec.NamesHygRootParams#rootPair(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesHygRootParams#rootPair(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesHygRootParams#rootPair(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesHygRootParams#rootPair(II)I:0") "spec.NamesHygRootParams#rootPair(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesHygRootParams#rootPair(II)I") (achates_tv_active% "active:spec.NamesHygRootParams#rootPair(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#rootPair(II)I:0") (achates_tv_active% "active:spec.NamesHygRootParams#rootPair(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#rootPair(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesHygRootParams#rootPair(II)I" (achates_tv_active% "active:spec.NamesHygRootParams#rootPair(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesHygRootParams#rootPair(II)I" (achates_tv_active% "active:spec.NamesHygRootParams#rootPair(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesHygRootParams#rootPair(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesHygRootParams#rootPair(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesHygRootParams#rootPair(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#rootPair(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#rootPair(II)I:0") "spec.NamesHygRootParams#rootPair(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#rootPair(II)I:0") (achates_tv_active% "active:spec.NamesHygRootParams#rootPair(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesHygRootParams#rootPair(II)I:0") "spec.NamesHygRootParams#rootPair(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesHygRootParams#rootPair(II)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesHygRootParams#both(II)I" _root_.spec.NamesHygRootParams.both

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesHygRootParams#divHyg(JJ)J" _root_.spec.NamesHygRootParams.divHyg

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesHygRootParams#divRoot(II)I" _root_.spec.NamesHygRootParams.divRoot

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesHygRootParams#hyg(II)I" _root_.spec.NamesHygRootParams.hyg

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesHygRootParams#hygPair(II)I" _root_.spec.NamesHygRootParams.hygPair

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesHygRootParams#locals(JJ)J" _root_.spec.NamesHygRootParams.locals

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesHygRootParams#remRoot(II)I" _root_.spec.NamesHygRootParams.remRoot

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesHygRootParams#root(II)I" _root_.spec.NamesHygRootParams.root

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesHygRootParams#rootPair(II)I" _root_.spec.NamesHygRootParams.rootPair

-- tv-method: "spec.NamesHygRootParams#both(II)I"
-- tv-kinds: expr.binop,expr.load,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesHygRootParams.both.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesHygRootParams#both(II)I" _root_.spec.NamesHygRootParams.both [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesHygRootParams#divHyg(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.NamesHygRootParams.divHyg.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesHygRootParams#divHyg(JJ)J" _root_.spec.NamesHygRootParams.divHyg [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesHygRootParams#divRoot(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesHygRootParams.divRoot.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesHygRootParams#divRoot(II)I" _root_.spec.NamesHygRootParams.divRoot [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesHygRootParams#hyg(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesHygRootParams.hyg.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesHygRootParams#hyg(II)I" _root_.spec.NamesHygRootParams.hyg [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesHygRootParams#hygPair(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesHygRootParams.hygPair.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesHygRootParams#hygPair(II)I" _root_.spec.NamesHygRootParams.hygPair [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesHygRootParams#locals(JJ)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lmul,op.lsub,op.lxor,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.NamesHygRootParams.locals.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesHygRootParams#locals(JJ)J" _root_.spec.NamesHygRootParams.locals [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesHygRootParams#remRoot(II)I"
-- tv-kinds: expr.binop,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesHygRootParams.remRoot.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesHygRootParams#remRoot(II)I" _root_.spec.NamesHygRootParams.remRoot [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesHygRootParams#root(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesHygRootParams.root.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesHygRootParams#root(II)I" _root_.spec.NamesHygRootParams.root [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesHygRootParams#rootPair(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesHygRootParams.rootPair.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesHygRootParams#rootPair(II)I" _root_.spec.NamesHygRootParams.rootPair [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
