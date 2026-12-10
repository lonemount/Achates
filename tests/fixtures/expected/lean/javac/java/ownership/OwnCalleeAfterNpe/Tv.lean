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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnCalleeAfterNpe#afterNpe(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnCalleeAfterNpe#afterNpeGood(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnCalleeAfterNpe#dead([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnCalleeAfterNpe#f(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnCalleeAfterNpe#h(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCalleeAfterNpe#afterNpe(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCalleeAfterNpe#afterNpeGood(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCalleeAfterNpe#dead([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCalleeAfterNpe#f(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCalleeAfterNpe#h(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnCalleeAfterNpe#afterNpe(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnCalleeAfterNpe#afterNpe(I)I" "ownership.OwnCalleeAfterNpe#f(I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnCalleeAfterNpe#afterNpe(I)I" "ownership.OwnCalleeAfterNpe#afterNpe(I)I" "ownership.OwnCalleeAfterNpe#f(I)I"

achates_tv_active_leaf "active:ownership.OwnCalleeAfterNpe#afterNpe(I)I:0" ["ownership.OwnCalleeAfterNpe#afterNpe(I)I", "ownership.OwnCalleeAfterNpe#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpe(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpe(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpe(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpe(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpe(I)I:0") "ownership.OwnCalleeAfterNpe#afterNpe(I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpe(I)I:0") "ownership.OwnCalleeAfterNpe#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnCalleeAfterNpe#afterNpe(I)I") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpe(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnCalleeAfterNpe#f(I)I") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpe(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpe(I)I:0") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpe(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpe(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnCalleeAfterNpe#afterNpe(I)I" (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpe(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnCalleeAfterNpe#afterNpe(I)I" (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpe(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnCalleeAfterNpe#afterNpe(I)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnCalleeAfterNpe#afterNpe(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnCalleeAfterNpe#afterNpe(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnCalleeAfterNpe#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpe(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpe(I)I:0") "ownership.OwnCalleeAfterNpe#afterNpe(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpe(I)I:0") "ownership.OwnCalleeAfterNpe#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpe(I)I:0") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpe(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpe(I)I:0") "ownership.OwnCalleeAfterNpe#afterNpe(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnCalleeAfterNpe#afterNpe(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnCalleeAfterNpe#afterNpeGood(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnCalleeAfterNpe#afterNpeGood(I)I" "ownership.OwnCalleeAfterNpe#h(I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnCalleeAfterNpe#afterNpeGood(I)I" "ownership.OwnCalleeAfterNpe#afterNpeGood(I)I" "ownership.OwnCalleeAfterNpe#h(I)I"

achates_tv_active_leaf "active:ownership.OwnCalleeAfterNpe#afterNpeGood(I)I:0" ["ownership.OwnCalleeAfterNpe#afterNpeGood(I)I", "ownership.OwnCalleeAfterNpe#h(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpeGood(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpeGood(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpeGood(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpeGood(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpeGood(I)I:0") "ownership.OwnCalleeAfterNpe#afterNpeGood(I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpeGood(I)I:0") "ownership.OwnCalleeAfterNpe#h(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnCalleeAfterNpe#afterNpeGood(I)I") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpeGood(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnCalleeAfterNpe#h(I)I") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpeGood(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpeGood(I)I:0") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpeGood(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpeGood(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnCalleeAfterNpe#afterNpeGood(I)I" (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpeGood(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnCalleeAfterNpe#afterNpeGood(I)I" (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpeGood(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnCalleeAfterNpe#afterNpeGood(I)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnCalleeAfterNpe#afterNpeGood(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnCalleeAfterNpe#afterNpeGood(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnCalleeAfterNpe#h(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpeGood(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpeGood(I)I:0") "ownership.OwnCalleeAfterNpe#afterNpeGood(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpeGood(I)I:0") "ownership.OwnCalleeAfterNpe#h(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpeGood(I)I:0") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpeGood(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#afterNpeGood(I)I:0") "ownership.OwnCalleeAfterNpe#afterNpeGood(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnCalleeAfterNpe#afterNpeGood(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnCalleeAfterNpe#dead([II)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnCalleeAfterNpe#dead([II)I" "ownership.OwnCalleeAfterNpe#f(I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnCalleeAfterNpe#dead([II)I" "ownership.OwnCalleeAfterNpe#dead([II)I" "ownership.OwnCalleeAfterNpe#f(I)I"

achates_tv_active_leaf "active:ownership.OwnCalleeAfterNpe#dead([II)I:0" ["ownership.OwnCalleeAfterNpe#dead([II)I", "ownership.OwnCalleeAfterNpe#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#dead([II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#dead([II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#dead([II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#dead([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#dead([II)I:0") "ownership.OwnCalleeAfterNpe#dead([II)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#dead([II)I:0") "ownership.OwnCalleeAfterNpe#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnCalleeAfterNpe#dead([II)I") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#dead([II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnCalleeAfterNpe#f(I)I") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#dead([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#dead([II)I:0") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#dead([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#dead([II)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnCalleeAfterNpe#dead([II)I" (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#dead([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnCalleeAfterNpe#dead([II)I" (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#dead([II)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnCalleeAfterNpe#dead([II)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnCalleeAfterNpe#dead([II)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnCalleeAfterNpe#dead([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#dead([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#dead([II)I:0") "ownership.OwnCalleeAfterNpe#dead([II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#dead([II)I:0") "ownership.OwnCalleeAfterNpe#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#dead([II)I:0") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#dead([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#dead([II)I:0") "ownership.OwnCalleeAfterNpe#dead([II)I"

achates_tv_words _root_.Ir.doc "ownership.OwnCalleeAfterNpe#dead([II)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnCalleeAfterNpe#f(I)I"

achates_tv_active_leaf "active:ownership.OwnCalleeAfterNpe#f(I)I:0" ["ownership.OwnCalleeAfterNpe#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#f(I)I:0") "ownership.OwnCalleeAfterNpe#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnCalleeAfterNpe#f(I)I") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#f(I)I:0") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnCalleeAfterNpe#f(I)I" (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnCalleeAfterNpe#f(I)I" (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#f(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnCalleeAfterNpe#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnCalleeAfterNpe#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#f(I)I:0") "ownership.OwnCalleeAfterNpe#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#f(I)I:0") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#f(I)I:0") "ownership.OwnCalleeAfterNpe#f(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnCalleeAfterNpe#f(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnCalleeAfterNpe#h(I)I"

achates_tv_active_leaf "active:ownership.OwnCalleeAfterNpe#h(I)I:0" ["ownership.OwnCalleeAfterNpe#h(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#h(I)I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#h(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#h(I)I:0") "ownership.OwnCalleeAfterNpe#h(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnCalleeAfterNpe#h(I)I") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#h(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#h(I)I:0") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#h(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#h(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnCalleeAfterNpe#h(I)I" (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#h(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnCalleeAfterNpe#h(I)I" (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#h(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnCalleeAfterNpe#h(I)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnCalleeAfterNpe#h(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#h(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#h(I)I:0") "ownership.OwnCalleeAfterNpe#h(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#h(I)I:0") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#h(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAfterNpe#h(I)I:0") "ownership.OwnCalleeAfterNpe#h(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnCalleeAfterNpe#h(I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnCalleeAfterNpe#afterNpe(I)I" _root_.ownership.OwnCalleeAfterNpe.afterNpe

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnCalleeAfterNpe#afterNpeGood(I)I" _root_.ownership.OwnCalleeAfterNpe.afterNpeGood

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnCalleeAfterNpe#dead([II)I" _root_.ownership.OwnCalleeAfterNpe.dead

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnCalleeAfterNpe#f(I)I" _root_.ownership.OwnCalleeAfterNpe.f

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnCalleeAfterNpe#h(I)I" _root_.ownership.OwnCalleeAfterNpe.h

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCalleeAfterNpe#f(I)I" _root_.ownership.OwnCalleeAfterNpe.f _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCalleeAfterNpe#f(I)I" _root_.ownership.OwnCalleeAfterNpe.f _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnCalleeAfterNpe#f(I)I"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.const,expr.load,expr.newarray,op.icmpgt,op.notnull,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnCalleeAfterNpe.f.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnCalleeAfterNpe#f(I)I" _root_.ownership.OwnCalleeAfterNpe.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCalleeAfterNpe#afterNpe(I)I" _root_.ownership.OwnCalleeAfterNpe.afterNpe _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCalleeAfterNpe#afterNpe(I)I" _root_.ownership.OwnCalleeAfterNpe.afterNpe _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnCalleeAfterNpe#afterNpe(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnCalleeAfterNpe.afterNpe.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnCalleeAfterNpe#afterNpe(I)I" _root_.ownership.OwnCalleeAfterNpe.afterNpe [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "ownership.OwnCalleeAfterNpe#h(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem ownership.OwnCalleeAfterNpe.h.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnCalleeAfterNpe#h(I)I" _root_.ownership.OwnCalleeAfterNpe.h [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCalleeAfterNpe#afterNpeGood(I)I" _root_.ownership.OwnCalleeAfterNpe.afterNpeGood _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCalleeAfterNpe#afterNpeGood(I)I" _root_.ownership.OwnCalleeAfterNpe.afterNpeGood _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnCalleeAfterNpe#afterNpeGood(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnCalleeAfterNpe.afterNpeGood.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnCalleeAfterNpe#afterNpeGood(I)I" _root_.ownership.OwnCalleeAfterNpe.afterNpeGood [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCalleeAfterNpe#dead([II)I" _root_.ownership.OwnCalleeAfterNpe.dead _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCalleeAfterNpe#dead([II)I" _root_.ownership.OwnCalleeAfterNpe.dead _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnCalleeAfterNpe#dead([II)I"
-- tv-kinds: call.static,cond.nullcmp,expr.const,expr.load,op.isnull,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnCalleeAfterNpe.dead.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnCalleeAfterNpe#dead([II)I" _root_.ownership.OwnCalleeAfterNpe.dead [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
