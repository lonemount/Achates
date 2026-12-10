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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrBooleanKt#andAll([Z)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrBooleanKt#count([Z)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrBooleanKt#flip([ZI)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrBooleanKt#fresh(I)[Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrBooleanKt#load([ZI)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrBooleanKt#set([ZI)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrBooleanKt#store([ZIZ)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrBooleanKt#xorIn([ZIZ)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrBooleanKt#andAll([Z)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrBooleanKt#count([Z)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrBooleanKt#flip([ZI)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrBooleanKt#fresh(I)[Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrBooleanKt#load([ZI)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrBooleanKt#set([ZI)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrBooleanKt#store([ZIZ)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrBooleanKt#xorIn([ZIZ)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrBooleanKt#andAll([Z)Z"

achates_tv_active_leaf "active:spec.ArrBooleanKt#andAll([Z)Z:0" ["spec.ArrBooleanKt#andAll([Z)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrBooleanKt#andAll([Z)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrBooleanKt#andAll([Z)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrBooleanKt#andAll([Z)Z:0") "spec.ArrBooleanKt#andAll([Z)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrBooleanKt#andAll([Z)Z") (achates_tv_active% "active:spec.ArrBooleanKt#andAll([Z)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#andAll([Z)Z:0") (achates_tv_active% "active:spec.ArrBooleanKt#andAll([Z)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#andAll([Z)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrBooleanKt#andAll([Z)Z" (achates_tv_active% "active:spec.ArrBooleanKt#andAll([Z)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrBooleanKt#andAll([Z)Z" (achates_tv_active% "active:spec.ArrBooleanKt#andAll([Z)Z:0")

achates_tv_reads _root_.Ir.doc "spec.ArrBooleanKt#andAll([Z)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrBooleanKt#andAll([Z)Z"

achates_tv_route_record _root_.Ir.doc "spec.ArrBooleanKt#andAll([Z)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#andAll([Z)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#andAll([Z)Z:0") "spec.ArrBooleanKt#andAll([Z)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#andAll([Z)Z:0") (achates_tv_active% "active:spec.ArrBooleanKt#andAll([Z)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#andAll([Z)Z:0") "spec.ArrBooleanKt#andAll([Z)Z"

achates_tv_words _root_.Ir.doc "spec.ArrBooleanKt#andAll([Z)Z"

achates_tv_activation_root _root_.Ir.doc "spec.ArrBooleanKt#count([Z)I"

achates_tv_active_leaf "active:spec.ArrBooleanKt#count([Z)I:0" ["spec.ArrBooleanKt#count([Z)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrBooleanKt#count([Z)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrBooleanKt#count([Z)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrBooleanKt#count([Z)I:0") "spec.ArrBooleanKt#count([Z)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrBooleanKt#count([Z)I") (achates_tv_active% "active:spec.ArrBooleanKt#count([Z)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#count([Z)I:0") (achates_tv_active% "active:spec.ArrBooleanKt#count([Z)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#count([Z)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrBooleanKt#count([Z)I" (achates_tv_active% "active:spec.ArrBooleanKt#count([Z)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrBooleanKt#count([Z)I" (achates_tv_active% "active:spec.ArrBooleanKt#count([Z)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrBooleanKt#count([Z)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrBooleanKt#count([Z)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrBooleanKt#count([Z)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#count([Z)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#count([Z)I:0") "spec.ArrBooleanKt#count([Z)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#count([Z)I:0") (achates_tv_active% "active:spec.ArrBooleanKt#count([Z)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#count([Z)I:0") "spec.ArrBooleanKt#count([Z)I"

achates_tv_words _root_.Ir.doc "spec.ArrBooleanKt#count([Z)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrBooleanKt#flip([ZI)V"

achates_tv_active_leaf "active:spec.ArrBooleanKt#flip([ZI)V:0" ["spec.ArrBooleanKt#flip([ZI)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrBooleanKt#flip([ZI)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrBooleanKt#flip([ZI)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrBooleanKt#flip([ZI)V:0") "spec.ArrBooleanKt#flip([ZI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrBooleanKt#flip([ZI)V") (achates_tv_active% "active:spec.ArrBooleanKt#flip([ZI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#flip([ZI)V:0") (achates_tv_active% "active:spec.ArrBooleanKt#flip([ZI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#flip([ZI)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrBooleanKt#flip([ZI)V" (achates_tv_active% "active:spec.ArrBooleanKt#flip([ZI)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrBooleanKt#flip([ZI)V" (achates_tv_active% "active:spec.ArrBooleanKt#flip([ZI)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrBooleanKt#flip([ZI)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrBooleanKt#flip([ZI)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrBooleanKt#flip([ZI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#flip([ZI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#flip([ZI)V:0") "spec.ArrBooleanKt#flip([ZI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#flip([ZI)V:0") (achates_tv_active% "active:spec.ArrBooleanKt#flip([ZI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#flip([ZI)V:0") "spec.ArrBooleanKt#flip([ZI)V"

achates_tv_words _root_.Ir.doc "spec.ArrBooleanKt#flip([ZI)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrBooleanKt#fresh(I)[Z"

achates_tv_active_leaf "active:spec.ArrBooleanKt#fresh(I)[Z:0" ["spec.ArrBooleanKt#fresh(I)[Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrBooleanKt#fresh(I)[Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrBooleanKt#fresh(I)[Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrBooleanKt#fresh(I)[Z:0") "spec.ArrBooleanKt#fresh(I)[Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrBooleanKt#fresh(I)[Z") (achates_tv_active% "active:spec.ArrBooleanKt#fresh(I)[Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#fresh(I)[Z:0") (achates_tv_active% "active:spec.ArrBooleanKt#fresh(I)[Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#fresh(I)[Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrBooleanKt#fresh(I)[Z" (achates_tv_active% "active:spec.ArrBooleanKt#fresh(I)[Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrBooleanKt#fresh(I)[Z" (achates_tv_active% "active:spec.ArrBooleanKt#fresh(I)[Z:0")

achates_tv_reads _root_.Ir.doc "spec.ArrBooleanKt#fresh(I)[Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrBooleanKt#fresh(I)[Z"

achates_tv_route_record _root_.Ir.doc "spec.ArrBooleanKt#fresh(I)[Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#fresh(I)[Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#fresh(I)[Z:0") "spec.ArrBooleanKt#fresh(I)[Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#fresh(I)[Z:0") (achates_tv_active% "active:spec.ArrBooleanKt#fresh(I)[Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#fresh(I)[Z:0") "spec.ArrBooleanKt#fresh(I)[Z"

achates_tv_words _root_.Ir.doc "spec.ArrBooleanKt#fresh(I)[Z"

achates_tv_activation_root _root_.Ir.doc "spec.ArrBooleanKt#load([ZI)Z"

achates_tv_active_leaf "active:spec.ArrBooleanKt#load([ZI)Z:0" ["spec.ArrBooleanKt#load([ZI)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrBooleanKt#load([ZI)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrBooleanKt#load([ZI)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrBooleanKt#load([ZI)Z:0") "spec.ArrBooleanKt#load([ZI)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrBooleanKt#load([ZI)Z") (achates_tv_active% "active:spec.ArrBooleanKt#load([ZI)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#load([ZI)Z:0") (achates_tv_active% "active:spec.ArrBooleanKt#load([ZI)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#load([ZI)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrBooleanKt#load([ZI)Z" (achates_tv_active% "active:spec.ArrBooleanKt#load([ZI)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrBooleanKt#load([ZI)Z" (achates_tv_active% "active:spec.ArrBooleanKt#load([ZI)Z:0")

achates_tv_reads _root_.Ir.doc "spec.ArrBooleanKt#load([ZI)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrBooleanKt#load([ZI)Z"

achates_tv_route_record _root_.Ir.doc "spec.ArrBooleanKt#load([ZI)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#load([ZI)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#load([ZI)Z:0") "spec.ArrBooleanKt#load([ZI)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#load([ZI)Z:0") (achates_tv_active% "active:spec.ArrBooleanKt#load([ZI)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#load([ZI)Z:0") "spec.ArrBooleanKt#load([ZI)Z"

achates_tv_words _root_.Ir.doc "spec.ArrBooleanKt#load([ZI)Z"

achates_tv_activation_root _root_.Ir.doc "spec.ArrBooleanKt#set([ZI)V"

achates_tv_active_leaf "active:spec.ArrBooleanKt#set([ZI)V:0" ["spec.ArrBooleanKt#set([ZI)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrBooleanKt#set([ZI)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrBooleanKt#set([ZI)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrBooleanKt#set([ZI)V:0") "spec.ArrBooleanKt#set([ZI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrBooleanKt#set([ZI)V") (achates_tv_active% "active:spec.ArrBooleanKt#set([ZI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#set([ZI)V:0") (achates_tv_active% "active:spec.ArrBooleanKt#set([ZI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#set([ZI)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrBooleanKt#set([ZI)V" (achates_tv_active% "active:spec.ArrBooleanKt#set([ZI)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrBooleanKt#set([ZI)V" (achates_tv_active% "active:spec.ArrBooleanKt#set([ZI)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrBooleanKt#set([ZI)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrBooleanKt#set([ZI)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrBooleanKt#set([ZI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#set([ZI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#set([ZI)V:0") "spec.ArrBooleanKt#set([ZI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#set([ZI)V:0") (achates_tv_active% "active:spec.ArrBooleanKt#set([ZI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#set([ZI)V:0") "spec.ArrBooleanKt#set([ZI)V"

achates_tv_words _root_.Ir.doc "spec.ArrBooleanKt#set([ZI)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrBooleanKt#store([ZIZ)V"

achates_tv_active_leaf "active:spec.ArrBooleanKt#store([ZIZ)V:0" ["spec.ArrBooleanKt#store([ZIZ)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrBooleanKt#store([ZIZ)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrBooleanKt#store([ZIZ)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrBooleanKt#store([ZIZ)V:0") "spec.ArrBooleanKt#store([ZIZ)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrBooleanKt#store([ZIZ)V") (achates_tv_active% "active:spec.ArrBooleanKt#store([ZIZ)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#store([ZIZ)V:0") (achates_tv_active% "active:spec.ArrBooleanKt#store([ZIZ)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#store([ZIZ)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrBooleanKt#store([ZIZ)V" (achates_tv_active% "active:spec.ArrBooleanKt#store([ZIZ)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrBooleanKt#store([ZIZ)V" (achates_tv_active% "active:spec.ArrBooleanKt#store([ZIZ)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrBooleanKt#store([ZIZ)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrBooleanKt#store([ZIZ)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrBooleanKt#store([ZIZ)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#store([ZIZ)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#store([ZIZ)V:0") "spec.ArrBooleanKt#store([ZIZ)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#store([ZIZ)V:0") (achates_tv_active% "active:spec.ArrBooleanKt#store([ZIZ)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#store([ZIZ)V:0") "spec.ArrBooleanKt#store([ZIZ)V"

achates_tv_words _root_.Ir.doc "spec.ArrBooleanKt#store([ZIZ)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrBooleanKt#xorIn([ZIZ)V"

achates_tv_active_leaf "active:spec.ArrBooleanKt#xorIn([ZIZ)V:0" ["spec.ArrBooleanKt#xorIn([ZIZ)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrBooleanKt#xorIn([ZIZ)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrBooleanKt#xorIn([ZIZ)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrBooleanKt#xorIn([ZIZ)V:0") "spec.ArrBooleanKt#xorIn([ZIZ)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrBooleanKt#xorIn([ZIZ)V") (achates_tv_active% "active:spec.ArrBooleanKt#xorIn([ZIZ)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#xorIn([ZIZ)V:0") (achates_tv_active% "active:spec.ArrBooleanKt#xorIn([ZIZ)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#xorIn([ZIZ)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrBooleanKt#xorIn([ZIZ)V" (achates_tv_active% "active:spec.ArrBooleanKt#xorIn([ZIZ)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrBooleanKt#xorIn([ZIZ)V" (achates_tv_active% "active:spec.ArrBooleanKt#xorIn([ZIZ)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrBooleanKt#xorIn([ZIZ)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrBooleanKt#xorIn([ZIZ)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrBooleanKt#xorIn([ZIZ)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#xorIn([ZIZ)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#xorIn([ZIZ)V:0") "spec.ArrBooleanKt#xorIn([ZIZ)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#xorIn([ZIZ)V:0") (achates_tv_active% "active:spec.ArrBooleanKt#xorIn([ZIZ)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrBooleanKt#xorIn([ZIZ)V:0") "spec.ArrBooleanKt#xorIn([ZIZ)V"

achates_tv_words _root_.Ir.doc "spec.ArrBooleanKt#xorIn([ZIZ)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.count.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.count.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.count.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.count.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.count.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.count.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.count.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.count.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.count.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.count.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.count.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.count.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.count.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.count.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.count.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.count.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.count.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.count.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.count.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.count.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.fresh.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.fresh.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.fresh.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.fresh.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.fresh.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.fresh.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.fresh.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.fresh.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.fresh.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.fresh.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.fresh.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.fresh.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.fresh.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.fresh.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.fresh.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.fresh.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.fresh.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.fresh.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.fresh.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.fresh.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.andAll.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ArrBooleanKt.andAll.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrBooleanKt.andAll.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrBooleanKt#andAll([Z)Z" _root_.spec.ArrBooleanKt.andAll

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrBooleanKt#count([Z)I" _root_.spec.ArrBooleanKt.count

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrBooleanKt#flip([ZI)V" _root_.spec.ArrBooleanKt.flip

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrBooleanKt#fresh(I)[Z" _root_.spec.ArrBooleanKt.fresh

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrBooleanKt#load([ZI)Z" _root_.spec.ArrBooleanKt.load

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrBooleanKt#set([ZI)V" _root_.spec.ArrBooleanKt.set

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrBooleanKt#store([ZIZ)V" _root_.spec.ArrBooleanKt.store

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrBooleanKt#xorIn([ZIZ)V" _root_.spec.ArrBooleanKt.xorIn

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrBooleanKt#andAll([Z)Z" _root_.spec.ArrBooleanKt.andAll _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrBooleanKt#andAll([Z)Z" _root_.spec.ArrBooleanKt.andAll _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrBooleanKt#andAll([Z)Z"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.iand,op.icmpge,op.toBool,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem spec.ArrBooleanKt.andAll.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrBooleanKt#andAll([Z)Z" _root_.spec.ArrBooleanKt.andAll [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrBooleanKt#count([Z)I" _root_.spec.ArrBooleanKt.count _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrBooleanKt#count([Z)I" _root_.spec.ArrBooleanKt.count _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrBooleanKt#count([Z)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpne,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem spec.ArrBooleanKt.count.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrBooleanKt#count([Z)I" _root_.spec.ArrBooleanKt.count [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrBooleanKt#flip([ZI)V" _root_.spec.ArrBooleanKt.flip _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrBooleanKt#flip([ZI)V" _root_.spec.ArrBooleanKt.flip _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrBooleanKt#flip([ZI)V"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpne,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrBooleanKt.flip.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrBooleanKt#flip([ZI)V" _root_.spec.ArrBooleanKt.flip [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrBooleanKt#fresh(I)[Z" _root_.spec.ArrBooleanKt.fresh _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrBooleanKt#fresh(I)[Z" _root_.spec.ArrBooleanKt.fresh _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrBooleanKt#fresh(I)[Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.iand,op.icmpge,op.icmpne,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.Z,type.arr
-- tv-covered: yes
theorem spec.ArrBooleanKt.fresh.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrBooleanKt#fresh(I)[Z" _root_.spec.ArrBooleanKt.fresh [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrBooleanKt#load([ZI)Z" _root_.spec.ArrBooleanKt.load _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrBooleanKt#load([ZI)Z" _root_.spec.ArrBooleanKt.load _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrBooleanKt#load([ZI)Z"
-- tv-kinds: expr.conv,expr.load,op.toBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem spec.ArrBooleanKt.load.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrBooleanKt#load([ZI)Z" _root_.spec.ArrBooleanKt.load [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrBooleanKt#set([ZI)V" _root_.spec.ArrBooleanKt.set _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrBooleanKt#set([ZI)V" _root_.spec.ArrBooleanKt.set _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrBooleanKt#set([ZI)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrBooleanKt.set.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrBooleanKt#set([ZI)V" _root_.spec.ArrBooleanKt.set [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrBooleanKt#store([ZIZ)V" _root_.spec.ArrBooleanKt.store _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrBooleanKt#store([ZIZ)V" _root_.spec.ArrBooleanKt.store _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrBooleanKt#store([ZIZ)V"
-- tv-kinds: expr.conv,expr.load,op.ofBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrBooleanKt.store.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrBooleanKt#store([ZIZ)V" _root_.spec.ArrBooleanKt.store [0] [(.nonnull 0), (.unshared 0), (.inRange 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrBooleanKt#xorIn([ZIZ)V" _root_.spec.ArrBooleanKt.xorIn _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrBooleanKt#xorIn([ZIZ)V" _root_.spec.ArrBooleanKt.xorIn _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrBooleanKt#xorIn([ZIZ)V"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.ixor,op.ofBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrBooleanKt.xorIn.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrBooleanKt#xorIn([ZIZ)V" _root_.spec.ArrBooleanKt.xorIn [0] [(.nonnull 0), (.unshared 0), (.inRange 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
