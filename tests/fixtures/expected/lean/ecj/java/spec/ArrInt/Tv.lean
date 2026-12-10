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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrInt#fill(II)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrInt#load([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrInt#store([III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrInt#storeLoad([III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrInt#sum([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrInt#swap([III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrInt#zeroInit(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrInt#fill(II)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrInt#load([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrInt#store([III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrInt#storeLoad([III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrInt#sum([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrInt#swap([III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrInt#zeroInit(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrInt#fill(II)[I"

achates_tv_active_leaf "active:spec.ArrInt#fill(II)[I:0" ["spec.ArrInt#fill(II)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrInt#fill(II)[I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrInt#fill(II)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrInt#fill(II)[I:0") "spec.ArrInt#fill(II)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrInt#fill(II)[I") (achates_tv_active% "active:spec.ArrInt#fill(II)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#fill(II)[I:0") (achates_tv_active% "active:spec.ArrInt#fill(II)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#fill(II)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrInt#fill(II)[I" (achates_tv_active% "active:spec.ArrInt#fill(II)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrInt#fill(II)[I" (achates_tv_active% "active:spec.ArrInt#fill(II)[I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrInt#fill(II)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrInt#fill(II)[I"

achates_tv_route_record _root_.Ir.doc "spec.ArrInt#fill(II)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#fill(II)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#fill(II)[I:0") "spec.ArrInt#fill(II)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#fill(II)[I:0") (achates_tv_active% "active:spec.ArrInt#fill(II)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#fill(II)[I:0") "spec.ArrInt#fill(II)[I"

achates_tv_words _root_.Ir.doc "spec.ArrInt#fill(II)[I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrInt#load([II)I"

achates_tv_active_leaf "active:spec.ArrInt#load([II)I:0" ["spec.ArrInt#load([II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrInt#load([II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrInt#load([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrInt#load([II)I:0") "spec.ArrInt#load([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrInt#load([II)I") (achates_tv_active% "active:spec.ArrInt#load([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#load([II)I:0") (achates_tv_active% "active:spec.ArrInt#load([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#load([II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrInt#load([II)I" (achates_tv_active% "active:spec.ArrInt#load([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrInt#load([II)I" (achates_tv_active% "active:spec.ArrInt#load([II)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrInt#load([II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrInt#load([II)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrInt#load([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#load([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#load([II)I:0") "spec.ArrInt#load([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#load([II)I:0") (achates_tv_active% "active:spec.ArrInt#load([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#load([II)I:0") "spec.ArrInt#load([II)I"

achates_tv_words _root_.Ir.doc "spec.ArrInt#load([II)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrInt#store([III)V"

achates_tv_active_leaf "active:spec.ArrInt#store([III)V:0" ["spec.ArrInt#store([III)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrInt#store([III)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrInt#store([III)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrInt#store([III)V:0") "spec.ArrInt#store([III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrInt#store([III)V") (achates_tv_active% "active:spec.ArrInt#store([III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#store([III)V:0") (achates_tv_active% "active:spec.ArrInt#store([III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#store([III)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrInt#store([III)V" (achates_tv_active% "active:spec.ArrInt#store([III)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrInt#store([III)V" (achates_tv_active% "active:spec.ArrInt#store([III)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrInt#store([III)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrInt#store([III)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrInt#store([III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#store([III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#store([III)V:0") "spec.ArrInt#store([III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#store([III)V:0") (achates_tv_active% "active:spec.ArrInt#store([III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#store([III)V:0") "spec.ArrInt#store([III)V"

achates_tv_words _root_.Ir.doc "spec.ArrInt#store([III)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrInt#storeLoad([III)I"

achates_tv_active_leaf "active:spec.ArrInt#storeLoad([III)I:0" ["spec.ArrInt#storeLoad([III)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrInt#storeLoad([III)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrInt#storeLoad([III)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrInt#storeLoad([III)I:0") "spec.ArrInt#storeLoad([III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrInt#storeLoad([III)I") (achates_tv_active% "active:spec.ArrInt#storeLoad([III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#storeLoad([III)I:0") (achates_tv_active% "active:spec.ArrInt#storeLoad([III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#storeLoad([III)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrInt#storeLoad([III)I" (achates_tv_active% "active:spec.ArrInt#storeLoad([III)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrInt#storeLoad([III)I" (achates_tv_active% "active:spec.ArrInt#storeLoad([III)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrInt#storeLoad([III)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrInt#storeLoad([III)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrInt#storeLoad([III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#storeLoad([III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#storeLoad([III)I:0") "spec.ArrInt#storeLoad([III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#storeLoad([III)I:0") (achates_tv_active% "active:spec.ArrInt#storeLoad([III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#storeLoad([III)I:0") "spec.ArrInt#storeLoad([III)I"

achates_tv_words _root_.Ir.doc "spec.ArrInt#storeLoad([III)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrInt#sum([I)I"

achates_tv_active_leaf "active:spec.ArrInt#sum([I)I:0" ["spec.ArrInt#sum([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrInt#sum([I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrInt#sum([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrInt#sum([I)I:0") "spec.ArrInt#sum([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrInt#sum([I)I") (achates_tv_active% "active:spec.ArrInt#sum([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#sum([I)I:0") (achates_tv_active% "active:spec.ArrInt#sum([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#sum([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrInt#sum([I)I" (achates_tv_active% "active:spec.ArrInt#sum([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrInt#sum([I)I" (achates_tv_active% "active:spec.ArrInt#sum([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrInt#sum([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrInt#sum([I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrInt#sum([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#sum([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#sum([I)I:0") "spec.ArrInt#sum([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#sum([I)I:0") (achates_tv_active% "active:spec.ArrInt#sum([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#sum([I)I:0") "spec.ArrInt#sum([I)I"

achates_tv_words _root_.Ir.doc "spec.ArrInt#sum([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrInt#swap([III)V"

achates_tv_active_leaf "active:spec.ArrInt#swap([III)V:0" ["spec.ArrInt#swap([III)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrInt#swap([III)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrInt#swap([III)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrInt#swap([III)V:0") "spec.ArrInt#swap([III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrInt#swap([III)V") (achates_tv_active% "active:spec.ArrInt#swap([III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#swap([III)V:0") (achates_tv_active% "active:spec.ArrInt#swap([III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#swap([III)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrInt#swap([III)V" (achates_tv_active% "active:spec.ArrInt#swap([III)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrInt#swap([III)V" (achates_tv_active% "active:spec.ArrInt#swap([III)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrInt#swap([III)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrInt#swap([III)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrInt#swap([III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#swap([III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#swap([III)V:0") "spec.ArrInt#swap([III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#swap([III)V:0") (achates_tv_active% "active:spec.ArrInt#swap([III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#swap([III)V:0") "spec.ArrInt#swap([III)V"

achates_tv_words _root_.Ir.doc "spec.ArrInt#swap([III)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrInt#zeroInit(I)I"

achates_tv_active_leaf "active:spec.ArrInt#zeroInit(I)I:0" ["spec.ArrInt#zeroInit(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrInt#zeroInit(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrInt#zeroInit(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrInt#zeroInit(I)I:0") "spec.ArrInt#zeroInit(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrInt#zeroInit(I)I") (achates_tv_active% "active:spec.ArrInt#zeroInit(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#zeroInit(I)I:0") (achates_tv_active% "active:spec.ArrInt#zeroInit(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#zeroInit(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrInt#zeroInit(I)I" (achates_tv_active% "active:spec.ArrInt#zeroInit(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrInt#zeroInit(I)I" (achates_tv_active% "active:spec.ArrInt#zeroInit(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrInt#zeroInit(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrInt#zeroInit(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrInt#zeroInit(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#zeroInit(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#zeroInit(I)I:0") "spec.ArrInt#zeroInit(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#zeroInit(I)I:0") (achates_tv_active% "active:spec.ArrInt#zeroInit(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrInt#zeroInit(I)I:0") "spec.ArrInt#zeroInit(I)I"

achates_tv_words _root_.Ir.doc "spec.ArrInt#zeroInit(I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrInt.fill.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ArrInt.fill.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrInt.fill.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrInt.sum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ArrInt.sum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrInt.sum.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrInt.zeroInit.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ArrInt.zeroInit.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrInt.zeroInit.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrInt#fill(II)[I" _root_.spec.ArrInt.fill

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrInt#load([II)I" _root_.spec.ArrInt.load

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrInt#store([III)V" _root_.spec.ArrInt.store

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrInt#storeLoad([III)I" _root_.spec.ArrInt.storeLoad

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrInt#sum([I)I" _root_.spec.ArrInt.sum

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrInt#swap([III)V" _root_.spec.ArrInt.swap

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrInt#zeroInit(I)I" _root_.spec.ArrInt.zeroInit

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrInt#fill(II)[I" _root_.spec.ArrInt.fill _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrInt#fill(II)[I" _root_.spec.ArrInt.fill _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrInt#fill(II)[I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrInt.fill.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrInt#fill(II)[I" _root_.spec.ArrInt.fill [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrInt#load([II)I" _root_.spec.ArrInt.load _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrInt#load([II)I" _root_.spec.ArrInt.load _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrInt#load([II)I"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrInt.load.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrInt#load([II)I" _root_.spec.ArrInt.load [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrInt#store([III)V" _root_.spec.ArrInt.store _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrInt#store([III)V" _root_.spec.ArrInt.store _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrInt#store([III)V"
-- tv-kinds: expr.load,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrInt.store.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrInt#store([III)V" _root_.spec.ArrInt.store [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrInt#storeLoad([III)I" _root_.spec.ArrInt.storeLoad _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrInt#storeLoad([III)I" _root_.spec.ArrInt.storeLoad _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrInt#storeLoad([III)I"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrInt.storeLoad.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrInt#storeLoad([III)I" _root_.spec.ArrInt.storeLoad [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrInt#sum([I)I" _root_.spec.ArrInt.sum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrInt#sum([I)I" _root_.spec.ArrInt.sum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrInt#sum([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrInt.sum.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrInt#sum([I)I" _root_.spec.ArrInt.sum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrInt#swap([III)V" _root_.spec.ArrInt.swap _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrInt#swap([III)V" _root_.spec.ArrInt.swap _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrInt#swap([III)V"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrInt.swap.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrInt#swap([III)V" _root_.spec.ArrInt.swap [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrInt#zeroInit(I)I" _root_.spec.ArrInt.zeroInit _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrInt#zeroInit(I)I" _root_.spec.ArrInt.zeroInit _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrInt#zeroInit(I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,op.ior,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrInt.zeroInit.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrInt#zeroInit(I)I" _root_.spec.ArrInt.zeroInit [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
