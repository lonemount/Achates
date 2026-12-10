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

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Math#min(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopy#copyAll([I[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopy#copyB([BI[BII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopy#copyC([CI[CII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopy#copyFresh([I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopy#copyHead([I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopy#copyI([II[III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopy#copyJ([JI[JII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopy#copyS([SI[SII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopy#copyTail([J[J)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopy#copyThenRead([B[BI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopy#copyZ([ZI[ZII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraycopy#copyZeroAtEnd([I[I)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopy#copyAll([I[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopy#copyB([BI[BII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopy#copyC([CI[CII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopy#copyFresh([I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopy#copyHead([I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopy#copyI([II[III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopy#copyJ([JI[JII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopy#copyS([SI[SII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopy#copyTail([J[J)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopy#copyThenRead([B[BI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopy#copyZ([ZI[ZII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopy#copyZeroAtEnd([I[I)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopy#copyAll([I[I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopy#copyAll([I[I)I" "java.lang.Math#min(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopy#copyAll([I[I)I" "spec.JdkArraycopy#copyAll([I[I)I" "java.lang.Math#min(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopy#copyAll([I[I)I" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopy#copyAll([I[I)I" "spec.JdkArraycopy#copyAll([I[I)I" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopy#copyAll([I[I)I:0" ["java.lang.Math#min(II)I", "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopy#copyAll([I[I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopy#copyAll([I[I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopy#copyAll([I[I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopy#copyAll([I[I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopy#copyAll([I[I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopy#copyAll([I[I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopy#copyAll([I[I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopy#copyAll([I[I)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Math#min(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopy#copyAll([I[I)I:0") "java.lang.Math#min(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopy#copyAll([I[I)I:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopy#copyAll([I[I)I:0") "spec.JdkArraycopy#copyAll([I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopy#copyAll([I[I)I") (achates_tv_active% "active:spec.JdkArraycopy#copyAll([I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyAll([I[I)I:0") (achates_tv_active% "active:spec.JdkArraycopy#copyAll([I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyAll([I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopy#copyAll([I[I)I" (achates_tv_active% "active:spec.JdkArraycopy#copyAll([I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopy#copyAll([I[I)I" (achates_tv_active% "active:spec.JdkArraycopy#copyAll([I[I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopy#copyAll([I[I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopy#copyAll([I[I)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Math#min(II)I"

achates_tv_route_record _root_.Ir.doc "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopy#copyAll([I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyAll([I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyAll([I[I)I:0") "java.lang.Math#min(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyAll([I[I)I:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyAll([I[I)I:0") "spec.JdkArraycopy#copyAll([I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyAll([I[I)I:0") (achates_tv_active% "active:spec.JdkArraycopy#copyAll([I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyAll([I[I)I:0") "spec.JdkArraycopy#copyAll([I[I)I"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopy#copyAll([I[I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopy#copyB([BI[BII)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopy#copyB([BI[BII)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopy#copyB([BI[BII)V" "spec.JdkArraycopy#copyB([BI[BII)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopy#copyB([BI[BII)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopy#copyB([BI[BII)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopy#copyB([BI[BII)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopy#copyB([BI[BII)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopy#copyB([BI[BII)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopy#copyB([BI[BII)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopy#copyB([BI[BII)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopy#copyB([BI[BII)V:0") "spec.JdkArraycopy#copyB([BI[BII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopy#copyB([BI[BII)V") (achates_tv_active% "active:spec.JdkArraycopy#copyB([BI[BII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyB([BI[BII)V:0") (achates_tv_active% "active:spec.JdkArraycopy#copyB([BI[BII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyB([BI[BII)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopy#copyB([BI[BII)V" (achates_tv_active% "active:spec.JdkArraycopy#copyB([BI[BII)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopy#copyB([BI[BII)V" (achates_tv_active% "active:spec.JdkArraycopy#copyB([BI[BII)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopy#copyB([BI[BII)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopy#copyB([BI[BII)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopy#copyB([BI[BII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyB([BI[BII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyB([BI[BII)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyB([BI[BII)V:0") "spec.JdkArraycopy#copyB([BI[BII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyB([BI[BII)V:0") (achates_tv_active% "active:spec.JdkArraycopy#copyB([BI[BII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyB([BI[BII)V:0") "spec.JdkArraycopy#copyB([BI[BII)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopy#copyB([BI[BII)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopy#copyC([CI[CII)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopy#copyC([CI[CII)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopy#copyC([CI[CII)V" "spec.JdkArraycopy#copyC([CI[CII)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopy#copyC([CI[CII)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopy#copyC([CI[CII)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopy#copyC([CI[CII)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopy#copyC([CI[CII)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopy#copyC([CI[CII)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopy#copyC([CI[CII)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopy#copyC([CI[CII)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopy#copyC([CI[CII)V:0") "spec.JdkArraycopy#copyC([CI[CII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopy#copyC([CI[CII)V") (achates_tv_active% "active:spec.JdkArraycopy#copyC([CI[CII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyC([CI[CII)V:0") (achates_tv_active% "active:spec.JdkArraycopy#copyC([CI[CII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyC([CI[CII)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopy#copyC([CI[CII)V" (achates_tv_active% "active:spec.JdkArraycopy#copyC([CI[CII)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopy#copyC([CI[CII)V" (achates_tv_active% "active:spec.JdkArraycopy#copyC([CI[CII)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopy#copyC([CI[CII)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopy#copyC([CI[CII)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopy#copyC([CI[CII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyC([CI[CII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyC([CI[CII)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyC([CI[CII)V:0") "spec.JdkArraycopy#copyC([CI[CII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyC([CI[CII)V:0") (achates_tv_active% "active:spec.JdkArraycopy#copyC([CI[CII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyC([CI[CII)V:0") "spec.JdkArraycopy#copyC([CI[CII)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopy#copyC([CI[CII)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopy#copyFresh([I)[I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopy#copyFresh([I)[I" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopy#copyFresh([I)[I" "spec.JdkArraycopy#copyFresh([I)[I" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopy#copyFresh([I)[I:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopy#copyFresh([I)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopy#copyFresh([I)[I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopy#copyFresh([I)[I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopy#copyFresh([I)[I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopy#copyFresh([I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopy#copyFresh([I)[I:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopy#copyFresh([I)[I:0") "spec.JdkArraycopy#copyFresh([I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopy#copyFresh([I)[I") (achates_tv_active% "active:spec.JdkArraycopy#copyFresh([I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyFresh([I)[I:0") (achates_tv_active% "active:spec.JdkArraycopy#copyFresh([I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyFresh([I)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopy#copyFresh([I)[I" (achates_tv_active% "active:spec.JdkArraycopy#copyFresh([I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopy#copyFresh([I)[I" (achates_tv_active% "active:spec.JdkArraycopy#copyFresh([I)[I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopy#copyFresh([I)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopy#copyFresh([I)[I"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopy#copyFresh([I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyFresh([I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyFresh([I)[I:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyFresh([I)[I:0") "spec.JdkArraycopy#copyFresh([I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyFresh([I)[I:0") (achates_tv_active% "active:spec.JdkArraycopy#copyFresh([I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyFresh([I)[I:0") "spec.JdkArraycopy#copyFresh([I)[I"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopy#copyFresh([I)[I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopy#copyHead([I[I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopy#copyHead([I[I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopy#copyHead([I[I)V" "spec.JdkArraycopy#copyHead([I[I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopy#copyHead([I[I)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopy#copyHead([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopy#copyHead([I[I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopy#copyHead([I[I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopy#copyHead([I[I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopy#copyHead([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopy#copyHead([I[I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopy#copyHead([I[I)V:0") "spec.JdkArraycopy#copyHead([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopy#copyHead([I[I)V") (achates_tv_active% "active:spec.JdkArraycopy#copyHead([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyHead([I[I)V:0") (achates_tv_active% "active:spec.JdkArraycopy#copyHead([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyHead([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopy#copyHead([I[I)V" (achates_tv_active% "active:spec.JdkArraycopy#copyHead([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopy#copyHead([I[I)V" (achates_tv_active% "active:spec.JdkArraycopy#copyHead([I[I)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopy#copyHead([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopy#copyHead([I[I)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopy#copyHead([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyHead([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyHead([I[I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyHead([I[I)V:0") "spec.JdkArraycopy#copyHead([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyHead([I[I)V:0") (achates_tv_active% "active:spec.JdkArraycopy#copyHead([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyHead([I[I)V:0") "spec.JdkArraycopy#copyHead([I[I)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopy#copyHead([I[I)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopy#copyI([II[III)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopy#copyI([II[III)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopy#copyI([II[III)V" "spec.JdkArraycopy#copyI([II[III)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopy#copyI([II[III)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopy#copyI([II[III)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopy#copyI([II[III)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopy#copyI([II[III)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopy#copyI([II[III)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopy#copyI([II[III)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopy#copyI([II[III)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopy#copyI([II[III)V:0") "spec.JdkArraycopy#copyI([II[III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopy#copyI([II[III)V") (achates_tv_active% "active:spec.JdkArraycopy#copyI([II[III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyI([II[III)V:0") (achates_tv_active% "active:spec.JdkArraycopy#copyI([II[III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyI([II[III)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopy#copyI([II[III)V" (achates_tv_active% "active:spec.JdkArraycopy#copyI([II[III)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopy#copyI([II[III)V" (achates_tv_active% "active:spec.JdkArraycopy#copyI([II[III)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopy#copyI([II[III)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopy#copyI([II[III)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopy#copyI([II[III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyI([II[III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyI([II[III)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyI([II[III)V:0") "spec.JdkArraycopy#copyI([II[III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyI([II[III)V:0") (achates_tv_active% "active:spec.JdkArraycopy#copyI([II[III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyI([II[III)V:0") "spec.JdkArraycopy#copyI([II[III)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopy#copyI([II[III)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopy#copyJ([JI[JII)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopy#copyJ([JI[JII)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopy#copyJ([JI[JII)V" "spec.JdkArraycopy#copyJ([JI[JII)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopy#copyJ([JI[JII)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopy#copyJ([JI[JII)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopy#copyJ([JI[JII)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopy#copyJ([JI[JII)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopy#copyJ([JI[JII)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopy#copyJ([JI[JII)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopy#copyJ([JI[JII)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopy#copyJ([JI[JII)V:0") "spec.JdkArraycopy#copyJ([JI[JII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopy#copyJ([JI[JII)V") (achates_tv_active% "active:spec.JdkArraycopy#copyJ([JI[JII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyJ([JI[JII)V:0") (achates_tv_active% "active:spec.JdkArraycopy#copyJ([JI[JII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyJ([JI[JII)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopy#copyJ([JI[JII)V" (achates_tv_active% "active:spec.JdkArraycopy#copyJ([JI[JII)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopy#copyJ([JI[JII)V" (achates_tv_active% "active:spec.JdkArraycopy#copyJ([JI[JII)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopy#copyJ([JI[JII)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopy#copyJ([JI[JII)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopy#copyJ([JI[JII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyJ([JI[JII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyJ([JI[JII)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyJ([JI[JII)V:0") "spec.JdkArraycopy#copyJ([JI[JII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyJ([JI[JII)V:0") (achates_tv_active% "active:spec.JdkArraycopy#copyJ([JI[JII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyJ([JI[JII)V:0") "spec.JdkArraycopy#copyJ([JI[JII)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopy#copyJ([JI[JII)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopy#copyS([SI[SII)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopy#copyS([SI[SII)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopy#copyS([SI[SII)V" "spec.JdkArraycopy#copyS([SI[SII)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopy#copyS([SI[SII)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopy#copyS([SI[SII)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopy#copyS([SI[SII)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopy#copyS([SI[SII)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopy#copyS([SI[SII)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopy#copyS([SI[SII)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopy#copyS([SI[SII)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopy#copyS([SI[SII)V:0") "spec.JdkArraycopy#copyS([SI[SII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopy#copyS([SI[SII)V") (achates_tv_active% "active:spec.JdkArraycopy#copyS([SI[SII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyS([SI[SII)V:0") (achates_tv_active% "active:spec.JdkArraycopy#copyS([SI[SII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyS([SI[SII)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopy#copyS([SI[SII)V" (achates_tv_active% "active:spec.JdkArraycopy#copyS([SI[SII)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopy#copyS([SI[SII)V" (achates_tv_active% "active:spec.JdkArraycopy#copyS([SI[SII)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopy#copyS([SI[SII)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopy#copyS([SI[SII)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopy#copyS([SI[SII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyS([SI[SII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyS([SI[SII)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyS([SI[SII)V:0") "spec.JdkArraycopy#copyS([SI[SII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyS([SI[SII)V:0") (achates_tv_active% "active:spec.JdkArraycopy#copyS([SI[SII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyS([SI[SII)V:0") "spec.JdkArraycopy#copyS([SI[SII)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopy#copyS([SI[SII)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopy#copyTail([J[J)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopy#copyTail([J[J)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopy#copyTail([J[J)V" "spec.JdkArraycopy#copyTail([J[J)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopy#copyTail([J[J)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopy#copyTail([J[J)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopy#copyTail([J[J)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopy#copyTail([J[J)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopy#copyTail([J[J)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopy#copyTail([J[J)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopy#copyTail([J[J)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopy#copyTail([J[J)V:0") "spec.JdkArraycopy#copyTail([J[J)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopy#copyTail([J[J)V") (achates_tv_active% "active:spec.JdkArraycopy#copyTail([J[J)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyTail([J[J)V:0") (achates_tv_active% "active:spec.JdkArraycopy#copyTail([J[J)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyTail([J[J)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopy#copyTail([J[J)V" (achates_tv_active% "active:spec.JdkArraycopy#copyTail([J[J)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopy#copyTail([J[J)V" (achates_tv_active% "active:spec.JdkArraycopy#copyTail([J[J)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopy#copyTail([J[J)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopy#copyTail([J[J)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopy#copyTail([J[J)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyTail([J[J)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyTail([J[J)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyTail([J[J)V:0") "spec.JdkArraycopy#copyTail([J[J)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyTail([J[J)V:0") (achates_tv_active% "active:spec.JdkArraycopy#copyTail([J[J)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyTail([J[J)V:0") "spec.JdkArraycopy#copyTail([J[J)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopy#copyTail([J[J)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopy#copyThenRead([B[BI)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopy#copyThenRead([B[BI)I" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopy#copyThenRead([B[BI)I" "spec.JdkArraycopy#copyThenRead([B[BI)I" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopy#copyThenRead([B[BI)I:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopy#copyThenRead([B[BI)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopy#copyThenRead([B[BI)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopy#copyThenRead([B[BI)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopy#copyThenRead([B[BI)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopy#copyThenRead([B[BI)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopy#copyThenRead([B[BI)I:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopy#copyThenRead([B[BI)I:0") "spec.JdkArraycopy#copyThenRead([B[BI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopy#copyThenRead([B[BI)I") (achates_tv_active% "active:spec.JdkArraycopy#copyThenRead([B[BI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyThenRead([B[BI)I:0") (achates_tv_active% "active:spec.JdkArraycopy#copyThenRead([B[BI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyThenRead([B[BI)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopy#copyThenRead([B[BI)I" (achates_tv_active% "active:spec.JdkArraycopy#copyThenRead([B[BI)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopy#copyThenRead([B[BI)I" (achates_tv_active% "active:spec.JdkArraycopy#copyThenRead([B[BI)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopy#copyThenRead([B[BI)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopy#copyThenRead([B[BI)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopy#copyThenRead([B[BI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyThenRead([B[BI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyThenRead([B[BI)I:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyThenRead([B[BI)I:0") "spec.JdkArraycopy#copyThenRead([B[BI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyThenRead([B[BI)I:0") (achates_tv_active% "active:spec.JdkArraycopy#copyThenRead([B[BI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyThenRead([B[BI)I:0") "spec.JdkArraycopy#copyThenRead([B[BI)I"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopy#copyThenRead([B[BI)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopy#copyZ([ZI[ZII)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopy#copyZ([ZI[ZII)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopy#copyZ([ZI[ZII)V" "spec.JdkArraycopy#copyZ([ZI[ZII)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopy#copyZ([ZI[ZII)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopy#copyZ([ZI[ZII)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopy#copyZ([ZI[ZII)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopy#copyZ([ZI[ZII)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopy#copyZ([ZI[ZII)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopy#copyZ([ZI[ZII)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopy#copyZ([ZI[ZII)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopy#copyZ([ZI[ZII)V:0") "spec.JdkArraycopy#copyZ([ZI[ZII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopy#copyZ([ZI[ZII)V") (achates_tv_active% "active:spec.JdkArraycopy#copyZ([ZI[ZII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyZ([ZI[ZII)V:0") (achates_tv_active% "active:spec.JdkArraycopy#copyZ([ZI[ZII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyZ([ZI[ZII)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopy#copyZ([ZI[ZII)V" (achates_tv_active% "active:spec.JdkArraycopy#copyZ([ZI[ZII)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopy#copyZ([ZI[ZII)V" (achates_tv_active% "active:spec.JdkArraycopy#copyZ([ZI[ZII)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopy#copyZ([ZI[ZII)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopy#copyZ([ZI[ZII)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopy#copyZ([ZI[ZII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyZ([ZI[ZII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyZ([ZI[ZII)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyZ([ZI[ZII)V:0") "spec.JdkArraycopy#copyZ([ZI[ZII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyZ([ZI[ZII)V:0") (achates_tv_active% "active:spec.JdkArraycopy#copyZ([ZI[ZII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyZ([ZI[ZII)V:0") "spec.JdkArraycopy#copyZ([ZI[ZII)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopy#copyZ([ZI[ZII)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraycopy#copyZeroAtEnd([I[I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraycopy#copyZeroAtEnd([I[I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraycopy#copyZeroAtEnd([I[I)V" "spec.JdkArraycopy#copyZeroAtEnd([I[I)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:spec.JdkArraycopy#copyZeroAtEnd([I[I)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "spec.JdkArraycopy#copyZeroAtEnd([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopy#copyZeroAtEnd([I[I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraycopy#copyZeroAtEnd([I[I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraycopy#copyZeroAtEnd([I[I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraycopy#copyZeroAtEnd([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopy#copyZeroAtEnd([I[I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraycopy#copyZeroAtEnd([I[I)V:0") "spec.JdkArraycopy#copyZeroAtEnd([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraycopy#copyZeroAtEnd([I[I)V") (achates_tv_active% "active:spec.JdkArraycopy#copyZeroAtEnd([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyZeroAtEnd([I[I)V:0") (achates_tv_active% "active:spec.JdkArraycopy#copyZeroAtEnd([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyZeroAtEnd([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraycopy#copyZeroAtEnd([I[I)V" (achates_tv_active% "active:spec.JdkArraycopy#copyZeroAtEnd([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraycopy#copyZeroAtEnd([I[I)V" (achates_tv_active% "active:spec.JdkArraycopy#copyZeroAtEnd([I[I)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraycopy#copyZeroAtEnd([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraycopy#copyZeroAtEnd([I[I)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraycopy#copyZeroAtEnd([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyZeroAtEnd([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyZeroAtEnd([I[I)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyZeroAtEnd([I[I)V:0") "spec.JdkArraycopy#copyZeroAtEnd([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyZeroAtEnd([I[I)V:0") (achates_tv_active% "active:spec.JdkArraycopy#copyZeroAtEnd([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraycopy#copyZeroAtEnd([I[I)V:0") "spec.JdkArraycopy#copyZeroAtEnd([I[I)V"

achates_tv_words _root_.Ir.doc "spec.JdkArraycopy#copyZeroAtEnd([I[I)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopy#copyAll([I[I)I" _root_.spec.JdkArraycopy.copyAll

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopy#copyB([BI[BII)V" _root_.spec.JdkArraycopy.copyB

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopy#copyC([CI[CII)V" _root_.spec.JdkArraycopy.copyC

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopy#copyFresh([I)[I" _root_.spec.JdkArraycopy.copyFresh

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopy#copyHead([I[I)V" _root_.spec.JdkArraycopy.copyHead

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopy#copyI([II[III)V" _root_.spec.JdkArraycopy.copyI

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopy#copyJ([JI[JII)V" _root_.spec.JdkArraycopy.copyJ

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopy#copyS([SI[SII)V" _root_.spec.JdkArraycopy.copyS

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopy#copyTail([J[J)V" _root_.spec.JdkArraycopy.copyTail

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopy#copyThenRead([B[BI)I" _root_.spec.JdkArraycopy.copyThenRead

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopy#copyZ([ZI[ZII)V" _root_.spec.JdkArraycopy.copyZ

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraycopy#copyZeroAtEnd([I[I)V" _root_.spec.JdkArraycopy.copyZeroAtEnd

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopy#copyAll([I[I)I" _root_.spec.JdkArraycopy.copyAll _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopy#copyAll([I[I)I" _root_.spec.JdkArraycopy.copyAll _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopy#copyAll([I[I)I"
-- tv-kinds: call.jdk,expr.alen,expr.const,expr.load,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopy.copyAll.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopy#copyAll([I[I)I" _root_.spec.JdkArraycopy.copyAll [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopy#copyB([BI[BII)V" _root_.spec.JdkArraycopy.copyB _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopy#copyB([BI[BII)V" _root_.spec.JdkArraycopy.copyB _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopy#copyB([BI[BII)V"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopy.copyB.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopy#copyB([BI[BII)V" _root_.spec.JdkArraycopy.copyB [2] [(.nonnull 0), (.nonnull 2), (.unshared 0), (.unshared 2), (.disjoint 0 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopy#copyC([CI[CII)V" _root_.spec.JdkArraycopy.copyC _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopy#copyC([CI[CII)V" _root_.spec.JdkArraycopy.copyC _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopy#copyC([CI[CII)V"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.C,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopy.copyC.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopy#copyC([CI[CII)V" _root_.spec.JdkArraycopy.copyC [2] [(.nonnull 0), (.nonnull 2), (.unshared 0), (.unshared 2), (.disjoint 0 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopy#copyFresh([I)[I" _root_.spec.JdkArraycopy.copyFresh _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopy#copyFresh([I)[I" _root_.spec.JdkArraycopy.copyFresh _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopy#copyFresh([I)[I"
-- tv-kinds: call.jdk,expr.alen,expr.const,expr.load,expr.newarray,place.local,stmt.assign,stmt.call,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkArraycopy.copyFresh.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopy#copyFresh([I)[I" _root_.spec.JdkArraycopy.copyFresh [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopy#copyHead([I[I)V" _root_.spec.JdkArraycopy.copyHead _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopy#copyHead([I[I)V" _root_.spec.JdkArraycopy.copyHead _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopy#copyHead([I[I)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopy.copyHead.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopy#copyHead([I[I)V" _root_.spec.JdkArraycopy.copyHead [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopy#copyI([II[III)V" _root_.spec.JdkArraycopy.copyI _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopy#copyI([II[III)V" _root_.spec.JdkArraycopy.copyI _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopy#copyI([II[III)V"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopy.copyI.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopy#copyI([II[III)V" _root_.spec.JdkArraycopy.copyI [2] [(.nonnull 0), (.nonnull 2), (.unshared 0), (.unshared 2), (.disjoint 0 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopy#copyJ([JI[JII)V" _root_.spec.JdkArraycopy.copyJ _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopy#copyJ([JI[JII)V" _root_.spec.JdkArraycopy.copyJ _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopy#copyJ([JI[JII)V"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.J,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopy.copyJ.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopy#copyJ([JI[JII)V" _root_.spec.JdkArraycopy.copyJ [2] [(.nonnull 0), (.nonnull 2), (.unshared 0), (.unshared 2), (.disjoint 0 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopy#copyS([SI[SII)V" _root_.spec.JdkArraycopy.copyS _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopy#copyS([SI[SII)V" _root_.spec.JdkArraycopy.copyS _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopy#copyS([SI[SII)V"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.S,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopy.copyS.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopy#copyS([SI[SII)V" _root_.spec.JdkArraycopy.copyS [2] [(.nonnull 0), (.nonnull 2), (.unshared 0), (.unshared 2), (.disjoint 0 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopy#copyTail([J[J)V" _root_.spec.JdkArraycopy.copyTail _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopy#copyTail([J[J)V" _root_.spec.JdkArraycopy.copyTail _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopy#copyTail([J[J)V"
-- tv-kinds: call.jdk,expr.alen,expr.binop,expr.const,expr.load,op.isub,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.J,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopy.copyTail.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopy#copyTail([J[J)V" _root_.spec.JdkArraycopy.copyTail [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopy#copyThenRead([B[BI)I" _root_.spec.JdkArraycopy.copyThenRead _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopy#copyThenRead([B[BI)I" _root_.spec.JdkArraycopy.copyThenRead _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopy#copyThenRead([B[BI)I"
-- tv-kinds: call.jdk,expr.alen,expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopy.copyThenRead.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopy#copyThenRead([B[BI)I" _root_.spec.JdkArraycopy.copyThenRead [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopy#copyZ([ZI[ZII)V" _root_.spec.JdkArraycopy.copyZ _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopy#copyZ([ZI[ZII)V" _root_.spec.JdkArraycopy.copyZ _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopy#copyZ([ZI[ZII)V"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopy.copyZ.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopy#copyZ([ZI[ZII)V" _root_.spec.JdkArraycopy.copyZ [2] [(.nonnull 0), (.nonnull 2), (.unshared 0), (.unshared 2), (.disjoint 0 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopy#copyZeroAtEnd([I[I)V" _root_.spec.JdkArraycopy.copyZeroAtEnd _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraycopy#copyZeroAtEnd([I[I)V" _root_.spec.JdkArraycopy.copyZeroAtEnd _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraycopy#copyZeroAtEnd([I[I)V"
-- tv-kinds: call.jdk,expr.alen,expr.const,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkArraycopy.copyZeroAtEnd.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraycopy#copyZeroAtEnd([I[I)V" _root_.spec.JdkArraycopy.copyZeroAtEnd [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
