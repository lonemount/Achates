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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCast#const128()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCast#const200()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCast#const256()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCast#constFF()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCast#constMinus129()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCast#fromInt(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCast#fromIntRet(I)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCast#fromLong(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCast#roundTrips(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCast#signOfLowByte(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCast#widenAgain(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCast#const128()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCast#const200()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCast#const256()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCast#constFF()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCast#constMinus129()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCast#fromInt(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCast#fromIntRet(I)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCast#fromLong(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCast#roundTrips(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCast#signOfLowByte(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCast#widenAgain(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCast#const128()I"

achates_tv_active_leaf "active:pitfall.PitByteCast#const128()I:0" ["pitfall.PitByteCast#const128()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCast#const128()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCast#const128()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCast#const128()I:0") "pitfall.PitByteCast#const128()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCast#const128()I") (achates_tv_active% "active:pitfall.PitByteCast#const128()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#const128()I:0") (achates_tv_active% "active:pitfall.PitByteCast#const128()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#const128()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCast#const128()I" (achates_tv_active% "active:pitfall.PitByteCast#const128()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCast#const128()I" (achates_tv_active% "active:pitfall.PitByteCast#const128()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCast#const128()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCast#const128()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCast#const128()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#const128()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#const128()I:0") "pitfall.PitByteCast#const128()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#const128()I:0") (achates_tv_active% "active:pitfall.PitByteCast#const128()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#const128()I:0") "pitfall.PitByteCast#const128()I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCast#const128()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCast#const200()I"

achates_tv_active_leaf "active:pitfall.PitByteCast#const200()I:0" ["pitfall.PitByteCast#const200()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCast#const200()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCast#const200()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCast#const200()I:0") "pitfall.PitByteCast#const200()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCast#const200()I") (achates_tv_active% "active:pitfall.PitByteCast#const200()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#const200()I:0") (achates_tv_active% "active:pitfall.PitByteCast#const200()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#const200()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCast#const200()I" (achates_tv_active% "active:pitfall.PitByteCast#const200()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCast#const200()I" (achates_tv_active% "active:pitfall.PitByteCast#const200()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCast#const200()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCast#const200()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCast#const200()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#const200()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#const200()I:0") "pitfall.PitByteCast#const200()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#const200()I:0") (achates_tv_active% "active:pitfall.PitByteCast#const200()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#const200()I:0") "pitfall.PitByteCast#const200()I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCast#const200()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCast#const256()I"

achates_tv_active_leaf "active:pitfall.PitByteCast#const256()I:0" ["pitfall.PitByteCast#const256()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCast#const256()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCast#const256()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCast#const256()I:0") "pitfall.PitByteCast#const256()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCast#const256()I") (achates_tv_active% "active:pitfall.PitByteCast#const256()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#const256()I:0") (achates_tv_active% "active:pitfall.PitByteCast#const256()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#const256()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCast#const256()I" (achates_tv_active% "active:pitfall.PitByteCast#const256()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCast#const256()I" (achates_tv_active% "active:pitfall.PitByteCast#const256()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCast#const256()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCast#const256()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCast#const256()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#const256()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#const256()I:0") "pitfall.PitByteCast#const256()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#const256()I:0") (achates_tv_active% "active:pitfall.PitByteCast#const256()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#const256()I:0") "pitfall.PitByteCast#const256()I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCast#const256()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCast#constFF()I"

achates_tv_active_leaf "active:pitfall.PitByteCast#constFF()I:0" ["pitfall.PitByteCast#constFF()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCast#constFF()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCast#constFF()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCast#constFF()I:0") "pitfall.PitByteCast#constFF()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCast#constFF()I") (achates_tv_active% "active:pitfall.PitByteCast#constFF()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#constFF()I:0") (achates_tv_active% "active:pitfall.PitByteCast#constFF()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#constFF()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCast#constFF()I" (achates_tv_active% "active:pitfall.PitByteCast#constFF()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCast#constFF()I" (achates_tv_active% "active:pitfall.PitByteCast#constFF()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCast#constFF()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCast#constFF()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCast#constFF()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#constFF()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#constFF()I:0") "pitfall.PitByteCast#constFF()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#constFF()I:0") (achates_tv_active% "active:pitfall.PitByteCast#constFF()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#constFF()I:0") "pitfall.PitByteCast#constFF()I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCast#constFF()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCast#constMinus129()I"

achates_tv_active_leaf "active:pitfall.PitByteCast#constMinus129()I:0" ["pitfall.PitByteCast#constMinus129()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCast#constMinus129()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCast#constMinus129()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCast#constMinus129()I:0") "pitfall.PitByteCast#constMinus129()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCast#constMinus129()I") (achates_tv_active% "active:pitfall.PitByteCast#constMinus129()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#constMinus129()I:0") (achates_tv_active% "active:pitfall.PitByteCast#constMinus129()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#constMinus129()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCast#constMinus129()I" (achates_tv_active% "active:pitfall.PitByteCast#constMinus129()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCast#constMinus129()I" (achates_tv_active% "active:pitfall.PitByteCast#constMinus129()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCast#constMinus129()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCast#constMinus129()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCast#constMinus129()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#constMinus129()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#constMinus129()I:0") "pitfall.PitByteCast#constMinus129()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#constMinus129()I:0") (achates_tv_active% "active:pitfall.PitByteCast#constMinus129()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#constMinus129()I:0") "pitfall.PitByteCast#constMinus129()I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCast#constMinus129()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCast#fromInt(I)I"

achates_tv_active_leaf "active:pitfall.PitByteCast#fromInt(I)I:0" ["pitfall.PitByteCast#fromInt(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCast#fromInt(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCast#fromInt(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCast#fromInt(I)I:0") "pitfall.PitByteCast#fromInt(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCast#fromInt(I)I") (achates_tv_active% "active:pitfall.PitByteCast#fromInt(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#fromInt(I)I:0") (achates_tv_active% "active:pitfall.PitByteCast#fromInt(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#fromInt(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCast#fromInt(I)I" (achates_tv_active% "active:pitfall.PitByteCast#fromInt(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCast#fromInt(I)I" (achates_tv_active% "active:pitfall.PitByteCast#fromInt(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCast#fromInt(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCast#fromInt(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCast#fromInt(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#fromInt(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#fromInt(I)I:0") "pitfall.PitByteCast#fromInt(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#fromInt(I)I:0") (achates_tv_active% "active:pitfall.PitByteCast#fromInt(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#fromInt(I)I:0") "pitfall.PitByteCast#fromInt(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCast#fromInt(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCast#fromIntRet(I)B"

achates_tv_active_leaf "active:pitfall.PitByteCast#fromIntRet(I)B:0" ["pitfall.PitByteCast#fromIntRet(I)B"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCast#fromIntRet(I)B:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCast#fromIntRet(I)B:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCast#fromIntRet(I)B:0") "pitfall.PitByteCast#fromIntRet(I)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCast#fromIntRet(I)B") (achates_tv_active% "active:pitfall.PitByteCast#fromIntRet(I)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#fromIntRet(I)B:0") (achates_tv_active% "active:pitfall.PitByteCast#fromIntRet(I)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#fromIntRet(I)B:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCast#fromIntRet(I)B" (achates_tv_active% "active:pitfall.PitByteCast#fromIntRet(I)B:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCast#fromIntRet(I)B" (achates_tv_active% "active:pitfall.PitByteCast#fromIntRet(I)B:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCast#fromIntRet(I)B"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCast#fromIntRet(I)B"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCast#fromIntRet(I)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#fromIntRet(I)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#fromIntRet(I)B:0") "pitfall.PitByteCast#fromIntRet(I)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#fromIntRet(I)B:0") (achates_tv_active% "active:pitfall.PitByteCast#fromIntRet(I)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#fromIntRet(I)B:0") "pitfall.PitByteCast#fromIntRet(I)B"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCast#fromIntRet(I)B"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCast#fromLong(J)I"

achates_tv_active_leaf "active:pitfall.PitByteCast#fromLong(J)I:0" ["pitfall.PitByteCast#fromLong(J)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCast#fromLong(J)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCast#fromLong(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCast#fromLong(J)I:0") "pitfall.PitByteCast#fromLong(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCast#fromLong(J)I") (achates_tv_active% "active:pitfall.PitByteCast#fromLong(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#fromLong(J)I:0") (achates_tv_active% "active:pitfall.PitByteCast#fromLong(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#fromLong(J)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCast#fromLong(J)I" (achates_tv_active% "active:pitfall.PitByteCast#fromLong(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCast#fromLong(J)I" (achates_tv_active% "active:pitfall.PitByteCast#fromLong(J)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCast#fromLong(J)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCast#fromLong(J)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCast#fromLong(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#fromLong(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#fromLong(J)I:0") "pitfall.PitByteCast#fromLong(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#fromLong(J)I:0") (achates_tv_active% "active:pitfall.PitByteCast#fromLong(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#fromLong(J)I:0") "pitfall.PitByteCast#fromLong(J)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCast#fromLong(J)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCast#roundTrips(I)Z"

achates_tv_active_leaf "active:pitfall.PitByteCast#roundTrips(I)Z:0" ["pitfall.PitByteCast#roundTrips(I)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCast#roundTrips(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCast#roundTrips(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCast#roundTrips(I)Z:0") "pitfall.PitByteCast#roundTrips(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCast#roundTrips(I)Z") (achates_tv_active% "active:pitfall.PitByteCast#roundTrips(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#roundTrips(I)Z:0") (achates_tv_active% "active:pitfall.PitByteCast#roundTrips(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#roundTrips(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCast#roundTrips(I)Z" (achates_tv_active% "active:pitfall.PitByteCast#roundTrips(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCast#roundTrips(I)Z" (achates_tv_active% "active:pitfall.PitByteCast#roundTrips(I)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCast#roundTrips(I)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCast#roundTrips(I)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCast#roundTrips(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#roundTrips(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#roundTrips(I)Z:0") "pitfall.PitByteCast#roundTrips(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#roundTrips(I)Z:0") (achates_tv_active% "active:pitfall.PitByteCast#roundTrips(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#roundTrips(I)Z:0") "pitfall.PitByteCast#roundTrips(I)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCast#roundTrips(I)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCast#signOfLowByte(I)I"

achates_tv_active_leaf "active:pitfall.PitByteCast#signOfLowByte(I)I:0" ["pitfall.PitByteCast#signOfLowByte(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCast#signOfLowByte(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCast#signOfLowByte(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCast#signOfLowByte(I)I:0") "pitfall.PitByteCast#signOfLowByte(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCast#signOfLowByte(I)I") (achates_tv_active% "active:pitfall.PitByteCast#signOfLowByte(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#signOfLowByte(I)I:0") (achates_tv_active% "active:pitfall.PitByteCast#signOfLowByte(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#signOfLowByte(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCast#signOfLowByte(I)I" (achates_tv_active% "active:pitfall.PitByteCast#signOfLowByte(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCast#signOfLowByte(I)I" (achates_tv_active% "active:pitfall.PitByteCast#signOfLowByte(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCast#signOfLowByte(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCast#signOfLowByte(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCast#signOfLowByte(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#signOfLowByte(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#signOfLowByte(I)I:0") "pitfall.PitByteCast#signOfLowByte(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#signOfLowByte(I)I:0") (achates_tv_active% "active:pitfall.PitByteCast#signOfLowByte(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#signOfLowByte(I)I:0") "pitfall.PitByteCast#signOfLowByte(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCast#signOfLowByte(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCast#widenAgain(I)I"

achates_tv_active_leaf "active:pitfall.PitByteCast#widenAgain(I)I:0" ["pitfall.PitByteCast#widenAgain(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCast#widenAgain(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCast#widenAgain(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCast#widenAgain(I)I:0") "pitfall.PitByteCast#widenAgain(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCast#widenAgain(I)I") (achates_tv_active% "active:pitfall.PitByteCast#widenAgain(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#widenAgain(I)I:0") (achates_tv_active% "active:pitfall.PitByteCast#widenAgain(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#widenAgain(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCast#widenAgain(I)I" (achates_tv_active% "active:pitfall.PitByteCast#widenAgain(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCast#widenAgain(I)I" (achates_tv_active% "active:pitfall.PitByteCast#widenAgain(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCast#widenAgain(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCast#widenAgain(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCast#widenAgain(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#widenAgain(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#widenAgain(I)I:0") "pitfall.PitByteCast#widenAgain(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#widenAgain(I)I:0") (achates_tv_active% "active:pitfall.PitByteCast#widenAgain(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCast#widenAgain(I)I:0") "pitfall.PitByteCast#widenAgain(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCast#widenAgain(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCast#const128()I" _root_.pitfall.PitByteCast.const128

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCast#const200()I" _root_.pitfall.PitByteCast.const200

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCast#const256()I" _root_.pitfall.PitByteCast.const256

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCast#constFF()I" _root_.pitfall.PitByteCast.constFF

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCast#constMinus129()I" _root_.pitfall.PitByteCast.constMinus129

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCast#fromInt(I)I" _root_.pitfall.PitByteCast.fromInt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCast#fromIntRet(I)B" _root_.pitfall.PitByteCast.fromIntRet

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCast#fromLong(J)I" _root_.pitfall.PitByteCast.fromLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCast#roundTrips(I)Z" _root_.pitfall.PitByteCast.roundTrips

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCast#signOfLowByte(I)I" _root_.pitfall.PitByteCast.signOfLowByte

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCast#widenAgain(I)I" _root_.pitfall.PitByteCast.widenAgain

-- tv-method: "pitfall.PitByteCast#const128()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitByteCast.const128.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCast#const128()I" _root_.pitfall.PitByteCast.const128 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCast#const200()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitByteCast.const200.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCast#const200()I" _root_.pitfall.PitByteCast.const200 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCast#const256()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitByteCast.const256.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCast#const256()I" _root_.pitfall.PitByteCast.const256 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCast#constFF()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitByteCast.constFF.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCast#constFF()I" _root_.pitfall.PitByteCast.constFF [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCast#constMinus129()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitByteCast.constMinus129.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCast#constMinus129()I" _root_.pitfall.PitByteCast.constMinus129 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCast#fromInt(I)I"
-- tv-kinds: expr.conv,expr.load,op.i2b,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitByteCast.fromInt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCast#fromInt(I)I" _root_.pitfall.PitByteCast.fromInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCast#fromIntRet(I)B"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.toByte,place.local,stmt.return,type.B,type.I
-- tv-covered: yes
theorem pitfall.PitByteCast.fromIntRet.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCast#fromIntRet(I)B" _root_.pitfall.PitByteCast.fromIntRet [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCast#fromLong(J)I"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.l2i,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitByteCast.fromLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCast#fromLong(J)I" _root_.pitfall.PitByteCast.fromLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCast#roundTrips(I)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.i2b,op.icmpne,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitByteCast.roundTrips.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCast#roundTrips(I)Z" _root_.pitfall.PitByteCast.roundTrips [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCast#signOfLowByte(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.i2b,op.icmpge,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitByteCast.signOfLowByte.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCast#signOfLowByte(I)I" _root_.pitfall.PitByteCast.signOfLowByte [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCast#widenAgain(I)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitByteCast.widenAgain.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCast#widenAgain(I)I" _root_.pitfall.PitByteCast.widenAgain [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
