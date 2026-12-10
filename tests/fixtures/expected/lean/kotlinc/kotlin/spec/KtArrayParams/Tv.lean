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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 14

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 15

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 16

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 17

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 18

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 19

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 20

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 21

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 14 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 18 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 20 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 20 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 32

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtArrayParamsKt#addInto([I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtArrayParamsKt#addIntoLong([J[J)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtArrayParamsKt#clearAll([I[J[B)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtArrayParamsKt#copyBytesToInts([I[B)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtArrayParamsKt#countBelow([JJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtArrayParamsKt#fillByte([BI)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtArrayParamsKt#fillInt([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtArrayParamsKt#fillLong([JJ)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtArrayParamsKt#fillThenBad([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtArrayParamsKt#minMax([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtArrayParamsKt#readWriteSame([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtArrayParamsKt#reverseByte([B)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtArrayParamsKt#reverseInt([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtArrayParamsKt#reverseLong([J)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtArrayParamsKt#setByte([BII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtArrayParamsKt#setLongFromInt([JII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtArrayParamsKt#sumBytes([B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtArrayParamsKt#sumInt([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtArrayParamsKt#sumLong([J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtArrayParamsKt#swap([III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtArrayParamsKt#widen([J[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtArrayParamsKt#xorBytes([BI)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#addInto([I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#addIntoLong([J[J)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#clearAll([I[J[B)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#copyBytesToInts([I[B)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#countBelow([JJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#fillByte([BI)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#fillInt([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#fillLong([JJ)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#fillThenBad([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#minMax([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#readWriteSame([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#reverseByte([B)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#reverseInt([I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#reverseLong([J)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#setByte([BII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#setLongFromInt([JII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#sumBytes([B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#sumInt([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#sumLong([J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#swap([III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#widen([J[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#xorBytes([BI)V"

achates_tv_activation_root _root_.Ir.doc "spec.KtArrayParamsKt#addInto([I[I)V"

achates_tv_active_leaf "active:spec.KtArrayParamsKt#addInto([I[I)V:0" ["spec.KtArrayParamsKt#addInto([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.KtArrayParamsKt#addInto([I[I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtArrayParamsKt#addInto([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtArrayParamsKt#addInto([I[I)V:0") "spec.KtArrayParamsKt#addInto([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtArrayParamsKt#addInto([I[I)V") (achates_tv_active% "active:spec.KtArrayParamsKt#addInto([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#addInto([I[I)V:0") (achates_tv_active% "active:spec.KtArrayParamsKt#addInto([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#addInto([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtArrayParamsKt#addInto([I[I)V" (achates_tv_active% "active:spec.KtArrayParamsKt#addInto([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtArrayParamsKt#addInto([I[I)V" (achates_tv_active% "active:spec.KtArrayParamsKt#addInto([I[I)V:0")

achates_tv_reads _root_.Ir.doc "spec.KtArrayParamsKt#addInto([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.KtArrayParamsKt#addInto([I[I)V"

achates_tv_route_record _root_.Ir.doc "spec.KtArrayParamsKt#addInto([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#addInto([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#addInto([I[I)V:0") "spec.KtArrayParamsKt#addInto([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#addInto([I[I)V:0") (achates_tv_active% "active:spec.KtArrayParamsKt#addInto([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#addInto([I[I)V:0") "spec.KtArrayParamsKt#addInto([I[I)V"

achates_tv_words _root_.Ir.doc "spec.KtArrayParamsKt#addInto([I[I)V"

achates_tv_activation_root _root_.Ir.doc "spec.KtArrayParamsKt#addIntoLong([J[J)V"

achates_tv_active_leaf "active:spec.KtArrayParamsKt#addIntoLong([J[J)V:0" ["spec.KtArrayParamsKt#addIntoLong([J[J)V"]

achates_tv_order_key (achates_tv_active% "active:spec.KtArrayParamsKt#addIntoLong([J[J)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtArrayParamsKt#addIntoLong([J[J)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtArrayParamsKt#addIntoLong([J[J)V:0") "spec.KtArrayParamsKt#addIntoLong([J[J)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtArrayParamsKt#addIntoLong([J[J)V") (achates_tv_active% "active:spec.KtArrayParamsKt#addIntoLong([J[J)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#addIntoLong([J[J)V:0") (achates_tv_active% "active:spec.KtArrayParamsKt#addIntoLong([J[J)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#addIntoLong([J[J)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtArrayParamsKt#addIntoLong([J[J)V" (achates_tv_active% "active:spec.KtArrayParamsKt#addIntoLong([J[J)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtArrayParamsKt#addIntoLong([J[J)V" (achates_tv_active% "active:spec.KtArrayParamsKt#addIntoLong([J[J)V:0")

achates_tv_reads _root_.Ir.doc "spec.KtArrayParamsKt#addIntoLong([J[J)V"

achates_tv_empty_reads _root_.Ir.doc "spec.KtArrayParamsKt#addIntoLong([J[J)V"

achates_tv_route_record _root_.Ir.doc "spec.KtArrayParamsKt#addIntoLong([J[J)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#addIntoLong([J[J)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#addIntoLong([J[J)V:0") "spec.KtArrayParamsKt#addIntoLong([J[J)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#addIntoLong([J[J)V:0") (achates_tv_active% "active:spec.KtArrayParamsKt#addIntoLong([J[J)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#addIntoLong([J[J)V:0") "spec.KtArrayParamsKt#addIntoLong([J[J)V"

achates_tv_words _root_.Ir.doc "spec.KtArrayParamsKt#addIntoLong([J[J)V"

achates_tv_activation_root _root_.Ir.doc "spec.KtArrayParamsKt#clearAll([I[J[B)V"

achates_tv_active_leaf "active:spec.KtArrayParamsKt#clearAll([I[J[B)V:0" ["spec.KtArrayParamsKt#clearAll([I[J[B)V"]

achates_tv_order_key (achates_tv_active% "active:spec.KtArrayParamsKt#clearAll([I[J[B)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtArrayParamsKt#clearAll([I[J[B)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtArrayParamsKt#clearAll([I[J[B)V:0") "spec.KtArrayParamsKt#clearAll([I[J[B)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtArrayParamsKt#clearAll([I[J[B)V") (achates_tv_active% "active:spec.KtArrayParamsKt#clearAll([I[J[B)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#clearAll([I[J[B)V:0") (achates_tv_active% "active:spec.KtArrayParamsKt#clearAll([I[J[B)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#clearAll([I[J[B)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtArrayParamsKt#clearAll([I[J[B)V" (achates_tv_active% "active:spec.KtArrayParamsKt#clearAll([I[J[B)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtArrayParamsKt#clearAll([I[J[B)V" (achates_tv_active% "active:spec.KtArrayParamsKt#clearAll([I[J[B)V:0")

achates_tv_reads _root_.Ir.doc "spec.KtArrayParamsKt#clearAll([I[J[B)V"

achates_tv_empty_reads _root_.Ir.doc "spec.KtArrayParamsKt#clearAll([I[J[B)V"

achates_tv_route_record _root_.Ir.doc "spec.KtArrayParamsKt#clearAll([I[J[B)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#clearAll([I[J[B)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#clearAll([I[J[B)V:0") "spec.KtArrayParamsKt#clearAll([I[J[B)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#clearAll([I[J[B)V:0") (achates_tv_active% "active:spec.KtArrayParamsKt#clearAll([I[J[B)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#clearAll([I[J[B)V:0") "spec.KtArrayParamsKt#clearAll([I[J[B)V"

achates_tv_words _root_.Ir.doc "spec.KtArrayParamsKt#clearAll([I[J[B)V"

achates_tv_activation_root _root_.Ir.doc "spec.KtArrayParamsKt#copyBytesToInts([I[B)V"

achates_tv_active_leaf "active:spec.KtArrayParamsKt#copyBytesToInts([I[B)V:0" ["spec.KtArrayParamsKt#copyBytesToInts([I[B)V"]

achates_tv_order_key (achates_tv_active% "active:spec.KtArrayParamsKt#copyBytesToInts([I[B)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtArrayParamsKt#copyBytesToInts([I[B)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtArrayParamsKt#copyBytesToInts([I[B)V:0") "spec.KtArrayParamsKt#copyBytesToInts([I[B)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtArrayParamsKt#copyBytesToInts([I[B)V") (achates_tv_active% "active:spec.KtArrayParamsKt#copyBytesToInts([I[B)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#copyBytesToInts([I[B)V:0") (achates_tv_active% "active:spec.KtArrayParamsKt#copyBytesToInts([I[B)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#copyBytesToInts([I[B)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtArrayParamsKt#copyBytesToInts([I[B)V" (achates_tv_active% "active:spec.KtArrayParamsKt#copyBytesToInts([I[B)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtArrayParamsKt#copyBytesToInts([I[B)V" (achates_tv_active% "active:spec.KtArrayParamsKt#copyBytesToInts([I[B)V:0")

achates_tv_reads _root_.Ir.doc "spec.KtArrayParamsKt#copyBytesToInts([I[B)V"

achates_tv_empty_reads _root_.Ir.doc "spec.KtArrayParamsKt#copyBytesToInts([I[B)V"

achates_tv_route_record _root_.Ir.doc "spec.KtArrayParamsKt#copyBytesToInts([I[B)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#copyBytesToInts([I[B)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#copyBytesToInts([I[B)V:0") "spec.KtArrayParamsKt#copyBytesToInts([I[B)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#copyBytesToInts([I[B)V:0") (achates_tv_active% "active:spec.KtArrayParamsKt#copyBytesToInts([I[B)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#copyBytesToInts([I[B)V:0") "spec.KtArrayParamsKt#copyBytesToInts([I[B)V"

achates_tv_words _root_.Ir.doc "spec.KtArrayParamsKt#copyBytesToInts([I[B)V"

achates_tv_activation_root _root_.Ir.doc "spec.KtArrayParamsKt#countBelow([JJ)I"

achates_tv_active_leaf "active:spec.KtArrayParamsKt#countBelow([JJ)I:0" ["spec.KtArrayParamsKt#countBelow([JJ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtArrayParamsKt#countBelow([JJ)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtArrayParamsKt#countBelow([JJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtArrayParamsKt#countBelow([JJ)I:0") "spec.KtArrayParamsKt#countBelow([JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtArrayParamsKt#countBelow([JJ)I") (achates_tv_active% "active:spec.KtArrayParamsKt#countBelow([JJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#countBelow([JJ)I:0") (achates_tv_active% "active:spec.KtArrayParamsKt#countBelow([JJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#countBelow([JJ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtArrayParamsKt#countBelow([JJ)I" (achates_tv_active% "active:spec.KtArrayParamsKt#countBelow([JJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtArrayParamsKt#countBelow([JJ)I" (achates_tv_active% "active:spec.KtArrayParamsKt#countBelow([JJ)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtArrayParamsKt#countBelow([JJ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtArrayParamsKt#countBelow([JJ)I"

achates_tv_route_record _root_.Ir.doc "spec.KtArrayParamsKt#countBelow([JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#countBelow([JJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#countBelow([JJ)I:0") "spec.KtArrayParamsKt#countBelow([JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#countBelow([JJ)I:0") (achates_tv_active% "active:spec.KtArrayParamsKt#countBelow([JJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#countBelow([JJ)I:0") "spec.KtArrayParamsKt#countBelow([JJ)I"

achates_tv_words _root_.Ir.doc "spec.KtArrayParamsKt#countBelow([JJ)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtArrayParamsKt#fillByte([BI)V"

achates_tv_active_leaf "active:spec.KtArrayParamsKt#fillByte([BI)V:0" ["spec.KtArrayParamsKt#fillByte([BI)V"]

achates_tv_order_key (achates_tv_active% "active:spec.KtArrayParamsKt#fillByte([BI)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtArrayParamsKt#fillByte([BI)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtArrayParamsKt#fillByte([BI)V:0") "spec.KtArrayParamsKt#fillByte([BI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtArrayParamsKt#fillByte([BI)V") (achates_tv_active% "active:spec.KtArrayParamsKt#fillByte([BI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#fillByte([BI)V:0") (achates_tv_active% "active:spec.KtArrayParamsKt#fillByte([BI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#fillByte([BI)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtArrayParamsKt#fillByte([BI)V" (achates_tv_active% "active:spec.KtArrayParamsKt#fillByte([BI)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtArrayParamsKt#fillByte([BI)V" (achates_tv_active% "active:spec.KtArrayParamsKt#fillByte([BI)V:0")

achates_tv_reads _root_.Ir.doc "spec.KtArrayParamsKt#fillByte([BI)V"

achates_tv_empty_reads _root_.Ir.doc "spec.KtArrayParamsKt#fillByte([BI)V"

achates_tv_route_record _root_.Ir.doc "spec.KtArrayParamsKt#fillByte([BI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#fillByte([BI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#fillByte([BI)V:0") "spec.KtArrayParamsKt#fillByte([BI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#fillByte([BI)V:0") (achates_tv_active% "active:spec.KtArrayParamsKt#fillByte([BI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#fillByte([BI)V:0") "spec.KtArrayParamsKt#fillByte([BI)V"

achates_tv_words _root_.Ir.doc "spec.KtArrayParamsKt#fillByte([BI)V"

achates_tv_activation_root _root_.Ir.doc "spec.KtArrayParamsKt#fillInt([II)V"

achates_tv_active_leaf "active:spec.KtArrayParamsKt#fillInt([II)V:0" ["spec.KtArrayParamsKt#fillInt([II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.KtArrayParamsKt#fillInt([II)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtArrayParamsKt#fillInt([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtArrayParamsKt#fillInt([II)V:0") "spec.KtArrayParamsKt#fillInt([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtArrayParamsKt#fillInt([II)V") (achates_tv_active% "active:spec.KtArrayParamsKt#fillInt([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#fillInt([II)V:0") (achates_tv_active% "active:spec.KtArrayParamsKt#fillInt([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#fillInt([II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtArrayParamsKt#fillInt([II)V" (achates_tv_active% "active:spec.KtArrayParamsKt#fillInt([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtArrayParamsKt#fillInt([II)V" (achates_tv_active% "active:spec.KtArrayParamsKt#fillInt([II)V:0")

achates_tv_reads _root_.Ir.doc "spec.KtArrayParamsKt#fillInt([II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.KtArrayParamsKt#fillInt([II)V"

achates_tv_route_record _root_.Ir.doc "spec.KtArrayParamsKt#fillInt([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#fillInt([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#fillInt([II)V:0") "spec.KtArrayParamsKt#fillInt([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#fillInt([II)V:0") (achates_tv_active% "active:spec.KtArrayParamsKt#fillInt([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#fillInt([II)V:0") "spec.KtArrayParamsKt#fillInt([II)V"

achates_tv_words _root_.Ir.doc "spec.KtArrayParamsKt#fillInt([II)V"

achates_tv_activation_root _root_.Ir.doc "spec.KtArrayParamsKt#fillLong([JJ)V"

achates_tv_active_leaf "active:spec.KtArrayParamsKt#fillLong([JJ)V:0" ["spec.KtArrayParamsKt#fillLong([JJ)V"]

achates_tv_order_key (achates_tv_active% "active:spec.KtArrayParamsKt#fillLong([JJ)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtArrayParamsKt#fillLong([JJ)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtArrayParamsKt#fillLong([JJ)V:0") "spec.KtArrayParamsKt#fillLong([JJ)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtArrayParamsKt#fillLong([JJ)V") (achates_tv_active% "active:spec.KtArrayParamsKt#fillLong([JJ)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#fillLong([JJ)V:0") (achates_tv_active% "active:spec.KtArrayParamsKt#fillLong([JJ)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#fillLong([JJ)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtArrayParamsKt#fillLong([JJ)V" (achates_tv_active% "active:spec.KtArrayParamsKt#fillLong([JJ)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtArrayParamsKt#fillLong([JJ)V" (achates_tv_active% "active:spec.KtArrayParamsKt#fillLong([JJ)V:0")

achates_tv_reads _root_.Ir.doc "spec.KtArrayParamsKt#fillLong([JJ)V"

achates_tv_empty_reads _root_.Ir.doc "spec.KtArrayParamsKt#fillLong([JJ)V"

achates_tv_route_record _root_.Ir.doc "spec.KtArrayParamsKt#fillLong([JJ)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#fillLong([JJ)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#fillLong([JJ)V:0") "spec.KtArrayParamsKt#fillLong([JJ)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#fillLong([JJ)V:0") (achates_tv_active% "active:spec.KtArrayParamsKt#fillLong([JJ)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#fillLong([JJ)V:0") "spec.KtArrayParamsKt#fillLong([JJ)V"

achates_tv_words _root_.Ir.doc "spec.KtArrayParamsKt#fillLong([JJ)V"

achates_tv_activation_root _root_.Ir.doc "spec.KtArrayParamsKt#fillThenBad([II)V"

achates_tv_active_leaf "active:spec.KtArrayParamsKt#fillThenBad([II)V:0" ["spec.KtArrayParamsKt#fillThenBad([II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.KtArrayParamsKt#fillThenBad([II)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtArrayParamsKt#fillThenBad([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtArrayParamsKt#fillThenBad([II)V:0") "spec.KtArrayParamsKt#fillThenBad([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtArrayParamsKt#fillThenBad([II)V") (achates_tv_active% "active:spec.KtArrayParamsKt#fillThenBad([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#fillThenBad([II)V:0") (achates_tv_active% "active:spec.KtArrayParamsKt#fillThenBad([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#fillThenBad([II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtArrayParamsKt#fillThenBad([II)V" (achates_tv_active% "active:spec.KtArrayParamsKt#fillThenBad([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtArrayParamsKt#fillThenBad([II)V" (achates_tv_active% "active:spec.KtArrayParamsKt#fillThenBad([II)V:0")

achates_tv_reads _root_.Ir.doc "spec.KtArrayParamsKt#fillThenBad([II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.KtArrayParamsKt#fillThenBad([II)V"

achates_tv_route_record _root_.Ir.doc "spec.KtArrayParamsKt#fillThenBad([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#fillThenBad([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#fillThenBad([II)V:0") "spec.KtArrayParamsKt#fillThenBad([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#fillThenBad([II)V:0") (achates_tv_active% "active:spec.KtArrayParamsKt#fillThenBad([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#fillThenBad([II)V:0") "spec.KtArrayParamsKt#fillThenBad([II)V"

achates_tv_words _root_.Ir.doc "spec.KtArrayParamsKt#fillThenBad([II)V"

achates_tv_activation_root _root_.Ir.doc "spec.KtArrayParamsKt#minMax([I)I"

achates_tv_active_leaf "active:spec.KtArrayParamsKt#minMax([I)I:0" ["spec.KtArrayParamsKt#minMax([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtArrayParamsKt#minMax([I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtArrayParamsKt#minMax([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtArrayParamsKt#minMax([I)I:0") "spec.KtArrayParamsKt#minMax([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtArrayParamsKt#minMax([I)I") (achates_tv_active% "active:spec.KtArrayParamsKt#minMax([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#minMax([I)I:0") (achates_tv_active% "active:spec.KtArrayParamsKt#minMax([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#minMax([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtArrayParamsKt#minMax([I)I" (achates_tv_active% "active:spec.KtArrayParamsKt#minMax([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtArrayParamsKt#minMax([I)I" (achates_tv_active% "active:spec.KtArrayParamsKt#minMax([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtArrayParamsKt#minMax([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtArrayParamsKt#minMax([I)I"

achates_tv_route_record _root_.Ir.doc "spec.KtArrayParamsKt#minMax([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#minMax([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#minMax([I)I:0") "spec.KtArrayParamsKt#minMax([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#minMax([I)I:0") (achates_tv_active% "active:spec.KtArrayParamsKt#minMax([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#minMax([I)I:0") "spec.KtArrayParamsKt#minMax([I)I"

achates_tv_words _root_.Ir.doc "spec.KtArrayParamsKt#minMax([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtArrayParamsKt#readWriteSame([II)I"

achates_tv_active_leaf "active:spec.KtArrayParamsKt#readWriteSame([II)I:0" ["spec.KtArrayParamsKt#readWriteSame([II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtArrayParamsKt#readWriteSame([II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtArrayParamsKt#readWriteSame([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtArrayParamsKt#readWriteSame([II)I:0") "spec.KtArrayParamsKt#readWriteSame([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtArrayParamsKt#readWriteSame([II)I") (achates_tv_active% "active:spec.KtArrayParamsKt#readWriteSame([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#readWriteSame([II)I:0") (achates_tv_active% "active:spec.KtArrayParamsKt#readWriteSame([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#readWriteSame([II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtArrayParamsKt#readWriteSame([II)I" (achates_tv_active% "active:spec.KtArrayParamsKt#readWriteSame([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtArrayParamsKt#readWriteSame([II)I" (achates_tv_active% "active:spec.KtArrayParamsKt#readWriteSame([II)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtArrayParamsKt#readWriteSame([II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtArrayParamsKt#readWriteSame([II)I"

achates_tv_route_record _root_.Ir.doc "spec.KtArrayParamsKt#readWriteSame([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#readWriteSame([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#readWriteSame([II)I:0") "spec.KtArrayParamsKt#readWriteSame([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#readWriteSame([II)I:0") (achates_tv_active% "active:spec.KtArrayParamsKt#readWriteSame([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#readWriteSame([II)I:0") "spec.KtArrayParamsKt#readWriteSame([II)I"

achates_tv_words _root_.Ir.doc "spec.KtArrayParamsKt#readWriteSame([II)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtArrayParamsKt#reverseByte([B)V"

achates_tv_active_leaf "active:spec.KtArrayParamsKt#reverseByte([B)V:0" ["spec.KtArrayParamsKt#reverseByte([B)V"]

achates_tv_order_key (achates_tv_active% "active:spec.KtArrayParamsKt#reverseByte([B)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtArrayParamsKt#reverseByte([B)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtArrayParamsKt#reverseByte([B)V:0") "spec.KtArrayParamsKt#reverseByte([B)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtArrayParamsKt#reverseByte([B)V") (achates_tv_active% "active:spec.KtArrayParamsKt#reverseByte([B)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#reverseByte([B)V:0") (achates_tv_active% "active:spec.KtArrayParamsKt#reverseByte([B)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#reverseByte([B)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtArrayParamsKt#reverseByte([B)V" (achates_tv_active% "active:spec.KtArrayParamsKt#reverseByte([B)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtArrayParamsKt#reverseByte([B)V" (achates_tv_active% "active:spec.KtArrayParamsKt#reverseByte([B)V:0")

achates_tv_reads _root_.Ir.doc "spec.KtArrayParamsKt#reverseByte([B)V"

achates_tv_empty_reads _root_.Ir.doc "spec.KtArrayParamsKt#reverseByte([B)V"

achates_tv_route_record _root_.Ir.doc "spec.KtArrayParamsKt#reverseByte([B)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#reverseByte([B)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#reverseByte([B)V:0") "spec.KtArrayParamsKt#reverseByte([B)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#reverseByte([B)V:0") (achates_tv_active% "active:spec.KtArrayParamsKt#reverseByte([B)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#reverseByte([B)V:0") "spec.KtArrayParamsKt#reverseByte([B)V"

achates_tv_words _root_.Ir.doc "spec.KtArrayParamsKt#reverseByte([B)V"

achates_tv_activation_root _root_.Ir.doc "spec.KtArrayParamsKt#reverseInt([I)V"

achates_tv_active_leaf "active:spec.KtArrayParamsKt#reverseInt([I)V:0" ["spec.KtArrayParamsKt#reverseInt([I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.KtArrayParamsKt#reverseInt([I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtArrayParamsKt#reverseInt([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtArrayParamsKt#reverseInt([I)V:0") "spec.KtArrayParamsKt#reverseInt([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtArrayParamsKt#reverseInt([I)V") (achates_tv_active% "active:spec.KtArrayParamsKt#reverseInt([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#reverseInt([I)V:0") (achates_tv_active% "active:spec.KtArrayParamsKt#reverseInt([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#reverseInt([I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtArrayParamsKt#reverseInt([I)V" (achates_tv_active% "active:spec.KtArrayParamsKt#reverseInt([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtArrayParamsKt#reverseInt([I)V" (achates_tv_active% "active:spec.KtArrayParamsKt#reverseInt([I)V:0")

achates_tv_reads _root_.Ir.doc "spec.KtArrayParamsKt#reverseInt([I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.KtArrayParamsKt#reverseInt([I)V"

achates_tv_route_record _root_.Ir.doc "spec.KtArrayParamsKt#reverseInt([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#reverseInt([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#reverseInt([I)V:0") "spec.KtArrayParamsKt#reverseInt([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#reverseInt([I)V:0") (achates_tv_active% "active:spec.KtArrayParamsKt#reverseInt([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#reverseInt([I)V:0") "spec.KtArrayParamsKt#reverseInt([I)V"

achates_tv_words _root_.Ir.doc "spec.KtArrayParamsKt#reverseInt([I)V"

achates_tv_activation_root _root_.Ir.doc "spec.KtArrayParamsKt#reverseLong([J)V"

achates_tv_active_leaf "active:spec.KtArrayParamsKt#reverseLong([J)V:0" ["spec.KtArrayParamsKt#reverseLong([J)V"]

achates_tv_order_key (achates_tv_active% "active:spec.KtArrayParamsKt#reverseLong([J)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtArrayParamsKt#reverseLong([J)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtArrayParamsKt#reverseLong([J)V:0") "spec.KtArrayParamsKt#reverseLong([J)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtArrayParamsKt#reverseLong([J)V") (achates_tv_active% "active:spec.KtArrayParamsKt#reverseLong([J)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#reverseLong([J)V:0") (achates_tv_active% "active:spec.KtArrayParamsKt#reverseLong([J)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#reverseLong([J)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtArrayParamsKt#reverseLong([J)V" (achates_tv_active% "active:spec.KtArrayParamsKt#reverseLong([J)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtArrayParamsKt#reverseLong([J)V" (achates_tv_active% "active:spec.KtArrayParamsKt#reverseLong([J)V:0")

achates_tv_reads _root_.Ir.doc "spec.KtArrayParamsKt#reverseLong([J)V"

achates_tv_empty_reads _root_.Ir.doc "spec.KtArrayParamsKt#reverseLong([J)V"

achates_tv_route_record _root_.Ir.doc "spec.KtArrayParamsKt#reverseLong([J)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#reverseLong([J)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#reverseLong([J)V:0") "spec.KtArrayParamsKt#reverseLong([J)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#reverseLong([J)V:0") (achates_tv_active% "active:spec.KtArrayParamsKt#reverseLong([J)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#reverseLong([J)V:0") "spec.KtArrayParamsKt#reverseLong([J)V"

achates_tv_words _root_.Ir.doc "spec.KtArrayParamsKt#reverseLong([J)V"

achates_tv_activation_root _root_.Ir.doc "spec.KtArrayParamsKt#setByte([BII)V"

achates_tv_active_leaf "active:spec.KtArrayParamsKt#setByte([BII)V:0" ["spec.KtArrayParamsKt#setByte([BII)V"]

achates_tv_order_key (achates_tv_active% "active:spec.KtArrayParamsKt#setByte([BII)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtArrayParamsKt#setByte([BII)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtArrayParamsKt#setByte([BII)V:0") "spec.KtArrayParamsKt#setByte([BII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtArrayParamsKt#setByte([BII)V") (achates_tv_active% "active:spec.KtArrayParamsKt#setByte([BII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#setByte([BII)V:0") (achates_tv_active% "active:spec.KtArrayParamsKt#setByte([BII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#setByte([BII)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtArrayParamsKt#setByte([BII)V" (achates_tv_active% "active:spec.KtArrayParamsKt#setByte([BII)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtArrayParamsKt#setByte([BII)V" (achates_tv_active% "active:spec.KtArrayParamsKt#setByte([BII)V:0")

achates_tv_reads _root_.Ir.doc "spec.KtArrayParamsKt#setByte([BII)V"

achates_tv_empty_reads _root_.Ir.doc "spec.KtArrayParamsKt#setByte([BII)V"

achates_tv_route_record _root_.Ir.doc "spec.KtArrayParamsKt#setByte([BII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#setByte([BII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#setByte([BII)V:0") "spec.KtArrayParamsKt#setByte([BII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#setByte([BII)V:0") (achates_tv_active% "active:spec.KtArrayParamsKt#setByte([BII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#setByte([BII)V:0") "spec.KtArrayParamsKt#setByte([BII)V"

achates_tv_words _root_.Ir.doc "spec.KtArrayParamsKt#setByte([BII)V"

achates_tv_activation_root _root_.Ir.doc "spec.KtArrayParamsKt#setLongFromInt([JII)V"

achates_tv_active_leaf "active:spec.KtArrayParamsKt#setLongFromInt([JII)V:0" ["spec.KtArrayParamsKt#setLongFromInt([JII)V"]

achates_tv_order_key (achates_tv_active% "active:spec.KtArrayParamsKt#setLongFromInt([JII)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtArrayParamsKt#setLongFromInt([JII)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtArrayParamsKt#setLongFromInt([JII)V:0") "spec.KtArrayParamsKt#setLongFromInt([JII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtArrayParamsKt#setLongFromInt([JII)V") (achates_tv_active% "active:spec.KtArrayParamsKt#setLongFromInt([JII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#setLongFromInt([JII)V:0") (achates_tv_active% "active:spec.KtArrayParamsKt#setLongFromInt([JII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#setLongFromInt([JII)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtArrayParamsKt#setLongFromInt([JII)V" (achates_tv_active% "active:spec.KtArrayParamsKt#setLongFromInt([JII)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtArrayParamsKt#setLongFromInt([JII)V" (achates_tv_active% "active:spec.KtArrayParamsKt#setLongFromInt([JII)V:0")

achates_tv_reads _root_.Ir.doc "spec.KtArrayParamsKt#setLongFromInt([JII)V"

achates_tv_empty_reads _root_.Ir.doc "spec.KtArrayParamsKt#setLongFromInt([JII)V"

achates_tv_route_record _root_.Ir.doc "spec.KtArrayParamsKt#setLongFromInt([JII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#setLongFromInt([JII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#setLongFromInt([JII)V:0") "spec.KtArrayParamsKt#setLongFromInt([JII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#setLongFromInt([JII)V:0") (achates_tv_active% "active:spec.KtArrayParamsKt#setLongFromInt([JII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#setLongFromInt([JII)V:0") "spec.KtArrayParamsKt#setLongFromInt([JII)V"

achates_tv_words _root_.Ir.doc "spec.KtArrayParamsKt#setLongFromInt([JII)V"

achates_tv_activation_root _root_.Ir.doc "spec.KtArrayParamsKt#sumBytes([B)I"

achates_tv_active_leaf "active:spec.KtArrayParamsKt#sumBytes([B)I:0" ["spec.KtArrayParamsKt#sumBytes([B)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtArrayParamsKt#sumBytes([B)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtArrayParamsKt#sumBytes([B)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtArrayParamsKt#sumBytes([B)I:0") "spec.KtArrayParamsKt#sumBytes([B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtArrayParamsKt#sumBytes([B)I") (achates_tv_active% "active:spec.KtArrayParamsKt#sumBytes([B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#sumBytes([B)I:0") (achates_tv_active% "active:spec.KtArrayParamsKt#sumBytes([B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#sumBytes([B)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtArrayParamsKt#sumBytes([B)I" (achates_tv_active% "active:spec.KtArrayParamsKt#sumBytes([B)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtArrayParamsKt#sumBytes([B)I" (achates_tv_active% "active:spec.KtArrayParamsKt#sumBytes([B)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtArrayParamsKt#sumBytes([B)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtArrayParamsKt#sumBytes([B)I"

achates_tv_route_record _root_.Ir.doc "spec.KtArrayParamsKt#sumBytes([B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#sumBytes([B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#sumBytes([B)I:0") "spec.KtArrayParamsKt#sumBytes([B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#sumBytes([B)I:0") (achates_tv_active% "active:spec.KtArrayParamsKt#sumBytes([B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#sumBytes([B)I:0") "spec.KtArrayParamsKt#sumBytes([B)I"

achates_tv_words _root_.Ir.doc "spec.KtArrayParamsKt#sumBytes([B)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtArrayParamsKt#sumInt([I)I"

achates_tv_active_leaf "active:spec.KtArrayParamsKt#sumInt([I)I:0" ["spec.KtArrayParamsKt#sumInt([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtArrayParamsKt#sumInt([I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtArrayParamsKt#sumInt([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtArrayParamsKt#sumInt([I)I:0") "spec.KtArrayParamsKt#sumInt([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtArrayParamsKt#sumInt([I)I") (achates_tv_active% "active:spec.KtArrayParamsKt#sumInt([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#sumInt([I)I:0") (achates_tv_active% "active:spec.KtArrayParamsKt#sumInt([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#sumInt([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtArrayParamsKt#sumInt([I)I" (achates_tv_active% "active:spec.KtArrayParamsKt#sumInt([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtArrayParamsKt#sumInt([I)I" (achates_tv_active% "active:spec.KtArrayParamsKt#sumInt([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtArrayParamsKt#sumInt([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtArrayParamsKt#sumInt([I)I"

achates_tv_route_record _root_.Ir.doc "spec.KtArrayParamsKt#sumInt([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#sumInt([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#sumInt([I)I:0") "spec.KtArrayParamsKt#sumInt([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#sumInt([I)I:0") (achates_tv_active% "active:spec.KtArrayParamsKt#sumInt([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#sumInt([I)I:0") "spec.KtArrayParamsKt#sumInt([I)I"

achates_tv_words _root_.Ir.doc "spec.KtArrayParamsKt#sumInt([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtArrayParamsKt#sumLong([J)J"

achates_tv_active_leaf "active:spec.KtArrayParamsKt#sumLong([J)J:0" ["spec.KtArrayParamsKt#sumLong([J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.KtArrayParamsKt#sumLong([J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtArrayParamsKt#sumLong([J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtArrayParamsKt#sumLong([J)J:0") "spec.KtArrayParamsKt#sumLong([J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtArrayParamsKt#sumLong([J)J") (achates_tv_active% "active:spec.KtArrayParamsKt#sumLong([J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#sumLong([J)J:0") (achates_tv_active% "active:spec.KtArrayParamsKt#sumLong([J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#sumLong([J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtArrayParamsKt#sumLong([J)J" (achates_tv_active% "active:spec.KtArrayParamsKt#sumLong([J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtArrayParamsKt#sumLong([J)J" (achates_tv_active% "active:spec.KtArrayParamsKt#sumLong([J)J:0")

achates_tv_reads _root_.Ir.doc "spec.KtArrayParamsKt#sumLong([J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.KtArrayParamsKt#sumLong([J)J"

achates_tv_route_record _root_.Ir.doc "spec.KtArrayParamsKt#sumLong([J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#sumLong([J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#sumLong([J)J:0") "spec.KtArrayParamsKt#sumLong([J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#sumLong([J)J:0") (achates_tv_active% "active:spec.KtArrayParamsKt#sumLong([J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#sumLong([J)J:0") "spec.KtArrayParamsKt#sumLong([J)J"

achates_tv_words _root_.Ir.doc "spec.KtArrayParamsKt#sumLong([J)J"

achates_tv_activation_root _root_.Ir.doc "spec.KtArrayParamsKt#swap([III)V"

achates_tv_active_leaf "active:spec.KtArrayParamsKt#swap([III)V:0" ["spec.KtArrayParamsKt#swap([III)V"]

achates_tv_order_key (achates_tv_active% "active:spec.KtArrayParamsKt#swap([III)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtArrayParamsKt#swap([III)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtArrayParamsKt#swap([III)V:0") "spec.KtArrayParamsKt#swap([III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtArrayParamsKt#swap([III)V") (achates_tv_active% "active:spec.KtArrayParamsKt#swap([III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#swap([III)V:0") (achates_tv_active% "active:spec.KtArrayParamsKt#swap([III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#swap([III)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtArrayParamsKt#swap([III)V" (achates_tv_active% "active:spec.KtArrayParamsKt#swap([III)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtArrayParamsKt#swap([III)V" (achates_tv_active% "active:spec.KtArrayParamsKt#swap([III)V:0")

achates_tv_reads _root_.Ir.doc "spec.KtArrayParamsKt#swap([III)V"

achates_tv_empty_reads _root_.Ir.doc "spec.KtArrayParamsKt#swap([III)V"

achates_tv_route_record _root_.Ir.doc "spec.KtArrayParamsKt#swap([III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#swap([III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#swap([III)V:0") "spec.KtArrayParamsKt#swap([III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#swap([III)V:0") (achates_tv_active% "active:spec.KtArrayParamsKt#swap([III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#swap([III)V:0") "spec.KtArrayParamsKt#swap([III)V"

achates_tv_words _root_.Ir.doc "spec.KtArrayParamsKt#swap([III)V"

achates_tv_activation_root _root_.Ir.doc "spec.KtArrayParamsKt#widen([J[I)V"

achates_tv_active_leaf "active:spec.KtArrayParamsKt#widen([J[I)V:0" ["spec.KtArrayParamsKt#widen([J[I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.KtArrayParamsKt#widen([J[I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtArrayParamsKt#widen([J[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtArrayParamsKt#widen([J[I)V:0") "spec.KtArrayParamsKt#widen([J[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtArrayParamsKt#widen([J[I)V") (achates_tv_active% "active:spec.KtArrayParamsKt#widen([J[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#widen([J[I)V:0") (achates_tv_active% "active:spec.KtArrayParamsKt#widen([J[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#widen([J[I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtArrayParamsKt#widen([J[I)V" (achates_tv_active% "active:spec.KtArrayParamsKt#widen([J[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtArrayParamsKt#widen([J[I)V" (achates_tv_active% "active:spec.KtArrayParamsKt#widen([J[I)V:0")

achates_tv_reads _root_.Ir.doc "spec.KtArrayParamsKt#widen([J[I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.KtArrayParamsKt#widen([J[I)V"

achates_tv_route_record _root_.Ir.doc "spec.KtArrayParamsKt#widen([J[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#widen([J[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#widen([J[I)V:0") "spec.KtArrayParamsKt#widen([J[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#widen([J[I)V:0") (achates_tv_active% "active:spec.KtArrayParamsKt#widen([J[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#widen([J[I)V:0") "spec.KtArrayParamsKt#widen([J[I)V"

achates_tv_words _root_.Ir.doc "spec.KtArrayParamsKt#widen([J[I)V"

achates_tv_activation_root _root_.Ir.doc "spec.KtArrayParamsKt#xorBytes([BI)V"

achates_tv_active_leaf "active:spec.KtArrayParamsKt#xorBytes([BI)V:0" ["spec.KtArrayParamsKt#xorBytes([BI)V"]

achates_tv_order_key (achates_tv_active% "active:spec.KtArrayParamsKt#xorBytes([BI)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtArrayParamsKt#xorBytes([BI)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtArrayParamsKt#xorBytes([BI)V:0") "spec.KtArrayParamsKt#xorBytes([BI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtArrayParamsKt#xorBytes([BI)V") (achates_tv_active% "active:spec.KtArrayParamsKt#xorBytes([BI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#xorBytes([BI)V:0") (achates_tv_active% "active:spec.KtArrayParamsKt#xorBytes([BI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#xorBytes([BI)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtArrayParamsKt#xorBytes([BI)V" (achates_tv_active% "active:spec.KtArrayParamsKt#xorBytes([BI)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtArrayParamsKt#xorBytes([BI)V" (achates_tv_active% "active:spec.KtArrayParamsKt#xorBytes([BI)V:0")

achates_tv_reads _root_.Ir.doc "spec.KtArrayParamsKt#xorBytes([BI)V"

achates_tv_empty_reads _root_.Ir.doc "spec.KtArrayParamsKt#xorBytes([BI)V"

achates_tv_route_record _root_.Ir.doc "spec.KtArrayParamsKt#xorBytes([BI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#xorBytes([BI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#xorBytes([BI)V:0") "spec.KtArrayParamsKt#xorBytes([BI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#xorBytes([BI)V:0") (achates_tv_active% "active:spec.KtArrayParamsKt#xorBytes([BI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtArrayParamsKt#xorBytes([BI)V:0") "spec.KtArrayParamsKt#xorBytes([BI)V"

achates_tv_words _root_.Ir.doc "spec.KtArrayParamsKt#xorBytes([BI)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.countBelow.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.countBelow.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.countBelow.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.countBelow.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.countBelow.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.countBelow.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.countBelow.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.countBelow.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.countBelow.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.countBelow.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.countBelow.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.countBelow.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.countBelow.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.countBelow.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.countBelow.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.countBelow.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.countBelow.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.countBelow.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.countBelow.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.countBelow.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.minMax.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.minMax.loop0 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.minMax.loop0 2
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.minMax.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.minMax.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.minMax.loop0 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.minMax.loop0 2
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.minMax.loop0 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.minMax.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.minMax.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.minMax.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.minMax.loop0 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.minMax.loop0 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.minMax.loop0 2
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.minMax.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.minMax.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.minMax.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.minMax.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.minMax.join1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.minMax.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.minMax.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.minMax.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.minMax.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.minMax.join2
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.minMax.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.minMax.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.minMax.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.addInto.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.KtArrayParamsKt.addInto.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.addInto.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.addIntoLong.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.KtArrayParamsKt.addIntoLong.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.addIntoLong.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.clearAll.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.KtArrayParamsKt.clearAll.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.clearAll.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.clearAll.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.KtArrayParamsKt.clearAll.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.clearAll.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.clearAll.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.KtArrayParamsKt.clearAll.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.clearAll.loop2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.copyBytesToInts.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.KtArrayParamsKt.copyBytesToInts.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.copyBytesToInts.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.fillByte.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.KtArrayParamsKt.fillByte.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.fillByte.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.fillInt.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.KtArrayParamsKt.fillInt.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.fillInt.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.fillLong.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.KtArrayParamsKt.fillLong.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.fillLong.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.fillThenBad.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.KtArrayParamsKt.fillThenBad.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.fillThenBad.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.reverseByte.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.KtArrayParamsKt.reverseByte.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.reverseByte.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.reverseInt.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.KtArrayParamsKt.reverseInt.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.reverseInt.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.reverseLong.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.KtArrayParamsKt.reverseLong.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.reverseLong.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.sumBytes.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.KtArrayParamsKt.sumBytes.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.sumBytes.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.sumInt.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.KtArrayParamsKt.sumInt.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.sumInt.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.sumLong.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.KtArrayParamsKt.sumLong.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.sumLong.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.widen.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.KtArrayParamsKt.widen.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.widen.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.xorBytes.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.KtArrayParamsKt.xorBytes.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtArrayParamsKt.xorBytes.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.KtArrayParamsKt#addInto([I[I)V" _root_.spec.KtArrayParamsKt.addInto

achates_tv_scalar_entry _root_.Ir.doc "spec.KtArrayParamsKt#addIntoLong([J[J)V" _root_.spec.KtArrayParamsKt.addIntoLong

achates_tv_scalar_entry _root_.Ir.doc "spec.KtArrayParamsKt#clearAll([I[J[B)V" _root_.spec.KtArrayParamsKt.clearAll

achates_tv_scalar_entry _root_.Ir.doc "spec.KtArrayParamsKt#copyBytesToInts([I[B)V" _root_.spec.KtArrayParamsKt.copyBytesToInts

achates_tv_scalar_entry _root_.Ir.doc "spec.KtArrayParamsKt#countBelow([JJ)I" _root_.spec.KtArrayParamsKt.countBelow

achates_tv_scalar_entry _root_.Ir.doc "spec.KtArrayParamsKt#fillByte([BI)V" _root_.spec.KtArrayParamsKt.fillByte

achates_tv_scalar_entry _root_.Ir.doc "spec.KtArrayParamsKt#fillInt([II)V" _root_.spec.KtArrayParamsKt.fillInt

achates_tv_scalar_entry _root_.Ir.doc "spec.KtArrayParamsKt#fillLong([JJ)V" _root_.spec.KtArrayParamsKt.fillLong

achates_tv_scalar_entry _root_.Ir.doc "spec.KtArrayParamsKt#fillThenBad([II)V" _root_.spec.KtArrayParamsKt.fillThenBad

achates_tv_scalar_entry _root_.Ir.doc "spec.KtArrayParamsKt#minMax([I)I" _root_.spec.KtArrayParamsKt.minMax

achates_tv_scalar_entry _root_.Ir.doc "spec.KtArrayParamsKt#readWriteSame([II)I" _root_.spec.KtArrayParamsKt.readWriteSame

achates_tv_scalar_entry _root_.Ir.doc "spec.KtArrayParamsKt#reverseByte([B)V" _root_.spec.KtArrayParamsKt.reverseByte

achates_tv_scalar_entry _root_.Ir.doc "spec.KtArrayParamsKt#reverseInt([I)V" _root_.spec.KtArrayParamsKt.reverseInt

achates_tv_scalar_entry _root_.Ir.doc "spec.KtArrayParamsKt#reverseLong([J)V" _root_.spec.KtArrayParamsKt.reverseLong

achates_tv_scalar_entry _root_.Ir.doc "spec.KtArrayParamsKt#setByte([BII)V" _root_.spec.KtArrayParamsKt.setByte

achates_tv_scalar_entry _root_.Ir.doc "spec.KtArrayParamsKt#setLongFromInt([JII)V" _root_.spec.KtArrayParamsKt.setLongFromInt

achates_tv_scalar_entry _root_.Ir.doc "spec.KtArrayParamsKt#sumBytes([B)I" _root_.spec.KtArrayParamsKt.sumBytes

achates_tv_scalar_entry _root_.Ir.doc "spec.KtArrayParamsKt#sumInt([I)I" _root_.spec.KtArrayParamsKt.sumInt

achates_tv_scalar_entry _root_.Ir.doc "spec.KtArrayParamsKt#sumLong([J)J" _root_.spec.KtArrayParamsKt.sumLong

achates_tv_scalar_entry _root_.Ir.doc "spec.KtArrayParamsKt#swap([III)V" _root_.spec.KtArrayParamsKt.swap

achates_tv_scalar_entry _root_.Ir.doc "spec.KtArrayParamsKt#widen([J[I)V" _root_.spec.KtArrayParamsKt.widen

achates_tv_scalar_entry _root_.Ir.doc "spec.KtArrayParamsKt#xorBytes([BI)V" _root_.spec.KtArrayParamsKt.xorBytes

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#addInto([I[I)V" _root_.spec.KtArrayParamsKt.addInto _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#addInto([I[I)V" _root_.spec.KtArrayParamsKt.addInto _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtArrayParamsKt#addInto([I[I)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.KtArrayParamsKt.addInto.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtArrayParamsKt#addInto([I[I)V" _root_.spec.KtArrayParamsKt.addInto [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#addIntoLong([J[J)V" _root_.spec.KtArrayParamsKt.addIntoLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#addIntoLong([J[J)V" _root_.spec.KtArrayParamsKt.addIntoLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtArrayParamsKt#addIntoLong([J[J)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.ladd,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.J,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.KtArrayParamsKt.addIntoLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtArrayParamsKt#addIntoLong([J[J)V" _root_.spec.KtArrayParamsKt.addIntoLong [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#clearAll([I[J[B)V" _root_.spec.KtArrayParamsKt.clearAll _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#clearAll([I[J[B)V" _root_.spec.KtArrayParamsKt.clearAll _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtArrayParamsKt#clearAll([I[J[B)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.B,type.I,type.J,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.KtArrayParamsKt.clearAll.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtArrayParamsKt#clearAll([I[J[B)V" _root_.spec.KtArrayParamsKt.clearAll [0, 1, 2] [(.nonnull 0), (.nonnull 1), (.nonnull 2), (.unshared 0), (.unshared 1), (.unshared 2), (.disjoint 0 1), (.disjoint 0 2), (.disjoint 1 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#copyBytesToInts([I[B)V" _root_.spec.KtArrayParamsKt.copyBytesToInts _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#copyBytesToInts([I[B)V" _root_.spec.KtArrayParamsKt.copyBytesToInts _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtArrayParamsKt#copyBytesToInts([I[B)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.KtArrayParamsKt.copyBytesToInts.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtArrayParamsKt#copyBytesToInts([I[B)V" _root_.spec.KtArrayParamsKt.copyBytesToInts [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#countBelow([JJ)I" _root_.spec.KtArrayParamsKt.countBelow _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#countBelow([JJ)I" _root_.spec.KtArrayParamsKt.countBelow _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtArrayParamsKt#countBelow([JJ)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmplt,op.lcmp,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.KtArrayParamsKt.countBelow.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtArrayParamsKt#countBelow([JJ)I" _root_.spec.KtArrayParamsKt.countBelow [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#fillByte([BI)V" _root_.spec.KtArrayParamsKt.fillByte _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#fillByte([BI)V" _root_.spec.KtArrayParamsKt.fillByte _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtArrayParamsKt#fillByte([BI)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.KtArrayParamsKt.fillByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtArrayParamsKt#fillByte([BI)V" _root_.spec.KtArrayParamsKt.fillByte [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#fillInt([II)V" _root_.spec.KtArrayParamsKt.fillInt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#fillInt([II)V" _root_.spec.KtArrayParamsKt.fillInt _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtArrayParamsKt#fillInt([II)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.KtArrayParamsKt.fillInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtArrayParamsKt#fillInt([II)V" _root_.spec.KtArrayParamsKt.fillInt [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#fillLong([JJ)V" _root_.spec.KtArrayParamsKt.fillLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#fillLong([JJ)V" _root_.spec.KtArrayParamsKt.fillLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtArrayParamsKt#fillLong([JJ)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.J,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.KtArrayParamsKt.fillLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtArrayParamsKt#fillLong([JJ)V" _root_.spec.KtArrayParamsKt.fillLong [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#fillThenBad([II)V" _root_.spec.KtArrayParamsKt.fillThenBad _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#fillThenBad([II)V" _root_.spec.KtArrayParamsKt.fillThenBad _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtArrayParamsKt#fillThenBad([II)V"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.KtArrayParamsKt.fillThenBad.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtArrayParamsKt#fillThenBad([II)V" _root_.spec.KtArrayParamsKt.fillThenBad [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#minMax([I)I" _root_.spec.KtArrayParamsKt.minMax _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#minMax([I)I" _root_.spec.KtArrayParamsKt.minMax _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtArrayParamsKt#minMax([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.icmpgt,op.icmplt,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.KtArrayParamsKt.minMax.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtArrayParamsKt#minMax([I)I" _root_.spec.KtArrayParamsKt.minMax [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#readWriteSame([II)I" _root_.spec.KtArrayParamsKt.readWriteSame _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#readWriteSame([II)I" _root_.spec.KtArrayParamsKt.readWriteSame _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtArrayParamsKt#readWriteSame([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem spec.KtArrayParamsKt.readWriteSame.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtArrayParamsKt#readWriteSame([II)I" _root_.spec.KtArrayParamsKt.readWriteSame [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#reverseByte([B)V" _root_.spec.KtArrayParamsKt.reverseByte _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#reverseByte([B)V" _root_.spec.KtArrayParamsKt.reverseByte _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtArrayParamsKt#reverseByte([B)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.KtArrayParamsKt.reverseByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtArrayParamsKt#reverseByte([B)V" _root_.spec.KtArrayParamsKt.reverseByte [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#reverseInt([I)V" _root_.spec.KtArrayParamsKt.reverseInt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#reverseInt([I)V" _root_.spec.KtArrayParamsKt.reverseInt _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtArrayParamsKt#reverseInt([I)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.KtArrayParamsKt.reverseInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtArrayParamsKt#reverseInt([I)V" _root_.spec.KtArrayParamsKt.reverseInt [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#reverseLong([J)V" _root_.spec.KtArrayParamsKt.reverseLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#reverseLong([J)V" _root_.spec.KtArrayParamsKt.reverseLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtArrayParamsKt#reverseLong([J)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.J,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.KtArrayParamsKt.reverseLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtArrayParamsKt#reverseLong([J)V" _root_.spec.KtArrayParamsKt.reverseLong [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#setByte([BII)V" _root_.spec.KtArrayParamsKt.setByte _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#setByte([BII)V" _root_.spec.KtArrayParamsKt.setByte _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtArrayParamsKt#setByte([BII)V"
-- tv-kinds: expr.conv,expr.load,op.i2b,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.KtArrayParamsKt.setByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtArrayParamsKt#setByte([BII)V" _root_.spec.KtArrayParamsKt.setByte [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#setLongFromInt([JII)V" _root_.spec.KtArrayParamsKt.setLongFromInt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#setLongFromInt([JII)V" _root_.spec.KtArrayParamsKt.setLongFromInt _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtArrayParamsKt#setLongFromInt([JII)V"
-- tv-kinds: expr.conv,expr.load,op.i2l,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.KtArrayParamsKt.setLongFromInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtArrayParamsKt#setLongFromInt([JII)V" _root_.spec.KtArrayParamsKt.setLongFromInt [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#sumBytes([B)I" _root_.spec.KtArrayParamsKt.sumBytes _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#sumBytes([B)I" _root_.spec.KtArrayParamsKt.sumBytes _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtArrayParamsKt#sumBytes([B)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.KtArrayParamsKt.sumBytes.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtArrayParamsKt#sumBytes([B)I" _root_.spec.KtArrayParamsKt.sumBytes [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#sumInt([I)I" _root_.spec.KtArrayParamsKt.sumInt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#sumInt([I)I" _root_.spec.KtArrayParamsKt.sumInt _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtArrayParamsKt#sumInt([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.KtArrayParamsKt.sumInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtArrayParamsKt#sumInt([I)I" _root_.spec.KtArrayParamsKt.sumInt [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#sumLong([J)J" _root_.spec.KtArrayParamsKt.sumLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#sumLong([J)J" _root_.spec.KtArrayParamsKt.sumLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtArrayParamsKt#sumLong([J)J"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.ladd,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.KtArrayParamsKt.sumLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtArrayParamsKt#sumLong([J)J" _root_.spec.KtArrayParamsKt.sumLong [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#swap([III)V" _root_.spec.KtArrayParamsKt.swap _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#swap([III)V" _root_.spec.KtArrayParamsKt.swap _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtArrayParamsKt#swap([III)V"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.KtArrayParamsKt.swap.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtArrayParamsKt#swap([III)V" _root_.spec.KtArrayParamsKt.swap [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#widen([J[I)V" _root_.spec.KtArrayParamsKt.widen _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#widen([J[I)V" _root_.spec.KtArrayParamsKt.widen _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtArrayParamsKt#widen([J[I)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.J,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.KtArrayParamsKt.widen.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtArrayParamsKt#widen([J[I)V" _root_.spec.KtArrayParamsKt.widen [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#xorBytes([BI)V" _root_.spec.KtArrayParamsKt.xorBytes _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtArrayParamsKt#xorBytes([BI)V" _root_.spec.KtArrayParamsKt.xorBytes _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtArrayParamsKt#xorBytes([BI)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.icmpge,op.ixor,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.KtArrayParamsKt.xorBytes.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtArrayParamsKt#xorBytes([BI)V" _root_.spec.KtArrayParamsKt.xorBytes [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
