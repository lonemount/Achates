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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 14

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 15

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 16

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 17

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 18

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 19

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 20

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 21

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 22

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 23

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 14 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 18 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 20 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 22 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 20 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 32

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 1

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 2

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Fin#<init>(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Fin#add(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Fin#set(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Leaf#<init>(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Leaf#add(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvCallsKt#callThrows(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvCallsKt#callWide(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvCallsKt#dropped(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvCallsKt#narrowArgs(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvCallsKt#nested(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvCallsKt#newFinal(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvCallsKt#newLeaf(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvCallsKt#pair(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvCallsKt#takesBool(Z)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvCallsKt#takesByte(B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvCallsKt#takesChar(C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvCallsKt#thrower(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvCallsKt#twice(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvCallsKt#viaFinal(Lspec/Fin;I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvCallsKt#viaStatic(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvCallsKt#voidCall(Lspec/Fin;I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvCallsKt#wide(JI)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Fin"

achates_tv_class_position _root_.Ir.doc "spec.Fin"

achates_tv_word_vertex _root_.Ir.doc "spec.Fin"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Leaf"

achates_tv_class_position _root_.Ir.doc "spec.Leaf"

achates_tv_word_vertex _root_.Ir.doc "spec.Leaf"

achates_tv_word_class_closed _root_.Ir.doc "spec.Fin"

achates_tv_word_class_closed _root_.Ir.doc "spec.Leaf"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Fin#<init>(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Fin#add(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Fin#set(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Leaf#<init>(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Leaf#add(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvCallsKt#callThrows(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvCallsKt#callWide(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvCallsKt#dropped(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvCallsKt#narrowArgs(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvCallsKt#nested(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvCallsKt#newFinal(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvCallsKt#newLeaf(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvCallsKt#pair(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvCallsKt#takesBool(Z)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvCallsKt#takesByte(B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvCallsKt#takesChar(C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvCallsKt#thrower(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvCallsKt#twice(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvCallsKt#viaFinal(Lspec/Fin;I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvCallsKt#viaStatic(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvCallsKt#voidCall(Lspec/Fin;I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvCallsKt#wide(JI)J"

achates_tv_activation_root _root_.Ir.doc "spec.Fin#<init>(I)V"

achates_tv_active_leaf "active:spec.Fin#<init>(I)V:0" ["spec.Fin#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Fin#<init>(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Fin#<init>(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Fin#<init>(I)V:0") "spec.Fin#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Fin#<init>(I)V") (achates_tv_active% "active:spec.Fin#<init>(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Fin#<init>(I)V:0") (achates_tv_active% "active:spec.Fin#<init>(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Fin#<init>(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Fin#<init>(I)V" (achates_tv_active% "active:spec.Fin#<init>(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Fin#<init>(I)V" (achates_tv_active% "active:spec.Fin#<init>(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.Fin#<init>(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Fin#<init>(I)V"

achates_tv_route_record _root_.Ir.doc "spec.Fin#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Fin#<init>(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Fin#<init>(I)V:0") "spec.Fin#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Fin#<init>(I)V:0") (achates_tv_active% "active:spec.Fin#<init>(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Fin#<init>(I)V:0") "spec.Fin#<init>(I)V"

achates_tv_words _root_.Ir.doc "spec.Fin#<init>(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.Fin#add(I)I"

achates_tv_active_leaf "active:spec.Fin#add(I)I:0" ["spec.Fin#add(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Fin#add(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Fin#add(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Fin#add(I)I:0") "spec.Fin#add(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Fin#add(I)I") (achates_tv_active% "active:spec.Fin#add(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Fin#add(I)I:0") (achates_tv_active% "active:spec.Fin#add(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Fin#add(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Fin#add(I)I" (achates_tv_active% "active:spec.Fin#add(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Fin#add(I)I" (achates_tv_active% "active:spec.Fin#add(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.Fin#add(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Fin#add(I)I"

achates_tv_route_record _root_.Ir.doc "spec.Fin#add(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Fin#add(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Fin#add(I)I:0") "spec.Fin#add(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Fin#add(I)I:0") (achates_tv_active% "active:spec.Fin#add(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Fin#add(I)I:0") "spec.Fin#add(I)I"

achates_tv_words _root_.Ir.doc "spec.Fin#add(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.Fin#set(I)V"

achates_tv_active_leaf "active:spec.Fin#set(I)V:0" ["spec.Fin#set(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Fin#set(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Fin#set(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Fin#set(I)V:0") "spec.Fin#set(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Fin#set(I)V") (achates_tv_active% "active:spec.Fin#set(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Fin#set(I)V:0") (achates_tv_active% "active:spec.Fin#set(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Fin#set(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Fin#set(I)V" (achates_tv_active% "active:spec.Fin#set(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Fin#set(I)V" (achates_tv_active% "active:spec.Fin#set(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.Fin#set(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Fin#set(I)V"

achates_tv_route_record _root_.Ir.doc "spec.Fin#set(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Fin#set(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Fin#set(I)V:0") "spec.Fin#set(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Fin#set(I)V:0") (achates_tv_active% "active:spec.Fin#set(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Fin#set(I)V:0") "spec.Fin#set(I)V"

achates_tv_words _root_.Ir.doc "spec.Fin#set(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.Leaf#<init>(I)V"

achates_tv_active_leaf "active:spec.Leaf#<init>(I)V:0" ["spec.Leaf#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Leaf#<init>(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Leaf#<init>(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Leaf#<init>(I)V:0") "spec.Leaf#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Leaf#<init>(I)V") (achates_tv_active% "active:spec.Leaf#<init>(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Leaf#<init>(I)V:0") (achates_tv_active% "active:spec.Leaf#<init>(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Leaf#<init>(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Leaf#<init>(I)V" (achates_tv_active% "active:spec.Leaf#<init>(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Leaf#<init>(I)V" (achates_tv_active% "active:spec.Leaf#<init>(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.Leaf#<init>(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Leaf#<init>(I)V"

achates_tv_route_record _root_.Ir.doc "spec.Leaf#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Leaf#<init>(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Leaf#<init>(I)V:0") "spec.Leaf#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Leaf#<init>(I)V:0") (achates_tv_active% "active:spec.Leaf#<init>(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Leaf#<init>(I)V:0") "spec.Leaf#<init>(I)V"

achates_tv_words _root_.Ir.doc "spec.Leaf#<init>(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.Leaf#add(I)I"

achates_tv_active_leaf "active:spec.Leaf#add(I)I:0" ["spec.Leaf#add(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Leaf#add(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Leaf#add(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Leaf#add(I)I:0") "spec.Leaf#add(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Leaf#add(I)I") (achates_tv_active% "active:spec.Leaf#add(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Leaf#add(I)I:0") (achates_tv_active% "active:spec.Leaf#add(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Leaf#add(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Leaf#add(I)I" (achates_tv_active% "active:spec.Leaf#add(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Leaf#add(I)I" (achates_tv_active% "active:spec.Leaf#add(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.Leaf#add(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Leaf#add(I)I"

achates_tv_route_record _root_.Ir.doc "spec.Leaf#add(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Leaf#add(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Leaf#add(I)I:0") "spec.Leaf#add(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Leaf#add(I)I:0") (achates_tv_active% "active:spec.Leaf#add(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Leaf#add(I)I:0") "spec.Leaf#add(I)I"

achates_tv_words _root_.Ir.doc "spec.Leaf#add(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I" "spec.Fin#add(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I" "spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I" "spec.Fin#add(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I" "spec.TvCallsKt#pair(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I" "spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I" "spec.TvCallsKt#pair(II)I"

achates_tv_active_leaf "active:spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I:0" ["spec.Fin#add(I)I", "spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I", "spec.TvCallsKt#pair(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I:0") "spec.Fin#add(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I:0") "spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I:0") "spec.TvCallsKt#pair(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Fin#add(I)I") (achates_tv_active% "active:spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I") (achates_tv_active% "active:spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvCallsKt#pair(II)I") (achates_tv_active% "active:spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I:0") (achates_tv_active% "active:spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I" (achates_tv_active% "active:spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I" (achates_tv_active% "active:spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvCallsKt#pair(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I:0") "spec.Fin#add(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I:0") "spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I:0") "spec.TvCallsKt#pair(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I:0") (achates_tv_active% "active:spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I:0") "spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I"

achates_tv_words _root_.Ir.doc "spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvCallsKt#callThrows(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvCallsKt#callThrows(I)I" "spec.TvCallsKt#thrower(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvCallsKt#callThrows(I)I" "spec.TvCallsKt#callThrows(I)I" "spec.TvCallsKt#thrower(I)I"

achates_tv_active_leaf "active:spec.TvCallsKt#callThrows(I)I:0" ["spec.TvCallsKt#callThrows(I)I", "spec.TvCallsKt#thrower(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvCallsKt#callThrows(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvCallsKt#callThrows(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.TvCallsKt#callThrows(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.TvCallsKt#callThrows(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvCallsKt#callThrows(I)I:0") "spec.TvCallsKt#callThrows(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvCallsKt#callThrows(I)I:0") "spec.TvCallsKt#thrower(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvCallsKt#callThrows(I)I") (achates_tv_active% "active:spec.TvCallsKt#callThrows(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvCallsKt#thrower(I)I") (achates_tv_active% "active:spec.TvCallsKt#callThrows(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#callThrows(I)I:0") (achates_tv_active% "active:spec.TvCallsKt#callThrows(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#callThrows(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvCallsKt#callThrows(I)I" (achates_tv_active% "active:spec.TvCallsKt#callThrows(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvCallsKt#callThrows(I)I" (achates_tv_active% "active:spec.TvCallsKt#callThrows(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvCallsKt#callThrows(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvCallsKt#callThrows(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvCallsKt#callThrows(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvCallsKt#thrower(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#callThrows(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#callThrows(I)I:0") "spec.TvCallsKt#callThrows(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#callThrows(I)I:0") "spec.TvCallsKt#thrower(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#callThrows(I)I:0") (achates_tv_active% "active:spec.TvCallsKt#callThrows(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#callThrows(I)I:0") "spec.TvCallsKt#callThrows(I)I"

achates_tv_words _root_.Ir.doc "spec.TvCallsKt#callThrows(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvCallsKt#callWide(I)J"

achates_tv_activation_edge _root_.Ir.doc "spec.TvCallsKt#callWide(I)J" "spec.TvCallsKt#wide(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.TvCallsKt#callWide(I)J" "spec.TvCallsKt#callWide(I)J" "spec.TvCallsKt#wide(JI)J"

achates_tv_active_leaf "active:spec.TvCallsKt#callWide(I)J:0" ["spec.TvCallsKt#callWide(I)J", "spec.TvCallsKt#wide(JI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.TvCallsKt#callWide(I)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvCallsKt#callWide(I)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.TvCallsKt#callWide(I)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.TvCallsKt#callWide(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvCallsKt#callWide(I)J:0") "spec.TvCallsKt#callWide(I)J"

achates_tv_reached_member (achates_tv_active% "active:spec.TvCallsKt#callWide(I)J:0") "spec.TvCallsKt#wide(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvCallsKt#callWide(I)J") (achates_tv_active% "active:spec.TvCallsKt#callWide(I)J:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvCallsKt#wide(JI)J") (achates_tv_active% "active:spec.TvCallsKt#callWide(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#callWide(I)J:0") (achates_tv_active% "active:spec.TvCallsKt#callWide(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#callWide(I)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvCallsKt#callWide(I)J" (achates_tv_active% "active:spec.TvCallsKt#callWide(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvCallsKt#callWide(I)J" (achates_tv_active% "active:spec.TvCallsKt#callWide(I)J:0")

achates_tv_reads _root_.Ir.doc "spec.TvCallsKt#callWide(I)J"

achates_tv_empty_reads _root_.Ir.doc "spec.TvCallsKt#callWide(I)J"

achates_tv_route_record _root_.Ir.doc "spec.TvCallsKt#callWide(I)J"

achates_tv_route_record _root_.Ir.doc "spec.TvCallsKt#wide(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#callWide(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#callWide(I)J:0") "spec.TvCallsKt#callWide(I)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#callWide(I)J:0") "spec.TvCallsKt#wide(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#callWide(I)J:0") (achates_tv_active% "active:spec.TvCallsKt#callWide(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#callWide(I)J:0") "spec.TvCallsKt#callWide(I)J"

achates_tv_words _root_.Ir.doc "spec.TvCallsKt#callWide(I)J"

achates_tv_activation_root _root_.Ir.doc "spec.TvCallsKt#dropped(I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.TvCallsKt#dropped(I)V" "spec.TvCallsKt#thrower(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvCallsKt#dropped(I)V" "spec.TvCallsKt#dropped(I)V" "spec.TvCallsKt#thrower(I)I"

achates_tv_active_leaf "active:spec.TvCallsKt#dropped(I)V:0" ["spec.TvCallsKt#dropped(I)V", "spec.TvCallsKt#thrower(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvCallsKt#dropped(I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvCallsKt#dropped(I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.TvCallsKt#dropped(I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.TvCallsKt#dropped(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvCallsKt#dropped(I)V:0") "spec.TvCallsKt#dropped(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.TvCallsKt#dropped(I)V:0") "spec.TvCallsKt#thrower(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvCallsKt#dropped(I)V") (achates_tv_active% "active:spec.TvCallsKt#dropped(I)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvCallsKt#thrower(I)I") (achates_tv_active% "active:spec.TvCallsKt#dropped(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#dropped(I)V:0") (achates_tv_active% "active:spec.TvCallsKt#dropped(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#dropped(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvCallsKt#dropped(I)V" (achates_tv_active% "active:spec.TvCallsKt#dropped(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvCallsKt#dropped(I)V" (achates_tv_active% "active:spec.TvCallsKt#dropped(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.TvCallsKt#dropped(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.TvCallsKt#dropped(I)V"

achates_tv_route_record _root_.Ir.doc "spec.TvCallsKt#dropped(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#dropped(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#dropped(I)V:0") "spec.TvCallsKt#dropped(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#dropped(I)V:0") "spec.TvCallsKt#thrower(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#dropped(I)V:0") (achates_tv_active% "active:spec.TvCallsKt#dropped(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#dropped(I)V:0") "spec.TvCallsKt#dropped(I)V"

achates_tv_words _root_.Ir.doc "spec.TvCallsKt#dropped(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.TvCallsKt#narrowArgs(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvCallsKt#narrowArgs(I)I" "spec.TvCallsKt#takesBool(Z)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvCallsKt#narrowArgs(I)I" "spec.TvCallsKt#narrowArgs(I)I" "spec.TvCallsKt#takesBool(Z)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvCallsKt#narrowArgs(I)I" "spec.TvCallsKt#takesByte(B)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvCallsKt#narrowArgs(I)I" "spec.TvCallsKt#narrowArgs(I)I" "spec.TvCallsKt#takesByte(B)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvCallsKt#narrowArgs(I)I" "spec.TvCallsKt#takesChar(C)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvCallsKt#narrowArgs(I)I" "spec.TvCallsKt#narrowArgs(I)I" "spec.TvCallsKt#takesChar(C)I"

achates_tv_active_leaf "active:spec.TvCallsKt#narrowArgs(I)I:0" ["spec.TvCallsKt#narrowArgs(I)I", "spec.TvCallsKt#takesBool(Z)I", "spec.TvCallsKt#takesByte(B)I", "spec.TvCallsKt#takesChar(C)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvCallsKt#narrowArgs(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvCallsKt#narrowArgs(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.TvCallsKt#narrowArgs(I)I:0") 2

achates_tv_order_key (achates_tv_active% "active:spec.TvCallsKt#narrowArgs(I)I:0") 3

achates_tv_order_merge (achates_tv_active% "active:spec.TvCallsKt#narrowArgs(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvCallsKt#narrowArgs(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvCallsKt#narrowArgs(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.TvCallsKt#narrowArgs(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvCallsKt#narrowArgs(I)I:0") "spec.TvCallsKt#narrowArgs(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvCallsKt#narrowArgs(I)I:0") "spec.TvCallsKt#takesBool(Z)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvCallsKt#narrowArgs(I)I:0") "spec.TvCallsKt#takesByte(B)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvCallsKt#narrowArgs(I)I:0") "spec.TvCallsKt#takesChar(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvCallsKt#narrowArgs(I)I") (achates_tv_active% "active:spec.TvCallsKt#narrowArgs(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvCallsKt#takesBool(Z)I") (achates_tv_active% "active:spec.TvCallsKt#narrowArgs(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvCallsKt#takesByte(B)I") (achates_tv_active% "active:spec.TvCallsKt#narrowArgs(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvCallsKt#takesChar(C)I") (achates_tv_active% "active:spec.TvCallsKt#narrowArgs(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#narrowArgs(I)I:0") (achates_tv_active% "active:spec.TvCallsKt#narrowArgs(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#narrowArgs(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvCallsKt#narrowArgs(I)I" (achates_tv_active% "active:spec.TvCallsKt#narrowArgs(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvCallsKt#narrowArgs(I)I" (achates_tv_active% "active:spec.TvCallsKt#narrowArgs(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvCallsKt#narrowArgs(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvCallsKt#narrowArgs(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvCallsKt#narrowArgs(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvCallsKt#takesBool(Z)I"

achates_tv_route_record _root_.Ir.doc "spec.TvCallsKt#takesByte(B)I"

achates_tv_route_record _root_.Ir.doc "spec.TvCallsKt#takesChar(C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#narrowArgs(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#narrowArgs(I)I:0") "spec.TvCallsKt#narrowArgs(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#narrowArgs(I)I:0") "spec.TvCallsKt#takesBool(Z)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#narrowArgs(I)I:0") "spec.TvCallsKt#takesByte(B)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#narrowArgs(I)I:0") "spec.TvCallsKt#takesChar(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#narrowArgs(I)I:0") (achates_tv_active% "active:spec.TvCallsKt#narrowArgs(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#narrowArgs(I)I:0") "spec.TvCallsKt#narrowArgs(I)I"

achates_tv_words _root_.Ir.doc "spec.TvCallsKt#narrowArgs(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvCallsKt#nested(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvCallsKt#nested(I)I" "spec.TvCallsKt#twice(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvCallsKt#nested(I)I" "spec.TvCallsKt#nested(I)I" "spec.TvCallsKt#twice(I)I"

achates_tv_active_leaf "active:spec.TvCallsKt#nested(I)I:0" ["spec.TvCallsKt#nested(I)I", "spec.TvCallsKt#twice(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvCallsKt#nested(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvCallsKt#nested(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.TvCallsKt#nested(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.TvCallsKt#nested(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvCallsKt#nested(I)I:0") "spec.TvCallsKt#nested(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvCallsKt#nested(I)I:0") "spec.TvCallsKt#twice(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvCallsKt#nested(I)I") (achates_tv_active% "active:spec.TvCallsKt#nested(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvCallsKt#twice(I)I") (achates_tv_active% "active:spec.TvCallsKt#nested(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#nested(I)I:0") (achates_tv_active% "active:spec.TvCallsKt#nested(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#nested(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvCallsKt#nested(I)I" (achates_tv_active% "active:spec.TvCallsKt#nested(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvCallsKt#nested(I)I" (achates_tv_active% "active:spec.TvCallsKt#nested(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvCallsKt#nested(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvCallsKt#nested(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvCallsKt#nested(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvCallsKt#twice(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#nested(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#nested(I)I:0") "spec.TvCallsKt#nested(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#nested(I)I:0") "spec.TvCallsKt#twice(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#nested(I)I:0") (achates_tv_active% "active:spec.TvCallsKt#nested(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#nested(I)I:0") "spec.TvCallsKt#nested(I)I"

achates_tv_words _root_.Ir.doc "spec.TvCallsKt#nested(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvCallsKt#newFinal(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvCallsKt#newFinal(I)I" "spec.Fin#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.TvCallsKt#newFinal(I)I" "spec.TvCallsKt#newFinal(I)I" "spec.Fin#<init>(I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.TvCallsKt#newFinal(I)I" "spec.Fin#add(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvCallsKt#newFinal(I)I" "spec.TvCallsKt#newFinal(I)I" "spec.Fin#add(I)I"

achates_tv_active_leaf "active:spec.TvCallsKt#newFinal(I)I:0" ["spec.Fin#<init>(I)V", "spec.Fin#add(I)I", "spec.TvCallsKt#newFinal(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvCallsKt#newFinal(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvCallsKt#newFinal(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.TvCallsKt#newFinal(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvCallsKt#newFinal(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvCallsKt#newFinal(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvCallsKt#newFinal(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.TvCallsKt#newFinal(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvCallsKt#newFinal(I)I:0") "spec.Fin#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.TvCallsKt#newFinal(I)I:0") "spec.Fin#add(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvCallsKt#newFinal(I)I:0") "spec.TvCallsKt#newFinal(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Fin#<init>(I)V") (achates_tv_active% "active:spec.TvCallsKt#newFinal(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Fin#add(I)I") (achates_tv_active% "active:spec.TvCallsKt#newFinal(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvCallsKt#newFinal(I)I") (achates_tv_active% "active:spec.TvCallsKt#newFinal(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#newFinal(I)I:0") (achates_tv_active% "active:spec.TvCallsKt#newFinal(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#newFinal(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvCallsKt#newFinal(I)I" (achates_tv_active% "active:spec.TvCallsKt#newFinal(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvCallsKt#newFinal(I)I" (achates_tv_active% "active:spec.TvCallsKt#newFinal(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvCallsKt#newFinal(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvCallsKt#newFinal(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvCallsKt#newFinal(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#newFinal(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#newFinal(I)I:0") "spec.Fin#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#newFinal(I)I:0") "spec.Fin#add(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#newFinal(I)I:0") "spec.TvCallsKt#newFinal(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#newFinal(I)I:0") (achates_tv_active% "active:spec.TvCallsKt#newFinal(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#newFinal(I)I:0") "spec.TvCallsKt#newFinal(I)I"

achates_tv_words _root_.Ir.doc "spec.TvCallsKt#newFinal(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvCallsKt#newLeaf(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvCallsKt#newLeaf(I)I" "spec.Leaf#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.TvCallsKt#newLeaf(I)I" "spec.TvCallsKt#newLeaf(I)I" "spec.Leaf#<init>(I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.TvCallsKt#newLeaf(I)I" "spec.Leaf#add(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvCallsKt#newLeaf(I)I" "spec.TvCallsKt#newLeaf(I)I" "spec.Leaf#add(I)I"

achates_tv_active_leaf "active:spec.TvCallsKt#newLeaf(I)I:0" ["spec.Leaf#<init>(I)V", "spec.Leaf#add(I)I", "spec.TvCallsKt#newLeaf(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvCallsKt#newLeaf(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvCallsKt#newLeaf(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.TvCallsKt#newLeaf(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvCallsKt#newLeaf(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvCallsKt#newLeaf(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvCallsKt#newLeaf(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.TvCallsKt#newLeaf(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvCallsKt#newLeaf(I)I:0") "spec.Leaf#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.TvCallsKt#newLeaf(I)I:0") "spec.Leaf#add(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvCallsKt#newLeaf(I)I:0") "spec.TvCallsKt#newLeaf(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Leaf#<init>(I)V") (achates_tv_active% "active:spec.TvCallsKt#newLeaf(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Leaf#add(I)I") (achates_tv_active% "active:spec.TvCallsKt#newLeaf(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvCallsKt#newLeaf(I)I") (achates_tv_active% "active:spec.TvCallsKt#newLeaf(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#newLeaf(I)I:0") (achates_tv_active% "active:spec.TvCallsKt#newLeaf(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#newLeaf(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvCallsKt#newLeaf(I)I" (achates_tv_active% "active:spec.TvCallsKt#newLeaf(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvCallsKt#newLeaf(I)I" (achates_tv_active% "active:spec.TvCallsKt#newLeaf(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvCallsKt#newLeaf(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvCallsKt#newLeaf(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvCallsKt#newLeaf(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#newLeaf(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#newLeaf(I)I:0") "spec.Leaf#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#newLeaf(I)I:0") "spec.Leaf#add(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#newLeaf(I)I:0") "spec.TvCallsKt#newLeaf(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#newLeaf(I)I:0") (achates_tv_active% "active:spec.TvCallsKt#newLeaf(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#newLeaf(I)I:0") "spec.TvCallsKt#newLeaf(I)I"

achates_tv_words _root_.Ir.doc "spec.TvCallsKt#newLeaf(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvCallsKt#pair(II)I"

achates_tv_active_leaf "active:spec.TvCallsKt#pair(II)I:0" ["spec.TvCallsKt#pair(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvCallsKt#pair(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvCallsKt#pair(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvCallsKt#pair(II)I:0") "spec.TvCallsKt#pair(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvCallsKt#pair(II)I") (achates_tv_active% "active:spec.TvCallsKt#pair(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#pair(II)I:0") (achates_tv_active% "active:spec.TvCallsKt#pair(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#pair(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvCallsKt#pair(II)I" (achates_tv_active% "active:spec.TvCallsKt#pair(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvCallsKt#pair(II)I" (achates_tv_active% "active:spec.TvCallsKt#pair(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvCallsKt#pair(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvCallsKt#pair(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#pair(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#pair(II)I:0") "spec.TvCallsKt#pair(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#pair(II)I:0") (achates_tv_active% "active:spec.TvCallsKt#pair(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#pair(II)I:0") "spec.TvCallsKt#pair(II)I"

achates_tv_words _root_.Ir.doc "spec.TvCallsKt#pair(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvCallsKt#takesBool(Z)I"

achates_tv_active_leaf "active:spec.TvCallsKt#takesBool(Z)I:0" ["spec.TvCallsKt#takesBool(Z)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvCallsKt#takesBool(Z)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvCallsKt#takesBool(Z)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvCallsKt#takesBool(Z)I:0") "spec.TvCallsKt#takesBool(Z)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvCallsKt#takesBool(Z)I") (achates_tv_active% "active:spec.TvCallsKt#takesBool(Z)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#takesBool(Z)I:0") (achates_tv_active% "active:spec.TvCallsKt#takesBool(Z)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#takesBool(Z)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvCallsKt#takesBool(Z)I" (achates_tv_active% "active:spec.TvCallsKt#takesBool(Z)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvCallsKt#takesBool(Z)I" (achates_tv_active% "active:spec.TvCallsKt#takesBool(Z)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvCallsKt#takesBool(Z)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvCallsKt#takesBool(Z)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#takesBool(Z)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#takesBool(Z)I:0") "spec.TvCallsKt#takesBool(Z)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#takesBool(Z)I:0") (achates_tv_active% "active:spec.TvCallsKt#takesBool(Z)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#takesBool(Z)I:0") "spec.TvCallsKt#takesBool(Z)I"

achates_tv_words _root_.Ir.doc "spec.TvCallsKt#takesBool(Z)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvCallsKt#takesByte(B)I"

achates_tv_active_leaf "active:spec.TvCallsKt#takesByte(B)I:0" ["spec.TvCallsKt#takesByte(B)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvCallsKt#takesByte(B)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvCallsKt#takesByte(B)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvCallsKt#takesByte(B)I:0") "spec.TvCallsKt#takesByte(B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvCallsKt#takesByte(B)I") (achates_tv_active% "active:spec.TvCallsKt#takesByte(B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#takesByte(B)I:0") (achates_tv_active% "active:spec.TvCallsKt#takesByte(B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#takesByte(B)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvCallsKt#takesByte(B)I" (achates_tv_active% "active:spec.TvCallsKt#takesByte(B)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvCallsKt#takesByte(B)I" (achates_tv_active% "active:spec.TvCallsKt#takesByte(B)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvCallsKt#takesByte(B)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvCallsKt#takesByte(B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#takesByte(B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#takesByte(B)I:0") "spec.TvCallsKt#takesByte(B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#takesByte(B)I:0") (achates_tv_active% "active:spec.TvCallsKt#takesByte(B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#takesByte(B)I:0") "spec.TvCallsKt#takesByte(B)I"

achates_tv_words _root_.Ir.doc "spec.TvCallsKt#takesByte(B)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvCallsKt#takesChar(C)I"

achates_tv_active_leaf "active:spec.TvCallsKt#takesChar(C)I:0" ["spec.TvCallsKt#takesChar(C)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvCallsKt#takesChar(C)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvCallsKt#takesChar(C)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvCallsKt#takesChar(C)I:0") "spec.TvCallsKt#takesChar(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvCallsKt#takesChar(C)I") (achates_tv_active% "active:spec.TvCallsKt#takesChar(C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#takesChar(C)I:0") (achates_tv_active% "active:spec.TvCallsKt#takesChar(C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#takesChar(C)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvCallsKt#takesChar(C)I" (achates_tv_active% "active:spec.TvCallsKt#takesChar(C)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvCallsKt#takesChar(C)I" (achates_tv_active% "active:spec.TvCallsKt#takesChar(C)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvCallsKt#takesChar(C)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvCallsKt#takesChar(C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#takesChar(C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#takesChar(C)I:0") "spec.TvCallsKt#takesChar(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#takesChar(C)I:0") (achates_tv_active% "active:spec.TvCallsKt#takesChar(C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#takesChar(C)I:0") "spec.TvCallsKt#takesChar(C)I"

achates_tv_words _root_.Ir.doc "spec.TvCallsKt#takesChar(C)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvCallsKt#thrower(I)I"

achates_tv_active_leaf "active:spec.TvCallsKt#thrower(I)I:0" ["spec.TvCallsKt#thrower(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvCallsKt#thrower(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvCallsKt#thrower(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvCallsKt#thrower(I)I:0") "spec.TvCallsKt#thrower(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvCallsKt#thrower(I)I") (achates_tv_active% "active:spec.TvCallsKt#thrower(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#thrower(I)I:0") (achates_tv_active% "active:spec.TvCallsKt#thrower(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#thrower(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvCallsKt#thrower(I)I" (achates_tv_active% "active:spec.TvCallsKt#thrower(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvCallsKt#thrower(I)I" (achates_tv_active% "active:spec.TvCallsKt#thrower(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvCallsKt#thrower(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvCallsKt#thrower(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#thrower(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#thrower(I)I:0") "spec.TvCallsKt#thrower(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#thrower(I)I:0") (achates_tv_active% "active:spec.TvCallsKt#thrower(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#thrower(I)I:0") "spec.TvCallsKt#thrower(I)I"

achates_tv_words _root_.Ir.doc "spec.TvCallsKt#thrower(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvCallsKt#twice(I)I"

achates_tv_active_leaf "active:spec.TvCallsKt#twice(I)I:0" ["spec.TvCallsKt#twice(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvCallsKt#twice(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvCallsKt#twice(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvCallsKt#twice(I)I:0") "spec.TvCallsKt#twice(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvCallsKt#twice(I)I") (achates_tv_active% "active:spec.TvCallsKt#twice(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#twice(I)I:0") (achates_tv_active% "active:spec.TvCallsKt#twice(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#twice(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvCallsKt#twice(I)I" (achates_tv_active% "active:spec.TvCallsKt#twice(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvCallsKt#twice(I)I" (achates_tv_active% "active:spec.TvCallsKt#twice(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvCallsKt#twice(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvCallsKt#twice(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#twice(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#twice(I)I:0") "spec.TvCallsKt#twice(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#twice(I)I:0") (achates_tv_active% "active:spec.TvCallsKt#twice(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#twice(I)I:0") "spec.TvCallsKt#twice(I)I"

achates_tv_words _root_.Ir.doc "spec.TvCallsKt#twice(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvCallsKt#viaFinal(Lspec/Fin;I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvCallsKt#viaFinal(Lspec/Fin;I)I" "spec.Fin#add(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvCallsKt#viaFinal(Lspec/Fin;I)I" "spec.TvCallsKt#viaFinal(Lspec/Fin;I)I" "spec.Fin#add(I)I"

achates_tv_active_leaf "active:spec.TvCallsKt#viaFinal(Lspec/Fin;I)I:0" ["spec.Fin#add(I)I", "spec.TvCallsKt#viaFinal(Lspec/Fin;I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvCallsKt#viaFinal(Lspec/Fin;I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvCallsKt#viaFinal(Lspec/Fin;I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.TvCallsKt#viaFinal(Lspec/Fin;I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.TvCallsKt#viaFinal(Lspec/Fin;I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvCallsKt#viaFinal(Lspec/Fin;I)I:0") "spec.Fin#add(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvCallsKt#viaFinal(Lspec/Fin;I)I:0") "spec.TvCallsKt#viaFinal(Lspec/Fin;I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Fin#add(I)I") (achates_tv_active% "active:spec.TvCallsKt#viaFinal(Lspec/Fin;I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvCallsKt#viaFinal(Lspec/Fin;I)I") (achates_tv_active% "active:spec.TvCallsKt#viaFinal(Lspec/Fin;I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#viaFinal(Lspec/Fin;I)I:0") (achates_tv_active% "active:spec.TvCallsKt#viaFinal(Lspec/Fin;I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#viaFinal(Lspec/Fin;I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvCallsKt#viaFinal(Lspec/Fin;I)I" (achates_tv_active% "active:spec.TvCallsKt#viaFinal(Lspec/Fin;I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvCallsKt#viaFinal(Lspec/Fin;I)I" (achates_tv_active% "active:spec.TvCallsKt#viaFinal(Lspec/Fin;I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvCallsKt#viaFinal(Lspec/Fin;I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvCallsKt#viaFinal(Lspec/Fin;I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvCallsKt#viaFinal(Lspec/Fin;I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#viaFinal(Lspec/Fin;I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#viaFinal(Lspec/Fin;I)I:0") "spec.Fin#add(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#viaFinal(Lspec/Fin;I)I:0") "spec.TvCallsKt#viaFinal(Lspec/Fin;I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#viaFinal(Lspec/Fin;I)I:0") (achates_tv_active% "active:spec.TvCallsKt#viaFinal(Lspec/Fin;I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#viaFinal(Lspec/Fin;I)I:0") "spec.TvCallsKt#viaFinal(Lspec/Fin;I)I"

achates_tv_words _root_.Ir.doc "spec.TvCallsKt#viaFinal(Lspec/Fin;I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I" "spec.Leaf#add(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I" "spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I" "spec.Leaf#add(I)I"

achates_tv_active_leaf "active:spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I:0" ["spec.Leaf#add(I)I", "spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I:0") "spec.Leaf#add(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I:0") "spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Leaf#add(I)I") (achates_tv_active% "active:spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I") (achates_tv_active% "active:spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I:0") (achates_tv_active% "active:spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I" (achates_tv_active% "active:spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I" (achates_tv_active% "active:spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I:0") "spec.Leaf#add(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I:0") "spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I:0") (achates_tv_active% "active:spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I:0") "spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I"

achates_tv_words _root_.Ir.doc "spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvCallsKt#viaStatic(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvCallsKt#viaStatic(I)I" "spec.TvCallsKt#twice(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvCallsKt#viaStatic(I)I" "spec.TvCallsKt#viaStatic(I)I" "spec.TvCallsKt#twice(I)I"

achates_tv_active_leaf "active:spec.TvCallsKt#viaStatic(I)I:0" ["spec.TvCallsKt#twice(I)I", "spec.TvCallsKt#viaStatic(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvCallsKt#viaStatic(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvCallsKt#viaStatic(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.TvCallsKt#viaStatic(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.TvCallsKt#viaStatic(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvCallsKt#viaStatic(I)I:0") "spec.TvCallsKt#twice(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvCallsKt#viaStatic(I)I:0") "spec.TvCallsKt#viaStatic(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvCallsKt#twice(I)I") (achates_tv_active% "active:spec.TvCallsKt#viaStatic(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvCallsKt#viaStatic(I)I") (achates_tv_active% "active:spec.TvCallsKt#viaStatic(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#viaStatic(I)I:0") (achates_tv_active% "active:spec.TvCallsKt#viaStatic(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#viaStatic(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvCallsKt#viaStatic(I)I" (achates_tv_active% "active:spec.TvCallsKt#viaStatic(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvCallsKt#viaStatic(I)I" (achates_tv_active% "active:spec.TvCallsKt#viaStatic(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvCallsKt#viaStatic(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvCallsKt#viaStatic(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvCallsKt#viaStatic(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#viaStatic(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#viaStatic(I)I:0") "spec.TvCallsKt#twice(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#viaStatic(I)I:0") "spec.TvCallsKt#viaStatic(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#viaStatic(I)I:0") (achates_tv_active% "active:spec.TvCallsKt#viaStatic(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#viaStatic(I)I:0") "spec.TvCallsKt#viaStatic(I)I"

achates_tv_words _root_.Ir.doc "spec.TvCallsKt#viaStatic(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvCallsKt#voidCall(Lspec/Fin;I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvCallsKt#voidCall(Lspec/Fin;I)I" "spec.Fin#set(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.TvCallsKt#voidCall(Lspec/Fin;I)I" "spec.TvCallsKt#voidCall(Lspec/Fin;I)I" "spec.Fin#set(I)V"

achates_tv_active_leaf "active:spec.TvCallsKt#voidCall(Lspec/Fin;I)I:0" ["spec.Fin#set(I)V", "spec.TvCallsKt#voidCall(Lspec/Fin;I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvCallsKt#voidCall(Lspec/Fin;I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvCallsKt#voidCall(Lspec/Fin;I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.TvCallsKt#voidCall(Lspec/Fin;I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.TvCallsKt#voidCall(Lspec/Fin;I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvCallsKt#voidCall(Lspec/Fin;I)I:0") "spec.Fin#set(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.TvCallsKt#voidCall(Lspec/Fin;I)I:0") "spec.TvCallsKt#voidCall(Lspec/Fin;I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Fin#set(I)V") (achates_tv_active% "active:spec.TvCallsKt#voidCall(Lspec/Fin;I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvCallsKt#voidCall(Lspec/Fin;I)I") (achates_tv_active% "active:spec.TvCallsKt#voidCall(Lspec/Fin;I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#voidCall(Lspec/Fin;I)I:0") (achates_tv_active% "active:spec.TvCallsKt#voidCall(Lspec/Fin;I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#voidCall(Lspec/Fin;I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvCallsKt#voidCall(Lspec/Fin;I)I" (achates_tv_active% "active:spec.TvCallsKt#voidCall(Lspec/Fin;I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvCallsKt#voidCall(Lspec/Fin;I)I" (achates_tv_active% "active:spec.TvCallsKt#voidCall(Lspec/Fin;I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvCallsKt#voidCall(Lspec/Fin;I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvCallsKt#voidCall(Lspec/Fin;I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvCallsKt#voidCall(Lspec/Fin;I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#voidCall(Lspec/Fin;I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#voidCall(Lspec/Fin;I)I:0") "spec.Fin#set(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#voidCall(Lspec/Fin;I)I:0") "spec.TvCallsKt#voidCall(Lspec/Fin;I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#voidCall(Lspec/Fin;I)I:0") (achates_tv_active% "active:spec.TvCallsKt#voidCall(Lspec/Fin;I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#voidCall(Lspec/Fin;I)I:0") "spec.TvCallsKt#voidCall(Lspec/Fin;I)I"

achates_tv_words _root_.Ir.doc "spec.TvCallsKt#voidCall(Lspec/Fin;I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvCallsKt#wide(JI)J"

achates_tv_active_leaf "active:spec.TvCallsKt#wide(JI)J:0" ["spec.TvCallsKt#wide(JI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.TvCallsKt#wide(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvCallsKt#wide(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvCallsKt#wide(JI)J:0") "spec.TvCallsKt#wide(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvCallsKt#wide(JI)J") (achates_tv_active% "active:spec.TvCallsKt#wide(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#wide(JI)J:0") (achates_tv_active% "active:spec.TvCallsKt#wide(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#wide(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvCallsKt#wide(JI)J" (achates_tv_active% "active:spec.TvCallsKt#wide(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvCallsKt#wide(JI)J" (achates_tv_active% "active:spec.TvCallsKt#wide(JI)J:0")

achates_tv_reads _root_.Ir.doc "spec.TvCallsKt#wide(JI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.TvCallsKt#wide(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#wide(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#wide(JI)J:0") "spec.TvCallsKt#wide(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#wide(JI)J:0") (achates_tv_active% "active:spec.TvCallsKt#wide(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvCallsKt#wide(JI)J:0") "spec.TvCallsKt#wide(JI)J"

achates_tv_words _root_.Ir.doc "spec.TvCallsKt#wide(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.IllegalArgumentException"

achates_tv_class_position _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_class_chain _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_class_last _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_tree_root _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_class_fields _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "spec.Fin"

achates_tv_subclass_index _root_.Ir.doc "spec.Fin"

achates_tv_class_node_index _root_.Ir.doc "spec.Fin"

achates_tv_class_last _root_.Ir.doc "spec.Fin"

achates_tv_tree_root _root_.Ir.doc "spec.Fin"

achates_tv_class_fields _root_.Ir.doc "spec.Fin"

achates_tv_class_names _root_.Ir.doc "spec.Fin"

achates_tv_class_chain _root_.Ir.doc "spec.Leaf"

achates_tv_subclass_index _root_.Ir.doc "spec.Leaf"

achates_tv_class_node_index _root_.Ir.doc "spec.Leaf"

achates_tv_class_last _root_.Ir.doc "spec.Leaf"

achates_tv_tree_root _root_.Ir.doc "spec.Leaf"

achates_tv_class_fields _root_.Ir.doc "spec.Leaf"

achates_tv_class_names _root_.Ir.doc "spec.Leaf"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Fin"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Leaf"

achates_tv_variant_selected _root_.Ir.doc "spec.Fin"

achates_tv_variant_selected _root_.Ir.doc "spec.Leaf"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "java.lang.IllegalArgumentException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "java.lang.IllegalArgumentException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Fin"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Fin"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Leaf"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Leaf"

achates_tv_value_fields _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "spec.Fin"

achates_tv_value_fields _root_.Ir.doc "spec.Leaf"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Fin"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Leaf"

achates_tv_exception _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.Fin#<init>(I)V" _root_.spec.Fin.new

achates_tv_scalar_entry _root_.Ir.doc "spec.Fin#add(I)I" _root_.spec.Fin.add

achates_tv_scalar_entry _root_.Ir.doc "spec.Fin#set(I)V" _root_.spec.Fin.set

achates_tv_scalar_entry _root_.Ir.doc "spec.Leaf#<init>(I)V" _root_.spec.Leaf.new

achates_tv_scalar_entry _root_.Ir.doc "spec.Leaf#add(I)I" _root_.spec.Leaf.add

achates_tv_scalar_entry _root_.Ir.doc "spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I" _root_.spec.TvCallsKt.argsInOrder

achates_tv_scalar_entry _root_.Ir.doc "spec.TvCallsKt#callThrows(I)I" _root_.spec.TvCallsKt.callThrows

achates_tv_scalar_entry _root_.Ir.doc "spec.TvCallsKt#callWide(I)J" _root_.spec.TvCallsKt.callWide

achates_tv_scalar_entry _root_.Ir.doc "spec.TvCallsKt#dropped(I)V" _root_.spec.TvCallsKt.dropped

achates_tv_scalar_entry _root_.Ir.doc "spec.TvCallsKt#narrowArgs(I)I" _root_.spec.TvCallsKt.narrowArgs

achates_tv_scalar_entry _root_.Ir.doc "spec.TvCallsKt#nested(I)I" _root_.spec.TvCallsKt.nested

achates_tv_scalar_entry _root_.Ir.doc "spec.TvCallsKt#newFinal(I)I" _root_.spec.TvCallsKt.newFinal

achates_tv_scalar_entry _root_.Ir.doc "spec.TvCallsKt#newLeaf(I)I" _root_.spec.TvCallsKt.newLeaf

achates_tv_scalar_entry _root_.Ir.doc "spec.TvCallsKt#pair(II)I" _root_.spec.TvCallsKt.pair

achates_tv_scalar_entry _root_.Ir.doc "spec.TvCallsKt#takesBool(Z)I" _root_.spec.TvCallsKt.takesBool

achates_tv_scalar_entry _root_.Ir.doc "spec.TvCallsKt#takesByte(B)I" _root_.spec.TvCallsKt.takesByte

achates_tv_scalar_entry _root_.Ir.doc "spec.TvCallsKt#takesChar(C)I" _root_.spec.TvCallsKt.takesChar

achates_tv_scalar_entry _root_.Ir.doc "spec.TvCallsKt#thrower(I)I" _root_.spec.TvCallsKt.thrower

achates_tv_scalar_entry _root_.Ir.doc "spec.TvCallsKt#twice(I)I" _root_.spec.TvCallsKt.twice

achates_tv_scalar_entry _root_.Ir.doc "spec.TvCallsKt#viaFinal(Lspec/Fin;I)I" _root_.spec.TvCallsKt.viaFinal

achates_tv_scalar_entry _root_.Ir.doc "spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I" _root_.spec.TvCallsKt.viaLeaf

achates_tv_scalar_entry _root_.Ir.doc "spec.TvCallsKt#viaStatic(I)I" _root_.spec.TvCallsKt.viaStatic

achates_tv_scalar_entry _root_.Ir.doc "spec.TvCallsKt#voidCall(Lspec/Fin;I)I" _root_.spec.TvCallsKt.voidCall

achates_tv_scalar_entry _root_.Ir.doc "spec.TvCallsKt#wide(JI)J" _root_.spec.TvCallsKt.wide

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Fin#<init>(I)V" _root_.spec.Fin.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Fin#<init>(I)V" _root_.spec.Fin.new _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Fin#<init>(I)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem spec.Fin.new.tv : _root_.Sem.tv _root_.Ir.doc "spec.Fin#<init>(I)V" _root_.spec.Fin.new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Fin#add(I)I" _root_.spec.Fin.add _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Fin#add(I)I" _root_.spec.Fin.add _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Fin#add(I)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.Fin.add.tv : _root_.Sem.tv _root_.Ir.doc "spec.Fin#add(I)I" _root_.spec.Fin.add [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Fin#set(I)V" _root_.spec.Fin.set _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Fin#set(I)V" _root_.spec.Fin.set _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Fin#set(I)V"
-- tv-kinds: expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.Fin.set.tv : _root_.Sem.tv _root_.Ir.doc "spec.Fin#set(I)V" _root_.spec.Fin.set [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Leaf#<init>(I)V" _root_.spec.Leaf.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Leaf#<init>(I)V" _root_.spec.Leaf.new _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Leaf#<init>(I)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem spec.Leaf.new.tv : _root_.Sem.tv _root_.Ir.doc "spec.Leaf#<init>(I)V" _root_.spec.Leaf.new [] [.clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Leaf#add(I)I" _root_.spec.Leaf.add _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Leaf#add(I)I" _root_.spec.Leaf.add _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Leaf#add(I)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.Leaf.add.tv : _root_.Sem.tv _root_.Ir.doc "spec.Leaf#add(I)I" _root_.spec.Leaf.add [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvCallsKt#pair(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvCallsKt.pair.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvCallsKt#pair(II)I" _root_.spec.TvCallsKt.pair [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I" _root_.spec.TvCallsKt.argsInOrder _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I" _root_.spec.TvCallsKt.argsInOrder _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I"
-- tv-kinds: call.exact,call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.TvCallsKt.argsInOrder.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvCallsKt#argsInOrder(Lspec/Fin;I)I" _root_.spec.TvCallsKt.argsInOrder [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvCallsKt#thrower(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpge,place.local,stmt.if,stmt.return,stmt.throw,type.I
-- tv-covered: yes
theorem spec.TvCallsKt.thrower.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvCallsKt#thrower(I)I" _root_.spec.TvCallsKt.thrower [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvCallsKt#callThrows(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvCallsKt.callThrows.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvCallsKt#callThrows(I)I" _root_.spec.TvCallsKt.callThrows [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvCallsKt#wide(JI)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.ladd,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.TvCallsKt.wide.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvCallsKt#wide(JI)J" _root_.spec.TvCallsKt.wide [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvCallsKt#callWide(I)J"
-- tv-kinds: call.static,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.ladd,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.TvCallsKt.callWide.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvCallsKt#callWide(I)J" _root_.spec.TvCallsKt.callWide [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvCallsKt#dropped(I)V"
-- tv-kinds: call.static,expr.load,place.local,stmt.call,stmt.return,type.I,type.V
-- tv-covered: yes
theorem spec.TvCallsKt.dropped.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvCallsKt#dropped(I)V" _root_.spec.TvCallsKt.dropped [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvCallsKt#takesBool(Z)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.TvCallsKt.takesBool.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvCallsKt#takesBool(Z)I" _root_.spec.TvCallsKt.takesBool [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvCallsKt#takesByte(B)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.isub,op.ofByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.TvCallsKt.takesByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvCallsKt#takesByte(B)I" _root_.spec.TvCallsKt.takesByte [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvCallsKt#takesChar(C)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.ofChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem spec.TvCallsKt.takesChar.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvCallsKt#takesChar(C)I" _root_.spec.TvCallsKt.takesChar [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvCallsKt#narrowArgs(I)I"
-- tv-kinds: call.static,cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.i2c,op.iadd,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvCallsKt.narrowArgs.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvCallsKt#narrowArgs(I)I" _root_.spec.TvCallsKt.narrowArgs [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvCallsKt#twice(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvCallsKt.twice.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvCallsKt#twice(I)I" _root_.spec.TvCallsKt.twice [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvCallsKt#nested(I)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvCallsKt.nested.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvCallsKt#nested(I)I" _root_.spec.TvCallsKt.nested [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvCallsKt#newFinal(I)I" _root_.spec.TvCallsKt.newFinal _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvCallsKt#newFinal(I)I" _root_.spec.TvCallsKt.newFinal _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvCallsKt#newFinal(I)I"
-- tv-kinds: call.exact,expr.const,expr.load,expr.new,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.TvCallsKt.newFinal.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvCallsKt#newFinal(I)I" _root_.spec.TvCallsKt.newFinal [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvCallsKt#newLeaf(I)I" _root_.spec.TvCallsKt.newLeaf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvCallsKt#newLeaf(I)I" _root_.spec.TvCallsKt.newLeaf _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvCallsKt#newLeaf(I)I"
-- tv-kinds: call.cha,call.exact,expr.const,expr.load,expr.new,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.TvCallsKt.newLeaf.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvCallsKt#newLeaf(I)I" _root_.spec.TvCallsKt.newLeaf [] [.clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvCallsKt#viaFinal(Lspec/Fin;I)I" _root_.spec.TvCallsKt.viaFinal _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvCallsKt#viaFinal(Lspec/Fin;I)I" _root_.spec.TvCallsKt.viaFinal _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvCallsKt#viaFinal(Lspec/Fin;I)I"
-- tv-kinds: call.exact,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.TvCallsKt.viaFinal.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvCallsKt#viaFinal(Lspec/Fin;I)I" _root_.spec.TvCallsKt.viaFinal [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I" _root_.spec.TvCallsKt.viaLeaf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I" _root_.spec.TvCallsKt.viaLeaf _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I"
-- tv-kinds: call.cha,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.TvCallsKt.viaLeaf.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvCallsKt#viaLeaf(Lspec/Leaf;I)I" _root_.spec.TvCallsKt.viaLeaf [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvCallsKt#viaStatic(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvCallsKt.viaStatic.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvCallsKt#viaStatic(I)I" _root_.spec.TvCallsKt.viaStatic [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvCallsKt#voidCall(Lspec/Fin;I)I" _root_.spec.TvCallsKt.voidCall _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvCallsKt#voidCall(Lspec/Fin;I)I" _root_.spec.TvCallsKt.voidCall _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvCallsKt#voidCall(Lspec/Fin;I)I"
-- tv-kinds: call.exact,expr.load,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls,written-parameter
-- tv-covered: yes
theorem spec.TvCallsKt.voidCall.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvCallsKt#voidCall(Lspec/Fin;I)I" _root_.spec.TvCallsKt.voidCall [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
