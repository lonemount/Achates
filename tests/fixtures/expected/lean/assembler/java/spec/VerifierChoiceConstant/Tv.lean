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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "constants") 0

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "constants") 1

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "constants") 2

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "constants") 3

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "constants") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "constants") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "constants") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.VerifierChoiceConstant#at49(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.VerifierChoiceConstant#at51(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.VerifierChoiceConstant#scalar49()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.VerifierChoiceConstant#scalar51()I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.VerifierChoiceConstant#at49(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.VerifierChoiceConstant#at51(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.VerifierChoiceConstant#scalar49()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.VerifierChoiceConstant#scalar51()I"

achates_tv_activation_root _root_.Ir.doc "spec.VerifierChoiceConstant#at49(I)I"

achates_tv_active_leaf "active:spec.VerifierChoiceConstant#at49(I)I:0" ["spec.VerifierChoiceConstant#at49(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.VerifierChoiceConstant#at49(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.VerifierChoiceConstant#at49(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.VerifierChoiceConstant#at49(I)I:0") "spec.VerifierChoiceConstant#at49(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.VerifierChoiceConstant#at49(I)I") (achates_tv_active% "active:spec.VerifierChoiceConstant#at49(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceConstant#at49(I)I:0") (achates_tv_active% "active:spec.VerifierChoiceConstant#at49(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceConstant#at49(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.VerifierChoiceConstant#at49(I)I" (achates_tv_active% "active:spec.VerifierChoiceConstant#at49(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.VerifierChoiceConstant#at49(I)I" (achates_tv_active% "active:spec.VerifierChoiceConstant#at49(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.VerifierChoiceConstant#at49(I)I"

achates_tv_read_leaf "read:spec.VerifierChoiceConstant#at49(I)I:0" [(_root_.Sem.FieldKey.mk "spec.VcTab49" "T" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:spec.VerifierChoiceConstant#at49(I)I:0") 0

achates_tv_order (achates_tv_read% "read:spec.VerifierChoiceConstant#at49(I)I:0")

achates_tv_read_origin _root_.Ir.doc "spec.VerifierChoiceConstant#at49(I)I" "spec.VerifierChoiceConstant#at49(I)I" (_root_.Sem.FieldKey.mk "spec.VcTab49" "T" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:spec.VerifierChoiceConstant#at49(I)I:0") (_root_.Sem.FieldKey.mk "spec.VcTab49" "T" (.arr .I))

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "spec.VcTab49" "T" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "spec.VerifierChoiceConstant#at49(I)I" (achates_tv_read% "read:spec.VerifierChoiceConstant#at49(I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.VerifierChoiceConstant#at49(I)I" (achates_tv_record% _root_.Ir.doc "spec.VerifierChoiceConstant#at49(I)I") (achates_tv_read% "read:spec.VerifierChoiceConstant#at49(I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.VerifierChoiceConstant#at49(I)I" (achates_tv_active% "active:spec.VerifierChoiceConstant#at49(I)I:0") (achates_tv_read% "read:spec.VerifierChoiceConstant#at49(I)I:0")

achates_tv_read_inventory _root_.Ir.doc "spec.VerifierChoiceConstant#at49(I)I" (achates_tv_read% "read:spec.VerifierChoiceConstant#at49(I)I:0")

achates_tv_static_coverage _root_.Ir.doc "spec.VerifierChoiceConstant#at49(I)I"

achates_tv_route_record _root_.Ir.doc "spec.VerifierChoiceConstant#at49(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceConstant#at49(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceConstant#at49(I)I:0") "spec.VerifierChoiceConstant#at49(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceConstant#at49(I)I:0") (achates_tv_active% "active:spec.VerifierChoiceConstant#at49(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceConstant#at49(I)I:0") "spec.VerifierChoiceConstant#at49(I)I"

achates_tv_words _root_.Ir.doc "spec.VerifierChoiceConstant#at49(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.VerifierChoiceConstant#at51(I)I"

achates_tv_active_leaf "active:spec.VerifierChoiceConstant#at51(I)I:0" ["spec.VerifierChoiceConstant#at51(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.VerifierChoiceConstant#at51(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.VerifierChoiceConstant#at51(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.VerifierChoiceConstant#at51(I)I:0") "spec.VerifierChoiceConstant#at51(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.VerifierChoiceConstant#at51(I)I") (achates_tv_active% "active:spec.VerifierChoiceConstant#at51(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceConstant#at51(I)I:0") (achates_tv_active% "active:spec.VerifierChoiceConstant#at51(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceConstant#at51(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.VerifierChoiceConstant#at51(I)I" (achates_tv_active% "active:spec.VerifierChoiceConstant#at51(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.VerifierChoiceConstant#at51(I)I" (achates_tv_active% "active:spec.VerifierChoiceConstant#at51(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.VerifierChoiceConstant#at51(I)I"

achates_tv_read_leaf "read:spec.VerifierChoiceConstant#at51(I)I:0" [(_root_.Sem.FieldKey.mk "spec.VcTab51" "T" (.arr .I))]

achates_tv_order_key (achates_tv_read% "read:spec.VerifierChoiceConstant#at51(I)I:0") 0

achates_tv_order (achates_tv_read% "read:spec.VerifierChoiceConstant#at51(I)I:0")

achates_tv_read_origin _root_.Ir.doc "spec.VerifierChoiceConstant#at51(I)I" "spec.VerifierChoiceConstant#at51(I)I" (_root_.Sem.FieldKey.mk "spec.VcTab51" "T" (.arr .I))

achates_tv_read_inventory_key (achates_tv_read% "read:spec.VerifierChoiceConstant#at51(I)I:0") (_root_.Sem.FieldKey.mk "spec.VcTab51" "T" (.arr .I))

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "spec.VcTab51" "T" (.arr .I))

achates_tv_read_inventory_part _root_.Ir.doc "spec.VerifierChoiceConstant#at51(I)I" (achates_tv_read% "read:spec.VerifierChoiceConstant#at51(I)I:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.VerifierChoiceConstant#at51(I)I" (achates_tv_record% _root_.Ir.doc "spec.VerifierChoiceConstant#at51(I)I") (achates_tv_read% "read:spec.VerifierChoiceConstant#at51(I)I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.VerifierChoiceConstant#at51(I)I" (achates_tv_active% "active:spec.VerifierChoiceConstant#at51(I)I:0") (achates_tv_read% "read:spec.VerifierChoiceConstant#at51(I)I:0")

achates_tv_read_inventory _root_.Ir.doc "spec.VerifierChoiceConstant#at51(I)I" (achates_tv_read% "read:spec.VerifierChoiceConstant#at51(I)I:0")

achates_tv_static_coverage _root_.Ir.doc "spec.VerifierChoiceConstant#at51(I)I"

achates_tv_route_record _root_.Ir.doc "spec.VerifierChoiceConstant#at51(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceConstant#at51(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceConstant#at51(I)I:0") "spec.VerifierChoiceConstant#at51(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceConstant#at51(I)I:0") (achates_tv_active% "active:spec.VerifierChoiceConstant#at51(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceConstant#at51(I)I:0") "spec.VerifierChoiceConstant#at51(I)I"

achates_tv_words _root_.Ir.doc "spec.VerifierChoiceConstant#at51(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.VerifierChoiceConstant#scalar49()I"

achates_tv_active_leaf "active:spec.VerifierChoiceConstant#scalar49()I:0" ["spec.VerifierChoiceConstant#scalar49()I"]

achates_tv_order_key (achates_tv_active% "active:spec.VerifierChoiceConstant#scalar49()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.VerifierChoiceConstant#scalar49()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.VerifierChoiceConstant#scalar49()I:0") "spec.VerifierChoiceConstant#scalar49()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.VerifierChoiceConstant#scalar49()I") (achates_tv_active% "active:spec.VerifierChoiceConstant#scalar49()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceConstant#scalar49()I:0") (achates_tv_active% "active:spec.VerifierChoiceConstant#scalar49()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceConstant#scalar49()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.VerifierChoiceConstant#scalar49()I" (achates_tv_active% "active:spec.VerifierChoiceConstant#scalar49()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.VerifierChoiceConstant#scalar49()I" (achates_tv_active% "active:spec.VerifierChoiceConstant#scalar49()I:0")

achates_tv_reads _root_.Ir.doc "spec.VerifierChoiceConstant#scalar49()I"

achates_tv_read_leaf "read:spec.VerifierChoiceConstant#scalar49()I:0" [(_root_.Sem.FieldKey.mk "spec.VcScalar49" "K" .I)]

achates_tv_order_key (achates_tv_read% "read:spec.VerifierChoiceConstant#scalar49()I:0") 0

achates_tv_order (achates_tv_read% "read:spec.VerifierChoiceConstant#scalar49()I:0")

achates_tv_read_origin _root_.Ir.doc "spec.VerifierChoiceConstant#scalar49()I" "spec.VerifierChoiceConstant#scalar49()I" (_root_.Sem.FieldKey.mk "spec.VcScalar49" "K" .I)

achates_tv_read_inventory_key (achates_tv_read% "read:spec.VerifierChoiceConstant#scalar49()I:0") (_root_.Sem.FieldKey.mk "spec.VcScalar49" "K" .I)

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "spec.VcScalar49" "K" .I)

achates_tv_read_inventory_part _root_.Ir.doc "spec.VerifierChoiceConstant#scalar49()I" (achates_tv_read% "read:spec.VerifierChoiceConstant#scalar49()I:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.VerifierChoiceConstant#scalar49()I" (achates_tv_record% _root_.Ir.doc "spec.VerifierChoiceConstant#scalar49()I") (achates_tv_read% "read:spec.VerifierChoiceConstant#scalar49()I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.VerifierChoiceConstant#scalar49()I" (achates_tv_active% "active:spec.VerifierChoiceConstant#scalar49()I:0") (achates_tv_read% "read:spec.VerifierChoiceConstant#scalar49()I:0")

achates_tv_read_inventory _root_.Ir.doc "spec.VerifierChoiceConstant#scalar49()I" (achates_tv_read% "read:spec.VerifierChoiceConstant#scalar49()I:0")

achates_tv_static_coverage _root_.Ir.doc "spec.VerifierChoiceConstant#scalar49()I"

achates_tv_route_record _root_.Ir.doc "spec.VerifierChoiceConstant#scalar49()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceConstant#scalar49()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceConstant#scalar49()I:0") "spec.VerifierChoiceConstant#scalar49()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceConstant#scalar49()I:0") (achates_tv_active% "active:spec.VerifierChoiceConstant#scalar49()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceConstant#scalar49()I:0") "spec.VerifierChoiceConstant#scalar49()I"

achates_tv_words _root_.Ir.doc "spec.VerifierChoiceConstant#scalar49()I"

achates_tv_activation_root _root_.Ir.doc "spec.VerifierChoiceConstant#scalar51()I"

achates_tv_active_leaf "active:spec.VerifierChoiceConstant#scalar51()I:0" ["spec.VerifierChoiceConstant#scalar51()I"]

achates_tv_order_key (achates_tv_active% "active:spec.VerifierChoiceConstant#scalar51()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.VerifierChoiceConstant#scalar51()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.VerifierChoiceConstant#scalar51()I:0") "spec.VerifierChoiceConstant#scalar51()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.VerifierChoiceConstant#scalar51()I") (achates_tv_active% "active:spec.VerifierChoiceConstant#scalar51()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceConstant#scalar51()I:0") (achates_tv_active% "active:spec.VerifierChoiceConstant#scalar51()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceConstant#scalar51()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.VerifierChoiceConstant#scalar51()I" (achates_tv_active% "active:spec.VerifierChoiceConstant#scalar51()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.VerifierChoiceConstant#scalar51()I" (achates_tv_active% "active:spec.VerifierChoiceConstant#scalar51()I:0")

achates_tv_reads _root_.Ir.doc "spec.VerifierChoiceConstant#scalar51()I"

achates_tv_read_leaf "read:spec.VerifierChoiceConstant#scalar51()I:0" [(_root_.Sem.FieldKey.mk "spec.VcScalar51" "K" .I)]

achates_tv_order_key (achates_tv_read% "read:spec.VerifierChoiceConstant#scalar51()I:0") 0

achates_tv_order (achates_tv_read% "read:spec.VerifierChoiceConstant#scalar51()I:0")

achates_tv_read_origin _root_.Ir.doc "spec.VerifierChoiceConstant#scalar51()I" "spec.VerifierChoiceConstant#scalar51()I" (_root_.Sem.FieldKey.mk "spec.VcScalar51" "K" .I)

achates_tv_read_inventory_key (achates_tv_read% "read:spec.VerifierChoiceConstant#scalar51()I:0") (_root_.Sem.FieldKey.mk "spec.VcScalar51" "K" .I)

achates_tv_constant_ordered (achates_tv_ir% _root_.Ir.doc "constants") (_root_.Sem.FieldKey.mk "spec.VcScalar51" "K" .I)

achates_tv_read_inventory_part _root_.Ir.doc "spec.VerifierChoiceConstant#scalar51()I" (achates_tv_read% "read:spec.VerifierChoiceConstant#scalar51()I:0")

achates_tv_read_record_coverage _root_.Ir.doc "spec.VerifierChoiceConstant#scalar51()I" (achates_tv_record% _root_.Ir.doc "spec.VerifierChoiceConstant#scalar51()I") (achates_tv_read% "read:spec.VerifierChoiceConstant#scalar51()I:0")

achates_tv_reached_read_coverage _root_.Ir.doc "spec.VerifierChoiceConstant#scalar51()I" (achates_tv_active% "active:spec.VerifierChoiceConstant#scalar51()I:0") (achates_tv_read% "read:spec.VerifierChoiceConstant#scalar51()I:0")

achates_tv_read_inventory _root_.Ir.doc "spec.VerifierChoiceConstant#scalar51()I" (achates_tv_read% "read:spec.VerifierChoiceConstant#scalar51()I:0")

achates_tv_static_coverage _root_.Ir.doc "spec.VerifierChoiceConstant#scalar51()I"

achates_tv_route_record _root_.Ir.doc "spec.VerifierChoiceConstant#scalar51()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceConstant#scalar51()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceConstant#scalar51()I:0") "spec.VerifierChoiceConstant#scalar51()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceConstant#scalar51()I:0") (achates_tv_active% "active:spec.VerifierChoiceConstant#scalar51()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VerifierChoiceConstant#scalar51()I:0") "spec.VerifierChoiceConstant#scalar51()I"

achates_tv_words _root_.Ir.doc "spec.VerifierChoiceConstant#scalar51()I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.VerifierChoiceConstant#at49(I)I" _root_.spec.VerifierChoiceConstant.at49

achates_tv_scalar_entry _root_.Ir.doc "spec.VerifierChoiceConstant#at51(I)I" _root_.spec.VerifierChoiceConstant.at51

achates_tv_scalar_entry _root_.Ir.doc "spec.VerifierChoiceConstant#scalar49()I" _root_.spec.VerifierChoiceConstant.scalar49

achates_tv_scalar_entry _root_.Ir.doc "spec.VerifierChoiceConstant#scalar51()I" _root_.spec.VerifierChoiceConstant.scalar51

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.VerifierChoiceConstant#at49(I)I" _root_.spec.VerifierChoiceConstant.at49 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.VerifierChoiceConstant#at49(I)I" _root_.spec.VerifierChoiceConstant.at49 _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.VerifierChoiceConstant#at49(I)I"
-- tv-kinds: expr.load,place.elem,place.local,place.static,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.VerifierChoiceConstant.at49.tv : _root_.Sem.tv _root_.Ir.doc "spec.VerifierChoiceConstant#at49(I)I" _root_.spec.VerifierChoiceConstant.at49 [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.VerifierChoiceConstant#at51(I)I" _root_.spec.VerifierChoiceConstant.at51 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.VerifierChoiceConstant#at51(I)I" _root_.spec.VerifierChoiceConstant.at51 _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.VerifierChoiceConstant#at51(I)I"
-- tv-kinds: expr.load,place.elem,place.local,place.static,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.VerifierChoiceConstant.at51.tv : _root_.Sem.tv _root_.Ir.doc "spec.VerifierChoiceConstant#at51(I)I" _root_.spec.VerifierChoiceConstant.at51 [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.VerifierChoiceConstant#scalar49()I" _root_.spec.VerifierChoiceConstant.scalar49 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.VerifierChoiceConstant#scalar49()I" _root_.spec.VerifierChoiceConstant.scalar49 _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.VerifierChoiceConstant#scalar49()I"
-- tv-kinds: expr.load,place.local,place.static,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.VerifierChoiceConstant.scalar49.tv : _root_.Sem.tv _root_.Ir.doc "spec.VerifierChoiceConstant#scalar49()I" _root_.spec.VerifierChoiceConstant.scalar49 [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.VerifierChoiceConstant#scalar51()I" _root_.spec.VerifierChoiceConstant.scalar51 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.VerifierChoiceConstant#scalar51()I" _root_.spec.VerifierChoiceConstant.scalar51 _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.VerifierChoiceConstant#scalar51()I"
-- tv-kinds: expr.load,place.local,place.static,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.VerifierChoiceConstant.scalar51.tv : _root_.Sem.tv _root_.Ir.doc "spec.VerifierChoiceConstant#scalar51()I" _root_.spec.VerifierChoiceConstant.scalar51 [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv
