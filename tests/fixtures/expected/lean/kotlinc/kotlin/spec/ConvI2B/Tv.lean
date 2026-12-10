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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2BKt#byteThenChar(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2BKt#compoundAdd(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2BKt#fromLong(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2BKt#incTwice(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2BKt#product(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2BKt#shifted(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2BKt#toByteInt(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2BKt#toByteRet(I)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2BKt#toLongFromByte(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2BKt#viaChar(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2BKt#viaShort(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2BKt#wrapMax()I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2BKt#byteThenChar(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2BKt#compoundAdd(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2BKt#fromLong(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2BKt#incTwice(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2BKt#product(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2BKt#shifted(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2BKt#toByteInt(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2BKt#toByteRet(I)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2BKt#toLongFromByte(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2BKt#viaChar(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2BKt#viaShort(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2BKt#wrapMax()I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2BKt#byteThenChar(I)I"

achates_tv_active_leaf "active:spec.ConvI2BKt#byteThenChar(I)I:0" ["spec.ConvI2BKt#byteThenChar(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2BKt#byteThenChar(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2BKt#byteThenChar(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2BKt#byteThenChar(I)I:0") "spec.ConvI2BKt#byteThenChar(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2BKt#byteThenChar(I)I") (achates_tv_active% "active:spec.ConvI2BKt#byteThenChar(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#byteThenChar(I)I:0") (achates_tv_active% "active:spec.ConvI2BKt#byteThenChar(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#byteThenChar(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2BKt#byteThenChar(I)I" (achates_tv_active% "active:spec.ConvI2BKt#byteThenChar(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2BKt#byteThenChar(I)I" (achates_tv_active% "active:spec.ConvI2BKt#byteThenChar(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2BKt#byteThenChar(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2BKt#byteThenChar(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2BKt#byteThenChar(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#byteThenChar(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#byteThenChar(I)I:0") "spec.ConvI2BKt#byteThenChar(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#byteThenChar(I)I:0") (achates_tv_active% "active:spec.ConvI2BKt#byteThenChar(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#byteThenChar(I)I:0") "spec.ConvI2BKt#byteThenChar(I)I"

achates_tv_words _root_.Ir.doc "spec.ConvI2BKt#byteThenChar(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2BKt#compoundAdd(I)I"

achates_tv_active_leaf "active:spec.ConvI2BKt#compoundAdd(I)I:0" ["spec.ConvI2BKt#compoundAdd(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2BKt#compoundAdd(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2BKt#compoundAdd(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2BKt#compoundAdd(I)I:0") "spec.ConvI2BKt#compoundAdd(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2BKt#compoundAdd(I)I") (achates_tv_active% "active:spec.ConvI2BKt#compoundAdd(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#compoundAdd(I)I:0") (achates_tv_active% "active:spec.ConvI2BKt#compoundAdd(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#compoundAdd(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2BKt#compoundAdd(I)I" (achates_tv_active% "active:spec.ConvI2BKt#compoundAdd(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2BKt#compoundAdd(I)I" (achates_tv_active% "active:spec.ConvI2BKt#compoundAdd(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2BKt#compoundAdd(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2BKt#compoundAdd(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2BKt#compoundAdd(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#compoundAdd(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#compoundAdd(I)I:0") "spec.ConvI2BKt#compoundAdd(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#compoundAdd(I)I:0") (achates_tv_active% "active:spec.ConvI2BKt#compoundAdd(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#compoundAdd(I)I:0") "spec.ConvI2BKt#compoundAdd(I)I"

achates_tv_words _root_.Ir.doc "spec.ConvI2BKt#compoundAdd(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2BKt#fromLong(J)I"

achates_tv_active_leaf "active:spec.ConvI2BKt#fromLong(J)I:0" ["spec.ConvI2BKt#fromLong(J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2BKt#fromLong(J)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2BKt#fromLong(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2BKt#fromLong(J)I:0") "spec.ConvI2BKt#fromLong(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2BKt#fromLong(J)I") (achates_tv_active% "active:spec.ConvI2BKt#fromLong(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#fromLong(J)I:0") (achates_tv_active% "active:spec.ConvI2BKt#fromLong(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#fromLong(J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2BKt#fromLong(J)I" (achates_tv_active% "active:spec.ConvI2BKt#fromLong(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2BKt#fromLong(J)I" (achates_tv_active% "active:spec.ConvI2BKt#fromLong(J)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2BKt#fromLong(J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2BKt#fromLong(J)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2BKt#fromLong(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#fromLong(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#fromLong(J)I:0") "spec.ConvI2BKt#fromLong(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#fromLong(J)I:0") (achates_tv_active% "active:spec.ConvI2BKt#fromLong(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#fromLong(J)I:0") "spec.ConvI2BKt#fromLong(J)I"

achates_tv_words _root_.Ir.doc "spec.ConvI2BKt#fromLong(J)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2BKt#incTwice(I)I"

achates_tv_active_leaf "active:spec.ConvI2BKt#incTwice(I)I:0" ["spec.ConvI2BKt#incTwice(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2BKt#incTwice(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2BKt#incTwice(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2BKt#incTwice(I)I:0") "spec.ConvI2BKt#incTwice(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2BKt#incTwice(I)I") (achates_tv_active% "active:spec.ConvI2BKt#incTwice(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#incTwice(I)I:0") (achates_tv_active% "active:spec.ConvI2BKt#incTwice(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#incTwice(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2BKt#incTwice(I)I" (achates_tv_active% "active:spec.ConvI2BKt#incTwice(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2BKt#incTwice(I)I" (achates_tv_active% "active:spec.ConvI2BKt#incTwice(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2BKt#incTwice(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2BKt#incTwice(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2BKt#incTwice(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#incTwice(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#incTwice(I)I:0") "spec.ConvI2BKt#incTwice(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#incTwice(I)I:0") (achates_tv_active% "active:spec.ConvI2BKt#incTwice(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#incTwice(I)I:0") "spec.ConvI2BKt#incTwice(I)I"

achates_tv_words _root_.Ir.doc "spec.ConvI2BKt#incTwice(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2BKt#product(II)I"

achates_tv_active_leaf "active:spec.ConvI2BKt#product(II)I:0" ["spec.ConvI2BKt#product(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2BKt#product(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2BKt#product(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2BKt#product(II)I:0") "spec.ConvI2BKt#product(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2BKt#product(II)I") (achates_tv_active% "active:spec.ConvI2BKt#product(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#product(II)I:0") (achates_tv_active% "active:spec.ConvI2BKt#product(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#product(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2BKt#product(II)I" (achates_tv_active% "active:spec.ConvI2BKt#product(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2BKt#product(II)I" (achates_tv_active% "active:spec.ConvI2BKt#product(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2BKt#product(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2BKt#product(II)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2BKt#product(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#product(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#product(II)I:0") "spec.ConvI2BKt#product(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#product(II)I:0") (achates_tv_active% "active:spec.ConvI2BKt#product(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#product(II)I:0") "spec.ConvI2BKt#product(II)I"

achates_tv_words _root_.Ir.doc "spec.ConvI2BKt#product(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2BKt#shifted(I)I"

achates_tv_active_leaf "active:spec.ConvI2BKt#shifted(I)I:0" ["spec.ConvI2BKt#shifted(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2BKt#shifted(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2BKt#shifted(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2BKt#shifted(I)I:0") "spec.ConvI2BKt#shifted(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2BKt#shifted(I)I") (achates_tv_active% "active:spec.ConvI2BKt#shifted(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#shifted(I)I:0") (achates_tv_active% "active:spec.ConvI2BKt#shifted(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#shifted(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2BKt#shifted(I)I" (achates_tv_active% "active:spec.ConvI2BKt#shifted(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2BKt#shifted(I)I" (achates_tv_active% "active:spec.ConvI2BKt#shifted(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2BKt#shifted(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2BKt#shifted(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2BKt#shifted(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#shifted(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#shifted(I)I:0") "spec.ConvI2BKt#shifted(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#shifted(I)I:0") (achates_tv_active% "active:spec.ConvI2BKt#shifted(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#shifted(I)I:0") "spec.ConvI2BKt#shifted(I)I"

achates_tv_words _root_.Ir.doc "spec.ConvI2BKt#shifted(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2BKt#toByteInt(I)I"

achates_tv_active_leaf "active:spec.ConvI2BKt#toByteInt(I)I:0" ["spec.ConvI2BKt#toByteInt(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2BKt#toByteInt(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2BKt#toByteInt(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2BKt#toByteInt(I)I:0") "spec.ConvI2BKt#toByteInt(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2BKt#toByteInt(I)I") (achates_tv_active% "active:spec.ConvI2BKt#toByteInt(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#toByteInt(I)I:0") (achates_tv_active% "active:spec.ConvI2BKt#toByteInt(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#toByteInt(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2BKt#toByteInt(I)I" (achates_tv_active% "active:spec.ConvI2BKt#toByteInt(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2BKt#toByteInt(I)I" (achates_tv_active% "active:spec.ConvI2BKt#toByteInt(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2BKt#toByteInt(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2BKt#toByteInt(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2BKt#toByteInt(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#toByteInt(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#toByteInt(I)I:0") "spec.ConvI2BKt#toByteInt(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#toByteInt(I)I:0") (achates_tv_active% "active:spec.ConvI2BKt#toByteInt(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#toByteInt(I)I:0") "spec.ConvI2BKt#toByteInt(I)I"

achates_tv_words _root_.Ir.doc "spec.ConvI2BKt#toByteInt(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2BKt#toByteRet(I)B"

achates_tv_active_leaf "active:spec.ConvI2BKt#toByteRet(I)B:0" ["spec.ConvI2BKt#toByteRet(I)B"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2BKt#toByteRet(I)B:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2BKt#toByteRet(I)B:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2BKt#toByteRet(I)B:0") "spec.ConvI2BKt#toByteRet(I)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2BKt#toByteRet(I)B") (achates_tv_active% "active:spec.ConvI2BKt#toByteRet(I)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#toByteRet(I)B:0") (achates_tv_active% "active:spec.ConvI2BKt#toByteRet(I)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#toByteRet(I)B:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2BKt#toByteRet(I)B" (achates_tv_active% "active:spec.ConvI2BKt#toByteRet(I)B:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2BKt#toByteRet(I)B" (achates_tv_active% "active:spec.ConvI2BKt#toByteRet(I)B:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2BKt#toByteRet(I)B"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2BKt#toByteRet(I)B"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2BKt#toByteRet(I)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#toByteRet(I)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#toByteRet(I)B:0") "spec.ConvI2BKt#toByteRet(I)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#toByteRet(I)B:0") (achates_tv_active% "active:spec.ConvI2BKt#toByteRet(I)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#toByteRet(I)B:0") "spec.ConvI2BKt#toByteRet(I)B"

achates_tv_words _root_.Ir.doc "spec.ConvI2BKt#toByteRet(I)B"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2BKt#toLongFromByte(I)J"

achates_tv_active_leaf "active:spec.ConvI2BKt#toLongFromByte(I)J:0" ["spec.ConvI2BKt#toLongFromByte(I)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2BKt#toLongFromByte(I)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2BKt#toLongFromByte(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2BKt#toLongFromByte(I)J:0") "spec.ConvI2BKt#toLongFromByte(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2BKt#toLongFromByte(I)J") (achates_tv_active% "active:spec.ConvI2BKt#toLongFromByte(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#toLongFromByte(I)J:0") (achates_tv_active% "active:spec.ConvI2BKt#toLongFromByte(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#toLongFromByte(I)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2BKt#toLongFromByte(I)J" (achates_tv_active% "active:spec.ConvI2BKt#toLongFromByte(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2BKt#toLongFromByte(I)J" (achates_tv_active% "active:spec.ConvI2BKt#toLongFromByte(I)J:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2BKt#toLongFromByte(I)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2BKt#toLongFromByte(I)J"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2BKt#toLongFromByte(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#toLongFromByte(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#toLongFromByte(I)J:0") "spec.ConvI2BKt#toLongFromByte(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#toLongFromByte(I)J:0") (achates_tv_active% "active:spec.ConvI2BKt#toLongFromByte(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#toLongFromByte(I)J:0") "spec.ConvI2BKt#toLongFromByte(I)J"

achates_tv_words _root_.Ir.doc "spec.ConvI2BKt#toLongFromByte(I)J"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2BKt#viaChar(I)I"

achates_tv_active_leaf "active:spec.ConvI2BKt#viaChar(I)I:0" ["spec.ConvI2BKt#viaChar(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2BKt#viaChar(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2BKt#viaChar(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2BKt#viaChar(I)I:0") "spec.ConvI2BKt#viaChar(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2BKt#viaChar(I)I") (achates_tv_active% "active:spec.ConvI2BKt#viaChar(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#viaChar(I)I:0") (achates_tv_active% "active:spec.ConvI2BKt#viaChar(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#viaChar(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2BKt#viaChar(I)I" (achates_tv_active% "active:spec.ConvI2BKt#viaChar(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2BKt#viaChar(I)I" (achates_tv_active% "active:spec.ConvI2BKt#viaChar(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2BKt#viaChar(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2BKt#viaChar(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2BKt#viaChar(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#viaChar(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#viaChar(I)I:0") "spec.ConvI2BKt#viaChar(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#viaChar(I)I:0") (achates_tv_active% "active:spec.ConvI2BKt#viaChar(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#viaChar(I)I:0") "spec.ConvI2BKt#viaChar(I)I"

achates_tv_words _root_.Ir.doc "spec.ConvI2BKt#viaChar(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2BKt#viaShort(I)I"

achates_tv_active_leaf "active:spec.ConvI2BKt#viaShort(I)I:0" ["spec.ConvI2BKt#viaShort(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2BKt#viaShort(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2BKt#viaShort(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2BKt#viaShort(I)I:0") "spec.ConvI2BKt#viaShort(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2BKt#viaShort(I)I") (achates_tv_active% "active:spec.ConvI2BKt#viaShort(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#viaShort(I)I:0") (achates_tv_active% "active:spec.ConvI2BKt#viaShort(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#viaShort(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2BKt#viaShort(I)I" (achates_tv_active% "active:spec.ConvI2BKt#viaShort(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2BKt#viaShort(I)I" (achates_tv_active% "active:spec.ConvI2BKt#viaShort(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2BKt#viaShort(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2BKt#viaShort(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2BKt#viaShort(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#viaShort(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#viaShort(I)I:0") "spec.ConvI2BKt#viaShort(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#viaShort(I)I:0") (achates_tv_active% "active:spec.ConvI2BKt#viaShort(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#viaShort(I)I:0") "spec.ConvI2BKt#viaShort(I)I"

achates_tv_words _root_.Ir.doc "spec.ConvI2BKt#viaShort(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2BKt#wrapMax()I"

achates_tv_active_leaf "active:spec.ConvI2BKt#wrapMax()I:0" ["spec.ConvI2BKt#wrapMax()I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2BKt#wrapMax()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2BKt#wrapMax()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2BKt#wrapMax()I:0") "spec.ConvI2BKt#wrapMax()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2BKt#wrapMax()I") (achates_tv_active% "active:spec.ConvI2BKt#wrapMax()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#wrapMax()I:0") (achates_tv_active% "active:spec.ConvI2BKt#wrapMax()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#wrapMax()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2BKt#wrapMax()I" (achates_tv_active% "active:spec.ConvI2BKt#wrapMax()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2BKt#wrapMax()I" (achates_tv_active% "active:spec.ConvI2BKt#wrapMax()I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2BKt#wrapMax()I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2BKt#wrapMax()I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2BKt#wrapMax()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#wrapMax()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#wrapMax()I:0") "spec.ConvI2BKt#wrapMax()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#wrapMax()I:0") (achates_tv_active% "active:spec.ConvI2BKt#wrapMax()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2BKt#wrapMax()I:0") "spec.ConvI2BKt#wrapMax()I"

achates_tv_words _root_.Ir.doc "spec.ConvI2BKt#wrapMax()I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2BKt#byteThenChar(I)I" _root_.spec.ConvI2BKt.byteThenChar

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2BKt#compoundAdd(I)I" _root_.spec.ConvI2BKt.compoundAdd

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2BKt#fromLong(J)I" _root_.spec.ConvI2BKt.fromLong

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2BKt#incTwice(I)I" _root_.spec.ConvI2BKt.incTwice

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2BKt#product(II)I" _root_.spec.ConvI2BKt.product

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2BKt#shifted(I)I" _root_.spec.ConvI2BKt.shifted

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2BKt#toByteInt(I)I" _root_.spec.ConvI2BKt.toByteInt

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2BKt#toByteRet(I)B" _root_.spec.ConvI2BKt.toByteRet

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2BKt#toLongFromByte(I)J" _root_.spec.ConvI2BKt.toLongFromByte

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2BKt#viaChar(I)I" _root_.spec.ConvI2BKt.viaChar

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2BKt#viaShort(I)I" _root_.spec.ConvI2BKt.viaShort

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2BKt#wrapMax()I" _root_.spec.ConvI2BKt.wrapMax

-- tv-method: "spec.ConvI2BKt#byteThenChar(I)I"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.i2c,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvI2BKt.byteThenChar.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2BKt#byteThenChar(I)I" _root_.spec.ConvI2BKt.byteThenChar [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2BKt#compoundAdd(I)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvI2BKt.compoundAdd.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2BKt#compoundAdd(I)I" _root_.spec.ConvI2BKt.compoundAdd [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2BKt#fromLong(J)I"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.l2i,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.ConvI2BKt.fromLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2BKt#fromLong(J)I" _root_.spec.ConvI2BKt.fromLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2BKt#incTwice(I)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvI2BKt.incTwice.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2BKt#incTwice(I)I" _root_.spec.ConvI2BKt.incTwice [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2BKt#product(II)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2b,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvI2BKt.product.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2BKt#product(II)I" _root_.spec.ConvI2BKt.product [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2BKt#shifted(I)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.ishl,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvI2BKt.shifted.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2BKt#shifted(I)I" _root_.spec.ConvI2BKt.shifted [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2BKt#toByteInt(I)I"
-- tv-kinds: expr.conv,expr.load,op.i2b,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvI2BKt.toByteInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2BKt#toByteInt(I)I" _root_.spec.ConvI2BKt.toByteInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2BKt#toByteRet(I)B"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.toByte,place.local,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.ConvI2BKt.toByteRet.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2BKt#toByteRet(I)B" _root_.spec.ConvI2BKt.toByteRet [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2BKt#toLongFromByte(I)J"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.i2l,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.ConvI2BKt.toLongFromByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2BKt#toLongFromByte(I)J" _root_.spec.ConvI2BKt.toLongFromByte [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2BKt#viaChar(I)I"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.i2c,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvI2BKt.viaChar.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2BKt#viaChar(I)I" _root_.spec.ConvI2BKt.viaChar [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2BKt#viaShort(I)I"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.i2s,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvI2BKt.viaShort.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2BKt#viaShort(I)I" _root_.spec.ConvI2BKt.viaShort [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2BKt#wrapMax()I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvI2BKt.wrapMax.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2BKt#wrapMax()I" _root_.spec.ConvI2BKt.wrapMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
