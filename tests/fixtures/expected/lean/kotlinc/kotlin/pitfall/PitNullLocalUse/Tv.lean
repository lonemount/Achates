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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullLocalUseKt#afterLoop(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullLocalUseKt#copyThenUse(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullLocalUseKt#divideFirst(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullLocalUseKt#lengthNull()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullLocalUseKt#loadNull()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullLocalUseKt#loadNullByte()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullLocalUseKt#loadNullLong(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullLocalUseKt#storeNull(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullLocalUseKt#writeThenNull([I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUseKt#afterLoop(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUseKt#copyThenUse(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUseKt#divideFirst(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUseKt#lengthNull()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUseKt#loadNull()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUseKt#loadNullByte()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUseKt#loadNullLong(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUseKt#storeNull(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUseKt#writeThenNull([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullLocalUseKt#afterLoop(I)I"

achates_tv_active_leaf "active:pitfall.PitNullLocalUseKt#afterLoop(I)I:0" ["pitfall.PitNullLocalUseKt#afterLoop(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullLocalUseKt#afterLoop(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullLocalUseKt#afterLoop(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullLocalUseKt#afterLoop(I)I:0") "pitfall.PitNullLocalUseKt#afterLoop(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullLocalUseKt#afterLoop(I)I") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#afterLoop(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#afterLoop(I)I:0") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#afterLoop(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#afterLoop(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullLocalUseKt#afterLoop(I)I" (achates_tv_active% "active:pitfall.PitNullLocalUseKt#afterLoop(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullLocalUseKt#afterLoop(I)I" (achates_tv_active% "active:pitfall.PitNullLocalUseKt#afterLoop(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullLocalUseKt#afterLoop(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullLocalUseKt#afterLoop(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullLocalUseKt#afterLoop(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#afterLoop(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#afterLoop(I)I:0") "pitfall.PitNullLocalUseKt#afterLoop(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#afterLoop(I)I:0") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#afterLoop(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#afterLoop(I)I:0") "pitfall.PitNullLocalUseKt#afterLoop(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullLocalUseKt#afterLoop(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullLocalUseKt#copyThenUse(I)I"

achates_tv_active_leaf "active:pitfall.PitNullLocalUseKt#copyThenUse(I)I:0" ["pitfall.PitNullLocalUseKt#copyThenUse(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullLocalUseKt#copyThenUse(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullLocalUseKt#copyThenUse(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullLocalUseKt#copyThenUse(I)I:0") "pitfall.PitNullLocalUseKt#copyThenUse(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullLocalUseKt#copyThenUse(I)I") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#copyThenUse(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#copyThenUse(I)I:0") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#copyThenUse(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#copyThenUse(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullLocalUseKt#copyThenUse(I)I" (achates_tv_active% "active:pitfall.PitNullLocalUseKt#copyThenUse(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullLocalUseKt#copyThenUse(I)I" (achates_tv_active% "active:pitfall.PitNullLocalUseKt#copyThenUse(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullLocalUseKt#copyThenUse(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullLocalUseKt#copyThenUse(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullLocalUseKt#copyThenUse(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#copyThenUse(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#copyThenUse(I)I:0") "pitfall.PitNullLocalUseKt#copyThenUse(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#copyThenUse(I)I:0") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#copyThenUse(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#copyThenUse(I)I:0") "pitfall.PitNullLocalUseKt#copyThenUse(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullLocalUseKt#copyThenUse(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullLocalUseKt#divideFirst(I)I"

achates_tv_active_leaf "active:pitfall.PitNullLocalUseKt#divideFirst(I)I:0" ["pitfall.PitNullLocalUseKt#divideFirst(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullLocalUseKt#divideFirst(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullLocalUseKt#divideFirst(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullLocalUseKt#divideFirst(I)I:0") "pitfall.PitNullLocalUseKt#divideFirst(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullLocalUseKt#divideFirst(I)I") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#divideFirst(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#divideFirst(I)I:0") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#divideFirst(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#divideFirst(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullLocalUseKt#divideFirst(I)I" (achates_tv_active% "active:pitfall.PitNullLocalUseKt#divideFirst(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullLocalUseKt#divideFirst(I)I" (achates_tv_active% "active:pitfall.PitNullLocalUseKt#divideFirst(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullLocalUseKt#divideFirst(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullLocalUseKt#divideFirst(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullLocalUseKt#divideFirst(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#divideFirst(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#divideFirst(I)I:0") "pitfall.PitNullLocalUseKt#divideFirst(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#divideFirst(I)I:0") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#divideFirst(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#divideFirst(I)I:0") "pitfall.PitNullLocalUseKt#divideFirst(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullLocalUseKt#divideFirst(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullLocalUseKt#lengthNull()I"

achates_tv_active_leaf "active:pitfall.PitNullLocalUseKt#lengthNull()I:0" ["pitfall.PitNullLocalUseKt#lengthNull()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullLocalUseKt#lengthNull()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullLocalUseKt#lengthNull()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullLocalUseKt#lengthNull()I:0") "pitfall.PitNullLocalUseKt#lengthNull()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullLocalUseKt#lengthNull()I") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#lengthNull()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#lengthNull()I:0") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#lengthNull()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#lengthNull()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullLocalUseKt#lengthNull()I" (achates_tv_active% "active:pitfall.PitNullLocalUseKt#lengthNull()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullLocalUseKt#lengthNull()I" (achates_tv_active% "active:pitfall.PitNullLocalUseKt#lengthNull()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullLocalUseKt#lengthNull()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullLocalUseKt#lengthNull()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullLocalUseKt#lengthNull()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#lengthNull()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#lengthNull()I:0") "pitfall.PitNullLocalUseKt#lengthNull()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#lengthNull()I:0") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#lengthNull()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#lengthNull()I:0") "pitfall.PitNullLocalUseKt#lengthNull()I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullLocalUseKt#lengthNull()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullLocalUseKt#loadNull()I"

achates_tv_active_leaf "active:pitfall.PitNullLocalUseKt#loadNull()I:0" ["pitfall.PitNullLocalUseKt#loadNull()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNull()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNull()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNull()I:0") "pitfall.PitNullLocalUseKt#loadNull()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullLocalUseKt#loadNull()I") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNull()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNull()I:0") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNull()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNull()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullLocalUseKt#loadNull()I" (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNull()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullLocalUseKt#loadNull()I" (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNull()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullLocalUseKt#loadNull()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullLocalUseKt#loadNull()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullLocalUseKt#loadNull()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNull()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNull()I:0") "pitfall.PitNullLocalUseKt#loadNull()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNull()I:0") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNull()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNull()I:0") "pitfall.PitNullLocalUseKt#loadNull()I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullLocalUseKt#loadNull()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullLocalUseKt#loadNullByte()I"

achates_tv_active_leaf "active:pitfall.PitNullLocalUseKt#loadNullByte()I:0" ["pitfall.PitNullLocalUseKt#loadNullByte()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNullByte()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNullByte()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNullByte()I:0") "pitfall.PitNullLocalUseKt#loadNullByte()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullLocalUseKt#loadNullByte()I") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNullByte()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNullByte()I:0") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNullByte()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNullByte()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullLocalUseKt#loadNullByte()I" (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNullByte()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullLocalUseKt#loadNullByte()I" (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNullByte()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullLocalUseKt#loadNullByte()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullLocalUseKt#loadNullByte()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullLocalUseKt#loadNullByte()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNullByte()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNullByte()I:0") "pitfall.PitNullLocalUseKt#loadNullByte()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNullByte()I:0") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNullByte()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNullByte()I:0") "pitfall.PitNullLocalUseKt#loadNullByte()I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullLocalUseKt#loadNullByte()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullLocalUseKt#loadNullLong(I)J"

achates_tv_active_leaf "active:pitfall.PitNullLocalUseKt#loadNullLong(I)J:0" ["pitfall.PitNullLocalUseKt#loadNullLong(I)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNullLong(I)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNullLong(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNullLong(I)J:0") "pitfall.PitNullLocalUseKt#loadNullLong(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullLocalUseKt#loadNullLong(I)J") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNullLong(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNullLong(I)J:0") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNullLong(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNullLong(I)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullLocalUseKt#loadNullLong(I)J" (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNullLong(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullLocalUseKt#loadNullLong(I)J" (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNullLong(I)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullLocalUseKt#loadNullLong(I)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullLocalUseKt#loadNullLong(I)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullLocalUseKt#loadNullLong(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNullLong(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNullLong(I)J:0") "pitfall.PitNullLocalUseKt#loadNullLong(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNullLong(I)J:0") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNullLong(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#loadNullLong(I)J:0") "pitfall.PitNullLocalUseKt#loadNullLong(I)J"

achates_tv_words _root_.Ir.doc "pitfall.PitNullLocalUseKt#loadNullLong(I)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullLocalUseKt#storeNull(I)V"

achates_tv_active_leaf "active:pitfall.PitNullLocalUseKt#storeNull(I)V:0" ["pitfall.PitNullLocalUseKt#storeNull(I)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullLocalUseKt#storeNull(I)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullLocalUseKt#storeNull(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullLocalUseKt#storeNull(I)V:0") "pitfall.PitNullLocalUseKt#storeNull(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullLocalUseKt#storeNull(I)V") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#storeNull(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#storeNull(I)V:0") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#storeNull(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#storeNull(I)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullLocalUseKt#storeNull(I)V" (achates_tv_active% "active:pitfall.PitNullLocalUseKt#storeNull(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullLocalUseKt#storeNull(I)V" (achates_tv_active% "active:pitfall.PitNullLocalUseKt#storeNull(I)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullLocalUseKt#storeNull(I)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullLocalUseKt#storeNull(I)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullLocalUseKt#storeNull(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#storeNull(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#storeNull(I)V:0") "pitfall.PitNullLocalUseKt#storeNull(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#storeNull(I)V:0") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#storeNull(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#storeNull(I)V:0") "pitfall.PitNullLocalUseKt#storeNull(I)V"

achates_tv_words _root_.Ir.doc "pitfall.PitNullLocalUseKt#storeNull(I)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullLocalUseKt#writeThenNull([I)I"

achates_tv_active_leaf "active:pitfall.PitNullLocalUseKt#writeThenNull([I)I:0" ["pitfall.PitNullLocalUseKt#writeThenNull([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullLocalUseKt#writeThenNull([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullLocalUseKt#writeThenNull([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullLocalUseKt#writeThenNull([I)I:0") "pitfall.PitNullLocalUseKt#writeThenNull([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullLocalUseKt#writeThenNull([I)I") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#writeThenNull([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#writeThenNull([I)I:0") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#writeThenNull([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#writeThenNull([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullLocalUseKt#writeThenNull([I)I" (achates_tv_active% "active:pitfall.PitNullLocalUseKt#writeThenNull([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullLocalUseKt#writeThenNull([I)I" (achates_tv_active% "active:pitfall.PitNullLocalUseKt#writeThenNull([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullLocalUseKt#writeThenNull([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullLocalUseKt#writeThenNull([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullLocalUseKt#writeThenNull([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#writeThenNull([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#writeThenNull([I)I:0") "pitfall.PitNullLocalUseKt#writeThenNull([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#writeThenNull([I)I:0") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#writeThenNull([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUseKt#writeThenNull([I)I:0") "pitfall.PitNullLocalUseKt#writeThenNull([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullLocalUseKt#writeThenNull([I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitNullLocalUseKt.afterLoop.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitNullLocalUseKt.afterLoop.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitNullLocalUseKt.afterLoop.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullLocalUseKt#afterLoop(I)I" _root_.pitfall.PitNullLocalUseKt.afterLoop

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullLocalUseKt#copyThenUse(I)I" _root_.pitfall.PitNullLocalUseKt.copyThenUse

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullLocalUseKt#divideFirst(I)I" _root_.pitfall.PitNullLocalUseKt.divideFirst

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullLocalUseKt#lengthNull()I" _root_.pitfall.PitNullLocalUseKt.lengthNull

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullLocalUseKt#loadNull()I" _root_.pitfall.PitNullLocalUseKt.loadNull

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullLocalUseKt#loadNullByte()I" _root_.pitfall.PitNullLocalUseKt.loadNullByte

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullLocalUseKt#loadNullLong(I)J" _root_.pitfall.PitNullLocalUseKt.loadNullLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullLocalUseKt#storeNull(I)V" _root_.pitfall.PitNullLocalUseKt.storeNull

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullLocalUseKt#writeThenNull([I)I" _root_.pitfall.PitNullLocalUseKt.writeThenNull

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUseKt#afterLoop(I)I" _root_.pitfall.PitNullLocalUseKt.afterLoop _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUseKt#afterLoop(I)I" _root_.pitfall.PitNullLocalUseKt.afterLoop _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullLocalUseKt#afterLoop(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitNullLocalUseKt.afterLoop.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullLocalUseKt#afterLoop(I)I" _root_.pitfall.PitNullLocalUseKt.afterLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUseKt#copyThenUse(I)I" _root_.pitfall.PitNullLocalUseKt.copyThenUse _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUseKt#copyThenUse(I)I" _root_.pitfall.PitNullLocalUseKt.copyThenUse _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullLocalUseKt#copyThenUse(I)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitNullLocalUseKt.copyThenUse.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullLocalUseKt#copyThenUse(I)I" _root_.pitfall.PitNullLocalUseKt.copyThenUse [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUseKt#divideFirst(I)I" _root_.pitfall.PitNullLocalUseKt.divideFirst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUseKt#divideFirst(I)I" _root_.pitfall.PitNullLocalUseKt.divideFirst _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullLocalUseKt#divideFirst(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.idiv,place.elem,place.local,stmt.assign,stmt.check.divisor,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitNullLocalUseKt.divideFirst.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullLocalUseKt#divideFirst(I)I" _root_.pitfall.PitNullLocalUseKt.divideFirst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUseKt#lengthNull()I" _root_.pitfall.PitNullLocalUseKt.lengthNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUseKt#lengthNull()I" _root_.pitfall.PitNullLocalUseKt.lengthNull _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullLocalUseKt#lengthNull()I"
-- tv-kinds: expr.alen,expr.const,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitNullLocalUseKt.lengthNull.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullLocalUseKt#lengthNull()I" _root_.pitfall.PitNullLocalUseKt.lengthNull [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUseKt#loadNull()I" _root_.pitfall.PitNullLocalUseKt.loadNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUseKt#loadNull()I" _root_.pitfall.PitNullLocalUseKt.loadNull _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullLocalUseKt#loadNull()I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitNullLocalUseKt.loadNull.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullLocalUseKt#loadNull()I" _root_.pitfall.PitNullLocalUseKt.loadNull [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUseKt#loadNullByte()I" _root_.pitfall.PitNullLocalUseKt.loadNullByte _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUseKt#loadNullByte()I" _root_.pitfall.PitNullLocalUseKt.loadNullByte _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullLocalUseKt#loadNullByte()I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitNullLocalUseKt.loadNullByte.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullLocalUseKt#loadNullByte()I" _root_.pitfall.PitNullLocalUseKt.loadNullByte [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUseKt#loadNullLong(I)J" _root_.pitfall.PitNullLocalUseKt.loadNullLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUseKt#loadNullLong(I)J" _root_.pitfall.PitNullLocalUseKt.loadNullLong _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullLocalUseKt#loadNullLong(I)J"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem pitfall.PitNullLocalUseKt.loadNullLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullLocalUseKt#loadNullLong(I)J" _root_.pitfall.PitNullLocalUseKt.loadNullLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUseKt#storeNull(I)V" _root_.pitfall.PitNullLocalUseKt.storeNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUseKt#storeNull(I)V" _root_.pitfall.PitNullLocalUseKt.storeNull _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullLocalUseKt#storeNull(I)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr
-- tv-covered: yes
theorem pitfall.PitNullLocalUseKt.storeNull.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullLocalUseKt#storeNull(I)V" _root_.pitfall.PitNullLocalUseKt.storeNull [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUseKt#writeThenNull([I)I" _root_.pitfall.PitNullLocalUseKt.writeThenNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUseKt#writeThenNull([I)I" _root_.pitfall.PitNullLocalUseKt.writeThenNull _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullLocalUseKt#writeThenNull([I)I"
-- tv-kinds: expr.alen,expr.const,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitNullLocalUseKt.writeThenNull.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullLocalUseKt#writeThenNull([I)I" _root_.pitfall.PitNullLocalUseKt.writeThenNull [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
