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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullLocalUse#afterLoop(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullLocalUse#copyThenUse(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullLocalUse#divideFirst(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullLocalUse#fromParamThenNull([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullLocalUse#lengthNull()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullLocalUse#loadNull()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullLocalUse#loadNullByte()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullLocalUse#loadNullLong(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullLocalUse#renulled(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullLocalUse#storeNull(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNullLocalUse#writeThenNull([I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUse#afterLoop(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUse#copyThenUse(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUse#divideFirst(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUse#fromParamThenNull([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUse#lengthNull()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUse#loadNull()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUse#loadNullByte()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUse#loadNullLong(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUse#renulled(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUse#storeNull(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUse#writeThenNull([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullLocalUse#afterLoop(I)I"

achates_tv_active_leaf "active:pitfall.PitNullLocalUse#afterLoop(I)I:0" ["pitfall.PitNullLocalUse#afterLoop(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullLocalUse#afterLoop(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullLocalUse#afterLoop(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullLocalUse#afterLoop(I)I:0") "pitfall.PitNullLocalUse#afterLoop(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullLocalUse#afterLoop(I)I") (achates_tv_active% "active:pitfall.PitNullLocalUse#afterLoop(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#afterLoop(I)I:0") (achates_tv_active% "active:pitfall.PitNullLocalUse#afterLoop(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#afterLoop(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullLocalUse#afterLoop(I)I" (achates_tv_active% "active:pitfall.PitNullLocalUse#afterLoop(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullLocalUse#afterLoop(I)I" (achates_tv_active% "active:pitfall.PitNullLocalUse#afterLoop(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullLocalUse#afterLoop(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullLocalUse#afterLoop(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullLocalUse#afterLoop(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#afterLoop(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#afterLoop(I)I:0") "pitfall.PitNullLocalUse#afterLoop(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#afterLoop(I)I:0") (achates_tv_active% "active:pitfall.PitNullLocalUse#afterLoop(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#afterLoop(I)I:0") "pitfall.PitNullLocalUse#afterLoop(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullLocalUse#afterLoop(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullLocalUse#copyThenUse(I)I"

achates_tv_active_leaf "active:pitfall.PitNullLocalUse#copyThenUse(I)I:0" ["pitfall.PitNullLocalUse#copyThenUse(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullLocalUse#copyThenUse(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullLocalUse#copyThenUse(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullLocalUse#copyThenUse(I)I:0") "pitfall.PitNullLocalUse#copyThenUse(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullLocalUse#copyThenUse(I)I") (achates_tv_active% "active:pitfall.PitNullLocalUse#copyThenUse(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#copyThenUse(I)I:0") (achates_tv_active% "active:pitfall.PitNullLocalUse#copyThenUse(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#copyThenUse(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullLocalUse#copyThenUse(I)I" (achates_tv_active% "active:pitfall.PitNullLocalUse#copyThenUse(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullLocalUse#copyThenUse(I)I" (achates_tv_active% "active:pitfall.PitNullLocalUse#copyThenUse(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullLocalUse#copyThenUse(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullLocalUse#copyThenUse(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullLocalUse#copyThenUse(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#copyThenUse(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#copyThenUse(I)I:0") "pitfall.PitNullLocalUse#copyThenUse(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#copyThenUse(I)I:0") (achates_tv_active% "active:pitfall.PitNullLocalUse#copyThenUse(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#copyThenUse(I)I:0") "pitfall.PitNullLocalUse#copyThenUse(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullLocalUse#copyThenUse(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullLocalUse#divideFirst(I)I"

achates_tv_active_leaf "active:pitfall.PitNullLocalUse#divideFirst(I)I:0" ["pitfall.PitNullLocalUse#divideFirst(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullLocalUse#divideFirst(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullLocalUse#divideFirst(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullLocalUse#divideFirst(I)I:0") "pitfall.PitNullLocalUse#divideFirst(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullLocalUse#divideFirst(I)I") (achates_tv_active% "active:pitfall.PitNullLocalUse#divideFirst(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#divideFirst(I)I:0") (achates_tv_active% "active:pitfall.PitNullLocalUse#divideFirst(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#divideFirst(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullLocalUse#divideFirst(I)I" (achates_tv_active% "active:pitfall.PitNullLocalUse#divideFirst(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullLocalUse#divideFirst(I)I" (achates_tv_active% "active:pitfall.PitNullLocalUse#divideFirst(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullLocalUse#divideFirst(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullLocalUse#divideFirst(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullLocalUse#divideFirst(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#divideFirst(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#divideFirst(I)I:0") "pitfall.PitNullLocalUse#divideFirst(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#divideFirst(I)I:0") (achates_tv_active% "active:pitfall.PitNullLocalUse#divideFirst(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#divideFirst(I)I:0") "pitfall.PitNullLocalUse#divideFirst(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullLocalUse#divideFirst(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullLocalUse#fromParamThenNull([I)I"

achates_tv_active_leaf "active:pitfall.PitNullLocalUse#fromParamThenNull([I)I:0" ["pitfall.PitNullLocalUse#fromParamThenNull([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullLocalUse#fromParamThenNull([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullLocalUse#fromParamThenNull([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullLocalUse#fromParamThenNull([I)I:0") "pitfall.PitNullLocalUse#fromParamThenNull([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullLocalUse#fromParamThenNull([I)I") (achates_tv_active% "active:pitfall.PitNullLocalUse#fromParamThenNull([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#fromParamThenNull([I)I:0") (achates_tv_active% "active:pitfall.PitNullLocalUse#fromParamThenNull([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#fromParamThenNull([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullLocalUse#fromParamThenNull([I)I" (achates_tv_active% "active:pitfall.PitNullLocalUse#fromParamThenNull([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullLocalUse#fromParamThenNull([I)I" (achates_tv_active% "active:pitfall.PitNullLocalUse#fromParamThenNull([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullLocalUse#fromParamThenNull([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullLocalUse#fromParamThenNull([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullLocalUse#fromParamThenNull([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#fromParamThenNull([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#fromParamThenNull([I)I:0") "pitfall.PitNullLocalUse#fromParamThenNull([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#fromParamThenNull([I)I:0") (achates_tv_active% "active:pitfall.PitNullLocalUse#fromParamThenNull([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#fromParamThenNull([I)I:0") "pitfall.PitNullLocalUse#fromParamThenNull([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullLocalUse#fromParamThenNull([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullLocalUse#lengthNull()I"

achates_tv_active_leaf "active:pitfall.PitNullLocalUse#lengthNull()I:0" ["pitfall.PitNullLocalUse#lengthNull()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullLocalUse#lengthNull()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullLocalUse#lengthNull()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullLocalUse#lengthNull()I:0") "pitfall.PitNullLocalUse#lengthNull()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullLocalUse#lengthNull()I") (achates_tv_active% "active:pitfall.PitNullLocalUse#lengthNull()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#lengthNull()I:0") (achates_tv_active% "active:pitfall.PitNullLocalUse#lengthNull()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#lengthNull()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullLocalUse#lengthNull()I" (achates_tv_active% "active:pitfall.PitNullLocalUse#lengthNull()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullLocalUse#lengthNull()I" (achates_tv_active% "active:pitfall.PitNullLocalUse#lengthNull()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullLocalUse#lengthNull()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullLocalUse#lengthNull()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullLocalUse#lengthNull()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#lengthNull()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#lengthNull()I:0") "pitfall.PitNullLocalUse#lengthNull()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#lengthNull()I:0") (achates_tv_active% "active:pitfall.PitNullLocalUse#lengthNull()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#lengthNull()I:0") "pitfall.PitNullLocalUse#lengthNull()I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullLocalUse#lengthNull()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullLocalUse#loadNull()I"

achates_tv_active_leaf "active:pitfall.PitNullLocalUse#loadNull()I:0" ["pitfall.PitNullLocalUse#loadNull()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNull()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNull()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNull()I:0") "pitfall.PitNullLocalUse#loadNull()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullLocalUse#loadNull()I") (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNull()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNull()I:0") (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNull()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNull()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullLocalUse#loadNull()I" (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNull()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullLocalUse#loadNull()I" (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNull()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullLocalUse#loadNull()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullLocalUse#loadNull()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullLocalUse#loadNull()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNull()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNull()I:0") "pitfall.PitNullLocalUse#loadNull()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNull()I:0") (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNull()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNull()I:0") "pitfall.PitNullLocalUse#loadNull()I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullLocalUse#loadNull()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullLocalUse#loadNullByte()I"

achates_tv_active_leaf "active:pitfall.PitNullLocalUse#loadNullByte()I:0" ["pitfall.PitNullLocalUse#loadNullByte()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNullByte()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNullByte()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNullByte()I:0") "pitfall.PitNullLocalUse#loadNullByte()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullLocalUse#loadNullByte()I") (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNullByte()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNullByte()I:0") (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNullByte()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNullByte()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullLocalUse#loadNullByte()I" (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNullByte()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullLocalUse#loadNullByte()I" (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNullByte()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullLocalUse#loadNullByte()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullLocalUse#loadNullByte()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullLocalUse#loadNullByte()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNullByte()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNullByte()I:0") "pitfall.PitNullLocalUse#loadNullByte()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNullByte()I:0") (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNullByte()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNullByte()I:0") "pitfall.PitNullLocalUse#loadNullByte()I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullLocalUse#loadNullByte()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullLocalUse#loadNullLong(I)J"

achates_tv_active_leaf "active:pitfall.PitNullLocalUse#loadNullLong(I)J:0" ["pitfall.PitNullLocalUse#loadNullLong(I)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNullLong(I)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNullLong(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNullLong(I)J:0") "pitfall.PitNullLocalUse#loadNullLong(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullLocalUse#loadNullLong(I)J") (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNullLong(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNullLong(I)J:0") (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNullLong(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNullLong(I)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullLocalUse#loadNullLong(I)J" (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNullLong(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullLocalUse#loadNullLong(I)J" (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNullLong(I)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullLocalUse#loadNullLong(I)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullLocalUse#loadNullLong(I)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullLocalUse#loadNullLong(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNullLong(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNullLong(I)J:0") "pitfall.PitNullLocalUse#loadNullLong(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNullLong(I)J:0") (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNullLong(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#loadNullLong(I)J:0") "pitfall.PitNullLocalUse#loadNullLong(I)J"

achates_tv_words _root_.Ir.doc "pitfall.PitNullLocalUse#loadNullLong(I)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullLocalUse#renulled(I)I"

achates_tv_active_leaf "active:pitfall.PitNullLocalUse#renulled(I)I:0" ["pitfall.PitNullLocalUse#renulled(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullLocalUse#renulled(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullLocalUse#renulled(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullLocalUse#renulled(I)I:0") "pitfall.PitNullLocalUse#renulled(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullLocalUse#renulled(I)I") (achates_tv_active% "active:pitfall.PitNullLocalUse#renulled(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#renulled(I)I:0") (achates_tv_active% "active:pitfall.PitNullLocalUse#renulled(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#renulled(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullLocalUse#renulled(I)I" (achates_tv_active% "active:pitfall.PitNullLocalUse#renulled(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullLocalUse#renulled(I)I" (achates_tv_active% "active:pitfall.PitNullLocalUse#renulled(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullLocalUse#renulled(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullLocalUse#renulled(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullLocalUse#renulled(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#renulled(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#renulled(I)I:0") "pitfall.PitNullLocalUse#renulled(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#renulled(I)I:0") (achates_tv_active% "active:pitfall.PitNullLocalUse#renulled(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#renulled(I)I:0") "pitfall.PitNullLocalUse#renulled(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullLocalUse#renulled(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullLocalUse#storeNull(I)V"

achates_tv_active_leaf "active:pitfall.PitNullLocalUse#storeNull(I)V:0" ["pitfall.PitNullLocalUse#storeNull(I)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullLocalUse#storeNull(I)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullLocalUse#storeNull(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullLocalUse#storeNull(I)V:0") "pitfall.PitNullLocalUse#storeNull(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullLocalUse#storeNull(I)V") (achates_tv_active% "active:pitfall.PitNullLocalUse#storeNull(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#storeNull(I)V:0") (achates_tv_active% "active:pitfall.PitNullLocalUse#storeNull(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#storeNull(I)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullLocalUse#storeNull(I)V" (achates_tv_active% "active:pitfall.PitNullLocalUse#storeNull(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullLocalUse#storeNull(I)V" (achates_tv_active% "active:pitfall.PitNullLocalUse#storeNull(I)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullLocalUse#storeNull(I)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullLocalUse#storeNull(I)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullLocalUse#storeNull(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#storeNull(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#storeNull(I)V:0") "pitfall.PitNullLocalUse#storeNull(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#storeNull(I)V:0") (achates_tv_active% "active:pitfall.PitNullLocalUse#storeNull(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#storeNull(I)V:0") "pitfall.PitNullLocalUse#storeNull(I)V"

achates_tv_words _root_.Ir.doc "pitfall.PitNullLocalUse#storeNull(I)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNullLocalUse#writeThenNull([I)I"

achates_tv_active_leaf "active:pitfall.PitNullLocalUse#writeThenNull([I)I:0" ["pitfall.PitNullLocalUse#writeThenNull([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNullLocalUse#writeThenNull([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNullLocalUse#writeThenNull([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNullLocalUse#writeThenNull([I)I:0") "pitfall.PitNullLocalUse#writeThenNull([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNullLocalUse#writeThenNull([I)I") (achates_tv_active% "active:pitfall.PitNullLocalUse#writeThenNull([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#writeThenNull([I)I:0") (achates_tv_active% "active:pitfall.PitNullLocalUse#writeThenNull([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#writeThenNull([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNullLocalUse#writeThenNull([I)I" (achates_tv_active% "active:pitfall.PitNullLocalUse#writeThenNull([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNullLocalUse#writeThenNull([I)I" (achates_tv_active% "active:pitfall.PitNullLocalUse#writeThenNull([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNullLocalUse#writeThenNull([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNullLocalUse#writeThenNull([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNullLocalUse#writeThenNull([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#writeThenNull([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#writeThenNull([I)I:0") "pitfall.PitNullLocalUse#writeThenNull([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#writeThenNull([I)I:0") (achates_tv_active% "active:pitfall.PitNullLocalUse#writeThenNull([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNullLocalUse#writeThenNull([I)I:0") "pitfall.PitNullLocalUse#writeThenNull([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNullLocalUse#writeThenNull([I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitNullLocalUse.afterLoop.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitNullLocalUse.afterLoop.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitNullLocalUse.afterLoop.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullLocalUse#afterLoop(I)I" _root_.pitfall.PitNullLocalUse.afterLoop

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullLocalUse#copyThenUse(I)I" _root_.pitfall.PitNullLocalUse.copyThenUse

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullLocalUse#divideFirst(I)I" _root_.pitfall.PitNullLocalUse.divideFirst

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullLocalUse#fromParamThenNull([I)I" _root_.pitfall.PitNullLocalUse.fromParamThenNull

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullLocalUse#lengthNull()I" _root_.pitfall.PitNullLocalUse.lengthNull

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullLocalUse#loadNull()I" _root_.pitfall.PitNullLocalUse.loadNull

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullLocalUse#loadNullByte()I" _root_.pitfall.PitNullLocalUse.loadNullByte

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullLocalUse#loadNullLong(I)J" _root_.pitfall.PitNullLocalUse.loadNullLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullLocalUse#renulled(I)I" _root_.pitfall.PitNullLocalUse.renulled

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullLocalUse#storeNull(I)V" _root_.pitfall.PitNullLocalUse.storeNull

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNullLocalUse#writeThenNull([I)I" _root_.pitfall.PitNullLocalUse.writeThenNull

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUse#afterLoop(I)I" _root_.pitfall.PitNullLocalUse.afterLoop _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUse#afterLoop(I)I" _root_.pitfall.PitNullLocalUse.afterLoop _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullLocalUse#afterLoop(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitNullLocalUse.afterLoop.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullLocalUse#afterLoop(I)I" _root_.pitfall.PitNullLocalUse.afterLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUse#copyThenUse(I)I" _root_.pitfall.PitNullLocalUse.copyThenUse _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUse#copyThenUse(I)I" _root_.pitfall.PitNullLocalUse.copyThenUse _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullLocalUse#copyThenUse(I)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitNullLocalUse.copyThenUse.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullLocalUse#copyThenUse(I)I" _root_.pitfall.PitNullLocalUse.copyThenUse [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUse#divideFirst(I)I" _root_.pitfall.PitNullLocalUse.divideFirst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUse#divideFirst(I)I" _root_.pitfall.PitNullLocalUse.divideFirst _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullLocalUse#divideFirst(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.idiv,place.elem,place.local,stmt.assign,stmt.check.divisor,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitNullLocalUse.divideFirst.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullLocalUse#divideFirst(I)I" _root_.pitfall.PitNullLocalUse.divideFirst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUse#fromParamThenNull([I)I" _root_.pitfall.PitNullLocalUse.fromParamThenNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUse#fromParamThenNull([I)I" _root_.pitfall.PitNullLocalUse.fromParamThenNull _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullLocalUse#fromParamThenNull([I)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitNullLocalUse.fromParamThenNull.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullLocalUse#fromParamThenNull([I)I" _root_.pitfall.PitNullLocalUse.fromParamThenNull [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUse#lengthNull()I" _root_.pitfall.PitNullLocalUse.lengthNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUse#lengthNull()I" _root_.pitfall.PitNullLocalUse.lengthNull _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullLocalUse#lengthNull()I"
-- tv-kinds: expr.alen,expr.const,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitNullLocalUse.lengthNull.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullLocalUse#lengthNull()I" _root_.pitfall.PitNullLocalUse.lengthNull [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUse#loadNull()I" _root_.pitfall.PitNullLocalUse.loadNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUse#loadNull()I" _root_.pitfall.PitNullLocalUse.loadNull _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullLocalUse#loadNull()I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitNullLocalUse.loadNull.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullLocalUse#loadNull()I" _root_.pitfall.PitNullLocalUse.loadNull [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUse#loadNullByte()I" _root_.pitfall.PitNullLocalUse.loadNullByte _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUse#loadNullByte()I" _root_.pitfall.PitNullLocalUse.loadNullByte _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullLocalUse#loadNullByte()I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitNullLocalUse.loadNullByte.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullLocalUse#loadNullByte()I" _root_.pitfall.PitNullLocalUse.loadNullByte [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUse#loadNullLong(I)J" _root_.pitfall.PitNullLocalUse.loadNullLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUse#loadNullLong(I)J" _root_.pitfall.PitNullLocalUse.loadNullLong _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullLocalUse#loadNullLong(I)J"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem pitfall.PitNullLocalUse.loadNullLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullLocalUse#loadNullLong(I)J" _root_.pitfall.PitNullLocalUse.loadNullLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUse#renulled(I)I" _root_.pitfall.PitNullLocalUse.renulled _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUse#renulled(I)I" _root_.pitfall.PitNullLocalUse.renulled _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullLocalUse#renulled(I)I"
-- tv-kinds: expr.alen,expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitNullLocalUse.renulled.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullLocalUse#renulled(I)I" _root_.pitfall.PitNullLocalUse.renulled [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUse#storeNull(I)V" _root_.pitfall.PitNullLocalUse.storeNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUse#storeNull(I)V" _root_.pitfall.PitNullLocalUse.storeNull _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullLocalUse#storeNull(I)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr
-- tv-covered: yes
theorem pitfall.PitNullLocalUse.storeNull.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullLocalUse#storeNull(I)V" _root_.pitfall.PitNullLocalUse.storeNull [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUse#writeThenNull([I)I" _root_.pitfall.PitNullLocalUse.writeThenNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNullLocalUse#writeThenNull([I)I" _root_.pitfall.PitNullLocalUse.writeThenNull _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitNullLocalUse#writeThenNull([I)I"
-- tv-kinds: expr.alen,expr.const,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitNullLocalUse.writeThenNull.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNullLocalUse#writeThenNull([I)I" _root_.pitfall.PitNullLocalUse.writeThenNull [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
