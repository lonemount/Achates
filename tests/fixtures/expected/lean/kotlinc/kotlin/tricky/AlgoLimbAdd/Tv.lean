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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoLimbAddKt#addInPlace([J[J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoLimbAddKt#addLimbs([J[J[J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoLimbAddKt#compareLimbs([J[J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoLimbAddKt#halfLimbs([J[J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoLimbAddKt#incrementLimbs([J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoLimbAddKt#isZero([J)Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLimbAddKt#addInPlace([J[J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLimbAddKt#addLimbs([J[J[J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLimbAddKt#compareLimbs([J[J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLimbAddKt#halfLimbs([J[J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLimbAddKt#incrementLimbs([J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLimbAddKt#isZero([J)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoLimbAddKt#addInPlace([J[J)J"

achates_tv_active_leaf "active:tricky.AlgoLimbAddKt#addInPlace([J[J)J:0" ["tricky.AlgoLimbAddKt#addInPlace([J[J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoLimbAddKt#addInPlace([J[J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoLimbAddKt#addInPlace([J[J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoLimbAddKt#addInPlace([J[J)J:0") "tricky.AlgoLimbAddKt#addInPlace([J[J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoLimbAddKt#addInPlace([J[J)J") (achates_tv_active% "active:tricky.AlgoLimbAddKt#addInPlace([J[J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAddKt#addInPlace([J[J)J:0") (achates_tv_active% "active:tricky.AlgoLimbAddKt#addInPlace([J[J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAddKt#addInPlace([J[J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoLimbAddKt#addInPlace([J[J)J" (achates_tv_active% "active:tricky.AlgoLimbAddKt#addInPlace([J[J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoLimbAddKt#addInPlace([J[J)J" (achates_tv_active% "active:tricky.AlgoLimbAddKt#addInPlace([J[J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoLimbAddKt#addInPlace([J[J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoLimbAddKt#addInPlace([J[J)J"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoLimbAddKt#addInPlace([J[J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAddKt#addInPlace([J[J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAddKt#addInPlace([J[J)J:0") "tricky.AlgoLimbAddKt#addInPlace([J[J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAddKt#addInPlace([J[J)J:0") (achates_tv_active% "active:tricky.AlgoLimbAddKt#addInPlace([J[J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAddKt#addInPlace([J[J)J:0") "tricky.AlgoLimbAddKt#addInPlace([J[J)J"

achates_tv_words _root_.Ir.doc "tricky.AlgoLimbAddKt#addInPlace([J[J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoLimbAddKt#addLimbs([J[J[J)J"

achates_tv_active_leaf "active:tricky.AlgoLimbAddKt#addLimbs([J[J[J)J:0" ["tricky.AlgoLimbAddKt#addLimbs([J[J[J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoLimbAddKt#addLimbs([J[J[J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoLimbAddKt#addLimbs([J[J[J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoLimbAddKt#addLimbs([J[J[J)J:0") "tricky.AlgoLimbAddKt#addLimbs([J[J[J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoLimbAddKt#addLimbs([J[J[J)J") (achates_tv_active% "active:tricky.AlgoLimbAddKt#addLimbs([J[J[J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAddKt#addLimbs([J[J[J)J:0") (achates_tv_active% "active:tricky.AlgoLimbAddKt#addLimbs([J[J[J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAddKt#addLimbs([J[J[J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoLimbAddKt#addLimbs([J[J[J)J" (achates_tv_active% "active:tricky.AlgoLimbAddKt#addLimbs([J[J[J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoLimbAddKt#addLimbs([J[J[J)J" (achates_tv_active% "active:tricky.AlgoLimbAddKt#addLimbs([J[J[J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoLimbAddKt#addLimbs([J[J[J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoLimbAddKt#addLimbs([J[J[J)J"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoLimbAddKt#addLimbs([J[J[J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAddKt#addLimbs([J[J[J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAddKt#addLimbs([J[J[J)J:0") "tricky.AlgoLimbAddKt#addLimbs([J[J[J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAddKt#addLimbs([J[J[J)J:0") (achates_tv_active% "active:tricky.AlgoLimbAddKt#addLimbs([J[J[J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAddKt#addLimbs([J[J[J)J:0") "tricky.AlgoLimbAddKt#addLimbs([J[J[J)J"

achates_tv_words _root_.Ir.doc "tricky.AlgoLimbAddKt#addLimbs([J[J[J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoLimbAddKt#compareLimbs([J[J)I"

achates_tv_active_leaf "active:tricky.AlgoLimbAddKt#compareLimbs([J[J)I:0" ["tricky.AlgoLimbAddKt#compareLimbs([J[J)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoLimbAddKt#compareLimbs([J[J)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoLimbAddKt#compareLimbs([J[J)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoLimbAddKt#compareLimbs([J[J)I:0") "tricky.AlgoLimbAddKt#compareLimbs([J[J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoLimbAddKt#compareLimbs([J[J)I") (achates_tv_active% "active:tricky.AlgoLimbAddKt#compareLimbs([J[J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAddKt#compareLimbs([J[J)I:0") (achates_tv_active% "active:tricky.AlgoLimbAddKt#compareLimbs([J[J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAddKt#compareLimbs([J[J)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoLimbAddKt#compareLimbs([J[J)I" (achates_tv_active% "active:tricky.AlgoLimbAddKt#compareLimbs([J[J)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoLimbAddKt#compareLimbs([J[J)I" (achates_tv_active% "active:tricky.AlgoLimbAddKt#compareLimbs([J[J)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoLimbAddKt#compareLimbs([J[J)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoLimbAddKt#compareLimbs([J[J)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoLimbAddKt#compareLimbs([J[J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAddKt#compareLimbs([J[J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAddKt#compareLimbs([J[J)I:0") "tricky.AlgoLimbAddKt#compareLimbs([J[J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAddKt#compareLimbs([J[J)I:0") (achates_tv_active% "active:tricky.AlgoLimbAddKt#compareLimbs([J[J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAddKt#compareLimbs([J[J)I:0") "tricky.AlgoLimbAddKt#compareLimbs([J[J)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoLimbAddKt#compareLimbs([J[J)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoLimbAddKt#halfLimbs([J[J)J"

achates_tv_active_leaf "active:tricky.AlgoLimbAddKt#halfLimbs([J[J)J:0" ["tricky.AlgoLimbAddKt#halfLimbs([J[J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoLimbAddKt#halfLimbs([J[J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoLimbAddKt#halfLimbs([J[J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoLimbAddKt#halfLimbs([J[J)J:0") "tricky.AlgoLimbAddKt#halfLimbs([J[J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoLimbAddKt#halfLimbs([J[J)J") (achates_tv_active% "active:tricky.AlgoLimbAddKt#halfLimbs([J[J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAddKt#halfLimbs([J[J)J:0") (achates_tv_active% "active:tricky.AlgoLimbAddKt#halfLimbs([J[J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAddKt#halfLimbs([J[J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoLimbAddKt#halfLimbs([J[J)J" (achates_tv_active% "active:tricky.AlgoLimbAddKt#halfLimbs([J[J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoLimbAddKt#halfLimbs([J[J)J" (achates_tv_active% "active:tricky.AlgoLimbAddKt#halfLimbs([J[J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoLimbAddKt#halfLimbs([J[J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoLimbAddKt#halfLimbs([J[J)J"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoLimbAddKt#halfLimbs([J[J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAddKt#halfLimbs([J[J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAddKt#halfLimbs([J[J)J:0") "tricky.AlgoLimbAddKt#halfLimbs([J[J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAddKt#halfLimbs([J[J)J:0") (achates_tv_active% "active:tricky.AlgoLimbAddKt#halfLimbs([J[J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAddKt#halfLimbs([J[J)J:0") "tricky.AlgoLimbAddKt#halfLimbs([J[J)J"

achates_tv_words _root_.Ir.doc "tricky.AlgoLimbAddKt#halfLimbs([J[J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoLimbAddKt#incrementLimbs([J)J"

achates_tv_active_leaf "active:tricky.AlgoLimbAddKt#incrementLimbs([J)J:0" ["tricky.AlgoLimbAddKt#incrementLimbs([J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoLimbAddKt#incrementLimbs([J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoLimbAddKt#incrementLimbs([J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoLimbAddKt#incrementLimbs([J)J:0") "tricky.AlgoLimbAddKt#incrementLimbs([J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoLimbAddKt#incrementLimbs([J)J") (achates_tv_active% "active:tricky.AlgoLimbAddKt#incrementLimbs([J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAddKt#incrementLimbs([J)J:0") (achates_tv_active% "active:tricky.AlgoLimbAddKt#incrementLimbs([J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAddKt#incrementLimbs([J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoLimbAddKt#incrementLimbs([J)J" (achates_tv_active% "active:tricky.AlgoLimbAddKt#incrementLimbs([J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoLimbAddKt#incrementLimbs([J)J" (achates_tv_active% "active:tricky.AlgoLimbAddKt#incrementLimbs([J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoLimbAddKt#incrementLimbs([J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoLimbAddKt#incrementLimbs([J)J"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoLimbAddKt#incrementLimbs([J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAddKt#incrementLimbs([J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAddKt#incrementLimbs([J)J:0") "tricky.AlgoLimbAddKt#incrementLimbs([J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAddKt#incrementLimbs([J)J:0") (achates_tv_active% "active:tricky.AlgoLimbAddKt#incrementLimbs([J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAddKt#incrementLimbs([J)J:0") "tricky.AlgoLimbAddKt#incrementLimbs([J)J"

achates_tv_words _root_.Ir.doc "tricky.AlgoLimbAddKt#incrementLimbs([J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoLimbAddKt#isZero([J)Z"

achates_tv_active_leaf "active:tricky.AlgoLimbAddKt#isZero([J)Z:0" ["tricky.AlgoLimbAddKt#isZero([J)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoLimbAddKt#isZero([J)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoLimbAddKt#isZero([J)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoLimbAddKt#isZero([J)Z:0") "tricky.AlgoLimbAddKt#isZero([J)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoLimbAddKt#isZero([J)Z") (achates_tv_active% "active:tricky.AlgoLimbAddKt#isZero([J)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAddKt#isZero([J)Z:0") (achates_tv_active% "active:tricky.AlgoLimbAddKt#isZero([J)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAddKt#isZero([J)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoLimbAddKt#isZero([J)Z" (achates_tv_active% "active:tricky.AlgoLimbAddKt#isZero([J)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoLimbAddKt#isZero([J)Z" (achates_tv_active% "active:tricky.AlgoLimbAddKt#isZero([J)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoLimbAddKt#isZero([J)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoLimbAddKt#isZero([J)Z"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoLimbAddKt#isZero([J)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAddKt#isZero([J)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAddKt#isZero([J)Z:0") "tricky.AlgoLimbAddKt#isZero([J)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAddKt#isZero([J)Z:0") (achates_tv_active% "active:tricky.AlgoLimbAddKt#isZero([J)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoLimbAddKt#isZero([J)Z:0") "tricky.AlgoLimbAddKt#isZero([J)Z"

achates_tv_words _root_.Ir.doc "tricky.AlgoLimbAddKt#isZero([J)Z"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addInPlace.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addInPlace.loop0 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addInPlace.loop0 2
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addInPlace.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addInPlace.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addInPlace.loop0 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addInPlace.loop0 2
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addInPlace.loop0 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addInPlace.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addInPlace.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addInPlace.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addInPlace.loop0 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addInPlace.loop0 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addInPlace.loop0 2
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addInPlace.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addInPlace.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addInPlace.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addInPlace.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addInPlace.join1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addInPlace.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addInPlace.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addInPlace.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addInPlace.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addInPlace.join2
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addInPlace.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addInPlace.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addInPlace.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addLimbs.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addLimbs.loop0 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addLimbs.loop0 2
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addLimbs.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addLimbs.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addLimbs.loop0 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addLimbs.loop0 2
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addLimbs.loop0 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addLimbs.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addLimbs.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addLimbs.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addLimbs.loop0 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addLimbs.loop0 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addLimbs.loop0 2
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addLimbs.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addLimbs.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addLimbs.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addLimbs.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addLimbs.join1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addLimbs.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addLimbs.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addLimbs.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addLimbs.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addLimbs.join2
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addLimbs.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addLimbs.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.addLimbs.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.compareLimbs.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoLimbAddKt.compareLimbs.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.compareLimbs.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.halfLimbs.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoLimbAddKt.halfLimbs.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.halfLimbs.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.incrementLimbs.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoLimbAddKt.incrementLimbs.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.incrementLimbs.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.isZero.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoLimbAddKt.isZero.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoLimbAddKt.isZero.loop1

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoLimbAddKt#addInPlace([J[J)J" _root_.tricky.AlgoLimbAddKt.addInPlace

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoLimbAddKt#addLimbs([J[J[J)J" _root_.tricky.AlgoLimbAddKt.addLimbs

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoLimbAddKt#compareLimbs([J[J)I" _root_.tricky.AlgoLimbAddKt.compareLimbs

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoLimbAddKt#halfLimbs([J[J)J" _root_.tricky.AlgoLimbAddKt.halfLimbs

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoLimbAddKt#incrementLimbs([J)J" _root_.tricky.AlgoLimbAddKt.incrementLimbs

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoLimbAddKt#isZero([J)Z" _root_.tricky.AlgoLimbAddKt.isZero

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLimbAddKt#addInPlace([J[J)J" _root_.tricky.AlgoLimbAddKt.addInPlace _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLimbAddKt#addInPlace([J[J)J" _root_.tricky.AlgoLimbAddKt.addInPlace _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoLimbAddKt#addInPlace([J[J)J"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.ladd,op.lcmp,op.lxor,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.J,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.AlgoLimbAddKt.addInPlace.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoLimbAddKt#addInPlace([J[J)J" _root_.tricky.AlgoLimbAddKt.addInPlace [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLimbAddKt#addLimbs([J[J[J)J" _root_.tricky.AlgoLimbAddKt.addLimbs _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLimbAddKt#addLimbs([J[J[J)J" _root_.tricky.AlgoLimbAddKt.addLimbs _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoLimbAddKt#addLimbs([J[J[J)J"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.ladd,op.lcmp,op.lor,op.lxor,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.J,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.AlgoLimbAddKt.addLimbs.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoLimbAddKt#addLimbs([J[J[J)J" _root_.tricky.AlgoLimbAddKt.addLimbs [2] [(.nonnull 0), (.nonnull 1), (.nonnull 2), (.unshared 0), (.unshared 1), (.unshared 2), (.disjoint 0 1), (.disjoint 0 2), (.disjoint 1 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLimbAddKt#compareLimbs([J[J)I" _root_.tricky.AlgoLimbAddKt.compareLimbs _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLimbAddKt#compareLimbs([J[J)I" _root_.tricky.AlgoLimbAddKt.compareLimbs _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoLimbAddKt#compareLimbs([J[J)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmplt,op.icmpne,op.isub,op.lcmp,op.lxor,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem tricky.AlgoLimbAddKt.compareLimbs.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoLimbAddKt#compareLimbs([J[J)I" _root_.tricky.AlgoLimbAddKt.compareLimbs [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLimbAddKt#halfLimbs([J[J)J" _root_.tricky.AlgoLimbAddKt.halfLimbs _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLimbAddKt#halfLimbs([J[J)J" _root_.tricky.AlgoLimbAddKt.halfLimbs _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoLimbAddKt#halfLimbs([J[J)J"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.ladd,op.land,op.lushr,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.J,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.AlgoLimbAddKt.halfLimbs.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoLimbAddKt#halfLimbs([J[J)J" _root_.tricky.AlgoLimbAddKt.halfLimbs [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLimbAddKt#incrementLimbs([J)J" _root_.tricky.AlgoLimbAddKt.incrementLimbs _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLimbAddKt#incrementLimbs([J)J" _root_.tricky.AlgoLimbAddKt.incrementLimbs _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoLimbAddKt#incrementLimbs([J)J"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpne,op.ladd,op.lcmp,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.J,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.AlgoLimbAddKt.incrementLimbs.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoLimbAddKt#incrementLimbs([J)J" _root_.tricky.AlgoLimbAddKt.incrementLimbs [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLimbAddKt#isZero([J)Z" _root_.tricky.AlgoLimbAddKt.isZero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoLimbAddKt#isZero([J)Z" _root_.tricky.AlgoLimbAddKt.isZero _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoLimbAddKt#isZero([J)Z"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.icmpge,op.icmpne,op.lcmp,op.toBool,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.Z,type.arr
-- tv-covered: yes
theorem tricky.AlgoLimbAddKt.isZero.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoLimbAddKt#isZero([J)Z" _root_.tricky.AlgoLimbAddKt.isZero [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
