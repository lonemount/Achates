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

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupField#chainByte(Lspec/Cell;I)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupField#chainInt(Lspec/Cell;I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupField#chainLong(Lspec/Cell;J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupField#chainReturn(Lspec/Cell;I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupField#chainReturnLong(Lspec/Cell;J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupField#chainTwo(Lspec/Cell;I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupField#chainTwoLong(Lspec/Cell;J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupField#compound(Lspec/Cell;I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupField#compoundLong(Lspec/Cell;J)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupField#compoundValue(Lspec/Cell;I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupField#compoundValueLong(Lspec/Cell;J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupField#postDec(Lspec/Cell;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupField#postInc(Lspec/Cell;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupField#postIncLong(Lspec/Cell;)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupField#preDecLong(Lspec/Cell;)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupField#preInc(Lspec/Cell;)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Cell"

achates_tv_class_position _root_.Ir.doc "spec.Cell"

achates_tv_word_vertex _root_.Ir.doc "spec.Cell"

achates_tv_word_class_closed _root_.Ir.doc "spec.Cell"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#chainByte(Lspec/Cell;I)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#chainInt(Lspec/Cell;I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#chainLong(Lspec/Cell;J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#chainReturn(Lspec/Cell;I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#chainReturnLong(Lspec/Cell;J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#chainTwo(Lspec/Cell;I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#chainTwoLong(Lspec/Cell;J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#compound(Lspec/Cell;I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#compoundLong(Lspec/Cell;J)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#compoundValue(Lspec/Cell;I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#compoundValueLong(Lspec/Cell;J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#postDec(Lspec/Cell;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#postInc(Lspec/Cell;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#postIncLong(Lspec/Cell;)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#preDecLong(Lspec/Cell;)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#preInc(Lspec/Cell;)I"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupField#chainByte(Lspec/Cell;I)B"

achates_tv_active_leaf "active:spec.StackDupField#chainByte(Lspec/Cell;I)B:0" ["spec.StackDupField#chainByte(Lspec/Cell;I)B"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupField#chainByte(Lspec/Cell;I)B:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupField#chainByte(Lspec/Cell;I)B:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupField#chainByte(Lspec/Cell;I)B:0") "spec.StackDupField#chainByte(Lspec/Cell;I)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupField#chainByte(Lspec/Cell;I)B") (achates_tv_active% "active:spec.StackDupField#chainByte(Lspec/Cell;I)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainByte(Lspec/Cell;I)B:0") (achates_tv_active% "active:spec.StackDupField#chainByte(Lspec/Cell;I)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainByte(Lspec/Cell;I)B:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupField#chainByte(Lspec/Cell;I)B" (achates_tv_active% "active:spec.StackDupField#chainByte(Lspec/Cell;I)B:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupField#chainByte(Lspec/Cell;I)B" (achates_tv_active% "active:spec.StackDupField#chainByte(Lspec/Cell;I)B:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupField#chainByte(Lspec/Cell;I)B"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupField#chainByte(Lspec/Cell;I)B"

achates_tv_route_record _root_.Ir.doc "spec.StackDupField#chainByte(Lspec/Cell;I)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainByte(Lspec/Cell;I)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainByte(Lspec/Cell;I)B:0") "spec.StackDupField#chainByte(Lspec/Cell;I)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainByte(Lspec/Cell;I)B:0") (achates_tv_active% "active:spec.StackDupField#chainByte(Lspec/Cell;I)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainByte(Lspec/Cell;I)B:0") "spec.StackDupField#chainByte(Lspec/Cell;I)B"

achates_tv_words _root_.Ir.doc "spec.StackDupField#chainByte(Lspec/Cell;I)B"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupField#chainInt(Lspec/Cell;I)I"

achates_tv_active_leaf "active:spec.StackDupField#chainInt(Lspec/Cell;I)I:0" ["spec.StackDupField#chainInt(Lspec/Cell;I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupField#chainInt(Lspec/Cell;I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupField#chainInt(Lspec/Cell;I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupField#chainInt(Lspec/Cell;I)I:0") "spec.StackDupField#chainInt(Lspec/Cell;I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupField#chainInt(Lspec/Cell;I)I") (achates_tv_active% "active:spec.StackDupField#chainInt(Lspec/Cell;I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainInt(Lspec/Cell;I)I:0") (achates_tv_active% "active:spec.StackDupField#chainInt(Lspec/Cell;I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainInt(Lspec/Cell;I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupField#chainInt(Lspec/Cell;I)I" (achates_tv_active% "active:spec.StackDupField#chainInt(Lspec/Cell;I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupField#chainInt(Lspec/Cell;I)I" (achates_tv_active% "active:spec.StackDupField#chainInt(Lspec/Cell;I)I:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupField#chainInt(Lspec/Cell;I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupField#chainInt(Lspec/Cell;I)I"

achates_tv_route_record _root_.Ir.doc "spec.StackDupField#chainInt(Lspec/Cell;I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainInt(Lspec/Cell;I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainInt(Lspec/Cell;I)I:0") "spec.StackDupField#chainInt(Lspec/Cell;I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainInt(Lspec/Cell;I)I:0") (achates_tv_active% "active:spec.StackDupField#chainInt(Lspec/Cell;I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainInt(Lspec/Cell;I)I:0") "spec.StackDupField#chainInt(Lspec/Cell;I)I"

achates_tv_words _root_.Ir.doc "spec.StackDupField#chainInt(Lspec/Cell;I)I"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupField#chainLong(Lspec/Cell;J)J"

achates_tv_active_leaf "active:spec.StackDupField#chainLong(Lspec/Cell;J)J:0" ["spec.StackDupField#chainLong(Lspec/Cell;J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupField#chainLong(Lspec/Cell;J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupField#chainLong(Lspec/Cell;J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupField#chainLong(Lspec/Cell;J)J:0") "spec.StackDupField#chainLong(Lspec/Cell;J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupField#chainLong(Lspec/Cell;J)J") (achates_tv_active% "active:spec.StackDupField#chainLong(Lspec/Cell;J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainLong(Lspec/Cell;J)J:0") (achates_tv_active% "active:spec.StackDupField#chainLong(Lspec/Cell;J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainLong(Lspec/Cell;J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupField#chainLong(Lspec/Cell;J)J" (achates_tv_active% "active:spec.StackDupField#chainLong(Lspec/Cell;J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupField#chainLong(Lspec/Cell;J)J" (achates_tv_active% "active:spec.StackDupField#chainLong(Lspec/Cell;J)J:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupField#chainLong(Lspec/Cell;J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupField#chainLong(Lspec/Cell;J)J"

achates_tv_route_record _root_.Ir.doc "spec.StackDupField#chainLong(Lspec/Cell;J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainLong(Lspec/Cell;J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainLong(Lspec/Cell;J)J:0") "spec.StackDupField#chainLong(Lspec/Cell;J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainLong(Lspec/Cell;J)J:0") (achates_tv_active% "active:spec.StackDupField#chainLong(Lspec/Cell;J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainLong(Lspec/Cell;J)J:0") "spec.StackDupField#chainLong(Lspec/Cell;J)J"

achates_tv_words _root_.Ir.doc "spec.StackDupField#chainLong(Lspec/Cell;J)J"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupField#chainReturn(Lspec/Cell;I)I"

achates_tv_active_leaf "active:spec.StackDupField#chainReturn(Lspec/Cell;I)I:0" ["spec.StackDupField#chainReturn(Lspec/Cell;I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupField#chainReturn(Lspec/Cell;I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupField#chainReturn(Lspec/Cell;I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupField#chainReturn(Lspec/Cell;I)I:0") "spec.StackDupField#chainReturn(Lspec/Cell;I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupField#chainReturn(Lspec/Cell;I)I") (achates_tv_active% "active:spec.StackDupField#chainReturn(Lspec/Cell;I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainReturn(Lspec/Cell;I)I:0") (achates_tv_active% "active:spec.StackDupField#chainReturn(Lspec/Cell;I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainReturn(Lspec/Cell;I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupField#chainReturn(Lspec/Cell;I)I" (achates_tv_active% "active:spec.StackDupField#chainReturn(Lspec/Cell;I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupField#chainReturn(Lspec/Cell;I)I" (achates_tv_active% "active:spec.StackDupField#chainReturn(Lspec/Cell;I)I:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupField#chainReturn(Lspec/Cell;I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupField#chainReturn(Lspec/Cell;I)I"

achates_tv_route_record _root_.Ir.doc "spec.StackDupField#chainReturn(Lspec/Cell;I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainReturn(Lspec/Cell;I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainReturn(Lspec/Cell;I)I:0") "spec.StackDupField#chainReturn(Lspec/Cell;I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainReturn(Lspec/Cell;I)I:0") (achates_tv_active% "active:spec.StackDupField#chainReturn(Lspec/Cell;I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainReturn(Lspec/Cell;I)I:0") "spec.StackDupField#chainReturn(Lspec/Cell;I)I"

achates_tv_words _root_.Ir.doc "spec.StackDupField#chainReturn(Lspec/Cell;I)I"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupField#chainReturnLong(Lspec/Cell;J)J"

achates_tv_active_leaf "active:spec.StackDupField#chainReturnLong(Lspec/Cell;J)J:0" ["spec.StackDupField#chainReturnLong(Lspec/Cell;J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupField#chainReturnLong(Lspec/Cell;J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupField#chainReturnLong(Lspec/Cell;J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupField#chainReturnLong(Lspec/Cell;J)J:0") "spec.StackDupField#chainReturnLong(Lspec/Cell;J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupField#chainReturnLong(Lspec/Cell;J)J") (achates_tv_active% "active:spec.StackDupField#chainReturnLong(Lspec/Cell;J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainReturnLong(Lspec/Cell;J)J:0") (achates_tv_active% "active:spec.StackDupField#chainReturnLong(Lspec/Cell;J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainReturnLong(Lspec/Cell;J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupField#chainReturnLong(Lspec/Cell;J)J" (achates_tv_active% "active:spec.StackDupField#chainReturnLong(Lspec/Cell;J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupField#chainReturnLong(Lspec/Cell;J)J" (achates_tv_active% "active:spec.StackDupField#chainReturnLong(Lspec/Cell;J)J:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupField#chainReturnLong(Lspec/Cell;J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupField#chainReturnLong(Lspec/Cell;J)J"

achates_tv_route_record _root_.Ir.doc "spec.StackDupField#chainReturnLong(Lspec/Cell;J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainReturnLong(Lspec/Cell;J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainReturnLong(Lspec/Cell;J)J:0") "spec.StackDupField#chainReturnLong(Lspec/Cell;J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainReturnLong(Lspec/Cell;J)J:0") (achates_tv_active% "active:spec.StackDupField#chainReturnLong(Lspec/Cell;J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainReturnLong(Lspec/Cell;J)J:0") "spec.StackDupField#chainReturnLong(Lspec/Cell;J)J"

achates_tv_words _root_.Ir.doc "spec.StackDupField#chainReturnLong(Lspec/Cell;J)J"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupField#chainTwo(Lspec/Cell;I)I"

achates_tv_active_leaf "active:spec.StackDupField#chainTwo(Lspec/Cell;I)I:0" ["spec.StackDupField#chainTwo(Lspec/Cell;I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupField#chainTwo(Lspec/Cell;I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupField#chainTwo(Lspec/Cell;I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupField#chainTwo(Lspec/Cell;I)I:0") "spec.StackDupField#chainTwo(Lspec/Cell;I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupField#chainTwo(Lspec/Cell;I)I") (achates_tv_active% "active:spec.StackDupField#chainTwo(Lspec/Cell;I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainTwo(Lspec/Cell;I)I:0") (achates_tv_active% "active:spec.StackDupField#chainTwo(Lspec/Cell;I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainTwo(Lspec/Cell;I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupField#chainTwo(Lspec/Cell;I)I" (achates_tv_active% "active:spec.StackDupField#chainTwo(Lspec/Cell;I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupField#chainTwo(Lspec/Cell;I)I" (achates_tv_active% "active:spec.StackDupField#chainTwo(Lspec/Cell;I)I:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupField#chainTwo(Lspec/Cell;I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupField#chainTwo(Lspec/Cell;I)I"

achates_tv_route_record _root_.Ir.doc "spec.StackDupField#chainTwo(Lspec/Cell;I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainTwo(Lspec/Cell;I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainTwo(Lspec/Cell;I)I:0") "spec.StackDupField#chainTwo(Lspec/Cell;I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainTwo(Lspec/Cell;I)I:0") (achates_tv_active% "active:spec.StackDupField#chainTwo(Lspec/Cell;I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainTwo(Lspec/Cell;I)I:0") "spec.StackDupField#chainTwo(Lspec/Cell;I)I"

achates_tv_words _root_.Ir.doc "spec.StackDupField#chainTwo(Lspec/Cell;I)I"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupField#chainTwoLong(Lspec/Cell;J)J"

achates_tv_active_leaf "active:spec.StackDupField#chainTwoLong(Lspec/Cell;J)J:0" ["spec.StackDupField#chainTwoLong(Lspec/Cell;J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupField#chainTwoLong(Lspec/Cell;J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupField#chainTwoLong(Lspec/Cell;J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupField#chainTwoLong(Lspec/Cell;J)J:0") "spec.StackDupField#chainTwoLong(Lspec/Cell;J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupField#chainTwoLong(Lspec/Cell;J)J") (achates_tv_active% "active:spec.StackDupField#chainTwoLong(Lspec/Cell;J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainTwoLong(Lspec/Cell;J)J:0") (achates_tv_active% "active:spec.StackDupField#chainTwoLong(Lspec/Cell;J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainTwoLong(Lspec/Cell;J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupField#chainTwoLong(Lspec/Cell;J)J" (achates_tv_active% "active:spec.StackDupField#chainTwoLong(Lspec/Cell;J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupField#chainTwoLong(Lspec/Cell;J)J" (achates_tv_active% "active:spec.StackDupField#chainTwoLong(Lspec/Cell;J)J:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupField#chainTwoLong(Lspec/Cell;J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupField#chainTwoLong(Lspec/Cell;J)J"

achates_tv_route_record _root_.Ir.doc "spec.StackDupField#chainTwoLong(Lspec/Cell;J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainTwoLong(Lspec/Cell;J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainTwoLong(Lspec/Cell;J)J:0") "spec.StackDupField#chainTwoLong(Lspec/Cell;J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainTwoLong(Lspec/Cell;J)J:0") (achates_tv_active% "active:spec.StackDupField#chainTwoLong(Lspec/Cell;J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#chainTwoLong(Lspec/Cell;J)J:0") "spec.StackDupField#chainTwoLong(Lspec/Cell;J)J"

achates_tv_words _root_.Ir.doc "spec.StackDupField#chainTwoLong(Lspec/Cell;J)J"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupField#compound(Lspec/Cell;I)V"

achates_tv_active_leaf "active:spec.StackDupField#compound(Lspec/Cell;I)V:0" ["spec.StackDupField#compound(Lspec/Cell;I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupField#compound(Lspec/Cell;I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupField#compound(Lspec/Cell;I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupField#compound(Lspec/Cell;I)V:0") "spec.StackDupField#compound(Lspec/Cell;I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupField#compound(Lspec/Cell;I)V") (achates_tv_active% "active:spec.StackDupField#compound(Lspec/Cell;I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#compound(Lspec/Cell;I)V:0") (achates_tv_active% "active:spec.StackDupField#compound(Lspec/Cell;I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#compound(Lspec/Cell;I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupField#compound(Lspec/Cell;I)V" (achates_tv_active% "active:spec.StackDupField#compound(Lspec/Cell;I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupField#compound(Lspec/Cell;I)V" (achates_tv_active% "active:spec.StackDupField#compound(Lspec/Cell;I)V:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupField#compound(Lspec/Cell;I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupField#compound(Lspec/Cell;I)V"

achates_tv_route_record _root_.Ir.doc "spec.StackDupField#compound(Lspec/Cell;I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#compound(Lspec/Cell;I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#compound(Lspec/Cell;I)V:0") "spec.StackDupField#compound(Lspec/Cell;I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#compound(Lspec/Cell;I)V:0") (achates_tv_active% "active:spec.StackDupField#compound(Lspec/Cell;I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#compound(Lspec/Cell;I)V:0") "spec.StackDupField#compound(Lspec/Cell;I)V"

achates_tv_words _root_.Ir.doc "spec.StackDupField#compound(Lspec/Cell;I)V"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupField#compoundLong(Lspec/Cell;J)V"

achates_tv_active_leaf "active:spec.StackDupField#compoundLong(Lspec/Cell;J)V:0" ["spec.StackDupField#compoundLong(Lspec/Cell;J)V"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupField#compoundLong(Lspec/Cell;J)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupField#compoundLong(Lspec/Cell;J)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupField#compoundLong(Lspec/Cell;J)V:0") "spec.StackDupField#compoundLong(Lspec/Cell;J)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupField#compoundLong(Lspec/Cell;J)V") (achates_tv_active% "active:spec.StackDupField#compoundLong(Lspec/Cell;J)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#compoundLong(Lspec/Cell;J)V:0") (achates_tv_active% "active:spec.StackDupField#compoundLong(Lspec/Cell;J)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#compoundLong(Lspec/Cell;J)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupField#compoundLong(Lspec/Cell;J)V" (achates_tv_active% "active:spec.StackDupField#compoundLong(Lspec/Cell;J)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupField#compoundLong(Lspec/Cell;J)V" (achates_tv_active% "active:spec.StackDupField#compoundLong(Lspec/Cell;J)V:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupField#compoundLong(Lspec/Cell;J)V"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupField#compoundLong(Lspec/Cell;J)V"

achates_tv_route_record _root_.Ir.doc "spec.StackDupField#compoundLong(Lspec/Cell;J)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#compoundLong(Lspec/Cell;J)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#compoundLong(Lspec/Cell;J)V:0") "spec.StackDupField#compoundLong(Lspec/Cell;J)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#compoundLong(Lspec/Cell;J)V:0") (achates_tv_active% "active:spec.StackDupField#compoundLong(Lspec/Cell;J)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#compoundLong(Lspec/Cell;J)V:0") "spec.StackDupField#compoundLong(Lspec/Cell;J)V"

achates_tv_words _root_.Ir.doc "spec.StackDupField#compoundLong(Lspec/Cell;J)V"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupField#compoundValue(Lspec/Cell;I)I"

achates_tv_active_leaf "active:spec.StackDupField#compoundValue(Lspec/Cell;I)I:0" ["spec.StackDupField#compoundValue(Lspec/Cell;I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupField#compoundValue(Lspec/Cell;I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupField#compoundValue(Lspec/Cell;I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupField#compoundValue(Lspec/Cell;I)I:0") "spec.StackDupField#compoundValue(Lspec/Cell;I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupField#compoundValue(Lspec/Cell;I)I") (achates_tv_active% "active:spec.StackDupField#compoundValue(Lspec/Cell;I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#compoundValue(Lspec/Cell;I)I:0") (achates_tv_active% "active:spec.StackDupField#compoundValue(Lspec/Cell;I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#compoundValue(Lspec/Cell;I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupField#compoundValue(Lspec/Cell;I)I" (achates_tv_active% "active:spec.StackDupField#compoundValue(Lspec/Cell;I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupField#compoundValue(Lspec/Cell;I)I" (achates_tv_active% "active:spec.StackDupField#compoundValue(Lspec/Cell;I)I:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupField#compoundValue(Lspec/Cell;I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupField#compoundValue(Lspec/Cell;I)I"

achates_tv_route_record _root_.Ir.doc "spec.StackDupField#compoundValue(Lspec/Cell;I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#compoundValue(Lspec/Cell;I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#compoundValue(Lspec/Cell;I)I:0") "spec.StackDupField#compoundValue(Lspec/Cell;I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#compoundValue(Lspec/Cell;I)I:0") (achates_tv_active% "active:spec.StackDupField#compoundValue(Lspec/Cell;I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#compoundValue(Lspec/Cell;I)I:0") "spec.StackDupField#compoundValue(Lspec/Cell;I)I"

achates_tv_words _root_.Ir.doc "spec.StackDupField#compoundValue(Lspec/Cell;I)I"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupField#compoundValueLong(Lspec/Cell;J)J"

achates_tv_active_leaf "active:spec.StackDupField#compoundValueLong(Lspec/Cell;J)J:0" ["spec.StackDupField#compoundValueLong(Lspec/Cell;J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupField#compoundValueLong(Lspec/Cell;J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupField#compoundValueLong(Lspec/Cell;J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupField#compoundValueLong(Lspec/Cell;J)J:0") "spec.StackDupField#compoundValueLong(Lspec/Cell;J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupField#compoundValueLong(Lspec/Cell;J)J") (achates_tv_active% "active:spec.StackDupField#compoundValueLong(Lspec/Cell;J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#compoundValueLong(Lspec/Cell;J)J:0") (achates_tv_active% "active:spec.StackDupField#compoundValueLong(Lspec/Cell;J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#compoundValueLong(Lspec/Cell;J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupField#compoundValueLong(Lspec/Cell;J)J" (achates_tv_active% "active:spec.StackDupField#compoundValueLong(Lspec/Cell;J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupField#compoundValueLong(Lspec/Cell;J)J" (achates_tv_active% "active:spec.StackDupField#compoundValueLong(Lspec/Cell;J)J:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupField#compoundValueLong(Lspec/Cell;J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupField#compoundValueLong(Lspec/Cell;J)J"

achates_tv_route_record _root_.Ir.doc "spec.StackDupField#compoundValueLong(Lspec/Cell;J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#compoundValueLong(Lspec/Cell;J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#compoundValueLong(Lspec/Cell;J)J:0") "spec.StackDupField#compoundValueLong(Lspec/Cell;J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#compoundValueLong(Lspec/Cell;J)J:0") (achates_tv_active% "active:spec.StackDupField#compoundValueLong(Lspec/Cell;J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#compoundValueLong(Lspec/Cell;J)J:0") "spec.StackDupField#compoundValueLong(Lspec/Cell;J)J"

achates_tv_words _root_.Ir.doc "spec.StackDupField#compoundValueLong(Lspec/Cell;J)J"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupField#postDec(Lspec/Cell;)I"

achates_tv_active_leaf "active:spec.StackDupField#postDec(Lspec/Cell;)I:0" ["spec.StackDupField#postDec(Lspec/Cell;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupField#postDec(Lspec/Cell;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupField#postDec(Lspec/Cell;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupField#postDec(Lspec/Cell;)I:0") "spec.StackDupField#postDec(Lspec/Cell;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupField#postDec(Lspec/Cell;)I") (achates_tv_active% "active:spec.StackDupField#postDec(Lspec/Cell;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#postDec(Lspec/Cell;)I:0") (achates_tv_active% "active:spec.StackDupField#postDec(Lspec/Cell;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#postDec(Lspec/Cell;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupField#postDec(Lspec/Cell;)I" (achates_tv_active% "active:spec.StackDupField#postDec(Lspec/Cell;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupField#postDec(Lspec/Cell;)I" (achates_tv_active% "active:spec.StackDupField#postDec(Lspec/Cell;)I:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupField#postDec(Lspec/Cell;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupField#postDec(Lspec/Cell;)I"

achates_tv_route_record _root_.Ir.doc "spec.StackDupField#postDec(Lspec/Cell;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#postDec(Lspec/Cell;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#postDec(Lspec/Cell;)I:0") "spec.StackDupField#postDec(Lspec/Cell;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#postDec(Lspec/Cell;)I:0") (achates_tv_active% "active:spec.StackDupField#postDec(Lspec/Cell;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#postDec(Lspec/Cell;)I:0") "spec.StackDupField#postDec(Lspec/Cell;)I"

achates_tv_words _root_.Ir.doc "spec.StackDupField#postDec(Lspec/Cell;)I"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupField#postInc(Lspec/Cell;)I"

achates_tv_active_leaf "active:spec.StackDupField#postInc(Lspec/Cell;)I:0" ["spec.StackDupField#postInc(Lspec/Cell;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupField#postInc(Lspec/Cell;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupField#postInc(Lspec/Cell;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupField#postInc(Lspec/Cell;)I:0") "spec.StackDupField#postInc(Lspec/Cell;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupField#postInc(Lspec/Cell;)I") (achates_tv_active% "active:spec.StackDupField#postInc(Lspec/Cell;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#postInc(Lspec/Cell;)I:0") (achates_tv_active% "active:spec.StackDupField#postInc(Lspec/Cell;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#postInc(Lspec/Cell;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupField#postInc(Lspec/Cell;)I" (achates_tv_active% "active:spec.StackDupField#postInc(Lspec/Cell;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupField#postInc(Lspec/Cell;)I" (achates_tv_active% "active:spec.StackDupField#postInc(Lspec/Cell;)I:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupField#postInc(Lspec/Cell;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupField#postInc(Lspec/Cell;)I"

achates_tv_route_record _root_.Ir.doc "spec.StackDupField#postInc(Lspec/Cell;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#postInc(Lspec/Cell;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#postInc(Lspec/Cell;)I:0") "spec.StackDupField#postInc(Lspec/Cell;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#postInc(Lspec/Cell;)I:0") (achates_tv_active% "active:spec.StackDupField#postInc(Lspec/Cell;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#postInc(Lspec/Cell;)I:0") "spec.StackDupField#postInc(Lspec/Cell;)I"

achates_tv_words _root_.Ir.doc "spec.StackDupField#postInc(Lspec/Cell;)I"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupField#postIncLong(Lspec/Cell;)J"

achates_tv_active_leaf "active:spec.StackDupField#postIncLong(Lspec/Cell;)J:0" ["spec.StackDupField#postIncLong(Lspec/Cell;)J"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupField#postIncLong(Lspec/Cell;)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupField#postIncLong(Lspec/Cell;)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupField#postIncLong(Lspec/Cell;)J:0") "spec.StackDupField#postIncLong(Lspec/Cell;)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupField#postIncLong(Lspec/Cell;)J") (achates_tv_active% "active:spec.StackDupField#postIncLong(Lspec/Cell;)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#postIncLong(Lspec/Cell;)J:0") (achates_tv_active% "active:spec.StackDupField#postIncLong(Lspec/Cell;)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#postIncLong(Lspec/Cell;)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupField#postIncLong(Lspec/Cell;)J" (achates_tv_active% "active:spec.StackDupField#postIncLong(Lspec/Cell;)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupField#postIncLong(Lspec/Cell;)J" (achates_tv_active% "active:spec.StackDupField#postIncLong(Lspec/Cell;)J:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupField#postIncLong(Lspec/Cell;)J"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupField#postIncLong(Lspec/Cell;)J"

achates_tv_route_record _root_.Ir.doc "spec.StackDupField#postIncLong(Lspec/Cell;)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#postIncLong(Lspec/Cell;)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#postIncLong(Lspec/Cell;)J:0") "spec.StackDupField#postIncLong(Lspec/Cell;)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#postIncLong(Lspec/Cell;)J:0") (achates_tv_active% "active:spec.StackDupField#postIncLong(Lspec/Cell;)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#postIncLong(Lspec/Cell;)J:0") "spec.StackDupField#postIncLong(Lspec/Cell;)J"

achates_tv_words _root_.Ir.doc "spec.StackDupField#postIncLong(Lspec/Cell;)J"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupField#preDecLong(Lspec/Cell;)J"

achates_tv_active_leaf "active:spec.StackDupField#preDecLong(Lspec/Cell;)J:0" ["spec.StackDupField#preDecLong(Lspec/Cell;)J"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupField#preDecLong(Lspec/Cell;)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupField#preDecLong(Lspec/Cell;)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupField#preDecLong(Lspec/Cell;)J:0") "spec.StackDupField#preDecLong(Lspec/Cell;)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupField#preDecLong(Lspec/Cell;)J") (achates_tv_active% "active:spec.StackDupField#preDecLong(Lspec/Cell;)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#preDecLong(Lspec/Cell;)J:0") (achates_tv_active% "active:spec.StackDupField#preDecLong(Lspec/Cell;)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#preDecLong(Lspec/Cell;)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupField#preDecLong(Lspec/Cell;)J" (achates_tv_active% "active:spec.StackDupField#preDecLong(Lspec/Cell;)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupField#preDecLong(Lspec/Cell;)J" (achates_tv_active% "active:spec.StackDupField#preDecLong(Lspec/Cell;)J:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupField#preDecLong(Lspec/Cell;)J"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupField#preDecLong(Lspec/Cell;)J"

achates_tv_route_record _root_.Ir.doc "spec.StackDupField#preDecLong(Lspec/Cell;)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#preDecLong(Lspec/Cell;)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#preDecLong(Lspec/Cell;)J:0") "spec.StackDupField#preDecLong(Lspec/Cell;)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#preDecLong(Lspec/Cell;)J:0") (achates_tv_active% "active:spec.StackDupField#preDecLong(Lspec/Cell;)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#preDecLong(Lspec/Cell;)J:0") "spec.StackDupField#preDecLong(Lspec/Cell;)J"

achates_tv_words _root_.Ir.doc "spec.StackDupField#preDecLong(Lspec/Cell;)J"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupField#preInc(Lspec/Cell;)I"

achates_tv_active_leaf "active:spec.StackDupField#preInc(Lspec/Cell;)I:0" ["spec.StackDupField#preInc(Lspec/Cell;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupField#preInc(Lspec/Cell;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupField#preInc(Lspec/Cell;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupField#preInc(Lspec/Cell;)I:0") "spec.StackDupField#preInc(Lspec/Cell;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupField#preInc(Lspec/Cell;)I") (achates_tv_active% "active:spec.StackDupField#preInc(Lspec/Cell;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#preInc(Lspec/Cell;)I:0") (achates_tv_active% "active:spec.StackDupField#preInc(Lspec/Cell;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#preInc(Lspec/Cell;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupField#preInc(Lspec/Cell;)I" (achates_tv_active% "active:spec.StackDupField#preInc(Lspec/Cell;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupField#preInc(Lspec/Cell;)I" (achates_tv_active% "active:spec.StackDupField#preInc(Lspec/Cell;)I:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupField#preInc(Lspec/Cell;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupField#preInc(Lspec/Cell;)I"

achates_tv_route_record _root_.Ir.doc "spec.StackDupField#preInc(Lspec/Cell;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#preInc(Lspec/Cell;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#preInc(Lspec/Cell;)I:0") "spec.StackDupField#preInc(Lspec/Cell;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#preInc(Lspec/Cell;)I:0") (achates_tv_active% "active:spec.StackDupField#preInc(Lspec/Cell;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupField#preInc(Lspec/Cell;)I:0") "spec.StackDupField#preInc(Lspec/Cell;)I"

achates_tv_words _root_.Ir.doc "spec.StackDupField#preInc(Lspec/Cell;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "spec.Cell"

achates_tv_subclass_index _root_.Ir.doc "spec.Cell"

achates_tv_class_node_index _root_.Ir.doc "spec.Cell"

achates_tv_class_last _root_.Ir.doc "spec.Cell"

achates_tv_tree_root _root_.Ir.doc "spec.Cell"

achates_tv_class_fields _root_.Ir.doc "spec.Cell"

achates_tv_class_names _root_.Ir.doc "spec.Cell"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Cell"

achates_tv_variant_selected _root_.Ir.doc "spec.Cell"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Cell"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Cell"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "spec.Cell"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Cell"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupField#chainByte(Lspec/Cell;I)B" _root_.spec.StackDupField.chainByte

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupField#chainInt(Lspec/Cell;I)I" _root_.spec.StackDupField.chainInt

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupField#chainLong(Lspec/Cell;J)J" _root_.spec.StackDupField.chainLong

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupField#chainReturn(Lspec/Cell;I)I" _root_.spec.StackDupField.chainReturn

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupField#chainReturnLong(Lspec/Cell;J)J" _root_.spec.StackDupField.chainReturnLong

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupField#chainTwo(Lspec/Cell;I)I" _root_.spec.StackDupField.chainTwo

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupField#chainTwoLong(Lspec/Cell;J)J" _root_.spec.StackDupField.chainTwoLong

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupField#compound(Lspec/Cell;I)V" _root_.spec.StackDupField.compound

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupField#compoundLong(Lspec/Cell;J)V" _root_.spec.StackDupField.compoundLong

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupField#compoundValue(Lspec/Cell;I)I" _root_.spec.StackDupField.compoundValue

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupField#compoundValueLong(Lspec/Cell;J)J" _root_.spec.StackDupField.compoundValueLong

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupField#postDec(Lspec/Cell;)I" _root_.spec.StackDupField.postDec

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupField#postInc(Lspec/Cell;)I" _root_.spec.StackDupField.postInc

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupField#postIncLong(Lspec/Cell;)J" _root_.spec.StackDupField.postIncLong

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupField#preDecLong(Lspec/Cell;)J" _root_.spec.StackDupField.preDecLong

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupField#preInc(Lspec/Cell;)I" _root_.spec.StackDupField.preInc

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#chainByte(Lspec/Cell;I)B" _root_.spec.StackDupField.chainByte _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#chainByte(Lspec/Cell;I)B" _root_.spec.StackDupField.chainByte _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupField#chainByte(Lspec/Cell;I)B"
-- tv-kinds: expr.conv,expr.load,op.i2b,op.toByte,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.J,type.cls,written-parameter
-- tv-covered: yes
theorem spec.StackDupField.chainByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupField#chainByte(Lspec/Cell;I)B" _root_.spec.StackDupField.chainByte [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#chainInt(Lspec/Cell;I)I" _root_.spec.StackDupField.chainInt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#chainInt(Lspec/Cell;I)I" _root_.spec.StackDupField.chainInt _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupField#chainInt(Lspec/Cell;I)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.J,type.cls,written-parameter
-- tv-covered: yes
theorem spec.StackDupField.chainInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupField#chainInt(Lspec/Cell;I)I" _root_.spec.StackDupField.chainInt [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#chainLong(Lspec/Cell;J)J" _root_.spec.StackDupField.chainLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#chainLong(Lspec/Cell;J)J" _root_.spec.StackDupField.chainLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupField#chainLong(Lspec/Cell;J)J"
-- tv-kinds: expr.binop,expr.load,op.lxor,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.J,type.cls,written-parameter
-- tv-covered: yes
theorem spec.StackDupField.chainLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupField#chainLong(Lspec/Cell;J)J" _root_.spec.StackDupField.chainLong [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#chainReturn(Lspec/Cell;I)I" _root_.spec.StackDupField.chainReturn _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#chainReturn(Lspec/Cell;I)I" _root_.spec.StackDupField.chainReturn _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupField#chainReturn(Lspec/Cell;I)I"
-- tv-kinds: expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.J,type.cls,written-parameter
-- tv-covered: yes
theorem spec.StackDupField.chainReturn.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupField#chainReturn(Lspec/Cell;I)I" _root_.spec.StackDupField.chainReturn [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#chainReturnLong(Lspec/Cell;J)J" _root_.spec.StackDupField.chainReturnLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#chainReturnLong(Lspec/Cell;J)J" _root_.spec.StackDupField.chainReturnLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupField#chainReturnLong(Lspec/Cell;J)J"
-- tv-kinds: expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.J,type.cls,written-parameter
-- tv-covered: yes
theorem spec.StackDupField.chainReturnLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupField#chainReturnLong(Lspec/Cell;J)J" _root_.spec.StackDupField.chainReturnLong [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#chainTwo(Lspec/Cell;I)I" _root_.spec.StackDupField.chainTwo _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#chainTwo(Lspec/Cell;I)I" _root_.spec.StackDupField.chainTwo _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupField#chainTwo(Lspec/Cell;I)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.J,type.cls,written-parameter
-- tv-covered: yes
theorem spec.StackDupField.chainTwo.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupField#chainTwo(Lspec/Cell;I)I" _root_.spec.StackDupField.chainTwo [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#chainTwoLong(Lspec/Cell;J)J" _root_.spec.StackDupField.chainTwoLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#chainTwoLong(Lspec/Cell;J)J" _root_.spec.StackDupField.chainTwoLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupField#chainTwoLong(Lspec/Cell;J)J"
-- tv-kinds: expr.binop,expr.load,op.lsub,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.J,type.cls,written-parameter
-- tv-covered: yes
theorem spec.StackDupField.chainTwoLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupField#chainTwoLong(Lspec/Cell;J)J" _root_.spec.StackDupField.chainTwoLong [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#compound(Lspec/Cell;I)V" _root_.spec.StackDupField.compound _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#compound(Lspec/Cell;I)V" _root_.spec.StackDupField.compound _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupField#compound(Lspec/Cell;I)V"
-- tv-kinds: expr.binop,expr.load,op.iadd,op.isub,op.ixor,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.J,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.StackDupField.compound.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupField#compound(Lspec/Cell;I)V" _root_.spec.StackDupField.compound [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#compoundLong(Lspec/Cell;J)V" _root_.spec.StackDupField.compoundLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#compoundLong(Lspec/Cell;J)V" _root_.spec.StackDupField.compoundLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupField#compoundLong(Lspec/Cell;J)V"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,op.lor,op.lshl,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.J,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.StackDupField.compoundLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupField#compoundLong(Lspec/Cell;J)V" _root_.spec.StackDupField.compoundLong [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#compoundValue(Lspec/Cell;I)I" _root_.spec.StackDupField.compoundValue _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#compoundValue(Lspec/Cell;I)I" _root_.spec.StackDupField.compoundValue _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupField#compoundValue(Lspec/Cell;I)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.J,type.cls,written-parameter
-- tv-covered: yes
theorem spec.StackDupField.compoundValue.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupField#compoundValue(Lspec/Cell;I)I" _root_.spec.StackDupField.compoundValue [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#compoundValueLong(Lspec/Cell;J)J" _root_.spec.StackDupField.compoundValueLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#compoundValueLong(Lspec/Cell;J)J" _root_.spec.StackDupField.compoundValueLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupField#compoundValueLong(Lspec/Cell;J)J"
-- tv-kinds: expr.binop,expr.load,op.ladd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.J,type.cls,written-parameter
-- tv-covered: yes
theorem spec.StackDupField.compoundValueLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupField#compoundValueLong(Lspec/Cell;J)J" _root_.spec.StackDupField.compoundValueLong [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#postDec(Lspec/Cell;)I" _root_.spec.StackDupField.postDec _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#postDec(Lspec/Cell;)I" _root_.spec.StackDupField.postDec _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupField#postDec(Lspec/Cell;)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.isub,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.J,type.cls,written-parameter
-- tv-covered: yes
theorem spec.StackDupField.postDec.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupField#postDec(Lspec/Cell;)I" _root_.spec.StackDupField.postDec [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#postInc(Lspec/Cell;)I" _root_.spec.StackDupField.postInc _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#postInc(Lspec/Cell;)I" _root_.spec.StackDupField.postInc _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupField#postInc(Lspec/Cell;)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.J,type.cls,written-parameter
-- tv-covered: yes
theorem spec.StackDupField.postInc.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupField#postInc(Lspec/Cell;)I" _root_.spec.StackDupField.postInc [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#postIncLong(Lspec/Cell;)J" _root_.spec.StackDupField.postIncLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#postIncLong(Lspec/Cell;)J" _root_.spec.StackDupField.postIncLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupField#postIncLong(Lspec/Cell;)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.J,type.cls,written-parameter
-- tv-covered: yes
theorem spec.StackDupField.postIncLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupField#postIncLong(Lspec/Cell;)J" _root_.spec.StackDupField.postIncLong [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#preDecLong(Lspec/Cell;)J" _root_.spec.StackDupField.preDecLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#preDecLong(Lspec/Cell;)J" _root_.spec.StackDupField.preDecLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupField#preDecLong(Lspec/Cell;)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lsub,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.J,type.cls,written-parameter
-- tv-covered: yes
theorem spec.StackDupField.preDecLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupField#preDecLong(Lspec/Cell;)J" _root_.spec.StackDupField.preDecLong [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#preInc(Lspec/Cell;)I" _root_.spec.StackDupField.preInc _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupField#preInc(Lspec/Cell;)I" _root_.spec.StackDupField.preInc _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupField#preInc(Lspec/Cell;)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.J,type.cls,written-parameter
-- tv-covered: yes
theorem spec.StackDupField.preInc.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupField#preInc(Lspec/Cell;)I" _root_.spec.StackDupField.preInc [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
