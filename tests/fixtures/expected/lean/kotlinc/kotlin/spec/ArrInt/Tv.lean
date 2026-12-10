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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrIntKt#fill(II)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrIntKt#load([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrIntKt#store([III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrIntKt#storeLoad([III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrIntKt#sum([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrIntKt#swap([III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrIntKt#zeroInit(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrIntKt#fill(II)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrIntKt#load([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrIntKt#store([III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrIntKt#storeLoad([III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrIntKt#sum([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrIntKt#swap([III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrIntKt#zeroInit(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrIntKt#fill(II)[I"

achates_tv_active_leaf "active:spec.ArrIntKt#fill(II)[I:0" ["spec.ArrIntKt#fill(II)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrIntKt#fill(II)[I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrIntKt#fill(II)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrIntKt#fill(II)[I:0") "spec.ArrIntKt#fill(II)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrIntKt#fill(II)[I") (achates_tv_active% "active:spec.ArrIntKt#fill(II)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#fill(II)[I:0") (achates_tv_active% "active:spec.ArrIntKt#fill(II)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#fill(II)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrIntKt#fill(II)[I" (achates_tv_active% "active:spec.ArrIntKt#fill(II)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrIntKt#fill(II)[I" (achates_tv_active% "active:spec.ArrIntKt#fill(II)[I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrIntKt#fill(II)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrIntKt#fill(II)[I"

achates_tv_route_record _root_.Ir.doc "spec.ArrIntKt#fill(II)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#fill(II)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#fill(II)[I:0") "spec.ArrIntKt#fill(II)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#fill(II)[I:0") (achates_tv_active% "active:spec.ArrIntKt#fill(II)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#fill(II)[I:0") "spec.ArrIntKt#fill(II)[I"

achates_tv_words _root_.Ir.doc "spec.ArrIntKt#fill(II)[I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrIntKt#load([II)I"

achates_tv_active_leaf "active:spec.ArrIntKt#load([II)I:0" ["spec.ArrIntKt#load([II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrIntKt#load([II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrIntKt#load([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrIntKt#load([II)I:0") "spec.ArrIntKt#load([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrIntKt#load([II)I") (achates_tv_active% "active:spec.ArrIntKt#load([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#load([II)I:0") (achates_tv_active% "active:spec.ArrIntKt#load([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#load([II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrIntKt#load([II)I" (achates_tv_active% "active:spec.ArrIntKt#load([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrIntKt#load([II)I" (achates_tv_active% "active:spec.ArrIntKt#load([II)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrIntKt#load([II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrIntKt#load([II)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrIntKt#load([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#load([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#load([II)I:0") "spec.ArrIntKt#load([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#load([II)I:0") (achates_tv_active% "active:spec.ArrIntKt#load([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#load([II)I:0") "spec.ArrIntKt#load([II)I"

achates_tv_words _root_.Ir.doc "spec.ArrIntKt#load([II)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrIntKt#store([III)V"

achates_tv_active_leaf "active:spec.ArrIntKt#store([III)V:0" ["spec.ArrIntKt#store([III)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrIntKt#store([III)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrIntKt#store([III)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrIntKt#store([III)V:0") "spec.ArrIntKt#store([III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrIntKt#store([III)V") (achates_tv_active% "active:spec.ArrIntKt#store([III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#store([III)V:0") (achates_tv_active% "active:spec.ArrIntKt#store([III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#store([III)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrIntKt#store([III)V" (achates_tv_active% "active:spec.ArrIntKt#store([III)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrIntKt#store([III)V" (achates_tv_active% "active:spec.ArrIntKt#store([III)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrIntKt#store([III)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrIntKt#store([III)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrIntKt#store([III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#store([III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#store([III)V:0") "spec.ArrIntKt#store([III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#store([III)V:0") (achates_tv_active% "active:spec.ArrIntKt#store([III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#store([III)V:0") "spec.ArrIntKt#store([III)V"

achates_tv_words _root_.Ir.doc "spec.ArrIntKt#store([III)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrIntKt#storeLoad([III)I"

achates_tv_active_leaf "active:spec.ArrIntKt#storeLoad([III)I:0" ["spec.ArrIntKt#storeLoad([III)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrIntKt#storeLoad([III)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrIntKt#storeLoad([III)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrIntKt#storeLoad([III)I:0") "spec.ArrIntKt#storeLoad([III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrIntKt#storeLoad([III)I") (achates_tv_active% "active:spec.ArrIntKt#storeLoad([III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#storeLoad([III)I:0") (achates_tv_active% "active:spec.ArrIntKt#storeLoad([III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#storeLoad([III)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrIntKt#storeLoad([III)I" (achates_tv_active% "active:spec.ArrIntKt#storeLoad([III)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrIntKt#storeLoad([III)I" (achates_tv_active% "active:spec.ArrIntKt#storeLoad([III)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrIntKt#storeLoad([III)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrIntKt#storeLoad([III)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrIntKt#storeLoad([III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#storeLoad([III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#storeLoad([III)I:0") "spec.ArrIntKt#storeLoad([III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#storeLoad([III)I:0") (achates_tv_active% "active:spec.ArrIntKt#storeLoad([III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#storeLoad([III)I:0") "spec.ArrIntKt#storeLoad([III)I"

achates_tv_words _root_.Ir.doc "spec.ArrIntKt#storeLoad([III)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrIntKt#sum([I)I"

achates_tv_active_leaf "active:spec.ArrIntKt#sum([I)I:0" ["spec.ArrIntKt#sum([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrIntKt#sum([I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrIntKt#sum([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrIntKt#sum([I)I:0") "spec.ArrIntKt#sum([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrIntKt#sum([I)I") (achates_tv_active% "active:spec.ArrIntKt#sum([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#sum([I)I:0") (achates_tv_active% "active:spec.ArrIntKt#sum([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#sum([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrIntKt#sum([I)I" (achates_tv_active% "active:spec.ArrIntKt#sum([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrIntKt#sum([I)I" (achates_tv_active% "active:spec.ArrIntKt#sum([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrIntKt#sum([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrIntKt#sum([I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrIntKt#sum([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#sum([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#sum([I)I:0") "spec.ArrIntKt#sum([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#sum([I)I:0") (achates_tv_active% "active:spec.ArrIntKt#sum([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#sum([I)I:0") "spec.ArrIntKt#sum([I)I"

achates_tv_words _root_.Ir.doc "spec.ArrIntKt#sum([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrIntKt#swap([III)V"

achates_tv_active_leaf "active:spec.ArrIntKt#swap([III)V:0" ["spec.ArrIntKt#swap([III)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrIntKt#swap([III)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrIntKt#swap([III)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrIntKt#swap([III)V:0") "spec.ArrIntKt#swap([III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrIntKt#swap([III)V") (achates_tv_active% "active:spec.ArrIntKt#swap([III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#swap([III)V:0") (achates_tv_active% "active:spec.ArrIntKt#swap([III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#swap([III)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrIntKt#swap([III)V" (achates_tv_active% "active:spec.ArrIntKt#swap([III)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrIntKt#swap([III)V" (achates_tv_active% "active:spec.ArrIntKt#swap([III)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrIntKt#swap([III)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrIntKt#swap([III)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrIntKt#swap([III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#swap([III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#swap([III)V:0") "spec.ArrIntKt#swap([III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#swap([III)V:0") (achates_tv_active% "active:spec.ArrIntKt#swap([III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#swap([III)V:0") "spec.ArrIntKt#swap([III)V"

achates_tv_words _root_.Ir.doc "spec.ArrIntKt#swap([III)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrIntKt#zeroInit(I)I"

achates_tv_active_leaf "active:spec.ArrIntKt#zeroInit(I)I:0" ["spec.ArrIntKt#zeroInit(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrIntKt#zeroInit(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrIntKt#zeroInit(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrIntKt#zeroInit(I)I:0") "spec.ArrIntKt#zeroInit(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrIntKt#zeroInit(I)I") (achates_tv_active% "active:spec.ArrIntKt#zeroInit(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#zeroInit(I)I:0") (achates_tv_active% "active:spec.ArrIntKt#zeroInit(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#zeroInit(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrIntKt#zeroInit(I)I" (achates_tv_active% "active:spec.ArrIntKt#zeroInit(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrIntKt#zeroInit(I)I" (achates_tv_active% "active:spec.ArrIntKt#zeroInit(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrIntKt#zeroInit(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrIntKt#zeroInit(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrIntKt#zeroInit(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#zeroInit(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#zeroInit(I)I:0") "spec.ArrIntKt#zeroInit(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#zeroInit(I)I:0") (achates_tv_active% "active:spec.ArrIntKt#zeroInit(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrIntKt#zeroInit(I)I:0") "spec.ArrIntKt#zeroInit(I)I"

achates_tv_words _root_.Ir.doc "spec.ArrIntKt#zeroInit(I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrIntKt.fill.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ArrIntKt.fill.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrIntKt.fill.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrIntKt.sum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ArrIntKt.sum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrIntKt.sum.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrIntKt.zeroInit.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ArrIntKt.zeroInit.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrIntKt.zeroInit.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrIntKt#fill(II)[I" _root_.spec.ArrIntKt.fill

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrIntKt#load([II)I" _root_.spec.ArrIntKt.load

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrIntKt#store([III)V" _root_.spec.ArrIntKt.store

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrIntKt#storeLoad([III)I" _root_.spec.ArrIntKt.storeLoad

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrIntKt#sum([I)I" _root_.spec.ArrIntKt.sum

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrIntKt#swap([III)V" _root_.spec.ArrIntKt.swap

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrIntKt#zeroInit(I)I" _root_.spec.ArrIntKt.zeroInit

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrIntKt#fill(II)[I" _root_.spec.ArrIntKt.fill _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrIntKt#fill(II)[I" _root_.spec.ArrIntKt.fill _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrIntKt#fill(II)[I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrIntKt.fill.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrIntKt#fill(II)[I" _root_.spec.ArrIntKt.fill [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrIntKt#load([II)I" _root_.spec.ArrIntKt.load _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrIntKt#load([II)I" _root_.spec.ArrIntKt.load _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrIntKt#load([II)I"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrIntKt.load.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrIntKt#load([II)I" _root_.spec.ArrIntKt.load [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrIntKt#store([III)V" _root_.spec.ArrIntKt.store _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrIntKt#store([III)V" _root_.spec.ArrIntKt.store _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrIntKt#store([III)V"
-- tv-kinds: expr.load,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrIntKt.store.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrIntKt#store([III)V" _root_.spec.ArrIntKt.store [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrIntKt#storeLoad([III)I" _root_.spec.ArrIntKt.storeLoad _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrIntKt#storeLoad([III)I" _root_.spec.ArrIntKt.storeLoad _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrIntKt#storeLoad([III)I"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrIntKt.storeLoad.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrIntKt#storeLoad([III)I" _root_.spec.ArrIntKt.storeLoad [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrIntKt#sum([I)I" _root_.spec.ArrIntKt.sum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrIntKt#sum([I)I" _root_.spec.ArrIntKt.sum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrIntKt#sum([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrIntKt.sum.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrIntKt#sum([I)I" _root_.spec.ArrIntKt.sum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrIntKt#swap([III)V" _root_.spec.ArrIntKt.swap _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrIntKt#swap([III)V" _root_.spec.ArrIntKt.swap _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrIntKt#swap([III)V"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrIntKt.swap.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrIntKt#swap([III)V" _root_.spec.ArrIntKt.swap [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrIntKt#zeroInit(I)I" _root_.spec.ArrIntKt.zeroInit _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrIntKt#zeroInit(I)I" _root_.spec.ArrIntKt.zeroInit _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrIntKt#zeroInit(I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,op.ior,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrIntKt.zeroInit.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrIntKt#zeroInit(I)I" _root_.spec.ArrIntKt.zeroInit [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
