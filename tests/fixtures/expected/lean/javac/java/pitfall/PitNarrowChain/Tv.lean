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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNarrowChain#byteOfChar(C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNarrowChain#byteOfLong(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNarrowChain#byteOfShort(S)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNarrowChain#byteShortChar(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNarrowChain#charByte(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNarrowChain#charOfByte(B)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNarrowChain#charOfLong(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNarrowChain#charOfShort(S)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNarrowChain#charShortByte(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNarrowChain#intOfLongOfInt(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNarrowChain#shortChar(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNarrowChain#shortOfChar(C)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNarrowChain#shortOfLong(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNarrowChain#widenNarrowWiden(I)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNarrowChain#byteOfChar(C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNarrowChain#byteOfLong(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNarrowChain#byteOfShort(S)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNarrowChain#byteShortChar(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNarrowChain#charByte(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNarrowChain#charOfByte(B)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNarrowChain#charOfLong(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNarrowChain#charOfShort(S)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNarrowChain#charShortByte(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNarrowChain#intOfLongOfInt(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNarrowChain#shortChar(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNarrowChain#shortOfChar(C)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNarrowChain#shortOfLong(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNarrowChain#widenNarrowWiden(I)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNarrowChain#byteOfChar(C)I"

achates_tv_active_leaf "active:pitfall.PitNarrowChain#byteOfChar(C)I:0" ["pitfall.PitNarrowChain#byteOfChar(C)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfChar(C)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfChar(C)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfChar(C)I:0") "pitfall.PitNarrowChain#byteOfChar(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNarrowChain#byteOfChar(C)I") (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfChar(C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfChar(C)I:0") (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfChar(C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfChar(C)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNarrowChain#byteOfChar(C)I" (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfChar(C)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNarrowChain#byteOfChar(C)I" (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfChar(C)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNarrowChain#byteOfChar(C)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNarrowChain#byteOfChar(C)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNarrowChain#byteOfChar(C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfChar(C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfChar(C)I:0") "pitfall.PitNarrowChain#byteOfChar(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfChar(C)I:0") (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfChar(C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfChar(C)I:0") "pitfall.PitNarrowChain#byteOfChar(C)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNarrowChain#byteOfChar(C)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNarrowChain#byteOfLong(J)I"

achates_tv_active_leaf "active:pitfall.PitNarrowChain#byteOfLong(J)I:0" ["pitfall.PitNarrowChain#byteOfLong(J)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfLong(J)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfLong(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfLong(J)I:0") "pitfall.PitNarrowChain#byteOfLong(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNarrowChain#byteOfLong(J)I") (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfLong(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfLong(J)I:0") (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfLong(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfLong(J)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNarrowChain#byteOfLong(J)I" (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfLong(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNarrowChain#byteOfLong(J)I" (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfLong(J)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNarrowChain#byteOfLong(J)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNarrowChain#byteOfLong(J)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNarrowChain#byteOfLong(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfLong(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfLong(J)I:0") "pitfall.PitNarrowChain#byteOfLong(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfLong(J)I:0") (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfLong(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfLong(J)I:0") "pitfall.PitNarrowChain#byteOfLong(J)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNarrowChain#byteOfLong(J)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNarrowChain#byteOfShort(S)B"

achates_tv_active_leaf "active:pitfall.PitNarrowChain#byteOfShort(S)B:0" ["pitfall.PitNarrowChain#byteOfShort(S)B"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfShort(S)B:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfShort(S)B:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfShort(S)B:0") "pitfall.PitNarrowChain#byteOfShort(S)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNarrowChain#byteOfShort(S)B") (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfShort(S)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfShort(S)B:0") (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfShort(S)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfShort(S)B:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNarrowChain#byteOfShort(S)B" (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfShort(S)B:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNarrowChain#byteOfShort(S)B" (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfShort(S)B:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNarrowChain#byteOfShort(S)B"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNarrowChain#byteOfShort(S)B"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNarrowChain#byteOfShort(S)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfShort(S)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfShort(S)B:0") "pitfall.PitNarrowChain#byteOfShort(S)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfShort(S)B:0") (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfShort(S)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#byteOfShort(S)B:0") "pitfall.PitNarrowChain#byteOfShort(S)B"

achates_tv_words _root_.Ir.doc "pitfall.PitNarrowChain#byteOfShort(S)B"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNarrowChain#byteShortChar(I)I"

achates_tv_active_leaf "active:pitfall.PitNarrowChain#byteShortChar(I)I:0" ["pitfall.PitNarrowChain#byteShortChar(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNarrowChain#byteShortChar(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNarrowChain#byteShortChar(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNarrowChain#byteShortChar(I)I:0") "pitfall.PitNarrowChain#byteShortChar(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNarrowChain#byteShortChar(I)I") (achates_tv_active% "active:pitfall.PitNarrowChain#byteShortChar(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#byteShortChar(I)I:0") (achates_tv_active% "active:pitfall.PitNarrowChain#byteShortChar(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#byteShortChar(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNarrowChain#byteShortChar(I)I" (achates_tv_active% "active:pitfall.PitNarrowChain#byteShortChar(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNarrowChain#byteShortChar(I)I" (achates_tv_active% "active:pitfall.PitNarrowChain#byteShortChar(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNarrowChain#byteShortChar(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNarrowChain#byteShortChar(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNarrowChain#byteShortChar(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#byteShortChar(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#byteShortChar(I)I:0") "pitfall.PitNarrowChain#byteShortChar(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#byteShortChar(I)I:0") (achates_tv_active% "active:pitfall.PitNarrowChain#byteShortChar(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#byteShortChar(I)I:0") "pitfall.PitNarrowChain#byteShortChar(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNarrowChain#byteShortChar(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNarrowChain#charByte(I)I"

achates_tv_active_leaf "active:pitfall.PitNarrowChain#charByte(I)I:0" ["pitfall.PitNarrowChain#charByte(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNarrowChain#charByte(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNarrowChain#charByte(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNarrowChain#charByte(I)I:0") "pitfall.PitNarrowChain#charByte(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNarrowChain#charByte(I)I") (achates_tv_active% "active:pitfall.PitNarrowChain#charByte(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#charByte(I)I:0") (achates_tv_active% "active:pitfall.PitNarrowChain#charByte(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#charByte(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNarrowChain#charByte(I)I" (achates_tv_active% "active:pitfall.PitNarrowChain#charByte(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNarrowChain#charByte(I)I" (achates_tv_active% "active:pitfall.PitNarrowChain#charByte(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNarrowChain#charByte(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNarrowChain#charByte(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNarrowChain#charByte(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#charByte(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#charByte(I)I:0") "pitfall.PitNarrowChain#charByte(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#charByte(I)I:0") (achates_tv_active% "active:pitfall.PitNarrowChain#charByte(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#charByte(I)I:0") "pitfall.PitNarrowChain#charByte(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNarrowChain#charByte(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNarrowChain#charOfByte(B)C"

achates_tv_active_leaf "active:pitfall.PitNarrowChain#charOfByte(B)C:0" ["pitfall.PitNarrowChain#charOfByte(B)C"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNarrowChain#charOfByte(B)C:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNarrowChain#charOfByte(B)C:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNarrowChain#charOfByte(B)C:0") "pitfall.PitNarrowChain#charOfByte(B)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNarrowChain#charOfByte(B)C") (achates_tv_active% "active:pitfall.PitNarrowChain#charOfByte(B)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#charOfByte(B)C:0") (achates_tv_active% "active:pitfall.PitNarrowChain#charOfByte(B)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#charOfByte(B)C:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNarrowChain#charOfByte(B)C" (achates_tv_active% "active:pitfall.PitNarrowChain#charOfByte(B)C:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNarrowChain#charOfByte(B)C" (achates_tv_active% "active:pitfall.PitNarrowChain#charOfByte(B)C:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNarrowChain#charOfByte(B)C"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNarrowChain#charOfByte(B)C"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNarrowChain#charOfByte(B)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#charOfByte(B)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#charOfByte(B)C:0") "pitfall.PitNarrowChain#charOfByte(B)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#charOfByte(B)C:0") (achates_tv_active% "active:pitfall.PitNarrowChain#charOfByte(B)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#charOfByte(B)C:0") "pitfall.PitNarrowChain#charOfByte(B)C"

achates_tv_words _root_.Ir.doc "pitfall.PitNarrowChain#charOfByte(B)C"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNarrowChain#charOfLong(J)I"

achates_tv_active_leaf "active:pitfall.PitNarrowChain#charOfLong(J)I:0" ["pitfall.PitNarrowChain#charOfLong(J)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNarrowChain#charOfLong(J)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNarrowChain#charOfLong(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNarrowChain#charOfLong(J)I:0") "pitfall.PitNarrowChain#charOfLong(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNarrowChain#charOfLong(J)I") (achates_tv_active% "active:pitfall.PitNarrowChain#charOfLong(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#charOfLong(J)I:0") (achates_tv_active% "active:pitfall.PitNarrowChain#charOfLong(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#charOfLong(J)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNarrowChain#charOfLong(J)I" (achates_tv_active% "active:pitfall.PitNarrowChain#charOfLong(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNarrowChain#charOfLong(J)I" (achates_tv_active% "active:pitfall.PitNarrowChain#charOfLong(J)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNarrowChain#charOfLong(J)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNarrowChain#charOfLong(J)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNarrowChain#charOfLong(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#charOfLong(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#charOfLong(J)I:0") "pitfall.PitNarrowChain#charOfLong(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#charOfLong(J)I:0") (achates_tv_active% "active:pitfall.PitNarrowChain#charOfLong(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#charOfLong(J)I:0") "pitfall.PitNarrowChain#charOfLong(J)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNarrowChain#charOfLong(J)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNarrowChain#charOfShort(S)C"

achates_tv_active_leaf "active:pitfall.PitNarrowChain#charOfShort(S)C:0" ["pitfall.PitNarrowChain#charOfShort(S)C"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNarrowChain#charOfShort(S)C:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNarrowChain#charOfShort(S)C:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNarrowChain#charOfShort(S)C:0") "pitfall.PitNarrowChain#charOfShort(S)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNarrowChain#charOfShort(S)C") (achates_tv_active% "active:pitfall.PitNarrowChain#charOfShort(S)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#charOfShort(S)C:0") (achates_tv_active% "active:pitfall.PitNarrowChain#charOfShort(S)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#charOfShort(S)C:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNarrowChain#charOfShort(S)C" (achates_tv_active% "active:pitfall.PitNarrowChain#charOfShort(S)C:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNarrowChain#charOfShort(S)C" (achates_tv_active% "active:pitfall.PitNarrowChain#charOfShort(S)C:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNarrowChain#charOfShort(S)C"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNarrowChain#charOfShort(S)C"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNarrowChain#charOfShort(S)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#charOfShort(S)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#charOfShort(S)C:0") "pitfall.PitNarrowChain#charOfShort(S)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#charOfShort(S)C:0") (achates_tv_active% "active:pitfall.PitNarrowChain#charOfShort(S)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#charOfShort(S)C:0") "pitfall.PitNarrowChain#charOfShort(S)C"

achates_tv_words _root_.Ir.doc "pitfall.PitNarrowChain#charOfShort(S)C"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNarrowChain#charShortByte(I)I"

achates_tv_active_leaf "active:pitfall.PitNarrowChain#charShortByte(I)I:0" ["pitfall.PitNarrowChain#charShortByte(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNarrowChain#charShortByte(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNarrowChain#charShortByte(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNarrowChain#charShortByte(I)I:0") "pitfall.PitNarrowChain#charShortByte(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNarrowChain#charShortByte(I)I") (achates_tv_active% "active:pitfall.PitNarrowChain#charShortByte(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#charShortByte(I)I:0") (achates_tv_active% "active:pitfall.PitNarrowChain#charShortByte(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#charShortByte(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNarrowChain#charShortByte(I)I" (achates_tv_active% "active:pitfall.PitNarrowChain#charShortByte(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNarrowChain#charShortByte(I)I" (achates_tv_active% "active:pitfall.PitNarrowChain#charShortByte(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNarrowChain#charShortByte(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNarrowChain#charShortByte(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNarrowChain#charShortByte(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#charShortByte(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#charShortByte(I)I:0") "pitfall.PitNarrowChain#charShortByte(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#charShortByte(I)I:0") (achates_tv_active% "active:pitfall.PitNarrowChain#charShortByte(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#charShortByte(I)I:0") "pitfall.PitNarrowChain#charShortByte(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNarrowChain#charShortByte(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNarrowChain#intOfLongOfInt(I)I"

achates_tv_active_leaf "active:pitfall.PitNarrowChain#intOfLongOfInt(I)I:0" ["pitfall.PitNarrowChain#intOfLongOfInt(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNarrowChain#intOfLongOfInt(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNarrowChain#intOfLongOfInt(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNarrowChain#intOfLongOfInt(I)I:0") "pitfall.PitNarrowChain#intOfLongOfInt(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNarrowChain#intOfLongOfInt(I)I") (achates_tv_active% "active:pitfall.PitNarrowChain#intOfLongOfInt(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#intOfLongOfInt(I)I:0") (achates_tv_active% "active:pitfall.PitNarrowChain#intOfLongOfInt(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#intOfLongOfInt(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNarrowChain#intOfLongOfInt(I)I" (achates_tv_active% "active:pitfall.PitNarrowChain#intOfLongOfInt(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNarrowChain#intOfLongOfInt(I)I" (achates_tv_active% "active:pitfall.PitNarrowChain#intOfLongOfInt(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNarrowChain#intOfLongOfInt(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNarrowChain#intOfLongOfInt(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNarrowChain#intOfLongOfInt(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#intOfLongOfInt(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#intOfLongOfInt(I)I:0") "pitfall.PitNarrowChain#intOfLongOfInt(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#intOfLongOfInt(I)I:0") (achates_tv_active% "active:pitfall.PitNarrowChain#intOfLongOfInt(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#intOfLongOfInt(I)I:0") "pitfall.PitNarrowChain#intOfLongOfInt(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNarrowChain#intOfLongOfInt(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNarrowChain#shortChar(I)I"

achates_tv_active_leaf "active:pitfall.PitNarrowChain#shortChar(I)I:0" ["pitfall.PitNarrowChain#shortChar(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNarrowChain#shortChar(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNarrowChain#shortChar(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNarrowChain#shortChar(I)I:0") "pitfall.PitNarrowChain#shortChar(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNarrowChain#shortChar(I)I") (achates_tv_active% "active:pitfall.PitNarrowChain#shortChar(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#shortChar(I)I:0") (achates_tv_active% "active:pitfall.PitNarrowChain#shortChar(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#shortChar(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNarrowChain#shortChar(I)I" (achates_tv_active% "active:pitfall.PitNarrowChain#shortChar(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNarrowChain#shortChar(I)I" (achates_tv_active% "active:pitfall.PitNarrowChain#shortChar(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNarrowChain#shortChar(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNarrowChain#shortChar(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNarrowChain#shortChar(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#shortChar(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#shortChar(I)I:0") "pitfall.PitNarrowChain#shortChar(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#shortChar(I)I:0") (achates_tv_active% "active:pitfall.PitNarrowChain#shortChar(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#shortChar(I)I:0") "pitfall.PitNarrowChain#shortChar(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNarrowChain#shortChar(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNarrowChain#shortOfChar(C)S"

achates_tv_active_leaf "active:pitfall.PitNarrowChain#shortOfChar(C)S:0" ["pitfall.PitNarrowChain#shortOfChar(C)S"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNarrowChain#shortOfChar(C)S:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNarrowChain#shortOfChar(C)S:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNarrowChain#shortOfChar(C)S:0") "pitfall.PitNarrowChain#shortOfChar(C)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNarrowChain#shortOfChar(C)S") (achates_tv_active% "active:pitfall.PitNarrowChain#shortOfChar(C)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#shortOfChar(C)S:0") (achates_tv_active% "active:pitfall.PitNarrowChain#shortOfChar(C)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#shortOfChar(C)S:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNarrowChain#shortOfChar(C)S" (achates_tv_active% "active:pitfall.PitNarrowChain#shortOfChar(C)S:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNarrowChain#shortOfChar(C)S" (achates_tv_active% "active:pitfall.PitNarrowChain#shortOfChar(C)S:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNarrowChain#shortOfChar(C)S"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNarrowChain#shortOfChar(C)S"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNarrowChain#shortOfChar(C)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#shortOfChar(C)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#shortOfChar(C)S:0") "pitfall.PitNarrowChain#shortOfChar(C)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#shortOfChar(C)S:0") (achates_tv_active% "active:pitfall.PitNarrowChain#shortOfChar(C)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#shortOfChar(C)S:0") "pitfall.PitNarrowChain#shortOfChar(C)S"

achates_tv_words _root_.Ir.doc "pitfall.PitNarrowChain#shortOfChar(C)S"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNarrowChain#shortOfLong(J)I"

achates_tv_active_leaf "active:pitfall.PitNarrowChain#shortOfLong(J)I:0" ["pitfall.PitNarrowChain#shortOfLong(J)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNarrowChain#shortOfLong(J)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNarrowChain#shortOfLong(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNarrowChain#shortOfLong(J)I:0") "pitfall.PitNarrowChain#shortOfLong(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNarrowChain#shortOfLong(J)I") (achates_tv_active% "active:pitfall.PitNarrowChain#shortOfLong(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#shortOfLong(J)I:0") (achates_tv_active% "active:pitfall.PitNarrowChain#shortOfLong(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#shortOfLong(J)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNarrowChain#shortOfLong(J)I" (achates_tv_active% "active:pitfall.PitNarrowChain#shortOfLong(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNarrowChain#shortOfLong(J)I" (achates_tv_active% "active:pitfall.PitNarrowChain#shortOfLong(J)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNarrowChain#shortOfLong(J)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNarrowChain#shortOfLong(J)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNarrowChain#shortOfLong(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#shortOfLong(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#shortOfLong(J)I:0") "pitfall.PitNarrowChain#shortOfLong(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#shortOfLong(J)I:0") (achates_tv_active% "active:pitfall.PitNarrowChain#shortOfLong(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#shortOfLong(J)I:0") "pitfall.PitNarrowChain#shortOfLong(J)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNarrowChain#shortOfLong(J)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNarrowChain#widenNarrowWiden(I)J"

achates_tv_active_leaf "active:pitfall.PitNarrowChain#widenNarrowWiden(I)J:0" ["pitfall.PitNarrowChain#widenNarrowWiden(I)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNarrowChain#widenNarrowWiden(I)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNarrowChain#widenNarrowWiden(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNarrowChain#widenNarrowWiden(I)J:0") "pitfall.PitNarrowChain#widenNarrowWiden(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNarrowChain#widenNarrowWiden(I)J") (achates_tv_active% "active:pitfall.PitNarrowChain#widenNarrowWiden(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#widenNarrowWiden(I)J:0") (achates_tv_active% "active:pitfall.PitNarrowChain#widenNarrowWiden(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#widenNarrowWiden(I)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNarrowChain#widenNarrowWiden(I)J" (achates_tv_active% "active:pitfall.PitNarrowChain#widenNarrowWiden(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNarrowChain#widenNarrowWiden(I)J" (achates_tv_active% "active:pitfall.PitNarrowChain#widenNarrowWiden(I)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNarrowChain#widenNarrowWiden(I)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNarrowChain#widenNarrowWiden(I)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNarrowChain#widenNarrowWiden(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#widenNarrowWiden(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#widenNarrowWiden(I)J:0") "pitfall.PitNarrowChain#widenNarrowWiden(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#widenNarrowWiden(I)J:0") (achates_tv_active% "active:pitfall.PitNarrowChain#widenNarrowWiden(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNarrowChain#widenNarrowWiden(I)J:0") "pitfall.PitNarrowChain#widenNarrowWiden(I)J"

achates_tv_words _root_.Ir.doc "pitfall.PitNarrowChain#widenNarrowWiden(I)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNarrowChain#byteOfChar(C)I" _root_.pitfall.PitNarrowChain.byteOfChar

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNarrowChain#byteOfLong(J)I" _root_.pitfall.PitNarrowChain.byteOfLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNarrowChain#byteOfShort(S)B" _root_.pitfall.PitNarrowChain.byteOfShort

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNarrowChain#byteShortChar(I)I" _root_.pitfall.PitNarrowChain.byteShortChar

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNarrowChain#charByte(I)I" _root_.pitfall.PitNarrowChain.charByte

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNarrowChain#charOfByte(B)C" _root_.pitfall.PitNarrowChain.charOfByte

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNarrowChain#charOfLong(J)I" _root_.pitfall.PitNarrowChain.charOfLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNarrowChain#charOfShort(S)C" _root_.pitfall.PitNarrowChain.charOfShort

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNarrowChain#charShortByte(I)I" _root_.pitfall.PitNarrowChain.charShortByte

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNarrowChain#intOfLongOfInt(I)I" _root_.pitfall.PitNarrowChain.intOfLongOfInt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNarrowChain#shortChar(I)I" _root_.pitfall.PitNarrowChain.shortChar

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNarrowChain#shortOfChar(C)S" _root_.pitfall.PitNarrowChain.shortOfChar

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNarrowChain#shortOfLong(J)I" _root_.pitfall.PitNarrowChain.shortOfLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNarrowChain#widenNarrowWiden(I)J" _root_.pitfall.PitNarrowChain.widenNarrowWiden

-- tv-method: "pitfall.PitNarrowChain#byteOfChar(C)I"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.ofChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitNarrowChain.byteOfChar.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNarrowChain#byteOfChar(C)I" _root_.pitfall.PitNarrowChain.byteOfChar [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitNarrowChain#byteOfLong(J)I"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.l2i,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitNarrowChain.byteOfLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNarrowChain#byteOfLong(J)I" _root_.pitfall.PitNarrowChain.byteOfLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitNarrowChain#byteOfShort(S)B"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.ofShort,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I,type.S
-- tv-covered: yes
theorem pitfall.PitNarrowChain.byteOfShort.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNarrowChain#byteOfShort(S)B" _root_.pitfall.PitNarrowChain.byteOfShort [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitNarrowChain#byteShortChar(I)I"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.i2c,op.i2s,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitNarrowChain.byteShortChar.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNarrowChain#byteShortChar(I)I" _root_.pitfall.PitNarrowChain.byteShortChar [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitNarrowChain#charByte(I)I"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.i2c,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitNarrowChain.charByte.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNarrowChain#charByte(I)I" _root_.pitfall.PitNarrowChain.charByte [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitNarrowChain#charOfByte(B)C"
-- tv-kinds: expr.conv,expr.load,op.i2c,op.ofByte,op.toChar,place.local,stmt.assign,stmt.return,type.B,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitNarrowChain.charOfByte.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNarrowChain#charOfByte(B)C" _root_.pitfall.PitNarrowChain.charOfByte [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitNarrowChain#charOfLong(J)I"
-- tv-kinds: expr.conv,expr.load,op.i2c,op.l2i,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitNarrowChain.charOfLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNarrowChain#charOfLong(J)I" _root_.pitfall.PitNarrowChain.charOfLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitNarrowChain#charOfShort(S)C"
-- tv-kinds: expr.conv,expr.load,op.i2c,op.ofShort,op.toChar,place.local,stmt.assign,stmt.return,type.C,type.I,type.S
-- tv-covered: yes
theorem pitfall.PitNarrowChain.charOfShort.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNarrowChain#charOfShort(S)C" _root_.pitfall.PitNarrowChain.charOfShort [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitNarrowChain#charShortByte(I)I"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.i2c,op.i2s,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitNarrowChain.charShortByte.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNarrowChain#charShortByte(I)I" _root_.pitfall.PitNarrowChain.charShortByte [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitNarrowChain#intOfLongOfInt(I)I"
-- tv-kinds: expr.conv,expr.load,op.i2l,op.l2i,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitNarrowChain.intOfLongOfInt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNarrowChain#intOfLongOfInt(I)I" _root_.pitfall.PitNarrowChain.intOfLongOfInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitNarrowChain#shortChar(I)I"
-- tv-kinds: expr.conv,expr.load,op.i2c,op.i2s,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitNarrowChain.shortChar.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNarrowChain#shortChar(I)I" _root_.pitfall.PitNarrowChain.shortChar [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitNarrowChain#shortOfChar(C)S"
-- tv-kinds: expr.conv,expr.load,op.i2s,op.ofChar,op.toShort,place.local,stmt.assign,stmt.return,type.C,type.I,type.S
-- tv-covered: yes
theorem pitfall.PitNarrowChain.shortOfChar.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNarrowChain#shortOfChar(C)S" _root_.pitfall.PitNarrowChain.shortOfChar [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitNarrowChain#shortOfLong(J)I"
-- tv-kinds: expr.conv,expr.load,op.i2s,op.l2i,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitNarrowChain.shortOfLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNarrowChain#shortOfLong(J)I" _root_.pitfall.PitNarrowChain.shortOfLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitNarrowChain#widenNarrowWiden(I)J"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.i2l,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitNarrowChain.widenNarrowWiden.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNarrowChain#widenNarrowWiden(I)J" _root_.pitfall.PitNarrowChain.widenNarrowWiden [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
