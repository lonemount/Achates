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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharUnsigned#aboveHalf(C)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharUnsigned#castMinusOne()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharUnsigned#castToLong(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharUnsigned#fromInt(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharUnsigned#fromNegByte(B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharUnsigned#fromShort(S)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharUnsigned#loadAt([CI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharUnsigned#loadNegative([CI)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharUnsigned#minusOneChar()C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharUnsigned#neverNegative(C)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharUnsigned#shiftRight([CI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharUnsigned#sum([C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharUnsigned#toLong([CI)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsigned#aboveHalf(C)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsigned#castMinusOne()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsigned#castToLong(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsigned#fromInt(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsigned#fromNegByte(B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsigned#fromShort(S)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsigned#loadAt([CI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsigned#loadNegative([CI)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsigned#minusOneChar()C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsigned#neverNegative(C)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsigned#shiftRight([CI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsigned#sum([C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsigned#toLong([CI)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharUnsigned#aboveHalf(C)Z"

achates_tv_active_leaf "active:pitfall.PitCharUnsigned#aboveHalf(C)Z:0" ["pitfall.PitCharUnsigned#aboveHalf(C)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharUnsigned#aboveHalf(C)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharUnsigned#aboveHalf(C)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharUnsigned#aboveHalf(C)Z:0") "pitfall.PitCharUnsigned#aboveHalf(C)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharUnsigned#aboveHalf(C)Z") (achates_tv_active% "active:pitfall.PitCharUnsigned#aboveHalf(C)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#aboveHalf(C)Z:0") (achates_tv_active% "active:pitfall.PitCharUnsigned#aboveHalf(C)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#aboveHalf(C)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharUnsigned#aboveHalf(C)Z" (achates_tv_active% "active:pitfall.PitCharUnsigned#aboveHalf(C)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharUnsigned#aboveHalf(C)Z" (achates_tv_active% "active:pitfall.PitCharUnsigned#aboveHalf(C)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharUnsigned#aboveHalf(C)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharUnsigned#aboveHalf(C)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharUnsigned#aboveHalf(C)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#aboveHalf(C)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#aboveHalf(C)Z:0") "pitfall.PitCharUnsigned#aboveHalf(C)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#aboveHalf(C)Z:0") (achates_tv_active% "active:pitfall.PitCharUnsigned#aboveHalf(C)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#aboveHalf(C)Z:0") "pitfall.PitCharUnsigned#aboveHalf(C)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCharUnsigned#aboveHalf(C)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharUnsigned#castMinusOne()I"

achates_tv_active_leaf "active:pitfall.PitCharUnsigned#castMinusOne()I:0" ["pitfall.PitCharUnsigned#castMinusOne()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharUnsigned#castMinusOne()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharUnsigned#castMinusOne()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharUnsigned#castMinusOne()I:0") "pitfall.PitCharUnsigned#castMinusOne()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharUnsigned#castMinusOne()I") (achates_tv_active% "active:pitfall.PitCharUnsigned#castMinusOne()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#castMinusOne()I:0") (achates_tv_active% "active:pitfall.PitCharUnsigned#castMinusOne()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#castMinusOne()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharUnsigned#castMinusOne()I" (achates_tv_active% "active:pitfall.PitCharUnsigned#castMinusOne()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharUnsigned#castMinusOne()I" (achates_tv_active% "active:pitfall.PitCharUnsigned#castMinusOne()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharUnsigned#castMinusOne()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharUnsigned#castMinusOne()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharUnsigned#castMinusOne()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#castMinusOne()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#castMinusOne()I:0") "pitfall.PitCharUnsigned#castMinusOne()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#castMinusOne()I:0") (achates_tv_active% "active:pitfall.PitCharUnsigned#castMinusOne()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#castMinusOne()I:0") "pitfall.PitCharUnsigned#castMinusOne()I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharUnsigned#castMinusOne()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharUnsigned#castToLong(I)J"

achates_tv_active_leaf "active:pitfall.PitCharUnsigned#castToLong(I)J:0" ["pitfall.PitCharUnsigned#castToLong(I)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharUnsigned#castToLong(I)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharUnsigned#castToLong(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharUnsigned#castToLong(I)J:0") "pitfall.PitCharUnsigned#castToLong(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharUnsigned#castToLong(I)J") (achates_tv_active% "active:pitfall.PitCharUnsigned#castToLong(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#castToLong(I)J:0") (achates_tv_active% "active:pitfall.PitCharUnsigned#castToLong(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#castToLong(I)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharUnsigned#castToLong(I)J" (achates_tv_active% "active:pitfall.PitCharUnsigned#castToLong(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharUnsigned#castToLong(I)J" (achates_tv_active% "active:pitfall.PitCharUnsigned#castToLong(I)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharUnsigned#castToLong(I)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharUnsigned#castToLong(I)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharUnsigned#castToLong(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#castToLong(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#castToLong(I)J:0") "pitfall.PitCharUnsigned#castToLong(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#castToLong(I)J:0") (achates_tv_active% "active:pitfall.PitCharUnsigned#castToLong(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#castToLong(I)J:0") "pitfall.PitCharUnsigned#castToLong(I)J"

achates_tv_words _root_.Ir.doc "pitfall.PitCharUnsigned#castToLong(I)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharUnsigned#fromInt(I)I"

achates_tv_active_leaf "active:pitfall.PitCharUnsigned#fromInt(I)I:0" ["pitfall.PitCharUnsigned#fromInt(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharUnsigned#fromInt(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharUnsigned#fromInt(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharUnsigned#fromInt(I)I:0") "pitfall.PitCharUnsigned#fromInt(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharUnsigned#fromInt(I)I") (achates_tv_active% "active:pitfall.PitCharUnsigned#fromInt(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#fromInt(I)I:0") (achates_tv_active% "active:pitfall.PitCharUnsigned#fromInt(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#fromInt(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharUnsigned#fromInt(I)I" (achates_tv_active% "active:pitfall.PitCharUnsigned#fromInt(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharUnsigned#fromInt(I)I" (achates_tv_active% "active:pitfall.PitCharUnsigned#fromInt(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharUnsigned#fromInt(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharUnsigned#fromInt(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharUnsigned#fromInt(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#fromInt(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#fromInt(I)I:0") "pitfall.PitCharUnsigned#fromInt(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#fromInt(I)I:0") (achates_tv_active% "active:pitfall.PitCharUnsigned#fromInt(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#fromInt(I)I:0") "pitfall.PitCharUnsigned#fromInt(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharUnsigned#fromInt(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharUnsigned#fromNegByte(B)I"

achates_tv_active_leaf "active:pitfall.PitCharUnsigned#fromNegByte(B)I:0" ["pitfall.PitCharUnsigned#fromNegByte(B)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharUnsigned#fromNegByte(B)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharUnsigned#fromNegByte(B)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharUnsigned#fromNegByte(B)I:0") "pitfall.PitCharUnsigned#fromNegByte(B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharUnsigned#fromNegByte(B)I") (achates_tv_active% "active:pitfall.PitCharUnsigned#fromNegByte(B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#fromNegByte(B)I:0") (achates_tv_active% "active:pitfall.PitCharUnsigned#fromNegByte(B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#fromNegByte(B)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharUnsigned#fromNegByte(B)I" (achates_tv_active% "active:pitfall.PitCharUnsigned#fromNegByte(B)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharUnsigned#fromNegByte(B)I" (achates_tv_active% "active:pitfall.PitCharUnsigned#fromNegByte(B)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharUnsigned#fromNegByte(B)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharUnsigned#fromNegByte(B)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharUnsigned#fromNegByte(B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#fromNegByte(B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#fromNegByte(B)I:0") "pitfall.PitCharUnsigned#fromNegByte(B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#fromNegByte(B)I:0") (achates_tv_active% "active:pitfall.PitCharUnsigned#fromNegByte(B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#fromNegByte(B)I:0") "pitfall.PitCharUnsigned#fromNegByte(B)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharUnsigned#fromNegByte(B)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharUnsigned#fromShort(S)I"

achates_tv_active_leaf "active:pitfall.PitCharUnsigned#fromShort(S)I:0" ["pitfall.PitCharUnsigned#fromShort(S)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharUnsigned#fromShort(S)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharUnsigned#fromShort(S)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharUnsigned#fromShort(S)I:0") "pitfall.PitCharUnsigned#fromShort(S)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharUnsigned#fromShort(S)I") (achates_tv_active% "active:pitfall.PitCharUnsigned#fromShort(S)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#fromShort(S)I:0") (achates_tv_active% "active:pitfall.PitCharUnsigned#fromShort(S)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#fromShort(S)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharUnsigned#fromShort(S)I" (achates_tv_active% "active:pitfall.PitCharUnsigned#fromShort(S)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharUnsigned#fromShort(S)I" (achates_tv_active% "active:pitfall.PitCharUnsigned#fromShort(S)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharUnsigned#fromShort(S)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharUnsigned#fromShort(S)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharUnsigned#fromShort(S)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#fromShort(S)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#fromShort(S)I:0") "pitfall.PitCharUnsigned#fromShort(S)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#fromShort(S)I:0") (achates_tv_active% "active:pitfall.PitCharUnsigned#fromShort(S)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#fromShort(S)I:0") "pitfall.PitCharUnsigned#fromShort(S)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharUnsigned#fromShort(S)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharUnsigned#loadAt([CI)I"

achates_tv_active_leaf "active:pitfall.PitCharUnsigned#loadAt([CI)I:0" ["pitfall.PitCharUnsigned#loadAt([CI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharUnsigned#loadAt([CI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharUnsigned#loadAt([CI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharUnsigned#loadAt([CI)I:0") "pitfall.PitCharUnsigned#loadAt([CI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharUnsigned#loadAt([CI)I") (achates_tv_active% "active:pitfall.PitCharUnsigned#loadAt([CI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#loadAt([CI)I:0") (achates_tv_active% "active:pitfall.PitCharUnsigned#loadAt([CI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#loadAt([CI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharUnsigned#loadAt([CI)I" (achates_tv_active% "active:pitfall.PitCharUnsigned#loadAt([CI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharUnsigned#loadAt([CI)I" (achates_tv_active% "active:pitfall.PitCharUnsigned#loadAt([CI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharUnsigned#loadAt([CI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharUnsigned#loadAt([CI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharUnsigned#loadAt([CI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#loadAt([CI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#loadAt([CI)I:0") "pitfall.PitCharUnsigned#loadAt([CI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#loadAt([CI)I:0") (achates_tv_active% "active:pitfall.PitCharUnsigned#loadAt([CI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#loadAt([CI)I:0") "pitfall.PitCharUnsigned#loadAt([CI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharUnsigned#loadAt([CI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharUnsigned#loadNegative([CI)Z"

achates_tv_active_leaf "active:pitfall.PitCharUnsigned#loadNegative([CI)Z:0" ["pitfall.PitCharUnsigned#loadNegative([CI)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharUnsigned#loadNegative([CI)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharUnsigned#loadNegative([CI)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharUnsigned#loadNegative([CI)Z:0") "pitfall.PitCharUnsigned#loadNegative([CI)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharUnsigned#loadNegative([CI)Z") (achates_tv_active% "active:pitfall.PitCharUnsigned#loadNegative([CI)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#loadNegative([CI)Z:0") (achates_tv_active% "active:pitfall.PitCharUnsigned#loadNegative([CI)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#loadNegative([CI)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharUnsigned#loadNegative([CI)Z" (achates_tv_active% "active:pitfall.PitCharUnsigned#loadNegative([CI)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharUnsigned#loadNegative([CI)Z" (achates_tv_active% "active:pitfall.PitCharUnsigned#loadNegative([CI)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharUnsigned#loadNegative([CI)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharUnsigned#loadNegative([CI)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharUnsigned#loadNegative([CI)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#loadNegative([CI)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#loadNegative([CI)Z:0") "pitfall.PitCharUnsigned#loadNegative([CI)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#loadNegative([CI)Z:0") (achates_tv_active% "active:pitfall.PitCharUnsigned#loadNegative([CI)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#loadNegative([CI)Z:0") "pitfall.PitCharUnsigned#loadNegative([CI)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCharUnsigned#loadNegative([CI)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharUnsigned#minusOneChar()C"

achates_tv_active_leaf "active:pitfall.PitCharUnsigned#minusOneChar()C:0" ["pitfall.PitCharUnsigned#minusOneChar()C"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharUnsigned#minusOneChar()C:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharUnsigned#minusOneChar()C:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharUnsigned#minusOneChar()C:0") "pitfall.PitCharUnsigned#minusOneChar()C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharUnsigned#minusOneChar()C") (achates_tv_active% "active:pitfall.PitCharUnsigned#minusOneChar()C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#minusOneChar()C:0") (achates_tv_active% "active:pitfall.PitCharUnsigned#minusOneChar()C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#minusOneChar()C:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharUnsigned#minusOneChar()C" (achates_tv_active% "active:pitfall.PitCharUnsigned#minusOneChar()C:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharUnsigned#minusOneChar()C" (achates_tv_active% "active:pitfall.PitCharUnsigned#minusOneChar()C:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharUnsigned#minusOneChar()C"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharUnsigned#minusOneChar()C"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharUnsigned#minusOneChar()C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#minusOneChar()C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#minusOneChar()C:0") "pitfall.PitCharUnsigned#minusOneChar()C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#minusOneChar()C:0") (achates_tv_active% "active:pitfall.PitCharUnsigned#minusOneChar()C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#minusOneChar()C:0") "pitfall.PitCharUnsigned#minusOneChar()C"

achates_tv_words _root_.Ir.doc "pitfall.PitCharUnsigned#minusOneChar()C"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharUnsigned#neverNegative(C)Z"

achates_tv_active_leaf "active:pitfall.PitCharUnsigned#neverNegative(C)Z:0" ["pitfall.PitCharUnsigned#neverNegative(C)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharUnsigned#neverNegative(C)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharUnsigned#neverNegative(C)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharUnsigned#neverNegative(C)Z:0") "pitfall.PitCharUnsigned#neverNegative(C)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharUnsigned#neverNegative(C)Z") (achates_tv_active% "active:pitfall.PitCharUnsigned#neverNegative(C)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#neverNegative(C)Z:0") (achates_tv_active% "active:pitfall.PitCharUnsigned#neverNegative(C)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#neverNegative(C)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharUnsigned#neverNegative(C)Z" (achates_tv_active% "active:pitfall.PitCharUnsigned#neverNegative(C)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharUnsigned#neverNegative(C)Z" (achates_tv_active% "active:pitfall.PitCharUnsigned#neverNegative(C)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharUnsigned#neverNegative(C)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharUnsigned#neverNegative(C)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharUnsigned#neverNegative(C)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#neverNegative(C)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#neverNegative(C)Z:0") "pitfall.PitCharUnsigned#neverNegative(C)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#neverNegative(C)Z:0") (achates_tv_active% "active:pitfall.PitCharUnsigned#neverNegative(C)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#neverNegative(C)Z:0") "pitfall.PitCharUnsigned#neverNegative(C)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitCharUnsigned#neverNegative(C)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharUnsigned#shiftRight([CI)I"

achates_tv_active_leaf "active:pitfall.PitCharUnsigned#shiftRight([CI)I:0" ["pitfall.PitCharUnsigned#shiftRight([CI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharUnsigned#shiftRight([CI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharUnsigned#shiftRight([CI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharUnsigned#shiftRight([CI)I:0") "pitfall.PitCharUnsigned#shiftRight([CI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharUnsigned#shiftRight([CI)I") (achates_tv_active% "active:pitfall.PitCharUnsigned#shiftRight([CI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#shiftRight([CI)I:0") (achates_tv_active% "active:pitfall.PitCharUnsigned#shiftRight([CI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#shiftRight([CI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharUnsigned#shiftRight([CI)I" (achates_tv_active% "active:pitfall.PitCharUnsigned#shiftRight([CI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharUnsigned#shiftRight([CI)I" (achates_tv_active% "active:pitfall.PitCharUnsigned#shiftRight([CI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharUnsigned#shiftRight([CI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharUnsigned#shiftRight([CI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharUnsigned#shiftRight([CI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#shiftRight([CI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#shiftRight([CI)I:0") "pitfall.PitCharUnsigned#shiftRight([CI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#shiftRight([CI)I:0") (achates_tv_active% "active:pitfall.PitCharUnsigned#shiftRight([CI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#shiftRight([CI)I:0") "pitfall.PitCharUnsigned#shiftRight([CI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharUnsigned#shiftRight([CI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharUnsigned#sum([C)I"

achates_tv_active_leaf "active:pitfall.PitCharUnsigned#sum([C)I:0" ["pitfall.PitCharUnsigned#sum([C)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharUnsigned#sum([C)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharUnsigned#sum([C)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharUnsigned#sum([C)I:0") "pitfall.PitCharUnsigned#sum([C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharUnsigned#sum([C)I") (achates_tv_active% "active:pitfall.PitCharUnsigned#sum([C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#sum([C)I:0") (achates_tv_active% "active:pitfall.PitCharUnsigned#sum([C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#sum([C)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharUnsigned#sum([C)I" (achates_tv_active% "active:pitfall.PitCharUnsigned#sum([C)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharUnsigned#sum([C)I" (achates_tv_active% "active:pitfall.PitCharUnsigned#sum([C)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharUnsigned#sum([C)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharUnsigned#sum([C)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharUnsigned#sum([C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#sum([C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#sum([C)I:0") "pitfall.PitCharUnsigned#sum([C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#sum([C)I:0") (achates_tv_active% "active:pitfall.PitCharUnsigned#sum([C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#sum([C)I:0") "pitfall.PitCharUnsigned#sum([C)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharUnsigned#sum([C)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharUnsigned#toLong([CI)J"

achates_tv_active_leaf "active:pitfall.PitCharUnsigned#toLong([CI)J:0" ["pitfall.PitCharUnsigned#toLong([CI)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharUnsigned#toLong([CI)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharUnsigned#toLong([CI)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharUnsigned#toLong([CI)J:0") "pitfall.PitCharUnsigned#toLong([CI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharUnsigned#toLong([CI)J") (achates_tv_active% "active:pitfall.PitCharUnsigned#toLong([CI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#toLong([CI)J:0") (achates_tv_active% "active:pitfall.PitCharUnsigned#toLong([CI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#toLong([CI)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharUnsigned#toLong([CI)J" (achates_tv_active% "active:pitfall.PitCharUnsigned#toLong([CI)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharUnsigned#toLong([CI)J" (achates_tv_active% "active:pitfall.PitCharUnsigned#toLong([CI)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharUnsigned#toLong([CI)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharUnsigned#toLong([CI)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharUnsigned#toLong([CI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#toLong([CI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#toLong([CI)J:0") "pitfall.PitCharUnsigned#toLong([CI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#toLong([CI)J:0") (achates_tv_active% "active:pitfall.PitCharUnsigned#toLong([CI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharUnsigned#toLong([CI)J:0") "pitfall.PitCharUnsigned#toLong([CI)J"

achates_tv_words _root_.Ir.doc "pitfall.PitCharUnsigned#toLong([CI)J"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharUnsigned.sum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitCharUnsigned.sum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharUnsigned.sum.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharUnsigned#aboveHalf(C)Z" _root_.pitfall.PitCharUnsigned.aboveHalf

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharUnsigned#castMinusOne()I" _root_.pitfall.PitCharUnsigned.castMinusOne

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharUnsigned#castToLong(I)J" _root_.pitfall.PitCharUnsigned.castToLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharUnsigned#fromInt(I)I" _root_.pitfall.PitCharUnsigned.fromInt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharUnsigned#fromNegByte(B)I" _root_.pitfall.PitCharUnsigned.fromNegByte

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharUnsigned#fromShort(S)I" _root_.pitfall.PitCharUnsigned.fromShort

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharUnsigned#loadAt([CI)I" _root_.pitfall.PitCharUnsigned.loadAt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharUnsigned#loadNegative([CI)Z" _root_.pitfall.PitCharUnsigned.loadNegative

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharUnsigned#minusOneChar()C" _root_.pitfall.PitCharUnsigned.minusOneChar

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharUnsigned#neverNegative(C)Z" _root_.pitfall.PitCharUnsigned.neverNegative

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharUnsigned#shiftRight([CI)I" _root_.pitfall.PitCharUnsigned.shiftRight

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharUnsigned#sum([C)I" _root_.pitfall.PitCharUnsigned.sum

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharUnsigned#toLong([CI)J" _root_.pitfall.PitCharUnsigned.toLong

-- tv-method: "pitfall.PitCharUnsigned#aboveHalf(C)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmple,op.ofChar,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.C,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitCharUnsigned.aboveHalf.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharUnsigned#aboveHalf(C)Z" _root_.pitfall.PitCharUnsigned.aboveHalf [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharUnsigned#castMinusOne()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitCharUnsigned.castMinusOne.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharUnsigned#castMinusOne()I" _root_.pitfall.PitCharUnsigned.castMinusOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharUnsigned#castToLong(I)J"
-- tv-kinds: expr.conv,expr.load,op.i2c,op.i2l,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitCharUnsigned.castToLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharUnsigned#castToLong(I)J" _root_.pitfall.PitCharUnsigned.castToLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharUnsigned#fromInt(I)I"
-- tv-kinds: expr.conv,expr.load,op.i2c,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitCharUnsigned.fromInt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharUnsigned#fromInt(I)I" _root_.pitfall.PitCharUnsigned.fromInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharUnsigned#fromNegByte(B)I"
-- tv-kinds: expr.conv,expr.load,op.i2c,op.ofByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem pitfall.PitCharUnsigned.fromNegByte.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharUnsigned#fromNegByte(B)I" _root_.pitfall.PitCharUnsigned.fromNegByte [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharUnsigned#fromShort(S)I"
-- tv-kinds: expr.conv,expr.load,op.i2c,op.ofShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem pitfall.PitCharUnsigned.fromShort.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharUnsigned#fromShort(S)I" _root_.pitfall.PitCharUnsigned.fromShort [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsigned#loadAt([CI)I" _root_.pitfall.PitCharUnsigned.loadAt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsigned#loadAt([CI)I" _root_.pitfall.PitCharUnsigned.loadAt _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitCharUnsigned#loadAt([CI)I"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.C,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitCharUnsigned.loadAt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharUnsigned#loadAt([CI)I" _root_.pitfall.PitCharUnsigned.loadAt [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsigned#loadNegative([CI)Z" _root_.pitfall.PitCharUnsigned.loadNegative _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsigned#loadNegative([CI)Z" _root_.pitfall.PitCharUnsigned.loadNegative _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitCharUnsigned#loadNegative([CI)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.toBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.C,type.I,type.Z,type.arr
-- tv-covered: yes
theorem pitfall.PitCharUnsigned.loadNegative.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharUnsigned#loadNegative([CI)Z" _root_.pitfall.PitCharUnsigned.loadNegative [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharUnsigned#minusOneChar()C"
-- tv-kinds: expr.const,expr.conv,op.toChar,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharUnsigned.minusOneChar.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharUnsigned#minusOneChar()C" _root_.pitfall.PitCharUnsigned.minusOneChar [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharUnsigned#neverNegative(C)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.ofChar,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.C,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitCharUnsigned.neverNegative.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharUnsigned#neverNegative(C)Z" _root_.pitfall.PitCharUnsigned.neverNegative [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsigned#shiftRight([CI)I" _root_.pitfall.PitCharUnsigned.shiftRight _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsigned#shiftRight([CI)I" _root_.pitfall.PitCharUnsigned.shiftRight _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitCharUnsigned#shiftRight([CI)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishr,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.C,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitCharUnsigned.shiftRight.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharUnsigned#shiftRight([CI)I" _root_.pitfall.PitCharUnsigned.shiftRight [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsigned#sum([C)I" _root_.pitfall.PitCharUnsigned.sum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsigned#sum([C)I" _root_.pitfall.PitCharUnsigned.sum _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitCharUnsigned#sum([C)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.C,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitCharUnsigned.sum.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharUnsigned#sum([C)I" _root_.pitfall.PitCharUnsigned.sum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsigned#toLong([CI)J" _root_.pitfall.PitCharUnsigned.toLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharUnsigned#toLong([CI)J" _root_.pitfall.PitCharUnsigned.toLong _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitCharUnsigned#toLong([CI)J"
-- tv-kinds: expr.conv,expr.load,op.i2l,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.C,type.I,type.J,type.arr
-- tv-covered: yes
theorem pitfall.PitCharUnsigned.toLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharUnsigned#toLong([CI)J" _root_.pitfall.PitCharUnsigned.toLong [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
