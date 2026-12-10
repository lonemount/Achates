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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLengthKt#atLength([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLengthKt#byteAtLength([B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLengthKt#charAtLength([C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLengthKt#fillOneTooFar([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLengthKt#fresh(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLengthKt#lastPlusOne([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLengthKt#longAtLength([J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLengthKt#loopOneTooFar([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLengthKt#otherLength([I[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLengthKt#storeAtLength([I)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLengthKt#atLength([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLengthKt#byteAtLength([B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLengthKt#charAtLength([C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLengthKt#fillOneTooFar([I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLengthKt#fresh(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLengthKt#lastPlusOne([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLengthKt#longAtLength([J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLengthKt#loopOneTooFar([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLengthKt#otherLength([I[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLengthKt#storeAtLength([I)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLengthKt#atLength([I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsLengthKt#atLength([I)I:0" ["pitfall.PitBoundsLengthKt#atLength([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLengthKt#atLength([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLengthKt#atLength([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLengthKt#atLength([I)I:0") "pitfall.PitBoundsLengthKt#atLength([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLengthKt#atLength([I)I") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#atLength([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#atLength([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#atLength([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#atLength([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLengthKt#atLength([I)I" (achates_tv_active% "active:pitfall.PitBoundsLengthKt#atLength([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLengthKt#atLength([I)I" (achates_tv_active% "active:pitfall.PitBoundsLengthKt#atLength([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLengthKt#atLength([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLengthKt#atLength([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLengthKt#atLength([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#atLength([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#atLength([I)I:0") "pitfall.PitBoundsLengthKt#atLength([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#atLength([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#atLength([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#atLength([I)I:0") "pitfall.PitBoundsLengthKt#atLength([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLengthKt#atLength([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLengthKt#byteAtLength([B)I"

achates_tv_active_leaf "active:pitfall.PitBoundsLengthKt#byteAtLength([B)I:0" ["pitfall.PitBoundsLengthKt#byteAtLength([B)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLengthKt#byteAtLength([B)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLengthKt#byteAtLength([B)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLengthKt#byteAtLength([B)I:0") "pitfall.PitBoundsLengthKt#byteAtLength([B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLengthKt#byteAtLength([B)I") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#byteAtLength([B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#byteAtLength([B)I:0") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#byteAtLength([B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#byteAtLength([B)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLengthKt#byteAtLength([B)I" (achates_tv_active% "active:pitfall.PitBoundsLengthKt#byteAtLength([B)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLengthKt#byteAtLength([B)I" (achates_tv_active% "active:pitfall.PitBoundsLengthKt#byteAtLength([B)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLengthKt#byteAtLength([B)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLengthKt#byteAtLength([B)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLengthKt#byteAtLength([B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#byteAtLength([B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#byteAtLength([B)I:0") "pitfall.PitBoundsLengthKt#byteAtLength([B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#byteAtLength([B)I:0") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#byteAtLength([B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#byteAtLength([B)I:0") "pitfall.PitBoundsLengthKt#byteAtLength([B)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLengthKt#byteAtLength([B)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLengthKt#charAtLength([C)I"

achates_tv_active_leaf "active:pitfall.PitBoundsLengthKt#charAtLength([C)I:0" ["pitfall.PitBoundsLengthKt#charAtLength([C)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLengthKt#charAtLength([C)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLengthKt#charAtLength([C)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLengthKt#charAtLength([C)I:0") "pitfall.PitBoundsLengthKt#charAtLength([C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLengthKt#charAtLength([C)I") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#charAtLength([C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#charAtLength([C)I:0") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#charAtLength([C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#charAtLength([C)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLengthKt#charAtLength([C)I" (achates_tv_active% "active:pitfall.PitBoundsLengthKt#charAtLength([C)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLengthKt#charAtLength([C)I" (achates_tv_active% "active:pitfall.PitBoundsLengthKt#charAtLength([C)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLengthKt#charAtLength([C)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLengthKt#charAtLength([C)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLengthKt#charAtLength([C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#charAtLength([C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#charAtLength([C)I:0") "pitfall.PitBoundsLengthKt#charAtLength([C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#charAtLength([C)I:0") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#charAtLength([C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#charAtLength([C)I:0") "pitfall.PitBoundsLengthKt#charAtLength([C)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLengthKt#charAtLength([C)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLengthKt#fillOneTooFar([I)V"

achates_tv_active_leaf "active:pitfall.PitBoundsLengthKt#fillOneTooFar([I)V:0" ["pitfall.PitBoundsLengthKt#fillOneTooFar([I)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLengthKt#fillOneTooFar([I)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLengthKt#fillOneTooFar([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLengthKt#fillOneTooFar([I)V:0") "pitfall.PitBoundsLengthKt#fillOneTooFar([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLengthKt#fillOneTooFar([I)V") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#fillOneTooFar([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#fillOneTooFar([I)V:0") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#fillOneTooFar([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#fillOneTooFar([I)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLengthKt#fillOneTooFar([I)V" (achates_tv_active% "active:pitfall.PitBoundsLengthKt#fillOneTooFar([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLengthKt#fillOneTooFar([I)V" (achates_tv_active% "active:pitfall.PitBoundsLengthKt#fillOneTooFar([I)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLengthKt#fillOneTooFar([I)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLengthKt#fillOneTooFar([I)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLengthKt#fillOneTooFar([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#fillOneTooFar([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#fillOneTooFar([I)V:0") "pitfall.PitBoundsLengthKt#fillOneTooFar([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#fillOneTooFar([I)V:0") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#fillOneTooFar([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#fillOneTooFar([I)V:0") "pitfall.PitBoundsLengthKt#fillOneTooFar([I)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLengthKt#fillOneTooFar([I)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLengthKt#fresh(I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsLengthKt#fresh(I)I:0" ["pitfall.PitBoundsLengthKt#fresh(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLengthKt#fresh(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLengthKt#fresh(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLengthKt#fresh(I)I:0") "pitfall.PitBoundsLengthKt#fresh(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLengthKt#fresh(I)I") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#fresh(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#fresh(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#fresh(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#fresh(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLengthKt#fresh(I)I" (achates_tv_active% "active:pitfall.PitBoundsLengthKt#fresh(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLengthKt#fresh(I)I" (achates_tv_active% "active:pitfall.PitBoundsLengthKt#fresh(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLengthKt#fresh(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLengthKt#fresh(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLengthKt#fresh(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#fresh(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#fresh(I)I:0") "pitfall.PitBoundsLengthKt#fresh(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#fresh(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#fresh(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#fresh(I)I:0") "pitfall.PitBoundsLengthKt#fresh(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLengthKt#fresh(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLengthKt#lastPlusOne([II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsLengthKt#lastPlusOne([II)I:0" ["pitfall.PitBoundsLengthKt#lastPlusOne([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLengthKt#lastPlusOne([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLengthKt#lastPlusOne([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLengthKt#lastPlusOne([II)I:0") "pitfall.PitBoundsLengthKt#lastPlusOne([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLengthKt#lastPlusOne([II)I") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#lastPlusOne([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#lastPlusOne([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#lastPlusOne([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#lastPlusOne([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLengthKt#lastPlusOne([II)I" (achates_tv_active% "active:pitfall.PitBoundsLengthKt#lastPlusOne([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLengthKt#lastPlusOne([II)I" (achates_tv_active% "active:pitfall.PitBoundsLengthKt#lastPlusOne([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLengthKt#lastPlusOne([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLengthKt#lastPlusOne([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLengthKt#lastPlusOne([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#lastPlusOne([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#lastPlusOne([II)I:0") "pitfall.PitBoundsLengthKt#lastPlusOne([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#lastPlusOne([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#lastPlusOne([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#lastPlusOne([II)I:0") "pitfall.PitBoundsLengthKt#lastPlusOne([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLengthKt#lastPlusOne([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLengthKt#longAtLength([J)J"

achates_tv_active_leaf "active:pitfall.PitBoundsLengthKt#longAtLength([J)J:0" ["pitfall.PitBoundsLengthKt#longAtLength([J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLengthKt#longAtLength([J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLengthKt#longAtLength([J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLengthKt#longAtLength([J)J:0") "pitfall.PitBoundsLengthKt#longAtLength([J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLengthKt#longAtLength([J)J") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#longAtLength([J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#longAtLength([J)J:0") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#longAtLength([J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#longAtLength([J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLengthKt#longAtLength([J)J" (achates_tv_active% "active:pitfall.PitBoundsLengthKt#longAtLength([J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLengthKt#longAtLength([J)J" (achates_tv_active% "active:pitfall.PitBoundsLengthKt#longAtLength([J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLengthKt#longAtLength([J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLengthKt#longAtLength([J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLengthKt#longAtLength([J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#longAtLength([J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#longAtLength([J)J:0") "pitfall.PitBoundsLengthKt#longAtLength([J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#longAtLength([J)J:0") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#longAtLength([J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#longAtLength([J)J:0") "pitfall.PitBoundsLengthKt#longAtLength([J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLengthKt#longAtLength([J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLengthKt#loopOneTooFar([I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsLengthKt#loopOneTooFar([I)I:0" ["pitfall.PitBoundsLengthKt#loopOneTooFar([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLengthKt#loopOneTooFar([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLengthKt#loopOneTooFar([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLengthKt#loopOneTooFar([I)I:0") "pitfall.PitBoundsLengthKt#loopOneTooFar([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLengthKt#loopOneTooFar([I)I") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#loopOneTooFar([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#loopOneTooFar([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#loopOneTooFar([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#loopOneTooFar([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLengthKt#loopOneTooFar([I)I" (achates_tv_active% "active:pitfall.PitBoundsLengthKt#loopOneTooFar([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLengthKt#loopOneTooFar([I)I" (achates_tv_active% "active:pitfall.PitBoundsLengthKt#loopOneTooFar([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLengthKt#loopOneTooFar([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLengthKt#loopOneTooFar([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLengthKt#loopOneTooFar([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#loopOneTooFar([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#loopOneTooFar([I)I:0") "pitfall.PitBoundsLengthKt#loopOneTooFar([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#loopOneTooFar([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#loopOneTooFar([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#loopOneTooFar([I)I:0") "pitfall.PitBoundsLengthKt#loopOneTooFar([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLengthKt#loopOneTooFar([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLengthKt#otherLength([I[I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsLengthKt#otherLength([I[I)I:0" ["pitfall.PitBoundsLengthKt#otherLength([I[I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLengthKt#otherLength([I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLengthKt#otherLength([I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLengthKt#otherLength([I[I)I:0") "pitfall.PitBoundsLengthKt#otherLength([I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLengthKt#otherLength([I[I)I") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#otherLength([I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#otherLength([I[I)I:0") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#otherLength([I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#otherLength([I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLengthKt#otherLength([I[I)I" (achates_tv_active% "active:pitfall.PitBoundsLengthKt#otherLength([I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLengthKt#otherLength([I[I)I" (achates_tv_active% "active:pitfall.PitBoundsLengthKt#otherLength([I[I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLengthKt#otherLength([I[I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLengthKt#otherLength([I[I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLengthKt#otherLength([I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#otherLength([I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#otherLength([I[I)I:0") "pitfall.PitBoundsLengthKt#otherLength([I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#otherLength([I[I)I:0") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#otherLength([I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#otherLength([I[I)I:0") "pitfall.PitBoundsLengthKt#otherLength([I[I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLengthKt#otherLength([I[I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLengthKt#storeAtLength([I)V"

achates_tv_active_leaf "active:pitfall.PitBoundsLengthKt#storeAtLength([I)V:0" ["pitfall.PitBoundsLengthKt#storeAtLength([I)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLengthKt#storeAtLength([I)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLengthKt#storeAtLength([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLengthKt#storeAtLength([I)V:0") "pitfall.PitBoundsLengthKt#storeAtLength([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLengthKt#storeAtLength([I)V") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#storeAtLength([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#storeAtLength([I)V:0") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#storeAtLength([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#storeAtLength([I)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLengthKt#storeAtLength([I)V" (achates_tv_active% "active:pitfall.PitBoundsLengthKt#storeAtLength([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLengthKt#storeAtLength([I)V" (achates_tv_active% "active:pitfall.PitBoundsLengthKt#storeAtLength([I)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLengthKt#storeAtLength([I)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLengthKt#storeAtLength([I)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLengthKt#storeAtLength([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#storeAtLength([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#storeAtLength([I)V:0") "pitfall.PitBoundsLengthKt#storeAtLength([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#storeAtLength([I)V:0") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#storeAtLength([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLengthKt#storeAtLength([I)V:0") "pitfall.PitBoundsLengthKt#storeAtLength([I)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLengthKt#storeAtLength([I)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsLengthKt.fillOneTooFar.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitBoundsLengthKt.fillOneTooFar.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsLengthKt.fillOneTooFar.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsLengthKt.loopOneTooFar.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitBoundsLengthKt.loopOneTooFar.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsLengthKt.loopOneTooFar.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLengthKt#atLength([I)I" _root_.pitfall.PitBoundsLengthKt.atLength

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLengthKt#byteAtLength([B)I" _root_.pitfall.PitBoundsLengthKt.byteAtLength

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLengthKt#charAtLength([C)I" _root_.pitfall.PitBoundsLengthKt.charAtLength

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLengthKt#fillOneTooFar([I)V" _root_.pitfall.PitBoundsLengthKt.fillOneTooFar

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLengthKt#fresh(I)I" _root_.pitfall.PitBoundsLengthKt.fresh

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLengthKt#lastPlusOne([II)I" _root_.pitfall.PitBoundsLengthKt.lastPlusOne

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLengthKt#longAtLength([J)J" _root_.pitfall.PitBoundsLengthKt.longAtLength

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLengthKt#loopOneTooFar([I)I" _root_.pitfall.PitBoundsLengthKt.loopOneTooFar

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLengthKt#otherLength([I[I)I" _root_.pitfall.PitBoundsLengthKt.otherLength

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLengthKt#storeAtLength([I)V" _root_.pitfall.PitBoundsLengthKt.storeAtLength

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLengthKt#atLength([I)I" _root_.pitfall.PitBoundsLengthKt.atLength _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLengthKt#atLength([I)I" _root_.pitfall.PitBoundsLengthKt.atLength _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLengthKt#atLength([I)I"
-- tv-kinds: expr.alen,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLengthKt.atLength.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLengthKt#atLength([I)I" _root_.pitfall.PitBoundsLengthKt.atLength [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLengthKt#byteAtLength([B)I" _root_.pitfall.PitBoundsLengthKt.byteAtLength _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLengthKt#byteAtLength([B)I" _root_.pitfall.PitBoundsLengthKt.byteAtLength _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLengthKt#byteAtLength([B)I"
-- tv-kinds: expr.alen,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLengthKt.byteAtLength.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLengthKt#byteAtLength([B)I" _root_.pitfall.PitBoundsLengthKt.byteAtLength [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLengthKt#charAtLength([C)I" _root_.pitfall.PitBoundsLengthKt.charAtLength _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLengthKt#charAtLength([C)I" _root_.pitfall.PitBoundsLengthKt.charAtLength _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLengthKt#charAtLength([C)I"
-- tv-kinds: expr.alen,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.C,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLengthKt.charAtLength.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLengthKt#charAtLength([C)I" _root_.pitfall.PitBoundsLengthKt.charAtLength [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLengthKt#fillOneTooFar([I)V" _root_.pitfall.PitBoundsLengthKt.fillOneTooFar _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLengthKt#fillOneTooFar([I)V" _root_.pitfall.PitBoundsLengthKt.fillOneTooFar _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLengthKt#fillOneTooFar([I)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsLengthKt.fillOneTooFar.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLengthKt#fillOneTooFar([I)V" _root_.pitfall.PitBoundsLengthKt.fillOneTooFar [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLengthKt#fresh(I)I" _root_.pitfall.PitBoundsLengthKt.fresh _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLengthKt#fresh(I)I" _root_.pitfall.PitBoundsLengthKt.fresh _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLengthKt#fresh(I)I"
-- tv-kinds: expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLengthKt.fresh.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLengthKt#fresh(I)I" _root_.pitfall.PitBoundsLengthKt.fresh [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLengthKt#lastPlusOne([II)I" _root_.pitfall.PitBoundsLengthKt.lastPlusOne _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLengthKt#lastPlusOne([II)I" _root_.pitfall.PitBoundsLengthKt.lastPlusOne _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLengthKt#lastPlusOne([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLengthKt.lastPlusOne.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLengthKt#lastPlusOne([II)I" _root_.pitfall.PitBoundsLengthKt.lastPlusOne [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLengthKt#longAtLength([J)J" _root_.pitfall.PitBoundsLengthKt.longAtLength _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLengthKt#longAtLength([J)J" _root_.pitfall.PitBoundsLengthKt.longAtLength _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLengthKt#longAtLength([J)J"
-- tv-kinds: expr.alen,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.J,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLengthKt.longAtLength.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLengthKt#longAtLength([J)J" _root_.pitfall.PitBoundsLengthKt.longAtLength [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLengthKt#loopOneTooFar([I)I" _root_.pitfall.PitBoundsLengthKt.loopOneTooFar _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLengthKt#loopOneTooFar([I)I" _root_.pitfall.PitBoundsLengthKt.loopOneTooFar _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLengthKt#loopOneTooFar([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLengthKt.loopOneTooFar.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLengthKt#loopOneTooFar([I)I" _root_.pitfall.PitBoundsLengthKt.loopOneTooFar [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLengthKt#otherLength([I[I)I" _root_.pitfall.PitBoundsLengthKt.otherLength _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLengthKt#otherLength([I[I)I" _root_.pitfall.PitBoundsLengthKt.otherLength _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLengthKt#otherLength([I[I)I"
-- tv-kinds: expr.alen,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLengthKt.otherLength.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLengthKt#otherLength([I[I)I" _root_.pitfall.PitBoundsLengthKt.otherLength [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLengthKt#storeAtLength([I)V" _root_.pitfall.PitBoundsLengthKt.storeAtLength _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLengthKt#storeAtLength([I)V" _root_.pitfall.PitBoundsLengthKt.storeAtLength _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLengthKt#storeAtLength([I)V"
-- tv-kinds: expr.alen,expr.const,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsLengthKt.storeAtLength.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLengthKt#storeAtLength([I)V" _root_.pitfall.PitBoundsLengthKt.storeAtLength [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
