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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgRange#passBoolMask(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgRange#passBoolParam(Z)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgRange#passByteToShort(B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgRange#passConstByte()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgRange#passMask7(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgRange#passMaskChar(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgRange#passOr(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgRange#passParamByte(B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgRange#takeBool(Z)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgRange#takeByte(B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgRange#takeChar(C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallNarrowArgRange#takeShort(S)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgRange#passBoolMask(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgRange#passBoolParam(Z)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgRange#passByteToShort(B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgRange#passConstByte()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgRange#passMask7(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgRange#passMaskChar(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgRange#passOr(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgRange#passParamByte(B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgRange#takeBool(Z)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgRange#takeByte(B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgRange#takeChar(C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallNarrowArgRange#takeShort(S)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgRange#passBoolMask(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgRange#passBoolMask(I)I" "spec.CallNarrowArgRange#takeBool(Z)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgRange#passBoolMask(I)I" "spec.CallNarrowArgRange#passBoolMask(I)I" "spec.CallNarrowArgRange#takeBool(Z)I"

achates_tv_active_leaf "active:spec.CallNarrowArgRange#passBoolMask(I)I:0" ["spec.CallNarrowArgRange#passBoolMask(I)I", "spec.CallNarrowArgRange#takeBool(Z)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolMask(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolMask(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolMask(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolMask(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolMask(I)I:0") "spec.CallNarrowArgRange#passBoolMask(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolMask(I)I:0") "spec.CallNarrowArgRange#takeBool(Z)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgRange#passBoolMask(I)I") (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolMask(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgRange#takeBool(Z)I") (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolMask(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolMask(I)I:0") (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolMask(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolMask(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgRange#passBoolMask(I)I" (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolMask(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgRange#passBoolMask(I)I" (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolMask(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgRange#passBoolMask(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgRange#passBoolMask(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgRange#passBoolMask(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgRange#takeBool(Z)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolMask(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolMask(I)I:0") "spec.CallNarrowArgRange#passBoolMask(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolMask(I)I:0") "spec.CallNarrowArgRange#takeBool(Z)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolMask(I)I:0") (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolMask(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolMask(I)I:0") "spec.CallNarrowArgRange#passBoolMask(I)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgRange#passBoolMask(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgRange#passBoolParam(Z)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgRange#passBoolParam(Z)I" "spec.CallNarrowArgRange#takeBool(Z)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgRange#passBoolParam(Z)I" "spec.CallNarrowArgRange#passBoolParam(Z)I" "spec.CallNarrowArgRange#takeBool(Z)I"

achates_tv_active_leaf "active:spec.CallNarrowArgRange#passBoolParam(Z)I:0" ["spec.CallNarrowArgRange#passBoolParam(Z)I", "spec.CallNarrowArgRange#takeBool(Z)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolParam(Z)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolParam(Z)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolParam(Z)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolParam(Z)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolParam(Z)I:0") "spec.CallNarrowArgRange#passBoolParam(Z)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolParam(Z)I:0") "spec.CallNarrowArgRange#takeBool(Z)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgRange#passBoolParam(Z)I") (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolParam(Z)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgRange#takeBool(Z)I") (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolParam(Z)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolParam(Z)I:0") (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolParam(Z)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolParam(Z)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgRange#passBoolParam(Z)I" (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolParam(Z)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgRange#passBoolParam(Z)I" (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolParam(Z)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgRange#passBoolParam(Z)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgRange#passBoolParam(Z)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgRange#passBoolParam(Z)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolParam(Z)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolParam(Z)I:0") "spec.CallNarrowArgRange#passBoolParam(Z)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolParam(Z)I:0") "spec.CallNarrowArgRange#takeBool(Z)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolParam(Z)I:0") (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolParam(Z)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passBoolParam(Z)I:0") "spec.CallNarrowArgRange#passBoolParam(Z)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgRange#passBoolParam(Z)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgRange#passByteToShort(B)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgRange#passByteToShort(B)I" "spec.CallNarrowArgRange#takeShort(S)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgRange#passByteToShort(B)I" "spec.CallNarrowArgRange#passByteToShort(B)I" "spec.CallNarrowArgRange#takeShort(S)I"

achates_tv_active_leaf "active:spec.CallNarrowArgRange#passByteToShort(B)I:0" ["spec.CallNarrowArgRange#passByteToShort(B)I", "spec.CallNarrowArgRange#takeShort(S)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgRange#passByteToShort(B)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgRange#passByteToShort(B)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgRange#passByteToShort(B)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgRange#passByteToShort(B)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgRange#passByteToShort(B)I:0") "spec.CallNarrowArgRange#passByteToShort(B)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgRange#passByteToShort(B)I:0") "spec.CallNarrowArgRange#takeShort(S)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgRange#passByteToShort(B)I") (achates_tv_active% "active:spec.CallNarrowArgRange#passByteToShort(B)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgRange#takeShort(S)I") (achates_tv_active% "active:spec.CallNarrowArgRange#passByteToShort(B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passByteToShort(B)I:0") (achates_tv_active% "active:spec.CallNarrowArgRange#passByteToShort(B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passByteToShort(B)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgRange#passByteToShort(B)I" (achates_tv_active% "active:spec.CallNarrowArgRange#passByteToShort(B)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgRange#passByteToShort(B)I" (achates_tv_active% "active:spec.CallNarrowArgRange#passByteToShort(B)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgRange#passByteToShort(B)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgRange#passByteToShort(B)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgRange#passByteToShort(B)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgRange#takeShort(S)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passByteToShort(B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passByteToShort(B)I:0") "spec.CallNarrowArgRange#passByteToShort(B)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passByteToShort(B)I:0") "spec.CallNarrowArgRange#takeShort(S)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passByteToShort(B)I:0") (achates_tv_active% "active:spec.CallNarrowArgRange#passByteToShort(B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passByteToShort(B)I:0") "spec.CallNarrowArgRange#passByteToShort(B)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgRange#passByteToShort(B)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgRange#passConstByte()I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgRange#passConstByte()I" "spec.CallNarrowArgRange#takeByte(B)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgRange#passConstByte()I" "spec.CallNarrowArgRange#passConstByte()I" "spec.CallNarrowArgRange#takeByte(B)I"

achates_tv_active_leaf "active:spec.CallNarrowArgRange#passConstByte()I:0" ["spec.CallNarrowArgRange#passConstByte()I", "spec.CallNarrowArgRange#takeByte(B)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgRange#passConstByte()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgRange#passConstByte()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgRange#passConstByte()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgRange#passConstByte()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgRange#passConstByte()I:0") "spec.CallNarrowArgRange#passConstByte()I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgRange#passConstByte()I:0") "spec.CallNarrowArgRange#takeByte(B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgRange#passConstByte()I") (achates_tv_active% "active:spec.CallNarrowArgRange#passConstByte()I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgRange#takeByte(B)I") (achates_tv_active% "active:spec.CallNarrowArgRange#passConstByte()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passConstByte()I:0") (achates_tv_active% "active:spec.CallNarrowArgRange#passConstByte()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passConstByte()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgRange#passConstByte()I" (achates_tv_active% "active:spec.CallNarrowArgRange#passConstByte()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgRange#passConstByte()I" (achates_tv_active% "active:spec.CallNarrowArgRange#passConstByte()I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgRange#passConstByte()I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgRange#passConstByte()I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgRange#passConstByte()I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgRange#takeByte(B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passConstByte()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passConstByte()I:0") "spec.CallNarrowArgRange#passConstByte()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passConstByte()I:0") "spec.CallNarrowArgRange#takeByte(B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passConstByte()I:0") (achates_tv_active% "active:spec.CallNarrowArgRange#passConstByte()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passConstByte()I:0") "spec.CallNarrowArgRange#passConstByte()I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgRange#passConstByte()I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgRange#passMask7(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgRange#passMask7(I)I" "spec.CallNarrowArgRange#takeByte(B)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgRange#passMask7(I)I" "spec.CallNarrowArgRange#passMask7(I)I" "spec.CallNarrowArgRange#takeByte(B)I"

achates_tv_active_leaf "active:spec.CallNarrowArgRange#passMask7(I)I:0" ["spec.CallNarrowArgRange#passMask7(I)I", "spec.CallNarrowArgRange#takeByte(B)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgRange#passMask7(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgRange#passMask7(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgRange#passMask7(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgRange#passMask7(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgRange#passMask7(I)I:0") "spec.CallNarrowArgRange#passMask7(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgRange#passMask7(I)I:0") "spec.CallNarrowArgRange#takeByte(B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgRange#passMask7(I)I") (achates_tv_active% "active:spec.CallNarrowArgRange#passMask7(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgRange#takeByte(B)I") (achates_tv_active% "active:spec.CallNarrowArgRange#passMask7(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passMask7(I)I:0") (achates_tv_active% "active:spec.CallNarrowArgRange#passMask7(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passMask7(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgRange#passMask7(I)I" (achates_tv_active% "active:spec.CallNarrowArgRange#passMask7(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgRange#passMask7(I)I" (achates_tv_active% "active:spec.CallNarrowArgRange#passMask7(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgRange#passMask7(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgRange#passMask7(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgRange#passMask7(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passMask7(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passMask7(I)I:0") "spec.CallNarrowArgRange#passMask7(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passMask7(I)I:0") "spec.CallNarrowArgRange#takeByte(B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passMask7(I)I:0") (achates_tv_active% "active:spec.CallNarrowArgRange#passMask7(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passMask7(I)I:0") "spec.CallNarrowArgRange#passMask7(I)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgRange#passMask7(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgRange#passMaskChar(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgRange#passMaskChar(I)I" "spec.CallNarrowArgRange#takeChar(C)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgRange#passMaskChar(I)I" "spec.CallNarrowArgRange#passMaskChar(I)I" "spec.CallNarrowArgRange#takeChar(C)I"

achates_tv_active_leaf "active:spec.CallNarrowArgRange#passMaskChar(I)I:0" ["spec.CallNarrowArgRange#passMaskChar(I)I", "spec.CallNarrowArgRange#takeChar(C)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgRange#passMaskChar(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgRange#passMaskChar(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgRange#passMaskChar(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgRange#passMaskChar(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgRange#passMaskChar(I)I:0") "spec.CallNarrowArgRange#passMaskChar(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgRange#passMaskChar(I)I:0") "spec.CallNarrowArgRange#takeChar(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgRange#passMaskChar(I)I") (achates_tv_active% "active:spec.CallNarrowArgRange#passMaskChar(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgRange#takeChar(C)I") (achates_tv_active% "active:spec.CallNarrowArgRange#passMaskChar(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passMaskChar(I)I:0") (achates_tv_active% "active:spec.CallNarrowArgRange#passMaskChar(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passMaskChar(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgRange#passMaskChar(I)I" (achates_tv_active% "active:spec.CallNarrowArgRange#passMaskChar(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgRange#passMaskChar(I)I" (achates_tv_active% "active:spec.CallNarrowArgRange#passMaskChar(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgRange#passMaskChar(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgRange#passMaskChar(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgRange#passMaskChar(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgRange#takeChar(C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passMaskChar(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passMaskChar(I)I:0") "spec.CallNarrowArgRange#passMaskChar(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passMaskChar(I)I:0") "spec.CallNarrowArgRange#takeChar(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passMaskChar(I)I:0") (achates_tv_active% "active:spec.CallNarrowArgRange#passMaskChar(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passMaskChar(I)I:0") "spec.CallNarrowArgRange#passMaskChar(I)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgRange#passMaskChar(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgRange#passOr(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgRange#passOr(II)I" "spec.CallNarrowArgRange#takeByte(B)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgRange#passOr(II)I" "spec.CallNarrowArgRange#passOr(II)I" "spec.CallNarrowArgRange#takeByte(B)I"

achates_tv_active_leaf "active:spec.CallNarrowArgRange#passOr(II)I:0" ["spec.CallNarrowArgRange#passOr(II)I", "spec.CallNarrowArgRange#takeByte(B)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgRange#passOr(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgRange#passOr(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgRange#passOr(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgRange#passOr(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgRange#passOr(II)I:0") "spec.CallNarrowArgRange#passOr(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgRange#passOr(II)I:0") "spec.CallNarrowArgRange#takeByte(B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgRange#passOr(II)I") (achates_tv_active% "active:spec.CallNarrowArgRange#passOr(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgRange#takeByte(B)I") (achates_tv_active% "active:spec.CallNarrowArgRange#passOr(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passOr(II)I:0") (achates_tv_active% "active:spec.CallNarrowArgRange#passOr(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passOr(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgRange#passOr(II)I" (achates_tv_active% "active:spec.CallNarrowArgRange#passOr(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgRange#passOr(II)I" (achates_tv_active% "active:spec.CallNarrowArgRange#passOr(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgRange#passOr(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgRange#passOr(II)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgRange#passOr(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passOr(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passOr(II)I:0") "spec.CallNarrowArgRange#passOr(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passOr(II)I:0") "spec.CallNarrowArgRange#takeByte(B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passOr(II)I:0") (achates_tv_active% "active:spec.CallNarrowArgRange#passOr(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passOr(II)I:0") "spec.CallNarrowArgRange#passOr(II)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgRange#passOr(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgRange#passParamByte(B)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallNarrowArgRange#passParamByte(B)I" "spec.CallNarrowArgRange#takeByte(B)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallNarrowArgRange#passParamByte(B)I" "spec.CallNarrowArgRange#passParamByte(B)I" "spec.CallNarrowArgRange#takeByte(B)I"

achates_tv_active_leaf "active:spec.CallNarrowArgRange#passParamByte(B)I:0" ["spec.CallNarrowArgRange#passParamByte(B)I", "spec.CallNarrowArgRange#takeByte(B)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgRange#passParamByte(B)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgRange#passParamByte(B)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallNarrowArgRange#passParamByte(B)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgRange#passParamByte(B)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgRange#passParamByte(B)I:0") "spec.CallNarrowArgRange#passParamByte(B)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgRange#passParamByte(B)I:0") "spec.CallNarrowArgRange#takeByte(B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgRange#passParamByte(B)I") (achates_tv_active% "active:spec.CallNarrowArgRange#passParamByte(B)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgRange#takeByte(B)I") (achates_tv_active% "active:spec.CallNarrowArgRange#passParamByte(B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passParamByte(B)I:0") (achates_tv_active% "active:spec.CallNarrowArgRange#passParamByte(B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passParamByte(B)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgRange#passParamByte(B)I" (achates_tv_active% "active:spec.CallNarrowArgRange#passParamByte(B)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgRange#passParamByte(B)I" (achates_tv_active% "active:spec.CallNarrowArgRange#passParamByte(B)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgRange#passParamByte(B)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgRange#passParamByte(B)I"

achates_tv_route_record _root_.Ir.doc "spec.CallNarrowArgRange#passParamByte(B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passParamByte(B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passParamByte(B)I:0") "spec.CallNarrowArgRange#passParamByte(B)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passParamByte(B)I:0") "spec.CallNarrowArgRange#takeByte(B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passParamByte(B)I:0") (achates_tv_active% "active:spec.CallNarrowArgRange#passParamByte(B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#passParamByte(B)I:0") "spec.CallNarrowArgRange#passParamByte(B)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgRange#passParamByte(B)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgRange#takeBool(Z)I"

achates_tv_active_leaf "active:spec.CallNarrowArgRange#takeBool(Z)I:0" ["spec.CallNarrowArgRange#takeBool(Z)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgRange#takeBool(Z)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgRange#takeBool(Z)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgRange#takeBool(Z)I:0") "spec.CallNarrowArgRange#takeBool(Z)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgRange#takeBool(Z)I") (achates_tv_active% "active:spec.CallNarrowArgRange#takeBool(Z)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#takeBool(Z)I:0") (achates_tv_active% "active:spec.CallNarrowArgRange#takeBool(Z)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#takeBool(Z)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgRange#takeBool(Z)I" (achates_tv_active% "active:spec.CallNarrowArgRange#takeBool(Z)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgRange#takeBool(Z)I" (achates_tv_active% "active:spec.CallNarrowArgRange#takeBool(Z)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgRange#takeBool(Z)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgRange#takeBool(Z)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#takeBool(Z)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#takeBool(Z)I:0") "spec.CallNarrowArgRange#takeBool(Z)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#takeBool(Z)I:0") (achates_tv_active% "active:spec.CallNarrowArgRange#takeBool(Z)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#takeBool(Z)I:0") "spec.CallNarrowArgRange#takeBool(Z)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgRange#takeBool(Z)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgRange#takeByte(B)I"

achates_tv_active_leaf "active:spec.CallNarrowArgRange#takeByte(B)I:0" ["spec.CallNarrowArgRange#takeByte(B)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgRange#takeByte(B)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgRange#takeByte(B)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgRange#takeByte(B)I:0") "spec.CallNarrowArgRange#takeByte(B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgRange#takeByte(B)I") (achates_tv_active% "active:spec.CallNarrowArgRange#takeByte(B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#takeByte(B)I:0") (achates_tv_active% "active:spec.CallNarrowArgRange#takeByte(B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#takeByte(B)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgRange#takeByte(B)I" (achates_tv_active% "active:spec.CallNarrowArgRange#takeByte(B)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgRange#takeByte(B)I" (achates_tv_active% "active:spec.CallNarrowArgRange#takeByte(B)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgRange#takeByte(B)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgRange#takeByte(B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#takeByte(B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#takeByte(B)I:0") "spec.CallNarrowArgRange#takeByte(B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#takeByte(B)I:0") (achates_tv_active% "active:spec.CallNarrowArgRange#takeByte(B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#takeByte(B)I:0") "spec.CallNarrowArgRange#takeByte(B)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgRange#takeByte(B)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgRange#takeChar(C)I"

achates_tv_active_leaf "active:spec.CallNarrowArgRange#takeChar(C)I:0" ["spec.CallNarrowArgRange#takeChar(C)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgRange#takeChar(C)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgRange#takeChar(C)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgRange#takeChar(C)I:0") "spec.CallNarrowArgRange#takeChar(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgRange#takeChar(C)I") (achates_tv_active% "active:spec.CallNarrowArgRange#takeChar(C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#takeChar(C)I:0") (achates_tv_active% "active:spec.CallNarrowArgRange#takeChar(C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#takeChar(C)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgRange#takeChar(C)I" (achates_tv_active% "active:spec.CallNarrowArgRange#takeChar(C)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgRange#takeChar(C)I" (achates_tv_active% "active:spec.CallNarrowArgRange#takeChar(C)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgRange#takeChar(C)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgRange#takeChar(C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#takeChar(C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#takeChar(C)I:0") "spec.CallNarrowArgRange#takeChar(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#takeChar(C)I:0") (achates_tv_active% "active:spec.CallNarrowArgRange#takeChar(C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#takeChar(C)I:0") "spec.CallNarrowArgRange#takeChar(C)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgRange#takeChar(C)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallNarrowArgRange#takeShort(S)I"

achates_tv_active_leaf "active:spec.CallNarrowArgRange#takeShort(S)I:0" ["spec.CallNarrowArgRange#takeShort(S)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallNarrowArgRange#takeShort(S)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallNarrowArgRange#takeShort(S)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallNarrowArgRange#takeShort(S)I:0") "spec.CallNarrowArgRange#takeShort(S)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallNarrowArgRange#takeShort(S)I") (achates_tv_active% "active:spec.CallNarrowArgRange#takeShort(S)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#takeShort(S)I:0") (achates_tv_active% "active:spec.CallNarrowArgRange#takeShort(S)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#takeShort(S)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallNarrowArgRange#takeShort(S)I" (achates_tv_active% "active:spec.CallNarrowArgRange#takeShort(S)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallNarrowArgRange#takeShort(S)I" (achates_tv_active% "active:spec.CallNarrowArgRange#takeShort(S)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallNarrowArgRange#takeShort(S)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallNarrowArgRange#takeShort(S)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#takeShort(S)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#takeShort(S)I:0") "spec.CallNarrowArgRange#takeShort(S)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#takeShort(S)I:0") (achates_tv_active% "active:spec.CallNarrowArgRange#takeShort(S)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallNarrowArgRange#takeShort(S)I:0") "spec.CallNarrowArgRange#takeShort(S)I"

achates_tv_words _root_.Ir.doc "spec.CallNarrowArgRange#takeShort(S)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgRange#passBoolMask(I)I" _root_.spec.CallNarrowArgRange.passBoolMask

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgRange#passBoolParam(Z)I" _root_.spec.CallNarrowArgRange.passBoolParam

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgRange#passByteToShort(B)I" _root_.spec.CallNarrowArgRange.passByteToShort

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgRange#passConstByte()I" _root_.spec.CallNarrowArgRange.passConstByte

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgRange#passMask7(I)I" _root_.spec.CallNarrowArgRange.passMask7

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgRange#passMaskChar(I)I" _root_.spec.CallNarrowArgRange.passMaskChar

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgRange#passOr(II)I" _root_.spec.CallNarrowArgRange.passOr

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgRange#passParamByte(B)I" _root_.spec.CallNarrowArgRange.passParamByte

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgRange#takeBool(Z)I" _root_.spec.CallNarrowArgRange.takeBool

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgRange#takeByte(B)I" _root_.spec.CallNarrowArgRange.takeByte

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgRange#takeChar(C)I" _root_.spec.CallNarrowArgRange.takeChar

achates_tv_scalar_entry _root_.Ir.doc "spec.CallNarrowArgRange#takeShort(S)I" _root_.spec.CallNarrowArgRange.takeShort

-- tv-method: "spec.CallNarrowArgRange#takeBool(Z)I"
-- tv-kinds: expr.conv,expr.load,op.ofBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.CallNarrowArgRange.takeBool.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgRange#takeBool(Z)I" _root_.spec.CallNarrowArgRange.takeBool [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallNarrowArgRange#passBoolMask(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iand,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallNarrowArgRange.passBoolMask.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgRange#passBoolMask(I)I" _root_.spec.CallNarrowArgRange.passBoolMask [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallNarrowArgRange#passBoolParam(Z)I"
-- tv-kinds: call.static,expr.conv,expr.load,op.ofBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.CallNarrowArgRange.passBoolParam.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgRange#passBoolParam(Z)I" _root_.spec.CallNarrowArgRange.passBoolParam [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallNarrowArgRange#takeShort(S)I"
-- tv-kinds: expr.conv,expr.load,op.ofShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem spec.CallNarrowArgRange.takeShort.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgRange#takeShort(S)I" _root_.spec.CallNarrowArgRange.takeShort [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallNarrowArgRange#passByteToShort(B)I"
-- tv-kinds: call.static,expr.conv,expr.load,op.ofByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.CallNarrowArgRange.passByteToShort.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgRange#passByteToShort(B)I" _root_.spec.CallNarrowArgRange.passByteToShort [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallNarrowArgRange#takeByte(B)I"
-- tv-kinds: expr.conv,expr.load,op.ofByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.CallNarrowArgRange.takeByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgRange#takeByte(B)I" _root_.spec.CallNarrowArgRange.takeByte [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallNarrowArgRange#passConstByte()I"
-- tv-kinds: call.static,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallNarrowArgRange.passConstByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgRange#passConstByte()I" _root_.spec.CallNarrowArgRange.passConstByte [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallNarrowArgRange#passMask7(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iand,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallNarrowArgRange.passMask7.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgRange#passMask7(I)I" _root_.spec.CallNarrowArgRange.passMask7 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallNarrowArgRange#takeChar(C)I"
-- tv-kinds: expr.conv,expr.load,op.ofChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem spec.CallNarrowArgRange.takeChar.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgRange#takeChar(C)I" _root_.spec.CallNarrowArgRange.takeChar [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallNarrowArgRange#passMaskChar(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iand,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallNarrowArgRange.passMaskChar.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgRange#passMaskChar(I)I" _root_.spec.CallNarrowArgRange.passMaskChar [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallNarrowArgRange#passOr(II)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iand,op.ior,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallNarrowArgRange.passOr.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgRange#passOr(II)I" _root_.spec.CallNarrowArgRange.passOr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallNarrowArgRange#passParamByte(B)I"
-- tv-kinds: call.static,expr.conv,expr.load,op.ofByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.CallNarrowArgRange.passParamByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallNarrowArgRange#passParamByte(B)I" _root_.spec.CallNarrowArgRange.passParamByte [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
