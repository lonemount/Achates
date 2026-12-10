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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCast#const32768()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCast#const40000()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCast#const65536()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCast#constFFFF()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCast#fromByte(B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCast#fromChar(C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCast#fromInt(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCast#fromIntRet(I)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCast#fromLong(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCast#product(SS)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCast#productWide(SS)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCast#roundTrips(I)Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCast#const32768()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCast#const40000()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCast#const65536()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCast#constFFFF()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCast#fromByte(B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCast#fromChar(C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCast#fromInt(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCast#fromIntRet(I)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCast#fromLong(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCast#product(SS)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCast#productWide(SS)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCast#roundTrips(I)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCast#const32768()I"

achates_tv_active_leaf "active:pitfall.PitShortCast#const32768()I:0" ["pitfall.PitShortCast#const32768()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCast#const32768()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCast#const32768()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCast#const32768()I:0") "pitfall.PitShortCast#const32768()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCast#const32768()I") (achates_tv_active% "active:pitfall.PitShortCast#const32768()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#const32768()I:0") (achates_tv_active% "active:pitfall.PitShortCast#const32768()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#const32768()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCast#const32768()I" (achates_tv_active% "active:pitfall.PitShortCast#const32768()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCast#const32768()I" (achates_tv_active% "active:pitfall.PitShortCast#const32768()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCast#const32768()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCast#const32768()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCast#const32768()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#const32768()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#const32768()I:0") "pitfall.PitShortCast#const32768()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#const32768()I:0") (achates_tv_active% "active:pitfall.PitShortCast#const32768()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#const32768()I:0") "pitfall.PitShortCast#const32768()I"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCast#const32768()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCast#const40000()I"

achates_tv_active_leaf "active:pitfall.PitShortCast#const40000()I:0" ["pitfall.PitShortCast#const40000()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCast#const40000()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCast#const40000()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCast#const40000()I:0") "pitfall.PitShortCast#const40000()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCast#const40000()I") (achates_tv_active% "active:pitfall.PitShortCast#const40000()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#const40000()I:0") (achates_tv_active% "active:pitfall.PitShortCast#const40000()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#const40000()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCast#const40000()I" (achates_tv_active% "active:pitfall.PitShortCast#const40000()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCast#const40000()I" (achates_tv_active% "active:pitfall.PitShortCast#const40000()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCast#const40000()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCast#const40000()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCast#const40000()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#const40000()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#const40000()I:0") "pitfall.PitShortCast#const40000()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#const40000()I:0") (achates_tv_active% "active:pitfall.PitShortCast#const40000()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#const40000()I:0") "pitfall.PitShortCast#const40000()I"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCast#const40000()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCast#const65536()I"

achates_tv_active_leaf "active:pitfall.PitShortCast#const65536()I:0" ["pitfall.PitShortCast#const65536()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCast#const65536()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCast#const65536()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCast#const65536()I:0") "pitfall.PitShortCast#const65536()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCast#const65536()I") (achates_tv_active% "active:pitfall.PitShortCast#const65536()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#const65536()I:0") (achates_tv_active% "active:pitfall.PitShortCast#const65536()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#const65536()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCast#const65536()I" (achates_tv_active% "active:pitfall.PitShortCast#const65536()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCast#const65536()I" (achates_tv_active% "active:pitfall.PitShortCast#const65536()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCast#const65536()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCast#const65536()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCast#const65536()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#const65536()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#const65536()I:0") "pitfall.PitShortCast#const65536()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#const65536()I:0") (achates_tv_active% "active:pitfall.PitShortCast#const65536()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#const65536()I:0") "pitfall.PitShortCast#const65536()I"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCast#const65536()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCast#constFFFF()I"

achates_tv_active_leaf "active:pitfall.PitShortCast#constFFFF()I:0" ["pitfall.PitShortCast#constFFFF()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCast#constFFFF()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCast#constFFFF()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCast#constFFFF()I:0") "pitfall.PitShortCast#constFFFF()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCast#constFFFF()I") (achates_tv_active% "active:pitfall.PitShortCast#constFFFF()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#constFFFF()I:0") (achates_tv_active% "active:pitfall.PitShortCast#constFFFF()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#constFFFF()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCast#constFFFF()I" (achates_tv_active% "active:pitfall.PitShortCast#constFFFF()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCast#constFFFF()I" (achates_tv_active% "active:pitfall.PitShortCast#constFFFF()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCast#constFFFF()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCast#constFFFF()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCast#constFFFF()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#constFFFF()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#constFFFF()I:0") "pitfall.PitShortCast#constFFFF()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#constFFFF()I:0") (achates_tv_active% "active:pitfall.PitShortCast#constFFFF()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#constFFFF()I:0") "pitfall.PitShortCast#constFFFF()I"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCast#constFFFF()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCast#fromByte(B)I"

achates_tv_active_leaf "active:pitfall.PitShortCast#fromByte(B)I:0" ["pitfall.PitShortCast#fromByte(B)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCast#fromByte(B)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCast#fromByte(B)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCast#fromByte(B)I:0") "pitfall.PitShortCast#fromByte(B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCast#fromByte(B)I") (achates_tv_active% "active:pitfall.PitShortCast#fromByte(B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#fromByte(B)I:0") (achates_tv_active% "active:pitfall.PitShortCast#fromByte(B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#fromByte(B)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCast#fromByte(B)I" (achates_tv_active% "active:pitfall.PitShortCast#fromByte(B)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCast#fromByte(B)I" (achates_tv_active% "active:pitfall.PitShortCast#fromByte(B)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCast#fromByte(B)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCast#fromByte(B)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCast#fromByte(B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#fromByte(B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#fromByte(B)I:0") "pitfall.PitShortCast#fromByte(B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#fromByte(B)I:0") (achates_tv_active% "active:pitfall.PitShortCast#fromByte(B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#fromByte(B)I:0") "pitfall.PitShortCast#fromByte(B)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCast#fromByte(B)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCast#fromChar(C)I"

achates_tv_active_leaf "active:pitfall.PitShortCast#fromChar(C)I:0" ["pitfall.PitShortCast#fromChar(C)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCast#fromChar(C)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCast#fromChar(C)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCast#fromChar(C)I:0") "pitfall.PitShortCast#fromChar(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCast#fromChar(C)I") (achates_tv_active% "active:pitfall.PitShortCast#fromChar(C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#fromChar(C)I:0") (achates_tv_active% "active:pitfall.PitShortCast#fromChar(C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#fromChar(C)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCast#fromChar(C)I" (achates_tv_active% "active:pitfall.PitShortCast#fromChar(C)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCast#fromChar(C)I" (achates_tv_active% "active:pitfall.PitShortCast#fromChar(C)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCast#fromChar(C)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCast#fromChar(C)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCast#fromChar(C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#fromChar(C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#fromChar(C)I:0") "pitfall.PitShortCast#fromChar(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#fromChar(C)I:0") (achates_tv_active% "active:pitfall.PitShortCast#fromChar(C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#fromChar(C)I:0") "pitfall.PitShortCast#fromChar(C)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCast#fromChar(C)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCast#fromInt(I)I"

achates_tv_active_leaf "active:pitfall.PitShortCast#fromInt(I)I:0" ["pitfall.PitShortCast#fromInt(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCast#fromInt(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCast#fromInt(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCast#fromInt(I)I:0") "pitfall.PitShortCast#fromInt(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCast#fromInt(I)I") (achates_tv_active% "active:pitfall.PitShortCast#fromInt(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#fromInt(I)I:0") (achates_tv_active% "active:pitfall.PitShortCast#fromInt(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#fromInt(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCast#fromInt(I)I" (achates_tv_active% "active:pitfall.PitShortCast#fromInt(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCast#fromInt(I)I" (achates_tv_active% "active:pitfall.PitShortCast#fromInt(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCast#fromInt(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCast#fromInt(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCast#fromInt(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#fromInt(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#fromInt(I)I:0") "pitfall.PitShortCast#fromInt(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#fromInt(I)I:0") (achates_tv_active% "active:pitfall.PitShortCast#fromInt(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#fromInt(I)I:0") "pitfall.PitShortCast#fromInt(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCast#fromInt(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCast#fromIntRet(I)S"

achates_tv_active_leaf "active:pitfall.PitShortCast#fromIntRet(I)S:0" ["pitfall.PitShortCast#fromIntRet(I)S"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCast#fromIntRet(I)S:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCast#fromIntRet(I)S:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCast#fromIntRet(I)S:0") "pitfall.PitShortCast#fromIntRet(I)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCast#fromIntRet(I)S") (achates_tv_active% "active:pitfall.PitShortCast#fromIntRet(I)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#fromIntRet(I)S:0") (achates_tv_active% "active:pitfall.PitShortCast#fromIntRet(I)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#fromIntRet(I)S:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCast#fromIntRet(I)S" (achates_tv_active% "active:pitfall.PitShortCast#fromIntRet(I)S:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCast#fromIntRet(I)S" (achates_tv_active% "active:pitfall.PitShortCast#fromIntRet(I)S:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCast#fromIntRet(I)S"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCast#fromIntRet(I)S"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCast#fromIntRet(I)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#fromIntRet(I)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#fromIntRet(I)S:0") "pitfall.PitShortCast#fromIntRet(I)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#fromIntRet(I)S:0") (achates_tv_active% "active:pitfall.PitShortCast#fromIntRet(I)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#fromIntRet(I)S:0") "pitfall.PitShortCast#fromIntRet(I)S"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCast#fromIntRet(I)S"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCast#fromLong(J)I"

achates_tv_active_leaf "active:pitfall.PitShortCast#fromLong(J)I:0" ["pitfall.PitShortCast#fromLong(J)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCast#fromLong(J)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCast#fromLong(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCast#fromLong(J)I:0") "pitfall.PitShortCast#fromLong(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCast#fromLong(J)I") (achates_tv_active% "active:pitfall.PitShortCast#fromLong(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#fromLong(J)I:0") (achates_tv_active% "active:pitfall.PitShortCast#fromLong(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#fromLong(J)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCast#fromLong(J)I" (achates_tv_active% "active:pitfall.PitShortCast#fromLong(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCast#fromLong(J)I" (achates_tv_active% "active:pitfall.PitShortCast#fromLong(J)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCast#fromLong(J)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCast#fromLong(J)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCast#fromLong(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#fromLong(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#fromLong(J)I:0") "pitfall.PitShortCast#fromLong(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#fromLong(J)I:0") (achates_tv_active% "active:pitfall.PitShortCast#fromLong(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#fromLong(J)I:0") "pitfall.PitShortCast#fromLong(J)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCast#fromLong(J)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCast#product(SS)I"

achates_tv_active_leaf "active:pitfall.PitShortCast#product(SS)I:0" ["pitfall.PitShortCast#product(SS)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCast#product(SS)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCast#product(SS)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCast#product(SS)I:0") "pitfall.PitShortCast#product(SS)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCast#product(SS)I") (achates_tv_active% "active:pitfall.PitShortCast#product(SS)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#product(SS)I:0") (achates_tv_active% "active:pitfall.PitShortCast#product(SS)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#product(SS)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCast#product(SS)I" (achates_tv_active% "active:pitfall.PitShortCast#product(SS)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCast#product(SS)I" (achates_tv_active% "active:pitfall.PitShortCast#product(SS)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCast#product(SS)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCast#product(SS)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCast#product(SS)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#product(SS)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#product(SS)I:0") "pitfall.PitShortCast#product(SS)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#product(SS)I:0") (achates_tv_active% "active:pitfall.PitShortCast#product(SS)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#product(SS)I:0") "pitfall.PitShortCast#product(SS)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCast#product(SS)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCast#productWide(SS)I"

achates_tv_active_leaf "active:pitfall.PitShortCast#productWide(SS)I:0" ["pitfall.PitShortCast#productWide(SS)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCast#productWide(SS)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCast#productWide(SS)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCast#productWide(SS)I:0") "pitfall.PitShortCast#productWide(SS)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCast#productWide(SS)I") (achates_tv_active% "active:pitfall.PitShortCast#productWide(SS)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#productWide(SS)I:0") (achates_tv_active% "active:pitfall.PitShortCast#productWide(SS)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#productWide(SS)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCast#productWide(SS)I" (achates_tv_active% "active:pitfall.PitShortCast#productWide(SS)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCast#productWide(SS)I" (achates_tv_active% "active:pitfall.PitShortCast#productWide(SS)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCast#productWide(SS)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCast#productWide(SS)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCast#productWide(SS)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#productWide(SS)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#productWide(SS)I:0") "pitfall.PitShortCast#productWide(SS)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#productWide(SS)I:0") (achates_tv_active% "active:pitfall.PitShortCast#productWide(SS)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#productWide(SS)I:0") "pitfall.PitShortCast#productWide(SS)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCast#productWide(SS)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCast#roundTrips(I)Z"

achates_tv_active_leaf "active:pitfall.PitShortCast#roundTrips(I)Z:0" ["pitfall.PitShortCast#roundTrips(I)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCast#roundTrips(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCast#roundTrips(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCast#roundTrips(I)Z:0") "pitfall.PitShortCast#roundTrips(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCast#roundTrips(I)Z") (achates_tv_active% "active:pitfall.PitShortCast#roundTrips(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#roundTrips(I)Z:0") (achates_tv_active% "active:pitfall.PitShortCast#roundTrips(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#roundTrips(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCast#roundTrips(I)Z" (achates_tv_active% "active:pitfall.PitShortCast#roundTrips(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCast#roundTrips(I)Z" (achates_tv_active% "active:pitfall.PitShortCast#roundTrips(I)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCast#roundTrips(I)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCast#roundTrips(I)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCast#roundTrips(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#roundTrips(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#roundTrips(I)Z:0") "pitfall.PitShortCast#roundTrips(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#roundTrips(I)Z:0") (achates_tv_active% "active:pitfall.PitShortCast#roundTrips(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCast#roundTrips(I)Z:0") "pitfall.PitShortCast#roundTrips(I)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCast#roundTrips(I)Z"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCast#const32768()I" _root_.pitfall.PitShortCast.const32768

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCast#const40000()I" _root_.pitfall.PitShortCast.const40000

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCast#const65536()I" _root_.pitfall.PitShortCast.const65536

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCast#constFFFF()I" _root_.pitfall.PitShortCast.constFFFF

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCast#fromByte(B)I" _root_.pitfall.PitShortCast.fromByte

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCast#fromChar(C)I" _root_.pitfall.PitShortCast.fromChar

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCast#fromInt(I)I" _root_.pitfall.PitShortCast.fromInt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCast#fromIntRet(I)S" _root_.pitfall.PitShortCast.fromIntRet

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCast#fromLong(J)I" _root_.pitfall.PitShortCast.fromLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCast#product(SS)I" _root_.pitfall.PitShortCast.product

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCast#productWide(SS)I" _root_.pitfall.PitShortCast.productWide

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCast#roundTrips(I)Z" _root_.pitfall.PitShortCast.roundTrips

-- tv-method: "pitfall.PitShortCast#const32768()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShortCast.const32768.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCast#const32768()I" _root_.pitfall.PitShortCast.const32768 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShortCast#const40000()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShortCast.const40000.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCast#const40000()I" _root_.pitfall.PitShortCast.const40000 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShortCast#const65536()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShortCast.const65536.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCast#const65536()I" _root_.pitfall.PitShortCast.const65536 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShortCast#constFFFF()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShortCast.constFFFF.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCast#constFFFF()I" _root_.pitfall.PitShortCast.constFFFF [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShortCast#fromByte(B)I"
-- tv-kinds: expr.conv,expr.load,op.i2s,op.ofByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem pitfall.PitShortCast.fromByte.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCast#fromByte(B)I" _root_.pitfall.PitShortCast.fromByte [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShortCast#fromChar(C)I"
-- tv-kinds: expr.conv,expr.load,op.i2s,op.ofChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitShortCast.fromChar.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCast#fromChar(C)I" _root_.pitfall.PitShortCast.fromChar [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShortCast#fromInt(I)I"
-- tv-kinds: expr.conv,expr.load,op.i2s,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShortCast.fromInt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCast#fromInt(I)I" _root_.pitfall.PitShortCast.fromInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShortCast#fromIntRet(I)S"
-- tv-kinds: expr.conv,expr.load,op.i2s,op.toShort,place.local,stmt.return,type.I,type.S
-- tv-covered: yes
theorem pitfall.PitShortCast.fromIntRet.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCast#fromIntRet(I)S" _root_.pitfall.PitShortCast.fromIntRet [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShortCast#fromLong(J)I"
-- tv-kinds: expr.conv,expr.load,op.i2s,op.l2i,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShortCast.fromLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCast#fromLong(J)I" _root_.pitfall.PitShortCast.fromLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShortCast#product(SS)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2s,op.imul,op.ofShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem pitfall.PitShortCast.product.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCast#product(SS)I" _root_.pitfall.PitShortCast.product [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShortCast#productWide(SS)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.imul,op.ofShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem pitfall.PitShortCast.productWide.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCast#productWide(SS)I" _root_.pitfall.PitShortCast.productWide [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShortCast#roundTrips(I)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.i2s,op.icmpne,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitShortCast.roundTrips.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCast#roundTrips(I)Z" _root_.pitfall.PitShortCast.roundTrips [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
