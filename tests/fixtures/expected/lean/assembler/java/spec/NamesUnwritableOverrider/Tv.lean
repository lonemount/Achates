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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 1

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesUnwritableOverrider#viaClass(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesUnwritableOverrider#viaOther(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.UoSq#<init>(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.UoSq#area()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.UoSq2#<init>(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.UoSq2#area()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.UoSq3#<init>(I)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.UoSq"

achates_tv_class_position _root_.Ir.doc "spec.UoSq"

achates_tv_word_vertex _root_.Ir.doc "spec.UoSq"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.UoSq2"

achates_tv_class_position _root_.Ir.doc "spec.UoSq2"

achates_tv_word_vertex _root_.Ir.doc "spec.UoSq2"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.UoSq3"

achates_tv_class_position _root_.Ir.doc "spec.UoSq3"

achates_tv_word_vertex _root_.Ir.doc "spec.UoSq3"

achates_tv_word_class_closed _root_.Ir.doc "spec.UoSq"

achates_tv_word_class_closed _root_.Ir.doc "spec.UoSq2"

achates_tv_word_class_closed _root_.Ir.doc "spec.UoSq3"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesUnwritableOverrider#viaClass(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesUnwritableOverrider#viaOther(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.UoSq#<init>(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.UoSq#area()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.UoSq2#<init>(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.UoSq2#area()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.UoSq3#<init>(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.NamesUnwritableOverrider#viaClass(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesUnwritableOverrider#viaClass(I)I" "spec.UoSq#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesUnwritableOverrider#viaClass(I)I" "spec.NamesUnwritableOverrider#viaClass(I)I" "spec.UoSq#<init>(I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesUnwritableOverrider#viaClass(I)I" "spec.UoSq#area()I"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesUnwritableOverrider#viaClass(I)I" "spec.NamesUnwritableOverrider#viaClass(I)I" "spec.UoSq#area()I"

achates_tv_active_leaf "active:spec.NamesUnwritableOverrider#viaClass(I)I:0" ["spec.NamesUnwritableOverrider#viaClass(I)I", "spec.UoSq#<init>(I)V", "spec.UoSq#area()I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaClass(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaClass(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaClass(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaClass(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaClass(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaClass(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaClass(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaClass(I)I:0") "spec.NamesUnwritableOverrider#viaClass(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaClass(I)I:0") "spec.UoSq#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaClass(I)I:0") "spec.UoSq#area()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesUnwritableOverrider#viaClass(I)I") (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaClass(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.UoSq#<init>(I)V") (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaClass(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.UoSq#area()I") (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaClass(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaClass(I)I:0") (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaClass(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaClass(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesUnwritableOverrider#viaClass(I)I" (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaClass(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesUnwritableOverrider#viaClass(I)I" (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaClass(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesUnwritableOverrider#viaClass(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesUnwritableOverrider#viaClass(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesUnwritableOverrider#viaClass(I)I"

achates_tv_route_record _root_.Ir.doc "spec.UoSq#<init>(I)V"

achates_tv_route_record _root_.Ir.doc "spec.UoSq#area()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaClass(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaClass(I)I:0") "spec.NamesUnwritableOverrider#viaClass(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaClass(I)I:0") "spec.UoSq#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaClass(I)I:0") "spec.UoSq#area()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaClass(I)I:0") (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaClass(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaClass(I)I:0") "spec.NamesUnwritableOverrider#viaClass(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesUnwritableOverrider#viaClass(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesUnwritableOverrider#viaOther(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesUnwritableOverrider#viaOther(I)I" "spec.UoSq2#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesUnwritableOverrider#viaOther(I)I" "spec.NamesUnwritableOverrider#viaOther(I)I" "spec.UoSq2#<init>(I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesUnwritableOverrider#viaOther(I)I" "spec.UoSq2#area()I"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesUnwritableOverrider#viaOther(I)I" "spec.NamesUnwritableOverrider#viaOther(I)I" "spec.UoSq2#area()I"

achates_tv_active_leaf "active:spec.NamesUnwritableOverrider#viaOther(I)I:0" ["spec.NamesUnwritableOverrider#viaOther(I)I", "spec.UoSq2#<init>(I)V", "spec.UoSq2#area()I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaOther(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaOther(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaOther(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaOther(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaOther(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaOther(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaOther(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaOther(I)I:0") "spec.NamesUnwritableOverrider#viaOther(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaOther(I)I:0") "spec.UoSq2#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaOther(I)I:0") "spec.UoSq2#area()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesUnwritableOverrider#viaOther(I)I") (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaOther(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.UoSq2#<init>(I)V") (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaOther(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.UoSq2#area()I") (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaOther(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaOther(I)I:0") (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaOther(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaOther(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesUnwritableOverrider#viaOther(I)I" (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaOther(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesUnwritableOverrider#viaOther(I)I" (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaOther(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesUnwritableOverrider#viaOther(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesUnwritableOverrider#viaOther(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesUnwritableOverrider#viaOther(I)I"

achates_tv_route_record _root_.Ir.doc "spec.UoSq2#<init>(I)V"

achates_tv_route_record _root_.Ir.doc "spec.UoSq2#area()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaOther(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaOther(I)I:0") "spec.NamesUnwritableOverrider#viaOther(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaOther(I)I:0") "spec.UoSq2#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaOther(I)I:0") "spec.UoSq2#area()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaOther(I)I:0") (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaOther(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnwritableOverrider#viaOther(I)I:0") "spec.NamesUnwritableOverrider#viaOther(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesUnwritableOverrider#viaOther(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.UoSq#<init>(I)V"

achates_tv_active_leaf "active:spec.UoSq#<init>(I)V:0" ["spec.UoSq#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.UoSq#<init>(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.UoSq#<init>(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.UoSq#<init>(I)V:0") "spec.UoSq#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.UoSq#<init>(I)V") (achates_tv_active% "active:spec.UoSq#<init>(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.UoSq#<init>(I)V:0") (achates_tv_active% "active:spec.UoSq#<init>(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.UoSq#<init>(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.UoSq#<init>(I)V" (achates_tv_active% "active:spec.UoSq#<init>(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.UoSq#<init>(I)V" (achates_tv_active% "active:spec.UoSq#<init>(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.UoSq#<init>(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.UoSq#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.UoSq#<init>(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.UoSq#<init>(I)V:0") "spec.UoSq#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.UoSq#<init>(I)V:0") (achates_tv_active% "active:spec.UoSq#<init>(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.UoSq#<init>(I)V:0") "spec.UoSq#<init>(I)V"

achates_tv_words _root_.Ir.doc "spec.UoSq#<init>(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.UoSq#area()I"

achates_tv_active_leaf "active:spec.UoSq#area()I:0" ["spec.UoSq#area()I"]

achates_tv_order_key (achates_tv_active% "active:spec.UoSq#area()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.UoSq#area()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.UoSq#area()I:0") "spec.UoSq#area()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.UoSq#area()I") (achates_tv_active% "active:spec.UoSq#area()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.UoSq#area()I:0") (achates_tv_active% "active:spec.UoSq#area()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.UoSq#area()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.UoSq#area()I" (achates_tv_active% "active:spec.UoSq#area()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.UoSq#area()I" (achates_tv_active% "active:spec.UoSq#area()I:0")

achates_tv_reads _root_.Ir.doc "spec.UoSq#area()I"

achates_tv_empty_reads _root_.Ir.doc "spec.UoSq#area()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.UoSq#area()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.UoSq#area()I:0") "spec.UoSq#area()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.UoSq#area()I:0") (achates_tv_active% "active:spec.UoSq#area()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.UoSq#area()I:0") "spec.UoSq#area()I"

achates_tv_words _root_.Ir.doc "spec.UoSq#area()I"

achates_tv_activation_root _root_.Ir.doc "spec.UoSq2#<init>(I)V"

achates_tv_active_leaf "active:spec.UoSq2#<init>(I)V:0" ["spec.UoSq2#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.UoSq2#<init>(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.UoSq2#<init>(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.UoSq2#<init>(I)V:0") "spec.UoSq2#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.UoSq2#<init>(I)V") (achates_tv_active% "active:spec.UoSq2#<init>(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.UoSq2#<init>(I)V:0") (achates_tv_active% "active:spec.UoSq2#<init>(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.UoSq2#<init>(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.UoSq2#<init>(I)V" (achates_tv_active% "active:spec.UoSq2#<init>(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.UoSq2#<init>(I)V" (achates_tv_active% "active:spec.UoSq2#<init>(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.UoSq2#<init>(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.UoSq2#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.UoSq2#<init>(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.UoSq2#<init>(I)V:0") "spec.UoSq2#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.UoSq2#<init>(I)V:0") (achates_tv_active% "active:spec.UoSq2#<init>(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.UoSq2#<init>(I)V:0") "spec.UoSq2#<init>(I)V"

achates_tv_words _root_.Ir.doc "spec.UoSq2#<init>(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.UoSq2#area()I"

achates_tv_active_leaf "active:spec.UoSq2#area()I:0" ["spec.UoSq2#area()I"]

achates_tv_order_key (achates_tv_active% "active:spec.UoSq2#area()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.UoSq2#area()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.UoSq2#area()I:0") "spec.UoSq2#area()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.UoSq2#area()I") (achates_tv_active% "active:spec.UoSq2#area()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.UoSq2#area()I:0") (achates_tv_active% "active:spec.UoSq2#area()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.UoSq2#area()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.UoSq2#area()I" (achates_tv_active% "active:spec.UoSq2#area()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.UoSq2#area()I" (achates_tv_active% "active:spec.UoSq2#area()I:0")

achates_tv_reads _root_.Ir.doc "spec.UoSq2#area()I"

achates_tv_empty_reads _root_.Ir.doc "spec.UoSq2#area()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.UoSq2#area()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.UoSq2#area()I:0") "spec.UoSq2#area()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.UoSq2#area()I:0") (achates_tv_active% "active:spec.UoSq2#area()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.UoSq2#area()I:0") "spec.UoSq2#area()I"

achates_tv_words _root_.Ir.doc "spec.UoSq2#area()I"

achates_tv_activation_root _root_.Ir.doc "spec.UoSq3#<init>(I)V"

achates_tv_active_leaf "active:spec.UoSq3#<init>(I)V:0" ["spec.UoSq3#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.UoSq3#<init>(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.UoSq3#<init>(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.UoSq3#<init>(I)V:0") "spec.UoSq3#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.UoSq3#<init>(I)V") (achates_tv_active% "active:spec.UoSq3#<init>(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.UoSq3#<init>(I)V:0") (achates_tv_active% "active:spec.UoSq3#<init>(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.UoSq3#<init>(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.UoSq3#<init>(I)V" (achates_tv_active% "active:spec.UoSq3#<init>(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.UoSq3#<init>(I)V" (achates_tv_active% "active:spec.UoSq3#<init>(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.UoSq3#<init>(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.UoSq3#<init>(I)V"

achates_tv_route_record _root_.Ir.doc "spec.UoSq3#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.UoSq3#<init>(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.UoSq3#<init>(I)V:0") "spec.UoSq3#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.UoSq3#<init>(I)V:0") (achates_tv_active% "active:spec.UoSq3#<init>(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.UoSq3#<init>(I)V:0") "spec.UoSq3#<init>(I)V"

achates_tv_words _root_.Ir.doc "spec.UoSq3#<init>(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "spec.UoSq"

achates_tv_subclass_index _root_.Ir.doc "spec.UoSq"

achates_tv_class_node_index _root_.Ir.doc "spec.UoSq"

achates_tv_class_last _root_.Ir.doc "spec.UoSq"

achates_tv_tree_root _root_.Ir.doc "spec.UoSq"

achates_tv_class_fields _root_.Ir.doc "spec.UoSq"

achates_tv_class_names _root_.Ir.doc "spec.UoSq"

achates_tv_class_chain _root_.Ir.doc "spec.UoSq2"

achates_tv_subclass_index _root_.Ir.doc "spec.UoSq2"

achates_tv_class_node_index _root_.Ir.doc "spec.UoSq2"

achates_tv_class_last _root_.Ir.doc "spec.UoSq2"

achates_tv_tree_root _root_.Ir.doc "spec.UoSq2"

achates_tv_class_fields _root_.Ir.doc "spec.UoSq2"

achates_tv_class_names _root_.Ir.doc "spec.UoSq2"

achates_tv_class_chain _root_.Ir.doc "spec.UoSq3"

achates_tv_subclass_index _root_.Ir.doc "spec.UoSq3"

achates_tv_class_node_index _root_.Ir.doc "spec.UoSq3"

achates_tv_class_last _root_.Ir.doc "spec.UoSq3"

achates_tv_tree_root _root_.Ir.doc "spec.UoSq3"

achates_tv_class_fields _root_.Ir.doc "spec.UoSq3"

achates_tv_class_names _root_.Ir.doc "spec.UoSq3"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "spec.UoSq"

achates_tv_variant_parent_index _root_.Ir.doc "spec.UoSq2"

achates_tv_variant_parent_index _root_.Ir.doc "spec.UoSq3"

achates_tv_variant_selected _root_.Ir.doc "spec.UoSq"

achates_tv_variant_selected _root_.Ir.doc "spec.UoSq2"

achates_tv_variant_selected _root_.Ir.doc "spec.UoSq3"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.UoSq"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.UoSq"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.UoSq2"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.UoSq2"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.UoSq3"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.UoSq3"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "spec.UoSq"

achates_tv_value_fields _root_.Ir.doc "spec.UoSq2"

achates_tv_value_fields _root_.Ir.doc "spec.UoSq3"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.UoSq"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.UoSq2"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.UoSq3"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesUnwritableOverrider#viaClass(I)I" _root_.spec.NamesUnwritableOverrider.viaClass

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesUnwritableOverrider#viaOther(I)I" _root_.spec.NamesUnwritableOverrider.viaOther

achates_tv_scalar_entry _root_.Ir.doc "spec.UoSq#<init>(I)V" _root_.spec.UoSq.new

achates_tv_scalar_entry _root_.Ir.doc "spec.UoSq#area()I" _root_.spec.UoSq.area

achates_tv_scalar_entry _root_.Ir.doc "spec.UoSq2#<init>(I)V" _root_.spec.UoSq2.new

achates_tv_scalar_entry _root_.Ir.doc "spec.UoSq2#area()I" _root_.spec.UoSq2.area

achates_tv_scalar_entry _root_.Ir.doc "spec.UoSq3#<init>(I)V" _root_.spec.UoSq3.new

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.UoSq#area()I" _root_.spec.UoSq.area _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.UoSq#area()I" _root_.spec.UoSq.area _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.UoSq#area()I"
-- tv-kinds: expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.UoSq.area.tv : _root_.Sem.tv _root_.Ir.doc "spec.UoSq#area()I" _root_.spec.UoSq.area [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.UoSq#<init>(I)V" _root_.spec.UoSq.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.UoSq#<init>(I)V" _root_.spec.UoSq.new _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.UoSq#<init>(I)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem spec.UoSq.new.tv : _root_.Sem.tv _root_.Ir.doc "spec.UoSq#<init>(I)V" _root_.spec.UoSq.new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesUnwritableOverrider#viaClass(I)I" _root_.spec.NamesUnwritableOverrider.viaClass _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesUnwritableOverrider#viaClass(I)I" _root_.spec.NamesUnwritableOverrider.viaClass _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.NamesUnwritableOverrider#viaClass(I)I"
-- tv-kinds: call.exact,expr.load,expr.new,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.NamesUnwritableOverrider.viaClass.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesUnwritableOverrider#viaClass(I)I" _root_.spec.NamesUnwritableOverrider.viaClass [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.UoSq2#area()I" _root_.spec.UoSq2.area _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.UoSq2#area()I" _root_.spec.UoSq2.area _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.UoSq2#area()I"
-- tv-kinds: expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.UoSq2.area.tv : _root_.Sem.tv _root_.Ir.doc "spec.UoSq2#area()I" _root_.spec.UoSq2.area [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.UoSq2#<init>(I)V" _root_.spec.UoSq2.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.UoSq2#<init>(I)V" _root_.spec.UoSq2.new _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.UoSq2#<init>(I)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem spec.UoSq2.new.tv : _root_.Sem.tv _root_.Ir.doc "spec.UoSq2#<init>(I)V" _root_.spec.UoSq2.new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesUnwritableOverrider#viaOther(I)I" _root_.spec.NamesUnwritableOverrider.viaOther _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesUnwritableOverrider#viaOther(I)I" _root_.spec.NamesUnwritableOverrider.viaOther _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.NamesUnwritableOverrider#viaOther(I)I"
-- tv-kinds: call.cha,call.exact,expr.load,expr.new,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.NamesUnwritableOverrider.viaOther.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesUnwritableOverrider#viaOther(I)I" _root_.spec.NamesUnwritableOverrider.viaOther [] [.clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.UoSq3#<init>(I)V" _root_.spec.UoSq3.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.UoSq3#<init>(I)V" _root_.spec.UoSq3.new _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.UoSq3#<init>(I)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem spec.UoSq3.new.tv : _root_.Sem.tv _root_.Ir.doc "spec.UoSq3#<init>(I)V" _root_.spec.UoSq3.new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
