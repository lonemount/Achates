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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoolFromIntKt#anyShared(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoolFromIntKt#asInt(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoolFromIntKt#flagSum(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoolFromIntKt#lowBit(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoolFromIntKt#lowBitNe(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoolFromIntKt#nonZero(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoolFromIntKt#oddAbs(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoolFromIntKt#oddByRem(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoolFromIntKt#truncated(J)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoolFromIntKt#wide(J)Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoolFromIntKt#anyShared(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoolFromIntKt#asInt(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoolFromIntKt#flagSum(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoolFromIntKt#lowBit(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoolFromIntKt#lowBitNe(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoolFromIntKt#nonZero(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoolFromIntKt#oddAbs(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoolFromIntKt#oddByRem(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoolFromIntKt#truncated(J)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoolFromIntKt#wide(J)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoolFromIntKt#anyShared(II)Z"

achates_tv_active_leaf "active:pitfall.PitBoolFromIntKt#anyShared(II)Z:0" ["pitfall.PitBoolFromIntKt#anyShared(II)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoolFromIntKt#anyShared(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoolFromIntKt#anyShared(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoolFromIntKt#anyShared(II)Z:0") "pitfall.PitBoolFromIntKt#anyShared(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoolFromIntKt#anyShared(II)Z") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#anyShared(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#anyShared(II)Z:0") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#anyShared(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#anyShared(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoolFromIntKt#anyShared(II)Z" (achates_tv_active% "active:pitfall.PitBoolFromIntKt#anyShared(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoolFromIntKt#anyShared(II)Z" (achates_tv_active% "active:pitfall.PitBoolFromIntKt#anyShared(II)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoolFromIntKt#anyShared(II)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoolFromIntKt#anyShared(II)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoolFromIntKt#anyShared(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#anyShared(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#anyShared(II)Z:0") "pitfall.PitBoolFromIntKt#anyShared(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#anyShared(II)Z:0") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#anyShared(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#anyShared(II)Z:0") "pitfall.PitBoolFromIntKt#anyShared(II)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitBoolFromIntKt#anyShared(II)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoolFromIntKt#asInt(I)I"

achates_tv_activation_edge _root_.Ir.doc "pitfall.PitBoolFromIntKt#asInt(I)I" "pitfall.PitBoolFromIntKt#nonZero(I)Z"

achates_tv_activation_reach _root_.Ir.doc "pitfall.PitBoolFromIntKt#asInt(I)I" "pitfall.PitBoolFromIntKt#asInt(I)I" "pitfall.PitBoolFromIntKt#nonZero(I)Z"

achates_tv_active_leaf "active:pitfall.PitBoolFromIntKt#asInt(I)I:0" ["pitfall.PitBoolFromIntKt#asInt(I)I", "pitfall.PitBoolFromIntKt#nonZero(I)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoolFromIntKt#asInt(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoolFromIntKt#asInt(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:pitfall.PitBoolFromIntKt#asInt(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:pitfall.PitBoolFromIntKt#asInt(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoolFromIntKt#asInt(I)I:0") "pitfall.PitBoolFromIntKt#asInt(I)I"

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoolFromIntKt#asInt(I)I:0") "pitfall.PitBoolFromIntKt#nonZero(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoolFromIntKt#asInt(I)I") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#asInt(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoolFromIntKt#nonZero(I)Z") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#asInt(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#asInt(I)I:0") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#asInt(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#asInt(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoolFromIntKt#asInt(I)I" (achates_tv_active% "active:pitfall.PitBoolFromIntKt#asInt(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoolFromIntKt#asInt(I)I" (achates_tv_active% "active:pitfall.PitBoolFromIntKt#asInt(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoolFromIntKt#asInt(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoolFromIntKt#asInt(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoolFromIntKt#asInt(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoolFromIntKt#nonZero(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#asInt(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#asInt(I)I:0") "pitfall.PitBoolFromIntKt#asInt(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#asInt(I)I:0") "pitfall.PitBoolFromIntKt#nonZero(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#asInt(I)I:0") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#asInt(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#asInt(I)I:0") "pitfall.PitBoolFromIntKt#asInt(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoolFromIntKt#asInt(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoolFromIntKt#flagSum(I)I"

achates_tv_active_leaf "active:pitfall.PitBoolFromIntKt#flagSum(I)I:0" ["pitfall.PitBoolFromIntKt#flagSum(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoolFromIntKt#flagSum(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoolFromIntKt#flagSum(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoolFromIntKt#flagSum(I)I:0") "pitfall.PitBoolFromIntKt#flagSum(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoolFromIntKt#flagSum(I)I") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#flagSum(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#flagSum(I)I:0") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#flagSum(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#flagSum(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoolFromIntKt#flagSum(I)I" (achates_tv_active% "active:pitfall.PitBoolFromIntKt#flagSum(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoolFromIntKt#flagSum(I)I" (achates_tv_active% "active:pitfall.PitBoolFromIntKt#flagSum(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoolFromIntKt#flagSum(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoolFromIntKt#flagSum(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoolFromIntKt#flagSum(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#flagSum(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#flagSum(I)I:0") "pitfall.PitBoolFromIntKt#flagSum(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#flagSum(I)I:0") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#flagSum(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#flagSum(I)I:0") "pitfall.PitBoolFromIntKt#flagSum(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoolFromIntKt#flagSum(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoolFromIntKt#lowBit(I)Z"

achates_tv_active_leaf "active:pitfall.PitBoolFromIntKt#lowBit(I)Z:0" ["pitfall.PitBoolFromIntKt#lowBit(I)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoolFromIntKt#lowBit(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoolFromIntKt#lowBit(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoolFromIntKt#lowBit(I)Z:0") "pitfall.PitBoolFromIntKt#lowBit(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoolFromIntKt#lowBit(I)Z") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#lowBit(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#lowBit(I)Z:0") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#lowBit(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#lowBit(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoolFromIntKt#lowBit(I)Z" (achates_tv_active% "active:pitfall.PitBoolFromIntKt#lowBit(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoolFromIntKt#lowBit(I)Z" (achates_tv_active% "active:pitfall.PitBoolFromIntKt#lowBit(I)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoolFromIntKt#lowBit(I)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoolFromIntKt#lowBit(I)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoolFromIntKt#lowBit(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#lowBit(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#lowBit(I)Z:0") "pitfall.PitBoolFromIntKt#lowBit(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#lowBit(I)Z:0") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#lowBit(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#lowBit(I)Z:0") "pitfall.PitBoolFromIntKt#lowBit(I)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitBoolFromIntKt#lowBit(I)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoolFromIntKt#lowBitNe(I)Z"

achates_tv_active_leaf "active:pitfall.PitBoolFromIntKt#lowBitNe(I)Z:0" ["pitfall.PitBoolFromIntKt#lowBitNe(I)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoolFromIntKt#lowBitNe(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoolFromIntKt#lowBitNe(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoolFromIntKt#lowBitNe(I)Z:0") "pitfall.PitBoolFromIntKt#lowBitNe(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoolFromIntKt#lowBitNe(I)Z") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#lowBitNe(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#lowBitNe(I)Z:0") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#lowBitNe(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#lowBitNe(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoolFromIntKt#lowBitNe(I)Z" (achates_tv_active% "active:pitfall.PitBoolFromIntKt#lowBitNe(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoolFromIntKt#lowBitNe(I)Z" (achates_tv_active% "active:pitfall.PitBoolFromIntKt#lowBitNe(I)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoolFromIntKt#lowBitNe(I)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoolFromIntKt#lowBitNe(I)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoolFromIntKt#lowBitNe(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#lowBitNe(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#lowBitNe(I)Z:0") "pitfall.PitBoolFromIntKt#lowBitNe(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#lowBitNe(I)Z:0") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#lowBitNe(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#lowBitNe(I)Z:0") "pitfall.PitBoolFromIntKt#lowBitNe(I)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitBoolFromIntKt#lowBitNe(I)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoolFromIntKt#nonZero(I)Z"

achates_tv_active_leaf "active:pitfall.PitBoolFromIntKt#nonZero(I)Z:0" ["pitfall.PitBoolFromIntKt#nonZero(I)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoolFromIntKt#nonZero(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoolFromIntKt#nonZero(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoolFromIntKt#nonZero(I)Z:0") "pitfall.PitBoolFromIntKt#nonZero(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoolFromIntKt#nonZero(I)Z") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#nonZero(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#nonZero(I)Z:0") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#nonZero(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#nonZero(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoolFromIntKt#nonZero(I)Z" (achates_tv_active% "active:pitfall.PitBoolFromIntKt#nonZero(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoolFromIntKt#nonZero(I)Z" (achates_tv_active% "active:pitfall.PitBoolFromIntKt#nonZero(I)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoolFromIntKt#nonZero(I)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoolFromIntKt#nonZero(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#nonZero(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#nonZero(I)Z:0") "pitfall.PitBoolFromIntKt#nonZero(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#nonZero(I)Z:0") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#nonZero(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#nonZero(I)Z:0") "pitfall.PitBoolFromIntKt#nonZero(I)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitBoolFromIntKt#nonZero(I)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoolFromIntKt#oddAbs(I)Z"

achates_tv_active_leaf "active:pitfall.PitBoolFromIntKt#oddAbs(I)Z:0" ["pitfall.PitBoolFromIntKt#oddAbs(I)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoolFromIntKt#oddAbs(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoolFromIntKt#oddAbs(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoolFromIntKt#oddAbs(I)Z:0") "pitfall.PitBoolFromIntKt#oddAbs(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoolFromIntKt#oddAbs(I)Z") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#oddAbs(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#oddAbs(I)Z:0") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#oddAbs(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#oddAbs(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoolFromIntKt#oddAbs(I)Z" (achates_tv_active% "active:pitfall.PitBoolFromIntKt#oddAbs(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoolFromIntKt#oddAbs(I)Z" (achates_tv_active% "active:pitfall.PitBoolFromIntKt#oddAbs(I)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoolFromIntKt#oddAbs(I)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoolFromIntKt#oddAbs(I)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoolFromIntKt#oddAbs(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#oddAbs(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#oddAbs(I)Z:0") "pitfall.PitBoolFromIntKt#oddAbs(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#oddAbs(I)Z:0") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#oddAbs(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#oddAbs(I)Z:0") "pitfall.PitBoolFromIntKt#oddAbs(I)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitBoolFromIntKt#oddAbs(I)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoolFromIntKt#oddByRem(I)Z"

achates_tv_active_leaf "active:pitfall.PitBoolFromIntKt#oddByRem(I)Z:0" ["pitfall.PitBoolFromIntKt#oddByRem(I)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoolFromIntKt#oddByRem(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoolFromIntKt#oddByRem(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoolFromIntKt#oddByRem(I)Z:0") "pitfall.PitBoolFromIntKt#oddByRem(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoolFromIntKt#oddByRem(I)Z") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#oddByRem(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#oddByRem(I)Z:0") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#oddByRem(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#oddByRem(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoolFromIntKt#oddByRem(I)Z" (achates_tv_active% "active:pitfall.PitBoolFromIntKt#oddByRem(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoolFromIntKt#oddByRem(I)Z" (achates_tv_active% "active:pitfall.PitBoolFromIntKt#oddByRem(I)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoolFromIntKt#oddByRem(I)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoolFromIntKt#oddByRem(I)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoolFromIntKt#oddByRem(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#oddByRem(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#oddByRem(I)Z:0") "pitfall.PitBoolFromIntKt#oddByRem(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#oddByRem(I)Z:0") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#oddByRem(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#oddByRem(I)Z:0") "pitfall.PitBoolFromIntKt#oddByRem(I)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitBoolFromIntKt#oddByRem(I)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoolFromIntKt#truncated(J)Z"

achates_tv_active_leaf "active:pitfall.PitBoolFromIntKt#truncated(J)Z:0" ["pitfall.PitBoolFromIntKt#truncated(J)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoolFromIntKt#truncated(J)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoolFromIntKt#truncated(J)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoolFromIntKt#truncated(J)Z:0") "pitfall.PitBoolFromIntKt#truncated(J)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoolFromIntKt#truncated(J)Z") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#truncated(J)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#truncated(J)Z:0") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#truncated(J)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#truncated(J)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoolFromIntKt#truncated(J)Z" (achates_tv_active% "active:pitfall.PitBoolFromIntKt#truncated(J)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoolFromIntKt#truncated(J)Z" (achates_tv_active% "active:pitfall.PitBoolFromIntKt#truncated(J)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoolFromIntKt#truncated(J)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoolFromIntKt#truncated(J)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoolFromIntKt#truncated(J)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#truncated(J)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#truncated(J)Z:0") "pitfall.PitBoolFromIntKt#truncated(J)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#truncated(J)Z:0") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#truncated(J)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#truncated(J)Z:0") "pitfall.PitBoolFromIntKt#truncated(J)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitBoolFromIntKt#truncated(J)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoolFromIntKt#wide(J)Z"

achates_tv_active_leaf "active:pitfall.PitBoolFromIntKt#wide(J)Z:0" ["pitfall.PitBoolFromIntKt#wide(J)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoolFromIntKt#wide(J)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoolFromIntKt#wide(J)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoolFromIntKt#wide(J)Z:0") "pitfall.PitBoolFromIntKt#wide(J)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoolFromIntKt#wide(J)Z") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#wide(J)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#wide(J)Z:0") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#wide(J)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#wide(J)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoolFromIntKt#wide(J)Z" (achates_tv_active% "active:pitfall.PitBoolFromIntKt#wide(J)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoolFromIntKt#wide(J)Z" (achates_tv_active% "active:pitfall.PitBoolFromIntKt#wide(J)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoolFromIntKt#wide(J)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoolFromIntKt#wide(J)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoolFromIntKt#wide(J)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#wide(J)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#wide(J)Z:0") "pitfall.PitBoolFromIntKt#wide(J)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#wide(J)Z:0") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#wide(J)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromIntKt#wide(J)Z:0") "pitfall.PitBoolFromIntKt#wide(J)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitBoolFromIntKt#wide(J)Z"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoolFromIntKt#anyShared(II)Z" _root_.pitfall.PitBoolFromIntKt.anyShared

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoolFromIntKt#asInt(I)I" _root_.pitfall.PitBoolFromIntKt.asInt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoolFromIntKt#flagSum(I)I" _root_.pitfall.PitBoolFromIntKt.flagSum

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoolFromIntKt#lowBit(I)Z" _root_.pitfall.PitBoolFromIntKt.lowBit

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoolFromIntKt#lowBitNe(I)Z" _root_.pitfall.PitBoolFromIntKt.lowBitNe

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoolFromIntKt#nonZero(I)Z" _root_.pitfall.PitBoolFromIntKt.nonZero

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoolFromIntKt#oddAbs(I)Z" _root_.pitfall.PitBoolFromIntKt.oddAbs

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoolFromIntKt#oddByRem(I)Z" _root_.pitfall.PitBoolFromIntKt.oddByRem

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoolFromIntKt#truncated(J)Z" _root_.pitfall.PitBoolFromIntKt.truncated

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoolFromIntKt#wide(J)Z" _root_.pitfall.PitBoolFromIntKt.wide

-- tv-method: "pitfall.PitBoolFromIntKt#anyShared(II)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iand,op.icmpeq,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitBoolFromIntKt.anyShared.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoolFromIntKt#anyShared(II)Z" _root_.pitfall.PitBoolFromIntKt.anyShared [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitBoolFromIntKt#nonZero(I)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitBoolFromIntKt.nonZero.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoolFromIntKt#nonZero(I)Z" _root_.pitfall.PitBoolFromIntKt.nonZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitBoolFromIntKt#asInt(I)I"
-- tv-kinds: call.static,cond.cmp,expr.const,expr.load,op.icmpeq,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitBoolFromIntKt.asInt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoolFromIntKt#asInt(I)I" _root_.pitfall.PitBoolFromIntKt.asInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitBoolFromIntKt#flagSum(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpeq,op.icmplt,op.icmpne,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitBoolFromIntKt.flagSum.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoolFromIntKt#flagSum(I)I" _root_.pitfall.PitBoolFromIntKt.flagSum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitBoolFromIntKt#lowBit(I)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iand,op.icmpne,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitBoolFromIntKt.lowBit.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoolFromIntKt#lowBit(I)Z" _root_.pitfall.PitBoolFromIntKt.lowBit [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitBoolFromIntKt#lowBitNe(I)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iand,op.icmpeq,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitBoolFromIntKt.lowBitNe.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoolFromIntKt#lowBitNe(I)Z" _root_.pitfall.PitBoolFromIntKt.lowBitNe [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitBoolFromIntKt#oddAbs(I)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpeq,op.irem,op.toBool,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitBoolFromIntKt.oddAbs.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoolFromIntKt#oddAbs(I)Z" _root_.pitfall.PitBoolFromIntKt.oddAbs [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitBoolFromIntKt#oddByRem(I)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpne,op.irem,op.toBool,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitBoolFromIntKt.oddByRem.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoolFromIntKt#oddByRem(I)Z" _root_.pitfall.PitBoolFromIntKt.oddByRem [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitBoolFromIntKt#truncated(J)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.l2i,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitBoolFromIntKt.truncated.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoolFromIntKt#truncated(J)Z" _root_.pitfall.PitBoolFromIntKt.truncated [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitBoolFromIntKt#wide(J)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpeq,op.lcmp,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitBoolFromIntKt.wide.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoolFromIntKt#wide(J)Z" _root_.pitfall.PitBoolFromIntKt.wide [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
