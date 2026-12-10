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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadShapes#add()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadShapes#add(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadShapes#add(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadShapes#add(IJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadShapes#add(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadShapes#add(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadShapes#swap(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadShapes#swap(JJ)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadShapes#add()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadShapes#add(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadShapes#add(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadShapes#add(IJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadShapes#add(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadShapes#add(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadShapes#swap(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadShapes#swap(JJ)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadShapes#add()I"

achates_tv_active_leaf "active:spec.NamesOverloadShapes#add()I:0" ["spec.NamesOverloadShapes#add()I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadShapes#add()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadShapes#add()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadShapes#add()I:0") "spec.NamesOverloadShapes#add()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadShapes#add()I") (achates_tv_active% "active:spec.NamesOverloadShapes#add()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#add()I:0") (achates_tv_active% "active:spec.NamesOverloadShapes#add()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#add()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadShapes#add()I" (achates_tv_active% "active:spec.NamesOverloadShapes#add()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadShapes#add()I" (achates_tv_active% "active:spec.NamesOverloadShapes#add()I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadShapes#add()I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadShapes#add()I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadShapes#add()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#add()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#add()I:0") "spec.NamesOverloadShapes#add()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#add()I:0") (achates_tv_active% "active:spec.NamesOverloadShapes#add()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#add()I:0") "spec.NamesOverloadShapes#add()I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadShapes#add()I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadShapes#add(I)I"

achates_tv_active_leaf "active:spec.NamesOverloadShapes#add(I)I:0" ["spec.NamesOverloadShapes#add(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadShapes#add(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadShapes#add(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadShapes#add(I)I:0") "spec.NamesOverloadShapes#add(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadShapes#add(I)I") (achates_tv_active% "active:spec.NamesOverloadShapes#add(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#add(I)I:0") (achates_tv_active% "active:spec.NamesOverloadShapes#add(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#add(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadShapes#add(I)I" (achates_tv_active% "active:spec.NamesOverloadShapes#add(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadShapes#add(I)I" (achates_tv_active% "active:spec.NamesOverloadShapes#add(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadShapes#add(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadShapes#add(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadShapes#add(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#add(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#add(I)I:0") "spec.NamesOverloadShapes#add(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#add(I)I:0") (achates_tv_active% "active:spec.NamesOverloadShapes#add(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#add(I)I:0") "spec.NamesOverloadShapes#add(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadShapes#add(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadShapes#add(II)I"

achates_tv_active_leaf "active:spec.NamesOverloadShapes#add(II)I:0" ["spec.NamesOverloadShapes#add(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadShapes#add(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadShapes#add(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadShapes#add(II)I:0") "spec.NamesOverloadShapes#add(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadShapes#add(II)I") (achates_tv_active% "active:spec.NamesOverloadShapes#add(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#add(II)I:0") (achates_tv_active% "active:spec.NamesOverloadShapes#add(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#add(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadShapes#add(II)I" (achates_tv_active% "active:spec.NamesOverloadShapes#add(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadShapes#add(II)I" (achates_tv_active% "active:spec.NamesOverloadShapes#add(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadShapes#add(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadShapes#add(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadShapes#add(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#add(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#add(II)I:0") "spec.NamesOverloadShapes#add(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#add(II)I:0") (achates_tv_active% "active:spec.NamesOverloadShapes#add(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#add(II)I:0") "spec.NamesOverloadShapes#add(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadShapes#add(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadShapes#add(IJ)J"

achates_tv_active_leaf "active:spec.NamesOverloadShapes#add(IJ)J:0" ["spec.NamesOverloadShapes#add(IJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadShapes#add(IJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadShapes#add(IJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadShapes#add(IJ)J:0") "spec.NamesOverloadShapes#add(IJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadShapes#add(IJ)J") (achates_tv_active% "active:spec.NamesOverloadShapes#add(IJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#add(IJ)J:0") (achates_tv_active% "active:spec.NamesOverloadShapes#add(IJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#add(IJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadShapes#add(IJ)J" (achates_tv_active% "active:spec.NamesOverloadShapes#add(IJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadShapes#add(IJ)J" (achates_tv_active% "active:spec.NamesOverloadShapes#add(IJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadShapes#add(IJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadShapes#add(IJ)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadShapes#add(IJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#add(IJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#add(IJ)J:0") "spec.NamesOverloadShapes#add(IJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#add(IJ)J:0") (achates_tv_active% "active:spec.NamesOverloadShapes#add(IJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#add(IJ)J:0") "spec.NamesOverloadShapes#add(IJ)J"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadShapes#add(IJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadShapes#add(JI)J"

achates_tv_active_leaf "active:spec.NamesOverloadShapes#add(JI)J:0" ["spec.NamesOverloadShapes#add(JI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadShapes#add(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadShapes#add(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadShapes#add(JI)J:0") "spec.NamesOverloadShapes#add(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadShapes#add(JI)J") (achates_tv_active% "active:spec.NamesOverloadShapes#add(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#add(JI)J:0") (achates_tv_active% "active:spec.NamesOverloadShapes#add(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#add(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadShapes#add(JI)J" (achates_tv_active% "active:spec.NamesOverloadShapes#add(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadShapes#add(JI)J" (achates_tv_active% "active:spec.NamesOverloadShapes#add(JI)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadShapes#add(JI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadShapes#add(JI)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadShapes#add(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#add(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#add(JI)J:0") "spec.NamesOverloadShapes#add(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#add(JI)J:0") (achates_tv_active% "active:spec.NamesOverloadShapes#add(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#add(JI)J:0") "spec.NamesOverloadShapes#add(JI)J"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadShapes#add(JI)J"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadShapes#add(JJ)J"

achates_tv_active_leaf "active:spec.NamesOverloadShapes#add(JJ)J:0" ["spec.NamesOverloadShapes#add(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadShapes#add(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadShapes#add(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadShapes#add(JJ)J:0") "spec.NamesOverloadShapes#add(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadShapes#add(JJ)J") (achates_tv_active% "active:spec.NamesOverloadShapes#add(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#add(JJ)J:0") (achates_tv_active% "active:spec.NamesOverloadShapes#add(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#add(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadShapes#add(JJ)J" (achates_tv_active% "active:spec.NamesOverloadShapes#add(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadShapes#add(JJ)J" (achates_tv_active% "active:spec.NamesOverloadShapes#add(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadShapes#add(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadShapes#add(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadShapes#add(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#add(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#add(JJ)J:0") "spec.NamesOverloadShapes#add(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#add(JJ)J:0") (achates_tv_active% "active:spec.NamesOverloadShapes#add(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#add(JJ)J:0") "spec.NamesOverloadShapes#add(JJ)J"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadShapes#add(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadShapes#swap(II)I"

achates_tv_active_leaf "active:spec.NamesOverloadShapes#swap(II)I:0" ["spec.NamesOverloadShapes#swap(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadShapes#swap(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadShapes#swap(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadShapes#swap(II)I:0") "spec.NamesOverloadShapes#swap(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadShapes#swap(II)I") (achates_tv_active% "active:spec.NamesOverloadShapes#swap(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#swap(II)I:0") (achates_tv_active% "active:spec.NamesOverloadShapes#swap(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#swap(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadShapes#swap(II)I" (achates_tv_active% "active:spec.NamesOverloadShapes#swap(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadShapes#swap(II)I" (achates_tv_active% "active:spec.NamesOverloadShapes#swap(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadShapes#swap(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadShapes#swap(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadShapes#swap(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#swap(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#swap(II)I:0") "spec.NamesOverloadShapes#swap(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#swap(II)I:0") (achates_tv_active% "active:spec.NamesOverloadShapes#swap(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#swap(II)I:0") "spec.NamesOverloadShapes#swap(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadShapes#swap(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadShapes#swap(JJ)I"

achates_tv_active_leaf "active:spec.NamesOverloadShapes#swap(JJ)I:0" ["spec.NamesOverloadShapes#swap(JJ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadShapes#swap(JJ)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadShapes#swap(JJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadShapes#swap(JJ)I:0") "spec.NamesOverloadShapes#swap(JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadShapes#swap(JJ)I") (achates_tv_active% "active:spec.NamesOverloadShapes#swap(JJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#swap(JJ)I:0") (achates_tv_active% "active:spec.NamesOverloadShapes#swap(JJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#swap(JJ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadShapes#swap(JJ)I" (achates_tv_active% "active:spec.NamesOverloadShapes#swap(JJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadShapes#swap(JJ)I" (achates_tv_active% "active:spec.NamesOverloadShapes#swap(JJ)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadShapes#swap(JJ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadShapes#swap(JJ)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadShapes#swap(JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#swap(JJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#swap(JJ)I:0") "spec.NamesOverloadShapes#swap(JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#swap(JJ)I:0") (achates_tv_active% "active:spec.NamesOverloadShapes#swap(JJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadShapes#swap(JJ)I:0") "spec.NamesOverloadShapes#swap(JJ)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadShapes#swap(JJ)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadShapes#add()I" _root_.spec.NamesOverloadShapes.add__I

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadShapes#add(I)I" _root_.spec.NamesOverloadShapes.add_I_I

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadShapes#add(II)I" _root_.spec.NamesOverloadShapes.add_II_I

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadShapes#add(IJ)J" _root_.spec.NamesOverloadShapes.add_IJ_J

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadShapes#add(JI)J" _root_.spec.NamesOverloadShapes.add_JI_J

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadShapes#add(JJ)J" _root_.spec.NamesOverloadShapes.add_JJ_J

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadShapes#swap(II)I" _root_.spec.NamesOverloadShapes.swap_II_I

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadShapes#swap(JJ)I" _root_.spec.NamesOverloadShapes.swap_JJ_I

-- tv-method: "spec.NamesOverloadShapes#add()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesOverloadShapes.add__I.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadShapes#add()I" _root_.spec.NamesOverloadShapes.add__I [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadShapes#add(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesOverloadShapes.add_I_I.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadShapes#add(I)I" _root_.spec.NamesOverloadShapes.add_I_I [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadShapes#add(II)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesOverloadShapes.add_II_I.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadShapes#add(II)I" _root_.spec.NamesOverloadShapes.add_II_I [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadShapes#add(IJ)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.lsub,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.NamesOverloadShapes.add_IJ_J.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadShapes#add(IJ)J" _root_.spec.NamesOverloadShapes.add_IJ_J [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadShapes#add(JI)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.lmul,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.NamesOverloadShapes.add_JI_J.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadShapes#add(JI)J" _root_.spec.NamesOverloadShapes.add_JI_J [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadShapes#add(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.lxor,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.NamesOverloadShapes.add_JJ_J.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadShapes#add(JJ)J" _root_.spec.NamesOverloadShapes.add_JJ_J [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadShapes#swap(II)I"
-- tv-kinds: expr.binop,expr.load,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesOverloadShapes.swap_II_I.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadShapes#swap(II)I" _root_.spec.NamesOverloadShapes.swap_II_I [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadShapes#swap(JJ)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.l2i,op.lsub,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.NamesOverloadShapes.swap_JJ_I.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadShapes#swap(JJ)I" _root_.spec.NamesOverloadShapes.swap_JJ_I [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
