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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2SKt#compoundAdd(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2SKt#compoundMul(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2SKt#fromLong(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2SKt#shiftedDown(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2SKt#sumOfTwo(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2SKt#toLongFromShort(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2SKt#toShortInt(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2SKt#toShortRet(I)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2SKt#viaByte(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2SKt#viaChar(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2SKt#wrapMax()I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2SKt#compoundAdd(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2SKt#compoundMul(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2SKt#fromLong(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2SKt#shiftedDown(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2SKt#sumOfTwo(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2SKt#toLongFromShort(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2SKt#toShortInt(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2SKt#toShortRet(I)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2SKt#viaByte(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2SKt#viaChar(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2SKt#wrapMax()I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2SKt#compoundAdd(I)I"

achates_tv_active_leaf "active:spec.ConvI2SKt#compoundAdd(I)I:0" ["spec.ConvI2SKt#compoundAdd(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2SKt#compoundAdd(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2SKt#compoundAdd(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2SKt#compoundAdd(I)I:0") "spec.ConvI2SKt#compoundAdd(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2SKt#compoundAdd(I)I") (achates_tv_active% "active:spec.ConvI2SKt#compoundAdd(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#compoundAdd(I)I:0") (achates_tv_active% "active:spec.ConvI2SKt#compoundAdd(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#compoundAdd(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2SKt#compoundAdd(I)I" (achates_tv_active% "active:spec.ConvI2SKt#compoundAdd(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2SKt#compoundAdd(I)I" (achates_tv_active% "active:spec.ConvI2SKt#compoundAdd(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2SKt#compoundAdd(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2SKt#compoundAdd(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2SKt#compoundAdd(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#compoundAdd(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#compoundAdd(I)I:0") "spec.ConvI2SKt#compoundAdd(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#compoundAdd(I)I:0") (achates_tv_active% "active:spec.ConvI2SKt#compoundAdd(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#compoundAdd(I)I:0") "spec.ConvI2SKt#compoundAdd(I)I"

achates_tv_words _root_.Ir.doc "spec.ConvI2SKt#compoundAdd(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2SKt#compoundMul(I)I"

achates_tv_active_leaf "active:spec.ConvI2SKt#compoundMul(I)I:0" ["spec.ConvI2SKt#compoundMul(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2SKt#compoundMul(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2SKt#compoundMul(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2SKt#compoundMul(I)I:0") "spec.ConvI2SKt#compoundMul(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2SKt#compoundMul(I)I") (achates_tv_active% "active:spec.ConvI2SKt#compoundMul(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#compoundMul(I)I:0") (achates_tv_active% "active:spec.ConvI2SKt#compoundMul(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#compoundMul(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2SKt#compoundMul(I)I" (achates_tv_active% "active:spec.ConvI2SKt#compoundMul(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2SKt#compoundMul(I)I" (achates_tv_active% "active:spec.ConvI2SKt#compoundMul(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2SKt#compoundMul(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2SKt#compoundMul(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2SKt#compoundMul(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#compoundMul(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#compoundMul(I)I:0") "spec.ConvI2SKt#compoundMul(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#compoundMul(I)I:0") (achates_tv_active% "active:spec.ConvI2SKt#compoundMul(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#compoundMul(I)I:0") "spec.ConvI2SKt#compoundMul(I)I"

achates_tv_words _root_.Ir.doc "spec.ConvI2SKt#compoundMul(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2SKt#fromLong(J)I"

achates_tv_active_leaf "active:spec.ConvI2SKt#fromLong(J)I:0" ["spec.ConvI2SKt#fromLong(J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2SKt#fromLong(J)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2SKt#fromLong(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2SKt#fromLong(J)I:0") "spec.ConvI2SKt#fromLong(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2SKt#fromLong(J)I") (achates_tv_active% "active:spec.ConvI2SKt#fromLong(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#fromLong(J)I:0") (achates_tv_active% "active:spec.ConvI2SKt#fromLong(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#fromLong(J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2SKt#fromLong(J)I" (achates_tv_active% "active:spec.ConvI2SKt#fromLong(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2SKt#fromLong(J)I" (achates_tv_active% "active:spec.ConvI2SKt#fromLong(J)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2SKt#fromLong(J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2SKt#fromLong(J)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2SKt#fromLong(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#fromLong(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#fromLong(J)I:0") "spec.ConvI2SKt#fromLong(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#fromLong(J)I:0") (achates_tv_active% "active:spec.ConvI2SKt#fromLong(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#fromLong(J)I:0") "spec.ConvI2SKt#fromLong(J)I"

achates_tv_words _root_.Ir.doc "spec.ConvI2SKt#fromLong(J)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2SKt#shiftedDown(I)I"

achates_tv_active_leaf "active:spec.ConvI2SKt#shiftedDown(I)I:0" ["spec.ConvI2SKt#shiftedDown(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2SKt#shiftedDown(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2SKt#shiftedDown(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2SKt#shiftedDown(I)I:0") "spec.ConvI2SKt#shiftedDown(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2SKt#shiftedDown(I)I") (achates_tv_active% "active:spec.ConvI2SKt#shiftedDown(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#shiftedDown(I)I:0") (achates_tv_active% "active:spec.ConvI2SKt#shiftedDown(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#shiftedDown(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2SKt#shiftedDown(I)I" (achates_tv_active% "active:spec.ConvI2SKt#shiftedDown(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2SKt#shiftedDown(I)I" (achates_tv_active% "active:spec.ConvI2SKt#shiftedDown(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2SKt#shiftedDown(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2SKt#shiftedDown(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2SKt#shiftedDown(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#shiftedDown(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#shiftedDown(I)I:0") "spec.ConvI2SKt#shiftedDown(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#shiftedDown(I)I:0") (achates_tv_active% "active:spec.ConvI2SKt#shiftedDown(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#shiftedDown(I)I:0") "spec.ConvI2SKt#shiftedDown(I)I"

achates_tv_words _root_.Ir.doc "spec.ConvI2SKt#shiftedDown(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2SKt#sumOfTwo(II)I"

achates_tv_active_leaf "active:spec.ConvI2SKt#sumOfTwo(II)I:0" ["spec.ConvI2SKt#sumOfTwo(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2SKt#sumOfTwo(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2SKt#sumOfTwo(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2SKt#sumOfTwo(II)I:0") "spec.ConvI2SKt#sumOfTwo(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2SKt#sumOfTwo(II)I") (achates_tv_active% "active:spec.ConvI2SKt#sumOfTwo(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#sumOfTwo(II)I:0") (achates_tv_active% "active:spec.ConvI2SKt#sumOfTwo(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#sumOfTwo(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2SKt#sumOfTwo(II)I" (achates_tv_active% "active:spec.ConvI2SKt#sumOfTwo(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2SKt#sumOfTwo(II)I" (achates_tv_active% "active:spec.ConvI2SKt#sumOfTwo(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2SKt#sumOfTwo(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2SKt#sumOfTwo(II)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2SKt#sumOfTwo(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#sumOfTwo(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#sumOfTwo(II)I:0") "spec.ConvI2SKt#sumOfTwo(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#sumOfTwo(II)I:0") (achates_tv_active% "active:spec.ConvI2SKt#sumOfTwo(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#sumOfTwo(II)I:0") "spec.ConvI2SKt#sumOfTwo(II)I"

achates_tv_words _root_.Ir.doc "spec.ConvI2SKt#sumOfTwo(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2SKt#toLongFromShort(I)J"

achates_tv_active_leaf "active:spec.ConvI2SKt#toLongFromShort(I)J:0" ["spec.ConvI2SKt#toLongFromShort(I)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2SKt#toLongFromShort(I)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2SKt#toLongFromShort(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2SKt#toLongFromShort(I)J:0") "spec.ConvI2SKt#toLongFromShort(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2SKt#toLongFromShort(I)J") (achates_tv_active% "active:spec.ConvI2SKt#toLongFromShort(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#toLongFromShort(I)J:0") (achates_tv_active% "active:spec.ConvI2SKt#toLongFromShort(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#toLongFromShort(I)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2SKt#toLongFromShort(I)J" (achates_tv_active% "active:spec.ConvI2SKt#toLongFromShort(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2SKt#toLongFromShort(I)J" (achates_tv_active% "active:spec.ConvI2SKt#toLongFromShort(I)J:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2SKt#toLongFromShort(I)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2SKt#toLongFromShort(I)J"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2SKt#toLongFromShort(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#toLongFromShort(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#toLongFromShort(I)J:0") "spec.ConvI2SKt#toLongFromShort(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#toLongFromShort(I)J:0") (achates_tv_active% "active:spec.ConvI2SKt#toLongFromShort(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#toLongFromShort(I)J:0") "spec.ConvI2SKt#toLongFromShort(I)J"

achates_tv_words _root_.Ir.doc "spec.ConvI2SKt#toLongFromShort(I)J"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2SKt#toShortInt(I)I"

achates_tv_active_leaf "active:spec.ConvI2SKt#toShortInt(I)I:0" ["spec.ConvI2SKt#toShortInt(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2SKt#toShortInt(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2SKt#toShortInt(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2SKt#toShortInt(I)I:0") "spec.ConvI2SKt#toShortInt(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2SKt#toShortInt(I)I") (achates_tv_active% "active:spec.ConvI2SKt#toShortInt(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#toShortInt(I)I:0") (achates_tv_active% "active:spec.ConvI2SKt#toShortInt(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#toShortInt(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2SKt#toShortInt(I)I" (achates_tv_active% "active:spec.ConvI2SKt#toShortInt(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2SKt#toShortInt(I)I" (achates_tv_active% "active:spec.ConvI2SKt#toShortInt(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2SKt#toShortInt(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2SKt#toShortInt(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2SKt#toShortInt(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#toShortInt(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#toShortInt(I)I:0") "spec.ConvI2SKt#toShortInt(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#toShortInt(I)I:0") (achates_tv_active% "active:spec.ConvI2SKt#toShortInt(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#toShortInt(I)I:0") "spec.ConvI2SKt#toShortInt(I)I"

achates_tv_words _root_.Ir.doc "spec.ConvI2SKt#toShortInt(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2SKt#toShortRet(I)S"

achates_tv_active_leaf "active:spec.ConvI2SKt#toShortRet(I)S:0" ["spec.ConvI2SKt#toShortRet(I)S"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2SKt#toShortRet(I)S:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2SKt#toShortRet(I)S:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2SKt#toShortRet(I)S:0") "spec.ConvI2SKt#toShortRet(I)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2SKt#toShortRet(I)S") (achates_tv_active% "active:spec.ConvI2SKt#toShortRet(I)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#toShortRet(I)S:0") (achates_tv_active% "active:spec.ConvI2SKt#toShortRet(I)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#toShortRet(I)S:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2SKt#toShortRet(I)S" (achates_tv_active% "active:spec.ConvI2SKt#toShortRet(I)S:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2SKt#toShortRet(I)S" (achates_tv_active% "active:spec.ConvI2SKt#toShortRet(I)S:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2SKt#toShortRet(I)S"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2SKt#toShortRet(I)S"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2SKt#toShortRet(I)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#toShortRet(I)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#toShortRet(I)S:0") "spec.ConvI2SKt#toShortRet(I)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#toShortRet(I)S:0") (achates_tv_active% "active:spec.ConvI2SKt#toShortRet(I)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#toShortRet(I)S:0") "spec.ConvI2SKt#toShortRet(I)S"

achates_tv_words _root_.Ir.doc "spec.ConvI2SKt#toShortRet(I)S"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2SKt#viaByte(I)I"

achates_tv_active_leaf "active:spec.ConvI2SKt#viaByte(I)I:0" ["spec.ConvI2SKt#viaByte(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2SKt#viaByte(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2SKt#viaByte(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2SKt#viaByte(I)I:0") "spec.ConvI2SKt#viaByte(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2SKt#viaByte(I)I") (achates_tv_active% "active:spec.ConvI2SKt#viaByte(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#viaByte(I)I:0") (achates_tv_active% "active:spec.ConvI2SKt#viaByte(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#viaByte(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2SKt#viaByte(I)I" (achates_tv_active% "active:spec.ConvI2SKt#viaByte(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2SKt#viaByte(I)I" (achates_tv_active% "active:spec.ConvI2SKt#viaByte(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2SKt#viaByte(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2SKt#viaByte(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2SKt#viaByte(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#viaByte(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#viaByte(I)I:0") "spec.ConvI2SKt#viaByte(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#viaByte(I)I:0") (achates_tv_active% "active:spec.ConvI2SKt#viaByte(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#viaByte(I)I:0") "spec.ConvI2SKt#viaByte(I)I"

achates_tv_words _root_.Ir.doc "spec.ConvI2SKt#viaByte(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2SKt#viaChar(I)I"

achates_tv_active_leaf "active:spec.ConvI2SKt#viaChar(I)I:0" ["spec.ConvI2SKt#viaChar(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2SKt#viaChar(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2SKt#viaChar(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2SKt#viaChar(I)I:0") "spec.ConvI2SKt#viaChar(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2SKt#viaChar(I)I") (achates_tv_active% "active:spec.ConvI2SKt#viaChar(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#viaChar(I)I:0") (achates_tv_active% "active:spec.ConvI2SKt#viaChar(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#viaChar(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2SKt#viaChar(I)I" (achates_tv_active% "active:spec.ConvI2SKt#viaChar(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2SKt#viaChar(I)I" (achates_tv_active% "active:spec.ConvI2SKt#viaChar(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2SKt#viaChar(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2SKt#viaChar(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2SKt#viaChar(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#viaChar(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#viaChar(I)I:0") "spec.ConvI2SKt#viaChar(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#viaChar(I)I:0") (achates_tv_active% "active:spec.ConvI2SKt#viaChar(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#viaChar(I)I:0") "spec.ConvI2SKt#viaChar(I)I"

achates_tv_words _root_.Ir.doc "spec.ConvI2SKt#viaChar(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2SKt#wrapMax()I"

achates_tv_active_leaf "active:spec.ConvI2SKt#wrapMax()I:0" ["spec.ConvI2SKt#wrapMax()I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2SKt#wrapMax()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2SKt#wrapMax()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2SKt#wrapMax()I:0") "spec.ConvI2SKt#wrapMax()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2SKt#wrapMax()I") (achates_tv_active% "active:spec.ConvI2SKt#wrapMax()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#wrapMax()I:0") (achates_tv_active% "active:spec.ConvI2SKt#wrapMax()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#wrapMax()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2SKt#wrapMax()I" (achates_tv_active% "active:spec.ConvI2SKt#wrapMax()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2SKt#wrapMax()I" (achates_tv_active% "active:spec.ConvI2SKt#wrapMax()I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2SKt#wrapMax()I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2SKt#wrapMax()I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2SKt#wrapMax()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#wrapMax()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#wrapMax()I:0") "spec.ConvI2SKt#wrapMax()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#wrapMax()I:0") (achates_tv_active% "active:spec.ConvI2SKt#wrapMax()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2SKt#wrapMax()I:0") "spec.ConvI2SKt#wrapMax()I"

achates_tv_words _root_.Ir.doc "spec.ConvI2SKt#wrapMax()I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2SKt#compoundAdd(I)I" _root_.spec.ConvI2SKt.compoundAdd

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2SKt#compoundMul(I)I" _root_.spec.ConvI2SKt.compoundMul

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2SKt#fromLong(J)I" _root_.spec.ConvI2SKt.fromLong

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2SKt#shiftedDown(I)I" _root_.spec.ConvI2SKt.shiftedDown

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2SKt#sumOfTwo(II)I" _root_.spec.ConvI2SKt.sumOfTwo

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2SKt#toLongFromShort(I)J" _root_.spec.ConvI2SKt.toLongFromShort

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2SKt#toShortInt(I)I" _root_.spec.ConvI2SKt.toShortInt

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2SKt#toShortRet(I)S" _root_.spec.ConvI2SKt.toShortRet

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2SKt#viaByte(I)I" _root_.spec.ConvI2SKt.viaByte

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2SKt#viaChar(I)I" _root_.spec.ConvI2SKt.viaChar

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2SKt#wrapMax()I" _root_.spec.ConvI2SKt.wrapMax

-- tv-method: "spec.ConvI2SKt#compoundAdd(I)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvI2SKt.compoundAdd.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2SKt#compoundAdd(I)I" _root_.spec.ConvI2SKt.compoundAdd [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2SKt#compoundMul(I)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvI2SKt.compoundMul.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2SKt#compoundMul(I)I" _root_.spec.ConvI2SKt.compoundMul [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2SKt#fromLong(J)I"
-- tv-kinds: expr.conv,expr.load,op.i2s,op.l2i,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.ConvI2SKt.fromLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2SKt#fromLong(J)I" _root_.spec.ConvI2SKt.fromLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2SKt#shiftedDown(I)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.ishr,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvI2SKt.shiftedDown.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2SKt#shiftedDown(I)I" _root_.spec.ConvI2SKt.shiftedDown [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2SKt#sumOfTwo(II)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2s,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvI2SKt.sumOfTwo.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2SKt#sumOfTwo(II)I" _root_.spec.ConvI2SKt.sumOfTwo [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2SKt#toLongFromShort(I)J"
-- tv-kinds: expr.conv,expr.load,op.i2l,op.i2s,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.ConvI2SKt.toLongFromShort.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2SKt#toLongFromShort(I)J" _root_.spec.ConvI2SKt.toLongFromShort [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2SKt#toShortInt(I)I"
-- tv-kinds: expr.conv,expr.load,op.i2s,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvI2SKt.toShortInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2SKt#toShortInt(I)I" _root_.spec.ConvI2SKt.toShortInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2SKt#toShortRet(I)S"
-- tv-kinds: expr.conv,expr.load,op.i2s,op.toShort,place.local,stmt.return,type.I,type.S
-- tv-covered: yes
theorem spec.ConvI2SKt.toShortRet.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2SKt#toShortRet(I)S" _root_.spec.ConvI2SKt.toShortRet [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2SKt#viaByte(I)I"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.i2s,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvI2SKt.viaByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2SKt#viaByte(I)I" _root_.spec.ConvI2SKt.viaByte [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2SKt#viaChar(I)I"
-- tv-kinds: expr.conv,expr.load,op.i2c,op.i2s,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvI2SKt.viaChar.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2SKt#viaChar(I)I" _root_.spec.ConvI2SKt.viaChar [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2SKt#wrapMax()I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvI2SKt.wrapMax.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2SKt#wrapMax()I" _root_.spec.ConvI2SKt.wrapMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
