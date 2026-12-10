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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Switches#fallThroughMove([[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Switches#freshFromArms(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Switches#lenSelector([[I[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Switches#onlyDefaultLeaves([[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Switches#sameInEveryArm([[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Switches#switchInLoop([[II)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Switches#fallThroughMove([[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Switches#freshFromArms(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Switches#lenSelector([[I[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Switches#onlyDefaultLeaves([[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Switches#sameInEveryArm([[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Switches#switchInLoop([[II)V"

achates_tv_activation_root _root_.Ir.doc "review.Switches#fallThroughMove([[II)V"

achates_tv_active_leaf "active:review.Switches#fallThroughMove([[II)V:0" ["review.Switches#fallThroughMove([[II)V"]

achates_tv_order_key (achates_tv_active% "active:review.Switches#fallThroughMove([[II)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Switches#fallThroughMove([[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Switches#fallThroughMove([[II)V:0") "review.Switches#fallThroughMove([[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Switches#fallThroughMove([[II)V") (achates_tv_active% "active:review.Switches#fallThroughMove([[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#fallThroughMove([[II)V:0") (achates_tv_active% "active:review.Switches#fallThroughMove([[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#fallThroughMove([[II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Switches#fallThroughMove([[II)V" (achates_tv_active% "active:review.Switches#fallThroughMove([[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Switches#fallThroughMove([[II)V" (achates_tv_active% "active:review.Switches#fallThroughMove([[II)V:0")

achates_tv_reads _root_.Ir.doc "review.Switches#fallThroughMove([[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.Switches#fallThroughMove([[II)V"

achates_tv_route_record _root_.Ir.doc "review.Switches#fallThroughMove([[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#fallThroughMove([[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#fallThroughMove([[II)V:0") "review.Switches#fallThroughMove([[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#fallThroughMove([[II)V:0") (achates_tv_active% "active:review.Switches#fallThroughMove([[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#fallThroughMove([[II)V:0") "review.Switches#fallThroughMove([[II)V"

achates_tv_words _root_.Ir.doc "review.Switches#fallThroughMove([[II)V"

achates_tv_activation_root _root_.Ir.doc "review.Switches#freshFromArms(I)[I"

achates_tv_active_leaf "active:review.Switches#freshFromArms(I)[I:0" ["review.Switches#freshFromArms(I)[I"]

achates_tv_order_key (achates_tv_active% "active:review.Switches#freshFromArms(I)[I:0") 0

achates_tv_order (achates_tv_active% "active:review.Switches#freshFromArms(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Switches#freshFromArms(I)[I:0") "review.Switches#freshFromArms(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Switches#freshFromArms(I)[I") (achates_tv_active% "active:review.Switches#freshFromArms(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#freshFromArms(I)[I:0") (achates_tv_active% "active:review.Switches#freshFromArms(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#freshFromArms(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "review.Switches#freshFromArms(I)[I" (achates_tv_active% "active:review.Switches#freshFromArms(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Switches#freshFromArms(I)[I" (achates_tv_active% "active:review.Switches#freshFromArms(I)[I:0")

achates_tv_reads _root_.Ir.doc "review.Switches#freshFromArms(I)[I"

achates_tv_empty_reads _root_.Ir.doc "review.Switches#freshFromArms(I)[I"

achates_tv_route_record _root_.Ir.doc "review.Switches#freshFromArms(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#freshFromArms(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#freshFromArms(I)[I:0") "review.Switches#freshFromArms(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#freshFromArms(I)[I:0") (achates_tv_active% "active:review.Switches#freshFromArms(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#freshFromArms(I)[I:0") "review.Switches#freshFromArms(I)[I"

achates_tv_words _root_.Ir.doc "review.Switches#freshFromArms(I)[I"

achates_tv_activation_root _root_.Ir.doc "review.Switches#lenSelector([[I[I)I"

achates_tv_active_leaf "active:review.Switches#lenSelector([[I[I)I:0" ["review.Switches#lenSelector([[I[I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Switches#lenSelector([[I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Switches#lenSelector([[I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Switches#lenSelector([[I[I)I:0") "review.Switches#lenSelector([[I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Switches#lenSelector([[I[I)I") (achates_tv_active% "active:review.Switches#lenSelector([[I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#lenSelector([[I[I)I:0") (achates_tv_active% "active:review.Switches#lenSelector([[I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#lenSelector([[I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Switches#lenSelector([[I[I)I" (achates_tv_active% "active:review.Switches#lenSelector([[I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Switches#lenSelector([[I[I)I" (achates_tv_active% "active:review.Switches#lenSelector([[I[I)I:0")

achates_tv_reads _root_.Ir.doc "review.Switches#lenSelector([[I[I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Switches#lenSelector([[I[I)I"

achates_tv_route_record _root_.Ir.doc "review.Switches#lenSelector([[I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#lenSelector([[I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#lenSelector([[I[I)I:0") "review.Switches#lenSelector([[I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#lenSelector([[I[I)I:0") (achates_tv_active% "active:review.Switches#lenSelector([[I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#lenSelector([[I[I)I:0") "review.Switches#lenSelector([[I[I)I"

achates_tv_words _root_.Ir.doc "review.Switches#lenSelector([[I[I)I"

achates_tv_activation_root _root_.Ir.doc "review.Switches#onlyDefaultLeaves([[II)V"

achates_tv_active_leaf "active:review.Switches#onlyDefaultLeaves([[II)V:0" ["review.Switches#onlyDefaultLeaves([[II)V"]

achates_tv_order_key (achates_tv_active% "active:review.Switches#onlyDefaultLeaves([[II)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Switches#onlyDefaultLeaves([[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Switches#onlyDefaultLeaves([[II)V:0") "review.Switches#onlyDefaultLeaves([[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Switches#onlyDefaultLeaves([[II)V") (achates_tv_active% "active:review.Switches#onlyDefaultLeaves([[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#onlyDefaultLeaves([[II)V:0") (achates_tv_active% "active:review.Switches#onlyDefaultLeaves([[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#onlyDefaultLeaves([[II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Switches#onlyDefaultLeaves([[II)V" (achates_tv_active% "active:review.Switches#onlyDefaultLeaves([[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Switches#onlyDefaultLeaves([[II)V" (achates_tv_active% "active:review.Switches#onlyDefaultLeaves([[II)V:0")

achates_tv_reads _root_.Ir.doc "review.Switches#onlyDefaultLeaves([[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.Switches#onlyDefaultLeaves([[II)V"

achates_tv_route_record _root_.Ir.doc "review.Switches#onlyDefaultLeaves([[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#onlyDefaultLeaves([[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#onlyDefaultLeaves([[II)V:0") "review.Switches#onlyDefaultLeaves([[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#onlyDefaultLeaves([[II)V:0") (achates_tv_active% "active:review.Switches#onlyDefaultLeaves([[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#onlyDefaultLeaves([[II)V:0") "review.Switches#onlyDefaultLeaves([[II)V"

achates_tv_words _root_.Ir.doc "review.Switches#onlyDefaultLeaves([[II)V"

achates_tv_activation_root _root_.Ir.doc "review.Switches#sameInEveryArm([[II)V"

achates_tv_active_leaf "active:review.Switches#sameInEveryArm([[II)V:0" ["review.Switches#sameInEveryArm([[II)V"]

achates_tv_order_key (achates_tv_active% "active:review.Switches#sameInEveryArm([[II)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Switches#sameInEveryArm([[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Switches#sameInEveryArm([[II)V:0") "review.Switches#sameInEveryArm([[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Switches#sameInEveryArm([[II)V") (achates_tv_active% "active:review.Switches#sameInEveryArm([[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#sameInEveryArm([[II)V:0") (achates_tv_active% "active:review.Switches#sameInEveryArm([[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#sameInEveryArm([[II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Switches#sameInEveryArm([[II)V" (achates_tv_active% "active:review.Switches#sameInEveryArm([[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Switches#sameInEveryArm([[II)V" (achates_tv_active% "active:review.Switches#sameInEveryArm([[II)V:0")

achates_tv_reads _root_.Ir.doc "review.Switches#sameInEveryArm([[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.Switches#sameInEveryArm([[II)V"

achates_tv_route_record _root_.Ir.doc "review.Switches#sameInEveryArm([[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#sameInEveryArm([[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#sameInEveryArm([[II)V:0") "review.Switches#sameInEveryArm([[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#sameInEveryArm([[II)V:0") (achates_tv_active% "active:review.Switches#sameInEveryArm([[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#sameInEveryArm([[II)V:0") "review.Switches#sameInEveryArm([[II)V"

achates_tv_words _root_.Ir.doc "review.Switches#sameInEveryArm([[II)V"

achates_tv_activation_root _root_.Ir.doc "review.Switches#switchInLoop([[II)V"

achates_tv_active_leaf "active:review.Switches#switchInLoop([[II)V:0" ["review.Switches#switchInLoop([[II)V"]

achates_tv_order_key (achates_tv_active% "active:review.Switches#switchInLoop([[II)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Switches#switchInLoop([[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Switches#switchInLoop([[II)V:0") "review.Switches#switchInLoop([[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Switches#switchInLoop([[II)V") (achates_tv_active% "active:review.Switches#switchInLoop([[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#switchInLoop([[II)V:0") (achates_tv_active% "active:review.Switches#switchInLoop([[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#switchInLoop([[II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Switches#switchInLoop([[II)V" (achates_tv_active% "active:review.Switches#switchInLoop([[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Switches#switchInLoop([[II)V" (achates_tv_active% "active:review.Switches#switchInLoop([[II)V:0")

achates_tv_reads _root_.Ir.doc "review.Switches#switchInLoop([[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.Switches#switchInLoop([[II)V"

achates_tv_route_record _root_.Ir.doc "review.Switches#switchInLoop([[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#switchInLoop([[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#switchInLoop([[II)V:0") "review.Switches#switchInLoop([[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#switchInLoop([[II)V:0") (achates_tv_active% "active:review.Switches#switchInLoop([[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#switchInLoop([[II)V:0") "review.Switches#switchInLoop([[II)V"

achates_tv_words _root_.Ir.doc "review.Switches#switchInLoop([[II)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Switches.switchInLoop.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Switches.switchInLoop.loop0 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Switches.switchInLoop.loop0 2
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Switches.switchInLoop.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Switches.switchInLoop.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Switches.switchInLoop.loop0 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Switches.switchInLoop.loop0 2
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Switches.switchInLoop.loop0 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Switches.switchInLoop.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Switches.switchInLoop.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Switches.switchInLoop.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Switches.switchInLoop.loop0 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Switches.switchInLoop.loop0 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Switches.switchInLoop.loop0 2
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Switches.switchInLoop.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Switches.switchInLoop.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Switches.switchInLoop.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Switches.switchInLoop.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Switches.switchInLoop.join1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Switches.switchInLoop.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Switches.switchInLoop.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Switches.switchInLoop.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Switches.switchInLoop.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Switches.switchInLoop.join2
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Switches.switchInLoop.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Switches.switchInLoop.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Switches.switchInLoop.loop0 "all"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Switches#fallThroughMove([[II)V" _root_.review.Switches.fallThroughMove

achates_tv_scalar_entry _root_.Ir.doc "review.Switches#freshFromArms(I)[I" _root_.review.Switches.freshFromArms

achates_tv_scalar_entry _root_.Ir.doc "review.Switches#lenSelector([[I[I)I" _root_.review.Switches.lenSelector

achates_tv_scalar_entry _root_.Ir.doc "review.Switches#onlyDefaultLeaves([[II)V" _root_.review.Switches.onlyDefaultLeaves

achates_tv_scalar_entry _root_.Ir.doc "review.Switches#sameInEveryArm([[II)V" _root_.review.Switches.sameInEveryArm

achates_tv_scalar_entry _root_.Ir.doc "review.Switches#switchInLoop([[II)V" _root_.review.Switches.switchInLoop

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Switches#fallThroughMove([[II)V" _root_.review.Switches.fallThroughMove _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Switches#fallThroughMove([[II)V" _root_.review.Switches.fallThroughMove _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Switches#fallThroughMove([[II)V"
-- tv-kinds: expr.binop,expr.const,expr.load,expr.newarray,op.iand,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,stmt.switch,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Switches.fallThroughMove.tv : _root_.Sem.tv _root_.Ir.doc "review.Switches#fallThroughMove([[II)V" _root_.review.Switches.fallThroughMove [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Switches#freshFromArms(I)[I" _root_.review.Switches.freshFromArms _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Switches#freshFromArms(I)[I" _root_.review.Switches.freshFromArms _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Switches#freshFromArms(I)[I"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.return,stmt.switch,type.I,type.arr
-- tv-covered: yes
theorem review.Switches.freshFromArms.tv : _root_.Sem.tv _root_.Ir.doc "review.Switches#freshFromArms(I)[I" _root_.review.Switches.freshFromArms [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Switches#lenSelector([[I[I)I" _root_.review.Switches.lenSelector _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Switches#lenSelector([[I[I)I" _root_.review.Switches.lenSelector _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Switches#lenSelector([[I[I)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,op.iand,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,stmt.switch,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Switches.lenSelector.tv : _root_.Sem.tv _root_.Ir.doc "review.Switches#lenSelector([[I[I)I" _root_.review.Switches.lenSelector [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Switches#onlyDefaultLeaves([[II)V" _root_.review.Switches.onlyDefaultLeaves _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Switches#onlyDefaultLeaves([[II)V" _root_.review.Switches.onlyDefaultLeaves _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Switches#onlyDefaultLeaves([[II)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,stmt.switch,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Switches.onlyDefaultLeaves.tv : _root_.Sem.tv _root_.Ir.doc "review.Switches#onlyDefaultLeaves([[II)V" _root_.review.Switches.onlyDefaultLeaves [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Switches#sameInEveryArm([[II)V" _root_.review.Switches.sameInEveryArm _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Switches#sameInEveryArm([[II)V" _root_.review.Switches.sameInEveryArm _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Switches#sameInEveryArm([[II)V"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,stmt.switch,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Switches.sameInEveryArm.tv : _root_.Sem.tv _root_.Ir.doc "review.Switches#sameInEveryArm([[II)V" _root_.review.Switches.sameInEveryArm [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Switches#switchInLoop([[II)V" _root_.review.Switches.switchInLoop _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Switches#switchInLoop([[II)V" _root_.review.Switches.switchInLoop _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Switches#switchInLoop([[II)V"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.iand,op.icmpge,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,stmt.switch,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Switches.switchInLoop.tv : _root_.Sem.tv _root_.Ir.doc "review.Switches#switchInLoop([[II)V" _root_.review.Switches.switchInLoop [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
