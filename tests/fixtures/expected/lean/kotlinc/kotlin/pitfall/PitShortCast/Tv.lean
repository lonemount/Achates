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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCastKt#const32768()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCastKt#const40000()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCastKt#const65536()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCastKt#constFFFF()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCastKt#fromByte(B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCastKt#fromChar(C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCastKt#fromInt(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCastKt#fromIntRet(I)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCastKt#fromLong(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCastKt#product(SS)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCastKt#productWide(SS)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCastKt#roundTrips(I)Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCastKt#const32768()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCastKt#const40000()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCastKt#const65536()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCastKt#constFFFF()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCastKt#fromByte(B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCastKt#fromChar(C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCastKt#fromInt(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCastKt#fromIntRet(I)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCastKt#fromLong(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCastKt#product(SS)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCastKt#productWide(SS)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCastKt#roundTrips(I)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCastKt#const32768()I"

achates_tv_active_leaf "active:pitfall.PitShortCastKt#const32768()I:0" ["pitfall.PitShortCastKt#const32768()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCastKt#const32768()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCastKt#const32768()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCastKt#const32768()I:0") "pitfall.PitShortCastKt#const32768()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCastKt#const32768()I") (achates_tv_active% "active:pitfall.PitShortCastKt#const32768()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#const32768()I:0") (achates_tv_active% "active:pitfall.PitShortCastKt#const32768()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#const32768()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCastKt#const32768()I" (achates_tv_active% "active:pitfall.PitShortCastKt#const32768()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCastKt#const32768()I" (achates_tv_active% "active:pitfall.PitShortCastKt#const32768()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCastKt#const32768()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCastKt#const32768()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCastKt#const32768()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#const32768()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#const32768()I:0") "pitfall.PitShortCastKt#const32768()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#const32768()I:0") (achates_tv_active% "active:pitfall.PitShortCastKt#const32768()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#const32768()I:0") "pitfall.PitShortCastKt#const32768()I"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCastKt#const32768()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCastKt#const40000()I"

achates_tv_active_leaf "active:pitfall.PitShortCastKt#const40000()I:0" ["pitfall.PitShortCastKt#const40000()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCastKt#const40000()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCastKt#const40000()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCastKt#const40000()I:0") "pitfall.PitShortCastKt#const40000()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCastKt#const40000()I") (achates_tv_active% "active:pitfall.PitShortCastKt#const40000()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#const40000()I:0") (achates_tv_active% "active:pitfall.PitShortCastKt#const40000()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#const40000()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCastKt#const40000()I" (achates_tv_active% "active:pitfall.PitShortCastKt#const40000()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCastKt#const40000()I" (achates_tv_active% "active:pitfall.PitShortCastKt#const40000()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCastKt#const40000()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCastKt#const40000()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCastKt#const40000()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#const40000()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#const40000()I:0") "pitfall.PitShortCastKt#const40000()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#const40000()I:0") (achates_tv_active% "active:pitfall.PitShortCastKt#const40000()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#const40000()I:0") "pitfall.PitShortCastKt#const40000()I"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCastKt#const40000()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCastKt#const65536()I"

achates_tv_active_leaf "active:pitfall.PitShortCastKt#const65536()I:0" ["pitfall.PitShortCastKt#const65536()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCastKt#const65536()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCastKt#const65536()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCastKt#const65536()I:0") "pitfall.PitShortCastKt#const65536()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCastKt#const65536()I") (achates_tv_active% "active:pitfall.PitShortCastKt#const65536()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#const65536()I:0") (achates_tv_active% "active:pitfall.PitShortCastKt#const65536()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#const65536()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCastKt#const65536()I" (achates_tv_active% "active:pitfall.PitShortCastKt#const65536()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCastKt#const65536()I" (achates_tv_active% "active:pitfall.PitShortCastKt#const65536()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCastKt#const65536()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCastKt#const65536()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCastKt#const65536()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#const65536()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#const65536()I:0") "pitfall.PitShortCastKt#const65536()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#const65536()I:0") (achates_tv_active% "active:pitfall.PitShortCastKt#const65536()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#const65536()I:0") "pitfall.PitShortCastKt#const65536()I"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCastKt#const65536()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCastKt#constFFFF()I"

achates_tv_active_leaf "active:pitfall.PitShortCastKt#constFFFF()I:0" ["pitfall.PitShortCastKt#constFFFF()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCastKt#constFFFF()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCastKt#constFFFF()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCastKt#constFFFF()I:0") "pitfall.PitShortCastKt#constFFFF()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCastKt#constFFFF()I") (achates_tv_active% "active:pitfall.PitShortCastKt#constFFFF()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#constFFFF()I:0") (achates_tv_active% "active:pitfall.PitShortCastKt#constFFFF()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#constFFFF()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCastKt#constFFFF()I" (achates_tv_active% "active:pitfall.PitShortCastKt#constFFFF()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCastKt#constFFFF()I" (achates_tv_active% "active:pitfall.PitShortCastKt#constFFFF()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCastKt#constFFFF()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCastKt#constFFFF()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCastKt#constFFFF()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#constFFFF()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#constFFFF()I:0") "pitfall.PitShortCastKt#constFFFF()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#constFFFF()I:0") (achates_tv_active% "active:pitfall.PitShortCastKt#constFFFF()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#constFFFF()I:0") "pitfall.PitShortCastKt#constFFFF()I"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCastKt#constFFFF()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCastKt#fromByte(B)I"

achates_tv_active_leaf "active:pitfall.PitShortCastKt#fromByte(B)I:0" ["pitfall.PitShortCastKt#fromByte(B)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCastKt#fromByte(B)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCastKt#fromByte(B)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCastKt#fromByte(B)I:0") "pitfall.PitShortCastKt#fromByte(B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCastKt#fromByte(B)I") (achates_tv_active% "active:pitfall.PitShortCastKt#fromByte(B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#fromByte(B)I:0") (achates_tv_active% "active:pitfall.PitShortCastKt#fromByte(B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#fromByte(B)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCastKt#fromByte(B)I" (achates_tv_active% "active:pitfall.PitShortCastKt#fromByte(B)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCastKt#fromByte(B)I" (achates_tv_active% "active:pitfall.PitShortCastKt#fromByte(B)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCastKt#fromByte(B)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCastKt#fromByte(B)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCastKt#fromByte(B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#fromByte(B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#fromByte(B)I:0") "pitfall.PitShortCastKt#fromByte(B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#fromByte(B)I:0") (achates_tv_active% "active:pitfall.PitShortCastKt#fromByte(B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#fromByte(B)I:0") "pitfall.PitShortCastKt#fromByte(B)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCastKt#fromByte(B)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCastKt#fromChar(C)I"

achates_tv_active_leaf "active:pitfall.PitShortCastKt#fromChar(C)I:0" ["pitfall.PitShortCastKt#fromChar(C)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCastKt#fromChar(C)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCastKt#fromChar(C)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCastKt#fromChar(C)I:0") "pitfall.PitShortCastKt#fromChar(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCastKt#fromChar(C)I") (achates_tv_active% "active:pitfall.PitShortCastKt#fromChar(C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#fromChar(C)I:0") (achates_tv_active% "active:pitfall.PitShortCastKt#fromChar(C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#fromChar(C)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCastKt#fromChar(C)I" (achates_tv_active% "active:pitfall.PitShortCastKt#fromChar(C)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCastKt#fromChar(C)I" (achates_tv_active% "active:pitfall.PitShortCastKt#fromChar(C)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCastKt#fromChar(C)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCastKt#fromChar(C)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCastKt#fromChar(C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#fromChar(C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#fromChar(C)I:0") "pitfall.PitShortCastKt#fromChar(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#fromChar(C)I:0") (achates_tv_active% "active:pitfall.PitShortCastKt#fromChar(C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#fromChar(C)I:0") "pitfall.PitShortCastKt#fromChar(C)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCastKt#fromChar(C)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCastKt#fromInt(I)I"

achates_tv_active_leaf "active:pitfall.PitShortCastKt#fromInt(I)I:0" ["pitfall.PitShortCastKt#fromInt(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCastKt#fromInt(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCastKt#fromInt(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCastKt#fromInt(I)I:0") "pitfall.PitShortCastKt#fromInt(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCastKt#fromInt(I)I") (achates_tv_active% "active:pitfall.PitShortCastKt#fromInt(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#fromInt(I)I:0") (achates_tv_active% "active:pitfall.PitShortCastKt#fromInt(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#fromInt(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCastKt#fromInt(I)I" (achates_tv_active% "active:pitfall.PitShortCastKt#fromInt(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCastKt#fromInt(I)I" (achates_tv_active% "active:pitfall.PitShortCastKt#fromInt(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCastKt#fromInt(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCastKt#fromInt(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCastKt#fromInt(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#fromInt(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#fromInt(I)I:0") "pitfall.PitShortCastKt#fromInt(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#fromInt(I)I:0") (achates_tv_active% "active:pitfall.PitShortCastKt#fromInt(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#fromInt(I)I:0") "pitfall.PitShortCastKt#fromInt(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCastKt#fromInt(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCastKt#fromIntRet(I)S"

achates_tv_active_leaf "active:pitfall.PitShortCastKt#fromIntRet(I)S:0" ["pitfall.PitShortCastKt#fromIntRet(I)S"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCastKt#fromIntRet(I)S:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCastKt#fromIntRet(I)S:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCastKt#fromIntRet(I)S:0") "pitfall.PitShortCastKt#fromIntRet(I)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCastKt#fromIntRet(I)S") (achates_tv_active% "active:pitfall.PitShortCastKt#fromIntRet(I)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#fromIntRet(I)S:0") (achates_tv_active% "active:pitfall.PitShortCastKt#fromIntRet(I)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#fromIntRet(I)S:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCastKt#fromIntRet(I)S" (achates_tv_active% "active:pitfall.PitShortCastKt#fromIntRet(I)S:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCastKt#fromIntRet(I)S" (achates_tv_active% "active:pitfall.PitShortCastKt#fromIntRet(I)S:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCastKt#fromIntRet(I)S"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCastKt#fromIntRet(I)S"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCastKt#fromIntRet(I)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#fromIntRet(I)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#fromIntRet(I)S:0") "pitfall.PitShortCastKt#fromIntRet(I)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#fromIntRet(I)S:0") (achates_tv_active% "active:pitfall.PitShortCastKt#fromIntRet(I)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#fromIntRet(I)S:0") "pitfall.PitShortCastKt#fromIntRet(I)S"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCastKt#fromIntRet(I)S"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCastKt#fromLong(J)I"

achates_tv_active_leaf "active:pitfall.PitShortCastKt#fromLong(J)I:0" ["pitfall.PitShortCastKt#fromLong(J)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCastKt#fromLong(J)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCastKt#fromLong(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCastKt#fromLong(J)I:0") "pitfall.PitShortCastKt#fromLong(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCastKt#fromLong(J)I") (achates_tv_active% "active:pitfall.PitShortCastKt#fromLong(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#fromLong(J)I:0") (achates_tv_active% "active:pitfall.PitShortCastKt#fromLong(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#fromLong(J)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCastKt#fromLong(J)I" (achates_tv_active% "active:pitfall.PitShortCastKt#fromLong(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCastKt#fromLong(J)I" (achates_tv_active% "active:pitfall.PitShortCastKt#fromLong(J)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCastKt#fromLong(J)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCastKt#fromLong(J)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCastKt#fromLong(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#fromLong(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#fromLong(J)I:0") "pitfall.PitShortCastKt#fromLong(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#fromLong(J)I:0") (achates_tv_active% "active:pitfall.PitShortCastKt#fromLong(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#fromLong(J)I:0") "pitfall.PitShortCastKt#fromLong(J)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCastKt#fromLong(J)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCastKt#product(SS)I"

achates_tv_active_leaf "active:pitfall.PitShortCastKt#product(SS)I:0" ["pitfall.PitShortCastKt#product(SS)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCastKt#product(SS)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCastKt#product(SS)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCastKt#product(SS)I:0") "pitfall.PitShortCastKt#product(SS)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCastKt#product(SS)I") (achates_tv_active% "active:pitfall.PitShortCastKt#product(SS)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#product(SS)I:0") (achates_tv_active% "active:pitfall.PitShortCastKt#product(SS)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#product(SS)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCastKt#product(SS)I" (achates_tv_active% "active:pitfall.PitShortCastKt#product(SS)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCastKt#product(SS)I" (achates_tv_active% "active:pitfall.PitShortCastKt#product(SS)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCastKt#product(SS)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCastKt#product(SS)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCastKt#product(SS)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#product(SS)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#product(SS)I:0") "pitfall.PitShortCastKt#product(SS)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#product(SS)I:0") (achates_tv_active% "active:pitfall.PitShortCastKt#product(SS)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#product(SS)I:0") "pitfall.PitShortCastKt#product(SS)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCastKt#product(SS)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCastKt#productWide(SS)I"

achates_tv_active_leaf "active:pitfall.PitShortCastKt#productWide(SS)I:0" ["pitfall.PitShortCastKt#productWide(SS)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCastKt#productWide(SS)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCastKt#productWide(SS)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCastKt#productWide(SS)I:0") "pitfall.PitShortCastKt#productWide(SS)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCastKt#productWide(SS)I") (achates_tv_active% "active:pitfall.PitShortCastKt#productWide(SS)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#productWide(SS)I:0") (achates_tv_active% "active:pitfall.PitShortCastKt#productWide(SS)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#productWide(SS)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCastKt#productWide(SS)I" (achates_tv_active% "active:pitfall.PitShortCastKt#productWide(SS)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCastKt#productWide(SS)I" (achates_tv_active% "active:pitfall.PitShortCastKt#productWide(SS)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCastKt#productWide(SS)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCastKt#productWide(SS)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCastKt#productWide(SS)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#productWide(SS)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#productWide(SS)I:0") "pitfall.PitShortCastKt#productWide(SS)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#productWide(SS)I:0") (achates_tv_active% "active:pitfall.PitShortCastKt#productWide(SS)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#productWide(SS)I:0") "pitfall.PitShortCastKt#productWide(SS)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCastKt#productWide(SS)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCastKt#roundTrips(I)Z"

achates_tv_active_leaf "active:pitfall.PitShortCastKt#roundTrips(I)Z:0" ["pitfall.PitShortCastKt#roundTrips(I)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCastKt#roundTrips(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCastKt#roundTrips(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCastKt#roundTrips(I)Z:0") "pitfall.PitShortCastKt#roundTrips(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCastKt#roundTrips(I)Z") (achates_tv_active% "active:pitfall.PitShortCastKt#roundTrips(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#roundTrips(I)Z:0") (achates_tv_active% "active:pitfall.PitShortCastKt#roundTrips(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#roundTrips(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCastKt#roundTrips(I)Z" (achates_tv_active% "active:pitfall.PitShortCastKt#roundTrips(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCastKt#roundTrips(I)Z" (achates_tv_active% "active:pitfall.PitShortCastKt#roundTrips(I)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCastKt#roundTrips(I)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCastKt#roundTrips(I)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCastKt#roundTrips(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#roundTrips(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#roundTrips(I)Z:0") "pitfall.PitShortCastKt#roundTrips(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#roundTrips(I)Z:0") (achates_tv_active% "active:pitfall.PitShortCastKt#roundTrips(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCastKt#roundTrips(I)Z:0") "pitfall.PitShortCastKt#roundTrips(I)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCastKt#roundTrips(I)Z"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCastKt#const32768()I" _root_.pitfall.PitShortCastKt.const32768

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCastKt#const40000()I" _root_.pitfall.PitShortCastKt.const40000

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCastKt#const65536()I" _root_.pitfall.PitShortCastKt.const65536

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCastKt#constFFFF()I" _root_.pitfall.PitShortCastKt.constFFFF

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCastKt#fromByte(B)I" _root_.pitfall.PitShortCastKt.fromByte

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCastKt#fromChar(C)I" _root_.pitfall.PitShortCastKt.fromChar

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCastKt#fromInt(I)I" _root_.pitfall.PitShortCastKt.fromInt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCastKt#fromIntRet(I)S" _root_.pitfall.PitShortCastKt.fromIntRet

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCastKt#fromLong(J)I" _root_.pitfall.PitShortCastKt.fromLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCastKt#product(SS)I" _root_.pitfall.PitShortCastKt.product

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCastKt#productWide(SS)I" _root_.pitfall.PitShortCastKt.productWide

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCastKt#roundTrips(I)Z" _root_.pitfall.PitShortCastKt.roundTrips

-- tv-method: "pitfall.PitShortCastKt#const32768()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShortCastKt.const32768.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCastKt#const32768()I" _root_.pitfall.PitShortCastKt.const32768 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShortCastKt#const40000()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShortCastKt.const40000.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCastKt#const40000()I" _root_.pitfall.PitShortCastKt.const40000 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShortCastKt#const65536()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShortCastKt.const65536.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCastKt#const65536()I" _root_.pitfall.PitShortCastKt.const65536 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShortCastKt#constFFFF()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShortCastKt.constFFFF.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCastKt#constFFFF()I" _root_.pitfall.PitShortCastKt.constFFFF [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShortCastKt#fromByte(B)I"
-- tv-kinds: expr.conv,expr.load,op.i2s,op.ofByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem pitfall.PitShortCastKt.fromByte.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCastKt#fromByte(B)I" _root_.pitfall.PitShortCastKt.fromByte [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShortCastKt#fromChar(C)I"
-- tv-kinds: expr.conv,expr.load,op.i2s,op.ofChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitShortCastKt.fromChar.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCastKt#fromChar(C)I" _root_.pitfall.PitShortCastKt.fromChar [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShortCastKt#fromInt(I)I"
-- tv-kinds: expr.conv,expr.load,op.i2s,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShortCastKt.fromInt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCastKt#fromInt(I)I" _root_.pitfall.PitShortCastKt.fromInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShortCastKt#fromIntRet(I)S"
-- tv-kinds: expr.conv,expr.load,op.i2s,op.toShort,place.local,stmt.return,type.I,type.S
-- tv-covered: yes
theorem pitfall.PitShortCastKt.fromIntRet.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCastKt#fromIntRet(I)S" _root_.pitfall.PitShortCastKt.fromIntRet [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShortCastKt#fromLong(J)I"
-- tv-kinds: expr.conv,expr.load,op.i2s,op.l2i,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShortCastKt.fromLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCastKt#fromLong(J)I" _root_.pitfall.PitShortCastKt.fromLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShortCastKt#product(SS)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2s,op.imul,op.ofShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem pitfall.PitShortCastKt.product.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCastKt#product(SS)I" _root_.pitfall.PitShortCastKt.product [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShortCastKt#productWide(SS)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.imul,op.ofShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem pitfall.PitShortCastKt.productWide.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCastKt#productWide(SS)I" _root_.pitfall.PitShortCastKt.productWide [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShortCastKt#roundTrips(I)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.i2s,op.icmpne,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitShortCastKt.roundTrips.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCastKt#roundTrips(I)Z" _root_.pitfall.PitShortCastKt.roundTrips [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
