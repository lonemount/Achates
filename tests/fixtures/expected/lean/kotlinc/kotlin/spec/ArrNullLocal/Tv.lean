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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNullLocalKt#fineAfterAssign(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNullLocalKt#indexAfterNull(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNullLocalKt#lengthNull()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNullLocalKt#loadNull()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNullLocalKt#loadNullBool()Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNullLocalKt#loadNullByte()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNullLocalKt#loadNullChar()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNullLocalKt#loadNullLong()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNullLocalKt#loadNullShort()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNullLocalKt#storeNull(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNullLocalKt#storeNullLong(J)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocalKt#fineAfterAssign(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocalKt#indexAfterNull(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocalKt#lengthNull()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocalKt#loadNull()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocalKt#loadNullBool()Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocalKt#loadNullByte()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocalKt#loadNullChar()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocalKt#loadNullLong()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocalKt#loadNullShort()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocalKt#storeNull(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocalKt#storeNullLong(J)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNullLocalKt#fineAfterAssign(I)I"

achates_tv_active_leaf "active:spec.ArrNullLocalKt#fineAfterAssign(I)I:0" ["spec.ArrNullLocalKt#fineAfterAssign(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNullLocalKt#fineAfterAssign(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNullLocalKt#fineAfterAssign(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNullLocalKt#fineAfterAssign(I)I:0") "spec.ArrNullLocalKt#fineAfterAssign(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNullLocalKt#fineAfterAssign(I)I") (achates_tv_active% "active:spec.ArrNullLocalKt#fineAfterAssign(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#fineAfterAssign(I)I:0") (achates_tv_active% "active:spec.ArrNullLocalKt#fineAfterAssign(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#fineAfterAssign(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNullLocalKt#fineAfterAssign(I)I" (achates_tv_active% "active:spec.ArrNullLocalKt#fineAfterAssign(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNullLocalKt#fineAfterAssign(I)I" (achates_tv_active% "active:spec.ArrNullLocalKt#fineAfterAssign(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNullLocalKt#fineAfterAssign(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNullLocalKt#fineAfterAssign(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNullLocalKt#fineAfterAssign(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#fineAfterAssign(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#fineAfterAssign(I)I:0") "spec.ArrNullLocalKt#fineAfterAssign(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#fineAfterAssign(I)I:0") (achates_tv_active% "active:spec.ArrNullLocalKt#fineAfterAssign(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#fineAfterAssign(I)I:0") "spec.ArrNullLocalKt#fineAfterAssign(I)I"

achates_tv_words _root_.Ir.doc "spec.ArrNullLocalKt#fineAfterAssign(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNullLocalKt#indexAfterNull(I)I"

achates_tv_active_leaf "active:spec.ArrNullLocalKt#indexAfterNull(I)I:0" ["spec.ArrNullLocalKt#indexAfterNull(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNullLocalKt#indexAfterNull(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNullLocalKt#indexAfterNull(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNullLocalKt#indexAfterNull(I)I:0") "spec.ArrNullLocalKt#indexAfterNull(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNullLocalKt#indexAfterNull(I)I") (achates_tv_active% "active:spec.ArrNullLocalKt#indexAfterNull(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#indexAfterNull(I)I:0") (achates_tv_active% "active:spec.ArrNullLocalKt#indexAfterNull(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#indexAfterNull(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNullLocalKt#indexAfterNull(I)I" (achates_tv_active% "active:spec.ArrNullLocalKt#indexAfterNull(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNullLocalKt#indexAfterNull(I)I" (achates_tv_active% "active:spec.ArrNullLocalKt#indexAfterNull(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNullLocalKt#indexAfterNull(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNullLocalKt#indexAfterNull(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNullLocalKt#indexAfterNull(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#indexAfterNull(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#indexAfterNull(I)I:0") "spec.ArrNullLocalKt#indexAfterNull(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#indexAfterNull(I)I:0") (achates_tv_active% "active:spec.ArrNullLocalKt#indexAfterNull(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#indexAfterNull(I)I:0") "spec.ArrNullLocalKt#indexAfterNull(I)I"

achates_tv_words _root_.Ir.doc "spec.ArrNullLocalKt#indexAfterNull(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNullLocalKt#lengthNull()I"

achates_tv_active_leaf "active:spec.ArrNullLocalKt#lengthNull()I:0" ["spec.ArrNullLocalKt#lengthNull()I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNullLocalKt#lengthNull()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNullLocalKt#lengthNull()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNullLocalKt#lengthNull()I:0") "spec.ArrNullLocalKt#lengthNull()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNullLocalKt#lengthNull()I") (achates_tv_active% "active:spec.ArrNullLocalKt#lengthNull()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#lengthNull()I:0") (achates_tv_active% "active:spec.ArrNullLocalKt#lengthNull()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#lengthNull()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNullLocalKt#lengthNull()I" (achates_tv_active% "active:spec.ArrNullLocalKt#lengthNull()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNullLocalKt#lengthNull()I" (achates_tv_active% "active:spec.ArrNullLocalKt#lengthNull()I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNullLocalKt#lengthNull()I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNullLocalKt#lengthNull()I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNullLocalKt#lengthNull()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#lengthNull()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#lengthNull()I:0") "spec.ArrNullLocalKt#lengthNull()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#lengthNull()I:0") (achates_tv_active% "active:spec.ArrNullLocalKt#lengthNull()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#lengthNull()I:0") "spec.ArrNullLocalKt#lengthNull()I"

achates_tv_words _root_.Ir.doc "spec.ArrNullLocalKt#lengthNull()I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNullLocalKt#loadNull()I"

achates_tv_active_leaf "active:spec.ArrNullLocalKt#loadNull()I:0" ["spec.ArrNullLocalKt#loadNull()I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNullLocalKt#loadNull()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNullLocalKt#loadNull()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNullLocalKt#loadNull()I:0") "spec.ArrNullLocalKt#loadNull()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNullLocalKt#loadNull()I") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNull()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNull()I:0") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNull()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNull()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNullLocalKt#loadNull()I" (achates_tv_active% "active:spec.ArrNullLocalKt#loadNull()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNullLocalKt#loadNull()I" (achates_tv_active% "active:spec.ArrNullLocalKt#loadNull()I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNullLocalKt#loadNull()I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNullLocalKt#loadNull()I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNullLocalKt#loadNull()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNull()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNull()I:0") "spec.ArrNullLocalKt#loadNull()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNull()I:0") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNull()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNull()I:0") "spec.ArrNullLocalKt#loadNull()I"

achates_tv_words _root_.Ir.doc "spec.ArrNullLocalKt#loadNull()I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNullLocalKt#loadNullBool()Z"

achates_tv_active_leaf "active:spec.ArrNullLocalKt#loadNullBool()Z:0" ["spec.ArrNullLocalKt#loadNullBool()Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullBool()Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullBool()Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullBool()Z:0") "spec.ArrNullLocalKt#loadNullBool()Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNullLocalKt#loadNullBool()Z") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullBool()Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullBool()Z:0") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullBool()Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullBool()Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNullLocalKt#loadNullBool()Z" (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullBool()Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNullLocalKt#loadNullBool()Z" (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullBool()Z:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNullLocalKt#loadNullBool()Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNullLocalKt#loadNullBool()Z"

achates_tv_route_record _root_.Ir.doc "spec.ArrNullLocalKt#loadNullBool()Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullBool()Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullBool()Z:0") "spec.ArrNullLocalKt#loadNullBool()Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullBool()Z:0") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullBool()Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullBool()Z:0") "spec.ArrNullLocalKt#loadNullBool()Z"

achates_tv_words _root_.Ir.doc "spec.ArrNullLocalKt#loadNullBool()Z"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNullLocalKt#loadNullByte()I"

achates_tv_active_leaf "active:spec.ArrNullLocalKt#loadNullByte()I:0" ["spec.ArrNullLocalKt#loadNullByte()I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullByte()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullByte()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullByte()I:0") "spec.ArrNullLocalKt#loadNullByte()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNullLocalKt#loadNullByte()I") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullByte()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullByte()I:0") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullByte()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullByte()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNullLocalKt#loadNullByte()I" (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullByte()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNullLocalKt#loadNullByte()I" (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullByte()I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNullLocalKt#loadNullByte()I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNullLocalKt#loadNullByte()I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNullLocalKt#loadNullByte()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullByte()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullByte()I:0") "spec.ArrNullLocalKt#loadNullByte()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullByte()I:0") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullByte()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullByte()I:0") "spec.ArrNullLocalKt#loadNullByte()I"

achates_tv_words _root_.Ir.doc "spec.ArrNullLocalKt#loadNullByte()I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNullLocalKt#loadNullChar()I"

achates_tv_active_leaf "active:spec.ArrNullLocalKt#loadNullChar()I:0" ["spec.ArrNullLocalKt#loadNullChar()I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullChar()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullChar()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullChar()I:0") "spec.ArrNullLocalKt#loadNullChar()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNullLocalKt#loadNullChar()I") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullChar()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullChar()I:0") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullChar()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullChar()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNullLocalKt#loadNullChar()I" (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullChar()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNullLocalKt#loadNullChar()I" (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullChar()I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNullLocalKt#loadNullChar()I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNullLocalKt#loadNullChar()I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNullLocalKt#loadNullChar()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullChar()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullChar()I:0") "spec.ArrNullLocalKt#loadNullChar()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullChar()I:0") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullChar()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullChar()I:0") "spec.ArrNullLocalKt#loadNullChar()I"

achates_tv_words _root_.Ir.doc "spec.ArrNullLocalKt#loadNullChar()I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNullLocalKt#loadNullLong()J"

achates_tv_active_leaf "active:spec.ArrNullLocalKt#loadNullLong()J:0" ["spec.ArrNullLocalKt#loadNullLong()J"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullLong()J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullLong()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullLong()J:0") "spec.ArrNullLocalKt#loadNullLong()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNullLocalKt#loadNullLong()J") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullLong()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullLong()J:0") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullLong()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullLong()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNullLocalKt#loadNullLong()J" (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullLong()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNullLocalKt#loadNullLong()J" (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullLong()J:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNullLocalKt#loadNullLong()J"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNullLocalKt#loadNullLong()J"

achates_tv_route_record _root_.Ir.doc "spec.ArrNullLocalKt#loadNullLong()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullLong()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullLong()J:0") "spec.ArrNullLocalKt#loadNullLong()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullLong()J:0") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullLong()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullLong()J:0") "spec.ArrNullLocalKt#loadNullLong()J"

achates_tv_words _root_.Ir.doc "spec.ArrNullLocalKt#loadNullLong()J"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNullLocalKt#loadNullShort()I"

achates_tv_active_leaf "active:spec.ArrNullLocalKt#loadNullShort()I:0" ["spec.ArrNullLocalKt#loadNullShort()I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullShort()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullShort()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullShort()I:0") "spec.ArrNullLocalKt#loadNullShort()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNullLocalKt#loadNullShort()I") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullShort()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullShort()I:0") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullShort()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullShort()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNullLocalKt#loadNullShort()I" (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullShort()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNullLocalKt#loadNullShort()I" (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullShort()I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNullLocalKt#loadNullShort()I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNullLocalKt#loadNullShort()I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNullLocalKt#loadNullShort()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullShort()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullShort()I:0") "spec.ArrNullLocalKt#loadNullShort()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullShort()I:0") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullShort()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#loadNullShort()I:0") "spec.ArrNullLocalKt#loadNullShort()I"

achates_tv_words _root_.Ir.doc "spec.ArrNullLocalKt#loadNullShort()I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNullLocalKt#storeNull(I)V"

achates_tv_active_leaf "active:spec.ArrNullLocalKt#storeNull(I)V:0" ["spec.ArrNullLocalKt#storeNull(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNullLocalKt#storeNull(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNullLocalKt#storeNull(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNullLocalKt#storeNull(I)V:0") "spec.ArrNullLocalKt#storeNull(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNullLocalKt#storeNull(I)V") (achates_tv_active% "active:spec.ArrNullLocalKt#storeNull(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#storeNull(I)V:0") (achates_tv_active% "active:spec.ArrNullLocalKt#storeNull(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#storeNull(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNullLocalKt#storeNull(I)V" (achates_tv_active% "active:spec.ArrNullLocalKt#storeNull(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNullLocalKt#storeNull(I)V" (achates_tv_active% "active:spec.ArrNullLocalKt#storeNull(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNullLocalKt#storeNull(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNullLocalKt#storeNull(I)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrNullLocalKt#storeNull(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#storeNull(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#storeNull(I)V:0") "spec.ArrNullLocalKt#storeNull(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#storeNull(I)V:0") (achates_tv_active% "active:spec.ArrNullLocalKt#storeNull(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#storeNull(I)V:0") "spec.ArrNullLocalKt#storeNull(I)V"

achates_tv_words _root_.Ir.doc "spec.ArrNullLocalKt#storeNull(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNullLocalKt#storeNullLong(J)V"

achates_tv_active_leaf "active:spec.ArrNullLocalKt#storeNullLong(J)V:0" ["spec.ArrNullLocalKt#storeNullLong(J)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNullLocalKt#storeNullLong(J)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNullLocalKt#storeNullLong(J)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNullLocalKt#storeNullLong(J)V:0") "spec.ArrNullLocalKt#storeNullLong(J)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNullLocalKt#storeNullLong(J)V") (achates_tv_active% "active:spec.ArrNullLocalKt#storeNullLong(J)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#storeNullLong(J)V:0") (achates_tv_active% "active:spec.ArrNullLocalKt#storeNullLong(J)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#storeNullLong(J)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNullLocalKt#storeNullLong(J)V" (achates_tv_active% "active:spec.ArrNullLocalKt#storeNullLong(J)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNullLocalKt#storeNullLong(J)V" (achates_tv_active% "active:spec.ArrNullLocalKt#storeNullLong(J)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNullLocalKt#storeNullLong(J)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNullLocalKt#storeNullLong(J)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrNullLocalKt#storeNullLong(J)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#storeNullLong(J)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#storeNullLong(J)V:0") "spec.ArrNullLocalKt#storeNullLong(J)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#storeNullLong(J)V:0") (achates_tv_active% "active:spec.ArrNullLocalKt#storeNullLong(J)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocalKt#storeNullLong(J)V:0") "spec.ArrNullLocalKt#storeNullLong(J)V"

achates_tv_words _root_.Ir.doc "spec.ArrNullLocalKt#storeNullLong(J)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNullLocalKt#fineAfterAssign(I)I" _root_.spec.ArrNullLocalKt.fineAfterAssign

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNullLocalKt#indexAfterNull(I)I" _root_.spec.ArrNullLocalKt.indexAfterNull

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNullLocalKt#lengthNull()I" _root_.spec.ArrNullLocalKt.lengthNull

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNullLocalKt#loadNull()I" _root_.spec.ArrNullLocalKt.loadNull

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNullLocalKt#loadNullBool()Z" _root_.spec.ArrNullLocalKt.loadNullBool

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNullLocalKt#loadNullByte()I" _root_.spec.ArrNullLocalKt.loadNullByte

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNullLocalKt#loadNullChar()I" _root_.spec.ArrNullLocalKt.loadNullChar

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNullLocalKt#loadNullLong()J" _root_.spec.ArrNullLocalKt.loadNullLong

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNullLocalKt#loadNullShort()I" _root_.spec.ArrNullLocalKt.loadNullShort

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNullLocalKt#storeNull(I)V" _root_.spec.ArrNullLocalKt.storeNull

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNullLocalKt#storeNullLong(J)V" _root_.spec.ArrNullLocalKt.storeNullLong

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocalKt#fineAfterAssign(I)I" _root_.spec.ArrNullLocalKt.fineAfterAssign _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocalKt#fineAfterAssign(I)I" _root_.spec.ArrNullLocalKt.fineAfterAssign _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNullLocalKt#fineAfterAssign(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,expr.newarray,op.iand,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrNullLocalKt.fineAfterAssign.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNullLocalKt#fineAfterAssign(I)I" _root_.spec.ArrNullLocalKt.fineAfterAssign [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocalKt#indexAfterNull(I)I" _root_.spec.ArrNullLocalKt.indexAfterNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocalKt#indexAfterNull(I)I" _root_.spec.ArrNullLocalKt.indexAfterNull _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNullLocalKt#indexAfterNull(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrNullLocalKt.indexAfterNull.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNullLocalKt#indexAfterNull(I)I" _root_.spec.ArrNullLocalKt.indexAfterNull [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocalKt#lengthNull()I" _root_.spec.ArrNullLocalKt.lengthNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocalKt#lengthNull()I" _root_.spec.ArrNullLocalKt.lengthNull _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNullLocalKt#lengthNull()I"
-- tv-kinds: expr.alen,expr.const,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrNullLocalKt.lengthNull.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNullLocalKt#lengthNull()I" _root_.spec.ArrNullLocalKt.lengthNull [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocalKt#loadNull()I" _root_.spec.ArrNullLocalKt.loadNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocalKt#loadNull()I" _root_.spec.ArrNullLocalKt.loadNull _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNullLocalKt#loadNull()I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrNullLocalKt.loadNull.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNullLocalKt#loadNull()I" _root_.spec.ArrNullLocalKt.loadNull [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocalKt#loadNullBool()Z" _root_.spec.ArrNullLocalKt.loadNullBool _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocalKt#loadNullBool()Z" _root_.spec.ArrNullLocalKt.loadNullBool _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNullLocalKt#loadNullBool()Z"
-- tv-kinds: expr.const,expr.conv,expr.load,op.toBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.Z,type.arr
-- tv-covered: yes
theorem spec.ArrNullLocalKt.loadNullBool.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNullLocalKt#loadNullBool()Z" _root_.spec.ArrNullLocalKt.loadNullBool [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocalKt#loadNullByte()I" _root_.spec.ArrNullLocalKt.loadNullByte _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocalKt#loadNullByte()I" _root_.spec.ArrNullLocalKt.loadNullByte _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNullLocalKt#loadNullByte()I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrNullLocalKt.loadNullByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNullLocalKt#loadNullByte()I" _root_.spec.ArrNullLocalKt.loadNullByte [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocalKt#loadNullChar()I" _root_.spec.ArrNullLocalKt.loadNullChar _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocalKt#loadNullChar()I" _root_.spec.ArrNullLocalKt.loadNullChar _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNullLocalKt#loadNullChar()I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.C,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrNullLocalKt.loadNullChar.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNullLocalKt#loadNullChar()I" _root_.spec.ArrNullLocalKt.loadNullChar [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocalKt#loadNullLong()J" _root_.spec.ArrNullLocalKt.loadNullLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocalKt#loadNullLong()J" _root_.spec.ArrNullLocalKt.loadNullLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNullLocalKt#loadNullLong()J"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.ArrNullLocalKt.loadNullLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNullLocalKt#loadNullLong()J" _root_.spec.ArrNullLocalKt.loadNullLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocalKt#loadNullShort()I" _root_.spec.ArrNullLocalKt.loadNullShort _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocalKt#loadNullShort()I" _root_.spec.ArrNullLocalKt.loadNullShort _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNullLocalKt#loadNullShort()I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.S,type.arr
-- tv-covered: yes
theorem spec.ArrNullLocalKt.loadNullShort.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNullLocalKt#loadNullShort()I" _root_.spec.ArrNullLocalKt.loadNullShort [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocalKt#storeNull(I)V" _root_.spec.ArrNullLocalKt.storeNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocalKt#storeNull(I)V" _root_.spec.ArrNullLocalKt.storeNull _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNullLocalKt#storeNull(I)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr
-- tv-covered: yes
theorem spec.ArrNullLocalKt.storeNull.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNullLocalKt#storeNull(I)V" _root_.spec.ArrNullLocalKt.storeNull [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocalKt#storeNullLong(J)V" _root_.spec.ArrNullLocalKt.storeNullLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocalKt#storeNullLong(J)V" _root_.spec.ArrNullLocalKt.storeNullLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNullLocalKt#storeNullLong(J)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.V,type.arr
-- tv-covered: yes
theorem spec.ArrNullLocalKt.storeNullLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNullLocalKt#storeNullLong(J)V" _root_.spec.ArrNullLocalKt.storeNullLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
