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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 13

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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNarrowChainKt#byteOfChar(C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNarrowChainKt#byteOfLong(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNarrowChainKt#byteOfShort(S)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNarrowChainKt#byteShortChar(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNarrowChainKt#charByte(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNarrowChainKt#charOfByte(B)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNarrowChainKt#charOfLong(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNarrowChainKt#charOfShort(S)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNarrowChainKt#charShortByte(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNarrowChainKt#intOfLongOfInt(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNarrowChainKt#shortChar(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNarrowChainKt#shortOfChar(C)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNarrowChainKt#shortOfLong(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNarrowChainKt#widenNarrowWiden(I)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNarrowChainKt#byteOfChar(C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNarrowChainKt#byteOfLong(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNarrowChainKt#byteOfShort(S)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNarrowChainKt#byteShortChar(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNarrowChainKt#charByte(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNarrowChainKt#charOfByte(B)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNarrowChainKt#charOfLong(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNarrowChainKt#charOfShort(S)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNarrowChainKt#charShortByte(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNarrowChainKt#intOfLongOfInt(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNarrowChainKt#shortChar(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNarrowChainKt#shortOfChar(C)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNarrowChainKt#shortOfLong(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNarrowChainKt#widenNarrowWiden(I)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNarrowChainKt#byteOfChar(C)I"

achates_tv_active_leaf "active:pitfall.PitNarrowChainKt#byteOfChar(C)I:0" ["pitfall.PitNarrowChainKt#byteOfChar(C)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfChar(C)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfChar(C)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfChar(C)I:0") "pitfall.PitNarrowChainKt#byteOfChar(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNarrowChainKt#byteOfChar(C)I") (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfChar(C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfChar(C)I:0") (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfChar(C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfChar(C)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNarrowChainKt#byteOfChar(C)I" (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfChar(C)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNarrowChainKt#byteOfChar(C)I" (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfChar(C)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNarrowChainKt#byteOfChar(C)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNarrowChainKt#byteOfChar(C)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNarrowChainKt#byteOfChar(C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfChar(C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfChar(C)I:0") "pitfall.PitNarrowChainKt#byteOfChar(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfChar(C)I:0") (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfChar(C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfChar(C)I:0") "pitfall.PitNarrowChainKt#byteOfChar(C)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNarrowChainKt#byteOfChar(C)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNarrowChainKt#byteOfLong(J)I"

achates_tv_active_leaf "active:pitfall.PitNarrowChainKt#byteOfLong(J)I:0" ["pitfall.PitNarrowChainKt#byteOfLong(J)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfLong(J)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfLong(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfLong(J)I:0") "pitfall.PitNarrowChainKt#byteOfLong(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNarrowChainKt#byteOfLong(J)I") (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfLong(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfLong(J)I:0") (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfLong(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfLong(J)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNarrowChainKt#byteOfLong(J)I" (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfLong(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNarrowChainKt#byteOfLong(J)I" (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfLong(J)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNarrowChainKt#byteOfLong(J)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNarrowChainKt#byteOfLong(J)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNarrowChainKt#byteOfLong(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfLong(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfLong(J)I:0") "pitfall.PitNarrowChainKt#byteOfLong(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfLong(J)I:0") (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfLong(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfLong(J)I:0") "pitfall.PitNarrowChainKt#byteOfLong(J)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNarrowChainKt#byteOfLong(J)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNarrowChainKt#byteOfShort(S)B"

achates_tv_active_leaf "active:pitfall.PitNarrowChainKt#byteOfShort(S)B:0" ["pitfall.PitNarrowChainKt#byteOfShort(S)B"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfShort(S)B:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfShort(S)B:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfShort(S)B:0") "pitfall.PitNarrowChainKt#byteOfShort(S)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNarrowChainKt#byteOfShort(S)B") (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfShort(S)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfShort(S)B:0") (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfShort(S)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfShort(S)B:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNarrowChainKt#byteOfShort(S)B" (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfShort(S)B:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNarrowChainKt#byteOfShort(S)B" (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfShort(S)B:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNarrowChainKt#byteOfShort(S)B"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNarrowChainKt#byteOfShort(S)B"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNarrowChainKt#byteOfShort(S)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfShort(S)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfShort(S)B:0") "pitfall.PitNarrowChainKt#byteOfShort(S)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfShort(S)B:0") (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfShort(S)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteOfShort(S)B:0") "pitfall.PitNarrowChainKt#byteOfShort(S)B"

achates_tv_words _root_.Ir.doc "pitfall.PitNarrowChainKt#byteOfShort(S)B"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNarrowChainKt#byteShortChar(I)I"

achates_tv_active_leaf "active:pitfall.PitNarrowChainKt#byteShortChar(I)I:0" ["pitfall.PitNarrowChainKt#byteShortChar(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteShortChar(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteShortChar(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteShortChar(I)I:0") "pitfall.PitNarrowChainKt#byteShortChar(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNarrowChainKt#byteShortChar(I)I") (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteShortChar(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteShortChar(I)I:0") (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteShortChar(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteShortChar(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNarrowChainKt#byteShortChar(I)I" (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteShortChar(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNarrowChainKt#byteShortChar(I)I" (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteShortChar(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNarrowChainKt#byteShortChar(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNarrowChainKt#byteShortChar(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNarrowChainKt#byteShortChar(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteShortChar(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteShortChar(I)I:0") "pitfall.PitNarrowChainKt#byteShortChar(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteShortChar(I)I:0") (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteShortChar(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#byteShortChar(I)I:0") "pitfall.PitNarrowChainKt#byteShortChar(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNarrowChainKt#byteShortChar(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNarrowChainKt#charByte(I)I"

achates_tv_active_leaf "active:pitfall.PitNarrowChainKt#charByte(I)I:0" ["pitfall.PitNarrowChainKt#charByte(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNarrowChainKt#charByte(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNarrowChainKt#charByte(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNarrowChainKt#charByte(I)I:0") "pitfall.PitNarrowChainKt#charByte(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNarrowChainKt#charByte(I)I") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charByte(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charByte(I)I:0") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charByte(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charByte(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNarrowChainKt#charByte(I)I" (achates_tv_active% "active:pitfall.PitNarrowChainKt#charByte(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNarrowChainKt#charByte(I)I" (achates_tv_active% "active:pitfall.PitNarrowChainKt#charByte(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNarrowChainKt#charByte(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNarrowChainKt#charByte(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNarrowChainKt#charByte(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charByte(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charByte(I)I:0") "pitfall.PitNarrowChainKt#charByte(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charByte(I)I:0") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charByte(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charByte(I)I:0") "pitfall.PitNarrowChainKt#charByte(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNarrowChainKt#charByte(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNarrowChainKt#charOfByte(B)C"

achates_tv_active_leaf "active:pitfall.PitNarrowChainKt#charOfByte(B)C:0" ["pitfall.PitNarrowChainKt#charOfByte(B)C"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfByte(B)C:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfByte(B)C:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfByte(B)C:0") "pitfall.PitNarrowChainKt#charOfByte(B)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNarrowChainKt#charOfByte(B)C") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfByte(B)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfByte(B)C:0") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfByte(B)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfByte(B)C:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNarrowChainKt#charOfByte(B)C" (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfByte(B)C:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNarrowChainKt#charOfByte(B)C" (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfByte(B)C:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNarrowChainKt#charOfByte(B)C"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNarrowChainKt#charOfByte(B)C"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNarrowChainKt#charOfByte(B)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfByte(B)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfByte(B)C:0") "pitfall.PitNarrowChainKt#charOfByte(B)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfByte(B)C:0") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfByte(B)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfByte(B)C:0") "pitfall.PitNarrowChainKt#charOfByte(B)C"

achates_tv_words _root_.Ir.doc "pitfall.PitNarrowChainKt#charOfByte(B)C"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNarrowChainKt#charOfLong(J)I"

achates_tv_active_leaf "active:pitfall.PitNarrowChainKt#charOfLong(J)I:0" ["pitfall.PitNarrowChainKt#charOfLong(J)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfLong(J)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfLong(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfLong(J)I:0") "pitfall.PitNarrowChainKt#charOfLong(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNarrowChainKt#charOfLong(J)I") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfLong(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfLong(J)I:0") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfLong(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfLong(J)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNarrowChainKt#charOfLong(J)I" (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfLong(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNarrowChainKt#charOfLong(J)I" (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfLong(J)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNarrowChainKt#charOfLong(J)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNarrowChainKt#charOfLong(J)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNarrowChainKt#charOfLong(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfLong(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfLong(J)I:0") "pitfall.PitNarrowChainKt#charOfLong(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfLong(J)I:0") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfLong(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfLong(J)I:0") "pitfall.PitNarrowChainKt#charOfLong(J)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNarrowChainKt#charOfLong(J)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNarrowChainKt#charOfShort(S)C"

achates_tv_active_leaf "active:pitfall.PitNarrowChainKt#charOfShort(S)C:0" ["pitfall.PitNarrowChainKt#charOfShort(S)C"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfShort(S)C:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfShort(S)C:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfShort(S)C:0") "pitfall.PitNarrowChainKt#charOfShort(S)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNarrowChainKt#charOfShort(S)C") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfShort(S)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfShort(S)C:0") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfShort(S)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfShort(S)C:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNarrowChainKt#charOfShort(S)C" (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfShort(S)C:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNarrowChainKt#charOfShort(S)C" (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfShort(S)C:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNarrowChainKt#charOfShort(S)C"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNarrowChainKt#charOfShort(S)C"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNarrowChainKt#charOfShort(S)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfShort(S)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfShort(S)C:0") "pitfall.PitNarrowChainKt#charOfShort(S)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfShort(S)C:0") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfShort(S)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charOfShort(S)C:0") "pitfall.PitNarrowChainKt#charOfShort(S)C"

achates_tv_words _root_.Ir.doc "pitfall.PitNarrowChainKt#charOfShort(S)C"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNarrowChainKt#charShortByte(I)I"

achates_tv_active_leaf "active:pitfall.PitNarrowChainKt#charShortByte(I)I:0" ["pitfall.PitNarrowChainKt#charShortByte(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNarrowChainKt#charShortByte(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNarrowChainKt#charShortByte(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNarrowChainKt#charShortByte(I)I:0") "pitfall.PitNarrowChainKt#charShortByte(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNarrowChainKt#charShortByte(I)I") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charShortByte(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charShortByte(I)I:0") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charShortByte(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charShortByte(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNarrowChainKt#charShortByte(I)I" (achates_tv_active% "active:pitfall.PitNarrowChainKt#charShortByte(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNarrowChainKt#charShortByte(I)I" (achates_tv_active% "active:pitfall.PitNarrowChainKt#charShortByte(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNarrowChainKt#charShortByte(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNarrowChainKt#charShortByte(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNarrowChainKt#charShortByte(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charShortByte(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charShortByte(I)I:0") "pitfall.PitNarrowChainKt#charShortByte(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charShortByte(I)I:0") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charShortByte(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#charShortByte(I)I:0") "pitfall.PitNarrowChainKt#charShortByte(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNarrowChainKt#charShortByte(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNarrowChainKt#intOfLongOfInt(I)I"

achates_tv_active_leaf "active:pitfall.PitNarrowChainKt#intOfLongOfInt(I)I:0" ["pitfall.PitNarrowChainKt#intOfLongOfInt(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNarrowChainKt#intOfLongOfInt(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNarrowChainKt#intOfLongOfInt(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNarrowChainKt#intOfLongOfInt(I)I:0") "pitfall.PitNarrowChainKt#intOfLongOfInt(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNarrowChainKt#intOfLongOfInt(I)I") (achates_tv_active% "active:pitfall.PitNarrowChainKt#intOfLongOfInt(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#intOfLongOfInt(I)I:0") (achates_tv_active% "active:pitfall.PitNarrowChainKt#intOfLongOfInt(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#intOfLongOfInt(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNarrowChainKt#intOfLongOfInt(I)I" (achates_tv_active% "active:pitfall.PitNarrowChainKt#intOfLongOfInt(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNarrowChainKt#intOfLongOfInt(I)I" (achates_tv_active% "active:pitfall.PitNarrowChainKt#intOfLongOfInt(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNarrowChainKt#intOfLongOfInt(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNarrowChainKt#intOfLongOfInt(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNarrowChainKt#intOfLongOfInt(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#intOfLongOfInt(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#intOfLongOfInt(I)I:0") "pitfall.PitNarrowChainKt#intOfLongOfInt(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#intOfLongOfInt(I)I:0") (achates_tv_active% "active:pitfall.PitNarrowChainKt#intOfLongOfInt(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#intOfLongOfInt(I)I:0") "pitfall.PitNarrowChainKt#intOfLongOfInt(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNarrowChainKt#intOfLongOfInt(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNarrowChainKt#shortChar(I)I"

achates_tv_active_leaf "active:pitfall.PitNarrowChainKt#shortChar(I)I:0" ["pitfall.PitNarrowChainKt#shortChar(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortChar(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortChar(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortChar(I)I:0") "pitfall.PitNarrowChainKt#shortChar(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNarrowChainKt#shortChar(I)I") (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortChar(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortChar(I)I:0") (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortChar(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortChar(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNarrowChainKt#shortChar(I)I" (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortChar(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNarrowChainKt#shortChar(I)I" (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortChar(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNarrowChainKt#shortChar(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNarrowChainKt#shortChar(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNarrowChainKt#shortChar(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortChar(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortChar(I)I:0") "pitfall.PitNarrowChainKt#shortChar(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortChar(I)I:0") (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortChar(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortChar(I)I:0") "pitfall.PitNarrowChainKt#shortChar(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNarrowChainKt#shortChar(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNarrowChainKt#shortOfChar(C)S"

achates_tv_active_leaf "active:pitfall.PitNarrowChainKt#shortOfChar(C)S:0" ["pitfall.PitNarrowChainKt#shortOfChar(C)S"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortOfChar(C)S:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortOfChar(C)S:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortOfChar(C)S:0") "pitfall.PitNarrowChainKt#shortOfChar(C)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNarrowChainKt#shortOfChar(C)S") (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortOfChar(C)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortOfChar(C)S:0") (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortOfChar(C)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortOfChar(C)S:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNarrowChainKt#shortOfChar(C)S" (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortOfChar(C)S:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNarrowChainKt#shortOfChar(C)S" (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortOfChar(C)S:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNarrowChainKt#shortOfChar(C)S"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNarrowChainKt#shortOfChar(C)S"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNarrowChainKt#shortOfChar(C)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortOfChar(C)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortOfChar(C)S:0") "pitfall.PitNarrowChainKt#shortOfChar(C)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortOfChar(C)S:0") (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortOfChar(C)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortOfChar(C)S:0") "pitfall.PitNarrowChainKt#shortOfChar(C)S"

achates_tv_words _root_.Ir.doc "pitfall.PitNarrowChainKt#shortOfChar(C)S"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNarrowChainKt#shortOfLong(J)I"

achates_tv_active_leaf "active:pitfall.PitNarrowChainKt#shortOfLong(J)I:0" ["pitfall.PitNarrowChainKt#shortOfLong(J)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortOfLong(J)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortOfLong(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortOfLong(J)I:0") "pitfall.PitNarrowChainKt#shortOfLong(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNarrowChainKt#shortOfLong(J)I") (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortOfLong(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortOfLong(J)I:0") (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortOfLong(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortOfLong(J)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNarrowChainKt#shortOfLong(J)I" (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortOfLong(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNarrowChainKt#shortOfLong(J)I" (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortOfLong(J)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNarrowChainKt#shortOfLong(J)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNarrowChainKt#shortOfLong(J)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNarrowChainKt#shortOfLong(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortOfLong(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortOfLong(J)I:0") "pitfall.PitNarrowChainKt#shortOfLong(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortOfLong(J)I:0") (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortOfLong(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#shortOfLong(J)I:0") "pitfall.PitNarrowChainKt#shortOfLong(J)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNarrowChainKt#shortOfLong(J)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNarrowChainKt#widenNarrowWiden(I)J"

achates_tv_active_leaf "active:pitfall.PitNarrowChainKt#widenNarrowWiden(I)J:0" ["pitfall.PitNarrowChainKt#widenNarrowWiden(I)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNarrowChainKt#widenNarrowWiden(I)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNarrowChainKt#widenNarrowWiden(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNarrowChainKt#widenNarrowWiden(I)J:0") "pitfall.PitNarrowChainKt#widenNarrowWiden(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNarrowChainKt#widenNarrowWiden(I)J") (achates_tv_active% "active:pitfall.PitNarrowChainKt#widenNarrowWiden(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#widenNarrowWiden(I)J:0") (achates_tv_active% "active:pitfall.PitNarrowChainKt#widenNarrowWiden(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#widenNarrowWiden(I)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNarrowChainKt#widenNarrowWiden(I)J" (achates_tv_active% "active:pitfall.PitNarrowChainKt#widenNarrowWiden(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNarrowChainKt#widenNarrowWiden(I)J" (achates_tv_active% "active:pitfall.PitNarrowChainKt#widenNarrowWiden(I)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNarrowChainKt#widenNarrowWiden(I)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNarrowChainKt#widenNarrowWiden(I)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNarrowChainKt#widenNarrowWiden(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#widenNarrowWiden(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#widenNarrowWiden(I)J:0") "pitfall.PitNarrowChainKt#widenNarrowWiden(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#widenNarrowWiden(I)J:0") (achates_tv_active% "active:pitfall.PitNarrowChainKt#widenNarrowWiden(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChainKt#widenNarrowWiden(I)J:0") "pitfall.PitNarrowChainKt#widenNarrowWiden(I)J"

achates_tv_words _root_.Ir.doc "pitfall.PitNarrowChainKt#widenNarrowWiden(I)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNarrowChainKt#byteOfChar(C)I" _root_.pitfall.PitNarrowChainKt.byteOfChar

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNarrowChainKt#byteOfLong(J)I" _root_.pitfall.PitNarrowChainKt.byteOfLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNarrowChainKt#byteOfShort(S)B" _root_.pitfall.PitNarrowChainKt.byteOfShort

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNarrowChainKt#byteShortChar(I)I" _root_.pitfall.PitNarrowChainKt.byteShortChar

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNarrowChainKt#charByte(I)I" _root_.pitfall.PitNarrowChainKt.charByte

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNarrowChainKt#charOfByte(B)C" _root_.pitfall.PitNarrowChainKt.charOfByte

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNarrowChainKt#charOfLong(J)I" _root_.pitfall.PitNarrowChainKt.charOfLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNarrowChainKt#charOfShort(S)C" _root_.pitfall.PitNarrowChainKt.charOfShort

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNarrowChainKt#charShortByte(I)I" _root_.pitfall.PitNarrowChainKt.charShortByte

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNarrowChainKt#intOfLongOfInt(I)I" _root_.pitfall.PitNarrowChainKt.intOfLongOfInt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNarrowChainKt#shortChar(I)I" _root_.pitfall.PitNarrowChainKt.shortChar

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNarrowChainKt#shortOfChar(C)S" _root_.pitfall.PitNarrowChainKt.shortOfChar

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNarrowChainKt#shortOfLong(J)I" _root_.pitfall.PitNarrowChainKt.shortOfLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNarrowChainKt#widenNarrowWiden(I)J" _root_.pitfall.PitNarrowChainKt.widenNarrowWiden

-- tv-method: "pitfall.PitNarrowChainKt#byteOfChar(C)I"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.ofChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitNarrowChainKt.byteOfChar.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNarrowChainKt#byteOfChar(C)I" _root_.pitfall.PitNarrowChainKt.byteOfChar [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitNarrowChainKt#byteOfLong(J)I"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.l2i,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitNarrowChainKt.byteOfLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNarrowChainKt#byteOfLong(J)I" _root_.pitfall.PitNarrowChainKt.byteOfLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitNarrowChainKt#byteOfShort(S)B"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.ofShort,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I,type.S
-- tv-covered: yes
theorem pitfall.PitNarrowChainKt.byteOfShort.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNarrowChainKt#byteOfShort(S)B" _root_.pitfall.PitNarrowChainKt.byteOfShort [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitNarrowChainKt#byteShortChar(I)I"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.i2c,op.i2s,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitNarrowChainKt.byteShortChar.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNarrowChainKt#byteShortChar(I)I" _root_.pitfall.PitNarrowChainKt.byteShortChar [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitNarrowChainKt#charByte(I)I"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.i2c,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitNarrowChainKt.charByte.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNarrowChainKt#charByte(I)I" _root_.pitfall.PitNarrowChainKt.charByte [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitNarrowChainKt#charOfByte(B)C"
-- tv-kinds: expr.conv,expr.load,op.i2c,op.ofByte,op.toChar,place.local,stmt.assign,stmt.return,type.B,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitNarrowChainKt.charOfByte.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNarrowChainKt#charOfByte(B)C" _root_.pitfall.PitNarrowChainKt.charOfByte [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitNarrowChainKt#charOfLong(J)I"
-- tv-kinds: expr.conv,expr.load,op.i2c,op.l2i,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitNarrowChainKt.charOfLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNarrowChainKt#charOfLong(J)I" _root_.pitfall.PitNarrowChainKt.charOfLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitNarrowChainKt#charOfShort(S)C"
-- tv-kinds: expr.conv,expr.load,op.i2c,op.ofShort,op.toChar,place.local,stmt.assign,stmt.return,type.C,type.I,type.S
-- tv-covered: yes
theorem pitfall.PitNarrowChainKt.charOfShort.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNarrowChainKt#charOfShort(S)C" _root_.pitfall.PitNarrowChainKt.charOfShort [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitNarrowChainKt#charShortByte(I)I"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.i2c,op.i2s,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitNarrowChainKt.charShortByte.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNarrowChainKt#charShortByte(I)I" _root_.pitfall.PitNarrowChainKt.charShortByte [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitNarrowChainKt#intOfLongOfInt(I)I"
-- tv-kinds: expr.conv,expr.load,op.i2l,op.l2i,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitNarrowChainKt.intOfLongOfInt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNarrowChainKt#intOfLongOfInt(I)I" _root_.pitfall.PitNarrowChainKt.intOfLongOfInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitNarrowChainKt#shortChar(I)I"
-- tv-kinds: expr.conv,expr.load,op.i2c,op.i2s,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitNarrowChainKt.shortChar.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNarrowChainKt#shortChar(I)I" _root_.pitfall.PitNarrowChainKt.shortChar [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitNarrowChainKt#shortOfChar(C)S"
-- tv-kinds: expr.conv,expr.load,op.i2s,op.ofChar,op.toShort,place.local,stmt.assign,stmt.return,type.C,type.I,type.S
-- tv-covered: yes
theorem pitfall.PitNarrowChainKt.shortOfChar.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNarrowChainKt#shortOfChar(C)S" _root_.pitfall.PitNarrowChainKt.shortOfChar [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitNarrowChainKt#shortOfLong(J)I"
-- tv-kinds: expr.conv,expr.load,op.i2s,op.l2i,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitNarrowChainKt.shortOfLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNarrowChainKt#shortOfLong(J)I" _root_.pitfall.PitNarrowChainKt.shortOfLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitNarrowChainKt#widenNarrowWiden(I)J"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.i2l,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitNarrowChainKt.widenNarrowWiden.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNarrowChainKt#widenNarrowWiden(I)J" _root_.pitfall.PitNarrowChainKt.widenNarrowWiden [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
