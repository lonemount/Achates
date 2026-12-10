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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.RecursionArray#copyRec([I[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.RecursionArray#fill([III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.RecursionArray#ping([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.RecursionArray#pong([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.RecursionArray#reverse([III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.RecursionArray#sumFrom([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.RecursionArray#sumRange([III)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArray#copyRec([I[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArray#fill([III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArray#ping([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArray#pong([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArray#reverse([III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArray#sumFrom([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArray#sumRange([III)I"

achates_tv_activation_root _root_.Ir.doc "tricky.RecursionArray#copyRec([I[II)V"

achates_tv_active_leaf "active:tricky.RecursionArray#copyRec([I[II)V:0" ["tricky.RecursionArray#copyRec([I[II)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionArray#copyRec([I[II)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.RecursionArray#copyRec([I[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionArray#copyRec([I[II)V:0") "tricky.RecursionArray#copyRec([I[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionArray#copyRec([I[II)V") (achates_tv_active% "active:tricky.RecursionArray#copyRec([I[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#copyRec([I[II)V:0") (achates_tv_active% "active:tricky.RecursionArray#copyRec([I[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#copyRec([I[II)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.RecursionArray#copyRec([I[II)V" (achates_tv_active% "active:tricky.RecursionArray#copyRec([I[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.RecursionArray#copyRec([I[II)V" (achates_tv_active% "active:tricky.RecursionArray#copyRec([I[II)V:0")

achates_tv_reads _root_.Ir.doc "tricky.RecursionArray#copyRec([I[II)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.RecursionArray#copyRec([I[II)V"

achates_tv_route_record _root_.Ir.doc "tricky.RecursionArray#copyRec([I[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#copyRec([I[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#copyRec([I[II)V:0") "tricky.RecursionArray#copyRec([I[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#copyRec([I[II)V:0") (achates_tv_active% "active:tricky.RecursionArray#copyRec([I[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#copyRec([I[II)V:0") "tricky.RecursionArray#copyRec([I[II)V"

achates_tv_words _root_.Ir.doc "tricky.RecursionArray#copyRec([I[II)V"

achates_tv_activation_root _root_.Ir.doc "tricky.RecursionArray#fill([III)V"

achates_tv_active_leaf "active:tricky.RecursionArray#fill([III)V:0" ["tricky.RecursionArray#fill([III)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionArray#fill([III)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.RecursionArray#fill([III)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionArray#fill([III)V:0") "tricky.RecursionArray#fill([III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionArray#fill([III)V") (achates_tv_active% "active:tricky.RecursionArray#fill([III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#fill([III)V:0") (achates_tv_active% "active:tricky.RecursionArray#fill([III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#fill([III)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.RecursionArray#fill([III)V" (achates_tv_active% "active:tricky.RecursionArray#fill([III)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.RecursionArray#fill([III)V" (achates_tv_active% "active:tricky.RecursionArray#fill([III)V:0")

achates_tv_reads _root_.Ir.doc "tricky.RecursionArray#fill([III)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.RecursionArray#fill([III)V"

achates_tv_route_record _root_.Ir.doc "tricky.RecursionArray#fill([III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#fill([III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#fill([III)V:0") "tricky.RecursionArray#fill([III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#fill([III)V:0") (achates_tv_active% "active:tricky.RecursionArray#fill([III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#fill([III)V:0") "tricky.RecursionArray#fill([III)V"

achates_tv_words _root_.Ir.doc "tricky.RecursionArray#fill([III)V"

achates_tv_activation_root _root_.Ir.doc "tricky.RecursionArray#ping([II)V"

achates_tv_activation_edge _root_.Ir.doc "tricky.RecursionArray#ping([II)V" "tricky.RecursionArray#pong([II)V"

achates_tv_activation_reach _root_.Ir.doc "tricky.RecursionArray#ping([II)V" "tricky.RecursionArray#ping([II)V" "tricky.RecursionArray#pong([II)V"

achates_tv_active_leaf "active:tricky.RecursionArray#ping([II)V:0" ["tricky.RecursionArray#ping([II)V", "tricky.RecursionArray#pong([II)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionArray#ping([II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionArray#ping([II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.RecursionArray#ping([II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.RecursionArray#ping([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionArray#ping([II)V:0") "tricky.RecursionArray#ping([II)V"

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionArray#ping([II)V:0") "tricky.RecursionArray#pong([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionArray#ping([II)V") (achates_tv_active% "active:tricky.RecursionArray#ping([II)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionArray#pong([II)V") (achates_tv_active% "active:tricky.RecursionArray#ping([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#ping([II)V:0") (achates_tv_active% "active:tricky.RecursionArray#ping([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#ping([II)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.RecursionArray#ping([II)V" (achates_tv_active% "active:tricky.RecursionArray#ping([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.RecursionArray#ping([II)V" (achates_tv_active% "active:tricky.RecursionArray#ping([II)V:0")

achates_tv_reads _root_.Ir.doc "tricky.RecursionArray#ping([II)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.RecursionArray#ping([II)V"

achates_tv_route_record _root_.Ir.doc "tricky.RecursionArray#ping([II)V"

achates_tv_route_record _root_.Ir.doc "tricky.RecursionArray#pong([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#ping([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#ping([II)V:0") "tricky.RecursionArray#ping([II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#ping([II)V:0") "tricky.RecursionArray#pong([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#ping([II)V:0") (achates_tv_active% "active:tricky.RecursionArray#ping([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#ping([II)V:0") "tricky.RecursionArray#ping([II)V"

achates_tv_words _root_.Ir.doc "tricky.RecursionArray#ping([II)V"

achates_tv_activation_root _root_.Ir.doc "tricky.RecursionArray#pong([II)V"

achates_tv_activation_edge _root_.Ir.doc "tricky.RecursionArray#pong([II)V" "tricky.RecursionArray#ping([II)V"

achates_tv_activation_reach _root_.Ir.doc "tricky.RecursionArray#pong([II)V" "tricky.RecursionArray#pong([II)V" "tricky.RecursionArray#ping([II)V"

achates_tv_activation_included _root_.Ir.doc "tricky.RecursionArray#pong([II)V" (achates_tv_active% "active:tricky.RecursionArray#ping([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.RecursionArray#pong([II)V" (achates_tv_active% "active:tricky.RecursionArray#ping([II)V:0")

achates_tv_reads _root_.Ir.doc "tricky.RecursionArray#pong([II)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.RecursionArray#pong([II)V"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#ping([II)V:0") "tricky.RecursionArray#pong([II)V"

achates_tv_words _root_.Ir.doc "tricky.RecursionArray#pong([II)V"

achates_tv_activation_root _root_.Ir.doc "tricky.RecursionArray#reverse([III)V"

achates_tv_active_leaf "active:tricky.RecursionArray#reverse([III)V:0" ["tricky.RecursionArray#reverse([III)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionArray#reverse([III)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.RecursionArray#reverse([III)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionArray#reverse([III)V:0") "tricky.RecursionArray#reverse([III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionArray#reverse([III)V") (achates_tv_active% "active:tricky.RecursionArray#reverse([III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#reverse([III)V:0") (achates_tv_active% "active:tricky.RecursionArray#reverse([III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#reverse([III)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.RecursionArray#reverse([III)V" (achates_tv_active% "active:tricky.RecursionArray#reverse([III)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.RecursionArray#reverse([III)V" (achates_tv_active% "active:tricky.RecursionArray#reverse([III)V:0")

achates_tv_reads _root_.Ir.doc "tricky.RecursionArray#reverse([III)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.RecursionArray#reverse([III)V"

achates_tv_route_record _root_.Ir.doc "tricky.RecursionArray#reverse([III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#reverse([III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#reverse([III)V:0") "tricky.RecursionArray#reverse([III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#reverse([III)V:0") (achates_tv_active% "active:tricky.RecursionArray#reverse([III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#reverse([III)V:0") "tricky.RecursionArray#reverse([III)V"

achates_tv_words _root_.Ir.doc "tricky.RecursionArray#reverse([III)V"

achates_tv_activation_root _root_.Ir.doc "tricky.RecursionArray#sumFrom([II)I"

achates_tv_active_leaf "active:tricky.RecursionArray#sumFrom([II)I:0" ["tricky.RecursionArray#sumFrom([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionArray#sumFrom([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.RecursionArray#sumFrom([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionArray#sumFrom([II)I:0") "tricky.RecursionArray#sumFrom([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionArray#sumFrom([II)I") (achates_tv_active% "active:tricky.RecursionArray#sumFrom([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#sumFrom([II)I:0") (achates_tv_active% "active:tricky.RecursionArray#sumFrom([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#sumFrom([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.RecursionArray#sumFrom([II)I" (achates_tv_active% "active:tricky.RecursionArray#sumFrom([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.RecursionArray#sumFrom([II)I" (achates_tv_active% "active:tricky.RecursionArray#sumFrom([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.RecursionArray#sumFrom([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.RecursionArray#sumFrom([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.RecursionArray#sumFrom([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#sumFrom([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#sumFrom([II)I:0") "tricky.RecursionArray#sumFrom([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#sumFrom([II)I:0") (achates_tv_active% "active:tricky.RecursionArray#sumFrom([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#sumFrom([II)I:0") "tricky.RecursionArray#sumFrom([II)I"

achates_tv_words _root_.Ir.doc "tricky.RecursionArray#sumFrom([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.RecursionArray#sumRange([III)I"

achates_tv_active_leaf "active:tricky.RecursionArray#sumRange([III)I:0" ["tricky.RecursionArray#sumRange([III)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionArray#sumRange([III)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.RecursionArray#sumRange([III)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionArray#sumRange([III)I:0") "tricky.RecursionArray#sumRange([III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionArray#sumRange([III)I") (achates_tv_active% "active:tricky.RecursionArray#sumRange([III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#sumRange([III)I:0") (achates_tv_active% "active:tricky.RecursionArray#sumRange([III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#sumRange([III)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.RecursionArray#sumRange([III)I" (achates_tv_active% "active:tricky.RecursionArray#sumRange([III)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.RecursionArray#sumRange([III)I" (achates_tv_active% "active:tricky.RecursionArray#sumRange([III)I:0")

achates_tv_reads _root_.Ir.doc "tricky.RecursionArray#sumRange([III)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.RecursionArray#sumRange([III)I"

achates_tv_route_record _root_.Ir.doc "tricky.RecursionArray#sumRange([III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#sumRange([III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#sumRange([III)I:0") "tricky.RecursionArray#sumRange([III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#sumRange([III)I:0") (achates_tv_active% "active:tricky.RecursionArray#sumRange([III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionArray#sumRange([III)I:0") "tricky.RecursionArray#sumRange([III)I"

achates_tv_words _root_.Ir.doc "tricky.RecursionArray#sumRange([III)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArray.ping 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArray.ping 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArray.ping
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArray.ping 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArray.ping 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArray.ping 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArray.ping 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArray.ping 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArray.ping 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArray.ping 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArray.ping
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArray.ping
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArray.ping
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArray.pong
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArray.pong
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArray.ping
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArray.pong
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArray.ping "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArray.pong "excluded"
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArray.ping "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArray.ping "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArray.ping "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArray.ping "method" 2
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArray.pong "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArray.pong "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArray.pong "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArray.pong "method" 2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArray.copyRec "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.RecursionArray.copyRec
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArray.copyRec
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArray.fill "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.RecursionArray.fill
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArray.fill
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArray.reverse "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.RecursionArray.reverse
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArray.reverse
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArray.sumFrom "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.RecursionArray.sumFrom
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArray.sumFrom
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArray.sumRange "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.RecursionArray.sumRange
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionArray.sumRange

achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method0") _root_.tricky.RecursionArray.copyRec "reference"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method1") _root_.tricky.RecursionArray.fill "reference"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method2") _root_.tricky.RecursionArray.ping "reference"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method3") _root_.tricky.RecursionArray.pong "reference"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method4") _root_.tricky.RecursionArray.reverse "reference"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method7") _root_.tricky.RecursionArray.sumFrom "reference"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method8") _root_.tricky.RecursionArray.sumRange "reference"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.RecursionArray#copyRec([I[II)V" _root_.tricky.RecursionArray.copyRec

achates_tv_scalar_entry _root_.Ir.doc "tricky.RecursionArray#fill([III)V" _root_.tricky.RecursionArray.fill

achates_tv_scalar_entry _root_.Ir.doc "tricky.RecursionArray#ping([II)V" _root_.tricky.RecursionArray.ping

achates_tv_scalar_entry _root_.Ir.doc "tricky.RecursionArray#pong([II)V" _root_.tricky.RecursionArray.pong

achates_tv_scalar_entry _root_.Ir.doc "tricky.RecursionArray#reverse([III)V" _root_.tricky.RecursionArray.reverse

achates_tv_scalar_entry _root_.Ir.doc "tricky.RecursionArray#sumFrom([II)I" _root_.tricky.RecursionArray.sumFrom

achates_tv_scalar_entry _root_.Ir.doc "tricky.RecursionArray#sumRange([III)I" _root_.tricky.RecursionArray.sumRange

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArray#copyRec([I[II)V" _root_.tricky.RecursionArray.copyRec _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArray#copyRec([I[II)V" _root_.tricky.RecursionArray.copyRec _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.RecursionArray#copyRec([I[II)V"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmplt,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.RecursionArray.copyRec.tv : _root_.Sem.tv _root_.Ir.doc "tricky.RecursionArray#copyRec([I[II)V" _root_.tricky.RecursionArray.copyRec [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArray#fill([III)V" _root_.tricky.RecursionArray.fill _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArray#fill([III)V" _root_.tricky.RecursionArray.fill _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.RecursionArray#fill([III)V"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.RecursionArray.fill.tv : _root_.Sem.tv _root_.Ir.doc "tricky.RecursionArray#fill([III)V" _root_.tricky.RecursionArray.fill [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArray#ping([II)V" _root_.tricky.RecursionArray.ping _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArray#ping([II)V" _root_.tricky.RecursionArray.ping _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.RecursionArray#ping([II)V"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.RecursionArray.ping.tv : _root_.Sem.tv _root_.Ir.doc "tricky.RecursionArray#ping([II)V" _root_.tricky.RecursionArray.ping [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArray#pong([II)V" _root_.tricky.RecursionArray.pong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArray#pong([II)V" _root_.tricky.RecursionArray.pong _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.RecursionArray#pong([II)V"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.RecursionArray.pong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.RecursionArray#pong([II)V" _root_.tricky.RecursionArray.pong [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArray#reverse([III)V" _root_.tricky.RecursionArray.reverse _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArray#reverse([III)V" _root_.tricky.RecursionArray.reverse _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.RecursionArray#reverse([III)V"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.isub,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.RecursionArray.reverse.tv : _root_.Sem.tv _root_.Ir.doc "tricky.RecursionArray#reverse([III)V" _root_.tricky.RecursionArray.reverse [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArray#sumFrom([II)I" _root_.tricky.RecursionArray.sumFrom _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArray#sumFrom([II)I" _root_.tricky.RecursionArray.sumFrom _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.RecursionArray#sumFrom([II)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.RecursionArray.sumFrom.tv : _root_.Sem.tv _root_.Ir.doc "tricky.RecursionArray#sumFrom([II)I" _root_.tricky.RecursionArray.sumFrom [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArray#sumRange([III)I" _root_.tricky.RecursionArray.sumRange _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionArray#sumRange([III)I" _root_.tricky.RecursionArray.sumRange _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.RecursionArray#sumRange([III)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.idiv,op.isub,place.elem,place.local,stmt.assign,stmt.check.divisor,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.RecursionArray.sumRange.tv : _root_.Sem.tv _root_.Ir.doc "tricky.RecursionArray#sumRange([III)I" _root_.tricky.RecursionArray.sumRange [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
