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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldBooleanKt#andIn(Lspec/Flag;Z)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldBooleanKt#any(Lspec/Flag;Lspec/Flag;)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldBooleanKt#both(Lspec/Flag;Lspec/Flag;)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldBooleanKt#copy(Lspec/Flag;Lspec/Flag;)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldBooleanKt#count(Lspec/Flag;Lspec/Flag;Lspec/Flag;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldBooleanKt#flip(Lspec/Flag;)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldBooleanKt#get(Lspec/Flag;)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldBooleanKt#orIn(Lspec/Flag;Z)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldBooleanKt#set(Lspec/Flag;Z)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldBooleanKt#setIf(Lspec/Flag;I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldBooleanKt#xorIn(Lspec/Flag;Z)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Flag#assign(Z)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Flag#isOn()Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Flag#toggle()V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Flag"

achates_tv_class_position _root_.Ir.doc "spec.Flag"

achates_tv_word_vertex _root_.Ir.doc "spec.Flag"

achates_tv_word_class_closed _root_.Ir.doc "spec.Flag"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldBooleanKt#andIn(Lspec/Flag;Z)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldBooleanKt#any(Lspec/Flag;Lspec/Flag;)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldBooleanKt#both(Lspec/Flag;Lspec/Flag;)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldBooleanKt#copy(Lspec/Flag;Lspec/Flag;)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldBooleanKt#count(Lspec/Flag;Lspec/Flag;Lspec/Flag;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldBooleanKt#flip(Lspec/Flag;)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldBooleanKt#get(Lspec/Flag;)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldBooleanKt#orIn(Lspec/Flag;Z)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldBooleanKt#set(Lspec/Flag;Z)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldBooleanKt#setIf(Lspec/Flag;I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldBooleanKt#xorIn(Lspec/Flag;Z)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Flag#assign(Z)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Flag#isOn()Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Flag#toggle()V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldBooleanKt#andIn(Lspec/Flag;Z)V"

achates_tv_active_leaf "active:spec.FieldBooleanKt#andIn(Lspec/Flag;Z)V:0" ["spec.FieldBooleanKt#andIn(Lspec/Flag;Z)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldBooleanKt#andIn(Lspec/Flag;Z)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldBooleanKt#andIn(Lspec/Flag;Z)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldBooleanKt#andIn(Lspec/Flag;Z)V:0") "spec.FieldBooleanKt#andIn(Lspec/Flag;Z)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldBooleanKt#andIn(Lspec/Flag;Z)V") (achates_tv_active% "active:spec.FieldBooleanKt#andIn(Lspec/Flag;Z)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#andIn(Lspec/Flag;Z)V:0") (achates_tv_active% "active:spec.FieldBooleanKt#andIn(Lspec/Flag;Z)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#andIn(Lspec/Flag;Z)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldBooleanKt#andIn(Lspec/Flag;Z)V" (achates_tv_active% "active:spec.FieldBooleanKt#andIn(Lspec/Flag;Z)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldBooleanKt#andIn(Lspec/Flag;Z)V" (achates_tv_active% "active:spec.FieldBooleanKt#andIn(Lspec/Flag;Z)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldBooleanKt#andIn(Lspec/Flag;Z)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldBooleanKt#andIn(Lspec/Flag;Z)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldBooleanKt#andIn(Lspec/Flag;Z)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#andIn(Lspec/Flag;Z)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#andIn(Lspec/Flag;Z)V:0") "spec.FieldBooleanKt#andIn(Lspec/Flag;Z)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#andIn(Lspec/Flag;Z)V:0") (achates_tv_active% "active:spec.FieldBooleanKt#andIn(Lspec/Flag;Z)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#andIn(Lspec/Flag;Z)V:0") "spec.FieldBooleanKt#andIn(Lspec/Flag;Z)V"

achates_tv_words _root_.Ir.doc "spec.FieldBooleanKt#andIn(Lspec/Flag;Z)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldBooleanKt#any(Lspec/Flag;Lspec/Flag;)Z"

achates_tv_active_leaf "active:spec.FieldBooleanKt#any(Lspec/Flag;Lspec/Flag;)Z:0" ["spec.FieldBooleanKt#any(Lspec/Flag;Lspec/Flag;)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldBooleanKt#any(Lspec/Flag;Lspec/Flag;)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldBooleanKt#any(Lspec/Flag;Lspec/Flag;)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldBooleanKt#any(Lspec/Flag;Lspec/Flag;)Z:0") "spec.FieldBooleanKt#any(Lspec/Flag;Lspec/Flag;)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldBooleanKt#any(Lspec/Flag;Lspec/Flag;)Z") (achates_tv_active% "active:spec.FieldBooleanKt#any(Lspec/Flag;Lspec/Flag;)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#any(Lspec/Flag;Lspec/Flag;)Z:0") (achates_tv_active% "active:spec.FieldBooleanKt#any(Lspec/Flag;Lspec/Flag;)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#any(Lspec/Flag;Lspec/Flag;)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldBooleanKt#any(Lspec/Flag;Lspec/Flag;)Z" (achates_tv_active% "active:spec.FieldBooleanKt#any(Lspec/Flag;Lspec/Flag;)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldBooleanKt#any(Lspec/Flag;Lspec/Flag;)Z" (achates_tv_active% "active:spec.FieldBooleanKt#any(Lspec/Flag;Lspec/Flag;)Z:0")

achates_tv_reads _root_.Ir.doc "spec.FieldBooleanKt#any(Lspec/Flag;Lspec/Flag;)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldBooleanKt#any(Lspec/Flag;Lspec/Flag;)Z"

achates_tv_route_record _root_.Ir.doc "spec.FieldBooleanKt#any(Lspec/Flag;Lspec/Flag;)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#any(Lspec/Flag;Lspec/Flag;)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#any(Lspec/Flag;Lspec/Flag;)Z:0") "spec.FieldBooleanKt#any(Lspec/Flag;Lspec/Flag;)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#any(Lspec/Flag;Lspec/Flag;)Z:0") (achates_tv_active% "active:spec.FieldBooleanKt#any(Lspec/Flag;Lspec/Flag;)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#any(Lspec/Flag;Lspec/Flag;)Z:0") "spec.FieldBooleanKt#any(Lspec/Flag;Lspec/Flag;)Z"

achates_tv_words _root_.Ir.doc "spec.FieldBooleanKt#any(Lspec/Flag;Lspec/Flag;)Z"

achates_tv_activation_root _root_.Ir.doc "spec.FieldBooleanKt#both(Lspec/Flag;Lspec/Flag;)Z"

achates_tv_active_leaf "active:spec.FieldBooleanKt#both(Lspec/Flag;Lspec/Flag;)Z:0" ["spec.FieldBooleanKt#both(Lspec/Flag;Lspec/Flag;)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldBooleanKt#both(Lspec/Flag;Lspec/Flag;)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldBooleanKt#both(Lspec/Flag;Lspec/Flag;)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldBooleanKt#both(Lspec/Flag;Lspec/Flag;)Z:0") "spec.FieldBooleanKt#both(Lspec/Flag;Lspec/Flag;)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldBooleanKt#both(Lspec/Flag;Lspec/Flag;)Z") (achates_tv_active% "active:spec.FieldBooleanKt#both(Lspec/Flag;Lspec/Flag;)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#both(Lspec/Flag;Lspec/Flag;)Z:0") (achates_tv_active% "active:spec.FieldBooleanKt#both(Lspec/Flag;Lspec/Flag;)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#both(Lspec/Flag;Lspec/Flag;)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldBooleanKt#both(Lspec/Flag;Lspec/Flag;)Z" (achates_tv_active% "active:spec.FieldBooleanKt#both(Lspec/Flag;Lspec/Flag;)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldBooleanKt#both(Lspec/Flag;Lspec/Flag;)Z" (achates_tv_active% "active:spec.FieldBooleanKt#both(Lspec/Flag;Lspec/Flag;)Z:0")

achates_tv_reads _root_.Ir.doc "spec.FieldBooleanKt#both(Lspec/Flag;Lspec/Flag;)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldBooleanKt#both(Lspec/Flag;Lspec/Flag;)Z"

achates_tv_route_record _root_.Ir.doc "spec.FieldBooleanKt#both(Lspec/Flag;Lspec/Flag;)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#both(Lspec/Flag;Lspec/Flag;)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#both(Lspec/Flag;Lspec/Flag;)Z:0") "spec.FieldBooleanKt#both(Lspec/Flag;Lspec/Flag;)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#both(Lspec/Flag;Lspec/Flag;)Z:0") (achates_tv_active% "active:spec.FieldBooleanKt#both(Lspec/Flag;Lspec/Flag;)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#both(Lspec/Flag;Lspec/Flag;)Z:0") "spec.FieldBooleanKt#both(Lspec/Flag;Lspec/Flag;)Z"

achates_tv_words _root_.Ir.doc "spec.FieldBooleanKt#both(Lspec/Flag;Lspec/Flag;)Z"

achates_tv_activation_root _root_.Ir.doc "spec.FieldBooleanKt#copy(Lspec/Flag;Lspec/Flag;)V"

achates_tv_active_leaf "active:spec.FieldBooleanKt#copy(Lspec/Flag;Lspec/Flag;)V:0" ["spec.FieldBooleanKt#copy(Lspec/Flag;Lspec/Flag;)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldBooleanKt#copy(Lspec/Flag;Lspec/Flag;)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldBooleanKt#copy(Lspec/Flag;Lspec/Flag;)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldBooleanKt#copy(Lspec/Flag;Lspec/Flag;)V:0") "spec.FieldBooleanKt#copy(Lspec/Flag;Lspec/Flag;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldBooleanKt#copy(Lspec/Flag;Lspec/Flag;)V") (achates_tv_active% "active:spec.FieldBooleanKt#copy(Lspec/Flag;Lspec/Flag;)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#copy(Lspec/Flag;Lspec/Flag;)V:0") (achates_tv_active% "active:spec.FieldBooleanKt#copy(Lspec/Flag;Lspec/Flag;)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#copy(Lspec/Flag;Lspec/Flag;)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldBooleanKt#copy(Lspec/Flag;Lspec/Flag;)V" (achates_tv_active% "active:spec.FieldBooleanKt#copy(Lspec/Flag;Lspec/Flag;)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldBooleanKt#copy(Lspec/Flag;Lspec/Flag;)V" (achates_tv_active% "active:spec.FieldBooleanKt#copy(Lspec/Flag;Lspec/Flag;)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldBooleanKt#copy(Lspec/Flag;Lspec/Flag;)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldBooleanKt#copy(Lspec/Flag;Lspec/Flag;)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldBooleanKt#copy(Lspec/Flag;Lspec/Flag;)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#copy(Lspec/Flag;Lspec/Flag;)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#copy(Lspec/Flag;Lspec/Flag;)V:0") "spec.FieldBooleanKt#copy(Lspec/Flag;Lspec/Flag;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#copy(Lspec/Flag;Lspec/Flag;)V:0") (achates_tv_active% "active:spec.FieldBooleanKt#copy(Lspec/Flag;Lspec/Flag;)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#copy(Lspec/Flag;Lspec/Flag;)V:0") "spec.FieldBooleanKt#copy(Lspec/Flag;Lspec/Flag;)V"

achates_tv_words _root_.Ir.doc "spec.FieldBooleanKt#copy(Lspec/Flag;Lspec/Flag;)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldBooleanKt#count(Lspec/Flag;Lspec/Flag;Lspec/Flag;)I"

achates_tv_active_leaf "active:spec.FieldBooleanKt#count(Lspec/Flag;Lspec/Flag;Lspec/Flag;)I:0" ["spec.FieldBooleanKt#count(Lspec/Flag;Lspec/Flag;Lspec/Flag;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldBooleanKt#count(Lspec/Flag;Lspec/Flag;Lspec/Flag;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldBooleanKt#count(Lspec/Flag;Lspec/Flag;Lspec/Flag;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldBooleanKt#count(Lspec/Flag;Lspec/Flag;Lspec/Flag;)I:0") "spec.FieldBooleanKt#count(Lspec/Flag;Lspec/Flag;Lspec/Flag;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldBooleanKt#count(Lspec/Flag;Lspec/Flag;Lspec/Flag;)I") (achates_tv_active% "active:spec.FieldBooleanKt#count(Lspec/Flag;Lspec/Flag;Lspec/Flag;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#count(Lspec/Flag;Lspec/Flag;Lspec/Flag;)I:0") (achates_tv_active% "active:spec.FieldBooleanKt#count(Lspec/Flag;Lspec/Flag;Lspec/Flag;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#count(Lspec/Flag;Lspec/Flag;Lspec/Flag;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldBooleanKt#count(Lspec/Flag;Lspec/Flag;Lspec/Flag;)I" (achates_tv_active% "active:spec.FieldBooleanKt#count(Lspec/Flag;Lspec/Flag;Lspec/Flag;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldBooleanKt#count(Lspec/Flag;Lspec/Flag;Lspec/Flag;)I" (achates_tv_active% "active:spec.FieldBooleanKt#count(Lspec/Flag;Lspec/Flag;Lspec/Flag;)I:0")

achates_tv_reads _root_.Ir.doc "spec.FieldBooleanKt#count(Lspec/Flag;Lspec/Flag;Lspec/Flag;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldBooleanKt#count(Lspec/Flag;Lspec/Flag;Lspec/Flag;)I"

achates_tv_route_record _root_.Ir.doc "spec.FieldBooleanKt#count(Lspec/Flag;Lspec/Flag;Lspec/Flag;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#count(Lspec/Flag;Lspec/Flag;Lspec/Flag;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#count(Lspec/Flag;Lspec/Flag;Lspec/Flag;)I:0") "spec.FieldBooleanKt#count(Lspec/Flag;Lspec/Flag;Lspec/Flag;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#count(Lspec/Flag;Lspec/Flag;Lspec/Flag;)I:0") (achates_tv_active% "active:spec.FieldBooleanKt#count(Lspec/Flag;Lspec/Flag;Lspec/Flag;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#count(Lspec/Flag;Lspec/Flag;Lspec/Flag;)I:0") "spec.FieldBooleanKt#count(Lspec/Flag;Lspec/Flag;Lspec/Flag;)I"

achates_tv_words _root_.Ir.doc "spec.FieldBooleanKt#count(Lspec/Flag;Lspec/Flag;Lspec/Flag;)I"

achates_tv_activation_root _root_.Ir.doc "spec.FieldBooleanKt#flip(Lspec/Flag;)V"

achates_tv_active_leaf "active:spec.FieldBooleanKt#flip(Lspec/Flag;)V:0" ["spec.FieldBooleanKt#flip(Lspec/Flag;)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldBooleanKt#flip(Lspec/Flag;)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldBooleanKt#flip(Lspec/Flag;)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldBooleanKt#flip(Lspec/Flag;)V:0") "spec.FieldBooleanKt#flip(Lspec/Flag;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldBooleanKt#flip(Lspec/Flag;)V") (achates_tv_active% "active:spec.FieldBooleanKt#flip(Lspec/Flag;)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#flip(Lspec/Flag;)V:0") (achates_tv_active% "active:spec.FieldBooleanKt#flip(Lspec/Flag;)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#flip(Lspec/Flag;)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldBooleanKt#flip(Lspec/Flag;)V" (achates_tv_active% "active:spec.FieldBooleanKt#flip(Lspec/Flag;)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldBooleanKt#flip(Lspec/Flag;)V" (achates_tv_active% "active:spec.FieldBooleanKt#flip(Lspec/Flag;)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldBooleanKt#flip(Lspec/Flag;)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldBooleanKt#flip(Lspec/Flag;)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldBooleanKt#flip(Lspec/Flag;)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#flip(Lspec/Flag;)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#flip(Lspec/Flag;)V:0") "spec.FieldBooleanKt#flip(Lspec/Flag;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#flip(Lspec/Flag;)V:0") (achates_tv_active% "active:spec.FieldBooleanKt#flip(Lspec/Flag;)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#flip(Lspec/Flag;)V:0") "spec.FieldBooleanKt#flip(Lspec/Flag;)V"

achates_tv_words _root_.Ir.doc "spec.FieldBooleanKt#flip(Lspec/Flag;)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldBooleanKt#get(Lspec/Flag;)Z"

achates_tv_active_leaf "active:spec.FieldBooleanKt#get(Lspec/Flag;)Z:0" ["spec.FieldBooleanKt#get(Lspec/Flag;)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldBooleanKt#get(Lspec/Flag;)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldBooleanKt#get(Lspec/Flag;)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldBooleanKt#get(Lspec/Flag;)Z:0") "spec.FieldBooleanKt#get(Lspec/Flag;)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldBooleanKt#get(Lspec/Flag;)Z") (achates_tv_active% "active:spec.FieldBooleanKt#get(Lspec/Flag;)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#get(Lspec/Flag;)Z:0") (achates_tv_active% "active:spec.FieldBooleanKt#get(Lspec/Flag;)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#get(Lspec/Flag;)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldBooleanKt#get(Lspec/Flag;)Z" (achates_tv_active% "active:spec.FieldBooleanKt#get(Lspec/Flag;)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldBooleanKt#get(Lspec/Flag;)Z" (achates_tv_active% "active:spec.FieldBooleanKt#get(Lspec/Flag;)Z:0")

achates_tv_reads _root_.Ir.doc "spec.FieldBooleanKt#get(Lspec/Flag;)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldBooleanKt#get(Lspec/Flag;)Z"

achates_tv_route_record _root_.Ir.doc "spec.FieldBooleanKt#get(Lspec/Flag;)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#get(Lspec/Flag;)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#get(Lspec/Flag;)Z:0") "spec.FieldBooleanKt#get(Lspec/Flag;)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#get(Lspec/Flag;)Z:0") (achates_tv_active% "active:spec.FieldBooleanKt#get(Lspec/Flag;)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#get(Lspec/Flag;)Z:0") "spec.FieldBooleanKt#get(Lspec/Flag;)Z"

achates_tv_words _root_.Ir.doc "spec.FieldBooleanKt#get(Lspec/Flag;)Z"

achates_tv_activation_root _root_.Ir.doc "spec.FieldBooleanKt#orIn(Lspec/Flag;Z)V"

achates_tv_active_leaf "active:spec.FieldBooleanKt#orIn(Lspec/Flag;Z)V:0" ["spec.FieldBooleanKt#orIn(Lspec/Flag;Z)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldBooleanKt#orIn(Lspec/Flag;Z)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldBooleanKt#orIn(Lspec/Flag;Z)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldBooleanKt#orIn(Lspec/Flag;Z)V:0") "spec.FieldBooleanKt#orIn(Lspec/Flag;Z)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldBooleanKt#orIn(Lspec/Flag;Z)V") (achates_tv_active% "active:spec.FieldBooleanKt#orIn(Lspec/Flag;Z)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#orIn(Lspec/Flag;Z)V:0") (achates_tv_active% "active:spec.FieldBooleanKt#orIn(Lspec/Flag;Z)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#orIn(Lspec/Flag;Z)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldBooleanKt#orIn(Lspec/Flag;Z)V" (achates_tv_active% "active:spec.FieldBooleanKt#orIn(Lspec/Flag;Z)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldBooleanKt#orIn(Lspec/Flag;Z)V" (achates_tv_active% "active:spec.FieldBooleanKt#orIn(Lspec/Flag;Z)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldBooleanKt#orIn(Lspec/Flag;Z)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldBooleanKt#orIn(Lspec/Flag;Z)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldBooleanKt#orIn(Lspec/Flag;Z)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#orIn(Lspec/Flag;Z)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#orIn(Lspec/Flag;Z)V:0") "spec.FieldBooleanKt#orIn(Lspec/Flag;Z)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#orIn(Lspec/Flag;Z)V:0") (achates_tv_active% "active:spec.FieldBooleanKt#orIn(Lspec/Flag;Z)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#orIn(Lspec/Flag;Z)V:0") "spec.FieldBooleanKt#orIn(Lspec/Flag;Z)V"

achates_tv_words _root_.Ir.doc "spec.FieldBooleanKt#orIn(Lspec/Flag;Z)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldBooleanKt#set(Lspec/Flag;Z)V"

achates_tv_active_leaf "active:spec.FieldBooleanKt#set(Lspec/Flag;Z)V:0" ["spec.FieldBooleanKt#set(Lspec/Flag;Z)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldBooleanKt#set(Lspec/Flag;Z)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldBooleanKt#set(Lspec/Flag;Z)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldBooleanKt#set(Lspec/Flag;Z)V:0") "spec.FieldBooleanKt#set(Lspec/Flag;Z)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldBooleanKt#set(Lspec/Flag;Z)V") (achates_tv_active% "active:spec.FieldBooleanKt#set(Lspec/Flag;Z)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#set(Lspec/Flag;Z)V:0") (achates_tv_active% "active:spec.FieldBooleanKt#set(Lspec/Flag;Z)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#set(Lspec/Flag;Z)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldBooleanKt#set(Lspec/Flag;Z)V" (achates_tv_active% "active:spec.FieldBooleanKt#set(Lspec/Flag;Z)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldBooleanKt#set(Lspec/Flag;Z)V" (achates_tv_active% "active:spec.FieldBooleanKt#set(Lspec/Flag;Z)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldBooleanKt#set(Lspec/Flag;Z)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldBooleanKt#set(Lspec/Flag;Z)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldBooleanKt#set(Lspec/Flag;Z)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#set(Lspec/Flag;Z)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#set(Lspec/Flag;Z)V:0") "spec.FieldBooleanKt#set(Lspec/Flag;Z)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#set(Lspec/Flag;Z)V:0") (achates_tv_active% "active:spec.FieldBooleanKt#set(Lspec/Flag;Z)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#set(Lspec/Flag;Z)V:0") "spec.FieldBooleanKt#set(Lspec/Flag;Z)V"

achates_tv_words _root_.Ir.doc "spec.FieldBooleanKt#set(Lspec/Flag;Z)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldBooleanKt#setIf(Lspec/Flag;I)V"

achates_tv_active_leaf "active:spec.FieldBooleanKt#setIf(Lspec/Flag;I)V:0" ["spec.FieldBooleanKt#setIf(Lspec/Flag;I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldBooleanKt#setIf(Lspec/Flag;I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldBooleanKt#setIf(Lspec/Flag;I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldBooleanKt#setIf(Lspec/Flag;I)V:0") "spec.FieldBooleanKt#setIf(Lspec/Flag;I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldBooleanKt#setIf(Lspec/Flag;I)V") (achates_tv_active% "active:spec.FieldBooleanKt#setIf(Lspec/Flag;I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#setIf(Lspec/Flag;I)V:0") (achates_tv_active% "active:spec.FieldBooleanKt#setIf(Lspec/Flag;I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#setIf(Lspec/Flag;I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldBooleanKt#setIf(Lspec/Flag;I)V" (achates_tv_active% "active:spec.FieldBooleanKt#setIf(Lspec/Flag;I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldBooleanKt#setIf(Lspec/Flag;I)V" (achates_tv_active% "active:spec.FieldBooleanKt#setIf(Lspec/Flag;I)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldBooleanKt#setIf(Lspec/Flag;I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldBooleanKt#setIf(Lspec/Flag;I)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldBooleanKt#setIf(Lspec/Flag;I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#setIf(Lspec/Flag;I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#setIf(Lspec/Flag;I)V:0") "spec.FieldBooleanKt#setIf(Lspec/Flag;I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#setIf(Lspec/Flag;I)V:0") (achates_tv_active% "active:spec.FieldBooleanKt#setIf(Lspec/Flag;I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#setIf(Lspec/Flag;I)V:0") "spec.FieldBooleanKt#setIf(Lspec/Flag;I)V"

achates_tv_words _root_.Ir.doc "spec.FieldBooleanKt#setIf(Lspec/Flag;I)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldBooleanKt#xorIn(Lspec/Flag;Z)V"

achates_tv_active_leaf "active:spec.FieldBooleanKt#xorIn(Lspec/Flag;Z)V:0" ["spec.FieldBooleanKt#xorIn(Lspec/Flag;Z)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldBooleanKt#xorIn(Lspec/Flag;Z)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldBooleanKt#xorIn(Lspec/Flag;Z)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldBooleanKt#xorIn(Lspec/Flag;Z)V:0") "spec.FieldBooleanKt#xorIn(Lspec/Flag;Z)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldBooleanKt#xorIn(Lspec/Flag;Z)V") (achates_tv_active% "active:spec.FieldBooleanKt#xorIn(Lspec/Flag;Z)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#xorIn(Lspec/Flag;Z)V:0") (achates_tv_active% "active:spec.FieldBooleanKt#xorIn(Lspec/Flag;Z)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#xorIn(Lspec/Flag;Z)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldBooleanKt#xorIn(Lspec/Flag;Z)V" (achates_tv_active% "active:spec.FieldBooleanKt#xorIn(Lspec/Flag;Z)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldBooleanKt#xorIn(Lspec/Flag;Z)V" (achates_tv_active% "active:spec.FieldBooleanKt#xorIn(Lspec/Flag;Z)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldBooleanKt#xorIn(Lspec/Flag;Z)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldBooleanKt#xorIn(Lspec/Flag;Z)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldBooleanKt#xorIn(Lspec/Flag;Z)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#xorIn(Lspec/Flag;Z)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#xorIn(Lspec/Flag;Z)V:0") "spec.FieldBooleanKt#xorIn(Lspec/Flag;Z)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#xorIn(Lspec/Flag;Z)V:0") (achates_tv_active% "active:spec.FieldBooleanKt#xorIn(Lspec/Flag;Z)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldBooleanKt#xorIn(Lspec/Flag;Z)V:0") "spec.FieldBooleanKt#xorIn(Lspec/Flag;Z)V"

achates_tv_words _root_.Ir.doc "spec.FieldBooleanKt#xorIn(Lspec/Flag;Z)V"

achates_tv_activation_root _root_.Ir.doc "spec.Flag#assign(Z)V"

achates_tv_active_leaf "active:spec.Flag#assign(Z)V:0" ["spec.Flag#assign(Z)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Flag#assign(Z)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Flag#assign(Z)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Flag#assign(Z)V:0") "spec.Flag#assign(Z)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Flag#assign(Z)V") (achates_tv_active% "active:spec.Flag#assign(Z)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Flag#assign(Z)V:0") (achates_tv_active% "active:spec.Flag#assign(Z)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Flag#assign(Z)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Flag#assign(Z)V" (achates_tv_active% "active:spec.Flag#assign(Z)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Flag#assign(Z)V" (achates_tv_active% "active:spec.Flag#assign(Z)V:0")

achates_tv_reads _root_.Ir.doc "spec.Flag#assign(Z)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Flag#assign(Z)V"

achates_tv_route_record _root_.Ir.doc "spec.Flag#assign(Z)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Flag#assign(Z)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Flag#assign(Z)V:0") "spec.Flag#assign(Z)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Flag#assign(Z)V:0") (achates_tv_active% "active:spec.Flag#assign(Z)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Flag#assign(Z)V:0") "spec.Flag#assign(Z)V"

achates_tv_words _root_.Ir.doc "spec.Flag#assign(Z)V"

achates_tv_activation_root _root_.Ir.doc "spec.Flag#isOn()Z"

achates_tv_active_leaf "active:spec.Flag#isOn()Z:0" ["spec.Flag#isOn()Z"]

achates_tv_order_key (achates_tv_active% "active:spec.Flag#isOn()Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.Flag#isOn()Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Flag#isOn()Z:0") "spec.Flag#isOn()Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Flag#isOn()Z") (achates_tv_active% "active:spec.Flag#isOn()Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Flag#isOn()Z:0") (achates_tv_active% "active:spec.Flag#isOn()Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Flag#isOn()Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.Flag#isOn()Z" (achates_tv_active% "active:spec.Flag#isOn()Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Flag#isOn()Z" (achates_tv_active% "active:spec.Flag#isOn()Z:0")

achates_tv_reads _root_.Ir.doc "spec.Flag#isOn()Z"

achates_tv_empty_reads _root_.Ir.doc "spec.Flag#isOn()Z"

achates_tv_route_record _root_.Ir.doc "spec.Flag#isOn()Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Flag#isOn()Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Flag#isOn()Z:0") "spec.Flag#isOn()Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Flag#isOn()Z:0") (achates_tv_active% "active:spec.Flag#isOn()Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Flag#isOn()Z:0") "spec.Flag#isOn()Z"

achates_tv_words _root_.Ir.doc "spec.Flag#isOn()Z"

achates_tv_activation_root _root_.Ir.doc "spec.Flag#toggle()V"

achates_tv_active_leaf "active:spec.Flag#toggle()V:0" ["spec.Flag#toggle()V"]

achates_tv_order_key (achates_tv_active% "active:spec.Flag#toggle()V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Flag#toggle()V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Flag#toggle()V:0") "spec.Flag#toggle()V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Flag#toggle()V") (achates_tv_active% "active:spec.Flag#toggle()V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Flag#toggle()V:0") (achates_tv_active% "active:spec.Flag#toggle()V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Flag#toggle()V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Flag#toggle()V" (achates_tv_active% "active:spec.Flag#toggle()V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Flag#toggle()V" (achates_tv_active% "active:spec.Flag#toggle()V:0")

achates_tv_reads _root_.Ir.doc "spec.Flag#toggle()V"

achates_tv_empty_reads _root_.Ir.doc "spec.Flag#toggle()V"

achates_tv_route_record _root_.Ir.doc "spec.Flag#toggle()V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Flag#toggle()V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Flag#toggle()V:0") "spec.Flag#toggle()V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Flag#toggle()V:0") (achates_tv_active% "active:spec.Flag#toggle()V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Flag#toggle()V:0") "spec.Flag#toggle()V"

achates_tv_words _root_.Ir.doc "spec.Flag#toggle()V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "spec.Flag"

achates_tv_subclass_index _root_.Ir.doc "spec.Flag"

achates_tv_class_node_index _root_.Ir.doc "spec.Flag"

achates_tv_class_last _root_.Ir.doc "spec.Flag"

achates_tv_tree_root _root_.Ir.doc "spec.Flag"

achates_tv_class_fields _root_.Ir.doc "spec.Flag"

achates_tv_class_names _root_.Ir.doc "spec.Flag"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Flag"

achates_tv_variant_selected _root_.Ir.doc "spec.Flag"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Flag"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Flag"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "spec.Flag"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Flag"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldBooleanKt#andIn(Lspec/Flag;Z)V" _root_.spec.FieldBooleanKt.andIn

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldBooleanKt#any(Lspec/Flag;Lspec/Flag;)Z" _root_.spec.FieldBooleanKt.any

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldBooleanKt#both(Lspec/Flag;Lspec/Flag;)Z" _root_.spec.FieldBooleanKt.both

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldBooleanKt#copy(Lspec/Flag;Lspec/Flag;)V" _root_.spec.FieldBooleanKt.copy

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldBooleanKt#count(Lspec/Flag;Lspec/Flag;Lspec/Flag;)I" _root_.spec.FieldBooleanKt.count

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldBooleanKt#flip(Lspec/Flag;)V" _root_.spec.FieldBooleanKt.flip

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldBooleanKt#get(Lspec/Flag;)Z" _root_.spec.FieldBooleanKt.get

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldBooleanKt#orIn(Lspec/Flag;Z)V" _root_.spec.FieldBooleanKt.orIn

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldBooleanKt#set(Lspec/Flag;Z)V" _root_.spec.FieldBooleanKt.set

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldBooleanKt#setIf(Lspec/Flag;I)V" _root_.spec.FieldBooleanKt.setIf

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldBooleanKt#xorIn(Lspec/Flag;Z)V" _root_.spec.FieldBooleanKt.xorIn

achates_tv_scalar_entry _root_.Ir.doc "spec.Flag#assign(Z)V" _root_.spec.Flag.assign

achates_tv_scalar_entry _root_.Ir.doc "spec.Flag#isOn()Z" _root_.spec.Flag.isOn

achates_tv_scalar_entry _root_.Ir.doc "spec.Flag#toggle()V" _root_.spec.Flag.toggle

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldBooleanKt#andIn(Lspec/Flag;Z)V" _root_.spec.FieldBooleanKt.andIn _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldBooleanKt#andIn(Lspec/Flag;Z)V" _root_.spec.FieldBooleanKt.andIn _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldBooleanKt#andIn(Lspec/Flag;Z)V"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.iand,op.ofBool,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.Z,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldBooleanKt.andIn.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldBooleanKt#andIn(Lspec/Flag;Z)V" _root_.spec.FieldBooleanKt.andIn [0] [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldBooleanKt#any(Lspec/Flag;Lspec/Flag;)Z" _root_.spec.FieldBooleanKt.any _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldBooleanKt#any(Lspec/Flag;Lspec/Flag;)Z" _root_.spec.FieldBooleanKt.any _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldBooleanKt#any(Lspec/Flag;Lspec/Flag;)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.toBool,place.field,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.Z,type.cls
-- tv-covered: yes
theorem spec.FieldBooleanKt.any.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldBooleanKt#any(Lspec/Flag;Lspec/Flag;)Z" _root_.spec.FieldBooleanKt.any [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldBooleanKt#both(Lspec/Flag;Lspec/Flag;)Z" _root_.spec.FieldBooleanKt.both _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldBooleanKt#both(Lspec/Flag;Lspec/Flag;)Z" _root_.spec.FieldBooleanKt.both _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldBooleanKt#both(Lspec/Flag;Lspec/Flag;)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpne,op.toBool,place.field,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.Z,type.cls
-- tv-covered: yes
theorem spec.FieldBooleanKt.both.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldBooleanKt#both(Lspec/Flag;Lspec/Flag;)Z" _root_.spec.FieldBooleanKt.both [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldBooleanKt#copy(Lspec/Flag;Lspec/Flag;)V" _root_.spec.FieldBooleanKt.copy _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldBooleanKt#copy(Lspec/Flag;Lspec/Flag;)V" _root_.spec.FieldBooleanKt.copy _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldBooleanKt#copy(Lspec/Flag;Lspec/Flag;)V"
-- tv-kinds: expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.Z,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldBooleanKt.copy.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldBooleanKt#copy(Lspec/Flag;Lspec/Flag;)V" _root_.spec.FieldBooleanKt.copy [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldBooleanKt#count(Lspec/Flag;Lspec/Flag;Lspec/Flag;)I" _root_.spec.FieldBooleanKt.count _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldBooleanKt#count(Lspec/Flag;Lspec/Flag;Lspec/Flag;)I" _root_.spec.FieldBooleanKt.count _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldBooleanKt#count(Lspec/Flag;Lspec/Flag;Lspec/Flag;)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.Z,type.cls
-- tv-covered: yes
theorem spec.FieldBooleanKt.count.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldBooleanKt#count(Lspec/Flag;Lspec/Flag;Lspec/Flag;)I" _root_.spec.FieldBooleanKt.count [] [(.nonnull 0), (.nonnull 1), (.nonnull 2), (.unshared 0), (.unshared 1), (.unshared 2), (.disjoint 0 1), (.disjoint 0 2), (.disjoint 1 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldBooleanKt#flip(Lspec/Flag;)V" _root_.spec.FieldBooleanKt.flip _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldBooleanKt#flip(Lspec/Flag;)V" _root_.spec.FieldBooleanKt.flip _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldBooleanKt#flip(Lspec/Flag;)V"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpne,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.Z,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldBooleanKt.flip.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldBooleanKt#flip(Lspec/Flag;)V" _root_.spec.FieldBooleanKt.flip [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldBooleanKt#get(Lspec/Flag;)Z" _root_.spec.FieldBooleanKt.get _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldBooleanKt#get(Lspec/Flag;)Z" _root_.spec.FieldBooleanKt.get _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldBooleanKt#get(Lspec/Flag;)Z"
-- tv-kinds: expr.conv,expr.load,op.toBool,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.Z,type.cls
-- tv-covered: yes
theorem spec.FieldBooleanKt.get.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldBooleanKt#get(Lspec/Flag;)Z" _root_.spec.FieldBooleanKt.get [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldBooleanKt#orIn(Lspec/Flag;Z)V" _root_.spec.FieldBooleanKt.orIn _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldBooleanKt#orIn(Lspec/Flag;Z)V" _root_.spec.FieldBooleanKt.orIn _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldBooleanKt#orIn(Lspec/Flag;Z)V"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.ior,op.ofBool,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.Z,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldBooleanKt.orIn.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldBooleanKt#orIn(Lspec/Flag;Z)V" _root_.spec.FieldBooleanKt.orIn [0] [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldBooleanKt#set(Lspec/Flag;Z)V" _root_.spec.FieldBooleanKt.set _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldBooleanKt#set(Lspec/Flag;Z)V" _root_.spec.FieldBooleanKt.set _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldBooleanKt#set(Lspec/Flag;Z)V"
-- tv-kinds: expr.conv,expr.load,op.ofBool,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.Z,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldBooleanKt.set.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldBooleanKt#set(Lspec/Flag;Z)V" _root_.spec.FieldBooleanKt.set [0] [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldBooleanKt#setIf(Lspec/Flag;I)V" _root_.spec.FieldBooleanKt.setIf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldBooleanKt#setIf(Lspec/Flag;I)V" _root_.spec.FieldBooleanKt.setIf _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldBooleanKt#setIf(Lspec/Flag;I)V"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmple,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.Z,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldBooleanKt.setIf.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldBooleanKt#setIf(Lspec/Flag;I)V" _root_.spec.FieldBooleanKt.setIf [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldBooleanKt#xorIn(Lspec/Flag;Z)V" _root_.spec.FieldBooleanKt.xorIn _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldBooleanKt#xorIn(Lspec/Flag;Z)V" _root_.spec.FieldBooleanKt.xorIn _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldBooleanKt#xorIn(Lspec/Flag;Z)V"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.ixor,op.ofBool,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.Z,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldBooleanKt.xorIn.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldBooleanKt#xorIn(Lspec/Flag;Z)V" _root_.spec.FieldBooleanKt.xorIn [0] [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Flag#assign(Z)V" _root_.spec.Flag.assign _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Flag#assign(Z)V" _root_.spec.Flag.assign _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Flag#assign(Z)V"
-- tv-kinds: expr.conv,expr.load,op.ofBool,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.Z,type.cls,written-parameter
-- tv-covered: yes
theorem spec.Flag.assign.tv : _root_.Sem.tv _root_.Ir.doc "spec.Flag#assign(Z)V" _root_.spec.Flag.assign [0] [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Flag#isOn()Z" _root_.spec.Flag.isOn _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Flag#isOn()Z" _root_.spec.Flag.isOn _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Flag#isOn()Z"
-- tv-kinds: expr.conv,expr.load,op.toBool,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.Z,type.cls
-- tv-covered: yes
theorem spec.Flag.isOn.tv : _root_.Sem.tv _root_.Ir.doc "spec.Flag#isOn()Z" _root_.spec.Flag.isOn [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Flag#toggle()V" _root_.spec.Flag.toggle _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Flag#toggle()V" _root_.spec.Flag.toggle _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Flag#toggle()V"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpne,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.Z,type.cls,written-parameter
-- tv-covered: yes
theorem spec.Flag.toggle.tv : _root_.Sem.tv _root_.Ir.doc "spec.Flag#toggle()V" _root_.spec.Flag.toggle [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
