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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullNotAssumedLocalKt#maybeFresh(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullNotAssumedLocalKt#maybeFromParam([IZ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullNotAssumedLocalKt#nullInLoop(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullNotAssumedLocalKt#nullTestOfMaybe([IZ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullNotAssumedLocalKt#reassignedUnconditionally([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullNotAssumedLocalKt#viaParam([I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullNotAssumedLocalKt#maybeFresh(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullNotAssumedLocalKt#maybeFromParam([IZ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullNotAssumedLocalKt#nullInLoop(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullNotAssumedLocalKt#nullTestOfMaybe([IZ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullNotAssumedLocalKt#reassignedUnconditionally([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullNotAssumedLocalKt#viaParam([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#maybeFresh(I)I"

achates_tv_active_leaf "active:pitfall.PitNullNotAssumedLocalKt#maybeFresh(I)I:0" ["pitfall.PitNullNotAssumedLocalKt#maybeFresh(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#maybeFresh(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#maybeFresh(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#maybeFresh(I)I:0") "pitfall.PitNullNotAssumedLocalKt#maybeFresh(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#maybeFresh(I)I") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#maybeFresh(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#maybeFresh(I)I:0") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#maybeFresh(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#maybeFresh(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#maybeFresh(I)I" (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#maybeFresh(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#maybeFresh(I)I" (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#maybeFresh(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#maybeFresh(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#maybeFresh(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#maybeFresh(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#maybeFresh(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#maybeFresh(I)I:0") "pitfall.PitNullNotAssumedLocalKt#maybeFresh(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#maybeFresh(I)I:0") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#maybeFresh(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#maybeFresh(I)I:0") "pitfall.PitNullNotAssumedLocalKt#maybeFresh(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#maybeFresh(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#maybeFromParam([IZ)I"

achates_tv_active_leaf "active:pitfall.PitNullNotAssumedLocalKt#maybeFromParam([IZ)I:0" ["pitfall.PitNullNotAssumedLocalKt#maybeFromParam([IZ)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#maybeFromParam([IZ)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#maybeFromParam([IZ)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#maybeFromParam([IZ)I:0") "pitfall.PitNullNotAssumedLocalKt#maybeFromParam([IZ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#maybeFromParam([IZ)I") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#maybeFromParam([IZ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#maybeFromParam([IZ)I:0") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#maybeFromParam([IZ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#maybeFromParam([IZ)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#maybeFromParam([IZ)I" (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#maybeFromParam([IZ)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#maybeFromParam([IZ)I" (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#maybeFromParam([IZ)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#maybeFromParam([IZ)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#maybeFromParam([IZ)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#maybeFromParam([IZ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#maybeFromParam([IZ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#maybeFromParam([IZ)I:0") "pitfall.PitNullNotAssumedLocalKt#maybeFromParam([IZ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#maybeFromParam([IZ)I:0") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#maybeFromParam([IZ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#maybeFromParam([IZ)I:0") "pitfall.PitNullNotAssumedLocalKt#maybeFromParam([IZ)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#maybeFromParam([IZ)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#nullInLoop(I)I"

achates_tv_active_leaf "active:pitfall.PitNullNotAssumedLocalKt#nullInLoop(I)I:0" ["pitfall.PitNullNotAssumedLocalKt#nullInLoop(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#nullInLoop(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#nullInLoop(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#nullInLoop(I)I:0") "pitfall.PitNullNotAssumedLocalKt#nullInLoop(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#nullInLoop(I)I") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#nullInLoop(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#nullInLoop(I)I:0") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#nullInLoop(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#nullInLoop(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#nullInLoop(I)I" (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#nullInLoop(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#nullInLoop(I)I" (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#nullInLoop(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#nullInLoop(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#nullInLoop(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#nullInLoop(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#nullInLoop(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#nullInLoop(I)I:0") "pitfall.PitNullNotAssumedLocalKt#nullInLoop(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#nullInLoop(I)I:0") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#nullInLoop(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#nullInLoop(I)I:0") "pitfall.PitNullNotAssumedLocalKt#nullInLoop(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#nullInLoop(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#nullTestOfMaybe([IZ)I"

achates_tv_active_leaf "active:pitfall.PitNullNotAssumedLocalKt#nullTestOfMaybe([IZ)I:0" ["pitfall.PitNullNotAssumedLocalKt#nullTestOfMaybe([IZ)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#nullTestOfMaybe([IZ)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#nullTestOfMaybe([IZ)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#nullTestOfMaybe([IZ)I:0") "pitfall.PitNullNotAssumedLocalKt#nullTestOfMaybe([IZ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#nullTestOfMaybe([IZ)I") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#nullTestOfMaybe([IZ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#nullTestOfMaybe([IZ)I:0") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#nullTestOfMaybe([IZ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#nullTestOfMaybe([IZ)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#nullTestOfMaybe([IZ)I" (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#nullTestOfMaybe([IZ)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#nullTestOfMaybe([IZ)I" (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#nullTestOfMaybe([IZ)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#nullTestOfMaybe([IZ)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#nullTestOfMaybe([IZ)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#nullTestOfMaybe([IZ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#nullTestOfMaybe([IZ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#nullTestOfMaybe([IZ)I:0") "pitfall.PitNullNotAssumedLocalKt#nullTestOfMaybe([IZ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#nullTestOfMaybe([IZ)I:0") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#nullTestOfMaybe([IZ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#nullTestOfMaybe([IZ)I:0") "pitfall.PitNullNotAssumedLocalKt#nullTestOfMaybe([IZ)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#nullTestOfMaybe([IZ)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#reassignedUnconditionally([I)I"

achates_tv_active_leaf "active:pitfall.PitNullNotAssumedLocalKt#reassignedUnconditionally([I)I:0" ["pitfall.PitNullNotAssumedLocalKt#reassignedUnconditionally([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#reassignedUnconditionally([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#reassignedUnconditionally([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#reassignedUnconditionally([I)I:0") "pitfall.PitNullNotAssumedLocalKt#reassignedUnconditionally([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#reassignedUnconditionally([I)I") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#reassignedUnconditionally([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#reassignedUnconditionally([I)I:0") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#reassignedUnconditionally([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#reassignedUnconditionally([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#reassignedUnconditionally([I)I" (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#reassignedUnconditionally([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#reassignedUnconditionally([I)I" (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#reassignedUnconditionally([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#reassignedUnconditionally([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#reassignedUnconditionally([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#reassignedUnconditionally([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#reassignedUnconditionally([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#reassignedUnconditionally([I)I:0") "pitfall.PitNullNotAssumedLocalKt#reassignedUnconditionally([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#reassignedUnconditionally([I)I:0") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#reassignedUnconditionally([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#reassignedUnconditionally([I)I:0") "pitfall.PitNullNotAssumedLocalKt#reassignedUnconditionally([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#reassignedUnconditionally([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#viaParam([I)I"

achates_tv_active_leaf "active:pitfall.PitNullNotAssumedLocalKt#viaParam([I)I:0" ["pitfall.PitNullNotAssumedLocalKt#viaParam([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#viaParam([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#viaParam([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#viaParam([I)I:0") "pitfall.PitNullNotAssumedLocalKt#viaParam([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#viaParam([I)I") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#viaParam([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#viaParam([I)I:0") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#viaParam([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#viaParam([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#viaParam([I)I" (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#viaParam([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#viaParam([I)I" (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#viaParam([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#viaParam([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#viaParam([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#viaParam([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#viaParam([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#viaParam([I)I:0") "pitfall.PitNullNotAssumedLocalKt#viaParam([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#viaParam([I)I:0") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#viaParam([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullNotAssumedLocalKt#viaParam([I)I:0") "pitfall.PitNullNotAssumedLocalKt#viaParam([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#viaParam([I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitNullNotAssumedLocalKt.nullInLoop.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitNullNotAssumedLocalKt.nullInLoop.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitNullNotAssumedLocalKt.nullInLoop.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#maybeFresh(I)I" _root_.pitfall.PitNullNotAssumedLocalKt.maybeFresh

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#maybeFromParam([IZ)I" _root_.pitfall.PitNullNotAssumedLocalKt.maybeFromParam

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#nullInLoop(I)I" _root_.pitfall.PitNullNotAssumedLocalKt.nullInLoop

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#nullTestOfMaybe([IZ)I" _root_.pitfall.PitNullNotAssumedLocalKt.nullTestOfMaybe

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#reassignedUnconditionally([I)I" _root_.pitfall.PitNullNotAssumedLocalKt.reassignedUnconditionally

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#viaParam([I)I" _root_.pitfall.PitNullNotAssumedLocalKt.viaParam

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullNotAssumedLocalKt#maybeFresh(I)I" _root_.pitfall.PitNullNotAssumedLocalKt.maybeFresh _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullNotAssumedLocalKt#maybeFresh(I)I" _root_.pitfall.PitNullNotAssumedLocalKt.maybeFresh _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullNotAssumedLocalKt#maybeFresh(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,expr.newarray,op.icmpgt,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitNullNotAssumedLocalKt.maybeFresh.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#maybeFresh(I)I" _root_.pitfall.PitNullNotAssumedLocalKt.maybeFresh [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullNotAssumedLocalKt#maybeFromParam([IZ)I" _root_.pitfall.PitNullNotAssumedLocalKt.maybeFromParam _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullNotAssumedLocalKt#maybeFromParam([IZ)I" _root_.pitfall.PitNullNotAssumedLocalKt.maybeFromParam _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullNotAssumedLocalKt#maybeFromParam([IZ)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpne,op.ofBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem pitfall.PitNullNotAssumedLocalKt.maybeFromParam.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#maybeFromParam([IZ)I" _root_.pitfall.PitNullNotAssumedLocalKt.maybeFromParam [] [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullNotAssumedLocalKt#nullInLoop(I)I" _root_.pitfall.PitNullNotAssumedLocalKt.nullInLoop _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullNotAssumedLocalKt#nullInLoop(I)I" _root_.pitfall.PitNullNotAssumedLocalKt.nullInLoop _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullNotAssumedLocalKt#nullInLoop(I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitNullNotAssumedLocalKt.nullInLoop.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#nullInLoop(I)I" _root_.pitfall.PitNullNotAssumedLocalKt.nullInLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullNotAssumedLocalKt#nullTestOfMaybe([IZ)I" _root_.pitfall.PitNullNotAssumedLocalKt.nullTestOfMaybe _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullNotAssumedLocalKt#nullTestOfMaybe([IZ)I" _root_.pitfall.PitNullNotAssumedLocalKt.nullTestOfMaybe _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullNotAssumedLocalKt#nullTestOfMaybe([IZ)I"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.const,expr.conv,expr.load,op.icmpeq,op.isnull,op.ofBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem pitfall.PitNullNotAssumedLocalKt.nullTestOfMaybe.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#nullTestOfMaybe([IZ)I" _root_.pitfall.PitNullNotAssumedLocalKt.nullTestOfMaybe [] [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullNotAssumedLocalKt#reassignedUnconditionally([I)I" _root_.pitfall.PitNullNotAssumedLocalKt.reassignedUnconditionally _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullNotAssumedLocalKt#reassignedUnconditionally([I)I" _root_.pitfall.PitNullNotAssumedLocalKt.reassignedUnconditionally _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullNotAssumedLocalKt#reassignedUnconditionally([I)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitNullNotAssumedLocalKt.reassignedUnconditionally.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#reassignedUnconditionally([I)I" _root_.pitfall.PitNullNotAssumedLocalKt.reassignedUnconditionally [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullNotAssumedLocalKt#viaParam([I)I" _root_.pitfall.PitNullNotAssumedLocalKt.viaParam _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullNotAssumedLocalKt#viaParam([I)I" _root_.pitfall.PitNullNotAssumedLocalKt.viaParam _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullNotAssumedLocalKt#viaParam([I)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitNullNotAssumedLocalKt.viaParam.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullNotAssumedLocalKt#viaParam([I)I" _root_.pitfall.PitNullNotAssumedLocalKt.viaParam [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
