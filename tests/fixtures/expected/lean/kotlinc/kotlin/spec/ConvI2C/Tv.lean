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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2CKt#byteToChar(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2CKt#compoundAdd(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2CKt#decZero()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2CKt#fromLong(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2CKt#incMax()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2CKt#minusOne()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2CKt#shortToChar(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2CKt#sumNoNarrow(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2CKt#toCharInt(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2CKt#toCharRet(I)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2CKt#toLongFromChar(I)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2CKt#byteToChar(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2CKt#compoundAdd(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2CKt#decZero()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2CKt#fromLong(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2CKt#incMax()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2CKt#minusOne()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2CKt#shortToChar(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2CKt#sumNoNarrow(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2CKt#toCharInt(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2CKt#toCharRet(I)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2CKt#toLongFromChar(I)J"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2CKt#byteToChar(I)I"

achates_tv_active_leaf "active:spec.ConvI2CKt#byteToChar(I)I:0" ["spec.ConvI2CKt#byteToChar(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2CKt#byteToChar(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2CKt#byteToChar(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2CKt#byteToChar(I)I:0") "spec.ConvI2CKt#byteToChar(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2CKt#byteToChar(I)I") (achates_tv_active% "active:spec.ConvI2CKt#byteToChar(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#byteToChar(I)I:0") (achates_tv_active% "active:spec.ConvI2CKt#byteToChar(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#byteToChar(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2CKt#byteToChar(I)I" (achates_tv_active% "active:spec.ConvI2CKt#byteToChar(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2CKt#byteToChar(I)I" (achates_tv_active% "active:spec.ConvI2CKt#byteToChar(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2CKt#byteToChar(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2CKt#byteToChar(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2CKt#byteToChar(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#byteToChar(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#byteToChar(I)I:0") "spec.ConvI2CKt#byteToChar(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#byteToChar(I)I:0") (achates_tv_active% "active:spec.ConvI2CKt#byteToChar(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#byteToChar(I)I:0") "spec.ConvI2CKt#byteToChar(I)I"

achates_tv_words _root_.Ir.doc "spec.ConvI2CKt#byteToChar(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2CKt#compoundAdd(I)I"

achates_tv_active_leaf "active:spec.ConvI2CKt#compoundAdd(I)I:0" ["spec.ConvI2CKt#compoundAdd(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2CKt#compoundAdd(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2CKt#compoundAdd(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2CKt#compoundAdd(I)I:0") "spec.ConvI2CKt#compoundAdd(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2CKt#compoundAdd(I)I") (achates_tv_active% "active:spec.ConvI2CKt#compoundAdd(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#compoundAdd(I)I:0") (achates_tv_active% "active:spec.ConvI2CKt#compoundAdd(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#compoundAdd(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2CKt#compoundAdd(I)I" (achates_tv_active% "active:spec.ConvI2CKt#compoundAdd(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2CKt#compoundAdd(I)I" (achates_tv_active% "active:spec.ConvI2CKt#compoundAdd(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2CKt#compoundAdd(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2CKt#compoundAdd(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2CKt#compoundAdd(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#compoundAdd(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#compoundAdd(I)I:0") "spec.ConvI2CKt#compoundAdd(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#compoundAdd(I)I:0") (achates_tv_active% "active:spec.ConvI2CKt#compoundAdd(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#compoundAdd(I)I:0") "spec.ConvI2CKt#compoundAdd(I)I"

achates_tv_words _root_.Ir.doc "spec.ConvI2CKt#compoundAdd(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2CKt#decZero()I"

achates_tv_active_leaf "active:spec.ConvI2CKt#decZero()I:0" ["spec.ConvI2CKt#decZero()I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2CKt#decZero()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2CKt#decZero()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2CKt#decZero()I:0") "spec.ConvI2CKt#decZero()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2CKt#decZero()I") (achates_tv_active% "active:spec.ConvI2CKt#decZero()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#decZero()I:0") (achates_tv_active% "active:spec.ConvI2CKt#decZero()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#decZero()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2CKt#decZero()I" (achates_tv_active% "active:spec.ConvI2CKt#decZero()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2CKt#decZero()I" (achates_tv_active% "active:spec.ConvI2CKt#decZero()I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2CKt#decZero()I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2CKt#decZero()I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2CKt#decZero()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#decZero()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#decZero()I:0") "spec.ConvI2CKt#decZero()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#decZero()I:0") (achates_tv_active% "active:spec.ConvI2CKt#decZero()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#decZero()I:0") "spec.ConvI2CKt#decZero()I"

achates_tv_words _root_.Ir.doc "spec.ConvI2CKt#decZero()I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2CKt#fromLong(J)I"

achates_tv_active_leaf "active:spec.ConvI2CKt#fromLong(J)I:0" ["spec.ConvI2CKt#fromLong(J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2CKt#fromLong(J)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2CKt#fromLong(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2CKt#fromLong(J)I:0") "spec.ConvI2CKt#fromLong(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2CKt#fromLong(J)I") (achates_tv_active% "active:spec.ConvI2CKt#fromLong(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#fromLong(J)I:0") (achates_tv_active% "active:spec.ConvI2CKt#fromLong(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#fromLong(J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2CKt#fromLong(J)I" (achates_tv_active% "active:spec.ConvI2CKt#fromLong(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2CKt#fromLong(J)I" (achates_tv_active% "active:spec.ConvI2CKt#fromLong(J)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2CKt#fromLong(J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2CKt#fromLong(J)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2CKt#fromLong(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#fromLong(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#fromLong(J)I:0") "spec.ConvI2CKt#fromLong(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#fromLong(J)I:0") (achates_tv_active% "active:spec.ConvI2CKt#fromLong(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#fromLong(J)I:0") "spec.ConvI2CKt#fromLong(J)I"

achates_tv_words _root_.Ir.doc "spec.ConvI2CKt#fromLong(J)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2CKt#incMax()I"

achates_tv_active_leaf "active:spec.ConvI2CKt#incMax()I:0" ["spec.ConvI2CKt#incMax()I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2CKt#incMax()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2CKt#incMax()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2CKt#incMax()I:0") "spec.ConvI2CKt#incMax()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2CKt#incMax()I") (achates_tv_active% "active:spec.ConvI2CKt#incMax()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#incMax()I:0") (achates_tv_active% "active:spec.ConvI2CKt#incMax()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#incMax()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2CKt#incMax()I" (achates_tv_active% "active:spec.ConvI2CKt#incMax()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2CKt#incMax()I" (achates_tv_active% "active:spec.ConvI2CKt#incMax()I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2CKt#incMax()I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2CKt#incMax()I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2CKt#incMax()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#incMax()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#incMax()I:0") "spec.ConvI2CKt#incMax()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#incMax()I:0") (achates_tv_active% "active:spec.ConvI2CKt#incMax()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#incMax()I:0") "spec.ConvI2CKt#incMax()I"

achates_tv_words _root_.Ir.doc "spec.ConvI2CKt#incMax()I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2CKt#minusOne()I"

achates_tv_active_leaf "active:spec.ConvI2CKt#minusOne()I:0" ["spec.ConvI2CKt#minusOne()I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2CKt#minusOne()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2CKt#minusOne()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2CKt#minusOne()I:0") "spec.ConvI2CKt#minusOne()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2CKt#minusOne()I") (achates_tv_active% "active:spec.ConvI2CKt#minusOne()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#minusOne()I:0") (achates_tv_active% "active:spec.ConvI2CKt#minusOne()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#minusOne()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2CKt#minusOne()I" (achates_tv_active% "active:spec.ConvI2CKt#minusOne()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2CKt#minusOne()I" (achates_tv_active% "active:spec.ConvI2CKt#minusOne()I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2CKt#minusOne()I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2CKt#minusOne()I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2CKt#minusOne()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#minusOne()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#minusOne()I:0") "spec.ConvI2CKt#minusOne()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#minusOne()I:0") (achates_tv_active% "active:spec.ConvI2CKt#minusOne()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#minusOne()I:0") "spec.ConvI2CKt#minusOne()I"

achates_tv_words _root_.Ir.doc "spec.ConvI2CKt#minusOne()I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2CKt#shortToChar(I)I"

achates_tv_active_leaf "active:spec.ConvI2CKt#shortToChar(I)I:0" ["spec.ConvI2CKt#shortToChar(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2CKt#shortToChar(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2CKt#shortToChar(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2CKt#shortToChar(I)I:0") "spec.ConvI2CKt#shortToChar(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2CKt#shortToChar(I)I") (achates_tv_active% "active:spec.ConvI2CKt#shortToChar(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#shortToChar(I)I:0") (achates_tv_active% "active:spec.ConvI2CKt#shortToChar(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#shortToChar(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2CKt#shortToChar(I)I" (achates_tv_active% "active:spec.ConvI2CKt#shortToChar(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2CKt#shortToChar(I)I" (achates_tv_active% "active:spec.ConvI2CKt#shortToChar(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2CKt#shortToChar(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2CKt#shortToChar(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2CKt#shortToChar(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#shortToChar(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#shortToChar(I)I:0") "spec.ConvI2CKt#shortToChar(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#shortToChar(I)I:0") (achates_tv_active% "active:spec.ConvI2CKt#shortToChar(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#shortToChar(I)I:0") "spec.ConvI2CKt#shortToChar(I)I"

achates_tv_words _root_.Ir.doc "spec.ConvI2CKt#shortToChar(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2CKt#sumNoNarrow(II)I"

achates_tv_active_leaf "active:spec.ConvI2CKt#sumNoNarrow(II)I:0" ["spec.ConvI2CKt#sumNoNarrow(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2CKt#sumNoNarrow(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2CKt#sumNoNarrow(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2CKt#sumNoNarrow(II)I:0") "spec.ConvI2CKt#sumNoNarrow(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2CKt#sumNoNarrow(II)I") (achates_tv_active% "active:spec.ConvI2CKt#sumNoNarrow(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#sumNoNarrow(II)I:0") (achates_tv_active% "active:spec.ConvI2CKt#sumNoNarrow(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#sumNoNarrow(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2CKt#sumNoNarrow(II)I" (achates_tv_active% "active:spec.ConvI2CKt#sumNoNarrow(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2CKt#sumNoNarrow(II)I" (achates_tv_active% "active:spec.ConvI2CKt#sumNoNarrow(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2CKt#sumNoNarrow(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2CKt#sumNoNarrow(II)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2CKt#sumNoNarrow(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#sumNoNarrow(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#sumNoNarrow(II)I:0") "spec.ConvI2CKt#sumNoNarrow(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#sumNoNarrow(II)I:0") (achates_tv_active% "active:spec.ConvI2CKt#sumNoNarrow(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#sumNoNarrow(II)I:0") "spec.ConvI2CKt#sumNoNarrow(II)I"

achates_tv_words _root_.Ir.doc "spec.ConvI2CKt#sumNoNarrow(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2CKt#toCharInt(I)I"

achates_tv_active_leaf "active:spec.ConvI2CKt#toCharInt(I)I:0" ["spec.ConvI2CKt#toCharInt(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2CKt#toCharInt(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2CKt#toCharInt(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2CKt#toCharInt(I)I:0") "spec.ConvI2CKt#toCharInt(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2CKt#toCharInt(I)I") (achates_tv_active% "active:spec.ConvI2CKt#toCharInt(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#toCharInt(I)I:0") (achates_tv_active% "active:spec.ConvI2CKt#toCharInt(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#toCharInt(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2CKt#toCharInt(I)I" (achates_tv_active% "active:spec.ConvI2CKt#toCharInt(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2CKt#toCharInt(I)I" (achates_tv_active% "active:spec.ConvI2CKt#toCharInt(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2CKt#toCharInt(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2CKt#toCharInt(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2CKt#toCharInt(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#toCharInt(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#toCharInt(I)I:0") "spec.ConvI2CKt#toCharInt(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#toCharInt(I)I:0") (achates_tv_active% "active:spec.ConvI2CKt#toCharInt(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#toCharInt(I)I:0") "spec.ConvI2CKt#toCharInt(I)I"

achates_tv_words _root_.Ir.doc "spec.ConvI2CKt#toCharInt(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2CKt#toCharRet(I)C"

achates_tv_active_leaf "active:spec.ConvI2CKt#toCharRet(I)C:0" ["spec.ConvI2CKt#toCharRet(I)C"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2CKt#toCharRet(I)C:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2CKt#toCharRet(I)C:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2CKt#toCharRet(I)C:0") "spec.ConvI2CKt#toCharRet(I)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2CKt#toCharRet(I)C") (achates_tv_active% "active:spec.ConvI2CKt#toCharRet(I)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#toCharRet(I)C:0") (achates_tv_active% "active:spec.ConvI2CKt#toCharRet(I)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#toCharRet(I)C:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2CKt#toCharRet(I)C" (achates_tv_active% "active:spec.ConvI2CKt#toCharRet(I)C:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2CKt#toCharRet(I)C" (achates_tv_active% "active:spec.ConvI2CKt#toCharRet(I)C:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2CKt#toCharRet(I)C"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2CKt#toCharRet(I)C"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2CKt#toCharRet(I)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#toCharRet(I)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#toCharRet(I)C:0") "spec.ConvI2CKt#toCharRet(I)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#toCharRet(I)C:0") (achates_tv_active% "active:spec.ConvI2CKt#toCharRet(I)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#toCharRet(I)C:0") "spec.ConvI2CKt#toCharRet(I)C"

achates_tv_words _root_.Ir.doc "spec.ConvI2CKt#toCharRet(I)C"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2CKt#toLongFromChar(I)J"

achates_tv_active_leaf "active:spec.ConvI2CKt#toLongFromChar(I)J:0" ["spec.ConvI2CKt#toLongFromChar(I)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2CKt#toLongFromChar(I)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2CKt#toLongFromChar(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2CKt#toLongFromChar(I)J:0") "spec.ConvI2CKt#toLongFromChar(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2CKt#toLongFromChar(I)J") (achates_tv_active% "active:spec.ConvI2CKt#toLongFromChar(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#toLongFromChar(I)J:0") (achates_tv_active% "active:spec.ConvI2CKt#toLongFromChar(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#toLongFromChar(I)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2CKt#toLongFromChar(I)J" (achates_tv_active% "active:spec.ConvI2CKt#toLongFromChar(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2CKt#toLongFromChar(I)J" (achates_tv_active% "active:spec.ConvI2CKt#toLongFromChar(I)J:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2CKt#toLongFromChar(I)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2CKt#toLongFromChar(I)J"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2CKt#toLongFromChar(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#toLongFromChar(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#toLongFromChar(I)J:0") "spec.ConvI2CKt#toLongFromChar(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#toLongFromChar(I)J:0") (achates_tv_active% "active:spec.ConvI2CKt#toLongFromChar(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2CKt#toLongFromChar(I)J:0") "spec.ConvI2CKt#toLongFromChar(I)J"

achates_tv_words _root_.Ir.doc "spec.ConvI2CKt#toLongFromChar(I)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2CKt#byteToChar(I)I" _root_.spec.ConvI2CKt.byteToChar

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2CKt#compoundAdd(I)I" _root_.spec.ConvI2CKt.compoundAdd

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2CKt#decZero()I" _root_.spec.ConvI2CKt.decZero

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2CKt#fromLong(J)I" _root_.spec.ConvI2CKt.fromLong

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2CKt#incMax()I" _root_.spec.ConvI2CKt.incMax

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2CKt#minusOne()I" _root_.spec.ConvI2CKt.minusOne

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2CKt#shortToChar(I)I" _root_.spec.ConvI2CKt.shortToChar

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2CKt#sumNoNarrow(II)I" _root_.spec.ConvI2CKt.sumNoNarrow

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2CKt#toCharInt(I)I" _root_.spec.ConvI2CKt.toCharInt

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2CKt#toCharRet(I)C" _root_.spec.ConvI2CKt.toCharRet

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2CKt#toLongFromChar(I)J" _root_.spec.ConvI2CKt.toLongFromChar

-- tv-method: "spec.ConvI2CKt#byteToChar(I)I"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.i2c,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvI2CKt.byteToChar.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2CKt#byteToChar(I)I" _root_.spec.ConvI2CKt.byteToChar [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2CKt#compoundAdd(I)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvI2CKt.compoundAdd.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2CKt#compoundAdd(I)I" _root_.spec.ConvI2CKt.compoundAdd [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2CKt#decZero()I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvI2CKt.decZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2CKt#decZero()I" _root_.spec.ConvI2CKt.decZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2CKt#fromLong(J)I"
-- tv-kinds: expr.conv,expr.load,op.i2c,op.l2i,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.ConvI2CKt.fromLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2CKt#fromLong(J)I" _root_.spec.ConvI2CKt.fromLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2CKt#incMax()I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvI2CKt.incMax.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2CKt#incMax()I" _root_.spec.ConvI2CKt.incMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2CKt#minusOne()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvI2CKt.minusOne.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2CKt#minusOne()I" _root_.spec.ConvI2CKt.minusOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2CKt#shortToChar(I)I"
-- tv-kinds: expr.conv,expr.load,op.i2c,op.i2s,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvI2CKt.shortToChar.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2CKt#shortToChar(I)I" _root_.spec.ConvI2CKt.shortToChar [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2CKt#sumNoNarrow(II)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2c,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvI2CKt.sumNoNarrow.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2CKt#sumNoNarrow(II)I" _root_.spec.ConvI2CKt.sumNoNarrow [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2CKt#toCharInt(I)I"
-- tv-kinds: expr.conv,expr.load,op.i2c,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvI2CKt.toCharInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2CKt#toCharInt(I)I" _root_.spec.ConvI2CKt.toCharInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2CKt#toCharRet(I)C"
-- tv-kinds: expr.conv,expr.load,op.i2c,op.toChar,place.local,stmt.return,type.C,type.I
-- tv-covered: yes
theorem spec.ConvI2CKt.toCharRet.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2CKt#toCharRet(I)C" _root_.spec.ConvI2CKt.toCharRet [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2CKt#toLongFromChar(I)J"
-- tv-kinds: expr.conv,expr.load,op.i2c,op.i2l,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.ConvI2CKt.toLongFromChar.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2CKt#toLongFromChar(I)J" _root_.spec.ConvI2CKt.toLongFromChar [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
