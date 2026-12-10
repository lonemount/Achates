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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoolFromInt#anyShared(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoolFromInt#asInt(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoolFromInt#flagSum(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoolFromInt#lowBit(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoolFromInt#lowBitNe(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoolFromInt#nonZero(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoolFromInt#oddAbs(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoolFromInt#oddByRem(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoolFromInt#truncated(J)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoolFromInt#wide(J)Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoolFromInt#anyShared(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoolFromInt#asInt(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoolFromInt#flagSum(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoolFromInt#lowBit(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoolFromInt#lowBitNe(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoolFromInt#nonZero(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoolFromInt#oddAbs(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoolFromInt#oddByRem(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoolFromInt#truncated(J)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoolFromInt#wide(J)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoolFromInt#anyShared(II)Z"

achates_tv_active_leaf "active:pitfall.PitBoolFromInt#anyShared(II)Z:0" ["pitfall.PitBoolFromInt#anyShared(II)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoolFromInt#anyShared(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoolFromInt#anyShared(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoolFromInt#anyShared(II)Z:0") "pitfall.PitBoolFromInt#anyShared(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoolFromInt#anyShared(II)Z") (achates_tv_active% "active:pitfall.PitBoolFromInt#anyShared(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#anyShared(II)Z:0") (achates_tv_active% "active:pitfall.PitBoolFromInt#anyShared(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#anyShared(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoolFromInt#anyShared(II)Z" (achates_tv_active% "active:pitfall.PitBoolFromInt#anyShared(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoolFromInt#anyShared(II)Z" (achates_tv_active% "active:pitfall.PitBoolFromInt#anyShared(II)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoolFromInt#anyShared(II)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoolFromInt#anyShared(II)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoolFromInt#anyShared(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#anyShared(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#anyShared(II)Z:0") "pitfall.PitBoolFromInt#anyShared(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#anyShared(II)Z:0") (achates_tv_active% "active:pitfall.PitBoolFromInt#anyShared(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#anyShared(II)Z:0") "pitfall.PitBoolFromInt#anyShared(II)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitBoolFromInt#anyShared(II)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoolFromInt#asInt(I)I"

achates_tv_activation_edge _root_.Ir.doc "pitfall.PitBoolFromInt#asInt(I)I" "pitfall.PitBoolFromInt#nonZero(I)Z"

achates_tv_activation_reach _root_.Ir.doc "pitfall.PitBoolFromInt#asInt(I)I" "pitfall.PitBoolFromInt#asInt(I)I" "pitfall.PitBoolFromInt#nonZero(I)Z"

achates_tv_active_leaf "active:pitfall.PitBoolFromInt#asInt(I)I:0" ["pitfall.PitBoolFromInt#asInt(I)I", "pitfall.PitBoolFromInt#nonZero(I)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoolFromInt#asInt(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoolFromInt#asInt(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:pitfall.PitBoolFromInt#asInt(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:pitfall.PitBoolFromInt#asInt(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoolFromInt#asInt(I)I:0") "pitfall.PitBoolFromInt#asInt(I)I"

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoolFromInt#asInt(I)I:0") "pitfall.PitBoolFromInt#nonZero(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoolFromInt#asInt(I)I") (achates_tv_active% "active:pitfall.PitBoolFromInt#asInt(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoolFromInt#nonZero(I)Z") (achates_tv_active% "active:pitfall.PitBoolFromInt#asInt(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#asInt(I)I:0") (achates_tv_active% "active:pitfall.PitBoolFromInt#asInt(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#asInt(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoolFromInt#asInt(I)I" (achates_tv_active% "active:pitfall.PitBoolFromInt#asInt(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoolFromInt#asInt(I)I" (achates_tv_active% "active:pitfall.PitBoolFromInt#asInt(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoolFromInt#asInt(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoolFromInt#asInt(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoolFromInt#asInt(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoolFromInt#nonZero(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#asInt(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#asInt(I)I:0") "pitfall.PitBoolFromInt#asInt(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#asInt(I)I:0") "pitfall.PitBoolFromInt#nonZero(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#asInt(I)I:0") (achates_tv_active% "active:pitfall.PitBoolFromInt#asInt(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#asInt(I)I:0") "pitfall.PitBoolFromInt#asInt(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoolFromInt#asInt(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoolFromInt#flagSum(I)I"

achates_tv_active_leaf "active:pitfall.PitBoolFromInt#flagSum(I)I:0" ["pitfall.PitBoolFromInt#flagSum(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoolFromInt#flagSum(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoolFromInt#flagSum(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoolFromInt#flagSum(I)I:0") "pitfall.PitBoolFromInt#flagSum(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoolFromInt#flagSum(I)I") (achates_tv_active% "active:pitfall.PitBoolFromInt#flagSum(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#flagSum(I)I:0") (achates_tv_active% "active:pitfall.PitBoolFromInt#flagSum(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#flagSum(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoolFromInt#flagSum(I)I" (achates_tv_active% "active:pitfall.PitBoolFromInt#flagSum(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoolFromInt#flagSum(I)I" (achates_tv_active% "active:pitfall.PitBoolFromInt#flagSum(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoolFromInt#flagSum(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoolFromInt#flagSum(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoolFromInt#flagSum(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#flagSum(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#flagSum(I)I:0") "pitfall.PitBoolFromInt#flagSum(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#flagSum(I)I:0") (achates_tv_active% "active:pitfall.PitBoolFromInt#flagSum(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#flagSum(I)I:0") "pitfall.PitBoolFromInt#flagSum(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoolFromInt#flagSum(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoolFromInt#lowBit(I)Z"

achates_tv_active_leaf "active:pitfall.PitBoolFromInt#lowBit(I)Z:0" ["pitfall.PitBoolFromInt#lowBit(I)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoolFromInt#lowBit(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoolFromInt#lowBit(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoolFromInt#lowBit(I)Z:0") "pitfall.PitBoolFromInt#lowBit(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoolFromInt#lowBit(I)Z") (achates_tv_active% "active:pitfall.PitBoolFromInt#lowBit(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#lowBit(I)Z:0") (achates_tv_active% "active:pitfall.PitBoolFromInt#lowBit(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#lowBit(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoolFromInt#lowBit(I)Z" (achates_tv_active% "active:pitfall.PitBoolFromInt#lowBit(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoolFromInt#lowBit(I)Z" (achates_tv_active% "active:pitfall.PitBoolFromInt#lowBit(I)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoolFromInt#lowBit(I)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoolFromInt#lowBit(I)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoolFromInt#lowBit(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#lowBit(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#lowBit(I)Z:0") "pitfall.PitBoolFromInt#lowBit(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#lowBit(I)Z:0") (achates_tv_active% "active:pitfall.PitBoolFromInt#lowBit(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#lowBit(I)Z:0") "pitfall.PitBoolFromInt#lowBit(I)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitBoolFromInt#lowBit(I)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoolFromInt#lowBitNe(I)Z"

achates_tv_active_leaf "active:pitfall.PitBoolFromInt#lowBitNe(I)Z:0" ["pitfall.PitBoolFromInt#lowBitNe(I)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoolFromInt#lowBitNe(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoolFromInt#lowBitNe(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoolFromInt#lowBitNe(I)Z:0") "pitfall.PitBoolFromInt#lowBitNe(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoolFromInt#lowBitNe(I)Z") (achates_tv_active% "active:pitfall.PitBoolFromInt#lowBitNe(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#lowBitNe(I)Z:0") (achates_tv_active% "active:pitfall.PitBoolFromInt#lowBitNe(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#lowBitNe(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoolFromInt#lowBitNe(I)Z" (achates_tv_active% "active:pitfall.PitBoolFromInt#lowBitNe(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoolFromInt#lowBitNe(I)Z" (achates_tv_active% "active:pitfall.PitBoolFromInt#lowBitNe(I)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoolFromInt#lowBitNe(I)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoolFromInt#lowBitNe(I)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoolFromInt#lowBitNe(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#lowBitNe(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#lowBitNe(I)Z:0") "pitfall.PitBoolFromInt#lowBitNe(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#lowBitNe(I)Z:0") (achates_tv_active% "active:pitfall.PitBoolFromInt#lowBitNe(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#lowBitNe(I)Z:0") "pitfall.PitBoolFromInt#lowBitNe(I)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitBoolFromInt#lowBitNe(I)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoolFromInt#nonZero(I)Z"

achates_tv_active_leaf "active:pitfall.PitBoolFromInt#nonZero(I)Z:0" ["pitfall.PitBoolFromInt#nonZero(I)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoolFromInt#nonZero(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoolFromInt#nonZero(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoolFromInt#nonZero(I)Z:0") "pitfall.PitBoolFromInt#nonZero(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoolFromInt#nonZero(I)Z") (achates_tv_active% "active:pitfall.PitBoolFromInt#nonZero(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#nonZero(I)Z:0") (achates_tv_active% "active:pitfall.PitBoolFromInt#nonZero(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#nonZero(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoolFromInt#nonZero(I)Z" (achates_tv_active% "active:pitfall.PitBoolFromInt#nonZero(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoolFromInt#nonZero(I)Z" (achates_tv_active% "active:pitfall.PitBoolFromInt#nonZero(I)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoolFromInt#nonZero(I)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoolFromInt#nonZero(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#nonZero(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#nonZero(I)Z:0") "pitfall.PitBoolFromInt#nonZero(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#nonZero(I)Z:0") (achates_tv_active% "active:pitfall.PitBoolFromInt#nonZero(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#nonZero(I)Z:0") "pitfall.PitBoolFromInt#nonZero(I)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitBoolFromInt#nonZero(I)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoolFromInt#oddAbs(I)Z"

achates_tv_active_leaf "active:pitfall.PitBoolFromInt#oddAbs(I)Z:0" ["pitfall.PitBoolFromInt#oddAbs(I)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoolFromInt#oddAbs(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoolFromInt#oddAbs(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoolFromInt#oddAbs(I)Z:0") "pitfall.PitBoolFromInt#oddAbs(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoolFromInt#oddAbs(I)Z") (achates_tv_active% "active:pitfall.PitBoolFromInt#oddAbs(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#oddAbs(I)Z:0") (achates_tv_active% "active:pitfall.PitBoolFromInt#oddAbs(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#oddAbs(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoolFromInt#oddAbs(I)Z" (achates_tv_active% "active:pitfall.PitBoolFromInt#oddAbs(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoolFromInt#oddAbs(I)Z" (achates_tv_active% "active:pitfall.PitBoolFromInt#oddAbs(I)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoolFromInt#oddAbs(I)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoolFromInt#oddAbs(I)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoolFromInt#oddAbs(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#oddAbs(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#oddAbs(I)Z:0") "pitfall.PitBoolFromInt#oddAbs(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#oddAbs(I)Z:0") (achates_tv_active% "active:pitfall.PitBoolFromInt#oddAbs(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#oddAbs(I)Z:0") "pitfall.PitBoolFromInt#oddAbs(I)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitBoolFromInt#oddAbs(I)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoolFromInt#oddByRem(I)Z"

achates_tv_active_leaf "active:pitfall.PitBoolFromInt#oddByRem(I)Z:0" ["pitfall.PitBoolFromInt#oddByRem(I)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoolFromInt#oddByRem(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoolFromInt#oddByRem(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoolFromInt#oddByRem(I)Z:0") "pitfall.PitBoolFromInt#oddByRem(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoolFromInt#oddByRem(I)Z") (achates_tv_active% "active:pitfall.PitBoolFromInt#oddByRem(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#oddByRem(I)Z:0") (achates_tv_active% "active:pitfall.PitBoolFromInt#oddByRem(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#oddByRem(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoolFromInt#oddByRem(I)Z" (achates_tv_active% "active:pitfall.PitBoolFromInt#oddByRem(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoolFromInt#oddByRem(I)Z" (achates_tv_active% "active:pitfall.PitBoolFromInt#oddByRem(I)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoolFromInt#oddByRem(I)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoolFromInt#oddByRem(I)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoolFromInt#oddByRem(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#oddByRem(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#oddByRem(I)Z:0") "pitfall.PitBoolFromInt#oddByRem(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#oddByRem(I)Z:0") (achates_tv_active% "active:pitfall.PitBoolFromInt#oddByRem(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#oddByRem(I)Z:0") "pitfall.PitBoolFromInt#oddByRem(I)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitBoolFromInt#oddByRem(I)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoolFromInt#truncated(J)Z"

achates_tv_active_leaf "active:pitfall.PitBoolFromInt#truncated(J)Z:0" ["pitfall.PitBoolFromInt#truncated(J)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoolFromInt#truncated(J)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoolFromInt#truncated(J)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoolFromInt#truncated(J)Z:0") "pitfall.PitBoolFromInt#truncated(J)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoolFromInt#truncated(J)Z") (achates_tv_active% "active:pitfall.PitBoolFromInt#truncated(J)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#truncated(J)Z:0") (achates_tv_active% "active:pitfall.PitBoolFromInt#truncated(J)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#truncated(J)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoolFromInt#truncated(J)Z" (achates_tv_active% "active:pitfall.PitBoolFromInt#truncated(J)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoolFromInt#truncated(J)Z" (achates_tv_active% "active:pitfall.PitBoolFromInt#truncated(J)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoolFromInt#truncated(J)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoolFromInt#truncated(J)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoolFromInt#truncated(J)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#truncated(J)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#truncated(J)Z:0") "pitfall.PitBoolFromInt#truncated(J)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#truncated(J)Z:0") (achates_tv_active% "active:pitfall.PitBoolFromInt#truncated(J)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#truncated(J)Z:0") "pitfall.PitBoolFromInt#truncated(J)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitBoolFromInt#truncated(J)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoolFromInt#wide(J)Z"

achates_tv_active_leaf "active:pitfall.PitBoolFromInt#wide(J)Z:0" ["pitfall.PitBoolFromInt#wide(J)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoolFromInt#wide(J)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoolFromInt#wide(J)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoolFromInt#wide(J)Z:0") "pitfall.PitBoolFromInt#wide(J)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoolFromInt#wide(J)Z") (achates_tv_active% "active:pitfall.PitBoolFromInt#wide(J)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#wide(J)Z:0") (achates_tv_active% "active:pitfall.PitBoolFromInt#wide(J)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#wide(J)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoolFromInt#wide(J)Z" (achates_tv_active% "active:pitfall.PitBoolFromInt#wide(J)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoolFromInt#wide(J)Z" (achates_tv_active% "active:pitfall.PitBoolFromInt#wide(J)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoolFromInt#wide(J)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoolFromInt#wide(J)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoolFromInt#wide(J)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#wide(J)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#wide(J)Z:0") "pitfall.PitBoolFromInt#wide(J)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#wide(J)Z:0") (achates_tv_active% "active:pitfall.PitBoolFromInt#wide(J)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoolFromInt#wide(J)Z:0") "pitfall.PitBoolFromInt#wide(J)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitBoolFromInt#wide(J)Z"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoolFromInt#anyShared(II)Z" _root_.pitfall.PitBoolFromInt.anyShared

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoolFromInt#asInt(I)I" _root_.pitfall.PitBoolFromInt.asInt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoolFromInt#flagSum(I)I" _root_.pitfall.PitBoolFromInt.flagSum

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoolFromInt#lowBit(I)Z" _root_.pitfall.PitBoolFromInt.lowBit

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoolFromInt#lowBitNe(I)Z" _root_.pitfall.PitBoolFromInt.lowBitNe

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoolFromInt#nonZero(I)Z" _root_.pitfall.PitBoolFromInt.nonZero

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoolFromInt#oddAbs(I)Z" _root_.pitfall.PitBoolFromInt.oddAbs

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoolFromInt#oddByRem(I)Z" _root_.pitfall.PitBoolFromInt.oddByRem

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoolFromInt#truncated(J)Z" _root_.pitfall.PitBoolFromInt.truncated

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoolFromInt#wide(J)Z" _root_.pitfall.PitBoolFromInt.wide

-- tv-method: "pitfall.PitBoolFromInt#anyShared(II)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iand,op.icmpeq,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitBoolFromInt.anyShared.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoolFromInt#anyShared(II)Z" _root_.pitfall.PitBoolFromInt.anyShared [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitBoolFromInt#nonZero(I)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitBoolFromInt.nonZero.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoolFromInt#nonZero(I)Z" _root_.pitfall.PitBoolFromInt.nonZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitBoolFromInt#asInt(I)I"
-- tv-kinds: call.static,cond.cmp,expr.const,expr.load,op.icmpeq,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitBoolFromInt.asInt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoolFromInt#asInt(I)I" _root_.pitfall.PitBoolFromInt.asInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitBoolFromInt#flagSum(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpeq,op.icmplt,op.icmpne,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitBoolFromInt.flagSum.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoolFromInt#flagSum(I)I" _root_.pitfall.PitBoolFromInt.flagSum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitBoolFromInt#lowBit(I)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iand,op.icmpne,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitBoolFromInt.lowBit.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoolFromInt#lowBit(I)Z" _root_.pitfall.PitBoolFromInt.lowBit [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitBoolFromInt#lowBitNe(I)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iand,op.icmpeq,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitBoolFromInt.lowBitNe.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoolFromInt#lowBitNe(I)Z" _root_.pitfall.PitBoolFromInt.lowBitNe [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitBoolFromInt#oddAbs(I)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpeq,op.irem,op.toBool,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitBoolFromInt.oddAbs.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoolFromInt#oddAbs(I)Z" _root_.pitfall.PitBoolFromInt.oddAbs [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitBoolFromInt#oddByRem(I)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpne,op.irem,op.toBool,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitBoolFromInt.oddByRem.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoolFromInt#oddByRem(I)Z" _root_.pitfall.PitBoolFromInt.oddByRem [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitBoolFromInt#truncated(J)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.l2i,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitBoolFromInt.truncated.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoolFromInt#truncated(J)Z" _root_.pitfall.PitBoolFromInt.truncated [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitBoolFromInt#wide(J)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpeq,op.lcmp,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitBoolFromInt.wide.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoolFromInt#wide(J)Z" _root_.pitfall.PitBoolFromInt.wide [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
