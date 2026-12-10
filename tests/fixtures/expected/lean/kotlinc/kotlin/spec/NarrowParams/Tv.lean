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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 14 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 32

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NarrowParamsKt#addBytes(BB)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NarrowParamsKt#addShorts(SS)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NarrowParamsKt#compareBytes(BB)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NarrowParamsKt#fromByte(B)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NarrowParamsKt#fromChar(C)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NarrowParamsKt#isUpper(C)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NarrowParamsKt#layout(BCJSI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NarrowParamsKt#mix(BSC)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NarrowParamsKt#negate(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NarrowParamsKt#nextChar(C)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NarrowParamsKt#passByte(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NarrowParamsKt#passChar(C)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NarrowParamsKt#passShort(S)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NarrowParamsKt#widenByte(B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NarrowParamsKt#widenByteToLong(B)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NarrowParamsKt#widenChar(C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NarrowParamsKt#widenCharToLong(C)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NarrowParamsKt#widenShort(S)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NarrowParamsKt#addBytes(BB)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NarrowParamsKt#addShorts(SS)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NarrowParamsKt#compareBytes(BB)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NarrowParamsKt#fromByte(B)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NarrowParamsKt#fromChar(C)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NarrowParamsKt#isUpper(C)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NarrowParamsKt#layout(BCJSI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NarrowParamsKt#mix(BSC)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NarrowParamsKt#negate(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NarrowParamsKt#nextChar(C)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NarrowParamsKt#passByte(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NarrowParamsKt#passChar(C)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NarrowParamsKt#passShort(S)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NarrowParamsKt#widenByte(B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NarrowParamsKt#widenByteToLong(B)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NarrowParamsKt#widenChar(C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NarrowParamsKt#widenCharToLong(C)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NarrowParamsKt#widenShort(S)I"

achates_tv_activation_root _root_.Ir.doc "spec.NarrowParamsKt#addBytes(BB)B"

achates_tv_active_leaf "active:spec.NarrowParamsKt#addBytes(BB)B:0" ["spec.NarrowParamsKt#addBytes(BB)B"]

achates_tv_order_key (achates_tv_active% "active:spec.NarrowParamsKt#addBytes(BB)B:0") 0

achates_tv_order (achates_tv_active% "active:spec.NarrowParamsKt#addBytes(BB)B:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NarrowParamsKt#addBytes(BB)B:0") "spec.NarrowParamsKt#addBytes(BB)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NarrowParamsKt#addBytes(BB)B") (achates_tv_active% "active:spec.NarrowParamsKt#addBytes(BB)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#addBytes(BB)B:0") (achates_tv_active% "active:spec.NarrowParamsKt#addBytes(BB)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#addBytes(BB)B:0")

achates_tv_activation_included _root_.Ir.doc "spec.NarrowParamsKt#addBytes(BB)B" (achates_tv_active% "active:spec.NarrowParamsKt#addBytes(BB)B:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NarrowParamsKt#addBytes(BB)B" (achates_tv_active% "active:spec.NarrowParamsKt#addBytes(BB)B:0")

achates_tv_reads _root_.Ir.doc "spec.NarrowParamsKt#addBytes(BB)B"

achates_tv_empty_reads _root_.Ir.doc "spec.NarrowParamsKt#addBytes(BB)B"

achates_tv_route_record _root_.Ir.doc "spec.NarrowParamsKt#addBytes(BB)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#addBytes(BB)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#addBytes(BB)B:0") "spec.NarrowParamsKt#addBytes(BB)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#addBytes(BB)B:0") (achates_tv_active% "active:spec.NarrowParamsKt#addBytes(BB)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#addBytes(BB)B:0") "spec.NarrowParamsKt#addBytes(BB)B"

achates_tv_words _root_.Ir.doc "spec.NarrowParamsKt#addBytes(BB)B"

achates_tv_activation_root _root_.Ir.doc "spec.NarrowParamsKt#addShorts(SS)S"

achates_tv_active_leaf "active:spec.NarrowParamsKt#addShorts(SS)S:0" ["spec.NarrowParamsKt#addShorts(SS)S"]

achates_tv_order_key (achates_tv_active% "active:spec.NarrowParamsKt#addShorts(SS)S:0") 0

achates_tv_order (achates_tv_active% "active:spec.NarrowParamsKt#addShorts(SS)S:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NarrowParamsKt#addShorts(SS)S:0") "spec.NarrowParamsKt#addShorts(SS)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NarrowParamsKt#addShorts(SS)S") (achates_tv_active% "active:spec.NarrowParamsKt#addShorts(SS)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#addShorts(SS)S:0") (achates_tv_active% "active:spec.NarrowParamsKt#addShorts(SS)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#addShorts(SS)S:0")

achates_tv_activation_included _root_.Ir.doc "spec.NarrowParamsKt#addShorts(SS)S" (achates_tv_active% "active:spec.NarrowParamsKt#addShorts(SS)S:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NarrowParamsKt#addShorts(SS)S" (achates_tv_active% "active:spec.NarrowParamsKt#addShorts(SS)S:0")

achates_tv_reads _root_.Ir.doc "spec.NarrowParamsKt#addShorts(SS)S"

achates_tv_empty_reads _root_.Ir.doc "spec.NarrowParamsKt#addShorts(SS)S"

achates_tv_route_record _root_.Ir.doc "spec.NarrowParamsKt#addShorts(SS)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#addShorts(SS)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#addShorts(SS)S:0") "spec.NarrowParamsKt#addShorts(SS)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#addShorts(SS)S:0") (achates_tv_active% "active:spec.NarrowParamsKt#addShorts(SS)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#addShorts(SS)S:0") "spec.NarrowParamsKt#addShorts(SS)S"

achates_tv_words _root_.Ir.doc "spec.NarrowParamsKt#addShorts(SS)S"

achates_tv_activation_root _root_.Ir.doc "spec.NarrowParamsKt#compareBytes(BB)I"

achates_tv_active_leaf "active:spec.NarrowParamsKt#compareBytes(BB)I:0" ["spec.NarrowParamsKt#compareBytes(BB)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NarrowParamsKt#compareBytes(BB)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NarrowParamsKt#compareBytes(BB)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NarrowParamsKt#compareBytes(BB)I:0") "spec.NarrowParamsKt#compareBytes(BB)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NarrowParamsKt#compareBytes(BB)I") (achates_tv_active% "active:spec.NarrowParamsKt#compareBytes(BB)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#compareBytes(BB)I:0") (achates_tv_active% "active:spec.NarrowParamsKt#compareBytes(BB)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#compareBytes(BB)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NarrowParamsKt#compareBytes(BB)I" (achates_tv_active% "active:spec.NarrowParamsKt#compareBytes(BB)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NarrowParamsKt#compareBytes(BB)I" (achates_tv_active% "active:spec.NarrowParamsKt#compareBytes(BB)I:0")

achates_tv_reads _root_.Ir.doc "spec.NarrowParamsKt#compareBytes(BB)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NarrowParamsKt#compareBytes(BB)I"

achates_tv_route_record _root_.Ir.doc "spec.NarrowParamsKt#compareBytes(BB)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#compareBytes(BB)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#compareBytes(BB)I:0") "spec.NarrowParamsKt#compareBytes(BB)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#compareBytes(BB)I:0") (achates_tv_active% "active:spec.NarrowParamsKt#compareBytes(BB)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#compareBytes(BB)I:0") "spec.NarrowParamsKt#compareBytes(BB)I"

achates_tv_words _root_.Ir.doc "spec.NarrowParamsKt#compareBytes(BB)I"

achates_tv_activation_root _root_.Ir.doc "spec.NarrowParamsKt#fromByte(B)C"

achates_tv_active_leaf "active:spec.NarrowParamsKt#fromByte(B)C:0" ["spec.NarrowParamsKt#fromByte(B)C"]

achates_tv_order_key (achates_tv_active% "active:spec.NarrowParamsKt#fromByte(B)C:0") 0

achates_tv_order (achates_tv_active% "active:spec.NarrowParamsKt#fromByte(B)C:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NarrowParamsKt#fromByte(B)C:0") "spec.NarrowParamsKt#fromByte(B)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NarrowParamsKt#fromByte(B)C") (achates_tv_active% "active:spec.NarrowParamsKt#fromByte(B)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#fromByte(B)C:0") (achates_tv_active% "active:spec.NarrowParamsKt#fromByte(B)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#fromByte(B)C:0")

achates_tv_activation_included _root_.Ir.doc "spec.NarrowParamsKt#fromByte(B)C" (achates_tv_active% "active:spec.NarrowParamsKt#fromByte(B)C:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NarrowParamsKt#fromByte(B)C" (achates_tv_active% "active:spec.NarrowParamsKt#fromByte(B)C:0")

achates_tv_reads _root_.Ir.doc "spec.NarrowParamsKt#fromByte(B)C"

achates_tv_empty_reads _root_.Ir.doc "spec.NarrowParamsKt#fromByte(B)C"

achates_tv_route_record _root_.Ir.doc "spec.NarrowParamsKt#fromByte(B)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#fromByte(B)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#fromByte(B)C:0") "spec.NarrowParamsKt#fromByte(B)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#fromByte(B)C:0") (achates_tv_active% "active:spec.NarrowParamsKt#fromByte(B)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#fromByte(B)C:0") "spec.NarrowParamsKt#fromByte(B)C"

achates_tv_words _root_.Ir.doc "spec.NarrowParamsKt#fromByte(B)C"

achates_tv_activation_root _root_.Ir.doc "spec.NarrowParamsKt#fromChar(C)B"

achates_tv_active_leaf "active:spec.NarrowParamsKt#fromChar(C)B:0" ["spec.NarrowParamsKt#fromChar(C)B"]

achates_tv_order_key (achates_tv_active% "active:spec.NarrowParamsKt#fromChar(C)B:0") 0

achates_tv_order (achates_tv_active% "active:spec.NarrowParamsKt#fromChar(C)B:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NarrowParamsKt#fromChar(C)B:0") "spec.NarrowParamsKt#fromChar(C)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NarrowParamsKt#fromChar(C)B") (achates_tv_active% "active:spec.NarrowParamsKt#fromChar(C)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#fromChar(C)B:0") (achates_tv_active% "active:spec.NarrowParamsKt#fromChar(C)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#fromChar(C)B:0")

achates_tv_activation_included _root_.Ir.doc "spec.NarrowParamsKt#fromChar(C)B" (achates_tv_active% "active:spec.NarrowParamsKt#fromChar(C)B:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NarrowParamsKt#fromChar(C)B" (achates_tv_active% "active:spec.NarrowParamsKt#fromChar(C)B:0")

achates_tv_reads _root_.Ir.doc "spec.NarrowParamsKt#fromChar(C)B"

achates_tv_empty_reads _root_.Ir.doc "spec.NarrowParamsKt#fromChar(C)B"

achates_tv_route_record _root_.Ir.doc "spec.NarrowParamsKt#fromChar(C)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#fromChar(C)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#fromChar(C)B:0") "spec.NarrowParamsKt#fromChar(C)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#fromChar(C)B:0") (achates_tv_active% "active:spec.NarrowParamsKt#fromChar(C)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#fromChar(C)B:0") "spec.NarrowParamsKt#fromChar(C)B"

achates_tv_words _root_.Ir.doc "spec.NarrowParamsKt#fromChar(C)B"

achates_tv_activation_root _root_.Ir.doc "spec.NarrowParamsKt#isUpper(C)Z"

achates_tv_active_leaf "active:spec.NarrowParamsKt#isUpper(C)Z:0" ["spec.NarrowParamsKt#isUpper(C)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.NarrowParamsKt#isUpper(C)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.NarrowParamsKt#isUpper(C)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NarrowParamsKt#isUpper(C)Z:0") "spec.NarrowParamsKt#isUpper(C)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NarrowParamsKt#isUpper(C)Z") (achates_tv_active% "active:spec.NarrowParamsKt#isUpper(C)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#isUpper(C)Z:0") (achates_tv_active% "active:spec.NarrowParamsKt#isUpper(C)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#isUpper(C)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.NarrowParamsKt#isUpper(C)Z" (achates_tv_active% "active:spec.NarrowParamsKt#isUpper(C)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NarrowParamsKt#isUpper(C)Z" (achates_tv_active% "active:spec.NarrowParamsKt#isUpper(C)Z:0")

achates_tv_reads _root_.Ir.doc "spec.NarrowParamsKt#isUpper(C)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.NarrowParamsKt#isUpper(C)Z"

achates_tv_route_record _root_.Ir.doc "spec.NarrowParamsKt#isUpper(C)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#isUpper(C)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#isUpper(C)Z:0") "spec.NarrowParamsKt#isUpper(C)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#isUpper(C)Z:0") (achates_tv_active% "active:spec.NarrowParamsKt#isUpper(C)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#isUpper(C)Z:0") "spec.NarrowParamsKt#isUpper(C)Z"

achates_tv_words _root_.Ir.doc "spec.NarrowParamsKt#isUpper(C)Z"

achates_tv_activation_root _root_.Ir.doc "spec.NarrowParamsKt#layout(BCJSI)I"

achates_tv_active_leaf "active:spec.NarrowParamsKt#layout(BCJSI)I:0" ["spec.NarrowParamsKt#layout(BCJSI)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NarrowParamsKt#layout(BCJSI)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NarrowParamsKt#layout(BCJSI)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NarrowParamsKt#layout(BCJSI)I:0") "spec.NarrowParamsKt#layout(BCJSI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NarrowParamsKt#layout(BCJSI)I") (achates_tv_active% "active:spec.NarrowParamsKt#layout(BCJSI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#layout(BCJSI)I:0") (achates_tv_active% "active:spec.NarrowParamsKt#layout(BCJSI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#layout(BCJSI)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NarrowParamsKt#layout(BCJSI)I" (achates_tv_active% "active:spec.NarrowParamsKt#layout(BCJSI)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NarrowParamsKt#layout(BCJSI)I" (achates_tv_active% "active:spec.NarrowParamsKt#layout(BCJSI)I:0")

achates_tv_reads _root_.Ir.doc "spec.NarrowParamsKt#layout(BCJSI)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NarrowParamsKt#layout(BCJSI)I"

achates_tv_route_record _root_.Ir.doc "spec.NarrowParamsKt#layout(BCJSI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#layout(BCJSI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#layout(BCJSI)I:0") "spec.NarrowParamsKt#layout(BCJSI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#layout(BCJSI)I:0") (achates_tv_active% "active:spec.NarrowParamsKt#layout(BCJSI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#layout(BCJSI)I:0") "spec.NarrowParamsKt#layout(BCJSI)I"

achates_tv_words _root_.Ir.doc "spec.NarrowParamsKt#layout(BCJSI)I"

achates_tv_activation_root _root_.Ir.doc "spec.NarrowParamsKt#mix(BSC)I"

achates_tv_active_leaf "active:spec.NarrowParamsKt#mix(BSC)I:0" ["spec.NarrowParamsKt#mix(BSC)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NarrowParamsKt#mix(BSC)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NarrowParamsKt#mix(BSC)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NarrowParamsKt#mix(BSC)I:0") "spec.NarrowParamsKt#mix(BSC)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NarrowParamsKt#mix(BSC)I") (achates_tv_active% "active:spec.NarrowParamsKt#mix(BSC)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#mix(BSC)I:0") (achates_tv_active% "active:spec.NarrowParamsKt#mix(BSC)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#mix(BSC)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NarrowParamsKt#mix(BSC)I" (achates_tv_active% "active:spec.NarrowParamsKt#mix(BSC)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NarrowParamsKt#mix(BSC)I" (achates_tv_active% "active:spec.NarrowParamsKt#mix(BSC)I:0")

achates_tv_reads _root_.Ir.doc "spec.NarrowParamsKt#mix(BSC)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NarrowParamsKt#mix(BSC)I"

achates_tv_route_record _root_.Ir.doc "spec.NarrowParamsKt#mix(BSC)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#mix(BSC)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#mix(BSC)I:0") "spec.NarrowParamsKt#mix(BSC)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#mix(BSC)I:0") (achates_tv_active% "active:spec.NarrowParamsKt#mix(BSC)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#mix(BSC)I:0") "spec.NarrowParamsKt#mix(BSC)I"

achates_tv_words _root_.Ir.doc "spec.NarrowParamsKt#mix(BSC)I"

achates_tv_activation_root _root_.Ir.doc "spec.NarrowParamsKt#negate(B)B"

achates_tv_active_leaf "active:spec.NarrowParamsKt#negate(B)B:0" ["spec.NarrowParamsKt#negate(B)B"]

achates_tv_order_key (achates_tv_active% "active:spec.NarrowParamsKt#negate(B)B:0") 0

achates_tv_order (achates_tv_active% "active:spec.NarrowParamsKt#negate(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NarrowParamsKt#negate(B)B:0") "spec.NarrowParamsKt#negate(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NarrowParamsKt#negate(B)B") (achates_tv_active% "active:spec.NarrowParamsKt#negate(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#negate(B)B:0") (achates_tv_active% "active:spec.NarrowParamsKt#negate(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#negate(B)B:0")

achates_tv_activation_included _root_.Ir.doc "spec.NarrowParamsKt#negate(B)B" (achates_tv_active% "active:spec.NarrowParamsKt#negate(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NarrowParamsKt#negate(B)B" (achates_tv_active% "active:spec.NarrowParamsKt#negate(B)B:0")

achates_tv_reads _root_.Ir.doc "spec.NarrowParamsKt#negate(B)B"

achates_tv_empty_reads _root_.Ir.doc "spec.NarrowParamsKt#negate(B)B"

achates_tv_route_record _root_.Ir.doc "spec.NarrowParamsKt#negate(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#negate(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#negate(B)B:0") "spec.NarrowParamsKt#negate(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#negate(B)B:0") (achates_tv_active% "active:spec.NarrowParamsKt#negate(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#negate(B)B:0") "spec.NarrowParamsKt#negate(B)B"

achates_tv_words _root_.Ir.doc "spec.NarrowParamsKt#negate(B)B"

achates_tv_activation_root _root_.Ir.doc "spec.NarrowParamsKt#nextChar(C)C"

achates_tv_active_leaf "active:spec.NarrowParamsKt#nextChar(C)C:0" ["spec.NarrowParamsKt#nextChar(C)C"]

achates_tv_order_key (achates_tv_active% "active:spec.NarrowParamsKt#nextChar(C)C:0") 0

achates_tv_order (achates_tv_active% "active:spec.NarrowParamsKt#nextChar(C)C:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NarrowParamsKt#nextChar(C)C:0") "spec.NarrowParamsKt#nextChar(C)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NarrowParamsKt#nextChar(C)C") (achates_tv_active% "active:spec.NarrowParamsKt#nextChar(C)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#nextChar(C)C:0") (achates_tv_active% "active:spec.NarrowParamsKt#nextChar(C)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#nextChar(C)C:0")

achates_tv_activation_included _root_.Ir.doc "spec.NarrowParamsKt#nextChar(C)C" (achates_tv_active% "active:spec.NarrowParamsKt#nextChar(C)C:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NarrowParamsKt#nextChar(C)C" (achates_tv_active% "active:spec.NarrowParamsKt#nextChar(C)C:0")

achates_tv_reads _root_.Ir.doc "spec.NarrowParamsKt#nextChar(C)C"

achates_tv_empty_reads _root_.Ir.doc "spec.NarrowParamsKt#nextChar(C)C"

achates_tv_route_record _root_.Ir.doc "spec.NarrowParamsKt#nextChar(C)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#nextChar(C)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#nextChar(C)C:0") "spec.NarrowParamsKt#nextChar(C)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#nextChar(C)C:0") (achates_tv_active% "active:spec.NarrowParamsKt#nextChar(C)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#nextChar(C)C:0") "spec.NarrowParamsKt#nextChar(C)C"

achates_tv_words _root_.Ir.doc "spec.NarrowParamsKt#nextChar(C)C"

achates_tv_activation_root _root_.Ir.doc "spec.NarrowParamsKt#passByte(B)B"

achates_tv_active_leaf "active:spec.NarrowParamsKt#passByte(B)B:0" ["spec.NarrowParamsKt#passByte(B)B"]

achates_tv_order_key (achates_tv_active% "active:spec.NarrowParamsKt#passByte(B)B:0") 0

achates_tv_order (achates_tv_active% "active:spec.NarrowParamsKt#passByte(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NarrowParamsKt#passByte(B)B:0") "spec.NarrowParamsKt#passByte(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NarrowParamsKt#passByte(B)B") (achates_tv_active% "active:spec.NarrowParamsKt#passByte(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#passByte(B)B:0") (achates_tv_active% "active:spec.NarrowParamsKt#passByte(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#passByte(B)B:0")

achates_tv_activation_included _root_.Ir.doc "spec.NarrowParamsKt#passByte(B)B" (achates_tv_active% "active:spec.NarrowParamsKt#passByte(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NarrowParamsKt#passByte(B)B" (achates_tv_active% "active:spec.NarrowParamsKt#passByte(B)B:0")

achates_tv_reads _root_.Ir.doc "spec.NarrowParamsKt#passByte(B)B"

achates_tv_empty_reads _root_.Ir.doc "spec.NarrowParamsKt#passByte(B)B"

achates_tv_route_record _root_.Ir.doc "spec.NarrowParamsKt#passByte(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#passByte(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#passByte(B)B:0") "spec.NarrowParamsKt#passByte(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#passByte(B)B:0") (achates_tv_active% "active:spec.NarrowParamsKt#passByte(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#passByte(B)B:0") "spec.NarrowParamsKt#passByte(B)B"

achates_tv_words _root_.Ir.doc "spec.NarrowParamsKt#passByte(B)B"

achates_tv_activation_root _root_.Ir.doc "spec.NarrowParamsKt#passChar(C)C"

achates_tv_active_leaf "active:spec.NarrowParamsKt#passChar(C)C:0" ["spec.NarrowParamsKt#passChar(C)C"]

achates_tv_order_key (achates_tv_active% "active:spec.NarrowParamsKt#passChar(C)C:0") 0

achates_tv_order (achates_tv_active% "active:spec.NarrowParamsKt#passChar(C)C:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NarrowParamsKt#passChar(C)C:0") "spec.NarrowParamsKt#passChar(C)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NarrowParamsKt#passChar(C)C") (achates_tv_active% "active:spec.NarrowParamsKt#passChar(C)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#passChar(C)C:0") (achates_tv_active% "active:spec.NarrowParamsKt#passChar(C)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#passChar(C)C:0")

achates_tv_activation_included _root_.Ir.doc "spec.NarrowParamsKt#passChar(C)C" (achates_tv_active% "active:spec.NarrowParamsKt#passChar(C)C:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NarrowParamsKt#passChar(C)C" (achates_tv_active% "active:spec.NarrowParamsKt#passChar(C)C:0")

achates_tv_reads _root_.Ir.doc "spec.NarrowParamsKt#passChar(C)C"

achates_tv_empty_reads _root_.Ir.doc "spec.NarrowParamsKt#passChar(C)C"

achates_tv_route_record _root_.Ir.doc "spec.NarrowParamsKt#passChar(C)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#passChar(C)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#passChar(C)C:0") "spec.NarrowParamsKt#passChar(C)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#passChar(C)C:0") (achates_tv_active% "active:spec.NarrowParamsKt#passChar(C)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#passChar(C)C:0") "spec.NarrowParamsKt#passChar(C)C"

achates_tv_words _root_.Ir.doc "spec.NarrowParamsKt#passChar(C)C"

achates_tv_activation_root _root_.Ir.doc "spec.NarrowParamsKt#passShort(S)S"

achates_tv_active_leaf "active:spec.NarrowParamsKt#passShort(S)S:0" ["spec.NarrowParamsKt#passShort(S)S"]

achates_tv_order_key (achates_tv_active% "active:spec.NarrowParamsKt#passShort(S)S:0") 0

achates_tv_order (achates_tv_active% "active:spec.NarrowParamsKt#passShort(S)S:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NarrowParamsKt#passShort(S)S:0") "spec.NarrowParamsKt#passShort(S)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NarrowParamsKt#passShort(S)S") (achates_tv_active% "active:spec.NarrowParamsKt#passShort(S)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#passShort(S)S:0") (achates_tv_active% "active:spec.NarrowParamsKt#passShort(S)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#passShort(S)S:0")

achates_tv_activation_included _root_.Ir.doc "spec.NarrowParamsKt#passShort(S)S" (achates_tv_active% "active:spec.NarrowParamsKt#passShort(S)S:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NarrowParamsKt#passShort(S)S" (achates_tv_active% "active:spec.NarrowParamsKt#passShort(S)S:0")

achates_tv_reads _root_.Ir.doc "spec.NarrowParamsKt#passShort(S)S"

achates_tv_empty_reads _root_.Ir.doc "spec.NarrowParamsKt#passShort(S)S"

achates_tv_route_record _root_.Ir.doc "spec.NarrowParamsKt#passShort(S)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#passShort(S)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#passShort(S)S:0") "spec.NarrowParamsKt#passShort(S)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#passShort(S)S:0") (achates_tv_active% "active:spec.NarrowParamsKt#passShort(S)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#passShort(S)S:0") "spec.NarrowParamsKt#passShort(S)S"

achates_tv_words _root_.Ir.doc "spec.NarrowParamsKt#passShort(S)S"

achates_tv_activation_root _root_.Ir.doc "spec.NarrowParamsKt#widenByte(B)I"

achates_tv_active_leaf "active:spec.NarrowParamsKt#widenByte(B)I:0" ["spec.NarrowParamsKt#widenByte(B)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NarrowParamsKt#widenByte(B)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NarrowParamsKt#widenByte(B)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NarrowParamsKt#widenByte(B)I:0") "spec.NarrowParamsKt#widenByte(B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NarrowParamsKt#widenByte(B)I") (achates_tv_active% "active:spec.NarrowParamsKt#widenByte(B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#widenByte(B)I:0") (achates_tv_active% "active:spec.NarrowParamsKt#widenByte(B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#widenByte(B)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NarrowParamsKt#widenByte(B)I" (achates_tv_active% "active:spec.NarrowParamsKt#widenByte(B)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NarrowParamsKt#widenByte(B)I" (achates_tv_active% "active:spec.NarrowParamsKt#widenByte(B)I:0")

achates_tv_reads _root_.Ir.doc "spec.NarrowParamsKt#widenByte(B)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NarrowParamsKt#widenByte(B)I"

achates_tv_route_record _root_.Ir.doc "spec.NarrowParamsKt#widenByte(B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#widenByte(B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#widenByte(B)I:0") "spec.NarrowParamsKt#widenByte(B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#widenByte(B)I:0") (achates_tv_active% "active:spec.NarrowParamsKt#widenByte(B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#widenByte(B)I:0") "spec.NarrowParamsKt#widenByte(B)I"

achates_tv_words _root_.Ir.doc "spec.NarrowParamsKt#widenByte(B)I"

achates_tv_activation_root _root_.Ir.doc "spec.NarrowParamsKt#widenByteToLong(B)J"

achates_tv_active_leaf "active:spec.NarrowParamsKt#widenByteToLong(B)J:0" ["spec.NarrowParamsKt#widenByteToLong(B)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NarrowParamsKt#widenByteToLong(B)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NarrowParamsKt#widenByteToLong(B)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NarrowParamsKt#widenByteToLong(B)J:0") "spec.NarrowParamsKt#widenByteToLong(B)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NarrowParamsKt#widenByteToLong(B)J") (achates_tv_active% "active:spec.NarrowParamsKt#widenByteToLong(B)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#widenByteToLong(B)J:0") (achates_tv_active% "active:spec.NarrowParamsKt#widenByteToLong(B)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#widenByteToLong(B)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NarrowParamsKt#widenByteToLong(B)J" (achates_tv_active% "active:spec.NarrowParamsKt#widenByteToLong(B)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NarrowParamsKt#widenByteToLong(B)J" (achates_tv_active% "active:spec.NarrowParamsKt#widenByteToLong(B)J:0")

achates_tv_reads _root_.Ir.doc "spec.NarrowParamsKt#widenByteToLong(B)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NarrowParamsKt#widenByteToLong(B)J"

achates_tv_route_record _root_.Ir.doc "spec.NarrowParamsKt#widenByteToLong(B)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#widenByteToLong(B)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#widenByteToLong(B)J:0") "spec.NarrowParamsKt#widenByteToLong(B)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#widenByteToLong(B)J:0") (achates_tv_active% "active:spec.NarrowParamsKt#widenByteToLong(B)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#widenByteToLong(B)J:0") "spec.NarrowParamsKt#widenByteToLong(B)J"

achates_tv_words _root_.Ir.doc "spec.NarrowParamsKt#widenByteToLong(B)J"

achates_tv_activation_root _root_.Ir.doc "spec.NarrowParamsKt#widenChar(C)I"

achates_tv_active_leaf "active:spec.NarrowParamsKt#widenChar(C)I:0" ["spec.NarrowParamsKt#widenChar(C)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NarrowParamsKt#widenChar(C)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NarrowParamsKt#widenChar(C)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NarrowParamsKt#widenChar(C)I:0") "spec.NarrowParamsKt#widenChar(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NarrowParamsKt#widenChar(C)I") (achates_tv_active% "active:spec.NarrowParamsKt#widenChar(C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#widenChar(C)I:0") (achates_tv_active% "active:spec.NarrowParamsKt#widenChar(C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#widenChar(C)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NarrowParamsKt#widenChar(C)I" (achates_tv_active% "active:spec.NarrowParamsKt#widenChar(C)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NarrowParamsKt#widenChar(C)I" (achates_tv_active% "active:spec.NarrowParamsKt#widenChar(C)I:0")

achates_tv_reads _root_.Ir.doc "spec.NarrowParamsKt#widenChar(C)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NarrowParamsKt#widenChar(C)I"

achates_tv_route_record _root_.Ir.doc "spec.NarrowParamsKt#widenChar(C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#widenChar(C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#widenChar(C)I:0") "spec.NarrowParamsKt#widenChar(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#widenChar(C)I:0") (achates_tv_active% "active:spec.NarrowParamsKt#widenChar(C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#widenChar(C)I:0") "spec.NarrowParamsKt#widenChar(C)I"

achates_tv_words _root_.Ir.doc "spec.NarrowParamsKt#widenChar(C)I"

achates_tv_activation_root _root_.Ir.doc "spec.NarrowParamsKt#widenCharToLong(C)J"

achates_tv_active_leaf "active:spec.NarrowParamsKt#widenCharToLong(C)J:0" ["spec.NarrowParamsKt#widenCharToLong(C)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NarrowParamsKt#widenCharToLong(C)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NarrowParamsKt#widenCharToLong(C)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NarrowParamsKt#widenCharToLong(C)J:0") "spec.NarrowParamsKt#widenCharToLong(C)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NarrowParamsKt#widenCharToLong(C)J") (achates_tv_active% "active:spec.NarrowParamsKt#widenCharToLong(C)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#widenCharToLong(C)J:0") (achates_tv_active% "active:spec.NarrowParamsKt#widenCharToLong(C)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#widenCharToLong(C)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NarrowParamsKt#widenCharToLong(C)J" (achates_tv_active% "active:spec.NarrowParamsKt#widenCharToLong(C)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NarrowParamsKt#widenCharToLong(C)J" (achates_tv_active% "active:spec.NarrowParamsKt#widenCharToLong(C)J:0")

achates_tv_reads _root_.Ir.doc "spec.NarrowParamsKt#widenCharToLong(C)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NarrowParamsKt#widenCharToLong(C)J"

achates_tv_route_record _root_.Ir.doc "spec.NarrowParamsKt#widenCharToLong(C)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#widenCharToLong(C)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#widenCharToLong(C)J:0") "spec.NarrowParamsKt#widenCharToLong(C)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#widenCharToLong(C)J:0") (achates_tv_active% "active:spec.NarrowParamsKt#widenCharToLong(C)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#widenCharToLong(C)J:0") "spec.NarrowParamsKt#widenCharToLong(C)J"

achates_tv_words _root_.Ir.doc "spec.NarrowParamsKt#widenCharToLong(C)J"

achates_tv_activation_root _root_.Ir.doc "spec.NarrowParamsKt#widenShort(S)I"

achates_tv_active_leaf "active:spec.NarrowParamsKt#widenShort(S)I:0" ["spec.NarrowParamsKt#widenShort(S)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NarrowParamsKt#widenShort(S)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NarrowParamsKt#widenShort(S)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NarrowParamsKt#widenShort(S)I:0") "spec.NarrowParamsKt#widenShort(S)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NarrowParamsKt#widenShort(S)I") (achates_tv_active% "active:spec.NarrowParamsKt#widenShort(S)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#widenShort(S)I:0") (achates_tv_active% "active:spec.NarrowParamsKt#widenShort(S)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#widenShort(S)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NarrowParamsKt#widenShort(S)I" (achates_tv_active% "active:spec.NarrowParamsKt#widenShort(S)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NarrowParamsKt#widenShort(S)I" (achates_tv_active% "active:spec.NarrowParamsKt#widenShort(S)I:0")

achates_tv_reads _root_.Ir.doc "spec.NarrowParamsKt#widenShort(S)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NarrowParamsKt#widenShort(S)I"

achates_tv_route_record _root_.Ir.doc "spec.NarrowParamsKt#widenShort(S)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#widenShort(S)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#widenShort(S)I:0") "spec.NarrowParamsKt#widenShort(S)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#widenShort(S)I:0") (achates_tv_active% "active:spec.NarrowParamsKt#widenShort(S)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParamsKt#widenShort(S)I:0") "spec.NarrowParamsKt#widenShort(S)I"

achates_tv_words _root_.Ir.doc "spec.NarrowParamsKt#widenShort(S)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.NarrowParamsKt#addBytes(BB)B" _root_.spec.NarrowParamsKt.addBytes

achates_tv_scalar_entry _root_.Ir.doc "spec.NarrowParamsKt#addShorts(SS)S" _root_.spec.NarrowParamsKt.addShorts

achates_tv_scalar_entry _root_.Ir.doc "spec.NarrowParamsKt#compareBytes(BB)I" _root_.spec.NarrowParamsKt.compareBytes

achates_tv_scalar_entry _root_.Ir.doc "spec.NarrowParamsKt#fromByte(B)C" _root_.spec.NarrowParamsKt.fromByte

achates_tv_scalar_entry _root_.Ir.doc "spec.NarrowParamsKt#fromChar(C)B" _root_.spec.NarrowParamsKt.fromChar

achates_tv_scalar_entry _root_.Ir.doc "spec.NarrowParamsKt#isUpper(C)Z" _root_.spec.NarrowParamsKt.isUpper

achates_tv_scalar_entry _root_.Ir.doc "spec.NarrowParamsKt#layout(BCJSI)I" _root_.spec.NarrowParamsKt.layout

achates_tv_scalar_entry _root_.Ir.doc "spec.NarrowParamsKt#mix(BSC)I" _root_.spec.NarrowParamsKt.mix

achates_tv_scalar_entry _root_.Ir.doc "spec.NarrowParamsKt#negate(B)B" _root_.spec.NarrowParamsKt.negate

achates_tv_scalar_entry _root_.Ir.doc "spec.NarrowParamsKt#nextChar(C)C" _root_.spec.NarrowParamsKt.nextChar

achates_tv_scalar_entry _root_.Ir.doc "spec.NarrowParamsKt#passByte(B)B" _root_.spec.NarrowParamsKt.passByte

achates_tv_scalar_entry _root_.Ir.doc "spec.NarrowParamsKt#passChar(C)C" _root_.spec.NarrowParamsKt.passChar

achates_tv_scalar_entry _root_.Ir.doc "spec.NarrowParamsKt#passShort(S)S" _root_.spec.NarrowParamsKt.passShort

achates_tv_scalar_entry _root_.Ir.doc "spec.NarrowParamsKt#widenByte(B)I" _root_.spec.NarrowParamsKt.widenByte

achates_tv_scalar_entry _root_.Ir.doc "spec.NarrowParamsKt#widenByteToLong(B)J" _root_.spec.NarrowParamsKt.widenByteToLong

achates_tv_scalar_entry _root_.Ir.doc "spec.NarrowParamsKt#widenChar(C)I" _root_.spec.NarrowParamsKt.widenChar

achates_tv_scalar_entry _root_.Ir.doc "spec.NarrowParamsKt#widenCharToLong(C)J" _root_.spec.NarrowParamsKt.widenCharToLong

achates_tv_scalar_entry _root_.Ir.doc "spec.NarrowParamsKt#widenShort(S)I" _root_.spec.NarrowParamsKt.widenShort

-- tv-method: "spec.NarrowParamsKt#addBytes(BB)B"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2b,op.iadd,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.NarrowParamsKt.addBytes.tv : _root_.Sem.tv _root_.Ir.doc "spec.NarrowParamsKt#addBytes(BB)B" _root_.spec.NarrowParamsKt.addBytes [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NarrowParamsKt#addShorts(SS)S"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2s,op.iadd,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem spec.NarrowParamsKt.addShorts.tv : _root_.Sem.tv _root_.Ir.doc "spec.NarrowParamsKt#addShorts(SS)S" _root_.spec.NarrowParamsKt.addShorts [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NarrowParamsKt#compareBytes(BB)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.icmpne,op.ofByte,place.local,stmt.assign,stmt.if,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.NarrowParamsKt.compareBytes.tv : _root_.Sem.tv _root_.Ir.doc "spec.NarrowParamsKt#compareBytes(BB)I" _root_.spec.NarrowParamsKt.compareBytes [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NarrowParamsKt#fromByte(B)C"
-- tv-kinds: expr.conv,expr.load,op.i2c,op.ofByte,op.toChar,place.local,stmt.assign,stmt.return,type.B,type.C,type.I
-- tv-covered: yes
theorem spec.NarrowParamsKt.fromByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.NarrowParamsKt#fromByte(B)C" _root_.spec.NarrowParamsKt.fromByte [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NarrowParamsKt#fromChar(C)B"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.ofChar,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.C,type.I
-- tv-covered: yes
theorem spec.NarrowParamsKt.fromChar.tv : _root_.Sem.tv _root_.Ir.doc "spec.NarrowParamsKt#fromChar(C)B" _root_.spec.NarrowParamsKt.fromChar [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NarrowParamsKt#isUpper(C)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.icmple,op.ofChar,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.C,type.I,type.Z
-- tv-covered: yes
theorem spec.NarrowParamsKt.isUpper.tv : _root_.Sem.tv _root_.Ir.doc "spec.NarrowParamsKt#isUpper(C)Z" _root_.spec.NarrowParamsKt.isUpper [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NarrowParamsKt#layout(BCJSI)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.iadd,op.l2i,op.ofByte,op.ofChar,op.ofShort,place.local,stmt.assign,stmt.return,type.B,type.C,type.I,type.J,type.S
-- tv-covered: yes
theorem spec.NarrowParamsKt.layout.tv : _root_.Sem.tv _root_.Ir.doc "spec.NarrowParamsKt#layout(BCJSI)I" _root_.spec.NarrowParamsKt.layout [] [(.inRange 0), (.inRange 1), (.inRange 3), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NarrowParamsKt#mix(BSC)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.iadd,op.ofByte,op.ofChar,op.ofShort,place.local,stmt.assign,stmt.return,type.B,type.C,type.I,type.S
-- tv-covered: yes
theorem spec.NarrowParamsKt.mix.tv : _root_.Sem.tv _root_.Ir.doc "spec.NarrowParamsKt#mix(BSC)I" _root_.spec.NarrowParamsKt.mix [] [(.inRange 0), (.inRange 1), (.inRange 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NarrowParamsKt#negate(B)B"
-- tv-kinds: expr.conv,expr.load,expr.unop,op.i2b,op.ineg,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.NarrowParamsKt.negate.tv : _root_.Sem.tv _root_.Ir.doc "spec.NarrowParamsKt#negate(B)B" _root_.spec.NarrowParamsKt.negate [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NarrowParamsKt#nextChar(C)C"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,op.ofChar,op.toChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem spec.NarrowParamsKt.nextChar.tv : _root_.Sem.tv _root_.Ir.doc "spec.NarrowParamsKt#nextChar(C)C" _root_.spec.NarrowParamsKt.nextChar [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NarrowParamsKt#passByte(B)B"
-- tv-kinds: expr.conv,expr.load,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.NarrowParamsKt.passByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.NarrowParamsKt#passByte(B)B" _root_.spec.NarrowParamsKt.passByte [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NarrowParamsKt#passChar(C)C"
-- tv-kinds: expr.conv,expr.load,op.ofChar,op.toChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem spec.NarrowParamsKt.passChar.tv : _root_.Sem.tv _root_.Ir.doc "spec.NarrowParamsKt#passChar(C)C" _root_.spec.NarrowParamsKt.passChar [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NarrowParamsKt#passShort(S)S"
-- tv-kinds: expr.conv,expr.load,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem spec.NarrowParamsKt.passShort.tv : _root_.Sem.tv _root_.Ir.doc "spec.NarrowParamsKt#passShort(S)S" _root_.spec.NarrowParamsKt.passShort [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NarrowParamsKt#widenByte(B)I"
-- tv-kinds: expr.conv,expr.load,op.ofByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.NarrowParamsKt.widenByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.NarrowParamsKt#widenByte(B)I" _root_.spec.NarrowParamsKt.widenByte [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NarrowParamsKt#widenByteToLong(B)J"
-- tv-kinds: expr.conv,expr.load,op.i2l,op.ofByte,place.local,stmt.assign,stmt.return,type.B,type.I,type.J
-- tv-covered: yes
theorem spec.NarrowParamsKt.widenByteToLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.NarrowParamsKt#widenByteToLong(B)J" _root_.spec.NarrowParamsKt.widenByteToLong [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NarrowParamsKt#widenChar(C)I"
-- tv-kinds: expr.conv,expr.load,op.ofChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem spec.NarrowParamsKt.widenChar.tv : _root_.Sem.tv _root_.Ir.doc "spec.NarrowParamsKt#widenChar(C)I" _root_.spec.NarrowParamsKt.widenChar [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NarrowParamsKt#widenCharToLong(C)J"
-- tv-kinds: expr.conv,expr.load,op.i2l,op.ofChar,place.local,stmt.assign,stmt.return,type.C,type.I,type.J
-- tv-covered: yes
theorem spec.NarrowParamsKt.widenCharToLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.NarrowParamsKt#widenCharToLong(C)J" _root_.spec.NarrowParamsKt.widenCharToLong [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NarrowParamsKt#widenShort(S)I"
-- tv-kinds: expr.conv,expr.load,op.ofShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem spec.NarrowParamsKt.widenShort.tv : _root_.Sem.tv _root_.Ir.doc "spec.NarrowParamsKt#widenShort(S)I" _root_.spec.NarrowParamsKt.widenShort [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
