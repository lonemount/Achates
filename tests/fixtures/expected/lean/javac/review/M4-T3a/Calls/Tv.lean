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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 10

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 11

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 12

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 13

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls#evenPair([I[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls#fillRec([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls#oddPair([I[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls#tri1([I[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls#tri2([I[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls#tri3([I[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls#writeBoth(Lreview/Box;[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls#writeX(Lreview/Box;[I)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review.Box"

achates_tv_class_position _root_.Ir.doc "review.Box"

achates_tv_word_vertex _root_.Ir.doc "review.Box"

achates_tv_word_class_closed _root_.Ir.doc "review.Box"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#evenPair([I[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#fillRec([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#oddPair([I[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#tri1([I[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#tri2([I[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#tri3([I[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#writeBoth(Lreview/Box;[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#writeX(Lreview/Box;[I)V"

achates_tv_activation_root _root_.Ir.doc "review.Calls#evenPair([I[II)V"

achates_tv_activation_edge _root_.Ir.doc "review.Calls#evenPair([I[II)V" "review.Calls#oddPair([I[II)V"

achates_tv_activation_reach _root_.Ir.doc "review.Calls#evenPair([I[II)V" "review.Calls#evenPair([I[II)V" "review.Calls#oddPair([I[II)V"

achates_tv_active_leaf "active:review.Calls#evenPair([I[II)V:0" ["review.Calls#evenPair([I[II)V", "review.Calls#oddPair([I[II)V"]

achates_tv_order_key (achates_tv_active% "active:review.Calls#evenPair([I[II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Calls#evenPair([I[II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Calls#evenPair([I[II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Calls#evenPair([I[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Calls#evenPair([I[II)V:0") "review.Calls#evenPair([I[II)V"

achates_tv_reached_member (achates_tv_active% "active:review.Calls#evenPair([I[II)V:0") "review.Calls#oddPair([I[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls#evenPair([I[II)V") (achates_tv_active% "active:review.Calls#evenPair([I[II)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls#oddPair([I[II)V") (achates_tv_active% "active:review.Calls#evenPair([I[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#evenPair([I[II)V:0") (achates_tv_active% "active:review.Calls#evenPair([I[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#evenPair([I[II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Calls#evenPair([I[II)V" (achates_tv_active% "active:review.Calls#evenPair([I[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls#evenPair([I[II)V" (achates_tv_active% "active:review.Calls#evenPair([I[II)V:0")

achates_tv_reads _root_.Ir.doc "review.Calls#evenPair([I[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.Calls#evenPair([I[II)V"

achates_tv_route_record _root_.Ir.doc "review.Calls#evenPair([I[II)V"

achates_tv_route_record _root_.Ir.doc "review.Calls#oddPair([I[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#evenPair([I[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#evenPair([I[II)V:0") "review.Calls#evenPair([I[II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#evenPair([I[II)V:0") "review.Calls#oddPair([I[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#evenPair([I[II)V:0") (achates_tv_active% "active:review.Calls#evenPair([I[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#evenPair([I[II)V:0") "review.Calls#evenPair([I[II)V"

achates_tv_words _root_.Ir.doc "review.Calls#evenPair([I[II)V"

achates_tv_activation_root _root_.Ir.doc "review.Calls#fillRec([II)V"

achates_tv_active_leaf "active:review.Calls#fillRec([II)V:0" ["review.Calls#fillRec([II)V"]

achates_tv_order_key (achates_tv_active% "active:review.Calls#fillRec([II)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Calls#fillRec([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Calls#fillRec([II)V:0") "review.Calls#fillRec([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls#fillRec([II)V") (achates_tv_active% "active:review.Calls#fillRec([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#fillRec([II)V:0") (achates_tv_active% "active:review.Calls#fillRec([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#fillRec([II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Calls#fillRec([II)V" (achates_tv_active% "active:review.Calls#fillRec([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls#fillRec([II)V" (achates_tv_active% "active:review.Calls#fillRec([II)V:0")

achates_tv_reads _root_.Ir.doc "review.Calls#fillRec([II)V"

achates_tv_empty_reads _root_.Ir.doc "review.Calls#fillRec([II)V"

achates_tv_route_record _root_.Ir.doc "review.Calls#fillRec([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#fillRec([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#fillRec([II)V:0") "review.Calls#fillRec([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#fillRec([II)V:0") (achates_tv_active% "active:review.Calls#fillRec([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#fillRec([II)V:0") "review.Calls#fillRec([II)V"

achates_tv_words _root_.Ir.doc "review.Calls#fillRec([II)V"

achates_tv_activation_root _root_.Ir.doc "review.Calls#oddPair([I[II)V"

achates_tv_activation_edge _root_.Ir.doc "review.Calls#oddPair([I[II)V" "review.Calls#evenPair([I[II)V"

achates_tv_activation_reach _root_.Ir.doc "review.Calls#oddPair([I[II)V" "review.Calls#oddPair([I[II)V" "review.Calls#evenPair([I[II)V"

achates_tv_activation_included _root_.Ir.doc "review.Calls#oddPair([I[II)V" (achates_tv_active% "active:review.Calls#evenPair([I[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls#oddPair([I[II)V" (achates_tv_active% "active:review.Calls#evenPair([I[II)V:0")

achates_tv_reads _root_.Ir.doc "review.Calls#oddPair([I[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.Calls#oddPair([I[II)V"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#evenPair([I[II)V:0") "review.Calls#oddPair([I[II)V"

achates_tv_words _root_.Ir.doc "review.Calls#oddPair([I[II)V"

achates_tv_activation_root _root_.Ir.doc "review.Calls#tri1([I[II)V"

achates_tv_activation_edge _root_.Ir.doc "review.Calls#tri1([I[II)V" "review.Calls#tri2([I[II)V"

achates_tv_activation_reach _root_.Ir.doc "review.Calls#tri1([I[II)V" "review.Calls#tri1([I[II)V" "review.Calls#tri2([I[II)V"

achates_tv_activation_edge _root_.Ir.doc "review.Calls#tri2([I[II)V" "review.Calls#tri3([I[II)V"

achates_tv_activation_reach _root_.Ir.doc "review.Calls#tri1([I[II)V" "review.Calls#tri2([I[II)V" "review.Calls#tri3([I[II)V"

achates_tv_active_leaf "active:review.Calls#tri1([I[II)V:0" ["review.Calls#tri1([I[II)V", "review.Calls#tri2([I[II)V", "review.Calls#tri3([I[II)V"]

achates_tv_order_key (achates_tv_active% "active:review.Calls#tri1([I[II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Calls#tri1([I[II)V:0") 1

achates_tv_order_key (achates_tv_active% "active:review.Calls#tri1([I[II)V:0") 2

achates_tv_order_merge (achates_tv_active% "active:review.Calls#tri1([I[II)V:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:review.Calls#tri1([I[II)V:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:review.Calls#tri1([I[II)V:0") 0 4

achates_tv_order (achates_tv_active% "active:review.Calls#tri1([I[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Calls#tri1([I[II)V:0") "review.Calls#tri1([I[II)V"

achates_tv_reached_member (achates_tv_active% "active:review.Calls#tri1([I[II)V:0") "review.Calls#tri2([I[II)V"

achates_tv_reached_member (achates_tv_active% "active:review.Calls#tri1([I[II)V:0") "review.Calls#tri3([I[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls#tri1([I[II)V") (achates_tv_active% "active:review.Calls#tri1([I[II)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls#tri2([I[II)V") (achates_tv_active% "active:review.Calls#tri1([I[II)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls#tri3([I[II)V") (achates_tv_active% "active:review.Calls#tri1([I[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#tri1([I[II)V:0") (achates_tv_active% "active:review.Calls#tri1([I[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#tri1([I[II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Calls#tri1([I[II)V" (achates_tv_active% "active:review.Calls#tri1([I[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls#tri1([I[II)V" (achates_tv_active% "active:review.Calls#tri1([I[II)V:0")

achates_tv_reads _root_.Ir.doc "review.Calls#tri1([I[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.Calls#tri1([I[II)V"

achates_tv_route_record _root_.Ir.doc "review.Calls#tri1([I[II)V"

achates_tv_route_record _root_.Ir.doc "review.Calls#tri2([I[II)V"

achates_tv_route_record _root_.Ir.doc "review.Calls#tri3([I[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#tri1([I[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#tri1([I[II)V:0") "review.Calls#tri1([I[II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#tri1([I[II)V:0") "review.Calls#tri2([I[II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#tri1([I[II)V:0") "review.Calls#tri3([I[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#tri1([I[II)V:0") (achates_tv_active% "active:review.Calls#tri1([I[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#tri1([I[II)V:0") "review.Calls#tri1([I[II)V"

achates_tv_words _root_.Ir.doc "review.Calls#tri1([I[II)V"

achates_tv_activation_root _root_.Ir.doc "review.Calls#tri2([I[II)V"

achates_tv_activation_reach _root_.Ir.doc "review.Calls#tri2([I[II)V" "review.Calls#tri2([I[II)V" "review.Calls#tri3([I[II)V"

achates_tv_activation_edge _root_.Ir.doc "review.Calls#tri3([I[II)V" "review.Calls#tri1([I[II)V"

achates_tv_activation_reach _root_.Ir.doc "review.Calls#tri2([I[II)V" "review.Calls#tri3([I[II)V" "review.Calls#tri1([I[II)V"

achates_tv_activation_included _root_.Ir.doc "review.Calls#tri2([I[II)V" (achates_tv_active% "active:review.Calls#tri1([I[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls#tri2([I[II)V" (achates_tv_active% "active:review.Calls#tri1([I[II)V:0")

achates_tv_reads _root_.Ir.doc "review.Calls#tri2([I[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.Calls#tri2([I[II)V"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#tri1([I[II)V:0") "review.Calls#tri2([I[II)V"

achates_tv_words _root_.Ir.doc "review.Calls#tri2([I[II)V"

achates_tv_activation_root _root_.Ir.doc "review.Calls#tri3([I[II)V"

achates_tv_activation_reach _root_.Ir.doc "review.Calls#tri3([I[II)V" "review.Calls#tri3([I[II)V" "review.Calls#tri1([I[II)V"

achates_tv_activation_reach _root_.Ir.doc "review.Calls#tri3([I[II)V" "review.Calls#tri1([I[II)V" "review.Calls#tri2([I[II)V"

achates_tv_activation_included _root_.Ir.doc "review.Calls#tri3([I[II)V" (achates_tv_active% "active:review.Calls#tri1([I[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls#tri3([I[II)V" (achates_tv_active% "active:review.Calls#tri1([I[II)V:0")

achates_tv_reads _root_.Ir.doc "review.Calls#tri3([I[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.Calls#tri3([I[II)V"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#tri1([I[II)V:0") "review.Calls#tri3([I[II)V"

achates_tv_words _root_.Ir.doc "review.Calls#tri3([I[II)V"

achates_tv_activation_root _root_.Ir.doc "review.Calls#writeBoth(Lreview/Box;[I)V"

achates_tv_active_leaf "active:review.Calls#writeBoth(Lreview/Box;[I)V:0" ["review.Calls#writeBoth(Lreview/Box;[I)V"]

achates_tv_order_key (achates_tv_active% "active:review.Calls#writeBoth(Lreview/Box;[I)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Calls#writeBoth(Lreview/Box;[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Calls#writeBoth(Lreview/Box;[I)V:0") "review.Calls#writeBoth(Lreview/Box;[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls#writeBoth(Lreview/Box;[I)V") (achates_tv_active% "active:review.Calls#writeBoth(Lreview/Box;[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#writeBoth(Lreview/Box;[I)V:0") (achates_tv_active% "active:review.Calls#writeBoth(Lreview/Box;[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#writeBoth(Lreview/Box;[I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Calls#writeBoth(Lreview/Box;[I)V" (achates_tv_active% "active:review.Calls#writeBoth(Lreview/Box;[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls#writeBoth(Lreview/Box;[I)V" (achates_tv_active% "active:review.Calls#writeBoth(Lreview/Box;[I)V:0")

achates_tv_reads _root_.Ir.doc "review.Calls#writeBoth(Lreview/Box;[I)V"

achates_tv_empty_reads _root_.Ir.doc "review.Calls#writeBoth(Lreview/Box;[I)V"

achates_tv_route_record _root_.Ir.doc "review.Calls#writeBoth(Lreview/Box;[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#writeBoth(Lreview/Box;[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#writeBoth(Lreview/Box;[I)V:0") "review.Calls#writeBoth(Lreview/Box;[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#writeBoth(Lreview/Box;[I)V:0") (achates_tv_active% "active:review.Calls#writeBoth(Lreview/Box;[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#writeBoth(Lreview/Box;[I)V:0") "review.Calls#writeBoth(Lreview/Box;[I)V"

achates_tv_words _root_.Ir.doc "review.Calls#writeBoth(Lreview/Box;[I)V"

achates_tv_activation_root _root_.Ir.doc "review.Calls#writeX(Lreview/Box;[I)V"

achates_tv_active_leaf "active:review.Calls#writeX(Lreview/Box;[I)V:0" ["review.Calls#writeX(Lreview/Box;[I)V"]

achates_tv_order_key (achates_tv_active% "active:review.Calls#writeX(Lreview/Box;[I)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Calls#writeX(Lreview/Box;[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Calls#writeX(Lreview/Box;[I)V:0") "review.Calls#writeX(Lreview/Box;[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls#writeX(Lreview/Box;[I)V") (achates_tv_active% "active:review.Calls#writeX(Lreview/Box;[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#writeX(Lreview/Box;[I)V:0") (achates_tv_active% "active:review.Calls#writeX(Lreview/Box;[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#writeX(Lreview/Box;[I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Calls#writeX(Lreview/Box;[I)V" (achates_tv_active% "active:review.Calls#writeX(Lreview/Box;[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls#writeX(Lreview/Box;[I)V" (achates_tv_active% "active:review.Calls#writeX(Lreview/Box;[I)V:0")

achates_tv_reads _root_.Ir.doc "review.Calls#writeX(Lreview/Box;[I)V"

achates_tv_empty_reads _root_.Ir.doc "review.Calls#writeX(Lreview/Box;[I)V"

achates_tv_route_record _root_.Ir.doc "review.Calls#writeX(Lreview/Box;[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#writeX(Lreview/Box;[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#writeX(Lreview/Box;[I)V:0") "review.Calls#writeX(Lreview/Box;[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#writeX(Lreview/Box;[I)V:0") (achates_tv_active% "active:review.Calls#writeX(Lreview/Box;[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#writeX(Lreview/Box;[I)V:0") "review.Calls#writeX(Lreview/Box;[I)V"

achates_tv_words _root_.Ir.doc "review.Calls#writeX(Lreview/Box;[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "review.Box"

achates_tv_subclass_index _root_.Ir.doc "review.Box"

achates_tv_class_node_index _root_.Ir.doc "review.Box"

achates_tv_class_last _root_.Ir.doc "review.Box"

achates_tv_tree_root _root_.Ir.doc "review.Box"

achates_tv_class_fields _root_.Ir.doc "review.Box"

achates_tv_class_names _root_.Ir.doc "review.Box"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "review.Box"

achates_tv_variant_selected _root_.Ir.doc "review.Box"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "review.Box"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "review.Box"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "review.Box"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "review.Box"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.evenPair 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.evenPair 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.evenPair
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.evenPair 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.evenPair 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.evenPair 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.evenPair 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.evenPair 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.evenPair 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.evenPair 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.evenPair
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.evenPair
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.evenPair
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.oddPair
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.oddPair
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.evenPair
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.oddPair
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.evenPair "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.oddPair "excluded"
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.evenPair "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.evenPair "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.evenPair "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.evenPair "method" 2
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.oddPair "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.oddPair "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.oddPair "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.oddPair "method" 2

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri1 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri1 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri1 2
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri1 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri1 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri1 2
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri1 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri1 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri1 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri1 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri1 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri1 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri1 2
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri2
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri3
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri3
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri3
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri1 "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri2 "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri3 "excluded"
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri1 "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri1 "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri1 "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri1 "method" 2
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri2 "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri2 "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri2 "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri2 "method" 2
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri3 "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri3 "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri3 "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.tri3 "method" 2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.fillRec "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Calls.fillRec
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.fillRec

achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method4") _root_.review.Calls.evenPair "reference"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method5") _root_.review.Calls.fillRec "reference"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method8") _root_.review.Calls.oddPair "reference"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method9") _root_.review.Calls.tri1 "reference"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method10") _root_.review.Calls.tri2 "reference"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method11") _root_.review.Calls.tri3 "reference"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Calls#evenPair([I[II)V" _root_.review.Calls.evenPair

achates_tv_scalar_entry _root_.Ir.doc "review.Calls#fillRec([II)V" _root_.review.Calls.fillRec

achates_tv_scalar_entry _root_.Ir.doc "review.Calls#oddPair([I[II)V" _root_.review.Calls.oddPair

achates_tv_scalar_entry _root_.Ir.doc "review.Calls#tri1([I[II)V" _root_.review.Calls.tri1

achates_tv_scalar_entry _root_.Ir.doc "review.Calls#tri2([I[II)V" _root_.review.Calls.tri2

achates_tv_scalar_entry _root_.Ir.doc "review.Calls#tri3([I[II)V" _root_.review.Calls.tri3

achates_tv_scalar_entry _root_.Ir.doc "review.Calls#writeBoth(Lreview/Box;[I)V" _root_.review.Calls.writeBoth

achates_tv_scalar_entry _root_.Ir.doc "review.Calls#writeX(Lreview/Box;[I)V" _root_.review.Calls.writeX

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#evenPair([I[II)V" _root_.review.Calls.evenPair _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#evenPair([I[II)V" _root_.review.Calls.evenPair _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Calls#evenPair([I[II)V"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.isub,place.local,stmt.call,stmt.if,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Calls.evenPair.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls#evenPair([I[II)V" _root_.review.Calls.evenPair [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#oddPair([I[II)V" _root_.review.Calls.oddPair _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#oddPair([I[II)V" _root_.review.Calls.oddPair _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Calls#oddPair([I[II)V"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Calls.oddPair.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls#oddPair([I[II)V" _root_.review.Calls.oddPair [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#fillRec([II)V" _root_.review.Calls.fillRec _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#fillRec([II)V" _root_.review.Calls.fillRec _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Calls#fillRec([II)V"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Calls.fillRec.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls#fillRec([II)V" _root_.review.Calls.fillRec [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#writeX(Lreview/Box;[I)V" _root_.review.Calls.writeX _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#writeX(Lreview/Box;[I)V" _root_.review.Calls.writeX _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Calls#writeX(Lreview/Box;[I)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.field,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem review.Calls.writeX.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls#writeX(Lreview/Box;[I)V" _root_.review.Calls.writeX [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Calls#interiorWriteX(Lreview/Box;)V"
-- tv-kinds: call.overlap,call.static,expr.load,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,type.cls,written-parameter
-- tv-covered: no

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#tri1([I[II)V" _root_.review.Calls.tri1 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#tri1([I[II)V" _root_.review.Calls.tri1 _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Calls#tri1([I[II)V"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Calls.tri1.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls#tri1([I[II)V" _root_.review.Calls.tri1 [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#tri2([I[II)V" _root_.review.Calls.tri2 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#tri2([I[II)V" _root_.review.Calls.tri2 _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Calls#tri2([I[II)V"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.isub,place.local,stmt.call,stmt.if,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Calls.tri2.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls#tri2([I[II)V" _root_.review.Calls.tri2 [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#tri3([I[II)V" _root_.review.Calls.tri3 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#tri3([I[II)V" _root_.review.Calls.tri3 _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Calls#tri3([I[II)V"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.isub,place.local,stmt.call,stmt.if,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Calls.tri3.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls#tri3([I[II)V" _root_.review.Calls.tri3 [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#writeBoth(Lreview/Box;[I)V" _root_.review.Calls.writeBoth _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#writeBoth(Lreview/Box;[I)V" _root_.review.Calls.writeBoth _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Calls#writeBoth(Lreview/Box;[I)V"
-- tv-kinds: expr.const,place.elem,place.field,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem review.Calls.writeBoth.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls#writeBoth(Lreview/Box;[I)V" _root_.review.Calls.writeBoth [0, 1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
