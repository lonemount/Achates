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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadVoid#bump(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadVoid#bump(IJ)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadVoid#callAll([I[I[[I[JI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadVoid#clear([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadVoid#clear([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadVoid#clear([J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadVoid#clear([[I)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadVoid#bump(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadVoid#bump(IJ)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadVoid#callAll([I[I[[I[JI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadVoid#clear([I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadVoid#clear([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadVoid#clear([J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadVoid#clear([[I)V"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadVoid#bump(I)V"

achates_tv_active_leaf "active:spec.NamesOverloadVoid#bump(I)V:0" ["spec.NamesOverloadVoid#bump(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadVoid#bump(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadVoid#bump(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadVoid#bump(I)V:0") "spec.NamesOverloadVoid#bump(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadVoid#bump(I)V") (achates_tv_active% "active:spec.NamesOverloadVoid#bump(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#bump(I)V:0") (achates_tv_active% "active:spec.NamesOverloadVoid#bump(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#bump(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadVoid#bump(I)V" (achates_tv_active% "active:spec.NamesOverloadVoid#bump(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadVoid#bump(I)V" (achates_tv_active% "active:spec.NamesOverloadVoid#bump(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadVoid#bump(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadVoid#bump(I)V"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadVoid#bump(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#bump(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#bump(I)V:0") "spec.NamesOverloadVoid#bump(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#bump(I)V:0") (achates_tv_active% "active:spec.NamesOverloadVoid#bump(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#bump(I)V:0") "spec.NamesOverloadVoid#bump(I)V"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadVoid#bump(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadVoid#bump(IJ)V"

achates_tv_active_leaf "active:spec.NamesOverloadVoid#bump(IJ)V:0" ["spec.NamesOverloadVoid#bump(IJ)V"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadVoid#bump(IJ)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadVoid#bump(IJ)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadVoid#bump(IJ)V:0") "spec.NamesOverloadVoid#bump(IJ)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadVoid#bump(IJ)V") (achates_tv_active% "active:spec.NamesOverloadVoid#bump(IJ)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#bump(IJ)V:0") (achates_tv_active% "active:spec.NamesOverloadVoid#bump(IJ)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#bump(IJ)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadVoid#bump(IJ)V" (achates_tv_active% "active:spec.NamesOverloadVoid#bump(IJ)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadVoid#bump(IJ)V" (achates_tv_active% "active:spec.NamesOverloadVoid#bump(IJ)V:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadVoid#bump(IJ)V"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadVoid#bump(IJ)V"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadVoid#bump(IJ)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#bump(IJ)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#bump(IJ)V:0") "spec.NamesOverloadVoid#bump(IJ)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#bump(IJ)V:0") (achates_tv_active% "active:spec.NamesOverloadVoid#bump(IJ)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#bump(IJ)V:0") "spec.NamesOverloadVoid#bump(IJ)V"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadVoid#bump(IJ)V"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadVoid#callAll([I[I[[I[JI)I"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadVoid#callAll([I[I[[I[JI)I" "spec.NamesOverloadVoid#bump(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadVoid#callAll([I[I[[I[JI)I" "spec.NamesOverloadVoid#callAll([I[I[[I[JI)I" "spec.NamesOverloadVoid#bump(I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadVoid#callAll([I[I[[I[JI)I" "spec.NamesOverloadVoid#bump(IJ)V"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadVoid#callAll([I[I[[I[JI)I" "spec.NamesOverloadVoid#callAll([I[I[[I[JI)I" "spec.NamesOverloadVoid#bump(IJ)V"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadVoid#callAll([I[I[[I[JI)I" "spec.NamesOverloadVoid#clear([I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadVoid#callAll([I[I[[I[JI)I" "spec.NamesOverloadVoid#callAll([I[I[[I[JI)I" "spec.NamesOverloadVoid#clear([I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadVoid#callAll([I[I[[I[JI)I" "spec.NamesOverloadVoid#clear([II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadVoid#callAll([I[I[[I[JI)I" "spec.NamesOverloadVoid#callAll([I[I[[I[JI)I" "spec.NamesOverloadVoid#clear([II)V"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadVoid#callAll([I[I[[I[JI)I" "spec.NamesOverloadVoid#clear([J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadVoid#callAll([I[I[[I[JI)I" "spec.NamesOverloadVoid#callAll([I[I[[I[JI)I" "spec.NamesOverloadVoid#clear([J)I"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadVoid#callAll([I[I[[I[JI)I" "spec.NamesOverloadVoid#clear([[I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadVoid#callAll([I[I[[I[JI)I" "spec.NamesOverloadVoid#callAll([I[I[[I[JI)I" "spec.NamesOverloadVoid#clear([[I)V"

achates_tv_active_leaf "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0" ["spec.NamesOverloadVoid#bump(I)V", "spec.NamesOverloadVoid#bump(IJ)V", "spec.NamesOverloadVoid#callAll([I[I[[I[JI)I", "spec.NamesOverloadVoid#clear([I)V", "spec.NamesOverloadVoid#clear([II)V", "spec.NamesOverloadVoid#clear([J)I", "spec.NamesOverloadVoid#clear([[I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0") 2

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0") 3

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0") 4

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0") 5

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0") 6

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0") 4 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0") 6 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0") 0 4

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0") 4 4

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0") 0 8

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0") "spec.NamesOverloadVoid#bump(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0") "spec.NamesOverloadVoid#bump(IJ)V"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0") "spec.NamesOverloadVoid#callAll([I[I[[I[JI)I"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0") "spec.NamesOverloadVoid#clear([I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0") "spec.NamesOverloadVoid#clear([II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0") "spec.NamesOverloadVoid#clear([J)I"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0") "spec.NamesOverloadVoid#clear([[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadVoid#bump(I)V") (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadVoid#bump(IJ)V") (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadVoid#callAll([I[I[[I[JI)I") (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadVoid#clear([I)V") (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadVoid#clear([II)V") (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadVoid#clear([J)I") (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadVoid#clear([[I)V") (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0") (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadVoid#callAll([I[I[[I[JI)I" (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadVoid#callAll([I[I[[I[JI)I" (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadVoid#callAll([I[I[[I[JI)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadVoid#callAll([I[I[[I[JI)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadVoid#callAll([I[I[[I[JI)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadVoid#clear([I)V"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadVoid#clear([II)V"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadVoid#clear([J)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadVoid#clear([[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0") "spec.NamesOverloadVoid#bump(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0") "spec.NamesOverloadVoid#bump(IJ)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0") "spec.NamesOverloadVoid#callAll([I[I[[I[JI)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0") "spec.NamesOverloadVoid#clear([I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0") "spec.NamesOverloadVoid#clear([II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0") "spec.NamesOverloadVoid#clear([J)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0") "spec.NamesOverloadVoid#clear([[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0") (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#callAll([I[I[[I[JI)I:0") "spec.NamesOverloadVoid#callAll([I[I[[I[JI)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadVoid#callAll([I[I[[I[JI)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadVoid#clear([I)V"

achates_tv_active_leaf "active:spec.NamesOverloadVoid#clear([I)V:0" ["spec.NamesOverloadVoid#clear([I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadVoid#clear([I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadVoid#clear([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadVoid#clear([I)V:0") "spec.NamesOverloadVoid#clear([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadVoid#clear([I)V") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([I)V:0") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadVoid#clear([I)V" (achates_tv_active% "active:spec.NamesOverloadVoid#clear([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadVoid#clear([I)V" (achates_tv_active% "active:spec.NamesOverloadVoid#clear([I)V:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadVoid#clear([I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadVoid#clear([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([I)V:0") "spec.NamesOverloadVoid#clear([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([I)V:0") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([I)V:0") "spec.NamesOverloadVoid#clear([I)V"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadVoid#clear([I)V"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadVoid#clear([II)V"

achates_tv_active_leaf "active:spec.NamesOverloadVoid#clear([II)V:0" ["spec.NamesOverloadVoid#clear([II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadVoid#clear([II)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadVoid#clear([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadVoid#clear([II)V:0") "spec.NamesOverloadVoid#clear([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadVoid#clear([II)V") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([II)V:0") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadVoid#clear([II)V" (achates_tv_active% "active:spec.NamesOverloadVoid#clear([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadVoid#clear([II)V" (achates_tv_active% "active:spec.NamesOverloadVoid#clear([II)V:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadVoid#clear([II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadVoid#clear([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([II)V:0") "spec.NamesOverloadVoid#clear([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([II)V:0") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([II)V:0") "spec.NamesOverloadVoid#clear([II)V"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadVoid#clear([II)V"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadVoid#clear([J)I"

achates_tv_active_leaf "active:spec.NamesOverloadVoid#clear([J)I:0" ["spec.NamesOverloadVoid#clear([J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadVoid#clear([J)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadVoid#clear([J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadVoid#clear([J)I:0") "spec.NamesOverloadVoid#clear([J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadVoid#clear([J)I") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([J)I:0") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadVoid#clear([J)I" (achates_tv_active% "active:spec.NamesOverloadVoid#clear([J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadVoid#clear([J)I" (achates_tv_active% "active:spec.NamesOverloadVoid#clear([J)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadVoid#clear([J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadVoid#clear([J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([J)I:0") "spec.NamesOverloadVoid#clear([J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([J)I:0") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([J)I:0") "spec.NamesOverloadVoid#clear([J)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadVoid#clear([J)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadVoid#clear([[I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadVoid#clear([[I)V" "spec.NamesOverloadVoid#clear([I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadVoid#clear([[I)V" "spec.NamesOverloadVoid#clear([[I)V" "spec.NamesOverloadVoid#clear([I)V"

achates_tv_active_leaf "active:spec.NamesOverloadVoid#clear([[I)V:0" ["spec.NamesOverloadVoid#clear([I)V", "spec.NamesOverloadVoid#clear([[I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadVoid#clear([[I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadVoid#clear([[I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadVoid#clear([[I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadVoid#clear([[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadVoid#clear([[I)V:0") "spec.NamesOverloadVoid#clear([I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadVoid#clear([[I)V:0") "spec.NamesOverloadVoid#clear([[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadVoid#clear([I)V") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([[I)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadVoid#clear([[I)V") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([[I)V:0") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([[I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadVoid#clear([[I)V" (achates_tv_active% "active:spec.NamesOverloadVoid#clear([[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadVoid#clear([[I)V" (achates_tv_active% "active:spec.NamesOverloadVoid#clear([[I)V:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadVoid#clear([[I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadVoid#clear([[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([[I)V:0") "spec.NamesOverloadVoid#clear([I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([[I)V:0") "spec.NamesOverloadVoid#clear([[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([[I)V:0") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadVoid#clear([[I)V:0") "spec.NamesOverloadVoid#clear([[I)V"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadVoid#clear([[I)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadVoid.«clear_[I_V».loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.NamesOverloadVoid.«clear_[I_V».loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadVoid.«clear_[I_V».loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadVoid.«clear_[II_V».loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.NamesOverloadVoid.«clear_[II_V».loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadVoid.«clear_[II_V».loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadVoid.«clear_[J_I».loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.NamesOverloadVoid.«clear_[J_I».loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadVoid.«clear_[J_I».loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadVoid.«clear_[[I_V».loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.NamesOverloadVoid.«clear_[[I_V».loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.NamesOverloadVoid.«clear_[[I_V».loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadVoid#bump(I)V" _root_.spec.NamesOverloadVoid.bump_I_V

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadVoid#bump(IJ)V" _root_.spec.NamesOverloadVoid.bump_IJ_V

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadVoid#callAll([I[I[[I[JI)I" _root_.spec.NamesOverloadVoid.callAll

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadVoid#clear([I)V" _root_.spec.NamesOverloadVoid.«clear_[I_V»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadVoid#clear([II)V" _root_.spec.NamesOverloadVoid.«clear_[II_V»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadVoid#clear([J)I" _root_.spec.NamesOverloadVoid.«clear_[J_I»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadVoid#clear([[I)V" _root_.spec.NamesOverloadVoid.«clear_[[I_V»

-- tv-method: "spec.NamesOverloadVoid#bump(I)V"
-- tv-kinds: stmt.return,type.I,type.V
-- tv-covered: yes
theorem spec.NamesOverloadVoid.bump_I_V.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadVoid#bump(I)V" _root_.spec.NamesOverloadVoid.bump_I_V [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadVoid#bump(IJ)V"
-- tv-kinds: stmt.return,type.I,type.J,type.V
-- tv-covered: yes
theorem spec.NamesOverloadVoid.bump_IJ_V.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadVoid#bump(IJ)V" _root_.spec.NamesOverloadVoid.bump_IJ_V [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadVoid#clear([II)V" _root_.spec.NamesOverloadVoid.«clear_[II_V» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadVoid#clear([II)V" _root_.spec.NamesOverloadVoid.«clear_[II_V» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.NamesOverloadVoid#clear([II)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.NamesOverloadVoid.«clear_[II_V».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadVoid#clear([II)V" _root_.spec.NamesOverloadVoid.«clear_[II_V» [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadVoid#clear([J)I" _root_.spec.NamesOverloadVoid.«clear_[J_I» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadVoid#clear([J)I" _root_.spec.NamesOverloadVoid.«clear_[J_I» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.NamesOverloadVoid#clear([J)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.J,type.arr,written-parameter
-- tv-covered: yes
theorem spec.NamesOverloadVoid.«clear_[J_I».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadVoid#clear([J)I" _root_.spec.NamesOverloadVoid.«clear_[J_I» [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadVoid#clear([I)V" _root_.spec.NamesOverloadVoid.«clear_[I_V» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadVoid#clear([I)V" _root_.spec.NamesOverloadVoid.«clear_[I_V» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.NamesOverloadVoid#clear([I)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.NamesOverloadVoid.«clear_[I_V».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadVoid#clear([I)V" _root_.spec.NamesOverloadVoid.«clear_[I_V» [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadVoid#clear([[I)V" _root_.spec.NamesOverloadVoid.«clear_[[I_V» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadVoid#clear([[I)V" _root_.spec.NamesOverloadVoid.«clear_[[I_V» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.NamesOverloadVoid#clear([[I)V"
-- tv-kinds: call.static,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.NamesOverloadVoid.«clear_[[I_V».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadVoid#clear([[I)V" _root_.spec.NamesOverloadVoid.«clear_[[I_V» [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadVoid#callAll([I[I[[I[JI)I" _root_.spec.NamesOverloadVoid.callAll _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadVoid#callAll([I[I[[I[JI)I" _root_.spec.NamesOverloadVoid.callAll _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.NamesOverloadVoid#callAll([I[I[[I[JI)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.call,stmt.return,type.I,type.J,type.arr,written-parameter
-- tv-covered: yes
theorem spec.NamesOverloadVoid.callAll.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadVoid#callAll([I[I[[I[JI)I" _root_.spec.NamesOverloadVoid.callAll [0, 1, 2, 3] [(.nonnull 0), (.nonnull 1), (.nonnull 2), (.nonnull 3), (.unshared 0), (.unshared 1), (.unshared 2), (.unshared 3), (.disjoint 0 1), (.disjoint 0 2), (.disjoint 0 3), (.disjoint 1 2), (.disjoint 1 3), (.disjoint 2 3), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
