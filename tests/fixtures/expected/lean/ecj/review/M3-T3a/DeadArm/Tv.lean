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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.DeadArm#deadArmWrites([I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.DeadArm#deadReturnArm([I[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.DeadArm#moveBothArms([[I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.DeadArm#nullAfterAssign([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.DeadArm#nullOfNull(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.DeadArm#nullTest([I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.DeadArm#deadArmWrites([I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.DeadArm#deadReturnArm([I[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.DeadArm#moveBothArms([[I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.DeadArm#nullAfterAssign([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.DeadArm#nullOfNull(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.DeadArm#nullTest([I)I"

achates_tv_activation_root _root_.Ir.doc "review.DeadArm#deadArmWrites([I[I)V"

achates_tv_active_leaf "active:review.DeadArm#deadArmWrites([I[I)V:0" ["review.DeadArm#deadArmWrites([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:review.DeadArm#deadArmWrites([I[I)V:0") 0

achates_tv_order (achates_tv_active% "active:review.DeadArm#deadArmWrites([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.DeadArm#deadArmWrites([I[I)V:0") "review.DeadArm#deadArmWrites([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.DeadArm#deadArmWrites([I[I)V") (achates_tv_active% "active:review.DeadArm#deadArmWrites([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadArm#deadArmWrites([I[I)V:0") (achates_tv_active% "active:review.DeadArm#deadArmWrites([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadArm#deadArmWrites([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.DeadArm#deadArmWrites([I[I)V" (achates_tv_active% "active:review.DeadArm#deadArmWrites([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.DeadArm#deadArmWrites([I[I)V" (achates_tv_active% "active:review.DeadArm#deadArmWrites([I[I)V:0")

achates_tv_reads _root_.Ir.doc "review.DeadArm#deadArmWrites([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "review.DeadArm#deadArmWrites([I[I)V"

achates_tv_route_record _root_.Ir.doc "review.DeadArm#deadArmWrites([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadArm#deadArmWrites([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadArm#deadArmWrites([I[I)V:0") "review.DeadArm#deadArmWrites([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadArm#deadArmWrites([I[I)V:0") (achates_tv_active% "active:review.DeadArm#deadArmWrites([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadArm#deadArmWrites([I[I)V:0") "review.DeadArm#deadArmWrites([I[I)V"

achates_tv_words _root_.Ir.doc "review.DeadArm#deadArmWrites([I[I)V"

achates_tv_activation_root _root_.Ir.doc "review.DeadArm#deadReturnArm([I[I)I"

achates_tv_active_leaf "active:review.DeadArm#deadReturnArm([I[I)I:0" ["review.DeadArm#deadReturnArm([I[I)I"]

achates_tv_order_key (achates_tv_active% "active:review.DeadArm#deadReturnArm([I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.DeadArm#deadReturnArm([I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.DeadArm#deadReturnArm([I[I)I:0") "review.DeadArm#deadReturnArm([I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.DeadArm#deadReturnArm([I[I)I") (achates_tv_active% "active:review.DeadArm#deadReturnArm([I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadArm#deadReturnArm([I[I)I:0") (achates_tv_active% "active:review.DeadArm#deadReturnArm([I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadArm#deadReturnArm([I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.DeadArm#deadReturnArm([I[I)I" (achates_tv_active% "active:review.DeadArm#deadReturnArm([I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.DeadArm#deadReturnArm([I[I)I" (achates_tv_active% "active:review.DeadArm#deadReturnArm([I[I)I:0")

achates_tv_reads _root_.Ir.doc "review.DeadArm#deadReturnArm([I[I)I"

achates_tv_empty_reads _root_.Ir.doc "review.DeadArm#deadReturnArm([I[I)I"

achates_tv_route_record _root_.Ir.doc "review.DeadArm#deadReturnArm([I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadArm#deadReturnArm([I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadArm#deadReturnArm([I[I)I:0") "review.DeadArm#deadReturnArm([I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadArm#deadReturnArm([I[I)I:0") (achates_tv_active% "active:review.DeadArm#deadReturnArm([I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadArm#deadReturnArm([I[I)I:0") "review.DeadArm#deadReturnArm([I[I)I"

achates_tv_words _root_.Ir.doc "review.DeadArm#deadReturnArm([I[I)I"

achates_tv_activation_root _root_.Ir.doc "review.DeadArm#moveBothArms([[I[I)V"

achates_tv_active_leaf "active:review.DeadArm#moveBothArms([[I[I)V:0" ["review.DeadArm#moveBothArms([[I[I)V"]

achates_tv_order_key (achates_tv_active% "active:review.DeadArm#moveBothArms([[I[I)V:0") 0

achates_tv_order (achates_tv_active% "active:review.DeadArm#moveBothArms([[I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.DeadArm#moveBothArms([[I[I)V:0") "review.DeadArm#moveBothArms([[I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.DeadArm#moveBothArms([[I[I)V") (achates_tv_active% "active:review.DeadArm#moveBothArms([[I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadArm#moveBothArms([[I[I)V:0") (achates_tv_active% "active:review.DeadArm#moveBothArms([[I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadArm#moveBothArms([[I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.DeadArm#moveBothArms([[I[I)V" (achates_tv_active% "active:review.DeadArm#moveBothArms([[I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.DeadArm#moveBothArms([[I[I)V" (achates_tv_active% "active:review.DeadArm#moveBothArms([[I[I)V:0")

achates_tv_reads _root_.Ir.doc "review.DeadArm#moveBothArms([[I[I)V"

achates_tv_empty_reads _root_.Ir.doc "review.DeadArm#moveBothArms([[I[I)V"

achates_tv_route_record _root_.Ir.doc "review.DeadArm#moveBothArms([[I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadArm#moveBothArms([[I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadArm#moveBothArms([[I[I)V:0") "review.DeadArm#moveBothArms([[I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadArm#moveBothArms([[I[I)V:0") (achates_tv_active% "active:review.DeadArm#moveBothArms([[I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadArm#moveBothArms([[I[I)V:0") "review.DeadArm#moveBothArms([[I[I)V"

achates_tv_words _root_.Ir.doc "review.DeadArm#moveBothArms([[I[I)V"

achates_tv_activation_root _root_.Ir.doc "review.DeadArm#nullAfterAssign([II)I"

achates_tv_active_leaf "active:review.DeadArm#nullAfterAssign([II)I:0" ["review.DeadArm#nullAfterAssign([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.DeadArm#nullAfterAssign([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.DeadArm#nullAfterAssign([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.DeadArm#nullAfterAssign([II)I:0") "review.DeadArm#nullAfterAssign([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.DeadArm#nullAfterAssign([II)I") (achates_tv_active% "active:review.DeadArm#nullAfterAssign([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadArm#nullAfterAssign([II)I:0") (achates_tv_active% "active:review.DeadArm#nullAfterAssign([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadArm#nullAfterAssign([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.DeadArm#nullAfterAssign([II)I" (achates_tv_active% "active:review.DeadArm#nullAfterAssign([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.DeadArm#nullAfterAssign([II)I" (achates_tv_active% "active:review.DeadArm#nullAfterAssign([II)I:0")

achates_tv_reads _root_.Ir.doc "review.DeadArm#nullAfterAssign([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.DeadArm#nullAfterAssign([II)I"

achates_tv_route_record _root_.Ir.doc "review.DeadArm#nullAfterAssign([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadArm#nullAfterAssign([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadArm#nullAfterAssign([II)I:0") "review.DeadArm#nullAfterAssign([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadArm#nullAfterAssign([II)I:0") (achates_tv_active% "active:review.DeadArm#nullAfterAssign([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadArm#nullAfterAssign([II)I:0") "review.DeadArm#nullAfterAssign([II)I"

achates_tv_words _root_.Ir.doc "review.DeadArm#nullAfterAssign([II)I"

achates_tv_activation_root _root_.Ir.doc "review.DeadArm#nullOfNull(I)I"

achates_tv_active_leaf "active:review.DeadArm#nullOfNull(I)I:0" ["review.DeadArm#nullOfNull(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.DeadArm#nullOfNull(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.DeadArm#nullOfNull(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.DeadArm#nullOfNull(I)I:0") "review.DeadArm#nullOfNull(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.DeadArm#nullOfNull(I)I") (achates_tv_active% "active:review.DeadArm#nullOfNull(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadArm#nullOfNull(I)I:0") (achates_tv_active% "active:review.DeadArm#nullOfNull(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadArm#nullOfNull(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.DeadArm#nullOfNull(I)I" (achates_tv_active% "active:review.DeadArm#nullOfNull(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.DeadArm#nullOfNull(I)I" (achates_tv_active% "active:review.DeadArm#nullOfNull(I)I:0")

achates_tv_reads _root_.Ir.doc "review.DeadArm#nullOfNull(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.DeadArm#nullOfNull(I)I"

achates_tv_route_record _root_.Ir.doc "review.DeadArm#nullOfNull(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadArm#nullOfNull(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadArm#nullOfNull(I)I:0") "review.DeadArm#nullOfNull(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadArm#nullOfNull(I)I:0") (achates_tv_active% "active:review.DeadArm#nullOfNull(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadArm#nullOfNull(I)I:0") "review.DeadArm#nullOfNull(I)I"

achates_tv_words _root_.Ir.doc "review.DeadArm#nullOfNull(I)I"

achates_tv_activation_root _root_.Ir.doc "review.DeadArm#nullTest([I)I"

achates_tv_active_leaf "active:review.DeadArm#nullTest([I)I:0" ["review.DeadArm#nullTest([I)I"]

achates_tv_order_key (achates_tv_active% "active:review.DeadArm#nullTest([I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.DeadArm#nullTest([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.DeadArm#nullTest([I)I:0") "review.DeadArm#nullTest([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.DeadArm#nullTest([I)I") (achates_tv_active% "active:review.DeadArm#nullTest([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadArm#nullTest([I)I:0") (achates_tv_active% "active:review.DeadArm#nullTest([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadArm#nullTest([I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.DeadArm#nullTest([I)I" (achates_tv_active% "active:review.DeadArm#nullTest([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.DeadArm#nullTest([I)I" (achates_tv_active% "active:review.DeadArm#nullTest([I)I:0")

achates_tv_reads _root_.Ir.doc "review.DeadArm#nullTest([I)I"

achates_tv_empty_reads _root_.Ir.doc "review.DeadArm#nullTest([I)I"

achates_tv_route_record _root_.Ir.doc "review.DeadArm#nullTest([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadArm#nullTest([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadArm#nullTest([I)I:0") "review.DeadArm#nullTest([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadArm#nullTest([I)I:0") (achates_tv_active% "active:review.DeadArm#nullTest([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadArm#nullTest([I)I:0") "review.DeadArm#nullTest([I)I"

achates_tv_words _root_.Ir.doc "review.DeadArm#nullTest([I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.DeadArm#deadArmWrites([I[I)V" _root_.review.DeadArm.deadArmWrites

achates_tv_scalar_entry _root_.Ir.doc "review.DeadArm#deadReturnArm([I[I)I" _root_.review.DeadArm.deadReturnArm

achates_tv_scalar_entry _root_.Ir.doc "review.DeadArm#moveBothArms([[I[I)V" _root_.review.DeadArm.moveBothArms

achates_tv_scalar_entry _root_.Ir.doc "review.DeadArm#nullAfterAssign([II)I" _root_.review.DeadArm.nullAfterAssign

achates_tv_scalar_entry _root_.Ir.doc "review.DeadArm#nullOfNull(I)I" _root_.review.DeadArm.nullOfNull

achates_tv_scalar_entry _root_.Ir.doc "review.DeadArm#nullTest([I)I" _root_.review.DeadArm.nullTest

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.DeadArm#deadArmWrites([I[I)V" _root_.review.DeadArm.deadArmWrites _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.DeadArm#deadArmWrites([I[I)V" _root_.review.DeadArm.deadArmWrites _root_.Sem.Tv.Direction.backward

-- tv-method: "review.DeadArm#deadArmWrites([I[I)V"
-- tv-kinds: cond.nullcmp,expr.const,expr.load,op.isnull,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.DeadArm.deadArmWrites.tv : _root_.Sem.tv _root_.Ir.doc "review.DeadArm#deadArmWrites([I[I)V" _root_.review.DeadArm.deadArmWrites [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.DeadArm#deadReturnArm([I[I)I" _root_.review.DeadArm.deadReturnArm _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.DeadArm#deadReturnArm([I[I)I" _root_.review.DeadArm.deadReturnArm _root_.Sem.Tv.Direction.backward

-- tv-method: "review.DeadArm#deadReturnArm([I[I)I"
-- tv-kinds: cond.nullcmp,expr.const,expr.load,op.isnull,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.DeadArm.deadReturnArm.tv : _root_.Sem.tv _root_.Ir.doc "review.DeadArm#deadReturnArm([I[I)I" _root_.review.DeadArm.deadReturnArm [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.DeadArm#moveBothArms([[I[I)V" _root_.review.DeadArm.moveBothArms _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.DeadArm#moveBothArms([[I[I)V" _root_.review.DeadArm.moveBothArms _root_.Sem.Tv.Direction.backward

-- tv-method: "review.DeadArm#moveBothArms([[I[I)V"
-- tv-kinds: cond.nullcmp,expr.const,expr.load,expr.newarray,op.notnull,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.DeadArm.moveBothArms.tv : _root_.Sem.tv _root_.Ir.doc "review.DeadArm#moveBothArms([[I[I)V" _root_.review.DeadArm.moveBothArms [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.DeadArm#nullAfterAssign([II)I" _root_.review.DeadArm.nullAfterAssign _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.DeadArm#nullAfterAssign([II)I" _root_.review.DeadArm.nullAfterAssign _root_.Sem.Tv.Direction.backward

-- tv-method: "review.DeadArm#nullAfterAssign([II)I"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.const,expr.load,op.icmpgt,op.isnull,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.DeadArm.nullAfterAssign.tv : _root_.Sem.tv _root_.Ir.doc "review.DeadArm#nullAfterAssign([II)I" _root_.review.DeadArm.nullAfterAssign [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.DeadArm#nullOfNull(I)I" _root_.review.DeadArm.nullOfNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.DeadArm#nullOfNull(I)I" _root_.review.DeadArm.nullOfNull _root_.Sem.Tv.Direction.backward

-- tv-method: "review.DeadArm#nullOfNull(I)I"
-- tv-kinds: cond.nullcmp,expr.const,expr.load,op.isnull,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.DeadArm.nullOfNull.tv : _root_.Sem.tv _root_.Ir.doc "review.DeadArm#nullOfNull(I)I" _root_.review.DeadArm.nullOfNull [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.DeadArm#nullTest([I)I" _root_.review.DeadArm.nullTest _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.DeadArm#nullTest([I)I" _root_.review.DeadArm.nullTest _root_.Sem.Tv.Direction.backward

-- tv-method: "review.DeadArm#nullTest([I)I"
-- tv-kinds: cond.nullcmp,expr.alen,expr.const,expr.load,op.isnull,place.local,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.DeadArm.nullTest.tv : _root_.Sem.tv _root_.Ir.doc "review.DeadArm#nullTest([I)I" _root_.review.DeadArm.nullTest [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
