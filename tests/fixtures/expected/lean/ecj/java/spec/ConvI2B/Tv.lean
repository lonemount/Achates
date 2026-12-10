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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2B#byteThenChar(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2B#compoundAdd(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2B#fromLong(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2B#incTwice(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2B#product(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2B#shifted(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2B#toByteInt(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2B#toByteRet(I)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2B#toLongFromByte(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2B#viaChar(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2B#viaShort(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2B#wrapMax()I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2B#byteThenChar(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2B#compoundAdd(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2B#fromLong(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2B#incTwice(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2B#product(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2B#shifted(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2B#toByteInt(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2B#toByteRet(I)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2B#toLongFromByte(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2B#viaChar(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2B#viaShort(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2B#wrapMax()I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2B#byteThenChar(I)I"

achates_tv_active_leaf "active:spec.ConvI2B#byteThenChar(I)I:0" ["spec.ConvI2B#byteThenChar(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2B#byteThenChar(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2B#byteThenChar(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2B#byteThenChar(I)I:0") "spec.ConvI2B#byteThenChar(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2B#byteThenChar(I)I") (achates_tv_active% "active:spec.ConvI2B#byteThenChar(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#byteThenChar(I)I:0") (achates_tv_active% "active:spec.ConvI2B#byteThenChar(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#byteThenChar(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2B#byteThenChar(I)I" (achates_tv_active% "active:spec.ConvI2B#byteThenChar(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2B#byteThenChar(I)I" (achates_tv_active% "active:spec.ConvI2B#byteThenChar(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2B#byteThenChar(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2B#byteThenChar(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2B#byteThenChar(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#byteThenChar(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#byteThenChar(I)I:0") "spec.ConvI2B#byteThenChar(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#byteThenChar(I)I:0") (achates_tv_active% "active:spec.ConvI2B#byteThenChar(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#byteThenChar(I)I:0") "spec.ConvI2B#byteThenChar(I)I"

achates_tv_words _root_.Ir.doc "spec.ConvI2B#byteThenChar(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2B#compoundAdd(I)I"

achates_tv_active_leaf "active:spec.ConvI2B#compoundAdd(I)I:0" ["spec.ConvI2B#compoundAdd(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2B#compoundAdd(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2B#compoundAdd(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2B#compoundAdd(I)I:0") "spec.ConvI2B#compoundAdd(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2B#compoundAdd(I)I") (achates_tv_active% "active:spec.ConvI2B#compoundAdd(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#compoundAdd(I)I:0") (achates_tv_active% "active:spec.ConvI2B#compoundAdd(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#compoundAdd(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2B#compoundAdd(I)I" (achates_tv_active% "active:spec.ConvI2B#compoundAdd(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2B#compoundAdd(I)I" (achates_tv_active% "active:spec.ConvI2B#compoundAdd(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2B#compoundAdd(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2B#compoundAdd(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2B#compoundAdd(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#compoundAdd(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#compoundAdd(I)I:0") "spec.ConvI2B#compoundAdd(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#compoundAdd(I)I:0") (achates_tv_active% "active:spec.ConvI2B#compoundAdd(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#compoundAdd(I)I:0") "spec.ConvI2B#compoundAdd(I)I"

achates_tv_words _root_.Ir.doc "spec.ConvI2B#compoundAdd(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2B#fromLong(J)I"

achates_tv_active_leaf "active:spec.ConvI2B#fromLong(J)I:0" ["spec.ConvI2B#fromLong(J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2B#fromLong(J)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2B#fromLong(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2B#fromLong(J)I:0") "spec.ConvI2B#fromLong(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2B#fromLong(J)I") (achates_tv_active% "active:spec.ConvI2B#fromLong(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#fromLong(J)I:0") (achates_tv_active% "active:spec.ConvI2B#fromLong(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#fromLong(J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2B#fromLong(J)I" (achates_tv_active% "active:spec.ConvI2B#fromLong(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2B#fromLong(J)I" (achates_tv_active% "active:spec.ConvI2B#fromLong(J)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2B#fromLong(J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2B#fromLong(J)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2B#fromLong(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#fromLong(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#fromLong(J)I:0") "spec.ConvI2B#fromLong(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#fromLong(J)I:0") (achates_tv_active% "active:spec.ConvI2B#fromLong(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#fromLong(J)I:0") "spec.ConvI2B#fromLong(J)I"

achates_tv_words _root_.Ir.doc "spec.ConvI2B#fromLong(J)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2B#incTwice(I)I"

achates_tv_active_leaf "active:spec.ConvI2B#incTwice(I)I:0" ["spec.ConvI2B#incTwice(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2B#incTwice(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2B#incTwice(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2B#incTwice(I)I:0") "spec.ConvI2B#incTwice(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2B#incTwice(I)I") (achates_tv_active% "active:spec.ConvI2B#incTwice(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#incTwice(I)I:0") (achates_tv_active% "active:spec.ConvI2B#incTwice(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#incTwice(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2B#incTwice(I)I" (achates_tv_active% "active:spec.ConvI2B#incTwice(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2B#incTwice(I)I" (achates_tv_active% "active:spec.ConvI2B#incTwice(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2B#incTwice(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2B#incTwice(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2B#incTwice(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#incTwice(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#incTwice(I)I:0") "spec.ConvI2B#incTwice(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#incTwice(I)I:0") (achates_tv_active% "active:spec.ConvI2B#incTwice(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#incTwice(I)I:0") "spec.ConvI2B#incTwice(I)I"

achates_tv_words _root_.Ir.doc "spec.ConvI2B#incTwice(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2B#product(II)I"

achates_tv_active_leaf "active:spec.ConvI2B#product(II)I:0" ["spec.ConvI2B#product(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2B#product(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2B#product(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2B#product(II)I:0") "spec.ConvI2B#product(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2B#product(II)I") (achates_tv_active% "active:spec.ConvI2B#product(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#product(II)I:0") (achates_tv_active% "active:spec.ConvI2B#product(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#product(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2B#product(II)I" (achates_tv_active% "active:spec.ConvI2B#product(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2B#product(II)I" (achates_tv_active% "active:spec.ConvI2B#product(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2B#product(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2B#product(II)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2B#product(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#product(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#product(II)I:0") "spec.ConvI2B#product(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#product(II)I:0") (achates_tv_active% "active:spec.ConvI2B#product(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#product(II)I:0") "spec.ConvI2B#product(II)I"

achates_tv_words _root_.Ir.doc "spec.ConvI2B#product(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2B#shifted(I)I"

achates_tv_active_leaf "active:spec.ConvI2B#shifted(I)I:0" ["spec.ConvI2B#shifted(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2B#shifted(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2B#shifted(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2B#shifted(I)I:0") "spec.ConvI2B#shifted(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2B#shifted(I)I") (achates_tv_active% "active:spec.ConvI2B#shifted(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#shifted(I)I:0") (achates_tv_active% "active:spec.ConvI2B#shifted(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#shifted(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2B#shifted(I)I" (achates_tv_active% "active:spec.ConvI2B#shifted(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2B#shifted(I)I" (achates_tv_active% "active:spec.ConvI2B#shifted(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2B#shifted(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2B#shifted(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2B#shifted(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#shifted(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#shifted(I)I:0") "spec.ConvI2B#shifted(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#shifted(I)I:0") (achates_tv_active% "active:spec.ConvI2B#shifted(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#shifted(I)I:0") "spec.ConvI2B#shifted(I)I"

achates_tv_words _root_.Ir.doc "spec.ConvI2B#shifted(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2B#toByteInt(I)I"

achates_tv_active_leaf "active:spec.ConvI2B#toByteInt(I)I:0" ["spec.ConvI2B#toByteInt(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2B#toByteInt(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2B#toByteInt(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2B#toByteInt(I)I:0") "spec.ConvI2B#toByteInt(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2B#toByteInt(I)I") (achates_tv_active% "active:spec.ConvI2B#toByteInt(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#toByteInt(I)I:0") (achates_tv_active% "active:spec.ConvI2B#toByteInt(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#toByteInt(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2B#toByteInt(I)I" (achates_tv_active% "active:spec.ConvI2B#toByteInt(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2B#toByteInt(I)I" (achates_tv_active% "active:spec.ConvI2B#toByteInt(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2B#toByteInt(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2B#toByteInt(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2B#toByteInt(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#toByteInt(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#toByteInt(I)I:0") "spec.ConvI2B#toByteInt(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#toByteInt(I)I:0") (achates_tv_active% "active:spec.ConvI2B#toByteInt(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#toByteInt(I)I:0") "spec.ConvI2B#toByteInt(I)I"

achates_tv_words _root_.Ir.doc "spec.ConvI2B#toByteInt(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2B#toByteRet(I)B"

achates_tv_active_leaf "active:spec.ConvI2B#toByteRet(I)B:0" ["spec.ConvI2B#toByteRet(I)B"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2B#toByteRet(I)B:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2B#toByteRet(I)B:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2B#toByteRet(I)B:0") "spec.ConvI2B#toByteRet(I)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2B#toByteRet(I)B") (achates_tv_active% "active:spec.ConvI2B#toByteRet(I)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#toByteRet(I)B:0") (achates_tv_active% "active:spec.ConvI2B#toByteRet(I)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#toByteRet(I)B:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2B#toByteRet(I)B" (achates_tv_active% "active:spec.ConvI2B#toByteRet(I)B:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2B#toByteRet(I)B" (achates_tv_active% "active:spec.ConvI2B#toByteRet(I)B:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2B#toByteRet(I)B"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2B#toByteRet(I)B"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2B#toByteRet(I)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#toByteRet(I)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#toByteRet(I)B:0") "spec.ConvI2B#toByteRet(I)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#toByteRet(I)B:0") (achates_tv_active% "active:spec.ConvI2B#toByteRet(I)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#toByteRet(I)B:0") "spec.ConvI2B#toByteRet(I)B"

achates_tv_words _root_.Ir.doc "spec.ConvI2B#toByteRet(I)B"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2B#toLongFromByte(I)J"

achates_tv_active_leaf "active:spec.ConvI2B#toLongFromByte(I)J:0" ["spec.ConvI2B#toLongFromByte(I)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2B#toLongFromByte(I)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2B#toLongFromByte(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2B#toLongFromByte(I)J:0") "spec.ConvI2B#toLongFromByte(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2B#toLongFromByte(I)J") (achates_tv_active% "active:spec.ConvI2B#toLongFromByte(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#toLongFromByte(I)J:0") (achates_tv_active% "active:spec.ConvI2B#toLongFromByte(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#toLongFromByte(I)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2B#toLongFromByte(I)J" (achates_tv_active% "active:spec.ConvI2B#toLongFromByte(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2B#toLongFromByte(I)J" (achates_tv_active% "active:spec.ConvI2B#toLongFromByte(I)J:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2B#toLongFromByte(I)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2B#toLongFromByte(I)J"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2B#toLongFromByte(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#toLongFromByte(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#toLongFromByte(I)J:0") "spec.ConvI2B#toLongFromByte(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#toLongFromByte(I)J:0") (achates_tv_active% "active:spec.ConvI2B#toLongFromByte(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#toLongFromByte(I)J:0") "spec.ConvI2B#toLongFromByte(I)J"

achates_tv_words _root_.Ir.doc "spec.ConvI2B#toLongFromByte(I)J"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2B#viaChar(I)I"

achates_tv_active_leaf "active:spec.ConvI2B#viaChar(I)I:0" ["spec.ConvI2B#viaChar(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2B#viaChar(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2B#viaChar(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2B#viaChar(I)I:0") "spec.ConvI2B#viaChar(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2B#viaChar(I)I") (achates_tv_active% "active:spec.ConvI2B#viaChar(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#viaChar(I)I:0") (achates_tv_active% "active:spec.ConvI2B#viaChar(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#viaChar(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2B#viaChar(I)I" (achates_tv_active% "active:spec.ConvI2B#viaChar(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2B#viaChar(I)I" (achates_tv_active% "active:spec.ConvI2B#viaChar(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2B#viaChar(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2B#viaChar(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2B#viaChar(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#viaChar(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#viaChar(I)I:0") "spec.ConvI2B#viaChar(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#viaChar(I)I:0") (achates_tv_active% "active:spec.ConvI2B#viaChar(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#viaChar(I)I:0") "spec.ConvI2B#viaChar(I)I"

achates_tv_words _root_.Ir.doc "spec.ConvI2B#viaChar(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2B#viaShort(I)I"

achates_tv_active_leaf "active:spec.ConvI2B#viaShort(I)I:0" ["spec.ConvI2B#viaShort(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2B#viaShort(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2B#viaShort(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2B#viaShort(I)I:0") "spec.ConvI2B#viaShort(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2B#viaShort(I)I") (achates_tv_active% "active:spec.ConvI2B#viaShort(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#viaShort(I)I:0") (achates_tv_active% "active:spec.ConvI2B#viaShort(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#viaShort(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2B#viaShort(I)I" (achates_tv_active% "active:spec.ConvI2B#viaShort(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2B#viaShort(I)I" (achates_tv_active% "active:spec.ConvI2B#viaShort(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2B#viaShort(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2B#viaShort(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2B#viaShort(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#viaShort(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#viaShort(I)I:0") "spec.ConvI2B#viaShort(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#viaShort(I)I:0") (achates_tv_active% "active:spec.ConvI2B#viaShort(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#viaShort(I)I:0") "spec.ConvI2B#viaShort(I)I"

achates_tv_words _root_.Ir.doc "spec.ConvI2B#viaShort(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2B#wrapMax()I"

achates_tv_active_leaf "active:spec.ConvI2B#wrapMax()I:0" ["spec.ConvI2B#wrapMax()I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2B#wrapMax()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2B#wrapMax()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2B#wrapMax()I:0") "spec.ConvI2B#wrapMax()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2B#wrapMax()I") (achates_tv_active% "active:spec.ConvI2B#wrapMax()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#wrapMax()I:0") (achates_tv_active% "active:spec.ConvI2B#wrapMax()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#wrapMax()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2B#wrapMax()I" (achates_tv_active% "active:spec.ConvI2B#wrapMax()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2B#wrapMax()I" (achates_tv_active% "active:spec.ConvI2B#wrapMax()I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2B#wrapMax()I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2B#wrapMax()I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2B#wrapMax()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#wrapMax()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#wrapMax()I:0") "spec.ConvI2B#wrapMax()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#wrapMax()I:0") (achates_tv_active% "active:spec.ConvI2B#wrapMax()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2B#wrapMax()I:0") "spec.ConvI2B#wrapMax()I"

achates_tv_words _root_.Ir.doc "spec.ConvI2B#wrapMax()I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2B#byteThenChar(I)I" _root_.spec.ConvI2B.byteThenChar

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2B#compoundAdd(I)I" _root_.spec.ConvI2B.compoundAdd

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2B#fromLong(J)I" _root_.spec.ConvI2B.fromLong

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2B#incTwice(I)I" _root_.spec.ConvI2B.incTwice

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2B#product(II)I" _root_.spec.ConvI2B.product

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2B#shifted(I)I" _root_.spec.ConvI2B.shifted

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2B#toByteInt(I)I" _root_.spec.ConvI2B.toByteInt

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2B#toByteRet(I)B" _root_.spec.ConvI2B.toByteRet

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2B#toLongFromByte(I)J" _root_.spec.ConvI2B.toLongFromByte

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2B#viaChar(I)I" _root_.spec.ConvI2B.viaChar

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2B#viaShort(I)I" _root_.spec.ConvI2B.viaShort

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2B#wrapMax()I" _root_.spec.ConvI2B.wrapMax

-- tv-method: "spec.ConvI2B#byteThenChar(I)I"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.i2c,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvI2B.byteThenChar.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2B#byteThenChar(I)I" _root_.spec.ConvI2B.byteThenChar [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2B#compoundAdd(I)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvI2B.compoundAdd.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2B#compoundAdd(I)I" _root_.spec.ConvI2B.compoundAdd [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2B#fromLong(J)I"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.l2i,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.ConvI2B.fromLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2B#fromLong(J)I" _root_.spec.ConvI2B.fromLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2B#incTwice(I)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvI2B.incTwice.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2B#incTwice(I)I" _root_.spec.ConvI2B.incTwice [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2B#product(II)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2b,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvI2B.product.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2B#product(II)I" _root_.spec.ConvI2B.product [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2B#shifted(I)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.ishl,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvI2B.shifted.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2B#shifted(I)I" _root_.spec.ConvI2B.shifted [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2B#toByteInt(I)I"
-- tv-kinds: expr.conv,expr.load,op.i2b,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvI2B.toByteInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2B#toByteInt(I)I" _root_.spec.ConvI2B.toByteInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2B#toByteRet(I)B"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.toByte,place.local,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.ConvI2B.toByteRet.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2B#toByteRet(I)B" _root_.spec.ConvI2B.toByteRet [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2B#toLongFromByte(I)J"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.i2l,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.ConvI2B.toLongFromByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2B#toLongFromByte(I)J" _root_.spec.ConvI2B.toLongFromByte [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2B#viaChar(I)I"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.i2c,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvI2B.viaChar.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2B#viaChar(I)I" _root_.spec.ConvI2B.viaChar [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2B#viaShort(I)I"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.i2s,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvI2B.viaShort.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2B#viaShort(I)I" _root_.spec.ConvI2B.viaShort [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2B#wrapMax()I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvI2B.wrapMax.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2B#wrapMax()I" _root_.spec.ConvI2B.wrapMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
