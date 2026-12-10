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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnCalleeAfterNpeKt#afterNpe(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnCalleeAfterNpeKt#dead([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnCalleeAfterNpeKt#f(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnCalleeAfterNpeKt#h(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCalleeAfterNpeKt#afterNpe(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCalleeAfterNpeKt#dead([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCalleeAfterNpeKt#f(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCalleeAfterNpeKt#h(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#afterNpe(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#afterNpe(I)I" "ownership.OwnCalleeAfterNpeKt#f(I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#afterNpe(I)I" "ownership.OwnCalleeAfterNpeKt#afterNpe(I)I" "ownership.OwnCalleeAfterNpeKt#f(I)I"

achates_tv_active_leaf "active:ownership.OwnCalleeAfterNpeKt#afterNpe(I)I:0" ["ownership.OwnCalleeAfterNpeKt#afterNpe(I)I", "ownership.OwnCalleeAfterNpeKt#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpe(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpe(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpe(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpe(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpe(I)I:0") "ownership.OwnCalleeAfterNpeKt#afterNpe(I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpe(I)I:0") "ownership.OwnCalleeAfterNpeKt#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#afterNpe(I)I") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpe(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#f(I)I") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpe(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpe(I)I:0") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpe(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpe(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#afterNpe(I)I" (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpe(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#afterNpe(I)I" (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpe(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#afterNpe(I)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#afterNpe(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#afterNpe(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpe(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpe(I)I:0") "ownership.OwnCalleeAfterNpeKt#afterNpe(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpe(I)I:0") "ownership.OwnCalleeAfterNpeKt#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpe(I)I:0") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpe(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpe(I)I:0") "ownership.OwnCalleeAfterNpeKt#afterNpe(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#afterNpe(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I" "ownership.OwnCalleeAfterNpeKt#h(I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I" "ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I" "ownership.OwnCalleeAfterNpeKt#h(I)I"

achates_tv_active_leaf "active:ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I:0" ["ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I", "ownership.OwnCalleeAfterNpeKt#h(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I:0") "ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I:0") "ownership.OwnCalleeAfterNpeKt#h(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#h(I)I") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I:0") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I" (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I" (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#h(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I:0") "ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I:0") "ownership.OwnCalleeAfterNpeKt#h(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I:0") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I:0") "ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#dead([II)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#dead([II)I" "ownership.OwnCalleeAfterNpeKt#f(I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#dead([II)I" "ownership.OwnCalleeAfterNpeKt#dead([II)I" "ownership.OwnCalleeAfterNpeKt#f(I)I"

achates_tv_active_leaf "active:ownership.OwnCalleeAfterNpeKt#dead([II)I:0" ["ownership.OwnCalleeAfterNpeKt#dead([II)I", "ownership.OwnCalleeAfterNpeKt#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#dead([II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#dead([II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#dead([II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#dead([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#dead([II)I:0") "ownership.OwnCalleeAfterNpeKt#dead([II)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#dead([II)I:0") "ownership.OwnCalleeAfterNpeKt#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#dead([II)I") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#dead([II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#f(I)I") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#dead([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#dead([II)I:0") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#dead([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#dead([II)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#dead([II)I" (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#dead([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#dead([II)I" (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#dead([II)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#dead([II)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#dead([II)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#dead([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#dead([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#dead([II)I:0") "ownership.OwnCalleeAfterNpeKt#dead([II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#dead([II)I:0") "ownership.OwnCalleeAfterNpeKt#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#dead([II)I:0") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#dead([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#dead([II)I:0") "ownership.OwnCalleeAfterNpeKt#dead([II)I"

achates_tv_words _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#dead([II)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#f(I)I"

achates_tv_active_leaf "active:ownership.OwnCalleeAfterNpeKt#f(I)I:0" ["ownership.OwnCalleeAfterNpeKt#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#f(I)I:0") "ownership.OwnCalleeAfterNpeKt#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#f(I)I") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#f(I)I:0") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#f(I)I" (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#f(I)I" (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#f(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#f(I)I:0") "ownership.OwnCalleeAfterNpeKt#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#f(I)I:0") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#f(I)I:0") "ownership.OwnCalleeAfterNpeKt#f(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#f(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#h(I)I"

achates_tv_active_leaf "active:ownership.OwnCalleeAfterNpeKt#h(I)I:0" ["ownership.OwnCalleeAfterNpeKt#h(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#h(I)I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#h(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#h(I)I:0") "ownership.OwnCalleeAfterNpeKt#h(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#h(I)I") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#h(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#h(I)I:0") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#h(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#h(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#h(I)I" (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#h(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#h(I)I" (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#h(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#h(I)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#h(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#h(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#h(I)I:0") "ownership.OwnCalleeAfterNpeKt#h(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#h(I)I:0") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#h(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpeKt#h(I)I:0") "ownership.OwnCalleeAfterNpeKt#h(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#h(I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#afterNpe(I)I" _root_.ownership.OwnCalleeAfterNpeKt.afterNpe

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I" _root_.ownership.OwnCalleeAfterNpeKt.afterNpeGood

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#dead([II)I" _root_.ownership.OwnCalleeAfterNpeKt.dead

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#f(I)I" _root_.ownership.OwnCalleeAfterNpeKt.f

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#h(I)I" _root_.ownership.OwnCalleeAfterNpeKt.h

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCalleeAfterNpeKt#f(I)I" _root_.ownership.OwnCalleeAfterNpeKt.f _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCalleeAfterNpeKt#f(I)I" _root_.ownership.OwnCalleeAfterNpeKt.f _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnCalleeAfterNpeKt#f(I)I"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.const,expr.load,expr.newarray,op.icmpgt,op.notnull,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnCalleeAfterNpeKt.f.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#f(I)I" _root_.ownership.OwnCalleeAfterNpeKt.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCalleeAfterNpeKt#afterNpe(I)I" _root_.ownership.OwnCalleeAfterNpeKt.afterNpe _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCalleeAfterNpeKt#afterNpe(I)I" _root_.ownership.OwnCalleeAfterNpeKt.afterNpe _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnCalleeAfterNpeKt#afterNpe(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnCalleeAfterNpeKt.afterNpe.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#afterNpe(I)I" _root_.ownership.OwnCalleeAfterNpeKt.afterNpe [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "ownership.OwnCalleeAfterNpeKt#h(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem ownership.OwnCalleeAfterNpeKt.h.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#h(I)I" _root_.ownership.OwnCalleeAfterNpeKt.h [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I" _root_.ownership.OwnCalleeAfterNpeKt.afterNpeGood _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I" _root_.ownership.OwnCalleeAfterNpeKt.afterNpeGood _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnCalleeAfterNpeKt.afterNpeGood.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#afterNpeGood(I)I" _root_.ownership.OwnCalleeAfterNpeKt.afterNpeGood [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCalleeAfterNpeKt#dead([II)I" _root_.ownership.OwnCalleeAfterNpeKt.dead _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCalleeAfterNpeKt#dead([II)I" _root_.ownership.OwnCalleeAfterNpeKt.dead _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnCalleeAfterNpeKt#dead([II)I"
-- tv-kinds: call.static,cond.nullcmp,expr.const,expr.load,flag.nullable,op.isnull,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnCalleeAfterNpeKt.dead.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnCalleeAfterNpeKt#dead([II)I" _root_.ownership.OwnCalleeAfterNpeKt.dead [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
