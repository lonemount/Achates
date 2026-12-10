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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnRef#bytesOf(I)[B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnRef#copy([I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnRef#earlyFresh(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnRef#fresh(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnRef#grid(II)[[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnRef#reverseCopy([I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnRef#single(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnRef#zeros()[I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRef#bytesOf(I)[B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRef#copy([I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRef#earlyFresh(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRef#fresh(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRef#grid(II)[[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRef#reverseCopy([I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRef#single(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRef#zeros()[I"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnRef#bytesOf(I)[B"

achates_tv_active_leaf "active:spec.ExitReturnRef#bytesOf(I)[B:0" ["spec.ExitReturnRef#bytesOf(I)[B"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnRef#bytesOf(I)[B:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnRef#bytesOf(I)[B:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnRef#bytesOf(I)[B:0") "spec.ExitReturnRef#bytesOf(I)[B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnRef#bytesOf(I)[B") (achates_tv_active% "active:spec.ExitReturnRef#bytesOf(I)[B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#bytesOf(I)[B:0") (achates_tv_active% "active:spec.ExitReturnRef#bytesOf(I)[B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#bytesOf(I)[B:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnRef#bytesOf(I)[B" (achates_tv_active% "active:spec.ExitReturnRef#bytesOf(I)[B:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnRef#bytesOf(I)[B" (achates_tv_active% "active:spec.ExitReturnRef#bytesOf(I)[B:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnRef#bytesOf(I)[B"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnRef#bytesOf(I)[B"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnRef#bytesOf(I)[B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#bytesOf(I)[B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#bytesOf(I)[B:0") "spec.ExitReturnRef#bytesOf(I)[B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#bytesOf(I)[B:0") (achates_tv_active% "active:spec.ExitReturnRef#bytesOf(I)[B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#bytesOf(I)[B:0") "spec.ExitReturnRef#bytesOf(I)[B"

achates_tv_words _root_.Ir.doc "spec.ExitReturnRef#bytesOf(I)[B"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnRef#copy([I)[I"

achates_tv_active_leaf "active:spec.ExitReturnRef#copy([I)[I:0" ["spec.ExitReturnRef#copy([I)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnRef#copy([I)[I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnRef#copy([I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnRef#copy([I)[I:0") "spec.ExitReturnRef#copy([I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnRef#copy([I)[I") (achates_tv_active% "active:spec.ExitReturnRef#copy([I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#copy([I)[I:0") (achates_tv_active% "active:spec.ExitReturnRef#copy([I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#copy([I)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnRef#copy([I)[I" (achates_tv_active% "active:spec.ExitReturnRef#copy([I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnRef#copy([I)[I" (achates_tv_active% "active:spec.ExitReturnRef#copy([I)[I:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnRef#copy([I)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnRef#copy([I)[I"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnRef#copy([I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#copy([I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#copy([I)[I:0") "spec.ExitReturnRef#copy([I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#copy([I)[I:0") (achates_tv_active% "active:spec.ExitReturnRef#copy([I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#copy([I)[I:0") "spec.ExitReturnRef#copy([I)[I"

achates_tv_words _root_.Ir.doc "spec.ExitReturnRef#copy([I)[I"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnRef#earlyFresh(I)[I"

achates_tv_active_leaf "active:spec.ExitReturnRef#earlyFresh(I)[I:0" ["spec.ExitReturnRef#earlyFresh(I)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnRef#earlyFresh(I)[I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnRef#earlyFresh(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnRef#earlyFresh(I)[I:0") "spec.ExitReturnRef#earlyFresh(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnRef#earlyFresh(I)[I") (achates_tv_active% "active:spec.ExitReturnRef#earlyFresh(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#earlyFresh(I)[I:0") (achates_tv_active% "active:spec.ExitReturnRef#earlyFresh(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#earlyFresh(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnRef#earlyFresh(I)[I" (achates_tv_active% "active:spec.ExitReturnRef#earlyFresh(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnRef#earlyFresh(I)[I" (achates_tv_active% "active:spec.ExitReturnRef#earlyFresh(I)[I:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnRef#earlyFresh(I)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnRef#earlyFresh(I)[I"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnRef#earlyFresh(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#earlyFresh(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#earlyFresh(I)[I:0") "spec.ExitReturnRef#earlyFresh(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#earlyFresh(I)[I:0") (achates_tv_active% "active:spec.ExitReturnRef#earlyFresh(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#earlyFresh(I)[I:0") "spec.ExitReturnRef#earlyFresh(I)[I"

achates_tv_words _root_.Ir.doc "spec.ExitReturnRef#earlyFresh(I)[I"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnRef#fresh(I)[I"

achates_tv_active_leaf "active:spec.ExitReturnRef#fresh(I)[I:0" ["spec.ExitReturnRef#fresh(I)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnRef#fresh(I)[I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnRef#fresh(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnRef#fresh(I)[I:0") "spec.ExitReturnRef#fresh(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnRef#fresh(I)[I") (achates_tv_active% "active:spec.ExitReturnRef#fresh(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#fresh(I)[I:0") (achates_tv_active% "active:spec.ExitReturnRef#fresh(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#fresh(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnRef#fresh(I)[I" (achates_tv_active% "active:spec.ExitReturnRef#fresh(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnRef#fresh(I)[I" (achates_tv_active% "active:spec.ExitReturnRef#fresh(I)[I:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnRef#fresh(I)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnRef#fresh(I)[I"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnRef#fresh(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#fresh(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#fresh(I)[I:0") "spec.ExitReturnRef#fresh(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#fresh(I)[I:0") (achates_tv_active% "active:spec.ExitReturnRef#fresh(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#fresh(I)[I:0") "spec.ExitReturnRef#fresh(I)[I"

achates_tv_words _root_.Ir.doc "spec.ExitReturnRef#fresh(I)[I"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnRef#grid(II)[[I"

achates_tv_active_leaf "active:spec.ExitReturnRef#grid(II)[[I:0" ["spec.ExitReturnRef#grid(II)[[I"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnRef#grid(II)[[I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnRef#grid(II)[[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnRef#grid(II)[[I:0") "spec.ExitReturnRef#grid(II)[[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnRef#grid(II)[[I") (achates_tv_active% "active:spec.ExitReturnRef#grid(II)[[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#grid(II)[[I:0") (achates_tv_active% "active:spec.ExitReturnRef#grid(II)[[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#grid(II)[[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnRef#grid(II)[[I" (achates_tv_active% "active:spec.ExitReturnRef#grid(II)[[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnRef#grid(II)[[I" (achates_tv_active% "active:spec.ExitReturnRef#grid(II)[[I:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnRef#grid(II)[[I"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnRef#grid(II)[[I"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnRef#grid(II)[[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#grid(II)[[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#grid(II)[[I:0") "spec.ExitReturnRef#grid(II)[[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#grid(II)[[I:0") (achates_tv_active% "active:spec.ExitReturnRef#grid(II)[[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#grid(II)[[I:0") "spec.ExitReturnRef#grid(II)[[I"

achates_tv_words _root_.Ir.doc "spec.ExitReturnRef#grid(II)[[I"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnRef#reverseCopy([I)[I"

achates_tv_active_leaf "active:spec.ExitReturnRef#reverseCopy([I)[I:0" ["spec.ExitReturnRef#reverseCopy([I)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnRef#reverseCopy([I)[I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnRef#reverseCopy([I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnRef#reverseCopy([I)[I:0") "spec.ExitReturnRef#reverseCopy([I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnRef#reverseCopy([I)[I") (achates_tv_active% "active:spec.ExitReturnRef#reverseCopy([I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#reverseCopy([I)[I:0") (achates_tv_active% "active:spec.ExitReturnRef#reverseCopy([I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#reverseCopy([I)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnRef#reverseCopy([I)[I" (achates_tv_active% "active:spec.ExitReturnRef#reverseCopy([I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnRef#reverseCopy([I)[I" (achates_tv_active% "active:spec.ExitReturnRef#reverseCopy([I)[I:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnRef#reverseCopy([I)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnRef#reverseCopy([I)[I"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnRef#reverseCopy([I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#reverseCopy([I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#reverseCopy([I)[I:0") "spec.ExitReturnRef#reverseCopy([I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#reverseCopy([I)[I:0") (achates_tv_active% "active:spec.ExitReturnRef#reverseCopy([I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#reverseCopy([I)[I:0") "spec.ExitReturnRef#reverseCopy([I)[I"

achates_tv_words _root_.Ir.doc "spec.ExitReturnRef#reverseCopy([I)[I"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnRef#single(I)[I"

achates_tv_active_leaf "active:spec.ExitReturnRef#single(I)[I:0" ["spec.ExitReturnRef#single(I)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnRef#single(I)[I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnRef#single(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnRef#single(I)[I:0") "spec.ExitReturnRef#single(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnRef#single(I)[I") (achates_tv_active% "active:spec.ExitReturnRef#single(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#single(I)[I:0") (achates_tv_active% "active:spec.ExitReturnRef#single(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#single(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnRef#single(I)[I" (achates_tv_active% "active:spec.ExitReturnRef#single(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnRef#single(I)[I" (achates_tv_active% "active:spec.ExitReturnRef#single(I)[I:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnRef#single(I)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnRef#single(I)[I"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnRef#single(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#single(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#single(I)[I:0") "spec.ExitReturnRef#single(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#single(I)[I:0") (achates_tv_active% "active:spec.ExitReturnRef#single(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#single(I)[I:0") "spec.ExitReturnRef#single(I)[I"

achates_tv_words _root_.Ir.doc "spec.ExitReturnRef#single(I)[I"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnRef#zeros()[I"

achates_tv_active_leaf "active:spec.ExitReturnRef#zeros()[I:0" ["spec.ExitReturnRef#zeros()[I"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnRef#zeros()[I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnRef#zeros()[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnRef#zeros()[I:0") "spec.ExitReturnRef#zeros()[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnRef#zeros()[I") (achates_tv_active% "active:spec.ExitReturnRef#zeros()[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#zeros()[I:0") (achates_tv_active% "active:spec.ExitReturnRef#zeros()[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#zeros()[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnRef#zeros()[I" (achates_tv_active% "active:spec.ExitReturnRef#zeros()[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnRef#zeros()[I" (achates_tv_active% "active:spec.ExitReturnRef#zeros()[I:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnRef#zeros()[I"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnRef#zeros()[I"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnRef#zeros()[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#zeros()[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#zeros()[I:0") "spec.ExitReturnRef#zeros()[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#zeros()[I:0") (achates_tv_active% "active:spec.ExitReturnRef#zeros()[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnRef#zeros()[I:0") "spec.ExitReturnRef#zeros()[I"

achates_tv_words _root_.Ir.doc "spec.ExitReturnRef#zeros()[I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ExitReturnRef.bytesOf.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ExitReturnRef.bytesOf.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ExitReturnRef.bytesOf.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ExitReturnRef.copy.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ExitReturnRef.copy.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ExitReturnRef.copy.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ExitReturnRef.earlyFresh.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ExitReturnRef.earlyFresh.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ExitReturnRef.earlyFresh.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ExitReturnRef.reverseCopy.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ExitReturnRef.reverseCopy.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ExitReturnRef.reverseCopy.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnRef#bytesOf(I)[B" _root_.spec.ExitReturnRef.bytesOf

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnRef#copy([I)[I" _root_.spec.ExitReturnRef.copy

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnRef#earlyFresh(I)[I" _root_.spec.ExitReturnRef.earlyFresh

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnRef#fresh(I)[I" _root_.spec.ExitReturnRef.fresh

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnRef#grid(II)[[I" _root_.spec.ExitReturnRef.grid

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnRef#reverseCopy([I)[I" _root_.spec.ExitReturnRef.reverseCopy

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnRef#single(I)[I" _root_.spec.ExitReturnRef.single

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnRef#zeros()[I" _root_.spec.ExitReturnRef.zeros

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRef#bytesOf(I)[B" _root_.spec.ExitReturnRef.bytesOf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRef#bytesOf(I)[B" _root_.spec.ExitReturnRef.bytesOf _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ExitReturnRef#bytesOf(I)[B"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,expr.newarray,op.i2b,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.ExitReturnRef.bytesOf.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnRef#bytesOf(I)[B" _root_.spec.ExitReturnRef.bytesOf [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRef#copy([I)[I" _root_.spec.ExitReturnRef.copy _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRef#copy([I)[I" _root_.spec.ExitReturnRef.copy _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ExitReturnRef#copy([I)[I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.ExitReturnRef.copy.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnRef#copy([I)[I" _root_.spec.ExitReturnRef.copy [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRef#earlyFresh(I)[I" _root_.spec.ExitReturnRef.earlyFresh _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRef#earlyFresh(I)[I" _root_.spec.ExitReturnRef.earlyFresh _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ExitReturnRef#earlyFresh(I)[I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,op.icmplt,op.imul,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.ExitReturnRef.earlyFresh.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnRef#earlyFresh(I)[I" _root_.spec.ExitReturnRef.earlyFresh [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRef#fresh(I)[I" _root_.spec.ExitReturnRef.fresh _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRef#fresh(I)[I" _root_.spec.ExitReturnRef.fresh _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ExitReturnRef#fresh(I)[I"
-- tv-kinds: expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ExitReturnRef.fresh.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnRef#fresh(I)[I" _root_.spec.ExitReturnRef.fresh [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRef#grid(II)[[I" _root_.spec.ExitReturnRef.grid _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRef#grid(II)[[I" _root_.spec.ExitReturnRef.grid _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ExitReturnRef#grid(II)[[I"
-- tv-kinds: expr.load,expr.multianewarray,place.local,stmt.assign,stmt.check.newsize,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ExitReturnRef.grid.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnRef#grid(II)[[I" _root_.spec.ExitReturnRef.grid [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRef#reverseCopy([I)[I" _root_.spec.ExitReturnRef.reverseCopy _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRef#reverseCopy([I)[I" _root_.spec.ExitReturnRef.reverseCopy _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ExitReturnRef#reverseCopy([I)[I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.ExitReturnRef.reverseCopy.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnRef#reverseCopy([I)[I" _root_.spec.ExitReturnRef.reverseCopy [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRef#single(I)[I" _root_.spec.ExitReturnRef.single _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRef#single(I)[I" _root_.spec.ExitReturnRef.single _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ExitReturnRef#single(I)[I"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.ExitReturnRef.single.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnRef#single(I)[I" _root_.spec.ExitReturnRef.single [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRef#zeros()[I" _root_.spec.ExitReturnRef.zeros _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnRef#zeros()[I" _root_.spec.ExitReturnRef.zeros _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ExitReturnRef#zeros()[I"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ExitReturnRef.zeros.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnRef#zeros()[I" _root_.spec.ExitReturnRef.zeros [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
