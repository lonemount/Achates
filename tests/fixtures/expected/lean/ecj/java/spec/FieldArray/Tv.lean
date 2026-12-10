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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 14 2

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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 1

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldArray#at(Lspec/Grid;I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldArray#cell(Lspec/Rows;II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldArray#fillFresh(Lspec/Grid;I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldArray#first(Lspec/Grid;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldArray#lane(Lspec/Lanes;I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldArray#length(Lspec/Grid;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldArray#put(Lspec/Grid;II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldArray#replace(Lspec/Grid;I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldArray#resetRow(Lspec/Rows;II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldArray#setCell(Lspec/Rows;III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.FieldArray#sum(Lspec/Grid;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Grid#<init>()V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Grid#<init>(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Grid#total()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Lanes#<init>()V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Lanes#<init>(I)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Grid"

achates_tv_class_position _root_.Ir.doc "spec.Grid"

achates_tv_word_vertex _root_.Ir.doc "spec.Grid"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Lanes"

achates_tv_class_position _root_.Ir.doc "spec.Lanes"

achates_tv_word_vertex _root_.Ir.doc "spec.Lanes"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Rows"

achates_tv_class_position _root_.Ir.doc "spec.Rows"

achates_tv_word_vertex _root_.Ir.doc "spec.Rows"

achates_tv_word_class_closed _root_.Ir.doc "spec.Grid"

achates_tv_word_class_closed _root_.Ir.doc "spec.Lanes"

achates_tv_word_class_closed _root_.Ir.doc "spec.Rows"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldArray#at(Lspec/Grid;I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldArray#cell(Lspec/Rows;II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldArray#fillFresh(Lspec/Grid;I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldArray#first(Lspec/Grid;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldArray#lane(Lspec/Lanes;I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldArray#length(Lspec/Grid;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldArray#put(Lspec/Grid;II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldArray#replace(Lspec/Grid;I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldArray#resetRow(Lspec/Rows;II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldArray#setCell(Lspec/Rows;III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldArray#sum(Lspec/Grid;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Grid#<init>()V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Grid#<init>(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Grid#total()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Lanes#<init>()V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Lanes#<init>(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldArray#at(Lspec/Grid;I)I"

achates_tv_active_leaf "active:spec.FieldArray#at(Lspec/Grid;I)I:0" ["spec.FieldArray#at(Lspec/Grid;I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldArray#at(Lspec/Grid;I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldArray#at(Lspec/Grid;I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldArray#at(Lspec/Grid;I)I:0") "spec.FieldArray#at(Lspec/Grid;I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldArray#at(Lspec/Grid;I)I") (achates_tv_active% "active:spec.FieldArray#at(Lspec/Grid;I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#at(Lspec/Grid;I)I:0") (achates_tv_active% "active:spec.FieldArray#at(Lspec/Grid;I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#at(Lspec/Grid;I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldArray#at(Lspec/Grid;I)I" (achates_tv_active% "active:spec.FieldArray#at(Lspec/Grid;I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldArray#at(Lspec/Grid;I)I" (achates_tv_active% "active:spec.FieldArray#at(Lspec/Grid;I)I:0")

achates_tv_reads _root_.Ir.doc "spec.FieldArray#at(Lspec/Grid;I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldArray#at(Lspec/Grid;I)I"

achates_tv_route_record _root_.Ir.doc "spec.FieldArray#at(Lspec/Grid;I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#at(Lspec/Grid;I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#at(Lspec/Grid;I)I:0") "spec.FieldArray#at(Lspec/Grid;I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#at(Lspec/Grid;I)I:0") (achates_tv_active% "active:spec.FieldArray#at(Lspec/Grid;I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#at(Lspec/Grid;I)I:0") "spec.FieldArray#at(Lspec/Grid;I)I"

achates_tv_words _root_.Ir.doc "spec.FieldArray#at(Lspec/Grid;I)I"

achates_tv_activation_root _root_.Ir.doc "spec.FieldArray#cell(Lspec/Rows;II)I"

achates_tv_active_leaf "active:spec.FieldArray#cell(Lspec/Rows;II)I:0" ["spec.FieldArray#cell(Lspec/Rows;II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldArray#cell(Lspec/Rows;II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldArray#cell(Lspec/Rows;II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldArray#cell(Lspec/Rows;II)I:0") "spec.FieldArray#cell(Lspec/Rows;II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldArray#cell(Lspec/Rows;II)I") (achates_tv_active% "active:spec.FieldArray#cell(Lspec/Rows;II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#cell(Lspec/Rows;II)I:0") (achates_tv_active% "active:spec.FieldArray#cell(Lspec/Rows;II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#cell(Lspec/Rows;II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldArray#cell(Lspec/Rows;II)I" (achates_tv_active% "active:spec.FieldArray#cell(Lspec/Rows;II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldArray#cell(Lspec/Rows;II)I" (achates_tv_active% "active:spec.FieldArray#cell(Lspec/Rows;II)I:0")

achates_tv_reads _root_.Ir.doc "spec.FieldArray#cell(Lspec/Rows;II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldArray#cell(Lspec/Rows;II)I"

achates_tv_route_record _root_.Ir.doc "spec.FieldArray#cell(Lspec/Rows;II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#cell(Lspec/Rows;II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#cell(Lspec/Rows;II)I:0") "spec.FieldArray#cell(Lspec/Rows;II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#cell(Lspec/Rows;II)I:0") (achates_tv_active% "active:spec.FieldArray#cell(Lspec/Rows;II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#cell(Lspec/Rows;II)I:0") "spec.FieldArray#cell(Lspec/Rows;II)I"

achates_tv_words _root_.Ir.doc "spec.FieldArray#cell(Lspec/Rows;II)I"

achates_tv_activation_root _root_.Ir.doc "spec.FieldArray#fillFresh(Lspec/Grid;I)V"

achates_tv_active_leaf "active:spec.FieldArray#fillFresh(Lspec/Grid;I)V:0" ["spec.FieldArray#fillFresh(Lspec/Grid;I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldArray#fillFresh(Lspec/Grid;I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldArray#fillFresh(Lspec/Grid;I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldArray#fillFresh(Lspec/Grid;I)V:0") "spec.FieldArray#fillFresh(Lspec/Grid;I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldArray#fillFresh(Lspec/Grid;I)V") (achates_tv_active% "active:spec.FieldArray#fillFresh(Lspec/Grid;I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#fillFresh(Lspec/Grid;I)V:0") (achates_tv_active% "active:spec.FieldArray#fillFresh(Lspec/Grid;I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#fillFresh(Lspec/Grid;I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldArray#fillFresh(Lspec/Grid;I)V" (achates_tv_active% "active:spec.FieldArray#fillFresh(Lspec/Grid;I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldArray#fillFresh(Lspec/Grid;I)V" (achates_tv_active% "active:spec.FieldArray#fillFresh(Lspec/Grid;I)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldArray#fillFresh(Lspec/Grid;I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldArray#fillFresh(Lspec/Grid;I)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldArray#fillFresh(Lspec/Grid;I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#fillFresh(Lspec/Grid;I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#fillFresh(Lspec/Grid;I)V:0") "spec.FieldArray#fillFresh(Lspec/Grid;I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#fillFresh(Lspec/Grid;I)V:0") (achates_tv_active% "active:spec.FieldArray#fillFresh(Lspec/Grid;I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#fillFresh(Lspec/Grid;I)V:0") "spec.FieldArray#fillFresh(Lspec/Grid;I)V"

achates_tv_words _root_.Ir.doc "spec.FieldArray#fillFresh(Lspec/Grid;I)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldArray#first(Lspec/Grid;)I"

achates_tv_active_leaf "active:spec.FieldArray#first(Lspec/Grid;)I:0" ["spec.FieldArray#first(Lspec/Grid;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldArray#first(Lspec/Grid;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldArray#first(Lspec/Grid;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldArray#first(Lspec/Grid;)I:0") "spec.FieldArray#first(Lspec/Grid;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldArray#first(Lspec/Grid;)I") (achates_tv_active% "active:spec.FieldArray#first(Lspec/Grid;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#first(Lspec/Grid;)I:0") (achates_tv_active% "active:spec.FieldArray#first(Lspec/Grid;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#first(Lspec/Grid;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldArray#first(Lspec/Grid;)I" (achates_tv_active% "active:spec.FieldArray#first(Lspec/Grid;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldArray#first(Lspec/Grid;)I" (achates_tv_active% "active:spec.FieldArray#first(Lspec/Grid;)I:0")

achates_tv_reads _root_.Ir.doc "spec.FieldArray#first(Lspec/Grid;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldArray#first(Lspec/Grid;)I"

achates_tv_route_record _root_.Ir.doc "spec.FieldArray#first(Lspec/Grid;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#first(Lspec/Grid;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#first(Lspec/Grid;)I:0") "spec.FieldArray#first(Lspec/Grid;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#first(Lspec/Grid;)I:0") (achates_tv_active% "active:spec.FieldArray#first(Lspec/Grid;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#first(Lspec/Grid;)I:0") "spec.FieldArray#first(Lspec/Grid;)I"

achates_tv_words _root_.Ir.doc "spec.FieldArray#first(Lspec/Grid;)I"

achates_tv_activation_root _root_.Ir.doc "spec.FieldArray#lane(Lspec/Lanes;I)J"

achates_tv_active_leaf "active:spec.FieldArray#lane(Lspec/Lanes;I)J:0" ["spec.FieldArray#lane(Lspec/Lanes;I)J"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldArray#lane(Lspec/Lanes;I)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldArray#lane(Lspec/Lanes;I)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldArray#lane(Lspec/Lanes;I)J:0") "spec.FieldArray#lane(Lspec/Lanes;I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldArray#lane(Lspec/Lanes;I)J") (achates_tv_active% "active:spec.FieldArray#lane(Lspec/Lanes;I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#lane(Lspec/Lanes;I)J:0") (achates_tv_active% "active:spec.FieldArray#lane(Lspec/Lanes;I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#lane(Lspec/Lanes;I)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldArray#lane(Lspec/Lanes;I)J" (achates_tv_active% "active:spec.FieldArray#lane(Lspec/Lanes;I)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldArray#lane(Lspec/Lanes;I)J" (achates_tv_active% "active:spec.FieldArray#lane(Lspec/Lanes;I)J:0")

achates_tv_reads _root_.Ir.doc "spec.FieldArray#lane(Lspec/Lanes;I)J"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldArray#lane(Lspec/Lanes;I)J"

achates_tv_route_record _root_.Ir.doc "spec.FieldArray#lane(Lspec/Lanes;I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#lane(Lspec/Lanes;I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#lane(Lspec/Lanes;I)J:0") "spec.FieldArray#lane(Lspec/Lanes;I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#lane(Lspec/Lanes;I)J:0") (achates_tv_active% "active:spec.FieldArray#lane(Lspec/Lanes;I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#lane(Lspec/Lanes;I)J:0") "spec.FieldArray#lane(Lspec/Lanes;I)J"

achates_tv_words _root_.Ir.doc "spec.FieldArray#lane(Lspec/Lanes;I)J"

achates_tv_activation_root _root_.Ir.doc "spec.FieldArray#length(Lspec/Grid;)I"

achates_tv_active_leaf "active:spec.FieldArray#length(Lspec/Grid;)I:0" ["spec.FieldArray#length(Lspec/Grid;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldArray#length(Lspec/Grid;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldArray#length(Lspec/Grid;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldArray#length(Lspec/Grid;)I:0") "spec.FieldArray#length(Lspec/Grid;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldArray#length(Lspec/Grid;)I") (achates_tv_active% "active:spec.FieldArray#length(Lspec/Grid;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#length(Lspec/Grid;)I:0") (achates_tv_active% "active:spec.FieldArray#length(Lspec/Grid;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#length(Lspec/Grid;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldArray#length(Lspec/Grid;)I" (achates_tv_active% "active:spec.FieldArray#length(Lspec/Grid;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldArray#length(Lspec/Grid;)I" (achates_tv_active% "active:spec.FieldArray#length(Lspec/Grid;)I:0")

achates_tv_reads _root_.Ir.doc "spec.FieldArray#length(Lspec/Grid;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldArray#length(Lspec/Grid;)I"

achates_tv_route_record _root_.Ir.doc "spec.FieldArray#length(Lspec/Grid;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#length(Lspec/Grid;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#length(Lspec/Grid;)I:0") "spec.FieldArray#length(Lspec/Grid;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#length(Lspec/Grid;)I:0") (achates_tv_active% "active:spec.FieldArray#length(Lspec/Grid;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#length(Lspec/Grid;)I:0") "spec.FieldArray#length(Lspec/Grid;)I"

achates_tv_words _root_.Ir.doc "spec.FieldArray#length(Lspec/Grid;)I"

achates_tv_activation_root _root_.Ir.doc "spec.FieldArray#put(Lspec/Grid;II)V"

achates_tv_active_leaf "active:spec.FieldArray#put(Lspec/Grid;II)V:0" ["spec.FieldArray#put(Lspec/Grid;II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldArray#put(Lspec/Grid;II)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldArray#put(Lspec/Grid;II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldArray#put(Lspec/Grid;II)V:0") "spec.FieldArray#put(Lspec/Grid;II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldArray#put(Lspec/Grid;II)V") (achates_tv_active% "active:spec.FieldArray#put(Lspec/Grid;II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#put(Lspec/Grid;II)V:0") (achates_tv_active% "active:spec.FieldArray#put(Lspec/Grid;II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#put(Lspec/Grid;II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldArray#put(Lspec/Grid;II)V" (achates_tv_active% "active:spec.FieldArray#put(Lspec/Grid;II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldArray#put(Lspec/Grid;II)V" (achates_tv_active% "active:spec.FieldArray#put(Lspec/Grid;II)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldArray#put(Lspec/Grid;II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldArray#put(Lspec/Grid;II)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldArray#put(Lspec/Grid;II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#put(Lspec/Grid;II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#put(Lspec/Grid;II)V:0") "spec.FieldArray#put(Lspec/Grid;II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#put(Lspec/Grid;II)V:0") (achates_tv_active% "active:spec.FieldArray#put(Lspec/Grid;II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#put(Lspec/Grid;II)V:0") "spec.FieldArray#put(Lspec/Grid;II)V"

achates_tv_words _root_.Ir.doc "spec.FieldArray#put(Lspec/Grid;II)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldArray#replace(Lspec/Grid;I)V"

achates_tv_active_leaf "active:spec.FieldArray#replace(Lspec/Grid;I)V:0" ["spec.FieldArray#replace(Lspec/Grid;I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldArray#replace(Lspec/Grid;I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldArray#replace(Lspec/Grid;I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldArray#replace(Lspec/Grid;I)V:0") "spec.FieldArray#replace(Lspec/Grid;I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldArray#replace(Lspec/Grid;I)V") (achates_tv_active% "active:spec.FieldArray#replace(Lspec/Grid;I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#replace(Lspec/Grid;I)V:0") (achates_tv_active% "active:spec.FieldArray#replace(Lspec/Grid;I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#replace(Lspec/Grid;I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldArray#replace(Lspec/Grid;I)V" (achates_tv_active% "active:spec.FieldArray#replace(Lspec/Grid;I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldArray#replace(Lspec/Grid;I)V" (achates_tv_active% "active:spec.FieldArray#replace(Lspec/Grid;I)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldArray#replace(Lspec/Grid;I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldArray#replace(Lspec/Grid;I)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldArray#replace(Lspec/Grid;I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#replace(Lspec/Grid;I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#replace(Lspec/Grid;I)V:0") "spec.FieldArray#replace(Lspec/Grid;I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#replace(Lspec/Grid;I)V:0") (achates_tv_active% "active:spec.FieldArray#replace(Lspec/Grid;I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#replace(Lspec/Grid;I)V:0") "spec.FieldArray#replace(Lspec/Grid;I)V"

achates_tv_words _root_.Ir.doc "spec.FieldArray#replace(Lspec/Grid;I)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldArray#resetRow(Lspec/Rows;II)V"

achates_tv_active_leaf "active:spec.FieldArray#resetRow(Lspec/Rows;II)V:0" ["spec.FieldArray#resetRow(Lspec/Rows;II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldArray#resetRow(Lspec/Rows;II)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldArray#resetRow(Lspec/Rows;II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldArray#resetRow(Lspec/Rows;II)V:0") "spec.FieldArray#resetRow(Lspec/Rows;II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldArray#resetRow(Lspec/Rows;II)V") (achates_tv_active% "active:spec.FieldArray#resetRow(Lspec/Rows;II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#resetRow(Lspec/Rows;II)V:0") (achates_tv_active% "active:spec.FieldArray#resetRow(Lspec/Rows;II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#resetRow(Lspec/Rows;II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldArray#resetRow(Lspec/Rows;II)V" (achates_tv_active% "active:spec.FieldArray#resetRow(Lspec/Rows;II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldArray#resetRow(Lspec/Rows;II)V" (achates_tv_active% "active:spec.FieldArray#resetRow(Lspec/Rows;II)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldArray#resetRow(Lspec/Rows;II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldArray#resetRow(Lspec/Rows;II)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldArray#resetRow(Lspec/Rows;II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#resetRow(Lspec/Rows;II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#resetRow(Lspec/Rows;II)V:0") "spec.FieldArray#resetRow(Lspec/Rows;II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#resetRow(Lspec/Rows;II)V:0") (achates_tv_active% "active:spec.FieldArray#resetRow(Lspec/Rows;II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#resetRow(Lspec/Rows;II)V:0") "spec.FieldArray#resetRow(Lspec/Rows;II)V"

achates_tv_words _root_.Ir.doc "spec.FieldArray#resetRow(Lspec/Rows;II)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldArray#setCell(Lspec/Rows;III)V"

achates_tv_active_leaf "active:spec.FieldArray#setCell(Lspec/Rows;III)V:0" ["spec.FieldArray#setCell(Lspec/Rows;III)V"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldArray#setCell(Lspec/Rows;III)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldArray#setCell(Lspec/Rows;III)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldArray#setCell(Lspec/Rows;III)V:0") "spec.FieldArray#setCell(Lspec/Rows;III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldArray#setCell(Lspec/Rows;III)V") (achates_tv_active% "active:spec.FieldArray#setCell(Lspec/Rows;III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#setCell(Lspec/Rows;III)V:0") (achates_tv_active% "active:spec.FieldArray#setCell(Lspec/Rows;III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#setCell(Lspec/Rows;III)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldArray#setCell(Lspec/Rows;III)V" (achates_tv_active% "active:spec.FieldArray#setCell(Lspec/Rows;III)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldArray#setCell(Lspec/Rows;III)V" (achates_tv_active% "active:spec.FieldArray#setCell(Lspec/Rows;III)V:0")

achates_tv_reads _root_.Ir.doc "spec.FieldArray#setCell(Lspec/Rows;III)V"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldArray#setCell(Lspec/Rows;III)V"

achates_tv_route_record _root_.Ir.doc "spec.FieldArray#setCell(Lspec/Rows;III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#setCell(Lspec/Rows;III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#setCell(Lspec/Rows;III)V:0") "spec.FieldArray#setCell(Lspec/Rows;III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#setCell(Lspec/Rows;III)V:0") (achates_tv_active% "active:spec.FieldArray#setCell(Lspec/Rows;III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#setCell(Lspec/Rows;III)V:0") "spec.FieldArray#setCell(Lspec/Rows;III)V"

achates_tv_words _root_.Ir.doc "spec.FieldArray#setCell(Lspec/Rows;III)V"

achates_tv_activation_root _root_.Ir.doc "spec.FieldArray#sum(Lspec/Grid;)I"

achates_tv_active_leaf "active:spec.FieldArray#sum(Lspec/Grid;)I:0" ["spec.FieldArray#sum(Lspec/Grid;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.FieldArray#sum(Lspec/Grid;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.FieldArray#sum(Lspec/Grid;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.FieldArray#sum(Lspec/Grid;)I:0") "spec.FieldArray#sum(Lspec/Grid;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.FieldArray#sum(Lspec/Grid;)I") (achates_tv_active% "active:spec.FieldArray#sum(Lspec/Grid;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#sum(Lspec/Grid;)I:0") (achates_tv_active% "active:spec.FieldArray#sum(Lspec/Grid;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#sum(Lspec/Grid;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.FieldArray#sum(Lspec/Grid;)I" (achates_tv_active% "active:spec.FieldArray#sum(Lspec/Grid;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.FieldArray#sum(Lspec/Grid;)I" (achates_tv_active% "active:spec.FieldArray#sum(Lspec/Grid;)I:0")

achates_tv_reads _root_.Ir.doc "spec.FieldArray#sum(Lspec/Grid;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.FieldArray#sum(Lspec/Grid;)I"

achates_tv_route_record _root_.Ir.doc "spec.FieldArray#sum(Lspec/Grid;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#sum(Lspec/Grid;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#sum(Lspec/Grid;)I:0") "spec.FieldArray#sum(Lspec/Grid;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#sum(Lspec/Grid;)I:0") (achates_tv_active% "active:spec.FieldArray#sum(Lspec/Grid;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.FieldArray#sum(Lspec/Grid;)I:0") "spec.FieldArray#sum(Lspec/Grid;)I"

achates_tv_words _root_.Ir.doc "spec.FieldArray#sum(Lspec/Grid;)I"

achates_tv_activation_root _root_.Ir.doc "spec.Grid#<init>()V"

achates_tv_activation_edge _root_.Ir.doc "spec.Grid#<init>()V" "spec.Grid#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.Grid#<init>()V" "spec.Grid#<init>()V" "spec.Grid#<init>(I)V"

achates_tv_active_leaf "active:spec.Grid#<init>()V:0" ["spec.Grid#<init>()V", "spec.Grid#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Grid#<init>()V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.Grid#<init>()V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.Grid#<init>()V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.Grid#<init>()V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Grid#<init>()V:0") "spec.Grid#<init>()V"

achates_tv_reached_member (achates_tv_active% "active:spec.Grid#<init>()V:0") "spec.Grid#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Grid#<init>()V") (achates_tv_active% "active:spec.Grid#<init>()V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Grid#<init>(I)V") (achates_tv_active% "active:spec.Grid#<init>()V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Grid#<init>()V:0") (achates_tv_active% "active:spec.Grid#<init>()V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Grid#<init>()V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Grid#<init>()V" (achates_tv_active% "active:spec.Grid#<init>()V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Grid#<init>()V" (achates_tv_active% "active:spec.Grid#<init>()V:0")

achates_tv_reads _root_.Ir.doc "spec.Grid#<init>()V"

achates_tv_empty_reads _root_.Ir.doc "spec.Grid#<init>()V"

achates_tv_route_record _root_.Ir.doc "spec.Grid#<init>()V"

achates_tv_route_record _root_.Ir.doc "spec.Grid#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Grid#<init>()V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Grid#<init>()V:0") "spec.Grid#<init>()V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Grid#<init>()V:0") "spec.Grid#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Grid#<init>()V:0") (achates_tv_active% "active:spec.Grid#<init>()V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Grid#<init>()V:0") "spec.Grid#<init>()V"

achates_tv_words _root_.Ir.doc "spec.Grid#<init>()V"

achates_tv_activation_root _root_.Ir.doc "spec.Grid#<init>(I)V"

achates_tv_active_leaf "active:spec.Grid#<init>(I)V:0" ["spec.Grid#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Grid#<init>(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Grid#<init>(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Grid#<init>(I)V:0") "spec.Grid#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Grid#<init>(I)V") (achates_tv_active% "active:spec.Grid#<init>(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Grid#<init>(I)V:0") (achates_tv_active% "active:spec.Grid#<init>(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Grid#<init>(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Grid#<init>(I)V" (achates_tv_active% "active:spec.Grid#<init>(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Grid#<init>(I)V" (achates_tv_active% "active:spec.Grid#<init>(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.Grid#<init>(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Grid#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Grid#<init>(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Grid#<init>(I)V:0") "spec.Grid#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Grid#<init>(I)V:0") (achates_tv_active% "active:spec.Grid#<init>(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Grid#<init>(I)V:0") "spec.Grid#<init>(I)V"

achates_tv_words _root_.Ir.doc "spec.Grid#<init>(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.Grid#total()I"

achates_tv_active_leaf "active:spec.Grid#total()I:0" ["spec.Grid#total()I"]

achates_tv_order_key (achates_tv_active% "active:spec.Grid#total()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Grid#total()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Grid#total()I:0") "spec.Grid#total()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Grid#total()I") (achates_tv_active% "active:spec.Grid#total()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Grid#total()I:0") (achates_tv_active% "active:spec.Grid#total()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Grid#total()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Grid#total()I" (achates_tv_active% "active:spec.Grid#total()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Grid#total()I" (achates_tv_active% "active:spec.Grid#total()I:0")

achates_tv_reads _root_.Ir.doc "spec.Grid#total()I"

achates_tv_empty_reads _root_.Ir.doc "spec.Grid#total()I"

achates_tv_route_record _root_.Ir.doc "spec.Grid#total()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Grid#total()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Grid#total()I:0") "spec.Grid#total()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Grid#total()I:0") (achates_tv_active% "active:spec.Grid#total()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Grid#total()I:0") "spec.Grid#total()I"

achates_tv_words _root_.Ir.doc "spec.Grid#total()I"

achates_tv_activation_root _root_.Ir.doc "spec.Lanes#<init>()V"

achates_tv_activation_edge _root_.Ir.doc "spec.Lanes#<init>()V" "spec.Lanes#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.Lanes#<init>()V" "spec.Lanes#<init>()V" "spec.Lanes#<init>(I)V"

achates_tv_active_leaf "active:spec.Lanes#<init>()V:0" ["spec.Lanes#<init>()V", "spec.Lanes#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Lanes#<init>()V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.Lanes#<init>()V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.Lanes#<init>()V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.Lanes#<init>()V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Lanes#<init>()V:0") "spec.Lanes#<init>()V"

achates_tv_reached_member (achates_tv_active% "active:spec.Lanes#<init>()V:0") "spec.Lanes#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Lanes#<init>()V") (achates_tv_active% "active:spec.Lanes#<init>()V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Lanes#<init>(I)V") (achates_tv_active% "active:spec.Lanes#<init>()V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Lanes#<init>()V:0") (achates_tv_active% "active:spec.Lanes#<init>()V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Lanes#<init>()V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Lanes#<init>()V" (achates_tv_active% "active:spec.Lanes#<init>()V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Lanes#<init>()V" (achates_tv_active% "active:spec.Lanes#<init>()V:0")

achates_tv_reads _root_.Ir.doc "spec.Lanes#<init>()V"

achates_tv_empty_reads _root_.Ir.doc "spec.Lanes#<init>()V"

achates_tv_route_record _root_.Ir.doc "spec.Lanes#<init>()V"

achates_tv_route_record _root_.Ir.doc "spec.Lanes#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Lanes#<init>()V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Lanes#<init>()V:0") "spec.Lanes#<init>()V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Lanes#<init>()V:0") "spec.Lanes#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Lanes#<init>()V:0") (achates_tv_active% "active:spec.Lanes#<init>()V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Lanes#<init>()V:0") "spec.Lanes#<init>()V"

achates_tv_words _root_.Ir.doc "spec.Lanes#<init>()V"

achates_tv_activation_root _root_.Ir.doc "spec.Lanes#<init>(I)V"

achates_tv_active_leaf "active:spec.Lanes#<init>(I)V:0" ["spec.Lanes#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Lanes#<init>(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Lanes#<init>(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Lanes#<init>(I)V:0") "spec.Lanes#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Lanes#<init>(I)V") (achates_tv_active% "active:spec.Lanes#<init>(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Lanes#<init>(I)V:0") (achates_tv_active% "active:spec.Lanes#<init>(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Lanes#<init>(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Lanes#<init>(I)V" (achates_tv_active% "active:spec.Lanes#<init>(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Lanes#<init>(I)V" (achates_tv_active% "active:spec.Lanes#<init>(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.Lanes#<init>(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Lanes#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Lanes#<init>(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Lanes#<init>(I)V:0") "spec.Lanes#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Lanes#<init>(I)V:0") (achates_tv_active% "active:spec.Lanes#<init>(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Lanes#<init>(I)V:0") "spec.Lanes#<init>(I)V"

achates_tv_words _root_.Ir.doc "spec.Lanes#<init>(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "spec.Grid"

achates_tv_subclass_index _root_.Ir.doc "spec.Grid"

achates_tv_class_node_index _root_.Ir.doc "spec.Grid"

achates_tv_class_last _root_.Ir.doc "spec.Grid"

achates_tv_tree_root _root_.Ir.doc "spec.Grid"

achates_tv_class_fields _root_.Ir.doc "spec.Grid"

achates_tv_class_names _root_.Ir.doc "spec.Grid"

achates_tv_class_chain _root_.Ir.doc "spec.Lanes"

achates_tv_subclass_index _root_.Ir.doc "spec.Lanes"

achates_tv_class_node_index _root_.Ir.doc "spec.Lanes"

achates_tv_class_last _root_.Ir.doc "spec.Lanes"

achates_tv_tree_root _root_.Ir.doc "spec.Lanes"

achates_tv_class_fields _root_.Ir.doc "spec.Lanes"

achates_tv_class_names _root_.Ir.doc "spec.Lanes"

achates_tv_class_chain _root_.Ir.doc "spec.Rows"

achates_tv_subclass_index _root_.Ir.doc "spec.Rows"

achates_tv_class_node_index _root_.Ir.doc "spec.Rows"

achates_tv_class_last _root_.Ir.doc "spec.Rows"

achates_tv_tree_root _root_.Ir.doc "spec.Rows"

achates_tv_class_fields _root_.Ir.doc "spec.Rows"

achates_tv_class_names _root_.Ir.doc "spec.Rows"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Grid"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Lanes"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Rows"

achates_tv_variant_selected _root_.Ir.doc "spec.Grid"

achates_tv_variant_selected _root_.Ir.doc "spec.Lanes"

achates_tv_variant_selected _root_.Ir.doc "spec.Rows"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Grid"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Grid"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Lanes"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Lanes"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Rows"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Rows"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "spec.Grid"

achates_tv_value_fields _root_.Ir.doc "spec.Lanes"

achates_tv_value_fields _root_.Ir.doc "spec.Rows"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Grid"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Lanes"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Rows"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.FieldArray.fillFresh.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.FieldArray.fillFresh.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.FieldArray.fillFresh.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.FieldArray.sum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.FieldArray.sum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.FieldArray.sum.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldArray#at(Lspec/Grid;I)I" _root_.spec.FieldArray.«at»

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldArray#cell(Lspec/Rows;II)I" _root_.spec.FieldArray.cell

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldArray#fillFresh(Lspec/Grid;I)V" _root_.spec.FieldArray.fillFresh

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldArray#first(Lspec/Grid;)I" _root_.spec.FieldArray.first

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldArray#lane(Lspec/Lanes;I)J" _root_.spec.FieldArray.lane

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldArray#length(Lspec/Grid;)I" _root_.spec.FieldArray.length

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldArray#put(Lspec/Grid;II)V" _root_.spec.FieldArray.put

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldArray#replace(Lspec/Grid;I)V" _root_.spec.FieldArray.replace

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldArray#resetRow(Lspec/Rows;II)V" _root_.spec.FieldArray.resetRow

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldArray#setCell(Lspec/Rows;III)V" _root_.spec.FieldArray.setCell

achates_tv_scalar_entry _root_.Ir.doc "spec.FieldArray#sum(Lspec/Grid;)I" _root_.spec.FieldArray.sum

achates_tv_scalar_entry _root_.Ir.doc "spec.Grid#<init>()V" _root_.spec.Grid.new__V

achates_tv_scalar_entry _root_.Ir.doc "spec.Grid#<init>(I)V" _root_.spec.Grid.new_I_V

achates_tv_scalar_entry _root_.Ir.doc "spec.Grid#total()I" _root_.spec.Grid.total

achates_tv_scalar_entry _root_.Ir.doc "spec.Lanes#<init>()V" _root_.spec.Lanes.new__V

achates_tv_scalar_entry _root_.Ir.doc "spec.Lanes#<init>(I)V" _root_.spec.Lanes.new_I_V

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldArray#at(Lspec/Grid;I)I" _root_.spec.FieldArray.«at» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldArray#at(Lspec/Grid;I)I" _root_.spec.FieldArray.«at» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldArray#at(Lspec/Grid;I)I"
-- tv-kinds: expr.load,place.elem,place.field,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr,type.cls
-- tv-covered: yes
theorem spec.FieldArray.«at».tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldArray#at(Lspec/Grid;I)I" _root_.spec.FieldArray.«at» [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldArray#cell(Lspec/Rows;II)I" _root_.spec.FieldArray.cell _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldArray#cell(Lspec/Rows;II)I" _root_.spec.FieldArray.cell _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldArray#cell(Lspec/Rows;II)I"
-- tv-kinds: expr.load,place.elem,place.field,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr,type.cls
-- tv-covered: yes
theorem spec.FieldArray.cell.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldArray#cell(Lspec/Rows;II)I" _root_.spec.FieldArray.cell [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldArray#fillFresh(Lspec/Grid;I)V" _root_.spec.FieldArray.fillFresh _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldArray#fillFresh(Lspec/Grid;I)V" _root_.spec.FieldArray.fillFresh _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldArray#fillFresh(Lspec/Grid;I)V"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,op.imul,place.elem,place.field,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldArray.fillFresh.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldArray#fillFresh(Lspec/Grid;I)V" _root_.spec.FieldArray.fillFresh [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldArray#first(Lspec/Grid;)I" _root_.spec.FieldArray.first _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldArray#first(Lspec/Grid;)I" _root_.spec.FieldArray.first _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldArray#first(Lspec/Grid;)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.field,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr,type.cls
-- tv-covered: yes
theorem spec.FieldArray.first.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldArray#first(Lspec/Grid;)I" _root_.spec.FieldArray.first [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldArray#lane(Lspec/Lanes;I)J" _root_.spec.FieldArray.lane _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldArray#lane(Lspec/Lanes;I)J" _root_.spec.FieldArray.lane _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldArray#lane(Lspec/Lanes;I)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.icmpeq,op.ladd,place.elem,place.field,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.B,type.I,type.J,type.Z,type.arr,type.cls
-- tv-covered: yes
theorem spec.FieldArray.lane.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldArray#lane(Lspec/Lanes;I)J" _root_.spec.FieldArray.lane [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldArray#length(Lspec/Grid;)I" _root_.spec.FieldArray.length _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldArray#length(Lspec/Grid;)I" _root_.spec.FieldArray.length _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldArray#length(Lspec/Grid;)I"
-- tv-kinds: expr.alen,expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr,type.cls
-- tv-covered: yes
theorem spec.FieldArray.length.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldArray#length(Lspec/Grid;)I" _root_.spec.FieldArray.length [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldArray#put(Lspec/Grid;II)V" _root_.spec.FieldArray.put _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldArray#put(Lspec/Grid;II)V" _root_.spec.FieldArray.put _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldArray#put(Lspec/Grid;II)V"
-- tv-kinds: expr.load,place.elem,place.field,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldArray.put.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldArray#put(Lspec/Grid;II)V" _root_.spec.FieldArray.put [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldArray#replace(Lspec/Grid;I)V" _root_.spec.FieldArray.replace _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldArray#replace(Lspec/Grid;I)V" _root_.spec.FieldArray.replace _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldArray#replace(Lspec/Grid;I)V"
-- tv-kinds: expr.load,expr.newarray,place.field,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldArray.replace.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldArray#replace(Lspec/Grid;I)V" _root_.spec.FieldArray.replace [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldArray#resetRow(Lspec/Rows;II)V" _root_.spec.FieldArray.resetRow _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldArray#resetRow(Lspec/Rows;II)V" _root_.spec.FieldArray.resetRow _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldArray#resetRow(Lspec/Rows;II)V"
-- tv-kinds: expr.load,expr.newarray,place.elem,place.field,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldArray.resetRow.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldArray#resetRow(Lspec/Rows;II)V" _root_.spec.FieldArray.resetRow [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldArray#setCell(Lspec/Rows;III)V" _root_.spec.FieldArray.setCell _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldArray#setCell(Lspec/Rows;III)V" _root_.spec.FieldArray.setCell _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldArray#setCell(Lspec/Rows;III)V"
-- tv-kinds: expr.load,place.elem,place.field,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem spec.FieldArray.setCell.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldArray#setCell(Lspec/Rows;III)V" _root_.spec.FieldArray.setCell [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldArray#sum(Lspec/Grid;)I" _root_.spec.FieldArray.sum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.FieldArray#sum(Lspec/Grid;)I" _root_.spec.FieldArray.sum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.FieldArray#sum(Lspec/Grid;)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.field,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr,type.cls
-- tv-covered: yes
theorem spec.FieldArray.sum.tv : _root_.Sem.tv _root_.Ir.doc "spec.FieldArray#sum(Lspec/Grid;)I" _root_.spec.FieldArray.sum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Grid#<init>(I)V" _root_.spec.Grid.new_I_V _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Grid#<init>(I)V" _root_.spec.Grid.new_I_V _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Grid#<init>(I)V"
-- tv-kinds: constructor,expr.load,expr.newarray,place.field,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls
-- tv-covered: yes
theorem spec.Grid.new_I_V.tv : _root_.Sem.tv _root_.Ir.doc "spec.Grid#<init>(I)V" _root_.spec.Grid.new_I_V [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Grid#<init>()V" _root_.spec.Grid.new__V _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Grid#<init>()V" _root_.spec.Grid.new__V _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Grid#<init>()V"
-- tv-kinds: call.exact,constructor,expr.const,expr.load,place.local,stmt.call,stmt.return,type.I,type.V,type.arr,type.cls
-- tv-covered: yes
theorem spec.Grid.new__V.tv : _root_.Sem.tv _root_.Ir.doc "spec.Grid#<init>()V" _root_.spec.Grid.new__V [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Grid#total()I" _root_.spec.Grid.total _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Grid#total()I" _root_.spec.Grid.total _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Grid#total()I"
-- tv-kinds: expr.alen,expr.binop,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr,type.cls
-- tv-covered: yes
theorem spec.Grid.total.tv : _root_.Sem.tv _root_.Ir.doc "spec.Grid#total()I" _root_.spec.Grid.total [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Lanes#<init>(I)V" _root_.spec.Lanes.new_I_V _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Lanes#<init>(I)V" _root_.spec.Lanes.new_I_V _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Lanes#<init>(I)V"
-- tv-kinds: constructor,expr.load,expr.newarray,place.field,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.J,type.V,type.Z,type.arr,type.cls
-- tv-covered: yes
theorem spec.Lanes.new_I_V.tv : _root_.Sem.tv _root_.Ir.doc "spec.Lanes#<init>(I)V" _root_.spec.Lanes.new_I_V [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Lanes#<init>()V" _root_.spec.Lanes.new__V _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Lanes#<init>()V" _root_.spec.Lanes.new__V _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Lanes#<init>()V"
-- tv-kinds: call.exact,constructor,expr.const,expr.load,place.local,stmt.call,stmt.return,type.B,type.I,type.J,type.V,type.Z,type.arr,type.cls
-- tv-covered: yes
theorem spec.Lanes.new__V.tv : _root_.Sem.tv _root_.Ir.doc "spec.Lanes#<init>()V" _root_.spec.Lanes.new__V [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
