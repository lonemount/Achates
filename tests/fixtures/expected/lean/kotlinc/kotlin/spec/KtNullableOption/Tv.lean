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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 10

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 11

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 12

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtNullableOptionKt#fillIfPresent([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtNullableOptionKt#isMissing([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtNullableOptionKt#lenOf([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtNullableOptionKt#longSum([J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtNullableOptionKt#makeFillLen(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtNullableOptionKt#makeThenLen(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtNullableOptionKt#maybeNew(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtNullableOptionKt#orNew([II)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtNullableOptionKt#passAlong([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtNullableOptionKt#rowCount([[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtNullableOptionKt#rowLen([[II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtNullableOptionKt#twoNullable([I[I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtNullableOptionKt#fillIfPresent([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtNullableOptionKt#isMissing([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtNullableOptionKt#lenOf([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtNullableOptionKt#longSum([J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtNullableOptionKt#makeFillLen(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtNullableOptionKt#makeThenLen(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtNullableOptionKt#maybeNew(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtNullableOptionKt#orNew([II)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtNullableOptionKt#passAlong([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtNullableOptionKt#rowCount([[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtNullableOptionKt#rowLen([[II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtNullableOptionKt#twoNullable([I[I)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtNullableOptionKt#fillIfPresent([II)V"

achates_tv_active_leaf "active:spec.KtNullableOptionKt#fillIfPresent([II)V:0" ["spec.KtNullableOptionKt#fillIfPresent([II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.KtNullableOptionKt#fillIfPresent([II)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtNullableOptionKt#fillIfPresent([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtNullableOptionKt#fillIfPresent([II)V:0") "spec.KtNullableOptionKt#fillIfPresent([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtNullableOptionKt#fillIfPresent([II)V") (achates_tv_active% "active:spec.KtNullableOptionKt#fillIfPresent([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#fillIfPresent([II)V:0") (achates_tv_active% "active:spec.KtNullableOptionKt#fillIfPresent([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#fillIfPresent([II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtNullableOptionKt#fillIfPresent([II)V" (achates_tv_active% "active:spec.KtNullableOptionKt#fillIfPresent([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtNullableOptionKt#fillIfPresent([II)V" (achates_tv_active% "active:spec.KtNullableOptionKt#fillIfPresent([II)V:0")

achates_tv_reads _root_.Ir.doc "spec.KtNullableOptionKt#fillIfPresent([II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.KtNullableOptionKt#fillIfPresent([II)V"

achates_tv_route_record _root_.Ir.doc "spec.KtNullableOptionKt#fillIfPresent([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#fillIfPresent([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#fillIfPresent([II)V:0") "spec.KtNullableOptionKt#fillIfPresent([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#fillIfPresent([II)V:0") (achates_tv_active% "active:spec.KtNullableOptionKt#fillIfPresent([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#fillIfPresent([II)V:0") "spec.KtNullableOptionKt#fillIfPresent([II)V"

achates_tv_words _root_.Ir.doc "spec.KtNullableOptionKt#fillIfPresent([II)V"

achates_tv_activation_root _root_.Ir.doc "spec.KtNullableOptionKt#isMissing([I)I"

achates_tv_active_leaf "active:spec.KtNullableOptionKt#isMissing([I)I:0" ["spec.KtNullableOptionKt#isMissing([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtNullableOptionKt#isMissing([I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtNullableOptionKt#isMissing([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtNullableOptionKt#isMissing([I)I:0") "spec.KtNullableOptionKt#isMissing([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtNullableOptionKt#isMissing([I)I") (achates_tv_active% "active:spec.KtNullableOptionKt#isMissing([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#isMissing([I)I:0") (achates_tv_active% "active:spec.KtNullableOptionKt#isMissing([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#isMissing([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtNullableOptionKt#isMissing([I)I" (achates_tv_active% "active:spec.KtNullableOptionKt#isMissing([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtNullableOptionKt#isMissing([I)I" (achates_tv_active% "active:spec.KtNullableOptionKt#isMissing([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtNullableOptionKt#isMissing([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtNullableOptionKt#isMissing([I)I"

achates_tv_route_record _root_.Ir.doc "spec.KtNullableOptionKt#isMissing([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#isMissing([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#isMissing([I)I:0") "spec.KtNullableOptionKt#isMissing([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#isMissing([I)I:0") (achates_tv_active% "active:spec.KtNullableOptionKt#isMissing([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#isMissing([I)I:0") "spec.KtNullableOptionKt#isMissing([I)I"

achates_tv_words _root_.Ir.doc "spec.KtNullableOptionKt#isMissing([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtNullableOptionKt#lenOf([I)I"

achates_tv_active_leaf "active:spec.KtNullableOptionKt#lenOf([I)I:0" ["spec.KtNullableOptionKt#lenOf([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtNullableOptionKt#lenOf([I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtNullableOptionKt#lenOf([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtNullableOptionKt#lenOf([I)I:0") "spec.KtNullableOptionKt#lenOf([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtNullableOptionKt#lenOf([I)I") (achates_tv_active% "active:spec.KtNullableOptionKt#lenOf([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#lenOf([I)I:0") (achates_tv_active% "active:spec.KtNullableOptionKt#lenOf([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#lenOf([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtNullableOptionKt#lenOf([I)I" (achates_tv_active% "active:spec.KtNullableOptionKt#lenOf([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtNullableOptionKt#lenOf([I)I" (achates_tv_active% "active:spec.KtNullableOptionKt#lenOf([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtNullableOptionKt#lenOf([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtNullableOptionKt#lenOf([I)I"

achates_tv_route_record _root_.Ir.doc "spec.KtNullableOptionKt#lenOf([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#lenOf([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#lenOf([I)I:0") "spec.KtNullableOptionKt#lenOf([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#lenOf([I)I:0") (achates_tv_active% "active:spec.KtNullableOptionKt#lenOf([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#lenOf([I)I:0") "spec.KtNullableOptionKt#lenOf([I)I"

achates_tv_words _root_.Ir.doc "spec.KtNullableOptionKt#lenOf([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtNullableOptionKt#longSum([J)J"

achates_tv_active_leaf "active:spec.KtNullableOptionKt#longSum([J)J:0" ["spec.KtNullableOptionKt#longSum([J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.KtNullableOptionKt#longSum([J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtNullableOptionKt#longSum([J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtNullableOptionKt#longSum([J)J:0") "spec.KtNullableOptionKt#longSum([J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtNullableOptionKt#longSum([J)J") (achates_tv_active% "active:spec.KtNullableOptionKt#longSum([J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#longSum([J)J:0") (achates_tv_active% "active:spec.KtNullableOptionKt#longSum([J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#longSum([J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtNullableOptionKt#longSum([J)J" (achates_tv_active% "active:spec.KtNullableOptionKt#longSum([J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtNullableOptionKt#longSum([J)J" (achates_tv_active% "active:spec.KtNullableOptionKt#longSum([J)J:0")

achates_tv_reads _root_.Ir.doc "spec.KtNullableOptionKt#longSum([J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.KtNullableOptionKt#longSum([J)J"

achates_tv_route_record _root_.Ir.doc "spec.KtNullableOptionKt#longSum([J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#longSum([J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#longSum([J)J:0") "spec.KtNullableOptionKt#longSum([J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#longSum([J)J:0") (achates_tv_active% "active:spec.KtNullableOptionKt#longSum([J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#longSum([J)J:0") "spec.KtNullableOptionKt#longSum([J)J"

achates_tv_words _root_.Ir.doc "spec.KtNullableOptionKt#longSum([J)J"

achates_tv_activation_root _root_.Ir.doc "spec.KtNullableOptionKt#makeFillLen(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.KtNullableOptionKt#makeFillLen(II)I" "spec.KtNullableOptionKt#fillIfPresent([II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.KtNullableOptionKt#makeFillLen(II)I" "spec.KtNullableOptionKt#makeFillLen(II)I" "spec.KtNullableOptionKt#fillIfPresent([II)V"

achates_tv_activation_edge _root_.Ir.doc "spec.KtNullableOptionKt#makeFillLen(II)I" "spec.KtNullableOptionKt#lenOf([I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.KtNullableOptionKt#makeFillLen(II)I" "spec.KtNullableOptionKt#makeFillLen(II)I" "spec.KtNullableOptionKt#lenOf([I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.KtNullableOptionKt#makeFillLen(II)I" "spec.KtNullableOptionKt#maybeNew(I)[I"

achates_tv_activation_reach _root_.Ir.doc "spec.KtNullableOptionKt#makeFillLen(II)I" "spec.KtNullableOptionKt#makeFillLen(II)I" "spec.KtNullableOptionKt#maybeNew(I)[I"

achates_tv_active_leaf "active:spec.KtNullableOptionKt#makeFillLen(II)I:0" ["spec.KtNullableOptionKt#fillIfPresent([II)V", "spec.KtNullableOptionKt#lenOf([I)I", "spec.KtNullableOptionKt#makeFillLen(II)I", "spec.KtNullableOptionKt#maybeNew(I)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtNullableOptionKt#makeFillLen(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.KtNullableOptionKt#makeFillLen(II)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.KtNullableOptionKt#makeFillLen(II)I:0") 2

achates_tv_order_key (achates_tv_active% "active:spec.KtNullableOptionKt#makeFillLen(II)I:0") 3

achates_tv_order_merge (achates_tv_active% "active:spec.KtNullableOptionKt#makeFillLen(II)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.KtNullableOptionKt#makeFillLen(II)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.KtNullableOptionKt#makeFillLen(II)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.KtNullableOptionKt#makeFillLen(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtNullableOptionKt#makeFillLen(II)I:0") "spec.KtNullableOptionKt#fillIfPresent([II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.KtNullableOptionKt#makeFillLen(II)I:0") "spec.KtNullableOptionKt#lenOf([I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.KtNullableOptionKt#makeFillLen(II)I:0") "spec.KtNullableOptionKt#makeFillLen(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.KtNullableOptionKt#makeFillLen(II)I:0") "spec.KtNullableOptionKt#maybeNew(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtNullableOptionKt#fillIfPresent([II)V") (achates_tv_active% "active:spec.KtNullableOptionKt#makeFillLen(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtNullableOptionKt#lenOf([I)I") (achates_tv_active% "active:spec.KtNullableOptionKt#makeFillLen(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtNullableOptionKt#makeFillLen(II)I") (achates_tv_active% "active:spec.KtNullableOptionKt#makeFillLen(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtNullableOptionKt#maybeNew(I)[I") (achates_tv_active% "active:spec.KtNullableOptionKt#makeFillLen(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#makeFillLen(II)I:0") (achates_tv_active% "active:spec.KtNullableOptionKt#makeFillLen(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#makeFillLen(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtNullableOptionKt#makeFillLen(II)I" (achates_tv_active% "active:spec.KtNullableOptionKt#makeFillLen(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtNullableOptionKt#makeFillLen(II)I" (achates_tv_active% "active:spec.KtNullableOptionKt#makeFillLen(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtNullableOptionKt#makeFillLen(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtNullableOptionKt#makeFillLen(II)I"

achates_tv_route_record _root_.Ir.doc "spec.KtNullableOptionKt#makeFillLen(II)I"

achates_tv_route_record _root_.Ir.doc "spec.KtNullableOptionKt#maybeNew(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#makeFillLen(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#makeFillLen(II)I:0") "spec.KtNullableOptionKt#fillIfPresent([II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#makeFillLen(II)I:0") "spec.KtNullableOptionKt#lenOf([I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#makeFillLen(II)I:0") "spec.KtNullableOptionKt#makeFillLen(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#makeFillLen(II)I:0") "spec.KtNullableOptionKt#maybeNew(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#makeFillLen(II)I:0") (achates_tv_active% "active:spec.KtNullableOptionKt#makeFillLen(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#makeFillLen(II)I:0") "spec.KtNullableOptionKt#makeFillLen(II)I"

achates_tv_words _root_.Ir.doc "spec.KtNullableOptionKt#makeFillLen(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtNullableOptionKt#makeThenLen(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.KtNullableOptionKt#makeThenLen(I)I" "spec.KtNullableOptionKt#lenOf([I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.KtNullableOptionKt#makeThenLen(I)I" "spec.KtNullableOptionKt#makeThenLen(I)I" "spec.KtNullableOptionKt#lenOf([I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.KtNullableOptionKt#makeThenLen(I)I" "spec.KtNullableOptionKt#maybeNew(I)[I"

achates_tv_activation_reach _root_.Ir.doc "spec.KtNullableOptionKt#makeThenLen(I)I" "spec.KtNullableOptionKt#makeThenLen(I)I" "spec.KtNullableOptionKt#maybeNew(I)[I"

achates_tv_active_leaf "active:spec.KtNullableOptionKt#makeThenLen(I)I:0" ["spec.KtNullableOptionKt#lenOf([I)I", "spec.KtNullableOptionKt#makeThenLen(I)I", "spec.KtNullableOptionKt#maybeNew(I)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtNullableOptionKt#makeThenLen(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.KtNullableOptionKt#makeThenLen(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.KtNullableOptionKt#makeThenLen(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.KtNullableOptionKt#makeThenLen(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.KtNullableOptionKt#makeThenLen(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.KtNullableOptionKt#makeThenLen(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.KtNullableOptionKt#makeThenLen(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtNullableOptionKt#makeThenLen(I)I:0") "spec.KtNullableOptionKt#lenOf([I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.KtNullableOptionKt#makeThenLen(I)I:0") "spec.KtNullableOptionKt#makeThenLen(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.KtNullableOptionKt#makeThenLen(I)I:0") "spec.KtNullableOptionKt#maybeNew(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtNullableOptionKt#lenOf([I)I") (achates_tv_active% "active:spec.KtNullableOptionKt#makeThenLen(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtNullableOptionKt#makeThenLen(I)I") (achates_tv_active% "active:spec.KtNullableOptionKt#makeThenLen(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtNullableOptionKt#maybeNew(I)[I") (achates_tv_active% "active:spec.KtNullableOptionKt#makeThenLen(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#makeThenLen(I)I:0") (achates_tv_active% "active:spec.KtNullableOptionKt#makeThenLen(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#makeThenLen(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtNullableOptionKt#makeThenLen(I)I" (achates_tv_active% "active:spec.KtNullableOptionKt#makeThenLen(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtNullableOptionKt#makeThenLen(I)I" (achates_tv_active% "active:spec.KtNullableOptionKt#makeThenLen(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtNullableOptionKt#makeThenLen(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtNullableOptionKt#makeThenLen(I)I"

achates_tv_route_record _root_.Ir.doc "spec.KtNullableOptionKt#makeThenLen(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#makeThenLen(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#makeThenLen(I)I:0") "spec.KtNullableOptionKt#lenOf([I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#makeThenLen(I)I:0") "spec.KtNullableOptionKt#makeThenLen(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#makeThenLen(I)I:0") "spec.KtNullableOptionKt#maybeNew(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#makeThenLen(I)I:0") (achates_tv_active% "active:spec.KtNullableOptionKt#makeThenLen(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#makeThenLen(I)I:0") "spec.KtNullableOptionKt#makeThenLen(I)I"

achates_tv_words _root_.Ir.doc "spec.KtNullableOptionKt#makeThenLen(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtNullableOptionKt#maybeNew(I)[I"

achates_tv_active_leaf "active:spec.KtNullableOptionKt#maybeNew(I)[I:0" ["spec.KtNullableOptionKt#maybeNew(I)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtNullableOptionKt#maybeNew(I)[I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtNullableOptionKt#maybeNew(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtNullableOptionKt#maybeNew(I)[I:0") "spec.KtNullableOptionKt#maybeNew(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtNullableOptionKt#maybeNew(I)[I") (achates_tv_active% "active:spec.KtNullableOptionKt#maybeNew(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#maybeNew(I)[I:0") (achates_tv_active% "active:spec.KtNullableOptionKt#maybeNew(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#maybeNew(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtNullableOptionKt#maybeNew(I)[I" (achates_tv_active% "active:spec.KtNullableOptionKt#maybeNew(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtNullableOptionKt#maybeNew(I)[I" (achates_tv_active% "active:spec.KtNullableOptionKt#maybeNew(I)[I:0")

achates_tv_reads _root_.Ir.doc "spec.KtNullableOptionKt#maybeNew(I)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtNullableOptionKt#maybeNew(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#maybeNew(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#maybeNew(I)[I:0") "spec.KtNullableOptionKt#maybeNew(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#maybeNew(I)[I:0") (achates_tv_active% "active:spec.KtNullableOptionKt#maybeNew(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#maybeNew(I)[I:0") "spec.KtNullableOptionKt#maybeNew(I)[I"

achates_tv_words _root_.Ir.doc "spec.KtNullableOptionKt#maybeNew(I)[I"

achates_tv_activation_root _root_.Ir.doc "spec.KtNullableOptionKt#orNew([II)[I"

achates_tv_active_leaf "active:spec.KtNullableOptionKt#orNew([II)[I:0" ["spec.KtNullableOptionKt#orNew([II)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtNullableOptionKt#orNew([II)[I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtNullableOptionKt#orNew([II)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtNullableOptionKt#orNew([II)[I:0") "spec.KtNullableOptionKt#orNew([II)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtNullableOptionKt#orNew([II)[I") (achates_tv_active% "active:spec.KtNullableOptionKt#orNew([II)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#orNew([II)[I:0") (achates_tv_active% "active:spec.KtNullableOptionKt#orNew([II)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#orNew([II)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtNullableOptionKt#orNew([II)[I" (achates_tv_active% "active:spec.KtNullableOptionKt#orNew([II)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtNullableOptionKt#orNew([II)[I" (achates_tv_active% "active:spec.KtNullableOptionKt#orNew([II)[I:0")

achates_tv_reads _root_.Ir.doc "spec.KtNullableOptionKt#orNew([II)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtNullableOptionKt#orNew([II)[I"

achates_tv_route_record _root_.Ir.doc "spec.KtNullableOptionKt#orNew([II)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#orNew([II)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#orNew([II)[I:0") "spec.KtNullableOptionKt#orNew([II)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#orNew([II)[I:0") (achates_tv_active% "active:spec.KtNullableOptionKt#orNew([II)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#orNew([II)[I:0") "spec.KtNullableOptionKt#orNew([II)[I"

achates_tv_words _root_.Ir.doc "spec.KtNullableOptionKt#orNew([II)[I"

achates_tv_activation_root _root_.Ir.doc "spec.KtNullableOptionKt#passAlong([II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.KtNullableOptionKt#passAlong([II)I" "spec.KtNullableOptionKt#fillIfPresent([II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.KtNullableOptionKt#passAlong([II)I" "spec.KtNullableOptionKt#passAlong([II)I" "spec.KtNullableOptionKt#fillIfPresent([II)V"

achates_tv_activation_edge _root_.Ir.doc "spec.KtNullableOptionKt#passAlong([II)I" "spec.KtNullableOptionKt#lenOf([I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.KtNullableOptionKt#passAlong([II)I" "spec.KtNullableOptionKt#passAlong([II)I" "spec.KtNullableOptionKt#lenOf([I)I"

achates_tv_active_leaf "active:spec.KtNullableOptionKt#passAlong([II)I:0" ["spec.KtNullableOptionKt#fillIfPresent([II)V", "spec.KtNullableOptionKt#lenOf([I)I", "spec.KtNullableOptionKt#passAlong([II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtNullableOptionKt#passAlong([II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.KtNullableOptionKt#passAlong([II)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.KtNullableOptionKt#passAlong([II)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.KtNullableOptionKt#passAlong([II)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.KtNullableOptionKt#passAlong([II)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.KtNullableOptionKt#passAlong([II)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.KtNullableOptionKt#passAlong([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtNullableOptionKt#passAlong([II)I:0") "spec.KtNullableOptionKt#fillIfPresent([II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.KtNullableOptionKt#passAlong([II)I:0") "spec.KtNullableOptionKt#lenOf([I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.KtNullableOptionKt#passAlong([II)I:0") "spec.KtNullableOptionKt#passAlong([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtNullableOptionKt#fillIfPresent([II)V") (achates_tv_active% "active:spec.KtNullableOptionKt#passAlong([II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtNullableOptionKt#lenOf([I)I") (achates_tv_active% "active:spec.KtNullableOptionKt#passAlong([II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtNullableOptionKt#passAlong([II)I") (achates_tv_active% "active:spec.KtNullableOptionKt#passAlong([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#passAlong([II)I:0") (achates_tv_active% "active:spec.KtNullableOptionKt#passAlong([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#passAlong([II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtNullableOptionKt#passAlong([II)I" (achates_tv_active% "active:spec.KtNullableOptionKt#passAlong([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtNullableOptionKt#passAlong([II)I" (achates_tv_active% "active:spec.KtNullableOptionKt#passAlong([II)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtNullableOptionKt#passAlong([II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtNullableOptionKt#passAlong([II)I"

achates_tv_route_record _root_.Ir.doc "spec.KtNullableOptionKt#passAlong([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#passAlong([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#passAlong([II)I:0") "spec.KtNullableOptionKt#fillIfPresent([II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#passAlong([II)I:0") "spec.KtNullableOptionKt#lenOf([I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#passAlong([II)I:0") "spec.KtNullableOptionKt#passAlong([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#passAlong([II)I:0") (achates_tv_active% "active:spec.KtNullableOptionKt#passAlong([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#passAlong([II)I:0") "spec.KtNullableOptionKt#passAlong([II)I"

achates_tv_words _root_.Ir.doc "spec.KtNullableOptionKt#passAlong([II)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtNullableOptionKt#rowCount([[I)I"

achates_tv_active_leaf "active:spec.KtNullableOptionKt#rowCount([[I)I:0" ["spec.KtNullableOptionKt#rowCount([[I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtNullableOptionKt#rowCount([[I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtNullableOptionKt#rowCount([[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtNullableOptionKt#rowCount([[I)I:0") "spec.KtNullableOptionKt#rowCount([[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtNullableOptionKt#rowCount([[I)I") (achates_tv_active% "active:spec.KtNullableOptionKt#rowCount([[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#rowCount([[I)I:0") (achates_tv_active% "active:spec.KtNullableOptionKt#rowCount([[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#rowCount([[I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtNullableOptionKt#rowCount([[I)I" (achates_tv_active% "active:spec.KtNullableOptionKt#rowCount([[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtNullableOptionKt#rowCount([[I)I" (achates_tv_active% "active:spec.KtNullableOptionKt#rowCount([[I)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtNullableOptionKt#rowCount([[I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtNullableOptionKt#rowCount([[I)I"

achates_tv_route_record _root_.Ir.doc "spec.KtNullableOptionKt#rowCount([[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#rowCount([[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#rowCount([[I)I:0") "spec.KtNullableOptionKt#rowCount([[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#rowCount([[I)I:0") (achates_tv_active% "active:spec.KtNullableOptionKt#rowCount([[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#rowCount([[I)I:0") "spec.KtNullableOptionKt#rowCount([[I)I"

achates_tv_words _root_.Ir.doc "spec.KtNullableOptionKt#rowCount([[I)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtNullableOptionKt#rowLen([[II)I"

achates_tv_active_leaf "active:spec.KtNullableOptionKt#rowLen([[II)I:0" ["spec.KtNullableOptionKt#rowLen([[II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtNullableOptionKt#rowLen([[II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtNullableOptionKt#rowLen([[II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtNullableOptionKt#rowLen([[II)I:0") "spec.KtNullableOptionKt#rowLen([[II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtNullableOptionKt#rowLen([[II)I") (achates_tv_active% "active:spec.KtNullableOptionKt#rowLen([[II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#rowLen([[II)I:0") (achates_tv_active% "active:spec.KtNullableOptionKt#rowLen([[II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#rowLen([[II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtNullableOptionKt#rowLen([[II)I" (achates_tv_active% "active:spec.KtNullableOptionKt#rowLen([[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtNullableOptionKt#rowLen([[II)I" (achates_tv_active% "active:spec.KtNullableOptionKt#rowLen([[II)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtNullableOptionKt#rowLen([[II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtNullableOptionKt#rowLen([[II)I"

achates_tv_route_record _root_.Ir.doc "spec.KtNullableOptionKt#rowLen([[II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#rowLen([[II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#rowLen([[II)I:0") "spec.KtNullableOptionKt#rowLen([[II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#rowLen([[II)I:0") (achates_tv_active% "active:spec.KtNullableOptionKt#rowLen([[II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#rowLen([[II)I:0") "spec.KtNullableOptionKt#rowLen([[II)I"

achates_tv_words _root_.Ir.doc "spec.KtNullableOptionKt#rowLen([[II)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtNullableOptionKt#twoNullable([I[I)I"

achates_tv_active_leaf "active:spec.KtNullableOptionKt#twoNullable([I[I)I:0" ["spec.KtNullableOptionKt#twoNullable([I[I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtNullableOptionKt#twoNullable([I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtNullableOptionKt#twoNullable([I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtNullableOptionKt#twoNullable([I[I)I:0") "spec.KtNullableOptionKt#twoNullable([I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtNullableOptionKt#twoNullable([I[I)I") (achates_tv_active% "active:spec.KtNullableOptionKt#twoNullable([I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#twoNullable([I[I)I:0") (achates_tv_active% "active:spec.KtNullableOptionKt#twoNullable([I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#twoNullable([I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtNullableOptionKt#twoNullable([I[I)I" (achates_tv_active% "active:spec.KtNullableOptionKt#twoNullable([I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtNullableOptionKt#twoNullable([I[I)I" (achates_tv_active% "active:spec.KtNullableOptionKt#twoNullable([I[I)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtNullableOptionKt#twoNullable([I[I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtNullableOptionKt#twoNullable([I[I)I"

achates_tv_route_record _root_.Ir.doc "spec.KtNullableOptionKt#twoNullable([I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#twoNullable([I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#twoNullable([I[I)I:0") "spec.KtNullableOptionKt#twoNullable([I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#twoNullable([I[I)I:0") (achates_tv_active% "active:spec.KtNullableOptionKt#twoNullable([I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtNullableOptionKt#twoNullable([I[I)I:0") "spec.KtNullableOptionKt#twoNullable([I[I)I"

achates_tv_words _root_.Ir.doc "spec.KtNullableOptionKt#twoNullable([I[I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtNullableOptionKt.fillIfPresent.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.KtNullableOptionKt.fillIfPresent.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtNullableOptionKt.fillIfPresent.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtNullableOptionKt.longSum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.KtNullableOptionKt.longSum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtNullableOptionKt.longSum.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.KtNullableOptionKt#fillIfPresent([II)V" _root_.spec.KtNullableOptionKt.fillIfPresent

achates_tv_scalar_entry _root_.Ir.doc "spec.KtNullableOptionKt#isMissing([I)I" _root_.spec.KtNullableOptionKt.isMissing

achates_tv_scalar_entry _root_.Ir.doc "spec.KtNullableOptionKt#lenOf([I)I" _root_.spec.KtNullableOptionKt.lenOf

achates_tv_scalar_entry _root_.Ir.doc "spec.KtNullableOptionKt#longSum([J)J" _root_.spec.KtNullableOptionKt.longSum

achates_tv_scalar_entry _root_.Ir.doc "spec.KtNullableOptionKt#makeFillLen(II)I" _root_.spec.KtNullableOptionKt.makeFillLen

achates_tv_scalar_entry _root_.Ir.doc "spec.KtNullableOptionKt#makeThenLen(I)I" _root_.spec.KtNullableOptionKt.makeThenLen

achates_tv_scalar_entry _root_.Ir.doc "spec.KtNullableOptionKt#maybeNew(I)[I" _root_.spec.KtNullableOptionKt.maybeNew

achates_tv_scalar_entry _root_.Ir.doc "spec.KtNullableOptionKt#orNew([II)[I" _root_.spec.KtNullableOptionKt.orNew

achates_tv_scalar_entry _root_.Ir.doc "spec.KtNullableOptionKt#passAlong([II)I" _root_.spec.KtNullableOptionKt.passAlong

achates_tv_scalar_entry _root_.Ir.doc "spec.KtNullableOptionKt#rowCount([[I)I" _root_.spec.KtNullableOptionKt.rowCount

achates_tv_scalar_entry _root_.Ir.doc "spec.KtNullableOptionKt#rowLen([[II)I" _root_.spec.KtNullableOptionKt.rowLen

achates_tv_scalar_entry _root_.Ir.doc "spec.KtNullableOptionKt#twoNullable([I[I)I" _root_.spec.KtNullableOptionKt.twoNullable

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtNullableOptionKt#fillIfPresent([II)V" _root_.spec.KtNullableOptionKt.fillIfPresent _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtNullableOptionKt#fillIfPresent([II)V" _root_.spec.KtNullableOptionKt.fillIfPresent _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtNullableOptionKt#fillIfPresent([II)V"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.alen,expr.binop,expr.const,expr.load,flag.nullable,op.iadd,op.icmpge,op.notnull,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.KtNullableOptionKt.fillIfPresent.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtNullableOptionKt#fillIfPresent([II)V" _root_.spec.KtNullableOptionKt.fillIfPresent [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtNullableOptionKt#isMissing([I)I" _root_.spec.KtNullableOptionKt.isMissing _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtNullableOptionKt#isMissing([I)I" _root_.spec.KtNullableOptionKt.isMissing _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtNullableOptionKt#isMissing([I)I"
-- tv-kinds: cond.nullcmp,expr.const,expr.load,flag.nullable,op.notnull,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.KtNullableOptionKt.isMissing.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtNullableOptionKt#isMissing([I)I" _root_.spec.KtNullableOptionKt.isMissing [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtNullableOptionKt#lenOf([I)I" _root_.spec.KtNullableOptionKt.lenOf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtNullableOptionKt#lenOf([I)I" _root_.spec.KtNullableOptionKt.lenOf _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtNullableOptionKt#lenOf([I)I"
-- tv-kinds: cond.nullcmp,expr.alen,expr.const,expr.load,flag.nullable,op.notnull,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.KtNullableOptionKt.lenOf.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtNullableOptionKt#lenOf([I)I" _root_.spec.KtNullableOptionKt.lenOf [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtNullableOptionKt#longSum([J)J" _root_.spec.KtNullableOptionKt.longSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtNullableOptionKt#longSum([J)J" _root_.spec.KtNullableOptionKt.longSum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtNullableOptionKt#longSum([J)J"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.alen,expr.binop,expr.const,expr.load,flag.nullable,op.iadd,op.icmpge,op.isnull,op.ladd,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.KtNullableOptionKt.longSum.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtNullableOptionKt#longSum([J)J" _root_.spec.KtNullableOptionKt.longSum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtNullableOptionKt#maybeNew(I)[I" _root_.spec.KtNullableOptionKt.maybeNew _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtNullableOptionKt#maybeNew(I)[I" _root_.spec.KtNullableOptionKt.maybeNew _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtNullableOptionKt#maybeNew(I)[I"
-- tv-kinds: cond.cmp,expr.const,expr.load,expr.newarray,flag.nullable,op.icmplt,place.local,stmt.assign,stmt.check.newsize,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.KtNullableOptionKt.maybeNew.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtNullableOptionKt#maybeNew(I)[I" _root_.spec.KtNullableOptionKt.maybeNew [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtNullableOptionKt#makeFillLen(II)I" _root_.spec.KtNullableOptionKt.makeFillLen _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtNullableOptionKt#makeFillLen(II)I" _root_.spec.KtNullableOptionKt.makeFillLen _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtNullableOptionKt#makeFillLen(II)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.assign,stmt.call,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.KtNullableOptionKt.makeFillLen.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtNullableOptionKt#makeFillLen(II)I" _root_.spec.KtNullableOptionKt.makeFillLen [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtNullableOptionKt#makeThenLen(I)I" _root_.spec.KtNullableOptionKt.makeThenLen _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtNullableOptionKt#makeThenLen(I)I" _root_.spec.KtNullableOptionKt.makeThenLen _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtNullableOptionKt#makeThenLen(I)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.assign,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.KtNullableOptionKt.makeThenLen.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtNullableOptionKt#makeThenLen(I)I" _root_.spec.KtNullableOptionKt.makeThenLen [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtNullableOptionKt#orNew([II)[I" _root_.spec.KtNullableOptionKt.orNew _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtNullableOptionKt#orNew([II)[I" _root_.spec.KtNullableOptionKt.orNew _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtNullableOptionKt#orNew([II)[I"
-- tv-kinds: cond.nullcmp,expr.alen,expr.binop,expr.const,expr.load,expr.newarray,flag.nullable,op.iadd,op.notnull,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.KtNullableOptionKt.orNew.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtNullableOptionKt#orNew([II)[I" _root_.spec.KtNullableOptionKt.orNew [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtNullableOptionKt#passAlong([II)I" _root_.spec.KtNullableOptionKt.passAlong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtNullableOptionKt#passAlong([II)I" _root_.spec.KtNullableOptionKt.passAlong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtNullableOptionKt#passAlong([II)I"
-- tv-kinds: call.static,expr.load,flag.nullable,place.local,stmt.assign,stmt.call,stmt.return,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem spec.KtNullableOptionKt.passAlong.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtNullableOptionKt#passAlong([II)I" _root_.spec.KtNullableOptionKt.passAlong [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtNullableOptionKt#rowCount([[I)I" _root_.spec.KtNullableOptionKt.rowCount _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtNullableOptionKt#rowCount([[I)I" _root_.spec.KtNullableOptionKt.rowCount _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtNullableOptionKt#rowCount([[I)I"
-- tv-kinds: cond.nullcmp,expr.alen,expr.const,expr.load,flag.nullable,op.notnull,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.KtNullableOptionKt.rowCount.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtNullableOptionKt#rowCount([[I)I" _root_.spec.KtNullableOptionKt.rowCount [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtNullableOptionKt#rowLen([[II)I" _root_.spec.KtNullableOptionKt.rowLen _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtNullableOptionKt#rowLen([[II)I" _root_.spec.KtNullableOptionKt.rowLen _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtNullableOptionKt#rowLen([[II)I"
-- tv-kinds: cond.nullcmp,expr.alen,expr.const,expr.load,flag.nullable,op.isnull,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.KtNullableOptionKt.rowLen.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtNullableOptionKt#rowLen([[II)I" _root_.spec.KtNullableOptionKt.rowLen [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtNullableOptionKt#twoNullable([I[I)I" _root_.spec.KtNullableOptionKt.twoNullable _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtNullableOptionKt#twoNullable([I[I)I" _root_.spec.KtNullableOptionKt.twoNullable _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtNullableOptionKt#twoNullable([I[I)I"
-- tv-kinds: cond.nullcmp,expr.alen,expr.binop,expr.const,expr.load,flag.nullable,op.iadd,op.imul,op.notnull,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.KtNullableOptionKt.twoNullable.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtNullableOptionKt#twoNullable([I[I)I" _root_.spec.KtNullableOptionKt.twoNullable [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
