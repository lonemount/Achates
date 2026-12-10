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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLongKt#fill(IJ)[J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLongKt#load([JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLongKt#lowWord([JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLongKt#store([JIJ)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLongKt#storeLoad([JIJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLongKt#sum([J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLongKt#swap([JII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrLongKt#zeroInit(I)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLongKt#fill(IJ)[J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLongKt#load([JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLongKt#lowWord([JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLongKt#store([JIJ)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLongKt#storeLoad([JIJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLongKt#sum([J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLongKt#swap([JII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLongKt#zeroInit(I)J"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLongKt#fill(IJ)[J"

achates_tv_active_leaf "active:spec.ArrLongKt#fill(IJ)[J:0" ["spec.ArrLongKt#fill(IJ)[J"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLongKt#fill(IJ)[J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLongKt#fill(IJ)[J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLongKt#fill(IJ)[J:0") "spec.ArrLongKt#fill(IJ)[J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLongKt#fill(IJ)[J") (achates_tv_active% "active:spec.ArrLongKt#fill(IJ)[J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#fill(IJ)[J:0") (achates_tv_active% "active:spec.ArrLongKt#fill(IJ)[J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#fill(IJ)[J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLongKt#fill(IJ)[J" (achates_tv_active% "active:spec.ArrLongKt#fill(IJ)[J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLongKt#fill(IJ)[J" (achates_tv_active% "active:spec.ArrLongKt#fill(IJ)[J:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLongKt#fill(IJ)[J"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLongKt#fill(IJ)[J"

achates_tv_route_record _root_.Ir.doc "spec.ArrLongKt#fill(IJ)[J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#fill(IJ)[J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#fill(IJ)[J:0") "spec.ArrLongKt#fill(IJ)[J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#fill(IJ)[J:0") (achates_tv_active% "active:spec.ArrLongKt#fill(IJ)[J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#fill(IJ)[J:0") "spec.ArrLongKt#fill(IJ)[J"

achates_tv_words _root_.Ir.doc "spec.ArrLongKt#fill(IJ)[J"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLongKt#load([JI)J"

achates_tv_active_leaf "active:spec.ArrLongKt#load([JI)J:0" ["spec.ArrLongKt#load([JI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLongKt#load([JI)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLongKt#load([JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLongKt#load([JI)J:0") "spec.ArrLongKt#load([JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLongKt#load([JI)J") (achates_tv_active% "active:spec.ArrLongKt#load([JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#load([JI)J:0") (achates_tv_active% "active:spec.ArrLongKt#load([JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#load([JI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLongKt#load([JI)J" (achates_tv_active% "active:spec.ArrLongKt#load([JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLongKt#load([JI)J" (achates_tv_active% "active:spec.ArrLongKt#load([JI)J:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLongKt#load([JI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLongKt#load([JI)J"

achates_tv_route_record _root_.Ir.doc "spec.ArrLongKt#load([JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#load([JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#load([JI)J:0") "spec.ArrLongKt#load([JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#load([JI)J:0") (achates_tv_active% "active:spec.ArrLongKt#load([JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#load([JI)J:0") "spec.ArrLongKt#load([JI)J"

achates_tv_words _root_.Ir.doc "spec.ArrLongKt#load([JI)J"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLongKt#lowWord([JJ)J"

achates_tv_active_leaf "active:spec.ArrLongKt#lowWord([JJ)J:0" ["spec.ArrLongKt#lowWord([JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLongKt#lowWord([JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLongKt#lowWord([JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLongKt#lowWord([JJ)J:0") "spec.ArrLongKt#lowWord([JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLongKt#lowWord([JJ)J") (achates_tv_active% "active:spec.ArrLongKt#lowWord([JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#lowWord([JJ)J:0") (achates_tv_active% "active:spec.ArrLongKt#lowWord([JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#lowWord([JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLongKt#lowWord([JJ)J" (achates_tv_active% "active:spec.ArrLongKt#lowWord([JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLongKt#lowWord([JJ)J" (achates_tv_active% "active:spec.ArrLongKt#lowWord([JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLongKt#lowWord([JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLongKt#lowWord([JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.ArrLongKt#lowWord([JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#lowWord([JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#lowWord([JJ)J:0") "spec.ArrLongKt#lowWord([JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#lowWord([JJ)J:0") (achates_tv_active% "active:spec.ArrLongKt#lowWord([JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#lowWord([JJ)J:0") "spec.ArrLongKt#lowWord([JJ)J"

achates_tv_words _root_.Ir.doc "spec.ArrLongKt#lowWord([JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLongKt#store([JIJ)V"

achates_tv_active_leaf "active:spec.ArrLongKt#store([JIJ)V:0" ["spec.ArrLongKt#store([JIJ)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLongKt#store([JIJ)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLongKt#store([JIJ)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLongKt#store([JIJ)V:0") "spec.ArrLongKt#store([JIJ)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLongKt#store([JIJ)V") (achates_tv_active% "active:spec.ArrLongKt#store([JIJ)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#store([JIJ)V:0") (achates_tv_active% "active:spec.ArrLongKt#store([JIJ)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#store([JIJ)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLongKt#store([JIJ)V" (achates_tv_active% "active:spec.ArrLongKt#store([JIJ)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLongKt#store([JIJ)V" (achates_tv_active% "active:spec.ArrLongKt#store([JIJ)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLongKt#store([JIJ)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLongKt#store([JIJ)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrLongKt#store([JIJ)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#store([JIJ)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#store([JIJ)V:0") "spec.ArrLongKt#store([JIJ)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#store([JIJ)V:0") (achates_tv_active% "active:spec.ArrLongKt#store([JIJ)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#store([JIJ)V:0") "spec.ArrLongKt#store([JIJ)V"

achates_tv_words _root_.Ir.doc "spec.ArrLongKt#store([JIJ)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLongKt#storeLoad([JIJ)J"

achates_tv_active_leaf "active:spec.ArrLongKt#storeLoad([JIJ)J:0" ["spec.ArrLongKt#storeLoad([JIJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLongKt#storeLoad([JIJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLongKt#storeLoad([JIJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLongKt#storeLoad([JIJ)J:0") "spec.ArrLongKt#storeLoad([JIJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLongKt#storeLoad([JIJ)J") (achates_tv_active% "active:spec.ArrLongKt#storeLoad([JIJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#storeLoad([JIJ)J:0") (achates_tv_active% "active:spec.ArrLongKt#storeLoad([JIJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#storeLoad([JIJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLongKt#storeLoad([JIJ)J" (achates_tv_active% "active:spec.ArrLongKt#storeLoad([JIJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLongKt#storeLoad([JIJ)J" (achates_tv_active% "active:spec.ArrLongKt#storeLoad([JIJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLongKt#storeLoad([JIJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLongKt#storeLoad([JIJ)J"

achates_tv_route_record _root_.Ir.doc "spec.ArrLongKt#storeLoad([JIJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#storeLoad([JIJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#storeLoad([JIJ)J:0") "spec.ArrLongKt#storeLoad([JIJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#storeLoad([JIJ)J:0") (achates_tv_active% "active:spec.ArrLongKt#storeLoad([JIJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#storeLoad([JIJ)J:0") "spec.ArrLongKt#storeLoad([JIJ)J"

achates_tv_words _root_.Ir.doc "spec.ArrLongKt#storeLoad([JIJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLongKt#sum([J)J"

achates_tv_active_leaf "active:spec.ArrLongKt#sum([J)J:0" ["spec.ArrLongKt#sum([J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLongKt#sum([J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLongKt#sum([J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLongKt#sum([J)J:0") "spec.ArrLongKt#sum([J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLongKt#sum([J)J") (achates_tv_active% "active:spec.ArrLongKt#sum([J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#sum([J)J:0") (achates_tv_active% "active:spec.ArrLongKt#sum([J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#sum([J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLongKt#sum([J)J" (achates_tv_active% "active:spec.ArrLongKt#sum([J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLongKt#sum([J)J" (achates_tv_active% "active:spec.ArrLongKt#sum([J)J:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLongKt#sum([J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLongKt#sum([J)J"

achates_tv_route_record _root_.Ir.doc "spec.ArrLongKt#sum([J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#sum([J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#sum([J)J:0") "spec.ArrLongKt#sum([J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#sum([J)J:0") (achates_tv_active% "active:spec.ArrLongKt#sum([J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#sum([J)J:0") "spec.ArrLongKt#sum([J)J"

achates_tv_words _root_.Ir.doc "spec.ArrLongKt#sum([J)J"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLongKt#swap([JII)V"

achates_tv_active_leaf "active:spec.ArrLongKt#swap([JII)V:0" ["spec.ArrLongKt#swap([JII)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLongKt#swap([JII)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLongKt#swap([JII)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLongKt#swap([JII)V:0") "spec.ArrLongKt#swap([JII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLongKt#swap([JII)V") (achates_tv_active% "active:spec.ArrLongKt#swap([JII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#swap([JII)V:0") (achates_tv_active% "active:spec.ArrLongKt#swap([JII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#swap([JII)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLongKt#swap([JII)V" (achates_tv_active% "active:spec.ArrLongKt#swap([JII)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLongKt#swap([JII)V" (achates_tv_active% "active:spec.ArrLongKt#swap([JII)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLongKt#swap([JII)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLongKt#swap([JII)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrLongKt#swap([JII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#swap([JII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#swap([JII)V:0") "spec.ArrLongKt#swap([JII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#swap([JII)V:0") (achates_tv_active% "active:spec.ArrLongKt#swap([JII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#swap([JII)V:0") "spec.ArrLongKt#swap([JII)V"

achates_tv_words _root_.Ir.doc "spec.ArrLongKt#swap([JII)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrLongKt#zeroInit(I)J"

achates_tv_active_leaf "active:spec.ArrLongKt#zeroInit(I)J:0" ["spec.ArrLongKt#zeroInit(I)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrLongKt#zeroInit(I)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrLongKt#zeroInit(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrLongKt#zeroInit(I)J:0") "spec.ArrLongKt#zeroInit(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrLongKt#zeroInit(I)J") (achates_tv_active% "active:spec.ArrLongKt#zeroInit(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#zeroInit(I)J:0") (achates_tv_active% "active:spec.ArrLongKt#zeroInit(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#zeroInit(I)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrLongKt#zeroInit(I)J" (achates_tv_active% "active:spec.ArrLongKt#zeroInit(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrLongKt#zeroInit(I)J" (achates_tv_active% "active:spec.ArrLongKt#zeroInit(I)J:0")

achates_tv_reads _root_.Ir.doc "spec.ArrLongKt#zeroInit(I)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrLongKt#zeroInit(I)J"

achates_tv_route_record _root_.Ir.doc "spec.ArrLongKt#zeroInit(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#zeroInit(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#zeroInit(I)J:0") "spec.ArrLongKt#zeroInit(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#zeroInit(I)J:0") (achates_tv_active% "active:spec.ArrLongKt#zeroInit(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrLongKt#zeroInit(I)J:0") "spec.ArrLongKt#zeroInit(I)J"

achates_tv_words _root_.Ir.doc "spec.ArrLongKt#zeroInit(I)J"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrLongKt.fill.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ArrLongKt.fill.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrLongKt.fill.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrLongKt.sum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ArrLongKt.sum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrLongKt.sum.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrLongKt.zeroInit.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ArrLongKt.zeroInit.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrLongKt.zeroInit.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLongKt#fill(IJ)[J" _root_.spec.ArrLongKt.fill

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLongKt#load([JI)J" _root_.spec.ArrLongKt.load

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLongKt#lowWord([JJ)J" _root_.spec.ArrLongKt.lowWord

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLongKt#store([JIJ)V" _root_.spec.ArrLongKt.store

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLongKt#storeLoad([JIJ)J" _root_.spec.ArrLongKt.storeLoad

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLongKt#sum([J)J" _root_.spec.ArrLongKt.sum

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLongKt#swap([JII)V" _root_.spec.ArrLongKt.swap

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrLongKt#zeroInit(I)J" _root_.spec.ArrLongKt.zeroInit

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLongKt#fill(IJ)[J" _root_.spec.ArrLongKt.fill _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLongKt#fill(IJ)[J" _root_.spec.ArrLongKt.fill _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLongKt#fill(IJ)[J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,expr.newarray,op.i2l,op.iadd,op.icmpge,op.ladd,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.ArrLongKt.fill.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLongKt#fill(IJ)[J" _root_.spec.ArrLongKt.fill [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLongKt#load([JI)J" _root_.spec.ArrLongKt.load _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLongKt#load([JI)J" _root_.spec.ArrLongKt.load _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLongKt#load([JI)J"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.ArrLongKt.load.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLongKt#load([JI)J" _root_.spec.ArrLongKt.load [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLongKt#lowWord([JJ)J" _root_.spec.ArrLongKt.lowWord _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLongKt#lowWord([JJ)J" _root_.spec.ArrLongKt.lowWord _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLongKt#lowWord([JJ)J"
-- tv-kinds: expr.conv,expr.load,op.l2i,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.J,type.arr
-- tv-covered: yes
theorem spec.ArrLongKt.lowWord.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLongKt#lowWord([JJ)J" _root_.spec.ArrLongKt.lowWord [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLongKt#store([JIJ)V" _root_.spec.ArrLongKt.store _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLongKt#store([JIJ)V" _root_.spec.ArrLongKt.store _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLongKt#store([JIJ)V"
-- tv-kinds: expr.load,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrLongKt.store.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLongKt#store([JIJ)V" _root_.spec.ArrLongKt.store [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLongKt#storeLoad([JIJ)J" _root_.spec.ArrLongKt.storeLoad _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLongKt#storeLoad([JIJ)J" _root_.spec.ArrLongKt.storeLoad _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLongKt#storeLoad([JIJ)J"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrLongKt.storeLoad.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLongKt#storeLoad([JIJ)J" _root_.spec.ArrLongKt.storeLoad [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLongKt#sum([J)J" _root_.spec.ArrLongKt.sum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLongKt#sum([J)J" _root_.spec.ArrLongKt.sum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLongKt#sum([J)J"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.ladd,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.ArrLongKt.sum.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLongKt#sum([J)J" _root_.spec.ArrLongKt.sum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLongKt#swap([JII)V" _root_.spec.ArrLongKt.swap _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLongKt#swap([JII)V" _root_.spec.ArrLongKt.swap _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLongKt#swap([JII)V"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrLongKt.swap.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLongKt#swap([JII)V" _root_.spec.ArrLongKt.swap [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLongKt#zeroInit(I)J" _root_.spec.ArrLongKt.zeroInit _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrLongKt#zeroInit(I)J" _root_.spec.ArrLongKt.zeroInit _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrLongKt#zeroInit(I)J"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,expr.newarray,op.i2l,op.iadd,op.icmpge,op.ladd,op.lor,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.ArrLongKt.zeroInit.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrLongKt#zeroInit(I)J" _root_.spec.ArrLongKt.zeroInit [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
