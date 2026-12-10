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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallReturnsArrayKt#chain(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallReturnsArrayKt#copyOf([I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallReturnsArrayKt#keep([[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallReturnsArrayKt#make(II)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallReturnsArrayKt#makeAndSet(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallReturnsArrayKt#twoCalls(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallReturnsArrayKt#useMade(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallReturnsArrayKt#viaCopy([I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArrayKt#chain(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArrayKt#copyOf([I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArrayKt#keep([[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArrayKt#make(II)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArrayKt#makeAndSet(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArrayKt#twoCalls(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArrayKt#useMade(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArrayKt#viaCopy([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallReturnsArrayKt#chain(I)[I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallReturnsArrayKt#chain(I)[I" "spec.CallReturnsArrayKt#make(II)[I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallReturnsArrayKt#chain(I)[I" "spec.CallReturnsArrayKt#chain(I)[I" "spec.CallReturnsArrayKt#make(II)[I"

achates_tv_active_leaf "active:spec.CallReturnsArrayKt#chain(I)[I:0" ["spec.CallReturnsArrayKt#chain(I)[I", "spec.CallReturnsArrayKt#make(II)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallReturnsArrayKt#chain(I)[I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallReturnsArrayKt#chain(I)[I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallReturnsArrayKt#chain(I)[I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallReturnsArrayKt#chain(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallReturnsArrayKt#chain(I)[I:0") "spec.CallReturnsArrayKt#chain(I)[I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallReturnsArrayKt#chain(I)[I:0") "spec.CallReturnsArrayKt#make(II)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallReturnsArrayKt#chain(I)[I") (achates_tv_active% "active:spec.CallReturnsArrayKt#chain(I)[I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallReturnsArrayKt#make(II)[I") (achates_tv_active% "active:spec.CallReturnsArrayKt#chain(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#chain(I)[I:0") (achates_tv_active% "active:spec.CallReturnsArrayKt#chain(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#chain(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallReturnsArrayKt#chain(I)[I" (achates_tv_active% "active:spec.CallReturnsArrayKt#chain(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallReturnsArrayKt#chain(I)[I" (achates_tv_active% "active:spec.CallReturnsArrayKt#chain(I)[I:0")

achates_tv_reads _root_.Ir.doc "spec.CallReturnsArrayKt#chain(I)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallReturnsArrayKt#chain(I)[I"

achates_tv_route_record _root_.Ir.doc "spec.CallReturnsArrayKt#chain(I)[I"

achates_tv_route_record _root_.Ir.doc "spec.CallReturnsArrayKt#make(II)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#chain(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#chain(I)[I:0") "spec.CallReturnsArrayKt#chain(I)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#chain(I)[I:0") "spec.CallReturnsArrayKt#make(II)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#chain(I)[I:0") (achates_tv_active% "active:spec.CallReturnsArrayKt#chain(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#chain(I)[I:0") "spec.CallReturnsArrayKt#chain(I)[I"

achates_tv_words _root_.Ir.doc "spec.CallReturnsArrayKt#chain(I)[I"

achates_tv_activation_root _root_.Ir.doc "spec.CallReturnsArrayKt#copyOf([I)[I"

achates_tv_active_leaf "active:spec.CallReturnsArrayKt#copyOf([I)[I:0" ["spec.CallReturnsArrayKt#copyOf([I)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallReturnsArrayKt#copyOf([I)[I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallReturnsArrayKt#copyOf([I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallReturnsArrayKt#copyOf([I)[I:0") "spec.CallReturnsArrayKt#copyOf([I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallReturnsArrayKt#copyOf([I)[I") (achates_tv_active% "active:spec.CallReturnsArrayKt#copyOf([I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#copyOf([I)[I:0") (achates_tv_active% "active:spec.CallReturnsArrayKt#copyOf([I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#copyOf([I)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallReturnsArrayKt#copyOf([I)[I" (achates_tv_active% "active:spec.CallReturnsArrayKt#copyOf([I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallReturnsArrayKt#copyOf([I)[I" (achates_tv_active% "active:spec.CallReturnsArrayKt#copyOf([I)[I:0")

achates_tv_reads _root_.Ir.doc "spec.CallReturnsArrayKt#copyOf([I)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallReturnsArrayKt#copyOf([I)[I"

achates_tv_route_record _root_.Ir.doc "spec.CallReturnsArrayKt#copyOf([I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#copyOf([I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#copyOf([I)[I:0") "spec.CallReturnsArrayKt#copyOf([I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#copyOf([I)[I:0") (achates_tv_active% "active:spec.CallReturnsArrayKt#copyOf([I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#copyOf([I)[I:0") "spec.CallReturnsArrayKt#copyOf([I)[I"

achates_tv_words _root_.Ir.doc "spec.CallReturnsArrayKt#copyOf([I)[I"

achates_tv_activation_root _root_.Ir.doc "spec.CallReturnsArrayKt#keep([[II)V"

achates_tv_activation_edge _root_.Ir.doc "spec.CallReturnsArrayKt#keep([[II)V" "spec.CallReturnsArrayKt#make(II)[I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallReturnsArrayKt#keep([[II)V" "spec.CallReturnsArrayKt#keep([[II)V" "spec.CallReturnsArrayKt#make(II)[I"

achates_tv_active_leaf "active:spec.CallReturnsArrayKt#keep([[II)V:0" ["spec.CallReturnsArrayKt#keep([[II)V", "spec.CallReturnsArrayKt#make(II)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallReturnsArrayKt#keep([[II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallReturnsArrayKt#keep([[II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallReturnsArrayKt#keep([[II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallReturnsArrayKt#keep([[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallReturnsArrayKt#keep([[II)V:0") "spec.CallReturnsArrayKt#keep([[II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CallReturnsArrayKt#keep([[II)V:0") "spec.CallReturnsArrayKt#make(II)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallReturnsArrayKt#keep([[II)V") (achates_tv_active% "active:spec.CallReturnsArrayKt#keep([[II)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallReturnsArrayKt#make(II)[I") (achates_tv_active% "active:spec.CallReturnsArrayKt#keep([[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#keep([[II)V:0") (achates_tv_active% "active:spec.CallReturnsArrayKt#keep([[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#keep([[II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallReturnsArrayKt#keep([[II)V" (achates_tv_active% "active:spec.CallReturnsArrayKt#keep([[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallReturnsArrayKt#keep([[II)V" (achates_tv_active% "active:spec.CallReturnsArrayKt#keep([[II)V:0")

achates_tv_reads _root_.Ir.doc "spec.CallReturnsArrayKt#keep([[II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.CallReturnsArrayKt#keep([[II)V"

achates_tv_route_record _root_.Ir.doc "spec.CallReturnsArrayKt#keep([[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#keep([[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#keep([[II)V:0") "spec.CallReturnsArrayKt#keep([[II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#keep([[II)V:0") "spec.CallReturnsArrayKt#make(II)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#keep([[II)V:0") (achates_tv_active% "active:spec.CallReturnsArrayKt#keep([[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#keep([[II)V:0") "spec.CallReturnsArrayKt#keep([[II)V"

achates_tv_words _root_.Ir.doc "spec.CallReturnsArrayKt#keep([[II)V"

achates_tv_activation_root _root_.Ir.doc "spec.CallReturnsArrayKt#make(II)[I"

achates_tv_active_leaf "active:spec.CallReturnsArrayKt#make(II)[I:0" ["spec.CallReturnsArrayKt#make(II)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallReturnsArrayKt#make(II)[I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallReturnsArrayKt#make(II)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallReturnsArrayKt#make(II)[I:0") "spec.CallReturnsArrayKt#make(II)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallReturnsArrayKt#make(II)[I") (achates_tv_active% "active:spec.CallReturnsArrayKt#make(II)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#make(II)[I:0") (achates_tv_active% "active:spec.CallReturnsArrayKt#make(II)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#make(II)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallReturnsArrayKt#make(II)[I" (achates_tv_active% "active:spec.CallReturnsArrayKt#make(II)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallReturnsArrayKt#make(II)[I" (achates_tv_active% "active:spec.CallReturnsArrayKt#make(II)[I:0")

achates_tv_reads _root_.Ir.doc "spec.CallReturnsArrayKt#make(II)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallReturnsArrayKt#make(II)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#make(II)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#make(II)[I:0") "spec.CallReturnsArrayKt#make(II)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#make(II)[I:0") (achates_tv_active% "active:spec.CallReturnsArrayKt#make(II)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#make(II)[I:0") "spec.CallReturnsArrayKt#make(II)[I"

achates_tv_words _root_.Ir.doc "spec.CallReturnsArrayKt#make(II)[I"

achates_tv_activation_root _root_.Ir.doc "spec.CallReturnsArrayKt#makeAndSet(I)[I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallReturnsArrayKt#makeAndSet(I)[I" "spec.CallReturnsArrayKt#make(II)[I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallReturnsArrayKt#makeAndSet(I)[I" "spec.CallReturnsArrayKt#makeAndSet(I)[I" "spec.CallReturnsArrayKt#make(II)[I"

achates_tv_active_leaf "active:spec.CallReturnsArrayKt#makeAndSet(I)[I:0" ["spec.CallReturnsArrayKt#make(II)[I", "spec.CallReturnsArrayKt#makeAndSet(I)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallReturnsArrayKt#makeAndSet(I)[I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallReturnsArrayKt#makeAndSet(I)[I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallReturnsArrayKt#makeAndSet(I)[I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallReturnsArrayKt#makeAndSet(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallReturnsArrayKt#makeAndSet(I)[I:0") "spec.CallReturnsArrayKt#make(II)[I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallReturnsArrayKt#makeAndSet(I)[I:0") "spec.CallReturnsArrayKt#makeAndSet(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallReturnsArrayKt#make(II)[I") (achates_tv_active% "active:spec.CallReturnsArrayKt#makeAndSet(I)[I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallReturnsArrayKt#makeAndSet(I)[I") (achates_tv_active% "active:spec.CallReturnsArrayKt#makeAndSet(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#makeAndSet(I)[I:0") (achates_tv_active% "active:spec.CallReturnsArrayKt#makeAndSet(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#makeAndSet(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallReturnsArrayKt#makeAndSet(I)[I" (achates_tv_active% "active:spec.CallReturnsArrayKt#makeAndSet(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallReturnsArrayKt#makeAndSet(I)[I" (achates_tv_active% "active:spec.CallReturnsArrayKt#makeAndSet(I)[I:0")

achates_tv_reads _root_.Ir.doc "spec.CallReturnsArrayKt#makeAndSet(I)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallReturnsArrayKt#makeAndSet(I)[I"

achates_tv_route_record _root_.Ir.doc "spec.CallReturnsArrayKt#makeAndSet(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#makeAndSet(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#makeAndSet(I)[I:0") "spec.CallReturnsArrayKt#make(II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#makeAndSet(I)[I:0") "spec.CallReturnsArrayKt#makeAndSet(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#makeAndSet(I)[I:0") (achates_tv_active% "active:spec.CallReturnsArrayKt#makeAndSet(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#makeAndSet(I)[I:0") "spec.CallReturnsArrayKt#makeAndSet(I)[I"

achates_tv_words _root_.Ir.doc "spec.CallReturnsArrayKt#makeAndSet(I)[I"

achates_tv_activation_root _root_.Ir.doc "spec.CallReturnsArrayKt#twoCalls(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallReturnsArrayKt#twoCalls(I)I" "spec.CallReturnsArrayKt#copyOf([I)[I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallReturnsArrayKt#twoCalls(I)I" "spec.CallReturnsArrayKt#twoCalls(I)I" "spec.CallReturnsArrayKt#copyOf([I)[I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallReturnsArrayKt#twoCalls(I)I" "spec.CallReturnsArrayKt#make(II)[I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallReturnsArrayKt#twoCalls(I)I" "spec.CallReturnsArrayKt#twoCalls(I)I" "spec.CallReturnsArrayKt#make(II)[I"

achates_tv_active_leaf "active:spec.CallReturnsArrayKt#twoCalls(I)I:0" ["spec.CallReturnsArrayKt#copyOf([I)[I", "spec.CallReturnsArrayKt#make(II)[I", "spec.CallReturnsArrayKt#twoCalls(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallReturnsArrayKt#twoCalls(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallReturnsArrayKt#twoCalls(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallReturnsArrayKt#twoCalls(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallReturnsArrayKt#twoCalls(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallReturnsArrayKt#twoCalls(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallReturnsArrayKt#twoCalls(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallReturnsArrayKt#twoCalls(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallReturnsArrayKt#twoCalls(I)I:0") "spec.CallReturnsArrayKt#copyOf([I)[I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallReturnsArrayKt#twoCalls(I)I:0") "spec.CallReturnsArrayKt#make(II)[I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallReturnsArrayKt#twoCalls(I)I:0") "spec.CallReturnsArrayKt#twoCalls(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallReturnsArrayKt#copyOf([I)[I") (achates_tv_active% "active:spec.CallReturnsArrayKt#twoCalls(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallReturnsArrayKt#make(II)[I") (achates_tv_active% "active:spec.CallReturnsArrayKt#twoCalls(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallReturnsArrayKt#twoCalls(I)I") (achates_tv_active% "active:spec.CallReturnsArrayKt#twoCalls(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#twoCalls(I)I:0") (achates_tv_active% "active:spec.CallReturnsArrayKt#twoCalls(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#twoCalls(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallReturnsArrayKt#twoCalls(I)I" (achates_tv_active% "active:spec.CallReturnsArrayKt#twoCalls(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallReturnsArrayKt#twoCalls(I)I" (achates_tv_active% "active:spec.CallReturnsArrayKt#twoCalls(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallReturnsArrayKt#twoCalls(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallReturnsArrayKt#twoCalls(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallReturnsArrayKt#twoCalls(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#twoCalls(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#twoCalls(I)I:0") "spec.CallReturnsArrayKt#copyOf([I)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#twoCalls(I)I:0") "spec.CallReturnsArrayKt#make(II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#twoCalls(I)I:0") "spec.CallReturnsArrayKt#twoCalls(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#twoCalls(I)I:0") (achates_tv_active% "active:spec.CallReturnsArrayKt#twoCalls(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#twoCalls(I)I:0") "spec.CallReturnsArrayKt#twoCalls(I)I"

achates_tv_words _root_.Ir.doc "spec.CallReturnsArrayKt#twoCalls(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallReturnsArrayKt#useMade(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallReturnsArrayKt#useMade(I)I" "spec.CallReturnsArrayKt#make(II)[I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallReturnsArrayKt#useMade(I)I" "spec.CallReturnsArrayKt#useMade(I)I" "spec.CallReturnsArrayKt#make(II)[I"

achates_tv_active_leaf "active:spec.CallReturnsArrayKt#useMade(I)I:0" ["spec.CallReturnsArrayKt#make(II)[I", "spec.CallReturnsArrayKt#useMade(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallReturnsArrayKt#useMade(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallReturnsArrayKt#useMade(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallReturnsArrayKt#useMade(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallReturnsArrayKt#useMade(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallReturnsArrayKt#useMade(I)I:0") "spec.CallReturnsArrayKt#make(II)[I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallReturnsArrayKt#useMade(I)I:0") "spec.CallReturnsArrayKt#useMade(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallReturnsArrayKt#make(II)[I") (achates_tv_active% "active:spec.CallReturnsArrayKt#useMade(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallReturnsArrayKt#useMade(I)I") (achates_tv_active% "active:spec.CallReturnsArrayKt#useMade(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#useMade(I)I:0") (achates_tv_active% "active:spec.CallReturnsArrayKt#useMade(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#useMade(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallReturnsArrayKt#useMade(I)I" (achates_tv_active% "active:spec.CallReturnsArrayKt#useMade(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallReturnsArrayKt#useMade(I)I" (achates_tv_active% "active:spec.CallReturnsArrayKt#useMade(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallReturnsArrayKt#useMade(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallReturnsArrayKt#useMade(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallReturnsArrayKt#useMade(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#useMade(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#useMade(I)I:0") "spec.CallReturnsArrayKt#make(II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#useMade(I)I:0") "spec.CallReturnsArrayKt#useMade(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#useMade(I)I:0") (achates_tv_active% "active:spec.CallReturnsArrayKt#useMade(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#useMade(I)I:0") "spec.CallReturnsArrayKt#useMade(I)I"

achates_tv_words _root_.Ir.doc "spec.CallReturnsArrayKt#useMade(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallReturnsArrayKt#viaCopy([I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallReturnsArrayKt#viaCopy([I)I" "spec.CallReturnsArrayKt#copyOf([I)[I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallReturnsArrayKt#viaCopy([I)I" "spec.CallReturnsArrayKt#viaCopy([I)I" "spec.CallReturnsArrayKt#copyOf([I)[I"

achates_tv_active_leaf "active:spec.CallReturnsArrayKt#viaCopy([I)I:0" ["spec.CallReturnsArrayKt#copyOf([I)[I", "spec.CallReturnsArrayKt#viaCopy([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallReturnsArrayKt#viaCopy([I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallReturnsArrayKt#viaCopy([I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallReturnsArrayKt#viaCopy([I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallReturnsArrayKt#viaCopy([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallReturnsArrayKt#viaCopy([I)I:0") "spec.CallReturnsArrayKt#copyOf([I)[I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallReturnsArrayKt#viaCopy([I)I:0") "spec.CallReturnsArrayKt#viaCopy([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallReturnsArrayKt#copyOf([I)[I") (achates_tv_active% "active:spec.CallReturnsArrayKt#viaCopy([I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallReturnsArrayKt#viaCopy([I)I") (achates_tv_active% "active:spec.CallReturnsArrayKt#viaCopy([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#viaCopy([I)I:0") (achates_tv_active% "active:spec.CallReturnsArrayKt#viaCopy([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#viaCopy([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallReturnsArrayKt#viaCopy([I)I" (achates_tv_active% "active:spec.CallReturnsArrayKt#viaCopy([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallReturnsArrayKt#viaCopy([I)I" (achates_tv_active% "active:spec.CallReturnsArrayKt#viaCopy([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallReturnsArrayKt#viaCopy([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallReturnsArrayKt#viaCopy([I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallReturnsArrayKt#viaCopy([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#viaCopy([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#viaCopy([I)I:0") "spec.CallReturnsArrayKt#copyOf([I)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#viaCopy([I)I:0") "spec.CallReturnsArrayKt#viaCopy([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#viaCopy([I)I:0") (achates_tv_active% "active:spec.CallReturnsArrayKt#viaCopy([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallReturnsArrayKt#viaCopy([I)I:0") "spec.CallReturnsArrayKt#viaCopy([I)I"

achates_tv_words _root_.Ir.doc "spec.CallReturnsArrayKt#viaCopy([I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallReturnsArrayKt.copyOf.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.CallReturnsArrayKt.copyOf.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallReturnsArrayKt.copyOf.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallReturnsArrayKt.make.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.CallReturnsArrayKt.make.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallReturnsArrayKt.make.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallReturnsArrayKt.useMade.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.CallReturnsArrayKt.useMade.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallReturnsArrayKt.useMade.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.CallReturnsArrayKt#chain(I)[I" _root_.spec.CallReturnsArrayKt.chain

achates_tv_scalar_entry _root_.Ir.doc "spec.CallReturnsArrayKt#copyOf([I)[I" _root_.spec.CallReturnsArrayKt.copyOf

achates_tv_scalar_entry _root_.Ir.doc "spec.CallReturnsArrayKt#keep([[II)V" _root_.spec.CallReturnsArrayKt.keep

achates_tv_scalar_entry _root_.Ir.doc "spec.CallReturnsArrayKt#make(II)[I" _root_.spec.CallReturnsArrayKt.make

achates_tv_scalar_entry _root_.Ir.doc "spec.CallReturnsArrayKt#makeAndSet(I)[I" _root_.spec.CallReturnsArrayKt.makeAndSet

achates_tv_scalar_entry _root_.Ir.doc "spec.CallReturnsArrayKt#twoCalls(I)I" _root_.spec.CallReturnsArrayKt.twoCalls

achates_tv_scalar_entry _root_.Ir.doc "spec.CallReturnsArrayKt#useMade(I)I" _root_.spec.CallReturnsArrayKt.useMade

achates_tv_scalar_entry _root_.Ir.doc "spec.CallReturnsArrayKt#viaCopy([I)I" _root_.spec.CallReturnsArrayKt.viaCopy

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArrayKt#make(II)[I" _root_.spec.CallReturnsArrayKt.make _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArrayKt#make(II)[I" _root_.spec.CallReturnsArrayKt.make _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallReturnsArrayKt#make(II)[I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.CallReturnsArrayKt.make.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallReturnsArrayKt#make(II)[I" _root_.spec.CallReturnsArrayKt.make [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArrayKt#chain(I)[I" _root_.spec.CallReturnsArrayKt.chain _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArrayKt#chain(I)[I" _root_.spec.CallReturnsArrayKt.chain _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallReturnsArrayKt#chain(I)[I"
-- tv-kinds: call.static,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.CallReturnsArrayKt.chain.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallReturnsArrayKt#chain(I)[I" _root_.spec.CallReturnsArrayKt.chain [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArrayKt#copyOf([I)[I" _root_.spec.CallReturnsArrayKt.copyOf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArrayKt#copyOf([I)[I" _root_.spec.CallReturnsArrayKt.copyOf _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallReturnsArrayKt#copyOf([I)[I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.CallReturnsArrayKt.copyOf.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallReturnsArrayKt#copyOf([I)[I" _root_.spec.CallReturnsArrayKt.copyOf [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArrayKt#keep([[II)V" _root_.spec.CallReturnsArrayKt.keep _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArrayKt#keep([[II)V" _root_.spec.CallReturnsArrayKt.keep _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallReturnsArrayKt#keep([[II)V"
-- tv-kinds: call.static,expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.CallReturnsArrayKt.keep.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallReturnsArrayKt#keep([[II)V" _root_.spec.CallReturnsArrayKt.keep [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArrayKt#makeAndSet(I)[I" _root_.spec.CallReturnsArrayKt.makeAndSet _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArrayKt#makeAndSet(I)[I" _root_.spec.CallReturnsArrayKt.makeAndSet _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallReturnsArrayKt#makeAndSet(I)[I"
-- tv-kinds: call.static,expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.CallReturnsArrayKt.makeAndSet.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallReturnsArrayKt#makeAndSet(I)[I" _root_.spec.CallReturnsArrayKt.makeAndSet [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArrayKt#twoCalls(I)I" _root_.spec.CallReturnsArrayKt.twoCalls _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArrayKt#twoCalls(I)I" _root_.spec.CallReturnsArrayKt.twoCalls _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallReturnsArrayKt#twoCalls(I)I"
-- tv-kinds: call.static,expr.alen,expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.CallReturnsArrayKt.twoCalls.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallReturnsArrayKt#twoCalls(I)I" _root_.spec.CallReturnsArrayKt.twoCalls [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArrayKt#useMade(I)I" _root_.spec.CallReturnsArrayKt.useMade _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArrayKt#useMade(I)I" _root_.spec.CallReturnsArrayKt.useMade _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallReturnsArrayKt#useMade(I)I"
-- tv-kinds: call.static,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.CallReturnsArrayKt.useMade.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallReturnsArrayKt#useMade(I)I" _root_.spec.CallReturnsArrayKt.useMade [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArrayKt#viaCopy([I)I" _root_.spec.CallReturnsArrayKt.viaCopy _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallReturnsArrayKt#viaCopy([I)I" _root_.spec.CallReturnsArrayKt.viaCopy _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallReturnsArrayKt#viaCopy([I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.CallReturnsArrayKt.viaCopy.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallReturnsArrayKt#viaCopy([I)I" _root_.spec.CallReturnsArrayKt.viaCopy [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
