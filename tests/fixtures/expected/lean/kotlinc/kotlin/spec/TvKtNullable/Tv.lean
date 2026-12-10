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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Cell#orZero()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvKtNullableKt#firstOr([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvKtNullableKt#isMissing([I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvKtNullableKt#lenOr([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvKtNullableKt#nullCell(Lspec/Cell;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvKtNullableKt#orEmpty([I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvKtNullableKt#sumOrZero([I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Cell"

achates_tv_class_position _root_.Ir.doc "spec.Cell"

achates_tv_word_vertex _root_.Ir.doc "spec.Cell"

achates_tv_word_class_closed _root_.Ir.doc "spec.Cell"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Cell#orZero()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtNullableKt#firstOr([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtNullableKt#isMissing([I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtNullableKt#lenOr([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtNullableKt#nullCell(Lspec/Cell;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtNullableKt#orEmpty([I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtNullableKt#sumOrZero([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.Cell#orZero()I"

achates_tv_active_leaf "active:spec.Cell#orZero()I:0" ["spec.Cell#orZero()I"]

achates_tv_order_key (achates_tv_active% "active:spec.Cell#orZero()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Cell#orZero()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Cell#orZero()I:0") "spec.Cell#orZero()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Cell#orZero()I") (achates_tv_active% "active:spec.Cell#orZero()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Cell#orZero()I:0") (achates_tv_active% "active:spec.Cell#orZero()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Cell#orZero()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Cell#orZero()I" (achates_tv_active% "active:spec.Cell#orZero()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Cell#orZero()I" (achates_tv_active% "active:spec.Cell#orZero()I:0")

achates_tv_reads _root_.Ir.doc "spec.Cell#orZero()I"

achates_tv_empty_reads _root_.Ir.doc "spec.Cell#orZero()I"

achates_tv_route_record _root_.Ir.doc "spec.Cell#orZero()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Cell#orZero()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Cell#orZero()I:0") "spec.Cell#orZero()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Cell#orZero()I:0") (achates_tv_active% "active:spec.Cell#orZero()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Cell#orZero()I:0") "spec.Cell#orZero()I"

achates_tv_words _root_.Ir.doc "spec.Cell#orZero()I"

achates_tv_activation_root _root_.Ir.doc "spec.TvKtNullableKt#firstOr([II)I"

achates_tv_active_leaf "active:spec.TvKtNullableKt#firstOr([II)I:0" ["spec.TvKtNullableKt#firstOr([II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvKtNullableKt#firstOr([II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvKtNullableKt#firstOr([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtNullableKt#firstOr([II)I:0") "spec.TvKtNullableKt#firstOr([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvKtNullableKt#firstOr([II)I") (achates_tv_active% "active:spec.TvKtNullableKt#firstOr([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtNullableKt#firstOr([II)I:0") (achates_tv_active% "active:spec.TvKtNullableKt#firstOr([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtNullableKt#firstOr([II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvKtNullableKt#firstOr([II)I" (achates_tv_active% "active:spec.TvKtNullableKt#firstOr([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvKtNullableKt#firstOr([II)I" (achates_tv_active% "active:spec.TvKtNullableKt#firstOr([II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvKtNullableKt#firstOr([II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvKtNullableKt#firstOr([II)I"

achates_tv_route_record _root_.Ir.doc "spec.TvKtNullableKt#firstOr([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtNullableKt#firstOr([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtNullableKt#firstOr([II)I:0") "spec.TvKtNullableKt#firstOr([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtNullableKt#firstOr([II)I:0") (achates_tv_active% "active:spec.TvKtNullableKt#firstOr([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtNullableKt#firstOr([II)I:0") "spec.TvKtNullableKt#firstOr([II)I"

achates_tv_words _root_.Ir.doc "spec.TvKtNullableKt#firstOr([II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvKtNullableKt#isMissing([I)Z"

achates_tv_active_leaf "active:spec.TvKtNullableKt#isMissing([I)Z:0" ["spec.TvKtNullableKt#isMissing([I)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.TvKtNullableKt#isMissing([I)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvKtNullableKt#isMissing([I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtNullableKt#isMissing([I)Z:0") "spec.TvKtNullableKt#isMissing([I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvKtNullableKt#isMissing([I)Z") (achates_tv_active% "active:spec.TvKtNullableKt#isMissing([I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtNullableKt#isMissing([I)Z:0") (achates_tv_active% "active:spec.TvKtNullableKt#isMissing([I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtNullableKt#isMissing([I)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvKtNullableKt#isMissing([I)Z" (achates_tv_active% "active:spec.TvKtNullableKt#isMissing([I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvKtNullableKt#isMissing([I)Z" (achates_tv_active% "active:spec.TvKtNullableKt#isMissing([I)Z:0")

achates_tv_reads _root_.Ir.doc "spec.TvKtNullableKt#isMissing([I)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.TvKtNullableKt#isMissing([I)Z"

achates_tv_route_record _root_.Ir.doc "spec.TvKtNullableKt#isMissing([I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtNullableKt#isMissing([I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtNullableKt#isMissing([I)Z:0") "spec.TvKtNullableKt#isMissing([I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtNullableKt#isMissing([I)Z:0") (achates_tv_active% "active:spec.TvKtNullableKt#isMissing([I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtNullableKt#isMissing([I)Z:0") "spec.TvKtNullableKt#isMissing([I)Z"

achates_tv_words _root_.Ir.doc "spec.TvKtNullableKt#isMissing([I)Z"

achates_tv_activation_root _root_.Ir.doc "spec.TvKtNullableKt#lenOr([I)I"

achates_tv_active_leaf "active:spec.TvKtNullableKt#lenOr([I)I:0" ["spec.TvKtNullableKt#lenOr([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvKtNullableKt#lenOr([I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvKtNullableKt#lenOr([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtNullableKt#lenOr([I)I:0") "spec.TvKtNullableKt#lenOr([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvKtNullableKt#lenOr([I)I") (achates_tv_active% "active:spec.TvKtNullableKt#lenOr([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtNullableKt#lenOr([I)I:0") (achates_tv_active% "active:spec.TvKtNullableKt#lenOr([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtNullableKt#lenOr([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvKtNullableKt#lenOr([I)I" (achates_tv_active% "active:spec.TvKtNullableKt#lenOr([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvKtNullableKt#lenOr([I)I" (achates_tv_active% "active:spec.TvKtNullableKt#lenOr([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvKtNullableKt#lenOr([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvKtNullableKt#lenOr([I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvKtNullableKt#lenOr([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtNullableKt#lenOr([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtNullableKt#lenOr([I)I:0") "spec.TvKtNullableKt#lenOr([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtNullableKt#lenOr([I)I:0") (achates_tv_active% "active:spec.TvKtNullableKt#lenOr([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtNullableKt#lenOr([I)I:0") "spec.TvKtNullableKt#lenOr([I)I"

achates_tv_words _root_.Ir.doc "spec.TvKtNullableKt#lenOr([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvKtNullableKt#nullCell(Lspec/Cell;)I"

achates_tv_active_leaf "active:spec.TvKtNullableKt#nullCell(Lspec/Cell;)I:0" ["spec.TvKtNullableKt#nullCell(Lspec/Cell;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvKtNullableKt#nullCell(Lspec/Cell;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvKtNullableKt#nullCell(Lspec/Cell;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtNullableKt#nullCell(Lspec/Cell;)I:0") "spec.TvKtNullableKt#nullCell(Lspec/Cell;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvKtNullableKt#nullCell(Lspec/Cell;)I") (achates_tv_active% "active:spec.TvKtNullableKt#nullCell(Lspec/Cell;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtNullableKt#nullCell(Lspec/Cell;)I:0") (achates_tv_active% "active:spec.TvKtNullableKt#nullCell(Lspec/Cell;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtNullableKt#nullCell(Lspec/Cell;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvKtNullableKt#nullCell(Lspec/Cell;)I" (achates_tv_active% "active:spec.TvKtNullableKt#nullCell(Lspec/Cell;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvKtNullableKt#nullCell(Lspec/Cell;)I" (achates_tv_active% "active:spec.TvKtNullableKt#nullCell(Lspec/Cell;)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvKtNullableKt#nullCell(Lspec/Cell;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvKtNullableKt#nullCell(Lspec/Cell;)I"

achates_tv_route_record _root_.Ir.doc "spec.TvKtNullableKt#nullCell(Lspec/Cell;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtNullableKt#nullCell(Lspec/Cell;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtNullableKt#nullCell(Lspec/Cell;)I:0") "spec.TvKtNullableKt#nullCell(Lspec/Cell;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtNullableKt#nullCell(Lspec/Cell;)I:0") (achates_tv_active% "active:spec.TvKtNullableKt#nullCell(Lspec/Cell;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtNullableKt#nullCell(Lspec/Cell;)I:0") "spec.TvKtNullableKt#nullCell(Lspec/Cell;)I"

achates_tv_words _root_.Ir.doc "spec.TvKtNullableKt#nullCell(Lspec/Cell;)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvKtNullableKt#orEmpty([I)[I"

achates_tv_active_leaf "active:spec.TvKtNullableKt#orEmpty([I)[I:0" ["spec.TvKtNullableKt#orEmpty([I)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvKtNullableKt#orEmpty([I)[I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvKtNullableKt#orEmpty([I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtNullableKt#orEmpty([I)[I:0") "spec.TvKtNullableKt#orEmpty([I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvKtNullableKt#orEmpty([I)[I") (achates_tv_active% "active:spec.TvKtNullableKt#orEmpty([I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtNullableKt#orEmpty([I)[I:0") (achates_tv_active% "active:spec.TvKtNullableKt#orEmpty([I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtNullableKt#orEmpty([I)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvKtNullableKt#orEmpty([I)[I" (achates_tv_active% "active:spec.TvKtNullableKt#orEmpty([I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvKtNullableKt#orEmpty([I)[I" (achates_tv_active% "active:spec.TvKtNullableKt#orEmpty([I)[I:0")

achates_tv_reads _root_.Ir.doc "spec.TvKtNullableKt#orEmpty([I)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvKtNullableKt#orEmpty([I)[I"

achates_tv_route_record _root_.Ir.doc "spec.TvKtNullableKt#orEmpty([I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtNullableKt#orEmpty([I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtNullableKt#orEmpty([I)[I:0") "spec.TvKtNullableKt#orEmpty([I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtNullableKt#orEmpty([I)[I:0") (achates_tv_active% "active:spec.TvKtNullableKt#orEmpty([I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtNullableKt#orEmpty([I)[I:0") "spec.TvKtNullableKt#orEmpty([I)[I"

achates_tv_words _root_.Ir.doc "spec.TvKtNullableKt#orEmpty([I)[I"

achates_tv_activation_root _root_.Ir.doc "spec.TvKtNullableKt#sumOrZero([I)I"

achates_tv_active_leaf "active:spec.TvKtNullableKt#sumOrZero([I)I:0" ["spec.TvKtNullableKt#sumOrZero([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvKtNullableKt#sumOrZero([I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvKtNullableKt#sumOrZero([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvKtNullableKt#sumOrZero([I)I:0") "spec.TvKtNullableKt#sumOrZero([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvKtNullableKt#sumOrZero([I)I") (achates_tv_active% "active:spec.TvKtNullableKt#sumOrZero([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtNullableKt#sumOrZero([I)I:0") (achates_tv_active% "active:spec.TvKtNullableKt#sumOrZero([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtNullableKt#sumOrZero([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvKtNullableKt#sumOrZero([I)I" (achates_tv_active% "active:spec.TvKtNullableKt#sumOrZero([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvKtNullableKt#sumOrZero([I)I" (achates_tv_active% "active:spec.TvKtNullableKt#sumOrZero([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvKtNullableKt#sumOrZero([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvKtNullableKt#sumOrZero([I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvKtNullableKt#sumOrZero([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtNullableKt#sumOrZero([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtNullableKt#sumOrZero([I)I:0") "spec.TvKtNullableKt#sumOrZero([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtNullableKt#sumOrZero([I)I:0") (achates_tv_active% "active:spec.TvKtNullableKt#sumOrZero([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvKtNullableKt#sumOrZero([I)I:0") "spec.TvKtNullableKt#sumOrZero([I)I"

achates_tv_words _root_.Ir.doc "spec.TvKtNullableKt#sumOrZero([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "spec.Cell"

achates_tv_subclass_index _root_.Ir.doc "spec.Cell"

achates_tv_class_node_index _root_.Ir.doc "spec.Cell"

achates_tv_class_last _root_.Ir.doc "spec.Cell"

achates_tv_tree_root _root_.Ir.doc "spec.Cell"

achates_tv_class_fields _root_.Ir.doc "spec.Cell"

achates_tv_class_names _root_.Ir.doc "spec.Cell"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Cell"

achates_tv_variant_selected _root_.Ir.doc "spec.Cell"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Cell"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Cell"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "spec.Cell"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Cell"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvKtNullableKt.orEmpty.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvKtNullableKt.orEmpty.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvKtNullableKt.orEmpty.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvKtNullableKt.sumOrZero.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.TvKtNullableKt.sumOrZero.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvKtNullableKt.sumOrZero.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.Cell#orZero()I" _root_.spec.Cell.orZero

achates_tv_scalar_entry _root_.Ir.doc "spec.TvKtNullableKt#firstOr([II)I" _root_.spec.TvKtNullableKt.firstOr

achates_tv_scalar_entry _root_.Ir.doc "spec.TvKtNullableKt#isMissing([I)Z" _root_.spec.TvKtNullableKt.isMissing

achates_tv_scalar_entry _root_.Ir.doc "spec.TvKtNullableKt#lenOr([I)I" _root_.spec.TvKtNullableKt.lenOr

achates_tv_scalar_entry _root_.Ir.doc "spec.TvKtNullableKt#nullCell(Lspec/Cell;)I" _root_.spec.TvKtNullableKt.nullCell

achates_tv_scalar_entry _root_.Ir.doc "spec.TvKtNullableKt#orEmpty([I)[I" _root_.spec.TvKtNullableKt.orEmpty

achates_tv_scalar_entry _root_.Ir.doc "spec.TvKtNullableKt#sumOrZero([I)I" _root_.spec.TvKtNullableKt.sumOrZero

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Cell#orZero()I" _root_.spec.Cell.orZero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Cell#orZero()I" _root_.spec.Cell.orZero _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Cell#orZero()I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpge,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.Cell.orZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.Cell#orZero()I" _root_.spec.Cell.orZero [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtNullableKt#firstOr([II)I" _root_.spec.TvKtNullableKt.firstOr _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtNullableKt#firstOr([II)I" _root_.spec.TvKtNullableKt.firstOr _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvKtNullableKt#firstOr([II)I"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.alen,expr.const,expr.load,flag.nullable,op.icmpgt,op.notnull,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.TvKtNullableKt.firstOr.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvKtNullableKt#firstOr([II)I" _root_.spec.TvKtNullableKt.firstOr [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtNullableKt#isMissing([I)Z" _root_.spec.TvKtNullableKt.isMissing _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtNullableKt#isMissing([I)Z" _root_.spec.TvKtNullableKt.isMissing _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvKtNullableKt#isMissing([I)Z"
-- tv-kinds: cond.nullcmp,expr.const,expr.conv,expr.load,flag.nullable,op.notnull,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem spec.TvKtNullableKt.isMissing.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvKtNullableKt#isMissing([I)Z" _root_.spec.TvKtNullableKt.isMissing [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtNullableKt#lenOr([I)I" _root_.spec.TvKtNullableKt.lenOr _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtNullableKt#lenOr([I)I" _root_.spec.TvKtNullableKt.lenOr _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvKtNullableKt#lenOr([I)I"
-- tv-kinds: cond.nullcmp,expr.alen,expr.const,expr.load,flag.nullable,op.notnull,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.TvKtNullableKt.lenOr.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvKtNullableKt#lenOr([I)I" _root_.spec.TvKtNullableKt.lenOr [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtNullableKt#nullCell(Lspec/Cell;)I" _root_.spec.TvKtNullableKt.nullCell _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtNullableKt#nullCell(Lspec/Cell;)I" _root_.spec.TvKtNullableKt.nullCell _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvKtNullableKt#nullCell(Lspec/Cell;)I"
-- tv-kinds: cond.nullcmp,expr.const,expr.load,flag.nullable,op.notnull,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.TvKtNullableKt.nullCell.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvKtNullableKt#nullCell(Lspec/Cell;)I" _root_.spec.TvKtNullableKt.nullCell [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtNullableKt#orEmpty([I)[I" _root_.spec.TvKtNullableKt.orEmpty _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtNullableKt#orEmpty([I)[I" _root_.spec.TvKtNullableKt.orEmpty _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvKtNullableKt#orEmpty([I)[I"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.alen,expr.binop,expr.const,expr.load,expr.newarray,flag.nullable,op.iadd,op.icmpge,op.notnull,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.TvKtNullableKt.orEmpty.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvKtNullableKt#orEmpty([I)[I" _root_.spec.TvKtNullableKt.orEmpty [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtNullableKt#sumOrZero([I)I" _root_.spec.TvKtNullableKt.sumOrZero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvKtNullableKt#sumOrZero([I)I" _root_.spec.TvKtNullableKt.sumOrZero _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvKtNullableKt#sumOrZero([I)I"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.alen,expr.binop,expr.const,expr.load,flag.nullable,op.iadd,op.icmpge,op.isnull,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.TvKtNullableKt.sumOrZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvKtNullableKt#sumOrZero([I)I" _root_.spec.TvKtNullableKt.sumOrZero [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
