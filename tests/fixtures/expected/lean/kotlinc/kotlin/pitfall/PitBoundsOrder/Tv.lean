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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsOrderKt#compoundLoadFirst([III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsOrderKt#indexBeforeValue([III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsOrderKt#loadsLeftToRight([I[III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsOrderKt#nullBeforeBounds(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsOrderKt#nullLength(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsOrderKt#nullLoadIndexFirst(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsOrderKt#nullStoreValueFirst(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsOrderKt#sizeBeforeIndex([III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsOrderKt#storeLeftIndexFirst([I[III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsOrderKt#valueBeforeCheck([III)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrderKt#compoundLoadFirst([III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrderKt#indexBeforeValue([III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrderKt#loadsLeftToRight([I[III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrderKt#nullBeforeBounds(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrderKt#nullLength(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrderKt#nullLoadIndexFirst(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrderKt#nullStoreValueFirst(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrderKt#sizeBeforeIndex([III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrderKt#storeLeftIndexFirst([I[III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrderKt#valueBeforeCheck([III)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsOrderKt#compoundLoadFirst([III)V"

achates_tv_active_leaf "active:pitfall.PitBoundsOrderKt#compoundLoadFirst([III)V:0" ["pitfall.PitBoundsOrderKt#compoundLoadFirst([III)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsOrderKt#compoundLoadFirst([III)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsOrderKt#compoundLoadFirst([III)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsOrderKt#compoundLoadFirst([III)V:0") "pitfall.PitBoundsOrderKt#compoundLoadFirst([III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsOrderKt#compoundLoadFirst([III)V") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#compoundLoadFirst([III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#compoundLoadFirst([III)V:0") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#compoundLoadFirst([III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#compoundLoadFirst([III)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsOrderKt#compoundLoadFirst([III)V" (achates_tv_active% "active:pitfall.PitBoundsOrderKt#compoundLoadFirst([III)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsOrderKt#compoundLoadFirst([III)V" (achates_tv_active% "active:pitfall.PitBoundsOrderKt#compoundLoadFirst([III)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsOrderKt#compoundLoadFirst([III)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsOrderKt#compoundLoadFirst([III)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsOrderKt#compoundLoadFirst([III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#compoundLoadFirst([III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#compoundLoadFirst([III)V:0") "pitfall.PitBoundsOrderKt#compoundLoadFirst([III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#compoundLoadFirst([III)V:0") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#compoundLoadFirst([III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#compoundLoadFirst([III)V:0") "pitfall.PitBoundsOrderKt#compoundLoadFirst([III)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsOrderKt#compoundLoadFirst([III)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsOrderKt#indexBeforeValue([III)V"

achates_tv_active_leaf "active:pitfall.PitBoundsOrderKt#indexBeforeValue([III)V:0" ["pitfall.PitBoundsOrderKt#indexBeforeValue([III)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsOrderKt#indexBeforeValue([III)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsOrderKt#indexBeforeValue([III)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsOrderKt#indexBeforeValue([III)V:0") "pitfall.PitBoundsOrderKt#indexBeforeValue([III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsOrderKt#indexBeforeValue([III)V") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#indexBeforeValue([III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#indexBeforeValue([III)V:0") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#indexBeforeValue([III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#indexBeforeValue([III)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsOrderKt#indexBeforeValue([III)V" (achates_tv_active% "active:pitfall.PitBoundsOrderKt#indexBeforeValue([III)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsOrderKt#indexBeforeValue([III)V" (achates_tv_active% "active:pitfall.PitBoundsOrderKt#indexBeforeValue([III)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsOrderKt#indexBeforeValue([III)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsOrderKt#indexBeforeValue([III)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsOrderKt#indexBeforeValue([III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#indexBeforeValue([III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#indexBeforeValue([III)V:0") "pitfall.PitBoundsOrderKt#indexBeforeValue([III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#indexBeforeValue([III)V:0") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#indexBeforeValue([III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#indexBeforeValue([III)V:0") "pitfall.PitBoundsOrderKt#indexBeforeValue([III)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsOrderKt#indexBeforeValue([III)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsOrderKt#loadsLeftToRight([I[III)I"

achates_tv_active_leaf "active:pitfall.PitBoundsOrderKt#loadsLeftToRight([I[III)I:0" ["pitfall.PitBoundsOrderKt#loadsLeftToRight([I[III)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsOrderKt#loadsLeftToRight([I[III)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsOrderKt#loadsLeftToRight([I[III)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsOrderKt#loadsLeftToRight([I[III)I:0") "pitfall.PitBoundsOrderKt#loadsLeftToRight([I[III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsOrderKt#loadsLeftToRight([I[III)I") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#loadsLeftToRight([I[III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#loadsLeftToRight([I[III)I:0") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#loadsLeftToRight([I[III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#loadsLeftToRight([I[III)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsOrderKt#loadsLeftToRight([I[III)I" (achates_tv_active% "active:pitfall.PitBoundsOrderKt#loadsLeftToRight([I[III)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsOrderKt#loadsLeftToRight([I[III)I" (achates_tv_active% "active:pitfall.PitBoundsOrderKt#loadsLeftToRight([I[III)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsOrderKt#loadsLeftToRight([I[III)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsOrderKt#loadsLeftToRight([I[III)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsOrderKt#loadsLeftToRight([I[III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#loadsLeftToRight([I[III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#loadsLeftToRight([I[III)I:0") "pitfall.PitBoundsOrderKt#loadsLeftToRight([I[III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#loadsLeftToRight([I[III)I:0") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#loadsLeftToRight([I[III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#loadsLeftToRight([I[III)I:0") "pitfall.PitBoundsOrderKt#loadsLeftToRight([I[III)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsOrderKt#loadsLeftToRight([I[III)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullBeforeBounds(I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsOrderKt#nullBeforeBounds(I)I:0" ["pitfall.PitBoundsOrderKt#nullBeforeBounds(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullBeforeBounds(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullBeforeBounds(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullBeforeBounds(I)I:0") "pitfall.PitBoundsOrderKt#nullBeforeBounds(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullBeforeBounds(I)I") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullBeforeBounds(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullBeforeBounds(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullBeforeBounds(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullBeforeBounds(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullBeforeBounds(I)I" (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullBeforeBounds(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullBeforeBounds(I)I" (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullBeforeBounds(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullBeforeBounds(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullBeforeBounds(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullBeforeBounds(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullBeforeBounds(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullBeforeBounds(I)I:0") "pitfall.PitBoundsOrderKt#nullBeforeBounds(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullBeforeBounds(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullBeforeBounds(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullBeforeBounds(I)I:0") "pitfall.PitBoundsOrderKt#nullBeforeBounds(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullBeforeBounds(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullLength(I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsOrderKt#nullLength(I)I:0" ["pitfall.PitBoundsOrderKt#nullLength(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullLength(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullLength(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullLength(I)I:0") "pitfall.PitBoundsOrderKt#nullLength(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullLength(I)I") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullLength(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullLength(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullLength(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullLength(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullLength(I)I" (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullLength(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullLength(I)I" (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullLength(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullLength(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullLength(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullLength(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullLength(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullLength(I)I:0") "pitfall.PitBoundsOrderKt#nullLength(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullLength(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullLength(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullLength(I)I:0") "pitfall.PitBoundsOrderKt#nullLength(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullLength(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullLoadIndexFirst(I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsOrderKt#nullLoadIndexFirst(I)I:0" ["pitfall.PitBoundsOrderKt#nullLoadIndexFirst(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullLoadIndexFirst(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullLoadIndexFirst(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullLoadIndexFirst(I)I:0") "pitfall.PitBoundsOrderKt#nullLoadIndexFirst(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullLoadIndexFirst(I)I") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullLoadIndexFirst(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullLoadIndexFirst(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullLoadIndexFirst(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullLoadIndexFirst(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullLoadIndexFirst(I)I" (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullLoadIndexFirst(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullLoadIndexFirst(I)I" (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullLoadIndexFirst(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullLoadIndexFirst(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullLoadIndexFirst(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullLoadIndexFirst(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullLoadIndexFirst(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullLoadIndexFirst(I)I:0") "pitfall.PitBoundsOrderKt#nullLoadIndexFirst(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullLoadIndexFirst(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullLoadIndexFirst(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullLoadIndexFirst(I)I:0") "pitfall.PitBoundsOrderKt#nullLoadIndexFirst(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullLoadIndexFirst(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullStoreValueFirst(I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsOrderKt#nullStoreValueFirst(I)I:0" ["pitfall.PitBoundsOrderKt#nullStoreValueFirst(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullStoreValueFirst(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullStoreValueFirst(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullStoreValueFirst(I)I:0") "pitfall.PitBoundsOrderKt#nullStoreValueFirst(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullStoreValueFirst(I)I") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullStoreValueFirst(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullStoreValueFirst(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullStoreValueFirst(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullStoreValueFirst(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullStoreValueFirst(I)I" (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullStoreValueFirst(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullStoreValueFirst(I)I" (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullStoreValueFirst(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullStoreValueFirst(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullStoreValueFirst(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullStoreValueFirst(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullStoreValueFirst(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullStoreValueFirst(I)I:0") "pitfall.PitBoundsOrderKt#nullStoreValueFirst(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullStoreValueFirst(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullStoreValueFirst(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#nullStoreValueFirst(I)I:0") "pitfall.PitBoundsOrderKt#nullStoreValueFirst(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullStoreValueFirst(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsOrderKt#sizeBeforeIndex([III)I"

achates_tv_active_leaf "active:pitfall.PitBoundsOrderKt#sizeBeforeIndex([III)I:0" ["pitfall.PitBoundsOrderKt#sizeBeforeIndex([III)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsOrderKt#sizeBeforeIndex([III)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsOrderKt#sizeBeforeIndex([III)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsOrderKt#sizeBeforeIndex([III)I:0") "pitfall.PitBoundsOrderKt#sizeBeforeIndex([III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsOrderKt#sizeBeforeIndex([III)I") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#sizeBeforeIndex([III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#sizeBeforeIndex([III)I:0") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#sizeBeforeIndex([III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#sizeBeforeIndex([III)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsOrderKt#sizeBeforeIndex([III)I" (achates_tv_active% "active:pitfall.PitBoundsOrderKt#sizeBeforeIndex([III)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsOrderKt#sizeBeforeIndex([III)I" (achates_tv_active% "active:pitfall.PitBoundsOrderKt#sizeBeforeIndex([III)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsOrderKt#sizeBeforeIndex([III)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsOrderKt#sizeBeforeIndex([III)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsOrderKt#sizeBeforeIndex([III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#sizeBeforeIndex([III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#sizeBeforeIndex([III)I:0") "pitfall.PitBoundsOrderKt#sizeBeforeIndex([III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#sizeBeforeIndex([III)I:0") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#sizeBeforeIndex([III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#sizeBeforeIndex([III)I:0") "pitfall.PitBoundsOrderKt#sizeBeforeIndex([III)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsOrderKt#sizeBeforeIndex([III)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsOrderKt#storeLeftIndexFirst([I[III)V"

achates_tv_active_leaf "active:pitfall.PitBoundsOrderKt#storeLeftIndexFirst([I[III)V:0" ["pitfall.PitBoundsOrderKt#storeLeftIndexFirst([I[III)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsOrderKt#storeLeftIndexFirst([I[III)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsOrderKt#storeLeftIndexFirst([I[III)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsOrderKt#storeLeftIndexFirst([I[III)V:0") "pitfall.PitBoundsOrderKt#storeLeftIndexFirst([I[III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsOrderKt#storeLeftIndexFirst([I[III)V") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#storeLeftIndexFirst([I[III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#storeLeftIndexFirst([I[III)V:0") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#storeLeftIndexFirst([I[III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#storeLeftIndexFirst([I[III)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsOrderKt#storeLeftIndexFirst([I[III)V" (achates_tv_active% "active:pitfall.PitBoundsOrderKt#storeLeftIndexFirst([I[III)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsOrderKt#storeLeftIndexFirst([I[III)V" (achates_tv_active% "active:pitfall.PitBoundsOrderKt#storeLeftIndexFirst([I[III)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsOrderKt#storeLeftIndexFirst([I[III)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsOrderKt#storeLeftIndexFirst([I[III)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsOrderKt#storeLeftIndexFirst([I[III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#storeLeftIndexFirst([I[III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#storeLeftIndexFirst([I[III)V:0") "pitfall.PitBoundsOrderKt#storeLeftIndexFirst([I[III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#storeLeftIndexFirst([I[III)V:0") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#storeLeftIndexFirst([I[III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#storeLeftIndexFirst([I[III)V:0") "pitfall.PitBoundsOrderKt#storeLeftIndexFirst([I[III)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsOrderKt#storeLeftIndexFirst([I[III)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsOrderKt#valueBeforeCheck([III)V"

achates_tv_active_leaf "active:pitfall.PitBoundsOrderKt#valueBeforeCheck([III)V:0" ["pitfall.PitBoundsOrderKt#valueBeforeCheck([III)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsOrderKt#valueBeforeCheck([III)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsOrderKt#valueBeforeCheck([III)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsOrderKt#valueBeforeCheck([III)V:0") "pitfall.PitBoundsOrderKt#valueBeforeCheck([III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsOrderKt#valueBeforeCheck([III)V") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#valueBeforeCheck([III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#valueBeforeCheck([III)V:0") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#valueBeforeCheck([III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#valueBeforeCheck([III)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsOrderKt#valueBeforeCheck([III)V" (achates_tv_active% "active:pitfall.PitBoundsOrderKt#valueBeforeCheck([III)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsOrderKt#valueBeforeCheck([III)V" (achates_tv_active% "active:pitfall.PitBoundsOrderKt#valueBeforeCheck([III)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsOrderKt#valueBeforeCheck([III)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsOrderKt#valueBeforeCheck([III)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsOrderKt#valueBeforeCheck([III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#valueBeforeCheck([III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#valueBeforeCheck([III)V:0") "pitfall.PitBoundsOrderKt#valueBeforeCheck([III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#valueBeforeCheck([III)V:0") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#valueBeforeCheck([III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrderKt#valueBeforeCheck([III)V:0") "pitfall.PitBoundsOrderKt#valueBeforeCheck([III)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsOrderKt#valueBeforeCheck([III)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsOrderKt#compoundLoadFirst([III)V" _root_.pitfall.PitBoundsOrderKt.compoundLoadFirst

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsOrderKt#indexBeforeValue([III)V" _root_.pitfall.PitBoundsOrderKt.indexBeforeValue

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsOrderKt#loadsLeftToRight([I[III)I" _root_.pitfall.PitBoundsOrderKt.loadsLeftToRight

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullBeforeBounds(I)I" _root_.pitfall.PitBoundsOrderKt.nullBeforeBounds

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullLength(I)I" _root_.pitfall.PitBoundsOrderKt.nullLength

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullLoadIndexFirst(I)I" _root_.pitfall.PitBoundsOrderKt.nullLoadIndexFirst

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullStoreValueFirst(I)I" _root_.pitfall.PitBoundsOrderKt.nullStoreValueFirst

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsOrderKt#sizeBeforeIndex([III)I" _root_.pitfall.PitBoundsOrderKt.sizeBeforeIndex

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsOrderKt#storeLeftIndexFirst([I[III)V" _root_.pitfall.PitBoundsOrderKt.storeLeftIndexFirst

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsOrderKt#valueBeforeCheck([III)V" _root_.pitfall.PitBoundsOrderKt.valueBeforeCheck

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrderKt#compoundLoadFirst([III)V" _root_.pitfall.PitBoundsOrderKt.compoundLoadFirst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrderKt#compoundLoadFirst([III)V" _root_.pitfall.PitBoundsOrderKt.compoundLoadFirst _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsOrderKt#compoundLoadFirst([III)V"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.idiv,place.elem,place.local,stmt.assign,stmt.check.divisor,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsOrderKt.compoundLoadFirst.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsOrderKt#compoundLoadFirst([III)V" _root_.pitfall.PitBoundsOrderKt.compoundLoadFirst [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrderKt#indexBeforeValue([III)V" _root_.pitfall.PitBoundsOrderKt.indexBeforeValue _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrderKt#indexBeforeValue([III)V" _root_.pitfall.PitBoundsOrderKt.indexBeforeValue _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsOrderKt#indexBeforeValue([III)V"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.elem,place.local,stmt.assign,stmt.check.divisor,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsOrderKt.indexBeforeValue.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsOrderKt#indexBeforeValue([III)V" _root_.pitfall.PitBoundsOrderKt.indexBeforeValue [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrderKt#loadsLeftToRight([I[III)I" _root_.pitfall.PitBoundsOrderKt.loadsLeftToRight _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrderKt#loadsLeftToRight([I[III)I" _root_.pitfall.PitBoundsOrderKt.loadsLeftToRight _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsOrderKt#loadsLeftToRight([I[III)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsOrderKt.loadsLeftToRight.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsOrderKt#loadsLeftToRight([I[III)I" _root_.pitfall.PitBoundsOrderKt.loadsLeftToRight [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrderKt#nullBeforeBounds(I)I" _root_.pitfall.PitBoundsOrderKt.nullBeforeBounds _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrderKt#nullBeforeBounds(I)I" _root_.pitfall.PitBoundsOrderKt.nullBeforeBounds _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsOrderKt#nullBeforeBounds(I)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsOrderKt.nullBeforeBounds.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullBeforeBounds(I)I" _root_.pitfall.PitBoundsOrderKt.nullBeforeBounds [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrderKt#nullLength(I)I" _root_.pitfall.PitBoundsOrderKt.nullLength _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrderKt#nullLength(I)I" _root_.pitfall.PitBoundsOrderKt.nullLength _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsOrderKt#nullLength(I)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsOrderKt.nullLength.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullLength(I)I" _root_.pitfall.PitBoundsOrderKt.nullLength [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrderKt#nullLoadIndexFirst(I)I" _root_.pitfall.PitBoundsOrderKt.nullLoadIndexFirst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrderKt#nullLoadIndexFirst(I)I" _root_.pitfall.PitBoundsOrderKt.nullLoadIndexFirst _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsOrderKt#nullLoadIndexFirst(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,place.elem,place.local,stmt.assign,stmt.check.divisor,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsOrderKt.nullLoadIndexFirst.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullLoadIndexFirst(I)I" _root_.pitfall.PitBoundsOrderKt.nullLoadIndexFirst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrderKt#nullStoreValueFirst(I)I" _root_.pitfall.PitBoundsOrderKt.nullStoreValueFirst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrderKt#nullStoreValueFirst(I)I" _root_.pitfall.PitBoundsOrderKt.nullStoreValueFirst _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsOrderKt#nullStoreValueFirst(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,place.elem,place.local,stmt.assign,stmt.check.divisor,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsOrderKt.nullStoreValueFirst.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsOrderKt#nullStoreValueFirst(I)I" _root_.pitfall.PitBoundsOrderKt.nullStoreValueFirst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrderKt#sizeBeforeIndex([III)I" _root_.pitfall.PitBoundsOrderKt.sizeBeforeIndex _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrderKt#sizeBeforeIndex([III)I" _root_.pitfall.PitBoundsOrderKt.sizeBeforeIndex _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsOrderKt#sizeBeforeIndex([III)I"
-- tv-kinds: expr.alen,expr.binop,expr.load,expr.newarray,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsOrderKt.sizeBeforeIndex.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsOrderKt#sizeBeforeIndex([III)I" _root_.pitfall.PitBoundsOrderKt.sizeBeforeIndex [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrderKt#storeLeftIndexFirst([I[III)V" _root_.pitfall.PitBoundsOrderKt.storeLeftIndexFirst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrderKt#storeLeftIndexFirst([I[III)V" _root_.pitfall.PitBoundsOrderKt.storeLeftIndexFirst _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsOrderKt#storeLeftIndexFirst([I[III)V"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsOrderKt.storeLeftIndexFirst.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsOrderKt#storeLeftIndexFirst([I[III)V" _root_.pitfall.PitBoundsOrderKt.storeLeftIndexFirst [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrderKt#valueBeforeCheck([III)V" _root_.pitfall.PitBoundsOrderKt.valueBeforeCheck _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrderKt#valueBeforeCheck([III)V" _root_.pitfall.PitBoundsOrderKt.valueBeforeCheck _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsOrderKt#valueBeforeCheck([III)V"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,place.elem,place.local,stmt.check.divisor,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsOrderKt.valueBeforeCheck.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsOrderKt#valueBeforeCheck([III)V" _root_.pitfall.PitBoundsOrderKt.valueBeforeCheck [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
