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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.RecursionArrayKt#copyRec([I[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.RecursionArrayKt#fill([III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.RecursionArrayKt#ping([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.RecursionArrayKt#pong([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.RecursionArrayKt#reverse([III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.RecursionArrayKt#sumFrom([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.RecursionArrayKt#sumRange([III)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArrayKt#copyRec([I[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArrayKt#fill([III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArrayKt#ping([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArrayKt#pong([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArrayKt#reverse([III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArrayKt#sumFrom([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArrayKt#sumRange([III)I"

achates_tv_activation_root _root_.Ir.doc "tricky.RecursionArrayKt#copyRec([I[II)V"

achates_tv_active_leaf "active:tricky.RecursionArrayKt#copyRec([I[II)V:0" ["tricky.RecursionArrayKt#copyRec([I[II)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionArrayKt#copyRec([I[II)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.RecursionArrayKt#copyRec([I[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionArrayKt#copyRec([I[II)V:0") "tricky.RecursionArrayKt#copyRec([I[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionArrayKt#copyRec([I[II)V") (achates_tv_active% "active:tricky.RecursionArrayKt#copyRec([I[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#copyRec([I[II)V:0") (achates_tv_active% "active:tricky.RecursionArrayKt#copyRec([I[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#copyRec([I[II)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.RecursionArrayKt#copyRec([I[II)V" (achates_tv_active% "active:tricky.RecursionArrayKt#copyRec([I[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.RecursionArrayKt#copyRec([I[II)V" (achates_tv_active% "active:tricky.RecursionArrayKt#copyRec([I[II)V:0")

achates_tv_reads _root_.Ir.doc "tricky.RecursionArrayKt#copyRec([I[II)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.RecursionArrayKt#copyRec([I[II)V"

achates_tv_route_record _root_.Ir.doc "tricky.RecursionArrayKt#copyRec([I[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#copyRec([I[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#copyRec([I[II)V:0") "tricky.RecursionArrayKt#copyRec([I[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#copyRec([I[II)V:0") (achates_tv_active% "active:tricky.RecursionArrayKt#copyRec([I[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#copyRec([I[II)V:0") "tricky.RecursionArrayKt#copyRec([I[II)V"

achates_tv_words _root_.Ir.doc "tricky.RecursionArrayKt#copyRec([I[II)V"

achates_tv_activation_root _root_.Ir.doc "tricky.RecursionArrayKt#fill([III)V"

achates_tv_active_leaf "active:tricky.RecursionArrayKt#fill([III)V:0" ["tricky.RecursionArrayKt#fill([III)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionArrayKt#fill([III)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.RecursionArrayKt#fill([III)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionArrayKt#fill([III)V:0") "tricky.RecursionArrayKt#fill([III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionArrayKt#fill([III)V") (achates_tv_active% "active:tricky.RecursionArrayKt#fill([III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#fill([III)V:0") (achates_tv_active% "active:tricky.RecursionArrayKt#fill([III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#fill([III)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.RecursionArrayKt#fill([III)V" (achates_tv_active% "active:tricky.RecursionArrayKt#fill([III)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.RecursionArrayKt#fill([III)V" (achates_tv_active% "active:tricky.RecursionArrayKt#fill([III)V:0")

achates_tv_reads _root_.Ir.doc "tricky.RecursionArrayKt#fill([III)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.RecursionArrayKt#fill([III)V"

achates_tv_route_record _root_.Ir.doc "tricky.RecursionArrayKt#fill([III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#fill([III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#fill([III)V:0") "tricky.RecursionArrayKt#fill([III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#fill([III)V:0") (achates_tv_active% "active:tricky.RecursionArrayKt#fill([III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#fill([III)V:0") "tricky.RecursionArrayKt#fill([III)V"

achates_tv_words _root_.Ir.doc "tricky.RecursionArrayKt#fill([III)V"

achates_tv_activation_root _root_.Ir.doc "tricky.RecursionArrayKt#ping([II)V"

achates_tv_activation_edge _root_.Ir.doc "tricky.RecursionArrayKt#ping([II)V" "tricky.RecursionArrayKt#pong([II)V"

achates_tv_activation_reach _root_.Ir.doc "tricky.RecursionArrayKt#ping([II)V" "tricky.RecursionArrayKt#ping([II)V" "tricky.RecursionArrayKt#pong([II)V"

achates_tv_active_leaf "active:tricky.RecursionArrayKt#ping([II)V:0" ["tricky.RecursionArrayKt#ping([II)V", "tricky.RecursionArrayKt#pong([II)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionArrayKt#ping([II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionArrayKt#ping([II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.RecursionArrayKt#ping([II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.RecursionArrayKt#ping([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionArrayKt#ping([II)V:0") "tricky.RecursionArrayKt#ping([II)V"

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionArrayKt#ping([II)V:0") "tricky.RecursionArrayKt#pong([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionArrayKt#ping([II)V") (achates_tv_active% "active:tricky.RecursionArrayKt#ping([II)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionArrayKt#pong([II)V") (achates_tv_active% "active:tricky.RecursionArrayKt#ping([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#ping([II)V:0") (achates_tv_active% "active:tricky.RecursionArrayKt#ping([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#ping([II)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.RecursionArrayKt#ping([II)V" (achates_tv_active% "active:tricky.RecursionArrayKt#ping([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.RecursionArrayKt#ping([II)V" (achates_tv_active% "active:tricky.RecursionArrayKt#ping([II)V:0")

achates_tv_reads _root_.Ir.doc "tricky.RecursionArrayKt#ping([II)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.RecursionArrayKt#ping([II)V"

achates_tv_route_record _root_.Ir.doc "tricky.RecursionArrayKt#ping([II)V"

achates_tv_route_record _root_.Ir.doc "tricky.RecursionArrayKt#pong([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#ping([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#ping([II)V:0") "tricky.RecursionArrayKt#ping([II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#ping([II)V:0") "tricky.RecursionArrayKt#pong([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#ping([II)V:0") (achates_tv_active% "active:tricky.RecursionArrayKt#ping([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#ping([II)V:0") "tricky.RecursionArrayKt#ping([II)V"

achates_tv_words _root_.Ir.doc "tricky.RecursionArrayKt#ping([II)V"

achates_tv_activation_root _root_.Ir.doc "tricky.RecursionArrayKt#pong([II)V"

achates_tv_activation_edge _root_.Ir.doc "tricky.RecursionArrayKt#pong([II)V" "tricky.RecursionArrayKt#ping([II)V"

achates_tv_activation_reach _root_.Ir.doc "tricky.RecursionArrayKt#pong([II)V" "tricky.RecursionArrayKt#pong([II)V" "tricky.RecursionArrayKt#ping([II)V"

achates_tv_activation_included _root_.Ir.doc "tricky.RecursionArrayKt#pong([II)V" (achates_tv_active% "active:tricky.RecursionArrayKt#ping([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.RecursionArrayKt#pong([II)V" (achates_tv_active% "active:tricky.RecursionArrayKt#ping([II)V:0")

achates_tv_reads _root_.Ir.doc "tricky.RecursionArrayKt#pong([II)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.RecursionArrayKt#pong([II)V"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#ping([II)V:0") "tricky.RecursionArrayKt#pong([II)V"

achates_tv_words _root_.Ir.doc "tricky.RecursionArrayKt#pong([II)V"

achates_tv_activation_root _root_.Ir.doc "tricky.RecursionArrayKt#reverse([III)V"

achates_tv_active_leaf "active:tricky.RecursionArrayKt#reverse([III)V:0" ["tricky.RecursionArrayKt#reverse([III)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionArrayKt#reverse([III)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.RecursionArrayKt#reverse([III)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionArrayKt#reverse([III)V:0") "tricky.RecursionArrayKt#reverse([III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionArrayKt#reverse([III)V") (achates_tv_active% "active:tricky.RecursionArrayKt#reverse([III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#reverse([III)V:0") (achates_tv_active% "active:tricky.RecursionArrayKt#reverse([III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#reverse([III)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.RecursionArrayKt#reverse([III)V" (achates_tv_active% "active:tricky.RecursionArrayKt#reverse([III)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.RecursionArrayKt#reverse([III)V" (achates_tv_active% "active:tricky.RecursionArrayKt#reverse([III)V:0")

achates_tv_reads _root_.Ir.doc "tricky.RecursionArrayKt#reverse([III)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.RecursionArrayKt#reverse([III)V"

achates_tv_route_record _root_.Ir.doc "tricky.RecursionArrayKt#reverse([III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#reverse([III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#reverse([III)V:0") "tricky.RecursionArrayKt#reverse([III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#reverse([III)V:0") (achates_tv_active% "active:tricky.RecursionArrayKt#reverse([III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#reverse([III)V:0") "tricky.RecursionArrayKt#reverse([III)V"

achates_tv_words _root_.Ir.doc "tricky.RecursionArrayKt#reverse([III)V"

achates_tv_activation_root _root_.Ir.doc "tricky.RecursionArrayKt#sumFrom([II)I"

achates_tv_active_leaf "active:tricky.RecursionArrayKt#sumFrom([II)I:0" ["tricky.RecursionArrayKt#sumFrom([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionArrayKt#sumFrom([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.RecursionArrayKt#sumFrom([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionArrayKt#sumFrom([II)I:0") "tricky.RecursionArrayKt#sumFrom([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionArrayKt#sumFrom([II)I") (achates_tv_active% "active:tricky.RecursionArrayKt#sumFrom([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#sumFrom([II)I:0") (achates_tv_active% "active:tricky.RecursionArrayKt#sumFrom([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#sumFrom([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.RecursionArrayKt#sumFrom([II)I" (achates_tv_active% "active:tricky.RecursionArrayKt#sumFrom([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.RecursionArrayKt#sumFrom([II)I" (achates_tv_active% "active:tricky.RecursionArrayKt#sumFrom([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.RecursionArrayKt#sumFrom([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.RecursionArrayKt#sumFrom([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.RecursionArrayKt#sumFrom([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#sumFrom([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#sumFrom([II)I:0") "tricky.RecursionArrayKt#sumFrom([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#sumFrom([II)I:0") (achates_tv_active% "active:tricky.RecursionArrayKt#sumFrom([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#sumFrom([II)I:0") "tricky.RecursionArrayKt#sumFrom([II)I"

achates_tv_words _root_.Ir.doc "tricky.RecursionArrayKt#sumFrom([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.RecursionArrayKt#sumRange([III)I"

achates_tv_active_leaf "active:tricky.RecursionArrayKt#sumRange([III)I:0" ["tricky.RecursionArrayKt#sumRange([III)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionArrayKt#sumRange([III)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.RecursionArrayKt#sumRange([III)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionArrayKt#sumRange([III)I:0") "tricky.RecursionArrayKt#sumRange([III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionArrayKt#sumRange([III)I") (achates_tv_active% "active:tricky.RecursionArrayKt#sumRange([III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#sumRange([III)I:0") (achates_tv_active% "active:tricky.RecursionArrayKt#sumRange([III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#sumRange([III)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.RecursionArrayKt#sumRange([III)I" (achates_tv_active% "active:tricky.RecursionArrayKt#sumRange([III)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.RecursionArrayKt#sumRange([III)I" (achates_tv_active% "active:tricky.RecursionArrayKt#sumRange([III)I:0")

achates_tv_reads _root_.Ir.doc "tricky.RecursionArrayKt#sumRange([III)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.RecursionArrayKt#sumRange([III)I"

achates_tv_route_record _root_.Ir.doc "tricky.RecursionArrayKt#sumRange([III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#sumRange([III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#sumRange([III)I:0") "tricky.RecursionArrayKt#sumRange([III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#sumRange([III)I:0") (achates_tv_active% "active:tricky.RecursionArrayKt#sumRange([III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArrayKt#sumRange([III)I:0") "tricky.RecursionArrayKt#sumRange([III)I"

achates_tv_words _root_.Ir.doc "tricky.RecursionArrayKt#sumRange([III)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArrayKt.ping 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArrayKt.ping 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArrayKt.ping
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArrayKt.ping 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArrayKt.ping 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArrayKt.ping 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArrayKt.ping 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArrayKt.ping 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArrayKt.ping 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArrayKt.ping 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArrayKt.ping
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArrayKt.ping
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArrayKt.ping
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArrayKt.pong
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArrayKt.pong
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArrayKt.ping
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArrayKt.pong
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArrayKt.ping "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArrayKt.pong "excluded"
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArrayKt.ping "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArrayKt.ping "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArrayKt.ping "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArrayKt.ping "method" 2
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArrayKt.pong "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArrayKt.pong "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArrayKt.pong "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArrayKt.pong "method" 2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArrayKt.copyRec "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.RecursionArrayKt.copyRec
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArrayKt.copyRec
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArrayKt.fill "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.RecursionArrayKt.fill
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArrayKt.fill
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArrayKt.reverse "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.RecursionArrayKt.reverse
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArrayKt.reverse
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArrayKt.sumFrom "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.RecursionArrayKt.sumFrom
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArrayKt.sumFrom
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArrayKt.sumRange "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.RecursionArrayKt.sumRange
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArrayKt.sumRange

achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method0") _root_.tricky.RecursionArrayKt.copyRec "reference"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method1") _root_.tricky.RecursionArrayKt.fill "reference"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method2") _root_.tricky.RecursionArrayKt.ping "reference"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method3") _root_.tricky.RecursionArrayKt.pong "reference"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method4") _root_.tricky.RecursionArrayKt.reverse "reference"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method7") _root_.tricky.RecursionArrayKt.sumFrom "reference"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method8") _root_.tricky.RecursionArrayKt.sumRange "reference"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.RecursionArrayKt#copyRec([I[II)V" _root_.tricky.RecursionArrayKt.copyRec

achates_tv_scalar_entry _root_.Ir.doc "tricky.RecursionArrayKt#fill([III)V" _root_.tricky.RecursionArrayKt.fill

achates_tv_scalar_entry _root_.Ir.doc "tricky.RecursionArrayKt#ping([II)V" _root_.tricky.RecursionArrayKt.ping

achates_tv_scalar_entry _root_.Ir.doc "tricky.RecursionArrayKt#pong([II)V" _root_.tricky.RecursionArrayKt.pong

achates_tv_scalar_entry _root_.Ir.doc "tricky.RecursionArrayKt#reverse([III)V" _root_.tricky.RecursionArrayKt.reverse

achates_tv_scalar_entry _root_.Ir.doc "tricky.RecursionArrayKt#sumFrom([II)I" _root_.tricky.RecursionArrayKt.sumFrom

achates_tv_scalar_entry _root_.Ir.doc "tricky.RecursionArrayKt#sumRange([III)I" _root_.tricky.RecursionArrayKt.sumRange

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArrayKt#copyRec([I[II)V" _root_.tricky.RecursionArrayKt.copyRec _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArrayKt#copyRec([I[II)V" _root_.tricky.RecursionArrayKt.copyRec _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.RecursionArrayKt#copyRec([I[II)V"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmplt,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.RecursionArrayKt.copyRec.tv : _root_.Sem.tv _root_.Ir.doc "tricky.RecursionArrayKt#copyRec([I[II)V" _root_.tricky.RecursionArrayKt.copyRec [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArrayKt#fill([III)V" _root_.tricky.RecursionArrayKt.fill _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArrayKt#fill([III)V" _root_.tricky.RecursionArrayKt.fill _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.RecursionArrayKt#fill([III)V"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.RecursionArrayKt.fill.tv : _root_.Sem.tv _root_.Ir.doc "tricky.RecursionArrayKt#fill([III)V" _root_.tricky.RecursionArrayKt.fill [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArrayKt#ping([II)V" _root_.tricky.RecursionArrayKt.ping _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArrayKt#ping([II)V" _root_.tricky.RecursionArrayKt.ping _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.RecursionArrayKt#ping([II)V"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.RecursionArrayKt.ping.tv : _root_.Sem.tv _root_.Ir.doc "tricky.RecursionArrayKt#ping([II)V" _root_.tricky.RecursionArrayKt.ping [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArrayKt#pong([II)V" _root_.tricky.RecursionArrayKt.pong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArrayKt#pong([II)V" _root_.tricky.RecursionArrayKt.pong _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.RecursionArrayKt#pong([II)V"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.RecursionArrayKt.pong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.RecursionArrayKt#pong([II)V" _root_.tricky.RecursionArrayKt.pong [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArrayKt#reverse([III)V" _root_.tricky.RecursionArrayKt.reverse _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArrayKt#reverse([III)V" _root_.tricky.RecursionArrayKt.reverse _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.RecursionArrayKt#reverse([III)V"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.isub,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.RecursionArrayKt.reverse.tv : _root_.Sem.tv _root_.Ir.doc "tricky.RecursionArrayKt#reverse([III)V" _root_.tricky.RecursionArrayKt.reverse [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArrayKt#sumFrom([II)I" _root_.tricky.RecursionArrayKt.sumFrom _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArrayKt#sumFrom([II)I" _root_.tricky.RecursionArrayKt.sumFrom _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.RecursionArrayKt#sumFrom([II)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.RecursionArrayKt.sumFrom.tv : _root_.Sem.tv _root_.Ir.doc "tricky.RecursionArrayKt#sumFrom([II)I" _root_.tricky.RecursionArrayKt.sumFrom [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArrayKt#sumRange([III)I" _root_.tricky.RecursionArrayKt.sumRange _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArrayKt#sumRange([III)I" _root_.tricky.RecursionArrayKt.sumRange _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.RecursionArrayKt#sumRange([III)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.idiv,op.isub,place.elem,place.local,stmt.assign,stmt.check.divisor,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.RecursionArrayKt.sumRange.tv : _root_.Sem.tv _root_.Ir.doc "tricky.RecursionArrayKt#sumRange([III)I" _root_.tricky.RecursionArrayKt.sumRange [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
