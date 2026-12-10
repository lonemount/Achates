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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Refuse#arrays([I[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Refuse#inst(Lreview/Refuse;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Refuse#nb(Z)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Refuse#v()V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "review.Refuse"

achates_tv_class_position _root_.Ir.doc "review.Refuse"

achates_tv_word_vertex _root_.Ir.doc "review.Refuse"

achates_tv_word_class_closed _root_.Ir.doc "review.Refuse"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Refuse#arrays([I[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Refuse#inst(Lreview/Refuse;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Refuse#nb(Z)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Refuse#v()V"

achates_tv_activation_root _root_.Ir.doc "review.Refuse#arrays([I[I)I"

achates_tv_active_leaf "active:review.Refuse#arrays([I[I)I:0" ["review.Refuse#arrays([I[I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Refuse#arrays([I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Refuse#arrays([I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Refuse#arrays([I[I)I:0") "review.Refuse#arrays([I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Refuse#arrays([I[I)I") (achates_tv_active% "active:review.Refuse#arrays([I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refuse#arrays([I[I)I:0") (achates_tv_active% "active:review.Refuse#arrays([I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refuse#arrays([I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Refuse#arrays([I[I)I" (achates_tv_active% "active:review.Refuse#arrays([I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Refuse#arrays([I[I)I" (achates_tv_active% "active:review.Refuse#arrays([I[I)I:0")

achates_tv_reads _root_.Ir.doc "review.Refuse#arrays([I[I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Refuse#arrays([I[I)I"

achates_tv_route_record _root_.Ir.doc "review.Refuse#arrays([I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refuse#arrays([I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refuse#arrays([I[I)I:0") "review.Refuse#arrays([I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refuse#arrays([I[I)I:0") (achates_tv_active% "active:review.Refuse#arrays([I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refuse#arrays([I[I)I:0") "review.Refuse#arrays([I[I)I"

achates_tv_words _root_.Ir.doc "review.Refuse#arrays([I[I)I"

achates_tv_activation_root _root_.Ir.doc "review.Refuse#inst(Lreview/Refuse;)I"

achates_tv_active_leaf "active:review.Refuse#inst(Lreview/Refuse;)I:0" ["review.Refuse#inst(Lreview/Refuse;)I"]

achates_tv_order_key (achates_tv_active% "active:review.Refuse#inst(Lreview/Refuse;)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Refuse#inst(Lreview/Refuse;)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Refuse#inst(Lreview/Refuse;)I:0") "review.Refuse#inst(Lreview/Refuse;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Refuse#inst(Lreview/Refuse;)I") (achates_tv_active% "active:review.Refuse#inst(Lreview/Refuse;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refuse#inst(Lreview/Refuse;)I:0") (achates_tv_active% "active:review.Refuse#inst(Lreview/Refuse;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refuse#inst(Lreview/Refuse;)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Refuse#inst(Lreview/Refuse;)I" (achates_tv_active% "active:review.Refuse#inst(Lreview/Refuse;)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Refuse#inst(Lreview/Refuse;)I" (achates_tv_active% "active:review.Refuse#inst(Lreview/Refuse;)I:0")

achates_tv_reads _root_.Ir.doc "review.Refuse#inst(Lreview/Refuse;)I"

achates_tv_empty_reads _root_.Ir.doc "review.Refuse#inst(Lreview/Refuse;)I"

achates_tv_route_record _root_.Ir.doc "review.Refuse#inst(Lreview/Refuse;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refuse#inst(Lreview/Refuse;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refuse#inst(Lreview/Refuse;)I:0") "review.Refuse#inst(Lreview/Refuse;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refuse#inst(Lreview/Refuse;)I:0") (achates_tv_active% "active:review.Refuse#inst(Lreview/Refuse;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refuse#inst(Lreview/Refuse;)I:0") "review.Refuse#inst(Lreview/Refuse;)I"

achates_tv_words _root_.Ir.doc "review.Refuse#inst(Lreview/Refuse;)I"

achates_tv_activation_root _root_.Ir.doc "review.Refuse#nb(Z)I"

achates_tv_active_leaf "active:review.Refuse#nb(Z)I:0" ["review.Refuse#nb(Z)I"]

achates_tv_order_key (achates_tv_active% "active:review.Refuse#nb(Z)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Refuse#nb(Z)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Refuse#nb(Z)I:0") "review.Refuse#nb(Z)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Refuse#nb(Z)I") (achates_tv_active% "active:review.Refuse#nb(Z)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refuse#nb(Z)I:0") (achates_tv_active% "active:review.Refuse#nb(Z)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refuse#nb(Z)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Refuse#nb(Z)I" (achates_tv_active% "active:review.Refuse#nb(Z)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Refuse#nb(Z)I" (achates_tv_active% "active:review.Refuse#nb(Z)I:0")

achates_tv_reads _root_.Ir.doc "review.Refuse#nb(Z)I"

achates_tv_empty_reads _root_.Ir.doc "review.Refuse#nb(Z)I"

achates_tv_route_record _root_.Ir.doc "review.Refuse#nb(Z)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refuse#nb(Z)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refuse#nb(Z)I:0") "review.Refuse#nb(Z)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refuse#nb(Z)I:0") (achates_tv_active% "active:review.Refuse#nb(Z)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refuse#nb(Z)I:0") "review.Refuse#nb(Z)I"

achates_tv_words _root_.Ir.doc "review.Refuse#nb(Z)I"

achates_tv_activation_root _root_.Ir.doc "review.Refuse#v()V"

achates_tv_active_leaf "active:review.Refuse#v()V:0" ["review.Refuse#v()V"]

achates_tv_order_key (achates_tv_active% "active:review.Refuse#v()V:0") 0

achates_tv_order (achates_tv_active% "active:review.Refuse#v()V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Refuse#v()V:0") "review.Refuse#v()V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Refuse#v()V") (achates_tv_active% "active:review.Refuse#v()V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refuse#v()V:0") (achates_tv_active% "active:review.Refuse#v()V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refuse#v()V:0")

achates_tv_activation_included _root_.Ir.doc "review.Refuse#v()V" (achates_tv_active% "active:review.Refuse#v()V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Refuse#v()V" (achates_tv_active% "active:review.Refuse#v()V:0")

achates_tv_reads _root_.Ir.doc "review.Refuse#v()V"

achates_tv_empty_reads _root_.Ir.doc "review.Refuse#v()V"

achates_tv_route_record _root_.Ir.doc "review.Refuse#v()V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refuse#v()V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refuse#v()V:0") "review.Refuse#v()V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refuse#v()V:0") (achates_tv_active% "active:review.Refuse#v()V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Refuse#v()V:0") "review.Refuse#v()V"

achates_tv_words _root_.Ir.doc "review.Refuse#v()V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "review.Refuse"

achates_tv_subclass_index _root_.Ir.doc "review.Refuse"

achates_tv_class_node_index _root_.Ir.doc "review.Refuse"

achates_tv_class_last _root_.Ir.doc "review.Refuse"

achates_tv_tree_root _root_.Ir.doc "review.Refuse"

achates_tv_class_fields _root_.Ir.doc "review.Refuse"

achates_tv_class_names _root_.Ir.doc "review.Refuse"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "review.Refuse"

achates_tv_variant_selected _root_.Ir.doc "review.Refuse"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "review.Refuse"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "review.Refuse"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "review.Refuse"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "review.Refuse"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Refuse#arrays([I[I)I" _root_.review.Refuse.arrays

achates_tv_scalar_entry _root_.Ir.doc "review.Refuse#inst(Lreview/Refuse;)I" _root_.review.Refuse.inst

achates_tv_scalar_entry _root_.Ir.doc "review.Refuse#nb(Z)I" _root_.review.Refuse.nb

achates_tv_scalar_entry _root_.Ir.doc "review.Refuse#v()V" _root_.review.Refuse.v

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Refuse#arrays([I[I)I" _root_.review.Refuse.arrays _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Refuse#arrays([I[I)I" _root_.review.Refuse.arrays _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Refuse#arrays([I[I)I"
-- tv-kinds: expr.const,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Refuse.arrays.tv : _root_.Sem.tv _root_.Ir.doc "review.Refuse#arrays([I[I)I" _root_.review.Refuse.arrays [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Refuse#inst(Lreview/Refuse;)I" _root_.review.Refuse.inst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Refuse#inst(Lreview/Refuse;)I" _root_.review.Refuse.inst _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Refuse#inst(Lreview/Refuse;)I"
-- tv-kinds: expr.const,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem review.Refuse.inst.tv : _root_.Sem.tv _root_.Ir.doc "review.Refuse#inst(Lreview/Refuse;)I" _root_.review.Refuse.inst [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Refuse#nb(Z)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpne,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem review.Refuse.nb.tv : _root_.Sem.tv _root_.Ir.doc "review.Refuse#nb(Z)I" _root_.review.Refuse.nb [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Refuse#v()V"
-- tv-kinds: stmt.return,type.V
-- tv-covered: yes
theorem review.Refuse.v.tv : _root_.Sem.tv _root_.Ir.doc "review.Refuse#v()V" _root_.review.Refuse.v [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
