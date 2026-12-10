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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrCharKt#fresh(II)[C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrCharKt#increment([CI)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrCharKt#load([CI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrCharKt#loadChar([CI)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrCharKt#roundTrip([CII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrCharKt#store([CII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrCharKt#storeChar([CIC)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrCharKt#sum([C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrCharKt#upperInPlace([C)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCharKt#fresh(II)[C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCharKt#increment([CI)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCharKt#load([CI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCharKt#loadChar([CI)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCharKt#roundTrip([CII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCharKt#store([CII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCharKt#storeChar([CIC)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCharKt#sum([C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCharKt#upperInPlace([C)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrCharKt#fresh(II)[C"

achates_tv_active_leaf "active:spec.ArrCharKt#fresh(II)[C:0" ["spec.ArrCharKt#fresh(II)[C"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrCharKt#fresh(II)[C:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrCharKt#fresh(II)[C:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrCharKt#fresh(II)[C:0") "spec.ArrCharKt#fresh(II)[C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrCharKt#fresh(II)[C") (achates_tv_active% "active:spec.ArrCharKt#fresh(II)[C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#fresh(II)[C:0") (achates_tv_active% "active:spec.ArrCharKt#fresh(II)[C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#fresh(II)[C:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrCharKt#fresh(II)[C" (achates_tv_active% "active:spec.ArrCharKt#fresh(II)[C:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrCharKt#fresh(II)[C" (achates_tv_active% "active:spec.ArrCharKt#fresh(II)[C:0")

achates_tv_reads _root_.Ir.doc "spec.ArrCharKt#fresh(II)[C"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrCharKt#fresh(II)[C"

achates_tv_route_record _root_.Ir.doc "spec.ArrCharKt#fresh(II)[C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#fresh(II)[C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#fresh(II)[C:0") "spec.ArrCharKt#fresh(II)[C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#fresh(II)[C:0") (achates_tv_active% "active:spec.ArrCharKt#fresh(II)[C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#fresh(II)[C:0") "spec.ArrCharKt#fresh(II)[C"

achates_tv_words _root_.Ir.doc "spec.ArrCharKt#fresh(II)[C"

achates_tv_activation_root _root_.Ir.doc "spec.ArrCharKt#increment([CI)V"

achates_tv_active_leaf "active:spec.ArrCharKt#increment([CI)V:0" ["spec.ArrCharKt#increment([CI)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrCharKt#increment([CI)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrCharKt#increment([CI)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrCharKt#increment([CI)V:0") "spec.ArrCharKt#increment([CI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrCharKt#increment([CI)V") (achates_tv_active% "active:spec.ArrCharKt#increment([CI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#increment([CI)V:0") (achates_tv_active% "active:spec.ArrCharKt#increment([CI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#increment([CI)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrCharKt#increment([CI)V" (achates_tv_active% "active:spec.ArrCharKt#increment([CI)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrCharKt#increment([CI)V" (achates_tv_active% "active:spec.ArrCharKt#increment([CI)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrCharKt#increment([CI)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrCharKt#increment([CI)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrCharKt#increment([CI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#increment([CI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#increment([CI)V:0") "spec.ArrCharKt#increment([CI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#increment([CI)V:0") (achates_tv_active% "active:spec.ArrCharKt#increment([CI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#increment([CI)V:0") "spec.ArrCharKt#increment([CI)V"

achates_tv_words _root_.Ir.doc "spec.ArrCharKt#increment([CI)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrCharKt#load([CI)I"

achates_tv_active_leaf "active:spec.ArrCharKt#load([CI)I:0" ["spec.ArrCharKt#load([CI)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrCharKt#load([CI)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrCharKt#load([CI)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrCharKt#load([CI)I:0") "spec.ArrCharKt#load([CI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrCharKt#load([CI)I") (achates_tv_active% "active:spec.ArrCharKt#load([CI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#load([CI)I:0") (achates_tv_active% "active:spec.ArrCharKt#load([CI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#load([CI)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrCharKt#load([CI)I" (achates_tv_active% "active:spec.ArrCharKt#load([CI)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrCharKt#load([CI)I" (achates_tv_active% "active:spec.ArrCharKt#load([CI)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrCharKt#load([CI)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrCharKt#load([CI)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrCharKt#load([CI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#load([CI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#load([CI)I:0") "spec.ArrCharKt#load([CI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#load([CI)I:0") (achates_tv_active% "active:spec.ArrCharKt#load([CI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#load([CI)I:0") "spec.ArrCharKt#load([CI)I"

achates_tv_words _root_.Ir.doc "spec.ArrCharKt#load([CI)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrCharKt#loadChar([CI)C"

achates_tv_active_leaf "active:spec.ArrCharKt#loadChar([CI)C:0" ["spec.ArrCharKt#loadChar([CI)C"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrCharKt#loadChar([CI)C:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrCharKt#loadChar([CI)C:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrCharKt#loadChar([CI)C:0") "spec.ArrCharKt#loadChar([CI)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrCharKt#loadChar([CI)C") (achates_tv_active% "active:spec.ArrCharKt#loadChar([CI)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#loadChar([CI)C:0") (achates_tv_active% "active:spec.ArrCharKt#loadChar([CI)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#loadChar([CI)C:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrCharKt#loadChar([CI)C" (achates_tv_active% "active:spec.ArrCharKt#loadChar([CI)C:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrCharKt#loadChar([CI)C" (achates_tv_active% "active:spec.ArrCharKt#loadChar([CI)C:0")

achates_tv_reads _root_.Ir.doc "spec.ArrCharKt#loadChar([CI)C"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrCharKt#loadChar([CI)C"

achates_tv_route_record _root_.Ir.doc "spec.ArrCharKt#loadChar([CI)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#loadChar([CI)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#loadChar([CI)C:0") "spec.ArrCharKt#loadChar([CI)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#loadChar([CI)C:0") (achates_tv_active% "active:spec.ArrCharKt#loadChar([CI)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#loadChar([CI)C:0") "spec.ArrCharKt#loadChar([CI)C"

achates_tv_words _root_.Ir.doc "spec.ArrCharKt#loadChar([CI)C"

achates_tv_activation_root _root_.Ir.doc "spec.ArrCharKt#roundTrip([CII)I"

achates_tv_active_leaf "active:spec.ArrCharKt#roundTrip([CII)I:0" ["spec.ArrCharKt#roundTrip([CII)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrCharKt#roundTrip([CII)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrCharKt#roundTrip([CII)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrCharKt#roundTrip([CII)I:0") "spec.ArrCharKt#roundTrip([CII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrCharKt#roundTrip([CII)I") (achates_tv_active% "active:spec.ArrCharKt#roundTrip([CII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#roundTrip([CII)I:0") (achates_tv_active% "active:spec.ArrCharKt#roundTrip([CII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#roundTrip([CII)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrCharKt#roundTrip([CII)I" (achates_tv_active% "active:spec.ArrCharKt#roundTrip([CII)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrCharKt#roundTrip([CII)I" (achates_tv_active% "active:spec.ArrCharKt#roundTrip([CII)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrCharKt#roundTrip([CII)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrCharKt#roundTrip([CII)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrCharKt#roundTrip([CII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#roundTrip([CII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#roundTrip([CII)I:0") "spec.ArrCharKt#roundTrip([CII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#roundTrip([CII)I:0") (achates_tv_active% "active:spec.ArrCharKt#roundTrip([CII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#roundTrip([CII)I:0") "spec.ArrCharKt#roundTrip([CII)I"

achates_tv_words _root_.Ir.doc "spec.ArrCharKt#roundTrip([CII)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrCharKt#store([CII)V"

achates_tv_active_leaf "active:spec.ArrCharKt#store([CII)V:0" ["spec.ArrCharKt#store([CII)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrCharKt#store([CII)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrCharKt#store([CII)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrCharKt#store([CII)V:0") "spec.ArrCharKt#store([CII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrCharKt#store([CII)V") (achates_tv_active% "active:spec.ArrCharKt#store([CII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#store([CII)V:0") (achates_tv_active% "active:spec.ArrCharKt#store([CII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#store([CII)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrCharKt#store([CII)V" (achates_tv_active% "active:spec.ArrCharKt#store([CII)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrCharKt#store([CII)V" (achates_tv_active% "active:spec.ArrCharKt#store([CII)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrCharKt#store([CII)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrCharKt#store([CII)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrCharKt#store([CII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#store([CII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#store([CII)V:0") "spec.ArrCharKt#store([CII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#store([CII)V:0") (achates_tv_active% "active:spec.ArrCharKt#store([CII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#store([CII)V:0") "spec.ArrCharKt#store([CII)V"

achates_tv_words _root_.Ir.doc "spec.ArrCharKt#store([CII)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrCharKt#storeChar([CIC)V"

achates_tv_active_leaf "active:spec.ArrCharKt#storeChar([CIC)V:0" ["spec.ArrCharKt#storeChar([CIC)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrCharKt#storeChar([CIC)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrCharKt#storeChar([CIC)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrCharKt#storeChar([CIC)V:0") "spec.ArrCharKt#storeChar([CIC)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrCharKt#storeChar([CIC)V") (achates_tv_active% "active:spec.ArrCharKt#storeChar([CIC)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#storeChar([CIC)V:0") (achates_tv_active% "active:spec.ArrCharKt#storeChar([CIC)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#storeChar([CIC)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrCharKt#storeChar([CIC)V" (achates_tv_active% "active:spec.ArrCharKt#storeChar([CIC)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrCharKt#storeChar([CIC)V" (achates_tv_active% "active:spec.ArrCharKt#storeChar([CIC)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrCharKt#storeChar([CIC)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrCharKt#storeChar([CIC)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrCharKt#storeChar([CIC)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#storeChar([CIC)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#storeChar([CIC)V:0") "spec.ArrCharKt#storeChar([CIC)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#storeChar([CIC)V:0") (achates_tv_active% "active:spec.ArrCharKt#storeChar([CIC)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#storeChar([CIC)V:0") "spec.ArrCharKt#storeChar([CIC)V"

achates_tv_words _root_.Ir.doc "spec.ArrCharKt#storeChar([CIC)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrCharKt#sum([C)I"

achates_tv_active_leaf "active:spec.ArrCharKt#sum([C)I:0" ["spec.ArrCharKt#sum([C)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrCharKt#sum([C)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrCharKt#sum([C)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrCharKt#sum([C)I:0") "spec.ArrCharKt#sum([C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrCharKt#sum([C)I") (achates_tv_active% "active:spec.ArrCharKt#sum([C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#sum([C)I:0") (achates_tv_active% "active:spec.ArrCharKt#sum([C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#sum([C)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrCharKt#sum([C)I" (achates_tv_active% "active:spec.ArrCharKt#sum([C)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrCharKt#sum([C)I" (achates_tv_active% "active:spec.ArrCharKt#sum([C)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrCharKt#sum([C)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrCharKt#sum([C)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrCharKt#sum([C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#sum([C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#sum([C)I:0") "spec.ArrCharKt#sum([C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#sum([C)I:0") (achates_tv_active% "active:spec.ArrCharKt#sum([C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#sum([C)I:0") "spec.ArrCharKt#sum([C)I"

achates_tv_words _root_.Ir.doc "spec.ArrCharKt#sum([C)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrCharKt#upperInPlace([C)V"

achates_tv_active_leaf "active:spec.ArrCharKt#upperInPlace([C)V:0" ["spec.ArrCharKt#upperInPlace([C)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrCharKt#upperInPlace([C)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrCharKt#upperInPlace([C)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrCharKt#upperInPlace([C)V:0") "spec.ArrCharKt#upperInPlace([C)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrCharKt#upperInPlace([C)V") (achates_tv_active% "active:spec.ArrCharKt#upperInPlace([C)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#upperInPlace([C)V:0") (achates_tv_active% "active:spec.ArrCharKt#upperInPlace([C)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#upperInPlace([C)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrCharKt#upperInPlace([C)V" (achates_tv_active% "active:spec.ArrCharKt#upperInPlace([C)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrCharKt#upperInPlace([C)V" (achates_tv_active% "active:spec.ArrCharKt#upperInPlace([C)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrCharKt#upperInPlace([C)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrCharKt#upperInPlace([C)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrCharKt#upperInPlace([C)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#upperInPlace([C)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#upperInPlace([C)V:0") "spec.ArrCharKt#upperInPlace([C)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#upperInPlace([C)V:0") (achates_tv_active% "active:spec.ArrCharKt#upperInPlace([C)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrCharKt#upperInPlace([C)V:0") "spec.ArrCharKt#upperInPlace([C)V"

achates_tv_words _root_.Ir.doc "spec.ArrCharKt#upperInPlace([C)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrCharKt.upperInPlace.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrCharKt.upperInPlace.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrCharKt.upperInPlace.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrCharKt.upperInPlace.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrCharKt.upperInPlace.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrCharKt.upperInPlace.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrCharKt.upperInPlace.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrCharKt.upperInPlace.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrCharKt.upperInPlace.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrCharKt.upperInPlace.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrCharKt.upperInPlace.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrCharKt.upperInPlace.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrCharKt.upperInPlace.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrCharKt.upperInPlace.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrCharKt.upperInPlace.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrCharKt.upperInPlace.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrCharKt.upperInPlace.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrCharKt.upperInPlace.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrCharKt.upperInPlace.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrCharKt.upperInPlace.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrCharKt.fresh.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ArrCharKt.fresh.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrCharKt.fresh.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrCharKt.sum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ArrCharKt.sum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrCharKt.sum.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrCharKt#fresh(II)[C" _root_.spec.ArrCharKt.fresh

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrCharKt#increment([CI)V" _root_.spec.ArrCharKt.increment

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrCharKt#load([CI)I" _root_.spec.ArrCharKt.load

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrCharKt#loadChar([CI)C" _root_.spec.ArrCharKt.loadChar

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrCharKt#roundTrip([CII)I" _root_.spec.ArrCharKt.roundTrip

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrCharKt#store([CII)V" _root_.spec.ArrCharKt.store

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrCharKt#storeChar([CIC)V" _root_.spec.ArrCharKt.storeChar

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrCharKt#sum([C)I" _root_.spec.ArrCharKt.sum

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrCharKt#upperInPlace([C)V" _root_.spec.ArrCharKt.upperInPlace

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCharKt#fresh(II)[C" _root_.spec.ArrCharKt.fresh _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCharKt#fresh(II)[C" _root_.spec.ArrCharKt.fresh _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrCharKt#fresh(II)[C"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,expr.newarray,op.i2c,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.C,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrCharKt.fresh.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrCharKt#fresh(II)[C" _root_.spec.ArrCharKt.fresh [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCharKt#increment([CI)V" _root_.spec.ArrCharKt.increment _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCharKt#increment([CI)V" _root_.spec.ArrCharKt.increment _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrCharKt#increment([CI)V"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.C,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrCharKt.increment.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrCharKt#increment([CI)V" _root_.spec.ArrCharKt.increment [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCharKt#load([CI)I" _root_.spec.ArrCharKt.load _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCharKt#load([CI)I" _root_.spec.ArrCharKt.load _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrCharKt#load([CI)I"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.C,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrCharKt.load.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrCharKt#load([CI)I" _root_.spec.ArrCharKt.load [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCharKt#loadChar([CI)C" _root_.spec.ArrCharKt.loadChar _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCharKt#loadChar([CI)C" _root_.spec.ArrCharKt.loadChar _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrCharKt#loadChar([CI)C"
-- tv-kinds: expr.conv,expr.load,op.toChar,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.C,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrCharKt.loadChar.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrCharKt#loadChar([CI)C" _root_.spec.ArrCharKt.loadChar [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCharKt#roundTrip([CII)I" _root_.spec.ArrCharKt.roundTrip _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCharKt#roundTrip([CII)I" _root_.spec.ArrCharKt.roundTrip _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrCharKt#roundTrip([CII)I"
-- tv-kinds: expr.conv,expr.load,op.i2c,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.C,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrCharKt.roundTrip.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrCharKt#roundTrip([CII)I" _root_.spec.ArrCharKt.roundTrip [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCharKt#store([CII)V" _root_.spec.ArrCharKt.store _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCharKt#store([CII)V" _root_.spec.ArrCharKt.store _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrCharKt#store([CII)V"
-- tv-kinds: expr.conv,expr.load,op.i2c,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.C,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrCharKt.store.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrCharKt#store([CII)V" _root_.spec.ArrCharKt.store [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCharKt#storeChar([CIC)V" _root_.spec.ArrCharKt.storeChar _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCharKt#storeChar([CIC)V" _root_.spec.ArrCharKt.storeChar _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrCharKt#storeChar([CIC)V"
-- tv-kinds: expr.conv,expr.load,op.ofChar,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.C,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrCharKt.storeChar.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrCharKt#storeChar([CIC)V" _root_.spec.ArrCharKt.storeChar [0] [(.nonnull 0), (.unshared 0), (.inRange 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCharKt#sum([C)I" _root_.spec.ArrCharKt.sum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCharKt#sum([C)I" _root_.spec.ArrCharKt.sum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrCharKt#sum([C)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.C,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrCharKt.sum.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrCharKt#sum([C)I" _root_.spec.ArrCharKt.sum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCharKt#upperInPlace([C)V" _root_.spec.ArrCharKt.upperInPlace _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrCharKt#upperInPlace([C)V" _root_.spec.ArrCharKt.upperInPlace _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrCharKt#upperInPlace([C)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,op.icmpge,op.icmple,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.C,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrCharKt.upperInPlace.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrCharKt#upperInPlace([C)V" _root_.spec.ArrCharKt.upperInPlace [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
