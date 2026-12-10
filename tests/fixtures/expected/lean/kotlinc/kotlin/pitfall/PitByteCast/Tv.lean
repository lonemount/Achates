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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCastKt#const128()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCastKt#const200()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCastKt#const256()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCastKt#constFF()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCastKt#constMinus129()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCastKt#fromInt(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCastKt#fromIntRet(I)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCastKt#fromLong(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCastKt#roundTrips(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCastKt#signOfLowByte(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCastKt#widenAgain(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCastKt#const128()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCastKt#const200()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCastKt#const256()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCastKt#constFF()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCastKt#constMinus129()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCastKt#fromInt(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCastKt#fromIntRet(I)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCastKt#fromLong(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCastKt#roundTrips(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCastKt#signOfLowByte(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCastKt#widenAgain(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCastKt#const128()I"

achates_tv_active_leaf "active:pitfall.PitByteCastKt#const128()I:0" ["pitfall.PitByteCastKt#const128()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCastKt#const128()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCastKt#const128()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCastKt#const128()I:0") "pitfall.PitByteCastKt#const128()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCastKt#const128()I") (achates_tv_active% "active:pitfall.PitByteCastKt#const128()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#const128()I:0") (achates_tv_active% "active:pitfall.PitByteCastKt#const128()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#const128()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCastKt#const128()I" (achates_tv_active% "active:pitfall.PitByteCastKt#const128()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCastKt#const128()I" (achates_tv_active% "active:pitfall.PitByteCastKt#const128()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCastKt#const128()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCastKt#const128()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCastKt#const128()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#const128()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#const128()I:0") "pitfall.PitByteCastKt#const128()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#const128()I:0") (achates_tv_active% "active:pitfall.PitByteCastKt#const128()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#const128()I:0") "pitfall.PitByteCastKt#const128()I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCastKt#const128()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCastKt#const200()I"

achates_tv_active_leaf "active:pitfall.PitByteCastKt#const200()I:0" ["pitfall.PitByteCastKt#const200()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCastKt#const200()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCastKt#const200()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCastKt#const200()I:0") "pitfall.PitByteCastKt#const200()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCastKt#const200()I") (achates_tv_active% "active:pitfall.PitByteCastKt#const200()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#const200()I:0") (achates_tv_active% "active:pitfall.PitByteCastKt#const200()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#const200()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCastKt#const200()I" (achates_tv_active% "active:pitfall.PitByteCastKt#const200()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCastKt#const200()I" (achates_tv_active% "active:pitfall.PitByteCastKt#const200()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCastKt#const200()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCastKt#const200()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCastKt#const200()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#const200()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#const200()I:0") "pitfall.PitByteCastKt#const200()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#const200()I:0") (achates_tv_active% "active:pitfall.PitByteCastKt#const200()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#const200()I:0") "pitfall.PitByteCastKt#const200()I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCastKt#const200()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCastKt#const256()I"

achates_tv_active_leaf "active:pitfall.PitByteCastKt#const256()I:0" ["pitfall.PitByteCastKt#const256()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCastKt#const256()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCastKt#const256()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCastKt#const256()I:0") "pitfall.PitByteCastKt#const256()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCastKt#const256()I") (achates_tv_active% "active:pitfall.PitByteCastKt#const256()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#const256()I:0") (achates_tv_active% "active:pitfall.PitByteCastKt#const256()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#const256()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCastKt#const256()I" (achates_tv_active% "active:pitfall.PitByteCastKt#const256()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCastKt#const256()I" (achates_tv_active% "active:pitfall.PitByteCastKt#const256()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCastKt#const256()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCastKt#const256()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCastKt#const256()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#const256()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#const256()I:0") "pitfall.PitByteCastKt#const256()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#const256()I:0") (achates_tv_active% "active:pitfall.PitByteCastKt#const256()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#const256()I:0") "pitfall.PitByteCastKt#const256()I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCastKt#const256()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCastKt#constFF()I"

achates_tv_active_leaf "active:pitfall.PitByteCastKt#constFF()I:0" ["pitfall.PitByteCastKt#constFF()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCastKt#constFF()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCastKt#constFF()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCastKt#constFF()I:0") "pitfall.PitByteCastKt#constFF()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCastKt#constFF()I") (achates_tv_active% "active:pitfall.PitByteCastKt#constFF()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#constFF()I:0") (achates_tv_active% "active:pitfall.PitByteCastKt#constFF()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#constFF()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCastKt#constFF()I" (achates_tv_active% "active:pitfall.PitByteCastKt#constFF()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCastKt#constFF()I" (achates_tv_active% "active:pitfall.PitByteCastKt#constFF()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCastKt#constFF()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCastKt#constFF()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCastKt#constFF()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#constFF()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#constFF()I:0") "pitfall.PitByteCastKt#constFF()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#constFF()I:0") (achates_tv_active% "active:pitfall.PitByteCastKt#constFF()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#constFF()I:0") "pitfall.PitByteCastKt#constFF()I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCastKt#constFF()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCastKt#constMinus129()I"

achates_tv_active_leaf "active:pitfall.PitByteCastKt#constMinus129()I:0" ["pitfall.PitByteCastKt#constMinus129()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCastKt#constMinus129()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCastKt#constMinus129()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCastKt#constMinus129()I:0") "pitfall.PitByteCastKt#constMinus129()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCastKt#constMinus129()I") (achates_tv_active% "active:pitfall.PitByteCastKt#constMinus129()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#constMinus129()I:0") (achates_tv_active% "active:pitfall.PitByteCastKt#constMinus129()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#constMinus129()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCastKt#constMinus129()I" (achates_tv_active% "active:pitfall.PitByteCastKt#constMinus129()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCastKt#constMinus129()I" (achates_tv_active% "active:pitfall.PitByteCastKt#constMinus129()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCastKt#constMinus129()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCastKt#constMinus129()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCastKt#constMinus129()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#constMinus129()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#constMinus129()I:0") "pitfall.PitByteCastKt#constMinus129()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#constMinus129()I:0") (achates_tv_active% "active:pitfall.PitByteCastKt#constMinus129()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#constMinus129()I:0") "pitfall.PitByteCastKt#constMinus129()I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCastKt#constMinus129()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCastKt#fromInt(I)I"

achates_tv_active_leaf "active:pitfall.PitByteCastKt#fromInt(I)I:0" ["pitfall.PitByteCastKt#fromInt(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCastKt#fromInt(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCastKt#fromInt(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCastKt#fromInt(I)I:0") "pitfall.PitByteCastKt#fromInt(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCastKt#fromInt(I)I") (achates_tv_active% "active:pitfall.PitByteCastKt#fromInt(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#fromInt(I)I:0") (achates_tv_active% "active:pitfall.PitByteCastKt#fromInt(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#fromInt(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCastKt#fromInt(I)I" (achates_tv_active% "active:pitfall.PitByteCastKt#fromInt(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCastKt#fromInt(I)I" (achates_tv_active% "active:pitfall.PitByteCastKt#fromInt(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCastKt#fromInt(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCastKt#fromInt(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCastKt#fromInt(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#fromInt(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#fromInt(I)I:0") "pitfall.PitByteCastKt#fromInt(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#fromInt(I)I:0") (achates_tv_active% "active:pitfall.PitByteCastKt#fromInt(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#fromInt(I)I:0") "pitfall.PitByteCastKt#fromInt(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCastKt#fromInt(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCastKt#fromIntRet(I)B"

achates_tv_active_leaf "active:pitfall.PitByteCastKt#fromIntRet(I)B:0" ["pitfall.PitByteCastKt#fromIntRet(I)B"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCastKt#fromIntRet(I)B:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCastKt#fromIntRet(I)B:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCastKt#fromIntRet(I)B:0") "pitfall.PitByteCastKt#fromIntRet(I)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCastKt#fromIntRet(I)B") (achates_tv_active% "active:pitfall.PitByteCastKt#fromIntRet(I)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#fromIntRet(I)B:0") (achates_tv_active% "active:pitfall.PitByteCastKt#fromIntRet(I)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#fromIntRet(I)B:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCastKt#fromIntRet(I)B" (achates_tv_active% "active:pitfall.PitByteCastKt#fromIntRet(I)B:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCastKt#fromIntRet(I)B" (achates_tv_active% "active:pitfall.PitByteCastKt#fromIntRet(I)B:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCastKt#fromIntRet(I)B"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCastKt#fromIntRet(I)B"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCastKt#fromIntRet(I)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#fromIntRet(I)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#fromIntRet(I)B:0") "pitfall.PitByteCastKt#fromIntRet(I)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#fromIntRet(I)B:0") (achates_tv_active% "active:pitfall.PitByteCastKt#fromIntRet(I)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#fromIntRet(I)B:0") "pitfall.PitByteCastKt#fromIntRet(I)B"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCastKt#fromIntRet(I)B"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCastKt#fromLong(J)I"

achates_tv_active_leaf "active:pitfall.PitByteCastKt#fromLong(J)I:0" ["pitfall.PitByteCastKt#fromLong(J)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCastKt#fromLong(J)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCastKt#fromLong(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCastKt#fromLong(J)I:0") "pitfall.PitByteCastKt#fromLong(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCastKt#fromLong(J)I") (achates_tv_active% "active:pitfall.PitByteCastKt#fromLong(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#fromLong(J)I:0") (achates_tv_active% "active:pitfall.PitByteCastKt#fromLong(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#fromLong(J)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCastKt#fromLong(J)I" (achates_tv_active% "active:pitfall.PitByteCastKt#fromLong(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCastKt#fromLong(J)I" (achates_tv_active% "active:pitfall.PitByteCastKt#fromLong(J)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCastKt#fromLong(J)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCastKt#fromLong(J)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCastKt#fromLong(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#fromLong(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#fromLong(J)I:0") "pitfall.PitByteCastKt#fromLong(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#fromLong(J)I:0") (achates_tv_active% "active:pitfall.PitByteCastKt#fromLong(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#fromLong(J)I:0") "pitfall.PitByteCastKt#fromLong(J)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCastKt#fromLong(J)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCastKt#roundTrips(I)Z"

achates_tv_active_leaf "active:pitfall.PitByteCastKt#roundTrips(I)Z:0" ["pitfall.PitByteCastKt#roundTrips(I)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCastKt#roundTrips(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCastKt#roundTrips(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCastKt#roundTrips(I)Z:0") "pitfall.PitByteCastKt#roundTrips(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCastKt#roundTrips(I)Z") (achates_tv_active% "active:pitfall.PitByteCastKt#roundTrips(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#roundTrips(I)Z:0") (achates_tv_active% "active:pitfall.PitByteCastKt#roundTrips(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#roundTrips(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCastKt#roundTrips(I)Z" (achates_tv_active% "active:pitfall.PitByteCastKt#roundTrips(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCastKt#roundTrips(I)Z" (achates_tv_active% "active:pitfall.PitByteCastKt#roundTrips(I)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCastKt#roundTrips(I)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCastKt#roundTrips(I)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCastKt#roundTrips(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#roundTrips(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#roundTrips(I)Z:0") "pitfall.PitByteCastKt#roundTrips(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#roundTrips(I)Z:0") (achates_tv_active% "active:pitfall.PitByteCastKt#roundTrips(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#roundTrips(I)Z:0") "pitfall.PitByteCastKt#roundTrips(I)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCastKt#roundTrips(I)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCastKt#signOfLowByte(I)I"

achates_tv_active_leaf "active:pitfall.PitByteCastKt#signOfLowByte(I)I:0" ["pitfall.PitByteCastKt#signOfLowByte(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCastKt#signOfLowByte(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCastKt#signOfLowByte(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCastKt#signOfLowByte(I)I:0") "pitfall.PitByteCastKt#signOfLowByte(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCastKt#signOfLowByte(I)I") (achates_tv_active% "active:pitfall.PitByteCastKt#signOfLowByte(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#signOfLowByte(I)I:0") (achates_tv_active% "active:pitfall.PitByteCastKt#signOfLowByte(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#signOfLowByte(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCastKt#signOfLowByte(I)I" (achates_tv_active% "active:pitfall.PitByteCastKt#signOfLowByte(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCastKt#signOfLowByte(I)I" (achates_tv_active% "active:pitfall.PitByteCastKt#signOfLowByte(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCastKt#signOfLowByte(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCastKt#signOfLowByte(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCastKt#signOfLowByte(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#signOfLowByte(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#signOfLowByte(I)I:0") "pitfall.PitByteCastKt#signOfLowByte(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#signOfLowByte(I)I:0") (achates_tv_active% "active:pitfall.PitByteCastKt#signOfLowByte(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#signOfLowByte(I)I:0") "pitfall.PitByteCastKt#signOfLowByte(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCastKt#signOfLowByte(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCastKt#widenAgain(I)I"

achates_tv_active_leaf "active:pitfall.PitByteCastKt#widenAgain(I)I:0" ["pitfall.PitByteCastKt#widenAgain(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCastKt#widenAgain(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCastKt#widenAgain(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCastKt#widenAgain(I)I:0") "pitfall.PitByteCastKt#widenAgain(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCastKt#widenAgain(I)I") (achates_tv_active% "active:pitfall.PitByteCastKt#widenAgain(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#widenAgain(I)I:0") (achates_tv_active% "active:pitfall.PitByteCastKt#widenAgain(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#widenAgain(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCastKt#widenAgain(I)I" (achates_tv_active% "active:pitfall.PitByteCastKt#widenAgain(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCastKt#widenAgain(I)I" (achates_tv_active% "active:pitfall.PitByteCastKt#widenAgain(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCastKt#widenAgain(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCastKt#widenAgain(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCastKt#widenAgain(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#widenAgain(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#widenAgain(I)I:0") "pitfall.PitByteCastKt#widenAgain(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#widenAgain(I)I:0") (achates_tv_active% "active:pitfall.PitByteCastKt#widenAgain(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCastKt#widenAgain(I)I:0") "pitfall.PitByteCastKt#widenAgain(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCastKt#widenAgain(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCastKt#const128()I" _root_.pitfall.PitByteCastKt.const128

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCastKt#const200()I" _root_.pitfall.PitByteCastKt.const200

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCastKt#const256()I" _root_.pitfall.PitByteCastKt.const256

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCastKt#constFF()I" _root_.pitfall.PitByteCastKt.constFF

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCastKt#constMinus129()I" _root_.pitfall.PitByteCastKt.constMinus129

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCastKt#fromInt(I)I" _root_.pitfall.PitByteCastKt.fromInt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCastKt#fromIntRet(I)B" _root_.pitfall.PitByteCastKt.fromIntRet

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCastKt#fromLong(J)I" _root_.pitfall.PitByteCastKt.fromLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCastKt#roundTrips(I)Z" _root_.pitfall.PitByteCastKt.roundTrips

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCastKt#signOfLowByte(I)I" _root_.pitfall.PitByteCastKt.signOfLowByte

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCastKt#widenAgain(I)I" _root_.pitfall.PitByteCastKt.widenAgain

-- tv-method: "pitfall.PitByteCastKt#const128()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitByteCastKt.const128.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCastKt#const128()I" _root_.pitfall.PitByteCastKt.const128 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCastKt#const200()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitByteCastKt.const200.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCastKt#const200()I" _root_.pitfall.PitByteCastKt.const200 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCastKt#const256()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitByteCastKt.const256.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCastKt#const256()I" _root_.pitfall.PitByteCastKt.const256 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCastKt#constFF()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitByteCastKt.constFF.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCastKt#constFF()I" _root_.pitfall.PitByteCastKt.constFF [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCastKt#constMinus129()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitByteCastKt.constMinus129.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCastKt#constMinus129()I" _root_.pitfall.PitByteCastKt.constMinus129 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCastKt#fromInt(I)I"
-- tv-kinds: expr.conv,expr.load,op.i2b,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitByteCastKt.fromInt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCastKt#fromInt(I)I" _root_.pitfall.PitByteCastKt.fromInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCastKt#fromIntRet(I)B"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.toByte,place.local,stmt.return,type.B,type.I
-- tv-covered: yes
theorem pitfall.PitByteCastKt.fromIntRet.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCastKt#fromIntRet(I)B" _root_.pitfall.PitByteCastKt.fromIntRet [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCastKt#fromLong(J)I"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.l2i,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitByteCastKt.fromLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCastKt#fromLong(J)I" _root_.pitfall.PitByteCastKt.fromLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCastKt#roundTrips(I)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.i2b,op.icmpne,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitByteCastKt.roundTrips.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCastKt#roundTrips(I)Z" _root_.pitfall.PitByteCastKt.roundTrips [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCastKt#signOfLowByte(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.i2b,op.icmpge,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitByteCastKt.signOfLowByte.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCastKt#signOfLowByte(I)I" _root_.pitfall.PitByteCastKt.signOfLowByte [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCastKt#widenAgain(I)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitByteCastKt.widenAgain.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCastKt#widenAgain(I)I" _root_.pitfall.PitByteCastKt.widenAgain [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
