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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLength#atLength([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLength#byteAtLength([B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLength#charAtLength([C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLength#fillOneTooFar([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLength#fresh(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLength#lastPlusOne([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLength#longAtLength([J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLength#loopOneTooFar([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLength#otherLength([I[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsLength#storeAtLength([I)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLength#atLength([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLength#byteAtLength([B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLength#charAtLength([C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLength#fillOneTooFar([I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLength#fresh(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLength#lastPlusOne([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLength#longAtLength([J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLength#loopOneTooFar([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLength#otherLength([I[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLength#storeAtLength([I)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLength#atLength([I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsLength#atLength([I)I:0" ["pitfall.PitBoundsLength#atLength([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLength#atLength([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLength#atLength([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLength#atLength([I)I:0") "pitfall.PitBoundsLength#atLength([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLength#atLength([I)I") (achates_tv_active% "active:pitfall.PitBoundsLength#atLength([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#atLength([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsLength#atLength([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#atLength([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLength#atLength([I)I" (achates_tv_active% "active:pitfall.PitBoundsLength#atLength([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLength#atLength([I)I" (achates_tv_active% "active:pitfall.PitBoundsLength#atLength([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLength#atLength([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLength#atLength([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLength#atLength([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#atLength([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#atLength([I)I:0") "pitfall.PitBoundsLength#atLength([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#atLength([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsLength#atLength([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#atLength([I)I:0") "pitfall.PitBoundsLength#atLength([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLength#atLength([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLength#byteAtLength([B)I"

achates_tv_active_leaf "active:pitfall.PitBoundsLength#byteAtLength([B)I:0" ["pitfall.PitBoundsLength#byteAtLength([B)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLength#byteAtLength([B)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLength#byteAtLength([B)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLength#byteAtLength([B)I:0") "pitfall.PitBoundsLength#byteAtLength([B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLength#byteAtLength([B)I") (achates_tv_active% "active:pitfall.PitBoundsLength#byteAtLength([B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#byteAtLength([B)I:0") (achates_tv_active% "active:pitfall.PitBoundsLength#byteAtLength([B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#byteAtLength([B)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLength#byteAtLength([B)I" (achates_tv_active% "active:pitfall.PitBoundsLength#byteAtLength([B)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLength#byteAtLength([B)I" (achates_tv_active% "active:pitfall.PitBoundsLength#byteAtLength([B)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLength#byteAtLength([B)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLength#byteAtLength([B)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLength#byteAtLength([B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#byteAtLength([B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#byteAtLength([B)I:0") "pitfall.PitBoundsLength#byteAtLength([B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#byteAtLength([B)I:0") (achates_tv_active% "active:pitfall.PitBoundsLength#byteAtLength([B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#byteAtLength([B)I:0") "pitfall.PitBoundsLength#byteAtLength([B)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLength#byteAtLength([B)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLength#charAtLength([C)I"

achates_tv_active_leaf "active:pitfall.PitBoundsLength#charAtLength([C)I:0" ["pitfall.PitBoundsLength#charAtLength([C)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLength#charAtLength([C)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLength#charAtLength([C)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLength#charAtLength([C)I:0") "pitfall.PitBoundsLength#charAtLength([C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLength#charAtLength([C)I") (achates_tv_active% "active:pitfall.PitBoundsLength#charAtLength([C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#charAtLength([C)I:0") (achates_tv_active% "active:pitfall.PitBoundsLength#charAtLength([C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#charAtLength([C)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLength#charAtLength([C)I" (achates_tv_active% "active:pitfall.PitBoundsLength#charAtLength([C)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLength#charAtLength([C)I" (achates_tv_active% "active:pitfall.PitBoundsLength#charAtLength([C)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLength#charAtLength([C)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLength#charAtLength([C)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLength#charAtLength([C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#charAtLength([C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#charAtLength([C)I:0") "pitfall.PitBoundsLength#charAtLength([C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#charAtLength([C)I:0") (achates_tv_active% "active:pitfall.PitBoundsLength#charAtLength([C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#charAtLength([C)I:0") "pitfall.PitBoundsLength#charAtLength([C)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLength#charAtLength([C)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLength#fillOneTooFar([I)V"

achates_tv_active_leaf "active:pitfall.PitBoundsLength#fillOneTooFar([I)V:0" ["pitfall.PitBoundsLength#fillOneTooFar([I)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLength#fillOneTooFar([I)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLength#fillOneTooFar([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLength#fillOneTooFar([I)V:0") "pitfall.PitBoundsLength#fillOneTooFar([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLength#fillOneTooFar([I)V") (achates_tv_active% "active:pitfall.PitBoundsLength#fillOneTooFar([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#fillOneTooFar([I)V:0") (achates_tv_active% "active:pitfall.PitBoundsLength#fillOneTooFar([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#fillOneTooFar([I)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLength#fillOneTooFar([I)V" (achates_tv_active% "active:pitfall.PitBoundsLength#fillOneTooFar([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLength#fillOneTooFar([I)V" (achates_tv_active% "active:pitfall.PitBoundsLength#fillOneTooFar([I)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLength#fillOneTooFar([I)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLength#fillOneTooFar([I)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLength#fillOneTooFar([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#fillOneTooFar([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#fillOneTooFar([I)V:0") "pitfall.PitBoundsLength#fillOneTooFar([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#fillOneTooFar([I)V:0") (achates_tv_active% "active:pitfall.PitBoundsLength#fillOneTooFar([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#fillOneTooFar([I)V:0") "pitfall.PitBoundsLength#fillOneTooFar([I)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLength#fillOneTooFar([I)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLength#fresh(I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsLength#fresh(I)I:0" ["pitfall.PitBoundsLength#fresh(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLength#fresh(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLength#fresh(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLength#fresh(I)I:0") "pitfall.PitBoundsLength#fresh(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLength#fresh(I)I") (achates_tv_active% "active:pitfall.PitBoundsLength#fresh(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#fresh(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsLength#fresh(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#fresh(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLength#fresh(I)I" (achates_tv_active% "active:pitfall.PitBoundsLength#fresh(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLength#fresh(I)I" (achates_tv_active% "active:pitfall.PitBoundsLength#fresh(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLength#fresh(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLength#fresh(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLength#fresh(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#fresh(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#fresh(I)I:0") "pitfall.PitBoundsLength#fresh(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#fresh(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsLength#fresh(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#fresh(I)I:0") "pitfall.PitBoundsLength#fresh(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLength#fresh(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLength#lastPlusOne([II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsLength#lastPlusOne([II)I:0" ["pitfall.PitBoundsLength#lastPlusOne([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLength#lastPlusOne([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLength#lastPlusOne([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLength#lastPlusOne([II)I:0") "pitfall.PitBoundsLength#lastPlusOne([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLength#lastPlusOne([II)I") (achates_tv_active% "active:pitfall.PitBoundsLength#lastPlusOne([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#lastPlusOne([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsLength#lastPlusOne([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#lastPlusOne([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLength#lastPlusOne([II)I" (achates_tv_active% "active:pitfall.PitBoundsLength#lastPlusOne([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLength#lastPlusOne([II)I" (achates_tv_active% "active:pitfall.PitBoundsLength#lastPlusOne([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLength#lastPlusOne([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLength#lastPlusOne([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLength#lastPlusOne([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#lastPlusOne([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#lastPlusOne([II)I:0") "pitfall.PitBoundsLength#lastPlusOne([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#lastPlusOne([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsLength#lastPlusOne([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#lastPlusOne([II)I:0") "pitfall.PitBoundsLength#lastPlusOne([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLength#lastPlusOne([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLength#longAtLength([J)J"

achates_tv_active_leaf "active:pitfall.PitBoundsLength#longAtLength([J)J:0" ["pitfall.PitBoundsLength#longAtLength([J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLength#longAtLength([J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLength#longAtLength([J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLength#longAtLength([J)J:0") "pitfall.PitBoundsLength#longAtLength([J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLength#longAtLength([J)J") (achates_tv_active% "active:pitfall.PitBoundsLength#longAtLength([J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#longAtLength([J)J:0") (achates_tv_active% "active:pitfall.PitBoundsLength#longAtLength([J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#longAtLength([J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLength#longAtLength([J)J" (achates_tv_active% "active:pitfall.PitBoundsLength#longAtLength([J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLength#longAtLength([J)J" (achates_tv_active% "active:pitfall.PitBoundsLength#longAtLength([J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLength#longAtLength([J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLength#longAtLength([J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLength#longAtLength([J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#longAtLength([J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#longAtLength([J)J:0") "pitfall.PitBoundsLength#longAtLength([J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#longAtLength([J)J:0") (achates_tv_active% "active:pitfall.PitBoundsLength#longAtLength([J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#longAtLength([J)J:0") "pitfall.PitBoundsLength#longAtLength([J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLength#longAtLength([J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLength#loopOneTooFar([I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsLength#loopOneTooFar([I)I:0" ["pitfall.PitBoundsLength#loopOneTooFar([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLength#loopOneTooFar([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLength#loopOneTooFar([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLength#loopOneTooFar([I)I:0") "pitfall.PitBoundsLength#loopOneTooFar([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLength#loopOneTooFar([I)I") (achates_tv_active% "active:pitfall.PitBoundsLength#loopOneTooFar([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#loopOneTooFar([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsLength#loopOneTooFar([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#loopOneTooFar([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLength#loopOneTooFar([I)I" (achates_tv_active% "active:pitfall.PitBoundsLength#loopOneTooFar([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLength#loopOneTooFar([I)I" (achates_tv_active% "active:pitfall.PitBoundsLength#loopOneTooFar([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLength#loopOneTooFar([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLength#loopOneTooFar([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLength#loopOneTooFar([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#loopOneTooFar([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#loopOneTooFar([I)I:0") "pitfall.PitBoundsLength#loopOneTooFar([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#loopOneTooFar([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsLength#loopOneTooFar([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#loopOneTooFar([I)I:0") "pitfall.PitBoundsLength#loopOneTooFar([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLength#loopOneTooFar([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLength#otherLength([I[I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsLength#otherLength([I[I)I:0" ["pitfall.PitBoundsLength#otherLength([I[I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLength#otherLength([I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLength#otherLength([I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLength#otherLength([I[I)I:0") "pitfall.PitBoundsLength#otherLength([I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLength#otherLength([I[I)I") (achates_tv_active% "active:pitfall.PitBoundsLength#otherLength([I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#otherLength([I[I)I:0") (achates_tv_active% "active:pitfall.PitBoundsLength#otherLength([I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#otherLength([I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLength#otherLength([I[I)I" (achates_tv_active% "active:pitfall.PitBoundsLength#otherLength([I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLength#otherLength([I[I)I" (achates_tv_active% "active:pitfall.PitBoundsLength#otherLength([I[I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLength#otherLength([I[I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLength#otherLength([I[I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLength#otherLength([I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#otherLength([I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#otherLength([I[I)I:0") "pitfall.PitBoundsLength#otherLength([I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#otherLength([I[I)I:0") (achates_tv_active% "active:pitfall.PitBoundsLength#otherLength([I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#otherLength([I[I)I:0") "pitfall.PitBoundsLength#otherLength([I[I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLength#otherLength([I[I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsLength#storeAtLength([I)V"

achates_tv_active_leaf "active:pitfall.PitBoundsLength#storeAtLength([I)V:0" ["pitfall.PitBoundsLength#storeAtLength([I)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsLength#storeAtLength([I)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsLength#storeAtLength([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsLength#storeAtLength([I)V:0") "pitfall.PitBoundsLength#storeAtLength([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsLength#storeAtLength([I)V") (achates_tv_active% "active:pitfall.PitBoundsLength#storeAtLength([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#storeAtLength([I)V:0") (achates_tv_active% "active:pitfall.PitBoundsLength#storeAtLength([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#storeAtLength([I)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsLength#storeAtLength([I)V" (achates_tv_active% "active:pitfall.PitBoundsLength#storeAtLength([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsLength#storeAtLength([I)V" (achates_tv_active% "active:pitfall.PitBoundsLength#storeAtLength([I)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsLength#storeAtLength([I)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsLength#storeAtLength([I)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsLength#storeAtLength([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#storeAtLength([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#storeAtLength([I)V:0") "pitfall.PitBoundsLength#storeAtLength([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#storeAtLength([I)V:0") (achates_tv_active% "active:pitfall.PitBoundsLength#storeAtLength([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsLength#storeAtLength([I)V:0") "pitfall.PitBoundsLength#storeAtLength([I)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsLength#storeAtLength([I)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsLength.fillOneTooFar.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitBoundsLength.fillOneTooFar.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsLength.fillOneTooFar.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsLength.loopOneTooFar.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitBoundsLength.loopOneTooFar.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitBoundsLength.loopOneTooFar.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLength#atLength([I)I" _root_.pitfall.PitBoundsLength.atLength

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLength#byteAtLength([B)I" _root_.pitfall.PitBoundsLength.byteAtLength

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLength#charAtLength([C)I" _root_.pitfall.PitBoundsLength.charAtLength

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLength#fillOneTooFar([I)V" _root_.pitfall.PitBoundsLength.fillOneTooFar

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLength#fresh(I)I" _root_.pitfall.PitBoundsLength.fresh

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLength#lastPlusOne([II)I" _root_.pitfall.PitBoundsLength.lastPlusOne

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLength#longAtLength([J)J" _root_.pitfall.PitBoundsLength.longAtLength

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLength#loopOneTooFar([I)I" _root_.pitfall.PitBoundsLength.loopOneTooFar

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLength#otherLength([I[I)I" _root_.pitfall.PitBoundsLength.otherLength

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsLength#storeAtLength([I)V" _root_.pitfall.PitBoundsLength.storeAtLength

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLength#atLength([I)I" _root_.pitfall.PitBoundsLength.atLength _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLength#atLength([I)I" _root_.pitfall.PitBoundsLength.atLength _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLength#atLength([I)I"
-- tv-kinds: expr.alen,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLength.atLength.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLength#atLength([I)I" _root_.pitfall.PitBoundsLength.atLength [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLength#byteAtLength([B)I" _root_.pitfall.PitBoundsLength.byteAtLength _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLength#byteAtLength([B)I" _root_.pitfall.PitBoundsLength.byteAtLength _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLength#byteAtLength([B)I"
-- tv-kinds: expr.alen,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLength.byteAtLength.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLength#byteAtLength([B)I" _root_.pitfall.PitBoundsLength.byteAtLength [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLength#charAtLength([C)I" _root_.pitfall.PitBoundsLength.charAtLength _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLength#charAtLength([C)I" _root_.pitfall.PitBoundsLength.charAtLength _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLength#charAtLength([C)I"
-- tv-kinds: expr.alen,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.C,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLength.charAtLength.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLength#charAtLength([C)I" _root_.pitfall.PitBoundsLength.charAtLength [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLength#fillOneTooFar([I)V" _root_.pitfall.PitBoundsLength.fillOneTooFar _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLength#fillOneTooFar([I)V" _root_.pitfall.PitBoundsLength.fillOneTooFar _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLength#fillOneTooFar([I)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsLength.fillOneTooFar.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLength#fillOneTooFar([I)V" _root_.pitfall.PitBoundsLength.fillOneTooFar [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLength#fresh(I)I" _root_.pitfall.PitBoundsLength.fresh _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLength#fresh(I)I" _root_.pitfall.PitBoundsLength.fresh _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLength#fresh(I)I"
-- tv-kinds: expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLength.fresh.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLength#fresh(I)I" _root_.pitfall.PitBoundsLength.fresh [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLength#lastPlusOne([II)I" _root_.pitfall.PitBoundsLength.lastPlusOne _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLength#lastPlusOne([II)I" _root_.pitfall.PitBoundsLength.lastPlusOne _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLength#lastPlusOne([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLength.lastPlusOne.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLength#lastPlusOne([II)I" _root_.pitfall.PitBoundsLength.lastPlusOne [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLength#longAtLength([J)J" _root_.pitfall.PitBoundsLength.longAtLength _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLength#longAtLength([J)J" _root_.pitfall.PitBoundsLength.longAtLength _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLength#longAtLength([J)J"
-- tv-kinds: expr.alen,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.J,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLength.longAtLength.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLength#longAtLength([J)J" _root_.pitfall.PitBoundsLength.longAtLength [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLength#loopOneTooFar([I)I" _root_.pitfall.PitBoundsLength.loopOneTooFar _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLength#loopOneTooFar([I)I" _root_.pitfall.PitBoundsLength.loopOneTooFar _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLength#loopOneTooFar([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLength.loopOneTooFar.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLength#loopOneTooFar([I)I" _root_.pitfall.PitBoundsLength.loopOneTooFar [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLength#otherLength([I[I)I" _root_.pitfall.PitBoundsLength.otherLength _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLength#otherLength([I[I)I" _root_.pitfall.PitBoundsLength.otherLength _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLength#otherLength([I[I)I"
-- tv-kinds: expr.alen,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsLength.otherLength.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLength#otherLength([I[I)I" _root_.pitfall.PitBoundsLength.otherLength [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLength#storeAtLength([I)V" _root_.pitfall.PitBoundsLength.storeAtLength _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsLength#storeAtLength([I)V" _root_.pitfall.PitBoundsLength.storeAtLength _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsLength#storeAtLength([I)V"
-- tv-kinds: expr.alen,expr.const,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsLength.storeAtLength.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsLength#storeAtLength([I)V" _root_.pitfall.PitBoundsLength.storeAtLength [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
