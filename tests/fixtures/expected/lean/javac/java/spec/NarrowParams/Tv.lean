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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NarrowParams#addBytes(BB)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NarrowParams#addShorts(SS)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NarrowParams#compareBytes(BB)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NarrowParams#fromByte(B)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NarrowParams#fromChar(C)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NarrowParams#isUpper(C)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NarrowParams#layout(BCJSI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NarrowParams#mix(BSC)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NarrowParams#negate(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NarrowParams#nextChar(C)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NarrowParams#passByte(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NarrowParams#passChar(C)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NarrowParams#passShort(S)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NarrowParams#widenByte(B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NarrowParams#widenByteToLong(B)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NarrowParams#widenChar(C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NarrowParams#widenCharToLong(C)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NarrowParams#widenShort(S)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NarrowParams#addBytes(BB)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NarrowParams#addShorts(SS)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NarrowParams#compareBytes(BB)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NarrowParams#fromByte(B)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NarrowParams#fromChar(C)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NarrowParams#isUpper(C)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NarrowParams#layout(BCJSI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NarrowParams#mix(BSC)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NarrowParams#negate(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NarrowParams#nextChar(C)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NarrowParams#passByte(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NarrowParams#passChar(C)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NarrowParams#passShort(S)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NarrowParams#widenByte(B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NarrowParams#widenByteToLong(B)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NarrowParams#widenChar(C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NarrowParams#widenCharToLong(C)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NarrowParams#widenShort(S)I"

achates_tv_activation_root _root_.Ir.doc "spec.NarrowParams#addBytes(BB)B"

achates_tv_active_leaf "active:spec.NarrowParams#addBytes(BB)B:0" ["spec.NarrowParams#addBytes(BB)B"]

achates_tv_order_key (achates_tv_active% "active:spec.NarrowParams#addBytes(BB)B:0") 0

achates_tv_order (achates_tv_active% "active:spec.NarrowParams#addBytes(BB)B:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NarrowParams#addBytes(BB)B:0") "spec.NarrowParams#addBytes(BB)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NarrowParams#addBytes(BB)B") (achates_tv_active% "active:spec.NarrowParams#addBytes(BB)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#addBytes(BB)B:0") (achates_tv_active% "active:spec.NarrowParams#addBytes(BB)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#addBytes(BB)B:0")

achates_tv_activation_included _root_.Ir.doc "spec.NarrowParams#addBytes(BB)B" (achates_tv_active% "active:spec.NarrowParams#addBytes(BB)B:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NarrowParams#addBytes(BB)B" (achates_tv_active% "active:spec.NarrowParams#addBytes(BB)B:0")

achates_tv_reads _root_.Ir.doc "spec.NarrowParams#addBytes(BB)B"

achates_tv_empty_reads _root_.Ir.doc "spec.NarrowParams#addBytes(BB)B"

achates_tv_route_record _root_.Ir.doc "spec.NarrowParams#addBytes(BB)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#addBytes(BB)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#addBytes(BB)B:0") "spec.NarrowParams#addBytes(BB)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#addBytes(BB)B:0") (achates_tv_active% "active:spec.NarrowParams#addBytes(BB)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#addBytes(BB)B:0") "spec.NarrowParams#addBytes(BB)B"

achates_tv_words _root_.Ir.doc "spec.NarrowParams#addBytes(BB)B"

achates_tv_activation_root _root_.Ir.doc "spec.NarrowParams#addShorts(SS)S"

achates_tv_active_leaf "active:spec.NarrowParams#addShorts(SS)S:0" ["spec.NarrowParams#addShorts(SS)S"]

achates_tv_order_key (achates_tv_active% "active:spec.NarrowParams#addShorts(SS)S:0") 0

achates_tv_order (achates_tv_active% "active:spec.NarrowParams#addShorts(SS)S:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NarrowParams#addShorts(SS)S:0") "spec.NarrowParams#addShorts(SS)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NarrowParams#addShorts(SS)S") (achates_tv_active% "active:spec.NarrowParams#addShorts(SS)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#addShorts(SS)S:0") (achates_tv_active% "active:spec.NarrowParams#addShorts(SS)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#addShorts(SS)S:0")

achates_tv_activation_included _root_.Ir.doc "spec.NarrowParams#addShorts(SS)S" (achates_tv_active% "active:spec.NarrowParams#addShorts(SS)S:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NarrowParams#addShorts(SS)S" (achates_tv_active% "active:spec.NarrowParams#addShorts(SS)S:0")

achates_tv_reads _root_.Ir.doc "spec.NarrowParams#addShorts(SS)S"

achates_tv_empty_reads _root_.Ir.doc "spec.NarrowParams#addShorts(SS)S"

achates_tv_route_record _root_.Ir.doc "spec.NarrowParams#addShorts(SS)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#addShorts(SS)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#addShorts(SS)S:0") "spec.NarrowParams#addShorts(SS)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#addShorts(SS)S:0") (achates_tv_active% "active:spec.NarrowParams#addShorts(SS)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#addShorts(SS)S:0") "spec.NarrowParams#addShorts(SS)S"

achates_tv_words _root_.Ir.doc "spec.NarrowParams#addShorts(SS)S"

achates_tv_activation_root _root_.Ir.doc "spec.NarrowParams#compareBytes(BB)I"

achates_tv_active_leaf "active:spec.NarrowParams#compareBytes(BB)I:0" ["spec.NarrowParams#compareBytes(BB)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NarrowParams#compareBytes(BB)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NarrowParams#compareBytes(BB)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NarrowParams#compareBytes(BB)I:0") "spec.NarrowParams#compareBytes(BB)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NarrowParams#compareBytes(BB)I") (achates_tv_active% "active:spec.NarrowParams#compareBytes(BB)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#compareBytes(BB)I:0") (achates_tv_active% "active:spec.NarrowParams#compareBytes(BB)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#compareBytes(BB)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NarrowParams#compareBytes(BB)I" (achates_tv_active% "active:spec.NarrowParams#compareBytes(BB)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NarrowParams#compareBytes(BB)I" (achates_tv_active% "active:spec.NarrowParams#compareBytes(BB)I:0")

achates_tv_reads _root_.Ir.doc "spec.NarrowParams#compareBytes(BB)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NarrowParams#compareBytes(BB)I"

achates_tv_route_record _root_.Ir.doc "spec.NarrowParams#compareBytes(BB)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#compareBytes(BB)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#compareBytes(BB)I:0") "spec.NarrowParams#compareBytes(BB)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#compareBytes(BB)I:0") (achates_tv_active% "active:spec.NarrowParams#compareBytes(BB)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#compareBytes(BB)I:0") "spec.NarrowParams#compareBytes(BB)I"

achates_tv_words _root_.Ir.doc "spec.NarrowParams#compareBytes(BB)I"

achates_tv_activation_root _root_.Ir.doc "spec.NarrowParams#fromByte(B)C"

achates_tv_active_leaf "active:spec.NarrowParams#fromByte(B)C:0" ["spec.NarrowParams#fromByte(B)C"]

achates_tv_order_key (achates_tv_active% "active:spec.NarrowParams#fromByte(B)C:0") 0

achates_tv_order (achates_tv_active% "active:spec.NarrowParams#fromByte(B)C:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NarrowParams#fromByte(B)C:0") "spec.NarrowParams#fromByte(B)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NarrowParams#fromByte(B)C") (achates_tv_active% "active:spec.NarrowParams#fromByte(B)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#fromByte(B)C:0") (achates_tv_active% "active:spec.NarrowParams#fromByte(B)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#fromByte(B)C:0")

achates_tv_activation_included _root_.Ir.doc "spec.NarrowParams#fromByte(B)C" (achates_tv_active% "active:spec.NarrowParams#fromByte(B)C:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NarrowParams#fromByte(B)C" (achates_tv_active% "active:spec.NarrowParams#fromByte(B)C:0")

achates_tv_reads _root_.Ir.doc "spec.NarrowParams#fromByte(B)C"

achates_tv_empty_reads _root_.Ir.doc "spec.NarrowParams#fromByte(B)C"

achates_tv_route_record _root_.Ir.doc "spec.NarrowParams#fromByte(B)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#fromByte(B)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#fromByte(B)C:0") "spec.NarrowParams#fromByte(B)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#fromByte(B)C:0") (achates_tv_active% "active:spec.NarrowParams#fromByte(B)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#fromByte(B)C:0") "spec.NarrowParams#fromByte(B)C"

achates_tv_words _root_.Ir.doc "spec.NarrowParams#fromByte(B)C"

achates_tv_activation_root _root_.Ir.doc "spec.NarrowParams#fromChar(C)B"

achates_tv_active_leaf "active:spec.NarrowParams#fromChar(C)B:0" ["spec.NarrowParams#fromChar(C)B"]

achates_tv_order_key (achates_tv_active% "active:spec.NarrowParams#fromChar(C)B:0") 0

achates_tv_order (achates_tv_active% "active:spec.NarrowParams#fromChar(C)B:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NarrowParams#fromChar(C)B:0") "spec.NarrowParams#fromChar(C)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NarrowParams#fromChar(C)B") (achates_tv_active% "active:spec.NarrowParams#fromChar(C)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#fromChar(C)B:0") (achates_tv_active% "active:spec.NarrowParams#fromChar(C)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#fromChar(C)B:0")

achates_tv_activation_included _root_.Ir.doc "spec.NarrowParams#fromChar(C)B" (achates_tv_active% "active:spec.NarrowParams#fromChar(C)B:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NarrowParams#fromChar(C)B" (achates_tv_active% "active:spec.NarrowParams#fromChar(C)B:0")

achates_tv_reads _root_.Ir.doc "spec.NarrowParams#fromChar(C)B"

achates_tv_empty_reads _root_.Ir.doc "spec.NarrowParams#fromChar(C)B"

achates_tv_route_record _root_.Ir.doc "spec.NarrowParams#fromChar(C)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#fromChar(C)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#fromChar(C)B:0") "spec.NarrowParams#fromChar(C)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#fromChar(C)B:0") (achates_tv_active% "active:spec.NarrowParams#fromChar(C)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#fromChar(C)B:0") "spec.NarrowParams#fromChar(C)B"

achates_tv_words _root_.Ir.doc "spec.NarrowParams#fromChar(C)B"

achates_tv_activation_root _root_.Ir.doc "spec.NarrowParams#isUpper(C)Z"

achates_tv_active_leaf "active:spec.NarrowParams#isUpper(C)Z:0" ["spec.NarrowParams#isUpper(C)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.NarrowParams#isUpper(C)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.NarrowParams#isUpper(C)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NarrowParams#isUpper(C)Z:0") "spec.NarrowParams#isUpper(C)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NarrowParams#isUpper(C)Z") (achates_tv_active% "active:spec.NarrowParams#isUpper(C)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#isUpper(C)Z:0") (achates_tv_active% "active:spec.NarrowParams#isUpper(C)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#isUpper(C)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.NarrowParams#isUpper(C)Z" (achates_tv_active% "active:spec.NarrowParams#isUpper(C)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NarrowParams#isUpper(C)Z" (achates_tv_active% "active:spec.NarrowParams#isUpper(C)Z:0")

achates_tv_reads _root_.Ir.doc "spec.NarrowParams#isUpper(C)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.NarrowParams#isUpper(C)Z"

achates_tv_route_record _root_.Ir.doc "spec.NarrowParams#isUpper(C)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#isUpper(C)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#isUpper(C)Z:0") "spec.NarrowParams#isUpper(C)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#isUpper(C)Z:0") (achates_tv_active% "active:spec.NarrowParams#isUpper(C)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#isUpper(C)Z:0") "spec.NarrowParams#isUpper(C)Z"

achates_tv_words _root_.Ir.doc "spec.NarrowParams#isUpper(C)Z"

achates_tv_activation_root _root_.Ir.doc "spec.NarrowParams#layout(BCJSI)I"

achates_tv_active_leaf "active:spec.NarrowParams#layout(BCJSI)I:0" ["spec.NarrowParams#layout(BCJSI)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NarrowParams#layout(BCJSI)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NarrowParams#layout(BCJSI)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NarrowParams#layout(BCJSI)I:0") "spec.NarrowParams#layout(BCJSI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NarrowParams#layout(BCJSI)I") (achates_tv_active% "active:spec.NarrowParams#layout(BCJSI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#layout(BCJSI)I:0") (achates_tv_active% "active:spec.NarrowParams#layout(BCJSI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#layout(BCJSI)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NarrowParams#layout(BCJSI)I" (achates_tv_active% "active:spec.NarrowParams#layout(BCJSI)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NarrowParams#layout(BCJSI)I" (achates_tv_active% "active:spec.NarrowParams#layout(BCJSI)I:0")

achates_tv_reads _root_.Ir.doc "spec.NarrowParams#layout(BCJSI)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NarrowParams#layout(BCJSI)I"

achates_tv_route_record _root_.Ir.doc "spec.NarrowParams#layout(BCJSI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#layout(BCJSI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#layout(BCJSI)I:0") "spec.NarrowParams#layout(BCJSI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#layout(BCJSI)I:0") (achates_tv_active% "active:spec.NarrowParams#layout(BCJSI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#layout(BCJSI)I:0") "spec.NarrowParams#layout(BCJSI)I"

achates_tv_words _root_.Ir.doc "spec.NarrowParams#layout(BCJSI)I"

achates_tv_activation_root _root_.Ir.doc "spec.NarrowParams#mix(BSC)I"

achates_tv_active_leaf "active:spec.NarrowParams#mix(BSC)I:0" ["spec.NarrowParams#mix(BSC)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NarrowParams#mix(BSC)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NarrowParams#mix(BSC)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NarrowParams#mix(BSC)I:0") "spec.NarrowParams#mix(BSC)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NarrowParams#mix(BSC)I") (achates_tv_active% "active:spec.NarrowParams#mix(BSC)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#mix(BSC)I:0") (achates_tv_active% "active:spec.NarrowParams#mix(BSC)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#mix(BSC)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NarrowParams#mix(BSC)I" (achates_tv_active% "active:spec.NarrowParams#mix(BSC)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NarrowParams#mix(BSC)I" (achates_tv_active% "active:spec.NarrowParams#mix(BSC)I:0")

achates_tv_reads _root_.Ir.doc "spec.NarrowParams#mix(BSC)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NarrowParams#mix(BSC)I"

achates_tv_route_record _root_.Ir.doc "spec.NarrowParams#mix(BSC)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#mix(BSC)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#mix(BSC)I:0") "spec.NarrowParams#mix(BSC)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#mix(BSC)I:0") (achates_tv_active% "active:spec.NarrowParams#mix(BSC)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#mix(BSC)I:0") "spec.NarrowParams#mix(BSC)I"

achates_tv_words _root_.Ir.doc "spec.NarrowParams#mix(BSC)I"

achates_tv_activation_root _root_.Ir.doc "spec.NarrowParams#negate(B)B"

achates_tv_active_leaf "active:spec.NarrowParams#negate(B)B:0" ["spec.NarrowParams#negate(B)B"]

achates_tv_order_key (achates_tv_active% "active:spec.NarrowParams#negate(B)B:0") 0

achates_tv_order (achates_tv_active% "active:spec.NarrowParams#negate(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NarrowParams#negate(B)B:0") "spec.NarrowParams#negate(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NarrowParams#negate(B)B") (achates_tv_active% "active:spec.NarrowParams#negate(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#negate(B)B:0") (achates_tv_active% "active:spec.NarrowParams#negate(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#negate(B)B:0")

achates_tv_activation_included _root_.Ir.doc "spec.NarrowParams#negate(B)B" (achates_tv_active% "active:spec.NarrowParams#negate(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NarrowParams#negate(B)B" (achates_tv_active% "active:spec.NarrowParams#negate(B)B:0")

achates_tv_reads _root_.Ir.doc "spec.NarrowParams#negate(B)B"

achates_tv_empty_reads _root_.Ir.doc "spec.NarrowParams#negate(B)B"

achates_tv_route_record _root_.Ir.doc "spec.NarrowParams#negate(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#negate(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#negate(B)B:0") "spec.NarrowParams#negate(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#negate(B)B:0") (achates_tv_active% "active:spec.NarrowParams#negate(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#negate(B)B:0") "spec.NarrowParams#negate(B)B"

achates_tv_words _root_.Ir.doc "spec.NarrowParams#negate(B)B"

achates_tv_activation_root _root_.Ir.doc "spec.NarrowParams#nextChar(C)C"

achates_tv_active_leaf "active:spec.NarrowParams#nextChar(C)C:0" ["spec.NarrowParams#nextChar(C)C"]

achates_tv_order_key (achates_tv_active% "active:spec.NarrowParams#nextChar(C)C:0") 0

achates_tv_order (achates_tv_active% "active:spec.NarrowParams#nextChar(C)C:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NarrowParams#nextChar(C)C:0") "spec.NarrowParams#nextChar(C)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NarrowParams#nextChar(C)C") (achates_tv_active% "active:spec.NarrowParams#nextChar(C)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#nextChar(C)C:0") (achates_tv_active% "active:spec.NarrowParams#nextChar(C)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#nextChar(C)C:0")

achates_tv_activation_included _root_.Ir.doc "spec.NarrowParams#nextChar(C)C" (achates_tv_active% "active:spec.NarrowParams#nextChar(C)C:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NarrowParams#nextChar(C)C" (achates_tv_active% "active:spec.NarrowParams#nextChar(C)C:0")

achates_tv_reads _root_.Ir.doc "spec.NarrowParams#nextChar(C)C"

achates_tv_empty_reads _root_.Ir.doc "spec.NarrowParams#nextChar(C)C"

achates_tv_route_record _root_.Ir.doc "spec.NarrowParams#nextChar(C)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#nextChar(C)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#nextChar(C)C:0") "spec.NarrowParams#nextChar(C)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#nextChar(C)C:0") (achates_tv_active% "active:spec.NarrowParams#nextChar(C)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#nextChar(C)C:0") "spec.NarrowParams#nextChar(C)C"

achates_tv_words _root_.Ir.doc "spec.NarrowParams#nextChar(C)C"

achates_tv_activation_root _root_.Ir.doc "spec.NarrowParams#passByte(B)B"

achates_tv_active_leaf "active:spec.NarrowParams#passByte(B)B:0" ["spec.NarrowParams#passByte(B)B"]

achates_tv_order_key (achates_tv_active% "active:spec.NarrowParams#passByte(B)B:0") 0

achates_tv_order (achates_tv_active% "active:spec.NarrowParams#passByte(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NarrowParams#passByte(B)B:0") "spec.NarrowParams#passByte(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NarrowParams#passByte(B)B") (achates_tv_active% "active:spec.NarrowParams#passByte(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#passByte(B)B:0") (achates_tv_active% "active:spec.NarrowParams#passByte(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#passByte(B)B:0")

achates_tv_activation_included _root_.Ir.doc "spec.NarrowParams#passByte(B)B" (achates_tv_active% "active:spec.NarrowParams#passByte(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NarrowParams#passByte(B)B" (achates_tv_active% "active:spec.NarrowParams#passByte(B)B:0")

achates_tv_reads _root_.Ir.doc "spec.NarrowParams#passByte(B)B"

achates_tv_empty_reads _root_.Ir.doc "spec.NarrowParams#passByte(B)B"

achates_tv_route_record _root_.Ir.doc "spec.NarrowParams#passByte(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#passByte(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#passByte(B)B:0") "spec.NarrowParams#passByte(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#passByte(B)B:0") (achates_tv_active% "active:spec.NarrowParams#passByte(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#passByte(B)B:0") "spec.NarrowParams#passByte(B)B"

achates_tv_words _root_.Ir.doc "spec.NarrowParams#passByte(B)B"

achates_tv_activation_root _root_.Ir.doc "spec.NarrowParams#passChar(C)C"

achates_tv_active_leaf "active:spec.NarrowParams#passChar(C)C:0" ["spec.NarrowParams#passChar(C)C"]

achates_tv_order_key (achates_tv_active% "active:spec.NarrowParams#passChar(C)C:0") 0

achates_tv_order (achates_tv_active% "active:spec.NarrowParams#passChar(C)C:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NarrowParams#passChar(C)C:0") "spec.NarrowParams#passChar(C)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NarrowParams#passChar(C)C") (achates_tv_active% "active:spec.NarrowParams#passChar(C)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#passChar(C)C:0") (achates_tv_active% "active:spec.NarrowParams#passChar(C)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#passChar(C)C:0")

achates_tv_activation_included _root_.Ir.doc "spec.NarrowParams#passChar(C)C" (achates_tv_active% "active:spec.NarrowParams#passChar(C)C:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NarrowParams#passChar(C)C" (achates_tv_active% "active:spec.NarrowParams#passChar(C)C:0")

achates_tv_reads _root_.Ir.doc "spec.NarrowParams#passChar(C)C"

achates_tv_empty_reads _root_.Ir.doc "spec.NarrowParams#passChar(C)C"

achates_tv_route_record _root_.Ir.doc "spec.NarrowParams#passChar(C)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#passChar(C)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#passChar(C)C:0") "spec.NarrowParams#passChar(C)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#passChar(C)C:0") (achates_tv_active% "active:spec.NarrowParams#passChar(C)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#passChar(C)C:0") "spec.NarrowParams#passChar(C)C"

achates_tv_words _root_.Ir.doc "spec.NarrowParams#passChar(C)C"

achates_tv_activation_root _root_.Ir.doc "spec.NarrowParams#passShort(S)S"

achates_tv_active_leaf "active:spec.NarrowParams#passShort(S)S:0" ["spec.NarrowParams#passShort(S)S"]

achates_tv_order_key (achates_tv_active% "active:spec.NarrowParams#passShort(S)S:0") 0

achates_tv_order (achates_tv_active% "active:spec.NarrowParams#passShort(S)S:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NarrowParams#passShort(S)S:0") "spec.NarrowParams#passShort(S)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NarrowParams#passShort(S)S") (achates_tv_active% "active:spec.NarrowParams#passShort(S)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#passShort(S)S:0") (achates_tv_active% "active:spec.NarrowParams#passShort(S)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#passShort(S)S:0")

achates_tv_activation_included _root_.Ir.doc "spec.NarrowParams#passShort(S)S" (achates_tv_active% "active:spec.NarrowParams#passShort(S)S:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NarrowParams#passShort(S)S" (achates_tv_active% "active:spec.NarrowParams#passShort(S)S:0")

achates_tv_reads _root_.Ir.doc "spec.NarrowParams#passShort(S)S"

achates_tv_empty_reads _root_.Ir.doc "spec.NarrowParams#passShort(S)S"

achates_tv_route_record _root_.Ir.doc "spec.NarrowParams#passShort(S)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#passShort(S)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#passShort(S)S:0") "spec.NarrowParams#passShort(S)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#passShort(S)S:0") (achates_tv_active% "active:spec.NarrowParams#passShort(S)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#passShort(S)S:0") "spec.NarrowParams#passShort(S)S"

achates_tv_words _root_.Ir.doc "spec.NarrowParams#passShort(S)S"

achates_tv_activation_root _root_.Ir.doc "spec.NarrowParams#widenByte(B)I"

achates_tv_active_leaf "active:spec.NarrowParams#widenByte(B)I:0" ["spec.NarrowParams#widenByte(B)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NarrowParams#widenByte(B)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NarrowParams#widenByte(B)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NarrowParams#widenByte(B)I:0") "spec.NarrowParams#widenByte(B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NarrowParams#widenByte(B)I") (achates_tv_active% "active:spec.NarrowParams#widenByte(B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#widenByte(B)I:0") (achates_tv_active% "active:spec.NarrowParams#widenByte(B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#widenByte(B)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NarrowParams#widenByte(B)I" (achates_tv_active% "active:spec.NarrowParams#widenByte(B)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NarrowParams#widenByte(B)I" (achates_tv_active% "active:spec.NarrowParams#widenByte(B)I:0")

achates_tv_reads _root_.Ir.doc "spec.NarrowParams#widenByte(B)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NarrowParams#widenByte(B)I"

achates_tv_route_record _root_.Ir.doc "spec.NarrowParams#widenByte(B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#widenByte(B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#widenByte(B)I:0") "spec.NarrowParams#widenByte(B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#widenByte(B)I:0") (achates_tv_active% "active:spec.NarrowParams#widenByte(B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#widenByte(B)I:0") "spec.NarrowParams#widenByte(B)I"

achates_tv_words _root_.Ir.doc "spec.NarrowParams#widenByte(B)I"

achates_tv_activation_root _root_.Ir.doc "spec.NarrowParams#widenByteToLong(B)J"

achates_tv_active_leaf "active:spec.NarrowParams#widenByteToLong(B)J:0" ["spec.NarrowParams#widenByteToLong(B)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NarrowParams#widenByteToLong(B)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NarrowParams#widenByteToLong(B)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NarrowParams#widenByteToLong(B)J:0") "spec.NarrowParams#widenByteToLong(B)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NarrowParams#widenByteToLong(B)J") (achates_tv_active% "active:spec.NarrowParams#widenByteToLong(B)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#widenByteToLong(B)J:0") (achates_tv_active% "active:spec.NarrowParams#widenByteToLong(B)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#widenByteToLong(B)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NarrowParams#widenByteToLong(B)J" (achates_tv_active% "active:spec.NarrowParams#widenByteToLong(B)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NarrowParams#widenByteToLong(B)J" (achates_tv_active% "active:spec.NarrowParams#widenByteToLong(B)J:0")

achates_tv_reads _root_.Ir.doc "spec.NarrowParams#widenByteToLong(B)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NarrowParams#widenByteToLong(B)J"

achates_tv_route_record _root_.Ir.doc "spec.NarrowParams#widenByteToLong(B)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#widenByteToLong(B)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#widenByteToLong(B)J:0") "spec.NarrowParams#widenByteToLong(B)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#widenByteToLong(B)J:0") (achates_tv_active% "active:spec.NarrowParams#widenByteToLong(B)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#widenByteToLong(B)J:0") "spec.NarrowParams#widenByteToLong(B)J"

achates_tv_words _root_.Ir.doc "spec.NarrowParams#widenByteToLong(B)J"

achates_tv_activation_root _root_.Ir.doc "spec.NarrowParams#widenChar(C)I"

achates_tv_active_leaf "active:spec.NarrowParams#widenChar(C)I:0" ["spec.NarrowParams#widenChar(C)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NarrowParams#widenChar(C)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NarrowParams#widenChar(C)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NarrowParams#widenChar(C)I:0") "spec.NarrowParams#widenChar(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NarrowParams#widenChar(C)I") (achates_tv_active% "active:spec.NarrowParams#widenChar(C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#widenChar(C)I:0") (achates_tv_active% "active:spec.NarrowParams#widenChar(C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#widenChar(C)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NarrowParams#widenChar(C)I" (achates_tv_active% "active:spec.NarrowParams#widenChar(C)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NarrowParams#widenChar(C)I" (achates_tv_active% "active:spec.NarrowParams#widenChar(C)I:0")

achates_tv_reads _root_.Ir.doc "spec.NarrowParams#widenChar(C)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NarrowParams#widenChar(C)I"

achates_tv_route_record _root_.Ir.doc "spec.NarrowParams#widenChar(C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#widenChar(C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#widenChar(C)I:0") "spec.NarrowParams#widenChar(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#widenChar(C)I:0") (achates_tv_active% "active:spec.NarrowParams#widenChar(C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#widenChar(C)I:0") "spec.NarrowParams#widenChar(C)I"

achates_tv_words _root_.Ir.doc "spec.NarrowParams#widenChar(C)I"

achates_tv_activation_root _root_.Ir.doc "spec.NarrowParams#widenCharToLong(C)J"

achates_tv_active_leaf "active:spec.NarrowParams#widenCharToLong(C)J:0" ["spec.NarrowParams#widenCharToLong(C)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NarrowParams#widenCharToLong(C)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NarrowParams#widenCharToLong(C)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NarrowParams#widenCharToLong(C)J:0") "spec.NarrowParams#widenCharToLong(C)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NarrowParams#widenCharToLong(C)J") (achates_tv_active% "active:spec.NarrowParams#widenCharToLong(C)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#widenCharToLong(C)J:0") (achates_tv_active% "active:spec.NarrowParams#widenCharToLong(C)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#widenCharToLong(C)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NarrowParams#widenCharToLong(C)J" (achates_tv_active% "active:spec.NarrowParams#widenCharToLong(C)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NarrowParams#widenCharToLong(C)J" (achates_tv_active% "active:spec.NarrowParams#widenCharToLong(C)J:0")

achates_tv_reads _root_.Ir.doc "spec.NarrowParams#widenCharToLong(C)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NarrowParams#widenCharToLong(C)J"

achates_tv_route_record _root_.Ir.doc "spec.NarrowParams#widenCharToLong(C)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#widenCharToLong(C)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#widenCharToLong(C)J:0") "spec.NarrowParams#widenCharToLong(C)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#widenCharToLong(C)J:0") (achates_tv_active% "active:spec.NarrowParams#widenCharToLong(C)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#widenCharToLong(C)J:0") "spec.NarrowParams#widenCharToLong(C)J"

achates_tv_words _root_.Ir.doc "spec.NarrowParams#widenCharToLong(C)J"

achates_tv_activation_root _root_.Ir.doc "spec.NarrowParams#widenShort(S)I"

achates_tv_active_leaf "active:spec.NarrowParams#widenShort(S)I:0" ["spec.NarrowParams#widenShort(S)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NarrowParams#widenShort(S)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NarrowParams#widenShort(S)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NarrowParams#widenShort(S)I:0") "spec.NarrowParams#widenShort(S)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NarrowParams#widenShort(S)I") (achates_tv_active% "active:spec.NarrowParams#widenShort(S)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#widenShort(S)I:0") (achates_tv_active% "active:spec.NarrowParams#widenShort(S)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#widenShort(S)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NarrowParams#widenShort(S)I" (achates_tv_active% "active:spec.NarrowParams#widenShort(S)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NarrowParams#widenShort(S)I" (achates_tv_active% "active:spec.NarrowParams#widenShort(S)I:0")

achates_tv_reads _root_.Ir.doc "spec.NarrowParams#widenShort(S)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NarrowParams#widenShort(S)I"

achates_tv_route_record _root_.Ir.doc "spec.NarrowParams#widenShort(S)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#widenShort(S)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#widenShort(S)I:0") "spec.NarrowParams#widenShort(S)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#widenShort(S)I:0") (achates_tv_active% "active:spec.NarrowParams#widenShort(S)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NarrowParams#widenShort(S)I:0") "spec.NarrowParams#widenShort(S)I"

achates_tv_words _root_.Ir.doc "spec.NarrowParams#widenShort(S)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.NarrowParams#addBytes(BB)B" _root_.spec.NarrowParams.addBytes

achates_tv_scalar_entry _root_.Ir.doc "spec.NarrowParams#addShorts(SS)S" _root_.spec.NarrowParams.addShorts

achates_tv_scalar_entry _root_.Ir.doc "spec.NarrowParams#compareBytes(BB)I" _root_.spec.NarrowParams.compareBytes

achates_tv_scalar_entry _root_.Ir.doc "spec.NarrowParams#fromByte(B)C" _root_.spec.NarrowParams.fromByte

achates_tv_scalar_entry _root_.Ir.doc "spec.NarrowParams#fromChar(C)B" _root_.spec.NarrowParams.fromChar

achates_tv_scalar_entry _root_.Ir.doc "spec.NarrowParams#isUpper(C)Z" _root_.spec.NarrowParams.isUpper

achates_tv_scalar_entry _root_.Ir.doc "spec.NarrowParams#layout(BCJSI)I" _root_.spec.NarrowParams.layout

achates_tv_scalar_entry _root_.Ir.doc "spec.NarrowParams#mix(BSC)I" _root_.spec.NarrowParams.mix

achates_tv_scalar_entry _root_.Ir.doc "spec.NarrowParams#negate(B)B" _root_.spec.NarrowParams.negate

achates_tv_scalar_entry _root_.Ir.doc "spec.NarrowParams#nextChar(C)C" _root_.spec.NarrowParams.nextChar

achates_tv_scalar_entry _root_.Ir.doc "spec.NarrowParams#passByte(B)B" _root_.spec.NarrowParams.passByte

achates_tv_scalar_entry _root_.Ir.doc "spec.NarrowParams#passChar(C)C" _root_.spec.NarrowParams.passChar

achates_tv_scalar_entry _root_.Ir.doc "spec.NarrowParams#passShort(S)S" _root_.spec.NarrowParams.passShort

achates_tv_scalar_entry _root_.Ir.doc "spec.NarrowParams#widenByte(B)I" _root_.spec.NarrowParams.widenByte

achates_tv_scalar_entry _root_.Ir.doc "spec.NarrowParams#widenByteToLong(B)J" _root_.spec.NarrowParams.widenByteToLong

achates_tv_scalar_entry _root_.Ir.doc "spec.NarrowParams#widenChar(C)I" _root_.spec.NarrowParams.widenChar

achates_tv_scalar_entry _root_.Ir.doc "spec.NarrowParams#widenCharToLong(C)J" _root_.spec.NarrowParams.widenCharToLong

achates_tv_scalar_entry _root_.Ir.doc "spec.NarrowParams#widenShort(S)I" _root_.spec.NarrowParams.widenShort

-- tv-method: "spec.NarrowParams#addBytes(BB)B"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2b,op.iadd,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.NarrowParams.addBytes.tv : _root_.Sem.tv _root_.Ir.doc "spec.NarrowParams#addBytes(BB)B" _root_.spec.NarrowParams.addBytes [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NarrowParams#addShorts(SS)S"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2s,op.iadd,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem spec.NarrowParams.addShorts.tv : _root_.Sem.tv _root_.Ir.doc "spec.NarrowParams#addShorts(SS)S" _root_.spec.NarrowParams.addShorts [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NarrowParams#compareBytes(BB)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.icmpne,op.ofByte,place.local,stmt.assign,stmt.if,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.NarrowParams.compareBytes.tv : _root_.Sem.tv _root_.Ir.doc "spec.NarrowParams#compareBytes(BB)I" _root_.spec.NarrowParams.compareBytes [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NarrowParams#fromByte(B)C"
-- tv-kinds: expr.conv,expr.load,op.i2c,op.ofByte,op.toChar,place.local,stmt.assign,stmt.return,type.B,type.C,type.I
-- tv-covered: yes
theorem spec.NarrowParams.fromByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.NarrowParams#fromByte(B)C" _root_.spec.NarrowParams.fromByte [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NarrowParams#fromChar(C)B"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.ofChar,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.C,type.I
-- tv-covered: yes
theorem spec.NarrowParams.fromChar.tv : _root_.Sem.tv _root_.Ir.doc "spec.NarrowParams#fromChar(C)B" _root_.spec.NarrowParams.fromChar [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NarrowParams#isUpper(C)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.icmple,op.ofChar,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.C,type.I,type.Z
-- tv-covered: yes
theorem spec.NarrowParams.isUpper.tv : _root_.Sem.tv _root_.Ir.doc "spec.NarrowParams#isUpper(C)Z" _root_.spec.NarrowParams.isUpper [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NarrowParams#layout(BCJSI)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.iadd,op.l2i,op.ofByte,op.ofChar,op.ofShort,place.local,stmt.assign,stmt.return,type.B,type.C,type.I,type.J,type.S
-- tv-covered: yes
theorem spec.NarrowParams.layout.tv : _root_.Sem.tv _root_.Ir.doc "spec.NarrowParams#layout(BCJSI)I" _root_.spec.NarrowParams.layout [] [(.inRange 0), (.inRange 1), (.inRange 3), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NarrowParams#mix(BSC)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.iadd,op.ofByte,op.ofChar,op.ofShort,place.local,stmt.assign,stmt.return,type.B,type.C,type.I,type.S
-- tv-covered: yes
theorem spec.NarrowParams.mix.tv : _root_.Sem.tv _root_.Ir.doc "spec.NarrowParams#mix(BSC)I" _root_.spec.NarrowParams.mix [] [(.inRange 0), (.inRange 1), (.inRange 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NarrowParams#negate(B)B"
-- tv-kinds: expr.conv,expr.load,expr.unop,op.i2b,op.ineg,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.NarrowParams.negate.tv : _root_.Sem.tv _root_.Ir.doc "spec.NarrowParams#negate(B)B" _root_.spec.NarrowParams.negate [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NarrowParams#nextChar(C)C"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,op.ofChar,op.toChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem spec.NarrowParams.nextChar.tv : _root_.Sem.tv _root_.Ir.doc "spec.NarrowParams#nextChar(C)C" _root_.spec.NarrowParams.nextChar [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NarrowParams#passByte(B)B"
-- tv-kinds: expr.conv,expr.load,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.NarrowParams.passByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.NarrowParams#passByte(B)B" _root_.spec.NarrowParams.passByte [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NarrowParams#passChar(C)C"
-- tv-kinds: expr.conv,expr.load,op.ofChar,op.toChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem spec.NarrowParams.passChar.tv : _root_.Sem.tv _root_.Ir.doc "spec.NarrowParams#passChar(C)C" _root_.spec.NarrowParams.passChar [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NarrowParams#passShort(S)S"
-- tv-kinds: expr.conv,expr.load,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem spec.NarrowParams.passShort.tv : _root_.Sem.tv _root_.Ir.doc "spec.NarrowParams#passShort(S)S" _root_.spec.NarrowParams.passShort [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NarrowParams#widenByte(B)I"
-- tv-kinds: expr.conv,expr.load,op.ofByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.NarrowParams.widenByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.NarrowParams#widenByte(B)I" _root_.spec.NarrowParams.widenByte [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NarrowParams#widenByteToLong(B)J"
-- tv-kinds: expr.conv,expr.load,op.i2l,op.ofByte,place.local,stmt.assign,stmt.return,type.B,type.I,type.J
-- tv-covered: yes
theorem spec.NarrowParams.widenByteToLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.NarrowParams#widenByteToLong(B)J" _root_.spec.NarrowParams.widenByteToLong [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NarrowParams#widenChar(C)I"
-- tv-kinds: expr.conv,expr.load,op.ofChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem spec.NarrowParams.widenChar.tv : _root_.Sem.tv _root_.Ir.doc "spec.NarrowParams#widenChar(C)I" _root_.spec.NarrowParams.widenChar [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NarrowParams#widenCharToLong(C)J"
-- tv-kinds: expr.conv,expr.load,op.i2l,op.ofChar,place.local,stmt.assign,stmt.return,type.C,type.I,type.J
-- tv-covered: yes
theorem spec.NarrowParams.widenCharToLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.NarrowParams#widenCharToLong(C)J" _root_.spec.NarrowParams.widenCharToLong [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NarrowParams#widenShort(S)I"
-- tv-kinds: expr.conv,expr.load,op.ofShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem spec.NarrowParams.widenShort.tv : _root_.Sem.tv _root_.Ir.doc "spec.NarrowParams#widenShort(S)I" _root_.spec.NarrowParams.widenShort [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
