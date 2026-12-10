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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 1

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 2

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallPrivate#<init>(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallPrivate#addBumped(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallPrivate#bump(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallPrivate#twice()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallPrivate#viaTwice()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallPrivate$Inner#<init>(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallPrivate$Inner#open()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallPrivate$Inner#secret()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallPrivateKt#callSq(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallPrivateKt#sq(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.CallPrivate"

achates_tv_class_position _root_.Ir.doc "spec.CallPrivate"

achates_tv_word_vertex _root_.Ir.doc "spec.CallPrivate"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.CallPrivate$Inner"

achates_tv_class_position _root_.Ir.doc "spec.CallPrivate$Inner"

achates_tv_word_vertex _root_.Ir.doc "spec.CallPrivate$Inner"

achates_tv_word_class_closed _root_.Ir.doc "spec.CallPrivate"

achates_tv_word_class_closed _root_.Ir.doc "spec.CallPrivate$Inner"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallPrivate#<init>(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallPrivate#addBumped(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallPrivate#bump(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallPrivate#twice()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallPrivate#viaTwice()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallPrivate$Inner#<init>(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallPrivate$Inner#open()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallPrivate$Inner#secret()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallPrivateKt#callSq(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallPrivateKt#sq(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallPrivate#<init>(I)V"

achates_tv_active_leaf "active:spec.CallPrivate#<init>(I)V:0" ["spec.CallPrivate#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.CallPrivate#<init>(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallPrivate#<init>(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallPrivate#<init>(I)V:0") "spec.CallPrivate#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallPrivate#<init>(I)V") (achates_tv_active% "active:spec.CallPrivate#<init>(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate#<init>(I)V:0") (achates_tv_active% "active:spec.CallPrivate#<init>(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate#<init>(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallPrivate#<init>(I)V" (achates_tv_active% "active:spec.CallPrivate#<init>(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallPrivate#<init>(I)V" (achates_tv_active% "active:spec.CallPrivate#<init>(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.CallPrivate#<init>(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.CallPrivate#<init>(I)V"

achates_tv_route_record _root_.Ir.doc "spec.CallPrivate#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate#<init>(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate#<init>(I)V:0") "spec.CallPrivate#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate#<init>(I)V:0") (achates_tv_active% "active:spec.CallPrivate#<init>(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate#<init>(I)V:0") "spec.CallPrivate#<init>(I)V"

achates_tv_words _root_.Ir.doc "spec.CallPrivate#<init>(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.CallPrivate#addBumped(I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.CallPrivate#addBumped(I)V" "spec.CallPrivate#bump(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.CallPrivate#addBumped(I)V" "spec.CallPrivate#addBumped(I)V" "spec.CallPrivate#bump(I)V"

achates_tv_active_leaf "active:spec.CallPrivate#addBumped(I)V:0" ["spec.CallPrivate#addBumped(I)V", "spec.CallPrivate#bump(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.CallPrivate#addBumped(I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallPrivate#addBumped(I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallPrivate#addBumped(I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallPrivate#addBumped(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallPrivate#addBumped(I)V:0") "spec.CallPrivate#addBumped(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.CallPrivate#addBumped(I)V:0") "spec.CallPrivate#bump(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallPrivate#addBumped(I)V") (achates_tv_active% "active:spec.CallPrivate#addBumped(I)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallPrivate#bump(I)V") (achates_tv_active% "active:spec.CallPrivate#addBumped(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate#addBumped(I)V:0") (achates_tv_active% "active:spec.CallPrivate#addBumped(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate#addBumped(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallPrivate#addBumped(I)V" (achates_tv_active% "active:spec.CallPrivate#addBumped(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallPrivate#addBumped(I)V" (achates_tv_active% "active:spec.CallPrivate#addBumped(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.CallPrivate#addBumped(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.CallPrivate#addBumped(I)V"

achates_tv_route_record _root_.Ir.doc "spec.CallPrivate#addBumped(I)V"

achates_tv_route_record _root_.Ir.doc "spec.CallPrivate#bump(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate#addBumped(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate#addBumped(I)V:0") "spec.CallPrivate#addBumped(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate#addBumped(I)V:0") "spec.CallPrivate#bump(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate#addBumped(I)V:0") (achates_tv_active% "active:spec.CallPrivate#addBumped(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate#addBumped(I)V:0") "spec.CallPrivate#addBumped(I)V"

achates_tv_words _root_.Ir.doc "spec.CallPrivate#addBumped(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.CallPrivate#bump(I)V"

achates_tv_active_leaf "active:spec.CallPrivate#bump(I)V:0" ["spec.CallPrivate#bump(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.CallPrivate#bump(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallPrivate#bump(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallPrivate#bump(I)V:0") "spec.CallPrivate#bump(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallPrivate#bump(I)V") (achates_tv_active% "active:spec.CallPrivate#bump(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate#bump(I)V:0") (achates_tv_active% "active:spec.CallPrivate#bump(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate#bump(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallPrivate#bump(I)V" (achates_tv_active% "active:spec.CallPrivate#bump(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallPrivate#bump(I)V" (achates_tv_active% "active:spec.CallPrivate#bump(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.CallPrivate#bump(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.CallPrivate#bump(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate#bump(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate#bump(I)V:0") "spec.CallPrivate#bump(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate#bump(I)V:0") (achates_tv_active% "active:spec.CallPrivate#bump(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate#bump(I)V:0") "spec.CallPrivate#bump(I)V"

achates_tv_words _root_.Ir.doc "spec.CallPrivate#bump(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.CallPrivate#twice()I"

achates_tv_active_leaf "active:spec.CallPrivate#twice()I:0" ["spec.CallPrivate#twice()I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallPrivate#twice()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallPrivate#twice()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallPrivate#twice()I:0") "spec.CallPrivate#twice()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallPrivate#twice()I") (achates_tv_active% "active:spec.CallPrivate#twice()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate#twice()I:0") (achates_tv_active% "active:spec.CallPrivate#twice()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate#twice()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallPrivate#twice()I" (achates_tv_active% "active:spec.CallPrivate#twice()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallPrivate#twice()I" (achates_tv_active% "active:spec.CallPrivate#twice()I:0")

achates_tv_reads _root_.Ir.doc "spec.CallPrivate#twice()I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallPrivate#twice()I"

achates_tv_route_record _root_.Ir.doc "spec.CallPrivate#twice()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate#twice()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate#twice()I:0") "spec.CallPrivate#twice()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate#twice()I:0") (achates_tv_active% "active:spec.CallPrivate#twice()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate#twice()I:0") "spec.CallPrivate#twice()I"

achates_tv_words _root_.Ir.doc "spec.CallPrivate#twice()I"

achates_tv_activation_root _root_.Ir.doc "spec.CallPrivate#viaTwice()I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallPrivate#viaTwice()I" "spec.CallPrivate#twice()I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallPrivate#viaTwice()I" "spec.CallPrivate#viaTwice()I" "spec.CallPrivate#twice()I"

achates_tv_active_leaf "active:spec.CallPrivate#viaTwice()I:0" ["spec.CallPrivate#twice()I", "spec.CallPrivate#viaTwice()I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallPrivate#viaTwice()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallPrivate#viaTwice()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallPrivate#viaTwice()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallPrivate#viaTwice()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallPrivate#viaTwice()I:0") "spec.CallPrivate#twice()I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallPrivate#viaTwice()I:0") "spec.CallPrivate#viaTwice()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallPrivate#twice()I") (achates_tv_active% "active:spec.CallPrivate#viaTwice()I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallPrivate#viaTwice()I") (achates_tv_active% "active:spec.CallPrivate#viaTwice()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate#viaTwice()I:0") (achates_tv_active% "active:spec.CallPrivate#viaTwice()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate#viaTwice()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallPrivate#viaTwice()I" (achates_tv_active% "active:spec.CallPrivate#viaTwice()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallPrivate#viaTwice()I" (achates_tv_active% "active:spec.CallPrivate#viaTwice()I:0")

achates_tv_reads _root_.Ir.doc "spec.CallPrivate#viaTwice()I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallPrivate#viaTwice()I"

achates_tv_route_record _root_.Ir.doc "spec.CallPrivate#viaTwice()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate#viaTwice()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate#viaTwice()I:0") "spec.CallPrivate#twice()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate#viaTwice()I:0") "spec.CallPrivate#viaTwice()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate#viaTwice()I:0") (achates_tv_active% "active:spec.CallPrivate#viaTwice()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate#viaTwice()I:0") "spec.CallPrivate#viaTwice()I"

achates_tv_words _root_.Ir.doc "spec.CallPrivate#viaTwice()I"

achates_tv_activation_root _root_.Ir.doc "spec.CallPrivate$Inner#<init>(I)V"

achates_tv_active_leaf "active:spec.CallPrivate$Inner#<init>(I)V:0" ["spec.CallPrivate$Inner#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.CallPrivate$Inner#<init>(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallPrivate$Inner#<init>(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallPrivate$Inner#<init>(I)V:0") "spec.CallPrivate$Inner#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallPrivate$Inner#<init>(I)V") (achates_tv_active% "active:spec.CallPrivate$Inner#<init>(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate$Inner#<init>(I)V:0") (achates_tv_active% "active:spec.CallPrivate$Inner#<init>(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate$Inner#<init>(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallPrivate$Inner#<init>(I)V" (achates_tv_active% "active:spec.CallPrivate$Inner#<init>(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallPrivate$Inner#<init>(I)V" (achates_tv_active% "active:spec.CallPrivate$Inner#<init>(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.CallPrivate$Inner#<init>(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.CallPrivate$Inner#<init>(I)V"

achates_tv_route_record _root_.Ir.doc "spec.CallPrivate$Inner#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate$Inner#<init>(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate$Inner#<init>(I)V:0") "spec.CallPrivate$Inner#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate$Inner#<init>(I)V:0") (achates_tv_active% "active:spec.CallPrivate$Inner#<init>(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate$Inner#<init>(I)V:0") "spec.CallPrivate$Inner#<init>(I)V"

achates_tv_words _root_.Ir.doc "spec.CallPrivate$Inner#<init>(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.CallPrivate$Inner#open()I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallPrivate$Inner#open()I" "spec.CallPrivate$Inner#secret()I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallPrivate$Inner#open()I" "spec.CallPrivate$Inner#open()I" "spec.CallPrivate$Inner#secret()I"

achates_tv_active_leaf "active:spec.CallPrivate$Inner#open()I:0" ["spec.CallPrivate$Inner#open()I", "spec.CallPrivate$Inner#secret()I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallPrivate$Inner#open()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallPrivate$Inner#open()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallPrivate$Inner#open()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallPrivate$Inner#open()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallPrivate$Inner#open()I:0") "spec.CallPrivate$Inner#open()I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallPrivate$Inner#open()I:0") "spec.CallPrivate$Inner#secret()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallPrivate$Inner#open()I") (achates_tv_active% "active:spec.CallPrivate$Inner#open()I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallPrivate$Inner#secret()I") (achates_tv_active% "active:spec.CallPrivate$Inner#open()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate$Inner#open()I:0") (achates_tv_active% "active:spec.CallPrivate$Inner#open()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate$Inner#open()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallPrivate$Inner#open()I" (achates_tv_active% "active:spec.CallPrivate$Inner#open()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallPrivate$Inner#open()I" (achates_tv_active% "active:spec.CallPrivate$Inner#open()I:0")

achates_tv_reads _root_.Ir.doc "spec.CallPrivate$Inner#open()I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallPrivate$Inner#open()I"

achates_tv_route_record _root_.Ir.doc "spec.CallPrivate$Inner#open()I"

achates_tv_route_record _root_.Ir.doc "spec.CallPrivate$Inner#secret()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate$Inner#open()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate$Inner#open()I:0") "spec.CallPrivate$Inner#open()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate$Inner#open()I:0") "spec.CallPrivate$Inner#secret()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate$Inner#open()I:0") (achates_tv_active% "active:spec.CallPrivate$Inner#open()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate$Inner#open()I:0") "spec.CallPrivate$Inner#open()I"

achates_tv_words _root_.Ir.doc "spec.CallPrivate$Inner#open()I"

achates_tv_activation_root _root_.Ir.doc "spec.CallPrivate$Inner#secret()I"

achates_tv_active_leaf "active:spec.CallPrivate$Inner#secret()I:0" ["spec.CallPrivate$Inner#secret()I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallPrivate$Inner#secret()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallPrivate$Inner#secret()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallPrivate$Inner#secret()I:0") "spec.CallPrivate$Inner#secret()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallPrivate$Inner#secret()I") (achates_tv_active% "active:spec.CallPrivate$Inner#secret()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate$Inner#secret()I:0") (achates_tv_active% "active:spec.CallPrivate$Inner#secret()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate$Inner#secret()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallPrivate$Inner#secret()I" (achates_tv_active% "active:spec.CallPrivate$Inner#secret()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallPrivate$Inner#secret()I" (achates_tv_active% "active:spec.CallPrivate$Inner#secret()I:0")

achates_tv_reads _root_.Ir.doc "spec.CallPrivate$Inner#secret()I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallPrivate$Inner#secret()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate$Inner#secret()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate$Inner#secret()I:0") "spec.CallPrivate$Inner#secret()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate$Inner#secret()I:0") (achates_tv_active% "active:spec.CallPrivate$Inner#secret()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivate$Inner#secret()I:0") "spec.CallPrivate$Inner#secret()I"

achates_tv_words _root_.Ir.doc "spec.CallPrivate$Inner#secret()I"

achates_tv_activation_root _root_.Ir.doc "spec.CallPrivateKt#callSq(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallPrivateKt#callSq(I)I" "spec.CallPrivateKt#sq(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallPrivateKt#callSq(I)I" "spec.CallPrivateKt#callSq(I)I" "spec.CallPrivateKt#sq(I)I"

achates_tv_active_leaf "active:spec.CallPrivateKt#callSq(I)I:0" ["spec.CallPrivateKt#callSq(I)I", "spec.CallPrivateKt#sq(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallPrivateKt#callSq(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallPrivateKt#callSq(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallPrivateKt#callSq(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallPrivateKt#callSq(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallPrivateKt#callSq(I)I:0") "spec.CallPrivateKt#callSq(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallPrivateKt#callSq(I)I:0") "spec.CallPrivateKt#sq(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallPrivateKt#callSq(I)I") (achates_tv_active% "active:spec.CallPrivateKt#callSq(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallPrivateKt#sq(I)I") (achates_tv_active% "active:spec.CallPrivateKt#callSq(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivateKt#callSq(I)I:0") (achates_tv_active% "active:spec.CallPrivateKt#callSq(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivateKt#callSq(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallPrivateKt#callSq(I)I" (achates_tv_active% "active:spec.CallPrivateKt#callSq(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallPrivateKt#callSq(I)I" (achates_tv_active% "active:spec.CallPrivateKt#callSq(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallPrivateKt#callSq(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallPrivateKt#callSq(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallPrivateKt#callSq(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallPrivateKt#sq(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivateKt#callSq(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivateKt#callSq(I)I:0") "spec.CallPrivateKt#callSq(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivateKt#callSq(I)I:0") "spec.CallPrivateKt#sq(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivateKt#callSq(I)I:0") (achates_tv_active% "active:spec.CallPrivateKt#callSq(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivateKt#callSq(I)I:0") "spec.CallPrivateKt#callSq(I)I"

achates_tv_words _root_.Ir.doc "spec.CallPrivateKt#callSq(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallPrivateKt#sq(I)I"

achates_tv_active_leaf "active:spec.CallPrivateKt#sq(I)I:0" ["spec.CallPrivateKt#sq(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallPrivateKt#sq(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallPrivateKt#sq(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallPrivateKt#sq(I)I:0") "spec.CallPrivateKt#sq(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallPrivateKt#sq(I)I") (achates_tv_active% "active:spec.CallPrivateKt#sq(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivateKt#sq(I)I:0") (achates_tv_active% "active:spec.CallPrivateKt#sq(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivateKt#sq(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallPrivateKt#sq(I)I" (achates_tv_active% "active:spec.CallPrivateKt#sq(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallPrivateKt#sq(I)I" (achates_tv_active% "active:spec.CallPrivateKt#sq(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallPrivateKt#sq(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallPrivateKt#sq(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivateKt#sq(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivateKt#sq(I)I:0") "spec.CallPrivateKt#sq(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivateKt#sq(I)I:0") (achates_tv_active% "active:spec.CallPrivateKt#sq(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivateKt#sq(I)I:0") "spec.CallPrivateKt#sq(I)I"

achates_tv_words _root_.Ir.doc "spec.CallPrivateKt#sq(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I" "spec.CallPrivate#viaTwice()I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I" "spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I" "spec.CallPrivate#viaTwice()I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I" "spec.CallPrivate#viaTwice()I" "spec.CallPrivate#twice()I"

achates_tv_active_leaf "active:spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I:0" ["spec.CallPrivate#twice()I", "spec.CallPrivate#viaTwice()I", "spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I:0") "spec.CallPrivate#twice()I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I:0") "spec.CallPrivate#viaTwice()I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I:0") "spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallPrivate#twice()I") (achates_tv_active% "active:spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallPrivate#viaTwice()I") (achates_tv_active% "active:spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I") (achates_tv_active% "active:spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I:0") (achates_tv_active% "active:spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I" (achates_tv_active% "active:spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I" (achates_tv_active% "active:spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I"

achates_tv_route_record _root_.Ir.doc "spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I:0") "spec.CallPrivate#twice()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I:0") "spec.CallPrivate#viaTwice()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I:0") "spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I:0") (achates_tv_active% "active:spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I:0") "spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I"

achates_tv_words _root_.Ir.doc "spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "spec.CallPrivate"

achates_tv_subclass_index _root_.Ir.doc "spec.CallPrivate"

achates_tv_class_node_index _root_.Ir.doc "spec.CallPrivate"

achates_tv_class_last _root_.Ir.doc "spec.CallPrivate"

achates_tv_tree_root _root_.Ir.doc "spec.CallPrivate"

achates_tv_class_fields _root_.Ir.doc "spec.CallPrivate"

achates_tv_class_names _root_.Ir.doc "spec.CallPrivate"

achates_tv_class_chain _root_.Ir.doc "spec.CallPrivate$Inner"

achates_tv_subclass_index _root_.Ir.doc "spec.CallPrivate$Inner"

achates_tv_class_node_index _root_.Ir.doc "spec.CallPrivate$Inner"

achates_tv_class_last _root_.Ir.doc "spec.CallPrivate$Inner"

achates_tv_tree_root _root_.Ir.doc "spec.CallPrivate$Inner"

achates_tv_class_fields _root_.Ir.doc "spec.CallPrivate$Inner"

achates_tv_class_names _root_.Ir.doc "spec.CallPrivate$Inner"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "spec.CallPrivate"

achates_tv_variant_parent_index _root_.Ir.doc "spec.CallPrivate$Inner"

achates_tv_variant_selected _root_.Ir.doc "spec.CallPrivate"

achates_tv_variant_selected _root_.Ir.doc "spec.CallPrivate$Inner"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.CallPrivate"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.CallPrivate"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.CallPrivate$Inner"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.CallPrivate$Inner"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "spec.CallPrivate"

achates_tv_value_fields _root_.Ir.doc "spec.CallPrivate$Inner"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallPrivate"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallPrivate$Inner"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.CallPrivate#<init>(I)V" _root_.spec.CallPrivate.new

achates_tv_scalar_entry _root_.Ir.doc "spec.CallPrivate#addBumped(I)V" _root_.spec.CallPrivate.addBumped

achates_tv_scalar_entry _root_.Ir.doc "spec.CallPrivate#bump(I)V" _root_.spec.CallPrivate.bump

achates_tv_scalar_entry _root_.Ir.doc "spec.CallPrivate#twice()I" _root_.spec.CallPrivate.twice

achates_tv_scalar_entry _root_.Ir.doc "spec.CallPrivate#viaTwice()I" _root_.spec.CallPrivate.viaTwice

achates_tv_scalar_entry _root_.Ir.doc "spec.CallPrivate$Inner#<init>(I)V" _root_.spec.«CallPrivate$Inner».new

achates_tv_scalar_entry _root_.Ir.doc "spec.CallPrivate$Inner#open()I" _root_.spec.«CallPrivate$Inner».«open»

achates_tv_scalar_entry _root_.Ir.doc "spec.CallPrivate$Inner#secret()I" _root_.spec.«CallPrivate$Inner».secret

achates_tv_scalar_entry _root_.Ir.doc "spec.CallPrivateKt#callSq(I)I" _root_.spec.CallPrivateKt.callSq

achates_tv_scalar_entry _root_.Ir.doc "spec.CallPrivateKt#sq(I)I" _root_.spec.CallPrivateKt.sq

achates_tv_scalar_entry _root_.Ir.doc "spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I" _root_.spec.CallPrivateKt.staticCaller

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallPrivate#<init>(I)V" _root_.spec.CallPrivate.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallPrivate#<init>(I)V" _root_.spec.CallPrivate.new _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallPrivate#<init>(I)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem spec.CallPrivate.new.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallPrivate#<init>(I)V" _root_.spec.CallPrivate.new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallPrivate#bump(I)V" _root_.spec.CallPrivate.bump _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallPrivate#bump(I)V" _root_.spec.CallPrivate.bump _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallPrivate#bump(I)V"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.CallPrivate.bump.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallPrivate#bump(I)V" _root_.spec.CallPrivate.bump [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallPrivate#addBumped(I)V" _root_.spec.CallPrivate.addBumped _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallPrivate#addBumped(I)V" _root_.spec.CallPrivate.addBumped _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallPrivate#addBumped(I)V"
-- tv-kinds: call.exact,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.CallPrivate.addBumped.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallPrivate#addBumped(I)V" _root_.spec.CallPrivate.addBumped [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallPrivate#twice()I" _root_.spec.CallPrivate.twice _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallPrivate#twice()I" _root_.spec.CallPrivate.twice _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallPrivate#twice()I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.CallPrivate.twice.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallPrivate#twice()I" _root_.spec.CallPrivate.twice [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallPrivate#viaTwice()I" _root_.spec.CallPrivate.viaTwice _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallPrivate#viaTwice()I" _root_.spec.CallPrivate.viaTwice _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallPrivate#viaTwice()I"
-- tv-kinds: call.exact,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.CallPrivate.viaTwice.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallPrivate#viaTwice()I" _root_.spec.CallPrivate.viaTwice [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallPrivate$Inner#<init>(I)V" _root_.spec.«CallPrivate$Inner».new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallPrivate$Inner#<init>(I)V" _root_.spec.«CallPrivate$Inner».new _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallPrivate$Inner#<init>(I)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem spec.«CallPrivate$Inner».new.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallPrivate$Inner#<init>(I)V" _root_.spec.«CallPrivate$Inner».new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallPrivate$Inner#secret()I" _root_.spec.«CallPrivate$Inner».secret _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallPrivate$Inner#secret()I" _root_.spec.«CallPrivate$Inner».secret _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallPrivate$Inner#secret()I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.«CallPrivate$Inner».secret.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallPrivate$Inner#secret()I" _root_.spec.«CallPrivate$Inner».secret [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallPrivate$Inner#open()I" _root_.spec.«CallPrivate$Inner».«open» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallPrivate$Inner#open()I" _root_.spec.«CallPrivate$Inner».«open» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallPrivate$Inner#open()I"
-- tv-kinds: call.exact,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.«CallPrivate$Inner».«open».tv : _root_.Sem.tv _root_.Ir.doc "spec.CallPrivate$Inner#open()I" _root_.spec.«CallPrivate$Inner».«open» [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallPrivateKt#sq(I)I"
-- tv-kinds: expr.binop,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallPrivateKt.sq.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallPrivateKt#sq(I)I" _root_.spec.CallPrivateKt.sq [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallPrivateKt#callSq(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallPrivateKt.callSq.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallPrivateKt#callSq(I)I" _root_.spec.CallPrivateKt.callSq [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I" _root_.spec.CallPrivateKt.staticCaller _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I" _root_.spec.CallPrivateKt.staticCaller _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I"
-- tv-kinds: call.exact,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.CallPrivateKt.staticCaller.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallPrivateKt#staticCaller(Lspec/CallPrivate;)I" _root_.spec.CallPrivateKt.staticCaller [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
