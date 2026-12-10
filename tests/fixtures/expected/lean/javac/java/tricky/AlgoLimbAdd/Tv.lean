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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoLimbAdd#addInPlace([J[J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoLimbAdd#addLimbs([J[J[J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoLimbAdd#compareLimbs([J[J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoLimbAdd#halfLimbs([J[J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoLimbAdd#incrementLimbs([J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoLimbAdd#isZero([J)Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLimbAdd#addInPlace([J[J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLimbAdd#addLimbs([J[J[J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLimbAdd#compareLimbs([J[J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLimbAdd#halfLimbs([J[J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLimbAdd#incrementLimbs([J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLimbAdd#isZero([J)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoLimbAdd#addInPlace([J[J)J"

achates_tv_active_leaf "active:tricky.AlgoLimbAdd#addInPlace([J[J)J:0" ["tricky.AlgoLimbAdd#addInPlace([J[J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoLimbAdd#addInPlace([J[J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoLimbAdd#addInPlace([J[J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoLimbAdd#addInPlace([J[J)J:0") "tricky.AlgoLimbAdd#addInPlace([J[J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoLimbAdd#addInPlace([J[J)J") (achates_tv_active% "active:tricky.AlgoLimbAdd#addInPlace([J[J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAdd#addInPlace([J[J)J:0") (achates_tv_active% "active:tricky.AlgoLimbAdd#addInPlace([J[J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAdd#addInPlace([J[J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoLimbAdd#addInPlace([J[J)J" (achates_tv_active% "active:tricky.AlgoLimbAdd#addInPlace([J[J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoLimbAdd#addInPlace([J[J)J" (achates_tv_active% "active:tricky.AlgoLimbAdd#addInPlace([J[J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoLimbAdd#addInPlace([J[J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoLimbAdd#addInPlace([J[J)J"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoLimbAdd#addInPlace([J[J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAdd#addInPlace([J[J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAdd#addInPlace([J[J)J:0") "tricky.AlgoLimbAdd#addInPlace([J[J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAdd#addInPlace([J[J)J:0") (achates_tv_active% "active:tricky.AlgoLimbAdd#addInPlace([J[J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAdd#addInPlace([J[J)J:0") "tricky.AlgoLimbAdd#addInPlace([J[J)J"

achates_tv_words _root_.Ir.doc "tricky.AlgoLimbAdd#addInPlace([J[J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoLimbAdd#addLimbs([J[J[J)J"

achates_tv_active_leaf "active:tricky.AlgoLimbAdd#addLimbs([J[J[J)J:0" ["tricky.AlgoLimbAdd#addLimbs([J[J[J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoLimbAdd#addLimbs([J[J[J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoLimbAdd#addLimbs([J[J[J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoLimbAdd#addLimbs([J[J[J)J:0") "tricky.AlgoLimbAdd#addLimbs([J[J[J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoLimbAdd#addLimbs([J[J[J)J") (achates_tv_active% "active:tricky.AlgoLimbAdd#addLimbs([J[J[J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAdd#addLimbs([J[J[J)J:0") (achates_tv_active% "active:tricky.AlgoLimbAdd#addLimbs([J[J[J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAdd#addLimbs([J[J[J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoLimbAdd#addLimbs([J[J[J)J" (achates_tv_active% "active:tricky.AlgoLimbAdd#addLimbs([J[J[J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoLimbAdd#addLimbs([J[J[J)J" (achates_tv_active% "active:tricky.AlgoLimbAdd#addLimbs([J[J[J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoLimbAdd#addLimbs([J[J[J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoLimbAdd#addLimbs([J[J[J)J"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoLimbAdd#addLimbs([J[J[J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAdd#addLimbs([J[J[J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAdd#addLimbs([J[J[J)J:0") "tricky.AlgoLimbAdd#addLimbs([J[J[J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAdd#addLimbs([J[J[J)J:0") (achates_tv_active% "active:tricky.AlgoLimbAdd#addLimbs([J[J[J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAdd#addLimbs([J[J[J)J:0") "tricky.AlgoLimbAdd#addLimbs([J[J[J)J"

achates_tv_words _root_.Ir.doc "tricky.AlgoLimbAdd#addLimbs([J[J[J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoLimbAdd#compareLimbs([J[J)I"

achates_tv_active_leaf "active:tricky.AlgoLimbAdd#compareLimbs([J[J)I:0" ["tricky.AlgoLimbAdd#compareLimbs([J[J)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoLimbAdd#compareLimbs([J[J)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoLimbAdd#compareLimbs([J[J)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoLimbAdd#compareLimbs([J[J)I:0") "tricky.AlgoLimbAdd#compareLimbs([J[J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoLimbAdd#compareLimbs([J[J)I") (achates_tv_active% "active:tricky.AlgoLimbAdd#compareLimbs([J[J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAdd#compareLimbs([J[J)I:0") (achates_tv_active% "active:tricky.AlgoLimbAdd#compareLimbs([J[J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAdd#compareLimbs([J[J)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoLimbAdd#compareLimbs([J[J)I" (achates_tv_active% "active:tricky.AlgoLimbAdd#compareLimbs([J[J)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoLimbAdd#compareLimbs([J[J)I" (achates_tv_active% "active:tricky.AlgoLimbAdd#compareLimbs([J[J)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoLimbAdd#compareLimbs([J[J)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoLimbAdd#compareLimbs([J[J)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoLimbAdd#compareLimbs([J[J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAdd#compareLimbs([J[J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAdd#compareLimbs([J[J)I:0") "tricky.AlgoLimbAdd#compareLimbs([J[J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAdd#compareLimbs([J[J)I:0") (achates_tv_active% "active:tricky.AlgoLimbAdd#compareLimbs([J[J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAdd#compareLimbs([J[J)I:0") "tricky.AlgoLimbAdd#compareLimbs([J[J)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoLimbAdd#compareLimbs([J[J)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoLimbAdd#halfLimbs([J[J)J"

achates_tv_active_leaf "active:tricky.AlgoLimbAdd#halfLimbs([J[J)J:0" ["tricky.AlgoLimbAdd#halfLimbs([J[J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoLimbAdd#halfLimbs([J[J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoLimbAdd#halfLimbs([J[J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoLimbAdd#halfLimbs([J[J)J:0") "tricky.AlgoLimbAdd#halfLimbs([J[J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoLimbAdd#halfLimbs([J[J)J") (achates_tv_active% "active:tricky.AlgoLimbAdd#halfLimbs([J[J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAdd#halfLimbs([J[J)J:0") (achates_tv_active% "active:tricky.AlgoLimbAdd#halfLimbs([J[J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAdd#halfLimbs([J[J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoLimbAdd#halfLimbs([J[J)J" (achates_tv_active% "active:tricky.AlgoLimbAdd#halfLimbs([J[J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoLimbAdd#halfLimbs([J[J)J" (achates_tv_active% "active:tricky.AlgoLimbAdd#halfLimbs([J[J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoLimbAdd#halfLimbs([J[J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoLimbAdd#halfLimbs([J[J)J"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoLimbAdd#halfLimbs([J[J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAdd#halfLimbs([J[J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAdd#halfLimbs([J[J)J:0") "tricky.AlgoLimbAdd#halfLimbs([J[J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAdd#halfLimbs([J[J)J:0") (achates_tv_active% "active:tricky.AlgoLimbAdd#halfLimbs([J[J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAdd#halfLimbs([J[J)J:0") "tricky.AlgoLimbAdd#halfLimbs([J[J)J"

achates_tv_words _root_.Ir.doc "tricky.AlgoLimbAdd#halfLimbs([J[J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoLimbAdd#incrementLimbs([J)J"

achates_tv_active_leaf "active:tricky.AlgoLimbAdd#incrementLimbs([J)J:0" ["tricky.AlgoLimbAdd#incrementLimbs([J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoLimbAdd#incrementLimbs([J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoLimbAdd#incrementLimbs([J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoLimbAdd#incrementLimbs([J)J:0") "tricky.AlgoLimbAdd#incrementLimbs([J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoLimbAdd#incrementLimbs([J)J") (achates_tv_active% "active:tricky.AlgoLimbAdd#incrementLimbs([J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAdd#incrementLimbs([J)J:0") (achates_tv_active% "active:tricky.AlgoLimbAdd#incrementLimbs([J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAdd#incrementLimbs([J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoLimbAdd#incrementLimbs([J)J" (achates_tv_active% "active:tricky.AlgoLimbAdd#incrementLimbs([J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoLimbAdd#incrementLimbs([J)J" (achates_tv_active% "active:tricky.AlgoLimbAdd#incrementLimbs([J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoLimbAdd#incrementLimbs([J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoLimbAdd#incrementLimbs([J)J"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoLimbAdd#incrementLimbs([J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAdd#incrementLimbs([J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAdd#incrementLimbs([J)J:0") "tricky.AlgoLimbAdd#incrementLimbs([J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAdd#incrementLimbs([J)J:0") (achates_tv_active% "active:tricky.AlgoLimbAdd#incrementLimbs([J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAdd#incrementLimbs([J)J:0") "tricky.AlgoLimbAdd#incrementLimbs([J)J"

achates_tv_words _root_.Ir.doc "tricky.AlgoLimbAdd#incrementLimbs([J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoLimbAdd#isZero([J)Z"

achates_tv_active_leaf "active:tricky.AlgoLimbAdd#isZero([J)Z:0" ["tricky.AlgoLimbAdd#isZero([J)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoLimbAdd#isZero([J)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoLimbAdd#isZero([J)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoLimbAdd#isZero([J)Z:0") "tricky.AlgoLimbAdd#isZero([J)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoLimbAdd#isZero([J)Z") (achates_tv_active% "active:tricky.AlgoLimbAdd#isZero([J)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAdd#isZero([J)Z:0") (achates_tv_active% "active:tricky.AlgoLimbAdd#isZero([J)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAdd#isZero([J)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoLimbAdd#isZero([J)Z" (achates_tv_active% "active:tricky.AlgoLimbAdd#isZero([J)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoLimbAdd#isZero([J)Z" (achates_tv_active% "active:tricky.AlgoLimbAdd#isZero([J)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoLimbAdd#isZero([J)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoLimbAdd#isZero([J)Z"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoLimbAdd#isZero([J)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAdd#isZero([J)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAdd#isZero([J)Z:0") "tricky.AlgoLimbAdd#isZero([J)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAdd#isZero([J)Z:0") (achates_tv_active% "active:tricky.AlgoLimbAdd#isZero([J)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAdd#isZero([J)Z:0") "tricky.AlgoLimbAdd#isZero([J)Z"

achates_tv_words _root_.Ir.doc "tricky.AlgoLimbAdd#isZero([J)Z"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addInPlace.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addInPlace.loop0 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addInPlace.loop0 2
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addInPlace.loop0 3
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addInPlace.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addInPlace.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addInPlace.loop0 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addInPlace.loop0 2
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addInPlace.loop0 3
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addInPlace.loop0 4
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addInPlace.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addInPlace.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addInPlace.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addInPlace.loop0 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addInPlace.loop0 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addInPlace.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addInPlace.loop0 3
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addInPlace.loop0 3
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addInPlace.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addInPlace.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addInPlace.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addInPlace.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addInPlace.join1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addInPlace.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addInPlace.join2
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addInPlace.join3
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addInPlace.join3
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addInPlace.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addInPlace.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addInPlace.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addInPlace.join3
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addInPlace.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addInPlace.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addInPlace.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addLimbs.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addLimbs.loop0 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addLimbs.loop0 2
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addLimbs.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addLimbs.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addLimbs.loop0 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addLimbs.loop0 2
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addLimbs.loop0 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addLimbs.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addLimbs.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addLimbs.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addLimbs.loop0 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addLimbs.loop0 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addLimbs.loop0 2
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addLimbs.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addLimbs.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addLimbs.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addLimbs.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addLimbs.join1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addLimbs.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addLimbs.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addLimbs.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addLimbs.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addLimbs.join2
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addLimbs.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addLimbs.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.addLimbs.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.compareLimbs.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoLimbAdd.compareLimbs.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.compareLimbs.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.halfLimbs.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoLimbAdd.halfLimbs.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.halfLimbs.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.incrementLimbs.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoLimbAdd.incrementLimbs.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.incrementLimbs.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.isZero.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoLimbAdd.isZero.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAdd.isZero.loop1

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoLimbAdd#addInPlace([J[J)J" _root_.tricky.AlgoLimbAdd.addInPlace

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoLimbAdd#addLimbs([J[J[J)J" _root_.tricky.AlgoLimbAdd.addLimbs

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoLimbAdd#compareLimbs([J[J)I" _root_.tricky.AlgoLimbAdd.compareLimbs

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoLimbAdd#halfLimbs([J[J)J" _root_.tricky.AlgoLimbAdd.halfLimbs

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoLimbAdd#incrementLimbs([J)J" _root_.tricky.AlgoLimbAdd.incrementLimbs

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoLimbAdd#isZero([J)Z" _root_.tricky.AlgoLimbAdd.isZero

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLimbAdd#addInPlace([J[J)J" _root_.tricky.AlgoLimbAdd.addInPlace _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLimbAdd#addInPlace([J[J)J" _root_.tricky.AlgoLimbAdd.addInPlace _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoLimbAdd#addInPlace([J[J)J"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.iadd,op.icmpeq,op.icmpge,op.ladd,op.lcmp,op.lxor,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.J,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.AlgoLimbAdd.addInPlace.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoLimbAdd#addInPlace([J[J)J" _root_.tricky.AlgoLimbAdd.addInPlace [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLimbAdd#addLimbs([J[J[J)J" _root_.tricky.AlgoLimbAdd.addLimbs _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLimbAdd#addLimbs([J[J[J)J" _root_.tricky.AlgoLimbAdd.addLimbs _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoLimbAdd#addLimbs([J[J[J)J"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.ladd,op.lcmp,op.lor,op.lxor,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.J,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.AlgoLimbAdd.addLimbs.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoLimbAdd#addLimbs([J[J[J)J" _root_.tricky.AlgoLimbAdd.addLimbs [2] [(.nonnull 0), (.nonnull 1), (.nonnull 2), (.unshared 0), (.unshared 1), (.unshared 2), (.disjoint 0 1), (.disjoint 0 2), (.disjoint 1 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLimbAdd#compareLimbs([J[J)I" _root_.tricky.AlgoLimbAdd.compareLimbs _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLimbAdd#compareLimbs([J[J)I" _root_.tricky.AlgoLimbAdd.compareLimbs _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoLimbAdd#compareLimbs([J[J)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmplt,op.icmpne,op.isub,op.lcmp,op.lxor,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem tricky.AlgoLimbAdd.compareLimbs.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoLimbAdd#compareLimbs([J[J)I" _root_.tricky.AlgoLimbAdd.compareLimbs [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLimbAdd#halfLimbs([J[J)J" _root_.tricky.AlgoLimbAdd.halfLimbs _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLimbAdd#halfLimbs([J[J)J" _root_.tricky.AlgoLimbAdd.halfLimbs _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoLimbAdd#halfLimbs([J[J)J"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.ladd,op.land,op.lushr,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.J,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.AlgoLimbAdd.halfLimbs.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoLimbAdd#halfLimbs([J[J)J" _root_.tricky.AlgoLimbAdd.halfLimbs [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLimbAdd#incrementLimbs([J)J" _root_.tricky.AlgoLimbAdd.incrementLimbs _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLimbAdd#incrementLimbs([J)J" _root_.tricky.AlgoLimbAdd.incrementLimbs _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoLimbAdd#incrementLimbs([J)J"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpne,op.ladd,op.lcmp,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.J,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.AlgoLimbAdd.incrementLimbs.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoLimbAdd#incrementLimbs([J)J" _root_.tricky.AlgoLimbAdd.incrementLimbs [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLimbAdd#isZero([J)Z" _root_.tricky.AlgoLimbAdd.isZero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLimbAdd#isZero([J)Z" _root_.tricky.AlgoLimbAdd.isZero _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoLimbAdd#isZero([J)Z"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.icmpge,op.icmpne,op.lcmp,op.toBool,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.Z,type.arr
-- tv-covered: yes
theorem tricky.AlgoLimbAdd.isZero.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoLimbAdd#isZero([J)Z" _root_.tricky.AlgoLimbAdd.isZero [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
