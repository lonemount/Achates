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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnRefKt#bytesOf(I)[B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnRefKt#copy([I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnRefKt#earlyFresh(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnRefKt#fresh(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnRefKt#reverseCopy([I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnRefKt#single(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnRefKt#zeros()[I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRefKt#bytesOf(I)[B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRefKt#copy([I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRefKt#earlyFresh(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRefKt#fresh(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRefKt#reverseCopy([I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRefKt#single(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRefKt#zeros()[I"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnRefKt#bytesOf(I)[B"

achates_tv_active_leaf "active:spec.ExitReturnRefKt#bytesOf(I)[B:0" ["spec.ExitReturnRefKt#bytesOf(I)[B"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnRefKt#bytesOf(I)[B:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnRefKt#bytesOf(I)[B:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnRefKt#bytesOf(I)[B:0") "spec.ExitReturnRefKt#bytesOf(I)[B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnRefKt#bytesOf(I)[B") (achates_tv_active% "active:spec.ExitReturnRefKt#bytesOf(I)[B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#bytesOf(I)[B:0") (achates_tv_active% "active:spec.ExitReturnRefKt#bytesOf(I)[B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#bytesOf(I)[B:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnRefKt#bytesOf(I)[B" (achates_tv_active% "active:spec.ExitReturnRefKt#bytesOf(I)[B:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnRefKt#bytesOf(I)[B" (achates_tv_active% "active:spec.ExitReturnRefKt#bytesOf(I)[B:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnRefKt#bytesOf(I)[B"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnRefKt#bytesOf(I)[B"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnRefKt#bytesOf(I)[B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#bytesOf(I)[B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#bytesOf(I)[B:0") "spec.ExitReturnRefKt#bytesOf(I)[B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#bytesOf(I)[B:0") (achates_tv_active% "active:spec.ExitReturnRefKt#bytesOf(I)[B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#bytesOf(I)[B:0") "spec.ExitReturnRefKt#bytesOf(I)[B"

achates_tv_words _root_.Ir.doc "spec.ExitReturnRefKt#bytesOf(I)[B"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnRefKt#copy([I)[I"

achates_tv_active_leaf "active:spec.ExitReturnRefKt#copy([I)[I:0" ["spec.ExitReturnRefKt#copy([I)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnRefKt#copy([I)[I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnRefKt#copy([I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnRefKt#copy([I)[I:0") "spec.ExitReturnRefKt#copy([I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnRefKt#copy([I)[I") (achates_tv_active% "active:spec.ExitReturnRefKt#copy([I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#copy([I)[I:0") (achates_tv_active% "active:spec.ExitReturnRefKt#copy([I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#copy([I)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnRefKt#copy([I)[I" (achates_tv_active% "active:spec.ExitReturnRefKt#copy([I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnRefKt#copy([I)[I" (achates_tv_active% "active:spec.ExitReturnRefKt#copy([I)[I:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnRefKt#copy([I)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnRefKt#copy([I)[I"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnRefKt#copy([I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#copy([I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#copy([I)[I:0") "spec.ExitReturnRefKt#copy([I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#copy([I)[I:0") (achates_tv_active% "active:spec.ExitReturnRefKt#copy([I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#copy([I)[I:0") "spec.ExitReturnRefKt#copy([I)[I"

achates_tv_words _root_.Ir.doc "spec.ExitReturnRefKt#copy([I)[I"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnRefKt#earlyFresh(I)[I"

achates_tv_active_leaf "active:spec.ExitReturnRefKt#earlyFresh(I)[I:0" ["spec.ExitReturnRefKt#earlyFresh(I)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnRefKt#earlyFresh(I)[I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnRefKt#earlyFresh(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnRefKt#earlyFresh(I)[I:0") "spec.ExitReturnRefKt#earlyFresh(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnRefKt#earlyFresh(I)[I") (achates_tv_active% "active:spec.ExitReturnRefKt#earlyFresh(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#earlyFresh(I)[I:0") (achates_tv_active% "active:spec.ExitReturnRefKt#earlyFresh(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#earlyFresh(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnRefKt#earlyFresh(I)[I" (achates_tv_active% "active:spec.ExitReturnRefKt#earlyFresh(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnRefKt#earlyFresh(I)[I" (achates_tv_active% "active:spec.ExitReturnRefKt#earlyFresh(I)[I:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnRefKt#earlyFresh(I)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnRefKt#earlyFresh(I)[I"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnRefKt#earlyFresh(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#earlyFresh(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#earlyFresh(I)[I:0") "spec.ExitReturnRefKt#earlyFresh(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#earlyFresh(I)[I:0") (achates_tv_active% "active:spec.ExitReturnRefKt#earlyFresh(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#earlyFresh(I)[I:0") "spec.ExitReturnRefKt#earlyFresh(I)[I"

achates_tv_words _root_.Ir.doc "spec.ExitReturnRefKt#earlyFresh(I)[I"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnRefKt#fresh(I)[I"

achates_tv_active_leaf "active:spec.ExitReturnRefKt#fresh(I)[I:0" ["spec.ExitReturnRefKt#fresh(I)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnRefKt#fresh(I)[I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnRefKt#fresh(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnRefKt#fresh(I)[I:0") "spec.ExitReturnRefKt#fresh(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnRefKt#fresh(I)[I") (achates_tv_active% "active:spec.ExitReturnRefKt#fresh(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#fresh(I)[I:0") (achates_tv_active% "active:spec.ExitReturnRefKt#fresh(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#fresh(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnRefKt#fresh(I)[I" (achates_tv_active% "active:spec.ExitReturnRefKt#fresh(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnRefKt#fresh(I)[I" (achates_tv_active% "active:spec.ExitReturnRefKt#fresh(I)[I:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnRefKt#fresh(I)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnRefKt#fresh(I)[I"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnRefKt#fresh(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#fresh(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#fresh(I)[I:0") "spec.ExitReturnRefKt#fresh(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#fresh(I)[I:0") (achates_tv_active% "active:spec.ExitReturnRefKt#fresh(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#fresh(I)[I:0") "spec.ExitReturnRefKt#fresh(I)[I"

achates_tv_words _root_.Ir.doc "spec.ExitReturnRefKt#fresh(I)[I"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnRefKt#reverseCopy([I)[I"

achates_tv_active_leaf "active:spec.ExitReturnRefKt#reverseCopy([I)[I:0" ["spec.ExitReturnRefKt#reverseCopy([I)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnRefKt#reverseCopy([I)[I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnRefKt#reverseCopy([I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnRefKt#reverseCopy([I)[I:0") "spec.ExitReturnRefKt#reverseCopy([I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnRefKt#reverseCopy([I)[I") (achates_tv_active% "active:spec.ExitReturnRefKt#reverseCopy([I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#reverseCopy([I)[I:0") (achates_tv_active% "active:spec.ExitReturnRefKt#reverseCopy([I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#reverseCopy([I)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnRefKt#reverseCopy([I)[I" (achates_tv_active% "active:spec.ExitReturnRefKt#reverseCopy([I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnRefKt#reverseCopy([I)[I" (achates_tv_active% "active:spec.ExitReturnRefKt#reverseCopy([I)[I:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnRefKt#reverseCopy([I)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnRefKt#reverseCopy([I)[I"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnRefKt#reverseCopy([I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#reverseCopy([I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#reverseCopy([I)[I:0") "spec.ExitReturnRefKt#reverseCopy([I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#reverseCopy([I)[I:0") (achates_tv_active% "active:spec.ExitReturnRefKt#reverseCopy([I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#reverseCopy([I)[I:0") "spec.ExitReturnRefKt#reverseCopy([I)[I"

achates_tv_words _root_.Ir.doc "spec.ExitReturnRefKt#reverseCopy([I)[I"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnRefKt#single(I)[I"

achates_tv_active_leaf "active:spec.ExitReturnRefKt#single(I)[I:0" ["spec.ExitReturnRefKt#single(I)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnRefKt#single(I)[I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnRefKt#single(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnRefKt#single(I)[I:0") "spec.ExitReturnRefKt#single(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnRefKt#single(I)[I") (achates_tv_active% "active:spec.ExitReturnRefKt#single(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#single(I)[I:0") (achates_tv_active% "active:spec.ExitReturnRefKt#single(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#single(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnRefKt#single(I)[I" (achates_tv_active% "active:spec.ExitReturnRefKt#single(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnRefKt#single(I)[I" (achates_tv_active% "active:spec.ExitReturnRefKt#single(I)[I:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnRefKt#single(I)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnRefKt#single(I)[I"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnRefKt#single(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#single(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#single(I)[I:0") "spec.ExitReturnRefKt#single(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#single(I)[I:0") (achates_tv_active% "active:spec.ExitReturnRefKt#single(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#single(I)[I:0") "spec.ExitReturnRefKt#single(I)[I"

achates_tv_words _root_.Ir.doc "spec.ExitReturnRefKt#single(I)[I"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnRefKt#zeros()[I"

achates_tv_active_leaf "active:spec.ExitReturnRefKt#zeros()[I:0" ["spec.ExitReturnRefKt#zeros()[I"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnRefKt#zeros()[I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnRefKt#zeros()[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnRefKt#zeros()[I:0") "spec.ExitReturnRefKt#zeros()[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnRefKt#zeros()[I") (achates_tv_active% "active:spec.ExitReturnRefKt#zeros()[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#zeros()[I:0") (achates_tv_active% "active:spec.ExitReturnRefKt#zeros()[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#zeros()[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnRefKt#zeros()[I" (achates_tv_active% "active:spec.ExitReturnRefKt#zeros()[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnRefKt#zeros()[I" (achates_tv_active% "active:spec.ExitReturnRefKt#zeros()[I:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnRefKt#zeros()[I"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnRefKt#zeros()[I"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnRefKt#zeros()[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#zeros()[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#zeros()[I:0") "spec.ExitReturnRefKt#zeros()[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#zeros()[I:0") (achates_tv_active% "active:spec.ExitReturnRefKt#zeros()[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRefKt#zeros()[I:0") "spec.ExitReturnRefKt#zeros()[I"

achates_tv_words _root_.Ir.doc "spec.ExitReturnRefKt#zeros()[I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ExitReturnRefKt.bytesOf.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ExitReturnRefKt.bytesOf.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ExitReturnRefKt.bytesOf.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ExitReturnRefKt.copy.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ExitReturnRefKt.copy.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ExitReturnRefKt.copy.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ExitReturnRefKt.earlyFresh.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ExitReturnRefKt.earlyFresh.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ExitReturnRefKt.earlyFresh.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ExitReturnRefKt.reverseCopy.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ExitReturnRefKt.reverseCopy.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ExitReturnRefKt.reverseCopy.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnRefKt#bytesOf(I)[B" _root_.spec.ExitReturnRefKt.bytesOf

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnRefKt#copy([I)[I" _root_.spec.ExitReturnRefKt.copy

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnRefKt#earlyFresh(I)[I" _root_.spec.ExitReturnRefKt.earlyFresh

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnRefKt#fresh(I)[I" _root_.spec.ExitReturnRefKt.fresh

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnRefKt#reverseCopy([I)[I" _root_.spec.ExitReturnRefKt.reverseCopy

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnRefKt#single(I)[I" _root_.spec.ExitReturnRefKt.single

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnRefKt#zeros()[I" _root_.spec.ExitReturnRefKt.zeros

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRefKt#bytesOf(I)[B" _root_.spec.ExitReturnRefKt.bytesOf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRefKt#bytesOf(I)[B" _root_.spec.ExitReturnRefKt.bytesOf _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ExitReturnRefKt#bytesOf(I)[B"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,expr.newarray,op.i2b,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.ExitReturnRefKt.bytesOf.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnRefKt#bytesOf(I)[B" _root_.spec.ExitReturnRefKt.bytesOf [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRefKt#copy([I)[I" _root_.spec.ExitReturnRefKt.copy _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRefKt#copy([I)[I" _root_.spec.ExitReturnRefKt.copy _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ExitReturnRefKt#copy([I)[I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.ExitReturnRefKt.copy.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnRefKt#copy([I)[I" _root_.spec.ExitReturnRefKt.copy [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRefKt#earlyFresh(I)[I" _root_.spec.ExitReturnRefKt.earlyFresh _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRefKt#earlyFresh(I)[I" _root_.spec.ExitReturnRefKt.earlyFresh _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ExitReturnRefKt#earlyFresh(I)[I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,op.icmplt,op.imul,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.ExitReturnRefKt.earlyFresh.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnRefKt#earlyFresh(I)[I" _root_.spec.ExitReturnRefKt.earlyFresh [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRefKt#fresh(I)[I" _root_.spec.ExitReturnRefKt.fresh _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRefKt#fresh(I)[I" _root_.spec.ExitReturnRefKt.fresh _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ExitReturnRefKt#fresh(I)[I"
-- tv-kinds: expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ExitReturnRefKt.fresh.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnRefKt#fresh(I)[I" _root_.spec.ExitReturnRefKt.fresh [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRefKt#reverseCopy([I)[I" _root_.spec.ExitReturnRefKt.reverseCopy _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRefKt#reverseCopy([I)[I" _root_.spec.ExitReturnRefKt.reverseCopy _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ExitReturnRefKt#reverseCopy([I)[I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.ExitReturnRefKt.reverseCopy.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnRefKt#reverseCopy([I)[I" _root_.spec.ExitReturnRefKt.reverseCopy [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRefKt#single(I)[I" _root_.spec.ExitReturnRefKt.single _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRefKt#single(I)[I" _root_.spec.ExitReturnRefKt.single _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ExitReturnRefKt#single(I)[I"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.ExitReturnRefKt.single.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnRefKt#single(I)[I" _root_.spec.ExitReturnRefKt.single [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRefKt#zeros()[I" _root_.spec.ExitReturnRefKt.zeros _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRefKt#zeros()[I" _root_.spec.ExitReturnRefKt.zeros _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ExitReturnRefKt#zeros()[I"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ExitReturnRefKt.zeros.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnRefKt#zeros()[I" _root_.spec.ExitReturnRefKt.zeros [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
