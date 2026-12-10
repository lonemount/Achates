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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsOrder#compoundLoadFirst([III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsOrder#indexBeforeValue([III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsOrder#loadsLeftToRight([I[III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsOrder#nullBeforeBounds(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsOrder#nullLength(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsOrder#nullLoadIndexFirst(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsOrder#nullStoreValueFirst(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsOrder#sizeBeforeIndex([III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsOrder#storeLeftIndexFirst([I[III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsOrder#valueBeforeCheck([III)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrder#compoundLoadFirst([III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrder#indexBeforeValue([III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrder#loadsLeftToRight([I[III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrder#nullBeforeBounds(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrder#nullLength(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrder#nullLoadIndexFirst(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrder#nullStoreValueFirst(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrder#sizeBeforeIndex([III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrder#storeLeftIndexFirst([I[III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrder#valueBeforeCheck([III)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsOrder#compoundLoadFirst([III)V"

achates_tv_active_leaf "active:pitfall.PitBoundsOrder#compoundLoadFirst([III)V:0" ["pitfall.PitBoundsOrder#compoundLoadFirst([III)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsOrder#compoundLoadFirst([III)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsOrder#compoundLoadFirst([III)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsOrder#compoundLoadFirst([III)V:0") "pitfall.PitBoundsOrder#compoundLoadFirst([III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsOrder#compoundLoadFirst([III)V") (achates_tv_active% "active:pitfall.PitBoundsOrder#compoundLoadFirst([III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#compoundLoadFirst([III)V:0") (achates_tv_active% "active:pitfall.PitBoundsOrder#compoundLoadFirst([III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#compoundLoadFirst([III)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsOrder#compoundLoadFirst([III)V" (achates_tv_active% "active:pitfall.PitBoundsOrder#compoundLoadFirst([III)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsOrder#compoundLoadFirst([III)V" (achates_tv_active% "active:pitfall.PitBoundsOrder#compoundLoadFirst([III)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsOrder#compoundLoadFirst([III)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsOrder#compoundLoadFirst([III)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsOrder#compoundLoadFirst([III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#compoundLoadFirst([III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#compoundLoadFirst([III)V:0") "pitfall.PitBoundsOrder#compoundLoadFirst([III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#compoundLoadFirst([III)V:0") (achates_tv_active% "active:pitfall.PitBoundsOrder#compoundLoadFirst([III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#compoundLoadFirst([III)V:0") "pitfall.PitBoundsOrder#compoundLoadFirst([III)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsOrder#compoundLoadFirst([III)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsOrder#indexBeforeValue([III)V"

achates_tv_active_leaf "active:pitfall.PitBoundsOrder#indexBeforeValue([III)V:0" ["pitfall.PitBoundsOrder#indexBeforeValue([III)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsOrder#indexBeforeValue([III)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsOrder#indexBeforeValue([III)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsOrder#indexBeforeValue([III)V:0") "pitfall.PitBoundsOrder#indexBeforeValue([III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsOrder#indexBeforeValue([III)V") (achates_tv_active% "active:pitfall.PitBoundsOrder#indexBeforeValue([III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#indexBeforeValue([III)V:0") (achates_tv_active% "active:pitfall.PitBoundsOrder#indexBeforeValue([III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#indexBeforeValue([III)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsOrder#indexBeforeValue([III)V" (achates_tv_active% "active:pitfall.PitBoundsOrder#indexBeforeValue([III)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsOrder#indexBeforeValue([III)V" (achates_tv_active% "active:pitfall.PitBoundsOrder#indexBeforeValue([III)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsOrder#indexBeforeValue([III)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsOrder#indexBeforeValue([III)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsOrder#indexBeforeValue([III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#indexBeforeValue([III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#indexBeforeValue([III)V:0") "pitfall.PitBoundsOrder#indexBeforeValue([III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#indexBeforeValue([III)V:0") (achates_tv_active% "active:pitfall.PitBoundsOrder#indexBeforeValue([III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#indexBeforeValue([III)V:0") "pitfall.PitBoundsOrder#indexBeforeValue([III)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsOrder#indexBeforeValue([III)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsOrder#loadsLeftToRight([I[III)I"

achates_tv_active_leaf "active:pitfall.PitBoundsOrder#loadsLeftToRight([I[III)I:0" ["pitfall.PitBoundsOrder#loadsLeftToRight([I[III)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsOrder#loadsLeftToRight([I[III)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsOrder#loadsLeftToRight([I[III)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsOrder#loadsLeftToRight([I[III)I:0") "pitfall.PitBoundsOrder#loadsLeftToRight([I[III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsOrder#loadsLeftToRight([I[III)I") (achates_tv_active% "active:pitfall.PitBoundsOrder#loadsLeftToRight([I[III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#loadsLeftToRight([I[III)I:0") (achates_tv_active% "active:pitfall.PitBoundsOrder#loadsLeftToRight([I[III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#loadsLeftToRight([I[III)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsOrder#loadsLeftToRight([I[III)I" (achates_tv_active% "active:pitfall.PitBoundsOrder#loadsLeftToRight([I[III)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsOrder#loadsLeftToRight([I[III)I" (achates_tv_active% "active:pitfall.PitBoundsOrder#loadsLeftToRight([I[III)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsOrder#loadsLeftToRight([I[III)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsOrder#loadsLeftToRight([I[III)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsOrder#loadsLeftToRight([I[III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#loadsLeftToRight([I[III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#loadsLeftToRight([I[III)I:0") "pitfall.PitBoundsOrder#loadsLeftToRight([I[III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#loadsLeftToRight([I[III)I:0") (achates_tv_active% "active:pitfall.PitBoundsOrder#loadsLeftToRight([I[III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#loadsLeftToRight([I[III)I:0") "pitfall.PitBoundsOrder#loadsLeftToRight([I[III)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsOrder#loadsLeftToRight([I[III)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsOrder#nullBeforeBounds(I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsOrder#nullBeforeBounds(I)I:0" ["pitfall.PitBoundsOrder#nullBeforeBounds(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsOrder#nullBeforeBounds(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsOrder#nullBeforeBounds(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsOrder#nullBeforeBounds(I)I:0") "pitfall.PitBoundsOrder#nullBeforeBounds(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsOrder#nullBeforeBounds(I)I") (achates_tv_active% "active:pitfall.PitBoundsOrder#nullBeforeBounds(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#nullBeforeBounds(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsOrder#nullBeforeBounds(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#nullBeforeBounds(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsOrder#nullBeforeBounds(I)I" (achates_tv_active% "active:pitfall.PitBoundsOrder#nullBeforeBounds(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsOrder#nullBeforeBounds(I)I" (achates_tv_active% "active:pitfall.PitBoundsOrder#nullBeforeBounds(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsOrder#nullBeforeBounds(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsOrder#nullBeforeBounds(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsOrder#nullBeforeBounds(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#nullBeforeBounds(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#nullBeforeBounds(I)I:0") "pitfall.PitBoundsOrder#nullBeforeBounds(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#nullBeforeBounds(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsOrder#nullBeforeBounds(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#nullBeforeBounds(I)I:0") "pitfall.PitBoundsOrder#nullBeforeBounds(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsOrder#nullBeforeBounds(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsOrder#nullLength(I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsOrder#nullLength(I)I:0" ["pitfall.PitBoundsOrder#nullLength(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsOrder#nullLength(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsOrder#nullLength(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsOrder#nullLength(I)I:0") "pitfall.PitBoundsOrder#nullLength(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsOrder#nullLength(I)I") (achates_tv_active% "active:pitfall.PitBoundsOrder#nullLength(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#nullLength(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsOrder#nullLength(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#nullLength(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsOrder#nullLength(I)I" (achates_tv_active% "active:pitfall.PitBoundsOrder#nullLength(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsOrder#nullLength(I)I" (achates_tv_active% "active:pitfall.PitBoundsOrder#nullLength(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsOrder#nullLength(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsOrder#nullLength(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsOrder#nullLength(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#nullLength(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#nullLength(I)I:0") "pitfall.PitBoundsOrder#nullLength(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#nullLength(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsOrder#nullLength(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#nullLength(I)I:0") "pitfall.PitBoundsOrder#nullLength(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsOrder#nullLength(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsOrder#nullLoadIndexFirst(I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsOrder#nullLoadIndexFirst(I)I:0" ["pitfall.PitBoundsOrder#nullLoadIndexFirst(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsOrder#nullLoadIndexFirst(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsOrder#nullLoadIndexFirst(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsOrder#nullLoadIndexFirst(I)I:0") "pitfall.PitBoundsOrder#nullLoadIndexFirst(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsOrder#nullLoadIndexFirst(I)I") (achates_tv_active% "active:pitfall.PitBoundsOrder#nullLoadIndexFirst(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#nullLoadIndexFirst(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsOrder#nullLoadIndexFirst(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#nullLoadIndexFirst(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsOrder#nullLoadIndexFirst(I)I" (achates_tv_active% "active:pitfall.PitBoundsOrder#nullLoadIndexFirst(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsOrder#nullLoadIndexFirst(I)I" (achates_tv_active% "active:pitfall.PitBoundsOrder#nullLoadIndexFirst(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsOrder#nullLoadIndexFirst(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsOrder#nullLoadIndexFirst(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsOrder#nullLoadIndexFirst(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#nullLoadIndexFirst(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#nullLoadIndexFirst(I)I:0") "pitfall.PitBoundsOrder#nullLoadIndexFirst(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#nullLoadIndexFirst(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsOrder#nullLoadIndexFirst(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#nullLoadIndexFirst(I)I:0") "pitfall.PitBoundsOrder#nullLoadIndexFirst(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsOrder#nullLoadIndexFirst(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsOrder#nullStoreValueFirst(I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsOrder#nullStoreValueFirst(I)I:0" ["pitfall.PitBoundsOrder#nullStoreValueFirst(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsOrder#nullStoreValueFirst(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsOrder#nullStoreValueFirst(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsOrder#nullStoreValueFirst(I)I:0") "pitfall.PitBoundsOrder#nullStoreValueFirst(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsOrder#nullStoreValueFirst(I)I") (achates_tv_active% "active:pitfall.PitBoundsOrder#nullStoreValueFirst(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#nullStoreValueFirst(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsOrder#nullStoreValueFirst(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#nullStoreValueFirst(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsOrder#nullStoreValueFirst(I)I" (achates_tv_active% "active:pitfall.PitBoundsOrder#nullStoreValueFirst(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsOrder#nullStoreValueFirst(I)I" (achates_tv_active% "active:pitfall.PitBoundsOrder#nullStoreValueFirst(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsOrder#nullStoreValueFirst(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsOrder#nullStoreValueFirst(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsOrder#nullStoreValueFirst(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#nullStoreValueFirst(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#nullStoreValueFirst(I)I:0") "pitfall.PitBoundsOrder#nullStoreValueFirst(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#nullStoreValueFirst(I)I:0") (achates_tv_active% "active:pitfall.PitBoundsOrder#nullStoreValueFirst(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#nullStoreValueFirst(I)I:0") "pitfall.PitBoundsOrder#nullStoreValueFirst(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsOrder#nullStoreValueFirst(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsOrder#sizeBeforeIndex([III)I"

achates_tv_active_leaf "active:pitfall.PitBoundsOrder#sizeBeforeIndex([III)I:0" ["pitfall.PitBoundsOrder#sizeBeforeIndex([III)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsOrder#sizeBeforeIndex([III)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsOrder#sizeBeforeIndex([III)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsOrder#sizeBeforeIndex([III)I:0") "pitfall.PitBoundsOrder#sizeBeforeIndex([III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsOrder#sizeBeforeIndex([III)I") (achates_tv_active% "active:pitfall.PitBoundsOrder#sizeBeforeIndex([III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#sizeBeforeIndex([III)I:0") (achates_tv_active% "active:pitfall.PitBoundsOrder#sizeBeforeIndex([III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#sizeBeforeIndex([III)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsOrder#sizeBeforeIndex([III)I" (achates_tv_active% "active:pitfall.PitBoundsOrder#sizeBeforeIndex([III)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsOrder#sizeBeforeIndex([III)I" (achates_tv_active% "active:pitfall.PitBoundsOrder#sizeBeforeIndex([III)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsOrder#sizeBeforeIndex([III)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsOrder#sizeBeforeIndex([III)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsOrder#sizeBeforeIndex([III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#sizeBeforeIndex([III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#sizeBeforeIndex([III)I:0") "pitfall.PitBoundsOrder#sizeBeforeIndex([III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#sizeBeforeIndex([III)I:0") (achates_tv_active% "active:pitfall.PitBoundsOrder#sizeBeforeIndex([III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#sizeBeforeIndex([III)I:0") "pitfall.PitBoundsOrder#sizeBeforeIndex([III)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsOrder#sizeBeforeIndex([III)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsOrder#storeLeftIndexFirst([I[III)V"

achates_tv_active_leaf "active:pitfall.PitBoundsOrder#storeLeftIndexFirst([I[III)V:0" ["pitfall.PitBoundsOrder#storeLeftIndexFirst([I[III)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsOrder#storeLeftIndexFirst([I[III)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsOrder#storeLeftIndexFirst([I[III)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsOrder#storeLeftIndexFirst([I[III)V:0") "pitfall.PitBoundsOrder#storeLeftIndexFirst([I[III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsOrder#storeLeftIndexFirst([I[III)V") (achates_tv_active% "active:pitfall.PitBoundsOrder#storeLeftIndexFirst([I[III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#storeLeftIndexFirst([I[III)V:0") (achates_tv_active% "active:pitfall.PitBoundsOrder#storeLeftIndexFirst([I[III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#storeLeftIndexFirst([I[III)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsOrder#storeLeftIndexFirst([I[III)V" (achates_tv_active% "active:pitfall.PitBoundsOrder#storeLeftIndexFirst([I[III)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsOrder#storeLeftIndexFirst([I[III)V" (achates_tv_active% "active:pitfall.PitBoundsOrder#storeLeftIndexFirst([I[III)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsOrder#storeLeftIndexFirst([I[III)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsOrder#storeLeftIndexFirst([I[III)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsOrder#storeLeftIndexFirst([I[III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#storeLeftIndexFirst([I[III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#storeLeftIndexFirst([I[III)V:0") "pitfall.PitBoundsOrder#storeLeftIndexFirst([I[III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#storeLeftIndexFirst([I[III)V:0") (achates_tv_active% "active:pitfall.PitBoundsOrder#storeLeftIndexFirst([I[III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#storeLeftIndexFirst([I[III)V:0") "pitfall.PitBoundsOrder#storeLeftIndexFirst([I[III)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsOrder#storeLeftIndexFirst([I[III)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsOrder#valueBeforeCheck([III)V"

achates_tv_active_leaf "active:pitfall.PitBoundsOrder#valueBeforeCheck([III)V:0" ["pitfall.PitBoundsOrder#valueBeforeCheck([III)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsOrder#valueBeforeCheck([III)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsOrder#valueBeforeCheck([III)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsOrder#valueBeforeCheck([III)V:0") "pitfall.PitBoundsOrder#valueBeforeCheck([III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsOrder#valueBeforeCheck([III)V") (achates_tv_active% "active:pitfall.PitBoundsOrder#valueBeforeCheck([III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#valueBeforeCheck([III)V:0") (achates_tv_active% "active:pitfall.PitBoundsOrder#valueBeforeCheck([III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#valueBeforeCheck([III)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsOrder#valueBeforeCheck([III)V" (achates_tv_active% "active:pitfall.PitBoundsOrder#valueBeforeCheck([III)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsOrder#valueBeforeCheck([III)V" (achates_tv_active% "active:pitfall.PitBoundsOrder#valueBeforeCheck([III)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsOrder#valueBeforeCheck([III)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsOrder#valueBeforeCheck([III)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsOrder#valueBeforeCheck([III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#valueBeforeCheck([III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#valueBeforeCheck([III)V:0") "pitfall.PitBoundsOrder#valueBeforeCheck([III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#valueBeforeCheck([III)V:0") (achates_tv_active% "active:pitfall.PitBoundsOrder#valueBeforeCheck([III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsOrder#valueBeforeCheck([III)V:0") "pitfall.PitBoundsOrder#valueBeforeCheck([III)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsOrder#valueBeforeCheck([III)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsOrder#compoundLoadFirst([III)V" _root_.pitfall.PitBoundsOrder.compoundLoadFirst

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsOrder#indexBeforeValue([III)V" _root_.pitfall.PitBoundsOrder.indexBeforeValue

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsOrder#loadsLeftToRight([I[III)I" _root_.pitfall.PitBoundsOrder.loadsLeftToRight

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsOrder#nullBeforeBounds(I)I" _root_.pitfall.PitBoundsOrder.nullBeforeBounds

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsOrder#nullLength(I)I" _root_.pitfall.PitBoundsOrder.nullLength

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsOrder#nullLoadIndexFirst(I)I" _root_.pitfall.PitBoundsOrder.nullLoadIndexFirst

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsOrder#nullStoreValueFirst(I)I" _root_.pitfall.PitBoundsOrder.nullStoreValueFirst

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsOrder#sizeBeforeIndex([III)I" _root_.pitfall.PitBoundsOrder.sizeBeforeIndex

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsOrder#storeLeftIndexFirst([I[III)V" _root_.pitfall.PitBoundsOrder.storeLeftIndexFirst

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsOrder#valueBeforeCheck([III)V" _root_.pitfall.PitBoundsOrder.valueBeforeCheck

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrder#compoundLoadFirst([III)V" _root_.pitfall.PitBoundsOrder.compoundLoadFirst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrder#compoundLoadFirst([III)V" _root_.pitfall.PitBoundsOrder.compoundLoadFirst _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsOrder#compoundLoadFirst([III)V"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.idiv,place.elem,place.local,stmt.assign,stmt.check.divisor,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsOrder.compoundLoadFirst.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsOrder#compoundLoadFirst([III)V" _root_.pitfall.PitBoundsOrder.compoundLoadFirst [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrder#indexBeforeValue([III)V" _root_.pitfall.PitBoundsOrder.indexBeforeValue _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrder#indexBeforeValue([III)V" _root_.pitfall.PitBoundsOrder.indexBeforeValue _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsOrder#indexBeforeValue([III)V"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.elem,place.local,stmt.assign,stmt.check.divisor,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsOrder.indexBeforeValue.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsOrder#indexBeforeValue([III)V" _root_.pitfall.PitBoundsOrder.indexBeforeValue [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrder#loadsLeftToRight([I[III)I" _root_.pitfall.PitBoundsOrder.loadsLeftToRight _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrder#loadsLeftToRight([I[III)I" _root_.pitfall.PitBoundsOrder.loadsLeftToRight _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsOrder#loadsLeftToRight([I[III)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsOrder.loadsLeftToRight.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsOrder#loadsLeftToRight([I[III)I" _root_.pitfall.PitBoundsOrder.loadsLeftToRight [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrder#nullBeforeBounds(I)I" _root_.pitfall.PitBoundsOrder.nullBeforeBounds _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrder#nullBeforeBounds(I)I" _root_.pitfall.PitBoundsOrder.nullBeforeBounds _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsOrder#nullBeforeBounds(I)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsOrder.nullBeforeBounds.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsOrder#nullBeforeBounds(I)I" _root_.pitfall.PitBoundsOrder.nullBeforeBounds [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrder#nullLength(I)I" _root_.pitfall.PitBoundsOrder.nullLength _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrder#nullLength(I)I" _root_.pitfall.PitBoundsOrder.nullLength _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsOrder#nullLength(I)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsOrder.nullLength.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsOrder#nullLength(I)I" _root_.pitfall.PitBoundsOrder.nullLength [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrder#nullLoadIndexFirst(I)I" _root_.pitfall.PitBoundsOrder.nullLoadIndexFirst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrder#nullLoadIndexFirst(I)I" _root_.pitfall.PitBoundsOrder.nullLoadIndexFirst _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsOrder#nullLoadIndexFirst(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,place.elem,place.local,stmt.assign,stmt.check.divisor,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsOrder.nullLoadIndexFirst.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsOrder#nullLoadIndexFirst(I)I" _root_.pitfall.PitBoundsOrder.nullLoadIndexFirst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrder#nullStoreValueFirst(I)I" _root_.pitfall.PitBoundsOrder.nullStoreValueFirst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrder#nullStoreValueFirst(I)I" _root_.pitfall.PitBoundsOrder.nullStoreValueFirst _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsOrder#nullStoreValueFirst(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,place.elem,place.local,stmt.assign,stmt.check.divisor,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsOrder.nullStoreValueFirst.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsOrder#nullStoreValueFirst(I)I" _root_.pitfall.PitBoundsOrder.nullStoreValueFirst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrder#sizeBeforeIndex([III)I" _root_.pitfall.PitBoundsOrder.sizeBeforeIndex _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrder#sizeBeforeIndex([III)I" _root_.pitfall.PitBoundsOrder.sizeBeforeIndex _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsOrder#sizeBeforeIndex([III)I"
-- tv-kinds: expr.alen,expr.binop,expr.load,expr.newarray,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsOrder.sizeBeforeIndex.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsOrder#sizeBeforeIndex([III)I" _root_.pitfall.PitBoundsOrder.sizeBeforeIndex [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrder#storeLeftIndexFirst([I[III)V" _root_.pitfall.PitBoundsOrder.storeLeftIndexFirst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrder#storeLeftIndexFirst([I[III)V" _root_.pitfall.PitBoundsOrder.storeLeftIndexFirst _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsOrder#storeLeftIndexFirst([I[III)V"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsOrder.storeLeftIndexFirst.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsOrder#storeLeftIndexFirst([I[III)V" _root_.pitfall.PitBoundsOrder.storeLeftIndexFirst [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrder#valueBeforeCheck([III)V" _root_.pitfall.PitBoundsOrder.valueBeforeCheck _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsOrder#valueBeforeCheck([III)V" _root_.pitfall.PitBoundsOrder.valueBeforeCheck _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsOrder#valueBeforeCheck([III)V"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,place.elem,place.local,stmt.check.divisor,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsOrder.valueBeforeCheck.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsOrder#valueBeforeCheck([III)V" _root_.pitfall.PitBoundsOrder.valueBeforeCheck [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
