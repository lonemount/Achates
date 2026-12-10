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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 12

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharUnsignedKt#aboveHalf(C)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharUnsignedKt#castMinusOne()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharUnsignedKt#castToLong(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharUnsignedKt#fromInt(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharUnsignedKt#fromNegByte(B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharUnsignedKt#fromShort(S)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharUnsignedKt#loadAt([CI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharUnsignedKt#loadNegative([CI)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharUnsignedKt#minusOneChar()C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharUnsignedKt#neverNegative(C)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharUnsignedKt#shiftRight([CI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharUnsignedKt#sum([C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharUnsignedKt#toLong([CI)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsignedKt#aboveHalf(C)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsignedKt#castMinusOne()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsignedKt#castToLong(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsignedKt#fromInt(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsignedKt#fromNegByte(B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsignedKt#fromShort(S)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsignedKt#loadAt([CI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsignedKt#loadNegative([CI)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsignedKt#minusOneChar()C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsignedKt#neverNegative(C)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsignedKt#shiftRight([CI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsignedKt#sum([C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsignedKt#toLong([CI)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharUnsignedKt#aboveHalf(C)Z"

achates_tv_active_leaf "active:pitfall.PitCharUnsignedKt#aboveHalf(C)Z:0" ["pitfall.PitCharUnsignedKt#aboveHalf(C)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharUnsignedKt#aboveHalf(C)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharUnsignedKt#aboveHalf(C)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharUnsignedKt#aboveHalf(C)Z:0") "pitfall.PitCharUnsignedKt#aboveHalf(C)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharUnsignedKt#aboveHalf(C)Z") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#aboveHalf(C)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#aboveHalf(C)Z:0") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#aboveHalf(C)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#aboveHalf(C)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharUnsignedKt#aboveHalf(C)Z" (achates_tv_active% "active:pitfall.PitCharUnsignedKt#aboveHalf(C)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharUnsignedKt#aboveHalf(C)Z" (achates_tv_active% "active:pitfall.PitCharUnsignedKt#aboveHalf(C)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharUnsignedKt#aboveHalf(C)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharUnsignedKt#aboveHalf(C)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharUnsignedKt#aboveHalf(C)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#aboveHalf(C)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#aboveHalf(C)Z:0") "pitfall.PitCharUnsignedKt#aboveHalf(C)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#aboveHalf(C)Z:0") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#aboveHalf(C)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#aboveHalf(C)Z:0") "pitfall.PitCharUnsignedKt#aboveHalf(C)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCharUnsignedKt#aboveHalf(C)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharUnsignedKt#castMinusOne()I"

achates_tv_active_leaf "active:pitfall.PitCharUnsignedKt#castMinusOne()I:0" ["pitfall.PitCharUnsignedKt#castMinusOne()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharUnsignedKt#castMinusOne()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharUnsignedKt#castMinusOne()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharUnsignedKt#castMinusOne()I:0") "pitfall.PitCharUnsignedKt#castMinusOne()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharUnsignedKt#castMinusOne()I") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#castMinusOne()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#castMinusOne()I:0") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#castMinusOne()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#castMinusOne()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharUnsignedKt#castMinusOne()I" (achates_tv_active% "active:pitfall.PitCharUnsignedKt#castMinusOne()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharUnsignedKt#castMinusOne()I" (achates_tv_active% "active:pitfall.PitCharUnsignedKt#castMinusOne()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharUnsignedKt#castMinusOne()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharUnsignedKt#castMinusOne()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharUnsignedKt#castMinusOne()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#castMinusOne()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#castMinusOne()I:0") "pitfall.PitCharUnsignedKt#castMinusOne()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#castMinusOne()I:0") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#castMinusOne()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#castMinusOne()I:0") "pitfall.PitCharUnsignedKt#castMinusOne()I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharUnsignedKt#castMinusOne()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharUnsignedKt#castToLong(I)J"

achates_tv_active_leaf "active:pitfall.PitCharUnsignedKt#castToLong(I)J:0" ["pitfall.PitCharUnsignedKt#castToLong(I)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharUnsignedKt#castToLong(I)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharUnsignedKt#castToLong(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharUnsignedKt#castToLong(I)J:0") "pitfall.PitCharUnsignedKt#castToLong(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharUnsignedKt#castToLong(I)J") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#castToLong(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#castToLong(I)J:0") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#castToLong(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#castToLong(I)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharUnsignedKt#castToLong(I)J" (achates_tv_active% "active:pitfall.PitCharUnsignedKt#castToLong(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharUnsignedKt#castToLong(I)J" (achates_tv_active% "active:pitfall.PitCharUnsignedKt#castToLong(I)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharUnsignedKt#castToLong(I)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharUnsignedKt#castToLong(I)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharUnsignedKt#castToLong(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#castToLong(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#castToLong(I)J:0") "pitfall.PitCharUnsignedKt#castToLong(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#castToLong(I)J:0") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#castToLong(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#castToLong(I)J:0") "pitfall.PitCharUnsignedKt#castToLong(I)J"

achates_tv_words _root_.Ir.doc "pitfall.PitCharUnsignedKt#castToLong(I)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharUnsignedKt#fromInt(I)I"

achates_tv_active_leaf "active:pitfall.PitCharUnsignedKt#fromInt(I)I:0" ["pitfall.PitCharUnsignedKt#fromInt(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromInt(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromInt(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromInt(I)I:0") "pitfall.PitCharUnsignedKt#fromInt(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharUnsignedKt#fromInt(I)I") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromInt(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromInt(I)I:0") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromInt(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromInt(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharUnsignedKt#fromInt(I)I" (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromInt(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharUnsignedKt#fromInt(I)I" (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromInt(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharUnsignedKt#fromInt(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharUnsignedKt#fromInt(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharUnsignedKt#fromInt(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromInt(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromInt(I)I:0") "pitfall.PitCharUnsignedKt#fromInt(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromInt(I)I:0") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromInt(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromInt(I)I:0") "pitfall.PitCharUnsignedKt#fromInt(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharUnsignedKt#fromInt(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharUnsignedKt#fromNegByte(B)I"

achates_tv_active_leaf "active:pitfall.PitCharUnsignedKt#fromNegByte(B)I:0" ["pitfall.PitCharUnsignedKt#fromNegByte(B)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromNegByte(B)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromNegByte(B)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromNegByte(B)I:0") "pitfall.PitCharUnsignedKt#fromNegByte(B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharUnsignedKt#fromNegByte(B)I") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromNegByte(B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromNegByte(B)I:0") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromNegByte(B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromNegByte(B)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharUnsignedKt#fromNegByte(B)I" (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromNegByte(B)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharUnsignedKt#fromNegByte(B)I" (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromNegByte(B)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharUnsignedKt#fromNegByte(B)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharUnsignedKt#fromNegByte(B)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharUnsignedKt#fromNegByte(B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromNegByte(B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromNegByte(B)I:0") "pitfall.PitCharUnsignedKt#fromNegByte(B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromNegByte(B)I:0") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromNegByte(B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromNegByte(B)I:0") "pitfall.PitCharUnsignedKt#fromNegByte(B)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharUnsignedKt#fromNegByte(B)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharUnsignedKt#fromShort(S)I"

achates_tv_active_leaf "active:pitfall.PitCharUnsignedKt#fromShort(S)I:0" ["pitfall.PitCharUnsignedKt#fromShort(S)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromShort(S)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromShort(S)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromShort(S)I:0") "pitfall.PitCharUnsignedKt#fromShort(S)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharUnsignedKt#fromShort(S)I") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromShort(S)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromShort(S)I:0") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromShort(S)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromShort(S)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharUnsignedKt#fromShort(S)I" (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromShort(S)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharUnsignedKt#fromShort(S)I" (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromShort(S)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharUnsignedKt#fromShort(S)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharUnsignedKt#fromShort(S)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharUnsignedKt#fromShort(S)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromShort(S)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromShort(S)I:0") "pitfall.PitCharUnsignedKt#fromShort(S)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromShort(S)I:0") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromShort(S)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#fromShort(S)I:0") "pitfall.PitCharUnsignedKt#fromShort(S)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharUnsignedKt#fromShort(S)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharUnsignedKt#loadAt([CI)I"

achates_tv_active_leaf "active:pitfall.PitCharUnsignedKt#loadAt([CI)I:0" ["pitfall.PitCharUnsignedKt#loadAt([CI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharUnsignedKt#loadAt([CI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharUnsignedKt#loadAt([CI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharUnsignedKt#loadAt([CI)I:0") "pitfall.PitCharUnsignedKt#loadAt([CI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharUnsignedKt#loadAt([CI)I") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#loadAt([CI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#loadAt([CI)I:0") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#loadAt([CI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#loadAt([CI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharUnsignedKt#loadAt([CI)I" (achates_tv_active% "active:pitfall.PitCharUnsignedKt#loadAt([CI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharUnsignedKt#loadAt([CI)I" (achates_tv_active% "active:pitfall.PitCharUnsignedKt#loadAt([CI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharUnsignedKt#loadAt([CI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharUnsignedKt#loadAt([CI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharUnsignedKt#loadAt([CI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#loadAt([CI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#loadAt([CI)I:0") "pitfall.PitCharUnsignedKt#loadAt([CI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#loadAt([CI)I:0") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#loadAt([CI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#loadAt([CI)I:0") "pitfall.PitCharUnsignedKt#loadAt([CI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharUnsignedKt#loadAt([CI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharUnsignedKt#loadNegative([CI)Z"

achates_tv_active_leaf "active:pitfall.PitCharUnsignedKt#loadNegative([CI)Z:0" ["pitfall.PitCharUnsignedKt#loadNegative([CI)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharUnsignedKt#loadNegative([CI)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharUnsignedKt#loadNegative([CI)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharUnsignedKt#loadNegative([CI)Z:0") "pitfall.PitCharUnsignedKt#loadNegative([CI)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharUnsignedKt#loadNegative([CI)Z") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#loadNegative([CI)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#loadNegative([CI)Z:0") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#loadNegative([CI)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#loadNegative([CI)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharUnsignedKt#loadNegative([CI)Z" (achates_tv_active% "active:pitfall.PitCharUnsignedKt#loadNegative([CI)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharUnsignedKt#loadNegative([CI)Z" (achates_tv_active% "active:pitfall.PitCharUnsignedKt#loadNegative([CI)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharUnsignedKt#loadNegative([CI)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharUnsignedKt#loadNegative([CI)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharUnsignedKt#loadNegative([CI)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#loadNegative([CI)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#loadNegative([CI)Z:0") "pitfall.PitCharUnsignedKt#loadNegative([CI)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#loadNegative([CI)Z:0") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#loadNegative([CI)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#loadNegative([CI)Z:0") "pitfall.PitCharUnsignedKt#loadNegative([CI)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCharUnsignedKt#loadNegative([CI)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharUnsignedKt#minusOneChar()C"

achates_tv_active_leaf "active:pitfall.PitCharUnsignedKt#minusOneChar()C:0" ["pitfall.PitCharUnsignedKt#minusOneChar()C"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharUnsignedKt#minusOneChar()C:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharUnsignedKt#minusOneChar()C:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharUnsignedKt#minusOneChar()C:0") "pitfall.PitCharUnsignedKt#minusOneChar()C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharUnsignedKt#minusOneChar()C") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#minusOneChar()C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#minusOneChar()C:0") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#minusOneChar()C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#minusOneChar()C:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharUnsignedKt#minusOneChar()C" (achates_tv_active% "active:pitfall.PitCharUnsignedKt#minusOneChar()C:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharUnsignedKt#minusOneChar()C" (achates_tv_active% "active:pitfall.PitCharUnsignedKt#minusOneChar()C:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharUnsignedKt#minusOneChar()C"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharUnsignedKt#minusOneChar()C"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharUnsignedKt#minusOneChar()C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#minusOneChar()C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#minusOneChar()C:0") "pitfall.PitCharUnsignedKt#minusOneChar()C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#minusOneChar()C:0") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#minusOneChar()C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#minusOneChar()C:0") "pitfall.PitCharUnsignedKt#minusOneChar()C"

achates_tv_words _root_.Ir.doc "pitfall.PitCharUnsignedKt#minusOneChar()C"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharUnsignedKt#neverNegative(C)Z"

achates_tv_active_leaf "active:pitfall.PitCharUnsignedKt#neverNegative(C)Z:0" ["pitfall.PitCharUnsignedKt#neverNegative(C)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharUnsignedKt#neverNegative(C)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharUnsignedKt#neverNegative(C)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharUnsignedKt#neverNegative(C)Z:0") "pitfall.PitCharUnsignedKt#neverNegative(C)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharUnsignedKt#neverNegative(C)Z") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#neverNegative(C)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#neverNegative(C)Z:0") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#neverNegative(C)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#neverNegative(C)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharUnsignedKt#neverNegative(C)Z" (achates_tv_active% "active:pitfall.PitCharUnsignedKt#neverNegative(C)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharUnsignedKt#neverNegative(C)Z" (achates_tv_active% "active:pitfall.PitCharUnsignedKt#neverNegative(C)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharUnsignedKt#neverNegative(C)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharUnsignedKt#neverNegative(C)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharUnsignedKt#neverNegative(C)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#neverNegative(C)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#neverNegative(C)Z:0") "pitfall.PitCharUnsignedKt#neverNegative(C)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#neverNegative(C)Z:0") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#neverNegative(C)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#neverNegative(C)Z:0") "pitfall.PitCharUnsignedKt#neverNegative(C)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCharUnsignedKt#neverNegative(C)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharUnsignedKt#shiftRight([CI)I"

achates_tv_active_leaf "active:pitfall.PitCharUnsignedKt#shiftRight([CI)I:0" ["pitfall.PitCharUnsignedKt#shiftRight([CI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharUnsignedKt#shiftRight([CI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharUnsignedKt#shiftRight([CI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharUnsignedKt#shiftRight([CI)I:0") "pitfall.PitCharUnsignedKt#shiftRight([CI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharUnsignedKt#shiftRight([CI)I") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#shiftRight([CI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#shiftRight([CI)I:0") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#shiftRight([CI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#shiftRight([CI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharUnsignedKt#shiftRight([CI)I" (achates_tv_active% "active:pitfall.PitCharUnsignedKt#shiftRight([CI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharUnsignedKt#shiftRight([CI)I" (achates_tv_active% "active:pitfall.PitCharUnsignedKt#shiftRight([CI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharUnsignedKt#shiftRight([CI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharUnsignedKt#shiftRight([CI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharUnsignedKt#shiftRight([CI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#shiftRight([CI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#shiftRight([CI)I:0") "pitfall.PitCharUnsignedKt#shiftRight([CI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#shiftRight([CI)I:0") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#shiftRight([CI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#shiftRight([CI)I:0") "pitfall.PitCharUnsignedKt#shiftRight([CI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharUnsignedKt#shiftRight([CI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharUnsignedKt#sum([C)I"

achates_tv_active_leaf "active:pitfall.PitCharUnsignedKt#sum([C)I:0" ["pitfall.PitCharUnsignedKt#sum([C)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharUnsignedKt#sum([C)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharUnsignedKt#sum([C)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharUnsignedKt#sum([C)I:0") "pitfall.PitCharUnsignedKt#sum([C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharUnsignedKt#sum([C)I") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#sum([C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#sum([C)I:0") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#sum([C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#sum([C)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharUnsignedKt#sum([C)I" (achates_tv_active% "active:pitfall.PitCharUnsignedKt#sum([C)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharUnsignedKt#sum([C)I" (achates_tv_active% "active:pitfall.PitCharUnsignedKt#sum([C)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharUnsignedKt#sum([C)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharUnsignedKt#sum([C)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharUnsignedKt#sum([C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#sum([C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#sum([C)I:0") "pitfall.PitCharUnsignedKt#sum([C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#sum([C)I:0") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#sum([C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#sum([C)I:0") "pitfall.PitCharUnsignedKt#sum([C)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharUnsignedKt#sum([C)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharUnsignedKt#toLong([CI)J"

achates_tv_active_leaf "active:pitfall.PitCharUnsignedKt#toLong([CI)J:0" ["pitfall.PitCharUnsignedKt#toLong([CI)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharUnsignedKt#toLong([CI)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharUnsignedKt#toLong([CI)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharUnsignedKt#toLong([CI)J:0") "pitfall.PitCharUnsignedKt#toLong([CI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharUnsignedKt#toLong([CI)J") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#toLong([CI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#toLong([CI)J:0") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#toLong([CI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#toLong([CI)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharUnsignedKt#toLong([CI)J" (achates_tv_active% "active:pitfall.PitCharUnsignedKt#toLong([CI)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharUnsignedKt#toLong([CI)J" (achates_tv_active% "active:pitfall.PitCharUnsignedKt#toLong([CI)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharUnsignedKt#toLong([CI)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharUnsignedKt#toLong([CI)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharUnsignedKt#toLong([CI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#toLong([CI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#toLong([CI)J:0") "pitfall.PitCharUnsignedKt#toLong([CI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#toLong([CI)J:0") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#toLong([CI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsignedKt#toLong([CI)J:0") "pitfall.PitCharUnsignedKt#toLong([CI)J"

achates_tv_words _root_.Ir.doc "pitfall.PitCharUnsignedKt#toLong([CI)J"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharUnsignedKt.sum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitCharUnsignedKt.sum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharUnsignedKt.sum.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharUnsignedKt#aboveHalf(C)Z" _root_.pitfall.PitCharUnsignedKt.aboveHalf

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharUnsignedKt#castMinusOne()I" _root_.pitfall.PitCharUnsignedKt.castMinusOne

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharUnsignedKt#castToLong(I)J" _root_.pitfall.PitCharUnsignedKt.castToLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharUnsignedKt#fromInt(I)I" _root_.pitfall.PitCharUnsignedKt.fromInt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharUnsignedKt#fromNegByte(B)I" _root_.pitfall.PitCharUnsignedKt.fromNegByte

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharUnsignedKt#fromShort(S)I" _root_.pitfall.PitCharUnsignedKt.fromShort

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharUnsignedKt#loadAt([CI)I" _root_.pitfall.PitCharUnsignedKt.loadAt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharUnsignedKt#loadNegative([CI)Z" _root_.pitfall.PitCharUnsignedKt.loadNegative

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharUnsignedKt#minusOneChar()C" _root_.pitfall.PitCharUnsignedKt.minusOneChar

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharUnsignedKt#neverNegative(C)Z" _root_.pitfall.PitCharUnsignedKt.neverNegative

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharUnsignedKt#shiftRight([CI)I" _root_.pitfall.PitCharUnsignedKt.shiftRight

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharUnsignedKt#sum([C)I" _root_.pitfall.PitCharUnsignedKt.sum

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharUnsignedKt#toLong([CI)J" _root_.pitfall.PitCharUnsignedKt.toLong

-- tv-method: "pitfall.PitCharUnsignedKt#aboveHalf(C)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmple,op.ofChar,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.C,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitCharUnsignedKt.aboveHalf.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharUnsignedKt#aboveHalf(C)Z" _root_.pitfall.PitCharUnsignedKt.aboveHalf [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharUnsignedKt#castMinusOne()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitCharUnsignedKt.castMinusOne.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharUnsignedKt#castMinusOne()I" _root_.pitfall.PitCharUnsignedKt.castMinusOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharUnsignedKt#castToLong(I)J"
-- tv-kinds: expr.conv,expr.load,op.i2c,op.i2l,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitCharUnsignedKt.castToLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharUnsignedKt#castToLong(I)J" _root_.pitfall.PitCharUnsignedKt.castToLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharUnsignedKt#fromInt(I)I"
-- tv-kinds: expr.conv,expr.load,op.i2c,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitCharUnsignedKt.fromInt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharUnsignedKt#fromInt(I)I" _root_.pitfall.PitCharUnsignedKt.fromInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharUnsignedKt#fromNegByte(B)I"
-- tv-kinds: expr.conv,expr.load,op.i2c,op.ofByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem pitfall.PitCharUnsignedKt.fromNegByte.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharUnsignedKt#fromNegByte(B)I" _root_.pitfall.PitCharUnsignedKt.fromNegByte [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharUnsignedKt#fromShort(S)I"
-- tv-kinds: expr.conv,expr.load,op.i2c,op.ofShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem pitfall.PitCharUnsignedKt.fromShort.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharUnsignedKt#fromShort(S)I" _root_.pitfall.PitCharUnsignedKt.fromShort [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsignedKt#loadAt([CI)I" _root_.pitfall.PitCharUnsignedKt.loadAt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsignedKt#loadAt([CI)I" _root_.pitfall.PitCharUnsignedKt.loadAt _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitCharUnsignedKt#loadAt([CI)I"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.C,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitCharUnsignedKt.loadAt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharUnsignedKt#loadAt([CI)I" _root_.pitfall.PitCharUnsignedKt.loadAt [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsignedKt#loadNegative([CI)Z" _root_.pitfall.PitCharUnsignedKt.loadNegative _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsignedKt#loadNegative([CI)Z" _root_.pitfall.PitCharUnsignedKt.loadNegative _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitCharUnsignedKt#loadNegative([CI)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.toBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.C,type.I,type.Z,type.arr
-- tv-covered: yes
theorem pitfall.PitCharUnsignedKt.loadNegative.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharUnsignedKt#loadNegative([CI)Z" _root_.pitfall.PitCharUnsignedKt.loadNegative [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharUnsignedKt#minusOneChar()C"
-- tv-kinds: expr.const,expr.conv,op.toChar,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharUnsignedKt.minusOneChar.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharUnsignedKt#minusOneChar()C" _root_.pitfall.PitCharUnsignedKt.minusOneChar [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharUnsignedKt#neverNegative(C)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.ofChar,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.C,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitCharUnsignedKt.neverNegative.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharUnsignedKt#neverNegative(C)Z" _root_.pitfall.PitCharUnsignedKt.neverNegative [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsignedKt#shiftRight([CI)I" _root_.pitfall.PitCharUnsignedKt.shiftRight _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsignedKt#shiftRight([CI)I" _root_.pitfall.PitCharUnsignedKt.shiftRight _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitCharUnsignedKt#shiftRight([CI)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishr,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.C,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitCharUnsignedKt.shiftRight.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharUnsignedKt#shiftRight([CI)I" _root_.pitfall.PitCharUnsignedKt.shiftRight [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsignedKt#sum([C)I" _root_.pitfall.PitCharUnsignedKt.sum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsignedKt#sum([C)I" _root_.pitfall.PitCharUnsignedKt.sum _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitCharUnsignedKt#sum([C)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.C,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitCharUnsignedKt.sum.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharUnsignedKt#sum([C)I" _root_.pitfall.PitCharUnsignedKt.sum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsignedKt#toLong([CI)J" _root_.pitfall.PitCharUnsignedKt.toLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsignedKt#toLong([CI)J" _root_.pitfall.PitCharUnsignedKt.toLong _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitCharUnsignedKt#toLong([CI)J"
-- tv-kinds: expr.conv,expr.load,op.i2l,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.C,type.I,type.J,type.arr
-- tv-covered: yes
theorem pitfall.PitCharUnsignedKt.toLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharUnsignedKt#toLong([CI)J" _root_.pitfall.PitCharUnsignedKt.toLong [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
