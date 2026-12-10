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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstStringToExnKt#check(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstStringToExnKt#emptyMessage(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstStringToExnKt#inLoop([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstStringToExnKt#noMessage(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstStringToExnKt#oddText(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstStringToExnKt#sameTextTwice(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConstStringToExnKt#twoMessages(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstStringToExnKt#check(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstStringToExnKt#emptyMessage(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstStringToExnKt#inLoop([I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstStringToExnKt#noMessage(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstStringToExnKt#oddText(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstStringToExnKt#sameTextTwice(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstStringToExnKt#twoMessages(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConstStringToExnKt#check(I)I"

achates_tv_active_leaf "active:spec.ConstStringToExnKt#check(I)I:0" ["spec.ConstStringToExnKt#check(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstStringToExnKt#check(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstStringToExnKt#check(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstStringToExnKt#check(I)I:0") "spec.ConstStringToExnKt#check(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstStringToExnKt#check(I)I") (achates_tv_active% "active:spec.ConstStringToExnKt#check(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#check(I)I:0") (achates_tv_active% "active:spec.ConstStringToExnKt#check(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#check(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstStringToExnKt#check(I)I" (achates_tv_active% "active:spec.ConstStringToExnKt#check(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstStringToExnKt#check(I)I" (achates_tv_active% "active:spec.ConstStringToExnKt#check(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConstStringToExnKt#check(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstStringToExnKt#check(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ConstStringToExnKt#check(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#check(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#check(I)I:0") "spec.ConstStringToExnKt#check(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#check(I)I:0") (achates_tv_active% "active:spec.ConstStringToExnKt#check(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#check(I)I:0") "spec.ConstStringToExnKt#check(I)I"

achates_tv_words _root_.Ir.doc "spec.ConstStringToExnKt#check(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConstStringToExnKt#emptyMessage(I)I"

achates_tv_active_leaf "active:spec.ConstStringToExnKt#emptyMessage(I)I:0" ["spec.ConstStringToExnKt#emptyMessage(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstStringToExnKt#emptyMessage(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstStringToExnKt#emptyMessage(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstStringToExnKt#emptyMessage(I)I:0") "spec.ConstStringToExnKt#emptyMessage(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstStringToExnKt#emptyMessage(I)I") (achates_tv_active% "active:spec.ConstStringToExnKt#emptyMessage(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#emptyMessage(I)I:0") (achates_tv_active% "active:spec.ConstStringToExnKt#emptyMessage(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#emptyMessage(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstStringToExnKt#emptyMessage(I)I" (achates_tv_active% "active:spec.ConstStringToExnKt#emptyMessage(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstStringToExnKt#emptyMessage(I)I" (achates_tv_active% "active:spec.ConstStringToExnKt#emptyMessage(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConstStringToExnKt#emptyMessage(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstStringToExnKt#emptyMessage(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ConstStringToExnKt#emptyMessage(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#emptyMessage(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#emptyMessage(I)I:0") "spec.ConstStringToExnKt#emptyMessage(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#emptyMessage(I)I:0") (achates_tv_active% "active:spec.ConstStringToExnKt#emptyMessage(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#emptyMessage(I)I:0") "spec.ConstStringToExnKt#emptyMessage(I)I"

achates_tv_words _root_.Ir.doc "spec.ConstStringToExnKt#emptyMessage(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConstStringToExnKt#inLoop([I)V"

achates_tv_active_leaf "active:spec.ConstStringToExnKt#inLoop([I)V:0" ["spec.ConstStringToExnKt#inLoop([I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstStringToExnKt#inLoop([I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstStringToExnKt#inLoop([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstStringToExnKt#inLoop([I)V:0") "spec.ConstStringToExnKt#inLoop([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstStringToExnKt#inLoop([I)V") (achates_tv_active% "active:spec.ConstStringToExnKt#inLoop([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#inLoop([I)V:0") (achates_tv_active% "active:spec.ConstStringToExnKt#inLoop([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#inLoop([I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstStringToExnKt#inLoop([I)V" (achates_tv_active% "active:spec.ConstStringToExnKt#inLoop([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstStringToExnKt#inLoop([I)V" (achates_tv_active% "active:spec.ConstStringToExnKt#inLoop([I)V:0")

achates_tv_reads _root_.Ir.doc "spec.ConstStringToExnKt#inLoop([I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstStringToExnKt#inLoop([I)V"

achates_tv_route_record _root_.Ir.doc "spec.ConstStringToExnKt#inLoop([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#inLoop([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#inLoop([I)V:0") "spec.ConstStringToExnKt#inLoop([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#inLoop([I)V:0") (achates_tv_active% "active:spec.ConstStringToExnKt#inLoop([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#inLoop([I)V:0") "spec.ConstStringToExnKt#inLoop([I)V"

achates_tv_words _root_.Ir.doc "spec.ConstStringToExnKt#inLoop([I)V"

achates_tv_activation_root _root_.Ir.doc "spec.ConstStringToExnKt#noMessage(I)I"

achates_tv_active_leaf "active:spec.ConstStringToExnKt#noMessage(I)I:0" ["spec.ConstStringToExnKt#noMessage(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstStringToExnKt#noMessage(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstStringToExnKt#noMessage(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstStringToExnKt#noMessage(I)I:0") "spec.ConstStringToExnKt#noMessage(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstStringToExnKt#noMessage(I)I") (achates_tv_active% "active:spec.ConstStringToExnKt#noMessage(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#noMessage(I)I:0") (achates_tv_active% "active:spec.ConstStringToExnKt#noMessage(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#noMessage(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstStringToExnKt#noMessage(I)I" (achates_tv_active% "active:spec.ConstStringToExnKt#noMessage(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstStringToExnKt#noMessage(I)I" (achates_tv_active% "active:spec.ConstStringToExnKt#noMessage(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConstStringToExnKt#noMessage(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstStringToExnKt#noMessage(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ConstStringToExnKt#noMessage(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#noMessage(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#noMessage(I)I:0") "spec.ConstStringToExnKt#noMessage(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#noMessage(I)I:0") (achates_tv_active% "active:spec.ConstStringToExnKt#noMessage(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#noMessage(I)I:0") "spec.ConstStringToExnKt#noMessage(I)I"

achates_tv_words _root_.Ir.doc "spec.ConstStringToExnKt#noMessage(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConstStringToExnKt#oddText(I)I"

achates_tv_active_leaf "active:spec.ConstStringToExnKt#oddText(I)I:0" ["spec.ConstStringToExnKt#oddText(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstStringToExnKt#oddText(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstStringToExnKt#oddText(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstStringToExnKt#oddText(I)I:0") "spec.ConstStringToExnKt#oddText(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstStringToExnKt#oddText(I)I") (achates_tv_active% "active:spec.ConstStringToExnKt#oddText(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#oddText(I)I:0") (achates_tv_active% "active:spec.ConstStringToExnKt#oddText(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#oddText(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstStringToExnKt#oddText(I)I" (achates_tv_active% "active:spec.ConstStringToExnKt#oddText(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstStringToExnKt#oddText(I)I" (achates_tv_active% "active:spec.ConstStringToExnKt#oddText(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConstStringToExnKt#oddText(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstStringToExnKt#oddText(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ConstStringToExnKt#oddText(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#oddText(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#oddText(I)I:0") "spec.ConstStringToExnKt#oddText(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#oddText(I)I:0") (achates_tv_active% "active:spec.ConstStringToExnKt#oddText(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#oddText(I)I:0") "spec.ConstStringToExnKt#oddText(I)I"

achates_tv_words _root_.Ir.doc "spec.ConstStringToExnKt#oddText(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConstStringToExnKt#sameTextTwice(I)I"

achates_tv_active_leaf "active:spec.ConstStringToExnKt#sameTextTwice(I)I:0" ["spec.ConstStringToExnKt#sameTextTwice(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstStringToExnKt#sameTextTwice(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstStringToExnKt#sameTextTwice(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstStringToExnKt#sameTextTwice(I)I:0") "spec.ConstStringToExnKt#sameTextTwice(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstStringToExnKt#sameTextTwice(I)I") (achates_tv_active% "active:spec.ConstStringToExnKt#sameTextTwice(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#sameTextTwice(I)I:0") (achates_tv_active% "active:spec.ConstStringToExnKt#sameTextTwice(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#sameTextTwice(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstStringToExnKt#sameTextTwice(I)I" (achates_tv_active% "active:spec.ConstStringToExnKt#sameTextTwice(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstStringToExnKt#sameTextTwice(I)I" (achates_tv_active% "active:spec.ConstStringToExnKt#sameTextTwice(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConstStringToExnKt#sameTextTwice(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstStringToExnKt#sameTextTwice(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ConstStringToExnKt#sameTextTwice(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#sameTextTwice(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#sameTextTwice(I)I:0") "spec.ConstStringToExnKt#sameTextTwice(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#sameTextTwice(I)I:0") (achates_tv_active% "active:spec.ConstStringToExnKt#sameTextTwice(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#sameTextTwice(I)I:0") "spec.ConstStringToExnKt#sameTextTwice(I)I"

achates_tv_words _root_.Ir.doc "spec.ConstStringToExnKt#sameTextTwice(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConstStringToExnKt#twoMessages(II)I"

achates_tv_active_leaf "active:spec.ConstStringToExnKt#twoMessages(II)I:0" ["spec.ConstStringToExnKt#twoMessages(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConstStringToExnKt#twoMessages(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConstStringToExnKt#twoMessages(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConstStringToExnKt#twoMessages(II)I:0") "spec.ConstStringToExnKt#twoMessages(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConstStringToExnKt#twoMessages(II)I") (achates_tv_active% "active:spec.ConstStringToExnKt#twoMessages(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#twoMessages(II)I:0") (achates_tv_active% "active:spec.ConstStringToExnKt#twoMessages(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#twoMessages(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConstStringToExnKt#twoMessages(II)I" (achates_tv_active% "active:spec.ConstStringToExnKt#twoMessages(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConstStringToExnKt#twoMessages(II)I" (achates_tv_active% "active:spec.ConstStringToExnKt#twoMessages(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConstStringToExnKt#twoMessages(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConstStringToExnKt#twoMessages(II)I"

achates_tv_route_record _root_.Ir.doc "spec.ConstStringToExnKt#twoMessages(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#twoMessages(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#twoMessages(II)I:0") "spec.ConstStringToExnKt#twoMessages(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#twoMessages(II)I:0") (achates_tv_active% "active:spec.ConstStringToExnKt#twoMessages(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConstStringToExnKt#twoMessages(II)I:0") "spec.ConstStringToExnKt#twoMessages(II)I"

achates_tv_words _root_.Ir.doc "spec.ConstStringToExnKt#twoMessages(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.ArithmeticException"

achates_tv_class_position _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_class_chain _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_class_last _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_tree_root _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_class_fields _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.ArrayIndexOutOfBoundsException"

achates_tv_class_position _root_.Ir.doc "java.lang.ArrayIndexOutOfBoundsException"

achates_tv_class_chain _root_.Ir.doc "java.lang.ArrayIndexOutOfBoundsException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.ArrayIndexOutOfBoundsException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.ArrayIndexOutOfBoundsException"

achates_tv_class_last _root_.Ir.doc "java.lang.ArrayIndexOutOfBoundsException"

achates_tv_tree_root _root_.Ir.doc "java.lang.ArrayIndexOutOfBoundsException"

achates_tv_class_fields _root_.Ir.doc "java.lang.ArrayIndexOutOfBoundsException"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.IllegalArgumentException"

achates_tv_class_position _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_class_chain _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_class_last _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_tree_root _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_class_fields _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.IllegalStateException"

achates_tv_class_position _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_class_chain _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_class_last _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_tree_root _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_class_fields _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.IndexOutOfBoundsException"

achates_tv_class_position _root_.Ir.doc "java.lang.IndexOutOfBoundsException"

achates_tv_class_chain _root_.Ir.doc "java.lang.IndexOutOfBoundsException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.IndexOutOfBoundsException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.IndexOutOfBoundsException"

achates_tv_class_last _root_.Ir.doc "java.lang.IndexOutOfBoundsException"

achates_tv_tree_root _root_.Ir.doc "java.lang.IndexOutOfBoundsException"

achates_tv_class_fields _root_.Ir.doc "java.lang.IndexOutOfBoundsException"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.NullPointerException"

achates_tv_class_position _root_.Ir.doc "java.lang.NullPointerException"

achates_tv_class_chain _root_.Ir.doc "java.lang.NullPointerException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.NullPointerException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.NullPointerException"

achates_tv_class_last _root_.Ir.doc "java.lang.NullPointerException"

achates_tv_tree_root _root_.Ir.doc "java.lang.NullPointerException"

achates_tv_class_fields _root_.Ir.doc "java.lang.NullPointerException"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.RuntimeException"

achates_tv_class_position _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_class_chain _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_class_last _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_tree_root _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_class_fields _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.UnsupportedOperationException"

achates_tv_class_position _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_class_chain _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_class_last _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_tree_root _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_class_fields _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.ArrayIndexOutOfBoundsException"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.IndexOutOfBoundsException"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.NullPointerException"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "java.lang.ArithmeticException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "java.lang.ArithmeticException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "java.lang.ArrayIndexOutOfBoundsException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "java.lang.ArrayIndexOutOfBoundsException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "java.lang.IllegalArgumentException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "java.lang.IllegalArgumentException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "java.lang.IllegalStateException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "java.lang.IllegalStateException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "java.lang.IndexOutOfBoundsException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "java.lang.IndexOutOfBoundsException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "java.lang.NullPointerException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "java.lang.NullPointerException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "java.lang.RuntimeException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "java.lang.RuntimeException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "java.lang.UnsupportedOperationException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "java.lang.UnsupportedOperationException"

achates_tv_value_fields _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_value_fields _root_.Ir.doc "java.lang.ArrayIndexOutOfBoundsException"

achates_tv_value_fields _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_value_fields _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_value_fields _root_.Ir.doc "java.lang.IndexOutOfBoundsException"

achates_tv_value_fields _root_.Ir.doc "java.lang.NullPointerException"

achates_tv_value_fields _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_value_fields _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_exception _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_exception _root_.Ir.doc "java.lang.ArrayIndexOutOfBoundsException"

achates_tv_exception _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_exception _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_exception _root_.Ir.doc "java.lang.IndexOutOfBoundsException"

achates_tv_exception _root_.Ir.doc "java.lang.NullPointerException"

achates_tv_exception _root_.Ir.doc "java.lang.RuntimeException"

achates_tv_exception _root_.Ir.doc "java.lang.UnsupportedOperationException"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ConstStringToExnKt.inLoop.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ConstStringToExnKt.inLoop.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ConstStringToExnKt.inLoop.loop1

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstStringToExnKt#check(I)I" _root_.spec.ConstStringToExnKt.check

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstStringToExnKt#emptyMessage(I)I" _root_.spec.ConstStringToExnKt.emptyMessage

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstStringToExnKt#inLoop([I)V" _root_.spec.ConstStringToExnKt.inLoop

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstStringToExnKt#noMessage(I)I" _root_.spec.ConstStringToExnKt.noMessage

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstStringToExnKt#oddText(I)I" _root_.spec.ConstStringToExnKt.oddText

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstStringToExnKt#sameTextTwice(I)I" _root_.spec.ConstStringToExnKt.sameTextTwice

achates_tv_scalar_entry _root_.Ir.doc "spec.ConstStringToExnKt#twoMessages(II)I" _root_.spec.ConstStringToExnKt.twoMessages

-- tv-method: "spec.ConstStringToExnKt#check(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpge,place.local,stmt.if,stmt.return,stmt.throw,type.I
-- tv-covered: yes
theorem spec.ConstStringToExnKt.check.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstStringToExnKt#check(I)I" _root_.spec.ConstStringToExnKt.check [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstStringToExnKt#emptyMessage(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpne,place.local,stmt.if,stmt.return,stmt.throw,type.I
-- tv-covered: yes
theorem spec.ConstStringToExnKt.emptyMessage.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstStringToExnKt#emptyMessage(I)I" _root_.spec.ConstStringToExnKt.emptyMessage [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstStringToExnKt#inLoop([I)V" _root_.spec.ConstStringToExnKt.inLoop _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConstStringToExnKt#inLoop([I)V" _root_.spec.ConstStringToExnKt.inLoop _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ConstStringToExnKt#inLoop([I)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmplt,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.throw,type.I,type.V,type.arr
-- tv-covered: yes
theorem spec.ConstStringToExnKt.inLoop.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstStringToExnKt#inLoop([I)V" _root_.spec.ConstStringToExnKt.inLoop [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstStringToExnKt#noMessage(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpne,place.local,stmt.if,stmt.return,stmt.throw,type.I
-- tv-covered: yes
theorem spec.ConstStringToExnKt.noMessage.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstStringToExnKt#noMessage(I)I" _root_.spec.ConstStringToExnKt.noMessage [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstStringToExnKt#oddText(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpeq,op.icmpne,place.local,stmt.if,stmt.return,stmt.throw,type.I
-- tv-covered: yes
theorem spec.ConstStringToExnKt.oddText.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstStringToExnKt#oddText(I)I" _root_.spec.ConstStringToExnKt.oddText [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstStringToExnKt#sameTextTwice(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpeq,op.icmpne,place.local,stmt.if,stmt.return,stmt.throw,type.I
-- tv-covered: yes
theorem spec.ConstStringToExnKt.sameTextTwice.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstStringToExnKt#sameTextTwice(I)I" _root_.spec.ConstStringToExnKt.sameTextTwice [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConstStringToExnKt#twoMessages(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmplt,place.local,stmt.if,stmt.return,stmt.throw,type.I
-- tv-covered: yes
theorem spec.ConstStringToExnKt.twoMessages.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConstStringToExnKt#twoMessages(II)I" _root_.spec.ConstStringToExnKt.twoMessages [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
