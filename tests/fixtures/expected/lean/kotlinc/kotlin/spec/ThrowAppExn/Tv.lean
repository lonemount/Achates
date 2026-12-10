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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 1

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 2

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 3

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowAppExnKt#base(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowAppExnKt#chain(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowAppExnKt#conditional(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowAppExnKt#one(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowAppExnKt#plain(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowAppExnKt#viaHelper(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowAppExnKt#withMessage(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.AppExn"

achates_tv_class_position _root_.Ir.doc "spec.AppExn"

achates_tv_word_vertex _root_.Ir.doc "spec.AppExn"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Base"

achates_tv_class_position _root_.Ir.doc "spec.Base"

achates_tv_word_vertex _root_.Ir.doc "spec.Base"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Leaf"

achates_tv_class_position _root_.Ir.doc "spec.Leaf"

achates_tv_word_vertex _root_.Ir.doc "spec.Leaf"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Plain"

achates_tv_class_position _root_.Ir.doc "spec.Plain"

achates_tv_word_vertex _root_.Ir.doc "spec.Plain"

achates_tv_word_class_closed _root_.Ir.doc "spec.AppExn"

achates_tv_word_class_closed _root_.Ir.doc "spec.Base"

achates_tv_word_class_closed _root_.Ir.doc "spec.Leaf"

achates_tv_word_class_closed _root_.Ir.doc "spec.Plain"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowAppExnKt#base(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowAppExnKt#chain(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowAppExnKt#conditional(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowAppExnKt#one(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowAppExnKt#plain(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowAppExnKt#viaHelper(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowAppExnKt#withMessage(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowAppExnKt#base(I)I"

achates_tv_active_leaf "active:spec.ThrowAppExnKt#base(I)I:0" ["spec.ThrowAppExnKt#base(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowAppExnKt#base(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowAppExnKt#base(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowAppExnKt#base(I)I:0") "spec.ThrowAppExnKt#base(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowAppExnKt#base(I)I") (achates_tv_active% "active:spec.ThrowAppExnKt#base(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#base(I)I:0") (achates_tv_active% "active:spec.ThrowAppExnKt#base(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#base(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowAppExnKt#base(I)I" (achates_tv_active% "active:spec.ThrowAppExnKt#base(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowAppExnKt#base(I)I" (achates_tv_active% "active:spec.ThrowAppExnKt#base(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowAppExnKt#base(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowAppExnKt#base(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowAppExnKt#base(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#base(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#base(I)I:0") "spec.ThrowAppExnKt#base(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#base(I)I:0") (achates_tv_active% "active:spec.ThrowAppExnKt#base(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#base(I)I:0") "spec.ThrowAppExnKt#base(I)I"

achates_tv_words _root_.Ir.doc "spec.ThrowAppExnKt#base(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowAppExnKt#chain(I)I"

achates_tv_active_leaf "active:spec.ThrowAppExnKt#chain(I)I:0" ["spec.ThrowAppExnKt#chain(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowAppExnKt#chain(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowAppExnKt#chain(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowAppExnKt#chain(I)I:0") "spec.ThrowAppExnKt#chain(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowAppExnKt#chain(I)I") (achates_tv_active% "active:spec.ThrowAppExnKt#chain(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#chain(I)I:0") (achates_tv_active% "active:spec.ThrowAppExnKt#chain(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#chain(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowAppExnKt#chain(I)I" (achates_tv_active% "active:spec.ThrowAppExnKt#chain(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowAppExnKt#chain(I)I" (achates_tv_active% "active:spec.ThrowAppExnKt#chain(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowAppExnKt#chain(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowAppExnKt#chain(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowAppExnKt#chain(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#chain(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#chain(I)I:0") "spec.ThrowAppExnKt#chain(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#chain(I)I:0") (achates_tv_active% "active:spec.ThrowAppExnKt#chain(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#chain(I)I:0") "spec.ThrowAppExnKt#chain(I)I"

achates_tv_words _root_.Ir.doc "spec.ThrowAppExnKt#chain(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowAppExnKt#conditional(I)I"

achates_tv_active_leaf "active:spec.ThrowAppExnKt#conditional(I)I:0" ["spec.ThrowAppExnKt#conditional(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowAppExnKt#conditional(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowAppExnKt#conditional(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowAppExnKt#conditional(I)I:0") "spec.ThrowAppExnKt#conditional(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowAppExnKt#conditional(I)I") (achates_tv_active% "active:spec.ThrowAppExnKt#conditional(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#conditional(I)I:0") (achates_tv_active% "active:spec.ThrowAppExnKt#conditional(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#conditional(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowAppExnKt#conditional(I)I" (achates_tv_active% "active:spec.ThrowAppExnKt#conditional(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowAppExnKt#conditional(I)I" (achates_tv_active% "active:spec.ThrowAppExnKt#conditional(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowAppExnKt#conditional(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowAppExnKt#conditional(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowAppExnKt#conditional(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#conditional(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#conditional(I)I:0") "spec.ThrowAppExnKt#conditional(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#conditional(I)I:0") (achates_tv_active% "active:spec.ThrowAppExnKt#conditional(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#conditional(I)I:0") "spec.ThrowAppExnKt#conditional(I)I"

achates_tv_words _root_.Ir.doc "spec.ThrowAppExnKt#conditional(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowAppExnKt#one(I)I"

achates_tv_active_leaf "active:spec.ThrowAppExnKt#one(I)I:0" ["spec.ThrowAppExnKt#one(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowAppExnKt#one(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowAppExnKt#one(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowAppExnKt#one(I)I:0") "spec.ThrowAppExnKt#one(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowAppExnKt#one(I)I") (achates_tv_active% "active:spec.ThrowAppExnKt#one(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#one(I)I:0") (achates_tv_active% "active:spec.ThrowAppExnKt#one(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#one(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowAppExnKt#one(I)I" (achates_tv_active% "active:spec.ThrowAppExnKt#one(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowAppExnKt#one(I)I" (achates_tv_active% "active:spec.ThrowAppExnKt#one(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowAppExnKt#one(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowAppExnKt#one(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowAppExnKt#one(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#one(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#one(I)I:0") "spec.ThrowAppExnKt#one(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#one(I)I:0") (achates_tv_active% "active:spec.ThrowAppExnKt#one(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#one(I)I:0") "spec.ThrowAppExnKt#one(I)I"

achates_tv_words _root_.Ir.doc "spec.ThrowAppExnKt#one(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowAppExnKt#plain(I)I"

achates_tv_active_leaf "active:spec.ThrowAppExnKt#plain(I)I:0" ["spec.ThrowAppExnKt#plain(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowAppExnKt#plain(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowAppExnKt#plain(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowAppExnKt#plain(I)I:0") "spec.ThrowAppExnKt#plain(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowAppExnKt#plain(I)I") (achates_tv_active% "active:spec.ThrowAppExnKt#plain(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#plain(I)I:0") (achates_tv_active% "active:spec.ThrowAppExnKt#plain(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#plain(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowAppExnKt#plain(I)I" (achates_tv_active% "active:spec.ThrowAppExnKt#plain(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowAppExnKt#plain(I)I" (achates_tv_active% "active:spec.ThrowAppExnKt#plain(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowAppExnKt#plain(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowAppExnKt#plain(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowAppExnKt#plain(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#plain(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#plain(I)I:0") "spec.ThrowAppExnKt#plain(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#plain(I)I:0") (achates_tv_active% "active:spec.ThrowAppExnKt#plain(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#plain(I)I:0") "spec.ThrowAppExnKt#plain(I)I"

achates_tv_words _root_.Ir.doc "spec.ThrowAppExnKt#plain(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowAppExnKt#viaHelper(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.ThrowAppExnKt#viaHelper(I)I" "spec.ThrowAppExnKt#one(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.ThrowAppExnKt#viaHelper(I)I" "spec.ThrowAppExnKt#viaHelper(I)I" "spec.ThrowAppExnKt#one(I)I"

achates_tv_active_leaf "active:spec.ThrowAppExnKt#viaHelper(I)I:0" ["spec.ThrowAppExnKt#one(I)I", "spec.ThrowAppExnKt#viaHelper(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowAppExnKt#viaHelper(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.ThrowAppExnKt#viaHelper(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.ThrowAppExnKt#viaHelper(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.ThrowAppExnKt#viaHelper(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowAppExnKt#viaHelper(I)I:0") "spec.ThrowAppExnKt#one(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowAppExnKt#viaHelper(I)I:0") "spec.ThrowAppExnKt#viaHelper(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowAppExnKt#one(I)I") (achates_tv_active% "active:spec.ThrowAppExnKt#viaHelper(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowAppExnKt#viaHelper(I)I") (achates_tv_active% "active:spec.ThrowAppExnKt#viaHelper(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#viaHelper(I)I:0") (achates_tv_active% "active:spec.ThrowAppExnKt#viaHelper(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#viaHelper(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowAppExnKt#viaHelper(I)I" (achates_tv_active% "active:spec.ThrowAppExnKt#viaHelper(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowAppExnKt#viaHelper(I)I" (achates_tv_active% "active:spec.ThrowAppExnKt#viaHelper(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowAppExnKt#viaHelper(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowAppExnKt#viaHelper(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowAppExnKt#viaHelper(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#viaHelper(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#viaHelper(I)I:0") "spec.ThrowAppExnKt#one(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#viaHelper(I)I:0") "spec.ThrowAppExnKt#viaHelper(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#viaHelper(I)I:0") (achates_tv_active% "active:spec.ThrowAppExnKt#viaHelper(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#viaHelper(I)I:0") "spec.ThrowAppExnKt#viaHelper(I)I"

achates_tv_words _root_.Ir.doc "spec.ThrowAppExnKt#viaHelper(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowAppExnKt#withMessage(I)I"

achates_tv_active_leaf "active:spec.ThrowAppExnKt#withMessage(I)I:0" ["spec.ThrowAppExnKt#withMessage(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowAppExnKt#withMessage(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowAppExnKt#withMessage(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowAppExnKt#withMessage(I)I:0") "spec.ThrowAppExnKt#withMessage(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowAppExnKt#withMessage(I)I") (achates_tv_active% "active:spec.ThrowAppExnKt#withMessage(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#withMessage(I)I:0") (achates_tv_active% "active:spec.ThrowAppExnKt#withMessage(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#withMessage(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowAppExnKt#withMessage(I)I" (achates_tv_active% "active:spec.ThrowAppExnKt#withMessage(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowAppExnKt#withMessage(I)I" (achates_tv_active% "active:spec.ThrowAppExnKt#withMessage(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowAppExnKt#withMessage(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowAppExnKt#withMessage(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowAppExnKt#withMessage(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#withMessage(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#withMessage(I)I:0") "spec.ThrowAppExnKt#withMessage(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#withMessage(I)I:0") (achates_tv_active% "active:spec.ThrowAppExnKt#withMessage(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowAppExnKt#withMessage(I)I:0") "spec.ThrowAppExnKt#withMessage(I)I"

achates_tv_words _root_.Ir.doc "spec.ThrowAppExnKt#withMessage(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.RuntimeException"

achates_tv_class_position _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_class_chain _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_class_last _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_tree_root _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_class_fields _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_class_chain _root_.Ir.doc "spec.AppExn"

achates_tv_subclass_index _root_.Ir.doc "spec.AppExn"

achates_tv_class_node_index _root_.Ir.doc "spec.AppExn"

achates_tv_class_last _root_.Ir.doc "spec.AppExn"

achates_tv_tree_root _root_.Ir.doc "spec.AppExn"

achates_tv_class_fields _root_.Ir.doc "spec.AppExn"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.IllegalStateException"

achates_tv_class_position _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_class_chain _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_class_last _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_tree_root _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_class_fields _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_class_chain _root_.Ir.doc "spec.Base"

achates_tv_subclass_index _root_.Ir.doc "spec.Base"

achates_tv_class_node_index _root_.Ir.doc "spec.Base"

achates_tv_class_last _root_.Ir.doc "spec.Base"

achates_tv_tree_root _root_.Ir.doc "spec.Base"

achates_tv_class_fields _root_.Ir.doc "spec.Base"

achates_tv_class_chain _root_.Ir.doc "spec.Leaf"

achates_tv_subclass_index _root_.Ir.doc "spec.Leaf"

achates_tv_class_node_index _root_.Ir.doc "spec.Leaf"

achates_tv_class_last _root_.Ir.doc "spec.Leaf"

achates_tv_tree_root _root_.Ir.doc "spec.Leaf"

achates_tv_class_fields _root_.Ir.doc "spec.Leaf"

achates_tv_class_chain _root_.Ir.doc "spec.Plain"

achates_tv_subclass_index _root_.Ir.doc "spec.Plain"

achates_tv_class_node_index _root_.Ir.doc "spec.Plain"

achates_tv_class_last _root_.Ir.doc "spec.Plain"

achates_tv_tree_root _root_.Ir.doc "spec.Plain"

achates_tv_class_fields _root_.Ir.doc "spec.Plain"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_variant_parent_index _root_.Ir.doc "spec.AppExn"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Base"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Leaf"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Plain"

achates_tv_variant_selected _root_.Ir.doc "spec.AppExn"

achates_tv_variant_selected _root_.Ir.doc "spec.Base"

achates_tv_variant_selected _root_.Ir.doc "spec.Leaf"

achates_tv_variant_selected _root_.Ir.doc "spec.Plain"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.AppExn"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.AppExn"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Base"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Base"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Leaf"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Leaf"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Plain"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Plain"

achates_tv_exception _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_exception _root_.Ir.doc "spec.AppExn"

achates_tv_exception _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_exception _root_.Ir.doc "spec.Base"

achates_tv_exception _root_.Ir.doc "spec.Leaf"

achates_tv_exception _root_.Ir.doc "spec.Plain"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowAppExnKt#base(I)I" _root_.spec.ThrowAppExnKt.base

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowAppExnKt#chain(I)I" _root_.spec.ThrowAppExnKt.chain

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowAppExnKt#conditional(I)I" _root_.spec.ThrowAppExnKt.conditional

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowAppExnKt#one(I)I" _root_.spec.ThrowAppExnKt.one

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowAppExnKt#plain(I)I" _root_.spec.ThrowAppExnKt.plain

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowAppExnKt#viaHelper(I)I" _root_.spec.ThrowAppExnKt.viaHelper

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowAppExnKt#withMessage(I)I" _root_.spec.ThrowAppExnKt.withMessage

-- tv-method: "spec.ThrowAppExnKt#base(I)I"
-- tv-kinds: stmt.throw,type.I
-- tv-covered: yes
theorem spec.ThrowAppExnKt.base.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowAppExnKt#base(I)I" _root_.spec.ThrowAppExnKt.base [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ThrowAppExnKt#chain(I)I"
-- tv-kinds: stmt.throw,type.I
-- tv-covered: yes
theorem spec.ThrowAppExnKt.chain.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowAppExnKt#chain(I)I" _root_.spec.ThrowAppExnKt.chain [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ThrowAppExnKt#conditional(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmplt,op.icmpne,place.local,stmt.if,stmt.return,stmt.throw,type.I
-- tv-covered: yes
theorem spec.ThrowAppExnKt.conditional.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowAppExnKt#conditional(I)I" _root_.spec.ThrowAppExnKt.conditional [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ThrowAppExnKt#one(I)I"
-- tv-kinds: stmt.throw,type.I
-- tv-covered: yes
theorem spec.ThrowAppExnKt.one.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowAppExnKt#one(I)I" _root_.spec.ThrowAppExnKt.one [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ThrowAppExnKt#plain(I)I"
-- tv-kinds: stmt.throw,type.I
-- tv-covered: yes
theorem spec.ThrowAppExnKt.plain.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowAppExnKt#plain(I)I" _root_.spec.ThrowAppExnKt.plain [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ThrowAppExnKt#viaHelper(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.ThrowAppExnKt.viaHelper.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowAppExnKt#viaHelper(I)I" _root_.spec.ThrowAppExnKt.viaHelper [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ThrowAppExnKt#withMessage(I)I"
-- tv-kinds: stmt.throw,type.I
-- tv-covered: yes
theorem spec.ThrowAppExnKt.withMessage.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowAppExnKt#withMessage(I)I" _root_.spec.ThrowAppExnKt.withMessage [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
