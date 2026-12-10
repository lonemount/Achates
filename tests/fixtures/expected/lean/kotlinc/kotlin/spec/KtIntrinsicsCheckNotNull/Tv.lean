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

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.util.Arrays#copyOf([II)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtIntrinsicsCheckNotNullKt#bangByte([BI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtIntrinsicsCheckNotNullKt#bangIndex([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtIntrinsicsCheckNotNullKt#bangLocal([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtIntrinsicsCheckNotNullKt#bangLong([JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtIntrinsicsCheckNotNullKt#bangRow([[III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtIntrinsicsCheckNotNullKt#bangSize([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtIntrinsicsCheckNotNullKt#bangStore([III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtIntrinsicsCheckNotNullKt#bangTwice([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsCheckNotNullKt#bangByte([BI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsCheckNotNullKt#bangIndex([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsCheckNotNullKt#bangLocal([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsCheckNotNullKt#bangLong([JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsCheckNotNullKt#bangRow([[III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsCheckNotNullKt#bangSize([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsCheckNotNullKt#bangStore([III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsCheckNotNullKt#bangTwice([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangByte([BI)I"

achates_tv_active_leaf "active:spec.KtIntrinsicsCheckNotNullKt#bangByte([BI)I:0" ["spec.KtIntrinsicsCheckNotNullKt#bangByte([BI)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangByte([BI)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangByte([BI)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangByte([BI)I:0") "spec.KtIntrinsicsCheckNotNullKt#bangByte([BI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangByte([BI)I") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangByte([BI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangByte([BI)I:0") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangByte([BI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangByte([BI)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangByte([BI)I" (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangByte([BI)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangByte([BI)I" (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangByte([BI)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangByte([BI)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangByte([BI)I"

achates_tv_route_record _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangByte([BI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangByte([BI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangByte([BI)I:0") "spec.KtIntrinsicsCheckNotNullKt#bangByte([BI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangByte([BI)I:0") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangByte([BI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangByte([BI)I:0") "spec.KtIntrinsicsCheckNotNullKt#bangByte([BI)I"

achates_tv_words _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangByte([BI)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangIndex([II)I"

achates_tv_active_leaf "active:spec.KtIntrinsicsCheckNotNullKt#bangIndex([II)I:0" ["spec.KtIntrinsicsCheckNotNullKt#bangIndex([II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangIndex([II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangIndex([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangIndex([II)I:0") "spec.KtIntrinsicsCheckNotNullKt#bangIndex([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangIndex([II)I") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangIndex([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangIndex([II)I:0") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangIndex([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangIndex([II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangIndex([II)I" (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangIndex([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangIndex([II)I" (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangIndex([II)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangIndex([II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangIndex([II)I"

achates_tv_route_record _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangIndex([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangIndex([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangIndex([II)I:0") "spec.KtIntrinsicsCheckNotNullKt#bangIndex([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangIndex([II)I:0") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangIndex([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangIndex([II)I:0") "spec.KtIntrinsicsCheckNotNullKt#bangIndex([II)I"

achates_tv_words _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangIndex([II)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangLocal([II)I"

achates_tv_active_leaf "active:spec.KtIntrinsicsCheckNotNullKt#bangLocal([II)I:0" ["spec.KtIntrinsicsCheckNotNullKt#bangLocal([II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangLocal([II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangLocal([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangLocal([II)I:0") "spec.KtIntrinsicsCheckNotNullKt#bangLocal([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangLocal([II)I") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangLocal([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangLocal([II)I:0") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangLocal([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangLocal([II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangLocal([II)I" (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangLocal([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangLocal([II)I" (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangLocal([II)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangLocal([II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangLocal([II)I"

achates_tv_route_record _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangLocal([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangLocal([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangLocal([II)I:0") "spec.KtIntrinsicsCheckNotNullKt#bangLocal([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangLocal([II)I:0") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangLocal([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangLocal([II)I:0") "spec.KtIntrinsicsCheckNotNullKt#bangLocal([II)I"

achates_tv_words _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangLocal([II)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangLong([JI)J"

achates_tv_active_leaf "active:spec.KtIntrinsicsCheckNotNullKt#bangLong([JI)J:0" ["spec.KtIntrinsicsCheckNotNullKt#bangLong([JI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangLong([JI)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangLong([JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangLong([JI)J:0") "spec.KtIntrinsicsCheckNotNullKt#bangLong([JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangLong([JI)J") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangLong([JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangLong([JI)J:0") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangLong([JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangLong([JI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangLong([JI)J" (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangLong([JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangLong([JI)J" (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangLong([JI)J:0")

achates_tv_reads _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangLong([JI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangLong([JI)J"

achates_tv_route_record _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangLong([JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangLong([JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangLong([JI)J:0") "spec.KtIntrinsicsCheckNotNullKt#bangLong([JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangLong([JI)J:0") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangLong([JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangLong([JI)J:0") "spec.KtIntrinsicsCheckNotNullKt#bangLong([JI)J"

achates_tv_words _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangLong([JI)J"

achates_tv_activation_root _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangRow([[III)I"

achates_tv_active_leaf "active:spec.KtIntrinsicsCheckNotNullKt#bangRow([[III)I:0" ["spec.KtIntrinsicsCheckNotNullKt#bangRow([[III)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangRow([[III)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangRow([[III)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangRow([[III)I:0") "spec.KtIntrinsicsCheckNotNullKt#bangRow([[III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangRow([[III)I") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangRow([[III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangRow([[III)I:0") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangRow([[III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangRow([[III)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangRow([[III)I" (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangRow([[III)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangRow([[III)I" (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangRow([[III)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangRow([[III)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangRow([[III)I"

achates_tv_route_record _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangRow([[III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangRow([[III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangRow([[III)I:0") "spec.KtIntrinsicsCheckNotNullKt#bangRow([[III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangRow([[III)I:0") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangRow([[III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangRow([[III)I:0") "spec.KtIntrinsicsCheckNotNullKt#bangRow([[III)I"

achates_tv_words _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangRow([[III)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangSize([I)I"

achates_tv_active_leaf "active:spec.KtIntrinsicsCheckNotNullKt#bangSize([I)I:0" ["spec.KtIntrinsicsCheckNotNullKt#bangSize([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangSize([I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangSize([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangSize([I)I:0") "spec.KtIntrinsicsCheckNotNullKt#bangSize([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangSize([I)I") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangSize([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangSize([I)I:0") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangSize([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangSize([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangSize([I)I" (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangSize([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangSize([I)I" (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangSize([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangSize([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangSize([I)I"

achates_tv_route_record _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangSize([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangSize([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangSize([I)I:0") "spec.KtIntrinsicsCheckNotNullKt#bangSize([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangSize([I)I:0") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangSize([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangSize([I)I:0") "spec.KtIntrinsicsCheckNotNullKt#bangSize([I)I"

achates_tv_words _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangSize([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangStore([III)V"

achates_tv_active_leaf "active:spec.KtIntrinsicsCheckNotNullKt#bangStore([III)V:0" ["spec.KtIntrinsicsCheckNotNullKt#bangStore([III)V"]

achates_tv_order_key (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangStore([III)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangStore([III)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangStore([III)V:0") "spec.KtIntrinsicsCheckNotNullKt#bangStore([III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangStore([III)V") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangStore([III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangStore([III)V:0") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangStore([III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangStore([III)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangStore([III)V" (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangStore([III)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangStore([III)V" (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangStore([III)V:0")

achates_tv_reads _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangStore([III)V"

achates_tv_empty_reads _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangStore([III)V"

achates_tv_route_record _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangStore([III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangStore([III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangStore([III)V:0") "spec.KtIntrinsicsCheckNotNullKt#bangStore([III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangStore([III)V:0") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangStore([III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangStore([III)V:0") "spec.KtIntrinsicsCheckNotNullKt#bangStore([III)V"

achates_tv_words _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangStore([III)V"

achates_tv_activation_root _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangTwice([II)I"

achates_tv_active_leaf "active:spec.KtIntrinsicsCheckNotNullKt#bangTwice([II)I:0" ["spec.KtIntrinsicsCheckNotNullKt#bangTwice([II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangTwice([II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangTwice([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangTwice([II)I:0") "spec.KtIntrinsicsCheckNotNullKt#bangTwice([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangTwice([II)I") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangTwice([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangTwice([II)I:0") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangTwice([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangTwice([II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangTwice([II)I" (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangTwice([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangTwice([II)I" (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangTwice([II)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangTwice([II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangTwice([II)I"

achates_tv_route_record _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangTwice([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangTwice([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangTwice([II)I:0") "spec.KtIntrinsicsCheckNotNullKt#bangTwice([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangTwice([II)I:0") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangTwice([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#bangTwice([II)I:0") "spec.KtIntrinsicsCheckNotNullKt#bangTwice([II)I"

achates_tv_words _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangTwice([II)I"

achates_tv_activation_root _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I" "spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I:0" ["java.util.Arrays#copyOf([II)[I", "spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I:0") "spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I:0") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I" (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I" (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I"

achates_tv_route_record _root_.Ir.doc "java.util.Arrays#copyOf([II)[I"

achates_tv_route_record _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I:0") "spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I:0") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I:0") "spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I"

achates_tv_words _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangByte([BI)I" _root_.spec.KtIntrinsicsCheckNotNullKt.bangByte

achates_tv_scalar_entry _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangIndex([II)I" _root_.spec.KtIntrinsicsCheckNotNullKt.bangIndex

achates_tv_scalar_entry _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangLocal([II)I" _root_.spec.KtIntrinsicsCheckNotNullKt.bangLocal

achates_tv_scalar_entry _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangLong([JI)J" _root_.spec.KtIntrinsicsCheckNotNullKt.bangLong

achates_tv_scalar_entry _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangRow([[III)I" _root_.spec.KtIntrinsicsCheckNotNullKt.bangRow

achates_tv_scalar_entry _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangSize([I)I" _root_.spec.KtIntrinsicsCheckNotNullKt.bangSize

achates_tv_scalar_entry _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangStore([III)V" _root_.spec.KtIntrinsicsCheckNotNullKt.bangStore

achates_tv_scalar_entry _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangTwice([II)I" _root_.spec.KtIntrinsicsCheckNotNullKt.bangTwice

achates_tv_scalar_entry _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I" _root_.spec.KtIntrinsicsCheckNotNullKt.copyOfCall

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsCheckNotNullKt#bangByte([BI)I" _root_.spec.KtIntrinsicsCheckNotNullKt.bangByte _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsCheckNotNullKt#bangByte([BI)I" _root_.spec.KtIntrinsicsCheckNotNullKt.bangByte _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtIntrinsicsCheckNotNullKt#bangByte([BI)I"
-- tv-kinds: expr.load,flag.nullable,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.KtIntrinsicsCheckNotNullKt.bangByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangByte([BI)I" _root_.spec.KtIntrinsicsCheckNotNullKt.bangByte [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsCheckNotNullKt#bangIndex([II)I" _root_.spec.KtIntrinsicsCheckNotNullKt.bangIndex _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsCheckNotNullKt#bangIndex([II)I" _root_.spec.KtIntrinsicsCheckNotNullKt.bangIndex _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtIntrinsicsCheckNotNullKt#bangIndex([II)I"
-- tv-kinds: expr.load,flag.nullable,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.KtIntrinsicsCheckNotNullKt.bangIndex.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangIndex([II)I" _root_.spec.KtIntrinsicsCheckNotNullKt.bangIndex [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsCheckNotNullKt#bangLocal([II)I" _root_.spec.KtIntrinsicsCheckNotNullKt.bangLocal _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsCheckNotNullKt#bangLocal([II)I" _root_.spec.KtIntrinsicsCheckNotNullKt.bangLocal _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtIntrinsicsCheckNotNullKt#bangLocal([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,flag.nullable,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem spec.KtIntrinsicsCheckNotNullKt.bangLocal.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangLocal([II)I" _root_.spec.KtIntrinsicsCheckNotNullKt.bangLocal [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsCheckNotNullKt#bangLong([JI)J" _root_.spec.KtIntrinsicsCheckNotNullKt.bangLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsCheckNotNullKt#bangLong([JI)J" _root_.spec.KtIntrinsicsCheckNotNullKt.bangLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtIntrinsicsCheckNotNullKt#bangLong([JI)J"
-- tv-kinds: expr.load,flag.nullable,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.KtIntrinsicsCheckNotNullKt.bangLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangLong([JI)J" _root_.spec.KtIntrinsicsCheckNotNullKt.bangLong [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsCheckNotNullKt#bangRow([[III)I" _root_.spec.KtIntrinsicsCheckNotNullKt.bangRow _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsCheckNotNullKt#bangRow([[III)I" _root_.spec.KtIntrinsicsCheckNotNullKt.bangRow _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtIntrinsicsCheckNotNullKt#bangRow([[III)I"
-- tv-kinds: expr.load,flag.nullable,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.KtIntrinsicsCheckNotNullKt.bangRow.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangRow([[III)I" _root_.spec.KtIntrinsicsCheckNotNullKt.bangRow [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsCheckNotNullKt#bangSize([I)I" _root_.spec.KtIntrinsicsCheckNotNullKt.bangSize _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsCheckNotNullKt#bangSize([I)I" _root_.spec.KtIntrinsicsCheckNotNullKt.bangSize _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtIntrinsicsCheckNotNullKt#bangSize([I)I"
-- tv-kinds: expr.alen,flag.nullable,place.local,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.KtIntrinsicsCheckNotNullKt.bangSize.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangSize([I)I" _root_.spec.KtIntrinsicsCheckNotNullKt.bangSize [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsCheckNotNullKt#bangStore([III)V" _root_.spec.KtIntrinsicsCheckNotNullKt.bangStore _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsCheckNotNullKt#bangStore([III)V" _root_.spec.KtIntrinsicsCheckNotNullKt.bangStore _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtIntrinsicsCheckNotNullKt#bangStore([III)V"
-- tv-kinds: expr.load,flag.nullable,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.KtIntrinsicsCheckNotNullKt.bangStore.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangStore([III)V" _root_.spec.KtIntrinsicsCheckNotNullKt.bangStore [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsCheckNotNullKt#bangTwice([II)I" _root_.spec.KtIntrinsicsCheckNotNullKt.bangTwice _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsCheckNotNullKt#bangTwice([II)I" _root_.spec.KtIntrinsicsCheckNotNullKt.bangTwice _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtIntrinsicsCheckNotNullKt#bangTwice([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,flag.nullable,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.KtIntrinsicsCheckNotNullKt.bangTwice.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#bangTwice([II)I" _root_.spec.KtIntrinsicsCheckNotNullKt.bangTwice [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I" _root_.spec.KtIntrinsicsCheckNotNullKt.copyOfCall _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I" _root_.spec.KtIntrinsicsCheckNotNullKt.copyOfCall _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I"
-- tv-kinds: call.jdk,expr.alen,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.KtIntrinsicsCheckNotNullKt.copyOfCall.tv : _root_.Sem.tv _root_.Ir.doc "spec.KtIntrinsicsCheckNotNullKt#copyOfCall([I)I" _root_.spec.KtIntrinsicsCheckNotNullKt.copyOfCall [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
