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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullCompare#bothNull([I[I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullCompare#localKnownNull()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullCompare#localNonNull(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullCompare#maybeLocal([IZ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullCompare#paramIsNull([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullCompare#reassigned([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullCompare#rowIsNull([[I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullCompare#bothNull([I[I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullCompare#localKnownNull()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullCompare#localNonNull(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullCompare#maybeLocal([IZ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullCompare#paramIsNull([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullCompare#reassigned([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullCompare#rowIsNull([[I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullCompare#bothNull([I[I)Z"

achates_tv_active_leaf "active:pitfall.PitNullCompare#bothNull([I[I)Z:0" ["pitfall.PitNullCompare#bothNull([I[I)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullCompare#bothNull([I[I)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullCompare#bothNull([I[I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullCompare#bothNull([I[I)Z:0") "pitfall.PitNullCompare#bothNull([I[I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullCompare#bothNull([I[I)Z") (achates_tv_active% "active:pitfall.PitNullCompare#bothNull([I[I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#bothNull([I[I)Z:0") (achates_tv_active% "active:pitfall.PitNullCompare#bothNull([I[I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#bothNull([I[I)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullCompare#bothNull([I[I)Z" (achates_tv_active% "active:pitfall.PitNullCompare#bothNull([I[I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullCompare#bothNull([I[I)Z" (achates_tv_active% "active:pitfall.PitNullCompare#bothNull([I[I)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullCompare#bothNull([I[I)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullCompare#bothNull([I[I)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullCompare#bothNull([I[I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#bothNull([I[I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#bothNull([I[I)Z:0") "pitfall.PitNullCompare#bothNull([I[I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#bothNull([I[I)Z:0") (achates_tv_active% "active:pitfall.PitNullCompare#bothNull([I[I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#bothNull([I[I)Z:0") "pitfall.PitNullCompare#bothNull([I[I)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitNullCompare#bothNull([I[I)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullCompare#localKnownNull()I"

achates_tv_active_leaf "active:pitfall.PitNullCompare#localKnownNull()I:0" ["pitfall.PitNullCompare#localKnownNull()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullCompare#localKnownNull()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullCompare#localKnownNull()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullCompare#localKnownNull()I:0") "pitfall.PitNullCompare#localKnownNull()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullCompare#localKnownNull()I") (achates_tv_active% "active:pitfall.PitNullCompare#localKnownNull()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#localKnownNull()I:0") (achates_tv_active% "active:pitfall.PitNullCompare#localKnownNull()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#localKnownNull()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullCompare#localKnownNull()I" (achates_tv_active% "active:pitfall.PitNullCompare#localKnownNull()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullCompare#localKnownNull()I" (achates_tv_active% "active:pitfall.PitNullCompare#localKnownNull()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullCompare#localKnownNull()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullCompare#localKnownNull()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullCompare#localKnownNull()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#localKnownNull()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#localKnownNull()I:0") "pitfall.PitNullCompare#localKnownNull()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#localKnownNull()I:0") (achates_tv_active% "active:pitfall.PitNullCompare#localKnownNull()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#localKnownNull()I:0") "pitfall.PitNullCompare#localKnownNull()I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullCompare#localKnownNull()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullCompare#localNonNull(I)I"

achates_tv_active_leaf "active:pitfall.PitNullCompare#localNonNull(I)I:0" ["pitfall.PitNullCompare#localNonNull(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullCompare#localNonNull(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullCompare#localNonNull(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullCompare#localNonNull(I)I:0") "pitfall.PitNullCompare#localNonNull(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullCompare#localNonNull(I)I") (achates_tv_active% "active:pitfall.PitNullCompare#localNonNull(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#localNonNull(I)I:0") (achates_tv_active% "active:pitfall.PitNullCompare#localNonNull(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#localNonNull(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullCompare#localNonNull(I)I" (achates_tv_active% "active:pitfall.PitNullCompare#localNonNull(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullCompare#localNonNull(I)I" (achates_tv_active% "active:pitfall.PitNullCompare#localNonNull(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullCompare#localNonNull(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullCompare#localNonNull(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullCompare#localNonNull(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#localNonNull(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#localNonNull(I)I:0") "pitfall.PitNullCompare#localNonNull(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#localNonNull(I)I:0") (achates_tv_active% "active:pitfall.PitNullCompare#localNonNull(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#localNonNull(I)I:0") "pitfall.PitNullCompare#localNonNull(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullCompare#localNonNull(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullCompare#maybeLocal([IZ)I"

achates_tv_active_leaf "active:pitfall.PitNullCompare#maybeLocal([IZ)I:0" ["pitfall.PitNullCompare#maybeLocal([IZ)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullCompare#maybeLocal([IZ)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullCompare#maybeLocal([IZ)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullCompare#maybeLocal([IZ)I:0") "pitfall.PitNullCompare#maybeLocal([IZ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullCompare#maybeLocal([IZ)I") (achates_tv_active% "active:pitfall.PitNullCompare#maybeLocal([IZ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#maybeLocal([IZ)I:0") (achates_tv_active% "active:pitfall.PitNullCompare#maybeLocal([IZ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#maybeLocal([IZ)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullCompare#maybeLocal([IZ)I" (achates_tv_active% "active:pitfall.PitNullCompare#maybeLocal([IZ)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullCompare#maybeLocal([IZ)I" (achates_tv_active% "active:pitfall.PitNullCompare#maybeLocal([IZ)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullCompare#maybeLocal([IZ)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullCompare#maybeLocal([IZ)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullCompare#maybeLocal([IZ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#maybeLocal([IZ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#maybeLocal([IZ)I:0") "pitfall.PitNullCompare#maybeLocal([IZ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#maybeLocal([IZ)I:0") (achates_tv_active% "active:pitfall.PitNullCompare#maybeLocal([IZ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#maybeLocal([IZ)I:0") "pitfall.PitNullCompare#maybeLocal([IZ)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullCompare#maybeLocal([IZ)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullCompare#paramIsNull([I)I"

achates_tv_active_leaf "active:pitfall.PitNullCompare#paramIsNull([I)I:0" ["pitfall.PitNullCompare#paramIsNull([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullCompare#paramIsNull([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullCompare#paramIsNull([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullCompare#paramIsNull([I)I:0") "pitfall.PitNullCompare#paramIsNull([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullCompare#paramIsNull([I)I") (achates_tv_active% "active:pitfall.PitNullCompare#paramIsNull([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#paramIsNull([I)I:0") (achates_tv_active% "active:pitfall.PitNullCompare#paramIsNull([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#paramIsNull([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullCompare#paramIsNull([I)I" (achates_tv_active% "active:pitfall.PitNullCompare#paramIsNull([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullCompare#paramIsNull([I)I" (achates_tv_active% "active:pitfall.PitNullCompare#paramIsNull([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullCompare#paramIsNull([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullCompare#paramIsNull([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullCompare#paramIsNull([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#paramIsNull([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#paramIsNull([I)I:0") "pitfall.PitNullCompare#paramIsNull([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#paramIsNull([I)I:0") (achates_tv_active% "active:pitfall.PitNullCompare#paramIsNull([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#paramIsNull([I)I:0") "pitfall.PitNullCompare#paramIsNull([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullCompare#paramIsNull([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullCompare#reassigned([I)I"

achates_tv_active_leaf "active:pitfall.PitNullCompare#reassigned([I)I:0" ["pitfall.PitNullCompare#reassigned([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullCompare#reassigned([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullCompare#reassigned([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullCompare#reassigned([I)I:0") "pitfall.PitNullCompare#reassigned([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullCompare#reassigned([I)I") (achates_tv_active% "active:pitfall.PitNullCompare#reassigned([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#reassigned([I)I:0") (achates_tv_active% "active:pitfall.PitNullCompare#reassigned([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#reassigned([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullCompare#reassigned([I)I" (achates_tv_active% "active:pitfall.PitNullCompare#reassigned([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullCompare#reassigned([I)I" (achates_tv_active% "active:pitfall.PitNullCompare#reassigned([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullCompare#reassigned([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullCompare#reassigned([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullCompare#reassigned([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#reassigned([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#reassigned([I)I:0") "pitfall.PitNullCompare#reassigned([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#reassigned([I)I:0") (achates_tv_active% "active:pitfall.PitNullCompare#reassigned([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#reassigned([I)I:0") "pitfall.PitNullCompare#reassigned([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullCompare#reassigned([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullCompare#rowIsNull([[I)I"

achates_tv_active_leaf "active:pitfall.PitNullCompare#rowIsNull([[I)I:0" ["pitfall.PitNullCompare#rowIsNull([[I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullCompare#rowIsNull([[I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullCompare#rowIsNull([[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullCompare#rowIsNull([[I)I:0") "pitfall.PitNullCompare#rowIsNull([[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullCompare#rowIsNull([[I)I") (achates_tv_active% "active:pitfall.PitNullCompare#rowIsNull([[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#rowIsNull([[I)I:0") (achates_tv_active% "active:pitfall.PitNullCompare#rowIsNull([[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#rowIsNull([[I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullCompare#rowIsNull([[I)I" (achates_tv_active% "active:pitfall.PitNullCompare#rowIsNull([[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullCompare#rowIsNull([[I)I" (achates_tv_active% "active:pitfall.PitNullCompare#rowIsNull([[I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullCompare#rowIsNull([[I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullCompare#rowIsNull([[I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullCompare#rowIsNull([[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#rowIsNull([[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#rowIsNull([[I)I:0") "pitfall.PitNullCompare#rowIsNull([[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#rowIsNull([[I)I:0") (achates_tv_active% "active:pitfall.PitNullCompare#rowIsNull([[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullCompare#rowIsNull([[I)I:0") "pitfall.PitNullCompare#rowIsNull([[I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullCompare#rowIsNull([[I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullCompare#bothNull([I[I)Z" _root_.pitfall.PitNullCompare.bothNull

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullCompare#localKnownNull()I" _root_.pitfall.PitNullCompare.localKnownNull

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullCompare#localNonNull(I)I" _root_.pitfall.PitNullCompare.localNonNull

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullCompare#maybeLocal([IZ)I" _root_.pitfall.PitNullCompare.maybeLocal

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullCompare#paramIsNull([I)I" _root_.pitfall.PitNullCompare.paramIsNull

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullCompare#reassigned([I)I" _root_.pitfall.PitNullCompare.reassigned

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullCompare#rowIsNull([[I)I" _root_.pitfall.PitNullCompare.rowIsNull

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullCompare#bothNull([I[I)Z" _root_.pitfall.PitNullCompare.bothNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullCompare#bothNull([I[I)Z" _root_.pitfall.PitNullCompare.bothNull _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullCompare#bothNull([I[I)Z"
-- tv-kinds: cond.nullcmp,expr.const,expr.conv,expr.load,op.isnull,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem pitfall.PitNullCompare.bothNull.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullCompare#bothNull([I[I)Z" _root_.pitfall.PitNullCompare.bothNull [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullCompare#localKnownNull()I" _root_.pitfall.PitNullCompare.localKnownNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullCompare#localKnownNull()I" _root_.pitfall.PitNullCompare.localKnownNull _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullCompare#localKnownNull()I"
-- tv-kinds: cond.nullcmp,expr.const,expr.load,op.notnull,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitNullCompare.localKnownNull.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullCompare#localKnownNull()I" _root_.pitfall.PitNullCompare.localKnownNull [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullCompare#localNonNull(I)I" _root_.pitfall.PitNullCompare.localNonNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullCompare#localNonNull(I)I" _root_.pitfall.PitNullCompare.localNonNull _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullCompare#localNonNull(I)I"
-- tv-kinds: cond.nullcmp,expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iand,op.isnull,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitNullCompare.localNonNull.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullCompare#localNonNull(I)I" _root_.pitfall.PitNullCompare.localNonNull [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullCompare#maybeLocal([IZ)I" _root_.pitfall.PitNullCompare.maybeLocal _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullCompare#maybeLocal([IZ)I" _root_.pitfall.PitNullCompare.maybeLocal _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullCompare#maybeLocal([IZ)I"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.const,expr.conv,expr.load,op.icmpeq,op.notnull,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem pitfall.PitNullCompare.maybeLocal.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullCompare#maybeLocal([IZ)I" _root_.pitfall.PitNullCompare.maybeLocal [] [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullCompare#paramIsNull([I)I" _root_.pitfall.PitNullCompare.paramIsNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullCompare#paramIsNull([I)I" _root_.pitfall.PitNullCompare.paramIsNull _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullCompare#paramIsNull([I)I"
-- tv-kinds: cond.nullcmp,expr.const,expr.load,op.notnull,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitNullCompare.paramIsNull.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullCompare#paramIsNull([I)I" _root_.pitfall.PitNullCompare.paramIsNull [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullCompare#reassigned([I)I" _root_.pitfall.PitNullCompare.reassigned _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullCompare#reassigned([I)I" _root_.pitfall.PitNullCompare.reassigned _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullCompare#reassigned([I)I"
-- tv-kinds: cond.nullcmp,expr.alen,expr.const,expr.load,op.notnull,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitNullCompare.reassigned.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullCompare#reassigned([I)I" _root_.pitfall.PitNullCompare.reassigned [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullCompare#rowIsNull([[I)I" _root_.pitfall.PitNullCompare.rowIsNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullCompare#rowIsNull([[I)I" _root_.pitfall.PitNullCompare.rowIsNull _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullCompare#rowIsNull([[I)I"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.alen,expr.const,expr.load,op.icmpne,op.notnull,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitNullCompare.rowIsNull.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullCompare#rowIsNull([[I)I" _root_.pitfall.PitNullCompare.rowIsNull [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
