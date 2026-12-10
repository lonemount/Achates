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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNullLocal#fineAfterAssign(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNullLocal#indexAfterNull(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNullLocal#lengthNull()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNullLocal#loadNull()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNullLocal#loadNullBool()Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNullLocal#loadNullByte()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNullLocal#loadNullChar()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNullLocal#loadNullLong()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNullLocal#loadNullShort()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNullLocal#storeNull(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNullLocal#storeNullLong(J)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocal#fineAfterAssign(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocal#indexAfterNull(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocal#lengthNull()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocal#loadNull()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocal#loadNullBool()Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocal#loadNullByte()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocal#loadNullChar()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocal#loadNullLong()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocal#loadNullShort()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocal#storeNull(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocal#storeNullLong(J)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNullLocal#fineAfterAssign(I)I"

achates_tv_active_leaf "active:spec.ArrNullLocal#fineAfterAssign(I)I:0" ["spec.ArrNullLocal#fineAfterAssign(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNullLocal#fineAfterAssign(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNullLocal#fineAfterAssign(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNullLocal#fineAfterAssign(I)I:0") "spec.ArrNullLocal#fineAfterAssign(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNullLocal#fineAfterAssign(I)I") (achates_tv_active% "active:spec.ArrNullLocal#fineAfterAssign(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#fineAfterAssign(I)I:0") (achates_tv_active% "active:spec.ArrNullLocal#fineAfterAssign(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#fineAfterAssign(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNullLocal#fineAfterAssign(I)I" (achates_tv_active% "active:spec.ArrNullLocal#fineAfterAssign(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNullLocal#fineAfterAssign(I)I" (achates_tv_active% "active:spec.ArrNullLocal#fineAfterAssign(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNullLocal#fineAfterAssign(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNullLocal#fineAfterAssign(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNullLocal#fineAfterAssign(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#fineAfterAssign(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#fineAfterAssign(I)I:0") "spec.ArrNullLocal#fineAfterAssign(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#fineAfterAssign(I)I:0") (achates_tv_active% "active:spec.ArrNullLocal#fineAfterAssign(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#fineAfterAssign(I)I:0") "spec.ArrNullLocal#fineAfterAssign(I)I"

achates_tv_words _root_.Ir.doc "spec.ArrNullLocal#fineAfterAssign(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNullLocal#indexAfterNull(I)I"

achates_tv_active_leaf "active:spec.ArrNullLocal#indexAfterNull(I)I:0" ["spec.ArrNullLocal#indexAfterNull(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNullLocal#indexAfterNull(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNullLocal#indexAfterNull(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNullLocal#indexAfterNull(I)I:0") "spec.ArrNullLocal#indexAfterNull(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNullLocal#indexAfterNull(I)I") (achates_tv_active% "active:spec.ArrNullLocal#indexAfterNull(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#indexAfterNull(I)I:0") (achates_tv_active% "active:spec.ArrNullLocal#indexAfterNull(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#indexAfterNull(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNullLocal#indexAfterNull(I)I" (achates_tv_active% "active:spec.ArrNullLocal#indexAfterNull(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNullLocal#indexAfterNull(I)I" (achates_tv_active% "active:spec.ArrNullLocal#indexAfterNull(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNullLocal#indexAfterNull(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNullLocal#indexAfterNull(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNullLocal#indexAfterNull(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#indexAfterNull(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#indexAfterNull(I)I:0") "spec.ArrNullLocal#indexAfterNull(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#indexAfterNull(I)I:0") (achates_tv_active% "active:spec.ArrNullLocal#indexAfterNull(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#indexAfterNull(I)I:0") "spec.ArrNullLocal#indexAfterNull(I)I"

achates_tv_words _root_.Ir.doc "spec.ArrNullLocal#indexAfterNull(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNullLocal#lengthNull()I"

achates_tv_active_leaf "active:spec.ArrNullLocal#lengthNull()I:0" ["spec.ArrNullLocal#lengthNull()I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNullLocal#lengthNull()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNullLocal#lengthNull()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNullLocal#lengthNull()I:0") "spec.ArrNullLocal#lengthNull()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNullLocal#lengthNull()I") (achates_tv_active% "active:spec.ArrNullLocal#lengthNull()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#lengthNull()I:0") (achates_tv_active% "active:spec.ArrNullLocal#lengthNull()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#lengthNull()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNullLocal#lengthNull()I" (achates_tv_active% "active:spec.ArrNullLocal#lengthNull()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNullLocal#lengthNull()I" (achates_tv_active% "active:spec.ArrNullLocal#lengthNull()I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNullLocal#lengthNull()I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNullLocal#lengthNull()I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNullLocal#lengthNull()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#lengthNull()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#lengthNull()I:0") "spec.ArrNullLocal#lengthNull()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#lengthNull()I:0") (achates_tv_active% "active:spec.ArrNullLocal#lengthNull()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#lengthNull()I:0") "spec.ArrNullLocal#lengthNull()I"

achates_tv_words _root_.Ir.doc "spec.ArrNullLocal#lengthNull()I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNullLocal#loadNull()I"

achates_tv_active_leaf "active:spec.ArrNullLocal#loadNull()I:0" ["spec.ArrNullLocal#loadNull()I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNullLocal#loadNull()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNullLocal#loadNull()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNullLocal#loadNull()I:0") "spec.ArrNullLocal#loadNull()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNullLocal#loadNull()I") (achates_tv_active% "active:spec.ArrNullLocal#loadNull()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#loadNull()I:0") (achates_tv_active% "active:spec.ArrNullLocal#loadNull()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#loadNull()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNullLocal#loadNull()I" (achates_tv_active% "active:spec.ArrNullLocal#loadNull()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNullLocal#loadNull()I" (achates_tv_active% "active:spec.ArrNullLocal#loadNull()I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNullLocal#loadNull()I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNullLocal#loadNull()I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNullLocal#loadNull()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#loadNull()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#loadNull()I:0") "spec.ArrNullLocal#loadNull()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#loadNull()I:0") (achates_tv_active% "active:spec.ArrNullLocal#loadNull()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#loadNull()I:0") "spec.ArrNullLocal#loadNull()I"

achates_tv_words _root_.Ir.doc "spec.ArrNullLocal#loadNull()I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNullLocal#loadNullBool()Z"

achates_tv_active_leaf "active:spec.ArrNullLocal#loadNullBool()Z:0" ["spec.ArrNullLocal#loadNullBool()Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNullLocal#loadNullBool()Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNullLocal#loadNullBool()Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNullLocal#loadNullBool()Z:0") "spec.ArrNullLocal#loadNullBool()Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNullLocal#loadNullBool()Z") (achates_tv_active% "active:spec.ArrNullLocal#loadNullBool()Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#loadNullBool()Z:0") (achates_tv_active% "active:spec.ArrNullLocal#loadNullBool()Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#loadNullBool()Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNullLocal#loadNullBool()Z" (achates_tv_active% "active:spec.ArrNullLocal#loadNullBool()Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNullLocal#loadNullBool()Z" (achates_tv_active% "active:spec.ArrNullLocal#loadNullBool()Z:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNullLocal#loadNullBool()Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNullLocal#loadNullBool()Z"

achates_tv_route_record _root_.Ir.doc "spec.ArrNullLocal#loadNullBool()Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#loadNullBool()Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#loadNullBool()Z:0") "spec.ArrNullLocal#loadNullBool()Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#loadNullBool()Z:0") (achates_tv_active% "active:spec.ArrNullLocal#loadNullBool()Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#loadNullBool()Z:0") "spec.ArrNullLocal#loadNullBool()Z"

achates_tv_words _root_.Ir.doc "spec.ArrNullLocal#loadNullBool()Z"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNullLocal#loadNullByte()I"

achates_tv_active_leaf "active:spec.ArrNullLocal#loadNullByte()I:0" ["spec.ArrNullLocal#loadNullByte()I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNullLocal#loadNullByte()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNullLocal#loadNullByte()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNullLocal#loadNullByte()I:0") "spec.ArrNullLocal#loadNullByte()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNullLocal#loadNullByte()I") (achates_tv_active% "active:spec.ArrNullLocal#loadNullByte()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#loadNullByte()I:0") (achates_tv_active% "active:spec.ArrNullLocal#loadNullByte()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#loadNullByte()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNullLocal#loadNullByte()I" (achates_tv_active% "active:spec.ArrNullLocal#loadNullByte()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNullLocal#loadNullByte()I" (achates_tv_active% "active:spec.ArrNullLocal#loadNullByte()I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNullLocal#loadNullByte()I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNullLocal#loadNullByte()I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNullLocal#loadNullByte()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#loadNullByte()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#loadNullByte()I:0") "spec.ArrNullLocal#loadNullByte()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#loadNullByte()I:0") (achates_tv_active% "active:spec.ArrNullLocal#loadNullByte()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#loadNullByte()I:0") "spec.ArrNullLocal#loadNullByte()I"

achates_tv_words _root_.Ir.doc "spec.ArrNullLocal#loadNullByte()I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNullLocal#loadNullChar()I"

achates_tv_active_leaf "active:spec.ArrNullLocal#loadNullChar()I:0" ["spec.ArrNullLocal#loadNullChar()I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNullLocal#loadNullChar()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNullLocal#loadNullChar()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNullLocal#loadNullChar()I:0") "spec.ArrNullLocal#loadNullChar()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNullLocal#loadNullChar()I") (achates_tv_active% "active:spec.ArrNullLocal#loadNullChar()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#loadNullChar()I:0") (achates_tv_active% "active:spec.ArrNullLocal#loadNullChar()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#loadNullChar()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNullLocal#loadNullChar()I" (achates_tv_active% "active:spec.ArrNullLocal#loadNullChar()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNullLocal#loadNullChar()I" (achates_tv_active% "active:spec.ArrNullLocal#loadNullChar()I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNullLocal#loadNullChar()I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNullLocal#loadNullChar()I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNullLocal#loadNullChar()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#loadNullChar()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#loadNullChar()I:0") "spec.ArrNullLocal#loadNullChar()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#loadNullChar()I:0") (achates_tv_active% "active:spec.ArrNullLocal#loadNullChar()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#loadNullChar()I:0") "spec.ArrNullLocal#loadNullChar()I"

achates_tv_words _root_.Ir.doc "spec.ArrNullLocal#loadNullChar()I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNullLocal#loadNullLong()J"

achates_tv_active_leaf "active:spec.ArrNullLocal#loadNullLong()J:0" ["spec.ArrNullLocal#loadNullLong()J"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNullLocal#loadNullLong()J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNullLocal#loadNullLong()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNullLocal#loadNullLong()J:0") "spec.ArrNullLocal#loadNullLong()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNullLocal#loadNullLong()J") (achates_tv_active% "active:spec.ArrNullLocal#loadNullLong()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#loadNullLong()J:0") (achates_tv_active% "active:spec.ArrNullLocal#loadNullLong()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#loadNullLong()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNullLocal#loadNullLong()J" (achates_tv_active% "active:spec.ArrNullLocal#loadNullLong()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNullLocal#loadNullLong()J" (achates_tv_active% "active:spec.ArrNullLocal#loadNullLong()J:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNullLocal#loadNullLong()J"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNullLocal#loadNullLong()J"

achates_tv_route_record _root_.Ir.doc "spec.ArrNullLocal#loadNullLong()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#loadNullLong()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#loadNullLong()J:0") "spec.ArrNullLocal#loadNullLong()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#loadNullLong()J:0") (achates_tv_active% "active:spec.ArrNullLocal#loadNullLong()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#loadNullLong()J:0") "spec.ArrNullLocal#loadNullLong()J"

achates_tv_words _root_.Ir.doc "spec.ArrNullLocal#loadNullLong()J"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNullLocal#loadNullShort()I"

achates_tv_active_leaf "active:spec.ArrNullLocal#loadNullShort()I:0" ["spec.ArrNullLocal#loadNullShort()I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNullLocal#loadNullShort()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNullLocal#loadNullShort()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNullLocal#loadNullShort()I:0") "spec.ArrNullLocal#loadNullShort()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNullLocal#loadNullShort()I") (achates_tv_active% "active:spec.ArrNullLocal#loadNullShort()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#loadNullShort()I:0") (achates_tv_active% "active:spec.ArrNullLocal#loadNullShort()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#loadNullShort()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNullLocal#loadNullShort()I" (achates_tv_active% "active:spec.ArrNullLocal#loadNullShort()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNullLocal#loadNullShort()I" (achates_tv_active% "active:spec.ArrNullLocal#loadNullShort()I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNullLocal#loadNullShort()I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNullLocal#loadNullShort()I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNullLocal#loadNullShort()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#loadNullShort()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#loadNullShort()I:0") "spec.ArrNullLocal#loadNullShort()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#loadNullShort()I:0") (achates_tv_active% "active:spec.ArrNullLocal#loadNullShort()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#loadNullShort()I:0") "spec.ArrNullLocal#loadNullShort()I"

achates_tv_words _root_.Ir.doc "spec.ArrNullLocal#loadNullShort()I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNullLocal#storeNull(I)V"

achates_tv_active_leaf "active:spec.ArrNullLocal#storeNull(I)V:0" ["spec.ArrNullLocal#storeNull(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNullLocal#storeNull(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNullLocal#storeNull(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNullLocal#storeNull(I)V:0") "spec.ArrNullLocal#storeNull(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNullLocal#storeNull(I)V") (achates_tv_active% "active:spec.ArrNullLocal#storeNull(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#storeNull(I)V:0") (achates_tv_active% "active:spec.ArrNullLocal#storeNull(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#storeNull(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNullLocal#storeNull(I)V" (achates_tv_active% "active:spec.ArrNullLocal#storeNull(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNullLocal#storeNull(I)V" (achates_tv_active% "active:spec.ArrNullLocal#storeNull(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNullLocal#storeNull(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNullLocal#storeNull(I)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrNullLocal#storeNull(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#storeNull(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#storeNull(I)V:0") "spec.ArrNullLocal#storeNull(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#storeNull(I)V:0") (achates_tv_active% "active:spec.ArrNullLocal#storeNull(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#storeNull(I)V:0") "spec.ArrNullLocal#storeNull(I)V"

achates_tv_words _root_.Ir.doc "spec.ArrNullLocal#storeNull(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNullLocal#storeNullLong(J)V"

achates_tv_active_leaf "active:spec.ArrNullLocal#storeNullLong(J)V:0" ["spec.ArrNullLocal#storeNullLong(J)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNullLocal#storeNullLong(J)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNullLocal#storeNullLong(J)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNullLocal#storeNullLong(J)V:0") "spec.ArrNullLocal#storeNullLong(J)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNullLocal#storeNullLong(J)V") (achates_tv_active% "active:spec.ArrNullLocal#storeNullLong(J)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#storeNullLong(J)V:0") (achates_tv_active% "active:spec.ArrNullLocal#storeNullLong(J)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#storeNullLong(J)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNullLocal#storeNullLong(J)V" (achates_tv_active% "active:spec.ArrNullLocal#storeNullLong(J)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNullLocal#storeNullLong(J)V" (achates_tv_active% "active:spec.ArrNullLocal#storeNullLong(J)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNullLocal#storeNullLong(J)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNullLocal#storeNullLong(J)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrNullLocal#storeNullLong(J)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#storeNullLong(J)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#storeNullLong(J)V:0") "spec.ArrNullLocal#storeNullLong(J)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#storeNullLong(J)V:0") (achates_tv_active% "active:spec.ArrNullLocal#storeNullLong(J)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNullLocal#storeNullLong(J)V:0") "spec.ArrNullLocal#storeNullLong(J)V"

achates_tv_words _root_.Ir.doc "spec.ArrNullLocal#storeNullLong(J)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNullLocal#fineAfterAssign(I)I" _root_.spec.ArrNullLocal.fineAfterAssign

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNullLocal#indexAfterNull(I)I" _root_.spec.ArrNullLocal.indexAfterNull

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNullLocal#lengthNull()I" _root_.spec.ArrNullLocal.lengthNull

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNullLocal#loadNull()I" _root_.spec.ArrNullLocal.loadNull

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNullLocal#loadNullBool()Z" _root_.spec.ArrNullLocal.loadNullBool

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNullLocal#loadNullByte()I" _root_.spec.ArrNullLocal.loadNullByte

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNullLocal#loadNullChar()I" _root_.spec.ArrNullLocal.loadNullChar

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNullLocal#loadNullLong()J" _root_.spec.ArrNullLocal.loadNullLong

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNullLocal#loadNullShort()I" _root_.spec.ArrNullLocal.loadNullShort

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNullLocal#storeNull(I)V" _root_.spec.ArrNullLocal.storeNull

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNullLocal#storeNullLong(J)V" _root_.spec.ArrNullLocal.storeNullLong

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocal#fineAfterAssign(I)I" _root_.spec.ArrNullLocal.fineAfterAssign _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocal#fineAfterAssign(I)I" _root_.spec.ArrNullLocal.fineAfterAssign _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNullLocal#fineAfterAssign(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,expr.newarray,op.iand,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrNullLocal.fineAfterAssign.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNullLocal#fineAfterAssign(I)I" _root_.spec.ArrNullLocal.fineAfterAssign [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocal#indexAfterNull(I)I" _root_.spec.ArrNullLocal.indexAfterNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocal#indexAfterNull(I)I" _root_.spec.ArrNullLocal.indexAfterNull _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNullLocal#indexAfterNull(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrNullLocal.indexAfterNull.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNullLocal#indexAfterNull(I)I" _root_.spec.ArrNullLocal.indexAfterNull [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocal#lengthNull()I" _root_.spec.ArrNullLocal.lengthNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocal#lengthNull()I" _root_.spec.ArrNullLocal.lengthNull _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNullLocal#lengthNull()I"
-- tv-kinds: expr.alen,expr.const,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrNullLocal.lengthNull.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNullLocal#lengthNull()I" _root_.spec.ArrNullLocal.lengthNull [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocal#loadNull()I" _root_.spec.ArrNullLocal.loadNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocal#loadNull()I" _root_.spec.ArrNullLocal.loadNull _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNullLocal#loadNull()I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrNullLocal.loadNull.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNullLocal#loadNull()I" _root_.spec.ArrNullLocal.loadNull [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocal#loadNullBool()Z" _root_.spec.ArrNullLocal.loadNullBool _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocal#loadNullBool()Z" _root_.spec.ArrNullLocal.loadNullBool _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNullLocal#loadNullBool()Z"
-- tv-kinds: expr.const,expr.conv,expr.load,op.toBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.Z,type.arr
-- tv-covered: yes
theorem spec.ArrNullLocal.loadNullBool.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNullLocal#loadNullBool()Z" _root_.spec.ArrNullLocal.loadNullBool [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocal#loadNullByte()I" _root_.spec.ArrNullLocal.loadNullByte _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocal#loadNullByte()I" _root_.spec.ArrNullLocal.loadNullByte _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNullLocal#loadNullByte()I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrNullLocal.loadNullByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNullLocal#loadNullByte()I" _root_.spec.ArrNullLocal.loadNullByte [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocal#loadNullChar()I" _root_.spec.ArrNullLocal.loadNullChar _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocal#loadNullChar()I" _root_.spec.ArrNullLocal.loadNullChar _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNullLocal#loadNullChar()I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.C,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrNullLocal.loadNullChar.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNullLocal#loadNullChar()I" _root_.spec.ArrNullLocal.loadNullChar [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocal#loadNullLong()J" _root_.spec.ArrNullLocal.loadNullLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocal#loadNullLong()J" _root_.spec.ArrNullLocal.loadNullLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNullLocal#loadNullLong()J"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.ArrNullLocal.loadNullLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNullLocal#loadNullLong()J" _root_.spec.ArrNullLocal.loadNullLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocal#loadNullShort()I" _root_.spec.ArrNullLocal.loadNullShort _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocal#loadNullShort()I" _root_.spec.ArrNullLocal.loadNullShort _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNullLocal#loadNullShort()I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.S,type.arr
-- tv-covered: yes
theorem spec.ArrNullLocal.loadNullShort.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNullLocal#loadNullShort()I" _root_.spec.ArrNullLocal.loadNullShort [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocal#storeNull(I)V" _root_.spec.ArrNullLocal.storeNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocal#storeNull(I)V" _root_.spec.ArrNullLocal.storeNull _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNullLocal#storeNull(I)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr
-- tv-covered: yes
theorem spec.ArrNullLocal.storeNull.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNullLocal#storeNull(I)V" _root_.spec.ArrNullLocal.storeNull [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocal#storeNullLong(J)V" _root_.spec.ArrNullLocal.storeNullLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNullLocal#storeNullLong(J)V" _root_.spec.ArrNullLocal.storeNullLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNullLocal#storeNullLong(J)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.V,type.arr
-- tv-covered: yes
theorem spec.ArrNullLocal.storeNullLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNullLocal#storeNullLong(J)V" _root_.spec.ArrNullLocal.storeNullLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
