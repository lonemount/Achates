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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 14 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 32

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtIntrinsicsNoopKt#cell([[III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtIntrinsicsNoopKt#firstBool([Z)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtIntrinsicsNoopKt#firstByte([B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtIntrinsicsNoopKt#firstChar([C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtIntrinsicsNoopKt#firstInt([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtIntrinsicsNoopKt#firstLong([J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtIntrinsicsNoopKt#firstShort([S)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtIntrinsicsNoopKt#ignored([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtIntrinsicsNoopKt#ignoredTwo([I[J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtIntrinsicsNoopKt#lengthOnly([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtIntrinsicsNoopKt#mixed(I[IJ[J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtIntrinsicsNoopKt#privateFirst([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtIntrinsicsNoopKt#setCell([[IIII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtIntrinsicsNoopKt#setFirst([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtIntrinsicsNoopKt#setFirstByte([BI)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtIntrinsicsNoopKt#setFirstLong([JJ)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtIntrinsicsNoopKt#sumFirst([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtIntrinsicsNoopKt#twoArrays([I[I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#cell([[III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#firstBool([Z)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#firstByte([B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#firstChar([C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#firstInt([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#firstLong([J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#firstShort([S)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#ignored([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#ignoredTwo([I[J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#lengthOnly([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#mixed(I[IJ[J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#privateFirst([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#setCell([[IIII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#setFirst([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#setFirstByte([BI)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#setFirstLong([JJ)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#sumFirst([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#twoArrays([I[I)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtIntrinsicsNoopKt#cell([[III)I"

achates_tv_active_leaf "active:spec.KtIntrinsicsNoopKt#cell([[III)I:0" ["spec.KtIntrinsicsNoopKt#cell([[III)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#cell([[III)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#cell([[III)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#cell([[III)I:0") "spec.KtIntrinsicsNoopKt#cell([[III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtIntrinsicsNoopKt#cell([[III)I") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#cell([[III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#cell([[III)I:0") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#cell([[III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#cell([[III)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtIntrinsicsNoopKt#cell([[III)I" (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#cell([[III)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtIntrinsicsNoopKt#cell([[III)I" (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#cell([[III)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtIntrinsicsNoopKt#cell([[III)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtIntrinsicsNoopKt#cell([[III)I"

achates_tv_route_record _root_.Ir.doc "spec.KtIntrinsicsNoopKt#cell([[III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#cell([[III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#cell([[III)I:0") "spec.KtIntrinsicsNoopKt#cell([[III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#cell([[III)I:0") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#cell([[III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#cell([[III)I:0") "spec.KtIntrinsicsNoopKt#cell([[III)I"

achates_tv_words _root_.Ir.doc "spec.KtIntrinsicsNoopKt#cell([[III)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstBool([Z)Z"

achates_tv_active_leaf "active:spec.KtIntrinsicsNoopKt#firstBool([Z)Z:0" ["spec.KtIntrinsicsNoopKt#firstBool([Z)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstBool([Z)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstBool([Z)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstBool([Z)Z:0") "spec.KtIntrinsicsNoopKt#firstBool([Z)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstBool([Z)Z") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstBool([Z)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstBool([Z)Z:0") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstBool([Z)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstBool([Z)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstBool([Z)Z" (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstBool([Z)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstBool([Z)Z" (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstBool([Z)Z:0")

achates_tv_reads _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstBool([Z)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstBool([Z)Z"

achates_tv_route_record _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstBool([Z)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstBool([Z)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstBool([Z)Z:0") "spec.KtIntrinsicsNoopKt#firstBool([Z)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstBool([Z)Z:0") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstBool([Z)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstBool([Z)Z:0") "spec.KtIntrinsicsNoopKt#firstBool([Z)Z"

achates_tv_words _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstBool([Z)Z"

achates_tv_activation_root _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstByte([B)I"

achates_tv_active_leaf "active:spec.KtIntrinsicsNoopKt#firstByte([B)I:0" ["spec.KtIntrinsicsNoopKt#firstByte([B)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstByte([B)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstByte([B)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstByte([B)I:0") "spec.KtIntrinsicsNoopKt#firstByte([B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstByte([B)I") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstByte([B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstByte([B)I:0") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstByte([B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstByte([B)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstByte([B)I" (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstByte([B)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstByte([B)I" (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstByte([B)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstByte([B)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstByte([B)I"

achates_tv_route_record _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstByte([B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstByte([B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstByte([B)I:0") "spec.KtIntrinsicsNoopKt#firstByte([B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstByte([B)I:0") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstByte([B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstByte([B)I:0") "spec.KtIntrinsicsNoopKt#firstByte([B)I"

achates_tv_words _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstByte([B)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstChar([C)I"

achates_tv_active_leaf "active:spec.KtIntrinsicsNoopKt#firstChar([C)I:0" ["spec.KtIntrinsicsNoopKt#firstChar([C)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstChar([C)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstChar([C)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstChar([C)I:0") "spec.KtIntrinsicsNoopKt#firstChar([C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstChar([C)I") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstChar([C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstChar([C)I:0") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstChar([C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstChar([C)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstChar([C)I" (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstChar([C)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstChar([C)I" (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstChar([C)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstChar([C)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstChar([C)I"

achates_tv_route_record _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstChar([C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstChar([C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstChar([C)I:0") "spec.KtIntrinsicsNoopKt#firstChar([C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstChar([C)I:0") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstChar([C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstChar([C)I:0") "spec.KtIntrinsicsNoopKt#firstChar([C)I"

achates_tv_words _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstChar([C)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstInt([I)I"

achates_tv_active_leaf "active:spec.KtIntrinsicsNoopKt#firstInt([I)I:0" ["spec.KtIntrinsicsNoopKt#firstInt([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstInt([I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstInt([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstInt([I)I:0") "spec.KtIntrinsicsNoopKt#firstInt([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstInt([I)I") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstInt([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstInt([I)I:0") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstInt([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstInt([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstInt([I)I" (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstInt([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstInt([I)I" (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstInt([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstInt([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstInt([I)I"

achates_tv_route_record _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstInt([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstInt([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstInt([I)I:0") "spec.KtIntrinsicsNoopKt#firstInt([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstInt([I)I:0") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstInt([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstInt([I)I:0") "spec.KtIntrinsicsNoopKt#firstInt([I)I"

achates_tv_words _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstInt([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstLong([J)J"

achates_tv_active_leaf "active:spec.KtIntrinsicsNoopKt#firstLong([J)J:0" ["spec.KtIntrinsicsNoopKt#firstLong([J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstLong([J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstLong([J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstLong([J)J:0") "spec.KtIntrinsicsNoopKt#firstLong([J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstLong([J)J") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstLong([J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstLong([J)J:0") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstLong([J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstLong([J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstLong([J)J" (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstLong([J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstLong([J)J" (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstLong([J)J:0")

achates_tv_reads _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstLong([J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstLong([J)J"

achates_tv_route_record _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstLong([J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstLong([J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstLong([J)J:0") "spec.KtIntrinsicsNoopKt#firstLong([J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstLong([J)J:0") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstLong([J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstLong([J)J:0") "spec.KtIntrinsicsNoopKt#firstLong([J)J"

achates_tv_words _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstLong([J)J"

achates_tv_activation_root _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstShort([S)I"

achates_tv_active_leaf "active:spec.KtIntrinsicsNoopKt#firstShort([S)I:0" ["spec.KtIntrinsicsNoopKt#firstShort([S)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstShort([S)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstShort([S)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstShort([S)I:0") "spec.KtIntrinsicsNoopKt#firstShort([S)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstShort([S)I") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstShort([S)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstShort([S)I:0") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstShort([S)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstShort([S)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstShort([S)I" (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstShort([S)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstShort([S)I" (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstShort([S)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstShort([S)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstShort([S)I"

achates_tv_route_record _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstShort([S)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstShort([S)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstShort([S)I:0") "spec.KtIntrinsicsNoopKt#firstShort([S)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstShort([S)I:0") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstShort([S)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#firstShort([S)I:0") "spec.KtIntrinsicsNoopKt#firstShort([S)I"

achates_tv_words _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstShort([S)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtIntrinsicsNoopKt#ignored([I)I"

achates_tv_active_leaf "active:spec.KtIntrinsicsNoopKt#ignored([I)I:0" ["spec.KtIntrinsicsNoopKt#ignored([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#ignored([I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#ignored([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#ignored([I)I:0") "spec.KtIntrinsicsNoopKt#ignored([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtIntrinsicsNoopKt#ignored([I)I") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#ignored([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#ignored([I)I:0") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#ignored([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#ignored([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtIntrinsicsNoopKt#ignored([I)I" (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#ignored([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtIntrinsicsNoopKt#ignored([I)I" (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#ignored([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtIntrinsicsNoopKt#ignored([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtIntrinsicsNoopKt#ignored([I)I"

achates_tv_route_record _root_.Ir.doc "spec.KtIntrinsicsNoopKt#ignored([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#ignored([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#ignored([I)I:0") "spec.KtIntrinsicsNoopKt#ignored([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#ignored([I)I:0") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#ignored([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#ignored([I)I:0") "spec.KtIntrinsicsNoopKt#ignored([I)I"

achates_tv_words _root_.Ir.doc "spec.KtIntrinsicsNoopKt#ignored([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtIntrinsicsNoopKt#ignoredTwo([I[J)I"

achates_tv_active_leaf "active:spec.KtIntrinsicsNoopKt#ignoredTwo([I[J)I:0" ["spec.KtIntrinsicsNoopKt#ignoredTwo([I[J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#ignoredTwo([I[J)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#ignoredTwo([I[J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#ignoredTwo([I[J)I:0") "spec.KtIntrinsicsNoopKt#ignoredTwo([I[J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtIntrinsicsNoopKt#ignoredTwo([I[J)I") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#ignoredTwo([I[J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#ignoredTwo([I[J)I:0") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#ignoredTwo([I[J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#ignoredTwo([I[J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtIntrinsicsNoopKt#ignoredTwo([I[J)I" (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#ignoredTwo([I[J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtIntrinsicsNoopKt#ignoredTwo([I[J)I" (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#ignoredTwo([I[J)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtIntrinsicsNoopKt#ignoredTwo([I[J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtIntrinsicsNoopKt#ignoredTwo([I[J)I"

achates_tv_route_record _root_.Ir.doc "spec.KtIntrinsicsNoopKt#ignoredTwo([I[J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#ignoredTwo([I[J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#ignoredTwo([I[J)I:0") "spec.KtIntrinsicsNoopKt#ignoredTwo([I[J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#ignoredTwo([I[J)I:0") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#ignoredTwo([I[J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#ignoredTwo([I[J)I:0") "spec.KtIntrinsicsNoopKt#ignoredTwo([I[J)I"

achates_tv_words _root_.Ir.doc "spec.KtIntrinsicsNoopKt#ignoredTwo([I[J)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtIntrinsicsNoopKt#lengthOnly([I)I"

achates_tv_active_leaf "active:spec.KtIntrinsicsNoopKt#lengthOnly([I)I:0" ["spec.KtIntrinsicsNoopKt#lengthOnly([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#lengthOnly([I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#lengthOnly([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#lengthOnly([I)I:0") "spec.KtIntrinsicsNoopKt#lengthOnly([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtIntrinsicsNoopKt#lengthOnly([I)I") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#lengthOnly([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#lengthOnly([I)I:0") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#lengthOnly([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#lengthOnly([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtIntrinsicsNoopKt#lengthOnly([I)I" (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#lengthOnly([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtIntrinsicsNoopKt#lengthOnly([I)I" (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#lengthOnly([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtIntrinsicsNoopKt#lengthOnly([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtIntrinsicsNoopKt#lengthOnly([I)I"

achates_tv_route_record _root_.Ir.doc "spec.KtIntrinsicsNoopKt#lengthOnly([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#lengthOnly([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#lengthOnly([I)I:0") "spec.KtIntrinsicsNoopKt#lengthOnly([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#lengthOnly([I)I:0") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#lengthOnly([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#lengthOnly([I)I:0") "spec.KtIntrinsicsNoopKt#lengthOnly([I)I"

achates_tv_words _root_.Ir.doc "spec.KtIntrinsicsNoopKt#lengthOnly([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtIntrinsicsNoopKt#mixed(I[IJ[J)J"

achates_tv_active_leaf "active:spec.KtIntrinsicsNoopKt#mixed(I[IJ[J)J:0" ["spec.KtIntrinsicsNoopKt#mixed(I[IJ[J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#mixed(I[IJ[J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#mixed(I[IJ[J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#mixed(I[IJ[J)J:0") "spec.KtIntrinsicsNoopKt#mixed(I[IJ[J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtIntrinsicsNoopKt#mixed(I[IJ[J)J") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#mixed(I[IJ[J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#mixed(I[IJ[J)J:0") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#mixed(I[IJ[J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#mixed(I[IJ[J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtIntrinsicsNoopKt#mixed(I[IJ[J)J" (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#mixed(I[IJ[J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtIntrinsicsNoopKt#mixed(I[IJ[J)J" (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#mixed(I[IJ[J)J:0")

achates_tv_reads _root_.Ir.doc "spec.KtIntrinsicsNoopKt#mixed(I[IJ[J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.KtIntrinsicsNoopKt#mixed(I[IJ[J)J"

achates_tv_route_record _root_.Ir.doc "spec.KtIntrinsicsNoopKt#mixed(I[IJ[J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#mixed(I[IJ[J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#mixed(I[IJ[J)J:0") "spec.KtIntrinsicsNoopKt#mixed(I[IJ[J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#mixed(I[IJ[J)J:0") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#mixed(I[IJ[J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#mixed(I[IJ[J)J:0") "spec.KtIntrinsicsNoopKt#mixed(I[IJ[J)J"

achates_tv_words _root_.Ir.doc "spec.KtIntrinsicsNoopKt#mixed(I[IJ[J)J"

achates_tv_activation_root _root_.Ir.doc "spec.KtIntrinsicsNoopKt#privateFirst([I)I"

achates_tv_active_leaf "active:spec.KtIntrinsicsNoopKt#privateFirst([I)I:0" ["spec.KtIntrinsicsNoopKt#privateFirst([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#privateFirst([I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#privateFirst([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#privateFirst([I)I:0") "spec.KtIntrinsicsNoopKt#privateFirst([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtIntrinsicsNoopKt#privateFirst([I)I") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#privateFirst([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#privateFirst([I)I:0") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#privateFirst([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#privateFirst([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtIntrinsicsNoopKt#privateFirst([I)I" (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#privateFirst([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtIntrinsicsNoopKt#privateFirst([I)I" (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#privateFirst([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtIntrinsicsNoopKt#privateFirst([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtIntrinsicsNoopKt#privateFirst([I)I"

achates_tv_route_record _root_.Ir.doc "spec.KtIntrinsicsNoopKt#privateFirst([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#privateFirst([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#privateFirst([I)I:0") "spec.KtIntrinsicsNoopKt#privateFirst([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#privateFirst([I)I:0") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#privateFirst([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#privateFirst([I)I:0") "spec.KtIntrinsicsNoopKt#privateFirst([I)I"

achates_tv_words _root_.Ir.doc "spec.KtIntrinsicsNoopKt#privateFirst([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setCell([[IIII)V"

achates_tv_active_leaf "active:spec.KtIntrinsicsNoopKt#setCell([[IIII)V:0" ["spec.KtIntrinsicsNoopKt#setCell([[IIII)V"]

achates_tv_order_key (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setCell([[IIII)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setCell([[IIII)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setCell([[IIII)V:0") "spec.KtIntrinsicsNoopKt#setCell([[IIII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setCell([[IIII)V") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setCell([[IIII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setCell([[IIII)V:0") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setCell([[IIII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setCell([[IIII)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setCell([[IIII)V" (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setCell([[IIII)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setCell([[IIII)V" (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setCell([[IIII)V:0")

achates_tv_reads _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setCell([[IIII)V"

achates_tv_empty_reads _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setCell([[IIII)V"

achates_tv_route_record _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setCell([[IIII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setCell([[IIII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setCell([[IIII)V:0") "spec.KtIntrinsicsNoopKt#setCell([[IIII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setCell([[IIII)V:0") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setCell([[IIII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setCell([[IIII)V:0") "spec.KtIntrinsicsNoopKt#setCell([[IIII)V"

achates_tv_words _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setCell([[IIII)V"

achates_tv_activation_root _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setFirst([II)V"

achates_tv_active_leaf "active:spec.KtIntrinsicsNoopKt#setFirst([II)V:0" ["spec.KtIntrinsicsNoopKt#setFirst([II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirst([II)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirst([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirst([II)V:0") "spec.KtIntrinsicsNoopKt#setFirst([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setFirst([II)V") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirst([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirst([II)V:0") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirst([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirst([II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setFirst([II)V" (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirst([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setFirst([II)V" (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirst([II)V:0")

achates_tv_reads _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setFirst([II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setFirst([II)V"

achates_tv_route_record _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setFirst([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirst([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirst([II)V:0") "spec.KtIntrinsicsNoopKt#setFirst([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirst([II)V:0") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirst([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirst([II)V:0") "spec.KtIntrinsicsNoopKt#setFirst([II)V"

achates_tv_words _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setFirst([II)V"

achates_tv_activation_root _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setFirstByte([BI)V"

achates_tv_active_leaf "active:spec.KtIntrinsicsNoopKt#setFirstByte([BI)V:0" ["spec.KtIntrinsicsNoopKt#setFirstByte([BI)V"]

achates_tv_order_key (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirstByte([BI)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirstByte([BI)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirstByte([BI)V:0") "spec.KtIntrinsicsNoopKt#setFirstByte([BI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setFirstByte([BI)V") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirstByte([BI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirstByte([BI)V:0") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirstByte([BI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirstByte([BI)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setFirstByte([BI)V" (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirstByte([BI)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setFirstByte([BI)V" (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirstByte([BI)V:0")

achates_tv_reads _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setFirstByte([BI)V"

achates_tv_empty_reads _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setFirstByte([BI)V"

achates_tv_route_record _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setFirstByte([BI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirstByte([BI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirstByte([BI)V:0") "spec.KtIntrinsicsNoopKt#setFirstByte([BI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirstByte([BI)V:0") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirstByte([BI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirstByte([BI)V:0") "spec.KtIntrinsicsNoopKt#setFirstByte([BI)V"

achates_tv_words _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setFirstByte([BI)V"

achates_tv_activation_root _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setFirstLong([JJ)V"

achates_tv_active_leaf "active:spec.KtIntrinsicsNoopKt#setFirstLong([JJ)V:0" ["spec.KtIntrinsicsNoopKt#setFirstLong([JJ)V"]

achates_tv_order_key (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirstLong([JJ)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirstLong([JJ)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirstLong([JJ)V:0") "spec.KtIntrinsicsNoopKt#setFirstLong([JJ)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setFirstLong([JJ)V") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirstLong([JJ)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirstLong([JJ)V:0") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirstLong([JJ)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirstLong([JJ)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setFirstLong([JJ)V" (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirstLong([JJ)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setFirstLong([JJ)V" (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirstLong([JJ)V:0")

achates_tv_reads _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setFirstLong([JJ)V"

achates_tv_empty_reads _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setFirstLong([JJ)V"

achates_tv_route_record _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setFirstLong([JJ)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirstLong([JJ)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirstLong([JJ)V:0") "spec.KtIntrinsicsNoopKt#setFirstLong([JJ)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirstLong([JJ)V:0") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirstLong([JJ)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#setFirstLong([JJ)V:0") "spec.KtIntrinsicsNoopKt#setFirstLong([JJ)V"

achates_tv_words _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setFirstLong([JJ)V"

achates_tv_activation_root _root_.Ir.doc "spec.KtIntrinsicsNoopKt#sumFirst([II)I"

achates_tv_active_leaf "active:spec.KtIntrinsicsNoopKt#sumFirst([II)I:0" ["spec.KtIntrinsicsNoopKt#sumFirst([II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#sumFirst([II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#sumFirst([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#sumFirst([II)I:0") "spec.KtIntrinsicsNoopKt#sumFirst([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtIntrinsicsNoopKt#sumFirst([II)I") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#sumFirst([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#sumFirst([II)I:0") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#sumFirst([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#sumFirst([II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtIntrinsicsNoopKt#sumFirst([II)I" (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#sumFirst([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtIntrinsicsNoopKt#sumFirst([II)I" (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#sumFirst([II)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtIntrinsicsNoopKt#sumFirst([II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtIntrinsicsNoopKt#sumFirst([II)I"

achates_tv_route_record _root_.Ir.doc "spec.KtIntrinsicsNoopKt#sumFirst([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#sumFirst([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#sumFirst([II)I:0") "spec.KtIntrinsicsNoopKt#sumFirst([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#sumFirst([II)I:0") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#sumFirst([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#sumFirst([II)I:0") "spec.KtIntrinsicsNoopKt#sumFirst([II)I"

achates_tv_words _root_.Ir.doc "spec.KtIntrinsicsNoopKt#sumFirst([II)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtIntrinsicsNoopKt#twoArrays([I[I)I"

achates_tv_active_leaf "active:spec.KtIntrinsicsNoopKt#twoArrays([I[I)I:0" ["spec.KtIntrinsicsNoopKt#twoArrays([I[I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#twoArrays([I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#twoArrays([I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#twoArrays([I[I)I:0") "spec.KtIntrinsicsNoopKt#twoArrays([I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtIntrinsicsNoopKt#twoArrays([I[I)I") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#twoArrays([I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#twoArrays([I[I)I:0") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#twoArrays([I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#twoArrays([I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtIntrinsicsNoopKt#twoArrays([I[I)I" (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#twoArrays([I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtIntrinsicsNoopKt#twoArrays([I[I)I" (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#twoArrays([I[I)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtIntrinsicsNoopKt#twoArrays([I[I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtIntrinsicsNoopKt#twoArrays([I[I)I"

achates_tv_route_record _root_.Ir.doc "spec.KtIntrinsicsNoopKt#twoArrays([I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#twoArrays([I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#twoArrays([I[I)I:0") "spec.KtIntrinsicsNoopKt#twoArrays([I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#twoArrays([I[I)I:0") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#twoArrays([I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsNoopKt#twoArrays([I[I)I:0") "spec.KtIntrinsicsNoopKt#twoArrays([I[I)I"

achates_tv_words _root_.Ir.doc "spec.KtIntrinsicsNoopKt#twoArrays([I[I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtIntrinsicsNoopKt.sumFirst.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.KtIntrinsicsNoopKt.sumFirst.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.KtIntrinsicsNoopKt.sumFirst.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.KtIntrinsicsNoopKt#cell([[III)I" _root_.spec.KtIntrinsicsNoopKt.cell

achates_tv_scalar_entry _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstBool([Z)Z" _root_.spec.KtIntrinsicsNoopKt.firstBool

achates_tv_scalar_entry _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstByte([B)I" _root_.spec.KtIntrinsicsNoopKt.firstByte

achates_tv_scalar_entry _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstChar([C)I" _root_.spec.KtIntrinsicsNoopKt.firstChar

achates_tv_scalar_entry _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstInt([I)I" _root_.spec.KtIntrinsicsNoopKt.firstInt

achates_tv_scalar_entry _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstLong([J)J" _root_.spec.KtIntrinsicsNoopKt.firstLong

achates_tv_scalar_entry _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstShort([S)I" _root_.spec.KtIntrinsicsNoopKt.firstShort

achates_tv_scalar_entry _root_.Ir.doc "spec.KtIntrinsicsNoopKt#ignored([I)I" _root_.spec.KtIntrinsicsNoopKt.ignored

achates_tv_scalar_entry _root_.Ir.doc "spec.KtIntrinsicsNoopKt#ignoredTwo([I[J)I" _root_.spec.KtIntrinsicsNoopKt.ignoredTwo

achates_tv_scalar_entry _root_.Ir.doc "spec.KtIntrinsicsNoopKt#lengthOnly([I)I" _root_.spec.KtIntrinsicsNoopKt.lengthOnly

achates_tv_scalar_entry _root_.Ir.doc "spec.KtIntrinsicsNoopKt#mixed(I[IJ[J)J" _root_.spec.KtIntrinsicsNoopKt.mixed

achates_tv_scalar_entry _root_.Ir.doc "spec.KtIntrinsicsNoopKt#privateFirst([I)I" _root_.spec.KtIntrinsicsNoopKt.privateFirst

achates_tv_scalar_entry _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setCell([[IIII)V" _root_.spec.KtIntrinsicsNoopKt.setCell

achates_tv_scalar_entry _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setFirst([II)V" _root_.spec.KtIntrinsicsNoopKt.setFirst

achates_tv_scalar_entry _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setFirstByte([BI)V" _root_.spec.KtIntrinsicsNoopKt.setFirstByte

achates_tv_scalar_entry _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setFirstLong([JJ)V" _root_.spec.KtIntrinsicsNoopKt.setFirstLong

achates_tv_scalar_entry _root_.Ir.doc "spec.KtIntrinsicsNoopKt#sumFirst([II)I" _root_.spec.KtIntrinsicsNoopKt.sumFirst

achates_tv_scalar_entry _root_.Ir.doc "spec.KtIntrinsicsNoopKt#twoArrays([I[I)I" _root_.spec.KtIntrinsicsNoopKt.twoArrays

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#cell([[III)I" _root_.spec.KtIntrinsicsNoopKt.cell _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#cell([[III)I" _root_.spec.KtIntrinsicsNoopKt.cell _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtIntrinsicsNoopKt#cell([[III)I"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.KtIntrinsicsNoopKt.cell.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtIntrinsicsNoopKt#cell([[III)I" _root_.spec.KtIntrinsicsNoopKt.cell [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#firstBool([Z)Z" _root_.spec.KtIntrinsicsNoopKt.firstBool _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#firstBool([Z)Z" _root_.spec.KtIntrinsicsNoopKt.firstBool _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtIntrinsicsNoopKt#firstBool([Z)Z"
-- tv-kinds: expr.const,expr.conv,expr.load,op.toBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem spec.KtIntrinsicsNoopKt.firstBool.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstBool([Z)Z" _root_.spec.KtIntrinsicsNoopKt.firstBool [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#firstByte([B)I" _root_.spec.KtIntrinsicsNoopKt.firstByte _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#firstByte([B)I" _root_.spec.KtIntrinsicsNoopKt.firstByte _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtIntrinsicsNoopKt#firstByte([B)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.KtIntrinsicsNoopKt.firstByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstByte([B)I" _root_.spec.KtIntrinsicsNoopKt.firstByte [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#firstChar([C)I" _root_.spec.KtIntrinsicsNoopKt.firstChar _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#firstChar([C)I" _root_.spec.KtIntrinsicsNoopKt.firstChar _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtIntrinsicsNoopKt#firstChar([C)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.C,type.I,type.arr
-- tv-covered: yes
theorem spec.KtIntrinsicsNoopKt.firstChar.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstChar([C)I" _root_.spec.KtIntrinsicsNoopKt.firstChar [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#firstInt([I)I" _root_.spec.KtIntrinsicsNoopKt.firstInt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#firstInt([I)I" _root_.spec.KtIntrinsicsNoopKt.firstInt _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtIntrinsicsNoopKt#firstInt([I)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.KtIntrinsicsNoopKt.firstInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstInt([I)I" _root_.spec.KtIntrinsicsNoopKt.firstInt [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#firstLong([J)J" _root_.spec.KtIntrinsicsNoopKt.firstLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#firstLong([J)J" _root_.spec.KtIntrinsicsNoopKt.firstLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtIntrinsicsNoopKt#firstLong([J)J"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.KtIntrinsicsNoopKt.firstLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstLong([J)J" _root_.spec.KtIntrinsicsNoopKt.firstLong [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#firstShort([S)I" _root_.spec.KtIntrinsicsNoopKt.firstShort _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#firstShort([S)I" _root_.spec.KtIntrinsicsNoopKt.firstShort _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtIntrinsicsNoopKt#firstShort([S)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.S,type.arr
-- tv-covered: yes
theorem spec.KtIntrinsicsNoopKt.firstShort.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtIntrinsicsNoopKt#firstShort([S)I" _root_.spec.KtIntrinsicsNoopKt.firstShort [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#ignored([I)I" _root_.spec.KtIntrinsicsNoopKt.ignored _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#ignored([I)I" _root_.spec.KtIntrinsicsNoopKt.ignored _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtIntrinsicsNoopKt#ignored([I)I"
-- tv-kinds: expr.const,place.local,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.KtIntrinsicsNoopKt.ignored.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtIntrinsicsNoopKt#ignored([I)I" _root_.spec.KtIntrinsicsNoopKt.ignored [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#ignoredTwo([I[J)I" _root_.spec.KtIntrinsicsNoopKt.ignoredTwo _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#ignoredTwo([I[J)I" _root_.spec.KtIntrinsicsNoopKt.ignoredTwo _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtIntrinsicsNoopKt#ignoredTwo([I[J)I"
-- tv-kinds: expr.const,place.local,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.KtIntrinsicsNoopKt.ignoredTwo.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtIntrinsicsNoopKt#ignoredTwo([I[J)I" _root_.spec.KtIntrinsicsNoopKt.ignoredTwo [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#lengthOnly([I)I" _root_.spec.KtIntrinsicsNoopKt.lengthOnly _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#lengthOnly([I)I" _root_.spec.KtIntrinsicsNoopKt.lengthOnly _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtIntrinsicsNoopKt#lengthOnly([I)I"
-- tv-kinds: expr.alen,place.local,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.KtIntrinsicsNoopKt.lengthOnly.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtIntrinsicsNoopKt#lengthOnly([I)I" _root_.spec.KtIntrinsicsNoopKt.lengthOnly [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#mixed(I[IJ[J)J" _root_.spec.KtIntrinsicsNoopKt.mixed _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#mixed(I[IJ[J)J" _root_.spec.KtIntrinsicsNoopKt.mixed _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtIntrinsicsNoopKt#mixed(I[IJ[J)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.iadd,op.ladd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.KtIntrinsicsNoopKt.mixed.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtIntrinsicsNoopKt#mixed(I[IJ[J)J" _root_.spec.KtIntrinsicsNoopKt.mixed [] [(.nonnull 1), (.nonnull 3), (.unshared 1), (.unshared 3), (.disjoint 1 3), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#privateFirst([I)I" _root_.spec.KtIntrinsicsNoopKt.privateFirst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#privateFirst([I)I" _root_.spec.KtIntrinsicsNoopKt.privateFirst _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtIntrinsicsNoopKt#privateFirst([I)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.KtIntrinsicsNoopKt.privateFirst.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtIntrinsicsNoopKt#privateFirst([I)I" _root_.spec.KtIntrinsicsNoopKt.privateFirst [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#setCell([[IIII)V" _root_.spec.KtIntrinsicsNoopKt.setCell _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#setCell([[IIII)V" _root_.spec.KtIntrinsicsNoopKt.setCell _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtIntrinsicsNoopKt#setCell([[IIII)V"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.KtIntrinsicsNoopKt.setCell.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setCell([[IIII)V" _root_.spec.KtIntrinsicsNoopKt.setCell [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#setFirst([II)V" _root_.spec.KtIntrinsicsNoopKt.setFirst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#setFirst([II)V" _root_.spec.KtIntrinsicsNoopKt.setFirst _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtIntrinsicsNoopKt#setFirst([II)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.KtIntrinsicsNoopKt.setFirst.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setFirst([II)V" _root_.spec.KtIntrinsicsNoopKt.setFirst [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#setFirstByte([BI)V" _root_.spec.KtIntrinsicsNoopKt.setFirstByte _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#setFirstByte([BI)V" _root_.spec.KtIntrinsicsNoopKt.setFirstByte _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtIntrinsicsNoopKt#setFirstByte([BI)V"
-- tv-kinds: expr.const,expr.conv,expr.load,op.i2b,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.KtIntrinsicsNoopKt.setFirstByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setFirstByte([BI)V" _root_.spec.KtIntrinsicsNoopKt.setFirstByte [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#setFirstLong([JJ)V" _root_.spec.KtIntrinsicsNoopKt.setFirstLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#setFirstLong([JJ)V" _root_.spec.KtIntrinsicsNoopKt.setFirstLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtIntrinsicsNoopKt#setFirstLong([JJ)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.KtIntrinsicsNoopKt.setFirstLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtIntrinsicsNoopKt#setFirstLong([JJ)V" _root_.spec.KtIntrinsicsNoopKt.setFirstLong [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#sumFirst([II)I" _root_.spec.KtIntrinsicsNoopKt.sumFirst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#sumFirst([II)I" _root_.spec.KtIntrinsicsNoopKt.sumFirst _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtIntrinsicsNoopKt#sumFirst([II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.KtIntrinsicsNoopKt.sumFirst.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtIntrinsicsNoopKt#sumFirst([II)I" _root_.spec.KtIntrinsicsNoopKt.sumFirst [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#twoArrays([I[I)I" _root_.spec.KtIntrinsicsNoopKt.twoArrays _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsNoopKt#twoArrays([I[I)I" _root_.spec.KtIntrinsicsNoopKt.twoArrays _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtIntrinsicsNoopKt#twoArrays([I[I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpne,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.KtIntrinsicsNoopKt.twoArrays.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtIntrinsicsNoopKt#twoArrays([I[I)I" _root_.spec.KtIntrinsicsNoopKt.twoArrays [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
