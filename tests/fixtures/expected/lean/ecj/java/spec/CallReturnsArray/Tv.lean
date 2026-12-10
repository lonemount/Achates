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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallReturnsArray#chain(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallReturnsArray#copyOf([I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallReturnsArray#grid(II)[[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallReturnsArray#gridSum(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallReturnsArray#keep([[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallReturnsArray#make(II)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallReturnsArray#makeAndSet(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallReturnsArray#twoCalls(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallReturnsArray#useMade(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallReturnsArray#viaCopy([I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArray#chain(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArray#copyOf([I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArray#grid(II)[[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArray#gridSum(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArray#keep([[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArray#make(II)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArray#makeAndSet(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArray#twoCalls(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArray#useMade(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArray#viaCopy([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallReturnsArray#chain(I)[I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallReturnsArray#chain(I)[I" "spec.CallReturnsArray#make(II)[I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallReturnsArray#chain(I)[I" "spec.CallReturnsArray#chain(I)[I" "spec.CallReturnsArray#make(II)[I"

achates_tv_active_leaf "active:spec.CallReturnsArray#chain(I)[I:0" ["spec.CallReturnsArray#chain(I)[I", "spec.CallReturnsArray#make(II)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallReturnsArray#chain(I)[I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallReturnsArray#chain(I)[I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallReturnsArray#chain(I)[I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallReturnsArray#chain(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallReturnsArray#chain(I)[I:0") "spec.CallReturnsArray#chain(I)[I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallReturnsArray#chain(I)[I:0") "spec.CallReturnsArray#make(II)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallReturnsArray#chain(I)[I") (achates_tv_active% "active:spec.CallReturnsArray#chain(I)[I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallReturnsArray#make(II)[I") (achates_tv_active% "active:spec.CallReturnsArray#chain(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#chain(I)[I:0") (achates_tv_active% "active:spec.CallReturnsArray#chain(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#chain(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallReturnsArray#chain(I)[I" (achates_tv_active% "active:spec.CallReturnsArray#chain(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallReturnsArray#chain(I)[I" (achates_tv_active% "active:spec.CallReturnsArray#chain(I)[I:0")

achates_tv_reads _root_.Ir.doc "spec.CallReturnsArray#chain(I)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallReturnsArray#chain(I)[I"

achates_tv_route_record _root_.Ir.doc "spec.CallReturnsArray#chain(I)[I"

achates_tv_route_record _root_.Ir.doc "spec.CallReturnsArray#make(II)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#chain(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#chain(I)[I:0") "spec.CallReturnsArray#chain(I)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#chain(I)[I:0") "spec.CallReturnsArray#make(II)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#chain(I)[I:0") (achates_tv_active% "active:spec.CallReturnsArray#chain(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#chain(I)[I:0") "spec.CallReturnsArray#chain(I)[I"

achates_tv_words _root_.Ir.doc "spec.CallReturnsArray#chain(I)[I"

achates_tv_activation_root _root_.Ir.doc "spec.CallReturnsArray#copyOf([I)[I"

achates_tv_active_leaf "active:spec.CallReturnsArray#copyOf([I)[I:0" ["spec.CallReturnsArray#copyOf([I)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallReturnsArray#copyOf([I)[I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallReturnsArray#copyOf([I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallReturnsArray#copyOf([I)[I:0") "spec.CallReturnsArray#copyOf([I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallReturnsArray#copyOf([I)[I") (achates_tv_active% "active:spec.CallReturnsArray#copyOf([I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#copyOf([I)[I:0") (achates_tv_active% "active:spec.CallReturnsArray#copyOf([I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#copyOf([I)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallReturnsArray#copyOf([I)[I" (achates_tv_active% "active:spec.CallReturnsArray#copyOf([I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallReturnsArray#copyOf([I)[I" (achates_tv_active% "active:spec.CallReturnsArray#copyOf([I)[I:0")

achates_tv_reads _root_.Ir.doc "spec.CallReturnsArray#copyOf([I)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallReturnsArray#copyOf([I)[I"

achates_tv_route_record _root_.Ir.doc "spec.CallReturnsArray#copyOf([I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#copyOf([I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#copyOf([I)[I:0") "spec.CallReturnsArray#copyOf([I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#copyOf([I)[I:0") (achates_tv_active% "active:spec.CallReturnsArray#copyOf([I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#copyOf([I)[I:0") "spec.CallReturnsArray#copyOf([I)[I"

achates_tv_words _root_.Ir.doc "spec.CallReturnsArray#copyOf([I)[I"

achates_tv_activation_root _root_.Ir.doc "spec.CallReturnsArray#grid(II)[[I"

achates_tv_active_leaf "active:spec.CallReturnsArray#grid(II)[[I:0" ["spec.CallReturnsArray#grid(II)[[I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallReturnsArray#grid(II)[[I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallReturnsArray#grid(II)[[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallReturnsArray#grid(II)[[I:0") "spec.CallReturnsArray#grid(II)[[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallReturnsArray#grid(II)[[I") (achates_tv_active% "active:spec.CallReturnsArray#grid(II)[[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#grid(II)[[I:0") (achates_tv_active% "active:spec.CallReturnsArray#grid(II)[[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#grid(II)[[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallReturnsArray#grid(II)[[I" (achates_tv_active% "active:spec.CallReturnsArray#grid(II)[[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallReturnsArray#grid(II)[[I" (achates_tv_active% "active:spec.CallReturnsArray#grid(II)[[I:0")

achates_tv_reads _root_.Ir.doc "spec.CallReturnsArray#grid(II)[[I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallReturnsArray#grid(II)[[I"

achates_tv_route_record _root_.Ir.doc "spec.CallReturnsArray#grid(II)[[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#grid(II)[[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#grid(II)[[I:0") "spec.CallReturnsArray#grid(II)[[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#grid(II)[[I:0") (achates_tv_active% "active:spec.CallReturnsArray#grid(II)[[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#grid(II)[[I:0") "spec.CallReturnsArray#grid(II)[[I"

achates_tv_words _root_.Ir.doc "spec.CallReturnsArray#grid(II)[[I"

achates_tv_activation_root _root_.Ir.doc "spec.CallReturnsArray#gridSum(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallReturnsArray#gridSum(II)I" "spec.CallReturnsArray#grid(II)[[I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallReturnsArray#gridSum(II)I" "spec.CallReturnsArray#gridSum(II)I" "spec.CallReturnsArray#grid(II)[[I"

achates_tv_active_leaf "active:spec.CallReturnsArray#gridSum(II)I:0" ["spec.CallReturnsArray#grid(II)[[I", "spec.CallReturnsArray#gridSum(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallReturnsArray#gridSum(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallReturnsArray#gridSum(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallReturnsArray#gridSum(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallReturnsArray#gridSum(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallReturnsArray#gridSum(II)I:0") "spec.CallReturnsArray#grid(II)[[I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallReturnsArray#gridSum(II)I:0") "spec.CallReturnsArray#gridSum(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallReturnsArray#grid(II)[[I") (achates_tv_active% "active:spec.CallReturnsArray#gridSum(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallReturnsArray#gridSum(II)I") (achates_tv_active% "active:spec.CallReturnsArray#gridSum(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#gridSum(II)I:0") (achates_tv_active% "active:spec.CallReturnsArray#gridSum(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#gridSum(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallReturnsArray#gridSum(II)I" (achates_tv_active% "active:spec.CallReturnsArray#gridSum(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallReturnsArray#gridSum(II)I" (achates_tv_active% "active:spec.CallReturnsArray#gridSum(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallReturnsArray#gridSum(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallReturnsArray#gridSum(II)I"

achates_tv_route_record _root_.Ir.doc "spec.CallReturnsArray#gridSum(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#gridSum(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#gridSum(II)I:0") "spec.CallReturnsArray#grid(II)[[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#gridSum(II)I:0") "spec.CallReturnsArray#gridSum(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#gridSum(II)I:0") (achates_tv_active% "active:spec.CallReturnsArray#gridSum(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#gridSum(II)I:0") "spec.CallReturnsArray#gridSum(II)I"

achates_tv_words _root_.Ir.doc "spec.CallReturnsArray#gridSum(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallReturnsArray#keep([[II)V"

achates_tv_activation_edge _root_.Ir.doc "spec.CallReturnsArray#keep([[II)V" "spec.CallReturnsArray#make(II)[I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallReturnsArray#keep([[II)V" "spec.CallReturnsArray#keep([[II)V" "spec.CallReturnsArray#make(II)[I"

achates_tv_active_leaf "active:spec.CallReturnsArray#keep([[II)V:0" ["spec.CallReturnsArray#keep([[II)V", "spec.CallReturnsArray#make(II)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallReturnsArray#keep([[II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallReturnsArray#keep([[II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallReturnsArray#keep([[II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallReturnsArray#keep([[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallReturnsArray#keep([[II)V:0") "spec.CallReturnsArray#keep([[II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CallReturnsArray#keep([[II)V:0") "spec.CallReturnsArray#make(II)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallReturnsArray#keep([[II)V") (achates_tv_active% "active:spec.CallReturnsArray#keep([[II)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallReturnsArray#make(II)[I") (achates_tv_active% "active:spec.CallReturnsArray#keep([[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#keep([[II)V:0") (achates_tv_active% "active:spec.CallReturnsArray#keep([[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#keep([[II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallReturnsArray#keep([[II)V" (achates_tv_active% "active:spec.CallReturnsArray#keep([[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallReturnsArray#keep([[II)V" (achates_tv_active% "active:spec.CallReturnsArray#keep([[II)V:0")

achates_tv_reads _root_.Ir.doc "spec.CallReturnsArray#keep([[II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.CallReturnsArray#keep([[II)V"

achates_tv_route_record _root_.Ir.doc "spec.CallReturnsArray#keep([[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#keep([[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#keep([[II)V:0") "spec.CallReturnsArray#keep([[II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#keep([[II)V:0") "spec.CallReturnsArray#make(II)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#keep([[II)V:0") (achates_tv_active% "active:spec.CallReturnsArray#keep([[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#keep([[II)V:0") "spec.CallReturnsArray#keep([[II)V"

achates_tv_words _root_.Ir.doc "spec.CallReturnsArray#keep([[II)V"

achates_tv_activation_root _root_.Ir.doc "spec.CallReturnsArray#make(II)[I"

achates_tv_active_leaf "active:spec.CallReturnsArray#make(II)[I:0" ["spec.CallReturnsArray#make(II)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallReturnsArray#make(II)[I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallReturnsArray#make(II)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallReturnsArray#make(II)[I:0") "spec.CallReturnsArray#make(II)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallReturnsArray#make(II)[I") (achates_tv_active% "active:spec.CallReturnsArray#make(II)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#make(II)[I:0") (achates_tv_active% "active:spec.CallReturnsArray#make(II)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#make(II)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallReturnsArray#make(II)[I" (achates_tv_active% "active:spec.CallReturnsArray#make(II)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallReturnsArray#make(II)[I" (achates_tv_active% "active:spec.CallReturnsArray#make(II)[I:0")

achates_tv_reads _root_.Ir.doc "spec.CallReturnsArray#make(II)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallReturnsArray#make(II)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#make(II)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#make(II)[I:0") "spec.CallReturnsArray#make(II)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#make(II)[I:0") (achates_tv_active% "active:spec.CallReturnsArray#make(II)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#make(II)[I:0") "spec.CallReturnsArray#make(II)[I"

achates_tv_words _root_.Ir.doc "spec.CallReturnsArray#make(II)[I"

achates_tv_activation_root _root_.Ir.doc "spec.CallReturnsArray#makeAndSet(I)[I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallReturnsArray#makeAndSet(I)[I" "spec.CallReturnsArray#make(II)[I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallReturnsArray#makeAndSet(I)[I" "spec.CallReturnsArray#makeAndSet(I)[I" "spec.CallReturnsArray#make(II)[I"

achates_tv_active_leaf "active:spec.CallReturnsArray#makeAndSet(I)[I:0" ["spec.CallReturnsArray#make(II)[I", "spec.CallReturnsArray#makeAndSet(I)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallReturnsArray#makeAndSet(I)[I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallReturnsArray#makeAndSet(I)[I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallReturnsArray#makeAndSet(I)[I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallReturnsArray#makeAndSet(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallReturnsArray#makeAndSet(I)[I:0") "spec.CallReturnsArray#make(II)[I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallReturnsArray#makeAndSet(I)[I:0") "spec.CallReturnsArray#makeAndSet(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallReturnsArray#make(II)[I") (achates_tv_active% "active:spec.CallReturnsArray#makeAndSet(I)[I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallReturnsArray#makeAndSet(I)[I") (achates_tv_active% "active:spec.CallReturnsArray#makeAndSet(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#makeAndSet(I)[I:0") (achates_tv_active% "active:spec.CallReturnsArray#makeAndSet(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#makeAndSet(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallReturnsArray#makeAndSet(I)[I" (achates_tv_active% "active:spec.CallReturnsArray#makeAndSet(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallReturnsArray#makeAndSet(I)[I" (achates_tv_active% "active:spec.CallReturnsArray#makeAndSet(I)[I:0")

achates_tv_reads _root_.Ir.doc "spec.CallReturnsArray#makeAndSet(I)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallReturnsArray#makeAndSet(I)[I"

achates_tv_route_record _root_.Ir.doc "spec.CallReturnsArray#makeAndSet(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#makeAndSet(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#makeAndSet(I)[I:0") "spec.CallReturnsArray#make(II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#makeAndSet(I)[I:0") "spec.CallReturnsArray#makeAndSet(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#makeAndSet(I)[I:0") (achates_tv_active% "active:spec.CallReturnsArray#makeAndSet(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#makeAndSet(I)[I:0") "spec.CallReturnsArray#makeAndSet(I)[I"

achates_tv_words _root_.Ir.doc "spec.CallReturnsArray#makeAndSet(I)[I"

achates_tv_activation_root _root_.Ir.doc "spec.CallReturnsArray#twoCalls(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallReturnsArray#twoCalls(I)I" "spec.CallReturnsArray#copyOf([I)[I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallReturnsArray#twoCalls(I)I" "spec.CallReturnsArray#twoCalls(I)I" "spec.CallReturnsArray#copyOf([I)[I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallReturnsArray#twoCalls(I)I" "spec.CallReturnsArray#make(II)[I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallReturnsArray#twoCalls(I)I" "spec.CallReturnsArray#twoCalls(I)I" "spec.CallReturnsArray#make(II)[I"

achates_tv_active_leaf "active:spec.CallReturnsArray#twoCalls(I)I:0" ["spec.CallReturnsArray#copyOf([I)[I", "spec.CallReturnsArray#make(II)[I", "spec.CallReturnsArray#twoCalls(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallReturnsArray#twoCalls(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallReturnsArray#twoCalls(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallReturnsArray#twoCalls(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallReturnsArray#twoCalls(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallReturnsArray#twoCalls(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallReturnsArray#twoCalls(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallReturnsArray#twoCalls(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallReturnsArray#twoCalls(I)I:0") "spec.CallReturnsArray#copyOf([I)[I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallReturnsArray#twoCalls(I)I:0") "spec.CallReturnsArray#make(II)[I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallReturnsArray#twoCalls(I)I:0") "spec.CallReturnsArray#twoCalls(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallReturnsArray#copyOf([I)[I") (achates_tv_active% "active:spec.CallReturnsArray#twoCalls(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallReturnsArray#make(II)[I") (achates_tv_active% "active:spec.CallReturnsArray#twoCalls(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallReturnsArray#twoCalls(I)I") (achates_tv_active% "active:spec.CallReturnsArray#twoCalls(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#twoCalls(I)I:0") (achates_tv_active% "active:spec.CallReturnsArray#twoCalls(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#twoCalls(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallReturnsArray#twoCalls(I)I" (achates_tv_active% "active:spec.CallReturnsArray#twoCalls(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallReturnsArray#twoCalls(I)I" (achates_tv_active% "active:spec.CallReturnsArray#twoCalls(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallReturnsArray#twoCalls(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallReturnsArray#twoCalls(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallReturnsArray#twoCalls(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#twoCalls(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#twoCalls(I)I:0") "spec.CallReturnsArray#copyOf([I)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#twoCalls(I)I:0") "spec.CallReturnsArray#make(II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#twoCalls(I)I:0") "spec.CallReturnsArray#twoCalls(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#twoCalls(I)I:0") (achates_tv_active% "active:spec.CallReturnsArray#twoCalls(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#twoCalls(I)I:0") "spec.CallReturnsArray#twoCalls(I)I"

achates_tv_words _root_.Ir.doc "spec.CallReturnsArray#twoCalls(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallReturnsArray#useMade(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallReturnsArray#useMade(I)I" "spec.CallReturnsArray#make(II)[I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallReturnsArray#useMade(I)I" "spec.CallReturnsArray#useMade(I)I" "spec.CallReturnsArray#make(II)[I"

achates_tv_active_leaf "active:spec.CallReturnsArray#useMade(I)I:0" ["spec.CallReturnsArray#make(II)[I", "spec.CallReturnsArray#useMade(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallReturnsArray#useMade(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallReturnsArray#useMade(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallReturnsArray#useMade(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallReturnsArray#useMade(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallReturnsArray#useMade(I)I:0") "spec.CallReturnsArray#make(II)[I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallReturnsArray#useMade(I)I:0") "spec.CallReturnsArray#useMade(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallReturnsArray#make(II)[I") (achates_tv_active% "active:spec.CallReturnsArray#useMade(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallReturnsArray#useMade(I)I") (achates_tv_active% "active:spec.CallReturnsArray#useMade(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#useMade(I)I:0") (achates_tv_active% "active:spec.CallReturnsArray#useMade(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#useMade(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallReturnsArray#useMade(I)I" (achates_tv_active% "active:spec.CallReturnsArray#useMade(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallReturnsArray#useMade(I)I" (achates_tv_active% "active:spec.CallReturnsArray#useMade(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallReturnsArray#useMade(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallReturnsArray#useMade(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallReturnsArray#useMade(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#useMade(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#useMade(I)I:0") "spec.CallReturnsArray#make(II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#useMade(I)I:0") "spec.CallReturnsArray#useMade(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#useMade(I)I:0") (achates_tv_active% "active:spec.CallReturnsArray#useMade(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#useMade(I)I:0") "spec.CallReturnsArray#useMade(I)I"

achates_tv_words _root_.Ir.doc "spec.CallReturnsArray#useMade(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallReturnsArray#viaCopy([I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallReturnsArray#viaCopy([I)I" "spec.CallReturnsArray#copyOf([I)[I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallReturnsArray#viaCopy([I)I" "spec.CallReturnsArray#viaCopy([I)I" "spec.CallReturnsArray#copyOf([I)[I"

achates_tv_active_leaf "active:spec.CallReturnsArray#viaCopy([I)I:0" ["spec.CallReturnsArray#copyOf([I)[I", "spec.CallReturnsArray#viaCopy([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallReturnsArray#viaCopy([I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallReturnsArray#viaCopy([I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallReturnsArray#viaCopy([I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallReturnsArray#viaCopy([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallReturnsArray#viaCopy([I)I:0") "spec.CallReturnsArray#copyOf([I)[I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallReturnsArray#viaCopy([I)I:0") "spec.CallReturnsArray#viaCopy([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallReturnsArray#copyOf([I)[I") (achates_tv_active% "active:spec.CallReturnsArray#viaCopy([I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallReturnsArray#viaCopy([I)I") (achates_tv_active% "active:spec.CallReturnsArray#viaCopy([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#viaCopy([I)I:0") (achates_tv_active% "active:spec.CallReturnsArray#viaCopy([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#viaCopy([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallReturnsArray#viaCopy([I)I" (achates_tv_active% "active:spec.CallReturnsArray#viaCopy([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallReturnsArray#viaCopy([I)I" (achates_tv_active% "active:spec.CallReturnsArray#viaCopy([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallReturnsArray#viaCopy([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallReturnsArray#viaCopy([I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallReturnsArray#viaCopy([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#viaCopy([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#viaCopy([I)I:0") "spec.CallReturnsArray#copyOf([I)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#viaCopy([I)I:0") "spec.CallReturnsArray#viaCopy([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#viaCopy([I)I:0") (achates_tv_active% "active:spec.CallReturnsArray#viaCopy([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArray#viaCopy([I)I:0") "spec.CallReturnsArray#viaCopy([I)I"

achates_tv_words _root_.Ir.doc "spec.CallReturnsArray#viaCopy([I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallReturnsArray.copyOf.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.CallReturnsArray.copyOf.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallReturnsArray.copyOf.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallReturnsArray.make.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.CallReturnsArray.make.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallReturnsArray.make.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallReturnsArray.useMade.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.CallReturnsArray.useMade.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallReturnsArray.useMade.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.CallReturnsArray#chain(I)[I" _root_.spec.CallReturnsArray.chain

achates_tv_scalar_entry _root_.Ir.doc "spec.CallReturnsArray#copyOf([I)[I" _root_.spec.CallReturnsArray.copyOf

achates_tv_scalar_entry _root_.Ir.doc "spec.CallReturnsArray#grid(II)[[I" _root_.spec.CallReturnsArray.grid

achates_tv_scalar_entry _root_.Ir.doc "spec.CallReturnsArray#gridSum(II)I" _root_.spec.CallReturnsArray.gridSum

achates_tv_scalar_entry _root_.Ir.doc "spec.CallReturnsArray#keep([[II)V" _root_.spec.CallReturnsArray.keep

achates_tv_scalar_entry _root_.Ir.doc "spec.CallReturnsArray#make(II)[I" _root_.spec.CallReturnsArray.make

achates_tv_scalar_entry _root_.Ir.doc "spec.CallReturnsArray#makeAndSet(I)[I" _root_.spec.CallReturnsArray.makeAndSet

achates_tv_scalar_entry _root_.Ir.doc "spec.CallReturnsArray#twoCalls(I)I" _root_.spec.CallReturnsArray.twoCalls

achates_tv_scalar_entry _root_.Ir.doc "spec.CallReturnsArray#useMade(I)I" _root_.spec.CallReturnsArray.useMade

achates_tv_scalar_entry _root_.Ir.doc "spec.CallReturnsArray#viaCopy([I)I" _root_.spec.CallReturnsArray.viaCopy

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArray#make(II)[I" _root_.spec.CallReturnsArray.make _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArray#make(II)[I" _root_.spec.CallReturnsArray.make _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallReturnsArray#make(II)[I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.CallReturnsArray.make.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallReturnsArray#make(II)[I" _root_.spec.CallReturnsArray.make [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArray#chain(I)[I" _root_.spec.CallReturnsArray.chain _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArray#chain(I)[I" _root_.spec.CallReturnsArray.chain _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallReturnsArray#chain(I)[I"
-- tv-kinds: call.static,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.CallReturnsArray.chain.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallReturnsArray#chain(I)[I" _root_.spec.CallReturnsArray.chain [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArray#copyOf([I)[I" _root_.spec.CallReturnsArray.copyOf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArray#copyOf([I)[I" _root_.spec.CallReturnsArray.copyOf _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallReturnsArray#copyOf([I)[I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.CallReturnsArray.copyOf.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallReturnsArray#copyOf([I)[I" _root_.spec.CallReturnsArray.copyOf [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArray#grid(II)[[I" _root_.spec.CallReturnsArray.grid _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArray#grid(II)[[I" _root_.spec.CallReturnsArray.grid _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallReturnsArray#grid(II)[[I"
-- tv-kinds: expr.load,expr.multianewarray,place.local,stmt.assign,stmt.check.newsize,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.CallReturnsArray.grid.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallReturnsArray#grid(II)[[I" _root_.spec.CallReturnsArray.grid [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArray#gridSum(II)I" _root_.spec.CallReturnsArray.gridSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArray#gridSum(II)I" _root_.spec.CallReturnsArray.gridSum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallReturnsArray#gridSum(II)I"
-- tv-kinds: call.static,expr.alen,expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.CallReturnsArray.gridSum.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallReturnsArray#gridSum(II)I" _root_.spec.CallReturnsArray.gridSum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArray#keep([[II)V" _root_.spec.CallReturnsArray.keep _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArray#keep([[II)V" _root_.spec.CallReturnsArray.keep _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallReturnsArray#keep([[II)V"
-- tv-kinds: call.static,expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.CallReturnsArray.keep.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallReturnsArray#keep([[II)V" _root_.spec.CallReturnsArray.keep [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArray#makeAndSet(I)[I" _root_.spec.CallReturnsArray.makeAndSet _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArray#makeAndSet(I)[I" _root_.spec.CallReturnsArray.makeAndSet _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallReturnsArray#makeAndSet(I)[I"
-- tv-kinds: call.static,expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.CallReturnsArray.makeAndSet.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallReturnsArray#makeAndSet(I)[I" _root_.spec.CallReturnsArray.makeAndSet [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArray#twoCalls(I)I" _root_.spec.CallReturnsArray.twoCalls _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArray#twoCalls(I)I" _root_.spec.CallReturnsArray.twoCalls _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallReturnsArray#twoCalls(I)I"
-- tv-kinds: call.static,expr.alen,expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.CallReturnsArray.twoCalls.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallReturnsArray#twoCalls(I)I" _root_.spec.CallReturnsArray.twoCalls [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArray#useMade(I)I" _root_.spec.CallReturnsArray.useMade _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArray#useMade(I)I" _root_.spec.CallReturnsArray.useMade _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallReturnsArray#useMade(I)I"
-- tv-kinds: call.static,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.CallReturnsArray.useMade.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallReturnsArray#useMade(I)I" _root_.spec.CallReturnsArray.useMade [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArray#viaCopy([I)I" _root_.spec.CallReturnsArray.viaCopy _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArray#viaCopy([I)I" _root_.spec.CallReturnsArray.viaCopy _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallReturnsArray#viaCopy([I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.CallReturnsArray.viaCopy.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallReturnsArray#viaCopy([I)I" _root_.spec.CallReturnsArray.viaCopy [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
