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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Base#base(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Nestmate#ownPrivate(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Nestmate#secret(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Nestmate#viaBase(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Nestmate#viaInnerOpen(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Nestmate$Inner#hidden(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Nestmate$Inner#open(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Base#base(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Nestmate#ownPrivate(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Nestmate#secret(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Nestmate#viaBase(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Nestmate#viaInnerOpen(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Nestmate$Inner#hidden(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Nestmate$Inner#open(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Base#base(I)I"

achates_tv_active_leaf "active:review.Base#base(I)I:0" ["review.Base#base(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Base#base(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Base#base(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Base#base(I)I:0") "review.Base#base(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Base#base(I)I") (achates_tv_active% "active:review.Base#base(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Base#base(I)I:0") (achates_tv_active% "active:review.Base#base(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Base#base(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Base#base(I)I" (achates_tv_active% "active:review.Base#base(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Base#base(I)I" (achates_tv_active% "active:review.Base#base(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Base#base(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Base#base(I)I"

achates_tv_route_record _root_.Ir.doc "review.Base#base(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Base#base(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Base#base(I)I:0") "review.Base#base(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Base#base(I)I:0") (achates_tv_active% "active:review.Base#base(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Base#base(I)I:0") "review.Base#base(I)I"

achates_tv_words _root_.Ir.doc "review.Base#base(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Nestmate#ownPrivate(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Nestmate#ownPrivate(I)I" "review.Nestmate#secret(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Nestmate#ownPrivate(I)I" "review.Nestmate#ownPrivate(I)I" "review.Nestmate#secret(I)I"

achates_tv_active_leaf "active:review.Nestmate#ownPrivate(I)I:0" ["review.Nestmate#ownPrivate(I)I", "review.Nestmate#secret(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Nestmate#ownPrivate(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Nestmate#ownPrivate(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Nestmate#ownPrivate(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Nestmate#ownPrivate(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Nestmate#ownPrivate(I)I:0") "review.Nestmate#ownPrivate(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Nestmate#ownPrivate(I)I:0") "review.Nestmate#secret(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Nestmate#ownPrivate(I)I") (achates_tv_active% "active:review.Nestmate#ownPrivate(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Nestmate#secret(I)I") (achates_tv_active% "active:review.Nestmate#ownPrivate(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate#ownPrivate(I)I:0") (achates_tv_active% "active:review.Nestmate#ownPrivate(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate#ownPrivate(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Nestmate#ownPrivate(I)I" (achates_tv_active% "active:review.Nestmate#ownPrivate(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Nestmate#ownPrivate(I)I" (achates_tv_active% "active:review.Nestmate#ownPrivate(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Nestmate#ownPrivate(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Nestmate#ownPrivate(I)I"

achates_tv_route_record _root_.Ir.doc "review.Nestmate#ownPrivate(I)I"

achates_tv_route_record _root_.Ir.doc "review.Nestmate#secret(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate#ownPrivate(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate#ownPrivate(I)I:0") "review.Nestmate#ownPrivate(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate#ownPrivate(I)I:0") "review.Nestmate#secret(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate#ownPrivate(I)I:0") (achates_tv_active% "active:review.Nestmate#ownPrivate(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate#ownPrivate(I)I:0") "review.Nestmate#ownPrivate(I)I"

achates_tv_words _root_.Ir.doc "review.Nestmate#ownPrivate(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Nestmate#secret(I)I"

achates_tv_active_leaf "active:review.Nestmate#secret(I)I:0" ["review.Nestmate#secret(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Nestmate#secret(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Nestmate#secret(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Nestmate#secret(I)I:0") "review.Nestmate#secret(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Nestmate#secret(I)I") (achates_tv_active% "active:review.Nestmate#secret(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate#secret(I)I:0") (achates_tv_active% "active:review.Nestmate#secret(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate#secret(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Nestmate#secret(I)I" (achates_tv_active% "active:review.Nestmate#secret(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Nestmate#secret(I)I" (achates_tv_active% "active:review.Nestmate#secret(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Nestmate#secret(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Nestmate#secret(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate#secret(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate#secret(I)I:0") "review.Nestmate#secret(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate#secret(I)I:0") (achates_tv_active% "active:review.Nestmate#secret(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate#secret(I)I:0") "review.Nestmate#secret(I)I"

achates_tv_words _root_.Ir.doc "review.Nestmate#secret(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Nestmate#viaBase(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Nestmate#viaBase(I)I" "review.Base#base(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Nestmate#viaBase(I)I" "review.Nestmate#viaBase(I)I" "review.Base#base(I)I"

achates_tv_active_leaf "active:review.Nestmate#viaBase(I)I:0" ["review.Base#base(I)I", "review.Nestmate#viaBase(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Nestmate#viaBase(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Nestmate#viaBase(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Nestmate#viaBase(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Nestmate#viaBase(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Nestmate#viaBase(I)I:0") "review.Base#base(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Nestmate#viaBase(I)I:0") "review.Nestmate#viaBase(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Base#base(I)I") (achates_tv_active% "active:review.Nestmate#viaBase(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Nestmate#viaBase(I)I") (achates_tv_active% "active:review.Nestmate#viaBase(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate#viaBase(I)I:0") (achates_tv_active% "active:review.Nestmate#viaBase(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate#viaBase(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Nestmate#viaBase(I)I" (achates_tv_active% "active:review.Nestmate#viaBase(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Nestmate#viaBase(I)I" (achates_tv_active% "active:review.Nestmate#viaBase(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Nestmate#viaBase(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Nestmate#viaBase(I)I"

achates_tv_route_record _root_.Ir.doc "review.Nestmate#viaBase(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate#viaBase(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate#viaBase(I)I:0") "review.Base#base(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate#viaBase(I)I:0") "review.Nestmate#viaBase(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate#viaBase(I)I:0") (achates_tv_active% "active:review.Nestmate#viaBase(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate#viaBase(I)I:0") "review.Nestmate#viaBase(I)I"

achates_tv_words _root_.Ir.doc "review.Nestmate#viaBase(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Nestmate#viaInnerOpen(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Nestmate#viaInnerOpen(I)I" "review.Nestmate$Inner#open(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Nestmate#viaInnerOpen(I)I" "review.Nestmate#viaInnerOpen(I)I" "review.Nestmate$Inner#open(I)I"

achates_tv_active_leaf "active:review.Nestmate#viaInnerOpen(I)I:0" ["review.Nestmate#viaInnerOpen(I)I", "review.Nestmate$Inner#open(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Nestmate#viaInnerOpen(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Nestmate#viaInnerOpen(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Nestmate#viaInnerOpen(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Nestmate#viaInnerOpen(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Nestmate#viaInnerOpen(I)I:0") "review.Nestmate#viaInnerOpen(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Nestmate#viaInnerOpen(I)I:0") "review.Nestmate$Inner#open(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Nestmate#viaInnerOpen(I)I") (achates_tv_active% "active:review.Nestmate#viaInnerOpen(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Nestmate$Inner#open(I)I") (achates_tv_active% "active:review.Nestmate#viaInnerOpen(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate#viaInnerOpen(I)I:0") (achates_tv_active% "active:review.Nestmate#viaInnerOpen(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate#viaInnerOpen(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Nestmate#viaInnerOpen(I)I" (achates_tv_active% "active:review.Nestmate#viaInnerOpen(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Nestmate#viaInnerOpen(I)I" (achates_tv_active% "active:review.Nestmate#viaInnerOpen(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Nestmate#viaInnerOpen(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Nestmate#viaInnerOpen(I)I"

achates_tv_route_record _root_.Ir.doc "review.Nestmate#viaInnerOpen(I)I"

achates_tv_route_record _root_.Ir.doc "review.Nestmate$Inner#open(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate#viaInnerOpen(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate#viaInnerOpen(I)I:0") "review.Nestmate#viaInnerOpen(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate#viaInnerOpen(I)I:0") "review.Nestmate$Inner#open(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate#viaInnerOpen(I)I:0") (achates_tv_active% "active:review.Nestmate#viaInnerOpen(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate#viaInnerOpen(I)I:0") "review.Nestmate#viaInnerOpen(I)I"

achates_tv_words _root_.Ir.doc "review.Nestmate#viaInnerOpen(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Nestmate$Inner#hidden(I)I"

achates_tv_active_leaf "active:review.Nestmate$Inner#hidden(I)I:0" ["review.Nestmate$Inner#hidden(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Nestmate$Inner#hidden(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Nestmate$Inner#hidden(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Nestmate$Inner#hidden(I)I:0") "review.Nestmate$Inner#hidden(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Nestmate$Inner#hidden(I)I") (achates_tv_active% "active:review.Nestmate$Inner#hidden(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate$Inner#hidden(I)I:0") (achates_tv_active% "active:review.Nestmate$Inner#hidden(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate$Inner#hidden(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Nestmate$Inner#hidden(I)I" (achates_tv_active% "active:review.Nestmate$Inner#hidden(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Nestmate$Inner#hidden(I)I" (achates_tv_active% "active:review.Nestmate$Inner#hidden(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Nestmate$Inner#hidden(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Nestmate$Inner#hidden(I)I"

achates_tv_route_record _root_.Ir.doc "review.Nestmate$Inner#hidden(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate$Inner#hidden(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate$Inner#hidden(I)I:0") "review.Nestmate$Inner#hidden(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate$Inner#hidden(I)I:0") (achates_tv_active% "active:review.Nestmate$Inner#hidden(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate$Inner#hidden(I)I:0") "review.Nestmate$Inner#hidden(I)I"

achates_tv_words _root_.Ir.doc "review.Nestmate$Inner#hidden(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Nestmate$Inner#open(I)I"

achates_tv_active_leaf "active:review.Nestmate$Inner#open(I)I:0" ["review.Nestmate$Inner#open(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Nestmate$Inner#open(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Nestmate$Inner#open(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Nestmate$Inner#open(I)I:0") "review.Nestmate$Inner#open(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Nestmate$Inner#open(I)I") (achates_tv_active% "active:review.Nestmate$Inner#open(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate$Inner#open(I)I:0") (achates_tv_active% "active:review.Nestmate$Inner#open(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate$Inner#open(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Nestmate$Inner#open(I)I" (achates_tv_active% "active:review.Nestmate$Inner#open(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Nestmate$Inner#open(I)I" (achates_tv_active% "active:review.Nestmate$Inner#open(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Nestmate$Inner#open(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Nestmate$Inner#open(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate$Inner#open(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate$Inner#open(I)I:0") "review.Nestmate$Inner#open(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate$Inner#open(I)I:0") (achates_tv_active% "active:review.Nestmate$Inner#open(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nestmate$Inner#open(I)I:0") "review.Nestmate$Inner#open(I)I"

achates_tv_words _root_.Ir.doc "review.Nestmate$Inner#open(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Base#base(I)I" _root_.review.Base.base

achates_tv_scalar_entry _root_.Ir.doc "review.Nestmate#ownPrivate(I)I" _root_.review.Nestmate.ownPrivate

achates_tv_scalar_entry _root_.Ir.doc "review.Nestmate#secret(I)I" _root_.review.Nestmate.secret

achates_tv_scalar_entry _root_.Ir.doc "review.Nestmate#viaBase(I)I" _root_.review.Nestmate.viaBase

achates_tv_scalar_entry _root_.Ir.doc "review.Nestmate#viaInnerOpen(I)I" _root_.review.Nestmate.viaInnerOpen

achates_tv_scalar_entry _root_.Ir.doc "review.Nestmate$Inner#hidden(I)I" _root_.review.«Nestmate$Inner».hidden

achates_tv_scalar_entry _root_.Ir.doc "review.Nestmate$Inner#open(I)I" _root_.review.«Nestmate$Inner».«open»

-- tv-method: "review.Base#base(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem review.Base.base.tv : _root_.Sem.tv _root_.Ir.doc "review.Base#base(I)I" _root_.review.Base.base [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Nestmate#secret(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem review.Nestmate.secret.tv : _root_.Sem.tv _root_.Ir.doc "review.Nestmate#secret(I)I" _root_.review.Nestmate.secret [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Nestmate#ownPrivate(I)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.Nestmate.ownPrivate.tv : _root_.Sem.tv _root_.Ir.doc "review.Nestmate#ownPrivate(I)I" _root_.review.Nestmate.ownPrivate [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Nestmate#viaBase(I)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.Nestmate.viaBase.tv : _root_.Sem.tv _root_.Ir.doc "review.Nestmate#viaBase(I)I" _root_.review.Nestmate.viaBase [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Nestmate$Inner#open(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem review.«Nestmate$Inner».«open».tv : _root_.Sem.tv _root_.Ir.doc "review.Nestmate$Inner#open(I)I" _root_.review.«Nestmate$Inner».«open» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Nestmate#viaInnerOpen(I)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.Nestmate.viaInnerOpen.tv : _root_.Sem.tv _root_.Ir.doc "review.Nestmate#viaInnerOpen(I)I" _root_.review.Nestmate.viaInnerOpen [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Nestmate$Inner#hidden(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem review.«Nestmate$Inner».hidden.tv : _root_.Sem.tv _root_.Ir.doc "review.Nestmate$Inner#hidden(I)I" _root_.review.«Nestmate$Inner».hidden [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
