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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteStoreTrunc#fillWrap([BI)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteStoreTrunc#roundTrip300([BI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteStoreTrunc#store300([BI)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteStoreTrunc#storeAndLoad([BII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteStoreTrunc#storeHigh([BII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteStoreTrunc#storeInt([BII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteStoreTrunc#storeLiteral([BI)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteStoreTrunc#storeLiteralNeg([BI)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteStoreTrunc#storeLong([BIJ)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteStoreTrunc#sumAfterFill([BI)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTrunc#fillWrap([BI)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTrunc#roundTrip300([BI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTrunc#store300([BI)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTrunc#storeAndLoad([BII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTrunc#storeHigh([BII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTrunc#storeInt([BII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTrunc#storeLiteral([BI)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTrunc#storeLiteralNeg([BI)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTrunc#storeLong([BIJ)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTrunc#sumAfterFill([BI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteStoreTrunc#fillWrap([BI)V"

achates_tv_active_leaf "active:pitfall.PitByteStoreTrunc#fillWrap([BI)V:0" ["pitfall.PitByteStoreTrunc#fillWrap([BI)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteStoreTrunc#fillWrap([BI)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteStoreTrunc#fillWrap([BI)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteStoreTrunc#fillWrap([BI)V:0") "pitfall.PitByteStoreTrunc#fillWrap([BI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteStoreTrunc#fillWrap([BI)V") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#fillWrap([BI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#fillWrap([BI)V:0") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#fillWrap([BI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#fillWrap([BI)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteStoreTrunc#fillWrap([BI)V" (achates_tv_active% "active:pitfall.PitByteStoreTrunc#fillWrap([BI)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteStoreTrunc#fillWrap([BI)V" (achates_tv_active% "active:pitfall.PitByteStoreTrunc#fillWrap([BI)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteStoreTrunc#fillWrap([BI)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteStoreTrunc#fillWrap([BI)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteStoreTrunc#fillWrap([BI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#fillWrap([BI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#fillWrap([BI)V:0") "pitfall.PitByteStoreTrunc#fillWrap([BI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#fillWrap([BI)V:0") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#fillWrap([BI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#fillWrap([BI)V:0") "pitfall.PitByteStoreTrunc#fillWrap([BI)V"

achates_tv_words _root_.Ir.doc "pitfall.PitByteStoreTrunc#fillWrap([BI)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteStoreTrunc#roundTrip300([BI)I"

achates_tv_active_leaf "active:pitfall.PitByteStoreTrunc#roundTrip300([BI)I:0" ["pitfall.PitByteStoreTrunc#roundTrip300([BI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteStoreTrunc#roundTrip300([BI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteStoreTrunc#roundTrip300([BI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteStoreTrunc#roundTrip300([BI)I:0") "pitfall.PitByteStoreTrunc#roundTrip300([BI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteStoreTrunc#roundTrip300([BI)I") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#roundTrip300([BI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#roundTrip300([BI)I:0") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#roundTrip300([BI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#roundTrip300([BI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteStoreTrunc#roundTrip300([BI)I" (achates_tv_active% "active:pitfall.PitByteStoreTrunc#roundTrip300([BI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteStoreTrunc#roundTrip300([BI)I" (achates_tv_active% "active:pitfall.PitByteStoreTrunc#roundTrip300([BI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteStoreTrunc#roundTrip300([BI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteStoreTrunc#roundTrip300([BI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteStoreTrunc#roundTrip300([BI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#roundTrip300([BI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#roundTrip300([BI)I:0") "pitfall.PitByteStoreTrunc#roundTrip300([BI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#roundTrip300([BI)I:0") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#roundTrip300([BI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#roundTrip300([BI)I:0") "pitfall.PitByteStoreTrunc#roundTrip300([BI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteStoreTrunc#roundTrip300([BI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteStoreTrunc#store300([BI)V"

achates_tv_active_leaf "active:pitfall.PitByteStoreTrunc#store300([BI)V:0" ["pitfall.PitByteStoreTrunc#store300([BI)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteStoreTrunc#store300([BI)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteStoreTrunc#store300([BI)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteStoreTrunc#store300([BI)V:0") "pitfall.PitByteStoreTrunc#store300([BI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteStoreTrunc#store300([BI)V") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#store300([BI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#store300([BI)V:0") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#store300([BI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#store300([BI)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteStoreTrunc#store300([BI)V" (achates_tv_active% "active:pitfall.PitByteStoreTrunc#store300([BI)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteStoreTrunc#store300([BI)V" (achates_tv_active% "active:pitfall.PitByteStoreTrunc#store300([BI)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteStoreTrunc#store300([BI)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteStoreTrunc#store300([BI)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteStoreTrunc#store300([BI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#store300([BI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#store300([BI)V:0") "pitfall.PitByteStoreTrunc#store300([BI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#store300([BI)V:0") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#store300([BI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#store300([BI)V:0") "pitfall.PitByteStoreTrunc#store300([BI)V"

achates_tv_words _root_.Ir.doc "pitfall.PitByteStoreTrunc#store300([BI)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeAndLoad([BII)I"

achates_tv_active_leaf "active:pitfall.PitByteStoreTrunc#storeAndLoad([BII)I:0" ["pitfall.PitByteStoreTrunc#storeAndLoad([BII)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeAndLoad([BII)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeAndLoad([BII)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeAndLoad([BII)I:0") "pitfall.PitByteStoreTrunc#storeAndLoad([BII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeAndLoad([BII)I") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeAndLoad([BII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeAndLoad([BII)I:0") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeAndLoad([BII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeAndLoad([BII)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeAndLoad([BII)I" (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeAndLoad([BII)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeAndLoad([BII)I" (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeAndLoad([BII)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeAndLoad([BII)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeAndLoad([BII)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeAndLoad([BII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeAndLoad([BII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeAndLoad([BII)I:0") "pitfall.PitByteStoreTrunc#storeAndLoad([BII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeAndLoad([BII)I:0") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeAndLoad([BII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeAndLoad([BII)I:0") "pitfall.PitByteStoreTrunc#storeAndLoad([BII)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeAndLoad([BII)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeHigh([BII)V"

achates_tv_active_leaf "active:pitfall.PitByteStoreTrunc#storeHigh([BII)V:0" ["pitfall.PitByteStoreTrunc#storeHigh([BII)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeHigh([BII)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeHigh([BII)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeHigh([BII)V:0") "pitfall.PitByteStoreTrunc#storeHigh([BII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeHigh([BII)V") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeHigh([BII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeHigh([BII)V:0") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeHigh([BII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeHigh([BII)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeHigh([BII)V" (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeHigh([BII)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeHigh([BII)V" (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeHigh([BII)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeHigh([BII)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeHigh([BII)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeHigh([BII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeHigh([BII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeHigh([BII)V:0") "pitfall.PitByteStoreTrunc#storeHigh([BII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeHigh([BII)V:0") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeHigh([BII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeHigh([BII)V:0") "pitfall.PitByteStoreTrunc#storeHigh([BII)V"

achates_tv_words _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeHigh([BII)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeInt([BII)V"

achates_tv_active_leaf "active:pitfall.PitByteStoreTrunc#storeInt([BII)V:0" ["pitfall.PitByteStoreTrunc#storeInt([BII)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeInt([BII)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeInt([BII)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeInt([BII)V:0") "pitfall.PitByteStoreTrunc#storeInt([BII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeInt([BII)V") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeInt([BII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeInt([BII)V:0") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeInt([BII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeInt([BII)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeInt([BII)V" (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeInt([BII)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeInt([BII)V" (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeInt([BII)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeInt([BII)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeInt([BII)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeInt([BII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeInt([BII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeInt([BII)V:0") "pitfall.PitByteStoreTrunc#storeInt([BII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeInt([BII)V:0") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeInt([BII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeInt([BII)V:0") "pitfall.PitByteStoreTrunc#storeInt([BII)V"

achates_tv_words _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeInt([BII)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeLiteral([BI)V"

achates_tv_active_leaf "active:pitfall.PitByteStoreTrunc#storeLiteral([BI)V:0" ["pitfall.PitByteStoreTrunc#storeLiteral([BI)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLiteral([BI)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLiteral([BI)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLiteral([BI)V:0") "pitfall.PitByteStoreTrunc#storeLiteral([BI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeLiteral([BI)V") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLiteral([BI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLiteral([BI)V:0") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLiteral([BI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLiteral([BI)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeLiteral([BI)V" (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLiteral([BI)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeLiteral([BI)V" (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLiteral([BI)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeLiteral([BI)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeLiteral([BI)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeLiteral([BI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLiteral([BI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLiteral([BI)V:0") "pitfall.PitByteStoreTrunc#storeLiteral([BI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLiteral([BI)V:0") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLiteral([BI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLiteral([BI)V:0") "pitfall.PitByteStoreTrunc#storeLiteral([BI)V"

achates_tv_words _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeLiteral([BI)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeLiteralNeg([BI)V"

achates_tv_active_leaf "active:pitfall.PitByteStoreTrunc#storeLiteralNeg([BI)V:0" ["pitfall.PitByteStoreTrunc#storeLiteralNeg([BI)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLiteralNeg([BI)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLiteralNeg([BI)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLiteralNeg([BI)V:0") "pitfall.PitByteStoreTrunc#storeLiteralNeg([BI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeLiteralNeg([BI)V") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLiteralNeg([BI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLiteralNeg([BI)V:0") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLiteralNeg([BI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLiteralNeg([BI)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeLiteralNeg([BI)V" (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLiteralNeg([BI)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeLiteralNeg([BI)V" (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLiteralNeg([BI)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeLiteralNeg([BI)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeLiteralNeg([BI)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeLiteralNeg([BI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLiteralNeg([BI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLiteralNeg([BI)V:0") "pitfall.PitByteStoreTrunc#storeLiteralNeg([BI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLiteralNeg([BI)V:0") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLiteralNeg([BI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLiteralNeg([BI)V:0") "pitfall.PitByteStoreTrunc#storeLiteralNeg([BI)V"

achates_tv_words _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeLiteralNeg([BI)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeLong([BIJ)V"

achates_tv_active_leaf "active:pitfall.PitByteStoreTrunc#storeLong([BIJ)V:0" ["pitfall.PitByteStoreTrunc#storeLong([BIJ)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLong([BIJ)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLong([BIJ)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLong([BIJ)V:0") "pitfall.PitByteStoreTrunc#storeLong([BIJ)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeLong([BIJ)V") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLong([BIJ)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLong([BIJ)V:0") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLong([BIJ)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLong([BIJ)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeLong([BIJ)V" (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLong([BIJ)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeLong([BIJ)V" (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLong([BIJ)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeLong([BIJ)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeLong([BIJ)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeLong([BIJ)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLong([BIJ)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLong([BIJ)V:0") "pitfall.PitByteStoreTrunc#storeLong([BIJ)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLong([BIJ)V:0") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLong([BIJ)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#storeLong([BIJ)V:0") "pitfall.PitByteStoreTrunc#storeLong([BIJ)V"

achates_tv_words _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeLong([BIJ)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteStoreTrunc#sumAfterFill([BI)I"

achates_tv_active_leaf "active:pitfall.PitByteStoreTrunc#sumAfterFill([BI)I:0" ["pitfall.PitByteStoreTrunc#sumAfterFill([BI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteStoreTrunc#sumAfterFill([BI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteStoreTrunc#sumAfterFill([BI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteStoreTrunc#sumAfterFill([BI)I:0") "pitfall.PitByteStoreTrunc#sumAfterFill([BI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteStoreTrunc#sumAfterFill([BI)I") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#sumAfterFill([BI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#sumAfterFill([BI)I:0") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#sumAfterFill([BI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#sumAfterFill([BI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteStoreTrunc#sumAfterFill([BI)I" (achates_tv_active% "active:pitfall.PitByteStoreTrunc#sumAfterFill([BI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteStoreTrunc#sumAfterFill([BI)I" (achates_tv_active% "active:pitfall.PitByteStoreTrunc#sumAfterFill([BI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteStoreTrunc#sumAfterFill([BI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteStoreTrunc#sumAfterFill([BI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteStoreTrunc#sumAfterFill([BI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#sumAfterFill([BI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#sumAfterFill([BI)I:0") "pitfall.PitByteStoreTrunc#sumAfterFill([BI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#sumAfterFill([BI)I:0") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#sumAfterFill([BI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTrunc#sumAfterFill([BI)I:0") "pitfall.PitByteStoreTrunc#sumAfterFill([BI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteStoreTrunc#sumAfterFill([BI)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteStoreTrunc.fillWrap.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitByteStoreTrunc.fillWrap.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteStoreTrunc.fillWrap.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteStoreTrunc.sumAfterFill.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitByteStoreTrunc.sumAfterFill.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteStoreTrunc.sumAfterFill.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteStoreTrunc.sumAfterFill.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitByteStoreTrunc.sumAfterFill.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteStoreTrunc.sumAfterFill.loop1

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteStoreTrunc#fillWrap([BI)V" _root_.pitfall.PitByteStoreTrunc.fillWrap

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteStoreTrunc#roundTrip300([BI)I" _root_.pitfall.PitByteStoreTrunc.roundTrip300

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteStoreTrunc#store300([BI)V" _root_.pitfall.PitByteStoreTrunc.store300

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeAndLoad([BII)I" _root_.pitfall.PitByteStoreTrunc.storeAndLoad

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeHigh([BII)V" _root_.pitfall.PitByteStoreTrunc.storeHigh

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeInt([BII)V" _root_.pitfall.PitByteStoreTrunc.storeInt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeLiteral([BI)V" _root_.pitfall.PitByteStoreTrunc.storeLiteral

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeLiteralNeg([BI)V" _root_.pitfall.PitByteStoreTrunc.storeLiteralNeg

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeLong([BIJ)V" _root_.pitfall.PitByteStoreTrunc.storeLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteStoreTrunc#sumAfterFill([BI)I" _root_.pitfall.PitByteStoreTrunc.sumAfterFill

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTrunc#fillWrap([BI)V" _root_.pitfall.PitByteStoreTrunc.fillWrap _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTrunc#fillWrap([BI)V" _root_.pitfall.PitByteStoreTrunc.fillWrap _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteStoreTrunc#fillWrap([BI)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.icmpge,op.imul,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitByteStoreTrunc.fillWrap.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteStoreTrunc#fillWrap([BI)V" _root_.pitfall.PitByteStoreTrunc.fillWrap [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTrunc#roundTrip300([BI)I" _root_.pitfall.PitByteStoreTrunc.roundTrip300 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTrunc#roundTrip300([BI)I" _root_.pitfall.PitByteStoreTrunc.roundTrip300 _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteStoreTrunc#roundTrip300([BI)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitByteStoreTrunc.roundTrip300.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteStoreTrunc#roundTrip300([BI)I" _root_.pitfall.PitByteStoreTrunc.roundTrip300 [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTrunc#store300([BI)V" _root_.pitfall.PitByteStoreTrunc.store300 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTrunc#store300([BI)V" _root_.pitfall.PitByteStoreTrunc.store300 _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteStoreTrunc#store300([BI)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitByteStoreTrunc.store300.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteStoreTrunc#store300([BI)V" _root_.pitfall.PitByteStoreTrunc.store300 [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTrunc#storeAndLoad([BII)I" _root_.pitfall.PitByteStoreTrunc.storeAndLoad _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTrunc#storeAndLoad([BII)I" _root_.pitfall.PitByteStoreTrunc.storeAndLoad _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteStoreTrunc#storeAndLoad([BII)I"
-- tv-kinds: expr.conv,expr.load,op.i2b,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitByteStoreTrunc.storeAndLoad.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeAndLoad([BII)I" _root_.pitfall.PitByteStoreTrunc.storeAndLoad [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTrunc#storeHigh([BII)V" _root_.pitfall.PitByteStoreTrunc.storeHigh _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTrunc#storeHigh([BII)V" _root_.pitfall.PitByteStoreTrunc.storeHigh _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteStoreTrunc#storeHigh([BII)V"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.ishr,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitByteStoreTrunc.storeHigh.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeHigh([BII)V" _root_.pitfall.PitByteStoreTrunc.storeHigh [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTrunc#storeInt([BII)V" _root_.pitfall.PitByteStoreTrunc.storeInt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTrunc#storeInt([BII)V" _root_.pitfall.PitByteStoreTrunc.storeInt _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteStoreTrunc#storeInt([BII)V"
-- tv-kinds: expr.conv,expr.load,op.i2b,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitByteStoreTrunc.storeInt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeInt([BII)V" _root_.pitfall.PitByteStoreTrunc.storeInt [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTrunc#storeLiteral([BI)V" _root_.pitfall.PitByteStoreTrunc.storeLiteral _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTrunc#storeLiteral([BI)V" _root_.pitfall.PitByteStoreTrunc.storeLiteral _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteStoreTrunc#storeLiteral([BI)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitByteStoreTrunc.storeLiteral.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeLiteral([BI)V" _root_.pitfall.PitByteStoreTrunc.storeLiteral [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTrunc#storeLiteralNeg([BI)V" _root_.pitfall.PitByteStoreTrunc.storeLiteralNeg _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTrunc#storeLiteralNeg([BI)V" _root_.pitfall.PitByteStoreTrunc.storeLiteralNeg _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteStoreTrunc#storeLiteralNeg([BI)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitByteStoreTrunc.storeLiteralNeg.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeLiteralNeg([BI)V" _root_.pitfall.PitByteStoreTrunc.storeLiteralNeg [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTrunc#storeLong([BIJ)V" _root_.pitfall.PitByteStoreTrunc.storeLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTrunc#storeLong([BIJ)V" _root_.pitfall.PitByteStoreTrunc.storeLong _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteStoreTrunc#storeLong([BIJ)V"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.l2i,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.J,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitByteStoreTrunc.storeLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteStoreTrunc#storeLong([BIJ)V" _root_.pitfall.PitByteStoreTrunc.storeLong [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTrunc#sumAfterFill([BI)I" _root_.pitfall.PitByteStoreTrunc.sumAfterFill _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTrunc#sumAfterFill([BI)I" _root_.pitfall.PitByteStoreTrunc.sumAfterFill _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteStoreTrunc#sumAfterFill([BI)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.icmpge,op.imul,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.B,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitByteStoreTrunc.sumAfterFill.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteStoreTrunc#sumAfterFill([BI)I" _root_.pitfall.PitByteStoreTrunc.sumAfterFill [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
