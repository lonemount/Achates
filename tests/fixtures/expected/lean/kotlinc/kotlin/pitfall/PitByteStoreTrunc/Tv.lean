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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteStoreTruncKt#fillWrap([BI)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteStoreTruncKt#roundTrip300([BI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteStoreTruncKt#store300([BI)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteStoreTruncKt#storeAndLoad([BII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteStoreTruncKt#storeHigh([BII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteStoreTruncKt#storeInt([BII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteStoreTruncKt#storeLiteral([BI)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteStoreTruncKt#storeLiteralNeg([BI)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteStoreTruncKt#storeLong([BIJ)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteStoreTruncKt#sumAfterFill([BI)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTruncKt#fillWrap([BI)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTruncKt#roundTrip300([BI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTruncKt#store300([BI)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTruncKt#storeAndLoad([BII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTruncKt#storeHigh([BII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTruncKt#storeInt([BII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTruncKt#storeLiteral([BI)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTruncKt#storeLiteralNeg([BI)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTruncKt#storeLong([BIJ)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTruncKt#sumAfterFill([BI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteStoreTruncKt#fillWrap([BI)V"

achates_tv_active_leaf "active:pitfall.PitByteStoreTruncKt#fillWrap([BI)V:0" ["pitfall.PitByteStoreTruncKt#fillWrap([BI)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#fillWrap([BI)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#fillWrap([BI)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#fillWrap([BI)V:0") "pitfall.PitByteStoreTruncKt#fillWrap([BI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteStoreTruncKt#fillWrap([BI)V") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#fillWrap([BI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#fillWrap([BI)V:0") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#fillWrap([BI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#fillWrap([BI)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteStoreTruncKt#fillWrap([BI)V" (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#fillWrap([BI)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteStoreTruncKt#fillWrap([BI)V" (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#fillWrap([BI)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteStoreTruncKt#fillWrap([BI)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteStoreTruncKt#fillWrap([BI)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteStoreTruncKt#fillWrap([BI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#fillWrap([BI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#fillWrap([BI)V:0") "pitfall.PitByteStoreTruncKt#fillWrap([BI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#fillWrap([BI)V:0") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#fillWrap([BI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#fillWrap([BI)V:0") "pitfall.PitByteStoreTruncKt#fillWrap([BI)V"

achates_tv_words _root_.Ir.doc "pitfall.PitByteStoreTruncKt#fillWrap([BI)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteStoreTruncKt#roundTrip300([BI)I"

achates_tv_active_leaf "active:pitfall.PitByteStoreTruncKt#roundTrip300([BI)I:0" ["pitfall.PitByteStoreTruncKt#roundTrip300([BI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#roundTrip300([BI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#roundTrip300([BI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#roundTrip300([BI)I:0") "pitfall.PitByteStoreTruncKt#roundTrip300([BI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteStoreTruncKt#roundTrip300([BI)I") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#roundTrip300([BI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#roundTrip300([BI)I:0") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#roundTrip300([BI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#roundTrip300([BI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteStoreTruncKt#roundTrip300([BI)I" (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#roundTrip300([BI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteStoreTruncKt#roundTrip300([BI)I" (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#roundTrip300([BI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteStoreTruncKt#roundTrip300([BI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteStoreTruncKt#roundTrip300([BI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteStoreTruncKt#roundTrip300([BI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#roundTrip300([BI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#roundTrip300([BI)I:0") "pitfall.PitByteStoreTruncKt#roundTrip300([BI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#roundTrip300([BI)I:0") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#roundTrip300([BI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#roundTrip300([BI)I:0") "pitfall.PitByteStoreTruncKt#roundTrip300([BI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteStoreTruncKt#roundTrip300([BI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteStoreTruncKt#store300([BI)V"

achates_tv_active_leaf "active:pitfall.PitByteStoreTruncKt#store300([BI)V:0" ["pitfall.PitByteStoreTruncKt#store300([BI)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#store300([BI)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#store300([BI)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#store300([BI)V:0") "pitfall.PitByteStoreTruncKt#store300([BI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteStoreTruncKt#store300([BI)V") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#store300([BI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#store300([BI)V:0") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#store300([BI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#store300([BI)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteStoreTruncKt#store300([BI)V" (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#store300([BI)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteStoreTruncKt#store300([BI)V" (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#store300([BI)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteStoreTruncKt#store300([BI)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteStoreTruncKt#store300([BI)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteStoreTruncKt#store300([BI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#store300([BI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#store300([BI)V:0") "pitfall.PitByteStoreTruncKt#store300([BI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#store300([BI)V:0") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#store300([BI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#store300([BI)V:0") "pitfall.PitByteStoreTruncKt#store300([BI)V"

achates_tv_words _root_.Ir.doc "pitfall.PitByteStoreTruncKt#store300([BI)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeAndLoad([BII)I"

achates_tv_active_leaf "active:pitfall.PitByteStoreTruncKt#storeAndLoad([BII)I:0" ["pitfall.PitByteStoreTruncKt#storeAndLoad([BII)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeAndLoad([BII)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeAndLoad([BII)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeAndLoad([BII)I:0") "pitfall.PitByteStoreTruncKt#storeAndLoad([BII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeAndLoad([BII)I") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeAndLoad([BII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeAndLoad([BII)I:0") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeAndLoad([BII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeAndLoad([BII)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeAndLoad([BII)I" (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeAndLoad([BII)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeAndLoad([BII)I" (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeAndLoad([BII)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeAndLoad([BII)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeAndLoad([BII)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeAndLoad([BII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeAndLoad([BII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeAndLoad([BII)I:0") "pitfall.PitByteStoreTruncKt#storeAndLoad([BII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeAndLoad([BII)I:0") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeAndLoad([BII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeAndLoad([BII)I:0") "pitfall.PitByteStoreTruncKt#storeAndLoad([BII)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeAndLoad([BII)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeHigh([BII)V"

achates_tv_active_leaf "active:pitfall.PitByteStoreTruncKt#storeHigh([BII)V:0" ["pitfall.PitByteStoreTruncKt#storeHigh([BII)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeHigh([BII)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeHigh([BII)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeHigh([BII)V:0") "pitfall.PitByteStoreTruncKt#storeHigh([BII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeHigh([BII)V") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeHigh([BII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeHigh([BII)V:0") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeHigh([BII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeHigh([BII)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeHigh([BII)V" (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeHigh([BII)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeHigh([BII)V" (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeHigh([BII)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeHigh([BII)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeHigh([BII)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeHigh([BII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeHigh([BII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeHigh([BII)V:0") "pitfall.PitByteStoreTruncKt#storeHigh([BII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeHigh([BII)V:0") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeHigh([BII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeHigh([BII)V:0") "pitfall.PitByteStoreTruncKt#storeHigh([BII)V"

achates_tv_words _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeHigh([BII)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeInt([BII)V"

achates_tv_active_leaf "active:pitfall.PitByteStoreTruncKt#storeInt([BII)V:0" ["pitfall.PitByteStoreTruncKt#storeInt([BII)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeInt([BII)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeInt([BII)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeInt([BII)V:0") "pitfall.PitByteStoreTruncKt#storeInt([BII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeInt([BII)V") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeInt([BII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeInt([BII)V:0") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeInt([BII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeInt([BII)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeInt([BII)V" (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeInt([BII)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeInt([BII)V" (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeInt([BII)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeInt([BII)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeInt([BII)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeInt([BII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeInt([BII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeInt([BII)V:0") "pitfall.PitByteStoreTruncKt#storeInt([BII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeInt([BII)V:0") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeInt([BII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeInt([BII)V:0") "pitfall.PitByteStoreTruncKt#storeInt([BII)V"

achates_tv_words _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeInt([BII)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeLiteral([BI)V"

achates_tv_active_leaf "active:pitfall.PitByteStoreTruncKt#storeLiteral([BI)V:0" ["pitfall.PitByteStoreTruncKt#storeLiteral([BI)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLiteral([BI)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLiteral([BI)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLiteral([BI)V:0") "pitfall.PitByteStoreTruncKt#storeLiteral([BI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeLiteral([BI)V") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLiteral([BI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLiteral([BI)V:0") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLiteral([BI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLiteral([BI)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeLiteral([BI)V" (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLiteral([BI)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeLiteral([BI)V" (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLiteral([BI)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeLiteral([BI)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeLiteral([BI)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeLiteral([BI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLiteral([BI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLiteral([BI)V:0") "pitfall.PitByteStoreTruncKt#storeLiteral([BI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLiteral([BI)V:0") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLiteral([BI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLiteral([BI)V:0") "pitfall.PitByteStoreTruncKt#storeLiteral([BI)V"

achates_tv_words _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeLiteral([BI)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeLiteralNeg([BI)V"

achates_tv_active_leaf "active:pitfall.PitByteStoreTruncKt#storeLiteralNeg([BI)V:0" ["pitfall.PitByteStoreTruncKt#storeLiteralNeg([BI)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLiteralNeg([BI)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLiteralNeg([BI)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLiteralNeg([BI)V:0") "pitfall.PitByteStoreTruncKt#storeLiteralNeg([BI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeLiteralNeg([BI)V") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLiteralNeg([BI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLiteralNeg([BI)V:0") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLiteralNeg([BI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLiteralNeg([BI)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeLiteralNeg([BI)V" (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLiteralNeg([BI)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeLiteralNeg([BI)V" (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLiteralNeg([BI)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeLiteralNeg([BI)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeLiteralNeg([BI)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeLiteralNeg([BI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLiteralNeg([BI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLiteralNeg([BI)V:0") "pitfall.PitByteStoreTruncKt#storeLiteralNeg([BI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLiteralNeg([BI)V:0") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLiteralNeg([BI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLiteralNeg([BI)V:0") "pitfall.PitByteStoreTruncKt#storeLiteralNeg([BI)V"

achates_tv_words _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeLiteralNeg([BI)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeLong([BIJ)V"

achates_tv_active_leaf "active:pitfall.PitByteStoreTruncKt#storeLong([BIJ)V:0" ["pitfall.PitByteStoreTruncKt#storeLong([BIJ)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLong([BIJ)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLong([BIJ)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLong([BIJ)V:0") "pitfall.PitByteStoreTruncKt#storeLong([BIJ)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeLong([BIJ)V") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLong([BIJ)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLong([BIJ)V:0") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLong([BIJ)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLong([BIJ)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeLong([BIJ)V" (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLong([BIJ)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeLong([BIJ)V" (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLong([BIJ)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeLong([BIJ)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeLong([BIJ)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeLong([BIJ)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLong([BIJ)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLong([BIJ)V:0") "pitfall.PitByteStoreTruncKt#storeLong([BIJ)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLong([BIJ)V:0") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLong([BIJ)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#storeLong([BIJ)V:0") "pitfall.PitByteStoreTruncKt#storeLong([BIJ)V"

achates_tv_words _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeLong([BIJ)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteStoreTruncKt#sumAfterFill([BI)I"

achates_tv_active_leaf "active:pitfall.PitByteStoreTruncKt#sumAfterFill([BI)I:0" ["pitfall.PitByteStoreTruncKt#sumAfterFill([BI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#sumAfterFill([BI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#sumAfterFill([BI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#sumAfterFill([BI)I:0") "pitfall.PitByteStoreTruncKt#sumAfterFill([BI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteStoreTruncKt#sumAfterFill([BI)I") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#sumAfterFill([BI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#sumAfterFill([BI)I:0") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#sumAfterFill([BI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#sumAfterFill([BI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteStoreTruncKt#sumAfterFill([BI)I" (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#sumAfterFill([BI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteStoreTruncKt#sumAfterFill([BI)I" (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#sumAfterFill([BI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteStoreTruncKt#sumAfterFill([BI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteStoreTruncKt#sumAfterFill([BI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteStoreTruncKt#sumAfterFill([BI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#sumAfterFill([BI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#sumAfterFill([BI)I:0") "pitfall.PitByteStoreTruncKt#sumAfterFill([BI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#sumAfterFill([BI)I:0") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#sumAfterFill([BI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteStoreTruncKt#sumAfterFill([BI)I:0") "pitfall.PitByteStoreTruncKt#sumAfterFill([BI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteStoreTruncKt#sumAfterFill([BI)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteStoreTruncKt.fillWrap.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitByteStoreTruncKt.fillWrap.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteStoreTruncKt.fillWrap.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteStoreTruncKt.sumAfterFill.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitByteStoreTruncKt.sumAfterFill.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteStoreTruncKt.sumAfterFill.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteStoreTruncKt.sumAfterFill.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitByteStoreTruncKt.sumAfterFill.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteStoreTruncKt.sumAfterFill.loop1

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteStoreTruncKt#fillWrap([BI)V" _root_.pitfall.PitByteStoreTruncKt.fillWrap

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteStoreTruncKt#roundTrip300([BI)I" _root_.pitfall.PitByteStoreTruncKt.roundTrip300

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteStoreTruncKt#store300([BI)V" _root_.pitfall.PitByteStoreTruncKt.store300

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeAndLoad([BII)I" _root_.pitfall.PitByteStoreTruncKt.storeAndLoad

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeHigh([BII)V" _root_.pitfall.PitByteStoreTruncKt.storeHigh

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeInt([BII)V" _root_.pitfall.PitByteStoreTruncKt.storeInt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeLiteral([BI)V" _root_.pitfall.PitByteStoreTruncKt.storeLiteral

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeLiteralNeg([BI)V" _root_.pitfall.PitByteStoreTruncKt.storeLiteralNeg

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeLong([BIJ)V" _root_.pitfall.PitByteStoreTruncKt.storeLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteStoreTruncKt#sumAfterFill([BI)I" _root_.pitfall.PitByteStoreTruncKt.sumAfterFill

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTruncKt#fillWrap([BI)V" _root_.pitfall.PitByteStoreTruncKt.fillWrap _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTruncKt#fillWrap([BI)V" _root_.pitfall.PitByteStoreTruncKt.fillWrap _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteStoreTruncKt#fillWrap([BI)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.icmpge,op.imul,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitByteStoreTruncKt.fillWrap.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteStoreTruncKt#fillWrap([BI)V" _root_.pitfall.PitByteStoreTruncKt.fillWrap [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTruncKt#roundTrip300([BI)I" _root_.pitfall.PitByteStoreTruncKt.roundTrip300 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTruncKt#roundTrip300([BI)I" _root_.pitfall.PitByteStoreTruncKt.roundTrip300 _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteStoreTruncKt#roundTrip300([BI)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitByteStoreTruncKt.roundTrip300.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteStoreTruncKt#roundTrip300([BI)I" _root_.pitfall.PitByteStoreTruncKt.roundTrip300 [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTruncKt#store300([BI)V" _root_.pitfall.PitByteStoreTruncKt.store300 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTruncKt#store300([BI)V" _root_.pitfall.PitByteStoreTruncKt.store300 _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteStoreTruncKt#store300([BI)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitByteStoreTruncKt.store300.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteStoreTruncKt#store300([BI)V" _root_.pitfall.PitByteStoreTruncKt.store300 [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTruncKt#storeAndLoad([BII)I" _root_.pitfall.PitByteStoreTruncKt.storeAndLoad _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTruncKt#storeAndLoad([BII)I" _root_.pitfall.PitByteStoreTruncKt.storeAndLoad _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteStoreTruncKt#storeAndLoad([BII)I"
-- tv-kinds: expr.conv,expr.load,op.i2b,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitByteStoreTruncKt.storeAndLoad.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeAndLoad([BII)I" _root_.pitfall.PitByteStoreTruncKt.storeAndLoad [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTruncKt#storeHigh([BII)V" _root_.pitfall.PitByteStoreTruncKt.storeHigh _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTruncKt#storeHigh([BII)V" _root_.pitfall.PitByteStoreTruncKt.storeHigh _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteStoreTruncKt#storeHigh([BII)V"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.ishr,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitByteStoreTruncKt.storeHigh.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeHigh([BII)V" _root_.pitfall.PitByteStoreTruncKt.storeHigh [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTruncKt#storeInt([BII)V" _root_.pitfall.PitByteStoreTruncKt.storeInt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTruncKt#storeInt([BII)V" _root_.pitfall.PitByteStoreTruncKt.storeInt _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteStoreTruncKt#storeInt([BII)V"
-- tv-kinds: expr.conv,expr.load,op.i2b,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitByteStoreTruncKt.storeInt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeInt([BII)V" _root_.pitfall.PitByteStoreTruncKt.storeInt [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTruncKt#storeLiteral([BI)V" _root_.pitfall.PitByteStoreTruncKt.storeLiteral _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTruncKt#storeLiteral([BI)V" _root_.pitfall.PitByteStoreTruncKt.storeLiteral _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteStoreTruncKt#storeLiteral([BI)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitByteStoreTruncKt.storeLiteral.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeLiteral([BI)V" _root_.pitfall.PitByteStoreTruncKt.storeLiteral [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTruncKt#storeLiteralNeg([BI)V" _root_.pitfall.PitByteStoreTruncKt.storeLiteralNeg _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTruncKt#storeLiteralNeg([BI)V" _root_.pitfall.PitByteStoreTruncKt.storeLiteralNeg _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteStoreTruncKt#storeLiteralNeg([BI)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitByteStoreTruncKt.storeLiteralNeg.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeLiteralNeg([BI)V" _root_.pitfall.PitByteStoreTruncKt.storeLiteralNeg [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTruncKt#storeLong([BIJ)V" _root_.pitfall.PitByteStoreTruncKt.storeLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTruncKt#storeLong([BIJ)V" _root_.pitfall.PitByteStoreTruncKt.storeLong _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteStoreTruncKt#storeLong([BIJ)V"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.l2i,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.J,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitByteStoreTruncKt.storeLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteStoreTruncKt#storeLong([BIJ)V" _root_.pitfall.PitByteStoreTruncKt.storeLong [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTruncKt#sumAfterFill([BI)I" _root_.pitfall.PitByteStoreTruncKt.sumAfterFill _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteStoreTruncKt#sumAfterFill([BI)I" _root_.pitfall.PitByteStoreTruncKt.sumAfterFill _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitByteStoreTruncKt#sumAfterFill([BI)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.icmpge,op.imul,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.B,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitByteStoreTruncKt.sumAfterFill.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteStoreTruncKt#sumAfterFill([BI)I" _root_.pitfall.PitByteStoreTruncKt.sumAfterFill [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
